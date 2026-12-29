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
  Ausbildungsbeitrages zu rechnen ist.“ (Teilbetrag, wenn die Gerichtspraxis vor dem letzten Arbeitstag im Monat beendet oder unterbrochen wird; beim
  Ausschluss von der Gerichtspraxis nennt der Text diese Schranke nicht.)
* **§ 18 Abs 2 RPG:** „Solange ein Rechtspraktikant nicht die im § 9 Abs. 5 vorgesehenen Fähigkeiten aufweist, steht der
  Ausbildungsbeitrag für die Dauer der Ausbildung in Strafsachen nur zur Hälfte zu; sinngemäß gilt dies auch für
  Sonderzahlungen.“
* **§ 18 Abs 4 RPG:** „haben keinen Anspruch auf den Ausbildungsbeitrag.“ (Bezug eines Ruhegenusses, einer Pension aus dem
  Alter oder Erfüllung der Anspruchsvoraussetzungen dafür. Der Satz „Das gilt auch bei Bezug vergleichbarer ausländischer
  Leistungen“ erweitert den Ausschluss; `auslandsLeistungSchliesstAus`.)

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 17 Abs 1 gilt in der Fassung seit 1. Jänner 2024 (BGBl. I Nr. 152/2023; § 29 Abs 2q RPG setzt dieses Datum fest). Die ältere
Fassung (eigene Dokumentnummer, `NOR40249250` für 2023) ist nicht gelesen. Für Kalendermonate vor 2024 gibt
`monatsbetragAb2024` deshalb `none` („nicht modelliert“) statt eines Betrags. § 18 gilt in der Fassung seit 18. Juni 2009. Die Funktionen zu
§ 18 prüfen kein Datum; der Aufrufer stellt sicher, dass die Zulassung nach dem 18. Juni 2009 beantragt wurde (§ 29 Abs 2e
knüpft § 18 Abs 4 an den Antrag). Nur `monatsbetragAb2024` und `monatsanspruch` prüfen das Jahr wegen § 17. Die älteren
Übergangsbestimmungen (Art XXIV, Art XXXIV) betreffen Strafsachen und Exekution, nicht die Beträge. § 28a (Antrag bis
30. Juni 2011) hält die alte Rechtslage aufrecht und ist nicht modelliert.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 über das RIS (`judikatur "RPG § 17"` und `"RPG § 18"`, bei Vwgh und Justiz, nur Rechtssätze).
Die Treffer zu „RPG“ sind überwiegend Landes-Raumplanungsgesetze. Zu § 18 und zur Höhe, Kürzung oder zum Teilbetrag des
Ausbildungsbeitrags wurde kein Rechtssatz gefunden. Die Modelle folgen dem Wortlaut. Ein Rechtssatz des OGH nennt §§ 16 und 17:

* OGH **RS0050734** (`ECLI:AT:OGH0002:1990:RS0050734`, 10ObS424/89; 10ObS79/94): »Der Ausbildungsbeitrag des Rechtspraktikanten ist sozialversicherungsrechtlich und steuerrechtlich als Erwerbseinkommen anzusehen.« Er betrifft die Einordnung im Sozialversicherungs- und Steuerrecht, nicht die hier gerechneten Beträge, und ist nicht modelliert.

## Befunde

* **Erst ab dem achten Monat voll (`prozentsatz_grenze`):** Im siebten Ausbildungsmonat gibt es 50 vH, im achten 100 vH des
  Monatsentgelts. Der Satz `prozentsatz_monoton_rpg` zeigt, dass der Satz nie fällt.
* **Teilbetrag nach Tagen (`teilbetrag_30`):** 30 Tage ergeben den vollen Monatsbetrag; für mehr als 30 Tage gibt das Modell
  keinen Betrag (`teilbetrag_ueber_30`, Annahme 4).
* **Strafsachen zur Hälfte (`kuerzungStrafsachen`):** Solange die Fähigkeiten fehlen, halbiert sich der Beitrag für die Zeit
  in Strafsachen (Eingabe `strafsachenFaehig`); bei körperlicher Behinderung bleibt das offen (Annahme 8).
* **Pension schließt aus (`monatsanspruch_pension`):** Wer eine Pension oder einen Ruhegenuss bezieht oder die Voraussetzungen
  dafür erfüllt, hat keinen Anspruch; der Betrag ist dann 0 Cent, und das ist hier ein ausdrücklicher Ausschluss, kein Schweigen.
* **Halbierung nur in Strafsachen (`monatsanspruch_zivil`):** Die Halbierung nach § 18 Abs 2 gilt nur für Monate der Ausbildung in
  Strafsachen; in Zivilsachen bleibt der volle Betrag.

