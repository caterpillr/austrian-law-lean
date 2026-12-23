import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.LiegTeilG.Abschreibung

/-!
# Liegenschaftsteilungsgesetz: Übergang, Inkrafttreten und zeitliches Regime (§§ 34, 36 bis 39, Artikel)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Liegenschaftsteilungsgesetz, BGBl. Nr. 3/1930 (Gesetzesnummer `10001787`):
§ 34 (`NOR12023840`), § 36 (`NOR12023842`), § 37 (`NOR12023843`), § 38 (`NOR12023844`), § 39 (`NOR40155671`), § 7 (`NOR12160185`),
§ 8 (`NOR12160186`), Art. 2 (`NOR12160184`), Art. 17 § 6 (`NOR40155672`), Art. 31 (`NOR40046948`), Art. 32 (`NOR12160350`), Art. 32 § 8 (`NOR40047191`).

`fassungGilt` sagt, welche Fassung einer Bestimmung der Novellen 2008 bis 2013 an einem Tag gilt; daneben gibt es eigene Funktionen für die anderen Übergangsregeln (Wertgrenzen, §§ 34 und 39). Jeder Datumsvergleich läuft über `neuesRecht`.

Zitate:
* **§ 34:** „Die Bestimmungen der §§ 15 bis 22 sind auf bereits anhängige Fälle der Verbücherung von Straßen-, Weg- und Wasserbauanlagen anzuwenden, sofern nicht die Anordnungen im Sinne der §§ 3 und 16 des Gesetzes vom 11. Mai 1894, R. G. Bl. Nr. 126, schon getroffen worden sind.“
* **§ 36:** „Die Gesetze vom 6. Februar 1869, R. G. Bl. Nr. 18, vom 23. Mai 1883, R. G. Bl. Nr. 82, und vom 11. Mai 1894, R. G. Bl. Nr. 126, die kaiserliche Verordnung vom 1. Juni 1914, R. G. Bl. Nr. 116, das Gesetz vom 17. März 1921, B. G. Bl. Nr. 230, sowie Artikel 57 des Gesetzes vom 21. Juli 1925, B. G. Bl. Nr. 277, treten außer Kraft.“
* **§ 37:** „Die in anderen Gesetzen enthaltenen Vorschriften, wonach die Teilung oder die Ab- und Zuschreibung von Grundstücken nicht oder nur unter gewissen Bedingungen zulässig ist, bleiben unberührt.“
* **§ 38:** „Soweit in anderen Gesetzen auf die Vorschriften des Gesetzes vom 6. Februar 1869, R. G. Bl. Nr. 18, verwiesen wird, treten an deren Stelle die entsprechenden Bestimmungen dieses Gesetzes.“
* **§ 39 Abs 1:** „Mit der Vollziehung dieses Gesetzes, das drei Monate nach seiner Kundmachung in Kraft tritt, ist der Bundesminister für Justiz betraut.“
* **§ 39 Abs 2 Satz 1:** „§§ 2, 13, 14 Abs. 1, §§ 15, 16, 18 bis 20, 22, 32, 35 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2008 treten mit 1. Jänner 2009 in Kraft.“
* **§ 39 Abs 2 Satz 2:** „Gleichzeitig treten §§ 17, 22a, 28a und 30 außer Kraft.“
* **§ 39 Abs 3:** „§ 2 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2008 gilt nicht für Pläne, deren Bescheinigung nach § 39 VermG vor dem 1. Jänner 2009 ausgestellt worden ist.“
* **§ 39 Abs 4:** „Auf Pläne und Bescheinigungen, die nach dem 31. Dezember 2008 noch nicht im Geschäftsregister der Vermessungsbehörde gespeichert sind, ist § 2 in der vor Inkrafttreten des Bundesgesetzes BGBl. I Nr. 100/2008 geltenden Fassung weiter anzuwenden.“
* **§ 39 Abs 5:** „Nach dem 31. Dezember 2008 sind die §§ 13, 15, 16, 18 und 20 in der Fassung des Bundesgesetzes BGBl. I Nr. 100/2008 auch dann anzuwenden und § 17 ist auch dann nicht mehr anzuwenden, wenn der Anmeldungsbogen vor dem 1. Jänner 2009 beim Grundbuchsgericht eingelangt ist.“
* **§ 39 Abs 6 Satz 1:** „§ 2, § 3 Abs. 3, § 4 Abs. 4, § 18, § 20 Abs. 1 und § 32 in der Fassung des Bundesgesetzes BGBl. I Nr. 30/2012 treten mit 1. Mai 2012 in Kraft.“
* **§ 39 Abs 6 Satz 2:** „§ 3a in der Fassung dieses Bundesgesetzes tritt mit 1. November 2012 in Kraft.“
* **§ 39 Abs 7:** „§ 13 Abs. 1 und § 16 in der Fassung des Bundesgesetzes BGBl. I Nr. 190/2013 treten mit 1. Juli 2013 in Kraft.“
* **§ 7 Satz 1 (aus dRGBl. I S 216/1944):** „Die §§ 15 bis 22a des Liegenschaftsteilungsgesetzes sind im Geltungsbereich des österreichischen allgemeinen Grundbuchsgesetzes mit … auch dort anzuwenden, wo sie bisher nicht gegolten haben.“
* **§ 7 Satz 2:** „Soweit in diesen Bestimmungen auf Vorschriften verwiesen ist, die in einem Teil dieses Gebietes nicht gelten, sind die in diesem Teil geltenden entsprechenden Vorschriften anzuwenden.“
* **§ 8:** „Die Bestimmungen der §§ 15 bis 22a des Liegenschaftsteilungsgesetzes sind auf bereits anhängige Fälle der Verbücherung von Straßen-, Weg-, Eisenbahn- und Wasserbauanlagen anzuwenden.“
* **Art 2:** „Bei der Anwendung des § 13 Abs. 5 lit. c des Liegenschaftteilungsgesetzes sind lastenfreie Abschreibungen von einem belasteten Grundbuchskörper, die vor dem Wirksamwerden dieses Bundesgesetzes vorgenommen worden sind, solchen auf Grund des § 13 Abs. 5 lit. c des Liegenschaftsteilungesgesetzes in seiner nunmehrigen Fassung gleichzuhalten.“
* **Art 31 Satz 1:** „Mit Rücksicht auf dieses Bundesgesetz dürfen bereits von dem seiner Kundmachung folgenden Tag an Verordnungen erlassen sowie sonstige organisatorische und personelle Maßnahmen getroffen werden.“
* **Art 31 Satz 2:** „Die Verordnungen dürfen frühestens mit dem 1. Jänner 2005 in Wirksamkeit gesetzt werden.“
* **Art 32 Z 1 Satz 1:** „Dieses Bundesgesetz tritt – soweit im folgenden nichts anderes bestimmt ist – in Kraft:“
* **Art 32 Z 1 lit d:** „hinsichtlich aller übrigen Bestimmungen am 1. Jänner 1998.“
* **Art 32 Z 16 Satz 1:** „Der Art. XI Z 3 (§ 28 LiegenschaftsteilungsG) ist auf Verhalten anzuwenden, die nach dem 31. Dezember 1997 gesetzt worden sind.“
* **Art 32 § 8:** „§§ 28 und 29 LiegTG in der Fassung dieses Bundesgesetzes ist auf Abhandlungsverfahren anzuwenden, die nach dem 31. Dezember 2004 erstmals bei Gericht oder beim Gerichtskommissär anhängig gemacht wurden oder werden konnten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, `"LiegTeilG §34"`, `§36`, `§37`, `§38` je null Treffer, `§39` ein Treffer; VfGH und VwGH zu § 39 null Treffer). Zu den
Übergangsbestimmungen der Artikel Suchworte in den Entscheidungstexten: ‚LiegTeilG Übergangsbestimmung 112/2003‘, ‚§ 28 LiegTeilG 31. Dezember 2004 Abhandlungsverfahren‘ und
‚BGBl 140/1997 § 28 LiegTeilG Strafe‘ je null Treffer; ‚Liegenschaftsteilungsgesetz Novelle 1961 lastenfreie Abschreibung‘ ein Treffer (OGH 5Ob20/76), dessen Text nicht gelesen ist.

