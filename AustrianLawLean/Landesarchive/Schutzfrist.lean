import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landesarchive: Schutzfristen (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Rechenbaustein für die Landesarchivgesetze von Kärnten (K-LAG), Niederösterreich (NÖ AG), Oberösterreich
(Oö. Archivgesetz) und Wien (Wiener Archivgesetz). Jedes Gesetz hat eigene Zahlen (20 oder 30 Jahre; 100 oder 110 Jahre nach
der Geburt) und eigene Tatbestände; die Module der Gesetze setzen sie ein. Hier steht nur, wie aus einem Beginn und einer
Zahl von Jahren ein Tag wird und wie dieser Tag am Stichtag beurteilt wird.

Lesarten (der Wortlaut entscheidet sie nicht; sie stehen hier und im Kopf jedes Moduls):
* **Jahrestag:** Der Jahrestag ist der Tag, an dem die Frist nach dem Wortlaut endet. Ob er selbst schon ein Freigabetag ist,
  sagt der Wortlaut nicht. Am Jahrestag steht deshalb `offen`, davor `laeuft`, danach `abgelaufen`.
* **Todestag:** „mit dem Tod“ ist der Todestag; auch dort steht am Tag selbst `offen`.
* **Zusammentreffen:** Für personenbezogene Unterlagen gilt die allgemeine Frist und die Regel nach dem Tod. Frei ist erst,
  wenn beide abgelaufen sind (der spätere Tag zählt). Wo eine Ausnahme die allgemeine Frist aufhebt (etwa öffentlich vor der
  Übergabe), bleibt nur die Regel nach dem Tod (`personenLageOhne`). Das ist die strengere Lesart; eine Lesart, nach der allein der Tod
  gilt, würde früher freigeben und ist nicht gewählt.
* **Fassung:** Vor dem Tag, ab dem die modellierte Fassung gilt, steht im Modul `nichtGeregelt`.

Den Zugang auf Antrag vor Ablauf der Frist und die Auskunft über eigene Daten regelt jedes Gesetz selbst; hier steht nur das
gemeinsame Gerüst (`zugang`, `auskunft`, `achtWochenEingehalten`). Nicht geprüft: Benutzungsordnung und Verfahren.

## Geltungsbeginn

Der Baustein hat kein eigenes Datum. Jedes Gesetz nennt im Kopf seine Fassung und setzt in `lage` den Tag davor als
`nichtGeregelt`; die Funktionen dieses Bausteins bekommen den Stichtag als Parameter.

## Befunde

* Eine Frist, die ab einem Beginn läuft, gibt an jedem Stichtag genau eine Lage: läuft, am Jahrestag offen oder abgelaufen
  (`an_laeuft`, `an_am_tag`, `an_abgelaufen`).
* Eine Wertung, die die Frist verlängern kann, macht eine laufende Frist nicht offen: `mitOffenerWertung`.

## Nicht modelliert

* Die Fristberechnung über Monate oder Tage: die Landesgesetze zählen in Jahren.
-/

namespace AustrianLawLean.Landesarchive

open AustrianLawLean.Grundlagen

/-- Todesangabe einer betroffenen Person. -/
inductive Tod where
  /-- Der Todestag ist bekannt. -/
  | bekannt (todestag : Datum)
  /-- Der Todestag ist nicht feststellbar (K-LAG: auch nicht ohne unverhältnismäßigen Aufwand; NÖ und Oö.: großer Aufwand;
      Wien: ohne Aufwandsklausel). -/
  | nichtFeststellbar
  /-- Der Tod ist noch nicht geklärt (Tatsachenfrage). -/
  | offen
  /-- Die betroffene Person ist am Stichtag bekanntermaßen am Leben. -/
  | lebt
  deriving DecidableEq, Repr

/-- Lage eines Archivguts am Stichtag. -/
inductive Lage where
  /-- Nach dem Text gilt für diese Unterlagen keine Schutzfrist. -/
  | keineSchutzfrist
  /-- Die Schutzfrist läuft; frühestens ab dem Tag `ab` ist das Archivgut freigegeben. -/
  | laeuft (ab : Datum)
  /-- Die Schutzfrist ist abgelaufen. -/
  | abgelaufen
  /-- Die betroffene Person lebt: gesperrt, die Frist endet erst mit dem Tod. -/
  | gesperrtBisTod
  /-- Am Grenztag selbst: die Lesart (Jahrestag, Todestag) entscheidet. -/
  | offen
  /-- Der Stichtag liegt vor der modellierten Fassung, oder die Eingabe reicht nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Ergebnis eines Antrags auf Zugang vor Ablauf der Schutzfrist. -/
inductive Zugang where
  /-- Ohne Antrag, Genehmigung oder Einwilligung gibt es den Zugang nicht. -/
  | ohneAntrag
  /-- Ein Hindernis oder eine fehlende Voraussetzung steht entgegen. -/
  | versagt
  /-- Der Zugang darf gewährt werden („kann“): kein Anspruch auf eine bestimmte Entscheidung. -/
  | moeglich
  /-- Der Zugang ist zu gewähren („ist zu ermöglichen“). -/
  | zuErmoeglichen
  /-- Eine Voraussetzung steht noch nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- Gerüst des Zugangs vor Ablauf der Schutzfrist: ohne Antrag nichts; sonst müssen der Zweck erfüllt sein und kein Hindernis
    entgegenstehen. `folge` ist, was das Gesetz dann anordnet (`moeglich` bei „kann“, `zuErmoeglichen` bei „ist zu ermöglichen“). -/
def zugang (antrag : Bool) (zweck hindernis : Grundlagen.Wertung.Wertung) (folge : Zugang) : Zugang :=
  if antrag then
    match Grundlagen.Wertung.Wertung.und zweck (Grundlagen.Wertung.Wertung.nicht hindernis) with
    | .ja => folge
    | .nein => .versagt
    | .offen => .offen
  else .ohneAntrag

/-- Gerüst des Auskunftsanspruchs: das Archivgut ist erschlossen, die Angaben ermöglichen das Auffinden, der Aufwand steht im
    Verhältnis zum Informationsinteresse, und keine überwiegenden Interessen stehen entgegen. -/
def auskunft (erschlossen angabenZumAuffinden : Bool) (aufwandImVerhaeltnis entgegenstehend : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung :=
  if erschlossen && angabenZumAuffinden then
    Grundlagen.Wertung.Wertung.und aufwandImVerhaeltnis (Grundlagen.Wertung.Wertung.nicht entgegenstehend)
  else .nein

/-- Ob eine Handlung am Tag `tag` innerhalb von acht Wochen nach dem Einlangen liegt (56 Tage, der Tag des Einlangens zählt nicht
    mit; ob ein freier letzter Tag auf den nächsten Werktag rückt, sagen die Gesetze nicht: dazwischen `offen`). -/
def achtWochenEingehalten (einlangen tag : Datum) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (einlangen.plusTage 56) tag

/-- Ohne Antrag gibt es vor Ablauf der Schutzfrist nie einen Zugang. -/
theorem zugang_ohne_antrag (z h : Grundlagen.Wertung.Wertung) (f : Zugang) : zugang false z h f = .ohneAntrag := by
  simp [zugang]

/-- Ein sicher entgegenstehendes Hindernis versagt den Zugang, was immer der Zweck ist. -/
theorem zugang_mit_hindernis (z : Grundlagen.Wertung.Wertung) (f : Zugang) : zugang true z .ja f = .versagt := by
  cases z <;> rfl

example : zugang true .ja .nein .moeglich = .moeglich := by decide
example : zugang true .ja .offen .moeglich = .offen := by decide
example : zugang true .offen .nein .zuErmoeglichen = .offen := by decide
example : zugang true .nein .nein .zuErmoeglichen = .versagt := by decide
example : auskunft true true .ja .nein = .ja := by decide
example : auskunft true true .ja .ja = .nein := by decide
example : auskunft true true .offen .nein = .offen := by decide
example : auskunft false true .ja .nein = .nein := by decide
example : auskunft true false .ja .nein = .nein := by decide
example : achtWochenEingehalten ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja := by decide +kernel
example : achtWochenEingehalten ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by decide +kernel

/-- Der spätere von zwei Tagen. -/
def spaeter (a b : Datum) : Datum := if Datum.le a b then b else a

/-- Lage am Stichtag, wenn die Freigabe am Tag `ab` beginnt (Lesart: am Tag selbst `offen`). -/
def an (ab stichtag : Datum) : Lage :=
  if Datum.lt stichtag ab then .laeuft ab
  else if Datum.lt ab stichtag then .abgelaufen
  else .offen

/-- Der Jahrestag: der Tag, an dem eine Frist von `jahre` Jahren ab `beginn` endet (Kalenderrechnung). -/
def jahrestag (beginn : Datum) (jahre : Nat) : Datum := Datum.plusJahre beginn jahre

/-- Personenbezogene Unterlagen ohne allgemeine Frist (Ausnahme der Vorschrift, nur die Regel nach dem Tod): `none`, wenn der
    Tod offen ist. -/
def personenLageOhne (nachTodTag : Option Datum) (stichtag : Datum) : Lage :=
  match nachTodTag with
  | none => .offen
  | some t => an t stichtag

/-- Die allgemeine Frist ist nur eine Untergrenze (eine Wertung kann die Frist verlängern): läuft sie am Stichtag, steht
    `laeuft`; sonst ist das Ergebnis offen. -/
def mitOffenerWertung (allgemein stichtag : Datum) : Lage :=
  match an allgemein stichtag with
  | .laeuft ab => .laeuft ab
  | _ => .offen

/-- Der Tag der Freigabe nach dem Tod: der Todestag, oder `nachGeburtJahre` Jahre nach der Geburt, wenn der Tod nicht feststellbar
    ist; `none`, wenn der Tod noch offen ist. -/
def nachTod (nachGeburtJahre : Nat) (geburt : Datum) : Tod → Option Datum
  | .bekannt d => some d
  | .nichtFeststellbar => some (Datum.plusJahre geburt nachGeburtJahre)
  | .offen => none
  | .lebt => none

/-- Lebt die betroffene Person, so gilt unabhängig von der allgemeinen Frist `gesperrtBisTod`, sonst `sonst`. -/
def beiLebend (tod : Tod) (sonst : Lage) : Lage :=
  if tod = .lebt then .gesperrtBisTod else sonst

/-- Lage personenbezogener Unterlagen: frei erst, wenn die allgemeine Frist und die Regel nach dem Tod abgelaufen sind
    (Lesart Zusammentreffen); ohne Todesangabe `offen`. -/
def personenLage (allgemein : Datum) (nachTodTag : Option Datum) (stichtag : Datum) : Lage :=
  match nachTodTag with
  | none => mitOffenerWertung allgemein stichtag
  | some t => an (spaeter allgemein t) stichtag

/-- Vor dem Tag `ab` läuft die Frist. -/
theorem an_laeuft (ab stichtag : Datum) (h : Datum.lt stichtag ab = true) : an ab stichtag = .laeuft ab := by
  unfold an
  simp [h]

/-- Nach dem Tag `ab` ist die Frist abgelaufen. -/
theorem an_abgelaufen (ab stichtag : Datum) (h1 : Datum.lt stichtag ab = false) (h2 : Datum.lt ab stichtag = true) :
    an ab stichtag = .abgelaufen := by
  unfold an
  simp [h1, h2]

/-- Am Tag `ab` selbst steht die Lesart offen. -/
theorem an_am_tag (ab : Datum) : an ab ab = .offen := by
  unfold an
  simp [Datum.lt]

example : an ⟨2015, 3, 1⟩ ⟨2015, 2, 28⟩ = .laeuft ⟨2015, 3, 1⟩ := by decide
example : an ⟨2015, 3, 1⟩ ⟨2015, 3, 1⟩ = .offen := by decide
example : an ⟨2015, 3, 1⟩ ⟨2015, 3, 2⟩ = .abgelaufen := by decide

end AustrianLawLean.Landesarchive
