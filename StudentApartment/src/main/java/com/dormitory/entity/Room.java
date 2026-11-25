package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;

/**
 * 宿舍房间实体类
 * 对应数据库表：room
 * 用于存储宿舍房间的基本信息，关联楼栋表
 *
 * @author dormitory
 */
public class Room implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 房间主键ID */
    private Integer id;

    /** 所属楼栋ID，关联building表 */
    private Integer buildingId;

    /** 房间号 */
    private String roomNumber;

    /** 房间类型：单人间/双人间/四人间/六人间 */
    private String roomType;

    /** 床位数（总床位数） */
    private Integer bedCount;

    /** 已使用床位数 */
    private Integer usedCount;

    /** 房间状态：0-空闲，1-部分入住，2-满员，3-维修 */
    private Integer status;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段（关联查询使用） ========== */

    /** 楼栋名称（非数据库字段，关联查询时使用） */
    private String buildingName;

    public Room() {
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getBuildingId() {
        return buildingId;
    }

    public void setBuildingId(Integer buildingId) {
        this.buildingId = buildingId;
    }

    public String getRoomNumber() {
        return roomNumber;
    }

    public void setRoomNumber(String roomNumber) {
        this.roomNumber = roomNumber;
    }

    public String getRoomType() {
        return roomType;
    }

    public void setRoomType(String roomType) {
        this.roomType = roomType;
    }

    public Integer getBedCount() {
        return bedCount;
    }

    public void setBedCount(Integer bedCount) {
        this.bedCount = bedCount;
    }

    public Integer getUsedCount() {
        return usedCount;
    }

    public void setUsedCount(Integer usedCount) {
        this.usedCount = usedCount;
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

    public String getBuildingName() {
        return buildingName;
    }

    public void setBuildingName(String buildingName) {
        this.buildingName = buildingName;
    }

    @Override
    public String toString() {
        return "Room{" +
                "id=" + id +
                ", buildingId=" + buildingId +
                ", roomNumber='" + roomNumber + '\'' +
                ", roomType='" + roomType + '\'' +
                ", bedCount=" + bedCount +
                ", usedCount=" + usedCount +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", buildingName='" + buildingName + '\'' +
                '}';
    }
}
