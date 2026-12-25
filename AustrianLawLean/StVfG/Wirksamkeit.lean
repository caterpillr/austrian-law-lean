import AustrianLawLean.StVfG.Errichtung
import AustrianLawLean.Grundlagen.DatumOrdnung
import AustrianLawLean.Grundlagen.Pflichtschablone

/-!
# Sterbeverfügung: Wirksamkeit und Erneuerung (§§ 8a, 10, 14 StVfG)

Fassung: RIS, Sterbeverfügungsgesetz (StVfG, Gesetzesnummer 20011782), geltende Fassung am 22. Dezember 2026, CC BY 4.0.
§ 8a (`NOR40279545`), § 10 (`NOR40279543`), § 14 (`NOR40279544`); Art 140 B-VG (`NOR40152548`). Zum Vergleich § 10 in der Stammfassung
(Fassung vom 1. Juni 2025, historisch, `NOR40240928`) und in der Fassung nach der Aufhebung durch den VfGH (Fassung vom
1. Juli 2026, historisch, `NOR40267600`).

Zitate:
* **§ 10 Abs 2 (geltend):** „Eine Sterbeverfügung verliert ihre Wirksamkeit, wenn sie die sterbewillige Person widerruft oder zu
  erkennen gibt, dass sie nicht mehr wirksam sein soll, sowie nach Ablauf eines Jahres nach ihrer Errichtung oder ihrer
  Erneuerung.“
* **§ 10 Abs 2 (Stammfassung, historisch):** „Eine Sterbeverfügung verliert ihre Wirksamkeit, wenn die sterbewillige Person sie
  widerruft oder zu erkennen gibt, dass sie nicht mehr wirksam sein soll, sowie nach Ablauf eines Jahres nach ihrer Errichtung.“
* **§ 10 Abs 2 (Fassung vom 1. Juli 2026, historisch):** „Eine Sterbeverfügung verliert ihre Wirksamkeit, wenn die sterbewillige
  Person sie widerruft oder zu erkennen gibt, dass sie nicht mehr wirksam sein soll.“
* **§ 8a Abs 1:** „Eine Sterbeverfügung kann wegen (drohenden) Ablaufs der Wirksamkeit oder nach Widerruf innerhalb von fünf
  Jahren ab ihrer Errichtung schriftlich erneuert werden. Dazu ist die Bestätigung einer ärztlichen Person nach § 8 Abs. 1
  dritter Satz notwendig, die nicht älter als ein Jahr ist. Eine mehrmalige Erneuerung ist zulässig.“
* **§ 8a Abs 2 (Auszug):** „Die Erneuerung hat entweder vor einer ärztlichen Person oder vor einer dokumentierenden Person zu
  erfolgen. […] Ist zum Zeitpunkt der Erneuerung noch eine Sterbeverfügung gültig, so ist auf dem Dokument mit der Erneuerung zu
  vermerken, dass diese erst mit Ablauf der Gültigkeitsdauer der bisherigen Sterbeverfügung gilt.“
* **§ 14 Abs 2 (Auszug):** „§ 8a und § 10 Abs. 2 und 3 gelten auch für Sterbeverfügungen, die vor dem Inkrafttreten der
  Sterbeverfügungsgesetz-Novelle 2026 errichtet wurden. Die Erneuerung von Sterbeverfügungen vor einer ärztlichen Person gemäß
  § 8a ist ab 1. Februar 2027 zulässig.“
* **Art 140 Abs 7 B-VG, zweiter und dritter Satz:** „Auf die vor der Aufhebung verwirklichten Tatbestände mit Ausnahme des
  Anlassfalles ist jedoch das Gesetz weiterhin anzuwenden, sofern der Verfassungsgerichtshof nicht in seinem aufhebenden
  Erkenntnis anderes ausspricht. Hat der Verfassungsgerichtshof in seinem aufhebenden Erkenntnis eine Frist gemäß Abs. 5 gesetzt,
  so ist das Gesetz auf alle bis zum Ablauf dieser Frist verwirklichten Tatbestände mit Ausnahme des Anlassfalles anzuwenden.“

## Rechtsprechung

* **VfGH 12. 12. 2024, G 229/2023 ua** (`ECLI:AT:VFGH:2024:G229.2023`, Rechtssatz `JFR_20241212_23G00229_01`): Aufhebung der
  Zeichen- und Wortfolge „, sowie nach Ablauf eines Jahres nach ihrer Errichtung“ in § 10 Abs 2 mit »Inkrafttreten dieser
  Aufhebung mit Ablauf des 31.05.2026«. Begründung: Es sei »nicht sachlich gerechtfertigt, dass die sterbewillige Person nach
  Ablauf der Wirksamkeitsdauer unter allen Umständen, dh auch unmittelbar nach dem Ende deren Wirksamkeit, (neuerlich) dasselbe
  Procedere (Aufklärung durch zwei Ärzte nach §7 StVfG und Errichtung einer Sterbeverfügung gemäß §8 StVfG) durchlaufen muss«; es
  stehe dem Gesetzgeber offen, »die Wirksamkeitsdauer einer Sterbeverfügung mit einem Jahr zu begrenzen; für diesen Fall darf
  aber der Gesetzgeber nicht verlangen, dass die sterbewillige Person sämtliche im Sterbeverfügungsgesetz vorgesehene Schritte
  neuerlich durchlaufen muss«. `vfgh_vorgabe_erneuerung` hält am
  Modell fest, dass die Neuregelung nach dem Ablauf keine neue Errichtung verlangt (ausgewiesen: folgt aus `pruefeErneuerung`).
  Eine Entscheidung zur Berechnung der Fristen wurde nicht gefunden.
* **§ 903 ABGB an einem freien Tag:** OGH RS0017550 (`ECLI:AT:OGH0002:1965:RS0017550`): »Die Bestimmung des § 903 letzter Satz ABGB
  ist ausdehnend auch auf Verjährungsfristen anzuwenden«. Für alle materiell-rechtlichen Fristen des Privatrechts wendet der OGH § 903
  Satz 3 ABGB und Art 5 EuFrÜb an (1 Ob 55/13i, 7 Ob 157/07z, Wortlaut in `Grundlagen.Fristende`), und Art 5 erfasst auch gesetzliche
  Fristen des Verwaltungsrechts. Das spricht dafür, dass auch die Fristen der §§ 8 und 8a StVfG auf den nächsten Werktag rücken; diese
  Übertragung ist eine Folgerung, keine Entscheidung zum StVfG. Dagegen steht das Beispiel der Materialien, das den Feiertag 6. 1. 2031
  schon als verspätet nennt. Darum bleibt das Ende an einem freien Tag hier `offen`.
