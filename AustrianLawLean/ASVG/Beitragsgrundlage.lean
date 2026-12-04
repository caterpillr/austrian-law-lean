import AustrianLawLean.EO.Existenzminimum

/-!
# Beitragsgrundlage, Höchstbeitragsgrundlage und Beiträge (§§ 44, 45, 49, 51, 108, 293 ASVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ASVG § 44 (`NOR40272322`), § 45
(`NOR12113450`), § 49 (`NOR40264389`), § 51 (`NOR40264337`), § 108 (`NOR40248131`), § 293
(`NOR40270820`); Verordnung BGBl. II Nr. 263/2025, Art. 1 § 1 (`NOR40272988`).

Zitate:
* **§ 44 Abs 1 ASVG:** „Grundlage für die Bemessung der allgemeinen Beiträge (allgemeine
  Beitragsgrundlage) ist für Pflichtversicherte, sofern im folgenden nichts anderes bestimmt wird, der
  im Beitragszeitraum gebührende auf Cent gerundete Arbeitsverdienst mit Ausnahme allfälliger
  Sonderzahlungen nach § 49 Abs. 2. Als Arbeitsverdienst in diesem Sinne gilt: 1. bei den
  pflichtversicherten Dienstnehmern und Lehrlingen das Entgelt im Sinne des § 49 Abs. 1, 3, 4 und 6;“
* **§ 45 Abs 1 ASVG:** „Die allgemeine Beitragsgrundlage, die im Durchschnitt des Beitragszeitraumes
  oder des Teiles des Beitragszeitraumes, in dem Beitragspflicht bestanden hat, auf den Kalendertag
  entfällt, darf die Höchstbeitragsgrundlage nicht überschreiten. Als Höchstbeitragsgrundlage gilt der
  gemäß § 108 Abs. 1 und 3 festgestellte Betrag. Umfaßt der Beitragszeitraum einen Kalendermonat und
  hat für den ganzen Kalendermonat Beitragspflicht bestanden, so ist bei der Anwendung der
  Höchstbeitragsgrundlage der Beitragszeitraum jedenfalls mit 30 Tagen anzusetzen.“
* **§ 45 Abs 2 Satz 1 ASVG:** „Übt der Pflichtversicherte gleichzeitig mehrere die Versicherungspflicht
  begründende Beschäftigungen aus, so ist bei der Bemessung der Beiträge in jedem einzelnen
  Beschäftigungsverhältnis die Höchstbeitragsgrundlage zu berücksichtigen.“
* **§ 49 Abs 1 ASVG:** „Unter Entgelt sind die Geld- und Sachbezüge zu verstehen, auf die der
  pflichtversicherte Dienstnehmer (Lehrling) aus dem Dienst(Lehr)verhältnis Anspruch hat oder die er
  darüber hinaus auf Grund des Dienst(Lehr)verhältnisses vom Dienstgeber oder von einem Dritten
  erhält.“
* **§ 49 Abs 2 ASVG:** „Sonderzahlungen, das sind Bezüge im Sinne des Abs. 1, die in größeren Zeiträumen
  als den Beitragszeiträumen gewährt werden, wie zum Beispiel ein 13. oder 14. Monatsbezug,
  Weihnachts- oder Urlaubsgeld, Gewinnanteile oder Bilanzgeld, sind als Entgelt nur nach Maßgabe der
  Bestimmungen des § 54 und der sonstigen Bestimmungen dieses Bundesgesetzes, in denen die
  Sonderzahlungen ausdrücklich erfaßt werden, zu berücksichtigen.“
* **§ 51 Abs 1 Z 2 und 3 ASVG:** „2. in der Unfallversicherung 1,1% der allgemeinen Beitragsgrundlage;
  3. in der Pensionsversicherung 22,8% der allgemeinen Beitragsgrundlage.“ Und Z 1 lit f: „für die
  übrigen Vollversicherten 7,65%“ (Krankenversicherung).
* **§ 51 Abs 3 ASVG:** „Unbeschadet des § 53 sind die Beiträge nach Abs. 1 – mit Ausnahme des Beitrages
  zur Unfallversicherung, der zur Gänze vom Dienstgeber zu zahlen ist – vom Versicherten und seinem
  Dienstgeber anteilig zu tragen, und zwar wie folgt: 1. In der Krankenversicherung a) […] c) der in
  Abs. 1 Z 1 lit. c, e und f genannten Personen beläuft sich der Beitragsteil des/der Versicherten auf
  3,87%, des Dienstgebers/der Dienstgeberin auf 3,78%, […] 2. in der Pensionsversicherung beläuft sich
  der Beitragsteil des (der) Versicherten auf 10,25%, des Dienstgebers auf 12,55% der allgemeinen
  Beitragsgrundlage.“
