import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.TirFischG.Gastkarte

/-!
# Tiroler Fischereigesetz 2020: Fischereireviere, Ausübung der Fischerei, Berufsfischer (§§ 2 bis 7, 9, 19, 65)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 28. Dezember 2026, § 2 (`LTI40045308`), § 3 (`LTI40045309`), § 4 (`LTI40050110`),
§ 5 (`LTI40045311`), § 6 (`LTI40045312`), § 7 (`LTI40045313`), § 9 (`LTI40045315`), § 19 (`LTI40045325`), § 65 (`LTI40046291`);
Gesetzesnummer `20000855`.

Zitate (Wortlaut aus dem RIS-Text):
* **§ 2 Abs 7:** „Hochgebirgsseen sind natürliche stehende Gewässer mit einer Wasserfläche über 2.000 m² über einer Seehöhe von
  1.500 m.“
* **§ 3 Abs 5:** „ist der Bezirksverwaltungsbehörde vom neuen Fischereiberechtigten innerhalb eines Monats nach dem Erwerb
  schriftlich anzuzeigen“
* **§ 5 Abs 1:** „Die Bezirksverwaltungsbehörde hat auf Antrag des Fischereiberechtigten“ ein Fischwasser, „an dem nur ein
  Fischereirecht besteht und das die Voraussetzungen nach § 4 Abs. 2 erfüllt“, als Eigenrevier festzulegen.
* **§ 9 Abs 2:** Die Fischerei darf, außer in den Revieren nach Abs 3, nur von Personen ausgeübt werden, die
  „volljährig und entscheidungsfähig sind und für die keine aufrechte Vertretung nach § 1034 ABGB vorliegt“ und
  „im Besitz einer gültigen Tiroler Fischerkarte sind“.
* **§ 9 Abs 3:** „mit einer Wasserfläche von mehr als 130 ha“ nur von Personen, die auch fachlich geeignet sind und „die Fischerei
  beruflich ausüben (Berufsfischer). Die Erteilung von Fanglizenzen nach § 30 ist zulässig.“
* **§ 65 Abs 5:** „Personen, die das Berufsfischerpatent besitzen, können den Nachweis der fachlichen Eignung nach § 19 auch durch
  die Vorlage des Berufsfischerpatents erbringen.“

## Geltungsbeginn

Das Gesetz trat mit 1. Jänner 2021 in Kraft (§ 66 Abs 1); Funktionen mit Datum geben für frühere Tage `none`. § 4 lautete bis
31. Dezember 2023 anders, aber nur bei den Beilagen des Antrags (abgerufen zum 1. Juni 2023); Beilagen sind hier nicht
modelliert. § 65 Abs 1 bis 3: Reviere und Zuweisungen nach dem Fischereigesetz 2002 gelten fort.

## Rechtsprechung

* VwGH 18. 10. 2016, Ro 2016/03/0019 (`ECLI:AT:VWGH:2016:RO2016030019.J03`, zum Antragserfordernis des § 5 Abs 1
  Fischereigesetz 2002, das § 5 Abs 1 heute ebenso enthält): Ein Eigenrevier darf nur auf Antrag des Fischereiberechtigten festgelegt werden; liegen die Voraussetzungen vor, hat
  er einen Rechtsanspruch darauf.
* Zu §§ 2 bis 7, 9 und 19 des Gesetzes 2020 ist in den Rechtssätzen keine Entscheidung gefunden; Die einzige Entscheidung
  zu § 7 Abs 3 (LVwG Tirol LVwG-2024/44/2680-23, 13. 1. 2026) behob den Bescheid, weil der Antrag im Beschwerdeverfahren
  zurückgezogen wurde; sie ist hier nicht verwendet
  (RIS-Abfragen am 28. Dezember 2026: VwGH, LVwG, Justiz zu ‚FischereiG Tir 2020‘ und ‚Tiroler Fischereigesetz 2020‘).

## Befunde

* **Ohne Antrag kein Eigenrevier (`eigenrevier_ohne_antrag`), aber Einbeziehung in ein benachbartes Gemeinschaftsrevier
  (`einbeziehung_ohne_antrag`, § 6 Abs 2).**
* **§ 9 Abs 3 verlangt mehr, nicht anderes (`berufsfischer_braucht_abs2`):** Wer über 130 ha beruflich und geeignet fischt, braucht
  weiterhin Volljährigkeit und Fischerkarte.
