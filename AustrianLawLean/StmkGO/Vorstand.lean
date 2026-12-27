import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Steiermärkische Gemeindeordnung 1967: Gemeindevorstand, Misstrauensvotum und Auflösung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, Fassung vom 26. Dezember
2026: § 17 (`LST40024923`, seit 3. Dezember 2019), § 18 (`LST40003418`, seit 1. Februar 1999), § 56 (`LST40028661`, seit 1. Juli 2022), § 36 (`LST40003434`, seit 18.
Oktober 1967), § 57 (`LST40003464`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 18 Abs 1:** „Der Gemeindevorstand besteht aus dem Bürgermeister, dem Vizebürgermeister und dem Gemeindekassier, in
  Gemeinden mit über 3000 Einwohnern aus dem Bürgermeister, zwei Vizebürgermeistern, dem Gemeindekassier und einem weiteren
  Vorstandsmitglied und in Gemeinden mit mehr als 10.000 Einwohnern aus dem Bürgermeister, zwei Vizebürgermeistern, dem
  Gemeindekassier und drei weiteren Vorstandsmitgliedern.“
* **§ 36 Abs 2 und 3:** „Der Gemeinderat kann dem Bürgermeister in geheimer Abstimmung mit Zweidrittelmehrheit das Mißtrauen
  aussprechen.“ „Die Neuwahl des Bürgermeisters ist innerhalb von 4 Wochen, vom Tage des Mißtrauensbeschlusses gerechnet,
  vorzunehmen.“
* **§ 17 Abs 2 und 3:** „Der Gemeinderat kann mit Zweidrittelmehrheit seiner Mitglieder jederzeit seine Auflösung beschließen.“
  „Wenn in einer Gemeinde die Hälfte der Mandate durch Abgang der gewählten Gemeinderatsmitglieder und deren Ersatzmänner
  erledigt ist, so verlieren auch alle übrigen Gemeinderatsmitglieder und Ersatzmänner ihr Mandat.“
* **§ 56 Abs 1 und 2:** beschlussfähig mit „mindestens zwei Drittel der Mitglieder des Gemeinderates“, in der neuerlichen Sitzung,
  „wenn mindestens die Hälfte der Mitglieder des Gemeinderates anwesend ist.“
* **§ 57 Abs 5** (`StmkGO.Gemeinderat`): „Stimmenthaltung gilt als Ablehnung.“

## Geltungsbeginn

§ 18 gilt seit 1. Februar 1999 und § 36 seit 1967 in dieser Fassung, § 17 seit 3. Dezember 2019, § 56 seit 1. Juli 2022 (`misstrauen` braucht ihn und beginnt
erst dann); davor geben die Funktionen
`none`. Frühere Fassungen der §§ 17 und 18 sind nicht gelesen.

## Lesarten

* **Zweidrittelmehrheit beim Misstrauensvotum.** § 36 Abs 2 sagt nicht, wovon die zwei Drittel zu rechnen sind. Reichen die
  Stimmen für zwei Drittel aller Mitglieder, ja (bei Beschlussfähigkeit nach § 56, sonst nein); reichen sie nicht für zwei Drittel der Anwesenden (Enthaltung gilt als
  Ablehnung), nein; dazwischen `offen`. Die allgemeine Regel des § 57 Abs 1 („einfache Mehrheit der in beschlußfähiger Anzahl
  anwesenden Stimmberechtigten“) nennt zwar die Anwesenden, gilt aber für die einfache Mehrheit, nicht für die
  Zweidrittelmehrheit des § 36 Abs 2.
* **Auflösung.** § 17 Abs 2 verlangt ausdrücklich zwei Drittel „seiner Mitglieder“.
* **Einwohnerzahl.** Sie richtet sich nach § 15 Abs 2 (letzte Statistik vor der Wahlausschreibung) und ist eine Eingabe.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VfGH und VwGH, ‚GdO Stmk 1967 §36‘, nur Rechtssätze): kein Treffer.

## Befunde

