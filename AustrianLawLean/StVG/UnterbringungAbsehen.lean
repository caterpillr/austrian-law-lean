import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Geltung

/-!
# Anordnung des Maßnahmenvollzugs und vorläufiges Absehen von der strafrechtlichen Unterbringung (§§ 157 bis 157f StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 157 (`NOR12028320`), § 157a (`NOR40250236`), § 157b (`NOR40250237`), § 157c (`NOR40250238`), § 157d (`NOR40250239`), § 157e (`NOR40250240`), § 157f (`NOR40250241`).

Die §§ 157a bis 157f gelten seit 1. März 2023 (§ 181 Abs 32; im Stand vom 28. Februar 2023 gab es sie nicht); davor geben diese Funktionen ‚nicht geregelt‘ aus. Für Altfälle bedingter Nachsicht nach § 45 StGB gilt Art 6 Abs 2 BGBl. I Nr. 223/2022 (siehe `StPO.VorlaeufigesAbsehenVollzug`). § 157 ist älter und unverändert; sein Wortlaut wurde nur in dieser Fassung gelesen.

Zitate:
* **§ 157 StVG:**
  * § 157 Abs 1: „Für die Anordnung des Vollzuges der mit Freiheitsentziehung verbundenen vorbeugenden Maßnahmen gelten die §§ 3 bis 5 und 7 dem Sinne nach, soweit im folgenden nichts anderes bestimmt wird.“
  * § 157 Abs 2 Satz 1: „Ist der Vollzug einer mit Freiheitsentziehung verbundenen vorbeugenden Maßnahme drei Jahre, nachdem die Maßnahme vollstreckbar geworden ist, noch nicht eingeleitet worden, so darf die Maßnahme nur vollzogen werden, wenn festgestellt wird, daß die Gefährlichkeit, gegen die sich die Maßnahme richtet, noch besteht.“
  * § 157 Abs 2 Satz 2: „Die Entscheidung, daß die Gefährlichkeit nicht mehr besteht, steht einer bedingten Entlassung aus der betreffenden Maßnahme gleich.“
  * § 157 Abs 3: „Für die Entscheidung nach Abs. 2 gilt § 7 dem Sinne nach.“
* **§ 157a StVG:**
  * § 157a Abs 1 Satz 1: „Vom Vollzug der strafrechtlichen Unterbringung ist vorläufig abzusehen, wenn und solange der Betroffene außerhalb eines forensisch-therapeutischen Zentrums behandelt und betreut werden kann und so sowie durch allfällige weitere Maßnahmen der Gefahr, der die strafrechtliche Unterbringung entgegenwirken soll (§ 21 StGB), begegnet werden kann.“
  * § 157a Abs 1 Satz 2: „Dabei sind insbesondere die Person des Betroffenen, sein Vorleben, Art und Schwere der Anlasstat, der Gesundheitszustand des Betroffenen und die daraus resultierende Gefährlichkeit, der bisher erzielte Behandlungserfolg sowie die Möglichkeiten und Notwendigkeiten einer angemessenen Betreuung und die Aussichten auf das redliche Fortkommen zu berücksichtigen.“
  * § 157a Abs 1 Satz 3: „Wird der Betroffene auch zu einer Strafe verurteilt (§ 21 Abs. 2 StGB), so darf vom Vollzug der strafrechtlichen Unterbringung nur dann vorläufig abgesehen werden, wenn die Strafe bedingt nachgesehen wird.“
  * § 157a Abs 2: „Über das vorläufige Absehen vom Vollzug entscheidet das erkennende Gericht (§ 434g der Strafprozeßordnung 1975 – StPO, BGBl. Nr. 631/1975).“
  * § 157a Abs 3: „Das Gericht hat die Bedingungen festzusetzen, unter denen vom Vollzug vorläufig abgesehen wird, und die erforderlichen Anordnungen zu treffen.“
  * § 157a Abs 4 Satz 1: „Das Gericht hat in seinem Beschluss (§ 434g Abs. 6 StPO) eine Probezeit von einem bis zu fünf Jahren festzusetzen.“
  * § 157a Abs 4 Satz 2: „Dabei sind insbesondere die in Abs. 1 genannten Kriterien zu berücksichtigen.“
  * § 157a Abs 5 Satz 1: „Die Probezeit kann in den letzten sechs Monaten vor ihrem Ablauf um höchstens drei Jahre verlängert werden, wenn es aus zwingenden Gründen der weiteren Erprobung des Betroffenen bedarf.“
  * § 157a Abs 5 Satz 2: „Dies kann auch mehrfach geschehen.“
  * § 157a Abs 6: „Mit Ablauf der Probezeit wird von der strafrechtlichen Unterbringung endgültig abgesehen, wenn nicht das vorläufige Absehen vom Vollzug innerhalb der ursprünglichen oder verlängerten Probezeit widerrufen und der Vollzug der strafrechtlichen Unterbringung angeordnet wird.“
* **§ 157b StVG:**
  * § 157b Abs 1: „Wird vom Vollzug der strafrechtlichen Unterbringung vorläufig abgesehen, so hat das Gericht jene Bedingungen für das Absehen festzulegen, die notwendig oder zweckmäßig sind, um die Gefahr hintanzuhalten, derentwegen die strafrechtliche Unterbringung angeordnet wurde.“
  * § 157b Abs 2: „Bewährungshilfe ist anzuordnen, soweit sie nicht aus besonderen Gründen entbehrlich ist.“
  * § 157b Abs 3 Satz 1: „Die Bedingungen sowie die Anordnung der Bewährungshilfe gelten für die Dauer des vom Gericht bestimmten Zeitraums, höchstens bis zum Ende der Probezeit, soweit sie nicht vorher aufgehoben oder gegenstandslos werden.“
  * § 157b Abs 3 Satz 2: „Die Bedingungen können von Amts wegen oder auf Antrag des Betroffenen oder der Staatsanwaltschaft jederzeit geändert oder aufgehoben werden.“
  * § 157b Abs 3 Satz 3: „Sie sind zu ändern, wenn es erforderlich ist, um der Gefahr der Begehung einer mit gerichtlicher Strafe bedrohten Handlung mit schweren Folgen entgegenzuwirken; sie sind aufzuheben, wenn sie entbehrlich werden.“
