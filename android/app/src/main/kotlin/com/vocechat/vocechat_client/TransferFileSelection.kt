package com.vocechat.vocechat_client

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
import java.io.File
import java.io.IOException
import java.util.UUID
import java.util.concurrent.TimeUnit

internal object TransferFileSelection {
    fun copy(context: Context, data: Intent): List<String> {
        val clip = data.clipData
        val uris = when {
            clip != null -> {
                require(clip.itemCount in 1..16)
                List(clip.itemCount) { requireNotNull(clip.getItemAt(it).uri) }
            }
            data.data != null -> listOf(requireNotNull(data.data))
            else -> {
                @Suppress("DEPRECATION")
                val selected = data.getParcelableArrayListExtra<Uri>("selectedItems")
                requireNotNull(selected)
            }
        }
        require(uris.size in 1..16)
        val root = File(context.cacheDir, "transfer-selections")
        val cutoff = System.currentTimeMillis() - TimeUnit.DAYS.toMillis(1)
        root.listFiles()?.filter { it.lastModified() < cutoff }?.forEach { it.deleteRecursively() }
        val batch = File(root, UUID.randomUUID().toString())
        val resolver = context.contentResolver
        try {
            return uris.mapIndexed { index, uri ->
                require(uri.scheme == "content" && uri.authority != null &&
                    !uri.authority.orEmpty().startsWith(context.packageName))
                var name = ""
                var expected: Long? = null
                resolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE), null, null, null)?.use {
                    if (it.moveToFirst()) {
                        val n = it.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                        val s = it.getColumnIndex(OpenableColumns.SIZE)
                        if (n >= 0) name = it.getString(n).orEmpty()
                        if (s >= 0 && !it.isNull(s)) expected = it.getLong(s).takeIf { value -> value >= 0 }
                    }
                }
                name = name.substringAfterLast('/').substringAfterLast('\\').replace(Regex("[\\p{Cntrl}]"), "_")
                if (name.isBlank() || name == "." || name == "..") name = "attachment-${index + 1}"
                val dir = File(batch, index.toString())
                if (!dir.mkdirs()) throw IOException("Cannot prepare file")
                val target = File(dir, name)
                val bytes = resolver.openInputStream(uri)?.use { input ->
                    target.outputStream().use { output -> input.copyTo(output) }
                } ?: throw IOException("Unreadable selection")
                if (expected != null && bytes != expected) throw IOException("Incomplete selection")
                target.absolutePath
            }
        } catch (e: Exception) {
            batch.deleteRecursively()
            throw e
        }
    }
}