* **OGH RS0127788** (`ECLI:AT:OGH0002:2012:RS0127788`, 5Ob12/12v): »§ 39 Abs 5 LiegTeilG differenziert hinsichtlich der durch die GB‑Novelle 2008 geänderten Bestimmungen nicht, sondern erklärt die gesamten Neuregelungen für das Sonderverfahren nach den §§ 15 ff LiegTeilG für anwendbar, wenn der Anmeldungsbogen vor dem 1. 1. 2009 beim Grundbuchsgericht eingelangt ist. Eine Rückwirkung des Regelungsregimes nach der GB‑Novelle 2008 auch auf Fälle, in denen das Datum der Beschlussfassung über den Anmeldungsbogen vor dem 1. 1. 2009 liegt, hätte somit zur Folge, dass die Entscheidung insgesamt an der mit der GB‑Novelle 2008 neu geschaffenen Rechtslage zu messen wäre. Ein solches Ansinnen kann dem Gesetzgeber der GB‑Novelle 2008 nicht unterstellt werden. Damit kann die Rückwirkungsanordnung der Übergangsbestimmung des § 39 Abs 5 LiegTeilG auch nicht so verstanden werden, dass die §§ 15 ff LiegTeilG idF der GB‑Novelle 2008 auch dann anzuwenden sind, wenn nicht nur der Anmeldungsbogen vor dem 1. 1. 2009 beim Grundbuchsgericht einlangte, sondern dieses auch seine Entscheidung über diesen vor dem 1. 1. 2009 getroffen hat. Aus § 39 Abs 5 LiegTeilG kann daher eine ausdrückliche Anordnung einer Rückwirkung der Verfahrensbestimmung des § 20 LiegTeilG auch auf Fälle der Beschlussfassung vor dem 1. 1. 2009 nicht abgeleitet werden.«