**Annahmen (Lesarten):**
(1) Das Monatsentgelt der Entlohnungsgruppe v1, Entlohnungsstufe 1 nach § 71 VBG steht nicht im RPG, sondern in der
    Gehaltstabelle. Das Modell nimmt es als Eingabe (Cent) und rechnet nicht selbst mit einem Wert.
(2) Der Text sagt nicht, wie Cent-Bruchteile gerundet werden. Das Modell schneidet ab (Ganzzahldivision); `monatsbetrag_rundung`
    zeigt das an einem Beispiel.
(3) Die Sonderzahlung nach § 17 Abs 2 bezieht sich auf den Ausbildungsbeitrag „gemäß Abs. 1“, ohne Monat. `sonderzahlung` nimmt
    deshalb den Beitrag als Eingabe; welcher Monat des Dreimonatszeitraums gilt, sagt der Text nicht (offen). Die Auszahlung
    mit den Beiträgen für Februar, Mai, August und November (§ 20 Abs 2) ist nicht modelliert.
(4) „Tag“ in § 18 Abs 1 wird als Kalendertag gezählt, die Eingabe `tage` ist die Zahl der Kalendertage der Gerichtspraxis im
    Monat. Das Modell rechnet mit höchstens 30 Tagen, weil das Dreißigstel die Monatsrechnung des Textes ist.
(5) Ob der Teilbetrag nach § 18 Abs 1 zusteht, ist eine Tatsache: Beendigung oder Unterbrechung vor dem letzten Arbeitstag des
    Monats oder Ausschluss von der Gerichtspraxis. Der Aufrufer entscheidet das und ruft `teilbetrag` nur dann auf.
(6) Geltungsbeginn: Für die Höhe nach § 17 Abs 1 zählt das Jahr des Kalendermonats; ab 2024 gilt die Fassung des Textes,
    `monatsbetragAb2024` gibt davor `none`.
(7) „Ausbildungsmonat“ zählt das Modell als Monat seit Beginn der Gerichtspraxis (1, 2, …); angebrochene oder unterbrochene
    Monate werden nicht gesondert berechnet. Der Text sagt dazu nichts; der Aufrufer gibt `m` ein.
(8) § 9 Abs 5 verlangt die Fähigkeiten nur von Personen ohne beeinträchtigende körperliche Behinderung. Ob § 18
    Abs 2 eine Person mit solcher Behinderung trifft, die die Fähigkeiten nicht aufweist, sagt der Text nicht: In
    Strafsachen gibt `monatsanspruch` dann `none` (offen).
(9) Die Sonderzahlung wird „sinngemäß“ halbiert (§ 18 Abs 2). Wendet man `sonderzahlung` auf das Ergebnis von
    `monatsanspruch` an, folgt sie dieser Halbierung. Dass ohne Anspruch auf den Beitrag (§ 18 Abs 4) auch keine
    Sonderzahlung gebührt, ist eine Lesart: § 18 Abs 4 nennt nur den Ausbildungsbeitrag.

## Nicht modelliert

* § 18 Abs 1 zweiter Satz (Teilbetrag der Sonderzahlung, „ein Neunzigstel der Sonderzahlung“ je Tag).
* Die Höhe des Ausgleichszulagenrichtsatzes (§ 293 Abs 1 lit a ASVG) und ob eine ausländische Leistung vergleichbar oder
  gleichgestellt ist: Eingaben (`auslandsLeistungSchliesstAus`).
* § 17 Abs 1 in der Fassung vor dem 1. Jänner 2024 (die Beträge des Modells gelten für Kalendermonate ab diesem Tag) und die
  alte Rechtslage nach § 28a.
