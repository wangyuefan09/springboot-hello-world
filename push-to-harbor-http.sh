#!/bin/bash

echo "=== 推送镜像到Harbor test项目 (HTTP) ==="

# Harbor配置
HARBOR_HOST="10.12.3.232"
HARBOR_PORT="80"
HARBOR_PROJECT="test"
HARBOR_USERNAME="U92035"
HARBOR_PASSWORD="Aiplatform@gw98"

# 镜像配置
IMAGE_NAME="springboot-hello-world"
IMAGE_TAG="latest"
HARBOR_IMAGE_TAG="v1.0.0"

# 完整的Harbor镜像名称
HARBOR_IMAGE_NAME="${HARBOR_HOST}:${HARBOR_PORT}/${HARBOR_PROJECT}/${IMAGE_NAME}:${HARBOR_IMAGE_TAG}"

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

# 2. 配置Docker信任HTTP连接
echo ""
echo "2. 配置Docker信任HTTP连接..."
echo "请手动在Docker Desktop中添加以下配置到Docker Engine:"
echo '{"insecure-registries": ["10.12.3.232:80"]}'
echo ""
echo "或者运行以下命令（需要重启Docker Desktop）:"
echo "cp docker-daemon-config.json ~/Library/Group\\ Containers/group.com.docker/settings.json"
echo ""

read -p "是否已配置Docker Desktop? (y/n): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "请先配置Docker Desktop，然后重新运行此脚本"
    exit 1
fi

# 3. 登录Harbor
echo ""
echo "3. 登录Harbor..."
echo ${HARBOR_PASSWORD} | docker login ${HARBOR_HOST}:${HARBOR_PORT} -u ${HARBOR_USERNAME} --password-stdin

if [ $? -eq 0 ]; then
    echo "✅ Harbor登录成功"
else
    echo "❌ Harbor登录失败"
    echo "请确保已正确配置Docker Desktop的insecure-registries"
    exit 1
fi

# 4. 推送镜像
echo ""
echo "4. 推送镜像到test项目..."
docker push ${HARBOR_IMAGE_NAME}

if [ $? -eq 0 ]; then
    echo "✅ 镜像推送成功"
    echo ""
    echo "=== 推送完成 ==="
    echo "镜像地址: ${HARBOR_IMAGE_NAME}"
    echo ""
    echo "您可以在Harbor Web界面查看推送的镜像:"
    echo "http://${HARBOR_HOST}:${HARBOR_PORT}/harbor/projects/${HARBOR_PROJECT}/repositories/${IMAGE_NAME}"
else
    echo "❌ 镜像推送失败"
    exit 1
fi

# 5. 清理本地标签（可选）
echo ""
read -p "是否删除本地Harbor标签? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    docker rmi ${HARBOR_IMAGE_NAME}
    echo "✅ 本地Harbor标签已删除"
fi 