import AustrianLawLean.Krankenanstalten.Kostenbeitrag
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Krankenanstaltenordnung 1999 (K-KAO): Aufenthaltskostenbeitrag und Beiträge je Verpflegstag (§ 57)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 10000292): § 57 (`LKT40012198`, seit 1. Jänner 2017).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Vorfassung (`LKT40010321`, 1. August 2015 bis 31. Dezember 2016)
ist nicht gelesen. Die Funktionen mit Stichtag (`…Am`) geben vor 2017 `keinBetragErfasst` aus; die Beträge sind Eingaben, für 2026 und 2027
liefert `satzKundgemacht` den kundgemachten Betrag.

Kundgemachte Jahresbeträge des Abs 1 (§ 57 Abs 3, RIS, CC BY 4.0, ohne konsolidierten Text):
*LGBl. Nr. 96/2025*: „beträgt ab 1. Jänner 2026 € 11,10 pro Verpflegstag“; *LGBl. Nr. 92/2026*: „beträgt ab 1. Jänner 2027
€ 11,50 pro Verpflegstag“. Für andere Jahre gibt `satzKundgemacht` `none` aus: Die Kundmachungen davor sind nicht gelesen, für
2028 ist noch nichts kundgemacht. Die 1,45 und 0,73 Euro der Abs 4 und 5 ändert Abs 3 nicht: Er erfasst nur Abs 1.

* **§ 57 Abs 1:** Von sozialversicherten Patienten der allgemeinen Gebührenklasse, deren Anstaltspflege „zur Gänze (ohne
  Selbstbehalt)“ durch Gebührenersätze oder durch Entgelte einer Körperschaft öffentlichen Rechts mit Krankenfürsorge für
  ihre Bediensteten getragen wird, ist „ein Aufenthaltskostenbeitrag in der Höhe von 3,63 Euro pro
  Verpflegstag einzuheben“. Die Höchstdauer ist „höchstens 28 Kalendertage in jedem Kalenderjahr“; der Aufnahme- und der
  Entlassungstag zählen mit.
* **§ 57 Abs 2:** Ausgenommen sind Personen, für die schon ein Kostenbeitrag nach anderen bundesgesetzlichen Regelungen
  geleistet wird, die Anstaltspflege bei Mutterschaft (im Krankheitsfall im Zusammenhang damit oder als Folge der
  Niederkunft), Personen, die nachweislich von der Rezeptgebühr befreit sind, und Organspende. Die Fälle sind hier eine
  einzige Tatsache (`ausgenommen`); der Aufrufer prüft, welcher zutrifft.
* **§ 57 Abs 4:** Zusätzlich ist „für jeden Verpflegstag, für den ein Aufenthaltskostenbeitrag eingehoben wird“ ein Beitrag
  von 1,45 Euro einzuheben. Er zählt dieselben Tage wie Abs 1 (die Höchstdauer des Abs 1 begrenzt ihn mit).
* **§ 57 Abs 5:** Von sozialversicherten Patienten der allgemeinen Gebührenklasse und von Patienten der Sonderklasse ist
  zusätzlich ein Beitrag von 0,73 Euro je Verpflegstag einzuheben, höchstens 28 Kalendertage je Kalenderjahr mit eigener
  Zählung. Im RIS-Text steht vor dem Betrag eine einzelne Ziffer 2, vermutlich ein beschädigtes Eurozeichen; gerechnet wird mit
  0,73 Euro. Wer nach Abs 2 ausgenommen ist, zahlt auch
  diesen Beitrag nicht.
* **§ 57 Abs 7:** Die Beiträge nach Abs 1, 4 und 5 sind für Personen, die das 18. Lebensjahr noch nicht vollendet haben,
  nicht einzuheben.

Eingabe je Jahr ist nur der Betrag des Abs 1: Er wird nach Abs 3 jährlich angepasst und kundgemacht (`satzKundgemacht` für 2026
und 2027); die Textfassung nennt nur den Ausgangsbetrag (`satzGesetz`). Die Beträge der Abs 4 und 5 sind in der Textfassung fest und werden nicht
angepasst.

## Geltungsbeginn

Die Fassung seit 1. Jänner 2017 (`LKT40012198`). Die Funktionen mit `…Am` geben für Stichtage vor 2017 `keinBetragErfasst`
aus; die anderen Funktionen sind nur für Jahre gedacht, für die der Aufrufer einen Betrag eingibt.

## Rechtsprechung

