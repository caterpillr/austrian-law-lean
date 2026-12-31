import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermark: Überprüfung der Pflanzenschutzgeräte (§ 5 Stmk. PSMG 2012 und Überprüfungsverordnung)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark: Steiermärkisches Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer `20000061`), § 5
(`LST40018059`, LGBl. Nr. 154/2014, seit 31. Dezember 2014); Stmk. Pflanzenschutzgeräte-Überprüfungsverordnung
(Gesetzesnummer `20001232`), § 2 (`LST40028599`), § 3 (`LST40028600`), § 5 (`LST40018272`), § 6 (`LST40018273`), § 7
(`LST40018274`), § 8 (`LST40018275`).

Ergänzend gelesen (nur zur Geltung): §§ 10 und 11 der Verordnung (`LST40018277`, `LST40028604`) sowie die früheren Fassungen
der §§ 2 und 3 (`LST40018269`, `LST40018270`, seit 14. Februar 2015), deren hier gerechnete Sätze gleich lauten.

Zitate (wörtlich):
* **§ 5 Abs 1 Stmk. PSMG:** „Pflanzenschutzgeräte, die zum Zeitpunkt des Inkrafttretens dieses Gesetzes in Gebrauch stehen, sind
  bis zum 26. November 2016 mindestens einmal von einer von der Landesregierung anerkannten Werkstätte zu überprüfen. Neue Geräte
  müssen innerhalb eines Zeitraums von fünf Jahren nach dem Kauf mindestens einmal überprüft werden. Der Abstand zwischen den
  Überprüfungen darf bis 2020 fünf Jahre und danach drei Jahre nicht überschreiten.“
* **§ 2 Abs 1 V:** Geräte, die „bereits in Gebrauch sind und beruflich eingesetzt werden“.
* **§ 2 Abs 3 V:** „Folgende Pflanzenschutzgeräte sind von einer Überprüfung ausgenommen: 1. Handgehaltene sowie schulter- und
  rückentragbare Pflanzenschutzgeräte: a. Sprühflaschen, b. Druckspeicherspritzen, c. Streichgeräte oder Spritzgeräte mit
  Rotationszerstäuber, d. handbetätigte Rückenspritzgeräte, e. motorbetriebene Rückenspritzgeräte oder motorbetriebene
  Rückensprühgeräte; 2. Geräte und Vorrichtungen zur ausschließlichen Ausbringung von Nützlingen“.
* **§ 3 Abs 2 V:** „Der zeitliche Abstand zwischen den weiteren regelmäßigen Überprüfungen darf bis zum Ende des Jahres 2019 fünf
  Jahre und danach drei Jahre nicht überschreiten. Werden die weiteren regelmäßigen Überprüfungen innerhalb von vier Monaten vor
  deren Fälligkeit durchgeführt, dann ist der nächste Überprüfungstermin auch ab dem ursprünglichen Überprüfungstermin zu
  berechnen.“
* **§ 6 Abs 3 V:** „Die Überprüfungsplakette wird mit Ablauf des übernächsten Kalendermonats nach dem gelochten Kalendermonat oder
  bei Unkenntlichkeit ungültig. Wird die Überprüfung nach Ablauf des auf der Überprüfungsplakette angegebenen Termins durchgeführt,
  ist der nächstfolgende Überprüfungstermin dennoch ab dem ursprünglichen Termin zu berechnen.“
* **§ 6 Abs 7 V:** „Ab dem 27. November 2016 dürfen überprüfungspflichtige Pflanzenschutzgeräte nur verwendet werden, wenn sie mit
  einer gültigen Prüfplakette versehen sind. Ausgenommen davon sind neue, überprüfungspflichtige Pflanzenschutzgeräte, bis fünf
  Jahre nach dem Kauf (§ 3 Abs. 3).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gerechnet wird für Tage ab dem 14. Februar 2015 (Inkrafttreten der Verordnung, § 10). Davor `offen`.

## Rechtsprechung

Abgefragt im RIS (Titel ‚Steiermärkisches Pflanzenschutzmittelgesetz‘ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026): keine Entscheidung
mit diesem Gesetz als Fundstelle. Zur Verordnung ist nicht eigens abgefragt.

## Lesarten

* **„bis zum Ende des Jahres 2019 fünf Jahre und danach drei Jahre“:** Ab einer Basis ab 2020 gelten drei Jahre; endet der
  Fünfjahresabstand spätestens 2019, gelten fünf. Dazwischen ist `offen` zwischen ‚drei Jahre, mindestens aber bis Ende 2019‘ und
  ‚fünf Jahre‘.
* **Viermonatsregel und verspätete Prüfung:** Liegt die Prüfung höchstens vier Monate vor dem ursprünglichen Termin oder danach,
  zählt die neue Frist vom ursprünglichen Termin (‚auch‘ in § 3 Abs 2 gelesen als maßgebliche Basis). Am Monatsende, wo vor- und
  zurückgerechnet nicht dasselbe ergeben, ist `offen`. Liegt die so gerechnete Frist am Prüftag schon zurück (Prüfung mehr als
  einen Abstand verspätet), ist `offen`.
