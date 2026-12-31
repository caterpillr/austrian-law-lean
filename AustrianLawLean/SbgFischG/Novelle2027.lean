import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Fischereigesetz 2002: Stichtag der Novelle LGBl. Nr. 133/2026

Keine Rechtsauskunft. Siehe README.

LGBl. Nr. 133/2026 (kundgemacht am 22. Dezember 2026) ändert das Fischereigesetz 2002 (Gesetzesnummer 20000203). Nach
§ 57 Abs 17 (LGBl. Nr. 133/2026, Z 30) treten die geänderten Bestimmungen mit 1. Jänner 2027 in Kraft; eine Übergangsbestimmung für
laufende Fristen, Anzeigen oder Karten enthält die Novelle nicht.

## Geltungsbeginn

1. Jänner 2027 (§ 57 Abs 17). Die Fachfunktionen nehmen den maßgeblichen Tag entgegen; vor ihrem Beginn antworten die neuen
`none`, die alten ab ihrem Ende.

## Wo die neue Fassung steht

* §§ 8 (Bewirtschafter): `SbgFischG/Pacht.lean`.
* § 14 Abs 1 (Verständigung): `SbgFischG/Bewirtschaftung.lean`.
* § 24 Abs 6 (Information vor der Notabfischung): `SbgFischG/Verbote.lean`.
* §§ 16 Abs 1, 19 Abs 1, 20 Abs 2 (Jahresfischerkarte bis Ende Jänner): `SbgFischG/Eignung.lean`.

## Ohne Änderung der Rechnung

§ 4 Abs 2 bis 4 (der Bewirtschafter wird nicht mehr mit dem Pachtvertrag bekannt gegeben und bei dessen Prüfung nicht
beachtet; Fristen für den Vertrag gleich), § 5 Abs 3, § 17 Abs 1 und 2 (Zeugnisse und Anerkennung nach dem LFBAG 2024),
§ 23 Abs 3 Z 1 lit d (‚Krustentiere (decapoden Krebse)‘ statt ‚Decapoden‘), § 51 Abs 1 (neu gefasste Tatbestände; die
Strafrahmen bleiben).

## Nicht modelliert

§§ 13, 15 Abs 2 und 4, 16 Abs 1a, 2 und 5, 20a, 21 Abs 1, 3, 4a und 6, § 21a (Maßnahmengebiete), §§ 28 Abs 2, 29 Abs 3,
31 bis 35, 38, 40 bis 42, 45, 54, 56.
-/

namespace AustrianLawLean.SbgFischG

/-- § 57 Abs 17: Ab diesem Tag gilt die Fassung LGBl. Nr. 133/2026. -/
def novelle2027 : AustrianLawLean.Grundlagen.Datum := ⟨2027, 1, 1⟩

end AustrianLawLean.SbgFischG
