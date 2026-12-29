package IO::K8s::PrometheusOperator::V1alpha1::EmailConfig;
# ABSTRACT: EmailConfig configures notifications via Email.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s authIdentity     => Str;
k8s authPassword     => 'Core::V1::SecretKeySelector';
k8s authSecret       => 'Core::V1::SecretKeySelector';
k8s authUsername     => Str;
k8s forceImplicitTLS => Bool;
k8s from             => Str;
k8s headers          => ['+IO::K8s::PrometheusOperator::V1alpha1::KeyValue'];
k8s hello            => Str;
k8s html             => Str;
k8s requireTLS       => Bool;
k8s sendResolved     => Bool;
k8s smarthost        => Str;
k8s text             => Str;
k8s threading        => '+IO::K8s::PrometheusOperator::V1alpha1::EmailThreadingConfig';
k8s tlsConfig        => '+IO::K8s::PrometheusOperator::V1alpha1::SafeTLSConfig';
k8s to               => Str;

=attr authIdentity

authIdentity defines the identity to use for SMTP authentication.
This is typically used with PLAIN authentication mechanism.

=cut

=attr authPassword

authPassword defines the secret's key that contains the password to use for authentication.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr authSecret

authSecret defines the secret's key that contains the CRAM-MD5 secret.
This is used for CRAM-MD5 authentication mechanism.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr authUsername

authUsername defines the username to use for SMTP authentication.
This is used for SMTP AUTH when the server requires authentication.

=cut

=attr forceImplicitTLS

forceImplicitTLS defines whether to force use of implicit TLS (direct TLS connection) for better security.
true: force use of implicit TLS (direct TLS connection on any port)
false: force disable implicit TLS (use explicit TLS/STARTTLS if required)
nil (default): auto-detect based on port (465=implicit, other=explicit) for backward compatibility
It requires Alertmanager >= v0.31.0.

=cut

=attr from

from defines the sender address for email notifications.
This appears as the "From" field in the email header.

=cut

=attr headers

headers defines additional email header key/value pairs.
These override any headers previously set by the notification implementation.

=cut

=attr hello

hello defines the hostname to identify to the SMTP server.
This is used in the SMTP HELO/EHLO command during the connection handshake.

=cut

=attr html

html defines the HTML body of the email notification.
This allows for rich formatting in the email content.

=cut

=attr requireTLS

requireTLS defines the SMTP TLS requirement.
Note that Go does not support unencrypted connections to remote SMTP endpoints.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr smarthost

smarthost defines the SMTP host and port through which emails are sent.
Format should be "hostname:port", e.g. "smtp.example.com:587".

=cut

=attr text

text defines the plain text body of the email notification.
This provides a fallback for email clients that don't support HTML.

=cut

=attr threading

threading defines the threading configuration for email receiver.
It requires Alertmanager >= v0.30.0.

=cut

=attr tlsConfig

tlsConfig defines the TLS configuration for SMTP connections.
This includes settings for certificates, CA validation, and TLS protocol options.

=cut

=attr to

to defines the email address to send notifications to.
This is the recipient address for alert notifications.

=cut

1;
