import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.Grundlagen.Fristende

/-!
# Strafvollzug: Absehen vom Vollzug und Aufschub des Strafantritts (§§ 4 bis 7 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 4 (`NOR40281183`), seit 1. November 2026,
davor `NOR12028164`, § 5 (`NOR40250226`), § 6 (`NOR40281184`), seit 1. November 2026, davor `NOR40250227` ab 1. März 2023, und § 7 (`NOR40281185`), davor `NOR40093781`.

§§ 3 und 3a (Strafantritt, gemeinnützige Leistungen) stehen in `StVG.Strafzeit`. Dieses Modul rechnet die Antrittsfrist nicht von dort (`antrittsfristEnde` wird nicht verwendet): Der Tag, an dem die Strafe ohne Aufschub anzutreten wäre, ist Eingabe.

Zitate:
* **§ 4 StVG:**
  * § 4 Abs 1 Satz 1: „Wird der Verurteilte an eine ausländische Behörde ausgeliefert, so ist vom Vollzug einer über ihn verhängten Freiheitsstrafe vorläufig abzusehen, es sei denn, daß es aus besonderen Gründen des unverzüglichen Vollzuges bedarf, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken.“
  * § 4 Abs 1 Satz 2: „Kehrt der Ausgelieferte in das Bundesgebiet zurück, so ist die Strafe zu vollziehen.“
  * § 4 Abs 1 Satz 3: „Vom nachträglichen Strafvollzug ist aber abzusehen und die Strafe ganz oder teilweise bedingt nachzusehen, soweit an dem Verurteilten im Ausland eine Strafe vollzogen worden ist und der Verurteilte durch den Strafvollzug ungünstiger gestellt wäre, als wenn über alle Handlungen ein österreichisches Gericht entschieden hätte.“
  * § 4 Abs 2: „Zwischen dem Zeitpunkt der Beschlussfassung nach Abs. 1 erster Satz und dem Zeitpunkt des Absehens vom Strafvollzug wegen Auslieferung dürfen nicht mehr als sechs Monate liegen.“
* **§ 5 StVG:**
  * § 5 Abs 1: „Ist ein dem Wesen der Freiheitsstrafe (§ 20) entsprechender Strafvollzug wegen einer Krankheit oder Verletzung, wegen Invalidität oder eines sonstigen körperlichen oder geistigen Schwächezustandes auch unter Berücksichtigung der Möglichkeit einer Strafvollzugsortsänderung (§ 10) mit den Einrichtungen der in Betracht kommenden Anstalten zum Vollzug von Freiheitsstrafen nicht durchführbar oder wäre im Hinblick auf einen dieser Zustände das Leben des Verurteilten durch die Überstellung in die betreffende Anstalt gefährdet, so ist die Einleitung des Strafvollzuges so lange aufzuschieben, bis der Zustand aufgehört hat.“
  * § 5 Abs 2 Satz 1: „Ist die verurteilte Person schwanger oder hat sie innerhalb des letzten Jahres entbunden, so ist die Einleitung des Strafvollzuges bis zum Ablauf der sechsten Woche nach der Entbindung und darüber hinaus so lange aufzuschieben, als sich das Kind in der Pflege der Verurteilten befindet, höchstens aber bis zum Ablauf eines Jahres nach der Entbindung.“
  * § 5 Abs 2 Satz 2: „Der Vollzug ist jedoch einzuleiten, sobald es die Verurteilte selbst verlangt, vom Vollzug keine Gefährdung ihrer Gesundheit oder des Kindes zu besorgen und ein dem Wesen der Freiheitsstrafe entsprechender Vollzug durchführbar ist.“
  * § 5 Abs 3 Satz 1: „An Verurteilten, an denen nach Abs. 1 oder 2 eine Freiheitsstrafe nicht vollzogen werden kann, ist statt dessen eine Haft nach Maßgabe der folgenden Bestimmungen zu vollziehen, wenn“
  * § 5 Abs 3 Z 1 Satz 1: „der Verurteilte nach der Art oder dem Beweggrund der strafbaren Handlung, derentwegen er verurteilt worden ist, oder nach seinem Lebenswandel“
  * § 5 Abs 3 Z 1 lit a: „für die Sicherheit des Staates oder der Person oder“
  * § 5 Abs 3 Z 1 lit b: „für die Sicherheit des Eigentums besonders gefährlich ist;“
  * § 5 Abs 3 Z 2: „die Freiheitsstrafe drei Jahre übersteigt und anzunehmen ist, daß sich der Verurteilte im Falle des Aufschubes dem Vollzug der Freiheitsstrafe entziehen würde, oder“
  * § 5 Abs 3 Z 3: „die strafrechtliche Unterbringung des Verurteilten in einem forensisch-therapeutischen Zentrum oder in einer Anstalt für entwöhnungsbedürftige Rechtsbrecher oder für gefährliche Rückfallstäter angeordnet worden ist.“
  * § 5 Abs 3 Schlussteil: „In den Fällen der Z. 1 lit. b sowie in den Fällen der Z. 2 darf diese Haft jedoch nur vollzogen werden, wenn der Verurteilte in der dafür unter Berücksichtigung der Möglichkeit einer Strafvollzugsortsänderung (§ 10) in Betracht kommenden Anstalt zum Vollzug von Freiheitsstrafen sachgemäß behandelt werden kann und sein Leben durch die Überstellung in diese Anstalt nicht gefährdet wäre; in den Fällen der Z. 1 lit. a oder 3 ist dagegen erforderlichenfalls der Vollzug in einer öffentlichen Krankenanstalt (§ 71 Abs. 2) durchzuführen.“
  * § 5 Abs 4 Satz 1: „Für die an die Stelle der Freiheitsstrafe tretende Haft gelten sinngemäß die Vorschriften dieses Bundesgesetzes für den Vollzug von Freiheitsstrafen.“
  * § 5 Abs 4 Satz 2: „Die Freiheitsstrafe gilt nach Maßgabe der Dauer der Haft als vollzogen.“
