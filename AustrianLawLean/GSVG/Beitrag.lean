import AustrianLawLean.GSVG.Beitragsgrundlage

/-!
# Beiträge der gewerblich Selbständigen: Sätze, Nachbemessung, Gutschrift (§§ 27, 27f GSVG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. GSVG § 27 bis 31. Dezember 2026
(`NOR40218736`), § 27f bis 31. Dezember 2026 (`NOR40244697`).

Ab 1. Jänner 2027 gelten § 27 in `NOR40281004` und § 27f in `NOR40280102`. Beide Fassungen sind modelliert (Muster
`Aenderungen`); die Zuordnung der Stellen folgt der bis 31. Dezember 2026 geltenden. Die Beitragsgrundlage steht in
`GSVG.Beitragsgrundlage`.

Zitate:
* **§ 27 Abs 1 GSVG (beide Fassungen):** „Die Pflichtversicherten nach § 2 Abs. 1 haben für die Dauer der
  Pflichtversicherung 1. als Beitrag zur Krankenversicherung 7,65%, 2. als Beitrag zur Pensionsversicherung
  22,8% der Beitragsgrundlage zu leisten.“
* **§ 27 Abs 1a GSVG (beide Fassungen):** „Der Beitrag zur Krankenversicherung nach Abs. 1 Z 1 wird aufgebracht
  1. durch Leistungen der Pflichtversicherten in der Höhe von 6,8 % der Beitragsgrundlage; 2. durch eine
  Leistung des Bundes in der Höhe von 0,85 % der Beitragsgrundlage.“
* **§ 27 Abs 2 GSVG (beide Fassungen):** „Der Beitrag zur Pensionsversicherung nach Abs. 1 Z 2 wird aufgebracht
  1. durch Leistungen der Pflichtversicherten in der Höhe von 18,5 % der Beitragsgrundlage; 2. durch eine
  Leistung aus dem Steueraufkommen der Pflichtversicherten in der Höhe von 4,3 % der Beitragsgrundlage.“
* **§ 27 Abs 3 Satz 1 GSVG:** „Für den Kalendermonat, in dem die Pflichtversicherung beginnt, ist der volle
  Beitrag zu leisten.“
* **§ 27 Abs 5 GSVG:** „Kommt der Pflichtversicherte seiner Auskunftspflicht gemäß § 22 nicht rechtzeitig nach,
  so hat er, solange er dieser Pflicht nicht nachkommt, einen von der Höchstbeitragsgrundlage (§ 25 Abs. 5)
  bemessenen Beitrag zu leisten. Bei nachträglicher Erfüllung der Auskunftspflicht ändert sich der Beitrag auf
  jenen Betrag, der bei ihrer rechtzeitigen Erfüllung anzuwenden gewesen wäre.“
* **§ 27 Abs 6 GSVG bis 31. Dezember 2026 (`NOR40218736`):** „Abweichend von Abs. 2 ist für Personen, deren
  Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 143a, § 5 Abs. 4 APG), für
  jeden für diese Erhöhung zu berücksichtigenden Monat die Hälfte des auf die pflichtversicherte Person
  entfallenden Beitragsteiles aus Mitteln der Pensionsversicherung zu zahlen.“
* **§ 27 Abs 6 GSVG ab 1. Jänner 2027 (`NOR40281004`):** „Abweichend von Abs. 2 Z 1 ist für Personen, 1. deren
  Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 143a, § 5 Abs. 4 APG) für
  jeden für diese Erhöhung zu berücksichtigenden Monat oder 2. die neben dem Bezug einer Pensionsleistung aus
  eigener Pensionsversicherung ab dem Monatsersten nach Erreichung des Regelpensionsalters eine die
  Pflichtversicherung nach diesem Bundesgesetz begründende Erwerbstätigkeit ausüben, der auf die
  pflichtversicherte Person entfallende Beitragsteil in der Höhe von 10,18% der Beitragsgrundlage durch
  Leistungen der pflichtversicherten Person und in der Höhe von 8,32% der Beitragsgrundlage aus Mitteln der
  Pensionsversicherung zu zahlen.“
* **§ 27f Abs 1 GSVG (beide Fassungen):** „Personen, die am 31. Mai des laufenden Kalenderjahres nach den §§ 2
  Abs. 1 Z 1 bis 4, 3 Abs. 1 Z 2, 14a oder 14b in der Krankenversicherung pflicht- oder selbstversichert sind,
  haben Anspruch auf eine Gutschrift von Krankenversicherungsbeiträgen, sofern deren monatliche
  Beitragsgrundlage in der Krankenversicherung zu diesem Zeitpunkt 2 900,00 Euro nicht übersteigt.“
