import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mutterschutzgesetz 1979: Für wen es gilt, Gefahren am Arbeitsplatz, freie Dienstnehmerinnen (§§ 1, 2, 2a, 2b, 3a, 10 Abs 8)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Mutterschutzgesetz 1979 (Gesetzesnummer `10008464`):
§ 1 (`NOR40178132`) (in Kraft seit 1. 1. 2016), § 2 (`NOR40052548`), § 2a (`NOR40242808`), § 2b (`NOR12110925`),
§ 3a (`NOR40245223`) (in Kraft seit 1. 1. 2023), § 10 (`NOR40178133`) (nur Abs 8).

Zitate:
* **§ 1 Abs 1 MSchG:** „Dieses Bundesgesetz gilt für 1. Dienstnehmerinnen, 2. Heimarbeiterinnen.“
* **§ 1 Abs 2 MSchG:** „Dieses Bundesgesetz ist nicht anzuwenden auf 1. Dienstnehmerinnen, für deren Dienstverhältnis das Landarbeitsgesetz 1984, BGBl. Nr. 287, gilt, 2. Dienstnehmerinnen, die in einem Dienstverhältnis zu einem Land, einer Gemeinde oder einem Gemeindeverband stehen, sofern sie nicht in Betrieben tätig sind.“
* **§ 1 Abs 3 MSchG:** „Abweichend von Abs. 2 Z 2 ist dieses Bundesgesetz auf Dienstnehmerinnen anzuwenden, deren Dienstrecht gemäß Art. 14 Abs. 2 oder Art. 14a Abs. 3 lit. b B-VG gesetzlich vom Bund zu regeln ist.“
* **§ 1 Abs 4 MSchG:** „Die in diesem Bundesgesetz für Dienstnehmerinnen getroffenen Regelungen gelten auch für weibliche Lehrlinge, die für Dienstgeber getroffenen Regelungen auch für Auftraggeber im Sinne des Heimarbeitsgesetzes 1960, BGBl. Nr. 105/1961.“
* **§ 1 Abs 5 MSchG:** „Auf freie Dienstnehmerinnen im Sinne des § 4 Abs. 4 des Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955 sind § 3 sowie § 5 Abs. 1 und 3 anzuwenden.“
* **§ 2 MSchG:** „Abschnitte 2 bis 7 dieses Bundesgesetzes gelten 1. für Dienstnehmerinnen, die in einem der in § 18 genannten Dienstverhältnisse stehen, mit den in Abschnitt 8 vorgesehenen Abweichungen; 2. für die in privaten Haushalten beschäftigten Dienstnehmerinnen mit den in Abschnitt 9 vorgesehenen Abweichungen; 3. für Heimarbeiterinnen mit den in Abschnitt 10 vorgesehenen Abweichungen.“
* **§ 2a Abs 1 MSchG:** „Der Dienstgeber hat bei der Beschäftigung von Dienstnehmerinnen über die nach dem ArbeitnehmerInnenschutzgesetz - ASchG, BGBl. Nr. 450/1994, vorgesehenen Pflichten hinaus für Arbeitsplätze, an denen Frauen beschäftigt werden, die Gefahren für die Sicherheit und Gesundheit von werdenden und stillenden Müttern und ihre Auswirkungen auf die Schwangerschaft oder das Stillen zu ermitteln und zu beurteilen.“
* **§ 2a Abs 2 MSchG (Auszug):** „Bei dieser Ermittlung und Beurteilung sind insbesondere Art, Ausmaß und Dauer der Einwirkung auf und Belastung für werdende bzw. stillende Mütter durch“ … „biologische Arbeitsstoffe im Sinne des § 40 Abs. 5 Z 2 bis 4 ASchG, soweit bekannt ist, daß diese Stoffe oder die im Falle einer durch sie hervorgerufenen Schädigung anzuwendenden therapeutischen Maßnahmen die Gesundheit der werdenden Mutter oder des werdenden Kindes gefährden;“ … „zu berücksichtigen.“
* **§ 2a Abs 3 Satz 1 und 2 MSchG (Auszug):** „Die Ermittlung und Beurteilung der Gefahren ist den sich ändernden Gegebenheiten anzupassen. Eine Überprüfung und erforderlichenfalls eine Anpassung hat insbesondere“ … „auf begründetes Verlangen des Arbeitsinspektorates“ … „zu erfolgen.“
* **§ 2a Abs 5 MSchG:** „Der Dienstgeber ist verpflichtet, die Ergebnisse der Ermittlung und Beurteilung der Gefahren sowie die zu ergreifenden Maßnahmen nach § 2b schriftlich festzuhalten (Sicherheits- und Gesundheitsschutzdokumente) und alle Dienstnehmerinnen oder den Betriebsrat und die Sicherheitsvertrauenspersonen über die Ergebnisse und Maßnahmen zu unterrichten.“
* **§ 2b MSchG:** „Ergibt die Beurteilung Gefahren für die Sicherheit oder Gesundheit von werdenden oder stillenden Müttern oder mögliche nachteilige Auswirkungen auf die Schwangerschaft oder das Stillen, so hat der Dienstgeber diese Gefahren und Auswirkungen durch Änderung der Beschäftigung auszuschließen.“ „Ist eine Änderung der Arbeitsbedingungen aus objektiven Gründen nicht möglich oder dem Dienstgeber oder der Dienstnehmerin nicht zumutbar, so ist die Dienstnehmerin auf einem anderen Arbeitsplatz zu beschäftigen. Besteht kein geeigneter Arbeitsplatz, so ist die Dienstnehmerin von der Arbeit freizustellen.“
* **§ 3a Abs 10 Satz 1 und 2 MSchG:** „Abs. 1 bis 9 in der Fassung des Bundesgesetzes BGBl. I Nr. 87/2022 treten mit 1. Juli 2022 in Kraft. Abs. 1 bis 6 treten mit Ablauf des 31. Dezember 2022 außer Kraft. Die Abs. 5, 6, 7 und 8 sind jedoch weiterhin auf erfolgte Sonderfreistellungen gemäß Abs. 1 anzuwenden.“
* **§ 3a Abs 11 MSchG:** „§ 3a Abs. 1 bis 3 und 5 bis 8 in der bis zum Ablauf des 30. Juni 2022 geltenden Fassung ist auch nach Ablauf des 30. Juni 2022 weiterhin auf alle schwangeren Dienstnehmerinnen anzuwenden, deren Schwangerschaft vor dem Ablauf des 30. Juni 2022 eingetreten ist und sich über den 1. Juli 2022 hinaus erstreckt.“
* **§ 10 Abs 8 Satz 1 bis 3 MSchG:** „Die Kündigung einer freien Dienstnehmerin im Sinne des § 4 Abs. 4 ASVG, die wegen ihrer Schwangerschaft oder eines Beschäftigungsverbots bis vier Monate nach der Geburt ausgesprochen wird, kann bei Gericht binnen zwei Wochen nach Ausspruch der Kündigung angefochten werden. Die freie Dienstnehmerin hat den Anfechtungsgrund glaubhaft zu machen. Die Klage ist abzuweisen, wenn bei Abwägung aller Umstände eine höhere Wahrscheinlichkeit dafür spricht, dass ein anderes vom Dienstgeber glaubhaft gemachtes Motiv für die Kündigung ausschlaggebend war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim Gericht `Justiz` in den Rechtssätzen: `"MSchG 1979 §1"`, `§2`, `§2a`, `§2b`
und `§3a` sowie dieselben Nummern unter `"MuttSchG §…"` (je 0 Treffer). Die Entscheidungstexte sind nicht durchsucht;
`VwGH` und `VfGH` sind zu diesen Paragraphen nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 1 Abs 2 Z 1 nennt das Landarbeitsgesetz 1984. An seiner Stelle steht heute das Landarbeitsgesetz 2021; ob der Verweis
  als Verweis auf dieses zu lesen ist, ist hier nicht geprüft. Die Eingabe ‚Landarbeit‘ meint Dienstverhältnisse, für die das
  Landarbeitsrecht gilt.
