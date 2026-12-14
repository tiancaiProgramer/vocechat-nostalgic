package com.vocechat.vocechat_client

import android.content.*
import android.content.pm.ProviderInfo
import android.database.MatrixCursor
import android.net.Uri
import android.os.ParcelFileDescriptor
import android.provider.OpenableColumns
import java.io.File
import java.io.FileNotFoundException
import org.junit.Assert.*
import org.junit.Before
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
import org.robolectric.annotation.Config
import org.robolectric.shadows.ShadowContentResolver

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28])
class TransferFileSelectionTest {
    private val app: Context = RuntimeEnvironment.getApplication()
    private val root get() = File(app.cacheDir, "transfer-selections")
    private fun uri(id: String) = Uri.parse("content://selection/$id")
    private fun selection(vararg ids: String) = Intent().apply {
        clipData = ClipData.newRawUri("files", uri(ids.first())).also { clip ->
            ids.drop(1).forEach { clip.addItem(ClipData.Item(uri(it))) }
        }
    }
    @Before fun setup() {
        root.deleteRecursively()
        val provider = SelectionProvider()
        provider.attachInfo(app, ProviderInfo().apply { authority = "selection" })
        ShadowContentResolver.registerProviderInternal("selection", provider)
    }
    @Test fun mixedUnreadableOrTruncatedSelectionRollsBackWholeBatch() {
        for (bad in listOf("missing", "truncated")) {
            assertThrows(java.io.IOException::class.java) { TransferFileSelection.copy(app, selection("ok", bad)) }
            assertTrue(root.listFiles().isNullOrEmpty())
        }
    }
    @Test fun preservesEmptyUnknownSizeAndDuplicateNames() {
        val files = TransferFileSelection.copy(app, selection("ok", "empty", "unknown")).map(::File)
        assertEquals(listOf("ok", "", "unknown"), files.map { it.readText() })
        assertEquals(listOf("same.bin", "same.bin", "same.bin"), files.map { it.name })
    }
}
private class SelectionProvider : ContentProvider() {
    override fun onCreate() = true
    override fun query(uri: Uri, projection: Array<out String>?, selection: String?, args: Array<out String>?, order: String?) =
        MatrixCursor(arrayOf(OpenableColumns.DISPLAY_NAME, OpenableColumns.SIZE)).apply {
            val id = uri.lastPathSegment!!
            addRow(arrayOf<Any?>("same.bin", when (id) { "unknown" -> null; "empty" -> 0; "truncated" -> 100; else -> id.length }))
        }
    override fun openFile(uri: Uri, mode: String): ParcelFileDescriptor {
        val id = uri.lastPathSegment!!
        if (id == "missing") throw FileNotFoundException()
        val file = File(context!!.cacheDir, "source-$id").apply { writeText(if (id == "empty") "" else id) }
        return ParcelFileDescriptor.open(file, ParcelFileDescriptor.MODE_READ_ONLY)
    }
    override fun getType(uri: Uri) = "application/octet-stream"
    override fun delete(uri: Uri, selection: String?, args: Array<out String>?) = 0
    override fun insert(uri: Uri, values: ContentValues?): Uri? = null
    override fun update(uri: Uri, values: ContentValues?, selection: String?, args: Array<out String>?) = 0
}