* Abfragen: siehe `StVfG.Errichtung`.

## Materialien

ErläutRV 525 d.B. XXVIII. GP, ‚Zu Z 4 (§ 8a)‘, mit Beispiel: ‚Eine Sterbeverfügung wurde am 5. Jänner 2026 errichtet und gilt bis
zum Ablauf des 5. Jänner 2027.‘ Bei Erneuerung am 22. Dezember 2026 ist zu vermerken, ‚dass die Erneuerung erst ab 6. Jänner 2027
wirksam ist.‘ Zum Beginn des Jahres: ‚Die einjährige Gültigkeitsdauer der Erneuerung (siehe dazu § 10 Abs. 2) läuft hingegen
nicht mit der Wirksamkeit‘, sondern ab ‚dem Datum der Erneuerung‘. Zur Fünfjahresfrist: ‚Eine Erneuerung ist nur innerhalb eines
Zeitraumes von fünf Jahren ab Errichtung der Sterbeverfügung zulässig.‘ ‚Die Sterbeverfügung kann bis zum Ablauf des 5. Jänner 2031
erneuert werden.‘ ‚Wird die Sterbeverfügung am 4. Jänner 2031 noch – allenfalls sogar ein fünftes Mal – erneuert,‘ ‚ist sie bis
zum Ablauf des 4. Jänner 2032 wirksam.‘ Der Ausschussbericht (AB 567 d.B. XXVIII. GP, ‚Zu § 8a Abs. 1‘) stellt klar, ‚dass eine
Sterbeverfügung auch kurz vor dem Ablauf ihrer Wirksamkeit erneuert werden kann‘. Die Erläuterungen der Regierungsvorlage nennen
für die Erneuerung vor einer ärztlichen Person den 1. Jänner 2027; das kundgemachte Gesetz (RIS) nennt den 1. Februar 2027.
Das Modell folgt dem RIS. Zum Übergang (‚Zu Z 8 (§ 14)‘) nennen die Erläuterungen die Frage, ‚ob jene
Sterbeverfügungen, deren Wirksamkeit nach dem § 10 Abs. 2 aF erst nach dem 1.6.2026, aber noch vor dem Inkrafttreten der
Novelle abgelaufen wäre, nun unbeschränkt wirksam wären‘, und nennen ihn einen ‚Zweifelsfall‘. Sie räumen ihn für die Zeit ab
dem Inkrafttreten aus (die Frist gilt dann auch für ältere Verfügungen); für die Zeit davor entscheiden sie ihn nicht (siehe
Annahme 4). Die Materialien sind keine Rechtsquelle. Ihr Beispiel zur Fünfjahresfrist (‚Ab dem 6. Jänner 2031 ist
eine Erneuerung nicht mehr möglich‘) geht nicht darauf ein, dass der 5. Jänner 2031 ein Sonntag und der 6. Jänner ein Feiertag ist;
das Modell lässt den 6. und 7. Jänner 2031 deshalb offen (`erneuerung_freier_tag`), nach der Lesart ohne Verschiebung gilt das Beispiel der
Materialien. Volltexte gelesen auf parlament.gv.at am 22. 12. 2026.

## Befunde

* **Das Jahr der Erneuerung zählt ab ihrem Tag (`fruehe_erneuerung_nie_laenger`, `beispiel_materialien`):** Wortlaut „nach Ablauf
  eines Jahres nach […] ihrer Erneuerung“, so auch die Materialien; gelten beginnt die Erneuerung erst mit dem Ende der bisherigen
  Verfügung. Für jede Erneuerung bis zum letzten Tag gilt daher: Ihr letzter Tag liegt nie nach dem, den eine Erneuerung am letzten
  Tag ergäbe. Im Beispiel der Materialien endet die Erneuerung vom 22. 12. 2026 am 22. 12. 2027, 14 Tage vor dem 5. 1. 2028.
* **Lückenlos bei rechtzeitiger Erneuerung (`rechtzeitig_lueckenlos`):** Wird eine Sterbeverfügung einmal bis zum letzten Tag ihrer
  Wirksamkeit erneuert und sind die Fristen der Erneuerung eingehalten, ist sie (ohne Widerruf) an jedem Tag von der Errichtung bis
  zum Ende der Erneuerung wirksam, an dem die Novelle gilt. Eine Erneuerung am Tag nach dem Ablauf schließt noch an, die vom
  1. 3. 2027 nach einem Ablauf am 5. 1. 2027 nicht (beide in `spaete_erneuerung_luecke`).
* **Höchstens bis ein Jahr nach dem fünften Jahrestag (`hoechstens_sechs_jahre`):** Für jede fristgerechte Erneuerung endet ihre
  Wirksamkeit spätestens ein Jahr nach dem Tag gleicher Benennung fünf Jahre nach der Errichtung. Die an freien Tagen offenen
  Erneuerungen erfasst der Satz nicht.
* **Abgelehnte und offene Erneuerungen (`unmoegliche_erneuerungen`):** Eine Erneuerung zählt nur, wenn die Fristen eingehalten sind;
  eine nach fünf Jahren oder vor dem 30. 7. 2026 vorgenommene trägt nichts, eine an einem offenen Tag macht die Wirksamkeit offen.
* **Drei Fassungen im Jahr 2026 (`altverfuegung_uebergang`):** Eine am 29. 7. 2025 errichtete Verfügung war am 15. 6. 2026 wirksam
  und am 30. 7. 2026 nicht mehr, weil § 10 Abs 2 nach § 14 Abs 2 auch für vor der Novelle errichtete Verfügungen gilt; der 30. 7.
  2026 ist zugleich der Tag nach Ablauf eines Jahres. Eine am 30. 7. 2025 errichtete war an diesem Tag noch wirksam, am 31. 7. 2026
  nicht mehr. Die erste ist bis 29. 7. 2030 erneuerbar, am 30. 7. 2030 nicht mehr (fünf Jahre ab Errichtung).