* § 2a Abs 5 verlangt die Unterrichtung ‚alle Dienstnehmerinnen oder den Betriebsrat und die Sicherheitsvertrauenspersonen‘.
  Was gilt, wenn es keinen Betriebsrat oder keine Sicherheitsvertrauensperson gibt, sagt der Satz nicht; das Modell lässt dann nur
  die Unterrichtung aller genügen.

## Befunde

* **Ausgenommen ist nicht schutzlos (`mschg_landesdienst_ausserhalb`):** Für Land- und Gemeindebedienstete außerhalb von Betrieben
  und für Landarbeit gilt dieses Gesetz nicht. Damit ist nichts darüber gesagt, welchen Schutz die Landesgesetze oder das
  Landarbeitsrecht geben.
* **Freie Dienstnehmerinnen (`mschg_freie_dienstnehmerin`):** Für sie gelten das Verbot rund um die Geburt, das Verbot mit
  Freistellungszeugnis in der ganzen Schwangerschaft (§ 3 Abs 3) und nach der Geburt bis zur zwölften Woche ein Teil der
  verbotenen Arbeiten (§ 5 Abs 3). Die übrigen Verbote, etwa die Liste in der Schwangerschaft, gelten nicht. Gegen eine
  Kündigung wegen der Schwangerschaft können sie klagen (§ 10 Abs 8).
