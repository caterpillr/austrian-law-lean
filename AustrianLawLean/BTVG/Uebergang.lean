import AustrianLawLean.BTVG.Haftung
import AustrianLawLean.BTVG.Ruecktritt
import AustrianLawLean.BTVG.Vertrag

/-!
# Bauträgervertrag: Inkrafttreten, Übergangsrecht und Vorfassungen (§ 18, Art 11 § 12 BTVG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG, Gesetzesnummer `10003474`):
§ 18 (`NOR40154427`), Art 11 § 12 (`NOR40154428`) BGBl. I Nr. 159/2013; Vorfassungen: § 1 (`NOR12039315`) 1997 bis 2001, § 1 (`NOR40021384`) 2002 bis 30. 6. 2008, § 5 (`NOR12039319`), § 10 (`NOR12039324`), § 14 (`NOR12039328`) bis 2001, § 14 (`NOR40021385`) 2002 bis
30. 6. 2008, § 17 (`NOR12039331`) bis 2001. Dazu § 1 des 1. Euro-Justiz-Begleitgesetzes (1. Euro-JuBeG, BGBl. I Nr. 125/1998, Gesetzesnummer
`10003642`) in der Fassung bis 2001 (`NOR12040555`), mit `--datum 2000-01-01` abgerufen.

Zitate (geltende Fassung):
* **§ 18 Abs 1 Satz 1 BTVG:** „Dieses Bundesgesetz tritt mit 1. Jänner 1997 in Kraft.“
* **§ 18 Abs 1 Satz 2 BTVG:** „Es ist auf nach seinem Inkrafttreten geschlossene Bauträgerverträge über Bauvorhaben anzuwenden, bei denen der Baubeginn nach dem 30. November 1996 der Baubehörde angezeigt worden ist.“
* **§ 18 Abs 2 BTVG:** „Soweit in diesem Bundesgesetz auf Bestimmungen anderer Bundesgesetze verwiesen wird, sind diese in ihrer jeweils geltenden Fassung anzuwenden.“
* **§ 18 Abs 3 BTVG:** „Mit der Vollziehung dieses Bundesgesetzes sind hinsichtlich des § 17 der Bundesminister für Soziales und Konsumentenschutz im Einvernehmen mit der Bundesministerin für Justiz und im Übrigen die Bundesministerin für Justiz betraut.“
* **§ 18 Abs 4 BTVG:** „Die §§ 1, 14, 17 und 18 in der Fassung des Bundesgesetzes BGBl. I Nr. 98/2001 treten mit 1. Jänner 2002 in Kraft.“
* **§ 18 Abs 5 Satz 1 BTVG:** „§ 1 in der in Abs. 4 genannten Fassung ist auf Bauträgerverträge anzuwenden, die nach dem 31. Dezember 2001 abgeschlossen worden sind.“
* **§ 18 Abs 5 Satz 2 BTVG:** „§ 17 in der in Abs. 4 genannten Fassung ist auf strafbare Handlungen anzuwenden, die nach dem 31. Dezember 2001 begangen worden sind.“
* **§ 18 Abs 6 Satz 1 BTVG:** „Die §§ 1, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14 und 18 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 56/2008 treten mit 1. Juli 2008 in Kraft.“
* **§ 18 Abs 6 Satz 2 BTVG:** „Sie sind auf Bauträgerverträge anzuwenden, die nach dem 30. Juni 2008 abgeschlossen werden.“
* **§ 18 Abs 7 BTVG:** „Die §§ 9 Abs. 4, 12 Abs. 3 und 16 in der Fassung des Bundesgesetzes BGBl. I Nr. 58/2010 treten mit 1. August 2010 in Kraft.“
* **§ 18 Abs 8 BTVG:** „§ 12 in der Fassung des Bundesgesetzes BGBl. I Nr. 159/2013 tritt mit 1. September 2013 in Kraft.“
* **Art 11 § 12 BTVG:** „Die in diesem Bundesgesetz verwendeten personenbezogenen Ausdrücke betreffen, soweit dies inhaltlich in Betracht kommt, Frauen und Männer gleichermaßen.“

Zitate (Vorfassungen, im RIS mit `--datum 2000-01-01` bzw. `2005-01-01` abgerufen):
* **§ 1 Abs 1 BTVG (1997 bis 2001):** „Dieses Bundesgesetz ist auf Bauträgerverträge anzuwenden, bei denen der Erwerber vor der Fertigstellung
  vereinbarungsgemäß Zahlungen von mehr als 2 000 S pro Quadratmeter Nutzfläche (§ 6 WEG 1975) zu leisten hat.“
* **§ 1 Abs 1 BTVG (2002 bis 30. 6. 2008):** „Dieses Bundesgesetz ist auf Bauträgerverträge anzuwenden, bei denen der Erwerber vor der
  Fertigstellung vereinbarungsgemäß Zahlungen von mehr als 145 Euro pro Quadratmeter Nutzfläche (§ 6 WEG 1975) zu leisten hat.“
* **§ 5 Abs 1 und 2 BTVG (bis 30. 6. 2008):** „Der Erwerber kann von seiner Vertragserklärung zurücktreten, wenn ihm der Bauträger nicht eine Woche
  vor deren Abgabe schriftlich folgendes mitgeteilt hat:“ […] „Der Rücktritt ist binnen einer Woche zu erklären. Die Rücktrittsfrist beginnt mit
  dem Tag, an dem der Erwerber eine Zweitschrift oder Kopie seiner Vertragserklärung und die in Abs. 1 genannten Informationen sowie eine
  Belehrung über das Rücktrittsrecht schriftlich erhält. Das Rücktrittsrecht erlischt jedoch spätestens einen Monat nach Abgabe der
  Vertragserklärung des Erwerbers.“
