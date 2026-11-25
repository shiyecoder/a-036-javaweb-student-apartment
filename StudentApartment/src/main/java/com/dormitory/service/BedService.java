package com.dormitory.service;

import com.dormitory.entity.Bed;
import com.dormitory.util.PageResult;

import java.util.List;

/**
 * 床位服务接口
 * 提供床位相关的业务逻辑处理方法
 * 包含床位的增删改查、分页查询、按房间查询、空闲床位查询等功能
 *
 * @author dormitory
 */
public interface BedService {

    /**
     * 根据主键ID查询床位信息
     *
     * @param id 床位主键ID
     * @return 床位实体对象，不存在返回null
     */
    Bed getById(Integer id);

    /**
     * 分页查询床位列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param bed      查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(Bed bed, int pageNum, int pageSize);

    /**
     * 根据房间ID查询该房间下的所有床位
     *
     * @param roomId 房间ID
     * @return 床位列表
     */
    List<Bed> getByRoomId(Integer roomId);

    /**
     * 查询所有空闲床位列表
     *
     * @return 空闲床位列表
     */
    List<Bed> getAvailableBeds();

    /**
     * 根据房间ID查询空闲床位列表
     *
     * @param roomId 房间ID
     * @return 该房间的空闲床位列表
     */
    List<Bed> getAvailableBedsByRoomId(Integer roomId);

    /**
     * 新增床位
     *
     * @param bed 床位实体对象
     * @return 影响行数
     */
    int add(Bed bed);

    /**
     * 修改床位信息
     *
     * @param bed 床位实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Bed bed);

    /**
     * 根据主键ID删除床位
     *
     * @param id 床位主键ID
     * @return 影响行数
     */
    int delete(Integer id);
}