Gesucht im RIS: `judikatur "KAO Krnt 1999"` (Vwgh 48 Treffer, Lvwg 12 Treffer, nicht einzeln gelesen), `judikatur "KAO
Krnt 1999 § 57"` (Vwgh 2 Treffer, Lvwg 0 Treffer). Der Vwgh-Treffer mit „norms: §57 Abs5“ (VwGH 28. 5. 2019, Ro 2017/15/0040,
ECLI:AT:VWGH:2019:RO2017150040.J00) betrifft die KESt-Befreiung nach § 21 KStG und ist für diese Vorschrift nicht einschlägig.
Keine Entscheidung legt eine Lesart des § 57 fest; das Modell folgt dem Wortlaut.

## Lesarten

* **Abs 5 ohne Deckungsbedingung (Lesart):** Abs 5 verlangt nach dem Wortlaut „Von sozialversicherten Patienten der allgemeinen Gebührenklasse“, nicht die volle Deckung nach Abs 1. Wer nur teilweise gedeckt ist, zahlt also den Beitrag des Abs 5, aber
  nicht den des Abs 1. Gegenlesart: Abs 5 setzt eine Deckung voraus. Das Modell folgt dem Wortlaut.

## Befunde

* **Wer ausgenommen ist, zahlt keinen der drei Beiträge (`kaernten_ausgenommen_ohne_beitrag`).**
* **Ohne Deckung zur Gänze zahlt ein sozialversicherter Patient der allgemeinen Klasse nur den Beitrag des Abs 5
  (`kaernten_selbstbehalt_nur_fuenf`).** Bei drei Tagen sind das 2,19 Euro; der Aufenthaltskostenbeitrag und der Beitrag des
  Abs 4 fallen nicht an. Das folgt aus der Lesart oben.
* **Zwei getrennte Zähler: `vorher` für Abs 1 und Abs 4, `vorher5` für Abs 5 (`kaernten_hoechstdauer` und das Beispiel
  dazu).**

## Nicht modelliert

* § 57 Abs 3 (Berechnung der Anpassung nach dem Verbraucherpreisindex): Die Beträge kommen aus den Kundmachungen und werden
  nicht nachgerechnet.
* § 57 Abs 4 zweiter Satz (Einhebung für den Kärntner Gesundheitsfonds) und Abs 6 (Abführung nach §§ 14 und 15 K-GFG): Verwaltung,
  die Summe für den Patienten bleibt gleich.
* Überstellung (Abs 1 satz 4, Abs 5 satz 4): Der Tag der Überstellung gehört der übernehmenden Anstalt; der Aufrufer gibt die
  Tage dieser Anstalt ein.
* Die Gebührenarten der §§ 56, 58 und 62 bis 65 (LKF-Gebühren, Pflegegebühren, Sondergebühren, Tragung, Vorschreibung mit zwei
  Wochen Zahlungsfrist nach § 63 Abs 1, Rückstandsausweis nach § 64, Gebühren für ausländische Staatsangehörige nach § 65; nach § 65 Abs 2 treten durch Verordnung bei bestimmten fremden
  Staatsangehörigen die tatsächlichen Behandlungskosten an die Stelle der Aufenthaltskostenbeiträge).
* Die Vorfassung 1. August 2015 bis 31. Dezember 2016.
-/

-- Modultabelle: § 57 K-KAO (Aufenthaltskostenbeitrag je Verpflegstag: 11,10 Euro 2026, 11,50 Euro 2027, 1,45 und 0,73 Euro daneben) | `kaernten_ausgenommen_ohne_beitrag`, `kaernten_selbstbehalt_nur_fuenf`

namespace AustrianLawLean.KKAO.Aufenthaltskostenbeitrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten.Kostenbeitrag

/-- Der Ausgangsbetrag des Abs 1 in Cent je Verpflegstag, wie ihn die Textfassung nennt (3,63 Euro). Kein Jahresbetrag:
der Aufrufer gibt den kundgemachten Betrag je Jahr als `satz` ein. @key 10000292/p57/abs1/satz1 -/
def satzGesetz : Nat := 363

/-- Der nach § 57 Abs 3 kundgemachte Betrag des Abs 1 in Cent je Verpflegstag nach dem Kalenderjahr (*LGBl. Nr. 96/2025*
und *LGBl. Nr. 92/2026*). `none`: das Jahr ist nicht erfasst. -/
def satzKundgemacht (jahr : Nat) : Option Nat :=
  if jahr = 2026 then some 1110 else if jahr = 2027 then some 1150 else none