* **§ 5 Abs 3 BTVG (bis 30. 6. 2008):** „Der Rücktritt ist binnen einer Woche zu erklären. Die Rücktrittsfrist beginnt, sobald der Erwerber vom
  Unterbleiben der Wohnbauförderung informiert wird und gleichzeitig oder nachher eine schriftliche Belehrung über das Rücktrittsrecht
  erhält. Das Rücktrittsrecht erlischt jedoch spätestens einen Monat nach Erhalt der Information über das Unterbleiben der
  Wohnbauförderung.“
* **§ 10 Abs 2 BTVG (bis 30. 6. 2008):** „Zu nachstehenden Terminen sind höchstens fällig: 1. bei Baubeginn auf Grund einer rechtskräftigen
  Baubewilligung 30 vom Hundert des Entgelts, wenn dem Erwerber Eigentum (Wohnungseigentum) zu übertragen ist, oder 20 vom Hundert, wenn
  das Baurecht einzuräumen ist; 2. vom Restbetrag: 40 vom Hundert nach Fertigstellung des Rohbaus und des Daches, 25 vom Hundert nach
  Fertigstellung der Rohinstallationen, 15 vom Hundert nach Fertigstellung der Fenster und deren Verglasung, 17 vom Hundert nach
  Bezugsfertigstellung und 3 vom Hundert nach Fertigstellung der gesamten Anlage oder bei vereinbarter vorzeitiger Übernahme des Gebäudes
  oder der Wohnung.“
* **§ 1 Abs 1 Satz 1 1. Euro-JuBeG (Verfassungsbestimmung, Fassung 2000):** „Soweit der Zinsfuß für Eskontierungen der Oesterreichischen Nationalbank (im folgenden: Diskontsatz) in dieser oder einer anderen Bezeichnung als Bezugsgröße in Bundesgesetzen oder in Verordnungen von mit Aufgaben der Bundesverwaltung betrauten Organen verwendet wird, tritt mit 1. Jänner 1999 an seine Stelle der Basiszinssatz.“
* **§ 14 Abs 1 Satz 2 BTVG (bis 2001):** „Der Bauträger hat für Rückforderungsansprüche Zinsen ab dem Zahlungstag in einer den jeweiligen
  Diskontsatz der Oesterreichischen Nationalbank um sechs Prozentpunkte übersteigenden Höhe zu zahlen.“
* **§ 14 Abs 1 Satz 2 BTVG (2002 bis 30. 6. 2008):** „Der Bauträger hat für Rückforderungsansprüche Zinsen ab dem Zahlungstag in einer den
  jeweiligen Basiszinssatz um sechs Prozentpunkte übersteigenden Höhe zu zahlen.“
* **§ 17 BTVG (bis 2001):** „ist im Fall der Z 1 mit einer Geldstrafe bis zu 200 000 S, in den Fällen der Z 2 und 3 mit einer solchen bis zu
  400 000 S zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: OGH (`Justiz`) zu `BTVG §18`, 0 Treffer, 22. 12. 2026 (das heißt nur, dass unter dieser Norm nichts verzeichnet ist). Zu Art 11 § 12
nicht abgefragt: das RIS führt Rechtsprechung dazu nicht unter dieser Norm. VwGH und VfGH (22. 12. 2026): keine Rechtssätze zum Suchwort
‚BTVG‘; Entscheidungstexte zum Suchwort ‚BTVG‘: VfGH 0, VwGH 9 (eine mit BTVG-Normen, Ra 2018/04/0175 zu § 2; die übrigen nicht gelesen).

## Befunde

* **Eine Funktion entscheidet das zeitliche Regime** (`regime`): maßgeblich ist der Tag des Vertragsabschlusses, für § 17 dagegen der Tag der
  Tat (§ 18 Abs 5 Satz 2).
* **Die Schwelle des § 1 stieg in zwei Schritten:** 2 000 S, 145 Euro, 150 Euro je Quadratmeter; erst seit 2008 zählen Sonderleistungen
  und Zahlungen an Dritte ausdrücklich mit.
* **Für Verträge bis 30. Juni 2008 galt ein anderer Ratenplan:** bei Wohnungseigentum 30 % zu Baubeginn und 70 % in Teilen vom Restbetrag,
  keine Ratenpläne A und B.
* **Den Vertragstag prüfen nur `ratenplanPruefenAm` und `ruecktrittPruefenAm`** (bis 30. Juni 2008: `none`). Alle anderen Funktionen des
  Gesetzes haben keinen Vertragstag und rechnen das heutige Recht (Liste unten).

## Funktionen mit nur heutigem Recht

Für Verträge bis 30. Juni 2008 weichen diese Funktionen von der damaligen Fassung ab (Vorfassungen im RIS zum 1. 1. 2005 gelesen):

