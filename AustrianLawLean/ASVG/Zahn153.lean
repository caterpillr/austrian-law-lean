import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zahnbehandlung, Zahnersatz und Kieferregulierung (§§ 153, 153a ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 153 (`NOR40211073`), § 153a
(`NOR40211074`). § 153a Abs 1 gilt seit 1. Juli 2015 (§ 682 ASVG); sonst rechnet das Modell den geltenden
Text. Die Höhe der Zuschüsse, die Wartezeit und die Kriterien einer
erheblichen Fehlstellung stehen in Satzung und Verträgen.

Zitate:
* **§ 153 Abs 1 Satz 1 ASVG:** „Zahnbehandlung ist nach Maßgabe der Bestimmungen der Satzung zu gewähren.“
* **§ 153 Abs 1 Satz 2 ASVG:** „letztere, soweit sie zur Verhütung von schweren Gesundheitsschädigungen oder zur Beseitigung von
  berufsstörenden Verunstaltungen notwendig sind,“
* **§ 153 Abs 2 Satz 1 ASVG:** „Der unentbehrliche Zahnersatz kann unter Kostenbeteiligung des Versicherten gewährt werden.“
* **§ 153 Abs 3 Satz 3 und 4 ASVG:** „Insoweit Zuzahlungen zu den Leistungen der Zahnbehandlung und des Zahnersatzes vorgesehen sind,
  müssen diese“ „sind dafür Kostenbeiträge der Versicherten vorzusehen.“
* **§ 153a Abs 1 ASVG:** „Behandlungsbedürftigen Kindern und Jugendlichen wird bis zur Vollendung des 18. Lebensjahres unbeschadet des
  Anspruches nach § 153 die zahnmedizinisch geeignete Versorgung durch Kieferregulierung als Sachleistung gewährt. § 153 Abs. 3 dritter
  und vierter Satz sind nicht anzuwenden. Behandlungsbedürftigkeit liegt vor, wenn eine erhebliche Zahn- oder Kieferfehlstellung
  besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §153‘: 23 Treffer, 10 gelesen; ‚ASVG §153a‘: 0 Treffer unter dieser Norm, ohne
Suchworte und Volltext). VwGH und VfGH nicht abgefragt.
* **OGH RS0084059** (`ECLI:AT:OGH0002:1990:RS0084059`): »§ 153 Abs2 ASVG ist dahingehend auszulegen, dass es sich beim unentbehrlichen Zahnersatz um eine Pflichtleistung, also um eine Leistung handelt, auf die ein Rechtsanspruch besteht.«
* **OGH RS0083804** (`ECLI:AT:OGH0002:1993:RS0083804`): »Zweckmäßig ist der Zahnersatz, wenn die gesetzten Maßnahmen nach dem anerkannten Stand der medizinischen Wissenschaft zum Zeitpunkt der Maßnahme objektiv geeignet waren, die beeinträchtigten Funktionen des Kauens, Beißens oder Sprechens wiederherzustellen.«
* **OGH RS0108530** (`ECLI:AT:OGH0002:1997:RS0108530`): »Es ist verfassungsrechtlich unbedenklich, bei einem auch als Pflichtleistung zu erbringenden Zahnersatz zwischen abnehmbarem und festsitzendem zu differenzieren und letzteren unter bestimmten Gesichtspunkten nur subsidiär für den Fall, dass ein abnehmbarer Zahnersatz aus medizinischen Gründen nicht möglich ist, zu gewähren.«
* **OGH RS0084068** (`ECLI:AT:OGH0002:1992:RS0084068`): »Für Reparaturarbeiten an Zahnprothesen, die von einem zahntechnischen Laboratorium selbständig durchgeführt werden, besteht gegenüber dem Versicherungsträger kein Anspruch auf Kostenzuschuss.«

## Spannungen

### Unentbehrlicher Zahnersatz als Pflichtleistung trotz ‚kann‘

**Art:** Ergänzung

**Wortlaut:** § 153 Abs 2 Satz 1: „Der unentbehrliche Zahnersatz kann unter Kostenbeteiligung des Versicherten gewährt werden.“
(`NOR40211073`)

**Rechtsprechung:** OGH RS0084059: »§ 153 Abs2 ASVG ist dahingehend auszulegen, dass es sich beim unentbehrlichen Zahnersatz um eine
Pflichtleistung, also um eine Leistung handelt, auf die ein Rechtsanspruch besteht.«

