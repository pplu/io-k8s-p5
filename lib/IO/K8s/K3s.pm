package IO::K8s::K3s;
# ABSTRACT: K3s CRD resource map provider for IO::K8s
our $VERSION = '1.114';
use Moo;
with 'IO::K8s::Role::ResourceMap';

sub upstream_version { 'v1.37.3+k3s1' }

# Upstream CRD manifests, consumed by maint/crd-drift-check.pl. Data only --
# no fetching happens here. k3s itself registers these CRDs at runtime, but
# the schema lives in two repositories it vendors: k3s-io/api carries
# k3s.cattle.io (Addon, ETCDSnapshotFile) and k3s-io/helm-controller carries
# helm.cattle.io (HelmChart, HelmChartConfig), both as generated manifests
# under pkg/crds/yaml/generated. The tags below are the versions the pinned
# k3s release vendors (go.mod of k3s v1.37.3+k3s1); `base` + each `files`
# entry is the raw manifest URL, so both repositories hang off one base.
sub crd_sources {
    my $api  = 'v0.2.1';    # github.com/k3s-io/api
    my $helm = 'v0.17.11';  # github.com/k3s-io/helm-controller
    return {
        status => 'ok',
        base   => 'https://raw.githubusercontent.com/k3s-io',
        files  => [
            "helm-controller/$helm/pkg/crds/yaml/generated/helm.cattle.io_helmcharts.yaml",
            "helm-controller/$helm/pkg/crds/yaml/generated/helm.cattle.io_helmchartconfigs.yaml",
            "api/$api/pkg/crds/yaml/generated/k3s.cattle.io_addons.yaml",
            "api/$api/pkg/crds/yaml/generated/k3s.cattle.io_etcdsnapshotfiles.yaml",
        ],
    };
}

sub resource_map {
    return {
        HelmChart        => 'K3s::V1::HelmChart',
        HelmChartConfig  => 'K3s::V1::HelmChartConfig',
        Addon            => 'K3s::V1::Addon',
        ETCDSnapshotFile => 'K3s::V1::ETCDSnapshotFile',
    };
}

1;

__END__

=head1 SYNOPSIS

    use IO::K8s;

    my $k8s = IO::K8s->new(with => ['IO::K8s::K3s']);

    my $hc = $k8s->new_object('HelmChart',
        metadata => { name => 'traefik', namespace => 'kube-system' },
        spec => { chart => 'traefik', version => '25.0.0' },
    );

    print $hc->to_yaml;

=head1 DESCRIPTION

Resource map provider for L<K3s|https://k3s.io/> Custom Resource Definitions.
Registers 4 CRD classes covering C<helm.cattle.io/v1> and C<k3s.cattle.io/v1>.

Not loaded by default — opt in via the C<with> constructor parameter of
L<IO::K8s> or by calling C<< $k8s->add('IO::K8s::K3s') >> at runtime.

=head2 Included CRDs (helm.cattle.io/v1)

HelmChart, HelmChartConfig — namespace-scoped.

=head2 Included CRDs (k3s.cattle.io/v1)

Addon — namespace-scoped.

ETCDSnapshotFile — cluster-scoped.

=seealso

L<IO::K8s>

L<K3s documentation|https://docs.k3s.io/>

L<K3s Helm integration|https://docs.k3s.io/helm>

L<K3s packaged components|https://docs.k3s.io/installation/packaged-components>

=cut
