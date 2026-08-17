import 'package:flutter_bloc/flutter_bloc.dart';

class NavState {
  final int index;

  const NavState({this.index = 0});
}

class NavCubit extends Cubit<NavState> {
  NavCubit() : super(const NavState());

  void changePage(int i) {
    emit(NavState(index: i));
  }
}