* **§ 157c StVG:**
  * § 157c Abs 1 Satz 1: „Als Bedingungen kommen alle Anordnungen und Aufträge in Betracht, deren Einhaltung geeignet erscheint, den Betroffenen von weiteren mit gerichtlicher Strafe bedrohten Handlungen abzuhalten.“
  * § 157c Abs 1 Satz 2: „Bedingungen, die einen unzumutbaren Eingriff in die Persönlichkeitsrechte oder in die Lebensführung des Betroffenen darstellen würden, sind unzulässig.“
  * § 157c Abs 2 Satz 1: „Dem Betroffenen kann insbesondere aufgetragen werden,“
  * § 157c Abs 2 Z 1: „an einem bestimmten Ort, bei einer bestimmten Familie, in einem bestimmten Heim oder in einer sozialtherapeutischen Wohneinrichtung zu wohnen;“
  * § 157c Abs 2 Z 2: „sich einer sonstigen ambulanten Betreuungsform zu unterziehen oder sich sonst in einer Tagesstruktur betreuen zu lassen;“
  * § 157c Abs 2 Z 3: „eine bestimmte Wohnung, bestimmte Orte oder einen bestimmten Umgang, insbesondere den Kontakt zu gefährdeten Personen, zu meiden;“
  * § 157c Abs 2 Z 4: „sich alkoholischer Getränke oder anderer berauschender Mittel zu enthalten;“
  * § 157c Abs 2 Z 5: „einen geeigneten, seinen Kenntnissen, Fähigkeiten und Neigungen tunlichst entsprechenden Beruf zu erlernen oder auszuüben;“
  * § 157c Abs 2 Z 6: „jeden Wechsel seines Aufenthaltsortes oder Arbeitsplatzes anzuzeigen und“
  * § 157c Abs 2 Z 7: „sich in bestimmten Zeitabständen bei Gericht oder einer anderen Stelle zu melden.“
  * § 157c Abs 3 Satz 1: „Mit seiner Einwilligung kann dem Betroffenen unter den Voraussetzungen des Abs. 1 auch aufgetragen werden, sich einer Entwöhnungsbehandlung, einer medizinischen, einer klinisch-psychologischen oder einer psycho- oder sozialtherapeutischen Behandlung zu unterziehen.“
  * § 157c Abs 3 Satz 2: „Die Anordnung, dass sich der Betroffene einem operativen Eingriff unterziehen müsse, darf jedoch auch mit Zustimmung des Betroffenen nicht getroffen werden.“
  * § 157c Abs 4 Satz 1: „Ist der Betroffene nicht entscheidungsfähig, so darf eine Behandlung im Sinne des Abs. 3 nur mit Zustimmung seines gesetzlichen Vertreters (§ 1034 ABGB) als Bedingung festgelegt werden. Abs. 3 letzter Satz gilt sinngemäß.“
  * § 157c Abs 4 Satz 2: „Im Übrigen bedarf eine medizinische Behandlung, die gewöhnlich mit einer schweren oder nachhaltigen Beeinträchtigung der körperlichen Unversehrtheit oder der Persönlichkeit verbunden ist, der schriftlichen Zustimmung des gesetzlichen Vertreters.“
  * § 157c Abs 5: „Personen und Einrichtungen, die den Betroffenen im Rahmen der Erfüllung einer Bedingung behandeln oder betreuen, haben das Gericht zu verständigen, soweit sie Grund zur Annahme haben, dass sich der Gesundheitszustand des Betroffenen in einer für die Erfüllung der Bedingung relevanten Weise erheblich verschlechtert, die Bedingung in erheblichem Maße nicht eingehalten wird oder nicht ausreicht und dadurch die konkrete Gefahr besteht, dass der Betroffene aufgrund seines psychischen Zustandes eine mit gerichtlicher Strafe bedrohte Handlung mit schweren Folgen begehen werde.“
  * § 157c Abs 6: „Das Gericht hat während der Probezeit Anordnungen auch nachträglich zu erteilen oder erteilte Anordnungen zu ändern oder aufzuheben, soweit dies geboten erscheint (§ 157b Abs. 3).“
* **§ 157d StVG:**
  * § 157d: „Wird dem Betroffenen aufgetragen, sich einer Entwöhnungsbehandlung, einer medizinischen, einer klinisch-psychologischen oder einer therapeutischen Behandlung zu unterziehen, in einer geeigneten sozialtherapeutischen Wohneinrichtung oder einem geeigneten Heim zu wohnen, sich einer sonstigen ambulanten Betreuungsform zu unterziehen oder sich sonst in einer Tagesstruktur betreuen zu lassen, so gilt § 179a sinngemäß.“
* **§ 157e StVG:**
  * § 157e Abs 1 Satz 1: „Wurde Bewährungshilfe angeordnet (§ 157b Abs. 2), so hat der Leiter der zuständigen Geschäftsstelle für Bewährungshilfe dem Betroffenen einen Bewährungshelfer zu bestellen und diesen dem Gericht bekanntzugeben.“
  * § 157e Abs 1 Satz 2: „Der Bewährungshelfer hat den Betroffenen mit Rat und Tat zu unterstützen.“
  * § 157e Abs 1 Satz 3: „Er hat im Interesse des Betroffenen und der Allgemeinheit darauf hinzuwirken, dass sich der Betroffene entsprechend seinem psychischen Zustand behandeln und betreuen lässt und die festgesetzten Bedingungen einhält.“
  * § 157e Abs 1 Satz 4: „Soweit es dazu nötig ist, hat er ihn auf geeignete Weise bei seinen Bemühungen zu unterstützen, wesentliche Lebensbedürfnisse zu decken, insbesondere Unterkunft und Arbeit zu finden.“
  * § 157e Abs 2 Satz 1: „Der Bewährungshelfer hat dem Gericht über seine Tätigkeit und seine Wahrnehmungen zu berichten,“
  * § 157e Abs 2 Z 1: „wenn es das Gericht verlangt;“
  * § 157e Abs 2 Z 2: „soweit es erforderlich oder zweckmäßig ist, um den Zweck der Bewährungshilfe zu erreichen;“
  * § 157e Abs 2 Z 3: „wenn Anlass besteht, die Bewährungshilfe aufzuheben;“
  * § 157e Abs 2 Z 4: „jedenfalls sechs Monate nach Anordnung der Bewährungshilfe sowie bei deren Beendigung.“
  * § 157e Abs 3: „Soweit Umstände im Sinne des § 157c Abs. 5 für den Bewährungshelfer erkennbar sind, hat auch dieser das Gericht entsprechend zu verständigen.“
