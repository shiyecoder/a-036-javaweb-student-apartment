package com.dormitory.controller;

import com.dormitory.entity.SysUser;
import com.dormitory.service.SysUserService;
import com.dormitory.util.MD5Util;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;

/**
 * 登录控制器
 * 处理用户登录、注册、退出登录等认证相关请求
 * 负责管理用户会话，维护登录状态
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/")
public class LoginController {

    /** 用户服务，处理用户认证和注册业务 */
    @Autowired
    private SysUserService sysUserService;

    /**
     * 跳转到登录页面
     * 系统首页默认跳转到登录页
     *
     * @return 登录页面视图名称
     */
    @RequestMapping(value = "/", method = RequestMethod.GET)
    public String loginPage() {
        return "login";
    }

    /**
     * 跳转到注册页面
     *
     * @return 注册页面视图名称
     */
    @RequestMapping(value = "/register", method = RequestMethod.GET)
    public String registerPage() {
        return "register";
    }

    /**
     * 用户登录认证
     * 根据用户名和密码进行身份验证，验证通过后将用户信息存入Session
     *
     * @param username 用户登录账号
     * @param password 用户登录密码（明文）
     * @param session  当前会话对象，用于存储登录用户信息
     * @return 登录结果：成功返回用户信息，失败返回错误提示
     */
    @RequestMapping(value = "/login", method = RequestMethod.POST)
    @ResponseBody
    public Result login(String username, String password, HttpSession session) {
        /* 参数校验 */
        if (username == null || username.trim().isEmpty()) {
            return Result.error("用户名不能为空");
        }
        if (password == null || password.trim().isEmpty()) {
            return Result.error("密码不能为空");
        }

        /* 调用服务层进行登录认证 */
        SysUser loginUser = sysUserService.login(username, password);
        if (loginUser == null) {
            return Result.error("用户名或密码错误");
        }

        /* 检查账号是否被禁用 */
        if (loginUser.getStatus() != null && loginUser.getStatus() == 1) {
            return Result.error("该账号已被禁用，请联系管理员");
        }

        /* 登录成功，将用户信息存入Session */
        session.setAttribute("loginUser", loginUser);
        loginUser.setPassword(null);
        return Result.success(loginUser);
    }

    /**
     * 学生用户自主注册
     * 注册时默认角色为学生（roleId=3），密码使用MD5加密存储
     *
     * @param user 用户注册信息
     * @return 注册结果
     */
    @RequestMapping(value = "/register", method = RequestMethod.POST)
    @ResponseBody
    public Result register(SysUser user) {
        /* 参数校验 */
        if (user.getUsername() == null || user.getUsername().trim().isEmpty()) {
            return Result.error("用户名不能为空");
        }
        if (user.getPassword() == null || user.getPassword().trim().isEmpty()) {
            return Result.error("密码不能为空");
        }

        /* 设置默认角色为学生（roleId=3） */
        user.setRoleId(3);
        /* 设置账号状态为正常 */
        user.setStatus(0);

        try {
            /* 调用服务层新增用户 */
            int rows = sysUserService.add(user);
            if (rows > 0) {
                return Result.success();
            }
            return Result.error("注册失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("注册失败，用户名可能已存在");
        }
    }

    /**
     * 用户退出登录
     * 销毁当前会话，清除所有登录信息后重定向到登录页
     *
     * @param session 当前会话对象
     * @return 重定向到登录页
     */
    @RequestMapping(value = "/logout", method = RequestMethod.GET)
    public String logout(HttpSession session) {
        /* 销毁当前会话，清除所有Session属性 */
        session.invalidate();
        return "redirect:/";
    }

    /**
     * 跳转到系统首页（主页面）
     * 进入系统主界面前需要检查登录状态，未登录则重定向到登录页
     *
     * @param session 当前会话对象
     * @return 首页视图名称或重定向到登录页
     */
    @RequestMapping(value = "/index", method = RequestMethod.GET)
    public String index(HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser == null) {
            return "redirect:/";
        }
        if (loginUser.getRoleId() != null && loginUser.getRoleId() == 3) {
            return "index_student";
        }
        return "index";
    }
}
