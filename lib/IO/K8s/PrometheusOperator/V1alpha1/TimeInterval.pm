package IO::K8s::PrometheusOperator::V1alpha1::TimeInterval;
# ABSTRACT: TimeInterval describes intervals of time
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s daysOfMonth => ['+IO::K8s::PrometheusOperator::V1alpha1::DayOfMonthRange'];
k8s months      => [Str], { pattern => '^((?i)january|february|march|april|may|june|july|august|september|october|november|december|1[0-2]|[1-9])(?:((:((?i)january|february|march|april|may|june|july|august|september|october|november|december|1[0-2]|[1-9]))$)|$)' };
k8s times       => ['+IO::K8s::PrometheusOperator::V1alpha1::TimeRange'];
k8s weekdays    => [Str], { pattern => '^((?i)sun|mon|tues|wednes|thurs|fri|satur)day(?:((:(sun|mon|tues|wednes|thurs|fri|satur)day)$)|$)' };
k8s years       => [Str], { pattern => qr/^2\d{3}(?::2\d{3}|$)/ };

=attr daysOfMonth

daysOfMonth defines a list of DayOfMonthRange

=cut

=attr months

months defines a list of MonthRange

=cut

=attr times

times defines a list of TimeRange

=cut

=attr weekdays

weekdays defines a list of WeekdayRange

=cut

=attr years

years defines a list of YearRange

=cut

1;
