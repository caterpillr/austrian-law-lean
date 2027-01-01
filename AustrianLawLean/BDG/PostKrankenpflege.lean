import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte im Post- und Fernmeldewesen und im Krankenpflegedienst: Ernennung, Befristung, Amtstitel (§§ 228 bis 231c BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 228 (`NOR12116432`), § 229 (`NOR40265564`), § 230 (`NOR40185513`), § 230a (`NOR12116435`),
§ 230b (`NOR40093386`), § 231 (`NOR40215928`), § 231a (`NOR40274157`), § 231b (`NOR40060979`), § 231c (`NOR40185514`).
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979). Die Fassungsliste zum 1. September 2028
nennt für diese Paragrafen dieselben Dokumente; eine Novelle vom Dezember 2026 dazu zeigt sie nicht.
Personenkreis: Beamtinnen und Beamte des Bundes im PTA-Bereich (Post und Telekom) und im Krankenpflegedienst; nicht Vertragsbedienstete,
Landes- und Gemeindebeamte, Richterinnen und Richter. Für die Beamten der Fernmeldebehörde gilt daneben § 249b (hier nicht gerechnet).

Zitate:
* **§ 228 Abs 3 BDG:** „Auf Planstellen der Besoldungsgruppe „Beamte des Post- und Fernmeldewesens“ dürfen nur Beamte ernannt werden, die dieser Besoldungsgruppe bereits angehören.“
* **§ 230a Abs 5 Satz 1 BDG:** „Hat der Beamte zeitlich befristete Funktionen derselben Dienstzulagengruppe durch zehn Jahre ausgeübt, wird diese Ernennung von Gesetzes wegen unbefristet.“
* **§ 230b Abs 1 BDG:** „Die Zeit eines mindestens einjährigen Karenzurlaubes nach § 75 ist auf Antrag für zeitabhängige Rechte zu berücksichtigen, wenn …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §N" --gericht Vwgh --text` für §§ 229 (63 Treffer, Text nicht gelesen), 230a (3), 230b (0),
231a (2). Zu §§ 228, 230, 231, 231b, 231c nicht abgefragt.
* **VwGH 2008/12/0152 (ECLI:AT:VWGH:2012:2008120152.X03):** Ist der Intimierung keine Befristung zu entnehmen, liegt eine unbefristete
  Ernennung vor; § 230a Abs 1 ordnet nur an, dass eine befristete Ernennung höchstens fünf Jahre dauert, nicht wie lange.
* **VwGH 93/12/0086 (ECLI:AT:VWGH:1995:1993120086.X02):** Zum Krankenpflegefachdienst muss sich die Tätigkeit auf die Krankenpflege beziehen
  (früheres Berufsrecht, KrPflG); nicht angewandt, weil das Berufsrecht seither ersetzt wurde.

## Spannungen

**Reine Wortlautfragen.**
* § 229 Abs 1 lässt Zeiten in „gleichwertigen oder höheren“ Verwendungen zählen und ordnet den Gruppen A bis P 5 mehrere PT-Gruppen zu.
  Das Modell rechnet: Zeit zählt, wenn die beste zugeordnete PT-Gruppe nicht schlechter ist als die verlangte.
* § 231a Abs 1 Z 1 lit b nennt weiter das MTD-Gesetz, BGBl. Nr. 460/1992. Es ist bis auf § 3 Abs 5 mit Ablauf des 31. August 2024 außer Kraft
  getreten (§ 60 Abs 3 MTD-Gesetz 2024, `NOR40264065`); das neue Gesetz nennt § 231a nicht. Ob die Voraussetzungen nach dem neuen Gesetz
  genügen, sagt § 231a nicht; die Eingabe `berufsvoraussetzungen` lässt es offen. Das MTF-SHD-G steht im RIS als geltend.

## Annahmen und Lesarten

