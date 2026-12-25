import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Vorarlberger Campingplatzgesetz (VbgCampG): Mobilheim- und Dauerstandplatzanteile, Größe der Mobilheime, Gültigkeit der Bewilligung, Bestandsschutz und Strafrahmen (§ 2 Abs 6 und 7, § 5 Abs 1, § 20 Abs 2, § 19 Abs 2)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 23. Dezember 2026, CC BY 4.0. Campingplatzgesetz (Gesetzesnummer `20000745`, LGBl.Nr. 34/1981, zuletzt geändert durch LGBl.Nr. 34/2026). Dokumentnummern (Fassung heute): § 2 `LVB40045787` (gültig seit 11. 7. 2026), § 5 `LVB40033087` (seit 1. 1. 2018, nicht von 34/2026 berührt), § 19 `LVB40041571` (seit 1. 1. 2021), § 20 `LVB40033097` (seit 1. 1. 2018), § 24 `LVB40045794` (seit 11. 7. 2026); § 1 steht in `Begriff.lean`.

Frühere Fassungen, die das Modell rechnet: § 2 `LVB40033084`, `LVB40038003`, `LVB40041563` (1. 1. 2018 bis 10. 7. 2026), § 5 `LVB40009516` (bis 31. 12. 2017).

Zitate (wörtlich, Fassung vom 23. Dezember 2026):
* **§ 2 Abs 6, Satz 1:** „Mobilheime und Bungalows dürfen nur vom Inhaber (§ 6 Abs. 2) und auf höchstens 50 % der Anzahl aller Standplätze aufgestellt bzw. errichtet werden.“
* **§ 2 Abs 6, Satz 4:** „Die Anzahl der Dauerstandplätze, ohne Berücksichtigung allfälliger Dauerstandplätze für Mobilheime oder Bungalows, darf nicht mehr als 50 % der Anzahl aller Standplätze betragen, sofern nicht durch Verordnung der Gemeindevertretung ein höherer Anteil, höchstens jedoch 80 %, zugelassen wird.“
* **§ 2 Abs 7:** „Die von einem Mobilheim oder einem Bungalow samt Zubehör (Türvorbauten, Schutzdächer, Freitreppen, Terrassen u.dgl.) überdeckte Fläche darf insgesamt nicht mehr als 60 m 2 betragen; nicht einzurechnen sind Teile, die das Gelände weniger als 0,75 m überragen. Die Höhe des Mobilheimes oder Bungalows darf an keiner Stelle mehr als 4 Meter über dem Gelände betragen. […] Mobilheime und Bungalows dürfen nicht unterkellert und nur eingeschossig sein.“ (Fläche in RIS-Schreibweise)
* **§ 5 Abs 1, Sätze 1 und 3:** „Eine Bewilligung nach § 3 Abs. 1 verliert ihre Gültigkeit, wenn das Vorhaben nicht binnen drei Jahren nach Eintritt der Rechtskraft verwirklicht ist. […] Die Gültigkeit der Bewilligung ist auf schriftlichen Antrag jeweils um drei Jahre zu verlängern, sofern kein Versagungsgrund gemäß § 4 vorliegt.“
* **§ 20 Abs 2:** „Eine Bewilligung nach § 3 Abs. 1 für bestehende Campingplätze darf nicht aus dem Grund versagt werden, dass die Voraussetzung nach § 2 Abs. 1 nicht erfüllt ist.“
* **§ 19 Abs 2, Satz 1:** „Verwaltungsübertretungen gemäß Abs. 1 lit. a bis e sind von der Behörde mit einer Geldstrafe bis zu 14.000 Euro, Verwaltungsübertretungen gemäß Abs. 1 lit. h mit einer Geldstrafe bis zu 3.000 Euro und Verwaltungsübertretungen gemäß Abs. 1 lit. f und g mit einer Geldstrafe bis zu 700 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtage

* **Anteile und Größe:** der Tag, an dem der Bestand oder das Vorhaben beurteilt wird (bei einer Bewilligung der Tag der Entscheidung). Mobilheim-Anteil und -Größe gibt es seit 1. Jänner 2018 (LGBl.Nr. 78/2017): 30 % der Standplätze und 50 m²; seit 11. Juli 2026 (LGBl.Nr. 34/2026) 50 % und 60 m², wobei Teile unter 0,75 m nicht zählen. Den Dauerstandplatzanteil gibt es seit 1. Jänner 2021 (LGBl.Nr. 24/2021): 50 %; die Verordnung der Gemeindevertretung erst seit 11. Juli 2026. Davor `none`.
* **Gültigkeit der Bewilligung:** der Tag der Rechtskraft bestimmt die Fassung. Seit 1. Jänner 2018 drei Jahre und Verlängerungen um je drei Jahre; bei Revision an den VwGH oder Beschwerde an den VfGH wird die Frist unterbrochen (§ 5 Abs 1 Satz 2). Vom 11. September 1981 bis 31. Dezember 2017 zwei Jahre und einmalige Verlängerung um zwei Jahre, ohne Unterbrechung. LGBl.Nr. 78/2017 hat dazu keine Übergangsregel; läuft eine alte Frist über den 1. Jänner 2018 hinaus und ist sie nach altem Recht versäumt, gibt das Modell `offen`.
* **Strafrahmen:** der Tag der Tat (§ 1 Abs 2 VStG). Die Beträge stimmen seit 1. Jänner 2018; davor `none` (2014 bis 2017 galten 3 000 und 700 Euro mit anderer Einteilung).
* § 20 Abs 2 gilt in der Sache seit 1981 gleich.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 im RIS: LVwG mit den Suchworten ‚Campingplatzgesetz‘, ‚Campingplatz‘, ‚Mobilheim‘, ‚Mobilheimplatz‘: keine Entscheidung eines LVwG Vorarlberg zum Campingplatzgesetz gefunden. Zum Anteil, zur Größe und zur Gültigkeit keine Entscheidung gefunden.

## Befunde

* **Die Anteile und Größen hängen am Stichtag (`mobilheim_anteil_grenze`, `mobilheim_groesse_stichtag`):** Von 2018 bis 10. Juli 2026 höchstens 30 % der Standplätze für Mobilheime und 50 m², seit 11. Juli 2026 50 % und 60 m². Bei zehn Standplätzen sind heute fünf Mobilheime zulässig, sechs nicht (Kreuzmultiplikation).
* **Dauerstandplätze haben seit 2021 eine Grenze von 50 %, die die Gemeindevertretung seit 11. Juli 2026 auf höchstens 80 % anheben kann (`dauer_anteil_stichtag`):** Eine Verordnung mit 81 % ist nicht zulässig; das Modell kennt dann keine Grenze zwischen 50 und 80 v. H. (`dauer_ohne_zulaessige_verordnung`).
* **Die Größe der Mobilheime ist zweifach begrenzt (`mobilheim_groesse`):** Höchstfläche, höchstens 4 m hoch, nicht unterkellert und eingeschossig. Die Höhe wird in Zentimetern gemessen.
* **Die Bewilligung gilt heute drei Jahre, jede Verlängerung um drei Jahre ohne Obergrenze (`gueltig_grenze`), vor 2018 zwei Jahre mit höchstens einer Verlängerung (`gueltig_alt`).** Ob ein Fristende am Samstag, Sonntag oder Feiertag rückt, ist offen (`gueltig_verschiebung_offen`); ob ein Rechtsmittel die Frist unterbrochen hat, muss sicher verneint sein, bevor die Bewilligung als erloschen gilt (`gueltig_rechtsmittel`).
* **Bestehende Plätze sind geschützt, was die Flächenwidmung angeht (`widmung_bestand`):** ‚Bestehend‘ heißt nach § 20 Abs 1 bei Inkrafttreten des Gesetzes bestehend (Stammfassung 1981). Für neue Plätze gilt das nicht.
* **Eine Übergangsfrist endet am 31. Dezember 2026 (`dauer_altbestand`):** Nach § 24 Abs 2 dürfen rechtmäßig bestehende Dauerstandplätze trotz Überschreitung der Grenze weiter betrieben werden, „sofern sie der Behörde bis spätestens 31. Dezember 2026 schriftlich angezeigt werden“. Für solche Plätze gibt `dauerAnteilOk` über der Grenze `none`; die Fassung 2021 nannte den 30. Juni 2021.
* **Die Strafe hängt an drei Kategorien (`strafe_kategorie`):** 14 000 Euro für lit a bis e, 3 000 Euro für lit h, 700 Euro für lit f und g.

