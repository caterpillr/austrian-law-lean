import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberg: Mandate, Wahlvorschläge, Nachwahl und Schulung (Landes- und Gemeinde-Personalvertretung)

Die vier Bestimmungen stehen in beiden Gesetzen mit demselben Wortlaut (bis auf die Verweise auf Absätze):
das Höchstzahlverfahren (§ 33 Abs 3 LPVG, § 33 Abs 2 GPVG), die Zahl der Unterstützer und Wahlwerber (§ 28 Abs 2 beider Gesetze),
die Nachwahl bei Hälfte (§ 37 Abs 1 LPVG, § 37 Abs 1 GPVG) und die Schulungszeit (§ 17 Abs 1 beider Gesetze). Sie stehen deshalb
hier, einmal; die Wahlkörper-Stufen der beiden Gesetze sind verschieden und stehen in `VlbgLPVG.Wahl` und `VlbgGPVG.Wahl`.
Die Stellen haben nicht ganz denselben Wortlaut: § 37 Abs 1 GPVG nennt zusätzlich „in Gemeinden mit mehreren Wahlkörpern (§ 22)“;
das Modul rechnet die Schwelle, die Anwendung auf die Gemeinde steht in `VlbgGPVG.Wahl`.

Fassung: LPVG Vorarlberg, Gesetzesnummer 20000107, und GPVG Vorarlberg, Gesetzesnummer 20000304, RIS, Fassung am 1. Jänner 2027.
§ 28 in der Fassung LGBl. Nr. 4/2022 (seit 1. Juli 2022); Abs 2 ist nach dem Index seit 31. März 1988 inhaltlich gleich (nur Abs 4 wurde
von „anzuschlagen“ auf „zu veröffentlichen“ umformuliert). Die übrigen Paragraphen haben im Index keine frühere Fassung, die die
hier modellierten Absätze betrifft.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Die modellierten Absätze stehen im Index seit dem 31. März 1988 (LPVG § 17, § 22, § 33, § 37; GPVG entsprechend). § 28 Abs 2 ist durch
die Novelle LGBl. Nr. 4/2022 nicht geändert (dort nur Abs 4, in Kraft 1. Juli 2022; § 42 Abs 2 LPVG, § 47 Abs 2 GPVG). Die Übergangs-
und Inkrafttretensbestimmungen (LPVG § 41 und § 42, GPVG § 44 und § 47) betreffen die modellierten Absätze nicht; GPVG § 44 Abs 1 (Einrichtung
der Personalvertretungen bis 1. Jänner 1980) ist erledigt und nicht gerechnet. Vor dem 31. März 1988 sagt dieses Modul nichts.

## Zitate

* **§ 33 Abs 3 LPVG (Z 20000107):** „Die Zahlen der für die einzelnen Wählergruppen abgegebenen gültigen Stimmen und die Zahlen der Nennungen
  der einzelnen freien Wahlwerber werden, nach ihrer Größe geordnet, nebeneinander geschrieben. Nach Bedarf wird unter jede Zahl …
  die Hälfte geschrieben, darunter das Drittel, das Viertel usw.“ „Wenn nach dieser Berechnung mehrere Wählergruppen oder freie Wahlwerber
  auf das letzte Mandat denselben Anspruch haben, entscheidet zwischen ihnen das Los.“
* **§ 33 Abs 2 GPVG (Z 20000304):** wortgleich.
* **§ 28 Abs 2 (beide):** „Die Wahlvorschläge müssen von mindestens doppelt so vielen Wahlberechtigten des betreffenden Wahlkörpers unterstützt
  sein, als im Wahlkörper Personalvertreter zu wählen sind. Die Wahlvorschläge müssen überdies die Zustimmungserklärung der Wahlwerber zur
  Aufnahme in den Wahlvorschlag enthalten. In die Wahlvorschläge dürfen nicht mehr Wahlwerber aufgenommen werden als die dreifache Anzahl der vom
  Wahlkörper zu wählenden Personalvertreter.“
* **§ 37 Abs 1 LPVG (Z 20000107):** „Sinkt die Zahl der von einem Wahlkörper gewählten Personalvertreter und Ersatzmitglieder zusammengenommen durch
  Erlöschen der Mitgliedschaft zur Personalvertretung unter die Hälfte, so ist in diesem Wahlkörper für den Rest der Funktionsdauer der
  Personalvertretung eine Nachwahl durchzuführen.“ GPVG (Z 20000304): wortgleich, mit dem Zusatz „in Gemeinden mit mehreren Wahlkörpern (§ 22)“.
