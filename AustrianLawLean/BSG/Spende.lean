import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle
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
  Behandlung entnommen werden.“ (Eingabe `diagnostisch`.)
* **§ 2 Abs 3 BSG 1999:** „Dieses Bundesgesetz findet insofern keine Anwendung auf die Gewinnung von Blut oder
  Blutbestandteilen, die zur klinischen Prüfung entnommen werden, als der zuständigen Ethikkommission (§ 41
  Arzneimittelgesetz, BGBl. Nr. 185/1983, § 58 Medizinproduktegesetz, BGBl. Nr. 657/1996, bzw. die zu § 8c des KAKuG,
  BGBl. Nr. 1/1957, erlassenen Ausführungsbestimmungen) alle für die Beurteilung der Erforderlichkeit der Abweichung von den
  Vorschriften dieses Bundesgesetzes notwendigen Unterlagen zur Verfügung gestellt wurden und die Ethikkommission diese
  Abweichung im Sinne des Schutzes der Spender und Prüfungsteilnehmer nach dem Stand der Wissenschaften für gerechtfertigt
  erachtet.“ (Eingaben `klinischePruefung`, `unterlagenVorgelegt`, `abweichungGerechtfertigt`.)
* **§ 8 Abs 4 BSG 1999:** „Es ist untersagt, Spendern von Blut oder Blutbestandteilen oder dritten Personen für eine
  Spende einen Gewinn zukommen zu lassen oder zu versprechen. Erfolgt die Blutspende (Vollblut) für Produkte zur direkten
  Transfusion, so hat die Spende gänzlich unbezahlt zu erfolgen. Ein Aufwandersatz ist in diesen Fällen nur dann zulässig,
  wenn der Spender aufgrund eines unmittelbaren Bedarfs in einer akuten Notfallsituation von der Blutspendeeinrichtung zur
  unverzüglichen Spende aufgefordert wurde.“

## Rechtsprechung

Suchweg am 24. Dezember 2026: Suchwort ‚Blutsicherheitsgesetz‘ bei `Justiz`, `Vwgh`, `Vfgh`, `Lvwg` und `Bvwg`, je in den
Rechtssätzen und in den Entscheidungstexten; `Justiz` außerdem nach der Norm ‚BSG 1999 § 8‘ (keine Treffer).

* OGH 4 Ob 183/20w (26. November 2020, Dokumentnummer `JJT_20201126_OGH0002_0040OB00183_20W0000_000`,
  ECLI:AT:OGH0002:2021:E130205, Blutplasmaspende): Entschieden wurde über einen Sicherungsantrag in einem Lauterkeitsstreit. Das
  Erstgericht verbot eine als ‚Prämie‘ bezeichnete Zahlung und Vermittlungsprämien, das Rekursgericht bestätigte das (Rn 4 bis
  6); darüber hatte der OGH nicht zu entscheiden (Rn 7). Das Rekursgericht hielt es für vertretbar, pauschalierte
  Aufwandersätze für Reisekosten und Zeitaufwand von 25 EUR je Plasmaspende als mit § 8 Abs 4 BSG 1999 vereinbar anzusehen
  (Rn 11); der OGH sah darin keine aufzugreifende Fehlbeurteilung und wies den Revisionsrekurs zurück (Rn 12 bis 19). Er stützt
  sich auf die Materialien (ErläutRV 1430 BlgNR 20. GP 38 f, hier nur aus dem Beschluss wiedergegeben, Rn 14) und die
  Behördenpraxis (Rn 18): Die Pauschale muss in einem angemessenen Verhältnis zum tatsächlichen Aufwand stehen. Das ist eine
  Prüfung der Vertretbarkeit, keine eigene abschließende Auslegung, und kein Rechtssatz.
* VwGH 14. November 2019, Ra 2018/11/0065 (ECLI:AT:VWGH:2019:RA2018110065.L00), und LVwG Wien (VGW-001/062/8778/2017 und
  VGW-001/009/15465/2019/E): zur Anwendung auf Eigenblut; der VwGH ließ die Frage offen (Näheres in `BSG/Strafen.lean`).

Ob ein Aufwandersatz für andere Spenden ein Gewinn im Sinne des ersten Satzes ist, entscheidet der Beschluss nicht
abschließend. Er spricht dafür, dass ein angemessener pauschaler Ersatz kein Gewinn ist. Das Modell führt die Frage als Wertung
zum Gewinn (Voreinstellung offen), die der Aufrufer entscheidet.

## Geltungsbeginn

Gelesen: § 29 Abs 1 (Anwendung nur auf Sachverhalte nach dem 10. März 1999). Die Änderungen von § 8 selbst sind im Abruf
nicht als Übergangsregel genannt; die Titelliste nennt das Datum 6. Juli 2005. Die Funktion `ergebnisZurZeit` nimmt den
Stichtag der Spende (`stichtag`) und gibt vor dem 6. Juli 2005 `none`.

