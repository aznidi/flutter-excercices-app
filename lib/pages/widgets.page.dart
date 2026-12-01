import 'package:flutter/material.dart';

class Widgets extends StatefulWidget {
  const Widgets({super.key});

  @override
  State<Widgets> createState() => _WidgetsState();
}

class _WidgetsState extends State<Widgets> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _switchValue = true;
  bool _checkboxValue = false;
  double _sliderValue = 0.5;
  String? _dropdownValue = 'Option 1';
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('This is a SnackBar!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Dialog Title'),
        content: const Text('This is a simple dialog.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.9,
        builder: (context, scrollController) => ListView.builder(
          controller: scrollController,
          itemCount: 20,
          itemBuilder: (context, index) => ListTile(
            leading: const Icon(Icons.circle),
            title: Text('Sheet Item $index'),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widget Showcase'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Basic'),
            Tab(text: 'Input'),
            Tab(text: 'More'),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _showDialog,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                'Drawer Header',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBasicTab(),
          _buildInputTab(),
          _buildMoreTab(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showSnackBar,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBasicTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text('Go Back'),
        ),
        const Text(
          'Text Widget',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'This is a regular Text widget with some sample content.',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 32),
            const SizedBox(width: 8),
            const Icon(Icons.favorite, color: Colors.red, size: 32),
            const SizedBox(width: 8),
            const Icon(Icons.thumb_up, color: Colors.blue, size: 32),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            'https://picsum.photos/400/200',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
            const Placeholder(fallbackHeight: 200),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Card Title',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                const Text(
                  'This is a Card widget containing a title and description.',
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: const Text('Cancel'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () {},
                      child: const Text('Action'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ListTile(
          leading: const CircleAvatar(child: Text('A')),
          title: const Text('ListTile Title'),
          subtitle: const Text('Subtitle text here'),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {},
        ),
        const Divider(),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(
            5,
                (index) => Chip(
              label: Text('Chip $index'),
              avatar: const Icon(Icons.tag, size: 16),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          height: 100,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.blue, Colors.purple],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: const Text(
            'Container with Gradient',
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      ],
    );
  }

  Widget _buildInputTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const TextField(
          decoration: InputDecoration(
            labelText: 'Username',
            hintText: 'Enter your username',
            prefixIcon: Icon(Icons.person),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        const TextField(
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'Password',
            prefixIcon: Icon(Icons.lock),
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: _dropdownValue,
          decoration: const InputDecoration(
            labelText: 'Dropdown',
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: 'Option 1', child: Text('Option 1')),
            DropdownMenuItem(value: 'Option 2', child: Text('Option 2')),
            DropdownMenuItem(value: 'Option 3', child: Text('Option 3')),
          ],
          onChanged: (value) => setState(() => _dropdownValue = value),
        ),
        const SizedBox(height: 16),
        SwitchListTile(
          title: const Text('Switch'),
          subtitle: const Text('Toggle this switch'),
          value: _switchValue,
          onChanged: (value) => setState(() => _switchValue = value),
        ),
        CheckboxListTile(
          title: const Text('Checkbox'),
          subtitle: const Text('Check this box'),
          value: _checkboxValue,
          onChanged: (value) => setState(() => _checkboxValue = value!),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Text('Slider:'),
            Expanded(
              child: Slider(
                value: _sliderValue,
                min: 0,
                max: 1,
                divisions: 10,
                label: _sliderValue.toStringAsFixed(1),
                onChanged: (value) => setState(() => _sliderValue = value),
              ),
            ),
            Text(_sliderValue.toStringAsFixed(1)),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ElevatedButton(
              onPressed: () {},
              child: const Text('Elevated'),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text('Outlined'),
            ),
            TextButton(
              onPressed: () {},
              child: const Text('Text'),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.thumb_up),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const TextField(
          maxLines: 3,
          decoration: InputDecoration(
            labelText: 'Multiline Input',
            alignLabelWithHint: true,
            border: OutlineInputBorder(),
          ),
        ),
      ],
    );
  }

  Widget _buildMoreTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'More Widgets',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: PageView(
            children: [
              Container(
                color: Colors.redAccent,
                alignment: Alignment.center,
                child: const Text(
                  'Page 1',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              Container(
                color: Colors.greenAccent,
                alignment: Alignment.center,
                child: const Text(
                  'Page 2',
                  style: TextStyle(color: Colors.white),
                ),
              ),
              Container(
                color: Colors.blueAccent,
                alignment: Alignment.center,
                child: const Text(
                  'Page 3',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 10,
            itemBuilder: (context, index) => Container(
              width: 120,
              margin: const EdgeInsets.only(right: 8),
              color: Colors.primaries[index % Colors.primaries.length],
              alignment: Alignment.center,
              child: Text('Card $index'),
            ),
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: 9,
          itemBuilder: (context, index) => Container(
            decoration: BoxDecoration(
              color: Colors.primaries[index % Colors.primaries.length],
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text('$index'),
          ),
        ),
        const SizedBox(height: 16),
        ExpansionTile(
          title: const Text('Expansion Tile'),
          children: [
            ListTile(title: const Text('Child 1')),
            ListTile(title: const Text('Child 2')),
          ],
        ),
        const SizedBox(height: 16),
        FutureBuilder<String>(
          future: Future.delayed(
            const Duration(seconds: 1),
                () => 'Data loaded!',
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            return Text(snapshot.data ?? 'No data');
          },
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTap: _showSnackBar,
          child: Container(
            padding: const EdgeInsets.all(16),
            color: Colors.teal,
            child: const Text(
              'Tap me (GestureDetector)',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Dismissible(
          key: const Key('dismissible'),
          background: Container(color: Colors.red),
          child: const ListTile(
            title: Text('Swipe to dismiss'),
            leading: Icon(Icons.delete),
          ),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: _showBottomSheet,
          child: const Text('Show Bottom Sheet'),
        ),
      ],
    );
  }
}