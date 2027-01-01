import AustrianLawLean.VlbgPV.Gemeinsam

/-!
# Gemeinde-Personalvertretungsgesetz Vorarlberg: Wahlkörper, Zahl der zu wählenden Personalvertreter und Nachwahl

Das Modul rechnet die Stufen des § 22 Abs 2 und 3 GPVG (Gesetzesnummer 20000304) nach und die Nachwahl des § 37 Abs 1 für Gemeinden mit
mehreren Wahlkörpern. Mandate, Wahlvorschläge und Schulung stehen gleich im LPVG und sind in `VlbgPV.Gemeinsam` formalisiert.

Fassung: § 22 (`LVB40004161`, seit 31. März 1988, im Index ohne frühere Fassung), § 37 (`LVB40004172`, seit 31. März 1988), RIS, am
1. Jänner 2027.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 22 und § 37 stehen im Index seit dem 31. März 1988, ohne frühere Fassung; § 17 und § 33 ebenso. § 28 Abs 2 ist nicht geändert (Fassung
2022 nur Abs 4, § 47 Abs 2). § 44 Abs 1 (Einrichtung bis 1. Jänner 1980) ist erledigt. § 45 und § 47 betreffen die modellierten Absätze nicht.
Vor dem 31. März 1988 sagt dieses Modul nichts.

## Zitate

* **§ 22 Abs 3 lit a bis e:** „Wahlkörper mit 5 bis 10 Dienstnehmern einen Personalvertreter und ein Ersatzmitglied;“ „Wahlkörper mit 11 bis 20
  Dienstnehmern zwei Personalvertreter und zwei Ersatzmitglieder;“ „Wahlkörper mit 21 bis 50 Dienstnehmern drei Personalvertreter und drei
  Ersatzmitglieder;“ „Wahlkörper mit 51 bis 100 Dienstnehmern vier Personalvertreter und vier Ersatzmitglieder;“ „Wahlkörper mit 101 bis 200
  Dienstnehmern fünf Personalvertreter und fünf Ersatzmitglieder; für jedes weitere angefangene Hundert sind ein Personalvertreter und ein
  Ersatzmitglied mehr zu wählen.“
* **§ 22 Abs 2:** „Gemeindebedienstete, die einer Dienststelle mit weniger als fünf Dienstnehmern angehören, … sind durch Verordnung des
  Wahlvorstandes einer anderen Dienststelle … zuzuweisen.“
* **§ 37 Abs 1:** „Sinkt in Gemeinden mit mehreren Wahlkörpern (§ 22) die Zahl der von einem Wahlkörper gewählten Personalvertreter und
  Ersatzmitglieder zusammengenommen durch Erlöschen der Mitgliedschaft zur Personalvertretung unter die Hälfte, so ist in diesem Wahlkörper für
  den Rest der Funktionsdauer der Personalvertretung eine Nachwahl durchzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **„Für jedes weitere angefangene Hundert“ (§ 22 Abs 3 lit e):** Ab 201 Dienstnehmern kommt je begonnene Hundert über 200 ein Paar dazu
  (201 bis 300: sechs, 301 bis 400: sieben Paare mit lit e). Die Gegenlesart (erst ab 300) widerspräche dem Wort „angefangen“.
* **§ 37 Abs 1 in einer Gemeinde mit einem einzigen Wahlkörper:** Der Text erfasst nur Gemeinden mit mehreren Wahlkörpern. Für die
  andere Gemeinde sagt § 37 nichts, also gibt das Modul `none` (kein „nein“). Damit ist nicht gesagt, dass es keine Nachwahl gibt: Sinkt dort
  die Zahl unter die Hälfte, endet nach § 4 Abs 2 lit c die Tätigkeit der Personalvertretung (nicht modelliert).

## Rechtsprechung

Im RIS abgefragt (31. Dezember 2026 und 1. Jänner 2027): bei Lvwg, Vfgh und Vwgh nach ‚Personalvertretung‘, kein Treffer für das Vorarlberger
Gesetz. Das Modul stützt sich nur auf den Wortlaut.

## Befunde

* Wie im LPVG: Jeder Wahlkörper ab fünf Dienstnehmern wählt ebenso viele Ersatzmitglieder wie Personalvertreter. Die Stufen sind an den Grenzen
  5, 10, 11, 20, 21, 50, 51, 100, 101, 200, 201 und 301 geprüft. Der Unterschied zum LPVG liegt in den Stufen (LPVG: 31 Bedienstete ergeben
  zwei Personalvertreter; GPVG: schon 21 ergeben drei).
* Eine Gemeinde mit einem einzigen Wahlkörper ist in § 37 nicht geregelt: `nachwahlGemeinde` gibt dort `none`. § 4 Abs 2 lit c GPVG
  (Ende der Funktionsdauer) gilt dort und ist nicht modelliert.

## Nicht modelliert

