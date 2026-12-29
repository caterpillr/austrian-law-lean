import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LandesabgabenStrafen.Rahmen

/-!
# Gemeindewasserleitungsverband der Triestingtal- und Südbahngemeinden: Stimmen, Beschluss, Gebühren (§§ 5, 21 bis 25, 27)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz Gemeindewasserleitungsverband der Triestingtal- und Südbahngemeinden (Gesetzesnummer 20000669),
Gesamtfassung abgerufen am 29. Dezember 2026; die Gesamtfassung gilt seit 30. Dezember 2025.

## Geltungsbeginn

Die Fassungsdaten: § 5 seit 25. Jänner 2022 (`LNO40060162`), § 21 seit 1. Oktober 2015 (`LNO40016096`), § 24 seit 1. Jänner 2016
(`LNO40016099`), § 25 seit 1. Jänner 2015 (`LNO40006254`). Nur der Tarif des § 21 hat einen Fassungswrapper
(`anschlussgebuehrFuer`); für §§ 5, 24 und 25 prüft niemand das Datum, der Leser muss die Fassung selbst prüfen. Frühere
Fassungen sind nicht gelesen. Die Wassergebührenordnung, die die Beträge festsetzt, ist nicht Teil
des Gesetzes; alle Geldbeträge der Ordnung sind Eingaben. Die Beträge in § 24 Abs 2 (1,80 Euro je m³/h) und in § 33 sind im Gesetz selbst.

## Wortlaut

**§ 5 Abs 2:** „Die Gemeinde mit dem geringsten Wasserverbrauch hat eine Stimme. … Bruchteile werden nicht berücksichtigt.“

**§ 5 Abs 1:** „… beschlußfähig, wenn wenigstens die Hälfte der Mitglieder anwesend ist und die anwesenden Mitglieder mehr als die Hälfte der Stimmen vertreten.“

**§ 5 Abs 3:** „… die absolute Mehrheit der von den anwesenden Mitgliedern vertretenen Stimmen erforderlich.“

**§ 21 Abs 3 (Schlussteil):** „Zu diesen Beträgen werden die Kosten der Herstellung der Anschlußleitung sowie der Lieferung und Installation des Wasserzählers hinzugerechnet.“

**§ 21 Abs 4:** „… durch die Zahl 41 dividiert und das Ergebnis mit dem beantragten Stundenbedarf (Abs. 2) vervielfacht wird.“

**§ 21 Abs 5:** „… für die erste Wohneinheit ein gleichhoher Betrag wie laut Wassergebührenordnung für den kleinsten Anschlußquerschnitt und für jede weitere Wohneinheit ein Drittel dieses Betrages berechnet wird.“

**§ 22:** die nach der Wassergebührenordnung sich ergebende Differenz als Ergänzungsgebühr (paraphrasiert, nicht wörtlich zitiert)

**§ 24 Abs 2:** „Die Bereitstellungsgebühr ist das Produkt der Verrechnungsgröße des Wasserzählers (in m 3 /h) multipliziert mit einem Bereitstellungsbetrag.“ „Er hat mindestens € 1,80 pro m 3 /h zu betragen und gilt einheitlich für alle Wasserzählergrößen.“

**§ 24 Abs 5:** „… Er darf jedoch höchstens das Fünffache des nach Abs. 2 Errechneten betragen.“

**§ 25 Abs 5:** „… kann in der Wassergebührenordnung für Unternehmungen und Betriebe mit größerem Wasserverbrauch um höchstens 30 % herabgesetzt werden …“

**§ 27:** fünf Prozent der in dieser Gemeinde abgenommenen Wassermenge werden unentgeltlich zur Verfügung gestellt (paraphrasiert).

Die Verrechnungsgrößen des § 24 Abs 3 (Klassen des maximal zulässigen Durchflusses, m³/h) stehen als Tabelle im Gesetz; die
Tabelle des § 21 Abs 3 (Faktoren je Innendurchmesser: 20 mm 0,9; 25 mm 1,8; 32 mm 3,4; 40 mm 6,7; 50 mm 12,0; 80 mm 43,1) ebenso.

## Lesarten