* **Zwischen zwei Dritteln der Anwesenden und der Mitglieder lässt der Text die Antwort offen (`stmk_misstrauen_offen_beispiel`).**
  Bei 15 Mitgliedern, 12 Anwesenden und 8 Stimmen ist nicht gesagt, ob das Misstrauen ausgesprochen ist.
* **Die Auflösung rechnet von allen Mitgliedern (`stmk_aufloesung_streng`).** Bei 15 Mitgliedern sind 10 Stimmen nötig, auch
  wenn nur 12 anwesend sind.

## Nicht modelliert

* Befristete Sonderregeln der Länder zu den Fristen und Sitzungen während der COVID-19-Pandemie (2020 und danach): nicht geprüft und
  nicht gerechnet; die Fristfunktionen rechnen auch für diese Tage mit den allgemeinen Fristen. Das Steiermärkische
  COVID-19-Fristengesetz (LGBl Nr 35/2020) unterbrach Fristen anhängiger Verfahren; ob es die Neuwahlfrist des § 36 Abs 2 erfasst,
  ist nicht geprüft.
* Verteilung der Vorstandssitze (§ 22) und die Wahlen (§§ 23, 24): soweit modelliert, in `StmkGO.Mandate`. Anfechtung (§ 27)
  und Besetzung erledigter Stellen (§ 31; §§ 31 Abs 1 und 4 in `StmkGO.Mandate`).
* § 36 Abs 3 und 4 (Ersetzung der übrigen Vorstandsmitglieder, Ausschüsse), § 17 Abs 3 und 4 (Regierungskommissär und Neuwahlen nach einer
  Auflösung) und die Auflösung durch die Landesregierung (§ 103).

-/

-- Modultabelle: §§ 17 Abs 2 und 3, 18, 36 StmkGO | `stmk_misstrauen_offen_beispiel`, `stmk_aufloesung_streng`, `stmk_vorstand_grenzen`

namespace AustrianLawLean.StmkGO.Vorstand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassung des § 18. -/
def beginn18 : Datum := ⟨1999, 2, 1⟩

/-- Beginn der modellierten Fassung des § 36. -/
def beginn36 : Datum := ⟨1967, 10, 18⟩

/-- Beginn der gelesenen Fassung des § 56. -/
def beginn56 : Datum := ⟨2022, 7, 1⟩

/-- Beginn der modellierten Fassung des § 17. -/
def beginn17 : Datum := ⟨2019, 12, 3⟩

/-- § 18 Abs 1: Gesamtzahl der Mitglieder des Gemeindevorstandes samt Bürgermeister. -/
def vorstandsgroesse (stichtag : Datum) (einwohner : Nat) : Option Nat :=
  seit beginn18 stichtag (if 10000 < einwohner then 7 else if 3000 < einwohner then 5 else 3)

/-- § 36 Abs 2: Misstrauensvotum mit Zweidrittelmehrheit in geheimer Abstimmung (*Lesart* zur Bezugsgröße, siehe Kopf), bei
Beschlussfähigkeit nach § 56 Abs 1 und 2 (neuerlicheSitzung: ordnungsgemäß mit Hinweis einberufen). -/
def misstrauen (stichtag : Datum) (ja anwesend mitglieder : Nat) (geheim neuerlicheSitzung : Bool) : Option Wertung :=
  seit beginn56 stichtag
    (if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja then .offen
     else if !geheim then .nein
     else if !(mindestensZweiDrittel anwesend mitglieder || (neuerlicheSitzung && mindestensHaelfte anwesend mitglieder)) then .nein
     else if mindestensZweiDrittel ja mitglieder then .ja
     else if mindestensZweiDrittel ja anwesend then .offen else .nein)

/-- § 36 Abs 2: Neuwahl des Bürgermeisters innerhalb von 4 Wochen vom Tag des Beschlusses. -/
def neuwahlRechtzeitig (beschluss wahl : Datum) : Option Wertung :=
  seit beginn36 beschluss (binnenTagen beschluss wahl 28)

