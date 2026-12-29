import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Evangelische Kirche: Rechtspersönlichkeit der Gemeinden und Einrichtungen, Anzeigen (Bund, Gesetzesnummer 10009255): §§ 3, 4, 7

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Äußere Rechtsverhältnisse der Evangelischen Kirche (Gesetzesnummer 10009255), Stand 29. Dezember 2026.
Dokumentnummern: § 3 `NOR12118323`, § 4 `NOR12118324`, § 7 `NOR12118327` (Nummern aus der RIS-Tabelle vom 29. Dezember 2026).
Die Fassung gilt seit 20. Juli 1961 (RIS-Tabelle). Der Tag des Inkrafttretens ist eine Eingabe (`inkrafttreten`): der Text
enthält dazu keinen Paragraphen.

Zitate (wörtlich, RIS):
* § 3 Abs 1: „insoweit sie bereits im Zeitpunkt des Inkrafttretens dieses Bundesgesetzes bestehen.“
* § 4 Abs 1: „mit dem Tage des Einlangens der von der Evangelischen Kirchenleitung (§ 7) ausgefertigten Anzeige beim Bundesministerium für Unterricht“
* § 4 Abs 1 Satz 2: „Aus dieser Anzeige müssen die Bezeichnung und der Wirkungsbereich der Rechtsperson ersichtlich sein.“
* § 7 Abs 2: „Es wird für den staatlichen Bereich als Evangelische Kirchenleitung im Sinne der staatlichen Rechtsvorschriften angesehen.“

Rechtsprechung (Suche nach dem Titel im RIS, Stand 29. Dezember 2026; nur als Quelle genannt, nicht angewandt):
* OGH 26. 11. 1974, 4 Ob 41/74 (SZ 47/135): zur Auslegung der „inneren Angelegenheiten“ der Evangelischen Kirche (§ 1 Abs 2 des Gesetzes). Betrifft § 1, nicht die Paragraphen dieses Moduls.
* VwGH 17. 11. 1982, 82/01/0141: die Stellung der Kirche als Körperschaft des öffentlichen Rechts (§ 1 Abs 2) im Verfahren nach § 78 AVG. Der Volltext ist nicht vollständig gelesen; es ist nur die Frage der Rechtsträgerschaft ersichtlich.
* Weitere Treffer (VwGH, VfGH, Lvwg) betreffen Verfahren ohne Bezug zu den Rechtsfolgen der § 3, § 4 und § 7 (nicht gelesen im Einzelnen).

Lesarten des Modells:
* **Der Tag des Einlangens zählt mit** („mit dem Tage“): am Tag des Einlangens gilt die Rechtspersönlichkeit schon an diesem Tag.
* **Die Ausfertigung durch die Kirchenleitung und die kirchliche Errichtung** sind Voraussetzungen der Rechtsfolge (§ 4 Abs 1 Satz 1
  „ausgefertigten Anzeige“, „nach kirchlichem Recht mit Rechtspersönlichkeit ausgestattete Einrichtungen“). Fehlen sie, ist das Ergebnis `nein`.
* **Der Inhalt der Anzeige** (§ 4 Abs 1 Satz 2 und 3): Der Text knüpft die Pflicht an keine Folge. Fehlt der Inhalt, ist das Ergebnis
  `offen` und nicht `nein`.
* **Bestehen im Zeitpunkt des Inkrafttretens** (§ 3 Abs 1): die Gemeinde ist spätestens an diesem Tag gegründet und besteht an ihm
  (eigene Eingabe). Spätere Maßnahmen nach § 5 (Auflösung, Umwandlung) sind nicht modelliert; `ja` gilt ohne sie.
