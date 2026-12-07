import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geo_fossil/features/profile/screens/profile.dart';
import 'package:latlong2/latlong.dart';

const green = Color(0xFF2E3D2F);
const background = Color(0xFFF7F6F2);
//the Geological eras
//all after the cambrian age
const Map<String, List<String>> eras = {
  'Paleozoic': [
    'Cambrian',
    'Ordovician',
    'Silurian',
    'Devonian',
    'Carboniferous',
    'Permian',
  ],
  'Mesozoic': ['Triassic', 'Jurassic', 'Cretaceous'],
  'Cenozoic': ['Paleogene', 'Neogene', 'Quaternary'],
};

class Exploratinon extends StatelessWidget {
  const Exploratinon({super.key});

  @override
  Widget build(BuildContext context) {
    // const green = Color(0xFF2E3D2F);
    // const background = Color(0xFFF7F6F2);
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            FossilMap(),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: SearchBar(
                leading: Icon(Icons.location_on_outlined, color: green),
                hintText: "Enter a location to discover",
                backgroundColor: WidgetStatePropertyAll(background),
                constraints: BoxConstraints(minHeight: 40),
              ),
            ),
            Positioned(
              top: 480,
              left: 12,
              right: 12,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: green,
                  elevation: 8,
                ),
                onPressed: () => (showFilterDrawer(context)),
                child: Row(
                  spacing: 5,
                  children: [
                    Icon(
                      Icons.format_list_bulleted_rounded,
                      color: background,
                      size: 25,
                    ),
                    Text(
                      "Filters",
                      style: TextStyle(color: background, fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: background,
        selectedIconTheme: IconThemeData(color: green),
        fixedColor: green,
        onTap: (index) {
          if (index == 0) {
            //already on exploration page
          } else if (index == 1) {
            // Navigate to your Saved page here.
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Profile()),
            );
          }
        },
        selectedLabelStyle: TextStyle(fontWeight: FontWeight(500)),
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border_outlined),
            label: "Saved",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_4_outlined),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

// Map widget
class FossilMap extends StatelessWidget {
  const FossilMap({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(31.95, 35.91), // Center the map over jordan,amman
        initialZoom: 5,
      ),
      children: [
        TileLayer(
          // Bring your own tiles
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png', // For demonstration only
          userAgentPackageName: 'com.example.geo_fossil',
        ),
      ],
    );
  }
}

void showFilterDrawer(BuildContext context) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => const PeriodSelection(),
  );
}

class PeriodSelection extends StatefulWidget {
  const PeriodSelection({super.key});

  @override
  State<PeriodSelection> createState() => _PeriodSelectionState();
}

class _PeriodSelectionState extends State<PeriodSelection> {
  final selectedPeriods = <String>{'Jurassic'};
  final selectedFossils = <String>{'Ammonites'};
  String selectedDistance = '5 km';

  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Widget buildFilterChip(String label, Set<String> selectedItems) {
    final isSelected = selectedItems.contains(label);

    return FilterChip(
      label: Text(label),
      selected: isSelected,
      backgroundColor: background,
      selectedColor: const Color(0xFFE9EEE4),
      checkmarkColor: green,
      labelStyle: TextStyle(
        color: green,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      side: BorderSide(color: isSelected ? green : const Color(0xFFDBDCD2)),
      onSelected: (selected) {
        setState(() {
          if (selected) {
            selectedItems.add(label);
          } else {
            selectedItems.remove(label);
          }
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          0,
          20,
          12 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Find ancient life',
                  style: TextStyle(
                    fontFamily: 'serif',
                    fontSize: 26,
                    color: green,
                  ),
                ),
                IconButton(
                  tooltip: 'Close',
                  icon: const Icon(Icons.close, color: green),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 10,
                  children: [
                    TextField(
                      controller: searchController,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search, color: green),
                        hintText: 'Name, species or formation',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Geological age'),
                        Text(
                          'Select one or more',
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final periods in eras.values)
                          for (final period in periods)
                            buildFilterChip(period, selectedPeriods),
                      ],
                    ),
                    const Divider(),
                    const Text('Fossil type'),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [
                        for (final fossil in const [
                          'Ammonites',
                          'Reptiles',
                          'Belemnites',
                          'Crinoids',
                        ])
                          buildFilterChip(fossil, selectedFossils),
                      ],
                    ),
                    const Text('Distance from selected location'),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (final distance in const [
                          '1 km',
                          '5 km',
                          '25 km',
                          'Any',
                        ])
                          ChoiceChip(
                            label: Text(distance),
                            selected: selectedDistance == distance,
                            selectedColor: const Color(0xFFE9EEE4),
                            checkmarkColor: green,
                            onSelected: (_) {
                              setState(() => selectedDistance = distance);
                            },
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Divider(),
            Row(
              children: [
                TextButton(
                  onPressed: () {
                    searchController.clear();
                    setState(() {
                      selectedPeriods.clear();
                      selectedFossils.clear();
                      selectedDistance = 'Any';
                    });
                  },
                  child: const Text(
                    'Reset all',
                    style: TextStyle(color: green),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: green,
                      foregroundColor: background,
                    ),
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Done'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
