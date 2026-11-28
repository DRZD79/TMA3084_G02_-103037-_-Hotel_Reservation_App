import 'package:flutter/material.dart';

import 'room_type.dart';

class RoomListPage extends StatefulWidget {
  const RoomListPage({
    super.key,
    required this.preferred,
    required this.guests,
    required this.checkIn,
  });

  final RoomPreference preferred;
  final int guests;
  final String checkIn;

  @override
  State<RoomListPage> createState() => _RoomListPageState();
}

class _RoomListPageState extends State<RoomListPage> {
  late final List<RoomType> _rooms;

  @override
  void initState() {
    super.initState();
    _rooms = buildRooms(widget.preferred);
  }

  // Animation 4: the room photo fades in after it loads.
  Widget _roomPhoto(RoomType room) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Image.asset(
        room.imagePath,
        height: 180,
        width: double.infinity,
        fit: BoxFit.cover,
        frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
          return AnimatedOpacity(
            opacity: frame == null ? 0 : 1,
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeIn,
            child: child,
          );
        },
        errorBuilder: (context, error, stackTrace) => Container(
          height: 180,
          width: double.infinity,
          color: Colors.pink.shade100,
          alignment: Alignment.center,
          child: const Icon(Icons.image_not_supported, size: 48),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Your Room')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Check-in ${widget.checkIn}'),
                  Text('${widget.guests} guests'),
                ],
              ),
            ),
            ExpansionPanelList(
              expansionCallback: (int index, bool isExpanded) {
                setState(() {
                  _rooms[index].isExpanded = isExpanded;
                });
              },
              children: [
                for (final room in _rooms)
                  ExpansionPanel(
                    canTapOnHeader: true,
                    isExpanded: room.isExpanded,
                    backgroundColor: Colors.white,
                    headerBuilder: (context, isExpanded) => ListTile(
                      // Visual change 5: coloured room icons.
                      leading: Icon(room.icon, color: scheme.primary),
                      title: Text(room.name),
                    ),
                    // The photo and short description show when it opens.
                    body: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _roomPhoto(room),
                          const SizedBox(height: 10),
                          Text(
                            room.description,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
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
