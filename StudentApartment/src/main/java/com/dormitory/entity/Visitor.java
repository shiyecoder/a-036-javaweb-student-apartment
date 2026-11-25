package com.dormitory.entity;

import java.io.Serializable;
import java.util.Date;

/**
 * 访客登记实体类
 * 对应数据库表：visitor
 * 用于存储来访人员的登记信息
 *
 * @author dormitory
 */
public class Visitor implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 访客记录主键ID */
    private Integer id;

    /** 访客姓名 */
    private String visitorName;

    /** 访客联系电话 */
    private String visitorPhone;

    /** 访客身份证号 */
    private String idCard;

    /** 被访学生ID，关联sys_user表 */
    private Integer studentId;

    /** 被访楼栋ID，关联building表 */
    private Integer buildingId;

    /** 来访事由 */
    private String reason;

    /** 来访时间 */
    private Date visitTime;

    /** 离开时间 */
    private Date leaveTime;

    /** 访客状态：0-来访中，1-已离开 */
    private Integer status;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段（关联查询使用） ========== */

    /** 被访学生姓名（非数据库字段，关联查询时使用） */
    private String studentName;

    /** 楼栋名称（非数据库字段，关联查询时使用） */
    private String buildingName;

    /* ========== 构造方法 ========== */

    public Visitor() {
    }

    /* ========== Getter / Setter 方法 ========== */

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getVisitorName() {
        return visitorName;
    }

    public void setVisitorName(String visitorName) {
        this.visitorName = visitorName;
    }

    public String getVisitorPhone() {
        return visitorPhone;
    }

    public void setVisitorPhone(String visitorPhone) {
        this.visitorPhone = visitorPhone;
    }

    public String getIdCard() {
        return idCard;
    }

    public void setIdCard(String idCard) {
        this.idCard = idCard;
    }

    public Integer getStudentId() {
        return studentId;
    }

    public void setStudentId(Integer studentId) {
        this.studentId = studentId;
    }

    public Integer getBuildingId() {
        return buildingId;
    }

    public void setBuildingId(Integer buildingId) {
        this.buildingId = buildingId;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }

    public Date getVisitTime() {
        return visitTime;
    }

    public void setVisitTime(Date visitTime) {
        this.visitTime = visitTime;
    }

    public Date getLeaveTime() {
        return leaveTime;
    }

    public void setLeaveTime(Date leaveTime) {
        this.leaveTime = leaveTime;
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

    public String getBuildingName() {
        return buildingName;
    }

    public void setBuildingName(String buildingName) {
        this.buildingName = buildingName;
    }

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "Visitor{" +
                "id=" + id +
                ", visitorName='" + visitorName + '\'' +
                ", visitorPhone='" + visitorPhone + '\'' +
                ", idCard='" + idCard + '\'' +
                ", studentId=" + studentId +
                ", buildingId=" + buildingId +
                ", reason='" + reason + '\'' +
                ", visitTime=" + visitTime +
                ", leaveTime=" + leaveTime +
                ", status=" + status +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", studentName='" + studentName + '\'' +
                ", buildingName='" + buildingName + '\'' +
                '}';
    }
}
