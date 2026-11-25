package com.dormitory.mapper;

import com.dormitory.entity.SysUser;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统用户Mapper接口
 * 提供对sys_user表的数据库操作方法
 * 包含用户的增删改查、条件查询、密码修改、头像更新等功能
 *
 * @author dormitory
 */
public interface SysUserMapper {

    /**
     * 根据主键ID查询用户信息
     *
     * @param id 用户主键ID
     * @return 用户实体对象，不存在返回null
     */
    SysUser selectById(Integer id);

    /**
     * 根据用户名查询用户信息（用于登录验证）
     *
     * @param username 用户登录账号
     * @return 用户实体对象，不存在返回null
     */
    SysUser selectByUsername(String username);

    /**
     * 根据条件动态查询用户列表
     * 支持按用户名、真实姓名、手机号、角色ID、状态等条件筛选
     *
     * @param user 查询条件封装对象
     * @return 符合条件的用户列表
     */
    List<SysUser> selectList(SysUser user);

    /**
     * 新增用户记录
     * 使用useGeneratedKeys回填自增主键
     *
     * @param user 用户实体对象
     * @return 影响行数
     */
    int insert(SysUser user);

    /**
     * 动态更新用户信息
     * 仅更新非空字段，避免覆盖未修改的数据
     *
     * @param user 用户实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(SysUser user);

    /**
     * 修改用户密码
     *
     * @param id       用户主键ID
     * @param password 新密码（MD5加密后）
     * @return 影响行数
     */
    int updatePassword(@Param("id") Integer id, @Param("password") String password);

    /**
     * 更新用户头像路径
     *
     * @param id     用户主键ID
     * @param avatar 新头像文件路径
     * @return 影响行数
     */
    int updateAvatar(@Param("id") Integer id, @Param("avatar") String avatar);

    /**
     * 根据主键ID删除用户记录
     *
     * @param id 用户主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 统计用户总数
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
     * 查询所有学生用户列表（角色ID为3的用户）
     *
     * @return 学生用户列表
     */
    List<SysUser> selectStudents();
}
