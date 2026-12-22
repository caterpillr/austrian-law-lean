import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.MRG.Hauptmietzinserhoehung
import AustrianLawLean.WEG.NutzflaecheNutzwert

/-!
# Aufteilung der Gesamtkosten nach Nutzflächen und Nutzwerten (§ 16 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 16 (`NOR40030013`).

Zitate:
* **§ 16 WGG:**
  * § 16 Abs 1: „Der Anteil eines Miet- oder sonstigen Nutzungsgegenstandes an den Gesamtkosten des Hauses bestimmt sich nach dem Verhältnis der Nutzfläche des Miet- oder sonstigen Nutzungsgegenstandes zur Nutzfläche aller in Bestand oder sonstige Nutzung gegebenen oder hiezu geeigneten Wohnungen, Wohnräume und sonstigen Räumlichkeiten des Hauses.“
  * § 16 Abs 2 Satz 1: „Die Nutzfläche, die in Quadratmetern auszudrücken ist, ist die gesamte Bodenfläche einer Wohnung oder einer sonstigen Räumlichkeit abzüglich der Wandstärken und der im Verlauf der Wände befindlichen Durchbrechungen (Ausnehmungen).“
  * § 16 Abs 2 Satz 2: „Keller- und Dachbodenräume, soweit sie ihrer Ausstattung nach nicht für Wohn- oder Geschäftszwecke geeignet sind, sowie Treppen, offene Balkone und Terrassen sind bei der Berechnung der Nutzfläche nicht zu berücksichtigen; das gleiche gilt für die in § 2 Abs. 3 WEG 2002 sonst genannten Teile der Liegenschaft, die im Zubehör-Wohnungseigentum stehen können, sowie für Ein- oder Abstellplätze für Kraftfahrzeuge.“
  * § 16 Abs 2 Satz 3: „Veränderungen der Nutzfläche auf Grund baulicher Maßnahmen des Mieters oder sonstigen Nutzungsberechtigten im Inneren des Miet- oder sonstigen Nutzungsgegenstandes einschließlich der Verglasung von Balkonen bleiben bis zur Beendigung seines Miet- oder sonstigen Nutzungsverhältnisses unberücksichtigt.“
  * § 16 Abs 2 Satz 4: „Die Nutzfläche ist auf Grund des behördlich genehmigten Bauplans zu berechnen, es sei denn, daß eine Abweichung vom behördlich genehmigten Bauplan erwiesen wird; in diesem Fall ist die Nutzfläche nach dem Naturmaß zu berechnen.“
  * § 16 Abs 2 Satz 5: „Bei Gebäuden, für die die Baubewilligung nach dem 1. Jänner 1985 erteilt wurde, ist die Nutzfläche auf Grund des baubehördlich genehmigten Bauplans zu berechnen, es sei denn, daß dies nicht möglich ist oder eine Abweichung vom behördlich genehmigten Bauplan um mehr als 3 vH erwiesen wird; in diesen Fällen ist die Nutzfläche nach dem Naturmaß zu berechnen.“
  * § 16 Abs 3: „Der Anteil eines Miet- oder sonstigen Nutzungsgegenstandes an den Gesamtkosten der Baulichkeit oder an einem oder mehreren Entgeltsbestandteilen im Sinne des § 14 Abs. 1, aber auch an den neben dem Entgelt vom Mieter oder sonstigen Nutzungsberechtigten zu erbringenden Beträgen (§ 14 Abs. 1 dritter Satz) kann von der Bauvereinigung abweichend von der Regelung des Abs. 1 auch im Verhältnis des Nutzwertes im Sinne des § 2 Abs. 8 WEG 2002 des Miet- oder Nutzungsgegenstandes zur Summe der Nutzwerte aller Miet- oder sonstigen Nutzungsgegenstände festgelegt werden.“
  * § 16 Abs 4 Satz 1: „Der Nutzwert ist auf Antrag der Bauvereinigung vom Gericht festzusetzen.“
  * § 16 Abs 4 Satz 2: „Die §§ 8 bis 10 WEG 2002 sind anzuwenden.“
  * § 16 Abs 5 Satz 1: „Von einem Aufteilungsschlüssel gemäß Abs. 1 und 3 kann abgewichen werden“
  * § 16 Abs 5 Z 1: „durch schriftliche Vereinbarung zwischen der Bauvereinigung und allen Mietern oder sonstigen Nutzungsberechtigten,“
  * § 16 Abs 5 Z 2 Satz 1: „hinsichtlich des nach Abs. 3 festgelegten Anteils auch durch Entscheidung des Gerichts auf Antrag der Bauvereinigung oder eines Mieters oder sonstigen Nutzungsberechtigten, wenn sich der Anteil durch Vorgänge, die einer baubehördlichen Bewilligung bedürfen, oder durch Veränderung der Zuschläge oder Abstriche für werterhöhende oder wertvermindernde Unterschiede um mindestens 5 vH ändert.“
  * § 16 Abs 5 Z 2 Satz 2: „Der Antrag kann bis zum Ablauf eines Jahres nach Eintritt der Rechtskraft der baubehördlichen Bewilligung oder der tatsächlichen Änderung gestellt werden.“
  * § 16 Abs 5a: „Besteht zumindest an einer Wohnung oder sonstigen selbständigen Räumlichkeit des Hauses Wohnungseigentum (§ 2 Abs. 1 WEG 2002), so bedarf eine nach Wohnungseigentumsbegründung geschlossene Vereinbarung (Abs. 5 Z 1) auch der Zustimmung aller Wohnungseigentümer des Hauses, sofern für sie dieser Verteilungsschlüssel gemäß § 32 Abs. 1 zweiter Satz WEG 2002 maßgeblich ist.“
  * § 16 Abs 6 Satz 1: „Bei einzelnen Betriebskostenarten und bei den Kosten für gemeinschaftliche Anlagen, ausgenommen Heiz- und Warmwasserkosten, kann die Aufteilung durch schriftliche Vereinbarung zwischen der Bauvereinigung und allen Mietern oder sonstigen Nutzungsberechtigten nach dem Verhältnis der unterschiedlichen Nutzungsmöglichkeiten erfolgen.“
  * § 16 Abs 6 Satz 2: „Die Heiz- und Warmwasserkosten sind, soweit nicht das Heizkostenabrechnungsgesetz, BGBl. Nr. 827/1992, in der jeweils geltenden Fassung anzuwenden ist, nach dem Verhältnis der unterschiedlichen Nutzungsmöglichkeiten aufzuteilen.“
  * § 16 Abs 7 Satz 1: „Wenn einzelne Aufwendungen vom Verbrauch abhängig sind und die Anteile der Miet- oder sonstigen Nutzungsgegenstände des Hauses am Gesamtverbrauch mit wirtschaftlich vernünftigem Kostenaufwand durch Meßvorrichtungen ermittelt werden können, kann durch schriftliche Vereinbarung zwischen der Bauvereinigung und einer Mehrheit von mindestens zwei Dritteln der Mieter oder sonstigen Nutzungsberechtigten – berechnet nach der Anzahl der in Bestand oder sonstige Nutzung gegebenen Miet- oder sonstigen Nutzungsgegenstände – des Hauses eine Aufteilung dieser Aufwendungen nach den Verbrauchsanteilen festgelegt werden.“
  * § 16 Abs 7 Satz 2: „Bei Vorliegen einer solchen Vereinbarung hat jeder Mieter oder sonstige Nutzungsberechtigte die Erfassung der Verbrauchsanteile in seinem Miet- oder sonstigen Nutzungsgegenstand zu dulden.“
  * § 16 Abs 7 Satz 3: „Konnten trotz zumutbarer Bemühungen Verbrauchsanteile nicht erfaßt werden, so sind sie, sofern dies dem Stand der Technik entspricht, durch rechnerische Verfahren zu ermitteln; die Nutzfläche, für die auf diese Weise die Verbrauchsanteile ermittelt werden, darf 20 vH nicht übersteigen.“
  * § 16 Abs 7 Satz 4: „Der Teil der Aufwendungen, der dem auf die allgemeinen Teile des Hauses entfallenden Verbrauchsanteil zuzuordnen ist, ist nach dem Verhältnis der Nutzflächen im Sinn des Abs. 1 aufzuteilen.“
  * § 16 Abs 7 Satz 5: „Die Bauvereinigung kann für diese Aufwendungen eine vom Kalenderjahr abweichende Abrechnungsperiode in der Dauer von zwölf Monaten vorsehen.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §16“ (15 Treffer, erste 10 gelesen). Art 1 § 16 (`NOR40030013`), nicht § 16 eines Änderungsgesetzes. VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0069885** (`ECLI:AT:OGH0002:1986:RS0069885`, 5Ob26/85; 2024-04-16): »nur ein an einer Seite offener sonst aber an fünf Seiten von Mauerwerk oder ähnlich massiver Begrenzungswand umgebener Raum (Loggia) bei der Nutzungsflächenberechnung einzubeziehen« (`Nutzflaechenschluessel.zaehlt`; die Definition der Loggia nennt auch RS0069968.)
