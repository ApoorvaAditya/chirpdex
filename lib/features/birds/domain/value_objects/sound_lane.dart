/// The three lanes a bird's recordings are sorted into. Songs and calls
/// never mix.
enum SoundLane {
  /// Songs: song, subsong, dawn song.
  song,

  /// Calls: call, alarm call, flight call, begging call.
  call,

  /// Everything else: drumming, wing sounds, bill clapping.
  other;

  /// The lane for a xeno-canto `type` field, a comma-separated list such as
  /// `song, female`. A recording tagged with both song and call is a song.
  static SoundLane forTypes(String types) {
    final t = types.toLowerCase();
    if (t.contains('song')) return SoundLane.song;
    if (t.contains('call')) return SoundLane.call;
    return SoundLane.other;
  }
}