/-- § 57 Abs 4: 1,45 Euro je Verpflegstag, für den der Aufenthaltskostenbeitrag eingehoben wird (in der Textfassung fest).
@key 10000292/p57/abs4/satz1 -/
def satzAbs4 : Nat := 145

/-- § 57 Abs 5: 0,73 Euro je Verpflegstag (in der Textfassung fest, siehe Kopf zur Ziffer vor dem Betrag).
@key 10000292/p57/abs5/satz1 -/
def satzAbs5 : Nat := 73

/-- Die Tatsachen für einen Aufenthalt in einem Kalenderjahr. Jedes Feld ist eine Eingabe ohne Voreinstellung.
@key 10000292/p57/abs1/satz3 (Aufnahme- und Entlassungstag)
@key 10000292/p57/abs2 (Ausnahme, als Tatsache)
@key 10000292/p57/abs5/satz4 (Ausnahme auch für den Beitrag des Abs 5)
@nicht-modelliert 10000292/p57/abs5/satz5: Überstellung, der Aufrufer gibt die Tage der zählenden Anstalt ein.
@key 10000292/p57/abs7 (Minderjährige)
@nicht-modelliert 10000292/p57/abs1/satz4: Überstellung, der Aufrufer gibt die Tage der zählenden Anstalt ein.
@nicht-modelliert 10000292/p57/abs3: Anpassung nach dem Verbraucherpreisindex; nur als Eingabe je Jahr (`satz`).
@nicht-modelliert 10000292/p57/abs4/satz2: Einhebung für den Gesundheitsfonds, die Summe bleibt gleich.
@nicht-modelliert 10000292/p57/abs6: Abführung an den Kärntner Gesundheitsfonds (K-GFG), Verwaltung. -/
structure Tatsachen where
  /-- Verpflegstage dieser Anstalt in diesem Kalenderjahr, mit Aufnahme- und Entlassungstag. -/
  tage : Nat
  /-- Tage desselben Patienten im selben Kalenderjahr, für die schon ein Beitrag nach Abs 1 (und Abs 4) angefallen ist. -/
  vorher : Nat
  /-- Tage desselben Patienten im selben Kalenderjahr, für die schon ein Beitrag nach Abs 5 angefallen ist. -/
  vorher5 : Nat
  /-- Der Patient ist sozialversichert. -/
  sozialversichert : Bool
  /-- Der Patient liegt in der allgemeinen Gebührenklasse (sonst in der Sonderklasse). -/
  allgemeineKlasse : Bool
  /-- Die Anstaltspflege wird als Sachleistung zur Gänze (ohne Selbstbehalt) durch Gebührenersätze getragen, auch durch Entgelte einer Körperschaft öffentlichen Rechts mit Krankenfürsorge (Abs 1). -/
  zurGaenzeGetragen : Bool
  /-- Ein Ausnahmetatbestand nach Abs 2 liegt vor. -/
  ausgenommen : Bool
  /-- Der Patient hat am Verpflegstag das 18. Lebensjahr noch nicht vollendet. -/
  minderjaehrig : Bool

/-- Abs 1: sozialversichert, allgemeine Gebührenklasse und Anstaltspflege zur Gänze getragen. -/
def pflichtAbs1 (t : Tatsachen) : Bool :=
  t.sozialversichert && t.allgemeineKlasse && t.zurGaenzeGetragen

/-- Abs 5 erster Satz: sozialversicherte Patienten der allgemeinen Gebührenklasse oder Patienten der Sonderklasse,
ohne Deckungsbedingung (Lesart, siehe Kopf). -/
def pflichtAbs5 (t : Tatsachen) : Bool :=
  (t.sozialversichert && t.allgemeineKlasse) || !t.allgemeineKlasse

/-- Die Ausnahme nach Abs 2 als Wertung: eine Tatsache, also `ja` oder `nein`, nie `offen`. -/
def befreit (t : Tatsachen) : Wertung :=
  if t.ausgenommen then .ja else .nein

/-- Die Eingabe der Rechnung für einen Beitrag mit gegebener Pflicht und gegebener Zahl bereits gezählter Tage. -/
def jahresteil (t : Tatsachen) (pflicht : Bool) (vorher : Nat) : Jahresteil :=
  { tage := t.tage, vorher := vorher, pflichtig := pflicht, minderjaehrig := t.minderjaehrig, befreit := befreit t }

