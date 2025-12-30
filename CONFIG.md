# AI 图片生成器配置文件

## API 配置

请在 `script.js` 文件中修改以下配置：

```javascript
const CONFIG = {
  // API 服务地址
  apiUrl: "http://127.0.0.1:8045/v1",

  // API 密钥
  apiKey: "sk-5dddd30292e943a2bb7a88e127a1917d",

  // 模型名称
  model: "gemini-3-pro-image",

  // 最大历史记录数量
  maxHistoryItems: 12,
};
```

## 快速配置步骤

1. 打开 `script.js` 文件
2. 找到文件开头的 `CONFIG` 对象
3. 修改 `apiUrl` 为你的 API 服务地址
4. 修改 `apiKey` 为你的 API 密钥
5. 保存文件并刷新浏览器

## 支持的图片尺寸

在 API 请求中使用 `extra_body.size` 参数：

- `1024x1024` - 正方形 (1:1)
- `1280x720` - 横向 (16:9)
- `720x1280` - 纵向 (9:16)
- `1216x896` - 宽屏 (4:3)

## 示例 API 调用

```javascript
const response = await fetch(`${CONFIG.apiUrl}/chat/completions`, {
  method: "POST",
  headers: {
    "Content-Type": "application/json",
    Authorization: `Bearer ${CONFIG.apiKey}`,
  },
  body: JSON.stringify({
    model: CONFIG.model,
    messages: [
      {
        role: "user",
        content: "你的图片描述",
      },
    ],
    extra_body: {
      size: "1024x1024",
    },
  }),
});
```

## 故障排查

### API 连接失败

1. 检查 `apiUrl` 是否正确
2. 确认 API 服务正在运行
3. 检查防火墙设置
4. 查看浏览器控制台错误信息

### 认证失败

1. 验证 `apiKey` 是否正确
2. 确认 API 密钥未过期
3. 检查 API 密钥权限

### 生成超时

1. 检查网络连接
2. 尝试简化提示词
3. 检查 API 服务器负载
