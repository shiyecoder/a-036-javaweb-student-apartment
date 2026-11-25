package com.dormitory.controller;

import com.dormitory.util.FileUploadUtil;
import com.dormitory.util.Result;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;

/**
 * 通用文件控制器
 * 提供文件上传和文件预览/下载接口，供系统中各模块调用
 * 上传的文件使用UUID重命名存储到D盘项目同名目录
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/file")
public class FileController {

    /**
     * 通用文件上传接口
     * 接收前端上传的文件，保存到服务器指定目录
     * 文件使用UUID重命名以避免文件名冲突
     *
     * @param file 上传的文件对象（MultipartFile类型）
     * @return 操作结果，成功时data中包含文件的访问路径
     */
    @RequestMapping(value = "/upload", method = RequestMethod.POST)
    @ResponseBody
    public Result upload(@RequestParam("file") MultipartFile file) {
        if (file == null || file.isEmpty()) {
            return Result.error("请选择要上传的文件");
        }

        String fileName = FileUploadUtil.saveFile(file);
        if (fileName == null) {
            return Result.error("文件上传失败，请稍后重试");
        }

        String filePath = "/uploads/" + fileName;
        return Result.success(filePath);
    }

    /**
     * 文件预览/显示接口
     * 根据文件路径读取文件并输出到响应流，用于图片显示和文件预览
     * 支持常见图片格式（jpg、png、gif）及其他文件类型
     *
     * @param path     文件相对路径，格式如 /uploads/xxxxx.jpg
     * @param response HTTP响应对象，用于输出文件流
     */
    @RequestMapping(value = "/preview", method = RequestMethod.GET)
    public void preview(@RequestParam("path") String path, HttpServletResponse response) {
        if (path == null || path.isEmpty()) {
            return;
        }

        /* 从路径中提取文件名 */
        String fileName = path;
        if (path.startsWith("/uploads/")) {
            fileName = path.substring("/uploads/".length());
        }

        File file = new File(FileUploadUtil.getUploadDir() + fileName);
        try {
            String canonicalPath = file.getCanonicalPath();
            String uploadDir = new File(FileUploadUtil.getUploadDir()).getCanonicalPath();
            if (!canonicalPath.startsWith(uploadDir)) {
                response.setStatus(HttpServletResponse.SC_FORBIDDEN);
                return;
            }
        } catch (IOException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;
        }
        if (!file.exists()) {
            response.setStatus(HttpServletResponse.SC_NOT_FOUND);
            return;
        }

        /* 根据文件扩展名设置Content-Type */
        String ext = fileName.substring(fileName.lastIndexOf(".") + 1).toLowerCase();
        switch (ext) {
            case "jpg":
            case "jpeg":
                response.setContentType("image/jpeg");
                break;
            case "png":
                response.setContentType("image/png");
                break;
            case "gif":
                response.setContentType("image/gif");
                break;
            case "bmp":
                response.setContentType("image/bmp");
                break;
            case "pdf":
                response.setContentType("application/pdf");
                break;
            default:
                response.setContentType("application/octet-stream");
                break;
        }

        /* 读取文件并写入响应输出流 */
        try (FileInputStream fis = new FileInputStream(file);
             OutputStream os = response.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
            os.flush();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}