* **Letzter Tag:** der Jahrestag. Fällt er auf einen freien Tag, ist der nächste Werktag `offen`.
* **Plakette:** gültig bis zum Ende des übernächsten Monats nach dem Monat des Termins. Das verlängert den Abstand des § 3 Abs 2
  nicht: Die Prüfung kann überfällig sein, während die Plakette noch gilt.
* **Neue Geräte:** nach dem 11. September 2012 neu erworben (§ 3 Abs 3). Für gebraucht erworbene Geräte nennt die Verordnung
  keine erste Frist: ohne Überprüfung ist die Frage nach dem Abstand `offen`; verwendet werden dürfen sie ohne Plakette nicht.
* **Sonderausstattung ohne gezielten Druckaufbau (§ 2 Abs 2 Z 5):** ob sie prüfpflichtig ist, bleibt `offen`.
* **Frühjahr 2020:** Der Prüfabstand ist eine Pflicht des materiellen Rechts, keine Verfahrensfrist; die COVID-19-Gesetze über die
  Fristenunterbrechung sind nicht angewendet.

**Annahme:** Das Gerät ist zur Anwendung von Pflanzenschutzmitteln bestimmt und in Gebrauch. Als Überprüfung zählt nur eine mit
positivem Ergebnis durch eine anerkannte Werkstätte oder eine gleichwertige Bescheinigung (§§ 6, 7). Die Plakette ist lesbar.

## Befunde

* **Alte Geräte mussten bis 26. November 2016 einmal überprüft werden (`altgeraet_ab_2016`):** Ein nie überprüftes Altgerät ist zum
  Beispiel am 29. November 2016 überfällig.
* **Die Viermonatsregel (`viermonatsregel_termin`):** Wer höchstens vier Monate vor dem Termin prüfen lässt, behält den alten
  Termin als Basis.
* **Rückenspritzen sind ausgenommen (`rueckenspritze_nie_pruefpflichtig`).**

## Nicht modelliert

* § 2 Abs 4 und 5: Wartung, Kalibrierung (‚regelmäßig‘, keine Zahl).
* § 3 Abs 3 Satz 2: Nachweis des Kaufdatums durch Unterlagen.
* § 4 und Anlage 1: Anforderungen an die Überprüfung (nur als PDF, nicht gelesen).
* §§ 5, 6 Abs 2, 4 bis 6 und 8: Werkstätten, Kosten, Gestaltung und Ersatz der Plakette.
* § 8: Übergang für Prüfungen nach dem Agrarumweltprogramm (ÖPUL), inzwischen abgelaufen.

@nicht-modelliert 20000061/p5@LST40018059/abs2/satz1: Verordnungsermächtigung; die Verordnung ist unten modelliert
@nicht-modelliert 20000061/p5@LST40018059/abs2/satz2: Auftrag an die Verordnung, die Ausnahmen festzulegen; sie stehen in § 2 Abs 3 V
@nicht-modelliert 20001232/p2@LST40028599/abs4: Pflicht zu Wartung und Wechsel der Zubehörteile, ohne Zahl oder Frist
@nicht-modelliert 20001232/p2@LST40028599/abs5: Kalibrierung und technische Überprüfung ‚regelmäßig‘, ohne Zahl oder Frist
@nicht-modelliert 20001232/p3@LST40028600/abs3/satz2: Nachweis des Kaufdatums, ‚erforderlichenfalls‘; Beweisfrage
@nicht-modelliert 20001232/p5@LST40018272/abs1: Anerkennung der Werkstätten durch Bescheid (Ausstattung und Personal nach Anlage 3)
@nicht-modelliert 20001232/p5@LST40018272/abs2: Inhalt des Antrags der Werkstätte
@nicht-modelliert 20001232/p5@LST40018272/abs3: Bedingungen und Auflagen der Anerkennung
@nicht-modelliert 20001232/p5@LST40018272/abs5/satz2: Inhalt der Schulung (Anlage 4) und Mindestdauer von 8 Stunden für das Werkstattpersonal
@nicht-modelliert 20001232/p5@LST40018272/abs6/satz2: Verlängerung mit Bescheid, wenn die Anforderungen erfüllt sind
@nicht-modelliert 20001232/p5@LST40018272/abs7: Aufforderung bei versäumtem Antrag und Erlöschen: Verfahren gegenüber der Werkstätte
@nicht-modelliert 20001232/p5@LST40018272/abs8: Widerruf der Anerkennung nach Aufforderung
@nicht-modelliert 20001232/p5@LST40018272/abs9: Register der Werkstätten, Pflicht der Behörde
@nicht-modelliert 20001232/p5@LST40018272/abs10: Rückgabe von Plaketten und Berichten nach Erlöschen der Anerkennung
@nicht-modelliert 20001232/p6@LST40018273/abs1/satz1: Ausstellung des Berichts durch die Werkstätte
@nicht-modelliert 20001232/p6@LST40018273/abs1/satz2: Ausfolgung eines Exemplars
@nicht-modelliert 20001232/p6@LST40018273/abs1/satz4: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z1: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z2: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z3: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z4: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z5: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z6: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z7: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z8: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs1/z9: Inhalt des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs2: Anbringen der Plakette durch die Werkstätte; das positive Ergebnis ist Annahme
@nicht-modelliert 20001232/p6@LST40018273/abs3/satz1: Lochung der Plakette mit dem Monat des nächsten Termins
@nicht-modelliert 20001232/p6@LST40018273/abs4: Format und Material der Plakette
@nicht-modelliert 20001232/p6@LST40018273/abs5: Ersatz einer unkenntlichen Plakette und Kopie des Berichts
@nicht-modelliert 20001232/p6@LST40018273/abs6: Kosten der Plakette
@nicht-modelliert 20001232/p7@LST40018274/t1/satz1: Gleichwertigkeit ausländischer Bescheinigungen; die Eingabe ‚letzte Überprüfung‘ zählt sie mit
@nicht-modelliert 20001232/p7@LST40018274/t1/satz2: beglaubigte Übersetzung im Fall einer Überprüfung, Förmlichkeit
@nicht-modelliert 20000061/p5@LST40018059/abs2/satz3: RIS-Anmerkung zur Fassung, kein Normtext
@nicht-modelliert 20001232/p3@LST40028600/abs3/satz3: RIS-Anmerkung zur Fassung, kein Normtext
@nicht-modelliert 20001232/p8@LST40018275: abgelaufener Übergang für Überprüfungen nach dem Agrarumweltprogramm (fünf Jahre ab Prüfmonat)
-/

