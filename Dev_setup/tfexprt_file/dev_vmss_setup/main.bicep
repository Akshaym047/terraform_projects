param loadBalancers_lb_project01_name string = 'lb-project01'
param natGateways_nat_gateway_project01_name string = 'nat-gateway-project01'
param networkInterfaces_vmss_nic_08d3ef02_name string = 'vmss-nic-08d3ef02'
param networkInterfaces_vmss_nic_d944b0ba_name string = 'vmss-nic-d944b0ba'
param virtualMachineScaleSets_vmss_project01_name string = 'vmss-project01'
param virtualMachines_vmss_project01_71b0e9f0_name string = 'vmss-project01_71b0e9f0'
param virtualMachines_vmss_project01_78c6789b_name string = 'vmss-project01_78c6789b'
param networkSecurityGroups_nsg_tf_project_01_name string = 'nsg-tf_project_01'
param publicIPAddresses_lb_public_ip_project01_name string = 'lb-public-ip-project01'
param virtualNetworks_vnet_tf_project01_eastasia_name string = 'vnet_tf_project01-eastasia'
param publicIPAddresses_nat_gateway_public_ip_project01_name string = 'nat-gateway-public-ip-project01'

resource networkSecurityGroups_nsg_tf_project_01_name_resource 'Microsoft.Network/networkSecurityGroups@2025-09-01' = {
  name: networkSecurityGroups_nsg_tf_project_01_name
  location: 'eastasia'
  properties: {
    securityRules: [
      {
        name: 'Allow-SSH'
        id: networkSecurityGroups_nsg_tf_project_01_name_Allow_SSH.id
        properties: {
          sourcePortRange: '*'
          destinationPortRange: '22'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          priority: 110
          protocol: 'Tcp'
          access: 'Allow'
          direction: 'Inbound'
          sourcePortRanges: []
          destinationPortRanges: []
          sourceAddressPrefixes: []
          destinationAddressPrefixes: []
        }
      }
      {
        name: 'Allow-HTTPS'
        id: networkSecurityGroups_nsg_tf_project_01_name_Allow_HTTPS.id
        properties: {
          sourcePortRange: '*'
          destinationPortRange: '443'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          priority: 105
          protocol: 'Tcp'
          access: 'Allow'
          direction: 'Inbound'
          sourcePortRanges: []
          destinationPortRanges: []
          sourceAddressPrefixes: []
          destinationAddressPrefixes: []
        }
      }
      {
        name: 'Allow-HTTP'
        id: networkSecurityGroups_nsg_tf_project_01_name_Allow_HTTP.id
        properties: {
          sourcePortRange: '*'
          destinationPortRange: '80'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
          priority: 101
          protocol: 'Tcp'
          access: 'Allow'
          direction: 'Inbound'
          sourcePortRanges: []
          destinationPortRanges: []
          sourceAddressPrefixes: []
          destinationAddressPrefixes: []
        }
      }
    ]
  }
}

resource publicIPAddresses_lb_public_ip_project01_name_resource 'Microsoft.Network/publicIPAddresses@2025-09-01' = {
  name: publicIPAddresses_lb_public_ip_project01_name
  location: 'eastasia'
  sku: {
    name: 'Standard'
    tier: 'Regional'
  }
  zones: [
    '2'
    '3'
    '1'
  ]
  properties: {
    ipAddress: '52.246.133.94'
    publicIPAddressVersion: 'IPv4'
    publicIPAllocationMethod: 'Static'
    idleTimeoutInMinutes: 4
    dnsSettings: {
      domainNameLabel: 'rg-tf-project01-warm-lamb'
      fqdn: 'rg-tf-project01-warm-lamb.eastasia.cloudapp.azure.com'
    }
    ipTags: []
    ddosSettings: {
      protectionMode: 'VirtualNetworkInherited'
    }
  }
}

resource virtualMachineScaleSets_vmss_project01_name_virtualMachineScaleSets_vmss_project01_name_71b0e9f0 'Microsoft.Compute/virtualMachineScaleSets/virtualMachines@2026-04-01' = {
  parent: virtualMachineScaleSets_vmss_project01_name_resource
  name: '${virtualMachineScaleSets_vmss_project01_name}_71b0e9f0'
  location: 'eastasia'
  zones: [
    '1'
  ]
}

