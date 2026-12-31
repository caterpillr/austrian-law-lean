import AustrianLawLean.ASVG.Mitwirkung457

/-!
# GSVG: Versicherungsunterlagen und Mitwirkung anderer Stellen (§§ 228 bis 229h)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 228 (`NOR40210913`),
§ 229 (`NOR12113595`), § 229a (`NOR40210914`), § 229b (`NOR40190971`), § 229c (`NOR40190972`), § 229d (`NOR40120903`),
§ 229e (`NOR12117784`), § 229f (`NOR40122594`), § 229g (`NOR40210915`), § 229h (`NOR40275051`). BGBl. I Nr. 147/2026
ändert diese Paragraphen nicht.

Die Paragraphen regeln, wer dem Versicherungsträger welche Daten liefert und wofür er sie verwenden darf, und dass er an die
rechtskräftige Feststellung eines Scheinunternehmens gebunden ist.

Personenkreis: nach dem GSVG Versicherte, ihre Angehörigen und Hinterbliebenen, Bezieher ausländischer Renten und Unternehmen;
die Regeln gelten für jeden Jahrgang.

Zitate:
* **§ 228 Abs 1 GSVG:** „genau aufzuzeichnen, diese Aufzeichnungen durch eine im Verordnungsweg zu bestimmende Frist aufzubewahren“
* **§ 229a Abs 2 GSVG:** „unaufgefordert die in Abs. 1 angeführten Daten von Personen zu übermitteln, die mit Einkünften aus
  Gewerbebetrieben oder aus selbständiger Arbeit veranlagt werden.“
* **§ 229b Abs 2 GSVG:** „Die übermittelten Daten dürfen nur zur Feststellung des Bestandes und des Umfanges von Leistungen nach
  diesem Bundesgesetz verwendet werden.“
* **§ 229h Abs 2 GSVG:** „Der Versicherungsträger ist an die rechtskräftige Feststellung des Vorliegens eines Scheinunternehmens
  durch das Amt für Betrugsbekämpfung nach § 8 SBBG gebunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Justiz): `GSVG §228`, `§229`, `§229a` bis `§229h` je 0 Treffer. VwGH, VfGH und BVwG nicht
abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 229h Abs 1 übermittelt die Mitteilungen über Scheinunternehmen den Krankenversicherungsträgern, Abs 2 bindet ‚den
  Versicherungsträger‘; wie dieser die Feststellung erfährt, sagt der Paragraph nicht.

## Befunde

* **Das Finanzamt meldet der Versicherung alle Einkunftsarten (`gsvg_daten_alle_einkunftsarten`).**
* **Die übermittelten Daten sind zweckgebunden (`gsvg_daten_zweckbindung`).**

## Annahmen und Lesarten

* ‚Dürfen nur … verwendet werden‘ ist eine Schranke, keine Erlaubnis: Für den genannten Zweck ist die Verwendung offen, für andere
  ausgeschlossen.
* Die Feststellung des Bestandes und Umfanges einer Witwenpension ist eine Feststellung von Leistungen; bei § 229b und § 229c ist sie
  daher nicht ausgeschlossen.
* Eine Verordnung zur Aufbewahrungsfrist nach § 228 wurde nicht gefunden; die Frist ist nicht gerechnet. Die Verordnung BGBl. Nr.
  117/1957 (vier Jahre) stützt sich auf § 457 ASVG und nennt die Träger der Krankenversicherung.

## Mutation

Geprüft am 31. Dezember 2026 mit tools/mutiere.py (`-j 1`). 54 gültige Mutanten, alle getötet. `daten229c` reicht den Wert des ASVG-Moduls weiter und hat keinen eigenen Mutanten.

## Nicht modelliert

