import 'dart:io';

import 'package:fitcoachclub/widgets/Glide.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/RecipeDetailsResponseModel/RecipeDetailsResponseModel.dart';
import '../network/ApiHelper.dart';

class Recipedetailspage extends StatefulWidget {
  // In a real app, you would pass the recipe object to this screen
  // final Recipe recipe;
  // const Recipedetailspage({super.key, required this.recipe});

  int recipeId;

  Recipedetailspage({super.key, required this.recipeId});

  @override
  State<Recipedetailspage> createState() => _RecipedetailspageState();
}

class _RecipedetailspageState extends State<Recipedetailspage> {
  // Dummy data based on the screenshot
  String imageUrl = "";
  String title = 'Spicy Thai Basil Chicken';
  final String prepTime = '15m';
  final String cookTime = '20m';
  final String serves = '4';
  String description = "";

  List<String> ingredients = [
    '1 lb ground chicken',
    '1 cup fresh Thai basil leaves',
    '3 cloves garlic, minced',
    '2 red chili peppers, sliced',
    '2 tbsp soy sauce',
    '1 tbsp fish sauce',
    '1 tbsp oyster sauce',
    '1 tsp sugar',
    '2 tbsp vegetable oil',
  ];

  final List<String> instructions = [
    'Heat the oil in a wok or large skillet over medium-high heat.',
    'Add garlic and chili peppers; stir-fry for 30 seconds until fragrant.',
    'Add ground chicken and cook until browned, breaking it up with a spatula.',
    'Stir in the soy sauce, fish sauce, oyster sauce, and sugar.',
    'Add basil leaves and stir until wilted. Serve immediately over steamed rice.',
  ];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getAllRecipeDetails(widget.recipeId);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: const Color(0xFFF2FFFD),
        body: CustomScrollView(
          slivers: <Widget>[
            SliverAppBar(
              expandedHeight: 300,
              scrolledUnderElevation: 0,
              pinned: true,
              elevation: 0,
              backgroundColor: const Color(0xFFF2FFFD),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              flexibleSpace: LayoutBuilder(
                builder: (context, constraints) {
                  final double expandedHeight = 300;
                  final bool isCollapsed =
                      constraints.biggest.height <
                      expandedHeight - kToolbarHeight;

                  debugPrint("Collapsed ===== $isCollapsed");

                  return FlexibleSpaceBar(
                    centerTitle: true,
                    title: AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: isCollapsed ? 1.0 : 0.0,
                      child: Text(
                        title,
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    background: Glide(imageUrl: imageUrl,fit: BoxFit.cover,placeholder: 'assets/images/product_placeholder.png',),
                  );
                },
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 200),
                      opacity: 1.0,
                      child: Text(
                        title,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Html(data: description ?? ""),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIngredientRow(String ingredient) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ã¢â‚¬Â¢ ',
            style: TextStyle(
              fontSize: 16,
              height: 1.5,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Text(
              ingredient,
              style: GoogleFonts.poppins(fontSize: 16, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionStep(int step, String instruction) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$step. ',
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              height: 1.5,
            ),
          ),
          Expanded(
            child: Text(
              instruction,
              style: GoogleFonts.poppins(fontSize: 16, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> getAllRecipeDetails(int recipe_id) async {
    Map<String, dynamic> body = {"recipe_id": recipe_id};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/recipes/details",
      body: body,
      fromJson: (json) => RecipeDetailsResponseModel.fromJson(json),
    );

    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        setState(() {
          imageUrl = "https://fitcoachclub.com/storage/app/uploads/images/custom-dishes/${response.data?.data?.image}" ?? "";
          title = response.data?.data?.name ?? "";
          description = response.data?.data?.description ?? "";
        });
      }
    }
  }
}
