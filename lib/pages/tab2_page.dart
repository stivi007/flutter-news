import 'package:flutter/material.dart';
import 'package:flutter_news/services/new_services.dart';
import 'package:flutter_news/widgets/lista_noticias.dart';
import 'package:provider/provider.dart';

class Tab2Page extends StatefulWidget {
  const Tab2Page({super.key});

  @override
  State<Tab2Page> createState() => _Tab2PageState();
}

class _Tab2PageState extends State<Tab2Page> with AutomaticKeepAliveClientMixin{
  @override
  Widget build(BuildContext context) {
    super.build(context);
    
    final businessNews = Provider.of<NewsServices>(context).businessNews;

    return Scaffold(
      body: (businessNews.length == 0) 
          ? Center(child: CircularProgressIndicator(),)
          : ListaNoticias(businessNews)
    );
  }
  
  @override
  bool get wantKeepAlive => true;
}