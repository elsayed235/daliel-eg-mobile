part of 'product_details_imports.dart';

@RoutePage(name: 'ProductDetailsRoute')
class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  late ProductDetailsController controller;

  @override
  void initState() {
    controller = ProductDetailsController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: "تفاصيل المنتج",
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => AutoRouter.of(context).pop(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: SvgPicture.asset(Res.shareArrow, width: 22),
          ),
        ],
      ),
      body: ListView(
        children: [
          const ProductDetailsSwiper(),
          Gaps.vGap10,
          const ProductDetailsInfo(),
        ],
      ),
    );
  }
}
