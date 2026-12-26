import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumOrdnung

/-!
# Jugendliche im Verwaltungsstrafverfahren (§§ 58 bis 63 VStG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 58 (`NOR12063164`),
§ 59 (`NOR40205660`), § 60 (`NOR12063166`), § 61 (`NOR12063167`), § 62 (`NOR12063168`), § 63 (`NOR12063169`) ‚Entfällt‘.
§ 59 Abs 2 in der Fassung BGBl. I Nr. 58/2018 seit 1. August 2018 (§ 69 Abs 21).

Wer jugendlich ist, sagt § 4 VStG: ab 14 und vor der Vollendung des 18. Lebensjahres (Unmündige sind nicht strafbar).

Zitate:
* **§ 58 VStG:**
  * § 58 Abs 1 Satz 1: „Die Behörden sollen sich im Strafverfahren gegen Jugendliche nach Möglichkeit der Mithilfe der öffentlichen Unterrichts(Erziehungs)anstalten und Jugendämter sowie von Personen und Körperschaften bedienen, die in der Jugendfürsorge tätig sind und sich den Behörden zur Verfügung stellen.“
  * § 58 Abs 2 Satz 1: „Über Jugendliche, die zur Tatzeit das 16. Lebensjahr noch nicht vollendet haben, darf eine Freiheitsstrafe nicht verhängt werden.“
  * § 58 Abs 2 Satz 2: „Über andere Jugendliche darf eine Freiheitsstrafe bis zu zwei Wochen verhängt werden, wenn dies aus besonderen Gründen geboten ist; der Vollzug einer Ersatzfreiheitsstrafe, die gleichfalls zwei Wochen nicht übersteigen darf, wird dadurch nicht berührt.“
* **§ 59 VStG:**
  * § 59 Abs 1: „Die Behörde hat, wenn sie es im Interesse eines jugendlichen Beschuldigten für notwendig oder zweckmäßig hält, seinen bekannten gesetzlichen Vertreter von der Einleitung des Strafverfahrens und dem Straferkenntnis zu benachrichtigen.“
  * § 59 Abs 2: „Der Befragung durch Organe des öffentlichen Sicherheitsdienstes oder der Vernehmung durch die Behörde eines wegen des Verdachtes einer Verwaltungsübertretung festgenommenen Jugendlichen ist auf sein Verlangen ein gesetzlicher Vertreter, ein Erziehungsberechtigter oder ein Vertreter des Kinder- und Jugendhilfeträgers, der Jugendgerichtshilfe oder der Bewährungshilfe beizuziehen, sofern damit keine unangemessene Verlängerung der Anhaltung verbunden wäre.“
  * § 59 Abs 3: „Ein jugendlicher Beschuldigter kann zu mündlichen Verhandlungen zwei an der Sache nicht beteiligte Personen seines Vertrauens beiziehen.“
  * § 59 Abs 4: „Jugendliche sind über ihr Recht gemäß Abs. 2 nach der Festnahme, über ihr Recht gemäß Abs. 3 in der Ladung zu belehren.“
* **§ 60 VStG:**
  * § 60: „Der gesetzliche Vertreter eines jugendlichen Beschuldigten hat das Recht, auch gegen den Willen des Beschuldigten zu dessen Gunsten Beweisanträge zu stellen und innerhalb der dem Beschuldigten offenstehenden Frist Rechtsmittel einzulegen, Anträge auf Wiedereinsetzung in den vorigen Stand oder auf Wiederaufnahme des Verfahrens zu stellen.“
* **§ 61 VStG:**
  * § 61 Satz 1: „Einem jugendlichen Beschuldigten kann von Amts wegen ein Verteidiger bestellt werden, wenn sein gesetzlicher Vertreter an der strafbaren Handlung beteiligt ist oder wenn es wegen der geringeren geistigen Entwicklung des Beschuldigten notwendig oder zweckmäßig ist und die Verteidigung durch den gesetzlichen Vertreter aus irgendeinem Grund nicht Platz greifen kann.“
  * § 61 Satz 2: „Als Verteidiger kann ein Beamter der Behörde oder eine andere geeignete Person bestellt werden.“
* **§ 62 VStG:**
  * § 62: „Erlangt die Behörde von Umständen Kenntnis, die eine pflegschaftsbehördliche Maßnahme erfordern, so hat sie dem Pflegschaftsgericht davon Mitteilung zu machen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Befund:** Über Jugendliche, die zur Tatzeit noch nicht 16 sind, darf keine Freiheitsstrafe verhängt werden
(`jugendstrafen_grenzen`). Der gesetzliche Vertreter darf zugunsten des Jugendlichen auch gegen dessen Willen
Rechtsmittel einlegen (`jugendrechte_beispiele`).

