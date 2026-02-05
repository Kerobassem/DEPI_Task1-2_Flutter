import 'package:flutter/material.dart';
import 'dart:developer';

final GlobalKey<FormState> formKey = GlobalKey<FormState>();

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(50),
                        boxShadow: [
                          BoxShadow(
                            color: Color(0xff111C3033),
                            spreadRadius: 0,
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.asset(
                          'assest/man.png',
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Current Location',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Image.asset(
                              'assest/location.png',
                              width: 40,
                              height: 40,
                            ),
                          ],
                        ),
                        Text(
                          '19 Golf Street Nasr City, Cairo Egypt',
                          style: TextStyle(
                            fontSize: 15,
                            color: Color(0xff515151),
                            // fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Image.asset(
                      'assest/notification.png',
                      width: 30,
                      height: 30,
                    ),
                  ],
                ),
                Form(
                  key: formKey,
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please search for your favorite food';
                      }
                      if (value.length < 3) {
                        return 'Search term must be at least 3 characters long';
                      }
                      return null;
                    },

                    decoration: InputDecoration(
                      fillColor: Color(0xffFDF8F8),
                      filled: true,
                      hintText: 'What are you looking for?',
                      hintStyle: TextStyle(
                        color: Color(0xffFCCAC4),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),

                      labelText: 'Search',
                      labelStyle: TextStyle(
                        color: Color(0xffF55540),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),

                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffF55540),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(35),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xffF55540),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(35),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(35),
                        borderSide: BorderSide(
                          color: Color(0xffF55540),
                          width: 2,
                        ),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(50),
                        borderSide: BorderSide(
                          color: Color(0xffF55540),
                          width: 2,
                        ),
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.asset(
                          'assest/search-normal.png',
                          width: 28,
                          height: 28,
                        ),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.search, color: Color(0xffF55540)),
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            log('Searching...');
                          }
                        },
                      ),
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      spacing: 8,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Color(0xffF55540),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 16,
                            ),
                            child: Image.asset(
                              'assest/burger.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(
                          'Fast Food',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Color(0xffFCCAC4),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 16,
                            ),
                            child: Image.asset(
                              'assest/chicken.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(
                          'Grilled',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Color(0xff00A991),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 16,
                            ),
                            child: Image.asset(
                              'assest/sea_food.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(
                          'Sea Food',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      children: [
                        Container(
                          width: 90,
                          height: 90,
                          decoration: BoxDecoration(
                            color: Color(0xffB0E4DD),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 16,
                            ),
                            child: Image.asset(
                              'assest/meats.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Text(
                          'Meat',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Image.asset('assest/banner.png'),
                ),
                Text(
                  'Trendering Now 🔥',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                Row(
                  spacing: 16,
                  children: [
                    Expanded(
                      child: Column(
                        spacing: 8,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 150,
                            decoration: BoxDecoration(
                              color: Color(0xfffEEEEC),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 16,
                              ),
                              child: Image.asset(
                                'assest/sea_food.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  spacing: 2,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Big Shrim',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Row(
                                      spacing: 6,
                                      children: [
                                        Image.asset(
                                          'assest/burger_icon.png',
                                          height: 18,
                                          width: 18,
                                        ),
                                        Text(
                                          'Fast Food',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0xff868686),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      spacing: 6,
                                      children: [
                                        Image.asset(
                                          'assest/Star.png',
                                          height: 18,
                                          width: 18,
                                        ),
                                        Text(
                                          '(+100) 5.0',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff868686),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '150 U.SD',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xff868686),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ElevatedButton(
                                style: ButtonStyle(
                                  backgroundColor: WidgetStatePropertyAll(
                                    Color(0xffF55540),
                                  ),
                                  shape: WidgetStatePropertyAll(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(16),
                                        bottomRight: Radius.circular(16),
                                      ),
                                    ),
                                  ),
                                  padding: WidgetStatePropertyAll(
                                    EdgeInsets.all(10),
                                  ),
                                  minimumSize: WidgetStatePropertyAll(
                                    Size(0, 0),
                                  ),
                                ),
                                onPressed: () {},
                                child: Image.asset(
                                  'assest/cart.png',
                                  width: 28,
                                  height: 28,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        spacing: 8,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: double.infinity,
                            height: 150,
                            decoration: BoxDecoration(
                              color: Color(0xfffEEEEC),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 16,
                              ),
                              child: Image.asset(
                                'assest/burger.png',
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  spacing: 2,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Big Mac',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Row(
                                      spacing: 6,
                                      children: [
                                        Image.asset(
                                          'assest/burger_icon.png',
                                          height: 18,
                                          width: 18,
                                        ),
                                        Text(
                                          'Fast Food',
                                          style: TextStyle(
                                            fontSize: 10,
                                            color: Color(0xff868686),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      spacing: 6,
                                      children: [
                                        Image.asset(
                                          'assest/Star.png',
                                          height: 18,
                                          width: 18,
                                        ),
                                        Text(
                                          '(+100) 5.0',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w500,
                                            color: Color(0xff868686),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '150 U.SD',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Color(0xff868686),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ElevatedButton(
                                style: ButtonStyle(
                                  backgroundColor: WidgetStatePropertyAll(
                                    Color(0xffF55540),
                                  ),
                                  shape: WidgetStatePropertyAll(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(16),
                                        bottomRight: Radius.circular(16),
                                      ),
                                    ),
                                  ),
                                  padding: WidgetStatePropertyAll(
                                    EdgeInsets.all(10),
                                  ),
                                  minimumSize: WidgetStatePropertyAll(
                                    Size(0, 0),
                                  ),
                                ),
                                onPressed: () {},
                                child: Image.asset(
                                  'assest/cart.png',
                                  width: 28,
                                  height: 28,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Color(0xffF55540),
        unselectedItemColor: Color(0xff868686),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          formKey.currentState?.validate();
        },
        backgroundColor: Color(0xff00A991),
        child: Icon(Icons.search, color: Colors.white),
      ),
    );
  }
}
