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
