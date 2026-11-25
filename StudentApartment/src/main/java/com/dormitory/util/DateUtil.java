package com.dormitory.util;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

/**
 * 全局日期格式化工具类
 * 提供日期与字符串之间的转换方法
 * 统一系统中所有日期的格式化处理
 *
 * @author dormitory
 */
public class DateUtil {

    /** 完整日期时间格式：年-月-日 时:分:秒 */
    private static final String DATETIME_PATTERN = "yyyy-MM-dd HH:mm:ss";

    /** 纯日期格式：年-月-日 */
    private static final String DATE_PATTERN = "yyyy-MM-dd";

    /**
     * 私有构造方法，防止实例化
     */
    private DateUtil() {
    }

    /**
     * 将日期格式化为完整的日期时间字符串
     * 格式：yyyy-MM-dd HH:mm:ss
     *
     * @param date 待格式化的日期对象
     * @return 格式化后的日期时间字符串，若date为null则返回空字符串
     */
    public static String formatDateTime(Date date) {
        if (date == null) {
            return "";
        }
        SimpleDateFormat sdf = new SimpleDateFormat(DATETIME_PATTERN);
        return sdf.format(date);
    }

    /**
     * 将日期格式化为纯日期字符串
     * 格式：yyyy-MM-dd
     *
     * @param date 待格式化的日期对象
     * @return 格式化后的日期字符串，若date为null则返回空字符串
     */
    public static String formatDate(Date date) {
        if (date == null) {
            return "";
        }
        SimpleDateFormat sdf = new SimpleDateFormat(DATE_PATTERN);
        return sdf.format(date);
    }

    /**
     * 将日期按指定格式进行格式化
     *
     * @param date    待格式化的日期对象
     * @param pattern 自定义日期格式，如：yyyy/MM/dd
     * @return 格式化后的日期字符串，若date为null则返回空字符串
     */
    public static String format(Date date, String pattern) {
        if (date == null) {
            return "";
        }
        SimpleDateFormat sdf = new SimpleDateFormat(pattern);
        return sdf.format(date);
    }

    /**
     * 将完整日期时间字符串解析为Date对象
     * 要求字符串格式为：yyyy-MM-dd HH:mm:ss
     *
     * @param dateStr 日期时间字符串
     * @return 解析后的Date对象，解析失败返回null
     */
    public static Date parseDateTime(String dateStr) {
        if (dateStr == null || dateStr.trim().isEmpty()) {
            return null;
        }
        try {
            SimpleDateFormat sdf = new SimpleDateFormat(DATETIME_PATTERN);
            return sdf.parse(dateStr);
        } catch (ParseException e) {
            e.printStackTrace();
            return null;
        }
    }

    /**
     * 将纯日期字符串解析为Date对象
     * 要求字符串格式为：yyyy-MM-dd
     *
     * @param dateStr 日期字符串
     * @return 解析后的Date对象，解析失败返回null
     */
    public static Date parseDate(String dateStr) {
        if (dateStr == null || dateStr.trim().isEmpty()) {
            return null;
        }
        try {
            SimpleDateFormat sdf = new SimpleDateFormat(DATE_PATTERN);
            return sdf.parse(dateStr);
        } catch (ParseException e) {
            e.printStackTrace();
            return null;
        }
    }

    /**
     * 将字符串按指定格式解析为Date对象
     *
     * @param dateStr 日期字符串
     * @param pattern 日期格式
     * @return 解析后的Date对象，解析失败返回null
     */
    public static Date parse(String dateStr, String pattern) {
        if (dateStr == null || dateStr.trim().isEmpty()) {
            return null;
        }
        try {
            SimpleDateFormat sdf = new SimpleDateFormat(pattern);
            return sdf.parse(dateStr);
        } catch (ParseException e) {
            e.printStackTrace();
            return null;
        }
    }

    /**
     * 获取当前时间的完整日期时间字符串
     *
     * @return 当前时间字符串，格式：yyyy-MM-dd HH:mm:ss
     */
    public static String now() {
        return formatDateTime(new Date());
    }

    /**
     * 获取当前日期的纯日期字符串
     *
     * @return 当前日期字符串，格式：yyyy-MM-dd
     */
    public static String today() {
        return formatDate(new Date());
    }
}
