import AustrianLawLean.IO.AufhebungWirkungen
import AustrianLawLean.IO.Bekanntmachung
import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Das Gericht bestätigt den Sanierungsplan oder versagt die Bestätigung (§§ 152 bis 155 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 152 (`NOR40117976`), § 152a (`NOR40117977`), § 152b (`NOR40117978`), § 153 (`NOR40117979`), § 154 (`NOR40117980`), § 155 (`NOR40117981`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Unzulässigkeit des Antrags (§ 141) in `IO.Sanierung` und `IO.SanierungsplanAntrag`, Sonderabsprachen (§ 150a) in `IO.SanierungsplanInhalt`, Rekursfrist in `IO.Bekanntmachung` (`rekursRechtzeitig`), freie Verfügung nach der Aufhebung (§ 59) in `IO.AufhebungWirkungen`.

* **§ 152:** Der Plan „bedarf der Bestätigung durch das Insolvenzgericht“. Gegen den Beschluss ist „weder eine Nichtigkeitsklage noch eine Wiederaufnahmsklage zulässig“.
* **§ 152a Abs 1:** Die Bestätigung ist „erst zu erteilen, wenn“ die Entlohnung des Verwalters bestimmt und gezahlt oder bei ihm sichergestellt ist, die übrigen Masseforderungen gezahlt oder sichergestellt und die Bedingungen des Plans erfüllt sind.
* **§ 152b Abs 2:** „Das Insolvenzverfahren ist mit Eintritt der Rechtskraft der Bestätigung aufgehoben.“
* **§ 153:** In drei Fällen „ist“ die Bestätigung „zu versagen“: unzulässiger Antrag, erheblicher Verfahrensfehler, Sonderabsprache.
* **§ 154:** In drei weiteren Fällen „kann“ sie „versagt werden“: Widerspruch zu den Verhältnissen des Schuldners, Widerspruch zum gemeinsamen Interesse, weniger als 30 % durch eigene Schuld.
* **§ 155:** Listen, wer Rekurs erheben kann.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 152 1/2, § 152a 1/0, § 152b 0/0, § 153 2/5, § 154 2/5, § 155 0/5; VwGH zur IO: § 152 2, § 152b 6, sonst je 0; VfGH je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 97/24h, 8 Ob 120/24s, OLG Wien 6 R 161/24a, 6 R 176/24g, OLG Linz 2 R 180/25s, 8 Ob 4/91, 8 Ob 104/08i, 8 Ob 110/98d, 8 Ob 123/11p.

* **OGH 8 Ob 97/24h, RS0135225** (2024): Stundet der Verwalter die rechtskräftig bestimmte Entlohnung bloß und verzichtet er auf die Sicherstellung, »ist zu versagen« (§ 152a Abs 1 Z 1 mit § 153 Z 2). Dort war auch eine im Plan gesetzte Frist abgelaufen. Einen »im Schrifttum als zulässig angesehenen« und »möglichen, gänzlichen Verzicht« auf die ganze Entlohnung erwähnt die Entscheidung nur; darüber war nicht zu entscheiden. **8 Ob 120/24s** (2024): Sichergestellt ist nur, worauf der Verwalter selbst zugreifen kann.
* **OGH 8 Ob 110/98d, RS0112368** (zur KO, 1999): Wird die vereinbarte Sicherheit nicht erbracht, geht der Konkurs weiter.
* **OGH 8 Ob 104/08i, RS0124276** (zur KO, 2008): Ob jemand zu Recht vom Stimmrecht ausgeschlossen war, prüft das Gericht bei der Bestätigung voll.
* **OGH RS0112863** (zur KO, 1999): Eine fehlende Vollmacht lässt sich nachbringen, eine fehlende Ladung nicht.
* **OLG Linz 2 R 180/25s** (2026): Ein Mangel ist wesentlich, wenn er das Ergebnis beeinflussen konnte; das Gericht prüft von Amts wegen, muss aber nicht ohne Anhaltspunkt nachforschen. Die Entscheidung gibt dazu die Lehre wieder.
* **OGH RS0065289, RS0065284, RS0065297** (zur KO): Kein Plan, der den Gläubigern nichts bringt und nur den Schuldner entlastet. Auch die Rechtsmittelgerichte üben das Ermessen.
* **OGH 8 Ob 4/91, RS0065305** (zur KO, 1991): Die Liste des § 155 ist abschließend; der Verwalter steht nicht darauf.
* **VwGH Ro 2022/04/0025** (2025, nur der Rechtssatz gelesen): Schon die Rechtskraft der Bestätigung hebt das Insolvenzverfahren auf.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Die frühere zweite Grenze des § 154, 40 % bei längerer Zahlungsfrist, ist entfallen; es bleibt bei 30 %.

## Befunde

* **Angenommen ist nicht bestätigt** (`io_plan_entscheidung`): Fehlt noch Geld für den Verwalter, kann das Gericht zuwarten; stundet er nur, wird die Bestätigung versagt, ebenso bei einer Sonderabsprache.
* **Stundung hilft nicht** (`io_plan_deckung`).
* **Wer ausdrücklich zugestimmt hat, kann die Bestätigung nicht bekämpfen** (`io_plan_rekurs_bestaetigung`); wer dagegen war, nicht die Versagung (`io_plan_rekurs_versagung`).

## Auslegung

* **Fehlende Voraussetzung nach § 152a:** „erst zu erteilen“ heißt, dass das Gericht zunächst zuwartet. Hat der Verwalter die bestimmte Entlohnung bloß gestundet oder ist eine im Plan gesetzte Frist für die Bedingung verstrichen, wird die Bestätigung versagt (8 Ob 97/24h).
* **Grund nach § 154 und fehlende Voraussetzung:** Beides steht nebeneinander. Das Gericht kann nach § 154 gleich versagen oder zuwarten, bis § 152a erfüllt ist; bestätigen kann es noch nicht.
* **Voller Verzicht des Verwalters:** Das Modell antwortet `offen`, weil er nicht entschieden ist.
* **Reihenfolge:** Zuerst § 153. Ein erheblicher Mangel, der nicht behoben werden kann, lässt sich durch Zahlung nicht heilen.
* **Massegläubiger** (§ 155 Abs 1 Z 3): Sie können nur rügen, dass § 152a Abs 1 Z 1 oder 2 nicht erfüllt ist.

## Spannungen

### „Kann versagt werden“ und die Materialien
**Art:** Materialien

**Wortlaut:** § 154 (`NOR40117980`): „Die Bestätigung kann versagt werden, wenn“.

**Materialien:** ErläutRV 612 BlgNR XXIV. GP, zu § 154: ‚Um zum Ausdruck zu bringen, dass die Bestätigung bereits dann zu versagen ist, wenn auch nur eine der beiden Alternativen erfüllt ist, war die Bestimmung in zwei Ziffern aufzuteilen.‘

**Modell:** `versagungMoeglich` folgt dem Wortlaut: Das Gericht kann versagen, muss aber nicht (`io_plan_ermessen`). Dafür spricht auch OGH RS0065284 (zur KO): »nach pflichtgemäßen Ermessen auch der Rechtsmittelgerichte«.

## Zeitlicher Bereich

* §§ 152 bis 155 gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 eingelangt ist (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`). Davor galten § 152 `NOR40030199`, § 152a `NOR40073779`, § 152b `NOR40073780`, § 153 `NOR12023396`, § 154 `NOR40045386`, § 155 `NOR40073781`. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Bericht des Verwalters (§ 152a Abs 2), Entscheidung über seine Rechnung (§ 152b Abs 1), Verständigungen (§ 152b Abs 4), Gerichtsgebühr für das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 152, 152a, 152b, 153, 154, 155 IO (Voraussetzungen, Versagung, Aufhebung, Rekurs), OGH 8 Ob 97/24h, 8 Ob 120/24s, 8 Ob 4/91 | `io_plan_deckung`, `io_plan_voraussetzungen`, `io_plan_mangel`, `io_plan_ermessen`, `io_plan_entscheidung`, `io_plan_aufgehoben`, `io_plan_rekurs_bestaetigung`, `io_plan_rekurs_versagung`, `io_plan_rekursfrist`

namespace AustrianLawLean.IO.SanierungsplanBestaetigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.AufhebungWirkungen (Verfuegung verfuegung)
open AustrianLawLean.IO.Bekanntmachung (rekursRechtzeitig)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Voraussetzungen der Bestätigung (§ 152a) -/

/-- Wie die Entlohnung des Verwalters gedeckt ist. -/
inductive Deckung where
  /-- Bezahlt. -/
  | gezahlt
  /-- Der Verwalter hat Geld in Händen, auf das er selbst zugreifen kann. -/
  | beimVerwalter
  /-- Er hat gestundet und verlangt keine Sicherheit. -/
  | gestundet
  /-- Es gibt nur sonstiges Vermögen oder einen Kredit, den bloß der Schuldner abrufen kann. -/
  | nurVermoegen
  /-- Er hat auf die ganze Entlohnung verzichtet. -/
  | verzicht
  deriving DecidableEq, Repr

/-- § 152a Abs 1 Z 1 mit 8 Ob 97/24h und 8 Ob 120/24s: Ist die Entlohnung gezahlt oder beim Verwalter sichergestellt? Dasselbe gilt für die Belohnung der Gläubigerschutzverbände. -/
def Deckung.genuegt : Deckung → Wertung
  | .gezahlt | .beimVerwalter => .ja
  | .gestundet | .nurVermoegen => .nein
  | .verzicht => .offen

/-- Nur Geld, an das der Verwalter selbst herankommt. -/
theorem io_plan_deckung : Deckung.gezahlt.genuegt = .ja ∧ Deckung.beimVerwalter.genuegt = .ja ∧ Deckung.gestundet.genuegt = .nein ∧ Deckung.nurVermoegen.genuegt = .nein ∧ Deckung.verzicht.genuegt = .offen := by
  decide

/-- Eine Bedingung, die im Plan für die Bestätigung steht. -/
inductive Bedingung where
  /-- Erfüllt. -/
  | erfuellt
  /-- Noch nicht erfüllt, die Zeit dafür läuft noch. -/
  | ausstaendig
  /-- Die im Plan gesetzte Frist ist verstrichen. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- Stand der Dinge vor der Bestätigung. -/
structure Stand where
  /-- Entlohnung und Belohnungen sind vom Gericht bestimmt. -/
  bestimmt : Bool
  /-- Wie sie gedeckt sind. -/
  deckung : Deckung
  /-- Alle fälligen und feststehenden sonstigen Masseforderungen sind gezahlt. -/
  masseGezahlt : Bool
  /-- Eingeklagte Masseforderungen, von denen der Verwalter weiß, sind sichergestellt. -/
  strittigeGesichert : Bool
  /-- Bedingungen des Plans für die Bestätigung. -/
  bedingungen : List Bedingung
  deriving DecidableEq, Repr

/-- § 152a Abs 1: Sind alle Voraussetzungen erfüllt?
    * @key p152a/abs1/z1
    * @key p152a/abs1/z2
    * @key p152a/abs1/z3
    * @nicht-modelliert p152a/abs2: Bericht des Verwalters. -/
def Stand.erfuellt (s : Stand) : Wertung := (Wertung.ofBool (s.bestimmt && s.masseGezahlt && s.strittigeGesichert && s.bedingungen.all (· = .erfuellt))).und s.deckung.genuegt

/-- Alles muss zusammenkommen. -/
theorem io_plan_voraussetzungen :
    let s : Stand := ⟨true, .beimVerwalter, true, true, [.erfuellt]⟩
    s.erfuellt = .ja ∧ { s with bestimmt := false }.erfuellt = .nein ∧ { s with deckung := .gestundet }.erfuellt = .nein ∧ { s with masseGezahlt := false }.erfuellt = .nein ∧ { s with strittigeGesichert := false }.erfuellt = .nein ∧ { s with bedingungen := [.erfuellt, .ausstaendig] }.erfuellt = .nein ∧ { s with deckung := .verzicht }.erfuellt = .offen := by
  decide

/-! ## Versagung (§§ 153, 154) -/

/-- Ein Fehler im Verfahren oder beim Abschluss des Plans. -/
structure Mangel where
  /-- Er kann noch behoben werden, etwa eine fehlende Vollmacht. -/
  behebbar : Wertung
  /-- Er konnte das Ergebnis beeinflussen. -/
  erheblich : Wertung
  deriving DecidableEq, Repr

/-- § 153: Muss die Bestätigung versagt werden? `unzulaessig`: Es liegt ein Grund nach § 141 vor. `sonderabsprache`: Der Plan kam durch eine Begünstigung zustande, die gegen § 150a verstößt.
    * @key p153/z1
    * @key p153/z2
    * @key p153/z3 -/
def zuVersagen (unzulaessig : Wertung) (maengel : List Mangel) (sonderabsprache : Wertung) : Wertung :=
  unzulaessig.oder (((maengel.map fun m => m.behebbar.nicht.und m.erheblich).foldr Wertung.oder .nein).oder sonderabsprache)

/-- Ein Gläubiger wurde zu Unrecht nicht zur Abstimmung zugelassen und hätte das Ergebnis gedreht: Der Plan fällt. Eine Vollmacht, die nachgebracht werden kann, schadet nicht. -/
theorem io_plan_mangel :
    zuVersagen .nein [] .nein = .nein ∧ zuVersagen .ja [] .nein = .ja ∧ zuVersagen .nein [⟨.nein, .ja⟩] .nein = .ja ∧ zuVersagen .nein [⟨.ja, .ja⟩] .nein = .nein ∧ zuVersagen .nein [⟨.nein, .nein⟩] .nein = .nein ∧ zuVersagen .nein [⟨.ja, .ja⟩, ⟨.nein, .offen⟩] .nein = .offen ∧ zuVersagen .nein [] .ja = .ja := by
  decide

/-- § 154: Kann das Gericht nach Ermessen versagen? `gegenVerhaeltnisse`: Die Begünstigungen stehen in Widerspruch zu den Verhältnissen des Schuldners. `gegenInteresse`: Der Plan widerspricht dem gemeinsamen Interesse der Gläubiger; Forderungen aus Eigenkapital ersetzenden Leistungen zählen dabei nicht. `promille`: die Quote. `eigeneSchuld`: Dass es so wenig ist, liegt an Unredlichkeit, Leichtsinn, übermäßigem Aufwand oder einem verzögerten Insolvenzantrag.
    * @key p154/t1
    * @key p154/z1
    * @key p154/z2
    * @key p154/z3 -/
def versagungMoeglich (gegenVerhaeltnisse gegenInteresse : Wertung) (promille : Nat) (eigeneSchuld : Wertung) : Wertung :=
  gegenVerhaeltnisse.oder (gegenInteresse.oder ((Wertung.ofBool (promille < 300)).und eigeneSchuld))

/-- Ab 30 Prozent schadet der eigene Leichtsinn nicht mehr. -/
theorem io_plan_ermessen :
    versagungMoeglich .nein .nein 299 .ja = .ja ∧ versagungMoeglich .nein .nein 300 .ja = .nein ∧ versagungMoeglich .nein .nein 200 .nein = .nein ∧ versagungMoeglich .ja .nein 500 .nein = .ja ∧ versagungMoeglich .nein .ja 500 .nein = .ja ∧ versagungMoeglich .nein .offen 500 .nein = .offen := by
  decide

/-- Was das Gericht mit dem angenommenen Plan tut. -/
inductive Entscheidung where
  /-- Es bestätigt ihn. -/
  | bestaetigen
  /-- Es versagt die Bestätigung. -/
  | versagen
  /-- Es kann versagen oder bestätigen. -/
  | ermessen
  /-- Es kann schon jetzt versagen oder zuwarten; bestätigen kann es noch nicht. -/
  | versagenOderZuwarten
  /-- Es wartet, bis die Voraussetzungen des § 152a erfüllt sind. -/
  | zuwarten
  /-- Nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 152 Abs 1, 152a, 153, 154: Ergebnis aus `zuVersagen`, `versagungMoeglich` und dem Stand nach § 152a.
    * @key p152/abs1
    * @key p153/t1
    * @key p152a/abs1/satz1
    * @nicht-modelliert p152/abs2: Inhalt des Beschlusses.
    * @nicht-modelliert p152/abs3/satz1: Bekanntmachung und Zustellung. -/
def entscheidung (zwingend kann : Wertung) (s : Stand) : Entscheidung :=
  if zwingend = .ja || s.bedingungen.any (· = .versaeumt) || (s.bestimmt && s.deckung = .gestundet) then .versagen
  else if zwingend = .offen || kann = .offen then .offen
  else match s.erfuellt with
    | .nein => if kann = .ja then .versagenOderZuwarten else .zuwarten
    | .offen => .offen
    | .ja => if kann = .ja then .ermessen else .bestaetigen

/-- Ein Grund nach § 153, gestundetes Honorar und eine versäumte Bedingung führen zur Versagung. Fehlt sonst noch Geld, wird gewartet. -/
theorem io_plan_entscheidung :
    let s : Stand := ⟨true, .gezahlt, true, true, []⟩
    entscheidung .nein .nein s = .bestaetigen ∧ entscheidung .ja .nein s = .versagen ∧ entscheidung .nein .ja s = .ermessen ∧ entscheidung .nein .nein { s with deckung := .gestundet } = .versagen ∧ entscheidung .nein .nein { s with deckung := .gestundet, bestimmt := false } = .zuwarten ∧ entscheidung .nein .nein { s with deckung := .nurVermoegen } = .zuwarten ∧ entscheidung .nein .ja { s with masseGezahlt := false } = .versagenOderZuwarten ∧ entscheidung .nein .nein { s with bedingungen := [.ausstaendig] } = .zuwarten ∧ entscheidung .nein .nein { s with bedingungen := [.versaeumt] } = .versagen ∧
    entscheidung .offen .nein s = .offen ∧ entscheidung .nein .offen s = .offen ∧ entscheidung .nein .nein { s with deckung := .verzicht } = .offen := by
  decide

/-! ## Aufhebung (§ 152b) -/

/-- § 152b Abs 2 und 3 mit § 59: Kann der Schuldner an diesem Tag wieder frei verfügen? `rechtskraft`: Tag, an dem die Bestätigung rechtskräftig wurde. `planSchraenktEin`: Der Plan bestimmt etwas anderes, etwa eine Überwachung.
    * @key p152b/abs2/satz1
    * @key p152b/abs3
    * @nicht-modelliert p152b/abs1: Entscheidung über die Rechnung.
    * @nicht-modelliert p152b/abs2/satz2: Anmerkung in der Insolvenzdatei.
    * @nicht-modelliert p152b/abs4: Verweis auf § 79. -/
def nachBestaetigung (rechtskraft : Option Datum) (tag : Datum) (planSchraenktEin : Bool) : Verfuegung := verfuegung rechtskraft tag planSchraenktEin

/-- Erst mit der Rechtskraft, nicht schon mit der Abstimmung oder dem Beschluss. -/
theorem io_plan_aufgehoben : nachBestaetigung none ⟨2027, 7, 1⟩ false = .nochNicht ∧ nachBestaetigung (some ⟨2027, 7, 15⟩) ⟨2027, 7, 14⟩ false = .nochNicht ∧ nachBestaetigung (some ⟨2027, 7, 15⟩) ⟨2027, 7, 15⟩ false = .frei ∧ nachBestaetigung (some ⟨2027, 7, 15⟩) ⟨2027, 7, 15⟩ true = .eingeschraenkt := by
  decide

/-! ## Rekurs (§ 155) -/

/-- Wie ein Insolvenzgläubiger zum Plan gestanden ist. -/
inductive Haltung where
  /-- Er hat ausdrücklich zugestimmt. -/
  | zugestimmt
  /-- Er hat widersprochen. -/
  | widersprochen
  /-- Er hat geschwiegen oder war nicht da. -/
  | geschwiegen
  deriving DecidableEq, Repr

/-- Wer den Beschluss bekämpfen will. -/
inductive Person where
  /-- Der Schuldner. `zugestimmt`: Er hat dem bestätigten Plan ausdrücklich zugestimmt, wie in aller Regel. -/
  | schuldner (zugestimmt : Bool)
  /-- Ein Insolvenzgläubiger. -/
  | insolvenzglaeubiger (h : Haltung)
  /-- Ein Mitschuldner oder Bürge. -/
  | mitschuldner
  /-- Ein Massegläubiger. `voraussetzungFehlt`: Eine Voraussetzung nach § 152a Abs 1 Z 1 oder 2 fehlt. -/
  | masseglaeubiger (voraussetzungFehlt : Bool)
  /-- Der Insolvenzverwalter. -/
  | verwalter
  deriving DecidableEq, Repr

/-- § 155 Abs 1 mit RS0065305: Kann er gegen die Bestätigung Rekurs erheben?
    * @key p155/abs1/satz1
    * @key p155/abs1/z1
    * @key p155/abs1/z2
    * @key p155/abs1/z3 -/
def rekursGegenBestaetigung : Person → Ausgang
  | .schuldner zugestimmt => if zugestimmt then .ausgeschlossen else .besteht
  | .insolvenzglaeubiger h => if h = .zugestimmt then .ausgeschlossen else .besteht
  | .mitschuldner => .besteht
  | .masseglaeubiger voraussetzungFehlt => befugnis (Wertung.ofBool voraussetzungFehlt)
  | .verwalter => .ausgeschlossen

/-- Wer nicht hingegangen ist, kann sich noch wehren. -/
theorem io_plan_rekurs_bestaetigung :
    rekursGegenBestaetigung (.insolvenzglaeubiger .zugestimmt) = .ausgeschlossen ∧ rekursGegenBestaetigung (.insolvenzglaeubiger .widersprochen) = .besteht ∧ rekursGegenBestaetigung (.insolvenzglaeubiger .geschwiegen) = .besteht ∧ rekursGegenBestaetigung .mitschuldner = .besteht ∧ rekursGegenBestaetigung (.masseglaeubiger true) = .besteht ∧ rekursGegenBestaetigung (.masseglaeubiger false) = .ausgeschlossen ∧
    rekursGegenBestaetigung .verwalter = .ausgeschlossen ∧ rekursGegenBestaetigung (.schuldner true) = .ausgeschlossen ∧ rekursGegenBestaetigung (.schuldner false) = .besteht := by
  decide

/-- § 155 Abs 2 mit RS0065305: Kann er gegen die Versagung Rekurs erheben?
    * @key p155/abs2/satz1
    * @key p155/abs2/z1
    * @key p155/abs2/z2 -/
def rekursGegenVersagung : Person → Ausgang
  | .schuldner _ => .besteht
  | .insolvenzglaeubiger h => if h = .widersprochen then .ausgeschlossen else .besteht
  | .mitschuldner | .masseglaeubiger _ | .verwalter => .ausgeschlossen

/-- Der Schuldner immer, die Gläubiger, wenn sie nicht dagegen waren. -/
theorem io_plan_rekurs_versagung :
    rekursGegenVersagung (.schuldner true) = .besteht ∧ rekursGegenVersagung (.schuldner false) = .besteht ∧ rekursGegenVersagung (.insolvenzglaeubiger .zugestimmt) = .besteht ∧ rekursGegenVersagung (.insolvenzglaeubiger .geschwiegen) = .besteht ∧ rekursGegenVersagung (.insolvenzglaeubiger .widersprochen) = .ausgeschlossen ∧ rekursGegenVersagung .mitschuldner = .ausgeschlossen ∧ rekursGegenVersagung (.masseglaeubiger true) = .ausgeschlossen ∧ rekursGegenVersagung .verwalter = .ausgeschlossen := by
  decide

/-- Womit der Beschluss angegriffen wird. -/
inductive Angriff where
  /-- Mit Rekurs an diesem Tag. -/
  | rekurs (tag : Datum)
  /-- Mit Nichtigkeits- oder Wiederaufnahmsklage. -/
  | klage
  deriving DecidableEq, Repr

/-- § 152 Abs 3 mit § 260 Abs 1: Kann jemand, der nach § 155 Rekurs erheben darf, die am genannten Tag öffentlich bekannt gemachte Bestätigung so noch bekämpfen?
    * @key p152/abs3/satz2 -/
def angreifbar (bekanntmachung : Datum) : Angriff → Wertung
  | .rekurs tag => rekursRechtzeitig true (some bekanntmachung) none tag
  | .klage => .nein

/-- 14 Tage ab der Bekanntmachung, danach nichts mehr. -/
theorem io_plan_rekursfrist : angreifbar ⟨2027, 6, 1⟩ (.rekurs ⟨2027, 6, 15⟩) = .ja ∧ angreifbar ⟨2027, 6, 1⟩ (.rekurs ⟨2027, 6, 16⟩) = .nein ∧ angreifbar ⟨2027, 6, 1⟩ .klage = .nein := by
  decide +kernel

end AustrianLawLean.IO.SanierungsplanBestaetigung
