import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Statut für die Landeshauptstadt Linz 1992 (Linz-Statut): Gemeinderat, Einberufung, Beschlussfähigkeit und Stadtsenat

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Statut für die Landeshauptstadt Linz 1992, Gesetzesnummer `10000341`, Abruf der in Kraft stehenden Fassung vom
2. Jänner 2027, CC BY 4.0.
Fassung: Gesetzesnummer `10000341`, § 8 (`LOO12004503`), § 15 (`LOO40019376`), § 18 (`LOO40012016`), § 28 (`LOO40005414`).

Zitate (wörtlich, Auszüge):

* **§ 8 Abs 1:** „Der Gemeinderat besteht aus 61 Mitgliedern.“
* **§ 15 Abs 1:** „… ist von der Abhaltung der Sitzung mindestens fünf Tage, in besonders dringenden Fällen 24 Stunden vorher, unter
  Bekanntgabe des Tages, der Stunde, des Ortes und der Tagesordnung der Sitzung zu verständigen.“
* **§ 15 Abs 3:** „Wenn dies von mindestens 15 Mitgliedern des Gemeinderates oder von der Landesregierung unter Angabe des Grundes
  schriftlich verlangt wird, ist der (die) Bürgermeister (Bürgermeisterin) verpflichtet, eine Sitzung so einzuberufen, daß sie innerhalb
  von zwei Wochen nach Einlangen des Antrages stattfinden kann.“
* **§ 18 Abs 1:** „Zur Beschlußfähigkeit des Gemeinderates ist, soweit das Gesetz nicht anderes bestimmt, die Anwesenheit von mindestens
  31 Mitgliedern des Gemeinderates einschließlich des (der) Vorsitzenden erforderlich.“
* **§ 18 Abs 2:** „Zu einem Beschluß des Gemeinderates ist, soweit das Gesetz nicht anderes bestimmt, die Zustimmung von mehr als der
  Hälfte der anwesenden Mitglieder des Gemeinderates erforderlich.“
* **§ 18 Abs 3:** „Zur Beschlußfassung über folgende Angelegenheiten ist die Anwesenheit von wenigstens 41 Mitgliedern des Gemeinderates
  und die Zustimmung von zwei Dritteln der Anwesenden erforderlich: 1. die Auflösung des Gemeinderates vor Ablauf der Funktionsperiode
  (§ 11 Abs. 2); …“
* **§ 18 Abs 4:** „Sind weniger als 41 Mitglieder des Gemeinderates anwesend, so ist neuerlich eine Sitzung einzuberufen, bei der für die
  Behandlung der im Abs. 3 Z 1 bis 7 aufgezählten Angelegenheiten die Bestimmung des Abs. 1 gilt.“
* **§ 28 Abs 1:** „Der Stadtsenat besteht aus dem (der) Bürgermeister (Bürgermeisterin), drei Vizebürgermeistern (Vizebürgermeisterinnen)
  und vier weiteren Mitgliedern, die den Titel „Stadtrat“ („Stadträtin“) führen.“ „Ein(e) direkt gewählte(r) Bürgermeister
  (Bürgermeisterin), der (die) einer Fraktion angehört, die nach Abs. 3 keinen Anspruch auf Vertretung im Stadtsenat hat, ist beratendes
  Mitglied des Stadtsenats; die Zahl der Stadträte (Stadträtinnen) erhöht sich in diesem Fall um eins.“

## Geltungsbeginn

Modelliert ist je Paragraph die heute geltende Fassung, mit ihrem Tag: § 8 seit 1. Februar 1992 (unverändert), § 15 ab 1. Jänner 2019,
§ 18 ab 1. April 2012, § 28 ab 1. März 2005. Die früheren Fassungen (etwa § 15 bis 31. Dezember 2018, Wortlaut nicht gelesen) sind nicht
geprüft: Für einen Stichtag vor dem Tag der modellierten Fassung antworten die Funktionen mit Stichtag mit `none` (`aufloesungW`, `beschlussfaehigW`, `vorlaufLinz` und `stadtsenatStimmberechtigt` prüfen kein Datum).

