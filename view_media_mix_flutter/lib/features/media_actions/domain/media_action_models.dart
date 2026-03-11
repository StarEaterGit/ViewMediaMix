import 'package:equatable/equatable.dart';

class SelectableUserListVm extends Equatable {
  const SelectableUserListVm({
    required this.id,
    required this.title,
    required this.count,
  });

  final String id;
  final String title;
  final int count;

  @override
  List<Object?> get props => [id, title, count];
}