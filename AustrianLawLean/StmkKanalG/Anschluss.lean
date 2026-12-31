import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermark: Kanalgesetz 1988 (§§ 2a, 4)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `20000938`. Fassung: § 4 (`LST40014043`) seit 1. Juli 2010 (Novelle LGBl. Nr. 49/2010, § 11 Abs 3 des Gesetzes: Änderung
des § 4 Abs 1), § 4 Abs 5a und § 2a Abs 1 (`LST40014040`) seit 1. November 1998 (§ 11 Abs 2). Die frühere Fassung des § 4 (1998 bis 2010) ist
nicht gelesen. Der Wortlaut ist
der am 31. Dezember 2026 geltende Gesetzestext (RIS, Gesamtfassung). Das Modell rechnet nur für Stichtage ab 1. Juli 2010 (`none` davor, weil die
frühere Fassung des § 4 Abs 1 nicht gelesen ist), die Fristen des § 2a nur für Stichtage ab 1. November 1998.

Zitate (wörtlich, RIS, Landesnorm):

§ 4 Abs 1 Stmk. KanalG 1988: „In Gemeinden, in denen öffentliche Kanalanlagen betrieben oder errichtet werden, sind die Eigentümer von bebauten Grundstücken verpflichtet, die Schmutz- und Regenwässer ihrer bestehenden oder künftig zu errichtenden Bauwerke auf eigene Kosten über die öffentliche Kanalanlage abzuleiten, sofern die kürzeste Entfernung eines Bauwerkes von dem für den Anschluss in Betracht kommenden Kanalstrang nicht mehr als 100 m beträgt.“

§ 4 Abs 1 Satz 3 Stmk. KanalG 1988: „Befinden sich die Grundstücke im Bauland im Sinn der raumordnungsrechtlichen Bestimmungen und wird ein zusammenhängender Baulandbereich durch einen Kanalstrang erschlossen, so entsteht die Anschlusspflicht unabhängig vom Abstand zum Kanalstrang.“

§ 4 Abs 1 Satz 4 Stmk. KanalG 1988: „In diesem Fall hat jedoch der Anschlussverpflichtete die Kosten für die Hauskanalanlage, Instandhaltung und Reinigung (§ 7 Abs. 1) nur für eine Anschlusslänge von höchstens 100 m zu tragen.“

§ 4 Abs 3 Stmk. KanalG 1988: „Für außerhalb des Anschlußverpflichtungsbereiches bestehende oder künftig zu errichtende Bauwerke besteht eine Anschlußverpflichtung dann, wenn der Mehraufwand für die Errichtung der Kanalanlage außerhalb des Anschlußverpflichtungsbereiches von der Gemeinde getragen und Bestandteil der öffentlichen Kanalanlage wird.“

§ 4 Abs 5 Satz 1 Stmk. KanalG 1988: „Ausnahmen von der Verpflichtung nach Abs. 1 sind von der Baubehörde für Bauten vorübergehenden Bestandes, für untergeordnete Nebengebäude und Bauteile sowie für Bauten mit einer nach den Erfahrungen der technischen Wissenschaften, den Erfordernissen des Umweltschutzes und der Hygiene entsprechenden Schmutzwasserentsorgung zu erteilen, wenn dadurch eine schadlose Entsorgung der Abwässer nach § 1 Abs. 1 gewährleistet ist und eine Schädigung öffentlicher Interessen sowie ein Nachteil für die Nachbarschaft nicht entsteht.“

§ 4 Abs 5a Stmk. KanalG 1988: „Die Verpflichtung zum Anschluß an die öffentliche Kanalanlage entfällt, wenn der Anschluß nur mit unverhältnismäßig hohen Kosten hergestellt werden könnte (Rutschterrain, Höhenlage u. dgl.).“

§ 2a Abs 1 lit a und b Stmk. KanalG 1988: „a) zusammenhängende Entsorgungsgebiete mit mehr als 15.000 Einwohnerwerten bis zum 31. Dezember 2000, b) zusammenhängende Entsorgungsgebiete von 2000 bis 15.000 Einwohnerwerten bis zum 31. Dezember 2005“