## Spannungen

Keine.

## Befunde

* **Die neue Rechtslage des Sonderverfahrens erfasst auch vorher eingelangte Anmeldungsbogen, aber nicht vorher entschiedene (`verfahren39_grenzen`):** Wortlaut des § 39
  Abs 5 und OGH RS0127788.
* **Schwellen in Schilling und Euro (`wertgrenzen_ueber_die_zeit`):** 12 500 S (ab 1. 8. 1989), 16 900 S (1998 bis 2001), 1 300 Euro (2002 bis 2008), 2 000 Euro (seit 2009)
  für § 13; 50 000 S, 67 600 S, 5 200 Euro für die §§ 17 und 18 alter Fassung (seit 2009 aufgehoben); 5 000 S, 6 500 S, 500 Euro für die Geldstrafe des § 28 Abs 3. Vor dem 1. 8. 1989 sind die Fassungen
  im RIS nicht abrufbar: `none`.
* **Die Verbote anderer Gesetze bleiben (`anderes_verbot_bleibt`).**

## Annahmen

* Der Tag, mit dem das Gesetz in Kraft trat (7. April 1930), ist dem RIS-Feld ‚Inkrafttretensdatum‘ der Stammfassung entnommen; der Kundmachungstag ist nicht gelesen.
* Die Novellen 2012 (§ 39 Abs 6) und 2013 (Abs 7) nennen kein anknüpfendes Ereignis; die Funktion nimmt den Tag, den der Aufrufer nennt (Lesart: Tag des Antrags bzw.
  Beschlusses). Nur Abs 3 bis 5 haben eigene Anknüpfungen.
* Art XLI Z 6 der Erweiterten Wertgrenzen-Novelle 1989 (BGBl. Nr. 343/1989, an der Kundmachung gelesen) ordnet an, dass die neue Strafhöhe des § 28 (Art XVIII Z 3) auf Verhalten nach dem 31. 7. 1989 anzuwenden ist; `grenze28` rechnet so. Die Regel steht nicht in der konsolidierten Fassung des RIS. Für die §§ 13, 17 und 18 enthält Art XLI keine eigene Regel.
* Die alten Wertgrenzen sind aus den Fassungen im RIS gelesen (Abfragen mit Fassungsdatum 1. 1. 1990, 31. 12. 2001, 31. 12. 2008); die Modelle der alten §§ 13, 17 und 18
  rechnen nur die Grenze, nicht die übrigen Voraussetzungen.

## Nicht modelliert

* Die Vollziehung durch den Bundesminister für Justiz (§ 39 Abs 1) und die Gesetzeslisten der Novellen, die andere Gesetze betreffen (Art 32 Z 1 lit a bis c).
* Die Anmerkungen ‚Z 2 bis 15 betreffen andere Rechtsvorschriften‘ und ‚Z 17 bis 20‘.

**Mutation (23. 12. 2026), geänderte Definitionen `Stichtag.datum`, `aufAnhaengige`:** 64 Mutanten, 64 gültig, 64 getötet.

Keine Rechtsauskunft. Siehe README.
-/

/-! @nicht-modelliert 10001787/art17p6/t1: Sprachklausel zu Frauen und Männern ohne prüfbare Rechtsfolge.
    @nicht-modelliert 10001787/art32/z1/satz1: Einleitungssatz; der für dieses Gesetz maßgebliche Stichtag steht bei lit d.
    @nicht-modelliert 10001787/art32/z1/lita: Betrifft die Rechtsanwaltsordnung, nicht das LiegTeilG.
    @nicht-modelliert 10001787/art32/z1/litb: Betrifft das Gerichtsorganisationsgesetz.
    @nicht-modelliert 10001787/art32/z1/litc: Betrifft ABGB, Haftpflichtgesetze und Rohrleitungsgesetz.
    @nicht-modelliert 10001787/art32/z16/satz2: Vermerk auf Z 17 bis 20, die andere Rechtsvorschriften betreffen. -/

-- Modultabelle: §§ 34, 36 bis 39 LiegTeilG, §§ 7, 8 (1944), Art 2, 31, 32 (Übergang und Inkrafttreten), OGH RS0127788 | `verfahren39_grenzen`, `fassungen_an_den_grenztagen`, `wertgrenzen_ueber_die_zeit`, `anderes_verbot_bleibt`

namespace AustrianLawLean.LiegTeilG.Uebergangsrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Stichtage und das zeitliche Regime -/

/-- Die Stichtage des LiegTeilG. -/
inductive Stichtag where
  | inkraft1930
  | november1944
  | juli1961
  | jaenner1969
  | juli1975
  | august1989
  | jaenner1998
  | jaenner2002
  | jaenner2005
  | jaenner2009
  | jaenner2012
  | mai2012
  | november2012
  | juli2013
  deriving DecidableEq, Repr

