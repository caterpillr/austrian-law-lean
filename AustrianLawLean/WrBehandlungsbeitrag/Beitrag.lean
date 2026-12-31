import AustrianLawLean.Grundlagen.Datum

/-!
# Wien: Behandlungsbeitrag für Patienten der allgemeinen Gebührenklasse (VO Gesetzesnummer 20000285)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `20000285`): § 1 (`LWI40005352`), § 2 (`LWI40005353`),
§ 3 (`LWI40005354`), § 4 (`LWI40005355`), jeweils seit 2002-01-01; § 5 und § 6 ohne Änderung. Die RIS-Übersicht nennt für
diese Fassung keine ältere Fassung. Die Verordnung von 1991 (LGBl. für Wien Nr. 19/1991), die § 6 Abs 2 außer Kraft setzt, ist
nicht gelesen. Vor dem 1. Jänner 2002 antworten die Funktionen `offen`.

**Was modelliert ist.** Der Behandlungsbeitrag pro Pflegetag für Patienten der allgemeinen Gebührenklasse, die ihren ordentlichen
Wohnsitz nicht in Wien haben: für sozialversicherte Patienten nach § 1 Abs 1 mit dem Abzug des Kostenbeitrags nach § 1 Abs 2
und dem Abzug nach § 4, für nicht sozialversicherte Patienten nach § 2. Die Umsatzsteuer nach § 3 kommt hinzu.

**Einheiten.** Beträge in Cent, die Umsatzsteuer in Zehntel-Cent (1 Cent = 10 Zehntel-Cent), damit alles ganzzahlig und exakt
bleibt. Der Text ordnet keine Rundung an: Ein Betrag, der nicht in ganzen Zehntel-Cent aufgeht, ist nicht vorgesehen (hier
kommt jede Rechnung mit dem Faktor 11/10 auf ganze Zehntel-Cent, weil die Beträge in ganzen Cent vorliegen).

**Lesarten (nicht im Text entschieden).**
* Die Schwelle des § 4 gilt je Pflegetag: Der Text sagt „Pflegegebührenersätze“ ohne Zeitraum; das Modell nimmt den Tagesbetrag
  (Lesart).
* Der Abzug nach § 4 und der Kostenbeitrag nach § 1 Abs 2 werden vor der Umsatzsteuer abgezogen (Lesart: § 3 nennt „Beträgen
  gemäß §§ 1 und 2“, § 4 nennt „Beträge gemäß § 1 Abs 1“; der Text sagt nicht, in welcher Reihenfolge).
* Übersteigen Kostenbeitrag und Mehrbetrag zusammen den Beitrag, ist das Ergebnis `offen`: Der Text sagt nicht, was dann
  geschieht. Gehen sie genau auf, bleibt null.
* § 5 (Neuausfertigung der Zahlungsaufforderung) ist keine Rechnung und wird nicht gerechnet.
* Die Ausnahme der Gruppe 3 (§ 1 Abs 1 Z 3: auf Grund von Straftaten freiheitsbeschränkte Patienten der 8. Medizinischen
  Abteilung im Pavillon 23) ist die Tatsache `ausgenommenPavillon23`. Für sozialversicherte Patienten nennt dann keine Ziffer
  einen Betrag (`nichtGeregelt`). Ob die Ausnahme auch in den Verweis des § 2 Z 3 auf die „Krankenanstalten“ der Z 3
  mitgeht, ist nicht entschieden (`offen`).

**Was nicht modelliert ist.** Die Höhe des Kostenbeitrags nach § 46a Wr. KAG (eine Eingabe, nicht berechnet); die Zahl der Pflegetage
(eine Eingabe, nicht multipliziert); die Anstaltsgruppe ist eine Eingabe (Zuordnung der einzelnen Krankenanstalten zu den
Gruppen 1 bis 5 steht im Text). Wer in Wien wohnt oder nicht zur allgemeinen Gebührenklasse gehört, fällt nicht unter diese
Verordnung (`nichtGeregelt`).

## Rechtsprechung

Im RIS ist zu diesem Titel kein Rechtssatz eingetragen (Stand 31. Dezember 2026). Die Rechnung folgt dem Wortlaut.

## Geltungsbeginn

Die Funktionen antworten ab dem 1. Jänner 2002 (`fassungStichtag`). Ein davor liegender Stichtag ist `offen`, weil die
Vorfassung nicht gelesen ist.