## Rechtsprechung

Abfragen am 26. Dezember 2026: VwGH zu „VStG §58“ (3 Treffer, alle gelesen) und zu § 60; OGH, VfGH und LVwG zu §§ 59
bis 62 nicht abgefragt. Zur Ersatzfreiheitsstrafe unter 16 wurde in den VwGH-Entscheidungstexten nichts gefunden.

* **VwGH 98/02/0015 (23. 10. 1998):** `ECLI:AT:VWGH:1998:1998020015.X01`: Zum Vertreter nach § 60; der Jugendliche ist selbst prozessfähig, das Straferkenntnis wird erst mit der Zustellung an ihn wirksam (Wiedergabe, ohne Zitat).
* **VwGH 94/18/0185 (8. 2. 1996):** `ECLI:AT:VWGH:1996:1994180185.X01`: Der gesetzliche Vertreter handelt im eigenen Namen; der Jugendliche kann seine Beschwerde nicht darauf stützen, dass der Vertreter nicht verständigt wurde (Wiedergabe).
* **VwGH 87/02/0150 (18. 5. 1988):** `ECLI:AT:VWGH:1988:1987020150.X01`: Ein Rechtsmittelverzicht des Jugendlichen nimmt dem Vertreter sein Recht nicht (Wiedergabe).

* **VwGH 86/02/0147 (9. 7. 1987):** `ECLI:AT:VWGH:1987:1986020147.X03`: »Das VStG kennt keine Bestimmung, wonach bei jugendlichen Beschuldigten andere Strafsätze anzuwenden sind als bei erwachsenen Beschuldigten.«
* **VwGH 0783/68 (21. 10. 1968):** `ECLI:AT:VWGH:1968:1968000783.X01`: »Im Verwaltungsstrafverfahren bedürfen Jugendliche als Strafmündige grundsätzlich keiner Vertretung.«
* **VwGH 0909/67 (15. 1. 1968):** `ECLI:AT:VWGH:1968:1967000909.X01`: Zum jugendlichen Mopedfahrer und der Kenntnis der Straßenverkehrsordnung; nicht modelliert.

## Annahmen

* Das Alter zur Tatzeit wird mit Jahrestagen gerechnet: Wer am Tag der Tat den 16. Geburtstag noch nicht hatte, hat das
  16. Lebensjahr noch nicht vollendet.
* „bis zu zwei Wochen“ sind 14 Tage (Eingabe in Tagen).

## Nicht modelliert

* § 58 Abs 1: eine Soll-Vorschrift über Mithilfe ohne Rechtsfolge.
* § 63 (‚Entfällt‘).
* Die Verfahrensrechte nach VwGVG und das JGG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58 bis 62 VStG, VwGH zu Jugendlichen | `jugendstrafen_grenzen`, `jugendrechte_beispiele`, `amtsverteidiger_beispiele`

namespace AustrianLawLean.VStG.Jugendliche58

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Freiheitsstrafen (§ 58 Abs 2) -/

/-- Altersstufe zur Tatzeit. -/
inductive Stufe where
  /-- Unter 14: nicht strafbar (§ 4 VStG). -/
  | unmuendig
  /-- 14 bis vor dem 16. Geburtstag. -/
  | unter16
  /-- 16 bis vor dem 18. Geburtstag. -/
  | ab16
  /-- Erwachsen. -/
  | erwachsen
  deriving DecidableEq, Repr

/-- Die Altersstufe am Tag der Tat (Geburtstage). -/
def stufe (geburt tat : Datum) : Stufe :=
  if tat.toTag < (Datum.plusJahre geburt 14).toTag then .unmuendig
  else if tat.toTag < (Datum.plusJahre geburt 16).toTag then .unter16
  else if tat.toTag < (Datum.plusJahre geburt 18).toTag then .ab16
  else .erwachsen

/-- § 58 Abs 2: Darf eine (primäre) Freiheitsstrafe von `tage` Tagen verhängt werden? Unter 16 nie. Ab 16 höchstens zwei
    Wochen aus besonderen Gründen, und nur, wenn die Verwaltungsvorschrift eine Freiheitsstrafe androht und sie
    notwendig ist, um von weiteren Übertretungen gleicher Art abzuhalten (§ 11 VStG). Für Erwachsene und Unmündige sagt
    Abs 2 nichts.
    @key 10005770/p58/abs2/satz1
    @key 10005770/p58/abs2/satz2 -/
def freiheitsstrafeZulaessig (s : Stufe) (tage : Nat) (strafdrohung notwendigNach11 besondereGruende : Wertung) :
    Option Wertung :=
  match s with
  | .unter16 => some .nein
  | .ab16 => some (Wertung.und (Wertung.ofBool (decide (tage ≤ 14)))
      (Wertung.und strafdrohung (Wertung.und notwendigNach11 besondereGruende)))
  | .unmuendig => none
  | .erwachsen => none

