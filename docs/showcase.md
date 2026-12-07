---
title: Clarity 主题样式检视文档
author: Typora V2
date: 2026-12-07
tags: [Typography, Notion, ChatGPT, Markdown]
---

# 一级标题：Clarity 主题排版与细节检视

这是一份专门用于检视 Typora V2 主题效果的综合样本。好的中文排版应该做到**块内紧致、块间透气**：同一段落内的多行文字紧密抱团，而段落与段落之间留有恰到好处的呼吸感。同时测试中文弯引号“双引号”与‘单引号’，以及直角引号「书名或强调」与『嵌套引用』的显示是否端正饱满。

English prose should feel equally calm and balanced alongside CJK text. Notice how **semibold emphasis**, *italic styling*, ~~strikethrough text~~, ==highlighted phrases==, `inline_code_token`, and [external links](https://typora.io) interact within a single paragraph without visually fighting each other.

---

## 二级标题：标题层级与段落呼吸感

这一段紧跟在二级标题下方，用来检查标题「上松下紧」的节奏：标题上方应该与上一章节拉开明显距离，而下方则贴近本节正文，让视觉归属一目了然。

### 三级标题：信息密度测试

在长文档阅读中，信息密度并不是越挤越好。如果行距和段距过于接近，整页就会粘成一整块文字墙；反之如果行高和段距同时拉得太大，一屏能看到的有效信息又会太少。

#### 四级标题：细节与微交互

##### 五级标题：次级说明标题

###### 六级标题：最小层级标题

---

## 引用块与 Callout 提示框

> 好的排版应当像一只透明的水晶酒杯，读者透过它只看见美酒本身，而不会注意到杯壁的存在。
>
> Good typography is invisible — it guides the eye effortlessly across structure, hierarchy, and meaning.

下面是 Typora V2 原生支持的 5 种 GitHub Alert（也是可以改造成 Notion Callout 卡片的区域）：

> [!NOTE]
> **Note 提示**：用于记录背景说明、补充上下文或一般性参考信息。

> [!TIP]
> **Tip 技巧**：按 `⌘ + ,` 打开 **Settings ▸ View**，可以直接切换主题内置的 Accent 强调色卡和深色底色。

> [!IMPORTANT]
> **Important 重要**：在 Typora V2 中，尺寸与间距应写在 `theme.toml`，而 `theme.css` 只负责装饰，以免影响长文档虚拟滚动。

> [!WARNING]
> **Warning 注意**：切换不同主题后，建议同时检查浅色与深色模式下的对比度与可读性。

> [!CAUTION]
> **Caution 警示**：高风险操作或不可逆变更应当在文档中以明确视觉层级标出。

---

## 列表与待办事项

### 无序列表（三级嵌套）

- 第一级列表项：检验实心圆点与中文正文的基线对齐。
  - 第二级列表项：检验空心圆点与缩进层次。
    - 第三级列表项：检验实心方块与深层嵌套表现。
  - 回到第二级列表项：测试连续多行文本换行后的悬挂缩进效果，确保第二行文字与首行文字左对齐，不会跑到圆点正下方。
- 第一级另一项：检验列表块与上下文的间距。

### 有序列表

1. 检验粗体等宽数字序号（`1.` `2.` `3.`）的清晰度。
2. 检验英文与数字混排时的阅读节奏，例如 2026 年 12 月 7 日。
3. 检验连续列表项之间的垂直紧凑度。

### 待办清单（To-Do）

- [x] 提取 ChatGPT 登录后完整版 CSS 变量与代码高亮色板
- [x] 提取 Notion 线上暖中性色系、字号阶梯与块间距规律
- [ ] 评估是否将 GitHub Alert 改造成 Notion 柔和圆角 Callout 卡片
- [ ] 评估引用块是否改为 Notion 主文字深色 + 实色竖线

---

## 代码块与语法高亮

```python
from dataclasses import dataclass
from typing import Optional

@dataclass
class ThemeMetrics:
    """检查代码块里的中文注释、字符串、关键字与数字配色"""
    font_size: int = 15
    line_height: float = 1.54
    content_width: int = 800
    accent: Optional[str] = "#2383e2"

def describe_density(m: ThemeMetrics) -> str:
    leading = m.font_size * (m.line_height - 1)
    return f"字号 {m.font_size}px，行间净空约 {leading:.1f}px"

if __name__ == "__main__":
    print(describe_density(ThemeMetrics()))
```

```typescript
// TypeScript 示例：检查类型标注、属性键与模板字符串
interface TypographySpec {
  family: string;
  weight: 400 | 500 | 600;
  cjkOptimized: boolean;
}

const clarity: TypographySpec = {
  family: "PingFang SC",
  weight: 600,
  cjkOptimized: true,
};
```

---

## 表格样式

| 元素 | 当前 Clarity 方案 | Notion 原生风格 | 备注 |
| :--- | :--- | :--- | :--- |
| 行内代码 | 珊瑚红 `#cf5148` + 暖灰底 | 珊瑚红 `#cf5148` + 暖灰底 | 辨识度高 |
| 表格边框 | 极简横线（`lines`） | 细框网格 + 暖灰表头 | 可加行悬停微光 |
| 引用块 | 次级灰文字 + 半透明竖条 | 主文字深色 + 实色竖条 | 取决于个人偏好 |
| Alert / Callout | 直角灰底 + 左侧 4px 彩条 | `10px` 圆角 + 柔和专属粉彩底 | 视觉差异最大 |
| 待办勾选框 | `4px` 圆角 + `1px` 淡框 | `2.5px` 微圆角 + `1.5px` 深框 | 勾选后变 Notion 蓝 |

---

## 脚注与尾注·

你可以在这里直观感受脚注上标[^1]在中文段落中的视觉重量，以及底部分割线和脚注区域的整体协调感。

[^1]: 这是一条脚注示例，用来检视 `.md-footnote` 与文末注释区的字号与对比度。