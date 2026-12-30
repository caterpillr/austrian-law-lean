import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Heilmasseur, Spezialqualifikationen, Übergang und Strafen (Medizinischer Masseur- und Heilmasseurgesetz)

Fassung: RIS, geltende Fassung am 30. Dezember 2026. Medizinischer Masseur- und Heilmasseurgesetz (MMHmG), Gesetzesnummer
`20002351`. Dokumentnummern: § 2 `NOR40037412`, § 3 `NOR40203380`, § 36 `NOR40204909`, § 44 `NOR40150049`, § 46 `NOR40150050`,
§ 46a `NOR40179786`, § 45 `NOR40196038`, § 52 `NOR40037462`, § 62 `NOR40168334`, § 67 `NOR40150054`, § 69 `NOR40037479`, § 70 `NOR40037480`,
§ 70a `NOR40168337`, § 78 `NOR40179790`, § 80 `NOR40037490`, § 81 `NOR40097336`, § 84 `NOR40076151`, § 85 `NOR40168338`,
§ 86 `NOR40037496`, § 89 `NOR40204911`.

Zitate (am 30. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 2 Abs 2:** „Das Mindestmaß der Fortbildungsverpflichtung beträgt 40 Stunden innerhalb von fünf Jahren.“
* **§ 3 Abs 3:** „mindestens zehn Jahre aufzubewahren“.
* **§ 36:** „über die für die Berufsausübung erforderlichen Sprachkenntnisse verfügen und entweder“, „einen Qualifikationsnachweis (§§ 38, 39 und 41) erbringen oder“ und „zur Ausübung des physiotherapeutischen Dienstes berechtigt sind.“
* **§ 44 Abs 1:** „zu Fortbildungszwecken bis zur Dauer von sechs Monaten ausüben“; **Abs 3:** „Fehlendes Wissen in grundlegenden berufsspezifischen Fächern oder mangelnde Sprachkenntnisse schließen eine Tätigkeit zu Fortbildungszwecken aus.“; **Abs 6:** „Eine weitere Fortbildung ist jeweils frühestens nach Ablauf von fünf Jahren für die Dauer von jeweils höchstens sechs Monaten möglich.“
* **§ 46 Abs 1:** „die bzw. der nicht älter als drei Monate ist“; **Abs 2:** „unverzüglich, längstens binnen drei Monaten zu untersagen“; **Abs 4:** „einen oder höchstens zwei Berufssitze in Österreich zu bestimmen“.
* **§ 46a Abs 7:** „Die Erbringung der vorübergehenden Dienstleistung darf nach positiver Entscheidung des Landeshauptmanns oder nach Ablauf der in Abs. 5 und 6 angeführten Fristen aufgenommen werden.“
* **§ 62 Abs 2a Z 4:** „sofern und soweit sie über die erforderlichen Kenntnisse und Fertigkeiten verfügen.“
* **§ 69 Abs 1:** „Die theoretische Ausbildung umfasst 80 Unterrichtsstunden, die praktische Ausbildung umfasst 60 Stunden Pflichtpraktika an Patienten.“
* **§ 70 Abs 1:** „Die theoretische Ausbildung umfasst 55 Unterrichtsstunden, die praktische Ausbildung umfasst 65 Stunden Pflichtpraktika an Patienten.“
* **§ 70a Abs 1:** „Die theoretische Ausbildung umfasst 40 Unterrichtsstunden, die praktische Ausbildung umfasst 40 Stunden Pflichtpraktika an Patienten.“
* **§ 78 Abs 1:** „ist mit einer Geldstrafe bis zu 5 000 Euro zu bestrafen. Der Versuch ist strafbar.“
* **§ 81 Abs 1:** „bis zum Ablauf des dritten dem In-Kraft-Treten folgenden Jahres zu einer kommissionellen Prüfung“; **Abs 5:** „Nach diesem Zeitpunkt erlischt die Berufsberechtigung.“
* **§ 84 Abs 1:** „sind berechtigt, bis zum Ablauf des 31. Dezember 2009 eine Aufschulung zum Heilmasseur gemäß diesem Bundesgesetz zu absolvieren.“; **Abs 7:** „können auch ohne Aufschulung eine Tätigkeit als Heilmasseur ausüben.“
* **§ 85 Abs 3:** „im Rahmen einer Berufsausübung als medizinischer Masseur auch zur Ausübung der Spezialqualifikation der Elektrotherapie“.
* **§ 86:** „bis zum Ablauf des zweiten dem In-Kraft-Treten folgenden Jahres“.
* **§ 89 Abs 1:** „tritt mit 1. März 2003, jedoch nicht vor dem vierten der Kundmachung folgenden Monatsersten, in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz trat am 1. April 2003 in Kraft (§ 89 Abs 1; die §§ tragen dieses Datum im RIS). Die Funktionen mit `stichtag` geben
für einen Tag vor dem Beginn der gelesenen Fassung `offen` oder `none`: § 3 seit 25. 5. 2018, § 36 seit 1. 7. 2018, § 46a seit
18. 1. 2016, §§ 44 und 46 seit 1. 1. 2014, § 45 seit 3. 8. 2017, §§ 62 und 70a seit 1. 9. 2015, § 78 seit 27. 2. 2016. Die Übergangsfristen der §§ 81, 84 und 86 laufen ab dem
Inkrafttreten: Das dritte folgende Jahr ist 2006, das vierte 2007, das zweite 2005.

Ältere Fassungen (am 30. Dezember 2026 gelesen): § 84 verlangte die Aufschulung bis zum 30. März 2006 noch bis zum Ablauf
des 31. Dezember 2007 (`NOR40037494`, `NOR40043038`, `NOR40058769`); seit dem 31. März 2006 nennt er 2009. Abs 7 verlangte
bis zum 12. Dezember 2004 zusätzlich den Nachweis durch Abrechnung mit den gesetzlichen Krankenversicherungsträgern (in den
zwei Fassungen verschieden gefasst; die Worte hat der VfGH mit Erkenntnis vom 30. September 2004, G 21/04, aufgehoben, nach
VwGH 2005/11/0002); `heilmasseurTaetigW` rechnet erst ab dem 1. Juli 2018. In §§ 36, 78 und 81 ist der hier
verwendete Teil (Weg nach Z 4 oder Z 5, Strafrahmen 5 000 Euro, Übergangsfrist) in den gelesenen alten Fassungen gleich.

## Rechtsprechung

Am 30. Dezember 2026 gelesen (Entscheidungstexte):

* **VwGH 28. 6. 2005, 2005/11/0002** (`JWT_2005110002_20050628X00`), ebenso 2004/11/0084, 2004/11/0159, 2005/11/0001 und
  2005/11/0055 vom selben Tag, 2004/11/0245 vom 26. 7. 2005 und 2005/11/0180 vom 25. 7. 2007: »eine Berufsausübung als
  Heilmasseur durch gewerbliche Masseure ohne Aufschulung nur dann in Frage kommt, wenn diese (neben dem Nachweis einer
  qualifizierten Leistungserbringung) die Voraussetzungen des § 84 Abs. 1 bzw. Abs. 2 MMHmG erfüllen«
  (`leistungsnachweis_ohne_befaehigung_hilft_nicht`).
* **VfGH 26. 6. 2024, G22/2024** (ECLI:AT:VFGH:2024:G22.2024, Zurückweisung eines Individualantrags), in der Begründung:
  Die persönliche und unmittelbare Ausübung nach § 46 Abs 4 »erfordert eine Berufsausübung ohne Unterstützung durch einen
  oder mehrere angestellte Heilmasseure« (`freiberuflich_ohne_angestellte_heilmasseure`).

Die Suche nach `MMHmG §46a` bei VwGH und OGH und nach `MMHmG §78` bei VwGH, OGH und BVwG ergab keine Treffer; die Lvwg wurden
nicht durchsucht; die BVwG-Suche beginnt mit dem 1. 1. 2014. VfGH G 76/2021, G 325/2021, V 11/2023 und zehn VfGH-Treffer zu § 84 wurden nicht gelesen.

## Spannungen

### Ohne Aufschulung nur mit den Voraussetzungen für die Aufschulung
**Art:** Einschränkung

**Wortlaut:** § 84 Abs 7 „können auch ohne Aufschulung eine Tätigkeit als Heilmasseur ausüben.“ (`NOR40076151`); der Absatz
nennt nur den Nachweis der qualifizierten Leistungserbringung.

**Rechtsprechung:** VwGH 28. 6. 2005, 2005/11/0002: »eine Berufsausübung als Heilmasseur durch gewerbliche Masseure ohne
Aufschulung nur dann in Frage kommt, wenn diese (neben dem Nachweis einer qualifizierten Leistungserbringung) die
Voraussetzungen des § 84 Abs. 1 bzw. Abs. 2 MMHmG erfüllen«

**Modell:** `heilmasseurTaetigW` folgt dem VwGH; `abs7Wortlaut` rechnet nur den Wortlaut, ein Beispiel zeigt den Unterschied.

## Lesarten

* **Alter der Nachweise (§ 46 Abs 1):** Drei Monate werden nach Kalendermonaten gezählt; fehlt der Tag im Zielmonat, gilt
  dessen letzter Tag.

* **Fristenden am Wochenende:** Die Übergangsfristen beenden ein Recht (§ 81: 31. 12. 2006, ein Sonntag); sie werden nicht
  verschoben.

* **Aufbewahrung (§ 3 Abs 3):** Der Beginn der zehn Jahre ist nicht genannt. Vor zehn Jahren ab dem Eintrag ist sicher
  aufzubewahren, nach zehn Jahren ab dem Ende der Behandlung nicht mehr; dazwischen `offen`.
* **§ 44:** Die Dauer einer Bewilligung läuft bis zum gleich bezeichneten Tag; dieser Tag selbst ist `offen`.
* **§ 46a Abs 7:** Ohne Entscheidung darf erst nach beiden Fristen des Abs 5 begonnen werden. Der Wortlaut nennt „Fristen“:
  nach dem Monat ist das Ergebnis `offen`, nach den zwei Monaten `ja`. Die Fristen der Behörde werden mit und ohne Verschiebung
  am freien Tag und mit dem Frühjahr 2020 gerechnet (`GrundverkehrFrist.behoerdenfrist`).
* **§§ 69 bis 70a:** Die genannten Stunden werden als Mindestumfang gelesen.
* **§ 84 Abs 7:** Die Voraussetzungen des Abs 1 oder 2 folgen dem VwGH (siehe Spannungen). Die persönlichen Voraussetzungen des § 36 nennt Abs 7 nicht; fehlt eine, ist das Ergebnis `offen`.

## Befunde

* **Elektrotherapie ohne Prüfung endete 2006 (`uebergang_elektro_erlischt`):** Wer als Heilbademeister und Heilmasseur die
  Elektrotherapie ohne die Prüfung des § 81 Abs 1 ausübte, durfte das nur bis 31. Dezember 2006.

## Nicht modelliert

* @nicht-modelliert 20002351/p46/abs1/satz1: Meldung an die Bezirksverwaltungsbehörde als solche (Verfahrensschritt).
* @nicht-modelliert 20002351/p46/abs1/z1: Qualifikationsnachweis: in `heilmasseurTaetigW` die Eingabe `qualifikationsnachweis`.
* @nicht-modelliert 20002351/p46/abs1/z4: Vorlage des Berufsausweises (§ 49), Urkunde ohne Zahl.
* @nicht-modelliert 20002351/p46/abs5: Meldung einer Änderung des Berufssitzes (unverzüglich, ohne Zahl).
* @nicht-modelliert 20002351/p46/abs7: Sperre des Berufssitzes (Behördenentscheidung).
* @nicht-modelliert 20002351/p46a/abs3: jährliche Erneuerung der Meldung (Zählweise des Jahres nicht genannt).
* @nicht-modelliert 20002351/p47: Entziehung der Berufsberechtigung als Heilmasseur: Verfahren; ob sie vorliegt, ist die Eingabe `berechtigungEntzogen`.
* @nicht-modelliert 20002351/p48: Einschränkung bei Erblindung als Umfang.
* @nicht-modelliert 20002351/p81/abs4: Wiederholungen der Prüfung Elektrotherapie (abgelaufen).
* @nicht-modelliert 20002351/p82a/abs1: Fortsetzung der beim Inkrafttreten laufenden Ausbildungen nach dem MTF-SHD-G.
* @nicht-modelliert 20002351/p84/abs5: Wiederholungen der Aufschulung (abgelaufen).
* @nicht-modelliert 20002351/p2/abs1: allgemeine Berufspflichten ohne berechenbare Voraussetzung.
* @nicht-modelliert 20002351/p3/abs1: Dokumentations- und Auskunftspflicht gegenüber Berechtigten, ohne Zahl.
* @nicht-modelliert 20002351/p3/abs5: Auskunft an andere Gesundheitsberufe, ohne Zahl.
* @nicht-modelliert 20002351/p44/abs2: Liste der Nachweise zum Antrag (Verweis auf § 42 Abs 2).
* @nicht-modelliert 20002351/p44/abs4: Beschränkung der Bewilligung auf eine bestimmte Stelle: Inhalt des Bescheids.
* @nicht-modelliert 20002351/p44/abs5: Nachweise der Ausbildungsstelle über Ausstattung und Aufsicht.
* @nicht-modelliert 20002351/p44/abs7: aufgehoben (BGBl. I Nr. 80/2013).
* @nicht-modelliert 20002351/p46/abs3: aufgehoben (BGBl. I Nr. 80/2013).
* @nicht-modelliert 20002351/p46/abs6: Hygiene des Berufssitzes und Auftrag zur Mängelbehebung (angemessene Frist, Ermessen).
* @nicht-modelliert 20002351/p46a/abs4: Pflicht des Landeshauptmanns zur Nachprüfung vor der Aufnahme.
* @nicht-modelliert 20002351/p46a/abs8: Berufspflichten und Berufsbezeichnung während der Dienstleistung.
* @nicht-modelliert 20002351/p52/abs4: Ausbildungs- oder Dienstverhältnis, Teilzeit zulässig.
* @nicht-modelliert 20002351/p67/abs2: Einziehung der Nachweise und Benachrichtigungen durch die Behörde.
* @nicht-modelliert 20002351/p67/abs3: Wiedererteilung: Entscheidung der Behörde, ob sie vorliegt ist Eingabe `entzogen`.
* @nicht-modelliert 20002351/p67/abs4: aufgehoben (BGBl. I Nr. 80/2013).
* @nicht-modelliert 20002351/p69/abs2: Fächerliste (Katalog).
* @nicht-modelliert 20002351/p70/abs2: Fächerliste (Katalog).
* @nicht-modelliert 20002351/p70a/abs2: Fach (Katalog).
* @nicht-modelliert 20002351/p81/abs2: Organisation und Kommission der Prüfung (abgelaufen).
* @nicht-modelliert 20002351/p81/abs3: Zeugnis der Prüfung (abgelaufen).
* @nicht-modelliert 20002351/p84/abs4: Zeugnis über die Abschlussprüfung.
* @nicht-modelliert 20002351/p84/abs6: das Zeugnis gilt als Qualifikationsnachweis: in `heilmasseurTaetigW` die Eingabe `qualifikationsnachweis`.
* @nicht-modelliert 20002351/p89/abs2: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs3: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs4: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs5: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs6: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs7: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs8: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs9: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs10: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs11: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs12: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* @nicht-modelliert 20002351/p89/abs13: Inkrafttreten; soweit es Funktionen betrifft, steht es unter Geltungsbeginn.
* §§ 10 bis 13 und 39 bis 43 (Anerkennung und Nostrifikation), §§ 73 bis 77 (Bewilligungen), §§ 50 bis 59 außer den Stunden
  des § 52, § 83, § 87, § 88.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 2, 3, 36, 44, 46, 46a, 52, 62, 67, 69, 70, 70a, 78, 81, 84, 85, 86 Medizinischer Masseur- und Heilmasseurgesetz | `leistungsnachweis_ohne_befaehigung_hilft_nicht`, `uebergang_elektro_erlischt`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.GrundverkehrFrist

namespace AustrianLawLean.MMHmG.Ergaenzung

/-! ## Fortbildung und Aufbewahrung (§§ 2 und 3) -/

/-- @key 20002351/p2/abs2

§ 2 Abs 2: mindestens 40 Stunden Fortbildung in einem Zeitraum von fünf Jahren; beurteilt wird ein gegebener Zeitraum. -/
def fortbildungErfuellt (stunden : Nat) : Bool := decide (40 ≤ stunden)

example : fortbildungErfuellt 39 = false ∧ fortbildungErfuellt 40 = true := by decide

/-- Mehr Stunden machen aus einer erfüllten Pflicht keine verletzte. -/
theorem fortbildung_mono (a b : Nat) (h : a ≤ b) (ha : fortbildungErfuellt a = true) : fortbildungErfuellt b = true := by
  simp [fortbildungErfuellt] at *; omega

example : fortbildungErfuellt 41 = true := fortbildung_mono 40 41 (by omega) (by decide)

/-- Inkrafttreten der gelesenen Fassung des § 3 (`NOR40203380`). -/
def aufbewahrungFassungAb : Datum := ⟨2018, 5, 25⟩

/-- @key 20002351/p3/abs3

§ 3 Abs 3: Muss die Dokumentation am Tag `stichtag` noch aufbewahrt werden? `eintrag` ist der Tag der Aufzeichnung,
`ende` das Ende der Behandlung. Vor dem 25. 5. 2018 `offen`; liegt `ende` vor `eintrag`, ebenfalls `offen`. -/
def aufzubewahrenW (eintrag ende stichtag : Datum) : Wertung :=
  if Datum.lt stichtag aufbewahrungFassungAb ∨ Datum.lt ende eintrag then offen
  else if Datum.lt stichtag (eintrag.plusJahre 10) then ja
  else if Datum.lt (ende.plusJahre 10) stichtag then nein
  else offen

example : aufzubewahrenW ⟨2015, 3, 10⟩ ⟨2015, 6, 20⟩ ⟨2025, 3, 9⟩ = ja ∧
    aufzubewahrenW ⟨2015, 3, 10⟩ ⟨2015, 6, 20⟩ ⟨2025, 3, 10⟩ = offen ∧
    aufzubewahrenW ⟨2015, 3, 10⟩ ⟨2015, 6, 20⟩ ⟨2025, 6, 20⟩ = offen ∧
    aufzubewahrenW ⟨2015, 3, 10⟩ ⟨2015, 6, 20⟩ ⟨2025, 6, 21⟩ = nein := by decide +kernel

example : aufzubewahrenW ⟨2015, 3, 10⟩ ⟨2015, 6, 20⟩ ⟨2018, 5, 24⟩ = offen := by decide

/-! ## Heilmasseur und gewerbliche Masseure (§§ 36, 84) -/

/-- Die Befähigung nach § 84 Abs 1 und 2. -/
structure Gewerblich where
  /-- § 84 Abs 1 Z 1: Befähigungsprüfung nach dem 1. 10. 1986 und bis zum Inkrafttreten des Gesetzes. -/
  pruefungNach1986 : Bool
  /-- § 84 Abs 1 Z 2 und Abs 2 Z 1: Jahre selbständiger, rechtmäßiger Ausübung vor dem 1. 4. 2003 (VwGH 2005/11/0002). -/
  jahreAusuebung : Nat
  /-- § 84 Abs 2 Z 2: Befähigung ohne fachliche Prüfung erlangt. -/
  befaehigtOhnePruefung : Bool
  /-- § 84 Abs 2 Z 3: Tag der nachgeholten Befähigungsprüfung. -/
  nachholPruefung : Option Datum

/-- § 84 Abs 2 Z 3: bis zum Ablauf des vierten dem Inkrafttreten (2003) folgenden Jahres. -/
def nachholfristEnde : Datum := ⟨2007, 12, 31⟩

/-- § 84 Abs 1 und 2: letzter Tag der Aufschulung. -/
def aufschulungEnde : Datum := ⟨2009, 12, 31⟩

/-- Beginn der gelesenen Fassung des § 84 (`NOR40076151`). -/
def aufschulungFassungAb : Datum := ⟨2006, 3, 31⟩

/-- Erfüllt die Person am `stichtag` die Voraussetzungen des § 84 Abs 1 oder 2? -/
def gewerblichBefaehigt (stichtag : Datum) (p : Gewerblich) : Bool :=
  let nachholOk := match p.nachholPruefung with
    | some t => Datum.le t nachholfristEnde && Datum.le t stichtag
    | none => false
  (p.pruefungNach1986 && decide (6 ≤ p.jahreAusuebung)) ||
    (p.befaehigtOhnePruefung && decide (6 ≤ p.jahreAusuebung) && nachholOk)

def musterGewerblich : Gewerblich :=
  { pruefungNach1986 := true, jahreAusuebung := 6, befaehigtOhnePruefung := false, nachholPruefung := none }

/-- Die Voraussetzungen des § 36 und der Weg des § 84 Abs 7. -/
structure Heilmasseur where
  /-- § 36 Z 1. -/
  handlungsfaehig : Bool
  /-- § 36 Z 2: gesundheitliche Eignung. -/
  gesundheitlichGeeignet : Bool
  /-- § 36 Z 2: Vertrauenswürdigkeit (§ 36 verweist nicht auf § 8 Abs 5, daher Wertung). -/
  vertrauenswuerdig : Wertung
  /-- § 36 Z 3. -/
  sprachkenntnisse : Bool
  /-- § 36 Z 4: Qualifikationsnachweis (§§ 38, 39, 41; § 84 Abs 6). -/
  qualifikationsnachweis : Bool
  /-- § 36 Z 5: zur Ausübung des physiotherapeutischen Dienstes berechtigt. -/
  physiotherapie : Bool
  /-- § 84 Abs 7: `some g`, wenn die qualifizierte Leistungserbringung als gewerblicher Masseur zum Inkrafttreten nachgewiesen
  ist (`g`: die Befähigung nach Abs 1 oder 2), sonst `none`. -/
  leistungNachgewiesen : Option Gewerblich
  /-- § 47: Die Berufsberechtigung als Heilmasseur ist entzogen (Akt der Behörde). -/
  berechtigungEntzogen : Bool

/-- Inkrafttreten der gelesenen Fassung des § 36 (`NOR40204909`). -/
def heilmasseurFassungAb : Datum := ⟨2018, 7, 1⟩

/-- Die persönlichen Voraussetzungen des § 36 Z 1 bis 3. -/
def persoenlichW (p : Heilmasseur) : Wertung :=
  und (ofBool p.handlungsfaehig) (und (ofBool p.gesundheitlichGeeignet) (und p.vertrauenswuerdig (ofBool p.sprachkenntnisse)))

/-- @key 20002351/p36
@key 20002351/p84/abs7

§ 36 mit Z 4 **oder** Z 5; daneben § 84 Abs 7 (ohne Aufschulung). Abs 7 gilt nach dem VwGH (28. 6. 2005, 2005/11/0002) nur
für Personen, die auch die Voraussetzungen des § 84 Abs 1 oder 2 erfüllen. -/
def heilmasseurTaetigW (stichtag : Datum) (p : Heilmasseur) : Wertung :=
  if Datum.lt stichtag heilmasseurFassungAb then offen
  else if p.berechtigungEntzogen then nein
  else
    let nach36 := und (persoenlichW p) (ofBool (p.qualifikationsnachweis || p.physiotherapie))
    let nach84 := match p.leistungNachgewiesen with
      | some g => if gewerblichBefaehigt stichtag g then (if persoenlichW p = ja then ja else offen) else nein
      | none => nein
    oder nach36 nach84

/-- Die Gegenlesart allein nach dem Wortlaut des § 84 Abs 7: Der Nachweis der Leistungserbringung genügt. -/
def abs7Wortlaut (p : Heilmasseur) : Wertung :=
  if p.berechtigungEntzogen then nein
  else if p.leistungNachgewiesen.isSome then (if persoenlichW p = ja then ja else offen) else nein

/-- Muster: alles erfüllt, Weg § 36 Z 4. -/
def musterHeilmasseur : Heilmasseur :=
  { handlungsfaehig := true, gesundheitlichGeeignet := true, vertrauenswuerdig := ja, sprachkenntnisse := true,
    qualifikationsnachweis := true, physiotherapie := false, leistungNachgewiesen := none,
    berechtigungEntzogen := false }

example : heilmasseurTaetigW ⟨2026, 12, 30⟩ musterHeilmasseur = ja ∧
    heilmasseurTaetigW ⟨2018, 6, 30⟩ musterHeilmasseur = offen ∧
    heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with berechtigungEntzogen := true } = nein ∧
    heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with qualifikationsnachweis := false } = nein ∧
    heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with qualifikationsnachweis := false, physiotherapie := true } = ja ∧
    heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with qualifikationsnachweis := false, leistungNachgewiesen := some musterGewerblich } = ja ∧
    heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with sprachkenntnisse := false, leistungNachgewiesen := some musterGewerblich } = offen ∧
    heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with qualifikationsnachweis := false, leistungNachgewiesen := some { musterGewerblich with jahreAusuebung := 5 } } = nein ∧
    heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with vertrauenswuerdig := offen } = offen := by decide +kernel