* **Ein offenes Fenster von Juni bis 29. Juli 2026 (`aufhebung_grenze`):** Für Verfügungen, deren Jahr zwischen dem 1. 6. 2026 und
  dem 29. 7. 2026 endete, ist nach dem Ende dieses Jahres bis zum 29. 7. 2026 offen, ob sie noch wirksam waren (Annahme 4).
* **Die Vorgabe des VfGH (`vfgh_vorgabe_erneuerung`, ausgewiesen):** Innerhalb der fünf Jahre sind die Fristen mit einer gültigen,
  ab dem 30. 7. 2026 ausgestellten Bestätigung auch dann eingehalten, wenn die Wirksamkeit schon länger abgelaufen ist (vor einer
  ärztlichen Person ab dem 1. 2. 2027). § 1 Abs 2 und § 6 prüft der Satz nicht.
* **Ein freier Tag am Ende der Fünfjahresfrist (`erneuerung_freier_tag`):** Endet die Frist rechnerisch an einem Sonntag vor einem
  Feiertag, ist eine Erneuerung an den folgenden Tagen bis zum nächsten Werktag offen.

**Annahmen (Lesarten):** (1) ‚Nach Ablauf eines Jahres nach‘ dem Tag `t`: wirksam bis einschließlich zum Tag gleicher Benennung ein
Jahr später (`Datum.plusJahre`), wie im Beispiel der Materialien (‚gilt bis zum Ablauf des 5. Jänner 2027‘). (2) ‚Innerhalb von
fünf Jahren ab ihrer Errichtung‘ zählt ab der ursprünglichen Errichtung, nicht ab der letzten Erneuerung (so die Materialien;
§ 10 Abs 3 Satz 2 ordnet den Neubeginn nur für die zehnjährige Aufbewahrung an). (3) Ein Widerruf am Tag `w` beendet die
Wirksamkeit jeder Errichtung oder Erneuerung, die am Tag `w` oder davor vorgenommen wurde, ab dem Tag `w`; eine spätere Erneuerung
„nach Widerruf“ wirkt wieder. Ein Widerruf vor der Errichtung ist eine widersprüchliche Eingabe: `wirksamAm` gibt `offen`.
(4) Zwischen 1. 6. 2026 und 29. 7. 2026 galt § 10 Abs 2 ohne Jahresfrist. Eine Verfügung, deren Jahr schon mit Ablauf des
31. 5. 2026 oder früher endete, ist nicht wirksam (in beiden folgenden Lesarten). Endete ihr Jahr erst später, ist sie bis zu
seinem Ende wirksam (in beiden Lesarten). Für die Zeit danach bis zum 29. 7. 2026 kommt es nach Art 140 Abs 7 B-VG darauf an, was
der ‚verwirklichte Tatbestand‘ ist: die Errichtung (vor dem Fristablauf; dann gilt das Gesetz mit der Jahresfrist weiter, die
Verfügung ist nicht wirksam) oder der Ablauf des Jahres (nach dem Fristablauf; dann gilt die Fassung ohne Frist, sie ist
wirksam). Das Modell entscheidet das nicht und gibt `offen`; der Anlassfall ist nicht modelliert. (5) Die Erneuerung ist nur ab
dem Inkrafttreten der Novelle möglich; jede Erneuerung führt Tag, Bestätigungstag und Stelle und wird mit `pruefeErneuerung`
geprüft: abgelehnt zählt nicht, offen macht offen. (6) Die Fünfjahresfrist und das Jahr der Bestätigung hängen an einer
Handlung (der Erneuerung): Endet eine davon an einem Samstag, Sonntag oder Feiertag, ist offen, ob das Ende auf den nächsten
Werktag rückt (`Errichtung.fristRechtzeitig`). Die Wirksamkeit selbst ist ein bloßer Zeitablauf und endet im Modell am rechnerischen
Tag (Lesart; Gegenlesart: § 903 ABGB oder Art 5 EuFrÜb rücken auch dieses Ende). (7) Vor dem 1. 1. 2022 (§ 14 Abs 1) gab es keine
Sterbeverfügung nach dem StVfG: Eine so frühe Errichtung ist nie wirksam.

## Nicht modelliert

* Der Inlandsbezug bei der Erneuerung (§ 1 Abs 2 gilt auch für sie): `pruefeErneuerung` prüft ihn nicht.
* Der Anlass der Erneuerung (§ 8a Abs 1: „wegen (drohenden) Ablaufs der Wirksamkeit oder nach Widerruf“): Ob ein Ablauf ‚droht‘, ist
  eine Wertung; `pruefeErneuerung` prüft nur die Fristen, auch eine Erneuerung einen Tag nach der Errichtung ist dort fristgerecht.
* Ob eine vor dem 30. 7. 2026 ausgestellte Bestätigung für eine Erneuerung genügt: § 14 Abs 2 lässt den neuen dritten Satz von § 8
  Abs 1 nur für später ausgestellte Bestätigungen gelten, die Erläuterungen sagen nur, ältere Bestätigungen sollen für die
  Errichtung weiter hinreichen. Das Modell gibt dafür `bestaetigungVorNovelleOffen` aus.
* Die Wertungen bei der Erneuerung (§ 6 Abs 1 und 2, Bestätigung der Entscheidungsfähigkeit), ihre Form und Dokumentation
  (§ 8a Abs 2 Satz 2 und 4, Abs 3 und 4).
* Die Aufbewahrung und Vernichtung der Abschrift (§ 10 Abs 3 bis 5) steht in `StVfG.Aufbewahrung`, die Abgabe des Präparats
  (§ 11) in `StVfG.Praeparat`, §§ 12 und 13 in `StVfG.Verbote`, das Register (§ 9) in `StVfG.Dokumentation`.