resource virtualMachineScaleSets_vmss_project01_name_virtualMachineScaleSets_vmss_project01_name_78c6789b 'Microsoft.Compute/virtualMachineScaleSets/virtualMachines@2026-04-01' = {
  parent: virtualMachineScaleSets_vmss_project01_name_resource
  name: '${virtualMachineScaleSets_vmss_project01_name}_78c6789b'
  location: 'eastasia'
  zones: [
    '1'
  ]
}

resource loadBalancers_lb_project01_name_resource 'Microsoft.Network/loadBalancers@2025-09-01' = {
  name: loadBalancers_lb_project01_name
  location: 'eastasia'
  sku: {
    name: 'Standard'
    tier: 'Regional'
  }
  properties: {
    frontendIPConfigurations: [
      {
        name: 'frontend-ip-config'
        id: '${loadBalancers_lb_project01_name_resource.id}/frontendIPConfigurations/frontend-ip-config'
        properties: {
          privateIPAllocationMethod: 'Dynamic'
          publicIPAddress: {
            id: publicIPAddresses_lb_public_ip_project01_name_resource.id
          }
        }
      }
    ]
    backendAddressPools: [
      {
        name: 'lb-backend-pool-project01'
        id: loadBalancers_lb_project01_name_lb_backend_pool_project01.id
        properties: {
          loadBalancerBackendAddresses: [
            {
              name: 'rg-tf-project01_vmss-nic-08d3ef02vmss-ip-config'
              properties: {}
            }
            {
              name: 'rg-tf-project01_vmss-nic-d944b0bavmss-ip-config'
              properties: {}
            }
          ]
        }
      }
    ]
    loadBalancingRules: [
      {
        name: 'lb-allow-http'
        id: '${loadBalancers_lb_project01_name_resource.id}/loadBalancingRules/lb-allow-http'
        properties: {
          frontendIPConfiguration: {
            id: '${loadBalancers_lb_project01_name_resource.id}/frontendIPConfigurations/frontend-ip-config'
          }
          frontendPort: 80
          backendPort: 80
          enableFloatingIP: false
          idleTimeoutInMinutes: 4
          protocol: 'Tcp'
          enableTcpReset: false
          loadDistribution: 'Default'
          disableOutboundSnat: false
          enableConnectionTracking: false
          backendAddressPool: {
            id: loadBalancers_lb_project01_name_lb_backend_pool_project01.id
          }
          backendAddressPools: [
            {
              id: loadBalancers_lb_project01_name_lb_backend_pool_project01.id
            }
          ]
          probe: {
            id: '${loadBalancers_lb_project01_name_resource.id}/probes/lb-http-probe'
          }
        }
      }
    ]
    probes: [
      {
        name: 'lb-http-probe'
        id: '${loadBalancers_lb_project01_name_resource.id}/probes/lb-http-probe'
        properties: {
          protocol: 'Http'
          port: 80
          requestPath: '/'
          intervalInSeconds: 10
          numberOfProbes: 2
          probeThreshold: 1
          noHealthyBackendsBehavior: 'AllProbedDown'
        }
      }
    ]
    inboundNatRules: [
      {
        name: 'lb-nat-rule-ssh'
        id: loadBalancers_lb_project01_name_lb_nat_rule_ssh.id
        properties: {
          frontendIPConfiguration: {
            id: '${loadBalancers_lb_project01_name_resource.id}/frontendIPConfigurations/frontend-ip-config'
          }
          frontendPort: 0
          backendPort: 22
          enableFloatingIP: false
          idleTimeoutInMinutes: 4
          protocol: 'Tcp'
          enableTcpReset: false
          frontendPortRangeStart: 5000
          frontendPortRangeEnd: 5090
          backendAddressPool: {
            id: loadBalancers_lb_project01_name_lb_backend_pool_project01.id
          }
        }
      }
    ]
    outboundRules: []
    inboundNatPools: []
  }
}

