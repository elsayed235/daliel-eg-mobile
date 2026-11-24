part of 'add_offer_imports.dart';

@RoutePage<OfferModel>(name: 'AddOfferRoute')
class AddOffer extends StatefulWidget {
  final int id ;
  const AddOffer({super.key, required this.id});

  @override
  State<AddOffer> createState() => _AddOfferState();
}

class _AddOfferState extends State<AddOffer> {
  final AddOfferController controller = AddOfferController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DefaultAppBar(
        title: Translate.of(context).addOffer,
      ),
      body: AddOffersInputs(
        controller: controller,
      ),
      bottomNavigationBar: InkWell(
        onTap: ()=>controller.addOffer(widget.id, context),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: context.colors.primary,
                borderRadius: BorderRadius.circular(100),
              ),
              margin: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              child: Text(
                Translate.of(context).addOffer,
                style: AppTextStyle.s14_w500(color: context.colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