* OGH **RS0069968** (`ECLI:AT:OGH0002:1986:RS0069968`, 5Ob26/85; 2024-04-16): »Unter einer in die Nutzfläche einzurechnenden "Loggia" wird ein nach vorne offener« (Loggia als zählender Raum.)
* OGH **RS0131747** (`ECLI:AT:OGH0002:2017:RS0131747`, 5Ob107/17x; 2017-11-20): »Die Anordnung des § 16 Abs 4 WGG ist teleologisch auf den Fall zu reduzieren, dass noch kein Wohnungseigentum an der Liegenschaft begründet ist.« (`Nutzflaechenschluessel.nutzwertquelle`.)
* OGH **RS0132142** (`ECLI:AT:OGH0002:2018:RS0132142`, 5Ob18/18k; 2018-06-12): »ist im WGG daher – anders als im MRG und WEG – die Befreiung von Liftkosten mangels Nutzungsmöglichkeit nicht möglich.« (`Nutzflaechenschluessel.liftkostenbefreiung`.)
* OGH **RS0125523** (`ECLI:AT:OGH0002:2009:RS0125523`, 5Ob128/09y; 2009-11-10): »Die Kosten für den Energieaufwand zur Beseitigung von Schnee und Glatteis auf Außenstiegen (Beheizung der Außenstiegen) sind nicht« (`Nutzflaechenschluessel.heizmassstab`.)
* OGH **RS0105705** (`ECLI:AT:OGH0002:1996:RS0105705`, 5Ob2248/96s; 2014-09-26): »§ 16 nF WGG ist noch strikter im Sinne einer taxativen Aufzählung möglicher Abweichungen gefaßt.« (`Nutzflaechenschluessel.Weg`; der sonstige Weg wirkt nicht.)
* OGH **RS0113520** (`ECLI:AT:OGH0002:2000:RS0113520`, 5Ob197/99b; 2014-09-26): »Dabei muss aber jede Vereinbarung den gesamten Schlüssel (oder einen einheitlichen Berechnungsmodus) aufweisen« (Summenvereinbarung; zur früheren Fassung, `Nutzflaechenschluessel.vereinbarungWirksam`.)

Nicht übernommen:
* OGH **RS0069814**, **RS0129714**: Begriff des vermietbaren Raums und des Hauses nach § 17 MRG; im Modell ist die Eignung bzw. Zugehörigkeit Eingabe.
* OGH **RS0115312**: Abweichungen nach § 14 Abs 1 WGG in der Fassung vor dem 3. WÄG.

## Spannungen

### Nutzwerte bei bestehendem Wohnungseigentum
**Art:** Höchstgericht

**Wortlaut:** § 16 Abs 4 „Der Nutzwert ist auf Antrag der Bauvereinigung vom Gericht festzusetzen.“ (`NOR40030013`)

**Rechtsprechung:** OGH RS0131747: »Die Anordnung des § 16 Abs 4 WGG ist teleologisch auf den Fall zu reduzieren, dass noch kein Wohnungseigentum an der Liegenschaft begründet ist.«

**Modell:** Bei Wohnungseigentum gelten dessen Nutzwerte (`Nutzflaechenschluessel.nutzwertquelle`).

**Wortlautfragen:**
* Satz 4 lässt jede erwiesene Abweichung zum Naturmaß führen, Satz 5 (nach dem 1. Jänner 1985) erst eine von mehr als 3 vH; § 17 Abs 3 MRG regelt die Grundregel umgekehrt (dort ist das Naturmaß der Ausgang).
* Ob die 5 vH des Abs 5 Z 2 vom bisherigen Anteil gerechnet sind oder Prozentpunkte meinen, sagt der Text nicht; das Modell rechnet relativ.
* Abs 4 nennt nur die Bauvereinigung als Antragstellerin, ohne andere auszuschließen.

## Übergangsrecht (§ 39, `NOR40268886`)

