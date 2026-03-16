import 'package:flutter/material.dart';

class CustomNetworkImage extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  const CustomNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInImage.assetNetwork(
      placeholder: 'assets/images/jar-loading.gif', // debe existir en assets
      image: url,
      width: width,
      height: height,
      fit: BoxFit.cover,
      fadeInDuration: const Duration(milliseconds: 600), // más razonable
      imageErrorBuilder: (context, error, stackTrace) {
        // fallback si falla la descarga
        return Image.asset(
          'assets/images/image.png', // imagen por defecto (debe existir)
          width: width ?? double.infinity,
          height: height ?? double.infinity,
          fit: BoxFit.cover,
        );
      },
    );
  }
}

class InfinityScreen extends StatefulWidget {
  const InfinityScreen({super.key});

  @override
  State<InfinityScreen> createState() => _InfinityScreenState();
}

class _InfinityScreenState extends State<InfinityScreen> {
  List<int> imagesId = [1, 2, 3, 4, 5];
  final ScrollController _scroll = ScrollController();
  Future<void> onRefresh() async {
    // ejemplo simple: esperar 1s y reemplazar por nuevas ids
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() {
      imagesId = [1, 2, 3, 4, 5];
    });
  }

  bool isLoading = false;
  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
        _loadMore();
      }
    });
  }

  Future<void> _loadMore() async {
    if (isLoading) return;
    setState(() => isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    final next = List.generate(5, (i) => imagesId.length + i);
    setState(() {
      imagesId.addAll(next);
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: MediaQuery.removePadding(
        context: context,
        removeTop: true,
        removeBottom: true,
        child: RefreshIndicator(
          onRefresh: onRefresh,
          edgeOffset: 10,
          strokeWidth: 2,
          child: ListView.builder(
            controller: _scroll,
            itemCount: imagesId.length + (isLoading ? 1 : 0),
            itemBuilder: (context, index) {
              if (index == imagesId.length) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                );
              }
              return SizedBox(
                width: screen.width,
                height: 300,
                child: CustomNetworkImage(
                  url: 'https://picsum.photos/id/${imagesId[index]}/1080/1920',
                  width: screen.width,
                  height: screen.height,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
