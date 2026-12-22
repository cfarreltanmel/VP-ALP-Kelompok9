import 'package:flutter/material.dart';

import '../../models/dashboard_data.dart';

class PantiInfoTabs extends StatelessWidget {
  const PantiInfoTabs({
    super.key,
    required this.news,
    required this.messages,
  });

  final List<PantiNews> news;
  final List<PantiMessage> messages;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: 'Berita Panti'),
              Tab(text: 'Pesan Panti'),
            ],
          ),
          SizedBox(
            height: 220,
            child: TabBarView(
              children: [
                _NewsList(news: news),
                _MessageList(messages: messages),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NewsList extends StatelessWidget {
  const _NewsList({required this.news});

  final List<PantiNews> news;

  @override
  Widget build(BuildContext context) {
    if (news.isEmpty) return const Center(child: Text('Belum ada berita.'));
    return ListView(
      children: [
        for (final n in news)
          ListTile(title: Text(n.title), subtitle: Text(n.summary)),
      ],
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({required this.messages});

  final List<PantiMessage> messages;

  @override
  Widget build(BuildContext context) {
    if (messages.isEmpty) return const Center(child: Text('Belum ada pesan.'));
    return ListView(
      children: [
        for (final m in messages)
          ListTile(title: Text(m.title), subtitle: Text(m.message)),
      ],
    );
  }
}