* **Ende der Anzeigefrist an einem arbeitsfreien Tag: offen (`anzeigefrist_wochenende`):** Ob sich die Monatsfrist der Anzeige nach § 33 Abs 2 AVG auf
  den nächsten Werktag verschiebt, sagt § 3 Abs 5 nicht.

## Annahmen und Lesarten

* **Anzeigefristen:** Ob § 33 Abs 2 AVG die Anzeigefristen dieses Gesetzes verschiebt, ist offen (`fristGewahrt`): bis zum
  rechnerischen Ende `ja`, danach bis zum nächsten Werktag `offen`. Die Monatsfrist endet am Tag mit derselben Zahl
  (§ 32 Abs 2 AVG, fehlt er, am Monatsletzten).
* **Tag des Eingangs:** `eingang` ist der Tag, der für die Frist zählt. Gilt § 33 Abs 3 AVG (der Postlauf zählt nicht), ist das
  der Aufgabetag; ob er bei den Anzeigen, Vorlagen und Meldungen dieses Gesetzes gilt, entscheidet das Modell nicht.
* **§ 9 Abs 2 lit a:** Die Volljährigkeit beginnt am 18. Geburtstag (§ 21 Abs 2 ABGB, § 903 Satz 1 ABGB).
* **§ 9 meint die Ausübung der Fischerei** (§ 2 Abs 12), nicht den Fischfang mit Lizenz (§ 2 Abs 13, § 28).

## Nicht modelliert

* § 1 (Geltungsbereich, Ziele); die übrigen Begriffe des § 2; § 3 Abs 1 bis 4 (Fischereirecht, Grundbuch).
* § 9 Abs 1 (nur in Revieren oder zugewiesenen Wässern); die Wahl zwischen mehreren benachbarten Gemeinschaftsrevieren.
* § 4 Abs 1, 3 bis 5 (Umfang, Antrag, Bescheid, Änderung); § 5 Abs 2 (Teilung, Zusammenfassung); § 6 Abs 3 (Anteile) und Abs 4
  (Grenzänderung, „wesentlich verbessert“); § 7 (Zuweisung, angemessene Vergütung); § 8 (Kataster).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 2 bis 6, 9, 19, 65 (Reviere, Berufsfischer, Anzeige) | `berufsfischer_braucht_abs2`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wahrung einer Anzeigefrist mit rechnerischem Ende `ende`: rechtzeitig bis dahin; bis zum nächsten Werktag nach § 33 Abs 2 AVG
offen, weil das Gesetz die Verschiebung nicht anordnet (Lesart); danach verspätet. -/
def fristGewahrt (ende eingang : Datum) : Wertung :=
  if Datum.le eingang ende then ja
  else if Datum.le eingang (Fristende.fristendeAvg33 ende) then offen
  else nein

/-- Wie sich das Fischereirecht geändert hat. -/
inductive Erwerbsart where
  | anteilsveraeusserung | realteilung | anderes
  deriving DecidableEq, Repr

/-- § 3 Abs 5: Anzeige binnen eines Monats nach dem Erwerb, bei Änderung durch Veräußerung von Anteilen oder Realteilung.
`none`: Abs 5 trifft den Erwerb nicht oder er liegt vor dem Inkrafttreten. -/
def erwerbAnzeige (art : Erwerbsart) (erwerb eingang : Datum) : Option Wertung :=
  if vorInkrafttreten erwerb || decide (art = .anderes) then none else some (fristGewahrt (erwerb.plusMonate 1) eingang)

/-- § 3 Abs 5 am Grenzfall: Der letzte Tag ist rechtzeitig. -/
example : erwerbAnzeige .anteilsveraeusserung ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = some ja := by decide +kernel
example : erwerbAnzeige .anteilsveraeusserung ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = some nein := by decide +kernel
example : erwerbAnzeige .anteilsveraeusserung ⟨2020, 12, 1⟩ ⟨2020, 12, 2⟩ = none := by decide +kernel

/-- § 3 Abs 5: Die Monatsfrist nach einem Erwerb am 3. September 2026 endet rechnerisch am Samstag, 3. Oktober; am Montag danach
ist die Antwort offen, am Dienstag verspätet. -/
theorem anzeigefrist_wochenende :
    erwerbAnzeige .anteilsveraeusserung ⟨2026, 9, 3⟩ ⟨2026, 10, 5⟩ = some offen ∧ erwerbAnzeige .anteilsveraeusserung ⟨2026, 9, 3⟩ ⟨2026, 10, 6⟩ = some nein := by
  decide +kernel

