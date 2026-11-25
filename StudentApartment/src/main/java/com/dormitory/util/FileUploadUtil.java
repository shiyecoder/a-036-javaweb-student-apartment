package com.dormitory.util;

import org.springframework.web.multipart.MultipartFile;

import java.io.File;
import java.io.IOException;
import java.util.UUID;

/**
 * 文件上传工具类
 * 提供文件上传、删除等操作
 * 上传文件使用UUID重命名，防止文件名冲突
 *
 * @author dormitory
 */
public class FileUploadUtil {

    /** 文件上传的根目录路径 */
    private static final String UPLOAD_DIR = System.getProperty("user.dir") + "/uploads/";

    /**
     * 私有构造方法，防止实例化
     */
    private FileUploadUtil() {
    }

    /**
     * 获取文件上传的根目录路径
     *
     * @return 上传目录路径字符串
     */
    public static String getUploadDir() {
        return UPLOAD_DIR;
    }

    /**
     * 保存上传文件到服务器磁盘
     * 文件将使用UUID重新命名，保留原始文件扩展名
     * 如果上传目录不存在，会自动创建
     *
     * @param file 前端上传的MultipartFile文件对象
     * @return 保存后的新文件名（UUID + 原始扩展名），上传失败返回null
     */
    public static String saveFile(MultipartFile file) {
        if (file == null || file.isEmpty()) {
            return null;
        }

        /* 获取原始文件名 */
        String originalFilename = file.getOriginalFilename();
        if (originalFilename == null || originalFilename.isEmpty()) {
            return null;
        }

        /* 提取文件扩展名 */
        String extension = "";
        int dotIndex = originalFilename.lastIndexOf(".");
        if (dotIndex > 0) {
            extension = originalFilename.substring(dotIndex);
        }

        /* 使用UUID生成唯一的新文件名，避免文件名重复 */
        String newFileName = UUID.randomUUID().toString().replace("-", "") + extension;

        /* 检查上传目录是否存在，不存在则自动创建 */
        File uploadDir = new File(UPLOAD_DIR);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        /* 将文件写入磁盘 */
        try {
            File destFile = new File(UPLOAD_DIR + newFileName);
            file.transferTo(destFile);
            return newFileName;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }

    /**
     * 删除服务器上的文件
     *
     * @param fileName 要删除的文件名（不含目录路径）
     * @return true-删除成功，false-删除失败或文件不存在
     */
    public static boolean deleteFile(String fileName) {
        if (fileName == null || fileName.isEmpty()) {
            return false;
        }

        File file = new File(UPLOAD_DIR + fileName);
        if (file.exists()) {
            return file.delete();
        }
        return false;
    }
}
