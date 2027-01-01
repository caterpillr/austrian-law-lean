import AustrianLawLean.Grundlagen.Wertung

/-!
# Sozialhilfe-Grundsatzgesetz ab 30. Dezember 2026: Sätze, Zuschläge, Integration, Höchstgrenzen (§§ 5 bis 5c SH-GG)

Grundsatzgesetz (Art 12 B-VG): Die Sätze richten sich an die Landesgesetzgebung. Bis zum Ausführungsgesetz des Landes bekommt niemand
auf dieser Grundlage mehr oder weniger Geld; es gilt das bisherige Landesrecht (`SHGG.Bezug2027`). Alle Anteile sind Zehntausendstel
des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende; dieser ist hier Parameter in Cent. Ein Eurobetrag wird nicht genannt: Das
Gesetz regelt nicht, wie aus dem Bruttorichtsatz (§ 293 ASVG, `ASVG.Richtsatz293`) der ‚Netto‘-Richtsatz wird.

Geändert durch BGBl. I Nr. 148/2026 (Art 1).

Fassung: RIS, Fassung vom 1. Jänner 2027, CC BY 4.0, Sozialhilfe-Grundsatzgesetz (Gesetzesnummer `20010649`): § 5 (`NOR40282944`),
§ 5a (`NOR40282950`), § 5b (`NOR40282951`), § 5c (`NOR40282952`).

Zitate:
* **§ 5 Abs 2 Satz 5 SH-GG:** „Die Summe der Geld- und Sachleistungen gemäß Abs. 1 darf die in Abs. 3 Z 1, 2, 4 und 5 bzw. die in §§ 5a und 5c festgelegten Beträge pro Person und Monat, die auf Basis des für das betreffende Kalenderjahr maßgebenden Netto-Ausgleichszulagenrichtsatzes für Alleinstehende (§ 293 Abs. 1 lit. a sublit. bb des Allgemeinen Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955) zu ermitteln sind, nicht übersteigen.“
* **§ 5 Abs 2 Satz 6 SH-GG:** „Eine Unterschreitung dieser Beträge und der Mindestsätze nach Abs. 3 Z 3 lit. a ist nur zulässig, soweit der betreffende Bedarf gedeckt ist, durch Leistungen Dritter oder eigene Mittel nach § 7 gedeckt werden kann, oder soweit es sich um Sanktionen nach § 9 handelt.“
* **§ 5 Abs 3 Z 2 lit b SH-GG:** „ab der dritten leistungsberechtigten volljährigen Person, wenn diese einer anderen Person in der Haushaltsgemeinschaft gegenüber unterhaltsberechtigt ist 45 %“
* **§ 5 Abs 3 Z 3 SH-GG:** „für der Haushaltsgemeinschaft angehörende minderjährige Personen gelten folgende Mindest- und Höchstsätze“
* **§ 5 Abs 5 Satz 3 SH-GG:** „Geldleistungen zur Unterstützung des allgemeinen Lebensunterhalts im Ausmaß von bis zu 20% des Netto-Ausgleichszulagenrichtsatzes für Alleinstehende pro Person sowie Geldleistungen an Bezugsberechtigte gemäß Abs. 3 Z 5 bzw. § 6a Abs. 2 sind von der anteiligen Kürzung auszunehmen.“
* **§ 5a Abs 1 Satz 1 SH-GG:** „Abweichend von § 5 Abs. 3 Z 1 und 2 hat die Landesgesetzgebung Grundleistungen für Personen vorzusehen, die insoweit arbeitsfähig sind, als sie nicht nach § 6a Abs. 2 vom Einsatz ihrer Arbeitskraft ausgenommen sind, aber noch nicht dauerhaft in die Gesellschaft bzw. nicht in das Erwerbsleben integriert sind.“
* **§ 5b Abs 2 Schlussteil SH-GG:** „Der Zuschlag gemäß lit. b gebührt bei Vorliegen der Voraussetzungen, frühestens jedoch drei Monate nach Antragstellung.“
* **§ 5c Abs 3 SH-GG:** „Für Personen ohne Zuschlag gesellschaftliche Integration (§ 5a Abs. 2), die jedoch die Voraussetzungen für den Zuschlag Erwerbsintegration gemäß § 5b Abs. 3 erfüllen, ist der Zuschlag in Höhe der Differenz zwischen dem Grundbetrag – Integration und den jeweils anzuwendenden Beträgen gemäß § 5 Abs. 3 zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zur neuen Fassung keine Entscheidung abgefragt. VfGH G 270/2022 (`ECLI:AT:VFGH:2023:G270.2022`, zur Fassung davor): kein Spielraum der
Länder, Höchstsätze zu überschreiten.

