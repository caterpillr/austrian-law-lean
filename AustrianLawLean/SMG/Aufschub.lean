import AustrianLawLean.SMG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Therapie statt Strafe: Aufschub des Strafvollzugs (§ 39 SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 39 (`NOR40124590`), so
seit dem 1. Jänner 2011 (§ 47 Abs 10). Frühere Fassungen `NOR40093198` (2008 bis 2010) und `NOR12141048` (1998 bis 2007)
sind nicht modelliert; für Urteile erster Instanz vor dem 1. Jänner 2011 gibt es keine Antwort (RG0000068).

Zitate:
* **§ 39 SMG:**
  * § 39 Abs 1 Satz 1: „Der Vollzug einer nach diesem Bundesgesetz außer nach § 28a Abs. 2, 4 oder 5 oder einer wegen einer Straftat, die mit der Beschaffung von Suchtmitteln in Zusammenhang steht, verhängten Geldstrafe oder drei Jahre nicht übersteigenden Freiheitsstrafe ist nach Anhörung der Staatsanwaltschaft – auch noch nach Übernahme in den Strafvollzug (§ 3 Abs. 4 Strafvollzugsgesetz – StVG) – für die Dauer von höchstens zwei Jahren aufzuschieben, wenn“
  * § 39 Abs 1 Z 1: „der Verurteilte an Suchtmittel gewöhnt ist und sich bereit erklärt, sich einer notwendigen und zweckmäßigen, ihm nach den Umständen möglichen und zumutbaren und nicht offenbar aussichtslosen gesundheitsbezogenen Maßnahme, gegebenenfalls einschließlich einer bis zu sechs Monate dauernden stationären Aufnahme, zu unterziehen, und“
  * § 39 Abs 1 Z 2: „im Fall der Verurteilung zu einer 18 Monate übersteigenden Freiheitsstrafe wegen einer Straftat, die mit der Beschaffung von Suchtmitteln in Zusammenhang steht, der Vollzug der Freiheitsstrafe nicht im Hinblick auf die Gefährlichkeit des Täters geboten erscheint, insbesondere weil die Verurteilung wegen Straftaten erfolgt ist, die unter Anwendung erheblicher Gewalt gegen Personen begangen worden sind.“
  * § 39 Abs 2 Satz 1: „Das Gericht kann die Art der gesundheitsbezogenen Maßnahme bestimmen (§ 11 Abs. 2 Z 1 bis 5).“
  * § 39 Abs 2 Satz 2: „Liegt bereits eine Stellungnahme einer der in § 35 Abs. 3 Z 2 genannten Stellen oder das Ergebnis der Begutachtung durch den Arzt einer Einrichtung oder Vereinigung nach § 15 vor, so hat das Gericht die Stellungnahme oder das Ergebnis der Begutachtung für die Bestimmung der Maßnahme und die Beurteilung der Voraussetzungen und Bedingungen des Abs. 1 Z 1 heranzuziehen, es sei denn, dass eine Änderung der dafür erheblichen Umstände anzunehmen wäre.“
  * § 39 Abs 3: „Das Gericht kann den Verurteilten auffordern, Bestätigungen über den Beginn und den Verlauf der gesundheitsbezogenen Maßnahme vorzulegen.“
  * § 39 Abs 4 Satz 1: „Der Aufschub ist zu widerrufen und die Strafe zu vollziehen,“
  * § 39 Abs 4 Z 1: „wenn der Verurteilte sich einer gesundheitsbezogenen Maßnahme, zu der er sich gemäß Abs. 1 Z 1 bereit erklärt hat, nicht unterzieht oder es unterlässt, sich ihr weiterhin zu unterziehen, oder“
  * § 39 Abs 4 Z 2: „wenn der Verurteilte wegen einer Straftat nach diesem Bundesgesetz oder wegen einer im Zusammenhang mit seiner Gewöhnung an Suchtmittel begangenen Straftat neuerlich verurteilt wird“
  * § 39 Abs 4 Schlussteil: „und der Vollzug der Freiheitsstrafe geboten erscheint, um den Verurteilten von der Begehung weiterer Straftaten abzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Rechtssätze der Justiz zu § 39 (20 Treffer) und Volltextsuchen: »"§ 39 Abs 4" SMG Widerruf
Aufschub geboten erscheint« (48 Treffer), »"§ 39 Abs 4 Z 1 SMG" Widerruf Vollzug geboten« (40), »SMG §39 Aufschub des
Strafvollzugs nicht übersteigt drei Jahre« (1). VwGH und VfGH nicht abgefragt. Im Volltext gelesen: OLG Graz 10Bs111/24k
(2024), 8Bs147/26t und 10Bs254/26t (2026), OLG Wien 17Bs299/26h und 18Bs236/26a (2026), OLG Linz 10Bs184/26v (2026).
* § 39, OGH **RS0132035** (`ECLI:AT:OGH0002:2018:RS0132035`, 13Os144/17a; 11Os98/19z; 14Os4/23d (14Os5/23a; 14Os6/23y); 2023-02-28): »Die mit Urteil verhängte Freiheitsstrafe und Strafen, auf die sich eine gleichzeitig ergangene Widerrufsentscheidung bezieht, bilden den Gegenstand ein und derselben Strafvollzuganordnung. Maßstab der Prüfung des Vorliegens der zeitlichen Voraussetzungen des § 6 Abs 1 StVG bildet die Gesamtdauer der nach der Strafvollzugsanordnung zu vollziehenden Freiheitsstrafe.«
* § 39, OGH **RW0000944** (`ECLI:AT:OLG0009:2017:RW0000944`, 132Bs129/17s; 2017-05-19): »Die Anordnung des Vollzugs des Strafurteils (dh der Erlass der Strafvollzugsanordnung iSd § 3 Abs 1 StVG) steht gem § 7 Abs 1 StVG und § 397 letzter Satz StPO dem Vorsitzenden des erkennenden Gerichtes zu. Wenn gleichzeitig mit dem Urteil ein Widerrufsbeschluss gem § 494a Abs 4 StPO gefasst wurde, ist das den Widerruf der bedingten Nachsicht oder bedingten Entlassung aussprechende Gericht auch erkennendes Gericht iSd § 397 StPO, sodass diesem auch die Anordnung des Vollzugs der Widerrufsentscheidung obliegt. Übersteigt die (insgesamt) zu vollziehende, den Gegenstand der Strafvollzugsanordnung bildende Strafe ein Ausmaß von drei Jahren, steht dies der Anwendung des § 39 Abs 1 SMG entgegen.«
* § 39, OGH **RS0131858** (`ECLI:AT:OGH0002:2017:RS0131858`, 12Os21/17f; 2017-11-15): »Da § 28a Abs 3 zweiter Fall SMG nicht bloß die Strafbefugnis beschränkt, sondern den anzuwendenden Strafsatz (§ 28a Abs 2 SMG) verändert, kommt ein Aufschub des Strafvollzugs zwecks Durchführung einer gesundheitsbezogenen Maßnahme im Fall eines Schuldspruchs nach § 28a Abs 3 SMG in Betracht. Bei einem Schuldspruch nur nach § 28a Abs 2 SMG ohne zusätzliche Annahme der Privilegierung gemäß § 28a Abs 3 SMG greift § 39 Abs 1 SMG nicht.«
* § 39, OGH **RS0133637** (`ECLI:AT:OGH0002:2021:RS0133637`, 12Os34/21y (12Os35/21w, 12Os36/21t); 2021-04-22): »Der Strafaufschub nach § 39 Abs 1 SMG ist nur bis zum Beginn des Vollzugs der betreffenden Strafe zulässig. Einzig für die Übernahme in den Strafvollzug (§ 3 Abs 4 StVG) sieht § 39 Abs 1 SMG eine Ausnahme vor. Bei einer bis dahin erfolgten Antragstellung des Verurteilten oder von Amts wegen begonnenen Prüfung ist der Strafvollzug auch noch nach diesem Zeitpunkt aufzuschieben, sofern die Voraussetzungen dafür vorliegen.«
* § 39, OGH **RG0000071** (`ECLI:AT:OLG0639:2011:RG0000071`, 9Bs240/11d; 2011-07-13): »Nach Widerruf des gemäß § 39 Abs 1 SMG gewährten Aufschubes ist die Strafe gemäß § 39 Abs 4 SMG zu vollziehen. Ein neuerlicher Aufschub nach § 39 Abs 1 SMG ist nicht möglich.«
* § 39, OGH **RS0119760** (`ECLI:AT:OGH0002:2005:RS0119760`, 12Os8/05a; 2005-02-17): »Die Bestimmungen des § 39 SMG dienen der Fortführung und Erweiterung des mit der SGG-Novelle 1985 BGBl 184 in das SGG eingefügten Modells ‚Therapie statt Strafvollzug‘ (RV 110 Blg NR 20. GP 51), dessen Grundintention darin besteht, hinkünftige Delinquenz von Straftätern durch gesundheitsbezogene Maßnahmen (§ 11 Abs 2 SMG) hintanzuhalten. Dies setzt logisch voraus, dass die vom Gesetz als Aufschubsvoraussetzung geforderte Gewöhnung an ein Suchtmittel für die Tatbegehung (zumindest mit-)kausal gewesen sein muss, weil die Behandlung einer Sucht, die keinen Kausalzusammenhang mit der abgeurteilten Straftat aufweist, nicht als geeignet angesehen werden kann, künftiges strafbares Verhalten des Täters zu verhindern.«
* § 39, OGH **RG0000068** (`ECLI:AT:OLG0639:2011:RG0000068`, 10Bs61/11p; 2011-03-31): »Wurde das Urteil in erster Instanz vor Inkrafttreten des Budgetbegleitgesetzes 2011, BGBl I 2010/111 (mit 1.Jänner 2011) gefällt, ist § 39 SMG nicht in der dadurch geänderten Fassung anzuwenden.«
* § 39, OGH **RL0000113** (`ECLI:AT:OLG0459:2011:RL0000113`, 8Bs375/11w; 2011-12-16): »Voraussetzung für die Gewährung eines Strafaufschubes nach § 39 Abs 1 Z 1 SMG ist nicht, dass ein Behandlungserfolg (iSd § 40 SMG) innerhalb eines halben Jahres zu erwarten ist.«
* § 39, OGH **RL0000124** (`ECLI:AT:OLG0459:2012:RL0000124`, 9Bs48/12s; 2012-03-09): »Die zweijährige Frist für einen Aufschub des Strafvollzugs nach § 39 Abs 1 SMG beginnt (analog § 6 Abs 1 StVG) mit dem Tag, an dem der Verurteilte die Strafe ohne Aufschub hätte antreten müssen. Befindet sich der Verurteilte bereits in Haft, ist jener Tag entscheidend, an dem er in den Vollzug der nach § 39 Abs 1 SMG maßgeblichen Strafhaft übernommen werden müsste.«

Eingearbeitet: Maßstab der drei Jahre ist die Gesamtdauer nach der Strafvollzugsanordnung samt Widerruf (RS0132035,
RW0000944). § 28a Abs 2 mit der Privilegierung des Abs 3 bleibt aufschubfähig (RS0131858). Rechtzeitig ist der Antrag (oder
die amtswegige Prüfung) bis zum Beginn des Vollzugs dieser Strafe; die bloße Übernahme schadet nicht (RS0133637). Die
Gewöhnung muss für die Tat mitursächlich gewesen sein (RS0119760). Ein Erfolg binnen eines halben Jahres muss nicht zu
erwarten sein (RL0000113). Der Höchstzeitraum beginnt mit dem Tag, an dem die Strafe ohne Aufschub anzutreten gewesen wäre
(RL0000124). OLG Graz und OLG Wien verlangen auch beim Widerruf nach Z 1, dass der Vollzug geboten erscheint.

## Spannungen

* RL0000120 (2012) und RL0000200 (2019) verlangen den Antrag vor der Übernahme in den Strafvollzug; der Wortlaut seit 2011
  („auch noch nach Übernahme in den Strafvollzug“) und RS0133637 (OGH 2021) lassen die Übernahme unschädlich. Das Modell
  folgt Wortlaut und OGH.
* RS0122195 (Strafdrohung muss aus dem SMG stammen, um „nach diesem Bundesgesetz“ zu gelten) erging zur alten Fassung mit
  zwei Jahren; nicht modelliert, die Grundlage der Strafe ist Eingabewert.

## Befunde

* **Was Z 2 nur bei Beschaffungstaten über 18 Monaten verlangt (`smg39Gefaehrlichkeit`):** Bei Taten nach dem SMG spielt
  die Gefährlichkeit für den Aufschub keine Rolle, auch bei mehr als 18 Monaten.
* **Grenzen (`smg39Dauer`):** Genau drei Jahre und genau 18 Monate sind erfasst beziehungsweise nicht „übersteigend“.
* **Widerruf braucht zusätzlich, dass der Vollzug geboten erscheint (`smg39WiderrufBrauchtGebotenheit`):** Der Schlussteil
  gilt für beide Ziffern.

**Annahmen:** (1) `zuVollziehendMonate` ist die Gesamtdauer der nach der Strafvollzugsanordnung zu vollziehenden Freiheitsstrafen
(einschließlich Widerruf); `verhaengtMonate` die im Urteil verhängte Strafe für Z 2. (2) ‚Notwendig, zweckmäßig, möglich,
zumutbar, nicht offenbar aussichtslos‘ sind Wertungen. (3) Die Anhörung der Staatsanwaltschaft ist Verfahrensschritt, keine
Voraussetzung.

## Nicht modelliert

* Verfahren, Sachverständige, Zuständigkeit (§ 7 StVG), Aufschub nach §§ 4 bis 6 StVG (siehe `StVG.Aufschub`) und § 68a StVG.
* @nicht-modelliert p39/abs3: Ermessen ohne eigene Voraussetzung (das Gericht kann Bestätigungen verlangen)
* @nicht-modelliert p39/abs2/satz1: Ermessen ohne eigene Voraussetzung (Art der Maßnahme nach § 11 Abs 2 Z 1 bis 5 bestimmbar)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39 SMG, OGH RS0132035, RS0133637 | `smg39Dauer`, `smg39Gefaehrlichkeit`, `smg39WiderrufBrauchtGebotenheit`

namespace AustrianLawLean.SMG.Aufschub

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Wofür die Strafe verhängt ist. -/
inductive Grundlage where
  /-- Nach dem SMG, außer § 28a Abs 2, 4 und 5. -/
  | smg
  /-- § 28a Abs 2 mit der Privilegierung nach § 28a Abs 3 (RS0131858). -/
  | smg28aAbs2Privilegiert
  /-- § 28a Abs 2 (ohne Abs 3), Abs 4 oder Abs 5. -/
  | smg28aAusgenommen
  /-- Straftat im Zusammenhang mit der Beschaffung von Suchtmitteln. -/
  | beschaffung
  | andere
  deriving DecidableEq, Repr

/-- Die verhängte Sanktion. -/
inductive Strafe where
  | geldstrafe
  /-- Freiheitsstrafe: im Urteil verhängt und insgesamt zu vollziehen, in Monaten. -/
  | freiheitsstrafe (verhaengtMonate zuVollziehendMonate : Nat)
  deriving DecidableEq, Repr

/-- Höchstdauer des Aufschubs: zwei Jahre.

    * @key p39/abs1/satz1 -/
def dauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 24)