/-- Der Tag des Inkrafttretens zu einem Stichtag (§ 39 Abs 1 für 1930; Abs 2, 6 und 7 für 2009, 2012 und 2013; Art 32 Z 1 lit d für 1998; 1. 1. 2012 ist der Beginn der geltenden Fassung des § 126 ZPO im RIS).
    @key 10001787/art32/z1/litd
    @key 10001787/p39/abs1 -/
def Stichtag.datum : Stichtag → Datum
  | .inkraft1930 => ⟨1930, 4, 7⟩
  | .november1944 => ⟨1944, 10, 1⟩
  | .juli1961 => ⟨1961, 7, 6⟩
  | .jaenner1969 => ⟨1969, 1, 1⟩
  | .juli1975 => ⟨1975, 7, 1⟩
  | .august1989 => ⟨1989, 8, 1⟩
  | .jaenner1998 => ⟨1998, 1, 1⟩
  | .jaenner2002 => ⟨2002, 1, 1⟩
  | .jaenner2005 => ⟨2005, 1, 1⟩
  | .jaenner2009 => ⟨2009, 1, 1⟩
  | .jaenner2012 => ⟨2012, 1, 1⟩
  | .mai2012 => ⟨2012, 5, 1⟩
  | .november2012 => ⟨2012, 11, 1⟩
  | .juli2013 => ⟨2013, 7, 1⟩

/-- Ist an diesem Tag der Stichtag erreicht? Die einzige Stelle, an der das Modell das zeitliche Regime vergleicht. -/
def neuesRecht (s : Stichtag) (tag : Datum) : Bool := Datum.le s.datum tag

/-- Die Bestimmungen, die die Novellen 2008, 2012 und 2013 neu gefasst oder aufgehoben haben. -/
inductive Bestimmung where
  | p2 | p3 | p3a | p4 | p13 | p14 | p15 | p16 | p17 | p18 | p19 | p20 | p22 | p22a | p28a | p30 | p32
  deriving DecidableEq, Repr

/-- Welche Fassung einer Bestimmung gilt. -/
inductive Fassung where
  /-- Vor der Änderung durch die Novellen 2008, 2012 und 2013 (bei § 3a: noch nicht in Kraft). -/
  | vorher
  | novelle2008
  | novelle2012
  | novelle2013
  | aufgehoben
  deriving DecidableEq, Repr

/-- § 39 Abs 2, 6 und 7: Welche Fassung der Bestimmung gilt an diesem Tag?
    @key 10001787/p39/abs2/satz1
    @key 10001787/p39/abs2/satz2
    @key 10001787/p39/abs6/satz1
    @key 10001787/p39/abs6/satz2
    @key 10001787/p39/abs7 -/
def fassungGilt (b : Bestimmung) (tag : Datum) : Fassung :=
  match b with
  | .p2 | .p18 | .p20 | .p32 =>
    if !neuesRecht .jaenner2009 tag then .vorher else if !neuesRecht .mai2012 tag then .novelle2008 else .novelle2012
  | .p3 | .p4 => if neuesRecht .mai2012 tag then .novelle2012 else .vorher
  | .p3a => if neuesRecht .november2012 tag then .novelle2012 else .vorher
  | .p13 | .p16 =>
    if !neuesRecht .jaenner2009 tag then .vorher else if !neuesRecht .juli2013 tag then .novelle2008 else .novelle2013
  | .p14 | .p15 | .p19 | .p22 => if neuesRecht .jaenner2009 tag then .novelle2008 else .vorher
  | .p17 | .p22a | .p28a | .p30 => if neuesRecht .jaenner2009 tag then .aufgehoben else .vorher

/-- Die Fassungen an den Grenztagen der drei Novellen, beidseitig. -/
theorem fassungen_an_den_grenztagen :
    fassungGilt .p2 ⟨2008, 12, 31⟩ = .vorher ∧ fassungGilt .p2 ⟨2009, 1, 1⟩ = .novelle2008 ∧
    fassungGilt .p2 ⟨2012, 4, 30⟩ = .novelle2008 ∧ fassungGilt .p2 ⟨2012, 5, 1⟩ = .novelle2012 ∧
    fassungGilt .p3 ⟨2012, 4, 30⟩ = .vorher ∧ fassungGilt .p4 ⟨2012, 5, 1⟩ = .novelle2012 ∧
    fassungGilt .p3a ⟨2012, 10, 31⟩ = .vorher ∧ fassungGilt .p3a ⟨2012, 11, 1⟩ = .novelle2012 ∧
    fassungGilt .p13 ⟨2013, 6, 30⟩ = .novelle2008 ∧ fassungGilt .p16 ⟨2013, 7, 1⟩ = .novelle2013 ∧
    fassungGilt .p13 ⟨2008, 12, 31⟩ = .vorher ∧ fassungGilt .p14 ⟨2008, 12, 31⟩ = .vorher ∧
    fassungGilt .p15 ⟨2009, 1, 1⟩ = .novelle2008 ∧ fassungGilt .p17 ⟨2008, 12, 31⟩ = .vorher ∧
    fassungGilt .p17 ⟨2009, 1, 1⟩ = .aufgehoben ∧ fassungGilt .p30 ⟨2009, 1, 1⟩ = .aufgehoben ∧
    fassungGilt .p18 ⟨2012, 5, 1⟩ = .novelle2012 := by decide