Hinweis (gelesen, nicht verwertet): Die Abfrage `ris.py judikatur` am 1. Jänner 2027 (nur Rechtssätze) ergab für ‚Sozialhilfe-GrundsatzG §5‘ beim VfGH 5 und beim VwGH 5 Treffer. Gesichtet sind nur die
Köpfe, die Rechtssätze nicht gelesen.

## Spannungen

### Gemischte Haushalte beim Deckel

**Art:** Ergänzung.
**Wortlaut:** § 5a Abs 4 ändert den Deckel nur ‚ausschließlich für Personen mit Leistungen gemäß Abs. 2‘ (122,5 %) und ‚für zumindest
eine Person mit Leistungen gemäß Abs. 3‘ (144,55 %). Leben Personen mit Grundleistung nach Abs 2 mit Personen der allgemeinen
Sozialhilfe zusammen, trifft keiner der beiden Fälle.
**Rechtsprechung:** Keine gefunden (nicht abgefragt).
**Modell:** `deckel` lässt dann den Grunddeckel von 175 % stehen (Wortlaut), mit der Folge, dass ein Haushalt mit einer nicht
integrierten Person weniger begrenzt ist, wenn noch jemand allgemeine Sozialhilfe bezieht.

### ‚Bzw.‘ beim Personenkreis der Grundleistung

**Art:** Ergänzung.
**Wortlaut:** § 5a Abs 1 ‚noch nicht dauerhaft in die Gesellschaft bzw. nicht in das Erwerbsleben integriert‘.
**Rechtsprechung:** Keine gefunden (nicht abgefragt); Materialien nicht gelesen.
**Modell:** Wer den Pflichten nach § 18 IntG unterliegt, aber in das Erwerbsleben integriert ist, ist offen (`bemessung`). Wer ihnen
nicht unterliegt, gilt als gesellschaftlich integriert (Satz 4); dann entscheidet das Erwerbsleben.

## Befunde

* **Integrationszuschläge gleichen die Grundleistung aus (`shgg_alle_zuschlaege_ergeben_allgemeine_sozialhilfe`):** Grundleistung plus
  beide Zuschläge ergeben genau die allgemeine Sozialhilfe, nie mehr. Das gilt für alle drei Stellungen im Haushalt.
* **Auch Österreicherinnen und Österreicher ohne genug Arbeit (`shgg_oesterreicher_ohne_erwerb_82_6`):** Wer arbeitsfähig ist und weder
  aktuell vollversichert arbeitet noch lange genug gearbeitet hat, erhält nach dem Grundsatz 82,6 % statt 100 %.
* **Fünftes Kind und Mindestsätze (`shgg_kinder_mindest_hoechst`):** Bei fünf Kindern liegt der Höchstsatz zusammen bei 112 %, der
  Mindestsatz bei 60 %.
* **Der Schutz von 20 % kann den Deckel sprengen (`shgg_schutz_kann_deckel_sprengen`):** Neun Volljährige mit je 20 % haben zusammen 180 %;
  nichts davon darf gekürzt werden.

## Annahmen und Lesarten

* Abgerundet wird auf ganze Cent; das Gesetz regelt die Rundung nicht.
* Die Zuschläge für Menschen mit Behinderung zählen zur Summe, sind aber von der Kürzung ausgenommen, ebenso Geldleistungen an
  Bezugsberechtigte nach § 6a Abs 2. Der geschützte Teil von ‚bis zu 20 %‘ ist die ganze Leistung bis 20 % (Lesart; sie gilt für
  Lebensunterhalt, nicht für Wohnen).
* ‚Erwerbsleben‘: die Wochen sind alle früheren vollversicherten Wochen (auch EU, EWR, Schweiz), 25 Jahre ist das vollendete Alter
  beim Antrag.

## Nicht modelliert