/-- Rechtsprechungssatz (VwGH 28. 6. 2005, 2005/11/0002): Ohne die Voraussetzungen des § 84 Abs 1 oder 2 ändert der Nachweis
der Leistungserbringung am Ergebnis nichts. -/
theorem leistungsnachweis_ohne_befaehigung_hilft_nicht (d : Datum) (p : Heilmasseur) (g : Gewerblich)
    (h : gewerblichBefaehigt d g = false) :
    heilmasseurTaetigW d { p with leistungNachgewiesen := some g } =
      heilmasseurTaetigW d { p with leistungNachgewiesen := none } := by
  simp [heilmasseurTaetigW, persoenlichW, h]

example : heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with leistungNachgewiesen := some { musterGewerblich with jahreAusuebung := 5 } } =
    heilmasseurTaetigW ⟨2026, 12, 30⟩ { musterHeilmasseur with leistungNachgewiesen := none } :=
  leistungsnachweis_ohne_befaehigung_hilft_nicht _ _ _ (by decide +kernel)

/-- Wortlaut und Rechtssatz-Lesart gehen bei fünf statt sechs Jahren auseinander. -/
example :
    let p := { musterHeilmasseur with qualifikationsnachweis := false,
                                      leistungNachgewiesen := some { musterGewerblich with jahreAusuebung := 5 } }
    abs7Wortlaut p = ja ∧ heilmasseurTaetigW ⟨2026, 12, 30⟩ p = nein := by decide +kernel

