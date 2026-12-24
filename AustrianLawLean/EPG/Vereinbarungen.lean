import AustrianLawLean.EheG.AufteilungVertraege

/-!
# Vorab-Vereinbarungen über die Aufteilung (§ 40 EPG)

Vereinbarungen im Voraus brauchen beim Ersparten und bei der Wohnung den Notariatsakt, sonst die Schriftform. Abweichen darf das
Gericht nur unter engen Voraussetzungen.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, EPG (Gesetzesnummer `20006586`): § 40 (`NOR40112741`), seit 1. Jänner
2010.

Daneben zum Vergleich: § 97 EheG (`NOR40108872`).

Zitate:
* **§ 40 Abs 1 EPG:** „Vereinbarungen, die im Voraus die Aufteilung der Ersparnisse oder die Aufteilung der Wohnung regeln, bedürfen zu ihrer Rechtswirksamkeit der Form eines Notariatsaktes. Vereinbarungen, die im Voraus die Aufteilung des übrigen Gebrauchsvermögens regeln, bedürfen der Schriftform.“
* **§ 40 Abs 2 EPG:** „Von einer im Voraus geschlossenen Vereinbarung über die Aufteilung der Ersparnisse und des Gebrauchsvermögens mit Ausnahme der Wohnung kann das Gericht bei der Aufteilung nur abweichen, soweit die Vereinbarung in einer Gesamtbetrachtung des in die Aufteilung einzubeziehenden Vermögens im Zeitpunkt der Aufteilungsentscheidung einen Teil unbillig benachteiligt, sodass ihm die Zuhaltung unzumutbar ist.“
* **§ 40 Abs 3 EPG:** „Von einer im Voraus geschlossenen Vereinbarung über die Nutzung der Wohnung durch einen Partner kann das Gericht bei der Aufteilung nur abweichen, soweit der andere Partner seine Lebensbedürfnisse nicht hinreichend decken kann oder eine deutliche Verschlechterung seiner Lebensverhältnisse hinnehmen müsste.“
* **§ 40 Abs 4 EPG:** „Weicht das Gericht von einer im Voraus geschlossenen Vereinbarung ab, so ist insbesondere auf die Gestaltung der partnerschaftlichen Lebensverhältnisse, die Dauer der Partnerschaft sowie darauf Bedacht zu nehmen, inwieweit der Vereinbarung eine rechtliche Beratung vorangegangen ist und in welcher Form sie geschlossen wurde.“
* **§ 40 Abs 5 EPG:** „Die Abs. 1 bis 4 gelten nicht für Vereinbarungen, die die eingetragenen Partner im Zusammenhang mit dem Verfahren auf Auflösung oder Nichtigerklärung der eingetragenen Partnerschaft geschlossen haben.“
* **§ 97 Abs 3 EheG** (Vergleich): „Von einer im Voraus geschlossenen Vereinbarung über die Nutzung der Ehewohnung durch einen Ehegatten kann das Gericht bei der Aufteilung nur abweichen, soweit der andere Ehegatte oder ein gemeinsames Kind seine Lebensbedürfnisse nicht hinreichend decken kann oder eine deutliche Verschlechterung seiner Lebensverhältnisse hinnehmen müsste.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

ErläutRV 485 BlgNR XXIV. GP, Zu § 40, gelesen am 24. Dezember 2026: ‚Diese Bestimmung entspricht dem § 97 EheG.‘

## Rechtsprechung

Abgefragt am 24. Dezember 2026: „EPG §40“ (Justiz und VfGH) 0 Treffer, Volltextsuche ‚§ 40 EPG‘ 0 Treffer. Zur Parallelbestimmung
§ 97 EheG (41 Treffer, 30 gelesen, siehe `EheG.AufteilungVertraege`), ergangen zum Eherecht:
* **OGH RS0135265** (`ECLI:AT:OGH0002:2024:RS0135265`, zu § 97 Abs 2 und 3 EheG): »Das Gericht kann von einer Vereinbarung über die Aufteilung einer Ehewohnung nach § 97 Abs 2 und Abs 3 EheG auch bei grober Unbilligkeit nur in Bezug auf die Nutzung dieser Wohnung abweichen.«

