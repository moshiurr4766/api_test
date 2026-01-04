import 'package:flutter/material.dart';



//space attach word
String formatTag(String tag) {
  return tag.replaceAllMapped(
    RegExp(r'([a-z])([A-Z])'),
        (match) => '${match.group(1)} ${match.group(2)}',
  );
}

String underScoreRemove(String skill) {
  return skill.replaceAll("_", " ");
}