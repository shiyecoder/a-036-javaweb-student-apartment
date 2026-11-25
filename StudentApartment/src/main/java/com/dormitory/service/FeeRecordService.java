package com.dormitory.service;

import com.dormitory.entity.FeeRecord;
import com.dormitory.util.PageResult;

/**
 * 费用记录服务接口
 * 提供费用记录相关的业务逻辑处理方法
 * 包含费用记录的增删改查、分页查询等功能
 *
 * @author dormitory
 */
public interface FeeRecordService {

    /**
     * 根据主键ID查询费用记录
     *
     * @param id 费用记录主键ID
     * @return 费用记录实体对象，不存在返回null
     */
    FeeRecord getById(Integer id);

    /**
     * 分页查询费用记录列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param feeRecord 查询条件封装对象
     * @param pageNum   当前页码
     * @param pageSize  每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(FeeRecord feeRecord, int pageNum, int pageSize);

    /**
     * 新增费用记录
     *
     * @param feeRecord 费用记录实体对象
     * @return 影响行数
     */
    int add(FeeRecord feeRecord);

    /**
     * 修改费用记录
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
    int delete(Integer id);
}
