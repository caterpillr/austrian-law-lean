import AustrianLawLean.AVG.Fristen
import AustrianLawLean.EuWO.Mandatsverteilung

/-!
# Europawahl: Einspruch gegen die Ermittlung, Berufung und Nachrücken (§§ 77, 79, 81 EuWO)

Fassung: RIS, geltende Fassungen am 24. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 77 Abs 9 EuWO (`NOR40161140`): „(9) Nicht gewählte Bewerber sind für den Fall, daß ein Mandat ihrer Liste erledigt
wird, zu berücksichtigen. Hierbei sind die Abs. 7 und 8 anzuwenden.“

§ 79 EuWO (`NOR12015733`): „(2) In den Einsprüchen ist hinreichend glaubhaft zu machen, warum und inwiefern die
ziffernmäßigen Ermittlungen der Landeswahlbehörde oder der Bundeswahlbehörde nicht den Bestimmungen dieses
Bundesgesetzes entsprechen. Fehlt diese Begründung, so kann der Einspruch ohne weitere Überprüfung abgewiesen
werden. (3) Wird ein hinlänglich begründeter Einspruch erhoben, so überprüft die Bundeswahlbehörde auf Grund der
ihr vorliegenden Schriftstücke das Wahlergebnis. Ergibt sich aus diesen Schriftstücken die Unrichtigkeit der
Ermittlung, so hat die Bundeswahlbehörde sofort das Ergebnis der betroffenen Ermittlungen richtigzustellen, die
Verlautbarung der Landeswahlbehörde und der Bundeswahlbehörde zu widerrufen und das richtige Ergebnis zu
verlautbaren. (4) Gibt die Überprüfung keinen Anlaß zur Richtigstellung der Ermittlungen, so hat die
Bundeswahlbehörde den Einspruch abzuweisen.“

§ 81 EuWO (`NOR40116113`): „(1) Wahlwerber, die nicht gewählt wurden oder eine auf sie gefallene Wahl nicht angenommen
haben, sowie solche, die ihr Mandat angenommen, in der Folge aber zurückgelegt haben, bleiben auf der
Parteiliste, solange sie nicht ausdrücklich ihre Streichung aus der Parteiliste verlangt haben (Abs. 4). (2) Nicht
gewählte Bewerber werden von der Bundeswahlbehörde berufen. Hierbei bestimmt sich die Reihenfolge ihrer Berufung
nach § 77. […] (3) Lehnt ein nicht gewählter Bewerber, der für ein freigewordenes Mandat berufen wird, diese
Berufung ab, so bleibt er dennoch in der Reihe auf der Parteiliste. (4) Ein nicht gewählter Bewerber kann
jederzeit von der Bundeswahlbehörde seine Streichung von der Parteiliste verlangen.“

## Geltungsbeginn

§ 81 gilt in der heutigen Fassung seit 1. März 2010, § 77 (mit Abs 7 und 9) seit 18. Februar 2014, § 79 seit 1996.
`berufenBei` liefert für Wahltage vor dem 18. Februar 2014 `none`; `nachrueckerReihe` und `berufen` sind die
Rechenschritte der heutigen Fassung.

## Lesarten

* „die Reihenfolge ihrer Berufung nach § 77“: die Reihenfolge `Mandatsverteilung.reihenfolge` (zuerst die Bewerber
  mit mindestens 5 % Vorzugsstimmen nach deren Zahl, dann die Liste), ohne die Gestrichenen, ohne die, die
  ein Mandat innehaben, und ohne den, dessen Mandat gerade erledigt ist (`ausscheidend`; er ist gewählt worden, § 81 Abs 2 beruft „Nicht
  gewählte Bewerber“). Die gleiche Vorzugsstimmenzahl löst die Reihung wie dort.
* Wer das Mandat angenommen und zurückgelegt hat, steht weiter auf der Liste (§ 81 Abs 1) und kommt in der
  Reihenfolge bei einer späteren Erledigung wieder in Betracht (**Lesart**; Gegenlesart: „Nicht gewählte“ schließt ihn aus, dann gehört er
  in `ausscheidend`). Ebenso wer eine Berufung abgelehnt hat
  (§ 81 Abs 3). Das Modell behandelt die Ablehnung bei dieser Besetzung als Übergehen zum Nächsten (**Lesart**: die
  Berufung geht an den nächsten in der Reihe, der sie annimmt).

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim VfGH (Norm „EuropawahlO“: 15 Treffer, 8 Entscheidungen) und beim VwGH (Norm
„EuWO“ und „EuropawahlO“: keine Treffer). Zum Einspruch:

* VfGH WI2/2014, 22. August 2014 (`ECLI:AT:VFGH:2014:WI2.2014`): Der Einspruch nach § 79 geht »nur gegen die
  ziffernmäßigen Ermittlungen einer Landes- oder der Bundeswahlbehörde«. Zur Berufung nach § 81 kein Rechtssatz.

