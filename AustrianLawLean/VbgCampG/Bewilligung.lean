import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Campingplatzgesetz (VbgCampG): Mobilheim- und Dauerstandplatzanteile, Größe der Mobilheime, Gültigkeit der Bewilligung, Bestandsschutz und Strafrahmen (§ 2 Abs 6 und 7, § 5 Abs 1, § 20 Abs 2, § 19 Abs 2)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 23. Dezember 2026, CC BY 4.0. Campingplatzgesetz (Gesetzesnummer `20000745`, LGBl.Nr. 34/1981, zuletzt geändert durch LGBl.Nr. 34/2026). Dokumentnummern (Fassung heute): § 2 `LVB40045787` (gültig seit 11. 7. 2026), § 5 `LVB40033087` (seit 1. 1. 2018, nicht von 34/2026 berührt), § 19 `LVB40041571` (seit 1. 1. 2021), § 20 `LVB40033097` (seit 1. 1. 2018), § 24 `LVB40045794` (seit 11. 7. 2026); § 1 steht in `Begriff.lean`.

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 2 Abs 6, Satz 1:** „Mobilheime und Bungalows dürfen nur vom Inhaber (§ 6 Abs. 2) und auf höchstens 50 % der Anzahl aller Standplätze aufgestellt bzw. errichtet werden.“
* **§ 2 Abs 6, Satz 4:** „Die Anzahl der Dauerstandplätze, ohne Berücksichtigung allfälliger Dauerstandplätze für Mobilheime oder Bungalows, darf nicht mehr als 50 % der Anzahl aller Standplätze betragen, sofern nicht durch Verordnung der Gemeindevertretung ein höherer Anteil, höchstens jedoch 80 %, zugelassen wird.“
* **§ 2 Abs 7:** „Die von einem Mobilheim oder einem Bungalow samt Zubehör (Türvorbauten, Schutzdächer, Freitreppen, Terrassen u.dgl.) überdeckte Fläche darf insgesamt nicht mehr als 60 m2 betragen; nicht einzurechnen sind Teile, die das Gelände weniger als 0,75 m überragen. Die Höhe des Mobilheimes oder Bungalows darf an keiner Stelle mehr als 4 Meter über dem Gelände betragen. […] Mobilheime und Bungalows dürfen nicht unterkellert und nur eingeschossig sein.“
* **§ 5 Abs 1, Sätze 1 und 3:** „Eine Bewilligung nach § 3 Abs. 1 verliert ihre Gültigkeit, wenn das Vorhaben nicht binnen drei Jahren nach Eintritt der Rechtskraft verwirklicht ist. […] Die Gültigkeit der Bewilligung ist auf schriftlichen Antrag jeweils um drei Jahre zu verlängern, sofern kein Versagungsgrund gemäß § 4 vorliegt.“
* **§ 20 Abs 2:** „Eine Bewilligung nach § 3 Abs. 1 für bestehende Campingplätze darf nicht aus dem Grund versagt werden, dass die Voraussetzung nach § 2 Abs. 1 nicht erfüllt ist.“
* **§ 19 Abs 2, Satz 1:** „Verwaltungsübertretungen gemäß Abs. 1 lit. a bis e sind von der Behörde mit einer Geldstrafe bis zu 14.000 Euro, Verwaltungsübertretungen gemäß Abs. 1 lit. h mit einer Geldstrafe bis zu 3.000 Euro und Verwaltungsübertretungen gemäß Abs. 1 lit. f und g mit einer Geldstrafe bis zu 700 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH 92/06/0113 vom 25. April 1996 (Vorarlberg): die Gültigkeit der Errichtungsbewilligung ist nach dem Wortlaut der Fassung von 1981 allein in deren § 5 geregelt (siehe `VbgCampG.Begriff`). Die Fassung von 1981 ist nicht die heutige; das Modell nimmt den Satz nicht als Auslegung des heutigen § 5 Abs 1 auf.

VwGH Ra 2024/06/0105 vom 19. September 2024 (Vorarlberg, ECLI:AT:VWGH:2024:RA2024060105.L01), Rechtssatz zu § 9 Abs 1 der Fassung vor LGBl.Nr. 34/2026: »§ 9 Abs. 1 Campingplatzgesetz definiert bauliche Anlagen im Sinn dieses Gesetzes näher als feste An-, Unter- und Überbauten im Zusammenhang mit Zelten oder Wohnwagen. Diese sind grundsätzlich - mit den unter a) bis c) genannten Ausnahmen - nicht zulässig.« Die Stelle ist durch LGBl.Nr. 34/2026 geändert; das Modell rechnet § 9 nicht.

