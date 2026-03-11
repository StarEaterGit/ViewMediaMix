import 'package:flutter_bloc/flutter_bloc.dart';

class LibrarySyncCubit extends Cubit<int> {
  LibrarySyncCubit() : super(0);

  void bump() => emit(state + 1);
}