* `BTVG.Ratenplan.anwendbar`, `BTVG.Vertrag.anwendbarMitSonderleistungen`: alte Schwelle 145 € bzw. 2 000 S (hier `anwendbarNachSchwelle`).
* `BTVG.Ratenplan.pruefen` samt Varianten, `zinssatzBasispunkte`: anderer Ratenplan (`hoechstAnteilAlt`), sechs statt acht Punkte (`zinsaufschlag`).
* `BTVG.Ruecktritt.pruefen`, `pruefenFoerderung`, `mitteilungNoetig`: eine Woche statt 14 Tage, ein Monat statt sechs Wochen,
  andere Mitteilungen (`ruecktrittRechtzeitigAlt`, `foerderungEndeAlt`).
* `BTVG.Sicherung.zuSichern`: alt ohne Ausnahme für Abgaben und Vertragskosten.
* `BTVG.Sicherung.erfuelltNachAbs6`: alt zusätzlich die unmittelbare Haftung der Gebietskörperschaft, andere Förderungsvariante.
* `BTVG.Sicherung.garantieTauglich`: alt auch Bürgschaft.
* `BTVG.Sicherung.klauselUnwirksam`: die Regeln zur Leistungsbedingung (heute Abs 5) fehlten.
* `BTVG.Sicherung.ausnahmeZulaessig`, `lastenfreiheitGesichert`: alt darf alles noch nicht Entrichtete ausgenommen werden.
* `BTVG.Ratenplan.haftruecklassReicht`, `haftruecklassPflichtErfuellt`, `haftruecklassZeitraum`: alt kein Haftrücklass.
* `BTVG.Treuhaender.versicherungReicht`: alt keine Mindestsumme; `pflichten`, `kontoGenuegt`: alt ohne die Pflicht zum Konto (§ 12 Abs 3 Z 4).
* `BTVG.Vertrag.preis`, `pflicht`: alter § 4 mit sechs Punkten, ohne Basispreisregel.

## Lesarten

* **§ 18 Abs 1 Satz 1:** „nach seinem Inkrafttreten“ wird so gelesen, dass auch ein am 1. Jänner 1997 geschlossener Vertrag erfasst ist
  (Inkrafttreten mit Tagesbeginn).
* **§ 14 Abs 1 vor 2002:** An die Stelle des Diskontsatzes tritt nach § 1 Abs 1 des 1. Euro-JuBeG „mit 1. Jänner 1999“ der Basiszinssatz. Ab
  diesem Zinstag rechnet das Modell mit dem Basiszinssatz plus sechs Punkten; die Neufassung 2002 (BGBl. I Nr. 98/2001) nennt ihn dann selbst.
* **Frühere Fassungen bei Sonderleistungen:** Zählen sie nach der alten Fassung mit, ist nicht geregelt; das Modell entscheidet nur, wenn es
  auf beide Antworten nicht ankommt.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026, nach der Behebung der Review-Befunde nur die dabei geänderten Definitionen: `zinsaufschlag`, `ruecktrittRechtzeitigAlt`, `foerderungEndeAlt`, `hoechstAnteilAlt`, `hoechstAnteilAm`: 54 gültige Mutanten, 53 getötet. Überlebend nur `anteilRest < 100` → `< 99` in `hoechstAnteilAlt` (gleichwertig: der Anteil ist 0, 40, 65, 80, 97 oder 100).

## Nicht modelliert

* § 18 Abs 2 (Verweisungen auf andere Bundesgesetze in der jeweils geltenden Fassung) und Abs 3 (Vollziehung): Verweis- und Zuständigkeitsregel.
* Art 11 § 12 (geschlechtsneutrale Bezeichnungen): keine Rechtsfolge.
* Die Sicherungsregeln, der Treuhänder, die Haftung und der Inhalt des Vertrags für Verträge bis 30. Juni 2008 (die Vorfassungen der §§ 4, 6 bis
  9, 12, 13 sind nicht modelliert); die Änderungen durch BGBl. I Nr. 58/2010 und Nr. 159/2013 betreffen nur Bezeichnungen.
* Die Höhe von Diskontsatz und Basiszinssatz, die Umrechnung von Schilling in Euro.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18, Art 11 § 12 BTVG samt Vorfassungen der §§ 1, 5, 10, 14, 17 | `regime_grenzen`, `alter_ratenplan_tabelle`, `alte_vertraege_ohne_heutiges_recht`, `alte_ruecktrittsfrist_grenze`

namespace AustrianLawLean.BTVG.Uebergang

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open BTVG.Ratenplan (Plan Abschnitt)

/-! ## Inkrafttreten (§ 18 Abs 1, 4, 6, 7 und 8) -/

/-- Die Novellen in § 18 mit eigenem Inkrafttreten.
    @nicht-modelliert 10003474/p18/abs2: Verweisung auf andere Bundesgesetze in der jeweils geltenden Fassung.
    @nicht-modelliert 10003474/p18/abs3: Vollziehung.
    @nicht-modelliert 10003474/art11p12/t1: geschlechtsneutrale Bezeichnungen, ohne Rechtsfolge. -/
inductive Novelle where
  /-- Stammfassung (BGBl. I Nr. 7/1997). -/
  | stammfassung
  /-- BGBl. I Nr. 98/2001 (§§ 1, 14, 17, 18). -/
  | bgbl98_2001
  /-- BGBl. I Nr. 56/2008. -/
  | bgbl56_2008
  /-- BGBl. I Nr. 58/2010 (§§ 9 Abs 4, 12 Abs 3, 16). -/
  | bgbl58_2010
  /-- BGBl. I Nr. 159/2013 (§ 12). -/
  | bgbl159_2013
  deriving DecidableEq, Repr