* **§ 27f Abs 2 GSVG bis 31. Dezember 2026 (`NOR40244697`):** „Der auf die anspruchsberechtigten Personen
  entfallende Pauschalbetrag beträgt 1. bei einer Beitragsgrundlage bis 500,00 Euro 90,00 Euro; 2. bei einer
  Beitragsgrundlage von 500,01 bis 600 Euro 110,00 Euro;“ und weiter in 21 Stufen bis „14. bei einer
  Beitragsgrundlage von 1 700,01 bis 1 800,00 Euro 315,00 Euro;“ (Höchstwert) und „21. bei einer
  Beitragsgrundlage von 2 400,01 bis 2 900,00 Euro 60,00 Euro.“
* **§ 27f Abs 2 GSVG ab 1. Jänner 2027 (`NOR40280102`):** „Der auf die anspruchsberechtigten Personen
  entfallende Pauschalbetrag beträgt 1. bei einer Beitragsgrundlage bis 500,00 Euro 45,00 Euro; 2. bei einer
  Beitragsgrundlage von 500,01 bis 600 Euro 55,00 Euro;“ und weiter in denselben 21 Stufen bis „14. bei einer
  Beitragsgrundlage von 1 700,01 bis 1 800,00 Euro 157,50 Euro;“ und „21. bei einer Beitragsgrundlage von
  2 400,01 bis 2 900,00 Euro 30,00 Euro.“
