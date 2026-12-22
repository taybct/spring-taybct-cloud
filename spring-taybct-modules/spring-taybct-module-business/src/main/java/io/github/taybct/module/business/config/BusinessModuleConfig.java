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

package io.github.taybct.module.business.config;

import cn.afterturn.easypoi.handler.inter.IExcelDictHandler;
import io.github.taybct.api.system.dubbo.ISysDictApi;
import io.github.taybct.api.system.handle.ExcelSysDictHandler;
import io.github.taybct.tool.core.poi.easypoi.service.IExcelService;
import io.github.taybct.tool.core.poi.easypoi.service.impl.ExcelServiceImpl;
import io.github.taybct.tool.core.poi.easypoi.util.EasyPOIUtil;
import org.apache.dubbo.config.annotation.DubboReference;
import org.springframework.boot.autoconfigure.AutoConfiguration;
import org.springframework.boot.autoconfigure.AutoConfigureOrder;
import org.springframework.context.annotation.Bean;
import org.springframework.core.Ordered;

/**
 * <pre>
 * 系统模块配置
 * </pre>
 *
 * @author XiJieYin
 * @since 2024/12/9 15:08
 */
@AutoConfiguration
@AutoConfigureOrder(Ordered.LOWEST_PRECEDENCE)
public class BusinessModuleConfig {

    @DubboReference
    ISysDictApi sysDictApi;

    @Bean
    public IExcelDictHandler excelDictHandler() {
        IExcelDictHandler excelDictHandler = new ExcelSysDictHandler(sysDictApi::cache);
        EasyPOIUtil.excelDictHandler = excelDictHandler;
        return excelDictHandler;
    }

    @Bean
    public IExcelService excelService() {
        return new ExcelServiceImpl();
    }

}