**Annahmen (Lesarten):** (1) „Anzahl der Standplätze“ und „Anzahl der Dauerstandplätze“ sind Stückzahlen. (2) Die Verordnung nach § 2 Abs 6 ist eine Eingabe. (3) Fristen nach § 5 als Jahresfristen (`Datum.plusJahre`, Klemmregel); der Rahmen für ein Fristende an einem freien Tag ist Parameter, ohne ihn offen. (4) Die Unterbrechung bei Revision oder Beschwerde wird nicht gerechnet, sie macht ein Fristende nur ungewiss. (5) Die Fassung des § 5 richtet sich nach dem Tag der Rechtskraft (keine Übergangsregel in LGBl.Nr. 78/2017). (6) Die Strafkategorien sind Eingaben.

Sätze, die nur die Definition an ihren Grenzen entfalten (`*_grenze`, `*_stichtag`, `*_monoton`), sagen nichts über den Wortlaut hinaus.

## Beispiel

`beispiel_platz_vbg`: zehn Standplätze, davon fünf Mobilheime und vier Dauerstandplätze (Stichtag 23. Dezember 2026). Ein Mobilheim von 60 m² mit 400 cm Höhe erfüllt die Größengrenzen; eines mit 61 m² nicht.

## Geltungsbeginn

Das Gesetz gilt seit 11. September 1981. Die modellierten Stichtage stehen oben. Von der Übergangsregel des § 24 Abs 2 ist nur der offene Ausgang gerechnet.

## Nicht modelliert

Die Übergangsregel des § 24 Abs 2 für Dauerstandplätze über der Grenze (Anzeige bis 31. Dezember 2026) ist nur als offener Ausgang gerechnet (`dauerAnteilOk`, `dauer_altbestand`): ob angezeigt wurde und wie viele Plätze bestanden, prüft das Modell nicht. Ebenso nicht: die Zulässigkeit nur für wechselnde Gäste und allein durch den Inhaber (§ 2 Abs 6, Satz 1 und 2), der Zweck des Platzes, die Nachbarrechte (§ 4 Abs 4). Die neue Verzeichnispflicht des § 8 Abs 5 (Dauerstandplätze, LGBl.Nr. 34/2026), die Änderungen an § 9 Abs 1 und § 10 Abs 2 sowie die Höchstdauer des § 9 Abs 2 (länger als acht Wochen nur auf Dauerstandplätzen) sind nicht gerechnet. Die Erteilung der Bewilligung nach § 4 Abs 1 lit b (andere öffentliche Interessen, Raumplanung, Tourismus, Landwirtschaft, Denkmalschutz) ist eine Wertung und deshalb nicht in eine Bool-Funktion gepresst. Die Versagungsgründe des § 4 Abs 1 lit a (Lage, Gestaltung, Einrichtung nach § 2 Abs 2 bis 5), die Auflagen nach § 4 Abs 2, die Bedingung für Nachbarn nach § 4 Abs 4 und die Anforderungen an die Zuverlässigkeit des Inhabers nach § 7 sind nicht modelliert. Die Verordnungsbefugnis des Landes nach § 2 Abs 8 ist nicht gerechnet. Ebenso nicht: die Pflichten des Inhabers (§ 10), die Sperre (§ 12), die Einstellung und das Ruhen des Betriebes (§ 13) und die Platzordnung (§ 8).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2 Abs 6 und 7, § 5 Abs 1, § 20 Abs 2, § 19 Abs 2 VbgCampG, mit Stichtagen | `mobilheim_anteil_grenze`, `dauer_anteil_stichtag`, `verordnung_grenze`, `mobilheim_groesse_stichtag`, `gueltig_grenze`, `gueltig_alt`, `gueltig_rechtsmittel`, `gueltig_verschiebung_offen`, `widmung_bestand`, `strafe_kategorie`, `beispiel_platz_vbg`

