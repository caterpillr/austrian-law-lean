import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.BRPG.Pruefung

/-!
# Berufsreifeprüfung: Ansuchen, Prüfungskommission und Termine (§§ 4 bis 7 BRPG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Berufsreifeprüfungsgesetz (BRPG), BGBl. I Nr. 68/1997
(Gesetzesnummer `10010064`): § 4 (`NOR40192070`, seit 2. April 2017), § 5 (`NOR40197021`, seit 1. September 2018), § 6
(`NOR40197022`, seit 1. September 2018), § 7 (`NOR40192072`, seit 2. April 2017).

Zitate:
* **§ 4 Abs 1 BRPG:** „Das Ansuchen um Zulassung zur Berufsreifeprüfung ist bei der öffentlichen oder mit dem
  Öffentlichkeitsrecht ausgestatteten höheren Schule einzubringen, vor deren Prüfungskommission der Prüfungskandidat die
  Berufsreifeprüfung abzulegen wünscht. An der Schule müssen die für die abzulegenden Teilprüfungen erforderlichen
  Fachprüfer zur Verfügung stehen.“
* **§ 4 Abs 2 BRPG** (Auszug): „Das Ansuchen hat zu enthalten: 1. den Nachweis der persönlichen Voraussetzungen gemäß
  § 1 Abs. 1 sowie des Geburtsdatums“, Z 3 die Wahl, ob die Teilprüfung „Lebende Fremdsprache“ schriftlich oder mündlich
  abgelegt wird, Z 4 die Angaben zur Teilprüfung aus dem Fachbereich, Z 5 gegebenenfalls die in Aussicht genommene
  Anerkennung, Z 6 „den beabsichtigten Zeitpunkt der vor der Prüfungskommission (§ 5) abzulegenden Teilprüfungen“.
* **§ 4 Abs 5 BRPG:** „Nach der Zulassung zur Berufsreifeprüfung ist ein Wechsel der Prüfungskommission nicht mehr
  zulässig.“
* **§ 5 Abs 2 Satz 1 bis 3 BRPG:** „Vorsitzender ist der Leiter jener Schule, an der die Anmeldung zur
  Berufsreifeprüfung (§ 4 Abs. 1) erfolgt ist. Der Schulleiter oder bei Schulen, die an einem Schulcluster beteiligt
  sind, der Leiter des Schulclusters kann die Vorsitzführung einem Lehrer der betreffenden Schule übertragen. Werden
  Teilprüfungen im Rahmen einer Reifeprüfung abgelegt (§ 6 Abs. 3), so obliegt dem Vorsitzenden der
  Reifeprüfungskommission auch bezüglich der Durchführung dieser Teilprüfung(en) die Vorsitzführung.“
* **§ 6 Abs 1 Satz 2 BRPG:** „Die Festlegung der Prüfungstermine von schriftlichen Klausurarbeiten hat hinsichtlich der
  Teilprüfungen „Deutsch“, „Mathematik (bzw. Mathematik und angewandte Mathematik)“ und „Lebende Fremdsprache“
  (Englisch, Französisch, Spanisch, Italienisch; in weiteren Sprachen nach Maßgabe einer Verordnung des zuständigen
  Bundesministers) gemäß § 3 Abs. 1 Z 1 bis 3 durch den zuständigen Bundesminister, hinsichtlich der übrigen
  Teilprüfungen durch den Vorsitzenden zu erfolgen, welcher Wünschen des Prüfungskandidaten nach Möglichkeit zu
  entsprechen hat.“
* **§ 7 Abs 2 BRPG:** „Nach Entgegennahme der Aufgabenstellung ist ein Rücktritt nicht mehr zulässig. Die Teilprüfung ist
  zu beurteilen.“ (Abs 3: „Vorgetäuschte Leistungen sind nicht zu beurteilen.“)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Verbot des Kommissionswechsels steht seit 1. September 2000 (BGBl. I Nr. 52/2000, § 12 Abs 3); der Schulclusterleiter
seit 1. September 2018 (§ 12 Abs 14 Z 2, `NOR40197021`). `uebertragbar` nimmt den Tag der Übertragung als `stichtag`,
`wechselZulaessig` den Tag des Wunsches. Bis 31. März 2017 legte der Vorsitzende alle Prüfungstermine fest (§ 6 Abs 1
alt, `NOR40100904`; `terminOrgan`). Die übrigen Regeln sind nach der geltenden Fassung modelliert.

