package com.dormitory.mapper;

import com.dormitory.entity.Building;

import java.util.List;

/**
 * 宿舍楼栋Mapper接口
 * 提供对building表的数据库操作方法
 * 包含楼栋的增删改查、条件查询、统计等功能
 *
 * @author dormitory
 */
public interface BuildingMapper {

    /**
     * 根据主键ID查询楼栋信息
     *
     * @param id 楼栋主键ID
     * @return 楼栋实体对象，不存在返回null
     */
    Building selectById(Integer id);

    /**
     * 根据条件动态查询楼栋列表
     * 支持按楼栋名称、楼栋编号、状态等条件筛选
     *
     * @param building 查询条件封装对象
     * @return 符合条件的楼栋列表
     */
    List<Building> selectList(Building building);

    /**
     * 查询所有楼栋列表（不带条件过滤）
     * 通常用于下拉选择框等场景
     *
     * @return 所有楼栋列表
     */
    List<Building> selectAll();

    /**
     * 新增楼栋记录
     *
     * @param building 楼栋实体对象
     * @return 影响行数
     */
    int insert(Building building);

    /**
     * 动态更新楼栋信息
     * 仅更新非空字段
     *
     * @param building 楼栋实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Building building);

    /**
     * 根据主键ID删除楼栋记录
     *
     * @param id 楼栋主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 统计楼栋总数
     *
     * @return 楼栋总数
     */
    int countTotal();
}
