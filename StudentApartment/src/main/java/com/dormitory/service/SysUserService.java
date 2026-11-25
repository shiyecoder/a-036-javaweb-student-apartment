package com.dormitory.service;

import com.dormitory.entity.SysUser;
import com.dormitory.util.PageResult;

import java.util.List;

/**
 * 系统用户服务接口
 * 提供用户相关的业务逻辑处理方法
 * 包含用户登录认证、增删改查、密码修改、头像更新、统计等功能
 *
 * @author dormitory
 */
public interface SysUserService {

    /**
     * 用户登录认证
     * 根据用户名查询用户信息，并对密码进行MD5加密后比对验证
     *
     * @param username 用户登录账号
     * @param password 用户登录密码（明文）
     * @return 认证成功返回用户对象，失败返回null
     */
    SysUser login(String username, String password);

    /**
     * 根据主键ID查询用户信息
     *
     * @param id 用户主键ID
     * @return 用户实体对象，不存在返回null
     */
    SysUser getById(Integer id);

    /**
     * 分页查询用户列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param user     查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(SysUser user, int pageNum, int pageSize);

    /**
     * 新增用户
     * 对密码进行MD5加密后存储，并设置创建时间
     *
     * @param user 用户实体对象
     * @return 影响行数
     */
    int add(SysUser user);

    /**
     * 修改用户信息
     * 自动设置更新时间
     *
     * @param user 用户实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(SysUser user);

    /**
     * 根据主键ID删除用户
     *
     * @param id 用户主键ID
     * @return 影响行数
     */
    int delete(Integer id);

    /**
     * 修改用户密码
     * 先验证旧密码是否正确，再将新密码MD5加密后更新
     *
     * @param id          用户主键ID
     * @param oldPassword 旧密码（明文）
     * @param newPassword 新密码（明文）
     * @return 影响行数，旧密码验证失败返回-1
     */
    int updatePassword(Integer id, String oldPassword, String newPassword);

    /**
     * 更新用户头像
     *
     * @param id     用户主键ID
     * @param avatar 新头像文件路径
     * @return 影响行数
     */
    int updateAvatar(Integer id, String avatar);

    /**
     * 统计系统用户总数
     *
     * @return 用户总数
     */
    int countTotal();

    /**
     * 根据角色ID统计用户数量
     *
     * @param roleId 角色ID
     * @return 该角色下的用户数量
     */
    int countByRoleId(Integer roleId);

    /**
     * 查询所有学生用户列表
     *
     * @return 学生用户列表
     */
    List<SysUser> getStudents();
}
