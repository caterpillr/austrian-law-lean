import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Salzburger Schulorganisations-Ausführungsgesetz 1995: ganztägige Schulformen, Deutschförderung und Sommerschule (§§ 14, 24, 25, 27)

Keine Rechtsauskunft. Siehe README.

Fassung: § 14 (`LSB40022820`, seit 1. September 2019), § 24 (`LSB40024055`, seit 1. September 2020), § 25
(`LSB40025993`, seit 13. September 2021, rückwirkend nach § 60 Abs 1), § 27 (`LSB40021404`, seit 1. Jänner 2019).
Gesetzesnummer `10000901`, Wortlaut aus dem RIS, Stand 2026-12-30.

Modelliert: § 27 Abs 2 Satz 3 und 4 (schulübergreifende Führung), Abs 3 (verschränkte Abfolge), Abs 4 Satz 1 bis 6 (Mindestzahlen),
Abs 7 Satz 2 (Meldung der Anmeldungen), § 24 Abs 2 und 3 (Deutschförderklassen und -kurse), § 25 (Sommerschule), § 14 Abs 3 Satz 2
(Bewilligung der ganztägigen Schulform).

Nicht modelliert: § 14 Abs 2 Satz 3 (ganztägige Schulform ‚unter Bedachtnahme auf andere regionale Betreuungsangebote‘); § 27 Abs 1, Abs 2 Satz 1 und 2, Abs 7 Satz 1 (Information der Erziehungsberechtigten ‚vor Ende der Anmeldemöglichkeit‘,
ohne eigene Rechtsfolge); § 27 Abs 4 Satz 5 und 6 zur Ausnahme mit Genehmigung der Ausnahme (nur als Ausgang `ausnahmeMoeglich`, die Stundenzahl des
Bundes ist nicht geprüft); § 24 Abs 1; § 14 Abs 1, Abs 2 Satz 1, 2 und 4, Abs 3 Satz 1, Abs 4 und 5; § 25 Satz 1 (Zustimmung von
Bildungsdirektion und Schulerhalter).

## Zuordnung der nicht modellierten Stellen

@nicht-modelliert p14/abs1: Zuständigkeit und Zielbestimmung der Standorte, nicht Teil des Pakets
@nicht-modelliert p14/abs2: Voraussetzungen der Festlegung samt anderen regionalen Betreuungsangeboten (Satz 3): Abwägung mit Verweisen, nicht Teil des Pakets
@nicht-modelliert p14/abs4: Verfahren der Festlegung, nicht Teil des Pakets
@nicht-modelliert p14/abs5: nicht Teil des Pakets
@nicht-modelliert p14/abs3/satz1: gebundene Bewilligung zur Errichtung; die Errichtungsvoraussetzungen (§§ 4, 7, 10, 13) sind nicht modelliert, ob die Bewilligung zu erteilen ist, beantwortet das Modell daher nicht
@nicht-modelliert p24/abs2/satz3: integrativer Unterricht bei ‚zu geringer‘ Schülerzahl; der Text nennt die Zahl nicht, deshalb bleibt unter acht `offen`
@nicht-modelliert p24/abs3/satz3: sechs Wochenstunden parallel in Deutschförderkursen; ein fester Unterrichtsumfang ohne Eingabe, der für jeden Kurs gilt
@nicht-modelliert p24/abs3/satz4: integrativer Unterricht bei ‚zu geringer‘ Schülerzahl im Kurs; wie bei Abs 2 ohne Zahl
@nicht-modelliert p27/abs2/satz1: Befugnis (‚können‘), Gruppen über Klassen, Stufen, Schulen und Schularten zu bilden; keine Pflicht, keine Gruppengröße
@nicht-modelliert p27/abs2/satz2: Erlaubnis, die Tagesbetreuung bei getrennter Abfolge auch an Nachmittagen zu nutzen; sie verbietet andere Zeiten nicht
@nicht-modelliert p27/abs4/satz5: Beispiel zur Ausnahme des Satz 4 (sonderpädagogischer Förderbedarf); kein eigener Tatbestand
@nicht-modelliert p27/abs4/satz6: Genehmigung der Bildungsdirektion für die Ausnahme; `ausnahmeMoeglich` ist keine Bewilligung, sie scheitert, wenn die Lehrerstunden des Bundes überschritten würden
@nicht-modelliert p27/abs7/satz1: Informationspflicht vor Ende der Anmeldemöglichkeit ohne eigene Rechtsfolge; die Mindestzahl hängt davon nicht ab
@nicht-modelliert p24/abs1: Aufgabe der Förderung mit Verweisen auf das Schulunterrichtsgesetz; die Testergebnisse sind Eingaben anderer Behörden
@nicht-modelliert p25/t1/satz1: Zustimmungserfordernis; die Zustimmungen sind Akte der Bildungsdirektion und des Schulerhalters
@nicht-modelliert p27/abs1: nicht Teil des Pakets
@nicht-modelliert p27/abs5: nicht Teil des Pakets
@nicht-modelliert p27/abs6: nicht Teil des Pakets

