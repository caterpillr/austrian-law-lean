import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Straßengesetz: Straßeninteressentschaft (§§ 18, 20, 23, 26 bis 32)

Fassung: RIS, Landesrecht Tirol, Stichtag 30. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000250. Geltende Dokumente: § 18 (`LTI40019071`), § 20 (`LTI40050628`), § 23
`LTI40019076`, § 26 (`LTI40019079`), § 27 (`LTI40019080`), § 28 (`LTI40049840`), § 29 (`LTI40049841`), § 31 (`LTI40019084`), § 32 (`LTI40019085`).
Zitate (RIS, Landesrecht Tirol, Gesetzesnummer 20000250):
* **§ 18 Abs 1 Satz 2:** „Dieser Beitrag hat bei öffentlichen Interessentenstraßen, die ganzjährig bewohnte Gebäude erschließen, mindestens 50 v.H., sofern die Straße hinsichtlich der Benützung mit Kraftfahrzeugen nur den Interessenten gewidmet ist, mindestens 30 v.H. der von der Straßeninteressentschaft zu tragenden Straßenbaulast zu betragen.“
* **§ 20 Abs 3 lit c:** „die einfache Mehrheit der Interessenten, auf die mindestens 75 v.H. der Beitragsanteile (§ 22) entfallen, der Bildung der Straßeninteressentschaft zustimmt.“
* **§ 20 Abs 9 Satz 1:** „Ein Bescheid über die Bildung einer Straßeninteressentschaft, der sich auf einen derzeitigen Güter- und Seilweg im Sin des § 4 Abs. 1 des Güter- und Seilwege-Landesgesetzes bezieht, ist unter der aufschiebenden Bedingung zu erlassen, dass innerhalb eines Jahres nach der Erlassung des Bescheides die Aufhebung der Bringungsrechte durch die Agrarbehörde erfolgt.“
* **§ 23 Abs 2 Satz 3:** „Gegen einen solchen Bescheid kann binnen zwei Wochen bei der Behörde Vorstellung erhoben werden.“
* **§ 23 Abs 4 Satz 1:** „Die Jahresrechnung ist bis zum 1. Juni eines jeden Jahres zu erstellen.“
* **§ 26 Abs 4 Satz 1:** „Scheidet ein Interessent innerhalb von zehn Jahren nach der Zahlung seines Beitrages zu den Kosten des Baues der betreffenden öffentlichen Interessentenstraße aus, so hat ihm die Straßeninteressentschaft einen angemessenen Teil dieses Beitrages zu erstatten.“
* **§ 26 Abs 4 Satz 3:** „Die Höhe des Erstattungsbetrages ist unter Zugrundelegung einer jährlichen Abschreibung des geleisteten Beitrages in der Höhe von 10 v.H. zu ermitteln.“
* **§ 27 Abs 2:** „Die Bestellung eines Ausschusses a) hat zu entfallen, wenn die Anzahl der Interessenten fünf nicht übersteigt, b) kann entfallen, wenn die Anzahl der Interessenten zehn nicht übersteigt.“
* **§ 28 Abs 5:** „Die Vollversammlung ist beschlußfähig, wenn alle Interessenten ordnungsgemäß eingeladen wurden und der Obmann oder der Obmannstellvertreter und so viele weitere Interessenten anwesend sind, daß mehr als 50 v.H. der Beitragsanteile auf sie entfallen. Eine halbe Stunde nach dem in der Ladung festgesetzten Beginn ist die Vollversammlung unabhängig von der Anzahl der anwesenden weiteren Interessenten beschlußfähig.“
* **§ 28 Abs 6 Satz 4:** „Ein Bevollmächtigter darf höchstens drei Mitglieder vertreten.“
* **§ 28 Abs 7 Satz 1:** „Zu einem Beschluß der Vollversammlung ist die Zustimmung so vieler Interessenten erforderlich, daß mehr als 50 v.H. der Beitragsanteile der anwesenden Interessenten auf sie entfallen.“
* **§ 29 Abs 4:** „Der Obmann hat den Ausschuß nach Bedarf und überdies binnen zwei Wochen dann einzuberufen, wenn mindestens ein Drittel der Ausschußmitglieder dies verlangt.“
* **§ 29 Abs 6 Satz 4:** „Bei Stimmengleichheit gibt die Stimme des Obmannes den Ausschlag.“
* **§ 31 Abs 3:** „Die Rechnungsprüfer dürfen keinem der im § 27 Abs. 1 lit. b bis d genannten Organe angehören.“
* **§ 32 Abs 3 Satz 1:** „Die Behörde hat eine Straßeninteressentschaft von Amts wegen mit Bescheid aufzulösen, wenn diese nicht innerhalb eines Jahres nach der Auflassung der öffentlichen Interessentenstraße ihre Auflösung beschlossen hat.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 30. 12. 2026 (`LStG Tir §…`): § 18 3 Treffer, § 20 25 (zehn gesehen), § 23 4, § 26 2, § 28 6, § 29 5, § 32 0; OGH (Justiz) zu §§ 20, 23, 26, 28: 0.
* VwGH 22. 10. 2026, Ra 2026/07/0122, ECLI:AT:VWGH:2026:RA2026070122.L02: Die Bedingung des § 20 Abs 9 hat grundsätzlich keinen Einfluss auf die Rechtskraft, schiebt aber die Wirksamkeit hinaus, sodass erst nach Bedingungseintritt eine wirksame Bildung vorliegt (`interessentschaft_erst_mit_bedingung`); zum Beginn des Jahres siehe `## Spannungen`.
* VwGH 18. 10. 2012, 2010/06/0060: Vor § 20 Abs 9 war die bedingte Bildung über einen Güterweg unzulässig; deshalb antwortet das Modell vor der Fassung mit Abs 9 nicht.
* VwGH 19. 12. 2005, 2004/06/0085, ECLI:AT:VWGH:2005:2004060085.X01: Eine Vorschreibung nach § 23 Abs 4 braucht eine den Voranschlag übersteigende Jahresrechnung.
* VwGH 4. 8. 2015, 2013/06/0050, ECLI:AT:VWGH:2015:2013060050.X01: Die Beiträge sind grundsätzlich auf Basis des Voranschlags zu rechnen; wird er bestritten, ist er Vorfrage.
* VwGH 26. 9. 2002, 2002/06/0103, ECLI:AT:VWGH:2002:2002060103.X02 (zur früheren Gliederung, damals Abs 6): Die Zustimmung aller Interessenten betrifft Änderungen der Beitragsanteile.

## Spannungen

### Beginn der Jahresfrist bei Güter- und Seilwegen
**Art:** Höchstgericht

**Wortlaut:** § 20 Abs 9 Satz 1 TirStrG: „dass innerhalb eines Jahres nach der Erlassung des Bescheides die Aufhebung der Bringungsrechte durch die Agrarbehörde erfolgt.“ (LTI40050628)

**Rechtsprechung:** VwGH 22. 10. 2026, Ra 2026/07/0122, L02: »nicht innerhalb eines Jahres ab Rechtskraft des straßenbehördlichen Bescheides erlassen«.

