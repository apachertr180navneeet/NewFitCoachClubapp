import 'package:material_ui/material_ui.dart';

class StarRatings extends StatelessWidget {
  final int starCount;
  final double rating;
  final Widget filledIcon;
  final Widget emptyIcon;
  final void Function(double) onRatingChanged;
  final double size;

  const StarRatings({
    super.key,
    required this.starCount,
    required this.rating,
    required this.filledIcon,
    required this.emptyIcon,
    required this.onRatingChanged,
    required this.size,
  });

  Widget buildStar(int index) {
    return GestureDetector(
      onTap: () => onRatingChanged(index + 1.0),
      child: SizedBox(
        width: size,
        height: size,
        child: index < rating ? filledIcon : emptyIcon,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(starCount, (index) => buildStar(index)),
    );
  }
}
