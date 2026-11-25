package com.dormitory.service.impl;

import com.dormitory.entity.Bed;
import com.dormitory.mapper.BedMapper;
import com.dormitory.service.BedService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 床位服务实现类
 * 实现床位相关的业务逻辑，包括床位的增删改查、分页查询、空闲床位查询等
 *
 * @author dormitory
 */
@Service
public class BedServiceImpl implements BedService {

    @Autowired
    private BedMapper bedMapper;

    /**
     * 根据主键ID查询床位信息
     */
    @Override
    public Bed getById(Integer id) {
        return bedMapper.selectById(id);
    }

    /**
     * 分页查询床位列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(Bed bed, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<Bed> list = bedMapper.selectList(bed);
        /* 使用PageInfo封装分页信息 */
        PageInfo<Bed> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 根据房间ID查询该房间下的所有床位
     */
    @Override
    public List<Bed> getByRoomId(Integer roomId) {
        return bedMapper.selectByRoomId(roomId);
    }

    /**
     * 查询所有空闲床位列表（状态为0-空闲的床位）
     */
    @Override
    public List<Bed> getAvailableBeds() {
        return bedMapper.selectAvailableBeds();
    }

    /**
     * 根据房间ID查询空闲床位
     */
    @Override
    public List<Bed> getAvailableBedsByRoomId(Integer roomId) {
        return bedMapper.selectAvailableBedsByRoomId(roomId);
    }

    /**
     * 新增床位
     */
    @Override
    public int add(Bed bed) {
        return bedMapper.insert(bed);
    }

    /**
     * 修改床位信息
     */
    @Override
    public int update(Bed bed) {
        return bedMapper.update(bed);
    }

    /**
     * 根据主键ID删除床位
     */
    @Override
    public int delete(Integer id) {
        return bedMapper.deleteById(id);
    }
}