**Modell:** beide Zählungen; liegt die Aufhebung nur nach einer rechtzeitig, `offen` (`gueterwegWirksam`).

## Geltungsbeginn und Stichtage

Die Regeln der §§ 18, 23, 26, 27, 29 (Abs 1, 3, 4, 6), 31 und 32 galten nach den gelesenen Fassungen seit 1. 4. 1989 (§ 23: damals AVG 1950). § 20 Abs 2 bis 4 gleichen den
gelesenen Fassungen von 2016, 2023 und heute; die Funktionen sagen vor dem 1. 4. 1989 `none`. § 20 Abs 9 (Bedingung bei Güter- und Seilwegen) ab 31. 3. 2017.
§ 28: Beschlussfähigkeit und Mehrheiten gleichen den Fassungen 1989 bis 2023; die Vertretung durch ‚volljährige und entscheidungsfähige‘ Personen ab 1. 1. 2020
(davor ‚eigenberechtigte‘). Die Videokonferenz (Abs 4) und der Umlaufweg (Abs 8) sind nicht modelliert.

## Fristen an freien Tagen

Alle Funktionen, die ein Fristende mit Kalender rechnen, sagen für Ereignisse vor dem 1. 1. 2000 `none`.

Die Vorstellung nach § 23 Abs 2 ist ein Anbringen in einem Verfahren: Ende an einem freien Tag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb, dazwischen `offen`; Frühjahr 2020
nach `Grundlagen.GrundverkehrFrist.antragsfristAnhaengig` (Neubeginn am 1. Mai). Die übrigen Fristen binden Organe der Interessentschaft oder die Behörde (Lesart: ob ein Ende an einem freien Tag rückt,
ist offen; berührt die Frist das Frühjahr 2020, wird wie für Behördenfristen bis zum verlängerten Ende `offen`, Lesart). Die Jahresfrist des § 20 Abs 9 ist eine Frist für den Eintritt einer Bedingung; die Zeiten eines Verfahrens vor LVwG, VwGH oder VfGH zählen nicht (Eingabe in Tagen).

## Befunde

* **Bei der Bildung auf Antrag braucht die Zustimmung zwei Mehrheiten zugleich (`antrag_braucht_beide`):** mehr als die Hälfte der Köpfe, und auf diese
  Zustimmenden müssen mindestens 75 v.H. der Beitragsanteile entfallen. Die Lesart, dass die Anteile der Mehrheit gemeint sind, ist ausgewiesen.
* **Ein Güterweg-Bescheid bildet die Interessentschaft erst mit der Aufhebung der Bringungsrechte (`interessentschaft_erst_mit_bedingung`).**
* **Zum Beispiel: Wer im elften Jahr nach der Zahlung ausscheidet, erhält nichts zurück (`erstattung_nach_zehn_jahren`);** bei angebrochenem Jahr lässt der Text offen, ob es zählt, das Modell gibt beide Grenzen.
* **Eine halbe Stunde nach dem Beginn zählen die Anteile nicht mehr (`halbe_stunde_ohne_anteile`),** die Einladung aller und der Obmann bleiben nötig.

## Nicht modelliert

* @nicht-modelliert 20000250/p18/abs1/satz1: Grundpflicht zum Beitrag nach der Bedeutung der Straße für den örtlichen Verkehr, ohne Maß; die Mindestsätze des Satzes 2 sind gerechnet
* @nicht-modelliert 20000250/p23/abs4/satz2: Inhalt der Jahresrechnung (Einnahmen und Ausgaben)
* @nicht-modelliert 20000250/p18/abs2: Festsetzung und Neufestsetzung des Beitrags durch die Behörde, Verfahren
* @nicht-modelliert 20000250/p18/abs3: Zustimmung der zahlenden Gemeinden zu Beschlüssen, die die Straßenbaulast berühren
* @nicht-modelliert 20000250/p18/abs4: Verweis auf die Vorschreibung nach § 23
* @nicht-modelliert 20000250/p20/abs1: die beiden Wege der Bildung, in den Funktionen zu Abs 2 bis 4
* @nicht-modelliert 20000250/p20/abs5: Aufzählung, wer Interessent sein kann
* @nicht-modelliert 20000250/p20/abs6: Antragsberechtigung und Beilagen
* @nicht-modelliert 20000250/p20/abs7: mündliche Verhandlung, Kundmachung, Auflage des Plans
* @nicht-modelliert 20000250/p20/abs8: Inhalt des Bescheides
* @nicht-modelliert 20000250/p20/abs10: Rechtsform, ohne Bedingung zum Rechnen
* @nicht-modelliert 20000250/p23/abs1: Inhalt des Jahresvoranschlags
* @nicht-modelliert 20000250/p23/abs3: außerordentliche Beiträge, sinngemäße Anwendung des Abs 2
* @nicht-modelliert 20000250/p23/abs5: Vorschreibung zusätzlicher und nachträglicher Beiträge durch die Behörde
* @nicht-modelliert 20000250/p23/abs6: Eintreibung im Verwaltungsweg
* @nicht-modelliert 20000250/p26/abs1: die beiden Wege des Ausscheidens
* @nicht-modelliert 20000250/p26/abs2: Genehmigung eines Ausscheidensvertrags, Verweis auf § 20 Abs 5 und § 21
* @nicht-modelliert 20000250/p26/abs3: Ausscheiden durch Bescheid
* @nicht-modelliert 20000250/p27/abs1: Aufzählung der Organe
* @nicht-modelliert 20000250/p27/abs3: Übergang der Aufgaben an die Vollversammlung
* @nicht-modelliert 20000250/p28/abs1: Zusammensetzung der Vollversammlung
* @nicht-modelliert 20000250/p28/abs2: Aufzählung der Beschlussgegenstände
* @nicht-modelliert 20000250/p28/abs3: Einberufung und Ladung (Fristen mit Rahmen, noch nicht modelliert)
* @nicht-modelliert 20000250/p28/abs4: Videokonferenz
* @nicht-modelliert 20000250/p28/abs8: Umlaufweg
* @nicht-modelliert 20000250/p28/abs9: Niederschrift
* @nicht-modelliert 20000250/p28/abs10: erste Sitzung unter Leitung der Behörde
* @nicht-modelliert 20000250/p29/abs2: Aufzählung der Beschlussgegenstände
* @nicht-modelliert 20000250/p29/abs5: Verweis auf die Videokonferenz nach § 28 Abs 4
* @nicht-modelliert 20000250/p29/abs7: Verweis auf den Umlaufweg nach § 28 Abs 8
* @nicht-modelliert 20000250/p31/abs1: Wahl und Pflichten des Kassiers
* @nicht-modelliert 20000250/p31/abs2: Wahl und Aufgaben der Rechnungsprüfer
* @nicht-modelliert 20000250/p32/abs1: die beiden Wege der Auflösung
* §§ 19, 21, 22, 24, 25, 30, 33 (Auflassung, Satzung, Beitragsanteile, Rechtsnachfolge, nachträgliche Einbeziehung, Obmann, Aufsicht).
* Ob die Satzung § 21 entspricht und ob die Straße eine Verkehrsbedeutung nach § 16 Abs 3 hat oder einen verkehrsmäßigen Vorteil bringt, sind Wertungen.
-/