example : erwerbAnzeige .realteilung ⟨2026, 3, 10⟩ ⟨2026, 4, 10⟩ = some ja := by decide +kernel
example : erwerbAnzeige .anderes ⟨2026, 3, 10⟩ ⟨2026, 4, 11⟩ = none := by decide +kernel

/-! ## § 2 Abs 7, § 4 Abs 2: Hochgebirgssee, Reviertauglichkeit -/

/-- § 2 Abs 7: natürliches stehendes Gewässer mit mehr als 2 000 m² Wasserfläche über 1 500 m Seehöhe. -/
def hochgebirgssee (natuerlichStehend : Bool) (flaecheQm seehoeheM : Nat) : Bool :=
  natuerlichStehend && decide (2000 < flaecheQm) && decide (1500 < seehoeheM)

example : hochgebirgssee true 2001 1501 = true := by decide
example : hochgebirgssee true 2000 1501 = false := by decide
example : hochgebirgssee true 2001 1500 = false := by decide
example : hochgebirgssee false 5000 2000 = false := by decide

/-- § 4 Abs 2: zusammenhängendes Fischwasser mit ständiger Wasserführung (lit a) und Angebot, das die nachhaltige Zucht, Hege
und Nutzung zulässt (lit b). -/
def reviertauglich (zusammenhaengendStaendig angebotGeeignet : Wertung) : Wertung :=
  zusammenhaengendStaendig.und angebotGeeignet

/-- § 5 Abs 1: Die Behörde hat festzulegen: nur auf Antrag, nur bei einem Fischereirecht derselben Person oder
Personenmehrheit, nur wenn tauglich. `ja` heißt Rechtsanspruch (VwGH Ro 2016/03/0019). -/
def eigenrevierFestzulegen (antrag einRechteinhaber : Bool) (tauglich : Wertung) : Wertung :=
  if antrag && einRechteinhaber then tauglich else nein

/-- § 6 Abs 1: auf Antrag oder von Amts wegen, wenn das Fischereirecht verschiedenen Personen zusteht und die Wässer in ihrer
Gesamtheit tauglich sind. -/
def gemeinschaftsrevierFestzulegen (verschiedenePersonen : Bool) (gesamtheitTauglich : Wertung) : Wertung :=
  if verschiedenePersonen then gesamtheitTauglich else nein

/-- Ausgewiesen: entfaltet nur die Definition. -/
theorem eigenrevier_ohne_antrag (r : Bool) (t : Wertung) : eigenrevierFestzulegen false r t = nein := by
  cases r <;> cases t <;> rfl

/-- § 6 Abs 2: Fischwässer einer Person, die als Eigenrevier taugen, aber nicht beantragt werden, sind in ein benachbartes
Gemeinschaftsrevier einzubeziehen, wenn es eines gibt. -/
def einbeziehungPflicht (einRechteinhaber antrag benachbartesRevier : Bool) (tauglichAlsEigenrevier : Wertung) : Wertung :=
  if einRechteinhaber && !antrag && benachbartesRevier then tauglichAlsEigenrevier else nein

theorem einbeziehung_ohne_antrag (t : Wertung) :
    einbeziehungPflicht true false true t = t ∧ einbeziehungPflicht true true true t = nein := ⟨rfl, rfl⟩

example : einbeziehungPflicht false false true ja = nein := by decide
example : einbeziehungPflicht true false false ja = nein := by decide

/-- § 5 Abs 1 und § 6 Abs 1 schließen sich beim selben Fischwasser aus (Personenfrage); § 6 Abs 2 gilt daneben. Ausgewiesen: der
Ausschluss steckt schon im gemeinsamen Parameter. -/
theorem eigen_oder_gemeinschaft (a : Bool) (t u : Wertung) (verschieden : Bool) :
    eigenrevierFestzulegen a (!verschieden) t = ja → gemeinschaftsrevierFestzulegen verschieden u = nein := by
  cases a <;> cases verschieden <;> cases t <;> simp [eigenrevierFestzulegen, gemeinschaftsrevierFestzulegen]

example : eigenrevierFestzulegen true true (reviertauglich ja ja) = ja := by decide
example : eigenrevierFestzulegen true true (reviertauglich ja offen) = offen := by decide
example : eigenrevierFestzulegen true false (reviertauglich ja ja) = nein := by decide
example : gemeinschaftsrevierFestzulegen false (reviertauglich ja ja) = nein := by decide
example : reviertauglich nein offen = nein := by decide

/-! ## § 9, § 19: Wer die Fischerei ausüben darf -/