* Die Stimmen (§ 5 Abs 2) werden als ganzzahliger Quotient des Verbrauchs durch den Verbrauch der Gemeinde mit dem geringsten
  Verbrauch gerechnet („Bruchteile werden nicht berücksichtigt“ = abrunden). Die Zahl gilt drei Jahre; das Modell rechnet eine Zahl
  für einen Stichtag.
* Die Beschlussfähigkeit (§ 5 Abs 1) ist eine Tatsachenprüfung (Anwesende, Stimmen) und gilt für die Vollversammlung. Die
  „absolute Mehrheit“ (§ 5 Abs 3) ist die Mehrheit von mehr als der Hälfte der anwesenden Stimmen; wo das Gesetz eine andere
  Mehrheit bestimmt (etwa § 2 Abs 1: zwei Drittel; Eingabe `andereMehrheitBestimmt`), gibt das Modell kein Ergebnis.
* Die Verrechnungsgröße (§ 24 Abs 3) wird mit dem Durchfluss in Zehntel m³/h eingegeben, damit die Grenzen (5, 10, 15 … m³/h) ohne
  Bruch gelten. Die Klasse oberhalb 40 m³/h hat als Verrechnungsgröße den Mittelwert ihrer Grenzen (45, 55, …), nach dem Wortlaut
  „jeweiliger Mittelwert“.
* Rundung: Das Gesetz rundet die Tarifposten nicht vor; ist ein Betrag nicht ganz in Cent, gibt das Modell `none` aus.
* § 21 Abs 4 (beantragter Stundenbedarf) verlangt die Einheit des Stundenbedarfs; das Modell nimmt sie als Eingabe an.
* § 21 Abs 2 bemisst Anschlüsse ab 80 mm nach dem Stundenbedarf, Abs 3 führt 80 mm in der Faktortabelle und Abs 4 spricht von
  größeren Durchmessern. `tarifpost` rechnet die Tarifpost der Tabelle (für 80 mm die Rechengröße des Abs 4); ob ein Anschluss mit
  genau 80 mm die Tarifpost zahlt oder nach Abs 4 rechnet, entscheidet das Modell nicht.

## Rechtsprechung

Am 29. Dezember 2026 abgefragt: Wortsuche „Triestingtal“, 18 Treffer beim LVwG Niederösterreich, 25 beim VwGH; gelesen sind
LVwG NÖ AV-91/001-2024 (30. Jänner 2024, `LVWGT_NI_20240130_LVwG_AV_91_001_2024_00`) und VwGH Ra 2024/07/0065. Die erste
Entscheidung zitiert den Wortlaut des § 24 Abs 1 und 2 (Bereitstellungsgebühr, Mindestbetrag je m³/h) und eine
Wassergebührenordnung mit 18,00 Euro je m³/h; sie nennt das Gesetz nicht namentlich, die Zuordnung beruht auf dem Wortlaut.
Die zweite betrifft das NÖ Wasserleitungsanschlussgesetz. Die übrigen Treffer sind nicht gelesen.

## Befunde

* `verrechnungsgroesse`: Die Klasse 401 bis 500 Zehntel m³/h hat die Verrechnungsgröße 45 m³/h; die Klassen über 40 m³/h folgen
  in 10er-Schritten dem Mittelwert.
* `bereitstellungsgebuehr`: Die Gebühr ist die Verrechnungsgröße mal Betrag; der Mindestbetrag von 1,80 Euro je m³/h gilt nach dem
  Gesetzestext, ein darunter liegender Betrag ist `none`.
* `ergaenzungsgebuehr`: Eine Verringerung der Grundlage ist im Gesetz nicht geregelt, deshalb `none`; `wasserbezugsgebuehr` gibt
  bei einem gefallenen Zählerstand (ungültige Eingabe) `none`.
* `stimmen`: Die Gemeinde mit dem geringsten Verbrauch hat genau eine Stimme; die Stimmen wachsen mit dem Vielfachen des geringsten
  Verbrauchs, Bruchteile fallen weg.

## Nicht modelliert

* Die Wassergebührenordnung selbst (Beträge, Tarifposten, Ablesungszeiträume, Teilzahlungszeiträume nach § 26 Abs 2; Anlage 1 zu § 25
  Abs 4): nicht im Gesetz, daher Eingaben.
