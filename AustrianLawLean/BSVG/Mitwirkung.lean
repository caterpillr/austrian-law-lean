import AustrianLawLean.GSVG.Mitwirkung

/-!
# BSVG: Versicherungsunterlagen und Datenübermittlung anderer Stellen (§§ 216 bis 217c)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 216 (`NOR40211652`), § 217 (`NOR40247797`), § 217a (`NOR40190960`), § 217b (`NOR40120850`),
§ 217c (`NOR40190961`).

Ergänzend gelesen (nicht gerechnet): die Verordnung BGBl. Nr. 202/1988 in der Fassung BGBl. II Nr. 579/2020, §§ 1 bis 3
(Datenübermittlung nach § 217 Abs 2: Finanzamt Österreich, über Datenleitung, laufend, bei Feststellungsbescheiden).

Die Paragraphen regeln, welche Daten die Finanzämter, Abgabenbehörden, Kammern und die AMA dem Versicherungsträger
liefern, welche Daten er an die Abgabenbehörden meldet und wofür sie verwendet werden dürfen. Die Regeln für
Familienbeihilfe, Witwenpension und ausländische Renten entsprechen §§ 229c, 229d und 229g GSVG und sind von dort
übernommen.

Personenkreis: nach dem BSVG Versicherte, ihre Angehörigen und Hinterbliebenen und Bezieher ausländischer Renten; die
Regeln gelten für jeden Jahrgang. Daten: § 216 gilt seit 1. Jänner 2020, § 217 in der geltenden Fassung seit
1. November 2022, §§ 217a und 217c seit 1. April 2017, § 217b seit 1. Jänner 2010.

Zitate:
* **§ 216 Abs 1 BSVG:** „genau aufzuzeichnen, diese Aufzeichnungen durch eine im Verordnungsweg zu bestimmende Frist
  aufzubewahren“
* **§ 217 Abs 1 Satz 2 BSVG:** „Die Auskunftspflicht der Finanzämter erstreckt sich nicht auf Tatsachen, die aus
  finanzbehördlichen Bescheiden ersichtlich sind.“
* **§ 217 Abs 2a Satz 2 BSVG:** „in denen die Beitragsgrundlage nach § 23 Abs. 4e länger als drei Beitragsjahre zur
  Anwendung gelangt.“
* **§ 217 Abs 3 BSVG:** „Die übermittelten Daten dürfen nur für Zwecke der Feststellung der Versicherungs- und
  Beitragspflicht sowie zur Feststellung des Bestandes und des Umfanges von Leistungen nach diesem Bundesgesetz
  verwendet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz): `BSVG §216`, `§217`, `§217a`, `§217b` und `§217c` je 0 Treffer. VwGH, VfGH und
BVwG nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 217 Abs 1 Satz 2 nimmt von der Auskunftspflicht der Finanzämter Tatsachen aus Bescheiden aus; § 182 Z 2 verpflichtet
  die Behörden der Bundesfinanzverwaltung, auf Anfrage alle Tatsachen bekanntzugeben, ohne diese Ausnahme. Welche Regel
  vorgeht, sagt keine von beiden. `mussBekanntgeben217` rechnet nur § 217 Abs 1.

## Befunde

* **Das Finanzamt muss Bescheidtatsachen nicht nach § 217 Abs 1 melden (`bsvg_finanzamt_bescheid`).** Die
  Einkommensdaten aus Bescheiden laufen über Abs 2.
* **Die Daten sind zweckgebunden (`bsvg_daten_zweck`).**

## Annahmen und Lesarten

* ‚Dürfen nur … verwendet werden‘ ist eine Schranke, keine Erlaubnis: Für den genannten Zweck ist die Verwendung offen,
  für andere ausgeschlossen.
* Eine Verordnung zur Aufbewahrungsfrist nach § 216 Abs 1 wurde nicht gefunden: Die Verordnung BGBl. Nr. 117/1957 (vier
  Jahre) nennt die Träger der Krankenversicherung und ist nicht für den Versicherungsträger nach dem BSVG gerechnet.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py (`-j 1`). 62 gültige Mutanten, 61 getötet; der Überlebende vertauscht zwei
gleichrangige Argumente. Übernommene Regeln tragen keine eigenen Mutanten.

## Nicht modelliert