Rechtsprechung (RIS, Abfrage des Lesers; Entscheidungstexte, keine Rechtssätze): VwGH 2007/17/0142 (16.11.2011): Eine Ausnahme nach § 4 Abs 5 setzt nach dem Entscheidungstext einen Bescheid der Baubehörde voraus (dort mit Verweis auf 99/17/0185). VwGH 2015/06/0118 (27.03.2018): Die Revision wurde zurückgewiesen: Nach der Entscheidung ist die Annahme unzutreffend, für die kürzeste Entfernung sei der Hausanschluss maßgeblich; das Verwaltungsgericht hatte die Entfernung bis zum Wohnhaus in Luftlinie nach der Plandarstellung festgestellt. Eine allgemeine Messregel stellt die Entscheidung nicht auf. Suche ‚Kanalgesetz 1988‘: VfGH 0 Treffer, VwGH 80 Treffer (davon die oben genannten gelesen), LVwG Steiermark 11 Treffer (nicht ausgewertet). Suche ‚Anschlusspflicht‘ mit ‚100 m‘ beim VwGH: 72 Treffer, nicht ausgewertet. Fassung des § 4 vor dem 1. Juli 2010: nicht gelesen.

## Geltungsbeginn

Das Gesetz gilt seit 1. November 1988 (`§ 0`). Die Fassung des § 4 Abs 1 mit dem Bauland-Satz (Satz 3) und dem Kostensatz (Satz 4) gilt
seit 1. Juli 2010 (§ 11 Abs 3; ob die übrigen Absätze des § 4 seit 1998 unverändert sind, ist nicht geprüft). `anschlussPflicht`, `regenwasserPflicht` und `kostenLaengeCm` geben vor dem 1. Juli 2010 `none` aus.
Die Fristen des § 2a Abs 1 gelten seit 1. November 1998 (§ 11 Abs 2); davor `none`.

## Befunde

* **Außerhalb von 100 m hängt die Pflicht an der Gemeindeleistung.** § 4 Abs 3 knüpft die Pflicht an den Mehraufwand, den die
  Gemeinde trägt. Fehlt diese Tatsache, gibt das Modell `offen` aus und nicht `nein`: der Wortlaut nennt „dann, wenn“, nicht ‚nur dann,
  wenn‘, und eine andere Pflicht (etwa aus einer Bauauflage) ist nicht ausgeschlossen.
* **Der Bauland-Satz hebt den Abstand auf.** Ein zusammenhängender Baulandbereich, der durch einen Kanalstrang erschlossen ist, begründet
  die Pflicht unabhängig vom Abstand (Satz 3). Die Kosten für die Hauskanalanlage trägt der Verpflichtete dann nur bis 100 m (Satz 4).
* **Die Fristen des § 2a sagen nicht, was nach ihrem Ablauf gilt.** Das Gesetz knüpft an die Fristen keine Folge in § 2a selbst;
  `entsorgungsfrist` nennt nur das Datum. Eine Pflichtverletzung nach dem Fristende rechnet das Modell nicht.
* **Die Einwohnerwerte haben eine Lücke unter 2 000.** § 2a Abs 1 nennt Fristen nur für Gebiete mit mindestens 2 000 Einwohnerwerten.
  Für kleinere Gebiete gibt das Modell `none` aus (das Gesetz schweigt; nicht ‚keine Frist‘).

## Annahmen

* Die Kanalanlage ist ‚in der Gemeinde betrieben oder errichtet‘ (Tatsache `kanalVorhanden`); die Gemeinde ist nicht Teil des Modells.
* ‚Bebaut‘ und ‚Bauland im Sinn der raumordnungsrechtlichen Bestimmungen‘ sind Tatsachen der Eingabe.
* Der Abstand wird in Zentimetern gemessen (kleinste Einheit; 100 m sind 10 000 cm). ‚Nicht mehr als 100 m‘ heißt: 10 000 cm ist noch innerhalb.
* Die Ausnahme nach § 4 Abs 5 gilt nach dem Wortlaut („Ausnahmen von der Verpflichtung nach Abs. 1“) nur für die Pflicht nach Abs 1; das Modell nimmt sie für die Pflicht nach Abs 3 aus (Lesart). Die unverhältnismäßigen Kosten (§ 4 Abs 5a) gelten für beide.
* Bei § 4 Abs 5 zählt die erteilte Ausnahme (Bescheid), nicht das bloße Vorliegen der Voraussetzungen; ob sie erteilt ist und ob die
  Kosten unverhältnismäßig sind (§ 4 Abs 5a), gibt der Aufrufer an.