@nicht-modelliert p228/abs2: Verordnungsermächtigung; begründet für Versicherte weder Recht noch Pflicht
@nicht-modelliert p229a/abs3/satz1: Verfahren und Zeitpunkt der Übermittlung bestimmen die Ministerien; die Pflicht zur Übermittlung steht in Abs 1 und 2
@nicht-modelliert p229a/abs3/satz2: Jahre vor 1998 betrafen die erstmalige Erfassung Selbständiger; keine Pflicht der Versicherten daraus
@nicht-modelliert p229a/abs3/satz3: Verfahren dazu bestimmen die Ministerien
@nicht-modelliert p229b/abs1/satz1: Datenlieferung der Finanzverwaltung zum Einheitswert; die Verwendungsschranke des Abs 2 ist gerechnet
@nicht-modelliert p229b/abs1/z1: Gegenstand der Lieferung (Ordnungsbegriff und Lage), ohne eigene Rechtsfolge
@nicht-modelliert p229b/abs1/z2: Gegenstand der Lieferung (Eigentümer und Anteil), ohne eigene Rechtsfolge
@nicht-modelliert p229b/abs1/z3: Gegenstand der Lieferung (Einheitswert und Berechnungsgrundlagen), ohne eigene Rechtsfolge
@nicht-modelliert p229b/abs1/z4: Gegenstand der Lieferung (Änderung und Stichtag), ohne eigene Rechtsfolge
@nicht-modelliert p229b/abs1/z5: Gegenstand der Lieferung (Zustellungsbevollmächtigte), ohne eigene Rechtsfolge
@nicht-modelliert p229b/abs1/z6: Gegenstand der Lieferung (Gesamtflächenänderungen), ohne eigene Rechtsfolge
@nicht-modelliert p229b/abs3: Verfahren der Übermittlung, Sache der Ministerien
@nicht-modelliert p229c/abs1/z1: Kreis der Personen mit Familienbeihilfe, für die geliefert wird; reine Datenlieferung
@nicht-modelliert p229c/abs1/z2: Anspruchsberechtigte als Teil derselben Datenlieferung
@nicht-modelliert p229c/abs3: Verfahren der Übermittlung, Sache der Ministerien
@nicht-modelliert p229d/abs3: Verfahren der Übermittlung durch Verordnung
@nicht-modelliert p229e/t1: Listen der Kammern der freien Berufe an den Versicherungsträger (bis Ende Jänner, Änderungen monatlich); Pflicht der Kammern, keine der Versicherten
@nicht-modelliert p229f/abs1: Weitergabe der Ruhendmeldung durch den Künstler-Sozialversicherungsfonds; die Ausnahme selbst steht in § 4 Abs 1 Z 9 (`GSVG.Ausnahmen`)
@nicht-modelliert p229f/abs2: Auskunft des Fonds an den Versicherungsträger für dessen Aufgaben, kein Recht der Versicherten
@nicht-modelliert p229g/abs3/satz1: Verfahren der Übermittlung, Sache der Ministerien
@nicht-modelliert p229g/abs3/satz2: Übermittlungsweg elektronisch über den Dachverband, keine Rechtsfolge für Versicherte
@nicht-modelliert p229h/abs1/satz1: Übermittlung an die Krankenversicherungsträger; die Bindung steht in Abs 2
@nicht-modelliert p229h/abs1/z1: Mitteilung über den Verdacht; die Vermutung selbst regelt das SBBG
@nicht-modelliert p229h/abs1/z2: Widerlegung der Vermutung, Regelung im SBBG
@nicht-modelliert p229h/abs1/z3: Feststellungsbescheid, Regelung im SBBG; die Bindung steht in Abs 2

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 228 bis 229h GSVG | `gsvg_daten_alle_einkunftsarten`, `gsvg_daten_zweckbindung`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Mitwirkung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 228 und 229 -/

/-- § 228 Abs 1: Muss der Versicherungsträger die Versicherungsunterlagen aufzeichnen, aufbewahren und dem Dachverband auf Verlangen
    bekanntgeben? Für jeden Versicherten, für den er Beiträge zur Pensionsversicherung einhebt; sonst sagt der Absatz nichts.
    @key p228/abs1 -/
def unterlagenPflicht (hebtPvBeitraegeEin : Bool) : Wertung := if hebtPvBeitraegeEin then ja else offen

/-- Stellen, die nach § 229 Tatsachen bekanntgeben. -/
inductive Stelle229 where
  | finanzamt
  | kriegsopferversorgung
  /-- Gesetzliche berufliche Vertretung der nach dem GSVG Pflichtversicherten. -/
  | berufsVertretung
  | sonstige
  deriving DecidableEq, Repr

