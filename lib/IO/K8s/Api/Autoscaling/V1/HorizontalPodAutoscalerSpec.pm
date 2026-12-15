package IO::K8s::Api::Autoscaling::V1::HorizontalPodAutoscalerSpec;
# ABSTRACT: specification of a horizontal pod autoscaler.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s maxReplicas => Int, 'required';

=attr maxReplicas

maxReplicas is the upper limit for the number of pods that can be set by the autoscaler; cannot be smaller than MinReplicas.

=cut

k8s minReplicas => Int;

=attr minReplicas

minReplicas is the lower limit for the number of replicas to which the autoscaler can scale down.  It defaults to 1 pod.  minReplicas is allowed to be 0 if the alpha feature gate HPAScaleToZero is enabled and at least one Object or External metric is configured.  Scaling is active as long as at least one metric value is available.

=cut

k8s scaleTargetRef => 'Autoscaling::V1::CrossVersionObjectReference', 'required';

=attr scaleTargetRef

scaleTargetRef is the reference to scaled resource; horizontal pod autoscaler will learn the current resource consumption and will set the desired number of pods by using its Scale subresource.

=cut

k8s targetCPUUtilizationPercentage => Int;

=attr targetCPUUtilizationPercentage

targetCPUUtilizationPercentage is the target average CPU utilization (represented as a percentage of requested CPU) over all the pods; if not specified the default autoscaling policy will be used.

=cut

1;
