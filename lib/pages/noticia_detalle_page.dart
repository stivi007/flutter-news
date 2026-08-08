import 'package:flutter/material.dart';
import 'package:flutter_news/models/news_models.dart';

class NoticiaDetallePage extends StatelessWidget {
  
  final Article noticia;

  const NoticiaDetallePage({required this.noticia});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalle de la noticia'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ImagenDetalle(noticia),
            
            Container(
              padding: EdgeInsets.all(15),
              child: Column(
                children: [
                  
                  SizedBox(height: 15),
                  Divider(),
                  SizedBox(height: 15),
                  
                  Text(
                    noticia.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      height: 1.4,
                    ),
                  ),
                  
                  SizedBox(height: 15),
                  _AutorWidget(noticia),
              
                  Divider(),
                  SizedBox(height: 15),
                  
                  _DescripcionWidget(noticia),
                  
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagenDetalle extends StatelessWidget {
  final Article noticia;

  const _ImagenDetalle(this.noticia);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 300,
      color: Colors.grey[300],
      child: (noticia.urlToImage != null)
          ? FadeInImage(
              placeholder: AssetImage('assets/img/load.gif'),
              image: NetworkImage(noticia.urlToImage!),
              fit: BoxFit.cover,
            )
          : Image(
              image: AssetImage('assets/img/not_image.png'),
              fit: BoxFit.cover,
            ),
    );
  }
}


class _AutorWidget extends StatelessWidget {
  final Article noticia;

  const _AutorWidget(this.noticia);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Autor',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
                Text(
                  noticia.author ?? 'Desconocido',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DescripcionWidget extends StatelessWidget {
  final Article noticia;

  const _DescripcionWidget(this.noticia);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Resumen',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          noticia.description ?? 'Sin descripción disponible',
          style: TextStyle(
            fontSize: 16,
            height: 1.6,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
