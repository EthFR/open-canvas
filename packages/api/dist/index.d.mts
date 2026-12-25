import { ZodError, z } from "zod";
import { CLOUD_DOCUMENT_MAX_BLOB_SIZE, SHARE_MAX_FILES } from "@ha/shared";
//#region src/annotations.d.ts
export declare const annotationReactionEmojis: readonly ["👍", "❤️", "👀", "✅"];
type AnnotationReactionEmoji = (typeof annotationReactionEmojis)[number];
/** Image types accepted as comment references. */
export declare const commentReferenceImageMimeTypes: readonly ["image/png", "image/jpeg", "image/webp", "image/gif"];
/** Max bytes per reference upload (10 MB). */
export declare const COMMENT_REFERENCE_MAX_FILE_SIZE: number;
/** Max references attached to a single comment. */
export declare const COMMENT_REFERENCE_MAX_PER_COMMENT = 8;
/** Guards against decompression bombs. */
export declare const COMMENT_REFERENCE_MAX_PIXEL_DIMENSION = 8192;
export declare const annotationTargetSchema: z.ZodDiscriminatedUnion<[z.ZodObject<{
  type: z.ZodLiteral<"document">;
  position: z.ZodObject<{
    x: z.ZodNumber;
    y: z.ZodNumber;
  }, z.core.$strip>;
}, z.core.$strip>, z.ZodObject<{
  type: z.ZodLiteral<"node">;
  objectId: z.ZodString;
  anchor: z.ZodObject<{
    x: z.ZodNumber;
    y: z.ZodNumber;
  }, z.core.$strip>;
}, z.core.$strip>], "type">;
export declare const annotationAuthorSchema: z.ZodObject<{
  displayName: z.ZodString;
  userId: z.ZodOptional<z.ZodUUID>;
  email: z.ZodOptional<z.ZodEmail>;
  provider: z.ZodOptional<z.ZodString>;
}, z.core.$strip>;
export declare const annotationReactionSchema: z.ZodObject<{
  id: z.ZodUUID;
  emoji: z.ZodEnum<{
    "✅": "✅";
    "❤️": "❤️";
    "👀": "👀";
    "👍": "👍";
  }>;
  author: z.ZodObject<{
    displayName: z.ZodString;
    userId: z.ZodOptional<z.ZodUUID>;
    email: z.ZodOptional<z.ZodEmail>;
    provider: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  createdAt: z.ZodString;
}, z.core.$strip>;
export declare const commentReferenceStatuses: readonly ["uploading", "ready", "failed"];
/**
 * Visual context attached to a comment. Storage layout stays server-side: a
 * client only ever holds `id` and fetches bytes through the reference route.
 */
export declare const commentReferenceSchema: z.ZodDiscriminatedUnion<[z.ZodObject<{
  id: z.ZodUUID;
  type: z.ZodLiteral<"image">;
  status: z.ZodEnum<{
    failed: "failed";
    ready: "ready";
    uploading: "uploading";
  }>;
  mimeType: z.ZodString;
  size: z.ZodOptional<z.ZodNumber>;
  width: z.ZodOptional<z.ZodNumber>;
  height: z.ZodOptional<z.ZodNumber>;
  createdAt: z.ZodString;
}, z.core.$strip>], "type">;
export declare const annotationCommentSchema: z.ZodObject<{
  id: z.ZodUUID;
  body: z.ZodString;
  author: z.ZodObject<{
    displayName: z.ZodString;
    userId: z.ZodOptional<z.ZodUUID>;
    email: z.ZodOptional<z.ZodEmail>;
    provider: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  createdAt: z.ZodString;
  deletedAt: z.ZodOptional<z.ZodString>;
  reactions: z.ZodArray<z.ZodObject<{
    id: z.ZodUUID;
    emoji: z.ZodEnum<{
      "✅": "✅";
      "❤️": "❤️";
      "👀": "👀";
      "👍": "👍";
    }>;
    author: z.ZodObject<{
      displayName: z.ZodString;
      userId: z.ZodOptional<z.ZodUUID>;
      email: z.ZodOptional<z.ZodEmail>;
      provider: z.ZodOptional<z.ZodString>;
    }, z.core.$strip>;
    createdAt: z.ZodString;
  }, z.core.$strip>>;
  references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
    id: z.ZodUUID;
    type: z.ZodLiteral<"image">;
    status: z.ZodEnum<{
      failed: "failed";
      ready: "ready";
      uploading: "uploading";
    }>;
    mimeType: z.ZodString;
    size: z.ZodOptional<z.ZodNumber>;
    width: z.ZodOptional<z.ZodNumber>;
    height: z.ZodOptional<z.ZodNumber>;
    createdAt: z.ZodString;
  }, z.core.$strip>], "type">>>;
}, z.core.$strip>;
export declare const annotationThreadSchema: z.ZodObject<{
  id: z.ZodUUID;
  shareVersion: z.ZodNumber;
  target: z.ZodDiscriminatedUnion<[z.ZodObject<{
    type: z.ZodLiteral<"document">;
    position: z.ZodObject<{
      x: z.ZodNumber;
      y: z.ZodNumber;
    }, z.core.$strip>;
  }, z.core.$strip>, z.ZodObject<{
    type: z.ZodLiteral<"node">;
    objectId: z.ZodString;
    anchor: z.ZodObject<{
      x: z.ZodNumber;
      y: z.ZodNumber;
    }, z.core.$strip>;
  }, z.core.$strip>], "type">;
  status: z.ZodEnum<{
    archived: "archived";
    open: "open";
    resolved: "resolved";
  }>;
  kind: z.ZodEnum<{
    comment: "comment";
  }>;
  createdAt: z.ZodString;
  updatedAt: z.ZodString;
  comments: z.ZodArray<z.ZodObject<{
    id: z.ZodUUID;
    body: z.ZodString;
    author: z.ZodObject<{
      displayName: z.ZodString;
      userId: z.ZodOptional<z.ZodUUID>;
      email: z.ZodOptional<z.ZodEmail>;
      provider: z.ZodOptional<z.ZodString>;
    }, z.core.$strip>;
    createdAt: z.ZodString;
    deletedAt: z.ZodOptional<z.ZodString>;
    reactions: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      emoji: z.ZodEnum<{
        "✅": "✅";
        "❤️": "❤️";
        "👀": "👀";
        "👍": "👍";
      }>;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
    }, z.core.$strip>>;
    references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">>>;
  }, z.core.$strip>>;
}, z.core.$strip>;
export declare const annotationThreadsResponseSchema: z.ZodObject<{
  threads: z.ZodArray<z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>>;
}, z.core.$strip>;
/**
 * How the client should deliver the bytes: a signed PUT to object storage.
 */
export declare const commentReferenceUploadTargetSchema: z.ZodObject<{
  kind: z.ZodLiteral<"signed-put">;
  url: z.ZodString;
  headers: z.ZodRecord<z.ZodString, z.ZodString>;
}, z.core.$strip>;
export declare const registerCommentReferenceResponseSchema: z.ZodObject<{
  reference: z.ZodDiscriminatedUnion<[z.ZodObject<{
    id: z.ZodUUID;
    type: z.ZodLiteral<"image">;
    status: z.ZodEnum<{
      failed: "failed";
      ready: "ready";
      uploading: "uploading";
    }>;
    mimeType: z.ZodString;
    size: z.ZodOptional<z.ZodNumber>;
    width: z.ZodOptional<z.ZodNumber>;
    height: z.ZodOptional<z.ZodNumber>;
    createdAt: z.ZodString;
  }, z.core.$strip>], "type">;
  upload: z.ZodObject<{
    kind: z.ZodLiteral<"signed-put">;
    url: z.ZodString;
    headers: z.ZodRecord<z.ZodString, z.ZodString>;
  }, z.core.$strip>;
}, z.core.$strip>;
export declare const commentReferenceResponseSchema: z.ZodObject<{
  reference: z.ZodDiscriminatedUnion<[z.ZodObject<{
    id: z.ZodUUID;
    type: z.ZodLiteral<"image">;
    status: z.ZodEnum<{
      failed: "failed";
      ready: "ready";
      uploading: "uploading";
    }>;
    mimeType: z.ZodString;
    size: z.ZodOptional<z.ZodNumber>;
    width: z.ZodOptional<z.ZodNumber>;
    height: z.ZodOptional<z.ZodNumber>;
    createdAt: z.ZodString;
  }, z.core.$strip>], "type">;
}, z.core.$strip>;
export declare const commentReferenceUrlResponseSchema: z.ZodObject<{
  url: z.ZodString;
}, z.core.$strip>;
/**
 * GET /s/<token>/comments — list threads for a public share link.
 */
export declare const listPublicShareCommentsApi: {
  readonly method: "GET";
  readonly path: "/s/:token/comments";
  readonly pathParams: z.ZodObject<{
    token: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    threads: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      shareVersion: z.ZodNumber;
      target: z.ZodDiscriminatedUnion<[z.ZodObject<{
        type: z.ZodLiteral<"document">;
        position: z.ZodObject<{
          x: z.ZodNumber;
          y: z.ZodNumber;
        }, z.core.$strip>;
      }, z.core.$strip>, z.ZodObject<{
        type: z.ZodLiteral<"node">;
        objectId: z.ZodString;
        anchor: z.ZodObject<{
          x: z.ZodNumber;
          y: z.ZodNumber;
        }, z.core.$strip>;
      }, z.core.$strip>], "type">;
      status: z.ZodEnum<{
        archived: "archived";
        open: "open";
        resolved: "resolved";
      }>;
      kind: z.ZodEnum<{
        comment: "comment";
      }>;
      createdAt: z.ZodString;
      updatedAt: z.ZodString;
      comments: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        body: z.ZodString;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
        deletedAt: z.ZodOptional<z.ZodString>;
        reactions: z.ZodArray<z.ZodObject<{
          id: z.ZodUUID;
          emoji: z.ZodEnum<{
            "✅": "✅";
            "❤️": "❤️";
            "👀": "👀";
            "👍": "👍";
          }>;
          author: z.ZodObject<{
            displayName: z.ZodString;
            userId: z.ZodOptional<z.ZodUUID>;
            email: z.ZodOptional<z.ZodEmail>;
            provider: z.ZodOptional<z.ZodString>;
          }, z.core.$strip>;
          createdAt: z.ZodString;
        }, z.core.$strip>>;
        references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
          id: z.ZodUUID;
          type: z.ZodLiteral<"image">;
          status: z.ZodEnum<{
            failed: "failed";
            ready: "ready";
            uploading: "uploading";
          }>;
          mimeType: z.ZodString;
          size: z.ZodOptional<z.ZodNumber>;
          width: z.ZodOptional<z.ZodNumber>;
          height: z.ZodOptional<z.ZodNumber>;
          createdAt: z.ZodString;
        }, z.core.$strip>], "type">>>;
      }, z.core.$strip>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
/**
 * POST /s/<token>/comments — create a thread with the first comment.
 */
export declare const createPublicShareCommentThreadApi: {
  readonly method: "POST";
  readonly path: "/s/:token/comments";
  readonly pathParams: z.ZodObject<{
    token: z.ZodString;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    body: z.ZodString;
    displayName: z.ZodString;
    authorToken: z.ZodString;
    shareVersion: z.ZodOptional<z.ZodNumber>;
    referenceIds: z.ZodOptional<z.ZodArray<z.ZodUUID>>;
    draftToken: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * POST /s/<token>/comments/<threadId> — reply to a thread (anonymous reviewer).
 */
export declare const replyPublicShareCommentThreadApi: {
  readonly method: "POST";
  readonly path: "/s/:token/comments/:threadId";
  readonly pathParams: z.ZodObject<{
    token: z.ZodString;
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    body: z.ZodString;
    displayName: z.ZodString;
    authorToken: z.ZodString;
    referenceIds: z.ZodOptional<z.ZodArray<z.ZodUUID>>;
    draftToken: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    body: z.ZodString;
    author: z.ZodObject<{
      displayName: z.ZodString;
      userId: z.ZodOptional<z.ZodUUID>;
      email: z.ZodOptional<z.ZodEmail>;
      provider: z.ZodOptional<z.ZodString>;
    }, z.core.$strip>;
    createdAt: z.ZodString;
    deletedAt: z.ZodOptional<z.ZodString>;
    reactions: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      emoji: z.ZodEnum<{
        "✅": "✅";
        "❤️": "❤️";
        "👀": "👀";
        "👍": "👍";
      }>;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
    }, z.core.$strip>>;
    references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">>>;
  }, z.core.$strip>;
};
/**
 * POST /s/<token>/comments/<threadId>/reactions — toggle a reaction (anonymous).
 */
export declare const togglePublicShareCommentReactionApi: {
  readonly method: "POST";
  readonly path: "/s/:token/comments/:threadId/reactions";
  readonly pathParams: z.ZodObject<{
    token: z.ZodString;
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    commentId: z.ZodUUID;
    emoji: z.ZodEnum<{
      "✅": "✅";
      "❤️": "❤️";
      "👀": "👀";
      "👍": "👍";
    }>;
    displayName: z.ZodString;
    authorToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    reaction: z.ZodOptional<z.ZodObject<{
      id: z.ZodUUID;
      emoji: z.ZodEnum<{
        "✅": "✅";
        "❤️": "❤️";
        "👀": "👀";
        "👍": "👍";
      }>;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
    }, z.core.$strip>>;
    removed: z.ZodBoolean;
  }, z.core.$strip>;
};
/**
 * GET /api/share/comments?shareId=|fileToken= — list threads for the owner.
 */
export declare const listShareCommentsApi: {
  readonly method: "GET";
  readonly path: "/api/share/comments";
  readonly queryParams: z.ZodObject<{
    shareId: z.ZodOptional<z.ZodUUID>;
    fileToken: z.ZodOptional<z.ZodUUID>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    threads: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      shareVersion: z.ZodNumber;
      target: z.ZodDiscriminatedUnion<[z.ZodObject<{
        type: z.ZodLiteral<"document">;
        position: z.ZodObject<{
          x: z.ZodNumber;
          y: z.ZodNumber;
        }, z.core.$strip>;
      }, z.core.$strip>, z.ZodObject<{
        type: z.ZodLiteral<"node">;
        objectId: z.ZodString;
        anchor: z.ZodObject<{
          x: z.ZodNumber;
          y: z.ZodNumber;
        }, z.core.$strip>;
      }, z.core.$strip>], "type">;
      status: z.ZodEnum<{
        archived: "archived";
        open: "open";
        resolved: "resolved";
      }>;
      kind: z.ZodEnum<{
        comment: "comment";
      }>;
      createdAt: z.ZodString;
      updatedAt: z.ZodString;
      comments: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        body: z.ZodString;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
        deletedAt: z.ZodOptional<z.ZodString>;
        reactions: z.ZodArray<z.ZodObject<{
          id: z.ZodUUID;
          emoji: z.ZodEnum<{
            "✅": "✅";
            "❤️": "❤️";
            "👀": "👀";
            "👍": "👍";
          }>;
          author: z.ZodObject<{
            displayName: z.ZodString;
            userId: z.ZodOptional<z.ZodUUID>;
            email: z.ZodOptional<z.ZodEmail>;
            provider: z.ZodOptional<z.ZodString>;
          }, z.core.$strip>;
          createdAt: z.ZodString;
        }, z.core.$strip>>;
        references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
          id: z.ZodUUID;
          type: z.ZodLiteral<"image">;
          status: z.ZodEnum<{
            failed: "failed";
            ready: "ready";
            uploading: "uploading";
          }>;
          mimeType: z.ZodString;
          size: z.ZodOptional<z.ZodNumber>;
          width: z.ZodOptional<z.ZodNumber>;
          height: z.ZodOptional<z.ZodNumber>;
          createdAt: z.ZodString;
        }, z.core.$strip>], "type">>>;
      }, z.core.$strip>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