## Lesarten (nicht im Wortlaut entschieden)

* **‚auch bei schulartenübergreifender Führung ab 12‘ (§ 27 Abs 4 Satz 1).** Die Zahl 12 setzt nach dem Modell voraus, dass sonst keine
  schulische Tagesbetreuung zustande käme. Ob sie außerdem die schulartenübergreifende Führung verlangt (‚auch bei‘ könnte beides heißen),
  ist offen: Ohne schulartenübergreifende Führung sind 12 bis 14 Anmeldungen `offen`.
* **Mindestzahl an drei Tagen.** Satz 3 nennt die Regel für die tageweise Anmeldung. Bei Anmeldung für die ganze Woche ist die Zahl an
  allen Tagen gleich; deshalb zählt dieselbe Liste der Anmeldungen je Tag.
* **Sonderschulen.** Satz 2 nennt 4 als Mindestzahl; die Ausnahme zur Zahl 12 (Satz 1) spielt dort keine Rolle.
* **Zustimmung je Kind.** § 27 Abs 3 nennt ‚die Erziehungsberechtigten von mindestens zwei Drittel der betroffenen Schüler‘. Gezählt
  werden deshalb die Schüler, deren Erziehungsberechtigte zustimmen, nicht die Personen.
* **‚Betroffene Lehrer‘** sind nicht definiert; ihre Zahl ist eine Eingabe.
* **Deutschförderung unter acht Schülern.** ‚jedenfalls ab‘ acht ist hinreichend, nicht notwendig. ‚Bei einer zu geringen
  Schülerzahl‘ ordnet integrativen Unterricht an, nennt aber keine Zahl. Unter acht ist deshalb `offen`, ob eine Klasse bzw.
  ein Kurs zu führen ist oder integrativ unterrichtet wird; fest steht nur, dass die Pflicht aus der Achterregel nicht besteht.
* **30. April (§ 27 Abs 7 Satz 2).** Ist der 30. April ein Samstag, Sonntag oder Feiertag, sind die Tage bis zum nächsten Werktag `offen`
  (der Text sagt nichts über eine Verschiebung). Ebenso der 10. Mai (Abs 2 Satz 4).
* **Sommerschule und die Schulstufe.** ‚bis einschließlich der 8. Schulstufe höchstens 15‘: darüber nennt der Text keine Höchstzahl.

* **Frühjahr 2020.** Die Termine 30. April und 10. Mai sind feste Jahrestermine für Meldungen der Schulerhalter, keine laufende
  Frist ab einem Ereignis; die Fristenhemmung nach den COVID-19-Gesetzen wird nicht angewendet (Lesart).

## Geltungsbeginn

Jede Funktion mit Stichtag gibt vor dem Beginn der jeweiligen Fassung `none`; die früheren Fassungen sind nicht modelliert. § 24 gilt
seit 1. September 2018 mit denselben Zahlen (`LSB40021400`, gelesen; dort fehlt in Abs 3 nur die Verweisung auf § 18 Abs 15 SchUG), § 25
seit 13. September 2021 rückwirkend (§ 60 Abs 1); ob die Sommerschule vor der Kundmachung der LGBl Nr 49/2022 nach dieser Fassung zu
behandeln war, ist für die Tage bis dahin nicht geprüft.

## Befunde

* **Fünfzehn ist nicht die einzige Zahl.** Eine Tagesbetreuung ist ab 15 Anmeldungen einzurichten, ohne sonstige Betreuung bei
  schulartenübergreifender Führung schon ab 12, an Sonderschulen ab 4 (`mindestzahl_tabelle`).
* **An drei Tagen genügt.** Die Mindestzahl muss an drei Tagen der Woche erreicht sein; an einem Tag reicht nur auf Antrag des
  Schulerhalters zu einem ‚kann‘ (`tagesbetreuung_drei_tage`).
* **Zwei Drittel sind aufzurunden.** In einer Klasse mit 25 Kindern braucht die verschränkte Form die Zustimmung für 17 Kinder; 16
  genügen nicht (`verschraenkt_grenzen`).

