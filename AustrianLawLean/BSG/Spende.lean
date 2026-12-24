import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Blutspende: Gewinnverbot und unentgeltliche Vollblutspende zur direkten Transfusion (§ 8 Abs 4 BSG 1999)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. Blutsicherheitsgesetz 1999 (BSG 1999),
Gesetzesnummer 10011145, StF BGBl. I Nr. 44/1999. Die Titelliste des RIS (Abruf `P1`) nennt für § 8 das Datum
6. Juli 2005. Sie sagt nicht, ob das der Beginn der heutigen Fassung ist; frühere Fassungen von § 8 sind nicht
gelesen. Die Regel gilt deshalb für Spenden ab dem 6. Juli 2005. Davor gibt `ergebnisZurZeit` `none` zurück.
Dokumentnummer (NOR) von § 8: im Abruf nicht eindeutig zugeordnet, vor der Integration nachzutragen.

Zitat (RIS, geltende Fassung):
* **§ 8 Abs 4 BSG 1999:** „Es ist untersagt, Spendern von Blut oder Blutbestandteilen oder dritten Personen für eine
  Spende einen Gewinn zukommen zu lassen oder zu versprechen. Erfolgt die Blutspende (Vollblut) für Produkte zur direkten
  Transfusion, so hat die Spende gänzlich unbezahlt zu erfolgen. Ein Aufwandersatz ist in diesen Fällen nur dann zulässig,
  wenn der Spender aufgrund eines unmittelbaren Bedarfs in einer akuten Notfallsituation von der Blutspendeeinrichtung zur
  unverzüglichen Spende aufgefordert wurde.“

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim OGH (`Justiz`, Suchworte „Blutsicherheitsgesetz“, Rechtssätze und Text): ein Treffer,
OGH 4 Ob 183/20w (26. November 2020, Dokumentnummer `JJT_20201126_OGH0002_0040OB00183_20W0000_000`, Blutplasmaspende).
Der Beschluss legt § 8 Abs 4 BSG 1999 aus, im Provisorialverfahren (Sicherungsantrag, Revisionsrekurs zurückgewiesen).
Er hält es für vertretbar, dass eine pauschalierte Aufwandsentschädigung von 25 EUR pro Plasmaspende mit der Unentgeltlichkeit
vereinbar ist; die Materialien (ErläutRV 1430 BlgNR 20. GP 38 f) und die Behördenpraxis des Ressorts (Rn 14, 18) werden
herangezogen. Das ist eine Vertretbarkeitsprüfung, kein endgültiges Auslegungsergebnis, und deshalb kein Rechtssatz.
Vwgh und Vfgh: keine Treffer (Abruf vom 24. 12. 2026).

Die Frage, ob ein bloßer Aufwandersatz für andere Spenden ein „Gewinn“ im Sinne des ersten Satzes ist, bleibt damit offen:
der Beschluss hält eine pauschale Entschädigung für vertretbar, entscheidet die Frage aber nicht endgültig. Das Modell lässt
sie als `offenAufwand`.

## Geltungsbeginn

Gelesen: § 29 Abs 1 (Anwendung nur auf Sachverhalte nach dem 10. März 1999). Die Änderungen von § 8 selbst sind im Abruf
nicht als Übergangsregel genannt; die Titelliste nennt das Datum 6. Juli 2005. Die Funktion `ergebnisZurZeit` nimmt den
Stichtag der Spende (`stichtag`) und gibt vor dem 6. Juli 2005 `none`.

## Befunde

* Für Vollblut zur direkten Transfusion ist eine Zahlung ohne akute Notfallaufforderung nie zulässig, auch wenn sie klein ist
  (`vollblut_zahlung_ohne_notfall_nicht_zulaessig`). Schon ein Cent ist ausgeschlossen (`ein_cent_vollblut`).
* Ein feststehender Gewinn entscheidet vor allen anderen Tatsachen (`gewinn_verboten_vorrang`): Die Antwort „nicht zulässig“
  steht fest, auch wenn die Notfall-Ausnahme erfüllt wäre.
* Für andere Spenden gibt der Wortlaut nur den Gewinnbegriff vor. Ein Aufwandersatz dort ist `offenAufwand`, kein
  „zulässig“ und kein „verboten“.

## Nicht modelliert

* § 8 Abs 1 bis 3 und 5 bis 7 (schriftliche Zustimmung, Aufklärung, Datenschutz, Hinweis zu HIV): eigene Bestimmungen, keine
  Zahlung.
* Der Begriff „Gewinn“ und die Höhe eines angemessenen Aufwandersatzes: Wertungen, die der Wortlaut nicht festlegt. Im Modell
  sind sie nicht ausgerechnet.
* Die Fassungen von § 8 vor dem 6. Juli 2005 (nicht gelesen): `ergebnisZurZeit` gibt `none`, kein Ergebnis.
* Verordnungen nach § 21 BSG 1999 und die Eigenblutspende nach § 2 Abs 1a.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BSG.Spende

open AustrianLawLean.Grundlagen

/-- Art der Spende: Vollblut für Produkte zur direkten Transfusion (§ 8 Abs 4 Satz 2) oder eine andere Spende. -/
inductive Art where
  | vollblutDirekteTransfusion
  | andere
  deriving DecidableEq, Repr

/-- Tatsachen einer Spende. Alle Felder sind Pflicht, es gibt keine Voreinstellung. -/
structure Spende where
  /-- Art der Spende (siehe `Art`). -/
  art : Art
  /-- Ein Gewinn wurde dem Spender oder einem Dritten für die Spende zugesagt oder versprochen (§ 8 Abs 4 Satz 1). -/
  gewinnZugesagt : Bool
  /-- Aufwandersatz in Cent; `0` heißt, dass keiner gezahlt oder zugesagt ist. -/
  aufwandCent : Nat
  /-- Akute Notfallsituation mit unmittelbarem Bedarf und unverzügliche Aufforderung durch die Einrichtung (§ 8 Abs 4 Satz 3). -/
  notfallAufforderung : Bool
  deriving DecidableEq, Repr