* **Kirchlich bestehend** (§ 4 Abs 1): Gemeinde errichtet bzw. Einrichtung nach kirchlichem Recht mit Rechtspersönlichkeit ausgestattet.
* **Vor dem 20. Juli 1961** gibt `paragraph4` `offen`.
* **Ohne Einlangen keine Rechtsfolge**: ohne Einlangen der Anzeige entsteht keine Rechtspersönlichkeit nach § 4 (`nein`).
* **Mitteilung der Kirchenleitung** (§ 7 Abs 2): der Text ordnet die Mitteilung an und knüpft die Stellung „angesehen“ an sie, ohne
  eine Frist. Ohne Mitteilung ist das Ergebnis `offen`, nicht `nein`.

## Geltungsbeginn

Die Rechtsfolgen knüpfen an den Tag des Einlangens (§ 4 Abs 1) oder an das Inkrafttreten (§ 3 Abs 1). Beides sind Eingaben. Die RIS-Tabelle
nennt für diese Paragraphen den 20. Juli 1961 als Geltungsbeginn der jetzigen Fassung; eine ältere Fassung zeigt sie nicht.

## Befunde

* Die Rechtspersönlichkeit nach § 4 Abs 1 entsteht mit dem Tag des Einlangens, nicht früher (`evk_vor_dem_einlangen_nein`).
* Ein Rechtssatzsatz ist nicht möglich: Zu §§ 3, 4 und 7 wurde keine Entscheidung gefunden.

## Nicht modelliert

* **§ 1** (Verfassungsbestimmung: Stellung als Körperschaft des öffentlichen Rechts, Selbstverwaltung, Gemeindeumlagen): Rahmen ohne Rechenregel.
* **§ 2** (ökumenischer Verkehr): Freiheit ohne Rechenregel.
* **§ 3 Abs 2** (Kundmachung der bestehenden Gemeinden im Bundesgesetzblatt innerhalb von drei Monaten): keine Rechtsfolge für das Entstehen.
* **§ 4 Abs 2** (Änderungen der vertretungsberechtigten Personen schriftlich anzeigen): keine Frist im Text, daher kein Ergebnis.
* **§ 4 Abs 3** (Auskunft über die Vertreter an Berechtigte): Auskunftspflicht ohne Rechtsfolge für Personen.
* **§ 5** (Umwandlung, Vereinigung, Auflösung mit Einlangen der Anzeige): gleiche Mechanik wie § 4; nicht eigens modelliert, insbesondere ohne die vermögensrechtlichen Wirkungen.
* **§ 6** (Kundmachung im Bundesgesetzblatt, welchen Gemeinden Rechtspersönlichkeit zukommt): Lesart: nur deklaratorisch.
* **§ 7 Abs 1** (welches kirchliche Organ die Kirchenleitung ist): nur als Eingabe `nachVerfassungBestimmt`; die Verfassung der Kirche ist nicht gelesen.
* **§ 8** (Mitteilung der Mitglieder der Kirchenleitung „ohne Verzug“): keine Frist, keine Folge.
* **§§ 9 bis 19** (Schutz der Amtsträger, Amtskleider, Amtsverschwiegenheit, Mitteilungspflicht der Strafbehörden, Rechtshilfe, Begutachtungsrecht,
  Fakultät, Religionsunterricht, Militär-, Kranken- und Gefangenenseelsorge): nicht modelliert. Einzelne Stellen rechnen (§ 12 Abs 3 Grenze
  „1000 S“, § 17 Abs 3, § 18 Abs 2 Ende der Ermächtigung) mit eigenen Fassungen und Zeiträumen; sie stehen für eine spätere Arbeit offen.
* **§§ 20 bis 24** (Bundeszuschuss, Sammlungen, Zuständigkeit, Aufhebung, Vollzug): § 20 gehört zu einem eigenen Paket (Zuschuss, Verordnung 2023,
  Vorfassung 2009 bis 2020); die übrigen ohne Rechenregel für dieses Modul.
-/
-- Modultabelle: §§ 3, 4, 7 Evangelisches Gesetz (Rechtspersönlichkeit, Anzeige, Kirchenleitung) | `evk_am_tag_des_einlangens`, `evk_vor_dem_einlangen_nein`

namespace AustrianLawLean.EvKircheG.Rechtspersoenlichkeit

