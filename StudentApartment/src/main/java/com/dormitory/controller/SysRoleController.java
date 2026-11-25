package com.dormitory.controller;

import com.dormitory.entity.SysRole;
import com.dormitory.service.SysRoleMenuService;
import com.dormitory.service.SysRoleService;
import com.dormitory.util.PageResult;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.ArrayList;
import java.util.List;

/**
 * 系统角色管理控制器
 * 处理角色的增删改查、分页查询、菜单权限分配等请求
 * 提供角色管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/role")
public class SysRoleController {

    /** 角色服务，处理角色相关业务逻辑 */
    @Autowired
    private SysRoleService sysRoleService;

    /** 角色-菜单关联服务，处理菜单权限分配 */
    @Autowired
    private SysRoleMenuService sysRoleMenuService;

    /**
     * 跳转到角色列表页面
     *
     * @return 角色列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "role/list";
    }

    /**
     * 分页查询角色列表
     * 支持按角色名称、角色标识、状态等条件动态筛选
     *
     * @param role  查询条件（通过表单字段自动绑定到SysRole对象）
     * @param page  当前页码，默认值为1
     * @param limit 每页显示条数，默认值为10
     * @return 分页结果，包含角色列表数据和总条数
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public PageResult list(SysRole role,
                           @RequestParam(defaultValue = "1") int page,
                           @RequestParam(defaultValue = "10") int limit) {
        return sysRoleService.list(role, page, limit);
    }

    /**
     * 跳转到角色新增/编辑表单页面
     * 如果传入了id参数，则加载对应角色数据用于编辑；否则为新增模式
     *
     * @param id    角色主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 角色表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            SysRole role = sysRoleService.getById(id);
            model.addAttribute("role", role);
        }
        return "role/form";
    }

    /**
     * 保存角色信息（新增或修改）
     * 根据角色对象中是否包含id来判断是新增还是修改操作
     *
     * @param role 角色实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(SysRole role) {
        try {
            int rows;
            if (role.getId() == null) {
                rows = sysRoleService.add(role);
            } else {
                rows = sysRoleService.update(role);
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
     * 删除角色
     *
     * @param id 要删除的角色主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，角色ID不能为空");
        }

        int rows = sysRoleService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }

    /**
     * 获取所有角色列表
     * 用于下拉选择框等场景，返回所有角色信息
     *
     * @return 所有角色列表
     */
    @RequestMapping(value = "/all", method = RequestMethod.GET)
    @ResponseBody
    public Result all() {
        List<SysRole> roles = sysRoleService.getAll();
        return Result.success(roles);
    }

    /**
     * 跳转到菜单权限分配页面
     * 加载指定角色信息并传递到页面
     *
     * @param roleId 角色ID
     * @param model  Spring MVC模型对象
     * @return 菜单权限分配页面视图名称
     */
    @RequestMapping(value = "/assignMenu", method = RequestMethod.GET)
    public String assignMenuPage(Integer roleId, Model model) {
        if (roleId != null) {
            SysRole role = sysRoleService.getById(roleId);
            model.addAttribute("role", role);
        }
        return "role/assignMenu";
    }

    /**
     * 保存角色的菜单权限分配
     * 接收逗号分隔的菜单ID字符串，解析后批量保存角色-菜单关联关系
     *
     * @param roleId  角色ID
     * @param menuIds 菜单ID列表（逗号分隔的字符串，如 "1,2,3,4"）
     * @return 操作结果
     */
    @RequestMapping(value = "/assignMenu", method = RequestMethod.POST)
    @ResponseBody
    public Result assignMenu(Integer roleId, String menuIds) {
        if (roleId == null) {
            return Result.error("参数错误，角色ID不能为空");
        }

        /* 解析逗号分隔的菜单ID字符串为Integer列表 */
        List<Integer> menuIdList = new ArrayList<>();
        if (menuIds != null && !menuIds.trim().isEmpty()) {
            String[] idArr = menuIds.split(",");
            for (String idStr : idArr) {
                String trimmed = idStr.trim();
                if (!trimmed.isEmpty()) {
                    menuIdList.add(Integer.parseInt(trimmed));
                }
            }
        }

        try {
            sysRoleMenuService.assignMenus(roleId, menuIdList);
            return Result.success();
        } catch (Exception e) {
            return Result.error("菜单分配失败：" + e.getMessage());
        }
    }

    /**
     * 获取指定角色已分配的菜单ID列表
     * 用于菜单权限分配页面回显已勾选的菜单
     *
     * @param roleId 角色ID
     * @return 已分配的菜单ID列表
     */
    @RequestMapping(value = "/menuIds", method = RequestMethod.GET)
    @ResponseBody
    public Result menuIds(Integer roleId) {
        if (roleId == null) {
            return Result.error("参数错误，角色ID不能为空");
        }

        List<Integer> menuIds = sysRoleMenuService.getMenuIdsByRoleId(roleId);
        return Result.success(menuIds);
    }
}
