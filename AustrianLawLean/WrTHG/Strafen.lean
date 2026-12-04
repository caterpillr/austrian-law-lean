/-!
# Wiener Tierhaltegesetz: Strafbestimmungen (§ 13)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Landesrecht Wien). § 13 (`LWI40016672`).

Zitate:
* **§ 13 Abs 1** (Auszug): „Wer 1.“ […] „2. es unterlässt, eine Haftpflichtversicherung gemäß § 5 Abs.
  11 abzuschließen und aufrechtzuerhalten, 3.“ […] „4. die Bestätigung über die positive Absolvierung der
  Hundeführscheinprüfung (Hundeführschein und Zusatzkarte) wie auch einen amtlichen Lichtbildausweis
  nicht mitführt bzw. den Organen der Behörde diese auf Verlangen nicht aushändigt (§ 5a Abs. 11)“ […]
  „begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 5 000 Euro zu bestrafen.“
* **§ 13 Abs 2** (Auszug): „Wer 1. ein Tier nicht so hält oder verwahrt, dass Menschen nicht gefährdet,
  Menschen, die nicht im selben Haushalt leben, nicht unzumutbar belästigt und fremde Sachen nicht
  beschädigt werden (§ 3), 2. einem Verbot des Haltens von Tieren oder des Umgangs mit Tieren gemäß § 4
  zuwiderhandelt, 3. der Maulkorb- oder Leinenpflicht zuwiderhandelt (§ 5 Abs. 1), 4. der in öffentlich
  zugänglichen Parkanlagen und auf gekennzeichneten Lagerwiesen bestehenden Leinenpflicht zuwiderhandelt
  (§ 5 Abs. 2), 5. der im § 5 Abs. 3 festgelegten Maulkorbpflicht zuwiderhandelt, 6. der im § 5 Abs. 4
  festgelegten Maulkorbpflicht zuwiderhandelt“ […] „13. einen Hund gemäß § 5a Abs. 2 ohne den
  erforderlichen Hundeführschein (§ 5a Abs. 1) hält oder verwahrt, 14. der im § 5a Abs. 12 normierten
  Maulkorbpflicht bzw. Maulkorb- und Leinenpflicht zuwiderhandelt“ […] „begeht eine Verwaltungsübertretung
  und ist mit Geldstrafe bis zu 20 000 Euro zu bestrafen.“
* **§ 13 Abs 3:** „Der Versuch ist strafbar.“
* **§ 13 Abs 4:** „Für Verwaltungsübertretungen nach § 13 Abs. 2 Z 2, 10 bis 13 sowie 15 bis 19 beträgt
  die Mindeststrafe 1.000 Euro. Wird eine Verwaltungsübertretung nach § 13 Abs. 2 Z 5 oder 8 begangen,
  beträgt die Mindeststrafe 200 Euro. Wird gegen § 5a Abs. 12 zuwidergehandelt oder eine
  Verwaltungsübertretung nach § 13 Abs. 2 Z 3 begangen, beträgt die Mindeststrafe 100 Euro.“