* **Kostendeckel (Lesart).** Satz 4 sagt ‚In diesem Fall‘; `kostenLaengeCm` deckelt im erschlossenen Bauland unabhängig vom Abstand.
* Die Regenwasser-Pflicht setzt eine Regenwasser- oder Mischwasserkanalisation voraus (§ 4 Abs 2): Tatsache `regenKanal`.

## Nicht modelliert

* § 1 (Schmutz- und Regenwässer, Begriffe, Stallabwässer, Gleichhaltung von Quellabflüssen): Begriffe ohne Rechenregel.
* § 2 Abs 1 bis 3 (Trennsystem, Mischsystem): Bauausführung, nicht gerechnet.
* § 2a Abs 2 bis 4 und § 2b (Landesabwasserplan, Gemeindeabwasserplan, Ideenwettbewerb, öffentliche Auflage, Zweidrittelbeschluss,
  Ersatzvornahme nach Abs 8): Verfahren ohne Zahl oder Rechtsfolge im Modell. Die Frist des Abwasserplans (fünf Jahre „ab Inkrafttreten
  dieses Gesetzes“, § 2a Abs 3) ist nicht gerechnet: Der Bezugspunkt ist bei der Fassung 1998 nicht eindeutig.
* § 3 (Vorreinigung, Nachweis für Betriebe): Pflicht ohne Rechenregel.
* § 4 Abs 1 Satz 2 (die Pflicht erstreckt sich auf Bauwerke desselben Eigentümers, die verbunden oder eng benachbart sind und bei denen Wasser anfällt): nicht gerechnet.
* § 4 Abs 2 (Regenwasser nur bei vorhandener Regenwasser- oder Mischwasserkanalisation) ist mit `regenwasserPflicht` gerechnet (Ausnahme des Satzes 2 als Eingabe). § 4 Abs 4 (Haftung des Bauwerkseigentümers): Zuordnung der Pflicht, nicht gerechnet. § 4 Abs 6 (private Kanalanlage): nicht gerechnet; ohne öffentliche Kanalanlage gibt das Modell `offen` aus.
* § 4 Abs 7 (kein Überschreiten der wasserrechtlichen Bewilligung): Tatsache, keine Rechenregel.
* § 5 (Dulden der Leitungen über fremden Grund, Entschädigung nach EisbEG): Entschädigung ist Verwaltungsverfahren.
* § 6 und § 7 (Bescheid der Baubehörde, Bauentwurf, Reinigung und Kostentragung): Rechtsfolgen ohne Rechenregel im Modell.
* § 8 (Strafbestimmungen nach dem Steiermärkischen Baugesetz): Strafrahmen nicht hier.
* § 9 bis § 11 (Außerkrafttreten des Kanalgesetzes 1955, Inkrafttreten der Novellen): nur als Geltungsbeginn berücksichtigt.

## Ergebnis

`Option Wertung` (Anschlusspflicht), `Option Nat` (Kosten in cm) und `Option Datum` (Frist) mit `none` für ‚nicht geregelt oder vor
der gelesenen Fassung‘, nie für ‚keine Pflicht‘.

-/
-- Modultabelle: § 4 Abs 1 bis 3, 5 und 5a, § 2a Abs 1 Stmk. KanalG 1988: Anschlusspflicht mit 100-m-Grenze, Bauland-Satz, Kostenbegrenzung, Ausnahmen, Entsorgungsfristen | `ausnahme_hebt_pflicht`

