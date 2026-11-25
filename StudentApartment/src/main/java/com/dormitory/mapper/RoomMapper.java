package com.dormitory.mapper;

import com.dormitory.entity.Room;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 宿舍房间Mapper接口
 * 提供对room表的数据库操作方法
 * 包含房间的增删改查、条件查询、可用房间查询、统计等功能
 *
 * @author dormitory
 */
public interface RoomMapper {

    /**
     * 根据主键ID查询房间信息（关联查询楼栋名称）
     *
     * @param id 房间主键ID
     * @return 房间实体对象，不存在返回null
     */
    Room selectById(Integer id);

    /**
     * 根据条件动态查询房间列表
     * 关联楼栋表查询楼栋名称
     * 支持按楼栋ID、房间号、状态等条件筛选
     *
     * @param room 查询条件封装对象
     * @return 符合条件的房间列表
     */
    List<Room> selectList(Room room);

    /**
     * 根据楼栋ID查询该楼栋下的所有房间
     *
     * @param buildingId 楼栋ID
     * @return 房间列表
     */
    List<Room> selectByBuildingId(Integer buildingId);

    /**
     * 查询有空余床位的房间列表
     * 条件：已使用床位数 < 总床位数 且 房间状态正常
     *
     * @return 有空余床位的房间列表
     */
    List<Room> selectAvailableRooms();

    /**
     * 根据楼栋ID查询有空余床位的房间列表
     *
     * @param buildingId 楼栋ID
     * @return 该楼栋下有空余床位的房间列表
     */
    List<Room> selectAvailableRoomsByBuildingId(Integer buildingId);

    /**
     * 新增房间记录
     *
     * @param room 房间实体对象
     * @return 影响行数
     */
    int insert(Room room);

    /**
     * 动态更新房间信息
     * 仅更新非空字段
     *
     * @param room 房间实体对象（包含需要更新的字段）
     * @return 影响行数
     */
    int update(Room room);

    /**
     * 根据主键ID删除房间记录
     *
     * @param id 房间主键ID
     * @return 影响行数
     */
    int deleteById(Integer id);

    /**
     * 统计房间总数
     *
     * @return 房间总数
     */
    int countTotal();

    /**
     * 根据楼栋ID统计房间数量
     *
     * @param buildingId 楼栋ID
     * @return 该楼栋下的房间数量
     */
    int countByBuildingId(Integer buildingId);

    /**
     * 更新房间的已使用床位数
     *
     * @param id        房间主键ID
     * @param usedCount 新的已使用床位数
     * @return 影响行数
     */
    int updateUsedCount(@Param("id") Integer id, @Param("usedCount") Integer usedCount);
}