namespace AustrianLawLean.VbgCampG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen neinWirdOffen)

/-- LGBl.Nr. 78/2017: Mobilheime, Fristen und Strafrahmen der heutigen Art. -/
def seit2018 : Datum := ⟨2018, 1, 1⟩

/-- LGBl.Nr. 24/2021: Anteil der Dauerstandplätze. -/
def seit2021 : Datum := ⟨2021, 1, 1⟩

/-- LGBl.Nr. 34/2026. -/
def seit2026 : Datum := ⟨2026, 7, 11⟩

/-! ## Mobilheime: 30 %, seit 11. Juli 2026 50 % (§ 2 Abs 6, Satz 1) -/

/-- § 2 Abs 6, Satz 1: Mobilheime und Bungalows (M) auf höchstens 30 % der Standplätze (S), seit 11. Juli 2026 50 %. Stückzahlen, keine Flächen. Vor 2018 und bei M > S `none`. -/
def mobilheimAnteilOk (stichtag : Datum) (mobilheime standplaetze : Nat) : Option Bool :=
  if Datum.lt stichtag seit2018 then none
  else if standplaetze < mobilheime then none
  else if Datum.lt stichtag seit2026 then some (decide (10 * mobilheime ≤ 3 * standplaetze))
  else some (decide (2 * mobilheime ≤ standplaetze))

theorem mobilheim_anteil_grenze :
    mobilheimAnteilOk ⟨2026, 12, 23⟩ 5 10 = some true ∧ mobilheimAnteilOk ⟨2026, 12, 23⟩ 6 10 = some false ∧
      mobilheimAnteilOk ⟨2026, 7, 10⟩ 3 10 = some true ∧ mobilheimAnteilOk ⟨2026, 7, 10⟩ 4 10 = some false ∧
      mobilheimAnteilOk ⟨2026, 7, 11⟩ 4 10 = some true ∧
      mobilheimAnteilOk ⟨2026, 7, 10⟩ 1 3 = some false := by
  decide

theorem mobilheim_anteil_stichtag :
    mobilheimAnteilOk ⟨2017, 12, 31⟩ 1 10 = none ∧ mobilheimAnteilOk ⟨2018, 1, 1⟩ 1 10 = some true ∧
      mobilheimAnteilOk ⟨2026, 12, 23⟩ 11 10 = none ∧ mobilheimAnteilOk ⟨2026, 12, 23⟩ 10 10 = some false := by
  decide

