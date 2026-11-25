package com.dormitory.service.impl;

import com.dormitory.entity.SysRole;
import com.dormitory.mapper.SysRoleMapper;
import com.dormitory.service.SysRoleService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 系统角色服务实现类
 * 实现角色相关的业务逻辑，包括角色的增删改查、分页查询等
 *
 * @author dormitory
 */
@Service
public class SysRoleServiceImpl implements SysRoleService {

    @Autowired
    private SysRoleMapper sysRoleMapper;

    /**
     * 根据主键ID查询角色信息
     */
    @Override
    public SysRole getById(Integer id) {
        return sysRoleMapper.selectById(id);
    }

    /**
     * 分页查询角色列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(SysRole role, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<SysRole> list = sysRoleMapper.selectList(role);
        /* 使用PageInfo封装分页信息 */
        PageInfo<SysRole> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 查询所有角色列表（不分页）
     * 用于角色下拉选择框等场景
     */
    @Override
    public List<SysRole> getAll() {
        return sysRoleMapper.selectAll();
    }

    /**
     * 新增角色
     */
    @Override
    public int add(SysRole role) {
        return sysRoleMapper.insert(role);
    }

    /**
     * 修改角色信息
     */
    @Override
    public int update(SysRole role) {
        return sysRoleMapper.update(role);
    }

    /**
     * 根据主键ID删除角色
     */
    @Override
    public int delete(Integer id) {
        return sysRoleMapper.deleteById(id);
    }
}
