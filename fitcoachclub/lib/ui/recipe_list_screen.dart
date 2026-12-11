import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../apiModel/RecipeResponseModel/recipe_response_model.dart';
import '../network/api_helper.dart';
import 'recipe_details_page.dart';

// 1. Custom data model for a recipe
class Recipe {
  final String imageUrl;
  final String title;
  final String description;
  final String time;
  final int id;

  Recipe({
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.time,
    required this.id,
  });
}

class Recipelistscreen extends StatefulWidget {
  const Recipelistscreen({super.key});

  @override
  State<Recipelistscreen> createState() => _RecipelistscreenState();
}

class _RecipelistscreenState extends State<Recipelistscreen> {
  // 2. Dummy data based on the screenshot
  final List<Recipe> _recipes = [];

  final ScrollController _scrollController = ScrollController();
  bool _isLoadingMore = false;
  int _page = 1;

  void _scrollListener() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100 &&
        !_isLoadingMore) {
      setState(() {
        _isLoadingMore = true;
        _page++;
        getAllRecipe(_page);
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _scrollController.addListener(_scrollListener);
    getAllRecipe(_page);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: Platform.isAndroid,
      child: Scaffold(
        backgroundColor: Color(0xFFF2FFFD),
        appBar: AppBar(
          scrolledUnderElevation: 0,
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          title: Text(
            'Recipes',
            style: GoogleFonts.poppins(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 24,
            ),
          ),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: _recipes.length,
          itemBuilder: (context, index) {
            final recipe = _recipes[index];
            return GestureDetector(child: _buildRecipeCard(recipe),onTap: (){
              Get.to(()=>Recipedetailspage(recipeId: recipe.id));
            },);
          },
        ),
      ),
    );
  }

  Widget _buildRecipeCard(Recipe recipe) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20.0),
      elevation: 4,
      shadowColor: Colors.grey.withValues(alpha: 0.2),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(
            recipe.imageUrl,
            height: 150, // Larger image for the first item
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        recipe.title,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Future<void> getAllRecipe(int page) async {
    Map<String, dynamic> body = {"page": page};
    var response = await ApiHelper.postRequest(
      url: "https://fitcoachclub.com/api/recipes",
      body: body,
      fromJson: (json) => RecipeResponseModel.fromJson(json),
    );

    if (response.statusCode == 200) {
      if (response.data?.status == true) {
        if (response.data?.data?.data?.isNotEmpty == true) {
          setState(() {
            response.data?.data?.data?.forEach((item) {
              _recipes.add(
                Recipe(
                  imageUrl: 'https://fitcoachclub.com/storage/app/uploads/images/custom-dishes/${item.image}',
                  title: item.name ?? "",
                  description: 'Crispy skin, lemon butter sauce, roasted asparagus, and cherry tomatoes.',
                  time: '25 min',
                  id: item.id ?? 0,
                ),
              );
            });
            _isLoadingMore = false;
          });
        } else {
          setState(() {
            _isLoadingMore = true;
          });
        }
      }
    }
  }
}