* **§ 17 Abs 1 (beide):** „… die zur Teilnahme an Schulungen erforderliche freie Zeit bis zum Höchstausmaß von sieben Tagen innerhalb einer
  Funktionsdauer zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Brüche statt Rundung (§ 33 Abs 3 LPVG):** Die Zahlenreihe ist `Stimmen / 1`, `Stimmen / 2`, `Stimmen / 3` usw. Das Gesetz rundet nicht;
  der Vergleich erfolgt über Brüche (Kreuzmultiplikation). Lesart, weil der Text keine Rundung nennt.
* **Ein Gleichstand vor dem letzten Mandat** ist für das Ergebnis je Gruppe gleichgültig (die Reihenfolge der Zuteilung ändert die Zahl der
  Mandate nicht); nur der Gleichstand am letzten Mandat verlangt das Los (`none`).
* **Gruppen ohne Stimmen** bekommen kein Mandat; stehen nur solche da, gibt es `none`.
* **„Tage“ in § 17 Abs 1:** Das Modul zählt Tage in der Einheit, in der die Eingabe sie nennt. Welche Tage das Gesetz meint (Kalender- oder
  Diensttage), sagt der Text nicht: Lesart, offen gelassen.

## Rechtsprechung

Im RIS (31. Dezember 2026 und 1. Jänner 2027) nach ‚Personalvertretung‘ bei Lvwg, Vfgh und Vwgh abgefragt: kein Rechtssatz zum
Landes- oder Gemeinde-Personalvertretungsgesetz Vorarlberg. Die Vwgh-Treffer betreffen Wiener und andere Gesetze. Das Modul stützt sich nur auf den Wortlaut.

## Befunde

* Der Gleichstand am letzten Mandat wird nie zugunsten einer Gruppe entschieden: `mandate 1 [6, 6] = none`. Vor dem letzten Mandat
  gibt es kein Los: `mandate 2 [6, 6] = some [1, 1]`.
* Der Zahlenteil des Wahlvorschlags (§ 28 Abs 2) gibt `.nein`, sobald er nicht stimmt, auch wenn Zustimmung und Wählerliste offen sind
  (feststehend schlägt offen).

## Nicht modelliert

* **Freie Wahlwerber** (§ 33 Abs 3 LPVG, § 33 Abs 2 GPVG, Satz „Ein freier Wahlwerber erhält ein Mandat …“ und Abs 5 bzw. Abs 4): nicht modelliert.
  `mandate` rechnet nur die Wählergruppen; die Nennungen freier Wahlwerber fehlen in der Eingabe. Ein Wahlkörper mit freien Wahlwerbern ist
  damit nicht vollständig berechnet.
* § 33 Abs 4 LPVG (Abs 3 GPVG: Zuteilung an die Wahlwerber nach Wahlpunkten, Vorzugsstimmen): nicht modelliert; hier nur die Mandate je Gruppe.
* § 28 Abs 1, 3 und 4 (Einbringung, Mängelbehebung, Veröffentlichung): die Fristen hängen am Wahltag und werden hier nicht gerechnet.
  Ein Mangel nach § 28 Abs 3 lässt einen Vorschlag zunächst zurück, nicht endgültig unwirksam; `.nein` heißt nur „erfüllt Abs 2 jetzt nicht“.
* § 35 (Ruhen der Mitgliedschaft) und § 4 Abs 2 lit c (Ende der Funktionsdauer bei Unterschreitung der Hälfte): nicht modelliert; die
  Nachwahl unten gilt nur für das Erlöschen, wie § 37 Abs 1 es nennt.
* § 17 Abs 2 (die Schulung muss Kenntnisse vermitteln, die der Funktion dienen) und Abs 3 (Mitteilung, Rücksicht auf den Dienstbetrieb):
  `schulungAnspruch` zählt die Tage für jede Schulung, die die Eingabe nennt. Dass die Schulung fachlich passt, ist nicht geprüft und muss
  vorab feststehen.
* § 37 Abs 2 (Nachwahl nach §§ 21 bis 34 sinngemäß): nur die Schwelle der Nachwahl wird hier berechnet.
-/

