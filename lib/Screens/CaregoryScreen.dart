import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:khabarnama/model/NewsModel.dart';
import 'package:http/http.dart';


class Categoryscreen extends StatefulWidget{
  String query;
   Categoryscreen({super.key,required this.query});

  
  @override

  State<Categoryscreen> createState() => _CategoryScreenState();
}
class _CategoryScreenState extends State<Categoryscreen>{
    List<Newsmodel> NewslistCategory =<Newsmodel>[];
    bool isloading=true;
  Future<void> getnewsCategory(String query) async {
    String url;
    switch (query) {
      case 'National':
       url='https://newsapi.org/v2/everything?q=pakistan&from=2026-01-06&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';

        
        break;
      case 'International':
        url='https://newsapi.org/v2/everything?q=international&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';
        break;
      case 'Politics':
        url='https://newsapi.org/v2/everything?q=pakistan-politics&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';
        break;
      case 'Health':
        url='https://newsapi.org/v2/everything?q=health&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';
        break;
      case 'Sports':
        url='https://newsapi.org/v2/everything?q=pak-Sports&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';
        break;
      case 'Business':
        url='https://newsapi.org/v2/everything?q=pak-Business&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';
        break;
      case 'Education':
        url='https://newsapi.org/v2/everything?q=pak-Education&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';
        break;
      case 'Entertainment':
         url='https://newsapi.org/v2/everything?q=pak-Entertainment&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';
         break;
      case 'Technology':
         url='https://newsapi.org/v2/everything?q=pak-Technology&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';
         break;
         default:
         url='https://newsapi.org/v2/everything?q=news&sortBy=publishedAt&apiKey=93b791ada5414f9a81355914d5b89c43';

         
      
    }
   
    Response response=await get(Uri.parse(url) );
    Map data =jsonDecode(response.body);
    setState(() {
      data['articles'].forEach((e)
      {
        Newsmodel newsmodelcategory=Newsmodel();
        newsmodelcategory=Newsmodel.fromMap(e);
        NewslistCategory.add(newsmodelcategory);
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
    getnewsCategory(widget.query);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Khabarnama '),

      ),
      body:isloading ? Center(
        child: CircularProgressIndicator(),
      )
      : SingleChildScrollView(
        child: Column(
          children: [
            Container(
                    child: Row(
                      children: [
                        
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10, 6, 0, 0),
                          child: Text(widget.query,style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                            
                          ),),
                        )
                      ],
                    ),
                  ),
                  ListView.builder(
                    itemCount: NewslistCategory.length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, Index) {
                      final news=NewslistCategory[Index];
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
                 
          ],
        ),
      ) ,
    );
  }
}