* § 24 Abs 2 zweiter Satz (Jahresertrag höchstens 25 % des Jahresaufwands) und § 25 Abs 4 (doppelter Jahresaufwand): Haushaltsrechnung,
  Eingaben; das Modell prüft die Grenze nicht.
* § 23 (Sonderanschlussgebühr): nur die Obergrenze (Bauaufwand) als Eingabe, nicht die Voraussetzung des Abs 1.
* § 26 Abs 3 (keine Ermäßigung bei Einschränkung nach dem Wasserleitungsanschlussgesetz, Druckabfall, Änderung der Beschaffenheit):
  nicht modelliert; das NÖ-Wasserleitungsanschlussgesetz ist im Modul `NOeWLAG` modelliert.
* § 5 Abs 5 und 6 (Umlaufweg mit einfacher Mehrheit): nicht modelliert.
* § 30 (Entstehen des Anspruchs und Gebührenschuldner): nicht modelliert.
* § 32 (Verfahren nach der BAO): nicht modelliert.
* § 35 (Übergangsbestimmungen: Wassergebührenordnung binnen eines Jahres anzupassen, Fassungen 2019 und 2020): nicht modelliert;
  für 2016 kann er eine ältere Regel bestimmen.
* Organisation: Aufnahme und Ausscheiden von Gemeinden mit Zweidrittelmehrheit (§ 2 Abs 1), Beschlussfähigkeit und Mehrheiten des
  Vorstands (§ 8 Abs 6, § 10), Haftung im Innenverhältnis nach Stimmen (§ 17), Organe und Protokolle (§§ 3, 4, 6 bis 9, 11 bis 16):
  nicht modelliert, sie ändern das Ergebnis einer Gebühr nicht.
* § 19 (Wasserzähler, Prüfung auf Kosten des Gebührenpflichtigen) und § 18 (freiwilliger Anschluss): nicht modelliert.
* Anlage 1 zu § 25 Abs 4 (Berechnung des Geldbetrags): nicht gelesen.
* Fassungen vor den genannten Daten: nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 21 bis 25, 27 Triestingtal-Verband | `stimmen_minimum`, `verrechnungsgroesse_monoton`

namespace AustrianLawLean.NOeWVTriesting.Gebuehren

open AustrianLawLean.Grundlagen (Datum)

/-- § 5 Abs 2: Stimmen einer Gemeinde nach dem Verbrauch, `minimum` ist der Verbrauch der Gemeinde mit dem geringsten Verbrauch.
    Die Gemeinde mit dem geringsten Verbrauch hat eine Stimme; die übrigen so viele, wie ihr Verbrauch Vielfache des Minimums
    ist; Bruchteile fallen weg. Ungültig (`none`): Minimum null oder ein Verbrauch unter dem Minimum. -/
def stimmen (minimum verbrauch : Nat) : Option Nat :=
  if minimum = 0 ∨ verbrauch < minimum then none else some (verbrauch / minimum)

/-- Die Gemeinde mit dem geringsten Verbrauch hat genau eine Stimme. -/
theorem stimmen_minimum (m : Nat) (h : 0 < m) : stimmen m m = some 1 := by
  unfold stimmen
  split
  · omega
  · simp [Nat.div_self h]

/-- Beispiel: 250 m³ gegen 100 m³: zwei Stimmen (das Vielfache 2,5 wird abgerundet). -/
example : stimmen 100 250 = some 2 := by decide

/-- Grenze: 299 m³ gegen 100 m³: auch zwei Stimmen; 300 m³: drei. -/
example : stimmen 100 299 = some 2 ∧ stimmen 100 300 = some 3 := by decide

/-- Ungültig: Minimum null. -/
example : stimmen 0 100 = none := by decide

/-- § 5 Abs 1: beschlussfähig, wenn wenigstens die Hälfte der Mitglieder anwesend ist und die anwesenden Mitglieder mehr als die
    Hälfte der Stimmen vertreten. Eingaben: Mitglieder, anwesende Mitglieder, Stimmen insgesamt und der Anwesenden. -/
def beschlussfaehig (mitglieder anwesend stimmenGesamt stimmenAnwesend : Nat) : Option Bool :=
  if mitglieder < anwesend ∨ stimmenGesamt < stimmenAnwesend then none
  else some (decide (mitglieder ≤ 2 * anwesend) && decide (stimmenGesamt < 2 * stimmenAnwesend))

