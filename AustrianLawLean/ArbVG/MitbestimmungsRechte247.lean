import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ArbVG.Aufsichtsratsentsendung110
import AustrianLawLean.ArbVG.SeGeltung208

/-!
# Kraft Gesetzes: Entsendung, Stimmrecht und Tendenzbetriebe; Verschwiegenheit und Schutz der Vertreter (§§ 247 bis 251 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 247 (`NOR40277167`), § 248 (`NOR40078756`), § 249 (`NOR40053902`), § 250 (`NOR40053903`), § 251 (`NOR40053904`).
Die frühere Fassung von § 247 bis zum 29. Juni 2026 verwies in Abs 1a auf § 110 Abs 2a bis 2d.
Übergang: § 272 Abs 42 ArbVG (Entsendungen nach dem 31. Dezember 2026), davor Abs 32.

Zitate:
* **§ 247 ArbVG:**
  * § 247 Abs 1: „Die Entsendung der österreichischen Mitglieder in den Aufsichts- oder Verwaltungsrat der Europäischen Gesellschaft erfolgt nach Maßgabe des Beschlusses des SE-Betriebsrates über die Verteilung der Sitze gemäß § 234.“
  * § 247 Abs 1a: „Bei der Entsendung der österreichischen Mitglieder in den Aufsichts- oder Verwaltungsrat der Europäischen Gesellschaft ist § 110 Abs. 2a bis 2e sinngemäß anzuwenden.“
  * § 247 Abs 2: „Die Entsendung von Mitgliedern aus Mitgliedstaaten, die eine Entsendung durch das zuständige nationale Organ der Arbeitnehmerschaft nicht vorsehen, in den Aufsichts- oder Verwaltungsrat Europäischer Gesellschaften mit Sitz im Inland hat durch den SE-Betriebsrat zu erfolgen.“
  * § 247 Abs 3: „Die Bekanntgabe der in den Aufsichts- oder Verwaltungsrat der Europäischen Gesellschaft entsendeten Mitglieder hat an den SE-Betriebsrat sowie an das zuständige Organ der Europäischen Gesellschaft zu erfolgen.“
  * § 247 Abs 4: „Die Mitgliedschaft der österreichischen Vertreter im Aufsichts- oder Verwaltungsrat der Europäischen Gesellschaft beginnt mit der Bekanntgabe des Entsendungsbeschlusses (Abs. 2) und endet in den Fällen des § 237 Abs. 5 Z 2 bis 5 sowie im Fall des § 246 Abs. 3.“
* **§ 248 ArbVG:**
  * § 248 Abs 1 Satz 1: „Für die Beschlussfassung über die Bestellung und Abberufung von Mitgliedern des Vorstandes, die Wahl des Aufsichtsratsvorsitzenden und seines ersten Stellvertreters, über die Wahl und Abberufung des Verwaltungsratsvorsitzenden und seines ersten Stellvertreters sowie über die Bestellung und Abberufung geschäftsführender Direktoren gilt § 110 Abs. 3 vierter und fünfter Satz.“
  * § 248 Abs 1 Satz 2: „Im Übrigen haben die Arbeitnehmervertreter im Aufsichts- oder Verwaltungsrat die gleichen Rechte, einschließlich des Stimmrechts, und Pflichten wie die vom zuständigen Organ oder durch die Satzung der Europäischen Gesellschaft bestellten Mitglieder.“
  * § 248 Abs 2: „Für das Recht der Arbeitnehmervertreter auf Sitz und Stimme in Ausschüssen des Aufsichts- oder des Verwaltungsrates gilt § 110 Abs. 4 mit der Maßgabe, dass das Recht der Arbeitnehmervertreter auf Sitz und Stimme nicht für Ausschüsse des Verwaltungsrates gilt, die die Beziehungen zwischen der Gesellschaft und den geschäftsführenden Direktoren regeln, ausgenommen Beschlüsse über die Bestellung und Abberufung von geschäftsführenden Direktoren sowie über die Einräumung von Optionen auf Aktien der Gesellschaft.“
