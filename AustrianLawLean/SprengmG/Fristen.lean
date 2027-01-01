import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sprengmittelgesetz 2010 (Gesetzesnummer 20006570): Todesfall, Fund, vorläufige Sicherstellung und Entziehung

Fassung: RIS, Bundesrecht, Sprengmittelgesetz 2010 (Gesetzesnummer `20006570`), geltende Fassung am 30. Dezember 2026.
Dokumentnummern der geltenden Fassungen:
§ 6 (`NOR40112190`), § 7 (`NOR40112191`), § 8 (`NOR40112192`), § 40 (`NOR40112224`), § 42 (`NOR40112226`), alle seit 1. 1. 2010.

Modelliert sind die Meldepflichten (unverzügliche Anzeige im Nachlass nach § 6 Abs 1, Meldung von Verlust oder Diebstahl nach § 7,
Verständigung beim Fund nach § 8 Abs 1), die Fristen und Folgen: die vier Wochen der Erben (§ 6 Abs 3 und 4), der Übergang des Eigentums an
Fundstücken nach sechs Monaten (§ 8 Abs 2), die vier Wochen nach Entziehung einer Bewilligung (§ 40 Abs 2, § 42 Abs 2) und
die sechs Monate für den Antrag auf Entschädigung (§ 6 Abs 5, § 42 Abs 3).

## Geltungsbeginn

Das Gesetz gilt seit 1. 1. 2010 (§ 47 Abs 1). Für ein auslösendes Ereignis vor diesem Tag geben die Funktionen `none`
(Schieß- und Sprengmittelgesetz 1935, nicht modelliert). Für §§ 6, 8, 40 und 42 steht im RIS keine frühere Fassung.

## Annahmen und Lesarten

* Alle Funktionen setzen voraus, dass das Gesetz nach § 2 Abs 1 bis 3 gilt; die Ausnahmen (etwa für Gebietskörperschaften
  oder Lager nach dem MinroG) sind keine Eingaben.
* **Ende an einem freien Tag:** Das Gesetz schweigt. Für eine Handlung (Antrag, Überlassung, Namhaftmachung) rechnet das
  Modell mit beiden Regeln (§ 33 Abs 2 AVG, Art 5 EuFrÜb); sie gehen am Karfreitag und am 24. Dezember auseinander, dann
  `offen` (`GrundverkehrFrist.antragsfrist`). Für den Zeitablauf am Fund (§ 8 Abs 2) ist auch offen, ob ein Ende an einem
  freien Tag überhaupt rückt (`GrundverkehrFrist.behoerdenfrist`).
* **Frühjahr 2020:** Eine Handlung oder Frist, die den 22. März bis 30. April 2020 berührt und sonst verspätet wäre, ist bis
  zum verlängerten Ende `offen` (COVID-19-VwBG); ob die Fristen dieses Gesetzes darunter fallen, ist nicht entschieden.
* **§ 6 Abs 3 „oder“:** Das Modell liest den Satz so, dass der Antrag oder die Überlassung allein genügt (**Lesart**).
  Die Gegenlesart (schon eine der beiden Unterlassungen genügt) hieße, dass die Behörde bei jedem Erben vorgehen müsste, der nur eines von beiden tut, auch wenn er alles überlassen hat.
* Beim Tag eines Antrags oder einer Namhaftmachung ist der Tag des Einlangens gemeint (Annahme; der Postlauf, § 33 Abs 3
  AVG, ist nicht gerechnet).
* Beim Antrag auf Entschädigung ist angenommen, dass ihn die
  berechtigte Person stellt (§ 42 Abs 3: der bisherige Eigentümer).
* § 8 Abs 2 sagt ‚keinem Berechtigten ausgefolgt werden‘ können: Das Modell nimmt an, dass eine unterbliebene Ausfolgung
  eine unmögliche war, wenn `ausfolgbar` `nein` ist; sonst bleibt der Übergang `offen` (**Lesart**).
* Braucht der Erbe keinen Antrag (Schießmittel nach § 23 Abs 2, vorhandener Schein), so ist statt der Sicherstellung `offen`
  (`besitzOhneAntrag`).