Übergangsrecht: Art. 6 der Novelle LGBl. Nr. 1/2012 setzt § 18 am 1. April 2012 in Kraft (gelesen). Art. 4 Abs 3 der Novelle
LGBl. Nr. 1/2005 bestimmt, dass Änderungen, die die Fraktionsgröße sowie die Bildung und Zusammensetzung von Ausschüssen betreffen,
erstmals nach den Wahlen 2009 gelten. Ob die Änderung des § 28 (Stadtsenat, Fassung 1. März 2005) eine dieser Stellen ist, ist nicht
geprüft: offen. Die Zahl acht (§ 28 Abs 1) gilt hier für die Fassung ab dem 1. März 2005.

Neueste Änderungen (Gesetzesblatt, nicht in der Gesamtfassung vom 2. Jänner 2027 enthalten): LGBl. Nr. 121/2026 (kundgemacht am
31. Dezember 2026, in Kraft mit Ablauf dieses Tages) ändert § 8 Abs 3 (Zitat „Oö. Kommunalwahlordnung“), setzt in § 15 Abs 5 neu die
Absage einer einberufenen Sitzung aus sachlich begründeten Fällen, ändert die Überschrift des § 15, setzt in § 18 Abs 3 Z 6 den Betrag
900.000 Euro (bisher 600.000) und in Z 7 2.250.000 Euro (bisher 1,500.000), und setzt in § 28 Abs 6 eine neuerliche Wahlsitzung binnen zwei
Wochen fest, wenn eine Wahlpartei keinen gültigen Wahlvorschlag einbringt. LGBl. Nr. 122/2026 (in Kraft am 1. Jänner 2027) hebt § 12 Abs 6 auf.
Die modellierten Stellen (§ 8 Abs 1, § 15 Abs 1 und 3, § 18 Abs 1 bis 4, § 28 Abs 1) sind davon nicht geändert; gelesen wurden die Punkte
der Novelle 121/2026 zu diesen Paragraphen und zu § 15 Abs 5 und § 28 Abs 6 im Wortlaut.

## Rechtsprechung

Titel-Abfrage nach dem Titel des Statuts (Vwgh, Lvwg ohne Treffer; Vfgh vier Treffer, davon einer zu § 64 des Statuts 1992
(KI-23/97, Kompetenzkonflikt) und drei zu älteren Fassungen (1980); Justiz ein Treffer, OGH 8 ObA 47/20z, RS0133362, zu § 32 Abs 7 und § 34
Abs 2; die Wortsuche „Stadtsenat Linz“ (Vwgh) einen Treffer, VwGH 2003/12/0170 zu Art 5 Z 1 und der Geschäftseinteilung). Keine dieser
Entscheidungen betrifft die hier modellierten Stellen. Zu § 8, § 15, § 18 und § 28 keine Entscheidung gefunden (Stand 2. Jänner 2027).

## Spannungen

Keine.

## Befunde

* In der Fassung seit 1. April 2012 ist der Gemeinderat in Linz bei 31 von 61 Mitgliedern beschlussfähig; eine Auflösung vor Ablauf
  der Funktionsperiode braucht in der ersten Sitzung mindestens 41 Anwesende und zwei Drittel von ihnen, in der zweiten Sitzung nach
  § 18 Abs 4 schon 31 Anwesende (`aufloesung_erste_braucht_41`; das Beispiel zur zweiten Sitzung steht im Modul).
* Ist der direkt gewählte Bürgermeister nur deshalb beratend, weil seine Fraktion keinen Anspruch hat (§ 28 Abs 1), steigt die Zahl der
  Stadträte von vier auf fünf; es bleiben acht Stimmen (`stadtsenat_acht_stimmen`). Für den nachgewählten Bürgermeister nach
  § 27 Abs 4 gilt das nicht.
* Die Einberufung braucht mindestens fünf Tage Vorlauf; ein Vorlauf von 24 Stunden genügt nur in besonders dringenden Fällen
  (`vorlauf_linz_fuenf_tage`).

