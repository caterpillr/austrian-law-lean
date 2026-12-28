import AustrianLawLean.Grundlagen.Wertung

/-!
# Rechtspraktikantinnen und Rechtspraktikanten: Ausbildungsbeitrag (§§ 17, 18 RPG)

Fassung: RIS, Rechtspraktikantengesetz (RPG, Gesetzesnummer 10002800), geltende Fassung am 29. Dezember 2026, CC BY 4.0.
Dokumentnummern: § 17 (`NOR40257423`, Fassung seit 1. Jänner 2024; Abs 1 in dieser Fassung durch BGBl. I Nr. 152/2023), § 18
(`NOR40106150`, seit 18. Juni 2009). Modelliert wird die Fassung seit 1. Jänner 2024 für § 17 und die Fassung seit
18. Juni 2009 für § 18; ältere Fassungen sind nicht modelliert.

Wortlaut (Auszug):
* **§ 17 Abs 1 RPG:** „Der Ausbildungsbeitrag beträgt für einen Kalendermonat 50%, ab dem achten Ausbildungsmonat 100% des
  Monatsentgelts einer Vertragsbediensteten oder eines Vertragsbediensteten der Entlohnungsgruppe v1, Entlohnungsstufe 1 (§ 71
  Abs. 1 VBG).“
* **§ 17 Abs 2 RPG:** „Für je drei Monate der Gerichtspraxis gebührt eine Sonderzahlung in Höhe von 50 vH des
  Ausbildungsbeitrages gemäß Abs. 1 und der Kinderzulage gemäß § 19.“
* **§ 18 Abs 1 RPG:** „wobei für jeden in der Gerichtspraxis zurückgelegten Tag ein Dreißigstel des monatlichen
  Ausbildungsbeitrages zu rechnen ist.“ (Teilbetrag, wenn die Gerichtspraxis vor dem letzten Arbeitstag im Monat endet.)
* **§ 18 Abs 2 RPG:** „Solange ein Rechtspraktikant nicht die im § 9 Abs. 5 vorgesehenen Fähigkeiten aufweist, steht der
  Ausbildungsbeitrag für die Dauer der Ausbildung in Strafsachen nur zur Hälfte zu; sinngemäß gilt dies auch für
  Sonderzahlungen.“
