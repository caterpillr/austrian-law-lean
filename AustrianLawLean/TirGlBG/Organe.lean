import AustrianLawLean.TirGlBG.Verfahren

/-!
# Tiroler Gleichbehandlungsgesetz: Vertrauenspersonen, Funktionsdauer und Frauenförderungsprogramm (§§ 28, 47, 53, 54, 56 lit e und q, 88 Abs 6)

Keine Rechtsauskunft. Siehe README.

Gesetz: Gleichbehandlungs- und Antidiskriminierungsgesetz (Tirol), LGBl. Nr. 39/2026, Gesetzesnummer 20001057, in der Fassung
des LGBl. Nr. 89/2026. Quellen (RIS, Landesnormen, CC BY 4.0): § 28 (LTI40056130), § 47 (LTI40056142), § 54 (LTI40056146),
§ 56 (LTI40056147), § 88 (LTI40056157), seit 12. 11. 2026; § 53 (LTI40054503), seit 1. 6. 2026. Frühere Fassungen zum
Vergleich: § 28 (LTI40054478) und § 47 (LTI40054497), 1. 6. bis 11. 11. 2026.

## Geltungsbeginn

LGBl. Nr. 89/2026 gilt seit 12. 11. 2026 (`pflichtverletzungBeginn`). Die Vertrauenspersonen nach dem neuen § 47 Abs 1 sind aber
erstmals mit Wirksamkeit vom 1. 7. 2027 zu bestellen; die am 12. 11. 2026 amtierenden bleiben bis 30. 6. 2027 (§ 88 Abs 6).

## Anwendungsbereich

Landesdienst (§ 1; Lehrer an öffentlichen Pflichtschulen und an land- und forstwirtschaftlichen Berufs- und Fachschulen sind
ausgenommen) und, sinngemäß mit den Abweichungen des § 56, Gemeindedienst (§ 55).

## Lesarten und Annahmen

* **Mindestzahl** (§ 47 Abs 1): „die erforderliche Anzahl“, „mindestens jedoch 22“; wie viele erforderlich sind, ist eine
  Eingabe. „Mindestens die Hälfte“ rechnet `2 · Frauen ≥ Anzahl`.
* **Vorschlagsfrist** vier Wochen (§ 47 Abs 1, § 56 lit q): ohne und mit Verschiebung des Fristendes, dazwischen `offen`.
* **Urlaub von mehr als drei Monaten** (§ 54 Abs 1 lit b Z 3): Ein Urlaub vom Tag `von` bis `bis` (beide eingeschlossen) ist
  länger als drei Monate, wenn `bis` nicht vor dem Tag liegt, der drei Monate nach `von` kommt.
* **Ablauf der fünf Jahre** (§ 53): gerechnet mit dem Jahrestag der Bestellung; am Jahrestag selbst gilt die Dauer noch nicht als
  abgelaufen (Lesart).
* **Anpassung des Programms** (§ 28 Abs 1): Für ein Programm, das vor dem 12. 11. 2026 erlassen wurde, sagt das Gesetz nicht,
  welcher Rhythmus gilt; das Modell gibt `none`.

## Befunde

* **Für die Vertrauenspersonen im Landesdienst zählt nicht mehr die Dienststelle.** Bis 11. 11. 2026 waren sie für den Bereich
  jeder Dienststellenpersonalvertretung auf deren Vorschlag zu bestellen, mit mindestens einer Frau. Die neue Fassung verlangt
  mindestens 22 im ganzen Bereich, die Hälfte Frauen, auf Vorschlag der Gleichbehandlungsbeauftragten. Für Gemeinden bleibt es
  bei einer Person je Dienststelle mit Vertretung (§ 56 lit q).
* **Das Frauenförderungsprogramm wird seltener angepasst:** einmal nach drei Jahren statt „nach jeweils zwei Jahren“
  (`anpassungTermineTir`).
