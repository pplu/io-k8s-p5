package IO::K8s::Api::Admissionregistration::V1::TypeChecking;
# ABSTRACT: TypeChecking contains results of type checking the expressions in the ValidatingAdmissionPolicy
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s expressionWarnings => ['Admissionregistration::V1::ExpressionWarning'];

=attr expressionWarnings

expressionWarnings contains the type checking warnings for each expression.

=cut

1;