* `wirksamAm` beantwortet nur, ob die Verfügung nach Zeit, Widerruf und den Fristen ihrer Erneuerungen noch wirkt. Es setzt eine
  wirksame Errichtung voraus und prüft die Unwirksamkeit wegen strafrechtlich unzulässigen Inhalts nicht (§ 10 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8a, 10 Abs 2 (drei Fassungen), 14 StVfG, Art 140 Abs 7 B-VG, VfGH G 229/2023 | `fruehe_erneuerung_nie_laenger`, `rechtzeitig_lueckenlos`, `altverfuegung_uebergang`

namespace AustrianLawLean.StVfG.Wirksamkeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.DatumOrdnung
open AustrianLawLean.StVfG.Errichtung (bestaetigungGueltig inkrafttretenNovelle inkrafttretenGesetz fristRechtzeitig)

/-! ## Fassungen und Wirksamkeit -/

/-- § 10 Abs 2 in drei zeitlichen Fassungen. -/
inductive Fassung where
  /-- Stammfassung bis 31. 5. 2026: Wirksamkeit bis ein Jahr nach der Errichtung. -/
  | stammfassung
  /-- 1. 6. 2026 bis 29. 7. 2026: nach der Aufhebung durch den VfGH keine Jahresfrist. -/
  | nachAufhebung
  /-- Ab 30. 7. 2026 (Novelle 2026): ein Jahr nach der Errichtung oder Erneuerung. -/
  | novelle2026
  deriving DecidableEq, Repr

/-- Letzter Tag der Stammfassung (VfGH: »Inkrafttreten dieser Aufhebung mit Ablauf des 31.05.2026«). -/
def letzterTagStammfassung : Datum := ⟨2026, 5, 31⟩

/-- Die am Tag `d` geltende Fassung von § 10 Abs 2. -/
def fassungAm (d : Datum) : Fassung :=
  if Datum.le d letzterTagStammfassung then .stammfassung
  else if Datum.lt d inkrafttretenNovelle then .nachAufhebung
  else .novelle2026

/-- § 10 Abs 2: letzter Tag der Wirksamkeit nach einer Errichtung oder Erneuerung am Tag `t` (Annahme 1). -/
def jahresende (t : Datum) : Datum := Datum.plusJahre t 1

/-! ## Erneuerung (§ 8a) -/

/-- Ergebnis der Prüfung einer Erneuerung nach den Fristen des § 8a und § 14 Abs 2. Die Wertungen (§ 6 Abs 1 und 2) prüft das
    Modell nicht; `fristgerecht` heißt nur: Die Fristen sind eingehalten. -/
inductive ErneuerungsErgebnis where
  /-- § 8a Abs 1: „ab ihrer Errichtung“; der Tag der Erneuerung liegt vor der Errichtung. -/
  | vorErrichtung
  /-- Vor dem Inkrafttreten der Novelle gab es keine Erneuerung. -/
  | vorNovelle
  /-- § 8a Abs 1 erster Satz: mehr als fünf Jahre nach der Errichtung (Annahme 2). -/
  | fuenfJahreVerstrichen
  /-- § 8a Abs 1 zweiter Satz: Die ärztliche Bestätigung ist älter als ein Jahr (oder später ausgestellt). -/
  | bestaetigungUngueltig
  /-- § 14 Abs 2: Die Bestätigung wurde vor dem Inkrafttreten der Novelle ausgestellt; ob sie für eine Erneuerung genügt, entscheidet
      das Modell nicht (siehe ‚Nicht modelliert‘). -/
  | bestaetigungVorNovelleOffen
  /-- § 14 Abs 2 letzter Satz: vor einer ärztlichen Person erst ab 1. 2. 2027. -/
  | vorAerztlicherPersonNochNicht
  /-- Ob die Fünfjahresfrist oder das Jahr der Bestätigung noch läuft, ist offen (freier Tag am Ende; Annahme 6). -/
  | fristendeOffen
  /-- Die Fristen sind eingehalten. -/
  | fristgerecht
  deriving DecidableEq, Repr

/-- § 14 Abs 2 letzter Satz: ab diesem Tag ist die Erneuerung vor einer ärztlichen Person zulässig. -/
def erneuerungVorAerztinAb : Datum := ⟨2027, 2, 1⟩

/-- § 8a Abs 1 und 2, § 14 Abs 2: Prüfung einer Erneuerung am Tag `r` einer am Tag `e` errichteten Sterbeverfügung, mit einer
    Bestätigung vom Tag `b`, vor einer ärztlichen Person (`vorAerztlicherPerson`) oder vor einer dokumentierenden Person. -/
def pruefeErneuerung (e r b : Datum) (vorAerztlicherPerson : Bool) : ErneuerungsErgebnis :=
  if Datum.lt r inkrafttretenNovelle then .vorNovelle
  else if Datum.lt r e then .vorErrichtung
  else if fristRechtzeitig (Datum.plusJahre e 5) r = .nein then .fuenfJahreVerstrichen
  else if bestaetigungGueltig b r = .nein then .bestaetigungUngueltig
  else if vorAerztlicherPerson && Datum.lt r erneuerungVorAerztinAb then .vorAerztlicherPersonNochNicht
  else if Datum.lt b inkrafttretenNovelle then .bestaetigungVorNovelleOffen
  else if Wertung.und (fristRechtzeitig (Datum.plusJahre e 5) r) (bestaetigungGueltig b r) = .offen then .fristendeOffen
  else .fristgerecht

/-- Eine Erneuerung nach § 8a: Tag, Tag der ärztlichen Bestätigung und Stelle. -/
structure Erneuerung where
  /-- Tag der Erneuerung. -/
  tag : Datum
  /-- § 8a Abs 1: Tag der Ausstellung der ärztlichen Bestätigung. -/
  bestaetigung : Datum
  /-- § 8a Abs 2: vor einer ärztlichen Person (sonst vor einer dokumentierenden Person). -/
  vorAerztlicherPerson : Bool
  deriving DecidableEq, Repr

/-- Eine Sterbeverfügung mit ihren Erneuerungen und einem allfälligen Widerruf. -/
structure Sterbeverfuegung where
  /-- Tag der (ursprünglichen) Errichtung. -/
  errichtung : Datum
  /-- Erneuerungen nach § 8a; `wirksamAm` prüft jede mit `pruefeErneuerung`. -/
  erneuerungen : List Erneuerung
  /-- § 10 Abs 2: Tag eines Widerrufs, falls es einen gibt. -/
  widerruf : Option Datum
  deriving DecidableEq, Repr

/-- Eine Errichtung oder Erneuerung am Tag `s` deckt den Tag `d` (Annahmen 1 und 3): `d` liegt zwischen `s` und dem Jahresende, und
    kein Widerruf am Tag `s` oder danach und spätestens am Tag `d`. -/
def deckt (widerruf : Option Datum) (s d : Datum) : Bool :=
  Datum.le s d && Datum.le d (jahresende s) &&
    match widerruf with
    | some w => !(Datum.le s w && Datum.le w d)
    | none => true

/-- Trägt eine Erneuerung die Verfügung vom Tag `e`? `ja` nur bei eingehaltenen Fristen, `offen` wenn das Modell eine Frist oder
    die Bestätigung nicht entscheidet, sonst `nein` (Annahme 5). -/
def erneuerungTraegt (e : Datum) (n : Erneuerung) : Wertung :=
  match pruefeErneuerung e n.tag n.bestaetigung n.vorAerztlicherPerson with
  | .fristgerecht => .ja
  | .fristendeOffen => .offen
  | .bestaetigungVorNovelleOffen => .offen
  | _ => .nein

/-- § 10 Abs 2 in der am Tag `d` geltenden Fassung: Ist die Sterbeverfügung am Tag `d` wirksam?
    Vor dem 1. 1. 2022 errichtet: `nein`; Widerruf vor der Errichtung: `offen` (widersprüchliche Eingabe).
    Stammfassung: nur das Jahr nach der Errichtung (Erneuerungen gab es nicht). Nach der Aufhebung: ab der Errichtung bis zum
    Widerruf; endete das Jahr mit Ablauf des 31. 5. 2026 oder früher `nein`, bis zum Ende eines späteren Jahres `ja`, danach
    `offen` (Annahme 4, Art 140 Abs 7 B-VG). Novelle 2026: das Jahr nach der Errichtung oder nach einer tragenden Erneuerung
    (§ 14 Abs 2: auch für vorher errichtete Verfügungen). -/
def wirksamAm (sv : Sterbeverfuegung) (d : Datum) : Wertung :=
  if Datum.lt sv.errichtung inkrafttretenGesetz then .nein
  else if sv.widerruf.any (fun w => Datum.lt w sv.errichtung) then .offen
  else
    match fassungAm d with
    | .stammfassung => if deckt sv.widerruf sv.errichtung d then .ja else .nein
    | .nachAufhebung =>
        if Datum.le sv.errichtung d && Datum.lt letzterTagStammfassung (jahresende sv.errichtung) &&
            !(sv.widerruf.any (fun w => Datum.le w d)) then
          if Datum.le d (jahresende sv.errichtung) then .ja else .offen
        else .nein
    | .novelle2026 =>
        sv.erneuerungen.foldr
          (fun n acc => Wertung.oder (Wertung.und (erneuerungTraegt sv.errichtung n)
            (if deckt sv.widerruf n.tag d then .ja else .nein)) acc)
          (if deckt sv.widerruf sv.errichtung d then .ja else .nein)

/-- Annahme 2: Eine fristgerechte Erneuerung liegt höchstens fünf Jahre (Tag gleicher Benennung) nach der Errichtung. -/
theorem fristgerecht_fuenf_jahre (e r b : Datum) (v : Bool) (h : pruefeErneuerung e r b v = .fristgerecht) :
    Datum.le r (Datum.plusJahre e 5) = true := by
  cases hle : Datum.le r (Datum.plusJahre e 5)
  · exfalso
    have h5 : fristRechtzeitig (Datum.plusJahre e 5) r ≠ .ja := by
      simp only [fristRechtzeitig, hle]
      split
      · contradiction
      · split <;> simp
    unfold pruefeErneuerung at h
    repeat (first | (split at h <;> try cases h) | cases h)
    cases h1 : fristRechtzeitig (Datum.plusJahre e 5) r <;> cases h2 : bestaetigungGueltig b r <;> simp_all [Wertung.und]
  · rfl

/-! ## Allgemeine Sätze -/

/-- § 8a Abs 2 mit § 10 Abs 2 (Annahme 1, Materialien): Eine Erneuerung am Tag `r`, solange die bisherige Wirksamkeit noch läuft
    (`r` liegt nicht nach `ende`), endet nie später als eine Erneuerung am letzten Tag `ende`. Dass sie echt früher endet, zeigt
    `beispiel_materialien` an einem Fall (am 29. Februar kann die Klemmregel beide Enden zusammenfallen lassen). -/
theorem fruehe_erneuerung_nie_laenger (r ende : Datum) (hr1 : 1 ≤ r.monat) (hr2 : r.monat ≤ 12)
    (he1 : 1 ≤ ende.monat) (he2 : ende.monat ≤ 12) (h : Datum.le r ende = true) :
    Datum.le (jahresende r) (jahresende ende) = true :=
  datum_plusJahre_eins_mono r ende hr1 hr2 he1 he2 h

/-- § 8a Abs 1 erster Satz (Annahme 2): Für jede fristgerechte Erneuerung einer am Tag `e` errichteten Sterbeverfügung endet ihre
    Wirksamkeit spätestens ein Jahr nach dem Tag gleicher Benennung fünf Jahre nach der Errichtung. -/
theorem hoechstens_sechs_jahre (e r b : Datum) (v : Bool) (hr1 : 1 ≤ r.monat) (hr2 : r.monat ≤ 12)
    (h : pruefeErneuerung e r b v = .fristgerecht) :
    Datum.le (jahresende r) (jahresende (Datum.plusJahre e 5)) = true := by
  have h5 := fristgerecht_fuenf_jahre e r b v h
  have hm : 1 ≤ (Datum.plusJahre e 5).monat ∧ (Datum.plusJahre e 5).monat ≤ 12 := by
    simp only [Datum.plusJahre, Datum.plusMonate]; omega
  exact datum_plusJahre_eins_mono r _ hr1 hr2 hm.1 hm.2 h5

/-- § 8a Abs 2 mit § 10 Abs 2 (Novelle): Wird eine Sterbeverfügung, errichtet am Tag `e`, am Tag `r` bis zu ihrem letzten Tag
    erneuert und sind die Fristen der Erneuerung eingehalten, ist sie ohne Widerruf an jedem Tag `d` von `e` bis zum Ende der
    Erneuerung wirksam, wenn an diesem Tag die Novelle gilt. -/
theorem rechtzeitig_lueckenlos (e r b d : Datum) (v : Bool) (hg : Datum.lt e inkrafttretenGesetz = false)
    (hf5 : pruefeErneuerung e r b v = .fristgerecht) (h2 : Datum.le r (jahresende e) = true)
    (hd1 : Datum.le e d = true) (hd2 : Datum.le d (jahresende r) = true) (hf : fassungAm d = .novelle2026) :
    wirksamAm ⟨e, [⟨r, b, v⟩], none⟩ d = .ja := by
  have ht : erneuerungTraegt e ⟨r, b, v⟩ = .ja := by simp [erneuerungTraegt, hf5]
  simp only [wirksamAm, hg, hf, Option.any_none, Bool.false_eq_true, ↓reduceIte, List.foldr_cons, List.foldr_nil, ht, deckt,
    Bool.and_true]
  cases hc : Datum.le d (jahresende e)
  · have hrd := Pflichtschablone.le_trans h2 (datum_le_total d (jahresende e) hc)
    simp [hrd, hd2, Wertung.und, Wertung.oder]
  · simp only [hd1, Bool.and_self, ↓reduceIte]
    split <;> rfl

/-- VfGH G 229/2023 (ausgewiesen: folgt aus `pruefeErneuerung`): Nach dem Ablauf der Wirksamkeit darf nicht unter allen Umständen das ganze Verfahren neu verlangt werden.
    Seit der Novelle: Liegt die Erneuerung zwischen Errichtung und Ende der fünf Jahre und ist eine ärztliche Bestätigung gültig, die
    ab dem 30. 7. 2026 ausgestellt wurde, ist sie (vor einer ärztlichen Person ab dem 1. 2. 2027) fristgerecht, gleich wie lange die Wirksamkeit schon abgelaufen ist; eine neue Aufklärung durch zwei
    ärztliche Personen ist nicht Eingabe der Prüfung. -/
theorem vfgh_vorgabe_erneuerung (e r b : Datum) (v : Bool) (hn : Datum.lt r inkrafttretenNovelle = false)
    (he : Datum.lt r e = false)
    (h5 : fristRechtzeitig (Datum.plusJahre e 5) r = .ja) (hb : bestaetigungGueltig b r = .ja)
    (hbn : Datum.lt b inkrafttretenNovelle = false) (hv : (v && Datum.lt r erneuerungVorAerztinAb) = false) :
    pruefeErneuerung e r b v = .fristgerecht := by
  simp [pruefeErneuerung, hn, he, h5, hb, hbn, hv, Wertung.und]

/-- Nicht-Leerheit von `vfgh_vorgabe_erneuerung`: zwei Jahre nach dem Ablauf, mit neuer Bestätigung. -/
example : pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2029, 3, 1⟩ ⟨2029, 2, 1⟩ true = .fristgerecht :=
  vfgh_vorgabe_erneuerung _ _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel)
    (by decide +kernel) (by decide +kernel)