* Eine Handlung vor dem auslösenden Ereignis (Antrag vor dem Eigentumserwerb) ist `offen`: Der Text nennt nur die Frist ab
  dem Ereignis.

## Rechtsprechung

Normsuchen im RIS am 1. 1. 2027 zu „SprengmG 2010“ §§ 6, 8, 40 und 42 (Justiz, §§ 6, 40 und 42 auch VwGH und LVwG): kein
Rechtssatz.

## Befunde

* **Nachlass (`erbfall`):** Wer die Mittel in seiner Obhut hat, muss sie unverzüglich der Behörde anzeigen (§ 6 Abs 1), und zwar
  unabhängig von den vier Wochen der Erben; die unterlassene Anzeige ist mit Geldstrafe bis 3 600 Euro oder Freiheitsstrafe bis
  sechs Wochen strafbar (§ 44 Abs 1 Z 4). Ohne Anzeige ist der Erbfall nie pflichtgemäß, auch mit rechtzeitigem Antrag.
* **Erben (`nachTod`, `nachRechtskraft`):** Vier Wochen ab dem Eigentumserwerb, nicht ab dem Tod. Nach einem rechtskräftig
  ab- oder zurückgewiesenen Antrag laufen vier Wochen ab der Rechtskraft, und dann hilft nur noch das Überlassen.
* **Fund (`eigentumBundNachFund`):** Nach sechs Monaten ohne Ausfolgung an einen Berechtigten gehört der Fund dem Bund.
* **Vorläufig sichergestellt (`verbleib`):** Ohne Entziehung bekommt der Bewilligungsinhaber alles zurück; nach der
  Entziehung muss er binnen vier Wochen ab Rechtskraft jemanden benennen, der besitzen darf, sonst gehört es dem Bund.

## Nicht modelliert

* § 6 Abs 2 (Anordnungen zur Sicherung); § 6 Abs 6 steht in `Besitz` (`besitzAusnahme`).
* § 6 Abs 5 Satz 3 und § 42 Abs 3 Satz 2 (Höhe der Entschädigung nach dem Verwertungserlös).
* § 8 Abs 1 Satz 2 und 3 (sichere Lagerung, Vernichtung), § 40 Abs 1 (Voraussetzungen der vorläufigen
  Sicherstellung, Bestätigung), § 42 Abs 1 (wann entzogen wird) und Abs 4 (Verschulden nach § 76 Abs 2 AVG).
* § 41 (Verfall nach einer Verwaltungsübertretung): `verbleib` setzt voraus, dass nichts für verfallen erklärt ist.
* Entziehung selbst, Beschwerde und der Zeitpunkt der Rechtskraft: Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 8, 40, 42 Sprengmittelgesetz 2010 (Meldepflichten, Erben, Fund, Sicherstellung, Entziehung) | `erbfall`, `nachlassAnzeige`, `verlustMeldung`, `fundVerstaendigung`, `nachTod`, `eigentumBundNachFund`, `verbleib`, `entschaedigungRechtzeitig`

namespace AustrianLawLean.SprengmG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist)

/-- Inkrafttreten (§ 47 Abs 1). -/
def inkrafttreten : Datum := ⟨2010, 1, 1⟩

/-- Was nach einer Frist zu überlassen oder zu beantragen ist. -/
inductive Folge where
  /-- Rechtzeitig gehandelt: kein Anlass zur Sicherstellung nach dieser Bestimmung. -/
  | gewahrt
  /-- Noch nichts getan, die Frist läuft noch. -/
  | laeuft
  /-- Die Frist ist ohne Handlung abgelaufen: sicherzustellen. -/
  | sicherstellen
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ist die Handlung `am` rechtzeitig, wenn die Frist am Tag `ereignis` beginnt und vier Wochen dauert? Nicht gesetzte
    Handlung: `nein`. Eine Handlung vor dem Ereignis: `offen`. -/
def inVierWochen (ereignis : Datum) : Option Datum → Wertung
  | none => .nein
  | some am => if am.lt ereignis then .offen else antragsfrist ereignis (ereignis.plusTage 28) am