* **Stufenfolge (`mschg_stufen_reihenfolge`):** Freigestellt wird erst, wenn weder eine Änderung noch ein anderer
  geeigneter Arbeitsplatz hilft.
* **Sonderfreistellung (`mschg_sonderfreistellung_ausgelaufen`):** Seit 1. Jänner 2023 gibt es aus § 3a keinen neuen
  Freistellungsanspruch mehr. Die Freistellung mit fachärztlichem Zeugnis (§ 3 Abs 3) bleibt davon unberührt.

**Lesart zur Klagefrist (§ 10 Abs 8):** Die zwei Wochen sind eine materielle Frist: `klage` ist der Tag, an dem die Klage
bei Gericht eingelangt ist, und ein Ende am freien Tag rückt (`Regel.zivilrecht`, wie bei den Anfechtungsfristen in
`AZG.Ueberstunden7` und `ARG.BetriebsvereinbarungAusnahme12b`). **Gegenlesart:** eine prozessuale Klagefrist, bei der der
Postlauf nicht zählt; dann ist als `klage` der Tag der Aufgabe einzusetzen. Die Regel ist ein Parameter.

**Annahmen:** Die Einordnung der Person (Dienstnehmerin, Lehrling, Betrieb oder Verwaltung) ist Eingabe. Die Zumutbarkeit
ist eine Wertung.

## Nicht modelliert

@nicht-modelliert p2a/abs1: Grundpflicht zur Ermittlung und Beurteilung ohne prüfbare Voraussetzung; die Folgen rechnet § 2b (`stufe`); allgemein `ASchG.Gefahrenermittlung`.
@nicht-modelliert p2a/abs4: Heranziehung „erforderlichenfalls“ (Wertung) und Befugnis, die Fachkräfte zu beauftragen; keine weitere Rechtsfolge.
@nicht-modelliert p3a/abs7: Vollziehung durch die Landesregierung für bestimmte Dienstnehmerinnen (Zuständigkeit).
@nicht-modelliert p3a/abs8: Krankenversicherungsträger im übertragenen Wirkungsbereich (Organisation).
@nicht-modelliert p3a/abs9: Zuständigkeit zur Erlassung einer Verordnung (Organisation).
@nicht-modelliert p3a/abs10/satz3, p3a/abs10/satz4: Zeitpunkt, ab dem eine Verordnung nach Abs 1 erlassen und in Kraft gesetzt werden kann; die Verordnung ist nicht erfasst.
@nicht-modelliert p10/abs8/satz4: Verweis auf § 1162b erster Satz ABGB (Folge, wenn sie die Kündigung gelten lässt); hier keine Rechenregel.
@nicht-modelliert p10/abs8/satz5: Kein Kostenersatz im Anfechtungsverfahren (Verfahrensrecht).
@nicht-modelliert p10/abs8/satz6: Vorbehalt von Ansprüchen nach dem Gleichbehandlungsgesetz.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 2a, 2b, 3a, 10 Abs 8 MSchG 1979 | `mschg_freie_dienstnehmerin`, `mschg_landesdienst_ausserhalb`, `mschg_stufen_reihenfolge`, `mschg_sonderfreistellung_ausgelaufen`, `mschg_anfechtung_freie_frist`