## Befunde

* Bei Vollblut zur direkten Transfusion verletzt jede Zahlung ohne akute Notfallaufforderung die Unentgeltlichkeit, gleich wie
  die Gewinnfrage beurteilt wird (`unbezahlt_verletzt_gdw`).
* In allen anderen Fällen hängt die Antwort an der Wertung, ob die Zuwendung ein Gewinn ist (§ 8 Abs 4 Satz 1): Ist sie
  offen, ist auch das Ergebnis offen, auch bei einem Aufwandersatz im Notfall (`notfall_gewinn_offen`).

## Nicht modelliert

* § 8 Abs 1 und 2 (Zustimmung, Aufklärung) stehen in `BSG/Spender.lean`; § 8 Abs 3 und 5 bis 7 (Hinweise, Privatsphäre,
  Daten) sind nicht modelliert.
* Der Begriff „Gewinn“ und die Höhe eines angemessenen Aufwandersatzes: Wertungen, die der Wortlaut nicht festlegt. Im Modell
  sind sie nicht ausgerechnet, die Frage nach dem Gewinn ist eine eigene Eingabe.
* Die Fassungen von § 8 vor dem 6. Juli 2005 (nicht gelesen): `ergebnisZurZeit` gibt `none`, kein Ergebnis.
* Verordnungen nach § 21 BSG 1999 und die Eigenblutspende nach § 2 Abs 1a: Das Modell setzt voraus, dass keine
  Eigenblutspende vorliegt.
* Ob die Ethikkommission nach § 2 Abs 3 gerade die Abweichung von § 8 Abs 4 für gerechtfertigt erachtet hat: Eingabe
  `abweichungGerechtfertigt` (§ 2 Abs 3 nimmt nur ‚insofern‘ aus).
* § 2 Abs 4 (Verwendung nur in der klinischen Prüfung) und § 2 Abs 2 (nicht an andere Personen anwenden).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 8 Abs 4 BSG 1999: Gewinnverbot und unentgeltliche Vollblutspende zur direkten Transfusion | `unbezahlt_verletzt_gdw`

namespace AustrianLawLean.BSG.Spende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Art der Spende: Vollblut für Produkte zur direkten Transfusion (§ 8 Abs 4 Satz 2) oder eine andere Spende. -/
inductive Art where
  | vollblutDirekteTransfusion
  | andere
  deriving DecidableEq, Repr

/-- Tatsachen einer Spende. Nur die Wertung `gewinn` hat eine Voreinstellung (`.offen`). -/
structure Spende where
  /-- Art der Spende (siehe `Art`). -/
  art : Art
  /-- § 8 Abs 4 Satz 1: Dem Spender oder einem Dritten wurde für die Spende ein Gewinn zukommen gelassen oder versprochen. Die
  Wertung erfasst auch einen Aufwandersatz: `.nein` heißt, er ist kein Gewinn. -/
  gewinn : Wertung := .offen
  /-- Aufwandersatz in Cent; `0` heißt, dass keiner gezahlt oder zugesagt ist. -/
  aufwandCent : Nat
  /-- Akute Notfallsituation mit unmittelbarem Bedarf und unverzügliche Aufforderung durch die Einrichtung (§ 8 Abs 4 Satz 3). -/
  notfallAufforderung : Bool
  /-- § 2 Abs 1: Blut zu diagnostischen Zwecken im Rahmen der ärztlichen Behandlung entnommen. -/
  diagnostisch : Bool
  /-- § 2 Abs 3: zur klinischen Prüfung entnommen. -/
  klinischePruefung : Bool
  /-- § 2 Abs 3: Der zuständigen Ethikkommission wurden alle notwendigen Unterlagen zur Verfügung gestellt. -/
  unterlagenVorgelegt : Bool
  /-- § 2 Abs 3: Die Ethikkommission erachtet die Abweichung von § 8 Abs 4 für gerechtfertigt. -/
  abweichungGerechtfertigt : Bool
  deriving DecidableEq, Repr

/-- Ergebnis nach § 8 Abs 4 BSG 1999. `offen` ist keine Antwort, weder Ja noch Nein. -/
inductive Ergebnis where
  /-- § 2 Abs 1 oder 3: Das Gesetz ist auf diese Gewinnung nicht anzuwenden. Keine Aussage „zulässig“. -/
  | nichtAnwendbar
  /-- Ein Gewinn wird zukommen gelassen oder versprochen (§ 8 Abs 4 Satz 1). -/
  | gewinnVerboten
  /-- Vollblut zur direkten Transfusion, Aufwandersatz ohne akute Notfallaufforderung (§ 8 Abs 4 Sätze 2 und 3). -/
  | unbezahltVerletzt
  /-- Kein Gewinn, und bei Vollblut zur direkten Transfusion keine Zahlung oder eine im Notfall. -/
  | zulaessig
  /-- Die Wertung, ob die Zuwendung ein Gewinn ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton Exakt)

