import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Salzburger Schulorganisations-Ausführungsgesetz 1995: Aufnahme und sprengelfremder Schulbesuch (§ 23 Abs 2, § 35 Abs 2, § 35a)

Keine Rechtsauskunft. Siehe README.

Fassung: § 23 (`LSB40022824`, Gesetzesnummer `10000901`), § 35 (`LSB40021414`), § 35a (`LSB40021415`). Wortlaut aus dem RIS, Stand 2026-12-30.
§ 23 in Kraft seit 1. September 2019, § 35 und § 35a seit 1. Jänner 2019. Die früheren Fassungen (§ 35a bis 31. Dezember 2018)
sind nicht modelliert: Die Funktionen mit einem Stichtag geben vor dem Beginn der jeweiligen Fassung `none`. Die Materialien zur Novelle
sind nicht gelesen.

Modelliert: § 23 Abs 2 Z 1, Z 2 mit lit a und b (Satz 2, Personalressourcen) und Z 3 (Zulassung als Eingabe), § 35 Abs 2, § 35a Abs 1 (als Eingabe), Abs 3 Satz 1,
Abs 3 Satz 3 (Zweiwochenfrist für den Bescheidantrag), Abs 2 Satz 2 (Sollfrist des Antrags), Abs 4 Satz 1 (Fiktion),
Abs 5 (rechnerisches Ende der Frist).

Nicht modelliert: § 23 Abs 2 Z 4 (Schwerpunktschulen);
§ 35 Abs 4 (Anordnungen zur Verteilung); § 35a Abs 3 Satz 2 (Einstellung des Verfahrens), die Bewilligung selbst (Bescheid der Bildungsdirektion), der Beginn der Entscheidungsfrist (wird nicht
geprüft: „frühestens vier Monate“ nach § 35a Abs 5 ist keine Funktion); § 29 bis § 34 (Schulsprengel); § 6 und § 27 (Schulformen).
`aufnahme` setzt voraus, dass weder § 23 Abs 2 Z 4 (Wahl einer Schwerpunktmittelschule aus zwei Sprengeln, organisatorische Gründe) noch eine
Anordnung nach § 35 Abs 4 der Aufnahme entgegensteht; sonst ist `pflicht` nicht die Antwort.

## Lesarten (nicht im Wortlaut entschieden)

* **Die Fälle des § 23 Abs 2 Z 2 in § 35a Abs 1 und Abs 3.** § 35a Abs 3 nennt ‚die Fälle des § 23 Abs 2 Z 2‘. Gemeint sind die
  Kinder, deren Aufnahme nicht abgelehnt werden darf: sprengelfremd, mit lit a oder lit b und ohne Erhöhung der Personalressourcen.
  Das Modell liest den Verweis so (`aufnahmeSprengelfremd`).
* **Spannung zwischen § 23 Abs 2 Z 2 Satz 2 und Z 3.** Z 2 Satz 2 sagt, die Kinder nach lit a oder lit b seien aufzunehmen; Z 3 erlaubt die
  Ablehnung eines sprengelfremden Schülers, wenn die Bildungsdirektion den Besuch nicht nach § 35a zugelassen hat, und § 35a Abs 1 sagt
  für dieselben Kinder, die Aufnahme „bedarf“ der Zustimmung und der Bewilligung. Ohne Zulassung gibt `aufnahme` deshalb `offen` statt
  `pflicht`. Umgekehrt nennt Z 2 Satz 1 die Sprengelfremdheit auch dann als Ablehnungsgrund, wenn der Besuch zugelassen ist; für ein
  zugelassenes Kind ohne Aufnahmepflicht aus Z 2 ist das Ergebnis ebenfalls `offen`.
* **Die Fiktion sperrt ein Untersagungsgrund nicht (Wortlaut).** § 35a Abs 4 Satz 1 knüpft die Bewilligung allein daran, dass die
  Bildungsdirektion „nicht innerhalb der Frist“ untersagt. Die Untersagungsgründe (Satz 3) verpflichten die Behörde zur Untersagung;
  bleibt sie untätig, wirkt die Fiktion nach dem Wortlaut. Das Modell folgt dem Wortlaut (`bewilligungFiktiv`), die Gegenlesart (ein
  feststehender Grund hindert die Fiktion) wird im Befund genannt.