## Annahmen

* `anwesend` zählt den Vorsitzenden mit (§ 18 Abs 1 nennt ihn ausdrücklich).
* „Zustimmung von zwei Dritteln der Anwesenden“ (§ 18 Abs 3) wird als zwei Drittel der anwesenden Mitglieder gelesen, die zustimmen.
* Die Frist „mindestens fünf Tage“ (§ 15 Abs 1) wird als 120 Stunden vor Sitzungsbeginn gelesen (Lesart); das Modell rechnet nicht mit Kalendertagen,
  das Ende an einem freien Tag verschiebt es nicht.
* Die Stimmen des Stadtsenates sind die des Bürgermeisters (wenn stimmberechtigt), der drei Vizebürgermeister und der Stadträte; die
  Wahlzahl des § 28 Abs 3 (Verhältniswahl der Mandate) ist nicht gerechnet und wird als Eingabe geführt.
* In der zweiten Sitzung nach § 18 Abs 4 gilt für die Auflösung die Anwesenheit nach Abs 1 (31), die Zustimmung von zwei Dritteln
  bleibt (Lesart: Abs 4 ändert nur die Anwesenheit).

## Nicht modelliert

* § 27 Abs 4: Ein nachgewählter Bürgermeister kann beratendes Mitglied sein, obwohl seine Fraktion Anspruch auf Vertretung hat; dann
  kommt kein Stadtrat dazu, und die Zahl der Stimmen ist kleiner als acht. Nicht gebaut.
* Die Verordnung für Verkaufsstellen bestimmter Art (20000351) ist nicht gelesen.

* § 8 Abs 2 und 3 (Titel, Wahl nach der Kommunalwahlordnung), § 9 bis § 14 (Fraktionen, Konstituierung, Gelöbnis, Funktionsperiode, Rechte,
  Pflichten, Erlöschen des Mandats); § 11 Abs 2 (jederzeitige Auflösung) wird nur als Bezug in § 18 Abs 3 Z 1 geführt.
* § 15 Abs 1a (Sitzungsplan): die Ausnahme betrifft nur den letzten Satz des Abs 1 (Zustellung); die Fünf-Tage-Frist gilt auch für Plansitzungen.
  § 15 Abs 2 (ungesetzliche Sitzung), § 15 Abs 4 (Vertreter der Landesregierung).
* § 16 (Öffentlichkeit), § 17 (Leitung), § 18 Abs 5 (Dringlichkeitsanträge mit 24 Stunden Frist) und § 18 Abs 3 Z 2 bis 7 (andere
  Angelegenheiten mit Wertgrenzen in Euro: nicht gerechnet, die Beträge sind nicht auf Aktualität geprüft).
