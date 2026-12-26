import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.BAO.Fristen

/-!
# Gesonderte Feststellungen, Messbescheide, Zerlegung und Zuteilung (§§ 185 bis 197 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. BAO § 185 (`NOR40161285`), § 186 (`NOR40104664`), § 188
(`NOR40205347`), § 190 (`NOR40145065`), § 191 (`NOR40246301`), § 192 (`NOR12043966`), § 193 (`NOR12043967`), § 194 (`NOR40118962`),
§ 195 (`NOR12043969`), § 196 (`NOR12043970`), § 197 (`NOR12043971`), Gesetzesnummer `10003940`.

Zitate:
* **§ 186 Abs 1:** „wenn und soweit diese Feststellung für die Geltendmachung von Abgabenansprüchen von Bedeutung ist.“
* **§ 188 Abs 1:** „wenn an den Einkünften derselben Einkunftsart mehrere Personen beteiligt sind.“
* **§ 188 Abs 4 lit d:** „es sei denn, der mit dem Auftraggeber bei Auftragsvergabe vereinbarte Auftragswert übersteigt 700 000 Euro
  (ohne Umsatzsteuer).“
* **§ 191 Abs 4:** „wirkt auch gegen den Rechtsnachfolger, auf den der Gegenstand der Feststellung nach dem Feststellungszeitpunkt
  übergegangen ist oder übergeht.“
* **§ 192:** „werden diesen Bescheiden zugrunde gelegt, auch wenn der Feststellungsbescheid noch nicht rechtskräftig geworden ist.“
* **§ 193 Abs 2:** „Der Antrag kann nur bis zum Ablauf des Kalenderjahres, auf dessen Beginn die neue Feststellung beantragt wird, oder
  bis zum Ablauf eines Monates, seitdem der bisherige Feststellungsbescheid rechtskräftig geworden ist, gestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH über `ris.py judikatur "BAO §188"`, `"BAO §191"`, `"BAO §192"` (je die ersten zehn) und `"BAO §193"`, `"BAO §194"`, `"BAO §196"` (je die ersten fünf) abgefragt; zu den §§ 185, 186, 190, 195 und 197 nicht abgefragt. Ausgewählt:

* **VwGH Ra 2024/13/0118** (`ECLI:AT:VWGH:2025:RA2024130118.L01`): »dass - unabhängig davon, ob die Zurechnung von Einkünften an die Verlassenschaften rechtswirksam erfolgt ist - die Zurechnung gegenüber den übrigen Beteiligten Wirksamkeit entfaltet.«
* **VwGH Ra 2023/15/0044** (`ECLI:AT:VWGH:2024:RA2023150044.L04`): »Wird ein Feststellungsbescheid an eine nicht mehr bestehende Gemeinschaft gerichtet, so entfaltet er keine Rechtswirkungen«.
* **VwGH Ra 2020/15/0108** (`ECLI:AT:VWGH:2021:RA2020150108.L02`): »auch wenn der Feststellungsbescheid noch nicht rechtskräftig geworden ist«.
* **VwGH 2010/15/0213** (`ECLI:AT:VWGH:2013:2010150213.X06`): »Im Falle eines Antrages auf Wertfortschreibung nach § 193 Abs. 2 BAO hat somit der Antragsteller den Nachweis der Wertänderung zu erbringen«.
* **VwGH 2004/16/0229** (`ECLI:AT:VWGH:2005:2004160229.X01`): »Die Steuermessbescheide sind Grundlagenbescheide für Abgabenbescheide«.
* **VwGH Ra 2023/15/0024** (`ECLI:AT:VWGH:2024:RA2023150024.L02`): »Ein Verstoß gegen § 196 Abs. 4 BAO führt dazu, dass diesfalls zwar ein rechtswidriger, aber nicht unwirksamer Bescheid vorliegt.«


* **VfGH B1136/98** (`ECLI:AT:VFGH:1999:B1136.1998`): »Die Abgabenbehörde ist bei der Veranlagung des Steuerpflichtigen (etwa des Gesellschafters der Kommanditgesellschaft) an die einheitliche und gesonderte Feststellung gebunden.«