* **§ 39 Abs 8 Z 1 WGG** (vor Inkrafttreten des WGG bezogene oder benützungsbewilligte Baulichkeiten): „auf Miet- und sonstige Nutzungsverträge über Wohnungen und Geschäftsräume finden § 14 Abs. 1 Z 1, 2 und 8 und § 16 Abs. 1 über die Verhältnismäßigkeit nach Nutzflächen keine Anwendung;“
* **§ 39 Abs 25 WGG** (Hausbesorger):
  * § 39 Abs 25 Satz 1: „Solange auf Grund eines vor dem 1. Juli 2000 eingegangenen und nach dem 30. Juni 2000 weiter aufrechten Dienstverhältnisses nach dem Hausbesorgergesetz eine Wohnung des Hauses als Hausbesorgerdienstwohnung benützt wird, zählt diese Wohnung zu den allgemeinen Teilen des Hauses im Sinne des § 14a Abs. 2 Z 1 und des § 16 Abs. 7 vierter Satz und hat die Nutzfläche dieser Wohnung im Sinn des § 16 Abs. 1 außer Betracht zu bleiben.“
  * § 39 Abs 25 Satz 2: „Die diesbezüglich durch die Beendigung des Dienstverhältnisses eintretende Änderung ist erst ab der dieser Beendigung nachfolgenden Abrechnungsperiode wirksam.“

## Befunde

* **Kein Anteil für Ungeeignetes (`anteile_im_musterhaus`):** Nur gegebene oder geeignete Gegenstände zählen in die Bezugsfläche.
* **Wege des Abs 5 (`vereinbarung_merkmale`, `gerichtsweg_grenzen`):** Nach Abs 5 kann von den Schlüsseln der Abs 1 und 3 durch Vereinbarung aller oder, für den Nutzwertschlüssel, durch das Gericht abgewichen werden. Abs 6 (Nutzungsmöglichkeiten) und Abs 7 (Verbrauch, zwei Drittel) sind eigene Wege und von `abweichungWirksam` nicht erfasst.
* **Altbauten und Hausbesorgerwohnung (`hausbesorgerwohnung_grenzen`):** § 39 Abs 8 Z 1 und Abs 25.
* **Zwei Drittel (`abs7_grenzen`):** nach der Zahl der Gegenstände, wie § 17 Abs 1a MRG.

**Annahmen:** Flächen in Hundertstel Quadratmetern bzw. Quadratzentimetern, Beträge in Cent, abgerundet. Das Fristende des Abs 5 Z 2 rückt nach der Verfahrens- oder Zivilrechtsregel (offen bei Divergenz); der Ausgangstag (Rechtskraft oder tatsächliche Änderung) ist Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 145 Mutanten, 132 gültig, 129 getötet, 3 überlebt, 13 ungültig. Überlebt sind gleichwertige Mutationen (Vergleich bei Gleichheit ohne Differenz, Reihenfolge von Und). Sätze über die Funktionen des MRG-Moduls brechen nicht an Mutanten dieses Moduls. Die drei Definitionen ohne gültigen Mutanten mit eigenen Mutanten geprüft (getötet).

Nach der Behebung der Review-Befunde (22. Dezember 2026, `tools/mutiere.py -j 1`, nur die geänderten Definitionen): 6 gültig, 6 getötet.

**Übergangsrecht (Annahmen):**
* § 16 Abs 5a: Abrechnungsperiode beginnt nach dem 31. Dezember 1997 (Art 4 Abs 1b, 1l).
* § 16 Abs 2: Die Fassung gilt, wenn die Entscheidung erster Instanz nicht bis 31. Dezember 1999 ergangen ist (Art 9 Z 6); heute
  ohne Bedeutung, nicht geprüft.

## Nicht modelliert

* Das Verfahren nach § 22, die Berechnung der Nutzwerte nach §§ 8 bis 10 WEG (siehe `WEG.NutzflaecheNutzwert`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 WGG, OGH RS0131747, RS0069885, RS0132142, RS0125523, RS0105705, RS0113520 | `anteile_im_musterhaus`, `hausbesorgerwohnung_grenzen`, `allgemeiner_anteil_nie_ueber`, `grundlage_grenzen`, `vereinbarung_merkmale`, `gerichtsweg_grenzen`, `abs7_grenzen`

namespace AustrianLawLean.WGG.Nutzflaechenschluessel

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)
open AustrianLawLean.MRG.Hauptmietzinserhoehung (Raumart zaehltZurNutzflaeche kostenanteil massgeblicheNutzflaeche
  Berechnungsgrundlage verbrauchsaufteilungVereinbart rechnerischErmittelbar abrechnungsperiodeZulaessig)

/-! ## § 16 Abs 1: Anteil nach der Nutzfläche -/

/-- Ein Miet- oder sonstiger Nutzungsgegenstand: Fläche (Hundertstel m²) und ob er in Bestand oder sonstige Nutzung gegeben oder hiezu
    geeignet ist. -/
structure Gegenstand where
  flaeche : Nat
  gegebenOderGeeignet : Bool
  /-- Wird in der Abrechnungsperiode als Hausbesorgerdienstwohnung im Sinn des § 39 Abs 25 behandelt (`hausbesorgerwohnungAllgemein`). -/
  hausbesorgerwohnung : Bool
  deriving Repr

/-- § 39 Abs 25: Zählt die Wohnung in der Abrechnungsperiode, die am periodenBeginn beginnt, zu den allgemeinen Teilen? Nur wenn sie als
    Hausbesorgerdienstwohnung benützt wird, das Dienstverhältnis vor dem 1. Juli 2000 einging und nach dem 30. Juni 2000 aufrecht war; nach
    der Beendigung erst ab der folgenden Abrechnungsperiode nicht mehr (Satz 2). ende = none: noch aufrecht.

    @key p39/abs25/satz1 p39/abs25/satz2 -/
def hausbesorgerwohnungAllgemein (beginn : Datum) (ende : Option Datum) (periodenBeginn : Datum) (alsDienstwohnungBenuetzt : Bool) : Bool :=
  alsDienstwohnungBenuetzt && Datum.lt beginn ⟨2000, 7, 1⟩ && match ende with
    | none => true
    | some t => Datum.le ⟨2000, 7, 1⟩ t && Datum.le periodenBeginn t

/-- § 16 Abs 1: die Bezugsfläche: alle in Bestand oder sonstige Nutzung gegebenen oder hiezu geeigneten Gegenstände, ohne die
    Hausbesorgerdienstwohnung des § 39 Abs 25.

    @key p16@NOR40030013/abs1 -/
