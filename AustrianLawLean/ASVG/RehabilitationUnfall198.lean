import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Berufliche und soziale Rehabilitation, Übergangsgeld, Hilfsmittel (§§ 198 bis 202 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 198 (`NOR12093690`), § 199 (`NOR40190893`), § 200 (`NOR12093692`), § 201 (`NOR40083061`), § 201a (`NOR12093694`), § 202 (`NOR12093695`).

Zitate:
* **§ 198 ASVG:**
  * § 198 Abs 1: „Durch die beruflichen Maßnahmen der Rehabilitation soll der Versehrte in die Lage versetzt werden, seinen früheren oder, wenn dies nicht möglich ist, einen neuen Beruf auszuüben.“
  * § 198 Abs 2 Satz 1: „Die beruflichen Maßnahmen der Rehabilitation umfassen insbesondere:“
  * § 198 Abs 2 Z 1 Satz 1: „die berufliche Ausbildung zur Wiedergewinnung oder Erhöhung der Erwerbsfähigkeit und, insoweit der Versehrte durch den Arbeitsunfall oder die Berufskrankheit in der Ausübung seines Berufes oder eines Berufes, der ihm zugemutet werden kann, wesentlich beeinträchtigt ist, die Ausbildung für einen neuen Beruf.“
  * § 198 Abs 2 Z 1 Satz 2: „Die berufliche Ausbildung wird so lange gewährt, als durch sie die Erreichung des angestrebten Zieles (§ 172) zu erwarten ist;“
  * § 198 Abs 2 Z 2: „die Gewährung von Zuschüssen, Darlehen und/oder sonstigen Hilfsmaßnahmen zur Ermöglichung der Fortsetzung der Erwerbstätigkeit;“
  * § 198 Abs 2 Z 3: „die Hilfe zur Erlangung einer Arbeitsstelle oder einer anderen Erwerbsmöglichkeit.“
  * § 198 Abs 3 Satz 1: „Als Maßnahmen im Sinne des Abs. 2 Z. 3 kann der Unfallversicherungsträger“
  * § 198 Abs 3 Z 1: „einem Versehrten, der eine Arbeitsstelle angenommen hat, in der er das volle Entgelt erst nach Erlangung der erforderlichen Fertigkeit erreichen kann, für die Übergangszeit, längstens aber für vier Jahre, einen Zuschuß bis zum vollen Entgelt gewähren;“
  * § 198 Abs 3 Z 2: „einem Versehrten Zuschüsse und/oder Darlehen zur Beschaffung von Arbeitskleidung oder einer Arbeitsausrüstung gewähren;“
  * § 198 Abs 3 Z 3: „dem Dienstgeber eines Versehrten, der eine Arbeitsstelle angenommen hat, in der er seine volle Leistungsfähigkeit erst nach Erlangung der erforderlichen Fertigkeit erreichen kann, für die Übergangszeit, längstens aber für vier Jahre, wenn er dem Versehrten das betriebsübliche Entgelt zahlt, einen Zuschuß gewähren.“
  * § 198 Abs 4: „Bei der Durchführung der Maßnahmen der beruflichen Rehabilitation hat der Träger der Unfallversicherung, soweit er die Durchführung dieser Maßnahmen nicht nach § 200 überträgt, mit dem Arbeitsmarktservice zusammenzuarbeiten.“
* **§ 199 ASVG:**
  * § 199 Abs 1: „Der Unfallversicherungsträger hat dem Versehrten für die Dauer einer Ausbildung gemäß § 198 Abs. 2 Z. 1 ein Übergangsgeld zu leisten.“
  * § 199 Abs 2 Satz 1: „Das Übergangsgeld gebührt im Ausmaß von 60 v. H. der Bemessungsgrundlage.“
  * § 199 Abs 2 Satz 2: „Es ist für die Angehörigen von Versehrten (§ 123) zu erhöhen, und zwar für den Ehegatten/die Ehegattin oder den eingetragenen Partner/die eingetragene Partnerin um 10 v. H. und für jeden sonstigen Angehörigen um 5 v. H. der Bemessungsgrundlage.“
  * § 199 Abs 2 Satz 3: „Das Gesamtausmaß des erhöhten Übergangsgeldes darf die Bemessungsgrundlage nicht übersteigen.“
  * § 199 Abs 2 Satz 4: „Es gebührt monatlich in der Höhe eines Zwölftels des Jahresbetrages gerundet auf Cent.“
  * § 199 Abs 3 Satz 1: „Auf das Übergangsgeld sind ein dem Versehrten gebührendes Erwerbseinkommen, eine sonst gebührende Geldleistung aus der Unfallversicherung, eine Pension aus dem Versicherungsfall der geminderten Arbeitsfähigkeit, ein Rehabilitationsgeld, ein Wiedereingliederungsgeld bzw. eine Beihilfe zur Deckung des Lebensunterhaltes durch das Arbeitsmarktservice anzurechnen.“
  * § 199 Abs 3 Satz 2: „Hinsichtlich der Ermittlung des Erwerbseinkommens aus einem land(forst)wirtschaftlichen Betrieb ist § 292 Abs. 5 und 7 entsprechend anzuwenden.“
  * § 199 Abs 4: „Während der Dauer einer Ausbildung gemäß § 198 Abs. 2 Z. 1 kann der Unfallversicherungsträger neben dem Übergangsgeld dem Versehrten einen Beitrag zu den Kosten des Unterhaltes für ihn und seine Angehörigen (§ 123) leisten, soweit billigerweise anzunehmen ist, daß der Versehrte die Kosten der bisherigen Lebensführung aus einem anderen Einkommen nicht decken kann.“
* **§ 200 ASVG:**
  * § 200 Abs 1 Satz 1: „Der Unfallversicherungsträger kann die Durchführung von beruflichen Maßnahmen der Rehabilitation dem Arbeitsmarktservice übertragen.“
  * § 200 Abs 1 Satz 2: „Er hat dem Arbeitsmarktservice die ausgewiesenen tatsächlichen Kosten soweit zu ersetzen, als sie über das hinausgehen, was dieses an Leistungen gewährt hätte, wäre ein Begehren auf derartige Maßnahmen gestellt worden.“
  * § 200 Abs 2: „Der Unfallversicherungsträger und das Arbeitsmarktservice können zur Abgeltung der Ersatzansprüche unter Bedachtnahme auf die Zahl der in Betracht kommenden Fälle und auf die Höhe der durchschnittlichen Kosten der in diesen Fällen gewährten beruflichen Maßnahmen der Rehabilitation die Zahlung jährlicher Pauschalbeträge vereinbaren.“
* **§ 201 ASVG:**
  * § 201 Abs 1: „Die sozialen Maßnahmen der Rehabilitation umfassen solche Leistungen, die über die Unfallheilbehandlung und die beruflichen Maßnahmen der Rehabilitation hinaus geeignet sind, zur Erreichung des im § 172 angestrebten Zieles beizutragen.“
  * § 201 Abs 2 Satz 1: „Als Maßnahmen im Sinne des Abs. 1 kann der Unfallversicherungsträger unter Bedachtnahme auf die wirtschaftlichen Verhältnisse des Versehrten insbesondere gewähren:“
  * § 201 Abs 2 Z 1: „einem Versehrten einen Zuschuß und/oder ein Darlehen zur Adaptierung der von ihm bewohnten oder zu bewohnenden Räumlichkeiten, durch die ihm deren Benutzung erleichtert oder ermöglicht wird;“
  * § 201 Abs 2 Z 2 Satz 1: „einem Versehrten, dem auf Grund seiner Behinderung die Benützung eines öffentlichen Verkehrsmittels nicht zumutbar ist,“
  * § 201 Abs 2 Z 2 lit a: „einen Zuschuß zu den Kosten für die Erlangung der Lenkerbefugnis,“
  * § 201 Abs 2 Z 2 lit b: „einen Zuschuß und/oder ein Darlehen zum Ankauf bzw. zur Adaptierung eines Personenkraftwagens.“
  * § 201 Abs 3: „Als Maßnahme im Sinne des Abs. 1 kann der Unfallversicherungsträger auch den Versehrtensport, wenn er in Gruppen und unter ärztlicher Betreuung ausgeübt wird, durch die Gewährung von Zuschüssen an die in Betracht kommenden Einrichtungen gegen Nachweis der widmungsgemäßen Verwendung fördern.“
  * § 201 Abs 4: „Als Maßnahme im Sinne des Abs. 1 kann der Unfallversicherungsträger überdies durch die Gewährung von Zuschüssen an die in Betracht kommenden Einrichtungen einer Gemeinde, einer Gebietskörperschaft, des Arbeitsmarktservice, des Bundesamtes für Soziales und Behindertenwesen, eines Sozialversicherungsträgers sowie einer gesetzlichen beruflichen Vertretung der Dienstgeber und Dienstnehmer die Beschäftigung des Versehrten in einem Integrativen Betrieb und in einer Einrichtung der Beschäftigungstherapie fördern.“
  * § 201 Abs 5: „Mittel der Unfallversicherung können auch zur Förderung und Unterstützung von gemeinnützigen Einrichtungen, die die Förderung der wirtschaftlichen, sozialen und kulturellen Interessen von Behinderten zum Ziele haben, verwendet werden.“
* **§ 201a ASVG:**
  * § 201a Satz 1: „Die Einleitung von Maßnahmen der Rehabilitation des Unfallversicherungsträgers bedarf der Zustimmung des Versehrten.“
  * § 201a Satz 2: „Vor dessen Entscheidung ist der Versehrte vom Versicherungsträger über das Ziel und die Möglichkeiten der Rehabilitation nachweislich in geeigneter Weise zu informieren und zu beraten.“
  * § 201a Satz 3: „Der Versehrte hat bei der Durchführung der Maßnahmen der Rehabilitation entsprechend mitzuwirken.“
* **§ 202 ASVG:**
  * § 202 Abs 1 Satz 1: „Der Versehrte hat Anspruch auf Versorgung mit Körperersatzstücken, orthopädischen Behelfen und anderen Hilfsmitteln, die erforderlich sind, um den Erfolg der Heilbehandlung zu sichern oder die Folgen des Arbeitsunfalles oder der Berufskrankheit zu erleichtern.“
  * § 202 Abs 1 Satz 2: „Alle diese Hilfsmittel müssen den persönlichen und beruflichen Verhältnissen des Versehrten angepaßt sein.“
  * § 202 Abs 2: „Wenn bei einem Arbeitsunfall ein Körperersatzstück, ein orthopädischer Behelf oder ein anderes Hilfsmittel schadhaft oder unbrauchbar wird oder verlorengeht, hat der Träger der Unfallversicherung die Kosten für die Beseitigung des eingetretenen Schadens zu übernehmen.“
  * § 202 Abs 3 Satz 1: „Schadhaft oder unbrauchbar gewordene oder verlorengegangene Hilfsmittel sind auf Kosten des Trägers der Unfallversicherung wieder herzustellen oder zu erneuern.“
  * § 202 Abs 3 Satz 2: „Vor Ablauf einer festgesetzten Gebrauchsdauer besteht der Anspruch auf Ersatz oder Erneuerung nur, wenn der Versehrte glaubhaft macht, daß ihn an der Beschädigung, Unbrauchbarkeit oder dem Verlust des Hilfsmittels kein Verschulden trifft.“
  * § 202 Abs 4: „Hat der Versehrte die Hilfsmittel selbst beschafft oder instandsetzen lassen, so gebührt ihm, wenn die Beschaffung oder Instandsetzung erforderlich und zweckmäßig war, der Ersatz in dem Betrage, den der Träger der Unfallversicherung hätte aufwenden müssen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, OGH (Justiz): § 198 (13 Treffer, die ersten 10 gelesen), § 199 (1 Treffer zum deutschen Recht, nicht verwendet), § 202 (5 Treffer); §§ 200, 201, 201a ohne Treffer unter diesen Normen. VwGH und VfGH nicht abgefragt.
* OGH **RS0113476** (10ObS45/00s): »Der Unfallversicherungsträger hat dem Versicherten die zeitlich grundsätzlich unbefristete berufliche Ausbildung solange zu gewähren, solange eine begründete Aussicht auf Erfolg besteht.«
* OGH **RS0113477** (10ObS45/00s): »Wenn eine Rehabilitationsmaßnahme über Jahre nur jeweils einen zeitlich beschränkten Teil eines Jahres dauert, gebührt das Übergangsgeld nur für die konkrete Dauer der Maßnahme.«
* OGH **RS0084299** (10ObS347/88): »Die Träger der Unfallversicherung können sowohl im Rahmen der beruflichen Rehabilitation (§ 198 Abs 2 ASVG, wie auch als soziale Maßnahme der Rehabilitation (§ 201 Abs 2 Z 2 lit b ASVG) Zuschüsse zum Ankauf eines Personenkraftwagens gewähren.«
* OGH **RS0131107** (10ObS56/16g u. a.): »Der Versehrte hat daher einen Grundanspruch auf die erforderliche (geeignete) Versorgung gemäß § 202 Abs 1 ASVG, nicht jedoch einen Anspruch auf ein bestimmtes Hilfsmittel.« und »Wünscht der Versehrte eine nicht erforderliche, höhere Kosten bedingende Ausführung, die in seinen persönlichen oder beruflichen Verhältnissen keine Begründung findet, so hat er die Mehrkosten zu tragen.«
* OGH **RS0106161** (10ObS2363/96i): »Für den Anspruch auf Ersatz oder Erneuerung von schadhaft oder unbrauchbar gewordenen oder verloren gegangenen Hilfsmitteln ist nicht maßgeblich, ob ein Verschulden am Unfall besteht, sondern ob ein solches an der Beschädigung des Hilfsmittels des Versehrten mitwirkte.«

## Spannungen

Keine festgestellt.

## Befunde

* Während einer beruflichen Ausbildung nach § 198 Abs 2 Z 1 ist Übergangsgeld zu leisten: 60 Prozent der Bemessungsgrundlage, mit Zuschlägen für Ehegatten und Angehörige, höchstens 100 Prozent; Einkommen und andere Leistungen werden angerechnet.
* Auf Körperersatzstücke und Hilfsmittel besteht Anspruch, aber nicht auf ein bestimmtes Modell.

## Nicht modelliert

* @nicht-modelliert 10008147/p198/abs1: Ziel der beruflichen Maßnahmen.
* @nicht-modelliert 10008147/p198/abs4: Zusammenarbeit mit dem Arbeitsmarktservice.
* @nicht-modelliert 10008147/p198/abs2/satz1: Einleitung der nicht abschließenden Aufzählung; die Ziffern 2 und 3 sind Arten der Maßnahmen, Ziffer 2 (Zuschüsse, Darlehen, sonstige Hilfsmaßnahmen) ohne eigene Voraussetzung.
* @nicht-modelliert 10008147/p198/abs2/z2: Zuschüsse, Darlehen und Hilfsmaßnahmen zur Fortsetzung der Erwerbstätigkeit ohne eigene Voraussetzung oder Höhe.
* @nicht-modelliert 10008147/p198/abs2/z3: Hilfe zur Erlangung einer Stelle; die Zuschüsse dazu stehen in Abs 3.
* @nicht-modelliert 10008147/p199/abs3/satz2: Ermittlung land- und forstwirtschaftlichen Einkommens nach § 292.
* @nicht-modelliert 10008147/p200/abs1/satz1: Übertragung an das Arbeitsmarktservice, zwischen den Stellen.
* @nicht-modelliert 10008147/p200/abs1/satz2: Kostenersatz zwischen den Stellen.
* @nicht-modelliert 10008147/p200/abs2: Pauschalbeträge zwischen den Stellen.
* @nicht-modelliert 10008147/p201/abs1: Umschreibung der sozialen Maßnahmen.
* @nicht-modelliert 10008147/p201/abs3: Förderung des Versehrtensports durch Zuschüsse an Einrichtungen.
* @nicht-modelliert 10008147/p201/abs4: Zuschüsse an Einrichtungen für Integrative Betriebe und Beschäftigungstherapie.
* @nicht-modelliert 10008147/p201/abs5: Förderung gemeinnütziger Einrichtungen.
* @nicht-modelliert 10008147/p201a/t1/satz2: Informations- und Beratungspflicht des Trägers vor der Entscheidung, ohne eigene Rechtsfolge im Text.
* @nicht-modelliert 10008147/p201a/t1/satz3: Mitwirkungspflicht ohne eigene Rechtsfolge im Text.
* @nicht-modelliert 10008147/p202/abs1/satz2: Anpassung an persönliche und berufliche Verhältnisse, Maßstab der Versorgung.

**Annahmen:** (1) Die Fassungen gelten ab den Inkrafttretensdaten der Dokumente (§§ 198, 200 ab 1. 7. 1994, § 199 ab 19. 1. 2017, § 201 ab 1. 1. 2004, § 201a ab 1. 1. 1977); davor geben die Funktionen mit Stichtag keine Antwort. Die Funktionen ohne Stichtag (§ 198 Abs 3, § 199 Abs 2 bis 4, § 202) rechnen die geltende Fassung. (2) ‚Gerundet auf Cent‘ (§ 199 Abs 2) wird kaufmännisch gerechnet. (3) Die Vier-Jahres-Grenze wird in vollen Monaten gezählt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 198 bis 202 ASVG, OGH RS0113476, RS0113477, RS0131107, RS0106161 | `asvg_ausbildung_erfolg`, `asvg_uebergangsgeld_hoechstens`, `asvg_oeffi_fuehrerschein`, `asvg_hilfsmittel_verschulden`

namespace AustrianLawLean.ASVG.RehabilitationUnfall198

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis einer Befugnis oder eines Anspruchs. -/
inductive Stand where
  | pflicht
  | kann
  | ausgeschlossen
  /-- Die gerechnete Vorschrift sagt dazu nichts. -/
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- § 198 Abs 2 Z 1: Berufliche Ausbildung zur Wiedergewinnung oder Erhöhung der Erwerbsfähigkeit
    (`zweck`); die Ausbildung für einen neuen Beruf (`neuerBeruf`) statt dessen nur, soweit die Person
    im eigenen oder zumutbaren Beruf durch die Folgen wesentlich beeinträchtigt ist
    (`beeintraechtigt`). Sie wird so lange gewährt, als das Ziel zu erreichen ist (`erfolg`); dann ist
    sie zu gewähren (RS0113476). Ohne Zustimmung der versehrten Person wird sie nicht eingeleitet
    (§ 201a). Vor dem 1. 7. 1994 offen.
    @key 10008147/p198/abs2/z1/satz1
    @key 10008147/p198/abs2/z1/satz2 -/
def ausbildung (stichtag : Datum) (neuerBeruf zustimmung : Bool)
    (zweck beeintraechtigt erfolg : Wertung) : Stand :=
  if Datum.lt stichtag ⟨1994, 7, 1⟩ then .offen
  else if !zustimmung then .ausgeschlossen
  else
    let grund := Wertung.und (if neuerBeruf then beeintraechtigt else zweck) erfolg
    match grund with
    | .ja => .pflicht
    | .nein => .ausgeschlossen
    | .offen => .offen

theorem asvg_ausbildung_erfolg :
    ausbildung ⟨2026, 1, 1⟩ true true .offen .ja .ja = .pflicht ∧
    ausbildung ⟨2026, 1, 1⟩ true true .ja .nein .ja = .ausgeschlossen ∧
    ausbildung ⟨2026, 1, 1⟩ false true .ja .nein .ja = .pflicht ∧
    ausbildung ⟨2026, 1, 1⟩ false true .nein .ja .ja = .ausgeschlossen ∧
    ausbildung ⟨2026, 1, 1⟩ false true .offen .ja .ja = .offen ∧
    ausbildung ⟨2026, 1, 1⟩ false true .ja .ja .nein = .ausgeschlossen ∧
    ausbildung ⟨2026, 1, 1⟩ false false .ja .ja .ja = .ausgeschlossen ∧
    ausbildung ⟨2026, 1, 1⟩ true true .ja .offen .ja = .offen ∧
    ausbildung ⟨1994, 6, 30⟩ false true .ja .ja .ja = .offen ∧
    ausbildung ⟨1994, 7, 1⟩ false true .ja .ja .ja = .pflicht := by decide

/-- § 198 Abs 3 Z 1 und 3: Zuschuss für die Übergangszeit, wenn die angenommene Stelle das volle
    Entgelt bzw. die volle Leistung erst nach Erlangung der Fertigkeit erreichen lässt (`vollSpaeter`),
    längstens vier Jahre (`monate`, der wievielte Monat). Z 3: an den Dienstgeber nur, wenn er das
    betriebsübliche Entgelt zahlt (`ueblich`; für Z 1 `true`).
    @key 10008147/p198/abs3/satz1
    @key 10008147/p198/abs3/z1
    @key 10008147/p198/abs3/z3 -/
def uebergangszuschuss (angenommen ueblich : Bool) (vollSpaeter : Wertung) (monate : Nat) : Stand :=
  if !angenommen || !ueblich || decide (48 < monate) then .ausgeschlossen
  else match vollSpaeter with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen

theorem asvg_zuschuss_vier_jahre :
    uebergangszuschuss true true .ja 48 = .kann ∧ uebergangszuschuss true true .ja 49 = .ausgeschlossen ∧
    uebergangszuschuss false true .ja 1 = .ausgeschlossen ∧
    uebergangszuschuss true false .ja 1 = .ausgeschlossen ∧
    uebergangszuschuss true true .offen 1 = .offen := by decide

/-- § 198 Abs 3 Z 1: Der Zuschuss reicht höchstens bis zum vollen Entgelt (Cent). -/
def zuschussHoechstens (voll bezogen : Nat) : Nat := voll - bezogen

theorem asvg_zuschuss_bis_voll :
    zuschussHoechstens 250000 200000 = 50000 ∧ zuschussHoechstens 250000 260000 = 0 := by decide

/-- § 198 Abs 3 Z 2: Zuschüsse oder Darlehen für Arbeitskleidung oder Arbeitsausrüstung sind eine
    Kann-Maßnahme.
    @key 10008147/p198/abs3/z2 -/
def arbeitsausruestung (versehrt : Bool) : Stand := if versehrt then .kann else .nichtErfasst

theorem asvg_ausruestung_kann :
    arbeitsausruestung true = .kann ∧ arbeitsausruestung false = .nichtErfasst := by decide

/-! ## Übergangsgeld (§ 199) -/

/-- Prozentsatz der Bemessungsgrundlage (§ 199 Abs 2 Satz 1 bis 3): 60, für Ehegatten oder
    eingetragene Partner 10, je sonstigem Angehörigen (§ 123) 5 mehr, höchstens 100.
    @key 10008147/p199/abs2/satz1
    @key 10008147/p199/abs2/satz2
    @key 10008147/p199/abs2/satz3 -/
def prozent (partner : Bool) (sonstige : Nat) : Nat :=
  min (60 + (if partner then 10 else 0) + 5 * sonstige) 100

theorem asvg_uebergangsgeld_hoechstens :
    prozent false 0 = 60 ∧ prozent true 0 = 70 ∧ prozent true 2 = 80 ∧ prozent false 8 = 100 ∧
    prozent true 7 = 100 := by decide

theorem asvg_uebergangsgeld_nie_ueber_grundlage (p : Bool) (n : Nat) : prozent p n ≤ 100 :=
  Nat.min_le_right _ _

/-- § 199 Abs 1 und Abs 2 Satz 4: monatliches Übergangsgeld in Cent aus der Bemessungsgrundlage
    (`bg`, Cent je Jahr) während der Ausbildung (`inAusbildung`): ein Zwölftel des Jahresbetrags auf
    Cent gerundet. Außerhalb der Ausbildung (ausbildungsfreie Zeit, RS0113477) `some 0`. Vor dem
    19. 1. 2017 keine Antwort.
    @key 10008147/p199/abs1
    @key 10008147/p199/abs2/satz4 -/
def monatlich (stichtag : Datum) (inAusbildung partner : Bool) (sonstige bg : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2017, 1, 19⟩ then none
  else if inAusbildung then some ((prozent partner sonstige * bg + 600) / 1200)
  else some 0

theorem asvg_uebergangsgeld_monat :
    monatlich ⟨2026, 1, 1⟩ true false 0 3600000 = some 180000 ∧
    monatlich ⟨2026, 1, 1⟩ true true 1 3600000 = some 225000 ∧
    monatlich ⟨2026, 1, 1⟩ true false 0 3600010 = some 180001 ∧
    monatlich ⟨2026, 1, 1⟩ false false 0 3600000 = some 0 ∧
    monatlich ⟨2017, 1, 18⟩ true false 0 3600000 = none ∧
    monatlich ⟨2017, 1, 19⟩ true false 0 3600000 = some 180000 := by decide

/-- § 199 Abs 3 Satz 1: Anzurechnen sind Erwerbseinkommen, andere Geldleistungen der
    Unfallversicherung, Pension aus dem Versicherungsfall der geminderten Arbeitsfähigkeit,
    Rehabilitationsgeld, Wiedereingliederungsgeld und Beihilfe zum Lebensunterhalt des
    Arbeitsmarktservice (alle in `angerechnet`, je Monat).
    @key 10008147/p199/abs3/satz1 -/
def auszahlung (uebergangsgeld : Nat) (angerechnet : List Nat) : Nat :=
  uebergangsgeld - angerechnet.foldl (· + ·) 0

theorem asvg_anrechnung :
    auszahlung 180000 [50000, 30000] = 100000 ∧ auszahlung 180000 [200000] = 0 ∧
    auszahlung 180000 [] = 180000 := by decide

/-- § 199 Abs 4: Neben dem Übergangsgeld kann während der Ausbildung ein Beitrag zum Unterhalt
    geleistet werden, soweit billigerweise anzunehmen ist, dass die Person die bisherige
    Lebensführung nicht aus anderem Einkommen decken kann (`nichtDeckbar`).
    @key 10008147/p199/abs4 -/
def unterhaltsbeitrag (inAusbildung : Bool) (nichtDeckbar : Wertung) : Stand :=
  if !inAusbildung then .nichtErfasst
  else match nichtDeckbar with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen

theorem asvg_unterhaltsbeitrag :
    unterhaltsbeitrag true .ja = .kann ∧ unterhaltsbeitrag true .nein = .ausgeschlossen ∧
    unterhaltsbeitrag true .offen = .offen ∧ unterhaltsbeitrag false .ja = .nichtErfasst := by decide

/-! ## Soziale Rehabilitation (§§ 201, 201a) -/

/-- Maßnahmen nach § 201 Abs 2. -/
inductive Massnahme where
  | wohnung
  | lenkerbefugnis
  | personenkraftwagen
  | sonstige
  deriving DecidableEq, Repr

/-- § 201 Abs 2: Zuschüsse und Darlehen (Ermessen unter Bedachtnahme auf die wirtschaftlichen
    Verhältnisse, `darlehen`: ist ein Darlehen begehrt). Z 1: Wohnungsadaptierung. Z 2: nur, wenn die
    Benützung öffentlicher Verkehrsmittel wegen der Behinderung unzumutbar ist
    (`oeffiUnzumutbar`); lit a nennt für die Lenkerbefugnis nur den Zuschuss. „insbesondere“:
    Nichtgenanntes ist offen. Vor dem 1. 1. 2004 offen.
    @key 10008147/p201/abs2/satz1
    @key 10008147/p201/abs2/z1
    @key 10008147/p201/abs2/z2/satz1
    @key 10008147/p201/abs2/z2/lita
    @key 10008147/p201/abs2/z2/litb -/
def sozialeMassnahme (stichtag : Datum) (m : Massnahme) (darlehen : Bool)
    (oeffiUnzumutbar : Wertung := .offen) : Stand :=
  if Datum.lt stichtag ⟨2004, 1, 1⟩ then .offen
  else match m with
    | .wohnung => .kann
    | .sonstige => .offen
    | .lenkerbefugnis =>
      match oeffiUnzumutbar with
      | .ja => if darlehen then .offen else .kann
      | .nein => .offen
      | .offen => .offen
    | .personenkraftwagen =>
      match oeffiUnzumutbar with
      | .ja => .kann
      | .nein => .offen
      | .offen => .offen

theorem asvg_oeffi_fuehrerschein :
    sozialeMassnahme ⟨2026, 1, 1⟩ .lenkerbefugnis false .ja = .kann ∧
    sozialeMassnahme ⟨2026, 1, 1⟩ .lenkerbefugnis true .ja = .offen ∧
    sozialeMassnahme ⟨2026, 1, 1⟩ .lenkerbefugnis false .nein = .offen ∧
    sozialeMassnahme ⟨2026, 1, 1⟩ .personenkraftwagen true .ja = .kann ∧
    sozialeMassnahme ⟨2026, 1, 1⟩ .wohnung true = .kann ∧
    sozialeMassnahme ⟨2026, 1, 1⟩ .sonstige false .ja = .offen ∧
    sozialeMassnahme ⟨2003, 12, 31⟩ .wohnung false = .offen ∧
    sozialeMassnahme ⟨2004, 1, 1⟩ .wohnung false = .kann := by decide

/-- § 201a Satz 1: Die Einleitung von Maßnahmen der Rehabilitation braucht die Zustimmung der
    versehrten Person; ohne sie ausgeschlossen, mit ihr folgt daraus allein nichts.
    @key 10008147/p201a/t1/satz1 -/
def einleitung (stichtag : Datum) (zustimmung : Bool) : Stand :=
  if Datum.lt stichtag ⟨1977, 1, 1⟩ then .offen
  else if zustimmung then .nichtErfasst else .ausgeschlossen

theorem asvg_ohne_zustimmung_nicht :
    einleitung ⟨2026, 1, 1⟩ false = .ausgeschlossen ∧ einleitung ⟨2026, 1, 1⟩ true = .nichtErfasst ∧
    einleitung ⟨1976, 12, 31⟩ false = .offen := by decide

/-! ## Hilfsmittel (§ 202) -/

/-- § 202 Abs 1 Satz 1: Anspruch auf Körperersatzstücke, orthopädische Behelfe und andere
    Hilfsmittel, die erforderlich sind, den Erfolg der Heilbehandlung zu sichern oder die Folgen zu
    erleichtern. Kein Anspruch auf ein bestimmtes Hilfsmittel (RS0131107).
    @key 10008147/p202/abs1/satz1 -/
def versorgungErforderlich (sichertErfolg erleichtert : Wertung) : Wertung :=
  Wertung.oder sichertErfolg erleichtert

theorem asvg_hilfsmittel_erforderlich :
    versorgungErforderlich .nein .ja = .ja ∧ versorgungErforderlich .ja .nein = .ja ∧
    versorgungErforderlich .nein .nein = .nein ∧ versorgungErforderlich .nein .offen = .offen := by decide

/-- Mehrkosten einer nicht erforderlichen, teureren Ausführung, für die persönliche und berufliche
    Verhältnisse keinen Grund geben (RS0131107): die versehrte Person trägt sie. -/
def mehrkosten (gewuenscht erforderlich : Nat) : Nat := gewuenscht - erforderlich

theorem asvg_mehrkosten :
    mehrkosten 500000 400000 = 100000 ∧ mehrkosten 300000 400000 = 0 := by decide

/-- § 202 Abs 2: Wird bei einem Arbeitsunfall ein Körperersatzstück, Behelf oder Hilfsmittel schadhaft,
    unbrauchbar oder geht verloren, trägt der Träger der Unfallversicherung die Kosten der Beseitigung.
    @key 10008147/p202/abs2 -/
def schadenBeiUnfall (beiArbeitsunfall : Bool) : Stand :=
  if beiArbeitsunfall then .pflicht else .nichtErfasst

theorem asvg_schaden_beim_unfall :
    schadenBeiUnfall true = .pflicht ∧ schadenBeiUnfall false = .nichtErfasst := by decide

/-- § 202 Abs 3: Schadhaft gewordene oder verlorene Hilfsmittel werden auf Kosten des Trägers
    wiederhergestellt oder erneuert; vor Ablauf einer festgesetzten Gebrauchsdauer
    (`vorAblauf`) nur, wenn glaubhaft gemacht wird, dass an Schaden oder Verlust kein Verschulden
    trifft (`keinVerschulden`; maßgeblich ist das Verschulden am Hilfsmittel, nicht am Unfall,
    RS0106161).
    @key 10008147/p202/abs3/satz1
    @key 10008147/p202/abs3/satz2 -/
def erneuerung (vorAblauf : Bool) (keinVerschulden : Wertung := .offen) : Stand :=
  if !vorAblauf then .pflicht
  else match keinVerschulden with
    | .ja => .pflicht
    | .nein => .ausgeschlossen
    | .offen => .offen

theorem asvg_hilfsmittel_verschulden :
    erneuerung false .nein = .pflicht ∧ erneuerung true .ja = .pflicht ∧
    erneuerung true .nein = .ausgeschlossen ∧ erneuerung true = .offen := by decide

/-- § 202 Abs 4: Wer selbst beschafft oder instandsetzen lassen hat, bekommt bei erforderlicher und
    zweckmäßiger Beschaffung den Betrag, den der Träger hätte aufwenden müssen (`traeger`). Liegen die
    tatsächlichen Kosten darunter, ist offen, ob nur diese ersetzt werden.
    @key 10008147/p202/abs4 -/
def ersatzSelbstbeschafft (noetigUndZweckmaessig : Wertung) (kosten traeger : Nat) : Option Nat :=
  match noetigUndZweckmaessig with
  | .ja => if traeger ≤ kosten then some traeger else none
  | .nein => some 0
  | .offen => none

theorem asvg_ersatz_hoechstens_traeger :
    ersatzSelbstbeschafft .ja 500000 400000 = some 400000 ∧
    ersatzSelbstbeschafft .ja 300000 400000 = none ∧
    ersatzSelbstbeschafft .nein 500000 400000 = some 0 ∧
    ersatzSelbstbeschafft .offen 500000 400000 = none := by decide

theorem asvg_zuschuss_nicht_ohne_nachlauf :
    uebergangszuschuss true true .nein 1 = .ausgeschlossen := by decide

/-- Ohne Angabe zur Zumutbarkeit bleibt der Führerschein- und der Auto-Zuschuss offen. -/
theorem asvg_oeffi_offen :
    sozialeMassnahme ⟨2026, 1, 1⟩ .lenkerbefugnis false = .offen ∧
    sozialeMassnahme ⟨2026, 1, 1⟩ .personenkraftwagen false = .offen := by decide

theorem asvg_einleitung_grenze :
    einleitung ⟨1977, 1, 1⟩ false = .ausgeschlossen := by decide

theorem asvg_ersatz_gleiche_kosten :
    ersatzSelbstbeschafft .ja 400000 400000 = some 400000 := by decide

end AustrianLawLean.ASVG.RehabilitationUnfall198
