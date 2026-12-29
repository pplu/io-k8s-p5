package IO::K8s::Traefik::V1alpha1::Tap;
# ABSTRACT: Tap holds the tap middleware configuration.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s request  => '+IO::K8s::Traefik::V1alpha1::TapRequest';
k8s response => '+IO::K8s::Traefik::V1alpha1::TapResponse';

=attr request

Request defines where and how the request records are sent.
When omitted, requests are not recorded.

=cut

=attr response

Response defines where and how the response records are sent.
When omitted, responses are not recorded.

=cut

1;