/-- Ist die Strafe nach Grundlage und Höhe aufschubfähig (Eingang des Abs 1)?

    * @key p39/abs1/satz1 -/
def aufschubfaehig (g : Grundlage) (s : Strafe) : Bool :=
  (g == .smg || g == .smg28aAbs2Privilegiert || g == .beschaffung) &&
    (match s with
     | .geldstrafe => true
     | .freiheitsstrafe _ z => decide (z ≤ 36))

/-- Die persönlichen Voraussetzungen des Abs 1 Z 1. -/
structure Person where
  gewoehnt : Wertung
  /-- Die Gewöhnung war für die Tat mitursächlich (RS0119760). -/
  mitursaechlich : Wertung
  bereitSichZuUnterziehen : Bool
  notwendigUndZweckmaessig : Wertung
  moeglichUndZumutbar : Wertung
  offenbarAussichtslos : Wertung
  deriving DecidableEq, Repr

/-- Z 1.

    * @key p39/abs1/z1 -/
def z1 (p : Person) : Wertung :=
  p.gewoehnt.und (p.mitursaechlich.und ((if p.bereitSichZuUnterziehen then Wertung.ja else Wertung.nein).und
    (p.notwendigUndZweckmaessig.und (p.moeglichUndZumutbar.und p.offenbarAussichtslos.nicht))))

