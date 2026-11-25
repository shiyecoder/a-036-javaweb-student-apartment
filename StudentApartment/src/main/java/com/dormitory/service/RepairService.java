package com.dormitory.service;

import com.dormitory.entity.Repair;
import com.dormitory.util.PageResult;

import java.util.List;
import java.util.Map;

/**
 * 维修申请服务接口
 * 提供维修申请相关的业务逻辑处理方法
 * 包含维修申请提交、处理、分页查询、统计分析等功能
 *
 * @author dormitory
 */
public interface RepairService {

    /**
     * 根据主键ID查询维修记录
     *
     * @param id 维修记录主键ID
     * @return 维修实体对象，不存在返回null
     */
    Repair getById(Integer id);

    /**
     * 分页查询维修记录列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param repair   查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(Repair repair, int pageNum, int pageSize);

    /**
     * 新增维修申请
     *
     * @param repair 维修实体对象
     * @return 影响行数
     */
    int add(Repair repair);

    /**
     * 处理维修申请
     * 更新处理人、处理结果、处理时间和状态
     *
     * @param repair 维修实体对象（包含处理信息）
     * @return 影响行数
     */
    int handle(Repair repair);

    /**
     * 更新维修记录信息
     *
     * @param repair 维修实体对象
     * @return 影响行数
     */
    int update(Repair repair);

    /**
     * 根据主键ID删除维修记录
     *
     * @param id 维修记录主键ID
     * @return 影响行数
     */
    int delete(Integer id);

    /**
     * 根据状态统计维修记录数量
     *
     * @param status 维修状态
     * @return 该状态的记录数量
     */
    int countByStatus(Integer status);

    /**
     * 按维修类型分组统计数量（用于图表展示）
     *
     * @return 包含name（维修类型）和value（数量）的Map列表
     */
    List<Map<String, Object>> countByRepairType();

    /**
     * 按维修状态分组统计数量（用于图表展示）
     *
     * @return 包含name（状态）和value（数量）的Map列表
     */
    List<Map<String, Object>> countByStatusGroup();

    /**
     * 统计维修记录总数
     *
     * @return 记录总数
     */
    int countTotal();
}
