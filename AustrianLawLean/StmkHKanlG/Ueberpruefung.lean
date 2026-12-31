import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.StmkHKanlG.Begriffe

/-!
# Steiermärkisches Heizungs- und Klimaanlagengesetz 2021 (StHKanlG 2021): Überprüfung und Inspektion

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Heizungs- und Klimaanlagengesetz 2021 – StHKanlG 2021
(Gesetzesnummer 20001304), in Kraft am 31. Dezember 2026. Abgerufen am 30. und 31. Dezember 2026. Fassung: § 1 (`LST40028416`),
§ 20 (`LST40023403`), § 21 (`LST40023404`), § 23 (`LST40023406`), § 24 (`LST40028420`). Die Fassung seit 8. Oktober 2021
(LGBl. Nr. 92/2021, § 39a Abs 3) hat § 1 Abs 2 und 3 und § 24 geändert; deshalb beginnt die Modellierung an diesem Tag.

## Geltungsbeginn

`erstpruefung` und `wiederkehrend` geben für Tage vor dem 8. Oktober 2021 `vorGeltungsbeginn`, `inspektionspflicht` und
`zweijaehrigeKontrolle` geben `.offen`. `verordnungsAusnahme`, `mangelfristHoechstWochen` und `verlaengerung` haben keinen
Tag als Eingabe; sie gelten nur für die geltende Fassung. Für frühere Tage ist die Fassung nicht gelesen; das ist eine Modellgrenze, kein Befund.
Die Fristen der §§ 20 und 23 gelten in der Fassung, die seit 2019 unverändert ist; die Fassung von 2016 bis 2019 ist
nicht verglichen.

## Lesarten

* **Erstüberprüfung nach § 20 Abs 1: Art, nicht Frist.** Die Frist „binnen vier Wochen nach Erstinbetriebnahme“ wird hier nicht
  berechnet. Ihr Ende hängt an der Verschiebung auf einen Werktag, die der Text nicht ausdrücklich regelt; eine Rechnung mit
  ‚Tag + 28‘ wäre ein eigener Vergleich und ist deshalb nicht gemacht (siehe ‚Nicht modelliert‘).
* **§ 21 Abs 1 Z 2 gegen § 12 Abs 1 Z 3 der Verordnung.** Für Anlagen ab 50 MW Brennstoffwärme verlangt das Gesetz „die in der
  Verordnung nach § 3 Abs. 1 Z 5 vorgesehene einfache Überprüfung“; die Verordnung sieht dort die umfassende jährliche Überprüfung vor. Das
  Modell gibt für diesen Bereich `widerspruch` und entscheidet nicht.
* **§ 21 Abs 3 nur bei Nachweis, nicht bei 250 Stunden.** Der Text verlangt „nachweislich weniger als 250 h/a“: ohne nachgewiesene Stunden steht
  die Tatfrage offen; eine nachgewiesene Zahl von 250 oder mehr gibt für diesen Absatz „nein“. Bis 250 Stunden nimmt die Verordnung
  (§ 10 Abs 3 Z 1) die Anlage ganz aus der Überprüfung aus; das kommt über `verordnungAusnahme` in die Art (`ausgenommenVO`).
  Dieselbe Ziffer verlangt, dass die verfügungsberechtigte Person das Vorliegen der Voraussetzung alle zwei Jahre kontrolliert und
  dokumentiert, also auch bei genau 250 Stunden. Diese Pflicht ist nicht modelliert; `zweijaehrigeKontrolle` beantwortet nur
  § 21 Abs 3 des Gesetzes.
* **§ 23 Abs 1 Satz 2 verdrängt die acht Wochen.** Bei mittelgroßen Anlagen mit verfehlten Emissionsgrenzwerten ist „eine solche
  Frist“ zu setzen, dass die Werte ohne vermeidbare Verzögerungen wieder eingehalten werden können. Das Modell liest das als
  eigene Regel ohne die Obergrenze des ersten Satzes.
