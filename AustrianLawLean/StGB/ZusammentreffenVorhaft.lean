import AustrianLawLean.StGB.Strafbemessung
import AustrianLawLean.StGB.Ersatzfreiheitsstrafe

/-!
# Strafgesetzbuch — Zusammentreffen strafbarer Handlungen (§ 28) und Anrechnung der Vorhaft (§ 38)

Wer mehrere strafbare Handlungen begangen hat, über die gleichzeitig geurteilt wird, bekommt in der Regel eine einzige Strafe nach
dem strengsten Gesetz. Die Zeit in Verwahrungs- oder Untersuchungshaft wird auf die Strafe angerechnet. Das Modul rechnet beides.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 28
(`NOR12029570`), § 38 (`NOR12029580`), beide in Kraft seit 1. Jänner 1975. Die Funktionen prüfen keinen Stichtag; sie geben die am 25. Dezember
2026 gelesene Fassung wieder.

Zitate:
* **§ 28 Abs 1 Satz 2 StGB:** „Diese Strafe ist nach dem Gesetz zu bestimmen, das die höchste Strafe androht.“
* **§ 28 Abs 1 Satz 3 StGB:** „Von der außerordentlichen Strafmilderung abgesehen, darf jedoch keine geringere Strafe als die höchste der in den zusammentreffenden Gesetzen vorgesehenen Mindeststrafen verhängt werden.“
* **§ 28 Abs 2 Satz 1 StGB:** „Ist in einem der zusammentreffenden Gesetze Freiheitsstrafe, in einem anderen Geldstrafe oder sind auch nur in einem von ihnen Freiheits- und Geldstrafen nebeneinander angedroht, so ist, wenn beide Strafen zwingend vorgeschrieben sind, auf eine Freiheitsstrafe und auf eine Geldstrafe zu erkennen.“
* **§ 28 Abs 3 StGB:** „Wäre nach Abs. 2 auf eine Freiheitsstrafe und auf eine Geldstrafe zu erkennen, so ist, wenn statt der Freiheitsstrafe eine Geldstrafe zu verhängen ist (§ 37), gemäß Abs. 1 nur auf eine Geldstrafe zu erkennen.“
* **§ 28 Abs 4 StGB:** „Vorbeugende Maßnahmen sind anzuordnen, wenn die Voraussetzungen hiefür auf Grund einer oder mehrerer der mit Strafe bedrohten Handlungen, über die gleichzeitig geurteilt wird, gegeben sind.“
* **§ 38 Abs 1 StGB:** „Die verwaltungsbehördliche und die gerichtliche Verwahrungshaft und die Untersuchungshaft sind auf Freiheitsstrafen und Geldstrafen anzurechnen, wenn der Täter die Haft“ … „erlitten hat, und zwar in beiden Fällen nur soweit die Haft nicht bereits auf eine andere Strafe angerechnet oder der Verhaftete dafür entschädigt worden ist.“
* **§ 38 Abs 1 Z 2 StGB:** „sonst nach der Begehung dieser Tat wegen des Verdachtes einer mit Strafe bedrohten Handlung“
* **§ 38 Abs 2 StGB:** „Für die Anrechnung der Vorhaft auf eine Geldstrafe ist die Ersatzfreiheitsstrafe maßgebend.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 25. Dezember 2026: ‚StGB § 28‘ 368 Treffer (die ersten zehn gelesen; sie betreffen vor allem die Zählung der
strafbaren Handlungen, etwa die tatbestandliche Handlungseinheit, und nicht die hier gerechnete Strafbestimmung), ‚StGB § 38‘ 79
Treffer (die ersten zehn gelesen). Nicht abgefragt: VwGH, VfGH.

* **OGH RS0090840** (`ECLI:AT:OGH0002:1979:RS0090840`, 10Os153/79): Ist ein Delikt nur mit Freiheitsstrafe bedroht und das andere
  »zwar ebenfalls eine Freiheitsstrafdrohung (im gleichen Ausmaß) enthält, wobei aber wahlweise auch eine (primär zu verhängende) Geldstrafe angedroht ist«,
  so ist die ausschließlich auf Freiheitsstrafe lautende Drohung anzuwenden (Entscheidungstext gelesen; Lesart in `strafart`)