* @nicht-modelliert 20010649/p5/abs1/satz1: Form der Leistungen (Sach- oder Geldleistung, zwölfmal im Jahr), Vorgabe an das Land.
* @nicht-modelliert 20010649/p5/abs1/satz2: Gliederung in drei Leistungsarten; sie steht in den Funktionen.
* @nicht-modelliert 20010649/p5/abs2/satz1: degressive Abstufung, Vorgabe an das Land; ausgeführt in `allgemein`.
* @nicht-modelliert 20010649/p5/abs2/satz2: Begriff der Haushaltsgemeinschaft; besondere Umstände sind Tatfrage.
* @nicht-modelliert 20010649/p5/abs2/satz3: ‚kann‘ für erwachsene Personen mit Behinderung bei den Eltern, Ermessen des Landes.
* @nicht-modelliert 20010649/p5/abs2/satz4: Ausnahme für betreute Wohnformen, Vorgabe an das Land.
* @nicht-modelliert 20010649/p5/abs4: Aufteilung unter den Kindern; Rechnung siehe `jeKind`.
* @nicht-modelliert 20010649/p5/abs5/satz2: anteilige Verteilung der Kürzung; die Verteilung im Einzelnen nicht gerechnet.
* @nicht-modelliert 20010649/p5/abs6/satz1: Bewertung von Sachleistungen, Tatfrage.
* @nicht-modelliert 20010649/p5/abs7: zusätzliche Sachleistungen für Kinder, ‚kann‘.
* @nicht-modelliert 20010649/p5a/abs1/satz3: gleichgestellte Erwerbszeiten (EU, EWR, Schweiz), in der Wochenzahl enthalten.
* @nicht-modelliert 20010649/p5a/abs5: Wohnkostenpauschale auch bei Grundleistung; Rechnung in `wohnkostenpauschaleGeld`.
* @nicht-modelliert 20010649/p5b/abs1: Pflicht des Landes zu beiden Zuschlägen; siehe `gesellschaftsZuschlag` und `erwerbsZuschlag`.
* @nicht-modelliert 20010649/p5b/abs3/satz2: Beispiele für Maßnahmen (‚insbesondere‘), ohne abschließende Wirkung.
* @nicht-modelliert 20010649/p5b/abs4/satz1: ‚angemessenes Bemühen‘ ist Wertung, als Eingabe übergeben.
* @nicht-modelliert 20010649/p5b/abs4/satz2: fehlendes Kursangebot des ÖIF, als Eingabe ‚effektiv oder ausgenommen‘ mitgemeint.
* @nicht-modelliert 20010649/p5b/abs5: Härtefallregel nach drei Jahren, Pflicht des Landes, Inhalt nicht vorgegeben.
* Art 2 (Sozialhilfe-Statistikgesetz, in Kraft ab 1. Jänner 2028) ist nur Datenlieferung der Länder, des AMS, des ÖIF und des
  Dachverbands.

## Mutation

`tools/mutiere.py`: 221 gültige Mutanten, 216 getötet. Die fünf Überlebenden sind gleichwertig: der Zweig
für drei Kinder in `zuschlagAlleinerziehend` (die Formel danach liefert denselben Wert), die Grenze `k ≤ 4` in `hoechstKinder` (bei vier Kindern liefern beide
Arme 10000), das Vertauschen der Argumente von `anteil` (ein Produkt) und `nurAllgemein` mit `grundMitPflicht := true` (der Deckel bleibt
17500).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 5a, 5b, 5c SH-GG in der Fassung ab 30. 12. 2026 (Sätze, Kinder, Integration, Höchstgrenzen) | `shgg_alle_zuschlaege_ergeben_allgemeine_sozialhilfe`, `shgg_oesterreicher_ohne_erwerb_82_6`, `shgg_kinder_mindest_hoechst`, `shgg_schutz_kann_deckel_sprengen`

set_option autoImplicit false

namespace AustrianLawLean.SHGG.Saetze2027

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Anteil in Zehntausendsteln des Basiswerts (Netto-Ausgleichszulagenrichtsatz, Cent), abgerundet. -/
def anteil (basis z : Nat) : Nat := basis * z / 10000

/-- Stellung einer volljährigen Person im Haushalt (§ 5 Abs 3 Z 1 und 2). -/
inductive Stellung where
  /-- Alleinstehend oder alleinerziehend. -/
  | allein
  /-- In Haushaltsgemeinschaft lebende volljährige Person. -/
  | imHaushalt
  /-- Ab der dritten leistungsberechtigten Person und gegenüber einer anderen im Haushalt unterhaltsberechtigt. -/
  | abDritterUnterhaltsberechtigt
  deriving DecidableEq, Repr