-- Modultabelle: §§ 18, 20, 23, 26 bis 32 Tiroler Straßengesetz (Straßeninteressentschaft: Bildung, Gemeindebeitrag, Vorstellung, Erstattung, Ausschuss, Quorum, Mehrheiten, Auflösung) | `antrag_braucht_beide`, `halbe_stunde_ohne_anteile`

namespace AustrianLawLean.TirStrG.Interessentschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfristAnhaengig behoerdenfrist)

/-- Inkrafttreten des Gesetzes (§ 84 Abs 1). -/
def giltAb : Datum := ⟨1989, 4, 1⟩
/-- Fristenden mit Verschiebung am freien Tag rechnet das Modell erst ab 2000 (der Kalender beginnt dort). -/
def ab2000 : Datum := ⟨2000, 1, 1⟩
/-- § 20 Abs 9 in der gelesenen Fassung. -/
def giltAbAbs9 : Datum := ⟨2017, 3, 31⟩
/-- § 28 Abs 6: ‚volljährige und entscheidungsfähige‘ Vertreter. -/
def giltAbVertretung : Datum := ⟨2020, 1, 1⟩

/-! ## § 18 Abs 1: Mindestbeitrag der Gemeinden -/

/-- Mindestbeitrag der Gemeinde in Prozent der Straßenbaulast der Interessentschaft. `none`: Der Text nennt für Straßen ohne ganzjährig bewohnte Gebäude keinen
    Mindestsatz (Lesart: die ‚sofern‘-Klausel steht unter der Voraussetzung der bewohnten Gebäude), oder der Stichtag liegt vor 1989.
    @key 20000250/p18/abs1/satz2 -/
def mindestbeitragProzent (stichtag : Datum) (ganzjaehrigBewohnt nurInteressentenKfz : Bool) : Option Nat :=
  if stichtag.lt giltAb then none
  else if !ganzjaehrigBewohnt then none
  else some (if nurInteressentenKfz then 30 else 50)

/-- **Die Widmung nur für die Interessenten senkt den Mindestsatz** von 50 auf 30 v.H. -/
theorem nur_interessenten_senkt (d : Datum) (b : Bool) (n m : Nat) (h₁ : mindestbeitragProzent d b true = some n)
    (h₂ : mindestbeitragProzent d b false = some m) : n < m := by
  unfold mindestbeitragProzent at h₁ h₂
  split at h₁
  · simp at h₁
  · split at h₂
    · simp at h₂
    · cases b <;> simp at h₁ h₂; omega

example : mindestbeitragProzent ⟨2026, 1, 1⟩ true false = some 50 ∧ mindestbeitragProzent ⟨2026, 1, 1⟩ true true = some 30 ∧
    mindestbeitragProzent ⟨2026, 1, 1⟩ false true = none ∧ mindestbeitragProzent ⟨1989, 3, 31⟩ true false = none ∧
    mindestbeitragProzent ⟨1989, 4, 1⟩ true false = some 50 := by decide
example : (30 : Nat) < 50 := nur_interessenten_senkt ⟨2026, 1, 1⟩ true 30 50 (by decide) (by decide)

/-! ## § 20: Bildung -/

/-- **§ 20 Abs 2**: Ist die Genehmigung eines Bildungsvertrags zu erteilen? Der Vertrag muss schriftlich zwischen allen Interessenten sein (Abs 1 lit a).
    § 16 Abs 4 (Landes- und Gemeindestraßen) gilt für beide Wege und ist hier nicht als Eingabe geführt.
    @key 20000250/p20/abs2 -/
def vertragZuGenehmigen (d : Datum) (schriftlichAlle : Bool) (verkehrsbedeutung satzungEntspricht : Wertung) : Option Wertung :=
  if d.lt giltAb then none
  else some (if !schriftlichAlle then nein else und verkehrsbedeutung satzungEntspricht)

/-- **§ 20 Abs 3 lit c**: Zustimmende `zustimmend` von `gesamt` Interessenten mit zusammen `anteilHundertstel` Hundertstelprozent der Beitragsanteile (7500 = 75 v.H.).
    Lesart: Die einfache Mehrheit ist eine Kopfmehrheit, und auf genau diese Zustimmenden müssen die 75 v.H. entfallen. `none` bei unmöglichen Zahlen. -/
def zustimmungGenuegt (gesamt zustimmend anteilHundertstel : Nat) : Option Bool :=
  if gesamt = 0 ∨ gesamt < zustimmend ∨ 10000 < anteilHundertstel then none
  else some (decide (gesamt < 2 * zustimmend ∧ 7500 ≤ anteilHundertstel))

/-- **§ 20 Abs 3**: Ist auf Antrag eine Interessentschaft zu bilden? Antragsberechtigt ist nur, wer nach Abs 5 als Interessent in Betracht kommt (Abs 6).
    Der Bescheid muss die Straße zur Interessentenstraße erklären (Abs 8 lit a); Landes- und Gemeindestraßen dürfen das nicht werden (§ 16 Abs 4).
    @key 20000250/p20/abs3 -/
def aufAntragZuBilden (d : Datum) (antragstellerInteressent landesOderGemeindestrasse : Bool) (verkehrsbedeutung vorteilAlle : Wertung) (gesamt zustimmend anteil : Nat) : Option Wertung :=
  if d.lt giltAb then none
  else (zustimmungGenuegt gesamt zustimmend anteil).map fun m =>
    if !antragstellerInteressent || landesOderGemeindestrasse then nein else und (und verkehrsbedeutung vorteilAlle) (Wertung.ofBool m)

/-- **Ohne beide Mehrheiten keine Bildung auf Antrag.** -/
theorem antrag_braucht_beide (d : Datum) (a l : Bool) (v w : Wertung) (g z p : Nat) (h : aufAntragZuBilden d a l v w g z p = some ja) :
    g < 2 * z ∧ 7500 ≤ p := by
  by_cases hm : g < 2 * z ∧ 7500 ≤ p
  · exact hm
  · have hf : decide (g < 2 * z ∧ 7500 ≤ p) = false := decide_eq_false hm
    unfold aufAntragZuBilden zustimmungGenuegt at h
    rw [hf] at h
    split at h
    · simp at h
    · split at h
      · simp at h
      · cases a <;> cases l <;> cases v <;> cases w <;> simp [und, Wertung.ofBool] at h

/-- **§ 20 Abs 4**: Die Behörde *kann* von Amts wegen bilden (`ja` = Befugnis besteht, keine Pflicht), wenn (dringendes Verkehrsbedürfnis eines bestimmten
    Benützerkreises oder dringend nötige Verbindung zu einer öffentlichen Verkehrseinrichtung) und Vorteil für alle. Nicht für Landes- und Gemeindestraßen (§ 16 Abs 4).
    @key 20000250/p20/abs4 -/
def vonAmtsWegenMoeglich (d : Datum) (landesOderGemeindestrasse : Bool) (dringendesBeduerfnis dringendeVerbindung vorteilAlle : Wertung) : Option Wertung :=
  if d.lt giltAb then none
  else some (if landesOderGemeindestrasse then nein else und (oder dringendesBeduerfnis dringendeVerbindung) vorteilAlle)