/-- § 57 Abs 1: der Aufenthaltskostenbeitrag, höchstens 28 Kalendertage je Kalenderjahr. `satz` ist der für das Jahr
kundgemachte Betrag in Cent (`none`: Jahr nicht erfasst). @key 10000292/p57/abs1/satz2 -/
def aufenthaltskostenbeitrag (satz : Option Nat) (t : Tatsachen) : Beitrag :=
  betrag satz 28 (jahresteil t (pflichtAbs1 t) t.vorher)

/-- § 57 Abs 4: 1,45 Euro je Tag, an dem der Aufenthaltskostenbeitrag eingehoben wird (dieselben Tage und Ausnahmen wie Abs 1). -/
def beitragAbs4 (t : Tatsachen) : Beitrag :=
  betrag (some satzAbs4) 28 (jahresteil t (pflichtAbs1 t) t.vorher)

/-- § 57 Abs 5: 0,73 Euro je Verpflegstag, höchstens 28 Kalendertage je Kalenderjahr, mit eigener Zählung `vorher5`.
@key 10000292/p57/abs5/satz2 @key 10000292/p57/abs5/satz3 -/
def beitragAbs5 (t : Tatsachen) : Beitrag :=
  betrag (some satzAbs5) 28 (jahresteil t (pflichtAbs5 t) t.vorher5)

/-- Die Fassung gilt seit 1. Jänner 2017; für einen Stichtag davor sagt das Modell nichts (`keinBetragErfasst`). -/
def inFassung (stichtag : AustrianLawLean.Grundlagen.Datum) : Bool := 2017 ≤ stichtag.jahr

/-- § 57 Abs 1 an einem Stichtag (Verpflegstag). -/
def aufenthaltskostenbeitragAm (stichtag : AustrianLawLean.Grundlagen.Datum) (satz : Option Nat) (t : Tatsachen) : Beitrag :=
  if inFassung stichtag then aufenthaltskostenbeitrag satz t else .keinBetragErfasst

/-- § 57 Abs 1 mit dem kundgemachten Betrag des Jahres des Verpflegstags. -/
def aufenthaltskostenbeitragKundgemacht (stichtag : AustrianLawLean.Grundlagen.Datum) (t : Tatsachen) : Beitrag :=
  aufenthaltskostenbeitrag (satzKundgemacht stichtag.jahr) t

/-- § 57 Abs 4 an einem Stichtag (Verpflegstag). -/
def beitragAbs4Am (stichtag : AustrianLawLean.Grundlagen.Datum) (t : Tatsachen) : Beitrag :=
  if inFassung stichtag then beitragAbs4 t else .keinBetragErfasst

/-- § 57 Abs 5 an einem Stichtag (Verpflegstag). -/
def beitragAbs5Am (stichtag : AustrianLawLean.Grundlagen.Datum) (t : Tatsachen) : Beitrag :=
  if inFassung stichtag then beitragAbs5 t else .keinBetragErfasst

/-- Wer nach Abs 2 ausgenommen ist, zahlt keinen der drei Beiträge (ausgewiesen: Folge der Definitionen). -/
theorem kaernten_ausgenommen_ohne_beitrag (s : Nat) (t : Tatsachen) (h : t.ausgenommen = true) :
    aufenthaltskostenbeitrag (some s) t = .cent 0 ∧ beitragAbs4 t = .cent 0 ∧ beitragAbs5 t = .cent 0 := by
  have hb : befreit t = .ja := by simp [befreit, h]
  unfold aufenthaltskostenbeitrag beitragAbs4 beitragAbs5 betrag
  simp only [jahresteil, hb]
  cases pflichtAbs1 t <;> cases pflichtAbs5 t <;> simp [zaehltage]

/-- Minderjährige zahlen keinen der drei Beiträge (Abs 7). -/
theorem kaernten_minderjaehrig_ohne_beitrag (s : Nat) (t : Tatsachen) (h : t.minderjaehrig = true) :
    aufenthaltskostenbeitrag (some s) t = .cent 0 ∧ beitragAbs4 t = .cent 0 ∧ beitragAbs5 t = .cent 0 := by
  unfold aufenthaltskostenbeitrag beitragAbs4 beitragAbs5 betrag
  simp only [jahresteil, h]
  cases pflichtAbs1 t <;> cases pflichtAbs5 t <;> simp