instance : Verfeinerbar Ergebnis := Verfeinerbar.flach Ergebnis.offen

/-- § 2 Abs 1 und 3: die Ausnahmen, in denen § 8 Abs 4 nicht anzuwenden ist. -/
def ausgenommen (s : Spende) : Bool :=
  s.diagnostisch || (s.klinischePruefung && s.unterlagenVorgelegt && s.abweichungGerechtfertigt)

/-- § 8 Abs 4 Sätze 2 und 3: Vollblut zur direkten Transfusion, Zahlung, keine Notfallaufforderung. Das steht aus den Tatsachen
fest, ohne die Gewinnfrage. -/
def unbezahltBruch (s : Spende) : Bool :=
  decide (s.art = .vollblutDirekteTransfusion) && decide (s.aufwandCent ≠ 0) && !s.notfallAufforderung

/-- Das Ergebnis nach § 8 Abs 4. Zuerst die Ausnahmen des § 2 (`nichtAnwendbar`), dann der feststehende Verstoß gegen die
Unentgeltlichkeit (`unbezahltVerletzt`), dann die Wertung zum Gewinn. -/
def ergebnis (s : Spende) : Ergebnis :=
  if ausgenommen s then .nichtAnwendbar
  else if unbezahltBruch s then .unbezahltVerletzt
  else match s.gewinn with
    | .ja => .gewinnVerboten
    | .nein => .zulaessig
    | .offen => .offen

/-- Ab dem 6. Juli 2005 gilt die Fassung von § 8, die der Abruf zeigt (Titelliste). -/
def fassungAb : Datum := { jahr := 2005, monat := 7, tag := 6 }

/-- Das Ergebnis für eine Spende am `stichtag`. Vor `fassungAb` ist die Fassung nicht gelesen: `none`. -/
def ergebnisZurZeit (stichtag : Datum) (s : Spende) : Option Ergebnis :=
  if Datum.le fassungAb stichtag then some (ergebnis s) else none

/-- Beispiel-Spende ohne die Ausnahmen des § 2, für Sätze und Fragen. -/
def beispiel (art : Art) (gewinn : Wertung) (aufwand : Nat) (notfall : Bool) : Spende :=
  { art := art, gewinn := gewinn, aufwandCent := aufwand, notfallAufforderung := notfall, diagnostisch := false,
    klinischePruefung := false, unterlagenVorgelegt := false, abweichungGerechtfertigt := false }

/-! ## Sätze -/

/-- `unbezahltVerletzt` genau dann, wenn keine Ausnahme des § 2 vorliegt, es Vollblut zur direkten Transfusion ist, etwas
gezahlt wird und keine akute Notfallaufforderung vorlag (§ 8 Abs 4 Sätze 2 und 3), gleich wie der Gewinn beurteilt wird. -/
theorem unbezahlt_verletzt_gdw (s : Spende) :
    ergebnis s = .unbezahltVerletzt ↔ ausgenommen s = false ∧ s.art = .vollblutDirekteTransfusion ∧
      s.aufwandCent ≠ 0 ∧ s.notfallAufforderung = false := by
  unfold ergebnis unbezahltBruch
  cases ausgenommen s <;> cases s.art <;> cases s.notfallAufforderung <;> cases s.gewinn <;>
    by_cases h : s.aufwandCent = 0 <;> simp [h]

/-- Ausgewiesen (entfaltet die Definition): Ein Gewinn ist verboten, soweit das Gesetz anzuwenden ist und nicht schon die
Unentgeltlichkeit verletzt ist. -/
theorem gewinn_verboten_vorrang (s : Spende) (hx : ausgenommen s = false) (hb : unbezahltBruch s = false)
    (h : s.gewinn = .ja) : ergebnis s = .gewinnVerboten := by
  simp [ergebnis, hx, hb, h]

/-- Ausgewiesen: Die Ausnahmen des § 2 gehen allem vor. -/
theorem ausnahme_nicht_anwendbar (s : Spende) (h : ausgenommen s = true) : ergebnis s = .nichtAnwendbar := by
  simp [ergebnis, h]

/-- § 2 Abs 3 verlangt Prüfung, Unterlagen und Rechtfertigung zusammen; fehlt eines, gilt das Gesetz. -/
theorem klinisch_alle_noetig (s : Spende) (hd : s.diagnostisch = false) :
    ausgenommen s = true ↔ s.klinischePruefung = true ∧ s.unterlagenVorgelegt = true ∧ s.abweichungGerechtfertigt = true := by
  simp [ausgenommen, hd, and_assoc]