**Schuljahr 2019/2020:** § 11d (`NOR40221380`, BGBl. I Nr. 13/2020, außer Kraft seit BGBl. I Nr. 2/2026) erlaubte dem Bundesminister, für dieses
Schuljahr durch Verordnung Ausnahmen von den §§ 5, 6 und 8a zu regeln (Kommissionen, Termine, Prüfungsvorgang). Die
Verordnung über die abschließenden Prüfungen im Schuljahr 2019/20 (BGBl. II Nr. 167/2020) regelt den Haupttermin; ihr § 5 Abs 4
erklärt für die Prüfungskommissionen der Berufsreifeprüfung § 5 des Gesetzes für anwendbar, § 6 setzt eigene Termine. Spätere
Änderungen dieser Verordnung sind nicht gelesen. Das Modell gibt für das Schuljahr 2019/2020 bei `terminOrgan`, `uebertragbar` und
`vorsitz` nichts an (`schuljahr2019`).

## Rechtsprechung

Abfrage am 26. Dezember 2026 (`BRPG 1997` §§ 4 bis 7): keine Rechtssätze der Höchstgerichte. **BVwG W111 2311459-2**
(8. 7. 2025, `ECLI:AT:BVWG:2025:W111.2311459.2.00`, Verwaltungsgericht) betraf den Rechtsweg gegen eine Ablehnung der
Zulassung; im Modell nicht ausgewertet. Entscheidungstexte: nur die in `BRPG.Widerspruch` genannten Suchen; die Treffer sind, soweit nicht dort genannt, nicht gelesen.

## Befunde

* **Wer vor dem Abschluss seiner Ausbildung ansucht:** § 4 Abs 3 erlaubt bis zu drei Teilprüfungen vorher, Abs 2 Z 1
  verlangt aber den Nachweis der Voraussetzungen des § 1 Abs 1 schon im Ansuchen. Die Wortlautfrage ist offen: Bei noch
  nicht abgeschlossener Ausbildung ist das Ansuchen ohne Nachweis `offen`, bei abgeschlossener unvollständig
  (Beispiel in `ansuchen_ausgaenge`; allgemein gezeigt ist nur, dass es nie vollständig ist:
  `ohne_nachweis_nie_vollstaendig`).
* **Rücktritt vor der Entgegennahme:** Der Text verbietet ihn erst danach; vorher sagt er nichts (`none`).

## Nicht modelliert

* Die Entscheidung über die Zulassung (§ 4 Abs 4: der Vorsitzende), die Bestellung der Prüfer (§ 5 Abs 3), Ort,
  Öffentlichkeit und Protokoll (§ 6 Abs 2 und 4), die Folge eines unvollständigen Ansuchens (nicht geregelt).
* Zeugnisse (§ 7 Abs 5, § 9a, Anlagen 1 und 2: Vordrucke).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6 Abs 1, 7 Abs 2 BRPG (Ansuchen, Kommission, Termine, Rücktritt) | `ohne_nachweis_nie_vollstaendig`, `kein_wechsel_nach_zulassung`, `uebertragbar_grenzen`

namespace AustrianLawLean.BRPG.Kommission

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BRPG.Pruefung (Teilpruefung)

/-! ## Wo das Ansuchen einzubringen ist (§ 4 Abs 1) -/

/-- Eine Schule als Einbringungsstelle. -/
structure Schule where
  hoehereSchule : Bool
  /-- öffentlich oder mit Öffentlichkeitsrecht ausgestattet -/
  oeffentlichOderOeffentlichkeitsrecht : Bool
  /-- stehen die erforderlichen Fachprüfer zur Verfügung? -/
  fachprueferVorhanden : Bool

/-- § 4 Abs 1: Kann das Ansuchen dort eingebracht werden? -/
def zustaendigeSchule (s : Schule) : Bool :=
  s.hoehereSchule && s.oeffentlichOderOeffentlichkeitsrecht && s.fachprueferVorhanden

example : zustaendigeSchule ⟨true, true, true⟩ = true ∧ zustaendigeSchule ⟨true, true, false⟩ = false ∧
    zustaendigeSchule ⟨false, true, true⟩ = false ∧ zustaendigeSchule ⟨true, false, true⟩ = false := by decide

/-! ## Inhalt des Ansuchens (§ 4 Abs 2) -/

