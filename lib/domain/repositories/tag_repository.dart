import 'package:dartz/dartz.dart';
import '../entities/tag.dart';

abstract class TagRepository {
  Future<Either<String, List<Tag>>> getAllTags();

  Future<Either<String, Tag>> getTagById(String id);

  Future<Either<String, Tag>> createTag({required String name});

  Future<Either<String, Tag>> updateTag({
    required String id,
    required String name,
  });

  Future<Either<String, void>> deleteTag(String id);
}

