package com.wordrecite.config;

import com.wordrecite.utils.Result;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

/**
 * 全局异常处理器
 */
@RestControllerAdvice
public class GlobalExceptionHandler {

    /**
     * 处理RuntimeException
     */
    @ExceptionHandler(RuntimeException.class)
    public Result<?> handleRuntimeException(RuntimeException e) {
        e.printStackTrace();
        return Result.error(500, "服务器内部错误，请稍后重试");
    }

    /**
     * 处理NumberFormatException
     */
    @ExceptionHandler(NumberFormatException.class)
    public Result<?> handleNumberFormatException(NumberFormatException e) {
        return Result.error(400, "参数格式错误，请检查后重试");
    }

    /**
     * 处理其他异常
     */
    @ExceptionHandler(Exception.class)
    public Result<?> handleException(Exception e) {
        e.printStackTrace();
        return Result.error(500, "系统异常，请稍后重试");
    }
}