/-- Welche Angaben ein Ansuchen enthält. -/
structure Ansuchen where
  /-- Nachweis der persönlichen Voraussetzungen des § 1 Abs 1 -/
  nachweisVoraussetzungen : Bool
  geburtsdatum : Bool
  /-- Wahl der Prüfungsform der Lebenden Fremdsprache (Z 3) -/
  fremdspracheForm : Bool
  /-- Angaben zur Fachbereichsprüfung (Z 4) -/
  angabenFachbereich : Bool
  /-- beabsichtigter Zeitpunkt der Teilprüfungen (Z 6) -/
  zeitpunkt : Bool
  /-- ist die Ausbildung bzw. Prüfung nach § 1 Abs 1 schon abgeschlossen? -/
  ausbildungAbgeschlossen : Bool
  /-- entfällt die Fremdsprache (§ 3 Abs 2) oder wird sie anerkannt (§ 8b)? -/
  fremdspracheEntbehrlich : Bool
  /-- entfällt der Fachbereich (§ 3 Abs 2) oder wird er anerkannt (§ 8b)? -/
  fachbereichEntbehrlich : Bool

/-- Eine Pflichtangabe: vorhanden `ja`; fehlt sie, `nein`, außer die Teilprüfung entfällt oder wird anerkannt (dann
    regelt der Text den Fall nicht: `offen`). -/
def angabe (vorhanden entbehrlich : Bool) : Wertung :=
  if vorhanden then .ja else if entbehrlich then .offen else .nein

/-- § 4 Abs 2: Ist das Ansuchen vollständig? Fehlt der Nachweis nach § 1 Abs 1, obwohl die Ausbildung abgeschlossen ist,
    `nein`; ist sie noch nicht abgeschlossen, `offen` (§ 4 Abs 3 erlaubt Teilprüfungen vorher). Z 5 („gegebenenfalls“)
    ist keine Pflichtangabe. -/
def vollstaendig (a : Ansuchen) : Wertung :=
  Wertung.und (.ofBool (a.geburtsdatum && a.zeitpunkt))
    (Wertung.und (angabe a.fremdspracheForm a.fremdspracheEntbehrlich)
      (Wertung.und (angabe a.angabenFachbereich a.fachbereichEntbehrlich)
        (angabe a.nachweisVoraussetzungen (!a.ausbildungAbgeschlossen))))

/-- **Ohne Nachweis ist das Ansuchen nie sicher vollständig.** -/
theorem ohne_nachweis_nie_vollstaendig (a : Ansuchen) (h : a.nachweisVoraussetzungen = false) :
    vollstaendig a ≠ .ja := by
  have und_ja : ∀ x y : Wertung, Wertung.und x y = .ja → y = .ja := by
    intro x y; cases x <;> cases y <;> decide
  intro hc
  have h4 := und_ja _ _ (und_ja _ _ (und_ja _ _ hc))
  cases hb : a.ausbildungAbgeschlossen <;> simp [angabe, h, hb] at h4

/-- Alles angegeben, Ausbildung abgeschlossen. -/
def musterAnsuchen : Ansuchen := ⟨true, true, true, true, true, true, false, false⟩

theorem ansuchen_ausgaenge :
    vollstaendig musterAnsuchen = .ja ∧
    vollstaendig { musterAnsuchen with nachweisVoraussetzungen := false } = .nein ∧
    vollstaendig { musterAnsuchen with nachweisVoraussetzungen := false, ausbildungAbgeschlossen := false } = .offen ∧
    vollstaendig { musterAnsuchen with geburtsdatum := false } = .nein ∧
    vollstaendig { musterAnsuchen with zeitpunkt := false } = .nein ∧
    vollstaendig { musterAnsuchen with fremdspracheForm := false } = .nein ∧
    vollstaendig { musterAnsuchen with fremdspracheForm := false, fremdspracheEntbehrlich := true } = .offen ∧
    vollstaendig { musterAnsuchen with angabenFachbereich := false } = .nein ∧
    vollstaendig { musterAnsuchen with angabenFachbereich := false, fachbereichEntbehrlich := true } = .offen := by
  decide

/-! ## Wechsel der Kommission (§ 4 Abs 5) -/

/-- § 4 Abs 5: Ist am Tag `tag` ein Wechsel der Prüfungskommission zulässig? Nach der Zulassung nie; davor und vor dem
    1. September 2000 sagt das Modell nichts. -/
