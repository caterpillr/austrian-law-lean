import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MRG.Uebergang1997

/-!
# Heizkosten: Zeitliches Regime, Übergangs- und Schlussbestimmungen (§§ 26 bis 30, Art. 9, 10, 32 HeizKG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, HeizKG (Gesetzesnummer `10007277`): § 26 (`NOR12078898`), § 27 (`NOR12078899`), § 28 (`NOR12078900`), § 29 (`NOR40251315`), § 29a (`NOR40234289`), § 30 (`NOR40234287`), Art. 9 (`NOR12160920`), Art. 10 § 2 (`NOR40048044`), Art. 32 (`NOR12160917`). Kundmachungstage aus den Inkrafttretensdaten im RIS: BGBl. I Nr. 101/2021 (in Kraft seit 5. Juni 2021), BGBl. I Nr. 22/2023 (in Kraft seit 23. März 2023).

Zitate:
* **§ 26 HeizKG:**

* **§ 27 HeizKG:**

* **§ 28 HeizKG:**

* **§ 29 HeizKG:**
  * § 29 Abs 1: „Dieses Bundesgesetz tritt mit Ausnahme des § 26, der mit 30. Dezember 1992 in Kraft tritt, und des § 27 Z 2, dessen Inkrafttreten sich nach seiner Z 3 richtet, mit 1. Oktober 1992 in Kraft.“
  * § 29 Abs 1a: „§ 2 Z 5 und 6, § 4 Abs. 2, § 6 Abs. 2, § 25 Abs. 3 zweiter Satz und § 29 Abs. 8 in der Fassung des Bundesgesetzes BGBl. Nr. 800/1993 treten mit 1. Jänner 1994 in Kraft.“
  * § 29 Abs 1b: „§ 20 in der Fassung des Bundesgesetzes BGBl. I Nr. 136/2001 tritt mit 1. Jänner 2002 in Kraft.“
  * § 29 Abs 1c: „§ 2 Z 5 und Z 6 in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2002 sind erst auf jene Abrechnungsperioden anzuwenden, die nach dem 30. Juni 2002 beginnen.“
  * § 29 Abs 1d: „§ 11 Abs. 4 in der Fassung des Bundesgesetzes BGBl. I Nr. 35/2020 tritt mit dem der Kundmachung folgenden Tag in Kraft und mit 31. Dezember 2020 außer Kraft.“
  * § 29 Abs 1e Satz 1: „Titel, § 1, § 2 samt Überschrift, § 3 samt Überschrift, § 4 samt Überschrift, die Überschrift des II.“
  * § 29 Abs 1e Satz 2: „Abschnitts, § 5 samt Überschrift, § 6, § 7 Abs. 1, § 8, § 9 samt Überschrift, § 10 samt Überschrift, § 11, § 12 samt Überschrift, § 13 samt Überschrift, § 14 samt Überschrift, § 15, § 16 samt Überschrift, § 17 samt Überschrift, § 18 samt Überschrift, § 19, § 20, § 21, § 22, § 23, § 24, § 24a, § 24b samt Überschrift, § 25 mit der Maßgabe, dass die Bestimmung in dieser Fassung nicht auf bereits anhängige gerichtliche Verfahren anwendbar ist, § 29, § 29a samt Überschrift und § 30 in der Fassung des Bundesgesetzes BGBl. I Nr. 101/2021 treten mit Ablauf des Tages der Kundmachung in Kraft.“
  * § 29 Abs 1f: „§ 18 Abs. 1 Z 6 und Abs. 1a in der Fassung des Bundesgesetzes BGBl. I Nr. 22/2023 treten mit Ablauf des Tages der Kundmachung in Kraft.“
  * § 29 Abs 2: „Auf die Heiz- und Warmwasserkosten, die einer Abrechnungsperiode zugeordnet werden (§ 17), die vor dem 1. Oktober 1992 begonnen hat, findet dieses Bundesgesetz nur Anwendung, wenn die folgenden Absätze dies anordnen.“
  * § 29 Abs 3 Satz 1: „Für Abrechnungsperioden, die vor dem 1. Jänner 1994 enden, gelten die in der letzten vor dem 1. Jänner 1993 gelegten Abrechnung angewendeten Aufteilungsgrundsätze als im Sinn des § 13 Abs. 1 vereinbart; gerichtliche Entscheidungen über die Aufteilungsgrundsätze werden aber hievon nicht berührt.“
  * § 29 Abs 3 Satz 2: „Anmerkungen nach § 19 Abs. 3 WEG 1975 bleiben so lange wirksam.“
  * § 29 Abs 4 Satz 1: „Mangels einstimmiger anderer Vereinbarung nach § 13 Abs. 1 Z 3 ist für Abrechnungsperioden, die nach dem 31. Dezember 1993 enden, jener Teil der Energiekosten, der nicht nach Verbrauchsanteilen zu tragen ist, nach den versorgbaren Nutzflächen aufzuteilen.“
  * § 29 Abs 4 Satz 2: „Ebenso sind die sonstigen Kosten des Betriebs nach den versorgbaren Nutzflächen aufzuteilen.“
  * § 29 Abs 5: „Entspricht einer der bei der letzten Abrechnung vor dem 1. Jänner 1993 angewendeten Aufteilungsschlüssel den in § 9 Abs. 2 und § 10 genannten Hundertsätzen nicht, so hat das Gericht mangels einstimmiger Anpassung der Aufteilungsschlüssel auf Antrag auszusprechen, daß ab der Abrechnungsperiode, in der der Antrag gestellt wurde, die im § 13 Abs. 3 genannten Aufteilungsschlüssel anzuwenden sind.“
  * § 29 Abs 6: „§ 5 Abs. 2 und 3 gilt auch dann, wenn der Schlüssel für die Aufteilung der Versorgungskosten für Heizung und Warmwasser noch vor dem 1. Oktober 1992 vereinbart, festgesetzt oder auf Grund anderer Umstände angewendet wurde.“
  * § 29 Abs 7 Satz 1: „Hatte die letzte Abrechnung der Versorgungskosten für die Aufteilung der Energiekosten zu erfolgen:“
  * § 29 Abs 7 Z 1: „vor dem 1. Oktober 1992 nicht unter Anwendung des § 14 Abs. 1 zweiter Satz WGG oder“
  * § 29 Abs 7 Z 2: „vor dem 31. Dezember 1992 nicht unter Anwendung des § 19 Abs. 1 Z 1 zweiter Halbsatz WEG 1975 oder“
  * § 29 Abs 7 Z 3: „vor dem 1. Oktober 1992 nicht unter Anwendung des § 24 Abs. 1 MRG,“
  * § 29 Abs 7 Schlussteil: „so gelten – frühestens mit Wirkung ab 1. Jänner 1994 – die Bestimmungen dieses Bundesgesetzes nur dann, wenn alle Abnehmer mit dem Abgeber dies schriftlich vereinbaren.“
  * § 29 Abs 8: „Im Falle einer Versorgung nach § 4 Abs. 2 sind die Bestimmungen dieses Bundesgesetzes – auch ohne Vorliegen der Voraussetzungen des Abs. 7 – nach Maßgabe der Abs. 3 und 4 anzuwenden.“
  * § 29 Abs 9: „Einwendungen gegen eine vor dem 1. Jänner 1993 gelegte Abrechnung, die nicht die Richtigkeit und Vollständigkeit der Abrechnung betreffen, können nur auf Gründe gestützt werden, die auch nach diesem Bundesgesetz einen Einwendungsgrund darstellen.“
  * § 29 Abs 10: „Auf die Versorgungskosten, die einer Abrechnungsperiode zugeordnet werden, die vor dem 31. Dezember 2021begonnen hat, findet dieses Bundesgesetz insoweit Anwendung, als die letzten angewendeten Aufteilungsgrundsätze als gemäß § 13 Abs. 1 als vereinbart gelten.“