* Besoldungsdienstalter in Monaten: 13 Jahre 6 Monate sind 162, 18 Jahre 6 Monate 222, 21 Jahre 6 Monate 258, 26 Jahre 6 Monate 318.
* § 230a Abs 5: zehn Jahre sind 120 Monate in derselben Dienstzulagengruppe.
* § 230 Abs 2: Die Zeilen für PT 2 (ohne Hochschulbildung), PT 3 und PT 4 gelten nach der Tabelle für Beamte in Generaldirektion, Direktion,
  PTA-Informationsservice und Telekom-Rechnungsstelle.

## Nicht modelliert

* Die Verordnung nach § 229 Abs 3 (Zuordnung der Organisationseinheiten, nicht gelesen) und die Anlage 1
  (`AustrianLawLean.BDG.Anlage1Uebrige`).
* Die Zulassung zu den Berufen nach GuKG, MTD-Gesetz und Hebammengesetz (Eingabe).

Mutationsprüfung (`tools/mutiere.py`): 210 gültige Mutanten, alle getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 228 bis 231c BDG (PTA-Beamte, Krankenpflegedienst), VwGH 2008/12/0152 | `bdg_post_nur_wer_schon_dabei_ist`, `bdg_pta_befristung_wird_unbefristet`, `bdg_krankenpflege_ohne_ausuebung_nicht`

namespace AustrianLawLean.BDG.PostKrankenpflege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## PTA-Bereich (§§ 228 bis 231) -/

/-- § 228 Abs 3: Darf jemand auf eine Planstelle der Besoldungsgruppe der Post- und Fernmeldebeamten ernannt werden? Notwendig ist, ihr
    schon anzugehören; daraus allein folgt noch keine Ernennung.
    @key p228/abs3 -/
def postPlanstelle (gehoertSchonAn : Bool) : Wertung := if gehoertSchonAn then .offen else .nein

/-- Befund: Wer nicht schon Post- oder Fernmeldebeamter ist, kann es nicht mehr werden. -/
theorem bdg_post_nur_wer_schon_dabei_ist : postPlanstelle false = .nein ∧ postPlanstelle true ≠ .nein := by decide
example : postPlanstelle true = .offen ∧ postPlanstelle false = .nein := by decide

/-- Gruppen aus anderen Besoldungsgruppen mit ihrer Zuordnung zu PT-Gruppen (§ 229 Abs 1 Satz 2). -/
inductive Gruppe where
  /-- Beamte A oder Entlohnungsgruppe a. -/
  | a
  | b
  | c
  | d
  | e
  | p1
  | p2
  | p3
  | p4
  | p5
  deriving DecidableEq, Repr

/-- § 229 Abs 1 Satz 2: die zugeordneten PT-Gruppen (1 ist die höchste).
    @key p229/abs1/s1/satz2 @key p229/abs1/z3/s1 -/
def ptZuordnung : Gruppe → List Nat
  | .a => [1, 2]
  | .b => [2, 3, 4]
  | .c => [5, 6]
  | .d => [7, 8]
  | .e => [9]
  | .p1 => [6]
  | .p2 => [7]
  | .p3 => [7, 8]
  | .p4 => [8]
  | .p5 => [9]

/-- § 229 Abs 1 und 2: Zählt Zeit aus dieser Gruppe als Zeit in der verlangten PT-Gruppe `verlangt` (kleiner ist höher)? Gleichwertig oder
    höher: die beste zugeordnete Gruppe ist nicht schlechter. `verwendungGleichwertig`: die Tätigkeit entspricht (Einstufung und
    Tätigkeit, oder nach Abs 2 ständig betraut).
    @key p229/abs1/satz1 @key p229/abs1/z2 @key p229/abs1/z3/satz1 @key p229/abs1/s1/satz1 @key p229/abs2 -/
def zeitZaehlt (g : Gruppe) (verlangt : Nat) (verwendungGleichwertig : Bool) : Bool :=
  verwendungGleichwertig && (ptZuordnung g).any (fun p => decide (p ≤ verlangt))