resource loadBalancers_lb_project01_name_lb_backend_pool_project01 'Microsoft.Network/loadBalancers/backendAddressPools@2025-09-01' = {
  name: '${loadBalancers_lb_project01_name}/lb-backend-pool-project01'
  properties: {
    loadBalancerBackendAddresses: [
      {
        name: 'rg-tf-project01_vmss-nic-08d3ef02vmss-ip-config'
        properties: {}
      }
      {
        name: 'rg-tf-project01_vmss-nic-d944b0bavmss-ip-config'
        properties: {}
      }
    ]
  }
  dependsOn: [
    loadBalancers_lb_project01_name_resource
  ]
}

resource natGateways_nat_gateway_project01_name_resource 'Microsoft.Network/natGateways@2025-09-01' = {
  name: natGateways_nat_gateway_project01_name
  location: 'eastasia'
  sku: {
    name: 'Standard'
    tier: 'Regional'
  }
  zones: [
    '1'
  ]
  properties: {
    idleTimeoutInMinutes: 10
    publicIpAddresses: [
      {
        id: publicIPAddresses_nat_gateway_public_ip_project01_name_resource.id
      }
    ]
  }
}

resource networkSecurityGroups_nsg_tf_project_01_name_Allow_HTTP 'Microsoft.Network/networkSecurityGroups/securityRules@2025-09-01' = {
  name: '${networkSecurityGroups_nsg_tf_project_01_name}/Allow-HTTP'
  properties: {
    sourcePortRange: '*'
    destinationPortRange: '80'
    sourceAddressPrefix: '*'
    destinationAddressPrefix: '*'
    priority: 101
    protocol: 'Tcp'
    access: 'Allow'
    direction: 'Inbound'
    sourcePortRanges: []
    destinationPortRanges: []
    sourceAddressPrefixes: []
    destinationAddressPrefixes: []
  }
  dependsOn: [
    networkSecurityGroups_nsg_tf_project_01_name_resource
  ]
}

resource networkSecurityGroups_nsg_tf_project_01_name_Allow_HTTPS 'Microsoft.Network/networkSecurityGroups/securityRules@2025-09-01' = {
  name: '${networkSecurityGroups_nsg_tf_project_01_name}/Allow-HTTPS'
  properties: {
    sourcePortRange: '*'
    destinationPortRange: '443'
    sourceAddressPrefix: '*'
    destinationAddressPrefix: '*'
    priority: 105
    protocol: 'Tcp'
    access: 'Allow'
    direction: 'Inbound'
    sourcePortRanges: []
    destinationPortRanges: []
    sourceAddressPrefixes: []
    destinationAddressPrefixes: []
  }
  dependsOn: [
    networkSecurityGroups_nsg_tf_project_01_name_resource
  ]
}

resource networkSecurityGroups_nsg_tf_project_01_name_Allow_SSH 'Microsoft.Network/networkSecurityGroups/securityRules@2025-09-01' = {
  name: '${networkSecurityGroups_nsg_tf_project_01_name}/Allow-SSH'
  properties: {
    sourcePortRange: '*'
    destinationPortRange: '22'
    sourceAddressPrefix: '*'
    destinationAddressPrefix: '*'
    priority: 110
    protocol: 'Tcp'
    access: 'Allow'
    direction: 'Inbound'
    sourcePortRanges: []
    destinationPortRanges: []
    sourceAddressPrefixes: []
    destinationAddressPrefixes: []
  }
  dependsOn: [
    networkSecurityGroups_nsg_tf_project_01_name_resource
  ]
}

resource publicIPAddresses_nat_gateway_public_ip_project01_name_resource 'Microsoft.Network/publicIPAddresses@2025-09-01' = {
  name: publicIPAddresses_nat_gateway_public_ip_project01_name
  location: 'eastasia'
  sku: {
    name: 'Standard'
    tier: 'Regional'
  }
  zones: [
    '1'
  ]
  properties: {
    natGateway: {
      id: natGateways_nat_gateway_project01_name_resource.id
    }
    ipAddress: '20.205.133.73'
    publicIPAddressVersion: 'IPv4'
    publicIPAllocationMethod: 'Static'
    idleTimeoutInMinutes: 4
    ipTags: []
    ddosSettings: {
      protectionMode: 'VirtualNetworkInherited'
    }
  }
}

