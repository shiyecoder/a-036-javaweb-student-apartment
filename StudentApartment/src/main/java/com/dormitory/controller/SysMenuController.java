package com.dormitory.controller;

import com.dormitory.entity.SysMenu;
import com.dormitory.entity.SysUser;
import com.dormitory.service.SysMenuService;
import com.dormitory.util.Result;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * 系统菜单管理控制器
 * 处理菜单的增删改查、菜单树构建、根据角色获取菜单树等请求
 * 提供菜单管理页面的跳转和数据接口
 *
 * @author dormitory
 */
@Controller
@RequestMapping("/menu")
public class SysMenuController {

    /** 菜单服务，处理菜单相关业务逻辑 */
    @Autowired
    private SysMenuService sysMenuService;

    /**
     * 跳转到菜单列表页面
     *
     * @return 菜单列表页面视图名称
     */
    @RequestMapping(value = "/page", method = RequestMethod.GET)
    public String page() {
        return "menu/list";
    }

    /**
     * 查询所有菜单列表（平铺结构）
     * 返回所有菜单的扁平化列表，包含父菜单信息
     * 适用于菜单管理页面的表格展示
     *
     * @return 所有菜单的平铺列表
     */
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    @ResponseBody
    public Result list() {
        List<SysMenu> menus = sysMenuService.getAll();
        return Result.success(menus);
    }

    /**
     * 获取完整的菜单树
     * 返回树形结构的菜单数据，用于菜单权限分配等场景
     *
     * @return 树形结构的菜单列表
     */
    @RequestMapping(value = "/tree", method = RequestMethod.GET)
    @ResponseBody
    public Result tree() {
        List<SysMenu> menuTree = sysMenuService.getMenuTree();
        return Result.success(menuTree);
    }

    /**
     * 根据当前登录用户的角色获取菜单树
     * 从Session中获取当前登录用户的角色ID，返回该角色有权限访问的菜单树
     * 用于系统左侧导航栏的动态渲染
     *
     * @param session 当前会话对象，用于获取登录用户信息
     * @return 当前用户角色对应的菜单树
     */
    @RequestMapping(value = "/treeByRole", method = RequestMethod.GET)
    @ResponseBody
    public Result treeByRole(HttpSession session) {
        /* 从Session中获取当前登录用户 */
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser == null) {
            return Result.error("用户未登录");
        }

        /* 根据用户角色ID获取对应的菜单树 */
        List<SysMenu> menuTree = sysMenuService.getMenuTreeByRoleId(loginUser.getRoleId());
        return Result.success(menuTree);
    }

    /**
     * 跳转到菜单新增/编辑表单页面
     * 如果传入了id参数，则加载对应菜单数据用于编辑；否则为新增模式
     *
     * @param id    菜单主键ID（可选，编辑时传入）
     * @param model Spring MVC模型对象，用于向页面传递数据
     * @return 菜单表单页面视图名称
     */
    @RequestMapping(value = "/form", method = RequestMethod.GET)
    public String form(Integer id, Model model) {
        if (id != null) {
            SysMenu menu = sysMenuService.getById(id);
            model.addAttribute("menu", menu);
        }
        return "menu/form";
    }

    /**
     * 保存菜单信息（新增或修改）
     * 根据菜单对象中是否包含id来判断是新增还是修改操作
     *
     * @param menu 菜单实体对象（表单提交的数据）
     * @return 操作结果
     */
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    @ResponseBody
    public Result save(SysMenu menu) {
        try {
            int rows;
            if (menu.getId() == null) {
                rows = sysMenuService.add(menu);
            } else {
                rows = sysMenuService.update(menu);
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
     * 删除菜单
     *
     * @param id 要删除的菜单主键ID
     * @return 操作结果
     */
    @RequestMapping(value = "/delete", method = RequestMethod.POST)
    @ResponseBody
    public Result delete(Integer id) {
        if (id == null) {
            return Result.error("参数错误，菜单ID不能为空");
        }

        int rows = sysMenuService.delete(id);
        if (rows > 0) {
            return Result.success();
        }
        return Result.error("删除失败，请稍后重试");
    }
}
