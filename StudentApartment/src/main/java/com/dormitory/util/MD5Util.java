package com.dormitory.util;

import org.apache.commons.codec.digest.DigestUtils;

/**
 * MD5加密工具类
 * 基于Apache Commons Codec库实现MD5加密
 * 主要用于用户密码的加密存储和校验
 *
 * @author dormitory
 */
public class MD5Util {

    /**
     * 私有构造方法，防止实例化
     */
    private MD5Util() {
    }

    /**
     * 对字符串进行MD5加密
     * 将明文密码转换为32位小写MD5哈希值
     *
     * @param source 待加密的原始字符串
     * @return 加密后的32位小写MD5哈希字符串
     */
    public static String md5(String source) {
        return DigestUtils.md5Hex(source);
    }

    /**
     * 对字符串进行加盐MD5加密
     * 在原始字符串后拼接盐值再进行MD5加密，增强安全性
     *
     * @param source 待加密的原始字符串
     * @param salt   盐值（通常使用用户名或随机字符串）
     * @return 加密后的32位小写MD5哈希字符串
     */
    public static String md5WithSalt(String source, String salt) {
        return DigestUtils.md5Hex(source + salt);
    }

    /**
     * 验证明文与密文是否匹配
     *
     * @param source    明文字符串
     * @param encrypted 已加密的MD5密文
     * @return true-匹配，false-不匹配
     */
    public static boolean verify(String source, String encrypted) {
        return md5(source).equals(encrypted);
    }

    /**
     * 验证加盐明文与密文是否匹配
     *
     * @param source    明文字符串
     * @param salt      盐值
     * @param encrypted 已加密的MD5密文
     * @return true-匹配，false-不匹配
     */
    public static boolean verifyWithSalt(String source, String salt, String encrypted) {
        return md5WithSalt(source, salt).equals(encrypted);
    }
}
