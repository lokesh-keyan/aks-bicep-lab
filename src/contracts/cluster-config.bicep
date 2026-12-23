@sealed()
type WorkloadPoolConfig = {
  nodeCount: 1 | 2
}

@export()
@sealed()
type ClusterConfigV1 = {
  schemaVersion: 1
  kubernetesVersion: string
  systemNodeVmSize: 'Standard_D4ds_v5' | 'Standard_D8ds_v5'
  systemNodeCount: int?
  workloadPool: WorkloadPoolConfig?
}
