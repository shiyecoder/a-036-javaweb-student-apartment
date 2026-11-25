package com.dormitory.controller;

import com.dormitory.entity.SysUser;
import com.dormitory.service.SysUserService;
import com.dormitory.util.PageResult;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.List;

/**
 * 系统用户管理控制器
 * 处理用户的增删改查、分页查询、学生列表查询等请求
 * 提供用户管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/user")
public class SysUserController {

    /** 用户服务，处理用户相关业务逻辑 */
    @Autowired
    private SysUserService sysUserService;

    /**
     * 跳转到用户列表页面
     *
     * @return 用户列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "user/list";
    }

    /**
     * 分页查询用户列表
     * 支持按用户名、真实姓名、角色ID、状态等条件动态筛选
     *
     * @param user  查询条件（通过表单字段自动绑定到SysUser对象）
     * @param page  当前页码，默认值为1
     * @param limit 每页显示条数，默认值为10
     * @return 分页结果，包含用户列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(SysUser user,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit) {
        return sysUserService.list(user, page, limit);
    }

    /**
     * 跳转到用户新增/编辑表单页面
     * 如果传入了id参数，则加载对应用户数据用于编辑；否则为新增模式
     *
     * @param id    用户主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 用户表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        /* 如果是编辑操作，根据ID查询用户信息并传递到页面 */
        if (id != null) {
            SysUser user = sysUserService.getById(id);
            model.addAttribute("user", user);
        }
        return "user/form";
    }

    /**
     * 保存用户信息（新增或修改）
     * 根据用户对象中是否包含id来判断是新增还是修改操作
     *
     * @param user 用户实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(SysUser user) {
        try {
            int rows;
            if (user.getId() == null) {
                /* 新增用户 */
                rows = sysUserService.add(user);
            } else {
                /* 修改用户 */
                rows = sysUserService.update(user);
            }

            if (rows > 0) {
                return Result.success();
            }
            return Result.error("操作失败，请稍后重试");
        } catch (Exception e) {
            return Result.error("操作失败：" + e.getMessage());
        }
    }

    /**
     * 删除用户
     *
     * @param id 要删除的用户主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，用户ID不能为空");
        }

        int rows = sysUserService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }

    /**
     * 获取学生用户列表
     * 用于下拉选择框等场景，返回所有角色为学生的用户
     *
     * @return 学生用户列表
     */
    @RequestMapping(value = "/students", method = RequestMethod.GET)
    @ResponseBody
    public Result students() {
        List<SysUser> students = sysUserService.getStudents();
        return Result.success(students);
    }
}