* **§ 27f Abs 4 GSVG:** „Die Prüfung des Vorliegens der Voraussetzungen erfolgt jeweils zum 1. Juni.
  Nachträgliche Sachverhaltsänderungen sowie Änderungen der Beitragsgrundlage haben keinen Einfluss auf den
  Anspruch bzw. die Höhe der Beitragsgutschrift.“ Nach dem Inhaltsverzeichnis des GSVG im RIS tritt § 27f mit
  Ablauf des 31. Dezember 2027 außer Kraft.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "GSVG §27" --gericht Vwgh --text` (13 Treffer, die ersten zehn gesehen): keine Entscheidung zur Höhe der
Sätze, zu § 27 Abs 6 oder zur Gutschrift nach § 27f. VwGH 30. 6. 2025, Ra 2022/08/0133 (ECLI:AT:VWGH:2025:RA2022080133.L06),
Stammrechtssatz: Der Umstand, dass eine Person nicht während eines ganzen Beitragsjahres pflichtversichert ist, sei für die
Beitragspflicht nach § 27 GSVG von Bedeutung, nicht aber für die Ermittlung der Beitragsgrundlage nach § 25 Abs 1 GSVG (siehe
`GSVG.Beitragsgrundlage`). Das Modell rechnet je Beitragsmonat; wann die Beitragspflicht beginnt und endet (§ 27 Abs 3 und 4), ist
nicht modelliert.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt. Auf eine Novelle weist der Befund `aufschub_2027_hoeher` hin
(Fassungsvergleich, kein Widerspruch von Gerichten).

## Befunde

* **Selbständige tragen 25,3 Prozent selbst, der Bund 5,15 Prozent (`saetze_summe`):** Krankenversicherung 6,8 und
  0,85 Prozent ergeben 7,65, Pensionsversicherung 18,5 und 4,3 Prozent ergeben 22,8 Prozent, zusammen 30,45 Prozent.
  Auf Cent abgerundet können die Teile einen Cent weniger als das Ganze ergeben (`teile_nie_mehr_als_ganzes`).
* **Höchst- und Mindestbeitrag 2026 (`hoechstbeitrag2026`, `mindestbeitrag2026`):** Auf der Höchstbeitragsgrundlage
  von 8 085 Euro zahlt der Selbständige im Monat 549,78 Euro Krankenversicherung und 1 495,72 Euro
  Pensionsversicherung, zusammen 2 045,50 Euro; auf der Mindestbeitragsgrundlage von 551,10 Euro 37,47 Euro und
  101,95 Euro, zusammen 139,42 Euro. Die Unfallversicherung kommt dazu (`ASVG.Unfallversicherungsbeitrag`). Die
  Beträge hängen an der Rundungsannahme (Annahme 2): Die Beitragstabelle der SVS für 2026 (Wegweiser, kein Beleg)
  nennt für die Krankenversicherung 37,48 und 549,79 Euro, je einen Cent mehr; weder Abrunden noch kaufmännisches
  Runden des Modells ergibt diese Werte, warum sie abweichen, ist nicht geklärt (Issue-Kandidat, Review AP 121).
* **Die Eigenleistung steigt nie, wenn die Beitragsgrundlage sinkt (`selbst_monoton`)**, und eine Nachbemessung
  gleicht den Unterschied zwischen vorläufigem und endgültigem Beitrag aus (`nachbemessung_nullsumme`): Ist die
  endgültige Grundlage höher, ist nachzuzahlen (`nachzahlung_vorzeichen`), ist sie niedriger, gibt es eine Gutschrift.
  Beispiel: vorläufig 3 000, endgültig 4 000 Euro im Monat über zwölf Monate ergibt 3 036 Euro Nachzahlung
  (`nachbemessung_beispiel`).
* **Ohne Auskunft Beitrag aus der Höchstgrundlage (`auskunft_hoechst`):** § 27 Abs 5 verlangt den Beitrag aus der
  Höchstbeitragsgrundlage; die nachträgliche Auskunft stellt den Betrag nach der richtigen Grundlage her.
* **Aufschub der Pension (`aufschub_2026_haelfte`, `aufschub_2027_summe`, `aufschub_2027_hoeher`):** Bis 31. Dezember
  2026 zahlt die Pensionsversicherung die Hälfte des Eigenanteils von 18,5 Prozent (9,25 Prozent), die Person
  selbst 9,25 Prozent. Ab 1. Jänner 2027 sind es für den Aufschub und für die Erwerbstätigkeit neben einer Pension ab dem
  Monatsersten nach dem Regelpensionsalter 10,18 Prozent von der Person und 8,32 Prozent aus Mitteln der
  Pensionsversicherung; zusammen weiter 18,5 Prozent. Für die Aufschubfälle zahlt die Person damit 0,93
  Prozentpunkte mehr als bisher (Lesart: „der auf die pflichtversicherte Person entfallende Beitragsteil“ ist
  der Eigenanteil von 18,5 Prozent nach Abs 2 Z 1; der Anteil des Bundes von 4,3 Prozent bleibt unberührt).
* **Gutschrift von Krankenversicherungsbeiträgen halbiert sich 2027 (`tabelle_halbiert`, `gutschrift_2026_beispiel`):**
  Bei Beitragsgrundlagen bis 2 900 Euro (Stichtag 31. Mai) 2026 zwischen 60 und 315 Euro, 2027 zwischen 30 und 157,50
  Euro; wer über 2 900 Euro liegt, erhält nichts (`gutschrift_ueber_grenze`). Ab 2028 gibt es keine Gutschrift mehr
  (§ 27f tritt mit Ablauf des 31. Dezember 2027 außer Kraft, `gutschrift_2028`). Mindestbeitragsgrundlage 2026:
  110 Euro, 2027: 55 Euro.

**Annahmen:** (1) Beträge in Cent, Sätze in Hundertstel Prozent (Basispunkten). (2) Jeder Beitragsteil (Eigenleistung
der Pflichtversicherten, Leistung des Bundes) wird für sich auf Cent abgerundet; der Normtext regelt die Rundung
für die Selbständigen nicht (das BSVG sagt in § 24 Abs 5 „auf Cent zu runden“ und kennt keine Art der Rundung, siehe
`BSVG.Beitrag`). (3) Die Aufschubfälle nach § 27 Abs 6 sind Eingabe (`aufschub`, `abs6`); die Hälfte „aus Mitteln der
Pensionsversicherung“ ist als Hälfte des Eigenanteils von 18,5 Prozent gelesen (Lesart). (4) Die Gutschrift 2026 und
2027 gilt für den Stichtag 31. Mai des jeweiligen Jahres; für andere Jahre gibt das Modell keinen Wert (0).

## Nicht modelliert

* Zusatzbeitrag und Teilversicherte: `GSVG.BeitraegeBesondere`; Pensionisten, freiwillig Versicherte, Bundesbeitrag:
  `GSVG.BeitraegeWeitere`; Fälligkeit, Zuschläge, Verzugszinsen: `GSVG.Faelligkeit`; Mehrfachversicherung:
  `GSVG.Mehrfachversicherung`.
* Die Beiträge zur Selbständigenvorsorge (BMSVG): 1,53 Prozent der Beitragsgrundlage stehen nicht im GSVG, sondern im
  BMSVG; dieses Gesetz ist in diesem Paket nicht gelesen.
* Unfallversicherungsbeitrag der Selbständigen: `ASVG.Unfallversicherungsbeitrag`; Arbeitslosenversicherung:
  `AMPFG.Arbeitslosenversicherung`.

@nicht-modelliert 10008422/p27/abs1a/s1: Bevorschussung der Bundesleistung nach Kassenlage, keine Rechtsfolge für Versicherte
@nicht-modelliert 10008422/p27/abs2/s1: Wer die Partnerleistung trägt (der Bund) und ihre Bevorschussung; Höhe in pvBund
@nicht-modelliert 10008422/p27f/abs3: Ersatz der Aufwendungen durch den Bund an den Träger, keine Folge für Versicherte

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Paket 2 (31. 12. 2026): `tools/mutiere.py` mit `--def` auf die neuen Definitionen, keine Überlebenden. `bgl27f` hat keinen
gültigen Mutanten.

-/

-- Modultabelle: § 27 GSVG (Sätze 2026 und ab 2027, Aufschub nach Abs 6), § 27f (Beitragsgutschrift 2026 und 2027), Nachbemessung, VwGH Ra 2022/08/0133 | `hoechstbeitrag2026`, `mindestbeitrag2026`, `selbst_monoton`, `nachbemessung_nullsumme`, `nachbemessung_beispiel`, `auskunft_hoechst`, `aufschub_2026_haelfte`, `aufschub_2027_hoeher`, `tabelle_halbiert`, `gutschrift_2026_beispiel`, `gutschrift_2028`

namespace AustrianLawLean.GSVG.Beitrag

open AustrianLawLean.ASVG

/-- Beitrag in Cent aus Beitragsgrundlage und Satz in Basispunkten, abgerundet (`ASVG.Beitragsgrundlage.beitrag`). -/
def beitrag (bgl bp : Nat) : Nat := ASVG.Beitragsgrundlage.beitrag bgl bp

/-- § 27 Abs 1 Z 1: Krankenversicherung gesamt 7,65 %.
    @key 10008422/p27/abs1/z1
    @key 10008422/p27/abs1/satz1
    @key 10008422/p27/abs1/s1/satz1 -/
def kvGesamt : Nat := 765
/-- § 27 Abs 1a Z 1: Eigenleistung der Pflichtversicherten in der Krankenversicherung 6,8 %.
    @key 10008422/p27/abs1a/satz1
    @key 10008422/p27/abs1a/z1 -/
def kvSelbst : Nat := 680
/-- § 27 Abs 1a Z 2: Leistung des Bundes in der Krankenversicherung 0,85 %.
    @key 10008422/p27/abs1a/z2 -/
def kvBund : Nat := 85
/-- § 27 Abs 1 Z 2: Pensionsversicherung gesamt 22,8 %.
    @key 10008422/p27/abs1/z2 -/
def pvGesamt : Nat := 2280
/-- § 27 Abs 2 Z 1: Eigenleistung der Pflichtversicherten in der Pensionsversicherung 18,5 %.
    @key 10008422/p27/abs2/satz1
    @key 10008422/p27/abs2/z1 -/
def pvSelbst : Nat := 1850
/-- § 27 Abs 2 Z 2: Leistung des Bundes (Steueraufkommen der Pflichtversicherten) 4,3 %.
    @key 10008422/p27/abs2/z2 -/
def pvBund : Nat := 430

/-- Eigenleistung der Pflichtversicherten (KV und PV) in Cent aus einer Beitragsgrundlage: jeder Teil für sich
    abgerundet (Annahme). -/
def selbst (bgl : Nat) : Nat := beitrag bgl kvSelbst + beitrag bgl pvSelbst

/-- Leistung des Bundes (KV und PV) in Cent aus einer Beitragsgrundlage, jeder Teil abgerundet. -/
def bund (bgl : Nat) : Nat := beitrag bgl kvBund + beitrag bgl pvBund

/-- § 27 Abs 6 GSVG bis 31. Dezember 2026: Pensionsversicherungsbeitrag der Person in Cent, aufgeteilt in den
    Teil, den sie selbst zahlt, und den Teil aus Mitteln der Pensionsversicherung. -/
structure PvTeil where
  /-- Zahlt die Person selbst. -/
  selbst : Nat
  /-- Zahlt die Pensionsversicherung für die Person („aus Mitteln der Pensionsversicherung“). -/
  ausMitteln : Nat
  deriving DecidableEq, Repr

/-- § 27 Abs 6 GSVG bis 31. Dezember 2026: Bei aufgeschobener Alterspension (`aufschub`) für jeden Monat der
    Erhöhung die Hälfte des Eigenanteils (18,5 %, also 9,25 %) aus Mitteln der Pensionsversicherung (Lesart); sonst
    zahlt die Person 18,5 %.
    @key 10008422/p27/abs6 -/
def pvPerson2026 (aufschub : Bool) (bgl : Nat) : PvTeil :=
  if aufschub then ⟨beitrag bgl 925, beitrag bgl 925⟩ else ⟨beitrag bgl pvSelbst, 0⟩

/-- § 27 Abs 6 GSVG ab 1. Jänner 2027: Für Personen nach Z 1 (Aufschub) oder Z 2 (Erwerbstätigkeit neben eigener
    Pension ab dem Monatsersten nach Erreichung des Regelpensionsalters), Parameter `abs6`, zahlt die Person
    10,18 % selbst und 8,32 % kommen aus Mitteln der Pensionsversicherung; sonst 18,5 % selbst. -/
def pvPerson2027 (abs6 : Bool) (bgl : Nat) : PvTeil :=
  if abs6 then ⟨beitrag bgl 1018, beitrag bgl 832⟩ else ⟨beitrag bgl pvSelbst, 0⟩

/-- Nachbemessung (§ 25 Abs 6, § 25a GSVG): Unterschied zwischen dem Beitrag aus der endgültigen und dem aus der
    vorläufigen Beitragsgrundlage, für `monate` Monate (Eigenleistung der Pflichtversicherten, Cent):
    positiv ist nachzuzahlen, negativ gutzuschreiben. -/
def nachbemessung (vorl endg monate : Nat) : Int := (monate * selbst endg : Nat) - (monate * selbst vorl : Nat)

/-- § 27 Abs 5 GSVG: Ohne Auskunft wird der Beitrag aus der Höchstbeitragsgrundlage (`hoechst`) bemessen.
    @key 10008422/p27/abs5/satz1
    @key 10008422/p27/abs5/satz2 -/
def bglOhneAuskunft (hoechst : Nat) (auskunftErteilt : Bool) (bgl : Nat) : Nat :=
  if auskunftErteilt then bgl else hoechst

/-- § 27f Abs 2 GSVG bis 31. Dezember 2026: 21 Stufen (obere Grenze der Beitragsgrundlage, Pauschalbetrag) in
    Cent.
    @key 10008422/p27f/abs2 -/
def tabelle2026 : List (Nat × Nat) :=
  [(50000, 9000), (60000, 11000), (70000, 13000), (80000, 15000), (90000, 17000), (100000, 19000),
   (110000, 21000), (120000, 21000), (130000, 22500), (140000, 24000), (150000, 26000), (160000, 28000),
   (170000, 29500), (180000, 31500), (190000, 31000), (200000, 28000), (210000, 24500), (220000, 20000),
   (230000, 15500), (240000, 10500), (290000, 6000)]

/-- § 27f Abs 2 GSVG ab 1. Jänner 2027: dieselben 21 Stufen mit halben Beträgen. -/
def tabelle2027 : List (Nat × Nat) :=
  [(50000, 4500), (60000, 5500), (70000, 6500), (80000, 7500), (90000, 8500), (100000, 9500),
   (110000, 10500), (120000, 10500), (130000, 11250), (140000, 12000), (150000, 13000), (160000, 14000),
   (170000, 14750), (180000, 15750), (190000, 15500), (200000, 14000), (210000, 12250), (220000, 10000),
   (230000, 7750), (240000, 5250), (290000, 3000)]

/-- Der Pauschalbetrag der Tabelle für eine monatliche Beitragsgrundlage in der Krankenversicherung (Cent): die
    erste Stufe, deren obere Grenze die Grundlage nicht unterschreitet; über 2 900,00 Euro kein Anspruch (0).
    `versichertAm31Mai`: Pflicht- oder Selbstversicherung am Stichtag 31. Mai (§ 27f Abs 1).
    @key 10008422/p27f/abs1/satz1 -/
def gutschrift (tab : List (Nat × Nat)) (versichertAm31Mai : Bool) (bgl : Nat) : Nat :=
  if versichertAm31Mai && decide (bgl ≤ 290000) then ((tab.find? (fun p => decide (bgl ≤ p.1))).map (·.2)).getD 0
  else 0

/-- Die Gutschrift des Jahres `jahr` (nur 2026 und 2027; § 27f tritt nach dem Inhaltsverzeichnis im RIS mit Ablauf
    des 31. Dezember 2027 außer Kraft, für andere Jahre gibt das Modell 0). -/
def gutschriftFuer (jahr : Nat) (versichertAm31Mai : Bool) (bgl : Nat) : Nat :=
  if jahr = 2026 then gutschrift tabelle2026 versichertAm31Mai bgl
  else if jahr = 2027 then gutschrift tabelle2027 versichertAm31Mai bgl
  else 0

/-- Befund: Die Teile ergeben die Gesamtsätze; Selbständige tragen 25,3 %, der Bund 5,15 %, zusammen 30,45 %. -/
theorem saetze_summe :
    kvSelbst + kvBund = kvGesamt ∧ pvSelbst + pvBund = pvGesamt ∧
    kvSelbst + pvSelbst = 2530 ∧ kvBund + pvBund = 515 ∧ kvGesamt + pvGesamt = 3045 := by
  decide

/-- Befund: Auf Cent abgerundet sind die Teile zusammen nie mehr als das Ganze (KV, PV und beide zusammen). -/
theorem teile_nie_mehr_als_ganzes (bgl : Nat) :
    beitrag bgl kvSelbst + beitrag bgl kvBund ≤ beitrag bgl kvGesamt ∧
    beitrag bgl pvSelbst + beitrag bgl pvBund ≤ beitrag bgl pvGesamt ∧
    selbst bgl + bund bgl ≤ beitrag bgl (kvGesamt + pvGesamt) := by
  simp only [selbst, bund, beitrag, ASVG.Beitragsgrundlage.beitrag, kvSelbst, kvBund, kvGesamt, pvSelbst,
    pvBund, pvGesamt]
  omega

/-- Befund: Höchstbeitrag der Selbständigen 2026 im Monat: aus der Höchstbeitragsgrundlage von 8 085 Euro 549,78
    Euro Krankenversicherung, 1 495,72 Euro Pensionsversicherung, zusammen 2 045,50 Euro. -/
theorem hoechstbeitrag2026 :
    beitrag Beitragsgrundlage.hbgMonat2026 kvSelbst = 54978 ∧ beitrag Beitragsgrundlage.hbgMonat2026 pvSelbst = 149572 ∧
    selbst Beitragsgrundlage.hbgMonat2026 = 204550 := by
  decide

/-- Befund: Mindestbeitrag der Selbständigen 2026 im Monat: aus 551,10 Euro 37,47 Euro Krankenversicherung, 101,95
    Euro Pensionsversicherung, zusammen 139,42 Euro. -/
theorem mindestbeitrag2026 :
    beitrag Beitragsgrundlage.mindest2026 kvSelbst = 3747 ∧ beitrag Beitragsgrundlage.mindest2026 pvSelbst = 10195 ∧
    selbst Beitragsgrundlage.mindest2026 = 13942 := by
  decide

/-- Befund: Die Eigenleistung steigt nie, wenn die Beitragsgrundlage sinkt (Monotonie). -/
theorem selbst_monoton (a b : Nat) (h : a ≤ b) : selbst a ≤ selbst b := by
  have h1 : a * kvSelbst / 10000 ≤ b * kvSelbst / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right kvSelbst h)
  have h2 : a * pvSelbst / 10000 ≤ b * pvSelbst / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right pvSelbst h)
  simp only [selbst, beitrag, ASVG.Beitragsgrundlage.beitrag]
  omega

/-- Befund: Nachbemessung ist nullsummig: Stimmt die endgültige mit der vorläufigen Grundlage überein, ist nichts
    nachzuzahlen; vorläufiger Beitrag plus Nachbemessung ist der endgültige. -/
theorem nachbemessung_nullsumme (vorl endg monate : Nat) :
    (monate * selbst vorl : Nat) + nachbemessung vorl endg monate = (monate * selbst endg : Nat) ∧
    nachbemessung vorl vorl monate = 0 := by
  simp only [nachbemessung]
  omega

/-- Befund: Ist die endgültige Beitragsgrundlage höher als die vorläufige, ist nachzuzahlen (nie negativ); ist sie
    niedriger, gibt es eine Gutschrift (nie positiv). -/
theorem nachzahlung_vorzeichen (vorl endg monate : Nat) :
    (vorl ≤ endg → 0 ≤ nachbemessung vorl endg monate) ∧ (endg ≤ vorl → nachbemessung vorl endg monate ≤ 0) := by
  have h1 : vorl ≤ endg → selbst vorl ≤ selbst endg := fun h => selbst_monoton vorl endg h
  have h2 : endg ≤ vorl → selbst endg ≤ selbst vorl := fun h => selbst_monoton endg vorl h
  simp only [nachbemessung]
  constructor
  · intro h
    have := Nat.mul_le_mul_left monate (h1 h)
    omega
  · intro h
    have := Nat.mul_le_mul_left monate (h2 h)
    omega

/-- Befund: Vorläufig 3 000 Euro, endgültig 4 000 Euro im Monat über zwölf Monate: Die Eigenleistung steigt von
    759,00 auf 1 012,00 Euro im Monat (25,3 %), also 3 036,00 Euro Nachzahlung. -/
theorem nachbemessung_beispiel : nachbemessung 300000 400000 12 = 303600 := by
  decide

/-- Befund: Ohne Auskunft gilt die Höchstbeitragsgrundlage, mit Auskunft die richtige Grundlage; die Höchstgrundlage
    ist nie niedriger als eine zulässige Grundlage. -/
theorem auskunft_hoechst (hoechst bgl : Nat) (h : bgl ≤ hoechst) :
    bglOhneAuskunft hoechst false bgl = hoechst ∧ bglOhneAuskunft hoechst true bgl = bgl ∧
    bglOhneAuskunft hoechst true bgl ≤ bglOhneAuskunft hoechst false bgl := by
  simp only [bglOhneAuskunft]
  simp [h]

/-- Befund: Bis 31. Dezember 2026 zahlt die Pensionsversicherung bei Aufschub die Hälfte des Eigenanteils: Bei 4 000
    Euro Beitragsgrundlage je 370 Euro (9,25 %), zusammen 740 Euro (18,5 %); ohne Aufschub 740 Euro selbst. -/
theorem aufschub_2026_haelfte :
    pvPerson2026 true 400000 = ⟨37000, 37000⟩ ∧ pvPerson2026 false 400000 = ⟨74000, 0⟩ := by
  decide

/-- Befund: Ab 1. Jänner 2027 zahlen Personen nach § 27 Abs 6 10,18 % selbst und 8,32 % aus Mitteln der
    Pensionsversicherung, zusammen wie bisher 18,5 % (auf Cent abgerundet höchstens einen Cent weniger). -/
theorem aufschub_2027_summe (bgl : Nat) :
    1018 + 832 = pvSelbst ∧
    (pvPerson2027 true bgl).selbst + (pvPerson2027 true bgl).ausMitteln ≤ beitrag bgl pvSelbst ∧
    beitrag bgl pvSelbst ≤ (pvPerson2027 true bgl).selbst + (pvPerson2027 true bgl).ausMitteln + 1 := by
  have h : pvPerson2027 true bgl = ⟨beitrag bgl 1018, beitrag bgl 832⟩ := by simp [pvPerson2027]
  refine ⟨by decide, ?_⟩
  rw [h]
  simp only [beitrag, ASVG.Beitragsgrundlage.beitrag, pvSelbst]
  omega

/-- Befund: Für Aufschubfälle zahlt die Person ab 2027 mehr selbst als bis 2026: bei 4 000 Euro 407,20 Euro statt
    370,00 Euro (10,18 % statt 9,25 %) im Monat. -/
theorem aufschub_2027_hoeher :
    925 < 1018 ∧ (pvPerson2026 true 400000).selbst < (pvPerson2027 true 400000).selbst ∧
    (pvPerson2027 true 400000).selbst = 40720 := by
  decide

/-- Befund: Die Tabelle der Gutschrift 2027 enthält genau die halben Beträge der Tabelle 2026 (bei gleichen
    Stufengrenzen); alle Beträge 2026 sind in Cent gerade. -/
theorem tabelle_halbiert :
    tabelle2027 = tabelle2026.map (fun p => (p.1, p.2 / 2)) ∧ tabelle2026.length = 21 ∧
    ∀ p ∈ tabelle2026, p.2 % 2 = 0 := by
  decide

/-- Befund: Beispiele der Gutschrift 2026: Mindestbeitragsgrundlage 551,10 Euro: 110,00 Euro; 1 800,00 Euro:
    315,00 Euro (Höchstwert); 1 800,01 Euro: 310,00 Euro; 2 900,00 Euro: 60,00 Euro. 2027 jeweils die Hälfte. -/
theorem gutschrift_2026_beispiel :
    gutschriftFuer 2026 true 55110 = 11000 ∧ gutschriftFuer 2026 true 180000 = 31500 ∧
    gutschriftFuer 2026 true 180001 = 31000 ∧ gutschriftFuer 2026 true 290000 = 6000 ∧
    gutschriftFuer 2027 true 55110 = 5500 ∧ gutschriftFuer 2027 true 180000 = 15750 := by
  decide

/-- Befund: Über 2 900,00 Euro Beitragsgrundlage oder ohne Versicherung am 31. Mai gibt es keine Gutschrift. -/
theorem gutschrift_ueber_grenze (tab : List (Nat × Nat)) (bgl : Nat) (h : 290000 < bgl) :
    gutschrift tab true bgl = 0 ∧ gutschrift tab false bgl = 0 := by
  simp only [gutschrift]
  have : ¬ (bgl ≤ 290000) := by omega
  simp [this]

/-- Befund: Für 2028 und später (§ 27f tritt mit Ablauf des 31. Dezember 2027 außer Kraft) gibt das Modell keine
    Gutschrift. -/
theorem gutschrift_2028 (jahr bgl : Nat) (h : 2028 ≤ jahr) : gutschriftFuer jahr true bgl = 0 := by
  simp only [gutschriftFuer]
  have h1 : jahr ≠ 2026 := by omega
  have h2 : jahr ≠ 2027 := by omega
  simp [h1, h2]

/-- Beispiel (Nicht-Leerheit): Ein Selbständiger mit 3 000 Euro Beitragsgrundlage zahlt 2026 im Monat 204,00 Euro
    Krankenversicherung und 555,00 Euro Pensionsversicherung (Eigenleistung 759,00 Euro), der Bund 25,50 Euro und
    129,00 Euro. -/
example :
    beitrag 300000 kvSelbst = 20400 ∧ beitrag 300000 pvSelbst = 55500 ∧ selbst 300000 = 75900 ∧
    beitrag 300000 kvBund = 2550 ∧ beitrag 300000 pvBund = 12900 ∧ bund 300000 = 15450 := by
  decide

/-! ## Ergänzungen: Beitragspflicht, Anrechnung, maßgebliche Grundlage der Gutschrift -/

/-- § 27 Abs 1 Schlussteil Satz 2: Zahlungen einer Selbsthilfeeinrichtung oder des Künstler-Sozialversicherungsfonds werden auf den
    Beitrag angerechnet (Cent).
    @key 10008422/p27/abs1/s1/satz2 -/
def nachAnrechnung (beitragBetrag zahlung : Nat) : Nat := beitragBetrag - zahlung

/-- § 27 Abs 3 Satz 1 und 2: Voller Beitrag im Monat des Beginns; ist in diesem Monat schon aus früherer Beitragspflicht zu zahlen,
    beginnt die Beitragspflicht mit dem nächsten Monatsersten. Ergebnis: Monatsindex (Jahr mal 12 plus Monat minus 1).
    @key 10008422/p27/abs3/satz1
    @key 10008422/p27/abs3/satz2 -/
def beitragsBeginnMonat (beginnMonatIndex : Nat) (schonBeitragImMonat : Bool) : Nat :=
  if schonBeitragImMonat then beginnMonatIndex + 1 else beginnMonatIndex

/-- § 27 Abs 4 Satz 1, 2 und Abs 4a: Führt die Witwe, der Witwer oder der eingetragene Partner den Betrieb fort und beginnt die
    Berechtigung schon im Sterbemonat, beginnt die Beitragspflicht in der Pensionsversicherung erst im Folgemonat, wenn für den
    Verstorbenen im Sterbemonat Beitragspflicht bestand (auch bei § 115 Abs 4). `none`: Satz 1 trifft nicht zu.
    @key 10008422/p27/abs4/satz1
    @key 10008422/p27/abs4/satz2
    @key 10008422/p27/abs4a -/
def witwenPvBeginn (fortfuehrungImSterbemonat verstorbenerBeitragspflichtig : Bool) (sterbeMonatIndex : Nat) : Option Nat :=
  if fortfuehrungImSterbemonat && verstorbenerBeitragspflichtig then some (sterbeMonatIndex + 1) else none

/-- § 27 Abs 4 Satz 3: Die Beitragspflicht endet mit dem Ende der Pflichtversicherung (§ 7, `GSVG.BeginnEnde`).
    @key 10008422/p27/abs4/satz3 -/
def beitragspflichtEnde (endeVersicherungMonatIndex monatIndex : Nat) : Bool := decide (monatIndex ≤ endeVersicherungMonatIndex)

/-- § 27f Abs 1 Satz 2 bis 4: Maßgeblich ist die letzte endgültige Grundlage, ohne eine die vorläufige nach § 25a; eine
    Änderung auf Antrag (§ 25a Abs 5) und § 35b sind nicht anzuwenden.
    @key 10008422/p27f/abs1/satz2
    @key 10008422/p27f/abs1/satz3
    @key 10008422/p27f/abs1/satz4 -/
def bgl27f (letzteEndgueltige : Option Nat) (vorlaeufigOhneAenderung : Nat) : Nat := letzteEndgueltige.getD vorlaeufigOhneAenderung

/-- § 27f Abs 4: Geprüft wird zum 1. Juni; spätere Änderungen wirken nicht: Die Gutschrift hängt nur am Stand dieses Tages.
    @key 10008422/p27f/abs4/satz1
    @key 10008422/p27f/abs4/satz2 -/
def gutschriftNachStichtag (amStichtag _spaeter : Nat) : Nat := gutschriftFuer 2026 true amStichtag

/-- § 27f Abs 5: Flüssig im dritten Quartal mit der Beitragsvorschreibung.
    @key 10008422/p27f/abs5 -/
def gutschriftQuartal : Nat := 3

/-- Befund: Spätere Änderungen der Grundlage ändern die Gutschrift nicht. -/
theorem stichtag_bindet (a b c : Nat) : gutschriftNachStichtag a b = gutschriftNachStichtag a c := rfl

example : nachAnrechnung 1000 300 = 700 ∧ nachAnrechnung 200 300 = 0 ∧ beitragsBeginnMonat 24312 false = 24312 ∧
    beitragsBeginnMonat 24312 true = 24313 ∧ witwenPvBeginn true true 24312 = some 24313 ∧
    witwenPvBeginn true false 24312 = none ∧ witwenPvBeginn false true 24312 = none ∧ beitragspflichtEnde 10 10 = true ∧
    beitragspflichtEnde 10 11 = false ∧ bgl27f (some 100) 200 = 100 ∧ bgl27f none 200 = 200 ∧ gutschriftQuartal = 3 ∧
    gutschriftNachStichtag 55110 0 = 11000 := by decide

end AustrianLawLean.GSVG.Beitrag
