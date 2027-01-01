import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Objektivierungsverordnung 2017: Anforderungsprofil, Ausschreibung, Punkte und Reihung (§§ 2, 3, 4, 6, 7, 8)

Quelle: RIS, Landesrecht Salzburg, Objektivierungsverordnung 2017, Gesetzesnummer `20001100`, Stand 1. Jänner 2027 (Abruf 31. Dezember 2026).
Dokumentnummern der Fassung in Kraft am 1. 1. 2027: § 2 `LSB40019836` (1. 9. 2017), § 3 `LSB40029941` (1. 10. 2025), § 4 `LSB40020261`
(1. 12. 2017), § 5 `LSB40029942` (1. 10. 2025), § 6 `LSB40019840` (1. 9. 2017), § 7 `LSB40029943` (1. 10. 2025), § 8 `LSB40029944`
(5. 9. 2025); § 1 `LSB40019835` (1. 9. 2017).
Frühere Fassungen: § 3 `LSB40024503` (1. 12. 2020 bis 30. 9. 2025) und `LSB40019837` (1. 9. bis 30. 11. 2017; Vorauswahl dort:
fünf beste Ergebnisse bei Führungskräften nach § 3 Abs 3 Z 1 bis 3 S.OG); § 4 `LSB40019838` (1. 9. bis 30. 11. 2017; Frauenanteil
dort 45 %); § 7 `LSB40024505` (1. 12. 2020 bis 30. 9. 2025), `LSB40020262` und `LSB40019841`. Die Fassung von § 3 vom 1. 12. 2017 bis
30. 11. 2020 ist nicht gelesen.

Fassung: § 1 (`LSB40019835`), § 2 (`LSB40019836`), § 3 (`LSB40029941`), § 4 (`LSB40020261`), § 5 (`LSB40029942`), § 6 (`LSB40019840`), § 7 (`LSB40029943`), § 8 (`LSB40029944`). Gesetzesnummer `20001100`.

Abkürzung: S.OG = Salzburger Objektivierungsgesetz (hier nicht modelliert; die Einordnung einer Stelle nach dessen § 3 Abs 3 und 4 ist Eingabe).

@nicht-modelliert 20001100/p1@LSB40019835: Anforderungsprofil: die Bestandteile sind Angaben der Ausschreibung, keine Rechenregel.
@nicht-modelliert 20001100/p2@LSB40019836/abs2: Interne Ausschreibung durch Job-Börse, Intranet und Verständigung der SALK-Geschäftsführung; Verfahrensangaben.
@nicht-modelliert 20001100/p3@LSB40029941/abs1: Externe Expertinnen und Experten für die administrative Abwicklung; Organisation.
@nicht-modelliert 20001100/p3@LSB40029941/abs2: Vorauswahl durch Selektion oder Auswahlmethoden (nur die Grenze der drei besten Ergebnisse ist modelliert).
@nicht-modelliert 20001100/p3@LSB40029941/abs3: Hearing, Assessment Center und Beurteilungen durch Experten; Verfahrensart.
@nicht-modelliert 20001100/p3@LSB40029941/abs4/s1: Bestqualifiziert ist, wer die höchste Punktezahl hat; der Gleichstand wird in § 4 Abs 2 behandelt.
@nicht-modelliert 20001100/p3@LSB40029941/abs5: Inhalt des Bestellungsvorschlags und des Vorschlagsprotokolls.
@nicht-modelliert 20001100/p4@LSB40020261/abs1: Inhalt des Bestellungsvorschlags.
@nicht-modelliert 20001100/p4@LSB40020261/abs3: Verhandlungen der SALK-Geschäftsführung; Neuausschreibung (Entscheidung des Organs).
@nicht-modelliert 20001100/p5@LSB40029942: Zusammensetzung der Auswahlkommission; Auswahl der Expertinnen und Experten ist nur nach objektiven Kriterien zu treffen, nicht als Rechenregel.
@nicht-modelliert 20001100/p7@LSB40029943/abs2: Auswahlprotokoll (sinngemäß wie § 3 Abs 5).
@nicht-modelliert 20001100/p7@LSB40029943/abs4: Frühere Überqualifizierungsvereinbarung; entfallen mit LGBl 92/2025 (§ 8 Abs 5); für Verfahren vor dem 1. 10. 2025 altes Recht.
@nicht-modelliert 20001100/p8@LSB40029944/abs2: Verfahren vor Inkrafttreten zu Ende führen; nur als Datum in `neuesRecht` modelliert.
@nicht-modelliert 20001100/p8@LSB40029944/abs1: Inkrafttreten am 1. 9. 2017 und Außerkrafttreten der alten Verordnung; als Tag in den Funktionen.
@nicht-modelliert 20001100/p8@LSB40029944/abs3: Inkrafttreten der Fassung LGBl. Nr. 103/2017 am 1. 12. 2017; als Tag in `frauenVorzug` und `endauswahl`.
@nicht-modelliert 20001100/p8@LSB40029944/abs4: Inkrafttreten der Fassung LGBl. Nr. 118/2020 am 1. 12. 2020.

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Jede Funktion, die von der Fassung abhängt, nimmt den Tag, an dem das Bestellungs- oder Auswahlverfahren eingeleitet wurde, und
antwortet vor dem ersten Tag der gelesenen Regel mit `offen` oder `none`: § 2 und § 6 ab 1. 9. 2017, § 4 Abs 2 (`frauenVorzug`) ab
1. 12. 2017 (§ 8 Abs 3), § 3 Abs 4 ab 1. 12. 2020, § 3 Abs 2 (Vorauswahl) und § 7 (`endauswahl`) ab 1. 10. 2025 (§ 8 Abs 5).
In den gelesenen früheren Fassungen (nicht gelesen: 1. 12. 2017 bis 30. 11. 2020) ließ die Vorauswahl bei Führungskräften nach § 3 Abs 3 Z 1 bis 3 S.OG die fünf besten weiterkommen, und § 7 Abs 4
verlangte von Überqualifizierten eine Erklärung; beides ist nicht modelliert.

