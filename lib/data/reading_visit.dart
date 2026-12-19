/// 阅读历史只保留定位信息，授权范围和标题每次展示时重新获取。
library;

/// 升级前的记录没有阅读时间，不能按升级时间伪造「今天」。
class ReadingVisit {
  const ReadingVisit(this.id, this.project, this.time);
  final String id;
  final String? project;
  final DateTime? time;

  /// 按本地自然日比较，跨午夜和夏令时切换均不使用 24 小时差值。
  String group(DateTime now) {
    final day = time?.toLocal();
    if (day == null) return '更早';
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(day.year, day.month, day.day);
    if (date == today) return '今天';
    if (date == DateTime(now.year, now.month, now.day - 1)) return '昨天';
    return '更早';
  }

  /// 更新同一文章的最近访问时间，保留其余条目的既有顺序。
  List<ReadingVisit> prependTo(List<ReadingVisit> old) => [
    this,
    ...old.where((item) => item.id != id).take(29),
  ];

  Map<String, Object?> toJson() => {
    'id': id,
    'project': project,
    'time': time?.millisecondsSinceEpoch,
  };

  /// 毫秒时间戳在读取时转换为当前设备本地时间。
  factory ReadingVisit.fromJson(Map<String, dynamic> data) => ReadingVisit(
    data['id'] as String,
    data['project'] as String?,
    data['time'] == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(data['time'] as int),
  );
}