* **§ 157f StVG:**
  * § 157f: „Das Gericht hat das vorläufige Absehen vom Vollzug zu widerrufen und die strafrechtliche Unterbringung vollziehen zu lassen, wenn die festgesetzten Bedingungen in erheblichem Maße nicht eingehalten werden oder sich – insbesondere weil sich der Gesundheitszustand des Betroffenen verschlechtert hat – als unzureichend erweisen und auch durch eine Änderung und Ergänzung der Bedingungen (§ 157b Abs. 3) nicht erreicht werden kann, dass außerhalb eines forensisch-therapeutischen Zentrums der Gefahr, derentwegen die strafrechtliche Unterbringung angeordnet wurde, hinreichend entgegengewirkt wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): §§ 157 bis 157c, 157e, 157f je 0 Treffer, § 157d 1 Treffer. VfGH § 157a 2 Rechtssätze, VwGH 0.
* **§ 157d, OLG Graz RG0000209:** Lehnt der Bund die Kostenübernahme ab, ist die behandelnde Einrichtung nicht zur Beschwerde berechtigt (nicht gerechnet).
* **§§ 157a ff, VfGH G113/2024:** Art 6 Abs 2 Satz 2 BGBl. I Nr. 223/2022 (Altfälle bedingter Nachsicht) ist so zu verstehen, dass nur widerrufen werden darf, wenn die Person auch nach neuem Recht untergebracht werden dürfte; der Antrag wurde abgewiesen. Gerechnet wird das hier nicht (Übergangsrecht in `StPO.VorlaeufigesAbsehenVollzug`).
* **VfGH G15/2024:** Antrag zu derselben Übergangsbestimmung mangels Präjudizialität zurückgewiesen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Im Übrigen‘ (§ 157c Abs 4 Satz 2):** Die schriftliche Zustimmung zu schweren Behandlungen steht im Absatz über nicht entscheidungsfähige Betroffene; ob sie auch für Entscheidungsfähige gilt, ist offen. Das Modell gibt dann ‚offen‘ aus.
* **‚und dadurch die konkrete Gefahr besteht‘ (§ 157c Abs 5):** Ob die Gefahr zu allen drei Anlässen oder nur zum letzten gehört, sagt der Satzbau nicht sicher; ohne Gefahr gibt das Modell ‚offen‘.
* **Grenze der Frist zur Verlängerung (§ 157a Abs 5):** ‚In den letzten sechs Monaten‘ zählt das Modell mit `Grundlagen.Datum.plusMonate`.

## Befunde

* **Strafe nur bedingt (`stvgAbsehenStrafeNurBedingt`):** Ist der Betroffene auch zu Strafe verurteilt, scheidet das vorläufige Absehen ohne bedingte Nachsicht aus.
* **Operation nie (`stvgBedingungenBehandlung`):** Ein operativer Eingriff kann auch mit Zustimmung nicht aufgetragen werden.
* **Widerruf weicht der Krisenintervention (`stvgWiderrufOderKrisenintervention`).**

**Annahmen:** Gefährlichkeit, Behandelbarkeit, Zumutbarkeit, Entscheidungsfähigkeit und die Schwere einer Behandlung sind Wertungen. Das Modell beurteilt keine Person; es bildet die Bedingungen des Gesetzes ab. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* @nicht-modelliert p157/abs1: allgemeine Verweisung auf die §§ 3 bis 5 und 7 ohne eigene Voraussetzung (gerechnet in `StVG.Strafzeit` und `StVG.Aufschub` für Strafen)
* @nicht-modelliert p157/abs3: Verweisung auf § 7 für die Entscheidung nach Abs 2; Zuständigkeit nach `StVG.Aufschub.zustaendig`
* @nicht-modelliert p157a/abs1/satz2: Kriterienliste für die Beurteilung; gehen in die Wertungen ein
* @nicht-modelliert p157a/abs4/satz2: Bedachtnahme auf dieselben Kriterien bei der Probezeit
* @nicht-modelliert p157e/abs1/satz2: Unterstützung ‚mit Rat und Tat‘; Programmsatz
* @nicht-modelliert p157e/abs1/satz3: Hinwirken auf Behandlung und Einhaltung der Bedingungen; Aufgabe ohne Voraussetzung
* @nicht-modelliert p157e/abs1/satz4: Unterstützung bei Unterkunft und Arbeit, ‚soweit nötig‘; Programmsatz

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 157 bis 157f StVG (vorläufiges Absehen, Probezeit, Bedingungen, Widerruf), VfGH G113/2024 | `stvgAbsehenStrafeNurBedingt`, `stvgProbezeitGrenzen`, `stvgBedingungenBehandlung`, `stvgWiderrufOderKrisenintervention`

namespace AustrianLawLean.StVG.UnterbringungAbsehen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)

/-- Die §§ 157a ff gelten seit 1. März 2023. -/
def massnahmenNovelle : Datum := ⟨2023, 3, 1⟩

/-- Ergebnis nur ab dem 1. März 2023; davor ‚nicht geregelt‘. -/
def seit2023 (tag : Datum) (f : Folge) : Folge := if Datum.lt tag massnahmenNovelle then .nichtGeregelt else f

/-! ## § 157 Abs 2 -/