## Rechtsprechung

VwGH 2. September 2026, Ro 2024/15/0019 (zum Abgabenrecht und zu § 14 Abs 2 des Gesetzes), berührt die Schwelle von 15 Anmeldungen nur
als Auslegung von § 8d Abs 3 SchOG und trägt keinen Rechtssatz zu den hier modellierten Stellen. Suche im RIS am 30. Dezember 2026
(Normsuche nach dem Gesetz): zu §§ 24, 25 und 27 keine Entscheidung gefunden.

-/

-- Modultabelle: §§ 14, 24, 25, 27 Salzburger Schulorganisations-Ausführungsgesetz 1995 (ganztägige Schulformen, Deutschförderung, Sommerschule) | `tagesbetreuung_drei_tage`, `verschraenkt_grenzen`

namespace AustrianLawLean.SbgSchOAG.Ganztag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung von § 27 (`LSB40021404`). -/
def fassung27 : Datum := ⟨2019, 1, 1⟩

/-- Beginn der Fassung von § 14 (`LSB40022820`). -/
def fassung14 : Datum := ⟨2019, 9, 1⟩

/-- Beginn der Regeln von § 24, gleich in `LSB40021400` (ab 1. September 2018) und `LSB40024055` (ab 1. September 2020). -/
def fassung24 : Datum := ⟨2018, 9, 1⟩

/-- Beginn der Fassung von § 25 (`LSB40025993`, rückwirkend nach § 60 Abs 1). -/
def fassung25 : Datum := ⟨2021, 9, 13⟩

/-- Die Mindestzahl nach § 27 Abs 4 Satz 1 und 2 und ob das Gesetz sie entscheidet. `sonstKeine`: ohne die Zahl 12 käme keine
schulische Tagesbetreuung zustande. `uebergreifend`: schulartenübergreifende Führung. `none`, wenn nach den Lesarten nicht entschieden
ist, ob 12 genügt (sonst keine Betreuung, aber keine übergreifende Führung).
    @key p27/abs4/satz1 @key p27/abs4/satz2 -/
def mindestzahl (sonderschule sonstKeine uebergreifend : Bool) : Option Nat :=
  if sonderschule then some 4
  else if !sonstKeine then some 15
  else if uebergreifend then some 12
  else none

/-- Die Anmeldungen je Tag der Schulwoche, ein bis sechs Tage. -/
def wocheGueltig (anmeldungen : List Nat) : Bool := !anmeldungen.isEmpty && anmeldungen.length ≤ 6

/-- § 27 Abs 4 Satz 3 und 4: die Zahl der Tage einer Woche, an denen die Mindestzahl `min` erreicht ist. -/
def tageErreicht (min : Nat) (anmeldungen : List Nat) : Nat := (anmeldungen.filter (fun n => decide (min ≤ n))).length

/-- Ausgang zur Tagesbetreuung. `einzurichten`: die Pflicht nach Satz 1 (vorbehaltlich Lehrerstunden und Räumen nach § 14 Abs 3).
`aufAntrag`: nach Satz 4 kann sie auf Antrag des Schulerhalters eingerichtet werden. `ausnahmeMoeglich`: nach Satz 5 und 6 kommt nur
die Ausnahme mit Zustimmung des Schulerhalters und Genehmigung der Bildungsdirektion in Betracht. `offen`: die Mindestzahl ist nach den
Lesarten nicht entschieden. -/
inductive Betreuung where
  | einzurichten
  | aufAntrag
  | ausnahmeMoeglich
  | offen
  deriving DecidableEq, Repr

/-- Ausgang bei bekannter Mindestzahl: Tage mit erreichter Zahl und ein Antrag des Schulerhalters.
    @key p27/abs4/satz3 @key p27/abs4/satz4 -/
def betreuungNachTagen (tage : Nat) (antragSchulerhalter : Bool) : Betreuung :=
  if 3 ≤ tage then .einzurichten
  else if 1 ≤ tage && antragSchulerhalter then .aufAntrag
  else .ausnahmeMoeglich

/-- § 27 Abs 4: die Tagesbetreuung am `stichtag`. Wo die Mindestzahl offen ist (12 ohne übergreifende Führung), entscheiden die
Zahlen 12 und 15 gemeinsam: stimmen beide überein, gilt das Ergebnis, sonst `offen`. `none`: unmögliche Woche oder Stichtag vor der
Fassung.
    @key p27/abs4/satz1 -/