* **§ 13 Abs 6** (Auszug): „Bei allen gemäß Abs. 1 Z 4 und Abs. 2 Z 3, 4, 6, 7, 9, und 14 mit Strafe
  bedrohten Übertretungen dieses Gesetzes können mit Organstrafverfügung Geldstrafen bis zu dem in § 50
  Abs. 1 VStG“ […] „festgelegten Betrag eingehoben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "TierhalteG Wr §13" --gericht Vwgh` (1 Treffer: VwGH 2010/02/0136,
ECLI:AT:VWGH:2010:2010020136.X02, zu § 13 Abs 2 Z 1 und § 3 Z 3 in der Fassung 2005, also zu einer
anderen Fassung; im Dateikopf nicht zitiert) und `"Wiener Tierhaltegesetz §13"` (0 Treffer).

## Befunde

* **Mindeststrafen (`mindest_nie_ueber_hoechst`, `hundefuehrschein_mindeststrafe`):** Die Mindeststrafe
  liegt bei jedem modellierten Delikt unter der Höchststrafe. Das Halten eines Hundes ohne den
  erforderlichen Hundeführschein kostet mindestens 1 000 Euro, ein Verstoß gegen die Maulkorbpflicht des
  § 5a Abs 12 mindestens 100 Euro.
* **Leine und Maulkorb im Vergleich (`maulkorb_bissig_mindeststrafe_hoeher`):** Für den Verstoß gegen
  die Maulkorbpflicht beim bissigen Hund (Abs 2 Z 5) beträgt die Mindeststrafe 200 Euro, für die
  allgemeine Maulkorb- oder Leinenpflicht des § 5 Abs 1 (Z 3) 100 Euro.
* **Organstrafverfügung (`organstrafverfuegung_nur_leichte`):** Möglich ist sie nur bei Z 3, 4, 6, 7, 9
  und 14 des Abs 2 sowie Abs 1 Z 4; bei Hund ohne Hundeführschein und bei der Gefährdung nicht.

**Annahmen:** Beträge in Cent. Der Betrag, bis zu dem eine Organstrafverfügung möglich ist, steht in § 50
Abs 1 VStG und wird nicht modelliert.

## Nicht modelliert

* Die übrigen Tatbestände des Abs 1 und Abs 2 (Händler, Tierheime, Zutritt), Abs 5 (§ 33a VStG nicht
  anwendbar), Strafbemessung im Rahmen, Verfall und Abnahme (§ 5a Abs 9, § 8 Abs 5), Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrTHG.Strafen

/-- Die modellierten Tatbestände. -/
inductive Delikt where
  /-- Abs 1 Z 2: keine Haftpflichtversicherung nach § 5 Abs 11. -/
  | keineHaftpflicht
  /-- Abs 1 Z 4: Hundeführschein oder Lichtbildausweis nicht mitgeführt (§ 5a Abs 11). -/
  | fuehrscheinNichtMitgefuehrt
  /-- Abs 2 Z 1: Gefährdung, unzumutbare Belästigung, Sachbeschädigung (§ 3). -/
  | gefaehrdung
  /-- Abs 2 Z 2: Verstoß gegen ein Tierhalteverbot (§ 4). -/
  | tierhalteverbot
  /-- Abs 2 Z 3: Maulkorb- oder Leinenpflicht (§ 5 Abs 1). -/
  | maulkorbOderLeine
  /-- Abs 2 Z 4: Leinenpflicht in Parkanlagen und auf Lagerwiesen (§ 5 Abs 2). -/
  | leineParkanlage
  /-- Abs 2 Z 5: Maulkorbpflicht für bissige Hunde (§ 5 Abs 3). -/
  | maulkorbBissig
  /-- Abs 2 Z 6: Maulkorbpflicht bei Menschenansammlungen (§ 5 Abs 4). -/
  | maulkorbMenschenansammlung
  /-- Abs 2 Z 13: Hund ohne den erforderlichen Hundeführschein (§ 5a Abs 1). -/
  | ohneHundefuehrschein
  /-- Abs 2 Z 14: Maulkorb- bzw. Leinenpflicht des § 5a Abs 12. -/
  | maulkorbFuehrscheinhund
  /-- Abs 2 Z 17: Führen eines Hundes unter Alkohol oder Suchtgift (§ 5a Abs 14 oder 17). -/
  | alkoholFuehren
  deriving DecidableEq, Repr

/-- Höchststrafe in Cent: Abs 1 bis 5 000 Euro, Abs 2 bis 20 000 Euro. -/
def hoechst : Delikt → Nat
  | .keineHaftpflicht | .fuehrscheinNichtMitgefuehrt => 500000
  | _ => 2000000

/-- Mindeststrafe in Cent nach Abs 4: 1 000 Euro (Abs 2 Z 2, 13, 17), 200 Euro (Z 5), 100 Euro (Z 3 und
    § 5a Abs 12); sonst keine. -/
def mindest : Delikt → Nat
  | .tierhalteverbot | .ohneHundefuehrschein | .alkoholFuehren => 100000
  | .maulkorbBissig => 20000
  | .maulkorbOderLeine | .maulkorbFuehrscheinhund => 10000
  | _ => 0

/-- Abs 6: Organstrafverfügung ist bei Abs 1 Z 4 und Abs 2 Z 3, 4, 6, 7, 9 und 14 möglich. Z 7 und 9
    sind nicht modelliert. -/
def organstrafverfuegung : Delikt → Bool
  | .fuehrscheinNichtMitgefuehrt | .maulkorbOderLeine | .leineParkanlage
  | .maulkorbMenschenansammlung | .maulkorbFuehrscheinhund => true
  | _ => false

/-- Eine Geldstrafe in Cent ist zulässig, wenn sie zwischen Mindest- und Höchststrafe liegt
    (Organstrafverfügungen und Strafbemessung im Rahmen nicht modelliert). -/
def zulaessig (d : Delikt) (betrag : Nat) : Bool := mindest d ≤ betrag && betrag ≤ hoechst d

/-- Befund: Die Mindeststrafe liegt bei jedem Delikt unter der Höchststrafe. -/
theorem mindest_nie_ueber_hoechst (d : Delikt) : mindest d ≤ hoechst d := by
  cases d <;> decide

/-- Befund: Ohne Hundeführschein mindestens 1 000 Euro, Maulkorbverstoß des § 5a Abs 12 mindestens
    100 Euro, jeweils bis höchstens 20 000 Euro. -/
theorem hundefuehrschein_mindeststrafe :
    mindest .ohneHundefuehrschein = 100000 ∧ mindest .maulkorbFuehrscheinhund = 10000 ∧
    hoechst .ohneHundefuehrschein = 2000000 ∧ hoechst .maulkorbFuehrscheinhund = 2000000 := by
  decide

/-- Befund: Der Maulkorbverstoß beim bissigen Hund (200 Euro) hat eine höhere Mindeststrafe als der
    allgemeine Verstoß nach § 5 Abs 1 (100 Euro). -/
theorem maulkorb_bissig_mindeststrafe_hoeher :
    mindest .maulkorbOderLeine < mindest .maulkorbBissig := by
  decide

/-- Befund: Die Organstrafverfügung ist nur bei den leichteren Delikten möglich, nie bei Hund ohne
    Hundeführschein, Gefährdung, Tierhalteverbot oder Alkohol. -/
theorem organstrafverfuegung_nur_leichte :
    organstrafverfuegung .maulkorbOderLeine = true ∧ organstrafverfuegung .leineParkanlage = true ∧
    organstrafverfuegung .ohneHundefuehrschein = false ∧ organstrafverfuegung .gefaehrdung = false ∧
    organstrafverfuegung .alkoholFuehren = false := by
  decide

/-- Beispiele: `zulaessig` erreicht beide Ausgänge. -/
example :
    zulaessig .ohneHundefuehrschein 100000 = true ∧ zulaessig .ohneHundefuehrschein 99999 = false ∧
    zulaessig .keineHaftpflicht 500001 = false ∧ zulaessig .keineHaftpflicht 0 = true := by
  decide

end AustrianLawLean.WrTHG.Strafen