Einordnung: Dass bei einer Errungenschaftswohnung eine Ausgleichszahlung möglich ist, hat der OGH nur zum EheG entschieden
(1 Ob 95/24p). Für § 40 Abs 2 EPG, dessen Wortlaut die Wohnung ausnimmt, bleibt dieser Fall im Modell offen.

## Spannungen

Keine zwischen Wortlaut und Rechtsprechung zum EPG (keine Entscheidung).

**Wortlautfrage Errungenschaftswohnung:** siehe Einordnung oben (`epgAbweichungWohnung`).

## Befunde

* **Kind zählt bei der Wohnung nicht (`epgKindZaehltNicht`):** Abs 3 nennt nur den anderen Partner, § 97 Abs 3 EheG auch ein
  gemeinsames Kind.
* **Drei Maßstäbe (`epgAbweichungWohnung`):** Nutzung der Wohnung nach dem Bedarf, übriges Gebrauchsvermögen und Ersparnisse nach
  unbilliger Benachteiligung mit Unzumutbarkeit, die Zuordnung der Wohnung nie.
* **Im Verfahren (`epgImVerfahren`):** Vereinbarungen im Zusammenhang mit Auflösung oder Nichtigerklärung sind form- und
  abweichungsfrei nach Abs 1 bis 4.

**Annahmen:** (1) `geschlossen` ist der Tag der Vereinbarung; vor dem 1. Jänner 2010 gilt das EPG nicht. (2) Ein Notariatsakt
erfüllt auch die Schriftform.

## Nicht modelliert