/-- Z 2: nur für Beschaffungstaten mit mehr als 18 Monaten verhängter Freiheitsstrafe.

    * @key p39/abs1/z2 -/
def z2 (g : Grundlage) (s : Strafe) (gefaehrlichkeitGebietetVollzug : Wertung) : Wertung :=
  if g == .beschaffung then
    (match s with
     | .freiheitsstrafe v _ => if 18 < v then gefaehrlichkeitGebietetVollzug.nicht else .ja
     | .geldstrafe => .ja)
  else .ja

/-- Der Antrag. -/
structure Stand where
  /-- Der Vollzug dieser Strafe hat (über die Übernahme hinaus) begonnen. -/
  vollzugBegonnen : Bool
  /-- Antrag oder amtswegige Prüfung schon vor dem Beginn (RS0133637). -/
  antragVorBeginn : Bool
  /-- Ein früherer Aufschub dieser Strafe wurde widerrufen (RG0000071). -/
  aufschubWiderrufen : Bool
  deriving DecidableEq, Repr

/-- Beispielstand: nichts steht dem Antrag entgegen. -/
def musterStand : Stand := ⟨false, false, false⟩

/-- § 39 Abs 1: Ist aufzuschieben?

    * @key p39/abs1/satz1 -/
def aufzuschieben (g : Grundlage) (s : Strafe) (p : Person) (gefaehrlich : Wertung) (st : Stand) : Wertung :=
  if !aufschubfaehig g s || st.aufschubWiderrufen || (st.vollzugBegonnen && !st.antragVorBeginn) then .nein
  else (z1 p).und (z2 g s gefaehrlich)

