import AustrianLawLean.Grundlagen.Datum

/-!
# Übergangsbestimmungen aus BGBl. Nr. 681/1991 (Art. 3 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, AlVG (Gesetzesnummer `10008407`): Art. 3 (`NOR12161262`).

Zitate:
* **Art. 3 AlVG (BGBl. Nr. 681/1991):**
  * Art 3 Abs 1: „Abweichend von § 51 Abs. 3 des Arbeitsmarktförderungsgesetzes sind die Verwaltungskosten der Landesarbeitsämter und Arbeitsämter für das Jahr 1992 zur Gänze aus Mitteln der Arbeitslosenversicherung zu bestreiten.“
  * Art 3 Abs 2: „Für das Jahr 1992 erhöht sich der gemäß § 60 Abs. 2 lit. b des Arbeitslosenversicherungsgesetzes 1977 zu leistende Beitrag des Ausgleichsfonds für Familienbeihilfen zum Gesamtaufwand (Barleistung einschließlich der hierauf entfallenden Krankenversicherungsbeiträge) für Karenzurlaubsgeld im zweiten Lebensjahr des Kindes auf 100 vH. Darunter ist der Gesamtaufwand für Karenzurlaubsgeld ab dem 309. Kalendertag ab Beginn der jeweiligen Karenzurlaubsgeldbezüge bis zum Ende des Leistungsbezuges, höchstens bis zur Vollendung des zweiten Lebensjahres des Kindes, bei Karenzurlaubsgeld bei Teilzeitbeschäftigung aber höchstens bis zur Vollendung des dritten Lebensjahres des Kindes, zu verstehen.“
  * Art 3 Abs 3 Satz 1: „Die bei den Landesarbeitsämtern und Arbeitsämtern beschäftigten Vertragsbediensteten des Bundes werden ab dem Zeitpunkt des Inkrafttretens dieses Bundesgesetzes als Arbeitnehmer des Fonds der Arbeitsmarktverwaltung (§ 64 AlVG) übernommen.“
  * Art 3 Abs 3 Satz 2: „Der Fonds der Arbeitsmarktverwaltung tritt in die Rechte und Pflichten des Bundes als Arbeitgeber der bisher bei den Landesarbeitsämtern und Arbeitsämtern beschäftigten Vertragsbediensteten ein.“
  * Art 3 Abs 3 Satz 3: „Bis zu einer Neuregelung gemäß § 64 Abs. 2 Z 2 AlVG gelten für die übernommenen Arbeitnehmer die bisher für sie maßgeblichen Bestimmungen des Dienst- und Besoldungsrechtes, insbesondere das Vertragsbedienstetengesetz, weiter.“
  * Art 3 Abs 3 Satz 4: „Ebenso gelten für die übernommenen Arbeitnehmer die Bestimmungen des Personalvertretungsrechtes bis 30. Juni 1993 weiter.“
  * Art 3 Abs 3 Satz 5: „Die vorstehenden Bestimmungen gelten weiters für neueintretende Bedienstete.“
  * Art 3 Abs 4: „Wenn bis zum 30. Juni 1993 keine Dienst-, Besoldungs- und Pensionsordnung (§ 64 Abs. 2 Z 2 AlVG) erlassen ist, werden die Arbeitnehmer des Fonds der Arbeitsmarktverwaltung ab 1. Juli 1993 Vertragsbedienstete des Bundes.“
  * Art 3 Abs 5: „Für das Jahr 1992 ist abweichend vom § 64 Abs. 2 Z 5 AlVG der Voranschlag des Fonds auf der Grundlage des Bundesvoranschlages 1992 zu erstellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz und VwGH, Abfrage zur Norm „AlVG 1977“ mit dem Suchwort ‚BGBl. Nr. 681/1991‘ im Volltext, abgerufen am 16. Dezember 2026: je 0 Treffer (das heißt nur: so nicht auffindbar; die Übergangsbestimmung steht im RIS nicht unter einem eigenen Paragrafen des AlVG). Der VfGH wurde nicht abgefragt.