example : vertragZuGenehmigen ⟨2026, 1, 1⟩ true ja ja = some ja ∧ vertragZuGenehmigen ⟨2026, 1, 1⟩ false ja ja = some nein ∧
    vertragZuGenehmigen ⟨2026, 1, 1⟩ true ja nein = some nein ∧ vertragZuGenehmigen ⟨1989, 3, 31⟩ true ja ja = none := by decide
/-- Zehn Interessenten: sechs mit 75,00 v.H. genügen, fünf nicht (keine Mehrheit), sechs mit 74,99 v.H. nicht. -/
example : zustimmungGenuegt 10 6 7500 = some true ∧ zustimmungGenuegt 10 5 9000 = some false ∧ zustimmungGenuegt 10 6 7499 = some false ∧
    zustimmungGenuegt 0 0 0 = none ∧ zustimmungGenuegt 3 4 8000 = none ∧ zustimmungGenuegt 3 2 10001 = none := by decide
example : aufAntragZuBilden ⟨2026, 1, 1⟩ true false ja ja 10 6 7500 = some ja ∧ aufAntragZuBilden ⟨2026, 1, 1⟩ false false ja ja 10 6 7500 = some nein ∧
    aufAntragZuBilden ⟨2026, 1, 1⟩ true true ja ja 10 6 7500 = some nein ∧
    aufAntragZuBilden ⟨2026, 1, 1⟩ true false offen ja 10 6 7500 = some offen ∧ aufAntragZuBilden ⟨2026, 1, 1⟩ true false offen ja 10 5 7500 = some nein := by decide
example : (10 < 2 * 6) ∧ 7500 ≤ 7500 := antrag_braucht_beide ⟨2026, 1, 1⟩ true false ja ja 10 6 7500 (by decide)
example : vonAmtsWegenMoeglich ⟨2026, 1, 1⟩ false nein ja ja = some ja ∧ vonAmtsWegenMoeglich ⟨2026, 1, 1⟩ false nein nein ja = some nein ∧
    vonAmtsWegenMoeglich ⟨2026, 1, 1⟩ false ja nein nein = some nein ∧ vonAmtsWegenMoeglich ⟨2026, 1, 1⟩ true ja ja ja = some nein := by decide

/-! ## § 20 Abs 9: Güter- und Seilweg -/

/-- **§ 20 Abs 9 Satz 1 und 2**: Ist am Tag `tag` die Interessentschaft aus einem Bescheid über einen Güter- und Seilweg wirksam gebildet? `aufgehoben`: Tag, an dem die
    Agrarbehörde die Bringungsrechte aufgehoben hat; `gerichtsTageAbErlassung` und `gerichtsTageAbRechtskraft`: die nicht einzurechnenden Tage eines Verfahrens vor LVwG, VwGH oder VfGH je
    Zählweise (Tage vor Beginn der jeweiligen Jahresfrist zählen dort nicht).
    Der Wortlaut zählt das Jahr ab der Erlassung des Bescheides, VwGH Ra 2026/07/0122 L02 ab seiner Rechtskraft: Liegt die Aufhebung nur nach einer der beiden
    Zählungen rechtzeitig, ist die Antwort `offen`. Endet ein Jahr an einem freien Tag oder im Frühjahr 2020, ebenso.
    `none`: Bescheid vor der gelesenen Fassung oder Rechtskraft vor der Erlassung.
    @key 20000250/p20/abs9 -/
def gueterwegWirksam (erlassen rechtskraft : Datum) (aufgehoben : Option Datum) (gerichtsTageAbErlassung gerichtsTageAbRechtskraft : Nat) (tag : Datum) : Option Wertung :=
  if erlassen.lt giltAbAbs9 ∨ rechtskraft.lt erlassen then none
  else some <| match aufgehoben with
    | none => nein
    | some a =>
      if tag.lt a then nein
      else if a.lt erlassen then offen
      else
        let abErlassung := behoerdenfrist erlassen (Datum.plusTage (erlassen.plusJahre 1) gerichtsTageAbErlassung) a
        let abRechtskraft := behoerdenfrist rechtskraft (Datum.plusTage (rechtskraft.plusJahre 1) gerichtsTageAbRechtskraft) a
        if abErlassung == abRechtskraft then abErlassung else offen

/-- **Ohne Aufhebung der Bringungsrechte ist die Interessentschaft nie wirksam gebildet** (VwGH Ra 2026/07/0122 L02: erst nach Bedingungseintritt). -/
theorem interessentschaft_erst_mit_bedingung (e r t : Datum) (n m : Nat) (h : e.lt giltAbAbs9 = false) (hr : r.lt e = false) :
    gueterwegWirksam e r none n m t = some nein := by
  simp [gueterwegWirksam, h, hr]

/-- Erlassen Montag 8. Juni 2026, rechtskräftig Montag 6. Juli 2026: bis 8. Juni 2027 nach beiden Zählungen rechtzeitig, dazwischen `offen`, nach dem 6. Juli 2027 zu spät. -/
example : gueterwegWirksam ⟨2026, 6, 8⟩ ⟨2026, 7, 6⟩ (some ⟨2027, 6, 8⟩) 0 0 ⟨2027, 8, 1⟩ = some ja ∧
    gueterwegWirksam ⟨2026, 6, 8⟩ ⟨2026, 7, 6⟩ (some ⟨2027, 6, 15⟩) 0 0 ⟨2027, 8, 1⟩ = some offen ∧
    gueterwegWirksam ⟨2026, 6, 8⟩ ⟨2026, 7, 6⟩ (some ⟨2027, 7, 7⟩) 0 0 ⟨2027, 8, 1⟩ = some nein ∧
    gueterwegWirksam ⟨2026, 6, 8⟩ ⟨2026, 6, 8⟩ (some ⟨2027, 6, 9⟩) 0 0 ⟨2027, 8, 1⟩ = some nein ∧
    gueterwegWirksam ⟨2026, 6, 8⟩ ⟨2026, 6, 8⟩ (some ⟨2027, 6, 9⟩) 1 1 ⟨2027, 8, 1⟩ = some ja ∧
    gueterwegWirksam ⟨2026, 6, 8⟩ ⟨2026, 7, 6⟩ (some ⟨2027, 3, 1⟩) 0 0 ⟨2027, 2, 28⟩ = some nein ∧
    gueterwegWirksam ⟨2026, 6, 8⟩ ⟨2026, 6, 7⟩ none 0 0 ⟨2027, 8, 1⟩ = none ∧
    gueterwegWirksam ⟨2017, 3, 30⟩ ⟨2017, 4, 30⟩ none 0 0 ⟨2030, 1, 1⟩ = none := by decide +kernel
/-- Fällt das Jahresende auf Sonntag 6. Juni 2027, ist eine Aufhebung am Montag 7. Juni `offen`; ebenso im Frühjahr 2020. -/
example : gueterwegWirksam ⟨2026, 6, 6⟩ ⟨2026, 6, 6⟩ (some ⟨2027, 6, 7⟩) 0 0 ⟨2027, 7, 1⟩ = some offen ∧
    gueterwegWirksam ⟨2019, 4, 1⟩ ⟨2019, 4, 1⟩ (some ⟨2020, 4, 15⟩) 0 0 ⟨2021, 1, 1⟩ = some offen := by decide +kernel
