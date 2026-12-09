import AustrianLawLean.Grundlagen.Datum

/-!
# Energieausweis-Vorlage-Gesetz: zwei Fassungen und Übergangsrecht (§§ 0, 1, 10, 10a, 11, 12 EAVG 2012)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Energieausweis-Vorlage-Gesetz 2012 (EAVG 2012,
Gesetzesnummer 20007799): Langtitel/Präambel `NOR40138542`, § 1 `NOR40138530`, § 10 `NOR40138539`,
§ 10a `NOR40278049`, § 11 `NOR40278047`, § 12 `NOR40278048`. Das Gesetz kennt seit der Novelle BGBl. I Nr. 38/2026
zwei Fassungen nebeneinander: die der Stammfassung BGBl. I Nr. 27/2012 (für Anzeigen vor dem 1. Juli 2026 und Verträge vor
dem 1. Juli 2026) und die ab 1. Juli 2026 geltende. Eine kundgemachte Fassung, die erst nach dem 9. Dezember 2026
in Kraft tritt, gibt es nicht (abgefragt mit `--datum 2028-01-01`: dieselben Dokumentnummern wie am 9. Dezember 2026).
Die abgelösten Fassungen von § 2 (`NOR40138531`), § 3 (`NOR40138532`), § 4 (`NOR40138533`), § 9 (`NOR40138538`),
§ 11 (`NOR40138540`) und § 12 (`NOR40138541`) stehen im RIS mit Geltung „bis 2026-06-30“.

Zitate:
* **§ 1 EAVG:** „Dieses Bundesgesetz regelt die Pflicht des Verkäufers oder Bestandgebers, beim Verkauf oder bei der
  In-Bestand-Gabe eines Gebäudes oder Nutzungsobjekts dem Käufer oder Bestandnehmer einen Energieausweis vorzulegen und
  auszuhändigen, sowie die Pflicht zur Angabe bestimmter Indikatoren über die energietechnische Qualität des Gebäudes oder
  Nutzungsobjekts in Anzeigen zur Vorbereitung solcher Rechtsgeschäfte.“
* **§ 10 Abs 1 EAVG:** „Dieses Bundesgesetz tritt mit 1. Dezember 2012 in Kraft. Es ist auf Verkaufs- und
  In-Bestand-Gabe-Anzeigen, die ab diesem Zeitpunkt veröffentlicht werden, und auf Kauf- oder Bestandverträge, die ab
  diesem Zeitpunkt geschlossen werden, anzuwenden.“
* **§ 10 Abs 2 Satz 3 EAVG:** „Energieausweise, die im Einklang mit der Richtlinie 2002/91/EG über die
  Gesamtenergieeffizienz von Gebäuden, ABl. Nr. L 1 vom 4. Jänner 2003, S. 65, erstellt wurden, behalten für eine Dauer
  von zehn Jahren ab ihrer Erstellung ihre Gültigkeit auch für die nach dem Energieausweis-Vorlage-Gesetz 2012 zu
  erfüllenden Pflichten.“
* **§ 10 Abs 3 EAVG:** „Beabsichtigt der Verkäufer oder Bestandgeber, seine Pflicht nach § 4 mit einem höchstens zehn
  Jahre alten und im Einklang mit der Richtlinie 2002/91/EG über die Gesamtenergieeffizienz von Gebäuden, ABl. Nr. L 1 vom
  4. Jänner 2003, S. 65, erstellten Energieausweis zu erfüllen, so reicht die Angabe des Heizwärmebedarfs in der Anzeige
  gemäß § 3 aus.“
* **§ 10a Abs 1 EAVG:** „Die §§ 2 bis 4, § 9, § 10a samt Überschrift sowie die §§ 11 und 12 in der Fassung des
  Bundesgesetzes BGBl. I Nr. 38/2026 treten mit 1. Juli 2026 in Kraft und sind auf Verkaufs- und
  In-Bestand-Gabe-Anzeigen, die ab diesem Zeitpunkt veröffentlicht werden, und auf Kauf- oder Bestandverträge, die ab
  diesem Zeitpunkt geschlossen werden, sowie auf Bestandverträge, die ab diesem Zeitpunkt verlängert werden,
  anzuwenden.“