VfGH zu § 188 abgefragt (neun Treffer, die ersten drei gelesen), zu den übrigen Paragraphen nicht. Nicht abgefragt: BFG (im RIS nicht enthalten).

## Spannungen

Keine belegte Spannung in diesem Modul.

## Befunde

* **Befund:** Bei einem einzigen Werkvertrag unterbleibt die einheitliche Feststellung bis genau 700 000 Euro Auftragswert
  (`bao_werkvertrag_grenze`).
* **Befund:** Der Antrag auf Fortschreibung bleibt bis zum späteren der beiden Fristenden möglich (`bao_fortschreibung_frist`).

**Annahmen:** § 188 Abs 4 lit d in der Fassung für Wirtschaftsjahre nach dem 31. Dezember 2014 mit nach diesem Tag vereinbartem
Auftragswert (§ 323 Abs 44); für frühere bleibt die Ausnahme offen. § 193 Abs 2 Satz 2 nennt zwei Zeiträume mit ‚oder‘; hier genügt
die Einhaltung eines der beiden (Wertung des Wortlauts). Fristende und Postlauf nach `BAO.Fristen`; § 323c unterbrach nur Fristen im
Rechtsmittelverfahren.

## Nicht modelliert

* Die Voraussetzungen der Fortschreibung nach dem Bewertungsgesetz (Bewertungsgesetz), die Berechnung der Messbeträge und der Zerlegung, die
  Mitteilungen an die Körperschaften, die Einsicht der Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 185–197 BAO (Feststellungs-, Mess- und Zerlegungsbescheide) | `bao_werkvertrag_grenze`, `bao_feststellung_beispiele`, `bao_fortschreibung_frist`, `bao_messbetrag_beispiele`

namespace AustrianLawLean.BAO.Feststellungen185

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen

-- @nicht-modelliert p185/t1: Verweis auf §§ 186 und 188 und auf andere Abgabenvorschriften, die Feststellungen anordnen

/-! ## Einheitswerte (§ 186) -/

/-- § 186 Abs 1: Ist der Einheitswert gesondert festzustellen? Wenn er für die Geltendmachung von Abgabenansprüchen bedeutsam ist.
    @key p186/abs1 -/
def einheitswertFeststellen (bedeutsam : Bool) : Bool := bedeutsam

/-- § 186 Abs 2 und Abs 3 Satz 2: Einheitlich festzustellen und auf die Beteiligten zu verteilen, wenn mehrere beteiligt sind.
    @key p186/abs2, p186/abs3/satz2 -/
def einheitlichUndVerteilt (beteiligte : Nat) : Bool := decide (2 ≤ beteiligte)

-- @nicht-modelliert p186/abs3/satz1: mit dem Einheitswert sind Art und Zurechnung (§ 24) festzustellen
-- @nicht-modelliert p186/abs4: Einsichtsrecht der Gemeinden für die Grundsteuer

/-! ## Gemeinschaftliche Einkünfte (§ 188) -/

/-- Die Einkunftsart einer Personenvereinigung. -/
inductive Art where
  /-- Land- und Forstwirtschaft. -/
  | landForst
  /-- Gewerbebetrieb. -/
  | gewerbe
  /-- Selbständige Arbeit. -/
  | selbstaendig
  /-- Vermietung und Verpachtung unbeweglichen Vermögens. -/
  | vermietung
  /-- Eine andere Einkunftsart. -/
  | andere
  deriving DecidableEq, Repr