example : zeitZaehlt .a 1 true = true ∧ zeitZaehlt .b 1 true = false ∧ zeitZaehlt .b 2 true = true ∧ zeitZaehlt .c 4 true = false ∧
    zeitZaehlt .c 5 true = true ∧ zeitZaehlt .d 6 true = false ∧ zeitZaehlt .d 7 true = true ∧ zeitZaehlt .e 9 true = true ∧
    zeitZaehlt .e 8 true = false ∧ zeitZaehlt .p1 6 true = true ∧ zeitZaehlt .p1 5 true = false ∧ zeitZaehlt .p2 7 true = true ∧
    zeitZaehlt .p2 6 true = false ∧ zeitZaehlt .p3 7 true = true ∧ zeitZaehlt .p3 6 true = false ∧ zeitZaehlt .p4 8 true = true ∧
    zeitZaehlt .p4 7 true = false ∧ zeitZaehlt .p5 9 true = true ∧ zeitZaehlt .p5 8 true = false ∧ zeitZaehlt .a 9 false = false := by decide
example : ptZuordnung .a = [1, 2] ∧ ptZuordnung .b = [2, 3, 4] ∧ ptZuordnung .c = [5, 6] ∧ ptZuordnung .d = [7, 8] ∧
    ptZuordnung .p3 = [7, 8] := by decide

/-- § 229 Abs 1 Z 1: Zeit in einer höheren PT-Verwendungsgruppe zählt.
    @key p229/abs1/z1 -/
def hoeherePtZaehlt (gewesen verlangt : Nat) : Bool := decide (gewesen < verlangt)

example : hoeherePtZaehlt 2 3 = true ∧ hoeherePtZaehlt 3 3 = false ∧ hoeherePtZaehlt 4 3 = false := by decide

/-- § 229 Abs 4 Satz 1: Beamte mit Hochschulbildung sind während des provisorischen Dienstverhältnisses in PT 2 einzureihen, auch in der
    Ausbildung. Ohne diese Voraussetzungen sagt der Satz nichts.
    @key p229/abs4/satz1 -/
def einreihungPt2 (hochschulbildung provisorisch : Bool) : Wertung := if hochschulbildung && provisorisch then .ja else .offen

example : einreihungPt2 true true = .ja ∧ einreihungPt2 true false = .offen ∧ einreihungPt2 false true = .offen := by decide

/-- PT-Gruppe für die Amtstitel-Tabelle. -/
inductive PtGruppe where
  | pt1
  | pt2mitHochschule
  | pt2ohne
  | pt3
  | pt4
  | pt5
  | pt6
  | pt7
  | pt8
  | pt9
  deriving DecidableEq, Repr

/-- § 230 Abs 1: Amtstitel nach Verwendungsgruppe und Besoldungsdienstalter in Monaten. In PT 1 ab 21 Jahren 6 Monaten auf Planstellen der
    Dienstzulagengruppen S, 1 oder 2 (`zulagengruppeS12`) Hofrätin oder Hofrat.
    @key p230/abs1 -/
def amtstitelPost (g : PtGruppe) (bda : Nat) (zulagengruppeS12 : Bool) : String :=
  match g with
  | .pt1 => if bda < 162 then "Kommissär" else if bda < 258 then "Rat" else if zulagengruppeS12 then "Hofrat" else "Oberrat"
  | .pt2mitHochschule => if bda < 222 then "Kommissär" else if bda < 318 then "Rat" else "Oberrat"
  | .pt2ohne => if bda < 222 then "Revident" else if bda < 318 then "Inspektor" else "Zentralinspektor"
  | .pt3 => if bda < 222 then "Revident" else if bda < 318 then "Inspektor" else "Oberinspektor"
  | .pt4 => if bda < 222 then "Revident" else if bda < 318 then "Oberrevident" else "Inspektor"
  | .pt5 => if bda < 228 then "Kontrollor" else if bda < 324 then "Fachinspektor" else "Fachoberinspektor"
  | .pt6 => if bda < 228 then "Kontrollor" else if bda < 324 then "Oberkontrollor" else "Fachinspektor"
  | .pt7 => if bda < 228 then "Monteur" else "Obermonteur"
  | .pt8 => if bda < 228 then "Offizial" else "Oberoffizial"
  | .pt9 => if bda < 228 then "Amtswart" else "Oberamtswart"