* **Beginn der Entscheidungsfrist.** § 35a Abs 5 sagt nur, die Frist beginne „frühestens vier Monate vor“ dem Schulbesuch. Der Beginn ist
  deshalb eine Eingabe.
* **Verschiebung des Fristendes.** Der Text sagt nichts über einen Werktag als Ende. `entscheidungsfristRechnerisch` ist das
  rechnerische Ende; Verschiebung bleibt offen.
* **Zählweise der Monate.** Drei Monate nach dem Beginn sind `Datum.plusMonate` (Monatsende klemmt den Tag); eine Annahme.
* **„Soll“ bei der Antragsfrist.** § 35a Abs 2 nennt eine Sollfrist (das Wort „soll“), keine Ausschlussfrist. `sollfristEingehalten`
  rechnet drei Monate rückwärts vom beabsichtigten Schulbesuch; fällt der letzte Tag auf einen freien Tag, ist die Zeit
  bis zum nächsten Werktag offen (der Text sagt nichts, rückwärts wird nicht still verschoben).
* **Zweiwochenfrist für den Bescheid.** § 35a Abs 3 Satz 3: zwei Wochen ab Zustellung der Verständigung (§ 32 Abs 2 AVG),
  Ende auf einem freien Tag rückt (§ 33 Abs 2 AVG). `bescheidantragRechtzeitig` nimmt den Tag der Einbringung (bei Post
  genügt die Aufgabe, § 33 Abs 3 AVG). Berührt die Frist den Zeitraum vom 22. März bis 30. April 2020, ist das Ergebnis
  offen.

## Geltungsbeginn

Die Fiktion (§ 35a) hat mit `bewilligungFiktivAm` eine Fassung mit Stichtag: vor dem 1. Jänner 2019 `none`. `aufnahme` hat keinen
Stichtag und gilt für § 23 in der Fassung seit 1. September 2019.

## Befunde

* **Die Fiktion setzt die Zustimmung voraus.** Ohne Zustimmung gibt `bewilligungFiktiv` nie `ja` (`fiktion_braucht_zustimmung`). Die Bewilligung
  als Akt ist nicht modelliert.
* **Die Aufnahmepflicht entfällt, sobald die Personalressourcen steigen.** Bei lit a oder lit b gilt sie nur ohne Erhöhung
  (`aufnahmeSprengelfremd`); die Erhöhung ist eine Wertung, die offen bleiben kann. Ohne Zulassung nach § 35a bleibt die Antwort offen
  (`aufnahme_lit_ohne_zulassung_offen`).
* **Wo die Aufnahme nicht abgelehnt werden darf, ist auch die Zustimmung nicht verweigerbar** (`zustimmungVerweigerbar`).
* **Wer keinen Bescheid binnen zwei Wochen verlangt, ist zu spät.** Zustellung am 2. März 2027: am 16. März rechtzeitig,
  am 17. März nicht (`bescheidantrag_grenzen`).
* **Ein Untersagungsgrund ist eine Pflicht der Behörde** (`untersagungGeboten`), nach Wortlaut keine Sperre der Fiktion (siehe Lesarten).

## Rechtsprechung

Suche im RIS am 30. Dezember 2026 (Normsuche nach dem Gesetz bei VwGH, VfGH, LVwG und OGH; die Suche unterscheidet keine Paragraphen):
keine Entscheidung zu § 23 oder § 35a gefunden. VwGH Ro 2024/15/0019 vom 2. September 2026 (zu § 14) betrifft anderes; die übrigen
Dokumente der VwGH-Liste sind nur teilweise gelesen. Die Normsuche beim LVwG ergab keinen Treffer; LVwG 405-10/1693/1/11-2026 (zu § 1
Abs 9) aus einer anderen Abfrage betrifft ebenfalls anderes. Das Modell trägt deshalb keinen Rechtssatz.

-/