/-- Die Grenztage 1969 und 1975 (Beginn der gelesenen Fassungen der §§ 2 und 1) und der 1. 1. 2009 bei §§ 13 und 16. -/
theorem aeltere_stichtage :
    neuesRecht .jaenner1969 ⟨1968, 12, 31⟩ = false ∧ neuesRecht .jaenner1969 ⟨1969, 1, 1⟩ = true ∧
    neuesRecht .juli1975 ⟨1975, 6, 30⟩ = false ∧ neuesRecht .juli1975 ⟨1975, 7, 1⟩ = true ∧
    neuesRecht .jaenner2012 ⟨2011, 12, 31⟩ = false ∧ neuesRecht .jaenner2012 ⟨2012, 1, 1⟩ = true ∧
    fassungGilt .p13 ⟨2009, 1, 1⟩ = .novelle2008 ∧ fassungGilt .p16 ⟨2008, 12, 31⟩ = .vorher := by decide

/-! ## § 39 Abs 5: anhängige Sonderverfahren -/

/-- Das Verfahrensrecht eines Sonderverfahrens nach §§ 15 ff. -/
inductive Regime where
  | alt
  | neu
  deriving DecidableEq, Repr

/-- § 39 Abs 5 in der Lesart von OGH RS0127788: Die Neufassung gilt auch für vor 2009 eingelangte Anmeldungsbogen, außer das Grundbuchsgericht hat schon vor 2009
    entschieden. `none`: eine Entscheidung vor dem Einlangen ist keine mögliche Eingabe.
    @key 10001787/p39/abs5 -/
def verfahrensrecht39 (eingelangt entschieden : Datum) : Option Regime :=
  if Datum.lt entschieden eingelangt then none
  else some (if neuesRecht .jaenner2009 entschieden then .neu else .alt)

/-- Grenztage: eingelangt 2008, entschieden am 31. 12. 2008: alt; am 1. 1. 2009: neu; eingelangt 2009: neu; am selben Tag eingelangt und entschieden: möglich. -/
theorem verfahren39_grenzen :
    verfahrensrecht39 ⟨2008, 3, 1⟩ ⟨2008, 12, 31⟩ = some .alt ∧ verfahrensrecht39 ⟨2008, 3, 1⟩ ⟨2009, 1, 1⟩ = some .neu ∧
    verfahrensrecht39 ⟨2009, 3, 1⟩ ⟨2009, 3, 1⟩ = some .neu ∧ verfahrensrecht39 ⟨2009, 3, 1⟩ ⟨2008, 12, 31⟩ = none := by decide

/-! ## Wertgrenzen über die Zeit -/

/-- Währung einer Wertgrenze. -/
inductive Waehrung where
  | schilling
  | euro
  deriving DecidableEq, Repr

/-- Ein Betrag in ganzen Einheiten einer Währung. -/
structure Betrag where
  wert : Nat
  waehrung : Waehrung
  deriving DecidableEq, Repr

/-- Die Wertgrenze des § 13 (je Trennstück bzw. insgesamt) an einem Tag; `none` vor dem 1. 8. 1989 (keine Fassung im RIS). -/
def grenze13 (tag : Datum) : Option Betrag :=
  if neuesRecht .jaenner2009 tag then some ⟨2000, .euro⟩
  else if neuesRecht .jaenner2002 tag then some ⟨1300, .euro⟩
  else if neuesRecht .jaenner1998 tag then some ⟨16900, .schilling⟩
  else if neuesRecht .august1989 tag then some ⟨12500, .schilling⟩
  else none

/-- Die Wertgrenze der §§ 17 und 18 alter Fassung (Sonderverfahren); `none` vor dem 1. 8. 1989 und seit der Aufhebung des § 17 am 1. 1. 2009. -/
def grenze17 (tag : Datum) : Option Betrag :=
  if neuesRecht .jaenner2009 tag then none
  else if neuesRecht .jaenner2002 tag then some ⟨5200, .euro⟩
  else if neuesRecht .jaenner1998 tag then some ⟨67600, .schilling⟩
  else if neuesRecht .august1989 tag then some ⟨50000, .schilling⟩
  else none

/-- Die Höchststrafe des § 28 Abs 3 an dem Tag, an dem das Verhalten gesetzt wurde; `none` vor dem 1. 8. 1989 (keine Fassung im RIS). -/
def grenze28 (tag : Datum) : Option Betrag :=
  if neuesRecht .jaenner2002 tag then some ⟨500, .euro⟩
  else if neuesRecht .jaenner1998 tag then some ⟨6500, .schilling⟩
  else if neuesRecht .august1989 tag then some ⟨5000, .schilling⟩
  else none