namespace AustrianLawLean.StmkKanalG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Fassung, die am Tag `beginn` gilt, gilt für den Stichtag, wenn er nicht früher ist. -/
def inFassungAb (beginn stichtag : Datum) : Bool := !(Datum.lt stichtag beginn)

/-- Die Fassung des § 4 Abs 1 (Bauland-Satz und Kostensatz) gilt seit 1. Juli 2010 (§ 11 Abs 3). -/
def fassungAnschluss : Datum := ⟨2010, 7, 1⟩

/-- Die Fassung des § 2a gilt seit 1. November 1998 (§ 11 Abs 2). -/
def fassungEntsorgung : Datum := ⟨1998, 11, 1⟩

/-- Der Anschlussverpflichtungsbereich: 100 m, in Zentimetern (§ 4 Abs 1 Satz 1). -/
def grenzeCm : Nat := 10000

/-- Die Tatsachen eines Grundstücks und seiner Lage (Eingabe). Keine Voreinstellung: jede Angabe ist Pflicht. -/
structure Lage where
  /-- Das Grundstück ist bebaut (§ 4 Abs 1). -/
  bebaut : Bool
  /-- Kürzeste Entfernung eines Bauwerks zum anzuschließenden Kanalstrang, in Zentimetern. -/
  abstandCm : Nat
  /-- Die Grundstücke liegen im Bauland im Sinn der Raumordnung (§ 4 Abs 1 Satz 3). -/
  bauland : Bool
  /-- Ein zusammenhängender Baulandbereich wird durch einen Kanalstrang erschlossen (§ 4 Abs 1 Satz 3). -/
  baulandErschlossen : Bool
  /-- In der Gemeinde werden öffentliche Kanalanlagen betrieben oder errichtet (§ 4 Abs 1 Satz 1). -/
  kanalVorhanden : Bool
  /-- Die Gemeinde trägt den Mehraufwand außerhalb des Anschlussverpflichtungsbereichs (§ 4 Abs 3). -/
  mehraufwandGemeinde : Bool
  /-- Der Mehraufwand wird Bestandteil der öffentlichen Kanalanlage (§ 4 Abs 3, zweite Bedingung). -/
  bestandteilKanal : Bool
  /-- Eine Regenwasser- oder Mischwasserkanalisation ist vorhanden (§ 4 Abs 2). -/
  regenKanal : Bool

/-- Die Pflicht ohne Ausnahmen (Abs 1 und 3). `nein` ohne bebautes Grundstück. Ohne öffentliche Kanalanlage ist `offen`, weil Abs 6
    den Anschlusszwang auch an eine private Kanalanlage knüpfen kann (die Tatsache dazu fehlt im Modell). `ja` innerhalb von 100 m oder
    im erschlossenen Bauland (Satz 3); außerhalb nur mit dem Mehraufwand der Gemeinde, der Bestandteil der öffentlichen Kanalanlage
    wird (Abs 3, `ja`), sonst `offen`, weil das Gesetz „dann, wenn“ sagt. -/
def pflichtRoh (l : Lage) : Wertung :=
  if !l.bebaut then .nein
  else if !l.kanalVorhanden then .offen
  else if l.abstandCm ≤ grenzeCm || (l.bauland && l.baulandErschlossen) then .ja
  else if l.mehraufwandGemeinde && l.bestandteilKanal then .ja
  else .offen

/-- Die Anschlusspflicht (§ 4 Abs 1, 3, 5, 5a) zum Stichtag. `ausnahme` steht für eine erteilte Ausnahme (Bescheid der
    Baubehörde), nicht für bloß vorliegende Voraussetzungen. Die Ausnahme nach Abs 5 gilt nur für die Pflicht nach Abs 1 (innerhalb
    von 100 m oder im erschlossenen Bauland), Abs 5a für beide Fälle. `none` vor 1. Juli 2010. -/
