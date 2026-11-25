package com.dormitory.mapper;

import com.dormitory.entity.Bed;

import java.util.List;

/**
 * 床位Mapper接口
 * 提供对bed表的数据库操作方法
 * 包含床位的增删改查、条件查询、空闲床位查询、统计等功能
 *
 * @author dormitory
 */
public interface BedMapper {

    /**
     * 根据主键ID查询床位信息（关联查询房间号和楼栋名称）
     *
     * @param id 床位主键ID
     * @return 床位实体对象，不存在返回null
     */
    Bed selectById(Integer id);

    /**
     * 根据条件动态查询床位列表
     * 关联房间表和楼栋表查询房间号和楼栋名称
     * 支持按房间ID、状态等条件筛选
     *
     * @param bed 查询条件封装对象
     * @return 符合条件的床位列表
     */
    List<Bed> selectList(Bed bed);

    /**
     * 根据房间ID查询该房间下的所有床位
     *
     * @param roomId 房间ID
     * @return 床位列表
     */
    List<Bed> selectByRoomId(Integer roomId);

    /**
     * 查询所有空闲床位列表（状态为0-空闲）
     *
     * @return 空闲床位列表
     */
    List<Bed> selectAvailableBeds();

    /**
     * 根据房间ID查询该房间下的空闲床位
     *
     * @param roomId 房间ID
     * @return 该房间的空闲床位列表
     */
    List<Bed> selectAvailableBedsByRoomId(Integer roomId);

    /**
     * 新增床位记录
     *
     * @param bed 床位实体对象
     * @return 影响行数
     */
    int insert(Bed bed);

    /**
     * 动态更新床位信息
     * 仅更新非空字段
     *
     * @param bed 床位实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Bed bed);

    /**
     * 根据主键ID删除床位记录
     *
     * @param id 床位主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 根据房间ID统计床位总数
     *
     * @param roomId 房间ID
     * @return 该房间的床位总数
     */
    int countByRoomId(Integer roomId);

    /**
     * 根据房间ID统计空闲床位数量
     *
     * @param roomId 房间ID
     * @return 该房间的空闲床位数量
     */
    int countAvailableByRoomId(Integer roomId);
}