/-- § 157 Abs 2 Satz 1: Drei Jahre nach Vollstreckbarkeit noch nicht eingeleitet, darf die Maßnahme nur vollzogen werden, wenn die Gefährlichkeit festgestellt noch besteht.
    Am Jahrestag selbst offen (Zählung).
@key p157/abs2/satz1 -/
def vollzugNachDreiJahren (vollstreckbar tag : Datum) (eingeleitet : Bool) (gefaehrlichkeitBestehtFestgestellt : Wertung) : Folge :=
  if eingeleitet then .nichtGeregelt
  else if Datum.lt tag (vollstreckbar.plusJahre 3) then .nichtGeregelt
  else if Datum.lt (vollstreckbar.plusJahre 3) tag then Folge.nurWenn gefaehrlichkeitBestehtFestgestellt
  else .offen

/-- § 157 Abs 2 Satz 2: Die Entscheidung, dass die Gefährlichkeit nicht mehr besteht, steht einer bedingten Entlassung gleich.
@key p157/abs2/satz2 -/
def gleichBedingterEntlassung (entscheidungKeineGefaehrlichkeit : Bool) : Folge := Folge.angeordnet (Wertung.ofBool entscheidungKeineGefaehrlichkeit)

/-! ## § 157a -/

/-- § 157a Abs 1 Satz 1 und 3: Vorläufig ist abzusehen, wenn außerhalb eines Zentrums behandelt und betreut werden kann und der Gefahr so begegnet wird; wer auch zu Strafe
    verurteilt ist, nur bei bedingter Nachsicht der Strafe.
@key p157a/abs1/satz1
@key p157a/abs1/satz3 -/
def vorlaeufigAbsehen (tag : Datum) (auchZuStrafeVerurteilt strafeBedingtNachgesehen : Bool) (ambulantBehandelbar gefahrSoBegegnet : Wertung) : Folge :=
  seit2023 tag (
    if auchZuStrafeVerurteilt && !strafeBedingtNachgesehen then .ausgeschlossen
    else Folge.angeordnet (Wertung.und ambulantBehandelbar gefahrSoBegegnet))

/-- Die Organe, die über die Fragen nach §§ 157a und 157j entscheiden. -/
inductive Organ where
  | erkennendesGericht
  | vorsitzenderDesErkennendenGerichts
  deriving DecidableEq, Repr

/-- § 157a Abs 2: Über das vorläufige Absehen entscheidet das erkennende Gericht (§ 434g StPO).
@key p157a/abs2 -/
def entscheidetUeberAbsehen (tag : Datum) : Option Organ := if Datum.lt tag massnahmenNovelle then none else some .erkennendesGericht

/-- § 157a Abs 3 und § 157b Abs 1: Wird abgesehen, hat das Gericht Bedingungen festzusetzen, die zur Abwendung der Gefahr notwendig oder zweckmäßig sind, und die
    erforderlichen Anordnungen zu treffen.
@key p157a/abs3
@key p157b/abs1 -/
def bedingungenFestsetzen (tag : Datum) (abgesehen : Bool) (notwendigOderZweckmaessig : Wertung) : Folge :=
  seit2023 tag (Folge.angeordnet (Wertung.und (Wertung.ofBool abgesehen) notwendigOderZweckmaessig))

/-- § 157a Abs 4 Satz 1: Die Probezeit beträgt ein bis fünf Jahre (in Monaten).
@key p157a/abs4/satz1 -/
def probezeitZulaessig (tag : Datum) (monate : Nat) : Folge :=
  seit2023 tag (Folge.nurWenn (Wertung.ofBool (decide (12 ≤ monate ∧ monate ≤ 60))))

/-- § 157a Abs 5 Satz 1: Verlängerung um höchstens drei Jahre, nur in den letzten sechs Monaten vor Ablauf und wenn es aus zwingenden Gründen der Erprobung bedarf.
@key p157a/abs5/satz1
@key p157a/abs5/satz2 -/
def verlaengerungZulaessig (tag : Datum) (probezeitEnde : Datum) (monate : Nat) (zwingendeGruende : Wertung) : Folge :=
  seit2023 tag (
    Folge.wenn (Wertung.und (Wertung.ofBool (decide (monate ≤ 36) && Datum.le tag probezeitEnde && Datum.le probezeitEnde (tag.plusMonate 6))) zwingendeGruende))

/-- § 157a Abs 6: Mit Ablauf der Probezeit ist endgültig abgesehen, wenn nicht innerhalb der (verlängerten) Probezeit widerrufen und der Vollzug angeordnet wurde.
@key p157a/abs6 -/
def endgueltigAbgesehen (tag probezeitEnde : Datum) (widerruf : Option Datum) : Folge :=
  let innerhalb := match widerruf with
    | some w => Datum.le w probezeitEnde
    | none => false
  seit2023 tag (Folge.wenn (Wertung.ofBool (Datum.lt probezeitEnde tag && !innerhalb)))

/-! ## § 157b Abs 2 und 3 -/

/-- § 157b Abs 2: Bewährungshilfe ist anzuordnen, soweit sie nicht aus besonderen Gründen entbehrlich ist.
@key p157b/abs2 -/
def bewaehrungshilfeAnordnen (tag : Datum) (abgesehen : Bool) (ausBesonderenGruendenEntbehrlich : Wertung) : Folge :=
  seit2023 tag (Folge.angeordnet (Wertung.und (Wertung.ofBool abgesehen) (Wertung.nicht ausBesonderenGruendenEntbehrlich)))

/-- § 157b Abs 3 Satz 1: Bedingungen und Bewährungshilfe gelten für den bestimmten Zeitraum, höchstens bis zum Ende der Probezeit, soweit nicht vorher aufgehoben oder
    gegenstandslos.
@key p157b/abs3/satz1 -/
def bedingungGilt (tag bestimmtBis probezeitEnde : Datum) (aufgehobenOderGegenstandslos : Bool) : Folge :=
  seit2023 tag (Folge.wenn (Wertung.ofBool (Datum.le tag bestimmtBis && Datum.le tag probezeitEnde && !aufgehobenOderGegenstandslos)))