def tagesbetreuung (stichtag : Datum) (sonderschule sonstKeine uebergreifend : Bool) (anmeldungen : List Nat)
    (antragSchulerhalter : Bool) : Option Betreuung :=
  if !Datum.le fassung27 stichtag then none
  else if !wocheGueltig anmeldungen then none
  else match mindestzahl sonderschule sonstKeine uebergreifend with
    | some m => some (betreuungNachTagen (tageErreicht m anmeldungen) antragSchulerhalter)
    | none =>
      let a := betreuungNachTagen (tageErreicht 12 anmeldungen) antragSchulerhalter
      let b := betreuungNachTagen (tageErreicht 15 anmeldungen) antragSchulerhalter
      some (if a = b then a else .offen)

/-- § 27 Abs 2 Satz 3: eine Schule kann als schulübergreifende ganztägige Schule geführt werden, wenn in mehreren benachbarten
Schulen zusammen die Zahl 15, im Ausnahmefall des Abs 4 Satz 1 die Zahl 12 erreicht wird und kein anderes Angebot besteht.
`anmeldungenJeSchule` sind die Anmeldungen der benachbarten Schulen. Das Ergebnis `true` sagt nur, dass diese Voraussetzungen erfüllt
sind (notwendig für das ‚kann‘). `none`: Stichtag vor der Fassung. Ob dafür die Zahl auch an drei Tagen erreicht sein muss (Abs 4 Satz 3), ist nicht abgebildet: Die
Eingaben sind die maßgeblichen Zahlen je Schule.
    @key p27/abs2/satz3 -/
def uebergreifendErfordernisse (stichtag : Datum) (ausnahmefall : Bool) (anmeldungenJeSchule : List Nat)
    (anderesAngebot : Bool) : Option Bool :=
  if !Datum.le fassung27 stichtag then none else some (decide (2 ≤ anmeldungenJeSchule.length) && decide ((if ausnahmefall then 12 else 15) ≤ anmeldungenJeSchule.sum)
    && !anderesAngebot)

/-- Die Angaben zur verschränkten Abfolge nach § 27 Abs 3 für eine Klasse und ein Schuljahr. -/
structure Verschraenkt where
  /-- Zahl der Schüler der Klasse. -/
  schueler : Nat
  /-- davon für die Tagesbetreuung während der ganzen Woche angemeldet. -/
  ganzeWocheAngemeldet : Nat
  /-- davon mit Zustimmung der Erziehungsberechtigten. -/
  schuelerMitZustimmung : Nat
  /-- Zahl der betroffenen Lehrer. -/
  lehrer : Nat
  /-- davon zustimmend. -/
  lehrerZustimmend : Nat
  /-- Die Zustimmungen liegen schriftlich vor. -/
  schriftlich : Bool
  /-- Die Zustimmungen gelten für dieses Schuljahr (§ 27 Abs 3 Satz 2). -/
  fuerDiesesSchuljahr : Bool
  deriving Repr

/-- Zwei Drittel: `zustimmend` von `gesamt`. -/
def zweiDrittel (zustimmend gesamt : Nat) : Bool := decide (2 * gesamt ≤ 3 * zustimmend)

/-- § 27 Abs 3: die Erfordernisse der Klasse mit verschränkter Abfolge (notwendig, nicht hinreichend). `none`: unmögliche Zahlen
(mehr Zustimmende als Personen, leere Klasse, keine Lehrer) oder Stichtag vor der Fassung.
    @key p27/abs3 -/
def verschraenktErfordernisse (stichtag : Datum) (k : Verschraenkt) : Option Bool :=
  if !Datum.le fassung27 stichtag then none
  else if k.schueler = 0 || k.lehrer = 0 || k.schueler < k.ganzeWocheAngemeldet || k.schueler < k.schuelerMitZustimmung
      || k.lehrer < k.lehrerZustimmend then none
  else some (decide (k.ganzeWocheAngemeldet = k.schueler) && zweiDrittel k.schuelerMitZustimmung k.schueler
    && zweiDrittel k.lehrerZustimmend k.lehrer && k.schriftlich && k.fuerDiesesSchuljahr)

/-- § 14 Abs 3 Satz 2: die Bewilligung zur Festlegung als ganztägige Schulform kann nur erteilt werden, wenn die personellen
(Lehrerstunden des Bundes) und die örtlichen, insbesondere räumlichen Voraussetzungen gegeben sind. `nein` steht fest, wenn eine fehlt;
sind beide gegeben, bleibt `offen` (der Text sagt ‚kann nur‘).
    @key p14/abs3/satz2 -/