**Modell:** Beide Lesarten sind wählbar (`zahnersatz`).

## Befunde

* **Zahnspange (`asvg_spange_bis_18`):** Der Sachleistungsanspruch besteht bis zur Vollendung des 18. Lebensjahres bei erheblicher
  Fehlstellung; Abs 3 dritter und vierter Satz (Zuzahlungen, Kostenbeiträge) gelten nicht. Eine Zuzahlung sieht § 153a nicht vor.
* **Wahlzahnarzt (`asvg_spange_erstattung`):** Die Erstattung verlangt Honorare im Internet und einen Gesamtvertrag über Richttarife,
  und nur solange die Versorgung sichergestellt oder nach § 343e Abs 3 gegeben ist.

## Annahmen und Lesarten

* Das 18. Lebensjahr ist am 18. Geburtstag vollendet. Beginnt die Behandlung davor und dauert sie darüber hinaus, sagt der Text nichts:
  `offen`.
* Zu ‚erheblich‘: Die Kriterien stehen in der Satzung (Abs 2); sie ist hier Bewertung.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p153/abs1/satz3: Ermächtigung der Satzung zu einer Wartezeit.
* @nicht-modelliert 10008147/p153/abs1/satz4: Entsprechende Geltung des § 121 Abs 3 (Wartezeit), siehe `ASVG` § 121.
* @nicht-modelliert 10008147/p153/abs2/satz3: Näheres in der Satzung.
* @nicht-modelliert 10008147/p153/abs3/satz1: Wer die Zahnbehandlung erbringt; Organisation.
* @nicht-modelliert 10008147/p153/abs3/satz2: Entsprechende Geltung des § 135 Abs 2 (Wahl des Arztes), siehe `ASVG/Krankenbehandlung133`.
* @nicht-modelliert 10008147/p153/abs3/satz3: Gleiche Höhe von Zuzahlungen bei Anbietern; Vertragswesen.
* @nicht-modelliert 10008147/p153/abs3/satz4: Kostenbeiträge in Zahnambulatorien; Höhe in der Veröffentlichung des Trägers.
* @nicht-modelliert 10008147/p153/abs3/satz5: Kostendeckende Festsetzung und Veröffentlichung.
* @nicht-modelliert 10008147/p153/abs4/satz1: Vorlagepflicht der e-card ohne eigene Rechtsfolge.
* @nicht-modelliert 10008147/p153/abs4/satz2: Service-Entgelt nach § 31c.
* @nicht-modelliert 10008147/p153/abs4a: Kostenbeitrag nach der Verordnung nach § 31; nicht erfasst.
* @nicht-modelliert 10008147/p153/abs5: Verweis auf die Reisekostenregeln des § 135 Abs 4 und 5.
* @nicht-modelliert 10008147/p153a/abs2: Regelung durch Satzung und Mustersatzung.
* @nicht-modelliert 10008147/p153a/abs3/satz1: Qualitätssicherungssystem des Dachverbandes.
* @nicht-modelliert 10008147/p153a/abs3/satz2: Überprüfung und Bericht der Träger.
* @nicht-modelliert 10008147/p153a/abs5/satz1: Kundmachung durch den Dachverband.
* @nicht-modelliert 10008147/p153a/abs6/satz1: Kostenzuschuss und Anforderungen regelt die Satzung.
-/

-- Modultabelle: §§ 153, 153a ASVG (Zahnbehandlung, Zahnersatz, Kieferregulierung), OGH RS0084059, RS0084068 | `asvg_spange_bis_18`, `asvg_spange_erstattung`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Zahn153

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Leistungsarten nach § 153 Abs 1 Satz 2. -/
inductive Art where
  | chirurgisch
  | konservierend
  | kieferregulierung
  deriving DecidableEq, Repr

/-- § 153 Abs 1 Satz 1 und 2: Chirurgische und konservierende Behandlung kommen in Betracht; Kieferregulierungen nur, soweit sie zur
    Verhütung schwerer Gesundheitsschädigungen oder zur Beseitigung berufsstörender Verunstaltungen notwendig sind. Maß und
    Bedingungen setzt die Satzung.
    @key 10008147/p153/abs1/satz1
    @key 10008147/p153/abs1/satz2 -/
