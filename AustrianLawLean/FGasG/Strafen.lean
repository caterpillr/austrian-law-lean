import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fluorierte Treibhausgase-Gesetz 2009 (Gesetzesnummer 20006451): Verkaufsverbot (§ 6b) und Strafen (§ 7)

Fassung: RIS, Bundesrecht, Fluorierte Treibhausgase-Gesetz 2009 (Gesetzesnummer 20006451), geltende Fassung am 30. Dezember 2026
(Text in `.ris-cache/GF_20006451_2026-12-30.html`).
Dokumentnummern der geltenden Fassungen: § 6b `NOR40228369` und § 7 `NOR40228366` (beide seit 23. 12. 2020, § 9 Abs 1 und 2 Satz 2).

Modelliert werden die Strafrahmen des § 7 Abs 1 und 2 (als Tatfragen eingegeben) und das Verkaufsverbot des § 6b. Die
Pflichten und Anhänge der EU-Verordnungen, die Zertifizierung nach
§ 3 und die Aufgaben nach §§ 4 bis 6a sind nicht modelliert (siehe „Nicht modelliert“).

Die Tatbestände des § 7 Abs 1 Z 1 lit a bis n und Z 2 lit a bis c sind Tatfragen; das Modell zählt sie nicht einzeln auf. Ein
Ergebnis `offen` heißt: nicht entschieden, nie „straflos“.

## Geltungsbeginn

§ 7 in der Fassung BGBl. I Nr. 118/2017 gilt seit 1. 8. 2017 (`NOR40194107`, § 9 Abs 1); die Fassung seit 23. 12. 2020
(`NOR40228366`, BGBl. I Nr. 140/2020, § 9 Abs 2) hat dieselben Beträge. `strafrahmen` antwortet deshalb ab dem 1. 8. 2017; welche
Tatbestände des Abs 1 an dem Tag galten (lit h lautet seit 2020 anders), gehört zur Eingabe `abs1`. § 6b gilt seit 23. 12. 2020.
Früher: `nichtModelliert`.

## Die aufgehobene EU-Verordnung

§ 6b und § 7 verweisen auf die Verordnung (EU) Nr. 517/2014. Sie ist durch die Verordnung (EU) 2024/573 aufgehoben (Art 37
Abs 1), die am 11. 3. 2024 in Kraft getreten ist. Nach Art 37 Abs 5 sind Bezugnahmen auf die alte Verordnung als solche auf die
neue zu verstehen, nach der Entsprechungstabelle in Anhang X; dem früheren Anhang III entspricht danach Anhang IV (Text über
CELLAR, CELEX 32024R0573). Für das Verkaufsverbot liest das Modell den Verweis so. Ob die österreichische Strafnorm auch die
geänderten Pflichten der neuen Verordnung erfasst, ist eine Lesart, zu der keine Entscheidung gefunden wurde. Einzelne Artikel der
alten Verordnung gelten nach Art 37 Abs 2 und 3 weiter (Art 12 bis 31. 12. 2024; Art 14 Abs 2 und Art 19 für den Berichtszeitraum
2023). Für Taten ab dem 11. 3. 2024 ist die Frage die Eingabe `neueVoErfasst` (`ja`, wenn die verletzte alte Pflicht noch weiter gilt
oder die Strafnorm die neue Pflicht erfasst), ohne deren `ja` kein Strafrahmen feststeht.

## Rechtsprechung

Normsuchen im RIS am 30. 12. 2026 zu §§ 6b und 7 (VwGH und LVwG): kein Rechtssatz und keine Entscheidung.

## Spannungen

