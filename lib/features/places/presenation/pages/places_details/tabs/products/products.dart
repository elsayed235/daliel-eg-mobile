part of 'products_imports.dart';

class Products extends StatefulWidget {
  final PlaceModel model;
  final PlaceDetailsController controller;

  const Products({super.key, required this.model, required this.controller});

  @override
  State<Products> createState() => _ProductsState();
}

class _ProductsState extends State<Products> {
  ProductsController controller = ProductsController();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: context.colors.greyWhite, thickness: 1),
          const SizedBox(height: 10),
          Text(
            'جميع المنتجات (54 منتج ) 🔥',
            style: AppTextStyle.s15_w500(color: context.colors.black),
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 10),
          ...List.generate(
            10,
            (index) => const ProductItemWidget(),
          ),
        ],
      ),
    );
  }
}
