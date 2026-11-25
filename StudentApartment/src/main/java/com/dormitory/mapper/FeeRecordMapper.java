package com.dormitory.mapper;

import com.dormitory.entity.FeeRecord;

import java.util.List;

/**
 * 费用记录Mapper接口
 * 提供对fee_record表的数据库操作方法
 * 包含费用记录的增删改查、条件查询、统计等功能
 *
 * @author dormitory
 */
public interface FeeRecordMapper {

    /**
     * 根据主键ID查询费用记录（关联查询学生姓名）
     *
     * @param id 费用记录主键ID
     * @return 费用记录实体对象，不存在返回null
     */
    FeeRecord selectById(Integer id);

    /**
     * 根据条件动态查询费用记录列表
     * 关联用户表查询学生姓名
     * 支持按学生ID、费用类型、状态等条件筛选
     *
     * @param feeRecord 查询条件封装对象
     * @return 符合条件的费用记录列表
     */
    List<FeeRecord> selectList(FeeRecord feeRecord);

    /**
     * 新增费用记录
     *
     * @param feeRecord 费用记录实体对象
     * @return 影响行数
     */
    int insert(FeeRecord feeRecord);

    /**
     * 动态更新费用记录
     * 仅更新非空字段
     *
     * @param feeRecord 费用记录实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(FeeRecord feeRecord);

    /**
     * 根据主键ID删除费用记录
     *
     * @param id 费用记录主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 统计费用记录总数
     *
     * @return 费用记录总数
     */
    int countTotal();
}