/-- § 229: Muss die Stelle die Tatsache bekanntgeben? Die Finanzämter, die Behörden der Kriegsopferversorgung und die beruflichen
    Vertretungen der Pflichtversicherten: für die Durchführung der Pflichtversicherung und die Leistungsansprüche bedeutende, im
    Rahmen ihres Wirkungsbereiches festgestellte Tatsachen. Sonst sagt der Paragraph nichts.
    @key p229/t1 -/
def mussBekanntgeben229 (s : Stelle229) (bedeutend imWirkungsbereichFestgestellt : Bool) : Wertung :=
  if s != .sonstige && bedeutend && imWirkungsbereichFestgestellt then ja else offen

/-! ## § 229a: Einkommensdaten vom Finanzamt -/

/-- Die Daten des § 229a Abs 1. -/
inductive Datenart where
  /-- Name, Anschrift, Beitrags-, Steuer- und Versicherungsnummer, Geburtsdatum. -/
  | personendaten
  | landForst
  | selbstaendigeArbeit
  | gewerbebetrieb
  | nichtselbstaendigeArbeit
  | kapitalvermoegen
  | vermietungVerpachtung
  /-- Vorzeitige Abschreibung, Investitionsrücklage, Investitionsfreibetrag, nicht entnommener Gewinn. -/
  | beguenstigungen
  /-- Andere Daten. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 229a Abs 1 und 2: Müssen die Abgabenbehörden die Datenart übermitteln? Auf Ersuchen im Einzelfall, soweit zur Bemessung der
    Beiträge erforderlich (Abs 1), und unaufgefordert für Personen, die mit Einkünften aus Gewerbebetrieb oder selbständiger Arbeit
    veranlagt werden (Abs 2). Andere Daten und andere Fälle regelt der Paragraph nicht.
    @key p229a/abs1/satz1
    @key p229a/abs1/z1
    @key p229a/abs1/z2
    @key p229a/abs1/z3
    @key p229a/abs1/z4
    @key p229a/abs1/z5
    @key p229a/abs1/z6
    @key p229a/abs1/z7
    @key p229a/abs1/z8/satz1
    @key p229a/abs2 -/
def mussUebermitteln229a (aufErsuchenImEinzelfall erforderlichZurBemessung veranlagtGewerbeOderSelbstaendig : Bool)
    (d : Datenart) : Wertung :=
  if d != .sonstiges && ((aufErsuchenImEinzelfall && erforderlichZurBemessung) || veranlagtGewerbeOderSelbstaendig) then ja
  else offen

/-- § 229a Abs 1 Z 8 Satz 2 und 3: Gelten ausländische Einkünfte als Einkünfte aus Land- und Forstwirtschaft, selbständiger Arbeit
    oder Gewerbebetrieb (Z 2 bis 4)? Ja, wenn sie im Inland zu besteuern sind oder unter Progressionsvorbehalt befreit sind.
    Land- und forstwirtschaftliche Tätigkeit nach Anlage 2 zum BSVG gehört zu den Einkünften nach Z 2.
    @key p229a/abs1/z8/satz2 -/
def auslaendischeEinkuenfteUmfasst (imInlandZuBesteuern steuerbefreitMitProgression : Bool) : Wertung :=
  if imInlandZuBesteuern || steuerbefreitMitProgression then ja else offen

/-- § 229a Abs 1 Z 8 Satz 3: Umfassen die Einkünfte aus Land- und Forstwirtschaft die unternehmerische Tätigkeit nach Anlage 2
    zum BSVG? Für andere Tätigkeiten sagt der Satz nichts.
    @key p229a/abs1/z8/satz3 -/
def anlage2BsvgUmfasst (taetigkeitNachAnlage2 : Bool) : Wertung := if taetigkeitNachAnlage2 then ja else offen

/-! ## §§ 229b bis 229d, 229g: Zweckbindung -/

/-- Aus welchem Paragraphen die Daten stammen. -/
inductive Quelle where
  /-- § 229b: land- und forstwirtschaftliches Vermögen. -/
  | einheitswert
  /-- § 229c: Familienbeihilfe. -/
  | familienbeihilfe
  /-- § 229d: Bezüge für die Witwenpension. -/
  | witwenpension
  /-- § 229g: ausländische Renten. -/
  | auslandsrente
  deriving DecidableEq, Repr

