import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Privatzimmervermietungsgesetz: Voraussetzungen, Untersagung, Löschfrist und Strafe (§ 2 bis § 5, § 8)

Keine Rechtsauskunft. Siehe README.

Gesetz: Privatzimmervermietungsgesetz (Tirol), Gesetzesnummer 10000017, Landesrecht Tirol. Geltend am 1. Jänner 2027.
Fassung: Gesetzesnummer 10000017, § 2 (`LTI40046109`, seit 1. 9. 2021), § 3 (`LTI12000329`, seit 1. 11. 1959), § 4 (`LTI40046110`, seit 1. 9. 2021),
§ 5 (`LTI40034878`, seit 1. 1. 2014), § 7 (`LTI40046112`, seit 1. 9. 2021), § 8 (`LTI40046113`, seit 1. 9. 2021).
Ältere Fassungen, verglichen: § 2 (`LTI12000328`, 1959 bis 31. 8. 2021: lit a „Bestandteile der Wohnung des Vermieters“, lit d „durch die Beherbergung von Fremden darf die Unterbringung der zum Haushalt des Vermieters gehörenden Personen in gesundheitlicher und sittlicher Hinsicht nicht beeinträchtigt werden“); § 8 (`LTI12000334`, 1959 bis 30. 3. 2017: Geld bis zu S 3000,-, im Uneinbringlichkeitsfall Arrest bis zu zwei Wochen;
`LTI40039692`, 31. 3. 2017 bis 31. 8. 2021: Geldstrafe bis zu 300,- Euro, kein Versuch).

Zitate (RIS, CC BY 4.0):
* **§ 2 Abs 1 Eingangssatz:** „Die Beherbergung von Gästen im Sinn des § 1 darf nur unter folgenden Voraussetzungen ausgeübt werden:“
* **§ 2 Abs 1 lit a:** „Die zu vermietenden Wohnungen bzw. sonstigen Wohnräume müssen zum gemeinsamen Hausstand des Vermieters gehören.
  Das ist jedenfalls dann der Fall, wenn die Gäste im Rahmen des Wohnungsverbandes des Vermieters in demselben Haus aufgenommen
  werden.“
* **§ 2 Abs 1 lit b:** „Die Zahl der für die Beherbergung von Gästen bereitgestellten Betten darf insgesamt zehn nicht überschreiten.“
* **§ 2 Abs 1 lit c** (Auszug): „… dürfen nur durch die gewöhnlichen Mitglieder des Hausstandes des Vermieters besorgt werden.“
* **§ 2 Abs 2:** „Die zu vermietenden Wohnungen bzw. sonstigen Wohnräume müssen den bau-, feuer- und sanitätspolizeilichen Vorschriften
  entsprechen und nach den örtlichen Verhältnissen für die Beherbergung von Gästen geeignet sein.“
* **§ 3:** „Der Vermieter und die zu seinem Haushalt gehörenden Personen müssen die für die Beherbergung von Fremden erforderliche Verläßlichkeit besitzen.“
* **§ 4 Abs 1:** „Der Vermieter hat die beabsichtigte Vermietung dem Bürgermeister schriftlich anzuzeigen, der die Anzeige zu bestätigen hat.“
* **§ 5 Abs 1:** „Liegen die Voraussetzungen nach den §§ 2 und 3 nicht vor, hat der Bürgermeister dem Vermieter bis zur Behebung des Mangels
  die Privatzimmervermietung mit Bescheid zu untersagen.“
* **§ 8 Abs 1:** „… die Zimmer trotz einer bescheidmäßigen Untersagung nach § 5 vermietet, begeht eine Verwaltungsübertretung und ist von der
  Bezirksverwaltungsbehörde mit Geldstrafe bis zu 600,- Euro, zu bestrafen.“
* **§ 8 Abs 2 (Fassung 2021):** „Der Versuch ist strafbar.“ (In der Fassung 2017 bis 2021 fehlt dieser Satz, `LTI40039692`.)
* **§ 7 Abs 4:** „Daten nach Abs. 2 sind längstens dreißig Jahre nach der letzten inhaltlichen Bearbeitung zu löschen“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage ‚PrivatzimmervermietungsG Tir 1959‘: VwGH 13 Treffer, LVwG 15 Treffer (Stand 1. Jänner 2027). Zu § 2 Abs 1 lit a:

* **VwGH Ra 2023/06/0095 (L01, 29. 6. 2023, ECLI:AT:VWGH:2023:RA2023060095.L01):** »genügt es nicht, wenn sich die vermietete Wohnung in demselben Haus wie die Wohnung des Vermieters befindet, sondern es müssen darüber hinaus die Gäste im Rahmen des Wohnungsverbandes des Vermieters aufgenommen werden.« Der Rechtssatz zitiert den heutigen Wortlaut (Wohnungsverband, in demselben Haus) und stammt aus einer
  Entscheidung nach dem 1. 9. 2021. Das Modell folgt ihm: dasselbe Haus allein reicht nicht; `gemeinsamerHausstand` ist eine Wertung
  (Pflichteingabe).
* **VwGH Ra 2025/06/0157 (21. 7. 2025, ECLI:AT:VWGH:2025:RA2025060157.L01):** Bei Abwesenheit des Vermieters im Zeitraum der Vermietung
  und fehlender Haushaltsführung »nicht vom Vorliegen eines Wohnungsverbandes des Vermieters, in dessen Rahmen die Gäste hätten aufgenommen werden können, ausgegangen werden kann«. Die Entscheidung wendet denselben
  lit a an und verweist auf Ra 2023/06/0095. Sie ist Auslegung, kein Satz über eine Zahl; eine Abwesenheit verschiebt die Wertung auf `nein`
  nur bei feststehenden Tatsachen (im Modell als Eingabe, nicht berechnet).
* **VwGH 97/06/0078 (20. 5. 1998, ECLI:AT:VWGH:1998:1997060078.X01):** Es genügt nicht, dass die Räume Teil einer von mehreren Wohnungen
  sind; der Vermieter muss ‚tatsächlich wohnen‘. Dieser Satz betrifft die frühere Fassung („Bestandteile der Wohnung“) und gilt für die
  heutige nur als Analogie.

Die beiden Entscheidungen von 2023 und 2025 wenden den heutigen Wortlaut an; die Sätze aus 1998 gelten für die heutige Fassung nur als
Analogie. Nicht einzeln gelesen: weitere VwGH-Treffer (Ra 2024/06/0127, Ra 2025/04/0001, 99/06/0145, 98/06/0156) und die Lvwg-Treffer.

## Geltungsbeginn

Das Gesetz gilt seit 1. November 1959 (§ 9). Für einen Beurteilungstag vor dem 1. September 2021 gibt `stehtNichtEntgegenMitStichtag`
`none` aus, weil lit a und lit d der früheren Fassung anders lauteten (eigene Wertung nötig, nicht modelliert). Die Strafe
`hoechststrafeEuro` gibt für Taten vor dem 31. März 2017 `none` aus (Schilling und Arrest), und für Taten vom 31. März 2017 bis
31. August 2021 300 Euro, ab 1. September 2021 600 Euro.

## Annahmen

* **Notwendige Voraussetzungen (Lesart):** „darf nur unter folgenden Voraussetzungen ausgeübt werden“ nennt notwendige Bedingungen.
  Erfüllt sind sie alle, gibt `ja` nur, dass dieser Teil des Gesetzes nicht entgegensteht; ob die Vermietung zulässig ist, folgt aus dem
  Gesamtbild der Gemeinde (Anzeige, Untersagung, anderes Recht). Das Ergebnis heißt daher `stehtNichtEntgegen`.
* **Untersagung (§ 5):** Liegt ein Bescheid vor, steht die Vermietung entgegen, bis der Mangel behoben ist (`nein`).
* **Betten (lit b):** Die Zahl der bereitgestellten Betten ist eine ganze Zahl; zehn Betten sind noch zulässig.
* **Hausstand (lit c):** Die Frage, wer die Dienste besorgt, ist eine Tatsache (Pflichtfeld).
* **Verläßlichkeit (§ 3):** Wertung (Pflichteingabe); das Modell entscheidet sie nicht.

## Nicht modelliert

* § 1 (Geltungsbereich, Gast im Sinn des Gesetzes, häusliche Nebenbeschäftigung nach § 2 Abs 1 Z 9 GewO 1994): Vorfrage der Anwendung.
* § 2 Abs 1 lit c (übrige Dienstleistungen): nur der Satz über die Besorgung durch den Hausstand ist eingegeben.
* § 2 Abs 2 (bau-, feuer- und sanitätspolizeiliche Vorschriften): Wertung, eingegeben, nicht geprüft.
* § 4 Abs 2 bis 4 (Inhalt der Anzeige, Besichtigung, neue Anzeige bei wesentlicher Änderung): Verfahren ohne Rechenfrist.
* § 6 (Ankündigung über Internetportale): Befugnis, keine Pflicht.
* § 7 Abs 1 bis 3, 5, 6 (Datenschutz und Übermittlung): Die Löschfrist des Abs 4 steht unten als eigene Funktion.
* § 2 Abs 1 lit a und lit d vor dem 1. 9. 2021: keine Wertung der früheren Fassung.
* § 8 Abs 1 im Einzelnen: seit 2021 nur die nicht oder verspätet erstattete Anzeige (§ 4) und das Vermieten trotz Untersagung (§ 5); 2017 bis 2021
  jede Zuwiderhandlung gegen das Gesetz, soweit nicht gewerberechtliche Übertretungen vorliegen; vor 2017 Schilling und Arrest. Das Modell
  rechnet nur den Betrag; wer nicht anzeigt, wird im Modell nicht als strafbar gezählt.

