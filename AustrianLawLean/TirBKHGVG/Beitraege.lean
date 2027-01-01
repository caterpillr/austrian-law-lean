import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Bezirkskrankenhäuser-Gemeindeverbände-Gesetz: Verbandsbeiträge und Aufwandsentschädigung (§§ 11, 18 BKH-GVG)

Fassung: § 11 (`LTI40043467`), § 18 (`LTI40050150`). Gesetzesnummer `20000095` (Tirol).

Quelle: RIS, Gesamtfassung des Bezirkskrankenhäuser-Gemeindeverbände-Gesetzes (Tirol, Gesetzesnummer 20000095), abgerufen am 1. Januar 2027, Geltung am 2. Januar 2027. § 11 steht in dieser Fassung seit 11. Dezember 2019, § 18 seit 29. Dezember 2023.

Wörtlich (Auszüge aus der Fassung):

§ 11: „Zur Deckung der gesamten durch Einzahlungen nicht gedeckten Auszahlungen des Gemeindeverbandes haben die verbandsangehörigen Gemeinden im Verhältnis ihrer Finanzkraft nach § 21 Abs. 5 des Tiroler Mindestsicherungsgesetzes, LGBl. Nr. 99/2010, in der jeweils geltenden Fassung Beiträge zu leisten, sofern nicht zwischen den verbandsangehörigen Gemeinden eine abweichende Vereinbarung getroffen wird (Verbandsbeiträge).“

§ 18 Abs 2 Satz 1: „in der Höhe von höchstens 50 v. H. des nach dem Gemeindebeamtengesetz 2022 in der jeweils geltenden Fassung gebührenden Gehalts eines Gemeindebeamten der Verwendungsgruppe A, Dienstklasse VII, Gehaltsstufe 7, einschließlich der Teuerungszulage.“

## Rechtsprechung

Nicht abgefragt für die einzelnen Bestimmungen. Die Suche nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz (Abruf 1. Januar 2027).

## Spannungen

Keine belegte Spannung.

## Befunde

* **Ein Beitrag, der nicht genau aufgeht, bleibt ohne Betrag (`beitragAnteil`):** Das Gesetz nennt keine Rundungsregel. Die Funktion gibt deshalb nur einen Betrag aus, wenn der Anteil ohne Rest aufgeht; sonst steht dort „kein Betrag“.
* **Die Obergrenze der Aufwandsentschädigung ist ganze Cent, nicht ein Bruchteil (`hoechstbetrag_iff_doppelt`):** Bei einem Gehalt von 300,01 Euro liegt die Grenze bei 150,00 Euro; 150,01 Euro überschreiten die Grenze.

## Annahmen

* Beitragseingaben (ungedeckte Auszahlungen, Finanzkraft der Gemeinde, Summe der Finanzkräfte) sind in derselben Einheit (Cent) einzugeben. Die Finanzkraft nach § 21 Abs 5 des Tiroler Mindestsicherungsgesetzes ist eine Eingabe; das Modell rechnet sie nicht aus.
* Eine abweichende Vereinbarung zwischen den Gemeinden (§ 11 Satz 1 am Ende) ist eine Tatsache und hebt die Berechnung nach dem Gesetz auf; dann gibt es keinen Betrag nach § 11.
* `hoechstbetragEingehalten` heißt so, weil die Angemessenheit nicht geprüft wird; ein Betrag unter der Grenze ist nicht schon angemessen.
* Das Gehalt nach dem Gemeindebeamtengesetz 2022 (einschließlich Teuerungszulage) ist eine Eingabe in Cent für den Stichtag der Zahlung.

## Geltungsbeginn

§ 11 gilt in der Fassung seit 11. Dezember 2019, § 18 in der Fassung seit 29. Dezember 2023. Für frühere Fassungen gibt es keine Aussage.

## Nicht modelliert

