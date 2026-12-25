export interface HostSettings {
  autoSaveFiles?: boolean;
}

export const HOST_SETTING_DEFAULTS: Required<HostSettings> = {
  autoSaveFiles: true,
};

export function isHostSettingKey(key: string): key is keyof HostSettings {
  for (const known in HOST_SETTING_DEFAULTS) {
    if (known === key) {
      return true;
    }
  }

  return false;
}

export function isHostSettingValue(key: string, value: unknown): boolean {
  if (!isHostSettingKey(key)) {
    return false;
  }

  return typeof value === typeof HOST_SETTING_DEFAULTS[key];
}

export function parseHostSettingsUpdate(value: unknown): HostSettings {
  if (typeof value !== "object" || value == null || Array.isArray(value)) {
    throw new Error("Host settings update must be an object");
  }

  const update: Record<string, unknown> = {};

  for (const [key, field] of Object.entries(value)) {
    if (!isHostSettingValue(key, field)) {
      throw new Error(`Invalid host setting: ${key}`);
    }

    update[key] = field;
  }

  return update as HostSettings;
}