* **§ 249 ArbVG:**
  * § 249 Abs 1: „Auf Europäische Gesellschaften, die unmittelbar den in § 132 Abs. 2 genannten Zwecken dienen, sind die §§ 240 und 241 sowie die Bestimmungen des 3. Abschnittes dieses Hauptstückes insoweit nicht anzuwenden, als es sich um Angelegenheiten handelt, die die politische Richtung dieser Unternehmen beeinflussen.“
  * § 249 Abs 2 Satz 1: „Die §§ 240 und 241 sind auf Unternehmen im Sinne des Abs. 1 aber jedenfalls anzuwenden, soweit sich die Unterrichtung auf grundlegende Änderungen der Organisation, auf die Einführung neuer Arbeits- und Fertigungsverfahren oder auf Massenentlassungen bezieht.“
  * § 249 Abs 2 Satz 2: „§ 240 Abs. 2 ist auf Unternehmen im Sinne der Abs. 1 jedenfalls anzuwenden, soweit sich die Unterrichtung auf die Struktur des Unternehmens sowie seine wirtschaftliche und finanzielle Situation bezieht.“
* **§ 250 ArbVG:**
  * § 250 Abs 1: „Auf die Mitglieder des besonderen Verhandlungsgremiums und des SE-Betriebsrates und auf die sie unterstützenden Sachverständigen sowie auf die Arbeitnehmervertreter, die bei einem Unterrichtungs- und Anhörungsverfahren gemäß § 231 mitwirken, ist § 115 Abs. 4 mit der Maßgabe anzuwenden, dass die sich aus dieser Bestimmung ergebende Verpflichtung auch nach dem Ablauf des Mandates weiter besteht.“
  * § 250 Abs 2: „Die Verpflichtung gemäß Abs. 1 gilt nicht gegenüber den örtlichen Arbeitnehmervertretern, wenn diese auf Grund einer Vereinbarung (§§ 230, 231) oder nach § 242 über den Inhalt der Unterrichtungen und Ergebnisse der Anhörungen zu unterrichten sind.“
* **§ 251 ArbVG:**
  * § 251 Abs 1: „Hinsichtlich der persönlichen Rechte und Pflichten der österreichischen Mitglieder des besonderen Verhandlungsgremiums und des SE-Betriebsrates, der Arbeitnehmervertreter, die an einem Unterrichtungs- und Anhörungsverfahren gemäß § 231 mitwirken, sowie der Arbeitnehmervertreter im Aufsichts- oder Verwaltungsrat der Europäischen Gesellschaft, sind, soweit diese Beschäftigte der Europäischen Gesellschaft, ihrer Tochtergesellschaften oder Betriebe oder einer der beteiligten Gesellschaften oder der betroffenen Tochtergesellschaften sind, die Bestimmungen der §§ 115 Abs. 2 erster Satz und Abs. 3, 116 sowie 120 bis 122 anzuwenden.“
  * § 251 Abs 2: „Unbeschadet des § 118 Abs. 1 hat jedes österreichische Mitglied des SE-Betriebsrates Anspruch auf Freistellung von der Arbeitsleistung zur Teilnahme an Schulungs- und Bildungsveranstaltungen bis zum Höchstausmaß von einer Woche innerhalb einer Funktionsperiode unter Fortzahlung des Entgeltes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz, Rechtssätze mit der Suche ‚ArbVG §…‘: § 247, § 248, § 249, § 250, § 251 (je 0 Treffer; das Suchformat findet nicht jede Entscheidung). Zusätzlich am 26. Dezember 2026 Suche mit Suchworten: ‚Europäische Gesellschaft Mitbestimmung‘ (Justiz, Rechtssätze 0 Treffer; Entscheidungstexte 9, gesichtet, keine zu den §§ 244 bis 272), ‚SE-Betriebsrat‘ (VwGH, Entscheidungstexte 0 Treffer). VfGH nicht abgefragt. Urteile des EuGH nicht geladen und nicht zitiert.

## Befunde