* **§ 18 Abs 4 RPG:** „haben keinen Anspruch auf den Ausbildungsbeitrag.“ (Bezug eines Ruhegenusses, einer Pension aus dem
  Alter oder Erfüllung der Anspruchsvoraussetzungen dafür; die Ausnahme für ausländische Leistungen ist nicht modelliert.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 17 Abs 1 gilt in der Fassung seit 1. Jänner 2024 (BGBl. I Nr. 152/2023; § 29 Abs 2q RPG setzt dieses Datum fest). Die ältere
Fassung (eigene Dokumentnummer, `NOR40249250` für 2023) ist nicht gelesen. Für Kalendermonate vor 2024 gibt
`monatsbetragAb2024` deshalb `none` („nicht modelliert“) statt eines Betrags. § 18 gilt in der Fassung seit 18. Juni 2009; für
frühere Fassungen antwortet das Modell nicht. Die älteren Übergangsbestimmungen (Art XXIV, Art XXXIV) betreffen Strafsachen und
Exekution, nicht die Beträge.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 über das RIS (`judikatur "RPG § 17"` und `"RPG § 18"`, bei Vwgh und Justiz, nur Rechtssätze).
Die Treffer zu „RPG“ sind überwiegend Landes-Raumplanungsgesetze. Einzig ein Rechtssatz des OGH (RS0050734, 10 ObS 424/89,
Entscheidung vom 11. Mai 1994) nennt „RPG §§ 16, 17“; sein Wortlaut ist nicht gelesen und wird nicht herangezogen. Zu § 18 und
zur Höhe, Kürzung oder zum Teilbetrag des Ausbildungsbeitrags wurde kein Rechtssatz gefunden. Die Modelle folgen dem Wortlaut.

## Befunde

* **Erst ab dem achten Monat voll (`prozentsatz_grenze`):** Im siebten Ausbildungsmonat gibt es 50 vH, im achten 100 vH des
  Monatsentgelts. Der Satz `prozentsatz_monoton` zeigt, dass der Satz nie fällt.
* **Teilbetrag nach Tagen (`teilbetrag_30`):** Ein volles Monat mit 30 Tagen ergibt den vollen Monatsbetrag. Ein Tag weniger
  kürzt um genau ein Dreißigstel (`teilbetrag_monoton`).
* **Strafsachen zur Hälfte (`kuerzungStrafsachen`):** Solange die Fähigkeiten fehlen, halbiert sich der Beitrag für die Zeit
  in Strafsachen (Eingabe `strafsachenFaehig`). Die Sonderzahlung folgt derselben Regel, das modelliert `sonderzahlung` nicht
  eigens.
* **Pension schließt aus (`monatsanspruch_pension`):** Wer eine Pension oder einen Ruhegenuss bezieht oder die Voraussetzungen
  dafür erfüllt, hat keinen Anspruch; der Betrag ist dann 0 Cent, und das ist hier ein ausdrücklicher Ausschluss, kein Schweigen.

**Annahmen (Lesarten):**
(1) Das Monatsentgelt der Entlohnungsgruppe v1, Entlohnungsstufe 1 nach § 71 VBG steht nicht im RPG, sondern in der
    Gehaltstabelle. Das Modell nimmt es als Eingabe (Cent) und rechnet nicht selbst mit einem Wert.
(2) Der Text sagt nicht, wie Cent-Bruchteile gerundet werden. Das Modell schneidet ab (Ganzzahldivision); `monatsbetrag_rundung`
    zeigt das an einem Beispiel.
(3) Die Sonderzahlung nach § 17 Abs 2 bezieht sich auf den Ausbildungsbeitrag „gemäß Abs. 1“, ohne Monat. Das Modell nimmt
    den Monat `m` als Eingabe; welcher Monat des Dreimonatszeitraums gilt, sagt der Text nicht (offen).
(4) „Tag“ in § 18 Abs 1 wird als Kalendertag gezählt, die Eingabe `tage` ist die Zahl der Kalendertage der Gerichtspraxis im
    Monat. Das Modell rechnet mit höchstens 30 Tagen, weil das Dreißigstel die Monatsrechnung des Textes ist.
(5) Ob der Teilbetrag nach § 18 Abs 1 fällig ist (Ende vor dem letzten Arbeitstag im Monat), ist eine Tatsache. Der Aufrufer
    entscheidet das und ruft `teilbetrag` nur dann auf; `teilbetrag` selbst prüft es nicht.
(6) Geltungsbeginn: Für die Höhe nach § 17 Abs 1 zählt das Jahr des Kalendermonats; ab 2024 gilt die Fassung des Textes,
    `monatsbetragAb2024` gibt davor `none`.

## Nicht modelliert

* § 17 Abs 1 in der Fassung vor dem 1. Jänner 2024 (Geltungsbeginn: die Beträge gelten für Ausbildungen ab diesem Tag; ältere
  Sätze sind nicht gelesen).
* § 17 Abs 2 mit der Kinderzulage (§ 19; verweist auf die Bestimmungen für Bundesbeamte) und § 19 Abs 1 bis 3 (Fahrtkostenzuschuss,
  Aufwandsentschädigung).
* § 18 Abs 3 (eigenmächtiges Fernbleiben, Entfall des Beitrags), § 18 Abs 4 zweiter Satz (ausländische Leistungen, Richtsatz
  nach § 293 Abs 1 lit a ASVG) und die Kürzung nach § 12 Abs 2 (Pflichtverletzung).
* § 13 Abs 4 bis 7 (Ersatzleistung für die Freistellung), § 20 (Auszahlungstermine), § 21 (Übergenüsse, Verjährung nach dem
  Gehaltsgesetz).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.RPG.Ausbildungsbeitrag

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 17 Abs 1 RPG: Prozentsatz des Monatsentgelts im `m`-ten Ausbildungsmonat (`m` ab 1): 50 vH, ab dem achten Monat 100 vH. -/
def prozentsatz (m : Nat) : Nat := if 8 ≤ m then 100 else 50

/-- **Satz (Grenze):** Der siebte Monat ist der letzte mit 50 vH, der achte der erste mit 100 vH. -/
theorem prozentsatz_grenze : prozentsatz 7 = 50 ∧ prozentsatz 8 = 100 := by
  decide

/-- **Satz (nie fallend):** Der Prozentsatz steigt von Monat zu Monat nie. -/
theorem prozentsatz_monoton (m : Nat) : prozentsatz m ≤ prozentsatz (m + 1) := by
  unfold prozentsatz
  split <;> split <;> omega

/-- § 17 Abs 1 RPG: Ausbildungsbeitrag eines Kalendermonats in Cent. `entgelt` ist das Monatsentgelt der Entlohnungsgruppe v1,
    Entlohnungsstufe 1 (Eingabe, nicht im RPG). Abgeschnitten, nicht gerundet (Annahme 2). -/
def monatsbetrag (entgelt m : Nat) : Nat := entgelt * prozentsatz m / 100

/-- Beispiel: 3 000 Euro Monatsentgelt ergeben im siebten Monat 1 500 Euro und ab dem achten 3 000 Euro. -/
example : monatsbetrag 300000 7 = 150000 ∧ monatsbetrag 300000 8 = 300000 := by
  decide

/-- Annahme 2 (Rundung): Bei 1 001 Cent Monatsentgelt ergeben die 50 vH im siebten Monat 500,5 Cent; das Modell schneidet auf 500 ab. -/
theorem monatsbetrag_rundung : monatsbetrag 1001 7 = 500 := by
  decide

/-- § 17 Abs 1 RPG mit Geltungsbeginn 1. Jänner 2024 (Annahme 6): `stichtag` ist das Jahr des Kalendermonats, für den der Beitrag
    gilt. Vor 2024 antwortet das Modell mit `none`, weil die ältere Fassung nicht gelesen ist. -/
def monatsbetragAb2024 (stichtag entgelt m : Nat) : Option Nat :=
  if stichtag < 2024 then none else some (monatsbetrag entgelt m)

/-- **Satz (Grenze des Geltungsbeginns):** Für das Jahr 2023 gibt es keine Antwort, ab 2024 die Antwort des Textes. -/
theorem monatsbetragAb2024_grenze (entgelt m : Nat) :
    monatsbetragAb2024 2023 entgelt m = none ∧ monatsbetragAb2024 2024 entgelt m = some (monatsbetrag entgelt m) := by
  simp [monatsbetragAb2024]

/-- § 17 Abs 2 RPG: Sonderzahlung, 50 vH des Ausbildungsbeitrags des Monats `m` nach Abs 1 (Annahme 3; ohne Kinderzulage). -/
def sonderzahlung (entgelt m : Nat) : Nat := monatsbetrag entgelt m / 2

/-- § 18 Abs 1 RPG: Teilbetrag für `tage` Tage (höchstens 30) eines Monats, je Tag ein Dreißigstel des monatlichen Betrags. -/
def teilbetrag (betrag tage : Nat) : Nat := betrag * tage / 30

/-- **Satz (volles Monat):** 30 Tage ergeben den vollen monatlichen Betrag, für jeden Betrag. -/
theorem teilbetrag_30 (betrag : Nat) : teilbetrag betrag 30 = betrag := by
  unfold teilbetrag
  exact Nat.mul_div_cancel betrag (by decide)

/-- **Satz (nie fallend):** Mehr Tage ergeben nie einen kleineren Teilbetrag. -/
theorem teilbetrag_monoton (betrag : Nat) {t t' : Nat} (h : t ≤ t') : teilbetrag betrag t ≤ teilbetrag betrag t' := by
  unfold teilbetrag
  exact Nat.div_le_div_right (Nat.mul_le_mul_left betrag h)

/-- Beispiel: 20 Tage von 150 000 Cent ergeben 100 000 Cent; 19 Tage nicht mehr als das. -/
example : teilbetrag 150000 20 = 100000 ∧ teilbetrag 150000 19 = 95000 := by
  decide

/-- § 18 Abs 2 RPG: Solange die Fähigkeiten nach § 9 Abs 5 fehlen (Eingabe `faehig = false`), nur die Hälfte. -/
def kuerzungStrafsachen (faehig : Bool) (betrag : Nat) : Nat :=
  if faehig then betrag else betrag / 2

/-- § 18 Abs 4 RPG (domestic): Ein Ruhegenuss, eine Pensionsleistung aus dem Alter oder die Erfüllung der Voraussetzungen dafür
    schließen den Anspruch aus; der Betrag ist dann 0 Cent. `pensionOderAnspruch` ist eine Tatsache der Eingabe. -/
def monatsanspruch (pensionOderAnspruch strafsachenFaehig : Bool) (entgelt m : Nat) : Nat :=
  if pensionOderAnspruch then 0 else kuerzungStrafsachen strafsachenFaehig (monatsbetrag entgelt m)

/-- **Satz (Pension schließt aus):** Mit Pension oder Anspruch ist der Betrag 0, egal wie die anderen Eingaben sind. -/
theorem monatsanspruch_pension (f : Bool) (e m : Nat) : monatsanspruch true f e m = 0 := by
  simp [monatsanspruch]

/-- Beispiele: Im siebten Monat mit 3 000 Euro: volle 1 500 Euro, halbiert bei fehlender Strafsachen-Fähigkeit (750 Euro), und
    im achten Monat bei fehlender Fähigkeit 1 500 Euro. Dabei erreicht die Funktion beide Zweige von `kuerzungStrafsachen`. -/
example : monatsanspruch false true 300000 7 = 150000
    ∧ monatsanspruch false false 300000 7 = 75000
    ∧ monatsanspruch false false 300000 8 = 150000 := by
  decide

/-- Der Ausgang der Pensionsregel ist ein Ausschluss, kein „Nein“ aus Schweigen: Mit Pension ist der Anspruch in jedem Monat 0. -/
example : monatsanspruch true false 300000 8 = 0 := by
  decide

end AustrianLawLean.RPG.Ausbildungsbeitrag