### Nachweis beim Verkauf im ersten Jahr nach dem Verbotsdatum
**Art:** Unionsrecht
**Wortlaut:** § 6b verbietet Angebot und Verkauf, wenn nicht nachgewiesen werden kann, dass das Erzeugnis vor dem Verbotsdatum erstmals
in Verkehr gebracht worden ist. Art 11 Abs 1 letzter Unterabsatz der Verordnung (EU) 2024/573 verlangt den Nachweis für die
anschließende Lieferung an Dritte erst „ein Jahr nach den in Anhang IV aufgeführten Zeitpunkten“.
**Rechtsprechung:** nicht gesucht. Ob § 6b als strengere nationale Maßnahme (Art 193 AEUV) bestehen darf, ist nicht geprüft.
**Modell:** Für Tage ab dem 11. 3. 2024 und vor dem ersten Jahrestag des Verbotsdatums gibt `verkaufsverbot` statt `verboten` `offen`.

## Nicht modelliert

* Die Pflichten und Verbotsdaten der beiden EU-Verordnungen selbst (Anhang III alt, Anhang IV neu: Eingaben `inVerbotsliste` und
  `verbotsdatum`), auch die Ausnahmen des Art 11 Abs 1 bis 3 der Verordnung (EU) Nr. 517/2014 und des Art 11 Abs 1 Unterabsatz 2, Abs 2 und 5 der
  Verordnung (EU) 2024/573.
* § 7 Abs 1 Z 1 lit a bis n und Z 2 lit a bis c als Einzeltatbestände (Eingabe `abs1`).
* § 3 (Zertifizierung), §§ 4 bis 6a (Prüfstellen, Überwachung, Marktüberwachung), § 8 (Vollziehung): nicht geprüft.
* Verjährung (§ 31 VStG), Strafbemessung, günstigeres Recht (§ 1 Abs 2 VStG), Versuch (Eingabe nicht gesondert).
* Wiederholungsfall: das Gesetz bestimmt ihn nicht; Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6b, 7 Fluorierte Treibhausgase-Gesetz 2009 (Strafrahmen, Verkaufsverbot) | `strafrahmen`, `verkaufsverbot`

namespace AustrianLawLean.FGasG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geldstrafe in ganzen Cent: Untergrenze (`none`, wenn keine bestimmt ist) und Obergrenze. -/
structure Rahmen where
  /-- Untergrenze in Cent; `none` heißt: keine gesetzliche Untergrenze. -/
  untergrenze : Option Nat
  /-- Obergrenze in Cent. -/
  obergrenze : Nat
  deriving DecidableEq, Repr

/-- Eingaben zu einem Verstoß nach § 7. -/
structure Verstoss where
  /-- Tatzeit. Vor dem 1. 8. 2017 gilt eine frühere Fassung, die hier nicht modelliert ist. -/
  tatzeit : Datum
  /-- § 7 Abs 1 (Z 1 lit a bis n oder Z 2 lit a bis c): Verwaltungsübertretung mit dem höheren Rahmen. Tatfrage, Eingabe. -/
  abs1 : Wertung
  /-- § 7 Abs 2: Zuwiderhandlung gegen die Verordnung (EU) Nr. 517/2014, eine Durchführungsverordnung oder diese Verordnungen in
      Verbindung mit dem Gesetz. Tatfrage, Eingabe. Gilt nur, wenn die Tat nicht bereits nach Abs 1 strafbar ist. -/
  abs2 : Wertung
  /-- Wiederholungsfall (Eingabe; ob er vorliegt, ist nicht im Gesetz bestimmt). -/
  wiederholung : Wertung
  /-- Nur für Taten ab dem 11. 3. 2024: Die Strafnorm erfasst die Tat, weil die verletzte Pflicht der alten Verordnung nach
      Art 37 Abs 2 oder 3 der Verordnung (EU) 2024/573 weiter gilt, oder über Art 37 Abs 5 (Lesart, Rechtsfrage). Vor diesem Tag ohne
      Bedeutung. -/
  neueVoErfasst : Wertung
  deriving Repr

/-- Ergebnis des Strafrahmens nach § 7. -/
inductive Ergebnis where
  /-- Strafbar nach § 7 mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Weder Abs 1 noch Abs 2 erfüllt, oder (ab 11. 3. 2024) die Strafnorm erfasst die Tat nicht. Das heißt nicht, dass die Handlung
      erlaubt ist. -/
  | keinTatbestand
  /-- Eine Tatfrage oder der Wiederholungsfall ist offen. -/
  | offen
  /-- Tat vor dem 1. 8. 2017: die frühere Fassung des § 7 ist hier nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Beginn der Beträge des § 7 (Fassung BGBl. I Nr. 118/2017, `NOR40194107`). -/