def inBetracht (a : Art) (verhuetungOderVerunstaltung : Wertung) : Wertung :=
  match a with
  | .chirurgisch | .konservierend => ja
  | .kieferregulierung => verhuetungOderVerunstaltung

theorem asvg_regulierung_nur_bei_schaden :
    inBetracht .kieferregulierung nein = nein ∧ inBetracht .kieferregulierung ja = ja ∧ inBetracht .chirurgisch nein = ja := by decide

/-- Lesarten zum ‚kann‘ beim Zahnersatz. -/
inductive Lesart where
  /-- Wortlaut: Ermessen. -/
  | wortlaut
  /-- OGH RS0084059: Pflichtleistung. -/
  | rechtsprechung
  deriving DecidableEq, Repr

/-- § 153 Abs 2 Satz 1: Zahnersatz unter Kostenbeteiligung, wenn er unentbehrlich ist.
    @key 10008147/p153/abs2/satz1 -/
def zahnersatz (l : Lesart) (unentbehrlich : Wertung) : Wertung :=
  match unentbehrlich with
  | nein => nein
  | w => match l with
    | .wortlaut => offen
    | .rechtsprechung => w

theorem asvg_zahnersatz_lesarten :
    zahnersatz .wortlaut ja = offen ∧ zahnersatz .rechtsprechung ja = ja ∧ zahnersatz .rechtsprechung nein = nein ∧
    zahnersatz .wortlaut nein = nein := by decide

/-- § 153 Abs 2 Satz 2: Statt der Sachleistung sind auch Zuschüsse möglich (‚können‘).
    @key 10008147/p153/abs2/satz2 -/
def zuschussStattSachleistung (unentbehrlich : Wertung) : Wertung := if unentbehrlich = nein then nein else offen

theorem asvg_zuschuss_statt_sachleistung_nie_ja (w : Wertung) : zuschussStattSachleistung w ≠ ja := by cases w <;> decide

/-- § 153 Abs 3a: In Zahnambulatorien keine kosmetischen Luxusleistungen und keine umfangreichen festsitzenden Konstruktionen mit
    außergewöhnlichem Risiko.
    @key 10008147/p153/abs3a -/
def ambulatoriumDarf (festsitzend kosmetischerLuxus grossesRisiko : Bool) : Bool :=
  !(festsitzend && (kosmetischerLuxus || grossesRisiko))

theorem asvg_ambulatorium_kein_luxus :
    ambulatoriumDarf true true false = false ∧ ambulatoriumDarf true false true = false ∧ ambulatoriumDarf false true true = true := by
  decide

/-- § 153a Abs 1 Satz 1 und 3: Kieferregulierung als Sachleistung für behandlungsbedürftige Kinder und Jugendliche bis zur Vollendung
    des 18. Lebensjahres; bedürftig ist, wer eine erhebliche Zahn- oder Kieferfehlstellung hat. `beginn`: Beginn der Behandlung, `tag`:
    der gefragte Tag. Die Regel gilt seit 1. Juli 2015 (§ 682 ASVG): davor `nein`; für davor begonnene Behandlungen und für vor dem
    18. Geburtstag begonnene, die danach fortgesetzt werden, sagt der Text nichts (`offen`).
    @key 10008147/p153a/abs1/satz1
    @key 10008147/p153a/abs1/satz3 -/
def spange (geburtstag beginn tag : Datum) (erheblicheFehlstellung : Wertung) : Wertung :=
  let volljaehrig := geburtstag.plusJahre 18
  if tag.lt ⟨2015, 7, 1⟩ || erheblicheFehlstellung = nein then nein
  else if beginn.lt ⟨2015, 7, 1⟩ then offen
  else if tag.lt volljaehrig then erheblicheFehlstellung
  else if beginn.lt volljaehrig then offen else nein

