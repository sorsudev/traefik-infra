echo never > /sys/kernel/mm/transparent_hugepage/enabled
echo never > /sys/kernel/mm/transparent_hugepage/defrag

sysctl -w net.core.somaxconn=512

sysctl vm.overcommit_memory=1
redis-server --save 60 1000 --loglevel warning --requirepass $REDISPASS --bind 0.0.0.0
