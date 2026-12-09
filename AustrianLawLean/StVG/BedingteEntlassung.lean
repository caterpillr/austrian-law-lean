import AustrianLawLean.StVG.Strafzeit

/-!
# Strafvollzug: bedingte Entlassung und Entlassungszuschuss (§§ 133a, 150, 152, 156 StVG, § 46 StGB)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG) § 133a (`NOR40281235`), § 150 (`NOR40124611`),
§ 152 (`NOR40250228`), § 156 (`NOR40269745`); Strafgesetzbuch (StGB) § 46 (`NOR40269732`, Anschluss: der Paragraph selbst gehört zu
`StGB/`). Eine Abfrage mit `--datum 2030-01-01` liefert für alle diese Paragraphen dieselben Dokumentnummern; eine kundgemachte künftige Fassung
gibt es nicht. **Fassungswechsel zum 1. Jänner 2026:** Bis 31. Dezember 2025 galt `NOR40177252`: § 46 Abs 2 StGB verbot die bedingte Entlassung nach der Hälfte
aber vor zwei Dritteln, solange es „im Hinblick auf die Schwere der Tat ausnahmsweise des weiteren Vollzuges der Strafe bedarf“. Dieser Absatz ist aufgehoben (Art 24 Z 1 BGBl. I Nr. 25/2025);
`NOR40269732` kennt nur noch die Hälfte. Das StVG nennt die zwei Drittel noch an zwei Stellen (§ 152 Abs 1 Z 2 und § 133a Abs 2), und § 50 Abs 2 Z 1 StGB ebenfalls.

Zitate:
* **§ 46 Abs 1 StGB:** „Hat ein Verurteilter die Hälfte der im Urteil verhängten oder im Gnadenweg festgesetzten zeitlichen Freiheitsstrafe oder des nicht
  bedingt nachgesehenen Teils einer solchen Strafe, mindestens aber drei Monate verbüßt, so ist ihm der Rest der Strafe unter Bestimmung einer Probezeit bedingt
  nachzusehen, sobald unter Berücksichtigung der Wirkung von Maßnahmen gemäß §§ 50 bis 52 anzunehmen ist, dass der Verurteilte durch die bedingte Entlassung nicht
  weniger als durch die weitere Verbüßung der Strafe von der Begehung strafbarer Handlungen abgehalten wird.“
* **§ 46 Abs 5 Satz 2 StGB:** „Nach spätestens fünfzehn Jahren ist jedoch in jedem Fall über die bedingte Entlassung zu entscheiden.“
* **§ 46 Abs 6 StGB:** „Ein zu einer lebenslangen Freiheitsstrafe Verurteilter darf nur bedingt entlassen werden, wenn er mindestens fünfzehn Jahre verbüßt hat und
  anzunehmen ist, dass er keine weiteren strafbaren Handlungen begehen werde.“
* **§ 152 Abs 1 StVG:** „Über die bedingte Entlassung eines Strafgefangenen ist auf dessen Antrag oder auf Antrag des Anstaltsleiters oder der Staatsanwaltschaft
  zu entscheiden. Einem Antrag des Verurteilten steht ein Antrag eines Angehörigen gleich. Von Amts wegen ist über die bedingte Entlassung eines Strafgefangenen zu
  entscheiden, der innerhalb des nächsten Vierteljahres 1. die Hälfte der zeitlichen Freiheitsstrafe oder 2. zwei Drittel der zeitlichen Freiheitsstrafe verbüßt
  haben wird. Die Entscheidung steht in jedem Fall dem Vollzugsgericht zu (§ 16 Abs. 2 Z 12). Das Gericht kann in der Entscheidung aussprechen, dass die bedingte
  Entlassung erst zu einem späteren, nicht mehr als drei Monate nach der Entscheidung gelegenen Zeitpunkt wirksam wird, wenn das zur Vorbereitung des Strafgefangenen
  auf das Leben in Freiheit notwendig oder zweckmäßig erscheint. Zu diesem Zweck kann es auch unmittelbar Bewährungshilfe (§ 52 StGB) anordnen.“
* **§ 133a Abs 1 StVG:** „Hat ein Verurteilter die Hälfte der Strafzeit, mindestens aber drei Monate, verbüßt, so ist vom weiteren Vollzug der Strafe vorläufig abzusehen,
  wenn 1. gegen ihn ein Einreiseverbot oder Aufenthaltsverbot besteht, 2. er sich bereit erklärt, seiner Ausreiseverpflichtung nach dem Fremdenpolizeigesetz 2005 – FPG,
  BGBl. I Nr. 100/2005, in der jeweils geltenden Fassung, unverzüglich nachzukommen, und zu erwarten ist, dass er dieser Verpflichtung auch nachkommen wird, und
  3. der Ausreise keine rechtlichen oder tatsächlichen Hindernisse entgegenstehen.“
