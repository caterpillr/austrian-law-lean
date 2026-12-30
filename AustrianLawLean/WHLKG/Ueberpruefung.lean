import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Wiederkehrende Überprüfung von Klimaanlagen

Fassung: RIS, Gesamtfassung am 28. Dezember 2026 (Gesetzesnummer 20000505). Dokumentnummer des Paragraphen: `LWI40018235` (Fassung vom 28. Dezember 2026 laut RIS-Abruf). Die Vorgängerfassung `LWI40014760` (Fassung vom 1. Juni 2025) hat für § 30 Abs 1 und Abs 3 denselben Wortlaut.

Zitate (wörtlich, gekürzt mit […]):
* **§ 30 Abs 1** (`LWI40018235`): „Zugängliche Teile von Klimaanlagen oder kombinierte Klima- und Lüftungsanlagen mit einer Nennleistung von mehr als 12 kW sind von der Betreiberin bzw. vom Betreiber durch eine fachkundige Person (§ 31) ab der erstmaligen Verwendung alle drei Jahre gemäß Abs. 2 und alle zwölf Jahre gemäß Abs. 3 überprüfen zu lassen.“
* **§ 30 Abs 3** (`LWI40018235`, gekürzt): „Die alle zwölf Jahre durchzuführende Überprüfung hat zusätzlich zur Überprüfung nach Abs. 2 folgende Leistungen zu umfassen: 1. Messung der Stromaufnahme; […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist § 30 in der Fassung `LWI40018235` (Abruf vom 28. Dezember 2026); Abs 1 und 3 sind gegen die Fassung vom 1. Juni 2025 (`LWI40014760`) abgeglichen und stimmen überein. § 30 Abs 7 verwies in der Vorgängerfassung auf die Kriterien des § 31a, seit dem 15. Juli 2026 auf § 23a. `klimaDreiJahreFassung` liefert deshalb mit
`vorStichtag = true` (Sachverhalt vor dem 15. Juli 2026) `offen`.

## Rechtsprechung

Am 28. Dezember 2026 abgefragt: `ris.py judikatur --suchworte "Heizungs- Lüftungs- Klimaanlagen Wien Überprüfung Klimaanlage" --gericht Lvwg --entscheidungstexte --text` (zwei Treffer zur Bauordnung, Vorarlberg und Wien, nicht zu § 30). Zu § 30 Abs 1 und Abs 3 ist keine Entscheidung verzeichnet. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Anders als Burgenland: „mehr als 12 kW“.** Die Pflicht nach § 30 Abs 1 beginnt bei mehr als 12 000 W; eine Anlage mit genau 12 000 W ist nicht erfasst (`grenze_12kw`). Burgenland erfasst dieselbe Leistung „ab 12 kW“ (`BgldHKV.Ueberpruefung`, Satz `zwoelf_kw_grenze`); der Vergleich steht in den Fragen zu diesem Paket.
* **Abs 7 nimmt Anlagen aus, bei denen die Kriterien des § 23a eingehalten werden.** Ob das so ist, ist die Eingabe `kriterien23a`; bei `offen` ist das Ergebnis offen (`abs7_entfaellt`).
* **Bei genau 12 000 W folgt aus § 30 keine Pflicht.** Das Modell gibt `nichtGeregelt` aus; über Pflichten aus anderen Bestimmungen sagt das nichts.
* **Zwölfjährige Prüfung über dreijährige hinaus.** Für dieselbe Anlage gelten die dreijährige Überprüfung nach Abs 2 und die zwölfjährige nach Abs 3 zugleich (`zwoelf_ueber_drei`).

## Nicht modelliert

* § 30 Abs 2 (Leistungen der dreijährigen Überprüfung: Sichtprüfung, Funktionsprüfung, Reinigung, Anlagedaten, Kälteverdichter), Abs 3 Leistungen im Einzelnen, Anlagenprotokoll nach Abs 1 Satz 2 und der Nachweis über die Vorlage an die Behörde.
* Das Wort „zugänglich“ (nicht zugängliche Teile sind nicht Gegenstand der Pflicht), „fachkundige Person“ (§ 31) und die Nennleistung bei kombinierten Klima- und Lüftungsanlagen; die Leistung ist hier als Zahl in Watt eingegeben.
* § 23a (Inspektion, in der Fassung `LWI40018232` seit dem 15. Juli 2026 Klimaanlagen über 70 kW alle fünf Jahre und Generatoren über 290 kW alle drei Jahre): in der Fassung vom 1. Juni 2025 (`LWI40014759`) stand dort noch Heizungsanlagen über 20 kW alle zwei Jahre (bis 14. Juli 2026). Die Inspektion nach § 23a selbst steht in `AustrianLawLean.WHLKG.Inspektion`; hier geht nur als Eingabe ein, ob seine Kriterien eingehalten werden.
* Schlussbestimmungen der Verordnungsermächtigung (§ 32) und die Notifikation (§ 37) wurden nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 30 Abs 1 und 3 WHLKG 2015 | `grenze_12kw`, `zwoelf_ueber_drei`, `abs7_entfaellt`

namespace AustrianLawLean.WHLKG.Ueberpruefung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ergebnis einer Pflicht nach § 30: ein Intervall in Jahren oder „nicht geregelt“ (die Bestimmung sagt für diesen Fall nichts). -/
inductive Intervall where
  | jahre (n : Nat)
  | nichtGeregelt
  | entfaellt
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 7: Die Überprüfungen entfallen, wenn die Kriterien des § 23a eingehalten werden; das ist eine Wertung. -/
def abzueglichAbs7 (kriterien23a : Wertung) (i : Intervall) : Intervall :=
  match kriterien23a with
  | .ja => .entfaellt
  | .nein => i
  | .offen => .offen

/-- § 30 Abs 1 und 7, dreijährige Überprüfung nach Abs 2: Klimaanlagen oder kombinierte Klima- und Lüftungsanlagen mit mehr als 12 000 W.
Eingabe `leistungW` ist die Nennleistung in Watt (ganze Zahl). Unter der Grenze kommt es auf Abs 7 nicht an. -/
def klimaDreiJahre (leistungW : Nat) (kriterien23a : Wertung) : Intervall :=
  if 12000 < leistungW then abzueglichAbs7 kriterien23a (.jahre 3) else .nichtGeregelt

/-- § 30 Abs 1, 3 und 7, zwölfjährige Überprüfung: dieselbe Grenze, mehr als 12 000 W. -/
def klimaZwoelfJahre (leistungW : Nat) (kriterien23a : Wertung) : Intervall :=
  if 12000 < leistungW then abzueglichAbs7 kriterien23a (.jahre 12) else .nichtGeregelt

/-- Wie `klimaDreiJahre`, mit Stichtag 15. Juli 2026 (Abs 7 verwies davor auf § 31a): Sachverhalte davor sind `offen`. -/
def klimaDreiJahreFassung (vorStichtag : Bool) (leistungW : Nat) (kriterien23a : Wertung) : Intervall :=
  if vorStichtag then .offen else klimaDreiJahre leistungW kriterien23a

/-- Stichtag 15. Juli 2026: davor offen, danach die Grenze des geprüften Wortlauts. -/
theorem fassung_offen_wien :
    klimaDreiJahreFassung true 20000 .nein = .offen ∧
    klimaDreiJahreFassung false 20000 .nein = .jahre 3 := by
  decide

/-- Grenze bei § 30 Abs 1: genau 12 000 W nicht geregelt, 12 001 W alle drei Jahre. -/
theorem grenze_12kw :
    klimaDreiJahre 12000 .nein = .nichtGeregelt ∧
    klimaDreiJahre 12001 .nein = .jahre 3 := by
  decide

/-- Dreijährige und zwölfjährige Überprüfung gelten für dieselbe Anlage nebeneinander. -/
theorem zwoelf_ueber_drei :
    klimaZwoelfJahre 20000 .nein = .jahre 12 ∧
    klimaDreiJahre 20000 .nein = .jahre 3 := by
  decide

/-- § 30 Abs 7: Werden die Kriterien des § 23a eingehalten, entfallen beide Überprüfungen; ist das offen, bleibt es offen. -/
theorem abs7_entfaellt :
    klimaDreiJahre 20000 .ja = .entfaellt ∧ klimaZwoelfJahre 20000 .ja = .entfaellt ∧
    klimaDreiJahre 20000 .offen = .offen ∧ klimaDreiJahre 12000 .ja = .nichtGeregelt := by
  decide

/-- Nicht-Leerheit: eine Anlage unter der Grenze ist nicht geregelt. -/
example : klimaDreiJahre 5000 .offen = .nichtGeregelt := by decide
example : klimaZwoelfJahre 5000 .offen = .nichtGeregelt := by decide

end AustrianLawLean.WHLKG.Ueberpruefung