/-- Die Grenzwerte an allen Umstellungstagen, beidseitig; die heutige Grenze des § 13 ist die von `Abschreibung.wertgrenzeCent`. -/
theorem wertgrenzen_ueber_die_zeit :
    grenze13 ⟨1989, 7, 31⟩ = none ∧ grenze13 ⟨1989, 8, 1⟩ = some ⟨12500, .schilling⟩ ∧ grenze13 ⟨1998, 1, 1⟩ = some ⟨16900, .schilling⟩ ∧
    grenze13 ⟨2001, 12, 31⟩ = some ⟨16900, .schilling⟩ ∧ grenze13 ⟨2002, 1, 1⟩ = some ⟨1300, .euro⟩ ∧ grenze13 ⟨2008, 12, 31⟩ = some ⟨1300, .euro⟩ ∧
    (grenze13 ⟨2026, 12, 22⟩).map (fun b => (b.wert : Int) * 100) = some Abschreibung.wertgrenzeCent ∧
    grenze13 ⟨2009, 1, 1⟩ = some ⟨2000, .euro⟩ ∧
    grenze17 ⟨1989, 7, 31⟩ = none ∧ grenze17 ⟨1989, 8, 1⟩ = some ⟨50000, .schilling⟩ ∧ grenze17 ⟨1998, 1, 1⟩ = some ⟨67600, .schilling⟩ ∧
    grenze17 ⟨2002, 1, 1⟩ = some ⟨5200, .euro⟩ ∧ grenze17 ⟨2009, 1, 1⟩ = none ∧
    grenze28 ⟨1989, 7, 31⟩ = none ∧ grenze28 ⟨1997, 12, 31⟩ = some ⟨5000, .schilling⟩ ∧ grenze28 ⟨1998, 1, 1⟩ = some ⟨6500, .schilling⟩ ∧
    grenze28 ⟨2002, 1, 1⟩ = some ⟨500, .euro⟩ := by decide

/-! ## Aufgehobene und unberührte Vorschriften (§§ 36 bis 38) -/

/-- Die in § 36 genannten Vorschriften; `andere` steht für jede sonstige. -/
inductive AltesGesetz where
  | rgbl1869_18
  | rgbl1883_82
  | rgbl1894_126
  | kaiserlicheVerordnung1914_116
  | bgbl1921_230
  | artikel57Bgbl1925_277
  | andere
  deriving DecidableEq, Repr

/-- § 36: Ist die Vorschrift an diesem Tag durch § 36 außer Kraft? Bei einer nicht genannten sagt § 36 nichts.
    @key 10001787/p36/t1 -/
def aufgehobenDurch36 (g : AltesGesetz) (tag : Datum) : Wertung :=
  match g with
  | .andere => .offen
  | _ => Wertung.ofBool (neuesRecht .inkraft1930 tag)

/-- § 37: Die Verbote und Bedingungen anderer Gesetze bleiben neben dem LiegTeilG: Die Teilung ist nur zulässig, wenn beides sie zulässt.
    @key 10001787/p37/t1 -/
def zulaessigMitAnderenGesetzen (nachLiegTeilG nachAnderenGesetzen : Wertung) : Wertung :=
  Wertung.und nachLiegTeilG nachAnderenGesetzen

/-- § 38: Ein Verweis in einem anderen Gesetz auf das Gesetz RGBl. Nr. 18/1869 gilt für dieses Gesetz; über andere Verweise sagt § 38 nichts.
    @key 10001787/p38/t1 -/
def verweisGiltFuerDiesesGesetz (g : AltesGesetz) : Wertung :=
  match g with
  | .rgbl1869_18 => .ja
  | _ => .offen

/-- **Satz (§ 37):** Ein Verbot eines anderen Gesetzes bleibt ein Verbot, was auch das LiegTeilG zulässt; ohne andere Schranke entscheidet das LiegTeilG. -/
theorem anderes_verbot_bleibt (w : Wertung) :
    zulaessigMitAnderenGesetzen w .nein = .nein ∧ zulaessigMitAnderenGesetzen w .ja = w := by
  cases w <;> decide

/-- §§ 36 und 38: die genannten Gesetze sind seit dem 7. April 1930 außer Kraft, davor nicht; ein nicht genanntes bleibt offen, und nur der Verweis auf das Gesetz von 1869 gilt
    für dieses Gesetz. -/
theorem aufhebung_und_verweis :
    aufgehobenDurch36 .rgbl1869_18 ⟨1930, 4, 6⟩ = .nein ∧ aufgehobenDurch36 .rgbl1869_18 ⟨1930, 4, 7⟩ = .ja ∧
    aufgehobenDurch36 .artikel57Bgbl1925_277 ⟨1930, 4, 7⟩ = .ja ∧ aufgehobenDurch36 .andere ⟨2026, 1, 1⟩ = .offen ∧
    verweisGiltFuerDiesesGesetz .rgbl1869_18 = .ja ∧ verweisGiltFuerDiesesGesetz .rgbl1883_82 = .offen := by decide

/-! ## Die Sonderbestimmungen auf anhängige und auf neue Gebiete (§ 34, §§ 7 und 8 von 1944) -/

