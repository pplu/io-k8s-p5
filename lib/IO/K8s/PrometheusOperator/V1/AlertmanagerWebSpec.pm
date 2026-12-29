package IO::K8s::PrometheusOperator::V1::AlertmanagerWebSpec;
# ABSTRACT: web defines the web command line flags when starting Alertmanager.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s corsOrigin     => Str;
k8s getConcurrency => Int, { minimum => 0 };
k8s httpConfig     => '+IO::K8s::PrometheusOperator::V1::WebHTTPConfig';
k8s timeout        => Int, { minimum => 0 };
k8s tlsConfig      => '+IO::K8s::PrometheusOperator::V1::WebTLSConfig';

=attr corsOrigin

corsOrigin is a fully anchored regular expression matching the origins
allowed to call the API from a browser. This corresponds to the
Alertmanager's `--web.cors.origin` flag.
It requires Alertmanager >= v0.34.2.

=cut

=attr getConcurrency

getConcurrency defines the maximum number of GET requests processed concurrently. This corresponds to the
Alertmanager's `--web.get-concurrency` flag.

=cut

=attr httpConfig

httpConfig defines HTTP parameters for web server.

=cut

=attr timeout

timeout for HTTP requests. This corresponds to the Alertmanager's
`--web.timeout` flag.

=cut

=attr tlsConfig

tlsConfig defines the TLS parameters for HTTPS.

=cut

1;
