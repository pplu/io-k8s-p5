# IO::K8s

Perl objects representing the Kubernetes API (v1.37).

## Description

This module provides Perl objects and serialization/deserialization methods that represent the structures found in the Kubernetes API (v1.37).

Kubernetes API is strict about input types. When a value is expected to be an integer, sending it as a string will cause rejection. This module ensures correct value types in JSON that can be sent to Kubernetes.

It also inflates JSON returned by Kubernetes into typed Perl objects.

## Installation

From CPAN:

```bash
cpanm IO::K8s
```

From source:

```bash
cpanm --installdeps .
dzil build
dzil test
```

## Usage

```perl
use IO::K8s;

my $k8s = IO::K8s->new;

# Create objects with short names
my $pod = $k8s->new_object('Pod',
    metadata => { name => 'my-pod', namespace => 'default' },
    spec => { containers => [{ name => 'app', image => 'nginx' }] }
);

# Load YAML manifests and validate declared field types
my $resources = $k8s->load_yaml('deployment.yaml');

# Also reject fields the current model does not declare
my $strict_k8s = IO::K8s->new(strict => 1);
my $strict_resources = $strict_k8s->load_yaml('deployment.yaml');

# Save to YAML file
$pod->save('pod.yaml');

# Inflate JSON/struct into typed objects (auto-detect class from 'kind')
my $svc = $k8s->json_to_object('Service', '{"kind":"Service"}');
my $obj = $k8s->inflate({ kind => 'Pod', metadata => { name => 'test' } });

# Serialize back to JSON
my $json = $k8s->object_to_json($svc);
my $struct = $k8s->object_to_struct($pod);
```

Constructor keys no attribute declares are kept, not dropped: `TO_JSON` re-emits them so a manifest written against a newer upstream schema round-trips instead of losing fields (at every nesting level, across `new_object`, `inflate`, `json_to_object`, `struct_to_object`, `load` and `load_yaml`). Pass `strict => 1` to the constructor -- `IO::K8s->new(strict => 1)` -- to turn an unknown field into a fatal `Unknown field '<name>' for <class>` at construction instead.

