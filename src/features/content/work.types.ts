export type WorkFormat = 'poetry' | 'story' | 'essay' | 'visual';

export type WorkStatus = 'draft' | 'published' | 'under_review' | 'removed';

type WorkBase = {
  id: string;
  creatorId: string;
  title: string;
  categorySlug: string;
  tags: string[];
  status: WorkStatus;
  createdAt: string;
  publishedAt: string | null;
};

export type PoetryWork = WorkBase & {
  format: 'poetry';
  body: string;
};

export type StoryWork = WorkBase & {
  format: 'story';
  synopsis: string;
  body: string;
  readingMinutes: number;
};

export type EssayWork = WorkBase & {
  format: 'essay';
  body: string;
};

export type VisualWork = WorkBase & {
  format: 'visual';
  caption: string;
  altText: string;
  media: {
    storagePath: string;
    mimeType: 'image/jpeg' | 'image/png' | 'image/webp';
    width: number;
    height: number;
  };
};

export type Work = PoetryWork | StoryWork | EssayWork | VisualWork;
