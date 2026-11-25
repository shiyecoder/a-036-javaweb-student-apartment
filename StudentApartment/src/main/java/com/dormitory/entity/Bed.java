package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;

/**
 * 床位实体类
 * 对应数据库表：bed
 * 用于存储宿舍床位的基本信息，关联房间表和楼栋表
 *
 * @author dormitory
 */
public class Bed implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 床位主键ID */
    private Integer id;

    /** 所属房间ID，关联room表 */
    private Integer roomId;

    /** 床位编号，如：1号床、2号床 */
    private String bedNumber;

    /** 床位状态：0-空闲，1-已入住 */
    private Integer status;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段（关联查询使用） ========== */

    /** 房间号（非数据库字段，关联查询时使用） */
    private String roomNumber;

    /** 楼栋名称（非数据库字段，关联查询时使用） */
    private String buildingName;

    /** 所属楼栋ID（非数据库字段，关联查询时使用） */
    private Integer buildingId;

    /* ========== 构造方法 ========== */

    public Bed() {
    }

    /* ========== Getter / Setter 方法 ========== */

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getRoomId() {
        return roomId;
    }

    public void setRoomId(Integer roomId) {
        this.roomId = roomId;
    }

    public String getBedNumber() {
        return bedNumber;
    }

    public void setBedNumber(String bedNumber) {
        this.bedNumber = bedNumber;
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

    public String getRoomNumber() {
        return roomNumber;
    }

    public void setRoomNumber(String roomNumber) {
        this.roomNumber = roomNumber;
    }

    public String getBuildingName() {
        return buildingName;
    }

    public void setBuildingName(String buildingName) {
        this.buildingName = buildingName;
    }

    public Integer getBuildingId() {
        return buildingId;
    }

    public void setBuildingId(Integer buildingId) {
        this.buildingId = buildingId;
    }

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "Bed{" +
                "id=" + id +
                ", roomId=" + roomId +
                ", bedNumber='" + bedNumber + '\'' +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", roomNumber='" + roomNumber + '\'' +
                ", buildingName='" + buildingName + '\'' +
                ", buildingId=" + buildingId +
                '}';
    }
}