An unknown `apiVersion`/`kind` still fails closed by default. To preserve such a document without a typed class, opt in with `IO::K8s->new(unknown_kinds => 'unstructured')`; `inflate` then returns [IO::K8s::Unstructured](https://metacpan.org/pod/IO::K8s::Unstructured), which retains its undeclared wire fields.

### Multi-version dispatch

`inflate()` resolves a `kind` to the right class by inspecting the
incoming `apiVersion`. For Kubernetes Kinds that ship at more than one
API version (e.g. `DeviceClass`, `ResourceClaim`,
`ResourceClaimTemplate`, `ResourceSlice` under `resource.k8s.io` across
`v1`, `v1beta1`, `v1beta2`), every shipped version is registered so a
manifest is inflated as the schema version that produced it:

```perl
my $v1beta1 = $k8s->inflate({
    apiVersion => 'resource.k8s.io/v1beta1',
    kind       => 'DeviceClass',
    metadata   => { name => 'gold' },
    spec       => { selectors => [] },
});
# $v1beta1 is IO::K8s::Api::Resource::V1beta1::DeviceClass,
# not IO::K8s::Api::Resource::V1::DeviceClass. Round-trip preserves
# the apiVersion.

my $ga = $k8s->inflate({
    apiVersion => 'resource.k8s.io/v1',
    kind       => 'DeviceClass',
    metadata   => { name => 'silver' },
    spec       => { selectors => [] },
});
# $ga is IO::K8s::Api::Resource::V1::DeviceClass (GA).
```

The wire `apiVersion` emitted by `TO_JSON` is derived from each
class's package name via `IO::K8s::Role::APIObject` and an explicit
group map covering the 17 groups whose CamelCase lc-form is not the
upstream group name (e.g. `storagemigration` →
`storagemigration.k8s.io`, `apiserverinternal` →
`internal.apiserver.k8s.io`). Serialised manifests therefore carry the
apiVersion a real cluster expects.

## Bundled CRD Providers

IO::K8s ships with CRD classes for popular Kubernetes ecosystem projects. None are loaded by default - opt in at construction:

```perl
my $k8s = IO::K8s->new(with => [
    'IO::K8s::Cilium',
    'IO::K8s::Traefik',
    'IO::K8s::CertManager',
    'IO::K8s::K3s',
    'IO::K8s::GatewayAPI',
    'IO::K8s::AgentSandbox',
    'IO::K8s::PrometheusOperator',
    'IO::K8s::VolumeSnapshot',
    'IO::K8s::ExternalSecrets',
]);
```

### Cilium (31 resource-map entries: 22 current Kind keys + 9 back-compat GVK keys)

`IO::K8s::Cilium` covers `cilium.io/v2` and `cilium.io/v2alpha1` (upstream v1.20.5). Its 22 current short-name keys come from the provider's current CRD Kinds; the other nine entries are domain-qualified back-compat tracks:

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::Cilium']);
my $cnp = $k8s->new_object('CiliumNetworkPolicy',
    metadata => { name => 'allow-dns', namespace => 'kube-system' },
    spec => { endpointSelector => {} },
);
```

### Traefik (10 CRDs)

`IO::K8s::Traefik` covers `traefik.io/v1alpha1` (upstream v3.7.12):

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::Traefik']);
my $ir = $k8s->new_object('IngressRoute',
    metadata => { name => 'my-route', namespace => 'default' },
    spec => { entryPoints => ['web'], routes => [{ match => 'Host(`example.com`)' }] },
);
```

### cert-manager (6 CRDs)

`IO::K8s::CertManager` covers `cert-manager.io/v1` and `acme.cert-manager.io/v1` (upstream v1.21.1):

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::CertManager']);
my $cert = $k8s->new_object('Certificate',
    metadata => { name => 'my-cert', namespace => 'default' },
    spec => { secretName => 'my-cert-tls', issuerRef => { name => 'letsencrypt' } },
);
```

### K3s (4 CRDs)

`IO::K8s::K3s` covers `helm.cattle.io/v1` and `k3s.cattle.io/v1` (upstream v1.37.3+k3s1):

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::K3s']);
my $hc = $k8s->new_object('HelmChart',
    metadata => { name => 'traefik', namespace => 'kube-system' },
    spec => { chart => 'traefik' },
);
```

### Gateway API (10 CRD Kinds / 14 served GVKs)

`IO::K8s::GatewayAPI` covers ten Gateway API Kinds across `gateway.networking.k8s.io/v1` and `gateway.networking.k8s.io/v1beta1` (14 served GVKs; upstream v1.7.0, GA/Standard channel only):

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::GatewayAPI']);
my $gw = $k8s->new_object('Gateway',
    metadata => { name => 'my-gateway', namespace => 'default' },
    spec => { gatewayClassName => 'istio', listeners => [{ name => 'http', port => 80 }] },
);
```

### AgentSandbox (8 resource-map entries: 4 CRD Kinds in v1alpha1 + v1beta1)

`IO::K8s::AgentSandbox` covers `agents.x-k8s.io/{v1alpha1,v1beta1}` and `extensions.agents.x-k8s.io/{v1alpha1,v1beta1}` (upstream v1.0.14; v1beta1 is the current upstream-served version — v1alpha1 was removed upstream at v1.0.0 and is kept here as a back-compat superset for clusters still on agent-sandbox v0.5.x):

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::AgentSandbox']);
my $sandbox = $k8s->new_object('Sandbox',
    metadata => { name => 'my-sandbox', namespace => 'default' },
    spec => {
        shutdownPolicy => 'Retain',
        podTemplate    => { spec => { containers => [ { name => 'agent', image => 'agent:latest' } ] } },
    },
);
```

### Prometheus Operator (10 CRDs)

`IO::K8s::PrometheusOperator` covers `monitoring.coreos.com/v1` (Prometheus, Alertmanager, ServiceMonitor, PodMonitor, PrometheusRule, Probe, ThanosRuler) and `monitoring.coreos.com/v1alpha1` (ScrapeConfig, AlertmanagerConfig, PrometheusAgent) (upstream v0.96.0):

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::PrometheusOperator']);
my $sm = $k8s->new_object('ServiceMonitor',
    metadata => { name => 'my-app', namespace => 'monitoring' },
    spec => { selector => { matchLabels => { app => 'my-app' } }, endpoints => [{ port => 'web' }] },
);
```

### VolumeSnapshot (6 CRD Kinds / 12 served GVKs)

`IO::K8s::VolumeSnapshot` covers `snapshot.storage.k8s.io/v1` and all three served `groupsnapshot.storage.k8s.io` tracks (`v1`, `v1beta1`, `v1beta2`) from external-snapshotter v8.7.1. `VolumeSnapshot` and `VolumeGroupSnapshot` are namespaced; their Class and Content Kinds are cluster-scoped.

Bare group-snapshot names select the pinned upstream's **storage version `v1beta2`**, not `v1`. An explicit `apiVersion` selects any served track. The beta1 content status uses `volumeSnapshotHandlePairList`; v1 and v1beta2 use the typed `volumeSnapshotInfoList` instead.

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::VolumeSnapshot']);
my $snap = $k8s->new_object('VolumeSnapshot',
    metadata => { name => 'my-snap', namespace => 'default' },
    spec => { volumeSnapshotClassName => 'csi-snapclass', source => { persistentVolumeClaimName => 'my-pvc' } },
);

my $group = $k8s->new_object('VolumeGroupSnapshot',
    metadata => { name => 'database-snapshots', namespace => 'default' },
    spec => {
        volumeGroupSnapshotClassName => 'csi-group-snapclass',
        source => { selector => { matchLabels => { app => 'database' } } },
    },
);
# $group->api_version is 'groupsnapshot.storage.k8s.io/v1beta2'.
```

### External Secrets (25 resource-map entries)

`IO::K8s::ExternalSecrets` covers `external-secrets.io/v1` (ExternalSecret, SecretStore, ClusterSecretStore, ClusterExternalSecret), `external-secrets.io/v1alpha1` (PushSecret, ClusterPushSecret), and 19 Kinds in `generators.external-secrets.io/v1alpha1` (including ClusterGenerator) (upstream v2.15.0). `ClusterSecretStore`, `ClusterExternalSecret`, `ClusterPushSecret` and `ClusterGenerator` are cluster-scoped:

```perl
my $k8s = IO::K8s->new(with => ['IO::K8s::ExternalSecrets']);
my $es = $k8s->new_object('ExternalSecret',
    metadata => { name => 'my-secret', namespace => 'default' },
    spec => {
        secretStoreRef => { name => 'vault-backend', kind => 'SecretStore' },
        data => [{ secretKey => 'password', remoteRef => { key => 'prod/db', property => 'password' } }],
    },
);
```

## Convenience Roles

All API objects automatically get label, annotation, condition, and owner reference methods:

```perl
# Labels & annotations (all API objects)
$pod->add_label(app => 'web');
$pod->add_labels(app => 'web', tier => 'frontend');
$pod->has_label('app');            # true
$pod->match_labels(app => 'web');  # true
$pod->add_annotation('prometheus.io/scrape' => 'true');

# Status conditions (objects with status)
$deploy->is_ready;
$deploy->is_condition_true('Available');
$deploy->condition_message('Progressing');

# Owner references
$pod->set_owner($deployment);
$pod->is_owned_by($deployment);
```

All API objects expose deep-path spec manipulation via `SpecBuilder` when they declare a `spec` field:

```perl
$ir->spec_set('tls.secretName', 'my-cert');
$ir->spec_get('routes.0.match');
$ir->spec_push('routes', { match => 'Host(`api.example.com`)' });
$ir->spec_merge(entryPoints => ['web', 'websecure']);
$ir->spec_delete('tls');
```

Paths walk typed specs too: `-1` addresses the last (or a new) array element, and a hashref written into a typed slot is inflated. An API object without a `spec` field has the same methods, but they croak naming that class.

Domain-specific builder roles provide fluent APIs for common tasks:

```perl
# Network policies (core K8s + Cilium)
$netpol->select_pods(app => 'web')
       ->allow_ingress_from_pods({ app => 'nginx' }, ports => [{ port => 8080 }])
       ->allow_egress_to_dns
       ->deny_all_egress;

# HTTP routing (HTTPRoute and IngressRoute)
$route->add_hostname('example.com')
      ->add_backend('api-v1', port => 8080, weight => 90)
      ->add_path_match('/api', type => 'Prefix');

# cert-manager
$cert->for_domains('example.com', '*.example.com')
     ->with_issuer('letsencrypt-prod', kind => 'ClusterIssuer')
     ->store_in_secret('example-tls');

# K3s Helm charts
$chart->from_repo('https://traefik.github.io/charts', 'traefik')
      ->set_version('25.0.0')
      ->set_values(replicas => 3);

# Traefik middleware
$mw->rate_limit(average => 100, burst => 200)
   ->strip_prefix('/api')
   ->redirect_https;
```

Core `Ingress` uses `add_backend` for `spec.defaultBackend`; each `add_path_match` instead requires its own `service` and `port` (number or name). Supported Ingress path types are `Prefix` (default), `Exact` and `ImplementationSpecific`:

```perl
my $ingress = $k8s->new_object('Ingress',
    metadata => { name => 'my-ingress', namespace => 'default' },
);
$ingress->add_hostname('example.com')
        ->add_path_match('/api', service => 'api-v1', port => 8080);
```

### IP Type Validation

`IO::K8s::Types::Net` provides Net::IP-backed type constraints:

```perl
use IO::K8s::Types::Net qw( IPv4 IPv6 IPAddress CIDR NetIP );
use IO::K8s::Types::Net qw( parse_ip cidr_contains is_rfc1918 );

cidr_contains('10.0.0.0/8', '10.1.2.3');  # true
is_rfc1918('192.168.1.1');                 # true
```

## External Resource Maps

Merge resource maps from external packages (e.g. `IO::K8s::Cilium` or your own CRD packages):

```perl
# At construction time
my $k8s = IO::K8s->new(with => ['IO::K8s::Cilium']);

# Or at runtime
$k8s->add('IO::K8s::Cilium');

# Disambiguate colliding kind names with domain-qualified strings
$k8s->new_object('cilium.io/v2/CiliumNetworkPolicy', { ... });

# Or with api_version parameter
$k8s->new_object('CiliumNetworkPolicy', { ... }, 'cilium.io/v2');

# inflate() auto-uses apiVersion from JSON data
$k8s->inflate('{"kind":"CiliumNetworkPolicy","apiVersion":"cilium.io/v2",...}');
```

### pk8s DSL

In `.pk8s` manifest files, Cilium kinds work directly:

```perl
CiliumNetworkPolicy {
    name => 'allow-dns',
    namespace => 'kube-system',
    spec => { endpointSelector => {} },
};

CiliumNode {
    name => 'worker-1',
    spec => { addresses => [{ type => 'InternalIP', ip => '10.0.0.1' }] },
};
```

Note: `.pk8s` manifests are Perl code, not data — they are executed
in-process via `eval` when loaded, so only load them from sources you
trust. For data-only manifests (YAML/JSON), use `load_yaml`, which parses
without executing code.

## Custom Resource Definitions (CRDs)

```perl
# From the cluster's own CRD manifest -- one class per served version,
# nested objects typed, constraints enforced:
my $k8s = IO::K8s->new;
$k8s->add_crd('knobs.opts.example.com.yaml');   # path, YAML/JSON text, hashref or CRD object
my $knob = $k8s->new_object('Knob', metadata => { name => 'k' }, spec => { mode => 'fast' });
```

The same classes can be rendered as checked-in source with
`IO::K8s::CRD::Emitter`, which is what `maint/crd-drift-check.pl --suggest`
prints for the bundled providers' gaps.

Write your own CRD classes using `IO::K8s::APIObject`:

```perl
package My::StaticWebSite;
use IO::K8s::APIObject
    api_version     => 'homelab.example.com/v1',
    resource_plural => 'staticwebsites';
with 'IO::K8s::Role::Namespaced';

k8s spec   => Opaque;
k8s status => Opaque;
1;
```

Or generate them dynamically from an OpenAPI schema using `IO::K8s::AutoGen`.

See the full POD documentation for details on the class architecture and CRD support.

## Removed classes

Several class names that existed in the pre-1.000 series are no longer
shipped. The list lives in `IO::K8s::Deprecated`'s POD (install it from
CPAN — it provides a redirect message pointing at the modern
replacement). Highlights:

- The 74 `*List` classes (`PodList`, `ServiceList`, `DeploymentList`,
  ...) have not been real classes since the 1.00 Moose-to-Moo rewrite.
  Use `IO::K8s::List` to inflate any List-shaped payload.
- Four namespaces held nothing but a `*List` stub and were removed
  entirely in 1.105: `IO::K8s::ApiExtensionsApiServer`,
  `IO::K8s::Api::Auditregistration`, `IO::K8s::Api::Extensions`,
  `IO::K8s::Api::Settings`.
- The classes only 0.01 to 0.03 (2018) shipped: the alpha and beta API
  versions Kubernetes has retired since (`extensions/v1beta1`,
  `apps/v1beta1` and `v1beta2`, `apiextensions.k8s.io/v1beta1`, ...),
  PodSecurityPolicy, PodPreset and the Initializers. For each one
  `IO::K8s::Deprecated` names the successor or says why there is none.

The full old-name list and the redirect target for each is in
`IO::K8s::Deprecated`.

## Migration notes

If you are upgrading from an older release:

- **1.000 → 1.105 (2026-08-08):** Kubernetes core moved from v1.31 to
  v1.36, the bundled CRD providers moved to their current upstream
  versions (Cilium v1.20.0, K3s v1.36.3+k3s1, Traefik v3.7.10,
  cert-manager v1.21.1, Gateway API v1.6.1, Agent Sandbox v0.5.4).
  The 76 `*List` classes were removed (two of them, the discovery Kinds
  `APIGroupList` and `APIResourceList`, are real classes again since
  1.106); the four stub-only namespaces above were dropped.