* **Verweis auf § 234 in § 247 Abs 1.** Die österreichischen Mitglieder werden „nach Maßgabe des Beschlusses des SE-Betriebsrates über die
  Verteilung der Sitze gemäß § 234“ entsandt. § 234 regelt die Entsendung in den SE-Betriebsrat; die Verteilung der Sitze im Aufsichts- oder
  Verwaltungsrat beschließt der SE-Betriebsrat nach § 246. Der Wortlaut steht so im authentischen Bundesgesetzblatt (BGBl. I Nr. 82/2004,
  geprüft am 26. Dezember 2026). Das Modell liest den Verweis als Verweis auf den Verteilungsbeschluss nach § 246.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 247 Abs 4 spricht vom „Entsendungsbeschlusses (Abs. 2)“, Abs 2 regelt aber nur die Entsendung aus Mitgliedstaaten ohne Entsendung durch ein
  nationales Organ; österreichische Mitglieder werden nach Abs 1 entsandt.
* § 272 Abs 42 nennt für die neue Fassung von Abs 1a nur ‚Entsendungen in den Aufsichtsrat‘; für den Verwaltungsrat bleibt für Entsendungen vom
  30. Juni bis zum 31. Dezember 2026 offen, welche Fassung gilt.

**Annahmen:**

* §§ 247 bis 249 stehen im 3. Hauptstück: Sie gelten nur kraft Gesetzes, nicht für vereinbarte Vertretungen und Sitze (§ 232 Abs 2).
  §§ 250 und 251 (4. Hauptstück) gelten auch sonst.
* Der VI. Teil gilt seit 8. Oktober 2004 (§ 272 Abs 16). Wo ein Datum Eingabe ist, antworten die Funktionen für frühere Tage nicht
  (`arbvgMbQuotenregime247`, `arbvgMbMitglied247`); Funktionen ohne Datum gelten für Sachverhalte seit diesem Tag.
* Welche Entsendungsorgane ‚neu‘ oder ‚alt‘ wählen, folgt aus dem Datum der Entsendung und der Wahl des Organs (`arbvgMbQuotenregime247`).
* Der Tendenzschutz (§ 249) braucht die Wertung, ob das Unternehmen unmittelbar einer Richtung dient (§ 132 Abs 2); sie ist Eingabe.

## Nicht modelliert

Die Bildungsfreistellung selbst steht bei § 118. Von § 251 Abs 2 wird nur gerechnet, wie viele ganze Wochen einem österreichischen
Mitglied des SE-Betriebsrates noch zustehen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 247 bis 249 (kraft Gesetzes), §§ 250 und 251, § 110, § 272 Abs 32 und 42 ArbVG | `arbvg_mb_247_248_unmoeglich`, `arbvg_mb_247_quote_uebergang`, `arbvg_mb_247_wie_110`, `arbvg_mb_247_entsender`, `arbvg_mb_247_mitgliedschaft`, `arbvg_mb_248_mehrheit`, `arbvg_mb_248_ausschuss`, `arbvg_mb_249_tendenz`, `arbvg_mb_250_verschwiegenheit`, `arbvg_mb_251_schutz`

namespace AustrianLawLean.ArbVG.MitbestimmungsRechte247

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Aufsichtsratsentsendung110 (anzahlVertreter beschlussWirksam ausschussVertreter)

/-! ## Entsendung (§ 247) -/

/-- Organ der Europäischen Gesellschaft, in das entsandt wird. -/
inductive Organ where
  | aufsichtsrat
  | verwaltungsrat
  deriving DecidableEq, Repr

/-- Welche Fassung der Geschlechterquote sinngemäß gilt. -/
inductive Quotenregime where
  /-- § 110 Abs 2a bis 2e in der Fassung BGBl. I Nr. 25/2026. -/
  | neu
  /-- § 110 Abs 2a bis 2d in der Fassung BGBl. I Nr. 104/2017. -/
  | alt
  /-- Keine Quote (Organ der Arbeitnehmerschaft vor 2018 gewählt). -/
  | keine
  /-- Der Text der Übergangsbestimmung nennt nur Entsendungen in den Aufsichtsrat. -/
  | offen
  /-- Entsendung vor dem 8. Oktober 2004: Den VI. Teil gab es noch nicht. -/
  | vorGeltung
  deriving DecidableEq, Repr