example : amtstitelPost .pt1 161 false = "Kommissär" ∧ amtstitelPost .pt1 162 false = "Rat" ∧ amtstitelPost .pt1 257 true = "Rat" ∧
    amtstitelPost .pt1 258 false = "Oberrat" ∧ amtstitelPost .pt1 258 true = "Hofrat" := by decide
example : amtstitelPost .pt2mitHochschule 221 false = "Kommissär" ∧ amtstitelPost .pt2mitHochschule 222 false = "Rat" ∧
    amtstitelPost .pt2mitHochschule 317 false = "Rat" ∧ amtstitelPost .pt2mitHochschule 318 false = "Oberrat" := by decide
example : amtstitelPost .pt2ohne 221 false = "Revident" ∧ amtstitelPost .pt2ohne 222 false = "Inspektor" ∧
    amtstitelPost .pt2ohne 318 false = "Zentralinspektor" ∧ amtstitelPost .pt3 222 false = "Inspektor" ∧ amtstitelPost .pt3 318 false = "Oberinspektor" ∧
    amtstitelPost .pt3 221 false = "Revident" ∧ amtstitelPost .pt4 222 false = "Oberrevident" ∧ amtstitelPost .pt4 318 false = "Inspektor" ∧
    amtstitelPost .pt4 221 false = "Revident" := by decide
example : amtstitelPost .pt5 227 false = "Kontrollor" ∧ amtstitelPost .pt5 228 false = "Fachinspektor" ∧ amtstitelPost .pt5 324 false = "Fachoberinspektor" ∧
    amtstitelPost .pt6 227 false = "Kontrollor" ∧ amtstitelPost .pt6 228 false = "Oberkontrollor" ∧ amtstitelPost .pt6 324 false = "Fachinspektor" ∧
    amtstitelPost .pt7 227 false = "Monteur" ∧ amtstitelPost .pt7 228 false = "Obermonteur" ∧ amtstitelPost .pt8 227 false = "Offizial" ∧
    amtstitelPost .pt8 228 false = "Oberoffizial" ∧ amtstitelPost .pt9 227 false = "Amtswart" ∧ amtstitelPost .pt9 228 false = "Oberamtswart" := by decide
example : amtstitelPost .pt2ohne 317 false = "Inspektor" ∧ amtstitelPost .pt3 317 false = "Inspektor" ∧
    amtstitelPost .pt4 317 false = "Oberrevident" ∧ amtstitelPost .pt5 323 false = "Fachinspektor" ∧
    amtstitelPost .pt6 323 false = "Oberkontrollor" := by decide

/-- § 230a Abs 1: Höchstdauer in Monaten für die befristete Ernennung auf eine Leitungsfunktion in PT 1 und PT 2; Pflicht nur bei befristeter
    Betrauung.
    @key p230a/abs1 -/
def befristungZulaessig (pt1oder2 leitung betrauungBefristet : Bool) (monate : Nat) : Bool :=
  pt1oder2 && leitung && betrauungBefristet && decide (0 < monate) && decide (monate ≤ 60)

example : befristungZulaessig true true true 60 = true ∧ befristungZulaessig true true true 61 = false ∧ befristungZulaessig true true false 60 = false ∧
    befristungZulaessig true false true 60 = false ∧ befristungZulaessig false true true 60 = false ∧ befristungZulaessig true true true 0 = false := by
  decide
example : befristungZulaessig true true true 1 = true := by decide

/-- § 230a Abs 3 Satz 2: Eine Ernennung in eine niedrigere Dienstzulagengruppe als vor der Befristung braucht die Zustimmung.
    @key p230a/abs3/satz2 -/
def nachBefristungErnennungZulaessig (niedrigereGruppeAlsVorher zustimmung : Bool) : Bool := !niedrigereGruppeAlsVorher || zustimmung

example : nachBefristungErnennungZulaessig false false = true ∧ nachBefristungErnennungZulaessig true false = false ∧
    nachBefristungErnennungZulaessig true true = true := by decide