def stichtag7 : Datum := ⟨2017, 8, 1⟩

/-- Beginn der Fassung des § 6b (BGBl. I Nr. 140/2020). -/
def stichtag6b : Datum := ⟨2020, 12, 23⟩

/-- Inkrafttreten der Verordnung (EU) 2024/573, die die Verordnung (EU) Nr. 517/2014 aufhebt. -/
def neueVoSeit : Datum := ⟨2024, 3, 11⟩

/-- Beträge des § 7 nach Abs 1 und Abs 2, ohne Fassungsgrenze.

    Abs 1: „mit Geldstrafe von mindestens 360 € bis zu 19 000 €, im Wiederholungsfall bis zu 38 000 €“ (Lesart: die Untergrenze gilt
    auch im Wiederholungsfall, wie im Satzbau des Gesetzes angelegt).
    Abs 2 (nur, wenn nicht schon Abs 1): „Geldstrafe bis zu 9 000 €, im Wiederholungsfall bis zu 18 000 €“, ohne Untergrenze.
    @key 20006451/p7/abs1/s1/satz1
    @key 20006451/p7/abs2/satz1
    @nicht-modelliert 20006451/p7/abs1/satz1: Einleitungswort des Tatbestands, der Rahmen steht im Schlussteil
    @nicht-modelliert 20006451/p7/abs1/z1: einzelne Tatbestände sind Tatfragen, Eingabe `abs1`
    @nicht-modelliert 20006451/p7/abs1/z2: einzelne Tatbestände sind Tatfragen, Eingabe `abs1`
    @nicht-modelliert 20006451/p7/abs1/s1/satz2: Der Versuch ist strafbar; ob nur Versuch oder Vollendung vorliegt, ist Teil der Eingabe `abs1`
    @nicht-modelliert 20006451/p7/abs2/satz2: Der Versuch ist strafbar; Teil der Eingabe `abs2` -/
def strafrahmenVerweis (v : Verstoss) : Ergebnis :=
  match v.abs1 with
    | .ja => match v.wiederholung with
      | .ja => .strafbar ⟨some 36000, 3800000⟩
      | .nein => .strafbar ⟨some 36000, 1900000⟩
      | .offen => .offen
    | .offen => .offen
    | .nein => match v.abs2 with
      | .ja => match v.wiederholung with
        | .ja => .strafbar ⟨none, 1800000⟩
        | .nein => .strafbar ⟨none, 900000⟩
        | .offen => .offen
      | .nein => .keinTatbestand
      | .offen => .offen

/-- § 7 samt Fassungsgrenze und dem Verweis auf die EU-Verordnung. Ab dem 11. 3. 2024 steht ein Rahmen nur fest, wenn die
    Strafnorm die Tat über Art 37 Abs 5 der neuen Verordnung erfasst (`neueVoErfasst`); fehlt schon jede Zuwiderhandlung, bleibt es
    bei `keinTatbestand`. -/
def strafrahmen (v : Verstoss) : Ergebnis :=
  if v.tatzeit.lt stichtag7 then .nichtModelliert
  else if v.tatzeit.lt neueVoSeit then strafrahmenVerweis v
  else match strafrahmenVerweis v, v.neueVoErfasst with
    | .keinTatbestand, _ => .keinTatbestand
    | e, .ja => e
    | _, .nein => .keinTatbestand
    | _, .offen => .offen

