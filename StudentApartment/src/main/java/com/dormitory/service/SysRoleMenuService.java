package com.dormitory.service;

import java.util.List;

/**
 * 角色-菜单关联服务接口
 * 提供角色与菜单关联关系的业务逻辑处理方法
 * 包含查询角色菜单ID列表、分配菜单权限等功能
 *
 * @author dormitory
 */
public interface SysRoleMenuService {

    /**
     * 根据角色ID查询该角色关联的所有菜单ID
     *
     * @param roleId 角色ID
     * @return 菜单ID列表
     */
    List<Integer> getMenuIdsByRoleId(Integer roleId);

    /**
     * 为指定角色分配菜单权限
     * 先删除该角色原有的所有菜单关联，再批量插入新的关联关系
     *
     * @param roleId  角色ID
     * @param menuIds 需要分配的菜单ID列表
     * @return 影响行数
     */
    int assignMenus(Integer roleId, List<Integer> menuIds);
}