/-- Wohin die Überleitung kraft Gesetzes führt (§ 230a Abs 4). -/
inductive Ueberleitung where
  /-- In die Dienstzulagengruppe vor der Betrauung (Z 1). -/
  | fruehereZulagengruppe
  /-- In die niedrigste Dienstzulagengruppe der Verwendungsgruppe der Funktion (Z 2). -/
  | niedrigsteZulagengruppe
  deriving DecidableEq, Repr

/-- § 230a Abs 4: Unterbleibt die Ernennung: Überleitung nach der Verwendungsgruppe vor der Betrauung.
    @key p230a/abs4/satz1 @key p230a/abs4/z1 @key p230a/abs4/z2 -/
def ueberleitung (gleicheVerwendungsgruppeVorher : Bool) : Ueberleitung :=
  if gleicheVerwendungsgruppeVorher then .fruehereZulagengruppe else .niedrigsteZulagengruppe

example : ueberleitung true = .fruehereZulagengruppe ∧ ueberleitung false = .niedrigsteZulagengruppe := by decide

/-- § 230a Abs 5: Wird die Ernennung unbefristet? Zehn Jahre befristete Funktionen derselben Dienstzulagengruppe, außer die Person scheidet
    zu diesem Zeitpunkt aus der Funktion, ohne zugleich eine befristete Funktion derselben Gruppe zu übernehmen.
    @key p230a/abs5/satz1 @key p230a/abs5/satz2 -/
def wirdUnbefristet (monateGleicheGruppe : Nat) (scheidetAus neueGleicheGruppe : Bool) : Bool :=
  decide (120 ≤ monateGleicheGruppe) && !(scheidetAus && !neueGleicheGruppe)

/-- Befund: Nach zehn Jahren in derselben Zulagengruppe wird die befristete Ernennung unbefristet, außer man scheidet dann aus. -/
theorem bdg_pta_befristung_wird_unbefristet : wirdUnbefristet 120 false false = true ∧ wirdUnbefristet 119 false false = false ∧
    wirdUnbefristet 120 true false = false ∧ wirdUnbefristet 120 true true = true := by decide

/-- Zweck eines Karenzurlaubs nach § 230b Abs 1. -/
inductive Karenzzweck where
  /-- Privatrechtliches Dienstverhältnis zu einem Unternehmen nach § 17 Abs 1a PTSG oder einer Beteiligung (Z 1). -/
  | ptaUnternehmen
  /-- Überwiegend betriebliche Gründe nach § 17a Abs 9 PTSG (Z 2). -/
  | betrieblicheGruende
  | andere
  deriving DecidableEq, Repr

/-- § 230b Abs 1: Ist der Karenzurlaub für zeitabhängige Rechte zu berücksichtigen? Mindestens ein Jahr, Zweck Z 1 oder 2, Antrag gleichzeitig
    mit dem Antrag auf den Karenzurlaub, und der Karenzurlaub beginnt nach dem 31. Dezember 2007 (§ 284 Abs 68).
    @key p230b/abs1/satz1 @key p230b/abs1/z1 @key p230b/abs1/z2 @key p230b/abs1/s1/satz1 @key p230b/abs1/s1/satz2 -/
def karenzZaehltFuerZeitrechte (monate : Nat) (zweck : Karenzzweck) (antragGleichzeitig : Bool) (antritt : Datum) : Bool :=
  decide (12 ≤ monate) && zweck != .andere && antragGleichzeitig && Datum.le ⟨2008, 1, 1⟩ antritt

example : karenzZaehltFuerZeitrechte 12 .ptaUnternehmen true ⟨2027, 1, 1⟩ = true ∧ karenzZaehltFuerZeitrechte 11 .ptaUnternehmen true ⟨2027, 1, 1⟩ = false ∧
    karenzZaehltFuerZeitrechte 12 .betrieblicheGruende true ⟨2008, 1, 1⟩ = true ∧ karenzZaehltFuerZeitrechte 12 .betrieblicheGruende true ⟨2007, 12, 31⟩ = false ∧
    karenzZaehltFuerZeitrechte 12 .andere true ⟨2027, 1, 1⟩ = false ∧ karenzZaehltFuerZeitrechte 12 .ptaUnternehmen false ⟨2027, 1, 1⟩ = false := by decide

