# 第三方代码修改说明（Modifications）

依据 Apache License 2.0 第 4(b) 条，本文件记录本项目对复制或改编的第三方开源代码所做的修改。

## 1. AbstractDataBufferDecoder.java

- 文件：`spring-taybct-gateway/src/main/java/org/springframework/core/codec/AbstractDataBufferDecoder.java`
- 来源：Spring Framework（`org.springframework.core.codec.AbstractDataBufferDecoder`）
- 版权：Copyright 2002-2024 the original author or authors
- 许可证：Apache License 2.0
- 修改内容：
  - `maxInMemorySize` 由实例字段改为 `static` 字段，并在相关方法中通过类名访问。
  - 复制时遗漏的原始版权与许可声明已补回文件头。

## 2. 其他说明

除上述文件外，本项目未发现其他从第三方项目复制或改编的源码文件；其余第三方组件均以 Maven 依赖方式使用，详见 `THIRD-PARTY.txt`。
