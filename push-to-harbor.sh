#!/bin/bash

# Harbor配置
HARBOR_HOST="10.12.3.232"          # Harbor地址 (去掉http://)
HARBOR_PORT="80"                    # Harbor端口 80
HARBOR_PROJECT="test"               # 推送到test项目
HARBOR_USERNAME="U92035"            # 用户名
HARBOR_PASSWORD="Aiplatform@gw98"   # 密码

# 镜像配置
IMAGE_NAME="springboot-hello-world"
IMAGE_TAG="latest"
HARBOR_IMAGE_TAG="v1.0.0"          # 推送到Harbor的标签

# 完整的Harbor镜像名称
HARBOR_IMAGE_NAME="${HARBOR_HOST}:${HARBOR_PORT}/${HARBOR_PROJECT}/${IMAGE_NAME}:${HARBOR_IMAGE_TAG}"

echo "=== 推送镜像到Harbor ==="
echo "Harbor地址: ${HARBOR_HOST}:${HARBOR_PORT}"
echo "项目名称: ${HARBOR_PROJECT}"
echo "镜像名称: ${HARBOR_IMAGE_NAME}"
echo ""

# 1. 给镜像打标签
echo "1. 给镜像打标签..."
docker tag ${IMAGE_NAME}:${IMAGE_TAG} ${HARBOR_IMAGE_NAME}

if [ $? -eq 0 ]; then
    echo "✅ 镜像标签创建成功"
else
    echo "❌ 镜像标签创建失败"
    exit 1
fi

# 2. 登录Harbor
echo ""
echo "2. 登录Harbor..."
echo ${HARBOR_PASSWORD} | docker login ${HARBOR_HOST}:${HARBOR_PORT} -u ${HARBOR_USERNAME} --password-stdin

if [ $? -eq 0 ]; then
    echo "✅ Harbor登录成功"
else
    echo "❌ Harbor登录失败"
    exit 1
fi

# 3. 推送镜像
echo ""
echo "3. 推送镜像到Harbor..."
docker push ${HARBOR_IMAGE_NAME}

if [ $? -eq 0 ]; then
    echo "✅ 镜像推送成功"
    echo ""
    echo "=== 推送完成 ==="
    echo "镜像地址: ${HARBOR_IMAGE_NAME}"
    echo ""
    echo "您可以在Harbor Web界面查看推送的镜像:"
    echo "https://${HARBOR_HOST}:${HARBOR_PORT}/harbor/projects/${HARBOR_PROJECT}/repositories/${IMAGE_NAME}"
else
    echo "❌ 镜像推送失败"
    exit 1
fi

# 4. 清理本地标签（可选）
echo ""
read -p "是否删除本地Harbor标签? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    docker rmi ${HARBOR_IMAGE_NAME}
    echo "✅ 本地Harbor标签已删除"
fi 