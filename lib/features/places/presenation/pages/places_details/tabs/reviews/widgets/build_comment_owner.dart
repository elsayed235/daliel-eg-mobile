part of 'review_w_imports.dart';

class BuildCommentOwner extends StatelessWidget {
  final CommentModel comment ;
  const BuildCommentOwner({super.key, required this.comment});

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [
        CachedImage(
          url: comment.img??"",
          width: 36,
          height: 36,
          borderRadius: BorderRadius.circular(5),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                comment.userName??"",
                style: AppTextStyle.s14_w500(color: context.colors.black),
              ),
              if(comment.rate != null)Gaps.vGap4,
              if(comment.rate != null)Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(
                    Icons.star_border_outlined,
                    size: 15,
                    color: context.colors.gold,
                  ),
                  const SizedBox(width: 2,),
                  Text(
                    "${comment.rate??0}",
                    style: AppTextStyle.s12_w500(color: context.colors.primary),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 5),
          child: Icon(
            Icons.access_time,
            color: context.colors.primary,
            size: 10,
          ),
        ),
         Text(
           DateFormat('HH:mm MM/dd/yyyy').format(DateTime.parse(comment.date)),
          style: const AppTextStyle.s11_w400(color: Colors.black),
        ),
      ],
    );
  }
}