## Rechtsprechung

Die Suche nach dem Titel der Verordnung (Vwgh, Lvwg, Vfgh; RIS, Stand 31. 12. 2026) ergab keinen Rechtssatz. Keine Rechtssätze zugeordnet.

## Befunde

* Vor dem 1. 12. 2017 lag die Grenze für den Frauenvorzug in der Dienststelle bei 45 % statt 50 %, `frauenVorzug` antwortet für
  diese Verfahren `offen`. In den gelesenen früheren Fassungen ließ die Vorauswahl bei bestimmten Führungskräften die fünf statt der drei besten
  weiterkommen (`vorauswahlAusscheiden` antwortet `offen`).
* Die Höchstpunkte von 90 (Führungskräfte nach S.OG § 3 Abs 3 Z 1 bis 3) und 120 (übrige) sind als Summe von Kompetenzbereichen
  gerechnet, nicht als Gesamtbewertung. Eine Bewertung über der Höchstzahl ist nicht zulässig (`gesamt_le_hoechstpunkte`).
* In der Vorauswahl darf nur ausscheiden, wer sicher nicht zu den drei besten gehört. Bei einem Gleichstand an der Grenze zum vierten
  Platz ist es offen (`vorauswahlAusscheiden`).
* Der Frauenvorzug (§ 4 Abs 2, § 7 Abs 3 Z 1) greift nur zwischen Personen verschiedenen Geschlechts, bis 50 % erreicht sind, und nur mit
  Gutachten der Gleichbehandlungskommission; ohne Gutachten ist er `offen`, nicht „nein“ (`frauenVorzug`).

## Modell

Wertungen mit `Wertung`: `offen` heißt ‚nach dem Text nicht entschieden‘. Die Reihung nach § 7 Abs 3 (`endauswahl`) liest die drei
Kriterien nacheinander. Lesart: Überwiegen die Kriterien zugunsten des Bewerbers (Ausnahme zu Z 1), ist offen, ob er damit vorne liegt
oder Z 2 und Z 3 folgen; sicher ist nur, was beide Lesarten ergeben.
-/

-- Modultabelle: Salzburger Objektivierungsverordnung 2017 §§ 2 bis 4, 6, 7 | `endauswahl_punkte_vor`, `gesamt_le_hoechstpunkte`

namespace AustrianLawLean.SbgObjV.Auswahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Fassung seit 1. 10. 2025 (LGBl. 92/2025): Verfahren, die an diesem Tag oder später stichtag werden, nach neuem Recht.
Vor dem Tag ‚die bisher geltenden Bestimmungen‘, die nicht als Ganzes modelliert sind, also `offen`.
@key 20001100/p8@LSB40029944/abs5 -/
def neuesRecht (stichtag : Datum) : Wertung :=
  if Datum.le ⟨2025, 10, 1⟩ stichtag then ja else offen

/-- Einordnung einer Führungsfunktion für § 3 Abs 4 (Eingabe). `fuehrungskraft`: Führungskräfte nach § 3 Abs 3 Z 1 bis 3 S.OG;
`uebrige`: alle übrigen Führungsfunktionen. Die Einordnung nach dem S.OG ist hier nicht modelliert. -/
inductive Funktionsart where
  | fuehrungskraft
  | uebrige
  deriving DecidableEq, Repr

/-- Punkte eines Bewerbers im Auswahlverfahren (§ 3 Abs 4): fachliche Voraussetzungen und die drei Kompetenzbereiche
(persönliche, soziale, Methodenkompetenz). -/
structure Bewertung where
  fachlich : Nat
  persoenlich : Nat
  sozial : Nat
  methode : Nat
  deriving DecidableEq, Repr

