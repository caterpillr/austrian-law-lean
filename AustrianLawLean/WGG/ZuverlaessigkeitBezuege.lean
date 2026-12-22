import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Zuverlässigkeit, Vergütungen und Anstellungsverträge (§§ 24, 24a, 25, 26 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 24 (`NOR40216889`), § 24a (`NOR40244837`), § 25 (`NOR40216890`), § 26 (`NOR40216891`).

Zitate:
* **§ 24 WGG:**
  * § 24 Abs 1 Satz 1: „Es dürfen keine Tatsachen vorliegen, welche die Annahme rechtfertigen, daß ein dem satzungsmäßigen Zweck oder den guten Sitten entsprechender Geschäftsbetrieb nicht stattfindet oder nicht stattfinden wird.“
  * § 24 Abs 1 Satz 2: „Im Vorstand, im Aufsichtsrat, als Geschäftsführer, Prokurist oder Handlungsbevollmächtigter der Bauvereinigung dürfen nur Personen tätig sein, bei denen keine Tatsachen vorliegen, die Zweifel an ihrer geschäftlichen Zuverlässigkeit rechtfertigen.“
  * § 24 Abs 1 Satz 3: „Mit einer Organwalterschaft dürfen nur Personen betraut werden, die nach ihrer Ausbildung, ihrer beruflichen sowie bisherigen Tätigkeit bei gemeinnützigen Bauvereinigungen Gewähr für eine ordnungsmäßige Aufgabenerfüllung bieten.“
  * § 24 Abs 2 Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft kann durch Verordnung Richtlinien zu erlassen, die unter Berücksichtigung insbesondere der branchenüblichen Verhältnisse aber auch der in anderen Regelungsbereichen und Branchen festgelegten Anforderungen Vorschriften über die persönliche Eignung und Zuverlässigkeit des in Abs. 1 genannten Personenkreises zu enthalten haben.“
  * § 24 Abs 2 Satz 2: „Dabei können auch nähere Regelungen über branchen- oder unternehmensintern umzusetzende Maßnahmen zur Durchsetzung dieser Voraussetzungen getroffen werden.“
  * § 24 Abs 2 Satz 3: „In den Richtlinien sind auch Vorgaben über branchen- oder unternehmensintern umzusetzende Maßnahmen zugunsten einer verantwortungsvollen Unternehmensführung und -kontrolle sowie Vorgaben über Regelungen zur Einhaltung besonderer ethischer Standards zu treffen.“
  * § 24 Abs 2 Satz 4: „Vor Erlassung der Verordnung ist auch jeder Revisionsverband im Sinne des § 5 Abs. 1 anzuhören.“
* **§ 24a WGG:**
  * § 24a Abs 1: „Die Bezirksverwaltungsbehörden, in Gebieten von Gemeinden, für die Landespolizeidirektionen zugleich Sicherheitsbehörde erster Instanz sind, diese, haben als Sicherheitsbehörden bei der gemäß den §§ 3 Abs. 1 und 24 Abs. 1 vorgeschriebenen Überprüfung der Zuverlässigkeit mitzuwirken.“
  * § 24a Abs 2: „Die Behörden gemäß Abs. 1 sind ermächtigt, personenbezogene Daten, die sie bei der Vollziehung von Bundes- oder Landesgesetzen ermittelt haben, zu verarbeiten und Daten, die Bedenken an der geschäftlichen Zuverlässigkeit im Sinne des § 24 der betroffenen Personen begründen, den Aufsichtsbehörden gemäß § 29 mitzuteilen.“
* **§ 25 WGG:**
  * § 25 Satz 1: „Sämtliche Vergütungen, Aktiv- und Pensionsbezüge sowie Reisegebühren für die Mitglieder des Vorstandes, Geschäftsführer, Mitglieder des Aufsichtsrates und für Angestellte gemeinnütziger Bauvereinigungen sowie deren Beteiligungsgesellschaften müssen in einem angemessenen Verhältnis zur finanziellen Leistungskraft der Unternehmen, zum Umfang ihrer Bau- und Verwaltungstätigkeit sowie den Bezugsobergrenzen gemäß § 26 stehen.“
  * § 25 Satz 2: „Bei der Anschaffung von Dienstkraftwägen sind die jeweils geltenden Vorschriften gemäß der PKW-Angemessenheitsverordnung, BGBl. II Nr. 466/2004, anzuwenden.“
* **§ 26 WGG:**
  * § 26 Satz 1: „Für Anstellungsverträge bei Bestellung von neuen Mitgliedern des Vorstands sowie von neuen Geschäftsführern gemeinnütziger Bauvereinigungen sind § 7 Abs. 1 Z 2 Stellenbesetzungsgesetz, BGBl. I Nr. 26/1998, sowie die §§ 2 und 3 Bundes-Vertragsschablonenverordnung, BGBl. II Nr. 254/1998, in den jeweils geltenden Fassungen sinngemäß anzuwenden.“
  * § 26 Satz 2: „Bestehende Anstellungsverträge können wahlweise unter Anwendung von §§ 25 und 26 in der aktuellen Fassung umgestellt werden.“

**§ 39 WGG** (`NOR40268886`), Übergang zu §§ 25 und 26:
* § 39 Abs 4: „Verträge, welche die im Abs. 1 angeführten Bauvereinigungen vor dem 1. Jänner 1979 mit ihren Funktionären (Mitgliedern der Organe) über Entschädigungen und Reisegebühren oder mit ihren Angestellten über Dienstbezüge, Gebühren und Ruhegenüsse abgeschlossen haben, werden durch die §§ 25 und 26 nicht berührt.“
* § 39 Abs 37 Satz 4: „§ 26, idF BGBl. I Nr. 69/2018, ist auf alle vor Inkrafttreten des § 26, idF BGBl. I Nr. 85/2019, abgeschlossenen Vereinbarungen weiterhin mit der Maßgabe anzuwenden, als bei Mehrfachtätigkeiten eines Vorstandsmitgliedes oder Geschäftsführers die Anwendung der erhöhten Betragsgrenzen gemäß § 26 Abs. 4 für sämtliche Tätigkeiten in einer (oder mehreren) gemeinnützigen Bauvereinigung(en) und ihren Gesellschaften gemäß § 7 Abs. 4 oder Abs. 4b gilt.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §24“, „§24a“, „§25“ (je 0 Treffer), „§26“ (1 Treffer, gelesen). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

Nicht übernommen:
* OGH **RS0059221** (zu § 26 in einer früheren Fassung, 1964): Mitgliedsbeiträge und Prüfungsgebühren des Revisionsverbandes; keine Regel des geltenden § 26.

## Spannungen

**Wortlautfragen:**
* § 25 verlangt ein angemessenes Verhältnis zu den ‚Bezugsobergrenzen gemäß § 26‘; der geltende § 26 nennt keine Beträge oder Obergrenzen (`NOR40216891`). Nach § 39 Abs 37 Satz 4 gilt § 26 idF BGBl I Nr 69/2018 samt den dort erhöhten Betragsgrenzen für die früher abgeschlossenen Vereinbarungen weiter; für später abgeschlossene nennt der geltende § 26 keine. Wie der Verweis für sie zu lesen ist, entscheidet das Modell nicht.
* § 24 Abs 1 Satz 3 spricht von ‚Organwalterschaft‘, ohne Prokuristen und Handlungsbevollmächtigte einzuordnen.
* § 39 Abs 4 nennt Angestelltenverträge ‚über Dienstbezüge, Gebühren und Ruhegenüsse‘ und Funktionärsverträge über Entschädigungen; das Modell unterscheidet sie nicht.

## Befunde

* **Verweis ins Leere:** § 25 verweist auf Obergrenzen, die der geltende § 26 nicht enthält; im Modell ist die Einhaltung einer Obergrenze Eingabe (`angemessenNach25`).

**Annahmen:** Zweifel, Gewähr und Angemessenheit sind Wertungen; der Tag des Vertragsabschlusses und die Umstellung sind Eingaben. § 39 Abs 4 wird für die Verträge gerechnet, nicht für die Anschaffung von Dienstkraftwagen (§ 25 Satz 2), die kein solcher Vertrag ist.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026 (nach der Behebung der Review-Befunde): 87 Mutanten, 85 gültig, 84 getötet, 1 überlebt, 2 ungültig. Überlebt ist eine gleichwertige Vertauschung in einer Und-Verknüpfung; für `geschaeftsbetrieb24` ein eigener Mutant, getötet.

## Nicht modelliert

* @nicht-modelliert p24/abs2/satz1: Verordnungsermächtigung für Richtlinien zur persönlichen Eignung und Zuverlässigkeit.
* @nicht-modelliert p24/abs2/satz2: Ermächtigung zu näheren Regelungen in der Verordnung.
* @nicht-modelliert p24/abs2/satz3: Inhaltsvorgabe an die Richtlinien ohne eigene Rechtsfolge.
* § 39 Abs 4a (Fassung BGBl Nr 800/1993) und die Maßgabe zu Mehrfachtätigkeiten in Abs 37 Satz 4 (Altfassung des § 26). § 39 Abs 4a betrifft § 26 idF BGBl Nr 800/1993, nicht die geltende Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 24a, 25, 26 WGG | `betrauung24_grenzen`, `sicherheitsbehoerde24a_faelle`, `verguetung25_faelle`, `schablonen26_faelle`, `regime26_faelle`

namespace AustrianLawLean.WGG.ZuverlaessigkeitBezuege

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## § 24: Geschäftsbetrieb und Zuverlässigkeit -/

/-- Funktionen bei einer Bauvereinigung. -/
inductive Funktion24 where
  | vorstand
  | aufsichtsrat
  | geschaeftsfuehrer
  | prokurist
  | handlungsbevollmaechtigter
  | sonstige
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Satz 1: Es dürfen keine Tatsachen vorliegen, die die Annahme rechtfertigen, ein satzungs- und sittenmäßiger Geschäftsbetrieb
    finde nicht statt; ob Tatsachen das rechtfertigen, ist Wertung.

    @key p24/abs1/satz1 -/
def geschaeftsbetrieb24 (tatsachenRechtfertigenAnnahme : Wertung) : Wertung := Wertung.nicht tatsachenRechtfertigenAnnahme

/-- § 24 Abs 1 Satz 2: die genannten Funktionen. -/
def genannteFunktion24 : Funktion24 → Bool
  | .vorstand | .aufsichtsrat | .geschaeftsfuehrer | .prokurist | .handlungsbevollmaechtigter => true
  | .sonstige => false

/-- § 24 Abs 1 Satz 3: Organwalter: Vorstand, Aufsichtsrat und Geschäftsführer; für Prokuristen und Handlungsbevollmächtigte sagt der Text
    nicht, ob sie eine Organwalterschaft haben (none). -/
def organwalter24 : Funktion24 → Option Bool
  | .vorstand | .aufsichtsrat | .geschaeftsfuehrer => some true
  | .prokurist | .handlungsbevollmaechtigter | .sonstige => none

/-- § 24 Abs 1 Satz 2 und 3: ‚nur Personen‘ sind notwendige Bedingungen: nein bei Zweifeln an der geschäftlichen Zuverlässigkeit in einer
    genannten Funktion oder bei fehlender Gewähr eines Organwalters; sonst nicht entschieden.

    @key p24/abs1/satz2 p24/abs1/satz3 -/
def betrauung24 (f : Funktion24) (zweifelTatsachen gewaehr : Wertung) : Wertung :=
  if genannteFunktion24 f && zweifelTatsachen == .ja then .nein
  else if organwalter24 f == some true && gewaehr == .nein then .nein
  else .offen

/-! ## § 24a: Sicherheitsbehörden -/

/-- Die mitwirkende Behörde. -/
inductive Sicherheitsbehoerde24a where
  | bezirksverwaltungsbehoerde
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- § 24a Abs 1: Bezirksverwaltungsbehörde, in Gebieten, für die die Landespolizeidirektion zugleich Sicherheitsbehörde erster Instanz ist,
    diese. -/
def mitwirkendeBehoerde24a (lpdIstErsteInstanz : Bool) : Sicherheitsbehoerde24a :=
  if lpdIstErsteInstanz then .landespolizeidirektion else .bezirksverwaltungsbehoerde

/-- Die Prüfungen, bei denen nach § 24a Abs 1 mitzuwirken ist. -/
inductive Zuverlaessigkeitspruefung where
  | paragraf3Abs1
  | paragraf24Abs1
  | sonstige
  deriving DecidableEq, Repr

/-- § 24a Abs 1: Mitwirkung bei der nach §§ 3 Abs 1 und 24 Abs 1 vorgeschriebenen Überprüfung der Zuverlässigkeit.

    @key p24a/abs1 -/
def mitwirkungGeboten24a : Zuverlaessigkeitspruefung → Wertung
  | .paragraf3Abs1 | .paragraf24Abs1 => .ja
  | .sonstige => .offen

/-- § 24a Abs 2: Die Behörden sind ermächtigt, bei der Vollziehung ermittelte Daten zu verarbeiten und Daten, die Bedenken an der
    geschäftlichen Zuverlässigkeit begründen (Wertung), den Aufsichtsbehörden nach § 29 mitzuteilen.

    @key p24a/abs2 -/
def mitteilungErmaechtigt24a (beiVollziehungErmittelt : Bool) (begruendetBedenken : Wertung) (anAufsichtsbehoerde : Bool) : Wertung :=
  if beiVollziehungErmittelt && anAufsichtsbehoerde then (match begruendetBedenken with | .ja => .ja | _ => .offen) else .offen

/-! ## § 26 mit § 39 Abs 4 und 37: welche Regel gilt -/

/-- § 39 Abs 4: Verträge der in § 39 Abs 1 genannten Bauvereinigungen aus der Zeit vor dem 1. Jänner 1979 berühren die §§ 25 und 26 nicht.

    @key p39/abs4 -/
def unberuehrtNach39Abs4 (bauvereinigungNach39Abs1 : Bool) (abschluss : Datum) : Bool :=
  bauvereinigungNach39Abs1 && Datum.lt abschluss ⟨1979, 1, 1⟩

/-- Welche Regel für einen Anstellungsvertrag gilt. -/
inductive Regime26 where
  | nichtBeruehrt
  | altfassung69Von2018
  | geltendeFassung
  deriving DecidableEq, Repr

/-- Die eine Entscheidung über das zeitliche Regime, die §§ 25 und 26 lesen. § 26 Satz 2 mit § 39 Abs 4 und Abs 37 Satz 4: Ein umgestellter
    Vertrag folgt den §§ 25 und 26 der geltenden Fassung; ein alter Vertrag nach § 39 Abs 4 bleibt unberührt; ein vor Inkrafttreten des § 26
    idF BGBl I Nr 85/2019 (1. August 2019, RIS-Metadaten `NOR40216891`) geschlossener folgt weiter § 26 idF BGBl I Nr 69/2018 (nicht
    gerechnet).

    @key p26/t1/satz2 p39/abs37/satz4 -/
def regime26 (umgestellt bauvereinigungNach39Abs1 : Bool) (abschluss : Datum) : Regime26 :=
  if umgestellt then .geltendeFassung
  else if unberuehrtNach39Abs4 bauvereinigungNach39Abs1 abschluss then .nichtBeruehrt
  else if Datum.lt abschluss ⟨2019, 8, 1⟩ then .altfassung69Von2018
  else .geltendeFassung

/-! ## § 25: Vergütungen -/

/-- Die in § 25 genannten Personen. -/
inductive Person25 where
  | vorstandsmitglied
  | geschaeftsfuehrerin
  | aufsichtsratsmitglied
  | angestellte
  | sonstige
  deriving DecidableEq, Repr

/-- Die Unternehmen, für die § 25 gilt. -/
inductive Unternehmen25 where
  | bauvereinigung
  | beteiligungsgesellschaft
  | sonstiges
  deriving DecidableEq, Repr

/-- § 25 Satz 1: Sind die Vergütungen, Aktiv- und Pensionsbezüge und Reisegebühren dieser Person erfasst? Nein: der Vertrag ist nach § 39
    Abs 4 nicht berührt (`regime26`). -/
def erfasstNach25 (r : Regime26) (p : Person25) (u : Unternehmen25) : Wertung :=
  if r == .nichtBeruehrt then .nein
  else if p != .sonstige && u != .sonstiges then .ja else .offen

/-- § 25 Satz 1: angemessenes Verhältnis zur finanziellen Leistungskraft, zum Umfang der Bau- und Verwaltungstätigkeit und zu den
    Bezugsobergrenzen nach § 26 (alle drei nötig; die ersten beiden sind Wertungen, die Obergrenze ist Eingabe: der geltende § 26 nennt
    keine). Für einen nach § 39 Abs 4 nicht berührten Vertrag sagt § 25 nichts (offen).

    @key p25/t1/satz1 -/
def angemessenNach25 (r : Regime26) (leistungskraft umfang obergrenzeGewahrt : Wertung) : Wertung :=
  if r == .nichtBeruehrt then .offen else Wertung.und leistungskraft (Wertung.und umfang obergrenzeGewahrt)

/-- § 25 Satz 2: Bei Anschaffung von Dienstkraftwagen gelten die Vorschriften der PKW-Angemessenheitsverordnung.

    @key p25/t1/satz2 -/
def pkwVerordnungAnzuwenden25 (dienstkraftwagenAnschaffung : Bool) : Wertung := if dienstkraftwagenAnschaffung then .ja else .offen

/-! ## § 26: Anstellungsverträge -/

/-- § 26 Satz 1: Für Anstellungsverträge bei Bestellung neuer Vorstandsmitglieder und neuer Geschäftsführer sind § 7 Abs 1 Z 2
    Stellenbesetzungsgesetz und §§ 2, 3 Bundes-Vertragsschablonenverordnung sinngemäß anzuwenden. Nein: nach § 39 Abs 4 nicht berührt;
    offen: es gilt die nicht gerechnete Altfassung (`regime26`).

    @key p26/t1/satz1 -/
def schablonenAnzuwenden26 (r : Regime26) (neueBestellung : Bool) (p : Person25) : Wertung :=
  match r with
  | .nichtBeruehrt => .nein
  | .altfassung69Von2018 => .offen
  | .geltendeFassung => if neueBestellung && (p == .vorstandsmitglied || p == .geschaeftsfuehrerin) then .ja else .offen

/-! ## Sätze -/

/-- Zuverlässigkeit: Zweifel schließen in jeder genannten Funktion aus, fehlende Gewähr nur bei Organwaltern; keine Freigabe aus dem Fehlen
    der Mängel. -/
theorem betrauung24_grenzen :
    betrauung24 .vorstand .ja .ja = .nein ∧ betrauung24 .prokurist .ja .ja = .nein ∧
    betrauung24 .handlungsbevollmaechtigter .ja .ja = .nein ∧ betrauung24 .aufsichtsrat .nein .nein = .nein ∧
    betrauung24 .geschaeftsfuehrer .nein .nein = .nein ∧ betrauung24 .prokurist .nein .nein = .offen ∧
    betrauung24 .handlungsbevollmaechtigter .nein .nein = .offen ∧ betrauung24 .sonstige .ja .nein = .offen ∧
    betrauung24 .vorstand .nein .ja = .offen ∧ betrauung24 .vorstand .offen .ja = .offen ∧
    geschaeftsbetrieb24 .ja = .nein ∧ geschaeftsbetrieb24 .nein = .ja ∧ geschaeftsbetrieb24 .offen = .offen ∧
    organwalter24 .vorstand = some true ∧ organwalter24 .prokurist = none ∧ organwalter24 .handlungsbevollmaechtigter = none ∧
    organwalter24 .sonstige = none := by decide

/-- Sicherheitsbehörden: die LPD nur in ihrem Gebiet; Mitwirkung bei den zwei Prüfungen; Mitteilung bei allen Merkmalen. -/
theorem sicherheitsbehoerde24a_faelle :
    mitwirkendeBehoerde24a true = .landespolizeidirektion ∧ mitwirkendeBehoerde24a false = .bezirksverwaltungsbehoerde ∧
    mitwirkungGeboten24a .paragraf3Abs1 = .ja ∧ mitwirkungGeboten24a .paragraf24Abs1 = .ja ∧ mitwirkungGeboten24a .sonstige = .offen ∧
    mitteilungErmaechtigt24a true .ja true = .ja ∧ mitteilungErmaechtigt24a false .ja true = .offen ∧
    mitteilungErmaechtigt24a true .ja false = .offen ∧ mitteilungErmaechtigt24a true .nein true = .offen := by decide

/-- § 25: Personen und Unternehmen; alle drei Verhältnisse nötig; Dienstkraftwagen. -/
theorem verguetung25_faelle :
    erfasstNach25 .geltendeFassung .vorstandsmitglied .bauvereinigung = .ja ∧
    erfasstNach25 .altfassung69Von2018 .angestellte .beteiligungsgesellschaft = .ja ∧
    erfasstNach25 .geltendeFassung .aufsichtsratsmitglied .bauvereinigung = .ja ∧
    erfasstNach25 .geltendeFassung .geschaeftsfuehrerin .bauvereinigung = .ja ∧
    erfasstNach25 .geltendeFassung .sonstige .bauvereinigung = .offen ∧ erfasstNach25 .geltendeFassung .angestellte .sonstiges = .offen ∧
    erfasstNach25 .nichtBeruehrt .vorstandsmitglied .bauvereinigung = .nein ∧
    angemessenNach25 .geltendeFassung .ja .ja .ja = .ja ∧ angemessenNach25 .altfassung69Von2018 .nein .ja .ja = .nein ∧
    angemessenNach25 .geltendeFassung .ja .nein .ja = .nein ∧ angemessenNach25 .geltendeFassung .ja .ja .nein = .nein ∧
    angemessenNach25 .geltendeFassung .ja .ja .offen = .offen ∧ angemessenNach25 .nichtBeruehrt .ja .ja .ja = .offen ∧
    angemessenNach25 .nichtBeruehrt .nein .nein .nein = .offen ∧
    pkwVerordnungAnzuwenden25 true = .ja ∧ pkwVerordnungAnzuwenden25 false = .offen := by decide

/-- § 26 Satz 1 nur bei Neubestellung von Vorstand oder Geschäftsführung, und nur im Regime der geltenden Fassung. -/
theorem schablonen26_faelle :
    schablonenAnzuwenden26 .geltendeFassung true .vorstandsmitglied = .ja ∧
    schablonenAnzuwenden26 .geltendeFassung true .geschaeftsfuehrerin = .ja ∧
    schablonenAnzuwenden26 .geltendeFassung true .angestellte = .offen ∧
    schablonenAnzuwenden26 .geltendeFassung true .aufsichtsratsmitglied = .offen ∧
    schablonenAnzuwenden26 .geltendeFassung false .vorstandsmitglied = .offen ∧
    schablonenAnzuwenden26 .altfassung69Von2018 true .vorstandsmitglied = .offen ∧
    schablonenAnzuwenden26 .nichtBeruehrt true .vorstandsmitglied = .nein := by decide

/-- Übergang: Grenztage 1. Jänner 1979 und 1. August 2019 beidseitig, der erste nur für Bauvereinigungen nach Abs 1; Umstellung führt immer
    zur geltenden Fassung. -/
theorem regime26_faelle :
    regime26 false true ⟨1978, 12, 31⟩ = .nichtBeruehrt ∧ regime26 false true ⟨1979, 1, 1⟩ = .altfassung69Von2018 ∧
    regime26 false false ⟨1978, 12, 31⟩ = .altfassung69Von2018 ∧ regime26 false false ⟨2019, 7, 31⟩ = .altfassung69Von2018 ∧
    regime26 false false ⟨2019, 8, 1⟩ = .geltendeFassung ∧ regime26 true true ⟨1978, 12, 31⟩ = .geltendeFassung := by decide

end AustrianLawLean.WGG.ZuverlaessigkeitBezuege