* § 19 bis § 22 (Stimmrecht, Beiziehung, Niederschrift, Vollzug), § 23 bis § 27 (Bürgermeister), § 28 Abs 2 bis 5 (Wahl der Stadträte, Wahlzahl), § 29 bis § 36 (Stadtsenat im Einzelnen, Abberufung).
* @nicht-modelliert 10000341/p8/abs2: Titel „Gemeinderat“ (ohne Rechtsfolge).
* @nicht-modelliert 10000341/p8/abs3: Wahl nach der Kommunalwahlordnung (eigenes Wahlrecht; das Zitat ist seit LGBl 121/2026 „Oö. Kommunalwahlordnung“).
* Verordnungen zum Statut, die das Suchwort „Kassenkredit“ oder „Anhebung“ tragen (Oö. Kassenkredit-Anhebungsverordnung 2020, Nr. 20001114; Oö. Kassenkredit-Anhebungsverordnung-Linz 2025, 20001318; 2026, 20001383; 2027, 20001399) und die Haftungsobergrenzen-Verordnung 2018 (20001006): Kassenkredit und Haftungen nach § 58a und § 59 des Statuts, nicht gelesen, nicht mit den Sitzungsregeln verbunden.
* @nicht-modelliert 10000341/p15/abs1a: Sitzungsplan; nur der letzte Satz des Abs 1 (Zustellung) entfällt, die Frist bleibt.
* @nicht-modelliert 10000341/p15/abs2: ungesetzliche Sitzung, Tatbestand ohne Frist.
* @nicht-modelliert 10000341/p15/abs4: Vertreter der Landesregierung bei Sitzungen auf deren Verlangen (Personenfrage).
* @nicht-modelliert 10000341/p18/abs5: Dringlichkeitsanträge (Begründung, 24-Stunden-Frist ohne Tage des fehlenden Dienstbetriebs).
* @nicht-modelliert 10000341/p18/abs3/z2: Anträge auf gleichzeitige Gemeinderatswahl (§ 11 Abs 3), Wertung ohne Zahl.
* @nicht-modelliert 10000341/p18/abs3/z3: Bestellung von Verwaltungsausschüssen (§ 40 Abs 1): Gegenstand mit Zweidrittelmehrheit, keine eigene Zahl.
* @nicht-modelliert 10000341/p18/abs3/z4: Geschäftsordnungen (§ 42): Gegenstand mit Zweidrittelmehrheit, keine eigene Zahl.
* @nicht-modelliert 10000341/p18/abs3/z5: Anträge auf Änderung des Statutes: Gegenstand mit Zweidrittelmehrheit, keine eigene Zahl.
* @nicht-modelliert 10000341/p18/abs3/s1/satz1: Anmerkung des RIS zu den Novellen.
* @nicht-modelliert 10000341/p18/abs3/s1/satz2: Anmerkung des RIS zu den Novellen.
* @nicht-modelliert 10000341/p18/abs3/z6: Veräußerung unbeweglicher Sachen über 600.000 Euro in der Gesamtfassung; seit 1. Jänner 2027 über 900.000 Euro (LGBl 121/2026, Punkt 14). Betragsgrenze, nicht gerechnet.
* @nicht-modelliert 10000341/p18/abs3/z7: Darlehen, Finanzgeschäfte und Haftungen über 1,500.000 Euro in der Gesamtfassung; seit 1. Jänner 2027 über 2.250.000 Euro (LGBl 121/2026, Punkt 14). Betragsgrenze, nicht gerechnet.
* Absage einer einberufenen Sitzung nach § 15 Abs 5 (neu seit 1. Jänner 2027, LGBl 121/2026, Punkt 12): die Funktionen zur Einberufung rechnen die Frist bis zur Sitzung; ob eine Absage die Frist oder den Beschluss beeinflusst, ist nicht gerechnet.
* Wahlsitzung nach § 28 Abs 6 (neu, LGBl 121/2026, Punkt 21): neuerliche Sitzung binnen zwei Wochen, wenn eine Wahlpartei keinen gültigen Wahlvorschlag einbringt oder die Hälfte der Wahlberechtigten fehlt; betrifft die Besetzung, nicht die Zahl acht.
* @nicht-modelliert 10000341/p28/abs2: Wahl der Vizebürgermeister und Stadträte in der konstituierenden Sitzung, Verzicht auf das Gemeinderatsmandat (Personenfrage, Verfahren).
* @nicht-modelliert 10000341/p28/abs4: Wahl einzelner Vizebürgermeister oder Stadträte nach denselben Regeln (Verfahren; keine Zahl).
* Stimmrecht bei freier Stelle im Stadtsenat und beim Bürgermeister (§ 27 Abs 1a und 1b, § 36 Abs 1 in der Fassung LGBl 121/2026, Punkte 19 und 27;
  § 27 Abs 2 und 3 in Punkt 20, Nachbesetzung nach Fristen): nicht gerechnet; die Zahl acht gilt für die besetzten Stellen.
* @nicht-modelliert 10000341/p28/abs3: Verteilung der Stadtsenatsmandate nach Wahlzahl (Zählverfahren); nur die Zahl 8 und die
  Einschränkung durch den beratenden Bürgermeister sind modelliert.
* @nicht-modelliert 10000341/p28/abs5: Reihenfolge der Vertretung des Bürgermeisters (Bestimmung durch den Bürgermeister, Verfahren).
-/