* **OGH RS0091546** (`ECLI:AT:OGH0002:1980:RS0091546`, 10Os156/79): »Voraussetzung für die Anrechenbarkeit einer Vorhaft ist, daß diese wegen einer mit gerichtlicher Strafe bedrohten Handlung verhängt wurde« (Feld `verdachtGerichtlichStrafbar`; eine Haft aus Anlass eines Verwaltungsdelikts zählt nicht)
* **OGH RS0108399** (`ECLI:AT:OGH0002:1997:RS0108399`): »Unabdingbare Voraussetzung der Vorhaftanrechnung ist jedenfalls, daß die Verfahren (zumindest in Ansehung eines Teiles der hievon erfaßten Straftaten) zu irgendeinem Zeitpunkt gemäß § 56 StPO hätten vereinigt werden können.« (Lesart der Rechtsprechung in `vorhaftAnrechnung`)
* **OGH RS0126722** (`ECLI:AT:OGH0002:2011:RS0126722`): »Obwohl die Verbindung eines Ermittlungsverfahrens mit einem Hauptverfahren nicht in Frage kommt, ist dennoch in einem Hauptverfahren die Vorhaft aus einem im Ermittlungsstadium verbliebenen Verfahrens anzurechnen, wenn die Straftaten nach dem Zeitpunkt ihrer Begehung gemeinsam hätten abgeurteilt werden können.« (Verbindbarkeit genügt auch bei einem Ermittlungsverfahren)
* **OGH RS0120165** (`ECLI:AT:OGH0002:2005:RS0120165`): »Eine Schubhaft wird hingegen wegen der im Fremdengesetz genannten Zwecke verhängt und darf nicht angerechnet werden, auch wenn die Haftnahme aus Anlass der verfahrensgegenständlichen (gerichtlich strafbaren) Handlung erfolgt ist.« (`Haftart`: andere Haft)
* **OGH RS0117748** (`ECLI:AT:OGH0002:2003:RS0117748`): »Die in Auslieferungshaft verbrachte Zeit ist zwar auf eine allfällige Strafe anzurechnen (§ 38 StGB), für die Dauer der (zulässigen) Untersuchungshaft aber ohne Relevanz.« (nicht gerechnet: der Wortlaut nennt die Auslieferungshaft nicht, die Einordnung als Verwahrungshaft ist Eingabe)

## Spannungen

### § 38 Abs 1 Z 2: Vorhaft vor der Tat und Verbindbarkeit

**Art:** Ergänzung

**Wortlaut:** § 38 Abs 1 Z 2 StGB: „sonst nach der Begehung dieser Tat wegen des Verdachtes einer mit Strafe bedrohten Handlung“ (`NOR12029580`)

**Rechtsprechung:** OGH RS0108399 rechnet auch Vorhaften an, die vor der Tat lagen, wenn das andere Verfahren nach der Tat noch anhängig war, und verlangt, dass die Verfahren nach § 56 StPO (in der damaligen Fassung) hätten vereinigt werden können.

**Modell:** beide Lesarten sind Eingabe (`vorhaftAnrechnung`, `vorhaft38_beispiele`); das Modul entscheidet nicht.

### § 28 Abs 2: Freiheitsstrafe allein neben wahlweiser Geldstrafe

**Art:** Einschränkung

**Wortlaut:** § 28 Abs 2 Satz 1 StGB: „Ist in einem der zusammentreffenden Gesetze Freiheitsstrafe, in einem anderen Geldstrafe oder sind auch nur in einem von ihnen Freiheits- und Geldstrafen nebeneinander angedroht“ (`NOR12029570`)

**Rechtsprechung:** OGH RS0090840 (10Os153/79) wendet allein die Drohung an, die nur Freiheitsstrafe kennt, wenn die andere im gleichen Ausmaß Freiheitsstrafe und wahlweise Geldstrafe androht.

**Modell:** beide Lesarten sind Eingabe (`strafart`, `gleiche_hoechststrafe_wahlweise_geld`); nach dem Wortlaut bleibt es bei der zwingenden Strafe samt möglicher zweiter.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Zwei bloß wahlweise Drohungen (§ 28 Abs 2).** Drohen alle Gesetze nur ‚oder‘-Strafen an (Freiheitsstrafe oder Geldstrafe), ist
  weder Freiheits- noch Geldstrafe zwingend. Ob dann Satz 2 jede der beiden erlaubt oder das Gericht wie bei einem Gesetz wählt, sagt
  der Wortlaut nicht eindeutig; `strafart` gibt `offen`.