/-! ## Aufschulung der gewerblichen Masseure bis Ende 2009 (§ 84) -/

/-- @key 20002351/p84/abs1
@key 20002351/p84/abs2

Darf am `stichtag` die Aufschulung absolviert werden? Ein Stichtag nach dem 31. 12. 2009: `nein`; vor dem 31. 3. 2006: `offen`. -/
def aufschulungZulaessigW (stichtag : Datum) (p : Gewerblich) : Wertung :=
  if Datum.lt aufschulungEnde stichtag then nein
  else if Datum.lt stichtag aufschulungFassungAb then offen
  else ofBool (gewerblichBefaehigt stichtag p)

/-- § 84 Abs 3 Z 1: Umfang der Aufschulung: 360 Stunden Theorie, 80 Stunden Praxis. @key 20002351/p84/abs3 -/
def aufschulungUmfangGenug (theorie praxis : Nat) : Bool := decide (360 ≤ theorie) && decide (80 ≤ praxis)

example : aufschulungZulaessigW ⟨2009, 12, 31⟩ musterGewerblich = ja ∧
    aufschulungZulaessigW ⟨2010, 1, 1⟩ musterGewerblich = nein ∧
    aufschulungZulaessigW ⟨2006, 3, 30⟩ musterGewerblich = offen ∧
    aufschulungZulaessigW ⟨2009, 12, 31⟩ { musterGewerblich with jahreAusuebung := 5 } = nein ∧
    aufschulungZulaessigW ⟨2009, 12, 31⟩ { musterGewerblich with pruefungNach1986 := false, befaehigtOhnePruefung := true, nachholPruefung := some ⟨2007, 12, 31⟩ } = ja ∧
    aufschulungZulaessigW ⟨2009, 12, 31⟩ { musterGewerblich with pruefungNach1986 := false, befaehigtOhnePruefung := true, nachholPruefung := some ⟨2008, 1, 1⟩ } = nein := by decide +kernel

