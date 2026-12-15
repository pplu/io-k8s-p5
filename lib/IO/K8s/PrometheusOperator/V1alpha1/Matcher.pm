package IO::K8s::PrometheusOperator::V1alpha1::Matcher;
# ABSTRACT: Matcher defines how to match on alert's labels.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s matchType => Str, { enum => ['!=','=','=~','!~'] };
k8s name      => Str, { required => 'schema' };
k8s regex     => Bool;
k8s value     => Str;

=attr matchType

matchType defines the match operation available with AlertManager >= v0.22.0.
Takes precedence over Regex (deprecated) if non-empty.
Valid values: "=" (equality), "!=" (inequality), "=~" (regex match), "!~" (regex non-match).

=cut

=attr name

name defines the label to match.
This specifies which alert label should be evaluated.

=cut

=attr regex

regex defines whether to match on equality (false) or regular-expression (true).
Deprecated: for AlertManager >= v0.22.0, `matchType` should be used instead.

=cut

=attr value

value defines the label value to match.
This is the expected value for the specified label.

=cut

1;