## Befunde

* **Die Schwelle ist eine Grenze, kein Abzug unter ihr:** Bis zur Schwelle gibt es keinen Abzug (`schwelle_kein_abzug`).

## Nicht modelliert

* Pflegegebühren und andere Entgelte neben dem Behandlungsbeitrag (Wr. KAG, nicht gelesen): Das Ergebnis ist nur der Behandlungsbeitrag, nicht
  der ganze Preis eines Pflegetages. Wer ihn schuldet, sagt diese Verordnung nicht.
* § 5: Zahlungsaufforderung und ihre Neuausfertigung.
* § 6 Abs 1: Inkrafttreten am 1. Jänner 1992 (vor dem Stichtag 2002 ohnehin `offen`).
-/

-- Modultabelle: VO Wien Behandlungsbeitrag §§ 1 bis 4 (Beträge, Abzug, Umsatzsteuer, Ausnahme Wien) | `beispiel_schwelle_nicht_ueberschritten`, `beispiel_schwelle_ueberschritten`

namespace AustrianLawLean.WrBehandlungsbeitrag.Beitrag

open AustrianLawLean.Grundlagen

/-- Die Anstaltsgruppen des § 1 Abs 1 und § 2 (Z 1 bis 5). Gruppe 1: Krankenhaus Lainz, Wilhelminenspital, Franz-Josef-Spital,
Krankenhaus Rudolfstiftung, Elisabeth-Spital, Allgemeine Poliklinik, Krankenhaus Floridsdorf, Sophien-Spital, Pulmologisches Zentrum,
Orthopädisches Krankenhaus Gersthof, Semmelweis-Frauenklinik, Neurologisches Krankenhaus Rosenhügel, Neurologisches Krankenhaus
Maria-Theresien-Schlössel, Preyer’sches Kinderspital, Mautner Markhof’sches Kinderspital, Kinderklinik Glanzing. Gruppe 2: Allgemeines
Krankenhaus (einschließlich St. Anna-Kinderspital). Gruppe 3: Psychiatrisches Krankenhaus Baumgartner Höhe (ohne die Behandlung
freiheitsbeschränkter Patienten der 8. Medizinischen Abteilung im Pavillon 23) und Psychiatrisches Krankenhaus Ybbs a. d. Donau.
Gruppe 4: Hanusch-Krankenhaus. Gruppe 5: Orthopädisches Spital (Speising). Stelle: § 1 Abs 1 und § 2. -/
inductive Gruppe where
  | g1 | g2 | g3 | g4 | g5
  deriving DecidableEq, Repr

/-- § 1 Abs 1 (sozialversicherte Patienten), in Cent pro Pflegetag, vor Umsatzsteuer: 231,10 / 457,11 / 212,93 / 267,44 / 231,10 Euro. -/
def beitragSV : Gruppe → Nat
  | .g1 => 23110
  | .g2 => 45711
  | .g3 => 21293
  | .g4 => 26744
  | .g5 => 23110

/-- § 2 (nicht sozialversicherte Patienten einschließlich Sozialhilfe), in Cent pro Pflegetag, vor Umsatzsteuer:
16,71 / 43,60 / 49,42 / 53,05 / 16,71 Euro. -/
def beitragNichtSV : Gruppe → Nat
  | .g1 => 1671
  | .g2 => 4360
  | .g3 => 4942
  | .g4 => 5305
  | .g5 => 1671

/-- § 4 Satz 1: die Schwelle der Pflegegebührenersätze, in Cent: 87,35 Euro (Gruppen 1, 2, 4, 5), 45,20 Euro (Gruppe 3). -/
def schwelleCent : Gruppe → Nat
  | .g3 => 4520
  | _ => 8735

/-- § 4 Satz 1: Mehrbetrag über der Schwelle, in Cent. Die Nat-Subtraktion gibt null bis zur Schwelle (die Schwelle selbst
löst keinen Abzug aus, „übersteigen“). Lesart: je Pflegetag. -/
def abzugCent (g : Gruppe) (pflege : Nat) : Nat :=
  pflege - schwelleCent g