resource virtualNetworks_vnet_tf_project01_eastasia_name_resource 'Microsoft.Network/virtualNetworks@2025-09-01' = {
  name: virtualNetworks_vnet_tf_project01_eastasia_name
  location: 'eastasia'
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.2.0.0/16'
      ]
    }
    privateEndpointVNetPolicies: 'Disabled'
    dhcpOptions: {
      dnsServers: []
    }
    subnets: [
      {
        name: 'subnet-vnet_project01-eastasia-02'
        id: virtualNetworks_vnet_tf_project01_eastasia_name_subnet_vnet_project01_eastasia_02.id
        properties: {
          addressPrefix: '10.2.2.0/26'
          serviceEndpoints: []
          delegations: []
          privateEndpointNetworkPolicies: 'Disabled'
          privateLinkServiceNetworkPolicies: 'Enabled'
          defaultOutboundAccess: true
        }
      }
      {
        name: 'subnet-vnet_project01-eastasia-01'
        id: virtualNetworks_vnet_tf_project01_eastasia_name_subnet_vnet_project01_eastasia_01.id
        properties: {
          addressPrefix: '10.2.1.0/26'
          networkSecurityGroup: {
            id: networkSecurityGroups_nsg_tf_project_01_name_resource.id
          }
          serviceEndpoints: []
          delegations: []
          privateEndpointNetworkPolicies: 'Disabled'
          privateLinkServiceNetworkPolicies: 'Enabled'
          defaultOutboundAccess: true
        }
      }
    ]
    virtualNetworkPeerings: []
    enableDdosProtection: false
  }
}

resource virtualNetworks_vnet_tf_project01_eastasia_name_subnet_vnet_project01_eastasia_02 'Microsoft.Network/virtualNetworks/subnets@2025-09-01' = {
  name: '${virtualNetworks_vnet_tf_project01_eastasia_name}/subnet-vnet_project01-eastasia-02'
  properties: {
    addressPrefix: '10.2.2.0/26'
    serviceEndpoints: []
    delegations: []
    privateEndpointNetworkPolicies: 'Disabled'
    privateLinkServiceNetworkPolicies: 'Enabled'
    defaultOutboundAccess: true
  }
  dependsOn: [
    virtualNetworks_vnet_tf_project01_eastasia_name_resource
  ]
}

