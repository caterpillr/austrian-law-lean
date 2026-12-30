import AustrianLawLean.Grundlagen.Datum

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
* **Zählweise:** Die Jahre werden nach dem Kalender gezählt (`Datum.plusJahre`); fehlt der 29. Februar im Zieljahr, ist es
  der 28. Februar (Beginn 29. 2. 2004 und 30 Jahre: 28. 2. 2034).
* **Lebende Person:** Lebt die betroffene Person und hat sie nicht eingewilligt, ist gesperrt (`gesperrtBisTod`), auch wenn
  die allgemeine Frist schon abgelaufen ist (`mitLebender`).
* **Zusammentreffen:** Für personenbezogene Unterlagen gilt die allgemeine Frist und die Regel nach dem Tod. Frei ist erst,
  wenn beide abgelaufen sind (der spätere Tag zählt). Wo eine Ausnahme die allgemeine Frist aufhebt (etwa öffentlich vor der
  Übergabe), bleibt nur die Regel nach dem Tod (`personenLageOhne`). Das ist die strengere Lesart; eine Lesart, nach der allein der Tod
  gilt, würde früher freigeben und ist nicht gewählt.
* **Fassung:** Vor dem Tag, ab dem die modellierte Fassung gilt, steht im Modul `nichtGeregelt`.

Nicht geprüft: Zugang im Einzelfall vor Ablauf der Frist, Verweigerungsgründe und Benutzungsordnung (je Gesetz im Modul).

## Geltungsbeginn

Der Baustein hat kein eigenes Datum. Jedes Gesetz nennt im Kopf seine Fassung und setzt in `lage` den Tag davor als
`nichtGeregelt`; die Funktionen dieses Bausteins bekommen den Stichtag als Parameter.

## Befunde

* Eine Frist, die ab einem Beginn läuft, gibt an jedem Stichtag genau eine Lage: läuft, am Jahrestag offen oder abgelaufen
  (`an_laeuft`, `an_am_tag`, `an_abgelaufen`; diese Sätze entfalten nur die Definition `an`).
* Eine Wertung, die die Frist verlängern kann, macht eine laufende Frist nicht offen: `mitOffenerWertung`.

## Nicht modelliert

* Mehrere betroffene Personen: `lage` eines Gesetzes gilt für genau eine; für jede eigens aufrufen.
* Die Fristberechnung über Monate oder Tage: die Landesgesetze zählen in Jahren.
-/

namespace AustrianLawLean.Landesarchive

open AustrianLawLean.Grundlagen

/-- Todesangabe einer betroffenen Person. -/
inductive Tod where
  /-- Der Todestag ist bekannt. -/
  | bekannt (todestag : Datum)
  /-- Der Todestag ist nach dem Maßstab des Gesetzes nicht feststellbar (K-LAG: auch ‚nur mit unverhältnismäßigem Aufwand‘;
      NÖ AG und Oö. Archivgesetz: ‚nur mit großem Aufwand‘; Wien: nur ‚nicht feststellbar‘). -/
  | nichtFeststellbar
  /-- Die betroffene Person lebt. -/
  | lebt
  /-- Der Tod ist noch nicht geklärt (Tatsachenfrage). -/
  | offen
  deriving DecidableEq, Repr

/-- Lage eines Archivguts am Stichtag. -/
inductive Lage where
  /-- Nach dem Text gilt für diese Unterlagen keine Schutzfrist. -/
  | keineSchutzfrist
  /-- Die Schutzfrist läuft; frühestens ab dem Tag `ab` ist das Archivgut freigegeben. -/
  | laeuft (ab : Datum)
  /-- Die Schutzfrist ist abgelaufen. -/
  | abgelaufen
  /-- Die betroffene Person lebt und hat nicht eingewilligt: gesperrt, frühestens mit dem Tod frei (kein Tag bekannt). -/
  | gesperrtBisTod
  /-- Am Grenztag selbst: die Lesart (Jahrestag, Todestag) entscheidet. -/
  | offen
  /-- Der Stichtag liegt vor der modellierten Fassung, oder die Eingabe reicht nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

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
    ist; `none`, wenn der Tod noch offen ist oder die Person lebt (dann `mitLebender`). -/
def nachTod (nachGeburtJahre : Nat) (geburt : Datum) : Tod → Option Datum
  | .bekannt d => some d
  | .nichtFeststellbar => some (Datum.plusJahre geburt nachGeburtJahre)
  | .offen => none
  | .lebt => none

/-- Regel ‚erst mit dem Tod‘ für eine lebende Person ohne Einwilligung: gesperrt, unabhängig von `rest`. -/
def mitLebender (t : Tod) (rest : Lage) : Lage :=
  match t with
  | .lebt => .gesperrtBisTod
  | _ => rest

/-- Lage personenbezogener Unterlagen: frei erst, wenn die allgemeine Frist und die Regel nach dem Tod abgelaufen sind
    (Lesart Zusammentreffen); ohne Todesangabe `laeuft`, solange die allgemeine Frist läuft, sonst `offen`. -/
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