/-- § 18: der Tag des Inkrafttretens.
    @key p18/abs1/satz1
    @key p18/abs4
    @key p18/abs6/satz1
    @key p18/abs7
    @key p18/abs8 -/
def Novelle.inKraftSeit : Novelle → Datum
  | .stammfassung => ⟨1997, 1, 1⟩
  | .bgbl98_2001 => ⟨2002, 1, 1⟩
  | .bgbl56_2008 => ⟨2008, 7, 1⟩
  | .bgbl58_2010 => ⟨2010, 8, 1⟩
  | .bgbl159_2013 => ⟨2013, 9, 1⟩

/-- Ist die Novelle an diesem Tag in Kraft? (Sagt nichts darüber, welche Fassung für einen Vertrag gilt; das entscheidet `regime`.) -/
def inKraft (n : Novelle) (tag : Datum) : Bool := Datum.le n.inKraftSeit tag

/-- § 18: beide Seiten jedes Inkrafttretenstags. -/
theorem inkraft_grenzen :
    inKraft .stammfassung ⟨1996, 12, 31⟩ = false ∧ inKraft .stammfassung ⟨1997, 1, 1⟩ = true ∧
    inKraft .bgbl98_2001 ⟨2001, 12, 31⟩ = false ∧ inKraft .bgbl98_2001 ⟨2002, 1, 1⟩ = true ∧
    inKraft .bgbl56_2008 ⟨2008, 6, 30⟩ = false ∧ inKraft .bgbl56_2008 ⟨2008, 7, 1⟩ = true ∧
    inKraft .bgbl58_2010 ⟨2010, 7, 31⟩ = false ∧ inKraft .bgbl58_2010 ⟨2010, 8, 1⟩ = true ∧
    inKraft .bgbl159_2013 ⟨2013, 8, 31⟩ = false ∧ inKraft .bgbl159_2013 ⟨2013, 9, 1⟩ = true := by decide

/-! ## Das Regime eines Vertrags (§ 18 Abs 1, 5 und 6) -/

/-- Welche Fassung der §§ 1, 4 bis 10, 12 bis 14 für den Vertrag gilt. -/
inductive Regime where
  /-- Vor dem Inkrafttreten geschlossen: BTVG gilt nicht. -/
  | keines
  /-- 1997 bis 2001. -/
  | fassung1997
  /-- 2002 bis 30. Juni 2008 (§ 1 in der Fassung BGBl. I Nr. 98/2001). -/
  | fassung2002
  /-- Nach dem 30. Juni 2008: die Fassung BGBl. I Nr. 56/2008. -/
  | fassung2008
  deriving DecidableEq, Repr

/-- § 18 Abs 5 Satz 1 und Abs 6 Satz 2: maßgeblich ist der Tag des Vertragsabschlusses. Alle anderen Funktionen dieses Gesetzes, die vom
    Alter des Vertrags abhängen, fragen diese.
    @key p18/abs5/satz1
    @key p18/abs6/satz2 -/
def regime (vertragsschluss : Datum) : Regime :=
  if Datum.lt vertragsschluss ⟨1997, 1, 1⟩ then .keines
  else if Datum.lt vertragsschluss ⟨2002, 1, 1⟩ then .fassung1997
  else if Datum.le vertragsschluss ⟨2008, 6, 30⟩ then .fassung2002
  else .fassung2008

/-- § 18: beide Seiten jeder Grenze (31. Dezember 2001 noch alt, 30. Juni 2008 noch die Fassung von 2002). -/
theorem regime_grenzen :
    regime ⟨1996, 12, 31⟩ = .keines ∧ regime ⟨1997, 1, 1⟩ = .fassung1997 ∧ regime ⟨2001, 12, 31⟩ = .fassung1997 ∧
    regime ⟨2002, 1, 1⟩ = .fassung2002 ∧ regime ⟨2008, 6, 30⟩ = .fassung2002 ∧ regime ⟨2008, 7, 1⟩ = .fassung2008 := by decide

/-- § 18 Abs 1 Satz 2: Zeitlich anwendbar ist das BTVG auf nach Inkrafttreten geschlossene Verträge, bei denen der Baubeginn nach dem
    30. November 1996 angezeigt wurde. `baubeginnAngezeigt = none`: unbekannt.
    @key p18/abs1/satz2 -/
def zeitlichAnwendbar (vertragsschluss : Datum) (baubeginnAngezeigt : Option Datum) : Option Bool :=
  if regime vertragsschluss = .keines then some false
  else baubeginnAngezeigt.map fun b => Datum.lt ⟨1996, 11, 30⟩ b

/-- § 18 Abs 1: Baubeginnsanzeige am 30. November 1996 reicht nicht, am 1. Dezember schon; ohne Angabe offen, vor 1997 nie. -/
theorem baubeginn_grenze :
    zeitlichAnwendbar ⟨1997, 3, 1⟩ (some ⟨1996, 11, 30⟩) = some false ∧
    zeitlichAnwendbar ⟨1997, 3, 1⟩ (some ⟨1996, 12, 1⟩) = some true ∧
    zeitlichAnwendbar ⟨1997, 3, 1⟩ none = none ∧ zeitlichAnwendbar ⟨1996, 3, 1⟩ none = some false := by decide

/-! ## Schwelle des § 1 nach dem Vertragstag -/