* **§ 29a HeizKG:**
  * § 29a Satz 1: „Soweit sich die in diesem Bundesgesetz verwendeten Bezeichnungen auf natürliche Personen beziehen, gilt die gewählte Form für alle Geschlechter.“
  * § 29a Satz 2: „Bei der Anwendung dieser Bezeichnungen auf bestimmte natürliche Personen ist die jeweils geschlechtsspezifische Form zu verwenden.“
* **§ 30 HeizKG:**
  * § 30: „Mit der Vollziehung dieses Bundesgesetzes – ausgenommen die §§ 26 bis 28 – ist die Bundesministerin für Digitalisierung und Wirtschaftsstandort im Einvernehmen mit der Bundesministerin für Justiz betraut.“

* **Art. 9 HeizKG (BGBl. I Nr. 147/1999):**
  * Art 9 Z 1: „Artikel I Z 24, 25, 34, 36 und 39, Artikel II Z 1 bis 9, Artikel III Z 5 lit. a, Z 6, 7, 8 lit. a und Z 9, Artikel V Z 1 sowie Artikel VI Z 3 und 6 treten mit 1. Jänner 2000 in Kraft.“
  * Art 9 Z 2: „Artikel VII und VIII treten mit 1. Jänner 1999 in Kraft.“
  * Art 9 Z 3 Satz 1: „Im übrigen treten die Bestimmungen dieses Bundesgesetzes mit 1. September 1999 in Kraft.“
  * Art 9 Z 3 Satz 2: „3a.-8.“
  * Art 9 Z 3 Satz 3: „(Am.: betrifft andere Rechtsvorschriften)“
  * Art 9 Z 9: „Auf am 1. September 1999 anhängige Verfahren gemäß § 25 Abs. 1 Z 1, 2 und 3 HeizKG ist § 24a HeizKG nicht anzuwenden.“
  * Art 9 Z 11: „Im übrigen sind die Bestimmungen dieses Bundesgesetzes ab dem jeweiligen Zeitpunkt ihres Inkrafttretens auch auf Verträge anzuwenden, die vor diesem Zeitpunkt geschlossen worden sind.“

* **Art. 10 § 2 HeizKG (BGBl. I Nr. 113/2003):**
  * Art 10 § 2 Abs 1: „Dieses Bundesgesetz ist - soweit im Folgenden nicht anderes bestimmt wird - auch auf Verfahren anzuwenden, die vor seinem In-Kraft-Treten anhängig geworden sind.“
  * Art 10 § 2 Abs 2: „bis (4)“

