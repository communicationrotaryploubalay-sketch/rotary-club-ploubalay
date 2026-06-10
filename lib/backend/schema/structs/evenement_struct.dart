// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EvenementStruct extends FFFirebaseStruct {
  EvenementStruct({
    String? titre,
    String? date,
    String? heure,
    String? lieu,
    String? description,
    String? typeEvenement,
    String? lienInscription,
    String? organisateur,
    String? statut,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _titre = titre,
        _date = date,
        _heure = heure,
        _lieu = lieu,
        _description = description,
        _typeEvenement = typeEvenement,
        _lienInscription = lienInscription,
        _organisateur = organisateur,
        _statut = statut,
        super(firestoreUtilData);

  // "Titre" field.
  String? _titre;
  String get titre => _titre ?? '';
  set titre(String? val) => _titre = val;

  bool hasTitre() => _titre != null;

  // "Date" field.
  String? _date;
  String get date => _date ?? '';
  set date(String? val) => _date = val;

  bool hasDate() => _date != null;

  // "Heure" field.
  String? _heure;
  String get heure => _heure ?? '';
  set heure(String? val) => _heure = val;

  bool hasHeure() => _heure != null;

  // "Lieu" field.
  String? _lieu;
  String get lieu => _lieu ?? '';
  set lieu(String? val) => _lieu = val;

  bool hasLieu() => _lieu != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  // "Type_evenement" field.
  String? _typeEvenement;
  String get typeEvenement => _typeEvenement ?? '';
  set typeEvenement(String? val) => _typeEvenement = val;

  bool hasTypeEvenement() => _typeEvenement != null;

  // "Lien_inscription" field.
  String? _lienInscription;
  String get lienInscription => _lienInscription ?? '';
  set lienInscription(String? val) => _lienInscription = val;

  bool hasLienInscription() => _lienInscription != null;

  // "Organisateur" field.
  String? _organisateur;
  String get organisateur => _organisateur ?? '';
  set organisateur(String? val) => _organisateur = val;

  bool hasOrganisateur() => _organisateur != null;

  // "Statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  set statut(String? val) => _statut = val;

  bool hasStatut() => _statut != null;

  static EvenementStruct fromMap(Map<String, dynamic> data) => EvenementStruct(
        titre: data['Titre'] as String?,
        date: data['Date'] as String?,
        heure: data['Heure'] as String?,
        lieu: data['Lieu'] as String?,
        description: data['Description'] as String?,
        typeEvenement: data['Type_evenement'] as String?,
        lienInscription: data['Lien_inscription'] as String?,
        organisateur: data['Organisateur'] as String?,
        statut: data['Statut'] as String?,
      );

  static EvenementStruct? maybeFromMap(dynamic data) => data is Map
      ? EvenementStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'Titre': _titre,
        'Date': _date,
        'Heure': _heure,
        'Lieu': _lieu,
        'Description': _description,
        'Type_evenement': _typeEvenement,
        'Lien_inscription': _lienInscription,
        'Organisateur': _organisateur,
        'Statut': _statut,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'Titre': serializeParam(
          _titre,
          ParamType.String,
        ),
        'Date': serializeParam(
          _date,
          ParamType.String,
        ),
        'Heure': serializeParam(
          _heure,
          ParamType.String,
        ),
        'Lieu': serializeParam(
          _lieu,
          ParamType.String,
        ),
        'Description': serializeParam(
          _description,
          ParamType.String,
        ),
        'Type_evenement': serializeParam(
          _typeEvenement,
          ParamType.String,
        ),
        'Lien_inscription': serializeParam(
          _lienInscription,
          ParamType.String,
        ),
        'Organisateur': serializeParam(
          _organisateur,
          ParamType.String,
        ),
        'Statut': serializeParam(
          _statut,
          ParamType.String,
        ),
      }.withoutNulls;

  static EvenementStruct fromSerializableMap(Map<String, dynamic> data) =>
      EvenementStruct(
        titre: deserializeParam(
          data['Titre'],
          ParamType.String,
          false,
        ),
        date: deserializeParam(
          data['Date'],
          ParamType.String,
          false,
        ),
        heure: deserializeParam(
          data['Heure'],
          ParamType.String,
          false,
        ),
        lieu: deserializeParam(
          data['Lieu'],
          ParamType.String,
          false,
        ),
        description: deserializeParam(
          data['Description'],
          ParamType.String,
          false,
        ),
        typeEvenement: deserializeParam(
          data['Type_evenement'],
          ParamType.String,
          false,
        ),
        lienInscription: deserializeParam(
          data['Lien_inscription'],
          ParamType.String,
          false,
        ),
        organisateur: deserializeParam(
          data['Organisateur'],
          ParamType.String,
          false,
        ),
        statut: deserializeParam(
          data['Statut'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'EvenementStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is EvenementStruct &&
        titre == other.titre &&
        date == other.date &&
        heure == other.heure &&
        lieu == other.lieu &&
        description == other.description &&
        typeEvenement == other.typeEvenement &&
        lienInscription == other.lienInscription &&
        organisateur == other.organisateur &&
        statut == other.statut;
  }

  @override
  int get hashCode => const ListEquality().hash([
        titre,
        date,
        heure,
        lieu,
        description,
        typeEvenement,
        lienInscription,
        organisateur,
        statut
      ]);
}

EvenementStruct createEvenementStruct({
  String? titre,
  String? date,
  String? heure,
  String? lieu,
  String? description,
  String? typeEvenement,
  String? lienInscription,
  String? organisateur,
  String? statut,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    EvenementStruct(
      titre: titre,
      date: date,
      heure: heure,
      lieu: lieu,
      description: description,
      typeEvenement: typeEvenement,
      lienInscription: lienInscription,
      organisateur: organisateur,
      statut: statut,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

EvenementStruct? updateEvenementStruct(
  EvenementStruct? evenement, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    evenement
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addEvenementStructData(
  Map<String, dynamic> firestoreData,
  EvenementStruct? evenement,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (evenement == null) {
    return;
  }
  if (evenement.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && evenement.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final evenementData = getEvenementFirestoreData(evenement, forFieldValue);
  final nestedData = evenementData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = evenement.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getEvenementFirestoreData(
  EvenementStruct? evenement, [
  bool forFieldValue = false,
]) {
  if (evenement == null) {
    return {};
  }
  final firestoreData = mapToFirestore(evenement.toMap());

  // Add any Firestore field values
  mapToFirestore(evenement.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getEvenementListFirestoreData(
  List<EvenementStruct>? evenements,
) =>
    evenements?.map((e) => getEvenementFirestoreData(e, true)).toList() ?? [];
