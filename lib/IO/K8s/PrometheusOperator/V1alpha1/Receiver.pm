package IO::K8s::PrometheusOperator::V1alpha1::Receiver;
# ABSTRACT: Receiver defines one or more notification integrations.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s discordConfigs    => ['+IO::K8s::PrometheusOperator::V1alpha1::DiscordConfig'];
k8s emailConfigs      => ['+IO::K8s::PrometheusOperator::V1alpha1::EmailConfig'];
k8s msteamsConfigs    => ['+IO::K8s::PrometheusOperator::V1alpha1::MSTeamsConfig'];
k8s msteamsv2Configs  => ['+IO::K8s::PrometheusOperator::V1alpha1::MSTeamsV2Config'];
k8s name              => Str, { required => 'schema' };
k8s opsgenieConfigs   => ['+IO::K8s::PrometheusOperator::V1alpha1::OpsGenieConfig'];
k8s pagerdutyConfigs  => ['+IO::K8s::PrometheusOperator::V1alpha1::PagerDutyConfig'];
k8s pushoverConfigs   => ['+IO::K8s::PrometheusOperator::V1alpha1::PushoverConfig'];
k8s rocketchatConfigs => ['+IO::K8s::PrometheusOperator::V1alpha1::RocketChatConfig'];
k8s slackConfigs      => ['+IO::K8s::PrometheusOperator::V1alpha1::SlackConfig'];
k8s snsConfigs        => ['+IO::K8s::PrometheusOperator::V1alpha1::SNSConfig'];
k8s telegramConfigs   => ['+IO::K8s::PrometheusOperator::V1alpha1::TelegramConfig'];
k8s victoropsConfigs  => ['+IO::K8s::PrometheusOperator::V1alpha1::VictorOpsConfig'];
k8s webexConfigs      => ['+IO::K8s::PrometheusOperator::V1alpha1::WebexConfig'];
k8s webhookConfigs    => ['+IO::K8s::PrometheusOperator::V1alpha1::WebhookConfig'];
k8s wechatConfigs     => ['+IO::K8s::PrometheusOperator::V1alpha1::WeChatConfig'];

=attr discordConfigs

discordConfigs defines the list of Slack configurations.

=cut

=attr emailConfigs

emailConfigs defines the list of Email configurations.

=cut

=attr msteamsConfigs

msteamsConfigs defines the list of MSTeams configurations.
It requires Alertmanager >= 0.26.0.
Deprecated: Microsoft is deprecating the creation and usage
of Microsoft 365 connectors via Microsoft Teams.
Consider migrating to Flow-based MSTeamsV2.
https://devblogs.microsoft.com/microsoft365dev/retirement-of-office-365-connectors-within-microsoft-teams/

=cut

=attr msteamsv2Configs

msteamsv2Configs defines the list of MSTeamsV2 configurations.
It requires Alertmanager >= 0.28.0.

=cut

=attr name

name defines the name of the receiver. Must be unique across all items from the list.

=cut

=attr opsgenieConfigs

opsgenieConfigs defines the list of OpsGenie configurations.

=cut

=attr pagerdutyConfigs

pagerdutyConfigs defines the List of PagerDuty configurations.

=cut

=attr pushoverConfigs

pushoverConfigs defines the list of Pushover configurations.

=cut

=attr rocketchatConfigs

rocketchatConfigs defines the list of RocketChat configurations.
It requires Alertmanager >= 0.28.0.

=cut

=attr slackConfigs

slackConfigs defines the list of Slack configurations.

=cut

=attr snsConfigs

snsConfigs defines the list of SNS configurations

=cut

=attr telegramConfigs

telegramConfigs defines the list of Telegram configurations.

=cut

=attr victoropsConfigs

victoropsConfigs defines the list of VictorOps configurations.

=cut

=attr webexConfigs

webexConfigs defines the list of Webex configurations.

=cut

=attr webhookConfigs

webhookConfigs defines the List of webhook configurations.

=cut

=attr wechatConfigs

wechatConfigs defines the list of WeChat configurations.

=cut

1;
