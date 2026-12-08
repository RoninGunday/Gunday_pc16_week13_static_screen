// PC16 - Week 13: Flutter Foundations and Widget Basics
// Name: Ronin C. Gunday
// Section: 3.1BSIT

import 'package:flutter/material.dart';

void main() {
  runApp(const LibraryApp());
}

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Library',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Library')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome banner
              Container(
                padding: const EdgeInsets.all(20),
                color: Colors.indigo,
                child: const Text(
                  'Welcome, Reader!',
                  style: TextStyle(color: Colors.white, fontSize: 22),
                ),
              ),
              const SizedBox(height: 16),

              // Summary cards
              const Row(
                children: [
                  Expanded(child: SummaryCard(label: 'Borrowed', count: '2')),
                  SizedBox(width: 16),
                  Expanded(child: SummaryCard(label: 'Available', count: '15')),
                ],
              ),
              const SizedBox(height: 24),

              const Text(
                'Featured Books',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const BookTile(title: 'Noli Me Tangere', author: 'Jose Rizal'),
              const BookTile(title: 'El Filibusterismo', author: 'Jose Rizal'),
              const BookTile(
                title: 'Florante at Laura',
                author: 'Francisco Balagtas',
              ),
              const SizedBox(height: 16),

              // Static button (no behavior needed in Week 13)
              Container(
                padding: const EdgeInsets.all(14),
                color: Colors.indigo,
                child: const Text(
                  'Browse All Books',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.label, required this.count});

  final String label;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      color: Colors.indigo.shade50,
      child: Column(
        children: [
          Text(count, style: const TextStyle(fontSize: 28)),
          Text(label),
        ],
      ),
    );
  }
}

class BookTile extends StatelessWidget {
  const BookTile({super.key, required this.title, required this.author});

  final String title;
  final String author;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(border: Border.all(color: Colors.grey)),
      child: Row(
        children: [
          const Icon(Icons.book, color: Colors.indigo),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title),
                Text(author, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
