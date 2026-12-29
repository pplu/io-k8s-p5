package IO::K8s::PrometheusOperator::V1alpha1::SlackConfig;
# ABSTRACT: SlackConfig configures notifications via Slack.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s actions             => ['+IO::K8s::PrometheusOperator::V1alpha1::SlackAction'];
k8s apiURL              => 'Core::V1::SecretKeySelector';
k8s callbackId          => Str;
k8s channel             => Str;
k8s color               => Str;
k8s fallback            => Str;
k8s fields              => ['+IO::K8s::PrometheusOperator::V1alpha1::SlackField'];
k8s footer              => Str;
k8s httpConfig          => '+IO::K8s::PrometheusOperator::V1alpha1::HTTPConfig';
k8s iconEmoji           => Str;
k8s iconURL             => Str;
k8s imageURL            => Str;
k8s linkNames           => Bool;
k8s messageText         => Str;
k8s mrkdwnIn            => [Str];
k8s postUpdatesToThread => Bool;
k8s pretext             => Str;
k8s sendResolved        => Bool;
k8s shortFields         => Bool;
k8s text                => Str;
k8s thumbURL            => Str;
k8s timeout             => Str, { pattern => qr/^(0|(([0-9]+)y)?(([0-9]+)w)?(([0-9]+)d)?(([0-9]+)h)?(([0-9]+)m)?(([0-9]+)s)?(([0-9]+)ms)?)$/ };
k8s title               => Str;
k8s titleLink           => Str;
k8s updateMessage       => Bool;
k8s username            => Str;

=attr actions

actions defines a list of Slack actions that are sent with each notification.

=cut

=attr apiURL

apiURL defines the secret's key that contains the Slack webhook URL.
The secret needs to be in the same namespace as the AlertmanagerConfig
object and accessible by the Prometheus Operator.

=cut

=attr callbackId

callbackId defines an identifier for the message used in interactive components.

=cut

=attr channel

channel defines the channel or user to send notifications to.

=cut

=attr color

color defines the color of the left border of the Slack message attachment.
Can be a hex color code (e.g., "#ff0000") or a predefined color name.

=cut

=attr fallback

fallback defines a plain-text summary of the attachment for clients that don't support attachments.

=cut

=attr fields

fields defines a list of Slack fields that are sent with each notification.

=cut

=attr footer

footer defines small text displayed at the bottom of the message attachment.

=cut

=attr httpConfig

httpConfig defines the HTTP client configuration.

=cut

=attr iconEmoji

iconEmoji defines the emoji to use as the bot's avatar (e.g., ":ghost:").

=cut

=attr iconURL

iconURL defines the URL to an image to use as the bot's avatar.

=cut

=attr imageURL

imageURL defines the URL to an image file that will be displayed inside the message attachment.

=cut

=attr linkNames

linkNames enables automatic linking of channel names and usernames in the message.
When true, @channel and @username will be converted to clickable links.

=cut

=attr messageText

messageText defines text content of the Slack message.
If set, this is sent as the top-level 'text' field in the Slack payload.
It requires Alertmanager >= v0.31.0.

=cut

=attr mrkdwnIn

mrkdwnIn defines which fields should be parsed as Slack markdown.
Valid values include "pretext", "text", and "fields".

=cut

=attr postUpdatesToThread

postUpdatesToThread posts subsequent notifications of an alert group as
replies in the thread of the initial message instead of new channel messages.
Please note that Webhook URLs do not support threads.
It requires Alertmanager >= v0.35.0.

=cut

=attr pretext

pretext defines optional text that appears above the message attachment block.

=cut

=attr sendResolved

sendResolved defines whether or not to notify about resolved alerts.

=cut

=attr shortFields

shortFields determines whether fields are displayed in a compact format.
When true, fields are shown side by side when possible.

=cut

=attr text

text defines the main text content of the Slack message attachment.

=cut

=attr thumbURL

thumbURL defines the URL to an image file that will be displayed as a thumbnail
on the right side of the message attachment.

=cut

=attr timeout

timeout defines the maximum time to wait for a webhook request to complete,
before failing the request and allowing it to be retried.
It requires Alertmanager >= v0.30.0.

=cut

=attr title

title defines the title text displayed in the Slack message attachment.

=cut

=attr titleLink

titleLink defines the URL that the title will link to when clicked.

=cut

=attr updateMessage

updateMessage enables updating existing Slack messages instead of creating new ones
when alert state changes. Please note that Webhook URLs do not support updates.
It requires Alertmanager >= v0.32.0.

=cut

=attr username

username defines the slack bot user name.

=cut

1;