-- Modultabelle: § 5 Stmk. PflSchMG 2012, §§ 2, 3, 5, 6 Überprüfungsverordnung (Fristen, Viermonatsregel, ausgenommene Geräte, Plakette) | `altgeraet_ab_2016`, `viermonatsregel_termin`, `rueckenspritze_nie_pruefpflichtig`

namespace AustrianLawLean.StmkPSMG.Geraete

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Beginn der Geltung der Verordnung (§ 10). -/
def geltungsbeginn : Datum := ⟨2015, 2, 14⟩

/-- Tag des Inkrafttretens des Gesetzes. -/
def inkrafttreten : Datum := ⟨2012, 9, 11⟩

/-- Der letzte Tag für die erste Überprüfung alter Geräte (§ 3 Abs 1 V). -/
def altgeraetFrist : Datum := ⟨2016, 11, 26⟩

/-- Ab diesem Tag braucht die Verwendung eine gültige Plakette (§ 6 Abs 7 V). -/
def plakettenpflichtAb : Datum := ⟨2016, 11, 27⟩

/-- Wie das Gerät zum Verwender kam. -/
inductive Erwerb where
  /-- Stand am 11. September 2012 in Gebrauch. -/
  | inGebrauch2012
  /-- Als neues Gerät erworben. -/
  | neuGekauft (tag : Datum)
  /-- Anders erworben, etwa gebraucht nach dem 11. September 2012. -/
  | sonst

/-- Art des Geräts, soweit die Verordnung nach ihr unterscheidet (§ 2 Abs 2 und 3 V). -/
inductive Art where
  /-- Sprühflasche. -/
  | spruehflasche
  /-- Druckspeicherspritze. -/
  | druckspeicherspritze
  /-- Streichgerät oder Spritzgerät mit Rotationszerstäuber. -/
  | streichOderRotationsgeraet
  /-- Handbetätigtes Rückenspritzgerät. -/
  | rueckenspritzeHand
  /-- Motorbetriebenes Rückenspritz- oder Rückensprühgerät. -/
  | rueckenspritzeMotor
  /-- Gerät ausschließlich zur Ausbringung von Nützlingen. -/
  | nuetzlingsgeraet
  /-- Zusatzeinrichtung nach Abs 2 Z 5 ohne gezielten Druckaufbau. -/
  | sonderausstattungOhneDruck
  /-- Jedes andere Gerät nach Abs 1 (etwa Feldspritze, Gebläsesprüher, Pistolenspritze mit Pumpe). -/
  | anderes
  deriving DecidableEq, Repr

/-- Der Termin, den eine Überprüfung bedient. -/
inductive Vortermin where
  /-- Erste Überprüfung: kein vorheriger Termin. -/
  | erste
  /-- Die Überprüfung war an diesem Tag fällig (auf der Plakette angegebener Termin). -/
  | faellig (termin : Datum)

/-- Eine Überprüfung mit positivem Ergebnis. -/
structure Ueberpruefung where
  /-- Tag der Überprüfung. -/
  tag : Datum
  /-- Termin, zu dem sie fällig war. -/
  vortermin : Vortermin

/-- Ein Pflanzenschutzgerät. -/
structure Geraet where
  /-- Tatsache: wie es erworben wurde. -/
  erwerb : Erwerb
  /-- Tatsache: die letzte Überprüfung, `none` ohne Überprüfung. -/
  letzte : Option Ueberpruefung
  /-- Tatsache: Art des Geräts. -/
  art : Art
  /-- Tatsache: beruflich eingesetzt. -/
  beruflich : Bool

/-- **Prüfpflichtig** (§ 2 Abs 1 bis 3 V): nur beruflich eingesetzte Geräte; die Geräte des Abs 3 sind ausgenommen; bei der
    Sonderausstattung ohne Druckaufbau ist es offen.

