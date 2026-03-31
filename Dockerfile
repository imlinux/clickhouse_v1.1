FROM centos:7

# 修复源
COPY CentOS-Base.repo /etc/yum.repos.d/

# 刷新缓存并安装依赖（关键）
RUN yum clean all && yum makecache && \
    yum install -y \
        openssl-libs \
        libicu \
        unixODBC \
    && yum clean all

# 拷贝 clickhouse
COPY etc /etc
COPY usr /usr


EXPOSE 8123 9000

CMD ["/usr/bin/clickhouse", "server", "--config-file=/etc/clickhouse-server/config.xml"]