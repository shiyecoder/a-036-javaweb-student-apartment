package com.dormitory.service;

import com.dormitory.entity.SysMenu;

import java.util.List;

/**
 * 系统菜单服务接口
 * 提供菜单相关的业务逻辑处理方法
 * 包含菜单的增删改查、菜单树构建、根据角色获取菜单树等功能
 *
 * @author dormitory
 */
public interface SysMenuService {

    /**
     * 根据主键ID查询菜单信息
     *
     * @param id 菜单主键ID
     * @return 菜单实体对象，不存在返回null
     */
    SysMenu getById(Integer id);

    /**
     * 查询所有菜单列表（不构建树形结构）
     *
     * @return 所有菜单的平铺列表
     */
    List<SysMenu> getAll();

    /**
     * 获取完整的菜单树
     * 从所有菜单中构建树形结构，过滤掉隐藏菜单（status=1）
     * 根节点为parentId=0的菜单
     *
     * @return 树形结构的菜单列表
     */
    List<SysMenu> getMenuTree();

    /**
     * 根据角色ID获取菜单树
     * 只返回该角色拥有权限的菜单，并构建树形结构
     * 过滤掉隐藏菜单（status=1）
     *
     * @param roleId 角色ID
     * @return 该角色对应的树形菜单列表
     */
    List<SysMenu> getMenuTreeByRoleId(Integer roleId);

    /**
     * 新增菜单
     *
     * @param menu 菜单实体对象
     * @return 影响行数
     */
    int add(SysMenu menu);

    /**
     * 修改菜单信息
     *
     * @param menu 菜单实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(SysMenu menu);

    /**
     * 根据主键ID删除菜单
     *
     * @param id 菜单主键ID
     * @return 影响行数
     */
    int delete(Integer id);
}
