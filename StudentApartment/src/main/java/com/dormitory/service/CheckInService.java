package com.dormitory.service;

import com.dormitory.entity.CheckIn;
import com.dormitory.util.PageResult;

import java.util.List;
import java.util.Map;

/**
 * 入住登记服务接口
 * 提供入住登记相关的业务逻辑处理方法
 * 包含入住、退宿、分页查询、统计分析等功能
 *
 * @author dormitory
 */
public interface CheckInService {

    /**
     * 根据主键ID查询入住记录
     *
     * @param id 入住记录主键ID
     * @return 入住记录实体对象，不存在返回null
     */
    CheckIn getById(Integer id);

    /**
     * 分页查询入住记录列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param checkIn  查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(CheckIn checkIn, int pageNum, int pageSize);

    /**
     * 办理入住
     * 创建入住记录并更新床位状态为已入住
     *
     * @param checkIn 入住记录实体对象
     * @return 影响行数
     */
    int checkIn(CheckIn checkIn);

    /**
     * 办理退宿
     * 更新入住记录状态为已退宿，并释放床位
     *
     * @param id     入住记录主键ID
     * @param remark 退宿备注
     * @return 影响行数
     */
    int checkOut(Integer id, String remark);

    /**
     * 根据主键ID删除入住记录
     *
     * @param id 入住记录主键ID
     * @return 影响行数
     */
    int delete(Integer id);

    /**
     * 宿舍调整（换床位）
     * 将学生从当前床位转移到新床位
     *
     * @param id       入住记录ID
     * @param newBedId 新床位ID
     * @return 影响行数
     */
    int transfer(Integer id, Integer newBedId);

    /**
     * 统计入住记录总数
     *
     * @return 记录总数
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
     *
     * @return 包含name（月份）和value（数量）的Map列表
     */
    List<Map<String, Object>> countMonthlyCheckIn();

    /**
     * 按月份统计退宿数量（用于图表展示）
     *
     * @return 包含name（月份）和value（数量）的Map列表
     */
    List<Map<String, Object>> countMonthlyCheckOut();
}