/**
 * POST /api/share/comments — create a thread as the share owner.
 * Attaches to a share version. Defaults to latest ready, or `0` for comments-only drafts.
 */
export declare const createShareCommentThreadApi: {
  readonly method: "POST";
  readonly path: "/api/share/comments";
  readonly bodySchema: z.ZodObject<{
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    body: z.ZodString;
    displayName: z.ZodOptional<z.ZodString>;
    shareId: z.ZodOptional<z.ZodUUID>;
    fileToken: z.ZodOptional<z.ZodUUID>;
    shareVersion: z.ZodOptional<z.ZodNumber>;
    referenceIds: z.ZodOptional<z.ZodArray<z.ZodUUID>>;
    draftToken: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * POST /api/share/comments/<threadId> — owner reply.
 */
export declare const replyShareCommentThreadApi: {
  readonly method: "POST";
  readonly path: "/api/share/comments/:threadId";
  readonly pathParams: z.ZodObject<{
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    body: z.ZodString;
    displayName: z.ZodOptional<z.ZodString>;
    referenceIds: z.ZodOptional<z.ZodArray<z.ZodUUID>>;
    draftToken: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    body: z.ZodString;
    author: z.ZodObject<{
      displayName: z.ZodString;
      userId: z.ZodOptional<z.ZodUUID>;
      email: z.ZodOptional<z.ZodEmail>;
      provider: z.ZodOptional<z.ZodString>;
    }, z.core.$strip>;
    createdAt: z.ZodString;
    deletedAt: z.ZodOptional<z.ZodString>;
    reactions: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      emoji: z.ZodEnum<{
        "✅": "✅";
        "❤️": "❤️";
        "👀": "👀";
        "👍": "👍";
      }>;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
    }, z.core.$strip>>;
    references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">>>;
  }, z.core.$strip>;
};
/**
 * POST /s/<token>/references — register a reviewer reference upload.
 */
export declare const registerPublicCommentReferenceApi: {
  readonly method: "POST";
  readonly path: "/s/:token/references";
  readonly pathParams: z.ZodObject<{
    token: z.ZodString;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
    contentType: z.ZodEnum<{
      "image/gif": "image/gif";
      "image/jpeg": "image/jpeg";
      "image/png": "image/png";
      "image/webp": "image/webp";
    }>;
    size: z.ZodNumber;
    width: z.ZodOptional<z.ZodNumber>;
    height: z.ZodOptional<z.ZodNumber>;
    fileName: z.ZodOptional<z.ZodString>;
    authorToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    reference: z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">;
    upload: z.ZodObject<{
      kind: z.ZodLiteral<"signed-put">;
      url: z.ZodString;
      headers: z.ZodRecord<z.ZodString, z.ZodString>;
    }, z.core.$strip>;
  }, z.core.$strip>;
};
/**
 * POST /s/<token>/references/<referenceId>/complete — confirm the upload.
 */
export declare const completePublicCommentReferenceApi: {
  readonly method: "POST";
  readonly path: "/s/:token/references/:referenceId/complete";
  readonly pathParams: z.ZodObject<{
    token: z.ZodString;
    referenceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    reference: z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">;
  }, z.core.$strip>;
};
/**
 * DELETE /s/<token>/references/<referenceId> — drop an unattached draft.
 */
export declare const deletePublicCommentReferenceApi: {
  readonly method: "DELETE";
  readonly path: "/s/:token/references/:referenceId";
  readonly pathParams: z.ZodObject<{
    token: z.ZodString;
    referenceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    deleted: z.ZodLiteral<true>;
  }, z.core.$strip>;
};
/**
 * POST /api/share/comments/references — register an author reference upload.
 */
export declare const registerShareCommentReferenceApi: {
  readonly method: "POST";
  readonly path: "/api/share/comments/references";
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
    contentType: z.ZodEnum<{
      "image/gif": "image/gif";
      "image/jpeg": "image/jpeg";
      "image/png": "image/png";
      "image/webp": "image/webp";
    }>;
    size: z.ZodNumber;
    width: z.ZodOptional<z.ZodNumber>;
    height: z.ZodOptional<z.ZodNumber>;
    fileName: z.ZodOptional<z.ZodString>;
    shareId: z.ZodOptional<z.ZodUUID>;
    fileToken: z.ZodOptional<z.ZodUUID>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    reference: z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">;
    upload: z.ZodObject<{
      kind: z.ZodLiteral<"signed-put">;
      url: z.ZodString;
      headers: z.ZodRecord<z.ZodString, z.ZodString>;
    }, z.core.$strip>;
  }, z.core.$strip>;
};
/**
 * POST /api/share/comments/references/<referenceId>/complete — confirm upload.
 */
export declare const completeShareCommentReferenceApi: {
  readonly method: "POST";
  readonly path: "/api/share/comments/references/:referenceId/complete";
  readonly pathParams: z.ZodObject<{
    referenceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    reference: z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">;
  }, z.core.$strip>;
};
/**
 * DELETE /api/share/comments/references/<referenceId> — drop a draft.
 */
export declare const deleteShareCommentReferenceApi: {
  readonly method: "DELETE";
  readonly path: "/api/share/comments/references/:referenceId";
  readonly pathParams: z.ZodObject<{
    referenceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    deleted: z.ZodLiteral<true>;
  }, z.core.$strip>;
};
/**
 * GET /api/share/comments/references/<referenceId> — reference bytes via signed URL.
 *
 * With `format=url` answers `{ url }`; otherwise redirects to the signed URL.
 */
