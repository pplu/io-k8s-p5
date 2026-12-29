package IO::K8s::Traefik::V1alpha1::Mirroring;
# ABSTRACT: Mirroring defines the Mirroring service configuration.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s healthCheck        => '+IO::K8s::Traefik::V1alpha1::ServerHealthCheck';
k8s kind               => Str, { enum => [qw(Service TraefikService)] };
k8s maxBodySize        => Int;
k8s middlewares        => ['+IO::K8s::Traefik::V1alpha1::MiddlewareRef'];
k8s mirrorBody         => Bool;
k8s mirrors            => ['+IO::K8s::Traefik::V1alpha1::MirrorService'];
k8s name               => Str, { required => 'schema' };
k8s namespace          => Str;
k8s nativeLB           => Bool;
k8s nodePortLB         => Bool;
k8s passHostHeader     => Bool;
k8s passiveHealthCheck => '+IO::K8s::Traefik::V1alpha1::PassiveServerHealthCheck';
k8s port               => IntOrStr;
k8s responseForwarding => '+IO::K8s::Traefik::V1alpha1::ResponseForwarding';
k8s scheme             => Str;
k8s serversTransport   => Str;
k8s sticky             => '+IO::K8s::Traefik::V1alpha1::Sticky';
k8s strategy           => Str, { enum => [qw(wrr p2c hrw leasttime RoundRobin)] };
k8s streamBody         => Bool;
k8s weight             => Int, { minimum => 0 };

=attr healthCheck

Healthcheck defines health checks for ExternalName services.

=cut

=attr kind

Kind defines the kind of the Service.

=cut

=attr maxBodySize

MaxBodySize defines the maximum size allowed for the body of the request.
If the body is larger, the request is not mirrored.
Default value is -1, which means unlimited size.

=cut

=attr middlewares

Middlewares defines the list of references to Middleware resources to apply to the service.

=cut

=attr mirrorBody

MirrorBody defines whether the body of the request should be mirrored.
Default value is true.

=cut

=attr mirrors

Mirrors defines the list of mirrors where Traefik will duplicate the traffic.

=cut

=attr name

Name defines the name of the referenced Kubernetes Service or TraefikService.
The differentiation between the two is specified in the Kind field.

=cut

=attr namespace

Namespace defines the namespace of the referenced Kubernetes Service or TraefikService.

=cut

=attr nativeLB

NativeLB controls, when creating the load-balancer,
whether the LB's children are directly the pods IPs or if the only child is the Kubernetes Service clusterIP.
The Kubernetes Service itself does load-balance to the pods.
By default, NativeLB is false.

=cut

=attr nodePortLB

NodePortLB controls, when creating the load-balancer,
whether the LB's children are directly the nodes internal IPs using the nodePort when the service type is NodePort.
It allows services to be reachable when Traefik runs externally from the Kubernetes cluster but within the same network of the nodes.
By default, NodePortLB is false.

=cut

=attr passHostHeader

PassHostHeader defines whether the client Host header is forwarded to the upstream Kubernetes Service.
By default, passHostHeader is true.

=cut

=attr passiveHealthCheck

PassiveHealthCheck defines passive health checks for ExternalName services.

=cut

=attr port

Port defines the port of a Kubernetes Service.
This can be a reference to a named port.

=cut

=attr responseForwarding

ResponseForwarding defines how Traefik forwards the response from the upstream Kubernetes Service to the client.

=cut

=attr scheme

Scheme defines the scheme to use for the request to the upstream Kubernetes Service.
It defaults to https when Kubernetes Service port is 443, http otherwise.

=cut

=attr serversTransport

ServersTransport defines the name of ServersTransport resource to use.
It allows to configure the transport between Traefik and your servers.
Can only be used on a Kubernetes Service.

=cut

=attr sticky

Sticky defines the sticky sessions configuration.
More info: https://doc.traefik.io/traefik/v3.8/reference/routing-configuration/http/load-balancing/service/#sticky-sessions

=cut

=attr strategy

Strategy defines the load balancing strategy between the servers.
Supported values are: wrr (Weighed round-robin), p2c (Power of two choices), hrw (Highest Random Weight), and leasttime (Least-Time).
RoundRobin value is deprecated and supported for backward compatibility.

=cut

=attr streamBody

StreamBody defines whether the request body is streamed to the mirrors while the main service reads it,
instead of being buffered in memory before reaching the main service.
A mirror reading the body too slowly is aborted, so that it never slows the main request down.
It has no effect when MirrorBody is false, and cannot be used with MaxBodySize.
Default value is false.

=cut

=attr weight

Weight defines the weight and should only be specified when Name references a TraefikService object
(and to be precise, one that embeds a Weighted Round Robin).

=cut

1;