/-- § 1 Abs 1 und 2 und § 4: Nettobetrag für sozialversicherte Patienten in Cent. Beitrag, abzüglich Kostenbeitrag nach § 1 Abs 2) und
Mehrbetrag (§ 4), beide vor der Umsatzsteuer (Lesart, siehe `reihenfolge_umsatzsteuer`). Den Fall, dass die Abzüge größer als
der Beitrag sind, fängt `beitragProTag` mit `offen` ab. -/
def nettoSV (g : Gruppe) (pflege kostenbeitrag : Nat) : Nat :=
  beitragSV g - kostenbeitrag - abzugCent g pflege

/-- § 3: Umsatzsteuer von 10 vH, in Zehntel-Cent: der Betrag in Cent mal 11 ergibt den Bruttobetrag in Zehntel-Cent. -/
def bruttoZehntel (netto : Nat) : Nat := netto * 11

/-- Ergebnis: `betrag` in Zehntel-Cent pro Pflegetag, `nichtGeregelt` (Wohnsitz in Wien oder nicht allgemeine Gebührenklasse: die
Verordnung gilt nicht, oder kein Betrag für die ausgenommene Behandlung), `offen` (Fassung vor dem Stichtag, eine Eingabe fehlt
oder der Text regelt den Fall nicht). -/
inductive Ergebnis where
  | betrag (zehntelCent : Nat)
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Die Fassung gilt ab dem 1. Jänner 2002 (LWI40005352 bis LWI40005355; Index des RIS). -/
def fassungStichtag : Datum := ⟨2002, 1, 1⟩

/-- Der Behandlungsbeitrag pro Pflegetag. Eingaben: `allgemeineKlasse` (Gebührenklasse, Tatsache), `wohnsitzWien` (ordentlicher
Wohnsitz in Wien, Tatsache), `sozialversichert` (Pflegegebührenersatz durch einen Sozialversicherungsträger, Tatsache),
`pflege` (Pflegegebührenersatz pro Tag in Cent, nur bei sozialversicherten Patienten; `none` = nicht bekannt), `kostenbeitrag`
(Kostenbeitrag nach § 46a Wr. KAG in Cent, `some 0` = keiner zu leisten; `none` = nicht bekannt), `ausgenommenPavillon23`
(Behandlung nach der Klammer des § 1 Abs 1 Z 3, Tatsache; nur bei Gruppe 3 erheblich). Stelle: § 1, § 2, § 3, § 4. -/
def beitragProTag (stichtag : Datum) (allgemeineKlasse wohnsitzWien sozialversichert : Bool) (g : Gruppe)
    (ausgenommenPavillon23 : Bool) (pflege kostenbeitrag : Option Nat) : Ergebnis :=
  if Datum.lt stichtag fassungStichtag then .offen
  else if !allgemeineKlasse || wohnsitzWien then .nichtGeregelt
  else if g == .g3 && ausgenommenPavillon23 then (if sozialversichert then .nichtGeregelt else .offen)
  else if !sozialversichert then .betrag (bruttoZehntel (beitragNichtSV g))
  else match pflege, kostenbeitrag with
    | some p, some k =>
      if beitragSV g < k + abzugCent g p then .offen else .betrag (bruttoZehntel (nettoSV g p k))
    | _, _ => .offen

/-- Ein höherer Pflegegebührenersatz bewirkt nie einen kleineren Abzug (§ 4). -/
theorem abzug_mono (g : Gruppe) {p q : Nat} (h : p ≤ q) : abzugCent g p ≤ abzugCent g q := by
  unfold abzugCent
  omega

/-- Bis zur Schwelle gibt es keinen Abzug (§ 4: „übersteigen“). -/
theorem schwelle_kein_abzug (g : Gruppe) (p : Nat) (h : p ≤ schwelleCent g) : abzugCent g p = 0 := by
  unfold abzugCent
  omega

/-- Mehr Pflegegebührenersatz hebt den Nettobetrag nie an (§ 4): der Betrag sinkt oder bleibt gleich. -/
theorem netto_antiton (g : Gruppe) (k : Nat) {p q : Nat} (h : p ≤ q) : nettoSV g q k ≤ nettoSV g p k := by
  unfold nettoSV
  have := abzug_mono g h
  omega