def wechselZulaessig (tag : Datum) (zugelassen : Bool) : Option Bool :=
  if Datum.lt tag ⟨2000, 9, 1⟩ then none else if zugelassen then some false else none

/-- **Nach der Zulassung ist der Wechsel ausgeschlossen.** -/
theorem kein_wechsel_nach_zulassung (t : Datum) : wechselZulaessig t true ≠ some true := by
  unfold wechselZulaessig
  split <;> simp

example : wechselZulaessig ⟨2026, 12, 26⟩ true = some false ∧ wechselZulaessig ⟨2026, 12, 26⟩ false = none ∧
    wechselZulaessig ⟨2000, 8, 31⟩ true = none := by decide

/-! ## Vorsitz (§ 5 Abs 2) -/

/-- Wer den Vorsitz führt. -/
inductive Vorsitz where
  /-- der Leiter der Schule, an der die Anmeldung erfolgte -/
  | schulleiter
  /-- ein Lehrer der Schule, dem die Vorsitzführung übertragen wurde -/
  | uebertragenerLehrer
  /-- der Vorsitzende der Reifeprüfungskommission -/
  | reifevorsitzender
  deriving DecidableEq, Repr

/-- Wer die Vorsitzführung übertragen darf. -/
inductive Uebertragender where
  | schulleiter
  | clusterleiter
  | andere
  deriving DecidableEq, Repr

/-! ## Schuljahr 2019/2020 (§ 11d) -/

/-- § 11d (außer Kraft): Liegt der Tag im Schuljahr 2019/2020, für das eine Verordnung von den §§ 5, 6 und 8a abweichen
    konnte? Vom 2. September 2019 bis 13. September 2020: der früheste Beginn dieses und der späteste Beginn des nächsten
    Schuljahres (erster bzw. zweiter Montag im September, je nach Bundesland). -/
def schuljahr2019 (tag : Datum) : Bool := Datum.le ⟨2019, 9, 2⟩ tag && Datum.lt tag ⟨2020, 9, 14⟩

/-! ## Vorsitzführung (§ 5 Abs 2) -/

/-- § 5 Abs 2 Satz 2: Darf diese Person am `stichtag` die Vorsitzführung an einen Lehrer der Schule übertragen? Der Clusterleiter erst
    seit 1. September 2018 und nur bei Schulen im Cluster. `none` im Schuljahr 2019/2020 (§ 11d). -/
def uebertragbar (stichtag : Datum) (wer : Uebertragender) (schuleImCluster anLehrerDerSchule : Bool) : Option Bool :=
  if schuljahr2019 stichtag then none
  else some (anLehrerDerSchule &&
    match wer with
    | .schulleiter => true
    | .clusterleiter => schuleImCluster && Datum.le ⟨2018, 9, 1⟩ stichtag
    | .andere => false)

/-- § 5 Abs 2: Vorsitz für eine Teilprüfung am `stichtag`. `none` im Schuljahr 2019/2020 (§ 11d). -/
def vorsitz (stichtag : Datum) (imRahmenDerReifepruefung uebertragen : Bool) : Option Vorsitz :=
  if schuljahr2019 stichtag then none
  else some (if imRahmenDerReifepruefung then .reifevorsitzender
    else if uebertragen then .uebertragenerLehrer else .schulleiter)

/-- Außerhalb des Schuljahres 2019/2020 geht im Rahmen der Reifeprüfung deren Vorsitz vor, auch nach einer Übertragung. -/
theorem reife_vorsitz (s : Datum) (u : Bool) (h : schuljahr2019 s = false) : vorsitz s true u = some .reifevorsitzender := by
  simp [vorsitz, h]

example : vorsitz ⟨2027, 1, 15⟩ false false = some .schulleiter ∧ vorsitz ⟨2027, 1, 15⟩ false true = some .uebertragenerLehrer ∧
    vorsitz ⟨2019, 9, 1⟩ false false = some .schulleiter ∧ vorsitz ⟨2019, 9, 2⟩ false false = none ∧
    vorsitz ⟨2020, 9, 13⟩ true false = none ∧ vorsitz ⟨2020, 9, 14⟩ false true = some .uebertragenerLehrer := by decide