/-- Beispiel: Drei von fünf Mitgliedern mit 60 von 100 Stimmen: beschlussfähig. -/
example : beschlussfaehig 5 3 100 60 = some true := by decide

/-- Grenze: Zwei von fünf Mitgliedern sind zu wenig, auch mit mehr als der Hälfte der Stimmen. -/
example : beschlussfaehig 5 2 100 60 = some false := by decide

/-- Grenze: Genau die Hälfte der Stimmen reicht nicht („mehr als die Hälfte“). -/
example : beschlussfaehig 4 2 100 50 = some false := by decide

/-- Unmöglich: mehr Anwesende als Mitglieder. -/
example : beschlussfaehig 4 5 100 60 = none := by decide

/-- § 5 Abs 3: absolute Mehrheit der von den anwesenden Mitgliedern vertretenen Stimmen (mehr als die Hälfte). `none`, wenn das
    Gesetz für den Gegenstand eine andere Mehrheit bestimmt oder die Eingaben unmöglich sind. -/
def absoluteMehrheit (andereMehrheitBestimmt : Bool) (ja anwesend : Nat) : Option Bool :=
  if andereMehrheitBestimmt || decide (anwesend < ja) then none else some (decide (anwesend < 2 * ja))

/-- Beispiel: 51 von 100 Stimmen: Mehrheit. -/
example : absoluteMehrheit false 51 100 = some true := by decide

/-- Grenze: 50 von 100 Stimmen: keine absolute Mehrheit. -/
example : absoluteMehrheit false 50 100 = some false ∧ absoluteMehrheit true 51 100 = none := by decide

/-- § 24 Abs 3: Verrechnungsgröße in m³/h je Klasse des maximal zulässigen Durchflusses. Die Eingabe ist der Durchfluss in
    Zehntel m³/h, damit die Grenzen 5, 10, 15 … m³/h ohne Bruch gelten. Oberhalb von 40 m³/h der Mittelwert der Klasse
    in 10er-Schritten („jeweiliger Mittelwert“). -/
def verrechnungsgroesse (durchflussZehntel : Nat) : Nat :=
  if durchflussZehntel ≤ 50 then 3
  else if durchflussZehntel ≤ 100 then 7
  else if durchflussZehntel ≤ 150 then 12
  else if durchflussZehntel ≤ 200 then 17
  else if durchflussZehntel ≤ 300 then 25
  else if durchflussZehntel ≤ 400 then 35
  else 45 + 10 * ((durchflussZehntel - 401) / 100)

/-- Grenzen der Tabelle: bis 5 m³/h 3, über 5 bis 10 m³/h 7. -/
example : verrechnungsgroesse 50 = 3 ∧ verrechnungsgroesse 51 = 7 ∧ verrechnungsgroesse 100 = 7 := by decide

/-- Grenzen der Tabelle: über 30 bis 40 m³/h 35, über 40 bis 50 m³/h 45, über 50 bis 60 m³/h 55. -/
example : verrechnungsgroesse 301 = 35 ∧ verrechnungsgroesse 400 = 35 ∧ verrechnungsgroesse 401 = 45 ∧
    verrechnungsgroesse 500 = 45 ∧ verrechnungsgroesse 501 = 55 := by decide

/-- Mit wachsendem Durchfluss sinkt die Verrechnungsgröße nie. -/
theorem verrechnungsgroesse_monoton (a b : Nat) (h : a ≤ b) : verrechnungsgroesse a ≤ verrechnungsgroesse b := by
  unfold verrechnungsgroesse
  repeat' split
  all_goals omega

/-- § 24 Abs 2: Der Bereitstellungsbetrag beträgt mindestens 1,80 Euro je m³/h (in Cent: 180). Geprüft ist nur der Mindestbetrag,
    nicht die Ertragsgrenze von 25 % des Jahresaufwands. -/
def mindestbetragEingehalten (betragCent : Nat) : Bool := decide (180 ≤ betragCent)

/-- § 24 Abs 2 und Abs 4: Bereitstellungsgebühr in Cent: Verrechnungsgröße mal Betrag; ohne Wasserzähler (`zaehler = false`)
    keine Gebühr (`0`); ein Betrag unter dem Mindestbetrag ist `none`. -/
