import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anstaltspflege, Pflegekostenzuschuss und medizinische Hauskrankenpflege (§§ 144, 145, 148 bis 152 ASVG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 144 (`NOR40211071`), § 145
(`NOR40061173`), § 148 (`NOR40211072`), § 149 (`NOR40252084`), § 150 (`NOR40061176`), § 150a (`NOR12093635`), § 151 (`NOR40049396`),
§ 152 (`NOR40211205`). Ohne Stichtag: Das Modell rechnet den geltenden Text. Bei Behandlung im Ausland gehen die Verordnung (EG)
Nr. 883/2004 und die Richtlinie 2011/24/EU mit den §§ 131 ff vor; das rechnet das Modell nicht.

Zitate:
* **§ 144 Abs 1 Satz 1 ASVG:** „ist, sofern in dem Bundesland, in dem die erkrankte Person ihren Wohnsitz oder Beschäftigungsort hat,
  eine solche geeignete Krankenanstalt besteht und die erkrankte Person nicht mit ihrer Zustimmung in einer anderen Krankenanstalt
  untergebracht wird, zu gewähren, wenn und solange es die Art der Krankheit erfordert.“
* **§ 144 Abs 3 ASVG:** „Ist die Anstaltspflege oder die medizinische Hauskrankenpflege nicht durch die Notwendigkeit ärztlicher
  Behandlung bedingt, so wird sie nicht gewährt.“
* **§ 145 Abs 2 Satz 1 ASVG:** „In Fällen, in denen mit der Aufnahme in die Anstaltspflege bis zur Einweisung durch den
  Versicherungsträger ohne Gefahr für den Erkrankten nicht zugewartet werden konnte,“
* **§ 150 Abs 1 ASVG:** „War die Anstaltspflege notwendig, so hat der Versicherungsträger dem Versicherten einen Pflegekostenzuschuß zu
  leisten, wenn“
* **§ 150a Satz 1 ASVG:** „Der Versicherungsträger hat die für eine Organtransplantation notwendigen Anmelde- und Registrierungskosten zu
  übernehmen.“
* **§ 151 Abs 3 Satz 3 ASVG:** „Zur medizinischen Hauskrankenpflege gehören nicht die Grundpflege und die hauswirtschaftliche Versorgung
  des Kranken.“
* **§ 151 Abs 5 ASVG:** „wird für ein und denselben Versicherungsfall für die Dauer von längstens vier Wochen gewährt.“ „Darüber hinaus
  wird sie nach Vorliegen einer ärztlichen Bewilligung des chef- und kontrollärztlichen Dienstes der Sozialversicherungsträger
  weitergewährt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 28. Dezember 2026 (‚ASVG §144‘: 36 Treffer, 10 gelesen; §145: 12, 10 gelesen; §149: 5; §150: 3; §150a: 1;
§151: 6; §152: 1). VwGH und VfGH nicht abgefragt.
* **OGH RS0106684** (`ECLI:AT:OGH0002:1996:RS0106684`): »Ist die Anstaltspflege nicht durch die Notwendigkeit ärztlicher Behandlung bedingt (Asylierung), so wird sie nicht gewährt (§ 144 Abs 3 ASVG).«
* **OGH RS0084002** (`ECLI:AT:OGH0002:1991:RS0084002`): »Ein Behandlungsfall liegt dann vor, wenn prognostisch festgestellt werden kann, dass das beim Versicherten vorliegende Leiden einer Behandlung zugänglich ist, wenn auch nur eine geringfügige Besserung des Grundleidens erhofft wird oder wenn die Behandlung eine Verschlechterung des Zustandes hintanzuhalten geeignet ist, mag auch das Grundleiden als solches nicht mehr behebbar sein.«
* **OGH RS0135235** (`ECLI:AT:OGH0002:2024:RS0135235`): »Nimmt ein Versicherter aus eigenem, also ohne Einweisung durch den Versicherungsträger, Anstaltspflege in einer landesgesundheitsfondsfinanzierten Krankenanstalt in Anspruch, ohne dass die Voraussetzungen des § 145 Abs 2 ASVG vorliegen, führt das nicht zum Verlust seines Anspruchs auf die Sachleistung, sondern dazu, dass er die Kosten der Anstaltspflege zunächst selbst zu tragen hat.«
* **OGH RS0115257** (`ECLI:AT:OGH0002:2001:RS0115257`): »Wenn der Chefarzt die Bewilligung zur Weitergewährung der Hauskrankenpflege verweigert, hat der Versicherte dagegen kein Rechtsmittel. Er hat aber die Möglichkeit, sich die begehrten medizinischen Leistungen und qualifizierten Pflegeleistungen privat zu verschaffen und Kostenersatz zu begehren.«
* **OGH RS0115258** (`ECLI:AT:OGH0002:2001:RS0115258`): »Bei der medizinischen Hauskrankenpflege steht die Sachleistungsgewährung im Vordergrund.«
* **OGH RS0124612** (`ECLI:AT:OGH0002:2009:RS0124612`): »Die hier zu beurteilende Tätigkeit der Durchführung von Sondenernährung bei liegender Magensonde fällt in den Tätigkeitsbereich der Pflegehelfer bei der Mitarbeit bei therapeutischen Verrichtungen nach §84 Abs4 Z4 GuKG und stellt daher keine Leistung der medizinischen Hauskrankenpflege dar.«

## Spannungen

### Sondenernährung trotz Nennung im Gesetz keine medizinische Hauskrankenpflege

**Art:** Einschränkung

**Wortlaut:** § 151 Abs 3 Satz 2: „Die Tätigkeit umfaßt medizinische Leistungen und qualifizierte Pflegeleistungen, wie die Verabreichung von Injektionen, Sondenernährung, Dekubitusversorgung.“ (`NOR40049396`)

**Rechtsprechung:** OGH RS0124612, 24. 2. 2009: »Die hier zu beurteilende Tätigkeit der Durchführung von Sondenernährung bei liegender
Magensonde fällt in den Tätigkeitsbereich der Pflegehelfer bei der Mitarbeit bei therapeutischen Verrichtungen nach §84 Abs4 Z4 GuKG
und stellt daher keine Leistung der medizinischen Hauskrankenpflege dar.« (zum damaligen Berufsrecht)

**Modell:** Die Einordnung wird nicht gerechnet; die Art der Leistung ist Eingabe.

## Befunde

* **Pflegefall (`asvg_pflegefall_nein`):** Ohne Notwendigkeit ärztlicher Behandlung zahlt die Kasse weder Spital noch Hauskrankenpflege.
* **Aufnahme ohne Einweisung (`asvg_notaufnahme_gleichgestellt`):** In dringenden Fällen gilt die Aufnahme in eine
  Fondskrankenanstalt als Einweisung, sofern die übrigen Voraussetzungen vorliegen; ebenso in einer eigenen oder Vertragsanstalt,
  wenn im Wohnsitzland keine Fondsanstalt besteht oder die Person zustimmt. Sonst sagt der Text nichts.
* **Vier Wochen (`asvg_hkp_vier_wochen`):** Nach 28 Tagen Hauskrankenpflege braucht die Weitergewährung eine chefärztliche Bewilligung.

## Annahmen und Lesarten

* Vier Wochen sind 28 Tage gewährter Hauskrankenpflege desselben Versicherungsfalls.
* Ob eine Behandlung notwendig ist und ob eine Krankheit Spitalspflege erfordert, ist Bewertung.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p148/z1: Aufnahmepflicht der Krankenanstalten; Grundsatzbestimmung, siehe `KAKuG.Aufnahme`.
* @nicht-modelliert 10008147/p144/abs1/satz2: Entsprechende Geltung des § 134 (Dauer der Krankenbehandlung), siehe `ASVG` § 134.
* @nicht-modelliert 10008147/p144/abs6: Kostenbeitrag in der Spitalsambulanz nach der Verordnung nach § 31; nicht erfasst.
* @nicht-modelliert 10008147/p145/abs1/satz1: Einweisung als Handlung des Trägers.
* @nicht-modelliert 10008147/p145/abs2/satz2: Anzeige der Anstalt an den Träger binnen acht Tagen; Pflicht zwischen Anstalt und Träger.
* @nicht-modelliert 10008147/p150/abs2/satz1: Zahlung durch den Fonds in der Höhe nach der Abrechnung des § 149 Abs 3 vorletzter Satz; Geldfluss.
* @nicht-modelliert 10008147/p150/abs3: Kostenbeitrag nach § 447f Abs 7 und Gegenverrechnung mit dem Pauschalbetrag.
* @nicht-modelliert 10008147/p150a/t1/satz2: Zahlung an den, der die Kosten getragen hat; Zahlungsempfänger.
* @nicht-modelliert 10008147/p151/abs2: Wer die Hauskrankenpflege erbringt; Organisation.
* @nicht-modelliert 10008147/p152/abs1/satz1: Teilnahme betrieblicher Gesundheitseinrichtungen am Versorgungssystem; Organisation und Vertragswesen.
* @nicht-modelliert 10008147/p152/abs1/satz2: Ermächtigung des Dachverbandes zum Vertragsabschluss.
* @nicht-modelliert 10008147/p152/abs2: Wirkung der Gesamtverträge; Vertragswesen.
* @nicht-modelliert 10008147/p148/t1/satz1: Grundsatzbestimmung über die Beziehungen zwischen Trägern und Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z2: Grundsatzbestimmung über die Beziehungen zwischen Trägern und Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z3/satz1: Pauschalabgeltung der Krankenanstalten durch die Landesgesundheitsfonds; Geldfluss und Grundsatzbestimmung.
* @nicht-modelliert 10008147/p148/z3/lita: Pauschalabgeltung der Krankenanstalten durch die Landesgesundheitsfonds; Geldfluss und Grundsatzbestimmung.
* @nicht-modelliert 10008147/p148/z3/litb: Pauschalabgeltung der Krankenanstalten durch die Landesgesundheitsfonds; Geldfluss und Grundsatzbestimmung.
* @nicht-modelliert 10008147/p148/z3/litc: Pauschalabgeltung der Krankenanstalten durch die Landesgesundheitsfonds; Geldfluss und Grundsatzbestimmung.
* @nicht-modelliert 10008147/p148/z3/litd: Pauschalabgeltung der Krankenanstalten durch die Landesgesundheitsfonds; Geldfluss und Grundsatzbestimmung.
* @nicht-modelliert 10008147/p148/z3/s1: Pauschalabgeltung der Krankenanstalten durch die Landesgesundheitsfonds; Geldfluss und Grundsatzbestimmung.
* @nicht-modelliert 10008147/p148/z4: Grundsatzbestimmung über die Beziehungen zwischen Trägern und Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z5/satz1: Rechte der Versicherungsträger gegenüber den Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z5/lita: Rechte der Versicherungsträger gegenüber den Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z5/litb: Rechte der Versicherungsträger gegenüber den Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z5/litc: Rechte der Versicherungsträger gegenüber den Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z5/litd: Rechte der Versicherungsträger gegenüber den Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z6/satz1: Datenaustausch und Identitätsprüfung zwischen Anstalt und Träger; Vertragswesen.
* @nicht-modelliert 10008147/p148/z6/satz2: Datenaustausch und Identitätsprüfung zwischen Anstalt und Träger; Vertragswesen.
* @nicht-modelliert 10008147/p148/z6/satz3: Datenaustausch und Identitätsprüfung zwischen Anstalt und Träger; Vertragswesen.
* @nicht-modelliert 10008147/p148/z7: Grundsatzbestimmung über die Beziehungen zwischen Trägern und Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z8/satz1: Verfahren zwischen Fonds, Anstalten und Trägern.
* @nicht-modelliert 10008147/p148/z8/satz2: Verfahren zwischen Fonds, Anstalten und Trägern.
* @nicht-modelliert 10008147/p148/z8/satz3: Verfahren zwischen Fonds, Anstalten und Trägern.
* @nicht-modelliert 10008147/p148/z9: Grundsatzbestimmung über die Beziehungen zwischen Trägern und Krankenanstalten; Vertragswesen.
* @nicht-modelliert 10008147/p148/z10/satz1: Verträge zwischen Dachverband und Anstalten samt Anmerkungen; Vertragswesen.
* @nicht-modelliert 10008147/p148/z10/satz2: Verträge zwischen Dachverband und Anstalten samt Anmerkungen; Vertragswesen.
* @nicht-modelliert 10008147/p148/z10/satz3: Verträge zwischen Dachverband und Anstalten samt Anmerkungen; Vertragswesen.
* @nicht-modelliert 10008147/p148/z10/satz4: Verträge zwischen Dachverband und Anstalten samt Anmerkungen; Vertragswesen.
* @nicht-modelliert 10008147/p148/z10/satz5: Verträge zwischen Dachverband und Anstalten samt Anmerkungen; Vertragswesen.
* @nicht-modelliert 10008147/p148/z10/satz6: Verträge zwischen Dachverband und Anstalten samt Anmerkungen; Vertragswesen.
* @nicht-modelliert 10008147/p148/z10/satz7: Verträge zwischen Dachverband und Anstalten samt Anmerkungen; Vertragswesen.
* @nicht-modelliert 10008147/p149/abs1/satz3: Entsprechende Geltung des § 144 Abs 3; dort gerechnet.
* @nicht-modelliert 10008147/p149/abs2/satz1: Inhalt der Verträge (Grundsatzbestimmung); Vertragswesen.
* @nicht-modelliert 10008147/p149/abs2/satz2: Identitätsprüfung; Vertragswesen.
* @nicht-modelliert 10008147/p149/abs2/satz3: Pflicht zur e-card-Verwendung; Vertragswesen.
* @nicht-modelliert 10008147/p149/abs3/satz1: Pauschalzahlung an den Fonds; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3/satz2: Zusatzvertrag; Vertragswesen.
* @nicht-modelliert 10008147/p149/abs3/satz3: Überweisung an den Fonds; Geldfluss.
* @nicht-modelliert 10008147/p149/abs3/satz4: Abrechnung durch den Fonds; Geldfluss.
* @nicht-modelliert 10008147/p149/abs3/satz5: Verweis auf § 148 Z 8.
* @nicht-modelliert 10008147/p149/abs3b/satz1: Verpflegskosten durch Verträge; Vertragswesen.
* @nicht-modelliert 10008147/p149/abs3b/satz2: Ausnahme eigener Anstalten; Vertragswesen.
* @nicht-modelliert 10008147/p149/abs4/satz1: Vertrag über Anstalten der Unfallversicherung; Vertragswesen.
* @nicht-modelliert 10008147/p149/abs4/satz2: Vertragsparteien; Vertragswesen.
* @nicht-modelliert 10008147/p149/abs5/satz1: Berechnung und Verrechnung des Kostenbeitrags zwischen Anstalt, Träger und Fonds; Kostenbeitrag im Landesrecht und in § 447f.
* @nicht-modelliert 10008147/p149/abs5/satz2: Anmerkung über den aufgehobenen Abs 6.
* @nicht-modelliert 10008147/p149/abs3a/satz1: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3a/satz2: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3a/satz3: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3a/satz4: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3a/satz5: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3a/satz6: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3a/satz7: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3a/satz8: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
* @nicht-modelliert 10008147/p149/abs3a/satz9: Fortschreibung des Pauschalbetrags; Geldfluss zwischen Trägern.
-/

-- Modultabelle: §§ 144, 145, 148 bis 152 ASVG (Spital, Pflegekostenzuschuss, Hauskrankenpflege), OGH RS0106684, RS0135235, RS0115257 | `asvg_pflegefall_nein`, `asvg_notaufnahme_gleichgestellt`, `asvg_hkp_vier_wochen`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Anstaltspflege144

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Alle Voraussetzungen zugleich. -/
private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-- § 144 Abs 3: Ohne Notwendigkeit ärztlicher Behandlung keine Anstaltspflege und keine medizinische Hauskrankenpflege.
    @key 10008147/p144/abs3 -/
def aerztlichBedingt (notwendigkeitAerztlicherBehandlung pflege : Wertung) : Wertung :=
  und notwendigkeitAerztlicherBehandlung pflege

theorem asvg_pflegefall_nein (p : Wertung) : aerztlichBedingt nein p = nein := by cases p <;> decide

/-- § 144 Abs 1 Satz 1: Anstaltspflege in einer Fondskrankenanstalt, wenn und solange es die Art der Krankheit erfordert, sofern im
    Bundesland des Wohnsitzes oder Beschäftigungsorts eine geeignete besteht und die Person nicht mit Zustimmung anderswo liegt.
    Fehlt das, entscheidet sich die Frage nach anderen Bestimmungen (§§ 149, 150): `offen`, nicht `nein`.
    @key 10008147/p144/abs1/satz1 -/
def spitalspflege (behandlungNoetig artErfordert : Wertung) (geeigneteFondsKaImLand mitZustimmungAnderswo : Bool) : Wertung :=
  match aerztlichBedingt behandlungNoetig artErfordert with
  | nein => nein
  | w => if geeigneteFondsKaImLand && !mitZustimmungAnderswo then w else offen

theorem asvg_spitalspflege_beispiele :
    spitalspflege ja ja true false = ja ∧ spitalspflege nein ja true false = nein ∧ spitalspflege ja nein true false = nein ∧
    spitalspflege ja ja false false = offen ∧ spitalspflege ja ja true true = offen ∧ spitalspflege offen ja true false = offen := by decide

/-- Pflegeform nach der Art der Krankheit. -/
inductive Form where
  | hauskrankenpflege
  | anstaltspflege
  /-- Anstaltspflege darf gewährt werden, muss aber nicht (‚kann‘). -/
  | anstaltspflegeKann
  deriving DecidableEq, Repr

/-- § 144 Abs 1 Satz 3 und 4: Lässt die Art der Krankheit Hauskrankenpflege zu, ist sie statt der Anstaltspflege zu gewähren; ist sie
    nicht möglich, kann Anstaltspflege gewährt werden; lässt die Krankheit sie nicht zu, Anstaltspflege.
    @key 10008147/p144/abs1/satz3
    @key 10008147/p144/abs1/satz4 -/
def form (hauskrankenpflegeZulaessig hauskrankenpflegeMoeglich : Bool) : Form :=
  if !hauskrankenpflegeZulaessig then .anstaltspflege
  else if hauskrankenpflegeMoeglich then .hauskrankenpflege else .anstaltspflegeKann

theorem asvg_hkp_vor_spital :
    form true true = .hauskrankenpflege ∧ form true false = .anstaltspflegeKann ∧ form false true = .anstaltspflege := by decide

/-- § 144 Abs 2: Die erkrankte Person muss sich der Anstaltspflege unterziehen, wenn einer der vier Gründe vorliegt.
    @key 10008147/p144/abs2/satz1
    @key 10008147/p144/abs2/lita
    @key 10008147/p144/abs2/litb
    @key 10008147/p144/abs2/litc
    @key 10008147/p144/abs2/litd -/
def pflichtZurAnstaltspflege (nichtBeiHaeuslicherPflege beobachtungNoetig wiederholtZuwidergehandelt ansteckend : Wertung) : Wertung :=
  oder (oder nichtBeiHaeuslicherPflege beobachtungNoetig) (oder wiederholtZuwidergehandelt ansteckend)

theorem asvg_pflicht_ein_grund_genuegt :
    pflichtZurAnstaltspflege ja nein nein nein = ja ∧ pflichtZurAnstaltspflege nein nein nein ja = ja ∧
    pflichtZurAnstaltspflege nein nein nein nein = nein ∧ pflichtZurAnstaltspflege nein offen nein nein = offen := by decide

/-- § 144 Abs 4: Keine Anstaltspflege ist die Unterbringung in einer Pflegeanstalt für chronisch Kranke mit ärztlicher Betreuung und
    besonderer Pflege oder in einer Sonderkrankenanstalt, die vorwiegend der Rehabilitation von Versicherten dient.
    @key 10008147/p144/abs4 -/
def giltAlsAnstaltspflege (pflegeanstaltChronisch rehaSonderkrankenanstalt : Bool) : Bool :=
  !(pflegeanstaltChronisch || rehaSonderkrankenanstalt)

theorem asvg_ausgenommene_anstalten :
    giltAlsAnstaltspflege true false = false ∧ giltAlsAnstaltspflege false true = false ∧ giltAlsAnstaltspflege false false = true := by
  decide

/-- § 144 Abs 5: Notwendige Beförderungskosten sind zu übernehmen, wenn der körperliche Zustand oder die Entfernung des Wohnsitzes die
    Beförderung erfordern (§ 135 Abs 4 beachten: Höhe in der Satzung).
    @key 10008147/p144/abs5 -/
def befoerderung (zustandErfordert entfernungErfordert : Wertung) : Wertung := oder zustandErfordert entfernungErfordert

theorem asvg_befoerderung_zwei_gruende :
    befoerderung ja nein = ja ∧ befoerderung nein ja = ja ∧ befoerderung nein nein = nein := by decide

/-- § 145 Abs 1 Satz 2: Wünsche sind nur insoweit zu berücksichtigen, als die Art der Krankheit es zulässt und dem Träger kein
    Mehraufwand entsteht: beides notwendig.
    @key 10008147/p145/abs1/satz2 -/
def wunschZuBeruecksichtigen (artLaesstZu : Wertung) (mehraufwand : Bool) : Wertung := und artLaesstZu (ofBool (!mehraufwand))

theorem asvg_wunsch_ohne_mehraufwand : wunschZuBeruecksichtigen ja true = nein ∧ wunschZuBeruecksichtigen ja false = ja := by decide

/-- Art der Krankenanstalt der Aufnahme. -/
inductive Anstalt where
  /-- Über einen Landesgesundheitsfonds finanziert (§ 148). -/
  | fonds
  /-- Eigene Anstalt des Trägers oder andere Anstalt, mit der er in einem Vertragsverhältnis steht (§ 149 Abs 1). -/
  | eigeneOderVertrag
  /-- Jede andere (private) Anstalt. -/
  | andere
  deriving DecidableEq, Repr

/-- § 145 Abs 2 Satz 1 mit § 149 Abs 1 Satz 2: Konnte ohne Gefahr nicht bis zur Einweisung zugewartet werden, steht die Aufnahme in eine
    Fondskrankenanstalt der Einweisung gleich, sofern die übrigen Voraussetzungen des Anspruchs vorliegen. Dasselbe gilt für eine eigene
    oder Vertragsanstalt, wenn im Bundesland des Wohnsitzes keine Fondskrankenanstalt besteht oder die Person zustimmt. Ohne diese
    Bedingungen und für andere Anstalten sagt der Text nichts: `offen` (sind die Voraussetzungen des Abs 2 nicht erfüllt: `nein`).
    @key 10008147/p145/abs2/satz1
    @key 10008147/p149/abs1/satz2 -/
def aufnahmeGleichgestellt (anstalt : Anstalt) (fondsKaImLand zustimmt : Bool) (zuwartenOhneGefahr uebrigeVoraussetzungen : Wertung) :
    Wertung :=
  let lage := und (nicht zuwartenOhneGefahr) uebrigeVoraussetzungen
  match anstalt with
  | .fonds => lage
  | .eigeneOderVertrag => if !fondsKaImLand || zustimmt then lage else und lage offen
  | .andere => und lage offen

theorem asvg_notaufnahme_gleichgestellt :
    aufnahmeGleichgestellt .fonds true false nein ja = ja ∧ aufnahmeGleichgestellt .fonds true false ja ja = nein ∧
    aufnahmeGleichgestellt .fonds true false nein nein = nein ∧
    aufnahmeGleichgestellt .eigeneOderVertrag false false nein ja = ja ∧
    aufnahmeGleichgestellt .eigeneOderVertrag true true nein ja = ja ∧
    aufnahmeGleichgestellt .eigeneOderVertrag true false nein ja = offen ∧
    aufnahmeGleichgestellt .eigeneOderVertrag true false ja ja = nein ∧
    aufnahmeGleichgestellt .andere false true nein ja = offen ∧ aufnahmeGleichgestellt .andere true false ja ja = nein := by decide

/-- § 149 Abs 1 Satz 1: Einweisung in eine eigene oder eine Vertragsanstalt außerhalb der Fondskrankenanstalten, wenn im Bundesland des
    Wohnsitzes keine Fondskrankenanstalt besteht oder die Person zustimmt. ‚Kann‘: höchstens `offen`.
    @key 10008147/p149/abs1/satz1 -/
def einweisungAndereAnstalt (eigeneOderVertragsanstalt fondsKaImLand zustimmt : Bool) : Wertung :=
  if eigeneOderVertragsanstalt && (!fondsKaImLand || zustimmt) then offen else nein

theorem asvg_privatspital_nur_mit_zustimmung :
    einweisungAndereAnstalt true true false = nein ∧ einweisungAndereAnstalt true true true = offen ∧
    einweisungAndereAnstalt true false false = offen ∧ einweisungAndereAnstalt false false true = nein := by decide

/-- § 150 Abs 1: Pflegekostenzuschuss, wenn die Anstaltspflege notwendig war und entweder Fonds- oder Anstalten nach § 149 Abs 3 nicht
    zur Verfügung stehen und kein Vertrag zustande kommt (Z 1), oder die Person ohne Einweisung in einer Anstalt ohne Vertrag nach
    § 149 lag (Z 2).
    @key 10008147/p150/abs1/satz1
    @key 10008147/p150/abs1/z1
    @key 10008147/p150/abs1/z2 -/
def pflegekostenzuschuss (notwendig : Wertung) (keineAnstaltUndKeinVertrag ohneEinweisungOhneVertrag : Bool) : Wertung :=
  und notwendig (ofBool (keineAnstaltUndKeinVertrag || ohneEinweisungOhneVertrag))

theorem asvg_zuschuss_nur_notwendig :
    pflegekostenzuschuss nein true true = nein ∧ pflegekostenzuschuss ja true false = ja ∧
    pflegekostenzuschuss ja false true = ja ∧ pflegekostenzuschuss ja false false = nein := by decide

/-- § 150 Abs 2 Satz 2: In den übrigen Fällen setzt die Satzung den Betrag je Verpflegstag fest (Durchschnitt der Fondsmittel); ohne
    Satzungsbetrag (`none`) keine Zahl.
    @key 10008147/p150/abs2/satz2 -/
def zuschussBetrag (satzungJeTag : Option Nat) (tage : Nat) : Option Nat := satzungJeTag.map (· * tage)

theorem asvg_zuschuss_je_tag : zuschussBetrag (some 20000) 3 = some 60000 ∧ zuschussBetrag none 3 = none := by decide

/-- § 150a Satz 1 und 3: Notwendige Anmelde- und Registrierungskosten einer Organtransplantation übernimmt die Kasse; die Satzung kann
    eine Obergrenze vorsehen (Cent).
    @key 10008147/p150a/t1/satz1
    @key 10008147/p150a/t1/satz3 -/
def registrierungsErsatz (notwendig : Wertung) (kosten : Nat) (obergrenze : Option Nat) : Option Nat :=
  match notwendig with
  | ja => some (min kosten (obergrenze.getD kosten))
  | nein => some 0
  | offen => none

theorem asvg_registrierung_obergrenze :
    registrierungsErsatz ja 1000 (some 800) = some 800 ∧ registrierungsErsatz ja 1000 none = some 1000 ∧
    registrierungsErsatz nein 1000 none = some 0 := by decide

/-- Was zur medizinischen Hauskrankenpflege gehört. -/
inductive Leistung where
  | medizinischOderQualifiziert
  | grundpflege
  | haushalt
  deriving DecidableEq, Repr

/-- § 151 Abs 3 Satz 2 und 3: Medizinische und qualifizierte Pflegeleistungen gehören dazu, Grundpflege und Haushalt nicht.
    @key 10008147/p151/abs3/satz2
    @key 10008147/p151/abs3/satz3 -/
def gehoertDazu : Leistung → Bool
  | .medizinischOderQualifiziert => true
  | .grundpflege | .haushalt => false

theorem asvg_hkp_keine_grundpflege :
    gehoertDazu .grundpflege = false ∧ gehoertDazu .haushalt = false ∧ gehoertDazu .medizinischOderQualifiziert = true := by decide

/-- § 151 Abs 1, Abs 3 Satz 1, Abs 5 und 6: Sachleistung am Tag: Art der Krankheit erfordert sie, ärztliche Behandlung ist nötig
    (§ 144 Abs 3), ärztliche Anordnung, nicht in einer Einrichtung nach § 144 Abs 4, Leistungsart gehört dazu, und entweder höchstens der
    28. Tag desselben Versicherungsfalls (`tageGewaehrt` einschließlich heute) oder chefärztliche Bewilligung.
    @key 10008147/p151/abs1
    @key 10008147/p151/abs3/satz1
    @key 10008147/p151/abs5/satz1
    @key 10008147/p151/abs5/satz2
    @key 10008147/p151/abs6 -/
def hauskrankenpflege (artErfordert behandlungNoetig : Wertung) (aerztlicheAnordnung : Bool) (inEinrichtungAbs4 : Bool)
    (leistung : Leistung) (tageGewaehrt : Nat) (bewilligung : Bool) : Wertung :=
  if !aerztlicheAnordnung || inEinrichtungAbs4 || !gehoertDazu leistung then nein
  else if decide (28 < tageGewaehrt) && !bewilligung then nein
  else aerztlichBedingt behandlungNoetig artErfordert

theorem asvg_hkp_vier_wochen :
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 28 false = ja ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 false = nein ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 true = ja ∧
    hauskrankenpflege ja ja false false .medizinischOderQualifiziert 1 false = nein ∧
    hauskrankenpflege ja ja true true .medizinischOderQualifiziert 1 false = nein ∧
    hauskrankenpflege ja ja true false .grundpflege 1 false = nein := by decide

/-- § 151 Abs 4: Wer weder Vertragspartner noch eigene Einrichtungen in Anspruch genommen hat, erhält Kostenersatz nach § 131.
    @key 10008147/p151/abs4 -/
def kostenersatz (vertragspartnerOderEigene : Bool) (anspruch : Wertung) : Wertung := und (ofBool (!vertragspartnerOderEigene)) anspruch

theorem asvg_hkp_wahlanbieter_ersatz : kostenersatz false ja = ja ∧ kostenersatz true ja = nein ∧ kostenersatz false nein = nein := by
  decide

/-- Fehlt die Art der Krankheit, die die Pflege erfordert, hilft die nötige Behandlung allein nicht. -/
theorem asvg_hkp_beide_noetig :
    hauskrankenpflege nein ja true false .medizinischOderQualifiziert 1 false = nein ∧
    hauskrankenpflege ja nein true false .medizinischOderQualifiziert 1 false = nein ∧
    spitalspflege ja nein true false = nein ∧ spitalspflege nein ja true false = nein := by
  decide

end AustrianLawLean.ASVG.Anstaltspflege144