def gesamtNutzflaeche (l : List Gegenstand) : Nat :=
  ((l.filter fun g => g.gegebenOderGeeignet && !g.hausbesorgerwohnung).map Gegenstand.flaeche).sum

/-- § 16 Abs 1: der Kostenanteil eines Gegenstandes in Cent, gerechnet wie in § 17 Abs 1 MRG (`MRG.Hauptmietzinserhoehung.kostenanteil`,
    abgerundet); ein abweichender Schlüssel ist in § 16 Abs 5 bis 7 gesondert geprüft. Ein nicht einzubeziehender Gegenstand und die
    Hausbesorgerdienstwohnung haben keinen Anteil (none); ebenso bei Altbauten (§ 39 Abs 8 Z 1), wo die Verhältnismäßigkeit nach Nutzflächen
    für Miet- und Nutzungsverträge über Wohnungen und Geschäftsräume nicht gilt (was dort gilt, ist nicht gerechnet). `altbau`: das
    Ergebnis von `WGG.UebergangAltbau.altbau`; gerechnet wird nur bei nein, bei offen ist kein Anteil ausgewiesen (none).

    @key p16@NOR40030013/abs1 -/
def anteil (g : Gegenstand) (alle : List Gegenstand) (gesamtkostenCent : Nat) (altbau : Wertung) : Option Nat :=
  if altbau == .nein && g.gegebenOderGeeignet && !g.hausbesorgerwohnung then
    kostenanteil g.flaeche (gesamtNutzflaeche alle) gesamtkostenCent false
  else none

/-! ## § 16 Abs 2: Nutzfläche -/

/-- Räume und Flächen nach § 16 Abs 2 Satz 2: die Arten des § 17 Abs 2 MRG (`MRG.Hauptmietzinserhoehung.Raumart`) und dazu die nach § 2 Abs 3 WEG 2002 sonst
    zubehörfähigen Teile der Liegenschaft, Ein- oder Abstellplätze und die Loggia (RS0069885: fünfseitig umschlossen, kein offener
    Balkon). -/
inductive Teil where
  | wieMrg (r : Raumart)
  | zubehoerfaehigNachWeg2Abs3
  | abstellplatz
  | loggia
  deriving DecidableEq, Repr

/-- § 16 Abs 2 Satz 2: Was bei der Berechnung zählt.

    @key p16@NOR40030013/abs2/satz2 -/
def zaehlt : Teil → Bool
  | .wieMrg r => zaehltZurNutzflaeche r
  | .zubehoerfaehigNachWeg2Abs3 | .abstellplatz => false
  | .loggia => true

/-- § 16 Abs 2 Satz 1: Die Nutzfläche ist die Bodenfläche abzüglich Wandstärken und Durchbrechungen; gerechnet wie § 17 Abs 2 MRG
    (`MRG.Hauptmietzinserhoehung.nutzflaeche`, gleicher Wortlaut).

    @key p16@NOR40030013/abs2/satz1 -/
theorem nutzflaeche_abzueglich (b w d : Nat) : AustrianLawLean.MRG.Hauptmietzinserhoehung.nutzflaeche b w d = b - w - d := rfl

/-- § 16 Abs 2 Satz 3: Bauliche Maßnahmen des Nutzers bleiben bis zur Beendigung seines Verhältnisses unberücksichtigt, danach zählt die
    neue Fläche (`MRG.Hauptmietzinserhoehung.massgeblicheNutzflaeche`).

    @key p16@NOR40030013/abs2/satz3 -/
theorem massnahme_bis_beendigung (vor nach : Nat) :
    massgeblicheNutzflaeche vor nach true false = vor ∧ massgeblicheNutzflaeche vor nach true true = nach ∧
    massgeblicheNutzflaeche vor nach false false = nach := by simp [massgeblicheNutzflaeche]

/-- Die Unterlagen zur Berechnungsgrundlage: Datum der Baubewilligung, ob eine Berechnung nach dem Bauplan möglich ist, die Fläche laut
    Plan und die erwiesene Naturmaßfläche (none: keine Abweichung erwiesen). -/
structure Planlage where
  baubewilligung : Datum
  bauplanMoeglich : Bool
  bauplanFlaeche : Nat
  erwiesenesNaturmass : Option Nat
  deriving Repr

/-- § 16 Abs 2 Satz 4 und 5: Grundsätzlich der genehmigte Bauplan, bei erwiesener Abweichung das Naturmaß (Satz 4); bei Baubewilligung nach
    dem 1. Jänner 1985 nur bei Unmöglichkeit oder erwiesener Abweichung von mehr als 3 vH (Satz 5). Ohne möglichen Bauplan sagt Satz 4 nichts
    (none). Anders als § 17 Abs 3 MRG (`MRG.Hauptmietzinserhoehung.grundlage`), wo für ältere Bewilligungen das Naturmaß der Ausgang ist.

    @key p16@NOR40030013/abs2/satz4 p16@NOR40030013/abs2/satz5 -/
def grundlage (p : Planlage) : Option Berechnungsgrundlage :=
  let abweichung := p.erwiesenesNaturmass.map fun n =>
    if p.bauplanFlaeche ≤ n then n - p.bauplanFlaeche else p.bauplanFlaeche - n
  if Datum.lt ⟨1985, 1, 1⟩ p.baubewilligung then
    if !p.bauplanMoeglich then some .naturmass
    else match abweichung with
      | some a => if 100 * a > 3 * p.bauplanFlaeche then some .naturmass else some .bauplan
      | none => some .bauplan
  else if !p.bauplanMoeglich then none
  else match abweichung with
    | some a => if a = 0 then some .bauplan else some .naturmass
    | none => some .bauplan

/-! ## § 16 Abs 3 und 4: Nutzwertschlüssel -/

/-- § 16 Abs 3: der Anteil im Verhältnis der Nutzwerte (Ermächtigung der Bauvereinigung); in Cent, abgerundet; ohne Nutzwert oder Summe
    keine Zahl.

    @key p16@NOR40030013/abs3 -/
def anteilNutzwert (nutzwert : Option Nat) (summe : Option Nat) (kostenCent : Nat) : Option Nat :=
  match nutzwert, summe with
  | some w, some s => if s = 0 then none else some (kostenCent * w / s)
  | _, _ => none