## Befunde

* Eine Ablehnung nimmt den Platz nicht: Wer abgelehnt hat, behält seinen Platz in der Reihe (im Beispiel
  `ablehnung_bleibt` ist er bei der nächsten freien Stelle wieder der Erste). Wer die Streichung verlangt hat, wird
  nicht mehr berufen (`berufen_nicht_im_mandat`, Beispiel `streichung_entfernt`).

## Nicht modelliert

* @nicht-modelliert 10001436/p77/abs1: Ermittlung und Zuweisung der Mandate: modelliert in `EuWO/Mandatsverteilung.lean`.
* @nicht-modelliert 10001436/p81/abs2/satz3: Verlautbarung der Berufung: Kundmachung ohne Rechtsfolge im Modell.
* @nicht-modelliert 10001436/p81/abs4/satz2: Verlautbarung der Streichung: Kundmachung ohne Rechtsfolge im Modell.
* @nicht-modelliert 10001436/p77/abs2: Ermittlung und Zuweisung der Mandate: modelliert in `EuWO/Mandatsverteilung.lean`.
* @nicht-modelliert 10001436/p77/abs3: Ermittlung und Zuweisung der Mandate: modelliert in `EuWO/Mandatsverteilung.lean`.
* @nicht-modelliert 10001436/p77/abs4: Ermittlung und Zuweisung der Mandate: modelliert in `EuWO/Mandatsverteilung.lean`.
* @nicht-modelliert 10001436/p77/abs5: Ermittlung und Zuweisung der Mandate: modelliert in `EuWO/Mandatsverteilung.lean`.
* @nicht-modelliert 10001436/p77/abs6: Ermittlung und Zuweisung der Mandate: modelliert in `EuWO/Mandatsverteilung.lean`.
* @nicht-modelliert 10001436/p77/abs7: Ermittlung und Zuweisung der Mandate: modelliert in `EuWO/Mandatsverteilung.lean`.
* @nicht-modelliert 10001436/p77/abs8: Ermittlung und Zuweisung der Mandate: modelliert in `EuWO/Mandatsverteilung.lean`.
* @nicht-modelliert 10001436/p79/abs1: Frist des Einspruchs: modelliert in `EuWO/Wahlvorschlag.lean`.
* Die Verlautbarungen (§ 81 Abs 2 letzter Satz, Abs 4), die Annahme der Wahl im Einzelnen, die Erschöpfung der
  Parteiliste und die Frist des § 79 Abs 1 (siehe `EuWO/Wahlvorschlag.lean`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 77 Abs 9, 79 Abs 2 bis 4, 81 EuWO | `ablehnung_bleibt`, `streichung_entfernt`, `einspruch_faelle`

namespace AustrianLawLean.EuWO.Nachruecken

open AustrianLawLean.EuWO.Mandatsverteilung (reihenfolge)

/-! ## Berufung (§ 77 Abs 9, § 81) -/

/-- § 81 Abs 1 und 4: Auf der Parteiliste bleibt jeder, der die Streichung nicht verlangt hat.
    @key 10001436/p81/abs1
    @key 10001436/p81/abs4/satz1 -/
def aufDerListe (gestrichen : List Nat) (i : Nat) : Bool := !gestrichen.contains i

/-- § 81 Abs 2: die nicht gewählten Bewerber, die für ein freies Mandat in Betracht kommen, in der Reihenfolge des
    § 77 Abs 7 und 8. `P`: Stimmen der Partei, `vorzug`: Vorzugsstimmen je Listenplatz, `mandat`: wer ein Mandat
    innehat, `gestrichen`: wer die Streichung verlangt hat, `ausscheidend`: wessen Mandat gerade erledigt ist (nie dafür berufen).
    @key 10001436/p77/abs9
    @key 10001436/p81/abs2/satz1-2 -/
def nachrueckerReihe (P : Nat) (vorzug mandat gestrichen ausscheidend : List Nat) : List Nat :=
  (reihenfolge P vorzug).filter fun i => !mandat.contains i && !ausscheidend.contains i && aufDerListe gestrichen i

/-- § 81 Abs 3: berufen wird der erste der Reihe, der nicht (bei dieser Besetzung) ablehnt.
    @key 10001436/p81/abs3 -/
def berufen (P : Nat) (vorzug mandat gestrichen ablehnend ausscheidend : List Nat) : Option Nat :=
  (nachrueckerReihe P vorzug mandat gestrichen ausscheidend).find? fun i => !ablehnend.contains i

/-- Inkrafttreten der heutigen Fassung des § 77: 18. Februar 2014, als Tageszahl. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2014 2 18

/-- `berufen` für die Wahl am Tag `wahltag`; `none` für Wahltage vor dem 18. Februar 2014. -/
def berufenBei (wahltag P : Nat) (vorzug mandat gestrichen ablehnend ausscheidend : List Nat) : Option (Option Nat) :=
  if wahltag < inkrafttreten then none else some (berufen P vorzug mandat gestrichen ablehnend ausscheidend)

example : berufenBei (AVG.Fristen.tagNr 2024 6 9) 1000 [10, 0, 60, 20] [] [] [] [] = some (some 2) ∧
    berufenBei (AVG.Fristen.tagNr 2009 6 7) 1000 [10, 0, 60, 20] [] [] [] [] = none := by decide

/-- Für jede Liste: Wer ein Mandat hat, gestrichen ist, ablehnt oder gerade ausscheidet, wird nie berufen. -/
theorem berufen_nicht_im_mandat (P : Nat) (vorzug mandat gestrichen ablehnend ausscheidend : List Nat) (i : Nat)
    (h : berufen P vorzug mandat gestrichen ablehnend ausscheidend = some i) :
    i ∉ mandat ∧ i ∉ gestrichen ∧ i ∉ ablehnend ∧ i ∉ ausscheidend := by
  unfold berufen nachrueckerReihe aufDerListe at h
  have h1 := List.find?_some h
  have h2 := List.mem_of_find?_eq_some h
  simp [List.mem_filter] at h1 h2
  exact ⟨h2.2.1.1, h2.2.2, h1, h2.2.1.2⟩

/-- Für jede Liste: Ohne Ablehnung wird der Erste der Reihe berufen. -/
theorem ohne_ablehnung (P : Nat) (vorzug mandat gestrichen ausscheidend : List Nat) :
    berufen P vorzug mandat gestrichen [] ausscheidend = (nachrueckerReihe P vorzug mandat gestrichen ausscheidend).head? := by
  unfold berufen
  cases nachrueckerReihe P vorzug mandat gestrichen ausscheidend <;> simp

/-- Beispiel: 1 000 Parteistimmen, Listenplatz 3 (Index 2) hat 60 Vorzugsstimmen (≥ 5 %). Er steht vorne; hat er
    ein Mandat, folgt die Liste. -/
theorem reihe_beispiel :
    nachrueckerReihe 1000 [10, 0, 60, 20] [] [] [] = [2, 0, 1, 3] ∧
    berufen 1000 [10, 0, 60, 20] [2] [] [] [] = some 0 ∧
    berufen 1000 [10, 0, 60, 20] [2, 0, 1, 3] [] [] [] = none := by decide

/-- Beispiel: Wer sein Mandat gerade zurücklegt (Listenplatz 3, Index 2), wird nicht dafür berufen; der Nächste folgt. -/
theorem ausscheidender_nicht :
    berufen 1000 [10, 0, 60, 20] [] [] [] [2] = some 0 := by decide

/-- § 81 Abs 3: Lehnt der Erste ab, wird der Nächste berufen; bei der nächsten Besetzung ist er wieder Erster. -/
theorem ablehnung_bleibt :
    berufen 1000 [10, 0, 60, 20] [] [] [2] [] = some 0 ∧
    berufen 1000 [10, 0, 60, 20] [0] [] [] [] = some 2 := by decide

/-- § 81 Abs 4: Wer die Streichung verlangt hat, wird nicht mehr berufen. -/
theorem streichung_entfernt :
    berufen 1000 [10, 0, 60, 20] [] [2] [] [] = some 0 ∧ nachrueckerReihe 1000 [10, 0, 60, 20] [] [2] [] = [0, 1, 3] := by
  decide

/-! ## Einspruch gegen die ziffernmäßige Ermittlung (§ 79 Abs 2 bis 4) -/

/-- Was die Bundeswahlbehörde mit dem Einspruch tut. -/
inductive Erledigung where
  /-- Abs 2: Sie kann ihn ohne weitere Überprüfung abweisen. -/
  | abweisungOhnePruefungMoeglich
  /-- Abs 3: richtigstellen, widerrufen und das richtige Ergebnis verlautbaren. -/
  | richtigstellen
  /-- Abs 4: abweisen. -/
  | abweisen
  deriving DecidableEq, Repr

/-- § 79 Abs 2 bis 4. `begruendet`: hinreichend glaubhaft gemacht; `unrichtig`: aus den Schriftstücken ergibt sich
    die Unrichtigkeit.
    @key 10001436/p79/abs2
    @key 10001436/p79/abs3
    @key 10001436/p79/abs4 -/
def erledigung (begruendet unrichtig : Bool) : Erledigung :=
  if !begruendet then .abweisungOhnePruefungMoeglich
  else if unrichtig then .richtigstellen else .abweisen

/-- Ohne Begründung kommt es nicht auf die Richtigkeit an; mit ihr entscheidet sie. -/
theorem einspruch_faelle :
    (∀ u, erledigung false u = .abweisungOhnePruefungMoeglich) ∧ erledigung true true = .richtigstellen ∧
    erledigung true false = .abweisen := by
  refine ⟨fun _ => rfl, rfl, rfl⟩

end AustrianLawLean.EuWO.Nachruecken
