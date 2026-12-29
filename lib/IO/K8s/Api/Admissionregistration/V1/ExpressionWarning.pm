package IO::K8s::Api::Admissionregistration::V1::ExpressionWarning;
# ABSTRACT: ExpressionWarning is a warning information that targets a specific expression.
our $VERSION = '1.115';
use IO::K8s::Resource;

k8s fieldRef => Str, 'required';

=attr fieldRef

fieldRef is the path to the field that refers to the expression. For example, the reference to the expression of the first item of validations is "spec.validations[0].expression"

=cut

k8s warning => Str, 'required';

=attr warning

warning contains the content of type checking information in a human-readable form. Each line of the warning contains the type that the expression is checked against, followed by the type check error from the compiler.

=cut

1;
