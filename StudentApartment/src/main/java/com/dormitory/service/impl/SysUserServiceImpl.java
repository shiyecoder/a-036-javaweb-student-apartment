package com.dormitory.service.impl;

import com.dormitory.entity.SysUser;
import com.dormitory.mapper.SysUserMapper;
import com.dormitory.service.SysUserService;
import com.dormitory.util.MD5Util;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

/**
 * 系统用户服务实现类
 * 实现用户相关的业务逻辑，包括登录认证、增删改查、密码修改、头像更新等
 * 密码采用MD5加密方式进行存储和校验
 *
 * @author dormitory
 */
@Service
public class SysUserServiceImpl implements SysUserService {

    @Autowired
    private SysUserMapper sysUserMapper;

    /**
     * 用户登录认证
     * 1. 根据用户名查询用户信息
     * 2. 如果用户不存在，返回null
     * 3. 将输入的密码进行MD5加密后与数据库中的密码进行比对
     * 4. 密码匹配则返回用户对象，不匹配则返回null
     */
    @Override
    public SysUser login(String username, String password) {
        /* 根据用户名查询用户信息 */
        SysUser user = sysUserMapper.selectByUsername(username);
        if (user == null) {
            return null;
        }
        /* 将明文密码进行MD5加密后与数据库中存储的密文进行比对 */
        String encryptedPassword = MD5Util.md5(password);
        if (encryptedPassword.equals(user.getPassword())) {
            return user;
        }
        return null;
    }

    /**
     * 根据主键ID查询用户信息
     */
    @Override
    public SysUser getById(Integer id) {
        return sysUserMapper.selectById(id);
    }

    /**
     * 分页查询用户列表
     * 使用PageHelper插件实现物理分页
     * PageHelper.startPage必须在查询方法之前调用
     */
    @Override
    public PageResult list(SysUser user, int pageNum, int pageSize) {
        /* 设置分页参数，PageHelper会自动拦截下一次查询并添加分页SQL */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行查询操作，PageHelper自动在SQL末尾添加LIMIT语句 */
        List<SysUser> list = sysUserMapper.selectList(user);
        /* 使用PageInfo封装查询结果，获取总记录数等分页信息 */
        PageInfo<SysUser> pageInfo = new PageInfo<>(list);
        /* 构建分页返回结果，code=0表示成功 */
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 新增用户
     * 对密码进行MD5加密后存储，防止明文密码泄露
     * 同时设置创建时间为当前系统时间
     */
    @Override
    public int add(SysUser user) {
        /* 对用户密码进行MD5加密后存储 */
        user.setPassword(MD5Util.md5(user.getPassword()));
        /* 设置创建时间为当前时间 */
        user.setCreateTime(new Date());
        return sysUserMapper.insert(user);
    }

    /**
     * 修改用户信息
     * 自动设置更新时间为当前系统时间
     */
    @Override
    public int update(SysUser user) {
        /* 设置更新时间为当前时间 */
        user.setUpdateTime(new Date());
        return sysUserMapper.update(user);
    }

    /**
     * 根据主键ID删除用户
     */
    @Override
    public int delete(Integer id) {
        return sysUserMapper.deleteById(id);
    }

    /**
     * 修改用户密码
     * 1. 先根据ID查询用户信息
     * 2. 将旧密码MD5加密后与数据库中的密码比对，验证旧密码是否正确
     * 3. 验证通过后，将新密码MD5加密后更新到数据库
     * 4. 旧密码验证失败返回-1
     */
    @Override
    public int updatePassword(Integer id, String oldPassword, String newPassword) {
        /* 查询当前用户信息 */
        SysUser user = sysUserMapper.selectById(id);
        if (user == null) {
            return -1;
        }
        /* 验证旧密码是否正确：将输入的旧密码MD5加密后与数据库中的密码比对 */
        String encryptedOldPassword = MD5Util.md5(oldPassword);
        if (!encryptedOldPassword.equals(user.getPassword())) {
            return -1;
        }
        /* 旧密码验证通过，将新密码MD5加密后更新到数据库 */
        String encryptedNewPassword = MD5Util.md5(newPassword);
        return sysUserMapper.updatePassword(id, encryptedNewPassword);
    }

    /**
     * 更新用户头像
     */
    @Override
    public int updateAvatar(Integer id, String avatar) {
        return sysUserMapper.updateAvatar(id, avatar);
    }

    /**
     * 统计系统用户总数
     */
    @Override
    public int countTotal() {
        return sysUserMapper.countTotal();
    }

    /**
     * 根据角色ID统计用户数量
     */
    @Override
    public int countByRoleId(Integer roleId) {
        return sysUserMapper.countByRoleId(roleId);
    }

    /**
     * 查询所有学生用户列表
     */
    @Override
    public List<SysUser> getStudents() {
        return sysUserMapper.selectStudents();
    }
}
