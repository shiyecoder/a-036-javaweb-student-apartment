package com.dormitory.service;

import com.dormitory.entity.Building;
import com.dormitory.util.PageResult;

import java.util.List;

/**
 * 宿舍楼栋服务接口
 * 提供楼栋相关的业务逻辑处理方法
 * 包含楼栋的增删改查、分页查询、统计等功能
 *
 * @author dormitory
 */
public interface BuildingService {

    /**
     * 根据主键ID查询楼栋信息
     *
     * @param id 楼栋主键ID
     * @return 楼栋实体对象，不存在返回null
     */
    Building getById(Integer id);

    /**
     * 分页查询楼栋列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param building 查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(Building building, int pageNum, int pageSize);

    /**
     * 查询所有楼栋列表（不分页）
     * 通常用于下拉选择框等场景
     *
     * @return 所有楼栋列表
     */
    List<Building> getAll();

    /**
     * 新增楼栋
     *
     * @param building 楼栋实体对象
     * @return 影响行数
     */
    int add(Building building);

    /**
     * 修改楼栋信息
     *
     * @param building 楼栋实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Building building);

    /**
     * 根据主键ID删除楼栋
     *
     * @param id 楼栋主键ID
     * @return 影响行数
     */
    int delete(Integer id);

    /**
     * 统计楼栋总数
     *
     * @return 楼栋总数
     */
    int countTotal();
}
