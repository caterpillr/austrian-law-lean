import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Pflichtschulerhaltungsgesetz 2004: Schulerhaltungsbeiträge (§ 30, § 37)

Keine Rechtsauskunft. Siehe README.

Fassung: § 30 (`LST40031282`), § 37 (`LST40031288`), Gesetzesnummer `20000173` (Landesrecht Steiermark). Wortlaut aus dem RIS,
Stand 2026-12-30, beide in Kraft seit 5. Oktober 2023 (LGBl. Nr. 93/2023). Die früheren Fassungen (§ 30 ab
1. September 2006 bzw. 12. November 2004, § 37 ab 1. Jänner 2014 bzw. 2004) sind nicht modelliert: Die Funktionen mit
einem Stichtag geben vor dem 5. Oktober 2023 `none`.

Modelliert: § 30 Abs 2 (Kostenanteile je Sprengelart), § 30 Abs 3 (Verteilung im Verhältnis 20 : 20 : 60), § 37 Abs 1
(Vorschreibung bis 30. November; die Vorschreibung im Jahr `jahr` betrifft die Kosten des Jahres `jahr + 1`), § 37 Abs 2 (Abrechnung,
auch Graz), § 37 Abs 4 (zwei gleiche Teilbeträge).

Nicht modelliert: § 29 (Beitragspflicht der Gemeinden und Befreiung nach Sprengeländerung), § 30 Abs 4 (Sonderregel für Graz: Kopfquote aus
der Gesamtschülerzahl am 1. Oktober; nicht gerechnet), § 30 Abs 5 (Vereinbarungen: sie gehen den Abs 1 bis 4 vor; nicht gerechnet), § 31 bis § 34 (Schülerzahl, Finanzkraft, die
Kostenarten § 33 und § 34 selbst), § 36 (Länderübergreifende Schulen), § 37 Abs 5 nur als rechnerische Fristen (`stmk_ersatz_fristen`).

## Lesarten (nicht im Wortlaut entschieden)

* **Ende der Vorschreibung am 30. November.** § 37 Abs 1 sagt „bis 30. November“. Die Eingabe `endtagNichtSaSoFeiertag` heißt: Der
  30. November ist weder ein Samstag noch ein Sonntag noch ein Feiertag (der Samstag zählt hier mit, obwohl er ein Werktag sein kann).
  Ist er es doch, kann das Ende nach einer Verschiebungsregel später liegen, die der Text nicht nennt; bis zum 2. Dezember ist das
  Ergebnis dann `offen` (Lesart: höchstens zwei Tage, also Samstag auf Montag; fällt der 30. November auf einen Sonntag, reicht die
  Verschiebung nur bis 1. Dezember, was die Eingabe nicht unterscheidet), danach `nein`.
* **Keine Verschiebung der übrigen Termine.** `abrechnungsEnde`, `abrechnungsEndeGraz` und `teilbetragsFaelligkeiten` geben den im Text
  genannten bzw. rechnerischen Tag, auch wenn er auf einen Samstag oder Sonntag fällt (der 30. April 2028 ist ein Sonntag, der
  30. September 2028 ein Samstag). Ob er sich verschiebt, ist offen.
* **Abrechnung „vier Monate nach Ablauf des Kalenderjahres“.** Gerechnet wird vom 31. Dezember mit `Datum.plusMonate`; das
  ergibt den 30. April. Das ist eine Zählweise (Monatsklemme), keine Auskunft aus dem Wortlaut.
* **Mehrere Schulen einer Gemeinde (§ 30 Abs 3 Satz 2).** Die Finanzkraft geht nur mit dem eingeschulten Bevölkerungsteil ein. Das
  Modell rechnet mit den Eingaben `f` und `F`, die der Aufrufer schon entsprechend gekürzt übergibt; die Kürzung selbst ist nicht gerechnet.
* **Teilbeträge bei ungerader Summe.** § 37 Abs 4 verlangt „zwei gleiche“ Teilbeträge, sagt aber nichts über Rundung in
  Cent. Ist der Betrag ungerade, gibt das Modell `none` (keine Teilung ohne Rundungsregel).
* **Kostenanteile bei Pflichtsprengel mit Berechtigungsgemeinden.** § 30 Abs 2 trennt Pflicht- und Berechtigungssprengel;
  das Modell rechnet die Gemeinde nach der Art ihres Sprengels, nicht nach ihrem Anteil an der Schülerzahl.

## Geltungsbeginn