/-- Von wem oder auf wessen Antrag Bedingungen geändert werden. -/
inductive Anstoss where
  | vonAmtsWegen
  | antragDesBetroffenen
  | antragDerStaatsanwaltschaft
  | antragDritter
  deriving DecidableEq, Repr

/-- § 157b Abs 3 Satz 2: Änderung oder Aufhebung von Amts wegen oder auf Antrag des Betroffenen oder der Staatsanwaltschaft, jederzeit.
@key p157b/abs3/satz2 -/
def aenderungAnstossbar (tag : Datum) (a : Anstoss) : Folge :=
  seit2023 tag (if a == .antragDritter then .nichtGeregelt else .besteht)

/-- § 157b Abs 3 Satz 3: Bedingungen sind zu ändern, wenn es zur Abwehr einer Straftat mit schweren Folgen erforderlich ist.
@key p157b/abs3/satz3 -/
def bedingungAendern (tag : Datum) (zurAbwehrSchwererFolgenErforderlich : Wertung) : Folge :=
  seit2023 tag (Folge.angeordnet zurAbwehrSchwererFolgenErforderlich)

/-- § 157b Abs 3 Satz 3: Bedingungen sind aufzuheben, wenn sie entbehrlich werden.
@key p157b/abs3/satz3 -/
def bedingungAufheben (tag : Datum) (entbehrlich : Wertung) : Folge := seit2023 tag (Folge.angeordnet entbehrlich)

/-! ## § 157c: Bedingungen -/

/-- § 157c Abs 1: Bedingungen kommen in Betracht, wenn ihre Einhaltung geeignet erscheint, weitere Straftaten abzuhalten; unzumutbare Eingriffe in Persönlichkeitsrechte oder
    Lebensführung sind unzulässig.
@key p157c/abs1/satz1
@key p157c/abs1/satz2 -/
def bedingungZulaessig (tag : Datum) (geeignet unzumutbarerEingriff : Wertung) : Folge :=
  seit2023 tag (match unzumutbarerEingriff with
    | .ja => .ausgeschlossen
    | u => Folge.angeordnet (Wertung.und geeignet (Wertung.nicht u)))

/-- Die in § 157c Abs 2 und 3 und in § 157d genannten Aufträge. -/
inductive Auftrag where
  | wohnen
  | ambulanteBetreuungOderTagesstruktur
  | orteOderUmgangMeiden
  | abstinenz
  | berufErlernenOderAusueben
  | wechselAnzeigen
  | sichMelden
  | behandlung
  | operativerEingriff
  deriving DecidableEq, Repr

/-- § 157c Abs 2: Die beispielhaft genannten Aufträge (Z 1 bis 7). Andere sind nicht ausgeschlossen (‚insbesondere‘).
@key p157c/abs2/satz1
@key p157c/abs2/z1
@key p157c/abs2/z2
@key p157c/abs2/z3
@key p157c/abs2/z4
@key p157c/abs2/z5
@key p157c/abs2/z6
@key p157c/abs2/z7 -/
def imKatalog (tag : Datum) (a : Auftrag) : Folge :=
  seit2023 tag (match a with
    | .behandlung | .operativerEingriff => .nichtGeregelt
    | _ => .besteht)

/-- Eine Wertung je Fall durchrechnen: Bei ‚offen‘ gilt das gemeinsame Ergebnis beider Fälle, wenn es eines gibt, sonst ‚offen‘. -/
def jeWertung (w : Wertung) (f : Bool → Folge) : Folge :=
  match w with
  | .ja => f true
  | .nein => f false
  | .offen => if f true == f false then f true else .offen

/-- § 157c Abs 3 und 4: Behandlung als Bedingung. Operative Eingriffe nie. Behandlungen nur ‚unter den Voraussetzungen des Abs. 1‘: ungeeignet ist ausgeschlossen.
    Entscheidungsfähige nur mit Einwilligung; bei nicht Entscheidungsfähigen mit Zustimmung des gesetzlichen Vertreters, bei schwerer oder nachhaltiger Beeinträchtigung
    schriftlich. Ob die Schriftform auch für Entscheidungsfähige gilt, ist offen. Entscheidungsfähigkeit und Schwere sind Wertungen.
@key p157c/abs3/satz1
@key p157c/abs3/satz2
@key p157c/abs4/satz1
@key p157c/abs4/satz2 -/
def behandlungAuftragen (tag : Datum) (a : Auftrag) (entscheidungsfaehig : Wertung) (einwilligung vertreterZustimmung vertreterSchriftlich : Bool)
    (schwereBeeintraechtigung geeignet unzumutbar : Wertung) : Folge :=
  let grund := match geeignet with
    | .nein => Folge.ausgeschlossen
    | _ => bedingungZulaessig tag geeignet unzumutbar
  if Datum.lt tag massnahmenNovelle then .nichtGeregelt
  else if a == .operativerEingriff then .ausgeschlossen
  else if a != .behandlung then .nichtGeregelt
  else jeWertung entscheidungsfaehig fun faehig => jeWertung schwereBeeintraechtigung fun schwer =>
    if faehig then
      if !einwilligung then .ausgeschlossen
      else if schwer && !vertreterSchriftlich && grund == .besteht then .offen
      else grund
    else if !vertreterZustimmung then .ausgeschlossen
    else if schwer && !vertreterSchriftlich then .ausgeschlossen
    else grund

/-- § 157c Abs 5: Behandelnde Personen und Einrichtungen verständigen das Gericht, soweit Grund zur Annahme besteht, dass sich der Gesundheitszustand relevant verschlechtert,
    die Bedingung nicht eingehalten wird oder nicht ausreicht, und dadurch die konkrete Gefahr einer Tat mit schweren Folgen besteht.
