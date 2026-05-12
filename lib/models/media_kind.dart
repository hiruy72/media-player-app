enum MediaKind {
  video(0),
  audio(1);

  const MediaKind(this.code);
  final int code;

  static MediaKind fromCode(int code) {
    for (final v in MediaKind.values) {
      if (v.code == code) return v;
    }
    return MediaKind.video;
  }
}