def bewilligungGanztag (stichtag : Datum) (personell oertlich : Wertung) : Option Wertung :=
  if !Datum.le fassung14 stichtag then none
  else match Wertung.und personell oertlich with
    | .nein => some .nein
    | _ => some .offen

/-- Letzter Tag der Meldung der Anmeldungen (§ 27 Abs 7 Satz 2: 30. April) und der Festlegung der Schule (Abs 2 Satz 4: 10. Mai):
`ja` bis zum Tag, die Tage bis zum nächsten Werktag nach einem freien Tag `offen`, danach `nein`. -/
def terminEingehalten (termin tag : Datum) : Wertung :=
  if Datum.le tag termin then .ja
  else if tag.toTag ≤ Grundlagen.Fristende.werktagAvg termin.toTag then .offen
  else .nein

/-- § 27 Abs 7 Satz 2: die Zahl der Anmeldungen ist der Bildungsdirektion bis spätestens 30. April bekannt zu geben (`jahr`: das
Jahr des 30. April, `tag`: Tag der Bekanntgabe). `none`: Stichtag vor der Fassung.
    @key p27/abs7/satz2 -/
def anmeldungenGemeldet (jahr : Nat) (tag : Datum) : Option Wertung :=
  if !Datum.le fassung27 ⟨jahr, 4, 30⟩ then none
  else some (terminEingehalten ⟨jahr, 4, 30⟩ tag)

/-- § 27 Abs 2 Satz 4: nur bei schul- oder schulartenübergreifender Führung (‚In diesem Fall‘) bestimmen die Schulerhalter bis zum 10. Mai,
welche Schule ganztägig geführt wird.
    @key p27/abs2/satz4 -/
def standortBestimmt (jahr : Nat) (tag : Datum) : Option Wertung :=
  if !Datum.le fassung27 ⟨jahr, 5, 10⟩ then none
  else some (terminEingehalten ⟨jahr, 5, 10⟩ tag)

/-- Die Art der Deutschförderung nach § 24 Abs 2 und 3 bei einer Zahl von Schülern. -/
inductive Foerderung where
  /-- Klasse (Abs 2) bzw. Kurs (Abs 3) ist einzurichten. -/
  | einzurichten
  /-- Keine Pflicht aus der Achterregel; ob die Schülerzahl ‚zu gering‘ ist, sagt der Text nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Satz 1 und Abs 3 Satz 1: ab acht Schülern ist einzurichten, auch klassen-, schulstufen- oder schulartübergreifend.
    Darunter `offen` (siehe Lesarten im Kopf).
    @key p24/abs2/satz1 @key p24/abs3/satz1 -/
def foerderung (stichtag : Datum) (schueler : Nat) : Option Foerderung :=
  if !Datum.le fassung24 stichtag then none
  else some (if 8 ≤ schueler then .einzurichten else .offen)

/-- § 24 Abs 2 Satz 2: eine Deutschförderklasse dauert ein Semester und ist höchstens vier Mal zu besuchen. `bisher` zählt die
bereits besuchten Semester; `false` heißt: kein weiterer Besuch. `true` sagt nur, dass die Höchstzahl nicht erreicht
ist: Die Klasse endet schon früher, sobald die Testergebnisse Kurs oder Regelunterricht erlauben (nicht gerechnet).
`none`: Stichtag vor der Fassung.
    @key p24/abs2/satz2 -/
def hoechstzahlSemesterNichtErreicht (stichtag : Datum) (bisher : Nat) : Option Bool :=
  if !Datum.le fassung24 stichtag then none else some (decide (bisher < 4))

/-- § 24 Abs 3 Satz 2: ein Deutschförderkurs dauert ein oder höchstens zwei Unterrichtsjahre (zwei bis vier Semester); nach Erreichen der
Sprachkompetenz (`kompetenzErreicht`) kann er auch nach kürzerer Dauer beendet werden. Gemeint ist die Dauer eines beendeten Kurses. `none`: Stichtag vor der
Fassung.
    @key p24/abs3/satz2 -/
def kursDauerZulaessig (stichtag : Datum) (semester : Nat) (kompetenzErreicht : Bool) : Option Bool :=
  if !Datum.le fassung24 stichtag then none
  else some (decide (semester ≤ 4) && (kompetenzErreicht || decide (2 ≤ semester)))

/-- § 25 Satz 2: die Bildungsdirektion darf die Zustimmung zur Sommerschule nur erteilen, wenn zumindest sechs Schüler bis zum Ende
des Unterrichtsjahres angemeldet sind. `nein` darunter, sonst `offen` (der Text sagt ‚darf nur‘; die Zustimmung selbst und die des
Schulerhalters sind nicht modelliert).
    @key p25/t1/satz2 -/