@nicht-modelliert p216/abs2: Verordnungsermächtigung; begründet für Versicherte weder Recht noch Pflicht
@nicht-modelliert p217/abs2/z1: Gegenstand der Lieferung (Ordnungsbegriff und Lage), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z1a: Gegenstand der Lieferung (Grundstücks- und Grundbuchsnummern), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z1b: Gegenstand der Lieferung (Flächen und Nutzungen), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z1c: Gegenstand der Lieferung (Flächen mit Zuschlägen), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z2: Gegenstand der Lieferung (Eigentümer und Anteil), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z3: Gegenstand der Lieferung (Einheitswert und Berechnungsgrundlagen), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z3a: Gegenstand der Lieferung (Zuschläge nach § 35 BewG), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z3b: Gegenstand der Lieferung (Zu- und Abschläge), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z3c: Gegenstand der Lieferung (Dauerkulturen), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z4: Gegenstand der Lieferung (Änderung und Stichtag), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z5: Gegenstand der Lieferung (Zustellungsbevollmächtigte), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z6: Gegenstand der Lieferung (Gesamtflächenänderungen), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs2/z7: Gegenstand der Lieferung (Personen mit Einkünften nach § 21 Abs 2 Z 2 EStG), ohne eigene Rechtsfolge
@nicht-modelliert p217/abs4: Verfahren und Zeitpunkt bestimmt die Verordnung BGBl. Nr. 202/1988 (Finanzamt Österreich, Datenleitung, laufend); keine Rechtsfolge für Versicherte
@nicht-modelliert p217/abs5: Verfahren der Übermittlung der AMA-Daten, Sache der Ministerien
@nicht-modelliert p217a/abs3: Verfahren der Übermittlung, Sache der Ministerien
@nicht-modelliert p217b/abs3: Verfahren der Übermittlung durch Verordnung
@nicht-modelliert p217c/abs3/satz1: Verfahren der Übermittlung, Sache der Ministerien
@nicht-modelliert p217c/abs3/satz2: Übermittlungsweg elektronisch über den Dachverband, keine Rechtsfolge für Versicherte
@nicht-modelliert p217c/abs3/satz3: Anmerkung zum Dachverband, kein Normtext

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 216 bis 217c BSVG | `bsvg_finanzamt_bescheid`, `bsvg_daten_zweck`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Mitwirkung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GSVG.Mitwirkung (Stelle229 Zweck Quelle)

/-! ## §§ 216 und 217 Abs 1 -/

/-- § 216 Abs 1: Muss der Versicherungsträger die Versicherungsunterlagen aufzeichnen, aufbewahren und dem Dachverband auf
    Verlangen bekanntgeben? Für jeden Versicherten, für den er Beiträge zur Pensionsversicherung einhebt; sonst sagt der
    Absatz nichts.
    @key p216/abs1 -/
def unterlagenPflicht (hebtPvBeitraegeEin : Bool) : Wertung := GSVG.Mitwirkung.unterlagenPflicht hebtPvBeitraegeEin

/-- § 217 Abs 1: Muss die Stelle die Tatsache nach diesem Absatz bekanntgeben? Finanzämter, Behörden der
    Kriegsopferversorgung und die beruflichen Vertretungen der Pflichtversicherten: für Leistungsansprüche bedeutende, im
    Wirkungsbereich festgestellte Tatsachen; Finanzämter nicht, was aus finanzbehördlichen Bescheiden ersichtlich ist.
    Andere Regeln (§ 182 Z 2) bleiben außer Betracht.
    @key p217/abs1/satz1
    @key p217/abs1/satz2 -/
def mussBekanntgeben217 (s : Stelle229) (bedeutendFuerLeistung imWirkungsbereichFestgestellt ausBescheidErsichtlich : Bool) :
    Wertung :=
  if s == .finanzamt && ausBescheidErsichtlich then nein
  else if s != .sonstige && bedeutendFuerLeistung && imWirkungsbereichFestgestellt then ja else offen

/-! ## § 217 Abs 2 bis 2c: Vermögens- und Einkommensdaten -/

/-- § 217 Abs 2 Satz 1: Haben die Abgabenbehörden die Daten zum land- und forstwirtschaftlichen Vermögen (§ 29 BewG) zu
    übermitteln? Soweit sie für die Vollziehung erforderlich sind; welche, zählen die Z 1 bis 7 auf.
    @key p217/abs2/satz1 -/
def vermoegensdatenZuUebermitteln (vermoegenNach29BewG erforderlichFuerVollziehung : Bool) : Wertung :=
  if vermoegenNach29BewG && erforderlichFuerVollziehung then ja else offen

/-- § 217 Abs 2 Schlussteil Satz 1: Haben die Abgabenbehörden die Einkommensdaten zu übermitteln? Wenn ein
    Einkommensteuer- oder Feststellungsbescheid ergangen ist, der land- und forstwirtschaftliche Einkünfte enthält, für die
    Tätigkeiten, deren Beitragsgrundlage nach Anlage 2 nach § 23 Abs 1 Z 2 bis 4, Abs 1a oder 1b zu bilden ist.
    @key p217/abs2/s1/satz1 -/