VwGH 90/04/0122 vom 27. November 1990 (Vorarlberg, Rechtssatz): nach § 4 Abs 3 der Fassung von 1981 räumt § 2 Abs 2 lit c den Nachbarn einen Rechtsanspruch ein. Heute steht die Regel in § 4 Abs 4 und § 2 Abs 2 lit c; das Modell rechnet die Nachbarrechte nicht, daher ist der Satz hier nur genannt.

## Befunde

* **Die Anteile und Größen sind seit LGBl.Nr. 34/2026 die des Gesetzes (`mobilheim_anteil_grenze`):** Vorher galten nach den Änderungsanordnungen 30 % und 50 m²; das Modell rechnet die Fassung vom 23. Dezember 2026, also 50 % und 60 m².
* **Die Hälfte der Standplätze ist die Obergrenze für Mobilheime (`mobilheim_anteil_grenze`):** Bei zehn Standplätzen sind fünf Mobilheime zulässig, sechs nicht. Die Grenze ist eine Kreuzmultiplikation (2 · M ≤ S).
* **Dauerstandplätze haben eine Grenze von 50 %, die die Gemeindevertretung auf höchstens 80 % anheben kann (`dauer_anteil_grenze`):** Ohne Verordnung gelten 50 %. Eine Verordnung mit 81 % ist nicht zulässig; das Modell kennt dann keine Grenze zwischen 50 und 80 v. H. (`verordnung_grenze`, `dauer_ohne_zulaessige_verordnung`).
* **Die Größe der Mobilheime ist zweifach begrenzt (`mobilheim_groesse`):** Höchstens 60 m² überdeckt, höchstens 4 m hoch, nicht unterkellert und eingeschossig. Die Höhe wird in Zentimetern gemessen, damit die Grenze genau bei 400 cm liegt.
* **Die Bewilligung gilt drei Jahre, jede Verlängerung um drei Jahre ohne Obergrenze (`gueltig_grenze`):** Ein Vorhaben, das am Tag drei Jahre nach Rechtskraft verwirklicht ist, behält die Bewilligung. Ob ein Fristende am Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, ist offen (`gueltig_verschiebung_offen`); nach dem verschobenen Ende ist es zu spät. Eine Verlängerung macht die Frist sechs Jahre. Der Text kennt keine Obergrenze für die Verlängerungen.
* **Bestehende Plätze sind geschützt, was die Flächenwidmung angeht (`widmung_bestand`):** ‚Bestehend‘ heißt nach § 20 Abs 1 bei Inkrafttreten des Gesetzes bestehend (Stammfassung 1981). Ein solcher Campingplatz darf nicht nur deshalb keine Bewilligung bekommen, weil die Widmung fehlt. Für neue Plätze gilt das nicht.
* **Eine Übergangsfrist endet am 31. Dezember 2026 (`dauer_altbestand`):** Nach § 24 Abs 2 dürfen rechtmäßig bestehende Dauerstandplätze trotz Überschreitung der Grenze nach § 2 Abs 6 weiterhin als Dauerstandplätze betrieben werden, „sofern sie der Behörde bis spätestens 31. Dezember 2026 schriftlich angezeigt werden“. Für solche Plätze gibt `dauerAnteilOk` über der Grenze `none`; die Anzeige ist bis 31. 12. 2026 zu erstatten (Stand der Abfrage 23. 12. 2026).
* **Die Strafe hängt an drei Kategorien (`strafe_kategorie`):** 14 000 Euro für lit a bis e, 3 000 Euro für lit h, 700 Euro für lit f und g.

