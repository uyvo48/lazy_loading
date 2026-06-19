class DragonBallLinksModel {
  final String first;
  final String previous;
  final String next;
  final String last;

  DragonBallLinksModel({
    required this.first,
    required this.previous,
    required this.next,
    required this.last,
  });
  Map<String, dynamic> toJson() {
    return {
      'first': first,
      'previous': previous,
      'next': next,
      'last': last,
    };
  }

  factory DragonBallLinksModel.fromJson(Map<String, dynamic> json) {
    return DragonBallLinksModel(
      first: json['first'] ?? '',
      previous: json['previous'] ?? '',
      next: json['next'] ?? '',
      last: json['last'] ?? '',
    );
  }
}