* **§ 6 StVG:**
  * § 6 Abs 1 Satz 1: „Ist der Verurteilte nach der Art und dem Beweggrund der strafbaren Handlung, derentwegen er verurteilt worden ist, und nach seinem Lebenswandel weder für die Sicherheit des Staates, noch für die der Person oder des Eigentums besonders gefährlich und ist auch nicht seine strafrechtliche Unterbringung in einem forensisch-therapeutischen Zentrum oder in einer Anstalt für entwöhnungsbedüftige Rechtsbrecher oder für gefährliche Rückfallstäter angeordnet worden, so ist die Einleitung des Vollzuges einer Freiheitsstrafe aufzuschieben,“
  * § 6 Abs 1 Z 1 Satz 1: „wenn das Ausmaß der zu vollziehenden Freiheitsstrafe drei Jahre nicht übersteigt und der Verurteilte den Aufschub aus wichtigen persönlichen Gründen beantragt, insbesondere um im Inland“
  * § 6 Abs 1 Z 1 lit a: „einen Angehörigen (§ 72 des Strafgesetzbuches) oder einen anderen ihm besonders nahestehenden Menschen, der lebensgefährlich erkrankt oder verletzt ist, aufzusuchen,“
  * § 6 Abs 1 Z 1 lit b: „an dem Begräbnis einer dieser Personen teilzunehmen oder“
  * § 6 Abs 1 Z 1 lit c: „wichtige Familienangelegenheiten im Zusammenhang mit einem der in den lit. a und b angeführten Anlässe oder mit der Ehescheidung eines Angehörigen zu ordnen;“
  * § 6 Abs 1 Z 2: „wenn das Ausmaß der zu vollziehenden Freiheitsstrafe zwei Jahre nicht übersteigt, auf Antrag des Verurteilten, wenn der Aufschub für das spätere Fortkommen des Verurteilten, für den Wirtschaftsbetrieb, in dem der Verurteilte tätig ist, für den Unterhalt der ihm gegenüber unterhaltsberechtigten Personen oder für die Gutmachung des Schadens zweckmäßiger erscheint als der sofortige Vollzug,“
  * § 6 Abs 1 Z 3: „wenn das Ausmaß der zu vollziehenden Freiheitsstrafe ein Jahr nicht übersteigt, auf Antrag des Standeskörpers aus militärdienstlichen Gründen im Falle eines Einsatzes des Bundesheeres nach § 2 Abs. 1 des Wehrgesetzes 1990, BGBl. Nr. 305, in der jeweils geltenden Fassung, wenn der Verurteilte Soldat ist.“
  * § 6 Abs 1 Schlussteil Satz 1: „Der Aufschub darf jedoch in den Fällen der Z 1 nur für die Dauer von höchstens einem Monat und in den Fällen der Z 2 nur für die Dauer von höchstens einem Jahr gestattet werden, in allen Fällen gerechnet von dem Tage an, an dem der Verurteilte die Strafe ohne Aufschub hätte antreten müssen.“
  * § 6 Abs 1 Schlussteil Satz 2: „Ein Aufschub zur Förderung des späteren Fortkommens gemäß Z 2 kann auch für die Dauer von mehr als einem Jahr gestattet werden, wenn dies notwendig ist, um dem Verurteilten den Abschluss seiner Berufsausbildung zu ermöglichen.“
  * § 6 Abs 1 Schlussteil Satz 3: „Einem Antrag des Verurteilten gemäß Z 1 oder Z 2 steht ein Antrag eines Angehörigen, im Fall der Z 2 auch ein Antrag des Dienstgebers gleich, wenn der Verurteilte dem Antrag zustimmt.“
  * § 6 Abs 2: „Die Einleitung des Vollzuges einer Freiheitsstrafe ist ferner nach Anhörung des Verurteilten aufzuschieben, wenn und solange im Falle eines Verfahrens zur Entscheidung über den nachträglichen Ausspruch der Strafe (§§ 15 Abs. 1, 16 Abs. 1 des Jugendgerichtsgesetzes 1988) oder den Widerruf der bedingten Nachsicht einer Freiheitsstrafe, des Teiles einer Freiheitsstrafe oder einer bedingten Entlassung das dafür nach § 495 StPO oder den §§ 16 oder 179 dieses Bundesgesetzes zuständige Gericht hierüber noch nicht entschieden und im Fall eines nachträglichen Strafausspruches oder Widerrufes nicht ebenfalls den Strafvollzug angeordnet hat.“
  * § 6 Abs 3: „Bewilligt das Gericht einen Aufschub des Vollzuges gemäß Abs. 1 Z 2, so hat es dem Verurteilten Weisungen (§ 51 des Strafgesetzbuches) zu erteilen, wenn dies geboten ist, um den Verurteilten vor einem Rückfall zu bewahren.“
  * § 6 Abs 4 Satz 1: „Der Aufschub ist zu widerrufen und die Freiheitsstrafe zu vollziehen:“
  * § 6 Abs 4 Z 1: „wenn der Verurteilte den Weisungen des Gerichtes nicht nachkommt;“
  * § 6 Abs 4 Z 2: „wenn er versucht, sich dem Strafvollzug durch Flucht zu entziehen oder begründete Besorgnis besteht, daß er es versuchen werde;“
  * § 6 Abs 4 Z 3: „wenn dringender Verdacht besteht, daß er aufs neue eine gerichtlich strafbare Handlung begangen hat.“
* **§ 7 StVG:**
  * § 7 Abs 1: „Die Anordnung des Vollzuges (§ 3) und die Entscheidungen nach § 4 vor Strafantritt sowie nach den §§ 5 und 6 stehen dem Vorsitzenden (Einzelrichter) des erkennenden Gerichtes zu.“
  * § 7 Abs 2 Satz 1: „Für das Verfahren nach den §§ 4 bis 6 gelten, soweit im Einzelnen nicht anderes angeordnet wird, die Bestimmungen der StPO sinngemäß.“
  * § 7 Abs 2 Satz 2: „Der Verurteilte hat die Rechte des Beschuldigten.“
  * § 7 Abs 3: „Kann über einen Antrag auf eine der Entscheidungen nach den §§ 4 bis 6 nicht sofort entschieden werden oder wird gegen eine dieser Entscheidungen Beschwerde erhoben, so ist die Anordnung des Strafvollzuges bis zur Entscheidung erster oder zweiter Instanz vorläufig zu hemmen, wenn es nicht des unverzüglichen Vollzuges bedarf, um der Begehung strafbarer Handlungen durch andere entgegenzuwirken, und der Antrag oder die Beschwerde nicht offenbar aussichtslos ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (Justiz): `StVG §4` (7 Treffer), `§5` (13), `§6` (12), `§7` (16), alle gelesen; VwGH/VfGH zu § 6 (7 VwGH, keine VfGH-Treffer). Einige Rechtssätze
ergingen zu früheren Fassungen.

* **RS0087375 (OGH, 1971):** Die Aufschubdauer beginnt mit Ablauf der Monatsfrist zum Strafantritt nach § 3 Abs 2 StVG.
* **RS0087378:** Zeiten, in denen der Verurteilte nach § 5 vollzugsuntauglich war, werden auf die Aufschubfrist nicht angerechnet; nicht modelliert.
* **RS0087418 (OGH 10 Os 168/75, 13. Jänner 1976):** »§ 6 StVG ins pflichtgemäße Ermessen des Gerichtes gestellte Strafaufschubsgründe normiert«.
* **RS0087422:** »Finanzstraftäter sind nicht "eigentumsgefährlich".« (zu § 5 Abs 3 Z 1 lit b; die Gefährlichkeit ist in `haftStattStrafe` eine Wertung).
* **RS0087424:** § 6 gilt auch für Ersatzfreiheitsstrafen; die Höchstfrist des § 6 Abs 1 läuft bei ihnen erst ab der Aufforderung zum Antritt der Ersatzfreiheitsstrafe (zu einer früheren Fassung: letzter Satz des Abs 1).
* **RS0087426:** Bei teilbedingten Freiheitsstrafen und Strafresten kommt es für § 6 Abs 1 Z 1 und 2 auf die Dauer der Strafe an, die Gegenstand der Strafvollzugsanordnung ist, nicht auf die gesamte verhängte Strafe.
* **RS0087427 und RS0132035:** Maßgeblich für die Höchststrafen der Z 1 bis 3 ist das Ausmaß der einzelnen Strafvollzugsanordnung samt Widerruf, keine Zusammenrechnung.
* **RS0119768:** § 6 gibt keinen Aufschub für die Zahlung einer Geldstrafe.
* **RI0000014 und RS0087423:** Ein Aufschub ist nur bis zur Aufnahme in die Anstalt möglich; maßgeblich ist der Zeitpunkt des Antrags.
* **RG0000105 (zu § 4):** Die Haft dauert bis zur tatsächlichen Übergabe.
* **RS0124881 (zu § 4):** Die Übergabe nach dem Europäischen Haftbefehl steht der Auslieferung gleich.
* **RS0134296 (OGH 14 Os 4/23d, 28. Februar 2023, zu § 4 Satz 1):** Bezugspunkt der generalpräventiven Gegenanzeige ist die Strafe des jeweiligen Verfahrens (samt gleichzeitig widerrufener Teile); Stichtage wie die Hälfte oder
  zwei Drittel der Strafe sieht § 4 nicht vor.
