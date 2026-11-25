package com.dormitory.service;

import com.dormitory.entity.SysRole;
import com.dormitory.util.PageResult;

import java.util.List;

/**
 * 系统角色服务接口
 * 提供角色相关的业务逻辑处理方法
 * 包含角色的增删改查、分页查询、全部查询等功能
 *
 * @author dormitory
 */
public interface SysRoleService {

    /**
     * 根据主键ID查询角色信息
     *
     * @param id 角色主键ID
     * @return 角色实体对象，不存在返回null
     */
    SysRole getById(Integer id);

    /**
     * 分页查询角色列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param role     查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(SysRole role, int pageNum, int pageSize);

    /**
     * 查询所有角色列表（不分页）
     * 通常用于下拉选择框等场景
     *
     * @return 所有角色列表
     */
    List<SysRole> getAll();

    /**
     * 新增角色
     *
     * @param role 角色实体对象
     * @return 影响行数
     */
    int add(SysRole role);

    /**
     * 修改角色信息
     *
     * @param role 角色实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(SysRole role);

    /**
     * 根据主键ID删除角色
     *
     * @param id 角色主键ID
     * @return 影响行数
     */
    int delete(Integer id);
}