* **§ 108 Abs 3 Satz 1 und 3 ASVG:** „Im Jahr 2016 beläuft sich die Höchstbeitragsgrundlage für den
  Kalendertag auf 155 Euro (Anm. 2) , vervielfacht mit der Aufwertungszahl für das Jahr 2016 und
  zuzüglich von 3 Euro.“ Und: „Die Höchstbeitragsgrundlage ist auf den vollen Eurobetrag zu runden.“
  Die Anmerkung nennt: „gemäß BGBl. II Nr. 263/2025 für 2026: 231,00 €“.
* **Art. 1 § 1 Z 2 der Verordnung BGBl. II Nr. 263/2025:** „die tägliche Höchstbeitragsgrundlage auf
  Grund des § 108 Abs. 3 ASVG mit 231,00 €;“
* **§ 293 Abs 1 lit a ASVG:** „Der Richtsatz beträgt unbeschadet des Abs. 2 a) für Pensionsberechtigte
  aus eigener Pensionsversicherung, aa) wenn sie mit dem Ehegatten/der Ehegattin oder dem/der
  eingetragenen Partner/in, der/die seinen/ihren rechtmäßigen Aufenthalt im Inland hat, im gemeinsamen
  Haushalt leben 1751,56 € (Anm. 1) , bb) wenn die Voraussetzungen nach sublit. aa nicht zutreffen
  1 110,26 € (Anm. 2) ,“ Die Anmerkungen nennen für 2026: „2 064,12 €“ (aa) und „1 308,39 €“ (bb).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "ASVG §49 Abs1" --gericht Vwgh` (656 Treffer, die ersten zehn gesehen):
VwGH 3. 7. 2026, Ra 2025/08/0048 (ECLI:AT:VWGH:2026:RA2025080048.L18), wörtlich: „Vom Entgeltbegriff
des § 49 ASVG erfasst werden alle Leistungen, auf die - im Gegenzug für die Arbeitsleistung - ein
Anspruch des Dienstnehmers besteht (Anspruchslohn) sowie auch ein allenfalls tatsächlich geleistetes
höheres Arbeitsentgelt“. Das Modell nimmt das Entgelt als Eingabewert; welche Bezüge dazugehören, ist
nicht modelliert.

## Befunde

* **Ab der Höchstbeitragsgrundlage kostet mehr Verdienst nichts mehr (`ueber_hoechstgrundlage_gleich`):**
  Die allgemeine Beitragsgrundlage eines vollen Monats ist höchstens das 30fache von 231 Euro, also
  6 930 Euro (2026); wer mehr verdient, zahlt aus dem Mehrverdienst keine laufenden Beiträge. Sie
  steigt nie, wenn das Entgelt sinkt (`beitragsgrundlage_monoton`).
* **Jede Beschäftigung hat ihre eigene Grenze (`zwei_jobs_je_einzeln`):** Bei zwei Beschäftigungen mit
  je 5 000 Euro ergibt sich eine Beitragsgrundlage von zusammen 10 000 Euro, über der Grenze eines
  einzelnen Monats von 6 930 Euro (§ 45 Abs 2 Satz 1). Dass die Beiträge später teilweise erstattet
  werden können, ist nicht modelliert.
* **Anteile ergeben das Ganze (`anteile_summe`):** 3,87 und 3,78 Prozent sind 7,65 Prozent
  (Krankenversicherung), 10,25 und 12,55 sind 22,8 Prozent (Pensionsversicherung). Auf Cent gerundet
  können die Teile zusammen einen Cent weniger als das Ganze ergeben (`rundung_anteile`,
  `anteile_nie_mehr_als_ganzes`); das Gesetz regelt die Rundung im zitierten Text nicht.
* **Sonderzahlungen zählen nicht zur laufenden Grundlage (`sonderzahlung_nicht_laufend`).**

**Annahmen:** (1) Beträge in Cent, Prozentsätze in Hundertstel Prozent (Basispunkten). (2) Beiträge
werden abgerundet; der Normtext sagt dazu nichts (Annahme). (3) Die Höchstbeitragsgrundlage für 2027
steht nicht im RIS-Text und ist ein Parameter (`hbgTag`); 2026 sind es 231 Euro. (4) „Auf den
Kalendertag entfällt im Durchschnitt“ wird als `Beitragsgrundlage ≤ hbgTag · Tage` gerechnet (gleich
gerechnet, ohne Rundung des Tagesdurchschnitts).

## Nicht modelliert

* Beiträge zur Arbeitslosenversicherung (AMPFG), Wohnbauförderung, Mitarbeitervorsorge,
  Arbeiterkammerumlage; Beitragsgruppen mit anderen Sätzen (Lehrlinge, Pensionisten, Ausnahmen des § 51
  Abs 1 Z 1 lit g, Abs 4 und Abs 5), Beitragssatzänderungen bei Altersgrenzen und die Beitragszuschläge.
* Sonderzahlungen: Höchstbeitragsgrundlage und Beitragssatz der Sonderzahlungen (§ 54, § 51 Abs 1 Z 1
  lit f Sonderzahlungen), die Regeln der Entgeltbestandteile (§ 49 Abs 3 bis 6, 8, 9), die Fälligkeit.
* Freie Dienstnehmer (monatliche Höchstbeitragsgrundlage nach § 45 Abs 3), die Beitragsgrundlagen für
  Selbständige.
* Der Aufwertungsmechanismus (§ 108 Abs 3 Satz 2, Aufwertungszahl); die Ausgleichszulage selbst
  (Richtsatz abzüglich Nettoeinkommen, § 292 ASVG): zitiert werden nur die Richtsätze, weil AlVG und APG
  auf sie verweisen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ASVG.Beitragsgrundlage

/-- Die tägliche Höchstbeitragsgrundlage für 2026 in Cent (Art. 1 § 1 Z 2 der Verordnung
    BGBl. II Nr. 263/2025; § 108 Abs 3 ASVG): 231,00 Euro. Jährlich neu festgestellt (Parameter). -/
def hbgTag2026 : Nat := 23100

/-- Entgelt eines Beitragszeitraums in Cent, getrennt nach laufendem Entgelt und Sonderzahlungen
    (§ 49 Abs 1 und 2 ASVG). -/
structure Entgelt where
  /-- Laufendes Entgelt des Beitragszeitraums. -/
  laufend : Nat
  /-- Sonderzahlungen (13. und 14. Monatsbezug u. a.). -/
  sonderzahlung : Nat := 0
  deriving DecidableEq, Repr

/-- Die allgemeine Beitragsgrundlage (§ 44 Abs 1 mit § 45 Abs 1 ASVG) für einen Beitragszeitraum mit
    `tage` Tagen Beitragspflicht (30 bei vollem Kalendermonat): das laufende Entgelt ohne
    Sonderzahlungen, höchstens die Höchstbeitragsgrundlage mal Tage. -/
def beitragsgrundlage (hbgTag tage : Nat) (e : Entgelt) : Nat := min e.laufend (hbgTag * tage)

/-- Beitragsgrundlage eines vollen Kalendermonats (30 Tage, § 45 Abs 1 Satz 3). -/
def beitragsgrundlageMonat (hbgTag : Nat) (e : Entgelt) : Nat := beitragsgrundlage hbgTag 30 e

/-- Mehrere Beschäftigungen (§ 45 Abs 2 Satz 1): Die Höchstbeitragsgrundlage gilt in jedem einzelnen
    Beschäftigungsverhältnis; die Summe der Beitragsgrundlagen ist die Summe der einzelnen. -/
def summeBeitragsgrundlagen (hbgTag : Nat) (es : List Entgelt) : Nat :=
  (es.map (beitragsgrundlageMonat hbgTag)).foldl (· + ·) 0

/-- Beitrag in Cent aus einer Beitragsgrundlage und einem Satz in Basispunkten (Hundertstel Prozent);
    abgerundet (Annahme, der Normtext regelt die Rundung nicht). -/
def beitrag (bgl bp : Nat) : Nat := bgl * bp / 10000

/-- § 51 Abs 1 Z 1 lit f: Krankenversicherung 7,65 %. -/
def kvGesamt : Nat := 765
/-- § 51 Abs 3 Z 1 lit c: Krankenversicherung, Beitragsteil des Versicherten 3,87 %. -/
def kvDn : Nat := 387
/-- § 51 Abs 3 Z 1 lit c: Krankenversicherung, Beitragsteil des Dienstgebers 3,78 %. -/
def kvDg : Nat := 378
/-- § 51 Abs 1 Z 3: Pensionsversicherung 22,8 %. -/
def pvGesamt : Nat := 2280
/-- § 51 Abs 3 Z 2: Pensionsversicherung, Beitragsteil des Versicherten 10,25 %. -/
def pvDn : Nat := 1025
/-- § 51 Abs 3 Z 2: Pensionsversicherung, Beitragsteil des Dienstgebers 12,55 %. -/
def pvDg : Nat := 1255
/-- § 51 Abs 1 Z 2 und Abs 3: Unfallversicherung 1,1 %, ganz vom Dienstgeber. -/
def uv : Nat := 110

/-- Der Richtsatz nach § 293 Abs 1 lit a sublit bb ASVG für 2026 (alleinstehend), in Cent:
    1 308,39 Euro (dieselbe Zahl wie `EO.Existenzminimum.richtsatz2026`). -/
def richtsatzAlleinstehend2026 : Nat := EO.Existenzminimum.richtsatz2026

/-- Der Richtsatz nach § 293 Abs 1 lit a sublit aa ASVG für 2026 (im gemeinsamen Haushalt mit dem
    Ehegatten oder eingetragenen Partner), in Cent: 2 064,12 Euro. -/
def richtsatzPaar2026 : Nat := 206412

/-- Befund: Die Beitragsteile ergeben die Gesamtsätze (Krankenversicherung und Pensionsversicherung). -/
theorem anteile_summe : kvDn + kvDg = kvGesamt ∧ pvDn + pvDg = pvGesamt := by
  decide

/-- Befund: Die Beitragsgrundlage eines vollen Monats 2026 ist höchstens 6 930 Euro; wer mehr verdient,
    hat genau diese Grundlage. -/
theorem ueber_hoechstgrundlage_gleich (e : Entgelt) (h : 693000 ≤ e.laufend) :
    beitragsgrundlageMonat hbgTag2026 e = 693000 := by
  simp only [beitragsgrundlageMonat, beitragsgrundlage, hbgTag2026]
  omega

/-- Befund: Mehr laufendes Entgelt führt nie zu einer niedrigeren Beitragsgrundlage (und sie liegt nie
    über der Höchstbeitragsgrundlage mal Tage). -/
theorem beitragsgrundlage_monoton (hbgTag tage : Nat) (e e' : Entgelt) (h : e.laufend ≤ e'.laufend) :
    beitragsgrundlage hbgTag tage e ≤ beitragsgrundlage hbgTag tage e' ∧
      beitragsgrundlage hbgTag tage e ≤ hbgTag * tage := by
  simp only [beitragsgrundlage]
  omega

/-- Befund: Sonderzahlungen gehören nicht zur laufenden allgemeinen Beitragsgrundlage; sie ändern sie
    nicht. -/
theorem sonderzahlung_nicht_laufend (hbgTag tage laufend s : Nat) :
    beitragsgrundlage hbgTag tage { laufend := laufend, sonderzahlung := s } =
      beitragsgrundlage hbgTag tage { laufend := laufend } := by
  rfl

/-- Befund: Bei zwei Beschäftigungen mit je 5 000 Euro im Monat beträgt die Summe der
    Beitragsgrundlagen 10 000 Euro, mehr als die Höchstbeitragsgrundlage des Monats (6 930 Euro). -/
theorem zwei_jobs_je_einzeln :
    summeBeitragsgrundlagen hbgTag2026 [{ laufend := 500000 }, { laufend := 500000 }] = 1000000 ∧
    693000 < summeBeitragsgrundlagen hbgTag2026 [{ laufend := 500000 }, { laufend := 500000 }] := by
  decide

/-- Befund: Auf Cent abgerundet sind die Beitragsteile von Versichertem und Dienstgeber zusammen nie
    mehr als der Gesamtbeitrag (Krankenversicherung und Pensionsversicherung). -/
theorem anteile_nie_mehr_als_ganzes (bgl : Nat) :
    beitrag bgl kvDn + beitrag bgl kvDg ≤ beitrag bgl kvGesamt ∧
    beitrag bgl pvDn + beitrag bgl pvDg ≤ beitrag bgl pvGesamt := by
  simp only [beitrag, kvDn, kvDg, kvGesamt, pvDn, pvDg, pvGesamt]
  omega

/-- Befund: Die Rundung kann den Unterschied von einem Cent verursachen: Bei einer Grundlage von
    1 Euro ergeben 3,87 % und 3,78 % je 3 Cent, 7,65 % aber 7 Cent. -/
theorem rundung_anteile :
    beitrag 100 kvDn + beitrag 100 kvDg = 6 ∧ beitrag 100 kvGesamt = 7 := by
  decide

/-- Beispiel (Nicht-Leerheit): 3 000 Euro laufend und 3 000 Euro Sonderzahlung in einem Monat:
    Grundlage 3 000 Euro; Pensionsversicherung 307,50 Euro Versicherter, 376,50 Euro Dienstgeber;
    Unfallversicherung 33 Euro; bei 8 000 Euro greift die Höchstbeitragsgrundlage (6 930 Euro); bei 10
    Tagen Beitragspflicht liegt sie bei 2 310 Euro: 100 Euro bleiben 100 Euro, 4 000 Euro werden auf
    2 310 Euro gedeckelt. -/
example :
    beitragsgrundlageMonat hbgTag2026 { laufend := 300000, sonderzahlung := 300000 } = 300000 ∧
    beitrag 300000 pvDn = 30750 ∧ beitrag 300000 pvDg = 37650 ∧ beitrag 300000 uv = 3300 ∧
    beitragsgrundlageMonat hbgTag2026 { laufend := 800000 } = 693000 ∧
    beitragsgrundlage hbgTag2026 10 { laufend := 10000 } = 10000 ∧
    beitragsgrundlage hbgTag2026 10 { laufend := 400000 } = 231000 := by
  decide

end AustrianLawLean.ASVG.Beitragsgrundlage