/-- **§ 247 Abs 1a mit § 272 Abs 32 und 42:** Entsendungen nach dem 31. Dezember 2026: neue Fassung. Davor die alte, wenn das
    entsendende Organ nach dem 31. Dezember 2017 gewählt wurde. Zwischen 30. Juni und 31. Dezember 2026 sagt Abs 42 nur etwas
    über den Aufsichtsrat; für den Verwaltungsrat ist das offen. Vor dem 8. Oktober 2004 gibt es keine Antwort.
    @key 10008329/p247/abs1a
    @key 10008329/p272/abs32
    @key 10008329/p272/abs42 -/
def arbvgMbQuotenregime247 (organ : Organ) (entsendung wahlOrgan : Datum) : Quotenregime :=
  if Datum.lt entsendung AustrianLawLean.ArbVG.SeGeltung208.seGeltungAb then .vorGeltung
  else if Datum.lt ⟨2026, 12, 31⟩ entsendung then .neu
  else if organ = .verwaltungsrat ∧ Datum.le ⟨2026, 6, 30⟩ entsendung then .offen
  else if Datum.lt ⟨2017, 12, 31⟩ wahlOrgan then .alt
  else .keine

/-- Wer ein Mitglied in das Organ entsendet. -/
inductive Entsender where
  /-- Österreichische Mitglieder: nach der Verteilung der Sitze (Abs 1). -/
  | oesterreich
  /-- Das zuständige nationale Organ der Arbeitnehmerschaft. -/
  | nationalesOrgan
  /-- Der SE-Betriebsrat (Abs 2). -/
  | seBetriebsrat
  /-- Nicht geregelt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 247 Abs 1 und 2:** Österreichische Mitglieder nach der Sitzverteilung; aus einem Staat ohne Entsendung durch ein
    nationales Organ entsendet bei Sitz der SE im Inland der SE-Betriebsrat.
    @key 10008329/p247/abs1
    @key 10008329/p247/abs2 -/
def arbvgMbEntsender247 (oesterreichisch nationaleEntsendung sitzInland : Bool) : Entsender :=
  if oesterreichisch then .oesterreich
  else if nationaleEntsendung then .nationalesOrgan
  else if sitzInland then .seBetriebsrat else .nichtGeregelt

/-- **§ 247 Abs 3:** Die Entsendeten sind dem SE-Betriebsrat und dem zuständigen Organ der SE bekanntzugeben.
    @key 10008329/p247/abs3 -/
def arbvgMbBekanntgabe247 (anSeBetriebsrat anOrganDerSe : Bool) : Bool := anSeBetriebsrat && anOrganDerSe

/-- **§ 247 Abs 4:** Die Mitgliedschaft beginnt mit der Bekanntgabe und endet in den Fällen des § 237 Abs 5 Z 2 bis 5 und des
    § 246 Abs 3 (Tag des Ereignisses: `ende`). Der Ereignistag selbst ist offen; vor dem 8. Oktober 2004 gibt es keine Antwort
    (`offen`).
    @key 10008329/p247/abs4 -/
def arbvgMbMitglied247 (bekanntgabe tag : Datum) (ende : Option Datum) : Wertung :=
  if Datum.lt tag AustrianLawLean.ArbVG.SeGeltung208.seGeltungAb ||
      Datum.lt bekanntgabe AustrianLawLean.ArbVG.SeGeltung208.seGeltungAb then offen
  else if Datum.lt tag bekanntgabe then nein
  else match ende with
    | none => ja
    | some e => if Datum.lt e bekanntgabe then offen else if Datum.lt tag e then ja else if Datum.lt e tag then nein else offen

/-! ## Rechte im Organ (§ 248) -/

/-- Art eines Beschlusses im Organ. -/
inductive Beschlussart where
  | vorstandBestellung
  /-- Wahl des Aufsichtsratsvorsitzenden oder seines ersten Stellvertreters (§ 248 Abs 1 nennt nur die Wahl). -/
  | aufsichtsratsvorsitz
  | verwaltungsratsvorsitz
  | geschaeftsfuehrendeDirektoren
  | sonstiger
  deriving DecidableEq, Repr