set_option autoImplicit false

namespace AustrianLawLean.MSchG.GeltungGefahren1

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-! ## Geltung (§ 1, § 2) -/

/-- In welchem Verhältnis die Frau arbeitet. -/
inductive Beschaeftigung where
  /-- Dienstnehmerin (ohne die Ausnahmen des Abs 2). -/
  | dienstnehmerin
  /-- Weiblicher Lehrling (Abs 4). -/
  | lehrling
  /-- Heimarbeiterin (Abs 1 Z 2). -/
  | heimarbeiterin
  /-- Dienstverhältnis, für das das Landarbeitsrecht gilt (Abs 2 Z 1). -/
  | landarbeit
  /-- Dienstverhältnis zu Land, Gemeinde oder Gemeindeverband; `inBetrieb`: in einem Betrieb tätig; `dienstrechtBund`:
      Dienstrecht nach Art 14 Abs 2 oder Art 14a Abs 3 lit b B-VG vom Bund zu regeln (Abs 3). -/
  | landGemeinde (inBetrieb dienstrechtBund : Bool)
  /-- Freie Dienstnehmerin nach § 4 Abs 4 ASVG (Abs 5). -/
  | freieDienstnehmerin
  /-- Selbständige. -/
  | selbstaendig
  deriving DecidableEq, Repr

/-- Was vom Gesetz anwendbar ist. -/
inductive Anwendung where
  /-- Das Gesetz (Abschnitte 2 bis 7 nach § 2 mit den Abweichungen der Abschnitte 8 bis 10). -/
  | ganz
  /-- Nur § 3 sowie § 5 Abs 1 und 3 (Abs 5); dazu § 10 Abs 8, der freie Dienstnehmerinnen selbst nennt. -/
  | nurSchutzfristen
  /-- Dieses Gesetz ist nicht anzuwenden. Andere Vorschriften (Landesrecht, Landarbeitsrecht) sind damit nicht beurteilt. -/
  | nicht
  deriving DecidableEq, Repr

/-- § 1: Welche Teile des Gesetzes gelten?
    @key p1/abs1, p1/abs2, p1/abs3, p1/abs4, p1/abs5 -/
def geltung : Beschaeftigung → Anwendung
  | .dienstnehmerin | .lehrling | .heimarbeiterin => .ganz
  | .landarbeit => .nicht
  | .landGemeinde inBetrieb bund => if inBetrieb || bund then .ganz else .nicht
  | .freieDienstnehmerin => .nurSchutzfristen
  | .selbstaendig => .nicht

/-- Lage, die eine Abweichung eines Abschnitts auslöst (§ 2). -/
inductive Sonderfall where
  /-- Dienstverhältnis nach § 18. -/
  | paragraph18
  /-- Beschäftigung in einem privaten Haushalt. -/
  | haushalt
  /-- Heimarbeit. -/
  | heimarbeit
  /-- Keiner dieser Fälle. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 2: Der Abschnitt, dessen Abweichungen zu beachten sind; `none`: keiner der drei Fälle.
    @key p2/t1, p2/z1, p2/z2, p2/z3 -/
def abweichungenAbschnitt : Sonderfall → Option Nat
  | .paragraph18 => some 8
  | .haushalt => some 9
  | .heimarbeit => some 10
  | .keiner => none