@key 20001232/p2@LST40028599/abs1
@key 20001232/p2@LST40028599/abs2
@key 20001232/p2@LST40028599/abs3 -/
def Geraet.pflichtig (g : Geraet) : Wertung :=
  if !g.beruflich then .nein
  else match g.art with
    | .anderes => .ja
    | .sonderausstattungOhneDruck => .offen
    | _ => .nein

/-- Die Frist für die erste Überprüfung: 26. November 2016 bei Altgeräten, fünf Jahre nach dem Kauf bei neuen, sonst `none`.

@key 20001232/p3@LST40028600/abs1
@key 20001232/p3@LST40028600/abs3/satz1 -/
def Geraet.ersteFrist (g : Geraet) : Option Datum :=
  match g.erwerb with
  | .inGebrauch2012 => some altgeraetFrist
  | .neuGekauft k => if Datum.lt inkrafttreten k then some (k.plusJahre 5) else none
  | .sonst => none

/-- Die Frist bis zur nächsten Überprüfung ab der Basis `b`: `frueh` und `spaet`. Beide Enden fallen zusammen, wenn der Text den
    Abstand bestimmt.

@key 20000061/p5@LST40018059/abs1/satz3
@key 20001232/p3@LST40028600/abs2/satz1 -/
def naechsteFrist (b : Datum) : Datum × Datum :=
  if Datum.le (b.plusJahre 5) ⟨2019, 12, 31⟩ then (b.plusJahre 5, b.plusJahre 5)
  else if Datum.le ⟨2020, 1, 1⟩ b then (b.plusJahre 3, b.plusJahre 3)
  else (if Datum.lt (b.plusJahre 3) ⟨2019, 12, 31⟩ then ⟨2019, 12, 31⟩ else b.plusJahre 3, b.plusJahre 5)

/-- **Zählt die neue Frist vom ursprünglichen Termin?** Ja bei Prüfung höchstens vier Monate vor dem Termin und bei verspäteter
    Prüfung; `offen`, wo am Monatsende vor- und zurückgerechnet verschiedenes ergibt.

@key 20001232/p3@LST40028600/abs2/satz2
@key 20001232/p6@LST40018273/abs3/satz3 -/
def abTermin (pruef termin : Datum) : Wertung :=
  if Datum.lt termin pruef then .ja
  else
    let zurueck := Datum.le (monateZurueck termin 4) pruef
    let vor := Datum.le termin (pruef.plusMonate 4)
    if zurueck && vor then .ja else if zurueck || vor then .offen else .nein

/-- Die Frist nach der Überprüfung `u`; `none` heißt offen (die Frist ab dem ursprünglichen Termin läge am Prüftag schon zurück). -/
def Ueberpruefung.frist (u : Ueberpruefung) : Option (Datum × Datum) :=
  match u.vortermin with
  | .erste => some (naechsteFrist u.tag)
  | .faellig d =>
    let alt := naechsteFrist d
    let neu := naechsteFrist u.tag
    match abTermin u.tag d with
    | .nein => some neu
    | .ja => if Datum.le alt.2 u.tag then none else some alt
    | .offen => some (neu.1, alt.2)

/-- Ist am Tag `t` die Frist mit den Enden `e` noch offen? `ja` bis zum frühen Ende, `nein` nach dem späten (mit Werktagslesart),
    sonst `offen`. -/
def innerhalbFrist (e : Datum × Datum) (t : Datum) : Wertung :=
  if Fristende.rechtzeitigMitOderOhneVerschiebung e.1 t = .ja then .ja
  else if Fristende.rechtzeitigMitOderOhneVerschiebung e.2 t = .nein then .nein
  else .offen

/-- Die Antwort nach den Fristen, ohne Rücksicht auf die Prüfpflicht. Eine Überprüfung vor dem Inkrafttreten oder nach dem
    Stichtag ergibt `offen`. -/
def Geraet.nachFristen (g : Geraet) (t : Datum) : Wertung :=
  match g.letzte with
  | none =>
    match g.ersteFrist with
    | none => .offen
    | some f => innerhalbFrist (f, f) t
  | some u =>
    if Datum.lt u.tag inkrafttreten then .offen
    else if Datum.lt t u.tag then .offen
    else match u.frist with
      | none => .offen
      | some f => innerhalbFrist f t

/-- **Ob am Tag `t` keine Überprüfung überfällig ist** (§ 3 V, § 5 Abs 1 Stmk. PSMG). Vor dem 14. Februar 2015 `offen`; nicht
    prüfpflichtige Geräte brauchen keine.

@key 20000061/p5@LST40018059/abs1/satz1
@key 20000061/p5@LST40018059/abs1/satz2 -/
def Geraet.ordnungsgemaess (g : Geraet) (t : Datum) : Wertung :=
  if Datum.lt t geltungsbeginn then .offen
  else oder (nicht g.pflichtig) (g.nachFristen t)

/-- Letzter Tag der Gültigkeit einer Plakette, deren gelochter Monat der Monat von `f` ist: Ende des übernächsten Monats. -/
def plaketteBis (f : Datum) : Datum :=
  let m := (⟨f.jahr, f.monat, 1⟩ : Datum).plusMonate 2
  ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