/-- Ausgewiesen: Die Grenze liegt bei null, schon ein Cent ist ohne Notfall nicht zulässig. -/
theorem ein_cent_vollblut :
    ergebnis (beispiel .vollblutDirekteTransfusion .nein 1 false) = .unbezahltVerletzt := by
  decide

/-- Ausgewiesen: dieselbe Zahlung mit akuter Notfallaufforderung ist zulässig, wenn sie kein Gewinn ist. -/
theorem notfall_erlaubt_aufwand :
    ergebnis (beispiel .vollblutDirekteTransfusion .nein 1 true) = .zulaessig := by
  decide

/-- Im Notfall mit Aufwandersatz bleibt die Antwort offen, solange nicht beurteilt ist, ob er ein Gewinn ist; bei einem Gewinn
ist er verboten. -/
theorem notfall_gewinn_offen :
    ergebnis (beispiel .vollblutDirekteTransfusion .offen 1000000 true) = .offen ∧
    ergebnis (beispiel .vollblutDirekteTransfusion .ja 1000000 true) = .gewinnVerboten := by
  decide

/-- Ausgewiesen: Bei anderen Spenden mit Aufwandersatz ist die Antwort ohne Beurteilung offen. -/
theorem andere_aufwand_offen :
    ergebnis (beispiel .andere .offen 5000 false) = .offen := by
  decide

/-- Ist die Zuwendung kein Gewinn und wird bei Vollblut zur direkten Transfusion nichts gezahlt, ist die Spende zulässig. -/
theorem ohne_zahlung_zulaessig (s : Spende) (hx : ausgenommen s = false) (hgewinn : s.gewinn = .nein)
    (h0 : s.aufwandCent = 0) : ergebnis s = .zulaessig := by
  have hb : unbezahltBruch s = false := by simp [unbezahltBruch, h0]
  simp [ergebnis, hx, hb, hgewinn]

/-- In der Wertung zum Gewinn ist das Ergebnis monoton: Ein feststehender Verstoß und die Ausnahmen bleiben. -/
theorem bsg_ergebnis_monoton (s : Spende) : Monoton (fun g : Wertung => ergebnis { s with gewinn := g }) := by
  intro a a' h
  cases h with
  | inr h => subst h; exact Or.inr rfl
  | inl h =>
    subst h
    show _ = Ergebnis.offen ∨ _
    unfold ergebnis
    have h1 : ∀ g, ausgenommen { s with gewinn := g } = ausgenommen s := fun _ => rfl
    have h2 : ∀ g, unbezahltBruch { s with gewinn := g } = unbezahltBruch s := fun _ => rfl
    simp only [h1, h2]
    cases ausgenommen s <;> cases unbezahltBruch s <;> simp

/-- Offen ist das Ergebnis nur, wenn die Beurteilung des Gewinns es ändern kann: `ja` und `nein` führen auseinander. -/
theorem bsg_ergebnis_offen_exakt (s : Spende) (h : ergebnis { s with gewinn := .offen } = .offen) :
    ergebnis { s with gewinn := .ja } = .gewinnVerboten ∧ ergebnis { s with gewinn := .nein } = .zulaessig := by
  have h1 : ∀ g, ausgenommen { s with gewinn := g } = ausgenommen s := fun _ => rfl
  have h2 : ∀ g, unbezahltBruch { s with gewinn := g } = unbezahltBruch s := fun _ => rfl
  unfold ergebnis at h ⊢
  simp only [h1, h2] at h ⊢
  cases hx : ausgenommen s <;> cases hb : unbezahltBruch s <;> simp [hx, hb] at h ⊢

/-- Nicht-Leerheit: ein Gewinn im Notfall ist verboten; eine diagnostische Entnahme fällt nicht unter das Gesetz. -/
example : ergebnis (beispiel .vollblutDirekteTransfusion .ja 1 true) = .gewinnVerboten ∧
    ergebnis { beispiel .andere .ja 100 false with diagnostisch := true } = .nichtAnwendbar := by
  decide

/-- Zeitgrenze: am Tag vor dem 6. Juli 2005 ist nichts festgestellt, am 6. Juli 2005 gilt die gelesene Fassung. -/
theorem zeit_grenze :
    ergebnisZurZeit { jahr := 2005, monat := 7, tag := 5 } (beispiel .andere .nein 0 false) = none ∧
    ergebnisZurZeit { jahr := 2005, monat := 7, tag := 6 } (beispiel .andere .nein 0 false) = some .zulaessig := by
  decide

end AustrianLawLean.BSG.Spende