theorem mschg_freie_dienstnehmerin :
    geltung .freieDienstnehmerin = .nurSchutzfristen ∧ geltung .lehrling = .ganz ∧ geltung .heimarbeiterin = .ganz ∧
    abweichungenAbschnitt .heimarbeit = some 10 ∧ abweichungenAbschnitt .haushalt = some 9 ∧
    abweichungenAbschnitt .paragraph18 = some 8 ∧ abweichungenAbschnitt .keiner = none := by decide

theorem mschg_landesdienst_ausserhalb :
    geltung (.landGemeinde false false) = .nicht ∧ geltung (.landGemeinde true false) = .ganz ∧
    geltung (.landGemeinde false true) = .ganz ∧ geltung .landarbeit = .nicht := by decide

/-! ## Ermittlung und Beurteilung der Gefahren (§ 2a) -/

/-- Die in § 2a Abs 2 aufgezählten Einwirkungen und Belastungen (Z 9 ist aufgehoben). -/
inductive Gefahr where
  | stoesseErschuetterungen
  | schwereLasten
  | laerm
  | strahlung
  | kaelteHitze
  | koerperbelastung
  | biologisch
  | arbeitsstoffe
  | bergbauUnterTage
  | druckluft
  deriving DecidableEq, Repr

/-- § 2a Abs 2: Ist diese Einwirkung zu berücksichtigen? Bei biologischen Arbeitsstoffen sagt die Liste nur dann ja,
    wenn die Gefährdung bekannt ist; „insbesondere“ schließt andere Gründe nicht aus, daher sonst `offen`.
    @key p2a/abs2 -/
def zuBeurteilen (g : Gefahr) (gefaehrdungBekannt : Bool) : Wertung :=
  match g with
  | .biologisch => if gefaehrdungBekannt then .ja else .offen
  | _ => .ja

/-- Außer bei biologischen Arbeitsstoffen kommt es auf die Kenntnis der Gefährdung nicht an. -/
theorem mschg_kenntnis_nur_biologisch (g : Gefahr) (h : g ≠ .biologisch) :
    zuBeurteilen g false = zuBeurteilen g true ∧ zuBeurteilen g false = .ja := by
  cases g <;> first | exact ⟨rfl, rfl⟩ | exact absurd rfl h

theorem mschg_biologisch_unbekannt :
    zuBeurteilen .biologisch false = .offen ∧ zuBeurteilen .biologisch true = .ja := by decide

/-- Anlass, die Beurteilung zu überprüfen (§ 2a Abs 3). -/
inductive Anlass where
  /-- Die Gegebenheiten haben sich geändert (Satz 1). -/
  | geaenderteGegebenheiten
  /-- Z 1: neue Arbeitsmittel, Arbeitsstoffe oder Arbeitsverfahren. -/
  | neueArbeitsmittel
  /-- Z 2: neue Erkenntnisse zum Stand der Technik oder zur Arbeitsgestaltung. -/
  | neueErkenntnisse
  /-- Z 3: begründetes Verlangen des Arbeitsinspektorates. -/
  | verlangenArbeitsinspektorat
  /-- Ein anderer Anlass. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 2a Abs 3: Ist zu überprüfen und erforderlichenfalls anzupassen? „insbesondere“ lässt andere Anlässe offen.
    @key p2a/abs3 -/
def ueberpruefen : Anlass → Wertung
  | .sonst => .offen
  | _ => .ja

theorem mschg_ueberpruefen_anlaesse :
    ueberpruefen .neueArbeitsmittel = .ja ∧ ueberpruefen .neueErkenntnisse = .ja ∧
    ueberpruefen .verlangenArbeitsinspektorat = .ja ∧ ueberpruefen .geaenderteGegebenheiten = .ja ∧
    ueberpruefen .sonst = .offen := by decide

/-- § 2a Abs 5: Sind die Unterrichteten die richtigen? Alle Dienstnehmerinnen, oder Betriebsrat und
    Sicherheitsvertrauenspersonen. In Dienststellen, die nicht unter den II. Teil des ArbVG fallen
    (`dienststelle`), tritt an die Stelle des Betriebsrats die Personalvertretung (§ 18a Abs 1).
    @key p2a/abs5 -/