-- Modultabelle: §§ 23, 35, 35a Salzburger Schulorganisations-Ausführungsgesetz 1995 (Aufnahme, Zustimmung, Fiktion der Bewilligung) | `fiktion_braucht_zustimmung`, `aufnahme_sprengelangehoerig_pflicht`

namespace AustrianLawLean.SbgSchOAG.Sprengel

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung von § 35 und § 35a (`LSB40021414`, `LSB40021415`, 1. Jänner 2019). -/
def fassungBeginn35a : Datum := ⟨2019, 1, 1⟩

/-- Gilt die Fassung von § 35 und § 35a am Stichtag? -/
def inFassung35a (stichtag : Datum) : Bool := Datum.le fassungBeginn35a stichtag

/-- Ergebnis der Aufnahme nach § 23 Abs 2 und § 35 Abs 2.
`pflicht`: die Schule muss das Kind aufnehmen. `ablehnbar`: die Ablehnung ist nach § 23 Abs 2 zulässig
(vorbehaltlich § 35a, wenn das Kind sprengelfremd ist). `offen`: die Eingaben entscheiden es nicht. -/
inductive Aufnahme where
  | pflicht
  | ablehnbar
  | offen
  deriving DecidableEq, Repr

/-- § 23 Abs 2 Z 2 Satz 2 mit lit a und lit b: ein sprengelfremdes Kind, das einen sonderpädagogischen Förderbedarf hat
(lit a) oder nach § 49 Abs 1 SchUG vom Besuch ausgeschlossen wurde (lit b), muss aufgenommen werden, wenn die Aufnahme
keine Erhöhung der zuzuweisenden Personalressourcen (§ 8a Abs 3 dritter Satz SchOG) bewirkt. `litAB` ist die Eingabe
‚fällt unter lit a oder lit b‘; `personalErhoeht` ist eine Wertung (ja, nein, offen).
    @key p23/abs2/z2/satz2 @key p23/abs2/z2/lita @key p23/abs2/z2/litb -/
def aufnahmeSprengelfremd (litAB : Bool) (personalErhoeht : Wertung.Wertung) : Aufnahme :=
  if !litAB then .ablehnbar
  else match personalErhoeht with
    | .nein => .pflicht
    | .ja => .ablehnbar
    | .offen => .offen

/-- Aufnahme eines schulpflichtigen Kindes. `schulrechtlichZulaessig`: § 23 Abs 2 Z 1 (die Aufnahmebedingungen sind erfüllt; sonst
darf abgelehnt werden). `sprengelangehoerig`: § 35 Abs 2 (das Kind gehört dem Sprengel an, dann ist es aufzunehmen). Sonst stehen
§ 23 Abs 2 Z 2 (`aufnahmeSprengelfremd`) und Z 3 (`zugelassen`: die Bildungsdirektion hat den sprengelfremden Schulbesuch nach § 35a
zugelassen) nebeneinander: Aufnahmepflicht nach Z 2 mit Zulassung ist `pflicht`, Ablehnbarkeit ohne Zulassung ist `ablehnbar`, in den
übrigen Fällen `offen` (siehe Lesarten). Angenommen ist, dass die Frage nach lit a (‚nicht in gleicher Weise‘) in `litAB` schon
beantwortet ist.
    @key p23/abs2/satz1 @key p23/abs2/z1 @key p23/abs2/z2/satz1 @key p23/abs2/z3 @key p35/abs2 -/
def aufnahme (schulrechtlichZulaessig sprengelangehoerig litAB zugelassen : Bool) (personalErhoeht : Wertung.Wertung) : Aufnahme :=
  if !schulrechtlichZulaessig then .ablehnbar
  else if sprengelangehoerig then .pflicht
  else match aufnahmeSprengelfremd litAB personalErhoeht, zugelassen with
    | .pflicht, true => .pflicht
    | .ablehnbar, false => .ablehnbar
    | _, _ => .offen

/-- § 35a Abs 3 Satz 1: der Schulerhalter der Wahlschule kann die Zustimmung verweigern, außer in den Fällen des § 23 Abs 2 Z 2
(Lesart: die Fälle mit Aufnahmepflicht). Das Argument ist das Ergebnis von `aufnahmeSprengelfremd` (die Frage stellt sich vor der
Zulassung), nur für sprengelfremde Kinder.
    @key p35a/abs3/satz1 -/
