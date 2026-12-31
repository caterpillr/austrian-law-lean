import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Kuendigungstermin
import AustrianLawLean.Grundlagen.Wertung

/-!
# Magistrats-Bedienstetengesetz Salzburg: Kündigung und Kündigungsfristen (§§ 26, 27, 174 Abs 10)

Keine Rechtsauskunft. Siehe README.

Fassung: § 26 (`LSB40026503`), § 27 (`LSB40028275`), § 174 (`LSB40023373`), Gesetzesnummer `20000806` (Landesrecht Salzburg).

§ 1 Abs 1 erfasst alle Bediensteten der Stadt. §§ 26 und 27 stehen im Unterabschnitt „Bestimmungen für Vertragsbedienstete“ (§ 21 bis § 30); die Lesart ist, dass sie nur für Vertragsbedienstete gelten.

Fassung (RIS, Abruf 31. Dezember 2026):
* § 26 Abs 1 „ein Dienstverhältnis, das ununterbrochen zwei Jahre gedauert hat, nur schriftlich und mit Angabe des Grundes kündigen“,
  Fassung ab 1. Jänner 2023 (`LSB40026503`). Vom 1. September 2012 bis 31. Dezember 2022 (`LSB40013794`) stand dort „ein Jahr“.
* § 27 „Die Kündigungsfrist beträgt für beide Teile nach einer Dauer des Dienstverhältnisses von weniger als 6 Monaten 1 Woche, 6 Monaten
  2 Wochen, 1 Jahr 1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate, 15 Jahren 5 Monate“; Fassung ab 1. August 2024
  (`LSB40028275`). Das Ende: „mit dem Ablauf einer Kalenderwoche“ (Wochen) bzw. „eines Kalendermonats“ (Monate). Bis 31. Juli 2024
  (`LSB40013795`) dieselben Stufen; das Ende hieß dort „mit dem Ablauf einer Woche“.
  „Bei der Berechnung der Kündigungsfrist ist § 174 Abs 10 sinngemäß anzuwenden.“
* § 174 Abs 10: „Dienstzeiten in Dienstverhältnissen zu einer Gebietskörperschaft sind, wenn zwischen Beendigung eines solchen
  Dienstverhältnisses und der Aufnahme jeweils nicht mehr als sechs Wochen verstrichen sind und das jeweilige Dienstverhältnis durch
  Kündigung seitens des Dienstgebers oder durch Zeitablauf aufgelöst wurde, der Dauer des Dienstverhältnisses im Sinn der Abs 1 und 7
  zuzurechnen.“ Gleich in der Fassung vom 31. Dezember 2022 (`LSB40023373`).

## Geltungsbeginn

Welche Fassung von § 26 Abs 1 gilt, entscheidet der Tag des Zugangs der Kündigung (Lesart: die Rechtslage zur Zeit der Erklärung).
Die Vorzeit-Regel des § 174 Abs 10 ist in der Fassung ab 1. März 2020 (`LSB40023373`) gelesen; für frühere Dienstverhältnisse (`LSB40013942`, 2012 bis 2020) ist sie nicht gelesen, und das Modell gibt dafür keine Aussage.
Vor dem 1. September 2012 ist nichts gelesen; dort antwortet das Modell `offen`. Die Stufen des § 27 sind seit 2012 gleich. Das Ende
der Frist gibt das Modell erst ab dem 1. August 2024 an (Fassung „Kalenderwoche“); davor `none`.

## Lesarten

* **Dauer am Zugang:** „nach einer Dauer des Dienstverhältnisses von …“ (§ 27) und „das … zwei Jahre gedauert hat“ (§ 26 Abs 1) prüfen
  die Dauer am Tag des Zugangs der Kündigung. Der Text sagt nicht ausdrücklich, ob der Zugang oder das Ende der Frist maßgeblich ist.