theorem asvg_spange_bis_18 :
    spange ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ ⟨2028, 5, 4⟩ ja = ja ∧ spange ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ ⟨2028, 5, 5⟩ ja = offen ∧
    spange ⟨2010, 5, 5⟩ ⟨2028, 5, 5⟩ ⟨2028, 5, 6⟩ ja = nein ∧ spange ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ nein = nein ∧
    spange ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ offen = offen ∧
    spange ⟨2005, 5, 5⟩ ⟨2015, 6, 30⟩ ⟨2015, 6, 30⟩ ja = nein ∧ spange ⟨2005, 5, 5⟩ ⟨2015, 6, 30⟩ ⟨2015, 7, 1⟩ ja = offen ∧
    spange ⟨2005, 5, 5⟩ ⟨2015, 7, 1⟩ ⟨2015, 7, 1⟩ ja = ja := by decide

/-- § 153a Abs 1 Satz 2: Welche Sätze des § 153 Abs 3 bei dieser Sachleistung nicht gelten (dritter und vierter).
    @key 10008147/p153a/abs1/satz2 -/
def abs3SatzGiltBeiSpange (satz : Nat) : Bool := !(satz == 3 || satz == 4)

theorem asvg_spange_keine_zuzahlungsregeln :
    abs3SatzGiltBeiSpange 3 = false ∧ abs3SatzGiltBeiSpange 4 = false ∧ abs3SatzGiltBeiSpange 2 = true := by decide

/-- § 153a Abs 4: Kostenerstattung nach § 131 nur, wenn die Honorare veröffentlicht sind (Z 1) und ein Gesamtvertrag über Richttarife
    besteht (Z 2), und wenn und solange dieser die flächendeckende Sachleistungsversorgung sicherstellt oder sie nach § 343e Abs 3
    gegeben ist (Schlussteil).
    @key 10008147/p153a/abs4/satz1
    @key 10008147/p153a/abs4/z1
    @key 10008147/p153a/abs4/z2 -/
def erstattung (honorareImInternet gesamtvertragRichttarife : Bool) (versorgungSichergestellt : Wertung) : Wertung :=
  if honorareImInternet && gesamtvertragRichttarife then versorgungSichergestellt else nein

theorem asvg_spange_erstattung :
    erstattung true true ja = ja ∧ erstattung false true ja = nein ∧ erstattung true false ja = nein ∧ erstattung true true nein = nein ∧
    erstattung true true offen = offen := by decide

/-- § 153a Abs 5 Satz 2: Die Erstattung für Behandlungen, die bei der Kundmachung des Wegfalls oder Nichtzustandekommens des
    Gesamtvertrags schon begonnen waren, bleibt unberührt.
    @key 10008147/p153a/abs5/satz2 -/
def erstattungBleibt (beginn kundmachung : Datum) (anspruchVorher : Wertung) : Wertung :=
  if beginn.lt kundmachung then anspruchVorher else offen

theorem asvg_begonnene_behandlung_bleibt :
    erstattungBleibt ⟨2026, 1, 1⟩ ⟨2026, 2, 1⟩ ja = ja ∧ erstattungBleibt ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ ja = offen := by decide

/-- Bestimmungen der Kostenerstattung, deren Anwendung § 153a regelt. -/
inductive Erstattungsnorm where
  | p131
  | p131a
  | p131b
  deriving DecidableEq, Repr

/-- § 153a Abs 5 Satz 3 und Abs 6 Satz 2: Fällt ein Gesamtvertrag weg, ist § 131a nicht anzuwenden; § 131b ist bei dieser Leistung nie
    anzuwenden. Ob § 131a sonst gilt und ob § 131 gilt, sagen diese Sätze nicht (`offen`; zu § 131 siehe `erstattung`).
    @key 10008147/p153a/abs5/satz3
    @key 10008147/p153a/abs6/satz2 -/
def anzuwenden (n : Erstattungsnorm) (gesamtvertragWeggefallen : Bool) : Wertung :=
  match n with
  | .p131 => offen
  | .p131a => if gesamtvertragWeggefallen then nein else offen
  | .p131b => nein

theorem asvg_keine_vertragslos_regeln :
    anzuwenden .p131b false = nein ∧ anzuwenden .p131a true = nein ∧ anzuwenden .p131a false = offen ∧ anzuwenden .p131 true = offen := by
  decide

/-- Der Zuschuss statt der Sachleistung: nie `ja`. -/
theorem asvg_zuschuss_statt_drei_werte :
    zuschussStattSachleistung ja = offen ∧ zuschussStattSachleistung offen = offen ∧ zuschussStattSachleistung nein = nein := by
  decide

end AustrianLawLean.ASVG.Zahn153