example : aufschulungUmfangGenug 360 80 = true ∧ aufschulungUmfangGenug 359 80 = false ∧ aufschulungUmfangGenug 360 79 = false := by decide

/-- Nach dem 31. 12. 2009 eröffnet § 84 niemandem die Aufschulung mehr. -/
theorem aufschulung_abgelaufen (d : Datum) (p : Gewerblich) (h : Datum.lt aufschulungEnde d = true) :
    aufschulungZulaessigW d p = nein := by
  simp [aufschulungZulaessigW, h]

example : aufschulungZulaessigW ⟨2026, 12, 30⟩ musterGewerblich = nein := aufschulung_abgelaufen _ _ (by decide)

/-! ## Aufschulungsmodul zum Heilmasseur (§ 52) -/

/-- @key 20002351/p52/abs1
@key 20002351/p52/abs2
@key 20002351/p52/abs3

§ 52: 800 Stunden theoretische Ausbildung, davon 720 Stunden Unterricht und 80 Stunden praktische Übungen ohne Patientenkontakt. -/
def modulUmfangGenug (unterricht uebungen : Nat) : Bool := decide (720 ≤ unterricht) && decide (80 ≤ uebungen)

example : modulUmfangGenug 720 80 = true ∧ modulUmfangGenug 719 81 = false ∧ modulUmfangGenug 721 79 = false := by decide

/-- Wer beide Teile erfüllt, hat mindestens die 800 Stunden des Abs 1. -/
theorem modul_800 (u p : Nat) (h : modulUmfangGenug u p = true) : 800 ≤ u + p := by
  simp [modulUmfangGenug] at h; omega

example : 800 ≤ 720 + 80 := modul_800 720 80 (by decide)

/-! ## Spezialqualifikationen (§§ 62, 67, 69, 70, 70a, 80, 85) -/

/-- Die drei Spezialqualifikationen des § 60 Abs 1. -/
inductive Spezial where
  | elektro
  | hydro
  | basismobilisation
  deriving DecidableEq, Repr

/-- @key 20002351/p69/abs1
@key 20002351/p70/abs1
@key 20002351/p70a/abs1

Mindeststunden der Spezialqualifikationsausbildung: (Unterricht, Praktikum). -/
def spezialStunden : Spezial → Nat × Nat
  | .elektro => (80, 60)
  | .hydro => (55, 65)
  | .basismobilisation => (40, 40)

/-- Beginn der gelesenen Fassung des § 69, § 70 oder § 70a. -/
def ausbildungFassungAb : Spezial → Datum
  | .basismobilisation => ⟨2015, 9, 1⟩
  | _ => ⟨2003, 4, 1⟩

/-- Ist der Umfang beider Teile erreicht? Vor der gelesenen Fassung `offen`. -/
def spezialUmfangGenug (stichtag : Datum) (s : Spezial) (theorie praxis : Nat) : Wertung :=
  if Datum.lt stichtag (ausbildungFassungAb s) then offen
  else ofBool (decide ((spezialStunden s).1 ≤ theorie) && decide ((spezialStunden s).2 ≤ praxis))

/-- Die Gesamtstunden sind 140, 120 und 80. -/
theorem spezial_gesamt :
    (spezialStunden .elektro).1 + (spezialStunden .elektro).2 = 140 ∧
    (spezialStunden .hydro).1 + (spezialStunden .hydro).2 = 120 ∧
    (spezialStunden .basismobilisation).1 + (spezialStunden .basismobilisation).2 = 80 := by decide

example : spezialUmfangGenug ⟨2026, 12, 30⟩ .elektro 80 60 = ja ∧ spezialUmfangGenug ⟨2026, 12, 30⟩ .elektro 79 61 = nein ∧
    spezialUmfangGenug ⟨2026, 12, 30⟩ .hydro 55 65 = ja ∧ spezialUmfangGenug ⟨2026, 12, 30⟩ .hydro 55 64 = nein ∧
    spezialUmfangGenug ⟨2026, 12, 30⟩ .basismobilisation 40 40 = ja ∧
    spezialUmfangGenug ⟨2026, 12, 30⟩ .basismobilisation 39 40 = nein ∧
    spezialUmfangGenug ⟨2015, 8, 31⟩ .basismobilisation 40 40 = offen ∧
    spezialUmfangGenug ⟨2003, 3, 31⟩ .hydro 55 65 = offen := by decide