* **RL0000166 (OLG Linz 9 Bs 49/16v, 26. Februar 2016, zu § 4):** Nach Vollzug von zwei Dritteln stehen auch besondere generalpräventive Gründe dem vorläufigen Absehen nicht mehr entgegen.
* **RG0000098 (OLG Graz 10 Bs 153/13w, 13. Juni 2013, zu § 4):** In Fällen schwerer Kriminalität wird nicht vor Verbüßung der Hälfte nach § 4 abgesehen.
* **RS0087459:** Ein nachträglicher Aufschub nach Strafantritt (§ 133) steht dem Vollzugsgericht zu.
* **RS0087363:** Beantragt der Verurteilte nach Rechtskraft einen Aufschub, ist er trotzdem zum Antritt aufzufordern; über die Hemmung der Vollzugsanordnung ist unverzüglich zu entscheiden.
* **RS0143701:** Die Entscheidung nach § 7 Abs 3 ist kein anfechtbarer Beschluss mit Begründungspflicht der StPO.
* **RS0087474:** Die Hemmung nach § 7 Abs 3 bezieht sich auf die Aufforderung zum Strafantritt, nicht auf die Strafvollzugsanordnung im engeren Sinn.
* **RG0000030 (zu § 5):** Gutachterkosten zur Vollzugsuntauglichkeit trägt die verurteilte Person (§ 381 StPO).
* **OLG Linz 9Bs222/26z (22. September 2026, Entscheidungstext):** § 5 Abs 2 gibt ein subjektives Recht auf Aufschub ohne Ermessen; bis zum Ablauf der sechsten Woche nach der Entbindung unabhängig davon,
  ob das Kind bei der Verurteilten ist, darüber hinaus nur bei Pflege durch sie (im Modell `aufschubWegenEntbindung`).
* **RL0000124:** betrifft den Aufschub nach § 39 SMG, ein anderes Gesetz.

## Spannungen

### Ermessen oder Pflicht in § 6
**Art:** Höchstgericht

**Wortlaut:** § 6 Abs 1 StVG: „so ist die Einleitung des Vollzuges einer Freiheitsstrafe aufzuschieben“ (`NOR40281184`).

**Rechtsprechung:** RS0087418 (OGH 10 Os 168/75, 13. Jänner 1976): »§ 6 StVG ins pflichtgemäße Ermessen des Gerichtes gestellte Strafaufschubsgründe normiert«. OLG Linz 9 Bs 222/26z vom 22. September 2026 (Entscheidungstext, zu § 5 Abs 2): § 5 Abs 2 lasse anders als § 6 keinen Ermessensspielraum zu.

**Modell:** `aufschubNachAbs1` folgt der Lesart, dass „ist aufzuschieben“ bei erfüllten Voraussetzungen eine Pflicht ist; diese Lesart ist strittig. `aufschubErmessensLesart` rechnet die Gegenlesart, `stvgErmessenStreitig` zeigt den Unterschied.

### Halbe und zwei Drittel der Strafe beim Absehen wegen Auslieferung
**Art:** Gerichte

**Rechtsprechung:** RS0134296 (OGH 14 Os 4/23d, 28. Februar 2023): Stichtage wie Hälfte oder zwei Drittel sieht § 4 nicht vor. RL0000166 (OLG Linz, 2016) zieht bei zwei Dritteln, RG0000098 (OLG Graz, 2013) bei schwerer Kriminalität bei der Hälfte eine Grenze. Die Sätze stehen in Spannung.

**Modell:** Ob besondere Gründe den unverzüglichen Vollzug verlangen, bleibt Eingabe von `beiAuslieferung`; das Modell rechnet keine Bruchteile.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Frist und freier Tag.** §§ 4 bis 6 regeln nicht, was gilt, wenn das Höchstmaß eines Aufschubs oder die sechs Monate des § 4 Abs 2 auf einen Samstag, Sonntag oder Feiertag fallen. Das Modell gibt an solchen Tagen „offen“ zwischen dem gerechneten und dem verschobenen Tag aus (`aufschubHoechstBis`, `zeitraumEingehalten`; Lesart). Abgefragt: ‚Strafaufschub Samstag Sonntag StVG‘, keine Treffer.

## Befunde

* **Besonders gefährliche und untergebrachte Personen kommen nicht auf freien Fuß (`stvgKeinAufschubBeiGefaehrlichkeit`),** und zwar unabhängig vom Grund.
* **Die Schranke der zwei Jahre gilt erst seit 1. November 2026 (`stvgAufschubGrenzeZweiJahreNeu`):** davor ein Jahr.
* **Eine Haft statt Strafe nach § 5 Abs 3 Z 1 lit b oder Z 2 setzt Behandelbarkeit und keine Lebensgefahr voraus, nach lit a oder Z 3 nicht (`stvgHaftStattStrafeBeiStaatsgefaehrlichkeit`).**

**Annahme:** Der Tag, an dem die Strafe ohne Aufschub anzutreten wäre, ist eine Eingabe. Die Feiertage jedes Jahres kommen aus § 7 Abs 2 ARG.

## Nicht modelliert

* Das Verfahren nach der StPO und die Rechte des Beschuldigten (§ 7 Abs 2).
* Die Antragsfrist, die Aufnahme in die Anstalt, § 133 (nachträglicher Aufschub, Paket 4) und die Zuständigkeit des Vollzugsgerichts dafür.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7 StVG (Absehen bei Auslieferung, Aufschub wegen Krankheit, Schwangerschaft und aus anderen Gründen, Haft statt Strafe, Widerruf, Zuständigkeit, Hemmung), OGH RS0087375, RS0087427, RS0132035, RS0087363, RS0143701, RS0087418, RS0087422 | `stvgKeinAufschubBeiGefaehrlichkeit`, `stvgAufschubGrenzeZweiJahreNeu`, `stvgHaftStattStrafeBeiStaatsgefaehrlichkeit`