## Befunde

* **Nach dem Wortlaut eine einzige Strafe nur bei gleichartigen Drohungen (`nur_gleichartige_eine_strafe`).** Sehen alle Gesetze nur
  Freiheitsstrafen oder alle nur Geldstrafen vor, gibt es genau eine Strafe; bei gemischten zwingenden Drohungen gibt es beide
  nebeneinander. Die Rechtsprechung gibt bei gleich hoher Freiheitsstrafe und bloß wahlweiser Geldstrafe nur eine Freiheitsstrafe
  (`gleiche_hoechststrafe_wahlweise_geld`).
* **Die höchste Obergrenze und die höchste Untergrenze können aus verschiedenen Gesetzen kommen (`rahmen_aus_zwei_gesetzen`).**
  Satz 2 und Satz 3 wählen getrennt.
* **§ 37 nimmt die Freiheitsstrafe heraus (`ersatz_37_nur_geld`).** Abs 3 führt dann zu einer einzigen Geldstrafe; bleibt offen, ob
  § 37 greift, bleibt auch die Strafart offen.
* **Bei ungerader Zahl von Tagessätzen hängt die Anrechnung von der Lesart der Ersatzfreiheitsstrafe ab (`ungerade_tagessaetze`).**

* **Strafen anderer Art werden verhängt, wenn eines der Gesetze sie zwingend vorschreibt (`andere_art28_beispiele`).** Sonst können
  sie verhängt werden.

## Annahmen

* Der Liste der Drohungen liegt je strafbare Handlung ein Eintrag zugrunde, auch wenn dasselbe Gesetz mehrfach verletzt wurde.
* Die Haftzeit zählt in Tagen; dass bereits angerechnete und entschädigte Tage sich nicht überschneiden, ist Eingabe.
* Ein Tag Haft deckt auf der Geldstrafe die Tagessätze, für die er nach § 19 Abs 3 StGB als Ersatz stünde (zwei Tagessätze je Tag).
* Ob eine Haft eine Verwahrungshaft oder Untersuchungshaft ist, ist Eingabe.

## Nicht modelliert

* Ob mehrere Handlungen als eine oder mehrere strafbare Handlungen zählen (Konkurrenzlehre, Handlungseinheit).
* Die nach § 400 StPO zu treffende Anrechnung der Haft nach dem Urteil erster Instanz (siehe das Modul zur Vollstreckung des Strafurteils).
* Die außerordentliche Strafmilderung selbst (§ 41) und die Zumessung innerhalb des Rahmens.
* Die Ausnahmen und Nachbarn des § 28: das fortgesetzte Delikt (§ 29), die nachträgliche Verurteilung (§§ 31, 40) und die
  Anrechnung ausländischer Strafen (§ 66). Eine ausländische Vorhaft fällt unter § 38 und wird als Haft eingegeben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28, 38 StGB, OGH RS0108399, RS0126722, RS0120165, RS0090840, RS0091546 | `rahmen_aus_zwei_gesetzen`, `ersatz_37_nur_geld`, `vorhaft38_beispiele`

namespace AustrianLawLean.StGB.ZusammentreffenVorhaft

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StGB.Strafbemessung (Ergebnis37)
open AustrianLawLean.StGB.Ersatzfreiheitsstrafe (Rundung ersatzTage)

/-! ## § 28: Zusammentreffen -/

/-- Was ein zusammentreffendes Gesetz androht. -/
structure Drohung where
  /-- Höchste Freiheitsstrafe in Monaten; `none`: keine Freiheitsstrafe angedroht. -/
  freiheitBis : Option Nat
  /-- Lebenslange Freiheitsstrafe ist angedroht. -/
  lebenslang : Bool
  /-- Mindestfreiheitsstrafe in Monaten (0, wenn keine vorgesehen ist). -/
  freiheitAb : Nat
  /-- Die Freiheitsstrafe ist zwingend vorgeschrieben (nicht bloß wahlweise oder zulässig). -/
  freiheitZwingend : Bool
  /-- Höchstzahl der Tagessätze; `none`: keine Geldstrafe angedroht. -/
  geldBis : Option Nat
  /-- Die Geldstrafe ist zwingend vorgeschrieben. -/
  geldZwingend : Bool
  deriving DecidableEq, Repr