/-- Eine Personenvereinigung ohne eigene Rechtspersönlichkeit mit Einkünften. -/
structure Vereinigung where
  /-- Art der Einkünfte. -/
  art : Art
  /-- Zahl der an den Einkünften beteiligten Personen. -/
  beteiligte : Nat
  /-- Das unbewegliche Vermögen liegt im Inland. -/
  vermoegenImInland : Bool
  /-- Geschäftsleitung, Sitz oder Betriebsstätte im Inland. -/
  inlandsBezug : Bool
  /-- An allen Grundstücksanteilen besteht Wohnungseigentum, und die Feststellung beträfe nur allgemeine Teile. -/
  nurAllgemeineTeileBeiWE : Bool
  /-- Alleiniger Zweck ist die Erfüllung eines einzigen Werk- oder Werklieferungsvertrags, und die Vereinigung ist nach bürgerlichem
      Recht nicht rechtsfähig. -/
  einzigerWerkvertrag : Bool
  /-- Bei Auftragsvergabe vereinbarter Auftragswert ohne Umsatzsteuer in Cent. -/
  auftragswert : Nat
  /-- Wirtschaftsjahr und Vereinbarung des Auftragswerts liegen nach dem 31. Dezember 2014 (§ 323 Abs 44). -/
  nach2014 : Bool
  deriving DecidableEq, Repr

/-- § 188 Abs 4 lit a bis c: Ausnahmen nach dem Ort des Vermögens, dem Inlandsbezug und dem Wohnungseigentum.
    @key p188/abs4/satz1, p188/abs4/lita, p188/abs4/litb, p188/abs4/litc -/
def ausgenommenNachLage (v : Vereinigung) : Bool :=
  match v.art with
  | .landForst => !v.vermoegenImInland
  | .vermietung => !v.vermoegenImInland || v.nurAllgemeineTeileBeiWE
  | .gewerbe | .selbstaendig => !v.inlandsBezug
  | .andere => false

/-- § 188 Abs 4 lit d: Ausnahme für die Gemeinschaft eines einzigen Werkvertrags bis 700 000 Euro Auftragswert.
    @key p188/abs4/litd -/
def ausgenommenWerkvertrag (v : Vereinigung) : Wertung :=
  if v.einzigerWerkvertrag && !decide (70000000 < v.auftragswert) then (if v.nach2014 then .ja else .offen) else .nein

/-- § 188 Abs 1 und 4: Sind die Einkünfte einheitlich und gesondert festzustellen? Die genannten Einkunftsarten, mehrere Beteiligte,
    keine Ausnahme.
    @key p188/abs1/satz1, p188/abs1/lita, p188/abs1/litb, p188/abs1/litc, p188/abs1/litd, p188/abs1/s1 -/
def feststellung (v : Vereinigung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (v.art ≠ .andere) && decide (2 ≤ v.beteiligte) && !ausgenommenNachLage v))
    (Wertung.nicht (ausgenommenWerkvertrag v))

-- @nicht-modelliert p188/abs3: die Verteilung des Betrags auf die Teilhaber gehört zum Gegenstand der Feststellung

/-- § 188 Abs 5 und § 191 Abs 5: Wirkt der Bescheid gegenüber einer Person, der im Spruch Einkünfte zugerechnet oder nicht
    zugerechnet werden? Nicht oder nicht mehr existente und handlungsunfähige Personen erfasst er nicht, die übrigen schon.
    @key p188/abs5/satz1, p188/abs5/satz2, p191/abs5/satz1, p191/abs5/satz2, p191/abs3/satz2 -/
def einkuenfteBescheidWirkt (imSpruch existent handlungsfaehig : Bool) : Bool := imSpruch && existent && handlungsfaehig

/-! ## Verfahren und Wirkung (§§ 190 bis 192) -/

-- @nicht-modelliert p190/abs1/satz1: die Vorschriften über die Abgabenfestsetzung gelten sinngemäß
-- @nicht-modelliert p190/abs1/satz2: dasselbe für Bescheide, nach denen Feststellungen zu unterbleiben haben
-- @nicht-modelliert p190/abs2: Feststellungen sind selbständig anfechtbar

/-- Worüber ein Feststellungsbescheid ergeht. -/
inductive Gegenstand where
  /-- Einheitswert, eine Person zugerechnet. -/
  | einheitswertEiner
  /-- Einheitswert, mehrere beteiligt. -/
  | einheitswertMehrere
  /-- Gemeinschaftliche Einkünfte (§ 188). -/
  | einkuenfte
  /-- Alle übrigen Fälle. -/
  | uebrige
  deriving DecidableEq, Repr