theorem uebertragbar_grenzen :
    uebertragbar ⟨2026, 12, 26⟩ .schulleiter false true = some true ∧
    uebertragbar ⟨2026, 12, 26⟩ .schulleiter false false = some false ∧
    uebertragbar ⟨2018, 9, 1⟩ .clusterleiter true true = some true ∧
    uebertragbar ⟨2018, 8, 31⟩ .clusterleiter true true = some false ∧
    uebertragbar ⟨2026, 12, 26⟩ .clusterleiter false true = some false ∧
    uebertragbar ⟨2026, 12, 26⟩ .andere true true = some false ∧
    uebertragbar ⟨2020, 3, 16⟩ .schulleiter false true = none ∧
    uebertragbar ⟨2019, 9, 1⟩ .schulleiter false true = some true := by decide

/-! ## Wer die Termine der Klausurarbeiten festlegt (§ 6 Abs 1) -/

inductive Terminorgan where
  | bundesminister
  | vorsitzender
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Satz 2 (seit 1. April 2017, § 12 Abs 7 Z 2): Wer legt den Termin einer schriftlichen Klausurarbeit fest? `genannteSprache`: Englisch,
    Französisch, Spanisch, Italienisch oder eine durch Verordnung bestimmte Sprache. Eine andere Sprache gehört zu den
    ‚übrigen Teilprüfungen‘, für die der Vorsitzende festlegt. Mündliche Prüfungen regelt der Satz nicht. Von 1. September 2008 bis 31. März 2017 legte der
    Vorsitzende alle Termine fest (`NOR40100904`); davor keine Angabe. -/
def terminOrgan (stichtag : Datum) (t : Teilpruefung) (genannteSprache : Bool) : Option Terminorgan :=
  if Datum.lt stichtag ⟨2008, 9, 1⟩ || schuljahr2019 stichtag then none
  else if Datum.lt stichtag ⟨2017, 4, 1⟩ then some .vorsitzender
  else match t with
  | .deutsch | .mathematik => some .bundesminister
  | .fremdsprache => if genannteSprache then some .bundesminister else some .vorsitzender
  | .fachbereich => some .vorsitzender

example : terminOrgan ⟨2027, 1, 15⟩ .deutsch false = some .bundesminister ∧
    terminOrgan ⟨2027, 1, 15⟩ .mathematik false = some .bundesminister ∧
    terminOrgan ⟨2027, 1, 15⟩ .fremdsprache true = some .bundesminister ∧
    terminOrgan ⟨2027, 1, 15⟩ .fremdsprache false = some .vorsitzender ∧
    terminOrgan ⟨2027, 1, 15⟩ .fachbereich false = some .vorsitzender ∧
    terminOrgan ⟨2017, 3, 31⟩ .deutsch false = some .vorsitzender ∧
    terminOrgan ⟨2017, 4, 1⟩ .deutsch false = some .bundesminister ∧
    terminOrgan ⟨2008, 8, 31⟩ .deutsch false = none ∧
    terminOrgan ⟨2019, 9, 1⟩ .deutsch false = some .bundesminister ∧ terminOrgan ⟨2019, 9, 2⟩ .deutsch false = none ∧
    terminOrgan ⟨2020, 9, 13⟩ .deutsch false = none ∧ terminOrgan ⟨2020, 9, 14⟩ .deutsch false = some .bundesminister := by decide

/-! ## Rücktritt und Beurteilung (§ 7 Abs 2 und 3) -/

/-- § 7 Abs 2 Satz 1: Ist ein Rücktritt zulässig? Nach der Entgegennahme der Aufgabenstellung nicht; vorher sagt der
    Text nichts (`none`). -/
def ruecktrittZulaessig (aufgabeEntgegengenommen : Bool) : Option Bool :=
  if aufgabeEntgegengenommen then some false else none

/-- § 7 Abs 2 Satz 2 und Abs 3: Ist die Teilprüfung zu beurteilen? Vorgetäuschte Leistungen nicht. -/
def zuBeurteilen (aufgabeEntgegengenommen vorgetaeuscht : Bool) : Option Bool :=
  if vorgetaeuscht then some false else if aufgabeEntgegengenommen then some true else none

theorem ruecktritt_ausgaenge :
    ruecktrittZulaessig true = some false ∧ ruecktrittZulaessig false = none ∧ zuBeurteilen true false = some true ∧
    zuBeurteilen true true = some false ∧ zuBeurteilen false false = none := by decide

end AustrianLawLean.BRPG.Kommission
