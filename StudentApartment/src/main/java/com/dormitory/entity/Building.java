package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;

/**
 * 宿舍楼栋实体类
 * 对应数据库表：building
 * 用于存储宿舍楼栋的基本信息
 *
 * @author dormitory
 */
public class Building implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 楼栋主键ID */
    private Integer id;

    /** 楼栋名称 */
    private String buildingName;

    /** 楼栋编号 */
    private String buildingCode;

    /** 楼栋层数 */
    private Integer floorCount;

    /** 性别限制：0-不限，1-男，2-女 */
    private Integer genderLimit;

    /** 楼栋描述信息 */
    private String description;

    /** 楼栋图片路径 */
    private String image;

    /** 楼栋状态：0-正常，1-禁用 */
    private Integer status;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 构造方法 ========== */

    public Building() {
    }

    /* ========== Getter / Setter 方法 ========== */

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getBuildingName() {
        return buildingName;
    }

    public void setBuildingName(String buildingName) {
        this.buildingName = buildingName;
    }

    public String getBuildingCode() {
        return buildingCode;
    }

    public void setBuildingCode(String buildingCode) {
        this.buildingCode = buildingCode;
    }

    public Integer getFloorCount() {
        return floorCount;
    }

    public void setFloorCount(Integer floorCount) {
        this.floorCount = floorCount;
    }

    public Integer getGenderLimit() {
        return genderLimit;
    }

    public void setGenderLimit(Integer genderLimit) {
        this.genderLimit = genderLimit;
    }

    public String getImage() {
        return image;
    }

    public void setImage(String image) {
        this.image = image;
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

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "Building{" +
                "id=" + id +
                ", buildingName='" + buildingName + '\'' +
                ", buildingCode='" + buildingCode + '\'' +
                ", floorCount=" + floorCount +
                ", genderLimit=" + genderLimit +
                ", description='" + description + '\'' +
                ", image='" + image + '\'' +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                '}';
    }
}