def zustimmungVerweigerbar : Aufnahme → Wertung.Wertung
  | .pflicht => .nein
  | .ablehnbar => .ja
  | .offen => .offen

/-- Die Untersagungsgründe nach § 35a Abs 4 Satz 3 Z 1 bis 3, je als Wertung. Sie sind unbestimmte Rechtsbegriffe
(erhöhte Personalressourcen, Überfüllung der Klassen, Minderung der Organisationsform); die Voreinstellung ist `.offen`. -/
structure Untersagungsgruende where
  /-- Z 1: Notwendigkeit der Erhöhung der zuzuweisenden Personalressourcen. -/
  personalressourcen : Wertung.Wertung := .offen
  /-- Z 2: Überfüllung der Klassen durch die Aufnahme in der Wahlschule. -/
  ueberfuellung : Wertung.Wertung := .offen
  /-- Z 3: Gefahr einer Minderung der Organisationsform in der Schule, deren Sprengel das Kind angehört. -/
  minderungOrganisation : Wertung.Wertung := .offen

/-- Ein Untersagungsgrund steht fest (ja), wenn einer feststeht; offen, wenn keiner feststeht und einer offen ist.
    § 35a Abs 4 Satz 3 Z 1 bis 3.
    @key p35a/abs4/satz3 @key p35a/abs4/z1 @key p35a/abs4/z2 @key p35a/abs4/z3 -/
def Untersagungsgruende.gesamt (g : Untersagungsgruende) : Wertung.Wertung :=
  Wertung.Wertung.oder g.personalressourcen (Wertung.Wertung.oder g.ueberfuellung g.minderungOrganisation)

/-- § 35a Abs 4 Satz 3: die Bildungsdirektion hat zu untersagen, wenn ein Grund feststeht. Das ist eine Pflicht der Behörde
(`ja`), keine Voraussetzung der Fiktion (siehe Lesarten). Ausgewiesen: dieselbe Wertung wie `Untersagungsgruende.gesamt`. -/
def untersagungGeboten (g : Untersagungsgruende) : Wertung.Wertung := g.gesamt

/-- § 35a Abs 4 Satz 1: die Bewilligung gilt als erteilt, wenn eine Zustimmung nach Abs 1 Z 1 vorliegt und die Bildungsdirektion
innerhalb der Frist des Abs 5 nicht untersagt. `fristOhneUntersagung` ist die Tatsache ‚innerhalb der Frist nicht untersagt‘
(`ja`), die Gegenteil-Tatsache (`nein`) oder offen (etwa bei einer Hemmung, siehe `fristOhneUntersagungMit2020`). Ohne Zustimmung
`nein`.
    @key p35a/abs4/satz1 -/
def bewilligungFiktiv (zustimmung : Bool) (fristOhneUntersagung : Wertung.Wertung) : Wertung.Wertung :=
  if !zustimmung then .nein else fristOhneUntersagung

/-- § 35a Abs 5: Entscheidungsfrist drei Monate, abweichend von § 73 AVG. Nach dem Text beginnt die Frist frühestens vier Monate
vor dem beabsichtigten Schulbesuch zu laufen, sagt aber nicht wann; `beginn` ist deshalb eine Eingabe. Das Ergebnis ist das rechnerische Ende
(Lesart: Monatsrechnung mit Klemmregel, keine Verschiebung auf einen Werktag).
    @key p35a/abs5 -/
def entscheidungsfristRechnerisch (beginn : Datum) : Datum := Datum.plusMonate beginn 3

/-- Die Frist ohne Untersagung mit der Hemmung im Frühjahr 2020: läuft die Frist (vom Beginn bis zum rechnerischen Ende) durch die Zeit
vom 22. März bis 30. April 2020, kann ihr Ende später liegen (COVID-19-VwBG). Das Modell rechnet die Hemmung nicht; ein `ja` oder
`offen` wird dann `offen`. Ein `nein` (innerhalb der Frist untersagt) bleibt: Eine Hemmung verlängert die Frist nur. Die Prüfung der Berührung ist `GrundverkehrFrist.beruehrt2020`. -/
def fristOhneUntersagungMit2020 (beginn : Datum) (ohneUntersagung : Wertung.Wertung) : Wertung.Wertung :=
  if GrundverkehrFrist.beruehrt2020 beginn (entscheidungsfristRechnerisch beginn) && ohneUntersagung != .nein then .offen
  else ohneUntersagung

