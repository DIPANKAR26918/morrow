class CreativeCategory {
  const CreativeCategory(this.slug, this.name, this.description);

  final String slug;
  final String name;
  final String description;
}

const creativeCategories = <CreativeCategory>[
  CreativeCategory('poetry', 'Poetry', 'Line, rhythm and feeling.'),
  CreativeCategory('fiction', 'Fiction', 'Stories imagined into being.'),
  CreativeCategory('essays', 'Essays', 'Ideas, arguments and observations.'),
  CreativeCategory('photography', 'Photography', 'Moments seen from another angle.'),
  CreativeCategory('visual-art', 'Visual art', 'Drawing, painting and mixed media.'),
  CreativeCategory('illustration', 'Illustration', 'A point of view made visible.'),
  CreativeCategory('design', 'Design', 'Form, function and visual language.'),
  CreativeCategory('music', 'Music', 'Sound, composition and expression.'),
];
