package com.dormitory.mapper;

import com.dormitory.entity.CheckIn;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

/**
 * 入住登记Mapper接口
 * 提供对check_in表的数据库操作方法
 * 包含入住记录的增删改查、条件查询、统计分析等功能
 *
 * @author dormitory
 */
public interface CheckInMapper {

    /**
     * 根据主键ID查询入住记录（关联查询学生、床位、房间、楼栋信息）
     *
     * @param id 入住记录主键ID
     * @return 入住记录实体对象，不存在返回null
     */
    CheckIn selectById(Integer id);

    /**
     * 根据条件动态查询入住记录列表
     * 关联用户表、床位表、房间表、楼栋表
     * 支持按学生ID、状态等条件筛选
     *
     * @param checkIn 查询条件封装对象
     * @return 符合条件的入住记录列表
     */
    List<CheckIn> selectList(CheckIn checkIn);

    /**
     * 根据学生ID和状态查询入住记录
     * 通常用于查询学生当前入住状态
     *
     * @param studentId 学生用户ID
     * @param status    入住状态
     * @return 入住记录实体对象，不存在返回null
     */
    CheckIn selectByStudentIdAndStatus(@Param("studentId") Integer studentId, @Param("status") Integer status);

    /**
     * 新增入住记录
     *
     * @param checkIn 入住记录实体对象
     * @return 影响行数
     */
    int insert(CheckIn checkIn);

    /**
     * 动态更新入住记录
     * 仅更新非空字段
     *
     * @param checkIn 入住记录实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(CheckIn checkIn);

    /**
     * 根据主键ID删除入住记录
     *
     * @param id 入住记录主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 统计入住记录总数
     *
     * @return 入住记录总数
     */
    int countTotal();

    /**
     * 根据状态统计入住记录数量
     *
     * @param status 入住状态
     * @return 该状态的记录数量
     */
    int countByStatus(Integer status);

    /**
     * 按月份统计入住数量（用于图表展示）
     * 返回每月的入住人数，用于生成入住趋势图
     *
     * @return 包含name（月份）和value（数量）的Map列表
     */
    List<Map<String, Object>> countMonthlyCheckIn();

    /**
     * 按月份统计退宿数量（用于图表展示）
     * 返回每月的退宿人数，用于生成退宿趋势图
     *
     * @return 包含name（月份）和value（数量）的Map列表
     */
    List<Map<String, Object>> countMonthlyCheckOut();
}
