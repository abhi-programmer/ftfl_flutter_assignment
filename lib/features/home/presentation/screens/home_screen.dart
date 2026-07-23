import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ftfl_practical_demo/core/constants/app_assets.dart';
import 'package:ftfl_practical_demo/features/home/presentation/bloc/home_bloc.dart';
import 'package:ftfl_practical_demo/features/home/presentation/bloc/home_event.dart';
import 'package:ftfl_practical_demo/features/home/presentation/bloc/home_state.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/basics_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/career_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/dating_goal_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/interest_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/lifestyle_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/photo_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/pleasure_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/prompt_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/cards/video_card.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/about_section.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/home_bottom_navigation.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/home_appbar.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/match_chip.dart';
import 'package:ftfl_practical_demo/features/home/presentation/widgets/swipe_card_stack.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeBloc>().add(const GetUsersEvent());
    });
  }

  Future<void> _onRefresh() async {
    context.read<HomeBloc>().add(const GetUsersEvent());

    await context.read<HomeBloc>().stream.firstWhere(
      (state) => state is HomeLoaded || state is HomeError,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF7F7F4),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SizedBox(height: 10),

              /// App Bar
              HomeAppBar(),

              SizedBox(height: 18),

              /// Swipe Cards
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        // SizedBox(height: 620, child: SwipeCardStack()),
                        SizedBox(
                          height: 620,
                          child: BlocBuilder<HomeBloc, HomeState>(
                            builder: (context, state) {
                              if (state is HomeLoading) {
                                return const Center(
                                  child: CircularProgressIndicator(),
                                );
                              }

                              if (state is HomeError) {
                                return Center(child: Text(state.message));
                              }

                              if (state is HomeLoaded) {
                                return SwipeCardStack(users: state.users);
                              }

                              return const SizedBox();
                            },
                          ),
                        ),

                        SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: MatchChip(
                                textColor: Colors.black,
                                boxColor: Colors.white,
                                title: "74% Match",
                                dotColor: Colors.blue,
                              ),
                            ),

                            const SizedBox(width: 6),

                            Expanded(
                              child: MatchChip(
                                textColor: Colors.black,
                                boxColor: Colors.white,
                                title: "98% Trust",
                                dotColor: Colors.green,
                              ),
                            ),

                            const SizedBox(width: 6),

                            Expanded(
                              child: MatchChip(
                                textColor: Colors.black,
                                boxColor: Colors.white,
                                title: "~5m Reply",
                                dotColor: Colors.amber,
                              ),
                            ),
                          ],
                        ),

                        AboutSection(),

                        BasicsCard(),
                        VideoCard(
                          thumbnail: AppAssets.profile1,
                          title: 'Video Intro',
                          duration: '5:30',
                        ),
                        PromptCard(
                          title: "The way to win me over is...",
                          answer: "A good book rec and a strong chai opinion.",
                        ),

                        CareerCard(),

                        PhotoCard(image: AppAssets.profile1),

                        PromptCard(
                          title: "My simple pleasures...",
                          answer:
                              "Reside chai after long trek, no signal, good company.",
                        ),

                        InterestCard(),

                        LifestyleCard(),

                        DatingGoalCard(
                          title: "Long-term Relationship",
                          subtitle:
                              "No pressure, no timelines - just looking for the right person to build something real with.",
                          // image: "",
                        ),

                        PhotoCard(image: AppAssets.profile1),

                        PromptCard(
                          title: "We'll get along if...",
                          answer:
                              "You can debate me for hour and still want desert after.",
                        ),

                        // PhotoGalleryCard(),
                      ],
                    ),
                  ),
                ),
              ),

              SizedBox(height: 16),
            ],
          ),
        ),
      ),

      /// Bottom Navigation
      // bottomNavigationBar: HomeBottomNavigation(),
    );
  }
}