def sommerschuleZustimmung (stichtag : Datum) (angemeldet : Nat) : Option Wertung :=
  if !Datum.le fassung25 stichtag then none
  else some (if angemeldet < 6 then .nein else .offen)

/-- § 25 Satz 3: Größe einer Gruppe oder eines Kurses: mindestens sechs, bis einschließlich der 8. Schulstufe höchstens 15.
    @key p25/t1/satz3 -/
def sommerGruppenGroesse (stichtag : Datum) (schueler schulstufe : Nat) : Option Bool :=
  if !Datum.le fassung25 stichtag then none
  else some (decide (6 ≤ schueler) && (decide (8 < schulstufe) || decide (schueler ≤ 15)))

/-! ## Sätze -/

example : tageErreicht 15 [15, 14] ≤ tageErreicht 12 [15, 14] := by decide

/-- § 27 Abs 4: die Mindestzahlen 15, 12 und 4 (ausgewiesen: ergibt sich aus der Definition). -/
theorem mindestzahl_tabelle (u s : Bool) :
    mindestzahl false false u = some 15 ∧ mindestzahl false true true = some 12 ∧ mindestzahl true s u = some 4
      ∧ mindestzahl false true false = none := by
  cases u <;> cases s <;> decide

/-- Eine niedrigere Schwelle erreicht mindestens so viele Tage wie eine höhere. -/
theorem tageErreicht_antiton_schwelle (m n : Nat) (h : m ≤ n) (l : List Nat) : tageErreicht n l ≤ tageErreicht m l := by
  unfold tageErreicht
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.filter_cons]
    by_cases ha : n ≤ a
    · have hm : m ≤ a := Nat.le_trans h ha
      simp [ha, hm]
      exact ih
    · by_cases hm : m ≤ a
      · simp [ha, hm]
        omega
      · simp [ha, hm]
        exact ih

/-- § 27 Abs 4 Satz 1 und 3: wird die Mindestzahl an drei Tagen erreicht, ist einzurichten; an nur zwei Tagen kommt es auf den
Antrag an. -/
theorem tagesbetreuung_drei_tage (stichtag : Datum) (h : Datum.le fassung27 stichtag = true) (antrag : Bool) :
    tagesbetreuung stichtag false false false [15, 15, 15, 0, 0] antrag = some .einzurichten
      ∧ tagesbetreuung stichtag false false false [15, 15, 14, 14, 14] true = some .aufAntrag
      ∧ tagesbetreuung stichtag false false false [15, 15, 14, 14, 14] false = some .ausnahmeMoeglich := by
  refine ⟨?_, ?_, ?_⟩
  · cases antrag <;> simp [tagesbetreuung, h, wocheGueltig, mindestzahl, tageErreicht, betreuungNachTagen]
  · simp [tagesbetreuung, h, wocheGueltig, mindestzahl, tageErreicht, betreuungNachTagen]
  · simp [tagesbetreuung, h, wocheGueltig, mindestzahl, tageErreicht, betreuungNachTagen]

example : tagesbetreuung ⟨2026, 9, 1⟩ false false false [15, 15, 15, 15, 15] false = some .einzurichten := by decide +kernel
example : tagesbetreuung ⟨2026, 9, 1⟩ false false false [14, 14, 14, 14, 14] true = some .ausnahmeMoeglich := by decide +kernel
example : tagesbetreuung ⟨2026, 9, 1⟩ false true true [12, 12, 12, 0, 0] false = some .einzurichten := by decide +kernel
example : tagesbetreuung ⟨2026, 9, 1⟩ false true true [11, 11, 11, 11, 11] false = some .ausnahmeMoeglich := by decide +kernel
/-- Sonst keine Betreuung, ohne übergreifende Führung: 13 Anmeldungen bleiben offen, 15 genügen. -/
example : tagesbetreuung ⟨2026, 9, 1⟩ false true false [13, 13, 13, 13, 13] false = some .offen := by decide +kernel
example : tagesbetreuung ⟨2026, 9, 1⟩ false true false [15, 15, 15, 15, 15] false = some .einzurichten := by decide +kernel
example : tagesbetreuung ⟨2026, 9, 1⟩ true false false [4, 4, 4, 0, 0] false = some .einzurichten := by decide +kernel
example : tagesbetreuung ⟨2026, 9, 1⟩ true false false [3, 3, 3, 3, 3] true = some .ausnahmeMoeglich := by decide +kernel
example : tagesbetreuung ⟨2018, 12, 31⟩ false false false [20] false = none := by decide +kernel
example : tagesbetreuung ⟨2019, 1, 1⟩ false false false [20] false = some .ausnahmeMoeglich := by decide +kernel
example : tagesbetreuung ⟨2026, 9, 1⟩ false false false [] false = none := by decide +kernel