namespace AustrianLawLean.StVG.Aufschub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel Fristkalender argKalender)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.StVG.Strafzeit (Strafzeit)
open AustrianLawLean.StVG.Geltung

/-! ## § 4: Auslieferung -/

/-- Entscheidung bei Auslieferung. -/
inductive BeiAuslieferung where
  /-- Vom Vollzug ist vorläufig abzusehen. -/
  | vorlaeufigAbsehen
  /-- Die Strafe ist unverzüglich zu vollziehen. -/
  | vollziehen
  /-- Offen, ob es des unverzüglichen Vollzuges bedarf. -/
  | offen
  /-- § 4 regelt den Fall nicht (keine Auslieferung). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Wird die Person an eine ausländische Behörde ausgeliefert, ist vorläufig abzusehen, außer besondere Gründe verlangen den unverzüglichen Vollzug.
@key p4/abs1/satz1 -/
def beiAuslieferung (ausgeliefert : Bool) (unverzueglicherVollzugNoetig : Wertung) : BeiAuslieferung :=
  if !ausgeliefert then .nichtGeregelt
  else match unverzueglicherVollzugNoetig with
    | .ja => .vollziehen
    | .nein => .vorlaeufigAbsehen
    | .offen => .offen

/-- Folge der Rückkehr. -/
inductive NachRueckkehr where
  /-- Die Strafe ist zu vollziehen. -/
  | vollziehen
  /-- Vom Vollzug ist abzusehen und bedingt nachzusehen, höchstens im Ausmaß der `tage`. -/
  | absehen (tage : Nat)
  /-- Offen, ob die Person durch den Vollzug ungünstiger gestellt wäre. -/
  | offen
  deriving DecidableEq, Repr

/-- Kehrt die ausgelieferte Person zurück, ist zu vollziehen; soweit im Ausland eine Strafe vollzogen wurde und der Vollzug ungünstiger stellte als eine österreichische Gesamtentscheidung,
ist abzusehen. Die Obergrenze (kleinerer Wert aus offenem Rest und im Ausland vollzogenen Tagen) ist Lesart zu „soweit“.
@key p4/abs1/satz2
@key p4/abs1/satz3 -/
def nachRueckkehr (auslandVollzogenTage restTage : Nat) (unguenstigerGestellt : Wertung) : NachRueckkehr :=
  if auslandVollzogenTage = 0 then .vollziehen
  else match unguenstigerGestellt with
    | .ja => .absehen (min auslandVollzogenTage restTage)
    | .nein => .vollziehen
    | .offen => .offen

/-- Ende eines Zeitraums von `monate` Monaten: offen zwischen dem gerechneten Tag und dem nächsten Werktag (Lesart, siehe Spannungen). -/
def monatsEnde (beginn : Datum) (monate : Nat) : Ende :=
  let t := Datum.toTag (beginn.plusMonate monate)
  Ende.aus t (Regel.zivilrecht.verschiebe (argKalender .offen) true t)

/-- Zwischen Beschluss und Absehen liegen höchstens sechs Monate. Vor dem 1. November 2026 gab es die Regel nicht (`none`); ein Beschluss vor und ein Absehen nach diesem Tag ist offen.
@key p4/abs2 -/
def zeitraumEingehalten (beschluss absehen : Datum) : Option Wertung :=
  match fassung standP4 absehen, fassung standP4 beschluss with
  | some .neu, some .neu => some ((monatsEnde beschluss 6).rechtzeitig (Datum.toTag absehen))
  | some .neu, some .alt => some .offen
  | _, _ => none

/-! ## § 5: Vollzugsuntauglichkeit, Schwangerschaft, Haft statt Strafe -/

/-- Aufschub wegen Krankheit, Verletzung, Invalidität oder Schwäche: wenn ein dem Wesen der Freiheitsstrafe entsprechender Vollzug nicht durchführbar ist oder die Überstellung das Leben gefährdet;
aufzuschieben bis der Zustand aufgehört hat.
@key p5/abs1 -/
def aufschubWegenZustand (vollzugNichtDurchfuehrbar lebensgefahrDurchUeberstellung : Wertung) : Wertung :=
  Wertung.oder vollzugNichtDurchfuehrbar lebensgefahrDurchUeberstellung

/-- Gilt am `tag` der Aufschub wegen Schwangerschaft oder Entbindung? Bis zum Ablauf der sechsten Woche nach der Entbindung (42 Tage), darüber hinaus während der Pflege des Kindes,
höchstens ein Jahr nach der Entbindung.
@key p5/abs2/satz1 -/
def aufschubWegenEntbindung (tag : Datum) (schwanger : Bool) (entbindung : Option Datum) (kindInPflege : Bool) : Bool :=
  if schwanger then true
  else match entbindung with
    | none => false
    | some e =>
      decide (Datum.toTag tag ≤ Datum.toTag e + 42) || (kindInPflege && !Datum.lt (e.plusJahre 1) tag)

/-- Wird trotz des Aufschubs nach Abs 2 eingeleitet? Nur wenn die Person es verlangt, keine Gefährdung ihrer Gesundheit oder des Kindes zu besorgen und der Vollzug durchführbar ist.
@key p5/abs2/satz2 -/
def einleitungAufVerlangen (verlangt : Bool) (gefaehrdungZuBesorgen vollzugDurchfuehrbar : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool verlangt) (Wertung.und (Wertung.nicht gefaehrdungZuBesorgen) vollzugDurchfuehrbar)

/-- Aufschub nach § 5 Abs 2 samt der Ausnahme auf Verlangen. -/
def aufschubNachAbs2 (tag : Datum) (schwanger : Bool) (entbindung : Option Datum) (kindInPflege verlangt : Bool) (gefaehrdungZuBesorgen vollzugDurchfuehrbar : Wertung) : Wertung :=
  if aufschubWegenEntbindung tag schwanger entbindung kindInPflege then
    Wertung.nicht (einleitungAufVerlangen verlangt gefaehrdungZuBesorgen vollzugDurchfuehrbar)
  else .nein

/-- Die Merkmale des § 5 Abs 3. -/
structure HaftMerkmale where
  /-- Nach Abs 1 oder 2 kann die Freiheitsstrafe nicht vollzogen werden. -/
  strafeNichtVollziehbar : Wertung
  /-- Besonders gefährlich für die Sicherheit des Staates oder der Person (Z 1 lit a). -/
  gefaehrlichStaatOderPerson : Wertung
  /-- Besonders gefährlich für die Sicherheit des Eigentums (Z 1 lit b). -/
  gefaehrlichEigentum : Wertung
  /-- Anzunehmen, dass sich die Person im Fall des Aufschubs dem Vollzug entzöge (Z 2). -/
  entziehtSich : Wertung
  /-- Unterbringung in einem forensisch-therapeutischen Zentrum oder einer der genannten Anstalten angeordnet (Z 3). -/
  unterbringungAngeordnet : Bool
  /-- In der in Betracht kommenden Anstalt sachgemäß behandelbar. -/
  behandelbar : Wertung
  /-- Leben durch die Überstellung in diese Anstalt nicht gefährdet. -/
  keineLebensgefahr : Wertung

