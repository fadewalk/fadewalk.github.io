#!/usr/bin/env bash
# 构建 Hugo 站点，并把产物同步到仓库根目录。
# GitHub Pages 直接从 main 分支根目录发布，所以 index.html / css / js 都是提交进仓库的构建结果。
set -euo pipefail
cd "$(dirname "$0")"

rm -rf hugo/public
hugo --source hugo --minify --destination public

# 只替换本站生成的顶层产物；hugo/、README、.git 等源码目录不动
rm -rf css js webfonts icons
rm -f index.html 404.html robots.txt sitemap.xml favicon.svg

cp -R hugo/public/css hugo/public/js hugo/public/webfonts hugo/public/icons ./
cp hugo/public/index.html hugo/public/404.html hugo/public/robots.txt \
   hugo/public/sitemap.xml hugo/public/favicon.svg ./

# 关掉 GitHub Pages 的 Jekyll 处理
touch .nojekyll
echo "构建完成：根目录 index.html 与静态资源已更新"