/-- Die Fiktion nach § 35a Abs 4 am Stichtag: vor dem Beginn der Fassung `none`. -/
def bewilligungFiktivAm (stichtag : Datum) (zustimmung : Bool) (fristOhneUntersagung : Wertung.Wertung) :
    Option Wertung.Wertung :=
  if inFassung35a stichtag then some (bewilligungFiktiv zustimmung fristOhneUntersagung) else none

/-- § 35a Abs 3 Satz 3: Wird die Zustimmung verweigert, kann der Antragsteller innerhalb von zwei Wochen ab Zustellung der
Verständigung einen Bescheid beantragen. `zustellung`: Tag der Zustellung der Verständigung; `antrag`: Tag der Einbringung.
Vor dem Beginn der Fassung, vor der Zustellung oder wenn die Frist das Frühjahr 2020 berührt: `offen`.
    @key p35a/abs3/satz3 -/
def bescheidantragRechtzeitig (zustellung antrag : Datum) : Wertung.Wertung :=
  if Datum.lt zustellung fassungBeginn35a || Datum.lt antrag zustellung then .offen
  else
    let ende := Datum.ofTag (Fristende.werktagAvg (Datum.plusTage zustellung 14).toTag)
    if GrundverkehrFrist.beruehrt2020 zustellung ende then .offen
    else if Datum.le antrag ende then .ja else .nein

/-- Der Tag drei Monate vor `besuch` (Monatsrechnung mit Klemmregel). -/
def dreiMonateVor (besuch : Datum) : Datum :=
  let (j, m) := if 3 < besuch.monat then (besuch.jahr, besuch.monat - 3) else (besuch.jahr - 1, besuch.monat + 9)
  ⟨j, m, min besuch.tag (Datum.tageImMonat j m)⟩

/-- § 35a Abs 2 Satz 2: Der Antrag soll spätestens drei Monate vor dem beabsichtigten sprengelfremden Schulbesuch bei der
Bildungsdirektion einlangen. `ja`: Die Sollfrist ist eingehalten; `nein`: sie ist versäumt (das Gesetz nennt keine
Rechtsfolge); `offen`: Der letzte Tag ist frei und der Antrag langt bis zum nächsten Werktag ein, oder der Besuch liegt vor
der Fassung.
    @key p35a/abs2/satz2 -/
def sollfristEingehalten (besuch einlangen : Datum) : Wertung.Wertung :=
  if Datum.lt besuch fassungBeginn35a then .offen
  else
    let letzter := dreiMonateVor besuch
    if Datum.le einlangen letzter then .ja
    else if Datum.le einlangen (Datum.ofTag (Fristende.werktagAvg letzter.toTag)) then .offen
    else .nein

/-! ## Sätze -/

/-- Zweiwochenfrist: Zustellung am Dienstag, 2. März 2027: der 16. März ist rechtzeitig, der 17. März nicht. Endet sie
auf einem Samstag (Zustellung am 6. März 2027), reicht der Montag, 22. März, der Dienstag nicht. -/
theorem bescheidantrag_grenzen :
    bescheidantragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧
    bescheidantragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein ∧
    bescheidantragRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = .ja ∧
    bescheidantragRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 23⟩ = .nein ∧
    bescheidantragRechtzeitig ⟨2018, 3, 2⟩ ⟨2018, 3, 3⟩ = .offen ∧
    bescheidantragRechtzeitig ⟨2020, 3, 20⟩ ⟨2020, 3, 25⟩ = .offen ∧
    bescheidantragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = .offen ∧
    bescheidantragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧
    bescheidantragRechtzeitig ⟨2019, 1, 1⟩ ⟨2019, 1, 1⟩ = .ja := by
  decide +kernel

