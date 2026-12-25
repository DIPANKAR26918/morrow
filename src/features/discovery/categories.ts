export type CreativeCategory = {
  slug: string;
  name: string;
  description: string;
};

export const CREATIVE_CATEGORIES: CreativeCategory[] = [
  { slug: 'poetry', name: 'Poetry', description: 'Line, rhythm and feeling.' },
  { slug: 'fiction', name: 'Fiction', description: 'Stories imagined into being.' },
  { slug: 'essays', name: 'Essays', description: 'Ideas, arguments and observations.' },
  { slug: 'photography', name: 'Photography', description: 'Moments seen from another angle.' },
  { slug: 'visual-art', name: 'Visual art', description: 'Drawing, painting and mixed media.' },
  { slug: 'illustration', name: 'Illustration', description: 'A point of view made visible.' },
  { slug: 'design', name: 'Design', description: 'Form, function and visual language.' },
  { slug: 'music', name: 'Music', description: 'Sound, composition and expression.' },
];
