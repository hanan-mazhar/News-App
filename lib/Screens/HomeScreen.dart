import 'dart:convert';
import 'dart:math';


import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:khabarnama/Screens/CaregoryScreen.dart';
import 'package:khabarnama/model/NewsModel.dart';
import 'package:http/http.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}


class _HomescreenState extends State<Homescreen> {
  
  TextEditingController SearchController = TextEditingController();
  List<Newsmodel> Newslist =<Newsmodel>[];
  List<Newsmodel> CarouselSliderlist=<Newsmodel>[];
  List<String> CategoryList = [
    'National',
    'International',
    'Politics',
    'Health',
    'Sports',
    'Education',
    'Entertainment',
    'Business',
    'Technology',
  ];

  bool isloading=true;
  Future<void> getnews(String query) async {
    String url='https://newsapi.org/v2/everything?q=$query&from=2026-02-05&to=2026-02-05&sortBy=popularity&apiKey=93b791ada5414f9a81355914d5b89c43';
    Response response=await get(Uri.parse(url) );
    Map data =jsonDecode(response.body);
    setState(() {
      data['articles'].forEach((e)
      {
        Newsmodel newsmodel=Newsmodel();
        newsmodel=Newsmodel.fromMap(e);
        Newslist.add(newsmodel);
        setState(() {
          isloading=false;
        });

      }
      );
    });
  }

  
  Future<void> getcarsal(String forcarsal) async {
    String url='https://newsapi.org/v2/everything?q=$forcarsal&from=2026-02-05&to=2026-02-05&sortBy=popularity&apiKey=93b791ada5414f9a81355914d5b89c43';
    Response response=await get(Uri.parse(url) );
    Map data =jsonDecode(response.body);
    setState(() {
      data['articles'].forEach((e)
      {
        Newsmodel carsalmodel=Newsmodel();
        carsalmodel=Newsmodel.fromMap(e);
        CarouselSliderlist.add(carsalmodel);
        setState(() {
          isloading=false;
        });

      }
      );
    });
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getnews('international');
    getcarsal('politics');

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Khabarnama🇵🇰',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          // height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color.fromARGB(255, 232, 252, 238), Color(0xFFFFFFFF)],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(2, 2.5),
                        color: Colors.black38,
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: TextField(
                    textInputAction: TextInputAction.search,
                    keyboardType: TextInputType.text,
                    maxLines: 1,
                    onSubmitted: (value) {
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>Categoryscreen(query: SearchController.text)));
                    },
                    controller: SearchController,

                    decoration: InputDecoration(
                      hintText: "Search News",
                      hintStyle: TextStyle(
                        fontSize: 20,
                        color: Color(0xFF374151),
                      ),
                      filled: true,

                      fillColor: Colors.white,
                      prefixIcon: IconButton(
                        icon: const Icon(
                          Icons.search,
                          color: Colors.grey,
                          size: 30,
                        ),
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>Categoryscreen(query: SearchController.text)));
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Container(
                  height: 45,

                  decoration: BoxDecoration(color: Colors.white70),

                  child: isloading ?CircularProgressIndicator()
                  : ListView.builder(
                    shrinkWrap: true,

                    itemCount: CategoryList.length,

                    scrollDirection: Axis.horizontal,
                    physics: BouncingScrollPhysics(),
                    itemBuilder: (context, Index) {
                      final Category = CategoryList[Index];
                      return InkWell(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder:(context)=>Categoryscreen(query: Category) ));
                        },
                        child: Card(
                          color: Colors.green,
                          elevation: 6,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                            child: Text(
                              Category,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                 isloading ?CircularProgressIndicator()
                :CarouselSlider(
                  items: CarouselSliderlist.map((instance) {
                    return Builder(
                      builder: (BuildContext context) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: InkWell(
                            onTap: () {},
                            child: Container(
                             
                              child: Stack(
                                children: [
                                  ClipRRect(
                                borderRadius: BorderRadius.circular(18),
                                child: Image.network(instance.ImageUrl,fit: BoxFit.fill,),
                              ),
                              Positioned(
                                left: 0,
                                bottom: 0,
                                right: 0,
                                
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 0),
                                  child: Container(
                                   decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                            gradient: LinearGradient(
                                              colors: [
                                                Colors.red.shade400,
                                                Colors.black87,
                                              ],
                                              begin: Alignment.centerRight,
                                              end: Alignment.centerLeft,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 9),
                                            child: Text(
                                              instance.NewsHead.length>80 ? instance.NewsHead.substring(0,80) :instance.NewsHead,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                                fontSize: 20,
                                              ),
                                            ),),
                                  
                                                                ),
                                ))
                                ],
                              )
                            ),
                          ),
                        );
                      },
                    );
                  }).toList(),
                  options: CarouselOptions(
                    height: 200,
                    reverse: false,
                    aspectRatio: 16/9,
                    enlargeCenterPage: true,
                    autoPlay: true,
                    enableInfiniteScroll: false,
                  ),
                ),
                Container(
                  child: Row(
                    children: [
                      
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 6, 0, 0),
                        child: Text('Latest News',style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 28,
                          
                        ),),
                      )
                    ],
                  ),
                ),
                ListView.builder(
                  itemCount: Newslist.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, Index) {
                    final news=Newslist[Index];
                    return Card(
                      elevation: 10,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ListTile(
                          dense: true,
                          minVerticalPadding: 0,
                          // visualDensity: VisualDensity.compact,
                          contentPadding: EdgeInsets.zero,
                          title: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: InkWell(
                              child: Container(
                                // width: double.infinity,
                                child: Stack(
                                  children: [
                                    Image.network(news.ImageUrl,
                                      
                                      width: MediaQuery.of(context).size.width,
                                      fit: BoxFit.fill,
                                    ),
                                
                                    Positioned(
                                      left: 0,
                                      right: 0,
                                      bottom: 0,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.red.shade400,
                                              Colors.black.withOpacity(0.2),
                                            ],
                                            begin: Alignment.centerLeft,
                                            end: Alignment.centerRight,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(left: 9),
                                          child: Text(
                                            (news.NewsHead),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                              fontSize: 20,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          subtitle: Container(
                            // height: 37,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [Colors.black45, Colors.transparent],
                                
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Text((news.NewsDisc.length) >60 ?"${news.NewsDisc.substring(0,55)}..." :(news.NewsDisc),
                              style: TextStyle(color: Colors.white),),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Categoryscreen(query: 'Technology')));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green
                      ), child: Text('Search More..',style: TextStyle(color: Colors.white,backgroundColor: Colors.green),))
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

 
}