/-- Braucht der Beschluss zusätzlich die Mehrheit der Kapitalvertreter? -/
def arbvgMbDoppelt : Beschlussart → Bool
  | .sonstiger => false
  | _ => true

/-- **§ 248 Abs 1:** Bestellung und Abberufung von Vorständen und geschäftsführenden Direktoren und die Wahl der Vorsitze brauchen
    die doppelte Mehrheit des § 110 Abs 3 vierter und fünfter Satz; im Übrigen gleiche Stimmrechte.
    @key 10008329/p248/abs1/satz1
    @key 10008329/p248/abs1/satz2 -/
def arbvgMbBeschluss248 (art : Beschlussart) (allgemeineMehrheit : Bool) (jaKapital kapital : Nat) (dirimiert : Bool) : Option Bool :=
  if kapital < jaKapital then none
  else if arbvgMbDoppelt art then beschlussWirksam allgemeineMehrheit jaKapital kapital dirimiert else some allgemeineMehrheit

/-- **§ 248 Abs 2:** Sitz und Stimme in Ausschüssen nach § 110 Abs 4. Im Verwaltungsrat ausgenommen sind Ausschüsse über die
    Beziehungen zu den geschäftsführenden Direktoren, außer es geht um deren Bestellung, Abberufung oder um Aktienoptionen.
    @key 10008329/p248/abs2 -/
def arbvgMbAusschuss248 (organ : Organ) (beziehungenZurLeitung bestellungOderOptionen : Bool) (kapitalImAusschuss : Nat) : Nat :=
  match organ with
  | .aufsichtsrat => ausschussVertreter kapitalImAusschuss beziehungenZurLeitung
  | .verwaltungsrat => ausschussVertreter kapitalImAusschuss (beziehungenZurLeitung && !bestellungOderOptionen)

/-! ## Gesellschaften mit besonderer Zweckbestimmung (§ 249) -/

/-- Regel, um deren Anwendung es geht. -/
inductive Vorschrift249 where
  /-- § 240 ohne dessen Abs 2. -/
  | p240
  | p240abs2
  | p241
  /-- Der 3. Abschnitt (Mitbestimmung kraft Gesetzes). -/
  | abschnitt3
  deriving DecidableEq, Repr

/-- Gegenstand der Unterrichtung. -/
inductive Gegenstand where
  | organisationsaenderung
  | neueVerfahren
  | massenentlassung
  | strukturUndLage
  | sonstiger
  deriving DecidableEq, Repr

/-- Greift eine Rückausnahme des Abs 2? -/
def arbvgMbRueckausnahme249 : Vorschrift249 → Gegenstand → Bool
  | .abschnitt3, _ => false
  | _, .organisationsaenderung | _, .neueVerfahren | _, .massenentlassung => true
  | .p240abs2, .strukturUndLage => true
  | _, _ => false

/-- **§ 249:** Ist die Vorschrift anzuwenden? `dientUnmittelbar`: die SE dient unmittelbar Zwecken der Berichterstattung oder
    Meinungsäußerung (§ 132 Abs 2); `richtung`: die Angelegenheit beeinflusst die politische Richtung. Beides sind Wertungen.
    @key 10008329/p249/abs1
    @key 10008329/p249/abs2/satz1
    @key 10008329/p249/abs2/satz2 -/
def arbvgMbAnwendung249 (dientUnmittelbar richtung : Wertung) (v : Vorschrift249) (g : Gegenstand) : Wertung :=
  if arbvgMbRueckausnahme249 v g then ja else nicht (und dientUnmittelbar richtung)

/-! ## Rechtsstellung (§§ 250, 251) -/

/-- Personen, um deren Rechtsstellung es geht. -/
inductive Person where
  | verhandlungsgremium
  | seBetriebsrat
  | sachverstaendiger
  | verfahrensvertreter231
  | organvertreter
  deriving DecidableEq, Repr