def bereitstellungsgebuehr (zaehler : Bool) (durchflussZehntel betragCent : Nat) : Option Nat :=
  if !zaehler then some 0
  else if mindestbetragEingehalten betragCent then some (verrechnungsgroesse durchflussZehntel * betragCent)
  else none

/-- Beispiel: Durchfluss 25 m³/h (Eingabe 250 Zehntel), Betrag 1,80 Euro: 25 · 180 = 4.500 Cent. -/
example : bereitstellungsgebuehr true 250 180 = some 4500 := by decide

/-- Grenze: Ein Betrag von 1,79 Euro ist unzulässig. -/
example : bereitstellungsgebuehr true 250 179 = none := by decide

/-- § 24 Abs 5: Ein freiwilliger Anschluss darf den Betrag höchstens auf das Fünffache des errechneten Betrags setzen. -/
def freiwilligZulaessig (freiwilligCent errechnetCent : Nat) : Bool := decide (freiwilligCent ≤ 5 * errechnetCent)

/-- Grenze: Das Fünffache ist erlaubt, ein Cent darüber nicht. -/
example : freiwilligZulaessig 500 100 = true ∧ freiwilligZulaessig 501 100 = false := by decide

/-- § 25 Abs 2: Wasserbezugsgebühr: die Differenz zweier Ablesungen (m³) mal dem Geldbetrag je m³ (Cent). Eine spätere Ablesung
    darf nicht kleiner sein als die frühere; sonst `none`. -/
def wasserbezugsgebuehr (alt neu betragCent : Nat) : Option Nat :=
  if alt ≤ neu then some ((neu - alt) * betragCent) else none

/-- Beispiel: 120 m³ verbraucht, 1,50 Euro je m³: 180,00 Euro. -/
example : wasserbezugsgebuehr 1000 1120 150 = some 18000 := by decide

/-- Ungültig: Der Zählerstand ist gefallen. -/
example : wasserbezugsgebuehr 1120 1000 150 = none := by decide

/-- § 25 Abs 5: Herabsetzung um höchstens 30 %: der neue Betrag liegt zwischen 70 % und 100 % des normalen. Dass es sich um eine
    Unternehmung oder einen Betrieb mit größerem Wasserverbrauch handelt, ist vorausgesetzt. -/
def grossabnehmerZulaessig (normal reduziert : Nat) : Bool :=
  decide (reduziert ≤ normal) && decide (7 * normal ≤ 10 * reduziert)

/-- Grenze: 70 von 100 ist zulässig, 69 von 100 nicht. -/
example : grossabnehmerZulaessig 100 70 = true ∧ grossabnehmerZulaessig 100 69 = false := by decide

/-- § 27: fünf Prozent der abgenommenen Menge (m³) sind unentgeltlich; die Rechnung geht nur, wenn es glatt aufgeht, weil das Gesetz
    nicht rundet (sonst `none`). -/
def gratisMenge (abgenommen : Nat) : Option Nat :=
  if (5 * abgenommen) % 100 = 0 then some (5 * abgenommen / 100) else none

/-- Beispiel: 2.000 m³ ergeben 100 m³ unentgeltlich. -/
example : gratisMenge 2000 = some 100 := by decide

/-- Grenze: Bei einer Menge, die nicht glatt aufgeht, ist das Ergebnis offen (`none`). -/
example : gratisMenge 1 = none := by decide

/-- § 22: Ergänzungsgebühr ist die Differenz, wenn sich die Grundlage erhöht. Eine Verringerung ist nicht geregelt (`none`). -/
def ergaenzungsgebuehr (alt neu : Nat) : Option Nat :=
  if alt ≤ neu then some (neu - alt) else none

/-- Beispiel: Erhöhung von 300 auf 450 Euro (in Cent): Ergänzung 150 Euro. -/
example : ergaenzungsgebuehr 30000 45000 = some 15000 := by decide

/-- Grenze: Verringerung ist nicht geregelt. -/
example : ergaenzungsgebuehr 45000 30000 = none := by decide

/-- § 21 Abs 3: Faktor in Zehnteln je Innendurchmesser der Anschlussleitung (20 mm 0,9; 25 mm 1,8; 32 mm 3,4; 40 mm 6,7;
    50 mm 12,0; 80 mm 43,1). Andere Durchmesser sind nicht in der Tabelle (`none`). -/