/-- Die Folge einer Vierwochenfrist am Tag `heute`, wenn `gewahrt` die Wertung aller Handlungen ist. -/
def folge (ereignis heute : Datum) (gewahrt : Wertung) : Folge :=
  match gewahrt with
  | .ja => .gewahrt
  | g => match antragsfrist ereignis (ereignis.plusTage 28) heute with
    | .ja => .laeuft
    | .offen => .offen
    | .nein => if g = .nein then .sicherstellen else .offen

/-- Steht nicht fest, dass der Erbe einen Antrag braucht (Schießmittel nach § 23 Abs 2, vorhandener Schein), wird aus
    der Sicherstellung `offen`. -/
def ohneAntragPflicht : Wertung → Folge → Folge
  | .nein, f => f
  | _, .sicherstellen => .offen
  | _, f => f

/-- § 6 Abs 3: Der Erbe oder Vermächtnisnehmer beantragt binnen vier Wochen ab Eigentumserwerb einen Schieß- und
    Sprengmittelschein (`antrag`) oder überlässt die Mittel einem Berechtigten (`ueberlassen`, mit der Wertung, ob der
    Empfänger berechtigt ist).
    @key 20006570/p6/abs3
    @nicht-modelliert 20006570/p6/abs2: Anordnungen der Behörde zur Sicherung
    @nicht-modelliert 20006570/p6/abs6: Besitz in der Obhut und durch Erben, in `Besitz` als Eingabe `besitzAusnahme` -/
def nachTod (erwerb : Datum) (antrag : Option Datum) (ueberlassen : Option (Datum × Wertung)) (heute : Datum)
    (besitzOhneAntrag : Wertung) : Option Folge :=
  if erwerb.lt inkrafttreten then none
  else some (ohneAntragPflicht besitzOhneAntrag (folge erwerb heute (Wertung.oder (inVierWochen erwerb antrag)
    (match ueberlassen with
     | none => .nein
     | some (am, berechtigt) => Wertung.und (inVierWochen erwerb (some am)) berechtigt))))

/-- Stand einer Pflicht, unverzüglich zu melden. Die Verletzung ist nach § 44 Abs 1 strafbar (Z 4, 7, 8: Geldstrafe bis
    3 600 Euro oder Freiheitsstrafe bis sechs Wochen). -/
inductive Meldestand where
  | erfuellt
  /-- Pflicht besteht, wurde aber nicht unverzüglich erfüllt. -/
  | verletzt
  | keinePflicht
  | offen
  deriving DecidableEq, Repr

/-- Gemeinsame Auswertung: `pflicht` (besteht die Pflicht) und `unverzueglich` (wurde unverzüglich gemeldet). -/
def meldestand (pflicht unverzueglich : Wertung) : Meldestand :=
  match pflicht, unverzueglich with
  | .nein, _ => .keinePflicht
  | _, .ja => .erfuellt
  | .ja, .nein => .verletzt
  | _, _ => .offen

/-- § 6 Abs 1: Befinden sich Schieß- und Sprengmittel im Nachlass, muss, wer sie in seiner Obhut hat, dies unverzüglich der
    Behörde anzeigen, ob Erbe oder nicht.
    @key 20006570/p6/abs1 -/
def nachlassAnzeige (imNachlass inObhut unverzueglich : Wertung) : Meldestand :=
  meldestand (Wertung.und imNachlass inObhut) unverzueglich

/-- § 7: Verlust oder Diebstahl meldet der Besitzer unverzüglich der nächsten Sicherheitsdienststelle.
    @key 20006570/p7/t1 -/
def verlustMeldung (besitzer verlorenOderGestohlen unverzueglich : Wertung) : Meldestand :=
  meldestand (Wertung.und besitzer verlorenOderGestohlen) unverzueglich

/-- § 8 Abs 1 Satz 1: Wer wahrnimmt, dass sich Schieß- und Sprengmittel offenbar in niemandes Gewahrsam befinden, verständigt
    unverzüglich die nächste Sicherheitsdienststelle.
    @key 20006570/p8/abs1/satz1
    @nicht-modelliert 20006570/p8/abs1/satz2: sichere Lagerung durch die Behörde
    @nicht-modelliert 20006570/p8/abs1/satz3: Vernichtung, wenn eine sichere Lagerung nicht möglich ist -/
