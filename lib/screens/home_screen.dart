import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../widgets/category_filter.dart';
import '../widgets/featured_banner.dart';
import '../widgets/game_card.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<GameProvider>();
    final games = provider.filteredGames;

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 15, 20, 8),
              sliver: SliverToBoxAdapter(
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(colors: [Color(0xFF9B72FF), Color(0xFF5B4BD8)]),
                      ),
                      child: const Icon(Icons.sports_esports_rounded, color: Colors.white, size: 23),
                    ),
                    const SizedBox(width: 11),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('GAMEHUB', style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w900, letterSpacing: 1.4)),
                          Text('PLAY • DISCOVER • REPEAT', style: TextStyle(color: Color(0xFF858BA4), fontSize: 8, letterSpacing: 1.2)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: const Color(0xFF171B2B), borderRadius: BorderRadius.circular(13)),
                      child: const Icon(Icons.notifications_none_rounded, color: Colors.white70, size: 20),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              sliver: SliverToBoxAdapter(
                child: Text('Ready to play?', style: TextStyle(color: Colors.white.withOpacity(.96), fontSize: 25, fontWeight: FontWeight.w900)),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              sliver: SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF171B2B),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: const Color(0xFF292E42)),
                  ),
                  child: TextField(
                    onChanged: context.read<GameProvider>().setQuery,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: 'Search your favorite games...',
                      hintStyle: TextStyle(color: Color(0xFF777E96), fontSize: 12),
                      prefixIcon: Icon(Icons.search_rounded, color: Color(0xFF9B80F5), size: 21),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ),
            ),
            const SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 18, 20, 0),
              sliver: SliverToBoxAdapter(child: FeaturedBanner()),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 9),
              sliver: SliverToBoxAdapter(
                child: SectionTitle(
                  title: 'Browse categories',
                  actionText: 'Reset',
                  onAction: () {
                    context.read<GameProvider>().selectGenre('All');
                    context.read<GameProvider>().setQuery('');
                  },
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverToBoxAdapter(
                child: CategoryFilter(
                  genres: provider.genres,
                  selected: provider.selectedGenre,
                  onSelected: context.read<GameProvider>().selectGenre,
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 10),
              sliver: SliverToBoxAdapter(
                child: SectionTitle(
                  title: 'Popular games',
                  actionText: '${games.length} games',
                ),
              ),
            ),
            if (games.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text('No games found. Try another keyword.', style: TextStyle(color: Colors.white54)),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 13,
                    crossAxisSpacing: 13,
                    childAspectRatio: .78,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final game = games[index];
                      return GameCard(
                        game: game,
                        isFavorite: provider.isFavorite(game.id),
                        onFavorite: () => context.read<GameProvider>().toggleFavorite(game.id),
                      );
                    },
                    childCount: games.length,
                  ),
                ),
              ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              sliver: SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF171B2B),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF292E42)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.favorite_rounded, color: Color(0xFFFF6B91), size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Your favorites', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 12)),
                            Text('${provider.favoriteGames.length} games saved', style: const TextStyle(color: Color(0xFF8D93AA), fontSize: 10)),
                          ],
                        ),
                      ),
                      const Icon(Icons.auto_awesome_rounded, color: Color(0xFFB69CFF), size: 19),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