/-- **§ 250 Abs 1:** Verschwiegenheit nach § 115 Abs 4. Sie gilt während des Mandats und nach dessen Ende; deshalb ist der
    Mandatsstand keine Eingabe. Die Arbeitnehmervertreter im Aufsichts-
    oder Verwaltungsrat nennt Abs 1 nicht (`none`).
    @key 10008329/p250/abs1 -/
def arbvgMbVerschwiegen250 (p : Person) : Option Bool :=
  match p with
  | .organvertreter => none
  | _ => some true

/-- **§ 250 Abs 2:** Gegenüber den örtlichen Vertretern gilt die Pflicht nicht, wenn diese aufgrund einer Vereinbarung (§§ 230,
    231) oder nach § 242 zu unterrichten sind.
    @key 10008329/p250/abs2 -/
def arbvgMbSchweigtGegenueberOertlichen250 (unterrichtungVereinbart unterrichtung242 : Bool) : Bool :=
  !(unterrichtungVereinbart || unterrichtung242)

/-- **§ 251 Abs 1:** §§ 115 Abs 2 erster Satz und Abs 3, 116 und 120 bis 122 gelten für österreichische Mitglieder der genannten
    Gremien, soweit sie bei der SE, einer Tochter, einem Betrieb oder einer beteiligten Gesellschaft beschäftigt sind. Zu anderen
    sagt Abs 1 nichts.
    @key 10008329/p251/abs1 -/
def arbvgMbSchutz251 (p : Person) (oesterreichisch beschaeftigt : Bool) : Option Bool :=
  match p with
  | .sachverstaendiger => none
  | _ => if oesterreichisch && beschaeftigt then some true else none

/-- **§ 251 Abs 2:** Ein österreichisches Mitglied des SE-Betriebsrates hat neben § 118 Abs 1 bis zu einer Woche bezahlte
    Bildungsfreistellung je Funktionsperiode; Rest nach bereits genommenen Wochen.
    @key 10008329/p251/abs2 -/
def arbvgMbFreistellungRest251 (oesterreichischesSeBrMitglied : Bool) (genommen : Nat) : Nat :=
  if oesterreichischesSeBrMitglied then 1 - genommen else 0

/-! ## Sätze -/

/-- **Satz (unmögliche Eingaben):** Mehr Ja-Stimmen der Kapitalvertreter als Kapitalvertreter oder ein Ende vor der Bekanntgabe
    werden nicht entschieden. -/
theorem arbvg_mb_247_248_unmoeglich :
    arbvgMbBeschluss248 .sonstiger true 3 2 false = none ∧ arbvgMbBeschluss248 .sonstiger true 2 2 false = some true ∧
    arbvgMbMitglied247 ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 2, 1⟩) = Grundlagen.Wertung.Wertung.offen ∧
    arbvgMbMitglied247 ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) = Grundlagen.Wertung.Wertung.nein ∧
    arbvgMbMitglied247 ⟨2004, 10, 8⟩ ⟨2004, 10, 8⟩ none = Grundlagen.Wertung.Wertung.ja ∧
    arbvgMbMitglied247 ⟨2004, 10, 7⟩ ⟨2026, 1, 1⟩ none = Grundlagen.Wertung.Wertung.offen ∧
    arbvgMbMitglied247 ⟨2026, 1, 1⟩ ⟨2004, 10, 7⟩ none = Grundlagen.Wertung.Wertung.offen ∧
    arbvgMbQuotenregime247 .aufsichtsrat ⟨2004, 10, 7⟩ ⟨2024, 1, 1⟩ = .vorGeltung ∧
    arbvgMbQuotenregime247 .aufsichtsrat ⟨2004, 10, 8⟩ ⟨2004, 1, 1⟩ = .keine := by decide +kernel

/-- **Satz (Übergang):** Am 31. 12. 2026 noch die alte Fassung, am 1. 1. 2027 die neue; in den Verwaltungsrat bleibt die
    Zwischenzeit offen; ein vor 2018 gewähltes Organ hat keine Quote. -/