* Die Gesichtspunkte beim Abweichen (Abs 4) und andere Unwirksamkeitsgründe (etwa § 879 ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 40 EPG (Form, Abweichen; anders als § 97 EheG ohne Bedarf des Kindes) | `epgFormDerVereinbarung`, `epgKindZaehltNicht`, `epgAbweichungWohnung`, `epgImVerfahren`

namespace AustrianLawLean.EPG.Vereinbarungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EheG.AufteilungVertraege (Gegenstand Form Abweichung formWirksam abweichung97)

/-- § 40 Abs 1 und 5 EPG: Ist die Vereinbarung der Form nach wirksam? `geschlossen`: Tag der Vereinbarung (`none`: vor 2010);
    `imVerfahren`: im Zusammenhang mit Auflösung oder Nichtigerklärung geschlossen. Rechnet wie § 97 EheG.
    * @key 20006586/p40/abs1/satz1
    * @key 20006586/p40/abs1/satz2
    * @key 20006586/p40/abs5 -/
def formGewahrt (geschlossen : Datum) (imVerfahren : Bool) (g : Gegenstand) (f : Form) : Option Wertung :=
  if Datum.lt geschlossen ⟨2010, 1, 1⟩ then none else some (formWirksam geschlossen imVerfahren g f)

/-- § 40 Abs 2, 3 und 5 EPG: Darf das Gericht von der Vereinbarung abweichen? `nurNutzung`: es geht um die Nutzung der Wohnung;
    `errungenschaft`: die Wohnung ist ganz oder teilweise gemeinsam erworben (OGH 1 Ob 95/24p zum EheG, für das EPG offen);
    `bedarfPartnerNichtGedeckt`, `verschlechterung`: nur der andere Partner, nicht ein Kind.
    * @key 20006586/p40/abs2
    * @key 20006586/p40/abs3
    * @key 20006586/p40/abs5
    * @nicht-modelliert 20006586/p40/abs4: Abwägungsgesichtspunkte beim Abweichen -/
def abweichen (geschlossen : Datum) (imVerfahren : Bool) (g : Gegenstand) (nurNutzung errungenschaft : Bool)
    (unbillig unzumutbar bedarfPartnerNichtGedeckt verschlechterung : Wertung) : Option Abweichung :=
  if Datum.lt geschlossen ⟨2010, 1, 1⟩ then none
  else
    let r := abweichung97 geschlossen imVerfahren g nurNutzung errungenschaft unbillig unzumutbar bedarfPartnerNichtGedeckt
      verschlechterung
    some (if r = .ausgleichszahlung then .offen else r)

/-- Notariatsakt bei Ersparnissen und Wohnung, sonst Schriftform; vor 2010 keine Antwort. -/
theorem epgFormDerVereinbarung :
    formGewahrt ⟨2020, 1, 1⟩ false .ersparnisse .notariatsakt = some .ja ∧
    formGewahrt ⟨2020, 1, 1⟩ false .ersparnisse .schriftlich = some .nein ∧
    formGewahrt ⟨2020, 1, 1⟩ false .ehewohnung .schriftlich = some .nein ∧
    formGewahrt ⟨2020, 1, 1⟩ false .uebrigesGebrauchsvermoegen .schriftlich = some .ja ∧
    formGewahrt ⟨2020, 1, 1⟩ false .uebrigesGebrauchsvermoegen .muendlich = some .nein ∧
    formGewahrt ⟨2010, 1, 1⟩ false .ehewohnung .notariatsakt = some .ja ∧
    formGewahrt ⟨2009, 12, 31⟩ false .ehewohnung .notariatsakt = none := by decide

/-- Der Bedarf eines Kindes allein führt nach § 40 Abs 3 nicht zum Abweichen, nach § 97 Abs 3 EheG (Partner oder Kind) schon. -/
theorem epgKindZaehltNicht :
    abweichen ⟨2020, 1, 1⟩ false .ehewohnung true false .nein .nein .nein .nein = some .keinAbweichen ∧
    abweichung97 ⟨2020, 1, 1⟩ false .ehewohnung true false .nein .nein (Wertung.oder .nein .ja) .nein = .abweichen := by decide

/-- Nutzung nach Bedarf oder Verschlechterung, sonst unbillig und unzumutbar; Zuordnung der Wohnung nie; die Errungenschaftsfrage
    ist offen. -/
theorem epgAbweichungWohnung :
    abweichen ⟨2020, 1, 1⟩ false .ehewohnung true false .nein .nein .ja .nein = some .abweichen ∧
    abweichen ⟨2020, 1, 1⟩ false .ehewohnung true false .nein .nein .nein .ja = some .abweichen ∧
    abweichen ⟨2020, 1, 1⟩ false .ehewohnung false false .ja .ja .ja .ja = some .keinAbweichen ∧
    abweichen ⟨2020, 1, 1⟩ false .ehewohnung false true .ja .ja .nein .nein = some .offen ∧
    abweichen ⟨2020, 1, 1⟩ false .ehewohnung false true .ja .nein .nein .nein = some .keinAbweichen ∧
    abweichen ⟨2020, 1, 1⟩ false .ersparnisse false false .ja .ja .nein .nein = some .abweichen ∧
    abweichen ⟨2020, 1, 1⟩ false .uebrigesGebrauchsvermoegen false false .ja .nein .ja .ja = some .keinAbweichen ∧
    abweichen ⟨2010, 1, 1⟩ false .ersparnisse false false .ja .ja .nein .nein = some .abweichen ∧
    abweichen ⟨2009, 12, 31⟩ false .ersparnisse false false .ja .ja .ja .ja = none := by decide

/-- Abs 5: Im Verfahren geschlossene Vereinbarungen kennen weder Form noch Abweichen nach Abs 1 bis 4. -/
theorem epgImVerfahren :
    formGewahrt ⟨2020, 1, 1⟩ true .ersparnisse .muendlich = some .ja ∧
    abweichen ⟨2020, 1, 1⟩ true .ersparnisse false false .ja .ja .ja .ja = some .keinAbweichen := by decide

end AustrianLawLean.EPG.Vereinbarungen