* **§ 133a Abs 2 StVG:** „Hat ein wegen §§ 75, 76, 87, 107b Abs. 3a Z 3, 143 Abs. 2, 201, 202, 205, 205a, 206, 207, 207a, 207b, 278b, 278c, 278d, 278e, 278f oder 278g StGB
  Verurteilter die Hälfte, aber noch nicht zwei Drittel einer Freiheitsstrafe verbüßt, so ist trotz Vorliegens der Voraussetzungen nach Abs. 1 solange nicht vorläufig vom
  weiteren Vollzug der Strafe abzusehen, als es im Hinblick auf die Schwere der Tat ausnahmsweise des weiteren Vollzuges bedarf, um der Begehung strafbarer Handlungen durch
  andere entgegenzuwirken.“
* **§ 133a Abs 6 Satz 2 StVG:** „Mit diesem Zeitpunkt gilt die Freiheitsstrafe als vollzogen.“
* **§ 156 Abs 3 StVG:** „Strafgefangenen, an denen Freiheitsstrafen vollzogen werden, deren Strafzeit drei Monate übersteigt, ist unter den im § 150 Abs. 3 bezeichneten
  Voraussetzungen ein Zuschuß bis zur Höhe eines Viertels des dort genannten Geldbetrages zu gewähren, übersteigt die Strafzeit aber sechs Monate, bis zur Höhe der Hälfte
  dieses Betrages, und übersteigt die Strafzeit neun Monate, bis zur Höhe von drei Vierteln. Strafgefangenen, deren Strafzeit nicht mehr als drei Monate beträgt, ist ein Zuschuß
  nicht zu gewähren.“
* **§ 150 Abs 3 StVG:** „Erreichen die dem Strafgefangenen bei der Entlassung nach § 54 Abs. 5 auszuzahlenden Beträge ohne sein Verschulden nicht die Hälfte des unpfändbaren
  Freibetrags nach § 291a Abs. 1 in Verbindung mit § 291 der Exekutionsordnung, RGBl. Nr. 79/1896, in der jeweils geltenden Fassung, und ist für den Unterhalt des
  Strafgefangenen in der ersten Zeit nach der Entlassung nicht anderweitig ausreichend vorgesorgt, so ist ihm ein Zuschuss bis zur Höhe dieses Betrages zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StGB §46"` (43 Treffer, ausgewertet die ersten 43 Rechtssätze; überwiegend zur Prognose, zur Untersuchungshaft und zum Widerruf), `"StVG §152"`, `"StVG §133a"` (Justiz). Für das Modell von Belang:
* **RS0087340 (OGH 9Os110/76, 22.9.1976, noch zur früheren Fassung des § 46 StGB):** „Die gemäß § 1 Z 5 StVG kürzeste zu messende Strafzeit ist eine Stunde; daher sind Minuten jeweils zu Gunsten des
  Verurteilten abzurunden oder aufzurunden (bei der Berechnung des Strafdrittels oder der Strafhälfte auf die volle Stunde aufzurunden, bei der Berechnung der Probezeit darauf abzurunden).“ Die Hälfte und zwei Drittel
  einer in ganzen Tagen gemessenen Strafe sind ganze Stunden; bei der tagesgenauen Rechnung des Moduls ist keine Rundung nötig (die Hälfte wird deshalb ohne Rundung verglichen: `haelfteErreicht`, `zweiDrittelErreicht`).
* **RG0000164 (OLG Graz 9Bs356/17x, 23.10.2017, zu § 46 Abs 1 StGB, §§ 17, 19 JGG):** „Werden die wegen einer Erwachsenenstraftat verhängte zweimonatige Freiheitsstrafe und die wegen der Straftat eines jungen
  Erwachsenen verhängte sechswöchige Freiheitsstrafe hintereinander verbüßt, kann eine bedingte Entlassung frühestens nach zwei Monaten erfolgen.“ Das Zusammentreffen mehrerer Strafen ist nicht modelliert.
* **RS0124405 (OGH 12Os131/08v u. a., 7.9.2022, zu § 133a StVG):** „§ 133a StVG ist kein Unterfall der bedingten Entlassung sondern ein Rechtsinstitut sui generis, ist doch die Fortsetzung des Strafvollzugs einzig an die
  Missachtung der vom Verurteilten eingegangenen Verpflichtungen und nicht an sonstige Bedingungen wie eine neuerliche Verurteilung (§ 53 Abs 1 StGB) oder an weitere Voraussetzungen (vgl Abs 2 leg cit) geknüpft.“
  Das Modell behandelt das Absehen daher in eigenen Funktionen (`absehen`) und nicht als Stufe der bedingten Entlassung.
Eine Entscheidung dazu, ob die Vorhaft für die „mindestens drei Monate“ zählt, wurde nicht gefunden; die Zählung ist unten als Lesart ausgewiesen.

## Befunde