* **§ 10a Abs 2 EAVG:** „Die §§ 2 bis 4 und § 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 27/2012 sind weiterhin auf
  Verkaufs- und In-Bestand-Gabe-Anzeigen, die vor dem 1. Juli 2026 veröffentlicht werden und auf Kauf- und
  Bestandverträge, die vor dem 1. Juli 2026 geschlossen werden, anzuwenden. Energieausweise, die im Einklang mit der
  Richtlinie 2010/31/EU über die Gesamtenergieeffizienz von Gebäuden, ABl. Nr. L 153 vom 18.06.2010 S. 13, erstellt wurden,
  behalten für eine Dauer von zehn Jahren ab ihrer Erstellung ihre Gültigkeit auch für die nach diesem Gesetz in der
  Fassung des Bundesgesetzes BGBl. I Nr. 38/2026 zu erfüllenden Pflichten. In Anzeigen nach § 3 kann diesfalls wie bisher
  der Heizwärmebedarf und der Gesamtenergieeffizienz-Faktor angegeben werden. Gleiches gilt, soweit für die Ausstellung von
  Energieausweisen mit den nach § 3 erforderlichen Angaben keine Rechtsgrundlage besteht. Sofern Energieausweise nicht in
  digitaler Form vorliegen, kann dem Käufer oder Bestandnehmer bei Erfüllung der Verpflichtung nach § 4 Abs. 1 eine
  vollständige Kopie ausgehändigt werden.“
* **§ 11 EAVG:** „Mit der Vollziehung dieses Bundesgesetzes ist hinsichtlich der Informationspflicht von
  Immobilienmaklern nach § 3 der Bundesminister für Wirtschaft, Energie und Tourismus und im Übrigen die Bundesministerin
  für Justiz betraut.“
* **§ 12 Abs 2 EAVG:** „Mit diesem Bundesgesetz in der Fassung des Bundesgesetzes BGBl. I Nr. 38/2026 wird die
  Richtlinie (EU) 2024/1275 über die Gesamtenergieeffizienz von Gebäuden, ABl. Nr. L 2024/1275 vom 08.05.2024,
  umgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAVG 2012 §<n>"` für die §§ 1, 3, 4, 5, 6, 7, 8, 9 beim Justiz- und beim Verwaltungsgerichtshof
sowie `"EAVG §4"`, `"EAVG §7"`, `"EAVG 2006 §4"`: je 0 Treffer. Zum Übergang auf die Fassung 2026 gibt es keine Entscheidung.

## Befunde

* **Welche Fassung gilt, hängt vom Tag ab (`fassungAnzeige`, `fassungGeschaeft`):** Für eine Anzeige zählt der Tag der
  Veröffentlichung, für den Vertrag der Tag des Abschlusses (bei der Verlängerung eines Bestandvertrags: der Tag der
  Verlängerung), jeweils der 1. Juli 2026 und später für die neue Fassung. Eine Anzeige vom 30. Juni 2026 und ein Vertrag
  vom 1. Juli 2026 können also nach verschiedenen Fassungen zu beurteilen sein (`beispiel_stichtag`).
* **Die zeitliche Abgrenzung der Ausweise ist von der Richtlinie unabhängig:** Alle drei Herkünfte (`Herkunft`) behalten
  dieselben zehn Jahre ab Erstellung; sie unterscheiden sich nur in den Angaben, die die Anzeige braucht (`Anzeige`).

**Annahmen:** Der Tag des Vertragsabschlusses ist der Tag, an dem beide Vertragserklärungen vorliegen; bei der Verlängerung
eines Bestandvertrags der Tag der Verlängerung (Vereinbarung oder Ablauf einer Verlängerungsoption: nicht unterschieden).
Der 1. Juli 2026 selbst gehört schon zur neuen Fassung („ab diesem Zeitpunkt“).

## Nicht modelliert

* Die Zuständigkeit nach § 11 (Wirtschaftsminister für die Informationspflicht der Makler, Justizministerin im Übrigen)
  und der Umsetzungshinweis des § 12 (Richtlinien 2010/31/EU und (EU) 2024/1275) sind Text ohne Rechenregel.
* § 10 Abs 2 Satz 1 und 2 (Außerkrafttreten des EAVG BGBl. I Nr. 137/2006 für Verträge ab 1. Dezember 2012) und § 10
  Abs 4 (Verweisungen): vor dem 1. Dezember 2012 geschlossene Verträge sind nicht modelliert.
* Ob und wann ein Energieausweis nach der Richtlinie 2024/1275 tatsächlich ausgestellt werden kann (technische und
  landesrechtliche Grundlagen, siehe `EAVG.Vorlage`): das Gesetz regelt den Ausweis nicht selbst.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EAVG.Uebergang

open Grundlagen

