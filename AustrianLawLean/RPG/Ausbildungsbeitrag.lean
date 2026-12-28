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
  Alter oder Erfüllung der Anspruchsvoraussetzungen dafür. Der Satz „Das gilt auch bei Bezug vergleichbarer ausländischer
  Leistungen“ erweitert den Ausschluss; er ist nicht modelliert.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 17 Abs 1 gilt in der Fassung seit 1. Jänner 2024 (BGBl. I Nr. 152/2023; § 29 Abs 2q RPG setzt dieses Datum fest). Die ältere
Fassung (eigene Dokumentnummer, `NOR40249250` für 2023) ist nicht gelesen. Für Kalendermonate vor 2024 gibt
`monatsbetragAb2024` deshalb `none` („nicht modelliert“) statt eines Betrags. § 18 gilt in der Fassung seit 18. Juni 2009. Die Funktionen zu
§ 18 prüfen kein Datum; der Aufrufer stellt sicher, dass Gerichtspraxis nach dem 18. Juni 2009 beginnt. Nur `monatsanspruch` prüft
das Jahr wegen § 17. Die älteren Übergangsbestimmungen (Art XXIV, Art XXXIV) betreffen Strafsachen und
Exekution, nicht die Beträge.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 über das RIS (`judikatur "RPG § 17"` und `"RPG § 18"`, bei Vwgh und Justiz, nur Rechtssätze).
Die Treffer zu „RPG“ sind überwiegend Landes-Raumplanungsgesetze. Einzig ein Rechtssatz des OGH (RS0050734, 10 ObS 424/89,
Entscheidung vom 11. Mai 1994) nennt „RPG §§ 16, 17“; sein Wortlaut ist nicht gelesen und wird nicht herangezogen. Zu § 18 und
zur Höhe, Kürzung oder zum Teilbetrag des Ausbildungsbeitrags wurde kein Rechtssatz gefunden. Die Modelle folgen dem Wortlaut.

## Befunde

* **Erst ab dem achten Monat voll (`prozentsatz_grenze`):** Im siebten Ausbildungsmonat gibt es 50 vH, im achten 100 vH des
  Monatsentgelts. Der Satz `prozentsatz_monoton` zeigt, dass der Satz nie fällt.
* **Teilbetrag nach Tagen (`teilbetrag_30`):** Ein volles Monat mit 30 Tagen ergibt den vollen Monatsbetrag; mehr als 30 Tage
  gibt es nicht (`teilbetrag_31`). Die Abrundung macht einen Tag weniger nicht immer genau um ein Dreißigstel.
* **Strafsachen zur Hälfte (`kuerzungStrafsachen`):** Solange die Fähigkeiten fehlen, halbiert sich der Beitrag für die Zeit
  in Strafsachen (Eingabe `strafsachenFaehig`). Die Sonderzahlung folgt derselben Regel, das modelliert `sonderzahlung` nicht
  eigens.
* **Pension schließt aus (`monatsanspruch_pension`):** Wer eine Pension oder einen Ruhegenuss bezieht oder die Voraussetzungen
  dafür erfüllt, hat keinen Anspruch; der Betrag ist dann 0 Cent, und das ist hier ein ausdrücklicher Ausschluss, kein Schweigen.
* **Halbierung nur in Strafsachen (`monatsanspruch_zivil`):** Die Halbierung nach § 18 Abs 2 gilt nur für Monate der Ausbildung in
  Strafsachen; in Zivilsachen bleibt der volle Betrag.

**Annahmen (Lesarten):**
(1) Das Monatsentgelt der Entlohnungsgruppe v1, Entlohnungsstufe 1 nach § 71 VBG steht nicht im RPG, sondern in der
    Gehaltstabelle. Das Modell nimmt es als Eingabe (Cent) und rechnet nicht selbst mit einem Wert.
(2) Der Text sagt nicht, wie Cent-Bruchteile gerundet werden. Das Modell schneidet ab (Ganzzahldivision); `monatsbetrag_rundung`
    zeigt das an einem Beispiel.
