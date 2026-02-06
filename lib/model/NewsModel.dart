class Newsmodel {
  late String NewsHead;
  late String NewsDisc;
  late String ImageUrl;
  late String NewsUrl;

  Newsmodel({
    this.NewsHead='Headlines',
    this.ImageUrl='Image',
    this.NewsDisc='Discription',
    this.NewsUrl='News'
  });
  factory Newsmodel.fromMap(Map news){
    return Newsmodel(
      NewsHead: news['title'],
      NewsDisc: news['description'],
      NewsUrl: news['url'],
      ImageUrl: news['urlToImage'],

    );
  }
}