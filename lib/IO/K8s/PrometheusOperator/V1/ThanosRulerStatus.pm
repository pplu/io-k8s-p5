package IO::K8s::PrometheusOperator::V1::ThanosRulerStatus;
# ABSTRACT: status defines the most recent observed status of the ThanosRuler cluster.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s availableReplicas   => Int;
k8s conditions          => ['+IO::K8s::PrometheusOperator::V1::Condition'];
k8s paused              => Bool;
k8s replicas            => Int;
k8s unavailableReplicas => Int;
k8s updatedReplicas     => Int;

=attr availableReplicas

availableReplicas defines the total number of available pods (ready for at least minReadySeconds)
targeted by this ThanosRuler deployment.

=cut

=attr conditions

conditions defines the current state of the ThanosRuler object.

=cut

=attr paused

paused defines whether any actions on the underlying managed objects are
being performed. Only delete actions will be performed.

=cut

=attr replicas

replicas defines the total number of non-terminated pods targeted by this ThanosRuler deployment
(their labels match the selector).

=cut

=attr unavailableReplicas

unavailableReplicas defines the total number of unavailable pods targeted by this ThanosRuler deployment.

=cut

=attr updatedReplicas

updatedReplicas defines the total number of non-terminated pods targeted by this ThanosRuler deployment
that have the desired version spec.

=cut

1;