* **Art. 32 HeizKG (BGBl. I Nr. 140/1997):**
  * Art 32 Z 14: „Die Art. II Z 1 bis 3 (§§ 13, 14, 14a, 14b und 16 AußStrG), VI Z 9 lit. b und c (§ 49 Abs. 2 Z 1 und 1a JN), VII Z 34 und 36 bis 42 (§§ 500, 502, 505 bis 508a ZPO), 43 lit. b (§ 510 Abs. 3 dritter Satz ZPO) und 46 bis 48 (§§ 521a, 527 und 528 ZPO), VIII Z 5 (§ 371 EO), XII Z 1 bis 4 (§§ 125 bis 127 und 129 GBG 1955), XXI (§ 26 WEG 1975), XXII (§ 22 WGG), XXIV Z 2 (§ 37 MRG), XXVI Z 4 lit. a (§ 44 Abs. 1 ASGG - soweit sich dieser auf den § 508 ZPO bezieht), 5 bis 7 (§§ 45, 46 und 47 ASGG), XXVII Z 1 (§ 15 Abs. 3 UVG 1985) und XXIX (§ 25 HeizKG) sind anzuwenden, wenn das Datum der Entscheidung der zweiten Instanz nach dem 31. Dezember 1997 liegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, je § erste zehn Treffer: §§ 26, 27, 28, 29, 29a, 30 je 0 Treffer. Das heißt nur, dass unter diesen Normen nichts verzeichnet ist. Art. 9, Art. 10 § 2, Art. 32: nicht abgefragt (das RIS führt Rechtsprechung dazu allenfalls unter dem Änderungsgesetz). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen:**
* § 29 Abs 10 gegen Abs 1e: Abs 1e setzt die neue Fassung der §§ 1 bis 25 mit 5. Juni 2021 in Kraft, Abs 10 knüpft an den Beginn der Abrechnungsperiode vor dem 31. Dezember 2021 und lässt das Gesetz nur ‚insoweit‘ anwenden, als die letzten Aufteilungsgrundsätze als vereinbart gelten. Welches Recht für die Aufteilung einer Periode gilt, die vor dem 31. Dezember 2021 beginnt und nicht vor dem 5. Juni 2021 endet, lässt der Text offen (`aufteilungsrecht`).
* § 29 Abs 2 ordnet für Perioden, die vor dem 1. Oktober 1992 begonnen haben, die Anwendung nur an, soweit Abs 3 ff
  das sagen; die Regime `abrechnungsrecht` und `aufteilungsrecht` sind dort `offen`.
* § 29 Abs 2 spricht von Perioden, die vor dem 1. Oktober 1992 begonnen haben, Abs 3 und 4 von Perioden, die vor oder nach dem 31. Dezember 1993 enden, ohne den Beginn zu nennen. Das Modell wendet Abs 3 und 4 nach dem Periodenende an und behauptet darüber hinaus nichts.
* § 29 Abs 7: ‚frühestens mit Wirkung ab 1. Jänner 1994‘ sagt nicht, ob eine Periode, die 1993 beginnt und 1994 endet, erfasst ist.

## Befunde

* **Eine Quelle für das Zeitregime (`periodenlage_beispiele`):** Beginn und Ende der Abrechnungsperiode entscheiden, welches Recht gilt; die anderen Module des HeizKG fragen diese Funktion.
* **§ 29 Abs 8 (`abs8_ohne_vereinbarung`):** Bei Versorgung nach § 4 Abs 2 braucht es ab 1994 die schriftliche Vereinbarung aller nicht.
* **Ein Satz je Periode (`periodensatz_beispiele`):** Ist offen, welche Fassung gilt, gibt es nur ein Ergebnis, wenn alte und neue Regel dasselbe liefern.
* **Alte Verträge (`altvertrag_unerheblich`):** Ob der Vertrag vor dem Inkrafttreten geschlossen wurde, ist unerheblich.

**Annahmen:** (1) Als Kundmachungstag gilt der Tag vor dem Inkrafttretensdatum des RIS (BGBl. I Nr. 101/2021: 4. Juni 2021, BGBl. I Nr. 22/2023: 22. März 2023). (2) Für das Verfahrensrecht der Abrechnung (§§ 16 bis 23) gilt die geltende Fassung für Perioden, die am oder nach dem 5. Juni 2021 beginnen; für Perioden, die vorher beginnen und nachher enden, sagt das Gesetz nichts, für Perioden, die vorher enden, gilt die Vorfassung. (3) ‚Mangels einstimmiger anderer Vereinbarung‘ in § 29 Abs 4 gilt auch für die sonstigen Kosten (Satz 2: ‚Ebenso‘).

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach der Behebung der Review-Befunde): geänderte Definitionen 57 gültige Mutanten, alle getötet (`art32Anwendung` ohne gültigen Mutanten).

## Nicht modelliert

* @nicht-modelliert p26/t1: RIS-Vermerk, dass § 26 das Wohnungseigentumsgesetz 1975 änderte; keine eigene Regel des HeizKG.
* @nicht-modelliert p27/t1: RIS-Vermerk, dass § 27 das Wohnungsgemeinnützigkeitsgesetz änderte; keine eigene Regel des HeizKG.
* @nicht-modelliert p28/t1: RIS-Vermerk, dass § 28 das Mietrechtsgesetz änderte; keine eigene Regel des HeizKG.
* @nicht-modelliert p29/abs3/satz2: Anmerkungen nach dem aufgehobenen WEG 1975 im Grundbuch; das Grundbuch ist nicht modelliert.
* @nicht-modelliert p29/abs6: Die Erstreckung auf alte Schlüssel rechnet `HeizKG.Aufteilung` mit dem Ausspruch des Gerichts (Satz `verbrauchsprozent_ausspruch`).
* @nicht-modelliert p29a/t1/satz1-2: Sprachliche Gleichbehandlung, keine Rechtsfolge.
* @nicht-modelliert p30/t1: Vollziehungsklausel, Zuständigkeit der Bundesministerinnen ohne prüfbare Voraussetzung.
* @nicht-modelliert art9/z1: Inkrafttreten von Artikeln des Änderungsgesetzes BGBl. I Nr. 147/1999; welcher davon das HeizKG ändert, steht im Dokument nicht.
* @nicht-modelliert art9/z2: Inkrafttreten der Artikel VII und VIII; welche Bestimmungen sie ändern, steht im Dokument nicht.
* @nicht-modelliert art9/z3/satz1-3: Inkrafttreten der übrigen Bestimmungen des Änderungsgesetzes und RIS-Vermerk zu anderen Rechtsvorschriften.
* @nicht-modelliert art9/z10: RIS-Vermerk, betrifft das Kleingartengesetz.
* @nicht-modelliert art10p2/abs1: Übergang für das Änderungsgesetz BGBl. I Nr. 113/2003; das Dokument nennt keine Bestimmung des HeizKG.
* @nicht-modelliert art10p2/abs2: RIS-Vermerk, betrifft andere Rechtsvorschriften.
* @nicht-modelliert art32/z1-13: RIS-Vermerke zu Inkrafttreten, Außerkrafttreten und Übergangsrecht anderer Artikel.
* @nicht-modelliert art32/z15-20: RIS-Vermerke zum Übergangsrecht anderer Artikel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26 bis 30, Art. 9, 10, 32 HeizKG (zeitliches Regime) | `periodenlage_beispiele`, `inkraft_beispiele`, `periodensatz_beispiele`, `abs7_beispiele`, `abs8_ohne_vereinbarung`

