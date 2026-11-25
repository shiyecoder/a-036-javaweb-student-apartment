package com.dormitory.service;

import com.dormitory.entity.Visitor;
import com.dormitory.util.PageResult;

import java.util.List;
import java.util.Map;

/**
 * 访客登记服务接口
 * 提供访客登记相关的业务逻辑处理方法
 * 包含访客来访登记、离开登记、分页查询、统计分析等功能
 *
 * @author dormitory
 */
public interface VisitorService {

    /**
     * 根据主键ID查询访客记录
     *
     * @param id 访客记录主键ID
     * @return 访客实体对象，不存在返回null
     */
    Visitor getById(Integer id);

    /**
     * 分页查询访客记录列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param visitor  查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(Visitor visitor, int pageNum, int pageSize);

    /**
     * 新增访客来访记录
     *
     * @param visitor 访客实体对象
     * @return 影响行数
     */
    int add(Visitor visitor);

    /**
     * 登记访客离开
     * 更新访客状态为已离开，并记录离开时间
     *
     * @param id 访客记录主键ID
     * @return 影响行数
     */
    int leave(Integer id);

    /**
     * 根据主键ID删除访客记录
     *
     * @param id 访客记录主键ID
     * @return 影响行数
     */
    int delete(Integer id);

    /**
     * 按月份统计访客数量（用于图表展示）
     *
     * @return 包含name（月份）和value（数量）的Map列表
     */
    List<Map<String, Object>> countMonthlyVisitor();

    /**
     * 统计访客记录总数
     *
     * @return 记录总数
     */
    int countTotal();
}
