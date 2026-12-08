import AustrianLawLean.BSVG.Beitragsgrundlage

/-!
# Beiträge der Bäuerinnen und Bauern: Kranken-, Pensions- und Unfallversicherung (§§ 24, 30 BSVG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. BSVG § 24 bis 31. Dezember 2026 (`NOR40219099`), § 24
ab 1. Jänner 2027 (`NOR40280824`), § 30 (`NOR40217519`, in beiden Zeiträumen gleich). Beide Fassungen von § 24 sind
modelliert (Muster `Aenderungen`). Die Beitragsgrundlage steht in `BSVG.Beitragsgrundlage`.

Zitate:
* **§ 24 Abs 1 BSVG (beide Fassungen):** „Die in der Krankenversicherung Pflichtversicherten haben, sofern sich nicht
  aus den Abs. 3 und 4 etwas anderes ergibt, für die Dauer der Beitragspflicht (§ 32) als Beitrag 7,65 % der
  Beitragsgrundlage zu leisten. Dieser Beitrag wird aufgebracht 1. durch Leistungen der Pflichtversicherten in der
  Höhe von 6,8 % der Beitragsgrundlage. 2. durch eine Leistung des Bundes in der Höhe von 0,85 % der
  Beitragsgrundlage.“
* **§ 24 Abs 2 BSVG bis 31. Dezember 2026 (`NOR40219099`):** „Die in der Pensionsversicherung Pflichtversicherten haben
  für die Dauer der Pflichtversicherung als Beitrag 22,8% der Beitragsgrundlage zu leisten. Dieser Beitrag wird
  aufgebracht 1. durch Leistungen der Pflichtversicherten in der Höhe folgender Prozentsätze der Beitragsgrundlage: –
  ab 1. Juli 2012 16 %, – ab 1. Juli 2013 16,5 %, – ab 1. Jänner 2015 17 %; 2. durch eine Leistung aus dem Steueraufkommen
  der Pflichtversicherten in der Höhe folgender Prozentsätze der Beitragsgrundlage: – ab 1. Juli 2012 6,8 %, – ab
  1. Juli 2013 6,3 %, – ab 1. Jänner 2015 5,8 %.“
* **§ 24 Abs 2 BSVG ab 1. Jänner 2027 (`NOR40280824`):** „Die in der Pensionsversicherung Pflichtversicherten haben für
  die Dauer der Pflichtversicherung als Beitrag 22,8% der Beitragsgrundlage zu leisten. Dieser Beitrag wird
  aufgebracht 1. durch Leistungen der Pflichtversicherten in der Höhe von 17,4 % der Beitragsgrundlage, 2. durch eine
  Leistung aus dem Steueraufkommen der Pflichtversicherten in der Höhe von 5,4 % der Beitragsgrundlage.“
* **§ 24 Abs 3 BSVG (beide Fassungen):** „Für die gemäß § 2 Abs. 1 Z 2 Pflichtversicherten, die das 18. Lebensjahr noch
  nicht vollendet haben, ist die Hälfte des sich gemäß Abs. 1 Z 1 bzw. gemäß Abs. 2 Z 1 ergebenden Beitrages zu leisten.
  Die Leistung des Bundes für die nach diesem Absatz in der Krankenversicherung Pflichtversicherten beträgt 0,85 % der
  Beitragsgrundlage. Der Prozentsatz nach Abs. 2 Z 2 ist diesfalls so zu erhöhen, dass insgesamt 22,8 % erreicht
  werden.“
* **§ 24 Abs 5 BSVG (beide Fassungen):** „Der Beitrag gemäß den Abs. 1 bis 3 ist auf Cent zu runden.“
* **§ 24 Abs 6 BSVG bis 31. Dezember 2026 (`NOR40219099`):** „Abweichend von Abs. 2 ist für Personen, deren Alterspension
  sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 134a, § 5 Abs. 4 APG), für jeden für diese Erhöhung
  zu berücksichtigenden Monat die Hälfte des auf die pflichtversicherte Person entfallenden Beitragsteiles aus Mitteln
  der Pensionsversicherung zu zahlen.“