/-- § 8a Abs 1 zweiter Satz: Eine erst nach dem Tag der Erneuerung ausgestellte Bestätigung trägt sie nicht. -/
theorem bestaetigung_nach_erneuerung :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 1, 6⟩ ⟨2027, 1, 7⟩ false = .bestaetigungUngueltig := by
  decide +kernel

/-! ## Grenzen und Beispiele -/

/-- § 10 Abs 2, Beispiel der Materialien: errichtet am 5. 1. 2026, wirksam bis einschließlich 5. 1. 2027, am 6. 1. 2027 nicht mehr.
    Mit einer Erneuerung am 22. 12. 2026 (vor einer dokumentierenden Person, Bestätigung vom 1. 12. 2026) ist sie am 6. 1. 2027
    wirksam, am 22. 12. 2027 noch, am 23. 12. 2027 nicht mehr. -/
theorem beispiel_materialien :
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 5⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2027, 1, 6⟩ = .nein ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 6⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 12, 22⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 12, 22⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 12, 23⟩ = .nein := by
  decide +kernel

/-- Nicht-Leerheit von `rechtzeitig_lueckenlos` und `fruehe_erneuerung_nie_laenger`: das Beispiel der Materialien erfüllt die
    Annahmen. -/
theorem lueckenlos_annahmen :
    Datum.lt ⟨2026, 1, 5⟩ inkrafttretenGesetz = false ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2026, 12, 22⟩ ⟨2026, 12, 1⟩ false = .fristgerecht ∧
    Datum.le ⟨2026, 1, 5⟩ ⟨2026, 12, 22⟩ = true ∧ Datum.le ⟨2026, 12, 22⟩ (jahresende ⟨2026, 1, 5⟩) = true ∧
    Datum.le ⟨2026, 1, 5⟩ ⟨2027, 6, 1⟩ = true ∧ Datum.le ⟨2027, 6, 1⟩ (jahresende ⟨2026, 12, 22⟩) = true ∧
    fassungAm ⟨2027, 6, 1⟩ = .novelle2026 := by
  decide +kernel