Fassung ab 5. Oktober 2023 (LGBl. Nr. 93/2023). `inFassung` und die `…Am`-Funktionen geben vor diesem Tag `none`.

## Befunde

* **Die Gewichtung 20 : 20 : 60 ist eine Summe von drei Anteilen.** Eine Gemeinde mit der ganzen Finanzkraft und ohne
  Schüler oder Bevölkerung trägt nach dem Modell 60 Prozent (`gewichteterZaehler`, Beispiel `beispiel_nur_finanzkraft`).
* **Die Infrastrukturkosten gehen nur zur Hälfte in den Berechtigungssprengel.** Die sonstigen Schulerhaltungskosten gehen
  dort zur Gänze (§ 30 Abs 2 Z 2). Das Modell führt beide Sätze getrennt (`infrastrukturAnteilProzent`).
* **Die Vorschreibung ist bis zum 30. November, die Abrechnung nach dem Jahr.** Beides sind Termine; die Folgen einer Versäumung regelt der Text
  nicht und das Modell ebenso wenig.

## Rechtsprechung

Die Normsuche nach dem Gesetz beim VwGH (‚PSchErhG Stmk 2004‘, 30. Dezember 2026) ergab 66 Dokumente; gelesen sind nur einzelne
Entscheidungen daraus.

* VwGH 28. Februar 2013, 2010/10/0208 (ECLI:AT:VWGH:2013:2010100208.X00, zur damals geltenden Fassung): An die Überschreitung des in
  § 37 Abs 2 genannten Abrechnungstermins knüpft das Gesetz keine Rechtsfolge; die verspätete Abrechnung ist deshalb nicht rechtswidrig.
  `abrechnungsEnde` ist also nur der im Gesetz genannte Termin, keine Ausschlussfrist.
* VwGH 23. Jänner 2013, 2009/10/0250 (ECLI:AT:VWGH:2013:2009100250.X00, zur damals geltenden Fassung): Wann die Gemeinde für den Beitrag
  Vorsorge treffen konnte, ist für die Rechtmäßigkeit der Vorschreibung nach § 37 Abs 1 ohne Belang.

Ob eine Vorschreibung nach dem 30. November (§ 37 Abs 1) noch wirksam ist, entscheidet keine der gelesenen Stellen.
`vorschreibungRechtzeitig` sagt deshalb nur, ob der Termin gewahrt ist, nichts über die Wirksamkeit.

-/

-- Modultabelle: §§ 30, 37 StPEG 2004 (Kostenanteile, Verteilung 20 : 20 : 60, Vorschreibung und Abrechnung) | `vorschreibung_grenze`, `teilbetraege_mit_beschwerde`

namespace AustrianLawLean.StmkPflSchErhG.Beitraege

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung von § 30 und § 37 (LGBl. Nr. 93/2023, 5. Oktober 2023). -/
def fassungBeginn : Datum := ⟨2023, 10, 5⟩

/-- Gilt die modellierte Fassung am Stichtag? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Die Art des Sprengels, in dem eine Gemeinde eingeschult ist (§ 30 Abs 1). -/
inductive Sprengelart where
  | pflicht
  | berechtigung
  deriving DecidableEq, Repr

/-- Kostenanteil für die Schulinfrastrukturvorhaben (§ 33) in Prozent: Pflichtsprengel zur Gänze (§ 30 Abs 2 Z 1),
Berechtigungssprengel zur Hälfte (Z 2). -/
def infrastrukturAnteilProzent : Sprengelart → Nat
  | .pflicht => 100
  | .berechtigung => 50

/-- Kostenanteil für die sonstigen Schulerhaltungskosten (§ 34) in Prozent: in beiden Sprengelarten zur Gänze (§ 30 Abs 2 Z 1 und Z 2). -/
def sonstigeAnteilProzent : Sprengelart → Nat
  | .pflicht => 100
  | .berechtigung => 100

/-- Zähler des Anteils einer eingeschulten Gemeinde nach § 30 Abs 3: Schülerzahl `s` der Gemeinde von `S`, Wohnbevölkerung
`w` von `W`, Finanzkraft `f` von `F` (alle eingeschulten Gemeinden), gewichtet 20 : 20 : 60. Der Anteil ist
`gewichteterZaehler / gewichteterNenner` (ganzzahlige Kreuzmultiplikation, keine Rundung). -/
def gewichteterZaehler (s w f S W F : Nat) : Nat :=
  20 * s * W * F + 20 * w * S * F + 60 * f * S * W

/-- Nenner zu `gewichteterZaehler`: 100 mal das Produkt der drei Summen. -/
def gewichteterNenner (S W F : Nat) : Nat := 100 * S * W * F