* **§ 23 Abs 3 knüpft an die neuerliche Überprüfung.** Verlängert wird erst, wenn die Überprüfung nach Abs 2 ergibt, dass nur
  eine Erneuerung hilft. Die Eingabe `erneuerungNoetig` meint genau dieses Ergebnis.
* **§ 23 Abs 3 Satz 2 setzt die Erneuerung aus Satz 1 voraus.** Der Satz beginnt mit „Die Frist verlängert sich“ und bezieht sich
  damit auf die Frist des ersten Satzes. Die Prozentwerte sind ganze Prozent, eingeschlossen.
* **Ausnahme von der Inspektion nur mit Bescheid (§ 24 Abs 5).** Ohne Bescheid bleibt die Pflicht. Die Tatbestände der Ausnahme
  (Energieleistungsverträge, Versorgungsunternehmen, Gebäudeautomation) sind nicht nachgebaut; der Bescheid ist eine Eingabe.

## Nicht modelliert

* Die Verordnung nach § 3 Abs 1 Z 5 und Z 6 (Art und Intervall der Überprüfung im Einzelnen, Anlagendatenblatt, Inspektionsbericht):
  die Intervalle stehen in `StmkHKanlVO.Ueberpruefung`.
* Die Frist von vier Wochen (§ 20 Abs 1) und die Frist von einem Jahr für die erste Inspektion (§ 24, Verordnung § 13 Abs 3): ihr Ende ist
  nicht berechnet.
* Die behördlichen Anordnungen bei nicht fristgerechter Mängelbehebung (§ 23 Abs 4 und 5, Stilllegung, Ersatzvornahme): keine Frist des Modells.
* Die Stichjahre aus den Übergangsvorschriften (§ 36, Verordnung § 17 und § 17a): hängen an Daten der Anlage und an früheren Berichten.
* Die Inspektionspflicht für Klimaanlagen und ihre Ausnahme (§ 24a).
* Die Kontrolle der Voraussetzung nach § 10 Abs 3 Z 1 der Verordnung.
* Die Strafen (§ 35) und die Registrierung mittelgroßer Anlagen (§ 10 Abs 7, § 36 Abs 5).

@key 20001304/p1/abs2/satz1
@key 20001304/p1/abs3/satz1
@key 20001304/p20/abs1/satz1
@nicht-modelliert 20001304/p1/abs1: Gegenstand des Gesetzes (Übersicht der Regelungsbereiche).
@nicht-modelliert 20001304/p20/abs2: Prüfung der Typenschilder, CE-Kennzeichnung und Dokumentation bei Kleinfeuerungen; kein Ergebnis über die Art.
@nicht-modelliert 20001304/p20/abs3: Prüfprotokoll und Aufbewahrung von sechs Jahren; keine Frist im Modell.
@key 20001304/p21/abs1/satz1
@key 20001304/p21/abs3/satz1
@nicht-modelliert 20001304/p21/abs2: Prüfpunkte (Abgasklappe, Dichtheit, Verbrennungsluft) bei der Überprüfung; keine Rechtsfolge im Modell.
@nicht-modelliert 20001304/p21/abs3a: Ausnahmen bei mittelgroßen Anlagen mit Abweichungen von Grenzwerten; nicht modelliert.
@nicht-modelliert 20001304/p21/abs4: Prüfprotokoll und Aufbewahrung; keine Frist im Modell.
@key 20001304/p23/abs1/satz1
@nicht-modelliert 20001304/p23/abs2: Neuerliche einfache Überprüfung binnen vier Wochen nach Ablauf der Frist; Frist nicht berechnet.
@key 20001304/p23/abs3/satz1
@nicht-modelliert 20001304/p23/abs4: Verständigungspflicht der Prüfberechtigten gegenüber der Behörde; keine Rechtsfolge im Modell.
@nicht-modelliert 20001304/p23/abs5: Behördliche Anordnungen, Stilllegung und Ersatzvornahme; Verwaltungsverfahren.
@nicht-modelliert 20001304/p23/abs6: Aufzeichnungen bei mittelgroßen Anlagen; keine Frist im Modell.
@key 20001304/p24/abs1/satz1
@nicht-modelliert 20001304/p24/abs2: Inhalt des Inspektionsberichts mit Energieeffizienz-Empfehlungen; keine Rechtsfolge im Modell.
@nicht-modelliert 20001304/p24/abs3: Tatbestände der Ausnahme (Energieleistungsverträge, Versorger, Gebäudeautomation); nur als Bescheid-Eingabe erfasst.
@nicht-modelliert 20001304/p24/abs4: Antrag auf Ausnahme und vorzulegende Nachweise; Verfahrenspflicht.
@nicht-modelliert 20001304/p24/abs5: Bescheid und Erfassung in der Datenbank; nur die Bescheid-Eingabe ist modelliert.