open AustrianLawLean.Grundlagen

/-- Die Anzeige nach § 4 Abs 1 (Tatsachen, Pflichtfelder ohne Voreinstellung). -/
structure Anzeige where
  /-- Bezeichnung und Wirkungsbereich der Rechtsperson sind ersichtlich (§ 4 Abs 1 Satz 2). -/
  bezeichnungUndWirkungsbereich : Bool
  /-- Die Personen, die nach außen vertreten, sind angeführt (§ 4 Abs 1 Satz 3). -/
  vertreterAngefuehrt : Bool
  /-- Die Anzeige ist von der Evangelischen Kirchenleitung ausgefertigt (§ 4 Abs 1 Satz 1). -/
  ausgefertigt : Bool
  /-- Gemeinde errichtet bzw. Einrichtung nach kirchlichem Recht mit Rechtspersönlichkeit ausgestattet (§ 4 Abs 1 Satz 1). -/
  kirchlichBestehend : Bool

/-- Der Inhalt der Anzeige ist vollständig (§ 4 Abs 1 Satz 2 und 3). -/
def Anzeige.inhaltVollstaendig (a : Anzeige) : Bool :=
  a.bezeichnungUndWirkungsbereich && a.vertreterAngefuehrt

/-- Wirksam „mit dem Tage des Einlangens“ (§ 4 Abs 1):
* kein Einlangen: `nein`;
* Einlangen nach dem heutigen Tag: `nein` (noch nicht eingetreten);
* Einlangen am heutigen Tag oder davor, Voraussetzungen fehlen (nicht ausgefertigt, nicht kirchlich bestehend): `nein`;
* sonst `ja`, wenn der Inhalt vollständig ist, sonst `offen` (Lesart, siehe Kopf). -/
def wirksamMitEinlangen (einlangen : Option Datum) (heute : Datum) (voraussetzungenErfuellt inhaltVollstaendig : Bool) :
    Wertung.Wertung :=
  match einlangen with
  | none => .nein
  | some e =>
    if Datum.le e heute then
      (if voraussetzungenErfuellt then
        (if inhaltVollstaendig then .ja else .offen)
      else .nein)
    else .nein

/-- § 3 Abs 1: Gemeinden, die im Zeitpunkt des Inkrafttretens bestehen, sind Körperschaften des öffentlichen Rechts.
Verlangt sind Gründung spätestens am Tag des Inkrafttretens und Bestehen an ihm (`bestehtAmInkrafttreten`). Später gegründete
Gemeinden erfasst dieser Absatz nicht, sie fallen unter § 4 Abs 1. -/
def paragraph3Bestand (inkrafttreten gegruendet : Datum) (bestehtAmInkrafttreten : Bool) : Wertung.Wertung :=
  if bestehtAmInkrafttreten && Datum.le gegruendet inkrafttreten then .ja else .nein

/-- § 4 Abs 1: Künftig errichtete Gemeinden und nach kirchlichem Recht ausgestattete Einrichtungen erlangen Rechtspersönlichkeit
des öffentlichen Rechts mit dem Tag des Einlangens der Anzeige beim Bundesministerium für Unterricht. -/
def paragraph4 (einlangen : Option Datum) (heute : Datum) (anzeige : Anzeige) : Wertung.Wertung :=
  if Datum.lt heute ⟨1961, 7, 20⟩ then .offen else wirksamMitEinlangen einlangen heute (anzeige.ausgefertigt && anzeige.kirchlichBestehend) anzeige.inhaltVollstaendig

/-- § 7 Abs 2: Das leitende Organ gilt für den staatlichen Bereich als Evangelische Kirchenleitung, sobald es dem
Bundesministerium schriftlich mitgeteilt ist (Mitteilung am heutigen Tag oder davor). Keine Mitteilung oder spätere Mitteilung:
`offen` (kein Ergebnis aus dem Umkehrschluss, siehe Kopf). Ist das Organ nicht das nach Abs 1 bestimmte
(`nachVerfassungBestimmt`), `nein`. -/
def paragraph7Kirchenleitung (nachVerfassungBestimmt : Bool) (mitgeteilt : Option Datum) (heute : Datum) : Wertung.Wertung :=
  if !nachVerfassungBestimmt then .nein else match mitgeteilt with
  | none => .offen
  | some m => if Datum.le m heute then .ja else .offen

