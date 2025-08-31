import 'package:flutter/material.dart';
import 'apiservices.dart';
import 'series.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();
  Seriesapi? _series;
  bool _loading = false;

  Future<void> _searchSeries() async {
    setState(() {
      _loading = true;
      _series = null;
    });
    try {
      final series = await Apiservices().requestSeries(_controller.text.trim());
      setState(() {
        _series = series;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))),
      );
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          '🎬  Series Details  🎬',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.redAccent,
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget> [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: const Text(
                'Please enter an series name to get details :',
                style: TextStyle(fontSize: 18, color: Colors.black),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Series Name',
                  hintText: 'Enter series name',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(19.0),
              child: ElevatedButton(
                onPressed: _loading ? null : _searchSeries,
                child: const Text('Search'),
              ),
            ),
            const SizedBox(height: 14),
            if (_loading) const Center(child: CircularProgressIndicator()),
            if (_series != null)
              Expanded(
                child: ListView(
                  children: [
                    Card(
                      elevation: 4,
                      margin: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 20,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              title: const Text('Name :'),
                              subtitle: Text('${_series!.name}'),
                            ),
                            ListTile(
                              title: const Text('ID :'),
                              subtitle: Text('${_series!.id}'),
                            ),
                            ListTile(
                              title: const Text('URL :'),
                              subtitle: Text('${_series!.url} 🔗', style: const TextStyle(color: Colors.blue)),
                            ),
                            ListTile(
                              title: const Text('Type :'),
                              subtitle: Text('${_series!.type}'),
                            ),
                            ListTile(
                              title: const Text('Language :'),
                              subtitle: Text('${_series!.language}'),
                            ),
                            ListTile(
                              title: const Text('Genres :'),
                              subtitle: Text('${_series!.genres?.join(',  ')}'),
                            ),
                            ListTile(
                              title: const Text('Status :'),
                              subtitle: Text('${_series!.status}'),
                            ),
                            ListTile(
                              title: const Text('Premiered :'),
                              subtitle: Text('${_series!.premiered}'),
                            ),
                            ListTile(
                              title: const Text('Ended :'),
                              subtitle: Text('${_series!.ended}'),
                            ),
                            ListTile(
                              title: const Text('Official Site :'),
                              subtitle: Text('${_series!.officialSite} 🔗', style: const TextStyle(color: Colors.blue)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
