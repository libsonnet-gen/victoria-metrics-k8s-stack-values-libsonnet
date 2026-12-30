{
  alertmanager: {
    // (object) VMAlertmanager configuration
    config: {
      // Transforms each element using the function f.
      mapReceivers(f): { alertmanager+: { config+: { receivers: std.map(f, super.receivers) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapReceiversByName(name, transformFunc): { alertmanager+: { config+: { receivers: [if c.name == name then transformFunc(c) else c for c in super.receivers] } } },
      // Helpers to construct a single item of `receivers`.
      receivers: {
        // Default: `"blackhole"`
        withName(name): { name: name },
      },
      route: {
        // Default: `"blackhole"`
        withReceiver(receiver): { alertmanager+: { config+: { route+: { receiver: receiver } } } },
      },
      withReceivers(receivers): { alertmanager+: { config+: { receivers: if std.isArray(v=receivers) then receivers else [receivers] } } },
      // **Note:** This function appends passed data to existing values
      withReceiversMixin(receivers): { alertmanager+: { config+: { receivers+: if std.isArray(v=receivers) then receivers else [receivers] } } },
      withRoute(route): { alertmanager+: { config+: { route: route } } },
      // **Note:** This function merges passed data with existing values
      withRouteMixin(route): { alertmanager+: { config+: { route+: route } } },
    },
    // (object) VMAlertmanager ingress configuration
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { alertmanager+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { alertmanager+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { alertmanager+: { ingress+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { alertmanager+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { alertmanager+: { ingress+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { alertmanager+: { ingress+: { enabled: enabled } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      withExtraPaths(extraPaths): { alertmanager+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { alertmanager+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      withHosts(hosts): { alertmanager+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { alertmanager+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withLabels(labels): { alertmanager+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { alertmanager+: { ingress+: { labels+: labels } } },
      // Default: `"{{ .Values.alertmanager.spec.routePrefix | default \"/\" }}"`
      withPath(path): { alertmanager+: { ingress+: { path: path } } },
      // Default: `"Prefix"`
      withPathType(pathType): { alertmanager+: { ingress+: { pathType: pathType } } },
      withTls(tls): { alertmanager+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { alertmanager+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    // Better alert templates for [slack source](https://gist.github.com/milesbxf/e2744fc90e9c41b47aa47925f8ff6512)
    monzoTemplate: {
      // Default: `true`
      withEnabled(enabled): { alertmanager+: { monzoTemplate+: { enabled: enabled } } },
    },
    // (object) VMAlertmanager route configuration
    route: {
      // Transforms each element using the function f.
      mapExtraRules(f): { alertmanager+: { route+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { alertmanager+: { route+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { alertmanager+: { route+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { alertmanager+: { route+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { alertmanager+: { route+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      //
      // Matches for a default rule in HTTPRoute
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"{{ .Values.alertmanager.spec.routePrefix | default \"/\" }}"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      // HTTPRoute annotations
      withAnnotations(annotations): { alertmanager+: { route+: { annotations: annotations } } },
      // HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { alertmanager+: { route+: { annotations+: annotations } } },
      // Enable deployment of HTTPRoute for alertmanager component
      //
      // Default: `false`
      withEnabled(enabled): { alertmanager+: { route+: { enabled: enabled } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      withExtraRules(extraRules): { alertmanager+: { route+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { alertmanager+: { route+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Filters for a default rule in HTTPRoute
      withFilters(filters): { alertmanager+: { route+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // Filters for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { alertmanager+: { route+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Array of hostnames
      withHostnames(hostnames): { alertmanager+: { route+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Array of hostnames
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { alertmanager+: { route+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // HTTPRoute extra labels
      withLabels(labels): { alertmanager+: { route+: { labels: labels } } },
      // HTTPRoute extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { alertmanager+: { route+: { labels+: labels } } },
      // Matches for a default rule in HTTPRoute
      withMatches(matches): { alertmanager+: { route+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // Matches for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { alertmanager+: { route+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // HTTPGateway objects refs
      withParentRefs(parentRefs): { alertmanager+: { route+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPGateway objects refs
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { alertmanager+: { route+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Route port
      //
      // Default: `"{{ .Values.alertmanager.spec.port }}"`
      withPort(port): { alertmanager+: { route+: { port: port } } },
    },
    // (object) Full spec for VMAlertmanager CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmalertmanagerspec)
    spec: {
      image: {
        // Alertmanager image tag. Defaults to `global.versions.alertmanager` when empty.
        //
        // Default: `""`
        withTag(tag): { alertmanager+: { spec+: { image+: { tag: tag } } } },
      },
      // (string) If this one defined, it will be used for alertmanager configuration and config parameter will be ignored
      //
      // Default: `""`
      withConfigSecret(configSecret): { alertmanager+: { spec+: { configSecret: configSecret } } },
      // Default: `""`
      withExternalURL(externalURL): { alertmanager+: { spec+: { externalURL: externalURL } } },
      withImage(image): { alertmanager+: { spec+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { alertmanager+: { spec+: { image+: image } } },
      // Default: `"9093"`
      withPort(port): { alertmanager+: { spec+: { port: port } } },
      // Default: `1`
      withReplicaCount(replicaCount): { alertmanager+: { spec+: { replicaCount: replicaCount } } },
      // Default: `"/"`
      withRoutePrefix(routePrefix): { alertmanager+: { spec+: { routePrefix: routePrefix } } },
      // Default: `true`
      withSelectAllByDefault(selectAllByDefault): { alertmanager+: { spec+: { selectAllByDefault: selectAllByDefault } } },
    },
    // VMAlertmanager annotations
    withAnnotations(annotations): { alertmanager+: { annotations: annotations } },
    // VMAlertmanager annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { alertmanager+: { annotations+: annotations } },
    // (object) VMAlertmanager configuration
    withConfig(config): { alertmanager+: { config: config } },
    // (object) VMAlertmanager configuration
    //
    // **Note:** This function merges passed data with existing values
    withConfigMixin(config): { alertmanager+: { config+: config } },
    // Create VMAlertmanager CR
    //
    // Default: `true`
    withEnabled(enabled): { alertmanager+: { enabled: enabled } },
    // (object) VMAlertmanager ingress configuration
    withIngress(ingress): { alertmanager+: { ingress: ingress } },
    // (object) VMAlertmanager ingress configuration
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { alertmanager+: { ingress+: ingress } },
    // VMAlertmanager labels
    withLabels(labels): { alertmanager+: { labels: labels } },
    // VMAlertmanager labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { alertmanager+: { labels+: labels } },
    // Better alert templates for [slack source](https://gist.github.com/milesbxf/e2744fc90e9c41b47aa47925f8ff6512)
    withMonzoTemplate(monzoTemplate): { alertmanager+: { monzoTemplate: monzoTemplate } },
    // Better alert templates for [slack source](https://gist.github.com/milesbxf/e2744fc90e9c41b47aa47925f8ff6512)
    //
    // **Note:** This function merges passed data with existing values
    withMonzoTemplateMixin(monzoTemplate): { alertmanager+: { monzoTemplate+: monzoTemplate } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { alertmanager+: { namespaceOverride: namespaceOverride } },
    // (object) VMAlertmanager route configuration
    withRoute(route): { alertmanager+: { route: route } },
    // (object) VMAlertmanager route configuration
    //
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { alertmanager+: { route+: route } },
    // (object) Full spec for VMAlertmanager CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmalertmanagerspec)
    withSpec(spec): { alertmanager+: { spec: spec } },
    // (object) Full spec for VMAlertmanager CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmalertmanagerspec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { alertmanager+: { spec+: spec } },
    // (object) Extra alert templates
    withTemplateFiles(templateFiles): { alertmanager+: { templateFiles: templateFiles } },
    // (object) Extra alert templates
    //
    // **Note:** This function merges passed data with existing values
    withTemplateFilesMixin(templateFiles): { alertmanager+: { templateFiles+: templateFiles } },
    // Default: `false`
    withUseManagedConfig(useManagedConfig): { alertmanager+: { useManagedConfig: useManagedConfig } },
  },
  coreDns: {
    service: {
      // CoreDNS service pod selector
      selector: {
        // Default: `"kube-dns"`
        withK8sApp(k8sApp): { coreDns+: { service+: { selector+: { 'k8s-app': k8sApp } } } },
      },
      // Create service for CoreDNS metrics
      //
      // Default: `true`
      withEnabled(enabled): { coreDns+: { service+: { enabled: enabled } } },
      // CoreDNS service labels
      withLabels(labels): { coreDns+: { service+: { labels: labels } } },
      // CoreDNS service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { coreDns+: { service+: { labels+: labels } } },
      // CoreDNS service port
      //
      // Default: `9153`
      withPort(port): { coreDns+: { service+: { port: port } } },
      // CoreDNS service pod selector
      withSelector(selector): { coreDns+: { service+: { selector: selector } } },
      // CoreDNS service pod selector
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { coreDns+: { service+: { selector+: selector } } },
      // CoreDNS service target port
      //
      // Default: `9153`
      withTargetPort(targetPort): { coreDns+: { service+: { targetPort: targetPort } } },
    },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    vmScrape: {
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/token"`
          withBearerTokenFile(bearerTokenFile): { bearerTokenFile: bearerTokenFile },
          // Default: `"http-metrics"`
          withPort(port): { port: port },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { coreDns+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        namespaceSelector: {
          // Transforms each element using the function f.
          mapMatchNames(f): { coreDns+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: std.map(f, super.matchNames) } } } } },
          withMatchNames(matchNames): { coreDns+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withMatchNamesMixin(matchNames): { coreDns+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames+: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
        },
        withEndpoints(endpoints): { coreDns+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { coreDns+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"app.kubernetes.io/component"`
        withJobLabel(jobLabel): { coreDns+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withNamespaceSelector(namespaceSelector): { coreDns+: { vmScrape+: { spec+: { namespaceSelector: namespaceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withNamespaceSelectorMixin(namespaceSelector): { coreDns+: { vmScrape+: { spec+: { namespaceSelector+: namespaceSelector } } } },
      },
      withSpec(spec): { coreDns+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { coreDns+: { vmScrape+: { spec+: spec } } },
    },
    // Enabled CoreDNS metrics scraping
    //
    // Default: `true`
    withEnabled(enabled): { coreDns+: { enabled: enabled } },
    withService(service): { coreDns+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { coreDns+: { service+: service } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    withVmScrape(vmScrape): { coreDns+: { vmScrape: vmScrape } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { coreDns+: { vmScrape+: vmScrape } },
  },
  defaultDashboards: {
    // Per-dashboard configuration. Keys match dashboard names from JSON content. `enabled: false` skips a dashboard. `variables.<name>` sets a variable `query` (adds the variable if missing) and `regex` ("" removes it). The cluster picker is the variable with a label_values(..., cluster) query.
    dashboards: {
      alertmanagerOverview: {
        // Default: `"{{ .Values.alertmanager.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'alertmanager-overview'+: { enabled: enabled } } } },
      },
      apiserver: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { apiserver+: { enabled: enabled } } } },
      },
      controllerManager: {
        // Default: `"{{ .Values.kubeControllerManager.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'controller-manager'+: { enabled: enabled } } } },
      },
      etcd: {
        variables: {
          k8sCluster: {
            // Default: `"label_values(etcd_server_has_leader, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { etcd+: { variables+: { k8s_cluster+: { query: query } } } } } },
          },
          withK8sCluster(k8sCluster): { defaultDashboards+: { dashboards+: { etcd+: { variables+: { k8s_cluster: k8sCluster } } } } },
          // **Note:** This function merges passed data with existing values
          withK8sClusterMixin(k8sCluster): { defaultDashboards+: { dashboards+: { etcd+: { variables+: { k8s_cluster+: k8sCluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { etcd+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { etcd+: { variables+: variables } } } },
      },
      grafanaOverview: {
        // Default: `"{{ .Values.grafana.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'grafana-overview'+: { enabled: enabled } } } },
      },
      k8sResourcesCluster: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-cluster'+: { enabled: enabled } } } },
      },
      k8sResourcesMulticluster: {
        // Default: `"{{ dig \"multicluster\" .Values.grafana.sidecar.dashboards.multicluster .Values.syncJob }}"`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-multicluster'+: { enabled: enabled } } } },
      },
      k8sResourcesNamespace: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-namespace'+: { enabled: enabled } } } },
      },
      k8sResourcesNode: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-node'+: { enabled: enabled } } } },
      },
      k8sResourcesNodesOverview: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-nodes-overview'+: { enabled: enabled } } } },
      },
      k8sResourcesPod: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-pod'+: { enabled: enabled } } } },
      },
      k8sResourcesWindowsCluster: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-cluster'+: { enabled: enabled } } } },
      },
      k8sResourcesWindowsNamespace: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-namespace'+: { enabled: enabled } } } },
      },
      k8sResourcesWindowsPod: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-pod'+: { enabled: enabled } } } },
      },
      k8sResourcesWorkload: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-workload'+: { enabled: enabled } } } },
      },
      k8sResourcesWorkloadsNamespace: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-resources-workloads-namespace'+: { enabled: enabled } } } },
      },
      k8sWindowsClusterRsrcUse: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-windows-cluster-rsrc-use'+: { enabled: enabled } } } },
      },
      k8sWindowsNodeRsrcUse: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'k8s-windows-node-rsrc-use'+: { enabled: enabled } } } },
      },
      kubelet: {
        // Default: `"{{ .Values.kubelet.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { kubelet+: { enabled: enabled } } } },
      },
      nodeClusterRsrcUse: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'node-cluster-rsrc-use'+: { enabled: enabled } } } },
      },
      nodeExporterFull: {
        variables: {
          cluster: {
            // Default: `"label_values(node_uname_info, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'node-exporter-full'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'node-exporter-full'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'node-exporter-full'+: { variables+: { cluster+: cluster } } } } },
        },
        // Default: `true`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'node-exporter-full'+: { enabled: enabled } } } },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'node-exporter-full'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'node-exporter-full'+: { variables+: variables } } } },
      },
      nodeRsrcUse: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'node-rsrc-use'+: { enabled: enabled } } } },
      },
      nodes: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { nodes+: { enabled: enabled } } } },
      },
      nodesAix: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'nodes-aix'+: { enabled: enabled } } } },
      },
      nodesDarwin: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'nodes-darwin'+: { enabled: enabled } } } },
      },
      persistentvolumesusage: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { persistentvolumesusage+: { enabled: enabled } } } },
      },
      prometheus: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { prometheus+: { enabled: enabled } } } },
      },
      prometheusRemoteWrite: {
        // Default: `false`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'prometheus-remote-write'+: { enabled: enabled } } } },
      },
      proxy: {
        // Default: `"{{ .Values.kubeProxy.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { proxy+: { enabled: enabled } } } },
      },
      scheduler: {
        // Default: `"{{ .Values.kubeScheduler.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { scheduler+: { enabled: enabled } } } },
      },
      victorialogsCluster: {
        variables: {
          k8sCluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victorialogs-cluster'+: { variables+: { k8s_cluster+: { query: query } } } } } },
          },
          withK8sCluster(k8sCluster): { defaultDashboards+: { dashboards+: { 'victorialogs-cluster'+: { variables+: { k8s_cluster: k8sCluster } } } } },
          // **Note:** This function merges passed data with existing values
          withK8sClusterMixin(k8sCluster): { defaultDashboards+: { dashboards+: { 'victorialogs-cluster'+: { variables+: { k8s_cluster+: k8sCluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victorialogs-cluster'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victorialogs-cluster'+: { variables+: variables } } } },
      },
      victorialogsSingleNode: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victorialogs-single-node'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victorialogs-single-node'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victorialogs-single-node'+: { variables+: { cluster+: cluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victorialogs-single-node'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victorialogs-single-node'+: { variables+: variables } } } },
      },
      victorialogsVlagent: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victorialogs-vlagent'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victorialogs-vlagent'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victorialogs-vlagent'+: { variables+: { cluster+: cluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victorialogs-vlagent'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victorialogs-vlagent'+: { variables+: variables } } } },
      },
      victoriametricsCluster: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victoriametrics-cluster'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-cluster'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-cluster'+: { variables+: { cluster+: cluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-cluster'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-cluster'+: { variables+: variables } } } },
      },
      victoriametricsOperator: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victoriametrics-operator'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-operator'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-operator'+: { variables+: { cluster+: cluster } } } } },
        },
        // Default: `true`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'victoriametrics-operator'+: { enabled: enabled } } } },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-operator'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-operator'+: { variables+: variables } } } },
      },
      victoriametricsSingleNode: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victoriametrics-single-node'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-single-node'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-single-node'+: { variables+: { cluster+: cluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-single-node'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-single-node'+: { variables+: variables } } } },
      },
      victoriametricsVmagent: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmagent'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmagent'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmagent'+: { variables+: { cluster+: cluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmagent'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmagent'+: { variables+: variables } } } },
      },
      victoriametricsVmalert: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmalert'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmalert'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmalert'+: { variables+: { cluster+: cluster } } } } },
        },
        // Default: `true`
        withEnabled(enabled): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmalert'+: { enabled: enabled } } } },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmalert'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmalert'+: { variables+: variables } } } },
      },
      victoriatracesCluster: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victoriatraces-cluster'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victoriatraces-cluster'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victoriatraces-cluster'+: { variables+: { cluster+: cluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victoriatraces-cluster'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victoriatraces-cluster'+: { variables+: variables } } } },
      },
      victoriatracesSingleNode: {
        variables: {
          cluster: {
            // Default: `"label_values(vm_app_version, cluster)"`
            withQuery(query): { defaultDashboards+: { dashboards+: { 'victoriatraces-single-node'+: { variables+: { cluster+: { query: query } } } } } },
          },
          withCluster(cluster): { defaultDashboards+: { dashboards+: { 'victoriatraces-single-node'+: { variables+: { cluster: cluster } } } } },
          // **Note:** This function merges passed data with existing values
          withClusterMixin(cluster): { defaultDashboards+: { dashboards+: { 'victoriatraces-single-node'+: { variables+: { cluster+: cluster } } } } },
        },
        withVariables(variables): { defaultDashboards+: { dashboards+: { 'victoriatraces-single-node'+: { variables: variables } } } },
        // **Note:** This function merges passed data with existing values
        withVariablesMixin(variables): { defaultDashboards+: { dashboards+: { 'victoriatraces-single-node'+: { variables+: variables } } } },
      },
      withAlertmanagerOverview(alertmanagerOverview): { defaultDashboards+: { dashboards+: { 'alertmanager-overview': alertmanagerOverview } } },
      // **Note:** This function merges passed data with existing values
      withAlertmanagerOverviewMixin(alertmanagerOverview): { defaultDashboards+: { dashboards+: { 'alertmanager-overview'+: alertmanagerOverview } } },
      withApiserver(apiserver): { defaultDashboards+: { dashboards+: { apiserver: apiserver } } },
      // **Note:** This function merges passed data with existing values
      withApiserverMixin(apiserver): { defaultDashboards+: { dashboards+: { apiserver+: apiserver } } },
      withControllerManager(controllerManager): { defaultDashboards+: { dashboards+: { 'controller-manager': controllerManager } } },
      // **Note:** This function merges passed data with existing values
      withControllerManagerMixin(controllerManager): { defaultDashboards+: { dashboards+: { 'controller-manager'+: controllerManager } } },
      withEtcd(etcd): { defaultDashboards+: { dashboards+: { etcd: etcd } } },
      // **Note:** This function merges passed data with existing values
      withEtcdMixin(etcd): { defaultDashboards+: { dashboards+: { etcd+: etcd } } },
      withGrafanaOverview(grafanaOverview): { defaultDashboards+: { dashboards+: { 'grafana-overview': grafanaOverview } } },
      // **Note:** This function merges passed data with existing values
      withGrafanaOverviewMixin(grafanaOverview): { defaultDashboards+: { dashboards+: { 'grafana-overview'+: grafanaOverview } } },
      withK8sResourcesCluster(k8sResourcesCluster): { defaultDashboards+: { dashboards+: { 'k8s-resources-cluster': k8sResourcesCluster } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesClusterMixin(k8sResourcesCluster): { defaultDashboards+: { dashboards+: { 'k8s-resources-cluster'+: k8sResourcesCluster } } },
      withK8sResourcesMulticluster(k8sResourcesMulticluster): { defaultDashboards+: { dashboards+: { 'k8s-resources-multicluster': k8sResourcesMulticluster } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesMulticlusterMixin(k8sResourcesMulticluster): { defaultDashboards+: { dashboards+: { 'k8s-resources-multicluster'+: k8sResourcesMulticluster } } },
      withK8sResourcesNamespace(k8sResourcesNamespace): { defaultDashboards+: { dashboards+: { 'k8s-resources-namespace': k8sResourcesNamespace } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesNamespaceMixin(k8sResourcesNamespace): { defaultDashboards+: { dashboards+: { 'k8s-resources-namespace'+: k8sResourcesNamespace } } },
      withK8sResourcesNode(k8sResourcesNode): { defaultDashboards+: { dashboards+: { 'k8s-resources-node': k8sResourcesNode } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesNodeMixin(k8sResourcesNode): { defaultDashboards+: { dashboards+: { 'k8s-resources-node'+: k8sResourcesNode } } },
      withK8sResourcesNodesOverview(k8sResourcesNodesOverview): { defaultDashboards+: { dashboards+: { 'k8s-resources-nodes-overview': k8sResourcesNodesOverview } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesNodesOverviewMixin(k8sResourcesNodesOverview): { defaultDashboards+: { dashboards+: { 'k8s-resources-nodes-overview'+: k8sResourcesNodesOverview } } },
      withK8sResourcesPod(k8sResourcesPod): { defaultDashboards+: { dashboards+: { 'k8s-resources-pod': k8sResourcesPod } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesPodMixin(k8sResourcesPod): { defaultDashboards+: { dashboards+: { 'k8s-resources-pod'+: k8sResourcesPod } } },
      withK8sResourcesWindowsCluster(k8sResourcesWindowsCluster): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-cluster': k8sResourcesWindowsCluster } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesWindowsClusterMixin(k8sResourcesWindowsCluster): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-cluster'+: k8sResourcesWindowsCluster } } },
      withK8sResourcesWindowsNamespace(k8sResourcesWindowsNamespace): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-namespace': k8sResourcesWindowsNamespace } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesWindowsNamespaceMixin(k8sResourcesWindowsNamespace): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-namespace'+: k8sResourcesWindowsNamespace } } },
      withK8sResourcesWindowsPod(k8sResourcesWindowsPod): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-pod': k8sResourcesWindowsPod } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesWindowsPodMixin(k8sResourcesWindowsPod): { defaultDashboards+: { dashboards+: { 'k8s-resources-windows-pod'+: k8sResourcesWindowsPod } } },
      withK8sResourcesWorkload(k8sResourcesWorkload): { defaultDashboards+: { dashboards+: { 'k8s-resources-workload': k8sResourcesWorkload } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesWorkloadMixin(k8sResourcesWorkload): { defaultDashboards+: { dashboards+: { 'k8s-resources-workload'+: k8sResourcesWorkload } } },
      withK8sResourcesWorkloadsNamespace(k8sResourcesWorkloadsNamespace): { defaultDashboards+: { dashboards+: { 'k8s-resources-workloads-namespace': k8sResourcesWorkloadsNamespace } } },
      // **Note:** This function merges passed data with existing values
      withK8sResourcesWorkloadsNamespaceMixin(k8sResourcesWorkloadsNamespace): { defaultDashboards+: { dashboards+: { 'k8s-resources-workloads-namespace'+: k8sResourcesWorkloadsNamespace } } },
      withK8sWindowsClusterRsrcUse(k8sWindowsClusterRsrcUse): { defaultDashboards+: { dashboards+: { 'k8s-windows-cluster-rsrc-use': k8sWindowsClusterRsrcUse } } },
      // **Note:** This function merges passed data with existing values
      withK8sWindowsClusterRsrcUseMixin(k8sWindowsClusterRsrcUse): { defaultDashboards+: { dashboards+: { 'k8s-windows-cluster-rsrc-use'+: k8sWindowsClusterRsrcUse } } },
      withK8sWindowsNodeRsrcUse(k8sWindowsNodeRsrcUse): { defaultDashboards+: { dashboards+: { 'k8s-windows-node-rsrc-use': k8sWindowsNodeRsrcUse } } },
      // **Note:** This function merges passed data with existing values
      withK8sWindowsNodeRsrcUseMixin(k8sWindowsNodeRsrcUse): { defaultDashboards+: { dashboards+: { 'k8s-windows-node-rsrc-use'+: k8sWindowsNodeRsrcUse } } },
      withKubelet(kubelet): { defaultDashboards+: { dashboards+: { kubelet: kubelet } } },
      // **Note:** This function merges passed data with existing values
      withKubeletMixin(kubelet): { defaultDashboards+: { dashboards+: { kubelet+: kubelet } } },
      withNodeClusterRsrcUse(nodeClusterRsrcUse): { defaultDashboards+: { dashboards+: { 'node-cluster-rsrc-use': nodeClusterRsrcUse } } },
      // **Note:** This function merges passed data with existing values
      withNodeClusterRsrcUseMixin(nodeClusterRsrcUse): { defaultDashboards+: { dashboards+: { 'node-cluster-rsrc-use'+: nodeClusterRsrcUse } } },
      withNodeExporterFull(nodeExporterFull): { defaultDashboards+: { dashboards+: { 'node-exporter-full': nodeExporterFull } } },
      // **Note:** This function merges passed data with existing values
      withNodeExporterFullMixin(nodeExporterFull): { defaultDashboards+: { dashboards+: { 'node-exporter-full'+: nodeExporterFull } } },
      withNodeRsrcUse(nodeRsrcUse): { defaultDashboards+: { dashboards+: { 'node-rsrc-use': nodeRsrcUse } } },
      // **Note:** This function merges passed data with existing values
      withNodeRsrcUseMixin(nodeRsrcUse): { defaultDashboards+: { dashboards+: { 'node-rsrc-use'+: nodeRsrcUse } } },
      withNodes(nodes): { defaultDashboards+: { dashboards+: { nodes: nodes } } },
      withNodesAix(nodesAix): { defaultDashboards+: { dashboards+: { 'nodes-aix': nodesAix } } },
      // **Note:** This function merges passed data with existing values
      withNodesAixMixin(nodesAix): { defaultDashboards+: { dashboards+: { 'nodes-aix'+: nodesAix } } },
      withNodesDarwin(nodesDarwin): { defaultDashboards+: { dashboards+: { 'nodes-darwin': nodesDarwin } } },
      // **Note:** This function merges passed data with existing values
      withNodesDarwinMixin(nodesDarwin): { defaultDashboards+: { dashboards+: { 'nodes-darwin'+: nodesDarwin } } },
      // **Note:** This function merges passed data with existing values
      withNodesMixin(nodes): { defaultDashboards+: { dashboards+: { nodes+: nodes } } },
      withPersistentvolumesusage(persistentvolumesusage): { defaultDashboards+: { dashboards+: { persistentvolumesusage: persistentvolumesusage } } },
      // **Note:** This function merges passed data with existing values
      withPersistentvolumesusageMixin(persistentvolumesusage): { defaultDashboards+: { dashboards+: { persistentvolumesusage+: persistentvolumesusage } } },
      withPrometheus(prometheus): { defaultDashboards+: { dashboards+: { prometheus: prometheus } } },
      // **Note:** This function merges passed data with existing values
      withPrometheusMixin(prometheus): { defaultDashboards+: { dashboards+: { prometheus+: prometheus } } },
      withPrometheusRemoteWrite(prometheusRemoteWrite): { defaultDashboards+: { dashboards+: { 'prometheus-remote-write': prometheusRemoteWrite } } },
      // **Note:** This function merges passed data with existing values
      withPrometheusRemoteWriteMixin(prometheusRemoteWrite): { defaultDashboards+: { dashboards+: { 'prometheus-remote-write'+: prometheusRemoteWrite } } },
      withProxy(proxy): { defaultDashboards+: { dashboards+: { proxy: proxy } } },
      // **Note:** This function merges passed data with existing values
      withProxyMixin(proxy): { defaultDashboards+: { dashboards+: { proxy+: proxy } } },
      withScheduler(scheduler): { defaultDashboards+: { dashboards+: { scheduler: scheduler } } },
      // **Note:** This function merges passed data with existing values
      withSchedulerMixin(scheduler): { defaultDashboards+: { dashboards+: { scheduler+: scheduler } } },
      withVictorialogsCluster(victorialogsCluster): { defaultDashboards+: { dashboards+: { 'victorialogs-cluster': victorialogsCluster } } },
      // **Note:** This function merges passed data with existing values
      withVictorialogsClusterMixin(victorialogsCluster): { defaultDashboards+: { dashboards+: { 'victorialogs-cluster'+: victorialogsCluster } } },
      withVictorialogsSingleNode(victorialogsSingleNode): { defaultDashboards+: { dashboards+: { 'victorialogs-single-node': victorialogsSingleNode } } },
      // **Note:** This function merges passed data with existing values
      withVictorialogsSingleNodeMixin(victorialogsSingleNode): { defaultDashboards+: { dashboards+: { 'victorialogs-single-node'+: victorialogsSingleNode } } },
      withVictorialogsVlagent(victorialogsVlagent): { defaultDashboards+: { dashboards+: { 'victorialogs-vlagent': victorialogsVlagent } } },
      // **Note:** This function merges passed data with existing values
      withVictorialogsVlagentMixin(victorialogsVlagent): { defaultDashboards+: { dashboards+: { 'victorialogs-vlagent'+: victorialogsVlagent } } },
      withVictoriametricsCluster(victoriametricsCluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-cluster': victoriametricsCluster } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsClusterMixin(victoriametricsCluster): { defaultDashboards+: { dashboards+: { 'victoriametrics-cluster'+: victoriametricsCluster } } },
      withVictoriametricsOperator(victoriametricsOperator): { defaultDashboards+: { dashboards+: { 'victoriametrics-operator': victoriametricsOperator } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsOperatorMixin(victoriametricsOperator): { defaultDashboards+: { dashboards+: { 'victoriametrics-operator'+: victoriametricsOperator } } },
      withVictoriametricsSingleNode(victoriametricsSingleNode): { defaultDashboards+: { dashboards+: { 'victoriametrics-single-node': victoriametricsSingleNode } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsSingleNodeMixin(victoriametricsSingleNode): { defaultDashboards+: { dashboards+: { 'victoriametrics-single-node'+: victoriametricsSingleNode } } },
      withVictoriametricsVmagent(victoriametricsVmagent): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmagent': victoriametricsVmagent } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsVmagentMixin(victoriametricsVmagent): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmagent'+: victoriametricsVmagent } } },
      withVictoriametricsVmalert(victoriametricsVmalert): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmalert': victoriametricsVmalert } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsVmalertMixin(victoriametricsVmalert): { defaultDashboards+: { dashboards+: { 'victoriametrics-vmalert'+: victoriametricsVmalert } } },
      withVictoriatracesCluster(victoriatracesCluster): { defaultDashboards+: { dashboards+: { 'victoriatraces-cluster': victoriatracesCluster } } },
      // **Note:** This function merges passed data with existing values
      withVictoriatracesClusterMixin(victoriatracesCluster): { defaultDashboards+: { dashboards+: { 'victoriatraces-cluster'+: victoriatracesCluster } } },
      withVictoriatracesSingleNode(victoriatracesSingleNode): { defaultDashboards+: { dashboards+: { 'victoriatraces-single-node': victoriatracesSingleNode } } },
      // **Note:** This function merges passed data with existing values
      withVictoriatracesSingleNodeMixin(victoriatracesSingleNode): { defaultDashboards+: { dashboards+: { 'victoriatraces-single-node'+: victoriatracesSingleNode } } },
    },
    grafanaOperator: {
      spec: {
        instanceSelector: {
          matchLabels: {
            // Default: `"grafana"`
            withDashboards(dashboards): { defaultDashboards+: { grafanaOperator+: { spec+: { instanceSelector+: { matchLabels+: { dashboards: dashboards } } } } } },
          },
          withMatchLabels(matchLabels): { defaultDashboards+: { grafanaOperator+: { spec+: { instanceSelector+: { matchLabels: matchLabels } } } } },
          // **Note:** This function merges passed data with existing values
          withMatchLabelsMixin(matchLabels): { defaultDashboards+: { grafanaOperator+: { spec+: { instanceSelector+: { matchLabels+: matchLabels } } } } },
        },
        // Default: `false`
        withAllowCrossNamespaceImport(allowCrossNamespaceImport): { defaultDashboards+: { grafanaOperator+: { spec+: { allowCrossNamespaceImport: allowCrossNamespaceImport } } } },
        withInstanceSelector(instanceSelector): { defaultDashboards+: { grafanaOperator+: { spec+: { instanceSelector: instanceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withInstanceSelectorMixin(instanceSelector): { defaultDashboards+: { grafanaOperator+: { spec+: { instanceSelector+: instanceSelector } } } },
      },
      // Create GrafanaDashboard CRDs instead of ConfigMaps (requires grafana-operator)
      //
      // Default: `false`
      withEnabled(enabled): { defaultDashboards+: { grafanaOperator+: { enabled: enabled } } },
      withSpec(spec): { defaultDashboards+: { grafanaOperator+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { defaultDashboards+: { grafanaOperator+: { spec+: spec } } },
    },
    // Dashboard sources. Set enabled: false on any entry to disable it. Add new keys to extend.
    sources: {
      etcd: {
        // Default: `"{{ .Values.kubeEtcd.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { etcd+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/monitoring-mixins/website/master/assets/etcd/dashboards/etcd.json"`
        withUrl(url): { defaultDashboards+: { sources+: { etcd+: { url: url } } } },
      },
      kubePrometheus: {
        // Default: `"https://raw.githubusercontent.com/prometheus-operator/kube-prometheus/main/manifests/grafana-dashboardDefinitions.yaml"`
        withUrl(url): { defaultDashboards+: { sources+: { 'kube-prometheus'+: { url: url } } } },
      },
      kubernetesSystemApiServer: {
        // Default: `"{{ .Values.kubeApiServer.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'kubernetes-system-api-server'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/dotdc/grafana-dashboards-kubernetes/master/dashboards/k8s-system-api-server.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'kubernetes-system-api-server'+: { url: url } } } },
      },
      kubernetesSystemCoredns: {
        // Default: `"{{ .Values.coreDns.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'kubernetes-system-coredns'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/dotdc/grafana-dashboards-kubernetes/master/dashboards/k8s-system-coredns.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'kubernetes-system-coredns'+: { url: url } } } },
      },
      kubernetesViewsGlobal: {
        // Default: `"https://raw.githubusercontent.com/dotdc/grafana-dashboards-kubernetes/master/dashboards/k8s-views-global.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'kubernetes-views-global'+: { url: url } } } },
      },
      kubernetesViewsNamespaces: {
        // Default: `"https://raw.githubusercontent.com/dotdc/grafana-dashboards-kubernetes/master/dashboards/k8s-views-namespaces.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'kubernetes-views-namespaces'+: { url: url } } } },
      },
      kubernetesViewsNodes: {
        // Default: `"https://raw.githubusercontent.com/dotdc/grafana-dashboards-kubernetes/master/dashboards/k8s-views-nodes.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'kubernetes-views-nodes'+: { url: url } } } },
      },
      kubernetesViewsPods: {
        // Default: `"https://raw.githubusercontent.com/dotdc/grafana-dashboards-kubernetes/master/dashboards/k8s-views-pods.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'kubernetes-views-pods'+: { url: url } } } },
      },
      nodeExporterFull: {
        // Default: `"{{ index .Values \"prometheus-node-exporter\" \"enabled\" }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'node-exporter-full'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/rfmoz/grafana-dashboards/master/prometheus/node-exporter-full.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'node-exporter-full'+: { url: url } } } },
      },
      victorialogsCluster: {
        // Default: `"{{ or .Values.vlcluster.enabled .Values.vldistributed.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victorialogs-cluster'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaLogs/master/dashboards/victorialogs-cluster.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victorialogs-cluster'+: { url: url } } } },
      },
      victorialogsSingleNode: {
        // Default: `"{{ .Values.vlsingle.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victorialogs-single-node'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaLogs/master/dashboards/victorialogs.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victorialogs-single-node'+: { url: url } } } },
      },
      victorialogsVlagent: {
        // Default: `"{{ .Values.vlagent.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victorialogs-vlagent'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaLogs/master/dashboards/vlagent.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victorialogs-vlagent'+: { url: url } } } },
      },
      victoriametricsBackupmanager: {
        // Default: `"{{ or (not (empty (dig \"spec\" \"vmBackup\" \"destination\" \"\" .Values.vmsingle))) (not (empty (dig \"spec\" \"stora...`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victoriametrics-backupmanager'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/dashboards/backupmanager.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victoriametrics-backupmanager'+: { url: url } } } },
      },
      victoriametricsCluster: {
        // Default: `"{{ .Values.vmcluster.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victoriametrics-cluster'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/dashboards/victoriametrics-cluster.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victoriametrics-cluster'+: { url: url } } } },
      },
      victoriametricsOperator: {
        // Default: `"{{ index .Values \"victoria-metrics-operator\" \"enabled\" }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victoriametrics-operator'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/dashboards/operator.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victoriametrics-operator'+: { url: url } } } },
      },
      victoriametricsSingleNode: {
        // Default: `"{{ .Values.vmsingle.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victoriametrics-single-node'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/dashboards/victoriametrics.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victoriametrics-single-node'+: { url: url } } } },
      },
      victoriametricsVmagent: {
        // Default: `"{{ .Values.vmagent.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victoriametrics-vmagent'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/dashboards/vmagent.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victoriametrics-vmagent'+: { url: url } } } },
      },
      victoriametricsVmalert: {
        // Default: `"{{ .Values.vmalert.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victoriametrics-vmalert'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/dashboards/vmalert.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victoriametrics-vmalert'+: { url: url } } } },
      },
      victoriatracesCluster: {
        // Default: `"{{ .Values.vtcluster.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victoriatraces-cluster'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaTraces/master/dashboards/victoriatraces-cluster.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victoriatraces-cluster'+: { url: url } } } },
      },
      victoriatracesSingleNode: {
        // Default: `"{{ .Values.vtsingle.enabled }}"`
        withEnabled(enabled): { defaultDashboards+: { sources+: { 'victoriatraces-single-node'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaTraces/master/dashboards/victoriatraces.json"`
        withUrl(url): { defaultDashboards+: { sources+: { 'victoriatraces-single-node'+: { url: url } } } },
      },
      withEtcd(etcd): { defaultDashboards+: { sources+: { etcd: etcd } } },
      // **Note:** This function merges passed data with existing values
      withEtcdMixin(etcd): { defaultDashboards+: { sources+: { etcd+: etcd } } },
      withKubePrometheus(kubePrometheus): { defaultDashboards+: { sources+: { 'kube-prometheus': kubePrometheus } } },
      // **Note:** This function merges passed data with existing values
      withKubePrometheusMixin(kubePrometheus): { defaultDashboards+: { sources+: { 'kube-prometheus'+: kubePrometheus } } },
      withKubernetesSystemApiServer(kubernetesSystemApiServer): { defaultDashboards+: { sources+: { 'kubernetes-system-api-server': kubernetesSystemApiServer } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesSystemApiServerMixin(kubernetesSystemApiServer): { defaultDashboards+: { sources+: { 'kubernetes-system-api-server'+: kubernetesSystemApiServer } } },
      withKubernetesSystemCoredns(kubernetesSystemCoredns): { defaultDashboards+: { sources+: { 'kubernetes-system-coredns': kubernetesSystemCoredns } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesSystemCorednsMixin(kubernetesSystemCoredns): { defaultDashboards+: { sources+: { 'kubernetes-system-coredns'+: kubernetesSystemCoredns } } },
      withKubernetesViewsGlobal(kubernetesViewsGlobal): { defaultDashboards+: { sources+: { 'kubernetes-views-global': kubernetesViewsGlobal } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesViewsGlobalMixin(kubernetesViewsGlobal): { defaultDashboards+: { sources+: { 'kubernetes-views-global'+: kubernetesViewsGlobal } } },
      withKubernetesViewsNamespaces(kubernetesViewsNamespaces): { defaultDashboards+: { sources+: { 'kubernetes-views-namespaces': kubernetesViewsNamespaces } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesViewsNamespacesMixin(kubernetesViewsNamespaces): { defaultDashboards+: { sources+: { 'kubernetes-views-namespaces'+: kubernetesViewsNamespaces } } },
      withKubernetesViewsNodes(kubernetesViewsNodes): { defaultDashboards+: { sources+: { 'kubernetes-views-nodes': kubernetesViewsNodes } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesViewsNodesMixin(kubernetesViewsNodes): { defaultDashboards+: { sources+: { 'kubernetes-views-nodes'+: kubernetesViewsNodes } } },
      withKubernetesViewsPods(kubernetesViewsPods): { defaultDashboards+: { sources+: { 'kubernetes-views-pods': kubernetesViewsPods } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesViewsPodsMixin(kubernetesViewsPods): { defaultDashboards+: { sources+: { 'kubernetes-views-pods'+: kubernetesViewsPods } } },
      withNodeExporterFull(nodeExporterFull): { defaultDashboards+: { sources+: { 'node-exporter-full': nodeExporterFull } } },
      // **Note:** This function merges passed data with existing values
      withNodeExporterFullMixin(nodeExporterFull): { defaultDashboards+: { sources+: { 'node-exporter-full'+: nodeExporterFull } } },
      withVictorialogsCluster(victorialogsCluster): { defaultDashboards+: { sources+: { 'victorialogs-cluster': victorialogsCluster } } },
      // **Note:** This function merges passed data with existing values
      withVictorialogsClusterMixin(victorialogsCluster): { defaultDashboards+: { sources+: { 'victorialogs-cluster'+: victorialogsCluster } } },
      withVictorialogsSingleNode(victorialogsSingleNode): { defaultDashboards+: { sources+: { 'victorialogs-single-node': victorialogsSingleNode } } },
      // **Note:** This function merges passed data with existing values
      withVictorialogsSingleNodeMixin(victorialogsSingleNode): { defaultDashboards+: { sources+: { 'victorialogs-single-node'+: victorialogsSingleNode } } },
      withVictorialogsVlagent(victorialogsVlagent): { defaultDashboards+: { sources+: { 'victorialogs-vlagent': victorialogsVlagent } } },
      // **Note:** This function merges passed data with existing values
      withVictorialogsVlagentMixin(victorialogsVlagent): { defaultDashboards+: { sources+: { 'victorialogs-vlagent'+: victorialogsVlagent } } },
      withVictoriametricsBackupmanager(victoriametricsBackupmanager): { defaultDashboards+: { sources+: { 'victoriametrics-backupmanager': victoriametricsBackupmanager } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsBackupmanagerMixin(victoriametricsBackupmanager): { defaultDashboards+: { sources+: { 'victoriametrics-backupmanager'+: victoriametricsBackupmanager } } },
      withVictoriametricsCluster(victoriametricsCluster): { defaultDashboards+: { sources+: { 'victoriametrics-cluster': victoriametricsCluster } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsClusterMixin(victoriametricsCluster): { defaultDashboards+: { sources+: { 'victoriametrics-cluster'+: victoriametricsCluster } } },
      withVictoriametricsOperator(victoriametricsOperator): { defaultDashboards+: { sources+: { 'victoriametrics-operator': victoriametricsOperator } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsOperatorMixin(victoriametricsOperator): { defaultDashboards+: { sources+: { 'victoriametrics-operator'+: victoriametricsOperator } } },
      withVictoriametricsSingleNode(victoriametricsSingleNode): { defaultDashboards+: { sources+: { 'victoriametrics-single-node': victoriametricsSingleNode } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsSingleNodeMixin(victoriametricsSingleNode): { defaultDashboards+: { sources+: { 'victoriametrics-single-node'+: victoriametricsSingleNode } } },
      withVictoriametricsVmagent(victoriametricsVmagent): { defaultDashboards+: { sources+: { 'victoriametrics-vmagent': victoriametricsVmagent } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsVmagentMixin(victoriametricsVmagent): { defaultDashboards+: { sources+: { 'victoriametrics-vmagent'+: victoriametricsVmagent } } },
      withVictoriametricsVmalert(victoriametricsVmalert): { defaultDashboards+: { sources+: { 'victoriametrics-vmalert': victoriametricsVmalert } } },
      // **Note:** This function merges passed data with existing values
      withVictoriametricsVmalertMixin(victoriametricsVmalert): { defaultDashboards+: { sources+: { 'victoriametrics-vmalert'+: victoriametricsVmalert } } },
      withVictoriatracesCluster(victoriatracesCluster): { defaultDashboards+: { sources+: { 'victoriatraces-cluster': victoriatracesCluster } } },
      // **Note:** This function merges passed data with existing values
      withVictoriatracesClusterMixin(victoriatracesCluster): { defaultDashboards+: { sources+: { 'victoriatraces-cluster'+: victoriatracesCluster } } },
      withVictoriatracesSingleNode(victoriatracesSingleNode): { defaultDashboards+: { sources+: { 'victoriatraces-single-node': victoriatracesSingleNode } } },
      // **Note:** This function merges passed data with existing values
      withVictoriatracesSingleNodeMixin(victoriatracesSingleNode): { defaultDashboards+: { sources+: { 'victoriatraces-single-node'+: victoriatracesSingleNode } } },
    },
    // Additional annotations for dashboard resources, merged over `global.extraAnnotations`
    withAnnotations(annotations): { defaultDashboards+: { annotations: annotations } },
    // Additional annotations for dashboard resources, merged over `global.extraAnnotations`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { defaultDashboards+: { annotations+: annotations } },
    // Per-dashboard configuration. Keys match dashboard names from JSON content. `enabled: false` skips a dashboard. `variables.<name>` sets a variable `query` (adds the variable if missing) and `regex` ("" removes it). The cluster picker is the variable with a label_values(..., cluster) query.
    withDashboards(dashboards): { defaultDashboards+: { dashboards: dashboards } },
    // Per-dashboard configuration. Keys match dashboard names from JSON content. `enabled: false` skips a dashboard. `variables.<name>` sets a variable `query` (adds the variable if missing) and `regex` ("" removes it). The cluster picker is the variable with a label_values(..., cluster) query.
    //
    // **Note:** This function merges passed data with existing values
    withDashboardsMixin(dashboards): { defaultDashboards+: { dashboards+: dashboards } },
    // Enable dashboard sync via sync-job
    //
    // Default: `true`
    withEnabled(enabled): { defaultDashboards+: { enabled: enabled } },
    withGrafanaOperator(grafanaOperator): { defaultDashboards+: { grafanaOperator: grafanaOperator } },
    // **Note:** This function merges passed data with existing values
    withGrafanaOperatorMixin(grafanaOperator): { defaultDashboards+: { grafanaOperator+: grafanaOperator } },
    // Additional labels for dashboard resources (ConfigMaps or GrafanaDashboard CRDs), merged over `global.extraLabels`
    withLabels(labels): { defaultDashboards+: { labels: labels } },
    // Additional labels for dashboard resources (ConfigMaps or GrafanaDashboard CRDs), merged over `global.extraLabels`
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { defaultDashboards+: { labels+: labels } },
    // Dashboard sources. Set enabled: false on any entry to disable it. Add new keys to extend.
    withSources(sources): { defaultDashboards+: { sources: sources } },
    // Dashboard sources. Set enabled: false on any entry to disable it. Add new keys to extend.
    //
    // **Note:** This function merges passed data with existing values
    withSourcesMixin(sources): { defaultDashboards+: { sources+: sources } },
  },
  defaultDatasources: {
    // List of alertmanager datasources. VMAlertmanager generated `url` will be added to each datasource in template if alertmanager is enabled
    alertmanager: {
      // Helpers to construct a single item of `datasources`.
      datasources: {
        jsonData: {
          // Default: `"prometheus"`
          withImplementation(implementation): { jsonData+: { implementation: implementation } },
        },
        // Default: `"proxy"`
        withAccess(access): { access: access },
        withJsonData(jsonData): { jsonData: jsonData },
        // **Note:** This function merges passed data with existing values
        withJsonDataMixin(jsonData): { jsonData+: jsonData },
        // Default: `"Alertmanager"`
        withName(name): { name: name },
        // Default: `"Alertmanager"`
        withUid(uid): { uid: uid },
      },
      // Transforms each element using the function f.
      mapDatasources(f): { defaultDatasources+: { alertmanager+: { datasources: std.map(f, super.datasources) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapDatasourcesByName(name, transformFunc): { defaultDatasources+: { alertmanager+: { datasources: [if c.name == name then transformFunc(c) else c for c in super.datasources] } } },
      withDatasources(datasources): { defaultDatasources+: { alertmanager+: { datasources: if std.isArray(v=datasources) then datasources else [datasources] } } },
      // **Note:** This function appends passed data to existing values
      withDatasourcesMixin(datasources): { defaultDatasources+: { alertmanager+: { datasources+: if std.isArray(v=datasources) then datasources else [datasources] } } },
    },
    grafanaOperator: {
      spec: {
        instanceSelector: {
          matchLabels: {
            // Default: `"grafana"`
            withDashboards(dashboards): { defaultDatasources+: { grafanaOperator+: { spec+: { instanceSelector+: { matchLabels+: { dashboards: dashboards } } } } } },
          },
          withMatchLabels(matchLabels): { defaultDatasources+: { grafanaOperator+: { spec+: { instanceSelector+: { matchLabels: matchLabels } } } } },
          // **Note:** This function merges passed data with existing values
          withMatchLabelsMixin(matchLabels): { defaultDatasources+: { grafanaOperator+: { spec+: { instanceSelector+: { matchLabels+: matchLabels } } } } },
        },
        // Default: `false`
        withAllowCrossNamespaceImport(allowCrossNamespaceImport): { defaultDatasources+: { grafanaOperator+: { spec+: { allowCrossNamespaceImport: allowCrossNamespaceImport } } } },
        withInstanceSelector(instanceSelector): { defaultDatasources+: { grafanaOperator+: { spec+: { instanceSelector: instanceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withInstanceSelectorMixin(instanceSelector): { defaultDatasources+: { grafanaOperator+: { spec+: { instanceSelector+: instanceSelector } } } },
      },
      withAnnotations(annotations): { defaultDatasources+: { grafanaOperator+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { defaultDatasources+: { grafanaOperator+: { annotations+: annotations } } },
      // Create datasources as CRDs (requires grafana-operator to be installed)
      //
      // Default: `false`
      withEnabled(enabled): { defaultDatasources+: { grafanaOperator+: { enabled: enabled } } },
      withSpec(spec): { defaultDatasources+: { grafanaOperator+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { defaultDatasources+: { grafanaOperator+: { spec+: spec } } },
    },
    // Transforms each element using the function f.
    mapExtra(f): { defaultDatasources+: { extra: std.map(f, super.extra) } },
    victorialogs: {
      // Helpers to construct a single item of `datasources`.
      //
      // List of VictoriaLogs datasource configurations. VL `url` will be added to each of them in templates.
      datasources: {
        // Default: `"proxy"`
        withAccess(access): { access: access },
        // Default: `"VictoriaLogs (DS)"`
        withName(name): { name: name },
        // Default: `true`
        withPlugin(plugin): { plugin: plugin },
        // Default: `"victoriametrics-logs-datasource"`
        withType(type): { type: type },
        // Default: `"VictoriaLogs"`
        withUid(uid): { uid: uid },
      },
      // Transforms each element using the function f.
      mapDatasources(f): { defaultDatasources+: { victorialogs+: { datasources: std.map(f, super.datasources) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapDatasourcesByName(name, transformFunc): { defaultDatasources+: { victorialogs+: { datasources: [if c.name == name then transformFunc(c) else c for c in super.datasources] } } },
      // List of VictoriaLogs datasource configurations. VL `url` will be added to each of them in templates.
      withDatasources(datasources): { defaultDatasources+: { victorialogs+: { datasources: if std.isArray(v=datasources) then datasources else [datasources] } } },
      // List of VictoriaLogs datasource configurations. VL `url` will be added to each of them in templates.
      //
      // **Note:** This function appends passed data to existing values
      withDatasourcesMixin(datasources): { defaultDatasources+: { victorialogs+: { datasources+: if std.isArray(v=datasources) then datasources else [datasources] } } },
    },
    victoriametrics: {
      // Helpers to construct a single item of `datasources`.
      //
      // List of prometheus compatible datasource configurations. VM `url` will be added to each of them in templates.
      datasources: {
        withAccess(access): { access: access },
        withIsDefault(isDefault): { isDefault: isDefault },
        withName(name): { name: name },
        // Default: `true`
        withPlugin(plugin): { plugin: plugin },
        withType(type): { type: type },
        withUid(uid): { uid: uid },
      },
      // Transforms each element using the function f.
      mapDatasources(f): { defaultDatasources+: { victoriametrics+: { datasources: std.map(f, super.datasources) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapDatasourcesByName(name, transformFunc): { defaultDatasources+: { victoriametrics+: { datasources: [if c.name == name then transformFunc(c) else c for c in super.datasources] } } },
      // List of prometheus compatible datasource configurations. VM `url` will be added to each of them in templates.
      withDatasources(datasources): { defaultDatasources+: { victoriametrics+: { datasources: if std.isArray(v=datasources) then datasources else [datasources] } } },
      // List of prometheus compatible datasource configurations. VM `url` will be added to each of them in templates.
      //
      // **Note:** This function appends passed data to existing values
      withDatasourcesMixin(datasources): { defaultDatasources+: { victoriametrics+: { datasources+: if std.isArray(v=datasources) then datasources else [datasources] } } },
    },
    victoriatraces: {
      // Helpers to construct a single item of `datasources`.
      //
      // List of VictoriaTraces (Jaeger-compatible) datasource configurations. VT `url` will be added to each of them in templates.
      datasources: {
        // Default: `"proxy"`
        withAccess(access): { access: access },
        // Default: `"VictoriaTraces"`
        withName(name): { name: name },
        // Default: `"jaeger"`
        withType(type): { type: type },
        // Default: `"VictoriaTraces"`
        withUid(uid): { uid: uid },
      },
      // Transforms each element using the function f.
      mapDatasources(f): { defaultDatasources+: { victoriatraces+: { datasources: std.map(f, super.datasources) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapDatasourcesByName(name, transformFunc): { defaultDatasources+: { victoriatraces+: { datasources: [if c.name == name then transformFunc(c) else c for c in super.datasources] } } },
      // List of VictoriaTraces (Jaeger-compatible) datasource configurations. VT `url` will be added to each of them in templates.
      withDatasources(datasources): { defaultDatasources+: { victoriatraces+: { datasources: if std.isArray(v=datasources) then datasources else [datasources] } } },
      // List of VictoriaTraces (Jaeger-compatible) datasource configurations. VT `url` will be added to each of them in templates.
      //
      // **Note:** This function appends passed data to existing values
      withDatasourcesMixin(datasources): { defaultDatasources+: { victoriatraces+: { datasources+: if std.isArray(v=datasources) then datasources else [datasources] } } },
    },
    // List of alertmanager datasources. VMAlertmanager generated `url` will be added to each datasource in template if alertmanager is enabled
    withAlertmanager(alertmanager): { defaultDatasources+: { alertmanager: alertmanager } },
    // List of alertmanager datasources. VMAlertmanager generated `url` will be added to each datasource in template if alertmanager is enabled
    //
    // **Note:** This function merges passed data with existing values
    withAlertmanagerMixin(alertmanager): { defaultDatasources+: { alertmanager+: alertmanager } },
    // Configure additional grafana datasources (passed through tpl). Check [here](https://grafana.com/docs/grafana/latest/administration/provisioning/#data-sources) for details
    withExtra(extra): { defaultDatasources+: { extra: if std.isArray(v=extra) then extra else [extra] } },
    // Configure additional grafana datasources (passed through tpl). Check [here](https://grafana.com/docs/grafana/latest/administration/provisioning/#data-sources) for details
    //
    // **Note:** This function appends passed data to existing values
    withExtraMixin(extra): { defaultDatasources+: { extra+: if std.isArray(v=extra) then extra else [extra] } },
    withGrafanaOperator(grafanaOperator): { defaultDatasources+: { grafanaOperator: grafanaOperator } },
    // **Note:** This function merges passed data with existing values
    withGrafanaOperatorMixin(grafanaOperator): { defaultDatasources+: { grafanaOperator+: grafanaOperator } },
    withVictorialogs(victorialogs): { defaultDatasources+: { victorialogs: victorialogs } },
    // **Note:** This function merges passed data with existing values
    withVictorialogsMixin(victorialogs): { defaultDatasources+: { victorialogs+: victorialogs } },
    withVictoriametrics(victoriametrics): { defaultDatasources+: { victoriametrics: victoriametrics } },
    // **Note:** This function merges passed data with existing values
    withVictoriametricsMixin(victoriametrics): { defaultDatasources+: { victoriametrics+: victoriametrics } },
    withVictoriatraces(victoriatraces): { defaultDatasources+: { victoriatraces: victoriatraces } },
    // **Note:** This function merges passed data with existing values
    withVictoriatracesMixin(victoriatraces): { defaultDatasources+: { victoriatraces+: victoriatraces } },
  },
  // Create default rules for monitoring the cluster
  defaultRules: {
    // Common properties for VMRules alerts
    alerting: {
      spec: {
        // Additional annotations for VMRule alerts
        withAnnotations(annotations): { defaultRules+: { alerting+: { spec+: { annotations: annotations } } } },
        // Additional annotations for VMRule alerts
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { defaultRules+: { alerting+: { spec+: { annotations+: annotations } } } },
        // Additional labels for VMRule alerts
        withLabels(labels): { defaultRules+: { alerting+: { spec+: { labels: labels } } } },
        // Additional labels for VMRule alerts
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { defaultRules+: { alerting+: { spec+: { labels+: labels } } } },
      },
      withSpec(spec): { defaultRules+: { alerting+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { defaultRules+: { alerting+: { spec+: spec } } },
    },
    // Common properties for VMRule groups
    group: {
      withSpec(spec): { defaultRules+: { group+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { defaultRules+: { group+: { spec+: spec } } },
    },
    // Rule group properties. Keys must match upstream group names exactly. `enabled` may be a template expression (e.g. `{{ .Values.kubeScheduler.enabled }}`), rendered before use.
    groups: {
      alertmanagerRules: {
        labelRewrites: {
          job: {
            // Default: `"alertmanager-main"`
            withMatch(match): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: { job+: { match: match } } } } } },
            // Default: `"vmalertmanager-.*"`
            withValue(value): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: { job+: { value: value } } } } } },
          },
          namespace: {
            // Default: `"alertmanager-main"`
            withMatch(match): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: { namespace+: { match: match } } } } } },
            // Default: `"{{ include \"vm-k8s-stack.alertmanager.namespace\" $ }}"`
            withValue(value): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: { namespace+: { value: value } } } } } },
          },
          withJob(job): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: { job: job } } } } },
          // **Note:** This function merges passed data with existing values
          withJobMixin(job): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: { job+: job } } } } },
          withNamespace(namespace): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: { namespace: namespace } } } } },
          // **Note:** This function merges passed data with existing values
          withNamespaceMixin(namespace): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: { namespace+: namespace } } } } },
        },
        withLabelRewrites(labelRewrites): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites: labelRewrites } } } },
        // **Note:** This function merges passed data with existing values
        withLabelRewritesMixin(labelRewrites): { defaultRules+: { groups+: { 'alertmanager.rules'+: { labelRewrites+: labelRewrites } } } },
        withRules(rules): { defaultRules+: { groups+: { 'alertmanager.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'alertmanager.rules'+: { rules+: rules } } } },
      },
      etcd: {
        // Common properties for all alerting rules in a group
        withAlerting(alerting): { defaultRules+: { groups+: { etcd+: { alerting: alerting } } } },
        // Common properties for all alerting rules in a group
        //
        // **Note:** This function merges passed data with existing values
        withAlertingMixin(alerting): { defaultRules+: { groups+: { etcd+: { alerting+: alerting } } } },
        // Enable/disable rule group
        //
        // Default: `true`
        withEnabled(enabled): { defaultRules+: { groups+: { etcd+: { enabled: enabled } } } },
        // Common properties for all recording rules in a group
        withRecording(recording): { defaultRules+: { groups+: { etcd+: { recording: recording } } } },
        // Common properties for all recording rules in a group
        //
        // **Note:** This function merges passed data with existing values
        withRecordingMixin(recording): { defaultRules+: { groups+: { etcd+: { recording+: recording } } } },
        // Common properties for all rules in a group
        withRules(rules): { defaultRules+: { groups+: { etcd+: { rules: rules } } } },
        // Common properties for all rules in a group
        //
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { etcd+: { rules+: rules } } } },
      },
      generalRules: {
        withRules(rules): { defaultRules+: { groups+: { 'general.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'general.rules'+: { rules+: rules } } } },
      },
      k8sRulesContainerCpuLimits: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_limits'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_limits'+: { rules+: rules } } } },
      },
      k8sRulesContainerCpuRequests: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_requests'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_requests'+: { rules+: rules } } } },
      },
      k8sRulesContainerCpuUsageSecondsTotal: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_usage_seconds_total'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_usage_seconds_total'+: { rules+: rules } } } },
      },
      k8sRulesContainerMemoryCache: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_cache'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_cache'+: { rules+: rules } } } },
      },
      k8sRulesContainerMemoryLimits: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_limits'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_limits'+: { rules+: rules } } } },
      },
      k8sRulesContainerMemoryRequests: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_requests'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_requests'+: { rules+: rules } } } },
      },
      k8sRulesContainerMemoryRss: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_rss'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_rss'+: { rules+: rules } } } },
      },
      k8sRulesContainerMemorySwap: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_swap'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_swap'+: { rules+: rules } } } },
      },
      k8sRulesContainerMemoryWorkingSetBytes: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_working_set_bytes'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.container_memory_working_set_bytes'+: { rules+: rules } } } },
      },
      k8sRulesPodOwner: {
        withRules(rules): { defaultRules+: { groups+: { 'k8s.rules.pod_owner'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'k8s.rules.pod_owner'+: { rules+: rules } } } },
      },
      kubeApiserverBurnrateRules: {
        // Default: `"{{ .Values.kubeApiServer.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kube-apiserver-burnrate.rules'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kube-apiserver-burnrate.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kube-apiserver-burnrate.rules'+: { rules+: rules } } } },
      },
      kubeApiserverHistogramRules: {
        // Default: `"{{ .Values.kubeApiServer.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kube-apiserver-histogram.rules'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kube-apiserver-histogram.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kube-apiserver-histogram.rules'+: { rules+: rules } } } },
      },
      kubeApiserverSlos: {
        // Default: `"{{ .Values.kubeApiServer.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kube-apiserver-slos'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kube-apiserver-slos'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kube-apiserver-slos'+: { rules+: rules } } } },
      },
      kubePrometheusGeneralRules: {
        // Only contains count:up0/count:up1. count:up0 has no data when all targets are up, triggering RecordingRulesNoData.
        //
        // Default: `false`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kube-prometheus-general.rules'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kube-prometheus-general.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kube-prometheus-general.rules'+: { rules+: rules } } } },
      },
      kubePrometheusNodeRecordingRules: {
        withRules(rules): { defaultRules+: { groups+: { 'kube-prometheus-node-recording.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kube-prometheus-node-recording.rules'+: { rules+: rules } } } },
      },
      kubeSchedulerRules: {
        // Default: `"{{ .Values.kubeScheduler.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kube-scheduler.rules'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kube-scheduler.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kube-scheduler.rules'+: { rules+: rules } } } },
      },
      kubeStateMetrics: {
        withRules(rules): { defaultRules+: { groups+: { 'kube-state-metrics'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kube-state-metrics'+: { rules+: rules } } } },
      },
      kubeletRules: {
        // Default: `"{{ .Values.kubelet.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kubelet.rules'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kubelet.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubelet.rules'+: { rules+: rules } } } },
      },
      kubernetesApps: {
        labelRewrites: {
          namespace: {
            // Default: `"kube-state-metrics"`
            withMatch(match): { defaultRules+: { groups+: { 'kubernetes-apps'+: { labelRewrites+: { namespace+: { match: match } } } } } },
            // Default: `".*"`
            withValue(value): { defaultRules+: { groups+: { 'kubernetes-apps'+: { labelRewrites+: { namespace+: { value: value } } } } } },
          },
          withNamespace(namespace): { defaultRules+: { groups+: { 'kubernetes-apps'+: { labelRewrites+: { namespace: namespace } } } } },
          // **Note:** This function merges passed data with existing values
          withNamespaceMixin(namespace): { defaultRules+: { groups+: { 'kubernetes-apps'+: { labelRewrites+: { namespace+: namespace } } } } },
        },
        withLabelRewrites(labelRewrites): { defaultRules+: { groups+: { 'kubernetes-apps'+: { labelRewrites: labelRewrites } } } },
        // **Note:** This function merges passed data with existing values
        withLabelRewritesMixin(labelRewrites): { defaultRules+: { groups+: { 'kubernetes-apps'+: { labelRewrites+: labelRewrites } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kubernetes-apps'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubernetes-apps'+: { rules+: rules } } } },
      },
      kubernetesResources: {
        withRules(rules): { defaultRules+: { groups+: { 'kubernetes-resources'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubernetes-resources'+: { rules+: rules } } } },
      },
      kubernetesStorage: {
        labelRewrites: {
          namespace: {
            // Default: `"kubelet"`
            withMatch(match): { defaultRules+: { groups+: { 'kubernetes-storage'+: { labelRewrites+: { namespace+: { match: match } } } } } },
            // Default: `".*"`
            withValue(value): { defaultRules+: { groups+: { 'kubernetes-storage'+: { labelRewrites+: { namespace+: { value: value } } } } } },
          },
          withNamespace(namespace): { defaultRules+: { groups+: { 'kubernetes-storage'+: { labelRewrites+: { namespace: namespace } } } } },
          // **Note:** This function merges passed data with existing values
          withNamespaceMixin(namespace): { defaultRules+: { groups+: { 'kubernetes-storage'+: { labelRewrites+: { namespace+: namespace } } } } },
        },
        withLabelRewrites(labelRewrites): { defaultRules+: { groups+: { 'kubernetes-storage'+: { labelRewrites: labelRewrites } } } },
        // **Note:** This function merges passed data with existing values
        withLabelRewritesMixin(labelRewrites): { defaultRules+: { groups+: { 'kubernetes-storage'+: { labelRewrites+: labelRewrites } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kubernetes-storage'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubernetes-storage'+: { rules+: rules } } } },
      },
      kubernetesSystem: {
        withRules(rules): { defaultRules+: { groups+: { 'kubernetes-system'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubernetes-system'+: { rules+: rules } } } },
      },
      kubernetesSystemApiserver: {
        // Default: `"{{ .Values.kubeApiServer.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kubernetes-system-apiserver'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kubernetes-system-apiserver'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubernetes-system-apiserver'+: { rules+: rules } } } },
      },
      kubernetesSystemControllerManager: {
        // Default: `"{{ .Values.kubeControllerManager.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kubernetes-system-controller-manager'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kubernetes-system-controller-manager'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubernetes-system-controller-manager'+: { rules+: rules } } } },
      },
      kubernetesSystemKubelet: {
        // Default: `"{{ .Values.kubelet.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kubernetes-system-kubelet'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kubernetes-system-kubelet'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubernetes-system-kubelet'+: { rules+: rules } } } },
      },
      kubernetesSystemScheduler: {
        // Default: `"{{ .Values.kubeScheduler.enabled }}"`
        withEnabled(enabled): { defaultRules+: { groups+: { 'kubernetes-system-scheduler'+: { enabled: enabled } } } },
        withRules(rules): { defaultRules+: { groups+: { 'kubernetes-system-scheduler'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'kubernetes-system-scheduler'+: { rules+: rules } } } },
      },
      nodeExporter: {
        withRules(rules): { defaultRules+: { groups+: { 'node-exporter'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'node-exporter'+: { rules+: rules } } } },
      },
      nodeExporterRules: {
        withRules(rules): { defaultRules+: { groups+: { 'node-exporter.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'node-exporter.rules'+: { rules+: rules } } } },
      },
      nodeNetwork: {
        withRules(rules): { defaultRules+: { groups+: { 'node-network'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'node-network'+: { rules+: rules } } } },
      },
      nodeRules: {
        withRules(rules): { defaultRules+: { groups+: { 'node.rules'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'node.rules'+: { rules+: rules } } } },
      },
      vmHealth: {
        withRules(rules): { defaultRules+: { groups+: { 'vm-health'+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { 'vm-health'+: { rules+: rules } } } },
      },
      vmagent: {
        withRules(rules): { defaultRules+: { groups+: { vmagent+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { vmagent+: { rules+: rules } } } },
      },
      vmalert: {
        withRules(rules): { defaultRules+: { groups+: { vmalert+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { vmalert+: { rules+: rules } } } },
      },
      vmcluster: {
        withRules(rules): { defaultRules+: { groups+: { vmcluster+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { vmcluster+: { rules+: rules } } } },
      },
      vmoperator: {
        withRules(rules): { defaultRules+: { groups+: { vmoperator+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { vmoperator+: { rules+: rules } } } },
      },
      vmsingle: {
        withRules(rules): { defaultRules+: { groups+: { vmsingle+: { rules: rules } } } },
        // **Note:** This function merges passed data with existing values
        withRulesMixin(rules): { defaultRules+: { groups+: { vmsingle+: { rules+: rules } } } },
      },
      withAlertmanagerRules(alertmanagerRules): { defaultRules+: { groups+: { 'alertmanager.rules': alertmanagerRules } } },
      // **Note:** This function merges passed data with existing values
      withAlertmanagerRulesMixin(alertmanagerRules): { defaultRules+: { groups+: { 'alertmanager.rules'+: alertmanagerRules } } },
      withEtcd(etcd): { defaultRules+: { groups+: { etcd: etcd } } },
      // **Note:** This function merges passed data with existing values
      withEtcdMixin(etcd): { defaultRules+: { groups+: { etcd+: etcd } } },
      withGeneralRules(generalRules): { defaultRules+: { groups+: { 'general.rules': generalRules } } },
      // **Note:** This function merges passed data with existing values
      withGeneralRulesMixin(generalRules): { defaultRules+: { groups+: { 'general.rules'+: generalRules } } },
      withK8sRulesContainerCpuLimits(k8sRulesContainerCpuLimits): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_limits': k8sRulesContainerCpuLimits } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerCpuLimitsMixin(k8sRulesContainerCpuLimits): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_limits'+: k8sRulesContainerCpuLimits } } },
      withK8sRulesContainerCpuRequests(k8sRulesContainerCpuRequests): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_requests': k8sRulesContainerCpuRequests } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerCpuRequestsMixin(k8sRulesContainerCpuRequests): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_requests'+: k8sRulesContainerCpuRequests } } },
      withK8sRulesContainerCpuUsageSecondsTotal(k8sRulesContainerCpuUsageSecondsTotal): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_usage_seconds_total': k8sRulesContainerCpuUsageSecondsTotal } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerCpuUsageSecondsTotalMixin(k8sRulesContainerCpuUsageSecondsTotal): { defaultRules+: { groups+: { 'k8s.rules.container_cpu_usage_seconds_total'+: k8sRulesContainerCpuUsageSecondsTotal } } },
      withK8sRulesContainerMemoryCache(k8sRulesContainerMemoryCache): { defaultRules+: { groups+: { 'k8s.rules.container_memory_cache': k8sRulesContainerMemoryCache } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerMemoryCacheMixin(k8sRulesContainerMemoryCache): { defaultRules+: { groups+: { 'k8s.rules.container_memory_cache'+: k8sRulesContainerMemoryCache } } },
      withK8sRulesContainerMemoryLimits(k8sRulesContainerMemoryLimits): { defaultRules+: { groups+: { 'k8s.rules.container_memory_limits': k8sRulesContainerMemoryLimits } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerMemoryLimitsMixin(k8sRulesContainerMemoryLimits): { defaultRules+: { groups+: { 'k8s.rules.container_memory_limits'+: k8sRulesContainerMemoryLimits } } },
      withK8sRulesContainerMemoryRequests(k8sRulesContainerMemoryRequests): { defaultRules+: { groups+: { 'k8s.rules.container_memory_requests': k8sRulesContainerMemoryRequests } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerMemoryRequestsMixin(k8sRulesContainerMemoryRequests): { defaultRules+: { groups+: { 'k8s.rules.container_memory_requests'+: k8sRulesContainerMemoryRequests } } },
      withK8sRulesContainerMemoryRss(k8sRulesContainerMemoryRss): { defaultRules+: { groups+: { 'k8s.rules.container_memory_rss': k8sRulesContainerMemoryRss } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerMemoryRssMixin(k8sRulesContainerMemoryRss): { defaultRules+: { groups+: { 'k8s.rules.container_memory_rss'+: k8sRulesContainerMemoryRss } } },
      withK8sRulesContainerMemorySwap(k8sRulesContainerMemorySwap): { defaultRules+: { groups+: { 'k8s.rules.container_memory_swap': k8sRulesContainerMemorySwap } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerMemorySwapMixin(k8sRulesContainerMemorySwap): { defaultRules+: { groups+: { 'k8s.rules.container_memory_swap'+: k8sRulesContainerMemorySwap } } },
      withK8sRulesContainerMemoryWorkingSetBytes(k8sRulesContainerMemoryWorkingSetBytes): { defaultRules+: { groups+: { 'k8s.rules.container_memory_working_set_bytes': k8sRulesContainerMemoryWorkingSetBytes } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesContainerMemoryWorkingSetBytesMixin(k8sRulesContainerMemoryWorkingSetBytes): { defaultRules+: { groups+: { 'k8s.rules.container_memory_working_set_bytes'+: k8sRulesContainerMemoryWorkingSetBytes } } },
      withK8sRulesPodOwner(k8sRulesPodOwner): { defaultRules+: { groups+: { 'k8s.rules.pod_owner': k8sRulesPodOwner } } },
      // **Note:** This function merges passed data with existing values
      withK8sRulesPodOwnerMixin(k8sRulesPodOwner): { defaultRules+: { groups+: { 'k8s.rules.pod_owner'+: k8sRulesPodOwner } } },
      withKubeApiserverBurnrateRules(kubeApiserverBurnrateRules): { defaultRules+: { groups+: { 'kube-apiserver-burnrate.rules': kubeApiserverBurnrateRules } } },
      // **Note:** This function merges passed data with existing values
      withKubeApiserverBurnrateRulesMixin(kubeApiserverBurnrateRules): { defaultRules+: { groups+: { 'kube-apiserver-burnrate.rules'+: kubeApiserverBurnrateRules } } },
      withKubeApiserverHistogramRules(kubeApiserverHistogramRules): { defaultRules+: { groups+: { 'kube-apiserver-histogram.rules': kubeApiserverHistogramRules } } },
      // **Note:** This function merges passed data with existing values
      withKubeApiserverHistogramRulesMixin(kubeApiserverHistogramRules): { defaultRules+: { groups+: { 'kube-apiserver-histogram.rules'+: kubeApiserverHistogramRules } } },
      withKubeApiserverSlos(kubeApiserverSlos): { defaultRules+: { groups+: { 'kube-apiserver-slos': kubeApiserverSlos } } },
      // **Note:** This function merges passed data with existing values
      withKubeApiserverSlosMixin(kubeApiserverSlos): { defaultRules+: { groups+: { 'kube-apiserver-slos'+: kubeApiserverSlos } } },
      withKubePrometheusGeneralRules(kubePrometheusGeneralRules): { defaultRules+: { groups+: { 'kube-prometheus-general.rules': kubePrometheusGeneralRules } } },
      // **Note:** This function merges passed data with existing values
      withKubePrometheusGeneralRulesMixin(kubePrometheusGeneralRules): { defaultRules+: { groups+: { 'kube-prometheus-general.rules'+: kubePrometheusGeneralRules } } },
      withKubePrometheusNodeRecordingRules(kubePrometheusNodeRecordingRules): { defaultRules+: { groups+: { 'kube-prometheus-node-recording.rules': kubePrometheusNodeRecordingRules } } },
      // **Note:** This function merges passed data with existing values
      withKubePrometheusNodeRecordingRulesMixin(kubePrometheusNodeRecordingRules): { defaultRules+: { groups+: { 'kube-prometheus-node-recording.rules'+: kubePrometheusNodeRecordingRules } } },
      withKubeSchedulerRules(kubeSchedulerRules): { defaultRules+: { groups+: { 'kube-scheduler.rules': kubeSchedulerRules } } },
      // **Note:** This function merges passed data with existing values
      withKubeSchedulerRulesMixin(kubeSchedulerRules): { defaultRules+: { groups+: { 'kube-scheduler.rules'+: kubeSchedulerRules } } },
      withKubeStateMetrics(kubeStateMetrics): { defaultRules+: { groups+: { 'kube-state-metrics': kubeStateMetrics } } },
      // **Note:** This function merges passed data with existing values
      withKubeStateMetricsMixin(kubeStateMetrics): { defaultRules+: { groups+: { 'kube-state-metrics'+: kubeStateMetrics } } },
      withKubeletRules(kubeletRules): { defaultRules+: { groups+: { 'kubelet.rules': kubeletRules } } },
      // **Note:** This function merges passed data with existing values
      withKubeletRulesMixin(kubeletRules): { defaultRules+: { groups+: { 'kubelet.rules'+: kubeletRules } } },
      withKubernetesApps(kubernetesApps): { defaultRules+: { groups+: { 'kubernetes-apps': kubernetesApps } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesAppsMixin(kubernetesApps): { defaultRules+: { groups+: { 'kubernetes-apps'+: kubernetesApps } } },
      withKubernetesResources(kubernetesResources): { defaultRules+: { groups+: { 'kubernetes-resources': kubernetesResources } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesResourcesMixin(kubernetesResources): { defaultRules+: { groups+: { 'kubernetes-resources'+: kubernetesResources } } },
      withKubernetesStorage(kubernetesStorage): { defaultRules+: { groups+: { 'kubernetes-storage': kubernetesStorage } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesStorageMixin(kubernetesStorage): { defaultRules+: { groups+: { 'kubernetes-storage'+: kubernetesStorage } } },
      withKubernetesSystem(kubernetesSystem): { defaultRules+: { groups+: { 'kubernetes-system': kubernetesSystem } } },
      withKubernetesSystemApiserver(kubernetesSystemApiserver): { defaultRules+: { groups+: { 'kubernetes-system-apiserver': kubernetesSystemApiserver } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesSystemApiserverMixin(kubernetesSystemApiserver): { defaultRules+: { groups+: { 'kubernetes-system-apiserver'+: kubernetesSystemApiserver } } },
      withKubernetesSystemControllerManager(kubernetesSystemControllerManager): { defaultRules+: { groups+: { 'kubernetes-system-controller-manager': kubernetesSystemControllerManager } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesSystemControllerManagerMixin(kubernetesSystemControllerManager): { defaultRules+: { groups+: { 'kubernetes-system-controller-manager'+: kubernetesSystemControllerManager } } },
      withKubernetesSystemKubelet(kubernetesSystemKubelet): { defaultRules+: { groups+: { 'kubernetes-system-kubelet': kubernetesSystemKubelet } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesSystemKubeletMixin(kubernetesSystemKubelet): { defaultRules+: { groups+: { 'kubernetes-system-kubelet'+: kubernetesSystemKubelet } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesSystemMixin(kubernetesSystem): { defaultRules+: { groups+: { 'kubernetes-system'+: kubernetesSystem } } },
      withKubernetesSystemScheduler(kubernetesSystemScheduler): { defaultRules+: { groups+: { 'kubernetes-system-scheduler': kubernetesSystemScheduler } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesSystemSchedulerMixin(kubernetesSystemScheduler): { defaultRules+: { groups+: { 'kubernetes-system-scheduler'+: kubernetesSystemScheduler } } },
      withNodeExporter(nodeExporter): { defaultRules+: { groups+: { 'node-exporter': nodeExporter } } },
      // **Note:** This function merges passed data with existing values
      withNodeExporterMixin(nodeExporter): { defaultRules+: { groups+: { 'node-exporter'+: nodeExporter } } },
      withNodeExporterRules(nodeExporterRules): { defaultRules+: { groups+: { 'node-exporter.rules': nodeExporterRules } } },
      // **Note:** This function merges passed data with existing values
      withNodeExporterRulesMixin(nodeExporterRules): { defaultRules+: { groups+: { 'node-exporter.rules'+: nodeExporterRules } } },
      withNodeNetwork(nodeNetwork): { defaultRules+: { groups+: { 'node-network': nodeNetwork } } },
      // **Note:** This function merges passed data with existing values
      withNodeNetworkMixin(nodeNetwork): { defaultRules+: { groups+: { 'node-network'+: nodeNetwork } } },
      withNodeRules(nodeRules): { defaultRules+: { groups+: { 'node.rules': nodeRules } } },
      // **Note:** This function merges passed data with existing values
      withNodeRulesMixin(nodeRules): { defaultRules+: { groups+: { 'node.rules'+: nodeRules } } },
      withVmHealth(vmHealth): { defaultRules+: { groups+: { 'vm-health': vmHealth } } },
      // **Note:** This function merges passed data with existing values
      withVmHealthMixin(vmHealth): { defaultRules+: { groups+: { 'vm-health'+: vmHealth } } },
      withVmagent(vmagent): { defaultRules+: { groups+: { vmagent: vmagent } } },
      // **Note:** This function merges passed data with existing values
      withVmagentMixin(vmagent): { defaultRules+: { groups+: { vmagent+: vmagent } } },
      withVmalert(vmalert): { defaultRules+: { groups+: { vmalert: vmalert } } },
      // **Note:** This function merges passed data with existing values
      withVmalertMixin(vmalert): { defaultRules+: { groups+: { vmalert+: vmalert } } },
      withVmcluster(vmcluster): { defaultRules+: { groups+: { vmcluster: vmcluster } } },
      // **Note:** This function merges passed data with existing values
      withVmclusterMixin(vmcluster): { defaultRules+: { groups+: { vmcluster+: vmcluster } } },
      withVmoperator(vmoperator): { defaultRules+: { groups+: { vmoperator: vmoperator } } },
      // **Note:** This function merges passed data with existing values
      withVmoperatorMixin(vmoperator): { defaultRules+: { groups+: { vmoperator+: vmoperator } } },
      withVmsingle(vmsingle): { defaultRules+: { groups+: { vmsingle: vmsingle } } },
      // **Note:** This function merges passed data with existing values
      withVmsingleMixin(vmsingle): { defaultRules+: { groups+: { vmsingle+: vmsingle } } },
    },
    // Transforms each element using the function f.
    mapExtraGroupByLabels(f): { defaultRules+: { extraGroupByLabels: std.map(f, super.extraGroupByLabels) } },
    // Common properties for VMRules recording rules
    recording: {
      spec: {
        // Additional annotations for VMRule recording rules
        withAnnotations(annotations): { defaultRules+: { recording+: { spec+: { annotations: annotations } } } },
        // Additional annotations for VMRule recording rules
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { defaultRules+: { recording+: { spec+: { annotations+: annotations } } } },
        // Additional labels for VMRule recording rules
        withLabels(labels): { defaultRules+: { recording+: { spec+: { labels: labels } } } },
        // Additional labels for VMRule recording rules
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { defaultRules+: { recording+: { spec+: { labels+: labels } } } },
      },
      withSpec(spec): { defaultRules+: { recording+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { defaultRules+: { recording+: { spec+: spec } } },
    },
    // Common properties for all VMRules
    rule: {
      spec: {
        // Additional annotations for all VMRules
        withAnnotations(annotations): { defaultRules+: { rule+: { spec+: { annotations: annotations } } } },
        // Additional annotations for all VMRules
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { defaultRules+: { rule+: { spec+: { annotations+: annotations } } } },
        // Additional labels for all VMRules
        withLabels(labels): { defaultRules+: { rule+: { spec+: { labels: labels } } } },
        // Additional labels for all VMRules
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { defaultRules+: { rule+: { spec+: { labels+: labels } } } },
      },
      withSpec(spec): { defaultRules+: { rule+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { defaultRules+: { rule+: { spec+: spec } } },
    },
    // Rule sources. Set enabled: false on any entry to disable it. Add new keys to extend.
    sources: {
      alertmanager: {
        // Default: `"{{ .Values.alertmanager.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { alertmanager+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/prometheus-operator/kube-prometheus/main/manifests/alertmanager-prometheusRule.yaml"`
        withUrl(url): { defaultRules+: { sources+: { alertmanager+: { url: url } } } },
      },
      etcd: {
        // Default: `"{{ .Values.kubeEtcd.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { etcd+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/monitoring-mixins/website/master/assets/etcd/alerts.yaml"`
        withUrl(url): { defaultRules+: { sources+: { etcd+: { url: url } } } },
      },
      kubeStateMetrics: {
        // Default: `"{{ index .Values \"kube-state-metrics\" \"enabled\" }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { 'kube-state-metrics'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/prometheus-operator/kube-prometheus/main/manifests/kubeStateMetrics-prometheusRule.ya...`
        withUrl(url): { defaultRules+: { sources+: { 'kube-state-metrics'+: { url: url } } } },
      },
      kubernetes: {
        // Default: `"https://raw.githubusercontent.com/prometheus-operator/kube-prometheus/main/manifests/kubePrometheus-prometheusRule.yaml...`
        withUrl(url): { defaultRules+: { sources+: { kubernetes+: { url: url } } } },
      },
      kubernetesControlPlane: {
        // Default: `"https://raw.githubusercontent.com/prometheus-operator/kube-prometheus/main/manifests/kubernetesControlPlane-prometheusR...`
        withUrl(url): { defaultRules+: { sources+: { 'kubernetes-control-plane'+: { url: url } } } },
      },
      nodeExporter: {
        // Default: `"{{ index .Values \"prometheus-node-exporter\" \"enabled\" }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { 'node-exporter'+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/prometheus-operator/kube-prometheus/main/manifests/nodeExporter-prometheusRule.yaml"`
        withUrl(url): { defaultRules+: { sources+: { 'node-exporter'+: { url: url } } } },
      },
      victorialogs: {
        // Default: `"{{ or .Values.vlsingle.enabled .Values.vlcluster.enabled .Values.vldistributed.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { victorialogs+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaLogs/master/deployment/docker/rules/alerts-vlogs.yml"`
        withUrl(url): { defaultRules+: { sources+: { victorialogs+: { url: url } } } },
      },
      victoriatraces: {
        // Default: `"{{ or .Values.vtsingle.enabled .Values.vtcluster.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { victoriatraces+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaTraces/master/deployment/docker/rules/alerts-vtraces.yml"`
        withUrl(url): { defaultRules+: { sources+: { victoriatraces+: { url: url } } } },
      },
      vlagent: {
        // Default: `"{{ .Values.vlagent.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vlagent+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaLogs/master/deployment/docker/rules/alerts-vlagent.yml"`
        withUrl(url): { defaultRules+: { sources+: { vlagent+: { url: url } } } },
      },
      vlhealth: {
        // Default: `"{{ or .Values.vlsingle.enabled .Values.vlcluster.enabled .Values.vldistributed.enabled .Values.vlagent.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vlhealth+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaLogs/master/deployment/docker/rules/alerts-health.yml"`
        withUrl(url): { defaultRules+: { sources+: { vlhealth+: { url: url } } } },
      },
      vmagent: {
        // Default: `"{{ .Values.vmagent.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vmagent+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/deployment/docker/rules/alerts-vmagent.yml"`
        withUrl(url): { defaultRules+: { sources+: { vmagent+: { url: url } } } },
      },
      vmalert: {
        // Default: `"{{ .Values.vmalert.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vmalert+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/deployment/docker/rules/alerts-vmalert.yml"`
        withUrl(url): { defaultRules+: { sources+: { vmalert+: { url: url } } } },
      },
      vmcluster: {
        // Default: `"{{ .Values.vmcluster.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vmcluster+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/deployment/docker/rules/alerts-cluster.yml"`
        withUrl(url): { defaultRules+: { sources+: { vmcluster+: { url: url } } } },
      },
      vmhealth: {
        // Default: `"{{ or .Values.vmsingle.enabled .Values.vmcluster.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vmhealth+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/deployment/docker/rules/alerts-health.yml"`
        withUrl(url): { defaultRules+: { sources+: { vmhealth+: { url: url } } } },
      },
      vmoperator: {
        // Default: `"{{ index .Values \"victoria-metrics-operator\" \"enabled\" }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vmoperator+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/operator/master/config/alerting/vmoperator-rules.yaml"`
        withUrl(url): { defaultRules+: { sources+: { vmoperator+: { url: url } } } },
      },
      vmsingle: {
        // Default: `"{{ .Values.vmsingle.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vmsingle+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaMetrics/master/deployment/docker/rules/alerts-single-node.yml...`
        withUrl(url): { defaultRules+: { sources+: { vmsingle+: { url: url } } } },
      },
      vthealth: {
        // Default: `"{{ or .Values.vtsingle.enabled .Values.vtcluster.enabled }}"`
        withEnabled(enabled): { defaultRules+: { sources+: { vthealth+: { enabled: enabled } } } },
        // Default: `"https://raw.githubusercontent.com/VictoriaMetrics/VictoriaTraces/master/deployment/docker/rules/alerts-health.yml"`
        withUrl(url): { defaultRules+: { sources+: { vthealth+: { url: url } } } },
      },
      withAlertmanager(alertmanager): { defaultRules+: { sources+: { alertmanager: alertmanager } } },
      // **Note:** This function merges passed data with existing values
      withAlertmanagerMixin(alertmanager): { defaultRules+: { sources+: { alertmanager+: alertmanager } } },
      withEtcd(etcd): { defaultRules+: { sources+: { etcd: etcd } } },
      // **Note:** This function merges passed data with existing values
      withEtcdMixin(etcd): { defaultRules+: { sources+: { etcd+: etcd } } },
      withKubeStateMetrics(kubeStateMetrics): { defaultRules+: { sources+: { 'kube-state-metrics': kubeStateMetrics } } },
      // **Note:** This function merges passed data with existing values
      withKubeStateMetricsMixin(kubeStateMetrics): { defaultRules+: { sources+: { 'kube-state-metrics'+: kubeStateMetrics } } },
      withKubernetes(kubernetes): { defaultRules+: { sources+: { kubernetes: kubernetes } } },
      withKubernetesControlPlane(kubernetesControlPlane): { defaultRules+: { sources+: { 'kubernetes-control-plane': kubernetesControlPlane } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesControlPlaneMixin(kubernetesControlPlane): { defaultRules+: { sources+: { 'kubernetes-control-plane'+: kubernetesControlPlane } } },
      // **Note:** This function merges passed data with existing values
      withKubernetesMixin(kubernetes): { defaultRules+: { sources+: { kubernetes+: kubernetes } } },
      withNodeExporter(nodeExporter): { defaultRules+: { sources+: { 'node-exporter': nodeExporter } } },
      // **Note:** This function merges passed data with existing values
      withNodeExporterMixin(nodeExporter): { defaultRules+: { sources+: { 'node-exporter'+: nodeExporter } } },
      withVictorialogs(victorialogs): { defaultRules+: { sources+: { victorialogs: victorialogs } } },
      // **Note:** This function merges passed data with existing values
      withVictorialogsMixin(victorialogs): { defaultRules+: { sources+: { victorialogs+: victorialogs } } },
      withVictoriatraces(victoriatraces): { defaultRules+: { sources+: { victoriatraces: victoriatraces } } },
      // **Note:** This function merges passed data with existing values
      withVictoriatracesMixin(victoriatraces): { defaultRules+: { sources+: { victoriatraces+: victoriatraces } } },
      withVlagent(vlagent): { defaultRules+: { sources+: { vlagent: vlagent } } },
      // **Note:** This function merges passed data with existing values
      withVlagentMixin(vlagent): { defaultRules+: { sources+: { vlagent+: vlagent } } },
      withVlhealth(vlhealth): { defaultRules+: { sources+: { vlhealth: vlhealth } } },
      // **Note:** This function merges passed data with existing values
      withVlhealthMixin(vlhealth): { defaultRules+: { sources+: { vlhealth+: vlhealth } } },
      withVmagent(vmagent): { defaultRules+: { sources+: { vmagent: vmagent } } },
      // **Note:** This function merges passed data with existing values
      withVmagentMixin(vmagent): { defaultRules+: { sources+: { vmagent+: vmagent } } },
      withVmalert(vmalert): { defaultRules+: { sources+: { vmalert: vmalert } } },
      // **Note:** This function merges passed data with existing values
      withVmalertMixin(vmalert): { defaultRules+: { sources+: { vmalert+: vmalert } } },
      withVmcluster(vmcluster): { defaultRules+: { sources+: { vmcluster: vmcluster } } },
      // **Note:** This function merges passed data with existing values
      withVmclusterMixin(vmcluster): { defaultRules+: { sources+: { vmcluster+: vmcluster } } },
      withVmhealth(vmhealth): { defaultRules+: { sources+: { vmhealth: vmhealth } } },
      // **Note:** This function merges passed data with existing values
      withVmhealthMixin(vmhealth): { defaultRules+: { sources+: { vmhealth+: vmhealth } } },
      withVmoperator(vmoperator): { defaultRules+: { sources+: { vmoperator: vmoperator } } },
      // **Note:** This function merges passed data with existing values
      withVmoperatorMixin(vmoperator): { defaultRules+: { sources+: { vmoperator+: vmoperator } } },
      withVmsingle(vmsingle): { defaultRules+: { sources+: { vmsingle: vmsingle } } },
      // **Note:** This function merges passed data with existing values
      withVmsingleMixin(vmsingle): { defaultRules+: { sources+: { vmsingle+: vmsingle } } },
      withVthealth(vthealth): { defaultRules+: { sources+: { vthealth: vthealth } } },
      // **Note:** This function merges passed data with existing values
      withVthealthMixin(vthealth): { defaultRules+: { sources+: { vthealth+: vthealth } } },
    },
    // Common properties for VMRules alerts
    withAlerting(alerting): { defaultRules+: { alerting: alerting } },
    // Common properties for VMRules alerts
    //
    // **Note:** This function merges passed data with existing values
    withAlertingMixin(alerting): { defaultRules+: { alerting+: alerting } },
    // Annotations for default rules, merged over `global.extraAnnotations`
    withAnnotations(annotations): { defaultRules+: { annotations: annotations } },
    // Annotations for default rules, merged over `global.extraAnnotations`
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { defaultRules+: { annotations+: annotations } },
    // Default: `true`
    withEnabled(enabled): { defaultRules+: { enabled: enabled } },
    // Labels, which are used for grouping results of the queries. Note that these labels are joined with `.Values.global.clusterLabel`
    withExtraGroupByLabels(extraGroupByLabels): { defaultRules+: { extraGroupByLabels: if std.isArray(v=extraGroupByLabels) then extraGroupByLabels else [extraGroupByLabels] } },
    // Labels, which are used for grouping results of the queries. Note that these labels are joined with `.Values.global.clusterLabel`
    //
    // **Note:** This function appends passed data to existing values
    withExtraGroupByLabelsMixin(extraGroupByLabels): { defaultRules+: { extraGroupByLabels+: if std.isArray(v=extraGroupByLabels) then extraGroupByLabels else [extraGroupByLabels] } },
    // Common properties for VMRule groups
    withGroup(group): { defaultRules+: { group: group } },
    // Common properties for VMRule groups
    //
    // **Note:** This function merges passed data with existing values
    withGroupMixin(group): { defaultRules+: { group+: group } },
    // Rule group properties. Keys must match upstream group names exactly. `enabled` may be a template expression (e.g. `{{ .Values.kubeScheduler.enabled }}`), rendered before use.
    withGroups(groups): { defaultRules+: { groups: groups } },
    // Rule group properties. Keys must match upstream group names exactly. `enabled` may be a template expression (e.g. `{{ .Values.kubeScheduler.enabled }}`), rendered before use.
    //
    // **Note:** This function merges passed data with existing values
    withGroupsMixin(groups): { defaultRules+: { groups+: groups } },
    // Deprecated: use labelRewrites instead (e.g. `labelRewrites.namespace: {match: <job>, value: <value>}`). Inject namespace=~"<value>" filter into metric selectors for metrics scraped by the given job. Merged with per-group jobNamespaces (per-group wins on conflict). Only use for jobs whose metrics are always namespace-scoped.
    withJobNamespaces(jobNamespaces): { defaultRules+: { jobNamespaces: jobNamespaces } },
    // Deprecated: use labelRewrites instead (e.g. `labelRewrites.namespace: {match: <job>, value: <value>}`). Inject namespace=~"<value>" filter into metric selectors for metrics scraped by the given job. Merged with per-group jobNamespaces (per-group wins on conflict). Only use for jobs whose metrics are always namespace-scoped.
    //
    // **Note:** This function merges passed data with existing values
    withJobNamespacesMixin(jobNamespaces): { defaultRules+: { jobNamespaces+: jobNamespaces } },
    // Each entry rewrites label `name` (defaults to the map key) to `value` (a regexp) for selectors whose job is `match`. `value` may be a template expression, rendered before use. Merged with per-group labelRewrites by key (per-group wins on conflict).
    withLabelRewrites(labelRewrites): { defaultRules+: { labelRewrites: labelRewrites } },
    // Each entry rewrites label `name` (defaults to the map key) to `value` (a regexp) for selectors whose job is `match`. `value` may be a template expression, rendered before use. Merged with per-group labelRewrites by key (per-group wins on conflict).
    //
    // **Note:** This function merges passed data with existing values
    withLabelRewritesMixin(labelRewrites): { defaultRules+: { labelRewrites+: labelRewrites } },
    // Labels for default rules, merged over `global.extraLabels`
    withLabels(labels): { defaultRules+: { labels: labels } },
    // Labels for default rules, merged over `global.extraLabels`
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { defaultRules+: { labels+: labels } },
    // Common properties for VMRules recording rules
    withRecording(recording): { defaultRules+: { recording: recording } },
    // Common properties for VMRules recording rules
    //
    // **Note:** This function merges passed data with existing values
    withRecordingMixin(recording): { defaultRules+: { recording+: recording } },
    // Common properties for all VMRules
    withRule(rule): { defaultRules+: { rule: rule } },
    // Common properties for all VMRules
    //
    // **Note:** This function merges passed data with existing values
    withRuleMixin(rule): { defaultRules+: { rule+: rule } },
    // Per rule properties
    withRules(rules): { defaultRules+: { rules: rules } },
    // Per rule properties
    //
    // **Note:** This function merges passed data with existing values
    withRulesMixin(rules): { defaultRules+: { rules+: rules } },
    // Runbook url prefix for default rules
    //
    // Default: `"https://runbooks.prometheus-operator.dev/runbooks"`
    withRunbookUrl(runbookUrl): { defaultRules+: { runbookUrl: runbookUrl } },
    // Rule sources. Set enabled: false on any entry to disable it. Add new keys to extend.
    withSources(sources): { defaultRules+: { sources: sources } },
    // Rule sources. Set enabled: false on any entry to disable it. Add new keys to extend.
    //
    // **Note:** This function merges passed data with existing values
    withSourcesMixin(sources): { defaultRules+: { sources+: sources } },
  },
  defaultScrapeService: {
    // Default: `"kube-system"`
    withNamespace(namespace): { defaultScrapeService+: { namespace: namespace } },
  },
  external: {
    grafana: {
      // External Grafana datasource name
      //
      // Default: `"VictoriaMetrics"`
      withDatasource(datasource): { external+: { grafana+: { datasource: datasource } } },
      // External Grafana host
      //
      // Default: `""`
      withHost(host): { external+: { grafana+: { host: host } } },
    },
    // External VL read and write URLs
    vl: {
      read: {
        // Default: `""`
        withUrl(url): { external+: { vl+: { read+: { url: url } } } },
      },
      withRead(read): { external+: { vl+: { read: read } } },
      // **Note:** This function merges passed data with existing values
      withReadMixin(read): { external+: { vl+: { read+: read } } },
      withWrite(write): { external+: { vl+: { write: write } } },
      // **Note:** This function merges passed data with existing values
      withWriteMixin(write): { external+: { vl+: { write+: write } } },
      write: {
        // Default: `""`
        withUrl(url): { external+: { vl+: { write+: { url: url } } } },
      },
    },
    // External VM read and write URLs
    vm: {
      read: {
        // Default: `""`
        withUrl(url): { external+: { vm+: { read+: { url: url } } } },
      },
      withRead(read): { external+: { vm+: { read: read } } },
      // **Note:** This function merges passed data with existing values
      withReadMixin(read): { external+: { vm+: { read+: read } } },
      withWrite(write): { external+: { vm+: { write: write } } },
      // **Note:** This function merges passed data with existing values
      withWriteMixin(write): { external+: { vm+: { write+: write } } },
      write: {
        // Default: `""`
        withUrl(url): { external+: { vm+: { write+: { url: url } } } },
      },
    },
    // External VT read and write URLs
    vt: {
      read: {
        // Default: `""`
        withUrl(url): { external+: { vt+: { read+: { url: url } } } },
      },
      withRead(read): { external+: { vt+: { read: read } } },
      // **Note:** This function merges passed data with existing values
      withReadMixin(read): { external+: { vt+: { read+: read } } },
      withWrite(write): { external+: { vt+: { write: write } } },
      // **Note:** This function merges passed data with existing values
      withWriteMixin(write): { external+: { vt+: { write+: write } } },
      write: {
        // Default: `""`
        withUrl(url): { external+: { vt+: { write+: { url: url } } } },
      },
    },
    withGrafana(grafana): { external+: { grafana: grafana } },
    // **Note:** This function merges passed data with existing values
    withGrafanaMixin(grafana): { external+: { grafana+: grafana } },
    // External VL read and write URLs
    withVl(vl): { external+: { vl: vl } },
    // External VL read and write URLs
    //
    // **Note:** This function merges passed data with existing values
    withVlMixin(vl): { external+: { vl+: vl } },
    // External VM read and write URLs
    withVm(vm): { external+: { vm: vm } },
    // External VM read and write URLs
    //
    // **Note:** This function merges passed data with existing values
    withVmMixin(vm): { external+: { vm+: vm } },
    // External VT read and write URLs
    withVt(vt): { external+: { vt: vt } },
    // External VT read and write URLs
    //
    // **Note:** This function merges passed data with existing values
    withVtMixin(vt): { external+: { vt+: vt } },
  },
  global: {
    cluster: {
      // K8s cluster domain suffix, uses for building storage pods' FQDN. Details are [here](https://kubernetes.io/docs/tasks/administer-cluster/dns-custom-nameservers/)
      //
      // Default: `"cluster.local."`
      withDnsDomain(dnsDomain): { global+: { cluster+: { dnsDomain: dnsDomain } } },
    },
    // Global license configuration
    license: {
      // Default: `false`
      withAcceptEULA(acceptEULA): { global+: { license+: { acceptEULA: acceptEULA } } },
      // Default: `""`
      withKey(key): { global+: { license+: { key: key } } },
      withKeyRef(keyRef): { global+: { license+: { keyRef: keyRef } } },
      // **Note:** This function merges passed data with existing values
      withKeyRefMixin(keyRef): { global+: { license+: { keyRef+: keyRef } } },
    },
    // Default component versions. Propagated automatically (as a global value) to the embedded operator chart's own `global.versions`, which it uses to populate its default-version env vars, so that CRs created outside this chart (no explicit spec.image.tag) get the same version this chart deploys. Keep in sync with the corresponding renovate-tracked tags/appVersion below.
    versions: {
      // Default: `"v0.35.0"`
      withAlertmanager(alertmanager): { global+: { versions+: { alertmanager: alertmanager } } },
      // Default: `"v1.34.1"`
      withAnomaly(anomaly): { global+: { versions+: { anomaly: anomaly } } },
      // Default: `"v1.57.0"`
      withLogs(logs): { global+: { versions+: { logs: logs } } },
      // Default: `"v1.159.0"`
      withMetrics(metrics): { global+: { versions+: { metrics: metrics } } },
      // Default: `"v0.13.0"`
      withTraces(traces): { global+: { versions+: { traces: traces } } },
    },
    withCluster(cluster): { global+: { cluster: cluster } },
    // Cluster label to use for dashboards and rules
    //
    // Default: `"cluster"`
    withClusterLabel(clusterLabel): { global+: { clusterLabel: clusterLabel } },
    // **Note:** This function merges passed data with existing values
    withClusterMixin(cluster): { global+: { cluster+: cluster } },
    // Annotations passed to the operator (`VM_COMMON_ANNOTATIONS`), which adds them to every resource it creates from VM CRs. Also added to dashboards and rules created by the sync-job. Not applied to bundled subcharts
    withExtraAnnotations(extraAnnotations): { global+: { extraAnnotations: extraAnnotations } },
    // Annotations passed to the operator (`VM_COMMON_ANNOTATIONS`), which adds them to every resource it creates from VM CRs. Also added to dashboards and rules created by the sync-job. Not applied to bundled subcharts
    //
    // **Note:** This function merges passed data with existing values
    withExtraAnnotationsMixin(extraAnnotations): { global+: { extraAnnotations+: extraAnnotations } },
    // Labels added to resources templated by this chart and the embedded operator chart, and to dashboards and rules created by the sync-job. Also passed to the operator (`VM_COMMON_LABELS`), which adds them to every resource it creates from VM CRs. Not applied to CRDs, `extraObjects` and bundled subcharts, use `grafana.extraLabels`, `kube-state-metrics.customLabels` and `prometheus-node-exporter.commonLabels` for the latter
    withExtraLabels(extraLabels): { global+: { extraLabels: extraLabels } },
    // Labels added to resources templated by this chart and the embedded operator chart, and to dashboards and rules created by the sync-job. Also passed to the operator (`VM_COMMON_LABELS`), which adds them to every resource it creates from VM CRs. Not applied to CRDs, `extraObjects` and bundled subcharts, use `grafana.extraLabels`, `kube-state-metrics.customLabels` and `prometheus-node-exporter.commonLabels` for the latter
    //
    // **Note:** This function merges passed data with existing values
    withExtraLabelsMixin(extraLabels): { global+: { extraLabels+: extraLabels } },
    // Global license configuration
    withLicense(license): { global+: { license: license } },
    // Global license configuration
    //
    // **Note:** This function merges passed data with existing values
    withLicenseMixin(license): { global+: { license+: license } },
    // Default component versions. Propagated automatically (as a global value) to the embedded operator chart's own `global.versions`, which it uses to populate its default-version env vars, so that CRs created outside this chart (no explicit spec.image.tag) get the same version this chart deploys. Keep in sync with the corresponding renovate-tracked tags/appVersion below.
    withVersions(versions): { global+: { versions: versions } },
    // Default component versions. Propagated automatically (as a global value) to the embedded operator chart's own `global.versions`, which it uses to populate its default-version env vars, so that CRs created outside this chart (no explicit spec.image.tag) get the same version this chart deploys. Keep in sync with the corresponding renovate-tracked tags/appVersion below.
    //
    // **Note:** This function merges passed data with existing values
    withVersionsMixin(versions): { global+: { versions+: versions } },
  },
  // Grafana dependency chart configuration. For possible values refer [here](https://github.com/grafana-community/helm-charts/tree/main/charts/grafana#configuration)
  grafana: {
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { grafana+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { grafana+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { grafana+: { ingress+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { grafana+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { grafana+: { ingress+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { grafana+: { ingress+: { enabled: enabled } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      withExtraPaths(extraPaths): { grafana+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { grafana+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      withHosts(hosts): { grafana+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { grafana+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withLabels(labels): { grafana+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { grafana+: { ingress+: { labels+: labels } } },
      // Default: `"/"`
      withPath(path): { grafana+: { ingress+: { path: path } } },
      // Default: `"Prefix"`
      withPathType(pathType): { grafana+: { ingress+: { pathType: pathType } } },
      withTls(tls): { grafana+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { grafana+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    sidecar: {
      dashboards: {
        provider: {
          // Default: `"default"`
          withName(name): { grafana+: { sidecar+: { dashboards+: { provider+: { name: name } } } } },
          // Default: `1`
          withOrgid(orgid): { grafana+: { sidecar+: { dashboards+: { provider+: { orgid: orgid } } } } },
        },
        // Default: `"default"`
        withDefaultFolderName(defaultFolderName): { grafana+: { sidecar+: { dashboards+: { defaultFolderName: defaultFolderName } } } },
        // Default: `true`
        withEnabled(enabled): { grafana+: { sidecar+: { dashboards+: { enabled: enabled } } } },
        // Default: `"/var/lib/grafana/dashboards"`
        withFolder(folder): { grafana+: { sidecar+: { dashboards+: { folder: folder } } } },
        // Default: `"grafana_dashboard"`
        withLabel(label): { grafana+: { sidecar+: { dashboards+: { label: label } } } },
        // Default: `"1"`
        withLabelValue(labelValue): { grafana+: { sidecar+: { dashboards+: { labelValue: labelValue } } } },
        // Default: `false`
        withMulticluster(multicluster): { grafana+: { sidecar+: { dashboards+: { multicluster: multicluster } } } },
        withProvider(provider): { grafana+: { sidecar+: { dashboards+: { provider: provider } } } },
        // **Note:** This function merges passed data with existing values
        withProviderMixin(provider): { grafana+: { sidecar+: { dashboards+: { provider+: provider } } } },
      },
      datasources: {
        // Default: `true`
        withEnabled(enabled): { grafana+: { sidecar+: { datasources+: { enabled: enabled } } } },
        // Default: `"grafana_datasource"`
        withLabel(label): { grafana+: { sidecar+: { datasources+: { label: label } } } },
        // Default: `"1"`
        withLabelValue(labelValue): { grafana+: { sidecar+: { datasources+: { labelValue: labelValue } } } },
      },
      withDashboards(dashboards): { grafana+: { sidecar+: { dashboards: dashboards } } },
      // **Note:** This function merges passed data with existing values
      withDashboardsMixin(dashboards): { grafana+: { sidecar+: { dashboards+: dashboards } } },
      withDatasources(datasources): { grafana+: { sidecar+: { datasources: datasources } } },
      // **Note:** This function merges passed data with existing values
      withDatasourcesMixin(datasources): { grafana+: { sidecar+: { datasources+: datasources } } },
    },
    // Grafana VM scrape config
    vmScrape: {
      // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Grafana
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          // Default: `"{{ .Values.grafana.service.portName }}"`
          withPort(port): { port: port },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { grafana+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        selector: {
          matchLabels: {
            // Default: `"{{ include \"grafana.name\" .Subcharts.grafana }}"`
            withAppKubernetesIoName(appKubernetesIoName): { grafana+: { vmScrape+: { spec+: { selector+: { matchLabels+: { 'app.kubernetes.io/name': appKubernetesIoName } } } } } },
          },
          withMatchLabels(matchLabels): { grafana+: { vmScrape+: { spec+: { selector+: { matchLabels: matchLabels } } } } },
          // **Note:** This function merges passed data with existing values
          withMatchLabelsMixin(matchLabels): { grafana+: { vmScrape+: { spec+: { selector+: { matchLabels+: matchLabels } } } } },
        },
        withEndpoints(endpoints): { grafana+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { grafana+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        withSelector(selector): { grafana+: { vmScrape+: { spec+: { selector: selector } } } },
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { grafana+: { vmScrape+: { spec+: { selector+: selector } } } },
      },
      // Default: `true`
      withEnabled(enabled): { grafana+: { vmScrape+: { enabled: enabled } } },
      // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Grafana
      withSpec(spec): { grafana+: { vmScrape+: { spec: spec } } },
      // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Grafana
      //
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { grafana+: { vmScrape+: { spec+: spec } } },
    },
    // Default: `true`
    withEnabled(enabled): { grafana+: { enabled: enabled } },
    // Create datasource configmap even if grafana deployment has been disabled
    //
    // Default: `false`
    withForceDeployDatasource(forceDeployDatasource): { grafana+: { forceDeployDatasource: forceDeployDatasource } },
    withIngress(ingress): { grafana+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { grafana+: { ingress+: ingress } },
    withSidecar(sidecar): { grafana+: { sidecar: sidecar } },
    // **Note:** This function merges passed data with existing values
    withSidecarMixin(sidecar): { grafana+: { sidecar+: sidecar } },
    // Grafana VM scrape config
    withVmScrape(vmScrape): { grafana+: { vmScrape: vmScrape } },
    // Grafana VM scrape config
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { grafana+: { vmScrape+: vmScrape } },
  },
  internal: {
    vmauth: {
      // (object) Spec for internal VMAuth CRD used as a vmalert datasource proxy. If `unauthorizedUserAccessSpec.url_map`, `.url_prefix` and `.targetRefs` are all left unset, the chart automatically routes `/select/logsql/.*` to vlsingle/vlcluster (or `external.vl.read`) and everything else to vmsingle/vmcluster (or `external.vm.read`) using `targetRefs` with `crd` references. Set `url_map`, `url_prefix` or `targetRefs` explicitly to take full control of routing instead. It's possible to use given below predefined variables in a custom spec: * `{{ .vm.read }}` - parsed vmselect, vmsingle or external.vm.read URL * `{{ .vl.read }}` - parsed vlselect, vlsingle or external.vl.read URL * `{{ .vt.read }}` - parsed vtselect, vtsingle or external.vt.read URL
      spec: {
        // Default: `"8427"`
        withPort(port): { internal+: { vmauth+: { spec+: { port: port } } } },
      },
      // name is a template for the internal VMAuth CR used for vmalert datasource routing
      //
      // Default: `"{{ .fullname }}-internal"`
      withName(name): { internal+: { vmauth+: { name: name } } },
      // (object) Spec for internal VMAuth CRD used as a vmalert datasource proxy. If `unauthorizedUserAccessSpec.url_map`, `.url_prefix` and `.targetRefs` are all left unset, the chart automatically routes `/select/logsql/.*` to vlsingle/vlcluster (or `external.vl.read`) and everything else to vmsingle/vmcluster (or `external.vm.read`) using `targetRefs` with `crd` references. Set `url_map`, `url_prefix` or `targetRefs` explicitly to take full control of routing instead. It's possible to use given below predefined variables in a custom spec: * `{{ .vm.read }}` - parsed vmselect, vmsingle or external.vm.read URL * `{{ .vl.read }}` - parsed vlselect, vlsingle or external.vl.read URL * `{{ .vt.read }}` - parsed vtselect, vtsingle or external.vt.read URL
      withSpec(spec): { internal+: { vmauth+: { spec: spec } } },
      // (object) Spec for internal VMAuth CRD used as a vmalert datasource proxy. If `unauthorizedUserAccessSpec.url_map`, `.url_prefix` and `.targetRefs` are all left unset, the chart automatically routes `/select/logsql/.*` to vlsingle/vlcluster (or `external.vl.read`) and everything else to vmsingle/vmcluster (or `external.vm.read`) using `targetRefs` with `crd` references. Set `url_map`, `url_prefix` or `targetRefs` explicitly to take full control of routing instead. It's possible to use given below predefined variables in a custom spec: * `{{ .vm.read }}` - parsed vmselect, vmsingle or external.vm.read URL * `{{ .vl.read }}` - parsed vlselect, vlsingle or external.vl.read URL * `{{ .vt.read }}` - parsed vtselect, vtsingle or external.vt.read URL
      //
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { internal+: { vmauth+: { spec+: spec } } },
    },
    withVmauth(vmauth): { internal+: { vmauth: vmauth } },
    // **Note:** This function merges passed data with existing values
    withVmauthMixin(vmauth): { internal+: { vmauth+: vmauth } },
  },
  kubeApiServer: {
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    vmScrape: {
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          tlsConfig: {
            // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/ca.crt"`
            withCaFile(caFile): { tlsConfig+: { caFile: caFile } },
            // Default: `"kubernetes"`
            withServerName(serverName): { tlsConfig+: { serverName: serverName } },
          },
          // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/token"`
          withBearerTokenFile(bearerTokenFile): { bearerTokenFile: bearerTokenFile },
          // Default: `"https"`
          withPort(port): { port: port },
          // Default: `"https"`
          withScheme(scheme): { scheme: scheme },
          withTlsConfig(tlsConfig): { tlsConfig: tlsConfig },
          // **Note:** This function merges passed data with existing values
          withTlsConfigMixin(tlsConfig): { tlsConfig+: tlsConfig },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { kubeApiServer+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        namespaceSelector: {
          // Transforms each element using the function f.
          mapMatchNames(f): { kubeApiServer+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: std.map(f, super.matchNames) } } } } },
          withMatchNames(matchNames): { kubeApiServer+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withMatchNamesMixin(matchNames): { kubeApiServer+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames+: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
        },
        selector: {
          matchLabels: {
            // Default: `"apiserver"`
            withComponent(component): { kubeApiServer+: { vmScrape+: { spec+: { selector+: { matchLabels+: { component: component } } } } } },
            // Default: `"kubernetes"`
            withProvider(provider): { kubeApiServer+: { vmScrape+: { spec+: { selector+: { matchLabels+: { provider: provider } } } } } },
          },
          withMatchLabels(matchLabels): { kubeApiServer+: { vmScrape+: { spec+: { selector+: { matchLabels: matchLabels } } } } },
          // **Note:** This function merges passed data with existing values
          withMatchLabelsMixin(matchLabels): { kubeApiServer+: { vmScrape+: { spec+: { selector+: { matchLabels+: matchLabels } } } } },
        },
        withEndpoints(endpoints): { kubeApiServer+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { kubeApiServer+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"component"`
        withJobLabel(jobLabel): { kubeApiServer+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withNamespaceSelector(namespaceSelector): { kubeApiServer+: { vmScrape+: { spec+: { namespaceSelector: namespaceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withNamespaceSelectorMixin(namespaceSelector): { kubeApiServer+: { vmScrape+: { spec+: { namespaceSelector+: namespaceSelector } } } },
        withSelector(selector): { kubeApiServer+: { vmScrape+: { spec+: { selector: selector } } } },
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { kubeApiServer+: { vmScrape+: { spec+: { selector+: selector } } } },
      },
      withSpec(spec): { kubeApiServer+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { kubeApiServer+: { vmScrape+: { spec+: spec } } },
    },
    // Enable Kube Api Server metrics scraping
    //
    // Default: `true`
    withEnabled(enabled): { kubeApiServer+: { enabled: enabled } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    withVmScrape(vmScrape): { kubeApiServer+: { vmScrape: vmScrape } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { kubeApiServer+: { vmScrape+: vmScrape } },
  },
  kubeControllerManager: {
    // Transforms each element using the function f.
    mapEndpoints(f): { kubeControllerManager+: { endpoints: std.map(f, super.endpoints) } },
    service: {
      // Kube controller manager service pod selector
      selector: {
        // Default: `"kube-controller-manager"`
        withComponent(component): { kubeControllerManager+: { service+: { selector+: { component: component } } } },
      },
      // Create service for kube controller manager metrics scraping
      //
      // Default: `true`
      withEnabled(enabled): { kubeControllerManager+: { service+: { enabled: enabled } } },
      // Kube controller manager service labels
      withLabels(labels): { kubeControllerManager+: { service+: { labels: labels } } },
      // Kube controller manager service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { kubeControllerManager+: { service+: { labels+: labels } } },
      // Kube controller manager service port
      //
      // Default: `10257`
      withPort(port): { kubeControllerManager+: { service+: { port: port } } },
      // Kube controller manager service pod selector
      withSelector(selector): { kubeControllerManager+: { service+: { selector: selector } } },
      // Kube controller manager service pod selector
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { kubeControllerManager+: { service+: { selector+: selector } } },
      // Kube controller manager service target port
      //
      // Default: `10257`
      withTargetPort(targetPort): { kubeControllerManager+: { service+: { targetPort: targetPort } } },
    },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    vmScrape: {
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          tlsConfig: {
            // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/ca.crt"`
            withCaFile(caFile): { tlsConfig+: { caFile: caFile } },
            // Default: `"kubernetes"`
            withServerName(serverName): { tlsConfig+: { serverName: serverName } },
          },
          // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/token"`
          withBearerTokenFile(bearerTokenFile): { bearerTokenFile: bearerTokenFile },
          // Default: `"http-metrics"`
          withPort(port): { port: port },
          // Default: `"https"`
          withScheme(scheme): { scheme: scheme },
          withTlsConfig(tlsConfig): { tlsConfig: tlsConfig },
          // **Note:** This function merges passed data with existing values
          withTlsConfigMixin(tlsConfig): { tlsConfig+: tlsConfig },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { kubeControllerManager+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        namespaceSelector: {
          // Transforms each element using the function f.
          mapMatchNames(f): { kubeControllerManager+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: std.map(f, super.matchNames) } } } } },
          withMatchNames(matchNames): { kubeControllerManager+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withMatchNamesMixin(matchNames): { kubeControllerManager+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames+: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
        },
        withEndpoints(endpoints): { kubeControllerManager+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { kubeControllerManager+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"app.kubernetes.io/component"`
        withJobLabel(jobLabel): { kubeControllerManager+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withNamespaceSelector(namespaceSelector): { kubeControllerManager+: { vmScrape+: { spec+: { namespaceSelector: namespaceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withNamespaceSelectorMixin(namespaceSelector): { kubeControllerManager+: { vmScrape+: { spec+: { namespaceSelector+: namespaceSelector } } } },
      },
      withSpec(spec): { kubeControllerManager+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { kubeControllerManager+: { vmScrape+: { spec+: spec } } },
    },
    // Enable kube controller manager metrics scraping
    //
    // Default: `true`
    withEnabled(enabled): { kubeControllerManager+: { enabled: enabled } },
    // If your kube controller manager is not deployed as a pod, specify IPs it can be found on
    withEndpoints(endpoints): { kubeControllerManager+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    // If your kube controller manager is not deployed as a pod, specify IPs it can be found on
    //
    // **Note:** This function appends passed data to existing values
    withEndpointsMixin(endpoints): { kubeControllerManager+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    withService(service): { kubeControllerManager+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { kubeControllerManager+: { service+: service } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    withVmScrape(vmScrape): { kubeControllerManager+: { vmScrape: vmScrape } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { kubeControllerManager+: { vmScrape+: vmScrape } },
  },
  kubeDns: {
    service: {
      // KubeDNS service ports
      ports: {
        dnsmasq: {
          // Default: `10054`
          withPort(port): { kubeDns+: { service+: { ports+: { dnsmasq+: { port: port } } } } },
          // Default: `10054`
          withTargetPort(targetPort): { kubeDns+: { service+: { ports+: { dnsmasq+: { targetPort: targetPort } } } } },
        },
        skydns: {
          // Default: `10055`
          withPort(port): { kubeDns+: { service+: { ports+: { skydns+: { port: port } } } } },
          // Default: `10055`
          withTargetPort(targetPort): { kubeDns+: { service+: { ports+: { skydns+: { targetPort: targetPort } } } } },
        },
        withDnsmasq(dnsmasq): { kubeDns+: { service+: { ports+: { dnsmasq: dnsmasq } } } },
        // **Note:** This function merges passed data with existing values
        withDnsmasqMixin(dnsmasq): { kubeDns+: { service+: { ports+: { dnsmasq+: dnsmasq } } } },
        withSkydns(skydns): { kubeDns+: { service+: { ports+: { skydns: skydns } } } },
        // **Note:** This function merges passed data with existing values
        withSkydnsMixin(skydns): { kubeDns+: { service+: { ports+: { skydns+: skydns } } } },
      },
      // KubeDNS service pods selector
      selector: {
        // Default: `"kube-dns"`
        withK8sApp(k8sApp): { kubeDns+: { service+: { selector+: { 'k8s-app': k8sApp } } } },
      },
      // Create Service for KubeDNS metrics
      //
      // Default: `false`
      withEnabled(enabled): { kubeDns+: { service+: { enabled: enabled } } },
      // KubeDNS service labels
      withLabels(labels): { kubeDns+: { service+: { labels: labels } } },
      // KubeDNS service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { kubeDns+: { service+: { labels+: labels } } },
      // KubeDNS service ports
      withPorts(ports): { kubeDns+: { service+: { ports: ports } } },
      // KubeDNS service ports
      //
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { kubeDns+: { service+: { ports+: ports } } },
      // KubeDNS service pods selector
      withSelector(selector): { kubeDns+: { service+: { selector: selector } } },
      // KubeDNS service pods selector
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { kubeDns+: { service+: { selector+: selector } } },
    },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    vmScrape: {
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          withBearerTokenFile(bearerTokenFile): { bearerTokenFile: bearerTokenFile },
          withPort(port): { port: port },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { kubeDns+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        namespaceSelector: {
          // Transforms each element using the function f.
          mapMatchNames(f): { kubeDns+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: std.map(f, super.matchNames) } } } } },
          withMatchNames(matchNames): { kubeDns+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withMatchNamesMixin(matchNames): { kubeDns+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames+: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
        },
        withEndpoints(endpoints): { kubeDns+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { kubeDns+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"app.kubernetes.io/component"`
        withJobLabel(jobLabel): { kubeDns+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withNamespaceSelector(namespaceSelector): { kubeDns+: { vmScrape+: { spec+: { namespaceSelector: namespaceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withNamespaceSelectorMixin(namespaceSelector): { kubeDns+: { vmScrape+: { spec+: { namespaceSelector+: namespaceSelector } } } },
      },
      withSpec(spec): { kubeDns+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { kubeDns+: { vmScrape+: { spec+: spec } } },
    },
    // Enabled KubeDNS metrics scraping
    //
    // Default: `false`
    withEnabled(enabled): { kubeDns+: { enabled: enabled } },
    withService(service): { kubeDns+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { kubeDns+: { service+: service } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    withVmScrape(vmScrape): { kubeDns+: { vmScrape: vmScrape } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { kubeDns+: { vmScrape+: vmScrape } },
  },
  kubeEtcd: {
    // Transforms each element using the function f.
    mapEndpoints(f): { kubeEtcd+: { endpoints: std.map(f, super.endpoints) } },
    service: {
      // ETCD service pods selector
      selector: {
        // Default: `"etcd"`
        withComponent(component): { kubeEtcd+: { service+: { selector+: { component: component } } } },
      },
      // Enable service for ETCD metrics scraping
      //
      // Default: `true`
      withEnabled(enabled): { kubeEtcd+: { service+: { enabled: enabled } } },
      // ETCD service labels
      withLabels(labels): { kubeEtcd+: { service+: { labels: labels } } },
      // ETCD service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { kubeEtcd+: { service+: { labels+: labels } } },
      // ETCD service port
      //
      // Default: `2379`
      withPort(port): { kubeEtcd+: { service+: { port: port } } },
      // ETCD service pods selector
      withSelector(selector): { kubeEtcd+: { service+: { selector: selector } } },
      // ETCD service pods selector
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { kubeEtcd+: { service+: { selector+: selector } } },
      // ETCD service target port
      //
      // Default: `2379`
      withTargetPort(targetPort): { kubeEtcd+: { service+: { targetPort: targetPort } } },
    },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    vmScrape: {
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          tlsConfig: {
            // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/ca.crt"`
            withCaFile(caFile): { tlsConfig+: { caFile: caFile } },
          },
          // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/token"`
          withBearerTokenFile(bearerTokenFile): { bearerTokenFile: bearerTokenFile },
          // Default: `"http-metrics"`
          withPort(port): { port: port },
          // Default: `"https"`
          withScheme(scheme): { scheme: scheme },
          withTlsConfig(tlsConfig): { tlsConfig: tlsConfig },
          // **Note:** This function merges passed data with existing values
          withTlsConfigMixin(tlsConfig): { tlsConfig+: tlsConfig },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { kubeEtcd+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        namespaceSelector: {
          // Transforms each element using the function f.
          mapMatchNames(f): { kubeEtcd+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: std.map(f, super.matchNames) } } } } },
          withMatchNames(matchNames): { kubeEtcd+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withMatchNamesMixin(matchNames): { kubeEtcd+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames+: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
        },
        withEndpoints(endpoints): { kubeEtcd+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { kubeEtcd+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"app.kubernetes.io/component"`
        withJobLabel(jobLabel): { kubeEtcd+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withNamespaceSelector(namespaceSelector): { kubeEtcd+: { vmScrape+: { spec+: { namespaceSelector: namespaceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withNamespaceSelectorMixin(namespaceSelector): { kubeEtcd+: { vmScrape+: { spec+: { namespaceSelector+: namespaceSelector } } } },
      },
      withSpec(spec): { kubeEtcd+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { kubeEtcd+: { vmScrape+: { spec+: spec } } },
    },
    // Enabled KubeETCD metrics scraping
    //
    // Default: `true`
    withEnabled(enabled): { kubeEtcd+: { enabled: enabled } },
    // If your etcd is not deployed as a pod, specify IPs it can be found on
    withEndpoints(endpoints): { kubeEtcd+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    // If your etcd is not deployed as a pod, specify IPs it can be found on
    //
    // **Note:** This function appends passed data to existing values
    withEndpointsMixin(endpoints): { kubeEtcd+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    withService(service): { kubeEtcd+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { kubeEtcd+: { service+: service } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    withVmScrape(vmScrape): { kubeEtcd+: { vmScrape: vmScrape } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { kubeEtcd+: { vmScrape+: vmScrape } },
  },
  kubeProxy: {
    // Transforms each element using the function f.
    mapEndpoints(f): { kubeProxy+: { endpoints: std.map(f, super.endpoints) } },
    service: {
      // Kube proxy service pod selector
      selector: {
        // Default: `"kube-proxy"`
        withK8sApp(k8sApp): { kubeProxy+: { service+: { selector+: { 'k8s-app': k8sApp } } } },
      },
      // Enable service for kube proxy metrics scraping
      //
      // Default: `true`
      withEnabled(enabled): { kubeProxy+: { service+: { enabled: enabled } } },
      // Kube proxy service labels
      withLabels(labels): { kubeProxy+: { service+: { labels: labels } } },
      // Kube proxy service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { kubeProxy+: { service+: { labels+: labels } } },
      // Kube proxy service port
      //
      // Default: `10249`
      withPort(port): { kubeProxy+: { service+: { port: port } } },
      // Kube proxy service pod selector
      withSelector(selector): { kubeProxy+: { service+: { selector: selector } } },
      // Kube proxy service pod selector
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { kubeProxy+: { service+: { selector+: selector } } },
      // Kube proxy service target port
      //
      // Default: `10249`
      withTargetPort(targetPort): { kubeProxy+: { service+: { targetPort: targetPort } } },
    },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    vmScrape: {
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          tlsConfig: {
            // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/ca.crt"`
            withCaFile(caFile): { tlsConfig+: { caFile: caFile } },
          },
          // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/token"`
          withBearerTokenFile(bearerTokenFile): { bearerTokenFile: bearerTokenFile },
          // Default: `"http-metrics"`
          withPort(port): { port: port },
          // Default: `"https"`
          withScheme(scheme): { scheme: scheme },
          withTlsConfig(tlsConfig): { tlsConfig: tlsConfig },
          // **Note:** This function merges passed data with existing values
          withTlsConfigMixin(tlsConfig): { tlsConfig+: tlsConfig },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { kubeProxy+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        namespaceSelector: {
          // Transforms each element using the function f.
          mapMatchNames(f): { kubeProxy+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: std.map(f, super.matchNames) } } } } },
          withMatchNames(matchNames): { kubeProxy+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withMatchNamesMixin(matchNames): { kubeProxy+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames+: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
        },
        withEndpoints(endpoints): { kubeProxy+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { kubeProxy+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"app.kubernetes.io/component"`
        withJobLabel(jobLabel): { kubeProxy+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withNamespaceSelector(namespaceSelector): { kubeProxy+: { vmScrape+: { spec+: { namespaceSelector: namespaceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withNamespaceSelectorMixin(namespaceSelector): { kubeProxy+: { vmScrape+: { spec+: { namespaceSelector+: namespaceSelector } } } },
      },
      withSpec(spec): { kubeProxy+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { kubeProxy+: { vmScrape+: { spec+: spec } } },
    },
    // Enable kube proxy metrics scraping
    //
    // Default: `false`
    withEnabled(enabled): { kubeProxy+: { enabled: enabled } },
    // If your kube proxy is not deployed as a pod, specify IPs it can be found on
    withEndpoints(endpoints): { kubeProxy+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    // If your kube proxy is not deployed as a pod, specify IPs it can be found on
    //
    // **Note:** This function appends passed data to existing values
    withEndpointsMixin(endpoints): { kubeProxy+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    withService(service): { kubeProxy+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { kubeProxy+: { service+: service } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    withVmScrape(vmScrape): { kubeProxy+: { vmScrape: vmScrape } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { kubeProxy+: { vmScrape+: vmScrape } },
  },
  kubeScheduler: {
    // Transforms each element using the function f.
    mapEndpoints(f): { kubeScheduler+: { endpoints: std.map(f, super.endpoints) } },
    service: {
      // KubeScheduler service pod selector
      selector: {
        // Default: `"kube-scheduler"`
        withComponent(component): { kubeScheduler+: { service+: { selector+: { component: component } } } },
      },
      // Enable service for KubeScheduler metrics scrape
      //
      // Default: `true`
      withEnabled(enabled): { kubeScheduler+: { service+: { enabled: enabled } } },
      // KubeScheduler service labels
      withLabels(labels): { kubeScheduler+: { service+: { labels: labels } } },
      // KubeScheduler service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { kubeScheduler+: { service+: { labels+: labels } } },
      // KubeScheduler service port
      //
      // Default: `10259`
      withPort(port): { kubeScheduler+: { service+: { port: port } } },
      // KubeScheduler service pod selector
      withSelector(selector): { kubeScheduler+: { service+: { selector: selector } } },
      // KubeScheduler service pod selector
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { kubeScheduler+: { service+: { selector+: selector } } },
      // KubeScheduler service target port
      //
      // Default: `10259`
      withTargetPort(targetPort): { kubeScheduler+: { service+: { targetPort: targetPort } } },
    },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    vmScrape: {
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          tlsConfig: {
            // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/ca.crt"`
            withCaFile(caFile): { tlsConfig+: { caFile: caFile } },
          },
          // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/token"`
          withBearerTokenFile(bearerTokenFile): { bearerTokenFile: bearerTokenFile },
          // Default: `"http-metrics"`
          withPort(port): { port: port },
          // Default: `"https"`
          withScheme(scheme): { scheme: scheme },
          withTlsConfig(tlsConfig): { tlsConfig: tlsConfig },
          // **Note:** This function merges passed data with existing values
          withTlsConfigMixin(tlsConfig): { tlsConfig+: tlsConfig },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { kubeScheduler+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        namespaceSelector: {
          // Transforms each element using the function f.
          mapMatchNames(f): { kubeScheduler+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: std.map(f, super.matchNames) } } } } },
          withMatchNames(matchNames): { kubeScheduler+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
          // **Note:** This function appends passed data to existing values
          withMatchNamesMixin(matchNames): { kubeScheduler+: { vmScrape+: { spec+: { namespaceSelector+: { matchNames+: if std.isArray(v=matchNames) then matchNames else [matchNames] } } } } },
        },
        withEndpoints(endpoints): { kubeScheduler+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { kubeScheduler+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"app.kubernetes.io/component"`
        withJobLabel(jobLabel): { kubeScheduler+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withNamespaceSelector(namespaceSelector): { kubeScheduler+: { vmScrape+: { spec+: { namespaceSelector: namespaceSelector } } } },
        // **Note:** This function merges passed data with existing values
        withNamespaceSelectorMixin(namespaceSelector): { kubeScheduler+: { vmScrape+: { spec+: { namespaceSelector+: namespaceSelector } } } },
      },
      withSpec(spec): { kubeScheduler+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { kubeScheduler+: { vmScrape+: { spec+: spec } } },
    },
    // Enable KubeScheduler metrics scraping
    //
    // Default: `true`
    withEnabled(enabled): { kubeScheduler+: { enabled: enabled } },
    // If your kube scheduler is not deployed as a pod, specify IPs it can be found on
    withEndpoints(endpoints): { kubeScheduler+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    // If your kube scheduler is not deployed as a pod, specify IPs it can be found on
    //
    // **Note:** This function appends passed data to existing values
    withEndpointsMixin(endpoints): { kubeScheduler+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } },
    withService(service): { kubeScheduler+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { kubeScheduler+: { service+: service } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    withVmScrape(vmScrape): { kubeScheduler+: { vmScrape: vmScrape } },
    // Spec for VMServiceScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec)
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { kubeScheduler+: { vmScrape+: vmScrape } },
  },
  // kube-state-metrics dependency chart configuration. For possible values check [here](https://github.com/prometheus-community/helm-charts/blob/main/charts/kube-state-metrics/values.yaml)
  kubeStateMetrics: {
    // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Kube State Metrics
    vmScrape: {
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          // Transforms each element using the function f.
          mapMetricRelabelConfigs(f): { metricRelabelConfigs: std.map(f, super.metricRelabelConfigs) },
          // Helpers to construct a single item of `metricRelabelConfigs`.
          metricRelabelConfigs: {
            // Default: `"labeldrop"`
            withAction(action): { action: action },
            // Default: `"(uid|container_id|image_id)"`
            withRegex(regex): { regex: regex },
          },
          // Default: `true`
          withHonorLabels(honorLabels): { honorLabels: honorLabels },
          withMetricRelabelConfigs(metricRelabelConfigs): { metricRelabelConfigs: if std.isArray(v=metricRelabelConfigs) then metricRelabelConfigs else [metricRelabelConfigs] },
          // **Note:** This function appends passed data to existing values
          withMetricRelabelConfigsMixin(metricRelabelConfigs): { metricRelabelConfigs+: if std.isArray(v=metricRelabelConfigs) then metricRelabelConfigs else [metricRelabelConfigs] },
          // Default: `"http"`
          withPort(port): { port: port },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { 'kube-state-metrics'+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        selector: {
          matchLabels: {
            // Default: `"{{ include \"vm.release\" . }}"`
            withAppKubernetesIoInstance(appKubernetesIoInstance): { 'kube-state-metrics'+: { vmScrape+: { spec+: { selector+: { matchLabels+: { 'app.kubernetes.io/instance': appKubernetesIoInstance } } } } } },
            // Default: `"{{ include \"kube-state-metrics.name\" (index .Subcharts \"kube-state-metrics\") }}"`
            withAppKubernetesIoName(appKubernetesIoName): { 'kube-state-metrics'+: { vmScrape+: { spec+: { selector+: { matchLabels+: { 'app.kubernetes.io/name': appKubernetesIoName } } } } } },
          },
          withMatchLabels(matchLabels): { 'kube-state-metrics'+: { vmScrape+: { spec+: { selector+: { matchLabels: matchLabels } } } } },
          // **Note:** This function merges passed data with existing values
          withMatchLabelsMixin(matchLabels): { 'kube-state-metrics'+: { vmScrape+: { spec+: { selector+: { matchLabels+: matchLabels } } } } },
        },
        withEndpoints(endpoints): { 'kube-state-metrics'+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { 'kube-state-metrics'+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"app.kubernetes.io/name"`
        withJobLabel(jobLabel): { 'kube-state-metrics'+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withSelector(selector): { 'kube-state-metrics'+: { vmScrape+: { spec+: { selector: selector } } } },
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { 'kube-state-metrics'+: { vmScrape+: { spec+: { selector+: selector } } } },
      },
      // Default: `true`
      withEnabled(enabled): { 'kube-state-metrics'+: { vmScrape+: { enabled: enabled } } },
      withSpec(spec): { 'kube-state-metrics'+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { 'kube-state-metrics'+: { vmScrape+: { spec+: spec } } },
    },
    // Default: `true`
    withEnabled(enabled): { 'kube-state-metrics'+: { enabled: enabled } },
    // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Kube State Metrics
    withVmScrape(vmScrape): { 'kube-state-metrics'+: { vmScrape: vmScrape } },
    // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Kube State Metrics
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { 'kube-state-metrics'+: { vmScrape+: vmScrape } },
  },
  // Component scraping the kubelets
  kubelet: {
    // Spec for VMNodeScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmnodescrapespec)
    vmScrape: {
      spec: {
        // Transforms each element using the function f.
        mapMetricRelabelConfigs(f): { kubelet+: { vmScrape+: { spec+: { metricRelabelConfigs: std.map(f, super.metricRelabelConfigs) } } } },
        // Transforms each element using the function f.
        mapRelabelConfigs(f): { kubelet+: { vmScrape+: { spec+: { relabelConfigs: std.map(f, super.relabelConfigs) } } } },
        // Helpers to construct a single item of `metricRelabelConfigs`.
        metricRelabelConfigs: {
          // Transforms each element using the function f.
          mapSourceLabels(f): { source_labels: std.map(f, super.source_labels) },
          withAction(action): { action: action },
          withRegex(regex): { regex: regex },
          withSourceLabels(sourceLabels): { source_labels: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
          // **Note:** This function appends passed data to existing values
          withSourceLabelsMixin(sourceLabels): { source_labels+: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
        },
        // Helpers to construct a single item of `relabelConfigs`.
        relabelConfigs: {
          // Transforms each element using the function f.
          mapSourceLabels(f): { sourceLabels: std.map(f, super.sourceLabels) },
          // Default: `"labelmap"`
          withAction(action): { action: action },
          // Default: `"__meta_kubernetes_node_label_(.+)"`
          withRegex(regex): { regex: regex },
          // Default: `"kubelet"`
          withReplacement(replacement): { replacement: replacement },
          withSourceLabels(sourceLabels): { sourceLabels: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
          // **Note:** This function appends passed data to existing values
          withSourceLabelsMixin(sourceLabels): { sourceLabels+: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
          withTargetLabel(targetLabel): { targetLabel: targetLabel },
        },
        tlsConfig: {
          // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/ca.crt"`
          withCaFile(caFile): { kubelet+: { vmScrape+: { spec+: { tlsConfig+: { caFile: caFile } } } } },
          // Default: `true`
          withInsecureSkipVerify(insecureSkipVerify): { kubelet+: { vmScrape+: { spec+: { tlsConfig+: { insecureSkipVerify: insecureSkipVerify } } } } },
        },
        // Default: `"/var/run/secrets/kubernetes.io/serviceaccount/token"`
        withBearerTokenFile(bearerTokenFile): { kubelet+: { vmScrape+: { spec+: { bearerTokenFile: bearerTokenFile } } } },
        // Default: `true`
        withHonorLabels(honorLabels): { kubelet+: { vmScrape+: { spec+: { honorLabels: honorLabels } } } },
        // Default: `false`
        withHonorTimestamps(honorTimestamps): { kubelet+: { vmScrape+: { spec+: { honorTimestamps: honorTimestamps } } } },
        // Default: `"30s"`
        withInterval(interval): { kubelet+: { vmScrape+: { spec+: { interval: interval } } } },
        withMetricRelabelConfigs(metricRelabelConfigs): { kubelet+: { vmScrape+: { spec+: { metricRelabelConfigs: if std.isArray(v=metricRelabelConfigs) then metricRelabelConfigs else [metricRelabelConfigs] } } } },
        // **Note:** This function appends passed data to existing values
        withMetricRelabelConfigsMixin(metricRelabelConfigs): { kubelet+: { vmScrape+: { spec+: { metricRelabelConfigs+: if std.isArray(v=metricRelabelConfigs) then metricRelabelConfigs else [metricRelabelConfigs] } } } },
        withRelabelConfigs(relabelConfigs): { kubelet+: { vmScrape+: { spec+: { relabelConfigs: if std.isArray(v=relabelConfigs) then relabelConfigs else [relabelConfigs] } } } },
        // **Note:** This function appends passed data to existing values
        withRelabelConfigsMixin(relabelConfigs): { kubelet+: { vmScrape+: { spec+: { relabelConfigs+: if std.isArray(v=relabelConfigs) then relabelConfigs else [relabelConfigs] } } } },
        // Default: `"https"`
        withScheme(scheme): { kubelet+: { vmScrape+: { spec+: { scheme: scheme } } } },
        // Default: `"5s"`
        withScrapeTimeout(scrapeTimeout): { kubelet+: { vmScrape+: { spec+: { scrapeTimeout: scrapeTimeout } } } },
        withTlsConfig(tlsConfig): { kubelet+: { vmScrape+: { spec+: { tlsConfig: tlsConfig } } } },
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { kubelet+: { vmScrape+: { spec+: { tlsConfig+: tlsConfig } } } },
      },
      // Default: `"VMNodeScrape"`
      withKind(kind): { kubelet+: { vmScrape+: { kind: kind } } },
      withSpec(spec): { kubelet+: { vmScrape+: { spec: spec } } },
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { kubelet+: { vmScrape+: { spec+: spec } } },
    },
    vmScrapes: {
      // Enable scraping /metrics/cadvisor from kubelet's service
      cadvisor: {
        spec: {
          // Default: `"/metrics/cadvisor"`
          withPath(path): { kubelet+: { vmScrapes+: { cadvisor+: { spec+: { path: path } } } } },
        },
        // Default: `true`
        withEnabled(enabled): { kubelet+: { vmScrapes+: { cadvisor+: { enabled: enabled } } } },
        withSpec(spec): { kubelet+: { vmScrapes+: { cadvisor+: { spec: spec } } } },
        // **Note:** This function merges passed data with existing values
        withSpecMixin(spec): { kubelet+: { vmScrapes+: { cadvisor+: { spec+: spec } } } },
      },
      kubelet: {
        withSpec(spec): { kubelet+: { vmScrapes+: { kubelet+: { spec: spec } } } },
        // **Note:** This function merges passed data with existing values
        withSpecMixin(spec): { kubelet+: { vmScrapes+: { kubelet+: { spec+: spec } } } },
      },
      // Enable scraping /metrics/probes from kubelet's service
      probes: {
        spec: {
          // Default: `"/metrics/probes"`
          withPath(path): { kubelet+: { vmScrapes+: { probes+: { spec+: { path: path } } } } },
        },
        // Default: `true`
        withEnabled(enabled): { kubelet+: { vmScrapes+: { probes+: { enabled: enabled } } } },
        withSpec(spec): { kubelet+: { vmScrapes+: { probes+: { spec: spec } } } },
        // **Note:** This function merges passed data with existing values
        withSpecMixin(spec): { kubelet+: { vmScrapes+: { probes+: { spec+: spec } } } },
      },
      // Enable scraping /metrics/resource from kubelet's service. Disabled by default to avoid duplicating /metrics/cadvisor series, which the bundled rules and dashboards rely on.
      resources: {
        spec: {
          // Default: `"/metrics/resource"`
          withPath(path): { kubelet+: { vmScrapes+: { resources+: { spec+: { path: path } } } } },
        },
        // Default: `false`
        withEnabled(enabled): { kubelet+: { vmScrapes+: { resources+: { enabled: enabled } } } },
        withSpec(spec): { kubelet+: { vmScrapes+: { resources+: { spec: spec } } } },
        // **Note:** This function merges passed data with existing values
        withSpecMixin(spec): { kubelet+: { vmScrapes+: { resources+: { spec+: spec } } } },
      },
      // Enable scraping /metrics/cadvisor from kubelet's service
      withCadvisor(cadvisor): { kubelet+: { vmScrapes+: { cadvisor: cadvisor } } },
      // Enable scraping /metrics/cadvisor from kubelet's service
      //
      // **Note:** This function merges passed data with existing values
      withCadvisorMixin(cadvisor): { kubelet+: { vmScrapes+: { cadvisor+: cadvisor } } },
      withKubelet(kubelet): { kubelet+: { vmScrapes+: { kubelet: kubelet } } },
      // **Note:** This function merges passed data with existing values
      withKubeletMixin(kubelet): { kubelet+: { vmScrapes+: { kubelet+: kubelet } } },
      // Enable scraping /metrics/probes from kubelet's service
      withProbes(probes): { kubelet+: { vmScrapes+: { probes: probes } } },
      // Enable scraping /metrics/probes from kubelet's service
      //
      // **Note:** This function merges passed data with existing values
      withProbesMixin(probes): { kubelet+: { vmScrapes+: { probes+: probes } } },
      // Enable scraping /metrics/resource from kubelet's service. Disabled by default to avoid duplicating /metrics/cadvisor series, which the bundled rules and dashboards rely on.
      withResources(resources): { kubelet+: { vmScrapes+: { resources: resources } } },
      // Enable scraping /metrics/resource from kubelet's service. Disabled by default to avoid duplicating /metrics/cadvisor series, which the bundled rules and dashboards rely on.
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { kubelet+: { vmScrapes+: { resources+: resources } } },
    },
    // Default: `true`
    withEnabled(enabled): { kubelet+: { enabled: enabled } },
    // Spec for VMNodeScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmnodescrapespec)
    withVmScrape(vmScrape): { kubelet+: { vmScrape: vmScrape } },
    // Spec for VMNodeScrape CRD is [here](https://docs.victoriametrics.com/operator/api/#vmnodescrapespec)
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { kubelet+: { vmScrape+: vmScrape } },
    withVmScrapes(vmScrapes): { kubelet+: { vmScrapes: vmScrapes } },
    // **Note:** This function merges passed data with existing values
    withVmScrapesMixin(vmScrapes): { kubelet+: { vmScrapes+: vmScrapes } },
  },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // prometheus-node-exporter dependency chart configuration. For possible values check [here](https://github.com/prometheus-community/helm-charts/blob/main/charts/prometheus-node-exporter/values.yaml)
  prometheusNodeExporter: {
    service: {
      labels: {
        // Default: `"node-exporter"`
        withJobLabel(jobLabel): { 'prometheus-node-exporter'+: { service+: { labels+: { jobLabel: jobLabel } } } },
      },
      withLabels(labels): { 'prometheus-node-exporter'+: { service+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { 'prometheus-node-exporter'+: { service+: { labels+: labels } } },
    },
    // Node Exporter VM scrape config
    vmScrape: {
      // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Node Exporter
      spec: {
        // Helpers to construct a single item of `endpoints`.
        endpoints: {
          // Transforms each element using the function f.
          mapMetricRelabelConfigs(f): { metricRelabelConfigs: std.map(f, super.metricRelabelConfigs) },
          // Helpers to construct a single item of `metricRelabelConfigs`.
          metricRelabelConfigs: {
            // Transforms each element using the function f.
            mapSourceLabels(f): { source_labels: std.map(f, super.source_labels) },
            // Default: `"drop"`
            withAction(action): { action: action },
            // Default: `"/var/lib/kubelet/pods.+"`
            withRegex(regex): { regex: regex },
            withSourceLabels(sourceLabels): { source_labels: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
            // **Note:** This function appends passed data to existing values
            withSourceLabelsMixin(sourceLabels): { source_labels+: if std.isArray(v=sourceLabels) then sourceLabels else [sourceLabels] },
          },
          withMetricRelabelConfigs(metricRelabelConfigs): { metricRelabelConfigs: if std.isArray(v=metricRelabelConfigs) then metricRelabelConfigs else [metricRelabelConfigs] },
          // **Note:** This function appends passed data to existing values
          withMetricRelabelConfigsMixin(metricRelabelConfigs): { metricRelabelConfigs+: if std.isArray(v=metricRelabelConfigs) then metricRelabelConfigs else [metricRelabelConfigs] },
          // Default: `"metrics"`
          withPort(port): { port: port },
        },
        // Transforms each element using the function f.
        mapEndpoints(f): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { endpoints: std.map(f, super.endpoints) } } } },
        selector: {
          matchLabels: {
            // Default: `"{{ include \"prometheus-node-exporter.name\" (index .Subcharts \"prometheus-node-exporter\") }}"`
            withAppKubernetesIoName(appKubernetesIoName): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { selector+: { matchLabels+: { 'app.kubernetes.io/name': appKubernetesIoName } } } } } },
          },
          withMatchLabels(matchLabels): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { selector+: { matchLabels: matchLabels } } } } },
          // **Note:** This function merges passed data with existing values
          withMatchLabelsMixin(matchLabels): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { selector+: { matchLabels+: matchLabels } } } } },
        },
        withEndpoints(endpoints): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { endpoints: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // **Note:** This function appends passed data to existing values
        withEndpointsMixin(endpoints): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { endpoints+: if std.isArray(v=endpoints) then endpoints else [endpoints] } } } },
        // Default: `"jobLabel"`
        withJobLabel(jobLabel): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { jobLabel: jobLabel } } } },
        withSelector(selector): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { selector: selector } } } },
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: { selector+: selector } } } },
      },
      // Default: `true`
      withEnabled(enabled): { 'prometheus-node-exporter'+: { vmScrape+: { enabled: enabled } } },
      // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Node Exporter
      withSpec(spec): { 'prometheus-node-exporter'+: { vmScrape+: { spec: spec } } },
      // [Scrape configuration](https://docs.victoriametrics.com/operator/api/#vmservicescrapespec) for Node Exporter
      //
      // **Note:** This function merges passed data with existing values
      withSpecMixin(spec): { 'prometheus-node-exporter'+: { vmScrape+: { spec+: spec } } },
    },
    // Default: `true`
    withEnabled(enabled): { 'prometheus-node-exporter'+: { enabled: enabled } },
    withService(service): { 'prometheus-node-exporter'+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { 'prometheus-node-exporter'+: { service+: service } },
    // Node Exporter VM scrape config
    withVmScrape(vmScrape): { 'prometheus-node-exporter'+: { vmScrape: vmScrape } },
    // Node Exporter VM scrape config
    //
    // **Note:** This function merges passed data with existing values
    withVmScrapeMixin(vmScrape): { 'prometheus-node-exporter'+: { vmScrape+: vmScrape } },
  },
  syncJob: {
    image: {
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { syncJob+: { image+: { pullPolicy: pullPolicy } } },
      // Default: `"ghcr.io/victoriametrics/sync-job"`
      withRepository(repository): { syncJob+: { image+: { repository: repository } } },
      // Default: `"v0.0.20"`
      withTag(tag): { syncJob+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { syncJob+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { syncJob+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { syncJob+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { syncJob+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { syncJob+: { tolerations: std.map(f, super.tolerations) } },
    // Affinity for sync-job Pod scheduling
    withAffinity(affinity): { syncJob+: { affinity: affinity } },
    // Affinity for sync-job Pod scheduling
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { syncJob+: { affinity+: affinity } },
    // Maximum number of retries before the Job is considered failed
    //
    // Default: `3`
    withBackoffLimit(backoffLimit): { syncJob+: { backoffLimit: backoffLimit } },
    // Security context for the sync-job container
    withContainerSecurityContext(containerSecurityContext): { syncJob+: { containerSecurityContext: containerSecurityContext } },
    // Security context for the sync-job container
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { syncJob+: { containerSecurityContext+: containerSecurityContext } },
    // Custom dns config for the sync job Pod.
    withDnsConfig(dnsConfig): { syncJob+: { dnsConfig: dnsConfig } },
    // Custom dns config for the sync job Pod.
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { syncJob+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for the sync job Pod
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { syncJob+: { dnsPolicy: dnsPolicy } },
    // Fetch dashboards and rules from upstream sources at deploy time. Creates ConfigMaps (for Grafana sidecar) or GrafanaDashboard CRDs and VMRules directly in the cluster. A new Job runs automatically whenever this config changes.
    //
    // Default: `true`
    withEnabled(enabled): { syncJob+: { enabled: enabled } },
    // Extra env variables for sync job
    withEnv(env): { syncJob+: { env: if std.isArray(v=env) then env else [env] } },
    // Extra env variables for sync job
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { syncJob+: { env+: if std.isArray(v=env) then env else [env] } },
    // Extra volume mounts to add to the sync-job container.
    withExtraVolumeMounts(extraVolumeMounts): { syncJob+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to the sync-job container.
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { syncJob+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to the sync-job Pod. Useful for mounting custom CA certificates; set SSL_CERT_FILE in env to point to the mounted cert.
    withExtraVolumes(extraVolumes): { syncJob+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to the sync-job Pod. Useful for mounting custom CA certificates; set SSL_CERT_FILE in env to point to the mounted cert.
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { syncJob+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withImage(image): { syncJob+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { syncJob+: { image+: image } },
    // Image pull secrets for the sync-job Pod. Needed when `image.repository` points at a private registry. Falls back to `global.imagePullSecrets` when not set.
    withImagePullSecrets(imagePullSecrets): { syncJob+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Image pull secrets for the sync-job Pod. Needed when `image.repository` points at a private registry. Falls back to `global.imagePullSecrets` when not set.
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { syncJob+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withNodeSelector(nodeSelector): { syncJob+: { nodeSelector: nodeSelector } },
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { syncJob+: { nodeSelector+: nodeSelector } },
    // Annotations to add to the sync-job Pod
    withPodAnnotations(podAnnotations): { syncJob+: { podAnnotations: podAnnotations } },
    // Annotations to add to the sync-job Pod
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { syncJob+: { podAnnotations+: podAnnotations } },
    // Security context for the sync-job Pod
    withPodSecurityContext(podSecurityContext): { syncJob+: { podSecurityContext: podSecurityContext } },
    // Security context for the sync-job Pod
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { syncJob+: { podSecurityContext+: podSecurityContext } },
    // Delete managed resources that are no longer in the current config
    //
    // Default: `true`
    withPrune(prune): { syncJob+: { prune: prune } },
    // Prefix for managed resource names (VMRules, ConfigMaps, GrafanaDashboards). Defaults to the Helm release name when empty.
    //
    // Default: `""`
    withResourcePrefix(resourcePrefix): { syncJob+: { resourcePrefix: resourcePrefix } },
    // Override multicluster mode for dashboard and rule patching. Falls back to grafana.sidecar.dashboards.multicluster when not set. multicluster: false
    withResources(resources): { syncJob+: { resources: resources } },
    // Override multicluster mode for dashboard and rule patching. Falls back to grafana.sidecar.dashboards.multicluster when not set. multicluster: false
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { syncJob+: { resources+: resources } },
    withTolerations(tolerations): { syncJob+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { syncJob+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Seconds to keep a finished job before automatic deletion
    //
    // Default: `600`
    withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { syncJob+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } },
    // Set owner references on managed resources so they are automatically garbage-collected by Kubernetes when the chart is uninstalled, regardless of the deployment tool (Helm, ArgoCD, etc.)
    //
    // Default: `true`
    withUseOwnerReferences(useOwnerReferences): { syncJob+: { useOwnerReferences: useOwnerReferences } },
  },
  // Values of the `victoria-metrics-common` subchart.
  victoriaMetricsCommon: {
    // Default: `false`
    withUnitTest(unitTest): { 'victoria-metrics-common'+: { unitTest: unitTest } },
  },
  // VictoriaMetrics Operator dependency chart configuration. More values can be found [here](https://docs.victoriametrics.com/helm/victoria-metrics-operator/#parameters). Also checkout [here](https://docs.victoriametrics.com/operator/configuration/#environment-variables) possible ENV variables to configure operator behaviour
  victoriaMetricsOperator: {
    admissionWebhooks: {
      // Default the validating webhook `failurePolicy` to `Ignore` so the stack can be installed/upgraded in a single pass without races against the operator's webhook server. Override to `Fail` for strict validation once the operator is in steady state.
      //
      // Default: `"Ignore"`
      withPolicy(policy): { 'victoria-metrics-operator'+: { admissionWebhooks+: { policy: policy } } },
    },
    crds: {
      cleanup: {
        image: {
          // Default: `"IfNotPresent"`
          withPullPolicy(pullPolicy): { 'victoria-metrics-operator'+: { crds+: { cleanup+: { image+: { pullPolicy: pullPolicy } } } } },
          // Default: `"registry.k8s.io/kubectl"`
          withRepository(repository): { 'victoria-metrics-operator'+: { crds+: { cleanup+: { image+: { repository: repository } } } } },
        },
        // Default: `true`
        withEnabled(enabled): { 'victoria-metrics-operator'+: { crds+: { cleanup+: { enabled: enabled } } } },
        withImage(image): { 'victoria-metrics-operator'+: { crds+: { cleanup+: { image: image } } } },
        // **Note:** This function merges passed data with existing values
        withImageMixin(image): { 'victoria-metrics-operator'+: { crds+: { cleanup+: { image+: image } } } },
      },
      withCleanup(cleanup): { 'victoria-metrics-operator'+: { crds+: { cleanup: cleanup } } },
      // **Note:** This function merges passed data with existing values
      withCleanupMixin(cleanup): { 'victoria-metrics-operator'+: { crds+: { cleanup+: cleanup } } },
      // Default: `true`
      withPlain(plain): { 'victoria-metrics-operator'+: { crds+: { plain: plain } } },
    },
    operator: {
      // By default, operator converts prometheus-operator objects.
      //
      // Default: `false`
      withDisablePrometheusConverter(disablePrometheusConverter): { 'victoria-metrics-operator'+: { operator+: { disable_prometheus_converter: disablePrometheusConverter } } },
    },
    serviceMonitor: {
      // Default: `true`
      withEnabled(enabled): { 'victoria-metrics-operator'+: { serviceMonitor+: { enabled: enabled } } },
    },
    withAdmissionWebhooks(admissionWebhooks): { 'victoria-metrics-operator'+: { admissionWebhooks: admissionWebhooks } },
    // **Note:** This function merges passed data with existing values
    withAdmissionWebhooksMixin(admissionWebhooks): { 'victoria-metrics-operator'+: { admissionWebhooks+: admissionWebhooks } },
    withCrds(crds): { 'victoria-metrics-operator'+: { crds: crds } },
    // **Note:** This function merges passed data with existing values
    withCrdsMixin(crds): { 'victoria-metrics-operator'+: { crds+: crds } },
    // Default: `true`
    withEnabled(enabled): { 'victoria-metrics-operator'+: { enabled: enabled } },
    withOperator(operator): { 'victoria-metrics-operator'+: { operator: operator } },
    // **Note:** This function merges passed data with existing values
    withOperatorMixin(operator): { 'victoria-metrics-operator'+: { operator+: operator } },
    withServiceMonitor(serviceMonitor): { 'victoria-metrics-operator'+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { 'victoria-metrics-operator'+: { serviceMonitor+: serviceMonitor } },
  },
  vlagent: {
    // (object) VLAgent ingress configuration
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { vlagent+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { vlagent+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { vlagent+: { ingress+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { vlagent+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vlagent+: { ingress+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { vlagent+: { ingress+: { enabled: enabled } } },
      withExtraPaths(extraPaths): { vlagent+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { vlagent+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      withHosts(hosts): { vlagent+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { vlagent+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withLabels(labels): { vlagent+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vlagent+: { ingress+: { labels+: labels } } },
      // Default: `""`
      withPath(path): { vlagent+: { ingress+: { path: path } } },
      // Default: `"Prefix"`
      withPathType(pathType): { vlagent+: { ingress+: { pathType: pathType } } },
      withTls(tls): { vlagent+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { vlagent+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    // Transforms each element using the function f.
    mapAdditionalRemoteWrites(f): { vlagent+: { additionalRemoteWrites: std.map(f, super.additionalRemoteWrites) } },
    rbac: {
      // Transforms each element using the function f.
      mapRules(f): { vlagent+: { rbac+: { rules: std.map(f, super.rules) } } },
      // Role/RoleBinding annotations
      withAnnotations(annotations): { vlagent+: { rbac+: { annotations: annotations } } },
      // Role/RoleBinding annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vlagent+: { rbac+: { annotations+: annotations } } },
      // Role/RoleBinding labels
      withExtraLabels(extraLabels): { vlagent+: { rbac+: { extraLabels: extraLabels } } },
      // Role/RoleBinding labels
      //
      // **Note:** This function merges passed data with existing values
      withExtraLabelsMixin(extraLabels): { vlagent+: { rbac+: { extraLabels+: extraLabels } } },
      // Defines if ClusterRole or Role with respective bindings should be created
      //
      // Default: `true`
      withNamespaced(namespaced): { vlagent+: { rbac+: { namespaced: namespaced } } },
      // additional rules for a role
      withRules(rules): { vlagent+: { rbac+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // additional rules for a role
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { vlagent+: { rbac+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    // (object) VLAgent route configuration
    route: {
      // Transforms each element using the function f.
      mapExtraRules(f): { vlagent+: { route+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { vlagent+: { route+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { vlagent+: { route+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { vlagent+: { route+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { vlagent+: { route+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      //
      // Matches for a default rule in HTTPRoute
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"{{ dig \"spec\" \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vlagent }}"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      // HTTPRoute annotations
      withAnnotations(annotations): { vlagent+: { route+: { annotations: annotations } } },
      // HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vlagent+: { route+: { annotations+: annotations } } },
      // Enable deployment of HTTPRoute for vlagent component
      //
      // Default: `false`
      withEnabled(enabled): { vlagent+: { route+: { enabled: enabled } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      withExtraRules(extraRules): { vlagent+: { route+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { vlagent+: { route+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Filters for a default rule in HTTPRoute
      withFilters(filters): { vlagent+: { route+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // Filters for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { vlagent+: { route+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Array of hostnames
      withHostnames(hostnames): { vlagent+: { route+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Array of hostnames
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { vlagent+: { route+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // HTTPRoute extra labels
      withLabels(labels): { vlagent+: { route+: { labels: labels } } },
      // HTTPRoute extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vlagent+: { route+: { labels+: labels } } },
      // Matches for a default rule in HTTPRoute
      withMatches(matches): { vlagent+: { route+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // Matches for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { vlagent+: { route+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // HTTPGateway objects refs
      withParentRefs(parentRefs): { vlagent+: { route+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPGateway objects refs
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { vlagent+: { route+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Route port
      //
      // Default: `"{{ .Values.vlagent.spec.port }}"`
      withPort(port): { vlagent+: { route+: { port: port } } },
    },
    // (object) Full spec for VLAgent CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vlagentspec)
    spec: {
      image: {
        // VictoriaLogs image tag. Defaults to `global.versions.logs` when empty.
        //
        // Default: `""`
        withTag(tag): { vlagent+: { spec+: { image+: { tag: tag } } } },
      },
      k8sCollector: {
        // Default: `true`
        withEnabled(enabled): { vlagent+: { spec+: { k8sCollector+: { enabled: enabled } } } },
      },
      withImage(image): { vlagent+: { spec+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { vlagent+: { spec+: { image+: image } } },
      withK8sCollector(k8sCollector): { vlagent+: { spec+: { k8sCollector: k8sCollector } } },
      // **Note:** This function merges passed data with existing values
      withK8sCollectorMixin(k8sCollector): { vlagent+: { spec+: { k8sCollector+: k8sCollector } } },
      // Default: `"9429"`
      withPort(port): { vlagent+: { spec+: { port: port } } },
    },
    // Remote write configuration of VLAgent, allowed parameters defined in a [spec](https://docs.victoriametrics.com/operator/api/#vlagentremotewritespec)
    withAdditionalRemoteWrites(additionalRemoteWrites): { vlagent+: { additionalRemoteWrites: if std.isArray(v=additionalRemoteWrites) then additionalRemoteWrites else [additionalRemoteWrites] } },
    // Remote write configuration of VLAgent, allowed parameters defined in a [spec](https://docs.victoriametrics.com/operator/api/#vlagentremotewritespec)
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalRemoteWritesMixin(additionalRemoteWrites): { vlagent+: { additionalRemoteWrites+: if std.isArray(v=additionalRemoteWrites) then additionalRemoteWrites else [additionalRemoteWrites] } },
    // VLAgent annotations
    withAnnotations(annotations): { vlagent+: { annotations: annotations } },
    // VLAgent annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vlagent+: { annotations+: annotations } },
    // Create VLAgent CR
    //
    // Default: `false`
    withEnabled(enabled): { vlagent+: { enabled: enabled } },
    // (object) VLAgent ingress configuration
    withIngress(ingress): { vlagent+: { ingress: ingress } },
    // (object) VLAgent ingress configuration
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vlagent+: { ingress+: ingress } },
    // VLAgent labels
    withLabels(labels): { vlagent+: { labels: labels } },
    // VLAgent labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vlagent+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vlagent+: { namespaceOverride: namespaceOverride } },
    withRbac(rbac): { vlagent+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { vlagent+: { rbac+: rbac } },
    // (object) VLAgent route configuration
    withRoute(route): { vlagent+: { route: route } },
    // (object) VLAgent route configuration
    //
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vlagent+: { route+: route } },
    // (object) Full spec for VLAgent CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vlagentspec)
    withSpec(spec): { vlagent+: { spec: spec } },
    // (object) Full spec for VLAgent CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vlagentspec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vlagent+: { spec+: spec } },
  },
  vlcluster: {
    ingress: {
      vlinsert: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vlcluster+: { ingress+: { vlinsert+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vlcluster+: { ingress+: { vlinsert+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vlcluster+: { ingress+: { vlinsert+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vlcluster+: { ingress+: { vlinsert+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vlcluster+: { ingress+: { vlinsert+: { annotations+: annotations } } } },
        // Enable deployment of ingress for server component
        //
        // Default: `false`
        withEnabled(enabled): { vlcluster+: { ingress+: { vlinsert+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vlcluster+: { ingress+: { vlinsert+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vlcluster+: { ingress+: { vlinsert+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vlcluster+: { ingress+: { vlinsert+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vlcluster+: { ingress+: { vlinsert+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vlcluster+: { ingress+: { vlinsert+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vlcluster+: { ingress+: { vlinsert+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vlcluster+: { ingress+: { vlinsert+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vlcluster.spec.vlinsert }}"`
        withPath(path): { vlcluster+: { ingress+: { vlinsert+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vlcluster+: { ingress+: { vlinsert+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vlcluster+: { ingress+: { vlinsert+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vlcluster+: { ingress+: { vlinsert+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      vlselect: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vlcluster+: { ingress+: { vlselect+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vlcluster+: { ingress+: { vlselect+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vlcluster+: { ingress+: { vlselect+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vlcluster+: { ingress+: { vlselect+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vlcluster+: { ingress+: { vlselect+: { annotations+: annotations } } } },
        // Enable deployment of ingress for server component
        //
        // Default: `false`
        withEnabled(enabled): { vlcluster+: { ingress+: { vlselect+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vlcluster+: { ingress+: { vlselect+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vlcluster+: { ingress+: { vlselect+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vlcluster+: { ingress+: { vlselect+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vlcluster+: { ingress+: { vlselect+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vlcluster+: { ingress+: { vlselect+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vlcluster+: { ingress+: { vlselect+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vlcluster+: { ingress+: { vlselect+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vlcluster.spec.vlselect }}"`
        withPath(path): { vlcluster+: { ingress+: { vlselect+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vlcluster+: { ingress+: { vlselect+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vlcluster+: { ingress+: { vlselect+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vlcluster+: { ingress+: { vlselect+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      vlstorage: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vlcluster+: { ingress+: { vlstorage+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vlcluster+: { ingress+: { vlstorage+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vlcluster+: { ingress+: { vlstorage+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vlcluster+: { ingress+: { vlstorage+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vlcluster+: { ingress+: { vlstorage+: { annotations+: annotations } } } },
        // Enable deployment of ingress for server component
        //
        // Default: `false`
        withEnabled(enabled): { vlcluster+: { ingress+: { vlstorage+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vlcluster+: { ingress+: { vlstorage+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vlcluster+: { ingress+: { vlstorage+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vlcluster+: { ingress+: { vlstorage+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vlcluster+: { ingress+: { vlstorage+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vlcluster+: { ingress+: { vlstorage+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vlcluster+: { ingress+: { vlstorage+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vlcluster+: { ingress+: { vlstorage+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `""`
        withPath(path): { vlcluster+: { ingress+: { vlstorage+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vlcluster+: { ingress+: { vlstorage+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vlcluster+: { ingress+: { vlstorage+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vlcluster+: { ingress+: { vlstorage+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      withVlinsert(vlinsert): { vlcluster+: { ingress+: { vlinsert: vlinsert } } },
      // **Note:** This function merges passed data with existing values
      withVlinsertMixin(vlinsert): { vlcluster+: { ingress+: { vlinsert+: vlinsert } } },
      withVlselect(vlselect): { vlcluster+: { ingress+: { vlselect: vlselect } } },
      // **Note:** This function merges passed data with existing values
      withVlselectMixin(vlselect): { vlcluster+: { ingress+: { vlselect+: vlselect } } },
      withVlstorage(vlstorage): { vlcluster+: { ingress+: { vlstorage: vlstorage } } },
      // **Note:** This function merges passed data with existing values
      withVlstorageMixin(vlstorage): { vlcluster+: { ingress+: { vlstorage+: vlstorage } } },
    },
    route: {
      vlinsert: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vlcluster+: { route+: { vlinsert+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vlcluster+: { route+: { vlinsert+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vlcluster+: { route+: { vlinsert+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vlcluster+: { route+: { vlinsert+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vlcluster+: { route+: { vlinsert+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vlcluster.spec.vlinsert }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vlcluster+: { route+: { vlinsert+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vlcluster+: { route+: { vlinsert+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for insert component
        //
        // Default: `false`
        withEnabled(enabled): { vlcluster+: { route+: { vlinsert+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vlcluster+: { route+: { vlinsert+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vlcluster+: { route+: { vlinsert+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vlcluster+: { route+: { vlinsert+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vlcluster+: { route+: { vlinsert+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vlcluster+: { route+: { vlinsert+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vlcluster+: { route+: { vlinsert+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vlcluster+: { route+: { vlinsert+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vlcluster+: { route+: { vlinsert+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vlcluster+: { route+: { vlinsert+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vlcluster+: { route+: { vlinsert+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vlcluster+: { route+: { vlinsert+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vlcluster+: { route+: { vlinsert+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vlcluster.spec.vlinsert.port }}"`
        withPort(port): { vlcluster+: { route+: { vlinsert+: { port: port } } } },
      },
      vlselect: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vlcluster+: { route+: { vlselect+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vlcluster+: { route+: { vlselect+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vlcluster+: { route+: { vlselect+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vlcluster+: { route+: { vlselect+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vlcluster+: { route+: { vlselect+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vlcluster.spec.vlselect }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vlcluster+: { route+: { vlselect+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vlcluster+: { route+: { vlselect+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for select component
        //
        // Default: `false`
        withEnabled(enabled): { vlcluster+: { route+: { vlselect+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vlcluster+: { route+: { vlselect+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vlcluster+: { route+: { vlselect+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vlcluster+: { route+: { vlselect+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vlcluster+: { route+: { vlselect+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vlcluster+: { route+: { vlselect+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vlcluster+: { route+: { vlselect+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vlcluster+: { route+: { vlselect+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vlcluster+: { route+: { vlselect+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vlcluster+: { route+: { vlselect+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vlcluster+: { route+: { vlselect+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vlcluster+: { route+: { vlselect+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vlcluster+: { route+: { vlselect+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vlcluster.spec.vlselect.port }}"`
        withPort(port): { vlcluster+: { route+: { vlselect+: { port: port } } } },
      },
      vlstorage: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vlcluster+: { route+: { vlstorage+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vlcluster+: { route+: { vlstorage+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vlcluster+: { route+: { vlstorage+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vlcluster+: { route+: { vlstorage+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vlcluster+: { route+: { vlstorage+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vlcluster.spec.vlstorage }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vlcluster+: { route+: { vlstorage+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vlcluster+: { route+: { vlstorage+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for storage component
        //
        // Default: `false`
        withEnabled(enabled): { vlcluster+: { route+: { vlstorage+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vlcluster+: { route+: { vlstorage+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vlcluster+: { route+: { vlstorage+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vlcluster+: { route+: { vlstorage+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vlcluster+: { route+: { vlstorage+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vlcluster+: { route+: { vlstorage+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vlcluster+: { route+: { vlstorage+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vlcluster+: { route+: { vlstorage+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vlcluster+: { route+: { vlstorage+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vlcluster+: { route+: { vlstorage+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vlcluster+: { route+: { vlstorage+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vlcluster+: { route+: { vlstorage+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vlcluster+: { route+: { vlstorage+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vlcluster.spec.vlstorage.port }}"`
        withPort(port): { vlcluster+: { route+: { vlstorage+: { port: port } } } },
      },
      withVlinsert(vlinsert): { vlcluster+: { route+: { vlinsert: vlinsert } } },
      // **Note:** This function merges passed data with existing values
      withVlinsertMixin(vlinsert): { vlcluster+: { route+: { vlinsert+: vlinsert } } },
      withVlselect(vlselect): { vlcluster+: { route+: { vlselect: vlselect } } },
      // **Note:** This function merges passed data with existing values
      withVlselectMixin(vlselect): { vlcluster+: { route+: { vlselect+: vlselect } } },
      withVlstorage(vlstorage): { vlcluster+: { route+: { vlstorage: vlstorage } } },
      // **Note:** This function merges passed data with existing values
      withVlstorageMixin(vlstorage): { vlcluster+: { route+: { vlstorage+: vlstorage } } },
    },
    // Full spec for VLCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vlclusterspec)
    spec: {
      vlinsert: {
        // Set this value to false to disable VMInsert
        //
        // Default: `true`
        withEnabled(enabled): { vlcluster+: { spec+: { vlinsert+: { enabled: enabled } } } },
        withExtraArgs(extraArgs): { vlcluster+: { spec+: { vlinsert+: { extraArgs: extraArgs } } } },
        // **Note:** This function merges passed data with existing values
        withExtraArgsMixin(extraArgs): { vlcluster+: { spec+: { vlinsert+: { extraArgs+: extraArgs } } } },
        // Default: `"9481"`
        withPort(port): { vlcluster+: { spec+: { vlinsert+: { port: port } } } },
        // Default: `2`
        withReplicaCount(replicaCount): { vlcluster+: { spec+: { vlinsert+: { replicaCount: replicaCount } } } },
        withResources(resources): { vlcluster+: { spec+: { vlinsert+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vlcluster+: { spec+: { vlinsert+: { resources+: resources } } } },
      },
      vlselect: {
        // Set this value to false to disable VMSelect
        //
        // Default: `true`
        withEnabled(enabled): { vlcluster+: { spec+: { vlselect+: { enabled: enabled } } } },
        withExtraArgs(extraArgs): { vlcluster+: { spec+: { vlselect+: { extraArgs: extraArgs } } } },
        // **Note:** This function merges passed data with existing values
        withExtraArgsMixin(extraArgs): { vlcluster+: { spec+: { vlselect+: { extraArgs+: extraArgs } } } },
        // Default: `"9471"`
        withPort(port): { vlcluster+: { spec+: { vlselect+: { port: port } } } },
        // Default: `2`
        withReplicaCount(replicaCount): { vlcluster+: { spec+: { vlselect+: { replicaCount: replicaCount } } } },
        withResources(resources): { vlcluster+: { spec+: { vlselect+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vlcluster+: { spec+: { vlselect+: { resources+: resources } } } },
      },
      vlstorage: {
        storage: {
          volumeClaimTemplate: {
            spec: {
              resources: {
                requests: {
                  // Default: `"10Gi"`
                  withStorage(storage): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: { storage: storage } } } } } } } } },
                },
                withRequests(requests): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests: requests } } } } } } } },
                // **Note:** This function merges passed data with existing values
                withRequestsMixin(requests): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: requests } } } } } } } },
              },
              withResources(resources): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources: resources } } } } } } },
              // **Note:** This function merges passed data with existing values
              withResourcesMixin(resources): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: resources } } } } } } },
            },
            withSpec(spec): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec: spec } } } } } },
            // **Note:** This function merges passed data with existing values
            withSpecMixin(spec): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: spec } } } } } },
          },
          withVolumeClaimTemplate(volumeClaimTemplate): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate: volumeClaimTemplate } } } } },
          // **Note:** This function merges passed data with existing values
          withVolumeClaimTemplateMixin(volumeClaimTemplate): { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: volumeClaimTemplate } } } } },
        },
        // Default: `"9491"`
        withPort(port): { vlcluster+: { spec+: { vlstorage+: { port: port } } } },
        // Default: `2`
        withReplicaCount(replicaCount): { vlcluster+: { spec+: { vlstorage+: { replicaCount: replicaCount } } } },
        withResources(resources): { vlcluster+: { spec+: { vlstorage+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vlcluster+: { spec+: { vlstorage+: { resources+: resources } } } },
        // Data retention period. Possible units character: h(ours), d(ays), w(eeks), y(ears), if no unit character specified - month. The minimum retention period is 24h. See these [docs](https://docs.victoriametrics.com/victorialogs/#retention)
        //
        // Default: `"14d"`
        withRetentionPeriod(retentionPeriod): { vlcluster+: { spec+: { vlstorage+: { retentionPeriod: retentionPeriod } } } },
        withStorage(storage): { vlcluster+: { spec+: { vlstorage+: { storage: storage } } } },
        // Default: `"/vl-data"`
        withStorageDataPath(storageDataPath): { vlcluster+: { spec+: { vlstorage+: { storageDataPath: storageDataPath } } } },
        // **Note:** This function merges passed data with existing values
        withStorageMixin(storage): { vlcluster+: { spec+: { vlstorage+: { storage+: storage } } } },
      },
      withVlinsert(vlinsert): { vlcluster+: { spec+: { vlinsert: vlinsert } } },
      // **Note:** This function merges passed data with existing values
      withVlinsertMixin(vlinsert): { vlcluster+: { spec+: { vlinsert+: vlinsert } } },
      withVlselect(vlselect): { vlcluster+: { spec+: { vlselect: vlselect } } },
      // **Note:** This function merges passed data with existing values
      withVlselectMixin(vlselect): { vlcluster+: { spec+: { vlselect+: vlselect } } },
      withVlstorage(vlstorage): { vlcluster+: { spec+: { vlstorage: vlstorage } } },
      // **Note:** This function merges passed data with existing values
      withVlstorageMixin(vlstorage): { vlcluster+: { spec+: { vlstorage+: vlstorage } } },
    },
    // VLCluster annotations
    withAnnotations(annotations): { vlcluster+: { annotations: annotations } },
    // VLCluster annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vlcluster+: { annotations+: annotations } },
    // Create VLCluster CR
    //
    // Default: `false`
    withEnabled(enabled): { vlcluster+: { enabled: enabled } },
    withIngress(ingress): { vlcluster+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vlcluster+: { ingress+: ingress } },
    // VLCluster labels
    withLabels(labels): { vlcluster+: { labels: labels } },
    // VLCluster labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vlcluster+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vlcluster+: { namespaceOverride: namespaceOverride } },
    withRoute(route): { vlcluster+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vlcluster+: { route+: route } },
    // Full spec for VLCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vlclusterspec)
    withSpec(spec): { vlcluster+: { spec: spec } },
    // Full spec for VLCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vlclusterspec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vlcluster+: { spec+: spec } },
  },
  vldistributed: {
    // Full spec for VLDistributed CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vldistributedspec). With `backendType: VLSingle`, set `zoneCommon.vlcluster` to `null` and configure `zoneCommon.vlsingle` instead
    spec: {
      // Transforms each element using the function f.
      mapZones(f): { vldistributed+: { spec+: { zones: std.map(f, super.zones) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapZonesByName(name, transformFunc): { vldistributed+: { spec+: { zones: [if c.name == name then transformFunc(c) else c for c in super.zones] } } },
      vmauth: {
        spec: {
          // Default: `"8427"`
          withPort(port): { vldistributed+: { spec+: { vmauth+: { spec+: { port: port } } } } },
        },
        withSpec(spec): { vldistributed+: { spec+: { vmauth+: { spec: spec } } } },
        // **Note:** This function merges passed data with existing values
        withSpecMixin(spec): { vldistributed+: { spec+: { vmauth+: { spec+: spec } } } },
      },
      withVmauth(vmauth): { vldistributed+: { spec+: { vmauth: vmauth } } },
      // **Note:** This function merges passed data with existing values
      withVmauthMixin(vmauth): { vldistributed+: { spec+: { vmauth+: vmauth } } },
      withZoneCommon(zoneCommon): { vldistributed+: { spec+: { zoneCommon: zoneCommon } } },
      // **Note:** This function merges passed data with existing values
      withZoneCommonMixin(zoneCommon): { vldistributed+: { spec+: { zoneCommon+: zoneCommon } } },
      withZones(zones): { vldistributed+: { spec+: { zones: if std.isArray(v=zones) then zones else [zones] } } },
      // **Note:** This function appends passed data to existing values
      withZonesMixin(zones): { vldistributed+: { spec+: { zones+: if std.isArray(v=zones) then zones else [zones] } } },
      zoneCommon: {
        vlcluster: {
          spec: {
            vlinsert: {
              // Default: `2`
              withReplicaCount(replicaCount): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlinsert+: { replicaCount: replicaCount } } } } } } },
            },
            vlselect: {
              // Default: `2`
              withReplicaCount(replicaCount): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlselect+: { replicaCount: replicaCount } } } } } } },
            },
            vlstorage: {
              storage: {
                volumeClaimTemplate: {
                  spec: {
                    resources: {
                      requests: {
                        // Default: `"10Gi"`
                        withStorage(storage): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: { storage: storage } } } } } } } } } } } },
                      },
                      withRequests(requests): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests: requests } } } } } } } } } } },
                      // **Note:** This function merges passed data with existing values
                      withRequestsMixin(requests): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: requests } } } } } } } } } } },
                    },
                    withResources(resources): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources: resources } } } } } } } } } },
                    // **Note:** This function merges passed data with existing values
                    withResourcesMixin(resources): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: resources } } } } } } } } } },
                  },
                  withSpec(spec): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec: spec } } } } } } } } },
                  // **Note:** This function merges passed data with existing values
                  withSpecMixin(spec): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: { spec+: spec } } } } } } } } },
                },
                withVolumeClaimTemplate(volumeClaimTemplate): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate: volumeClaimTemplate } } } } } } } },
                // **Note:** This function merges passed data with existing values
                withVolumeClaimTemplateMixin(volumeClaimTemplate): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: { volumeClaimTemplate+: volumeClaimTemplate } } } } } } } },
              },
              // Default: `2`
              withReplicaCount(replicaCount): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { replicaCount: replicaCount } } } } } } },
              // Default: `"14d"`
              withRetentionPeriod(retentionPeriod): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { retentionPeriod: retentionPeriod } } } } } } },
              withStorage(storage): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage: storage } } } } } } },
              // Default: `"/vl-data"`
              withStorageDataPath(storageDataPath): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storageDataPath: storageDataPath } } } } } } },
              // **Note:** This function merges passed data with existing values
              withStorageMixin(storage): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: { storage+: storage } } } } } } },
            },
            withVlinsert(vlinsert): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlinsert: vlinsert } } } } } },
            // **Note:** This function merges passed data with existing values
            withVlinsertMixin(vlinsert): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlinsert+: vlinsert } } } } } },
            withVlselect(vlselect): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlselect: vlselect } } } } } },
            // **Note:** This function merges passed data with existing values
            withVlselectMixin(vlselect): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlselect+: vlselect } } } } } },
            withVlstorage(vlstorage): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage: vlstorage } } } } } },
            // **Note:** This function merges passed data with existing values
            withVlstorageMixin(vlstorage): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: { vlstorage+: vlstorage } } } } } },
          },
          withSpec(spec): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec: spec } } } } },
          // **Note:** This function merges passed data with existing values
          withSpecMixin(spec): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: { spec+: spec } } } } },
        },
        withVlcluster(vlcluster): { vldistributed+: { spec+: { zoneCommon+: { vlcluster: vlcluster } } } },
        // **Note:** This function merges passed data with existing values
        withVlclusterMixin(vlcluster): { vldistributed+: { spec+: { zoneCommon+: { vlcluster+: vlcluster } } } },
      },
      // Helpers to construct a single item of `zones`.
      zones: {
        // Default: `"zone-0"`
        withName(name): { name: name },
      },
    },
    // VLDistributed annotations
    withAnnotations(annotations): { vldistributed+: { annotations: annotations } },
    // VLDistributed annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vldistributed+: { annotations+: annotations } },
    // Create VLDistributed CR
    //
    // Default: `false`
    withEnabled(enabled): { vldistributed+: { enabled: enabled } },
    // VLDistributed labels
    withLabels(labels): { vldistributed+: { labels: labels } },
    // VLDistributed labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vldistributed+: { labels+: labels } },
    // Full spec for VLDistributed CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vldistributedspec). With `backendType: VLSingle`, set `zoneCommon.vlcluster` to `null` and configure `zoneCommon.vlsingle` instead
    withSpec(spec): { vldistributed+: { spec: spec } },
    // Full spec for VLDistributed CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vldistributedspec). With `backendType: VLSingle`, set `zoneCommon.vlcluster` to `null` and configure `zoneCommon.vlsingle` instead
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vldistributed+: { spec+: spec } },
  },
  vlsingle: {
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { vlsingle+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { vlsingle+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { vlsingle+: { ingress+: { tls: std.map(f, super.tls) } } },
      // Ingress annotations
      withAnnotations(annotations): { vlsingle+: { ingress+: { annotations: annotations } } },
      // Ingress annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vlsingle+: { ingress+: { annotations+: annotations } } },
      // Enable deployment of ingress for server component
      //
      // Default: `false`
      withEnabled(enabled): { vlsingle+: { ingress+: { enabled: enabled } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      withExtraPaths(extraPaths): { vlsingle+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { vlsingle+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Array of host objects
      withHosts(hosts): { vlsingle+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Array of host objects
      //
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { vlsingle+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Ingress controller class name
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { vlsingle+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress extra labels
      withLabels(labels): { vlsingle+: { ingress+: { labels: labels } } },
      // Ingress extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vlsingle+: { ingress+: { labels+: labels } } },
      // Ingress default path
      //
      // Default: `""`
      withPath(path): { vlsingle+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"Prefix"`
      withPathType(pathType): { vlsingle+: { ingress+: { pathType: pathType } } },
      // Array of TLS objects
      withTls(tls): { vlsingle+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // Array of TLS objects
      //
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { vlsingle+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    route: {
      // Transforms each element using the function f.
      mapExtraRules(f): { vlsingle+: { route+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { vlsingle+: { route+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { vlsingle+: { route+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { vlsingle+: { route+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { vlsingle+: { route+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      //
      // Matches for a default rule in HTTPRoute
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"{{ dig \"spec\" \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vlsingle }}"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      // HTTPRoute annotations
      withAnnotations(annotations): { vlsingle+: { route+: { annotations: annotations } } },
      // HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vlsingle+: { route+: { annotations+: annotations } } },
      // Enable deployment of HTTPRoute for server component
      //
      // Default: `false`
      withEnabled(enabled): { vlsingle+: { route+: { enabled: enabled } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      withExtraRules(extraRules): { vlsingle+: { route+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { vlsingle+: { route+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Filters for a default rule in HTTPRoute
      withFilters(filters): { vlsingle+: { route+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // Filters for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { vlsingle+: { route+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Array of hostnames
      withHostnames(hostnames): { vlsingle+: { route+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Array of hostnames
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { vlsingle+: { route+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // HTTPRoute extra labels
      withLabels(labels): { vlsingle+: { route+: { labels: labels } } },
      // HTTPRoute extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vlsingle+: { route+: { labels+: labels } } },
      // Matches for a default rule in HTTPRoute
      withMatches(matches): { vlsingle+: { route+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // Matches for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { vlsingle+: { route+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // HTTPGateway objects refs
      withParentRefs(parentRefs): { vlsingle+: { route+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPGateway objects refs
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { vlsingle+: { route+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Route port
      //
      // Default: `"{{ .Values.vlsingle.spec.port }}"`
      withPort(port): { vlsingle+: { route+: { port: port } } },
    },
    // Full spec for VLSingle CRD. Allowed values describe [here](https://docs.victoriametrics.com/operator/api/#vlsinglespec)
    spec: {
      image: {
        // VictoriaLogs image tag. Defaults to `global.versions.logs` when empty.
        //
        // Default: `""`
        withTag(tag): { vlsingle+: { spec+: { image+: { tag: tag } } } },
      },
      storage: {
        // Transforms each element using the function f.
        mapAccessModes(f): { vlsingle+: { spec+: { storage+: { accessModes: std.map(f, super.accessModes) } } } },
        resources: {
          requests: {
            // Default: `"20Gi"`
            withStorage(storage): { vlsingle+: { spec+: { storage+: { resources+: { requests+: { storage: storage } } } } } },
          },
          withRequests(requests): { vlsingle+: { spec+: { storage+: { resources+: { requests: requests } } } } },
          // **Note:** This function merges passed data with existing values
          withRequestsMixin(requests): { vlsingle+: { spec+: { storage+: { resources+: { requests+: requests } } } } },
        },
        withAccessModes(accessModes): { vlsingle+: { spec+: { storage+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
        // **Note:** This function appends passed data to existing values
        withAccessModesMixin(accessModes): { vlsingle+: { spec+: { storage+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
        withResources(resources): { vlsingle+: { spec+: { storage+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vlsingle+: { spec+: { storage+: { resources+: resources } } } },
      },
      withExtraArgs(extraArgs): { vlsingle+: { spec+: { extraArgs: extraArgs } } },
      // **Note:** This function merges passed data with existing values
      withExtraArgsMixin(extraArgs): { vlsingle+: { spec+: { extraArgs+: extraArgs } } },
      withImage(image): { vlsingle+: { spec+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { vlsingle+: { spec+: { image+: image } } },
      // Default: `"9428"`
      withPort(port): { vlsingle+: { spec+: { port: port } } },
      // Default: `1`
      withReplicaCount(replicaCount): { vlsingle+: { spec+: { replicaCount: replicaCount } } },
      // Data retention period. Possible units character: h(ours), d(ays), w(eeks), y(ears), if no unit character specified - month. The minimum retention period is 24h. See these [docs](https://docs.victoriametrics.com/victoriametrics/single-server-victoriametrics/#retention)
      //
      // Default: `"1"`
      withRetentionPeriod(retentionPeriod): { vlsingle+: { spec+: { retentionPeriod: retentionPeriod } } },
      withStorage(storage): { vlsingle+: { spec+: { storage: storage } } },
      // **Note:** This function merges passed data with existing values
      withStorageMixin(storage): { vlsingle+: { spec+: { storage+: storage } } },
    },
    // VLSingle annotations
    withAnnotations(annotations): { vlsingle+: { annotations: annotations } },
    // VLSingle annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vlsingle+: { annotations+: annotations } },
    // Create VLSingle CR
    //
    // Default: `false`
    withEnabled(enabled): { vlsingle+: { enabled: enabled } },
    withIngress(ingress): { vlsingle+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vlsingle+: { ingress+: ingress } },
    // VLSingle labels
    withLabels(labels): { vlsingle+: { labels: labels } },
    // VLSingle labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vlsingle+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vlsingle+: { namespaceOverride: namespaceOverride } },
    withRoute(route): { vlsingle+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vlsingle+: { route+: route } },
    // Full spec for VLSingle CRD. Allowed values describe [here](https://docs.victoriametrics.com/operator/api/#vlsinglespec)
    withSpec(spec): { vlsingle+: { spec: spec } },
    // Full spec for VLSingle CRD. Allowed values describe [here](https://docs.victoriametrics.com/operator/api/#vlsinglespec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vlsingle+: { spec+: spec } },
  },
  vmagent: {
    // (object) VMAgent ingress configuration
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { vmagent+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { vmagent+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { vmagent+: { ingress+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { vmagent+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vmagent+: { ingress+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { vmagent+: { ingress+: { enabled: enabled } } },
      withExtraPaths(extraPaths): { vmagent+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { vmagent+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      withHosts(hosts): { vmagent+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { vmagent+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withLabels(labels): { vmagent+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vmagent+: { ingress+: { labels+: labels } } },
      // Default: `""`
      withPath(path): { vmagent+: { ingress+: { path: path } } },
      // Default: `"Prefix"`
      withPathType(pathType): { vmagent+: { ingress+: { pathType: pathType } } },
      withTls(tls): { vmagent+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { vmagent+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    // Transforms each element using the function f.
    mapAdditionalRemoteWrites(f): { vmagent+: { additionalRemoteWrites: std.map(f, super.additionalRemoteWrites) } },
    rbac: {
      // Transforms each element using the function f.
      mapRules(f): { vmagent+: { rbac+: { rules: std.map(f, super.rules) } } },
      // Role/RoleBinding annotations
      withAnnotations(annotations): { vmagent+: { rbac+: { annotations: annotations } } },
      // Role/RoleBinding annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vmagent+: { rbac+: { annotations+: annotations } } },
      // Role/RoleBinding labels
      withExtraLabels(extraLabels): { vmagent+: { rbac+: { extraLabels: extraLabels } } },
      // Role/RoleBinding labels
      //
      // **Note:** This function merges passed data with existing values
      withExtraLabelsMixin(extraLabels): { vmagent+: { rbac+: { extraLabels+: extraLabels } } },
      // Defines if ClusterRole or Role with respective bindings should be created
      //
      // Default: `true`
      withNamespaced(namespaced): { vmagent+: { rbac+: { namespaced: namespaced } } },
      // additional rules for a role
      withRules(rules): { vmagent+: { rbac+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // additional rules for a role
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { vmagent+: { rbac+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    // (object) VMAgent route configuration
    route: {
      // Transforms each element using the function f.
      mapExtraRules(f): { vmagent+: { route+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { vmagent+: { route+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { vmagent+: { route+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { vmagent+: { route+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { vmagent+: { route+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      //
      // Matches for a default rule in HTTPRoute
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"{{ dig \"spec\" \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vmagent }}"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      // HTTPRoute annotations
      withAnnotations(annotations): { vmagent+: { route+: { annotations: annotations } } },
      // HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vmagent+: { route+: { annotations+: annotations } } },
      // Enable deployment of HTTPRoute for vmagent component
      //
      // Default: `false`
      withEnabled(enabled): { vmagent+: { route+: { enabled: enabled } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      withExtraRules(extraRules): { vmagent+: { route+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { vmagent+: { route+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Filters for a default rule in HTTPRoute
      withFilters(filters): { vmagent+: { route+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // Filters for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { vmagent+: { route+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Array of hostnames
      withHostnames(hostnames): { vmagent+: { route+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Array of hostnames
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { vmagent+: { route+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // HTTPRoute extra labels
      withLabels(labels): { vmagent+: { route+: { labels: labels } } },
      // HTTPRoute extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vmagent+: { route+: { labels+: labels } } },
      // Matches for a default rule in HTTPRoute
      withMatches(matches): { vmagent+: { route+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // Matches for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { vmagent+: { route+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // HTTPGateway objects refs
      withParentRefs(parentRefs): { vmagent+: { route+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPGateway objects refs
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { vmagent+: { route+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Route port
      //
      // Default: `"{{ .Values.vmagent.spec.port }}"`
      withPort(port): { vmagent+: { route+: { port: port } } },
    },
    // (object) Full spec for VMAgent CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmagentspec)
    spec: {
      extraArgs: {
        // Default: `"true"`
        withPromscrapeStreamParse(promscrapeStreamParse): { vmagent+: { spec+: { extraArgs+: { 'promscrape.streamParse': promscrapeStreamParse } } } },
      },
      withExternalLabels(externalLabels): { vmagent+: { spec+: { externalLabels: externalLabels } } },
      // **Note:** This function merges passed data with existing values
      withExternalLabelsMixin(externalLabels): { vmagent+: { spec+: { externalLabels+: externalLabels } } },
      withExtraArgs(extraArgs): { vmagent+: { spec+: { extraArgs: extraArgs } } },
      // **Note:** This function merges passed data with existing values
      withExtraArgsMixin(extraArgs): { vmagent+: { spec+: { extraArgs+: extraArgs } } },
      // Default: `"8429"`
      withPort(port): { vmagent+: { spec+: { port: port } } },
      // Default: `"20s"`
      withScrapeInterval(scrapeInterval): { vmagent+: { spec+: { scrapeInterval: scrapeInterval } } },
      // Default: `true`
      withSelectAllByDefault(selectAllByDefault): { vmagent+: { spec+: { selectAllByDefault: selectAllByDefault } } },
    },
    // Remote write configuration of VMAgent, allowed parameters defined in a [spec](https://docs.victoriametrics.com/operator/api/#vmagentremotewritespec)
    withAdditionalRemoteWrites(additionalRemoteWrites): { vmagent+: { additionalRemoteWrites: if std.isArray(v=additionalRemoteWrites) then additionalRemoteWrites else [additionalRemoteWrites] } },
    // Remote write configuration of VMAgent, allowed parameters defined in a [spec](https://docs.victoriametrics.com/operator/api/#vmagentremotewritespec)
    //
    // **Note:** This function appends passed data to existing values
    withAdditionalRemoteWritesMixin(additionalRemoteWrites): { vmagent+: { additionalRemoteWrites+: if std.isArray(v=additionalRemoteWrites) then additionalRemoteWrites else [additionalRemoteWrites] } },
    // VMAgent annotations
    withAnnotations(annotations): { vmagent+: { annotations: annotations } },
    // VMAgent annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vmagent+: { annotations+: annotations } },
    // Create VMAgent CR
    //
    // Default: `true`
    withEnabled(enabled): { vmagent+: { enabled: enabled } },
    // (object) VMAgent ingress configuration
    withIngress(ingress): { vmagent+: { ingress: ingress } },
    // (object) VMAgent ingress configuration
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vmagent+: { ingress+: ingress } },
    // VMAgent labels
    withLabels(labels): { vmagent+: { labels: labels } },
    // VMAgent labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vmagent+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vmagent+: { namespaceOverride: namespaceOverride } },
    withRbac(rbac): { vmagent+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { vmagent+: { rbac+: rbac } },
    // (object) VMAgent route configuration
    withRoute(route): { vmagent+: { route: route } },
    // (object) VMAgent route configuration
    //
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vmagent+: { route+: route } },
    // (object) Full spec for VMAgent CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmagentspec)
    withSpec(spec): { vmagent+: { spec: spec } },
    // (object) Full spec for VMAgent CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmagentspec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vmagent+: { spec+: spec } },
  },
  vmalert: {
    // (object) VMAlert ingress config
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { vmalert+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { vmalert+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { vmalert+: { ingress+: { tls: std.map(f, super.tls) } } },
      withAnnotations(annotations): { vmalert+: { ingress+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vmalert+: { ingress+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { vmalert+: { ingress+: { enabled: enabled } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      withExtraPaths(extraPaths): { vmalert+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { vmalert+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      withHosts(hosts): { vmalert+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { vmalert+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withLabels(labels): { vmalert+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vmalert+: { ingress+: { labels+: labels } } },
      // Default: `""`
      withPath(path): { vmalert+: { ingress+: { path: path } } },
      // Default: `"Prefix"`
      withPathType(pathType): { vmalert+: { ingress+: { pathType: pathType } } },
      withTls(tls): { vmalert+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { vmalert+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    // (object) VMAlert route configuration
    route: {
      // Transforms each element using the function f.
      mapExtraRules(f): { vmalert+: { route+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { vmalert+: { route+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { vmalert+: { route+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { vmalert+: { route+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { vmalert+: { route+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      //
      // Matches for a default rule in HTTPRoute
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"{{ dig \"spec\" \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vmalert }}"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      // HTTPRoute annotations
      withAnnotations(annotations): { vmalert+: { route+: { annotations: annotations } } },
      // HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vmalert+: { route+: { annotations+: annotations } } },
      // Enable deployment of HTTPRoute for vmalert component
      //
      // Default: `false`
      withEnabled(enabled): { vmalert+: { route+: { enabled: enabled } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      withExtraRules(extraRules): { vmalert+: { route+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { vmalert+: { route+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Filters for a default rule in HTTPRoute
      withFilters(filters): { vmalert+: { route+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // Filters for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { vmalert+: { route+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Array of hostnames
      withHostnames(hostnames): { vmalert+: { route+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Array of hostnames
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { vmalert+: { route+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // HTTPRoute extra labels
      withLabels(labels): { vmalert+: { route+: { labels: labels } } },
      // HTTPRoute extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vmalert+: { route+: { labels+: labels } } },
      // Matches for a default rule in HTTPRoute
      withMatches(matches): { vmalert+: { route+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // Matches for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { vmalert+: { route+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // HTTPGateway objects refs
      withParentRefs(parentRefs): { vmalert+: { route+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPGateway objects refs
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { vmalert+: { route+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Route port
      //
      // Default: `"{{ .Values.vmalert.spec.port }}"`
      withPort(port): { vmalert+: { route+: { port: port } } },
    },
    // (object) Full spec for VMAlert CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmalertspec)
    spec: {
      extraArgs: {
        // Default: `"/"`
        withHttpPathPrefix(httpPathPrefix): { vmalert+: { spec+: { extraArgs+: { 'http.pathPrefix': httpPathPrefix } } } },
      },
      // Default: `"20s"`
      withEvaluationInterval(evaluationInterval): { vmalert+: { spec+: { evaluationInterval: evaluationInterval } } },
      withExternalLabels(externalLabels): { vmalert+: { spec+: { externalLabels: externalLabels } } },
      // **Note:** This function merges passed data with existing values
      withExternalLabelsMixin(externalLabels): { vmalert+: { spec+: { externalLabels+: externalLabels } } },
      withExtraArgs(extraArgs): { vmalert+: { spec+: { extraArgs: extraArgs } } },
      // **Note:** This function merges passed data with existing values
      withExtraArgsMixin(extraArgs): { vmalert+: { spec+: { extraArgs+: extraArgs } } },
      // Default: `"8080"`
      withPort(port): { vmalert+: { spec+: { port: port } } },
      // Default: `true`
      withSelectAllByDefault(selectAllByDefault): { vmalert+: { spec+: { selectAllByDefault: selectAllByDefault } } },
    },
    // Allows to configure static notifiers, discover notifiers via Consul and DNS, see specification [here](https://docs.victoriametrics.com/victoriametrics/vmalert/#notifier-configuration-file). This configuration will be created as separate secret and mounted to VMAlert pod.
    withAdditionalNotifierConfigs(additionalNotifierConfigs): { vmalert+: { additionalNotifierConfigs: additionalNotifierConfigs } },
    // Allows to configure static notifiers, discover notifiers via Consul and DNS, see specification [here](https://docs.victoriametrics.com/victoriametrics/vmalert/#notifier-configuration-file). This configuration will be created as separate secret and mounted to VMAlert pod.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalNotifierConfigsMixin(additionalNotifierConfigs): { vmalert+: { additionalNotifierConfigs+: additionalNotifierConfigs } },
    // VMAlert annotations
    withAnnotations(annotations): { vmalert+: { annotations: annotations } },
    // VMAlert annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vmalert+: { annotations+: annotations } },
    // Create VMAlert CR
    //
    // Default: `true`
    withEnabled(enabled): { vmalert+: { enabled: enabled } },
    // (object) VMAlert ingress config
    withIngress(ingress): { vmalert+: { ingress: ingress } },
    // (object) VMAlert ingress config
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vmalert+: { ingress+: ingress } },
    // VMAlert labels
    withLabels(labels): { vmalert+: { labels: labels } },
    // VMAlert labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vmalert+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vmalert+: { namespaceOverride: namespaceOverride } },
    // (object) Settings added to every notifier generated for the chart's alertmanager, e.g. `tlsConfig` or `basicAuth`. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmalertnotifierspec). Not supported with `additionalNotifierConfigs`
    withNotifierConfig(notifierConfig): { vmalert+: { notifierConfig: notifierConfig } },
    // (object) Settings added to every notifier generated for the chart's alertmanager, e.g. `tlsConfig` or `basicAuth`. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmalertnotifierspec). Not supported with `additionalNotifierConfigs`
    //
    // **Note:** This function merges passed data with existing values
    withNotifierConfigMixin(notifierConfig): { vmalert+: { notifierConfig+: notifierConfig } },
    // Controls whether VMAlert should use VMAgent or VMInsert as a target for remotewrite
    //
    // Default: `false`
    withRemoteWriteVMAgent(remoteWriteVMAgent): { vmalert+: { remoteWriteVMAgent: remoteWriteVMAgent } },
    // (object) VMAlert route configuration
    withRoute(route): { vmalert+: { route: route } },
    // (object) VMAlert route configuration
    //
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vmalert+: { route+: route } },
    // (object) Full spec for VMAlert CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmalertspec)
    withSpec(spec): { vmalert+: { spec: spec } },
    // (object) Full spec for VMAlert CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmalertspec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vmalert+: { spec+: spec } },
    // (object) Extra VMAlert annotation templates
    withTemplateFiles(templateFiles): { vmalert+: { templateFiles: templateFiles } },
    // (object) Extra VMAlert annotation templates
    //
    // **Note:** This function merges passed data with existing values
    withTemplateFilesMixin(templateFiles): { vmalert+: { templateFiles+: templateFiles } },
  },
  vmauth: {
    // (object) Full spec for VMAuth CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmauthspec) If `unauthorizedUserAccessSpec.url_map`, `.url_prefix` and `.targetRefs` are all left unset, the chart automatically routes to vmsingle/vmcluster (or `external.vm.read`/`external.vm.write`) using `targetRefs` with `crd` references, so the operator derives all backend routes (e.g. `/admin/tenants`) automatically. Set `url_map`, `url_prefix` or `targetRefs` explicitly to take full control of routing instead. It's possible to use given below predefined variables in a custom spec: * `{{ .vm.read }}` - parsed vmselect, vmsingle or external.vm.read URL * `{{ .vm.write }}` - parsed vminsert, vmsingle or external.vm.write URL * `{{ .vl.read }}` - parsed vlselect, vlsingle or external.vl.read URL * `{{ .vl.write }}` - parsed vlinsert, vlsingle or external.vl.write URL * `{{ .vt.read }}` - parsed vtselect, vtsingle or external.vt.read URL * `{{ .vt.write }}` - parsed vtinsert, vtsingle or external.vt.write URL
    spec: {
      unauthorizedUserAccessSpec: {
        // Flag, that allows to disable default VMAuth unauthorized user access config
        //
        // Default: `false`
        withDisabled(disabled): { vmauth+: { spec+: { unauthorizedUserAccessSpec+: { disabled: disabled } } } },
        // Default: `true`
        withDiscoverBackendIps(discoverBackendIps): { vmauth+: { spec+: { unauthorizedUserAccessSpec+: { discover_backend_ips: discoverBackendIps } } } },
      },
      // Default: `"8427"`
      withPort(port): { vmauth+: { spec+: { port: port } } },
      withUnauthorizedUserAccessSpec(unauthorizedUserAccessSpec): { vmauth+: { spec+: { unauthorizedUserAccessSpec: unauthorizedUserAccessSpec } } },
      // **Note:** This function merges passed data with existing values
      withUnauthorizedUserAccessSpecMixin(unauthorizedUserAccessSpec): { vmauth+: { spec+: { unauthorizedUserAccessSpec+: unauthorizedUserAccessSpec } } },
    },
    // VMAuth annotations
    withAnnotations(annotations): { vmauth+: { annotations: annotations } },
    // VMAuth annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vmauth+: { annotations+: annotations } },
    // Enable VMAuth CR
    //
    // Default: `false`
    withEnabled(enabled): { vmauth+: { enabled: enabled } },
    // VMAuth labels
    withLabels(labels): { vmauth+: { labels: labels } },
    // VMAuth labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vmauth+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vmauth+: { namespaceOverride: namespaceOverride } },
    // (object) Full spec for VMAuth CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmauthspec) If `unauthorizedUserAccessSpec.url_map`, `.url_prefix` and `.targetRefs` are all left unset, the chart automatically routes to vmsingle/vmcluster (or `external.vm.read`/`external.vm.write`) using `targetRefs` with `crd` references, so the operator derives all backend routes (e.g. `/admin/tenants`) automatically. Set `url_map`, `url_prefix` or `targetRefs` explicitly to take full control of routing instead. It's possible to use given below predefined variables in a custom spec: * `{{ .vm.read }}` - parsed vmselect, vmsingle or external.vm.read URL * `{{ .vm.write }}` - parsed vminsert, vmsingle or external.vm.write URL * `{{ .vl.read }}` - parsed vlselect, vlsingle or external.vl.read URL * `{{ .vl.write }}` - parsed vlinsert, vlsingle or external.vl.write URL * `{{ .vt.read }}` - parsed vtselect, vtsingle or external.vt.read URL * `{{ .vt.write }}` - parsed vtinsert, vtsingle or external.vt.write URL
    withSpec(spec): { vmauth+: { spec: spec } },
    // (object) Full spec for VMAuth CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmauthspec) If `unauthorizedUserAccessSpec.url_map`, `.url_prefix` and `.targetRefs` are all left unset, the chart automatically routes to vmsingle/vmcluster (or `external.vm.read`/`external.vm.write`) using `targetRefs` with `crd` references, so the operator derives all backend routes (e.g. `/admin/tenants`) automatically. Set `url_map`, `url_prefix` or `targetRefs` explicitly to take full control of routing instead. It's possible to use given below predefined variables in a custom spec: * `{{ .vm.read }}` - parsed vmselect, vmsingle or external.vm.read URL * `{{ .vm.write }}` - parsed vminsert, vmsingle or external.vm.write URL * `{{ .vl.read }}` - parsed vlselect, vlsingle or external.vl.read URL * `{{ .vl.write }}` - parsed vlinsert, vlsingle or external.vl.write URL * `{{ .vt.read }}` - parsed vtselect, vtsingle or external.vt.read URL * `{{ .vt.write }}` - parsed vtinsert, vtsingle or external.vt.write URL
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vmauth+: { spec+: spec } },
  },
  vmcluster: {
    ingress: {
      insert: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vmcluster+: { ingress+: { insert+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vmcluster+: { ingress+: { insert+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vmcluster+: { ingress+: { insert+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vmcluster+: { ingress+: { insert+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vmcluster+: { ingress+: { insert+: { annotations+: annotations } } } },
        // Enable deployment of ingress for server component
        //
        // Default: `false`
        withEnabled(enabled): { vmcluster+: { ingress+: { insert+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vmcluster+: { ingress+: { insert+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vmcluster+: { ingress+: { insert+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vmcluster+: { ingress+: { insert+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vmcluster+: { ingress+: { insert+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vmcluster+: { ingress+: { insert+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vmcluster+: { ingress+: { insert+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vmcluster+: { ingress+: { insert+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vmcluster.spec.vminsert }}"`
        withPath(path): { vmcluster+: { ingress+: { insert+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vmcluster+: { ingress+: { insert+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vmcluster+: { ingress+: { insert+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vmcluster+: { ingress+: { insert+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      select: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vmcluster+: { ingress+: { select+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vmcluster+: { ingress+: { select+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vmcluster+: { ingress+: { select+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vmcluster+: { ingress+: { select+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vmcluster+: { ingress+: { select+: { annotations+: annotations } } } },
        // Enable deployment of ingress for server component
        //
        // Default: `false`
        withEnabled(enabled): { vmcluster+: { ingress+: { select+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vmcluster+: { ingress+: { select+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vmcluster+: { ingress+: { select+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vmcluster+: { ingress+: { select+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vmcluster+: { ingress+: { select+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vmcluster+: { ingress+: { select+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vmcluster+: { ingress+: { select+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vmcluster+: { ingress+: { select+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vmcluster.spec.vmselect }}"`
        withPath(path): { vmcluster+: { ingress+: { select+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vmcluster+: { ingress+: { select+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vmcluster+: { ingress+: { select+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vmcluster+: { ingress+: { select+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      storage: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vmcluster+: { ingress+: { storage+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vmcluster+: { ingress+: { storage+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vmcluster+: { ingress+: { storage+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vmcluster+: { ingress+: { storage+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vmcluster+: { ingress+: { storage+: { annotations+: annotations } } } },
        // Enable deployment of ingress for server component
        //
        // Default: `false`
        withEnabled(enabled): { vmcluster+: { ingress+: { storage+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vmcluster+: { ingress+: { storage+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vmcluster+: { ingress+: { storage+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vmcluster+: { ingress+: { storage+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vmcluster+: { ingress+: { storage+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vmcluster+: { ingress+: { storage+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vmcluster+: { ingress+: { storage+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vmcluster+: { ingress+: { storage+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `""`
        withPath(path): { vmcluster+: { ingress+: { storage+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vmcluster+: { ingress+: { storage+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vmcluster+: { ingress+: { storage+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vmcluster+: { ingress+: { storage+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      withInsert(insert): { vmcluster+: { ingress+: { insert: insert } } },
      // **Note:** This function merges passed data with existing values
      withInsertMixin(insert): { vmcluster+: { ingress+: { insert+: insert } } },
      withSelect(select): { vmcluster+: { ingress+: { select: select } } },
      // **Note:** This function merges passed data with existing values
      withSelectMixin(select): { vmcluster+: { ingress+: { select+: select } } },
      withStorage(storage): { vmcluster+: { ingress+: { storage: storage } } },
      // **Note:** This function merges passed data with existing values
      withStorageMixin(storage): { vmcluster+: { ingress+: { storage+: storage } } },
    },
    route: {
      insert: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vmcluster+: { route+: { insert+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vmcluster+: { route+: { insert+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vmcluster+: { route+: { insert+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vmcluster+: { route+: { insert+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vmcluster+: { route+: { insert+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vmcluster.spec.vminsert }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vmcluster+: { route+: { insert+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vmcluster+: { route+: { insert+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for insert component
        //
        // Default: `false`
        withEnabled(enabled): { vmcluster+: { route+: { insert+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vmcluster+: { route+: { insert+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vmcluster+: { route+: { insert+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vmcluster+: { route+: { insert+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vmcluster+: { route+: { insert+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vmcluster+: { route+: { insert+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vmcluster+: { route+: { insert+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vmcluster+: { route+: { insert+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vmcluster+: { route+: { insert+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vmcluster+: { route+: { insert+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vmcluster+: { route+: { insert+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vmcluster+: { route+: { insert+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vmcluster+: { route+: { insert+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vmcluster.spec.vminsert.port }}"`
        withPort(port): { vmcluster+: { route+: { insert+: { port: port } } } },
      },
      select: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vmcluster+: { route+: { select+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vmcluster+: { route+: { select+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vmcluster+: { route+: { select+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vmcluster+: { route+: { select+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vmcluster+: { route+: { select+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vmcluster.spec.vmselect }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vmcluster+: { route+: { select+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vmcluster+: { route+: { select+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for select component
        //
        // Default: `false`
        withEnabled(enabled): { vmcluster+: { route+: { select+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vmcluster+: { route+: { select+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vmcluster+: { route+: { select+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vmcluster+: { route+: { select+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vmcluster+: { route+: { select+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vmcluster+: { route+: { select+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vmcluster+: { route+: { select+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vmcluster+: { route+: { select+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vmcluster+: { route+: { select+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vmcluster+: { route+: { select+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vmcluster+: { route+: { select+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vmcluster+: { route+: { select+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vmcluster+: { route+: { select+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vmcluster.spec.vmselect.port }}"`
        withPort(port): { vmcluster+: { route+: { select+: { port: port } } } },
      },
      storage: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vmcluster+: { route+: { storage+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vmcluster+: { route+: { storage+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vmcluster+: { route+: { storage+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vmcluster+: { route+: { storage+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vmcluster+: { route+: { storage+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vmcluster.spec.vmstorage }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vmcluster+: { route+: { storage+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vmcluster+: { route+: { storage+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for storage component
        //
        // Default: `false`
        withEnabled(enabled): { vmcluster+: { route+: { storage+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vmcluster+: { route+: { storage+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vmcluster+: { route+: { storage+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vmcluster+: { route+: { storage+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vmcluster+: { route+: { storage+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vmcluster+: { route+: { storage+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vmcluster+: { route+: { storage+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vmcluster+: { route+: { storage+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vmcluster+: { route+: { storage+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vmcluster+: { route+: { storage+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vmcluster+: { route+: { storage+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vmcluster+: { route+: { storage+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vmcluster+: { route+: { storage+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vmcluster.spec.vmstorage.port }}"`
        withPort(port): { vmcluster+: { route+: { storage+: { port: port } } } },
      },
      withInsert(insert): { vmcluster+: { route+: { insert: insert } } },
      // **Note:** This function merges passed data with existing values
      withInsertMixin(insert): { vmcluster+: { route+: { insert+: insert } } },
      withSelect(select): { vmcluster+: { route+: { select: select } } },
      // **Note:** This function merges passed data with existing values
      withSelectMixin(select): { vmcluster+: { route+: { select+: select } } },
      withStorage(storage): { vmcluster+: { route+: { storage: storage } } },
      // **Note:** This function merges passed data with existing values
      withStorageMixin(storage): { vmcluster+: { route+: { storage+: storage } } },
    },
    // Full spec for VMCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmclusterspec)
    spec: {
      vminsert: {
        // Set this value to false to disable VMInsert
        //
        // Default: `true`
        withEnabled(enabled): { vmcluster+: { spec+: { vminsert+: { enabled: enabled } } } },
        withExtraArgs(extraArgs): { vmcluster+: { spec+: { vminsert+: { extraArgs: extraArgs } } } },
        // **Note:** This function merges passed data with existing values
        withExtraArgsMixin(extraArgs): { vmcluster+: { spec+: { vminsert+: { extraArgs+: extraArgs } } } },
        // Default: `"8480"`
        withPort(port): { vmcluster+: { spec+: { vminsert+: { port: port } } } },
        // Default: `2`
        withReplicaCount(replicaCount): { vmcluster+: { spec+: { vminsert+: { replicaCount: replicaCount } } } },
        withResources(resources): { vmcluster+: { spec+: { vminsert+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vmcluster+: { spec+: { vminsert+: { resources+: resources } } } },
      },
      vmselect: {
        storage: {
          volumeClaimTemplate: {
            spec: {
              resources: {
                requests: {
                  // Default: `"2Gi"`
                  withStorage(storage): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: { storage: storage } } } } } } } } },
                },
                withRequests(requests): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests: requests } } } } } } } },
                // **Note:** This function merges passed data with existing values
                withRequestsMixin(requests): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: requests } } } } } } } },
              },
              withResources(resources): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources: resources } } } } } } },
              // **Note:** This function merges passed data with existing values
              withResourcesMixin(resources): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: resources } } } } } } },
            },
            withSpec(spec): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec: spec } } } } } },
            // **Note:** This function merges passed data with existing values
            withSpecMixin(spec): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: spec } } } } } },
          },
          withVolumeClaimTemplate(volumeClaimTemplate): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate: volumeClaimTemplate } } } } },
          // **Note:** This function merges passed data with existing values
          withVolumeClaimTemplateMixin(volumeClaimTemplate): { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: volumeClaimTemplate } } } } },
        },
        // Default: `"/select-cache"`
        withCacheMountPath(cacheMountPath): { vmcluster+: { spec+: { vmselect+: { cacheMountPath: cacheMountPath } } } },
        // Set this value to false to disable VMSelect
        //
        // Default: `true`
        withEnabled(enabled): { vmcluster+: { spec+: { vmselect+: { enabled: enabled } } } },
        withExtraArgs(extraArgs): { vmcluster+: { spec+: { vmselect+: { extraArgs: extraArgs } } } },
        // **Note:** This function merges passed data with existing values
        withExtraArgsMixin(extraArgs): { vmcluster+: { spec+: { vmselect+: { extraArgs+: extraArgs } } } },
        // Default: `"8481"`
        withPort(port): { vmcluster+: { spec+: { vmselect+: { port: port } } } },
        // Default: `2`
        withReplicaCount(replicaCount): { vmcluster+: { spec+: { vmselect+: { replicaCount: replicaCount } } } },
        withResources(resources): { vmcluster+: { spec+: { vmselect+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vmcluster+: { spec+: { vmselect+: { resources+: resources } } } },
        withStorage(storage): { vmcluster+: { spec+: { vmselect+: { storage: storage } } } },
        // **Note:** This function merges passed data with existing values
        withStorageMixin(storage): { vmcluster+: { spec+: { vmselect+: { storage+: storage } } } },
      },
      vmstorage: {
        storage: {
          volumeClaimTemplate: {
            spec: {
              resources: {
                requests: {
                  // Default: `"10Gi"`
                  withStorage(storage): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: { storage: storage } } } } } } } } },
                },
                withRequests(requests): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests: requests } } } } } } } },
                // **Note:** This function merges passed data with existing values
                withRequestsMixin(requests): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: requests } } } } } } } },
              },
              withResources(resources): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources: resources } } } } } } },
              // **Note:** This function merges passed data with existing values
              withResourcesMixin(resources): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: resources } } } } } } },
            },
            withSpec(spec): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec: spec } } } } } },
            // **Note:** This function merges passed data with existing values
            withSpecMixin(spec): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: spec } } } } } },
          },
          withVolumeClaimTemplate(volumeClaimTemplate): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate: volumeClaimTemplate } } } } },
          // **Note:** This function merges passed data with existing values
          withVolumeClaimTemplateMixin(volumeClaimTemplate): { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: volumeClaimTemplate } } } } },
        },
        // Default: `2`
        withReplicaCount(replicaCount): { vmcluster+: { spec+: { vmstorage+: { replicaCount: replicaCount } } } },
        withResources(resources): { vmcluster+: { spec+: { vmstorage+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vmcluster+: { spec+: { vmstorage+: { resources+: resources } } } },
        withStorage(storage): { vmcluster+: { spec+: { vmstorage+: { storage: storage } } } },
        // Default: `"/vm-data"`
        withStorageDataPath(storageDataPath): { vmcluster+: { spec+: { vmstorage+: { storageDataPath: storageDataPath } } } },
        // **Note:** This function merges passed data with existing values
        withStorageMixin(storage): { vmcluster+: { spec+: { vmstorage+: { storage+: storage } } } },
      },
      // Default: `2`
      withReplicationFactor(replicationFactor): { vmcluster+: { spec+: { replicationFactor: replicationFactor } } },
      // Data retention period. Possible units character: h(ours), d(ays), w(eeks), y(ears), if no unit character specified - month. The minimum retention period is 24h. See these [docs](https://docs.victoriametrics.com/victoriametrics/single-server-victoriametrics/#retention)
      //
      // Default: `"1"`
      withRetentionPeriod(retentionPeriod): { vmcluster+: { spec+: { retentionPeriod: retentionPeriod } } },
      withVminsert(vminsert): { vmcluster+: { spec+: { vminsert: vminsert } } },
      // **Note:** This function merges passed data with existing values
      withVminsertMixin(vminsert): { vmcluster+: { spec+: { vminsert+: vminsert } } },
      withVmselect(vmselect): { vmcluster+: { spec+: { vmselect: vmselect } } },
      // **Note:** This function merges passed data with existing values
      withVmselectMixin(vmselect): { vmcluster+: { spec+: { vmselect+: vmselect } } },
      withVmstorage(vmstorage): { vmcluster+: { spec+: { vmstorage: vmstorage } } },
      // **Note:** This function merges passed data with existing values
      withVmstorageMixin(vmstorage): { vmcluster+: { spec+: { vmstorage+: vmstorage } } },
    },
    // VMCluster annotations
    withAnnotations(annotations): { vmcluster+: { annotations: annotations } },
    // VMCluster annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vmcluster+: { annotations+: annotations } },
    // Create VMCluster CR
    //
    // Default: `false`
    withEnabled(enabled): { vmcluster+: { enabled: enabled } },
    withIngress(ingress): { vmcluster+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vmcluster+: { ingress+: ingress } },
    // VMCluster labels
    withLabels(labels): { vmcluster+: { labels: labels } },
    // VMCluster labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vmcluster+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vmcluster+: { namespaceOverride: namespaceOverride } },
    withRoute(route): { vmcluster+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vmcluster+: { route+: route } },
    // Full spec for VMCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmclusterspec)
    withSpec(spec): { vmcluster+: { spec: spec } },
    // Full spec for VMCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmclusterspec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vmcluster+: { spec+: spec } },
  },
  vmdistributed: {
    // Full spec for VMDistributed CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmdistributedspec). With `backendType: VMSingle`, set `zoneCommon.vmcluster` to `null` and configure `zoneCommon.vmsingle` instead
    spec: {
      // Transforms each element using the function f.
      mapZones(f): { vmdistributed+: { spec+: { zones: std.map(f, super.zones) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapZonesByName(name, transformFunc): { vmdistributed+: { spec+: { zones: [if c.name == name then transformFunc(c) else c for c in super.zones] } } },
      vmauth: {
        spec: {
          // Default: `"8427"`
          withPort(port): { vmdistributed+: { spec+: { vmauth+: { spec+: { port: port } } } } },
        },
        withSpec(spec): { vmdistributed+: { spec+: { vmauth+: { spec: spec } } } },
        // **Note:** This function merges passed data with existing values
        withSpecMixin(spec): { vmdistributed+: { spec+: { vmauth+: { spec+: spec } } } },
      },
      withVmauth(vmauth): { vmdistributed+: { spec+: { vmauth: vmauth } } },
      // **Note:** This function merges passed data with existing values
      withVmauthMixin(vmauth): { vmdistributed+: { spec+: { vmauth+: vmauth } } },
      withZoneCommon(zoneCommon): { vmdistributed+: { spec+: { zoneCommon: zoneCommon } } },
      // **Note:** This function merges passed data with existing values
      withZoneCommonMixin(zoneCommon): { vmdistributed+: { spec+: { zoneCommon+: zoneCommon } } },
      withZones(zones): { vmdistributed+: { spec+: { zones: if std.isArray(v=zones) then zones else [zones] } } },
      // **Note:** This function appends passed data to existing values
      withZonesMixin(zones): { vmdistributed+: { spec+: { zones+: if std.isArray(v=zones) then zones else [zones] } } },
      zoneCommon: {
        vmcluster: {
          spec: {
            vminsert: {
              // Default: `2`
              withReplicaCount(replicaCount): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vminsert+: { replicaCount: replicaCount } } } } } } },
            },
            vmselect: {
              storage: {
                volumeClaimTemplate: {
                  spec: {
                    resources: {
                      requests: {
                        // Default: `"2Gi"`
                        withStorage(storage): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: { storage: storage } } } } } } } } } } } },
                      },
                      withRequests(requests): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests: requests } } } } } } } } } } },
                      // **Note:** This function merges passed data with existing values
                      withRequestsMixin(requests): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: requests } } } } } } } } } } },
                    },
                    withResources(resources): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources: resources } } } } } } } } } },
                    // **Note:** This function merges passed data with existing values
                    withResourcesMixin(resources): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: resources } } } } } } } } } },
                  },
                  withSpec(spec): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec: spec } } } } } } } } },
                  // **Note:** This function merges passed data with existing values
                  withSpecMixin(spec): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: { spec+: spec } } } } } } } } },
                },
                withVolumeClaimTemplate(volumeClaimTemplate): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate: volumeClaimTemplate } } } } } } } },
                // **Note:** This function merges passed data with existing values
                withVolumeClaimTemplateMixin(volumeClaimTemplate): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: { volumeClaimTemplate+: volumeClaimTemplate } } } } } } } },
              },
              // Default: `"/select-cache"`
              withCacheMountPath(cacheMountPath): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { cacheMountPath: cacheMountPath } } } } } } },
              // Default: `2`
              withReplicaCount(replicaCount): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { replicaCount: replicaCount } } } } } } },
              withStorage(storage): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage: storage } } } } } } },
              // **Note:** This function merges passed data with existing values
              withStorageMixin(storage): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: { storage+: storage } } } } } } },
            },
            vmstorage: {
              storage: {
                volumeClaimTemplate: {
                  spec: {
                    resources: {
                      requests: {
                        // Default: `"10Gi"`
                        withStorage(storage): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: { storage: storage } } } } } } } } } } } },
                      },
                      withRequests(requests): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests: requests } } } } } } } } } } },
                      // **Note:** This function merges passed data with existing values
                      withRequestsMixin(requests): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: requests } } } } } } } } } } },
                    },
                    withResources(resources): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources: resources } } } } } } } } } },
                    // **Note:** This function merges passed data with existing values
                    withResourcesMixin(resources): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: resources } } } } } } } } } },
                  },
                  withSpec(spec): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec: spec } } } } } } } } },
                  // **Note:** This function merges passed data with existing values
                  withSpecMixin(spec): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: { spec+: spec } } } } } } } } },
                },
                withVolumeClaimTemplate(volumeClaimTemplate): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate: volumeClaimTemplate } } } } } } } },
                // **Note:** This function merges passed data with existing values
                withVolumeClaimTemplateMixin(volumeClaimTemplate): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: { volumeClaimTemplate+: volumeClaimTemplate } } } } } } } },
              },
              // Default: `2`
              withReplicaCount(replicaCount): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { replicaCount: replicaCount } } } } } } },
              withStorage(storage): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage: storage } } } } } } },
              // Default: `"/vm-data"`
              withStorageDataPath(storageDataPath): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storageDataPath: storageDataPath } } } } } } },
              // **Note:** This function merges passed data with existing values
              withStorageMixin(storage): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: { storage+: storage } } } } } } },
            },
            withVminsert(vminsert): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vminsert: vminsert } } } } } },
            // **Note:** This function merges passed data with existing values
            withVminsertMixin(vminsert): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vminsert+: vminsert } } } } } },
            withVmselect(vmselect): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect: vmselect } } } } } },
            // **Note:** This function merges passed data with existing values
            withVmselectMixin(vmselect): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmselect+: vmselect } } } } } },
            withVmstorage(vmstorage): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage: vmstorage } } } } } },
            // **Note:** This function merges passed data with existing values
            withVmstorageMixin(vmstorage): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: { vmstorage+: vmstorage } } } } } },
          },
          withSpec(spec): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec: spec } } } } },
          // **Note:** This function merges passed data with existing values
          withSpecMixin(spec): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: { spec+: spec } } } } },
        },
        withVmcluster(vmcluster): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster: vmcluster } } } },
        // **Note:** This function merges passed data with existing values
        withVmclusterMixin(vmcluster): { vmdistributed+: { spec+: { zoneCommon+: { vmcluster+: vmcluster } } } },
      },
      // Helpers to construct a single item of `zones`.
      zones: {
        // Default: `"us-east-1"`
        withName(name): { name: name },
      },
    },
    // VMDistributed annotations
    withAnnotations(annotations): { vmdistributed+: { annotations: annotations } },
    // VMDistributed annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vmdistributed+: { annotations+: annotations } },
    // Create VMDistributed CR
    //
    // Default: `false`
    withEnabled(enabled): { vmdistributed+: { enabled: enabled } },
    // VMDistributed labels
    withLabels(labels): { vmdistributed+: { labels: labels } },
    // VMDistributed labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vmdistributed+: { labels+: labels } },
    // Full spec for VMDistributed CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmdistributedspec). With `backendType: VMSingle`, set `zoneCommon.vmcluster` to `null` and configure `zoneCommon.vmsingle` instead
    withSpec(spec): { vmdistributed+: { spec: spec } },
    // Full spec for VMDistributed CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vmdistributedspec). With `backendType: VMSingle`, set `zoneCommon.vmcluster` to `null` and configure `zoneCommon.vmsingle` instead
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vmdistributed+: { spec+: spec } },
  },
  vmsingle: {
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { vmsingle+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { vmsingle+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { vmsingle+: { ingress+: { tls: std.map(f, super.tls) } } },
      // Ingress annotations
      withAnnotations(annotations): { vmsingle+: { ingress+: { annotations: annotations } } },
      // Ingress annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vmsingle+: { ingress+: { annotations+: annotations } } },
      // Enable deployment of ingress for server component
      //
      // Default: `false`
      withEnabled(enabled): { vmsingle+: { ingress+: { enabled: enabled } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      withExtraPaths(extraPaths): { vmsingle+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { vmsingle+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Array of host objects
      withHosts(hosts): { vmsingle+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Array of host objects
      //
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { vmsingle+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Ingress controller class name
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { vmsingle+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress extra labels
      withLabels(labels): { vmsingle+: { ingress+: { labels: labels } } },
      // Ingress extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vmsingle+: { ingress+: { labels+: labels } } },
      // Ingress default path
      //
      // Default: `""`
      withPath(path): { vmsingle+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"Prefix"`
      withPathType(pathType): { vmsingle+: { ingress+: { pathType: pathType } } },
      // Array of TLS objects
      withTls(tls): { vmsingle+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // Array of TLS objects
      //
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { vmsingle+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    route: {
      // Transforms each element using the function f.
      mapExtraRules(f): { vmsingle+: { route+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { vmsingle+: { route+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { vmsingle+: { route+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { vmsingle+: { route+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { vmsingle+: { route+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      //
      // Matches for a default rule in HTTPRoute
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"{{ dig \"spec\" \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vmsingle }}"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      // HTTPRoute annotations
      withAnnotations(annotations): { vmsingle+: { route+: { annotations: annotations } } },
      // HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vmsingle+: { route+: { annotations+: annotations } } },
      // Enable deployment of HTTPRoute for server component
      //
      // Default: `false`
      withEnabled(enabled): { vmsingle+: { route+: { enabled: enabled } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      withExtraRules(extraRules): { vmsingle+: { route+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { vmsingle+: { route+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Filters for a default rule in HTTPRoute
      withFilters(filters): { vmsingle+: { route+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // Filters for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { vmsingle+: { route+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Array of hostnames
      withHostnames(hostnames): { vmsingle+: { route+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Array of hostnames
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { vmsingle+: { route+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // HTTPRoute extra labels
      withLabels(labels): { vmsingle+: { route+: { labels: labels } } },
      // HTTPRoute extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vmsingle+: { route+: { labels+: labels } } },
      // Matches for a default rule in HTTPRoute
      withMatches(matches): { vmsingle+: { route+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // Matches for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { vmsingle+: { route+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // HTTPGateway objects refs
      withParentRefs(parentRefs): { vmsingle+: { route+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPGateway objects refs
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { vmsingle+: { route+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Route port
      //
      // Default: `"{{ .Values.vmsingle.spec.port }}"`
      withPort(port): { vmsingle+: { route+: { port: port } } },
    },
    // Full spec for VMSingle CRD. Allowed values describe [here](https://docs.victoriametrics.com/operator/api/#vmsinglespec)
    spec: {
      storage: {
        // Transforms each element using the function f.
        mapAccessModes(f): { vmsingle+: { spec+: { storage+: { accessModes: std.map(f, super.accessModes) } } } },
        resources: {
          requests: {
            // Default: `"20Gi"`
            withStorage(storage): { vmsingle+: { spec+: { storage+: { resources+: { requests+: { storage: storage } } } } } },
          },
          withRequests(requests): { vmsingle+: { spec+: { storage+: { resources+: { requests: requests } } } } },
          // **Note:** This function merges passed data with existing values
          withRequestsMixin(requests): { vmsingle+: { spec+: { storage+: { resources+: { requests+: requests } } } } },
        },
        withAccessModes(accessModes): { vmsingle+: { spec+: { storage+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
        // **Note:** This function appends passed data to existing values
        withAccessModesMixin(accessModes): { vmsingle+: { spec+: { storage+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
        withResources(resources): { vmsingle+: { spec+: { storage+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vmsingle+: { spec+: { storage+: { resources+: resources } } } },
      },
      withExtraArgs(extraArgs): { vmsingle+: { spec+: { extraArgs: extraArgs } } },
      // **Note:** This function merges passed data with existing values
      withExtraArgsMixin(extraArgs): { vmsingle+: { spec+: { extraArgs+: extraArgs } } },
      // Default: `"8428"`
      withPort(port): { vmsingle+: { spec+: { port: port } } },
      // Default: `1`
      withReplicaCount(replicaCount): { vmsingle+: { spec+: { replicaCount: replicaCount } } },
      // Data retention period. Possible units character: h(ours), d(ays), w(eeks), y(ears), if no unit character specified - month. The minimum retention period is 24h. See these [docs](https://docs.victoriametrics.com/victoriametrics/single-server-victoriametrics/#retention)
      //
      // Default: `"1"`
      withRetentionPeriod(retentionPeriod): { vmsingle+: { spec+: { retentionPeriod: retentionPeriod } } },
      withStorage(storage): { vmsingle+: { spec+: { storage: storage } } },
      // **Note:** This function merges passed data with existing values
      withStorageMixin(storage): { vmsingle+: { spec+: { storage+: storage } } },
    },
    // VMSingle annotations
    withAnnotations(annotations): { vmsingle+: { annotations: annotations } },
    // VMSingle annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vmsingle+: { annotations+: annotations } },
    // Create VMSingle CR
    //
    // Default: `true`
    withEnabled(enabled): { vmsingle+: { enabled: enabled } },
    withIngress(ingress): { vmsingle+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vmsingle+: { ingress+: ingress } },
    // VMSingle labels
    withLabels(labels): { vmsingle+: { labels: labels } },
    // VMSingle labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vmsingle+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vmsingle+: { namespaceOverride: namespaceOverride } },
    withRoute(route): { vmsingle+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vmsingle+: { route+: route } },
    // Full spec for VMSingle CRD. Allowed values describe [here](https://docs.victoriametrics.com/operator/api/#vmsinglespec)
    withSpec(spec): { vmsingle+: { spec: spec } },
    // Full spec for VMSingle CRD. Allowed values describe [here](https://docs.victoriametrics.com/operator/api/#vmsinglespec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vmsingle+: { spec+: spec } },
  },
  vtcluster: {
    ingress: {
      vtinsert: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vtcluster+: { ingress+: { vtinsert+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vtcluster+: { ingress+: { vtinsert+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vtcluster+: { ingress+: { vtinsert+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vtcluster+: { ingress+: { vtinsert+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vtcluster+: { ingress+: { vtinsert+: { annotations+: annotations } } } },
        // Enable deployment of ingress for insert component
        //
        // Default: `false`
        withEnabled(enabled): { vtcluster+: { ingress+: { vtinsert+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vtcluster+: { ingress+: { vtinsert+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vtcluster+: { ingress+: { vtinsert+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vtcluster+: { ingress+: { vtinsert+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vtcluster+: { ingress+: { vtinsert+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vtcluster+: { ingress+: { vtinsert+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vtcluster+: { ingress+: { vtinsert+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vtcluster+: { ingress+: { vtinsert+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vtcluster.spec.vtinsert }}"`
        withPath(path): { vtcluster+: { ingress+: { vtinsert+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vtcluster+: { ingress+: { vtinsert+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vtcluster+: { ingress+: { vtinsert+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vtcluster+: { ingress+: { vtinsert+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      vtselect: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vtcluster+: { ingress+: { vtselect+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vtcluster+: { ingress+: { vtselect+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vtcluster+: { ingress+: { vtselect+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vtcluster+: { ingress+: { vtselect+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vtcluster+: { ingress+: { vtselect+: { annotations+: annotations } } } },
        // Enable deployment of ingress for select component
        //
        // Default: `false`
        withEnabled(enabled): { vtcluster+: { ingress+: { vtselect+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vtcluster+: { ingress+: { vtselect+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vtcluster+: { ingress+: { vtselect+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vtcluster+: { ingress+: { vtselect+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vtcluster+: { ingress+: { vtselect+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vtcluster+: { ingress+: { vtselect+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vtcluster+: { ingress+: { vtselect+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vtcluster+: { ingress+: { vtselect+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vtcluster.spec.vtselect }}"`
        withPath(path): { vtcluster+: { ingress+: { vtselect+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vtcluster+: { ingress+: { vtselect+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vtcluster+: { ingress+: { vtselect+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vtcluster+: { ingress+: { vtselect+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      vtstorage: {
        // Transforms each element using the function f.
        mapExtraPaths(f): { vtcluster+: { ingress+: { vtstorage+: { extraPaths: std.map(f, super.extraPaths) } } } },
        // Transforms each element using the function f.
        mapHosts(f): { vtcluster+: { ingress+: { vtstorage+: { hosts: std.map(f, super.hosts) } } } },
        // Transforms each element using the function f.
        mapTls(f): { vtcluster+: { ingress+: { vtstorage+: { tls: std.map(f, super.tls) } } } },
        // Ingress annotations
        withAnnotations(annotations): { vtcluster+: { ingress+: { vtstorage+: { annotations: annotations } } } },
        // Ingress annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vtcluster+: { ingress+: { vtstorage+: { annotations+: annotations } } } },
        // Enable deployment of ingress for storage component
        //
        // Default: `false`
        withEnabled(enabled): { vtcluster+: { ingress+: { vtstorage+: { enabled: enabled } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        withExtraPaths(extraPaths): { vtcluster+: { ingress+: { vtstorage+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraPathsMixin(extraPaths): { vtcluster+: { ingress+: { vtstorage+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } } },
        // Array of host objects
        withHosts(hosts): { vtcluster+: { ingress+: { vtstorage+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Array of host objects
        //
        // **Note:** This function appends passed data to existing values
        withHostsMixin(hosts): { vtcluster+: { ingress+: { vtstorage+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } } },
        // Ingress controller class name
        //
        // Default: `""`
        withIngressClassName(ingressClassName): { vtcluster+: { ingress+: { vtstorage+: { ingressClassName: ingressClassName } } } },
        // Ingress extra labels
        withLabels(labels): { vtcluster+: { ingress+: { vtstorage+: { labels: labels } } } },
        // Ingress extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vtcluster+: { ingress+: { vtstorage+: { labels+: labels } } } },
        // Ingress default path
        //
        // Default: `""`
        withPath(path): { vtcluster+: { ingress+: { vtstorage+: { path: path } } } },
        // Ingress path type
        //
        // Default: `"Prefix"`
        withPathType(pathType): { vtcluster+: { ingress+: { vtstorage+: { pathType: pathType } } } },
        // Array of TLS objects
        withTls(tls): { vtcluster+: { ingress+: { vtstorage+: { tls: if std.isArray(v=tls) then tls else [tls] } } } },
        // Array of TLS objects
        //
        // **Note:** This function appends passed data to existing values
        withTlsMixin(tls): { vtcluster+: { ingress+: { vtstorage+: { tls+: if std.isArray(v=tls) then tls else [tls] } } } },
      },
      withVtinsert(vtinsert): { vtcluster+: { ingress+: { vtinsert: vtinsert } } },
      // **Note:** This function merges passed data with existing values
      withVtinsertMixin(vtinsert): { vtcluster+: { ingress+: { vtinsert+: vtinsert } } },
      withVtselect(vtselect): { vtcluster+: { ingress+: { vtselect: vtselect } } },
      // **Note:** This function merges passed data with existing values
      withVtselectMixin(vtselect): { vtcluster+: { ingress+: { vtselect+: vtselect } } },
      withVtstorage(vtstorage): { vtcluster+: { ingress+: { vtstorage: vtstorage } } },
      // **Note:** This function merges passed data with existing values
      withVtstorageMixin(vtstorage): { vtcluster+: { ingress+: { vtstorage+: vtstorage } } },
    },
    route: {
      vtinsert: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vtcluster+: { route+: { vtinsert+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vtcluster+: { route+: { vtinsert+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vtcluster+: { route+: { vtinsert+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vtcluster+: { route+: { vtinsert+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vtcluster+: { route+: { vtinsert+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vtcluster.spec.vtinsert }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vtcluster+: { route+: { vtinsert+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vtcluster+: { route+: { vtinsert+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for insert component
        //
        // Default: `false`
        withEnabled(enabled): { vtcluster+: { route+: { vtinsert+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vtcluster+: { route+: { vtinsert+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vtcluster+: { route+: { vtinsert+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vtcluster+: { route+: { vtinsert+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vtcluster+: { route+: { vtinsert+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vtcluster+: { route+: { vtinsert+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vtcluster+: { route+: { vtinsert+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vtcluster+: { route+: { vtinsert+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vtcluster+: { route+: { vtinsert+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vtcluster+: { route+: { vtinsert+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vtcluster+: { route+: { vtinsert+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vtcluster+: { route+: { vtinsert+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vtcluster+: { route+: { vtinsert+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vtcluster.spec.vtinsert.port }}"`
        withPort(port): { vtcluster+: { route+: { vtinsert+: { port: port } } } },
      },
      vtselect: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vtcluster+: { route+: { vtselect+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vtcluster+: { route+: { vtselect+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vtcluster+: { route+: { vtselect+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vtcluster+: { route+: { vtselect+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vtcluster+: { route+: { vtselect+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vtcluster.spec.vtselect }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vtcluster+: { route+: { vtselect+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vtcluster+: { route+: { vtselect+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for select component
        //
        // Default: `false`
        withEnabled(enabled): { vtcluster+: { route+: { vtselect+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vtcluster+: { route+: { vtselect+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vtcluster+: { route+: { vtselect+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vtcluster+: { route+: { vtselect+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vtcluster+: { route+: { vtselect+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vtcluster+: { route+: { vtselect+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vtcluster+: { route+: { vtselect+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vtcluster+: { route+: { vtselect+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vtcluster+: { route+: { vtselect+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vtcluster+: { route+: { vtselect+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vtcluster+: { route+: { vtselect+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vtcluster+: { route+: { vtselect+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vtcluster+: { route+: { vtselect+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vtcluster.spec.vtselect.port }}"`
        withPort(port): { vtcluster+: { route+: { vtselect+: { port: port } } } },
      },
      vtstorage: {
        // Transforms each element using the function f.
        mapExtraRules(f): { vtcluster+: { route+: { vtstorage+: { extraRules: std.map(f, super.extraRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { vtcluster+: { route+: { vtstorage+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { vtcluster+: { route+: { vtstorage+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { vtcluster+: { route+: { vtstorage+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { vtcluster+: { route+: { vtstorage+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Matches for a default rule in HTTPRoute
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ dig \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vtcluster.spec.vtstorage }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // HTTPRoute annotations
        withAnnotations(annotations): { vtcluster+: { route+: { vtstorage+: { annotations: annotations } } } },
        // HTTPRoute annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { vtcluster+: { route+: { vtstorage+: { annotations+: annotations } } } },
        // Enable deployment of HTTPRoute for storage component
        //
        // Default: `false`
        withEnabled(enabled): { vtcluster+: { route+: { vtstorage+: { enabled: enabled } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        withExtraRules(extraRules): { vtcluster+: { route+: { vtstorage+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Extra rules to prepend to route. This is useful when working with annotation based services.
        //
        // **Note:** This function appends passed data to existing values
        withExtraRulesMixin(extraRules): { vtcluster+: { route+: { vtstorage+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } } },
        // Filters for a default rule in HTTPRoute
        withFilters(filters): { vtcluster+: { route+: { vtstorage+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Filters for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { vtcluster+: { route+: { vtstorage+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Array of hostnames
        withHostnames(hostnames): { vtcluster+: { route+: { vtstorage+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Array of hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { vtcluster+: { route+: { vtstorage+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // HTTPRoute extra labels
        withLabels(labels): { vtcluster+: { route+: { vtstorage+: { labels: labels } } } },
        // HTTPRoute extra labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { vtcluster+: { route+: { vtstorage+: { labels+: labels } } } },
        // Matches for a default rule in HTTPRoute
        withMatches(matches): { vtcluster+: { route+: { vtstorage+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Matches for a default rule in HTTPRoute
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { vtcluster+: { route+: { vtstorage+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // HTTPGateway objects refs
        withParentRefs(parentRefs): { vtcluster+: { route+: { vtstorage+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // HTTPGateway objects refs
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { vtcluster+: { route+: { vtstorage+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Route port
        //
        // Default: `"{{ .Values.vtcluster.spec.vtstorage.port }}"`
        withPort(port): { vtcluster+: { route+: { vtstorage+: { port: port } } } },
      },
      withVtinsert(vtinsert): { vtcluster+: { route+: { vtinsert: vtinsert } } },
      // **Note:** This function merges passed data with existing values
      withVtinsertMixin(vtinsert): { vtcluster+: { route+: { vtinsert+: vtinsert } } },
      withVtselect(vtselect): { vtcluster+: { route+: { vtselect: vtselect } } },
      // **Note:** This function merges passed data with existing values
      withVtselectMixin(vtselect): { vtcluster+: { route+: { vtselect+: vtselect } } },
      withVtstorage(vtstorage): { vtcluster+: { route+: { vtstorage: vtstorage } } },
      // **Note:** This function merges passed data with existing values
      withVtstorageMixin(vtstorage): { vtcluster+: { route+: { vtstorage+: vtstorage } } },
    },
    // Full spec for VTCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vtclusterspec)
    spec: {
      vtinsert: {
        // Set this value to false to disable VTInsert
        //
        // Default: `true`
        withEnabled(enabled): { vtcluster+: { spec+: { vtinsert+: { enabled: enabled } } } },
        withExtraArgs(extraArgs): { vtcluster+: { spec+: { vtinsert+: { extraArgs: extraArgs } } } },
        // **Note:** This function merges passed data with existing values
        withExtraArgsMixin(extraArgs): { vtcluster+: { spec+: { vtinsert+: { extraArgs+: extraArgs } } } },
        // Default: `"10481"`
        withPort(port): { vtcluster+: { spec+: { vtinsert+: { port: port } } } },
        // Default: `2`
        withReplicaCount(replicaCount): { vtcluster+: { spec+: { vtinsert+: { replicaCount: replicaCount } } } },
        withResources(resources): { vtcluster+: { spec+: { vtinsert+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vtcluster+: { spec+: { vtinsert+: { resources+: resources } } } },
      },
      vtselect: {
        // Set this value to false to disable VTSelect
        //
        // Default: `true`
        withEnabled(enabled): { vtcluster+: { spec+: { vtselect+: { enabled: enabled } } } },
        withExtraArgs(extraArgs): { vtcluster+: { spec+: { vtselect+: { extraArgs: extraArgs } } } },
        // **Note:** This function merges passed data with existing values
        withExtraArgsMixin(extraArgs): { vtcluster+: { spec+: { vtselect+: { extraArgs+: extraArgs } } } },
        // Default: `"10471"`
        withPort(port): { vtcluster+: { spec+: { vtselect+: { port: port } } } },
        // Default: `2`
        withReplicaCount(replicaCount): { vtcluster+: { spec+: { vtselect+: { replicaCount: replicaCount } } } },
        withResources(resources): { vtcluster+: { spec+: { vtselect+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vtcluster+: { spec+: { vtselect+: { resources+: resources } } } },
      },
      vtstorage: {
        storage: {
          volumeClaimTemplate: {
            spec: {
              resources: {
                requests: {
                  // Default: `"10Gi"`
                  withStorage(storage): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: { storage: storage } } } } } } } } },
                },
                withRequests(requests): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests: requests } } } } } } } },
                // **Note:** This function merges passed data with existing values
                withRequestsMixin(requests): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: { requests+: requests } } } } } } } },
              },
              withResources(resources): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources: resources } } } } } } },
              // **Note:** This function merges passed data with existing values
              withResourcesMixin(resources): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate+: { spec+: { resources+: resources } } } } } } },
            },
            withSpec(spec): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate+: { spec: spec } } } } } },
            // **Note:** This function merges passed data with existing values
            withSpecMixin(spec): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate+: { spec+: spec } } } } } },
          },
          withVolumeClaimTemplate(volumeClaimTemplate): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate: volumeClaimTemplate } } } } },
          // **Note:** This function merges passed data with existing values
          withVolumeClaimTemplateMixin(volumeClaimTemplate): { vtcluster+: { spec+: { vtstorage+: { storage+: { volumeClaimTemplate+: volumeClaimTemplate } } } } },
        },
        // Default: `"10491"`
        withPort(port): { vtcluster+: { spec+: { vtstorage+: { port: port } } } },
        // Default: `2`
        withReplicaCount(replicaCount): { vtcluster+: { spec+: { vtstorage+: { replicaCount: replicaCount } } } },
        withResources(resources): { vtcluster+: { spec+: { vtstorage+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vtcluster+: { spec+: { vtstorage+: { resources+: resources } } } },
        // Data retention period. Possible units character: h(ours), d(ays), w(eeks), y(ears), if no unit character specified - month. The minimum retention period is 24h.
        //
        // Default: `"14d"`
        withRetentionPeriod(retentionPeriod): { vtcluster+: { spec+: { vtstorage+: { retentionPeriod: retentionPeriod } } } },
        withStorage(storage): { vtcluster+: { spec+: { vtstorage+: { storage: storage } } } },
        // Default: `"/vt-data"`
        withStorageDataPath(storageDataPath): { vtcluster+: { spec+: { vtstorage+: { storageDataPath: storageDataPath } } } },
        // **Note:** This function merges passed data with existing values
        withStorageMixin(storage): { vtcluster+: { spec+: { vtstorage+: { storage+: storage } } } },
      },
      withVtinsert(vtinsert): { vtcluster+: { spec+: { vtinsert: vtinsert } } },
      // **Note:** This function merges passed data with existing values
      withVtinsertMixin(vtinsert): { vtcluster+: { spec+: { vtinsert+: vtinsert } } },
      withVtselect(vtselect): { vtcluster+: { spec+: { vtselect: vtselect } } },
      // **Note:** This function merges passed data with existing values
      withVtselectMixin(vtselect): { vtcluster+: { spec+: { vtselect+: vtselect } } },
      withVtstorage(vtstorage): { vtcluster+: { spec+: { vtstorage: vtstorage } } },
      // **Note:** This function merges passed data with existing values
      withVtstorageMixin(vtstorage): { vtcluster+: { spec+: { vtstorage+: vtstorage } } },
    },
    // VTCluster annotations
    withAnnotations(annotations): { vtcluster+: { annotations: annotations } },
    // VTCluster annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vtcluster+: { annotations+: annotations } },
    // Create VTCluster CR
    //
    // Default: `false`
    withEnabled(enabled): { vtcluster+: { enabled: enabled } },
    withIngress(ingress): { vtcluster+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vtcluster+: { ingress+: ingress } },
    // VTCluster labels
    withLabels(labels): { vtcluster+: { labels: labels } },
    // VTCluster labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vtcluster+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vtcluster+: { namespaceOverride: namespaceOverride } },
    withRoute(route): { vtcluster+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vtcluster+: { route+: route } },
    // Full spec for VTCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vtclusterspec)
    withSpec(spec): { vtcluster+: { spec: spec } },
    // Full spec for VTCluster CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vtclusterspec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vtcluster+: { spec+: spec } },
  },
  vtsingle: {
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { vtsingle+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { vtsingle+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapTls(f): { vtsingle+: { ingress+: { tls: std.map(f, super.tls) } } },
      // Ingress annotations
      withAnnotations(annotations): { vtsingle+: { ingress+: { annotations: annotations } } },
      // Ingress annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vtsingle+: { ingress+: { annotations+: annotations } } },
      // Enable deployment of ingress for server component
      //
      // Default: `false`
      withEnabled(enabled): { vtsingle+: { ingress+: { enabled: enabled } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      withExtraPaths(extraPaths): { vtsingle+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Extra paths to prepend to every host configuration. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { vtsingle+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Array of host objects
      withHosts(hosts): { vtsingle+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Array of host objects
      //
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { vtsingle+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Ingress controller class name
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { vtsingle+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress extra labels
      withLabels(labels): { vtsingle+: { ingress+: { labels: labels } } },
      // Ingress extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vtsingle+: { ingress+: { labels+: labels } } },
      // Ingress default path
      //
      // Default: `""`
      withPath(path): { vtsingle+: { ingress+: { path: path } } },
      // Ingress path type
      //
      // Default: `"Prefix"`
      withPathType(pathType): { vtsingle+: { ingress+: { pathType: pathType } } },
      // Array of TLS objects
      withTls(tls): { vtsingle+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // Array of TLS objects
      //
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { vtsingle+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    route: {
      // Transforms each element using the function f.
      mapExtraRules(f): { vtsingle+: { route+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapFilters(f): { vtsingle+: { route+: { filters: std.map(f, super.filters) } } },
      // Transforms each element using the function f.
      mapHostnames(f): { vtsingle+: { route+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapMatches(f): { vtsingle+: { route+: { matches: std.map(f, super.matches) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { vtsingle+: { route+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Helpers to construct a single item of `matches`.
      //
      // Matches for a default rule in HTTPRoute
      matches: {
        path: {
          // Default: `"PathPrefix"`
          withType(type): { path+: { type: type } },
          // Default: `"{{ dig \"spec\" \"extraArgs\" \"http.pathPrefix\" \"/\" .Values.vtsingle }}"`
          withValue(value): { path+: { value: value } },
        },
        withPath(path): { path: path },
        // **Note:** This function merges passed data with existing values
        withPathMixin(path): { path+: path },
      },
      // HTTPRoute annotations
      withAnnotations(annotations): { vtsingle+: { route+: { annotations: annotations } } },
      // HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { vtsingle+: { route+: { annotations+: annotations } } },
      // Enable deployment of HTTPRoute for server component
      //
      // Default: `false`
      withEnabled(enabled): { vtsingle+: { route+: { enabled: enabled } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      withExtraRules(extraRules): { vtsingle+: { route+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Extra rules to prepend to route. This is useful when working with annotation based services.
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { vtsingle+: { route+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Filters for a default rule in HTTPRoute
      withFilters(filters): { vtsingle+: { route+: { filters: if std.isArray(v=filters) then filters else [filters] } } },
      // Filters for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withFiltersMixin(filters): { vtsingle+: { route+: { filters+: if std.isArray(v=filters) then filters else [filters] } } },
      // Array of hostnames
      withHostnames(hostnames): { vtsingle+: { route+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Array of hostnames
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { vtsingle+: { route+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // HTTPRoute extra labels
      withLabels(labels): { vtsingle+: { route+: { labels: labels } } },
      // HTTPRoute extra labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { vtsingle+: { route+: { labels+: labels } } },
      // Matches for a default rule in HTTPRoute
      withMatches(matches): { vtsingle+: { route+: { matches: if std.isArray(v=matches) then matches else [matches] } } },
      // Matches for a default rule in HTTPRoute
      //
      // **Note:** This function appends passed data to existing values
      withMatchesMixin(matches): { vtsingle+: { route+: { matches+: if std.isArray(v=matches) then matches else [matches] } } },
      // HTTPGateway objects refs
      withParentRefs(parentRefs): { vtsingle+: { route+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPGateway objects refs
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { vtsingle+: { route+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Route port
      //
      // Default: `"{{ .Values.vtsingle.spec.port }}"`
      withPort(port): { vtsingle+: { route+: { port: port } } },
    },
    // Full spec for VTSingle CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vtsinglespec)
    spec: {
      image: {
        // VictoriaTraces image tag. Defaults to `global.versions.traces` when empty.
        //
        // Default: `""`
        withTag(tag): { vtsingle+: { spec+: { image+: { tag: tag } } } },
      },
      storage: {
        // Transforms each element using the function f.
        mapAccessModes(f): { vtsingle+: { spec+: { storage+: { accessModes: std.map(f, super.accessModes) } } } },
        resources: {
          requests: {
            // Default: `"20Gi"`
            withStorage(storage): { vtsingle+: { spec+: { storage+: { resources+: { requests+: { storage: storage } } } } } },
          },
          withRequests(requests): { vtsingle+: { spec+: { storage+: { resources+: { requests: requests } } } } },
          // **Note:** This function merges passed data with existing values
          withRequestsMixin(requests): { vtsingle+: { spec+: { storage+: { resources+: { requests+: requests } } } } },
        },
        withAccessModes(accessModes): { vtsingle+: { spec+: { storage+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
        // **Note:** This function appends passed data to existing values
        withAccessModesMixin(accessModes): { vtsingle+: { spec+: { storage+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } } } },
        withResources(resources): { vtsingle+: { spec+: { storage+: { resources: resources } } } },
        // **Note:** This function merges passed data with existing values
        withResourcesMixin(resources): { vtsingle+: { spec+: { storage+: { resources+: resources } } } },
      },
      withExtraArgs(extraArgs): { vtsingle+: { spec+: { extraArgs: extraArgs } } },
      // **Note:** This function merges passed data with existing values
      withExtraArgsMixin(extraArgs): { vtsingle+: { spec+: { extraArgs+: extraArgs } } },
      withImage(image): { vtsingle+: { spec+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { vtsingle+: { spec+: { image+: image } } },
      // Default: `"10428"`
      withPort(port): { vtsingle+: { spec+: { port: port } } },
      // Default: `1`
      withReplicaCount(replicaCount): { vtsingle+: { spec+: { replicaCount: replicaCount } } },
      // Data retention period. Possible units character: h(ours), d(ays), w(eeks), y(ears), if no unit character specified - month. The minimum retention period is 24h.
      //
      // Default: `"1"`
      withRetentionPeriod(retentionPeriod): { vtsingle+: { spec+: { retentionPeriod: retentionPeriod } } },
      withStorage(storage): { vtsingle+: { spec+: { storage: storage } } },
      // **Note:** This function merges passed data with existing values
      withStorageMixin(storage): { vtsingle+: { spec+: { storage+: storage } } },
    },
    // VTSingle annotations
    withAnnotations(annotations): { vtsingle+: { annotations: annotations } },
    // VTSingle annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { vtsingle+: { annotations+: annotations } },
    // Create VTSingle CR
    //
    // Default: `false`
    withEnabled(enabled): { vtsingle+: { enabled: enabled } },
    withIngress(ingress): { vtsingle+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { vtsingle+: { ingress+: ingress } },
    // VTSingle labels
    withLabels(labels): { vtsingle+: { labels: labels } },
    // VTSingle labels
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { vtsingle+: { labels+: labels } },
    // Override the namespace for this component. When set, deploys the CR to a different namespace than the release namespace.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { vtsingle+: { namespaceOverride: namespaceOverride } },
    withRoute(route): { vtsingle+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { vtsingle+: { route+: route } },
    // Full spec for VTSingle CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vtsinglespec)
    withSpec(spec): { vtsingle+: { spec: spec } },
    // Full spec for VTSingle CRD. Allowed values described [here](https://docs.victoriametrics.com/operator/api/#vtsinglespec)
    //
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { vtsingle+: { spec+: spec } },
  },
  // deprecated. use extraRules instead
  withAdditionalVictoriaMetricsMap(additionalVictoriaMetricsMap): { additionalVictoriaMetricsMap: additionalVictoriaMetricsMap },
  // deprecated. use extraRules instead
  //
  // **Note:** This function merges passed data with existing values
  withAdditionalVictoriaMetricsMapMixin(additionalVictoriaMetricsMap): { additionalVictoriaMetricsMap+: additionalVictoriaMetricsMap },
  withAlertmanager(alertmanager): { alertmanager: alertmanager },
  // **Note:** This function merges passed data with existing values
  withAlertmanagerMixin(alertmanager): { alertmanager+: alertmanager },
  // If this chart is used in "Argocd" with "releaseName" field then VMServiceScrapes couldn't select the proper services. For correct working need set value 'argocdReleaseOverride=$ARGOCD_APP_NAME'
  //
  // Default: `""`
  withArgocdReleaseOverride(argocdReleaseOverride): { argocdReleaseOverride: argocdReleaseOverride },
  withCoreDns(coreDns): { coreDns: coreDns },
  // **Note:** This function merges passed data with existing values
  withCoreDnsMixin(coreDns): { coreDns+: coreDns },
  withDefaultDashboards(defaultDashboards): { defaultDashboards: defaultDashboards },
  // **Note:** This function merges passed data with existing values
  withDefaultDashboardsMixin(defaultDashboards): { defaultDashboards+: defaultDashboards },
  withDefaultDatasources(defaultDatasources): { defaultDatasources: defaultDatasources },
  // **Note:** This function merges passed data with existing values
  withDefaultDatasourcesMixin(defaultDatasources): { defaultDatasources+: defaultDatasources },
  // Create default rules for monitoring the cluster
  withDefaultRules(defaultRules): { defaultRules: defaultRules },
  // Create default rules for monitoring the cluster
  //
  // **Note:** This function merges passed data with existing values
  withDefaultRulesMixin(defaultRules): { defaultRules+: defaultRules },
  withDefaultScrapeService(defaultScrapeService): { defaultScrapeService: defaultScrapeService },
  // **Note:** This function merges passed data with existing values
  withDefaultScrapeServiceMixin(defaultScrapeService): { defaultScrapeService+: defaultScrapeService },
  withExternal(external): { external: external },
  // **Note:** This function merges passed data with existing values
  withExternalMixin(external): { external+: external },
  // Add extra objects dynamically to this chart
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Add extra objects dynamically to this chart
  //
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // Provide custom recording or alerting rules to be deployed into the cluster.
  withExtraRules(extraRules): { extraRules: extraRules },
  // Provide custom recording or alerting rules to be deployed into the cluster.
  //
  // **Note:** This function merges passed data with existing values
  withExtraRulesMixin(extraRules): { extraRules+: extraRules },
  // Resource full name override
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Grafana dependency chart configuration. For possible values refer [here](https://github.com/grafana-community/helm-charts/tree/main/charts/grafana#configuration)
  withGrafana(grafana): { grafana: grafana },
  // Grafana dependency chart configuration. For possible values refer [here](https://github.com/grafana-community/helm-charts/tree/main/charts/grafana#configuration)
  //
  // **Note:** This function merges passed data with existing values
  withGrafanaMixin(grafana): { grafana+: grafana },
  withInternal(internal): { internal: internal },
  // **Note:** This function merges passed data with existing values
  withInternalMixin(internal): { internal+: internal },
  withKubeApiServer(kubeApiServer): { kubeApiServer: kubeApiServer },
  // **Note:** This function merges passed data with existing values
  withKubeApiServerMixin(kubeApiServer): { kubeApiServer+: kubeApiServer },
  withKubeControllerManager(kubeControllerManager): { kubeControllerManager: kubeControllerManager },
  // **Note:** This function merges passed data with existing values
  withKubeControllerManagerMixin(kubeControllerManager): { kubeControllerManager+: kubeControllerManager },
  withKubeDns(kubeDns): { kubeDns: kubeDns },
  // **Note:** This function merges passed data with existing values
  withKubeDnsMixin(kubeDns): { kubeDns+: kubeDns },
  withKubeEtcd(kubeEtcd): { kubeEtcd: kubeEtcd },
  // **Note:** This function merges passed data with existing values
  withKubeEtcdMixin(kubeEtcd): { kubeEtcd+: kubeEtcd },
  withKubeProxy(kubeProxy): { kubeProxy: kubeProxy },
  // **Note:** This function merges passed data with existing values
  withKubeProxyMixin(kubeProxy): { kubeProxy+: kubeProxy },
  withKubeScheduler(kubeScheduler): { kubeScheduler: kubeScheduler },
  // **Note:** This function merges passed data with existing values
  withKubeSchedulerMixin(kubeScheduler): { kubeScheduler+: kubeScheduler },
  // kube-state-metrics dependency chart configuration. For possible values check [here](https://github.com/prometheus-community/helm-charts/blob/main/charts/kube-state-metrics/values.yaml)
  withKubeStateMetrics(kubeStateMetrics): { 'kube-state-metrics': kubeStateMetrics },
  // kube-state-metrics dependency chart configuration. For possible values check [here](https://github.com/prometheus-community/helm-charts/blob/main/charts/kube-state-metrics/values.yaml)
  //
  // **Note:** This function merges passed data with existing values
  withKubeStateMetricsMixin(kubeStateMetrics): { 'kube-state-metrics'+: kubeStateMetrics },
  // Component scraping the kubelets
  withKubelet(kubelet): { kubelet: kubelet },
  // Component scraping the kubelets
  //
  // **Note:** This function merges passed data with existing values
  withKubeletMixin(kubelet): { kubelet+: kubelet },
  // Override chart name
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // prometheus-node-exporter dependency chart configuration. For possible values check [here](https://github.com/prometheus-community/helm-charts/blob/main/charts/prometheus-node-exporter/values.yaml)
  withPrometheusNodeExporter(prometheusNodeExporter): { 'prometheus-node-exporter': prometheusNodeExporter },
  // prometheus-node-exporter dependency chart configuration. For possible values check [here](https://github.com/prometheus-community/helm-charts/blob/main/charts/prometheus-node-exporter/values.yaml)
  //
  // **Note:** This function merges passed data with existing values
  withPrometheusNodeExporterMixin(prometheusNodeExporter): { 'prometheus-node-exporter'+: prometheusNodeExporter },
  withSyncJob(syncJob): { syncJob: syncJob },
  // **Note:** This function merges passed data with existing values
  withSyncJobMixin(syncJob): { syncJob+: syncJob },
  // Tenant to use for Grafana datasources and remote write
  //
  // Default: `"0"`
  withTenant(tenant): { tenant: tenant },
  // Values of the `victoria-metrics-common` subchart.
  withVictoriaMetricsCommon(victoriaMetricsCommon): { 'victoria-metrics-common': victoriaMetricsCommon },
  // Values of the `victoria-metrics-common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withVictoriaMetricsCommonMixin(victoriaMetricsCommon): { 'victoria-metrics-common'+: victoriaMetricsCommon },
  // VictoriaMetrics Operator dependency chart configuration. More values can be found [here](https://docs.victoriametrics.com/helm/victoria-metrics-operator/#parameters). Also checkout [here](https://docs.victoriametrics.com/operator/configuration/#environment-variables) possible ENV variables to configure operator behaviour
  withVictoriaMetricsOperator(victoriaMetricsOperator): { 'victoria-metrics-operator': victoriaMetricsOperator },
  // VictoriaMetrics Operator dependency chart configuration. More values can be found [here](https://docs.victoriametrics.com/helm/victoria-metrics-operator/#parameters). Also checkout [here](https://docs.victoriametrics.com/operator/configuration/#environment-variables) possible ENV variables to configure operator behaviour
  //
  // **Note:** This function merges passed data with existing values
  withVictoriaMetricsOperatorMixin(victoriaMetricsOperator): { 'victoria-metrics-operator'+: victoriaMetricsOperator },
  withVlagent(vlagent): { vlagent: vlagent },
  // **Note:** This function merges passed data with existing values
  withVlagentMixin(vlagent): { vlagent+: vlagent },
  withVlcluster(vlcluster): { vlcluster: vlcluster },
  // **Note:** This function merges passed data with existing values
  withVlclusterMixin(vlcluster): { vlcluster+: vlcluster },
  withVldistributed(vldistributed): { vldistributed: vldistributed },
  // **Note:** This function merges passed data with existing values
  withVldistributedMixin(vldistributed): { vldistributed+: vldistributed },
  withVlsingle(vlsingle): { vlsingle: vlsingle },
  // **Note:** This function merges passed data with existing values
  withVlsingleMixin(vlsingle): { vlsingle+: vlsingle },
  withVmagent(vmagent): { vmagent: vmagent },
  // **Note:** This function merges passed data with existing values
  withVmagentMixin(vmagent): { vmagent+: vmagent },
  withVmalert(vmalert): { vmalert: vmalert },
  // **Note:** This function merges passed data with existing values
  withVmalertMixin(vmalert): { vmalert+: vmalert },
  withVmauth(vmauth): { vmauth: vmauth },
  // **Note:** This function merges passed data with existing values
  withVmauthMixin(vmauth): { vmauth+: vmauth },
  withVmcluster(vmcluster): { vmcluster: vmcluster },
  // **Note:** This function merges passed data with existing values
  withVmclusterMixin(vmcluster): { vmcluster+: vmcluster },
  withVmdistributed(vmdistributed): { vmdistributed: vmdistributed },
  // **Note:** This function merges passed data with existing values
  withVmdistributedMixin(vmdistributed): { vmdistributed+: vmdistributed },
  withVmsingle(vmsingle): { vmsingle: vmsingle },
  // **Note:** This function merges passed data with existing values
  withVmsingleMixin(vmsingle): { vmsingle+: vmsingle },
  withVtcluster(vtcluster): { vtcluster: vtcluster },
  // **Note:** This function merges passed data with existing values
  withVtclusterMixin(vtcluster): { vtcluster+: vtcluster },
  withVtsingle(vtsingle): { vtsingle: vtsingle },
  // **Note:** This function merges passed data with existing values
  withVtsingleMixin(vtsingle): { vtsingle+: vtsingle },
}
