package IO::K8s::PrometheusOperator::V1alpha1::PrometheusAgent;
# ABSTRACT: The `PrometheusAgent` custom resource definition (CRD) defines a desired [Prometheus Agent](https://prometheus.io/blog/2021/11/16/agent/) setup to run in a Kubernetes cluster.
our $VERSION = '1.114';
use IO::K8s::APIObject
    api_version     => 'monitoring.coreos.com/v1alpha1',
    resource_plural => 'prometheusagents',
    subresources    => {
        scale  => {
            labelSelectorPath  => '.status.selector',
            specReplicasPath   => '.spec.shards',
            statusReplicasPath => '.status.shards'
        },
        status => {}
    };
with 'IO::K8s::Role::Namespaced';

k8s spec   => '+IO::K8s::PrometheusOperator::V1alpha1::PrometheusAgentSpec', { required => 'schema' };
k8s status => '+IO::K8s::PrometheusOperator::V1alpha1::PrometheusStatus';

=attr spec

spec defines the specification of the desired behavior of the Prometheus agent. More info:
https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#spec-and-status

=cut

=attr status

status defines the most recent observed status of the Prometheus cluster. Read-only.
More info:
https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#spec-and-status

=cut

1;