## Spannungen

**Keine Spannung zwischen Rechtssätzen** (es gibt keine Rechtssätze). Wortlautfragen ohne Rechtssatz (nicht entschieden):
* **„bis zur Vollendung des zweiten Lebensjahres“ (Abs 2):** Ob der Tag der Vollendung (der zweite Geburtstag) noch zum Zeitraum gehört, sagt der Text nicht; das Modell nimmt ihn noch dazu (`imZweitenLebensjahr`: der Tag ist höchstens der zweite Geburtstag), bei Teilzeitbeschäftigung entsprechend der dritte.
* **„309. Kalendertag“ (Abs 2):** Gezählt wird ab Beginn der jeweiligen Karenzurlaubsgeldbezüge; das Modell nimmt die Zahl der Kalendertage seit Beginn (Beginn = 1. Tag) als Eingabe.
* **Zeitpunkt der Übernahme (Abs 3 Satz 1):** „ab dem Zeitpunkt des Inkrafttretens dieses Bundesgesetzes“; welcher Tag das ist, steht nicht in diesem Text, das Modell nimmt ihn als Eingabe (`inkraftTag`).
* **Neueintretende Bedienstete (Abs 3 Satz 5):** „Die vorstehenden Bestimmungen gelten weiters für neueintretende Bedienstete.“ Ob damit auch Satz 1 (Übernahme) und Satz 2 (Eintritt in die Arbeitgeberrechte) gemeint sind, die für bisher Beschäftigte formuliert sind, sagt der Text nicht; das Modell erstreckt Satz 3 und 4 (Weitergeltung des Dienstrechts und des Personalvertretungsrechts) auf neueintretende Bedienstete und lässt Satz 1 und 2 für sie ohne Aussage (`none`).

## Befunde

* **Verwaltungskosten (`verwaltung_beispiele`):** Nur für das Jahr 1992 aus Mitteln der Arbeitslosenversicherung.
* **Ausgleichsfonds (`ausgleichsfonds_beispiele`):** Für 1992 100 vH des Gesamtaufwands für Karenzurlaubsgeld ab dem 309. Kalendertag, höchstens bis zum zweiten (bei Teilzeit dritten) Lebensjahr, beidseitig.
* **Personalvertretungsrecht und Dienstordnung (`personalvertretung_beispiele`, `status_beispiele`):** Bis 30. Juni 1993; ohne Dienstordnung dann Vertragsbedienstete des Bundes ab 1. Juli 1993.

**Annahmen:** (1) Die Regeln gelten für das Jahr 1992 und danach nur als Stichtagsregeln; sie haben heute keine laufenden Anwendungsfälle. (2) Beträge werden nicht gerechnet. (3) Das Alter des Kindes wird über Geburtstag und Bezugstag verglichen; dafür genügt der Vergleich von Jahr, Monat und Tag.

## Mutationstest

`tools/mutiere.py`, 81 Mutanten, 74 gültig, 74 getötet, 0 überlebt, 7 ungültig (mit `Bediensteter`, `arbeitgeber`, `dienstrechtGiltWeiter`, `personalvertretungGiltWeiter` für neueintretende Bedienstete). Keine Sätze ohne brechenden Mutanten, keine Definition ohne Killer.

## Nicht modelliert