def unterrichtungGenuegt (dienststelle alleDienstnehmerinnen betriebsrat personalvertretung
    sicherheitsvertrauenspersonen : Bool) : Bool :=
  alleDienstnehmerinnen || ((if dienststelle then personalvertretung else betriebsrat) && sicherheitsvertrauenspersonen)

/-- § 2a Abs 5: Sind beide Pflichten erfüllt, das schriftliche Festhalten und die Unterrichtung (`unterrichtet` aus
    `unterrichtungGenuegt`)? -/
def pflichtenAbs5Erfuellt (schriftlichFestgehalten unterrichtet : Bool) : Bool := schriftlichFestgehalten && unterrichtet

theorem mschg_unterrichtung :
    unterrichtungGenuegt false true false false false = true ∧ unterrichtungGenuegt false false true false true = true ∧
    unterrichtungGenuegt false false true false false = false ∧ unterrichtungGenuegt false false false false true = false ∧
    unterrichtungGenuegt false false false true true = false ∧ unterrichtungGenuegt true false false true true = true ∧
    unterrichtungGenuegt true false true false true = false ∧ pflichtenAbs5Erfuellt true true = true ∧
    pflichtenAbs5Erfuellt false true = false ∧ pflichtenAbs5Erfuellt true false = false := by decide

/-! ## Die Stufenfolge (§ 2b) -/

/-- Was der Dienstgeber tun muss, wenn die Beurteilung eine Gefahr ergibt. -/
inductive Massnahme where
  /-- § 2b verlangt nichts, weil die Beurteilung keine Gefahr und keine nachteilige Auswirkung ergibt. -/
  | keine
  /-- Abs 1: die Beschäftigung ändern. -/
  | aendern
  /-- Abs 2 Satz 1: auf einem anderen Arbeitsplatz beschäftigen. -/
  | anderenArbeitsplatz
  /-- Abs 2 Satz 2: von der Arbeit freistellen. -/
  | freistellen
  /-- Eine Voraussetzung ist eine offene Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 2b: `gefahr`: die Beurteilung ergibt eine Gefahr oder mögliche nachteilige Auswirkung; `moeglich`: eine Änderung der
    Bedingungen ist aus objektiven Gründen möglich; `zumutbar`: sie ist Dienstgeber und Dienstnehmerin zumutbar;
    `platz`: es gibt einen geeigneten anderen Arbeitsplatz.
    @key p2b/abs1, p2b/abs2 -/
def stufe (gefahr : Wertung) (moeglich : Bool) (zumutbarGeber zumutbarNehmerin platz : Wertung) : Massnahme :=
  match gefahr with
  | .nein => .keine
  | .offen => .offen
  | .ja =>
    match (if moeglich then Wertung.und zumutbarGeber zumutbarNehmerin else .nein) with
    | .ja => .aendern
    | .offen => .offen
    | .nein =>
      match platz with
      | .ja => .anderenArbeitsplatz
      | .nein => .freistellen
      | .offen => .offen

theorem mschg_stufen_reihenfolge :
    stufe .ja true .ja .ja .nein = .aendern ∧ stufe .ja false .ja .ja .ja = .anderenArbeitsplatz ∧
    stufe .ja true .nein .ja .ja = .anderenArbeitsplatz ∧ stufe .ja true .ja .nein .nein = .freistellen ∧
    stufe .ja false .offen .offen .nein = .freistellen ∧ stufe .ja true .offen .ja .ja = .offen ∧
    stufe .nein false .nein .nein .nein = .keine ∧ stufe .offen true .ja .ja .ja = .offen := by decide

/-- Wer freigestellt wird, für den half weder die Änderung noch ein anderer Arbeitsplatz. -/
theorem mschg_freistellen_nur_zuletzt (g zg zn p : Wertung) (m : Bool) (h : stufe g m zg zn p = .freistellen) :
    p = .nein ∧ (if m then Wertung.und zg zn else .nein) = .nein := by
  cases g <;> cases m <;> cases zg <;> cases zn <;> cases p <;> revert h <;> decide

/-! ## § 3a nach seinem Außerkrafttreten -/