## Befunde

* **Mehr als zehn Betten schließen die Vermietung aus (`mehr_als_zehn_betten_nein`):** Ab dem elften Bett ist das Ergebnis `nein`, auch wenn
  alles andere erfüllt ist. Zehn Betten sind zulässig.
* **Eine Untersagung nach § 5 schlägt alles andere (`untersagt_verhindert`):** Der Bescheid macht die Vermietung `nein`, gleich
  welche Wertungen sonst gelten.
* **Die Strafe von 600 Euro gilt erst seit dem 1. September 2021 (`strafe_seit_2021`):** Davor 300 Euro (31. 3. 2017 bis 31. 8. 2021) oder
  Schilling (vor 2017). Der Versuch ist nach der Fassung 2021 strafbar (§ 8 Abs 2); in der Fassung 2017 bis 2021 fehlt er (nicht gerechnet).
* **Die Löschfrist ist eine Obergrenze (`loeschung_spaetestens_beispiel`):** Die Daten sind längstens dreißig Jahre nach der letzten Bearbeitung zu
  löschen; das Datum ist der Tag, der dreißig Jahre später liegt.

## Beispiele
-/
-- Modultabelle: §§ 2 bis 5, 7, 8 Tiroler Privatzimmervermietungsgesetz (Voraussetzungen, Untersagung, Strafrahmen, Löschfrist) | `mehr_als_zehn_betten_nein`, `untersagt_verhindert`

namespace AustrianLawLean.TirPVG.Vermietung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Tatsachen und Wertungen einer beabsichtigten Vermietung (§ 2 bis § 5). Tatsachen sind Pflichtfelder ohne Voreinstellung. -/
structure Vermietung where
  /-- § 2 Abs 1 lit a (Fassung seit 2021): die Räume gehören zum gemeinsamen Hausstand des Vermieters. Das ist jedenfalls der Fall, wenn die
      Gäste im Rahmen seines Wohnungsverbandes in demselben Haus aufgenommen werden; dasselbe Haus allein reicht nicht (VwGH
      Ra 2023/06/0095). -/
  gemeinsamerHausstand : Wertung
  /-- § 2 Abs 1 lit b: Zahl der für Gäste bereitgestellten Betten. -/
  betten : Nat
  /-- § 2 Abs 1 lit c: die Dienste werden nur durch die gewöhnlichen Mitglieder des Hausstands besorgt. -/
  dienstleistungenDurchHausstand : Bool
  /-- § 2 Abs 2: bau-, feuer- und sanitätspolizeilich und örtlich geeignet. -/
  bauLichGeeignet : Wertung
  /-- § 3: die erforderliche Verläßlichkeit des Vermieters und seines Haushalts. -/
  verlaesslich : Wertung
  /-- § 5 Abs 1: ein Bescheid untersagt die Vermietung (bis zur Behebung des Mangels). -/
  untersagt : Bool

/-- **§ 2 Abs 1 und 2, § 3 (Ergebnis):** `nein`, wenn ein Bescheid untersagt (§ 5) oder mehr als zehn Betten bereitgestellt sind; sonst die
    Verbindung der Voraussetzungen mit Kleene-Logik. Ein feststehendes Erfordernis schlägt eine offene Wertung, und `ja` heißt nur, dass
    dieser Teil des Gesetzes nicht entgegensteht (Annahme). -/
def stehtNichtEntgegen (v : Vermietung) : Wertung :=
  if v.untersagt then nein
  else und (ofBool (decide (v.betten ≤ 10)))
    (und v.gemeinsamerHausstand (und (ofBool v.dienstleistungenDurchHausstand) (und v.bauLichGeeignet v.verlaesslich)))

/-- **Vor dem 1. September 2021 keine Antwort (Stichtag):** Die frühere Fassung von § 2 lit a und lit d ist nicht modelliert, daher
    `none` für einen Beurteilungstag davor. -/
def stehtNichtEntgegenMitStichtag (stichtag : Datum) (v : Vermietung) : Option Wertung :=
  if Datum.lt stichtag ⟨2021, 9, 1⟩ then none else some (stehtNichtEntgegen v)