* Die Kinderzulage (§ 17 Abs 2, § 19 Abs 1) und der Fahrtkostenzuschuss und die Aufwandsentschädigung (§ 19 Abs 2 und 3).
* § 18 Abs 3 (eigenmächtiges Fernbleiben, Entfall des Beitrags) und die Kürzung nach § 12 Abs 2 (Pflichtverletzung).
* § 13 Abs 4 bis 7 (Ersatzleistung für die Freistellung), § 20 (Auszahlungstermine), § 21 (Übergenüsse, Verjährung nach dem
  Gehaltsgesetz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 18 RPG: Ausbildungsbeitrag, Sonderzahlung, Teilbetrag | `prozentsatz_sprung`, `monatsanspruch_pension`

namespace AustrianLawLean.RPG.Ausbildungsbeitrag

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 17 Abs 1 RPG: Prozentsatz des Monatsentgelts im `m`-ten Ausbildungsmonat (`m` ab 1): 50 vH, ab dem achten Monat 100 vH. -/
def prozentsatz (m : Nat) : Nat := if 8 ≤ m then 100 else 50

/-- **Satz (Grenze):** Der siebte Monat ist der letzte mit 50 vH, der achte der erste mit 100 vH. -/
theorem prozentsatz_grenze : prozentsatz 7 = 50 ∧ prozentsatz 8 = 100 := by
  decide

/-- **Satz (nie fallend):** Der Prozentsatz fällt von Monat zu Monat nie. -/
theorem prozentsatz_monoton_rpg (m : Nat) : prozentsatz m ≤ prozentsatz (m + 1) := by
  unfold prozentsatz
  split <;> split <;> omega

/-- **Satz (ein Sprung):** Der Prozentsatz steigt genau vom siebten zum achten Monat. -/
theorem prozentsatz_sprung (m : Nat) : prozentsatz m < prozentsatz (m + 1) ↔ m = 7 := by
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

/-- § 17 Abs 2 RPG: Sonderzahlung, 50 vH des Ausbildungsbeitrags `beitrag` (Annahmen 3 und 9; ohne Kinderzulage, abgeschnitten).
    Wer das Ergebnis von `monatsanspruch` einsetzt, erhält die Halbierung und den Ausschluss mit. -/
def sonderzahlung (beitrag : Nat) : Nat := beitrag / 2

/-- § 18 Abs 1 RPG: Teilbetrag für `tage` Tage eines Monats, je Tag ein Dreißigstel des monatlichen Betrags (abgeschnitten).
    Mehr als 30 Tage gibt es in der Rechnung des Textes nicht: dann antwortet das Modell mit `none`. Ob der Teilbetrag
    überhaupt zusteht (Ende, Unterbrechung oder Ausschluss vor dem letzten Arbeitstag des Monats, Annahme 5), entscheidet der
    Aufrufer. -/
def teilbetrag (betrag tage : Nat) : Option Nat :=
  if tage ≤ 30 then some (betrag * tage / 30) else none

/-- **Satz (volles Monat):** 30 Tage ergeben den vollen monatlichen Betrag, für jeden Betrag. -/
theorem teilbetrag_30 (betrag : Nat) : teilbetrag betrag 30 = some betrag := by
  simp [teilbetrag, Nat.mul_div_cancel betrag (by decide : 0 < 30)]

/-- **Satz (Grenze der Rechnung, ausgewiesen):** Für mehr als 30 Tage rechnet das Modell keinen Teilbetrag (Annahme 4). -/
theorem teilbetrag_ueber_30 (betrag t : Nat) (h : 30 < t) : teilbetrag betrag t = none := by
  simp [teilbetrag, Nat.not_le.mpr h]

/-- Beispiel: 20 Tage von 150 000 Cent ergeben 100 000 Cent; 19 Tage 95 000 Cent; 31 Tage gar nichts. -/
example : teilbetrag 150000 20 = some 100000 ∧ teilbetrag 150000 19 = some 95000 ∧ teilbetrag 150000 31 = none := by
  decide

/-- § 18 Abs 2 RPG: Solange die Fähigkeiten nach § 9 Abs 5 fehlen (Eingabe `faehig = false`), nur die Hälfte. -/
def kuerzungStrafsachen (faehig : Bool) (betrag : Nat) : Nat :=
  if faehig then betrag else betrag / 2

/-- § 18 Abs 4 zweiter Satz: Schließt eine ausländische Leistung den Anspruch aus? Sie muss vergleichbar sein und entweder
    hinsichtlich der Ausgleichszulage inländischen Leistungen gleichgestellt sein oder insgesamt monatlich mindestens den
    Ausgleichszulagenrichtsatz des § 293 Abs 1 lit a ASVG erreichen. Die Beträge (Cent) sind Eingaben; fehlt einer, zählt nur
    die Gleichstellung. -/
def auslandsLeistungSchliesstAus (vergleichbar gleichgestellt : Wertung) (monatlichCent richtsatzCent : Option Nat) : Wertung :=
  let richtsatz : Wertung := match monatlichCent, richtsatzCent with
    | some m, some r => Wertung.ofBool (decide (r ≤ m))
    | _, _ => .offen
  Wertung.und vergleichbar (Wertung.oder gleichgestellt richtsatz)

/-- Gleichgestellt genügt; sonst entscheidet die Höhe, auf den Cent an der Grenze; ohne Vergleichbarkeit kein Ausschluss. -/
example : auslandsLeistungSchliesstAus .ja .ja none none = .ja ∧
    auslandsLeistungSchliesstAus .ja .nein (some 100000) (some 100000) = .ja ∧
    auslandsLeistungSchliesstAus .ja .nein (some 99999) (some 100000) = .nein ∧
    auslandsLeistungSchliesstAus .ja .nein none (some 100000) = .offen ∧
    auslandsLeistungSchliesstAus .nein .ja none none = .nein := by decide

/-- Voller Kalendermonat ohne die Kürzungen nach § 12 Abs 2 und § 18 Abs 1 und 3. § 18 Abs 4: Ein Ruhegenuss, eine
    Pensionsleistung aus dem Alter oder die Erfüllung der Voraussetzungen dafür (inländisch, Eingabe als Tatsache) schließen den
    Anspruch aus (0 Cent), ebenso die ausländische Leistung des Satzes 2 (siehe
    `auslandsLeistungSchliesstAus`; ist sie offen, ist es auch der Betrag). `strafsachen`:
    der Monat ist ein Monat der Ausbildung in Strafsachen; nur dann greift § 18 Abs 2. `strafsachenFaehig`: Fähigkeiten nach § 9
    Abs 5; `behinderung`: durch eine körperliche Behinderung beeinträchtigt (dann ohne Fähigkeiten offen, Annahme 8). `stichtag`:
    Jahr des Kalendermonats. `none` heißt: vor 2024 nicht modelliert, sonst offen. -/
def monatsanspruch (stichtag : Nat) (pensionOderAnspruch : Bool) (auslaendisch : Wertung)
    (strafsachen strafsachenFaehig behinderung : Bool) (entgelt m : Nat) : Option Nat :=
  if stichtag < 2024 then none
  else if pensionOderAnspruch || auslaendisch == .ja then some 0
  else if auslaendisch == .offen then none
  else if strafsachen then
    if !strafsachenFaehig && behinderung then none
    else some (kuerzungStrafsachen strafsachenFaehig (monatsbetrag entgelt m))
  else some (monatsbetrag entgelt m)

/-- **Satz (Pension schließt aus):** Mit Pension oder Anspruch ist der Betrag ab 2024 immer 0. -/
theorem monatsanspruch_pension (j : Nat) (hj : 2024 ≤ j) (a : Wertung) (s f b : Bool) (e m : Nat) :
    monatsanspruch j true a s f b e m = some 0 := by
  simp [monatsanspruch, Nat.not_lt.mpr hj]

/-- **Satz (Halbierung nur in Strafsachen):** Ohne Ausbildung in Strafsachen bleibt es ab 2024 beim vollen Betrag, auch ohne
    Fähigkeiten. -/
theorem monatsanspruch_zivil (j : Nat) (hj : 2024 ≤ j) (f b : Bool) (e m : Nat) :
    monatsanspruch j false .nein false f b e m = some (monatsbetrag e m) := by
  simp [monatsanspruch, Nat.not_lt.mpr hj]

/-- Beispiele: Im siebten Monat mit 3 000 Euro: volle 1 500 Euro (Zivilsache), 750 Euro in Strafsachen ohne Fähigkeiten, 1 500
    Euro mit Fähigkeiten; im achten Monat in Strafsachen ohne Fähigkeiten 1 500 Euro. Mit Behinderung ohne Fähigkeiten offen.
    2023 gibt es keine Antwort. -/
example : monatsanspruch 2024 false .nein false false false 300000 7 = some 150000
    ∧ monatsanspruch 2024 false .nein true false false 300000 7 = some 75000
    ∧ monatsanspruch 2024 false .nein true true false 300000 7 = some 150000
    ∧ monatsanspruch 2024 false .nein true false false 300000 8 = some 150000
    ∧ monatsanspruch 2024 false .nein true false true 300000 7 = none
    ∧ monatsanspruch 2023 false .nein true false false 300000 7 = none
    ∧ monatsanspruch 2024 false .ja false false false 300000 7 = some 0
    ∧ monatsanspruch 2024 false .offen false false false 300000 7 = none := by
  decide

/-- Sonderzahlung auf den Anspruch: 750 Euro bei vollem Beitrag von 1 500 Euro, 375 Euro bei halbiertem, 0 ohne Anspruch. -/
example : (monatsanspruch 2024 false .nein false false false 300000 7).map sonderzahlung = some 75000
    ∧ (monatsanspruch 2024 false .nein true false false 300000 7).map sonderzahlung = some 37500
    ∧ (monatsanspruch 2024 true .nein false false false 300000 7).map sonderzahlung = some 0 := by
  decide

end AustrianLawLean.RPG.Ausbildungsbeitrag
