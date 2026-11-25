package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;

/**
 * 维修申请实体类
 * 对应数据库表：repair
 * 用于存储学生提交的宿舍维修申请信息
 *
 * @author dormitory
 */
public class Repair implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 维修记录主键ID */
    private Integer id;

    /** 申请学生ID，关联sys_user表 */
    private Integer studentId;

    /** 房间ID，关联room表 */
    private Integer roomId;

    /** 维修类型，如：水电、门窗、家具等 */
    private String repairType;

    /** 维修描述 */
    private String description;

    /** 维修图片路径 */
    private String images;

    /** 处理人ID，关联sys_user表 */
    private Integer handlerId;

    /** 处理结果描述 */
    private String handleResult;

    /** 处理时间 */
    private Date handleTime;

    /** 维修状态：0-待处理，1-处理中，2-已完成，3-已驳回 */
    private Integer status;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段（关联查询使用） ========== */

    /** 学生姓名（非数据库字段，关联查询时使用） */
    private String studentName;

    /** 房间号（非数据库字段，关联查询时使用） */
    private String roomNumber;

    /** 楼栋名称（非数据库字段，关联查询时使用） */
    private String buildingName;

    /** 处理人姓名（非数据库字段，关联查询时使用） */
    private String handlerName;

    /* ========== 构造方法 ========== */

    public Repair() {
    }

    /* ========== Getter / Setter 方法 ========== */

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getStudentId() {
        return studentId;
    }

    public void setStudentId(Integer studentId) {
        this.studentId = studentId;
    }

    public Integer getRoomId() {
        return roomId;
    }

    public void setRoomId(Integer roomId) {
        this.roomId = roomId;
    }

    public String getRepairType() {
        return repairType;
    }

    public void setRepairType(String repairType) {
        this.repairType = repairType;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getImages() {
        return images;
    }

    public void setImages(String images) {
        this.images = images;
    }

    public Integer getHandlerId() {
        return handlerId;
    }

    public void setHandlerId(Integer handlerId) {
        this.handlerId = handlerId;
    }

    public String getHandleResult() {
        return handleResult;
    }

    public void setHandleResult(String handleResult) {
        this.handleResult = handleResult;
    }

    public Date getHandleTime() {
        return handleTime;
    }

    public void setHandleTime(Date handleTime) {
        this.handleTime = handleTime;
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

    public String getStudentName() {
        return studentName;
    }

    public void setStudentName(String studentName) {
        this.studentName = studentName;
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

    public String getHandlerName() {
        return handlerName;
    }

    public void setHandlerName(String handlerName) {
        this.handlerName = handlerName;
    }

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "Repair{" +
                "id=" + id +
                ", studentId=" + studentId +
                ", roomId=" + roomId +
                ", repairType='" + repairType + '\'' +
                ", description='" + description + '\'' +
                ", images='" + images + '\'' +
                ", handlerId=" + handlerId +
                ", handleResult='" + handleResult + '\'' +
                ", handleTime=" + handleTime +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", studentName='" + studentName + '\'' +
                ", roomNumber='" + roomNumber + '\'' +
                ", buildingName='" + buildingName + '\'' +
                ", handlerName='" + handlerName + '\'' +
                '}';
    }
}