/-- Die Fälle der Z 1 lit a und der Z 3: Haft auch dann, wenn die Anstalt nicht passt.
@key p5/abs3/z1/satz1
@key p5/abs3/z1/lita
@key p5/abs3/z3 -/
def haftOhneAnstaltsVorbehalt (m : HaftMerkmale) : Wertung :=
  Wertung.oder m.gefaehrlichStaatOderPerson (Wertung.ofBool m.unterbringungAngeordnet)

/-- Die Fälle der Z 1 lit b und der Z 2 (mehr als drei Jahre und Entziehung zu befürchten): Haft nur, wenn behandelbar und das Leben nicht gefährdet ist.
@key p5/abs3/z1/litb
@key p5/abs3/z2
@key p5/abs3/s1 -/
def haftMitAnstaltsVorbehalt (s : Strafzeit) (m : HaftMerkmale) : Wertung :=
  Wertung.und
    (Wertung.oder m.gefaehrlichEigentum (Wertung.und (Wertung.ofBool (s.uebersteigt 36)) m.entziehtSich))
    (Wertung.und m.behandelbar m.keineLebensgefahr)

/-- Ist statt der Freiheitsstrafe eine Haft zu vollziehen?
@key p5/abs3/satz1 -/
def haftStattStrafe (s : Strafzeit) (m : HaftMerkmale) : Wertung :=
  Wertung.und m.strafeNichtVollziehbar (Wertung.oder (haftOhneAnstaltsVorbehalt m) (haftMitAnstaltsVorbehalt s m))

/-- Ist in den Fällen der Z 1 lit a oder Z 3 in einer öffentlichen Krankenanstalt zu vollziehen? Nur „erforderlichenfalls“ (`erforderlich`). -/
def krankenanstaltErforderlichenfalls (s : Strafzeit) (m : HaftMerkmale) (erforderlich : Wertung) : Wertung :=
  Wertung.und (haftStattStrafe s m) (Wertung.und (haftOhneAnstaltsVorbehalt m) erforderlich)

/-- Die Strafe gilt nach Maßgabe der Dauer der Haft als vollzogen.
@key p5/abs4/satz2
@nicht-modelliert p5/abs4/satz1: verweist auf die Vorschriften für den Vollzug der Freiheitsstrafe
@nicht-modelliert p5/abs4/satz3: Anmerkung des RIS zur Aufhebung des Abs 5, kein Rechtssatz -/
def alsVollzogenTage (haftTage strafTage : Nat) : Nat := min haftTage strafTage

/-! ## § 6: Aufschub aus anderen Gründen -/

/-- Die persönlichen Gründe der Z 1. -/
inductive PersoenlicherGrund where
  /-- Lebensgefährlich erkrankte oder verletzte nahe Person besuchen (lit a). -/
  | besuch
  /-- Begräbnis (lit b). -/
  | begraebnis
  /-- Wichtige Familienangelegenheiten im Zusammenhang mit a, b oder einer Ehescheidung (lit c). -/
  | familienangelegenheit
  /-- Ein anderer Grund; „insbesondere“ schließt ihn nicht aus. -/
  | sonstiger (wichtig : Wertung)
  deriving DecidableEq, Repr

/-- Der Antrag. -/
inductive Antrag where
  /-- Wichtige persönliche Gründe (Z 1). -/
  | persoenlich (grund : PersoenlicherGrund)
  /-- Fortkommen, Wirtschaftsbetrieb, Unterhalt oder Schadensgutmachung (Z 2 heute, Z 2 lit a früher). -/
  | zweckmaessig (zweckmaessigerAlsSofortigerVollzug : Wertung)
  /-- Militärdienstliche Gründe (Z 3 heute, Z 2 lit b früher). -/
  | militaerdienst (einsatzDesBundesheeres soldat : Bool)
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  | verurteilter
  | angehoeriger (verurteilterStimmtZu : Bool)
  | dienstgeber (verurteilterStimmtZu : Bool)
  | standeskoerper
  deriving DecidableEq, Repr

/-- Darf diese Person den Antrag stellen? Angehörige in den Fällen der Z 1 und 2, der Dienstgeber nur in Z 2, jeweils mit Zustimmung; Z 3 nur der Standeskörper.
@key p6/abs1/s1/satz3 -/
def antragZulaessig (a : Antragsteller) (antrag : Antrag) : Bool :=
  match antrag, a with
  | .persoenlich _, .verurteilter => true
  | .persoenlich _, .angehoeriger z => z
  | .zweckmaessig _, .verurteilter => true
  | .zweckmaessig _, .angehoeriger z => z
  | .zweckmaessig _, .dienstgeber z => z
  | .militaerdienst _ _, .standeskoerper => true
  | _, _ => false

/-- Das Höchstmaß der Strafe in Monaten, bei dem der Grund in Betracht kommt: Z 1 drei Jahre; Z 2 zwei Jahre (früher ein Jahr); Z 3 ein Jahr. -/
def strafgrenzeMonate (f : Fassung) (antrag : Antrag) : Nat :=
  match antrag with
  | .persoenlich _ => 36
  | .zweckmaessig _ => if f = .neu then 24 else 12
  | .militaerdienst _ _ => 12

/-- Die besonderen Voraussetzungen des Grundes.
@key p6/abs1/z1/satz1
@key p6/abs1/z1/lita
@key p6/abs1/z1/litb
@key p6/abs1/z1/litc
@key p6/abs1/z2
@key p6/abs1/z3 -/
def grundErfuellt (antrag : Antrag) : Wertung :=
  match antrag with
  | .persoenlich (.sonstiger w) => w
  | .persoenlich _ => .ja
  | .zweckmaessig w => w
  | .militaerdienst e s => Wertung.ofBool (e && s)

/-- Ist die Einleitung des Vollzuges nach § 6 Abs 1 aufzuschieben? `none`, wenn für den Tag keine gelesene Fassung vorliegt.
@key p6/abs1/satz1 -/
def aufschubNachAbs1 (tag : Datum) (besondersGefaehrlich : Wertung) (unterbringungAngeordnet : Bool) (s : Strafzeit) (wer : Antragsteller) (antrag : Antrag) : Option Wertung :=
  (fassung standP6 tag).map fun f =>
    Wertung.und
      (Wertung.und (Wertung.nicht besondersGefaehrlich) (Wertung.ofBool (!unterbringungAngeordnet)))
      (Wertung.und (Wertung.ofBool (!s.uebersteigt (strafgrenzeMonate f antrag) && antragZulaessig wer antrag)) (grundErfuellt antrag))

/-- Gegenlesart zu `aufschubNachAbs1` (RS0087418, OLG Linz 9 Bs 222/26z): § 6 lässt dem Gericht Ermessen; erfüllte Voraussetzungen ergeben dann nicht schon die Pflicht, sondern „offen“. -/
def aufschubErmessensLesart (pflicht : Option Wertung) : Option Wertung := pflicht.map fun w => Wertung.und w .offen