/-- Droht das Gesetz Freiheitsstrafe an? -/
def Drohung.freiheit (d : Drohung) : Bool := d.lebenslang || d.freiheitBis.isSome

/-- Droht das Gesetz Geldstrafe an? -/
def Drohung.geld (d : Drohung) : Bool := d.geldBis.isSome

/-- Welche Strafen verhängt werden. -/
inductive Strafart where
  | eineFreiheitsstrafe
  | eineGeldstrafe
  | freiheitsUndGeldstrafe
  /-- Abs 2 Satz 2: die zwingende Strafe ist zu verhängen, die nicht zwingende kann zusätzlich verhängt werden. -/
  | zwingendeUndKann
  | offen
  deriving DecidableEq, Repr

/-- Wortlaut oder Rechtsprechung, wo beide auseinandergehen (§ 28 Abs 2 und § 38 Abs 1 Z 2). -/
inductive Lesart where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-- Der Fall von RS0090840: mindestens eine Handlung ist nur mit Freiheitsstrafe bedroht, alle übrigen haben dieselbe
    Höchstfreiheitsstrafe, und wo auch Geldstrafe angedroht ist, ist keine der beiden zwingend (wahlweise). -/
def gleicheHoechststrafeMitWahlweiserGeld (handlungen : List Drohung) : Bool :=
  handlungen.all (·.freiheit) && handlungen.any (fun d => !d.geld) &&
    handlungen.all (fun d => !d.geld || (!d.freiheitZwingend && !d.geldZwingend)) &&
    handlungen.all (fun d => handlungen.all (fun e => d.lebenslang == e.lebenslang && d.freiheitBis == e.freiheitBis))

/-- § 28 Abs 1 Satz 1 und Abs 2: die Strafart. `handlungen` hat je strafbare Handlung einen Eintrag mit der Drohung ihres Gesetzes,
    auch wenn dasselbe Gesetz mehrfach verletzt wurde; `none`, wenn nicht mehrere strafbare Handlungen gleichzeitig abgeurteilt
    werden (§ 28 regelt den Fall dann nicht).
    @key 10002296/p28/abs1/satz1, 10002296/p28/abs2/satz1, 10002296/p28/abs2/satz2 -/
def strafart (l : Lesart) (handlungen : List Drohung) (gleichzeitig : Bool) : Option Strafart :=
  if !gleichzeitig || handlungen.length < 2 then none
  else if handlungen.all (fun d => d.freiheit && !d.geld) then some .eineFreiheitsstrafe
  else if handlungen.all (fun d => d.geld && !d.freiheit) then some .eineGeldstrafe
  else if l = .rechtsprechung && gleicheHoechststrafeMitWahlweiserGeld handlungen then some .eineFreiheitsstrafe
  else
    let fz := handlungen.any (fun d => d.freiheitZwingend)
    let gz := handlungen.any (fun d => d.geldZwingend)
    if fz && gz then some .freiheitsUndGeldstrafe
    else if fz || gz then some .zwingendeUndKann
    else some .offen

/-- § 28 Abs 2 Satz 4 und Abs 1 Satz 2: die höchste angedrohte Obergrenze der Freiheitsstrafe (`none`: lebenslang).
    @key 10002296/p28/abs1/satz2, 10002296/p28/abs2/satz4 -/
def hoechsteFreiheitsstrafe (gesetze : List Drohung) : Option Nat :=
  if gesetze.any (·.lebenslang) then none
  else some ((gesetze.filterMap (·.freiheitBis)).foldl max 0)

/-- § 28 Abs 1 Satz 2 mit Abs 2 Satz 4: die höchste angedrohte Zahl der Tagessätze. -/
def hoechsteGeldstrafe (gesetze : List Drohung) : Nat := (gesetze.filterMap (·.geldBis)).foldl max 0

/-- § 28 Abs 1 Satz 3: die Untergrenze; bei außerordentlicher Strafmilderung sagt Satz 3 nichts (`none`).
    @key 10002296/p28/abs1/satz3 -/
def untergrenze (gesetze : List Drohung) (ausserordentlicheMilderung : Bool) : Option Nat :=
  if ausserordentlicheMilderung then none else some ((gesetze.map (·.freiheitAb)).foldl max 0)

