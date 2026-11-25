package com.dormitory.service.impl;

import com.dormitory.entity.Repair;
import com.dormitory.mapper.RepairMapper;
import com.dormitory.service.RepairService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 维修申请服务实现类
 * 实现维修申请相关的业务逻辑，包括维修申请提交、处理、分页查询、统计分析等
 *
 * @author dormitory
 */
@Service
public class RepairServiceImpl implements RepairService {

    @Autowired
    private RepairMapper repairMapper;

    /**
     * 根据主键ID查询维修记录
     */
    @Override
    public Repair getById(Integer id) {
        return repairMapper.selectById(id);
    }

    /**
     * 分页查询维修记录列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(Repair repair, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<Repair> list = repairMapper.selectList(repair);
        /* 使用PageInfo封装分页信息 */
        PageInfo<Repair> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 提交维修申请
     * 自动设置初始状态为待处理（0），设置创建时间
     */
    @Override
    public int add(Repair repair) {
        /* 设置维修申请初始状态为待处理（0） */
        repair.setStatus(0);
        /* 设置创建时间为当前时间 */
        repair.setCreateTime(new Date());
        return repairMapper.insert(repair);
    }

    /**
     * 处理维修申请
     * 设置处理人ID、处理结果描述、处理时间，状态更新为已完成（2）
     */
    @Override
    public int handle(Repair repair) {
        repair.setHandleTime(new Date());
        if (repair.getStatus() == null) {
            repair.setStatus(2);
        }
        repair.setUpdateTime(new Date());
        return repairMapper.update(repair);
    }

    /**
     * 修改维修记录信息
     */
    @Override
    public int update(Repair repair) {
        /* 设置更新时间 */
        repair.setUpdateTime(new Date());
        return repairMapper.update(repair);
    }

    /**
     * 根据主键ID删除维修记录
     */
    @Override
    public int delete(Integer id) {
        return repairMapper.deleteById(id);
    }

    /**
     * 根据状态统计维修记录数量
     */
    @Override
    public int countByStatus(Integer status) {
        return repairMapper.countByStatus(status);
    }

    /**
     * 按维修类型分组统计数量（用于图表展示）
     */
    @Override
    public List<Map<String, Object>> countByRepairType() {
        return repairMapper.countByRepairType();
    }

    /**
     * 按维修状态分组统计数量（用于图表展示）
     */
    @Override
    public List<Map<String, Object>> countByStatusGroup() {
        return repairMapper.countByStatusGroup();
    }

    @Override
    public int countTotal() {
        return repairMapper.countTotal();
    }
}