* @nicht-modelliert 20000095/p11/t1/satz2: Umfang des Verbandsbeitrages; Begriffe, keine Rechnung.
* @nicht-modelliert 20000095/p11/t1/satz3: Liquidität und Finanzierung der Investitionen; keine Rechnung.
* @nicht-modelliert 20000095/p18/abs1: Ersatz der Barauslagen und Sitzungsgeld; Höhe nach dem Zeitaufwand, vom Ausschuss festzusetzen.
* @nicht-modelliert 20000095/p18/abs2/satz2: Verweis auf den Abschnitt II des Gemeinde-Bezügegesetzes; verweist nur, nicht gerechnet.
* Angemessenheit der Aufwandsentschädigung nach „dem besonderen Maß der Verantwortung und dem besonderen Zeit- und Arbeitsaufwand“ (§ 18 Abs 2 Satz 1): nicht gerechnet. `hoechstbetragEingehalten` prüft nur den Höchstbetrag, nicht die Angemessenheit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 18 BKH-GVG (Verbandsbeiträge, Aufwandsentschädigung des Obmannes) | `beitragAnteil`, `hoechstbetrag_iff_doppelt`

set_option autoImplicit false

namespace AustrianLawLean.TirBKHGVG.Beitraege

open AustrianLawLean.Grundlagen (Datum)

/-- Verbandsbeitrag einer Gemeinde (§ 11 Satz 1), in Cent. `gesamt` sind die nicht gedeckten Auszahlungen, `finanzkraft` die Finanzkraft dieser Gemeinde, `summe` die Summe der Finanzkräfte aller Gemeinden. Ein Betrag nur, wenn der Anteil ohne Rest aufgeht (das Gesetz rundet nicht); bei abweichender Vereinbarung, Summe null oder einer Finanzkraft über der Summe gibt es keinen Betrag nach § 11.
    @key 20000095/p11/t1/satz1 -/
def beitragAnteil (gesamt finanzkraft summe : Nat) (vereinbarungAbweichend : Bool) : Option Nat :=
  if vereinbarungAbweichend then none
  else if summe = 0 then none
  else if summe < finanzkraft then none
  else if (gesamt * finanzkraft) % summe = 0 then some (gesamt * finanzkraft / summe)
  else none

/-- Höchstbetrag der Aufwandsentschädigung des Obmannes in Cent (§ 18 Abs 2 Satz 1): 50 Prozent des Gehalts, auf ganze Cent abgerundet.
    @key 20000095/p18/abs2/satz1 -/
def obergrenzeAufwandsentschaedigung (gehaltCent : Nat) : Nat := gehaltCent / 2

/-- Der monatliche Betrag übersteigt den Höchstbetrag nicht (§ 18 Abs 2 Satz 1). Die Angemessenheit prüft das nicht. -/
def hoechstbetragEingehalten (betragCent gehaltCent : Nat) : Bool :=
  decide (betragCent ≤ obergrenzeAufwandsentschaedigung gehaltCent)

/-- Die Obergrenze in ganzen Cent: ein Betrag hält sie genau dann ein, wenn seine Verdoppelung das Gehalt nicht übersteigt. -/
theorem hoechstbetrag_iff_doppelt (b g : Nat) :
    hoechstbetragEingehalten b g = true ↔ 2 * b ≤ g := by
  unfold hoechstbetragEingehalten obergrenzeAufwandsentschaedigung
  simp only [decide_eq_true_eq]
  omega

/-- Einhaltung des Höchstbetrags zu einem Stichtag (§ 18 in der Fassung seit 29. Dezember 2023): vor diesem Tag `none` (offen), sonst wie `hoechstbetragEingehalten`. -/
def hoechstbetragEingehaltenAm (stichtag : Datum) (betragCent gehaltCent : Nat) : Option Bool :=
  if Datum.le ⟨2023, 12, 29⟩ stichtag then some (hoechstbetragEingehalten betragCent gehaltCent) else none

example : hoechstbetragEingehaltenAm ⟨2023, 12, 28⟩ 15000 30001 = none := by decide
example : hoechstbetragEingehaltenAm ⟨2024, 1, 1⟩ 15001 30001 = some false := by decide

example : beitragAnteil 90000 100 300 false = some 30000 := by decide
example : beitragAnteil 100000 1 3 false = none := by decide
example : beitragAnteil 90000 100 300 true = none := by decide
example : beitragAnteil 90000 100 0 false = none := by decide
example : beitragAnteil 90000 300 100 false = none := by decide

/-- Beispiel: bei einem Gehalt von 300,01 Euro liegt die Grenze bei 150,00 Euro. -/
example : hoechstbetragEingehalten 15000 30001 = true ∧ hoechstbetragEingehalten 15001 30001 = false := by
  decide

end AustrianLawLean.TirBKHGVG.Beitraege