/-- @key 20002351/p69/abs3
@key 20002351/p70/abs3
@key 20002351/p70a/abs3

§ 68 Abs 1: medizinische Masseure und Heilmasseure (`masseur`) können die Ausbildung absolvieren. Abs 3 der §§ 69, 70, 70a: Beginn frühestens nach Modul A (bzw. dessen Inhalten), Praxis erst nach der Theorie. Abs 3 nennt auch die in einem durchgeführte Ausbildung zum medizinischen Masseur (`inEinem`): Wer darin steht, ist noch kein Masseur, § 68 Abs 1 nennt ihn nicht; dort `offen`. Vor der gelesenen Fassung `offen`. -/
def spezialBeginnZulaessig (stichtag : Datum) (s : Spezial) (masseur inEinem modulA praxis theorieAbsolviert : Bool) : Wertung :=
  if Datum.lt stichtag (ausbildungFassungAb s) then offen
  else if modulA && (!praxis || theorieAbsolviert) then
    (if masseur then ja else if inEinem then offen else nein)
  else nein

example : spezialBeginnZulaessig ⟨2026, 12, 30⟩ .hydro true false true false false = ja ∧
    spezialBeginnZulaessig ⟨2026, 12, 30⟩ .hydro false false true false false = nein ∧
    spezialBeginnZulaessig ⟨2026, 12, 30⟩ .hydro false true true false false = offen ∧
    spezialBeginnZulaessig ⟨2026, 12, 30⟩ .hydro true false false false false = nein ∧
    spezialBeginnZulaessig ⟨2026, 12, 30⟩ .elektro true false true true false = nein ∧
    spezialBeginnZulaessig ⟨2026, 12, 30⟩ .elektro true false true true true = ja ∧
    spezialBeginnZulaessig ⟨2015, 8, 31⟩ .basismobilisation true false true false false = offen := by decide

/-- Die Nachweise nach § 62 Abs 1 bis 2a sowie §§ 80 Abs 2 und 85 Abs 2 und 3. -/
structure Spezialist where
  /-- § 62: zur Berufsausübung als medizinischer Masseur berechtigt. -/
  medMasseur : Bool
  /-- § 62: zur Berufsausübung als Heilmasseur berechtigt. -/
  heilmasseur : Bool
  /-- Z 1 oder 2: eigener oder gleichwertiger Qualifikationsnachweis. -/
  nachweis : Bool
  /-- Z 3: Berufsberechtigung im physiotherapeutischen Dienst. -/
  physiotherapie : Bool
  /-- Z 4: Berufsberechtigung im medizinisch-technischen Fachdienst. -/
  fachdienst : Bool
  /-- § 62 Abs 2a Z 4: erforderliche Kenntnisse und Fertigkeiten (nur Basismobilisation). -/
  kenntnisse : Wertung
  /-- § 80 Abs 2: Heilbademeister und Heilmasseur beim Inkrafttreten des Gesetzes. -/
  heilbademeister : Bool
  /-- § 85 Abs 2 und 3: diplomierte medizinisch-technische Fachkraft beim Inkrafttreten. -/
  diplomierteFachkraft : Bool
  /-- § 81 Abs 1: Prüfung Elektrotherapie bestanden (Antritt bis 31. 12. 2006). -/
  pruefung81 : Bool
  /-- § 67: blind geworden. -/
  erblindet : Bool
  /-- § 67 Abs 1 und 5: die Berechtigung zur Spezialqualifikation ist entzogen. -/
  entzogen : Bool
  /-- § 63 Abs 2: Für diese Spezialqualifikation ist mit Bescheid ein partieller Zugang gewährt (Personen ohne Qualifikation als
  Masseur). -/
  partiellerZugang : Bool

/-- Inkrafttreten der gelesenen Fassung des § 62 (`NOR40168334`). -/
def spezialFassungAb : Datum := ⟨2015, 9, 1⟩

/-- Weg nach § 62 Abs 1 bis 2a (Z 1 bis 4). -/
def nachPara62 (s : Spezial) (p : Spezialist) : Wertung :=
  if p.medMasseur ∨ p.heilmasseur then
    oder (ofBool (p.nachweis || p.physiotherapie))
      (match s with
        | .basismobilisation => und (ofBool p.fachdienst) p.kenntnisse
        | _ => ofBool p.fachdienst)
  else nein

/-- Übergangswege: § 80 Abs 2 (nur Hydro- und Balneotherapie), § 85 Abs 2 und 3 („im Rahmen einer Berufsausübung als
medizinischer Masseur“; Hydro- und Balneotherapie und Elektrotherapie), § 81 Abs 1 und 3 (Elektrotherapie nach bestandener
Prüfung; Lesart: Abs 3 nennt das Zeugnis mit Zusatzbezeichnung, die Berechtigung folgt aus Abs 5 „vor Absolvierung der
Prüfung“). `heilbademeister` umfasst auch, wer eine beim Inkrafttreten laufende Ausbildung danach abgeschlossen hat (§ 82a
Abs 2: §§ 80 bis 82 sind anzuwenden). -/
def uebergangsWeg (s : Spezial) (p : Spezialist) : Bool :=
  (s == .hydro && p.heilbademeister) || (s != .basismobilisation && p.diplomierteFachkraft && p.medMasseur) ||
    (s == .elektro && p.heilbademeister && p.pruefung81)

/-- @key 20002351/p62/abs1
@key 20002351/p62/abs2
@key 20002351/p62/abs2a
@key 20002351/p80/abs2
@key 20002351/p85/abs2
@key 20002351/p85/abs3
@key 20002351/p67/abs1
@key 20002351/p67/abs5

Berechtigung zur berufsmäßigen Durchführung am `stichtag`. Nach einer Entziehung `nein`; bei Erblindung ohne Entziehung `offen`
(§ 67 Abs 1 verlangt einen Akt der Behörde). Die Übergangswege setzen nur die frühere Berechtigung voraus. Der partielle Zugang
(§ 63 Abs 2, seit 18. 1. 2016) ist der Bescheid als Eingabe; wie dann durchzuführen ist, sagt `spezialDurchfuehrung` nicht (`none`). -/
def spezialW (stichtag : Datum) (s : Spezial) (p : Spezialist) : Wertung :=
  if Datum.lt stichtag spezialFassungAb then offen
  else if p.entzogen then nein
  else
    let w := oder (ofBool (uebergangsWeg s p))
      (oder (nachPara62 s p)
        (if p.partiellerZugang then (if Datum.lt stichtag ⟨2016, 1, 18⟩ then offen else ja) else nein))
    if p.erblindet then (if w = nein then nein else offen) else w

/-- Wie eine Spezialqualifikation durchzuführen ist. -/
inductive Durchfuehrung where
  | eigenverantwortlich
  | unterAnleitungUndAufsicht
  deriving DecidableEq, Repr

/-- @key 20002351/p62/abs3
@key 20002351/p62/abs4

Heilmasseure führen eigenverantwortlich durch, medizinische Masseure unter Anleitung und Aufsicht; ärztliche Anordnung ist in
beiden Fällen nötig. `none`, wenn `spezialW` nicht `ja` ergibt (keine Berechtigung, Entziehung, offene Erblindung, Stichtag vor
dem 1. 9. 2015), keine Anordnung vorliegt oder die Person weder Heilmasseur noch medizinischer Masseur ist. -/
def durchfuehrung (stichtag : Datum) (s : Spezial) (p : Spezialist) (aerztlicheAnordnung : Bool) : Option Durchfuehrung :=
  if spezialW stichtag s p ≠ ja ∨ ¬ aerztlicheAnordnung then none
  else if p.heilmasseur then some .eigenverantwortlich
  else if p.medMasseur then some .unterAnleitungUndAufsicht
  else none

def musterSpezialist : Spezialist :=
  { medMasseur := true, heilmasseur := false, nachweis := true, physiotherapie := false, fachdienst := false,
    kenntnisse := nein, heilbademeister := false, diplomierteFachkraft := false, pruefung81 := false, erblindet := false, entzogen := false, partiellerZugang := false }

