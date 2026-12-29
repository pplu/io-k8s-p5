package IO::K8s::PrometheusOperator::V1alpha1::AlertmanagerConfig;
# ABSTRACT: AlertmanagerConfig configures the Prometheus Alertmanager, specifying how alerts should be grouped, inhibited and notified to external systems.
our $VERSION = '1.115';
use IO::K8s::APIObject
    api_version     => 'monitoring.coreos.com/v1alpha1',
    resource_plural => 'alertmanagerconfigs',
    subresources    => { status => {} };
with 'IO::K8s::Role::Namespaced';

k8s spec   => '+IO::K8s::PrometheusOperator::V1alpha1::AlertmanagerConfigSpec', { required => 'schema' };
k8s status => '+IO::K8s::PrometheusOperator::V1alpha1::ConfigResourceStatus';

=attr spec

spec defines the specification of AlertmanagerConfigSpec

=cut

=attr status

status defines the status subresource. It is under active development and is updated only when the
"StatusForConfigurationResources" feature gate is enabled.

Most recent observed status of the ServiceMonitor. Read-only.
More info:
https://github.com/kubernetes/community/blob/master/contributors/devel/sig-architecture/api-conventions.md#spec-and-status

=cut

1;
