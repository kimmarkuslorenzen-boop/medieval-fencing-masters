/// What a passage-type training block points at. Stored in the block's
/// `passage_id` (text, no foreign key on the server), so no schema change is
/// needed: a plain id is a catalog passage (page/section with text), the
/// prefixed forms address units without text rows.
enum BlockRefKind {
  /// `text_passages.id` (plain id).
  passage,

  /// `chapters.id`, for chapters that carry no passages (e.g. Fiore).
  chapter,

  /// `source_images.id`: one published facsimile page (e.g. Getty folio).
  page,
}

class BlockRef {
  const BlockRef(this.kind, this.id);

  final BlockRefKind kind;
  final String id;

  static const _chapter = 'chapter:';
  static const _page = 'page:';

  factory BlockRef.parse(String raw) {
    if (raw.startsWith(_chapter)) {
      return BlockRef(BlockRefKind.chapter, raw.substring(_chapter.length));
    }
    if (raw.startsWith(_page)) {
      return BlockRef(BlockRefKind.page, raw.substring(_page.length));
    }
    return BlockRef(BlockRefKind.passage, raw);
  }

  static String chapter(String id) => '$_chapter$id';
  static String page(String id) => '$_page$id';

  /// The value stored in `passage_id`.
  String get raw => switch (kind) {
    BlockRefKind.passage => id,
    BlockRefKind.chapter => '$_chapter$id',
    BlockRefKind.page => '$_page$id',
  };
}
