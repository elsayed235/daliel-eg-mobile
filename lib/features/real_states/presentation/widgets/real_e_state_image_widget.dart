
import 'dart:io';
import 'package:flutter_tdd/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tdd/core/bloc/value_state_manager/value_state_manager_import.dart';
import 'package:flutter_tdd/core/theme/colors/colors_extension.dart';

class RealEStateImageWidget extends StatelessWidget {
final ObsValue<List<File>> observable ;
final void Function() addImage ;
  const RealEStateImageWidget({super.key,required this.observable, required this.addImage});

  @override
  Widget build(BuildContext context) {
    return ObsValueConsumer<List<File>>(
      observable: observable,
      builder: (context, state) {
        if (state == []) {
          return Container();
        }
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Wrap(
            alignment: WrapAlignment.center,
            children: [
              ...List.generate(
                state.length,
                (index) => Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  alignment: AlignmentDirectional.topEnd,
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    border: Border.all(color: context.colors.primary),
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: FileImage(
                        state[index],
                      ),
                    ),
                  ),
                  child: InkWell(
                    onTap: () {
                      var value = observable.getValue();
                      value.removeAt(index);
                      observable.setValue(value);
                      observable.refresh();
                    },
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: AppIcon(
                        AppIcons.close,
                        color: Colors.red,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: addImage,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  margin: const EdgeInsets.only(top: 30),
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(15)
                  ),
                  child: AppIcon(
                    size: 20,
                    AppIcons.plus,
                    color: context.colors.white,
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