/-- Wofür der Aufschub nach Z 2 (früher Z 2 lit a) beantragt wird. -/
inductive ZweckZ2 where
  /-- Späteres Fortkommen, etwa die Berufsausbildung. -/
  | spaeteresFortkommen
  /-- Wirtschaftsbetrieb, in dem der Verurteilte tätig ist. -/
  | wirtschaftsbetrieb
  /-- Unterhalt der unterhaltsberechtigten Personen. -/
  | unterhalt
  /-- Gutmachung des Schadens. -/
  | schadensgutmachung
  deriving DecidableEq, Repr

/-- Höchstdauer eines Aufschubs nach Abs 1. -/
inductive Hoechstdauer where
  /-- Höchstens so viele Monate. -/
  | monate (n : Nat)
  /-- Länger als ein Jahr ist zulässig (Berufsausbildung). -/
  | auchUeberEinJahr
  /-- Offen, ob die Verlängerung notwendig ist. -/
  | offen
  /-- Das Gesetz nennt kein Höchstmaß. -/
  | keineGenannt
  deriving DecidableEq, Repr

/-- Z 1 höchstens ein Monat; Z 2 höchstens ein Jahr; seit 1. November 2026 auch mehr, wenn der Aufschub zur Förderung des späteren Fortkommens beantragt ist (`zweck`) und dies für den Abschluss der Berufsausbildung notwendig ist;
    für den militärdienstlichen Aufschub nennt das Gesetz keine Grenze.
@key p6/abs1/s1/satz1
@key p6/abs1/s1/satz2 -/
def hoechstdauer (f : Fassung) (antrag : Antrag) (zweck : ZweckZ2) (fuerBerufsausbildungNoetig : Wertung) : Hoechstdauer :=
  match antrag with
  | .persoenlich _ => .monate 1
  | .militaerdienst _ _ => .keineGenannt
  | .zweckmaessig _ =>
    if f = .alt ∨ zweck ≠ .spaeteresFortkommen then .monate 12
    else match fuerBerufsausbildungNoetig with
      | .ja => .auchUeberEinJahr
      | .nein => .monate 12
      | .offen => .offen

/-- Der letzte Tag des Aufschubs, gerechnet ab dem Tag, an dem die Strafe ohne Aufschub anzutreten gewesen wäre; nur bei einem Höchstmaß in Monaten. -/
def aufschubHoechstBis (antrittstag : Datum) (h : Hoechstdauer) : Option Ende :=
  match h with
  | .monate n => some (monatsEnde antrittstag n)
  | _ => none

/-- Ist wegen eines Verfahrens über den nachträglichen Strafausspruch oder den Widerruf aufzuschieben (nach Anhörung)? `verfahrenAnhaengig`: Es gibt ein solches Verfahren (auch nach seiner Entscheidung, solange der Vollzug nicht angeordnet ist);
    ohne Verfahren gibt Abs 2 keinen Aufschub.
@key p6/abs2 -/
def aufschubNachAbs2Verfahren (verfahrenAnhaengig entschieden ausspruchOderWiderruf vollzugAngeordnet : Bool) : Bool :=
  verfahrenAnhaengig && (!entschieden || (ausspruchOderWiderruf && !vollzugAngeordnet))

/-- Sind Weisungen zu erteilen (nur beim Aufschub aus Gründen der Zweckmäßigkeit)?
@key p6/abs3 -/
def weisungenErteilen (antrag : Antrag) (geboten : Wertung) : Wertung :=
  match antrag with
  | .zweckmaessig _ => geboten
  | _ => .nein

/-- Ist der Aufschub zu widerrufen und die Strafe zu vollziehen?
@key p6/abs4/satz1
@key p6/abs4/z1
@key p6/abs4/z2
@key p6/abs4/z3 -/
def widerruf (aufschubBewilligt weisungNichtBefolgt fluchtversuch : Bool) (fluchtBesorgnis dringenderTatverdacht : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool aufschubBewilligt)
    (Wertung.oder (Wertung.ofBool (weisungNichtBefolgt || fluchtversuch)) (Wertung.oder fluchtBesorgnis dringenderTatverdacht))

/-! ## § 7: Zuständigkeit und vorläufige Hemmung -/

/-- Entscheidungen, die § 7 zuordnet. -/
inductive Entscheidungsart where
  | anordnungDesVollzuges
  | absehenNachP4
  | aufschubNachP5
  | aufschubNachP6
  deriving DecidableEq, Repr

/-- Zuständiges Organ. -/
inductive Organ where
  /-- Vorsitzender (Einzelrichter) des erkennenden Gerichtes. -/
  | vorsitzender
  /-- Vollzugsgericht (§ 16). -/
  | vollzugsgericht
  deriving DecidableEq, Repr

/-- Wer entscheidet? Seit 1. November 2026 steht die Entscheidung nach § 4 nach Strafantritt dem Vollzugsgericht zu (§ 16 Abs 2 Z 2).
@key p7/abs1
@nicht-modelliert p7/abs2/satz1: sinngemäße Geltung der StPO, Verfahrensrecht außerhalb des Pakets
@nicht-modelliert p7/abs2/satz2: Rechte des Beschuldigten, in der StPO geregelt -/
def zustaendig (tag : Datum) (e : Entscheidungsart) (nachStrafantritt : Bool) : Option Organ :=
  (fassung standP7 tag).map fun f =>
    if f = .neu ∧ e = .absehenNachP4 ∧ nachStrafantritt = true then .vollzugsgericht else .vorsitzender

/-- Ist die Anordnung des Strafvollzuges vorläufig zu hemmen? Wenn nicht sofort entschieden werden kann oder Beschwerde erhoben ist, außer der unverzügliche Vollzug ist nötig oder der Antrag oder die Beschwerde ist offenbar aussichtslos.
@key p7/abs3 -/
def vorlaeufigHemmen (sofortEntscheidbar beschwerdeErhoben : Bool) (unverzueglicherVollzugNoetig offenbarAussichtslos : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (!sofortEntscheidbar || beschwerdeErhoben))
    (Wertung.und (Wertung.nicht unverzueglicherVollzugNoetig) (Wertung.nicht offenbarAussichtslos))

/-! ## Sätze -/

/-- Wer besonders gefährlich ist oder untergebracht werden soll, bekommt aus keinem Grund des § 6 Abs 1 einen Aufschub. -/
theorem stvgKeinAufschubBeiGefaehrlichkeit (tag : Datum) (s : Strafzeit) (wer : Antragsteller) (antrag : Antrag) (u : Bool) (w : Wertung)
    (h : aufschubNachAbs1 tag .ja u s wer antrag = some w) : w = .nein := by
  unfold aufschubNachAbs1 at h
  cases hf : fassung standP6 tag with
  | none => simp [hf] at h
  | some f =>
    simp only [hf, Option.map_some, Option.some.injEq] at h
    subst h
    cases u <;> simp [Wertung.nicht, Wertung.und, Wertung.ofBool]