/-- § 39 für ein Urteil erster Instanz am Tag `urteil`; vor dem 1. Jänner 2011 keine Antwort. -/
def ergebnis (urteil : Datum) (g : Grundlage) (s : Strafe) (p : Person) (gefaehrlich : Wertung) (st : Stand) :
    Option Wertung :=
  Geltung.ab Geltung.ab2011 urteil (aufzuschieben g s p gefaehrlich st)

/-- § 39 Abs 2 zweiter Satz: Liegt eine Stellungnahme nach § 35 Abs 3 Z 2 oder ein Begutachtungsergebnis (§ 15) vor,
    ist es heranzuziehen, es sei denn, eine Änderung der erheblichen Umstände ist anzunehmen.

    * @key p39/abs2/satz2 -/
def stellungnahmeHeranzuziehen (liegtVor : Bool) (aenderungAnzunehmen : Wertung) : Wertung :=
  if liegtVor then aenderungAnzunehmen.nicht else .nein

/-- Warum widerrufen werden könnte. -/
structure Widerrufsanlass where
  /-- Z 1: Die Maßnahme wird nicht begonnen oder nicht fortgesetzt. -/
  massnahmeNichtUnterzogen : Bool
  /-- Z 2: neuerliche Verurteilung wegen einer Straftat nach dem SMG oder im Zusammenhang mit der Gewöhnung. -/
  neuerlichVerurteilt : Bool
  deriving DecidableEq, Repr