/-- Wo die Nutzwerte herkommen. -/
inductive Nutzwertquelle where
  /-- Die dem Wohnungseigentum zugrunde liegenden Nutzwerte (RS0131747). -/
  | ausWohnungseigentum
  /-- Festsetzung durch das Gericht auf Antrag der Bauvereinigung. -/
  | gericht
  deriving DecidableEq, Repr

/-- § 16 Abs 4 Satz 1 mit RS0131747: Besteht Wohnungseigentum, gelten dessen Nutzwerte ohne eigene Festsetzung; sonst setzt das Gericht
    auf Antrag der Bauvereinigung fest.

    @key p16@NOR40030013/abs4/satz1 -/
def nutzwertquelle (wohnungseigentumBegruendet : Bool) : Nutzwertquelle :=
  if wohnungseigentumBegruendet then .ausWohnungseigentum else .gericht

/-- § 16 Abs 4 Satz 1: Wer die Festsetzung beantragen kann: genannt ist die Bauvereinigung; für andere sagt der Satz nichts. -/
inductive Antragsteller where
  | bauvereinigung
  | mieterOderNutzer
  | andere
  deriving DecidableEq, Repr

/-- § 16 Abs 4 Satz 1: Antragsrecht auf Nutzwertfestsetzung.

    @key p16@NOR40030013/abs4/satz1 -/
def antragNutzwert : Antragsteller → Wertung
  | .bauvereinigung => .ja
  | .mieterOderNutzer | .andere => .offen

/-- § 16 Abs 4 Satz 2: Die §§ 8 bis 10 WEG 2002 sind anzuwenden: die Summe der Nutzwerte kommt aus `WEG.NutzflaecheNutzwert.nutzwertSumme`,
    ein Gegenstand ohne Wert macht sie unbestimmt.

    @key p16@NOR40030013/abs4/satz2 -/
def anteilNachFestsetzung (nutzwert : Option Nat) (alleNutzwerte : List (Option Nat)) (kostenCent : Nat) : Option Nat :=
  anteilNutzwert nutzwert (AustrianLawLean.WEG.NutzflaecheNutzwert.nutzwertSumme alleNutzwerte) kostenCent

/-! ## § 16 Abs 5 und 5a: Abweichungen -/

/-- § 16 Abs 5 Z 1 und Abs 5a: die Vereinbarung. jedeEnthaeltGanzenSchluessel ist bei einer Summenvereinbarung aus Einzelvereinbarungen
    nach RS0113520 nötig. -/
structure Vereinbarung where
  schriftlich : Bool
  alleMieterUndNutzer : Bool
  nachWohnungseigentumsbegruendung : Bool
  wohnungseigentumBesteht : Bool
  schluesselFuerWohnungseigentuemerMassgeblich : Bool
  alleWohnungseigentuemerZugestimmt : Bool
  summenvereinbarung : Bool
  jedeEnthaeltGanzenSchluessel : Bool
  deriving Repr

/-- § 16 Abs 5a: Braucht die Vereinbarung auch die Zustimmung aller Wohnungseigentümer?

    Annahme (Übergangsrecht): Abrechnungsperiode beginnt nach dem 31. Dezember 1997 (Art 4 Abs 1b; § 16 Abs 5a idF 2002 ab 1. Juli
    2002, Abs 1l).

    @key p16@NOR40030013/abs5a -/
def zustimmungEigentuemerNoetig (v : Vereinbarung) : Bool :=
  v.wohnungseigentumBesteht && v.nachWohnungseigentumsbegruendung && v.schluesselFuerWohnungseigentuemerMassgeblich

/-- § 16 Abs 5 Z 1 mit Abs 5a: wirksame Abweichung durch Vereinbarung.

    Annahme (Übergangsrecht): wie bei `zustimmungEigentuemerNoetig` (Abrechnungsperiode nach dem 31. Dezember 1997).

    @key p16@NOR40030013/abs5/satz1 p16@NOR40030013/abs5/z1 -/
def vereinbarungWirksam (v : Vereinbarung) : Bool :=
  v.schriftlich && v.alleMieterUndNutzer && (!zustimmungEigentuemerNoetig v || v.alleWohnungseigentuemerZugestimmt)
    && (!v.summenvereinbarung || v.jedeEnthaeltGanzenSchluessel)

/-- Auf welchem Weg abgewichen wird. Nach RS0105705 sind die gesetzlichen Abweichungen abschließend aufgezählt. -/
inductive Weg where
  | vereinbarung (v : Vereinbarung)
  | gericht (antragBauvereinigungOderNutzer : Bool) (nachAbs3Festgelegt : Bool) (bewilligungsbeduerftigerVorgang zuschlaegeGeaendert : Bool)
      (anteilAlt anteilNeu : Nat)
  | sonstiger
  deriving Repr

/-- § 16 Abs 5 Z 2 Satz 1: Änderung des Anteils um mindestens 5 vH, bezogen auf den bisherigen Anteil (Lesart). -/
def mindestensFuenfProzent (alt neu : Nat) : Bool :=
  0 < alt && 100 * (if alt ≤ neu then neu - alt else alt - neu) ≥ 5 * alt

/-- § 16 Abs 5: Ist eine Abweichung von den Schlüsseln der Abs 1 und 3 nach Abs 5 wirksam? Nur Abs 5: Abs 6 und Abs 7 sind eigene Wege
    (`nutzungsschluesselDurchVereinbarung`, `verbrauchsschluessel`); `sonstiger` heißt: kein Weg des Abs 5.

    @key p16@NOR40030013/abs5/satz1 p16@NOR40030013/abs5/z2/satz1 -/
def abweichungWirksam : Weg → Bool
  | .vereinbarung v => vereinbarungWirksam v
  | .gericht antrag abs3 vorgang zuschlaege alt neu =>
    antrag && abs3 && (vorgang || zuschlaege) && mindestensFuenfProzent alt neu
  | .sonstiger => false

/-- § 16 Abs 5 Z 2 Satz 2: Antrag bis zum Ablauf eines Jahres nach Rechtskraft der baubehördlichen Bewilligung oder nach der tatsächlichen
    Änderung (Ausgangstag ab nach dem Anlass).

    @key p16@NOR40030013/abs5/z2/satz2 -/
def antragsEnde (k : Fristkalender) (ab : Datum) : Ende := endeZpoOderZivil k (Datum.plusJahre ab 1)

/-- Ist der Antrag am Tag antrag rechtzeitig? -/
def antragRechtzeitig (k : Fristkalender) (ab antrag : Datum) : Wertung :=
  (antragsEnde k ab).rechtzeitig (Datum.toTag antrag)