/-- Ist nach § 37 statt der Freiheitsstrafe eine Geldstrafe zu verhängen? Bloße Zulässigkeit entscheidet das noch nicht. -/
def ersatzNach37 : Ergebnis37 → Wertung
  | .geldstrafePflicht => .ja
  | .freiheitsstrafeNoetig => .nein
  | .nichtAnwendbar => .nein
  | .geldstrafeZulaessig => .offen
  | .offen => .offen

/-- § 28 Abs 3: Aus Freiheits- und Geldstrafe wird eine einzige Geldstrafe, wenn § 37 statt der Freiheitsstrafe eine Geldstrafe
    verlangt; sonst bleibt die Strafart.
    @key 10002296/p28/abs3 -/
def nachAbs3 (art : Strafart) (statt : Wertung) : Strafart :=
  if art = .freiheitsUndGeldstrafe then
    match statt with
    | .ja => .eineGeldstrafe
    | .nein => art
    | .offen => .offen
  else art

/-- Was mit den Strafen anderer Art geschieht, die neben einer Freiheits- oder Geldstrafe angedroht sind. -/
inductive AndereArt where
  | zuVerhaengen
  | kannVerhaengtWerden
  | nichtAngedroht
  deriving DecidableEq, Repr

/-- § 28 Abs 2 Satz 3 mit Satz 1 und 2: Für eine Strafe anderer Art gilt dasselbe. `angedroht` hat je Gesetz, das diese Strafe
    neben Freiheits- oder Geldstrafe androht, einen Eintrag (`true`: zwingend); schreibt eines sie zwingend vor, ist sie zu
    verhängen, sonst kann sie verhängt werden.
    @key 10002296/p28/abs2/satz3 -/
def strafeAndererArt (angedroht : List Bool) : AndereArt :=
  if angedroht.any id then .zuVerhaengen
  else if angedroht.isEmpty then .nichtAngedroht
  else .kannVerhaengtWerden

/-- **Befund (Strafen anderer Art):** Zwingend in einem Gesetz genügt; sonst kann verhängt werden. -/
theorem andere_art28_beispiele :
    strafeAndererArt [false, true] = .zuVerhaengen ∧ strafeAndererArt [true] = .zuVerhaengen ∧
    strafeAndererArt [false] = .kannVerhaengtWerden ∧ strafeAndererArt [] = .nichtAngedroht := by
  decide

/-- Ergebnis von § 28 Abs 4. -/
inductive Massnahme where
  | anzuordnen
  /-- Abs 4 verlangt keine Anordnung. -/
  | nichtAusAbs4
  | offen
  deriving DecidableEq, Repr

/-- § 28 Abs 4: vorbeugende Maßnahmen; `jeHandlung` sagt je Handlung, ob sie allein die Voraussetzungen trägt, `zusammen`, ob
    mehrere gemeinsam sie tragen.
    @key 10002296/p28/abs4 -/
def massnahme (jeHandlung : List Wertung) (zusammen : Wertung) : Massnahme :=
  match jeHandlung.foldl Wertung.oder zusammen with
  | .ja => .anzuordnen
  | .nein => .nichtAusAbs4
  | .offen => .offen

/-- Beispieldrohungen: Freiheitsstrafe von 12 bis 120 Monaten (zwingend) und Freiheitsstrafe bis zu 36 Monaten ab 24 Monaten. -/
def lang : Drohung := ⟨some 120, false, 12, true, none, false⟩
/-- Zweite Freiheitsstrafendrohung mit höherer Mindeststrafe. -/
def mindest : Drohung := ⟨some 60, false, 24, true, none, false⟩
/-- Nur Geldstrafe. -/
def nurGeld : Drohung := ⟨none, false, 0, false, some 360, true⟩
/-- Freiheitsstrafe oder Geldstrafe (keine zwingend). -/
def wahlweise : Drohung := ⟨some 6, false, 0, false, some 360, false⟩

/-- **Befund (getrennte Wahl):** Höchstrahmen aus dem einen, Untergrenze aus dem anderen Gesetz. -/
theorem rahmen_aus_zwei_gesetzen :
    hoechsteFreiheitsstrafe [lang, mindest] = some 120 ∧ untergrenze [lang, mindest] false = some 24 ∧
    untergrenze [lang, mindest] true = none ∧
    hoechsteFreiheitsstrafe [lang, ⟨none, true, 120, true, none, false⟩] = none ∧
    hoechsteGeldstrafe [nurGeld, wahlweise] = 360 ∧ hoechsteGeldstrafe [lang] = 0 := by
  decide