/-- Ohne Deckung zur Gänze (Selbstbehalt) gilt Abs 1 nicht und damit auch nicht Abs 4; der Beitrag des Abs 5 gilt nach der
Lesart im Kopf: drei Tage ergeben `3 · 73` Cent. -/
theorem kaernten_selbstbehalt_nur_fuenf (s : Nat) (t : Tatsachen) (h : t.zurGaenzeGetragen = false)
    (hs : t.sozialversichert = true) (ha : t.allgemeineKlasse = true) (hx : t.ausgenommen = false)
    (hm : t.minderjaehrig = false) (hv : t.vorher5 = 0) :
    aufenthaltskostenbeitrag (some s) t = .cent 0 ∧ beitragAbs4 t = .cent 0 ∧
      beitragAbs5 t = .cent (73 * min t.tage 28) := by
  have hp : pflichtAbs1 t = false := by simp [pflichtAbs1, h]
  have hq : pflichtAbs5 t = true := by simp [pflichtAbs5, hs, ha]
  have hb : befreit t = .nein := by simp [befreit, hx]
  refine ⟨?_, ?_, ?_⟩
  · unfold aufenthaltskostenbeitrag betrag
    simp [jahresteil, hp]
  · unfold beitragAbs4 betrag
    simp [jahresteil, hp]
  · unfold beitragAbs5
    have := betrag_ohne_ausnahme satzAbs5 28 (jahresteil t (pflichtAbs5 t) t.vorher5) (by simp [jahresteil, hq])
      (by simp [jahresteil, hm]) (by simp [jahresteil, hb])
    rw [this]
    simp [jahresteil, zaehltage, satzAbs5, hv]

/-- Die Höchstdauer gilt je Beitrag mit getrennter Zählung: sind 28 Tage für Abs 1 und 28 Tage für Abs 5 erreicht, zählt
weder der Aufenthaltskostenbeitrag noch der Beitrag des Abs 5 einen weiteren Tag. -/
theorem kaernten_hoechstdauer (s : Nat) (t : Tatsachen) (h1 : t.vorher = 28) (h5 : t.vorher5 = 28) :
    aufenthaltskostenbeitrag (some s) t = .cent 0 ∧ beitragAbs5 t = .cent 0 := by
  constructor
  · unfold aufenthaltskostenbeitrag betrag
    cases pflichtAbs1 t <;> simp [jahresteil, zaehltage, h1]
  · unfold beitragAbs5 betrag
    cases pflichtAbs5 t <;> simp [jahresteil, zaehltage, h5]

/-- Ein Jahr ohne kundgemachten Betrag ergibt `keinBetragErfasst`, auch wenn keine Ausnahme vorliegt (ausgewiesen: Definition). -/
theorem kaernten_ohne_betrag_nicht_erfasst (t : Tatsachen) : aufenthaltskostenbeitrag none t = .keinBetragErfasst := by
  simp [aufenthaltskostenbeitrag, betrag]

/-! Anwendungen: Beispiele mit Zahlen aus dem Text. -/

/-- Muster: sozialversichert, allgemeine Klasse, zur Gänze getragen, nicht ausgenommen, volljährig. -/
def musterSvAllgemein (tage vorher : Nat) : Tatsachen :=
  { tage := tage, vorher := vorher, vorher5 := 0, sozialversichert := true, allgemeineKlasse := true,
    zurGaenzeGetragen := true, ausgenommen := false, minderjaehrig := false }

/-- Vor der Fassung 2017 (Stichtag 31. Dezember 2016) entsteht kein Betrag; ab 1. Jänner 2017 gilt die Rechnung. -/
example : aufenthaltskostenbeitragAm { jahr := 2016, monat := 12, tag := 31 } (some satzGesetz) (musterSvAllgemein 5 0) = .keinBetragErfasst := by decide
example : aufenthaltskostenbeitragAm { jahr := 2017, monat := 1, tag := 1 } (some satzGesetz) (musterSvAllgemein 5 0) = .cent 1815 := by decide

/-- Zehn Tage, nichts vorher, Ausgangsbetrag: 10 × 3,63 Euro = 36,30 Euro. -/
example : aufenthaltskostenbeitrag (some satzGesetz) (musterSvAllgemein 10 0) = .cent 3630 := by decide

/-- Zwanzig Tage, davon zehn schon im Kalenderjahr: nur 18 Tage zählen (Höchstdauer 28). -/
example : aufenthaltskostenbeitrag (some satzGesetz) (musterSvAllgemein 20 10) = .cent (363 * 18) := by decide

/-- Abs 4 folgt den Tagen des Aufenthaltskostenbeitrags: 10 Tage zu 1,45 Euro = 14,50 Euro. -/
example : beitragAbs4 (musterSvAllgemein 10 0) = .cent 1450 := by decide