/-- § 17 Abs 2: Selbstauflösung mit zwei Dritteln der Mitglieder. -/
def aufloesung (stichtag : Datum) (ja mitglieder : Nat) : Option Wertung :=
  seit beginn17 stichtag (pruefeZahl ja mitglieder (mindestensZweiDrittel ja mitglieder))

/-- § 17 Abs 3: Ist die Hälfte der Mandate erledigt, verlieren auch alle übrigen Mitglieder ihr Mandat. erledigt ist die Zahl
der durch Abgang (samt Ersatzmitgliedern) erledigten Mandate, mandate die volle Zahl (*Lesart*). -/
def alleMandateEnden (stichtag : Datum) (erledigt mandate : Nat) : Option Wertung :=
  seit beginn17 stichtag (pruefeZahl erledigt mandate (mindestensHaelfte erledigt mandate))

/-! ## Vorstandsgröße -/

/-- Die Grenzen 3000 und 10.000, beide Seiten. -/
theorem stmk_vorstand_grenzen :
    vorstandsgroesse ⟨2026, 3, 1⟩ 3000 = some 3 ∧ vorstandsgroesse ⟨2026, 3, 1⟩ 3001 = some 5 ∧
    vorstandsgroesse ⟨2026, 3, 1⟩ 10000 = some 5 ∧ vorstandsgroesse ⟨2026, 3, 1⟩ 10001 = some 7 := by decide +kernel

/-! ## Misstrauen -/

/-- Zehn von zwölf Anwesenden bei 15 Mitgliedern: ausgesprochen. -/
example : misstrauen ⟨2026, 3, 1⟩ 10 12 15 true false = some .ja := by decide +kernel

/-- Acht von zwölf sind zwei Drittel der Anwesenden, aber nicht der Mitglieder: offen. Sieben von zwölf reichen in keiner Lesart. -/
theorem stmk_misstrauen_offen_beispiel :
    misstrauen ⟨2026, 3, 1⟩ 8 12 15 true false = some .offen ∧ misstrauen ⟨2026, 3, 1⟩ 7 12 15 true false = some .nein := by decide +kernel

/-- Offene Abstimmung oder unmögliche Zahlen. -/
example : misstrauen ⟨2026, 3, 1⟩ 14 15 15 false false = some .nein ∧ misstrauen ⟨2026, 3, 1⟩ 13 12 15 true false = some .offen := by
  decide +kernel

/-- Beschlussfähigkeit: 9 von 15 reichen erst in der neuerlichen Sitzung, 7 nie. -/
example : misstrauen ⟨2026, 3, 1⟩ 9 9 15 true false = some .nein ∧ misstrauen ⟨2026, 3, 1⟩ 9 9 15 true true = some .offen ∧
    misstrauen ⟨2026, 3, 1⟩ 7 7 15 true true = some .nein := by decide +kernel

/-- Neuwahl binnen vier Wochen: Beschluss am Montag, 2. März, spätestens Montag, 30. März. -/
example : neuwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja ∧ neuwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein := by
  decide +kernel

/-! ## Auflösung -/

/-- Zehn von fünfzehn Mitgliedern lösen auf, neun nicht: die Anwesenheit hilft nicht. -/
theorem stmk_aufloesung_streng :
    aufloesung ⟨2026, 3, 1⟩ 10 15 = some .ja ∧ aufloesung ⟨2026, 3, 1⟩ 9 15 = some .nein := by decide +kernel

/-- Acht erledigte Mandate von 15 beenden alle, sieben nicht. -/
example : alleMandateEnden ⟨2026, 3, 1⟩ 8 15 = some .ja ∧ alleMandateEnden ⟨2026, 3, 1⟩ 7 15 = some .nein := by decide +kernel

/-- Vor dem Beginn sagt das Modell nichts. -/
example : vorstandsgroesse ⟨1999, 1, 31⟩ 500 = none ∧ aufloesung ⟨2019, 12, 2⟩ 10 15 = none ∧
    misstrauen ⟨2022, 6, 30⟩ 10 12 15 true false = none := by decide +kernel

end AustrianLawLean.StmkGO.Vorstand
