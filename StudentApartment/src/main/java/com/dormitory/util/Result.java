package com.dormitory.util;

import java.io.Serializable;

/**
 * 统一API响应结果封装类
 * 用于统一Controller层返回给前端的数据格式
 * 所有接口均返回此对象，便于前端统一处理
 *
 * 响应码约定：
 *   0 - 操作成功
 *   1 - 操作失败/异常
 *
 * @author dormitory
 */
public class Result implements Serializable {

    private static final long serialVersionUID = 1L;

    /** 响应状态码：0-成功，1-失败 */
    private Integer code;

    /** 响应提示信息 */
    private String msg;

    /** 响应数据（可以是任意类型的对象） */
    private Object data;

    /** 数据总条数（分页查询时使用） */
    private Long count;

    /* ========== 构造方法 ========== */

    public Result() {
    }

    public Result(Integer code, String msg) {
        this.code = code;
        this.msg = msg;
    }

    public Result(Integer code, String msg, Object data) {
        this.code = code;
        this.msg = msg;
        this.data = data;
    }

    public Result(Integer code, String msg, Object data, Long count) {
        this.code = code;
        this.msg = msg;
        this.data = data;
        this.count = count;
    }

    /* ========== 静态工厂方法（方便快速构建响应对象） ========== */

    /**
     * 返回成功结果（无数据）
     *
     * @return 成功的Result对象
     */
    public static Result success() {
        return new Result(0, "操作成功");
    }

    /**
     * 返回成功结果（携带数据）
     *
     * @param data 响应数据
     * @return 成功的Result对象
     */
    public static Result success(Object data) {
        return new Result(0, "操作成功", data);
    }

    /**
     * 返回成功结果（携带数据和总条数，用于分页）
     *
     * @param data  响应数据（通常为列表）
     * @param count 数据总条数
     * @return 成功的Result对象
     */
    public static Result success(Object data, long count) {
        return new Result(0, "操作成功", data, count);
    }

    /**
     * 返回失败结果
     *
     * @param msg 错误提示信息
     * @return 失败的Result对象
     */
    public static Result error(String msg) {
        return new Result(1, msg);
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

    public Object getData() {
        return data;
    }

    public void setData(Object data) {
        this.data = data;
    }

    public Long getCount() {
        return count;
    }

    public void setCount(Long count) {
        this.count = count;
    }

    /* ========== toString 方法 ========== */

    @Override
    public String toString() {
        return "Result{" +
                "code=" + code +
                ", msg='" + msg + '\'' +
                ", data=" + data +
                ", count=" + count +
                '}';
    }
}