- **1.105 → 1.108:** `inflate()` now honours `apiVersion` for every
  shipped multi-version Kind. `api_version()` now produces
  the correct wire `apiVersion` for `storagemigration.k8s.io` and
  `internal.apiserver.k8s.io`, so manifests serialised for these two
  groups are accepted by the API server.
  The releases up to 1.108 also carried a substantial body of
  behaviour changes worth knowing about before upgrading:
  - **Upstream sync to v1.37** — 11 new Kinds, a new
    `IO::K8s::Api::Lifecycle` namespace, and ten fields upstream made
    required are now required at construction.
  - **Seven embedded template classes** (`PodTemplateSpec`,
    `JobTemplateSpec`, `PersistentVolumeClaimTemplate`,
    `ResourceClaimTemplateSpec` × 4 versions) no longer compose
    `IO::K8s::APIObject`, so `kind()`, `api_version()`,
    `add_label()` and the rest of the role are gone from their
    instances. Use the role on a wrapping object instead.
  - **`set_owner()` became strict**: owners without a `uid` are
    refused; `controller` is now an explicit parameter (default 1);
    a second distinct controller reference is rejected; adding the same
    owner UID again is an idempotent no-op.
  - **Booleans stop inventing `false` from `undef`**: an explicit
    `undef` now omits the field, matching the inflation path.
  - **`FROM_HASH` now inflates nested objects recursively**, making
    class-level `to_json` / `from_json` symmetric. Unknown fields remain
    preserved by default; recursive inflation does not imply strict mode.
  - **`kind()` and `api_version()` croak on an argument** —
    they are derived read-only identity accessors and silently
    swallowing an argument was the source of hidden bugs.
  - **`resource_plural()` croaks on an argument** too, in the
    three spots it lives (role accessor, `APIObject` import param,
    AutoGen GVK constant).
  See `Changes` for the full history.