/-- Wofür die Daten verwendet werden sollen. -/
inductive Zweck where
  /-- Feststellung des Bestandes und Umfanges von Leistungen. -/
  | leistungen
  /-- Feststellung des Bestandes und Umfanges der Witwen-, Witwer- oder Partnerpension. -/
  | witwenpensionFeststellung
  | beitragspflichten
  | anderes
  deriving DecidableEq, Repr

/-- §§ 229b Abs 2, 229c Abs 2, 229d Abs 2, 229g Abs 2: Dürfen die übermittelten Daten dafür verwendet werden? Ausgeschlossen für
    jeden anderen Zweck als den genannten; für den genannten offen (Schranke, keine Erlaubnis).
    @key p229b/abs2
    @key p229c/abs2
    @key p229d/abs2
    @key p229g/abs2 -/
def verwendbar (q : Quelle) (z : Zweck) : Wertung :=
  match q, z with
  | .einheitswert, .leistungen | .einheitswert, .witwenpensionFeststellung => offen
  | .familienbeihilfe, .leistungen | .familienbeihilfe, .witwenpensionFeststellung => offen
  | .witwenpension, .witwenpensionFeststellung => offen
  | .auslandsrente, .leistungen | .auslandsrente, .witwenpensionFeststellung | .auslandsrente, .beitragspflichten => offen
  | _, _ => nein

/-! ## §§ 229c, 229d und 229g: was geliefert wird -/

/-- § 229c Abs 1: Name, Versicherungsnummer und Anschrift (wie § 459b ASVG).
    @key p229c/abs1/satz1 -/
def daten229c : List String := ASVG.Mitwirkung457.familienbeihilfeDaten

/-- § 229d Abs 1: die Kalenderjahre vor dem Todesjahr, für die Bezüge auf Anfrage geliefert werden: bei der hinterbliebenen Person
    die letzten zwei, beim Verstorbenen die letzten vier (wie § 459c ASVG).
    @key p229d/abs1/satz1
    @key p229d/abs1/z1
    @key p229d/abs1/z2 -/
def bezugsjahre229d (todesjahr : Nat) (hinterbliebene : Bool) : List Nat :=
  ASVG.Mitwirkung457.bezugsjahre todesjahr hinterbliebene

/-- § 229d Abs 4: Gelten die nach § 145 Abs 5 zuständigen Stellen als Versicherungsträger im Sinne des § 183? Ja für die Ermittlung
    der Höhe der Witwen-, Witwer- oder Partnerpension; sonst sagt der Absatz nichts.
    @key p229d/abs4 -/
def giltAlsVersicherungstraeger229d (stelleNach145Abs5 zweckPensionshoehe : Bool) : Wertung :=
  if stelleNach145Abs5 && zweckPensionshoehe then ja else offen

/-- § 229g Abs 1: Haben die Abgabenbehörden die Angaben zur ausländischen Rente zu übermitteln? Bei Personen, die eine ausländische
    Rente beziehen oder bezogen haben und Anspruch auf Leistungen eines Krankenversicherungsträgers haben.
    @key p229g/abs1/satz1
    @key p229g/abs1/z1
    @key p229g/abs1/z2
    @key p229g/abs1/z3 -/
def auslandsrenteUebermitteln229g (bezieht bezogenHat anspruchKv : Bool) : Bool :=
  ASVG.Mitwirkung457.auslandsrenteUebermitteln bezieht bezogenHat anspruchKv

/-! ## § 229h Abs 2: Scheinunternehmen -/

/-- § 229h Abs 2: Ist der Versicherungsträger gebunden? An die rechtskräftige Feststellung des Scheinunternehmens durch das Amt für
    Betrugsbekämpfung nach § 8 SBBG; sonst sagt der Absatz nichts.
    @key p229h/abs2 -/
def gebundenAnScheinunternehmen (vomAmtNach8Sbbg rechtskraeftig : Bool) : Wertung :=
  if vomAmtNach8Sbbg && rechtskraeftig then ja else offen

/-! ## Sätze -/