-- Modultabelle: §§ 8 Abs 1, 15 Abs 1 und 3, 18 Abs 1 bis 4 und 28 Abs 1 Linz-Statut | `aufloesung_erste_braucht_41`, `vorlauf_linz_fuenf_tage`

namespace AustrianLawLean.OoeLinzStatut.Gemeinderat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Ausgang eines Beschlusses: angenommen, abgelehnt, unwirksam (ohne Beschlussfähigkeit), offen. -/
inductive Ausgang where
  | angenommen
  | abgelehnt
  | unwirksam
  | offen
  deriving DecidableEq, Repr

/-- Geltungsbeginn der Fassung des § 8 (RIS: `LOO12004503`, seit dem 1. Februar 1992). -/
def beginn8 : Datum := ⟨1992, 2, 1⟩

/-- Geltungsbeginn der Fassung des § 15 (RIS: `LOO40019376`). -/
def beginn15 : Datum := ⟨2019, 1, 1⟩

/-- Geltungsbeginn der Fassung des § 18 (RIS: `LOO40012016`). -/
def beginn18 : Datum := ⟨2012, 4, 1⟩

/-- Geltungsbeginn der Fassung des § 28 (RIS: `LOO40005414`). -/
def beginn28 : Datum := ⟨2005, 3, 1⟩

/-- Zahl der Mitglieder des Gemeinderates nach § 8 Abs 1 („besteht aus 61 Mitgliedern“).
    @key 10000341/p8/abs1 -/
def mitglieder : Nat := 61

/-- Zahl der Stadträte nach § 28 Abs 1: vier, und fünf, wenn der direkt gewählte Bürgermeister beratendes Mitglied ist (`bgmBeratend`,
Eingabe; gemeint ist der Fall des Satzes 3 in § 28 Abs 1: direkt gewählt und einer Fraktion ohne Anspruch angehörend). -/
def stadtraete (bgmBeratend : Bool) : Nat := if bgmBeratend then 5 else 4

/-- Stimmberechtigte Mitglieder des Stadtsenates nach § 28 Abs 1: der Bürgermeister (nur, wenn er nicht beratend ist), drei
Vizebürgermeister und die Stadträte.
    @key 10000341/p28/abs1 -/
def stadtsenatStimmberechtigt (bgmBeratend : Bool) : Nat :=
  (if bgmBeratend then 0 else 1) + 3 + stadtraete bgmBeratend

/-- Die Zahl der stimmberechtigten Stadtsenatsmitglieder mit Geltungsbeginn; davor `none`. -/
def stadtsenatStimmen (stichtag : Datum) (bgmBeratend : Bool) : Option Nat :=
  seit beginn28 stichtag (stadtsenatStimmberechtigt bgmBeratend)

/-- Ausgewiesen (entfaltet nur die Definition): acht stimmberechtigte Mitglieder, ob der Bürgermeister stimmt oder nach § 28 Abs 1 nur
beratend ist, weil seine Fraktion keinen Anspruch hat. -/
theorem stadtsenat_acht_stimmen : stadtsenatStimmberechtigt false = 8 ∧ stadtsenatStimmberechtigt true = 8 := by
  decide +kernel

/-- Der Bürgermeister ist beratend: ein Stadtrat mehr, aber kein Stimmrecht des Bürgermeisters; die Zahl bleibt acht. -/
example : stadtraete true = stadtraete false + 1 := by decide +kernel

/-- Vorlauf der Einberufung nach § 15 Abs 1 in Stunden: mindestens 120 Stunden (fünf Tage) genügen immer, weniger als 24 nie;
dazwischen nur in besonders dringenden Fällen (`dringend`, Wertung). -/
def vorlaufLinz (dringend : Wertung) (stunden : Nat) : Wertung :=
  if stunden < 24 then .nein else if 120 ≤ stunden then .ja else dringend

