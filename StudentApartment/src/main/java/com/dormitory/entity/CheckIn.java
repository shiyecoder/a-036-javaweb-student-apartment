package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;
import org.springframework.format.annotation.DateTimeFormat;

/**
 * 入住登记实体类
 * 对应数据库表：check_in
 * 用于存储学生入住和退宿的记录信息
 *
 * @author dormitory
 */
public class CheckIn implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 入住记录主键ID */
    private Integer id;

    /** 学生用户ID，关联sys_user表 */
    private Integer studentId;

    /** 床位ID，关联bed表 */
    private Integer bedId;

    /** 入住时间 */
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date checkInTime;

    /** 退宿时间 */
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private Date checkOutTime;

    /** 入住状态：0-已入住，1-已退宿 */
    private Integer status;

    /** 备注信息 */
    private String remark;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段（关联查询使用） ========== */

    /** 学生姓名（非数据库字段，关联查询时使用） */
    private String studentName;

    /** 床位编号（非数据库字段，关联查询时使用） */
    private String bedNumber;

    /** 房间号（非数据库字段，关联查询时使用） */
    private String roomNumber;

    /** 楼栋名称（非数据库字段，关联查询时使用） */
    private String buildingName;

    /** 楼栋ID（非数据库字段，编辑时级联回显使用） */
    private Integer buildingId;

    /** 房间ID（非数据库字段，编辑时级联回显使用） */
    private Integer roomId;

    /* ========== 构造方法 ========== */

    public CheckIn() {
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

    public Integer getBedId() {
        return bedId;
    }

    public void setBedId(Integer bedId) {
        this.bedId = bedId;
    }

    public Date getCheckInTime() {
        return checkInTime;
    }

    public void setCheckInTime(Date checkInTime) {
        this.checkInTime = checkInTime;
    }

    public Date getCheckOutTime() {
        return checkOutTime;
    }

    public void setCheckOutTime(Date checkOutTime) {
        this.checkOutTime = checkOutTime;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public String getRemark() {
        return remark;
    }

    public void setRemark(String remark) {
        this.remark = remark;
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

    public String getBedNumber() {
        return bedNumber;
    }

    public void setBedNumber(String bedNumber) {
        this.bedNumber = bedNumber;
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

    public Integer getRoomId() {
        return roomId;
    }

    public void setRoomId(Integer roomId) {
        this.roomId = roomId;
    }

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "CheckIn{" +
                "id=" + id +
                ", studentId=" + studentId +
                ", bedId=" + bedId +
                ", checkInTime=" + checkInTime +
                ", checkOutTime=" + checkOutTime +
                ", status=" + status +
                ", remark='" + remark + '\'' +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", studentName='" + studentName + '\'' +
                ", bedNumber='" + bedNumber + '\'' +
                ", roomNumber='" + roomNumber + '\'' +
                ", buildingName='" + buildingName + '\'' +
                '}';
    }
}