* **Stufen (`stufe`, `zweiDrittel_nur_nach_haelfte`):** Die zeitliche Voraussetzung hat drei Stufen: noch nicht (weniger als die Hälfte oder weniger als drei Monate), die Hälfte
  (ab da Prognose), zwei Drittel. Seit der Aufhebung von § 46 Abs 2 StGB hat die Stufe „zwei Drittel“ für die Entscheidung selbst keine Folge; sie bleibt für die Anordnung der
  Bewährungshilfe (§ 50 Abs 2 Z 1 StGB, `BewHG.Anordnung`), für das Absehen nach § 133a Abs 2 und für die Entscheidung von Amts wegen (§ 152 Abs 1 Z 2) bedeutsam.
* **Mindestens drei Monate (`kurze_strafe_erst_nach_drei_monaten`):** Bei einer Strafe unter sechs Monaten genügt die Hälfte nicht, erst die dritte Monatsgrenze öffnet die Entscheidung.
* **Ehrliche Rechtsfolge (`Ergebnis`):** Die Prüfung liefert nie „bedingt entlassen“, solange die Zeit nicht erreicht ist (`ohne_zeit_nie_entlassen`), und nie „entlassen“ ohne günstige
  Prognose (`ohne_prognose_nie_entlassen`). Die Prognose ist ein Parameter; das Modell entscheidet sie nicht.
* **Lebenslange Freiheitsstrafe (`lebenslang_nie_vor_15_jahren`):** Vor fünfzehn Jahren nie, auch bei günstiger Prognose.
* **Von Amts wegen (`von_amts_wegen_nur_wenn_noch_nicht_erreicht`):** Das Modell liest „innerhalb des nächsten Vierteljahres … verbüßt haben wird“ als: Die Schwelle wird in den nächsten
  drei Monaten erreicht, aber noch nicht heute (Lesart).
* **Zuschuss (`zuschuss_viertel`):** Höchstens ein Viertel, die Hälfte oder drei Viertel des Betrages nach § 150 Abs 3; bei Strafen bis zu drei Monaten keiner.

## Annahmen (Lesart)

* **Hälfte und zwei Drittel** werden an den Tagen der zu verbüßenden Strafzeit gemessen und ohne Rundung verglichen (`haelfteErreicht`: `Strafzeit ≤ 2 · verbüßt`; `zweiDrittelErreicht`:
  `2 · Strafzeit ≤ 3 · verbüßt`). Ob eine Strafe von 18 Monaten nach der Zahl der Tage oder nach Monaten halbiert wird, sagt das Gesetz nicht.
* **Teilbedingte Strafe:** § 46 Abs 1 StGB rechnet die Hälfte von „des nicht bedingt nachgesehenen Teils“. Das Modell rechnet deshalb von `Vollzug.zuVerbuessen` (Strafzeit abzüglich des Felds `nachgesehen`),
  nicht von der verhängten Strafzeit (Beispiel `teilbedingte_strafe_beispiel`). Die drei Monate und die fünfzehn Jahre zählen vom Antritt.
* **Drei Monate** sind die Tage von `plusMonate antritt 3` (Klemmregel); die Vorhaft zählt als verbüßt (§ 156a StVG, § 38 StGB). Beides ist Lesart ohne Rechtsprechungsfund.
* **Nicht eingerechnete Zeit** (§ 99 Abs 4 StVG) steht im Feld `nichtEingerechnet` des Vollzugs und zählt nicht als verbüßt.
* **Prognose, Weisungen, Probezeit:** Parameter beziehungsweise nicht modelliert (§ 46 Abs 1 und 4 StGB).
* **Ausgewiesene Sätze:** Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet; mehr als die Definition zeigen `verbuesst_mono`, `stufe_mono`,
  `zweiDrittel_impl_haelfte`, `uebersteigt_mono`, `zuschuss_viertel_mono` und die Beispiele.
* **Vierteljahr** in § 152 Abs 1 Satz 3: drei Monate mit der Klemmregel (`plusMonate`); das Gesetz regelt die Berechnung nicht.

## Nicht modelliert

* Die Zusammenrechnung mehrerer Freiheitsstrafen und Strafreste (§ 46 Abs 5 Satz 1 und 3 StGB), die Entscheidung nach spätestens fünfzehn Jahren ist nur als Satz
  (`nach_15_jahren_entscheiden`) enthalten, und die Zusatzstrafe.
* Anhörung, Äußerungen und Sachverständige (§ 152 Abs 2, § 152a), die Fallkonferenz bei Terror- und Staatsschutzdelikten (§ 152 Abs 2a), die Begutachtungs- und Evaluationsstelle,
  Rechtsmittel (§ 152a Abs 3), die Probezeit und der Widerruf der bedingten Entlassung (§§ 53 bis 56 StGB).
* Die Verfahren des § 133a Abs 3 bis 6 (Verständigung der Fremdenbehörde, Ausreise, Rückkehr), ob ein Einreiseverbot oder Aufenthaltsverbot besteht (Parameter), die
  Höhe des Freibetrags nach § 291a EO (Parameter `betrag150`; die Pfändungsgrenzen der Exekutionsordnung sind hier nicht modelliert).