/-- Welche der beiden Übergangsregeln gemeint ist. -/
inductive Anlass34 where
  /-- § 34 (Stammfassung 1930): anhängige Fälle, außer die Anordnungen nach §§ 3, 16 des Gesetzes von 1894 waren schon getroffen. -/
  | stammfassung1930 (anordnungen1894Getroffen : Bool)
  /-- § 8 von 1944: bereits anhängige Fälle. -/
  | ausdehnung1944
  deriving DecidableEq, Repr

/-- Art der Anlage, deren Verbücherung anhängig ist. -/
inductive Anlagenart where
  | strasse
  | weg
  | wasserbau
  | eisenbahn
  deriving DecidableEq, Repr

/-- § 34 und § 8 (1944): Sind die §§ 15 ff auf den Fall anzuwenden, weil er schon anhängig war? Für nicht anhängige Fälle sagen beide nichts; § 34 nennt nur Straßen-, Weg- und Wasserbauanlagen
    (für Eisenbahnanlagen offen), § 8 auch Eisenbahnanlagen.
    @key 10001787/p34/t1
    @key 10001787/p8@NOR12160186/t1 -/
def aufAnhaengige (anlass : Anlass34) (anlage : Anlagenart) (anhaengig : Bool) : Wertung :=
  if !anhaengig then .offen
  else match anlass with
    | .stammfassung1930 getroffen => if anlage == .eisenbahn then .offen else Wertung.ofBool (!getroffen)
    | .ausdehnung1944 => .ja

/-- § 34 und § 8 an allen Ausgängen. -/
theorem anhaengige_faelle :
    aufAnhaengige (.stammfassung1930 false) .strasse true = .ja ∧ aufAnhaengige (.stammfassung1930 false) .weg true = .ja ∧
    aufAnhaengige (.stammfassung1930 false) .wasserbau true = .ja ∧ aufAnhaengige (.stammfassung1930 false) .eisenbahn true = .offen ∧
    aufAnhaengige (.stammfassung1930 true) .strasse true = .nein ∧ aufAnhaengige (.stammfassung1930 true) .eisenbahn true = .offen ∧
    aufAnhaengige .ausdehnung1944 .eisenbahn true = .ja ∧ aufAnhaengige .ausdehnung1944 .strasse false = .offen ∧
    aufAnhaengige (.stammfassung1930 false) .strasse false = .offen := by decide

/-- § 7 (1944) Satz 1: Gelten die §§ 15 bis 22a in diesem Gebiet? Wo sie schon galten, ja; sonst ab dem 1. 10. 1944.
    @key 10001787/p7@NOR12160185/t1/satz1 -/
def sonderbestimmungenImGebiet (schonVorher : Bool) (tag : Datum) : Bool := schonVorher || neuesRecht .november1944 tag

/-- Welche Vorschrift gilt, auf die eine Bestimmung verweist. -/
inductive Verweisziel where
  | verwiesene
  | entsprechende
  deriving DecidableEq, Repr

/-- § 7 (1944) Satz 2: Gilt die verwiesene Vorschrift in einem Teil des Gebiets nicht, ist die dort geltende entsprechende anzuwenden.
    @key 10001787/p7@NOR12160185/t1/satz2 -/
def verweisImGebiet (verwieseneGiltDort : Bool) : Verweisziel := if verwieseneGiltDort then .verwiesene else .entsprechende

/-- § 7 (1944): Ausdehnung am 30. 9. und 1. 10. 1944; wo die Bestimmungen schon galten, gelten sie auch davor; Ersatzvorschrift nur, wenn die verwiesene nicht gilt. -/
theorem ausdehnung_1944 :
    sonderbestimmungenImGebiet false ⟨1944, 9, 30⟩ = false ∧ sonderbestimmungenImGebiet false ⟨1944, 10, 1⟩ = true ∧
    sonderbestimmungenImGebiet true ⟨1930, 4, 7⟩ = true ∧ verweisImGebiet true = .verwiesene ∧ verweisImGebiet false = .entsprechende := by decide

/-! ## Die Artikel -/

/-- Art 2 (BGBl. Nr. 166/1961): Zählt eine frühere lastenfreie Abschreibung für die Fünfjahressperre (heute § 13 Abs 4 Z 3, damals Abs 5 lit c) wie eine auf Grund der neuen Fassung? Ja, wenn
    sie von einem belasteten Grundbuchskörper vor dem 6. 7. 1961 vorgenommen wurde. Für andere sagt Art 2 nichts.
    @key 10001787/art2/t1 -/
def zaehltNachArt2 (vorgenommen : Datum) (vomBelastetenKoerper : Bool) : Wertung :=
  if vomBelastetenKoerper && !neuesRecht .juli1961 vorgenommen then .ja else .offen

/-- Art 2 an den Grenztagen. -/
theorem art2_grenzen :
    zaehltNachArt2 ⟨1961, 7, 5⟩ true = .ja ∧ zaehltNachArt2 ⟨1961, 7, 6⟩ true = .offen ∧
    zaehltNachArt2 ⟨1961, 7, 5⟩ false = .offen := by decide

