// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:curso_mvvm_youtube/data/repositories/product/product_repository.dart';
import 'package:curso_mvvm_youtube/data/services/api/api_client.dart';
import 'package:curso_mvvm_youtube/domain/models/products.dart';
import 'package:curso_mvvm_youtube/utils/result.dart';

class ProductRepositoryRemote implements ProductRepository {

final ApiClient _apiClient;

 const ProductRepositoryRemote({
    required this._apiClient,
  });


  @override
  Future<Result<List<Product>>> getProducts() async {

  }

}