/-- Gesamtpunkte einer Bewertung. -/
def Bewertung.gesamt (b : Bewertung) : Nat := b.fachlich + b.persoenlich + b.sozial + b.methode

/-- **Beispieldaten:** Volle Punktezahl einer Führungskraft nach Z 1 (30 fachlich, je 20 in den drei Bereichen). -/
def beispielVoll : Bewertung := ⟨30, 20, 20, 20⟩

/-- Zulässige Punkte (§ 3 Abs 4 Z 1 und Z 2). Führungskräfte nach Z 1: fachlich höchstens 30, je Kompetenzbereich höchstens 20.
Übrige (Z 2): fachlich höchstens 60. Das Management insgesamt ist bei beiden höchstens 60 (Lesart: Z 2 nennt keine Einzelhöchstzahl
je Bereich, nur die Summe „jeweils bis zu 60 Punkte“).
@key 20001100/p3@LSB40029941/abs4/z1
@key 20001100/p3@LSB40029941/abs4/z2 -/
def punkteZulaessig : Funktionsart → Bewertung → Bool
  | .fuehrungskraft, b => b.fachlich ≤ 30 && b.persoenlich ≤ 20 && b.sozial ≤ 20 && b.methode ≤ 20
  | .uebrige, b => b.fachlich ≤ 60 && b.persoenlich + b.sozial + b.methode ≤ 60

/-- Dieselbe Prüfung für ein Verfahren, das am Tag `stichtag` begonnen hat: vor dem 1. 12. 2020 `none` (ältere Fassung).
@key 20001100/p3@LSB40029941/abs4 -/
def punkteZulaessigAm (stichtag : Datum) (f : Funktionsart) (b : Bewertung) : Option Bool :=
  if Datum.le ⟨2020, 12, 1⟩ stichtag then some (punkteZulaessig f b) else none

/-- **Beispiel:** Der 30. 11. 2020 liegt vor der gelesenen Fassung, der 1. 12. 2020 nicht. -/
theorem beispiel_punkte_tag :
    punkteZulaessigAm ⟨2020, 11, 30⟩ .fuehrungskraft beispielVoll = none ∧
      punkteZulaessigAm ⟨2020, 12, 1⟩ .fuehrungskraft beispielVoll = some true := by
  decide

/-- Höchste erreichbare Punktezahl (§ 3 Abs 4 Z 1: 90; Z 2: 120). -/
def hoechstpunkte : Funktionsart → Nat
  | .fuehrungskraft => 90
  | .uebrige => 120

/-- Jede zulässige Bewertung übersteigt die Höchstpunktezahl ihrer Funktionsart nicht.
@key 20001100/p3@LSB40029941/abs4/z1 -/
theorem gesamt_le_hoechstpunkte (f : Funktionsart) (b : Bewertung) (h : punkteZulaessig f b = true) :
    b.gesamt ≤ hoechstpunkte f := by
  rcases b with ⟨fa, pe, so, me⟩
  cases f <;> simp only [punkteZulaessig, hoechstpunkte, Bewertung.gesamt, Bool.and_eq_true, decide_eq_true_eq] at h ⊢ <;> omega

theorem sbgobjv_beispiel_voll : punkteZulaessig .fuehrungskraft beispielVoll = true ∧ beispielVoll.gesamt = 90 := by
  decide

/-- **Beispiel:** 31 fachliche Punkte sind bei einer Führungskraft nach Z 1 nicht zulässig, bei einer übrigen Funktion schon. -/
def beispielFach31 : Bewertung := ⟨31, 0, 0, 0⟩

theorem beispiel_fach31 : punkteZulaessig .fuehrungskraft beispielFach31 = false ∧ punkteZulaessig .uebrige beispielFach31 = true := by
  decide

/-- **Beispiel:** Management mit 61 Punkten (20 + 20 + 21) ist nach Z 1 nicht zulässig; bei den übrigen Funktionen verletzt 61 die
Summe von 60 ebenfalls. -/
theorem beispiel_management61 :
    punkteZulaessig .fuehrungskraft ⟨0, 20, 20, 21⟩ = false ∧ punkteZulaessig .uebrige ⟨0, 30, 30, 1⟩ = false := by
  decide

