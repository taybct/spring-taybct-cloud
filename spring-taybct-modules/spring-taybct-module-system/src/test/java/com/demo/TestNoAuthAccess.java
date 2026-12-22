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

package com.demo;

import io.github.taybct.tool.core.util.sm.SM2Coder;
import io.github.taybct.tool.core.util.sm.SM2Properties;
import lombok.SneakyThrows;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.Test;

/**
 * <pre>
 * 无鉴权访问测试
 * </pre>
 *
 * @author XiJieYin
 * @since 2024/12/2 15:05
 */
@Slf4j
public class TestNoAuthAccess {

    @SneakyThrows
    @Test
    public void test1() {
        String jsonStr = """
                {
                    "uid":"1",
                    "nbf":1732851466,
                    "grant_type":"taybct",
                    "user_name":"root",
                    "scope":["all"],
                    "atm":"username",
                    "exp":1732855066,
                    "iat":1732851466,
                    "jti":"ae8109f4257847b68747c644d31c43f4",
                    "client_id":"taybct_pc",
                    "authorities":["ROOT"],
                    "tni":"000000"
                }""";
        SM2Coder.ini(new SM2Properties());
        String payload = SM2Coder.encryptBase64StringByPublicKey(jsonStr);
        System.out.printf("payload:%s", payload);

        //可以直接使用 SM4 加密成一个字符串，然后加入到请求头：

        //payload: xxx
    }
}
