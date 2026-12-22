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

package io.github.taybct.module.system.dubbo;

import io.github.taybct.api.system.dubbo.ISysDictApi;
import io.github.taybct.api.system.domain.SysDict;
import io.github.taybct.module.system.service.ISysDictService;
import lombok.RequiredArgsConstructor;
import org.apache.dubbo.config.ConfigCenterConfig;
import org.apache.dubbo.config.annotation.DubboService;
import org.springframework.boot.autoconfigure.condition.ConditionalOnClass;

import java.util.List;

/**
 * <pre>
 * 系统字典接口 API 实现
 * </pre>
 *
 * @author XiJieYin
 * @since 2024/11/28 10:34
 */
@DubboService(protocol = "dubbo", interfaceClass = ISysDictApi.class)
@RequiredArgsConstructor
@ConditionalOnClass(ConfigCenterConfig.class)
public class SysDictApiImpl implements ISysDictApi {

    final ISysDictService sysDictService;

    @Override
    public List<SysDict> cache(String dictCode) {
        return sysDictService.cache(dictCode);
    }
}
