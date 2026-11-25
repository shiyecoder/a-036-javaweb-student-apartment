package com.dormitory.mapper;

import com.dormitory.entity.Repair;

import java.util.List;
import java.util.Map;

/**
 * 维修申请Mapper接口
 * 提供对repair表的数据库操作方法
 * 包含维修记录的增删改查、条件查询、统计分析等功能
 *
 * @author dormitory
 */
public interface RepairMapper {

    /**
     * 根据主键ID查询维修记录
     * 关联查询学生姓名、房间号、楼栋名称、处理人姓名
     *
     * @param id 维修记录主键ID
     * @return 维修实体对象，不存在返回null
     */
    Repair selectById(Integer id);

    /**
     * 根据条件动态查询维修记录列表
     * 关联用户表（学生和处理人）、房间表、楼栋表
     * 支持按学生ID、房间ID、维修类型、状态等条件筛选
     *
     * @param repair 查询条件封装对象
     * @return 符合条件的维修记录列表
     */
    List<Repair> selectList(Repair repair);

    /**
     * 新增维修记录
     *
     * @param repair 维修实体对象
     * @return 影响行数
     */
    int insert(Repair repair);

    /**
     * 动态更新维修记录
     * 仅更新非空字段
     *
     * @param repair 维修实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Repair repair);

    /**
     * 根据主键ID删除维修记录
     *
     * @param id 维修记录主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 统计维修记录总数
     *
     * @return 维修记录总数
     */
    int countTotal();

    /**
     * 根据状态统计维修记录数量
     *
     * @param status 维修状态
     * @return 该状态的记录数量
     */
    int countByStatus(Integer status);

    /**
     * 按维修类型分组统计数量（用于图表展示）
     * 返回每种维修类型的数量，用于生成维修类型分布图
     *
     * @return 包含name（维修类型）和value（数量）的Map列表
     */
    List<Map<String, Object>> countByRepairType();

    /**
     * 按维修状态分组统计数量（用于图表展示）
     * 返回每种状态的数量，用于生成状态分布图
     *
     * @return 包含name（状态）和value（数量）的Map列表
     */
    List<Map<String, Object>> countByStatusGroup();
}
