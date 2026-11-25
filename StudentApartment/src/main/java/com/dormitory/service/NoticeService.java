package com.dormitory.service;

import com.dormitory.entity.Notice;
import com.dormitory.util.PageResult;

import java.util.List;
import java.util.Map;

/**
 * 公告通知服务接口
 * 提供公告通知相关的业务逻辑处理方法
 * 包含公告的增删改查、分页查询、统计分析等功能
 *
 * @author dormitory
 */
public interface NoticeService {

    /**
     * 根据主键ID查询公告信息
     *
     * @param id 公告主键ID
     * @return 公告实体对象，不存在返回null
     */
    Notice getById(Integer id);

    /**
     * 分页查询公告列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param notice   查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(Notice notice, int pageNum, int pageSize);

    /**
     * 新增公告
     *
     * @param notice 公告实体对象
     * @return 影响行数
     */
    int add(Notice notice);

    /**
     * 修改公告信息
     *
     * @param notice 公告实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Notice notice);

    /**
     * 根据主键ID删除公告
     *
     * @param id 公告主键ID
     * @return 影响行数
     */
    int delete(Integer id);

    /**
     * 按月份统计公告发布数量（用于图表展示）
     *
     * @return 包含name（月份）和value（数量）的Map列表
     */
    List<Map<String, Object>> countMonthlyNotice();
}
