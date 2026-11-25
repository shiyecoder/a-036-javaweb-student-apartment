package com.dormitory.service;

import com.dormitory.entity.Room;
import com.dormitory.util.PageResult;

import java.util.List;

/**
 * 宿舍房间服务接口
 * 提供房间相关的业务逻辑处理方法
 * 包含房间的增删改查、分页查询、按楼栋查询、可用房间查询、统计等功能
 *
 * @author dormitory
 */
public interface RoomService {

    /**
     * 根据主键ID查询房间信息
     *
     * @param id 房间主键ID
     * @return 房间实体对象，不存在返回null
     */
    Room getById(Integer id);

    /**
     * 分页查询房间列表
     * 支持按条件动态筛选，使用PageHelper进行分页处理
     *
     * @param room     查询条件封装对象
     * @param pageNum  当前页码
     * @param pageSize 每页显示条数
     * @return 分页结果对象，包含数据列表和总条数
     */
    PageResult list(Room room, int pageNum, int pageSize);

    /**
     * 根据楼栋ID查询该楼栋下的所有房间
     *
     * @param buildingId 楼栋ID
     * @return 房间列表
     */
    List<Room> getByBuildingId(Integer buildingId);

    /**
     * 查询有空余床位的房间列表
     *
     * @return 有空余床位的房间列表
     */
    List<Room> getAvailableRooms();

    /**
     * 根据楼栋ID查询有空余床位的房间列表
     *
     * @param buildingId 楼栋ID
     * @return 该楼栋下有空余床位的房间列表
     */
    List<Room> getAvailableRoomsByBuildingId(Integer buildingId);

    /**
     * 新增房间
     *
     * @param room 房间实体对象
     * @return 影响行数
     */
    int add(Room room);

    /**
     * 修改房间信息
     *
     * @param room 房间实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Room room);

    /**
     * 根据主键ID删除房间
     *
     * @param id 房间主键ID
     * @return 影响行数
     */
    int delete(Integer id);

    /**
     * 统计房间总数
     *
     * @return 房间总数
     */
    int countTotal();
}