/-- Vorauswahl (§ 3 Abs 2): Darf eine Bewerberin mit `p` Punkten ausgeschieden werden, weil sie nicht unter den drei besten ist?
`ja`: drei verschiedene Ergebnisse liegen über ihrem. Liegen drei Personen, aber weniger als drei verschiedene Punktezahlen
darüber, ist offen, ob ‚die drei besten Ergebnisse‘ Personen oder Punktezahlen meint. `nein`: höchstens zwei liegen darüber und höchstens drei sind mindestens so gut (sie
selbst eingerechnet), sie gehört sicher zu den drei besten. `offen`: Gleichstand an der Grenze zum vierten Platz. Der Text sagt
„können“: die Kommission darf, muss aber nicht ausscheiden. Das Ergebnis gilt für die Befugnis, nicht für die Pflicht.
`ergebnisse` enthält das Ergebnis der Person selbst; steht `p` nicht in der Liste, ist es `offen` (die Eingabe ist
unvollständig oder falsch). Vor dem 1. 10. 2025 eingeleitet: `offen` (andere Fassung).
@key 20001100/p3@LSB40029941/abs2 -/
def vorauswahlAusscheiden (stichtag : Datum) (ergebnisse : List Nat) (p : Nat) : Wertung :=
  if !Datum.le ⟨2025, 10, 1⟩ stichtag || !ergebnisse.contains p then offen
  else if 3 ≤ (ergebnisse.filter (fun x => decide (p < x))).eraseDups.length then ja
  else if (ergebnisse.filter (fun x => decide (p ≤ x))).length ≤ 3 then nein
  else offen

/-- **Beispiel:** Bei 90, 80, 70, 60 Punkten darf die Bewerberin mit 60 ausgeschieden werden; die mit 70 nicht. -/
theorem beispiel_vorauswahl_vier :
    vorauswahlAusscheiden ⟨2026, 3, 2⟩ [90, 80, 70, 60] 60 = ja ∧ vorauswahlAusscheiden ⟨2026, 3, 2⟩ [90, 80, 70, 60] 70 = nein := by
  decide

/-- **Beispiel:** In einem 2017 eingeleiteten Verfahren ist es offen. -/
theorem beispiel_vorauswahl_alt :
    vorauswahlAusscheiden ⟨2017, 10, 2⟩ [90, 80, 70, 60] 60 = offen ∧
      vorauswahlAusscheiden ⟨2025, 9, 30⟩ [90, 80, 70, 60] 60 = offen ∧
      vorauswahlAusscheiden ⟨2025, 10, 1⟩ [90, 80, 70, 60] 60 = ja ∧
      vorauswahlAusscheiden ⟨2025, 10, 1⟩ [90, 90, 90, 80] 80 = offen := by
  decide

/-- **Beispiel:** Bei zwei Bewerbungen mit 70 Punkten auf Platz drei und vier ist die Grenze offen. -/
theorem beispiel_vorauswahl_gleichstand :
    vorauswahlAusscheiden ⟨2026, 3, 2⟩ [90, 80, 70, 70] 70 = offen := by
  decide

/-- **Beispiel:** Ein Ergebnis, das nicht in der Liste steht, wird nicht beurteilt. -/
theorem sbgobjv_vorauswahl_fremd : vorauswahlAusscheiden ⟨2026, 3, 2⟩ [90, 80, 70] 60 = offen := by
  decide

/-- Endbewertung (§ 7 Abs 1): fachliche und persönliche Kriterien, je höchstens 50 Punkte, gleich gewichtet. -/
structure Endbewertung where
  fachlich : Nat
  persoenlich : Nat
  deriving DecidableEq, Repr

/-- Zulässige Endbewertung: fachlich und persönlich je höchstens 50.
@key 20001100/p7@LSB40029943/abs1 -/
def endbewertungZulaessig (e : Endbewertung) : Bool := e.fachlich ≤ 50 && e.persoenlich ≤ 50

/-- Gesamtpunkte der Endbewertung. -/
def Endbewertung.gesamt (e : Endbewertung) : Nat := e.fachlich + e.persoenlich