namespace AustrianLawLean.HeizKG.Uebergang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ABGB.UebergangAnknuepfung (Anwendung)

/-! ## Stichtage -/

/-- § 29 Abs 1: Urfassung. -/
def inkraft1992 : Datum := ⟨1992, 10, 1⟩

/-- § 29 Abs 1e: Mit Ablauf des Kundmachungstages von BGBl. I Nr. 101/2021 (4. Juni 2021) gilt die neue Fassung,
    also am 5. Juni 2021. -/
def inkrafttreten2021 : Datum := ⟨2021, 6, 5⟩

/-- § 29 Abs 1f: am Tag nach der Kundmachung von BGBl. I Nr. 22/2023. -/
def inkrafttreten2023 : Datum := ⟨2023, 3, 23⟩

/-- § 29 Abs 10: Perioden, die vor diesem Tag begonnen haben, unterliegen den letzten Aufteilungsgrundsätzen. -/
def neuAb : Datum := ⟨2021, 12, 31⟩

/-- § 29 Abs 10: die Periode hat am oder nach dem 31. Dezember 2021 begonnen. -/
def neuePeriode (beginn : Datum) : Bool := Datum.le neuAb beginn

/-- § 29 Abs 1c: § 2 Z 5 und 6 gelten erst für Perioden, die nach dem 30. Juni 2002 beginnen.

    @key p29/abs1c -/
def periodeNachJuni2002 (beginn : Datum) : Bool := Datum.lt ⟨2002, 6, 30⟩ beginn

/-- § 29 Abs 1d: § 11 Abs 4 (COVID) tritt am Tag nach der Kundmachung von BGBl. I Nr. 35/2020 (5. Mai 2020)
    in Kraft. -/
def pandemieVon : Datum := ⟨2020, 5, 6⟩

/-- § 29 Abs 1d: … und mit 31. Dezember 2020 außer Kraft.

    @key p29/abs1d -/
def pandemieBis : Datum := ⟨2020, 12, 31⟩

/-- Liegt das Periodenende in der Geltungszeit des § 11 Abs 4? -/
def pandemiezeit (periodenEnde : Datum) : Bool := Datum.le pandemieVon periodenEnde && Datum.le periodenEnde pandemieBis

/-! ## Inkrafttreten (§ 29 Abs 1 bis 1f) -/

/-- Die in § 29 Abs 1 bis 1f genannten Stände des Gesetzes. -/
inductive Aenderung where
  /-- Die Stammfassung (ohne § 26 und § 27 Z 2). -/
  | stammfassung
  /-- § 26 (Änderung des WEG 1975). -/
  | paragraf26
  /-- § 27 Z 2: Inkrafttreten nach dessen Z 3, das hier nicht steht. -/
  | paragraf27z2
  /-- § 2 Z 5 und 6, § 4 Abs 2, § 6 Abs 2, § 25 Abs 3 Satz 2, § 29 Abs 8 i. d. F. BGBl. Nr. 800/1993. -/
  | fassung1993
  /-- § 20 i. d. F. BGBl. I Nr. 136/2001. -/
  | fassung2001
  /-- § 11 Abs 4 i. d. F. BGBl. I Nr. 35/2020. -/
  | covid2020
  /-- BGBl. I Nr. 101/2021. -/
  | fassung2021
  /-- § 18 Abs 1 Z 6 und Abs 1a i. d. F. BGBl. I Nr. 22/2023. -/
  | fassung2023
  deriving DecidableEq, Repr

/-- § 29 Abs 1 bis 1f: ab wann ein Stand gilt; für § 27 Z 2 sagt das hier gelesene Gesetz es nicht.

    @key p29/abs1, p29/abs1a, p29/abs1b, p29/abs1e/satz1-2, p29/abs1f -/
def inKraftAb : Aenderung → Option Datum
  | .stammfassung => some inkraft1992
  | .paragraf26 => some ⟨1992, 12, 30⟩
  | .paragraf27z2 => none
  | .fassung1993 => some ⟨1994, 1, 1⟩
  | .fassung2001 => some ⟨2002, 1, 1⟩
  | .covid2020 => some pandemieVon
  | .fassung2021 => some inkrafttreten2021
  | .fassung2023 => some inkrafttreten2023