/-- § 37 Abs 1: die Schulerhalter schreiben bis 30. November jeden Jahres für das folgende Kalenderjahr vor. Das Ende ist
der 30. November des Jahres `jahr` (der Vorschreibung; die Kosten betreffen das Jahr `jahr + 1`). -/
def vorschreibungsEnde (jahr : Nat) : Datum := ⟨jahr, 11, 30⟩

/-- Ist eine Vorschreibung am Tag `tag` im Jahr `jahr` rechtzeitig? Bis 30. November `ja`. Danach: ist der 30. November ein Samstag,
Sonntag oder Feiertag (`endtagNichtSaSoFeiertag = false`), bis zum 2. Dezember `offen` (Lesart: Verschiebung um höchstens zwei Tage), sonst `nein`. Die Antwort betrifft nur den Termin, nicht die Wirksamkeit einer späteren Vorschreibung.
    @key p37/abs1 -/
def vorschreibungRechtzeitig (jahr : Nat) (endtagNichtSaSoFeiertag : Bool) (tag : Datum) : Wertung.Wertung :=
  if Datum.le tag (vorschreibungsEnde jahr) then .ja
  else if !endtagNichtSaSoFeiertag && Datum.le tag ⟨jahr, 12, 2⟩ then .offen
  else .nein

/-- § 37 Abs 2 Satz 1: Abrechnung spätestens vier Monate nach Ablauf des Kalenderjahres (Rechnung vom 31. Dezember; Monatsklemme).
    @key p37/abs2/satz1 -/
def abrechnungsEnde (jahr : Nat) : Datum := Datum.plusMonate ⟨jahr, 12, 31⟩ 4

/-- § 37 Abs 2 Satz 2: für die Landeshauptstadt Graz bis zum Ende des auf den Abrechnungszeitraum folgenden Jahres.
    @key p37/abs2/satz2 -/
def abrechnungsEndeGraz (jahr : Nat) : Datum := ⟨jahr + 1, 12, 31⟩

/-- § 37 Abs 4: zwei gleiche Teilbeträge, je am 31. März und 30. September fällig, wenn keine Beschwerde erhoben wurde.
`none`, wenn eine Beschwerde erhoben wurde (dann gilt Abs 4 nicht) oder wenn der Betrag nicht in zwei gleiche
ganze Cent teilbar ist (der Text regelt keine Rundung).
    @key p37/abs4 -/
def teilbetraege (keineBeschwerde : Bool) (betragCent : Nat) : Option (Nat × Nat) :=
  if !keineBeschwerde then none
  else if betragCent % 2 = 0 then some (betragCent / 2, betragCent / 2)
  else none

/-- Die Fälligkeitstage der beiden Teilbeträge im Jahr `jahr` (§ 37 Abs 4).
    @key p37/abs4 -/
def teilbetragsFaelligkeiten (jahr : Nat) : Datum × Datum := (⟨jahr, 3, 31⟩, ⟨jahr, 9, 30⟩)

/-- § 37 Abs 5 Satz 1: Gehört das Land Steiermark zum Sprengel einer Pflichtschule eines anderen Bundeslandes und zahlt es
    Beiträge (`fremderSprengel`), schreibt die Landesregierung sie den Gemeinden innerhalb von drei Monaten nach der Zahlung
    (`bezahlt`) vor. Rechnerisches Ende; eine Verschiebung an freien Tagen ist nicht gerechnet. Ohne diese Voraussetzung: `none`.
    @key p37/abs5/satz1 -/
def ersatzVorschreibungsEnde (fremderSprengel : Bool) (bezahlt : Datum) : Option Datum :=
  if fremderSprengel then some (Datum.plusMonate bezahlt 3) else none

/-- § 37 Abs 5 Satz 2: Die Gemeinde zahlt innerhalb eines Monates nach der Vorschreibung (rechnerisches Ende).
    @key p37/abs5/satz2 -/
def ersatzZahlungsEnde (fremderSprengel : Bool) (vorgeschrieben : Datum) : Option Datum :=
  if fremderSprengel then some (Datum.plusMonate vorgeschrieben 1) else none

/-- Zahlung des Landes am 15. März 2027: Vorschreibung bis 15. Juni; wird am 31. Jänner 2027 vorgeschrieben, ist bis
    28. Februar zu zahlen; ohne fremden Sprengel keine dieser Fristen. -/
