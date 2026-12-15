package IO::K8s::ExternalSecrets::V1alpha1::GithubAccessTokenSpec;
# ABSTRACT: GithubAccessTokenSpec defines the desired state to generate a GitHub access token.
our $VERSION = '1.114';
use IO::K8s::Resource;

k8s appID        => Str;
k8s appIDRef     => '+IO::K8s::ExternalSecrets::V1::SecretKeySelector';
k8s auth         => '+IO::K8s::ExternalSecrets::V1alpha1::GithubAuth', { required => 'schema' };
k8s installID    => Str;
k8s installIDRef => '+IO::K8s::ExternalSecrets::V1::SecretKeySelector';
k8s permissions  => HashRef[Str];
k8s repositories => [Str];
k8s url          => Str;

=attr appID

AppID is the GitHub App ID. Exactly one of AppID or AppIDRef must be set.

=cut

=attr appIDRef

AppIDRef references a secret key containing the GitHub App ID. Exactly one of AppID or AppIDRef must be set.

=cut

=attr auth

Auth configures how ESO authenticates with a Github instance.

=cut

=attr installID

InstallID is the GitHub App installation ID. Exactly one of InstallID or InstallIDRef must be set.

=cut

=attr installIDRef

InstallIDRef references a secret key containing the GitHub App installation ID. Exactly one of InstallID or
InstallIDRef must be set.

=cut

=attr permissions

Map of permissions the token will have. If omitted, defaults to all permissions the GitHub App has.

=cut

=attr repositories

List of repositories the token will have access to. If omitted, defaults to all repositories the GitHub App
is installed to.

=cut

=attr url

URL configures the GitHub instance URL. Defaults to https://github.com/.

=cut

1;
