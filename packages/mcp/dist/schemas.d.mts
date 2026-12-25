//#region src/schemas.d.ts
export declare const toolSchemas: {
  readonly browser: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        action: {
          description: string;
          enum: string[];
          type: string;
        };
        method: {
          description: string;
          type: string;
        };
        nodeId: {
          description: string;
          type: string;
        };
        pageId: {
          description: string;
          type: string;
        };
        params: {
          additionalProperties: boolean;
          description: string;
          properties: {};
          type: string;
        };
        querySelector: {
          description: string;
          type: string;
        };
        target: {
          description: string;
          enum: string[];
          type: string;
        };
        uri: {
          description: string;
          type: string;
        };
        url: {
          description: string;
          type: string;
        };
      };
      required: string[];
      type: string;
    };
    name: string;
  };
  readonly comments: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        action: {
          description: string;
          enum: string[];
          type: string;
        };
        body: {
          description: string;
          type: string;
        };
        nodeId: {
          description: string;
          type: string;
        };
        status: {
          description: string;
          enum: string[];
          type: string;
        };
        threadId: {
          description: string;
          type: string;
        };
        uri: {
          description: string;
          type: string;
        };
        x: {
          description: string;
          type: string;
        };
        y: {
          description: string;
          type: string;
        };
      };
      required: string[];
      type: string;
    };
    name: string;
  };
  readonly execute: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        description: {
          description: string;
          type: string;
        };
        editId: {
          description: string;
          type: string;
        };
        edits: {
          description: string;
          items: {
            additionalProperties: boolean;
            properties: {
              all: {
                description: string;
                type: string;
              };
              find: {
                description: string;
                type: string;
              };
              replace: {
                description: string;
                type: string;
              };
            };
            required: string[];
            type: string;
          };
          type: string;
        };
        input: {
          description: string;
          type: string;
        };
        uri: {
          description: string;
          type: string;
        };
      };
      required: string[];
      type: string;
    };
    name: string;
  };
  readonly get_app_state: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {};
      required: never[];
      type: string;
    };
    name: string;
  };
  readonly get_style: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        name: {
          description: string;
          type: string;
        };
        params: {
          description: string;
          properties: {};
          type: string;
        };
      };
      required: never[];
      type: string;
    };
    name: string;
  };
  readonly import_website: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        pageId: {
          description: string;
          type: string;
        };
        uri: {
          description: string;
          type: string;
        };
        url: {
          description: string;
          type: string;
        };
      };
      required: string[];
      type: string;
    };
    name: string;
  };
  readonly open_canvas: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        canvasName: {
          description: string;
          type: string;
        };
        canvasUri: {
          description: string;
          type: string;
        };
        type: {
          description: string;
          enum: string[];
          type: string;
        };
      };
      required: string[];
      type: string;
    };
    name: string;
  };
  readonly start_task: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        canvasName: {
          description: string;
          type: string;
        };
        canvasUri: {
          description: string;
          type: string;
        };
        direction: {
          description: string;
          type: string;
        };
        outline: {
          description: string;
          items: {
            type: string;
          };
          type: string;
        };
        skills: {
          description: string;
          items: {
            type: string;
          };
          type: string;
        };
        style: {
          description: string;
          type: string;
        };
        title: {
          description: string;
          type: string;
        };
        type: {
          description: string;
          enum: string[];
          type: string;
        };
      };
      required: string[];
      type: string;
    };
    name: string;
  };
  readonly read_skill: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        path: {
          description: string;
          type: string;
        };
      };
      required: never[];
      type: string;
    };
    name: string;
  };
  readonly spawn_agents: {
    annotations: {
      title: string;
      readOnlyHint: boolean;
      destructiveHint: boolean;
      idempotentHint: boolean;
      openWorldHint: boolean;
    };
    description: string;
    inputSchema: {
      properties: {
        config: {
          description: string;
          items: {
            additionalProperties: boolean;
            properties: {
              containerNodes: {
                description: string;
                type: string;
              };
              prompt: {
                description: string;
                type: string;
              };
            };
            type: string;
          };
          type: string;
        };
        uri: {
          description: string;
          type: string;
        };
      };
      required: string[];
      type: string;
    };
    name: string;
  };
};
export type ToolName = keyof typeof toolSchemas;
export type ToolSchema = (typeof toolSchemas)[ToolName];
//#endregion
//# sourceMappingURL=schemas.d.mts.map