package com.dormitory.mapper;

import com.dormitory.entity.Visitor;

import java.util.List;
import java.util.Map;

/**
 * 访客登记Mapper接口
 * 提供对visitor表的数据库操作方法
 * 包含访客记录的增删改查、条件查询、统计分析等功能
 *
 * @author dormitory
 */
public interface VisitorMapper {

    /**
     * 根据主键ID查询访客记录（关联查询学生姓名和楼栋名称）
     *
     * @param id 访客记录主键ID
     * @return 访客实体对象，不存在返回null
     */
    Visitor selectById(Integer id);

    /**
     * 根据条件动态查询访客列表
     * 关联用户表和楼栋表
     * 支持按访客姓名、被访学生ID、楼栋ID、状态等条件筛选
     *
     * @param visitor 查询条件封装对象
     * @return 符合条件的访客列表
     */
    List<Visitor> selectList(Visitor visitor);

    /**
     * 新增访客记录
     *
     * @param visitor 访客实体对象
     * @return 影响行数
     */
    int insert(Visitor visitor);

    /**
     * 动态更新访客记录
     * 仅更新非空字段
     *
     * @param visitor 访客实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Visitor visitor);

    /**
     * 根据主键ID删除访客记录
     *
     * @param id 访客记录主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 统计访客记录总数
     *
     * @return 访客记录总数
     */
    int countTotal();

    /**
     * 按月份统计访客数量（用于图表展示）
     * 返回每月的访客人数，用于生成访客趋势图
     *
     * @return 包含name（月份）和value（数量）的Map列表
     */
    List<Map<String, Object>> countMonthlyVisitor();
}