def fundVerstaendigung (wahrgenommen offenbarHerrenlos unverzueglich : Wertung) : Meldestand :=
  meldestand (Wertung.und wahrgenommen offenbarHerrenlos) unverzueglich

/-- Beide Pflichten im Erbfall: die Anzeige (§ 6 Abs 1) und die Vierwochenfrist (§ 6 Abs 3). -/
structure Erbfall where
  anzeige : Meldestand
  frist : Folge
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 3 zusammen. Die Anzeige ist Pflichteingabe. `none`: Eigentumserwerb vor dem 1. 1. 2010.
    Die übrigen Eingaben wie bei `nachTod`. -/
def erbfall (imNachlass inObhut unverzueglich : Wertung) (erwerb : Datum) (antrag : Option Datum)
    (ueberlassen : Option (Datum × Wertung)) (heute : Datum) (besitzOhneAntrag : Wertung) : Option Erbfall :=
  (nachTod erwerb antrag ueberlassen heute besitzOhneAntrag).map fun f =>
    ⟨nachlassAnzeige imNachlass inObhut unverzueglich, f⟩

/-- Wurden im Erbfall beide Pflichten erfüllt? Ohne Anzeige nie `ja`. -/
def Erbfall.pflichtgemaess (e : Erbfall) : Wertung :=
  match e.anzeige, e.frist with
  | .verletzt, _ => .nein
  | _, .sicherstellen => .nein
  | .erfuellt, .gewahrt => .ja
  | .keinePflicht, .gewahrt => .ja
  | _, _ => .offen

/-- § 6 Abs 4 und § 42 Abs 2: binnen vier Wochen ab Rechtskraft (der Ab- oder Zurückweisung bzw. des Entziehungsbescheids)
    an einen Berechtigten überlassen, sonst sicherstellen.
    @key 20006570/p6/abs4
    @key 20006570/p42/abs2/satz1
    @key 20006570/p42/abs2/satz2
    @nicht-modelliert 20006570/p42/abs2/satz4: Eigentumsübergang mit der Sicherstellung; die Funktion sagt nur, ob sicherzustellen ist
    @nicht-modelliert 20006570/p42/abs2/satz3: § 50 SPG für die Organe, eigenes Recht
    @nicht-modelliert 20006570/p42/abs1: wann die Bewilligung zu entziehen ist, Tatfrage der Behörde
    @nicht-modelliert 20006570/p42/abs4: Verschulden nach § 76 Abs 2 AVG für die Kosten -/
def nachRechtskraft (rechtskraft : Datum) (ueberlassen : Option (Datum × Wertung)) (heute : Datum) : Option Folge :=
  if rechtskraft.lt inkrafttreten then none
  else some (folge rechtskraft heute
    (match ueberlassen with
     | none => .nein
     | some (am, berechtigt) => Wertung.und (inVierWochen rechtskraft (some am)) berechtigt))

/-- § 6 Abs 5 Satz 2 und § 42 Abs 3: Antrag auf angemessene Entschädigung binnen sechs Monaten ab Eigentumsübergang.
    `none`: Übergang vor dem 1. 1. 2010. Ein Antrag vor dem Übergang ist `offen`. Nach § 40 Abs 2 letzter Satz gilt § 42 Abs 3
    auch bei Eigentumsübergang nach Entziehung.
    @key 20006570/p6/abs5/satz2
    @nicht-modelliert 20006570/p6/abs5/satz1: Eigentum geht mit der Sicherstellung auf den Bund, Zeitpunkt ist Eingabe `uebergang`
    @key 20006570/p42/abs3/satz1
    @nicht-modelliert 20006570/p6/abs5/satz3: Höhe nach dem Verwertungserlös, Betrag ist Eingabe der Behörde
    @nicht-modelliert 20006570/p42/abs3/satz2: Höhe nach dem Verwertungserlös, Betrag ist Eingabe der Behörde -/
