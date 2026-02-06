import 'dart:io';

import 'package:amazon_clone/features/admin/services/admin_product_repository.dart';
import 'package:amazon_clone/features/common/widgets/custom_button.dart';
import 'package:amazon_clone/features/common/widgets/custom_text_form_field.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

class AddProductScreen extends StatefulWidget {
  static const String routeName = '/add-product-screen';
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  AdminProductRepository adminProductRepository = AdminProductRepository();
  bool loader = false ;
  List<File> images = [];
  String _currentCategory = 'Mobile';
  final List<String> categories = [
    'Mobile',
    'Essentials',
    'Appliances',
    'Books',
    'Fashion',
  ];
  final TextEditingController _productNameController = TextEditingController();
  final TextEditingController _productPriceController = TextEditingController();
  final TextEditingController _productDescriptionController =
      TextEditingController();
  final TextEditingController _productQuantityController =
      TextEditingController();

  @override
  void dispose() {
    // TODO: implement dispose
    _productNameController.dispose();
    _productPriceController.dispose();
    _productDescriptionController.dispose();
    _productQuantityController.dispose();
    super.dispose();
  }

  Future<void> postProduct()async{
    setState(() {
      loader = true;
    });
    await adminProductRepository.addProduct(context: context, name: _productNameController.text, description: _productDescriptionController.text, price: double.parse(_productPriceController.text), quantity: double.parse(_productQuantityController.text), category: _currentCategory, images: images);

  }

  final GlobalKey<FormState> _addProductKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Form(
          key: _addProductKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ).copyWith(top: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 10,
              children: [
                DottedBorder(
                  options: const RoundedRectDottedBorderOptions(
                    strokeCap: StrokeCap.round,

                    color: Colors.black,
                    dashPattern: [8, 4],
                    strokeWidth: 2,
                    radius: Radius.circular(10),
                  ),
                  child:
                      images.isNotEmpty
                          ? Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.black,
                            ),
                            child: CarouselSlider(
                              items:
                                  images.map((i) {
                                    return Builder(
                                      builder: (BuildContext context) {
                                        return Image.file(i, fit: BoxFit.cover);
                                      },
                                    );
                                  }).toList(),
                              options: CarouselOptions(
                                height: 250,
                                autoPlay: false,
                                viewportFraction: 1,
                              ),
                            ),
                          )
                          : GestureDetector(
                            onTap: pickImages,
                            child: const SizedBox(
                              width: double.infinity,
                              height: 250,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo_outlined, size: 40),
                                  SizedBox(height: 4),
                                  Text(
                                    'Add Product Images',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                ),
                CustomTextFormField(
                  controller: _productNameController,
                  hintText: 'Product Name',
                ),
                CustomTextFormField(
                  controller: _productPriceController,
                  hintText: 'Product Price',
                ),
                CustomTextFormField(
                  controller: _productDescriptionController,
                  hintText: 'Product Description',
                  maxLines: 7,
                ),
                CustomTextFormField(
                  controller: _productQuantityController,
                  hintText: 'Product Quantity',
                ),
                DropdownButton(
                  value: _currentCategory,
                  items:
                      categories.map((String item) {
                        return DropdownMenuItem(value: item, child: Text(item));
                      }).toList(),
                  onChanged: (String? value) {
                    setState(() {
                      _currentCategory = value!;
                    });
                  },
                ),
                loader==true?const Center(child: CircularProgressIndicator()): CustomButton(
                  onSubmit: () {
                    if (_addProductKey.currentState!.validate()) {
                      postProduct();

                    }
                  },
                  label: 'Submit',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> pickImages() async {
    List<File> tempImages = [];
    try {
      FilePickerResult? files = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.image,
      );
      if (files != null && files.files.isNotEmpty) {
        for (int i = 0; i < files.files.length; i++) {
          tempImages.add(File(files.files[i].path!));
        }
      }
      setState(() {
        images = tempImages;
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }
}