theorem arbvg_mb_247_quote_uebergang :
    arbvgMbQuotenregime247 .aufsichtsrat ⟨2026, 12, 31⟩ ⟨2024, 1, 1⟩ = .alt ∧
    arbvgMbQuotenregime247 .aufsichtsrat ⟨2027, 1, 1⟩ ⟨2024, 1, 1⟩ = .neu ∧
    arbvgMbQuotenregime247 .aufsichtsrat ⟨2027, 1, 1⟩ ⟨2014, 1, 1⟩ = .neu ∧
    arbvgMbQuotenregime247 .aufsichtsrat ⟨2026, 8, 1⟩ ⟨2017, 12, 31⟩ = .keine ∧
    arbvgMbQuotenregime247 .aufsichtsrat ⟨2026, 8, 1⟩ ⟨2018, 1, 1⟩ = .alt ∧
    arbvgMbQuotenregime247 .verwaltungsrat ⟨2026, 6, 29⟩ ⟨2024, 1, 1⟩ = .alt ∧
    arbvgMbQuotenregime247 .verwaltungsrat ⟨2026, 6, 30⟩ ⟨2024, 1, 1⟩ = .offen ∧
    arbvgMbQuotenregime247 .verwaltungsrat ⟨2026, 12, 31⟩ ⟨2024, 1, 1⟩ = .offen ∧
    arbvgMbQuotenregime247 .verwaltungsrat ⟨2027, 1, 1⟩ ⟨2024, 1, 1⟩ = .neu := by decide +kernel

/-- **Satz (Zusammenhang mit § 110):** Für den Aufsichtsrat ist das Regime seit dem 8. Oktober 2004 genau dann neu, wenn § 110
    seine neue Fassung anwendet. -/
theorem arbvg_mb_247_wie_110 (e w : Datum) (hv : Datum.lt e AustrianLawLean.ArbVG.SeGeltung208.seGeltungAb = false) :
    arbvgMbQuotenregime247 .aufsichtsrat e w = .neu ↔
      AustrianLawLean.ArbVG.Aufsichtsratsentsendung110.neueFassung e = true := by
  unfold arbvgMbQuotenregime247 AustrianLawLean.ArbVG.Aufsichtsratsentsendung110.neueFassung
  rw [ite_eq_right (by simp [hv])]
  by_cases h : Datum.lt ⟨2026, 12, 31⟩ e = true
  · simp [h]
  · simp [h]
    split <;> decide

/-- **Satz (Entsender und Bekanntgabe):** Österreicher nach der Sitzverteilung, andere durch ihr nationales Organ, ohne ein
    solches und bei Sitz im Inland durch den SE-Betriebsrat; bekanntzugeben an beide Stellen. -/
theorem arbvg_mb_247_entsender :
    arbvgMbEntsender247 true false false = .oesterreich ∧ arbvgMbEntsender247 false true true = .nationalesOrgan ∧
    arbvgMbEntsender247 false false true = .seBetriebsrat ∧ arbvgMbEntsender247 false false false = .nichtGeregelt ∧
    arbvgMbBekanntgabe247 true true = true ∧ arbvgMbBekanntgabe247 true false = false ∧ arbvgMbBekanntgabe247 false true = false := by
  decide

/-- **Satz (Beginn und Ende):** Vor der Bekanntgabe kein Mitglied, ab ihr schon; nach dem Ereignistag nicht mehr. -/
theorem arbvg_mb_247_mitgliedschaft :
    arbvgMbMitglied247 ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ none = nein ∧ arbvgMbMitglied247 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ none = ja ∧
    arbvgMbMitglied247 ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ (some ⟨2026, 6, 1⟩) = ja ∧
    arbvgMbMitglied247 ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2026, 6, 1⟩) = offen ∧
    arbvgMbMitglied247 ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ (some ⟨2026, 6, 1⟩) = nein := by decide

/-- **Satz (doppelte Mehrheit):** Drei von sechs Kapitalvertretern genügen ohne Stichentscheid nicht für die Bestellung, wohl
    aber für einen anderen Beschluss. -/
