import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.JN.Zustaendigkeit

/-!
# Handelssachen (§§ 51 bis 53 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 51 (`NOR40165312`), § 52 (`NOR40165313`), § 53 (`NOR40152817`).

§§ 51 und 52 gelten seit 1. Jänner 2015, § 53 seit 1. Jänner 2014. Für §§ 51 und 52 rechnet das Modul Klagen ab 1. Jänner 2007 (Wortlaut ‚Unternehmer‘, (`NOR40070365`), Grenze 10 000 Euro; ab 2013 (`NOR40137592`) und heute 15 000 Euro); frühere Klagen sind nicht gerechnet. § 53 gilt für Klagen nach dem 31. Dezember 2013 (Artikel 12 (`NOR40153157`) BGBl I 126/2013).

Zitate:
* **§ 51 JN:**
  * § 51 Abs 1 Satz 1: „Vor die selbständigen Handelsgerichte gehören, falls der Streitgegenstand an Geld oder Geldeswert den Betrag von 15 000 Euro übersteigt:“
  * § 51 Abs 1 Z 1: „Streitigkeiten aus unternehmensbezogenen Geschäften, wenn die Klage gegen einen im Firmenbuch eingetragenen Unternehmer gerichtet ist und das Geschäft auf Seiten des Beklagten ein unternehmensbezogenes Geschäft ist.“
  * § 51 Abs 1 Z 2: „Streitigkeiten, die aus den Berufsgeschäften von Handelsmaklern (Sensalen), Wägern, Messern und anderen Personen, die zur Vornahme und Bestätigung solcher Geschäfte im Geschäftsverkehr bestellt sind, entstehen, wenn diese Streitigkeiten zwischen ihnen und ihren Auftraggebern geführt werden;“
  * § 51 Abs 1 Z 3: „Streitigkeiten aus den Rechtsverhältnissen der Unternehmer mit ihren Prokuristen, Handlungsbevollmächtigten und Handlungsgehilfen, ferner aus den Rechtsverhältnissen aller dieser Personen zu Dritten, denen sie sich im Unternehmen des Arbeitgebers verantwortlich gemacht haben, und aus den Rechtsverhältnissen zwischen Dritten und solchen Personen, die wegen mangelnder Prokura oder Handlungsvollmacht haften, sofern es sich nicht um eine Arbeitsrechtssache handelt;“
  * § 51 Abs 1 Z 4: „Streitigkeiten aus der Veräußerung eines Unternehmens zwischen den Vertragsteilen;“
  * § 51 Abs 1 Z 5: „Streitigkeiten über das Recht der Verwendung einer Firma und die sich aus diesem Recht ergebenden Streitigkeiten;“
  * § 51 Abs 1 Z 6: „Streitigkeiten aus dem Rechtsverhältnis zwischen den Mitgliedern einer Handelsgesellschaft oder zwischen dieser und ihren Mitgliedern, zwischen den Mitgliedern der Verwaltung und den Liquidatoren der Gesellschaft und der Gesellschaft oder deren Mitgliedern, zwischen dem stillen Gesellschafter und dem Inhaber des Unternehmens, zwischen den Teilnehmern einer Vereinigung zu einzelnen unternehmensbezogenen Geschäften für gemeinschaftliche Rechnung sowie Streitigkeiten aus Rechtsverhältnissen aller dieser Personen zu Dritten, denen sie sich in dieser Eigenschaft verantwortlich gemacht haben, und zwar in allen diesen Fällen sowohl während des Bestandes als auch nach der Auflösung des gesellschaftlichen Verhältnisses, sofern es sich nicht um eine Arbeitsrechtssache handelt;“
  * § 51 Abs 1 Z 7: „sonstige Streitigkeiten nach dem Aktiengesetz und dem Gesetz über Gesellschaften mit beschränkter Haftung;“
  * § 51 Abs 1 Z 8: „Streitigkeiten aus Wechselgeschäften und aus scheckrechtlichen Rückgriffsansprüchen;“
  * § 51 Abs 1 Z 8a: „Streitigkeiten nach dem Produkthaftungsgesetz;“
  * § 51 Abs 1 Z 8b: „Streitigkeiten nach dem § 1330 ABGB wegen einer Veröffentlichung in einem Medium (§ 1 Abs. 1 Z 1 Mediengesetz).“
  * § 51 Abs 2 Satz 1: „Ohne Rücksicht auf den Wert des Streitgegenstandes gehören vor die Handelsgerichte:“
  * § 51 Abs 2 Z 9: „Streitigkeiten aus den Rechtsverhältnissen, die sich auf den Schutz und den Gebrauch von Erfindungen, Mustern, Modellen und Marken beziehen, insoweit hiefür nicht andere gesetzliche Vorschriften bestehen;“
  * § 51 Abs 2 Z 10: „Streitigkeiten wegen unlauteren Wettbewerbs – sofern es sich nicht um eine Arbeitsrechtssache handelt –, nach dem Urheberrechtsgesetz, nach den §§ 28 bis 30 des Konsumentenschutzgesetzes und nach Artikel V des Zinsenrechts-Änderungsgesetzes, BGBl. I Nr. 118/2002;“
  * § 51 Abs 2 Z 11: „Streitigkeiten, die sich auf die Seeschiffe und Seefahrt beziehen, sowie aus allen sonstigen Rechtsverhältnissen, die nach dem Privatseerecht oder dem Recht der Binnenschiffahrt zu beurteilen sind, sofern nicht die Bestimmungen des § 49 Z 5 bis 7 zur Anwendung kommen oder hiefür andere gesetzliche Vorschriften bestehen.“
  * § 51 Abs 3: „Wo ein selbständiges Handelsgericht nicht besteht, wird die Gerichtsbarkeit in allen vorgenannten Rechtsstreitigkeiten durch die Handelssenate der Landesgerichte ausgeübt.“