theorem mobilheim_anteil_monoton (d : Datum) (m m' s : Nat) (h : m' ≤ m)
    (ok : mobilheimAnteilOk d m s = some true) : mobilheimAnteilOk d m' s = some true := by
  unfold mobilheimAnteilOk at *
  split at ok
  · cases ok
  · rename_i h1
    split at ok
    · cases ok
    · rename_i h2
      rw [ite_eq_right h1, ite_eq_right (by omega : ¬ s < m')]
      split at ok <;> rename_i h3
      · rw [ite_eq_left h3]; simp at *; omega
      · rw [ite_eq_right h3]; simp at *; omega

/-! ## Dauerstandplätze: 50 % oder durch Verordnung höchstens 80 % (§ 2 Abs 6, Satz 4) -/

/-- § 2 Abs 6, Satz 4: ohne Verordnung gilt 50 v. H. der Standplätze. Eine Verordnung der Gemeindevertretung kann (seit 11. Juli 2026) einen höheren Anteil zulassen, höchstens 80; ein Wert unter 50 oder über 80 ist nicht zulässig (`none`). -/
def zulaessigerAnteil (verordnung : Option Nat) : Option Nat :=
  match verordnung with
  | none => some 50
  | some p => if 50 ≤ p ∧ p ≤ 80 then some p else none

/-- Die Dauerstandplätze (ohne die für Mobilheime oder Bungalows) dürfen den Anteil nicht überschreiten; der Anteil gilt seit 1. Jänner 2021, davor `none`, ebenso bei mehr Dauerstandplätzen als Standplätzen. Bis 50 v. H. sind sie in jedem Fall zulässig. `altbestand`: die Dauerstandplätze bestanden bei Inkrafttreten von LGBl.Nr. 24/2021 rechtmäßig; über der Grenze dürfen solche nach § 24 Abs 2 bei rechtzeitiger Anzeige weiter betrieben werden, was das Modell nicht prüft (`none`). Vor dem 11. Juli 2026 gibt es keine Verordnung (die Eingabe zählt nicht). Setzt die Verordnung keinen zulässigen Anteil fest, ist nur über 80 v. H. sicher unzulässig, dazwischen `none`. -/
def dauerAnteilOk (stichtag : Datum) (altbestand : Bool) (dauer standplaetze : Nat) (verordnung : Option Nat) :
    Option Bool :=
  if Datum.lt stichtag seit2021 then none
  else if standplaetze < dauer then none
  else if 100 * dauer ≤ 50 * standplaetze then some true
  else if Datum.lt stichtag seit2026 then (if altbestand then none else some false)
  else match zulaessigerAnteil verordnung with
    | none => if 80 * standplaetze < 100 * dauer && !altbestand then some false else none
    | some p => if 100 * dauer ≤ p * standplaetze then some true else if altbestand then none else some false

theorem dauer_anteil_grenze :
    dauerAnteilOk ⟨2026, 12, 23⟩ false 5 10 none = some true ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 6 10 none = some false ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 8 10 (some 80) = some true ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 9 10 (some 80) = some false := by
  decide

theorem dauer_anteil_stichtag :
    dauerAnteilOk ⟨2020, 12, 31⟩ false 9 10 none = none ∧
      dauerAnteilOk ⟨2021, 1, 1⟩ false 9 10 none = some false ∧
      dauerAnteilOk ⟨2026, 7, 10⟩ false 8 10 (some 80) = some false ∧
      dauerAnteilOk ⟨2026, 7, 11⟩ false 8 10 (some 80) = some true ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 11 10 none = none ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 10 10 none = some false ∧
      dauerAnteilOk ⟨2023, 1, 1⟩ false 5 10 none = some true ∧
      dauerAnteilOk ⟨2023, 1, 1⟩ false 100 199 none = some false ∧
      dauerAnteilOk ⟨2023, 1, 1⟩ false 51 100 none = some false := by
  decide

/-- Ein Altbestand über der Grenze wird nicht als unzulässig ausgegeben. -/
theorem dauer_altbestand :
    dauerAnteilOk ⟨2026, 12, 23⟩ true 6 10 none = none ∧ dauerAnteilOk ⟨2023, 1, 1⟩ true 6 10 none = none := by
  decide

theorem verordnung_grenze :
    zulaessigerAnteil none = some 50 ∧ zulaessigerAnteil (some 49) = none ∧ zulaessigerAnteil (some 50) = some 50 ∧
      zulaessigerAnteil (some 51) = some 51 ∧
      zulaessigerAnteil (some 80) = some 80 ∧ zulaessigerAnteil (some 81) = none := by
  decide

/-- Eine Verordnung mit 81 % setzt keinen zulässigen Anteil fest: 1 von 10 ist trotzdem zulässig, 9 von 10 sind es nicht, 6 von 10 bleiben offen. -/
theorem dauer_ohne_zulaessige_verordnung :
    dauerAnteilOk ⟨2026, 12, 23⟩ false 1 10 (some 81) = some true ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 9 10 (some 81) = some false ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 6 10 (some 81) = none ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 8 10 (some 81) = none ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 81 100 (some 81) = some false ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 80 99 (some 81) = some false ∧
      dauerAnteilOk ⟨2026, 12, 23⟩ false 81 101 (some 80) = some false := by
  decide

/-! ## Größe der Mobilheime (§ 2 Abs 7) -/

/-- § 2 Abs 7: überdeckte Fläche (`flaecheM2`) höchstens 50 m², seit 11. Juli 2026 60 m² (Teile, die das Gelände weniger als 0,75 m überragen, rechnet der Aufrufer dann heraus); Höhe (`hoeheCm`) höchstens 400 cm, nicht unterkellert und eingeschossig. Vor 2018 `none`. -/
def mobilheimGroesseOk (stichtag : Datum) (flaecheM2 hoeheCm : Nat) (unterkellert mehrgeschossig : Bool) :
    Option Bool :=
  if Datum.lt stichtag seit2018 then none
  else some (decide (flaecheM2 ≤ if Datum.lt stichtag seit2026 then 50 else 60) && decide (hoeheCm ≤ 400) &&
    !unterkellert && !mehrgeschossig)

theorem mobilheim_groesse :
    mobilheimGroesseOk ⟨2026, 12, 23⟩ 60 400 false false = some true ∧
      mobilheimGroesseOk ⟨2026, 12, 23⟩ 61 400 false false = some false ∧
      mobilheimGroesseOk ⟨2026, 12, 23⟩ 60 401 false false = some false ∧
      mobilheimGroesseOk ⟨2026, 12, 23⟩ 60 400 true false = some false ∧
      mobilheimGroesseOk ⟨2026, 12, 23⟩ 60 400 false true = some false := by
  decide

theorem mobilheim_groesse_stichtag :
    mobilheimGroesseOk ⟨2017, 12, 31⟩ 40 300 false false = none ∧
      mobilheimGroesseOk ⟨2018, 1, 1⟩ 50 400 false false = some true ∧
      mobilheimGroesseOk ⟨2026, 7, 10⟩ 51 400 false false = some false ∧
      mobilheimGroesseOk ⟨2026, 7, 11⟩ 51 400 false false = some true := by
  decide

/-! ## Gültigkeit der Bewilligung (§ 5 Abs 1) -/

/-- Liegt die Verwirklichung in der Frist mit dem rechnerischen Ende `ende`? Bis dahin `ja`. Danach: ohne Verschiebungsrahmen (`rahmen = none`) bis zum spätesten Ende nach § 33 Abs 2 AVG oder Art 5 EuFrÜb `offen`; mit Rahmen nach dessen Regel. Vor 2000 `offen` bis vier Tage nach dem Ende. -/
def fristLauf (rahmen : Option Regel) (k : Fristkalender) (ende tag : Datum) : Wertung :=
  if Datum.le tag ende then .ja
  else if ende.jahr < 2000 then inFristVerschiebungOffen k ende tag
  else match rahmen with
    | none => (Ende.aus ende.toTag
        (Nat.max (Regel.ende .avg33 k ende.toTag).spaet (Regel.ende .art5 k ende.toTag).spaet)).rechtzeitig tag.toTag
    | some r => (r.ende k ende.toTag).rechtzeitig tag.toTag

/-- § 5 Abs 1: Ist das Vorhaben rechtzeitig verwirklicht? `rechtskraft` bestimmt die Fassung: seit 1. Jänner 2018 drei Jahre, jede Verlängerung drei weitere; vom 11. September 1981 bis 31. Dezember 2017 zwei Jahre, höchstens eine Verlängerung um zwei (mehr: `offen`); davor `offen`. `rechtsmittelErhoben`: Revision an den VwGH oder Beschwerde an den VfGH (seit 2018 unterbricht sie die Frist; ist das nicht sicher verneint, wird aus `nein` `offen`). `rahmen`: die Regel für ein Fristende an einem freien Tag, `none` = ungeklärt. Eine nach altem Recht versäumte Frist, die erst nach dem 31. Dezember 2017 endet, ist `offen` (keine Übergangsregel). -/
def gueltigFrist (rechtskraft verwirklicht : Datum) (verlaengerungen : Nat) (rechtsmittelErhoben : Option Bool)
    (rahmen : Option Regel) (k : Fristkalender) : Wertung :=
  if Datum.lt rechtskraft ⟨1981, 9, 11⟩ then .offen
  else if Datum.lt rechtskraft seit2018 then
    if 1 < verlaengerungen then .offen
    else
      match fristLauf rahmen k (Datum.plusJahre rechtskraft (2 * (1 + verlaengerungen))) verwirklicht with
      | .nein =>
        if (Datum.plusJahre rechtskraft (2 * (1 + verlaengerungen))).jahr < 2018 then .nein else .offen
      | w => w
  else
    neinWirdOffen (fristLauf rahmen k (Datum.plusJahre rechtskraft (3 * (1 + verlaengerungen))) verwirklicht)
      (rechtsmittelErhoben != some false)

theorem gueltig_grenze :
    gueltigFrist ⟨2023, 3, 2⟩ ⟨2026, 3, 2⟩ 0 (some false) none argKalender = .ja ∧
      gueltigFrist ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ 0 (some false) none argKalender = .nein ∧
      gueltigFrist ⟨2023, 3, 2⟩ ⟨2029, 3, 2⟩ 1 (some false) none argKalender = .ja ∧
      gueltigFrist ⟨2023, 3, 2⟩ ⟨2029, 3, 3⟩ 1 (some false) none argKalender = .nein := by
  decide +kernel

/-- Mit oder ohne bekanntes Rechtsmittel: nur das sicher verneinte macht aus dem Ablauf ein `nein`. -/
theorem gueltig_rechtsmittel :
    gueltigFrist ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ 0 (some true) none argKalender = .offen ∧
      gueltigFrist ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ 0 none none argKalender = .offen ∧
      gueltigFrist ⟨2023, 3, 2⟩ ⟨2026, 3, 2⟩ 0 none none argKalender = .ja := by
  decide +kernel

/-- Das rechnerische Ende 1. Jänner 2025 (Mittwoch) ist ein Feiertag: ohne Rahmen ist eine Verwirklichung am 2. Jänner offen, mit § 33 Abs 2 AVG rechtzeitig, ohne Verschiebung zu spät. -/
theorem gueltig_verschiebung_offen :
    gueltigFrist ⟨2022, 1, 1⟩ ⟨2025, 1, 1⟩ 0 (some false) none argKalender = .ja ∧
      gueltigFrist ⟨2022, 1, 1⟩ ⟨2025, 1, 2⟩ 0 (some false) none argKalender = .offen ∧
      gueltigFrist ⟨2022, 1, 1⟩ ⟨2025, 1, 3⟩ 0 (some false) none argKalender = .nein ∧
      gueltigFrist ⟨2022, 1, 1⟩ ⟨2025, 1, 2⟩ 0 (some false) (some .avg33) argKalender = .ja ∧
      gueltigFrist ⟨2022, 1, 1⟩ ⟨2025, 1, 2⟩ 0 (some false) (some .keine) argKalender = .nein ∧
      gueltigFrist ⟨2023, 12, 24⟩ ⟨2026, 12, 25⟩ 0 (some false) none argKalender = .offen := by
  decide +kernel

/-- Bewilligungen vor 2018: zwei Jahre, eine Verlängerung um zwei Jahre. Fristen vor 2000 (Kalender erst ab 2000) sind in den ersten Tagen nach dem Ende `offen`. -/
theorem gueltig_alt :
    gueltigFrist ⟨1995, 6, 1⟩ ⟨1997, 6, 1⟩ 0 (some false) none argKalender = .ja ∧
      gueltigFrist ⟨1995, 6, 1⟩ ⟨1997, 6, 4⟩ 0 (some false) none argKalender = .offen ∧
      gueltigFrist ⟨1995, 6, 1⟩ ⟨1997, 7, 1⟩ 0 (some false) none argKalender = .nein ∧
      gueltigFrist ⟨1995, 6, 1⟩ ⟨1999, 6, 1⟩ 1 (some false) none argKalender = .ja ∧
      gueltigFrist ⟨1995, 6, 1⟩ ⟨1999, 6, 1⟩ 2 (some false) none argKalender = .offen ∧
      gueltigFrist ⟨1981, 9, 10⟩ ⟨1982, 1, 1⟩ 0 (some false) none argKalender = .offen ∧
      gueltigFrist ⟨2016, 6, 1⟩ ⟨2018, 7, 2⟩ 0 (some false) none argKalender = .offen ∧
      gueltigFrist ⟨2014, 6, 1⟩ ⟨2016, 7, 1⟩ 0 (some false) none argKalender = .nein ∧
      gueltigFrist ⟨2018, 1, 1⟩ ⟨2021, 1, 1⟩ 0 (some false) none argKalender = .ja ∧
      gueltigFrist ⟨1981, 9, 11⟩ ⟨1982, 1, 1⟩ 0 (some false) none argKalender = .ja ∧
      gueltigFrist ⟨2015, 6, 1⟩ ⟨2017, 7, 1⟩ 0 (some false) none argKalender = .nein ∧
      gueltigFrist ⟨2015, 6, 1⟩ ⟨2019, 7, 1⟩ 1 (some false) none argKalender = .offen ∧
      gueltigFrist ⟨1997, 6, 1⟩ ⟨1999, 7, 1⟩ 0 (some false) none argKalender = .nein ∧
      gueltigFrist ⟨1998, 6, 1⟩ ⟨2000, 6, 2⟩ 0 (some false) (some .keine) argKalender = .nein ∧
      gueltigFrist ⟨1997, 6, 1⟩ ⟨1999, 6, 2⟩ 0 (some false) (some .keine) argKalender = .offen := by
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

/-- § 19 Abs 2, Satz 1: Höchststrafe in Euro für eine am `tatzeit` begangene Tat; vor 2018 `none`. -/
def strafeEuro (tatzeit : Datum) (kategorie : Kategorie) : Option Nat :=
  if Datum.lt tatzeit seit2018 then none
  else some (match kategorie with
    | .abE => 14000
    | .h => 3000
    | .fG => 700)

theorem strafe_kategorie :
    strafeEuro ⟨2026, 12, 23⟩ .abE = some 14000 ∧ strafeEuro ⟨2026, 12, 23⟩ .h = some 3000 ∧
      strafeEuro ⟨2018, 1, 1⟩ .fG = some 700 ∧ strafeEuro ⟨2017, 12, 31⟩ .fG = none := by
  decide

/-- Beispiel (Stichtag 23. Dezember 2026): zehn Standplätze, fünf davon Mobilheime (an der Kante), vier Dauerstandplätze (unter der Kante), Verwirklichung genau drei Jahre nach Rechtskraft. -/
theorem beispiel_platz_vbg :
    mobilheimAnteilOk ⟨2026, 12, 23⟩ 5 10 = some true ∧ dauerAnteilOk ⟨2026, 12, 23⟩ false 4 10 none = some true ∧
      gueltigFrist ⟨2023, 3, 2⟩ ⟨2026, 3, 2⟩ 0 (some false) none argKalender = .ja ∧
      strafeEuro ⟨2026, 12, 23⟩ .h = some 3000 ∧
      mobilheimGroesseOk ⟨2026, 12, 23⟩ 60 400 false false = some true ∧
      mobilheimGroesseOk ⟨2026, 12, 23⟩ 61 400 false false = some false := by
  decide +kernel

end AustrianLawLean.VbgCampG.Bewilligung
