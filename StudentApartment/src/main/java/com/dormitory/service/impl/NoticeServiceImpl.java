package com.dormitory.service.impl;

import com.dormitory.entity.Notice;
import com.dormitory.mapper.NoticeMapper;
import com.dormitory.service.NoticeService;
import com.dormitory.util.PageResult;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

/**
 * 公告通知服务实现类
 * 实现公告通知相关的业务逻辑，包括公告的增删改查、分页查询、统计分析等
 *
 * @author dormitory
 */
@Service
public class NoticeServiceImpl implements NoticeService {

    @Autowired
    private NoticeMapper noticeMapper;

    /**
     * 根据主键ID查询公告信息
     */
    @Override
    public Notice getById(Integer id) {
        return noticeMapper.selectById(id);
    }

    /**
     * 分页查询公告列表
     * 使用PageHelper插件实现物理分页
     */
    @Override
    public PageResult list(Notice notice, int pageNum, int pageSize) {
        /* 设置分页参数 */
        PageHelper.startPage(pageNum, pageSize);
        /* 执行条件查询 */
        List<Notice> list = noticeMapper.selectList(notice);
        /* 使用PageInfo封装分页信息 */
        PageInfo<Notice> pageInfo = new PageInfo<>(list);
        return new PageResult(0, "查询成功", pageInfo.getTotal(), pageInfo.getList());
    }

    /**
     * 新增公告
     */
    @Override
    public int add(Notice notice) {
        return noticeMapper.insert(notice);
    }

    /**
     * 修改公告信息
     */
    @Override
    public int update(Notice notice) {
        return noticeMapper.update(notice);
    }

    /**
     * 根据主键ID删除公告
     */
    @Override
    public int delete(Integer id) {
        return noticeMapper.deleteById(id);
    }

    /**
     * 按月份统计公告发布数量（用于图表展示）
     */
    @Override
    public List<Map<String, Object>> countMonthlyNotice() {
        return noticeMapper.countMonthlyNotice();
    }
}
