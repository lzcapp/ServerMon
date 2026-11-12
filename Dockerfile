# PHP 8.4.27 includes the fixes for CVE-2026-109618 / CVE-2026-109619 ("PHP2Shell").
# Do not downgrade below the patched lines: 8.2.35, 8.3.36, 8.4.27, 8.5.12.
FROM php:8.4.27-apache-trixie

# 复制应用程序文件到容器中
COPY . /var/www/html/

# 暴露80端口
EXPOSE 80

HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 CMD curl http://localhost/ || exit 1

# 启动Apache服务器并运行应用程序
CMD ["apache2-foreground"]
