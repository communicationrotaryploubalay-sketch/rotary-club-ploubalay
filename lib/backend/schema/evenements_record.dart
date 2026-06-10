import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EvenementsRecord extends FirestoreRecord {
  EvenementsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "titre" field.
  String? _titre;
  String get titre => _titre ?? '';
  bool hasTitre() => _titre != null;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  bool hasDate() => _date != null;

  // "heure" field.
  String? _heure;
  String get heure => _heure ?? '';
  bool hasHeure() => _heure != null;

  // "dsecription" field.
  String? _dsecription;
  String get dsecription => _dsecription ?? '';
  bool hasDsecription() => _dsecription != null;

  // "organisateur" field.
  String? _organisateur;
  String get organisateur => _organisateur ?? '';
  bool hasOrganisateur() => _organisateur != null;

  // "lieu" field.
  String? _lieu;
  String get lieu => _lieu ?? '';
  bool hasLieu() => _lieu != null;

  // "type_evenement" field.
  String? _typeEvenement;
  String get typeEvenement => _typeEvenement ?? '';
  bool hasTypeEvenement() => _typeEvenement != null;

  // "statut" field.
  String? _statut;
  String get statut => _statut ?? '';
  bool hasStatut() => _statut != null;

  void _initializeFields() {
    _titre = snapshotData['titre'] as String?;
    _date = snapshotData['date'] as String?;
    _heure = snapshotData['heure'] as String?;
    _dsecription = snapshotData['dsecription'] as String?;
    _organisateur = snapshotData['organisateur'] as String?;
    _lieu = snapshotData['lieu'] as String?;
    _typeEvenement = snapshotData['type_evenement'] as String?;
    _statut = snapshotData['statut'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('evenements');

  static Stream<EvenementsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EvenementsRecord.fromSnapshot(s));

  static Future<EvenementsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EvenementsRecord.fromSnapshot(s));

  static EvenementsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EvenementsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EvenementsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EvenementsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EvenementsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EvenementsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEvenementsRecordData({
  String? titre,
  String? date,
  String? heure,
  String? dsecription,
  String? organisateur,
  String? lieu,
  String? typeEvenement,
  String? statut,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'titre': titre,
      'date': date,
      'heure': heure,
      'dsecription': dsecription,
      'organisateur': organisateur,
      'lieu': lieu,
      'type_evenement': typeEvenement,
      'statut': statut,
    }.withoutNulls,
  );

  return firestoreData;
}

class EvenementsRecordDocumentEquality implements Equality<EvenementsRecord> {
  const EvenementsRecordDocumentEquality();

  @override
  bool equals(EvenementsRecord? e1, EvenementsRecord? e2) {
    return e1?.titre == e2?.titre &&
        e1?.date == e2?.date &&
        e1?.heure == e2?.heure &&
        e1?.dsecription == e2?.dsecription &&
        e1?.organisateur == e2?.organisateur &&
        e1?.lieu == e2?.lieu &&
        e1?.typeEvenement == e2?.typeEvenement &&
        e1?.statut == e2?.statut;
  }

  @override
  int hash(EvenementsRecord? e) => const ListEquality().hash([
        e?.titre,
        e?.date,
        e?.heure,
        e?.dsecription,
        e?.organisateur,
        e?.lieu,
        e?.typeEvenement,
        e?.statut
      ]);

  @override
  bool isValidKey(Object? o) => o is EvenementsRecord;
}
