/*
 * Copyright (c) 2025-2026, taybct (https://github.com/taybct).
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      https://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

package io.github.taybct.gateway.config;

import io.github.taybct.gateway.handler.CaptchaHandler;
import io.github.taybct.gateway.handler.EnableCaptchaHandler;
import io.github.taybct.gateway.handler.RSAHandler;
import io.github.taybct.gateway.handler.SM2Handler;
import lombok.RequiredArgsConstructor;
import org.springframework.boot.autoconfigure.AutoConfiguration;
import org.springframework.boot.autoconfigure.condition.ConditionalOnMissingBean;
import org.springframework.context.annotation.Bean;
import org.springframework.http.MediaType;
import org.springframework.web.reactive.function.server.RequestPredicates;
import org.springframework.web.reactive.function.server.RouterFunction;
import org.springframework.web.reactive.function.server.RouterFunctions;

/**
 * 路由配置
 *
 * @author xijieyin <br> 2022/8/5 20:41
 * @since 1.0.0
 */
@AutoConfiguration
@RequiredArgsConstructor
public class RouterConfig {

    final CaptchaHandler captchaHandler;

    final EnableCaptchaHandler enableCaptchaHandler;

    final RSAHandler rsaHandler;

    final SM2Handler sm2Handler;

    @SuppressWarnings("rawtypes")
    @Bean
    @ConditionalOnMissingBean(RouterFunction.class)
    public RouterFunction routerFunction() {
        return RouterFunctions
                .route(RequestPredicates.GET("/captcha")
                        .and(RequestPredicates.accept(MediaType.TEXT_PLAIN)), captchaHandler)
                .andRoute(RequestPredicates.GET("/enableCaptcha")
                        .and(RequestPredicates.accept(MediaType.TEXT_PLAIN)), enableCaptchaHandler)
                .andRoute(RequestPredicates.GET("/rsa/publicKey")
                        .and(RequestPredicates.accept(MediaType.TEXT_PLAIN)), rsaHandler)
                .andRoute(RequestPredicates.GET("/sm2/publicKey")
                        .and(RequestPredicates.accept(MediaType.TEXT_PLAIN)), sm2Handler);
    }
}
