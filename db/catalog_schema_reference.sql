-- Reference schema for a new/test database. Back up your database before applying changes.
-- This schema matches the current Mule SQL in catalog-process.xml and catalog-cdn-system.xml.
CREATE DATABASE IF NOT EXISTS retail_catalog;
USE retail_catalog;

CREATE TABLE IF NOT EXISTS products (
  sku VARCHAR(100) PRIMARY KEY,
  product_name VARCHAR(255) NOT NULL,
  category_code VARCHAR(100) NOT NULL,
  brand VARCHAR(150) NOT NULL,
  price DECIMAL(12,2) NOT NULL,
  currency CHAR(3) NOT NULL,
  tax_class VARCHAR(100) NOT NULL,
  stock_status VARCHAR(40) NOT NULL,
  product_status VARCHAR(30) NOT NULL,
  short_description TEXT NULL,
  image_path VARCHAR(500) NULL,
  content_hash VARCHAR(128) NULL,
  source_updated_at DATETIME NULL,
  last_run_id VARCHAR(64) NULL,
  review_hold BOOLEAN NOT NULL DEFAULT FALSE,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  INDEX idx_products_last_run (last_run_id),
  INDEX idx_products_status (product_status)
);

CREATE TABLE IF NOT EXISTS catalog_import_runs (
  run_id VARCHAR(64) PRIMARY KEY,
  file_name VARCHAR(500) NOT NULL,
  file_checksum VARCHAR(128) NULL,
  extract_type VARCHAR(20) NOT NULL DEFAULT 'DELTA',
  run_status VARCHAR(30) NOT NULL DEFAULT 'PROCESSING',
  started_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP NULL,
  parsed_count INT NOT NULL DEFAULT 0,
  new_count INT NOT NULL DEFAULT 0,
  changed_count INT NOT NULL DEFAULT 0,
  unchanged_count INT NOT NULL DEFAULT 0,
  rejected_count INT NOT NULL DEFAULT 0,
  invalidation_count INT NOT NULL DEFAULT 0,
  error_message TEXT NULL
);

CREATE TABLE IF NOT EXISTS product_change_history (
  history_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  run_id VARCHAR(64) NOT NULL,
  sku VARCHAR(100) NOT NULL,
  change_type VARCHAR(30) NOT NULL,
  field_name VARCHAR(100) NOT NULL,
  old_value TEXT NULL,
  new_value TEXT NULL,
  customer_facing BOOLEAN NOT NULL DEFAULT TRUE,
  changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_history_sku_changed (sku, changed_at),
  INDEX idx_history_run (run_id)
);

CREATE TABLE IF NOT EXISTS cdn_invalidations (
  invalidation_id BIGINT AUTO_INCREMENT PRIMARY KEY,
  run_id VARCHAR(64) NOT NULL,
  request_ref VARCHAR(500) NOT NULL,
  path_count INT NOT NULL,
  paths JSON NOT NULL,
  http_status INT NOT NULL DEFAULT 0,
  provider_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
  attempt_count INT NOT NULL DEFAULT 0,
  confirmed BOOLEAN NOT NULL DEFAULT FALSE,
  requested_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_cdn_run (run_id),
  INDEX idx_cdn_status_confirmed (provider_status, confirmed)
);