* **§ 24 Abs 6 BSVG ab 1. Jänner 2027 (`NOR40280824`):** „Abweichend von Abs. 2 Z 1 ist für Personen, 1. deren
  Alterspension sich wegen Aufschubes der Geltendmachung des Anspruches erhöht (§ 134a, § 5 Abs. 4 APG), für jeden für
  diese Erhöhung zu berücksichtigenden Monat oder 2. die neben dem Bezug einer Pensionsleistung aus eigener
  Pensionsversicherung ab dem Monatsersten nach Erreichung des Regelpensionsalters eine die Pflichtversicherung nach
  diesem Bundesgesetz begründende Erwerbstätigkeit ausüben, der auf die pflichtversicherte Person entfallende
  Beitragsteil in der Höhe von 9,36% der Beitragsgrundlage durch Leistungen der pflichtversicherten Person und in der
  Höhe von 7,64% der Beitragsgrundlage aus Mitteln der Pensionsversicherung zu zahlen.“
* **§ 30 Abs 1 BSVG:** „Die Beitragsgrundlage für den Betriebsbeitrag gemäß § 22 Abs. 2 lit. a ist in entsprechender
  Anwendung der für die Pensionsversicherung geltenden Bestimmungen des § 23 mit der Maßgabe festzustellen, dass im
  Falle der Option nach § 23 Abs. 1a die Mindestbeitragsgrundlage in der Krankenversicherung nach § 23 Abs. 10 lit. a
  erster Satz zweiter Halbsatz heranzuziehen ist. Die gemäß § 3 Abs. 1 Z 1 pflichtversicherten Betriebsführer haben
  als Beitrag 1,9 vH der Beitragsgrundlage zu leisten. Der Beitrag ist auf Cent zu runden.“