export declare const getShareCommentReferenceContentApi: {
  readonly method: "GET";
  readonly path: "/api/share/comments/references/:referenceId";
  readonly pathParams: z.ZodObject<{
    referenceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly queryParams: z.ZodObject<{
    format: z.ZodOptional<z.ZodLiteral<"url">>;
    size: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    url: z.ZodString;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
/**
 * PATCH /api/share/comments/<threadId> — resolve / reopen / archive.
 */
export declare const updateShareCommentThreadStatusApi: {
  readonly method: "PATCH";
  readonly path: "/api/share/comments/:threadId";
  readonly pathParams: z.ZodObject<{
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * PATCH /api/share/comments/<threadId>/target — move a thread marker (owner).
 */
export declare const updateShareCommentThreadTargetApi: {
  readonly method: "PATCH";
  readonly path: "/api/share/comments/:threadId/target";
  readonly pathParams: z.ZodObject<{
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * PATCH /s/<token>/comments/<threadId>/target — move a thread marker (public).
 */
export declare const updatePublicShareCommentThreadTargetApi: {
  readonly method: "PATCH";
  readonly path: "/s/:token/comments/:threadId/target";
  readonly pathParams: z.ZodObject<{
    token: z.ZodString;
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    displayName: z.ZodString;
    authorToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * POST /api/share/comments/<threadId>/reactions — owner toggle reaction.
 */
export declare const toggleShareCommentReactionApi: {
  readonly method: "POST";
  readonly path: "/api/share/comments/:threadId/reactions";
  readonly pathParams: z.ZodObject<{
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    commentId: z.ZodUUID;
    emoji: z.ZodEnum<{
      "✅": "✅";
      "❤️": "❤️";
      "👀": "👀";
      "👍": "👍";
    }>;
    displayName: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    reaction: z.ZodOptional<z.ZodObject<{
      id: z.ZodUUID;
      emoji: z.ZodEnum<{
        "✅": "✅";
        "❤️": "❤️";
        "👀": "👀";
        "👍": "👍";
      }>;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
    }, z.core.$strip>>;
    removed: z.ZodBoolean;
  }, z.core.$strip>;
};
/**
 * DELETE /api/share/comments/items/<commentId> — soft-delete a comment (owner).
 */
export declare const deleteShareCommentApi: {
  readonly method: "DELETE";
  readonly path: "/api/share/comments/items/:commentId";
  readonly pathParams: z.ZodObject<{
    commentId: z.ZodUUID;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    deleted: z.ZodLiteral<true>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
/**
 * GET /api/cloud-docs/<id>/comments — threads on a cloud document. Anyone who
 * can comment.
 */
export declare const listCloudDocCommentsApi: {
  readonly method: "GET";
  readonly path: "/api/cloud-docs/:id/comments";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    threads: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      shareVersion: z.ZodNumber;
      target: z.ZodDiscriminatedUnion<[z.ZodObject<{
        type: z.ZodLiteral<"document">;
        position: z.ZodObject<{
          x: z.ZodNumber;
          y: z.ZodNumber;
        }, z.core.$strip>;
      }, z.core.$strip>, z.ZodObject<{
        type: z.ZodLiteral<"node">;
        objectId: z.ZodString;
        anchor: z.ZodObject<{
          x: z.ZodNumber;
          y: z.ZodNumber;
        }, z.core.$strip>;
      }, z.core.$strip>], "type">;
      status: z.ZodEnum<{
        archived: "archived";
        open: "open";
        resolved: "resolved";
      }>;
      kind: z.ZodEnum<{
        comment: "comment";
      }>;
      createdAt: z.ZodString;
      updatedAt: z.ZodString;
      comments: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        body: z.ZodString;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
        deletedAt: z.ZodOptional<z.ZodString>;
        reactions: z.ZodArray<z.ZodObject<{
          id: z.ZodUUID;
          emoji: z.ZodEnum<{
            "✅": "✅";
            "❤️": "❤️";
            "👀": "👀";
            "👍": "👍";
          }>;
          author: z.ZodObject<{
            displayName: z.ZodString;
            userId: z.ZodOptional<z.ZodUUID>;
            email: z.ZodOptional<z.ZodEmail>;
            provider: z.ZodOptional<z.ZodString>;
          }, z.core.$strip>;
          createdAt: z.ZodString;
        }, z.core.$strip>>;
        references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
          id: z.ZodUUID;
          type: z.ZodLiteral<"image">;
          status: z.ZodEnum<{
            failed: "failed";
            ready: "ready";
            uploading: "uploading";
          }>;
          mimeType: z.ZodString;
          size: z.ZodOptional<z.ZodNumber>;
          width: z.ZodOptional<z.ZodNumber>;
          height: z.ZodOptional<z.ZodNumber>;
          createdAt: z.ZodString;
        }, z.core.$strip>], "type">>>;
      }, z.core.$strip>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
/**
 * POST /api/cloud-docs/<id>/comments — start a thread. Threads belong to the
 * document, not to a version.
 */
export declare const createCloudDocCommentThreadApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/comments";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    displayName: z.ZodOptional<z.ZodString>;
    authorToken: z.ZodOptional<z.ZodString>;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    body: z.ZodString;
    referenceIds: z.ZodOptional<z.ZodArray<z.ZodUUID>>;
    draftToken: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/comments/<threadId> — reply to a thread.
 */
export declare const replyCloudDocCommentThreadApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/comments/:threadId";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    displayName: z.ZodOptional<z.ZodString>;
    authorToken: z.ZodOptional<z.ZodString>;
    body: z.ZodString;
    referenceIds: z.ZodOptional<z.ZodArray<z.ZodUUID>>;
    draftToken: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    body: z.ZodString;
    author: z.ZodObject<{
      displayName: z.ZodString;
      userId: z.ZodOptional<z.ZodUUID>;
      email: z.ZodOptional<z.ZodEmail>;
      provider: z.ZodOptional<z.ZodString>;
    }, z.core.$strip>;
    createdAt: z.ZodString;
    deletedAt: z.ZodOptional<z.ZodString>;
    reactions: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      emoji: z.ZodEnum<{
        "✅": "✅";
        "❤️": "❤️";
        "👀": "👀";
        "👍": "👍";
      }>;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
    }, z.core.$strip>>;
    references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">>>;
  }, z.core.$strip>;
};
/**
 * PATCH /api/cloud-docs/<id>/comments/<threadId> — resolve / reopen /
 * archive. Anyone who can edit the document.
 */
export declare const updateCloudDocCommentThreadStatusApi: {
  readonly method: "PATCH";
  readonly path: "/api/cloud-docs/:id/comments/:threadId";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * PATCH /api/cloud-docs/<id>/comments/<threadId>/target — move a thread's
 * marker. Editors move any thread; others only the threads they started.
 */
export declare const updateCloudDocCommentThreadTargetApi: {
  readonly method: "PATCH";
  readonly path: "/api/cloud-docs/:id/comments/:threadId/target";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
    threadId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    authorToken: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    shareVersion: z.ZodNumber;
    target: z.ZodDiscriminatedUnion<[z.ZodObject<{
      type: z.ZodLiteral<"document">;
      position: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>, z.ZodObject<{
      type: z.ZodLiteral<"node">;
      objectId: z.ZodString;
      anchor: z.ZodObject<{
        x: z.ZodNumber;
        y: z.ZodNumber;
      }, z.core.$strip>;
    }, z.core.$strip>], "type">;
    status: z.ZodEnum<{
      archived: "archived";
      open: "open";
      resolved: "resolved";
    }>;
    kind: z.ZodEnum<{
      comment: "comment";
    }>;
    createdAt: z.ZodString;
    updatedAt: z.ZodString;
    comments: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      body: z.ZodString;
      author: z.ZodObject<{
        displayName: z.ZodString;
        userId: z.ZodOptional<z.ZodUUID>;
        email: z.ZodOptional<z.ZodEmail>;
        provider: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>;
      createdAt: z.ZodString;
      deletedAt: z.ZodOptional<z.ZodString>;
      reactions: z.ZodArray<z.ZodObject<{
        id: z.ZodUUID;
        emoji: z.ZodEnum<{
          "✅": "✅";
          "❤️": "❤️";
          "👀": "👀";
          "👍": "👍";
        }>;
        author: z.ZodObject<{
          displayName: z.ZodString;
          userId: z.ZodOptional<z.ZodUUID>;
          email: z.ZodOptional<z.ZodEmail>;
          provider: z.ZodOptional<z.ZodString>;
        }, z.core.$strip>;
        createdAt: z.ZodString;
      }, z.core.$strip>>;
      references: z.ZodDefault<z.ZodArray<z.ZodDiscriminatedUnion<[z.ZodObject<{
        id: z.ZodUUID;
        type: z.ZodLiteral<"image">;
        status: z.ZodEnum<{
          failed: "failed";
          ready: "ready";
          uploading: "uploading";
        }>;
        mimeType: z.ZodString;
        size: z.ZodOptional<z.ZodNumber>;
        width: z.ZodOptional<z.ZodNumber>;
        height: z.ZodOptional<z.ZodNumber>;
        createdAt: z.ZodString;
      }, z.core.$strip>], "type">>>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/comments/references — register an image upload.
 */
export declare const registerCloudDocCommentReferenceApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/comments/references";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
    contentType: z.ZodEnum<{
      "image/gif": "image/gif";
      "image/jpeg": "image/jpeg";
      "image/png": "image/png";
      "image/webp": "image/webp";
    }>;
    size: z.ZodNumber;
    width: z.ZodOptional<z.ZodNumber>;
    height: z.ZodOptional<z.ZodNumber>;
    fileName: z.ZodOptional<z.ZodString>;
    authorToken: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    reference: z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">;
    upload: z.ZodObject<{
      kind: z.ZodLiteral<"signed-put">;
      url: z.ZodString;
      headers: z.ZodRecord<z.ZodString, z.ZodString>;
    }, z.core.$strip>;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/comments/references/<referenceId>/complete —
 * confirm the upload.
 */
export declare const completeCloudDocCommentReferenceApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/comments/references/:referenceId/complete";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
    referenceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    reference: z.ZodDiscriminatedUnion<[z.ZodObject<{
      id: z.ZodUUID;
      type: z.ZodLiteral<"image">;
      status: z.ZodEnum<{
        failed: "failed";
        ready: "ready";
        uploading: "uploading";
      }>;
      mimeType: z.ZodString;
      size: z.ZodOptional<z.ZodNumber>;
      width: z.ZodOptional<z.ZodNumber>;
      height: z.ZodOptional<z.ZodNumber>;
      createdAt: z.ZodString;
    }, z.core.$strip>], "type">;
  }, z.core.$strip>;
};
/**
 * DELETE /api/cloud-docs/<id>/comments/references/<referenceId> — drop an
 * unattached draft.
 */
export declare const deleteCloudDocCommentReferenceApi: {
  readonly method: "DELETE";
  readonly path: "/api/cloud-docs/:id/comments/references/:referenceId";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
    referenceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodObject<{
    draftToken: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    deleted: z.ZodLiteral<true>;
  }, z.core.$strip>;
};
/**
 * GET /api/cloud-docs/<id>/comments/references/<referenceId> — reference
 * bytes via signed URL. With `format=url` answers `{ url }`; otherwise
 * redirects to the signed URL.
 */
export declare const getCloudDocCommentReferenceContentApi: {
  readonly method: "GET";
  readonly path: "/api/cloud-docs/:id/comments/references/:referenceId";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
    referenceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly queryParams: z.ZodObject<{
    format: z.ZodOptional<z.ZodLiteral<"url">>;
    size: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    url: z.ZodString;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
type AnnotationTarget = z.infer<typeof annotationTargetSchema>;
type AnnotationThread = z.infer<typeof annotationThreadSchema>;
type AnnotationComment = z.infer<typeof annotationCommentSchema>;
type AnnotationReaction = z.infer<typeof annotationReactionSchema>;
type AnnotationThreadsResponse = z.infer<typeof annotationThreadsResponseSchema>;
type CommentReference = z.infer<typeof commentReferenceSchema>;
type CommentReferenceImageMimeType = (typeof commentReferenceImageMimeTypes)[number];
type CommentReferenceStatus = (typeof commentReferenceStatuses)[number];
type CommentReferenceUploadTarget = z.infer<typeof commentReferenceUploadTargetSchema>;
type RegisterCommentReferenceResponse = z.infer<typeof registerCommentReferenceResponseSchema>;
//#endregion
//#region src/client.d.ts
/**
 * Type helper to extract the request body type from an API definition
 */
type ApiRequestBody<T extends {
  bodySchema: z.ZodTypeAny;
}> = z.infer<T["bodySchema"]>;
/**
 * Type helper to extract the HTTP method from an API definition
 */
type ApiMethod<T extends {
  method: string;
}> = T["method"];
/**
 * Type helper to extract the path from an API definition
 */
type ApiPath<T extends {
  path: string;
}> = T["path"];
/**
 * Type helper to extract path parameters type from an API definition
 */
type ApiPathParams<T> = T extends {
  pathParams: z.ZodTypeAny;
} ? z.infer<T["pathParams"]> : never;
/**
 * Type helper to extract headers type from an API definition
 */
type ApiHeaders<T> = T extends {
  headers: Record<string, string>;
} ? T["headers"] : never;
/**
 * Type helper to extract query parameters type from an API definition
 */
type ApiQueryParams<T> = T extends {
  queryParams: z.ZodTypeAny;
} ? z.infer<T["queryParams"]> : never;
/**
 * Configuration for making API requests
 */
interface ApiRequestConfig {
  baseUrl?: string;
  authToken?: string;
  /** Set to 'manual' to receive redirect responses (e.g. 302) instead of following them */
  redirect?: RequestRedirect;
  signal?: AbortSignal;
  credentials?: RequestCredentials;
  extraHeaders?: Record<string, string>;
}
/**
 * Options for the apiRequest function
 */
type ApiRequestOptions<T extends {
  method: string;
  path: string;
  bodySchema: z.ZodTypeAny;
}> = {
  api: T;
  body: ApiRequestBody<T>;
  config?: ApiRequestConfig;
} & (T extends {
  pathParams: z.ZodTypeAny;
} ? {
  pathParams: ApiPathParams<T>;
} : {
  pathParams?: never;
}) & (T extends {
  queryParams: z.ZodTypeAny;
} ? {
  queryParams: ApiQueryParams<T>;
} : {
  queryParams?: never;
}) & (T extends {
  headers: Record<string, string>;
} ? {
  headers: ApiHeaders<T>;
} : {
  headers?: never;
});
/**
 * Type-safe API request function that validates request body against the schema
 * and ensures all required parameters are provided based on the API definition.
 *
 * @example
 * ```typescript
 * // API without path parameters (with config)
 * const response = await apiRequest({
 *   api: downloadSignerApi,
 *   body: {
 *     bucket: "pencil-desktop-releases",
 *     file: "file.zip",
 *     signedUrlTtl: 60000
 *   },
 *   config: {
 *     baseUrl: "https://api.example.com",
 *     authToken: "token123"
 *   }
 * });
 *
 * // API with path parameters (config is optional)
 * const response = await apiRequest({
 *   api: createDirectoryApi,
 *   pathParams: {
 *     workspaceId: "workspace-123"
 *   },
 *   body: {
 *     type: "directory",
 *     name: "New Folder",
 *     parentId: null
 *   },
 *   // config is optional - defaults to empty baseUrl and authToken
 * });
 *
 * // JSON body request (e.g. signed upload)
 * const response = await apiRequest({
 *   api: uploadFileBySignedUrlApi,
 *   pathParams: {
 *     workspaceId: "workspace-123"
 *   },
 *   body: {
 *     fileName: "design.pen",
 *     fileSize: 1024,
 *     fileType: "application/octet-stream",
 *     parentId: null,
 *   },
 * });
 * ```
 */
export declare function apiRequest<T extends {
  method: string;
  path: string;
  bodySchema: z.ZodTypeAny;
}>(options: ApiRequestOptions<T>): Promise<Response>;
type ApiStreamRequestOptions<T extends {
  method: string;
  path: string;
  bodySchema: z.ZodTypeAny;
}> = {
  api: T;
  body: ApiRequestBody<T>;
  config?: ApiRequestConfig;
};
/**
 * Type-safe streaming API request. Returns the raw Response so callers can
 * passthrough SSE bodies without parsing.
 */
export declare function apiStreamRequest<T extends {
  method: string;
  path: string;
  bodySchema: z.ZodTypeAny;
}>(options: ApiStreamRequestOptions<T>): Promise<Response>;
export declare function getValidationErrors(validationResult: {
  success: false;
  error: ZodError;
}): string;
/** A non-2xx response, with the server's message when it sent one. */
export declare class ApiResponseError extends Error {
  readonly status: number;
  constructor(message: string, status: number);
}
type ResponseSchema<T> = {
  safeParse: (data: unknown) => {
    success: true;
    data: T;
  } | {
    success: false;
    error: {
      issues: {
        message: string;
      }[];
    };
  };
};
/**
 * Parses a response from `apiRequest`, which doesn't throw on an error
 * status: throws ApiResponseError with the server's message instead.
 */
export declare function readJson<T>(response: Response, schema: ResponseSchema<T>): Promise<T>;
//#endregion
//#region src/cloud-docs.d.ts
export declare const CLOUD_DOCUMENT_MAX_PREVIEW_SIZE: number;
export declare const CLOUD_DOCUMENT_PREVIEW_TYPES: readonly ["image/png", "image/webp", "image/jpeg"];
export declare const cloudDocPathSchema: z.ZodString;
export declare const createCloudDocApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs";
  readonly bodySchema: z.ZodObject<{
    name: z.ZodOptional<z.ZodString>;
    workspaceId: z.ZodOptional<z.ZodUUID>;
    pending: z.ZodOptional<z.ZodLiteral<true>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    shareId: z.ZodUUID;
    fileName: z.ZodString;
    version: z.ZodLiteral<0>;
  }, z.core.$strip>;
};
declare const documentListItemSchema: z.ZodObject<{
  shareId: z.ZodUUID;
  fileName: z.ZodString;
  workspaceId: z.ZodUUID;
  workspaceName: z.ZodOptional<z.ZodString>;
  organizationId: z.ZodOptional<z.ZodUUID>;
  organizationName: z.ZodOptional<z.ZodString>;
  ownerName: z.ZodOptional<z.ZodString>;
  isOwner: z.ZodBoolean;
  canEdit: z.ZodBoolean;
  createdAt: z.ZodISODateTime;
  updatedAt: z.ZodISODateTime;
  lastOpenedAt: z.ZodOptional<z.ZodISODateTime>;
  previewUrl: z.ZodOptional<z.ZodURL>;
}, z.core.$strip>;
/**
 * GET /api/cloud-docs?scope=workspace&workspaceId= — documents the caller can
 * open in one of their workspaces. `scope=shared` — documents someone else
 * created, in workspaces the caller is not a member of, that they can open.
 * `scope=dashboard` combines the requested/default workspace with shared docs.
 * `scope=recent` lists documents the caller has opened across workspaces.
 */
export declare const listCloudDocsApi: {
  readonly method: "GET";
  readonly path: "/api/cloud-docs";
  readonly queryParams: z.ZodObject<{
    scope: z.ZodDefault<z.ZodEnum<{
      dashboard: "dashboard";
      recent: "recent";
      shared: "shared";
      workspace: "workspace";
    }>>;
    workspaceId: z.ZodOptional<z.ZodUUID>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    workspaceId: z.ZodOptional<z.ZodUUID>;
    items: z.ZodArray<z.ZodObject<{
      shareId: z.ZodUUID;
      fileName: z.ZodString;
      workspaceId: z.ZodUUID;
      workspaceName: z.ZodOptional<z.ZodString>;
      organizationId: z.ZodOptional<z.ZodUUID>;
      organizationName: z.ZodOptional<z.ZodString>;
      ownerName: z.ZodOptional<z.ZodString>;
      isOwner: z.ZodBoolean;
      canEdit: z.ZodBoolean;
      createdAt: z.ZodISODateTime;
      updatedAt: z.ZodISODateTime;
      lastOpenedAt: z.ZodOptional<z.ZodISODateTime>;
      previewUrl: z.ZodOptional<z.ZodURL>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
export declare const recordCloudDocumentOpenedApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/recents";
  readonly bodySchema: z.ZodObject<{
    shareId: z.ZodUUID;
  }, z.core.$strip>;
};
export declare const removeCloudDocumentRecentsApi: {
  readonly method: "DELETE";
  readonly path: "/api/cloud-docs/recents";
  readonly bodySchema: z.ZodUnion<readonly [z.ZodObject<{
    shareIds: z.ZodArray<z.ZodUUID>;
  }, z.core.$strip>, z.ZodObject<{
    all: z.ZodLiteral<true>;
  }, z.core.$strict>]>;
};
export declare const renameCloudDocApi: {
  readonly method: "PATCH";
  readonly path: "/api/cloud-docs/:id";
  readonly bodySchema: z.ZodObject<{
    name: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    shareId: z.ZodUUID;
    fileName: z.ZodString;
  }, z.core.$strip>;
};
export declare const getCloudDocApi: {
  readonly method: "GET";
  readonly path: "/api/cloud-docs/:id";
  readonly responseSchema: z.ZodObject<{
    shareId: z.ZodUUID;
    fileName: z.ZodString;
    version: z.ZodNumber;
    isOwner: z.ZodBoolean;
    capabilities: z.ZodObject<{
      view: z.ZodLiteral<true>;
      comment: z.ZodBoolean;
      download: z.ZodBoolean;
      edit: z.ZodBoolean;
      editAuthRequired: z.ZodBoolean;
    }, z.core.$strip>;
    previewVersion: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/preview — store an uploaded image as the preview
 * of a version. Anyone who can edit. 400 `MISSING_BLOBS` when the image was
 * not uploaded through `/uploads` first.
 */
export declare const cloudDocPreviewApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/preview";
  readonly bodySchema: z.ZodObject<{
    version: z.ZodNumber;
    sha256: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    version: z.ZodNumber;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/uploads — signed PUT URLs for the hashes the
 * document does not have yet.
 */
export declare const cloudDocUploadsApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/uploads";
  readonly bodySchema: z.ZodObject<{
    files: z.ZodArray<z.ZodObject<{
      sha256: z.ZodString;
      size: z.ZodNumber;
      contentType: z.ZodString;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    uploads: z.ZodArray<z.ZodObject<{
      sha256: z.ZodString;
      signedUploadUrl: z.ZodURL;
      headers: z.ZodRecord<z.ZodString, z.ZodString>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/lock — claim the edit lock for a window under a
 * new token, or take it over. Answers who holds it. Anyone who can edit.
 */
export declare const cloudDocEditLockApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/lock";
  readonly bodySchema: z.ZodObject<{
    sessionId: z.ZodString;
    takeOver: z.ZodOptional<z.ZodBoolean>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    held: z.ZodBoolean;
    token: z.ZodOptional<z.ZodNumber>;
    version: z.ZodOptional<z.ZodNumber>;
    holder: z.ZodOptional<z.ZodObject<{
      name: z.ZodString;
      sameUser: z.ZodBoolean;
      idle: z.ZodBoolean;
    }, z.core.$strip>>;
    claimable: z.ZodBoolean;
    canTakeOver: z.ZodBoolean;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/sync — the head version and the paths written
 * after `since`; for a window naming itself, who holds the edit lock, and
 * with its token a heartbeat that keeps it. Never claims the lock. Anyone
 * who can view.
 */
export declare const cloudDocSyncApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/sync";
  readonly bodySchema: z.ZodObject<{
    since: z.ZodNumber;
    sessionId: z.ZodOptional<z.ZodString>;
    token: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    version: z.ZodNumber;
    paths: z.ZodArray<z.ZodString>;
    lock: z.ZodOptional<z.ZodObject<{
      held: z.ZodBoolean;
      token: z.ZodOptional<z.ZodNumber>;
      version: z.ZodOptional<z.ZodNumber>;
      holder: z.ZodOptional<z.ZodObject<{
        name: z.ZodString;
        sameUser: z.ZodBoolean;
        idle: z.ZodBoolean;
      }, z.core.$strip>>;
      claimable: z.ZodBoolean;
      canTakeOver: z.ZodBoolean;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
export declare const cloudDocReleaseEditLockApi: {
  readonly method: "DELETE";
  readonly path: "/api/cloud-docs/:id/lock";
  readonly bodySchema: z.ZodObject<{
    sessionId: z.ZodString;
    token: z.ZodNumber;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    released: z.ZodBoolean;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/commit — write version `baseVersion + 1`.
 * 409 `STALE_BASE` when the head moved, 400 `MISSING_BLOBS` when a hash was
 * never uploaded, 423 `EDIT_LOCKED` unless the window holds the edit lock
 * under the token it sends.
 */
export declare const cloudDocCommitApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/commit";
  readonly bodySchema: z.ZodObject<{
    baseVersion: z.ZodNumber;
    changes: z.ZodArray<z.ZodObject<{
      path: z.ZodString;
      sha256: z.ZodNullable<z.ZodString>;
    }, z.core.$strip>>;
    editSessionId: z.ZodOptional<z.ZodString>;
    editToken: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    version: z.ZodNumber;
  }, z.core.$strip>;
  readonly editLockedSchema: z.ZodObject<{
    code: z.ZodLiteral<"EDIT_LOCKED">;
  }, z.core.$strip>;
  readonly staleBaseSchema: z.ZodObject<{
    code: z.ZodLiteral<"STALE_BASE">;
    version: z.ZodNumber;
  }, z.core.$strip>;
  readonly missingBlobsSchema: z.ZodObject<{
    code: z.ZodLiteral<"MISSING_BLOBS">;
    sha256: z.ZodArray<z.ZodString>;
  }, z.core.$strip>;
};
/**
 * POST /api/cloud-docs/<id>/import — finish an import: write version 1 from
 * blobs uploaded to a document created with `pending`, and show the document.
 * Its creator only. Once the document is no longer pending this answers its
 * head version, so a finish whose answer was lost can be sent again. 400
 * `MISSING_BLOBS` when a hash was never uploaded.
 */
export declare const cloudDocImportApi: {
  readonly method: "POST";
  readonly path: "/api/cloud-docs/:id/import";
  readonly bodySchema: z.ZodObject<{
    files: z.ZodArray<z.ZodObject<{
      path: z.ZodString;
      sha256: z.ZodString;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    version: z.ZodNumber;
  }, z.core.$strip>;
  readonly missingBlobsSchema: z.ZodObject<{
    code: z.ZodLiteral<"MISSING_BLOBS">;
    sha256: z.ZodArray<z.ZodString>;
  }, z.core.$strip>;
};
export declare const cloudDocFileApi: {
  readonly method: "GET";
  readonly path: "/d/:id/:path*";
  readonly queryParams: z.ZodObject<{
    v: z.ZodOptional<z.ZodCoercedNumber<unknown>>;
    format: z.ZodOptional<z.ZodLiteral<"url">>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    url: z.ZodURL;
  }, z.core.$strip>;
};
type CreateCloudDocBody = z.infer<typeof createCloudDocApi.bodySchema>;
type CreateCloudDocResponse = z.infer<typeof createCloudDocApi.responseSchema>;
type GetCloudDocResponse = z.infer<typeof getCloudDocApi.responseSchema>;
type CloudDocPreviewBody = z.infer<typeof cloudDocPreviewApi.bodySchema>;
type CloudDocPreviewResponse = z.infer<typeof cloudDocPreviewApi.responseSchema>;
type ListCloudDocsResponse = z.infer<typeof listCloudDocsApi.responseSchema>;
type CloudDocumentListItemBody = z.infer<typeof documentListItemSchema>;
type RenameCloudDocBody = z.infer<typeof renameCloudDocApi.bodySchema>;
type RenameCloudDocResponse = z.infer<typeof renameCloudDocApi.responseSchema>;
type CloudDocUploadsBody = z.infer<typeof cloudDocUploadsApi.bodySchema>;
type CloudDocUploadsResponse = z.infer<typeof cloudDocUploadsApi.responseSchema>;
type CloudDocCommitBody = z.infer<typeof cloudDocCommitApi.bodySchema>;
type CloudDocCommitResponse = z.infer<typeof cloudDocCommitApi.responseSchema>;
type CloudDocImportBody = z.infer<typeof cloudDocImportApi.bodySchema>;
type CloudDocImportResponse = z.infer<typeof cloudDocImportApi.responseSchema>;
type CloudDocSyncBody = z.infer<typeof cloudDocSyncApi.bodySchema>;
type CloudDocSyncResponse = z.infer<typeof cloudDocSyncApi.responseSchema>;
//#endregion
//#region src/device-auth.d.ts
/**
 * POST /api/auth/device-auth/start — native client starts a browser sign-in
 * request (PKCE + localhost redirect URI).
 */
export declare const deviceAuthStartApi: {
  readonly method: "POST";
  readonly path: "/api/auth/device-auth/start";
  readonly bodySchema: z.ZodObject<{
    codeChallenge: z.ZodString;
    redirectUri: z.ZodUnion<readonly [z.ZodURL, z.ZodLiteral<"urn:ietf:wg:oauth:2.0:oob">]>;
    deviceId: z.ZodString;
    clientType: z.ZodEnum<{
      cli: "cli";
      desktop: "desktop";
      extension: "extension";
      web: "web";
    }>;
    clientHost: z.ZodOptional<z.ZodString>;
    extensionHost: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    requestId: z.ZodString;
    loginUrl: z.ZodString;
  }, z.core.$strip>;
};
type DeviceAuthStartResponse = z.infer<typeof deviceAuthStartApi.responseSchema>;
/**
 * POST /api/auth/device-auth/token — native client exchanges an authorization
 * code + PKCE verifier for a device session JWT.
 */
export declare const deviceAuthTokenApi: {
  readonly method: "POST";
  readonly path: "/api/auth/device-auth/token";
  readonly bodySchema: z.ZodObject<{
    code: z.ZodString;
    codeVerifier: z.ZodString;
    deviceId: z.ZodString;
    clientType: z.ZodEnum<{
      cli: "cli";
      desktop: "desktop";
      extension: "extension";
      web: "web";
    }>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    sessionToken: z.ZodString;
    email: z.ZodEmail;
    hasSetPassword: z.ZodBoolean;
    needsCompletion: z.ZodBoolean;
    slug: z.ZodOptional<z.ZodString>;
    profileUrl: z.ZodOptional<z.ZodString>;
    status: z.ZodEnum<{
      migrated_new: "migrated_new";
      user_no_password: "user_no_password";
      user_with_password: "user_with_password";
    }>;
  }, z.core.$strip>;
};
type DeviceAuthTokenResponse = z.infer<typeof deviceAuthTokenApi.responseSchema>;
/**
 * POST /api/auth/device-auth/device-code — start an RFC 8628 device-code grant
 * (no loopback; suitable for VS Code Remote / constrained hosts).
 */
export declare const deviceAuthDeviceCodeStartApi: {
  readonly method: "POST";
  readonly path: "/api/auth/device-auth/device-code";
  readonly bodySchema: z.ZodObject<{
    deviceId: z.ZodString;
    clientType: z.ZodEnum<{
      cli: "cli";
      desktop: "desktop";
      extension: "extension";
      web: "web";
    }>;
    clientHost: z.ZodOptional<z.ZodString>;
    extensionHost: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    deviceCode: z.ZodString;
    userCode: z.ZodString;
    verificationUri: z.ZodString;
    verificationUriComplete: z.ZodString;
    expiresIn: z.ZodNumber;
    interval: z.ZodNumber;
  }, z.core.$strip>;
};
type DeviceAuthDeviceCodeStartResponse = z.infer<typeof deviceAuthDeviceCodeStartApi.responseSchema>;
/**
 * POST /api/auth/device-auth/device-code/token — poll until the user authorizes
 * the device code on the web, then receive a device session JWT.
 *
 * Pending polls return HTTP 400 with `{ error: "authorization_pending" }`
 * (RFC 8628). Approved polls return the same session body as /token.
 */
export declare const deviceAuthDeviceCodePollApi: {
  readonly method: "POST";
  readonly path: "/api/auth/device-auth/device-code/token";
  readonly bodySchema: z.ZodObject<{
    deviceCode: z.ZodString;
    deviceId: z.ZodString;
    clientType: z.ZodEnum<{
      cli: "cli";
      desktop: "desktop";
      extension: "extension";
      web: "web";
    }>;
  }, z.core.$strip>;
  /** Successful (authorized) response body. */
  readonly responseSchema: z.ZodObject<{
    sessionToken: z.ZodString;
    email: z.ZodEmail;
    hasSetPassword: z.ZodBoolean;
    needsCompletion: z.ZodBoolean;
    slug: z.ZodOptional<z.ZodString>;
    profileUrl: z.ZodOptional<z.ZodString>;
    status: z.ZodEnum<{
      migrated_new: "migrated_new";
      user_no_password: "user_no_password";
      user_with_password: "user_with_password";
    }>;
  }, z.core.$strip>;
  readonly pendingErrorSchema: z.ZodObject<{
    error: z.ZodEnum<{
      authorization_pending: "authorization_pending";
      expired_token: "expired_token";
      slow_down: "slow_down";
    }>;
    interval: z.ZodOptional<z.ZodNumber>;
    message: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
};
//#endregion
//#region src/gcp-download-signer.d.ts
/**
 * API route definition for the download signer endpoint.
 */
export declare const downloadSignerApi: {
  readonly method: "POST";
  readonly path: "/download";
  readonly bodySchema: z.ZodObject<{
    bucket: z.ZodString;
    file: z.ZodString;
    downloadFileName: z.ZodOptional<z.ZodString>;
    signedUrlTtl: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
};
//#endregion
//#region src/gcp-media-provider.d.ts
export declare const imageGenerationResponseSchema: z.ZodObject<{
  success: z.ZodBoolean;
  image: z.ZodOptional<z.ZodString>;
  error: z.ZodOptional<z.ZodString>;
  content_violation: z.ZodOptional<z.ZodBoolean>;
  request_id: z.ZodOptional<z.ZodString>;
  version: z.ZodOptional<z.ZodString>;
  credits_used: z.ZodOptional<z.ZodNumber>;
  credits_remaining: z.ZodOptional<z.ZodNumber>;
}, z.core.$strip>;
export declare const imageGeneratorGenerateBodySchema: z.ZodObject<{
  prompt: z.ZodString;
  imageGeneratorProvider: z.ZodOptional<z.ZodPipe<z.ZodEnum<{
    nano_banana: "nano_banana";
    nano_banana_3: "nano_banana_3";
    nano_banana_lite: "nano_banana_lite";
    openai: "openai";
    openai_gpt_image_2: "openai_gpt_image_2";
    openai_gpt_image_2_6_flare: "openai_gpt_image_2_6_flare";
    openai_gpt_image_2_6_sunburst: "openai_gpt_image_2_6_sunburst";
    openai_gpt_image_flare: "openai_gpt_image_flare";
    openai_gpt_image_sunburst: "openai_gpt_image_sunburst";
  }>, z.ZodTransform<"nano_banana" | "nano_banana_3" | "nano_banana_lite" | "openai_gpt_image_2_6_flare" | "openai_gpt_image_2_6_sunburst", "nano_banana" | "nano_banana_3" | "nano_banana_lite" | "openai" | "openai_gpt_image_2" | "openai_gpt_image_2_6_flare" | "openai_gpt_image_2_6_sunburst" | "openai_gpt_image_flare" | "openai_gpt_image_sunburst">>>;
}, z.core.$strip>;
export declare const svgGeneratorGenerateBodySchema: z.ZodDiscriminatedUnion<[z.ZodObject<{
  type: z.ZodDefault<z.ZodLiteral<"single-image">>;
  prompt: z.ZodString;
  svgGeneratorProvider: z.ZodOptional<z.ZodEnum<{
    pen: "pen";
    pen_pro: "pen_pro";
    quiver: "quiver";
    quiver_telos: "quiver_telos";
    recraft: "recraft";
  }>>;
}, z.core.$strip>, z.ZodObject<{
  type: z.ZodLiteral<"icon-set">;
  style: z.ZodString;
  subjects: z.ZodArray<z.ZodString>;
}, z.core.$strip>], "type">;
/** POST /generate-image — raster image generation via upstream providers. */
export declare const imageGeneratorGenerateApi: {
  readonly method: "POST";
  readonly path: "/generate-image";
  readonly bodySchema: z.ZodObject<{
    prompt: z.ZodString;
    imageGeneratorProvider: z.ZodOptional<z.ZodPipe<z.ZodEnum<{
      nano_banana: "nano_banana";
      nano_banana_3: "nano_banana_3";
      nano_banana_lite: "nano_banana_lite";
      openai: "openai";
      openai_gpt_image_2: "openai_gpt_image_2";
      openai_gpt_image_2_6_flare: "openai_gpt_image_2_6_flare";
      openai_gpt_image_2_6_sunburst: "openai_gpt_image_2_6_sunburst";
      openai_gpt_image_flare: "openai_gpt_image_flare";
      openai_gpt_image_sunburst: "openai_gpt_image_sunburst";
    }>, z.ZodTransform<"nano_banana" | "nano_banana_3" | "nano_banana_lite" | "openai_gpt_image_2_6_flare" | "openai_gpt_image_2_6_sunburst", "nano_banana" | "nano_banana_3" | "nano_banana_lite" | "openai" | "openai_gpt_image_2" | "openai_gpt_image_2_6_flare" | "openai_gpt_image_2_6_sunburst" | "openai_gpt_image_flare" | "openai_gpt_image_sunburst">>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    success: z.ZodBoolean;
    image: z.ZodOptional<z.ZodString>;
    error: z.ZodOptional<z.ZodString>;
    content_violation: z.ZodOptional<z.ZodBoolean>;
    request_id: z.ZodOptional<z.ZodString>;
    version: z.ZodOptional<z.ZodString>;
    credits_used: z.ZodOptional<z.ZodNumber>;
    credits_remaining: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
};
/** POST /generate-svg — SVG generation streamed as SSE. */
export declare const svgGeneratorGenerateApi: {
  readonly method: "POST";
  readonly path: "/generate-svg";
  readonly bodySchema: z.ZodDiscriminatedUnion<[z.ZodObject<{
    type: z.ZodDefault<z.ZodLiteral<"single-image">>;
    prompt: z.ZodString;
    svgGeneratorProvider: z.ZodOptional<z.ZodEnum<{
      pen: "pen";
      pen_pro: "pen_pro";
      quiver: "quiver";
      quiver_telos: "quiver_telos";
      recraft: "recraft";
    }>>;
  }, z.core.$strip>, z.ZodObject<{
    type: z.ZodLiteral<"icon-set">;
    style: z.ZodString;
    subjects: z.ZodArray<z.ZodString>;
  }, z.core.$strip>], "type">;
  readonly headers: {
    readonly Accept: "text/event-stream";
  };
};
export declare const stockImageSchema: z.ZodObject<{
  id: z.ZodString;
  url: z.ZodString;
  thumb_url: z.ZodString;
  width: z.ZodNumber;
  height: z.ZodNumber;
  description: z.ZodNullable<z.ZodString>;
  attribution: z.ZodObject<{
    name: z.ZodString;
    username: z.ZodString;
    link: z.ZodString;
    service: z.ZodString;
  }, z.core.$strip>;
}, z.core.$strip>;
export declare const getStockImageBodySchema: z.ZodObject<{
  prompt: z.ZodString;
}, z.core.$strip>;
export declare const getStockImageResponseSchema: z.ZodObject<{
  success: z.ZodBoolean;
  image: z.ZodOptional<z.ZodObject<{
    id: z.ZodString;
    url: z.ZodString;
    thumb_url: z.ZodString;
    width: z.ZodNumber;
    height: z.ZodNumber;
    description: z.ZodNullable<z.ZodString>;
    attribution: z.ZodObject<{
      name: z.ZodString;
      username: z.ZodString;
      link: z.ZodString;
      service: z.ZodString;
    }, z.core.$strip>;
  }, z.core.$strip>>;
  error: z.ZodOptional<z.ZodString>;
}, z.core.$strip>;
/** POST /get-stock-image — Unsplash stock image lookup. */
export declare const getStockImageApi: {
  readonly method: "POST";
  readonly path: "/get-stock-image";
  readonly bodySchema: z.ZodObject<{
    prompt: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    success: z.ZodBoolean;
    image: z.ZodOptional<z.ZodObject<{
      id: z.ZodString;
      url: z.ZodString;
      thumb_url: z.ZodString;
      width: z.ZodNumber;
      height: z.ZodNumber;
      description: z.ZodNullable<z.ZodString>;
      attribution: z.ZodObject<{
        name: z.ZodString;
        username: z.ZodString;
        link: z.ZodString;
        service: z.ZodString;
      }, z.core.$strip>;
    }, z.core.$strip>>;
    error: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
};
//#endregion
//#region src/gcp-share-exporter.d.ts
export declare const shareExporterManifestSchema: z.ZodObject<{
  versionId: z.ZodString;
  archiveName: z.ZodString;
  rootPath: z.ZodString;
  bucket: z.ZodString;
  files: z.ZodArray<z.ZodObject<{
    path: z.ZodString;
    objectKey: z.ZodString;
    contentType: z.ZodString;
  }, z.core.$strip>>;
}, z.core.$strip>;
type ShareExporterManifest = z.infer<typeof shareExporterManifestSchema>;
export declare const shareExporterBuildResponseSchema: z.ZodObject<{
  bucket: z.ZodString;
  objectKey: z.ZodString;
}, z.core.$strip>;
/** POST /build — materialize a .zip into temporary export storage. */
export declare const shareExporterBuildApi: {
  readonly method: "POST";
  readonly path: "/build";
  readonly bodySchema: z.ZodObject<{
    versionId: z.ZodString;
    archiveName: z.ZodString;
    rootPath: z.ZodString;
    bucket: z.ZodString;
    files: z.ZodArray<z.ZodObject<{
      path: z.ZodString;
      objectKey: z.ZodString;
      contentType: z.ZodString;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    bucket: z.ZodString;
    objectKey: z.ZodString;
  }, z.core.$strip>;
};
//#endregion
//#region src/gcp-website-importer.d.ts
export declare const websiteImportBodySchema: z.ZodObject<{
  url: z.ZodString;
  viewportWidth: z.ZodOptional<z.ZodNumber>;
}, z.core.$strip>;
export declare const websiteImportErrorSchema: z.ZodObject<{
  success: z.ZodLiteral<false>;
  error: z.ZodString;
}, z.core.$strip>;
type WebsiteImportError = z.infer<typeof websiteImportErrorSchema>;
/**
 * POST /import — Cloud Run: render a public website headlessly and return the
 * browser-import payload (`BrowserImportClipboardData` JSON) that the editor
 * turns into nodes.
 */
export declare const websiteImporterImportApi: {
  readonly method: "POST";
  readonly path: "/import";
  readonly bodySchema: z.ZodObject<{
    url: z.ZodString;
    viewportWidth: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
};
/** POST /api/public/import-website — web-pencil proxy in front of the importer. */
export declare const importWebsiteApi: {
  readonly method: "POST";
  readonly path: "/api/public/import-website";
  readonly bodySchema: z.ZodObject<{
    url: z.ZodString;
    viewportWidth: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
};
//#endregion
//#region src/mcp-connect-token.d.ts
export declare const mcpConnectTokenApi: {
  readonly method: "POST";
  readonly path: "/api/mcp/connect-token";
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
  readonly responseSchema: z.ZodObject<{
    token: z.ZodString;
    expiresAt: z.ZodString;
  }, z.core.$strip>;
};
type McpConnectTokenResponse = z.infer<typeof mcpConnectTokenApi.responseSchema>;
//#endregion
//#region src/organization.d.ts
export declare const ORGANIZATION_DOMAIN_VERIFICATION_PROVIDERS: readonly ["google"];
export declare const organizationDomainVerificationProviderSchema: z.ZodEnum<{
  google: "google";
}>;
type OrganizationDomainVerificationProvider = z.infer<typeof organizationDomainVerificationProviderSchema>;
export declare const organizationWithSlugSchema: z.ZodObject<{
  id: z.ZodUUID;
  name: z.ZodString;
  description: z.ZodOptional<z.ZodNullable<z.ZodString>>;
  is_personal: z.ZodBoolean;
  is_disabled: z.ZodBoolean;
  storage_provider_id: z.ZodOptional<z.ZodNullable<z.ZodUUID>>;
  verified_domain: z.ZodOptional<z.ZodNullable<z.ZodString>>;
  domain_verified_via: z.ZodOptional<z.ZodNullable<z.ZodEnum<{
    google: "google";
  }>>>;
  domain_verified_at: z.ZodOptional<z.ZodNullable<z.ZodUnion<readonly [z.ZodString, z.ZodDate]>>>;
  domain_verified_by: z.ZodOptional<z.ZodNullable<z.ZodUUID>>;
  domain_verification_meta: z.ZodOptional<z.ZodNullable<z.ZodRecord<z.ZodString, z.ZodUnknown>>>;
  created_by: z.ZodUUID;
  created_at: z.ZodUnion<readonly [z.ZodString, z.ZodDate]>;
  slug: z.ZodNullable<z.ZodString>;
}, z.core.$strip>;
type OrganizationWithSlug = z.infer<typeof organizationWithSlugSchema>;
/**
 * POST /api/org/:id/domain/start
 * Begin IdP domain verification for an organization.
 * Body may be empty; provider defaults to google.
 */
export declare const startOrganizationDomainVerificationApi: {
  readonly method: "POST";
  readonly path: "/api/org/:id/domain/start";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodDefault<z.ZodObject<{
    provider: z.ZodOptional<z.ZodEnum<{
      google: "google";
    }>>;
  }, z.core.$strip>>;
  readonly responseSchema: z.ZodObject<{
    authUrl: z.ZodURL;
  }, z.core.$strip>;
};
/**
 * DELETE /api/org/:id/domain
 * Clear the verified domain claim from an organization.
 */
export declare const clearOrganizationVerifiedDomainApi: {
  readonly method: "DELETE";
  readonly path: "/api/org/:id/domain";
  readonly pathParams: z.ZodObject<{
    id: z.ZodUUID;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
  readonly responseSchema: z.ZodObject<{
    id: z.ZodUUID;
    name: z.ZodString;
    description: z.ZodOptional<z.ZodNullable<z.ZodString>>;
    is_personal: z.ZodBoolean;
    is_disabled: z.ZodBoolean;
    storage_provider_id: z.ZodOptional<z.ZodNullable<z.ZodUUID>>;
    verified_domain: z.ZodOptional<z.ZodNullable<z.ZodString>>;
    domain_verified_via: z.ZodOptional<z.ZodNullable<z.ZodEnum<{
      google: "google";
    }>>>;
    domain_verified_at: z.ZodOptional<z.ZodNullable<z.ZodUnion<readonly [z.ZodString, z.ZodDate]>>>;
    domain_verified_by: z.ZodOptional<z.ZodNullable<z.ZodUUID>>;
    domain_verification_meta: z.ZodOptional<z.ZodNullable<z.ZodRecord<z.ZodString, z.ZodUnknown>>>;
    created_by: z.ZodUUID;
    created_at: z.ZodUnion<readonly [z.ZodString, z.ZodDate]>;
    slug: z.ZodNullable<z.ZodString>;
  }, z.core.$strip>;
};
//#endregion
//#region src/share.d.ts
/**
 * Snapshot = immutable versions, no edit. Cloud = live A/B slots, edit allowed.
 * Document = a cloud document stored as versioned files (`/d/<id>`).
 */
export declare const shareLinkKindSchema: z.ZodEnum<{
  cloud: "cloud";
  document: "document";
  snapshot: "snapshot";
}>;
type ShareLinkKind = z.infer<typeof shareLinkKindSchema>;
declare const shareCapabilitySchema: z.ZodEnum<{
  comment: "comment";
  copy: "copy";
  download: "download";
  edit: "edit";
  view: "view";
}>;
type ShareCapability = z.infer<typeof shareCapabilitySchema>;
declare const shareCapabilityPolicyModeSchema: z.ZodEnum<{
  explicit: "explicit";
  inherit: "inherit";
}>;
type ShareCapabilityPolicyMode = z.infer<typeof shareCapabilityPolicyModeSchema>;
export declare const shareAccessRuleSchema: z.ZodObject<{
  id: z.ZodOptional<z.ZodUUID>;
  capability: z.ZodEnum<{
    comment: "comment";
    copy: "copy";
    download: "download";
    edit: "edit";
    view: "view";
  }>;
  ruleType: z.ZodEnum<{
    anyone: "anyone";
    domain: "domain";
    email: "email";
    organization: "organization";
    workspace: "workspace";
  }>;
  organizationId: z.ZodOptional<z.ZodUUID>;
  organizationName: z.ZodOptional<z.ZodString>;
  workspaceId: z.ZodOptional<z.ZodUUID>;
  workspaceName: z.ZodOptional<z.ZodString>;
  email: z.ZodOptional<z.ZodString>;
  domain: z.ZodOptional<z.ZodString>;
}, z.core.$strip>;
type ShareAccessRule = z.infer<typeof shareAccessRuleSchema>;
declare const shareAccessStateSchema: z.ZodObject<{
  mode: z.ZodEnum<{
    anyone: "anyone";
    restricted: "restricted";
  }>;
  viewRules: z.ZodArray<z.ZodObject<{
    id: z.ZodOptional<z.ZodUUID>;
    capability: z.ZodEnum<{
      comment: "comment";
      copy: "copy";
      download: "download";
      edit: "edit";
      view: "view";
    }>;
    ruleType: z.ZodEnum<{
      anyone: "anyone";
      domain: "domain";
      email: "email";
      organization: "organization";
      workspace: "workspace";
    }>;
    organizationId: z.ZodOptional<z.ZodUUID>;
    organizationName: z.ZodOptional<z.ZodString>;
    workspaceId: z.ZodOptional<z.ZodUUID>;
    workspaceName: z.ZodOptional<z.ZodString>;
    email: z.ZodOptional<z.ZodString>;
    domain: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>>;
  commentRules: z.ZodArray<z.ZodObject<{
    id: z.ZodOptional<z.ZodUUID>;
    capability: z.ZodEnum<{
      comment: "comment";
      copy: "copy";
      download: "download";
      edit: "edit";
      view: "view";
    }>;
    ruleType: z.ZodEnum<{
      anyone: "anyone";
      domain: "domain";
      email: "email";
      organization: "organization";
      workspace: "workspace";
    }>;
    organizationId: z.ZodOptional<z.ZodUUID>;
    organizationName: z.ZodOptional<z.ZodString>;
    workspaceId: z.ZodOptional<z.ZodUUID>;
    workspaceName: z.ZodOptional<z.ZodString>;
    email: z.ZodOptional<z.ZodString>;
    domain: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>>;
  editRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
    id: z.ZodOptional<z.ZodUUID>;
    capability: z.ZodEnum<{
      comment: "comment";
      copy: "copy";
      download: "download";
      edit: "edit";
      view: "view";
    }>;
    ruleType: z.ZodEnum<{
      anyone: "anyone";
      domain: "domain";
      email: "email";
      organization: "organization";
      workspace: "workspace";
    }>;
    organizationId: z.ZodOptional<z.ZodUUID>;
    organizationName: z.ZodOptional<z.ZodString>;
    workspaceId: z.ZodOptional<z.ZodUUID>;
    workspaceName: z.ZodOptional<z.ZodString>;
    email: z.ZodOptional<z.ZodString>;
    domain: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>>>;
  downloadRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
    id: z.ZodOptional<z.ZodUUID>;
    capability: z.ZodEnum<{
      comment: "comment";
      copy: "copy";
      download: "download";
      edit: "edit";
      view: "view";
    }>;
    ruleType: z.ZodEnum<{
      anyone: "anyone";
      domain: "domain";
      email: "email";
      organization: "organization";
      workspace: "workspace";
    }>;
    organizationId: z.ZodOptional<z.ZodUUID>;
    organizationName: z.ZodOptional<z.ZodString>;
    workspaceId: z.ZodOptional<z.ZodUUID>;
    workspaceName: z.ZodOptional<z.ZodString>;
    email: z.ZodOptional<z.ZodString>;
    domain: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>>>;
  commentPolicyMode: z.ZodEnum<{
    explicit: "explicit";
    inherit: "inherit";
  }>;
  editPolicyMode: z.ZodOptional<z.ZodEnum<{
    explicit: "explicit";
    inherit: "inherit";
  }>>;
  downloadPolicyMode: z.ZodEnum<{
    explicit: "explicit";
    inherit: "inherit";
  }>;
}, z.core.$strip>;
type ShareAccessState = z.infer<typeof shareAccessStateSchema>;
/** Identity providers that can issue a verified identity for share access. */
declare const identityProviders: readonly ["google", "microsoft", "email_otp"];
type IdentityProvider = (typeof identityProviders)[number];
export declare const identityOAuthProviderSchema: z.ZodEnum<{
  google: "google";
  microsoft: "microsoft";
}>;
type IdentityOAuthProvider = z.infer<typeof identityOAuthProviderSchema>;
/**
 * `live` — A/B slots + mutable root for auto-publish (web-editor).
 * `snapshot` (default) — append immutable versions.
 */
export declare const sharePublishModeSchema: z.ZodEnum<{
  live: "live";
  snapshot: "snapshot";
}>;
type SharePublishMode = z.infer<typeof sharePublishModeSchema>;
/**
 * POST /api/share/start — create share link, draft version + file mappings.
 */
export declare const shareStartApi: {
  readonly method: "POST";
  readonly path: "/api/share/start";
  readonly bodySchema: z.ZodObject<{
    rootFilePath: z.ZodString;
    files: z.ZodArray<z.ZodObject<{
      path: z.ZodString;
      sha256: z.ZodString;
      size: z.ZodNumber;
      contentType: z.ZodString;
    }, z.core.$strip>>;
    shareId: z.ZodOptional<z.ZodUUID>;
    fileToken: z.ZodOptional<z.ZodUUID>;
    sourcePathAtShare: z.ZodOptional<z.ZodString>;
    workspaceId: z.ZodOptional<z.ZodUUID>;
    expiresAt: z.ZodOptional<z.ZodISODateTime>;
    maxDownloads: z.ZodOptional<z.ZodNumber>;
    preview: z.ZodOptional<z.ZodObject<{
      sha256: z.ZodString;
      size: z.ZodNumber;
      contentType: z.ZodLiteral<"image/png">;
    }, z.core.$strip>>;
    mode: z.ZodOptional<z.ZodEnum<{
      live: "live";
      snapshot: "snapshot";
    }>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    workspaceId: z.ZodString;
    shareId: z.ZodString;
    shareToken: z.ZodString;
    shareUrl: z.ZodURL;
    versionId: z.ZodUUID;
    missing: z.ZodArray<z.ZodString>;
    complete: z.ZodOptional<z.ZodBoolean>;
    uploads: z.ZodOptional<z.ZodArray<z.ZodObject<{
      sha256: z.ZodString;
      signedUploadUrl: z.ZodURL;
      headers: z.ZodRecord<z.ZodString, z.ZodString>;
    }, z.core.$strip>>>;
  }, z.core.$strip>;
};
/**
 * POST /api/share/sign — signed PUT URLs for blobs still uploading in the draft version.
 */
export declare const shareSignApi: {
  readonly method: "POST";
  readonly path: "/api/share/sign";
  readonly bodySchema: z.ZodObject<{
    shareId: z.ZodUUID;
    versionId: z.ZodUUID;
    uploads: z.ZodArray<z.ZodObject<{
      sha256: z.ZodString;
      size: z.ZodNumber;
      contentType: z.ZodString;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    uploads: z.ZodArray<z.ZodObject<{
      sha256: z.ZodString;
      signedUploadUrl: z.ZodURL;
      headers: z.ZodRecord<z.ZodString, z.ZodString>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/**
 * POST /api/share/finish — mark draft version ready after blobs are uploaded.
 */
export declare const shareFinishApi: {
  readonly method: "POST";
  readonly path: "/api/share/finish";
  readonly bodySchema: z.ZodObject<{
    shareId: z.ZodUUID;
    versionId: z.ZodUUID;
    rootFilePath: z.ZodString;
    files: z.ZodArray<z.ZodObject<{
      path: z.ZodString;
      sha256: z.ZodString;
      size: z.ZodNumber;
      contentType: z.ZodString;
    }, z.core.$strip>>;
    preview: z.ZodOptional<z.ZodObject<{
      sha256: z.ZodString;
      size: z.ZodNumber;
      contentType: z.ZodLiteral<"image/png">;
    }, z.core.$strip>>;
    mode: z.ZodOptional<z.ZodEnum<{
      live: "live";
      snapshot: "snapshot";
    }>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    workspaceId: z.ZodString;
    shareId: z.ZodString;
    shareToken: z.ZodString;
    versionId: z.ZodString;
    versionNumber: z.ZodNumber;
    shareUrl: z.ZodURL;
  }, z.core.$strip>;
};
/**
 * GET /api/share?shareId=<uuid> — list versions for a share link (workspace versions modal).
 */
export declare const listShareVersionsApi: {
  readonly method: "GET";
  readonly path: "/api/share";
  readonly queryParams: z.ZodObject<{
    shareId: z.ZodUUID;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    versions: z.ZodArray<z.ZodObject<{
      id: z.ZodUUID;
      versionNumber: z.ZodNumber;
      createdAt: z.ZodString;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
/** GET /s/<token>/manifest (?v=<version> for a specific version) */
export declare const shareRuntimeManifestSchema: z.ZodObject<{
  version: z.ZodNumber;
  rootPath: z.ZodString;
  previewObjectId: z.ZodOptional<z.ZodUUID>;
  etag: z.ZodOptional<z.ZodString>;
  files: z.ZodRecord<z.ZodString, z.ZodObject<{
    id: z.ZodUUID;
    contentType: z.ZodString;
    sha256: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>>;
  capabilities: z.ZodOptional<z.ZodObject<{
    view: z.ZodLiteral<true>;
    comment: z.ZodBoolean;
    download: z.ZodBoolean;
    commentAuthRequired: z.ZodOptional<z.ZodBoolean>;
    commentRestriction: z.ZodOptional<z.ZodEnum<{
      membership: "membership";
      recipients: "recipients";
    }>>;
    downloadAuthRequired: z.ZodOptional<z.ZodBoolean>;
    downloadRestriction: z.ZodOptional<z.ZodEnum<{
      membership: "membership";
      recipients: "recipients";
    }>>;
    edit: z.ZodOptional<z.ZodBoolean>;
    editAuthRequired: z.ZodOptional<z.ZodBoolean>;
    shareId: z.ZodOptional<z.ZodUUID>;
    viewerEmail: z.ZodOptional<z.ZodEmail>;
  }, z.core.$strip>>;
}, z.core.$strip>;
type ShareRuntimeManifest = z.infer<typeof shareRuntimeManifestSchema>;
/** GET /s/<token>/objects/<id>?format=url — signed download URL for direct client fetch */
export declare const shareObjectSignedUrlSchema: z.ZodObject<{
  url: z.ZodURL;
}, z.core.$strip>;
type ShareObjectSignedUrl = z.infer<typeof shareObjectSignedUrlSchema>;
/**
 * GET /api/share/status?shareId=<uuid>|fileToken=<uuid>&targetWorkspaceId=<uuid?>
 * Share link metadata and workspace mismatch check for the editor.
 */
export declare const shareStatusApi: {
  readonly method: "GET";
  readonly path: "/api/share/status";
  readonly queryParams: z.ZodObject<{
    shareId: z.ZodOptional<z.ZodUUID>;
    fileToken: z.ZodOptional<z.ZodUUID>;
    targetWorkspaceId: z.ZodOptional<z.ZodUUID>;
    hintPath: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    shareId: z.ZodString;
    shareToken: z.ZodString;
    shareUrl: z.ZodURL;
    hasReadyVersion: z.ZodBoolean;
    kind: z.ZodEnum<{
      cloud: "cloud";
      document: "document";
      snapshot: "snapshot";
    }>;
    isLive: z.ZodOptional<z.ZodBoolean>;
    workspaceId: z.ZodString;
    workspaceName: z.ZodString;
    isDisabled: z.ZodBoolean;
    targetWorkspaceId: z.ZodString;
    targetWorkspaceName: z.ZodString;
    workspaceMismatch: z.ZodBoolean;
    sourcePathAtShare: z.ZodOptional<z.ZodString>;
    pathMismatch: z.ZodOptional<z.ZodBoolean>;
    access: z.ZodObject<{
      mode: z.ZodEnum<{
        anyone: "anyone";
        restricted: "restricted";
      }>;
      viewRules: z.ZodArray<z.ZodObject<{
        id: z.ZodOptional<z.ZodUUID>;
        capability: z.ZodEnum<{
          comment: "comment";
          copy: "copy";
          download: "download";
          edit: "edit";
          view: "view";
        }>;
        ruleType: z.ZodEnum<{
          anyone: "anyone";
          domain: "domain";
          email: "email";
          organization: "organization";
          workspace: "workspace";
        }>;
        organizationId: z.ZodOptional<z.ZodUUID>;
        organizationName: z.ZodOptional<z.ZodString>;
        workspaceId: z.ZodOptional<z.ZodUUID>;
        workspaceName: z.ZodOptional<z.ZodString>;
        email: z.ZodOptional<z.ZodString>;
        domain: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>>;
      commentRules: z.ZodArray<z.ZodObject<{
        id: z.ZodOptional<z.ZodUUID>;
        capability: z.ZodEnum<{
          comment: "comment";
          copy: "copy";
          download: "download";
          edit: "edit";
          view: "view";
        }>;
        ruleType: z.ZodEnum<{
          anyone: "anyone";
          domain: "domain";
          email: "email";
          organization: "organization";
          workspace: "workspace";
        }>;
        organizationId: z.ZodOptional<z.ZodUUID>;
        organizationName: z.ZodOptional<z.ZodString>;
        workspaceId: z.ZodOptional<z.ZodUUID>;
        workspaceName: z.ZodOptional<z.ZodString>;
        email: z.ZodOptional<z.ZodString>;
        domain: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>>;
      editRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
        id: z.ZodOptional<z.ZodUUID>;
        capability: z.ZodEnum<{
          comment: "comment";
          copy: "copy";
          download: "download";
          edit: "edit";
          view: "view";
        }>;
        ruleType: z.ZodEnum<{
          anyone: "anyone";
          domain: "domain";
          email: "email";
          organization: "organization";
          workspace: "workspace";
        }>;
        organizationId: z.ZodOptional<z.ZodUUID>;
        organizationName: z.ZodOptional<z.ZodString>;
        workspaceId: z.ZodOptional<z.ZodUUID>;
        workspaceName: z.ZodOptional<z.ZodString>;
        email: z.ZodOptional<z.ZodString>;
        domain: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>>>;
      downloadRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
        id: z.ZodOptional<z.ZodUUID>;
        capability: z.ZodEnum<{
          comment: "comment";
          copy: "copy";
          download: "download";
          edit: "edit";
          view: "view";
        }>;
        ruleType: z.ZodEnum<{
          anyone: "anyone";
          domain: "domain";
          email: "email";
          organization: "organization";
          workspace: "workspace";
        }>;
        organizationId: z.ZodOptional<z.ZodUUID>;
        organizationName: z.ZodOptional<z.ZodString>;
        workspaceId: z.ZodOptional<z.ZodUUID>;
        workspaceName: z.ZodOptional<z.ZodString>;
        email: z.ZodOptional<z.ZodString>;
        domain: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>>>;
      commentPolicyMode: z.ZodEnum<{
        explicit: "explicit";
        inherit: "inherit";
      }>;
      editPolicyMode: z.ZodOptional<z.ZodEnum<{
        explicit: "explicit";
        inherit: "inherit";
      }>>;
      downloadPolicyMode: z.ZodEnum<{
        explicit: "explicit";
        inherit: "inherit";
      }>;
    }, z.core.$strip>;
    expiresAt: z.ZodOptional<z.ZodNullable<z.ZodISODateTime>>;
    maxDownloads: z.ZodOptional<z.ZodNullable<z.ZodNumber>>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
type ShareStatus = z.infer<typeof shareStatusApi.responseSchema>;
/**
 * POST /api/share/convert — flip a share between snapshot and cloud in place.
 * Owner-only. Same shareId and token; freeze keeps the active head pointer and
 * clears edit grants.
 */
export declare const convertShareApi: {
  readonly method: "POST";
  readonly path: "/api/share/convert";
  readonly bodySchema: z.ZodObject<{
    shareId: z.ZodUUID;
    kind: z.ZodEnum<{
      cloud: "cloud";
      snapshot: "snapshot";
    }>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    shareId: z.ZodUUID;
    shareToken: z.ZodString;
    shareUrl: z.ZodURL;
    kind: z.ZodEnum<{
      cloud: "cloud";
      document: "document";
      snapshot: "snapshot";
    }>;
  }, z.core.$strip>;
};
type ConvertShareBody = z.infer<typeof convertShareApi.bodySchema>;
type ConvertShareResponse = z.infer<typeof convertShareApi.responseSchema>;
/**
 * GET /api/share/resolve?shareId= — ACL-aware open path for a cloud (or
 * snapshot) share by id. Returns the token and the caller's capabilities for
 * view-allowed callers; 404 otherwise so a shareId never reveals existence.
 */
export declare const resolveShareApi: {
  readonly method: "GET";
  readonly path: "/api/share/resolve";
  readonly queryParams: z.ZodObject<{
    shareId: z.ZodUUID;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    shareId: z.ZodUUID;
    shareToken: z.ZodString;
    shareUrl: z.ZodURL;
    kind: z.ZodEnum<{
      cloud: "cloud";
      document: "document";
      snapshot: "snapshot";
    }>;
    capabilities: z.ZodObject<{
      view: z.ZodLiteral<true>;
      comment: z.ZodBoolean;
      download: z.ZodBoolean;
      edit: z.ZodBoolean;
      editAuthRequired: z.ZodOptional<z.ZodBoolean>;
      shareId: z.ZodOptional<z.ZodUUID>;
      commentAuthRequired: z.ZodOptional<z.ZodBoolean>;
      commentRestriction: z.ZodOptional<z.ZodEnum<{
        membership: "membership";
        recipients: "recipients";
      }>>;
      downloadAuthRequired: z.ZodOptional<z.ZodBoolean>;
      downloadRestriction: z.ZodOptional<z.ZodEnum<{
        membership: "membership";
        recipients: "recipients";
      }>>;
      viewerEmail: z.ZodOptional<z.ZodEmail>;
    }, z.core.$strip>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
type ResolveShareResponse = z.infer<typeof resolveShareApi.responseSchema>;
/** One cloud document in a dashboard catalog (the share link itself). */
export declare const cloudDocListItemSchema: z.ZodObject<{
  shareId: z.ZodUUID;
  shareToken: z.ZodString;
  shareUrl: z.ZodURL;
  kind: z.ZodLiteral<"cloud">;
  name: z.ZodString;
  sourcePathAtShare: z.ZodOptional<z.ZodString>;
  workspaceId: z.ZodUUID;
  workspaceName: z.ZodOptional<z.ZodString>;
  updatedAt: z.ZodISODateTime;
  createdAt: z.ZodISODateTime;
  role: z.ZodEnum<{
    editor: "editor";
    owner: "owner";
    viewer: "viewer";
  }>;
}, z.core.$strip>;
type CloudDocListItem = z.infer<typeof cloudDocListItemSchema>;
/**
 * GET /api/share/cloud-docs?workspaceId= — cloud-kind links in a workspace the
 * caller can access, filtered to links they may view.
 */
export declare const listWorkspaceCloudDocsApi: {
  readonly method: "GET";
  readonly path: "/api/share/cloud-docs";
  readonly queryParams: z.ZodObject<{
    workspaceId: z.ZodUUID;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    items: z.ZodArray<z.ZodObject<{
      shareId: z.ZodUUID;
      shareToken: z.ZodString;
      shareUrl: z.ZodURL;
      kind: z.ZodLiteral<"cloud">;
      name: z.ZodString;
      sourcePathAtShare: z.ZodOptional<z.ZodString>;
      workspaceId: z.ZodUUID;
      workspaceName: z.ZodOptional<z.ZodString>;
      updatedAt: z.ZodISODateTime;
      createdAt: z.ZodISODateTime;
      role: z.ZodEnum<{
        editor: "editor";
        owner: "owner";
        viewer: "viewer";
      }>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
type ListWorkspaceCloudDocsResponse = z.infer<typeof listWorkspaceCloudDocsApi.responseSchema>;
/**
 * GET /api/share/cloud-docs/shared-with-me — cloud links where the caller has
 * edit (not merely view), excluding links they created and links in workspaces
 * they already belong to (those show under the workspace catalog).
 */
export declare const listSharedWithMeCloudDocsApi: {
  readonly method: "GET";
  readonly path: "/api/share/cloud-docs/shared-with-me";
  readonly responseSchema: z.ZodObject<{
    items: z.ZodArray<z.ZodObject<{
      shareId: z.ZodUUID;
      shareToken: z.ZodString;
      shareUrl: z.ZodURL;
      kind: z.ZodLiteral<"cloud">;
      name: z.ZodString;
      sourcePathAtShare: z.ZodOptional<z.ZodString>;
      workspaceId: z.ZodUUID;
      workspaceName: z.ZodOptional<z.ZodString>;
      updatedAt: z.ZodISODateTime;
      createdAt: z.ZodISODateTime;
      role: z.ZodEnum<{
        editor: "editor";
        owner: "owner";
        viewer: "viewer";
      }>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
};
type ListSharedWithMeCloudDocsResponse = z.infer<typeof listSharedWithMeCloudDocsApi.responseSchema>;
/**
 * POST /api/share/access — replace view rules and optional capability policy modes.
 */
export declare const updateShareAccessApi: {
  readonly method: "POST";
  readonly path: "/api/share/access";
  readonly bodySchema: z.ZodObject<{
    shareId: z.ZodUUID;
    viewRules: z.ZodArray<z.ZodObject<{
      organizationId: z.ZodOptional<z.ZodUUID>;
      organizationName: z.ZodOptional<z.ZodString>;
      workspaceId: z.ZodOptional<z.ZodUUID>;
      workspaceName: z.ZodOptional<z.ZodString>;
      email: z.ZodOptional<z.ZodString>;
      domain: z.ZodOptional<z.ZodString>;
      ruleType: z.ZodEnum<{
        anyone: "anyone";
        domain: "domain";
        email: "email";
        organization: "organization";
        workspace: "workspace";
      }>;
    }, z.core.$strip>>;
    commentPolicyMode: z.ZodOptional<z.ZodEnum<{
      explicit: "explicit";
      inherit: "inherit";
    }>>;
    commentRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
      organizationId: z.ZodOptional<z.ZodUUID>;
      organizationName: z.ZodOptional<z.ZodString>;
      workspaceId: z.ZodOptional<z.ZodUUID>;
      workspaceName: z.ZodOptional<z.ZodString>;
      email: z.ZodOptional<z.ZodString>;
      domain: z.ZodOptional<z.ZodString>;
      ruleType: z.ZodEnum<{
        anyone: "anyone";
        domain: "domain";
        email: "email";
        organization: "organization";
        workspace: "workspace";
      }>;
    }, z.core.$strip>>>;
    editPolicyMode: z.ZodOptional<z.ZodEnum<{
      explicit: "explicit";
      inherit: "inherit";
    }>>;
    editRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
      organizationId: z.ZodOptional<z.ZodUUID>;
      organizationName: z.ZodOptional<z.ZodString>;
      workspaceId: z.ZodOptional<z.ZodUUID>;
      workspaceName: z.ZodOptional<z.ZodString>;
      email: z.ZodOptional<z.ZodString>;
      domain: z.ZodOptional<z.ZodString>;
      ruleType: z.ZodEnum<{
        anyone: "anyone";
        domain: "domain";
        email: "email";
        organization: "organization";
        workspace: "workspace";
      }>;
    }, z.core.$strip>>>;
    downloadPolicyMode: z.ZodOptional<z.ZodEnum<{
      explicit: "explicit";
      inherit: "inherit";
    }>>;
    downloadRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
      organizationId: z.ZodOptional<z.ZodUUID>;
      organizationName: z.ZodOptional<z.ZodString>;
      workspaceId: z.ZodOptional<z.ZodUUID>;
      workspaceName: z.ZodOptional<z.ZodString>;
      email: z.ZodOptional<z.ZodString>;
      domain: z.ZodOptional<z.ZodString>;
      ruleType: z.ZodEnum<{
        anyone: "anyone";
        domain: "domain";
        email: "email";
        organization: "organization";
        workspace: "workspace";
      }>;
    }, z.core.$strip>>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    access: z.ZodObject<{
      mode: z.ZodEnum<{
        anyone: "anyone";
        restricted: "restricted";
      }>;
      viewRules: z.ZodArray<z.ZodObject<{
        id: z.ZodOptional<z.ZodUUID>;
        capability: z.ZodEnum<{
          comment: "comment";
          copy: "copy";
          download: "download";
          edit: "edit";
          view: "view";
        }>;
        ruleType: z.ZodEnum<{
          anyone: "anyone";
          domain: "domain";
          email: "email";
          organization: "organization";
          workspace: "workspace";
        }>;
        organizationId: z.ZodOptional<z.ZodUUID>;
        organizationName: z.ZodOptional<z.ZodString>;
        workspaceId: z.ZodOptional<z.ZodUUID>;
        workspaceName: z.ZodOptional<z.ZodString>;
        email: z.ZodOptional<z.ZodString>;
        domain: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>>;
      commentRules: z.ZodArray<z.ZodObject<{
        id: z.ZodOptional<z.ZodUUID>;
        capability: z.ZodEnum<{
          comment: "comment";
          copy: "copy";
          download: "download";
          edit: "edit";
          view: "view";
        }>;
        ruleType: z.ZodEnum<{
          anyone: "anyone";
          domain: "domain";
          email: "email";
          organization: "organization";
          workspace: "workspace";
        }>;
        organizationId: z.ZodOptional<z.ZodUUID>;
        organizationName: z.ZodOptional<z.ZodString>;
        workspaceId: z.ZodOptional<z.ZodUUID>;
        workspaceName: z.ZodOptional<z.ZodString>;
        email: z.ZodOptional<z.ZodString>;
        domain: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>>;
      editRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
        id: z.ZodOptional<z.ZodUUID>;
        capability: z.ZodEnum<{
          comment: "comment";
          copy: "copy";
          download: "download";
          edit: "edit";
          view: "view";
        }>;
        ruleType: z.ZodEnum<{
          anyone: "anyone";
          domain: "domain";
          email: "email";
          organization: "organization";
          workspace: "workspace";
        }>;
        organizationId: z.ZodOptional<z.ZodUUID>;
        organizationName: z.ZodOptional<z.ZodString>;
        workspaceId: z.ZodOptional<z.ZodUUID>;
        workspaceName: z.ZodOptional<z.ZodString>;
        email: z.ZodOptional<z.ZodString>;
        domain: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>>>;
      downloadRules: z.ZodOptional<z.ZodArray<z.ZodObject<{
        id: z.ZodOptional<z.ZodUUID>;
        capability: z.ZodEnum<{
          comment: "comment";
          copy: "copy";
          download: "download";
          edit: "edit";
          view: "view";
        }>;
        ruleType: z.ZodEnum<{
          anyone: "anyone";
          domain: "domain";
          email: "email";
          organization: "organization";
          workspace: "workspace";
        }>;
        organizationId: z.ZodOptional<z.ZodUUID>;
        organizationName: z.ZodOptional<z.ZodString>;
        workspaceId: z.ZodOptional<z.ZodUUID>;
        workspaceName: z.ZodOptional<z.ZodString>;
        email: z.ZodOptional<z.ZodString>;
        domain: z.ZodOptional<z.ZodString>;
      }, z.core.$strip>>>;
      commentPolicyMode: z.ZodEnum<{
        explicit: "explicit";
        inherit: "inherit";
      }>;
      editPolicyMode: z.ZodOptional<z.ZodEnum<{
        explicit: "explicit";
        inherit: "inherit";
      }>>;
      downloadPolicyMode: z.ZodEnum<{
        explicit: "explicit";
        inherit: "inherit";
      }>;
    }, z.core.$strip>;
  }, z.core.$strip>;
};
type UpdateShareAccessBody = z.infer<typeof updateShareAccessApi.bodySchema>;
/**
 * POST /api/share/ensure-draft — create a comments-only share link + version 0
 * without uploading document bytes. Does not return a public share URL.
 */
export declare const ensureDraftShareApi: {
  readonly method: "POST";
  readonly path: "/api/share/ensure-draft";
  readonly bodySchema: z.ZodObject<{
    fileToken: z.ZodUUID;
    workspaceId: z.ZodOptional<z.ZodUUID>;
    sourcePathAtShare: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    shareId: z.ZodUUID;
    status: z.ZodEnum<{
      existing: "existing";
      new: "new";
    }>;
  }, z.core.$strip>;
};
/** DELETE /api/share — revoke, disable, delete link, or delete one version. */
export declare const revokeShareApi: {
  readonly method: "DELETE";
  readonly path: "/api/share";
  readonly bodySchema: z.ZodObject<{
    shareId: z.ZodUUID;
    action: z.ZodEnum<{
      delete: "delete";
      "delete-version": "delete-version";
      disable: "disable";
      revoke: "revoke";
    }>;
    versionId: z.ZodOptional<z.ZodUUID>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    shareUrl: z.ZodOptional<z.ZodURL>;
    shareToken: z.ZodOptional<z.ZodString>;
    disabled: z.ZodOptional<z.ZodLiteral<true>>;
    deletedWholeShare: z.ZodOptional<z.ZodBoolean>;
    remainingVersionCount: z.ZodOptional<z.ZodNumber>;
    deletedWorkspaceItemCount: z.ZodOptional<z.ZodNumber>;
  }, z.core.$strip>;
};
/**
 * POST /api/share-viewer/editor-session/mint
 * NextAuth session required. Mints a one-time code for web-editor device JWT handoff.
 */
export declare const mintEditorSessionHandoffApi: {
  readonly method: "POST";
  readonly path: "/api/share-viewer/editor-session/mint";
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
  readonly responseSchema: z.ZodObject<{
    code: z.ZodString;
    email: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
};
/**
 * POST /api/share-viewer/editor-session/exchange
 * Body: { code, deviceId }. Exchanges the handoff code for a web-editor device JWT.
 */
export declare const exchangeEditorSessionHandoffApi: {
  readonly method: "POST";
  readonly path: "/api/share-viewer/editor-session/exchange";
  readonly bodySchema: z.ZodObject<{
    code: z.ZodString;
    deviceId: z.ZodString;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    email: z.ZodEmail;
    sessionToken: z.ZodString;
    slug: z.ZodOptional<z.ZodString>;
    profileUrl: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
};
//#endregion
//#region src/share-comments-client.d.ts
type ShareCommentsList = {
  status: "shared";
  threads: AnnotationThread[];
} | {
  status: "not-shared";
} | {
  status: "signed-out";
};
/** Uploaded images to attach, from a compose session's draft. */
type ShareCommentAttachments = {
  referenceIds?: string[];
  draftToken?: string;
};
/** 404: never shared (or not by this user); 401: the session was rejected. */
export declare function listShareComments(config: ApiRequestConfig, fileToken: string): Promise<ShareCommentsList>;
/** Creates or reuses the private comments-only share for a document. */
export declare function ensureDraftShare(config: ApiRequestConfig, fileToken: string): Promise<{
  shareId: string;
}>;
export declare function createShareCommentThread(config: ApiRequestConfig, params: {
  fileToken: string;
  target: AnnotationTarget;
  body: string;
} & ShareCommentAttachments): Promise<AnnotationThread>;
export declare function replyShareCommentThread(config: ApiRequestConfig, params: {
  threadId: string;
  body: string;
} & ShareCommentAttachments): Promise<AnnotationComment>;
export declare function updateShareCommentThreadStatus(config: ApiRequestConfig, params: {
  threadId: string;
  status: AnnotationThread["status"];
}): Promise<AnnotationThread>;
export declare function updateShareCommentThreadTarget(config: ApiRequestConfig, params: {
  threadId: string;
  target: AnnotationTarget;
}): Promise<AnnotationThread>;
/** A short-lived URL to a comment image's bytes, optionally resized. */
export declare function getShareCommentReferenceUrl(config: ApiRequestConfig, params: {
  referenceId: string;
  size?: number;
}): Promise<string>;
//#endregion
//#region src/storage-providers.d.ts
export declare const STORAGE_PROVIDER_TYPES: readonly ["gcs"];
/**
 * API route definition for creating a storage provider (admin).
 *
 * POST /api/admin/storage-providers
 * Content-Type: application/json
 */
export declare const createStorageProviderApi: {
  readonly method: "POST";
  readonly path: "/api/admin/storage-providers";
  readonly bodySchema: z.ZodObject<{
    provider: z.ZodEnum<{
      gcs: "gcs";
    }>;
    region: z.ZodString;
    container: z.ZodString;
    artifactsContainer: z.ZodOptional<z.ZodString>;
    config: z.ZodOptional<z.ZodUnknown>;
    isDefault: z.ZodOptional<z.ZodBoolean>;
  }, z.core.$strip>;
};
/**
 * API route definition for updating a storage provider (admin).
 *
 * PATCH /api/admin/storage-providers
 * Content-Type: application/json
 */
export declare const updateStorageProviderApi: {
  readonly method: "PATCH";
  readonly path: "/api/admin/storage-providers";
  readonly bodySchema: z.ZodObject<{
    id: z.ZodString;
    provider: z.ZodOptional<z.ZodEnum<{
      gcs: "gcs";
    }>>;
    region: z.ZodOptional<z.ZodString>;
    container: z.ZodOptional<z.ZodString>;
    artifactsContainer: z.ZodOptional<z.ZodUnion<readonly [z.ZodString, z.ZodNull]>>;
    config: z.ZodOptional<z.ZodUnknown>;
    isDefault: z.ZodOptional<z.ZodBoolean>;
    isDisabled: z.ZodOptional<z.ZodBoolean>;
  }, z.core.$strip>;
};
/**
 * API route definition for deleting a storage provider (admin).
 *
 * DELETE /api/admin/storage-providers?id={id}
 */
export declare const deleteStorageProviderApi: {
  readonly method: "DELETE";
  readonly path: "/api/admin/storage-providers";
  readonly queryParams: z.ZodObject<{
    id: z.ZodString;
  }, z.core.$strip>;
};
//#endregion
//#region src/tutorials.d.ts
export declare enum LearnCategory {
  All = 0,
  GettingStarted = 1,
  EditorBasics = 2,
  DesignSystems = 3,
  DesignAndCode = 4
}
export declare const tutorialFeedsSchema: z.ZodArray<z.ZodObject<{
  category: z.ZodEnum<typeof LearnCategory>;
  videos: z.ZodArray<z.ZodObject<{
    id: z.ZodString;
    title: z.ZodString;
  }, z.core.$strip>>;
}, z.core.$strip>>;
type TutorialFeeds = z.infer<typeof tutorialFeedsSchema>;
//#endregion
//#region src/upgrade-options.d.ts
export declare enum SubscriptionCancellation {
  /** Stripe couldn't be reached, so the cancellation state is unknown. */
  Unknown = 0,
  NotScheduled = 1,
  /** Set to cancel at the end of the period; still active until then. */
  Scheduled = 2
}
/** A single recurring price for a plan, on a given billing interval. */
export declare const planPriceSchema: z.ZodObject<{
  priceId: z.ZodString;
  unitAmount: z.ZodNullable<z.ZodNumber>;
  currency: z.ZodString;
  interval: z.ZodEnum<{
    month: "month";
    year: "year";
  }>;
}, z.core.$strip>;
type PlanPrice = z.infer<typeof planPriceSchema>;
/** A purchasable plan a user can upgrade to, with monthly and annual prices. */
export declare const upgradeOptionSchema: z.ZodObject<{
  id: z.ZodString;
  name: z.ZodString;
  description: z.ZodNullable<z.ZodString>;
  monthly: z.ZodNullable<z.ZodObject<{
    priceId: z.ZodString;
    unitAmount: z.ZodNullable<z.ZodNumber>;
    currency: z.ZodString;
    interval: z.ZodEnum<{
      month: "month";
      year: "year";
    }>;
  }, z.core.$strip>>;
  annual: z.ZodNullable<z.ZodObject<{
    priceId: z.ZodString;
    unitAmount: z.ZodNullable<z.ZodNumber>;
    currency: z.ZodString;
    interval: z.ZodEnum<{
      month: "month";
      year: "year";
    }>;
  }, z.core.$strip>>;
}, z.core.$strip>;
type UpgradeOption = z.infer<typeof upgradeOptionSchema>;
/**
 * Early-user discount applied to new subscriptions for eligible organizations.
 * Present only when the org qualifies (created before the cutoff, no active
 * subscription); used to show struck-out vs. discounted pricing.
 */
export declare const earlyBirdOfferSchema: z.ZodObject<{
  percentOff: z.ZodNumber;
  durationInMonths: z.ZodNumber;
  endsAt: z.ZodOptional<z.ZodISODateTime>;
}, z.core.$strip>;
type EarlyBirdOffer = z.infer<typeof earlyBirdOfferSchema>;
/**
 * Discount applied to the first subscription bought by an account that signed
 * up from a partner ad.
 */
declare const partnerOfferSchema: z.ZodObject<{
  percentOff: z.ZodNumber;
  durationInMonths: z.ZodNumber;
}, z.core.$strip>;
type PartnerOffer = z.infer<typeof partnerOfferSchema>;
/**
 * POST /api/public/upgrade-options — device-authenticated, read-only list of
 * upgrade plans for the editor's upgrade modal.
 */
export declare const upgradeOptionsApi: {
  readonly method: "POST";
  readonly path: "/api/public/upgrade-options";
  readonly bodySchema: z.ZodObject<{
    organizationId: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    billingEnabled: z.ZodBoolean;
    planName: z.ZodString;
    canManageBilling: z.ZodBoolean;
    hasSubscription: z.ZodBoolean;
    cancellation: z.ZodOptional<z.ZodEnum<typeof SubscriptionCancellation>>;
    renewsAt: z.ZodOptional<z.ZodISODateTime>;
    cancelsAt: z.ZodOptional<z.ZodISODateTime>;
    paymentIssue: z.ZodOptional<z.ZodBoolean>;
    upgradeOptions: z.ZodArray<z.ZodObject<{
      id: z.ZodString;
      name: z.ZodString;
      description: z.ZodNullable<z.ZodString>;
      monthly: z.ZodNullable<z.ZodObject<{
        priceId: z.ZodString;
        unitAmount: z.ZodNullable<z.ZodNumber>;
        currency: z.ZodString;
        interval: z.ZodEnum<{
          month: "month";
          year: "year";
        }>;
      }, z.core.$strip>>;
      annual: z.ZodNullable<z.ZodObject<{
        priceId: z.ZodString;
        unitAmount: z.ZodNullable<z.ZodNumber>;
        currency: z.ZodString;
        interval: z.ZodEnum<{
          month: "month";
          year: "year";
        }>;
      }, z.core.$strip>>;
    }, z.core.$strip>>;
    upgradeUrl: z.ZodURL;
    earlyBird: z.ZodNullable<z.ZodObject<{
      percentOff: z.ZodNumber;
      durationInMonths: z.ZodNumber;
      endsAt: z.ZodOptional<z.ZodISODateTime>;
    }, z.core.$strip>>;
    partnerOffer: z.ZodOptional<z.ZodObject<{
      percentOff: z.ZodNumber;
      durationInMonths: z.ZodNumber;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
type UpgradeOptionsResponse = z.infer<typeof upgradeOptionsApi.responseSchema>;
//#endregion
//#region src/usage-summary.d.ts
export declare const featureUsageSummarySchema: z.ZodObject<{
  key: z.ZodString;
  name: z.ZodString;
  description: z.ZodNullable<z.ZodString>;
  unit: z.ZodString;
  scope: z.ZodEnum<{
    per_organization: "per_organization";
    per_seat: "per_seat";
  }>;
  pooled: z.ZodOptional<z.ZodBoolean>;
  used: z.ZodNumber;
  limit: z.ZodUnion<readonly [z.ZodNumber, z.ZodLiteral<"unlimited">]>;
  remaining: z.ZodUnion<readonly [z.ZodNumber, z.ZodLiteral<"unlimited">]>;
  binary: z.ZodBoolean;
  percentage: z.ZodOptional<z.ZodBoolean>;
}, z.core.$strip>;
type FeatureUsageSummary = z.infer<typeof featureUsageSummarySchema>;
/**
 * GET /api/usage/summary — current-period usage of every active metered
 * feature for an organization. Accepts a web session or device credentials;
 * without `organizationId` it uses the caller's personal organization.
 */
export declare const usageSummaryApi: {
  readonly method: "GET";
  readonly path: "/api/usage/summary";
  readonly queryParams: z.ZodObject<{
    organizationId: z.ZodOptional<z.ZodString>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
  readonly responseSchema: z.ZodObject<{
    billingEnabled: z.ZodBoolean;
    periodStart: z.ZodNullable<z.ZodString>;
    periodEnd: z.ZodNullable<z.ZodString>;
    resetsAt: z.ZodNullable<z.ZodString>;
    features: z.ZodArray<z.ZodObject<{
      key: z.ZodString;
      name: z.ZodString;
      description: z.ZodNullable<z.ZodString>;
      unit: z.ZodString;
      scope: z.ZodEnum<{
        per_organization: "per_organization";
        per_seat: "per_seat";
      }>;
      pooled: z.ZodOptional<z.ZodBoolean>;
      used: z.ZodNumber;
      limit: z.ZodUnion<readonly [z.ZodNumber, z.ZodLiteral<"unlimited">]>;
      remaining: z.ZodUnion<readonly [z.ZodNumber, z.ZodLiteral<"unlimited">]>;
      binary: z.ZodBoolean;
      percentage: z.ZodOptional<z.ZodBoolean>;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
type UsageSummaryResponse = z.infer<typeof usageSummaryApi.responseSchema>;
//#endregion
//#region src/user-notifications.d.ts
export declare const notificationOrganizationSchema: z.ZodObject<{
  organizationId: z.ZodUUID;
  name: z.ZodString;
  slug: z.ZodNullable<z.ZodString>;
  isOwnPersonalOrganization: z.ZodBoolean;
  canManageOrganization: z.ZodBoolean;
  emailEnabled: z.ZodBoolean;
}, z.core.$strip>;
type NotificationOrganization = z.infer<typeof notificationOrganizationSchema>;
export declare const listUserNotificationPreferencesResponseSchema: z.ZodObject<{
  organizations: z.ZodArray<z.ZodObject<{
    organizationId: z.ZodUUID;
    name: z.ZodString;
    slug: z.ZodNullable<z.ZodString>;
    isOwnPersonalOrganization: z.ZodBoolean;
    canManageOrganization: z.ZodBoolean;
    emailEnabled: z.ZodBoolean;
  }, z.core.$strip>>;
}, z.core.$strip>;
type ListUserNotificationPreferencesResponse = z.infer<typeof listUserNotificationPreferencesResponseSchema>;
export declare const patchUserNotificationPreferenceItemSchema: z.ZodObject<{
  organizationId: z.ZodUUID;
  channel: z.ZodLiteral<"email">;
  enabled: z.ZodBoolean;
}, z.core.$strip>;
type PatchUserNotificationPreferenceItem = z.infer<typeof patchUserNotificationPreferenceItemSchema>;
export declare const patchUserNotificationPreferencesBodySchema: z.ZodObject<{
  preferences: z.ZodArray<z.ZodObject<{
    organizationId: z.ZodUUID;
    channel: z.ZodLiteral<"email">;
    enabled: z.ZodBoolean;
  }, z.core.$strip>>;
}, z.core.$strip>;
type PatchUserNotificationPreferencesBody = z.infer<typeof patchUserNotificationPreferencesBodySchema>;
export declare const patchUserNotificationPreferencesResponseSchema: z.ZodObject<{
  preferences: z.ZodArray<z.ZodObject<{
    organizationId: z.ZodUUID;
    emailEnabled: z.ZodBoolean;
  }, z.core.$strip>>;
}, z.core.$strip>;
type PatchUserNotificationPreferencesResponse = z.infer<typeof patchUserNotificationPreferencesResponseSchema>;
/** GET /api/user/notifications — org-scoped share comment email preferences. */
export declare const listUserNotificationPreferencesApi: {
  readonly method: "GET";
  readonly path: "/api/user/notifications";
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
  readonly responseSchema: z.ZodObject<{
    organizations: z.ZodArray<z.ZodObject<{
      organizationId: z.ZodUUID;
      name: z.ZodString;
      slug: z.ZodNullable<z.ZodString>;
      isOwnPersonalOrganization: z.ZodBoolean;
      canManageOrganization: z.ZodBoolean;
      emailEnabled: z.ZodBoolean;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
/** PATCH /api/user/notifications — update share comment email prefs for multiple orgs. */
export declare const patchUserNotificationPreferencesApi: {
  readonly method: "PATCH";
  readonly path: "/api/user/notifications";
  readonly bodySchema: z.ZodObject<{
    preferences: z.ZodArray<z.ZodObject<{
      organizationId: z.ZodUUID;
      channel: z.ZodLiteral<"email">;
      enabled: z.ZodBoolean;
    }, z.core.$strip>>;
  }, z.core.$strip>;
  readonly responseSchema: z.ZodObject<{
    preferences: z.ZodArray<z.ZodObject<{
      organizationId: z.ZodUUID;
      emailEnabled: z.ZodBoolean;
    }, z.core.$strip>>;
  }, z.core.$strip>;
};
//#endregion
//#region src/workspace.d.ts
/**
 * API route definition for creating a directory in a workspace.
 *
 * POST /api/workspace/${workspaceId}/items/create
 * Content-Type: application/json
 * Body: { type: "directory", name: string, parentId: string | null }
 */
export declare const createDirectoryApi: {
  readonly method: "POST";
  readonly path: "/api/workspace/:workspaceId/items/create";
  readonly bodySchema: z.ZodObject<{
    type: z.ZodLiteral<"directory">;
    name: z.ZodString;
    parentId: z.ZodNullable<z.ZodString>;
  }, z.core.$strip>;
  readonly pathParams: z.ZodObject<{
    workspaceId: z.ZodString;
  }, z.core.$strip>;
};
/**
 * API route definition for uploading a file to a workspace by signed URL.
 *
 * POST /api/workspace/${workspaceId}/items/upload
 * Content-Type: application/json
 * Body: { filename: string, contentType: string }
 */
export declare const uploadFileBySignedUrlApi: {
  readonly method: "POST";
  readonly path: "/api/workspace/:workspaceId/items/upload";
  readonly bodySchema: z.ZodObject<{
    fileName: z.ZodString;
    fileSize: z.ZodNumber;
    fileType: z.ZodString;
    displayName: z.ZodOptional<z.ZodString>;
    parentId: z.ZodNullable<z.ZodString>;
  }, z.core.$strip>;
  readonly pathParams: z.ZodObject<{
    workspaceId: z.ZodString;
  }, z.core.$strip>;
};
declare const workspaceItemSchema: z.ZodObject<{
  id: z.ZodString;
  workspace_id: z.ZodString;
  parent_id: z.ZodNullable<z.ZodString>;
  type: z.ZodEnum<{
    directory: "directory";
    file: "file";
    share_object: "share_object";
  }>;
  name: z.ZodString;
  mime_type: z.ZodNullable<z.ZodString>;
  size: z.ZodNullable<z.ZodCoercedNumber<unknown>>;
  file_name: z.ZodNullable<z.ZodString>;
  is_uploading: z.ZodOptional<z.ZodNullable<z.ZodBoolean>>;
  is_disabled: z.ZodOptional<z.ZodNullable<z.ZodBoolean>>;
}, z.core.$strip>;
type WorkspaceItem = z.infer<typeof workspaceItemSchema>;
/**
 * GET /api/workspace/:workspaceId/items
 * List items in a directory (omit includeShares for a bare item array).
 */
export declare const listWorkspaceItemsApi: {
  readonly method: "GET";
  readonly path: "/api/workspace/:workspaceId/items";
  readonly pathParams: z.ZodObject<{
    workspaceId: z.ZodString;
  }, z.core.$strip>;
  readonly queryParams: z.ZodObject<{
    parentId: z.ZodOptional<z.ZodNullable<z.ZodString>>;
    recursive: z.ZodOptional<z.ZodBoolean>;
    includeShares: z.ZodOptional<z.ZodBoolean>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
  readonly responseSchema: z.ZodArray<z.ZodObject<{
    id: z.ZodString;
    workspace_id: z.ZodString;
    parent_id: z.ZodNullable<z.ZodString>;
    type: z.ZodEnum<{
      directory: "directory";
      file: "file";
      share_object: "share_object";
    }>;
    name: z.ZodString;
    mime_type: z.ZodNullable<z.ZodString>;
    size: z.ZodNullable<z.ZodCoercedNumber<unknown>>;
    file_name: z.ZodNullable<z.ZodString>;
    is_uploading: z.ZodOptional<z.ZodNullable<z.ZodBoolean>>;
    is_disabled: z.ZodOptional<z.ZodNullable<z.ZodBoolean>>;
  }, z.core.$strip>>;
};
/**
 * GET /api/workspace/:workspaceId/items/:itemId/download
 * Downloads a workspace file.
 * GCS returns `{ url }` for API clients (`Accept: application/json` /
 * `Authorization`) or redirects browsers to a signed URL.
 */
export declare const downloadWorkspaceItemApi: {
  readonly method: "GET";
  readonly path: "/api/workspace/:workspaceId/items/:itemId/download";
  readonly pathParams: z.ZodObject<{
    workspaceId: z.ZodString;
    itemId: z.ZodString;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
  readonly responseSchema: z.ZodObject<{
    url: z.ZodURL;
  }, z.core.$strip>;
};
/**
 * GET /api/workspace/:workspaceId/items/:itemId/thumbnail
 * Returns a derived image thumbnail as `{ url }` for a signed GCS URL.
 * Returns 404 when the thumbnail object does not exist yet.
 */
export declare const downloadWorkspaceItemThumbnailApi: {
  readonly method: "GET";
  readonly path: "/api/workspace/:workspaceId/items/:itemId/thumbnail";
  readonly pathParams: z.ZodObject<{
    workspaceId: z.ZodString;
    itemId: z.ZodString;
  }, z.core.$strip>;
  readonly queryParams: z.ZodObject<{
    size: z.ZodOptional<z.ZodCoercedNumber<unknown>>;
  }, z.core.$strip>;
  readonly bodySchema: z.ZodOptional<z.ZodUndefined>;
  readonly responseSchema: z.ZodObject<{
    url: z.ZodURL;
  }, z.core.$strip>;
};
//#endregion
export { type AnnotationComment, type AnnotationReaction, type AnnotationReactionEmoji, type AnnotationTarget, type AnnotationThread, type AnnotationThreadsResponse, type ApiMethod, type ApiPath, type ApiRequestBody, type ApiRequestConfig, CLOUD_DOCUMENT_MAX_BLOB_SIZE, type CloudDocCommitBody, type CloudDocCommitResponse, type CloudDocImportBody, type CloudDocImportResponse, type CloudDocListItem, type CloudDocPreviewBody, type CloudDocPreviewResponse, type CloudDocSyncBody, type CloudDocSyncResponse, type CloudDocUploadsBody, type CloudDocUploadsResponse, type CloudDocumentListItemBody, type CommentReference, type CommentReferenceImageMimeType, type CommentReferenceStatus, type CommentReferenceUploadTarget, type ConvertShareBody, type ConvertShareResponse, type CreateCloudDocBody, type CreateCloudDocResponse, type DeviceAuthDeviceCodeStartResponse, type DeviceAuthStartResponse, type DeviceAuthTokenResponse, type EarlyBirdOffer, type FeatureUsageSummary, type GetCloudDocResponse, type IdentityOAuthProvider, type IdentityProvider, type ListCloudDocsResponse, type ListSharedWithMeCloudDocsResponse, type ListUserNotificationPreferencesResponse, type ListWorkspaceCloudDocsResponse, type McpConnectTokenResponse, type NotificationOrganization, type OrganizationDomainVerificationProvider, type OrganizationWithSlug, type PartnerOffer, type PatchUserNotificationPreferenceItem, type PatchUserNotificationPreferencesBody, type PatchUserNotificationPreferencesResponse, type PlanPrice, type RegisterCommentReferenceResponse, type RenameCloudDocBody, type RenameCloudDocResponse, type ResolveShareResponse, SHARE_MAX_FILES, type ShareAccessRule, type ShareAccessState, type ShareCapability, type ShareCapabilityPolicyMode, type ShareCommentAttachments, type ShareCommentsList, type ShareExporterManifest, type ShareLinkKind, type ShareObjectSignedUrl, type SharePublishMode, type ShareRuntimeManifest, type ShareStatus, type TutorialFeeds, type UpdateShareAccessBody, type UpgradeOption, type UpgradeOptionsResponse, type UsageSummaryResponse, type WebsiteImportError, type WorkspaceItem };
//# sourceMappingURL=index.d.mts.map