/-- Abs 5 hat eigene Zählung: 30 Tage zählen 28 × 0,73 Euro. -/
example : beitragAbs5 (musterSvAllgemein 30 0) = .cent (73 * 28) := by decide

/-- Selbstbehalt, drei Tage: nur 0,73 Euro je Tag, also 2,19 Euro. -/
example : beitragAbs5 { musterSvAllgemein 3 0 with zurGaenzeGetragen := false } = .cent 219 := by decide
example : aufenthaltskostenbeitrag (some satzGesetz) { musterSvAllgemein 3 0 with zurGaenzeGetragen := false } = .cent 0 := by decide

/-- Eine Ausnahme nach Abs 2 nimmt alle drei Beiträge weg, auch wenn die Höchstdauer frei ist. -/
example : aufenthaltskostenbeitrag (some satzGesetz) { musterSvAllgemein 5 0 with ausgenommen := true } = .cent 0 := by decide

/-- Minderjährige (Abs 7): kein Beitrag, auch in der Sonderklasse. -/
example : beitragAbs5 { musterSvAllgemein 5 0 with minderjaehrig := true, allgemeineKlasse := false } = .cent 0 := by decide

/-- Getrennte Zähler: nach 28 Tagen für Abs 1 zählt Abs 5 mit `vorher5 = 0` weiter (5 × 0,73 Euro). -/
example : aufenthaltskostenbeitrag (some 363) (musterSvAllgemein 5 28) = .cent 0 ∧
    beitragAbs5 (musterSvAllgemein 5 28) = .cent 365 := by decide

/-- Kundgemachte Beträge: 2026 11,10 Euro, 2027 11,50 Euro je Verpflegstag; 2025 und 2028 ist nichts erfasst. -/
theorem kaernten_jahresbetraege :
    satzKundgemacht 2025 = none ∧ satzKundgemacht 2026 = some 1110 ∧ satzKundgemacht 2027 = some 1150 ∧
      satzKundgemacht 2028 = none := by decide

/-- 2027: fünf Tage kosten 57,50 Euro, dazu 7,25 und 3,65 Euro (zusammen 68,40 Euro). -/
theorem kaernten_fuenf_tage_2027 :
    aufenthaltskostenbeitragKundgemacht { jahr := 2027, monat := 1, tag := 1 } (musterSvAllgemein 5 0) = .cent 5750 ∧
      beitragAbs4 (musterSvAllgemein 5 0) = .cent 725 ∧ beitragAbs5 (musterSvAllgemein 5 0) = .cent 365 := by decide

/-- Der letzte Tag 2026 rechnet mit 11,10 Euro; 2028 gibt es keinen Betrag. -/
example : aufenthaltskostenbeitragKundgemacht { jahr := 2026, monat := 12, tag := 31 } (musterSvAllgemein 5 0) = .cent 5550 ∧
    aufenthaltskostenbeitragKundgemacht { jahr := 2028, monat := 1, tag := 1 } (musterSvAllgemein 5 0) = .keinBetragErfasst := by
  decide

/-- Grenzen der Zählung und der Pflicht: 28 Tage für den Beitrag nach Abs 4; Abs 5 erfasst in der allgemeinen Klasse nur
Sozialversicherte, in der Sonderklasse alle; Abs 4 und Abs 5 rechnen an ihrem Stichtag verschieden. -/
theorem kaernten_grenzen_abs4_abs5 :
    beitragAbs4 (musterSvAllgemein 30 0) = .cent (145 * 28) ∧
    beitragAbs5 { musterSvAllgemein 3 0 with sozialversichert := false } = .cent 0 ∧
    beitragAbs5 { musterSvAllgemein 3 0 with sozialversichert := false, allgemeineKlasse := false } = .cent 219 ∧
    beitragAbs4Am ⟨2027, 1, 1⟩ (musterSvAllgemein 3 0) = .cent 435 ∧
    beitragAbs5Am ⟨2027, 1, 1⟩ (musterSvAllgemein 3 0) = .cent 219 ∧
    beitragAbs4Am ⟨2016, 12, 31⟩ (musterSvAllgemein 3 0) = .keinBetragErfasst ∧
    beitragAbs5Am ⟨2016, 12, 31⟩ (musterSvAllgemein 3 0) = .keinBetragErfasst := by decide

end AustrianLawLean.KKAO.Aufenthaltskostenbeitrag
