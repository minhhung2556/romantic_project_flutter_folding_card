import 'package:flutter_folding_card/flutter_folding_card.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

/// Square corners so the buttons fully cover the card content while folding.
final _kRectangleButtonStyle = ElevatedButton.styleFrom(
  shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
);

const _kImageUrls = [
  'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=600&h=750&fit=crop&q=70',
  'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=600&h=742&fit=crop&q=70',
  'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=600&h=706&fit=crop&q=70',
];

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  static const _itemCount = 3;
  final _foldOutList = List<bool>.filled(_itemCount, false);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Example',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Example'),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  for (var i = 0; i < _foldOutList.length; ++i) {
                    _foldOutList[i] = false;
                  }
                });
              },
              icon: const Icon(Icons.cleaning_services_sharp),
            ),
          ],
        ),
        backgroundColor: Colors.white,
        body: ListView.builder(
          itemCount: _itemCount,
          itemBuilder: (context, index) {
            final width = MediaQuery.of(context).size.width;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: FoldingCard(
                foldOut: _foldOutList[index],
                curve: _foldOutList[index]
                    ? Curves.easeInCubic
                    : Curves.easeOutCubic,
                duration: const Duration(milliseconds: 1400),
                coverBackground: ElevatedButton(
                  style: _kRectangleButtonStyle,
                  onPressed: () => setState(() => _foldOutList[index] = true),
                  child: const Text(
                    'This is a sample coverBackground, click on it to fold in.',
                    textAlign: TextAlign.center,
                  ),
                ),
                expandedCard: index == 1
                    ? Stack(
                        children: [
                          Image.network(
                            _kImageUrls[0],
                            fit: BoxFit.fitWidth,
                            width: width,
                            alignment: Alignment.topCenter,
                          ),
                          Center(
                            child: ElevatedButton(
                              onPressed: () {},
                              child: const Text(
                                'This is a other sample for expandedCard.',
                              ),
                            ),
                          ),
                        ],
                      )
                    : Image.network(
                        _kImageUrls[1],
                        fit: BoxFit.cover,
                        width: width,
                        alignment: Alignment.topCenter,
                      ),
                cover: ElevatedButton(
                  style: _kRectangleButtonStyle.copyWith(
                    padding: WidgetStateProperty.all(EdgeInsets.zero),
                  ),
                  onPressed: () => setState(() => _foldOutList[index] = false),
                  child: Image.network(
                    _kImageUrls[2],
                    fit: BoxFit.fitWidth,
                    width: width,
                    alignment: Alignment.topCenter,
                  ),
                ),
                foldingHeight: 100,
                expandedHeight: 300,
              ),
            );
          },
        ),
      ),
    );
  }
}
