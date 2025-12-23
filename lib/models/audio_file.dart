class AudioFile {
  final int id;
  final String title;
  final String url;

  AudioFile({required this.id, required this.title, required this.url});

  factory AudioFile.fromMap(Map<String, dynamic> map) {
    return AudioFile(
      id: map['id'],
      title: map['title'],
      url: map['url'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'url': url,
    };
  }
}
