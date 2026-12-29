package IO::K8s::PrometheusOperator::V1alpha1::WeChatConfig;
# ABSTRACT: WeChatConfig configures notifications via WeChat.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s agentID      => Str;
k8s apiSecret    => 'Core::V1::SecretKeySelector';
k8s apiURL       => Str, { pattern => qr/^https?:\/\/.+$/ };
k8s corpID       => Str;
k8s httpConfig   => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s message      => Str;
k8s messageType  => Str;
k8s sendResolved => Bool;
k8s toParty      => Str;
k8s toTag        => Str;
k8s toUser       => Str;

=attr agentID

agentID defines the application agent ID within WeChat Work.
This identifies which WeChat Work application will send the notifications.

=cut

=attr apiSecret

apiSecret defines the secret's key that contains the WeChat API key.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr apiURL

apiURL defines the WeChat API URL.
When not specified, defaults to the standard WeChat Work API endpoint.

=cut

=attr corpID

corpID defines the corp id for authentication.
This is the unique identifier for your WeChat Work organization.

=cut

=attr httpConfig

httpConfig defines the HTTP client configuration for WeChat API requests.

=cut

=attr message

message defines the API request data as defined by the WeChat API.
This contains the actual notification content to be sent.

=cut

=attr messageType

messageType defines the type of message to send.
Valid values include "text", "markdown", and other WeChat Work supported message types.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr toParty

toParty defines the target department(s) to receive the notification.
Can be a single department ID or multiple department IDs separated by '|'.

=cut

=attr toTag

toTag defines the target tag(s) to receive the notification.
Can be a single tag ID or multiple tag IDs separated by '|'.

=cut

=attr toUser

toUser defines the target user(s) to receive the notification.
Can be a single user ID or multiple user IDs separated by '|'.

=cut

1;
