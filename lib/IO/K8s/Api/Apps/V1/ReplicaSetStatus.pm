package IO::K8s::Api::Apps::V1::ReplicaSetStatus;
# ABSTRACT: ReplicaSetStatus represents the current status of a ReplicaSet.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s availableReplicas => Int;

=attr availableReplicas

The number of available non-terminating pods (ready for at least minReadySeconds) for this replica set.

=cut

k8s conditions => ['Apps::V1::ReplicaSetCondition'];

=attr conditions

Represents the latest available observations of a replica set's current state.

=cut

k8s fullyLabeledReplicas => Int;

=attr fullyLabeledReplicas

The number of non-terminating pods that have labels matching the labels of the pod template of the replicaset.

=cut

k8s observedGeneration => Int;

=attr observedGeneration

ObservedGeneration reflects the generation of the most recently observed ReplicaSet.

=cut

k8s readyReplicas => Int;

=attr readyReplicas

The number of non-terminating pods targeted by this ReplicaSet with a Ready Condition.

=cut

k8s replicas => Int, 'required';

=attr replicas

Replicas is the most recently observed number of non-terminating pods. More info: https://kubernetes.io/docs/concepts/workloads/controllers/replicaset

=cut

k8s terminatingReplicas => Int;

=attr terminatingReplicas

The number of terminating pods for this replica set. Terminating pods have a non-null .metadata.deletionTimestamp and have not yet reached the Failed or Succeeded .status.phase.

This is a beta field and requires enabling DeploymentReplicaSetTerminatingReplicas feature (enabled by default).

=cut

1;
