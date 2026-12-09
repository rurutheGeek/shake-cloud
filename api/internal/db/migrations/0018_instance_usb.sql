-- USB devices passed through to an instance. Each entry names a Proxmox USB
-- resource mapping (Datacenter → Resource Mappings) that the administrator made
-- and allowed the API token to use (Mapping.Use on /mapping/usb/<name>). The
-- API cannot pass a raw host device: only root may write usbN: host=...
-- The list order is the slot order: the first is usb0.

ALTER TABLE instances ADD COLUMN usb_mappings text[] NOT NULL DEFAULT '{}';