/-- Die Gesamtpunkte einer zulässigen Endbewertung übersteigen 100 nicht.
@key 20001100/p7@LSB40029943/abs1 -/
theorem endbewertung_gesamt_le (e : Endbewertung) (h : endbewertungZulaessig e = true) : e.gesamt ≤ 100 := by
  rcases e with ⟨fa, pe⟩
  simp only [endbewertungZulaessig, Endbewertung.gesamt, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Frauenanteil unter der Hälfte: `frauen` von `gesamt` Personen, der Anteil ist unter 50 % genau dann, wenn 2 · frauen < gesamt.
Erreicht der Anteil die Hälfte, endet der Vorzug (§ 4 Abs 2, „bis … mindestens 50 % erreicht hat“). Lesart: Der Anteil wird vor der
Besetzung gezählt. -/
def anteilUnterHaelfte (frauen gesamt : Nat) : Bool := 2 * frauen < gesamt

/-- **Beispiel:** 1 von 3 Führungskräften ist eine Frau (unter der Hälfte); 2 von 4 erreichen genau 50 % und beenden den Vorzug. -/
theorem beispiel_anteil_grenze : anteilUnterHaelfte 1 3 = true ∧ anteilUnterHaelfte 2 4 = false := by
  decide

/-- Frauenvorzug (§ 4 Abs 2; § 7 Abs 3 Z 1). `ja`: die Person `a` ist vorzureihen. Voraussetzungen: beide haben dieselbe Bewertung
(`gleich`); `a` ist eine Frau, `b` ein Mann; der Anteil liegt unter 50 % (`unter50`; bei § 4 Abs 2 der Frauenanteil bei den
Führungskräften in der Dienststelle, bei § 7 Abs 3 Z 1 in der Modellfunktion oder Gruppe); das Gutachten der
Gleichbehandlungskommission liegt vor (`gutachten`), sonst `offen`. Überwiegen die Kriterien zugunsten des Bewerbers (`ausnahme = ja`),
ist es `nein`, auch ohne Gutachten (ein Vorzug scheidet dann aus); ist die Ausnahme unentschieden, `offen`. Vor dem 1. 12. 2017 eingeleitet: `offen` (45 %, ältere Fassung).
@key 20001100/p4@LSB40020261/abs2
@key 20001100/p7@LSB40029943/abs3/z1 -/
def frauenVorzug (stichtag : Datum) (gleich aFrau bFrau unter50 gutachten : Bool) (ausnahme : Wertung) : Wertung :=
  if !Datum.le ⟨2017, 12, 1⟩ stichtag then offen
  else if !(gleich && aFrau && !bFrau && unter50) then nein
  else match ausnahme with
    | ja => nein
    | nein => if gutachten then ja else offen
    | offen => offen

/-- **Beispiel:** Gleiche Bewertung, eine Frau gegen einen Mann bei unter 50 %, Gutachten vorhanden, keine Ausnahme: vorzureihen. -/
theorem beispiel_frauenvorzug_ja : frauenVorzug ⟨2026, 3, 2⟩ true true false true true nein = ja := by
  decide

/-- **Beispiel:** Ohne Gutachten offen; mit überwiegender Ausnahme, bei zwei Männern oder bei verschiedener Bewertung kein Vorzug;
vor dem 1. 12. 2017 offen. -/
theorem beispiel_frauenvorzug_grenzen :
    frauenVorzug ⟨2026, 3, 2⟩ true true false true false nein = offen ∧
      frauenVorzug ⟨2026, 3, 2⟩ true true false true false ja = nein ∧
      frauenVorzug ⟨2026, 3, 2⟩ true true false true true ja = nein ∧
      frauenVorzug ⟨2026, 3, 2⟩ true false false true true nein = nein ∧
      frauenVorzug ⟨2026, 3, 2⟩ false true false true true nein = nein ∧
      frauenVorzug ⟨2017, 11, 30⟩ true true false true true nein = offen := by
  decide

/-- Arbeitslos vor Bewerbern in aufrechten Beschäftigungsverhältnissen (§ 7 Abs 3 Z 2; gegenüber anderen Personen trennt das
Merkmal nicht): `some true` heißt, `a` wird vorgereiht; `some false`, `b`; `none`, das Merkmal trennt nicht.
@key 20001100/p7@LSB40029943/abs3/z2 -/
def vorrangArbeitslos (aArbeitslos aBeschaeftigt bArbeitslos bBeschaeftigt : Bool) : Option Bool :=
  if aArbeitslos && bBeschaeftigt && !bArbeitslos then some true
  else if bArbeitslos && aBeschaeftigt && !aArbeitslos then some false
  else none

/-- Alleinige Familienerhalter (§ 7 Abs 3 Z 3): vorzureihen; haben mehrere das Merkmal, wer die meisten unversorgten Kinder hat.
Gleich viele Kinder: `none`.
@key 20001100/p7@LSB40029943/abs3/z3 -/
def vorrangFamilie (aFamilie bFamilie : Bool) (aKinder bKinder : Nat) : Option Bool :=
  if aFamilie && !bFamilie then some true
  else if bFamilie && !aFamilie then some false
  else if aFamilie && bFamilie then
    if bKinder < aKinder then some true
    else if aKinder < bKinder then some false
    else none
  else none

/-- Wer im Anstellungsvorschlag vorne liegt. `gleichrang`: der Text trennt die beiden nicht. -/
inductive Rang where
  | a
  | b
  | gleichrang
  | offen
  deriving DecidableEq, Repr

/-- Eine Bewerberin oder ein Bewerber in der Endauswahl (Tatsachen, Pflichtfelder). -/
structure Person where
  punkte : Endbewertung
  frau : Bool
  arbeitslos : Bool
  /-- Steht in einem aufrechten Beschäftigungsverhältnis (§ 7 Abs 3 Z 2). -/
  beschaeftigt : Bool
  alleinerFamilienerhalter : Bool
  unversorgteKinder : Nat
  deriving DecidableEq, Repr

/-- Reihung nach § 7 Abs 3 Z 2, dann Z 3. -/
def reihungZ2Z3 (x y : Person) : Rang :=
  match vorrangArbeitslos x.arbeitslos x.beschaeftigt y.arbeitslos y.beschaeftigt with
  | some true => .a
  | some false => .b
  | none =>
    match vorrangFamilie x.alleinerFamilienerhalter y.alleinerFamilienerhalter x.unversorgteKinder y.unversorgteKinder with
    | some true => .a
    | some false => .b
    | none => .gleichrang

/-- Z 1 greift für die Frau `f` gegen den Mann `m`, vorbehaltlich Gutachten und Ausnahme. `andere` ist das Ergebnis der Z 2 und 3,
`frauIst` die Stelle der Frau im Paar. -/
def mitFrauenvorzug (gutachten : Bool) (ausnahme : Wertung) (frauIst mannIst andere : Rang) : Rang :=
  if !gutachten then .offen
  else match ausnahme with
    | nein => frauIst
    | ja => if andere = mannIst then mannIst else .offen
    | offen => .offen

/-- Endauswahl (§ 7 Abs 1 und Abs 3): die höhere Gesamtbewertung geht vor; bei Gleichstand nacheinander Z 1 (Frauen, wenn unter 50 % in
der Modellfunktion oder Gruppe), Z 2 (arbeitslos) und Z 3 (alleinige Familienerhalter, Kinder). `ausnahme`: Die Kriterien überwiegen
zugunsten des Mannes. Vor dem 1. 10. 2025 eingeleitet: `offen`. Hat eine der beiden Bewertungen mehr als 50 fachliche
oder persönliche Punkte (§ 7 Abs 1 Satz 3), gibt es keine Reihung (`none`).
@key 20001100/p7@LSB40029943/abs1
@key 20001100/p7@LSB40029943/abs3 -/
def endauswahl (stichtag : Datum) (x y : Person) (unter50 gutachten : Bool) (ausnahme : Wertung) : Option Rang :=
  if !(endbewertungZulaessig x.punkte && endbewertungZulaessig y.punkte) then none
  else if !Datum.le ⟨2025, 10, 1⟩ stichtag then some .offen
  else if y.punkte.gesamt < x.punkte.gesamt then some .a
  else if x.punkte.gesamt < y.punkte.gesamt then some .b
  else if x.frau && !y.frau && unter50 then some (mitFrauenvorzug gutachten ausnahme .a .b (reihungZ2Z3 x y))
  else if y.frau && !x.frau && unter50 then some (mitFrauenvorzug gutachten ausnahme .b .a (reihungZ2Z3 x y))
  else some (reihungZ2Z3 x y)

/-- Die höhere Gesamtbewertung geht jedem Merkmal des § 7 Abs 3 vor. -/
theorem endauswahl_punkte_vor (d : Datum) (x y : Person) (u g : Bool) (w : Wertung) (hd : Datum.le ⟨2025, 10, 1⟩ d = true)
    (hx : endbewertungZulaessig x.punkte = true) (hy : endbewertungZulaessig y.punkte = true)
    (h : y.punkte.gesamt < x.punkte.gesamt) : endauswahl d x y u g w = some .a := by
  simp [endauswahl, hd, hx, hy, h]

/-- **Beispieldaten:** eine beschäftigte Frau und ein arbeitsloser Mann mit je 80 Punkten. -/
def musterFrau : Person := ⟨⟨40, 40⟩, true, false, true, false, 0⟩
/-- **Beispieldaten:** arbeitsloser Mann mit 80 Punkten. -/
def musterMannArbeitslos : Person := ⟨⟨40, 40⟩, false, true, false, false, 0⟩

/-- **Beispiel:** Gegenüber jemandem ohne Beschäftigung (etwa Studium) geht Arbeitslosigkeit nicht vor; hier entscheidet Z 3. -/
example : reihungZ2Z3 musterMannArbeitslos ⟨⟨40, 40⟩, false, false, false, true, 0⟩ = .b := by decide

/-- **Beispiel:** Bei Gleichstand geht mit Frauenvorzug die Frau vor, ohne ihn (Anteil mindestens 50 %) der arbeitslose Mann. -/
theorem beispiel_endauswahl_z1 :
    endauswahl ⟨2026, 3, 2⟩ musterFrau musterMannArbeitslos true true nein = some .a ∧
      endauswahl ⟨2026, 3, 2⟩ musterFrau musterMannArbeitslos false true nein = some .b ∧
      endauswahl ⟨2026, 3, 2⟩ musterMannArbeitslos musterFrau true true nein = some .b := by
  decide

/-- **Beispiel:** Überwiegt die Ausnahme und ist der Mann arbeitslos, liegt er nach beiden Lesarten vorne; ohne Gutachten offen. -/
theorem beispiel_endauswahl_ausnahme :
    endauswahl ⟨2026, 3, 2⟩ musterFrau musterMannArbeitslos true true ja = some .b ∧
      endauswahl ⟨2026, 3, 2⟩ musterFrau musterMannArbeitslos true false nein = some .offen ∧
      endauswahl ⟨2026, 3, 2⟩ musterFrau { musterMannArbeitslos with arbeitslos := false } true true ja = some .offen ∧
      endauswahl ⟨2026, 3, 2⟩ { musterFrau with arbeitslos := true, beschaeftigt := false } { musterMannArbeitslos with arbeitslos := false } true true offen
        = some .offen ∧
      endauswahl ⟨2025, 9, 30⟩ musterFrau musterMannArbeitslos true true nein = some .offen ∧
      endauswahl ⟨2026, 3, 2⟩ { musterFrau with punkte := ⟨60, 40⟩ } musterMannArbeitslos true true nein = none ∧
      endauswahl ⟨2026, 3, 2⟩ musterFrau { musterMannArbeitslos with punkte := ⟨40, 51⟩ } true true nein = none := by
  decide

/-- **Beispiel:** Zwei alleinige Familienerhalter: drei Kinder gehen zweien vor, gleich viele trennen nicht. -/
theorem beispiel_reihung_kinder :
    reihungZ2Z3 ⟨⟨40, 40⟩, false, false, false, true, 2⟩ ⟨⟨40, 40⟩, false, false, false, true, 3⟩ = .b ∧
      reihungZ2Z3 ⟨⟨40, 40⟩, false, false, false, true, 2⟩ ⟨⟨40, 40⟩, false, false, false, true, 2⟩ = .gleichrang := by
  decide

/-- Art der Führungsfunktion nach dem S.OG: § 3 Abs 3 (öffentliche Ausschreibung), § 3 Abs 4 (sonstige Führungskräfte) oder
keine der beiden. -/
inductive AusschreibungsFunktion where
  | abs3
  | abs4
  | sonstige
  deriving DecidableEq, Repr

/-- Darf (auch) öffentlich ausgeschrieben werden? § 2 Abs 1. Abs 3: gleichzeitig mit der internen Ausschreibung, `ja`. Abs 4:
sind schon vorher Gründe da, dass die interne Ausschreibung nicht genug geeignete Bewerbungen bringt (`gleichzeitigGruende`),
`ja`; war die interne Ausschreibung nicht erfolgreich (`intern = nein`), `ja`. War sie erfolgreich oder ist das offen, `offen`:
der Text sagt ‚grundsätzlich‘, er nennt weitere Fälle nicht abschließend. Andere Stellen regelt § 2 nicht: `offen`.
@key 20001100/p2@LSB40019836/abs1 -/
def externAusschreibenZulaessig (stichtag : Datum) (art : AusschreibungsFunktion) (intern : Wertung)
    (gleichzeitigGruende : Bool) : Wertung :=
  if !Datum.le ⟨2017, 9, 1⟩ stichtag then offen
  else match art with
    | .sonstige => offen
    | .abs3 => ja
    | .abs4 => if gleichzeitigGruende then ja else match intern with
      | nein => ja
      | _ => offen

/-- **Beispiel:** Erfolglose interne Ausschreibung, danach extern: zulässig; erfolgreiche interne: offen. -/
theorem sbgobjv_beispiel_extern :
    externAusschreibenZulaessig ⟨2026, 3, 2⟩ .abs4 nein false = ja ∧
      externAusschreibenZulaessig ⟨2026, 3, 2⟩ .abs4 ja false = offen ∧
      externAusschreibenZulaessig ⟨2026, 3, 2⟩ .abs4 offen false = offen ∧
      externAusschreibenZulaessig ⟨2026, 3, 2⟩ .abs4 ja true = ja ∧
      externAusschreibenZulaessig ⟨2026, 3, 2⟩ .abs3 ja false = ja ∧
      externAusschreibenZulaessig ⟨2026, 3, 2⟩ .sonstige nein true = offen ∧
      externAusschreibenZulaessig ⟨2017, 8, 31⟩ .abs4 nein false = offen := by
  decide

/-- Interne Bewerbung (§ 2 Abs 3): offen allen Landesbediensteten, die das Anforderungsprofil erfüllen (gleich in welchem Bereich
des Landesdienstes die Stelle liegt): `ja`. Wer nicht im Landesdienst ist oder das Profil nicht erfüllt: Dazu sagt die
Verordnung nichts (kein „nur“), `offen`. Ob das Profil erfüllt ist, ist eine Wertung.
@key 20001100/p2@LSB40019836/abs3 -/
def internBewerbenZulaessig (landesbediensteter : Bool) (profilErfuellt : Wertung) : Wertung :=
  if landesbediensteter && profilErfuellt == ja then ja else offen

/-- **Beispiel:** Eine Landesbedienstete mit Profil kann sich intern bewerben; für andere ist es offen. -/
theorem sbgobjv_beispiel_intern_bewerben :
    internBewerbenZulaessig true ja = ja ∧ internBewerbenZulaessig false ja = offen ∧
      internBewerbenZulaessig true nein = offen ∧ internBewerbenZulaessig true offen = offen := by
  decide

/-- Maximalentfernung zwischen Dienstort und Wohnort (§ 6). Nur bei Arbeitsplätzen mit regelmäßigen Rufbereitschaften im Winterdienst
(`rufbereitschaft`) darf sie vorgesehen werden; sie darf 15 Kilometer nicht unterschreiten. `meter` sind Meter. Ohne diese Voraussetzung
regelt die Verordnung nichts: `offen` (nicht „nein“).
@key 20001100/p6@LSB40019840 -/
def maximalentfernungMoeglich (stichtag : Datum) (rufbereitschaft : Bool) (meter : Nat) : Wertung :=
  if !Datum.le ⟨2017, 9, 1⟩ stichtag || !rufbereitschaft then offen
  else if 15000 ≤ meter then ja
  else nein

/-- **Beispiel:** 15 000 m sind zulässig, 14 999 m nicht; ohne Winterdienst-Rufbereitschaft entscheidet die Verordnung nicht. -/
theorem beispiel_maximalentfernung :
    maximalentfernungMoeglich ⟨2026, 3, 2⟩ true 15000 = ja ∧ maximalentfernungMoeglich ⟨2026, 3, 2⟩ true 14999 = nein ∧
      maximalentfernungMoeglich ⟨2026, 3, 2⟩ false 20000 = offen := by
  decide

/-- Verfahrensbeginn vor dem 1. 10. 2025 (§ 8 Abs 5): Datum-Beispiel für die Grenze. -/
theorem beispiel_neuesRecht_grenze :
    neuesRecht ⟨2025, 9, 30⟩ = offen ∧ neuesRecht ⟨2025, 10, 1⟩ = ja := by
  decide

/-- **Beispiel:** Die Höchstzahlen selbst sind zulässig. -/
theorem sbgobjv_hoechstzahlen :
    punkteZulaessig .uebrige ⟨60, 20, 20, 20⟩ = true ∧ hoechstpunkte .fuehrungskraft = 90 ∧ hoechstpunkte .uebrige = 120 ∧
      endbewertungZulaessig ⟨50, 50⟩ = true ∧ (⟨30, 20⟩ : Endbewertung).gesamt = 50 := by
  decide

/-- **Beispiel:** Erster Tag des Frauenvorzugs, offene Ausnahme, erste Tage der Ausschreibungs- und Entfernungsregel. -/
theorem sbgobjv_erste_tage :
    frauenVorzug ⟨2017, 12, 1⟩ true true false true true nein = ja ∧ frauenVorzug ⟨2026, 3, 2⟩ true true false true true offen = offen ∧
      externAusschreibenZulaessig ⟨2017, 9, 1⟩ .abs3 ja false = ja ∧ maximalentfernungMoeglich ⟨2017, 9, 1⟩ true 15000 = ja ∧
      maximalentfernungMoeglich ⟨2017, 8, 31⟩ true 15000 = offen := by
  decide

/-- **Beispiel:** Arbeitslos gegen beschäftigt, alleinige Familienerhalter und Kinderzahl in beide Richtungen. -/
theorem sbgobjv_vorrang_faelle :
    vorrangArbeitslos true false false true = some true ∧ vorrangArbeitslos false true true false = some false ∧
      vorrangArbeitslos false true false true = none ∧ vorrangArbeitslos true false true true = none ∧
      vorrangFamilie true false 0 0 = some true ∧ vorrangFamilie false true 0 0 = some false ∧
      vorrangFamilie true true 3 1 = some true ∧ vorrangFamilie false false 3 1 = none ∧
      reihungZ2Z3 musterMannArbeitslos musterFrau = .a ∧
      reihungZ2Z3 ⟨⟨40, 40⟩, false, false, false, true, 1⟩ ⟨⟨40, 40⟩, false, false, false, false, 0⟩ = .a := by
  decide

/-- **Beispiel:** Höhere Punkte der zweiten Person; zwei Männer ohne Gutachten; Ausnahme zugunsten des arbeitslosen Mannes. -/
theorem sbgobjv_endauswahl_faelle :
    endauswahl ⟨2026, 3, 2⟩ musterFrau { musterMannArbeitslos with punkte := ⟨40, 41⟩ } true true nein = some .b ∧
      endauswahl ⟨2026, 3, 2⟩ musterMannArbeitslos musterMannArbeitslos true false nein = some .gleichrang ∧
      endauswahl ⟨2026, 3, 2⟩ musterMannArbeitslos musterFrau true true ja = some .a ∧
      endauswahl ⟨2026, 3, 2⟩ { musterMannArbeitslos with arbeitslos := false } musterFrau true true ja = some .offen ∧
      endauswahl ⟨2026, 3, 2⟩ musterFrau musterFrau true false nein = some .gleichrang := by
  decide

end AustrianLawLean.SbgObjV.Auswahl