example : spezialW ⟨2026, 12, 30⟩ .elektro musterSpezialist = ja ∧
    spezialW ⟨2015, 8, 31⟩ .elektro musterSpezialist = offen ∧
    spezialW ⟨2026, 12, 30⟩ .elektro { musterSpezialist with medMasseur := false } = nein ∧
    spezialW ⟨2026, 12, 30⟩ .elektro { musterSpezialist with entzogen := true } = nein ∧
    spezialW ⟨2026, 12, 30⟩ .elektro { musterSpezialist with erblindet := true } = offen ∧
    spezialW ⟨2026, 12, 30⟩ .basismobilisation { musterSpezialist with nachweis := false, fachdienst := true, kenntnisse := offen } = offen ∧
    spezialW ⟨2026, 12, 30⟩ .hydro { musterSpezialist with nachweis := false, fachdienst := true, kenntnisse := nein } = ja := by
  decide +kernel

example : spezialW ⟨2026, 12, 30⟩ .hydro { musterSpezialist with medMasseur := false, nachweis := false, heilbademeister := true } = ja ∧
    spezialW ⟨2026, 12, 30⟩ .elektro { musterSpezialist with medMasseur := false, nachweis := false, heilbademeister := true } = nein ∧
    spezialW ⟨2026, 12, 30⟩ .elektro { musterSpezialist with nachweis := false, diplomierteFachkraft := true } = ja ∧
    spezialW ⟨2026, 12, 30⟩ .elektro { musterSpezialist with nachweis := false, heilbademeister := true, pruefung81 := true } = ja ∧
    spezialW ⟨2026, 12, 30⟩ .basismobilisation { musterSpezialist with nachweis := false, diplomierteFachkraft := true } = nein := by
  decide +kernel

example : durchfuehrung ⟨2026, 12, 30⟩ .elektro musterSpezialist true = some .unterAnleitungUndAufsicht ∧
    durchfuehrung ⟨2026, 12, 30⟩ .elektro { musterSpezialist with heilmasseur := true } true = some .eigenverantwortlich ∧
    durchfuehrung ⟨2026, 12, 30⟩ .elektro musterSpezialist false = none ∧
    durchfuehrung ⟨2026, 12, 30⟩ .elektro { musterSpezialist with nachweis := false } true = none ∧
    durchfuehrung ⟨2026, 12, 30⟩ .elektro { musterSpezialist with erblindet := true } true = none ∧
    durchfuehrung ⟨2015, 8, 31⟩ .elektro musterSpezialist true = none := by decide +kernel

/-- @key 20002351/p69/abs4
@key 20002351/p70/abs4
@key 20002351/p70a/abs4

Auszubildende dürfen die zu erlernenden Tätigkeiten an Patienten nur in der praktischen Ausbildung unter Anleitung und Aufsicht
durchführen; `ja` heißt, dass Abs 4 nicht entgegensteht. Vor der gelesenen Fassung `offen`. -/
def auszubildendeNichtEntgegen (stichtag : Datum) (s : Spezial) (praktischeAusbildung anleitungUndAufsicht : Bool) : Wertung :=
  if Datum.lt stichtag (ausbildungFassungAb s) then offen else ofBool (praktischeAusbildung && anleitungUndAufsicht)

example : auszubildendeNichtEntgegen ⟨2026, 12, 30⟩ .hydro true true = ja ∧
    auszubildendeNichtEntgegen ⟨2026, 12, 30⟩ .hydro true false = nein ∧
    auszubildendeNichtEntgegen ⟨2026, 12, 30⟩ .elektro false true = nein ∧
    auszubildendeNichtEntgegen ⟨2015, 8, 31⟩ .basismobilisation true true = offen := by decide

/-! ## Elektrotherapie der Heilbademeister: Übergang bis Ende 2006 (§§ 81, 86) -/

/-- § 81 Abs 1 und 5: Ende des dritten dem Inkrafttreten (2003) folgenden Jahres. -/
def elektroUebergangEnde : Datum := ⟨2006, 12, 31⟩

/-- § 86: Ende des zweiten folgenden Jahres. -/
def lehraufgabenUebergangEnde : Datum := ⟨2005, 12, 31⟩

/-- @key 20002351/p81/abs1
@key 20002351/p81/abs5
@key 20002351/p89/abs1
@key 20002351/p82a/abs2

