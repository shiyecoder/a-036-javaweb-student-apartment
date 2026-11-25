package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

/**
 * 系统角色实体类
 * 对应数据库表：sys_role
 * 用于存储系统中的角色信息，如超级管理员、宿管员、学生等
 *
 * @author dormitory
 */
public class SysRole implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 角色主键ID */
    private Integer id;

    /** 角色名称，如：超级管理员、宿管员、学生 */
    private String roleName;

    /** 角色标识键，如：admin、dormManager、student */
    private String roleKey;

    /** 角色描述信息 */
    private String description;

    /** 角色状态：0-正常，1-禁用 */
    private Integer status;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段（关联查询使用） ========== */

    /** 角色关联的菜单ID集合（非数据库字段，用于权限分配） */
    private List<Integer> menuIds;

    /* ========== 构造方法 ========== */

    public SysRole() {
    }

    /* ========== Getter / Setter 方法 ========== */

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getRoleName() {
        return roleName;
    }

    public void setRoleName(String roleName) {
        this.roleName = roleName;
    }

    public String getRoleKey() {
        return roleKey;
    }

    public void setRoleKey(String roleKey) {
        this.roleKey = roleKey;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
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

    public List<Integer> getMenuIds() {
        return menuIds;
    }

    public void setMenuIds(List<Integer> menuIds) {
        this.menuIds = menuIds;
    }

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "SysRole{" +
                "id=" + id +
                ", roleName='" + roleName + '\'' +
                ", roleKey='" + roleKey + '\'' +
                ", description='" + description + '\'' +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", menuIds=" + menuIds +
                '}';
    }
}