def entschaedigungRechtzeitig (uebergang antrag : Datum) : Option Wertung :=
  if uebergang.lt inkrafttreten then none
  else if antrag.lt uebergang then some .offen
  else some (antragsfrist uebergang (uebergang.plusMonate 6) antrag)

/-- § 8 Abs 2: Ist das Eigentum an einem sichergestellten Fund am Tag `tag` auf den Bund übergegangen? `ausgefolgt`: Tag der
    Ausfolgung an einen Berechtigten, wenn sie stattfand. Der Text sagt ‚keinem Berechtigten ausgefolgt werden‘ können:
    `ausfolgbar` fragt, ob eine Ausfolgung möglich gewesen wäre; ist das nicht ausgeschlossen und wurde nicht ausgefolgt,
    ist der Übergang `offen`. Eine Ausfolgung vor der Sicherstellung ist eine unmögliche Eingabe (`offen`).
    @key 20006570/p8/abs2 -/
def eigentumBundNachFund (sichergestellt : Datum) (ausgefolgt : Option Datum) (ausfolgbar : Wertung) (tag : Datum) :
    Option Wertung :=
  if sichergestellt.lt inkrafttreten then none
  else if tag.lt sichergestellt then some .nein
  else
    let ende := sichergestellt.plusMonate 6
    let fristOffen := behoerdenfrist sichergestellt ende tag
    let nichtAusgefolgt := Wertung.nicht fristOffen
    match ausgefolgt with
    | none => some (match ausfolgbar with
      | .nein => nichtAusgefolgt
      | _ => Wertung.und nichtAusgefolgt .offen)
    | some a =>
      if a.lt sichergestellt then some .offen else
      some (Wertung.und nichtAusgefolgt (Wertung.nicht (behoerdenfrist sichergestellt ende a)))

/-- Entscheidung der Behörde über die Entziehung nach § 40 Abs 2. -/
inductive Entziehung where
  /-- Noch nicht entschieden. -/
  | anhaengig
  /-- Die Bewilligung wird nicht entzogen (Abs 3). -/
  | nichtEntzogen
  /-- Entzogen, mit dem Tag der Rechtskraft. -/
  | entzogen (rechtskraft : Datum)
  deriving DecidableEq, Repr

/-- Was mit den vorläufig sichergestellten Mitteln geschieht. -/
inductive Verbleib where
  | zurueck
  | anBenannten
  | eigentumBund
  | wartet
  | offen
  deriving DecidableEq, Repr

/-- § 40 Abs 2 und 3: `benannt` ist der Tag der Namhaftmachung eines Empfängers samt Wertung, ob er zum Besitz berechtigt
    ist. `none`: Rechtskraft vor dem 1. 1. 2010.
    @key 20006570/p40/abs2
    @key 20006570/p40/abs3
    @nicht-modelliert 20006570/p40/abs1: Voraussetzungen der vorläufigen Sicherstellung und Bestätigung, Befugnis der Organe -/
def verbleib (e : Entziehung) (benannt : Option (Datum × Wertung)) (heute : Datum) : Option Verbleib :=
  match e with
  | .anhaengig => some .wartet
  | .nichtEntzogen => some .zurueck
  | .entzogen rk =>
    (nachRechtskraft rk benannt heute).map fun
      | .gewahrt => .anBenannten
      | .laeuft => .wartet
      | .sicherstellen => .eigentumBund
      | .offen => .offen

/-! ## Beispiele -/

example : meldestand .ja .ja = .erfuellt ∧ meldestand .ja .nein = .verletzt ∧ meldestand .ja .offen = .offen ∧
    meldestand .offen .ja = .erfuellt ∧ meldestand .offen .nein = .offen ∧ meldestand .nein .nein = .keinePflicht := by decide
example : nachlassAnzeige .ja .ja .nein = .verletzt ∧ nachlassAnzeige .ja .nein .nein = .keinePflicht ∧
    nachlassAnzeige .nein .ja .nein = .keinePflicht := by decide
example : verlustMeldung .ja .ja .nein = .verletzt ∧ verlustMeldung .nein .ja .nein = .keinePflicht ∧
    verlustMeldung .ja .nein .nein = .keinePflicht := by decide