* **§ 52 JN:**
  * § 52 Abs 1: „An Orten, an denen ein selbständiges Handelsgericht und Bezirksgerichte für Handelssachen bestehen, gehören die im § 51 Abs. 1 angeführten Streitigkeiten, bei denen der Streitgegenstand an Geld oder Geldeswert die Summe von 15 000 Euro nicht übersteigt, vor die Bezirksgerichte für Handelssachen.“
  * § 52 Abs 2: „Im gleichen Umfange sind die etwa an anderen Orten bestehenden besonderen Bezirksgerichte für Handelssachen zur Ausübung der Gerichtsbarkeit in Streitsachen zuständig.“
* **§ 53 JN:**
  * § 53 Satz 1: „Für Streitigkeiten über die Verletzung von gewerblichen Schutzrechten ist das Handelsgericht Wien in erster Instanz ausschließlich zuständig.“
  * § 53 Satz 2: „In diesen Rechtssachen kommt dem Handelsgericht Wien auch die ausschließliche Zuständigkeit für einstweilige Verfügungen zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

1. § 51 Abs 1 verlangt den Tatbestand und einen Streitwert über der Grenze; Abs 2 hat keine Wertgrenze.
2. § 51 Abs 1 Z 1: drei Bedingungen zugleich (eingetragener Unternehmer als Beklagter, unternehmensbezogenes Geschäft auf dessen Seite,
   Streit aus dem Geschäft); für Z 4 genügt der Streit zwischen den Vertragsteilen (RS0133066).
3. § 53 geht als die engere Regel den §§ 51 und 52 vor. Die Eingabe zur Verletzung steht an Z 9, weil nur dort Erfindungen, Muster, Modelle
   und Marken vorkommen.
4. Die Ausnahme für Arbeitsrechtssachen steht bei Z 3, Z 6 und in Z 10 nur beim unlauteren Wettbewerb.

## Rechtsprechung

Abfragen ‚JN §51‘ (64), ‚JN §52‘ (1), ‚JN §53‘ (1 Treffer), Justiz mit Text, 23. Dezember 2026; bei mehr als zehn Treffern die ersten
dreißig gelesen. VwGH und VfGH: nicht abgefragt.
* § 51 Abs 1 Z 1, OGH **RS0046402**: die Zuständigkeit setzt nicht voraus, dass das Geschäft »zwischen den Prozessparteien
  abgeschlossen worden ist.« **RS0113977**: Schadenersatzansprüche nur, »wenn sie aus der Erfüllung, Schlechterfüllung oder
  Nichterfüllung eines Handelsgeschäftes abgeleitet werden.« **RS0046419**: keine »Ansprüche nach Auflösung des Geschäftes oder
  Rücktritt vom Geschäft«. Diese Fragen entscheidet die Eingabe, ob der Streit aus dem Geschäft stammt.
* § 51 Abs 1 Z 1, OGH **RS0123482**: auch »nicht im österreichischen Firmenbuch eingetragene Rechtsträger ausländischer Unternehmen«
  unter engen Voraussetzungen; das Modell fragt nur nach der Eintragung und behandelt diesen Fall als Eintragung.