* **Volle Monate:** Sechs Monate sind vollendet, wenn der Beginn um sechs Kalendermonate fortgeschritten ist (`Datum.plusMonate`). Ein
  Beginn am 31. August endet im Februar am letzten Tag des Monats.
* **Vorzeit (§ 174 Abs 10 über § 27):** Die Vorzeit verlängert nur die Dauer, nicht die Stufen selbst. Nur eine Vorzeit je
  Dienstverhältnis wird berücksichtigt.
* **§ 26 Abs 1 nennt keine Vorzeit:** Die Dauer „ununterbrochen“ zählt das eine Dienstverhältnis. Der Verweis des § 27 auf § 174 Abs 10
  gilt für die Frist; eine Übertragung auf § 26 ist Analogie und wird nicht gezogen.
* **Ende der Frist:** „mit dem Ablauf einer Kalenderwoche“ und „eines Kalendermonats“ übernehmen `Kuendigungstermin.endeWochen` und
  `endeMonate` aus der Grundlage.

## Befunde

* **Schriftform und Grund gelten erst nach zwei Jahren** (`formOk_nein_nach_zwei_jahren`): Ist die Dauer vollendet, ist eine nicht
  schriftliche Kündigung nicht zulässig (`nein`). Davor verlangt § 26 Abs 1 nichts; das Modell antwortet `offen`, nicht `ja`, denn aus
  Schweigen folgt kein „ja“.
* **Die Fassung 2012 bis 2022 verlangte schon nach einem Jahr Schriftform und Grund** (`formOk_fassung_ein_jahr`): Eine Kündigung nach
  14 Monaten im Jahr 2022 war nach dem damaligen Wortlaut an Schriftform gebunden; nach dem geltenden Wortlaut wäre sie es noch nicht.
* **Die Stufen schließen nach oben nicht ab:** Nach 15 Jahren nennt der Text keine weitere Stufe; das Modell bleibt bei 5 Monaten.
* **Genau sechs Monate:** Ein Dienstverhältnis von genau sechs Monaten am Zugang hat zwei Wochen (`sbgmbg_frist_grenzen`).

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS: `Magistrats-Bedienstetengesetz Kündigungsfrist` und `Kündigung zwei Jahre Grund` (Justiz und
Landesverwaltungsgericht, Rechtssätze). Keine Treffer. Keine Entscheidung zu § 26 Abs 1 oder § 27 MBG gefunden.

## Nicht modelliert

* § 26 Abs 2 (Gründe: gröbliche Verletzung, Arbeitserfolg, Anfallsalter, Ruhegenuss) sind Wertungen und Tatsachen, die eigene
  Eingaben verlangen; sie stehen im Modell nicht.
* § 26 Abs 3 (Bildungskarenz ist kein Grund), Abs 4 (Anfallsalter der Frauen: Wirksamwerden erst mit dem Leistungsbeginn), Abs 5
  (Schutzfristen nach dem MSchG über § 211) und Abs 6 (Anfechtung innerhalb von sechs Monaten bei Personalvertretung).
* § 174 Abs 1 bis 9 (Dienstverhinderung und Fortzahlung, Zusammenrechnung, Zuschuss, Ende des Anspruchs): eigener Baustein.
* Mehrere Vorzeiten; eine Gebietskörperschaft außerhalb der Stadt (Eingabe, keine Rechenregel).
* Die Frist nach „Ablauf einer Woche“ der Fassung bis 31. Juli 2024: `none` statt einer Rechenregel.
* Die Kündigung der Beamtinnen und Beamten (§§ 18 bis 20 MBG).

-/
-- Modultabelle: §§ 26, 27, 174 Abs 10 MBG (Kündigung, Frist, Vorzeit) | `formOk_nein_nach_zwei_jahren`, `sbgmbg_frist_grenzen`, `vorzeit_sechs_wochen`

namespace AustrianLawLean.SbgMBG.Kuendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)