* § 46 Abs 4 StGB (Bedachtnahme auf den Vollzug und Behandlung) und die Frage, wie die Wirkung der Maßnahmen nach §§ 50 bis 52 StGB in die Prognose eingeht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StVG.BedingteEntlassung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.StVG.Strafzeit

/-- § 46 Abs 1 StGB: Die „mindestens drei Monate“ in Tagen, gerechnet vom Antritt (Lesart: `plusMonate`, Klemmregel). -/
def dreiMonateTage (antritt : Datum) : Nat := Datum.toTag (plusMonate antritt 3) - Datum.toTag antritt

/-- § 46 Abs 1 StGB, § 152 Abs 1 Z 1: `verbuesst` Tage von einer Strafzeit von `gesamt` Tagen sind mindestens die Hälfte (ohne Rundung: `gesamt ≤ 2 · verbüßt`). -/
def haelfteErreicht (gesamt verbuesst : Nat) : Bool := decide (gesamt ≤ 2 * verbuesst)

/-- § 152 Abs 1 Z 2 StVG: mindestens zwei Drittel (`2 · gesamt ≤ 3 · verbüßt`). -/
def zweiDrittelErreicht (gesamt verbuesst : Nat) : Bool := decide (2 * gesamt ≤ 3 * verbuesst)

/-- Die Stufe der zeitlichen Voraussetzung. -/
inductive Stufe where
  /-- Weniger als die Hälfte der Strafzeit oder weniger als drei Monate verbüßt: die bedingte Entlassung ist zeitlich nicht möglich. -/
  | nochNicht
  /-- Die Hälfte, mindestens aber drei Monate, ist verbüßt, aber noch nicht zwei Drittel (§ 46 Abs 1 StGB). -/
  | haelfte
  /-- Mindestens zwei Drittel (und mindestens drei Monate) sind verbüßt. -/
  | zweiDrittel
  deriving DecidableEq, Repr

/-- Die Stufe am Tag `t` (§ 46 Abs 1 StGB, § 152 Abs 1 StVG); die Vorhaft zählt als verbüßt, nicht eingerechnete Zeit nicht (Lesart, siehe oben). -/
def stufe (v : Vollzug) (t : Tag) : Stufe :=
  if haelfteErreicht v.zuVerbuessen (v.verbuesst t) && decide (dreiMonateTage v.antritt ≤ v.verbuesst t) then
    if zweiDrittelErreicht v.zuVerbuessen (v.verbuesst t) then .zweiDrittel else .haelfte
  else .nochNicht

/-- Ergebnis der Prüfung der bedingten Entlassung aus einer zeitlichen Freiheitsstrafe. -/
inductive Ergebnis where
  /-- Die zeitliche Voraussetzung (Hälfte, mindestens drei Monate) ist nicht erreicht: keine bedingte Entlassung. -/
  | zeitNichtErreicht
  /-- Die Zeit ist erreicht, aber die Prognose ist nicht günstig: der Rest der Strafe wird nicht bedingt nachgesehen. -/
  | prognoseNichtGuenstig
  /-- Zeit erreicht und Prognose günstig: der Strafrest ist unter Bestimmung einer Probezeit bedingt nachzusehen (§ 46 Abs 1 StGB). -/
  | bedingtNachzusehen
  deriving DecidableEq, Repr

/-- § 46 Abs 1 StGB: Die Prüfung am Tag `t`. `prognoseGuenstig` ist die Wertung des Gerichts („anzunehmen ist, dass der Verurteilte durch die bedingte
    Entlassung nicht weniger als durch die weitere Verbüßung … abgehalten wird“, unter Berücksichtigung der Maßnahmen nach §§ 50 bis 52); sie ist Parameter. -/
def pruefe (v : Vollzug) (t : Tag) (prognoseGuenstig : Bool) : Ergebnis :=
  match stufe v t with
  | .nochNicht => .zeitNichtErreicht
  | _ => if prognoseGuenstig then .bedingtNachzusehen else .prognoseNichtGuenstig

/-- § 46 Abs 6 StGB: Die fünfzehn Jahre einer lebenslangen Freiheitsstrafe in Tagen, gerechnet vom Antritt (`plusJahre`, Klemmregel). -/
def fuenfzehnJahreTage (antritt : Datum) : Nat := Datum.toTag (plusJahre antritt 15) - Datum.toTag antritt

/-- § 46 Abs 6 StGB: Eine bedingte Entlassung aus lebenslanger Freiheitsstrafe ist nur nach mindestens fünfzehn Jahren zulässig; `prognoseGuenstig`: „anzunehmen ist, dass
    er keine weiteren strafbaren Handlungen begehen werde“. Das Ergebnis `bedingtNachzusehen` steht für ‚darf bedingt entlassen werden‘. -/