/-- Währung der Schwelle: Schilling (in Groschen) oder Euro (in Cent). -/
inductive Waehrung where
  | schilling
  | euro
  deriving DecidableEq, Repr

/-- § 1 Abs 1 nach dem Regime: Betrag je Quadratmeter Nutzfläche (in Groschen bzw. Cent) und Währung. -/
def schwelleJeM2 : Regime → Option (Nat × Waehrung)
  | .keines => none
  | .fassung1997 => some (200000, .schilling)
  | .fassung2002 => some (14500, .euro)
  | .fassung2008 => some (15000, .euro)

/-- § 1 Abs 1: 2 000 S, 145 € und 150 € je Quadratmeter, angegeben in Groschen bzw. Cent. -/
theorem schwellen_je_fassung :
    schwelleJeM2 .fassung1997 = some (200000, .schilling) ∧ schwelleJeM2 .fassung2002 = some (14500, .euro) ∧
    schwelleJeM2 .fassung2008 = some (15000, .euro) ∧ schwelleJeM2 .keines = none := by decide

/-- § 1 Abs 1: Liegen die Zahlungen über der Schwelle? zahlungenKlein: in der Währung der Schwelle (Groschen bzw. Cent) vor der
    Fertigstellung, sonderKlein: davon zusätzlich die für angebotene oder vorgegebene Sonderleistungen, flaecheHundertstel:
    Nutzfläche in Hundertstel m². Vor 2008 zählt das Gesetz Sonderleistungen nicht ausdrücklich: das Ergebnis ist `none`, wenn es von
    ihnen abhängt. -/
def anwendbarNachSchwelle (vertragsschluss : Datum) (zahlungenKlein sonderKlein flaecheHundertstel : Nat) : Option Bool :=
  (schwelleJeM2 (regime vertragsschluss)).bind fun (proM2, _) =>
    let ueber (z : Nat) : Bool := decide (proM2 * flaecheHundertstel < 100 * z)
    let mit := ueber (zahlungenKlein + sonderKlein)
    if regime vertragsschluss = .fassung2008 then some mit
    else if ueber zahlungenKlein = mit then some mit else none

/-- § 1 Abs 1 nach 2008: dasselbe wie `BTVG.Vertrag.anwendbarMitSonderleistungen`, für alle Beträge. -/
theorem schwelle_2008_wie_geltend (v : Datum) (z s f : Nat) (h : regime v = .fassung2008) :
    anwendbarNachSchwelle v z s f = some (BTVG.Vertrag.anwendbarMitSonderleistungen z s f) := by
  simp only [anwendbarNachSchwelle, h, schwelleJeM2, Option.bind_some, BTVG.Vertrag.anwendbarMitSonderleistungen,
    BTVG.Ratenplan.anwendbar, ↓reduceIte, Option.some.injEq]
  exact decide_eq_decide.mpr (by omega)

/-- § 1 Abs 1 in den Vorfassungen, 80 m²: 2002 bis 2008 ab 145 € je m² (11 600 €) ein Cent mehr; 1997 bis 2001 in Schilling
    (160 000 S); Sonderleistungen, von denen es abhinge, lassen die Antwort offen. -/
theorem schwelle_alt :
    anwendbarNachSchwelle ⟨2005, 1, 1⟩ 1160000 0 8000 = some false ∧
    anwendbarNachSchwelle ⟨2005, 1, 1⟩ 1160001 0 8000 = some true ∧
    anwendbarNachSchwelle ⟨1999, 1, 1⟩ 16000000 0 8000 = some false ∧
    anwendbarNachSchwelle ⟨1999, 1, 1⟩ 16000001 0 8000 = some true ∧
    anwendbarNachSchwelle ⟨2005, 1, 1⟩ 1160000 100 8000 = none ∧
    anwendbarNachSchwelle ⟨1996, 1, 1⟩ 9000000 0 8000 = none := by decide

/-! ## Heutiges Recht nur für neue Verträge -/

/-- Ratenplan nach geltendem Recht (`BTVG.Ratenplan.pruefen`), nur für Verträge nach dem 30. Juni 2008; sonst `none`. -/
def ratenplanPruefenAm (vertragsschluss : Datum) (s : BTVG.Ratenplan.Stand) : Option BTVG.Ratenplan.Ergebnis :=
  if regime vertragsschluss = .fassung2008 then some (BTVG.Ratenplan.pruefen s) else none

/-- Rücktritt nach geltendem § 5 (`BTVG.Ruecktritt.pruefen`), nur für Verträge nach dem 30. Juni 2008; sonst `none`. Tag 0 ist der
    Vertragsschluss, ‚w‘ die Wertung zur Notifikation des Karfreitags. -/
def ruecktrittPruefenAm (w : Wertung) (vertragsschluss : Datum) (vorlaufTage : Option Nat) (infoTag : Option Int) (tag : Int) :
    Option BTVG.Ruecktritt.Ergebnis :=
  if regime vertragsschluss = .fassung2008 then
    some (BTVG.Ruecktritt.pruefen w vertragsschluss.toTag vorlaufTage infoTag tag) else none