/-- Fassung von § 26 Abs 1 „zwei Jahre“ gilt ab dem 1. Jänner 2023 (`LSB40026503`).
@key 20000806/p26/abs1 -/
def fassungZweiJahre : Datum := ⟨2023, 1, 1⟩

/-- Fassung von § 26 Abs 1 „ein Jahr“ (`LSB40013794`), vom 1. September 2012 an.
@key 20000806/p26/abs1 -/
def fassungEinJahr : Datum := ⟨2012, 9, 1⟩

/-- Die Fassung ab 1. August 2024 nennt beim Ende „Kalenderwoche“ und „Kalendermonat“ (`LSB40028275`).
@key 20000806/p27 -/
def fassungEnde : Datum := ⟨2024, 8, 1⟩

/-- `n` volle Monate sind mit dem Tag `d` vollendet: der Beginn, um `n` Monate fortgeschritten, liegt nicht nach `d`.
@key 20000806/p27 -/
def vollendet (beginn d : Datum) (n : Nat) : Bool :=
  Datum.le (beginn.plusMonate n) d

/-- Die Frist nach § 26 Abs 1 in Monaten, wie sie am Zugang gilt: `some 24` ab 1. Jänner 2023 („zwei Jahre“), `some 12` vom
1. September 2012 bis 31. Dezember 2022 („ein Jahr“), `none` davor (nicht gelesen).
@key 20000806/p26/abs1 -/
def fristMonate (zugang : Datum) : Option Nat :=
  if Datum.le fassungZweiJahre zugang then some 24
  else if Datum.le fassungEinJahr zugang then some 12
  else none

/-- Ist die Dauer nach § 26 Abs 1 bei Zugang vollendet, greift die Form- und Grundbindung. -/
inductive Beschraenkung where
  /-- Die Dauer ist vollendet: nur schriftlich und mit Angabe des Grundes. -/
  | greift
  /-- Die Dauer ist noch nicht vollendet: § 26 Abs 1 verlangt weder Schriftform noch Grund. -/
  | greiftNicht
  /-- Vor September 2012: nicht gelesen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Ob die Beschränkung des § 26 Abs 1 bei Zugang der Kündigung gilt. Lesart: Dauer am Tag des Zugangs.
@key 20000806/p26/abs1 -/
def beschraenkung (beginn zugang : Datum) : Beschraenkung :=
  match fristMonate zugang with
  | none => .nichtGeregelt
  | some n => if vollendet beginn zugang n then .greift else .greiftNicht

/-- Form und Grund nach § 26 Abs 1, bei Schriftform `schriftlich` und Angabe des Grundes `grundAngegeben` (Tatsachen).
`ja`: die Beschränkung greift und ist erfüllt. `nein`: sie greift und ist nicht erfüllt. `offen` sonst: ohne Beschränkung schweigt
§ 26 Abs 1 (kein `ja` aus Schweigen), oder die Fassung ist nicht gelesen. Ob der Grund nach § 26 Abs 2 trägt, ist eine Wertung und
hier nicht entschieden.
@key 20000806/p26/abs1
@nicht-modelliert 20000806/p26/abs2: Gründe nach Abs 2 sind Wertungen (gröbliche Verletzung, angemessener Arbeitserfolg) und Eingaben.
@nicht-modelliert 20000806/p26/abs3: Bildungskarenz als Kündigungsgrund ausgeschlossen; keine eigene Rechenregel.
@nicht-modelliert 20000806/p26/abs4: Anfallsalter der Frauen; Wirksamwerden erst mit dem Leistungsbeginn, eigene Tatsache.
@nicht-modelliert 20000806/p26/abs5: Schutzfristen nach dem MSchG über § 211; anderes Gesetz.
@nicht-modelliert 20000806/p26/abs6: Anfechtung innerhalb von sechs Monaten bei Personalvertretung; eigene Frist. -/
def formOk (beginn zugang : Datum) (schriftlich grundAngegeben : Bool) : Wertung :=
  match beschraenkung beginn zugang with
  | .nichtGeregelt => .offen
  | .greiftNicht => .offen
  | .greift => if schriftlich && grundAngegeben then .ja else .nein