(3) Die Sonderzahlung nach § 17 Abs 2 bezieht sich auf den Ausbildungsbeitrag „gemäß Abs. 1“, ohne Monat. Das Modell nimmt
    den Monat `m` als Eingabe; welcher Monat des Dreimonatszeitraums gilt, sagt der Text nicht (offen).
(4) „Tag“ in § 18 Abs 1 wird als Kalendertag gezählt, die Eingabe `tage` ist die Zahl der Kalendertage der Gerichtspraxis im
    Monat. Das Modell rechnet mit höchstens 30 Tagen, weil das Dreißigstel die Monatsrechnung des Textes ist.
(5) Ob der Teilbetrag nach § 18 Abs 1 zusteht, ist eine Tatsache: Die Gerichtspraxis endet, wird unterbrochen oder der Ausschluss
    erfolgt vor dem letzten Arbeitstag des Monats. Der Aufrufer entscheidet das und ruft `teilbetrag` nur dann auf; `teilbetrag`
    prüft es nicht. Die Sonderzahlung (`sonderzahlung`) rechnet ohne Halbierung nach Abs 2 und ohne Ausschluss nach Abs 4; das
    Modell rechnet sie also nur als Grundbetrag, und der Aufrufer wendet `monatsanspruch` auf den Beitrag an.
(7) „Ausbildungsmonat“ zählt das Modell als Monat seit Beginn der Gerichtspraxis (1, 2, …); angebrochene oder unterbrochene
    Monate werden nicht gesondert berechnet. Der Text sagt dazu nichts; der Aufrufer gibt `m` ein.
(8) Die körperliche Behinderung nach § 9 Abs 5 (Satz 1) ist in der Eingabe `strafsachenFaehig` enthalten; der Text sagt nicht,
    ob sie die Halbierung auslöst, deshalb nimmt das Modell die Fähigkeit als Eingabe.
(6) Geltungsbeginn: Für die Höhe nach § 17 Abs 1 zählt das Jahr des Kalendermonats; ab 2024 gilt die Fassung des Textes,
    `monatsbetragAb2024` gibt davor `none`.

## Nicht modelliert

* § 18 Abs 1 zweiter Satz (Teilbetrag der Sonderzahlung, „ein Neunzigstel der Sonderzahlung“ je Tag) und § 17 Abs 2 mit dem
  Halbierungs- und Ausschlussrecht für die Sonderzahlung (Annahme 5).
* § 18 Abs 4 zweiter Satz (ausländische Leistungen, Richtsatz nach § 293 Abs 1 lit a ASVG).
* § 17 Abs 1 in der Fassung vor dem 1. Jänner 2024 (Geltungsbeginn: die Beträge gelten für Ausbildungen ab diesem Tag; ältere
  Sätze sind nicht gelesen).