* **In Gemeinden** ist ein Programm nur zu erlassen, wenn mehr als 20 Bedienstete ganzjährig beschäftigt und Frauen
  unterrepräsentiert sind (§ 56 lit e); das Förderungsgebot gilt auch ohne Programm.

## Rechtsprechung

Die Abfrage vom 29. 12. 2026 in den Rechtssätzen (Stichwort ‚Gleichbehandlungsgesetz Tirol‘, Justiz und
Landesverwaltungsgericht, siehe `TirGlBG.Entschaedigung`) ergab keine Treffer. Für die Bestimmungen dieses Moduls wurde nicht
eigens gesucht.

## Nicht modelliert

* Die Zustimmung der zu bestellenden Person (§ 49 Abs 1) als Voraussetzung jeder Bestellung.
* Die Tirol Kliniken außer der Mindestzahl an Frauen (§ 47 Abs 2), die Aufgaben der Vertrauenspersonen (§ 48) und der Inhalt des
  Frauenförderungsprogramms (§ 28 Abs 2).
* Welche Regel zwischen dem 12. 11. 2026 und dem 30. 6. 2027 für eine Nachbestellung gilt (§ 54 Abs 3, § 88 Abs 6).
-/

-- Modultabelle: §§ 28 Abs 1, 47, 53, 54, 56 lit e und q, 88 Abs 6 Tir. GlBG | `vertrauenspersonenMaengelTir`, `ohneVorschlagTir`, `funktionRuhtTir`, `anpassungTermineTir`

namespace AustrianLawLean.TirGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-!
@nicht-modelliert 20001057/p47@LTI40056142/abs1/satz2: Vorschlagsrecht und Anhörung der Zentralpersonalvertretung; die Folge eines ausbleibenden Vorschlags regelt Satz 3.
@nicht-modelliert 20001057/p54@LTI40056146/abs3/satz2: Vorschläge zur Nachbestellung „unverzüglich“, keine Frist.
@nicht-modelliert 20001057/p28@LTI40056130/abs2: Inhalt des Programms mit dem Ziel von 50 v. H., ohne Frist oder Rechtsfolge.
-/

/-! ## Vertrauenspersonen (§ 47, § 88 Abs 6) -/

/-- Erster Tag, mit dessen Wirksamkeit die Vertrauenspersonen nach dem neuen § 47 Abs 1 zu bestellen sind (§ 88 Abs 6). -/
def neueVertrauenspersonenAb : Datum := ⟨2027, 7, 1⟩

/-- Was an einer Bestellung nach § 47 Abs 1 oder 2 fehlt. -/
inductive Bestellmangel where
  /-- Weniger als die erforderliche Anzahl, im Landesdienst jedenfalls weniger als 22. -/
  | zuWenige
  /-- Im Landesdienst weniger als die Hälfte Frauen, bei den Tirol Kliniken keine Frau. -/
  | zuWenigFrauen
  deriving DecidableEq, Repr

/-- Bereich nach § 47: Landesdienst ohne (Abs 1) oder in den Tirol Kliniken (Abs 2). -/
inductive Vertrauensbereich where
  | landesdienst
  | tirolKliniken
  deriving DecidableEq, Repr

/-- Mängel der zum Tag `wirksam` bestellten Vertrauenspersonen. `erforderlich` ist die nach dem Bedarf nötige Anzahl. `none`:
Wirksamkeit vor dem 1. 7. 2027 im Landesdienst (§ 88 Abs 6) oder vor dem 12. 11. 2026 (frühere Fassung), oder mehr Frauen als
Personen.
@key 20001057/p47@LTI40056142/abs1/satz1
@key 20001057/p47@LTI40056142/abs2 -/
def vertrauenspersonenMaengelTir (b : Vertrauensbereich) (wirksam : Datum) (erforderlich anzahl frauen : Nat) :
    Option (List Bestellmangel) :=
  let ab := match b with | .landesdienst => neueVertrauenspersonenAb | .tirolKliniken => pflichtverletzungBeginn
  if !Datum.le ab wirksam || decide (anzahl < frauen) then none
  else
    let soll := match b with | .landesdienst => max 22 erforderlich | .tirolKliniken => erforderlich
    let frauenReichen := match b with
      | .landesdienst => decide (anzahl ≤ 2 * frauen)
      | .tirolKliniken => decide (1 ≤ frauen)
    some ((if anzahl < soll then [.zuWenige] else []) ++ (if frauenReichen then [] else [.zuWenigFrauen]))