/-- Für Veranlagte mit Gewerbe oder selbständiger Arbeit liefert das Finanzamt unaufgefordert jede Einkunftsart, auch Kapital und
    Vermietung. -/
theorem gsvg_daten_alle_einkunftsarten (d : Datenart) (h : d ≠ .sonstiges) (a b : Bool) :
    mussUebermitteln229a a b true d = ja := by
  cases d <;> cases a <;> cases b <;> simp_all [mussUebermitteln229a]

/-- Kein Zweck außer dem genannten: Familienbeihilfedaten nicht für Beitragspflichten, Witwenpensionsdaten nicht für andere
    Leistungen, ausländische Rentendaten auch für Beitragspflichten. -/
theorem gsvg_daten_zweckbindung :
    verwendbar .einheitswert .beitragspflichten = nein ∧ verwendbar .familienbeihilfe .beitragspflichten = nein ∧
    verwendbar .witwenpension .leistungen = nein ∧ verwendbar .witwenpension .beitragspflichten = nein ∧
    verwendbar .witwenpension .witwenpensionFeststellung = offen ∧ verwendbar .auslandsrente .beitragspflichten = offen ∧
    verwendbar .auslandsrente .anderes = nein ∧ verwendbar .einheitswert .leistungen = offen ∧
    verwendbar .einheitswert .witwenpensionFeststellung = offen ∧ verwendbar .familienbeihilfe .leistungen = offen ∧
    verwendbar .familienbeihilfe .witwenpensionFeststellung = offen ∧ verwendbar .auslandsrente .leistungen = offen ∧
    verwendbar .auslandsrente .witwenpensionFeststellung = offen ∧ verwendbar .einheitswert .anderes = nein ∧
    verwendbar .familienbeihilfe .anderes = nein ∧ verwendbar .witwenpension .anderes = nein := by decide

/-- Ohne Ersuchen und ohne Veranlagung, oder bei nicht erforderlichen Daten, sagt § 229a nichts. -/
theorem gsvg_229a_beispiele :
    mussUebermitteln229a true true false .kapitalvermoegen = ja ∧ mussUebermitteln229a true false false .gewerbebetrieb = offen ∧
    mussUebermitteln229a false true false .gewerbebetrieb = offen ∧ mussUebermitteln229a true true true .sonstiges = offen ∧
    auslaendischeEinkuenfteUmfasst true false = ja ∧ auslaendischeEinkuenfteUmfasst false true = ja ∧
    auslaendischeEinkuenfteUmfasst false false = offen ∧ anlage2BsvgUmfasst true = ja ∧ anlage2BsvgUmfasst false = offen := by
  decide

/-- Unterlagen, Bekanntgabepflicht, Scheinunternehmen und die Lieferungen der §§ 229c, 229d und 229g. -/
theorem gsvg_mitwirkung_beispiele :
    unterlagenPflicht true = ja ∧ unterlagenPflicht false = offen ∧
    mussBekanntgeben229 .finanzamt true true = ja ∧ mussBekanntgeben229 .kriegsopferversorgung true true = ja ∧
    mussBekanntgeben229 .berufsVertretung true true = ja ∧ mussBekanntgeben229 .sonstige true true = offen ∧
    mussBekanntgeben229 .finanzamt false true = offen ∧ mussBekanntgeben229 .finanzamt true false = offen ∧
    daten229c = ["Name", "Versicherungsnummer", "Anschrift"] ∧
    bezugsjahre229d 2026 true = [2024, 2025] ∧ bezugsjahre229d 2026 false = [2022, 2023, 2024, 2025] ∧
    giltAlsVersicherungstraeger229d true true = ja ∧ giltAlsVersicherungstraeger229d false true = offen ∧
    giltAlsVersicherungstraeger229d true false = offen ∧
    auslandsrenteUebermitteln229g false true true = true ∧ auslandsrenteUebermitteln229g true false true = true ∧
    auslandsrenteUebermitteln229g true false false = false ∧ auslandsrenteUebermitteln229g false false true = false ∧
    gebundenAnScheinunternehmen true true = ja ∧ gebundenAnScheinunternehmen true false = offen ∧
    gebundenAnScheinunternehmen false true = offen := by decide

end AustrianLawLean.GSVG.Mitwirkung
