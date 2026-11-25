package com.dormitory.util;

import java.io.Serializable;
import java.util.List;

/**
 * 分页查询结果封装类
 * 专门用于封装分页接口的返回数据
 * 与前端表格组件（如Layui数据表格）的数据格式保持一致
 *
 * 返回格式说明：
 *   code  - 状态码，0表示成功
 *   msg   - 提示信息
 *   count - 数据总条数（用于分页计算总页数）
 *   data  - 当前页数据列表
 *
 * @author dormitory
 */
public class PageResult implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 响应状态码：0-成功 */
    private Integer code;

    /** 响应提示信息 */
    private String msg;

    /** 数据总条数（分页所需的总记录数） */
    private Long count;

    /** 当前页数据列表 */
    private List<?> data;

    /* ========== 构造方法 ========== */

    public PageResult() {
    }

    public PageResult(Integer code, String msg, Long count, List<?> data) {
        this.code = code;
        this.msg = msg;
        this.count = count;
        this.data = data;
    }

    /* ========== 静态工厂方法 ========== */

    /**
     * 构建成功的分页结果
     *
     * @param data  当前页数据列表
     * @param count 数据总条数
     * @return 分页结果对象
     */
    public static PageResult success(List<?> data, long count) {
        return new PageResult(0, "查询成功", count, data);
    }

    /**
     * 构建失败的分页结果
     *
     * @param msg 错误提示信息
     * @return 分页结果对象（数据为空）
     */
    public static PageResult error(String msg) {
        return new PageResult(1, msg, 0L, null);
    }

    /* ========== Getter / Setter 方法 ========== */

    public Integer getCode() {
        return code;
    }

    public void setCode(Integer code) {
        this.code = code;
    }

    public String getMsg() {
        return msg;
    }

    public void setMsg(String msg) {
        this.msg = msg;
    }

    public Long getCount() {
        return count;
    }

    public void setCount(Long count) {
        this.count = count;
    }

    public List<?> getData() {
        return data;
    }

    public void setData(List<?> data) {
        this.data = data;
    }

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "PageResult{" +
                "code=" + code +
                ", msg='" + msg + '\'' +
                ", count=" + count +
                ", data=" + data +
                '}';
    }
}