/-- Spätere Erneuerung einer am 5. 1. 2026 errichteten Verfügung: Am 6. 1. 2027, dem Tag nach dem Ablauf, schließt sie noch an; erst
    am 1. 3. 2027 erneuert, ist sie vom 6. 1. 2027 bis 28. 2. 2027 nicht wirksam, ab 1. 3. 2027 wieder. -/
theorem spaete_erneuerung_luecke :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2027, 1, 6⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 5⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2027, 1, 6⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 1, 6⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2027, 3, 1⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 2, 28⟩ = .nein ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2027, 3, 1⟩, ⟨2026, 12, 1⟩, false⟩], none⟩ ⟨2027, 3, 1⟩ = .ja := by
  decide +kernel

/-- Nur tragende Erneuerungen zählen: Eine „Erneuerung“ am 1. 1. 2040 (nach fünf Jahren) trägt am 1. 6. 2040 nichts; eine am
    1. 3. 2026 (vor der Novelle) lässt die am 1. 3. 2025 errichtete Verfügung am 1. 8. 2026 abgelaufen; eine am 6. 1. 2031 (Fristende
    an freien Tagen offen) macht die Wirksamkeit am 1. 6. 2031 offen, ohne sie ist die Antwort `nein`. -/
theorem unmoegliche_erneuerungen :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2040, 1, 1⟩, ⟨2039, 12, 1⟩, false⟩], none⟩ ⟨2040, 6, 1⟩ = .nein ∧
    wirksamAm ⟨⟨2025, 3, 1⟩, [⟨⟨2026, 3, 1⟩, ⟨2026, 3, 1⟩, false⟩], none⟩ ⟨2026, 8, 1⟩ = .nein ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2031, 1, 6⟩, ⟨2030, 12, 1⟩, false⟩], none⟩ ⟨2031, 6, 1⟩ = .offen ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [], none⟩ ⟨2031, 6, 1⟩ = .nein := by
  decide +kernel