example : vertrauenspersonenMaengelTir .landesdienst ⟨2027, 7, 1⟩ 0 22 11 = some [] := by decide
example : vertrauenspersonenMaengelTir .landesdienst ⟨2027, 7, 1⟩ 0 21 11 = some [.zuWenige] := by decide
example : vertrauenspersonenMaengelTir .landesdienst ⟨2027, 7, 1⟩ 0 23 11 = some [.zuWenigFrauen] := by decide
example : vertrauenspersonenMaengelTir .landesdienst ⟨2027, 7, 1⟩ 30 24 12 = some [.zuWenige] := by decide
example : vertrauenspersonenMaengelTir .landesdienst ⟨2027, 6, 30⟩ 0 22 11 = none := by decide
example : vertrauenspersonenMaengelTir .landesdienst ⟨2027, 7, 1⟩ 0 22 23 = none := by decide
example : vertrauenspersonenMaengelTir .tirolKliniken ⟨2027, 1, 1⟩ 5 5 0 = some [.zuWenigFrauen] := by decide
example : vertrauenspersonenMaengelTir .tirolKliniken ⟨2027, 1, 1⟩ 5 4 1 = some [.zuWenige] := by decide
example : vertrauenspersonenMaengelTir .tirolKliniken ⟨2026, 11, 11⟩ 5 5 1 = none := by decide

/-- **Satz (Mindestzahl):** Ohne Mangel gibt es im Landesdienst mindestens 22 Vertrauenspersonen und mindestens 11 Frauen. -/
theorem mindestens_elf_frauen_tir (wirksam : Datum) (erforderlich anzahl frauen : Nat)
    (h : vertrauenspersonenMaengelTir .landesdienst wirksam erforderlich anzahl frauen = some []) :
    22 ≤ anzahl ∧ 11 ≤ frauen := by
  by_cases hb : (!Datum.le neueVertrauenspersonenAb wirksam || decide (anzahl < frauen)) = true
  · simp [vertrauenspersonenMaengelTir, hb] at h
  · by_cases ha : anzahl < max 22 erforderlich
    · simp [vertrauenspersonenMaengelTir, hb, ha] at h
    · by_cases hf : anzahl ≤ 2 * frauen
      · omega
      · simp [vertrauenspersonenMaengelTir, hb, ha, hf] at h

example : 22 ≤ 22 ∧ 11 ≤ 11 := mindestens_elf_frauen_tir ⟨2027, 7, 1⟩ 0 22 11 (by decide)

/-- Ist am Tag `heute` die Bestellung ohne Vorschlag eröffnet (Land: „kann“; Gemeinde, § 56 lit q: „ist … zu bestellen“), weil das Vorschlagsrecht nicht binnen vier Wochen nach der Aufforderung
ausgeübt wurde? Im Landesdienst hat die Beauftragte für die Allgemeine Verwaltung das Vorschlagsrecht, in der Gemeinde die
Dienstnehmervertretung. `vorschlagAm`: `none`, solange keiner erstattet ist; ein Vorschlag nach `heute` zählt am `heute` noch nicht.
Gedacht für die Bestellung; bei Nachbestellungen sind die Vorschläge „unverzüglich“ zu erstatten (§ 54 Abs 3 Satz 2),
was diese Funktion nicht prüft. `none` als Ergebnis: Aufforderung vor dem
12. 11. 2026.
@key 20001057/p47@LTI40056142/abs1/satz3 -/
def ohneVorschlagTir (aufforderung heute : Datum) (vorschlagAm : Option Datum) : Option Wertung :=
  if !Datum.le pflichtverletzungBeginn aufforderung then none
  else some (Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aufforderung 28)
    (match vorschlagAm with | some d => if Datum.le d heute then d else heute | none => heute)))