@nicht-modelliert 20001304/p24a: Inspektion von Klimaanlagen und ihre Ausnahme; nicht modelliert.

## Rechtsprechung

Abfrage „Steiermärkisches Heizungs- und Klimaanlagengesetz“ im RIS (Vwgh, Lvwg, Vfgh) am 30. Dezember 2026: kein Rechtssatz
zu diesem Gesetz gefunden. Abfrage nach Norm am 31. Dezember 2026 (Vwgh und Lvwg Steiermark): § 20 und § 23 ohne Treffer. Nicht
abgefragt sind § 1, § 21 und § 24 (offen). Kein Ergebnis dieses Moduls stützt sich auf eine Entscheidung.
-/

-- Modultabelle: §§ 20, 21, 23, 24 StHKanlG 2021 (Erst- und wiederkehrende Überprüfung, Kontrolle, Mängelfrist mit Verlängerung, Inspektion über 70 kW) | `kontrolle_schwelle`, `hkanl_verlaengerung_grenzen`

namespace AustrianLawLean.StmkHKanlG.Ueberpruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkHKanlG.Begriffe

/-- Geltungsbeginn der modellierten Fassung: 8. Oktober 2021 (LGBl. Nr. 92/2021, § 39a Abs 3). -/
def giltAb : Datum := ⟨2021, 10, 8⟩

/-- Art einer Überprüfung nach der Verordnung: einfach oder umfassend (§ 20 Abs 1 und § 21 Abs 1). -/
inductive Art where
  | einfach
  | umfassend
  deriving DecidableEq, Repr

/-- Ergebnis der Zuordnung zu einer Überprüfung. -/
inductive Pruefung where
  /-- Die Überprüfung gilt in der Art `a`. -/
  | art (a : Art)
  /-- § 1 Abs 2 und 3: keine Überprüfung nach diesem Gesetz (anderer Betriebszweck, oder Genehmigungspflicht nach gewerbe-, abfall-,
  elektrizitäts- oder kesselrechtlichen Vorschriften des Bundes). -/
  | nichtImAnwendungsbereich
  /-- § 19 Abs 1 StHKanlG: die Verordnung nimmt die Anlage aus der Überprüfung aus (§ 10 Abs 3 StHKanlVO 2021). -/
  | ausgenommenVO
  /-- § 21 Abs 1 Z 2 und die Verordnung sagen für diese Größe Verschiedenes (Lesart oben): offen, kein „nein“. -/
  | widerspruch
  /-- Vor dem 8. Oktober 2021: die Fassung ist nicht modelliert. -/
  | vorGeltungsbeginn
  deriving DecidableEq, Repr

/-- § 1 Abs 2 und 3: Anwendungsbereich der Überprüfung. Erfasst sind nur Anlagen, deren Betriebszweck die Beheizung, Kühlung,
oder Lüftung von Räumen oder die Warmwasserbereitung ist (Abs 2). Unterliegen sie einer Genehmigungspflicht nach gewerbe-,
abfall-, elektrizitäts- oder kesselrechtlichen Vorschriften des Bundes (`bundesGenehmigungspflichtig` meint nur diese), beschränkt
sich das Gesetz auf Inverkehrbringen und Inspektion (Abs 3). Beide Eingaben sind Tatsachen. -/
def imAnwendungsbereich (betriebszweckRaum bundesGenehmigungspflichtig : Bool) : Bool :=
  betriebszweckRaum && !bundesGenehmigungspflichtig