/-- Vorlauf der Einberufung mit Geltungsbeginn; davor `none`. Auch eine Sitzung im Sitzungsplan (§ 15 Abs 1a) hat dieselbe Frist:
die Ausnahme des Abs 1a betrifft nur den letzten Satz des Abs 1 (Zustellung nach dem Zustellgesetz).
    @key 10000341/p15/abs1 -/
def einberufungVorlauf (stichtag : Datum) (dringend : Wertung) (stunden : Nat) : Option Wertung :=
  seit beginn15 stichtag (vorlaufLinz dringend stunden)

/-- Beispiel: fünf Tage genügen, vier nicht, in dringenden Fällen auch 24 Stunden. -/
theorem vorlauf_linz_fuenf_tage : vorlaufLinz .nein 120 = .ja ∧ vorlaufLinz .nein 119 = .nein ∧
    vorlaufLinz .ja 24 = .ja ∧ vorlaufLinz .nein 23 = .nein := by
  decide +kernel

/-- Verlangen auf Sitzung nach § 15 Abs 3: mindestens 15 Mitglieder oder die Landesregierung, schriftlich mit Grund (`formgerecht`);
die Sitzung muss innerhalb von zwei Wochen nach Einlangen stattfinden können (Lesart: der Sitzungstag liegt innerhalb der 14 Tage).
Ohne Form antwortet die Funktion `offen`, ebenso bei mehr Verlangenden als Mitglieder und ohne Verlangen von 15 Mitgliedern oder der
Landesregierung: Dann entsteht keine Pflicht aus § 15 Abs 3, und über die Rechtzeitigkeit ist nichts zu sagen.
    @key 10000341/p15/abs3 -/
def sitzungAufVerlangen (stichtag einlangen sitzung : Datum) (verlangende : Nat) (landesregierung formgerecht : Bool) :
    Option Wertung :=
  seit beginn15 stichtag
    (if formgerecht && verlangende ≤ mitglieder then
       (if decide (15 ≤ verlangende) || landesregierung then binnenTagen einlangen sitzung 14 else .offen)
     else .offen)

/-- Beschlussfähigkeit nach § 18 Abs 1: mindestens 31 Mitglieder einschließlich des Vorsitzenden. `andersBestimmt` nennt den Vorbehalt
„soweit das Gesetz nicht anderes bestimmt“: dann antwortet die Funktion `offen`.
    @key 10000341/p18/abs1 -/
def beschlussfaehigW (andersBestimmt : Bool) (anwesend : Nat) : Wertung :=
  if andersBestimmt then .offen else pruefeZahl anwesend mitglieder (decide (31 ≤ anwesend))

/-- Beschlussfähigkeit mit Geltungsbeginn; davor `none`. -/
def beschlussfaehig (stichtag : Datum) (andersBestimmt : Bool) (anwesend : Nat) : Option Wertung :=
  seit beginn18 stichtag (beschlussfaehigW andersBestimmt anwesend)

/-- Beispiel: 30 Anwesende sind nicht beschlussfähig, 31 sind es. -/
example : beschlussfaehigW false 30 = .nein ∧ beschlussfaehigW false 31 = .ja := by decide +kernel

/-- Ausgang eines Beschlusses des Gemeinderates nach § 18 Abs 2: ohne Beschlussfähigkeit `unwirksam`, sonst mehr als die Hälfte der
anwesenden Mitglieder stimmt zu (`einfacheMehrheit`, Gleichstand abgelehnt). Mehr Anwesende als Mitglieder: `offen`. Der Vorbehalt
„soweit das Gesetz nicht anderes bestimmt“ (§ 18 Abs 2) ist nicht als Eingabe geführt; die Funktion gilt nur, wenn kein anderes Quorum gilt.
    @key 10000341/p18/abs2 -/
def beschluss (stichtag : Datum) (beschlussfaehigkeit : Wertung) (ja anwesend : Nat) : Option Ausgang :=
  seit beginn18 stichtag
    (if mitglieder < anwesend then .offen else match beschlussfaehigkeit with
      | .ja =>
        match einfacheMehrheit ja anwesend with
        | .angenommen => .angenommen
        | .abgelehnt => .abgelehnt
        | .offen => .offen
      | .nein => .unwirksam
      | .offen => .offen)