/-- Ohne Einlangen keine Rechtsfolge (entfaltet die Definition). -/
theorem evk_ohne_einlangen_nein (heute : Datum) (a b : Bool) :
    wirksamMitEinlangen none heute a b = .nein := rfl

/-- Am Tag des Einlangens entscheidet der Inhalt: vollständig `ja`, sonst `offen`. -/
theorem evk_am_tag_des_einlangens (d : Datum) (hd : Datum.le d d = true) (inhalt : Bool) :
    wirksamMitEinlangen (some d) d true inhalt = if inhalt then .ja else .offen := by
  simp [wirksamMitEinlangen, hd]

/-- Vor dem Einlangen keine Rechtspersönlichkeit. -/
theorem evk_vor_dem_einlangen_nein (e heute : Datum) (h : Datum.lt heute e = true) (a b : Bool) :
    wirksamMitEinlangen (some e) heute a b = .nein := by
  have h2 : Datum.le e heute = false := Datum.le_eq_false_of_lt e heute h
  simp [wirksamMitEinlangen, h2]

/-- Beispiel: Die Anzeige ist am 4. Mai 2020 eingelangt, vollständig, ausgefertigt und die Gemeinde besteht nach kirchlichem Recht. Am selben Tag gilt die Rechtspersönlichkeit (§ 4 Abs 1). -/
example : paragraph4 (some ⟨2020, 5, 4⟩) ⟨2020, 5, 4⟩ ⟨true, true, true, true⟩ = .ja := by decide

/-- Beispiel: Am 3. Mai 2020 gilt sie noch nicht. -/
example : paragraph4 (some ⟨2020, 5, 4⟩) ⟨2020, 5, 3⟩ ⟨true, true, true, true⟩ = .nein := by decide

/-- Beispiel: Ohne Ausfertigung durch die Kirchenleitung entsteht keine Rechtspersönlichkeit (`nein`). -/
example : paragraph4 (some ⟨2020, 5, 4⟩) ⟨2020, 5, 5⟩ ⟨true, true, false, true⟩ = .nein := by decide

/-- Beispiel: Fehlt die Angabe des Wirkungsbereichs, ist der Ausgang offen. -/
example : paragraph4 (some ⟨2020, 5, 4⟩) ⟨2020, 5, 5⟩ ⟨false, true, true, true⟩ = .offen := by decide

/-- Beispiel: Eine Gemeinde, die am 1. Jänner 1950 gegründet wurde, besteht am Inkrafttreten (20. Juli 1961). -/
example : paragraph3Bestand ⟨1961, 7, 20⟩ ⟨1950, 1, 1⟩ true = .ja := by decide

/-- Beispiel: Vor dem Inkrafttreten aufgelöst: `nein`. -/
example : paragraph3Bestand ⟨1961, 7, 20⟩ ⟨1950, 1, 1⟩ false = .nein := by decide

/-- Beispiel: Eine Gemeinde aus dem Jahr 1970 fällt nicht unter § 3 Abs 1. -/
example : paragraph3Bestand ⟨1961, 7, 20⟩ ⟨1970, 1, 1⟩ true = .nein := by decide

/-- Beispiel: Ohne Mitteilung der Kirchenleitung ist die Stellung offen. -/
example : paragraph7Kirchenleitung true none ⟨2021, 1, 1⟩ = .offen := by decide

example : paragraph7Kirchenleitung false (some ⟨2020, 1, 1⟩) ⟨2021, 1, 1⟩ = .nein := by decide

end AustrianLawLean.EvKircheG.Rechtspersoenlichkeit
