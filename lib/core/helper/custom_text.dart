import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

Widget headingText({
  required String text,
  FontWeight fontWeight = FontWeight.w600,
  Color color = Colors.black,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return Builder(
    builder:
        (context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(1.0)),
          child: Text(
            text,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
            style: GoogleFonts.quicksand(
              color: color,
              fontSize: 20.sp,
              fontWeight: fontWeight,
            ),
          ),
        ),
  );
}

Widget normalText({
  required String text,
  FontWeight fontWeight = FontWeight.normal,
  Color color = Colors.black,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 5,
  double fontSize = 14,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return Builder(
    builder:
        (context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(1.0)),
          child: Text(
            text,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
            style: GoogleFonts.quicksand(
              color: color,
              fontSize: fontSize.sp,
              fontWeight: fontWeight,
            ),
          ),
        ),
  );
}

Widget smallText({
  required String text,
  FontWeight fontWeight = FontWeight.w400,
  Color color = Colors.black,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  double fontSize = 12,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return Builder(
    builder:
        (context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(1.0)),
          child: Text(
            text,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
            style: GoogleFonts.quicksand(
              color: color,
              fontSize: fontSize.sp,
              fontWeight: fontWeight,
            ),
          ),
        ),
  );
}

Widget smallerText({
  required String text,
  FontWeight fontWeight = FontWeight.w400,
  Color color = Colors.black,
  TextAlign textAlign = TextAlign.start,
  int maxLines = 1,
  double fontSize = 10,
  TextOverflow overflow = TextOverflow.ellipsis,
}) {
  return Builder(
    builder:
        (context) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(1.0)),
          child: Text(
            text,
            textAlign: textAlign,
            maxLines: maxLines,
            overflow: overflow,
            style: GoogleFonts.roboto(
              color: color,
              fontSize: fontSize.sp,
              fontWeight: fontWeight,
            ),
          ),
        ),
  );
}

/*
sample usage.

headingText(text: "Heading"),
normalText(text: "Body text here"),
smallText(text: "Footnote or label"),

*/
