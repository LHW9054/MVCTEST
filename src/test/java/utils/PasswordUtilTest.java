package utils;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.Test;

class PasswordUtilTest {

    @Test
    void 正しいパスワードだけ一致する() {
        String stored = PasswordUtil.hash("test-password");
        assertTrue(PasswordUtil.matches("test-password", stored));
        assertFalse(PasswordUtil.matches("wrong", stored));
    }

    @Test
    void 同じパスワードでもハッシュは毎回異なる() {
        assertNotEquals(PasswordUtil.hash("test-password"), PasswordUtil.hash("test-password"));
    }

    @Test
    void カラムの長さに収まる() {
        assertTrue(PasswordUtil.hash("test-password").length() <= 100);
    }
}
