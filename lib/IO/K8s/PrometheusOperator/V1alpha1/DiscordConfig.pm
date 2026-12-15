package IO::K8s::PrometheusOperator::V1alpha1::DiscordConfig;
# ABSTRACT: DiscordConfig configures notifications via Discord.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s apiURL       => 'Core::V1::SecretKeySelector', { required => 'schema' };
k8s avatarURL    => Str, { pattern => qr/^https?:\/\/.+$/ };
k8s content      => Str;
k8s httpConfig   => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s message      => Str;
k8s sendResolved => Bool;
k8s title        => Str;
k8s username     => Str;

=attr apiURL

apiURL defines the secret's key that contains the Discord webhook URL.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr avatarURL

avatarURL defines the avatar url of the message sender.

=cut

=attr content

content defines the template of the content's body.

=cut

=attr httpConfig

httpConfig defines the HTTP client configuration.

=cut

=attr message

message defines the template of the message's body.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr title

title defines the template of the message's title.

=cut

=attr username

username defines the username of the message sender.

=cut

1;
