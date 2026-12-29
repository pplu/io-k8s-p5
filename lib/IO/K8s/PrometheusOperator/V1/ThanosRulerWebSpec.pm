package IO::K8s::PrometheusOperator::V1::ThanosRulerWebSpec;
# ABSTRACT: web defines the configuration of the ThanosRuler web server.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s httpConfig => '+IO::K8s::PrometheusOperator::V1::WebHTTPConfig';
k8s tlsConfig  => '+IO::K8s::PrometheusOperator::V1::WebTLSConfig';

=attr httpConfig

httpConfig defines HTTP parameters for web server.

=cut

=attr tlsConfig

tlsConfig defines the TLS parameters for HTTPS.

=cut

1;