/-- Die Tage, beidseitig. -/
theorem inkraft_beispiele :
    inKraftAb .stammfassung = some ⟨1992, 10, 1⟩ ∧ inKraftAb .paragraf26 = some ⟨1992, 12, 30⟩ ∧
    inKraftAb .paragraf27z2 = none ∧ inKraftAb .fassung1993 = some ⟨1994, 1, 1⟩ ∧
    inKraftAb .fassung2001 = some ⟨2002, 1, 1⟩ ∧ inKraftAb .covid2020 = some ⟨2020, 5, 6⟩ ∧
    inKraftAb .fassung2021 = some ⟨2021, 6, 5⟩ ∧ inKraftAb .fassung2023 = some ⟨2023, 3, 23⟩ ∧
    pandemiezeit ⟨2020, 5, 5⟩ = false ∧ pandemiezeit ⟨2020, 5, 6⟩ = true ∧
    pandemiezeit ⟨2020, 12, 31⟩ = true ∧ pandemiezeit ⟨2021, 1, 1⟩ = false ∧
    periodeNachJuni2002 ⟨2002, 6, 30⟩ = false ∧ periodeNachJuni2002 ⟨2002, 7, 1⟩ = true ∧
    neuePeriode ⟨2021, 12, 30⟩ = false ∧ neuePeriode ⟨2021, 12, 31⟩ = true := by decide

/-! ## Das zeitliche Regime einer Abrechnungsperiode -/

/-- Wo eine Abrechnungsperiode zeitlich liegt. -/
inductive Periodenlage where
  /-- Beginn ab 31. Dezember 2021: geltendes Recht ohne Vorbehalt. -/
  | neu
  /-- Beginn ab 5. Juni 2021, vor dem 31. Dezember 2021: neue Abrechnungsregeln, Aufteilungsgrundsätze nach Abs 10. -/
  | zwischen
  /-- Beginn vor, Ende ab dem 5. Juni 2021: nicht ausdrücklich geregelt. -/
  | uebergreifend
  /-- Ende vor dem 5. Juni 2021. -/
  | vorher
  /-- Beginn vor dem 1. Oktober 1992 und Ende vor dem 5. Juni 2021 (§ 29 Abs 2). -/
  | altfall
  deriving DecidableEq, Repr

/-- § 29 Abs 1e, 2 und 10: die Lage aus Beginn und Ende der Periode.

    @key p29/abs2 -/
def periodenlage (beginn ende : Datum) : Periodenlage :=
  if neuePeriode beginn then .neu
  else if Datum.le inkrafttreten2021 beginn then .zwischen
  else if Datum.le inkrafttreten2021 ende then .uebergreifend
  else if Datum.lt beginn inkraft1992 then .altfall
  else .vorher

/-- Grenztage beidseitig. -/
theorem periodenlage_beispiele :
    periodenlage ⟨2021, 12, 31⟩ ⟨2022, 12, 30⟩ = .neu ∧ periodenlage ⟨2021, 12, 30⟩ ⟨2022, 12, 29⟩ = .zwischen ∧
    periodenlage ⟨2021, 6, 5⟩ ⟨2022, 6, 4⟩ = .zwischen ∧ periodenlage ⟨2021, 6, 4⟩ ⟨2022, 6, 3⟩ = .uebergreifend ∧
    periodenlage ⟨2020, 6, 6⟩ ⟨2021, 6, 5⟩ = .uebergreifend ∧ periodenlage ⟨2020, 6, 5⟩ ⟨2021, 6, 4⟩ = .vorher ∧
    periodenlage ⟨1992, 10, 1⟩ ⟨1993, 9, 30⟩ = .vorher ∧ periodenlage ⟨1992, 9, 30⟩ ⟨1993, 9, 29⟩ = .altfall := by
  decide

/-- Welche Fassung einer Regel gilt. -/
inductive Recht where
  | geltend
  | vorfassung
  /-- Das Gesetz sagt nicht, welche Fassung gilt. -/
  | offen
  deriving DecidableEq, Repr

/-- Abrechnungsregeln (§§ 16 bis 23): geltend ab Periodenbeginn 5. Juni 2021 (Annahme 2). -/
def abrechnungsrecht (beginn ende : Datum) : Recht :=
  match periodenlage beginn ende with
  | .neu => .geltend
  | .zwischen => .geltend
  | .uebergreifend => .offen
  | .vorher => .vorfassung
  | .altfall => .offen

/-- Aufteilungsregeln (§§ 9, 10) nach Abs 10: geltend erst ab Periodenbeginn 31. Dezember 2021. Für Perioden, die
    vor dem 1. Oktober 1992 begonnen haben, gilt das Gesetz nach Abs 2 nur, soweit Abs 3 ff das anordnen: `offen`.

    @key p29/abs10 -/
def aufteilungsrecht (beginn ende : Datum) : Recht :=
  match periodenlage beginn ende with
  | .neu => .geltend
  | .zwischen => .offen
  | .uebergreifend => .offen
  | .vorher => .vorfassung
  | .altfall => .offen

/-- Die beiden Regime gehen nur zwischen 5. Juni und 30. Dezember 2021 auseinander; vor dem 1. Oktober 1992 begonnene
    Perioden sind in beiden offen (§ 29 Abs 2). -/
theorem regime_beispiele :
    abrechnungsrecht ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩ = .geltend ∧ aufteilungsrecht ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩ = .geltend ∧
    abrechnungsrecht ⟨2021, 7, 1⟩ ⟨2022, 6, 30⟩ = .geltend ∧ aufteilungsrecht ⟨2021, 7, 1⟩ ⟨2022, 6, 30⟩ = .offen ∧
    abrechnungsrecht ⟨2021, 1, 1⟩ ⟨2021, 12, 31⟩ = .offen ∧ aufteilungsrecht ⟨2021, 1, 1⟩ ⟨2021, 12, 31⟩ = .offen ∧
    abrechnungsrecht ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ = .vorfassung ∧ aufteilungsrecht ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ = .vorfassung ∧
    abrechnungsrecht ⟨1992, 1, 1⟩ ⟨1992, 12, 31⟩ = .offen ∧ aufteilungsrecht ⟨1992, 1, 1⟩ ⟨1992, 12, 31⟩ = .offen := by
  decide