/-- An wen der Bescheid ergeht. -/
inductive Adressat where
  /-- Wem die wirtschaftliche Einheit zugerechnet wird. -/
  | zugerechneter
  /-- Die Personenvereinigung. -/
  | gemeinschaft
  /-- Die früher Beteiligten. -/
  | ehemaligeBeteiligte
  /-- Die von der Feststellung Betroffenen. -/
  | betroffene
  deriving DecidableEq, Repr

/-- § 191 Abs 1 und 2: Adressat; ist die Gemeinschaft schon beendigt, die damals Beteiligten.
    @key p191/abs1/satz1, p191/abs1/lita, p191/abs1/litc, p191/abs1/lite, p191/abs2 -/
def adressat (g : Gegenstand) (beendigt : Bool) : Adressat :=
  match g with
  | .einheitswertEiner => .zugerechneter
  | .einheitswertMehrere | .einkuenfte => if beendigt then .ehemaligeBeteiligte else .gemeinschaft
  | .uebrige => .betroffene

/-- § 191 Abs 3 Satz 1 und Abs 4: Wirkt ein Einheitswertbescheid gegen eine Person? Gegen Beteiligte; gegen den Rechtsnachfolger (auch
    im Besitz) nur bei Grundbesitz oder Gewerbeberechtigung, wenn der Gegenstand nach dem Feststellungszeitpunkt übergegangen ist.
    @key p191/abs3/satz1, p191/abs4/satz1, p191/abs4/satz2 -/
def einheitswertWirktGegen (beteiligt nachfolger grundbesitzOderGewerbe uebergangNachStichtag : Bool) : Bool :=
  beteiligt || (nachfolger && grundbesitzOderGewerbe && uebergangNachStichtag)

/-- § 191 Abs 6: Eine bei Bekanntgabe nicht mehr existente oder handlungsunfähige Beteiligung: der Bescheid wirkt erst gegen
    Rechtsnachfolger oder Vertreter, wenn er ihnen nachträglich bekannt gegeben wird.
    @key p191/abs6/satz1, p191/abs6/satz2 -/
def einheitswertNachfolgerWirksam (nachtraeglichBekanntgegeben : Bool) : Bool := nachtraeglichBekanntgegeben

-- @nicht-modelliert p192/t1: Feststellungen werden anderen Bescheiden zugrunde gelegt, auch vor Rechtskraft

/-! ## Fortschreibung (§ 193) -/

/-- § 193 Abs 1: Stichtag der amtswegigen Fortschreibung: der 1. Jänner des Jahres, in dem die Voraussetzungen erstmals vorliegen.
    @key p193/abs1/satz1 -/
def amtswegigerStichtag (jahrErstmals : Nat) : Datum := ⟨jahrErstmals, 1, 1⟩

-- @nicht-modelliert p193/abs1/satz2: der frühere Bescheid tritt insoweit außer Kraft, als der Fortschreibungsbescheid abweicht
-- @nicht-modelliert p193/abs2/satz1: Erlassung auf Antrag, erforderlichenfalls von Amts wegen
-- @nicht-modelliert p193/abs2/satz4: verweist auf § 134 Abs 2 (Fristverlängerung)

/-- § 193 Abs 2 Satz 2: Spätestes Ende für den Antrag: der spätere der beiden Zeitpunkte Jahresende (des Jahres, auf dessen Beginn
    fortgeschrieben werden soll) und ein Monat ab Rechtskraft des bisherigen Bescheids.
    @key p193/abs2/satz2 -/
def antragsfristEnde (k : Kalender) (jahr : Nat) (rechtskraft : Datum) : Tag :=
  Nat.max (fristEnde k (.tage 0) ⟨jahr, 12, 31⟩) (fristEnde k (.monate 1) rechtskraft)

/-- § 193 Abs 2: Ist der Antrag rechtzeitig? Eine Erklärung zur Feststellung des Einheitswerts gilt als Antrag (Satz 3).
    @key p193/abs2/satz2, p193/abs2/satz3 -/
def antragRechtzeitig (k : Kalender) (jahr : Nat) (rechtskraft : Datum) (e : Einbringung) : Rechtzeitig :=
  rechtzeitig (antragsfristEnde k jahr rechtskraft) e false