example : gueterwegWirksam ⟨2026, 6, 8⟩ ⟨2026, 7, 6⟩ none 0 0 ⟨2027, 1, 1⟩ = some nein := interessentschaft_erst_mit_bedingung _ _ _ _ _ (by decide) (by decide)

/-- Ein Verfahren vor dem LVwG zwischen Erlassung und Rechtskraft verlängert nur die ab der Erlassung gezählte Frist. -/
example : gueterwegWirksam ⟨2024, 6, 1⟩ ⟨2025, 6, 1⟩ (some ⟨2027, 3, 1⟩) 365 0 ⟨2027, 4, 1⟩ = some nein := by decide +kernel

/-! ## § 23: Beiträge -/

/-- **§ 23 Abs 2 Satz 1 und 2**: Anteil eines Interessenten in Cent an den veranschlagten Aufwendungen abzüglich des Gemeindebeitrags, `anteil` in Hundertstelprozent.
    Nicht für ehemalige Weginteressentschaften und
    Weggemeinschaften, die nach § 79 Abs 2 Satz 3 nach bisheriger Übung bzw. Satzung aufteilen.
    `none`, wenn der Gemeindebeitrag den Aufwand übersteigt, der Anteil über 100 v.H. liegt oder der Betrag nicht in ganzen Cent aufgeht (keine Rundungsregel).
    @key 20000250/p23/abs2/satz1-2 -/
def beitragCent (aufwandCent gemeindeCent anteil : Nat) : Option Nat :=
  if aufwandCent < gemeindeCent ∨ 10000 < anteil then none
  else if (aufwandCent - gemeindeCent) * anteil % 10000 ≠ 0 then none
  else some ((aufwandCent - gemeindeCent) * anteil / 10000)

/-- **§ 23 Abs 2 Satz 3**: Ist die Vorstellung am Tag `eingabe` rechtzeitig? Frist: zwei Wochen ab Zustellung. Sie läuft in einem anhängigen Verfahren; im Frühjahr 2020
    daher auch Neubeginn am 1. Mai 2020 (dann bis 15. Mai). `eingabe` ist der Tag der Postaufgabe oder des Einlangens ohne Post
    (§ 33 Abs 3 AVG).
    @key 20000250/p23/abs2/satz3 -/
def vorstellungRechtzeitig (zustellung eingabe : Datum) : Option Wertung :=
  if zustellung.lt ab2000 then none
  else some (antragsfristAnhaengig zustellung (Datum.plusTage zustellung 14) ⟨2020, 5, 15⟩ eingabe)

/-- **§ 23 Abs 4 Satz 1**: Ist die Jahresrechnung für das Jahr `jahr` am Tag `erstellt` rechtzeitig erstellt (bis 1. Juni des Folgejahres, ‚abgelaufenen Jahr‘ Satz 2)?
    @key 20000250/p23/abs4/satz1 -/
def jahresrechnungRechtzeitig (jahr : Nat) (erstellt : Datum) : Option Wertung :=
  if jahr < 2000 then none else some (behoerdenfrist ⟨jahr + 1, 1, 1⟩ ⟨jahr + 1, 6, 1⟩ erstellt)

/-- 1 000 Euro Aufwand, 500 Euro Gemeindebeitrag, 25 v.H. Anteil: 125 Euro. -/
example : beitragCent 100000 50000 2500 = some 12500 ∧ beitragCent 100000 100001 2500 = none ∧ beitragCent 100000 0 10001 = none ∧
    beitragCent 101 0 2500 = none ∧ beitragCent 100000 100000 2500 = some 0 := by decide
/-- Zustellung Freitag 5. Juni 2026: Ende Freitag 19. Juni. -/
example : vorstellungRechtzeitig ⟨2026, 6, 5⟩ ⟨2026, 6, 19⟩ = some ja ∧ vorstellungRechtzeitig ⟨2026, 6, 5⟩ ⟨2026, 6, 20⟩ = some nein ∧
    vorstellungRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = none := by decide +kernel
/-- Zustellung Samstag 6. Juni 2026: Ende Samstag 20. Juni, rückt auf Montag 22. Juni. -/
example : vorstellungRechtzeitig ⟨2026, 6, 6⟩ ⟨2026, 6, 22⟩ = some ja ∧ vorstellungRechtzeitig ⟨2026, 6, 6⟩ ⟨2026, 6, 23⟩ = some nein := by decide +kernel
/-- Zustellung 20. März 2020: Eine Vorstellung am 11. Mai 2020 ist nicht sicher verspätet. -/
example : vorstellungRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 5, 11⟩ = some offen := by decide +kernel
example : jahresrechnungRechtzeitig 2025 ⟨2026, 6, 1⟩ = some ja ∧ jahresrechnungRechtzeitig 2025 ⟨2026, 6, 2⟩ = some nein ∧
    jahresrechnungRechtzeitig 1999 ⟨2000, 6, 1⟩ = none := by decide +kernel

/-! ## § 26 Abs 4: Erstattung beim Ausscheiden -/

/-- **§ 23 Abs 4 Satz 3**: Der Unterschied zwischen Jahresvoranschlag und Jahresrechnung, in Cent. Positiv: den Interessenten ist der Betrag
    vorzuschreiben; negativ: er ist bei den Beiträgen des nächsten Jahres anzurechnen; null: nichts. Eingegeben werden die von den
    Interessenten zu tragenden Beträge nach Voranschlag und Rechnung.
    @key 20000250/p23/abs4/satz3 -/
def unterschiedCent (voranschlagCent rechnungCent : Nat) : Int := (rechnungCent : Int) - voranschlagCent

/-- Nachforderung, Anrechnung und Gleichstand. -/
example : unterschiedCent 100000 120000 = 20000 ∧ unterschiedCent 120000 100000 = -20000 ∧ unterschiedCent 100000 100000 = 0 := by decide

/-- Vollendete und angebrochene Jahre seit der Zahlung: die kleinste Zahl `k ≤ 10` mit `austritt ≤ zahlung + k Jahre`, sonst 11. -/
def angebrocheneJahre (zahlung austritt : Datum) : Nat :=
  ((List.range 11).find? fun k => austritt.le (zahlung.plusJahre k)).getD 11

/-- **§ 26 Abs 4**: Spanne des Erstattungsbetrags in Cent (untere und obere Grenze) bei jährlicher Abschreibung von 10 v.H. Die untere Grenze zählt das
    angebrochene Jahr voll, die obere nicht. `none`: Austritt vor der Zahlung, Zahlung vor 1989 oder Betrag geht nicht in ganzen Cent auf. Die Grenzen sind
    der Rahmen für die Festsetzung des ‚angemessenen Teils‘.
    @key 20000250/p26/abs4 -/