/-! ## Altfälle (§ 29 Abs 3 bis 9) -/

/-- § 29 Abs 3 Satz 1: Für Perioden, die vor dem 1. Jänner 1994 enden, gelten die Aufteilungsgrundsätze der letzten
    vor 1993 gelegten Abrechnung als vereinbart (Verbrauchsanteil in vH); gerichtliche Entscheidungen über die
    Grundsätze bleiben unberührt und gehen vor. Für spätere Perioden sagt Abs 3 nichts.

    @key p29/abs3/satz1 -/
def altGrundsatz (periodenEnde : Datum) (gerichtlich letzteVor1993 : Option Nat) : Option Nat :=
  if Datum.lt periodenEnde ⟨1994, 1, 1⟩ then gerichtlich.or letzteVor1993 else none

/-- Beidseitig am Stichtag; das Gericht geht vor. -/
theorem altgrundsatz_beispiele :
    altGrundsatz ⟨1993, 12, 31⟩ none (some 60) = some 60 ∧ altGrundsatz ⟨1994, 1, 1⟩ none (some 60) = none ∧
    altGrundsatz ⟨1993, 6, 30⟩ (some 70) (some 60) = some 70 ∧ altGrundsatz ⟨1993, 6, 30⟩ none none = none := by decide

/-- Die Aufteilungsgrundsätze (ein Prozentsatz), die für ältere Perioden in Betracht kommen. `none`: unbekannt. -/
structure Grundsaetze where
  /-- § 29 Abs 10: die zuletzt angewendeten Grundsätze. -/
  letzte : Option Nat
  /-- § 29 Abs 3: die in der letzten vor dem 1. Jänner 1993 gelegten Abrechnung angewendeten. -/
  letzteVor1993 : Option Nat
  /-- § 29 Abs 3: eine gerichtliche Entscheidung über die Grundsätze. -/
  gerichtlich : Option Nat
  deriving DecidableEq, Repr

/-- § 29 Abs 3 und 10: der alte Satz für eine Periode: vor 1994 endend `altGrundsatz`, sonst die letzten Grundsätze. -/
def alterSatz (periodenEnde : Datum) (g : Grundsaetze) : Option Nat :=
  if Datum.lt periodenEnde ⟨1994, 1, 1⟩ then altGrundsatz periodenEnde g.gerichtlich g.letzteVor1993 else g.letzte

/-- Die eine Quelle für den Satz einer Periode (§ 29 Abs 2, 3, 10): `neu` ist der Satz nach der geltenden Fassung.
    Ist offen, welche Fassung gilt (Beginn vor dem 31. Dezember 2021, Ende ab dem 5. Juni 2021), gibt es nur dann ein
    Ergebnis, wenn alte und neue Regel denselben Satz ergeben. Vor dem 1. Oktober 1992 begonnene Perioden (Abs 2)
    folgen den Absätzen 3 und 10, die das anordnen.

    @key p29/abs10 -/
def periodenSatz (periodenBeginn periodenEnde : Datum) (g : Grundsaetze) (neu : Nat) : Option Nat :=
  match aufteilungsrecht periodenBeginn periodenEnde with
  | .geltend => some neu
  | .vorfassung => alterSatz periodenEnde g
  | .offen =>
    if periodenlage periodenBeginn periodenEnde = .altfall then alterSatz periodenEnde g
    else if alterSatz periodenEnde g = some neu then some neu else none

/-- Neu, alt (Abs 10 und Abs 3), Altfall und offene Periode (gleiches und verschiedenes Ergebnis). -/
theorem periodensatz_beispiele :
    periodenSatz ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨some 60, none, none⟩ 70 = some 70 ∧
    periodenSatz ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ ⟨some 60, some 50, none⟩ 70 = some 60 ∧
    periodenSatz ⟨1993, 1, 1⟩ ⟨1993, 12, 31⟩ ⟨some 60, some 50, none⟩ 70 = some 50 ∧
    periodenSatz ⟨1993, 1, 1⟩ ⟨1993, 12, 31⟩ ⟨some 60, some 50, some 65⟩ 70 = some 65 ∧
    periodenSatz ⟨1992, 1, 1⟩ ⟨1992, 12, 31⟩ ⟨none, some 50, none⟩ 70 = some 50 ∧
    periodenSatz ⟨1994, 1, 1⟩ ⟨1994, 12, 31⟩ ⟨some 60, some 50, none⟩ 70 = some 60 ∧
    periodenSatz ⟨1993, 1, 2⟩ ⟨1994, 1, 1⟩ ⟨some 60, some 50, none⟩ 70 = some 60 ∧
    periodenSatz ⟨2021, 7, 1⟩ ⟨2022, 6, 30⟩ ⟨some 70, none, none⟩ 70 = some 70 ∧
    periodenSatz ⟨2021, 7, 1⟩ ⟨2022, 6, 30⟩ ⟨some 60, none, none⟩ 70 = none ∧
    periodenSatz ⟨2021, 1, 1⟩ ⟨2021, 12, 31⟩ ⟨none, none, none⟩ 70 = none := by decide