/-- **Befund (Strafart):** Alle Fallgruppen. -/
theorem nur_gleichartige_eine_strafe :
    strafart .wortlaut [lang, mindest] true = some .eineFreiheitsstrafe ∧
    strafart .wortlaut [lang, lang] true = some .eineFreiheitsstrafe ∧
    strafart .wortlaut [nurGeld, nurGeld] true = some .eineGeldstrafe ∧
    strafart .wortlaut [lang, nurGeld] true = some .freiheitsUndGeldstrafe ∧
    strafart .wortlaut [lang, wahlweise] true = some .zwingendeUndKann ∧
    strafart .wortlaut [nurGeld, wahlweise] true = some .zwingendeUndKann ∧
    strafart .wortlaut [wahlweise, wahlweise] true = some .offen ∧
    strafart .wortlaut [lang, nurGeld] false = none ∧ strafart .wortlaut [lang] true = none := by
  decide

/-- Nur Freiheitsstrafe bis zu sechs Monaten (zwingend). -/
def nurSechs : Drohung := ⟨some 6, false, 0, true, none, false⟩

/-- **Befund (gleiche Höchststrafe):** Die Rechtsprechung gibt bei bloß wahlweiser Geldstrafe und gleicher Höchstfreiheitsstrafe nur
    eine Freiheitsstrafe; bei anderem Höchstmaß, bei zwingender Geldstrafe oder ohne ein Gesetz nur mit Freiheitsstrafe bleibt es
    beim Wortlaut. -/
theorem gleiche_hoechststrafe_wahlweise_geld :
    strafart .wortlaut [nurSechs, wahlweise] true = some .zwingendeUndKann ∧
    strafart .rechtsprechung [nurSechs, wahlweise] true = some .eineFreiheitsstrafe ∧
    strafart .rechtsprechung [lang, wahlweise] true = some .zwingendeUndKann ∧
    strafart .rechtsprechung [nurSechs, { wahlweise with geldZwingend := true }] true = some .freiheitsUndGeldstrafe ∧
    strafart .rechtsprechung [nurSechs, { wahlweise with freiheitZwingend := true }] true = some .zwingendeUndKann ∧
    strafart .rechtsprechung [nurSechs, nurGeld] true = some .freiheitsUndGeldstrafe ∧
    strafart .rechtsprechung [nurSechs, wahlweise, nurGeld] true = some .freiheitsUndGeldstrafe ∧
    strafart .rechtsprechung [wahlweise, wahlweise] true = some .offen ∧
    strafart .rechtsprechung [nurSechs, { wahlweise with lebenslang := true }] true = some .zwingendeUndKann := by
  decide

/-- **Befund (§ 37 im Zusammentreffen):** Die Freiheitsstrafe fällt weg, wenn § 37 sie ersetzt; sonst bleibt die Strafart. -/
theorem ersatz_37_nur_geld :
    nachAbs3 .freiheitsUndGeldstrafe (ersatzNach37 .geldstrafePflicht) = .eineGeldstrafe ∧
    nachAbs3 .freiheitsUndGeldstrafe (ersatzNach37 .freiheitsstrafeNoetig) = .freiheitsUndGeldstrafe ∧
    nachAbs3 .freiheitsUndGeldstrafe (ersatzNach37 .nichtAnwendbar) = .freiheitsUndGeldstrafe ∧
    nachAbs3 .freiheitsUndGeldstrafe (ersatzNach37 .geldstrafeZulaessig) = .offen ∧
    nachAbs3 .freiheitsUndGeldstrafe (ersatzNach37 .offen) = .offen ∧
    nachAbs3 .eineFreiheitsstrafe .ja = .eineFreiheitsstrafe := by
  decide

/-- **Befund (Maßnahmen):** Eine tragende Handlung oder das Zusammenwirken genügt. -/
theorem massnahme28_beispiele :
    massnahme [.nein, .ja] .nein = .anzuordnen ∧ massnahme [.nein, .nein] .ja = .anzuordnen ∧
    massnahme [.nein, .nein] .nein = .nichtAusAbs4 ∧ massnahme [.offen, .nein] .nein = .offen := by
  decide