/-- Die Frist nach § 27: Wochen oder Monate. -/
inductive Frist where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Die Stufen des § 27 nach der Dauer `beginn` bis `zugang`: „weniger als 6 Monaten 1 Woche“, „6 Monaten 2 Wochen“, „1 Jahr 1 Monat“,
„2 Jahren 2 Monate“, „5 Jahren 3 Monate“, „10 Jahren 4 Monate“, „15 Jahren 5 Monate“. Nach 15 Jahren keine weitere Stufe (Lesart:
es bleibt bei 5 Monaten).
@key 20000806/p27 -/
def kuendigungsfrist (beginn zugang : Datum) : Frist :=
  if vollendet beginn zugang 180 then .monate 5
  else if vollendet beginn zugang 120 then .monate 4
  else if vollendet beginn zugang 60 then .monate 3
  else if vollendet beginn zugang 24 then .monate 2
  else if vollendet beginn zugang 12 then .monate 1
  else if vollendet beginn zugang 6 then .wochen 2
  else .wochen 1

/-- Eine Vorzeit bei einer Gebietskörperschaft (§ 174 Abs 10). Alle Felder sind Tatsachen; eine Vorzeit je Dienstverhältnis. -/
structure Vorzeit where
  /-- Beginn der Vorzeit. -/
  beginn : Datum
  /-- Ende der Vorzeit. -/
  ende : Datum
  /-- Das frühere Dienstverhältnis steht zu einer Gebietskörperschaft. -/
  gebietskoerperschaft : Bool
  /-- Das frühere Dienstverhältnis wurde durch Kündigung seitens des Dienstgebers oder durch Zeitablauf aufgelöst. -/
  durchDienstgeberOderZeitablauf : Bool

/-- Die Vorzeit wird der Dauer zugerechnet: Gebietskörperschaft, Auflösung durch den Dienstgeber oder Zeitablauf, und höchstens
sechs Wochen (42 Tage) zwischen Ende und Aufnahme.
@key 20000806/p174/abs10
@nicht-modelliert 20000806/p174/abs1: Dienstverhinderung und Fortzahlung des Monatsbezugs; eigener Baustein.
@nicht-modelliert 20000806/p174/abs2: Verlängerung wegen Kriegsopferrente; Tatsache, nicht gerechnet.
@nicht-modelliert 20000806/p174/abs3: Zuschuss zum Krankengeld; Geldrechnung außerhalb dieses Moduls.
@nicht-modelliert 20000806/p174/abs4: Ende des Anspruchs mit dem Dienstverhältnis; kein eigener Rechenschritt.
@nicht-modelliert 20000806/p174/abs5: Zusammenrechnung von Verhinderungen innerhalb von 36 Monaten; eigener Baustein.
@nicht-modelliert 20000806/p174/abs6: Unfall im Dienst; Ermessen nach dem Text, Eingabe.
@nicht-modelliert 20000806/p174/abs7: Dienstverhinderung aus wichtigem Grund; Geldrechnung außerhalb dieses Moduls.
@nicht-modelliert 20000806/p174/abs8: Beschäftigungsverbot nach dem MSchG; anderes Gesetz.
@nicht-modelliert 20000806/p174/abs9: 365-Tage-Grenze und Verständigung; eigener Baustein. -/
def zurechenbar (v : Vorzeit) (aufnahme : Datum) : Bool :=
  v.gebietskoerperschaft && v.durchDienstgeberOderZeitablauf && Datum.le v.ende aufnahme
    && (Datum.toTag aufnahme - Datum.toTag v.ende ≤ 42)