/- Aufforderung Montag, 1. 2. 2027: vier Wochen bis Montag, 1. 3. 2027. -/
example : ohneVorschlagTir ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ none = some .nein := by decide +kernel
example : ohneVorschlagTir ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ none = some .ja := by decide +kernel
example : ohneVorschlagTir ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ (some ⟨2027, 3, 5⟩) = some .nein := by decide +kernel
example : ohneVorschlagTir ⟨2027, 2, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 1⟩) = some .nein := by decide +kernel
example : ohneVorschlagTir ⟨2027, 2, 1⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 3, 2⟩) = some .ja := by decide +kernel
/- Aufforderung Sonntag, 7. 2. 2027: Ende Sonntag, 7. 3.; am Montag offen. -/
example : ohneVorschlagTir ⟨2027, 2, 7⟩ ⟨2027, 3, 8⟩ none = some .offen := by decide +kernel
example : ohneVorschlagTir ⟨2026, 11, 11⟩ ⟨2027, 3, 8⟩ none = none := by decide

/-- § 56 lit q: In der Gemeinde ist für jede Dienststelle mit Dienstnehmervertretung eine Vertrauensperson zu bestellen. `none`:
ohne Vertretung; dazu sagt der Text nichts.
@key 20001057/p56@LTI40056147/litq -/
def vertrauenspersonGemeindeTir (vertretungEingerichtet : Bool) : Option Nat :=
  if vertretungEingerichtet then some 1 else none

example : vertrauenspersonGemeindeTir true = some 1 ∧ vertrauenspersonGemeindeTir false = none := by decide

/-! ## Funktionsdauer, Ruhen, Enden (§§ 53, 54) -/

/-- Fünf Jahre ab der Bestellung (§ 53 Abs 1). -/
def funktionsablaufTir (bestellt : Datum) : Datum := Datum.plusJahre bestellt 5

/-- § 53 Abs 2: Bleibt die Person nach Ablauf der fünf Jahre im Amt? `none`: die fünf Jahre sind am `tag` noch nicht vorbei
(diese Regel greift nicht). `uebergangsVertrauensperson`: Vertrauensperson nach § 47 Abs 1, die am 12. 11. 2026 im Amt war;
sie bleibt nur bis zum Ablauf des 30. 6. 2027 (§ 88 Abs 6, Lesart: geht § 53 Abs 2 vor).
@key 20001057/p53@LTI40054503 -/
def nachAblaufImAmtTir (uebergangsVertrauensperson : Bool) (bestellt tag : Datum) (neueBestellt : Bool) : Option Bool :=
  if uebergangsVertrauensperson && Datum.lt ⟨2027, 6, 30⟩ tag then some false
  else if !Datum.lt (funktionsablaufTir bestellt) tag then none else some (!neueBestellt)

example : nachAblaufImAmtTir false ⟨2027, 7, 1⟩ ⟨2032, 9, 1⟩ false = some true := by decide
example : nachAblaufImAmtTir false ⟨2027, 7, 1⟩ ⟨2032, 9, 1⟩ true = some false := by decide
example : nachAblaufImAmtTir false ⟨2027, 7, 1⟩ ⟨2032, 7, 1⟩ false = none := by decide

example : nachAblaufImAmtTir true ⟨2021, 6, 1⟩ ⟨2027, 6, 30⟩ false = some true ∧
    nachAblaufImAmtTir true ⟨2021, 6, 1⟩ ⟨2027, 7, 1⟩ false = some false := by decide

