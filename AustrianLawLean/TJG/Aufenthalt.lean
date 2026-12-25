import AustrianLawLean.TJG.Querschnitt

/-!
# Tiroler Jugendgesetz: öffentliche Veranstaltungen, Gasträume, Nächtigung (§§ 14, 16 TJG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 14: LTI40054370, § 16: LTI40038244.

§ 14 Abs 1 und 2 TJG: „(1) Soweit im Abs. 2 nichts anderes bestimmt ist, haben Kinder und Jugendliche öffentliche Veranstaltungen
spätestens zu folgenden Zeitpunkten zu verlassen: a) Kinder um 23 Uhr; b) Kinder in Begleitung einer Aufsichtsperson um 24 Uhr
und c) Jugendliche bis zum vollendeten 16. Lebensjahr um 1 Uhr. (2) Die zeitliche Beschränkung nach Abs. 1 lit. c gilt nicht für
Jugendliche in Begleitung einer Aufsichtsperson und für Jugendliche, die an Veranstaltungen von Schulen, Gebietskörperschaften,
gesetzlich anerkannten Kirchen und Religionsgesellschaften im Rahmen der Jugendbetreuung oder von Einrichtungen der
außerschulischen Jugendarbeit teilnehmen.“

§ 16 Abs 1, 2, 5 und 6 TJG: „(1) In Räumen, die dem Aufenthalt von Gästen im Rahmen eines Gastgewerbes dienen, dürfen sich Kinder
aufhalten, wenn sie sich in Begleitung einer Aufsichtsperson befinden oder wenn ein wichtiger Grund vorliegt. (2) Ohne Begleitung
einer Aufsichtsperson dürfen sich in Räumen im Sinne des Abs. 1 Jugendliche bis zum vollendeten 16. Lebensjahr bis 1 Uhr
aufhalten. […] (5) Kinder und Jugendliche bis zum vollendeten 16. Lebensjahr dürfen, soweit im Abs. 6 nichts anderes bestimmt ist,
in Beherbergungsbetrieben im Sinn des § 1 Abs. 3 des Meldegesetzes 1991 nur in Begleitung einer Aufsichtsperson nächtigen.
(6) Jugendliche bis zum vollendeten 16. Lebensjahr dürfen ohne Begleitung einer Aufsichtsperson in Beherbergungsbetrieben
nächtigen, wenn die Nächtigung im Zusammenhang mit einer Schul- oder Berufsausbildung, der Ausübung eines Berufes oder einer
Ferialpraxis oder mit Reisen, Wanderungen und dergleichen steht und jeweils die Zustimmung der Eltern(-teile) oder der sonstigen
Erziehungsberechtigten vorliegt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* Die Übernachtungs-Ausnahme (Abs 6) gilt nur für Jugendliche, also ab 14; Kinder unter 14 brauchen immer eine
  Aufsichtsperson (`tirol_grenzfaelle_naechtigung`).
* Bei Veranstaltungen müssen Kinder auch in Begleitung um 24 Uhr gehen; anders als auf der Straße (§ 13) endet dort die Zeit also
  nicht mit dem Mitgehen einer Aufsichtsperson (`kinder_begleitet_bis_24`).
* „Spätestens verlassen“ nennt keinen Beginn. Das Modell rechnet wie bei § 13 ab 5 Uhr (Lesart).
* Ob eine Veranstaltung unter Abs 2 fällt (Schule, Gemeinde, Kirche, Jugendarbeit), steht nicht in der Eingabe: Für 14- und
  15-Jährige allein nach 1 Uhr antwortet das Modell mit `none`.

## Nicht modelliert

Veranstalter nach § 14 Abs 2 im Einzelnen, Inhalt der Bescheide nach § 14 Abs 3 (nur als Eingabe
`behoerdlichBeschraenkt`), § 15 (Mindestalter einer Veranstaltung), § 16 Abs 3 und 4.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 16 TJG (Veranstaltungen, Gasträume, Nächtigung) | `kinder_begleitet_bis_24`, `gasthaus_kind_allein_nie`

namespace AustrianLawLean.TJG

open Grundlagen

/-- § 14 Abs 1 und 2: Darf man zur Uhrzeit `t` auf einer öffentlichen Veranstaltung sein? `none`: Es kommt auf den Veranstalter
    an (Abs 2). `begleitet`: Aufsichtsperson im Sinn des § 11 Abs 3. -/
def veranstaltungErlaubt (alter : Nat) (t : Uhrzeit) (begleitet : Bool) : Option Bool :=
  if 16 ≤ alter then some true
  else if alter < 14 then
    some (Uhrzeit.zwischen (Uhrzeit.um 5 0) (if begleitet then Uhrzeit.um 0 0 else Uhrzeit.um 23 0) t)
  else if begleitet || Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t then some true
  else none

/-- § 16 Abs 1 und 2: Aufenthalt in Gasträumen. -/
def gasthausErlaubt (alter : Nat) (t : Uhrzeit) (begleitet wichtigerGrund : Bool) : Bool :=
  if 16 ≤ alter then true
  else if alter < 14 then begleitet || wichtigerGrund
  else begleitet || Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t

