package com.wordrecite.config;

import com.github.xiaoymin.knife4j.spring.annotations.EnableKnife4j;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import springfox.documentation.builders.ApiInfoBuilder;
import springfox.documentation.builders.PathSelectors;
import springfox.documentation.builders.RequestHandlerSelectors;
import springfox.documentation.service.ApiInfo;
import springfox.documentation.service.Contact;
import springfox.documentation.spi.DocumentationType;
import springfox.documentation.spring.web.plugins.Docket;
import springfox.documentation.swagger2.annotations.EnableSwagger2;

/**
 * Knife4j 接口文档配置类
 * 访问地址：http://localhost:8080/doc.html
 */
@Configuration
@EnableSwagger2
@EnableKnife4j
public class Knife4jConfig {

    @Bean
    public Docket createRestApi() {
        return new Docket(DocumentationType.SWAGGER_2)
                .apiInfo(apiInfo())
                .select()
                .apis(RequestHandlerSelectors.basePackage("com.wordrecite.controller"))
                .paths(PathSelectors.any())
                .build();
    }

    private ApiInfo apiInfo() {
        return new ApiInfoBuilder()
                .title("鸿蒙单词背诵助手 - 接口文档")
                .description("基于Spring Boot + MyBatis-Plus的后端接口文档，"
                        + "提供用户管理、单词学习、学习记录与统计等核心功能。\n\n"
                        + "**使用说明：**\n"
                        + "1. 点击接口名称展开详情\n"
                        + "2. 点击「调试」按钮可在线测试接口\n"
                        + "3. 支持Markdown/HTML格式文档导出")
                .contact(new Contact("WordRecite", "", ""))
                .version("1.0.0")
                .build();
    }
}