/-- Ein Vertrag bis 30. Juni 2008 bekommt kein Ergebnis nach heutigem Recht, ab 1. Juli 2008 schon. -/
theorem alte_vertraege_ohne_heutiges_recht :
    ratenplanPruefenAm ⟨2008, 6, 30⟩ (BTVG.Ratenplan.muster .b 1) = none ∧
    ratenplanPruefenAm ⟨2008, 7, 1⟩ (BTVG.Ratenplan.muster .b 1) = some .eingehalten ∧
    ruecktrittPruefenAm .offen ⟨2008, 6, 30⟩ (some 4) none 0 = none ∧
    ruecktrittPruefenAm .offen ⟨2008, 7, 1⟩ (some 4) none 0 = some .rechtzeitig := by decide

/-! ## Vorfassung des § 5 (Verträge bis 30. Juni 2008) -/

/-- § 5 Abs 2 alt: eine Woche ab dem Erhalt von Kopie, Informationen und Belehrung, spätestens einen Monat nach Abgabe der
    Vertragserklärung. `erhalten = none`: nicht erhalten. Rechnerisches Ende (§ 902 ABGB). -/
def ruecktrittEndeAlt (abgabe : Datum) (erhalten : Option Datum) : Nat :=
  let monat := (Datum.plusMonate abgabe 1).toTag
  match erhalten with
  | some e => min (e.toTag + 7) monat
  | none => monat

/-- § 5 Abs 1 und 2 alt: Ist der Rücktritt am Tag `erklaert` rechtzeitig? Ein Recht entsteht nur, wenn die Mitteilung nicht „eine Woche vor
    deren Abgabe“ schriftlich vorlag (`vorlaufTage`, wie bei `BTVG.Ruecktritt.rechtEntsteht`; `none`: gar nicht). Das Ende rückt wie bei
    § 5 neu (`BTVG.Ruecktritt.pruefen`). -/
def ruecktrittRechtzeitigAlt (vorlaufTage : Option Nat) (w : Wertung) (abgabe : Datum) (erhalten : Option Datum) (erklaert : Datum) :
    BTVG.Ruecktritt.Ergebnis :=
  if !BTVG.Ruecktritt.rechtEntsteht vorlaufTage then .keinRecht else
  match (Grundlagen.Fristende.Regel.zivilrecht.ende (Grundlagen.Fristende.argKalender w) (ruecktrittEndeAlt abgabe erhalten)).rechtzeitig
      erklaert.toTag with
  | .ja => .rechtzeitig
  | .nein => .verspaetet
  | .offen => .offen

/-- § 5 alt, Abgabe 1. März 2007, Mitteilung gar nicht vorher, Unterlagen 2. März: letzter Tag 9. März; ohne Unterlagen der 2. April
    (1. April ist ein Sonntag). Lag die Mitteilung eine Woche vorher vor, gibt es kein Recht, sechs Tage vorher schon. -/
theorem alte_ruecktrittsfrist_grenze :
    ruecktrittRechtzeitigAlt none .offen ⟨2007, 3, 1⟩ (some ⟨2007, 3, 2⟩) ⟨2007, 3, 9⟩ = .rechtzeitig ∧
    ruecktrittRechtzeitigAlt none .offen ⟨2007, 3, 1⟩ (some ⟨2007, 3, 2⟩) ⟨2007, 3, 10⟩ = .verspaetet ∧
    ruecktrittRechtzeitigAlt none .offen ⟨2007, 3, 1⟩ (some ⟨2007, 3, 29⟩) ⟨2007, 4, 2⟩ = .rechtzeitig ∧
    ruecktrittRechtzeitigAlt none .offen ⟨2007, 3, 1⟩ none ⟨2007, 4, 2⟩ = .rechtzeitig ∧
    ruecktrittRechtzeitigAlt none .offen ⟨2007, 3, 1⟩ none ⟨2007, 4, 3⟩ = .verspaetet ∧
    ruecktrittRechtzeitigAlt (some 6) .offen ⟨2007, 3, 1⟩ (some ⟨2007, 3, 2⟩) ⟨2007, 3, 9⟩ = .rechtzeitig ∧
    ruecktrittRechtzeitigAlt (some 7) .offen ⟨2007, 3, 1⟩ (some ⟨2007, 3, 2⟩) ⟨2007, 3, 9⟩ = .keinRecht := by decide

/-- § 5 Abs 3 alt: eine Woche ab Belehrung, spätestens einen Monat nach der Information über das Unterbleiben der Förderung.
    `belehrung = none`: keine. Eine Belehrung vor der Information zählt nicht („gleichzeitig oder nachher“). -/
def foerderungEndeAlt (information : Datum) (belehrung : Option Datum) : Nat :=
  ruecktrittEndeAlt information (belehrung.filter fun b => Datum.le information b)

/-- § 5 Abs 3 alt: Belehrung am Tag der Information, letzter Tag eine Woche später; ohne Belehrung und bei einer Belehrung am Vortag
    oder einen Monat vorher bleibt es beim Monatsende. -/
theorem alte_foerderungsfrist :
    foerderungEndeAlt ⟨2007, 3, 1⟩ (some ⟨2007, 3, 1⟩) = (⟨2007, 3, 8⟩ : Datum).toTag ∧
    foerderungEndeAlt ⟨2007, 3, 1⟩ none = (⟨2007, 4, 1⟩ : Datum).toTag ∧
    foerderungEndeAlt ⟨2007, 3, 1⟩ (some ⟨2007, 2, 28⟩) = (⟨2007, 4, 1⟩ : Datum).toTag ∧
    foerderungEndeAlt ⟨2007, 3, 1⟩ (some ⟨2007, 2, 1⟩) = (⟨2007, 4, 1⟩ : Datum).toTag := by decide