/-! ## Messbeträge, Zerlegung, Zuteilung (§§ 194 bis 197) -/

-- @nicht-modelliert p194/abs1/satz1: das Finanzamt setzt den Steuermessbetrag fest, wenn Abgabenvorschriften dies anordnen
-- @nicht-modelliert p194/abs1/satz2: selbständig anfechtbar
-- @nicht-modelliert p194/abs2: die Vorschriften über die Abgabenfestsetzung gelten sinngemäß
-- @nicht-modelliert p194/abs3: die Festsetzung enthält die Feststellung der Abgabepflicht
-- @nicht-modelliert p194/abs4/satz1: Mitteilung an die berechtigten Körperschaften
-- @nicht-modelliert p194/abs4/satz2: elektronische Übermittlung
-- @nicht-modelliert p195/t1: Messbeträge werden Abgabenbescheiden zugrunde gelegt, auch vor Rechtskraft
-- @nicht-modelliert p196/abs1: Zerlegung, soweit die Abgabenvorschriften sie anordnen
-- @nicht-modelliert p196/abs2/satz1: das Finanzamt erlässt den Zerlegungsbescheid
-- @nicht-modelliert p196/abs2/satz2: die Vorschriften über die Abgabenfestsetzung gelten sinngemäß
-- @nicht-modelliert p196/abs4: Adressaten des Zerlegungsbescheids
-- @nicht-modelliert p197/abs3: das Zerlegungsrecht gilt sinngemäß

/-- § 194 Abs 5: Wirkt ein Grundsteuermessbescheid gegen den Rechtsnachfolger (auch im Besitz)? Zur Abgabepflicht und zur Höhe, wenn der
    Gegenstand nach dem Feststellungszeitpunkt übergegangen ist.
    @key p194/abs5/satz1, p194/abs5/satz2 -/
def messbescheidWirktGegenNachfolger (grundsteuer betrifftPflichtOderHoehe uebergangNachStichtag : Bool) : Bool :=
  grundsteuer && betrifftPflichtOderHoehe && uebergangNachStichtag

/-- § 196 Abs 3: Enthält der Zerlegungsbescheid das Notwendige?
    @key p196/abs3/satz1, p196/abs3/lita, p196/abs3/litb, p196/abs3/litc -/
def zerlegungsbescheidVollstaendig (hoehe anteile grundlagen : Bool) : Bool := hoehe && anteile && grundlagen

/-- § 197 Abs 1: Zuteilungsbescheid bei Streit über die berechtigte Körperschaft oder den Zeitraum, wenn der Betrag ganz einer
    zuzuteilen ist, auf Antrag einer Partei.
    @key p197/abs1 -/
def zuteilungNachAbs1 (ganzEinerZuzuteilen streit antragPartei : Bool) : Bool := ganzEinerZuzuteilen && streit && antragPartei

/-- § 197 Abs 2: Zuteilungsbescheid bei Streit über den Übergang eines Anteils auf eine andere Körperschaft, auf Antrag der am
    Zerlegungsverfahren nicht beteiligten Körperschaft.
    @key p197/abs2 -/
def zuteilungNachAbs2 (streitUebergang antragNichtBeteiligte : Bool) : Bool := streitUebergang && antragNichtBeteiligte

/-! ## Beispiele -/

/-- Eine gewerbliche Gemeinschaft mit zwei Beteiligten und Inlandsbezug (Beispiel). -/
def musterVereinigung : Vereinigung := ⟨.gewerbe, 2, true, true, false, false, 0, true⟩

theorem bao_werkvertrag_grenze :
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000000 } = .nein ∧
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000001 } = .ja ∧
    feststellung { musterVereinigung with einzigerWerkvertrag := true, auftragswert := 70000000, nach2014 := false } = .offen := by
  decide

