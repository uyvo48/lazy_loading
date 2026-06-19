import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/dragonball_bloc.dart';

class DragonBallScreen extends StatefulWidget {
  const DragonBallScreen({super.key});

  @override
  State<DragonBallScreen> createState() => _DragonBallScreenState();
}

class _DragonBallScreenState extends State<DragonBallScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<DragonBallBloc>().add(GetDragonBallCharactersEvent(page: 1));

    scrollController.addListener(_loadNextPageIfPossible);
  }

  void _loadNextPageIfPossible() {
    final bloc = context.read<DragonBallBloc>();
    final state = bloc.state;

    if (state.hasMore &&
        state.status != DragonBallStatus.loadingMore &&
        state.status != DragonBallStatus.loading) {
      bloc.add(GetDragonBallCharactersEvent(page: state.currentPage + 1));
    }
  }

  void _loadMoreIfListCannotScroll() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !scrollController.hasClients) return;

      if (scrollController.position.maxScrollExtent == 0) {
        _loadNextPageIfPossible();
      }
    });
  }

  @override
  void dispose() {
    scrollController
      ..removeListener(_loadNextPageIfPossible)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dragon Ball Characters'),
        centerTitle: true,
      ),
      body: BlocConsumer<DragonBallBloc, DragonBallState>(
        listener: (context, state) {
          if (state.status == DragonBallStatus.success && state.hasMore) {
            _loadMoreIfListCannotScroll();
          }
        },
        builder: (context, state) {
          if (state.status == DragonBallStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == DragonBallStatus.failure &&
              state.characters.isEmpty) {
            return Center(child: Text(state.errorMessage));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(10),
                  itemCount: state.characters.length +
                      (state.status == DragonBallStatus.loadingMore ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == state.characters.length) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }
                    final character = state.characters[index];
                    return ListTile(
                      leading: Image.network(character.imageUrl),
                      title: Text(character.name),
                    );
                  },
                ),
              ),
              // if (state.status == DragonBallStatus.loadingMore)
              //   const Padding(
              //     padding: EdgeInsets.all(8.0),
              //     child: CircularProgressIndicator(),
              //   ),
              // SingleChildScrollView(
              //   scrollDirection: Axis.horizontal,
              //   padding: const EdgeInsets.symmetric(vertical: 8),
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.center,
              //     children: [
              //       TextButton(
              //         onPressed: state.currentPage > 1
              //             ? () => context.read<DragonBallBloc>().add(
              //                   GetDragonBallCharactersEvent(
              //                       page: state.currentPage - 1),
              //                 )
              //             : null,
              //         child: const Text('Previous'),
              //       ),
              //       for (int page = 1; page <= 3; page++)
              //         TextButton(
              //           onPressed: page == state.currentPage
              //               ? null
              //               : () => context.read<DragonBallBloc>().add(
              //                     GetDragonBallCharactersEvent(page: page),
              //                   ),
              //           child: Text('$page'),
              //         ),
              //       if (state.currentPage > 3)
              //         TextButton(
              //           onPressed: null,
              //           child: Text('${state.currentPage}'),
              //         ),
              //       TextButton(
              //         onPressed: state.currentPage < state.totalPages
              //             ? () => context.read<DragonBallBloc>().add(
              //                   GetDragonBallCharactersEvent(
              //                       page: state.currentPage + 1),
              //                 )
              //             : null,
              //         child: const Text('Next'),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          );
        },
      ),
    );
  }
}