/-- Ob die Plakette am Tag `t` gilt: nach der letzten Überprüfung `u`.

@key 20001232/p6@LST40018273/abs3/satz2 -/
def plaketteGueltig (u : Ueberpruefung) (t : Datum) : Wertung :=
  if Datum.lt t u.tag then .offen
  else match u.frist with
    | none => .offen
    | some f =>
      if Datum.le t (plaketteBis f.1) then .ja
      else if Datum.lt (plaketteBis f.2) t then .nein
      else .offen

/-- Ist das Gerät neu (nach dem 11. September 2012 erworben) und am Tag `t` noch keine fünf Jahre alt? -/
def Geraet.neuUndJung (g : Geraet) (t : Datum) : Bool :=
  match g.erwerb with
  | .neuGekauft k => Datum.lt inkrafttreten k && Datum.le t (k.plusJahre 5)
  | _ => false

/-- **Darf das Gerät am Tag `t` verwendet werden, soweit es um die Plakette geht** (§ 6 Abs 7 V)? Vor dem 27. November 2016 steht
    die Regel nicht entgegen; ohne Überprüfung braucht ein neues Gerät fünf Jahre lang keine Plakette.

@key 20001232/p6@LST40018273/abs7 -/
def Geraet.verwendbar (g : Geraet) (t : Datum) : Wertung :=
  if Datum.lt t geltungsbeginn then .offen
  else if Datum.lt t plakettenpflichtAb || g.neuUndJung t then .ja
  else oder (nicht g.pflichtig) (match g.letzte with
    | none => .nein
    | some u => plaketteGueltig u t)

/-- **Muss der Überprüfungsbericht mit Datum `bericht` am Tag `t` noch aufbewahrt werden?** Eigentümer, Verfügungsberechtigte und
    Werkstätte: mindestens fünf Jahre (gerechnet ab dem Datum des Berichts, Lesart).

@key 20001232/p6@LST40018273/abs1/satz3 -/
def berichtAufzubewahren (bericht t : Datum) : Wertung :=
  if Datum.lt bericht geltungsbeginn then .offen
  else ofBool (Datum.le t (bericht.plusJahre 5))

/-- Letzter Tag, an dem eine Werkstätte über das Jahr `jahr` berichten muss (§ 5 Abs 4 V).

@key 20001232/p5@LST40018272/abs4 -/
def werkstattBerichtsfrist (jahr : Nat) : Datum := ⟨jahr + 1, 1, 31⟩

/-- **Schulung des Werkstattpersonals:** innerhalb von fünf Jahren mindestens einmal (§ 5 Abs 5 V).

@key 20001232/p5@LST40018272/abs5/satz1 -/
def schulungRechtzeitig (letzte naechste : Datum) : Option Wertung :=
  if Datum.lt naechste letzte then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (letzte.plusJahre 5) naechste)

/-- **Antrag auf Verlängerung der Anerkennung:** mindestens sechs Monate vor Ablauf der fünf Jahre nach der letzten Anerkennung
    (§ 5 Abs 6 Satz 1 V). Ist der rechnerische Tag frei, ist zwischen dem Werktag davor und ihm `offen`.

@key 20001232/p5@LST40018272/abs6/satz1 -/
def verlaengerungsantragRechtzeitig (anerkannt antrag : Datum) : Wertung :=
  let spaet := monateZurueck (anerkannt.plusJahre 5) 6
  if Datum.lt spaet antrag then .nein
  else if antrag = spaet ∧ Fristende.rechtzeitigMitOderOhneVerschiebung spaet (spaet.plusTage 1) != .nein then .offen
  else .ja

/-! ## Sätze und Beispiele -/

private def g (e : Erwerb) (l : Option Ueberpruefung) : Geraet := ⟨e, l, .anderes, true⟩

private def alt (l : Option Ueberpruefung) : Geraet := g .inGebrauch2012 l

/-- Ein Altgerät ohne jede Überprüfung ist am 29. November 2016 überfällig (26. November 2016 war ein Samstag: bis zum Montag,
    dem 28. November, offen). -/
theorem altgeraet_ab_2016 :
    (alt none).ordnungsgemaess ⟨2016, 11, 26⟩ = .ja ∧
    (alt none).ordnungsgemaess ⟨2016, 11, 28⟩ = .offen ∧
    (alt none).ordnungsgemaess ⟨2016, 11, 29⟩ = .nein := by
  decide +kernel

/-- **Viermonatsregel:** Fällig 30. 4. 2024, geprüft am 30. 12. 2023: Basis bleibt der 30. 4. 2024, die nächste Prüfung bis
    30. 4. 2027 (ein Freitag). Einen Tag früher geprüft (29. 12. 2023) zählt vom Prüftag, bis 29. 12. 2026. -/