def pruefeLebenslang (v : Vollzug) (t : Tag) (prognoseGuenstig : Bool) : Ergebnis :=
  if fuenfzehnJahreTage v.antritt ≤ v.verbuesst t then
    if prognoseGuenstig then .bedingtNachzusehen else .prognoseNichtGuenstig
  else .zeitNichtErreicht

/-- § 46 Abs 5 Satz 2 StGB: Nach spätestens fünfzehn Jahren ist in jedem Fall über die bedingte Entlassung zu entscheiden (Entscheidungspflicht, keine Entlassung). -/
def entscheidungspflichtNach15Jahren (v : Vollzug) (t : Tag) : Bool := decide (fuenfzehnJahreTage v.antritt ≤ v.verbuesst t)

/-- § 152 Abs 1 Satz 3 Z 1 StVG: Die Hälfte der zeitlichen Freiheitsstrafe wird innerhalb des nächsten Vierteljahres erreicht, aber noch nicht heute (Lesart,
    siehe oben). -/
def vonAmtsWegenHaelfte (v : Vollzug) (t : Tag) : Bool :=
  haelfteErreicht v.zuVerbuessen (v.verbuesst (Datum.toTag (plusMonate (Datum.ofTag t) 3)))
    && !haelfteErreicht v.zuVerbuessen (v.verbuesst t)

/-- § 152 Abs 1 Satz 3 Z 2 StVG: Zwei Drittel der zeitlichen Freiheitsstrafe werden innerhalb des nächsten Vierteljahres erreicht, aber noch nicht heute. -/
def vonAmtsWegenZweiDrittel (v : Vollzug) (t : Tag) : Bool :=
  zweiDrittelErreicht v.zuVerbuessen (v.verbuesst (Datum.toTag (plusMonate (Datum.ofTag t) 3)))
    && !zweiDrittelErreicht v.zuVerbuessen (v.verbuesst t)

/-- § 152 Abs 1 Satz 3 StVG: Über die bedingte Entlassung ist von Amts wegen zu entscheiden. -/
def vonAmtsWegen (v : Vollzug) (t : Tag) : Bool := vonAmtsWegenHaelfte v t || vonAmtsWegenZweiDrittel v t

/-- § 152 Abs 1 Satz 5 StVG: Die Wirksamkeit darf höchstens drei Monate nach der Entscheidung liegen (Lesart: `plusMonate`). -/
def spaetesteWirksamkeit (entscheidung : Datum) : Tag := Datum.toTag (plusMonate entscheidung 3)

/-- § 152 Abs 1 Satz 5 StVG: Ein späterer Wirksamkeitstermin ist zulässig, wenn er nicht nach der Dreimonatsgrenze liegt. -/
def wirksamkeitZulaessig (entscheidung : Datum) (wirksam : Tag) : Bool :=
  decide (wirksam ≤ spaetesteWirksamkeit entscheidung)

/-- Ergebnis des vorläufigen Absehens vom Strafvollzug wegen Einreise- oder Aufenthaltsverbots (§ 133a StVG). -/
inductive Absehen where
  /-- Die Hälfte der Strafzeit oder die drei Monate sind noch nicht verbüßt (Abs 1 Satz 1). -/
  | zeitNichtErreicht
  /-- Eine der Voraussetzungen Z 1 bis 3 des Abs 1 fehlt. -/
  | voraussetzungFehlt
  /-- Abs 2: bei einem der genannten Delikte zwischen Hälfte und zwei Dritteln und ausnahmsweisem Bedarf des weiteren Vollzugs wegen der Schwere der Tat. -/
  | ausgeschlossenWegenSchwereDerTat
  /-- Vom weiteren Vollzug ist vorläufig abzusehen. -/
  | vorlaeufigAbzusehen
  deriving DecidableEq, Repr

/-- § 133a Abs 1 und 2 StVG. `verbot`: Einreise- oder Aufenthaltsverbot besteht (Z 1); `ausreiseBereit`: Bereitschaft und zu erwartende Ausreise (Z 2); `hindernisfrei`: keine
    rechtlichen oder tatsächlichen Hindernisse (Z 3); `listendelikt`: Verurteilung wegen eines der in Abs 2 genannten Delikte; `schwereVerlangtVollzug`: ausnahmsweiser Bedarf des
    weiteren Vollzugs (Wertung, Parameter). -/
def absehen (v : Vollzug) (t : Tag) (verbot ausreiseBereit hindernisfrei listendelikt schwereVerlangtVollzug : Bool) : Absehen :=
  if !(haelfteErreicht v.zuVerbuessen (v.verbuesst t) && decide (dreiMonateTage v.antritt ≤ v.verbuesst t)) then .zeitNichtErreicht
  else if !(verbot && ausreiseBereit && hindernisfrei) then .voraussetzungFehlt
  else if listendelikt && !zweiDrittelErreicht v.zuVerbuessen (v.verbuesst t) && schwereVerlangtVollzug then .ausgeschlossenWegenSchwereDerTat
  else .vorlaeufigAbzusehen