/-! ## § 16 Abs 6: Aufteilung nach Nutzungsmöglichkeiten -/

/-- Die Kostenart. -/
inductive Kostenart where
  | betriebskostenart
  | gemeinschaftsanlage
  | heizung
  | warmwasser
  | sonstige
  deriving DecidableEq, Repr

/-- § 16 Abs 6 Satz 1: Vereinbarung aller nach den unterschiedlichen Nutzungsmöglichkeiten: nur für einzelne Betriebskostenarten und
    gemeinschaftliche Anlagen, nicht für Heiz- und Warmwasserkosten; für andere Kosten sagt der Satz nichts.

    @key p16@NOR40030013/abs6/satz1 -/
def nutzungsschluesselDurchVereinbarung (art : Kostenart) (schriftlich alle : Bool) : Wertung :=
  match art with
  | .betriebskostenart | .gemeinschaftsanlage => Wertung.ofBool (schriftlich && alle)
  | .heizung | .warmwasser => .nein
  | .sonstige => .offen

/-- § 16 Abs 6 Satz 2: Maßstab für Heiz- und Warmwasserkosten. -/
inductive Heizmassstab where
  /-- Das Heizkostenabrechnungsgesetz ist anzuwenden (HeizKG). -/
  | heizKostenAbrechnungsgesetz
  | nutzungsmoeglichkeiten
  | offen
  /-- Keine Heiz- oder Warmwasserkosten: der Satz sagt nichts. -/
  | nichtErfasst
  deriving DecidableEq, Repr

/-- § 16 Abs 6 Satz 2; Aufwand, der nicht mit der Wärmeversorgung von Räumen zusammenhängt (etwa Beheizung von Außenstiegen), ist kein
    Heizkostenaufwand (RS0125523).

    @key p16@NOR40030013/abs6/satz2 -/
def heizmassstab (art : Kostenart) (waermeversorgungVonRaeumen : Bool) (heizKgAnwendbar : Wertung) : Heizmassstab :=
  match art with
  | .warmwasser | .heizung =>
    if art == .heizung && !waermeversorgungVonRaeumen then .nichtErfasst
    else match heizKgAnwendbar with
      | .ja => .heizKostenAbrechnungsgesetz
      | .nein => .nutzungsmoeglichkeiten
      | .offen => .offen
  | .betriebskostenart | .gemeinschaftsanlage | .sonstige => .nichtErfasst

/-- RS0132142: Eine Befreiung von Liftkosten wegen fehlender Nutzungsmöglichkeit gibt es im WGG nur im Rahmen einer Vereinbarung nach
    Abs 5 (siehtBefreiungVor: ob die Vereinbarung die Befreiung vorsieht). -/
def liftkostenbefreiung (v : Option Vereinbarung) (siehtBefreiungVor : Bool) : Bool :=
  match v with
  | some v => vereinbarungWirksam v && siehtBefreiungVor
  | none => false

/-! ## § 16 Abs 7: Verbrauchsabhängige Aufteilung -/

/-- § 16 Abs 7 Satz 1: Aufteilung nach Verbrauchsanteilen durch schriftliche Vereinbarung mit mindestens zwei Dritteln der Nutzer nach der
    Zahl der gegebenen Gegenstände (`MRG.Hauptmietzinserhoehung.verbrauchsaufteilungVereinbart`, § 17 Abs 1a MRG gleichen Inhalts); die
    Messbarkeit mit wirtschaftlich vernünftigem Aufwand ist Wertung.

    @key p16@NOR40030013/abs7/satz1 -/
def verbrauchsschluessel (dafuer gesamtGegenstaende : Nat) (schriftlich verbrauchsabhaengig : Bool) (messbarMitVernuenftigemAufwand : Wertung) :
    Wertung :=
  if !(verbrauchsabhaengig && verbrauchsaufteilungVereinbart dafuer gesamtGegenstaende schriftlich true) then .nein
  else messbarMitVernuenftigemAufwand

/-- § 16 Abs 7 Satz 2: Besteht eine solche Vereinbarung, hat jeder Nutzer die Erfassung in seinem Gegenstand zu dulden.

    @key p16@NOR40030013/abs7/satz2 -/
def erfassungDulden (vereinbarungBesteht : Wertung) : Wertung :=
  match vereinbarungBesteht with
  | .ja => .ja
  | .offen => .offen
  | .nein => .offen

/-- § 16 Abs 7 Satz 3: Rechnerische Ermittlung nicht erfasster Anteile: trotz zumutbarer Bemühungen nicht erfasst, Stand der Technik und
    Nutzfläche höchstens 20 vH (`MRG.Hauptmietzinserhoehung.rechnerischErmittelbar`).

    @key p16@NOR40030013/abs7/satz3 -/
def rechnerischZulaessig (erfasst : Bool) (bemuehungenZumutbar standDerTechnik : Wertung) (flaecheRechnerisch gesamtFlaeche : Nat) :
    Wertung :=
  if erfasst || !rechnerischErmittelbar flaecheRechnerisch gesamtFlaeche then .nein
  else Wertung.und bemuehungenZumutbar standDerTechnik

/-- § 16 Abs 7 Satz 4: Der auf die allgemeinen Teile entfallende Verbrauchsanteil wird nach den Nutzflächen des Abs 1 aufgeteilt
    (`Nutzflaechenschluessel.anteil`); der Anteil eines einbezogenen Gegenstands übersteigt den Betrag nie.

    @key p16@NOR40030013/abs7/satz4 -/
theorem allgemeiner_anteil_nie_ueber (g : Gegenstand) (alle : List Gegenstand) (cent a : Nat) (altbau : Wertung)
    (h : anteil g alle cent altbau = some a) (hg : 0 < gesamtNutzflaeche alle) (hn : g.flaeche ≤ gesamtNutzflaeche alle) : a ≤ cent := by
  unfold anteil at h
  split at h
  · exact AustrianLawLean.MRG.Hauptmietzinserhoehung.kostenanteil_nie_ueber_gesamt _ _ _ _ hg hn h
  · exact absurd h (by simp)

/-- § 16 Abs 7 Satz 5: Die vom Kalenderjahr abweichende Abrechnungsperiode dauert zwölf Monate
    (`MRG.Hauptmietzinserhoehung.abrechnungsperiodeZulaessig`).

    @key p16@NOR40030013/abs7/satz5 -/