def anschlussPflicht (stichtag : Datum) (l : Lage) (ausnahme unverhaeltnismaessig : Wertung) : Option Wertung :=
  if inFassungAb fassungAnschluss stichtag then
    let innen := l.abstandCm ≤ grenzeCm || (l.bauland && l.baulandErschlossen)
    if innen then
      some (Wertung.und (pflichtRoh l) (Wertung.nicht (Wertung.oder ausnahme unverhaeltnismaessig)))
    else
      some (Wertung.und (pflichtRoh l) (Wertung.nicht unverhaeltnismaessig))
  else none

/-- Die Pflicht, Regenwasser abzuleiten (§ 4 Abs 2): die Anschlusspflicht, eine Regenwasser- oder Mischwasserkanalisation und keine
    Ausnahme für Regenwasser nach Abs 5 Satz 2 (Versickerung auf dem Grundstück, Betriebsmittel). Die Ausnahmen des Abs 5 gelten nach
    dem Wortlaut nur für die Pflicht nach Abs 1 (`regenAusnahme` zählt außerhalb des Bereichs nicht). `ausnahme` ist die Ausnahme des
    Satzes 1: Ob eine für die Schmutzwasserentsorgung erteilte Ausnahme auch das Regenwasser erfasst, ist offen; nur `.nein` bleibt `.nein`. -/
def regenwasserPflicht (stichtag : Datum) (l : Lage) (ausnahme unverhaeltnismaessig regenAusnahme : Wertung) : Option Wertung :=
  let a : Wertung := match ausnahme with
    | .nein => .nein
    | _ => .offen
  let innen := l.abstandCm ≤ grenzeCm || (l.bauland && l.baulandErschlossen)
  (anschlussPflicht stichtag l a unverhaeltnismaessig).map
    (fun w => Wertung.und (Wertung.und w (Wertung.ofBool l.regenKanal))
      (Wertung.nicht (if innen then regenAusnahme else .nein)))

/-- Außerhalb des Bereichs (Abs 3) hebt die Regenwasser-Ausnahme des Abs 5 die Pflicht nicht auf. -/
example : regenwasserPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 25000, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := true, regenKanal := true, bestandteilKanal := true } .nein .nein .ja = some .ja := by decide

/-- Innerhalb von 100 m: eine Ausnahme nach Satz 1 lässt das Regenwasser offen, die Regenwasser-Ausnahme hebt die Pflicht auf. -/
example : regenwasserPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 5000, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := true, bestandteilKanal := false } .ja .nein .nein = some .offen ∧
    regenwasserPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 5000, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := true, bestandteilKanal := false } .nein .nein .ja = some .nein := by decide

/-- Die Kosten für die Hauskanalanlage in Zentimetern (§ 4 Abs 1 Satz 4): Im erschlossenen Bauland höchstens 100 m. Die Länge gilt nur
    für einen Anschlussverpflichteten; der Aufrufer prüft zuerst `anschlussPflicht`. -/
def kostenLaengeCm (stichtag : Datum) (l : Lage) (laengeCm : Nat) : Option Nat :=
  if inFassungAb fassungAnschluss stichtag then
    some (if l.bauland && l.baulandErschlossen && grenzeCm < laengeCm then grenzeCm else laengeCm)
  else none

/-- Das Datum der Entsorgungsfrist (§ 2a Abs 1) für ein Gebiet mit `ew` Einwohnerwerten: mehr als 15 000 bis 31. Dezember 2000,
    2 000 bis 15 000 bis 31. Dezember 2005. Darunter nennt das Gesetz keine Frist: `none`. -/
def entsorgungsfristEW (ew : Nat) : Option Datum :=
  if 15000 < ew then some ⟨2000, 12, 31⟩
  else if 2000 ≤ ew then some ⟨2005, 12, 31⟩
  else none

/-- Die Entsorgungsfrist zum Stichtag: nur für Stichtage ab 1. November 1998 (§ 11 Abs 2). -/
def entsorgungsfrist (stichtag : Datum) (ew : Nat) : Option Datum :=
  if inFassungAb fassungEntsorgung stichtag then entsorgungsfristEW ew else none

/-- Beispiel: Ein Haus 9 999 cm vom Kanal, bebaut, Kanal vorhanden, keine Ausnahme: Pflicht. -/
example : anschlussPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 9999, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } .nein .nein = some .ja := by decide