resource virtualMachines_vmss_project01_71b0e9f0_name_resource 'Microsoft.Compute/virtualMachines@2026-04-01' = {
  name: virtualMachines_vmss_project01_71b0e9f0_name
  location: 'eastasia'
  tags: {
    VirtualMachineProfileTimeCreated: '11/26/2026 8:33:23 AM +00:00'
  }
  zones: [
    '1'
  ]
  properties: {
    hardwareProfile: {
      vmSize: 'Standard_D2s_v4'
    }
    virtualMachineScaleSet: {
      id: virtualMachineScaleSets_vmss_project01_name_resource.id
    }
    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer: '0001-com-ubuntu-server-focal'
        sku: '20_04-lts-gen2'
        version: 'latest'
      }
      osDisk: {
        osType: 'Linux'
        name: '${virtualMachines_vmss_project01_71b0e9f0_name}_disk1_0c5553bc06de4d5a90db0cc37c8495d1'
        createOption: 'FromImage'
        caching: 'ReadWrite'
        writeAcceleratorEnabled: false
        managedDisk: {
          storageAccountType: 'Standard_LRS'
          id: resourceId(
            'Microsoft.Compute/disks',
            '${virtualMachines_vmss_project01_71b0e9f0_name}_disk1_0c5553bc06de4d5a90db0cc37c8495d1'
          )
        }
        deleteOption: 'Delete'
        diskSizeGB: 30
      }
      dataDisks: []
      diskControllerType: 'SCSI'
    }
    osProfile: {
      computerName: 'vmss-project01VJMMEO'
      linuxConfiguration: {
        disablePasswordAuthentication: true
        ssh: {
          publicKeys: [
            {
              path: '/home/azureuser/.ssh/authorized_keys'
              keyData: 'ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaF0hHt9DKqP1KMxnJ8hx4pxIzZGLsD3jmxAjJKUUdTf/MmoMKvdLfHHJQfw78N12JfoIO3WdS8Qk6KW+pfZVxwDkxgQAXZNjnEwV6pZ9useoODcmdSXaxUvHX8lrM8wtBxczpnZVCPsSHe39WH0QtOuWfU1xfO5Arpa1Jq3nIiIjlpDvWTX/RXlmmHdypnnZIls5vpPIPLAo3Rf/3FrB7H/1nklb9srOXrTvQtZUgrF3d19ioU+m2aRttFoQE1gBw8ILIcpeeVaDza08SfGKFiOx0byJUViXMR9J6zmUbsIF3oKvSyycHBUzTNefueRE4UVh+Nelh6/R/mTYJA3qXYR+gD3NeS+idUZ0+paLKlKyQRpZlk5IZl3C3jHcQ6GTcO7r8KGKttNj4NBfPwbO+CK7xXeCXFjwSawnplhKiqxzMgSVPIu3uaPsCq0XNLaK+3xa59Pgoxj8/ijIbxRSCb3nugzY8N9iYksahZv9696Hs0j3yCeNLatEoHbD7pdSkLX/1jAXvRF0e5Wv8PvBMKjnqQlvvfx5D80jiWRLrhEfL0TwBse/ng2WDzVfsbRuys4mYuub7VOe1zlc8vmkUapmJ7YFAhQKwNvQD4Vd9GNSWx/XVX1kS5NgoUpmG8g7KL5BS7nzuvyMu7fsIzXwGa7bIIT+4varfIALhhImvFQ==\n'
            }
          ]
        }
        provisionVMAgent: true
        patchSettings: {
          patchMode: 'ImageDefault'
          assessmentMode: 'ImageDefault'
        }
        enableVMAgentPlatformUpdates: true
      }
      secrets: []
      allowExtensionOperations: true
      requireGuestProvisionSignal: true
      adminUsername: 'azureuser'
    }
    securityProfile: {
      securityType: 'Standard'
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: networkInterfaces_vmss_nic_08d3ef02_name_resource.id
          properties: {
            primary: true
            deleteOption: 'Delete'
          }
        }
      ]
    }
    diagnosticsProfile: {
      bootDiagnostics: {
        enabled: true
      }
    }
    priority: 'Regular'
    extensionsTimeBudget: 'PT1H30M'
  }
}