/-- § 58 Abs 2 Satz 2 zweiter Halbsatz: Bei Jugendlichen ab 16 darf auch die Ersatzfreiheitsstrafe zwei Wochen nicht
    übersteigen. Ob Satz 1 unter 16 auch die Ersatzfreiheitsstrafe ausschließt, sagt der Text nicht ausdrücklich
    (`none`); vollzogen werden darf an ihnen keine (§ 54 Abs 1). -/
def ersatzfreiheitsstrafeImRahmen (s : Stufe) (tage : Nat) : Option Bool :=
  match s with
  | .ab16 => some (decide (tage ≤ 14))
  | _ => none

/-- **Satz (Grenzen beidseitig):** Am 15. Geburtstagsvortag unter 16, am 16. Geburtstag ab 16; 14 Tage gehen, 15
    nicht. -/
theorem jugendstrafen_grenzen :
    stufe ⟨2010, 6, 15⟩ ⟨2024, 6, 14⟩ = .unmuendig ∧ stufe ⟨2010, 6, 15⟩ ⟨2024, 6, 15⟩ = .unter16 ∧
    stufe ⟨2010, 6, 15⟩ ⟨2026, 6, 14⟩ = .unter16 ∧ stufe ⟨2010, 6, 15⟩ ⟨2026, 6, 15⟩ = .ab16 ∧
    stufe ⟨2010, 6, 15⟩ ⟨2027, 6, 15⟩ = .ab16 ∧ stufe ⟨2010, 6, 15⟩ ⟨2028, 6, 15⟩ = .erwachsen ∧
    freiheitsstrafeZulaessig .unter16 1 .ja .ja .ja = some .nein ∧
    freiheitsstrafeZulaessig .ab16 14 .ja .ja .ja = some .ja ∧
    freiheitsstrafeZulaessig .ab16 15 .ja .ja .ja = some .nein ∧
    freiheitsstrafeZulaessig .ab16 7 .nein .ja .ja = some .nein ∧
    freiheitsstrafeZulaessig .ab16 7 .ja .nein .ja = some .nein ∧
    freiheitsstrafeZulaessig .ab16 7 .ja .ja .nein = some .nein ∧
    freiheitsstrafeZulaessig .ab16 7 .ja .offen .ja = some .offen ∧
    freiheitsstrafeZulaessig .erwachsen 7 .ja .ja .ja = none ∧
    ersatzfreiheitsstrafeImRahmen .ab16 14 = some true ∧ ersatzfreiheitsstrafeImRahmen .ab16 15 = some false ∧
    ersatzfreiheitsstrafeImRahmen .unter16 1 = none := by
  decide

/-! ## Vertreter, Beiziehung, Belehrung (§§ 59, 60) -/

/-- § 59 Abs 1: Hält die Behörde es für notwendig oder zweckmäßig, muss sie den bekannten gesetzlichen Vertreter von
    Einleitung und Straferkenntnis benachrichtigen.
    @key 10005770/p59/abs1 -/
def vertreterBenachrichtigen (vertreterBekannt : Bool) (notwendigOderZweckmaessig : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool vertreterBekannt) notwendigOderZweckmaessig

/-- § 59 Abs 2: Beiziehung bei Befragung oder Vernehmung eines festgenommenen Jugendlichen auf Verlangen, sofern die
    Anhaltung nicht unangemessen verlängert wird.
    @key 10005770/p59/abs2 -/
def beiziehungBeiVernehmung (festgenommen verlangt : Bool) (unangemesseneVerlaengerung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (festgenommen && verlangt)) (Wertung.nicht unangemesseneVerlaengerung)

/-- § 59 Abs 3: höchstens zwei unbeteiligte Vertrauenspersonen in der mündlichen Verhandlung.
    @key 10005770/p59/abs3 -/
def vertrauenspersonenErlaubt (zahl : Nat) (alleUnbeteiligt : Bool) : Bool := decide (zahl ≤ 2) && alleUnbeteiligt

/-- Wann über die Rechte zu belehren ist. -/
inductive Belehrungszeitpunkt where
  | nachDerFestnahme
  | inDerLadung
  deriving DecidableEq, Repr

/-- § 59 Abs 4: Recht nach Abs 2 nach der Festnahme, Recht nach Abs 3 in der Ladung.
    @key 10005770/p59/abs4 -/
def belehrungsZeitpunkt (absatz3 : Bool) : Belehrungszeitpunkt := if absatz3 then .inDerLadung else .nachDerFestnahme

/-- Die Anträge des gesetzlichen Vertreters. -/
inductive Vertreterantrag where
  | beweisantrag
  | rechtsmittel
  | wiedereinsetzung
  | wiederaufnahme
  deriving DecidableEq, Repr

