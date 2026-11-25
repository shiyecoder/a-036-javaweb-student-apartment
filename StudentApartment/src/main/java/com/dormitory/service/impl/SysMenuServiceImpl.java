package com.dormitory.service.impl;

import com.dormitory.entity.SysMenu;
import com.dormitory.mapper.SysMenuMapper;
import com.dormitory.service.SysMenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

/**
 * 系统菜单服务实现类
 * 实现菜单相关的业务逻辑，包括菜单的增删改查、树形结构构建等
 * 支持根据角色获取对应的菜单树，用于动态渲染侧边栏导航
 *
 * @author dormitory
 */
@Service
public class SysMenuServiceImpl implements SysMenuService {

    @Autowired
    private SysMenuMapper sysMenuMapper;

    /**
     * 根据主键ID查询菜单信息
     */
    @Override
    public SysMenu getById(Integer id) {
        return sysMenuMapper.selectById(id);
    }

    /**
     * 查询所有菜单列表（平铺结构，不构建树形）
     */
    @Override
    public List<SysMenu> getAll() {
        return sysMenuMapper.selectAll();
    }

    /**
     * 获取完整的菜单树
     * 1. 查询所有菜单列表
     * 2. 过滤掉隐藏菜单（status=1表示隐藏）
     * 3. 从根节点开始递归构建树形结构
     */
    @Override
    public List<SysMenu> getMenuTree() {
        /* 查询所有菜单数据 */
        List<SysMenu> allMenus = sysMenuMapper.selectAll();
        /* 构建树形结构并返回 */
        return buildMenuTree(allMenus);
    }

    /**
     * 根据角色ID获取菜单树
     * 1. 查询该角色关联的所有菜单
     * 2. 过滤掉隐藏菜单
     * 3. 构建树形结构
     */
    @Override
    public List<SysMenu> getMenuTreeByRoleId(Integer roleId) {
        /* 查询指定角色拥有的菜单数据 */
        List<SysMenu> roleMenus = sysMenuMapper.selectMenusByRoleId(roleId);
        /* 构建树形结构并返回 */
        return buildMenuTree(roleMenus);
    }

    /**
     * 新增菜单
     */
    @Override
    public int add(SysMenu menu) {
        return sysMenuMapper.insert(menu);
    }

    /**
     * 修改菜单信息
     */
    @Override
    public int update(SysMenu menu) {
        return sysMenuMapper.update(menu);
    }

    /**
     * 根据主键ID删除菜单
     */
    @Override
    public int delete(Integer id) {
        return sysMenuMapper.deleteById(id);
    }

    /**
     * 将平铺的菜单列表构建为树形结构
     * 处理步骤：
     * 1. 过滤掉状态为隐藏（status=1）的菜单
     * 2. 从过滤后的列表中找出所有根节点（parentId=0）
     * 3. 递归为每个根节点查找并设置子菜单
     *
     * @param allMenus 所有菜单的平铺列表
     * @return 树形结构的菜单列表（仅包含根节点，子节点通过children属性嵌套）
     */
    private List<SysMenu> buildMenuTree(List<SysMenu> allMenus) {
        if (allMenus == null || allMenus.isEmpty()) {
            return new ArrayList<>();
        }
        /* 过滤掉隐藏菜单（status=1）和按钮类型菜单（menu_type=F） */
        List<SysMenu> visibleMenus = new ArrayList<>();
        for (SysMenu menu : allMenus) {
            if ((menu.getStatus() == null || menu.getStatus() != 1)
                    && !"F".equals(menu.getMenuType())) {
                visibleMenus.add(menu);
            }
        }
        /* 找出所有根节点菜单（parentId为0的菜单） */
        List<SysMenu> rootMenus = new ArrayList<>();
        for (SysMenu menu : visibleMenus) {
            if (menu.getParentId() != null && menu.getParentId() == 0) {
                rootMenus.add(menu);
            }
        }
        /* 为每个根节点递归查找子菜单 */
        for (SysMenu rootMenu : rootMenus) {
            rootMenu.setChildren(findChildren(rootMenu.getId(), visibleMenus));
        }
        return rootMenus;
    }

    /**
     * 递归查找指定父菜单下的所有子菜单
     * 遍历所有菜单，找出parentId等于指定父ID的菜单作为子节点
     * 对每个子节点递归调用，继续查找其下级子菜单
     *
     * @param parentId 父菜单ID
     * @param allMenus 所有可见菜单的列表
     * @return 子菜单列表
     */
    private List<SysMenu> findChildren(Integer parentId, List<SysMenu> allMenus) {
        List<SysMenu> children = new ArrayList<>();
        for (SysMenu menu : allMenus) {
            if (menu.getParentId() != null && menu.getParentId().equals(parentId)) {
                /* 递归查找当前子菜单的下级子菜单 */
                menu.setChildren(findChildren(menu.getId(), allMenus));
                children.add(menu);
            }
        }
        return children;
    }
}