/-- **§ 8 Abs 1 und 2 (Strafrahmen):** Geldstrafe für Taten ab 31. März 2017 (300 Euro, Fassung 2017 bis 2021) und ab 1. September 2021
    (600 Euro); davor `none`. -/
def hoechststrafeEuro (tat : Datum) : Option Nat :=
  if Datum.lt tat ⟨2017, 3, 31⟩ then none
  else if Datum.lt tat ⟨2021, 9, 1⟩ then some 300
  else some 600

/-- **§ 7 Abs 4 (Löschfrist):** Die Daten sind spätestens am Tag zu löschen, der dreißig Jahre nach der letzten inhaltlichen
    Bearbeitung liegt (`plusJahre`; für den 29. Februar nach dem Kalender des Datumsmoduls). -/
def loeschung_spaetestens (letzteBearbeitung : Datum) : Datum :=
  Datum.plusJahre letzteBearbeitung 30

/-! ## Sätze -/

/-- **Mehr als zehn Betten schließt aus (§ 2 Abs 1 lit b):** Ab dem elften Bett ist das Ergebnis `nein`, gleich welche Wertungen sonst gelten. -/
theorem mehr_als_zehn_betten_nein (v : Vermietung) (h : 10 < v.betten) : stehtNichtEntgegen v = nein := by
  have h' : decide (v.betten ≤ 10) = false := decide_eq_false (by omega)
  unfold stehtNichtEntgegen
  cases v.untersagt <;> simp [h', ofBool, und]

/-- **Untersagung verhindert (§ 5 Abs 1):** Liegt ein Bescheid vor, ist das Ergebnis `nein`. -/
theorem untersagt_verhindert (v : Vermietung) (h : v.untersagt = true) : stehtNichtEntgegen v = nein := by
  unfold stehtNichtEntgegen
  simp [h]

/-- **Strafe seit 2021 (§ 8 Abs 1):** Für eine Tat am 1. September 2021 gilt 600 Euro, am 31. August 2021 300 Euro; für den 30. März 2017 ist kein Euro-Betrag gerechnet. -/
theorem strafe_seit_2021 :
    hoechststrafeEuro ⟨2021, 9, 1⟩ = some 600 ∧ hoechststrafeEuro ⟨2021, 8, 31⟩ = some 300 ∧
    hoechststrafeEuro ⟨2017, 3, 30⟩ = none := by
  decide

/-- **Löschfrist (§ 7 Abs 4):** Dreißig Jahre nach dem 1. März 1995 ist der 1. März 2025. -/
theorem loeschung_spaetestens_beispiel : loeschung_spaetestens ⟨1995, 3, 1⟩ = ⟨2025, 3, 1⟩ := by decide

/-! ## Beispiele

Jede Grenze wird an beiden Seiten gezeigt: zehn Betten sind zulässig, das elfte nicht. -/

/-- Eine Vermietung mit allen Voraussetzungen erfüllt und vier Betten. -/
def beispielVermietung : Vermietung :=
  { gemeinsamerHausstand := ja, betten := 4, dienstleistungenDurchHausstand := true, bauLichGeeignet := ja,
    verlaesslich := ja, untersagt := false }

example : stehtNichtEntgegen beispielVermietung = ja := by decide

example : stehtNichtEntgegen { beispielVermietung with betten := 10 } = ja := by decide

example : stehtNichtEntgegen { beispielVermietung with betten := 11 } = nein := by decide

/-- Die Wertung zum Wohnungsverband bleibt offen, wenn nichts anderes feststeht. -/
example : stehtNichtEntgegen { beispielVermietung with gemeinsamerHausstand := offen } = offen := by decide

/-- Eine Untersagung macht die Vermietung auch dann `nein`, wenn der Wohnungsverband offen ist. -/
example : stehtNichtEntgegen { beispielVermietung with gemeinsamerHausstand := offen, untersagt := true } = nein := by decide

/-- Vor dem 1. September 2021 gibt es keine Antwort, danach schon. -/
example : stehtNichtEntgegenMitStichtag ⟨2021, 8, 31⟩ beispielVermietung = none := by decide

example : stehtNichtEntgegenMitStichtag ⟨2021, 9, 1⟩ beispielVermietung = some ja := by decide

/-- Die Strafe von 300 Euro gilt ab dem 31. März 2017, am 30. März 2017 noch nicht (Grenzfall). -/
example : hoechststrafeEuro ⟨2017, 3, 31⟩ = some 300 ∧ hoechststrafeEuro ⟨2017, 3, 30⟩ = none := by decide

end AustrianLawLean.TirPVG.Vermietung