theorem abrechnungsperiode_zwoelf (monate : Nat) : abrechnungsperiodeZulaessig monate = true ↔ monate = 12 := by
  simp [abrechnungsperiodeZulaessig]

/-! ## Sätze -/

/-- Ein Haus mit 80 m² (gegeben), 40 m² (geeignet) und einem Lager ohne Eignung: Anteile 2 : 1. -/
def musterHaus : List Gegenstand := [⟨8000, true, false⟩, ⟨4000, true, false⟩, ⟨2000, false, false⟩]

/-- Nur gegebene oder geeignete Flächen zählen; der ungeeignete Gegenstand hat keinen Anteil. -/
theorem anteile_im_musterhaus :
    gesamtNutzflaeche musterHaus = 12000 ∧ anteil ⟨8000, true, false⟩ musterHaus 90000 .nein = some 60000 ∧
    anteil ⟨4000, true, false⟩ musterHaus 90000 .nein = some 30000 ∧ anteil ⟨2000, false, false⟩ musterHaus 90000 .nein = none ∧
    anteil ⟨8000, true, false⟩ [] 90000 .nein = none ∧ anteil ⟨8000, true, false⟩ musterHaus 90000 .ja = none ∧
    anteil ⟨8000, true, false⟩ musterHaus 90000 .offen = none := by decide

/-- § 39 Abs 25: Die Dienstwohnung zählt weder zur Bezugsfläche noch hat sie einen Anteil; Dienstbeginn am 30. Juni 2000 erfasst, am 1. Juli
    nicht; nach Beendigung in der Periode noch, in der nächsten nicht. -/
theorem hausbesorgerwohnung_grenzen :
    gesamtNutzflaeche (⟨5000, true, true⟩ :: musterHaus) = 12000 ∧
    anteil ⟨5000, true, true⟩ (⟨5000, true, true⟩ :: musterHaus) 90000 .nein = none ∧
    anteil ⟨8000, true, false⟩ (⟨5000, true, true⟩ :: musterHaus) 90000 .nein = some 60000 ∧
    hausbesorgerwohnungAllgemein ⟨2000, 6, 30⟩ none ⟨2026, 1, 1⟩ true = true ∧
    hausbesorgerwohnungAllgemein ⟨2000, 7, 1⟩ none ⟨2026, 1, 1⟩ true = false ∧
    hausbesorgerwohnungAllgemein ⟨1990, 1, 1⟩ none ⟨2026, 1, 1⟩ false = false ∧
    hausbesorgerwohnungAllgemein ⟨1990, 1, 1⟩ (some ⟨2026, 3, 1⟩) ⟨2026, 1, 1⟩ true = true ∧
    hausbesorgerwohnungAllgemein ⟨1990, 1, 1⟩ (some ⟨2025, 12, 31⟩) ⟨2026, 1, 1⟩ true = false ∧
    hausbesorgerwohnungAllgemein ⟨1990, 1, 1⟩ (some ⟨2026, 1, 1⟩) ⟨2026, 1, 1⟩ true = true ∧
    hausbesorgerwohnungAllgemein ⟨1990, 1, 1⟩ (some ⟨2000, 6, 30⟩) ⟨2000, 1, 1⟩ true = false ∧
    hausbesorgerwohnungAllgemein ⟨1990, 1, 1⟩ (some ⟨2000, 7, 1⟩) ⟨2000, 1, 1⟩ true = true := by decide

/-- Was zählt: Wohnräume und Loggia ja; offener Balkon, Keller, Zubehörfähiges und Abstellplatz nicht. -/
theorem nutzflaeche_merkmale :
    zaehlt (.wieMrg .wohnOderGeschaeft) = true ∧ zaehlt .loggia = true ∧ zaehlt (.wieMrg .offenerBalkon) = false ∧
    zaehlt (.wieMrg .kellerOderDachbodenUngeeignet) = false ∧ zaehlt .zubehoerfaehigNachWeg2Abs3 = false ∧
    zaehlt .abstellplatz = false := by decide

/-- Grenzfälle der Berechnungsgrundlage: 3 vH genau bleibt beim Plan (nach 1985), mehr nicht; vor 1985 genügt jede erwiesene Abweichung. -/
theorem grundlage_grenzen :
    grundlage ⟨⟨1990, 5, 1⟩, true, 10000, some 10300⟩ = some .bauplan ∧
    grundlage ⟨⟨1990, 5, 1⟩, true, 10000, some 10301⟩ = some .naturmass ∧
    grundlage ⟨⟨1990, 5, 1⟩, true, 10000, some 9699⟩ = some .naturmass ∧
    grundlage ⟨⟨1985, 1, 2⟩, true, 10000, some 10001⟩ = some .bauplan ∧
    grundlage ⟨⟨1985, 1, 1⟩, true, 10000, some 10001⟩ = some .naturmass ∧
    grundlage ⟨⟨1985, 1, 1⟩, true, 10000, some 10000⟩ = some .bauplan ∧
    grundlage ⟨⟨1970, 1, 1⟩, true, 10000, none⟩ = some .bauplan ∧
    grundlage ⟨⟨1970, 1, 1⟩, false, 10000, none⟩ = none ∧ grundlage ⟨⟨1990, 1, 1⟩, false, 10000, none⟩ = some .naturmass ∧
    grundlage ⟨⟨1990, 1, 1⟩, true, 10000, none⟩ = some .bauplan ∧
    grundlage ⟨⟨1990, 1, 1⟩, true, 10000, some 9800⟩ = some .bauplan := by decide

/-- Eine vollständige Vereinbarung nach Wohnungseigentumsbegründung mit Zustimmung aller Wohnungseigentümer. -/
def musterVereinbarung : Vereinbarung :=
  { schriftlich := true, alleMieterUndNutzer := true, nachWohnungseigentumsbegruendung := true, wohnungseigentumBesteht := true,
    schluesselFuerWohnungseigentuemerMassgeblich := true, alleWohnungseigentuemerZugestimmt := true, summenvereinbarung := false,
    jedeEnthaeltGanzenSchluessel := false }