example : fundVerstaendigung .ja .ja .nein = .verletzt ∧ fundVerstaendigung .ja .nein .nein = .keinePflicht ∧
    fundVerstaendigung .nein .ja .nein = .keinePflicht ∧ fundVerstaendigung .ja .ja .ja = .erfuellt := by decide

/- Erbfall: Antrag rechtzeitig, Anzeige versäumt. -/
example : (erbfall .ja .ja .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein).map Erbfall.pflichtgemaess =
    some .nein := by decide +kernel
example : (erbfall .ja .ja .ja ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein).map Erbfall.pflichtgemaess =
    some .ja := by decide +kernel
example : (erbfall .ja .nein .nein ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein).map Erbfall.pflichtgemaess =
    some .ja := by decide +kernel
example : (erbfall .ja .ja .ja ⟨2026, 3, 2⟩ none none ⟨2026, 3, 31⟩ .nein).map Erbfall.pflichtgemaess = some .nein := by
  decide +kernel
example : (erbfall .ja .ja .ja ⟨2026, 3, 2⟩ none none ⟨2026, 3, 15⟩ .nein).map Erbfall.pflichtgemaess = some .offen := by
  decide +kernel
example : (erbfall .ja .ja .offen ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein).map Erbfall.pflichtgemaess =
    some .offen := by decide +kernel
example : erbfall .ja .ja .nein ⟨2009, 12, 31⟩ none none ⟨2010, 5, 1⟩ .nein = none := by decide +kernel

/- § 6 Abs 3: Erwerb Montag, 2. 3. 2026, vier Wochen bis Montag, 30. 3. 2026. -/
example : nachTod ⟨2026, 3, 2⟩ (some ⟨2026, 3, 30⟩) none ⟨2026, 5, 1⟩ .nein = some .gewahrt := by decide +kernel
example : nachTod ⟨2026, 3, 2⟩ (some ⟨2026, 3, 31⟩) none ⟨2026, 5, 1⟩ .nein = some .sicherstellen := by decide +kernel
example : nachTod ⟨2026, 3, 2⟩ none (some (⟨2026, 3, 30⟩, .ja)) ⟨2026, 5, 1⟩ .nein = some .gewahrt := by decide +kernel
example : nachTod ⟨2026, 3, 2⟩ none (some (⟨2026, 3, 20⟩, .nein)) ⟨2026, 5, 1⟩ .nein = some .sicherstellen := by
  decide +kernel
example : nachTod ⟨2026, 3, 2⟩ none none ⟨2026, 3, 30⟩ .nein = some .laeuft := by decide +kernel
example : nachTod ⟨2026, 3, 2⟩ none none ⟨2026, 3, 31⟩ .nein = some .sicherstellen := by decide +kernel
/- Antrag vor dem Eigentumserwerb: offen. -/
example : nachTod ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) none ⟨2026, 5, 1⟩ .nein = some .offen := by decide +kernel
/- Ende am Samstag, 2. 5. 2026: der Montag, 4. 5., genügt noch, der Dienstag nicht mehr. -/
example : nachTod ⟨2026, 4, 4⟩ (some ⟨2026, 5, 4⟩) none ⟨2026, 6, 1⟩ .nein = some .gewahrt := by decide +kernel
example : nachTod ⟨2026, 4, 4⟩ (some ⟨2026, 5, 5⟩) none ⟨2026, 6, 1⟩ .nein = some .sicherstellen := by decide +kernel
/- Ende am Donnerstag, 24. 12. 2026: nach dem AVG frei, nach Art 5 nicht; der 28. 12. ist offen. -/
example : nachTod ⟨2026, 11, 26⟩ (some ⟨2026, 12, 28⟩) none ⟨2027, 2, 1⟩ .nein = some .offen := by decide +kernel
example : nachTod ⟨2026, 3, 2⟩ none none ⟨2026, 3, 31⟩ .ja = some .offen := by decide +kernel
example : nachTod ⟨2009, 12, 31⟩ none none ⟨2010, 5, 1⟩ .nein = none := by decide +kernel