/-! ## Krankenpflegedienst (§§ 231a bis 231c) -/

/-- Angaben nach § 231a Abs 1. -/
structure Pflegeperson where
  /-- Voraussetzungen nach GuKG, MTD-Gesetz, MTF-SHD-G oder Hebammengesetz für eine dort geregelte Tätigkeit erfüllt (Z 1). -/
  berufsvoraussetzungen : Bool
  /-- Die Tätigkeit wird tatsächlich ausgeübt (Z 2). -/
  uebtAus : Bool
  /-- Für Militärpersonen vorgesehene Tätigkeit (Z 3). -/
  militaerTaetigkeit : Bool
  /-- Nach § 61 Abs 15 WG 2001 zur Unteroffiziersfunktion herangezogen (Z 3). -/
  unteroffiziersFunktion : Bool

/-- § 231a Abs 1: Kann die Person der Besoldungsgruppe der Beamten des Krankenpflegedienstes angehören?
    @key p231a/abs1/satz1 @key p231a/abs1/z1/satz1 @key p231a/abs1/z1/lita @key p231a/abs1/z1/litb @key p231a/abs1/z1/litc
    @key p231a/abs1/z1/litd @key p231a/abs1/z1/s1 @key p231a/abs1/z2 @key p231a/abs1/z3 -/
def kannAngehoeren (p : Pflegeperson) : Bool :=
  p.berufsvoraussetzungen && p.uebtAus && !p.militaerTaetigkeit && !p.unteroffiziersFunktion

/-- Muster: ausgebildet und tätig. -/
def pflegeMuster : Pflegeperson :=
  { berufsvoraussetzungen := true, uebtAus := true, militaerTaetigkeit := false, unteroffiziersFunktion := false }

/-- Befund: Die Ausbildung allein genügt nicht; die Tätigkeit muss ausgeübt werden. -/
theorem bdg_krankenpflege_ohne_ausuebung_nicht : kannAngehoeren { pflegeMuster with uebtAus := false } = false := by decide

example : kannAngehoeren pflegeMuster = true ∧ kannAngehoeren { pflegeMuster with berufsvoraussetzungen := false } = false ∧
    kannAngehoeren { pflegeMuster with militaerTaetigkeit := true } = false ∧ kannAngehoeren { pflegeMuster with unteroffiziersFunktion := true } = false := by
  decide

/-- § 231a Abs 2: Medizinisch-technische Tätigkeiten außerhalb von Krankenanstalt, Justizanstalt, Stellungskommission oder Feldambulanz
    brauchen zur Zuordnung das Einvernehmen mit der Bundeskanzlerin oder dem Bundeskanzler.
    @key p231a/abs2 -/
def einvernehmenNoetig (medizinischTechnisch inGenannterEinrichtung : Bool) : Bool := medizinischTechnisch && !inGenannterEinrichtung

example : einvernehmenNoetig true false = true ∧ einvernehmenNoetig true true = false ∧ einvernehmenNoetig false false = false := by decide

/-- § 231a Abs 3: Veterinär- und bakteriologisch-serologische Tätigkeiten stehen den medizinisch-technischen Diensten gleich; Z 1 gilt nur
    als erfüllt, wenn die MTD-Voraussetzung für den entsprechenden Dienst erbracht ist.
    @key p231a/abs3/satz1 @key p231a/abs3/z1 @key p231a/abs3/z2 @key p231a/abs3/s1 -/
def gleichgestellteErfuellen (veterinaerOderBakteriologisch mtdVoraussetzungEntsprechend : Bool) : Bool :=
  veterinaerOderBakteriologisch && mtdVoraussetzungEntsprechend

example : gleichgestellteErfuellen true true = true ∧ gleichgestellteErfuellen true false = false ∧ gleichgestellteErfuellen false true = false := by decide