/-- Die Umstände einer Person, die die Fischerei ausüben will (§ 9 Abs 2 und 3). -/
structure Ausuebender where
  geburt : Datum
  entscheidungsfaehig : Wertung
  /-- aufrechte Vertretung nach § 1034 ABGB. -/
  vertreten : Bool
  tirolerKarte : Bool
  /-- fachlich geeignet nach § 19 (oder § 65 Abs 5). -/
  fachlichGeeignet : Bool
  /-- übt die Fischerei beruflich aus. -/
  beruflich : Bool

/-- § 19 lit a und b, § 65 Abs 5: Facharbeiter- oder Meisterprüfung für Fischereiwirtschaft oder das Berufsfischerpatent. -/
def berufsfischerGeeignet (facharbeiter meister berufsfischerpatent : Bool) : Bool :=
  facharbeiter || meister || berufsfischerpatent

/-- § 9 Abs 2: volljährig, entscheidungsfähig, ohne Vertretung nach § 1034 ABGB, mit gültiger Tiroler Fischerkarte. -/
def abs2Erfuellt (p : Ausuebender) (tag : Datum) : Wertung :=
  if Datum.vollendetAmAnfang p.geburt tag 18 && !p.vertreten && p.tirolerKarte then p.entscheidungsfaehig else nein

/-- § 9 Abs 2 und 3: Über 130 ha stehende Wasserfläche braucht es zusätzlich fachliche Eignung und berufliche Ausübung.
`none`, wenn das Gesetz am `tag` noch nicht galt. `ja` heißt nur, dass die persönlichen Voraussetzungen vorliegen: Ob der
Person die Ausübung zusteht (§ 2 Abs 12) und das Wasser in einem Revier liegt (§ 9 Abs 1), prüft die Funktion nicht. -/
def persoenlicheVoraussetzungen (p : Ausuebender) (stehendeFlaecheQm : Nat) (tag : Datum) : Option Wertung :=
  if vorInkrafttreten tag then none
  else some <|
    if 1300000 < stehendeFlaecheQm && !(p.fachlichGeeignet && p.beruflich) then nein else abs2Erfuellt p tag

/-- Ein volljähriger Fischer mit Karte ohne Berufsfischer-Eignung. -/
def musterFischer : Ausuebender :=
  { geburt := ⟨1990, 5, 5⟩, entscheidungsfaehig := ja, vertreten := false, tirolerKarte := true, fachlichGeeignet := false,
    beruflich := false }

/-- § 9 Abs 3: „mehr als 130 ha“, 130 ha selbst zählen noch zu Abs 2. -/
example : persoenlicheVoraussetzungen musterFischer 1300000 ⟨2026, 6, 1⟩ = some ja := by decide +kernel
example : persoenlicheVoraussetzungen musterFischer 1300001 ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : persoenlicheVoraussetzungen { musterFischer with fachlichGeeignet := true, beruflich := true } 2000000 ⟨2026, 6, 1⟩ = some ja := by
  decide +kernel
example : persoenlicheVoraussetzungen { musterFischer with geburt := ⟨2008, 6, 2⟩ } 0 ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : persoenlicheVoraussetzungen { musterFischer with geburt := ⟨2008, 6, 1⟩ } 0 ⟨2026, 6, 1⟩ = some ja := by decide +kernel
example : persoenlicheVoraussetzungen { musterFischer with entscheidungsfaehig := offen } 0 ⟨2026, 6, 1⟩ = some offen := by decide +kernel
example : persoenlicheVoraussetzungen { musterFischer with vertreten := true } 0 ⟨2026, 6, 1⟩ = some nein := by decide +kernel
example : persoenlicheVoraussetzungen musterFischer 0 ⟨2020, 12, 31⟩ = none := by decide +kernel
example : berufsfischerGeeignet false false true = true ∧ berufsfischerGeeignet false false false = false := by decide

/-- § 9 Abs 3 verlangt „neben den Voraussetzungen nach Abs. 2“: Wo ein Berufsfischer fischen darf, erfüllt er auch Abs 2. -/
theorem berufsfischer_braucht_abs2 (p : Ausuebender) (q : Nat) (tag : Datum) (h : persoenlicheVoraussetzungen p q tag = some ja) :
    abs2Erfuellt p tag = ja := by
  unfold persoenlicheVoraussetzungen at h
  split at h
  · cases h
  · simp only [Option.some.injEq] at h
    split at h
    · cases h
    · exact h

example : abs2Erfuellt musterFischer ⟨2026, 6, 1⟩ = ja :=
  berufsfischer_braucht_abs2 musterFischer 0 _ (by decide +kernel)

end AustrianLawLean.TirFischG
