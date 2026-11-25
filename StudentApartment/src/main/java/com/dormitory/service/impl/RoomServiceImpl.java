package com.dormitory.service.impl;

import com.dormitory.entity.Room;
import com.dormitory.mapper.RoomMapper;
import com.dormitory.service.RoomService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 宿舍房间服务实现类
 * 实现房间相关的业务逻辑，包括房间的增删改查、分页查询、可用房间查询、统计等
 *
 * @author dormitory
 */
@Service
public class RoomServiceImpl implements RoomService {

    @Autowired
    private RoomMapper roomMapper;

    /**
     * 根据主键ID查询房间信息
     */
    @Override
    public Room getById(Integer id) {
        return roomMapper.selectById(id);
    }

    /**
     * 分页查询房间列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(Room room, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<Room> list = roomMapper.selectList(room);
        /* 使用PageInfo封装分页信息 */
        PageInfo<Room> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 根据楼栋ID查询该楼栋下的所有房间
     */
    @Override
    public List<Room> getByBuildingId(Integer buildingId) {
        return roomMapper.selectByBuildingId(buildingId);
    }

    /**
     * 查询有空余床位的房间列表
     * 条件：已使用床位数 < 总床位数，且房间状态正常
     */
    @Override
    public List<Room> getAvailableRooms() {
        return roomMapper.selectAvailableRooms();
    }

    /**
     * 根据楼栋ID查询有空余床位的房间列表
     */
    @Override
    public List<Room> getAvailableRoomsByBuildingId(Integer buildingId) {
        return roomMapper.selectAvailableRoomsByBuildingId(buildingId);
    }

    /**
     * 新增房间
     */
    @Override
    public int add(Room room) {
        return roomMapper.insert(room);
    }

    /**
     * 修改房间信息
     */
    @Override
    public int update(Room room) {
        return roomMapper.update(room);
    }

    /**
     * 根据主键ID删除房间
     */
    @Override
    public int delete(Integer id) {
        return roomMapper.deleteById(id);
    }

    /**
     * 统计房间总数
     */
    @Override
    public int countTotal() {
        return roomMapper.countTotal();
    }
}