resource virtualMachines_vmss_project01_78c6789b_name_resource 'Microsoft.Compute/virtualMachines@2026-04-01' = {
  name: virtualMachines_vmss_project01_78c6789b_name
  location: 'eastasia'
  tags: {
    VirtualMachineProfileTimeCreated: '11/26/2026 8:33:23 AM +00:00'
  }
  zones: [
    '1'
  ]
  properties: {
    hardwareProfile: {
      vmSize: 'Standard_D2s_v4'
    }
    virtualMachineScaleSet: {
      id: virtualMachineScaleSets_vmss_project01_name_resource.id
    }
    storageProfile: {
      imageReference: {
        publisher: 'Canonical'
        offer: '0001-com-ubuntu-server-focal'
        sku: '20_04-lts-gen2'
        version: 'latest'
      }
      osDisk: {
        osType: 'Linux'
        name: '${virtualMachines_vmss_project01_78c6789b_name}_disk1_dff53c7df53347bdb3793828787248df'
        createOption: 'FromImage'
        caching: 'ReadWrite'
        writeAcceleratorEnabled: false
        managedDisk: {
          storageAccountType: 'Standard_LRS'
          id: resourceId(
            'Microsoft.Compute/disks',
            '${virtualMachines_vmss_project01_78c6789b_name}_disk1_dff53c7df53347bdb3793828787248df'
          )
        }
        deleteOption: 'Delete'
        diskSizeGB: 30
      }
      dataDisks: []
      diskControllerType: 'SCSI'
    }
    osProfile: {
      computerName: 'vmss-project01XIE26Z'
      linuxConfiguration: {
        disablePasswordAuthentication: true
        ssh: {
          publicKeys: [
            {
              path: '/home/azureuser/.ssh/authorized_keys'
              keyData: 'ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaF0hHt9DKqP1KMxnJ8hx4pxIzZGLsD3jmxAjJKUUdTf/MmoMKvdLfHHJQfw78N12JfoIO3WdS8Qk6KW+pfZVxwDkxgQAXZNjnEwV6pZ9useoODcmdSXaxUvHX8lrM8wtBxczpnZVCPsSHe39WH0QtOuWfU1xfO5Arpa1Jq3nIiIjlpDvWTX/RXlmmHdypnnZIls5vpPIPLAo3Rf/3FrB7H/1nklb9srOXrTvQtZUgrF3d19ioU+m2aRttFoQE1gBw8ILIcpeeVaDza08SfGKFiOx0byJUViXMR9J6zmUbsIF3oKvSyycHBUzTNefueRE4UVh+Nelh6/R/mTYJA3qXYR+gD3NeS+idUZ0+paLKlKyQRpZlk5IZl3C3jHcQ6GTcO7r8KGKttNj4NBfPwbO+CK7xXeCXFjwSawnplhKiqxzMgSVPIu3uaPsCq0XNLaK+3xa59Pgoxj8/ijIbxRSCb3nugzY8N9iYksahZv9696Hs0j3yCeNLatEoHbD7pdSkLX/1jAXvRF0e5Wv8PvBMKjnqQlvvfx5D80jiWRLrhEfL0TwBse/ng2WDzVfsbRuys4mYuub7VOe1zlc8vmkUapmJ7YFAhQKwNvQD4Vd9GNSWx/XVX1kS5NgoUpmG8g7KL5BS7nzuvyMu7fsIzXwGa7bIIT+4varfIALhhImvFQ==\n'
            }
          ]
        }
        provisionVMAgent: true
        patchSettings: {
          patchMode: 'ImageDefault'
          assessmentMode: 'ImageDefault'
        }
        enableVMAgentPlatformUpdates: true
      }
      secrets: []
      allowExtensionOperations: true
      requireGuestProvisionSignal: true
      adminUsername: 'azureuser'
    }
    securityProfile: {
      securityType: 'Standard'
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: networkInterfaces_vmss_nic_d944b0ba_name_resource.id
          properties: {
            primary: true
            deleteOption: 'Delete'
          }
        }
      ]
    }
    diagnosticsProfile: {
      bootDiagnostics: {
        enabled: true
      }
    }
    priority: 'Regular'
    extensionsTimeBudget: 'PT1H30M'
  }
}