Code that still references one of the 74 removed `*List` class names
will fail to install; install `IO::K8s::Deprecated` from CPAN for a
clear redirect message.

## Features

- Support for Kubernetes v1.37 API objects
- Type-safe object creation and serialization
- Lightweight Moo-based implementation
- Handles all Kubernetes resource types (Pods, Services, Deployments, etc.)
- Custom Resource Definition (CRD) support with `IO::K8s::APIObject` import parameters
- External resource map support with collision handling (`add()`, `with` constructor param)
- Domain-qualified resource names for disambiguation (`api_version/Kind`)
- Dynamic class generation from OpenAPI schemas via `IO::K8s::AutoGen`
- Convenience methods: labels, annotations, conditions, owner references on all API objects
- Deep-path spec manipulation for API objects with a `spec` field via `SpecBuilder`
- Domain-specific builder roles for network policies, routing, certificates, Helm, and more
- Net::IP-backed IP/CIDR type constraints (`IO::K8s::Types::Net`)
- Proper handling of namespaced resources
- Canonical JSON output for consistent API requests

## Links

- CPAN: https://metacpan.org/pod/IO::K8s
- GitHub: https://github.com/pplu/io-k8s-p5
- Issues: https://github.com/pplu/io-k8s-p5/issues
- Kubernetes API Reference: https://kubernetes.io/docs/reference/generated/kubernetes-api/v1.37/

## Authors

- Torsten Raudssus <getty@cpan.org>
- Jose Luis Martinez Torres <jlmartin@cpan.org> (original author, inactive)

## License

Copyright (c) 2018-2026 by Jose Luis Martinez Torres

This code is distributed under the Apache 2 License. The full text of the license can be found in the LICENSE file included with this module.

## Support

- Issues: https://github.com/pplu/io-k8s-p5/issues

## See Also

- [Kubernetes::REST](https://metacpan.org/pod/Kubernetes::REST) - Kubernetes REST API client
- [IO::K8s::Resource](https://metacpan.org/pod/IO::K8s::Resource) - Moo/`k8s` setup for embedded Kubernetes objects
- [IO::K8s::APIObject](https://metacpan.org/pod/IO::K8s::APIObject) - Top-level API-object setup and identity role
- [IO::K8s::List](https://metacpan.org/pod/IO::K8s::List) - List-typed inflation (`PodList`, `ServiceList`, ...)
- [IO::K8s::AutoGen](https://metacpan.org/pod/IO::K8s::AutoGen) - Generate classes at runtime from an OpenAPI schema
- [IO::K8s::Deprecated](https://metacpan.org/pod/IO::K8s::Deprecated) - Redirects for class names IO::K8s no longer ships
- [IO::K8s::Types::Net](https://metacpan.org/pod/IO::K8s::Types::Net) - Net::IP-backed type constraints
