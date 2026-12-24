import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Blutspende: Gewinnverbot und unentgeltliche Vollblutspende zur direkten Transfusion (§ 8 Abs 4 BSG 1999)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Blutsicherheitsgesetz 1999 (BSG 1999),
Gesetzesnummer `10011145`: § 2 (`NOR40061663`), § 8 (`NOR40066050`), StF BGBl. I Nr. 44/1999.

Die Titelliste des RIS nennt für § 8 das Datum
6. Juli 2005. Sie sagt nicht, ob das der Beginn der heutigen Fassung ist; frühere Fassungen von § 8 sind nicht
gelesen. Die Regel gilt deshalb für Spenden ab dem 6. Juli 2005. Davor gibt `ergebnisZurZeit` `none` zurück.

Zitat (RIS, geltende Fassung):
* **§ 2 Abs 1 BSG 1999:** „Dieses Bundesgesetz findet keine Anwendung auf die Gewinnung und Testung von Blut oder
  Blutbestandteilen von Personen, denen Blut oder Blutbestandteile zu diagnostischen Zwecken im Rahmen ihrer ärztlichen
  Behandlung entnommen werden.“ § 2 Abs 3 nimmt die Gewinnung zur klinischen Prüfung aus, soweit die dort genannten
  Voraussetzungen der Ethikkommission erfüllt sind (Eingabe `ausgenommen`).
* **§ 8 Abs 4 BSG 1999:** „Es ist untersagt, Spendern von Blut oder Blutbestandteilen oder dritten Personen für eine
  Spende einen Gewinn zukommen zu lassen oder zu versprechen. Erfolgt die Blutspende (Vollblut) für Produkte zur direkten
  Transfusion, so hat die Spende gänzlich unbezahlt zu erfolgen. Ein Aufwandersatz ist in diesen Fällen nur dann zulässig,
  wenn der Spender aufgrund eines unmittelbaren Bedarfs in einer akuten Notfallsituation von der Blutspendeeinrichtung zur
  unverzüglichen Spende aufgefordert wurde.“

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim OGH (`Justiz`, Suchworte ‚Blutsicherheitsgesetz‘, Rechtssätze und Text): ein Treffer,
OGH 4 Ob 183/20w (26. November 2020, Dokumentnummer `JJT_20201126_OGH0002_0040OB00183_20W0000_000`,
ECLI:AT:OGH0002:2021:E130205, Blutplasmaspende).
Entschieden wurde über einen Sicherungsantrag in einem Lauterkeitsstreit: Das Rekursgericht hielt es für vertretbar,
pauschalierte Aufwandersätze für Reisekosten und Zeitaufwand von 25 EUR je Plasmaspende als mit § 8 Abs 4 BSG 1999 vereinbar
anzusehen (Rn 11); der OGH sah darin keine aufzugreifende Fehlbeurteilung und wies den Revisionsrekurs zurück (Rn 12 bis 19),
unter Hinweis auf die Materialien (ErläutRV 1430 BlgNR 20. GP 38 f, hier nur aus dem Beschluss wiedergegeben, Rn 14) und die
Behördenpraxis (Rn 18). Das ist eine Prüfung der Vertretbarkeit, keine eigene abschließende Auslegung, und kein Rechtssatz.
Vwgh und Vfgh: keine Treffer (Abruf vom 24. 12. 2026).

Ob ein Aufwandersatz für andere Spenden ein Gewinn im Sinne des ersten Satzes ist, entscheidet der Beschluss nicht
abschließend. Er spricht dafür, dass ein angemessener pauschaler Ersatz kein Gewinn ist; das Modell führt den Fall trotzdem als
`offenAufwand`, weil die Angemessenheit eine Wertung ist und die Frage nur auf Vertretbarkeit geprüft wurde.

## Geltungsbeginn

Gelesen: § 29 Abs 1 (Anwendung nur auf Sachverhalte nach dem 10. März 1999). Die Änderungen von § 8 selbst sind im Abruf
nicht als Übergangsregel genannt; die Titelliste nennt das Datum 6. Juli 2005. Die Funktion `ergebnisZurZeit` nimmt den
Stichtag der Spende (`stichtag`) und gibt vor dem 6. Juli 2005 `none`.

## Befunde

* Bei Vollblut zur direkten Transfusion verletzt jede Zahlung die Unentgeltlichkeit, wenn keine akute Notfallaufforderung
  vorliegt, kein Gewinn zugesagt und keine Ausnahme des § 2 gegeben ist (`unbezahlt_verletzt_gdw`).
