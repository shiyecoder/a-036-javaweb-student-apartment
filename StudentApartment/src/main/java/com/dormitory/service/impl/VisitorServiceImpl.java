package com.dormitory.service.impl;

import com.dormitory.entity.Visitor;
import com.dormitory.mapper.VisitorMapper;
import com.dormitory.service.VisitorService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;
import java.util.Map;

/**
 * 访客登记服务实现类
 * 实现访客登记相关的业务逻辑，包括访客登记、离开处理、分页查询、统计分析等
 *
 * @author dormitory
 */
@Service
public class VisitorServiceImpl implements VisitorService {

    @Autowired
    private VisitorMapper visitorMapper;

    /**
     * 根据主键ID查询访客记录
     */
    @Override
    public Visitor getById(Integer id) {
        return visitorMapper.selectById(id);
    }

    /**
     * 分页查询访客记录列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(Visitor visitor, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<Visitor> list = visitorMapper.selectList(visitor);
        /* 使用PageInfo封装分页信息 */
        PageInfo<Visitor> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 新增访客登记记录
     */
    @Override
    public int add(Visitor visitor) {
        if (visitor.getStatus() == null) {
            visitor.setStatus(0);
        }
        return visitorMapper.insert(visitor);
    }

    /**
     * 访客离开登记
     * 设置离开时间为当前系统时间，状态更新为已离开（1）
     */
    @Override
    public int leave(Integer id) {
        Visitor visitor = new Visitor();
        visitor.setId(id);
        /* 设置离开时间为当前时间 */
        visitor.setLeaveTime(new Date());
        /* 设置状态为已离开（1） */
        visitor.setStatus(1);
        visitor.setUpdateTime(new Date());
        return visitorMapper.update(visitor);
    }

    /**
     * 根据主键ID删除访客记录
     */
    @Override
    public int delete(Integer id) {
        return visitorMapper.deleteById(id);
    }

    /**
     * 按月份统计访客数量（用于图表展示）
     */
    @Override
    public List<Map<String, Object>> countMonthlyVisitor() {
        return visitorMapper.countMonthlyVisitor();
    }

    @Override
    public int countTotal() {
        return visitorMapper.countTotal();
    }
}