@key p157c/abs5 -/
def gerichtVerstaendigen (tag : Datum) (verschlechterung nichtEingehalten nichtAusreichend konkreteGefahr : Wertung) : Folge :=
  seit2023 tag (match Wertung.oder verschlechterung (Wertung.oder nichtEingehalten nichtAusreichend), konkreteGefahr with
    | .nein, _ => .nichtGeregelt
    | .ja, .ja => .besteht
    | .ja, .nein => .offen
    | _, _ => .offen)

/-- § 157c Abs 6: Während der Probezeit Anordnungen nachträglich erteilen, ändern oder aufheben, soweit geboten.
@key p157c/abs6 -/
def nachtraeglicheAnordnung (tag : Datum) (inDerProbezeit : Bool) (geboten : Wertung) : Folge :=
  seit2023 tag (Folge.angeordnet (Wertung.und (Wertung.ofBool inDerProbezeit) geboten))

/-! ## § 157d: Kosten -/

/-- § 157d: Bei den genannten Aufträgen gilt § 179a sinngemäß (Kostenregel dort).
@key p157d/t1 -/
def kostenNachP179a (tag : Datum) (a : Auftrag) (wohnenInEinrichtungOderHeim : Bool) : Folge :=
  seit2023 tag (match a with
    | .behandlung | .ambulanteBetreuungOderTagesstruktur => .besteht
    | .wohnen => if wohnenInEinrichtungOderHeim then .besteht else .nichtGeregelt
    | _ => .nichtGeregelt)

/-! ## § 157e: Bewährungshilfe -/

/-- § 157e Abs 1 Satz 1: Bei angeordneter Bewährungshilfe ist ein Bewährungshelfer zu bestellen und dem Gericht bekanntzugeben.
@key p157e/abs1/satz1 -/
def bewaehrungshelferBestellen (tag : Datum) (angeordnet : Bool) : Folge := seit2023 tag (Folge.angeordnet (Wertung.ofBool angeordnet))

/-- § 157e Abs 2: Wann hat der Bewährungshelfer zu berichten? Wenn das Gericht es verlangt, soweit es erforderlich oder zweckmäßig ist, wenn Anlass zur Aufhebung besteht,
    bei Beendigung und jedenfalls sechs Monate nach Anordnung; dieser Sechsmonatsbericht besteht ab dem Tag sechs Monate nach der Anordnung, solange er noch aussteht.
@key p157e/abs2/satz1
@key p157e/abs2/z1
@key p157e/abs2/z2
@key p157e/abs2/z3
@key p157e/abs2/z4 -/
def berichtPflicht (tag : Datum) (gerichtVerlangt aufhebungsanlass beendigung : Bool) (zweckmaessig : Wertung) (angeordnet : Datum) (sechsMonatsberichtAussteht : Bool) : Folge :=
  seit2023 tag (Folge.angeordnet (Wertung.oder (Wertung.ofBool (gerichtVerlangt || aufhebungsanlass || beendigung
    || (sechsMonatsberichtAussteht && Datum.le (angeordnet.plusMonate 6) tag))) zweckmaessig))

/-- § 157e Abs 3: Sind Umstände nach § 157c Abs 5 erkennbar, hat auch der Bewährungshelfer das Gericht zu verständigen.
@key p157e/abs3 -/
def bewaehrungshelferVerstaendigt (tag : Datum) (verschlechterung nichtEingehalten nichtAusreichend konkreteGefahr : Wertung) : Folge :=
  gerichtVerstaendigen tag verschlechterung nichtEingehalten nichtAusreichend konkreteGefahr

/-! ## § 157f: Widerruf -/

/-- § 157f mit § 157g Abs 1: Widerruf, wenn die Bedingungen erheblich nicht eingehalten werden oder unzureichend sind und auch eine Änderung nicht genügt; kann die
    Krisenintervention den Zustand so weit bessern, tritt sie an die Stelle des Widerrufs. Lesart: ‚Anstelle eines Widerrufs‘ schließt den Widerruf dann aus. Ist offen, ob
    die Widerrufsgründe vorliegen, bleibt es offen.
@key p157f/t1 -/
def widerrufPflicht (tag : Datum) (erheblichNichtEingehalten unzureichend durchAenderungErreichbar kriseninterventionMoeglich : Wertung) : Folge :=
  let grund := Wertung.und (Wertung.oder erheblichNichtEingehalten unzureichend) (Wertung.nicht durchAenderungErreichbar)
  seit2023 tag (match grund, kriseninterventionMoeglich with
    | .ja, .ja => .ausgeschlossen
    | .offen, .ja => .offen
    | g, k => Folge.angeordnet (Wertung.und g (Wertung.nicht k)))

/-! ## Grenzfälle -/

/-- § 157 Abs 2: drei Jahre ab Vollstreckbarkeit am 1. Juni 2020. -/
theorem stvgDreiJahresGrenze :
    vollzugNachDreiJahren ⟨2020, 6, 1⟩ ⟨2023, 5, 31⟩ false .nein = .nichtGeregelt ∧ vollzugNachDreiJahren ⟨2020, 6, 1⟩ ⟨2023, 6, 1⟩ false .nein = .offen
      ∧ vollzugNachDreiJahren ⟨2020, 6, 1⟩ ⟨2023, 6, 2⟩ false .nein = .ausgeschlossen ∧ vollzugNachDreiJahren ⟨2020, 6, 1⟩ ⟨2023, 6, 2⟩ false .ja = .nichtAusgeschlossen
      ∧ vollzugNachDreiJahren ⟨2020, 6, 1⟩ ⟨2024, 1, 1⟩ true .nein = .nichtGeregelt
      ∧ gleichBedingterEntlassung true = .besteht ∧ gleichBedingterEntlassung false = .nichtGeregelt := by decide