def faktorZehntel : Nat → Option Nat
  | 20 => some 9
  | 25 => some 18
  | 32 => some 34
  | 40 => some 67
  | 50 => some 120
  | 80 => some 431
  | _ => none

/-- § 21 Abs 3: Tarifpost in Cent: der Grundbetrag mal dem Faktor des Durchmessers, dazu die Kosten der Anschlussleitung und des
    Wasserzählers. Ohne glatte Cent-Zahl: `none`. -/
def tarifpost (grundbetragCent durchmesserMm leitungUndZaehlerCent : Nat) : Option Nat :=
  match faktorZehntel durchmesserMm with
  | none => none
  | some f =>
    if (grundbetragCent * f) % 10 = 0 then some (grundbetragCent * f / 10 + leitungUndZaehlerCent) else none

/-- Beispiel: Grundbetrag 1.000 Euro, 20 mm, 500 Euro für Leitung und Zähler: 1.400 Euro. -/
example : tarifpost 100000 20 50000 = some 140000 := by decide

/-- Grenze: Ein Grundbetrag, der mit 0,9 keine glatte Cent-Zahl ergibt, ist `none`. -/
example : tarifpost 1001 20 0 = none := by decide

/-- § 21 Abs 4: Anschlüsse über 80 mm: Tarifpost 80 mm durch 41 mal Stundenbedarf (Einheit: Eingabe). -/
def grossAnschluss (tarif80Cent stundenbedarf : Nat) : Option Nat :=
  if (tarif80Cent * stundenbedarf) % 41 = 0 then some (tarif80Cent * stundenbedarf / 41) else none

/-- Beispiel: 80-mm-Tarifpost 4.100 Euro, Stundenbedarf 3: 300 Euro Anschlussgebühr. -/
example : grossAnschluss 410000 3 = some 30000 := by decide

/-- § 21 Abs 5: Wohnhausanlage: erste Wohneinheit so viel wie die 20-mm-Tarifpost, jede weitere ein Drittel davon.
    Braucht es Drittel (mehr als eine Wohnung) und geht die Teilung nicht auf, `none`; keine Wohnung `none`. -/
def wohnhausanlage (tarif20Cent wohnungen : Nat) : Option Nat :=
  if wohnungen = 0 ∨ (1 < wohnungen ∧ tarif20Cent % 3 ≠ 0) then none
  else some (tarif20Cent + (wohnungen - 1) * (tarif20Cent / 3))

/-- Beispiel: 3.000 Euro Tarifpost, vier Wohnungen: 3.000 + 3 · 1.000 = 6.000 Euro. -/
example : wohnhausanlage 300000 4 = some 600000 := by decide

/-- Grenze: Eine Wohnung zahlt genau die Tarifpost. -/
example : wohnhausanlage 300000 1 = some 300000 := by decide

/-- § 21 Abs 7: Betreuungseinrichtungen und Notstandsbauten zahlen keine Anschlussgebühr. -/
def anschlussgebuehrAusgenommen (betreuungOderNotstand : Bool) (gebuehr : Option Nat) : Option Nat :=
  if betreuungOderNotstand then some 0 else gebuehr

/-- § 23 Abs 3: Die Sonderanschlussgebühr darf den erhöhten Bauaufwand nicht übersteigen. -/
def sonderanschlussZulaessig (gebuehr mehraufwand : Nat) : Bool := decide (gebuehr ≤ mehraufwand)

/-- Grenze: gleich hoch ist zulässig, ein Cent mehr nicht. -/
example : sonderanschlussZulaessig 1000 1000 = true ∧ sonderanschlussZulaessig 1001 1000 = false := by decide

/-- Fassung: Der Tarif nach § 21 gilt für Anschlüsse ab dem 1. Oktober 2015; davor `none`. -/
def anschlussgebuehrFuer (stichtag : Datum) (tarif : Option Nat) : Option Nat :=
  if AustrianLawLean.LandesabgabenStrafen.inFassung (Datum.mk 2015 10 1) stichtag then tarif else none

end AustrianLawLean.NOeWVTriesting.Gebuehren