/-- **Satz (Anwendungsbereich):** Eine Genehmigungspflicht im Sinne des § 1 Abs 3 nimmt die Anlage aus der Überprüfung, auch wenn der
Betriebszweck Raumheizung ist. -/
theorem genehmigt_nicht_im_bereich (betrieb : Bool) : imAnwendungsbereich betrieb true = false := by
  cases betrieb <;> rfl

/-- § 10 Abs 3 StHKanlVO 2021 (vom Gesetz § 19 Abs 1 vorbehalten): ausgenommen sind Anlagen unter 1 MW Brennstoffwärme, die nur als
Ausfallreserve dienen oder nachweislich nicht mehr als 250 Stunden im Jahr laufen; Anlagen in isolierten Lagen; Raumheizgeräte;
bestehende Anlagen, bei denen eine Messöffnung nur mit unverhältnismäßig großem Aufwand eingebaut werden kann. Die
Voraussetzungen sind Tatsachen der Eingabe. Ausfallreserve und höchstens 250 Stunden (die Verordnung sagt „nicht mehr als“,
eingeschlossen) stehen in einer Eingabe; bei der Messöffnung meint die Eingabe eine bestehende Anlage mit diesem Aufwand. -/
def verordnungsAusnahme (bwlKW : Nat) (ausfallOder250h isoliert raumheizgeraet bestehendOhneZumutbareMessoeffnung : Bool) : Bool :=
  (decide (bwlKW < 1000) && ausfallOder250h) || isoliert || raumheizgeraet || bestehendOhneZumutbareMessoeffnung

/-- § 20 Abs 1 (Erstinbetriebnahme, Art): umfassend bei Blockheizkraftwerken und Gasturbinen (Z 1 lit c und d), bei
Feuerungsanlagen über 400 kW Nennwärmeleistung (Z 1 lit b) und bei Kleinfeuerungen mit nicht standardisierten biogenen
Brennstoffen (Z 1 lit a); einfach bei den übrigen Kleinfeuerungen (Z 2). Die Frist von vier Wochen ist nicht berechnet.
Die Kleinfeuerungsgrenze „bis zu einer Nennwärmeleistung von 400 kW“ ist eingeschlossen (§ 2 Z 22). Eingaben sind Tatsachen ohne Vorgabewert.
@key 20001304/p20/abs1 -/
def erstpruefung (tag : Datum) (betriebszweckRaum bundesGenehmigungspflichtig : Bool) (nennKW : Nat)
    (brennstoff : Brennstoff) (bhkwOderGasturbine verordnungAusnahme : Bool) : Pruefung :=
  if Datum.lt tag giltAb then .vorGeltungsbeginn
  else if !imAnwendungsbereich betriebszweckRaum bundesGenehmigungspflichtig then .nichtImAnwendungsbereich
  else if verordnungAusnahme then .ausgenommenVO
  else if bhkwOderGasturbine then .art .umfassend
  else if !istKleinfeuerung nennKW then .art .umfassend
  else if brennstoff = .nichtStandardisiertBiogen then .art .umfassend
  else .art .einfach

/-- § 21 Abs 1 (wiederkehrend, Art): umfassend bei mittelgroßen Feuerungsanlagen, Blockheizkraftwerken und Gasturbinen von
1 MW bis unter 50 MW Brennstoffwärmeleistung (Z 1); einfach bei den übrigen unter 1 MW (Z 2). Ab 50 MW ist es `widerspruch`
(siehe Kopf). Die Grenze 1 MW ist eingeschlossen, 50 MW nicht mehr.
@key 20001304/p21/abs1 -/
def wiederkehrend (tag : Datum) (betriebszweckRaum bundesGenehmigungspflichtig : Bool) (bwlKW : Nat)
    (verordnungAusnahme : Bool) : Pruefung :=
  if Datum.lt tag giltAb then .vorGeltungsbeginn
  else if !imAnwendungsbereich betriebszweckRaum bundesGenehmigungspflichtig then .nichtImAnwendungsbereich
  else if verordnungAusnahme then .ausgenommenVO
  else if bwlKW < 1000 then .art .einfach
  else if bwlKW < 50000 then .art .umfassend
  else .widerspruch