/-- Auflösung des Gemeinderates vor Ablauf der Funktionsperiode nach § 18 Abs 3 Z 1 und Abs 4. Erste Sitzung (`zweiteSitzung = false`):
mindestens 41 Anwesende und zwei Drittel der Anwesenden stimmen zu; fehlt eines, ist in dieser Sitzung kein Beschluss gefasst (`nein`).
Zweite Sitzung nach Abs 4: mindestens 31 Anwesende (Abs 1) und zwei Drittel. Mehr Zustimmende als Anwesende oder mehr Anwesende als
Mitglieder: `offen`. Die Zustimmung bleibt in beiden Sitzungen zwei Drittel (Lesart, siehe Dateikopf).
    @key 10000341/p18/abs3/satz1
    @key 10000341/p18/abs3/z1
    @key 10000341/p18/abs4 -/
def aufloesungW (zweiteSitzung : Bool) (zustimmend anwesend : Nat) : Wertung :=
  if mitglieder < anwesend then .offen
  else pruefeZahl zustimmend anwesend
    ((decide (if zweiteSitzung then 31 ≤ anwesend else 41 ≤ anwesend)) && mindestensZweiDrittel zustimmend anwesend)

/-- Auflösung mit Geltungsbeginn; davor `none`. -/
def aufloesung (stichtag : Datum) (zweiteSitzung : Bool) (zustimmend anwesend : Nat) : Option Wertung :=
  seit beginn18 stichtag (aufloesungW zweiteSitzung zustimmend anwesend)

/-- Ein `ja` für die Auflösung in der ersten Sitzung setzt mindestens 41 Anwesende voraus (§ 18 Abs 3). -/
theorem aufloesung_erste_braucht_41 (z a : Nat) (h : aufloesungW false z a = .ja) : 41 ≤ a := by
  unfold aufloesungW pruefeZahl mindestensZweiDrittel at h
  by_cases h0 : mitglieder < a
  · simp [h0] at h
  simp only [h0, ↓reduceIte] at h
  by_cases h1 : a = 0 ∨ a < z
  · simp [h1] at h
  simp only [h1, ↓reduceIte] at h
  by_cases hc : 41 ≤ a
  · exact hc
  · simp [hc, Wertung.ofBool] at h

/-- Die Auflösung in der zweiten Sitzung nach § 18 Abs 4 braucht 31 Anwesende: 21 Zustimmende von 31 genügen (2 · 31 = 62 ≤ 3 · 21 = 63). -/
example : aufloesungW true 21 31 = .ja ∧ aufloesungW true 20 31 = .nein ∧ aufloesungW false 21 31 = .nein := by
  decide +kernel

/-- Beispiel: Vor dem 1. April 2012 (Geltungsbeginn der Fassung des § 18) gibt es keine Antwort. -/
example : aufloesung ⟨2012, 3, 31⟩ false 28 41 = none ∧ aufloesung ⟨2027, 1, 2⟩ false 28 41 = some .ja := by
  decide +kernel

/-- Beispiel: Stadtsenat ab 1. März 2005 mit beratendem Bürgermeister: acht stimmberechtigte Mitglieder. -/
example : stadtsenatStimmen ⟨2027, 1, 2⟩ true = some 8 ∧ stadtsenatStimmen ⟨2005, 2, 28⟩ false = none := by
  decide +kernel

/-- Beispiel: Verlangen von 15 Mitgliedern, Einlangen am Montag, dem 4. Jänner 2027: Sitzung bis Montag, dem 18. Jänner, rechtzeitig;
am 19. Jänner nicht. Ohne Form antwortet die Funktion `offen`. -/
example : sitzungAufVerlangen ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ 15 false true = some .ja ∧
    sitzungAufVerlangen ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ 15 false true = some .nein ∧
    sitzungAufVerlangen ⟨2019, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ 15 false false = some .offen := by
  decide +kernel

end AustrianLawLean.OoeLinzStatut.Gemeinderat
