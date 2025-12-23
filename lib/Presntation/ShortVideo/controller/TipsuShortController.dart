import '../../../Data/Remote/Repository/HomeFeedRepository.dart';

class TipsuShortController{


  HomeFeedRepository repository=HomeFeedRepository();

}


class PostDetailsFamily{
  final String postId;
  final String rid;
  final String rLoginId;
  PostDetailsFamily({required this.postId, required this.rid, required this.rLoginId});
}