-- Modultabelle: §§ 17 Abs 1, 28 Abs 2, 33 Abs 3, 37 Abs 1 Landes- und Gemeinde-Personalvertretungsgesetz Vorarlberg (Mandate, Wahlvorschlag, Nachwahl, Schulung) | `mandate`, `wahlvorschlagWirksam`, `nachwahlNoetig`, `schulungAnspruch`

namespace AustrianLawLean.VlbgPV.Gemeinsam

open AustrianLawLean.Grundlagen.Wertung

/-- Ein Bruch `a.1 / a.2` (Nenner positiv) ist höchstens so groß wie `b.1 / b.2`, als Kreuzmultiplikation. -/
def bruchLe (a b : Nat × Nat) : Bool := a.1 * b.2 ≤ b.1 * a.2

/-- Der größte Bruch der Liste, `(0, 1)` bei leerer Liste. -/
def groesster (qs : List (Nat × Nat)) : Nat × Nat :=
  qs.foldl (fun m q => if bruchLe m q then q else m) (0, 1)

/-- Die Indizes der Gruppen, deren nächster Bruch `v / (k + 1)` der größte ist (§ 33 Abs 3 LPVG, Abs 2 GPVG). -/
def gewinner (stimmen k : List Nat) : List Nat :=
  let qs := (stimmen.zip k).map fun p => (p.1, p.2 + 1)
  let g := groesster qs
  (List.range qs.length).filter fun i => bruchLe (qs.getD i (0, 1)) g && bruchLe g (qs.getD i (0, 1))

/-- Vergibt `s` Mandate nacheinander; jedes geht an die Gruppe mit dem größten nächsten Bruch `v / (k + 1)`. Am letzten Mandat
    entscheidet bei Gleichstand das Los: `none`. Davor wird die erste Gruppe genommen; das Ergebnis je Gruppe ist dasselbe.
    Ist der größte Bruch null, gibt es `none`. `k` sind die Mandate, die schon vergeben sind. -/
def zuteilen : Nat → List Nat → List Nat → Option (List Nat)
  | 0, _, k => some k
  | s + 1, stimmen, k =>
    let qs := (stimmen.zip k).map fun p => (p.1, p.2 + 1)
    if (groesster qs).1 = 0 then none
    else match gewinner stimmen k with
      | [i] => zuteilen s stimmen (k.set i (k.getD i 0 + 1))
      | i :: _ :: _ => if s = 0 then none else zuteilen s stimmen (k.set i (k.getD i 0 + 1))
      | [] => none

/-- § 33 Abs 3 LPVG und Abs 2 GPVG: die Zahl der Mandate je Wählergruppe (Liste in der Reihenfolge von `stimmen`), wenn `s` Personalvertreter
    zu wählen sind. Die Stimmen sind die gültigen Stimmen je Wählergruppe (§ 33 Abs 1 lit c). Die Nennungen freier Wahlwerber fehlen: die
    Rechnung gilt nur, wenn es keine gibt. `none` bei Gleichstand am letzten Mandat (Los) und wenn keine Gruppe Stimmen hat. -/
def mandate (s : Nat) (stimmen : List Nat) : Option (List Nat) :=
  zuteilen s stimmen (stimmen.map fun _ => 0)

/-- § 28 Abs 2 (beide Gesetze): mindestens doppelt so viele Unterstützer wie zu wählende Personalvertreter (`k`), höchstens das Dreifache
    an Wahlwerbern. Nur die Zahlen. -/
def zahlenGenuegen (k unterstuetzer kandidaten : Nat) : Bool :=
  2 * k ≤ unterstuetzer && kandidaten ≤ 3 * k

/-- § 28 Abs 2 insgesamt. Die Zahlen genügen nicht: `.nein`, auch wenn Zustimmung und Wählerliste offen sind. Sonst gilt `und` aus
    der Zustimmungserklärung (Abs 2 zweiter Satz) und der Eintragung in die Wählerliste (Abs 2 erster Satz). Die beiden letzten sind
    Eingaben. `.ja` heißt nur: Abs 2 ist erfüllt, nicht, dass der Vorschlag wirksam ist (die Einbringungsfrist
    nach Abs 1 wird nicht geprüft). Ein `.nein` heißt: erfüllt Abs 2 jetzt nicht; ein Mangel nach Abs 3 kann noch behoben werden. -/
def wahlvorschlagWirksam (k unterstuetzer kandidaten : Nat) (zustimmung waehlerliste : Wertung) : Wertung :=
  if zahlenGenuegen k unterstuetzer kandidaten then Wertung.und zustimmung waehlerliste else .nein