/-- Der Tag, mit dem die Abs 1 bis 6 nicht mehr in Kraft sind. -/
def sonderfreistellungEnde : Datum := ⟨2023, 1, 1⟩

/-- § 3a: Gibt es an diesem Tag einen neuen Freistellungsanspruch aus Abs 1? Ab 1. 1. 2023: nein. Davor `none` (die
    früheren Fassungen sind nicht nachgerechnet).
    @key p3a/t1, p3a/abs10/satz1 -/
def sonderfreistellungNeu (tag : Datum) : Option Bool :=
  if Datum.lt tag sonderfreistellungEnde then none else some false

theorem mschg_sonderfreistellung_ausgelaufen :
    sonderfreistellungNeu ⟨2022, 12, 31⟩ = none ∧ sonderfreistellungNeu ⟨2023, 1, 1⟩ = some false ∧
    sonderfreistellungNeu ⟨2026, 12, 27⟩ = some false := by decide

/-- § 3a Abs 10 Satz 2: Die Abs 5 bis 8 gelten für schon erfolgte Sonderfreistellungen weiter.
    @key p3a/abs10/satz2 -/
def sonderfreistellungNachwirkung (erfolgteSonderfreistellung : Bool) (absatz : Nat) : Bool :=
  erfolgteSonderfreistellung && decide (5 ≤ absatz) && decide (absatz ≤ 8)

/-- § 3a Abs 11: Gilt die alte Fassung (Abs 1 bis 3 und 5 bis 8) weiter? Bei Schwangerschaften, die vor Ablauf des
    30. 6. 2022 eingetreten sind und über den 1. 7. 2022 hinausreichen.
    @key p3a/abs11 -/
def alteFassungWeiter (schwangerSeit endet : Datum) : Bool :=
  Datum.le schwangerSeit ⟨2022, 6, 30⟩ && Datum.lt ⟨2022, 7, 1⟩ endet

theorem mschg_uebergang_3a :
    sonderfreistellungNachwirkung true 4 = false ∧ sonderfreistellungNachwirkung true 5 = true ∧
    sonderfreistellungNachwirkung true 8 = true ∧ sonderfreistellungNachwirkung true 9 = false ∧
    sonderfreistellungNachwirkung false 6 = false ∧ alteFassungWeiter ⟨2022, 6, 30⟩ ⟨2022, 7, 2⟩ = true ∧
    alteFassungWeiter ⟨2022, 6, 30⟩ ⟨2022, 7, 1⟩ = false ∧ alteFassungWeiter ⟨2022, 7, 1⟩ ⟨2023, 1, 1⟩ = false := by decide

/-! ## Kündigung einer freien Dienstnehmerin (§ 10 Abs 8) -/

/-- Seit diesem Tag gelten § 1 Abs 5 und § 10 Abs 8. -/
def freieSeit : Datum := ⟨2016, 1, 1⟩

/-- Die Klage ist binnen zwei Wochen nach Ausspruch der Kündigung einzubringen (§ 10 Abs 8 Satz 1). `regel`: wie ein
    Ende an einem freien Tag rückt (Lesart im Dateikopf: `Regel.zivilrecht`). Freie Tage vor 2000 sind nicht belegt: früher
    `offen`. `none`: Klage vor dem Ausspruch. -/
def klageRechtzeitig (regel : Regel) (ausspruch klage : Datum) : Option Wertung :=
  if Datum.lt klage ausspruch then none
  else if Datum.lt ausspruch ⟨2000, 1, 1⟩ then some .offen
  else some ((regel.ende (argKalender .offen) (ausspruch.toTag + 14)).rechtzeitig klage.toTag)

/-- § 10 Abs 8: Ist die Anfechtung einer Kündigung begründet? `wegenSchwangerschaft`: glaubhaft gemachter
    Anfechtungsgrund (Kündigung wegen der Schwangerschaft oder eines Beschäftigungsverbots, ausgesprochen bis vier Monate
    nach der Geburt); `anderesMotiv`: höhere Wahrscheinlichkeit für ein anderes vom Dienstgeber glaubhaft gemachtes
    Motiv. `none` vor 2016, bei einer Kündigung nach dieser Zeit (Eingabe `bisVierMonate`) oder bei einer Klage vor dem
    Ausspruch.
    @key p10/abs8/satz1, p10/abs8/satz2, p10/abs8/satz3 -/
