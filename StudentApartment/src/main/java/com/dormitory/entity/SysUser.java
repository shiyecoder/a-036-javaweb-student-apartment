package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;

/**
 * 系统用户实体类
 * 对应数据库表：sys_user
 * 用于存储系统中所有用户的基本信息，包括管理员、宿管、学生等
 *
 * @author dormitory
 */
public class SysUser implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 用户主键ID */
    private Integer id;

    /** 用户登录账号 */
    private String username;

    /** 用户登录密码（MD5加密存储） */
    private String password;

    /** 用户真实姓名 */
    private String realName;

    /** 性别：男/女 */
    private String gender;

    /** 联系电话 */
    private String phone;

    /** 电子邮箱 */
    private String email;

    /** 用户头像路径 */
    private String avatar;

    /** 角色ID，关联sys_role表 */
    private Integer roleId;

    /** 账号状态：0-正常，1-禁用 */
    private Integer status;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段（关联查询使用） ========== */

    /** 角色名称（非数据库字段，关联查询时使用） */
    private String roleName;

    /* ========== 构造方法 ========== */

    public SysUser() {
    }

    /* ========== Getter / Setter 方法 ========== */

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getRealName() {
        return realName;
    }

    public void setRealName(String realName) {
        this.realName = realName;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getAvatar() {
        return avatar;
    }

    public void setAvatar(String avatar) {
        this.avatar = avatar;
    }

    public Integer getRoleId() {
        return roleId;
    }

    public void setRoleId(Integer roleId) {
        this.roleId = roleId;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    public String getRoleName() {
        return roleName;
    }

    public void setRoleName(String roleName) {
        this.roleName = roleName;
    }

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "SysUser{" +
                "id=" + id +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", realName='" + realName + '\'' +
                ", gender='" + gender + '\'' +
                ", phone='" + phone + '\'' +
                ", email='" + email + '\'' +
                ", avatar='" + avatar + '\'' +
                ", roleId=" + roleId +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", roleName='" + roleName + '\'' +
                '}';
    }
}