/-- § 156 Abs 3 StVG: Der Zuschuss darf höchstens so viele Viertel des Betrages nach § 150 Abs 3 betragen: 0 bei Strafzeit bis zu drei Monaten, 1 über drei, 2 über sechs, 3 über
    neun Monate. -/
def zuschussViertel (s : Strafzeit) : Nat :=
  (s.uebersteigt 3).toNat + (s.uebersteigt 6).toNat + (s.uebersteigt 9).toNat

/-- § 156 Abs 3 StVG: Höchstbetrag des Zuschusses in Cent bei dem Betrag `betrag150` (Cent) nach § 150 Abs 3 (Hälfte des unpfändbaren Freibetrags, Parameter), abgerundet. -/
def zuschussHoechstCent (betrag150 : Nat) (s : Strafzeit) : Nat := betrag150 * zuschussViertel s / 4

/-- Mit dem Tag `t` wächst die Zahl der verbüßten Tage (Monotonie, soweit die Vorhaft gleich bleibt); `stufe_mono` folgt daraus. -/
theorem verbuesst_mono (v : Vollzug) {a b : Nat} (h : a ≤ b) : v.verbuesst a ≤ v.verbuesst b := by
  unfold Vollzug.verbuesst
  omega

/-- Mehr verbüßte Tage machen die bedingte Entlassung nie weniger möglich: Ist die zeitliche Voraussetzung am Tag `a` erfüllt (Stufe nicht „noch nicht“), dann auch an jedem späteren Tag `b`. -/
theorem stufe_mono (v : Vollzug) {a b : Tag} (h : a ≤ b) (ha : stufe v a ≠ .nochNicht) : stufe v b ≠ .nochNicht := by
  have hv : v.verbuesst a ≤ v.verbuesst b := verbuesst_mono v h
  unfold stufe at *
  by_cases h1 : (haelfteErreicht v.zuVerbuessen (v.verbuesst a) && decide (dreiMonateTage v.antritt ≤ v.verbuesst a)) = true
  · have h2 : (haelfteErreicht v.zuVerbuessen (v.verbuesst b) && decide (dreiMonateTage v.antritt ≤ v.verbuesst b)) = true := by
      simp only [Bool.and_eq_true, haelfteErreicht, decide_eq_true_eq] at h1 ⊢
      omega
    simp only [h2, ↓reduceIte]
    split <;> simp
  · simp [h1] at ha

/-- Zwei Drittel sind immer auch die Hälfte. -/
theorem zweiDrittel_impl_haelfte (g v : Nat) (h : zweiDrittelErreicht g v = true) : haelfteErreicht g v = true := by
  unfold zweiDrittelErreicht at h
  unfold haelfteErreicht
  simp at h ⊢
  omega

/-- Die Stufe „zwei Drittel“ gibt es nur nach der Hälfte (und nach drei Monaten): Aus `stufe = zweiDrittel` folgt die Hälfte und die Dreimonatsgrenze. (ausgewiesen: entfaltet die Definition) -/
theorem zweiDrittel_nur_nach_haelfte (v : Vollzug) (t : Tag) (h : stufe v t = .zweiDrittel) :
    haelfteErreicht v.zuVerbuessen (v.verbuesst t) = true ∧ dreiMonateTage v.antritt ≤ v.verbuesst t := by
  unfold stufe at h
  by_cases h1 : (haelfteErreicht v.zuVerbuessen (v.verbuesst t) && decide (dreiMonateTage v.antritt ≤ v.verbuesst t)) = true
  · simp at h1
    exact h1
  · simp [h1] at h

/-- Ohne die erreichte Zeit gibt es nie eine bedingte Entlassung. (ausgewiesen: entfaltet die Definition) -/
theorem ohne_zeit_nie_entlassen (v : Vollzug) (t : Tag) (p : Bool) (h : stufe v t = .nochNicht) :
    pruefe v t p = .zeitNichtErreicht := by
  unfold pruefe
  rw [h]

/-- Ohne günstige Prognose nie bedingt nachzusehen, auch wenn die Zeit erreicht ist. (ausgewiesen: entfaltet die Definition) -/
theorem ohne_prognose_nie_entlassen (v : Vollzug) (t : Tag) : pruefe v t false ≠ .bedingtNachzusehen := by
  unfold pruefe
  cases stufe v t <;> simp

/-- Sobald die Zeit erreicht ist, entscheidet allein die Prognose (Nicht-Leerheit beider Ausgänge, siehe `bedingte_entlassung_beispiele`). (ausgewiesen: entfaltet die Definition) -/
theorem prognose_entscheidet (v : Vollzug) (t : Tag) (h : stufe v t ≠ .nochNicht) :
    pruefe v t true = .bedingtNachzusehen ∧ pruefe v t false = .prognoseNichtGuenstig := by
  unfold pruefe
  cases hs : stufe v t <;> simp_all

