# CloudWatch Container Insights Queries

## CPU and Memory for Tasks

```sql
fields @timestamp, @message
| filter Type = "Task"
| filter @message like /CPUUtilized/ or @message like /MemoryUtilized/
| stats max(CPUUtilized) as maxCpu, max(MemoryUtilized) as maxMem by TaskId
| sort maxCpu desc
```

## ECS Agent Logs (Instance Level)

```sql
fields @timestamp, @message
| filter @log like /ecs-agent/
| sort @timestamp desc
| limit 50
```

## Identify Tasks Restarted by Auto Scaling

```sql
fields @timestamp, DesiredCount, RunningCount, Event
| filter Event like /has started/ or Event like /was stopped/
| sort @timestamp desc
```

## Network Throughput per Node

```sql
fields @timestamp, interface, rx_bytes, tx_bytes
| filter Type = "Node" and MetricName = "NetworkRxBytes"
| stats max(rx_bytes) as peak_rx, max(tx_bytes) as peak_tx by InstanceId
```

Use these queries during troubleshooting or soak testing to verify that scaling events correlate with load generation.
