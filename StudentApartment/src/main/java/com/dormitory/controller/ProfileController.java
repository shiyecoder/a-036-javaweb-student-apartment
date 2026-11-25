package com.dormitory.controller;

import com.dormitory.entity.SysUser;
import com.dormitory.service.SysUserService;
import com.dormitory.util.FileUploadUtil;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;

/**
 * 个人中心控制器
 * 处理当前登录用户的个人信息查看、修改、密码修改、头像上传等请求
 * 所有操作均基于Session中的当前登录用户进行
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/profile")
public class ProfileController {

    /** 用户服务，处理用户信息修改和密码修改等业务 */
    @Autowired
    private SysUserService sysUserService;

    /**
     * 跳转到个人中心页面
     *
     * @return 个人中心页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "profile/index";
    }

    /**
     * 获取当前登录用户的个人信息
     * 从Session中获取登录用户信息并返回
     *
     * @param session 当前会话对象
     * @return 当前登录用户的详细信息
     */
    @RequestMapping(value = "/info", method = RequestMethod.GET)
    @ResponseBody
    public Result info(HttpSession session) {
        /* 从Session中获取当前登录用户 */
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error("用户未登录");
        }

        /* 从数据库重新查询最新的用户信息 */
        SysUser user = sysUserService.getById(loginUser.getId());
        if (user == null) {
            return Result.error("用户信息不存在");
        }

        user.setPassword(null);
        return Result.success(user);
    }

    /**
     * 更新个人信息
     * 修改当前登录用户的基本信息（真实姓名、性别、手机号、邮箱等）
     * 更新成功后同步更新Session中的用户信息
     *
     * @param user    用户实体对象（包含需要更新的字段）
     * @param session 当前会话对象
     * @return 操作结果
     */
    @RequestMapping(value = "/update", method = RequestMethod.POST)
    @ResponseBody
    public Result update(SysUser user, HttpSession session) {
        /* 从Session中获取当前登录用户 */
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error("用户未登录");
        }

        /* 设置用户ID为当前登录用户的ID，防止越权修改 */
        user.setId(loginUser.getId());

        try {
            int rows = sysUserService.update(user);
            if (rows > 0) {
                /* 更新Session中的用户信息，保持会话数据同步 */
                SysUser updatedUser = sysUserService.getById(loginUser.getId());
                session.setAttribute("loginUser", updatedUser);
                return Result.success();
            }
            return Result.error("更新失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("更新失败：" + e.getMessage());
        }
    }

    /**
     * 修改登录密码
     * 先验证旧密码是否正确，正确后将新密码MD5加密存储
     *
     * @param oldPassword 旧密码（明文）
     * @param newPassword 新密码（明文）
     * @param session     当前会话对象
     * @return 操作结果
     */
    @RequestMapping(value = "/updatePassword", method = RequestMethod.POST)
    @ResponseBody
    public Result updatePassword(String oldPassword, String newPassword, HttpSession session) {
        /* 从Session中获取当前登录用户 */
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error("用户未登录");
        }

        /* 参数校验 */
        if (oldPassword == null || oldPassword.trim().isEmpty()) {
            return Result.error("旧密码不能为空");
        }
        if (newPassword == null || newPassword.trim().isEmpty()) {
            return Result.error("新密码不能为空");
        }

        /* 调用服务层修改密码，内部会验证旧密码 */
        int rows = sysUserService.updatePassword(loginUser.getId(), oldPassword, newPassword);
        if (rows == -1) {
            return Result.error("旧密码输入错误");
        }
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("密码修改失败，请稍后重试");
    }

    /**
     * 上传用户头像
     * 将上传的头像文件保存到服务器，更新数据库中的头像路径，
     * 并同步更新Session中的用户头像信息
     *
     * @param file    上传的头像文件（MultipartFile类型）
     * @param session 当前会话对象
     * @return 操作结果，成功时data中包含新头像的访问URL
     */
    @RequestMapping(value = "/uploadAvatar", method = RequestMethod.POST)
    @ResponseBody
    public Result uploadAvatar(@RequestParam("file") MultipartFile file, HttpSession session) {
        /* 从Session中获取当前登录用户 */
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error("用户未登录");
        }

        /* 校验上传文件 */
        if (file == null || file.isEmpty()) {
            return Result.error("请选择要上传的头像文件");
        }

        /* 调用文件上传工具类保存头像文件 */
        String fileName = FileUploadUtil.saveFile(file);
        if (fileName == null) {
            return Result.error("头像上传失败，请稍后重试");
        }

        /* 构建头像访问路径 */
        String avatarUrl = "/uploads/" + fileName;

        /* 更新数据库中的头像路径 */
        int rows = sysUserService.updateAvatar(loginUser.getId(), avatarUrl);
        if (rows > 0) {
            /* 同步更新Session中的用户头像信息 */
            loginUser.setAvatar(avatarUrl);
            session.setAttribute("loginUser", loginUser);
            return Result.success(avatarUrl);
        }
        return Result.error("头像更新失败，请稍后重试");
    }
}
