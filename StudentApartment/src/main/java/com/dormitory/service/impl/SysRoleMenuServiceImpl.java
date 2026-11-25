package com.dormitory.service.impl;

import com.dormitory.mapper.SysRoleMenuMapper;
import com.dormitory.service.SysRoleMenuService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * 角色-菜单关联服务实现类
 * 实现角色与菜单关联关系的业务逻辑
 * 主要用于角色权限的分配与查询
 *
 * @author dormitory
 */
@Service
public class SysRoleMenuServiceImpl implements SysRoleMenuService {

    @Autowired
    private SysRoleMenuMapper sysRoleMenuMapper;

    /**
     * 根据角色ID查询关联的所有菜单ID
     */
    @Override
    public List<Integer> getMenuIdsByRoleId(Integer roleId) {
        return sysRoleMenuMapper.selectMenuIdsByRoleId(roleId);
    }

    /**
     * 为指定角色分配菜单权限
     * 采用先删后增的策略：
     * 1. 先删除该角色原有的所有菜单关联记录
     * 2. 再批量插入新的菜单关联记录
     * 如果菜单ID列表为空，则仅执行删除操作（清空该角色所有权限）
     */
    @Transactional
    @Override
    public int assignMenus(Integer roleId, List<Integer> menuIds) {
        /* 先删除该角色原有的所有菜单关联 */
        sysRoleMenuMapper.deleteByRoleId(roleId);
        /* 如果新的菜单ID列表不为空，则批量插入新的关联关系 */
        if (menuIds != null && !menuIds.isEmpty()) {
            return sysRoleMenuMapper.insertBatch(roleId, menuIds);
        }
        return 0;
    }
}