Keine. Jede Stelle trägt eine Regel (Abs 3 Satz 1, 2 und 5 in `arbeitgeber`, `dienstrechtGiltWeiter`, `personalvertretungGiltWeiter`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. 3 BGBl. Nr. 681/1991 (Verwaltungskosten, Ausgleichsfonds, Fonds der Arbeitsmarktverwaltung) | `verwaltung_beispiele`, `ausgleichsfonds_beispiele`, `personalvertretung_beispiele`, `status_beispiele`, `voranschlag_beispiele`

namespace AustrianLawLean.AlVG.Uebergang1991Nr681

open AustrianLawLean.Grundlagen (Datum)

/-- Abs 1 AlVG: Abweichend von § 51 Abs 3 des Arbeitsmarktförderungsgesetzes sind die Verwaltungskosten für das Jahr 1992 zur Gänze aus Mitteln der Arbeitslosenversicherung zu bestreiten. `some true` für 1992,
    sonst sagt Abs 1 nichts (`none`).
    @key art3@NOR12161262/abs1 -/
def verwaltungskostenAusAlv (jahr : Nat) : Option Bool := if jahr == 1992 then some true else none

/-- **Satz (Beispiele, beidseitig):** 1991 und 1993 keine Aussage, 1992 ja. -/
theorem verwaltung_beispiele :
    verwaltungskostenAusAlv 1991 = none ∧ verwaltungskostenAusAlv 1992 = some true ∧ verwaltungskostenAusAlv 1993 = none := by
  decide

/-- Liegt der Tag im Zeitraum, der höchstens bis zur Vollendung des zweiten (bei Teilzeitbeschäftigung des dritten) Lebensjahres reicht? Der Vergleich nimmt Jahr, Monat und Tag (der Vollendungstag zählt noch dazu). -/
def imZweitenLebensjahr (geburt tag : Datum) (teilzeit : Bool) : Bool :=
  Datum.le tag ⟨geburt.jahr + (if teilzeit then 3 else 2), geburt.monat, geburt.tag⟩

/-- **Satz (Beispiele, beidseitig):** Kind geboren am 15. 3. 1990: ohne Teilzeit bis 15. 3. 1992 einschließlich, am 16. 3. 1992 nicht mehr; mit Teilzeit bis 15. 3. 1993, am 16. 3. 1993 nicht mehr. -/
theorem zweites_lebensjahr_beispiele :
    imZweitenLebensjahr ⟨1990, 3, 15⟩ ⟨1992, 3, 15⟩ false = true ∧ imZweitenLebensjahr ⟨1990, 3, 15⟩ ⟨1992, 3, 16⟩ false = false ∧
    imZweitenLebensjahr ⟨1990, 3, 15⟩ ⟨1993, 3, 15⟩ true = true ∧ imZweitenLebensjahr ⟨1990, 3, 15⟩ ⟨1993, 3, 16⟩ true = false := by
  decide

/-- Abs 2 AlVG: Für das Jahr 1992 erhöht sich der Beitrag des Ausgleichsfonds für Familienbeihilfen zum Gesamtaufwand für Karenzurlaubsgeld im zweiten Lebensjahr des Kindes auf 100 vH: für das Karenzurlaubsgeld
    ab dem 309. Kalendertag ab Beginn der Bezüge bis zum Ende des Leistungsbezuges, höchstens bis zur Vollendung des zweiten (bei Teilzeitbeschäftigung des dritten) Lebensjahres. `kalendertag`: Zahl der
    Kalendertage seit Beginn des Bezugs (Beginn = 1). `none`: Abs 2 sagt nichts (der Satz folgt aus § 60 Abs 2 lit b).
    @key art3@NOR12161262/abs2 -/
def ausgleichsfondsVH (jahr kalendertag : Nat) (geburt tag : Datum) (teilzeit : Bool) : Option Nat :=
  if jahr == 1992 && 309 ≤ kalendertag && imZweitenLebensjahr geburt tag teilzeit then some 100 else none

/-- **Satz (Beispiele, beidseitig):** Kalendertag 308 keine Aussage, 309 100 vH; zweiter Geburtstag (Kind geboren 15. 3. 1990, Tag 15. 3. 1992) noch, 16. 3. 1992 nicht (mit Teilzeit noch bis 15. 3. 1993);
    Jahr 1991 und 1993 keine Aussage. -/
theorem ausgleichsfonds_beispiele :
    ausgleichsfondsVH 1992 308 ⟨1990, 3, 15⟩ ⟨1992, 3, 15⟩ false = none ∧ ausgleichsfondsVH 1992 309 ⟨1990, 3, 15⟩ ⟨1992, 3, 15⟩ false = some 100 ∧
    ausgleichsfondsVH 1992 309 ⟨1990, 3, 15⟩ ⟨1992, 3, 16⟩ false = none ∧ ausgleichsfondsVH 1992 309 ⟨1990, 3, 15⟩ ⟨1992, 3, 16⟩ true = some 100 ∧
    ausgleichsfondsVH 1991 309 ⟨1990, 3, 15⟩ ⟨1991, 12, 31⟩ false = none ∧ ausgleichsfondsVH 1993 309 ⟨1991, 3, 15⟩ ⟨1993, 3, 1⟩ false = none := by
  decide

/-- Die Gruppen von Bediensteten in Abs 3. -/
inductive Bediensteter where
  /-- Bisher bei den Landesarbeitsämtern und Arbeitsämtern beschäftigte Vertragsbedienstete des Bundes (Satz 1 bis 4). -/
  | bisherigeVertragsbedienstete
  /-- Neueintretende Bedienstete (Satz 5). -/
  | neueintretende
  /-- Andere Personen: Abs 3 sagt nichts. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Arbeitgeber der Bediensteten. -/
inductive Arbeitgeber where
  /-- Der Bund. -/
  | bund
  /-- Der Fonds der Arbeitsmarktverwaltung (§ 64 AlVG). -/
  | fonds
  deriving DecidableEq, Repr

/-- Abs 3 Satz 1 und 2 AlVG: Die bei den Landesarbeitsämtern und Arbeitsämtern beschäftigten Vertragsbediensteten werden ab dem Zeitpunkt des Inkrafttretens als Arbeitnehmer des Fonds der Arbeitsmarktverwaltung
    übernommen, der Fonds tritt in die Rechte und Pflichten des Bundes als Arbeitgeber ein: Arbeitgeber ist ab `inkraftTag` der Fonds. Für andere Bedienstete und für neueintretende Bedienstete (Satz 5, siehe
    Spannungen) und vor dem Tag sagt der Text nichts (`none`).
    @key art3@NOR12161262/abs3/satz1
    @key art3@NOR12161262/abs3/satz2 -/
def arbeitgeber (b : Bediensteter) (tag inkraftTag : Datum) : Option Arbeitgeber :=
  match b with
  | .bisherigeVertragsbedienstete => if Datum.le inkraftTag tag then some .fonds else none
  | _ => none

/-- Abs 3 Satz 3 und 5 AlVG: Bis zu einer Neuregelung nach § 64 Abs 2 Z 2 AlVG gilt für die übernommenen Arbeitnehmer das bisherige Dienst- und Besoldungsrecht weiter (`neuregelungErlassen` ist `false`); nach
    Satz 5 auch für neueintretende Bedienstete. Das Ergebnis `some true`: Weitergeltung; `none`: Abs 3 sagt nichts.
    @key art3@NOR12161262/abs3/satz3
    @key art3@NOR12161262/abs3/satz5 -/
def dienstrechtGiltWeiter (b : Bediensteter) (neuregelungErlassen : Bool) : Option Bool :=
  match b with
  | .andere => none
  | _ => if neuregelungErlassen then none else some true

/-- Abs 3 Satz 4 und 5: Das Personalvertretungsrecht gilt für die übernommenen Arbeitnehmer und für neueintretende Bedienstete bis 30. Juni 1993 weiter; danach sagt die Bestimmung nichts (`none`).
    @key art3@NOR12161262/abs3/satz4 -/
def personalvertretungGiltWeiter (b : Bediensteter) (tag : Datum) : Option Bool :=
  match b with
  | .andere => none
  | _ => if Datum.le tag ⟨1993, 6, 30⟩ then some true else none

/-- **Satz (Beispiele, beidseitig):** Personalvertretungsrecht am 30. 6. 1993 ja, am 1. 7. 1993 keine Aussage, auch für neueintretende Bedienstete, nicht für andere; Dienstrecht ohne Neuregelung ja, mit Neuregelung
    keine Aussage; Arbeitgeber der bisherigen Vertragsbediensteten ist ab dem Tag des Inkrafttretens (hier angenommen 1. 1. 1992) der Fonds, am Vortag keine Aussage, für neueintretende keine Aussage. -/
theorem personalvertretung_beispiele :
    personalvertretungGiltWeiter .bisherigeVertragsbedienstete ⟨1993, 6, 30⟩ = some true ∧ personalvertretungGiltWeiter .bisherigeVertragsbedienstete ⟨1993, 7, 1⟩ = none ∧
    personalvertretungGiltWeiter .neueintretende ⟨1993, 6, 30⟩ = some true ∧ personalvertretungGiltWeiter .neueintretende ⟨1993, 7, 1⟩ = none ∧
    personalvertretungGiltWeiter .andere ⟨1993, 6, 30⟩ = none ∧
    dienstrechtGiltWeiter .bisherigeVertragsbedienstete false = some true ∧ dienstrechtGiltWeiter .bisherigeVertragsbedienstete true = none ∧
    dienstrechtGiltWeiter .neueintretende false = some true ∧ dienstrechtGiltWeiter .neueintretende true = none ∧ dienstrechtGiltWeiter .andere false = none ∧
    arbeitgeber .bisherigeVertragsbedienstete ⟨1992, 1, 1⟩ ⟨1992, 1, 1⟩ = some .fonds ∧ arbeitgeber .bisherigeVertragsbedienstete ⟨1991, 12, 31⟩ ⟨1992, 1, 1⟩ = none ∧
    arbeitgeber .neueintretende ⟨1992, 1, 1⟩ ⟨1992, 1, 1⟩ = none ∧ arbeitgeber .andere ⟨1992, 1, 1⟩ ⟨1992, 1, 1⟩ = none := by
  decide

/-- Der Status der Arbeitnehmer des Fonds der Arbeitsmarktverwaltung. -/
inductive Status where
  /-- Vertragsbedienstete des Bundes. -/
  | vertragsbedienstete
  /-- Der Text bestimmt nichts. -/
  | keineAussage
  deriving DecidableEq, Repr

/-- Abs 4 AlVG: Wenn bis zum 30. Juni 1993 keine Dienst-, Besoldungs- und Pensionsordnung erlassen ist, werden die Arbeitnehmer des Fonds ab 1. Juli 1993 Vertragsbedienstete des Bundes.
    @key art3@NOR12161262/abs4 -/
def status (tag : Datum) (ordnungBis30Juni1993Erlassen : Bool) : Status :=
  if Datum.le ⟨1993, 7, 1⟩ tag && !ordnungBis30Juni1993Erlassen then .vertragsbedienstete else .keineAussage

/-- **Satz (Beispiele, beidseitig):** Am 30. 6. 1993 keine Aussage, am 1. 7. 1993 Vertragsbedienstete, wenn keine Ordnung erlassen wurde; mit Ordnung keine Aussage. -/
theorem status_beispiele :
    status ⟨1993, 6, 30⟩ false = .keineAussage ∧ status ⟨1993, 7, 1⟩ false = .vertragsbedienstete ∧ status ⟨1993, 7, 1⟩ true = .keineAussage := by
  decide

/-- Abs 5 AlVG: Für das Jahr 1992 ist abweichend von § 64 Abs 2 Z 5 AlVG der Voranschlag des Fonds auf der Grundlage des Bundesvoranschlages 1992 zu erstellen; sonst sagt Abs 5 nichts (`none`).
    @key art3@NOR12161262/abs5 -/
def voranschlagAufBundesvoranschlag (jahr : Nat) : Option Bool := if jahr == 1992 then some true else none

/-- **Satz (Beispiele, beidseitig):** 1991 und 1993 keine Aussage, 1992 ja. -/
theorem voranschlag_beispiele :
    voranschlagAufBundesvoranschlag 1991 = none ∧ voranschlagAufBundesvoranschlag 1992 = some true ∧ voranschlagAufBundesvoranschlag 1993 = none := by
  decide

end AustrianLawLean.AlVG.Uebergang1991Nr681