/-- § 46 Abs 6 StGB: Vor fünfzehn Jahren nie eine bedingte Entlassung aus lebenslanger Freiheitsstrafe, auch bei günstiger Prognose. (ausgewiesen: entfaltet die Definition) -/
theorem lebenslang_nie_vor_15_jahren (v : Vollzug) (t : Tag) (p : Bool) (h : v.verbuesst t < fuenfzehnJahreTage v.antritt) :
    pruefeLebenslang v t p = .zeitNichtErreicht := by
  unfold pruefeLebenslang
  simp
  omega

/-- § 46 Abs 5 Satz 2 StGB: Wer fünfzehn Jahre verbüßt hat, dessen bedingte Entlassung ist zu entscheiden. (ausgewiesen: entfaltet die Definition) -/
theorem nach_15_jahren_entscheiden (v : Vollzug) (t : Tag) (h : fuenfzehnJahreTage v.antritt ≤ v.verbuesst t) :
    entscheidungspflichtNach15Jahren v t = true := by
  unfold entscheidungspflichtNach15Jahren
  simpa using h

/-- § 152 Abs 1 Satz 3 StVG: Von Amts wegen wird nur entschieden, solange die Hälfte (beziehungsweise zwei Drittel) noch nicht erreicht ist (Lesart). (ausgewiesen: entfaltet die Definition) -/
theorem von_amts_wegen_nur_wenn_noch_nicht_erreicht (v : Vollzug) (t : Tag) (h : vonAmtsWegen v t = true) :
    haelfteErreicht v.zuVerbuessen (v.verbuesst t) = false ∨ zweiDrittelErreicht v.zuVerbuessen (v.verbuesst t) = false := by
  unfold vonAmtsWegen vonAmtsWegenHaelfte vonAmtsWegenZweiDrittel at h
  simp at h
  rcases h with ⟨_, h⟩ | ⟨_, h⟩
  · exact Or.inl (by simpa using h)
  · exact Or.inr (by simpa using h)

/-- Wer mehr als `m` Monate hat, dessen längere Strafzeit hat auch mehr als `m` Monate (Hilfssatz). -/
theorem uebersteigt_mono (a b : Strafzeit) (m : Nat) (h : a.monate < b.monate ∨ (a.monate = b.monate ∧ a.tage ≤ b.tage))
    (ha : a.uebersteigt m = true) : b.uebersteigt m = true := by
  unfold Strafzeit.uebersteigt at *
  simp at ha ⊢
  omega

/-- § 156 Abs 3 StVG: Der Zuschuss steigt mit der Strafzeit: Ist `a` höchstens so lang wie `b`, so ist der Höchstzuschuss bei `a` nicht größer als bei `b`. -/
theorem zuschuss_viertel_mono (a b : Strafzeit) (h : a.monate < b.monate ∨ (a.monate = b.monate ∧ a.tage ≤ b.tage)) :
    zuschussViertel a ≤ zuschussViertel b := by
  have k3 : (a.uebersteigt 3).toNat ≤ (b.uebersteigt 3).toNat := by
    have := uebersteigt_mono a b 3 h
    cases ha : a.uebersteigt 3 <;> cases hb : b.uebersteigt 3 <;> simp_all
  have k6 : (a.uebersteigt 6).toNat ≤ (b.uebersteigt 6).toNat := by
    have := uebersteigt_mono a b 6 h
    cases ha : a.uebersteigt 6 <;> cases hb : b.uebersteigt 6 <;> simp_all
  have k9 : (a.uebersteigt 9).toNat ≤ (b.uebersteigt 9).toNat := by
    have := uebersteigt_mono a b 9 h
    cases ha : a.uebersteigt 9 <;> cases hb : b.uebersteigt 9 <;> simp_all
  unfold zuschussViertel
  omega

/-- Beispiel (Strafe von 18 Monaten, Antritt 4. Jänner 2027, 547 Tage, keine Vorhaft): Am 4. Oktober 2027 (273 Tage verbüßt) ist die Hälfte noch nicht erreicht, am 5. Oktober 2027 (274 Tage) schon;
    zwei Drittel (365 Tage) ab dem 4. Jänner 2028. Bei günstiger Prognose ist der Rest der Strafe ab dem 5. Oktober 2027 bedingt nachzusehen, bei ungünstiger nicht. -/
theorem bedingte_entlassung_beispiele :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }
    v.gesamtTage = 547 ∧
    stufe v (tagNr 2027 10 4) = .nochNicht ∧ stufe v (tagNr 2027 10 5) = .haelfte ∧
    stufe v (tagNr 2028 1 3) = .haelfte ∧ stufe v (tagNr 2028 1 4) = .zweiDrittel ∧
    pruefe v (tagNr 2027 10 4) true = .zeitNichtErreicht ∧
    pruefe v (tagNr 2027 10 5) true = .bedingtNachzusehen ∧
    pruefe v (tagNr 2027 10 5) false = .prognoseNichtGuenstig := by
  decide