/- § 6 Abs 4 / § 42 Abs 2: Rechtskraft Montag, 2. 3. 2026. -/
example : nachRechtskraft ⟨2026, 3, 2⟩ (some (⟨2026, 3, 30⟩, .ja)) ⟨2026, 5, 1⟩ = some .gewahrt := by decide +kernel
example : nachRechtskraft ⟨2026, 3, 2⟩ (some (⟨2026, 3, 31⟩, .ja)) ⟨2026, 5, 1⟩ = some .sicherstellen := by
  decide +kernel
example : nachRechtskraft ⟨2026, 3, 2⟩ (some (⟨2026, 3, 30⟩, .offen)) ⟨2026, 5, 1⟩ = some .offen := by decide +kernel
example : nachRechtskraft ⟨2026, 3, 2⟩ none ⟨2026, 3, 2⟩ = some .laeuft := by decide +kernel

/- § 6 Abs 5: Übergang 15. 1. 2026, sechs Monate bis Mittwoch, 15. 7. 2026. -/
example : entschaedigungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = some .ja := by decide +kernel
example : entschaedigungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = some .nein := by decide +kernel
/- Monatsende: ab 31. 8. 2025 endet die Frist am 28. 2. 2026, einem Samstag; der 2. 3. genügt. -/
example : entschaedigungRechtzeitig ⟨2025, 8, 31⟩ ⟨2026, 3, 2⟩ = some .ja := by decide +kernel
example : entschaedigungRechtzeitig ⟨2025, 8, 31⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel
example : entschaedigungRechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = some .offen := by decide +kernel
example : entschaedigungRechtzeitig ⟨2009, 6, 1⟩ ⟨2010, 1, 1⟩ = none := by decide +kernel

/- § 8 Abs 2: Sicherstellung Montag, 2. 3. 2026, sechs Monate bis Mittwoch, 2. 9. 2026. -/
example : eigentumBundNachFund ⟨2026, 3, 2⟩ none .nein ⟨2026, 9, 2⟩ = some .nein := by decide +kernel
example : eigentumBundNachFund ⟨2026, 3, 2⟩ none .nein ⟨2026, 9, 3⟩ = some .ja := by decide +kernel
example : eigentumBundNachFund ⟨2026, 3, 2⟩ (some ⟨2026, 5, 1⟩) .nein ⟨2026, 12, 1⟩ = some .nein := by decide +kernel
example : eigentumBundNachFund ⟨2026, 3, 2⟩ (some ⟨2026, 9, 3⟩) .nein ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : eigentumBundNachFund ⟨2026, 3, 2⟩ none .nein ⟨2026, 3, 1⟩ = some .nein := by decide +kernel
/- Sechs Monate enden am Sonntag, 6. 9. 2026: am Montag ist offen, ob das Eigentum schon übergegangen ist. -/
example : eigentumBundNachFund ⟨2026, 3, 6⟩ none .nein ⟨2026, 9, 7⟩ = some .offen := by decide +kernel
example : eigentumBundNachFund ⟨2026, 3, 6⟩ none .nein ⟨2026, 9, 8⟩ = some .ja := by decide +kernel
example : eigentumBundNachFund ⟨2009, 7, 1⟩ none .nein ⟨2010, 3, 1⟩ = none := by decide +kernel

/- Die Ausfolgung wäre möglich gewesen, unterblieb aber: offen, nicht Eigentum des Bundes. -/
example : eigentumBundNachFund ⟨2026, 3, 2⟩ none .ja ⟨2026, 9, 3⟩ = some .offen := by decide +kernel
example : eigentumBundNachFund ⟨2026, 3, 2⟩ none .ja ⟨2026, 9, 2⟩ = some .nein := by decide +kernel
example : eigentumBundNachFund ⟨2026, 3, 2⟩ (some ⟨2026, 3, 1⟩) .nein ⟨2026, 9, 3⟩ = some .offen := by decide +kernel

