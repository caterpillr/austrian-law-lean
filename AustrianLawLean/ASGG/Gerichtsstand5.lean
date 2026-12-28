import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Welches Gericht bei Betriebsratssachen, Zweigniederlassung und Zusammenhang (§§ 1, 5 bis 6 und 8 ASGG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 1 (`NOR12011261`), § 5 (`NOR12011265`), § 5a (`NOR12015021`), § 5b (`NOR12015967`), § 5c (`NOR40053910`), § 5d (`NOR40091868`), § 5e (`NOR40253142`), § 6 (`NOR12011266`), § 8 (`NOR12011268`). § 5e gilt in dieser Fassung für Klagen nach dem 31. Juli 2023 (§ 98 Abs 32); die Vorfassungen sind nicht gelesen: Bei einer früher eingebrachten Klage nach § 5e geben `zustaendig` und `inlaendischeGerichtsbarkeit` `offen`.

**Befund** (`asgg_betriebsrat_nur_am_betrieb`): Streit aus der Betriebsverfassung geht nur an das Gericht des Betriebs, beim Zentralbetriebsrat nur an das Gericht am Unternehmenssitz.

Zitate:
* § 1 ASGG: „Dieses Bundesgesetz ist auf Arbeitsrechtssachen nach § 50 und Sozialrechtssachen nach § 65 anzuwenden, soweit nichts anderes angeordnet ist.“
* § 5 Abs 1 ASGG: „Für die im § 50 Abs. 2 genannten Rechtsstreitigkeiten, die sich auf den Zentralbetriebsrat oder den Zentralbetriebsratsfonds beziehen, ist nur das Gericht örtlich zuständig, in dessen Sprengel das Unternehmen seinen Sitz hat.“
* § 5 Abs 2 ASGG: „Sonst ist für die im § 50 Abs. 2 genannten Rechtsstreitigkeiten nur das Gericht örtlich zuständig, in dessen Sprengel sich der Betrieb befindet, auf den sich die Rechtsstreitigkeit bezieht.“
* § 5a ASGG: „Für Rechtsstreitigkeiten, die sich auf die Konzernvertretung (§§ 88a, 88b ArbVG) beziehen, sind nur die Gerichte örtlich zuständig, in deren Sprengel ein Unternehmen des Konzerns seinen Sitz hat.“
* § 5b Abs 1 Satz 1 ASGG: „Für Rechtsstreitigkeiten, die sich auf das besondere Verhandlungsgremium (§§ 177 bis 188 ArbVG), auf den Europäischen Betriebsrat (§§ 189 und 191 bis 203 ArbVG), auf das Verfahren zur Unterrichtung und Anhörung der Arbeitnehmer (§ 190 ArbVG) oder auf Vereinbarungen gemäß § 206 ArbVG beziehen, sind nur die Gerichte örtlich zuständig, in deren Sprengel ein Unternehmen seinen Sitz hat.“
* § 5b Abs 1 Satz 2 ASGG: „Hat kein Unternehmen seinen Sitz in Österreich, so sind nur die Gerichte örtlich zuständig, in deren Sprengel sich ein Betrieb befindet.“
* § 5b Abs 2 ASGG: „Die inländische Gerichtsbarkeit für die im Abs. 1 genannten Rechtsstreitigkeiten ist nur dann gegeben, wenn“
  * Z 1: „die zentrale Leitung (§ 171 Abs. 3 oder 4 ArbVG) im Inland liegt oder“
  * Z 2: „es sich um Angelegenheiten nach § 172 ArbVG handelt.“
* § 5c Abs 1 Satz 1 ASGG: „Für Rechtsstreitigkeiten, die sich auf das besondere Verhandlungsgremium (§§ 215 bis 229 ArbVG), auf den SE-Betriebsrat (§§ 230, 232 bis 243 und 249 ArbVG), auf das Verfahren zur Unterrichtung und Anhörung der Arbeitnehmer (§ 231 ArbVG) oder auf die Mitbestimmung gemäß den §§ 244 bis 248 ArbVG beziehen, ist nur das Gericht örtlich zuständig, in dessen Sprengel die Europäische Gesellschaft ihren Sitz hat oder haben soll.“
* § 5c Abs 1 Satz 2 ASGG: „Für Rechtsstreitigkeiten, die sich auf § 209 ArbVG beziehen, ist nur das Gericht örtlich zuständig, in dessen Sprengel die beteiligte Gesellschaft ihren Sitz hat oder hatte.“
* § 5c Abs 2 Z 1 ASGG: „die Europäische Gesellschaft ihren Sitz im Inland hat oder haben soll oder“
* § 5c Abs 2 Z 2 ASGG: „es sich um Angelegenheiten nach § 209 ArbVG handelt.“
* § 5d Abs 2 Z 1 ASGG: „die Europäische Genossenschaft ihren Sitz im Inland hat oder haben soll oder“
* § 5e Abs 1 Satz 3 ASGG: „Für Rechtsstreitigkeiten, die sich auf §§ 260, 265 oder 269 in Verbindung mit § 209 ArbVG beziehen, ist nur das Gericht örtlich zuständig, in dessen Sprengel die an dieser Verschmelzung, Umwandlung oder Spaltung beteiligte Gesellschaft ihren Sitz hat oder hatte.“
* § 5e Abs 2 Z 1 ASGG: „die aus der grenzüberschreitenden Verschmelzung, Umwandlung oder Spaltung hervorgehende Gesellschaft ihren Sitz im Inland hat oder haben soll oder“
* § 6 ASGG: „Ist im Inland keiner der in den §§ 4 und 5 genannten Gerichtsstände gegeben, so ist auch das Gericht örtlich zuständig, in dessen Sprengel sich eine Zweigniederlassung des Unternehmens befindet.“
* § 8 Abs 1 ASGG: „Wenn bei einem nach den §§ 4 bis 6 zuständigen Gericht eine Arbeitsrechtssache anhängig ist oder gleichzeitig anhängig gemacht wird, so kann, wenn mindestens eine Person in beiden Rechtsstreitigkeiten Partei ist, bei demselben Gericht – ohne Rücksicht auf die §§ 4 bis 6 – ein damit im tatsächlichen oder rechtlichen Zusammenhang stehender Anspruch nach § 50 eingeklagt werden.“
* § 8 Abs 2 ASGG: „Unter diesen Voraussetzungen kann bei dem im Abs. 1 bezeichneten Gericht auch ein anderer zivilrechtlicher Anspruch zwischen einem Arbeitgeber und einem Arbeitnehmer, zwischen einem Arbeitgeber und einem Dritten oder einem Arbeitnehmer und einem Dritten eingeklagt werden, sofern für die Geltendmachung dieses Anspruchs nicht eine ausschließliche Zuständigkeit eines anderen Gerichts gegeben ist, die auch durch eine Parteienvereinbarung nicht geändert werden könnte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH-Rechtssätze, abgefragt am 28. Dezember 2026 (`ASGG §1` 2 Treffer, `§5` 2, `§5a` bis `§5e` und `§6` je 0, `§8` 4). VwGH und VfGH nicht abgefragt.
* § 5, OGH **RS0124963** (`ECLI:AT:OGH0002:2009:RS0124963`, 9ObA155/08x; 2009-08-04): »Bei den in § 5 Abs 1 und Abs 2 ASGG angeführten Gerichtsständen handelt es sich um Zwangsgerichtsstände, die der JN vorgehen und auch nicht durch Zuständigkeitsvereinbarungen abbedungen werden können.«
* § 5 Abs 2, OGH **RS0124962** (`ECLI:AT:OGH0002:2009:RS0124962`, 9ObA155/08x; 9ObA29/24s; 2024-10-23): »Ist ein einheitlicher Betrieb im Sinn des § 134 Abs 3 ArbVG anzunehmen, ist für eine in § 50 Abs 2 ASGG genannte Rechtsstreitigkeit, die sich nur auf eine bestimmte Betriebsstätte des Luftverkehrsunternehmens bezieht (hier: Flughafen Schwechat) ungeachtet des Unternehmenssitzes in einem anderen Gerichtssprengel gemäß § 5 Abs 2 ASGG die örtliche Zuständigkeit desjenigen Gerichts gegeben, in dessen Sprengel sich die betroffene Betriebsstätte befindet.« Welche Betriebsstätte das ist, ist hier Eingabe.
* § 8, OGH **RS0114909** (`ECLI:AT:OGH0002:2001:RS0114909`, 10ObS14/01h; 10ObS63/13g; 10ObS16/18b; 2018-02-20): »Der Gerichtsstand des Zusammenhangs gilt nicht für Sozialrechtssachen.«
* § 8, OGH **RS0085479** (`ECLI:AT:OGH0002:1995:RS0085479`, 8ObA246/95; 9ObA53/15g; 2015-06-24): »Ein tatsächlicher Zusammenhang liegt auch schon dann vor, wenn die den beiden Ansprüchen zugrundeliegenden rechtserzeugenden Sachverhalte nicht zur Gänze, sondern nur teilweise deckungsgleich sind.« Der Zusammenhang bleibt Wertung.
* § 8 Abs 2, OGH **RS0101815** (`ECLI:AT:OGH0002:1996:RS0101815`, 9ObA2003/96s; 8ObS16/08y; 2008-11-13): »Bei einem Vorstandsmitglied fehlt es in der Regel an einer Arbeitnehmerähnlichkeit, sodaß kein Anspruch zwischen einem Arbeitgeber und einem Arbeitnehmer vorliegt.« Die Einordnung der Parteien ist Eingabe.
* § 8 Abs 2, OGH **RS0120142** (`ECLI:AT:OGH0002:2005:RS0120142`, 9Ob40/05f; 6Ob254/12i; 2013-01-31): zur Berufung auf den Wahlgerichtsstand des § 8 Abs 2 nach der Einrede eines Beklagten und zur Prüfung der Gerichtsbesetzung von Amts wegen; die Entscheidung darüber richtet sich nach § 37 Abs 3 ASGG, nicht modelliert.
* § 1, OGH RS0085459 und RS0085466 betreffen die Verfahrensart und die Abgrenzung der Handelsvertreter, nicht den Anwendungsbereich des § 1; nicht verwertet.

## Nicht modelliert

Die Gerichtsstände in Arbeitsrechtssachen nach § 4 stehen in `DHG.Arbeitsgericht`.

* @nicht-modelliert p1/t1: Abgrenzung des Anwendungsbereichs durch Verweis; die Einordnung nach den §§ 50 und 65 ist eigene Frage (für § 50 Abs 1 in `DHG.Arbeitsgericht`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 5 bis 6, 8 ASGG: Betriebsratssachen, Europäische Gesellschaft, Zweigniederlassung, Zusammenhang; OGH RS0124963, RS0114909 | `asgg_betriebsrat_nur_am_betrieb`, `asgg_zweigniederlassung_nur_ersatzweise`, `asgg_zusammenhang_nicht_in_sozialrecht`

namespace AustrianLawLean.ASGG.Gerichtsstand5

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Streitigkeiten der §§ 5 bis 5e nach dem Organ oder Gegenstand. -/
inductive Organ where
  /-- § 5 Abs 1: Zentralbetriebsrat und Zentralbetriebsratsfonds. -/
  | zentralbetriebsrat
  /-- § 5 Abs 2: die übrigen Streitigkeiten nach § 50 Abs 2. -/
  | betriebsverfassungSonst
  /-- § 5a: Konzernvertretung. -/
  | konzernvertretung
  /-- § 5b: Europäischer Betriebsrat samt Verhandlungsgremium und Unterrichtungsverfahren. -/
  | europaeischerBetriebsrat
  /-- § 5c Abs 1 Satz 1: Europäische Gesellschaft. -/
  | europaeischeGesellschaft
  /-- § 5c Abs 1 Satz 2: Streit nach § 209 ArbVG. -/
  | europaeischeGesellschaft209
  /-- § 5d: Europäische Genossenschaft. -/
  | europaeischeGenossenschaft
  /-- § 5e Abs 1 Satz 1 und 2: Mitbestimmung bei grenzüberschreitender Verschmelzung, Umwandlung oder Spaltung. -/
  | verschmelzung
  /-- § 5e Abs 1 Satz 3: Streit nach den §§ 260, 265 oder 269 mit § 209 ArbVG. -/
  | verschmelzung209
  deriving DecidableEq, Repr

/-- Die Orte, nach denen die §§ 5 bis 5e fragen: je die Sprengel der Sitze oder Betriebe im Inland. Eine leere Liste heißt: keiner. -/
structure Orte where
  /-- Sitz des Unternehmens. -/
  unternehmenssitz : List Nat
  /-- Betrieb, auf den sich der Streit bezieht. -/
  betrieb : List Nat
  /-- Sitze der Unternehmen des Konzerns. -/
  konzernsitze : List Nat
  /-- Sitze der Unternehmen beim Europäischen Betriebsrat. -/
  unternehmenssitze5b : List Nat
  /-- Betriebe beim Europäischen Betriebsrat. -/
  betriebe5b : List Nat
  /-- Sitz (auch künftiger) der Europäischen Gesellschaft. -/
  seSitz : List Nat
  /-- Sitz der an ihr beteiligten Gesellschaft, auch früherer. -/
  beteiligteSitz : List Nat
  /-- Sitz (auch künftiger) der Europäischen Genossenschaft. -/
  sceSitz : List Nat
  /-- Sitz der aus der Verschmelzung, Umwandlung oder Spaltung hervorgehenden Gesellschaft, auch künftiger. -/
  hervorgehendeSitz : List Nat
  /-- Sitz der daran beteiligten Gesellschaft, auch früherer. -/
  verschmelzungBeteiligteSitz : List Nat

/-- §§ 5 bis 5e: die Sprengel, die für das Organ zählen. Bei § 5b zählen die Betriebe nur, wenn kein Unternehmen seinen Sitz in
    Österreich hat. -/
def massgebend : Organ → Orte → List Nat
  | .zentralbetriebsrat, o => o.unternehmenssitz
  | .betriebsverfassungSonst, o => o.betrieb
  | .konzernvertretung, o => o.konzernsitze
  | .europaeischerBetriebsrat, o => if o.unternehmenssitze5b.isEmpty then o.betriebe5b else o.unternehmenssitze5b
  | .europaeischeGesellschaft, o => o.seSitz
  | .europaeischeGesellschaft209, o => o.beteiligteSitz
  | .europaeischeGenossenschaft, o => o.sceSitz
  | .verschmelzung, o => o.hervorgehendeSitz
  | .verschmelzung209, o => o.verschmelzungBeteiligteSitz

/-- Ab diesem Klagetag gilt § 5e in der gelesenen Fassung (§ 98 Abs 32). -/
def klageAb5e : Datum := ⟨2023, 8, 1⟩

/-- Der Tag, ab dem die Regel des Organs gerechnet wird; die übrigen Organe haben keinen Stichtag. -/
def stichtagOrgan (organ : Organ) (klage : Datum) (a : Ausgang) : Ausgang :=
  if organ == .verschmelzung || organ == .verschmelzung209 then (abStichtag klageAb5e klage a).getD .offen else a

/-- §§ 5 bis 5e: ‚nur‘ das Gericht am maßgebenden Ort ist örtlich zuständig (Zwangsgerichtsstand, RS0124963). Ohne solchen Ort im
    Inland sagen sie nichts (dann § 6).
    @key 10000813/p5/abs1
    @key 10000813/p5/abs2
    @key 10000813/p5a
    @key 10000813/p5b/abs1
    @key 10000813/p5c/abs1
    @key 10000813/p5d/abs1
    @key 10000813/p5e/abs1 -/
def zustaendig (klage : Datum) (organ : Organ) (o : Orte) (gericht : Nat) : Ausgang :=
  stichtagOrgan organ klage <|
    if (massgebend organ o).isEmpty then .nichtGeregelt
    else if (massgebend organ o).contains gericht then .besteht else .ausgeschlossen

/-- Beispielorte: jede Liste hat ihren eigenen Sprengel. -/
def musterOrte : Orte := ⟨[1], [2], [3], [4], [5], [6], [7], [8], [9], [10]⟩

/-- **Nur am maßgebenden Ort:** beim Zentralbetriebsrat der Unternehmenssitz, sonst der Betrieb; jedes andere Gericht ist
    ausgeschlossen. -/
theorem asgg_betriebsrat_nur_am_betrieb :
    zustaendig ⟨2026, 12, 28⟩ .zentralbetriebsrat musterOrte 1 = .besteht ∧ zustaendig ⟨2026, 12, 28⟩ .zentralbetriebsrat musterOrte 2 = .ausgeschlossen ∧
    zustaendig ⟨2026, 12, 28⟩ .betriebsverfassungSonst musterOrte 2 = .besteht ∧ zustaendig ⟨2026, 12, 28⟩ .betriebsverfassungSonst musterOrte 1 = .ausgeschlossen := by
  decide

/-- §§ 5a bis 5e: jedes Organ hat seinen eigenen Ort. -/
theorem asgg_organ_orte :
    [Organ.konzernvertretung, .europaeischerBetriebsrat, .europaeischeGesellschaft, .europaeischeGesellschaft209,
      .europaeischeGenossenschaft, .verschmelzung, .verschmelzung209].map (fun k => massgebend k musterOrte) =
      [[3], [4], [6], [7], [8], [9], [10]] := by
  decide

/-- § 5b Abs 1 Satz 2: Hat kein Unternehmen seinen Sitz in Österreich, zählt der Betrieb.
    @key 10000813/p5b/abs1/satz2 -/
theorem asgg_betrieb_ersatzweise :
    zustaendig ⟨2026, 12, 28⟩ .europaeischerBetriebsrat { musterOrte with unternehmenssitze5b := [] } 5 = .besteht ∧
    zustaendig ⟨2026, 12, 28⟩ .europaeischerBetriebsrat musterOrte 5 = .ausgeschlossen ∧
    zustaendig ⟨2026, 12, 28⟩ .europaeischerBetriebsrat { musterOrte with unternehmenssitze5b := [], betriebe5b := [] } 5 = .nichtGeregelt := by
  decide

/-- §§ 5b bis 5e, jeweils Abs 2: die inländische Gerichtsbarkeit ist ‚nur dann gegeben, wenn‘ der Sitz (die zentrale Leitung) im
    Inland liegt oder liegen soll, oder es sich um die in Z 2 genannten Angelegenheiten handelt. Fehlt beides, ist sie
    ausgeschlossen; ist eines gegeben, folgt daraus allein nichts (notwendige Bedingung). Für die §§ 5 und 5a gibt es keinen solchen
    Absatz.
    @key 10000813/p5b/abs2
    @key 10000813/p5c/abs2
    @key 10000813/p5d/abs2
    @key 10000813/p5e/abs2 -/
def inlaendischeGerichtsbarkeit (klage : Datum) (organ : Organ) (sitzImInland angelegenheitZ2 : Bool) : Ausgang :=
  stichtagOrgan organ klage <|
    if organ == .zentralbetriebsrat || organ == .betriebsverfassungSonst || organ == .konzernvertretung then .nichtGeregelt
    else if sitzImInland || angelegenheitZ2 then .nichtGeregelt else .ausgeschlossen

/-- Ohne Sitz im Inland und ohne Angelegenheit der Z 2 gibt es keine inländische Gerichtsbarkeit; § 5 und § 5a sagen dazu nichts. -/
theorem asgg_gerichtsbarkeit_voraussetzung :
    inlaendischeGerichtsbarkeit ⟨2026, 12, 28⟩ .europaeischeGesellschaft false false = .ausgeschlossen ∧
    inlaendischeGerichtsbarkeit ⟨2026, 12, 28⟩ .europaeischeGenossenschaft true false = .nichtGeregelt ∧
    inlaendischeGerichtsbarkeit ⟨2026, 12, 28⟩ .verschmelzung false true = .nichtGeregelt ∧
    inlaendischeGerichtsbarkeit ⟨2026, 12, 28⟩ .europaeischerBetriebsrat false false = .ausgeschlossen ∧
    inlaendischeGerichtsbarkeit ⟨2026, 12, 28⟩ .zentralbetriebsrat false false = .nichtGeregelt ∧
    inlaendischeGerichtsbarkeit ⟨2026, 12, 28⟩ .betriebsverfassungSonst false false = .nichtGeregelt ∧
    inlaendischeGerichtsbarkeit ⟨2026, 12, 28⟩ .konzernvertretung false false = .nichtGeregelt := by
  decide

/-- **§ 5e nur für Klagen nach dem 31. Juli 2023:** davor offen; die anderen Organe antworten ohne Stichtag. -/
theorem asgg_verschmelzung_stichtag :
    zustaendig ⟨2023, 7, 31⟩ .verschmelzung musterOrte 9 = .offen ∧ zustaendig ⟨2023, 8, 1⟩ .verschmelzung musterOrte 9 = .besteht ∧
    zustaendig ⟨2023, 7, 31⟩ .verschmelzung209 musterOrte 10 = .offen ∧
    inlaendischeGerichtsbarkeit ⟨2023, 7, 31⟩ .verschmelzung false false = .offen ∧
    zustaendig ⟨2023, 7, 31⟩ .zentralbetriebsrat musterOrte 1 = .besteht := by
  decide

/-- § 6: die Zweigniederlassung ist ‚auch‘ zuständig, aber nur, wenn im Inland keiner der Gerichtsstände der §§ 4 und 5 gegeben ist.
    @key 10000813/p6 -/
def zweigniederlassung (gerichtsstaende4und5 zweigsprengel : List Nat) (gericht : Nat) : Ausgang :=
  if gerichtsstaende4und5.isEmpty && zweigsprengel.contains gericht then .besteht else .nichtGeregelt

/-- **Nur ersatzweise:** Gibt es im Inland einen Gerichtsstand nach § 4 oder § 5, begründet § 6 keinen weiteren. -/
theorem asgg_zweigniederlassung_nur_ersatzweise :
    zweigniederlassung [] [7] 7 = .besteht ∧ zweigniederlassung [1] [7] 7 = .nichtGeregelt ∧ zweigniederlassung [] [7] 8 = .nichtGeregelt := by
  decide

/-- § 8 Abs 2: die drei Personenpaare. -/
inductive Paar where
  | arbeitgeberArbeitnehmer
  | arbeitgeberDritter
  | arbeitnehmerDritter
  | anderes
  deriving DecidableEq, Repr

/-- Der Anspruch, der im Zusammenhang dazukommen soll. -/
inductive Anspruch where
  /-- § 8 Abs 1: ein Anspruch nach § 50. -/
  | nachParagraf50
  /-- § 8 Abs 2: ein anderer zivilrechtlicher Anspruch; `zwingendAnderswo`: ein anderes Gericht ist ausschließlich und auch durch
      Vereinbarung nicht änderbar zuständig. -/
  | andererZivil (paar : Paar) (zwingendAnderswo : Bool)
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 8 Abs 1. -/
structure Lage where
  /-- Bei einem nach den §§ 4 bis 6 zuständigen Gericht ist eine Arbeitsrechtssache anhängig oder wird gleichzeitig anhängig gemacht. -/
  arbeitsrechtssacheDort : Bool
  /-- Mindestens eine Person ist in beiden Rechtsstreitigkeiten Partei. -/
  gemeinsamePartei : Bool
  /-- Tatsächlicher oder rechtlicher Zusammenhang. -/
  zusammenhang : Wertung
  /-- Es geht um eine Sozialrechtssache. -/
  sozialrechtssache : Bool

/-- § 8 Abs 1 und 2: ob der Anspruch bei demselben Gericht eingeklagt werden kann (‚kann‘: Befugnis des Klägers). `ausgeschlossen`
    heißt: § 8 eröffnet diesen Gerichtsstand nicht; andere Gerichtsstände bleiben. Für Sozialrechtssachen gilt § 8 nicht (RS0114909).
    @key 10000813/p8/abs1
    @key 10000813/p8/abs2 -/
def zusammenhangKlage (l : Lage) (a : Anspruch) : Ausgang :=
  if l.sozialrechtssache || !l.arbeitsrechtssacheDort || !l.gemeinsamePartei then .ausgeschlossen
  else if a matches .andererZivil .anderes _ then .ausgeschlossen
  else if a matches .andererZivil _ true then .ausgeschlossen
  else match l.zusammenhang with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **Kein Zusammenhangsgerichtsstand in Sozialrechtssachen** (RS0114909). -/
theorem asgg_zusammenhang_nicht_in_sozialrecht (z : Wertung) (a : Anspruch) :
    zusammenhangKlage ⟨true, true, z, true⟩ a = .ausgeschlossen := by
  simp [zusammenhangKlage]

/-- Alle Voraussetzungen und Ausnahmen an Beispielen; der Zusammenhang bleibt offen, wenn er nicht festgestellt ist. -/
theorem asgg_zusammenhang_faelle :
    zusammenhangKlage ⟨true, true, .ja, false⟩ .nachParagraf50 = .besteht ∧
    zusammenhangKlage ⟨false, true, .ja, false⟩ .nachParagraf50 = .ausgeschlossen ∧
    zusammenhangKlage ⟨true, false, .ja, false⟩ .nachParagraf50 = .ausgeschlossen ∧
    zusammenhangKlage ⟨true, true, .nein, false⟩ .nachParagraf50 = .ausgeschlossen ∧
    zusammenhangKlage ⟨true, true, .offen, false⟩ .nachParagraf50 = .offen ∧
    zusammenhangKlage ⟨true, true, .ja, false⟩ (.andererZivil .arbeitgeberDritter false) = .besteht ∧
    zusammenhangKlage ⟨true, true, .ja, false⟩ (.andererZivil .arbeitnehmerDritter false) = .besteht ∧
    zusammenhangKlage ⟨true, true, .ja, false⟩ (.andererZivil .arbeitgeberArbeitnehmer false) = .besteht ∧
    zusammenhangKlage ⟨true, true, .ja, false⟩ (.andererZivil .arbeitgeberDritter true) = .ausgeschlossen ∧
    zusammenhangKlage ⟨true, true, .ja, false⟩ (.andererZivil .anderes false) = .ausgeschlossen := by
  decide

end AustrianLawLean.ASGG.Gerichtsstand5
