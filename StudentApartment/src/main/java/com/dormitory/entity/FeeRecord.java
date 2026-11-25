package com.dormitory.entity;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.Date;

import org.springframework.format.annotation.DateTimeFormat;

/**
 * 费用记录实体类
 * 对应数据库表：fee_record
 * 用于存储学生宿舍相关的费用记录信息，如水电费、住宿费等
 *
 * @author dormitory
 */
public class FeeRecord implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 费用记录主键ID */
    private Integer id;

    /** 学生用户ID，关联sys_user表 */
    private Integer studentId;

    /** 费用类型，如：水费、电费、住宿费等 */
    private String feeType;

    /** 费用金额 */
    private BigDecimal amount;

    /** 费用描述 */
    private String description;

    /** 缴费状态：0-未缴费，1-已缴费 */
    private Integer status;

    /** 缴费时间 */
    @DateTimeFormat(pattern = "yyyy-MM-dd'T'HH:mm")
    private Date payTime;

    /** 创建时间 */
    private Date createTime;

    /** 更新时间 */
    private Date updateTime;

    /* ========== 非数据库字段（关联查询使用） ========== */

    /** 学生姓名（非数据库字段，关联查询时使用） */
    private String studentName;

    /* ========== 构造方法 ========== */

    public FeeRecord() {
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

    public String getFeeType() {
        return feeType;
    }

    public void setFeeType(String feeType) {
        this.feeType = feeType;
    }

    public BigDecimal getAmount() {
        return amount;
    }

    public void setAmount(BigDecimal amount) {
        this.amount = amount;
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

    public Date getPayTime() {
        return payTime;
    }

    public void setPayTime(Date payTime) {
        this.payTime = payTime;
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

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "FeeRecord{" +
                "id=" + id +
                ", studentId=" + studentId +
                ", feeType='" + feeType + '\'' +
                ", amount=" + amount +
                ", description='" + description + '\'' +
                ", status=" + status +
                ", payTime=" + payTime +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", studentName='" + studentName + '\'' +
                '}';
    }
}
