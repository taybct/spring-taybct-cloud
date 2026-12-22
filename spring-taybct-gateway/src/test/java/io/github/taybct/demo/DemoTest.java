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

package io.github.taybct.demo;

import org.junit.jupiter.api.Test;
import org.springframework.util.AntPathMatcher;
import org.springframework.util.PathMatcher;

/**
 * xxx
 *
 * @author xijieyin <br> 2023/3/2 上午10:36
 */
public class DemoTest {

    @Test
    public void test1() {
        PathMatcher pathMatcher = new AntPathMatcher();
        System.out.println(pathMatcher.match("/{v}/user/{id}", "/v1/user/1"));
    }

    @Test
    public void test2() {
        PathMatcher pathMatcher = new AntPathMatcher();
        System.out.println(pathMatcher.match("DELETE:/{v}/system/dictType/batch", "DELETE:/v2/system/dictType/batch"));
    }

}
