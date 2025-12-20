# 3D Monster Hand Tracking Demo

一个基于WebGL和手势识别的3D交互演示项目。使用Three.js渲染3D场景，通过MediaPipe实现手势追踪，控制3D怪物模型的移动和物理效果。

## 功能特性

- 🎮 **手势控制**：通过摄像头识别手势，实现隔空控制3D模型
- 🎨 **3D渲染**：使用Three.js实现高质量的3D场景渲染
- ⚡ **物理效果**：包含重力、碰撞检测和撞击粒子效果
- 🌩️ **动态光照**：实时闪电效果和动态光照系统
- 🌲 **环境场景**：包含树木、地面纹理等环境元素

## 技术栈

- **Three.js** (v0.136.0) - 3D图形渲染
- **MediaPipe Hands** - 手势识别
- **WebGL** - 硬件加速渲染
- **GLTF** - 3D模型格式

## 使用方法

1. 确保所有资源文件都在项目目录中：
   - `monster.glb` - 怪物3D模型
   - `tree.glb` - 树木3D模型
   - `sky.jpg` - 天空环境贴图
   - `ground_color.jpg` - 地面颜色贴图
   - `ground_normal.jpg` - 地面法线贴图
   - `ground_roughness.jpg` - 地面粗糙度贴图
   - `ground_disp.png` - 地面置换贴图

2. 使用本地服务器打开 `index.html`（由于CORS限制，不能直接双击打开）：
   ```bash
   # 使用Python
   python -m http.server 8000
   
   # 或使用Node.js
   npx serve
   ```

3. 在浏览器中访问 `http://localhost:8000`

4. 允许浏览器访问摄像头权限

5. 使用手势控制：
   - 将拇指和食指捏合，可以控制怪物模型移动
   - 松开手势，怪物会受重力影响下落
   - 落地时会产生撞击粒子效果

## 项目结构

```
strange_tells/
├── index.html          # 主HTML文件
├── monster.glb         # 怪物3D模型
├── tree.glb            # 树木3D模型
├── sky.jpg             # 天空环境贴图
├── ground_color.jpg    # 地面颜色贴图
├── ground_normal.jpg   # 地面法线贴图
├── ground_roughness.jpg # 地面粗糙度贴图
├── ground_disp.png     # 地面置换贴图
└── README.md           # 项目说明文档
```

## 注意事项

- 需要支持WebGL的现代浏览器
- 需要摄像头权限用于手势识别
- 建议使用HTTPS或localhost访问以确保MediaPipe正常工作

## 许可证

本项目仅供学习和演示使用。请确保所有使用的资源文件（模型、贴图等）都拥有合法的使用权。



