# API Key 修复指南

## 问题原因
应用显示"invalid api key"是因为当前的API密钥不正确或已过期。

## 解决方案

### 步骤 1: 获取正确的API密钥
1. 访问 Supabase 控制台:
   ```
   https://supabase.com/dashboard/project/gefenhjgnjpqeymresxk/settings/api
   ```

2. 复制 **anon** public key (通常以 `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9` 开头)

### 步骤 2: 更新API密钥

#### 方法 A: 使用脚本更新
```bash
# 运行更新脚本
dart update_api_key.dart YOUR_NEW_API_KEY
```

#### 方法 B: 手动更新
1. 打开 `lib/utils/environment.dart`
2. 找到这行:
   ```dart
   const supabaseAnonKey = String.fromEnvironment('SUPABASE_KEY', defaultValue: 'CURRENT_KEY');
   ```
3. 将 `CURRENT_KEY` 替换为您的新密钥

#### 方法 C: 使用命令行参数
```bash
# 直接运行时指定密钥
flutter run -d RFCT81GGQ1A --dart-define=SUPABASE_KEY=YOUR_NEW_KEY
```

### 步骤 3: 重新运行应用
```bash
flutter clean
flutter pub get
flutter run -d RFCT81GGQ1A
```

## 验证
- 应用应该能够正常启动
- 用户注册功能应该工作正常
- 不再显示"invalid api key"错误

## 常见问题
- 确保复制的是 **anon** key，不是 service_role key
- 确保密钥完整，没有遗漏字符
- 如果问题持续，可能需要重新生成密钥