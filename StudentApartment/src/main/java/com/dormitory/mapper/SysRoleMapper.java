package com.dormitory.mapper;

import com.dormitory.entity.SysRole;

import java.util.List;

/**
 * 系统角色Mapper接口
 * 提供对sys_role表的数据库操作方法
 * 包含角色的增删改查、条件查询等功能
 *
 * @author dormitory
 */
public interface SysRoleMapper {

    /**
     * 根据主键ID查询角色信息
     *
     * @param id 角色主键ID
     * @return 角色实体对象，不存在返回null
     */
    SysRole selectById(Integer id);

    /**
     * 根据条件动态查询角色列表
     * 支持按角色名称、角色标识键、状态等条件筛选
     *
     * @param role 查询条件封装对象
     * @return 符合条件的角色列表
     */
    List<SysRole> selectList(SysRole role);

    /**
     * 查询所有角色列表（不带条件过滤）
     * 通常用于下拉选择框等场景
     *
     * @return 所有角色列表
     */
    List<SysRole> selectAll();

    /**
     * 新增角色记录
     *
     * @param role 角色实体对象
     * @return 影响行数
     */
    int insert(SysRole role);

    /**
     * 动态更新角色信息
     * 仅更新非空字段
     *
     * @param role 角色实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(SysRole role);

    /**
     * 根据主键ID删除角色记录
     *
     * @param id 角色主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);
}
