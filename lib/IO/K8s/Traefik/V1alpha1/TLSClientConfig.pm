package IO::K8s::Traefik::V1alpha1::TLSClientConfig;
# ABSTRACT: TLS defines the TLS configuration
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s certificatesSecrets => [Str];
k8s cipherSuites        => [Str];
k8s curvePreferences    => [Str];
k8s insecureSkipVerify  => Bool;
k8s maxVersion          => Str;
k8s minVersion          => Str;
k8s peerCertSANs        => ['+IO::K8s::Traefik::V1alpha1::SAN'];
k8s peerCertURI         => Str;
k8s rootCAs             => ['+IO::K8s::Traefik::V1alpha1::RootCA'];
k8s rootCAsSecrets      => [Str];
k8s serverName          => Str;
k8s spiffe              => '+IO::K8s::Traefik::V1alpha1::Spiffe';

=attr certificatesSecrets

CertificatesSecrets defines a list of secret storing client certificates for mTLS.

=cut

=attr cipherSuites

CipherSuites defines the cipher suites to use when contacting backend servers.

=cut

=attr curvePreferences

CurvePreferences defines the key exchanges to offer when contacting backend servers.

=cut

=attr insecureSkipVerify

InsecureSkipVerify disables TLS certificate verification.

=cut

=attr maxVersion

MaxVersion defines the maximum TLS version to use when contacting backend servers.

=cut

=attr minVersion

MinVersion defines the minimum TLS version to use when contacting backend servers.

=cut

=attr peerCertSANs

PeerCertSANs defines the peer cert Subject Alternative Names used to match against SAN during the peer certificate verification.

=cut

=attr peerCertURI

PeerCertURI defines the peer cert URI used to match against SAN URI during the peer certificate verification.

Deprecated: PeerCertURI is deprecated, please use the PeerCertSANs option instead.

=cut

=attr rootCAs

RootCAs defines a list of CA certificate Secrets or ConfigMaps used to validate server certificates.

=cut

=attr rootCAsSecrets

RootCAsSecrets defines a list of CA secret used to validate self-signed certificate.

Deprecated: RootCAsSecrets is deprecated, please use the RootCAs option instead.

=cut

=attr serverName

ServerName defines the server name used to contact the server.

=cut

=attr spiffe

Spiffe defines the SPIFFE configuration.

=cut

1;