/-- Ergebnis nach § 8 Abs 4 BSG 1999. `offenAufwand` ist eine offene Lesart, kein Ja und kein Nein. -/
inductive Ergebnis where
  /-- Ein Gewinn ist zugesagt oder versprochen (§ 8 Abs 4 Satz 1). Feststehend. -/
  | gewinnVerboten
  /-- Vollblut zur direkten Transfusion, Aufwandersatz ohne akute Notfallaufforderung (§ 8 Abs 4 Sätze 2 und 3). -/
  | unbezahltVerletzt
  /-- Keine Zahlung, oder eine Zahlung im Rahmen der Ausnahme. -/
  | zulaessig
  /-- Andere Spende mit Aufwandersatz: der Wortlaut sagt nicht, ob das ein „Gewinn“ ist (offene Lesart). -/
  | offenAufwand
  deriving DecidableEq, Repr

/-- Das Ergebnis nach § 8 Abs 4. Ein feststehender Gewinn kommt zuerst (`gewinnVerboten`). -/
def ergebnis (s : Spende) : Ergebnis :=
  if s.gewinnZugesagt then .gewinnVerboten
  else match s.art with
    | .vollblutDirekteTransfusion =>
        if s.aufwandCent = 0 then .zulaessig
        else if s.notfallAufforderung then .zulaessig
        else .unbezahltVerletzt
    | .andere =>
        if s.aufwandCent = 0 then .zulaessig else .offenAufwand

/-- Ab dem 6. Juli 2005 gilt die Fassung von § 8, die der Abruf zeigt (Titelliste `P1`). -/
def fassungAb : Datum := { jahr := 2005, monat := 7, tag := 6 }

/-- Das Ergebnis für eine Spende am `stichtag`. Vor `fassungAb` ist die Fassung nicht gelesen: `none`. -/
def ergebnisZurZeit (stichtag : Datum) (s : Spende) : Option Ergebnis :=
  if Datum.le fassungAb stichtag then some (ergebnis s) else none

/-- Eine Spende aus ihren Tatsachen, in der Reihenfolge der Felder. -/
def mk (art : Art) (gewinn : Bool) (aufwand : Nat) (notfall : Bool) : Spende :=
  ⟨art, gewinn, aufwand, notfall⟩

/-! ## Sätze -/

/-- Ein feststehender Gewinn ist immer „verboten“, unabhängig von Art, Aufwand und Notfall (§ 8 Abs 4 Satz 1). -/
theorem gewinn_verboten_vorrang (s : Spende) (h : s.gewinnZugesagt = true) :
    ergebnis s = .gewinnVerboten := by
  simp [ergebnis, h]

/-- Vollblut zur direkten Transfusion: eine Zahlung ohne akute Notfallaufforderung ist nie zulässig (§ 8 Abs 4 Satz 2 und 3). -/
theorem vollblut_zahlung_ohne_notfall_nicht_zulaessig (s : Spende)
    (hart : s.art = .vollblutDirekteTransfusion) (hgewinn : s.gewinnZugesagt = false)
    (hauf : s.aufwandCent ≠ 0) (hnotfall : s.notfallAufforderung = false) :
    ergebnis s = .unbezahltVerletzt := by
  simp [ergebnis, hart, hgewinn, hauf, hnotfall]

/-- Die Grenze liegt bei null: schon ein Cent Aufwandersatz ist bei Vollblut zur direkten Transfusion ohne Notfall nicht zulässig. -/
theorem ein_cent_vollblut :
    ergebnis (mk .vollblutDirekteTransfusion false 1 false) = .unbezahltVerletzt := by
  decide

/-- Der Notfall erlaubt den Aufwandersatz: dieselbe Zahlung mit akuter Notfallaufforderung ist zulässig. -/
theorem notfall_erlaubt_aufwand :
    ergebnis (mk .vollblutDirekteTransfusion false 1 true) = .zulaessig := by
  decide

/-- Bei anderen Spenden mit Aufwandersatz bleibt die Antwort offen; sie wird nicht als „zulässig“ ausgegeben. -/
theorem andere_aufwand_offen :
    ergebnis (mk .andere false 5000 false) = .offenAufwand := by
  decide

/-- Ohne Zahlung und ohne Gewinn ist jede Spende zulässig (Beispiel für alle Arten). -/
theorem ohne_zahlung_zulaessig (s : Spende) (hgewinn : s.gewinnZugesagt = false) (h0 : s.aufwandCent = 0) :
    ergebnis s = .zulaessig := by
  cases hart : s.art <;> simp [ergebnis, hgewinn, h0, hart]

/-- Nicht-Leerheit: der Gewinn schlägt den Notfall, beide Tatsachen sind erfüllt. -/
example : ergebnis (mk .vollblutDirekteTransfusion true 1 true) = .gewinnVerboten := by
  decide

/-- Zeitgrenze: am Tag vor dem 6. Juli 2005 ist nichts festgestellt, am 6. Juli 2005 gilt die gelesene Fassung. -/
theorem zeit_grenze :
    ergebnisZurZeit { jahr := 2005, monat := 7, tag := 5 } (mk .andere false 0 false) = none ∧
    ergebnisZurZeit { jahr := 2005, monat := 7, tag := 6 } (mk .andere false 0 false) = some .zulaessig := by
  decide

end AustrianLawLean.BSG.Spende
