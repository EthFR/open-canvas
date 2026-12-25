import { z } from "zod";

export enum LearnCategory {
  All,
  GettingStarted,
  EditorBasics,
  DesignSystems,
  DesignAndCode,
}

export const tutorialFeedsSchema = z
  .array(
    z.object({
      category: z.enum(LearnCategory),
      videos: z.array(
        z.object({
          id: z.string().regex(/^[\w-]{11}$/),
          title: z.string().min(1),
        }),
      ),
    }),
  )
  .max(4);

export type TutorialFeeds = z.infer<typeof tutorialFeedsSchema>;