/-- Sollfrist: Schulbesuch ab 6. September 2027: Der 6. Juni 2027 ist ein Sonntag, bis zum Montag, 7. Juni, offen, am
8. Juni versäumt, am 4. Juni eingehalten. -/
theorem sollfrist_grenzen :
    sollfristEingehalten ⟨2027, 9, 6⟩ ⟨2027, 6, 4⟩ = .ja ∧
    sollfristEingehalten ⟨2027, 9, 6⟩ ⟨2027, 6, 6⟩ = .ja ∧
    sollfristEingehalten ⟨2027, 9, 6⟩ ⟨2027, 6, 7⟩ = .offen ∧
    sollfristEingehalten ⟨2027, 9, 6⟩ ⟨2027, 6, 8⟩ = .nein ∧
    sollfristEingehalten ⟨2027, 1, 31⟩ ⟨2026, 10, 31⟩ = .ja ∧
    sollfristEingehalten ⟨2027, 5, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    sollfristEingehalten ⟨2018, 9, 3⟩ ⟨2018, 1, 1⟩ = .offen ∧
    sollfristEingehalten ⟨2019, 1, 1⟩ ⟨2018, 10, 1⟩ = .ja ∧
    dreiMonateVor ⟨2027, 2, 15⟩ = ⟨2026, 11, 15⟩ ∧ dreiMonateVor ⟨2027, 3, 15⟩ = ⟨2026, 12, 15⟩ ∧
    dreiMonateVor ⟨2027, 4, 15⟩ = ⟨2027, 1, 15⟩ ∧ dreiMonateVor ⟨2027, 5, 31⟩ = ⟨2027, 2, 28⟩ := by
  decide +kernel


/-- Ein sprengelfremdes Kind mit lit a, zugelassen und ohne Erhöhung der Personalressourcen, muss aufgenommen werden. -/
theorem aufnahme_pflicht_beispiel :
    aufnahme true false true true .nein = .pflicht := by decide

/-- Dieselbe Lage ohne Zulassung nach § 35a: offen (Z 2 Satz 2 gegen Z 3). -/
theorem aufnahme_lit_ohne_zulassung_offen :
    aufnahme true false true false .nein = .offen := by decide

/-- Ohne Zulassung, und die Personalressourcen steigen: die Ablehnung ist zulässig. -/
theorem aufnahme_ablehnbar_bei_personalerhoehung :
    aufnahme true false true false .ja = .ablehnbar := by decide

/-- Ein zugelassenes Kind ohne lit a oder b: Z 2 und Z 3 gehen auseinander, offen. -/
theorem aufnahme_zugelassen_ohne_lit_offen :
    aufnahme true false false true .nein = .offen := by decide

/-- Gehört das Kind dem Sprengel an, gilt die Aufnahmepflicht des § 35 Abs 2, auch ohne lit a oder b und ohne Zulassung. -/
theorem aufnahme_sprengelangehoerig_pflicht (z : Bool) (p : Wertung.Wertung) :
    aufnahme true true false z p = .pflicht := by
  cases z <;> cases p <;> decide

/-- Ausgewiesen (Entfaltung von `zustimmungVerweigerbar`): die Verweigerung der Zustimmung ist genau bei den Kindern mit
Aufnahmepflicht ausgeschlossen. -/
theorem zustimmung_verweigerbar_nein_gdw (a : Aufnahme) :
    zustimmungVerweigerbar a = .nein ↔ a = .pflicht := by
  cases a <;> decide

/-- Ohne Zustimmung gibt es keine Fiktion, egal was sonst feststeht. -/
theorem fiktion_braucht_zustimmung (f : Wertung.Wertung) :
    bewilligungFiktiv false f = .nein := by
  simp [bewilligungFiktiv]

/-- Beispiel: Zustimmung, und die Frist läuft ohne Untersagung ab: die Bewilligung gilt als erteilt. -/
theorem bewilligungFiktiv_beispiel_eintritt :
    bewilligungFiktiv true .ja = .ja := by
  decide

