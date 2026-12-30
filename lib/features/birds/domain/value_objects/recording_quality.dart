/// xeno-canto's quality rating of a recording, best first.
enum RecordingQuality {
  /// A: the best.
  a,

  /// B.
  b,

  /// C.
  c,

  /// D.
  d,

  /// E: the worst.
  e,

  /// Not rated yet.
  unrated;

  /// The rating for xeno-canto's `q` field (`A` to `E`, or `no score`).
  static RecordingQuality fromCode(String code) =>
      switch (code.trim().toUpperCase()) {
        'A' => a,
        'B' => b,
        'C' => c,
        'D' => d,
        'E' => e,
        _ => unrated,
      };
}
