package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

/**
 * 系统菜单实体类
 * 对应数据库表：sys_menu
 * 支持树形结构，通过parentId构建父子关系
 *
 * @author dormitory
 */
public class SysMenu implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 菜单主键ID */
    private Integer id;

    /** 菜单名称 */
    private String menuName;

    /** 父菜单ID，0表示根菜单 */
    private Integer parentId;

    /** 显示顺序 */
    private Integer orderNum;

    /** 请求地址/路由路径 */
    private String url;

    /** 菜单类型：M-目录，C-菜单，F-按钮 */
    private String menuType;

    /** 菜单图标（Font Awesome图标类名） */
    private String icon;

    /** 是否可见：0-可见，1-隐藏 */
    private Integer visible;

    /** 菜单状态：0-正常，1-停用 */
    private Integer status;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段 ========== */

    /** 子菜单列表（树形结构使用，非数据库字段） */
    private List<SysMenu> children;

    public SysMenu() {
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getMenuName() {
        return menuName;
    }

    public void setMenuName(String menuName) {
        this.menuName = menuName;
    }

    public Integer getParentId() {
        return parentId;
    }

    public void setParentId(Integer parentId) {
        this.parentId = parentId;
    }

    public Integer getOrderNum() {
        return orderNum;
    }

    public void setOrderNum(Integer orderNum) {
        this.orderNum = orderNum;
    }

    public String getUrl() {
        return url;
    }

    public void setUrl(String url) {
        this.url = url;
    }

    public String getMenuType() {
        return menuType;
    }

    public void setMenuType(String menuType) {
        this.menuType = menuType;
    }

    public String getIcon() {
        return icon;
    }

    public void setIcon(String icon) {
        this.icon = icon;
    }

    public Integer getVisible() {
        return visible;
    }

    public void setVisible(Integer visible) {
        this.visible = visible;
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

    public List<SysMenu> getChildren() {
        return children;
    }

    public void setChildren(List<SysMenu> children) {
        this.children = children;
    }

    @Override
    public String toString() {
        return "SysMenu{" +
                "id=" + id +
                ", menuName='" + menuName + '\'' +
                ", parentId=" + parentId +
                ", orderNum=" + orderNum +
                ", url='" + url + '\'' +
                ", menuType='" + menuType + '\'' +
                ", icon='" + icon + '\'' +
                ", visible=" + visible +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                '}';
    }
}
