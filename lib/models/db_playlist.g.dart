// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'db_playlist.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDbPlaylistCollection on Isar {
  IsarCollection<DbPlaylist> get dbPlaylists => this.collection();
}

const DbPlaylistSchema = CollectionSchema(
  name: r'DbPlaylist',
  id: -166147927042797784,
  properties: {
    r'createdMs': PropertySchema(
      id: 0,
      name: r'createdMs',
      type: IsarType.long,
    ),
    r'mediaPaths': PropertySchema(
      id: 1,
      name: r'mediaPaths',
      type: IsarType.stringList,
    ),
    r'name': PropertySchema(
      id: 2,
      name: r'name',
      type: IsarType.string,
    )
  },
  estimateSize: _dbPlaylistEstimateSize,
  serialize: _dbPlaylistSerialize,
  deserialize: _dbPlaylistDeserialize,
  deserializeProp: _dbPlaylistDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _dbPlaylistGetId,
  getLinks: _dbPlaylistGetLinks,
  attach: _dbPlaylistAttach,
  version: '3.1.0+1',
);

int _dbPlaylistEstimateSize(
  DbPlaylist object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.mediaPaths.length * 3;
  {
    for (var i = 0; i < object.mediaPaths.length; i++) {
      final value = object.mediaPaths[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.name.length * 3;
  return bytesCount;
}

void _dbPlaylistSerialize(
  DbPlaylist object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.createdMs);
  writer.writeStringList(offsets[1], object.mediaPaths);
  writer.writeString(offsets[2], object.name);
}

DbPlaylist _dbPlaylistDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DbPlaylist();
  object.createdMs = reader.readLong(offsets[0]);
  object.id = id;
  object.mediaPaths = reader.readStringList(offsets[1]) ?? [];
  object.name = reader.readString(offsets[2]);
  return object;
}

P _dbPlaylistDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readStringList(offset) ?? []) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _dbPlaylistGetId(DbPlaylist object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _dbPlaylistGetLinks(DbPlaylist object) {
  return [];
}

void _dbPlaylistAttach(IsarCollection<dynamic> col, Id id, DbPlaylist object) {
  object.id = id;
}

extension DbPlaylistQueryWhereSort
    on QueryBuilder<DbPlaylist, DbPlaylist, QWhere> {
  QueryBuilder<DbPlaylist, DbPlaylist, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DbPlaylistQueryWhere
    on QueryBuilder<DbPlaylist, DbPlaylist, QWhereClause> {
  QueryBuilder<DbPlaylist, DbPlaylist, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension DbPlaylistQueryFilter
    on QueryBuilder<DbPlaylist, DbPlaylist, QFilterCondition> {
  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> createdMsEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdMs',
        value: value,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      createdMsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdMs',
        value: value,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> createdMsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdMs',
        value: value,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> createdMsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdMs',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mediaPaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'mediaPaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'mediaPaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'mediaPaths',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'mediaPaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'mediaPaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'mediaPaths',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'mediaPaths',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'mediaPaths',
        value: '',
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'mediaPaths',
        value: '',
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mediaPaths',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mediaPaths',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mediaPaths',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mediaPaths',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mediaPaths',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition>
      mediaPathsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'mediaPaths',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'name',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'name',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'name',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'name',
        value: '',
      ));
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterFilterCondition> nameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'name',
        value: '',
      ));
    });
  }
}

extension DbPlaylistQueryObject
    on QueryBuilder<DbPlaylist, DbPlaylist, QFilterCondition> {}

extension DbPlaylistQueryLinks
    on QueryBuilder<DbPlaylist, DbPlaylist, QFilterCondition> {}

extension DbPlaylistQuerySortBy
    on QueryBuilder<DbPlaylist, DbPlaylist, QSortBy> {
  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> sortByCreatedMs() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdMs', Sort.asc);
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> sortByCreatedMsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdMs', Sort.desc);
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> sortByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> sortByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }
}

extension DbPlaylistQuerySortThenBy
    on QueryBuilder<DbPlaylist, DbPlaylist, QSortThenBy> {
  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> thenByCreatedMs() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdMs', Sort.asc);
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> thenByCreatedMsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdMs', Sort.desc);
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> thenByName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.asc);
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QAfterSortBy> thenByNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'name', Sort.desc);
    });
  }
}

extension DbPlaylistQueryWhereDistinct
    on QueryBuilder<DbPlaylist, DbPlaylist, QDistinct> {
  QueryBuilder<DbPlaylist, DbPlaylist, QDistinct> distinctByCreatedMs() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdMs');
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QDistinct> distinctByMediaPaths() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'mediaPaths');
    });
  }

  QueryBuilder<DbPlaylist, DbPlaylist, QDistinct> distinctByName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'name', caseSensitive: caseSensitive);
    });
  }
}

extension DbPlaylistQueryProperty
    on QueryBuilder<DbPlaylist, DbPlaylist, QQueryProperty> {
  QueryBuilder<DbPlaylist, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DbPlaylist, int, QQueryOperations> createdMsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdMs');
    });
  }

  QueryBuilder<DbPlaylist, List<String>, QQueryOperations>
      mediaPathsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'mediaPaths');
    });
  }

  QueryBuilder<DbPlaylist, String, QQueryOperations> nameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'name');
    });
  }
}
