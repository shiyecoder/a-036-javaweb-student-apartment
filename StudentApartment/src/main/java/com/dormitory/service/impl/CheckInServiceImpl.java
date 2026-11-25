package com.dormitory.service.impl;

import com.dormitory.entity.Bed;
import com.dormitory.entity.CheckIn;
import com.dormitory.entity.Room;
import com.dormitory.mapper.BedMapper;
import com.dormitory.mapper.CheckInMapper;
import com.dormitory.mapper.RoomMapper;
import com.dormitory.service.CheckInService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 入住登记服务实现类
 * 实现入住相关的业务逻辑，包括办理入住、办理退宿、分页查询、统计分析等
 * 入住和退宿操作涉及联动更新床位状态和房间已用床位数
 *
 * @author dormitory
 */
@Service
public class CheckInServiceImpl implements CheckInService {

    @Autowired
    private CheckInMapper checkInMapper;

    @Autowired
    private BedMapper bedMapper;

    @Autowired
    private RoomMapper roomMapper;

    /**
     * 根据主键ID查询入住记录
     */
    @Override
    public CheckIn getById(Integer id) {
        return checkInMapper.selectById(id);
    }

    /**
     * 分页查询入住记录列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(CheckIn checkIn, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<CheckIn> list = checkInMapper.selectList(checkIn);
        /* 使用PageInfo封装分页信息 */
        PageInfo<CheckIn> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 办理入住
     * 涉及三个操作的联动处理：
     * 1. 插入入住记录到check_in表
     * 2. 更新床位状态为已入住（status=1）
     * 3. 更新房间的已使用床位数（usedCount+1）
     */
    @Override
    public int checkIn(CheckIn checkIn) {
        /* 设置入住时间和创建时间为当前时间 */
        checkIn.setCheckInTime(new Date());
        checkIn.setCreateTime(new Date());
        /* 设置状态为已入住（0） */
        checkIn.setStatus(0);
        /* 插入入住记录 */
        int result = checkInMapper.insert(checkIn);

        /* 更新床位状态为已入住（1） */
        Bed bed = new Bed();
        bed.setId(checkIn.getBedId());
        bed.setStatus(1);
        bed.setUpdateTime(new Date());
        bedMapper.update(bed);

        /* 查询床位所属的房间信息，更新房间的已使用床位数 */
        Bed bedInfo = bedMapper.selectById(checkIn.getBedId());
        if (bedInfo != null) {
            Room room = roomMapper.selectById(bedInfo.getRoomId());
            if (room != null) {
                /* 房间已使用床位数加1 */
                int newUsedCount = (room.getUsedCount() == null ? 0 : room.getUsedCount()) + 1;
                roomMapper.updateUsedCount(room.getId(), newUsedCount);
            }
        }

        return result;
    }

    /**
     * 办理退宿
     * 涉及三个操作的联动处理：
     * 1. 更新入住记录：设置退宿时间、备注、状态为已退宿（1）
     * 2. 更新床位状态为空闲（status=0）
     * 3. 更新房间的已使用床位数（usedCount-1）
     */
    @Override
    public int checkOut(Integer id, String remark) {
        /* 查询入住记录，获取床位ID用于联动更新 */
        CheckIn checkIn = checkInMapper.selectById(id);
        if (checkIn == null) {
            return 0;
        }

        /* 更新入住记录：设置退宿时间、备注信息、状态为已退宿 */
        CheckIn updateCheckIn = new CheckIn();
        updateCheckIn.setId(id);
        updateCheckIn.setCheckOutTime(new Date());
        updateCheckIn.setRemark(remark);
        updateCheckIn.setStatus(1);
        updateCheckIn.setUpdateTime(new Date());
        int result = checkInMapper.update(updateCheckIn);

        /* 更新床位状态为空闲（0） */
        Bed bed = new Bed();
        bed.setId(checkIn.getBedId());
        bed.setStatus(0);
        bed.setUpdateTime(new Date());
        bedMapper.update(bed);

        /* 查询床位所属的房间信息，更新房间的已使用床位数 */
        Bed bedInfo = bedMapper.selectById(checkIn.getBedId());
        if (bedInfo != null) {
            Room room = roomMapper.selectById(bedInfo.getRoomId());
            if (room != null) {
                /* 房间已使用床位数减1，确保不会小于0 */
                int newUsedCount = (room.getUsedCount() == null ? 0 : room.getUsedCount()) - 1;
                if (newUsedCount < 0) {
                    newUsedCount = 0;
                }
                roomMapper.updateUsedCount(room.getId(), newUsedCount);
            }
        }

        return result;
    }