/-- § 5 Abs 3 Z 2 lit b: Die 45 % gelten nur, wenn die Person ab der dritten Stelle und unterhaltsberechtigt ist, sonst 70 %.
    `stelle` zählt die leistungsberechtigten Volljährigen im Haushalt ab eins. -/
def stellungImHaushalt (stelle : Nat) (unterhaltsberechtigt : Bool) : Stellung :=
  if 3 ≤ stelle ∧ unterhaltsberechtigt = true then .abDritterUnterhaltsberechtigt else .imHaushalt

/-- § 5 Abs 3 Z 1 und 2: allgemeine Sozialhilfe in Zehntausendsteln.
    @key 20010649/p5/abs3/satz1
    @key 20010649/p5/abs3/z2 -/
def allgemein : Stellung → Nat
  | .allein => 10000
  | .imHaushalt => 7000
  | .abDritterUnterhaltsberechtigt => 4500

/-- § 5 Abs 3 Z 3 lit a: Mindestsatz je minderjähriger Person bei `k` Minderjährigen im Haushalt.
    @key 20010649/p5/abs3/z3/lita
    @key 20010649/p5/abs3/z3/satz1 -/
def mindestJeKind (k : Nat) : Nat :=
  if k = 0 then 0 else if k = 1 then 2500 else if k = 2 then 2000 else if k = 3 then 1500 else if k = 4 then 1250 else 1200

/-- § 5 Abs 3 Z 3 lit b: Höchstsatz des `i`-ten Kindes (ab eins).
    @key 20010649/p5/abs3/z3/litb -/
def hoechstDesKindes (i : Nat) : Nat := if i = 0 then 0 else if i ≤ 4 then 2500 else 1200

/-- Höchstsumme für `k` Minderjährige. -/
def hoechstKinder (k : Nat) : Nat := if k ≤ 4 then k * 2500 else 10000 + (k - 4) * 1200

/-- Mindestsumme für `k` Minderjährige. -/
def mindestKinder (k : Nat) : Nat := k * mindestJeKind k

/-- § 5 Abs 4: die Summe für die Kinder wird rechnerisch gleichmäßig verteilt (ohne den Behinderungszuschlag). -/
def jeKind (summe kinder : Nat) : Nat := summe / kinder

/-- § 5 Abs 3 Z 4: Zuschläge für Alleinerziehende (12, 9, 6, dann je 3 %), zwingend.
    @key 20010649/p5/abs3/z4/satz1 -/
def zuschlagAlleinerziehend (kinder : Nat) : Nat :=
  if kinder = 0 then 0 else if kinder = 1 then 1200 else if kinder = 2 then 2100 else if kinder = 3 then 2700
  else 2700 + 300 * (kinder - 3)

/-- § 5 Abs 3 Z 4: alleinerziehend ist, wer mit mindestens einer unterhaltsberechtigten minderjährigen Person lebt und niemandem
    sonst außer deren Geschwistern. -/
def alleinerziehend (minderjaehrigeUnterhaltsberechtigt sonstigePersonen : Nat) : Bool :=
  decide (1 ≤ minderjaehrigeUnterhaltsberechtigt) && decide (sonstigePersonen = 0)

/-- § 5 Abs 3 Z 5 mit Schlussteil: 18 % je Person mit Behinderung (§ 40 BBG oder erhöhte Familienbeihilfe), außer das Land gewährt
    wegen der Behinderung mehr.
    @key 20010649/p5/abs3/z4/z5
    @key 20010649/p5/abs3/z4/s1 -/
def zuschlagBehinderung (behindertenPassOderErhoehteFamilienbeihilfe hoehereLandesleistung : Bool) : Nat :=
  if behindertenPassOderErhoehteFamilienbeihilfe && !hoehereLandesleistung then 1800 else 0

/-- § 5 Abs 2 Satz 5 und 6: darf der Betrag (oder der Mindestsatz) unterschritten werden?
    @key 20010649/p5/abs2/satz5
    @key 20010649/p5/abs2/satz6 -/
def unterschreitungZulaessig (bedarfGedeckt ausDrittleistungOderEigenMittelnDeckbar sanktion : Bool) : Bool :=
  bedarfGedeckt || ausDrittleistungOderEigenMittelnDeckbar || sanktion