* **§ 30 Abs 3 BSVG:** „Der Zuschlag gemäß § 22 Abs. 2 lit. b ist 1. für alle land(forst)wirtschaftlichen Betriebe im
  Sinne des § 1 Abs. 2 Z. 1 des Grundsteuergesetzes 1955, 2. für alle Grundstücke im Sinne des § 1 Abs. 2 Z. 2 des
  Grundsteuergesetzes 1955, soweit es sich um unbebaute Grundstücke handelt, die nachhaltig land(forst)wirtschaftlich
  genutzt werden, in einem Hundertsatz der Beitragsgrundlage zu entrichten. Beitragsgrundlage hinsichtlich der in Z. 1
  angeführten Betriebe ist der für Zwecke der Grundsteuer ermittelte Meßbetrag.“ Und: „Der Hundertsatz beträgt 300 %.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "BSVG §24" --gericht Vwgh --text` (2 Treffer, beide gelesen): Verfahrensfragen (Parteistellung bei Haftung für Beiträge,
VwGH 15. 5. 2013, 2011/08/0043; Feststellungsinteresse für Beitragsgrundlagen, VwGH 16. 5. 1995, 94/08/0295), keine zur Höhe der Sätze.
Abfrage `"BSVG §30"` (40 Treffer, die ersten zehn gesehen, das erste gelesen): VwGH 19. 11. 2024, Ra 2023/08/0141
(ECLI:AT:VWGH:2024:RA2023080141.L07) betrifft die Vermutung forstwirtschaftlicher Flächen (§ 2 Abs 1 Z 1 zweiter Satz BSVG) und nennt
„auch zu den Beiträgen in der Unfallversicherung § 23 Abs. 3 lit. g iVm. § 30 Abs. 1 BSVG“; keine Entscheidung zur Höhe des
Betriebsbeitrags oder zur Mindestgrundlage bei Option. Zur Beitragsgrundlage siehe `BSVG.Beitragsgrundlage`.

## Spannungen

### BSVG ab 2027: Beim Aufschub oder bei Erwerbstätigkeit neben der Pension ergeben die zwei Teile 17,00 Prozent statt 17,4 Prozent
**Art:** Novelle

**Wortlaut:** § 24 Abs 2 Z 1 BSVG ab 1. Jänner 2027 (`NOR40280824`): „durch Leistungen der Pflichtversicherten in der Höhe
von 17,4 % der Beitragsgrundlage“; Abs 6 ab 1. Jänner 2027: „der auf die pflichtversicherte Person entfallende
Beitragsteil in der Höhe von 9,36% der Beitragsgrundlage durch Leistungen der pflichtversicherten Person und in der Höhe
von 7,64% der Beitragsgrundlage aus Mitteln der Pensionsversicherung zu zahlen“. Die beiden Teile zählen 17,00 Prozent, der
Abs 2 Z 1 nennt 17,4 Prozent. Im GSVG ergeben die Teile des § 27 Abs 6 (10,18 und 8,32 Prozent) genau den Satz von 18,5 Prozent
des Abs 2 Z 1.

**Modell:** Das Modell folgt dem Wortlaut des Abs 6 (Lesart): 9,36 Prozent selbst, 7,64 Prozent aus Mitteln der
Pensionsversicherung, zusammen 17,00 Prozent (`aufschub2027_luecke`: 0,4 Prozentpunkte weniger als der Eigenanteil nach
Abs 2 Z 1). Der Anteil des Bundes (5,4 Prozent) bleibt nach dem Wortlaut unberührt; ob die Lücke gewollt ist, sagen weder Wortlaut
noch Rechtsprechung (keine gelesen, Materialien nicht gelesen).

## Befunde

* **Bäuerinnen und Bauern tragen 6,8 plus 17 Prozent selbst (2026), 6,8 plus 17,4 Prozent (2027) (`saetze2026_summe`,
  `saetze2027_summe`):** Der Bund trägt 0,85 plus 5,8 Prozent (2026), 0,85 plus 5,4 Prozent (2027). Gesamt weiter 7,65 und 22,8
  Prozent. Der Eigenanteil in der Pensionsversicherung steigt 2027 um 0,4 Prozentpunkte (`eigenanteil_steigt`): bei 4 000
  Euro Beitragsgrundlage um 16 Euro im Monat.
* **Unter 18 Jahren die Hälfte (`kind_haelfte`):** Kinder, Enkel und Wahlkinder (§ 2 Abs 1 Z 2) unter 18 zahlen die Hälfte
  des Eigenanteils; der Bund zahlt in der Pensionsversicherung so viel mehr, dass insgesamt 22,8 Prozent erreicht werden
  (2026: 14,3 Prozent Bund, 2027: 14,1 Prozent).
* **Die Beiträge sind auf Cent zu runden (`teile_summe_gerundet`):** Mit kaufmännischer Rundung der Einzelbeträge
  (Annahme) weicht die Summe der Teile vom Ganzen höchstens um einen Cent ab.
* **Aufschub der Pension (`aufschub2026_haelfte`, `aufschub2027_hoeher`):** Bis 31. Dezember 2026 zahlt die
  Pensionsversicherung die Hälfte des Eigenanteils (8,5 Prozent, Lesart), ab 1. Jänner 2027 zahlt die Person 9,36 Prozent
  selbst und die Pensionsversicherung 7,64 Prozent. Die Eigenleistung steigt damit um 0,86 Prozentpunkte.
* **Unfallversicherung: Betriebsbeitrag 1,9 Prozent der Beitragsgrundlage (`uv_beitrag`):** Zwischen 1 091,21 Euro
  (Mindest in der Unfallversicherung) und 8 085 Euro (Höchstbeitragsgrundlage) Beitragsgrundlage sind das 20,73 Euro bis
  153,62 Euro im Monat (2026). Der Zuschlag auf den Grundsteuermessbetrag beträgt das Dreifache (`zuschlag_dreifach`).
* **Bei Option gilt für den Betriebsbeitrag die Mindestgrundlage der Krankenversicherung (`uv_option_mindest`):** Der
  Wortlaut des § 30 Abs 1 verweist auf „die Mindestbeitragsgrundlage in der Krankenversicherung“ (551,10 Euro) und nicht auf
  die höhere der Unfallversicherung (2 050,52 Euro); Lesart: Der Verweis ist wörtlich genommen (Annahme 4). Die
  Sublit. bb, auf die verwiesen wird, nennt beide Beträge (Krankenversicherung: Betrag nach § 5 Abs 2 ASVG,
  Unfallversicherung: 1 549,35 Euro, 2026 durch Verordnung 2 050,52 Euro); die Beitragstabelle der SVS (Wegweiser, kein
  Beleg) führt bei Option für die Unfallversicherung 2 050,52 Euro. Wortlaut und Tabelle gehen auseinander
  (Issue-Kandidat, Review AP 121).

**Annahmen:** (1) Beträge in Cent, Sätze in Hundertstel Prozent (Basispunkten). (2) Die Beiträge werden je Teil kaufmännisch
auf Cent gerundet (Abs 5 sagt nur „zu runden“; die Art der Rundung steht nicht im Text, Annahme; das GSVG kennt keine
Rundungsregel, `GSVG.Beitrag` rundet ab). (3) Die Hälfte „aus Mitteln der Pensionsversicherung“ bei Aufschub bis 2026 ist
als Hälfte des Eigenanteils von 17 Prozent gelesen (Lesart). (4) § 30 Abs 1 Satz 1: Die Mindestbeitragsgrundlage bei
Option ist der Betrag der Krankenversicherung nach § 23 Abs 10 lit a erster Satz zweiter Halbsatz sublit bb, also der
Betrag nach § 5 Abs 2 ASVG (Lesart des Wortlauts; die SVS-Tabelle rechnet mit dem Betrag der Unfallversicherung
aus derselben Sublit., Wegweiser). (5) Der Messbetrag nach dem Grundsteuergesetz ist Eingabe.

## Nicht modelliert

* Beiträge der Weiterversicherten (§§ 27, 28), Beiträge in der Krankenversicherung für Pensionisten (§ 26), Zusatzbeitrag
  für Angehörige (§ 25), Fälligkeit und Vorschreibung (§§ 31 ff.), Beitragsrückerstattung nach § 24d (läuft aus,
  Hauptfeststellung 2014/2015) und weitere Rückerstattungen.
* § 24 Abs 4 (Beitrag bei Fortführung nach dem Tod), § 30 Abs 2 (Schuldner), Abs 4 und 5 (Einhebung des Zuschlags,
  Vergütung 1,33 Prozent), Abs 6 (Beiträge ohne Betriebsbeitrag, Satzung) und Abs 7 (Selbstversicherung, mindestens 24,49
  Euro täglich 2026).
* Die Beitragssätze des Beitragsjahres für Beginn und Ende der Beitragspflicht (§ 32).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BSVG.Beitrag

open AustrianLawLean.ASVG

/-- Kaufmännisch gerundeter Beitrag in Cent aus einer Beitragsgrundlage und einem Satz in Basispunkten
    (§ 24 Abs 5: „auf Cent zu runden“; Art der Rundung Annahme). -/
def beitrag (bgl bp : Nat) : Nat := (bgl * bp + 5000) / 10000

/-- § 24 Abs 1: Krankenversicherung gesamt 7,65 %. -/
def kvGesamt : Nat := 765
/-- § 24 Abs 1 Z 1: Eigenleistung der Pflichtversicherten in der Krankenversicherung 6,8 %. -/
def kvSelbst : Nat := 680
/-- § 24 Abs 1 Z 2: Leistung des Bundes in der Krankenversicherung 0,85 %. -/
def kvBund : Nat := 85
/-- § 24 Abs 2: Pensionsversicherung gesamt 22,8 %. -/
def pvGesamt : Nat := 2280
/-- § 24 Abs 2 Z 1 bis 31. Dezember 2026: Eigenleistung in der Pensionsversicherung 17 % (ab 1. Jänner 2015). -/
def pvSelbst2026 : Nat := 1700
/-- § 24 Abs 2 Z 2 bis 31. Dezember 2026: Leistung des Bundes in der Pensionsversicherung 5,8 %. -/
def pvBund2026 : Nat := 580
/-- § 24 Abs 2 Z 1 ab 1. Jänner 2027: Eigenleistung in der Pensionsversicherung 17,4 %. -/
def pvSelbst2027 : Nat := 1740
/-- § 24 Abs 2 Z 2 ab 1. Jänner 2027: Leistung des Bundes in der Pensionsversicherung 5,4 %. -/
def pvBund2027 : Nat := 540

/-- Beiträge der Versicherten (Eigenleistung) in Cent: Krankenversicherung und Pensionsversicherung aus der
    Beitragsgrundlage `bgl`; `pvSelbst` ist der Satz der Pensionsversicherung des Jahres. -/
def selbst (pvSelbst bgl : Nat) : Nat := beitrag bgl kvSelbst + beitrag bgl pvSelbst

/-- Beiträge der Pflichtversicherten nach § 2 Abs 1 Z 2 unter 18 Jahren (§ 24 Abs 3): halbe Eigenleistung in der
    Krankenversicherung (3,4 %) und in der Pensionsversicherung (die Hälfte des Satzes `pvSelbst`). -/
def selbstKind (pvSelbst bgl : Nat) : Nat := beitrag bgl (kvSelbst / 2) + beitrag bgl (pvSelbst / 2)

/-- Der Satz des Bundes in der Pensionsversicherung für ein Kind unter 18 (§ 24 Abs 3 letzter Satz): so viel, dass
    insgesamt 22,8 % erreicht werden. -/
def pvBundKind (pvSelbst : Nat) : Nat := pvGesamt - pvSelbst / 2

/-- Eigenleistung und Teil aus Mitteln der Pensionsversicherung in Cent (§ 24 Abs 6). -/
structure PvTeil where
  /-- Zahlt die Person selbst. -/
  selbst : Nat
  /-- Zahlt die Pensionsversicherung für die Person. -/
  ausMitteln : Nat
  deriving DecidableEq, Repr

/-- § 24 Abs 6 BSVG bis 31. Dezember 2026: Bei aufgeschobener Alterspension (`aufschub`) trägt die Pensionsversicherung die
    Hälfte des Eigenanteils von 17 % (8,5 %, Lesart), die Person die andere Hälfte; sonst zahlt die Person 17 %. -/
def pvPerson2026 (aufschub : Bool) (bgl : Nat) : PvTeil :=
  if aufschub then ⟨beitrag bgl 850, beitrag bgl 850⟩ else ⟨beitrag bgl pvSelbst2026, 0⟩

/-- § 24 Abs 6 BSVG ab 1. Jänner 2027: Bei Aufschub oder Erwerbstätigkeit neben der eigenen Pension ab dem
    Monatsersten nach dem Regelpensionsalter (`abs6`) zahlt die Person 9,36 % und die Pensionsversicherung 7,64 %;
    sonst die Person 17,4 %. -/
def pvPerson2027 (abs6 : Bool) (bgl : Nat) : PvTeil :=
  if abs6 then ⟨beitrag bgl 936, beitrag bgl 764⟩ else ⟨beitrag bgl pvSelbst2027, 0⟩

/-- Betriebsbeitrag zur Unfallversicherung (§ 30 Abs 1): 1,9 % der Beitragsgrundlage, auf Cent gerundet. -/
def uvBeitrag (bgl : Nat) : Nat := beitrag bgl 190

/-- Die Beitragsgrundlage der Unfallversicherung (§ 30 Abs 1 Satz 1) aus dem Einheitswert `ew` (Euro) ohne Option:
    wie in der Pensionsversicherung, aber mit der Mindestgrundlage der Unfallversicherung (`mindestUv`, § 23 Abs 10
    lit a sublit ab) und höchstens `hoechst`. -/
def uvBgl (hs : Beitragsgrundlage.Hundertsaetze) (ew mindestUv hoechst : Nat) : Nat :=
  Beitragsgrundlage.bgl hs ew mindestUv hoechst

/-- Die Mindestbeitragsgrundlage der Unfallversicherung bei Option (§ 30 Abs 1 Satz 1: die der Krankenversicherung
    nach § 23 Abs 10 lit a erster Satz zweiter Halbsatz, also der Betrag nach § 5 Abs 2 ASVG; Lesart des Wortlauts). -/
def uvMindestOption : Nat := Beitragsgrundlage.mindestKvPv2026

/-- Der Zuschlag nach § 30 Abs 3 in Cent: 300 % des Grundsteuermessbetrags (Cent). -/
def zuschlag (messbetrag : Nat) : Nat := messbetrag * 3

/-- Befund: Die Teile ergeben die Gesamtsätze 2026 (Eigenanteil 6,8 plus 17 Prozent, Bund 0,85 plus 5,8 Prozent). -/
theorem saetze2026_summe :
    kvSelbst + kvBund = kvGesamt ∧ pvSelbst2026 + pvBund2026 = pvGesamt := by
  decide

/-- Befund: Die Teile ergeben die Gesamtsätze 2027 (Eigenanteil 6,8 plus 17,4 Prozent, Bund 0,85 plus 5,4 Prozent). -/
theorem saetze2027_summe :
    kvSelbst + kvBund = kvGesamt ∧ pvSelbst2027 + pvBund2027 = pvGesamt := by
  decide

/-- Befund: Der Eigenanteil in der Pensionsversicherung steigt 2027 um 0,4 Prozentpunkte; bei 4 000 Euro
    Beitragsgrundlage zahlt ein Bauer 16 Euro im Monat mehr (696,00 statt 680,00 Euro). -/
theorem eigenanteil_steigt :
    pvSelbst2026 < pvSelbst2027 ∧ beitrag 400000 pvSelbst2026 = 68000 ∧ beitrag 400000 pvSelbst2027 = 69600 ∧
    selbst pvSelbst2027 400000 - selbst pvSelbst2026 400000 = 1600 := by
  decide

/-- Befund: Unter 18 Jahren gilt die Hälfte des Eigenanteils; mit dem erhöhten Anteil des Bundes ergeben sich weiter
    22,8 % (2026: 14,3 % Bund, 2027: 14,1 % Bund). -/
theorem kind_haelfte :
    pvSelbst2026 / 2 + pvBundKind pvSelbst2026 = pvGesamt ∧ pvSelbst2027 / 2 + pvBundKind pvSelbst2027 = pvGesamt ∧
    pvBundKind pvSelbst2026 = 1430 ∧ pvBundKind pvSelbst2027 = 1410 ∧
    selbstKind pvSelbst2026 400000 * 2 = selbst pvSelbst2026 400000 := by
  decide

/-- Befund: Die auf Cent gerundeten Teile weichen vom gerundeten Ganzen höchstens um einen Cent ab (Krankenversicherung
    und Pensionsversicherung 2026). -/
theorem teile_summe_gerundet (bgl : Nat) :
    beitrag bgl kvGesamt ≤ beitrag bgl kvSelbst + beitrag bgl kvBund + 1 ∧
    beitrag bgl kvSelbst + beitrag bgl kvBund ≤ beitrag bgl kvGesamt + 1 ∧
    beitrag bgl pvGesamt ≤ beitrag bgl pvSelbst2026 + beitrag bgl pvBund2026 + 1 ∧
    beitrag bgl pvSelbst2026 + beitrag bgl pvBund2026 ≤ beitrag bgl pvGesamt + 1 := by
  simp only [beitrag, kvGesamt, kvSelbst, kvBund, pvGesamt, pvSelbst2026, pvBund2026]
  omega

/-- Befund: Bis 31. Dezember 2026 zahlt die Pensionsversicherung bei Aufschub die Hälfte des Eigenanteils: bei 4 000
    Euro je 340 Euro (8,5 %), zusammen 680 Euro (17 %); ohne Aufschub 680 Euro selbst. -/
theorem aufschub2026_haelfte :
    pvPerson2026 true 400000 = ⟨34000, 34000⟩ ∧ pvPerson2026 false 400000 = ⟨68000, 0⟩ := by
  decide

/-- Befund: Ab 1. Jänner 2027 zahlt die Person im Aufschubfall 9,36 % selbst (374,40 Euro bei 4 000 Euro), mehr als
    bis 2026 (340,00 Euro); die Pensionsversicherung 7,64 % (305,60 Euro). -/
theorem aufschub2027_hoeher :
    pvPerson2027 true 400000 = ⟨37440, 30560⟩ ∧ (pvPerson2026 true 400000).selbst < (pvPerson2027 true 400000).selbst := by
  decide

/-- Befund (Spannung): Die zwei Teile des § 24 Abs 6 ab 2027 zählen 17,00 Prozent, der Eigenanteil nach Abs 2 Z 1 ist
    17,4 Prozent: eine Lücke von 0,4 Prozentpunkten (anders als im GSVG, wo 10,18 plus 8,32 Prozent genau 18,5 Prozent
    ergeben). -/
theorem aufschub2027_luecke :
    936 + 764 = 1700 ∧ pvSelbst2027 - (936 + 764) = 40 ∧ 1018 + 832 = 1850 := by
  decide

/-- Befund: Der Betriebsbeitrag zur Unfallversicherung ist 1,9 % der Beitragsgrundlage: aus der Mindestgrundlage der
    Unfallversicherung (1 091,21 Euro) 20,73 Euro, aus der Höchstbeitragsgrundlage (8 085 Euro) 153,62 Euro im Monat (2026). -/
theorem uv_beitrag :
    uvBeitrag Beitragsgrundlage.mindestUv2026 = 2073 ∧ uvBeitrag GSVG.Beitragsgrundlage.hbgMonat2026 = 15362 := by
  decide

/-- Befund: Bei Option gilt für den Betriebsbeitrag die Mindestgrundlage der Krankenversicherung (551,10 Euro), nicht
    die höhere der Unfallversicherung bei Option (2 050,52 Euro; Lesart des Wortlauts von § 30 Abs 1). -/
theorem uv_option_mindest : uvMindestOption = 55110 ∧ uvMindestOption < Beitragsgrundlage.mindestOptionUv2026 := by
  decide

/-- Befund: Der Zuschlag ist das Dreifache des Messbetrags (300 %); er ist nie kleiner als der Messbetrag. -/
theorem zuschlag_dreifach (m : Nat) : zuschlag m = 3 * m ∧ m ≤ zuschlag m := by
  simp only [zuschlag]
  omega

/-- Beispiel (Nicht-Leerheit): Ein Bauer mit Einheitswert 10 000 Euro (Versicherungswert 2 739,13 Euro): Eigenleistung
    2026 Krankenversicherung 186,26 Euro, Pensionsversicherung 465,66 Euro, Unfallversicherung (Betriebsbeitrag) 52,04
    Euro. -/
example :
    beitrag (Beitragsgrundlage.versicherungswert Beitragsgrundlage.hundertsaetze2026 10000) kvSelbst = 18626 ∧
    beitrag (Beitragsgrundlage.versicherungswert Beitragsgrundlage.hundertsaetze2026 10000) pvSelbst2026 = 46565 ∧
    uvBeitrag (Beitragsgrundlage.versicherungswert Beitragsgrundlage.hundertsaetze2026 10000) = 5204 := by
  decide

end AustrianLawLean.BSVG.Beitrag