resource virtualMachineScaleSets_vmss_project01_name_resource 'Microsoft.Compute/virtualMachineScaleSets@2026-04-01' = {
  name: virtualMachineScaleSets_vmss_project01_name
  location: 'eastasia'
  sku: {
    name: 'Standard_D2s_v4'
    tier: 'Standard'
    capacity: 2
  }
  zones: [
    '1'
  ]
  properties: {
    singlePlacementGroup: false
    highSpeedInterconnectPlacement: 'None'
    orchestrationMode: 'Flexible'
    upgradePolicy: {
      mode: 'Manual'
    }
    virtualMachineProfile: {
      osProfile: {
        computerNamePrefix: virtualMachineScaleSets_vmss_project01_name
        linuxConfiguration: {
          disablePasswordAuthentication: true
          ssh: {
            publicKeys: [
              {
                path: '/home/azureuser/.ssh/authorized_keys'
                keyData: 'ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaF0hHt9DKqP1KMxnJ8hx4pxIzZGLsD3jmxAjJKUUdTf/MmoMKvdLfHHJQfw78N12JfoIO3WdS8Qk6KW+pfZVxwDkxgQAXZNjnEwV6pZ9useoODcmdSXaxUvHX8lrM8wtBxczpnZVCPsSHe39WH0QtOuWfU1xfO5Arpa1Jq3nIiIjlpDvWTX/RXlmmHdypnnZIls5vpPIPLAo3Rf/3FrB7H/1nklb9srOXrTvQtZUgrF3d19ioU+m2aRttFoQE1gBw8ILIcpeeVaDza08SfGKFiOx0byJUViXMR9J6zmUbsIF3oKvSyycHBUzTNefueRE4UVh+Nelh6/R/mTYJA3qXYR+gD3NeS+idUZ0+paLKlKyQRpZlk5IZl3C3jHcQ6GTcO7r8KGKttNj4NBfPwbO+CK7xXeCXFjwSawnplhKiqxzMgSVPIu3uaPsCq0XNLaK+3xa59Pgoxj8/ijIbxRSCb3nugzY8N9iYksahZv9696Hs0j3yCeNLatEoHbD7pdSkLX/1jAXvRF0e5Wv8PvBMKjnqQlvvfx5D80jiWRLrhEfL0TwBse/ng2WDzVfsbRuys4mYuub7VOe1zlc8vmkUapmJ7YFAhQKwNvQD4Vd9GNSWx/XVX1kS5NgoUpmG8g7KL5BS7nzuvyMu7fsIzXwGa7bIIT+4varfIALhhImvFQ==\n'
              }
            ]
          }
          provisionVMAgent: true
          patchSettings: {
            patchMode: 'ImageDefault'
            assessmentMode: 'ImageDefault'
          }
          enableVMAgentPlatformUpdates: true
        }
        secrets: []
        allowExtensionOperations: true
        requireGuestProvisionSignal: true
        adminUsername: 'azureuser'
      }
      storageProfile: {
        osDisk: {
          osType: 'Linux'
          createOption: 'FromImage'
          caching: 'ReadWrite'
          writeAcceleratorEnabled: false
          managedDisk: {
            storageAccountType: 'Standard_LRS'
          }
          deleteOption: 'Delete'
          diskSizeGB: 30
        }
        imageReference: {
          publisher: 'Canonical'
          offer: '0001-com-ubuntu-server-focal'
          sku: '20_04-lts-gen2'
          version: 'latest'
        }
        diskControllerType: 'SCSI'
      }
      networkProfile: {
        networkApiVersion: '2020-11-01'
        networkInterfaceConfigurations: [
          {
            name: 'vmss-nic'
            tags: {}
            properties: {
              primary: true
              enableAcceleratedNetworking: false
              disableTcpStateTracking: false
              enableIPForwarding: false
              auxiliaryMode: 'None'
              auxiliarySku: 'None'
              deleteOption: 'Delete'
              ipConfigurations: [
                {
                  name: 'vmss-ip-config'
                  properties: {
                    privateIPAddressVersion: 'IPv4'
                    subnet: {
                      id: virtualNetworks_vnet_tf_project01_eastasia_name_subnet_vnet_project01_eastasia_01.id
                    }
                    primary: true
                    applicationSecurityGroups: []
                    loadBalancerBackendAddressPools: [
                      {
                        id: loadBalancers_lb_project01_name_lb_backend_pool_project01.id
                      }
                    ]
                    applicationGatewayBackendAddressPools: []
                  }
                }
              ]
              dnsSettings: {
                dnsServers: []
              }
            }
          }
        ]
      }
      diagnosticsProfile: {
        bootDiagnostics: {
          enabled: true
        }
      }
      extensionProfile: {
        extensions: []
        extensionsTimeBudget: 'PT1H30M'
      }
      priority: 'Regular'
      securityProfile: {
        securityType: 'Standard'
      }
    }
    platformFaultDomainCount: 1
    constrainedMaximumCapacity: false
  }
}