/-- **Befund (einzelne Drohungen):** Obergrenze, Untergrenze und Zwang je Gesetz; ohne Freiheitsstrafendrohung sind beide null. -/
theorem einzelne_drohungen :
    hoechsteFreiheitsstrafe [lang] = some 120 ∧ untergrenze [lang] false = some 12 ∧
    hoechsteFreiheitsstrafe [mindest] = some 60 ∧ untergrenze [mindest] false = some 24 ∧
    hoechsteFreiheitsstrafe [nurGeld] = some 0 ∧ untergrenze [nurGeld] false = some 0 ∧
    hoechsteFreiheitsstrafe [wahlweise] = some 6 ∧ untergrenze [wahlweise] false = some 0 ∧
    hoechsteGeldstrafe [nurGeld] = 360 ∧ hoechsteGeldstrafe [wahlweise] = 360 ∧
    strafart .wortlaut [mindest, nurGeld] true = some .freiheitsUndGeldstrafe ∧
    strafart .wortlaut [mindest, wahlweise] true = some .zwingendeUndKann := by
  decide

/-! ## § 38: Anrechnung der Vorhaft -/

/-- Art der Haft. -/
inductive Haftart where
  | verwaltungsbehoerdlicheVerwahrungshaft
  | gerichtlicheVerwahrungshaft
  | untersuchungshaft
  /-- Jede andere Freiheitsentziehung, etwa Schubhaft (RS0120165). -/
  | andere
  deriving DecidableEq, Repr

/-- Eine erlittene Haft. -/
structure Haft where
  art : Haftart
  /-- Tage der Haft. -/
  tage : Nat
  /-- Z 1: in einem Verfahren wegen der Tat, für die bestraft wird. -/
  verfahrenDieserTat : Bool
  /-- Die Haft lag nach der Begehung dieser Tat. -/
  nachDerTat : Bool
  /-- Haft wegen des Verdachtes einer mit gerichtlicher Strafe bedrohten Handlung (RS0091546); ein bloßes Verwaltungsdelikt zählt
      nicht. -/
  verdachtGerichtlichStrafbar : Bool
  /-- Das andere Verfahren war nach der Tat noch anhängig (nur für die Lesart der Rechtsprechung). -/
  anhaengigNachDerTat : Bool
  /-- Die Verfahren hätten nach § 56 StPO in der Fassung, zu der RS0108399 erging, vereinigt werden können (nur für die Lesart der
      Rechtsprechung). -/
  verbindbar : Wertung
  /-- Tage, die schon auf eine andere Strafe angerechnet wurden oder für die entschädigt wurde. -/
  verbraucht : Nat

/-- Anzurechnende Tage, oder warum keine Antwort. -/
inductive Anrechnung where
  | tage (n : Nat)
  /-- § 38 ordnet hier keine Anrechnung an. -/
  | nichtAngeordnet
  | offen
  deriving DecidableEq, Repr

/-- § 38 Abs 1: die anzurechnenden Tage (Z 1 oder Z 2, soweit nicht verbraucht).
    @key 10002296/p38/abs1/satz1, 10002296/p38/abs1/z1, 10002296/p38/abs1/z2, 10002296/p38/abs1/s1 -/
def vorhaftAnrechnung (l : Lesart) (h : Haft) : Anrechnung :=
  if h.art = .andere then .nichtAngeordnet
  else if h.verfahrenDieserTat then .tage (h.tage - h.verbraucht)
  else if !h.verdachtGerichtlichStrafbar then .nichtAngeordnet
  else match l with
    | .wortlaut => if h.nachDerTat then .tage (h.tage - h.verbraucht) else .nichtAngeordnet
    | .rechtsprechung =>
      if h.nachDerTat || h.anhaengigNachDerTat then
        match h.verbindbar with
        | .ja => .tage (h.tage - h.verbraucht)
        | .nein => .nichtAngeordnet
        | .offen => .offen
      else .nichtAngeordnet

/-- Anrechnung auf eine Freiheitsstrafe von `strafeTage` Tagen: höchstens die Strafe. -/
def aufFreiheitsstrafe (anrechenbar strafeTage : Nat) : Nat := min anrechenbar strafeTage

/-- § 38 Abs 2: die Tagessätze, die `anrechenbar` Hafttage von `tagessaetze` abdecken; maßgebend ist die Ersatzfreiheitsstrafe.
    Ist sie ganz gedeckt, ist die ganze Geldstrafe angerechnet.
    @key 10002296/p38/abs2 -/
def aufGeldstrafe (r : Rundung) (anrechenbar tagessaetze : Nat) : Nat :=
  if ersatzTage r tagessaetze ≤ anrechenbar then tagessaetze else 2 * anrechenbar