* § 1 Abs 1 (Personalvertretung nur bei dauernd mindestens fünf Dienstnehmern der Gemeinde): Voraussetzung, die das Modell nicht prüft.
* § 43 (sinngemäße Anwendung auf Gemeindeverbände): nicht modelliert.
* § 22 Abs 2 (Zuweisung durch Verordnung): nicht gerechnet.
* § 21, § 23 bis § 28, § 34, § 34a, § 35, § 36 (Ruhen, Erlöschen, Ersatzmitglieder, Wählerliste, Ausschreibung): nicht modelliert.
  § 36 Abs 1 verweist auf § 33 Abs 4 GPVG, nicht § 33 Abs 5 wie im LPVG.
* § 4 (Funktionsdauer): nicht modelliert.
* § 41 (Sonderbestimmungen für kleine Personalvertretungen): nicht modelliert; die Zahlen der Stufen gelten nach § 22 Abs 3 unverändert.

@nicht-modelliert 20000304/p22@LVB40004161/abs1: Bildung der Wahlkörper; die Zahl der Dienstnehmer ist die Eingabe
@nicht-modelliert 20000304/p22@LVB40004161/abs2/satz2: Auswahl der Dienststelle für die Zuweisung durch Verordnung
@nicht-modelliert 20000304/p22@LVB40004161/abs4: Begriff der Dienststelle
-/

-- Modultabelle: § 22 Abs 2 und 3 sowie § 37 Abs 1 Gemeinde-Personalvertretungsgesetz Vorarlberg (Wahlkörper, Zahl der Personalvertreter, Nachwahl) | `zuWaehlen`, `gpvg_stufen`, `nachwahlGemeinde`

namespace AustrianLawLean.VlbgGPVG.Wahl

/-- Das Ergebnis von § 22 für einen Wahlkörper mit `n` Dienstnehmern. -/
inductive Wahlkoerper where
  /-- Weniger als fünf Dienstnehmer: kein eigener Wahlkörper (§ 22 Abs 2). -/
  | zuweisung
  /-- Ein eigener Wahlkörper; `zuWaehlen` Personalvertreter und ebenso viele Ersatzmitglieder (§ 22 Abs 3). -/
  | eigener (zuWaehlen : Nat)
  deriving DecidableEq, Repr

/-- § 22 Abs 2 und 3 GPVG: die Stufen je Wahlkörper. Vorausgesetzt ist, dass die Gemeinde dauernd mindestens fünf Dienstnehmer beschäftigt (§ 1 Abs 1);
    sonst gibt es keine Personalvertretung und auch keine Zuweisung.
    @key 20000304/p22@LVB40004161/abs2/satz1 @key 20000304/p22@LVB40004161/abs3 -/
def zuWaehlen (n : Nat) : Wahlkoerper :=
  if n < 5 then .zuweisung
  else if n ≤ 10 then .eigener 1
  else if n ≤ 20 then .eigener 2
  else if n ≤ 50 then .eigener 3
  else if n ≤ 100 then .eigener 4
  else if n ≤ 200 then .eigener 5
  else .eigener (5 + (n - 200 + 99) / 100)

/-- Die Stufen an den Grenzen, beidseitig. -/
theorem gpvg_stufen :
    zuWaehlen 4 = .zuweisung ∧ zuWaehlen 5 = .eigener 1 ∧ zuWaehlen 10 = .eigener 1 ∧ zuWaehlen 11 = .eigener 2 ∧
    zuWaehlen 20 = .eigener 2 ∧ zuWaehlen 21 = .eigener 3 ∧ zuWaehlen 50 = .eigener 3 ∧ zuWaehlen 51 = .eigener 4 ∧
    zuWaehlen 100 = .eigener 4 ∧ zuWaehlen 101 = .eigener 5 ∧ zuWaehlen 200 = .eigener 5 ∧ zuWaehlen 201 = .eigener 6 ∧
    zuWaehlen 300 = .eigener 6 ∧ zuWaehlen 301 = .eigener 7 := by
  decide

/-- § 37 Abs 1 GPVG: die Nachwahl in einer Gemeinde mit mehreren Wahlkörpern, sonst `none` (der Text schweigt). `gewaehlt` ist die Zahl
    der Gewählten bei der Wahl (Personalvertreter und Ersatzmitglieder zusammen), `verbleibend` die Zahl danach.
    @key 20000304/p37@LVB40004172/abs1 -/
def nachwahlGemeinde (mehrereWahlkoerper : Bool) (gewaehlt verbleibend : Nat) : Option Bool :=
  if mehrereWahlkoerper then some (AustrianLawLean.VlbgPV.Gemeinsam.nachwahlNoetig gewaehlt verbleibend) else none

/-- Beispiel: Vier Gewählte (zwei Personalvertreter und zwei Ersatzmitglieder). Bleibt einer, liegt die Zahl unter der Hälfte: Nachwahl.
    Bleiben zwei, nicht. Ohne mehrere Wahlkörper sagt der Text nichts (`none`). -/
theorem gpvg_beispiel_nachwahl :
    nachwahlGemeinde true 4 1 = some true ∧ nachwahlGemeinde true 4 2 = some false ∧ nachwahlGemeinde false 4 1 = none := by
  decide

end AustrianLawLean.VlbgGPVG.Wahl