/-- § 39 Abs 4: Ist der Aufschub zu widerrufen und die Strafe zu vollziehen?

    * @key p39/abs4/satz1
    * @key p39/abs4/z1
    * @key p39/abs4/z2
    * @key p39/abs4/s1 -/
def zuWiderrufen (a : Widerrufsanlass) (vollzugGeboten : Wertung) : Wertung :=
  if a.massnahmeNichtUnterzogen || a.neuerlichVerurteilt then vollzugGeboten else .nein

/-! ## Sätze -/

/-- Alle Voraussetzungen der Person erfüllt. -/
def bereit : Person :=
  { gewoehnt := .ja, mitursaechlich := .ja, bereitSichZuUnterziehen := true, notwendigUndZweckmaessig := .ja,
    moeglichUndZumutbar := .ja, offenbarAussichtslos := .nein }

/-- Drei Jahre genau sind erfasst, ein Monat mehr nicht; Geldstrafe ohne Grenze. -/
theorem smg39Dauer :
    aufzuschieben .smg (.freiheitsstrafe 36 36) bereit .nein musterStand = .ja ∧
    aufzuschieben .smg (.freiheitsstrafe 37 37) bereit .nein musterStand = .nein ∧
    aufzuschieben .smg (.freiheitsstrafe 24 37) bereit .nein musterStand = .nein ∧
    aufzuschieben .smg .geldstrafe bereit .nein musterStand = .ja ∧
    aufzuschieben .smg28aAbs2Privilegiert (.freiheitsstrafe 36 36) bereit .nein musterStand = .ja ∧
    aufzuschieben .smg28aAusgenommen (.freiheitsstrafe 12 12) bereit .nein musterStand = .nein ∧
    aufzuschieben .andere (.freiheitsstrafe 12 12) bereit .nein musterStand = .nein ∧
    ergebnis ⟨2010, 12, 31⟩ .smg .geldstrafe bereit .nein musterStand = none ∧
    ergebnis ⟨2011, 1, 1⟩ .smg .geldstrafe bereit .nein musterStand = some .ja := by decide