/-- Die Zahlen der benachbarten Schulen werden zusammengezählt; 14 genügen nur im Ausnahmefall. -/
theorem uebergreifend_grenzen :
    uebergreifendErfordernisse ⟨2026, 9, 1⟩ false [8, 7] false = some true
      ∧ uebergreifendErfordernisse ⟨2026, 9, 1⟩ false [7, 7] false = some false
      ∧ uebergreifendErfordernisse ⟨2026, 9, 1⟩ true [6, 6] false = some true
      ∧ uebergreifendErfordernisse ⟨2026, 9, 1⟩ true [6, 5] false = some false
      ∧ uebergreifendErfordernisse ⟨2026, 9, 1⟩ false [15] false = some false
      ∧ uebergreifendErfordernisse ⟨2026, 9, 1⟩ false [8, 7] true = some false
      ∧ uebergreifendErfordernisse ⟨2018, 12, 31⟩ false [8, 7] false = none := by decide +kernel

/-- Muster: Klasse mit `n` Kindern, alle ganzwöchig angemeldet, `z` Zustimmungen, drei Lehrer, zwei davon zustimmend. -/
def musterKlasse (n z : Nat) : Verschraenkt :=
  { schueler := n, ganzeWocheAngemeldet := n, schuelerMitZustimmung := z, lehrer := 3, lehrerZustimmend := 2,
    schriftlich := true, fuerDiesesSchuljahr := true }

/-- § 27 Abs 3: bei 25 Kindern genügen 17 Zustimmungen, 16 nicht; bei 30 genügen 20, 19 nicht. -/
theorem verschraenkt_grenzen :
    verschraenktErfordernisse ⟨2026, 9, 1⟩ (musterKlasse 25 17) = some true
      ∧ verschraenktErfordernisse ⟨2026, 9, 1⟩ (musterKlasse 25 16) = some false
      ∧ verschraenktErfordernisse ⟨2026, 9, 1⟩ (musterKlasse 30 20) = some true
      ∧ verschraenktErfordernisse ⟨2026, 9, 1⟩ (musterKlasse 30 19) = some false := by decide +kernel

example : verschraenktErfordernisse ⟨2026, 9, 1⟩ { musterKlasse 25 20 with ganzeWocheAngemeldet := 24 } = some false := by
  decide +kernel
example : verschraenktErfordernisse ⟨2026, 9, 1⟩ { musterKlasse 25 20 with lehrerZustimmend := 1 } = some false := by decide +kernel
example : verschraenktErfordernisse ⟨2026, 9, 1⟩ { musterKlasse 25 20 with schriftlich := false } = some false := by decide +kernel
example : verschraenktErfordernisse ⟨2026, 9, 1⟩ { musterKlasse 25 20 with fuerDiesesSchuljahr := false } = some false := by
  decide +kernel
example : verschraenktErfordernisse ⟨2026, 9, 1⟩ (musterKlasse 25 26) = none := by decide +kernel
example : verschraenktErfordernisse ⟨2026, 9, 1⟩ (musterKlasse 0 0) = none := by decide +kernel

/-- Mehr Zustimmungen schaden nicht: zwei Drittel bleiben erreicht. -/
theorem zweiDrittel_monoton (a b g : Nat) (h : a ≤ b) (ha : zweiDrittel a g = true) : zweiDrittel b g = true := by
  simp [zweiDrittel] at ha ⊢
  omega

example : zweiDrittel 18 25 = true := zweiDrittel_monoton 17 18 25 (by decide) (by decide)

/-- § 14 Abs 3 Satz 2: ohne Räume oder Lehrerstunden keine Bewilligung; mit beiden folgt aus der Vorschrift kein Ja. -/
theorem ganztag_bewilligung_nie_ja (stichtag : Datum) (p o : Wertung) : bewilligungGanztag stichtag p o ≠ some .ja := by
  unfold bewilligungGanztag
  split
  · simp
  · cases p <;> cases o <;> simp [Wertung.und]

example : bewilligungGanztag ⟨2026, 9, 1⟩ .nein .ja = some .nein := by decide +kernel
example : bewilligungGanztag ⟨2026, 9, 1⟩ .ja .nein = some .nein := by decide +kernel
example : bewilligungGanztag ⟨2026, 9, 1⟩ .ja .ja = some .offen := by decide +kernel
example : bewilligungGanztag ⟨2019, 8, 31⟩ .ja .ja = none := by decide +kernel

