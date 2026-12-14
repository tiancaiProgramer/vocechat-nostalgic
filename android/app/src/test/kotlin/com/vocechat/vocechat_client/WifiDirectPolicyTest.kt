package com.vocechat.vocechat_client

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class WifiDirectPolicyTest {
    @Test fun bothAffectedModelsPreferATemporaryGroup() {
        assertTrue(prefersTemporaryOwner(36, "dada"))
        assertTrue(prefersTemporaryOwner(36, "babylon"))
        assertTrue(prefersTemporaryOwner(29, "DADA"))
    }

    @Test fun otherDevicesAndOlderApisKeepNormalNegotiation() {
        assertFalse(prefersTemporaryOwner(28, "dada"))
        assertFalse(prefersTemporaryOwner(36, "dada_pro"))
        assertFalse(prefersTemporaryOwner(36, "unknown"))
    }
}