/-- Art 31 Satz 1 und 2 (BGBl. I Nr. 112/2003): Verordnungen dürfen erst nach dem Tag der Kundmachung erlassen und frühestens am 1. 1. 2005 wirksam gesetzt werden.
    @key 10001787/art31/t1/satz1
    @key 10001787/art31/t1/satz2 -/
def verordnungZulaessig31 (kundmachung erlassen wirksam : Datum) : Bool :=
  Datum.lt kundmachung erlassen && neuesRecht .jaenner2005 wirksam

/-- Art 31 an den Grenzen: am Tag der Kundmachung noch nicht, am folgenden Tag schon; Wirksamkeit am 31. 12. 2004 nicht. -/
theorem art31_grenzen :
    verordnungZulaessig31 ⟨2003, 12, 1⟩ ⟨2003, 12, 1⟩ ⟨2005, 1, 1⟩ = false ∧
    verordnungZulaessig31 ⟨2003, 12, 1⟩ ⟨2003, 12, 2⟩ ⟨2005, 1, 1⟩ = true ∧
    verordnungZulaessig31 ⟨2003, 12, 1⟩ ⟨2003, 12, 2⟩ ⟨2004, 12, 31⟩ = false := by decide

/-- Art 32 Z 16 Satz 1: Die 1997 neu gefasste Höchststrafe des § 28 gilt für Verhalten nach dem 31. 12. 1997.
    @key 10001787/art32/z16/satz1 -/
def neueStrafeFuerVerhalten (verhalten : Datum) : Bool := neuesRecht .jaenner1998 verhalten

/-- Art 32 Z 16: Verhalten am 31. 12. 1997 alt, am 1. 1. 1998 neu; die Grenze passt zur Höchststrafe. -/
theorem art32_verhalten :
    neueStrafeFuerVerhalten ⟨1997, 12, 31⟩ = false ∧ neueStrafeFuerVerhalten ⟨1998, 1, 1⟩ = true ∧
    grenze28 ⟨1997, 12, 31⟩ ≠ grenze28 ⟨1998, 1, 1⟩ := by decide

/-- Art 32 § 8 (BGBl. I Nr. 112/2003): Gelten die §§ 28 und 29 neu für das Abhandlungsverfahren? Maßgeblich ist, wann es erstmals anhängig gemacht wurde, sonst wann es anhängig gemacht werden konnte.
    @key 10001787/art32p8/t1 -/
def neuesAbhandlungsrecht (erstmalsAnhaengig : Option Datum) (moeglichAb : Datum) : Bool :=
  neuesRecht .jaenner2005 (erstmalsAnhaengig.getD moeglichAb)

/-- Art 32 § 8 an den Grenzen: anhängig am 31. 12. 2004 alt, am 1. 1. 2005 neu; noch nicht anhängig: nach dem Tag der Möglichkeit. -/
theorem art32p8_grenzen :
    neuesAbhandlungsrecht (some ⟨2004, 12, 31⟩) ⟨2000, 1, 1⟩ = false ∧ neuesAbhandlungsrecht (some ⟨2005, 1, 1⟩) ⟨2000, 1, 1⟩ = true ∧
    neuesAbhandlungsrecht none ⟨2004, 12, 31⟩ = false ∧ neuesAbhandlungsrecht none ⟨2005, 1, 1⟩ = true := by decide

/-! ## § 39 Abs 3 und 4: Pläne aus der Zeit vor 2009 -/

/-- § 39 Abs 3: § 2 Abs 1 in der Fassung 2008 (Durchführung nur zur Gänze) gilt nicht für Pläne, deren Bescheinigung vor dem 1. 1. 2009 ausgestellt wurde.
    @key 10001787/p39/abs3 -/
def ganzheitsgebotFuerPlan (bescheinigt : Datum) : Bool := neuesRecht .jaenner2009 bescheinigt

/-- § 39 Abs 4: Ist § 2 alter Fassung weiter anzuwenden? Ja, soweit nach dem 31. 12. 2008 Pläne und Bescheinigungen noch nicht im Geschäftsregister gespeichert sind.
    @key 10001787/p39/abs4 -/
def altesRechtPlan (antrag : Datum) (gespeichert : Bool) : Bool := neuesRecht .jaenner2009 antrag && !gespeichert

/-- § 39 Abs 3 und 4 an den Grenztagen. -/
theorem plan_uebergang :
    ganzheitsgebotFuerPlan ⟨2008, 12, 31⟩ = false ∧ ganzheitsgebotFuerPlan ⟨2009, 1, 1⟩ = true ∧
    altesRechtPlan ⟨2009, 1, 1⟩ false = true ∧ altesRechtPlan ⟨2009, 1, 1⟩ true = false ∧ altesRechtPlan ⟨2008, 12, 31⟩ false = false := by decide

end AustrianLawLean.LiegTeilG.Uebergangsrecht