/-- § 5 Abs 6: Wohnkostenpauschale: Wird der Wohnbedarf mit Sachleistung bis 70 % der Bemessungsgrundlage gedeckt, ist er mit 40 %
    bewertet, und 60 % bleiben; darüber gilt die Regel nicht (`none`). Das Land ‚kann‘ sie vorsehen.
    @key 20010649/p5/abs6/satz2
    @key 20010649/p5/abs6/satz3 -/
def wohnkostenpauschaleGeld (bemessungsgrundlage sachleistungWohnen : Nat) : Option Nat :=
  if sachleistungWohnen ≤ anteil bemessungsgrundlage 7000 then some (anteil bemessungsgrundlage 6000) else none

/-- Beispiele: Kinder, Zuschläge, Unterschreitung, Wohnkostenpauschale. -/
example :
    stellungImHaushalt 3 true = .abDritterUnterhaltsberechtigt ∧ stellungImHaushalt 2 true = .imHaushalt ∧
    stellungImHaushalt 3 false = .imHaushalt ∧
    mindestJeKind 0 = 0 ∧ mindestJeKind 1 = 2500 ∧ mindestJeKind 2 = 2000 ∧ mindestJeKind 3 = 1500 ∧ mindestJeKind 4 = 1250 ∧
    mindestJeKind 5 = 1200 ∧ mindestJeKind 9 = 1200 ∧
    hoechstDesKindes 0 = 0 ∧ hoechstDesKindes 4 = 2500 ∧ hoechstDesKindes 5 = 1200 ∧
    hoechstKinder 1 = 2500 ∧ hoechstKinder 4 = 10000 ∧ hoechstKinder 5 = 11200 ∧ jeKind (hoechstKinder 5) 5 = 2240 ∧
    zuschlagAlleinerziehend 0 = 0 ∧ zuschlagAlleinerziehend 1 = 1200 ∧ zuschlagAlleinerziehend 2 = 2100 ∧
    zuschlagAlleinerziehend 3 = 2700 ∧ zuschlagAlleinerziehend 4 = 3000 ∧
    alleinerziehend 1 0 = true ∧ alleinerziehend 0 0 = false ∧ alleinerziehend 2 1 = false ∧
    zuschlagBehinderung true false = 1800 ∧ zuschlagBehinderung true true = 0 ∧ zuschlagBehinderung false false = 0 ∧
    unterschreitungZulaessig false false false = false ∧ unterschreitungZulaessig true false false = true ∧
    unterschreitungZulaessig false true false = true ∧ unterschreitungZulaessig false false true = true ∧
    wohnkostenpauschaleGeld 100000 70000 = some 60000 ∧ wohnkostenpauschaleGeld 100000 70001 = none ∧
    anteil 100000 8260 = 82600 := by
  decide

/-- Bei fünf Kindern liegt der Höchstsatz zusammen bei 112 %, der Mindestsatz bei 60 %. -/
theorem shgg_kinder_mindest_hoechst :
    mindestKinder 5 = 6000 ∧ hoechstKinder 5 = 11200 ∧ mindestKinder 1 = 2500 ∧ hoechstKinder 1 = 2500 := by
  decide

/-- Die Mindestsumme für die Kinder ist nie höher als die Höchstsumme (bis zu zwanzig Kinder). -/
example : ((List.range 21).all fun k => decide (mindestKinder k ≤ hoechstKinder k)) = true := by decide

/-! ## Grundleistung – Integration (§ 5a) und Zuschläge (§§ 5b, 5c) -/

/-- § 5a Abs 1 Satz 2: ‚in das Erwerbsleben integriert‘: aktuell vollversichert tätig oder 13 Wochen (Antrag vor dem 25. Geburtstag)
    beziehungsweise 26 Wochen (ab 25) ausgeübt.
    @key 20010649/p5a/abs1/satz2 -/
def erwerbsIntegriert (aktuellVollversichert : Bool) (wochen alterBeiAntrag : Nat) : Bool :=
  aktuellVollversichert || decide ((if alterBeiAntrag < 25 then 13 else 26) ≤ wochen)

