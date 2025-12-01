import 'package:dartz/dartz.dart';
import '../../domain/entities/tag.dart';
import '../../domain/repositories/tag_repository.dart';
import '../datasources/tag_remote_datasource.dart';

class TagRepositoryImpl implements TagRepository {
  final TagRemoteDataSource _remoteDataSource;

  TagRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, List<Tag>>> getAllTags() async {
    try {
      final data = await _remoteDataSource.getAllTags();
      return Right(data.map((json) => Tag.fromJson(json)).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Tag>> getTagById(String id) async {
    try {
      final data = await _remoteDataSource.getTagById(id);
      return Right(Tag.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Tag>> createTag({required String name}) async {
    try {
      final data = await _remoteDataSource.createTag(name: name);
      return Right(Tag.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Tag>> updateTag({
    required String id,
    required String name,
  }) async {
    try {
      final data = await _remoteDataSource.updateTag(id: id, name: name);
      return Right(Tag.fromJson(data));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> deleteTag(String id) async {
    try {
      await _remoteDataSource.deleteTag(id);
      return const Right(null);
    } catch (e) {
      return Left(e.toString());
    }
  }
}