/-- Alter Nachweis im Sinne des § 231b. -/
inductive Nachweis where
  /-- Zeugnis über Sonderausbildung nach § 57b Krankenpflegegesetz in der alten Fassung. -/
  | alteSonderausbildung
  /-- Diplom Krankenhausmanagement oder Leitendes Pflegepersonal (Z 2). -/
  | managementDiplom
  /-- Zeugnis über eine Weiterbildung nach § 64 GuKG. -/
  | weiterbildungGukg
  deriving DecidableEq, Repr

/-- Wofür der Nachweis gelten soll. -/
inductive Ziel where
  /-- Weiterbildung oder Sonderausbildung nach §§ 64, 65 GuKG. -/
  | gukgSonderausbildung
  /-- Sonderausbildung nach § 38 Hebammengesetz. -/
  | hebammenSonderausbildung
  /-- Sonderausbildung nach § 32 MTD-Gesetz. -/
  | mtdSonderausbildung
  deriving DecidableEq, Repr

/-- § 231b: Ist der Nachweis dem Ziel gleichzuhalten? `leitendeFunktion`: Lehrhebamme, leitende Assistenz, Oberin oder Pflegevorsteher,
    Oberschwester oder -pfleger, Stationsschwester oder -pfleger. `fuehrungBerechtigt`: nach dem GuKG zur Führung berechtigt (Z 3, nur für
    Gesundheits- und Krankenpflege: `gkpMitFuehrung`). `gehobenerMtd`: Angehörige der gehobenen medizinisch-technischen Dienste (Z 4).
    Für andere Paarungen ist nichts angeordnet.
    @key p231b/t1/satz1 @key p231b/z1 @key p231b/z2/satz1 @key p231b/z2/lita @key p231b/z2/litb @key p231b/z2/s1 @key p231b/z3
    @key p231b/z4 @key p231b/z5 -/
def gleichgehalten (n : Nachweis) (z : Ziel) (leitendeFunktion gkpMitFuehrung fuehrungBerechtigt gehobenerMtd : Bool) : Wertung :=
  match n, z with
  | .alteSonderausbildung, .gukgSonderausbildung => .ja
  | .alteSonderausbildung, .mtdSonderausbildung => if gehobenerMtd then .ja else .offen
  | .managementDiplom, _ =>
    if !leitendeFunktion then .offen
    else if gkpMitFuehrung && !fuehrungBerechtigt then .nein else .ja
  | .weiterbildungGukg, .hebammenSonderausbildung => .ja
  | _, _ => .offen

example : gleichgehalten .alteSonderausbildung .gukgSonderausbildung false false false false = .ja ∧
    gleichgehalten .alteSonderausbildung .mtdSonderausbildung false false false true = .ja ∧
    gleichgehalten .alteSonderausbildung .mtdSonderausbildung false false false false = .offen ∧
    gleichgehalten .alteSonderausbildung .hebammenSonderausbildung false false false false = .offen := by decide
example : gleichgehalten .managementDiplom .gukgSonderausbildung true false false false = .ja ∧
    gleichgehalten .managementDiplom .hebammenSonderausbildung true false false false = .ja ∧
    gleichgehalten .managementDiplom .gukgSonderausbildung false false false false = .offen ∧
    gleichgehalten .managementDiplom .gukgSonderausbildung true true true false = .ja ∧
    gleichgehalten .managementDiplom .gukgSonderausbildung true true false false = .nein ∧
    gleichgehalten .weiterbildungGukg .hebammenSonderausbildung false false false false = .ja ∧
    gleichgehalten .weiterbildungGukg .gukgSonderausbildung false false false false = .offen := by decide

/-- Verwendungsgruppe im Krankenpflegedienst (§ 231c Abs 1). -/
inductive KGruppe where
  | k1oder2
  | k3oder4
  | k5
  | k6
  deriving DecidableEq, Repr

/-- § 231c Abs 1: Amtstitel nach Gruppe und Besoldungsdienstalter in Monaten.
    @key p231c/abs1 -/
