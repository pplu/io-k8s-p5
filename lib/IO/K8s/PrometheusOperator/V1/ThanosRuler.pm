package IO::K8s::PrometheusOperator::V1::ThanosRuler;
# ABSTRACT: The `ThanosRuler` custom resource definition (CRD) defines a desired [Thanos Ruler](https://github.com/thanos-io/thanos/blob/main/docs/components/rule.md) setup to run in a Kubernetes cluster.
our $VERSION = '1.114';
use IO::K8s::APIObject
    api_version     => 'monitoring.coreos.com/v1',
    resource_plural => 'thanosrulers',
    subresources    => { status => {} };
with 'IO::K8s::Role::Namespaced';

k8s spec   => '+IO::K8s::PrometheusOperator::V1::ThanosRulerSpec', { required => 'schema' };
k8s status => '+IO::K8s::PrometheusOperator::V1::ThanosRulerStatus';

=attr spec

spec defines the specification of the desired behavior of the ThanosRuler cluster. More info:
https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#spec-and-status

=cut

=attr status

status defines the most recent observed status of the ThanosRuler cluster. Read-only.
More info:
https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#spec-and-status

=cut

1;