/-- § 16 Abs 5 und 6: Ist die Nächtigung im Beherbergungsbetrieb verboten? `anlass`: Ausbildung, Beruf, Ferialpraxis, Reisen,
    Wanderungen und dergleichen; `zustimmung`: der Erziehungsberechtigten. -/
def naechtigungVerboten (alter : Nat) (begleitet anlass zustimmung : Bool) : Bool :=
  decide (alter < 16) && !begleitet && (decide (alter < 14) || !(anlass && zustimmung))

/-- §§ 13 und 14 zusammen: Straße nach § 13, öffentliche Veranstaltung nach § 14. `behoerdlichBeschraenkt`: Die Behörde hat
    diesen Menschen nach § 14 Abs 3 ausgeschlossen (wie bei Wien: unter 18). -/
def aufenthaltErlaubtW (a : Aufenthalt) : Option Bool :=
  let beg := match a.begleitung with | some b => istAufsichtsperson b | none => false
  if !a.ort.oeffentlicheVeranstaltung then some (aufenthaltErlaubt a)
  else if jung a.alter && a.behoerdlichBeschraenkt then some false
  else if !aufenthaltErlaubt a then some false
  else veranstaltungErlaubt a.alter a.zeit beg

/-- Kinder in Begleitung dürfen bis 24 Uhr auf einer Veranstaltung bleiben, nicht länger. -/
theorem kinder_begleitet_bis_24 :
    veranstaltungErlaubt 13 (Uhrzeit.um 0 0) true = some true ∧
    veranstaltungErlaubt 13 (Uhrzeit.um 0 1) true = some false ∧
    veranstaltungErlaubt 13 (Uhrzeit.um 23 1) false = some false := by
  decide

/-- Ohne Begleitung und ohne wichtigen Grund darf ein Kind auch tagsüber nicht ins Gasthaus. -/
theorem gasthaus_kind_allein_nie (alter : Nat) (h : alter < 14) (t : Uhrzeit) :
    gasthausErlaubt alter t false false = false := by
  have h16 : ¬ 16 ≤ alter := by omega
  simp [gasthausErlaubt, h16, h]

/-- Grenzfälle zu §§ 14 und 16: ab 16 keine Schranke; ein wichtiger Grund oder eine Aufsichtsperson öffnet das Gasthaus. -/
theorem grenzfaelle_veranstaltung_gasthaus :
    veranstaltungErlaubt 16 (Uhrzeit.um 3 0) false = some true ∧ gasthausErlaubt 16 (Uhrzeit.um 3 0) false false = true ∧
    gasthausErlaubt 13 (Uhrzeit.um 12 0) false true = true ∧ gasthausErlaubt 13 (Uhrzeit.um 12 0) true false = true := by
  decide

/-- § 16 Abs 5 und 6: Unter 14 hilft kein Anlass; mit 14 und 15 müssen Anlass und Zustimmung beide vorliegen; ab 16 ist es frei. -/
theorem tirol_grenzfaelle_naechtigung :
    naechtigungVerboten 13 false true true = true ∧ naechtigungVerboten 14 false true true = false ∧
    naechtigungVerboten 15 false true true = false ∧ naechtigungVerboten 15 false true false = true ∧
    naechtigungVerboten 15 false false true = true ∧ naechtigungVerboten 13 true false false = false ∧
    naechtigungVerboten 16 false false false = false := by
  decide

/-- § 14 Abs 1: Ohne Begleitung endet es für Kinder um 23 Uhr. -/
theorem tirol_allein_veranstaltung :
    aufenthaltErlaubtW ⟨13, Ort.veranstaltung, Uhrzeit.um 23 30, none, false, false⟩ = some false := by
  decide

/-- § 14 Abs 3: Ein Ausschluss durch die Behörde gilt auch mit Aufsichtsperson; ab 18 und außerhalb einer Veranstaltung wirkt
    die Eingabe nicht. -/
theorem tirol_behoerdlicher_ausschluss :
    aufenthaltErlaubtW ⟨13, Ort.veranstaltung, Uhrzeit.um 12 0, some ⟨40, true, false, false⟩, false, true⟩ = some false ∧
    aufenthaltErlaubtW ⟨18, Ort.veranstaltung, Uhrzeit.um 12 0, none, false, true⟩ = some true ∧
    aufenthaltErlaubtW ⟨13, Ort.strasse, Uhrzeit.um 12 0, none, false, true⟩ = some true := by
  decide

/-- Außerhalb von Veranstaltungen gilt § 13; ist schon die Straße verboten, bleibt es dabei. -/
theorem tirol_grenzfaelle_aufenthalt :
    aufenthaltErlaubtW ⟨13, Ort.strasse, Uhrzeit.um 12 0, none, false, false⟩ = some true ∧
    aufenthaltErlaubtW ⟨13, ⟨true, false, true, false⟩, Uhrzeit.um 3 0, none, false, false⟩ = some false := by
  decide

end AustrianLawLean.TJG