/- § 40 Abs 2 und 3. -/
example : verbleib .nichtEntzogen none ⟨2026, 3, 1⟩ = some .zurueck := by decide
example : verbleib .anhaengig none ⟨2026, 3, 1⟩ = some .wartet := by decide
example : verbleib (.entzogen ⟨2026, 3, 2⟩) (some (⟨2026, 3, 30⟩, .ja)) ⟨2026, 5, 1⟩ = some .anBenannten := by
  decide +kernel
example : verbleib (.entzogen ⟨2026, 3, 2⟩) (some (⟨2026, 3, 31⟩, .ja)) ⟨2026, 5, 1⟩ = some .eigentumBund := by
  decide +kernel
example : verbleib (.entzogen ⟨2026, 3, 2⟩) none ⟨2026, 3, 30⟩ = some .wartet := by decide +kernel
example : verbleib (.entzogen ⟨2026, 3, 2⟩) (some (⟨2026, 3, 10⟩, .offen)) ⟨2026, 5, 1⟩ = some .offen := by
  decide +kernel
example : verbleib (.entzogen ⟨2009, 3, 2⟩) none ⟨2010, 5, 1⟩ = none := by decide +kernel

/-! ## Sätze -/

/-- § 6 Abs 1: Ist die Anzeige im Nachlass versäumt, ist der Erbfall nie pflichtgemäß, wie auch die Vierwochenfrist steht. -/
theorem sprengm_ohne_anzeige_nicht_pflichtgemaess (f : Folge) :
    (Erbfall.mk (nachlassAnzeige .ja .ja .nein) f).pflichtgemaess = .nein := by
  cases f <;> decide

example : (Erbfall.mk (nachlassAnzeige .ja .ja .nein) .gewahrt).pflichtgemaess = .nein :=
  sprengm_ohne_anzeige_nicht_pflichtgemaess _

/-- § 6 Abs 3: Ein rechtzeitiger Antrag wahrt die Frist, was immer mit der Überlassung ist (Lesart „oder“). -/
theorem erben_antrag_genuegt (erwerb antrag heute : Datum) (u : Option (Datum × Wertung)) (o : Wertung)
    (hb : erwerb.lt inkrafttreten = false)
    (h : inVierWochen erwerb (some antrag) = .ja) :
    nachTod erwerb (some antrag) u heute o = some .gewahrt := by
  cases o <;> simp [nachTod, hb, h, Wertung.oder, folge, ohneAntragPflicht]

example : nachTod ⟨2026, 3, 2⟩ (some ⟨2026, 3, 16⟩) (some (⟨2026, 3, 20⟩, .nein)) ⟨2026, 6, 1⟩ .nein = some .gewahrt :=
  erben_antrag_genuegt _ _ _ _ _ (by decide) (by decide +kernel)

/-- Solange die Vierwochenfrist nach Rechtskraft am Tag `heute` noch offen ist und niemand gehandelt hat, ist nicht
    sicherzustellen (§ 6 Abs 4, § 42 Abs 2). -/
theorem keine_sicherstellung_in_der_frist (rk heute : Datum) (hb : rk.lt inkrafttreten = false)
    (h : antragsfrist rk (rk.plusTage 28) heute = .ja) : nachRechtskraft rk none heute = some .laeuft := by
  simp [nachRechtskraft, hb, folge, h]

example : nachRechtskraft ⟨2026, 3, 2⟩ none ⟨2026, 3, 15⟩ = some .laeuft :=
  keine_sicherstellung_in_der_frist _ _ (by decide) (by decide +kernel)

/-- Ohne Entziehung bekommt der Bewilligungsinhaber die Mittel zurück, ob er jemanden benannt hat oder nicht (§ 40
    Abs 3). Ausgewiesen: entfaltet nur die Definition. -/
theorem ohne_entziehung_zurueck (benannt : Option (Datum × Wertung)) (heute : Datum) :
    verbleib .nichtEntzogen benannt heute = some .zurueck := rfl

example : verbleib .nichtEntzogen (some (⟨2026, 3, 1⟩, .nein)) ⟨2027, 3, 1⟩ = some .zurueck :=
  ohne_entziehung_zurueck _ _

end AustrianLawLean.SprengmG.Fristen