/-- Beispiel (kurze Strafe): Bei einer Strafe von fünf Monaten (Antritt 4. Jänner 2027, 151 Tage) ist die Hälfte (76 Tage) schon am 21. März 2027 erreicht, aber erst am 4. April 2027
    (90 Tage: drei Monate) ist die bedingte Entlassung zeitlich möglich. Mit 40 Tagen Vorhaft sind die 90 Tage schon am 23. Februar 2027 voll. -/
theorem kurze_strafe_erst_nach_drei_monaten :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 5 } }
    v.gesamtTage = 151 ∧
    stufe v (tagNr 2027 3 21) = .nochNicht ∧ stufe v (tagNr 2027 4 3) = .nochNicht ∧ stufe v (tagNr 2027 4 4) = .haelfte ∧
    stufe { v with vorhaft := 40 } (tagNr 2027 2 22) = .nochNicht ∧
    stufe { v with vorhaft := 40 } (tagNr 2027 2 23) = .haelfte := by
  decide

/-- Beispiele zu `vonAmtsWegen` (18 Monate, Antritt 4. Jänner 2027, die Hälfte ist ab dem 5. Oktober 2027 erreicht): Am 4. Juli 2027 liegt die Hälfte noch außerhalb des nächsten Vierteljahres
    (bis 4. Oktober), am 10. Juli 2027 liegt sie darin; am 6. Oktober 2027 ist sie schon erreicht, es gibt keinen Anlass mehr. -/
theorem von_amts_wegen_beispiele :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 } }
    vonAmtsWegenHaelfte v (tagNr 2027 7 4) = false ∧ vonAmtsWegenHaelfte v (tagNr 2027 7 10) = true ∧
    vonAmtsWegenHaelfte v (tagNr 2027 10 6) = false := by
  decide

/-- Beispiele zu `absehen` (Strafe von 24 Monaten, Antritt 4. Jänner 2027, 731 Tage, die Hälfte ab dem 5. Jänner 2028, zwei Drittel ab dem 6. Mai 2028): vor der Hälfte nichts, danach mit Verbot,
    Ausreisebereitschaft und ohne Hindernis das Absehen; bei einem Listendelikt zwischen Hälfte und zwei Dritteln nur, wenn die Schwere der Tat den weiteren Vollzug nicht verlangt. -/
theorem absehen_beispiele :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 24 } }
    absehen v (tagNr 2027 12 1) true true true false false = .zeitNichtErreicht ∧
    absehen v (tagNr 2028 2 1) true true true false false = .vorlaeufigAbzusehen ∧
    absehen v (tagNr 2028 2 1) true false true false false = .voraussetzungFehlt ∧
    absehen v (tagNr 2028 2 1) true true true true true = .ausgeschlossenWegenSchwereDerTat ∧
    absehen v (tagNr 2028 2 1) true true true true false = .vorlaeufigAbzusehen ∧
    absehen v (tagNr 2028 6 1) true true true true true = .vorlaeufigAbzusehen := by
  decide

/-- Beispiele zum Zuschuss (§ 156 Abs 3): bis zu drei Monaten kein Zuschuss, vier Monate ein Viertel, sieben Monate die Hälfte, zehn Monate drei Viertel; bei einem Betrag von 600,00 Euro (nur
    ein Zahlenbeispiel, kein Gesetzeswert) höchstens 150,00 Euro bei vier Monaten. -/
theorem zuschuss_beispiele :
    zuschussViertel { monate := 3 } = 0 ∧ zuschussViertel { monate := 3, tage := 1 } = 1 ∧ zuschussViertel { monate := 4 } = 1 ∧
    zuschussViertel { monate := 7 } = 2 ∧ zuschussViertel { monate := 10 } = 3 ∧
    zuschussHoechstCent 60000 { monate := 4 } = 15000 := by
  decide

/-- Beispiel (teilbedingte Strafe, § 43a StGB): 18 Monate (547 Tage), davon 365 Tage bedingt nachgesehen; zu verbüßen sind 182 Tage. Die Hälfte des nicht bedingt nachgesehenen Teils (91 Tage) ist am
    5. April 2027 erreicht (die drei Monate, 90 Tage, schon am 4. April), nicht erst nach der Hälfte der verhängten Strafe (274 Tage; da wäre der Strafrest längst verbüßt). Zwei Drittel von 182 Tagen
    sind 122 Tage: ab dem 6. Mai 2027. -/
theorem teilbedingte_strafe_beispiel :
    let v : Vollzug := { antritt := ⟨2027, 1, 4⟩, strafzeit := { monate := 18 }, nachgesehen := 365 }
    v.gesamtTage = 547 ∧ v.zuVerbuessen = 182 ∧
    stufe v (tagNr 2027 4 4) = .nochNicht ∧ stufe v (tagNr 2027 4 5) = .haelfte ∧ stufe v (tagNr 2027 5 5) = .haelfte ∧
    stufe v (tagNr 2027 5 6) = .zweiDrittel := by
  decide

end AustrianLawLean.StVG.BedingteEntlassung