/-- Zwei Jahre Freiheitsstrafe: seit 1. November 2026 kommt der Aufschub aus Zweckmäßigkeit in Betracht, davor nicht; 24 Monate und ein Tag schließen ihn auch heute aus. -/
theorem stvgAufschubGrenzeZweiJahreNeu :
    aufschubNachAbs1 ⟨2026, 11, 1⟩ .nein false ⟨24, 0⟩ .verurteilter (.zweckmaessig .ja) = some .ja
      ∧ aufschubNachAbs1 ⟨2026, 10, 31⟩ .nein false ⟨24, 0⟩ .verurteilter (.zweckmaessig .ja) = some .nein
      ∧ aufschubNachAbs1 ⟨2026, 11, 1⟩ .nein false ⟨24, 1⟩ .verurteilter (.zweckmaessig .ja) = some .nein
      ∧ aufschubNachAbs1 ⟨2023, 2, 28⟩ .nein false ⟨6, 0⟩ .verurteilter (.zweckmaessig .ja) = none := by decide

/-- Bei erfüllten Voraussetzungen sagt die Pflicht-Lesart „ja“, die Ermessens-Lesart „offen“; wo eine Voraussetzung fehlt, sagen beide „nein“. -/
theorem stvgErmessenStreitig :
    aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨6, 0⟩ .verurteilter (.zweckmaessig .ja) = some .ja
      ∧ aufschubErmessensLesart (aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨6, 0⟩ .verurteilter (.zweckmaessig .ja)) = some .offen
      ∧ aufschubErmessensLesart (aufschubNachAbs1 ⟨2026, 12, 1⟩ .ja false ⟨6, 0⟩ .verurteilter (.zweckmaessig .ja)) = some .nein
      ∧ aufschubErmessensLesart (aufschubNachAbs1 ⟨2023, 2, 28⟩ .nein false ⟨6, 0⟩ .verurteilter (.zweckmaessig .ja)) = none := by decide

/-- Grenzen der Z 1 und 3: drei Jahre und ein Jahr, je ein Tag darüber nein; der Dienstgeber kann aus persönlichen Gründen nicht beantragen. -/
theorem stvgAufschubGrenzenUndAntragsteller :
    aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨36, 0⟩ (.angehoeriger true) (.persoenlich .begraebnis) = some .ja
      ∧ aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨36, 1⟩ .verurteilter (.persoenlich .begraebnis) = some .nein
      ∧ aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨12, 0⟩ .standeskoerper (.militaerdienst true true) = some .ja
      ∧ aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨12, 0⟩ .standeskoerper (.militaerdienst true false) = some .nein
      ∧ aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨6, 0⟩ (.dienstgeber true) (.persoenlich .besuch) = some .nein
      ∧ aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨6, 0⟩ (.dienstgeber false) (.zweckmaessig .ja) = some .nein
      ∧ aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨6, 0⟩ .verurteilter (.persoenlich (.sonstiger .offen)) = some .offen := by decide

/-- Höchstdauer: ein Monat, ein Jahr, länger nur für die Berufsausbildung seit 1. November 2026, beim Militär nichts genannt. -/
theorem stvgHoechstdauerBeispiele :
    hoechstdauer .neu (.persoenlich .besuch) .spaeteresFortkommen .nein = .monate 1 ∧ hoechstdauer .neu (.zweckmaessig .ja) .spaeteresFortkommen .nein = .monate 12
      ∧ hoechstdauer .neu (.zweckmaessig .ja) .spaeteresFortkommen .ja = .auchUeberEinJahr ∧ hoechstdauer .alt (.zweckmaessig .ja) .spaeteresFortkommen .ja = .monate 12
      ∧ hoechstdauer .neu (.zweckmaessig .ja) .spaeteresFortkommen .offen = .offen ∧ hoechstdauer .neu (.militaerdienst true true) .unterhalt .nein = .keineGenannt := by decide

/-- Die Verlängerung über ein Jahr gibt es nur für das spätere Fortkommen; für Betrieb, Unterhalt und Schadensgutmachung bleibt es bei zwölf Monaten, auch wenn die Ausbildung die Wertung „ja“ hätte. -/
theorem stvgLaengerAlsEinJahrNurFortkommen :
    hoechstdauer .neu (.zweckmaessig .ja) .wirtschaftsbetrieb .ja = .monate 12 ∧ hoechstdauer .neu (.zweckmaessig .ja) .unterhalt .ja = .monate 12
      ∧ hoechstdauer .neu (.zweckmaessig .ja) .schadensgutmachung .offen = .monate 12
      ∧ hoechstdauer .neu (.zweckmaessig .ja) .spaeteresFortkommen .ja = .auchUeberEinJahr := by decide

/-- Ein Monat ab dem 4. Jänner 2027 endet am Donnerstag, 4. Februar; ab dem 6. Februar 2027 endet er an einem Samstag, offen bis Montag, 8. März. -/
theorem stvgAufschubEndeAmFreienTag :
    aufschubHoechstBis ⟨2027, 1, 4⟩ (.monate 1) = some (.am (Datum.toTag ⟨2027, 2, 4⟩))
      ∧ aufschubHoechstBis ⟨2027, 2, 6⟩ (.monate 1) = some (.offen (Datum.toTag ⟨2027, 3, 6⟩) (Datum.toTag ⟨2027, 3, 8⟩)) := by decide +kernel

/-- Sechs Monate ab einem Beschluss vom 2. November 2026 enden am Sonntag, 2. Mai 2027: am 2. Mai eingehalten, am 3. Mai offen, am 4. Mai nicht mehr. -/
theorem stvgSechsMonateGrenzen :
    zeitraumEingehalten ⟨2026, 11, 2⟩ ⟨2027, 5, 2⟩ = some .ja ∧ zeitraumEingehalten ⟨2026, 11, 2⟩ ⟨2027, 5, 3⟩ = some .offen
      ∧ zeitraumEingehalten ⟨2026, 11, 2⟩ ⟨2027, 5, 4⟩ = some .nein ∧ zeitraumEingehalten ⟨2026, 10, 31⟩ ⟨2027, 1, 4⟩ = some .offen
      ∧ zeitraumEingehalten ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ = none := by decide +kernel

/-- Auslieferung: vorläufig absehen, außer der sofortige Vollzug ist nötig; nach Rückkehr zählt die im Ausland vollzogene Strafe höchstens bis zum Rest. -/
theorem stvgAuslieferungBeispiele :
    beiAuslieferung true .nein = .vorlaeufigAbsehen ∧ beiAuslieferung true .ja = .vollziehen ∧ beiAuslieferung true .offen = .offen
      ∧ beiAuslieferung false .nein = .nichtGeregelt ∧ nachRueckkehr 0 100 .ja = .vollziehen ∧ nachRueckkehr 200 100 .ja = .absehen 100
      ∧ nachRueckkehr 30 100 .ja = .absehen 30 ∧ nachRueckkehr 30 100 .nein = .vollziehen ∧ nachRueckkehr 30 100 .offen = .offen := by decide