/-- Warum eine Funktion ruhen kann (§ 54 Abs 1). -/
inductive Ruhensgrund where
  /-- Disziplinarverfahren, von der Einleitung bis zum rechtskräftigen Abschluss. -/
  | disziplinarverfahren
  | suspendierung
  | ausserdienststellung
  /-- Urlaub vom Tag `von` bis zum Tag `bis`. -/
  | urlaub (von bis : Datum)
  | karenzurlaub
  /-- Präsenz- oder Zivildienst. -/
  | praesenzOderZivildienst
  deriving DecidableEq, Repr

/-- Ruht die Funktion während des Grundes?
@key 20001057/p54@LTI40056146/abs1 -/
def funktionRuhtTir : Ruhensgrund → Bool
  | .urlaub von bis => Datum.le (Datum.plusMonate von 3) bis
  | _ => true

/- Drei Monate ab 1. 3. 2027 reichen bis 31. 5.; erst bis 1. 6. ist es mehr. -/
example : funktionRuhtTir (.urlaub ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩) = false := by decide
example : funktionRuhtTir (.urlaub ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩) = true := by decide
example : funktionRuhtTir .karenzurlaub = true := by decide

/-- Wer die Funktion innehat (§ 54 Abs 1). -/
inductive Funktionstraeger where
  | kommissionsmitglied
  | beauftragte
  | vertrauensperson
  deriving DecidableEq, Repr

/-- Endegründe des § 54 Abs 2. -/
inductive Endegrund where
  | bestellungsdauerAbgelaufen
  | voraussetzungenWeggefallen
  | disziplinarstrafeRechtskraeftig
  | ausDienststandAusgeschieden
  | verzicht
  /-- Ausscheiden aus den Organisationseinheiten des Wirkungsbereiches bzw. aus den Tirol Kliniken. -/
  | ausWirkungsbereichAusgeschieden
  deriving DecidableEq, Repr

/-- Endet die Funktion durch diesen Grund? `neueBestellt` zählt nur beim Ablauf der Bestellungsdauer: Bis die Nachfolge
bestellt ist, bleibt die Person im Amt (§ 53 Abs 2; Lesart: diese Regel geht § 54 Abs 2 lit a vor). Der letzte Grund gilt
„überdies“ nur für Vertrauenspersonen; für andere `none` (§ 54 Abs 2 nennt ihn nicht).
@key 20001057/p54@LTI40056146/abs2 -/
def funktionEndetTir (f : Funktionstraeger) (neueBestellt : Bool) : Endegrund → Option Bool
  | .bestellungsdauerAbgelaufen => some neueBestellt
  | .ausWirkungsbereichAusgeschieden => if f = .vertrauensperson then some true else none
  | _ => some true

example : funktionEndetTir .vertrauensperson false .ausWirkungsbereichAusgeschieden = some true := by decide
example : funktionEndetTir .beauftragte false .ausWirkungsbereichAusgeschieden = none := by decide
example : funktionEndetTir .beauftragte false .verzicht = some true := by decide
example : funktionEndetTir .beauftragte false .bestellungsdauerAbgelaufen = some false ∧
    funktionEndetTir .beauftragte true .bestellungsdauerAbgelaufen = some true := by decide

/-- § 88 Abs 6 zweiter Satz: Ist eine Vertrauensperson des Landesdienstes, die am 12. 11. 2026 im Amt war, am `tag` noch im
Amt? `endegrund`: ein bis zum `tag` eingetretener Grund des § 54 Abs 2. Verzicht und die anderen Gründe außer dem Ablauf beenden
das Amt (Lesart: sie gehen der Übergangsregel vor); ob der Ablauf der fünf Jahre vor dem 30. 6. 2027 beendet, ist `offen`.
`none`: nicht am 12. 11. 2026 im Amt oder `tag` außerhalb des Übergangs.
@key 20001057/p88@LTI40056157/abs6 -/
def uebergangImAmtTir (beiInkrafttreten : Bool) (endegrund : Option Endegrund) (tag : Datum) : Option Wertung :=
  if !(beiInkrafttreten && Datum.le pflichtverletzungBeginn tag && Datum.le tag ⟨2027, 6, 30⟩) then none
  else some (match endegrund with
    | none => .ja
    | some .bestellungsdauerAbgelaufen => .offen
    | some _ => .nein)

