type ProviderErrorBody = {
  error?: {
    code?: number | string;
    message?: string;
    status?: string;
    type?: string;
  };
  message?: string;
  status?: number;
  errors?: string[];
};

export function summarizeHttpErrorBody(
  bodyText: string,
): Record<string, string | number> {
  try {
    const body = JSON.parse(bodyText) as ProviderErrorBody;

    if (body.error) {
      const summary: Record<string, string | number> = {};

      if (body.error.code !== undefined) {
        summary.errorCode = String(body.error.code);
      }
      if (body.error.status) {
        summary.errorStatus = body.error.status;
      }
      if (body.error.type) {
        summary.errorType = body.error.type;
      }
      if (body.error.message) {
        summary.errorMessage = body.error.message;
      }

      if (Object.keys(summary).length > 0) {
        return summary;
      }
    }

    if (body.message !== undefined || body.status !== undefined) {
      return {
        errorStatus: String(body.status ?? "unknown"),
        errorMessage: body.message ?? "unknown",
      };
    }

    if (Array.isArray(body.errors)) {
      return { errorCount: body.errors.length };
    }
  } catch {
    // Body was not JSON.
  }

  return { errorBodyFormat: "non_json" };
}