def einkommensdatenZuUebermitteln (bescheidErgangen enthaeltLuFEinkuenfte taetigkeitNachAnlage2 : Bool) : Wertung :=
  if bescheidErgangen && enthaeltLuFEinkuenfte && taetigkeitNachAnlage2 then ja else offen

/-- § 217 Abs 2 Schlussteil Satz 2: Müssen die Abgabenbehörden mitteilen, dass kein Einkommensteuerbescheid ergeht? Bei
    Beitragsgrundlagenoption (§ 23 Abs 1a oder 1b) oder Pflichtversicherung als Gesellschafterin (§ 2 Abs 1 Z 1a), wenn
    mangels maßgeblichen Einkommens keiner erlassen wird.
    @key p217/abs2/s1/satz2 -/
def mitteilungKeinBescheid (beitragsgrundlagenOption gesellschafterPflicht keinBescheidMangelsEinkommens : Bool) : Wertung :=
  if (beitragsgrundlagenOption || gesellschafterPflicht) && keinBescheidMangelsEinkommens then ja else offen

/-- § 217 Abs 2a: Hat der Versicherungsträger dies den Abgabenbehörden zu übermitteln? Eine Beitragsgrundlagenoption nach
    § 23 Abs 1a oder ihren Widerruf, und Fälle, in denen § 23 Abs 4e länger als drei Beitragsjahre angewandt wird.
    @key p217/abs2a/satz1
    @key p217/abs2a/satz2 -/
def meldungAnFinanz (optionOderWiderruf : Bool) (beitragsjahreAbs4e : Nat) : Wertung :=
  if optionOderWiderruf || decide (3 < beitragsjahreAbs4e) then ja else offen

/-- § 217 Abs 2b: Hat der Versicherungsträger Beginn und Ende der Pflichtversicherung als Gesellschafterin (§ 2 Abs 1 Z 1a)
    den Abgabenbehörden mitzuteilen?
    @key p217/abs2b -/
def gesellschafterMeldung (beginnOderEndeGesellschafterPflicht : Bool) : Wertung :=
  if beginnOderEndeGesellschafterPflicht then ja else offen

/-- § 217 Abs 2c: Muss die AMA dem Versicherungsträger die Basisdaten des Förderantrags mit Unterlagen gegen Kostenersatz
    übermitteln? Für einen im Kalenderjahr gestellten Antrag.
    @key p217/abs2c -/
def amaDatenZuUebermitteln (foerderantragImKalenderjahr : Bool) : Wertung := if foerderantragImKalenderjahr then ja else offen

/-- Wofür die nach § 217 übermittelten Daten verwendet werden sollen. -/
inductive Zweck217 where
  | versicherungsUndBeitragspflicht
  | leistungen
  | anderes
  deriving DecidableEq, Repr

/-- § 217 Abs 3: Dürfen die nach § 217 übermittelten Daten dafür verwendet werden? Nur zur Versicherungs- und
    Beitragspflicht und zu Bestand und Umfang von Leistungen; dafür offen (Schranke), sonst nein.
    @key p217/abs3 -/
def verwendbar217 : Zweck217 → Wertung
  | .versicherungsUndBeitragspflicht | .leistungen => offen
  | .anderes => nein

/-! ## §§ 217a bis 217c -/

/-- § 217a Abs 1: Name, Versicherungsnummer und Anschrift der Person mit Familienbeihilfeanspruch nach § 2 Abs 1 lit b, c,
    f oder § 8 Abs 4 bis 7 FLAG und des Anspruchsberechtigten nach § 2 Abs 2 FLAG, wenn ein solcher Anspruch besteht; sonst
    die leere Liste.
    @key p217a/abs1/satz1
    @key p217a/abs1/z1
    @key p217a/abs1/z2 -/
def familienbeihilfeDaten217a (anspruchDerGenanntenArt : Bool) : List String :=
  if anspruchDerGenanntenArt then GSVG.Mitwirkung.daten229c else []

/-- § 217b Abs 1: die Kalenderjahre vor dem Todesjahr, für die die Bezüge auf Anfrage getrennt nach Dienstgebern geliefert
    werden: bei der hinterbliebenen Person die letzten zwei, beim Verstorbenen die letzten vier.
    @key p217b/abs1/satz1
    @key p217b/abs1/z1
    @key p217b/abs1/z2 -/
def bezugsjahre217b (todesjahr : Nat) (hinterbliebene : Bool) : List Nat :=
  GSVG.Mitwirkung.bezugsjahre229d todesjahr hinterbliebene

/-- § 217b Abs 4: Gelten die nach § 136 Abs 5 zuständigen Stellen als Versicherungsträger im Sinne des § 171? Für die
    Ermittlung der Höhe der Witwen-, Witwer- oder Partnerpension; sonst sagt der Absatz nichts.
    @key p217b/abs4 -/