theorem stmk_ersatz_fristen :
    ersatzVorschreibungsEnde true ⟨2027, 3, 15⟩ = some ⟨2027, 6, 15⟩ ∧
    ersatzZahlungsEnde true ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ ∧
    ersatzVorschreibungsEnde false ⟨2027, 3, 15⟩ = none ∧ ersatzZahlungsEnde false ⟨2027, 1, 31⟩ = none := by
  decide

/-- Der Zähler des § 30 Abs 3 am Stichtag: vor dem 5. Oktober 2023 `none`. -/
def gewichteterZaehlerAm (stichtag : Datum) (s w f S W F : Nat) : Option Nat :=
  if inFassung stichtag then some (gewichteterZaehler s w f S W F) else none

/-! ## Sätze -/

/-- Beispiel: eine Gemeinde, die die ganze Finanzkraft hat, aber keine Schüler und keine Bevölkerung: 60 von 100. -/
theorem beispiel_nur_finanzkraft :
    gewichteterZaehler 0 0 5 3 4 5 = 60 * 5 * 3 * 4 ∧ gewichteterNenner 3 4 5 = 100 * 3 * 4 * 5 := by
  decide

/-- Beispiel: eine Gemeinde mit der ganzen Schülerzahl und der ganzen Bevölkerung, aber ohne Finanzkraft, trägt 40 von 100. -/
theorem beispiel_vierzig_von_hundert :
    gewichteterZaehler 1 1 0 1 1 1 * 100 = gewichteterNenner 1 1 1 * 40 := by
  decide

/-- Die Infrastrukturkosten gehen im Berechtigungssprengel nur zur Hälfte (50 Prozent), im Pflichtsprengel zur Gänze. -/
theorem infrastruktur_berechtigung_halb :
    infrastrukturAnteilProzent .berechtigung = 50 ∧ infrastrukturAnteilProzent .pflicht = 100 := by
  decide

/-- Ausgewiesen (Entfaltung): die sonstigen Schulerhaltungskosten gehen in beiden Sprengelarten zur Gänze. -/
theorem sonstige_kosten_zur_gaenze :
    sonstigeAnteilProzent .berechtigung = 100 ∧ sonstigeAnteilProzent .pflicht = 100 := by
  decide

/-- Am 30. November ist die Vorschreibung rechtzeitig. Ist der 30. November kein Samstag, Sonntag oder Feiertag, ist der 1. Dezember
`nein`, sonst `offen`. -/
theorem vorschreibung_grenze :
    vorschreibungRechtzeitig 2027 true ⟨2027, 11, 30⟩ = .ja ∧ vorschreibungRechtzeitig 2027 true ⟨2027, 12, 1⟩ = .nein ∧
      vorschreibungRechtzeitig 2027 false ⟨2027, 12, 1⟩ = .offen := by
  decide

/-- Die Abrechnungsfrist für das Jahr 2027: vier Monate nach dem 31. Dezember 2027 ist der 30. April 2028 (Monatsklemme). -/
theorem abrechnungsEnde_beispiel_2027 :
    abrechnungsEnde 2027 = ⟨2028, 4, 30⟩ ∧ abrechnungsEndeGraz 2027 = ⟨2028, 12, 31⟩ := by
  decide

/-- Ein Betrag von 1000 Cent teilt sich in zwei Teilbeträge von 500 Cent; 1001 Cent ergibt keine gleichen Teilbeträge. -/
theorem teilbetraege_beispiel :
    teilbetraege true 1000 = some (500, 500) ∧ teilbetraege true 1001 = none := by
  decide

/-- Ausgewiesen (Entfaltung): Wurde Beschwerde erhoben, gibt es keine Teilbeträge nach Abs 4. Der Betrag bleibt mit Bescheid
vorgeschrieben; nur die Fälligkeitsregel des Abs 4 gilt dann nicht. -/
theorem teilbetraege_mit_beschwerde (betrag : Nat) : teilbetraege false betrag = none := by
  simp [teilbetraege]

/-- Vor dem Beginn der Fassung ist der Zähler nicht beurteilt. -/
theorem zaehler_vor_fassung :
    gewichteterZaehlerAm ⟨2023, 10, 4⟩ 1 1 0 1 1 1 = none := by
  decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p37/abs2/satz3: Feststellung des Ergebnisses mit Bescheid: Form ohne eigene Rechnung.
@nicht-modelliert p37/abs3: Entfallen.
@nicht-modelliert p37/abs5/satz3: Novellenvermerk, keine Bestimmung.
-/

end AustrianLawLean.StmkPflSchErhG.Beitraege