/-! ## Vorfassung des § 10 Abs 2 (Verträge bis 30. Juni 2008) -/

/-- Das zu übertragende Recht nach § 10 Abs 2 alt. -/
inductive RechtAlt where
  | eigentumOderWohnungseigentum
  | baurecht
  deriving DecidableEq, Repr

/-- § 10 Abs 2 alt: höchstens fälliger Anteil in Hundertstel Prozent (10 000 = ganzer Preis): erste Rate 30 % bzw. 20 %, danach Teile vom
    Restbetrag (40, 25, 15, 17, 3 %). `uebernahmeVorzeitig`: Gebäude oder Wohnung wurde wie vereinbart vorzeitig übernommen; dann sind die
    letzten 3 % schon dann fällig. -/
def hoechstAnteilAlt (r : RechtAlt) (uebernahmeVorzeitig : Bool) (k : Abschnitt) : Nat :=
  let erste := match r with
    | .eigentumOderWohnungseigentum => 30
    | .baurecht => 20
  let anteilRest := match k with
    | .baubeginn => 0
    | .rohbauDach => 40
    | .rohinstallationen => 65
    | .fassadeFenster => 80
    | .bezugsfertig => 97
    | .gesamtanlage | .dreiJahreNachUebergabe => 100
  let vorzeitig := if uebernahmeVorzeitig && decide (anteilRest < 100) then 3 else 0
  erste * 100 + (100 - erste) * (anteilRest + vorzeitig)

/-- § 10 Abs 2 alt, ausgerechnet für beide Rechte: am Ende ist der ganze Preis fällig; ein Rest drei Jahre nach der Übergabe kennt die
    alte Fassung nicht. Mit vorzeitiger Übernahme kommen die 3 % des Restbetrags dazu, nach Bezugsfertigstellung ist es der ganze Preis. -/
theorem alter_ratenplan_tabelle :
    (BTVG.Ratenplan.alleAbschnitte.map (hoechstAnteilAlt .eigentumOderWohnungseigentum false)) =
      [3000, 5800, 7550, 8600, 9790, 10000, 10000] ∧
    (BTVG.Ratenplan.alleAbschnitte.map (hoechstAnteilAlt .baurecht false)) = [2000, 5200, 7200, 8400, 9760, 10000, 10000] ∧
    (BTVG.Ratenplan.alleAbschnitte.map (hoechstAnteilAlt .eigentumOderWohnungseigentum true)) =
      [3210, 6010, 7760, 8810, 10000, 10000, 10000] ∧
    (BTVG.Ratenplan.alleAbschnitte.map (hoechstAnteilAlt .baurecht true)) = [2240, 5440, 7440, 8640, 10000, 10000, 10000] := by decide

/-- § 10 Abs 2: Der höchstens fällige Anteil (in Hundertstel Prozent) nach dem Vertragstag. Für die Fassung 2008 braucht es den
    vereinbarten Ratenplan (`plan`); ohne ihn `none`. `uebernahmeVorzeitig` zählt nur vor 2008 (ab 2008 liegt die vorzeitige Übergabe in
    lit e, Abschnitt `bezugsfertig`). -/
def hoechstAnteilAm (vertragsschluss : Datum) (r : RechtAlt) (uebernahmeVorzeitig : Bool) (plan : Option Plan) (k : Abschnitt) :
    Option Nat :=
  match regime vertragsschluss with
  | .keines => none
  | .fassung1997 | .fassung2002 => some (hoechstAnteilAlt r uebernahmeVorzeitig k)
  | .fassung2008 => plan.map fun p => 100 * BTVG.Ratenplan.kumuliert p k

/-- § 10 Abs 2: Nach Rohbau und Dach bei Wohnungseigentum alt 58 %, neu nach Plan A 50 % und Plan B 40 %; neu ohne Plan unbekannt. -/
theorem hoechstanteil_je_regime :
    hoechstAnteilAm ⟨2007, 1, 1⟩ .eigentumOderWohnungseigentum false none .rohbauDach = some 5800 ∧
    hoechstAnteilAm ⟨2007, 1, 1⟩ .eigentumOderWohnungseigentum true none .rohbauDach = some 6010 ∧
    hoechstAnteilAm ⟨2010, 1, 1⟩ .eigentumOderWohnungseigentum false (some .a) .rohbauDach = some 5000 ∧
    hoechstAnteilAm ⟨2010, 1, 1⟩ .eigentumOderWohnungseigentum true (some .b) .rohbauDach = some 4000 ∧
    hoechstAnteilAm ⟨2010, 1, 1⟩ .eigentumOderWohnungseigentum false none .rohbauDach = none ∧
    hoechstAnteilAm ⟨1996, 1, 1⟩ .baurecht false none .baubeginn = none := by decide

/-! ## Zinsen (§ 14 Abs 1) und Strafen (§ 17) nach dem Zeitpunkt -/