def erstattungCent (beitragCent : Nat) (zahlung austritt : Datum) : Option (Nat × Nat) :=
  if zahlung.lt giltAb ∨ austritt.lt zahlung ∨ beitragCent % 10 ≠ 0 then none
  else
    let angebrochen := angebrocheneJahre zahlung austritt
    let vollendet := if zahlung.plusJahre angebrochen == austritt then angebrochen else angebrochen - 1
    some (beitragCent / 10 * (10 - angebrochen), beitragCent / 10 * (10 - vollendet))

/-- **Nach mehr als zehn Jahren bleibt nichts zu erstatten** (Zahlung 2015, Austritt nach dem zehnten Jahrestag). -/
theorem erstattung_nach_zehn_jahren : erstattungCent 100000 ⟨2015, 5, 4⟩ ⟨2025, 5, 5⟩ = some (0, 0) := by decide +kernel

/-- Zahlung 4. Mai 2020, 1 000 Euro: am ersten Jahrestag genau 900 Euro, einen Tag danach 800 bis 900 Euro, am Zahlungstag 1 000 Euro. -/
example : erstattungCent 100000 ⟨2020, 5, 4⟩ ⟨2021, 5, 4⟩ = some (90000, 90000) ∧
    erstattungCent 100000 ⟨2020, 5, 4⟩ ⟨2021, 5, 5⟩ = some (80000, 90000) ∧
    erstattungCent 100000 ⟨2020, 5, 4⟩ ⟨2020, 5, 4⟩ = some (100000, 100000) ∧
    erstattungCent 100000 ⟨2015, 5, 4⟩ ⟨2025, 5, 4⟩ = some (0, 0) ∧
    erstattungCent 100000 ⟨2015, 5, 4⟩ ⟨2024, 5, 5⟩ = some (0, 10000) ∧
    erstattungCent 100000 ⟨2020, 5, 4⟩ ⟨2020, 5, 3⟩ = none ∧ erstattungCent 100005 ⟨2020, 5, 4⟩ ⟨2021, 5, 4⟩ = none := by decide +kernel

/-! ## § 27 Abs 2 und § 29: Ausschuss -/

/-- Ausgang des § 27 Abs 2. -/
inductive Ausschuss where
  | entfaellt
  | kannEntfallen
  | zuBestellen
  deriving DecidableEq, Repr

/-- **§ 27 Abs 2**: Bis fünf Interessenten entfällt der Ausschuss, bis zehn kann er entfallen. Darüber ist er zu bestellen (Lesart aus § 27 Abs 1 lit b).
    @key 20000250/p27/abs2 -/
def ausschuss (interessenten : Nat) : Ausschuss :=
  if interessenten ≤ 5 then .entfaellt else if interessenten ≤ 10 then .kannEntfallen else .zuBestellen

/-- **§ 29 Abs 1 Satz 1**: Neben Obmann und Stellvertreter mindestens zwei und höchstens neun weitere Mitglieder.
    @key 20000250/p29/abs1/satz1 -/
def groesseZulaessig (weitere : Nat) : Bool := decide (2 ≤ weitere ∧ weitere ≤ 9)

/-- **§ 29 Abs 1 Satz 2**: Die weiteren Mitglieder sind auf fünf Jahre gewählt. `ja`: die Dauer läuft am Tag noch; am fünften Jahrestag der Wahl
    `offen` (Zählweise, Lesart); danach `nein`. `none` vor 1989 und vor der Wahl.
    @key 20000250/p29/abs1/satz2 -/
def ausschussPeriodeLaeuft (wahl tag : Datum) : Option Wertung :=
  if wahl.lt giltAb ∨ tag.lt wahl then none
  else some (if tag.lt (wahl.plusJahre 5) then ja else if (wahl.plusJahre 5).lt tag then nein else offen)

/-- Die fünf Jahre auf beiden Seiten. -/
example : ausschussPeriodeLaeuft ⟨2022, 3, 1⟩ ⟨2027, 2, 28⟩ = some ja ∧
    ausschussPeriodeLaeuft ⟨2022, 3, 1⟩ ⟨2027, 3, 1⟩ = some offen ∧
    ausschussPeriodeLaeuft ⟨2022, 3, 1⟩ ⟨2027, 3, 2⟩ = some nein ∧
    ausschussPeriodeLaeuft ⟨2022, 3, 1⟩ ⟨2022, 2, 28⟩ = none ∧
    ausschussPeriodeLaeuft ⟨1989, 3, 31⟩ ⟨1990, 1, 1⟩ = none ∧
    ausschussPeriodeLaeuft ⟨1995, 3, 1⟩ ⟨1996, 1, 1⟩ = some ja := by decide +kernel

/-- **§ 29 Abs 3**: Vorzeitige Neuwahl, wenn mindestens die Hälfte der Mitglieder sie verlangt oder mehr als die Hälfte vorzeitig ausgeschieden ist; `mitglieder` ist die
    Zahl aller Ausschussmitglieder einschließlich Obmann und Stellvertreter (Lesart). `none` bei mehr Verlangenden oder Ausgeschiedenen als Mitgliedern.
    @key 20000250/p29/abs3 -/
def neuwahl (mitglieder verlangen ausgeschieden : Nat) : Option Bool :=
  if mitglieder = 0 ∨ mitglieder < verlangen ∨ mitglieder < ausgeschieden then none
  else some (decide (mitglieder ≤ 2 * verlangen ∨ mitglieder < 2 * ausgeschieden))

/-- **§ 29 Abs 4**: Verlangt mindestens ein Drittel der Mitglieder eine Sitzung, so hat der Obmann binnen zwei Wochen einzuberufen; `einberufen` ist der Tag der
    Einberufung. `none`: kein Drittel (dann nur nach Bedarf) oder unmögliche Zahlen.
    @key 20000250/p29/abs4 -/
def sitzungRechtzeitigEinberufen (mitglieder verlangen : Nat) (verlangtAm einberufen : Datum) : Option Wertung :=
  if mitglieder = 0 ∨ mitglieder < verlangen ∨ 3 * verlangen < mitglieder ∨ verlangtAm.lt ab2000 then none
  else some (behoerdenfrist verlangtAm (Datum.plusTage verlangtAm 14) einberufen)

/-- **§ 29 Abs 6 Satz 1**: Beschlussfähig, wenn alle eingeladen sind, Obmann oder Stellvertreter anwesend ist und mindestens die Hälfte der weiteren Mitglieder.
    @key 20000250/p29/abs6/satz1 -/
def ausschussBeschlussfaehig (alleGeladen obmannOderStv : Bool) (weitere anwesendWeitere : Nat) : Option Bool :=
  if weitere < anwesendWeitere then none
  else some (alleGeladen && obmannOderStv && decide (weitere ≤ 2 * anwesendWeitere))

/-- **§ 29 Abs 6 Satz 2 bis 4**: Beschluss mit einfacher Mehrheit der anwesenden Mitglieder; Stimmenthaltung gilt als Ablehnung, bei Gleichstand entscheidet die Stimme
    des Obmannes (`obmannJa`). `none` bei mehr Ja-Stimmen als Anwesenden.
    @key 20000250/p29/abs6/satz2-4 -/