def amtstitelPflege (g : KGruppe) (bda : Nat) : String :=
  match g with
  | .k1oder2 => if bda < 114 then "Revident" else if bda < 186 then "Oberrevident" else if bda < 234 then "Amtssekretär" else "Amtsrat"
  | .k3oder4 => if bda < 198 then "Kontrollor" else if bda < 270 then "Oberkontrollor" else if bda < 342 then "Fachinspektor"
      else "Fachoberinspektor"
  | .k5 => if bda < 204 then "Kontrollor" else if bda < 276 then "Oberkontrollor" else if bda < 348 then "Fachinspektor" else "Fachoberinspektor"
  | .k6 => if bda < 204 then "Offizial" else "Oberoffizial"

example : amtstitelPflege .k1oder2 113 = "Revident" ∧ amtstitelPflege .k1oder2 114 = "Oberrevident" ∧ amtstitelPflege .k1oder2 185 = "Oberrevident" ∧
    amtstitelPflege .k1oder2 186 = "Amtssekretär" ∧ amtstitelPflege .k1oder2 233 = "Amtssekretär" ∧ amtstitelPflege .k1oder2 234 = "Amtsrat" := by decide
example : amtstitelPflege .k3oder4 197 = "Kontrollor" ∧ amtstitelPflege .k3oder4 198 = "Oberkontrollor" ∧ amtstitelPflege .k3oder4 269 = "Oberkontrollor" ∧
    amtstitelPflege .k3oder4 270 = "Fachinspektor" ∧ amtstitelPflege .k3oder4 341 = "Fachinspektor" ∧ amtstitelPflege .k3oder4 342 = "Fachoberinspektor" := by
  decide
example : amtstitelPflege .k5 203 = "Kontrollor" ∧ amtstitelPflege .k5 204 = "Oberkontrollor" ∧ amtstitelPflege .k5 276 = "Fachinspektor" ∧
    amtstitelPflege .k5 275 = "Oberkontrollor" ∧ amtstitelPflege .k5 347 = "Fachinspektor" ∧ amtstitelPflege .k5 348 = "Fachoberinspektor" ∧
    amtstitelPflege .k6 203 = "Offizial" ∧ amtstitelPflege .k6 204 = "Oberoffizial" := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p228/abs1: Anwendungsbereich des Abschnitts
@nicht-modelliert p228/abs2: Begriffsbestimmung „Verwaltungsdienst“
@nicht-modelliert p229/abs3: Zuordnung der Organisationseinheiten durch Verordnung (nicht gelesen) nach den dort genannten Kriterien; Aufhebungsvermerke
@nicht-modelliert p229/abs4/satz2: Aufhebungsvermerk zu Abs 5
@nicht-modelliert p230/abs2: Sonderamtstitel für Leitung einer Direktion und Beamte der Generaldirektion und Direktionen; Titel hängen an Funktion und Dienststelle
@nicht-modelliert p230/abs3: Verwendungsbezeichnungen anstelle des Amtstitels für Amtsleitung, Kanzleileitung und Werkmeisterdienst
@nicht-modelliert p230a/abs2: Weiterbestellungen sind zulässig, ohne Begrenzung
@nicht-modelliert p230a/abs3/satz1: Ernennung auf eine andere Planstelle, wenn die Befristung ohne Weiterbestellung endet; die Grenze rechnet `nachBefristungErnennungZulaessig`
@nicht-modelliert p230a/abs6: aufgehoben
@nicht-modelliert p230b/abs2: Die Höchstdauer des § 75 Abs 3 gilt für solche Karenzurlaube nicht
@nicht-modelliert p230b/abs3: Überweisungsbetrag nach § 308 Abs 4 ASVG, vom Personalamt zu beantragen
@nicht-modelliert p230b/abs4: sinngemäße Anwendung auf die der Postsparkasse zugewiesenen Beamten
@nicht-modelliert p231: Bestellungs- und Nominierungsrecht der zentralen Personalvertretung im PTA-Bereich
@nicht-modelliert p231c/abs2: Verwendungsbezeichnung „Direktorin“ oder „Direktor“ für die Leitung einer Schule für Gesundheits- und Krankenpflege
-/

end AustrianLawLean.BDG.PostKrankenpflege