/-- § 21 Abs 3: Feuerungsanlagen, Blockheizkraftwerke oder Gasturbinen unter 1 MW Brennstoffwärmeleistung, die nachweislich
weniger als 250 Stunden im Jahr betrieben werden, sind alle zwei Jahre hinsichtlich Nutzung, Zustand und Änderung zu
kontrollieren. Die Stunden sind eine Tatsache: ohne Nachweis (`none`) steht sie offen. Ab 1 MW gilt Abs 3 nicht: `nein`.
Vor dem Geltungsbeginn `offen`.
@key 20001304/p21/abs3 -/
def zweijaehrigeKontrolle (tag : Datum) (betriebszweckRaum bundesGenehmigungspflichtig : Bool) (bwlKW : Nat)
    (betriebsstunden : Option Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt tag giltAb then .offen
  else if !imAnwendungsbereich betriebszweckRaum bundesGenehmigungspflichtig then .nein
  else if 1000 ≤ bwlKW then .nein
  else match betriebsstunden with
    | none => .offen
    | some h => if h < 250 then .ja else .nein

/-- § 23 Abs 1 und Satz 2: Die Frist zur Mängelbehebung, die der Prüfberechtigte im Prüfprotokoll setzt, beträgt höchstens acht
Wochen, außer bei Gefahr im Verzug. Bei einer mittelgroßen Anlage mit überschrittenen Emissionsgrenzwerten setzt die Frist so, dass
die Grenzwerte ohne vermeidbare Verzögerung wieder eingehalten werden: auch dort `none` (keine Zahl im Gesetz).
@key 20001304/p23/abs1 -/
def mangelfristHoechstWochen (gefahrImVerzug emissionsverstossMittelgross : Bool) : Option Nat :=
  if gefahrImVerzug || emissionsverstossMittelgross then none else some 8

/-- Verlängerung der Mängelfrist nach § 23 Abs 3 (Obergrenze, nicht die Frist selbst). -/
inductive Verlaengerung where
  /-- Keine Verlängerung nach Abs 3 (die Frist bleibt bei Abs 1). -/
  | keine
  /-- Höchstens zwei Jahre (Abs 3 Satz 1). -/
  | zweiJahre
  /-- Höchstens fünf Jahre (Abs 3 Satz 2). -/
  | fuenfJahre
  deriving DecidableEq, Repr

/-- § 23 Abs 3 (Obergrenze): Bei einer Anlage unter 1 MW Brennstoffwärmeleistung, die erneuert werden muss (Wartung oder
Reparatur genügt nicht; Ergebnis der neuerlichen Überprüfung nach Abs 2), höchstens zwei Jahre. Höchstens fünf Jahre, wenn die Emissionsgrenzwerte um nicht mehr als 100 %
und der Abgasverlust um nicht mehr als 20 % überschritten sind (beide Grenzen eingeschlossen). Lesart: Der Satz über fünf
Jahre setzt die Erneuerung voraus. Die Prozentwerte sind ganze Prozent.
@key 20001304/p23/abs3 -/
def verlaengerung (bwlKW : Nat) (erneuerungNoetig : Bool) (egUeberschreitung avUeberschreitung : Nat) : Verlaengerung :=
  if bwlKW < 1000 && erneuerungNoetig then
    if egUeberschreitung ≤ 100 && avUeberschreitung ≤ 20 then .fuenfJahre else .zweiJahre
  else .keine

/-- § 24 Abs 1 und 5: Eine Heizungsanlage (auch kombiniert mit Lüftung) zur Gebäudeheizung mit mehr als 70 kW
Nennwärmeleistung ist der regelmäßigen Inspektion zu unterziehen. Eine Ausnahme (Abs 3) gilt nur, wenn die Behörde sie
bescheidförmig festgestellt hat (`ausnahmeBescheid`). Die Grenze 70 kW ist nicht eingeschlossen. Vor dem Geltungsbeginn `offen`.
@key 20001304/p24/abs1 -/
def inspektionspflicht (tag : Datum) (zurGebaeudeheizung : Bool) (nennKW : Nat) (ausnahmeBescheid : Bool) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt tag giltAb then .offen
  else if zurGebaeudeheizung && 70 < nennKW && !ausnahmeBescheid then .ja
  else .nein

/-- **Satz (Erstüberprüfung, Art):** Eine Kleinfeuerung mit fossilen Brennstoffen und 300 kW braucht die einfache Überprüfung. -/
theorem klein_fossil_einfach :
    erstpruefung ⟨2026, 1, 1⟩ true false 300 .fossilOderStandardisiert false false = .art .einfach := by
  decide

/-- **Satz (Erstüberprüfung, Grenze):** 400 kW (eingeschlossen) bleibt einfach, 401 kW wird umfassend. -/
theorem grenze_400_erst :
    erstpruefung ⟨2026, 1, 1⟩ true false 400 .fossilOderStandardisiert false false = .art .einfach ∧
      erstpruefung ⟨2026, 1, 1⟩ true false 401 .fossilOderStandardisiert false false = .art .umfassend := by
  decide

/-- **Satz (Erstüberprüfung, biogene Kleinfeuerung):** Auch eine Kleinfeuerung mit nicht standardisierten biogenen Brennstoffen
(Stroh) ist umfassend zu prüfen (Z 1 lit a), ein Blockheizkraftwerk ebenso (Z 1 lit c). -/
theorem biogen_und_bhkw_umfassend :
    erstpruefung ⟨2026, 1, 1⟩ true false 300 .nichtStandardisiertBiogen false false = .art .umfassend ∧
      erstpruefung ⟨2026, 1, 1⟩ true false 30 .fossilOderStandardisiert true false = .art .umfassend := by
  decide

/-- **Satz (Geltungsbeginn):** An jedem Tag vor dem 8. Oktober 2021 gibt die Erstüberprüfung kein Ergebnis aus der modellierten
Fassung. -/
theorem vor_geltungsbeginn_erst (tag : Datum) (h : Datum.lt tag giltAb = true) (zweck genehmigt : Bool) (nennKW : Nat)
    (b : Brennstoff) (bhkw ausnahme : Bool) :
    erstpruefung tag zweck genehmigt nennKW b bhkw ausnahme = .vorGeltungsbeginn := by
  simp [erstpruefung, h]

example : Datum.lt ⟨2021, 10, 7⟩ giltAb = true := by decide

/-- **Satz (Anwendungsbereich):** Ab dem Geltungsbeginn hat eine nach § 1 Abs 3 genehmigungspflichtige Anlage keine
Erstüberprüfung nach diesem Gesetz. -/
theorem genehmigt_keine_erstpruefung (tag : Datum) (h : Datum.lt tag giltAb = false) (zweck : Bool) (nennKW : Nat)
    (b : Brennstoff) (bhkw ausnahme : Bool) :
    erstpruefung tag zweck true nennKW b bhkw ausnahme = .nichtImAnwendungsbereich := by
  simp [erstpruefung, h, imAnwendungsbereich]

example : Datum.lt ⟨2026, 1, 1⟩ giltAb = false := by decide

/-- **Satz (wiederkehrend, Grenzen):** 999 kW sind einfach, 1 000 kW (eingeschlossen) umfassend, 49 999 kW umfassend,
50 000 kW ist der Widerspruch zur Verordnung. -/
theorem wiederkehrend_grenzen :
    wiederkehrend ⟨2026, 1, 1⟩ true false 999 false = .art .einfach ∧
      wiederkehrend ⟨2026, 1, 1⟩ true false 1000 false = .art .umfassend ∧
      wiederkehrend ⟨2026, 1, 1⟩ true false 49999 false = .art .umfassend ∧
      wiederkehrend ⟨2026, 1, 1⟩ true false 50000 false = .widerspruch := by
  decide

/-- **Satz (Kontrolle, Schwelle):** Mit nachgewiesenen 249 Stunden ist die zweijährige Kontrolle Pflicht, mit 250 Stunden nach § 21 Abs 3
nicht (die Kontrolle der Ausnahme-Voraussetzung nach der Verordnung bleibt, siehe Kopf); ohne Nachweis bleibt die Tatfrage offen. (Nicht-Leerheit: alle drei Werte kommen vor.) -/
theorem kontrolle_schwelle :
    zweijaehrigeKontrolle ⟨2026, 1, 1⟩ true false 500 (some 249) = .ja ∧
      zweijaehrigeKontrolle ⟨2026, 1, 1⟩ true false 500 (some 250) = .nein ∧
      zweijaehrigeKontrolle ⟨2026, 1, 1⟩ true false 500 none = .offen := by
  decide

/-- **Satz (Kontrolle, ab 1 MW):** Ab dem Geltungsbeginn gibt § 21 Abs 3 ab 1 MW immer `nein`, egal wie viele Stunden die
Anlage läuft. -/
theorem kontrolle_ab_1mw (tag : Datum) (hg : Datum.lt tag giltAb = false) (zweck genehmigt : Bool) (h : Option Nat) (b : Nat)
    (hb : 1000 ≤ b) : zweijaehrigeKontrolle tag zweck genehmigt b h = .nein := by
  simp [zweijaehrigeKontrolle, hg, hb]

example : zweijaehrigeKontrolle ⟨2026, 1, 1⟩ true false 1000 (some 100) = .nein := by decide

/-- **Satz (Mängelfrist):** Acht Wochen gelten, außer bei Gefahr im Verzug und bei einer mittelgroßen Anlage mit verfehlten
Emissionsgrenzwerten; dort gibt das Modell keine Höchstfrist aus. -/
theorem mangel_frist :
    mangelfristHoechstWochen false false = some 8 ∧ mangelfristHoechstWochen true false = none ∧
      mangelfristHoechstWochen false true = none := by
  decide

/-- **Satz (Ausnahme der Verordnung):** Eine Ausfallreserve unter 1 MW ist ausgenommen; ab 1 MW hilft diese Ausnahme nicht. -/
theorem ausfall_nur_unter_1mw :
    verordnungsAusnahme 500 true false false false = true ∧
      verordnungsAusnahme 1000 true false false false = false := by
  decide

/-- **Satz (Ausnahme, Art):** Eine Anlage unter 1 MW, die nachweislich ausschließlich Ausfallreserve ist, wird nicht geprüft
(`ausgenommenVO`), auch wenn sie fossil ist und 300 kW hat. -/
theorem ausfall_ausgenommen :
    erstpruefung ⟨2026, 1, 1⟩ true false 300 .fossilOderStandardisiert false
      (verordnungsAusnahme 300 true false false false) = .ausgenommenVO := by
  decide

/-- **Satz (Verlängerung, Grenzen):** Bei Erneuerung unter 1 MW sind 100 % und 20 % (eingeschlossen) noch fünf Jahre; ein Prozent
mehr bei den Emissionen oder ein Prozent mehr beim Abgasverlust nimmt die Verlängerung auf zwei Jahre zurück. Ohne Erneuerung
und ab 1 MW gibt es keine Verlängerung. -/
theorem hkanl_verlaengerung_grenzen :
    verlaengerung 500 true 100 20 = .fuenfJahre ∧
      verlaengerung 500 true 101 20 = .zweiJahre ∧
      verlaengerung 500 true 100 21 = .zweiJahre ∧
      verlaengerung 500 false 0 0 = .keine ∧
      verlaengerung 1000 true 0 0 = .keine := by
  decide

/-- **Satz (Inspektion, Schwelle):** 70 kW sind nicht über 70 kW; 71 kW sind es. Ein Bescheid über eine Ausnahme hebt die Pflicht
auf. -/
theorem inspektion_schwelle :
    inspektionspflicht ⟨2026, 1, 1⟩ true 70 false = .nein ∧
      inspektionspflicht ⟨2026, 1, 1⟩ true 71 false = .ja ∧
      inspektionspflicht ⟨2026, 1, 1⟩ true 71 true = .nein := by
  decide

end AustrianLawLean.StmkHKanlG.Ueberpruefung