/-- § 157a Abs 1 und 2: bedingte Nachsicht der Strafe, Stichtag 1. März 2023. -/
theorem stvgAbsehenStrafeNurBedingt :
    vorlaeufigAbsehen ⟨2026, 12, 23⟩ false false .ja .ja = .besteht ∧ vorlaeufigAbsehen ⟨2026, 12, 23⟩ true true .ja .ja = .besteht
      ∧ vorlaeufigAbsehen ⟨2026, 12, 23⟩ true false .ja .ja = .ausgeschlossen ∧ vorlaeufigAbsehen ⟨2026, 12, 23⟩ false false .nein .ja = .nichtGeregelt
      ∧ vorlaeufigAbsehen ⟨2026, 12, 23⟩ false false .ja .nein = .nichtGeregelt ∧ vorlaeufigAbsehen ⟨2026, 12, 23⟩ false false .offen .ja = .offen
      ∧ vorlaeufigAbsehen ⟨2023, 3, 1⟩ false false .ja .ja = .besteht ∧ vorlaeufigAbsehen ⟨2023, 2, 28⟩ false false .ja .ja = .nichtGeregelt
      ∧ entscheidetUeberAbsehen ⟨2023, 3, 1⟩ = some .erkennendesGericht ∧ entscheidetUeberAbsehen ⟨2023, 2, 28⟩ = none
      ∧ bedingungenFestsetzen ⟨2026, 12, 23⟩ true .ja = .besteht ∧ bedingungenFestsetzen ⟨2026, 12, 23⟩ false .ja = .nichtGeregelt := by decide

/-- § 157a Abs 4 bis 6: Probezeit ein bis fünf Jahre, Verlängerung in den letzten sechs Monaten um höchstens drei Jahre, endgültiges Absehen. -/
theorem stvgProbezeitGrenzen :
    probezeitZulaessig ⟨2026, 12, 23⟩ 11 = .ausgeschlossen ∧ probezeitZulaessig ⟨2026, 12, 23⟩ 12 = .nichtAusgeschlossen
      ∧ probezeitZulaessig ⟨2026, 12, 23⟩ 60 = .nichtAusgeschlossen ∧ probezeitZulaessig ⟨2026, 12, 23⟩ 61 = .ausgeschlossen
      ∧ verlaengerungZulaessig ⟨2026, 7, 1⟩ ⟨2027, 1, 1⟩ 36 .ja = .besteht ∧ verlaengerungZulaessig ⟨2026, 7, 1⟩ ⟨2027, 1, 1⟩ 37 .ja = .ausgeschlossen
      ∧ verlaengerungZulaessig ⟨2026, 6, 30⟩ ⟨2027, 1, 1⟩ 12 .ja = .ausgeschlossen ∧ verlaengerungZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 12 .ja = .besteht
      ∧ verlaengerungZulaessig ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ 12 .ja = .ausgeschlossen ∧ verlaengerungZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ 12 .nein = .ausgeschlossen
      ∧ endgueltigAbgesehen ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ none = .ausgeschlossen ∧ endgueltigAbgesehen ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ none = .besteht
      ∧ endgueltigAbgesehen ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ (some ⟨2027, 1, 1⟩) = .ausgeschlossen
      ∧ endgueltigAbgesehen ⟨2027, 1, 3⟩ ⟨2027, 1, 1⟩ (some ⟨2027, 1, 2⟩) = .besteht := by decide

/-- § 157b Abs 2 und 3. -/
theorem stvgBewaehrungshilfeUndAenderung :
    bewaehrungshilfeAnordnen ⟨2026, 12, 23⟩ true .nein = .besteht ∧ bewaehrungshilfeAnordnen ⟨2026, 12, 23⟩ true .ja = .nichtGeregelt
      ∧ bewaehrungshilfeAnordnen ⟨2026, 12, 23⟩ false .nein = .nichtGeregelt
      ∧ bedingungGilt ⟨2026, 12, 23⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ false = .besteht ∧ bedingungGilt ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ false = .ausgeschlossen
      ∧ bedingungGilt ⟨2026, 12, 23⟩ ⟨2029, 1, 1⟩ ⟨2026, 12, 1⟩ false = .ausgeschlossen ∧ bedingungGilt ⟨2026, 12, 23⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ true = .ausgeschlossen
      ∧ aenderungAnstossbar ⟨2026, 12, 23⟩ .vonAmtsWegen = .besteht ∧ aenderungAnstossbar ⟨2026, 12, 23⟩ .antragDesBetroffenen = .besteht
      ∧ aenderungAnstossbar ⟨2026, 12, 23⟩ .antragDerStaatsanwaltschaft = .besteht ∧ aenderungAnstossbar ⟨2026, 12, 23⟩ .antragDritter = .nichtGeregelt
      ∧ bedingungAendern ⟨2026, 12, 23⟩ .ja = .besteht ∧ bedingungAendern ⟨2026, 12, 23⟩ .nein = .nichtGeregelt
      ∧ bedingungAufheben ⟨2026, 12, 23⟩ .ja = .besteht ∧ bedingungAufheben ⟨2023, 2, 28⟩ .ja = .nichtGeregelt := by decide

/-- § 157c Abs 1, 2, 5 und 6 und § 157d. -/
theorem stvgBedingungenKatalog :
    bedingungZulaessig ⟨2026, 12, 23⟩ .ja .nein = .besteht ∧ bedingungZulaessig ⟨2026, 12, 23⟩ .ja .ja = .ausgeschlossen
      ∧ bedingungZulaessig ⟨2026, 12, 23⟩ .nein .nein = .nichtGeregelt ∧ bedingungZulaessig ⟨2026, 12, 23⟩ .ja .offen = .offen
      ∧ imKatalog ⟨2026, 12, 23⟩ .wohnen = .besteht ∧ imKatalog ⟨2026, 12, 23⟩ .abstinenz = .besteht ∧ imKatalog ⟨2026, 12, 23⟩ .behandlung = .nichtGeregelt
      ∧ imKatalog ⟨2026, 12, 23⟩ .operativerEingriff = .nichtGeregelt ∧ imKatalog ⟨2023, 2, 28⟩ .wohnen = .nichtGeregelt
      ∧ gerichtVerstaendigen ⟨2026, 12, 23⟩ .ja .nein .nein .ja = .besteht ∧ gerichtVerstaendigen ⟨2026, 12, 23⟩ .nein .ja .nein .ja = .besteht
      ∧ gerichtVerstaendigen ⟨2026, 12, 23⟩ .nein .nein .ja .ja = .besteht ∧ gerichtVerstaendigen ⟨2026, 12, 23⟩ .nein .nein .nein .ja = .nichtGeregelt
      ∧ gerichtVerstaendigen ⟨2026, 12, 23⟩ .ja .nein .nein .nein = .offen ∧ gerichtVerstaendigen ⟨2026, 12, 23⟩ .offen .nein .nein .ja = .offen
      ∧ nachtraeglicheAnordnung ⟨2026, 12, 23⟩ true .ja = .besteht ∧ nachtraeglicheAnordnung ⟨2026, 12, 23⟩ false .ja = .nichtGeregelt
      ∧ kostenNachP179a ⟨2026, 12, 23⟩ .behandlung false = .besteht ∧ kostenNachP179a ⟨2026, 12, 23⟩ .ambulanteBetreuungOderTagesstruktur false = .besteht
      ∧ kostenNachP179a ⟨2026, 12, 23⟩ .wohnen true = .besteht ∧ kostenNachP179a ⟨2026, 12, 23⟩ .wohnen false = .nichtGeregelt
      ∧ kostenNachP179a ⟨2026, 12, 23⟩ .abstinenz true = .nichtGeregelt := by decide

