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

package io.github.taybct.module.system.handle;

import io.github.taybct.module.system.config.IForceAllClientUserByRole;
import org.springframework.boot.autoconfigure.AutoConfiguration;

import java.util.Collection;

/**
 * 是否清理角色
 *
 * @author XiJieYin <br> 2023/6/19 15:17
 */
@AutoConfiguration
public class ForceAllClientUserByRole implements IForceAllClientUserByRole {

    @Override
    public void accept(String s, Collection<Long> longs) {
        // 这里默认不处理按角色掉线用户，因为角色关联的用户可能太多了
    }
}