/-- § 60: Der gesetzliche Vertreter darf zugunsten des Jugendlichen auch gegen dessen Willen Beweisanträge stellen und
    innerhalb der Frist des Jugendlichen die übrigen Anträge. `fristEnde` ist der letzte Tag dieser Frist.
    @key 10005770/p60/t1 -/
def vertreterDarf (zugunsten : Bool) (a : Vertreterantrag) (heute fristEnde : Nat) : Bool :=
  zugunsten && (a == .beweisantrag || decide (heute ≤ fristEnde))

/-- Beispiele: Rechte der Jugendlichen. -/
theorem jugendrechte_beispiele :
    vertreterBenachrichtigen true .ja = .ja ∧ vertreterBenachrichtigen false .ja = .nein ∧
    vertreterBenachrichtigen true .offen = .offen ∧
    beiziehungBeiVernehmung true true .nein = .ja ∧ beiziehungBeiVernehmung true false .nein = .nein ∧
    beiziehungBeiVernehmung true true .ja = .nein ∧ beiziehungBeiVernehmung false true .nein = .nein ∧
    vertrauenspersonenErlaubt 2 true = true ∧ vertrauenspersonenErlaubt 3 true = false ∧
    vertrauenspersonenErlaubt 1 false = false ∧ belehrungsZeitpunkt true = .inDerLadung ∧
    belehrungsZeitpunkt false = .nachDerFestnahme ∧ vertreterDarf true .rechtsmittel 10 10 = true ∧
    vertreterDarf true .rechtsmittel 11 10 = false ∧ vertreterDarf true .beweisantrag 11 10 = true ∧
    vertreterDarf true .wiedereinsetzung 10 10 = true ∧ vertreterDarf false .wiederaufnahme 1 10 = false := by
  decide

/-! ## Amtsverteidiger und Pflegschaft (§§ 61, 62) -/

/-- § 61 Satz 1: Von Amts wegen kann ein Verteidiger bestellt werden, wenn der Vertreter beteiligt ist, oder wenn es wegen
    geringerer geistiger Entwicklung notwendig oder zweckmäßig ist und der Vertreter nicht verteidigen kann. `ja`
    heißt: erlaubt (‚kann‘).
    @key 10005770/p61/t1/satz1 -/
def verteidigerBestellbar (vertreterBeteiligt : Bool) (entwicklungVerlangtEs vertreterKannNicht : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool vertreterBeteiligt) (Wertung.und entwicklungVerlangtEs vertreterKannNicht)

/-- § 61 Satz 2: Als Verteidiger kommen ein Beamter der Behörde oder eine andere geeignete Person in Betracht.
    @key 10005770/p61/t1/satz2 -/
def alsVerteidigerGeeignet (beamterDerBehoerde andereGeeignetePerson : Bool) : Bool :=
  beamterDerBehoerde || andereGeeignetePerson

/-- § 62: Erlangt die Behörde von Umständen Kenntnis, die eine pflegschaftsbehördliche Maßnahme erfordern, teilt sie das
    dem Pflegschaftsgericht mit.
    @key 10005770/p62/t1 -/
def pflegschaftsMitteilung (behoerdeKennt : Bool) (massnahmeErforderlich : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool behoerdeKennt) massnahmeErforderlich

-- @nicht-modelliert 10005770/p58/abs1/satz1: Soll-Vorschrift zur Mithilfe von Anstalten und Jugendfürsorge ohne Rechtsfolge
-- @nicht-modelliert 10005770/p58/abs1/satz2: Beschreibung dieser Mithilfe, keine Voraussetzung und keine Rechtsfolge
-- @nicht-modelliert 10005770/p63/t1: aufgehoben (‚Entfällt‘), kein Normtext

/-- Beispiele zum Verteidiger und zur Mitteilung. -/
theorem amtsverteidiger_beispiele :
    verteidigerBestellbar true .nein .nein = .ja ∧ verteidigerBestellbar false .ja .ja = .ja ∧
    verteidigerBestellbar false .ja .nein = .nein ∧ verteidigerBestellbar false .nein .ja = .nein ∧
    verteidigerBestellbar false .offen .ja = .offen ∧ alsVerteidigerGeeignet false false = false ∧
    alsVerteidigerGeeignet true false = true ∧ alsVerteidigerGeeignet false true = true ∧
    pflegschaftsMitteilung true .ja = .ja ∧ pflegschaftsMitteilung false .ja = .nein ∧
    pflegschaftsMitteilung true .nein = .nein ∧ pflegschaftsMitteilung true .offen = .offen := by
  decide

end AustrianLawLean.VStG.Jugendliche58
