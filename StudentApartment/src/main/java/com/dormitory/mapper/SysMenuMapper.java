package com.dormitory.mapper;

import com.dormitory.entity.SysMenu;

import java.util.List;

/**
 * 系统菜单Mapper接口
 * 提供对sys_menu表的数据库操作方法
 * 包含菜单的增删改查、根据角色查询菜单等功能
 *
 * @author dormitory
 */
public interface SysMenuMapper {

    /**
     * 根据主键ID查询菜单信息
     *
     * @param id 菜单主键ID
     * @return 菜单实体对象，不存在返回null
     */
    SysMenu selectById(Integer id);

    /**
     * 查询所有菜单列表
     * 按排序号升序排列
     *
     * @return 所有菜单列表
     */
    List<SysMenu> selectAll();

    /**
     * 根据角色ID查询该角色关联的菜单列表
     * 通过sys_role_menu中间表进行关联查询
     *
     * @param roleId 角色ID
     * @return 该角色拥有的菜单列表
     */
    List<SysMenu> selectMenusByRoleId(Integer roleId);

    /**
     * 新增菜单记录
     *
     * @param menu 菜单实体对象
     * @return 影响行数
     */
    int insert(SysMenu menu);

    /**
     * 动态更新菜单信息
     * 仅更新非空字段
     *
     * @param menu 菜单实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(SysMenu menu);

    /**
     * 根据主键ID删除菜单记录
     *
     * @param id 菜单主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 根据父菜单ID删除所有子菜单
     * 用于删除父菜单时级联删除子菜单
     *
     * @param parentId 父菜单ID
     * @return 影响行数
     */
    int deleteByParentId(Integer parentId);
}