theorem viermonatsregel_termin :
    abTermin ⟨2023, 12, 30⟩ ⟨2024, 4, 30⟩ = .ja ∧ abTermin ⟨2023, 12, 29⟩ ⟨2024, 4, 30⟩ = .nein ∧
    (alt (some ⟨⟨2023, 12, 30⟩, .faellig ⟨2024, 4, 30⟩⟩)).ordnungsgemaess ⟨2027, 4, 30⟩ = .ja ∧
    (alt (some ⟨⟨2023, 12, 30⟩, .faellig ⟨2024, 4, 30⟩⟩)).ordnungsgemaess ⟨2027, 5, 3⟩ = .nein ∧
    (alt (some ⟨⟨2023, 12, 29⟩, .faellig ⟨2024, 4, 30⟩⟩)).ordnungsgemaess ⟨2026, 12, 29⟩ = .ja ∧
    (alt (some ⟨⟨2023, 12, 29⟩, .faellig ⟨2024, 4, 30⟩⟩)).ordnungsgemaess ⟨2026, 12, 30⟩ = .nein := by
  decide +kernel

/-- Verspätet geprüft (1. 7. 2024 statt 30. 4. 2024): Die Frist zählt trotzdem vom 30. 4. 2024. -/
example : (alt (some ⟨⟨2024, 7, 1⟩, .faellig ⟨2024, 4, 30⟩⟩)).ordnungsgemaess ⟨2027, 4, 30⟩ = .ja ∧
    (alt (some ⟨⟨2024, 7, 1⟩, .faellig ⟨2024, 4, 30⟩⟩)).ordnungsgemaess ⟨2027, 5, 3⟩ = .nein := by decide +kernel

/-- Monatsende: Geprüft am 28. 2. 2025 zum Termin 30. 6. 2025 ist offen. -/
example : abTermin ⟨2025, 2, 28⟩ ⟨2025, 6, 30⟩ = .offen ∧ abTermin ⟨2025, 2, 27⟩ ⟨2025, 6, 30⟩ = .nein ∧
    abTermin ⟨2025, 6, 30⟩ ⟨2025, 6, 30⟩ = .ja := by decide +kernel

/-- Mehr als einen Abstand verspätet (fällig 1. 3. 2020, geprüft 1. 6. 2026): offen. -/
example : (alt (some ⟨⟨2026, 6, 1⟩, .faellig ⟨2020, 3, 1⟩⟩)).ordnungsgemaess ⟨2026, 12, 30⟩ = .offen := by decide +kernel

/-- Die Rückenspritze (hand- oder motorbetrieben), Sprühflasche, Druckspeicherspritze, Streich- und Rotationsgerät und
    Nützlingsgerät brauchen keine Überprüfung. -/
theorem rueckenspritze_nie_pruefpflichtig (e : Erwerb) (l : Option Ueberpruefung) (a : Art)
    (h : a = .rueckenspritzeHand ∨ a = .rueckenspritzeMotor ∨ a = .spruehflasche ∨ a = .druckspeicherspritze ∨
      a = .streichOderRotationsgeraet ∨ a = .nuetzlingsgeraet) (b : Bool) : (⟨e, l, a, b⟩ : Geraet).pflichtig = .nein := by
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl <;> cases b <;> rfl

/-- Nicht beruflich eingesetzte Geräte sind nicht prüfpflichtig. -/
theorem privat_nie_pruefpflichtig (e : Erwerb) (l : Option Ueberpruefung) (a : Art) :
    (⟨e, l, a, false⟩ : Geraet).pflichtig = .nein := rfl

/-- Ein nicht prüfpflichtiges Gerät ist ab dem Geltungsbeginn nie überfällig. -/
theorem ohne_pflicht_ja (x : Geraet) (t : Datum) (h : x.pflichtig = .nein) (hg : Datum.lt t geltungsbeginn = false) :
    x.ordnungsgemaess t = .ja := by
  unfold Geraet.ordnungsgemaess
  rw [hg, h]
  rfl

example : (⟨.sonst, none, .rueckenspritzeHand, true⟩ : Geraet).ordnungsgemaess ⟨2026, 12, 31⟩ = .ja :=
  ohne_pflicht_ja _ _ (rueckenspritze_nie_pruefpflichtig _ _ _ (.inl rfl) _) (by decide)

/-- Die Sonderausstattung ohne Druckaufbau bleibt offen, solange die Frist nicht gewahrt ist. -/
example : (⟨.inGebrauch2012, none, .sonderausstattungOhneDruck, true⟩ : Geraet).ordnungsgemaess ⟨2026, 12, 30⟩ = .offen ∧
    (⟨.inGebrauch2012, none, .anderes, false⟩ : Geraet).ordnungsgemaess ⟨2026, 12, 30⟩ = .ja := by decide +kernel

/-- Vor dem Geltungsbeginn keine Antwort. -/
theorem geraet_vor_geltungsbeginn (x : Geraet) (t : Datum) (h : Datum.lt t geltungsbeginn = true) :
    x.ordnungsgemaess t = .offen := by
  unfold Geraet.ordnungsgemaess
  rw [ite_eq_left h]

example : (alt none).ordnungsgemaess ⟨2015, 2, 13⟩ = .offen := geraet_vor_geltungsbeginn _ _ (by decide)

/-- Neues Gerät, gekauft am 1. März 2023: bis 1. März 2028 erstmals zu überprüfen (ein Mittwoch). Vor 2012 neu gekauft und
    gebraucht erworben: offen. -/