/-- Der Beginn, von dem § 27 die Dauer zählt: bei zurechenbarer Vorzeit deren Beginn, sonst der Beginn des Dienstverhältnisses.
@key 20000806/p27 -/
def dauerBeginn (beginn : Datum) (vorzeit : Option Vorzeit) : Datum :=
  match vorzeit with
  | some v => if zurechenbar v beginn then v.beginn else beginn
  | none => beginn

/-- Das Ende der Kündigungsfrist nach § 27, mit der Vorzeit (sinngemäß nach § 174 Abs 10). Ende nach der Fassung ab 1. August 2024,
davor `none`. Wochen enden mit der Kalenderwoche, Monate mit dem Kalendermonat (Grundlage `Kuendigungstermin`).
@key 20000806/p27 -/
def kuendigungsende (beginn zugang : Datum) (vorzeit : Option Vorzeit) : Option Ende :=
  if Datum.le fassungEnde zugang then
    match kuendigungsfrist (dauerBeginn beginn vorzeit) zugang with
    | .wochen n => some (AustrianLawLean.Grundlagen.Kuendigungstermin.endeWochen zugang n)
    | .monate n => some (Ende.am (Datum.toTag (AustrianLawLean.Grundlagen.Kuendigungstermin.endeMonate zugang n)))
  else none

/-! ## Beispiele und Sätze -/

/-- Die Grenzen der Stufen: sechs Monate sind vollendet am Tag des sechsten Monatstags, nicht einen Tag früher.
@key 20000806/p27 -/
theorem sbgmbg_frist_grenzen :
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2020, 8, 31⟩ = .wochen 1 ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2020, 9, 1⟩ = .wochen 2 ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2021, 3, 1⟩ = .monate 1 ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2022, 2, 28⟩ = .monate 1 ∧
    kuendigungsfrist ⟨2020, 3, 1⟩ ⟨2022, 3, 1⟩ = .monate 2 := by decide

/-- Eine Vorzeit zählt nur bei höchstens sechs Wochen Lücke: 42 Tage zählen, 43 nicht. Beispiel: Ende 1. März 2020.
@key 20000806/p174/abs10 -/
theorem vorzeit_sechs_wochen :
    zurechenbar ⟨⟨2010, 1, 1⟩, ⟨2020, 3, 1⟩, true, true⟩ ⟨2020, 4, 12⟩ = true ∧
    zurechenbar ⟨⟨2010, 1, 1⟩, ⟨2020, 3, 1⟩, true, true⟩ ⟨2020, 4, 13⟩ = false := by decide

/-- Eine Vorzeit, die der Dienstnehmer selbst gekündigt hat, zählt nicht (§ 174 Abs 10: Kündigung seitens des Dienstgebers oder
Zeitablauf).
@key 20000806/p174/abs10 -/
theorem vorzeit_nur_dienstgeber :
    zurechenbar ⟨⟨2010, 1, 1⟩, ⟨2020, 3, 1⟩, true, false⟩ ⟨2020, 3, 2⟩ = false := by decide

/-- Nicht-Leerheit: eine zurechenbare Vorzeit verlängert die Dauer und damit die Stufe. Ohne Vorzeit ergibt der 1. Jänner 2022 bis
1. Juni 2023 (17 Monate) einen Monat; mit einer Vorzeit ab 1. Jänner 2020 (Ende 1. Dezember 2021, Lücke 31 Tage) sind es 24 Monate
und damit zwei Monate.
@key 20000806/p27 -/
theorem vorzeit_verlaengert_stufe :
    kuendigungsfrist ⟨2022, 1, 1⟩ ⟨2023, 6, 1⟩ = .monate 1 ∧
    kuendigungsfrist (dauerBeginn ⟨2022, 1, 1⟩
        (some ⟨⟨2020, 1, 1⟩, ⟨2021, 12, 1⟩, true, true⟩)) ⟨2023, 6, 1⟩ = .monate 2 := by decide