def ausschussBeschluss (anwesend ja_ : Nat) (obmannJa : Bool) : Option Bool :=
  if anwesend < ja_ then none
  else some (decide (anwesend < 2 * ja_) || (decide (anwesend = 2 * ja_) && obmannJa && decide (0 < anwesend)))

example : ausschuss 5 = .entfaellt ∧ ausschuss 6 = .kannEntfallen ∧ ausschuss 10 = .kannEntfallen ∧ ausschuss 11 = .zuBestellen := by decide
example : groesseZulaessig 1 = false ∧ groesseZulaessig 2 = true ∧ groesseZulaessig 9 = true ∧ groesseZulaessig 10 = false := by decide
/-- Sechs Mitglieder: drei Verlangende genügen, zwei nicht; drei Ausgeschiedene genügen nicht, vier schon. -/
example : neuwahl 6 3 0 = some true ∧ neuwahl 6 2 0 = some false ∧ neuwahl 6 0 3 = some false ∧ neuwahl 6 0 4 = some true ∧ neuwahl 6 7 0 = none := by decide
/-- Sechs Mitglieder, zwei verlangen (ein Drittel) am Montag 1. Juni 2026: Einberufung bis Montag 15. Juni. -/
example : sitzungRechtzeitigEinberufen 6 2 ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some ja ∧ sitzungRechtzeitigEinberufen 6 2 ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = some nein ∧
    sitzungRechtzeitigEinberufen 6 1 ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = none := by decide +kernel
example : ausschussBeschlussfaehig true true 4 2 = some true ∧ ausschussBeschlussfaehig true true 4 1 = some false ∧
    ausschussBeschlussfaehig true false 4 4 = some false ∧ ausschussBeschlussfaehig false true 4 4 = some false ∧ ausschussBeschlussfaehig true true 2 3 = none := by decide
example : ausschussBeschluss 6 4 false = some true ∧ ausschussBeschluss 6 3 true = some true ∧ ausschussBeschluss 6 3 false = some false ∧
    ausschussBeschluss 6 2 true = some false ∧ ausschussBeschluss 0 0 true = some false ∧ ausschussBeschluss 3 4 true = none := by decide

/-! ## § 28 Abs 5 bis 7: Vollversammlung -/

/-- **§ 28 Abs 5**: Beschlussfähigkeit. `obmann` und `weitere` sind die Beitragsanteile (Hundertstelprozent) des anwesenden Obmanns bzw. Stellvertreters und der
    weiteren Anwesenden. Ob ‚auf sie‘ den Obmann einschließt, ist offen: Überschreiten erst beide zusammen 50 v.H., antwortet das Modell `offen`. Ab 30 Minuten
    nach dem Beginn kommt es auf die Anteile nicht mehr an. Gilt nicht für die erste Sitzung nach einer Bildung durch Bescheid (Abs 10: noch kein Obmann,
    die Behörde leitet). `none` bei mehr als 100 v.H. oder vor 1989.
    @key 20000250/p28/abs5 -/
def vollversammlungBeschlussfaehig (stichtag : Datum) (alleGeladen obmannAnwesend : Bool) (obmann weitere minutenNachBeginn : Nat) : Option Wertung :=
  if stichtag.lt giltAb ∨ 10000 < obmann + weitere then none
  else some <|
    if !alleGeladen || !obmannAnwesend then nein
    else if 30 ≤ minutenNachBeginn then ja
    else if 5000 < weitere then ja
    else if 5000 < obmann + weitere then offen
    else nein

/-- **Eine halbe Stunde nach dem Beginn genügen Einladung aller und Obmann**, gleich wie groß die Anteile sind. -/
theorem halbe_stunde_ohne_anteile (d : Datum) (o w m : Nat) (hd : d.lt giltAb = false) (hs : o + w ≤ 10000) (hm : 30 ≤ m) :
    vollversammlungBeschlussfaehig d true true o w m = some ja := by
  have : ¬ (10000 < o + w) := by omega
  simp [vollversammlungBeschlussfaehig, hd, this, hm]

/-- **§ 28 Abs 6**: Vertretung eines Interessenten durch eine volljährige und entscheidungsfähige Person, höchstens drei vertretene Mitglieder. `schriftlich`:
    schriftliche Vollmacht; `bekanntOhneZweifel`: eine dem Obmann bekannte Person der in Satz 3 genannten Gruppen ohne Zweifel an Bestand und Umfang: dann
    ‚kann‘ von der Vorlage abgesehen werden (`offen`). `none` vor 2020 oder bei null Vertretenen.
    @key 20000250/p28/abs6 -/
def vertretungZulaessig (stichtag : Datum) (alterJahre : Nat) (entscheidungsfaehig : Wertung) (vertretene : Nat) (schriftlich bekanntOhneZweifel : Bool) : Option Wertung :=
  if stichtag.lt giltAbVertretung ∨ vertretene = 0 then none
  else some <|
    und (und (Wertung.ofBool (decide (18 ≤ alterJahre ∧ vertretene ≤ 3))) entscheidungsfaehig)
      (if schriftlich then ja else if bekanntOhneZweifel then offen else nein)

/-- Gegenstand eines Beschlusses nach § 28 Abs 7. -/
inductive Gegenstand where
  /-- Sonstiger Beschluss (auch Satzungsänderung ohne Änderung der Anteile). -/
  | sonstiges
  /-- Erklärung zur öffentlichen Interessentenstraße oder Änderung der Beitragsanteile. -/
  | erklaerungOderAnteile
  /-- Wahl eines Organs. -/
  | wahl
  deriving DecidableEq, Repr

/-- Stimmenlage. Anteile in Hundertstelprozent; die Köpfe: alle Interessenten, anwesende, Ja-Stimmen. Enthaltungen sind keine Ja-Stimmen. -/
structure Abstimmung where
  alle : Nat
  anwesend : Nat
  jaKoepfe : Nat
  anteilAnwesend : Nat
  anteilJa : Nat

/-- Mögliche Zahlen. -/
def Abstimmung.moeglich (a : Abstimmung) : Bool :=
  decide (0 < a.anwesend ∧ a.anwesend ≤ a.alle ∧ a.jaKoepfe ≤ a.anwesend ∧ a.anteilAnwesend ≤ 10000 ∧ a.anteilJa ≤ a.anteilAnwesend)

/-- **§ 28 Abs 7**: Ist der Beschluss angenommen? Sonstiges: mehr als 50 v.H. der Anteile der Anwesenden. Erklärung oder Anteilsänderung: Zustimmung aller Interessenten.
    Wahl: einfache Mehrheit der Stimmen (Köpfe) der Anwesenden. `some true` heißt nur, dass die Mehrheit nach Abs 7 erreicht ist: Berührt der Beschluss die
    Straßenbaulast, braucht er dazu die Zustimmung der beitragspflichtigen Gemeinden (§ 18 Abs 3). `none` bei unmöglichen Zahlen oder vor 1989.
    @key 20000250/p28/abs7 -/
def angenommen (stichtag : Datum) (g : Gegenstand) (a : Abstimmung) : Option Bool :=
  if stichtag.lt giltAb ∨ !a.moeglich then none
  else some <| match g with
    | .sonstiges => decide (a.anteilAnwesend < 2 * a.anteilJa)
    | .erklaerungOderAnteile => decide (a.jaKoepfe = a.alle)
    | .wahl => decide (a.anwesend < 2 * a.jaKoepfe)