* § 51 Abs 1 Z 4, OGH **RS0133066**: »auch dann vor die Handelsgerichte, wenn das Geschäft auf Seiten des Beklagten kein
  unternehmensbezogenes Geschäft ist«.
* § 53, OGH **RS0132507**: »Ansprüche nach § 9 UWG fallen nicht in die Zuständigkeit des Handelsgerichts Wien nach § 53 JN.«

## Annahmen

Der Tatbestand der Ziffer, die Eintragung und das Vorliegen eines Bezirksgerichts für Handelssachen oder eines selbständigen
Handelsgerichts werden eingegeben. Die Grenze ist die für den Tag der Klage.

## Nicht modelliert

§ 9 UWG und die übrigen Sondergesetze; die Besetzung der Handelssenate (Module zu §§ 7 und 7a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51 bis 53 JN, OGH RS0046402, RS0113977, RS0046419, RS0123482, RS0133066, RS0132507 | `jn51_unternehmen_beklagt`, `jn52_bezirksgericht_fuer_handelssachen`, `jn53_schutzrechte`

namespace AustrianLawLean.JN.Handelssachen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Fälle des § 51 Abs 1 und 2. -/
inductive Tatbestand where
  | z1 (beklagterImFirmenbuch unternehmensbezogenAufSeineSeite ausDemGeschaeft : Bool)
  | z2 (zwischenMaklerUndAuftraggeber : Bool)
  | z3 (arbeitsrechtssache : Bool)
  | z4 (zwischenVertragsteilen : Bool)
  | z5
  | z6 (arbeitsrechtssache : Bool)
  | z7
  | z8
  | z8a
  | z8b
  | z9 (andereVorschriftBesteht verletztSchutzrecht : Bool)
  | z10Wettbewerb (arbeitsrechtssache : Bool)
  | z10UrhGKSchGZinsRAeG
  | z11 (faelltUnter49Z5bis7 andereVorschriftBesteht : Bool)
  | keiner
  deriving DecidableEq, Repr

/-- Erfüllt der Streit die Ziffer?
    @key p51/abs1/z1
    @key p51/abs1/z2
    @key p51/abs1/z3
    @key p51/abs1/z4
    @key p51/abs1/z5
    @key p51/abs1/z6
    @key p51/abs1/z7
    @key p51/abs1/z8
    @key p51/abs1/z8a
    @key p51/abs1/z8b
    @key p51/abs2/z9
    @key p51/abs2/z10
    @key p51/abs2/z11 -/
def erfuellt : Tatbestand → Bool
  | .z1 firmenbuch geschaeft daraus => firmenbuch && geschaeft && daraus
  | .z2 m => m
  | .z3 arbeit => !arbeit
  | .z4 parteien => parteien
  | .z5 => true
  | .z6 arbeit => !arbeit
  | .z7 | .z8 | .z8a | .z8b => true
  | .z9 andere _ => !andere
  | .z10Wettbewerb arbeit => !arbeit
  | .z10UrhGKSchGZinsRAeG => true
  | .z11 miete andere => !miete && !andere
  | .keiner => false

/-- Gilt § 51 Abs 2: ohne Rücksicht auf den Wert?
    @key p51/abs2/satz1 -/
def wertunabhaengig : Tatbestand → Bool
  | .z9 _ _ | .z10Wettbewerb _ | .z10UrhGKSchGZinsRAeG | .z11 _ _ => true
  | _ => false

/-- Die Wertgrenze der §§ 51 und 52 in Cent nach dem Tag der Klage. Vor 2007 nicht gerechnet. -/
def grenze (klageAm : Datum) : Option Nat :=
  if Datum.lt klageAm ⟨2007, 1, 1⟩ then none
  else if Datum.lt klageAm ⟨2013, 1, 1⟩ then some 1000000 else some AustrianLawLean.JN.Zustaendigkeit.grenzeBezirksgericht

/-- Welche Gerichte am Ort bestehen. -/
structure Ortslage where
  selbstaendigesHandelsgericht : Bool
  bezirksgerichtFuerHandelssachen : Bool

inductive Gericht52 where
  | handelsgericht
  | handelssenatDesLandesgerichts
  | bezirksgerichtFuerHandelssachen
  /-- § 53 geht §§ 51 und 52 vor. -/
  | handelsgerichtWienAusschliesslich
  | nichtNach51und52
  | offen
  deriving DecidableEq, Repr

inductive Gericht53 where
  | handelsgerichtWienAusschliesslich
  | nochNichtInKraft
  | keineSchutzrechtsverletzung
  deriving DecidableEq, Repr

/-- § 53: Verletzung gewerblicher Schutzrechte, Klage ab 1. Jänner 2014, auch für einstweilige Verfügungen.
    @key p53/t1/satz1
    @key p53/t1/satz2
@key 10001697/art12@NOR40153157/t1 -/
def schutzrechtsgericht (klageAm : Datum) (verletztGewerblichesSchutzrecht : Bool) : Gericht53 :=
  if !verletztGewerblichesSchutzrecht then .keineSchutzrechtsverletzung
  else if Datum.lt klageAm ⟨2014, 1, 1⟩ then .nochNichtInKraft else .handelsgerichtWienAusschliesslich

/-- § 53 Satz 2: Auch die einstweilige Verfügung geht an das Handelsgericht Wien. -/
def einstweiligeVerfuegungBeimHandelsgerichtWien (klageAm : Datum) (verletzt : Bool) : Bool :=
  schutzrechtsgericht klageAm verletzt == .handelsgerichtWienAusschliesslich

/-- Fällt der Streit unter § 53: Verletzung eines gewerblichen Schutzrechts, Klage ab 2014? -/
def vorParagraph53 (klageAm : Datum) : Tatbestand → Bool
  | .z9 _ verletzt => schutzrechtsgericht klageAm verletzt == .handelsgerichtWienAusschliesslich
  | _ => false

/-- §§ 51 und 52: Welches Gericht ist für die Handelssache zuständig? Abs 3: ohne selbständiges Handelsgericht der Handelssenat.
    Die Verletzung gewerblicher Schutzrechte geht ausschließlich an das Handelsgericht Wien (§ 53, Klage ab 2014) und geht den §§ 51 und 52
    vor, auch wenn eine andere Vorschrift besteht. `wert` in Cent; `offen` heißt: Klage vor 2007.
    @key p51/abs1/satz1
    @key p51/abs3
    @key p52/abs1
    @key p52/abs2 -/
def handelsgericht (t : Tatbestand) (klageAm : Datum) (wert : Nat) (ort : Ortslage) : Gericht52 :=
  match grenze klageAm with
  | none => .offen
  | some g =>
    if vorParagraph53 klageAm t then .handelsgerichtWienAusschliesslich
    else if !erfuellt t then .nichtNach51und52
    else if wertunabhaengig t || g < wert then
      if ort.selbstaendigesHandelsgericht then .handelsgericht else .handelssenatDesLandesgerichts
    else if ort.bezirksgerichtFuerHandelssachen then .bezirksgerichtFuerHandelssachen
    else .nichtNach51und52

/-! ## Sätze -/

/-- Z 1 braucht alle drei Bedingungen; Z 4 nur den Streit zwischen den Vertragsteilen. -/
theorem jn51_unternehmen_beklagt :
    erfuellt (.z1 true true true) = true ∧ erfuellt (.z1 false true true) = false ∧ erfuellt (.z1 true false true) = false ∧
      erfuellt (.z1 true true false) = false ∧ erfuellt (.z4 true) = true ∧ erfuellt (.z4 false) = false := by decide

/-- Arbeitsrechtssachen sind nur bei Z 3, Z 6 und dem Wettbewerb ausgenommen, Bestandsachen und andere Vorschriften bei Z 11. -/
theorem jn51_ausnahmen :
    erfuellt (.z3 true) = false ∧ erfuellt (.z3 false) = true ∧ erfuellt (.z6 true) = false ∧
      erfuellt (.z10Wettbewerb true) = false ∧ erfuellt (.z10Wettbewerb false) = true ∧
      erfuellt .z10UrhGKSchGZinsRAeG = true ∧ erfuellt (.z9 true false) = false ∧ erfuellt (.z11 true false) = false ∧
      erfuellt (.z11 false true) = false ∧ erfuellt (.z11 false false) = true ∧ erfuellt .keiner = false ∧
      erfuellt (.z2 true) = true ∧ erfuellt .z8b = true := by decide

/-- Genau über der Grenze ans Handelsgericht, auf der Grenze ans Bezirksgericht für Handelssachen; bei Abs 2 gleich welcher Wert. -/
theorem jn52_bezirksgericht_fuer_handelssachen :
    handelsgericht .z7 ⟨2026, 1, 1⟩ 1500001 ⟨true, true⟩ = .handelsgericht ∧
      handelsgericht .z7 ⟨2026, 1, 1⟩ 1500000 ⟨true, true⟩ = .bezirksgerichtFuerHandelssachen ∧
      handelsgericht .z7 ⟨2026, 1, 1⟩ 1500000 ⟨false, false⟩ = .nichtNach51und52 ∧
      handelsgericht .z7 ⟨2026, 1, 1⟩ 1500001 ⟨false, false⟩ = .handelssenatDesLandesgerichts ∧
      handelsgericht (.z10Wettbewerb false) ⟨2026, 1, 1⟩ 1 ⟨true, true⟩ = .handelsgericht ∧
      handelsgericht .keiner ⟨2026, 1, 1⟩ 2000000 ⟨true, true⟩ = .nichtNach51und52 := by decide

/-- Die Grenze nach dem Klagetag: bis 2012 10 000 Euro, danach 15 000; vor 2007 nicht gerechnet. -/
theorem jn51_grenze_nach_klagetag :
    grenze ⟨2006, 12, 31⟩ = none ∧ grenze ⟨2007, 1, 1⟩ = some 1000000 ∧ grenze ⟨2012, 12, 31⟩ = some 1000000 ∧
      grenze ⟨2013, 1, 1⟩ = some 1500000 ∧ handelsgericht .z5 ⟨2012, 1, 1⟩ 1000001 ⟨true, true⟩ = .handelsgericht ∧
      handelsgericht .z5 ⟨2013, 1, 1⟩ 1000001 ⟨true, true⟩ = .bezirksgerichtFuerHandelssachen ∧
      handelsgericht .z5 ⟨2000, 1, 1⟩ 1000001 ⟨true, true⟩ = .offen := by decide

/-- Handelsbezirksgericht heißt auch nach §§ 49, 50 sachlich Bezirksgericht: beide Grenzen sind dieselbe. -/
theorem jn52_gleiche_grenze (wert : Nat) (h : wert ≤ AustrianLawLean.JN.Zustaendigkeit.grenzeBezirksgericht) :
    handelsgericht .z7 ⟨2026, 1, 1⟩ wert ⟨true, true⟩ = .bezirksgerichtFuerHandelssachen ∧
      AustrianLawLean.JN.Zustaendigkeit.sachlichZustaendig none false wert = .bezirksgericht := by
  have h' : wert ≤ 1500000 := h
  have g : grenze ⟨2026, 1, 1⟩ = some 1500000 := by decide
  constructor
  · simp [handelsgericht, g, vorParagraph53, erfuellt, wertunabhaengig, Nat.not_lt.mpr h']
  · simp [AustrianLawLean.JN.Zustaendigkeit.sachlichZustaendig, h]

/-- § 53 geht §§ 51 und 52 vor: Ein verletztes gewerbliches Schutzrecht führt ab 2014 nach Wien, gleich welcher Wert, Ort und welche andere
    Vorschrift. -/
theorem jn53_vor_51 (andere : Bool) (wert : Nat) (ort : Ortslage) :
    handelsgericht (.z9 andere true) ⟨2026, 1, 1⟩ wert ort = .handelsgerichtWienAusschliesslich := by
  have g : grenze ⟨2026, 1, 1⟩ = some 1500000 := by decide
  have s : schutzrechtsgericht ⟨2026, 1, 1⟩ true = .handelsgerichtWienAusschliesslich := by decide
  simp [handelsgericht, g, vorParagraph53, s]

/-- Vor 2014 bleibt es bei §§ 51 und 52; ohne Verletzung auch danach. -/
theorem jn53_grenzen :
    handelsgericht (.z9 false true) ⟨2013, 1, 1⟩ 1 ⟨true, true⟩ = .handelsgericht ∧
      handelsgericht (.z9 false false) ⟨2026, 1, 1⟩ 1 ⟨true, true⟩ = .handelsgericht ∧
      handelsgericht (.z9 false false) ⟨2026, 1, 1⟩ 1 ⟨false, false⟩ = .handelssenatDesLandesgerichts := by decide

/-- § 53 gilt ab 2014, auch für die einstweilige Verfügung. -/
theorem jn53_schutzrechte :
    schutzrechtsgericht ⟨2013, 12, 31⟩ true = .nochNichtInKraft ∧
      schutzrechtsgericht ⟨2014, 1, 1⟩ true = .handelsgerichtWienAusschliesslich ∧
      schutzrechtsgericht ⟨2026, 1, 1⟩ false = .keineSchutzrechtsverletzung ∧
      einstweiligeVerfuegungBeimHandelsgerichtWien ⟨2026, 1, 1⟩ true = true ∧
      einstweiligeVerfuegungBeimHandelsgerichtWien ⟨2013, 1, 1⟩ true = false := by decide

end AustrianLawLean.JN.Handelssachen