/-- § 14 Abs 2: Eine vor dem 30. 7. 2026 ausgestellte Bestätigung macht die Erneuerung offen, keine ärztliche Person vor dem
    1. 2. 2027 trägt sie nicht. -/
theorem erneuerung_traegt_grenzen :
    erneuerungTraegt ⟨2026, 1, 5⟩ ⟨⟨2026, 7, 30⟩, ⟨2026, 7, 29⟩, false⟩ = .offen ∧
    erneuerungTraegt ⟨2026, 1, 5⟩ ⟨⟨2026, 7, 30⟩, ⟨2026, 7, 30⟩, false⟩ = .ja ∧
    erneuerungTraegt ⟨2026, 1, 5⟩ ⟨⟨2027, 1, 31⟩, ⟨2026, 12, 1⟩, true⟩ = .nein ∧
    erneuerungTraegt ⟨2026, 1, 5⟩ ⟨⟨2027, 2, 1⟩, ⟨2026, 12, 1⟩, true⟩ = .ja := by
  decide +kernel

/-- § 10 Abs 2: Widerruf am 1. 3. 2026 beendet die Wirksamkeit an diesem Tag; eine Erneuerung „nach Widerruf“ am 1. 9. 2026 macht
    sie wieder wirksam (Annahme 3). -/
theorem widerruf_und_erneuerung :
    wirksamAm ⟨⟨2026, 1, 5⟩, [], some ⟨2026, 3, 1⟩⟩ ⟨2026, 2, 28⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [], some ⟨2026, 3, 1⟩⟩ ⟨2026, 3, 1⟩ = .nein ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 9, 1⟩, ⟨2026, 8, 15⟩, false⟩], some ⟨2026, 3, 1⟩⟩ ⟨2026, 9, 1⟩ = .ja := by
  decide +kernel

/-- Annahme 3, Grenztage um den Erneuerungstag (1. 9. 2026): Ein Widerruf am selben Tag beendet auch die Erneuerung, einer am Tag
    davor nicht; einer am Tag danach beendet sie ab diesem Tag. -/
theorem widerruf_am_erneuerungstag :
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 9, 1⟩, ⟨2026, 8, 15⟩, false⟩], some ⟨2026, 9, 1⟩⟩ ⟨2026, 9, 1⟩ = .nein ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 9, 1⟩, ⟨2026, 8, 15⟩, false⟩], some ⟨2026, 8, 31⟩⟩ ⟨2026, 9, 1⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 9, 1⟩, ⟨2026, 8, 15⟩, false⟩], some ⟨2026, 9, 2⟩⟩ ⟨2026, 9, 1⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 1, 5⟩, [⟨⟨2026, 9, 1⟩, ⟨2026, 8, 15⟩, false⟩], some ⟨2026, 9, 2⟩⟩ ⟨2026, 9, 2⟩ = .nein := by
  decide +kernel

/-- § 14 Abs 1: Vor dem 1. 1. 2022 errichtet ist nie wirksam (31. 12. 2021 und 1. 1. 2022). Ein Widerruf vor der Errichtung ist
    widersprüchlich und gibt `offen`. -/
theorem vor_gesetz_und_widerruf_vor_errichtung :
    wirksamAm ⟨⟨2021, 12, 31⟩, [], none⟩ ⟨2022, 1, 1⟩ = .nein ∧
    wirksamAm ⟨⟨2022, 1, 1⟩, [], none⟩ ⟨2022, 1, 1⟩ = .ja ∧
    wirksamAm ⟨⟨2026, 3, 1⟩, [], some ⟨2026, 2, 28⟩⟩ ⟨2026, 3, 1⟩ = .offen ∧
    wirksamAm ⟨⟨2026, 3, 1⟩, [], some ⟨2026, 3, 1⟩⟩ ⟨2026, 3, 1⟩ = .nein := by
  decide +kernel

/-- § 10 Abs 2 in drei Fassungen, § 14 Abs 2: Eine am 29. 7. 2025 errichtete Verfügung war am 15. 6. 2026 und am 29. 7. 2026
    wirksam und am 30. 7. 2026 nicht mehr; eine am 30. 7. 2025 errichtete war am 30. 7. 2026 noch wirksam, am 31. 7. 2026 nicht
    mehr. Eine am 1. 3. 2025 errichtete war im Juni 2026 nicht wirksam (Annahme 4). Die erste ist bis 29. 7. 2030 erneuerbar, am
    30. 7. 2030 nicht mehr. -/
theorem altverfuegung_uebergang :
    wirksamAm ⟨⟨2025, 7, 29⟩, [], none⟩ ⟨2026, 6, 15⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 7, 29⟩, [], none⟩ ⟨2026, 7, 29⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 7, 29⟩, [], none⟩ ⟨2026, 7, 30⟩ = .nein ∧
    wirksamAm ⟨⟨2025, 7, 30⟩, [], none⟩ ⟨2026, 7, 30⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 7, 30⟩, [], none⟩ ⟨2026, 7, 31⟩ = .nein ∧
    wirksamAm ⟨⟨2025, 3, 1⟩, [], none⟩ ⟨2026, 6, 15⟩ = .nein ∧
    pruefeErneuerung ⟨2025, 7, 29⟩ ⟨2030, 7, 29⟩ ⟨2030, 7, 1⟩ false = .fristgerecht ∧
    pruefeErneuerung ⟨2025, 7, 29⟩ ⟨2030, 7, 30⟩ ⟨2030, 7, 1⟩ false = .fuenfJahreVerstrichen := by
  decide +kernel