/-- Die Gefährlichkeit zählt nur bei Beschaffungstaten über 18 Monaten. -/
theorem smg39Gefaehrlichkeit :
    aufzuschieben .beschaffung (.freiheitsstrafe 19 19) bereit .ja musterStand = .nein ∧
    aufzuschieben .beschaffung (.freiheitsstrafe 18 18) bereit .ja musterStand = .ja ∧
    aufzuschieben .smg (.freiheitsstrafe 30 30) bereit .ja musterStand = .ja ∧
    aufzuschieben .beschaffung (.freiheitsstrafe 24 24) bereit .offen musterStand = .offen ∧
    aufzuschieben .beschaffung .geldstrafe bereit .ja musterStand = .ja ∧
    dauerZulaessig 24 = true ∧ dauerZulaessig 25 = false := by decide

/-- Vollzugsbeginn und früherer Widerruf. -/
theorem smg39Antrag :
    aufzuschieben .smg .geldstrafe bereit .nein { musterStand with vollzugBegonnen := true } = .nein ∧
    aufzuschieben .smg .geldstrafe bereit .nein { musterStand with vollzugBegonnen := true, antragVorBeginn := true } = .ja ∧
    aufzuschieben .smg .geldstrafe bereit .nein { musterStand with aufschubWiderrufen := true } = .nein ∧
    aufzuschieben .smg .geldstrafe { bereit with offenbarAussichtslos := .ja } .nein musterStand = .nein ∧
    aufzuschieben .smg .geldstrafe { bereit with mitursaechlich := .nein } .nein musterStand = .nein ∧
    aufzuschieben .smg .geldstrafe { bereit with moeglichUndZumutbar := .offen } .nein musterStand = .offen ∧
    aufzuschieben .smg .geldstrafe { bereit with bereitSichZuUnterziehen := false } .nein musterStand = .nein ∧
    stellungnahmeHeranzuziehen true .nein = .ja ∧ stellungnahmeHeranzuziehen true .ja = .nein ∧
    stellungnahmeHeranzuziehen false .nein = .nein := by decide

/-- Ohne gebotenen Vollzug kein Widerruf, weder nach Z 1 noch nach Z 2. -/
theorem smg39WiderrufBrauchtGebotenheit :
    zuWiderrufen ⟨true, false⟩ .nein = .nein ∧
    zuWiderrufen ⟨false, true⟩ .nein = .nein ∧
    zuWiderrufen ⟨true, false⟩ .ja = .ja ∧
    zuWiderrufen ⟨false, true⟩ .offen = .offen ∧
    zuWiderrufen ⟨false, false⟩ .ja = .nein := by decide

/-- § 39 Abs 4 am Tag der Entscheidung; vor dem 1. Jänner 2011 keine Antwort. -/
def widerruf (tag : Datum) (a : Widerrufsanlass) (vollzugGeboten : Wertung) : Option Wertung :=
  Geltung.ab Geltung.ab2011 tag (zuWiderrufen a vollzugGeboten)

/-- Stichtag für den Widerruf. -/
theorem smg39WiderrufStichtag :
    widerruf ⟨2010, 12, 31⟩ ⟨true, false⟩ .ja = none ∧ widerruf ⟨2011, 1, 1⟩ ⟨true, false⟩ .ja = some .ja := by
  decide

end AustrianLawLean.SMG.Aufschub