/-- § 157c Abs 3 und 4: Einwilligung, Vertreter, Schriftform, Operationsverbot. -/
theorem stvgBedingungenBehandlung :
    behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false false .nein .ja .nein = .besteht
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja false true true .nein .ja .nein = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false false .ja .ja .nein = .offen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false true .ja .ja .nein = .besteht
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .nein false true false .nein .ja .nein = .besteht
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .nein true false true .nein .ja .nein = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .nein false true false .ja .ja .nein = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .nein false true true .ja .ja .nein = .besteht
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false false .nein .nein .nein = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false false .nein .ja .ja = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .operativerEingriff .ja true true true .nein .ja .nein = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .wohnen .ja true true true .nein .ja .nein = .nichtGeregelt
      ∧ behandlungAuftragen ⟨2023, 2, 28⟩ .behandlung .ja true true true .nein .ja .nein = .nichtGeregelt := by decide

/-- § 157e und § 157f. -/
theorem stvgWiderrufOderKrisenintervention :
    bewaehrungshelferBestellen ⟨2026, 12, 23⟩ true = .besteht ∧ bewaehrungshelferBestellen ⟨2026, 12, 23⟩ false = .nichtGeregelt
      ∧ berichtPflicht ⟨2026, 3, 1⟩ false false false .nein ⟨2025, 9, 1⟩ true = .besteht ∧ berichtPflicht ⟨2026, 2, 28⟩ false false false .nein ⟨2025, 9, 1⟩ true = .nichtGeregelt
      ∧ berichtPflicht ⟨2027, 3, 1⟩ false false false .nein ⟨2025, 9, 1⟩ false = .nichtGeregelt
      ∧ berichtPflicht ⟨2025, 10, 1⟩ true false false .nein ⟨2025, 9, 1⟩ false = .besteht ∧ berichtPflicht ⟨2025, 10, 1⟩ false true false .nein ⟨2025, 9, 1⟩ false = .besteht
      ∧ berichtPflicht ⟨2025, 10, 1⟩ false false true .nein ⟨2025, 9, 1⟩ false = .besteht ∧ berichtPflicht ⟨2025, 10, 1⟩ false false false .ja ⟨2025, 9, 1⟩ false = .besteht
      ∧ bewaehrungshelferVerstaendigt ⟨2026, 12, 23⟩ .ja .nein .nein .ja = .besteht
      ∧ widerrufPflicht ⟨2026, 12, 23⟩ .ja .nein .nein .nein = .besteht ∧ widerrufPflicht ⟨2026, 12, 23⟩ .nein .ja .nein .nein = .besteht
      ∧ widerrufPflicht ⟨2026, 12, 23⟩ .nein .nein .nein .nein = .nichtGeregelt ∧ widerrufPflicht ⟨2026, 12, 23⟩ .ja .ja .ja .nein = .nichtGeregelt
      ∧ widerrufPflicht ⟨2026, 12, 23⟩ .ja .nein .nein .ja = .ausgeschlossen ∧ widerrufPflicht ⟨2026, 12, 23⟩ .ja .nein .offen .nein = .offen
      ∧ widerrufPflicht ⟨2026, 12, 23⟩ .nein .nein .nein .ja = .nichtGeregelt ∧ widerrufPflicht ⟨2026, 12, 23⟩ .offen .nein .nein .ja = .offen
      ∧ widerrufPflicht ⟨2026, 12, 23⟩ .ja .nein .nein .offen = .offen ∧ widerrufPflicht ⟨2023, 2, 28⟩ .ja .nein .nein .nein = .nichtGeregelt := by decide

/-- § 157c Abs 3 und 4: Ungeeignet ist ausgeschlossen; offene Entscheidungsfähigkeit und Schwere reichen ein eindeutiges Nein durch. -/
theorem stvgBehandlungWertungen :
    behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false false .nein .nein .nein = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .offen false false false .nein .ja .nein = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .offen true true false .nein .ja .nein = .besteht
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .offen true false false .nein .ja .nein = .offen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false false .offen .ja .nein = .offen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false true .offen .ja .nein = .besteht
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja false false true .offen .ja .nein = .ausgeschlossen
      ∧ behandlungAuftragen ⟨2026, 12, 23⟩ .behandlung .ja true false false .nein .offen .nein = .offen := by decide

/-- Letzter Tag der Bedingung und erster Tag der Geltung. -/
theorem stvgBedingungGrenztage :
    bedingungGilt ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ false = .besteht
      ∧ bedingungGilt ⟨2028, 1, 1⟩ ⟨2029, 1, 1⟩ ⟨2028, 1, 1⟩ false = .besteht
      ∧ behandlungAuftragen ⟨2023, 3, 1⟩ .behandlung .ja true false false .nein .ja .nein = .besteht := by decide

end AustrianLawLean.StVG.UnterbringungAbsehen