/-- **Eine Änderung der Anteile braucht jede Stimme**: fehlt auch nur eine, ist sie nicht angenommen. -/
theorem anteile_brauchen_alle (d : Datum) (a : Abstimmung) (h : angenommen d .erklaerungOderAnteile a = some true) : a.jaKoepfe = a.alle := by
  unfold angenommen at h
  split at h
  · simp at h
  · simpa using h

example : vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ true true 2000 5001 0 = some ja ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ true true 2000 3001 0 = some offen ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ true true 2000 3000 29 = some nein ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ true true 2000 3000 30 = some ja ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ false true 2000 7000 60 = some nein ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ true false 2000 7000 60 = some nein ∧
    vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ true true 5000 5001 0 = none := by decide
example : vollversammlungBeschlussfaehig ⟨2026, 1, 1⟩ true true 100 0 45 = some ja := halbe_stunde_ohne_anteile _ _ _ _ (by decide) (by decide) (by decide)
example : vertretungZulaessig ⟨2026, 1, 1⟩ 18 ja 3 true false = some ja ∧ vertretungZulaessig ⟨2026, 1, 1⟩ 18 ja 4 true false = some nein ∧
    vertretungZulaessig ⟨2026, 1, 1⟩ 17 ja 1 true false = some nein ∧ vertretungZulaessig ⟨2026, 1, 1⟩ 40 ja 1 false true = some offen ∧
    vertretungZulaessig ⟨2026, 1, 1⟩ 40 ja 1 false false = some nein ∧ vertretungZulaessig ⟨2026, 1, 1⟩ 40 offen 1 true false = some offen ∧
    vertretungZulaessig ⟨2019, 12, 31⟩ 40 ja 1 true false = none ∧ vertretungZulaessig ⟨2026, 1, 1⟩ 40 ja 0 true false = none := by decide
/-- Zehn Interessenten, sechs anwesend mit 60 v.H.: Mehr als 30 v.H. Ja genügt für den Sachbeschluss; die Wahl braucht vier Köpfe; die Anteilsänderung alle zehn. -/
example : angenommen ⟨2026, 1, 1⟩ .sonstiges ⟨10, 6, 2, 6000, 3001⟩ = some true ∧ angenommen ⟨2026, 1, 1⟩ .sonstiges ⟨10, 6, 5, 6000, 3000⟩ = some false ∧
    angenommen ⟨2026, 1, 1⟩ .wahl ⟨10, 6, 4, 6000, 100⟩ = some true ∧ angenommen ⟨2026, 1, 1⟩ .wahl ⟨10, 6, 3, 6000, 5000⟩ = some false ∧
    angenommen ⟨2026, 1, 1⟩ .erklaerungOderAnteile ⟨10, 10, 10, 10000, 10000⟩ = some true ∧
    angenommen ⟨2026, 1, 1⟩ .erklaerungOderAnteile ⟨10, 6, 6, 6000, 6000⟩ = some false ∧
    angenommen ⟨2026, 1, 1⟩ .wahl ⟨10, 11, 3, 6000, 100⟩ = none := by decide
example : (10 : Nat) = 10 := anteile_brauchen_alle ⟨2026, 1, 1⟩ ⟨10, 10, 10, 10000, 10000⟩ (by decide)

/-! ## §§ 31 und 32: Rechnungsprüfer und Auflösung -/

/-- **§ 31 Abs 3**: Darf eine Person Rechnungsprüfer sein, die dem Ausschuss, dem Obmannamt oder der Kassierfunktion angehört? Nein. Die übrigen Voraussetzungen
    (Wahl aus der Mitte, § 31 Abs 2) prüft die Funktion nicht: `true` heißt nur, dass Abs 3 nicht entgegensteht.
    @key 20000250/p31/abs3 -/
def pruefungNichtAusgeschlossen (imAusschuss istObmann istKassier : Bool) : Bool := !(imAusschuss || istObmann || istKassier)

/-- **§ 32 Abs 2**: Ist die Genehmigung eines Auflösungsbeschlusses zu erteilen? Alle drei Voraussetzungen.
    @key 20000250/p32/abs2 -/
def aufloesungZuGenehmigen (aufgelassen pflichtenNach47 verbindlichkeitenGesichert : Wertung) : Wertung :=
  und (und aufgelassen pflichtenNach47) verbindlichkeitenGesichert

/-- **§ 32 Abs 3 Satz 1**: Hat die Behörde am Tag `tag` die Interessentschaft von Amts wegen aufzulösen? `beschluss` ist der Tag des Auflösungsbeschlusses, `aufgelassen`
    der der Auflassung der Straße. `offen` an einem Jahresende, das auf einen freien Tag fällt; `none` bei Auflassung vor 2000.
    Annahme: `beschluss` ist der genehmigte Beschluss (§ 32 Abs 2); ob ein versagter Beschluss Abs 3 sperrt, ist nicht geregelt.
    @key 20000250/p32/abs3 -/
def vonAmtsWegenAufzuloesen (aufgelassen : Datum) (beschluss : Option Datum) (tag : Datum) : Option Wertung :=
  if aufgelassen.lt ab2000 then none
  else
    let frist := behoerdenfrist aufgelassen (aufgelassen.plusJahre 1)
    some <| match beschluss with
      | some b => if b.le tag then nicht (frist b) else nicht (frist tag)
      | none => nicht (frist tag)

example : pruefungNichtAusgeschlossen false false false = true ∧ pruefungNichtAusgeschlossen true false false = false ∧
    pruefungNichtAusgeschlossen false true false = false ∧ pruefungNichtAusgeschlossen false false true = false := by decide
example : aufloesungZuGenehmigen ja ja ja = ja ∧ aufloesungZuGenehmigen ja ja nein = nein ∧ aufloesungZuGenehmigen ja nein ja = nein ∧
    aufloesungZuGenehmigen nein ja ja = nein ∧ aufloesungZuGenehmigen ja offen ja = offen := by decide
/-- Auflassung Mittwoch 10. Juni 2026: ein Jahr endet Donnerstag 10. Juni 2027. -/
example : vonAmtsWegenAufzuloesen ⟨2026, 6, 10⟩ none ⟨2027, 6, 10⟩ = some nein ∧ vonAmtsWegenAufzuloesen ⟨2026, 6, 10⟩ none ⟨2027, 6, 11⟩ = some ja ∧
    vonAmtsWegenAufzuloesen ⟨2026, 6, 10⟩ (some ⟨2027, 6, 10⟩) ⟨2028, 1, 1⟩ = some nein ∧
    vonAmtsWegenAufzuloesen ⟨2026, 6, 10⟩ (some ⟨2027, 6, 11⟩) ⟨2028, 1, 1⟩ = some ja ∧
    vonAmtsWegenAufzuloesen ⟨1999, 6, 10⟩ none ⟨2028, 1, 1⟩ = none := by decide +kernel

end AustrianLawLean.TirStrG.Interessentschaft