/-- Beispielhaft: zehn Tage Untersuchungshaft im Verfahren wegen der Tat, davon drei schon anderswo angerechnet. -/
def uhaft : Haft := ⟨.untersuchungshaft, 10, true, true, true, false, .offen, 3⟩
/-- Haft in einem anderen Verfahren, vor der Tat erlitten, das Verfahren aber nach der Tat anhängig. -/
def davor : Haft := ⟨.untersuchungshaft, 10, false, false, true, true, .ja, 0⟩

/-- **Befund (Anrechnung):** Verbrauchte Tage zählen nicht; Schubhaft nicht; die Lesarten trennen sich vor der Tat und bei der
    Verbindbarkeit. -/
theorem vorhaft38_beispiele :
    vorhaftAnrechnung .wortlaut uhaft = .tage 7 ∧ vorhaftAnrechnung .rechtsprechung uhaft = .tage 7 ∧
    vorhaftAnrechnung .wortlaut { uhaft with art := .andere } = .nichtAngeordnet ∧
    vorhaftAnrechnung .wortlaut { uhaft with verbraucht := 12 } = .tage 0 ∧
    vorhaftAnrechnung .wortlaut davor = .nichtAngeordnet ∧ vorhaftAnrechnung .rechtsprechung davor = .tage 10 ∧
    vorhaftAnrechnung .rechtsprechung { davor with verbindbar := .nein } = .nichtAngeordnet ∧
    vorhaftAnrechnung .rechtsprechung { davor with verbindbar := .offen } = .offen ∧
    vorhaftAnrechnung .rechtsprechung { davor with anhaengigNachDerTat := false } = .nichtAngeordnet ∧
    vorhaftAnrechnung .wortlaut { davor with nachDerTat := true, verbindbar := .nein } = .tage 10 ∧
    vorhaftAnrechnung .rechtsprechung { davor with verdachtGerichtlichStrafbar := false } = .nichtAngeordnet ∧
    vorhaftAnrechnung .wortlaut { uhaft with art := .gerichtlicheVerwahrungshaft } = .tage 7 ∧
    vorhaftAnrechnung .wortlaut { uhaft with art := .verwaltungsbehoerdlicheVerwahrungshaft } = .tage 7 := by
  decide

/-- **Befund (Verbrauch und Zurechnung):** Verbrauchte Tage fallen in jedem Fall weg; die Merkmale der Z 2 zählen erst, wenn die Haft
    nicht schon nach Z 1 anzurechnen ist. -/
theorem verbrauch_und_z2 :
    vorhaftAnrechnung .wortlaut { davor with nachDerTat := true, verbraucht := 4 } = .tage 6 ∧
    vorhaftAnrechnung .rechtsprechung { davor with verbraucht := 4 } = .tage 6 ∧
    vorhaftAnrechnung .wortlaut { uhaft with verfahrenDieserTat := false } = .tage 7 ∧
    vorhaftAnrechnung .rechtsprechung { uhaft with verfahrenDieserTat := false } = .offen ∧
    vorhaftAnrechnung .rechtsprechung { uhaft with verfahrenDieserTat := false, nachDerTat := false, verbindbar := .ja }
      = .nichtAngeordnet := by
  decide

/-- **Befund (Höchstbetrag und Geldstrafe):** Angerechnet wird höchstens die Strafe; auf die Geldstrafe deckt ein Tag zwei
    Tagessätze. -/
theorem geld_und_freiheit_beispiele :
    aufFreiheitsstrafe 10 30 = 10 ∧ aufFreiheitsstrafe 40 30 = 30 ∧
    aufGeldstrafe .ab 3 100 = 6 ∧ aufGeldstrafe .ab 50 100 = 100 ∧ aufGeldstrafe .ab 80 100 = 100 ∧
    aufGeldstrafe .ab 49 100 = 98 := by
  decide

/-- **Befund (ungerade Tagessätze):** Bei drei Tagessätzen deckt ein Hafttag je nach Lesart der Ersatzfreiheitsstrafe alle drei oder
    nur zwei. -/
theorem ungerade_tagessaetze : aufGeldstrafe .ab 1 3 = 3 ∧ aufGeldstrafe .auf 1 3 = 2 := by decide

end AustrianLawLean.StGB.ZusammentreffenVorhaft