/-- Beispiel: die Bildungsdirektion hat innerhalb der Frist untersagt: keine Fiktion. -/
theorem bewilligungFiktiv_beispiel_untersagt :
    bewilligungFiktiv true .nein = .nein := by
  decide

/-- Beispiel: ein Untersagungsgrund steht fest (Überfüllung); er verpflichtet zur Untersagung. -/
theorem untersagung_geboten_beispiel :
    untersagungGeboten { personalressourcen := .nein, ueberfuellung := .ja, minderungOrganisation := .nein } = .ja := by
  decide

/-- Frist vom 30. November 2027 aus gerechnet: drei Monate, die Monatsklemme ergibt den 29. Februar 2028. -/
theorem entscheidungsfrist_beispiel_schaltjahr :
    entscheidungsfristRechnerisch ⟨2027, 11, 30⟩ = ⟨2028, 2, 29⟩ := by
  decide

/-- Frist ab 1. März 2027: rechnerisches Ende 1. Juni 2027. Ob es auf einen Werktag fällt, ist nicht gerechnet. -/
theorem entscheidungsfrist_beispiel_juni :
    entscheidungsfristRechnerisch ⟨2027, 3, 1⟩ = ⟨2027, 6, 1⟩ := by
  decide

/-- Eine Frist, die im Frühjahr 2020 läuft, ist offen, auch wenn sonst nichts dagegen spricht. -/
theorem frist_2020_offen :
    fristOhneUntersagungMit2020 ⟨2020, 3, 1⟩ .ja = .offen := by
  decide

/-- Eine Untersagung in der Frist bleibt auch 2020 eine Untersagung. -/
theorem frist_2020_nein_bleibt :
    fristOhneUntersagungMit2020 ⟨2020, 3, 1⟩ .nein = .nein := by
  decide

/-- Vor dem Beginn der Fassung ist die Fiktion nicht beurteilt. -/
theorem fiktion_am_stichtag_vor_fassung :
    bewilligungFiktivAm ⟨2018, 12, 31⟩ true .ja = none := by
  decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p23/abs1/satz1: Allgemeiner Zugang ohne eigene Rechnung.
@nicht-modelliert p23/abs1/satz2: Geschlechtergetrennte Schulen, keine Frage der Aufnahme nach Sprengel.
@nicht-modelliert p23/abs2/z4: Wahl der Schwerpunktmittelschule bei zwei Sprengeln mit organisatorischen Gründen (siehe Kopf).
@nicht-modelliert p23/abs3: Anhörung des Schulerhalters vor einer Geschlechtertrennung.
@nicht-modelliert p35/abs1: Sprengelangehörigkeit ist Eingabe `sprengelangehoerig`.
@nicht-modelliert p35/abs3: Aufgehoben.
@nicht-modelliert p35/abs4/satz1: Verordnung über die Verteilung der Schulkinder (siehe Kopf).
@nicht-modelliert p35/abs4/satz2: Bindung des Schulerhalters an diese Verordnung.
@nicht-modelliert p35a/abs1: Zustimmung und Bewilligung als Erfordernisse sind nicht als eigener Ausgang gerechnet; die Zustimmung ist Eingabe von `bewilligungFiktiv`.
@nicht-modelliert p35a/abs1/z1: Zustimmung als Eingabe, siehe Abs 4.
@nicht-modelliert p35a/abs1/z2: Die Bewilligung selbst ist ein Bescheid der Bildungsdirektion; gerechnet ist nur ihre Fiktion (Abs 4).
@nicht-modelliert p35a/abs2/satz1: Antragsrecht der Erziehungsberechtigten; der Zeitpunkt des Einlangens ist Eingabe von `sollfristEingehalten`.
@nicht-modelliert p35a/abs2/satz3: Anhörung des Schulerhalters: Verfahrensschritt; seine Zustimmung ist Eingabe.
@nicht-modelliert p35a/abs3/satz2: Formlose Einstellung des Verfahrens ist nicht modelliert.
@nicht-modelliert p35a/abs4/satz2: Ausstellung der Bescheinigung ohne Wirkung auf die Fiktion.
-/

end AustrianLawLean.SbgSchOAG.Sprengel
