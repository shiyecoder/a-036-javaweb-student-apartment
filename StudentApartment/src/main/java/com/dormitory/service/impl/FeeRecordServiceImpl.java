package com.dormitory.service.impl;

import com.dormitory.entity.FeeRecord;
import com.dormitory.mapper.FeeRecordMapper;
import com.dormitory.service.FeeRecordService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 费用记录服务实现类
 * 实现费用记录相关的业务逻辑，包括费用记录的增删改查、分页查询等
 *
 * @author dormitory
 */
@Service
public class FeeRecordServiceImpl implements FeeRecordService {

    @Autowired
    private FeeRecordMapper feeRecordMapper;

    /**
     * 根据主键ID查询费用记录
     */
    @Override
    public FeeRecord getById(Integer id) {
        return feeRecordMapper.selectById(id);
    }

    /**
     * 分页查询费用记录列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(FeeRecord feeRecord, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<FeeRecord> list = feeRecordMapper.selectList(feeRecord);
        /* 使用PageInfo封装分页信息 */
        PageInfo<FeeRecord> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 新增费用记录
     */
    @Override
    public int add(FeeRecord feeRecord) {
        return feeRecordMapper.insert(feeRecord);
    }

    /**
     * 修改费用记录信息
     */
    @Override
    public int update(FeeRecord feeRecord) {
        return feeRecordMapper.update(feeRecord);
    }

    /**
     * 根据主键ID删除费用记录
     */
    @Override
    public int delete(Integer id) {
        return feeRecordMapper.deleteById(id);
    }
}