    /**
     * 根据主键ID删除入住记录
     * 如果记录仍为在住状态，需要联动释放床位并更新房间已用床位数
     */
    @Override
    public int delete(Integer id) {
        CheckIn checkIn = checkInMapper.selectById(id);
        if (checkIn != null && checkIn.getStatus() != null && checkIn.getStatus() == 0) {
            /* 在住状态的记录：释放床位 */
            Bed bed = new Bed();
            bed.setId(checkIn.getBedId());
            bed.setStatus(0);
            bed.setUpdateTime(new Date());
            bedMapper.update(bed);

            /* 更新房间已用床位数 */
            Bed bedInfo = bedMapper.selectById(checkIn.getBedId());
            if (bedInfo != null) {
                Room room = roomMapper.selectById(bedInfo.getRoomId());
                if (room != null) {
                    int newUsedCount = (room.getUsedCount() == null ? 0 : room.getUsedCount()) - 1;
                    if (newUsedCount < 0) {
                        newUsedCount = 0;
                    }
                    roomMapper.updateUsedCount(room.getId(), newUsedCount);
                }
            }
        }
        return checkInMapper.deleteById(id);
    }

    /**
     * 宿舍调整（换床位）
     * 1. 释放原床位（状态设为空闲），更新原房间usedCount-1
     * 2. 更新入住记录的bedId为新床位
     * 3. 占用新床位（状态设为已入住），更新新房间usedCount+1
     */
    @Override
    public int transfer(Integer id, Integer newBedId) {
        CheckIn checkIn = checkInMapper.selectById(id);
        if (checkIn == null || checkIn.getStatus() != 0) {
            throw new RuntimeException("入住记录不存在或已退宿");
        }
        Integer oldBedId = checkIn.getBedId();
        if (oldBedId.equals(newBedId)) {
            throw new RuntimeException("新床位与当前床位相同");
        }

        Bed oldBed = new Bed();
        oldBed.setId(oldBedId);
        oldBed.setStatus(0);
        oldBed.setUpdateTime(new Date());
        bedMapper.update(oldBed);

        Bed oldBedInfo = bedMapper.selectById(oldBedId);
        if (oldBedInfo != null) {
            Room oldRoom = roomMapper.selectById(oldBedInfo.getRoomId());
            if (oldRoom != null) {
                int newUsed = (oldRoom.getUsedCount() == null ? 0 : oldRoom.getUsedCount()) - 1;
                if (newUsed < 0) newUsed = 0;
                roomMapper.updateUsedCount(oldRoom.getId(), newUsed);
            }
        }

        CheckIn updateCheckIn = new CheckIn();
        updateCheckIn.setId(id);
        updateCheckIn.setBedId(newBedId);
        updateCheckIn.setUpdateTime(new Date());
        int result = checkInMapper.update(updateCheckIn);

        Bed newBed = new Bed();
        newBed.setId(newBedId);
        newBed.setStatus(1);
        newBed.setUpdateTime(new Date());
        bedMapper.update(newBed);

        Bed newBedInfo = bedMapper.selectById(newBedId);
        if (newBedInfo != null) {
            Room newRoom = roomMapper.selectById(newBedInfo.getRoomId());
            if (newRoom != null) {
                int newUsed = (newRoom.getUsedCount() == null ? 0 : newRoom.getUsedCount()) + 1;
                roomMapper.updateUsedCount(newRoom.getId(), newUsed);
            }
        }

        return result;
    }

    /**
     * 统计入住记录总数
     */
    @Override
    public int countTotal() {
        return checkInMapper.countTotal();
    }

    /**
     * 根据状态统计入住记录数量
     */
    @Override
    public int countByStatus(Integer status) {
        return checkInMapper.countByStatus(status);
    }

    /**
     * 按月份统计入住数量（用于图表展示）
     */
    @Override
    public List<Map<String, Object>> countMonthlyCheckIn() {
        return checkInMapper.countMonthlyCheckIn();
    }

    /**
     * 按月份统计退宿数量（用于图表展示）
     */
    @Override
    public List<Map<String, Object>> countMonthlyCheckOut() {
        return checkInMapper.countMonthlyCheckOut();
    }
}