def giltAlsVersicherungstraeger217b (stelleNach136Abs5 zweckPensionshoehe : Bool) : Wertung :=
  GSVG.Mitwirkung.giltAlsVersicherungstraeger229d stelleNach136Abs5 zweckPensionshoehe

/-- § 217c Abs 1: Haben die Abgabenbehörden die Angaben zur ausländischen Rente zu übermitteln? Bei Personen, die eine
    ausländische Rente (§ 26a Abs 1) beziehen oder bezogen haben und Anspruch auf Leistungen eines
    Krankenversicherungsträgers haben.
    @key p217c/abs1/satz1
    @key p217c/abs1/z1
    @key p217c/abs1/z2
    @key p217c/abs1/z3 -/
def auslandsrenteUebermitteln217c (bezieht bezogenHat anspruchKv : Bool) : Bool :=
  GSVG.Mitwirkung.auslandsrenteUebermitteln229g bezieht bezogenHat anspruchKv

/-- §§ 217a Abs 2, 217b Abs 2, 217c Abs 2: Dürfen die Daten dafür verwendet werden? Familienbeihilfe nur für Leistungen,
    Witwenpensionsbezüge nur für die Witwenpension, ausländische Renten auch für Beitragspflichten.
    @key p217a/abs2
    @key p217b/abs2
    @key p217c/abs2 -/
def verwendbar (q : Quelle) (z : Zweck) : Wertung := GSVG.Mitwirkung.verwendbar q z

/-! ## Sätze -/

/-- Was aus einem Bescheid ersichtlich ist, muss das Finanzamt nach § 217 Abs 1 nicht melden; die Kriegsopferbehörden
    trifft die Ausnahme nicht. -/
theorem bsvg_finanzamt_bescheid :
    mussBekanntgeben217 .finanzamt true true true = nein ∧ mussBekanntgeben217 .finanzamt true true false = ja ∧
    mussBekanntgeben217 .kriegsopferversorgung true true true = ja ∧
    mussBekanntgeben217 .berufsVertretung true true false = ja ∧ mussBekanntgeben217 .sonstige true true false = offen ∧
    mussBekanntgeben217 .finanzamt false true false = offen ∧ mussBekanntgeben217 .finanzamt true false false = offen := by
  decide

/-- Zweckbindung der Daten. -/
theorem bsvg_daten_zweck :
    verwendbar217 .versicherungsUndBeitragspflicht = offen ∧ verwendbar217 .leistungen = offen ∧
    verwendbar217 .anderes = nein ∧ verwendbar .familienbeihilfe .beitragspflichten = nein ∧
    verwendbar .witwenpension .leistungen = nein ∧ verwendbar .auslandsrente .beitragspflichten = offen := by decide

/-- Meldungen und Lieferungen, beide Seiten jeder Bedingung. -/
theorem bsvg_daten_beispiele :
    unterlagenPflicht true = ja ∧ unterlagenPflicht false = offen ∧
    vermoegensdatenZuUebermitteln true true = ja ∧ vermoegensdatenZuUebermitteln false true = offen ∧
    vermoegensdatenZuUebermitteln true false = offen ∧
    einkommensdatenZuUebermitteln true true true = ja ∧ einkommensdatenZuUebermitteln false true true = offen ∧
    einkommensdatenZuUebermitteln true false true = offen ∧ einkommensdatenZuUebermitteln true true false = offen ∧
    mitteilungKeinBescheid true false true = ja ∧ mitteilungKeinBescheid false true true = ja ∧
    mitteilungKeinBescheid false false true = offen ∧ mitteilungKeinBescheid true true false = offen ∧
    meldungAnFinanz true 0 = ja ∧ meldungAnFinanz false 3 = offen ∧ meldungAnFinanz false 4 = ja ∧
    gesellschafterMeldung true = ja ∧ gesellschafterMeldung false = offen ∧
    amaDatenZuUebermitteln true = ja ∧ amaDatenZuUebermitteln false = offen ∧
    familienbeihilfeDaten217a true = ["Name", "Versicherungsnummer", "Anschrift"] ∧ familienbeihilfeDaten217a false = [] ∧
    bezugsjahre217b 2027 true = [2025, 2026] ∧ bezugsjahre217b 2027 false = [2023, 2024, 2025, 2026] ∧
    giltAlsVersicherungstraeger217b true true = ja ∧ giltAlsVersicherungstraeger217b false true = offen ∧
    giltAlsVersicherungstraeger217b true false = offen ∧
    auslandsrenteUebermitteln217c true false true = true ∧ auslandsrenteUebermitteln217c false true true = true ∧
    auslandsrenteUebermitteln217c true false false = false ∧ auslandsrenteUebermitteln217c false false true = false := by
  decide

end AustrianLawLean.BSVG.Mitwirkung