example : (g (.neuGekauft ⟨2023, 3, 1⟩) none).ordnungsgemaess ⟨2028, 3, 1⟩ = .ja ∧
    (g (.neuGekauft ⟨2023, 3, 1⟩) none).ordnungsgemaess ⟨2028, 3, 2⟩ = .nein ∧
    (g .sonst none).ordnungsgemaess ⟨2026, 12, 30⟩ = .offen ∧
    (g (.neuGekauft ⟨2010, 6, 1⟩) none).ordnungsgemaess ⟨2016, 6, 1⟩ = .offen := by decide +kernel

/-- Die Fristen: drei Jahre ab 2020, fünf bis 2019, dazwischen offen. -/
example : naechsteFrist ⟨2014, 3, 1⟩ = (⟨2019, 3, 1⟩, ⟨2019, 3, 1⟩) ∧
    naechsteFrist ⟨2022, 5, 5⟩ = (⟨2025, 5, 5⟩, ⟨2025, 5, 5⟩) ∧
    naechsteFrist ⟨2020, 1, 1⟩ = (⟨2023, 1, 1⟩, ⟨2023, 1, 1⟩) ∧
    naechsteFrist ⟨2016, 7, 1⟩ = (⟨2019, 12, 31⟩, ⟨2021, 7, 1⟩) ∧
    naechsteFrist ⟨2019, 12, 31⟩ = (⟨2022, 12, 31⟩, ⟨2024, 12, 31⟩) := by decide

/-- Plakette: Termin 30. 4. 2027, gültig bis 30. 6. 2027, obwohl die Prüfung nach dem 30. 4. überfällig ist. -/
example : (alt (some ⟨⟨2024, 4, 30⟩, .erste⟩)).verwendbar ⟨2027, 6, 30⟩ = .ja ∧
    (alt (some ⟨⟨2024, 4, 30⟩, .erste⟩)).verwendbar ⟨2027, 7, 1⟩ = .nein ∧
    (alt (some ⟨⟨2024, 4, 30⟩, .erste⟩)).ordnungsgemaess ⟨2027, 5, 3⟩ = .nein := by decide +kernel

/-- Plakettenpflicht erst ab 27. 11. 2016; neues Gerät fünf Jahre ohne Plakette; Rückenspritze ohne Plakette. -/
example : (alt none).verwendbar ⟨2016, 11, 26⟩ = .ja ∧ (alt none).verwendbar ⟨2016, 11, 27⟩ = .nein ∧
    (g (.neuGekauft ⟨2023, 3, 1⟩) none).verwendbar ⟨2028, 3, 1⟩ = .ja ∧
    (g (.neuGekauft ⟨2023, 3, 1⟩) none).verwendbar ⟨2028, 3, 2⟩ = .nein ∧
    (⟨.sonst, none, .rueckenspritzeMotor, true⟩ : Geraet).verwendbar ⟨2026, 12, 30⟩ = .ja ∧
    (alt none).verwendbar ⟨2015, 2, 13⟩ = .offen := by decide +kernel

/-- Bericht vom 1. 7. 2024: bis 1. 7. 2029 aufbewahren. -/
example : berichtAufzubewahren ⟨2024, 7, 1⟩ ⟨2029, 7, 1⟩ = .ja ∧ berichtAufzubewahren ⟨2024, 7, 1⟩ ⟨2029, 7, 2⟩ = .nein ∧
    berichtAufzubewahren ⟨2015, 2, 13⟩ ⟨2016, 1, 1⟩ = .offen := by decide +kernel

/-- Werkstätten: Bericht über 2026 bis 31. 1. 2027; Schulung nach fünf Jahren; Verlängerungsantrag sechs Monate vor Ablauf
    (Anerkennung am 5. 3. 2022, rechnerisch 5. 9. 2026, ein Samstag). -/
example : werkstattBerichtsfrist 2026 = ⟨2027, 1, 31⟩ ∧
    schulungRechtzeitig ⟨2022, 3, 7⟩ ⟨2027, 3, 9⟩ = some .nein ∧ schulungRechtzeitig ⟨2022, 3, 5⟩ ⟨2027, 3, 5⟩ = some .ja ∧
    schulungRechtzeitig ⟨2022, 3, 7⟩ ⟨2022, 3, 6⟩ = none ∧
    verlaengerungsantragRechtzeitig ⟨2022, 3, 5⟩ ⟨2026, 9, 5⟩ = .offen ∧
    verlaengerungsantragRechtzeitig ⟨2022, 3, 5⟩ ⟨2026, 9, 4⟩ = .ja ∧
    verlaengerungsantragRechtzeitig ⟨2022, 3, 5⟩ ⟨2026, 9, 6⟩ = .nein ∧
    verlaengerungsantragRechtzeitig ⟨2022, 3, 7⟩ ⟨2026, 9, 7⟩ = .ja := by decide +kernel