/-- Welche Bemessung gilt. -/
inductive Bemessung where
  /-- Allgemeine Sozialhilfe (§ 5 Abs 3). -/
  | allgemein
  /-- Grundleistung für Personen mit Pflichten nach § 18 IntG (§ 5a Abs 2). -/
  | grundMitIntegrationspflicht
  /-- Grundleistung für Personen ohne Pflichten nach § 18 IntG (§ 5a Abs 3). -/
  | grundOhneIntegrationspflicht
  /-- Nicht aus dem Text zu entnehmen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 5a Abs 1: `ausgenommen`: vom Einsatz der Arbeitskraft nach § 6a Abs 2 ausgenommen (`SHGG.Pflichten2027.befreit`);
    `integrationspflicht`: Pflichten nach § 18 IntG; `erwerb`: `erwerbsIntegriert`. Gesellschaftlich integriert ist, wer diesen
    Pflichten nicht (mehr) unterliegt.
    @key 20010649/p5a/abs1/satz1
    @key 20010649/p5a/abs1/satz4 -/
def bemessung (ausgenommen : Wertung) (integrationspflicht erwerb : Bool) : Bemessung :=
  match ausgenommen with
  | .ja => .allgemein
  | .offen => .offen
  | .nein =>
      if integrationspflicht then (if erwerb then .offen else .grundMitIntegrationspflicht)
      else if erwerb then .allgemein else .grundOhneIntegrationspflicht

/-- § 5a Abs 2: Grundleistung mit Integrationspflicht.
    @key 20010649/p5a/abs2/satz1
    @key 20010649/p5a/abs2/z2 -/
def grundMit : Stellung → Nat
  | .allein => 7000
  | .imHaushalt => 4900
  | .abDritterUnterhaltsberechtigt => 3150

/-- § 5a Abs 3: Grundleistung ohne Integrationspflicht.
    @key 20010649/p5a/abs3/satz1
    @key 20010649/p5a/abs3/z2 -/
def grundOhne : Stellung → Nat
  | .allein => 8260
  | .imHaushalt => 5782
  | .abDritterUnterhaltsberechtigt => 3717

/-- § 5c Abs 1: Zuschlag für gesellschaftliche Integration.
    @key 20010649/p5c/abs1/satz1
    @key 20010649/p5c/abs1/z2 -/
def zuschlagGesellschaft : Stellung → Nat
  | .allein => 1260
  | .imHaushalt => 882
  | .abDritterUnterhaltsberechtigt => 567

/-- § 5c Abs 2: Zuschlag für Erwerbsintegration.
    @key 20010649/p5c/abs2/satz1
    @key 20010649/p5c/abs2/z2 -/
def zuschlagErwerb : Stellung → Nat
  | .allein => 1740
  | .imHaushalt => 1218
  | .abDritterUnterhaltsberechtigt => 783

/-- § 5c Abs 3: Höhe des Erwerbszuschlags. Mit Integrationspflicht ohne Zuschlag für gesellschaftliche Integration: die Differenz
    zwischen Grundleistung und allgemeiner Sozialhilfe.
    @key 20010649/p5c/abs3 -/
def erwerbszuschlagHoehe (s : Stellung) (integrationspflicht hatGesellschaftszuschlag : Bool) : Nat :=
  if integrationspflicht && !hatGesellschaftszuschlag then allgemein s - grundMit s else zuschlagErwerb s

/-- § 5b Abs 2: gebührt der Zuschlag für gesellschaftliche Integration? Er setzt die Integrationspflicht voraus; mit bestandenen
    Maßnahmen (lit a) ja, mit Integrationserklärung und Teilnahme (lit b) frühestens drei Monate nach Antrag; ‚jedenfalls‘ lässt den
    Rest offen.
    @key 20010649/p5b/abs2/satz1
    @key 20010649/p5b/abs2/lita
    @key 20010649/p5b/abs2/litb
    @key 20010649/p5b/abs2/s1 -/
def gesellschaftsZuschlag (integrationspflicht massnahmenPositivErfuellt erklaerungUnterzeichnet teilnahmeOderAusnahme : Bool)
    (monateSeitAntrag : Nat) : Wertung :=
  if !integrationspflicht then .nein
  else if massnahmenPositivErfuellt then .ja
  else if erklaerungUnterzeichnet && teilnahmeOderAusnahme then (if 3 ≤ monateSeitAntrag then .ja else .nein)
  else .offen

/-- § 5b Abs 3: Zuschlag für Erwerbsintegration: Bezug einer Grundleistung, effektive Teilnahme an zugewiesenen Maßnahmen, die die
    Arbeitskraft wesentlich (mindestens halbe Normalarbeitszeit) in Anspruch nehmen und mindestens drei Monate dauern.
    @key 20010649/p5b/abs3/satz1 -/
