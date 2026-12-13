# YanixLib 插件

YanixLib 是适用于 Minecraft 1.21.11 Purpur 的独立插件，为数据包提供命令桥接能力。无需修改 yanix 主数据包的附属数据包列表；附属数据包可以在自己的函数中调用 `/yanixlib` 命令。

## 构建与安装

需要 Java 21 和 Maven。在 `yanixlib` 目录执行：

```shell
mvn package
```

将 `yanixlib/target/YanixLib.jar` 放入服务器 `plugins` 目录，启动服务器。首次启动后，时间服务端点可在 `plugins/YanixLib/config.yml` 中调整。只接受 HTTPS 地址，插件不会跟随重定向。

默认命令权限为 `yanixlib.use`（仅 OP）。数据包函数以非 OP 玩家身份执行时，需要通过权限插件将该权限授予相应玩家。

## 数据包通信

所有响应写入 Minecraft 命令存储：

```text
yanixlib:api responses.<request-id>
```

请求 ID 必须以小写字母开头，后续仅可包含小写字母、数字、`_` 或 `-`，最长 32 个字符。完成读取后使用 `/yanixlib clear <request-id>` 清除响应，防止存储持续增长。

### 网络数据包

插件使用 `yanixlib:packet` Bukkit 插件消息通道，通过在线玩家连接收发 UTF-8 数据。客户端必须实现相同插件消息通道；原版数据包本身不能直接建立网络连接。单条消息上限为 12 KiB，每位玩家最多排队 32 条入站消息，队列满时新消息会被拒收并记录日志。

```mcfunction
# 发送到在线玩家；最后一个参数及后续参数以空格连接
yanixlib packet send Steve sent_1 hello_from_datapack

# 取出 Steve 最早到达的一条入站消息（读取会消费该消息）
yanixlib packet receive Steve received_1
data get storage yanixlib:api responses.received_1.payload
```

成功发送的响应包含 `status:"ok"` 和 `bytes`；接收响应包含 `status:"ok"`、`player` 与 `payload`。没有待收消息时响应为 `status:"error"`，不会产生虚假的成功结果。

### 外部真实时间戳

插件从配置的 HTTPS 时间端点读取 HTTP `Date` 响应头。请求异步执行，同一时间只允许一个请求，初始响应状态为 `pending`，完成后变为 `ok` 或 `error`：

```mcfunction
yanixlib time clock_1
data get storage yanixlib:api responses.clock_1.epoch_seconds
```

成功响应提供 Unix 秒 `epoch_seconds` 和换算后的 Unix 毫秒 `epoch_millis`（HTTP `Date` 头精度为秒）。时间服务不可用或响应缺少有效 `Date` 头时，状态会是 `error`。

### 文件读写

文件路径相对于 `plugins/YanixLib`，拒绝绝对路径、`.`/`..` 路径片段和符号链接。只支持 UTF-8 文本，单次读写上限为 12 KiB；写入时会创建缺少的父目录。

```mcfunction
yanixlib file write sample_1 data/example.txt hello_from_datapack
data get storage yanixlib:api responses.sample_1.status

yanixlib file read sample_2 data/example.txt
data get storage yanixlib:api responses.sample_2.content
```

文件写入命令将内容参数以单个空格连接。所有文件系统错误会作为命令错误报告，或写入对应响应的 `status:"error"` 与 `message` 字段。