* § 17 Abs 2 mit der Kinderzulage (und die Sonderzahlung für je drei Monate, die das Modell nur als Betrag je Monat rechnet) (§ 19; verweist auf die Bestimmungen für Bundesbeamte) und § 19 Abs 1 bis 3 (Fahrtkostenzuschuss,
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

/-- **Satz (nie fallend):** Der Prozentsatz fällt von Monat zu Monat nie; er steigt nur einmal, vom siebten zum achten Monat. -/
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

/-- § 18 Abs 1 RPG: Teilbetrag für `tage` Tage eines Monats, je Tag ein Dreißigstel des monatlichen Betrags (abgeschnitten).
    Mehr als 30 Tage gibt es in der Rechnung des Textes nicht: dann antwortet das Modell mit `none`. Ob der Teilbetrag
    überhaupt zusteht (Ende, Unterbrechung oder Ausschluss vor dem letzten Arbeitstag des Monats, Annahme 5), entscheidet der
    Aufrufer. -/
def teilbetrag (betrag tage : Nat) : Option Nat :=
  if tage ≤ 30 then some (betrag * tage / 30) else none

/-- **Satz (volles Monat):** 30 Tage ergeben den vollen monatlichen Betrag, für jeden Betrag. -/
theorem teilbetrag_30 (betrag : Nat) : teilbetrag betrag 30 = some betrag := by
  simp [teilbetrag, Nat.mul_div_cancel betrag (by decide : 0 < 30)]

/-- **Satz (Grenze der Rechnung):** 31 Tage ergeben keinen Teilbetrag; der Text kennt keinen Monat mit mehr Tagen dafür. -/
theorem teilbetrag_31 (betrag : Nat) : teilbetrag betrag 31 = none := by
  simp [teilbetrag]

/-- Beispiel: 20 Tage von 150 000 Cent ergeben 100 000 Cent; 19 Tage 95 000 Cent; 31 Tage gar nichts. -/
example : teilbetrag 150000 20 = some 100000 ∧ teilbetrag 150000 19 = some 95000 ∧ teilbetrag 150000 31 = none := by
  decide

/-- § 18 Abs 2 RPG: Solange die Fähigkeiten nach § 9 Abs 5 fehlen (Eingabe `faehig = false`), nur die Hälfte. -/
def kuerzungStrafsachen (faehig : Bool) (betrag : Nat) : Nat :=
  if faehig then betrag else betrag / 2

/-- § 18 Abs 4 RPG (inländische Leistungen; die Erstreckung auf ausländische Leistungen ist nicht modelliert): Ein Ruhegenuss,
    eine Pensionsleistung aus dem Alter oder die Erfüllung der Voraussetzungen dafür schließen den Anspruch aus; der Betrag ist
    dann 0 Cent. `pensionOderAnspruch` ist eine Tatsache der Eingabe. `strafsachen`: der Monat ist ein Monat der Ausbildung in
    Strafsachen (Eingabe); nur dann greift die Halbierung nach § 18 Abs 2. `strafsachenFaehig`: Fähigkeiten nach § 9 Abs 5 (Eingabe;
    eine körperliche Behinderung ist darin enthalten, Annahme 8). `stichtag`: Jahr des Kalendermonats; vor 2024 `none` (§ 17 Abs 1,
    Annahme 6). -/
def monatsanspruch (stichtag : Nat) (pensionOderAnspruch strafsachen strafsachenFaehig : Bool) (entgelt m : Nat) : Option Nat :=
  if stichtag < 2024 then none
  else if pensionOderAnspruch then some 0
  else if strafsachen then some (kuerzungStrafsachen strafsachenFaehig (monatsbetrag entgelt m))
  else some (monatsbetrag entgelt m)

/-- **Satz (Pension schließt aus):** Mit Pension oder Anspruch ist der Betrag 0, egal wie die anderen Eingaben sind (ab 2024). -/
theorem monatsanspruch_pension (f s : Bool) (e m : Nat) : monatsanspruch 2024 true f s e m = some 0 := by
  simp [monatsanspruch]

/-- **Satz (Halbierung nur in Strafsachen):** Ohne Ausbildung in Strafsachen bleibt es beim vollen Betrag, auch ohne Fähigkeiten. -/
theorem monatsanspruch_zivil (f : Bool) (e m : Nat) : monatsanspruch 2024 false false f e m = some (monatsbetrag e m) := by
  simp [monatsanspruch]

/-- Beispiele: Im siebten Monat mit 3 000 Euro: volle 1 500 Euro (Zivilsache), halbiert bei Strafsachen ohne Fähigkeiten (750 Euro),
    mit Fähigkeiten 1 500 Euro; im achten Monat in Strafsachen ohne Fähigkeiten 1 500 Euro. 2023 gibt es keine Antwort. -/
example : monatsanspruch 2024 false false false 300000 7 = some 150000
    ∧ monatsanspruch 2024 false true false 300000 7 = some 75000
    ∧ monatsanspruch 2024 false true true 300000 7 = some 150000
    ∧ monatsanspruch 2024 false true false 300000 8 = some 150000
    ∧ monatsanspruch 2023 false true false 300000 7 = none := by
  decide

/-- Der Ausgang der Pensionsregel ist ein Ausschluss, kein „Nein“ aus Schweigen: Mit Pension ist der Anspruch in jedem Monat 0. -/
example : monatsanspruch 2024 true false false 300000 8 = some 0 := by
  decide

end AustrianLawLean.RPG.Ausbildungsbeitrag
