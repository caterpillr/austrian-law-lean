import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Unfallversicherungsbeitrag der Selbständigen und der Dienstgeber (§ 8 Abs 1 Z 3 lit a, § 51, § 74 ASVG)

Fassung: RIS, geltende Fassung am 7. Dezember 2026, CC BY 4.0. ASVG § 8 (`NOR40276429`), § 51 (`NOR40264337`), § 74
(`NOR40264339`); Verordnung BGBl. II Nr. 263/2025, Art. 1 § 2 Z 10 und 11 (`NOR40272989`). Die Fassungen von § 8 und § 74
ab 1. Jänner 2027 lauten im RIS gleich (Abfrage mit Stichtag 1. Jänner 2027); § 51 lautet ab 2027 (`NOR40280816`) in Abs 1 Z 2 und
Abs 3 gleich, geändert ist nur Abs 7 (Pensionsversicherung), ohne Bedeutung für die Unfallversicherung. Die Unfallversicherung ist für Selbständige eine
Teilversicherung nach dem ASVG bei der Allgemeinen Unfallversicherungsanstalt; ihre Beiträge sind keine Beiträge nach
dem GSVG. Der Unfallversicherungsbeitrag der Bauern steht in `BSVG.Beitrag`.

Zitate:
* **§ 8 Abs 1 Z 3 lit a ASVG:** „in der Unfallversicherung hinsichtlich der nachstehend bezeichneten Tätigkeiten
  (Beschäftigungsverhältnisse): a) alle selbständig Erwerbstätigen, die – Mitglieder einer Wirtschaftskammer oder – in
  der Kranken- oder Pensionsversicherung gemäß § 2 Abs. 1 Z 4 GSVG pflichtversichert oder – in der Krankenversicherung
  gemäß § 3 Abs. 1 Z 2 GSVG pflichtversichert sind;“
* **§ 51 Abs 1 Z 2 ASVG:** „in der Unfallversicherung 1,1% der allgemeinen Beitragsgrundlage;“ Und **Abs 3 Satz 1:**
  „Unbeschadet des § 53 sind die Beiträge nach Abs. 1 – mit Ausnahme des Beitrages zur Unfallversicherung, der zur Gänze
  vom Dienstgeber zu zahlen ist – vom Versicherten und seinem Dienstgeber anteilig zu tragen“.
* **§ 74 Abs 1 ASVG:** „Der Beitrag beläuft sich für den Kalendermonat 1. bei den nach § 8 Abs. 1 Z 3 lit. a
  teilversicherten selbständig Erwerbstätigen auf 6,93 € (Anm. 1) ; 2. bei den nach § 8 Abs. 1 Z 3 lit. e, g und j
  teilversicherten Personen auf 1,75 € (Anm. 2) . An die Stelle dieser Beträge treten ab 1. Jänner eines jeden Jahres die
  unter Bedachtnahme auf § 108 Abs. 6 mit der jeweiligen Aufwertungszahl (§ 108a Abs. 1) vervielfachten Beträge.“ Die
  Anmerkung 1 nennt „gemäß BGBl. II Nr. 417/2024 für 2025: 12,07 € gemäß BGBl. II Nr. 263/2025 für 2026: 12,95 €“, die
  Anmerkung 2 „für 2025: 3,04 € für 2026: 3,26 €“.
* **§ 74 Abs 3 Z 1 ASVG:** „Die Beiträge sind zur Gänze zu tragen: 1. für die nach § 8 Abs. 1 Z 3 lit. a in der
  Unfallversicherung teilversicherten selbständig Erwerbstätigen vom Versicherten;“
