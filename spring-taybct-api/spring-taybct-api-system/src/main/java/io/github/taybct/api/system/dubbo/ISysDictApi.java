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

package io.github.taybct.api.system.dubbo;

import io.github.taybct.api.system.domain.SysDict;

import java.util.List;

/**
 * <pre>
 * 系统字典接口 API
 * </pre>
 *
 * @author XiJieYin
 * @since 2024/11/28 10:33
 */
public interface ISysDictApi {

    /**
     * 获取字典并存缓存
     *
     * @param dictCode 字典类型（多个）
     * @return 字典（集合）
     */
    List<SysDict> cache(String dictCode);

}