theorem arbvg_mb_248_mehrheit :
    arbvgMbBeschluss248 .vorstandBestellung true 3 6 false = some false ∧
    arbvgMbBeschluss248 .geschaeftsfuehrendeDirektoren true 4 6 false = some true ∧
    arbvgMbBeschluss248 .verwaltungsratsvorsitz false 6 6 false = some false ∧
    arbvgMbBeschluss248 .aufsichtsratsvorsitz true 3 6 true = some true ∧
    arbvgMbBeschluss248 .sonstiger true 0 6 false = some true := by decide

/-- **Satz (Ausschüsse):** Beziehungen zu den geschäftsführenden Direktoren sind ausgenommen, ihre Bestellung und Optionen nicht;
    im Aufsichtsrat bleiben Vorstandsbeziehungen ganz ausgenommen. -/
theorem arbvg_mb_248_ausschuss :
    arbvgMbAusschuss248 .verwaltungsrat true false 3 = 0 ∧ arbvgMbAusschuss248 .verwaltungsrat true true 3 = 2 ∧
    arbvgMbAusschuss248 .verwaltungsrat false false 3 = 2 ∧ arbvgMbAusschuss248 .aufsichtsrat true true 3 = 0 ∧
    arbvgMbAusschuss248 .aufsichtsrat false false 4 = 2 := by decide

/-- **Satz (Tendenz):** Berührt eine Angelegenheit die politische Richtung, entfällt die Mitbestimmung kraft Gesetzes; die
    Unterrichtung über Massenentlassungen bleibt, über die wirtschaftliche Lage nur nach § 240 Abs 2. -/
theorem arbvg_mb_249_tendenz :
    arbvgMbAnwendung249 ja ja .abschnitt3 .massenentlassung = nein ∧ arbvgMbAnwendung249 ja ja .p240 .massenentlassung = ja ∧
    arbvgMbAnwendung249 ja ja .p241 .neueVerfahren = ja ∧ arbvgMbAnwendung249 ja ja .p241 .organisationsaenderung = ja ∧
    arbvgMbAnwendung249 ja ja .p240abs2 .strukturUndLage = ja ∧ arbvgMbAnwendung249 ja ja .p241 .strukturUndLage = nein ∧
    arbvgMbAnwendung249 ja ja .p240 .sonstiger = nein ∧ arbvgMbAnwendung249 ja nein .abschnitt3 .sonstiger = ja ∧
    arbvgMbAnwendung249 nein ja .abschnitt3 .sonstiger = ja ∧ arbvgMbAnwendung249 offen ja .abschnitt3 .sonstiger = offen := by
  decide

/-- **Satz (Verschwiegenheit):** Die Pflicht trifft die genannten Personen unabhängig vom Mandatsstand; gegenüber den örtlichen Vertretern nicht, wenn diese zu
    unterrichten sind. -/
theorem arbvg_mb_250_verschwiegenheit :
    arbvgMbVerschwiegen250 .seBetriebsrat = some true ∧ arbvgMbVerschwiegen250 .sachverstaendiger = some true ∧
    arbvgMbVerschwiegen250 .verhandlungsgremium = some true ∧ arbvgMbVerschwiegen250 .verfahrensvertreter231 = some true ∧
    arbvgMbVerschwiegen250 .organvertreter = none ∧ arbvgMbSchweigtGegenueberOertlichen250 false false = true ∧
    arbvgMbSchweigtGegenueberOertlichen250 true false = false ∧ arbvgMbSchweigtGegenueberOertlichen250 false true = false := by
  decide

/-- **Satz (Schutz und Freistellung):** Nur österreichische Beschäftigte, nicht Sachverständige; eine Woche, danach nichts. -/
theorem arbvg_mb_251_schutz :
    arbvgMbSchutz251 .organvertreter true true = some true ∧ arbvgMbSchutz251 .seBetriebsrat true false = none ∧
    arbvgMbSchutz251 .seBetriebsrat false true = none ∧ arbvgMbSchutz251 .sachverstaendiger true true = none ∧
    arbvgMbFreistellungRest251 true 0 = 1 ∧ arbvgMbFreistellungRest251 true 1 = 0 ∧ arbvgMbFreistellungRest251 false 0 = 0 := by
  decide

end AustrianLawLean.ArbVG.MitbestimmungsRechte247
