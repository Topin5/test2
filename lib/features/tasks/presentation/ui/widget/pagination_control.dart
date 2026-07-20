import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/base/base_state.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_bloc.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_data.dart';
import 'package:test2/features/tasks/presentation/bloc/tasks_event.dart';

class PaginationControl extends StatelessWidget {
  const PaginationControl({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<TasksBloc, BaseState<TasksData>, (int, int, bool, bool)?>(
      selector: (state) {
        TasksData? data;
        if(state is LoadedState<TasksData>) data = state.data;
        if(state is LoadingState<TasksData>) data = state.previosData;
        if(state is ErrorState<TasksData>) data = state.previosData;
        if(data == null) return null;
        return (
          data.currentPage,
          data.totalPages,
          data.hasPrevPage,
          data.hasNextPage
          );
      },
      builder: (context, selected){
        if(selected == null) return SizedBox.shrink();
        final (currentPage, totalPages, hasPrev, hasNext) = selected;

        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: hasPrev
                    ? ()=> context
                        .read<TasksBloc>()
                        .add(ChangePageEvent(currentPage - 1))
                    : null,
                 icon: Icon(Icons.chevron_left)),
                 Text('страница ${currentPage +1} из $totalPages'),
                 IconButton(
                  icon: Icon(Icons.chevron_right),
                  onPressed: hasNext
                    ? ()=> context
                        .read<TasksBloc>()
                        .add(ChangePageEvent(currentPage +1))
                    : null,
                  )
            ],
          ),);
      }
    );
  }
}