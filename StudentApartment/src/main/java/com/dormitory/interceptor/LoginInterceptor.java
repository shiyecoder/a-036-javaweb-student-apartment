package com.dormitory.interceptor;

import com.dormitory.entity.SysUser;
import org.springframework.web.servlet.HandlerInterceptor;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * 登录认证拦截器
 * 检查用户是否已登录，未登录则重定向到登录页面
 * 通过spring-mvc.xml配置排除不需要拦截的路径
 *
 * @author dormitory
 */
public class LoginInterceptor implements HandlerInterceptor {

    @Override
    public boolean preHandle(HttpServletRequest request, HttpServletResponse response, Object handler) throws Exception {
        HttpSession session = request.getSession();
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        if (loginUser != null) {
            return true;
        }

        /* AJAX请求返回JSON错误信息，普通请求重定向到登录页 */
        String xRequestedWith = request.getHeader("X-Requested-With");
        if ("XMLHttpRequest".equals(xRequestedWith)) {
            response.setContentType("application/json;charset=UTF-8");
            response.getWriter().write("{\"code\":401,\"msg\":\"用户未登录，请先登录\"}");
            return false;
        }

        response.sendRedirect(request.getContextPath() + "/");
        return false;
    }
}