* **Art. 1 § 2 Z 10 und 11 der Verordnung BGBl. II Nr. 263/2025:** „10. im § 74 Abs. 1 Z 1 statt 12,07 € mit 12,95 €, 11. im
  § 74 Abs. 1 Z 2 statt 3,04 € mit 3,26 €,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "ASVG §74" --gericht Vwgh --text` (8 Treffer): VwGH 15. 2. 2006, 2004/08/0180
(ECLI:AT:VWGH:2006:2004080180.X02), wörtlich: »Ist jemand nicht während des gesamten Kalenderjahres gemäß § 8 Abs. 1 Z. 3 lit. a ASVG
in der Unfallversicherung teilversichert, so ist der Jahresbeitrag nach § 74 Abs. 1 Z. 1 ASVG entsprechend der Anzahl der
Versicherungsmonate im Kalenderjahr aufzuteilen«. Das Modell rechnet den Beitrag je Versicherungsmonat (`selbstaendigJahr`).

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **Selbständige zahlen 12,95 Euro im Monat Unfallversicherung (`selbstaendig_2026`):** ein fester Betrag, unabhängig von
  Einkünften und Beitragsgrundlage; 155,40 Euro im Jahr. Er ist vom Versicherten zur Gänze zu tragen. Der Betrag 2027 ist der mit der
  Aufwertungszahl 2027 vervielfachte (`selbstaendig2027`, Parameter; seit BGBl. II Nr. 386/2026 sind es 13,55 Euro).
* **Dienstnehmer: Der Dienstgeber zahlt 1,1 Prozent der Beitragsgrundlage, im Modell höchstens 76,23 Euro im Monat
  (laufendes Entgelt, ohne Sonderzahlung; `dienstgeber_monat_hoechstens`):** 1,1 Prozent von 6 930 Euro, der Höchstbeitragsgrundlage eines Monats (2026). Der feste Betrag der Selbständigen
  (12,95 Euro) ist kleiner als der Höchstbeitrag des Dienstgebers (`selbstaendig_kleiner`); ab einer Beitragsgrundlage von
  1 177,28 Euro zahlt der Dienstgeber mindestens so viel (`dienstgeber_ab`).
* **Teiljahr (`selbstaendig_teiljahr`):** Wer nicht das ganze Jahr teilversichert ist, zahlt den Betrag je Versicherungsmonat; sieben
  Monate 2026 sind 90,65 Euro (VwGH 2004/08/0180).
* **Der Beitrag nach § 74 Abs 1 Z 2 beträgt 3,26 Euro im Monat (`z2_2026`),** für Versicherungsvertreter, Mitglieder von Organen
  der beruflichen Vertretungen und Personen nach lit j; getragen von dem in Abs 3 Genannten.
* **Für jede Beitragsgrundlage (Vertiefung, Allaussagen):** Der Dienstgeberbeitrag steigt nie ab
  (`dienstgeber_monoton`) und erreicht den Betrag der Selbständigen genau ab 1 177,28 Euro
  (`dienstgeber_mindestens_selbstaendig_gdw`); bei jedem laufenden Entgelt eines Monats (ohne Sonderzahlungen, § 54 ASVG nicht modelliert) beträgt er höchstens 76,23 Euro,
  und genau dann 76,23 Euro, wenn das Entgelt mindestens 6 930 Euro beträgt (`dienstgeber_monat_hoechstens`). Der Betrag
  der Selbständigen 2027 ist genau bei der Aufwertungszahl 1,000 gleich dem von 2026 (`selbstaendig2027_gleich_gdw`),
  wächst je Tausendstel um höchstens 2 Cent (`selbstaendig2027_schritt`). Ein Jahr kostet 2026 (Monatsbetrag 12,95 Euro) mit
  höchstens zwölf Monaten höchstens 155,40 Euro (`selbstaendig_jahr_hoechstens`); für 2027 gilt das nicht, schon bei 1,001 sind es 155,52 Euro. Alles unter den Annahmen 2 und 3 (Rundung), nicht aus dem
  Normtext.

**Annahmen:** (1) Beträge in Cent. (2) Die Aufwertung ab 2027 vervielfacht den Betrag des Vorjahres und rundet
kaufmännisch auf Cent (§ 74 Abs 1 Satz 2 sagt „unter Bedachtnahme auf § 108 Abs. 6“; § 108 Abs 6 ASVG verlangt, den am 31. Dezember
des Vorjahres geltenden festen Betrag zu vervielfachen und „auf Cent zu runden“; nur die Rundungsrichtung (kaufmännisch, auch bei genau
einem halben Cent aufwärts) ist Annahme, sie stimmt mit der Verordnung 2026 überein:
12,07 Euro mal 1,073 sind 12,95 Euro, `aufwertung_2026_stimmt`; der halbe Cent steht im Beispiel zu `selbstaendig2027_gleich_gdw`). (3) Der Beitrag des Dienstgebers rundet ab
(`ASVG.Beitragsgrundlage.beitrag`, Annahme).

## Nicht modelliert

* Abs 2 und 2a (Satzung des Unfallversicherungsträgers), Abs 5 und 6 (Beiträge aus Mitteln des Familienlastenausgleichsfonds und
  des Bundes für andere Teilversicherte, Pauschbetrag 33 839,36 Euro 2026), Abs 4 (Fälligkeit, Verzugszinsen), die weiteren
  Teilversicherten des § 8.
* **Sonderzahlungen (§ 54 Abs 1 ASVG, `NOR40174282`):** Von ihnen sind „in der Kranken-, Unfall- und Pensionsversicherung
  Sonderbeiträge“ zu entrichten, wobei die in einem Kalenderjahr fällig werdenden Sonderzahlungen „bis zum 60fachen Betrag“ der
  Höchstbeitragsgrundlage zu berücksichtigen sind. Das Modell
  rechnet nur das laufende Entgelt; die Obergrenze von 76,23 Euro im Monat (`dienstgeber_monat_hoechstens`) gilt daher nur ohne
  Sonderzahlung im Monat.
* **§ 51 Abs 6 ASVG:** Für Lehrlinge und für Personen ab 60 trägt den Unfallversicherungsbeitrag die Unfallversicherung
  selbst, nicht der Dienstgeber; `dienstgeber` gilt für die übrigen Dienstnehmer. Das Modell kennt diese Ausnahme nicht.
* § 108a Abs 1 ASVG (NOR40114513): „Die Aufwertungszahl ist auf drei Dezimalstellen zu runden; sie darf den Wert 1 nicht unterschreiten.“ Daher gelten die Sätze mit `1000 ≤ az` im Rahmen des Gesetzes.
* **Freie Dienstnehmer (§ 4 Abs 4 ASVG):** Für sie gilt nach § 45 Abs 3 ASVG eine eigene monatliche Höchstbeitragsgrundlage (ohne
  Sonderzahlungen das 35fache der täglichen, mit Sonderzahlungen das 30fache); der Höchstbetrag von 76,23 Euro im Monat
  (`dienstgeber_monat_hoechstens`) gilt daher nur für Dienstnehmer mit der Grenze von 30 Tagen, nicht für freie Dienstnehmer (ohne
  Sonderzahlung 35 mal 231 Euro, also 8 085 Euro, im Modell 88,93 Euro).
* Der Beginn und das Ende der Teilversicherung, das Ruhen der Gewerbeberechtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 51 Abs 1 Z 2, 74 ASVG, Verordnung BGBl. II Nr. 263/2025 (Monatsbetrag der Selbständigen 12,95 Euro, Dienstgeberbeitrag 1,1 Prozent), VwGH 2004/08/0180 | `selbstaendig_2026`, `z2_2026_wert`, `aufwertung_2026_stimmt`, `selbstaendig2027_monoton`, `selbstaendig_teiljahr`, `dienstgeber_hoechst`, `selbstaendig_kleiner`, `dienstgeber_ab`, `dienstgeber_monoton`, `dienstgeber_mindestens_selbstaendig_gdw`, `dienstgeber_monat_hoechstens`, `selbstaendig2027_gleich_gdw`, `selbstaendig_jahr_hoechstens`

namespace AustrianLawLean.ASVG.Unfallversicherungsbeitrag

/-- Der Beitrag nach § 74 Abs 1 Z 1 ASVG für 2026 in Cent: 12,95 Euro im Kalendermonat (Art. 1 § 2 Z 10 der
    Verordnung BGBl. II Nr. 263/2025). -/
def selbstaendig2026 : Nat := 1295

/-- Der Beitrag nach § 74 Abs 1 Z 1 ASVG für 2025 in Cent (Anmerkung 1: 12,07 Euro). -/
def selbstaendig2025 : Nat := 1207

/-- Der Beitrag nach § 74 Abs 1 Z 2 ASVG für 2026 in Cent: 3,26 Euro (Art. 1 § 2 Z 11 der Verordnung). -/
def z2_2026 : Nat := 326

/-- Aufwertung eines festen Betrags in Cent mit der Aufwertungszahl `az` (Tausendstel), kaufmännisch gerundet
    (§ 74 Abs 1 letzter Satz mit § 108 Abs 6; Annahme zur Rundung). -/
def aufwerten (betrag az : Nat) : Nat := (betrag * az + 500) / 1000

/-- Der Beitrag nach § 74 Abs 1 Z 1 für 2027: der Betrag 2026 mal Aufwertungszahl 2027 (`az`,
    Parameter; seit BGBl. II Nr. 386/2026 ist der Betrag 13,55 Euro). -/
def selbstaendig2027 (az : Nat) : Nat := aufwerten selbstaendig2026 az

/-- Der Beitrag der Selbständigen für ein Kalenderjahr mit `monate` Versicherungsmonaten (VwGH 2004/08/0180: der
    Jahresbeitrag entspricht der Anzahl der Versicherungsmonate) in Cent, bei einem Monatsbetrag `monat`. -/
def selbstaendigJahr (monat monate : Nat) : Nat := monat * monate

/-- Der Beitrag des Dienstgebers zur Unfallversicherung (§ 51 Abs 1 Z 2 und Abs 3): 1,1 % der allgemeinen
    Beitragsgrundlage (`ASVG.Beitragsgrundlage.uv`), zur Gänze vom Dienstgeber. -/
def dienstgeber (bgl : Nat) : Nat := ASVG.Beitragsgrundlage.beitrag bgl ASVG.Beitragsgrundlage.uv

/-- Befund: Der Beitrag der Selbständigen beträgt 2026 12,95 Euro im Monat, 155,40 Euro im Jahr; der Beitrag nach Z 2
    3,26 Euro. -/
theorem selbstaendig_2026 : selbstaendig2026 = 1295 ∧ 12 * selbstaendig2026 = 15540 := by
  decide

/-- Befund: Wer nur sieben Monate teilversichert ist, zahlt 7 mal 12,95 Euro, also 90,65 Euro (2026); ein volles Jahr 155,40
    Euro; der Beitrag wächst nie mit weniger Monaten. -/
theorem selbstaendig_teiljahr :
    selbstaendigJahr selbstaendig2026 7 = 9065 ∧ selbstaendigJahr selbstaendig2026 12 = 15540 ∧
    ∀ m n : Nat, m ≤ n → selbstaendigJahr selbstaendig2026 m ≤ selbstaendigJahr selbstaendig2026 n := by
  refine ⟨by decide, by decide, ?_⟩
  intro m n h
  exact Nat.mul_le_mul_left _ h

/-- Befund: Der Beitrag nach Z 2 beträgt 3,26 Euro im Monat. -/
theorem z2_2026_wert : z2_2026 = 326 := by
  decide

/-- Befund: Die Aufwertung rechnet 2025 nach 2026 nach: 12,07 Euro mal 1,073 sind 12,95 Euro; ebenso 3,04 Euro mal
    1,073 sind 3,26 Euro (kaufmännisch gerundet). -/
theorem aufwertung_2026_stimmt :
    aufwerten selbstaendig2025 1073 = selbstaendig2026 ∧ aufwerten 304 1073 = z2_2026 := by
  decide

/-- Befund: Der Betrag 2027 sinkt nie, wenn die Aufwertungszahl steigt, und ist bei einer Aufwertungszahl von mindestens
    1,000 nicht kleiner als der von 2026. -/
theorem selbstaendig2027_monoton (az az' : Nat) (h : 1000 ≤ az) (h' : az ≤ az') :
    selbstaendig2026 ≤ selbstaendig2027 az ∧ selbstaendig2027 az ≤ selbstaendig2027 az' := by
  simp only [selbstaendig2027, aufwerten, selbstaendig2026]
  omega

/-- Befund: Der Dienstgeber zahlt auf der Höchstbeitragsgrundlage eines Monats (6 930 Euro, 2026) 76,23 Euro
    Unfallversicherung. -/
theorem dienstgeber_hoechst :
    dienstgeber (30 * ASVG.Beitragsgrundlage.hbgTag2026) = 7623 := by
  decide

/-- Befund: Der feste Betrag der Selbständigen (12,95 Euro) ist kleiner als der Höchstbeitrag des Dienstgebers
    (76,23 Euro). -/
theorem selbstaendig_kleiner :
    selbstaendig2026 < dienstgeber (30 * ASVG.Beitragsgrundlage.hbgTag2026) := by
  decide

/-- Befund: Ab einer Beitragsgrundlage von 1 177,28 Euro zahlt der Dienstgeber (abgerundet) mindestens so viel wie der
    Selbständige: bei 1 177,27 Euro sind es 12,94 Euro, bei 1 177,28 Euro 12,95 Euro. -/
theorem dienstgeber_ab : dienstgeber 117727 < selbstaendig2026 ∧ dienstgeber 117728 = selbstaendig2026 := by
  decide

/-- Beispiel (Nicht-Leerheit): Bei 3 000 Euro Beitragsgrundlage zahlt der Dienstgeber eines Dienstnehmers 33 Euro
    Unfallversicherung im Monat. -/
example : dienstgeber 300000 = 3300 := by
  decide

/-! ## Allaussagen über alle Beitragsgrundlagen (Vertiefung)

Die Sätze oben prüfen einzelne Werte. Die folgenden gelten für jede Beitragsgrundlage, jede Aufwertungszahl und jede
Monatszahl im Modell (Beitrag des Dienstgebers abgerundet, Annahme 3; Aufwertung kaufmännisch gerundet, Annahme 2). Sie
setzen keinen neuen Normtext voraus, sie sagen nur mehr über die Zitate im Kopf aus. -/

/-- Allaussage: Der Beitrag des Dienstgebers steigt mit der Beitragsgrundlage nie ab (§ 51 Abs 1 Z 2 ASVG: 1,1 % der
    allgemeinen Beitragsgrundlage; im Modell abgerundet). -/
theorem dienstgeber_monoton (bgl bgl' : Nat) (h : bgl ≤ bgl') : dienstgeber bgl ≤ dienstgeber bgl' := by
  simp only [dienstgeber, ASVG.Beitragsgrundlage.beitrag, ASVG.Beitragsgrundlage.uv]
  omega

/-- Allaussage (scharfe Grenze, Verallgemeinerung von `dienstgeber_ab`): Der Dienstgeber zahlt genau dann mindestens so
    viel wie der Selbständige (12,95 Euro), wenn die Beitragsgrundlage mindestens 1 177,28 Euro beträgt. Gilt im Modell
    mit abgerundetem Dienstgeberbeitrag; der Gesetzestext regelt die Rundung nicht. -/
theorem dienstgeber_mindestens_selbstaendig_gdw (bgl : Nat) :
    selbstaendig2026 ≤ dienstgeber bgl ↔ 117728 ≤ bgl := by
  simp only [dienstgeber, ASVG.Beitragsgrundlage.beitrag, ASVG.Beitragsgrundlage.uv, selbstaendig2026]
  omega

/-- Allaussage: Bei jedem laufenden Entgelt eines vollen Kalendermonats zahlt der Dienstgeber im Modell (ohne
    Sonderbeitrag auf Sonderzahlungen, § 54 ASVG; abgerundet, Annahme 3) höchstens 76,23 Euro Unfallversicherung (2026), und genau dann 76,23 Euro, wenn das laufende Entgelt mindestens 6 930 Euro
    beträgt (Höchstbeitragsgrundlage). -/
theorem dienstgeber_monat_hoechstens (e : ASVG.Beitragsgrundlage.Entgelt) :
    dienstgeber (ASVG.Beitragsgrundlage.beitragsgrundlageMonat ASVG.Beitragsgrundlage.hbgTag2026 e) ≤ 7623 ∧
    (dienstgeber (ASVG.Beitragsgrundlage.beitragsgrundlageMonat ASVG.Beitragsgrundlage.hbgTag2026 e) = 7623 ↔
      693000 ≤ e.laufend) := by
  simp only [dienstgeber, ASVG.Beitragsgrundlage.beitrag, ASVG.Beitragsgrundlage.uv,
    ASVG.Beitragsgrundlage.beitragsgrundlageMonat, ASVG.Beitragsgrundlage.beitragsgrundlage,
    ASVG.Beitragsgrundlage.hbgTag2026]
  omega

/-- Beispiel (beide Seiten der Grenze von `dienstgeber_monat_hoechstens`): Bei 6 929,99 Euro laufendem Entgelt zahlt
    der Dienstgeber 76,22 Euro, bei 6 930 Euro und bei 9 000 Euro je 76,23 Euro. -/
example :
    dienstgeber (ASVG.Beitragsgrundlage.beitragsgrundlageMonat ASVG.Beitragsgrundlage.hbgTag2026
      { laufend := 692999 }) = 7622 ∧
    dienstgeber (ASVG.Beitragsgrundlage.beitragsgrundlageMonat ASVG.Beitragsgrundlage.hbgTag2026
      { laufend := 693000 }) = 7623 ∧
    dienstgeber (ASVG.Beitragsgrundlage.beitragsgrundlageMonat ASVG.Beitragsgrundlage.hbgTag2026
      { laufend := 900000 }) = 7623 := by
  decide

/-- Allaussage: Die Aufwertung ist in beiden Argumenten monoton (höherer Betrag oder höhere Aufwertungszahl ergibt nie
    weniger). -/
theorem aufwerten_monoton (b b' az az' : Nat) (hb : b ≤ b') (haz : az ≤ az') :
    aufwerten b az ≤ aufwerten b' az' := by
  simp only [aufwerten]
  have h1 : b * az ≤ b' * az' := Nat.mul_le_mul hb haz
  omega

/-- Allaussage: Der Betrag 2027 ist genau bei der Aufwertungszahl 1,000 gleich dem von 2026 (bei jeder anderen
    Aufwertungszahl verschieden; schon bei 1,001 ist er um einen Cent höher;
    Aufwertungszahl in Tausendsteln, Rundung kaufmännisch, Annahme 2). -/
theorem selbstaendig2027_gleich_gdw (az : Nat) :
    selbstaendig2027 az = selbstaendig2026 ↔ az = 1000 := by
  simp only [selbstaendig2027, aufwerten, selbstaendig2026]
  omega

/-- Beispiel (Anwendung von `selbstaendig2027_gleich_gdw`): Bei 1,000 bleibt es bei 12,95 Euro, bei 1,001 sind es 12,96 Euro,
    bei 0,999 (Abwertung, kein Fall des Gesetzes) 12,94 Euro. Bei 1,100 sind 1 295 Cent mal 1,100 genau 1 424,5 Cent: die
    kaufmännische Rundung (Annahme 2) ergibt 1 425 Cent (14,25 Euro), Abrunden 1 424 Cent. -/
example : selbstaendig2027 1000 = 1295 ∧ selbstaendig2027 1001 = 1296 ∧ selbstaendig2027 1002 = 1298 ∧
    selbstaendig2027 999 = 1294 ∧ selbstaendig2027 1100 = 1425 := by
  decide

/-- Allaussage: Bei jeder Aufwertungszahl ab 1,000 (§ 108a Abs 1 ASVG) steigt der Betrag 2027 je Tausendstel höchstens um 2 Cent (1,295 Cent je
    Tausendstel, aufgerundet), und das Jahr mit zwölf Monaten kostet mindestens die 155,40 Euro von 2026, sofern die
    Aufwertungszahl mindestens 1,000 beträgt. -/
theorem selbstaendig2027_schritt (az : Nat) (h : 1000 ≤ az) :
    selbstaendig2027 (az + 1) ≤ selbstaendig2027 az + 2 ∧ 15540 ≤ selbstaendigJahr (selbstaendig2027 az) 12 := by
  simp only [selbstaendig2027, aufwerten, selbstaendig2026, selbstaendigJahr]
  omega

/-- Allaussage zu `selbstaendig_teiljahr`: In einem Kalenderjahr zahlt ein Selbständiger 2026 im Modell nie mehr als
    155,40 Euro, wenn er höchstens zwölf Versicherungsmonate hat, und genau dann 155,40 Euro, wenn er zwölf hat. -/
theorem selbstaendig_jahr_hoechstens (m : Nat) (h : m ≤ 12) :
    selbstaendigJahr selbstaendig2026 m ≤ 15540 ∧ (selbstaendigJahr selbstaendig2026 m = 15540 ↔ m = 12) := by
  simp only [selbstaendigJahr, selbstaendig2026]
  omega

/-- Beispiel (Anwendung auf Zahlen): Mit der angenommenen Aufwertungszahl 1,030 beträgt der Betrag 2027 13,34 Euro
    (1 295 Cent mal 1,030, gerundet 1 334 Cent), das Jahr 160,08 Euro. Die Aufwertungszahl 2027 ist hier Parameter; kundgemacht
    sind seit BGBl. II Nr. 386/2026 1,046 und 13,55 Euro. -/
example : selbstaendig2027 1030 = 1334 ∧ selbstaendigJahr (selbstaendig2027 1030) 12 = 16008 := by
  decide

end AustrianLawLean.ASVG.Unfallversicherungsbeitrag