theorem bao_feststellung_beispiele :
    feststellung musterVereinigung = .ja ∧ feststellung { musterVereinigung with beteiligte := 1 } = .nein ∧
    feststellung { musterVereinigung with art := .andere } = .nein ∧ ausgenommenNachLage { musterVereinigung with art := .andere } = false ∧ feststellung { musterVereinigung with inlandsBezug := false } = .nein ∧
    feststellung { musterVereinigung with art := .selbstaendig, inlandsBezug := false } = .nein ∧
    feststellung { musterVereinigung with art := .landForst, vermoegenImInland := false } = .nein ∧
    feststellung { musterVereinigung with art := .vermietung, vermoegenImInland := false } = .nein ∧
    feststellung { musterVereinigung with art := .vermietung, nurAllgemeineTeileBeiWE := true } = .nein ∧
    feststellung { musterVereinigung with art := .vermietung, inlandsBezug := false } = .ja ∧
    feststellung { musterVereinigung with art := .landForst, inlandsBezug := false } = .ja ∧
    feststellung { musterVereinigung with vermoegenImInland := false } = .ja ∧
    einheitswertFeststellen true = true ∧ einheitswertFeststellen false = false ∧ einheitlichUndVerteilt 2 = true ∧
    einheitlichUndVerteilt 1 = false ∧ einkuenfteBescheidWirkt true true true = true ∧ einkuenfteBescheidWirkt true false true = false ∧
    einkuenfteBescheidWirkt true true false = false ∧ einkuenfteBescheidWirkt false true true = false ∧
    adressat .einheitswertEiner true = .zugerechneter ∧ adressat .einheitswertMehrere false = .gemeinschaft ∧
    adressat .einheitswertMehrere true = .ehemaligeBeteiligte ∧ adressat .einkuenfte false = .gemeinschaft ∧
    adressat .einkuenfte true = .ehemaligeBeteiligte ∧ adressat .uebrige true = .betroffene ∧
    einheitswertWirktGegen true false false false = true ∧ einheitswertWirktGegen false true true true = true ∧
    einheitswertWirktGegen false true false true = false ∧ einheitswertWirktGegen false true true false = false ∧
    einheitswertWirktGegen false false true true = false ∧ einheitswertNachfolgerWirksam false = false ∧
    einheitswertNachfolgerWirksam true = true := by
  decide

/-- § 193 Abs 2: Rechtskraft am 2. März 2026; bis Jahresende 2026 ist der Antrag auf den 1. Jänner 2026 rechtzeitig. Rechtskraft am
    15. Dezember 2026: die Monatsfrist läuft in das Folgejahr. -/
theorem bao_fortschreibung_frist :
    antragRechtzeitig kalender2026 2026 ⟨2026, 3, 2⟩ ⟨tagNr 2026 12 31, some (tagNr 2027 1 5)⟩ = .rechtzeitig ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 3, 2⟩ ⟨tagNr 2027 1 1, some (tagNr 2027 1 5)⟩ = .verspaetet ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 12, 15⟩ ⟨tagNr 2027 1 15, some (tagNr 2027 1 20)⟩ = .rechtzeitig ∧
    antragRechtzeitig kalender2026 2026 ⟨2026, 12, 15⟩ ⟨tagNr 2027 1 16, some (tagNr 2027 1 20)⟩ = .verspaetet ∧
    amtswegigerStichtag 2026 = ⟨2026, 1, 1⟩ := by
  decide

theorem bao_messbetrag_beispiele :
    messbescheidWirktGegenNachfolger true true true = true ∧ messbescheidWirktGegenNachfolger false true true = false ∧
    messbescheidWirktGegenNachfolger true false true = false ∧ messbescheidWirktGegenNachfolger true true false = false ∧
    zerlegungsbescheidVollstaendig true true true = true ∧ zerlegungsbescheidVollstaendig false true true = false ∧
    zerlegungsbescheidVollstaendig true false true = false ∧ zerlegungsbescheidVollstaendig true true false = false ∧
    zuteilungNachAbs1 true true true = true ∧ zuteilungNachAbs1 false true true = false ∧ zuteilungNachAbs1 true false true = false ∧
    zuteilungNachAbs1 true true false = false ∧ zuteilungNachAbs2 true true = true ∧ zuteilungNachAbs2 true false = false ∧
    zuteilungNachAbs2 false true = false := by
  decide

end AustrianLawLean.BAO.Feststellungen185
