package com.dormitory.mapper;

import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 角色-菜单关联Mapper接口
 * 提供对sys_role_menu中间表的数据库操作方法
 * 用于管理角色与菜单之间的多对多关系
 *
 * @author dormitory
 */
public interface SysRoleMenuMapper {

    /**
     * 根据角色ID查询该角色关联的所有菜单ID
     *
     * @param roleId 角色ID
     * @return 菜单ID列表
     */
    List<Integer> selectMenuIdsByRoleId(Integer roleId);

    /**
     * 批量插入角色-菜单关联记录
     * 为指定角色批量分配菜单权限
     *
     * @param roleId  角色ID
     * @param menuIds 菜单ID列表
     * @return 影响行数
     */
    int insertBatch(@Param("roleId") Integer roleId, @Param("menuIds") List<Integer> menuIds);

    /**
     * 根据角色ID删除所有关联的菜单记录
     * 通常在重新分配菜单权限前先执行此操作
     *
     * @param roleId 角色ID
     * @return 影响行数
     */
    int deleteByRoleId(Integer roleId);
}
