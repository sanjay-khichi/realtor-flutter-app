import 'package:flutter/material.dart';

extension HeightSizedBox on int {
  SizedBox get hs => SizedBox(
        height: this.toDouble(),
      );

  SizedBox get ws => SizedBox(
    width: this.toDouble(),
  );


}