/-- § 29 Abs 4: Bei Perioden, die nach dem 31. Dezember 1993 enden, ist mangels einstimmiger anderer Vereinbarung
    der nicht verbrauchsabhängige Teil der Energiekosten (und ebenso der sonstigen Kosten) nach der versorgbaren
    Nutzfläche aufzuteilen. `none`: Abs 4 ordnet nichts an.

    @key p29/abs4/satz1-2 -/
def restNachNutzflaeche (periodenEnde : Datum) (einstimmigAndereVereinbarung : Bool) : Option Bool :=
  if Datum.lt ⟨1993, 12, 31⟩ periodenEnde then
    if einstimmigAndereVereinbarung then none else some true
  else none

/-- 31. Dezember 1993 noch nicht, 1. Jänner 1994 schon. -/
theorem rest_beispiele :
    restNachNutzflaeche ⟨1993, 12, 31⟩ false = none ∧ restNachNutzflaeche ⟨1994, 1, 1⟩ false = some true ∧
    restNachNutzflaeche ⟨1994, 1, 1⟩ true = none := by decide

/-- § 29 Abs 5: Passt ein Schlüssel der letzten Abrechnung vor 1993 nicht zu den Sätzen des § 9 Abs 2 und § 10 und
    wird er nicht einstimmig angepasst, spricht das Gericht auf Antrag aus, dass ab der Periode der Antragstellung die
    Schlüssel des § 13 Abs 3 gelten. `true`: das Gericht hat den Ausspruch zu treffen.

    @key p29/abs5 -/
def schluesselAusspruch (entspricht einstimmigAngepasst antrag : Bool) : Bool := !entspricht && !einstimmigAngepasst && antrag

/-- Der Ausspruch wirkt ab der Periode, in der der Antrag gestellt wurde (ihr Beginn und jeder spätere). -/
def abAntragsperiode (antragsPeriodeBeginn periodenBeginn : Datum) : Bool := Datum.le antragsPeriodeBeginn periodenBeginn

/-- Nur Antrag, unpassender Schlüssel und keine Anpassung führen zum Ausspruch; frühere Perioden bleiben. -/
theorem abs5_beispiele :
    schluesselAusspruch false false true = true ∧ schluesselAusspruch true false true = false ∧
    schluesselAusspruch false true true = false ∧ schluesselAusspruch false false false = false ∧
    abAntragsperiode ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = true ∧ abAntragsperiode ⟨2000, 1, 1⟩ ⟨1999, 1, 1⟩ = false ∧
    abAntragsperiode ⟨2000, 1, 1⟩ ⟨2001, 1, 1⟩ = true := by decide

/-- § 29 Abs 7 und 8: Hatte die letzte Abrechnung der Energiekosten nicht unter Anwendung von § 14 Abs 1 Satz 2 WGG
    (vor 1. Oktober 1992), § 19 Abs 1 Z 1 WEG 1975 (vor 31. Dezember 1992) oder § 24 Abs 1 MRG (vor 1. Oktober 1992)
    zu erfolgen, gilt das Gesetz nur bei schriftlicher Vereinbarung aller Abnehmer mit dem Abgeber und frühestens ab
    1. Jänner 1994. Bei Versorgung nach § 4 Abs 2 braucht es das nicht (Abs 8, in Kraft seit 1. Jänner 1994, Abs 1a);
    für früher begonnene Perioden ist die Antwort dort `offen`. `none`: Abs 7 sagt nichts.

    @key p29/abs7/satz1, p29/abs7/z1-3, p29/abs7/s1, p29/abs8 -/
def geltungNachAbs7 (periodenBeginn periodenEnde : Datum) (ohneWGG ohneWEG ohneMRG alleSchriftlich versorgung4Abs2 : Bool) :
    Option Wertung :=
  if versorgung4Abs2 then
    some (if (inKraftAb .fassung1993).any (fun d => Datum.le d periodenBeginn) then .ja else .offen)
  else if (ohneWGG || ohneWEG || ohneMRG) = false then none
  else if alleSchriftlich = false then some .nein
  else if Datum.le ⟨1994, 1, 1⟩ periodenBeginn then some .ja
  else if Datum.lt periodenEnde ⟨1994, 1, 1⟩ then some .nein
  else some .offen

/-- Vereinbarung und Stichtag beidseitig, jede der drei Fallgruppen. -/
theorem abs7_beispiele :
    geltungNachAbs7 ⟨1994, 1, 1⟩ ⟨1994, 12, 31⟩ true false false true false = some .ja ∧
    geltungNachAbs7 ⟨1993, 1, 1⟩ ⟨1993, 12, 31⟩ false true false true false = some .nein ∧
    geltungNachAbs7 ⟨1993, 7, 1⟩ ⟨1994, 6, 30⟩ false false true true false = some .offen ∧
    geltungNachAbs7 ⟨1993, 1, 1⟩ ⟨1994, 1, 1⟩ false false true true false = some .offen ∧
    geltungNachAbs7 ⟨1994, 1, 1⟩ ⟨1994, 12, 31⟩ true true true false false = some .nein ∧
    geltungNachAbs7 ⟨1994, 1, 1⟩ ⟨1994, 12, 31⟩ false false false true false = none := by decide

/-- § 29 Abs 7: Eine Periode, die am 31. Dezember 1993 beginnt und 1994 endet, bleibt offen. -/
theorem abs7_vortag_offen :
    geltungNachAbs7 ⟨1993, 12, 31⟩ ⟨1994, 12, 30⟩ false false true true false = some .offen := by decide

