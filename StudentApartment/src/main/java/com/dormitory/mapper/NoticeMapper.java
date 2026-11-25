package com.dormitory.mapper;

import com.dormitory.entity.Notice;

import java.util.List;
import java.util.Map;

/**
 * 公告通知Mapper接口
 * 提供对notice表的数据库操作方法
 * 包含公告的增删改查、条件查询、统计分析等功能
 *
 * @author dormitory
 */
public interface NoticeMapper {

    /**
     * 根据主键ID查询公告信息（关联查询发布人姓名）
     *
     * @param id 公告主键ID
     * @return 公告实体对象，不存在返回null
     */
    Notice selectById(Integer id);

    /**
     * 根据条件动态查询公告列表
     * 关联用户表查询发布人姓名
     * 支持按标题、发布范围、状态等条件筛选
     *
     * @param notice 查询条件封装对象
     * @return 符合条件的公告列表
     */
    List<Notice> selectList(Notice notice);

    /**
     * 新增公告记录
     *
     * @param notice 公告实体对象
     * @return 影响行数
     */
    int insert(Notice notice);

    /**
     * 动态更新公告信息
     * 仅更新非空字段
     *
     * @param notice 公告实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Notice notice);

    /**
     * 根据主键ID删除公告记录
     *
     * @param id 公告主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 统计公告总数
     *
     * @return 公告总数
     */
    int countTotal();

    /**
     * 按月份统计公告发布数量（用于图表展示）
     * 返回每月的公告数量，用于生成公告发布趋势图
     *
     * @return 包含name（月份）和value（数量）的Map列表
     */
    List<Map<String, Object>> countMonthlyNotice();
}