§ 81 Abs 5: Elektrotherapie vor der Prüfung ausüben (`heilbademeister` samt Absolventen nach § 82a Abs 2). Vor dem 1. 4. 2003 `offen`; nach dem 31. 12. 2006 `nein`. -/
def elektroOhnePruefungW (stichtag : Datum) (heilbademeister : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2003, 4, 1⟩ then offen
  else ofBool (heilbademeister && Datum.le stichtag elektroUebergangEnde)

/-- @key 20002351/p86

§ 86: Lehraufgaben ohne die Ausbildung für Lehraufgaben. -/
def lehraufgabenOhneAusbildungW (stichtag : Datum) (heilmasseur : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2003, 4, 1⟩ then offen
  else ofBool (heilmasseur && Datum.le stichtag lehraufgabenUebergangEnde)

example : elektroOhnePruefungW ⟨2006, 12, 31⟩ true = ja ∧ elektroOhnePruefungW ⟨2007, 1, 1⟩ true = nein ∧
    elektroOhnePruefungW ⟨2003, 3, 31⟩ true = offen ∧ elektroOhnePruefungW ⟨2006, 12, 31⟩ false = nein := by decide

example : lehraufgabenOhneAusbildungW ⟨2005, 12, 31⟩ true = ja ∧ lehraufgabenOhneAusbildungW ⟨2006, 1, 1⟩ true = nein ∧
    lehraufgabenOhneAusbildungW ⟨2003, 3, 31⟩ true = offen := by decide

/-- Nach dem 31. 12. 2006 erlaubt § 81 Abs 5 die Elektrotherapie ohne Prüfung niemandem mehr. -/
theorem uebergang_elektro_erlischt (d : Datum) (h : Datum.lt elektroUebergangEnde d = true) (b : Bool) :
    elektroOhnePruefungW d b ≠ ja := by
  unfold elektroOhnePruefungW
  split
  · decide
  · have : Datum.le d elektroUebergangEnde = false := Datum.le_eq_false_of_lt d elektroUebergangEnde h
    simp [this, ofBool]

example : elektroOhnePruefungW ⟨2026, 12, 30⟩ true ≠ ja := uebergang_elektro_erlischt _ (by decide) _

/-! ## Fortbildung nach einer Ausbildung im Ausland (§ 44) -/

/-- Voraussetzungen der Bewilligung nach § 44 Abs 1 und 3. -/
structure Auslandsfortbildung where
  /-- Gleichwertige, erfolgreich abgeschlossene Ausbildung mit Berufsberechtigung im Ausbildungsstaat. -/
  gleichwertigMitBerechtigung : Bool
  /-- Kein fehlendes Wissen in grundlegenden berufsspezifischen Fächern. -/
  grundwissen : Bool
  /-- Ausreichende Sprachkenntnisse. -/
  sprachkenntnisse : Bool
  /-- Letzter Tag einer früheren Fortbildung nach § 44; `none`, wenn es keine gab. -/
  fruehereEnde : Option Datum

/-- @key 20002351/p44/abs1
@key 20002351/p44/abs3
@key 20002351/p44/abs6

Darf eine (weitere) Fortbildung bewilligt werden, die am `beginn` anfängt? Nach einer früheren (`fruehereEnde = some ende`)
frühestens fünf Jahre nach dem `ende`; ein `beginn` vor dem 1. 1. 2014 ist `offen`, der Tag des Ablaufs selbst ist `offen`. „ja“ heißt nur, dass die Voraussetzungen des § 44
nicht entgegenstehen; die Bewilligung erteilt der Landeshauptmann. -/
def fortbildungNichtEntgegenW (beginn : Datum) (p : Auslandsfortbildung) : Wertung :=
  if Datum.lt beginn ⟨2014, 1, 1⟩ then offen
  else if p.gleichwertigMitBerechtigung && p.grundwissen && p.sprachkenntnisse then
    match p.fruehereEnde with
    | none => ja
    | some ende =>
      if Datum.lt (ende.plusJahre 5) beginn then ja
      else if beginn = ende.plusJahre 5 then offen
      else nein
  else nein

/-- @key 20002351/p44/abs1

Liegt der Tag noch in einer Fortbildung, die am `beginn` anfing (`verlaengert`: um sechs Monate verlängert)? Der gleich
bezeichnete Tag nach Ablauf der Dauer ist `offen`. -/
def fortbildungLaeuftW (beginn : Datum) (verlaengert : Bool) (tag : Datum) : Wertung :=
  let ende := beginn.plusMonate (if verlaengert then 12 else 6)
  if Datum.lt beginn ⟨2014, 1, 1⟩ then offen
  else if Datum.lt tag beginn then nein
  else if Datum.lt tag ende then ja
  else if tag = ende then offen
  else nein

def musterAusland : Auslandsfortbildung :=
  { gleichwertigMitBerechtigung := true, grundwissen := true, sprachkenntnisse := true, fruehereEnde := none }

example : fortbildungNichtEntgegenW ⟨2026, 3, 1⟩ musterAusland = ja ∧
    fortbildungNichtEntgegenW ⟨2026, 3, 1⟩ { musterAusland with sprachkenntnisse := false } = nein ∧
    fortbildungNichtEntgegenW ⟨2026, 3, 1⟩ { musterAusland with grundwissen := false } = nein ∧
    fortbildungNichtEntgegenW ⟨2026, 8, 31⟩ { musterAusland with fruehereEnde := some ⟨2021, 9, 1⟩ } = nein ∧
    fortbildungNichtEntgegenW ⟨2026, 9, 1⟩ { musterAusland with fruehereEnde := some ⟨2021, 9, 1⟩ } = offen ∧
    fortbildungNichtEntgegenW ⟨2026, 9, 2⟩ { musterAusland with fruehereEnde := some ⟨2021, 9, 1⟩ } = ja ∧
    fortbildungNichtEntgegenW ⟨2013, 12, 31⟩ musterAusland = offen ∧
    fortbildungLaeuftW ⟨2013, 12, 31⟩ false ⟨2014, 1, 2⟩ = offen := by
  decide +kernel

example : fortbildungLaeuftW ⟨2026, 3, 1⟩ false ⟨2026, 8, 31⟩ = ja ∧ fortbildungLaeuftW ⟨2026, 3, 1⟩ false ⟨2026, 9, 1⟩ = offen ∧
    fortbildungLaeuftW ⟨2026, 3, 1⟩ false ⟨2026, 9, 2⟩ = nein ∧ fortbildungLaeuftW ⟨2026, 3, 1⟩ false ⟨2026, 2, 28⟩ = nein ∧
    fortbildungLaeuftW ⟨2026, 3, 1⟩ true ⟨2027, 2, 28⟩ = ja ∧ fortbildungLaeuftW ⟨2026, 3, 1⟩ true ⟨2027, 3, 1⟩ = offen ∧
    fortbildungLaeuftW ⟨2026, 3, 1⟩ true ⟨2027, 3, 2⟩ = nein := by decide +kernel

/-! ## Freiberufliche Ausübung (§§ 45 und 46) -/

/-- @key 20002351/p46/abs1/z2
@key 20002351/p46/abs1/z3

§ 46 Abs 1 Z 2 und 3: Strafregisterbescheinigung und ärztliches Zeugnis sind bei der Meldung nicht älter als drei Monate.
Meldung vor dem 1. 1. 2014 oder vor der Ausstellung: `offen`. -/
def nachweisAktuell (ausgestellt meldung : Datum) : Wertung :=
  if Datum.lt meldung ⟨2014, 1, 1⟩ ∨ Datum.lt meldung ausgestellt then offen else ofBool (Datum.le meldung (ausgestellt.plusMonate 3))

example : nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = ja ∧ nachweisAktuell ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = nein ∧
    nachweisAktuell ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = ja ∧ nachweisAktuell ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = nein ∧
    nachweisAktuell ⟨2013, 12, 1⟩ ⟨2013, 12, 31⟩ = offen ∧ nachweisAktuell ⟨2027, 5, 1⟩ ⟨2027, 4, 20⟩ = offen := by decide +kernel

/-- @key 20002351/p46/abs2

§ 46 Abs 2: Läuft am `tag` noch die Frist von drei Monaten, in der die Bezirksverwaltungsbehörde untersagen muss, wenn
Voraussetzungen fehlen? Verschiebung am freien Tag und Frühjahr 2020 `offen`; Meldung vor dem 1. 1. 2014 `offen`. -/
def untersagungsfristLaeuftW (meldung tag : Datum) : Wertung :=
  if Datum.lt meldung ⟨2014, 1, 1⟩ then offen else behoerdenfrist meldung (meldung.plusMonate 3) tag

example : untersagungsfristLaeuftW ⟨2027, 2, 10⟩ ⟨2027, 5, 10⟩ = ja ∧ untersagungsfristLaeuftW ⟨2027, 2, 10⟩ ⟨2027, 5, 11⟩ = nein := by
  decide +kernel

/-- @key 20002351/p46/abs4

§ 46 Abs 4: ein oder höchstens zwei Berufssitze; für vorübergehende Dienstleistungen nach § 46a braucht es keinen.
Vor dem 1. 1. 2014 `offen`. -/
def berufssitzeZulaessig (stichtag : Datum) (voruebergehend : Bool) (anzahl : Nat) : Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then offen
  else ofBool (decide (anzahl ≤ 2) && (voruebergehend || decide (1 ≤ anzahl)))

example : berufssitzeZulaessig ⟨2026, 12, 30⟩ false 0 = nein ∧ berufssitzeZulaessig ⟨2026, 12, 30⟩ false 1 = ja ∧
    berufssitzeZulaessig ⟨2026, 12, 30⟩ false 2 = ja ∧ berufssitzeZulaessig ⟨2026, 12, 30⟩ false 3 = nein ∧
    berufssitzeZulaessig ⟨2026, 12, 30⟩ true 0 = ja ∧ berufssitzeZulaessig ⟨2013, 12, 31⟩ false 1 = offen := by decide

/-- @key 20002351/p45

§ 45: erlaubte Formen der Berufsausübung als Heilmasseur. -/
inductive Form where
  /-- Z 1. -/
  | freiberuflich
  /-- Z 2. -/
  | dienstKrankenanstalt
  /-- Z 3. -/
  | dienstAerztlicheEinrichtung
  /-- Z 4: freiberuflich tätiger Arzt, Gruppenpraxis, Primärversorgungseinheit. -/
  | dienstArztGruppenpraxisPve
  /-- Z 5. -/
  | dienstPhysiotherapeut
  /-- Im Gesetz nicht genannt (etwa ein Dienstverhältnis zu einem Hotel). -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 45: Steht § 45 der Form nicht entgegen? Vor dem 3. 8. 2017 `offen`. -/
def formZulaessig (stichtag : Datum) (f : Form) : Wertung :=
  if Datum.lt stichtag ⟨2017, 8, 3⟩ then offen
  else match f with
    | .sonstiges => nein
    | _ => ja

example : formZulaessig ⟨2026, 12, 30⟩ .freiberuflich = ja ∧ formZulaessig ⟨2026, 12, 30⟩ .dienstPhysiotherapeut = ja ∧
    formZulaessig ⟨2026, 12, 30⟩ .sonstiges = nein ∧ formZulaessig ⟨2017, 8, 2⟩ .freiberuflich = offen := by decide

/-- @key 20002351/p46/abs4

§ 46 Abs 4 Satz 1 in der Lesart des VfGH (26. 6. 2024, G22/2024, ECLI:AT:VFGH:2024:G22.2024): Darf eine freiberufliche
Heilmasseurin Heilmasseure anstellen? Freiberuflich `nein`; sonst `offen`, weil sich die Entscheidung dazu nicht äußert. -/
def heilmasseureAnstellenW (freiberuflich : Bool) : Wertung := if freiberuflich then nein else offen

/-- Rechtsprechungssatz (VfGH G22/2024), ausgewiesen (entfaltet die zwei Definitionen): Die freiberufliche Ausübung ist eine erlaubte Form nach § 45, umfasst aber nicht
das Anstellen von Heilmasseuren. -/
theorem freiberuflich_ohne_angestellte_heilmasseure :
    formZulaessig ⟨2026, 12, 30⟩ .freiberuflich = ja ∧ heilmasseureAnstellenW true = nein := by decide

example : heilmasseureAnstellenW false = offen := by decide

/-! ## Vorübergehende Dienstleistungen (§ 46a) -/

/-- Die Voraussetzungen nach § 46a Abs 1 und 2. -/
structure Dienstleister where
  /-- Abs 1: Staatsangehörigkeit eines EWR-Staats oder der Schweiz. -/
  ewrOderSchweiz : Bool
  /-- Abs 1: übt den Beruf als Heilmasseur in einem anderen dieser Staaten rechtmäßig aus. -/
  rechtmaessigImAusland : Bool
  /-- Abs 2: die erste Dienstleistung verlangt einen vorübergehenden Aufenthalt im Bundesgebiet. -/
  aufenthaltNoetig : Bool
  /-- Abs 2: schriftliche Meldung mit den Urkunden der Z 1 bis 4 erstattet. -/
  meldungMitUrkunden : Bool

/-- @key 20002351/p46a/abs1
@key 20002351/p46a/abs2

Stehen Abs 1 und 2 der vorübergehenden Dienstleistung nicht entgegen? Vor dem 18. 1. 2016 `offen`. -/
def dienstleisterNichtEntgegen (stichtag : Datum) (p : Dienstleister) : Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 18⟩ then offen
  else ofBool (p.ewrOderSchweiz && p.rechtmaessigImAusland && (!p.aufenthaltNoetig || p.meldungMitUrkunden))

example : dienstleisterNichtEntgegen ⟨2026, 12, 30⟩ ⟨true, true, true, true⟩ = ja ∧
    dienstleisterNichtEntgegen ⟨2026, 12, 30⟩ ⟨true, true, true, false⟩ = nein ∧
    dienstleisterNichtEntgegen ⟨2026, 12, 30⟩ ⟨true, true, false, false⟩ = ja ∧
    dienstleisterNichtEntgegen ⟨2026, 12, 30⟩ ⟨false, true, false, true⟩ = nein ∧
    dienstleisterNichtEntgegen ⟨2026, 12, 30⟩ ⟨true, false, false, true⟩ = nein ∧
    dienstleisterNichtEntgegen ⟨2016, 1, 17⟩ ⟨true, true, true, true⟩ = offen := by decide

/-- @key 20002351/p46a/abs9

§ 46a Abs 9: Die Bescheinigung für die Dienstleistung im Ausland ist auf Antrag auszustellen, wenn der Beruf in Österreich
rechtmäßig ausgeübt wird und die Berechtigung nicht entzogen ist. Vor dem 18. 1. 2016 `offen`. -/
def bescheinigungAuszustellen (stichtag : Datum) (antrag rechtmaessig entzogen : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2016, 1, 18⟩ then offen else ofBool (antrag && rechtmaessig && !entzogen)

example : bescheinigungAuszustellen ⟨2026, 12, 30⟩ true true false = ja ∧
    bescheinigungAuszustellen ⟨2026, 12, 30⟩ true true true = nein ∧
    bescheinigungAuszustellen ⟨2026, 12, 30⟩ true false false = nein ∧
    bescheinigungAuszustellen ⟨2026, 12, 30⟩ false true false = nein ∧
    bescheinigungAuszustellen ⟨2016, 1, 17⟩ true true false = offen := by decide

/-- Die Entscheidung des Landeshauptmanns über die Nachprüfung nach § 46a Abs 4. -/
inductive Nachpruefung where
  /-- Noch keine Entscheidung. -/
  | keine
  /-- Positiv: kein wesentlicher Unterschied, oder die Eignungsprüfung ist bestanden. -/
  | positiv
  /-- Wesentlicher Unterschied, Eignungsprüfung nicht (noch nicht) nachgewiesen. -/
  | unterschied
  /-- Untersagt mit Bescheid nach Abs 6 (Eignungsprüfung nicht bestanden). -/
  | untersagt
  deriving DecidableEq, Repr

/-- Inkrafttreten der gelesenen Fassung des § 46a (`NOR40179786`). -/
def dienstleistungFassungAb : Datum := ⟨2016, 1, 18⟩

/-- @key 20002351/p46a/abs5
@key 20002351/p46a/abs6
@key 20002351/p46a/abs7

Darf am `tag` begonnen werden? `vollstaendig` ist der Tag der vollständigen Meldung. Ohne Entscheidung: bis zum Ablauf der
Monatsfrist `nein`, bis zum Ablauf der Zweimonatsfrist `offen`, danach `ja`. Steht ein wesentlicher Unterschied fest und ist
nichts untersagt, `offen`: Abs 6 und 7 sagen nicht, was bis zum Ablauf der Prüfungsfrist und ohne Bescheid gilt. -/
def beginnDienstleistungW (vollstaendig tag : Datum) (e : Nachpruefung) : Wertung :=
  if Datum.lt tag dienstleistungFassungAb ∨ Datum.lt tag vollstaendig then offen
  else match e with
    | .positiv => ja
    | .unterschied => offen
    | .untersagt => nein
    | .keine =>
      match behoerdenfrist vollstaendig (vollstaendig.plusMonate 1) tag,
          behoerdenfrist vollstaendig (vollstaendig.plusMonate 2) tag with
      | .ja, _ => nein
      | _, .nein => ja
      | _, _ => offen

example : beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ .keine = nein ∧
    beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ .keine = offen ∧
    beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ .keine = offen ∧
    beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ .keine = ja := by decide +kernel

example : beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .positiv = ja ∧
    beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ .unterschied = offen ∧
    beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ .untersagt = nein ∧
    beginnDienstleistungW ⟨2016, 1, 1⟩ ⟨2016, 1, 17⟩ .positiv = offen := by decide +kernel

/-- Zwei Beispieltage zur vollständigen Meldung am 1. 3. 2027 ohne Entscheidung: nach beiden Fristen `ja`, nach zwei Wochen `nein`. -/
theorem beginn_ohne_entscheidung_beispieltage :
    beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ .keine = ja ∧
    beginnDienstleistungW ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ .keine = nein := by decide +kernel

/-! ## Strafen (§ 78) -/

/-- Die Taten des § 78 Abs 1 und 2. -/
inductive Tat where
  /-- Abs 1 Z 1: berufsmäßig ohne Berechtigung tätig oder Unberechtigte heranziehen. -/
  | ohneBerechtigung
  /-- Abs 1 Z 2: unbefugte Berufsbezeichnung. -/
  | berufsbezeichnung
  /-- Abs 1 Z 3: eine der dort genannten Pflichten verletzt. -/
  | pflichtverletzung
  /-- Abs 2: Zuwiderhandlung gegen eine Verordnung. -/
  | verordnung
  deriving DecidableEq, Repr

/-- Inkrafttreten der gelesenen Fassung des § 78 (`NOR40179790`). -/
def strafFassungAb : Datum := ⟨2016, 2, 27⟩

/-- @key 20002351/p78/abs1
@key 20002351/p78/abs2

Höchste Geldstrafe in Cent am `tattag`: 5 000 Euro. `none` vor dem 27. 2. 2016 und wenn die Tat gerichtlich strafbar sein
könnte (`gerichtlichStrafbar` nicht `nein`), denn dann trifft § 78 sie nicht oder es steht offen. -/
def hoechststrafe (tattag : Datum) (gerichtlichStrafbar : Wertung) (_t : Tat) : Option Int :=
  if Datum.lt tattag strafFassungAb then none
  else if gerichtlichStrafbar = nein then some 500000 else none

example : hoechststrafe ⟨2026, 12, 30⟩ nein .ohneBerechtigung = some 500000 ∧
    hoechststrafe ⟨2026, 12, 30⟩ offen .ohneBerechtigung = none ∧
    hoechststrafe ⟨2026, 12, 30⟩ ja .berufsbezeichnung = none ∧
    hoechststrafe ⟨2016, 2, 26⟩ nein .verordnung = none ∧
    hoechststrafe ⟨2016, 2, 27⟩ nein .pflichtverletzung = some 500000 := by decide

/-- Ausgewiesen (`rfl`, die Funktion liest die Tat nicht): Alle Taten des § 78 haben denselben Höchstbetrag. -/
theorem alle_taten_gleicher_rahmen_mmhmg (d : Datum) (g : Wertung) (t u : Tat) : hoechststrafe d g t = hoechststrafe d g u := rfl

example : hoechststrafe ⟨2026, 12, 30⟩ nein .verordnung = hoechststrafe ⟨2026, 12, 30⟩ nein .berufsbezeichnung :=
  alle_taten_gleicher_rahmen_mmhmg _ _ _ _

end AustrianLawLean.MMHmG.Ergaenzung