/-- Annahme 4, Grenztage: Endete das Jahr mit Ablauf des 31. 5. 2026 (errichtet am 31. 5. 2025), war die Verfügung im Juni 2026
    nicht wirksam. Errichtet am 1. 6. 2025 ist sie bis 1. 6. 2026 wirksam, am 2. 6. und am 29. 7. 2026 offen, ab 30. 7. 2026 nicht
    mehr. Errichtet am 28. 7. 2025: am 29. 7. 2026 offen; errichtet am 29. 7. 2025: an diesem Tag noch im Jahr. -/
theorem aufhebung_grenze :
    wirksamAm ⟨⟨2025, 5, 31⟩, [], none⟩ ⟨2026, 5, 31⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 5, 31⟩, [], none⟩ ⟨2026, 6, 1⟩ = .nein ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], none⟩ ⟨2026, 6, 1⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], none⟩ ⟨2026, 6, 2⟩ = .offen ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], none⟩ ⟨2026, 7, 29⟩ = .offen ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], none⟩ ⟨2026, 7, 30⟩ = .nein ∧
    wirksamAm ⟨⟨2025, 7, 28⟩, [], none⟩ ⟨2026, 7, 29⟩ = .offen ∧
    wirksamAm ⟨⟨2025, 7, 29⟩, [], none⟩ ⟨2026, 7, 29⟩ = .ja := by
  decide +kernel

/-- Fassung nach der Aufhebung: Ein Tag vor der Errichtung ist nie wirksam, ein Widerruf beendet die Wirksamkeit auch dort. -/
theorem nach_aufhebung_grenzen :
    wirksamAm ⟨⟨2026, 7, 1⟩, [], none⟩ ⟨2026, 6, 30⟩ = .nein ∧
    wirksamAm ⟨⟨2026, 7, 1⟩, [], none⟩ ⟨2026, 7, 1⟩ = .ja ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], some ⟨2026, 6, 1⟩⟩ ⟨2026, 6, 1⟩ = .nein ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], some ⟨2026, 7, 2⟩⟩ ⟨2026, 7, 1⟩ = .offen ∧
    wirksamAm ⟨⟨2025, 6, 1⟩, [], some ⟨2026, 7, 2⟩⟩ ⟨2026, 7, 2⟩ = .nein := by
  decide +kernel

/-- Stammfassung: errichtet am 1. 3. 2025, am 1. 3. 2026 noch wirksam, am 2. 3. 2026 nicht mehr. -/
theorem stammfassung_grenze :
    wirksamAm ⟨⟨2025, 3, 1⟩, [], none⟩ ⟨2026, 3, 1⟩ = .ja ∧ wirksamAm ⟨⟨2025, 3, 1⟩, [], none⟩ ⟨2026, 3, 2⟩ = .nein := by
  decide +kernel

/-- Grenzen der Fassungen: 31. 5. 2026 Stammfassung, 1. 6. 2026 nach der Aufhebung, 29. 7. 2026 noch, 30. 7. 2026 Novelle. -/
theorem stvfg_fassung_grenzen :
    fassungAm ⟨2026, 5, 31⟩ = .stammfassung ∧ fassungAm ⟨2026, 6, 1⟩ = .nachAufhebung ∧
    fassungAm ⟨2026, 7, 29⟩ = .nachAufhebung ∧ fassungAm ⟨2026, 7, 30⟩ = .novelle2026 := by
  decide +kernel

/-- § 8a Abs 1, Beispiel der Materialien: errichtet am 5. 1. 2026, Erneuerung bis 5. 1. 2031 fristgerecht; die Erneuerung am
    4. 1. 2031 wirkt bis einschließlich 4. 1. 2032. -/
theorem erneuerung_fuenf_jahre_grenze :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 5⟩ ⟨2030, 12, 1⟩ false = .fristgerecht ∧
    jahresende ⟨2031, 1, 4⟩ = ⟨2032, 1, 4⟩ := by
  decide +kernel

/-- Annahme 6: Der 5. 1. 2031 ist ein Sonntag, der 6. 1. ein Feiertag. Eine Erneuerung am 6. oder 7. 1. 2031 ist offen, am
    8. 1. 2031 verspätet. -/
theorem erneuerung_freier_tag :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 6⟩ ⟨2030, 12, 1⟩ false = .fristendeOffen ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 7⟩ ⟨2030, 12, 1⟩ false = .fristendeOffen ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 8⟩ ⟨2030, 12, 1⟩ false = .fuenfJahreVerstrichen := by
  decide +kernel

/-- § 8a Abs 1 zweiter Satz, Grenze: Bestätigung vom 1. 12. 2026, Erneuerung am 1. 12. 2027 noch, am 2. 12. 2027 nicht mehr;
    § 14 Abs 2: vor einer ärztlichen Person am 31. 1. 2027 noch nicht, am 1. 2. 2027 schon; vor der Novelle keine Erneuerung; eine
    Bestätigung vom 29. 7. 2026 lässt das Modell offen, eine vom 30. 7. 2026 genügt. -/
theorem erneuerung_grenzen :
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 12, 1⟩ ⟨2026, 12, 1⟩ false = .fristgerecht ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 12, 2⟩ ⟨2026, 12, 1⟩ false = .bestaetigungUngueltig ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 1, 31⟩ ⟨2026, 12, 1⟩ true = .vorAerztlicherPersonNochNicht ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2027, 2, 1⟩ ⟨2026, 12, 1⟩ true = .fristgerecht ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2026, 7, 29⟩ ⟨2026, 7, 1⟩ false = .vorNovelle ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2026, 7, 30⟩ ⟨2026, 7, 29⟩ false = .bestaetigungVorNovelleOffen ∧
    pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2026, 7, 30⟩ ⟨2026, 7, 30⟩ false = .fristgerecht ∧
    pruefeErneuerung ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ false = .vorErrichtung := by
  decide +kernel

/-- Nicht-Leerheit von `hoechstens_sechs_jahre`: Die Erneuerung am 4. 1. 2031 ist fristgerecht. -/
theorem sechs_jahre_annahmen : pruefeErneuerung ⟨2026, 1, 5⟩ ⟨2031, 1, 4⟩ ⟨2030, 12, 1⟩ false = .fristgerecht := by
  decide +kernel

end AustrianLawLean.StVfG.Wirksamkeit