/-- Ergebnis des Verkaufsverbots nach § 6b. -/
inductive Verbot where
  /-- Angebot oder Verkauf ist nach § 6b verboten. -/
  | verboten
  /-- Kein Verbot nach § 6b (das Erzeugnis steht nicht in der Verbotsliste, oder der Nachweis ist erbracht). -/
  | nichtVerboten
  /-- Eine Tatfrage ist offen. -/
  | offen
  /-- Tat vor dem 23. 12. 2020: § 6b gilt nach dieser Fassung nicht; die Verordnung selbst ist hier nicht geprüft. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Eingaben zu § 6b. Die Verbotsliste (Anhang III der Verordnung (EU) Nr. 517/2014, seit 11. 3. 2024 als Anhang IV der
    Verordnung (EU) 2024/573 gelesen) und die Verbotsdaten sind Eingaben. -/
structure Erzeugnis where
  /-- Tag des Angebots oder Verkaufs. -/
  tag : Datum
  /-- Das Erzeugnis gehört zu den Erzeugnissen der Verbotsliste, deren Verbot an einem festgelegten Datum wirksam ist. Ab dem
      11. 3. 2024: Steht es erst im neuen Anhang IV und stand es nicht im alten Anhang III, ist die Eingabe `.offen` (ob der Verweis
      des § 6b so weit reicht, ist nicht entschieden). Greift eine Ausnahme des Art 11 Abs 1 bis 3 der Verordnung (EU) Nr. 517/2014
      (Militärausrüstung, Ökodesign, Ausnahme der Kommission) oder der neuen Verordnung (Art 11 Abs 1 Unterabs 2: Teile für Reparatur
      und Wartung ohne Erhöhung von Kapazität, Gasmenge oder Treibhauspotenzial; Abs 2: Ökodesign; Abs 5: befristete Ausnahme der
      Kommission), ist die Eingabe `.nein`. -/
  inVerbotsliste : Wertung
  /-- Das für dieses Erzeugnis in der Verbotsliste festgelegte Datum des Verbots (Tatsache aus dem Anhang). -/
  verbotsdatum : Datum
  /-- Nachweis, dass das Erzeugnis vor dem jeweils festgelegten Datum erstmals in Verkehr gebracht worden ist (`ja` = erbracht). -/
  nachweis : Wertung
  deriving Repr

/-- § 6b: Erzeugnisse der Verbotsliste dürfen nicht angeboten oder verkauft werden, wenn nicht nachgewiesen werden kann, dass sie
    vor dem Verbotsdatum erstmals in Verkehr gebracht worden sind. Lesart: `nachweis = nein` heißt „nicht nachgewiesen werden kann“,
    `offen` bleibt offen. Vor dem festgelegten Datum des Verbots (`verbotsdatum`) verbietet § 6b nichts: was bis dahin angeboten wird,
    ist vor dem Verbotsdatum in Verkehr. Ab dem 11. 3. 2024 ist im ersten Jahr ab dem Verbotsdatum offen, ob der Nachweis verlangt
    werden darf (`## Spannungen`).
    @key 20006451/p6b -/
def verkaufsverbot (e : Erzeugnis) : Verbot :=
  if e.tag.lt stichtag6b then .nichtModelliert
  else if e.tag.lt e.verbotsdatum then .nichtVerboten
  else match Wertung.und e.inVerbotsliste (Wertung.nicht e.nachweis) with
    | .ja => if neueVoSeit.le e.tag && e.tag.lt (e.verbotsdatum.plusJahre 1) then .offen else .verboten
    | .nein => .nichtVerboten
    | .offen => .offen

/-! ## Nicht-Leerheit: jeder Ausgang wird erreicht -/