/-- Beispiel (gewählte Zahlen, kein Fall): sozialversichert, Gruppe 1, Pflegegebührenersatz 100 Euro. Der Mehrbetrag über
87,35 Euro ist 12,65 Euro und wird vom Beitrag von 231,10 Euro abgezogen: netto 218,45 Euro. -/
theorem beispiel_mehrbetrag_abzug :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g1 false (some 10000) (some 0) = .betrag (bruttoZehntel 21845) := by decide

/-- Beispiel: genau die Schwelle (87,35 Euro) löst keinen Abzug aus: voller Beitrag 231,10 Euro, mit Umsatzsteuer 254,21 Euro. -/
theorem beispiel_schwelle_nicht_ueberschritten :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g1 false (some 8735) (some 0) = .betrag 254210 := by decide

/-- Beispiel: 1 Cent über der Schwelle (8736 Cent): der Beitrag sinkt um 1 Cent. -/
theorem beispiel_schwelle_ueberschritten :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g1 false (some 8736) (some 0) = .betrag (bruttoZehntel 23109) := by decide

/-- Beispiel: nicht sozialversichert, Gruppe 2: 43,60 Euro, mit Umsatzsteuer 47,96 Euro (47 960 Zehntel-Cent), ohne Abzug. -/
theorem beispiel_nicht_sv :
    beitragProTag ⟨2027, 1, 1⟩ true false false .g2 false none none = .betrag 47960 := by decide

/-- Beispiel: Wohnsitz in Wien: die Verordnung gilt nicht (`nichtGeregelt`), auch wenn alle Zahlen da sind. -/
theorem beispiel_wien_wohnsitz :
    beitragProTag ⟨2027, 1, 1⟩ true true true .g1 false (some 10000) (some 0) = .nichtGeregelt := by decide

/-- Beispiel: vor dem Stichtag 2002 nicht gelesen (`offen`). -/
theorem beispiel_vor_stichtag :
    beitragProTag ⟨2001, 12, 31⟩ true false false .g2 false none none = .offen := by decide

/-- Beispiel: sozialversichert, Pflegegebührenersatz nicht bekannt: `offen`, nicht „null“. -/
theorem beispiel_eingabe_fehlt :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g1 false none (some 0) = .offen := by decide

/-- Beispiel: Mehrbetrag größer als der Beitrag: `offen`, der Text regelt den Fall nicht. -/
theorem beispiel_mehrbetrag_groesser_als_beitrag :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g1 false (some 60000) (some 0) = .offen := by decide

/-- Gruppe 3: bei 45,20 Euro kein Abzug, bei 45,21 Euro ein Cent. -/
theorem beispiel_schwelle_gruppe_drei :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g3 false (some 4520) (some 0) = .betrag 234223 ∧
    beitragProTag ⟨2027, 1, 1⟩ true false true .g3 false (some 4521) (some 0) = .betrag 234212 := by decide

/-- Kostenbeitrag von 10 Euro (gewählte Zahl) und die übrigen Gruppen für sozialversicherte Patienten. -/
theorem beispiel_kostenbeitrag_und_gruppen :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g1 false (some 8735) (some 1000) = .betrag 243210 ∧
    beitragProTag ⟨2027, 1, 1⟩ true false true .g2 false (some 0) (some 0) = .betrag 502821 ∧
    beitragProTag ⟨2027, 1, 1⟩ true false true .g4 false (some 0) (some 0) = .betrag 294184 ∧
    beitragProTag ⟨2027, 1, 1⟩ true false true .g5 false (some 0) (some 0) = .betrag 254210 := by decide

/-- Ausgenommene Behandlung im Pavillon 23: kein Betrag (sozialversichert) bzw. `offen` (§ 2). -/
theorem beispiel_pavillon_23 :
    beitragProTag ⟨2027, 1, 1⟩ true false true .g3 true (some 0) (some 0) = .nichtGeregelt ∧
    beitragProTag ⟨2027, 1, 1⟩ true false false .g3 true none none = .offen := by decide

/-- Die Lesart „Abzug vor Umsatzsteuer“ und die Gegenlesart „Abzug vom Bruttobetrag“ gehen auseinander (1 Euro Mehrbetrag). -/
theorem reihenfolge_umsatzsteuer :
    bruttoZehntel (nettoSV .g1 8835 0) ≠ bruttoZehntel (beitragSV .g1) - abzugCent .g1 8835 * 10 := by decide

end AustrianLawLean.WrBehandlungsbeitrag.Beitrag