/-- Entbindung am 10. Jänner 2027: bis zum 21. Februar (42 Tage) immer, danach nur bei Pflege, höchstens bis 10. Jänner 2028. -/
theorem stvgEntbindungGrenzen :
    aufschubWegenEntbindung ⟨2027, 2, 21⟩ false (some ⟨2027, 1, 10⟩) false = true
      ∧ aufschubWegenEntbindung ⟨2027, 2, 22⟩ false (some ⟨2027, 1, 10⟩) false = false
      ∧ aufschubWegenEntbindung ⟨2028, 1, 10⟩ false (some ⟨2027, 1, 10⟩) true = true
      ∧ aufschubWegenEntbindung ⟨2028, 1, 11⟩ false (some ⟨2027, 1, 10⟩) true = false
      ∧ aufschubWegenEntbindung ⟨2027, 1, 1⟩ true none false = true ∧ aufschubWegenEntbindung ⟨2027, 1, 1⟩ false none true = false := by decide +kernel

/-- Verlangt die Verurteilte den Vollzug und besteht keine Gefährdung und ist er durchführbar, wird eingeleitet; fehlt eines, bleibt der Aufschub. -/
theorem stvgEinleitungAufVerlangen :
    aufschubNachAbs2 ⟨2027, 1, 1⟩ true none false true .nein .ja = .nein ∧ aufschubNachAbs2 ⟨2027, 1, 1⟩ true none false false .nein .ja = .ja
      ∧ aufschubNachAbs2 ⟨2027, 1, 1⟩ true none false true .ja .ja = .ja ∧ aufschubNachAbs2 ⟨2027, 1, 1⟩ true none false true .nein .nein = .ja
      ∧ aufschubWegenZustand .nein .ja = .ja ∧ aufschubWegenZustand .nein .nein = .nein := by decide

/-- Staats- und Personengefährlichkeit führt auch ohne Behandlungsmöglichkeit zur Haft; bei Eigentumsgefährlichkeit oder Fluchtgefahr nur, wenn behandelbar und ohne Lebensgefahr. -/
theorem stvgHaftStattStrafeBeiStaatsgefaehrlichkeit :
    let m : HaftMerkmale := ⟨.ja, .ja, .nein, .nein, false, .nein, .nein⟩
    let e : HaftMerkmale := ⟨.ja, .nein, .ja, .nein, false, .nein, .ja⟩
    let f : HaftMerkmale := ⟨.ja, .nein, .nein, .ja, false, .ja, .ja⟩
    haftStattStrafe ⟨6, 0⟩ m = .ja ∧ krankenanstaltErforderlichenfalls ⟨6, 0⟩ m .ja = .ja ∧ krankenanstaltErforderlichenfalls ⟨6, 0⟩ m .nein = .nein
      ∧ krankenanstaltErforderlichenfalls ⟨6, 0⟩ m .offen = .offen ∧ haftStattStrafe ⟨6, 0⟩ e = .nein
      ∧ haftStattStrafe ⟨36, 0⟩ f = .nein ∧ haftStattStrafe ⟨36, 1⟩ f = .ja ∧ krankenanstaltErforderlichenfalls ⟨36, 1⟩ f .ja = .nein
      ∧ haftStattStrafe ⟨36, 1⟩ { f with strafeNichtVollziehbar := .nein } = .nein
      ∧ haftStattStrafe ⟨6, 0⟩ { m with gefaehrlichStaatOderPerson := .nein, unterbringungAngeordnet := true } = .ja
      ∧ alsVollzogenTage 10 20 = 10 := by decide

/-- Widerruf: jeder Grund reicht, ohne bewilligten Aufschub nie. -/
theorem stvgWiderrufBeispiele :
    widerruf true true false .nein .nein = .ja ∧ widerruf true false true .nein .nein = .ja ∧ widerruf true false false .ja .nein = .ja
      ∧ widerruf true false false .nein .offen = .offen ∧ widerruf false true true .ja .ja = .nein
      ∧ weisungenErteilen (.zweckmaessig .ja) .ja = .ja ∧ weisungenErteilen (.persoenlich .begraebnis) .ja = .nein
      ∧ aufschubNachAbs2Verfahren true false false false = true ∧ aufschubNachAbs2Verfahren true true true true = false ∧ aufschubNachAbs2Verfahren true true true false = true
      ∧ aufschubNachAbs2Verfahren true true false false = false ∧ aufschubNachAbs2Verfahren false false false false = false
      ∧ aufschubNachAbs2Verfahren false true true false = false := by decide

/-- Zuständigkeit und Hemmung. -/
theorem stvgZustaendigkeitUndHemmung :
    zustaendig ⟨2026, 11, 1⟩ .absehenNachP4 true = some .vollzugsgericht ∧ zustaendig ⟨2026, 10, 31⟩ .absehenNachP4 true = some .vorsitzender
      ∧ zustaendig ⟨2026, 11, 1⟩ .aufschubNachP6 false = some .vorsitzender ∧ zustaendig ⟨2007, 12, 31⟩ .aufschubNachP5 false = none
      ∧ vorlaeufigHemmen false false .nein .nein = .ja ∧ vorlaeufigHemmen true true .nein .nein = .ja ∧ vorlaeufigHemmen true false .nein .nein = .nein
      ∧ vorlaeufigHemmen false false .ja .nein = .nein ∧ vorlaeufigHemmen false false .nein .ja = .nein := by decide

/-- Die Grenzen der früheren Z 2 und des militärdienstlichen Aufschubs: ein Jahr, ein Tag darüber nein. -/
theorem stvgStrafgrenzenAlt :
    aufschubNachAbs1 ⟨2026, 10, 31⟩ .nein false ⟨12, 0⟩ .verurteilter (.zweckmaessig .ja) = some .ja
      ∧ aufschubNachAbs1 ⟨2026, 10, 31⟩ .nein false ⟨12, 1⟩ .verurteilter (.zweckmaessig .ja) = some .nein
      ∧ aufschubNachAbs1 ⟨2026, 12, 1⟩ .nein false ⟨12, 1⟩ .standeskoerper (.militaerdienst true true) = some .nein
      ∧ strafgrenzeMonate .alt (.zweckmaessig .ja) = 12 ∧ strafgrenzeMonate .neu (.zweckmaessig .ja) = 24
      ∧ strafgrenzeMonate .neu (.militaerdienst true true) = 12 ∧ strafgrenzeMonate .neu (.persoenlich .besuch) = 36 := by decide

/-- Ein Ende am Karfreitag (26. März 2027) rückt nach der gerechneten Spanne auf den Dienstag nach Ostern; ohne Kind in Pflege gilt nach sechs Wochen nichts mehr. -/
theorem stvgAufschubKarfreitagUndPflege :
    aufschubHoechstBis ⟨2027, 2, 26⟩ (.monate 1) = some (.offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩))
      ∧ aufschubNachAbs2 ⟨2027, 6, 1⟩ false (some ⟨2027, 1, 10⟩) false false .nein .ja = .nein
      ∧ aufschubNachAbs2 ⟨2027, 6, 1⟩ false (some ⟨2027, 1, 10⟩) true false .nein .ja = .ja := by decide +kernel

end AustrianLawLean.StVG.Aufschub