/-- Jede Voraussetzung ist einzeln nötig; die Zustimmung der Wohnungseigentümer nur in den Fällen des Abs 5a. -/
theorem vereinbarung_merkmale :
    abweichungWirksam (.vereinbarung musterVereinbarung) = true ∧
    abweichungWirksam (.vereinbarung { musterVereinbarung with schriftlich := false }) = false ∧
    abweichungWirksam (.vereinbarung { musterVereinbarung with alleMieterUndNutzer := false }) = false ∧
    abweichungWirksam (.vereinbarung { musterVereinbarung with alleWohnungseigentuemerZugestimmt := false }) = false ∧
    abweichungWirksam (.vereinbarung { musterVereinbarung with alleWohnungseigentuemerZugestimmt := false, wohnungseigentumBesteht := false }) = true ∧
    abweichungWirksam (.vereinbarung { musterVereinbarung with alleWohnungseigentuemerZugestimmt := false, nachWohnungseigentumsbegruendung := false }) = true ∧
    abweichungWirksam (.vereinbarung { musterVereinbarung with alleWohnungseigentuemerZugestimmt := false, schluesselFuerWohnungseigentuemerMassgeblich := false }) = true ∧
    abweichungWirksam (.vereinbarung { musterVereinbarung with summenvereinbarung := true }) = false ∧
    abweichungWirksam (.vereinbarung { musterVereinbarung with summenvereinbarung := true, jedeEnthaeltGanzenSchluessel := true }) = true ∧
    liftkostenbefreiung (some musterVereinbarung) true = true ∧ liftkostenbefreiung (some musterVereinbarung) false = false ∧
    liftkostenbefreiung none true = false ∧
    liftkostenbefreiung (some { musterVereinbarung with schriftlich := false }) true = false := by decide

/-- Gerichtsweg: Antrag, Anteil nach Abs 3, Anlass und 5 vH (von 1000 auf 1050 oder 950, nicht 1049) sind nötig; sonst kein Weg. -/
theorem gerichtsweg_grenzen :
    abweichungWirksam (.gericht true true true false 1000 1050) = true ∧
    abweichungWirksam (.gericht true true false true 1000 950) = true ∧
    abweichungWirksam (.gericht true true true false 1000 1049) = false ∧
    abweichungWirksam (.gericht true true true false 1000 951) = false ∧
    abweichungWirksam (.gericht false true true false 1000 1100) = false ∧
    abweichungWirksam (.gericht true false true false 1000 1100) = false ∧
    abweichungWirksam (.gericht true true false false 1000 1100) = false ∧
    abweichungWirksam (.gericht true true true false 0 100) = false ∧ abweichungWirksam .sonstiger = false ∧
    mindestensFuenfProzent 1 2 = true ∧ mindestensFuenfProzent 100000 104999 = false ∧ mindestensFuenfProzent 100000 105000 = true := by
  decide

/-- Jahresfrist: ab 14. 6. 2027 bis 14. 6. 2028 (Mittwoch); ab 17. 6. 2027 rückt der Samstag auf Montag, den 19. 6. 2028. -/
theorem antragsfrist_abs5z2 :
    antragsEnde (argKalender .offen) ⟨2027, 6, 14⟩ = .am (Datum.toTag ⟨2028, 6, 14⟩) ∧
    antragsEnde (argKalender .offen) ⟨2027, 6, 17⟩ = .am (Datum.toTag ⟨2028, 6, 19⟩) ∧
    antragRechtzeitig (argKalender .offen) ⟨2027, 6, 14⟩ ⟨2028, 6, 14⟩ = .ja ∧
    antragRechtzeitig (argKalender .offen) ⟨2027, 6, 14⟩ ⟨2028, 6, 15⟩ = .nein := by decide +kernel

/-- Nutzwertschlüssel: 60 von 200; ein fehlender Wert oder die Summe null ergibt keine Zahl; Gerichtsweg nur ohne Wohnungseigentum. -/
theorem nutzwert_anteile16 :
    anteilNachFestsetzung (some 60) [some 60, some 140] 10000 = some 3000 ∧
    anteilNachFestsetzung (some 60) [some 60, none] 10000 = none ∧ anteilNachFestsetzung none [some 60, some 140] 10000 = none ∧
    anteilNutzwert (some 60) (some 0) 10000 = none ∧ nutzwertquelle true = .ausWohnungseigentum ∧ nutzwertquelle false = .gericht ∧
    antragNutzwert .bauvereinigung = .ja ∧ antragNutzwert .mieterOderNutzer = .offen ∧ antragNutzwert .andere = .offen := by decide

/-- Abs 6: Vereinbarung für Betriebskosten ja, für Heizung nie; HeizKG verdrängt, sonst Nutzungsmöglichkeiten. -/
theorem abs6_nutzungsschluessel :
    nutzungsschluesselDurchVereinbarung .betriebskostenart true true = .ja ∧
    nutzungsschluesselDurchVereinbarung .gemeinschaftsanlage true false = .nein ∧
    nutzungsschluesselDurchVereinbarung .betriebskostenart false true = .nein ∧
    nutzungsschluesselDurchVereinbarung .heizung true true = .nein ∧ nutzungsschluesselDurchVereinbarung .warmwasser true true = .nein ∧
    nutzungsschluesselDurchVereinbarung .sonstige true true = .offen ∧
    heizmassstab .heizung true .ja = .heizKostenAbrechnungsgesetz ∧ heizmassstab .heizung true .nein = .nutzungsmoeglichkeiten ∧
    heizmassstab .warmwasser false .nein = .nutzungsmoeglichkeiten ∧ heizmassstab .heizung false .nein = .nichtErfasst ∧
    heizmassstab .heizung true .offen = .offen ∧ heizmassstab .gemeinschaftsanlage true .nein = .nichtErfasst := by decide

/-- Abs 7: zwei Drittel (6 von 9, nicht 5), Schriftform, verbrauchsabhängig; 20 vH genau zulässig, mehr nicht; zwölf Monate. -/
theorem abs7_grenzen :
    verbrauchsschluessel 6 9 true true .ja = .ja ∧ verbrauchsschluessel 5 9 true true .ja = .nein ∧
    verbrauchsschluessel 9 9 false true .ja = .nein ∧ verbrauchsschluessel 9 9 true false .ja = .nein ∧
    verbrauchsschluessel 6 9 true true .offen = .offen ∧ erfassungDulden .ja = .ja ∧ erfassungDulden .nein = .offen ∧
    erfassungDulden .offen = .offen ∧ rechnerischZulaessig false .ja .ja 20 100 = .ja ∧ rechnerischZulaessig false .ja .ja 21 100 = .nein ∧
    rechnerischZulaessig true .ja .ja 10 100 = .nein ∧ rechnerischZulaessig false .offen .ja 10 100 = .offen ∧
    rechnerischZulaessig false .ja .nein 10 100 = .nein := by decide

end AustrianLawLean.WGG.Nutzflaechenschluessel
