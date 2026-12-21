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