/-- Wer nach zwei Jahren kündigt und nicht schriftlich, für den ist die Form nicht gewahrt.
@key 20000806/p26/abs1 -/
theorem formOk_nein_nach_zwei_jahren (beginn zugang : Datum) (grund : Bool)
    (hf : Datum.le fassungZweiJahre zugang = true) (hd : vollendet beginn zugang 24 = true) :
    formOk beginn zugang false grund = .nein := by
  unfold formOk beschraenkung fristMonate
  simp [hf, hd]

/-- Nicht-Leerheit: nach zwei Jahren schriftlich mit Grund ist `ja`, ohne Schriftform `nein`; vor zwei Jahren `offen`.
@key 20000806/p26/abs1 -/
theorem formOk_beispiele :
    formOk ⟨2020, 1, 1⟩ ⟨2024, 1, 1⟩ true true = .ja ∧
    formOk ⟨2020, 1, 1⟩ ⟨2024, 1, 1⟩ true false = .nein ∧
    formOk ⟨2020, 1, 1⟩ ⟨2020, 6, 1⟩ false false = .offen := by decide

/-- Die Fassung bis 2022: „ein Jahr“. Eine Kündigung nach 14 Monaten im Jahr 2022 war nach dem damaligen Wortlaut an Schriftform
und Grund gebunden (`nein` ohne Schriftform); nach dem geltenden Wortlaut, der zwei Jahre verlangt, wäre sie es noch nicht (`offen`).
@key 20000806/p26/abs1 -/
theorem formOk_fassung_ein_jahr :
    formOk ⟨2021, 6, 1⟩ ⟨2022, 8, 1⟩ false false = .nein ∧
    formOk ⟨2021, 6, 1⟩ ⟨2023, 5, 1⟩ false false = .offen := by decide

/-- Vor September 2012 ist die Fassung nicht gelesen: `offen`.
@key 20000806/p26/abs1 -/
theorem formOk_vor_2012 :
    formOk ⟨2000, 1, 1⟩ ⟨2010, 1, 1⟩ false false = .offen := by decide

/-- Das Ende der Frist nach der Fassung ab 1. August 2024: Ein Dienstverhältnis von weniger als sechs Monaten am Zugang Montag,
2. September 2024, hat eine Woche; das Ende ist die Grundlage `endeWochen` (Kalenderwoche, Lesart siehe dort).
@key 20000806/p27 -/
theorem kuendigungsende_beispiel :
    kuendigungsende ⟨2024, 8, 1⟩ ⟨2024, 9, 2⟩ none = some (AustrianLawLean.Grundlagen.Kuendigungstermin.endeWochen ⟨2024, 9, 2⟩ 1) := by
  decide

/-- Vor dem 1. August 2024 ist das Ende nicht gelesen: `none`.
@key 20000806/p27 -/
theorem kuendigungsende_vor_2024 :
    kuendigungsende ⟨2020, 1, 1⟩ ⟨2024, 7, 1⟩ none = none := by decide

/-- Nach einer Dauer von mindestens zwei Jahren beträgt die Frist mindestens einen Monat. Der Satz folgt aus den Stufen für jeden Zugangstag.
@key 20000806/p27 -/
theorem frist_nach_zwei_jahren_mindestens_monat (beginn zugang : Datum)
    (hd : vollendet beginn zugang 24 = true) :
    ∃ n, kuendigungsfrist beginn zugang = .monate n ∧ 1 ≤ n := by
  unfold kuendigungsfrist
  by_cases h180 : vollendet beginn zugang 180 = true
  · exact ⟨5, by simp [h180], by decide⟩
  · by_cases h120 : vollendet beginn zugang 120 = true
    · exact ⟨4, by simp [h180, h120], by decide⟩
    · by_cases h60 : vollendet beginn zugang 60 = true
      · exact ⟨3, by simp [h180, h120, h60], by decide⟩
      · exact ⟨2, by simp [h180, h120, h60, hd], by decide⟩

end AustrianLawLean.SbgMBG.Kuendigung