/- Reihenfolge: Tatzeit, Abs 1, Abs 2, Wiederholung, neue Verordnung erfasst. -/
example : strafrahmen ⟨⟨2021, 3, 1⟩, .ja, .nein, .nein, .offen⟩ = .strafbar ⟨some 36000, 1900000⟩ := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .ja, .nein, .ja, .offen⟩ = .strafbar ⟨some 36000, 3800000⟩ := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .nein, .ja, .nein, .offen⟩ = .strafbar ⟨none, 900000⟩ := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .nein, .ja, .ja, .offen⟩ = .strafbar ⟨none, 1800000⟩ := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .nein, .nein, .nein, .offen⟩ = .keinTatbestand := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .nein, .offen, .nein, .offen⟩ = .offen := by decide
example : strafrahmen ⟨⟨2017, 7, 31⟩, .ja, .nein, .nein, .ja⟩ = .nichtModelliert := by decide
example : strafrahmen ⟨⟨2017, 8, 1⟩, .ja, .nein, .nein, .ja⟩ = .strafbar ⟨some 36000, 1900000⟩ := by decide
example : strafrahmen ⟨⟨2024, 3, 10⟩, .ja, .nein, .nein, .offen⟩ = .strafbar ⟨some 36000, 1900000⟩ := by decide
example : strafrahmen ⟨⟨2024, 3, 11⟩, .ja, .nein, .nein, .offen⟩ = .offen := by decide
example : strafrahmen ⟨⟨2026, 3, 1⟩, .ja, .nein, .nein, .ja⟩ = .strafbar ⟨some 36000, 1900000⟩ := by decide
example : strafrahmen ⟨⟨2026, 3, 1⟩, .ja, .nein, .nein, .nein⟩ = .keinTatbestand := by decide

example : verkaufsverbot ⟨⟨2021, 3, 1⟩, .ja, ⟨2020, 1, 1⟩, .nein⟩ = .verboten := by decide
example : verkaufsverbot ⟨⟨2021, 3, 1⟩, .ja, ⟨2020, 1, 1⟩, .ja⟩ = .nichtVerboten := by decide
example : verkaufsverbot ⟨⟨2021, 3, 1⟩, .nein, ⟨2020, 1, 1⟩, .nein⟩ = .nichtVerboten := by decide
example : verkaufsverbot ⟨⟨2021, 3, 1⟩, .ja, ⟨2020, 1, 1⟩, .offen⟩ = .offen := by decide
/- Erst im neuen Anhang IV aufgeführt: offen. -/
example : verkaufsverbot ⟨⟨2026, 3, 1⟩, .offen, ⟨2020, 1, 1⟩, .nein⟩ = .offen := by decide
example : verkaufsverbot ⟨⟨2020, 12, 22⟩, .ja, ⟨2020, 1, 1⟩, .nein⟩ = .nichtModelliert := by decide
example : verkaufsverbot ⟨⟨2020, 12, 23⟩, .ja, ⟨2020, 1, 1⟩, .nein⟩ = .verboten := by decide

/- Vor dem Verbotsdatum (hier 1. 1. 2025) verbietet § 6b nichts. -/
example : verkaufsverbot ⟨⟨2024, 12, 31⟩, .ja, ⟨2025, 1, 1⟩, .nein⟩ = .nichtVerboten := by decide
example : verkaufsverbot ⟨⟨2025, 1, 1⟩, .ja, ⟨2025, 1, 1⟩, .nein⟩ = .offen := by decide
/- Erstes Jahr nach dem Verbotsdatum: offen; ab dem ersten Jahrestag verlangt auch die EU-Verordnung den Nachweis. -/
example : verkaufsverbot ⟨⟨2025, 12, 31⟩, .ja, ⟨2025, 1, 1⟩, .nein⟩ = .offen := by decide +kernel
example : verkaufsverbot ⟨⟨2026, 1, 1⟩, .ja, ⟨2025, 1, 1⟩, .nein⟩ = .verboten := by decide +kernel
/- Am Tag vor dem Inkrafttreten der neuen Verordnung gilt die Regel des ersten Jahres nicht. -/
example : verkaufsverbot ⟨⟨2024, 3, 10⟩, .ja, ⟨2024, 1, 1⟩, .nein⟩ = .verboten := by decide +kernel
example : verkaufsverbot ⟨⟨2024, 3, 11⟩, .ja, ⟨2024, 1, 1⟩, .nein⟩ = .offen := by decide +kernel
example : verkaufsverbot ⟨⟨2025, 1, 1⟩, .ja, ⟨2025, 1, 1⟩, .ja⟩ = .nichtVerboten := by decide +kernel

end AustrianLawLean.FGasG.Strafen