example : uebergangImAmtTir true none ⟨2027, 6, 30⟩ = some .ja := by decide
example : uebergangImAmtTir true (some .verzicht) ⟨2027, 4, 1⟩ = some .nein := by decide
example : uebergangImAmtTir true (some .bestellungsdauerAbgelaufen) ⟨2027, 4, 1⟩ = some .offen := by decide
example : uebergangImAmtTir true none ⟨2027, 7, 1⟩ = none := by decide
example : uebergangImAmtTir false none ⟨2027, 1, 1⟩ = none := by decide

/-- § 54 Abs 3 Satz 1: Nach vorzeitigem Ende ist für den Rest der Funktionsdauer „im Bedarfsfall“ neu zu bestellen. `none`: kein
vorzeitiges Ende; dafür sagt Abs 3 nichts.
@key 20001057/p54@LTI40056146/abs3/satz1 -/
def nachbestellungTir (vorzeitig : Bool) (bedarf : Wertung) : Option Wertung := if vorzeitig then some bedarf else none

example : nachbestellungTir false .ja = none ∧ nachbestellungTir true .ja = some .ja ∧
    nachbestellungTir true .offen = some .offen := by decide

/-! ## Frauenförderungsprogramm (§ 28 Abs 1, § 56 lit e) -/

/-- Muss ein Frauenförderungsprogramm erlassen werden? `bediensteteGanzjaehrig` zählt nur für Gemeinden. Im Landesdienst
verlangt § 28 Abs 1 das Programm ohne weitere Voraussetzung. Nur das Ob: der Zeitraum von sechs Jahren, die
zweijährige Ermittlung der Frauenanteile und die Anhörung sind hier nicht abgebildet.
@key 20001057/p28@LTI40056130/abs1/satz1
@key 20001057/p56@LTI40056147/lite -/
def programmPflichtTir (t : Traeger) (unterrepraesentiert : Wertung) : Wertung :=
  match t with
  | .land => .ja
  | .gemeinde bediensteteGanzjaehrig => Wertung.und (Wertung.ofBool (decide (20 < bediensteteGanzjaehrig))) unterrepraesentiert

example : programmPflichtTir .land .nein = .ja := by decide
example : programmPflichtTir (.gemeinde 20) .ja = .nein := by decide
example : programmPflichtTir (.gemeinde 21) .ja = .ja := by decide
example : programmPflichtTir (.gemeinde 21) .nein = .nein := by decide
example : programmPflichtTir (.gemeinde 21) .offen = .offen := by decide

/-- Der Tag, zu dem ein Programm anzupassen ist: drei Jahre nach dem Beginn seines sechsjährigen Zeitraums (Lesart: der Text
sagt „nach drei Jahren“, nicht ab wann). `none`: vor dem 12. 11. 2026 erlassen.
@key 20001057/p28@LTI40056130/abs1/satz2 -/
def anpassungTermineTir (erlassen zeitraumBeginn : Datum) : Option (List Datum) :=
  if !Datum.le pflichtverletzungBeginn erlassen then none else some [Datum.plusJahre zeitraumBeginn 3]

example : anpassungTermineTir ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ = some [⟨2031, 1, 1⟩] := by decide
example : anpassungTermineTir ⟨2026, 11, 11⟩ ⟨2027, 1, 1⟩ = none := by decide

end AustrianLawLean.TirGlBG