resource loadBalancers_lb_project01_name_lb_nat_rule_ssh 'Microsoft.Network/loadBalancers/inboundNatRules@2025-09-01' = {
  name: '${loadBalancers_lb_project01_name}/lb-nat-rule-ssh'
  properties: {
    frontendIPConfiguration: {
      id: '${loadBalancers_lb_project01_name_resource.id}/frontendIPConfigurations/frontend-ip-config'
    }
    frontendPort: 0
    backendPort: 22
    enableFloatingIP: false
    idleTimeoutInMinutes: 4
    protocol: 'Tcp'
    enableTcpReset: false
    frontendPortRangeStart: 5000
    frontendPortRangeEnd: 5090
    backendAddressPool: {
      id: loadBalancers_lb_project01_name_lb_backend_pool_project01.id
    }
  }
}

resource networkInterfaces_vmss_nic_08d3ef02_name_resource 'Microsoft.Network/networkInterfaces@2025-09-01' = {
  name: networkInterfaces_vmss_nic_08d3ef02_name
  location: 'eastasia'
  tags: {
    fastpathenabled: 'True'
  }
  kind: 'Regular'
  properties: {
    ipConfigurations: [
      {
        name: 'vmss-ip-config'
        id: '${networkInterfaces_vmss_nic_08d3ef02_name_resource.id}/ipConfigurations/vmss-ip-config'
        properties: {
          privateIPAddress: '10.2.1.4'
          privateIPAllocationMethod: 'Dynamic'
          subnet: {
            id: virtualNetworks_vnet_tf_project01_eastasia_name_subnet_vnet_project01_eastasia_01.id
          }
          primary: true
          privateIPAddressVersion: 'IPv4'
          loadBalancerBackendAddressPools: [
            {
              id: loadBalancers_lb_project01_name_lb_backend_pool_project01.id
            }
          ]
        }
      }
    ]
    dnsSettings: {
      dnsServers: []
    }
    enableAcceleratedNetworking: false
    enableIPForwarding: false
    disableTcpStateTracking: false
    nicType: 'Standard'
    auxiliaryMode: 'None'
    auxiliarySku: 'None'
  }
}

resource networkInterfaces_vmss_nic_d944b0ba_name_resource 'Microsoft.Network/networkInterfaces@2025-09-01' = {
  name: networkInterfaces_vmss_nic_d944b0ba_name
  location: 'eastasia'
  tags: {
    fastpathenabled: 'True'
  }
  kind: 'Regular'
  properties: {
    ipConfigurations: [
      {
        name: 'vmss-ip-config'
        id: '${networkInterfaces_vmss_nic_d944b0ba_name_resource.id}/ipConfigurations/vmss-ip-config'
        properties: {
          privateIPAddress: '10.2.1.5'
          privateIPAllocationMethod: 'Dynamic'
          subnet: {
            id: virtualNetworks_vnet_tf_project01_eastasia_name_subnet_vnet_project01_eastasia_01.id
          }
          primary: true
          privateIPAddressVersion: 'IPv4'
          loadBalancerBackendAddressPools: [
            {
              id: loadBalancers_lb_project01_name_lb_backend_pool_project01.id
            }
          ]
        }
      }
    ]
    dnsSettings: {
      dnsServers: []
    }
    enableAcceleratedNetworking: false
    enableIPForwarding: false
    disableTcpStateTracking: false
    nicType: 'Standard'
    auxiliaryMode: 'None'
    auxiliarySku: 'None'
  }
}

resource virtualNetworks_vnet_tf_project01_eastasia_name_subnet_vnet_project01_eastasia_01 'Microsoft.Network/virtualNetworks/subnets@2025-09-01' = {
  name: '${virtualNetworks_vnet_tf_project01_eastasia_name}/subnet-vnet_project01-eastasia-01'
  properties: {
    addressPrefix: '10.2.1.0/26'
    networkSecurityGroup: {
      id: networkSecurityGroups_nsg_tf_project_01_name_resource.id
    }
    serviceEndpoints: []
    delegations: []
    privateEndpointNetworkPolicies: 'Disabled'
    privateLinkServiceNetworkPolicies: 'Enabled'
    defaultOutboundAccess: true
  }
  dependsOn: [
    virtualNetworks_vnet_tf_project01_eastasia_name_resource
  ]
}
