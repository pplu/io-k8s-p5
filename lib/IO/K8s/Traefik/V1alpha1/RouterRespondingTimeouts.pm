package IO::K8s::Traefik::V1alpha1::RouterRespondingTimeouts;
# ABSTRACT: RespondingTimeouts defines the timeouts for responding to client requests.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s readTimeout  => IntOrStr, { pattern => "^([0-9]+(ns|us|\x{b5}s|ms|s|m|h)?)+\$" };
k8s writeTimeout => IntOrStr, { pattern => "^([0-9]+(ns|us|\x{b5}s|ms|s|m|h)?)+\$" };

=attr readTimeout

ReadTimeout defines the maximum duration for reading the request body, from when the router receives the request.
If zero, no timeout applies, and the entrypoint read timeout is lifted for the router.

=cut

=attr writeTimeout

WriteTimeout defines the maximum duration before timing out writes of the response, including the wait for the backend,
from when the router receives the request.
If zero, no timeout applies, and the entrypoint write timeout is lifted for the router.

=cut

1;