/-- Die beiden nebeneinander anwendbaren Fassungen der §§ 2 bis 4 und 9 EAVG (§ 10a Abs 1 und 2). -/
inductive Fassung where
  /-- Stammfassung BGBl. I Nr. 27/2012, weiter anzuwenden auf Anzeigen und Verträge vor dem 1. Juli 2026. -/
  | alt2012
  /-- Fassung BGBl. I Nr. 38/2026, anzuwenden auf Anzeigen und Verträge ab dem 1. Juli 2026. -/
  | neu2026
  deriving DecidableEq, Repr

/-- Der 1. Juli 2026: Inkrafttreten der Fassung BGBl. I Nr. 38/2026 (§ 10a Abs 1). -/
def stichtag : Datum := ⟨2026, 7, 1⟩

/-- Fassung für eine Verkaufs- oder In-Bestand-Gabe-Anzeige nach dem Tag ihrer Veröffentlichung
    (§ 10a Abs 1 und 2 EAVG): ab dem 1. Juli 2026 die neue, davor die alte Fassung. -/
def fassungAnzeige (veroeffentlicht : Datum) : Fassung :=
  if Datum.le stichtag veroeffentlicht then .neu2026 else .alt2012

/-- Fassung für einen Kauf- oder Bestandvertrag nach dem Tag des Abschlusses, bei der Verlängerung eines Bestandvertrags
    nach dem Tag der Verlängerung (§ 10a Abs 1 und 2 EAVG). -/
def fassungGeschaeft (abgeschlossenOderVerlaengert : Datum) : Fassung :=
  if Datum.le stichtag abgeschlossenOderVerlaengert then .neu2026 else .alt2012

/-- Nach welcher Richtlinie ein Energieausweis erstellt wurde (§ 2 Z 3 EAVG; § 10 Abs 2 und 3, § 10a Abs 2 EAVG).
    Das Gesetz gibt allen drei Herkünften dieselbe Gültigkeit von zehn Jahren ab Erstellung. -/
inductive Herkunft where
  /-- Im Einklang mit der Richtlinie 2002/91/EG erstellt (§ 10 Abs 2 und 3). -/
  | rl2002
  /-- Im Einklang mit der Richtlinie 2010/31/EU erstellt (Stammfassung § 2 Z 3, § 10a Abs 2 Satz 2). -/
  | rl2010
  /-- Im Einklang mit der Richtlinie (EU) 2024/1275 erstellt (§ 2 Z 3 in der Fassung 2026). -/
  | rl2024
  deriving DecidableEq, Repr

/-- Der Stichtag selbst gehört zur neuen Fassung, der Vortag noch zur alten (§ 10a Abs 1 und 2: „ab diesem Zeitpunkt“,
    „vor dem 1. Juli 2026“): ein Inserat vom 30. Juni 2026 und eines vom 1. Juli 2026 werden nach verschiedenen Fassungen
    beurteilt; ebenso ein Vertrag vom 30. Juni und einer vom 1. Juli 2026. -/
theorem beispiel_stichtag :
    fassungAnzeige ⟨2026, 6, 30⟩ = .alt2012 ∧ fassungAnzeige ⟨2026, 7, 1⟩ = .neu2026 ∧
    fassungGeschaeft ⟨2026, 6, 30⟩ = .alt2012 ∧ fassungGeschaeft ⟨2026, 7, 1⟩ = .neu2026 ∧
    fassungAnzeige ⟨2026, 12, 9⟩ = .neu2026 := by
  decide

/-- Befund (ausgewiesen: er entfaltet die Definitionen): Anzeigen und Verträge nach dem Stichtag fallen nie unter die
    Stammfassung; Verträge davor nie unter die neue (`§ 10a Abs 1 und 2`). -/
theorem fassung_nach_stichtag (d : Datum) (h : Datum.le stichtag d = true) :
    fassungAnzeige d = .neu2026 ∧ fassungGeschaeft d = .neu2026 := by
  simp [fassungAnzeige, fassungGeschaeft, h]

/-- Befund: Wer vor dem Stichtag liegt, fällt unter die Stammfassung. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem fassung_vor_stichtag (d : Datum) (h : Datum.lt d stichtag = true) :
    fassungAnzeige d = .alt2012 ∧ fassungGeschaeft d = .alt2012 := by
  have : Datum.le stichtag d = false := Datum.le_eq_false_of_lt stichtag d h
  simp [fassungAnzeige, fassungGeschaeft, this]

end AustrianLawLean.EAVG.Uebergang