/-- Grenze: genau 100 m (10 000 cm) ist noch innerhalb des Anschlussverpflichtungsbereichs. -/
example : anschlussPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 10000, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } .nein .nein = some .ja := by decide

/-- Grenze: 10 001 cm, ohne Bauland und ohne Mehraufwand der Gemeinde: `offen` (Abs 3 ‚dann, wenn‘), nicht `nein`. -/
example : anschlussPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 10001, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } .nein .nein = some .offen := by decide

/-- Beispiel: 150 m vom Kanal, aber erschlossenes Bauland (Satz 3): Pflicht trotz Abstand. -/
example : anschlussPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 15000, bauland := true, baulandErschlossen := true,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } .nein .nein = some .ja := by decide

/-- Beispiel: 250 m außerhalb des Baulands, Gemeinde trägt den Mehraufwand (Abs 3): Pflicht. -/
example : anschlussPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 25000, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := true, regenKanal := false, bestandteilKanal := true } .nein .nein = some .ja := by decide

/-- Beispiel: Die Kosten für 150 m Hauskanal im erschlossenen Bauland trägt er nur bis 100 m. -/
example : kostenLaengeCm ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 0, bauland := true, baulandErschlossen := true,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } 15000 = some 10000 := by decide

/-- Grenze: Außerhalb des erschlossenen Baulands zahlt er die volle Länge. -/
example : kostenLaengeCm ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 0, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } 15000 = some 15000 := by decide

/-- Vor dem 1. Juli 2010 gibt das Modell nichts aus (Fassung nicht gelesen). -/
example : anschlussPflicht ⟨2010, 6, 30⟩
    { bebaut := true, abstandCm := 100, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := false, regenKanal := false, bestandteilKanal := true } .nein .nein = none := by decide

/-- Eine Ausnahme nach Abs 5 hebt die Pflicht innerhalb von 100 m auf, zum Stichtag der Fassung. -/
theorem ausnahme_hebt_pflicht (stichtag : Datum) (l : Lage) (u : Wertung)
    (h : inFassungAb fassungAnschluss stichtag = true) (hl : l.abstandCm ≤ grenzeCm) :
    anschlussPflicht stichtag l .ja u = some .nein := by
  unfold anschlussPflicht
  simp [h, hl]
  cases pflichtRoh l <;> simp [Wertung.und, Wertung.oder, Wertung.nicht]

/-- Beispiel: Die Entsorgungsfrist für mehr als 15 000 Einwohnerwerte ist der 31. Dezember 2000. -/
example : entsorgungsfristEW 15001 = some ⟨2000, 12, 31⟩ := by decide

/-- Grenze: genau 15 000 Einwohnerwerte gehören zur Frist 2005. -/
example : entsorgungsfristEW 15000 = some ⟨2005, 12, 31⟩ := by decide

/-- Grenze: 2 000 Einwohnerwerte gehören noch zur Frist 2005. -/
example : entsorgungsfristEW 2000 = some ⟨2005, 12, 31⟩ := by decide

/-- Lücke des Textes: unter 2 000 Einwohnerwerten nennt das Gesetz keine Frist. -/
example : entsorgungsfristEW 1999 = none := by decide

/-- Grenze: Ohne Mehraufwand der Gemeinde, aber mit dem Bestandteil, bleibt es offen (Abs 3 verlangt beides). -/
example : anschlussPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 25000, bauland := false, baulandErschlossen := false,
      kanalVorhanden := true, mehraufwandGemeinde := true, bestandteilKanal := false, regenKanal := false } .nein .nein = some .offen := by decide

/-- Grenze: Ohne öffentliche Kanalanlage ist es offen (Abs 6, private Anlage). -/
example : anschlussPflicht ⟨2026, 12, 31⟩
    { bebaut := true, abstandCm := 100, bauland := false, baulandErschlossen := false,
      kanalVorhanden := false, mehraufwandGemeinde := false, bestandteilKanal := false, regenKanal := false } .nein .nein = some .offen := by decide

end AustrianLawLean.StmkKanalG
