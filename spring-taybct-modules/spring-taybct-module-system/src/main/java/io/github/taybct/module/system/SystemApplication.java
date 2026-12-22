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

package io.github.taybct.module.system;

import io.github.taybct.module.system.listener.CloseListener;
import io.github.taybct.module.system.listener.StartListener;
import io.github.taybct.tool.cloud.annotation.TayBctCloudConfig;
import lombok.extern.slf4j.Slf4j;
import org.apache.dubbo.config.spring.context.annotation.EnableDubbo;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.cache.annotation.EnableCaching;

/**
 * 启动类
 *
 * @author xijieyin
 */
//@EnableDubbo
@TayBctCloudConfig
@SpringBootApplication
@Slf4j
@EnableCaching
@EnableDubbo
// 指定要扫描的Mapper类的包的路径
@MapperScan({"io.github.taybct.**.mapper"})
public class SystemApplication {

    public static void main(String[] args) {
        long beginTime = System.currentTimeMillis();
        SpringApplication sa = new SpringApplication(SystemApplication.class);
        // 程序启动监听器
        sa.addListeners(new StartListener());
        // 程序停止监听器
        sa.addListeners(new CloseListener());
        sa.run(args);
        long time = System.currentTimeMillis() - beginTime;
        log.info("\33[40;32;0m" + "启动成功！耗时 : " + time + "\t\t\t\33[0m");
    }

}