/-- Eine Prüfung vor dem 11. September 2012 oder nach dem Stichtag: offen. -/
example : (alt (some ⟨⟨2012, 9, 10⟩, .erste⟩)).ordnungsgemaess ⟨2016, 1, 1⟩ = .offen ∧
    (alt (some ⟨⟨2016, 7, 1⟩, .erste⟩)).ordnungsgemaess ⟨2016, 6, 30⟩ = .offen ∧
    plaketteGueltig ⟨⟨2016, 7, 1⟩, .erste⟩ ⟨2016, 6, 30⟩ = .offen ∧
    plaketteGueltig ⟨⟨2016, 7, 1⟩, .erste⟩ ⟨2020, 6, 30⟩ = .offen ∧
    plaketteGueltig ⟨⟨2016, 7, 1⟩, .erste⟩ ⟨2022, 1, 1⟩ = .nein := by decide +kernel

/-- Offene Viermonatsregel (geprüft am 28. 2. 2025 zum Termin 30. 6. 2025): bis 28. 2. 2028 in Ordnung, bis 30. 6. 2028 offen,
    danach nicht. -/
theorem viermonatsregel_offen :
    (⟨⟨2025, 2, 28⟩, .faellig ⟨2025, 6, 30⟩⟩ : Ueberpruefung).frist = some (⟨2028, 2, 28⟩, ⟨2028, 6, 30⟩) ∧
    (alt (some ⟨⟨2025, 2, 28⟩, .faellig ⟨2025, 6, 30⟩⟩)).ordnungsgemaess ⟨2028, 2, 28⟩ = .ja ∧
    (alt (some ⟨⟨2025, 2, 28⟩, .faellig ⟨2025, 6, 30⟩⟩)).ordnungsgemaess ⟨2028, 3, 1⟩ = .offen ∧
    (alt (some ⟨⟨2025, 2, 28⟩, .faellig ⟨2025, 6, 30⟩⟩)).ordnungsgemaess ⟨2028, 7, 3⟩ = .nein := by
  decide +kernel

/-- Grenztage: Geltungsbeginn, Inkrafttreten, erste Frist, Neugeräte. -/
example : (alt none).ordnungsgemaess ⟨2015, 2, 14⟩ = .ja ∧ (alt none).verwendbar ⟨2015, 2, 14⟩ = .ja ∧
    berichtAufzubewahren ⟨2015, 2, 14⟩ ⟨2016, 1, 1⟩ = .ja ∧
    (alt none).ersteFrist = some ⟨2016, 11, 26⟩ ∧
    (g (.neuGekauft ⟨2012, 9, 12⟩) none).ersteFrist = some ⟨2017, 9, 12⟩ ∧
    (g (.neuGekauft ⟨2012, 9, 11⟩) none).ersteFrist = none ∧
    (g (.neuGekauft ⟨2012, 9, 12⟩) none).neuUndJung ⟨2017, 1, 1⟩ = true ∧
    (g (.neuGekauft ⟨2012, 9, 11⟩) none).neuUndJung ⟨2017, 1, 1⟩ = false := by decide +kernel

/-- Grenztage der Abstände um 2019 und 2020. -/
example : naechsteFrist ⟨2015, 1, 1⟩ = (⟨2019, 12, 31⟩, ⟨2020, 1, 1⟩) ∧
    naechsteFrist ⟨2015, 6, 1⟩ = (⟨2019, 12, 31⟩, ⟨2020, 6, 1⟩) ∧
    naechsteFrist ⟨2016, 12, 30⟩ = (⟨2019, 12, 31⟩, ⟨2021, 12, 30⟩) ∧
    naechsteFrist ⟨2017, 6, 1⟩ = (⟨2020, 6, 1⟩, ⟨2022, 6, 1⟩) := by decide +kernel

/-- Grenztage bei Prüfung und Plakette: am Tag des Inkrafttretens und am Prüftag selbst; Prüfung genau am Ende der Frist ab dem
    alten Termin; letzter Tag der Plakette im offenen Fall. -/
example : (alt (some ⟨⟨2012, 9, 11⟩, .erste⟩)).ordnungsgemaess ⟨2016, 1, 1⟩ = .ja ∧
    (alt (some ⟨⟨2016, 7, 1⟩, .erste⟩)).ordnungsgemaess ⟨2016, 7, 1⟩ = .ja ∧
    plaketteGueltig ⟨⟨2016, 7, 1⟩, .erste⟩ ⟨2016, 7, 1⟩ = .ja ∧
    (⟨⟨2024, 6, 1⟩, .faellig ⟨2021, 6, 1⟩⟩ : Ueberpruefung).frist = none ∧
    plaketteGueltig ⟨⟨2024, 6, 1⟩, .faellig ⟨2021, 6, 1⟩⟩ ⟨2025, 1, 1⟩ = .offen ∧
    plaketteGueltig ⟨⟨2016, 7, 1⟩, .erste⟩ ⟨2021, 9, 30⟩ = .offen ∧
    schulungRechtzeitig ⟨2022, 3, 7⟩ ⟨2022, 3, 7⟩ = some .ja ∧
    verlaengerungsantragRechtzeitig ⟨2022, 3, 6⟩ ⟨2026, 9, 6⟩ = .offen := by decide +kernel

end AustrianLawLean.StmkPSMG.Geraete