def anfechtungFreie (regel : Regel) (ausspruch klage : Datum) (bisVierMonate : Bool) (wegenSchwangerschaft anderesMotiv : Wertung) :
    Option Wertung :=
  if Datum.lt ausspruch freieSeit then none
  else if !bisVierMonate then none
  else (klageRechtzeitig regel ausspruch klage).map fun rechtzeitig =>
    Wertung.und rechtzeitig (Wertung.und wegenSchwangerschaft (Wertung.nicht anderesMotiv))

/-- Ausspruch Freitag 6. 3. 2026: der 14. Tag ist Freitag 20. 3.; Ausspruch Samstag 7. 3.: der 14. Tag ist Samstag
    21. 3., die Frist rückt auf Montag 23. 3.; ohne Verschiebung (`Regel.keine`) wäre der 23. 3. zu spät. Eine Klage vor
    dem Ausspruch gibt es nicht. -/
theorem mschg_anfechtung_freie_frist :
    anfechtungFreie .zivilrecht ⟨2026, 3, 6⟩ ⟨2026, 3, 20⟩ true .ja .nein = some .ja ∧
    anfechtungFreie .zivilrecht ⟨2026, 3, 6⟩ ⟨2026, 3, 21⟩ true .ja .nein = some .nein ∧
    anfechtungFreie .zivilrecht ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ true .ja .nein = some .ja ∧
    anfechtungFreie .zivilrecht ⟨2026, 3, 7⟩ ⟨2026, 3, 24⟩ true .ja .nein = some .nein ∧
    anfechtungFreie .zivilrecht ⟨2026, 3, 6⟩ ⟨2026, 3, 20⟩ true .ja .ja = some .nein ∧
    anfechtungFreie .zivilrecht ⟨2026, 3, 6⟩ ⟨2026, 3, 20⟩ true .offen .nein = some .offen ∧
    anfechtungFreie .zivilrecht ⟨2026, 3, 6⟩ ⟨2026, 3, 20⟩ false .ja .nein = none ∧
    anfechtungFreie .zivilrecht ⟨2015, 12, 31⟩ ⟨2016, 1, 5⟩ true .ja .nein = none ∧
    anfechtungFreie .keine ⟨2026, 3, 7⟩ ⟨2026, 3, 23⟩ true .ja .nein = some .nein ∧
    anfechtungFreie .zivilrecht ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ true .ja .nein = none ∧
    anfechtungFreie .zivilrecht ⟨2026, 3, 6⟩ ⟨2026, 3, 6⟩ true .ja .nein = some .ja := by
  decide +kernel

/-- Grenzfälle: Selbständige sind nicht erfasst; die Anfechtung gibt es ab dem 1. 1. 2016; vor 2000 bleibt die Frist offen, ebenso, wenn sie am
    Karfreitag endet. -/
theorem mschg_freie_grenzen :
    geltung .selbstaendig = .nicht ∧
    anfechtungFreie .zivilrecht ⟨2016, 1, 1⟩ ⟨2016, 1, 5⟩ true .ja .nein = some .ja ∧
    anfechtungFreie .zivilrecht ⟨2015, 12, 31⟩ ⟨2016, 1, 5⟩ true .ja .nein = none ∧
    klageRechtzeitig .zivilrecht ⟨1999, 12, 31⟩ ⟨2000, 1, 7⟩ = some .offen ∧
    klageRechtzeitig .zivilrecht ⟨2000, 1, 1⟩ ⟨2000, 1, 7⟩ = some .ja ∧
    klageRechtzeitig .zivilrecht ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ = some .offen ∧
    klageRechtzeitig .zivilrecht ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ = none := by
  decide +kernel

end AustrianLawLean.MSchG.GeltungGefahren1