/-- Meldung am 30. April 2027 (Freitag) rechtzeitig, am 1. Mai nicht; 2022 war der 30. April ein Samstag, der 2. Mai bleibt offen. -/
theorem sbgschoag_meldung_grenzen :
    anmeldungenGemeldet 2027 ⟨2027, 4, 30⟩ = some .ja ∧ anmeldungenGemeldet 2027 ⟨2027, 5, 1⟩ = some .nein
      ∧ anmeldungenGemeldet 2022 ⟨2022, 5, 2⟩ = some .offen ∧ anmeldungenGemeldet 2022 ⟨2022, 5, 3⟩ = some .nein := by
  decide +kernel

/-- Der 10. Mai 2026 ist ein Sonntag: am 11. Mai offen, am 12. Mai verspätet. -/
theorem sbgschoag_standort_grenzen :
    standortBestimmt 2026 ⟨2026, 5, 10⟩ = some .ja ∧ standortBestimmt 2026 ⟨2026, 5, 11⟩ = some .offen
      ∧ standortBestimmt 2026 ⟨2026, 5, 12⟩ = some .nein ∧ standortBestimmt 2018 ⟨2018, 5, 9⟩ = none := by
  decide +kernel

/-- § 24: acht Schüler verlangen eine Klasse oder einen Kurs, bei sieben bleibt es offen. -/
theorem sbgschoag_foerderung_grenze :
    foerderung ⟨2026, 9, 1⟩ 8 = some .einzurichten ∧ foerderung ⟨2026, 9, 1⟩ 7 = some .offen
      ∧ foerderung ⟨2018, 8, 31⟩ 8 = none ∧ foerderung ⟨2018, 9, 1⟩ 8 = some .einzurichten := by decide +kernel

example : hoechstzahlSemesterNichtErreicht ⟨2026, 9, 1⟩ 3 = some true ∧ hoechstzahlSemesterNichtErreicht ⟨2026, 9, 1⟩ 4 = some false
    ∧ hoechstzahlSemesterNichtErreicht ⟨2018, 8, 31⟩ 3 = none := by decide +kernel
example : kursDauerZulaessig ⟨2026, 9, 1⟩ 2 false = some true ∧ kursDauerZulaessig ⟨2026, 9, 1⟩ 4 false = some true
    ∧ kursDauerZulaessig ⟨2026, 9, 1⟩ 5 true = some false ∧ kursDauerZulaessig ⟨2026, 9, 1⟩ 1 false = some false
    ∧ kursDauerZulaessig ⟨2026, 9, 1⟩ 1 true = some true ∧ kursDauerZulaessig ⟨2018, 8, 31⟩ 2 false = none := by
  decide +kernel

/-- § 25: ab sechs Anmeldungen ist die Zustimmung nicht schon ausgeschlossen, darunter doch. -/
theorem sommerschule_grenze :
    sommerschuleZustimmung ⟨2026, 7, 1⟩ 6 = some .offen ∧ sommerschuleZustimmung ⟨2026, 7, 1⟩ 5 = some .nein
      ∧ sommerschuleZustimmung ⟨2021, 9, 12⟩ 6 = none := by decide +kernel

/-- § 25 Satz 3: bis zur 8. Schulstufe höchstens 15, darüber nennt der Text keine Höchstzahl. -/
theorem sommergruppe_grenzen :
    sommerGruppenGroesse ⟨2026, 7, 1⟩ 15 8 = some true ∧ sommerGruppenGroesse ⟨2026, 7, 1⟩ 16 8 = some false
      ∧ sommerGruppenGroesse ⟨2026, 7, 1⟩ 16 9 = some true ∧ sommerGruppenGroesse ⟨2026, 7, 1⟩ 5 4 = some false
      ∧ sommerGruppenGroesse ⟨2026, 7, 1⟩ 6 4 = some true := by decide +kernel

/-- Beginn der Fassungen von §§ 24 und 25. -/
example : hoechstzahlSemesterNichtErreicht ⟨2018, 9, 1⟩ 0 = some true ∧ hoechstzahlSemesterNichtErreicht ⟨2018, 8, 31⟩ 0 = none ∧
    sommerGruppenGroesse ⟨2021, 9, 13⟩ 10 4 = some true ∧ sommerGruppenGroesse ⟨2021, 9, 12⟩ 10 4 = none := by decide +kernel

end AustrianLawLean.SbgSchOAG.Ganztag