/-- § 37 Abs 1 LPVG und GPVG: eine Nachwahl ist in dem Wahlkörper durchzuführen, wenn die Zahl der gewählten Personalvertreter und
    Ersatzmitglieder zusammen durch Erlöschen der Mitgliedschaft unter die Hälfte sinkt. Die Ursache (Erlöschen, nicht Ruhen) ist Sache der
    Eingabe: das Modul prüft sie nicht. `gewaehlt` ist die Zahl der tatsächlich vom Wahlkörper Gewählten
    (Personalvertreter und Ersatzmitglieder zusammen), `verbleibend` die Zahl danach. Kein Verhältniswert, sondern `2 · verbleibend < gewaehlt`. -/
def nachwahlNoetig (gewaehlt verbleibend : Nat) : Bool := 2 * verbleibend < gewaehlt

/-- § 17 Abs 1 (beide Gesetze): Schulungszeit ohne Kürzung der Bezüge bis zu sieben Tagen je Funktionsdauer. Die fachliche Eignung
    der Schulung (Abs 2) wird nicht geprüft. `genommen` sind die schon
    genommenen Tage dieser Funktionsdauer, `beantragt` die neuen. Ergebnis: die Tage, die noch zustehen und genommen werden können
    (Einheit wie in der Eingabe, siehe Lesarten). -/
def schulungAnspruch (genommen beantragt : Nat) : Nat := min beantragt (7 - genommen)

/-- Beispiel: Mandate bei 40 Bediensteten nach dem LPVG (zwei zu wählende, Gruppen mit 30 und 10 Stimmen): die erste Gruppe bekommt beide. -/
theorem beispiel_mandate_zwei : mandate 2 [30, 10] = some [2, 0] := by decide

/-- Beispiel: drei Mandate bei den Stimmen 10, 6 und 2 (zusammen drei Sitze). -/
theorem beispiel_mandate_drei : mandate 3 [10, 6, 2] = some [2, 1, 0] := by decide

/-- Beispiel zum Gleichstand: am letzten Mandat entscheidet das Los (`none`); davor nicht (`[1, 1]`). -/
theorem beispiel_mandate_gleichstand :
    mandate 1 [6, 6] = none ∧ mandate 2 [6, 6] = some [1, 1] := by decide

/-- Beispiel: Eine Gruppe ohne Stimmen bekommt nichts; nur Nullen geben `none`. -/
theorem beispiel_mandate_null : mandate 3 [4, 2, 0] = some [2, 1, 0] ∧ mandate 1 [0, 0] = none := by decide

/-- Beispiel zu § 28 Abs 2: zwei zu wählende, vier Unterstützer und sechs Wahlwerber sind genau die Grenze. Sieben Wahlwerber fallen heraus,
    auch wenn Zustimmung und Wählerliste fehlen (`.nein`). Drei Unterstützer reichen nicht. -/
theorem beispiel_wahlvorschlag_grenzen :
    wahlvorschlagWirksam 2 4 6 .ja .ja = .ja ∧ wahlvorschlagWirksam 2 4 7 .offen .offen = .nein ∧
    wahlvorschlagWirksam 2 3 6 .ja .ja = .nein ∧ wahlvorschlagWirksam 2 4 6 .offen .ja = .offen := by
  decide

/-- Beispiel zur Nachwahl: bei vier gewählten (zwei Personalvertreter und zwei Ersatzmitglieder) ist die Hälfte zwei. Ein Verlust auf eins
    unter der Hälfte löst die Nachwahl aus, zwei verbleibende nicht. -/
theorem beispiel_nachwahl : nachwahlNoetig 4 1 = true ∧ nachwahlNoetig 4 2 = false := by decide

/-- Die Schulungszeit: 3 Tage genommen, 6 beantragt, bekommt 4. Ist die Grenze von sieben erreicht, gibt es nichts mehr. -/
theorem beispiel_schulung : schulungAnspruch 3 6 = 4 ∧ schulungAnspruch 7 2 = 0 := by decide

/-- Die Schulungszeit bleibt je Funktionsdauer bei sieben Tagen: verbrauchte und neue Tage zusammen sind höchstens sieben. -/
theorem schulung_hoechstens_sieben (genommen beantragt : Nat) (h : genommen ≤ 7) :
    genommen + schulungAnspruch genommen beantragt ≤ 7 := by
  unfold schulungAnspruch
  omega

end AustrianLawLean.VlbgPV.Gemeinsam