def erwerbsZuschlag (beziehtGrundleistung zugewiesen effektiv : Bool) (wesentlich : Wertung)
    (massnahmeStunden normalStunden dauerMonate : Nat) : Wertung :=
  if !beziehtGrundleistung || !zugewiesen || !effektiv then .nein
  else if 2 * massnahmeStunden < normalStunden || dauerMonate < 3 then .nein
  else wesentlich

/-- Beispiele: Personenkreis der Grundleistung und Zuschläge. -/
example :
    erwerbsIntegriert true 0 40 = true ∧ erwerbsIntegriert false 13 24 = true ∧ erwerbsIntegriert false 12 24 = false ∧
    erwerbsIntegriert false 25 25 = false ∧ erwerbsIntegriert false 26 25 = true ∧
    bemessung .ja false false = .allgemein ∧ bemessung .offen false false = .offen ∧
    bemessung .nein true false = .grundMitIntegrationspflicht ∧ bemessung .nein true true = .offen ∧
    bemessung .nein false true = .allgemein ∧ bemessung .nein false false = .grundOhneIntegrationspflicht ∧
    gesellschaftsZuschlag false true true true 12 = .nein ∧ gesellschaftsZuschlag true true false false 0 = .ja ∧
    gesellschaftsZuschlag true false true true 3 = .ja ∧ gesellschaftsZuschlag true false true true 2 = .nein ∧
    gesellschaftsZuschlag true false false true 9 = .offen ∧
    erwerbsZuschlag true true true .ja 20 40 3 = .ja ∧ erwerbsZuschlag true true true .ja 19 40 3 = .nein ∧
    erwerbsZuschlag true true true .ja 20 40 2 = .nein ∧ erwerbsZuschlag false true true .ja 20 40 3 = .nein ∧
    erwerbsZuschlag true false true .ja 20 40 3 = .nein ∧ erwerbsZuschlag true true false .ja 20 40 3 = .nein ∧
    erwerbsZuschlag true true true .offen 20 40 3 = .offen ∧
    erwerbszuschlagHoehe .allein true false = 3000 ∧ erwerbszuschlagHoehe .allein true true = 1740 ∧
    erwerbszuschlagHoehe .allein false false = 1740 := by
  decide

/-- Für jede Stellung im Haushalt ergeben Grundleistung und beide Zuschläge genau die allgemeine Sozialhilfe, ohne
    Integrationspflicht die Grundleistung und der Erwerbszuschlag. -/
theorem shgg_alle_zuschlaege_ergeben_allgemeine_sozialhilfe (s : Stellung) :
    grundMit s + zuschlagGesellschaft s + zuschlagErwerb s = allgemein s ∧
    grundOhne s + zuschlagErwerb s = allgemein s ∧
    grundMit s + erwerbszuschlagHoehe s true false = allgemein s := by
  cases s <;> decide

/-- Eine Österreicherin oder ein Österreicher, 30 Jahre alt, arbeitsfähig, ohne aktuelle Arbeit und mit 25 Wochen Erwerb, fällt nach
    dem Grundsatz in die Grundleistung von 82,6 %; mit 26 Wochen in die allgemeine Sozialhilfe. -/
theorem shgg_oesterreicher_ohne_erwerb_82_6 :
    bemessung .nein false (erwerbsIntegriert false 25 30) = .grundOhneIntegrationspflicht ∧
    grundOhne .allein = 8260 ∧
    bemessung .nein false (erwerbsIntegriert false 26 30) = .allgemein := by
  decide

/-! ## Höchstgrenze für die Volljährigen eines Haushalts (§ 5 Abs 5, § 5a Abs 4, § 5c Abs 4) -/

/-- Welche Leistungen im Haushalt vorkommen. -/
structure Haushalt where
  /-- Mindestens eine Person bezieht allgemeine Sozialhilfe. -/
  allgemeine : Bool
  /-- Mindestens eine Person mit Grundleistung nach § 5a Abs 2. -/
  grundMitPflicht : Bool
  /-- Mindestens eine Person mit Grundleistung nach § 5a Abs 3. -/
  grundOhnePflicht : Bool
  /-- Mindestens eine Person mit Zuschlag nach § 5b Abs 2. -/
  zuschlagGesellschaft : Bool
  /-- Mindestens eine Person mit Zuschlag nach § 5b Abs 3. -/
  zuschlagErwerb : Bool
  /-- Mindestens eine Person mit beiden Zuschlägen. -/
  beideZuschlaege : Bool

