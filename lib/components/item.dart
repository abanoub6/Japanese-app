import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import '../models/numbers.dart';

class Item extends StatefulWidget {
  const Item({Key? key, required this.number, required this.color})
      : super(key: key);
  final ItemModel number;
  final Color color;

  @override
  _ItemState createState() => _ItemState();
}

class _ItemState extends State<Item> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            if (widget.number.image != null)
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
                child: Image.asset(
                  widget.number.image!,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.number.jpName,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Text(
                      widget.number.enName,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              onPressed: () async {
                setState(() {
                  isPlaying = true;
                  _controller.repeat(reverse: true);
                });
                final player = AudioPlayer();
                await player.play(AssetSource(widget.number.sound));
                await Future.delayed(const Duration(seconds: 2));
                setState(() {
                  isPlaying = false;
                  _controller.stop();
                });
              },
              icon: AnimatedIcon(
                icon: AnimatedIcons.play_pause,
                progress: _controller,
                size: 32,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