/-- Bezugssatz der Rückforderungszinsen. Modelliert ist aus § 1 1. Euro-JuBeG nur, ab wann an die Stelle des Diskontsatzes der
    Basiszinssatz tritt (Fassung bis 2001, `NOR12040555`); die geltende Fassung regelt nur noch die Höhe und die Kundmachung.
    @nicht-modelliert 10003642/p1/abs1: Höhe und Veränderung des Basiszinssatzes (Eingabe).
    @nicht-modelliert 10003642/p1/abs1/satz1: Ausgangshöhe des Basiszinssatzes.
    @nicht-modelliert 10003642/p1/abs1/satz2: Veränderung des Basiszinssatzes.
    @nicht-modelliert 10003642/p1/abs1/satz3: Verlautbarung durch die Nationalbank.
    @nicht-modelliert 10003642/p1/abs1a: Untergrenze null für Zinssätze bei negativem Basiszinssatz; der Zinssatz selbst ist Eingabe.
    @nicht-modelliert 10003642/p1/abs2: Referenzzinssatz, im BTVG nicht verwendet.
    @nicht-modelliert 10003642/p1/abs2/satz1: Referenzzinssatz, im BTVG nicht verwendet.
    @nicht-modelliert 10003642/p1/abs2/satz2: Referenzzinssatz, im BTVG nicht verwendet.
    @nicht-modelliert 10003642/p1/abs3: Verordnung der Bundesregierung, Zuständigkeit.
    @nicht-modelliert 10003642/p1/abs3/satz1: Verordnung der Bundesregierung, Zuständigkeit.
    @nicht-modelliert 10003642/p1/abs3/satz2: Anhörung der Nationalbank.
    @nicht-modelliert 10003642/p1/abs3/satz3: Anmerkung des RIS zu Abs 4. -/
inductive Bezugssatz where
  /-- Diskontsatz der Oesterreichischen Nationalbank (bis 2001). -/
  | diskontsatz
  /-- Basiszinssatz. -/
  | basiszinssatz
  deriving DecidableEq, Repr

/-- § 14 Abs 1 Satz 2 nach Vertragstag und Zinstag: Aufschlag in Basispunkten und Bezugssatz; für nach 2008 geschlossene Verträge
    Basiszinssatz plus acht Punkte (`BTVG.Ratenplan.zinssatzBasispunkte`), sonst sechs Punkte, bis 31. Dezember 1998 auf den Diskontsatz,
    ab 1. Jänner 1999 auf den Basiszinssatz (§ 1 Abs 1 des 1. Euro-JuBeG). `none`: BTVG gilt nicht. -/
def zinsaufschlag (vertragsschluss zinstag : Datum) : Option (Int × Bezugssatz) :=
  match regime vertragsschluss with
  | .keines => none
  | .fassung2008 => some (BTVG.Ratenplan.zinssatzBasispunkte 0, .basiszinssatz)
  | _ => some (600, if Datum.lt zinstag ⟨1999, 1, 1⟩ then .diskontsatz else .basiszinssatz)

/-- § 14 Abs 1: Vertrag von 1997, Zinstag am 31. Dezember 1998 Diskontsatz plus sechs, am 1. Jänner 1999, 31. Dezember 2001 und 1. Jänner
    2002 Basiszinssatz plus sechs; Vertrag von 2009 plus acht. -/
theorem zinsen_je_regime :
    zinsaufschlag ⟨1997, 5, 1⟩ ⟨1998, 12, 31⟩ = some (600, .diskontsatz) ∧
    zinsaufschlag ⟨1997, 5, 1⟩ ⟨1999, 1, 1⟩ = some (600, .basiszinssatz) ∧
    zinsaufschlag ⟨1997, 5, 1⟩ ⟨2001, 12, 31⟩ = some (600, .basiszinssatz) ∧
    zinsaufschlag ⟨1997, 5, 1⟩ ⟨2002, 1, 1⟩ = some (600, .basiszinssatz) ∧
    zinsaufschlag ⟨2008, 6, 30⟩ ⟨2009, 1, 1⟩ = some (600, .basiszinssatz) ∧
    zinsaufschlag ⟨2008, 7, 1⟩ ⟨2009, 1, 1⟩ = some (800, .basiszinssatz) ∧
    zinsaufschlag ⟨1996, 1, 1⟩ ⟨2009, 1, 1⟩ = none := by decide

/-- § 18 Abs 5 Satz 2: Für Verwaltungsübertretungen nach § 17 zählt der Tag der Tat: bis 31. Dezember 2001 Höchststrafe in Schilling
    (200 000 bzw. 400 000), danach in Euro (`BTVG.Haftung.hoechststrafeEuro`). `none`: vor dem Inkrafttreten.
    @key p18/abs5/satz2 -/
def strafrahmenAm (tat : Datum) (t : BTVG.Haftung.Tatbestand) : Option (Nat × Waehrung) :=
  if !inKraft .stammfassung tat then none
  else if Datum.le tat ⟨2001, 12, 31⟩ then some (if t = .keinVertrag then 200000 else 400000, .schilling)
  else some (BTVG.Haftung.hoechststrafeEuro t, .euro)

/-- § 17 nach dem Tattag, beide Seiten des 31. Dezember 2001. -/
theorem strafrahmen_stichtag :
    strafrahmenAm ⟨2001, 12, 31⟩ .keinVertrag = some (200000, .schilling) ∧
    strafrahmenAm ⟨2001, 12, 31⟩ .keinTreuhaender = some (400000, .schilling) ∧
    strafrahmenAm ⟨2002, 1, 1⟩ .keinVertrag = some (14000, .euro) ∧ strafrahmenAm ⟨1996, 12, 31⟩ .keinVertrag = none := by decide

end AustrianLawLean.BTVG.Uebergang