/-- Versorgung nach § 4 Abs 2 ab dem 1. Jänner 1994: keine Vereinbarung nötig. -/
theorem abs8_ohne_vereinbarung (b e : Datum) (w x y v : Bool) (h : Datum.le ⟨1994, 1, 1⟩ b = true) :
    geltungNachAbs7 b e w x y v true = some .ja := by
  simp [geltungNachAbs7, inKraftAb, h]

/-- Abs 8 beidseitig am 1. Jänner 1994. -/
theorem abs8_stichtag :
    geltungNachAbs7 ⟨1994, 1, 1⟩ ⟨1994, 12, 31⟩ false false false false true = some .ja ∧
    geltungNachAbs7 ⟨1993, 12, 31⟩ ⟨1994, 12, 30⟩ false false false false true = some .offen := by decide

/-- Ausgang der Prüfung nach § 29 Abs 9. -/
inductive Altrecht9 where
  /-- Abs 9 erfasst den Fall nicht (Abrechnung ab 1993 oder Streit um Richtigkeit und Vollständigkeit). -/
  | nichtBetroffen
  /-- Der Grund ist nach diesem Gesetz kein Einwendungsgrund: ausgeschlossen. -/
  | ausgeschlossen
  /-- Abs 9 schließt nicht aus; ob die Einwendung durchgreift, sagt er nicht. -/
  | nichtAusgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 9: Gegen eine vor 1993 gelegte Abrechnung können Einwendungen, die nicht Richtigkeit und Vollständigkeit
    betreffen, nur auf Gründe gestützt werden, die auch nach diesem Gesetz Einwendungsgründe sind.

    @key p29/abs9 -/
def einwendungNachAbs9 (gelegt : Datum) (betrifftRichtigkeit : Bool) (grundNachHeizKG : Wertung) : Altrecht9 :=
  if Datum.lt gelegt ⟨1993, 1, 1⟩ = false then .nichtBetroffen
  else if betrifftRichtigkeit then .nichtBetroffen
  else match grundNachHeizKG with
    | .ja => .nichtAusgeschlossen
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- Beidseitig am 1. Jänner 1993, alle drei Wertungen. -/
theorem abs9_beispiele :
    einwendungNachAbs9 ⟨1992, 12, 31⟩ false .nein = .ausgeschlossen ∧
    einwendungNachAbs9 ⟨1992, 12, 31⟩ false .ja = .nichtAusgeschlossen ∧
    einwendungNachAbs9 ⟨1992, 12, 31⟩ false .offen = .offen ∧
    einwendungNachAbs9 ⟨1992, 12, 31⟩ true .nein = .nichtBetroffen ∧
    einwendungNachAbs9 ⟨1993, 1, 1⟩ false .nein = .nichtBetroffen := by decide

/-! ## Art. 9 und Art. 32 -/

/-- Art 9 Z 9: § 24a gilt nicht für am 1. September 1999 anhängige Verfahren nach § 25 Abs 1 Z 1 bis 3.

    @key art9/z9 -/
def zusatzheizungsRegelAnwendbar (amStichtagAnhaengig : Bool) (abs1Z : Nat) : Bool :=
  !(amStichtagAnhaengig && (abs1Z == 1 || abs1Z == 2 || abs1Z == 3))

/-- Z 1, 2, 3 ausgenommen, Z 4 nicht; ein neues Verfahren nie. -/
theorem art9_beispiele :
    zusatzheizungsRegelAnwendbar true 1 = false ∧ zusatzheizungsRegelAnwendbar true 2 = false ∧
    zusatzheizungsRegelAnwendbar true 3 = false ∧ zusatzheizungsRegelAnwendbar true 4 = true ∧
    zusatzheizungsRegelAnwendbar false 1 = true := by decide

/-- Art 9 Z 11: Die Bestimmungen gelten ab ihrem Inkrafttreten auch für früher geschlossene Verträge; der
    Vertragsschluss ändert also nichts (`altvertrag_unerheblich`).

    @key art9/z11 -/
def anwendbarAufVertrag (inkraft stichtag _vertragsschluss : Datum) : Bool := Datum.le inkraft stichtag

/-- Alter und neuer Vertrag werden gleich behandelt; vor dem Inkrafttreten gilt nichts. -/
theorem altvertrag_unerheblich (i s v w : Datum) : anwendbarAufVertrag i s v = anwendbarAufVertrag i s w := rfl

/-- Vor und ab dem Inkrafttreten. -/
theorem art9_vertrag_beispiele :
    anwendbarAufVertrag ⟨1999, 9, 1⟩ ⟨1999, 8, 31⟩ ⟨1990, 1, 1⟩ = false ∧
    anwendbarAufVertrag ⟨1999, 9, 1⟩ ⟨1999, 9, 1⟩ ⟨1990, 1, 1⟩ = true := by decide

/-- Art 32 Z 14: § 25 (in der Fassung des BGBl. I Nr. 140/1997) gilt, wenn die Entscheidung zweiter Instanz nach dem
    31. Dezember 1997 datiert; dieselbe Regel rechnet `MRG.Uebergang1997.bestimmungenAnzuwenden`. Sonst ordnet der Satz
    nichts an (`ungeregelt`).

    @key art32/z14 -/
def art32Anwendung (entscheidungZweiteInstanz : Datum) : Anwendung :=
  MRG.Uebergang1997.bestimmungenAnzuwenden entscheidungZweiteInstanz

/-- Beidseitig. -/
theorem art32_beispiele : art32Anwendung ⟨1997, 12, 31⟩ = .ungeregelt ∧ art32Anwendung ⟨1998, 1, 1⟩ = .neu := by decide

end AustrianLawLean.HeizKG.Uebergang