* Für andere Spenden nennt der Wortlaut nur das Gewinnverbot. Ein Aufwandersatz dort ist `offenAufwand`, kein
  ‚zulässig‘ und kein ‚verboten‘.

## Nicht modelliert

* § 8 Abs 1 bis 3 und 5 bis 7 (schriftliche Zustimmung, Aufklärung, Datenschutz, Hinweis zu HIV): eigene Bestimmungen, keine
  Zahlung.
* Der Begriff „Gewinn“ und die Höhe eines angemessenen Aufwandersatzes: Wertungen, die der Wortlaut nicht festlegt. Im Modell
  sind sie nicht ausgerechnet.
* Die Fassungen von § 8 vor dem 6. Juli 2005 (nicht gelesen): `ergebnisZurZeit` gibt `none`, kein Ergebnis.
* Verordnungen nach § 21 BSG 1999 und die Eigenblutspende nach § 2 Abs 1a: Das Modell setzt voraus, dass keine
  Eigenblutspende vorliegt.
* Ob und wie weit die Ethikkommission nach § 2 Abs 3 eine Abweichung für gerechtfertigt erachtet hat: Eingabe `ausgenommen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 4 BSG 1999: Gewinnverbot und unentgeltliche Vollblutspende zur direkten Transfusion | `unbezahlt_verletzt_gdw`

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
  /-- Ein Gewinn wurde dem Spender oder einem Dritten für die Spende zugesagt oder versprochen (§ 8 Abs 4 Satz 1). `false` heißt:
  Kein Gewinn steht fest; ein bloßer Aufwandersatz steht in `aufwandCent`. -/
  gewinnZugesagt : Bool
  /-- Aufwandersatz in Cent; `0` heißt, dass keiner gezahlt oder zugesagt ist. -/
  aufwandCent : Nat
  /-- Akute Notfallsituation mit unmittelbarem Bedarf und unverzügliche Aufforderung durch die Einrichtung (§ 8 Abs 4 Satz 3). -/
  notfallAufforderung : Bool
  /-- § 8 Abs 4 ist auf diese Gewinnung nicht anzuwenden: ein Fall des § 2 Abs 1 (diagnostische Entnahme), oder klinische Prüfung,
  für die die Ethikkommission gerade die Abweichung von § 8 Abs 4 für gerechtfertigt erachtet hat (§ 2 Abs 3 nimmt nur ‚insofern‘
  aus). Eine genehmigte Prüfung mit einer anderen Abweichung ist `false`. -/
  ausgenommen : Bool
  deriving DecidableEq, Repr

/-- Ergebnis nach § 8 Abs 4 BSG 1999. `offenAufwand` ist eine offene Lesart, kein Ja und kein Nein. -/
inductive Ergebnis where
  /-- § 2 Abs 1 oder 3: Das Gesetz ist auf diese Gewinnung nicht anzuwenden. Keine Aussage „zulässig“. -/
  | nichtAnwendbar
  /-- Ein Gewinn ist zugesagt oder versprochen (§ 8 Abs 4 Satz 1). Feststehend. -/
  | gewinnVerboten
  /-- Vollblut zur direkten Transfusion, Aufwandersatz ohne akute Notfallaufforderung (§ 8 Abs 4 Sätze 2 und 3). -/
  | unbezahltVerletzt
  /-- Keine Zahlung, oder eine Zahlung im Rahmen der Ausnahme. -/
  | zulaessig
  /-- Andere Spende mit Aufwandersatz: der Wortlaut sagt nicht, ob das ein „Gewinn“ ist (offene Lesart). -/
  | offenAufwand
  deriving DecidableEq, Repr

/-- Das Ergebnis nach § 8 Abs 4. Zuerst die Ausnahmen des § 2 (`nichtAnwendbar`), dann ein feststehender Gewinn
(`gewinnVerboten`). -/
def ergebnis (s : Spende) : Ergebnis :=
  if s.ausgenommen then .nichtAnwendbar
  else if s.gewinnZugesagt then .gewinnVerboten
  else match s.art with
    | .vollblutDirekteTransfusion =>
        if s.aufwandCent = 0 then .zulaessig
        else if s.notfallAufforderung then .zulaessig
        else .unbezahltVerletzt
    | .andere =>
        if s.aufwandCent = 0 then .zulaessig else .offenAufwand

/-- Ab dem 6. Juli 2005 gilt die Fassung von § 8, die der Abruf zeigt (Titelliste). -/
def fassungAb : Datum := { jahr := 2005, monat := 7, tag := 6 }

/-- Das Ergebnis für eine Spende am `stichtag`. Vor `fassungAb` ist die Fassung nicht gelesen: `none`. -/
def ergebnisZurZeit (stichtag : Datum) (s : Spende) : Option Ergebnis :=
  if Datum.le fassungAb stichtag then some (ergebnis s) else none

/-- Eine Spende aus ihren Tatsachen, in der Reihenfolge der Felder. -/
def mk (art : Art) (gewinn : Bool) (aufwand : Nat) (notfall : Bool) (ausgenommen : Bool) : Spende :=
  ⟨art, gewinn, aufwand, notfall, ausgenommen⟩

/-! ## Sätze -/

/-- `unbezahltVerletzt` genau dann, wenn keine Ausnahme des § 2 vorliegt, kein Gewinn zugesagt ist, es Vollblut zur direkten
Transfusion ist, etwas gezahlt wird und keine akute Notfallaufforderung vorlag (§ 8 Abs 4 Sätze 2 und 3). -/
theorem unbezahlt_verletzt_gdw (s : Spende) :
    ergebnis s = .unbezahltVerletzt ↔ s.ausgenommen = false ∧ s.gewinnZugesagt = false ∧
      s.art = .vollblutDirekteTransfusion ∧ s.aufwandCent ≠ 0 ∧ s.notfallAufforderung = false := by
  obtain ⟨art, g, a, n, x⟩ := s
  cases art <;> cases g <;> cases n <;> cases x <;> by_cases h : a = 0 <;> simp [ergebnis, h]

/-- Ausgewiesen (entfaltet die Definition): Ein zugesagter Gewinn ist verboten, soweit das Gesetz anzuwenden ist. -/
theorem gewinn_verboten_vorrang (s : Spende) (hx : s.ausgenommen = false) (h : s.gewinnZugesagt = true) :
    ergebnis s = .gewinnVerboten := by
  simp [ergebnis, hx, h]

/-- Ausgewiesen: Die Ausnahmen des § 2 gehen allem vor. -/
theorem ausnahme_nicht_anwendbar (s : Spende) (h : s.ausgenommen = true) : ergebnis s = .nichtAnwendbar := by
  simp [ergebnis, h]

/-- Ausgewiesen: Die Grenze liegt bei null, schon ein Cent ist ohne Notfall nicht zulässig. -/
theorem ein_cent_vollblut :
    ergebnis (mk .vollblutDirekteTransfusion false 1 false false) = .unbezahltVerletzt := by
  decide

/-- Ausgewiesen: dieselbe Zahlung mit akuter Notfallaufforderung ist zulässig. -/
theorem notfall_erlaubt_aufwand :
    ergebnis (mk .vollblutDirekteTransfusion false 1 true false) = .zulaessig := by
  decide

/-- Ausgewiesen: Bei anderen Spenden mit Aufwandersatz bleibt die Antwort offen. -/
theorem andere_aufwand_offen :
    ergebnis (mk .andere false 5000 false false) = .offenAufwand := by
  decide

/-- Ohne Zahlung und ohne Gewinn ist jede Spende zulässig, auf die das Gesetz anzuwenden ist. -/
theorem ohne_zahlung_zulaessig (s : Spende) (hx : s.ausgenommen = false) (hgewinn : s.gewinnZugesagt = false)
    (h0 : s.aufwandCent = 0) : ergebnis s = .zulaessig := by
  cases hart : s.art <;> simp [ergebnis, hx, hgewinn, h0, hart]

/-- Nicht-Leerheit: der Gewinn schlägt den Notfall; eine diagnostische Entnahme fällt nicht unter das Gesetz. -/
example : ergebnis (mk .vollblutDirekteTransfusion true 1 true false) = .gewinnVerboten ∧
    ergebnis (mk .andere true 100 false true) = .nichtAnwendbar := by
  decide

/-- Zeitgrenze: am Tag vor dem 6. Juli 2005 ist nichts festgestellt, am 6. Juli 2005 gilt die gelesene Fassung. -/
theorem zeit_grenze :
    ergebnisZurZeit { jahr := 2005, monat := 7, tag := 5 } (mk .andere false 0 false false) = none ∧
    ergebnisZurZeit { jahr := 2005, monat := 7, tag := 6 } (mk .andere false 0 false false) = some .zulaessig := by
  decide

end AustrianLawLean.BSG.Spende