**Annahmen (Lesarten):** (1) „Anzahl der Standplätze“ und „Anzahl der Dauerstandplätze“ sind Stückzahlen; der Text nennt keine Fläche. (2) Die Verordnung nach § 2 Abs 6 ist eine Eingabe (Tatsache: ob und welcher Prozentsatz). (3) Frist: drei Jahre als `Datum.plusJahre` (Klemmregel); die Verschiebung eines Endes an einem freien Tag ist offen (`rechtzeitigMitOderOhneVerschiebung`). (4) Der Fristenlauf nach § 5 Abs 1 Satz 2 (Unterbrechung bei VwGH- und VfGH-Beschwerde) ist nicht modelliert; das Modell rechnet ohne Unterbrechung. (5) Die Strafkategorien sind Eingaben.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_monoton`), sind ausgewiesen: Sie sagen nichts über den Wortlaut hinaus.

## Beispiel

`beispiel_platz_vbg`: Ein Platz mit zehn Standplätzen, davon fünf Mobilheime (an der Kante), und vier Dauerstandplätze (unter der Kante von fünf) erfüllt beide Anteilsgrenzen. Ein Mobilheim von 60 m² mit 400 cm Höhe erfüllt die Größengrenzen; ein Mobilheim mit 61 m² nicht.

## Geltungsbeginn

Das Modell rechnet die Fassung vom 23. Dezember 2026. Die Änderung durch LGBl.Nr. 34/2026 gilt seit dem 11. Juli 2026; die Grenzen von 50 % und 60 m² gelten erst seit dann, davor 30 % und 50 m². Von der Übergangsregel des § 24 Abs 2 (Anzeige bis 31. Dezember 2026) ist nur der offene Ausgang gerechnet.

## Nicht modelliert

Die Übergangsregel des § 24 Abs 2 für Dauerstandplätze über der Grenze (Anzeige bis 31. Dezember 2026) ist nur als offener Ausgang gerechnet (`dauerAnteilOk`, `dauer_altbestand`): ob angezeigt wurde und wie viele Plätze bestanden, prüft das Modell nicht. Ebenso nicht: die Zulässigkeit nur für wechselnde Gäste und allein durch den Inhaber (§ 2 Abs 6, Satz 1 und 2), der Zweck des Platzes, die Nachbarrechte (§ 4 Abs 4). Die neue Verzeichnispflicht des § 8 Abs 5 (Dauerstandplätze, LGBl.Nr. 34/2026), die Änderungen an § 9 Abs 1 und § 10 Abs 2 sowie die Höchstdauer des § 9 Abs 2 (länger als acht Wochen nur auf Dauerstandplätzen) sind nicht gerechnet. Die Erteilung der Bewilligung nach § 4 Abs 1 lit b (andere öffentliche Interessen, Raumplanung, Tourismus, Landwirtschaft, Denkmalschutz) ist eine Wertung und deshalb nicht in eine Bool-Funktion gepresst. Die Versagungsgründe des § 4 Abs 1 lit a (Lage, Gestaltung, Einrichtung nach § 2 Abs 2 bis 5), die Auflagen nach § 4 Abs 2, die Bedingung für Nachbarn nach § 4 Abs 4 und die Anforderungen an die Zuverlässigkeit des Inhabers nach § 7 sind nicht modelliert. Die Verordnungsbefugnis des Landes nach § 2 Abs 8 ist nicht gerechnet. Ebenso nicht: die Pflichten des Inhabers (§ 10), die Sperre (§ 12), die Einstellung und das Ruhen des Betriebes (§ 13), die Platzordnung (§ 8) und die Änderungen durch LGBl.Nr. 34/2026 an §§ 8, 9 und 10 (nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 6 und 7, § 5 Abs 1, § 20 Abs 2, § 19 Abs 2 VbgCampG | `mobilheim_anteil_grenze`, `dauer_anteil_grenze`, `verordnung_grenze`, `mobilheim_groesse`, `gueltig_grenze`, `gueltig_verschiebung_offen`, `widmung_bestand`, `strafe_kategorie`, `beispiel_platz_vbg`

namespace AustrianLawLean.VbgCampG.Bewilligung

/-! ## Mobilheime auf höchstens 50 % (§ 2 Abs 6, Satz 1) -/

/-- § 2 Abs 6, Satz 1: Mobilheime und Bungalows (M) dürfen höchstens auf 50 % der Standplätze (S) stehen, als 2 · M ≤ S. Zahlen von Stellplätzen, keine Flächen. -/
def mobilheimAnteilOk (mobilheime standplaetze : Nat) : Bool :=
  decide (2 * mobilheime ≤ standplaetze)

theorem mobilheim_anteil_grenze :
    mobilheimAnteilOk 5 10 = true ∧ mobilheimAnteilOk 6 10 = false := by
  decide

theorem mobilheim_anteil_monoton (m m' s : Nat) (h : m' ≤ m) (ok : mobilheimAnteilOk m s = true) :
    mobilheimAnteilOk m' s = true := by
  unfold mobilheimAnteilOk at *
  simp at *
  omega

/-! ## Dauerstandplätze: 50 % oder durch Verordnung höchstens 80 % (§ 2 Abs 6, Satz 4) -/

/-- § 2 Abs 6, Satz 4: ohne Verordnung gilt 50 v. H. der Standplätze. Eine Verordnung der Gemeindevertretung kann einen höheren Anteil zulassen, höchstens 80; ein Wert unter 50 oder über 80 ist nicht zulässig (`none`). -/
def zulaessigerAnteil (verordnung : Option Nat) : Option Nat :=
  match verordnung with
  | none => some 50
  | some p => if 50 ≤ p ∧ p ≤ 80 then some p else none

/-- Die Dauerstandplätze (ohne die für Mobilheime oder Bungalows) dürfen den Anteil nicht überschreiten. Bis 50 v. H. sind sie in jedem Fall zulässig. `altbestand` ist die Tatsache, dass die Dauerstandplätze bei Inkrafttreten von LGBl.Nr. 24/2021 rechtmäßig bestanden; über der Grenze dürfen solche nach § 24 Abs 2 weiter betrieben werden, wenn sie bis 31. Dezember 2026 angezeigt werden, was das Modell nicht prüft (`none`). Setzt die Verordnung keinen zulässigen Anteil fest, ist nur über 80 v. H. sicher unzulässig, dazwischen `none`. -/
def dauerAnteilOk (altbestand : Bool) (dauer standplaetze : Nat) (verordnung : Option Nat) : Option Bool :=
  if 100 * dauer ≤ 50 * standplaetze then some true else
  match zulaessigerAnteil verordnung with
  | none => if 80 * standplaetze < 100 * dauer && !altbestand then some false else none
  | some p => if 100 * dauer ≤ p * standplaetze then some true else if altbestand then none else some false

theorem dauer_anteil_grenze :
    dauerAnteilOk false 5 10 none = some true ∧ dauerAnteilOk false 6 10 none = some false ∧
      dauerAnteilOk false 8 10 (some 80) = some true ∧ dauerAnteilOk false 9 10 (some 80) = some false := by
  decide

/-- Ein Altbestand über der Grenze wird nicht als unzulässig ausgegeben. -/
theorem dauer_altbestand : dauerAnteilOk true 6 10 none = none := by
  decide

theorem verordnung_grenze :
    zulaessigerAnteil (some 49) = none ∧ zulaessigerAnteil (some 50) = some 50 ∧
      zulaessigerAnteil (some 51) = some 51 ∧
      zulaessigerAnteil (some 80) = some 80 ∧ zulaessigerAnteil (some 81) = none := by
  decide

/-- Eine Verordnung mit 81 % setzt keinen zulässigen Anteil fest: 1 von 10 ist trotzdem zulässig, 9 von 10 sind es nicht, 6 von 10 bleiben offen. -/
theorem dauer_ohne_zulaessige_verordnung :
    dauerAnteilOk false 1 10 (some 81) = some true ∧ dauerAnteilOk false 9 10 (some 81) = some false ∧
      dauerAnteilOk false 6 10 (some 81) = none := by
  decide

/-! ## Größe der Mobilheime (§ 2 Abs 7) -/

/-- § 2 Abs 7: überdeckte Fläche (`flaecheM2`) höchstens 60 m², Höhe (`hoeheCm`) höchstens 400 cm, nicht unterkellert und eingeschossig. Teile unter 0,75 m über dem Gelände sind bereits aus der Fläche herausgerechnet (Eingabe). -/
def mobilheimGroesseOk (flaecheM2 hoeheCm : Nat) (unterkellert mehrgeschossig : Bool) : Bool :=
  decide (flaecheM2 ≤ 60) && decide (hoeheCm ≤ 400) && !unterkellert && !mehrgeschossig

theorem mobilheim_groesse :
    mobilheimGroesseOk 60 400 false false = true ∧
      mobilheimGroesseOk 61 400 false false = false ∧
      mobilheimGroesseOk 60 401 false false = false ∧
      mobilheimGroesseOk 60 400 true false = false := by
  decide

/-! ## Gültigkeit der Bewilligung (§ 5 Abs 1) -/

/-- § 5 Abs 1: die Bewilligung gilt, wenn das Vorhaben binnen drei Jahren nach Rechtskraft verwirklicht ist (`Datum.plusJahre`, Klemmregel); jede Verlängerung um drei Jahre verlängert die Frist, ohne Obergrenze. Ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, ist offen (dann `offen`). Die Unterbrechung bei VwGH- oder VfGH-Beschwerde ist nicht gerechnet. -/
def gueltigFrist (rechtskraft verwirklicht : AustrianLawLean.Grundlagen.Datum) (verlaengerungen : Nat) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung
    (AustrianLawLean.Grundlagen.Datum.plusJahre rechtskraft (3 * (1 + verlaengerungen))) verwirklicht

theorem gueltig_grenze :
    gueltigFrist ⟨2020, 3, 2⟩ ⟨2023, 3, 2⟩ 0 = .ja ∧ gueltigFrist ⟨2020, 3, 2⟩ ⟨2023, 3, 3⟩ 0 = .nein ∧
      gueltigFrist ⟨2020, 3, 2⟩ ⟨2026, 3, 2⟩ 1 = .ja ∧ gueltigFrist ⟨2020, 3, 2⟩ ⟨2026, 3, 3⟩ 1 = .nein := by
  decide +kernel

/-- Das rechnerische Ende 1. Januar 2023 ist ein Sonntag und Feiertag: eine Verwirklichung am 2. Januar ist offen. -/
theorem gueltig_verschiebung_offen :
    gueltigFrist ⟨2020, 1, 1⟩ ⟨2023, 1, 1⟩ 0 = .ja ∧ gueltigFrist ⟨2020, 1, 1⟩ ⟨2023, 1, 2⟩ 0 = .offen ∧
      gueltigFrist ⟨2020, 1, 1⟩ ⟨2023, 1, 3⟩ 0 = .nein := by
  decide +kernel

/-! ## Bestehende Campingplätze (§ 20 Abs 2) -/

/-- § 20 Abs 2: ein Campingplatz, der bei Inkrafttreten des Gesetzes schon bestand (`bestehend`, § 20 Abs 1), darf nicht nur deshalb keine Bewilligung bekommen, weil die Widmung (§ 2 Abs 1) fehlt. `true`, wenn die Widmung allein zur Versagung führen würde. -/
def widmungVersagt (bestehend widmungFehlt : Bool) : Bool :=
  widmungFehlt && !bestehend

theorem widmung_bestand :
    widmungVersagt true true = false ∧ widmungVersagt false true = true ∧
      widmungVersagt true false = false := by
  decide

/-! ## Strafrahmen (§ 19 Abs 2) -/

/-- Die drei Kategorien des § 19 Abs 2: lit a bis e, lit h und lit f oder g. -/
inductive Kategorie where
  | abE
  | h
  | fG
  deriving DecidableEq

/-- § 19 Abs 2, Satz 1: Höchststrafe in Euro. -/
def strafeEuro : Kategorie → Nat
  | .abE => 14000
  | .h => 3000
  | .fG => 700

theorem strafe_kategorie :
    strafeEuro .abE = 14000 ∧ strafeEuro .h = 3000 ∧ strafeEuro .fG = 700 := by
  decide

/-- Beispiel: Ein Platz mit zehn Standplätzen, fünf davon Mobilheime (an der Kante), vier Dauerstandplätze (unter der Kante), Gültigkeit am Tag drei Jahre nach Rechtskraft ohne Verlängerung (an der Kante). -/
theorem beispiel_platz_vbg :
    mobilheimAnteilOk 5 10 = true ∧ dauerAnteilOk false 4 10 none = some true ∧
      gueltigFrist ⟨2020, 3, 2⟩ ⟨2023, 3, 2⟩ 0 = .ja ∧ strafeEuro .h = 3000 ∧
      mobilheimGroesseOk 60 400 false false = true ∧ mobilheimGroesseOk 61 400 false false = false := by
  decide +kernel

end AustrianLawLean.VbgCampG.Bewilligung