/-- Höchstgrenze in Zehntausendsteln des Basiswerts: 175 %; 122,5 % nur Grundleistungen mit Integrationspflicht; 144,55 % mit einer
    Grundleistung nach Abs 3; mit Zuschlägen 148,75 %, mit Erwerbszuschlag 170,8 %, mit beiden bei einer Person 175 %.
    @key 20010649/p5/abs5/satz1
    @key 20010649/p5a/abs4
    @key 20010649/p5c/abs4 -/
def deckel (h : Haushalt) : Nat :=
  if h.beideZuschlaege then 17500
  else if h.zuschlagErwerb then 17080
  else if h.zuschlagGesellschaft then 14875
  else if h.grundOhnePflicht then 14455
  else if h.grundMitPflicht && !h.allgemeine then 12250
  else 17500

/-- Geschützter Teil einer Geldleistung: ganz bei Behinderung (Z 5) und Befreiten (§ 6a Abs 2), sonst bis 20 % des Basiswerts.
    @key 20010649/p5/abs5/satz3 -/
def geschuetzt (basis leistung : Nat) (ausgenommen : Bool) : Nat :=
  if ausgenommen then leistung else min leistung (anteil basis 2000)

/-- Kann die Summe der Leistungen (Liste aus Betrag und Ausnahme) auf die Grenze `grenze` (Cent) gekürzt werden? Nein, wenn die
    geschützten Teile allein schon darüber liegen; dann widersprechen sich die beiden Vorgaben. -/
def kuerzbarAufGrenze (basis grenze : Nat) (leistungen : List (Nat × Bool)) : Bool :=
  decide ((leistungen.map fun p => geschuetzt basis p.1 p.2).sum ≤ grenze)

private def nurAllgemein : Haushalt :=
  { allgemeine := true, grundMitPflicht := false, grundOhnePflicht := false, zuschlagGesellschaft := false, zuschlagErwerb := false,
    beideZuschlaege := false }

/-- Jede Grenze kommt vor. -/
example :
    deckel nurAllgemein = 17500 ∧
    deckel { nurAllgemein with allgemeine := false, grundMitPflicht := true } = 12250 ∧
    deckel { nurAllgemein with grundMitPflicht := true } = 17500 ∧
    deckel { nurAllgemein with grundOhnePflicht := true } = 14455 ∧
    deckel { nurAllgemein with zuschlagGesellschaft := true } = 14875 ∧
    deckel { nurAllgemein with zuschlagErwerb := true } = 17080 ∧
    deckel { nurAllgemein with zuschlagGesellschaft := true, zuschlagErwerb := true } = 17080 ∧
    deckel { nurAllgemein with beideZuschlaege := true } = 17500 ∧
    geschuetzt 100000 30000 false = 20000 ∧ geschuetzt 100000 30000 true = 30000 ∧ geschuetzt 100000 10000 false = 10000 := by
  decide

/-- Neun Volljährige mit je 20 % des Basiswerts (1 000 Euro Basis): zusammen 1 800 Euro, mehr als 175 %; nichts davon ist kürzbar. -/
theorem shgg_schutz_kann_deckel_sprengen :
    kuerzbarAufGrenze 100000 (anteil 100000 17500) (List.replicate 9 (20000, false)) = false ∧
    kuerzbarAufGrenze 100000 (anteil 100000 17500) (List.replicate 8 (20000, false)) = true := by
  decide


/-- Werte zwischen den Stufen und die Grenze selbst. -/
example :
    mindestKinder 2 = 4000 ∧ mindestKinder 3 = 4500 ∧ mindestKinder 4 = 5000 ∧
    zuschlagAlleinerziehend 0 = 0 ∧ zuschlagAlleinerziehend 1 = 1200 ∧ zuschlagAlleinerziehend 2 = 2100 ∧
    zuschlagAlleinerziehend 3 = 2700 ∧ zuschlagAlleinerziehend 4 = 3000 ∧ zuschlagAlleinerziehend 5 = 3300 ∧
    kuerzbarAufGrenze 100000 20000 [(20000, false)] = true ∧ kuerzbarAufGrenze 100000 19999 [(20000, false)] = false := by
  decide

end AustrianLawLean.SHGG.Saetze2027
