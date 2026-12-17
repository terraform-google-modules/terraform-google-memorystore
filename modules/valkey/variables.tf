/**
 * Copyright 2024 Google LLC
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

variable "project_id" {
  description = "The ID of the project in which the resource belongs to."
  type        = string
}

variable "instance_id" {
  description = "The ID to use for the instance, which will become the final component of the instance's resource name. Must be 4-63 characters in length with lowercase letters, digits, and hyphens. Must not end with a hyphen. Must be unique within a location"
  type        = string
}

variable "shard_count" {
  description = "Number of shards for the instance"
  type        = number
  default     = 3
}

variable "location" {
  description = "The region where valkey cluster will be created"
  type        = string
}

variable "labels" {
  description = "The resource labels to represent user provided metadata."
  type        = map(string)
  default     = {}
}

variable "mode" {
  description = "cluster or cluster-disabled. Possible values: CLUSTER, CLUSTER_DISABLED"
  type        = string
  default     = null
}

variable "replica_count" {
  description = "Number of replica nodes per shard. If omitted the default is 0 replicas"
  type        = number
  default     = 0
}

variable "authorization_mode" {
  description = "The Immutable. Authorization mode of the instance. Possible values: AUTH_DISABLED, IAM_AUTH, TOKEN_AUTH"
  type        = string
  default     = "AUTH_DISABLED"
}

variable "transit_encryption_mode" {
  description = "Immutable. In-transit encryption mode of the instance. Possible values: TRANSIT_ENCRYPTION_DISABLED SERVER_AUTHENTICATION"
  type        = string
  default     = "TRANSIT_ENCRYPTION_DISABLED"
}

variable "node_type" {
  description = "The nodeType for the valkey cluster. Possible values are: SHARED_CORE_NANO, HIGHMEM_MEDIUM, HIGHMEM_XLARGE, STANDARD_SMALL, CUSTOM_MICRO, CUSTOM_MINI, HIGHCPU_MEDIUM, STANDARD_LARGE, HIGHMEM_2XLARGE, CUSTOM_PICO"
  type        = string
  default     = null
}

variable "deletion_protection_enabled" {
  description = "If set to true deletion of the instance will fail"
  type        = bool
  default     = true
}

variable "zone_distribution_config_mode" {
  description = "The mode for zone distribution for Memorystore valkey cluster (Immutable). If not provided, MULTI_ZONE will be used as default value. Possible values are: MULTI_ZONE, SINGLE_ZONE"
  type        = string
  default     = "MULTI_ZONE"
}

variable "zone_distribution_config_zone" {
  description = "The zone for single zone Memorystore valkey cluster (Immutable)"
  type        = string
  default     = null
}

variable "engine_version" {
  description = "Engine version of the instance"
  type        = string
  default     = "VALKEY_8_0"
}

variable "enable_apis" {
  description = "Flag for enabling memorystore.googleapis.com in your project"
  type        = bool
  default     = false
}

variable "network" {
  description = "Name of the consumer network where the network address of the discovery endpoint will be reserved"
  type        = string
}

variable "network_project" {
  description = "project ID of the consumer network where the network address of the discovery endpoint will be reserved. Required for Shared VPC host"
  type        = string
  default     = null
}

variable "service_connection_policies" {
  description = "The Service Connection Policies to create. Required to create service connection policy. Not needed if service connection policy already exist"
  type = map(object({
    subnet_names = list(string)
    description  = optional(string)
    limit        = optional(number)
    labels       = optional(map(string), {})
  }))
  default = {}
}


variable "engine_configs" {
  description = "User-provided engine configurations for the instance"
  type = object({
    maxmemory               = optional(string)
    maxmemory-clients       = optional(string)
    maxmemory-policy        = optional(string)
    notify-keyspace-events  = optional(string)
    slowlog-log-slower-than = optional(number)
    maxclients              = optional(number)
    databases               = optional(number)
    cluster-databases       = optional(number)
  })
  default = null
}

variable "persistence_config" {
  description = "User-provided persistence configurations for the instance"
  type = object({
    mode = optional(string)
    rdb_config = optional(object({
      rdb_snapshot_period     = optional(string)
      rdb_snapshot_start_time = optional(string)
    }), null)
    aof_config = optional(object({
      append_fsync = string
    }), null)
  })
  default = {}
}

variable "managed_backup_source" {
  type        = string
  description = "Managed backup source for the instance. Format projects/{project}/locations/{location}/backupCollections/{collection}/backups/{backup}"
  default     = null
}

variable "gcs_source" {
  type        = string
  description = "GCS source for the instance. Format gs://bucket1/object1, gs://bucket2/folder2/object2"
  default     = null
}

variable "automated_backup_config" {
  description = "The automated backup config for a instance"
  type = object({
    start_time = string
    retention  = string
  })
  default = null
}

variable "weekly_maintenance_window" {
  description = "Maintenance window that is applied to resources covered by this policy. Minimum 1. For the current version, the maximum number of weekly_window is expected to be one. Possible values for day_of_the_week are: DAY_OF_WEEK_UNSPECIFIED, MONDAY, TUESDAY, WEDNESDAY, THURSDAY, FRIDAY, SATURDAY, SUNDAY"
  type = list(object({
    day_of_week        = string
    start_time_hour    = optional(string)
    start_time_minutes = optional(string)
    start_time_seconds = optional(string)
    start_time_nanos   = optional(string)
  }))
  default = null
}

variable "instance_role" {
  description = "The role of the instance in cross instance replication. Possible values are: INSTANCE_ROLE_UNSPECIFIED, NONE, PRIMARY, SECONDARY"
  type        = string
  default     = null
}

variable "primary_instance" {
  description = "primary instance that is used as the replication source for this secondary instance. This is allowed to be set only for instances whose instance role is of type SECONDARY. Format: projects/{project}/locations/{region}/instances/{instance-id}"
  type        = string
  default     = null
}

variable "secondary_instance" {
  description = "List of secondary instances that are replicating from this primary instance. This is allowed to be set only for instances whose instance role is of type PRIMARY. Format: projects/{project}/locations/{region}/instances/{instance-id}"
  type        = list(string)
  default     = []
}

variable "maintenance_version" {
  description = "This field can be used to trigger self service update to indicate the desired maintenance version. The input to this field can be determined by the available_maintenance_versions field. Note: This field can only be specified when updating an existing cluster to a newer version. Downgrades are currently not supported!"
  type        = string
  default     = null
}

variable "kms_key" {
  description = "The KMS key used to encrypt the at-rest data of the cluster"
  type        = string
  default     = null
}

variable "server_ca_mode" {
  description = "The Server CA mode of the instance. Possible values: GOOGLE_MANAGED_PER_INSTANCE_CA, GOOGLE_MANAGED_SHARED_CA, CUSTOMER_MANAGED_CAS_CA, SERVER_CA_MODE_UNSPECIFIED"
  type        = string
  default     = null

  validation {
    condition     = var.server_ca_mode == null ? true : contains(["GOOGLE_MANAGED_PER_INSTANCE_CA", "GOOGLE_MANAGED_SHARED_CA", "CUSTOMER_MANAGED_CAS_CA", "SERVER_CA_MODE_UNSPECIFIED"], var.server_ca_mode)
    error_message = "Allowed values for server_ca_mode are \"GOOGLE_MANAGED_PER_INSTANCE_CA\", \"GOOGLE_MANAGED_SHARED_CA\", \"CUSTOMER_MANAGED_CAS_CA\", or null."
  }
}

variable "server_ca_pool" {
  description = "The customer-managed CA pool resource name. Format: projects/{project}/locations/{location}/caPools/{caPoolId}"
  type        = string
  default     = null
}


variable "acl_policy" {
  description = "The name of the ACL policy to attach to the instance. Format: projects/{project}/locations/{location}/aclPolicies/{acl_policy}. Requires authorization_mode TOKEN_AUTH"
  type        = string
  default     = null
}
