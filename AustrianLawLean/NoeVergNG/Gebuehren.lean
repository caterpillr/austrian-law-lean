import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ Vergabe-Nachprüfung: Pauschalgebühren

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, geltend am 31. Dezember 2026 (abgefragt am 31. Dezember 2026, CC BY 4.0).
NÖ Vergabe-Nachprüfungsgesetz (Gesetzesnummer 20000628) § 21 `LNO40042488`; NÖ Vergabe-Pauschalgebührenverordnung
(Gesetzesnummer 20001206, LGBl. Nr. 66/2018) § 1 `LNO40036999`, § 2 `LNO40037000`.

Wortlaut: § 21 Abs 3: „Für Anträge auf Erlassung einer einstweiligen Verfügung ist eine Gebühr in der Höhe von 50% der
festgesetzten Gebühr zu entrichten.“ Abs 4: für jeden weiteren Nachprüfungs- oder Feststellungsantrag zum selben
Vergabeverfahren „eine Gebühr in Höhe von 80 % der festgesetzten Gebühr“. Abs 5: bei Zurückziehung 50 % bzw. 80 %. Abs 6:
betrifft der Antrag nur ein Los unter dem Schwellenwert, gilt die Gebühr des entsprechenden Unterschwellenverfahrens.
§ 1 Abs 1 der Verordnung nennt die Sätze nach der Art des Verfahrens (200 bis 5.000 Euro).

## Geltungsbeginn

§ 21 gilt in der gelesenen Fassung seit 9. Juli 2019, die Verordnung seit 19. Oktober 2018; `pauschalgebuehr` liefert vor
dem 9. Juli 2019 kein Ergebnis.

## Lesarten

* **Rückzug eines Verfügungsantrags:** Abs 5 kürzt die „für den jeweiligen Antrag festgesetzten“ Gebühr; bei der
  einstweiligen Verfügung ist das die schon halbierte Gebühr des Abs 3.
* **Weiterer Antrag:** Abs 4 nennt nur Nachprüfungs- und Feststellungsanträge; die einstweilige Verfügung bleibt bei Abs 3.

## Nicht modelliert

* Welches Unterschwellenverfahren einem Los entspricht (Abs 6): Eingabe.
* Gebührenersatz (§ 21 Abs 8 bis 10, Frist in `NoeVergNG.Fristen`), Verbesserungsauftrag und Zurückweisung bei unbezahlter
  Gebühr (§ 11 Abs 2 Z 3, § 14 Abs 9), Entrichtungsarten (§ 2 der Verordnung).

@key 20000628/p21/abs1
@nicht-modelliert 20000628/p21/abs2: Verordnungsermächtigung; die Sätze stehen in der Verordnung (grundgebuehr).
@key 20000628/p21/abs3
@key 20000628/p21/abs4
@key 20000628/p21/abs5
@key 20000628/p21/abs6
@nicht-modelliert 20000628/p21/abs7/satz1: Zeitpunkt „bei Antragstellung“ ohne eigene Rechtsfolge in dieser Vorschrift; die Folge steht in § 11 Abs 2 Z 3 und § 14 Abs 9.
@nicht-modelliert 20000628/p21/abs7/satz2: Bieter- und Arbeitsgemeinschaften zahlen nur einmal; wer eine Gemeinschaft ist, entscheidet der Einzelfall.
@nicht-modelliert 20000628/p21/abs8: Gebührenersatz durch den Auftraggeber; die Frist steht in NoeVergNG.Fristen.
@nicht-modelliert 20000628/p21/abs9: Voraussetzungen des Ersatzes beim Verfügungsantrag; Ausgang des Verfahrens, nicht die Höhe.
@nicht-modelliert 20000628/p21/abs10: siehe NoeVergNG.Fristen (gebuehrenersatzGewahrt).
-/
-- Modultabelle: § 21 NÖ Vergabe-Nachprüfungsgesetz, § 1 NÖ Vergabe-Pauschalgebührenverordnung | `pauschalgebuehr`, `noe_gebuehr_rueckzug`

namespace AustrianLawLean.NoeVergNG.Gebuehren

open AustrianLawLean.Grundlagen

/-- Art des Vergabeverfahrens nach § 1 Abs 1 der Verordnung (Z 1 bis 14, in dieser Reihenfolge). -/
inductive Verfahrensart where
  | direktvergabe
  | direktMitBekBau
  | direktMitBekLieferDienst
  | verhandlungOhneBekBauUnter
  | verhandlungOhneBekLieferDienstUnter
  | verhandlungOhneBekGeistigUnter
  | nichtOffenOhneBekBauUnter
  | nichtOffenOhneBekLieferDienstUnter
  | sonstigeBauUnter
  | sonstigeLieferDienstWettbewerbUnter
  | bauOber
  | lieferDienstWettbewerbOber
  | konzessionUnter
  | konzessionOber
  deriving DecidableEq, Repr

/-- § 1 Abs 1 Z 1 bis 14 der Verordnung: Gebühr in Cent. -/
def grundgebuehr : Verfahrensart → Nat
  | .direktvergabe => 20000
  | .direktMitBekBau => 80000
  | .direktMitBekLieferDienst => 30000
  | .verhandlungOhneBekBauUnter => 40000
  | .verhandlungOhneBekLieferDienstUnter => 30000
  | .verhandlungOhneBekGeistigUnter => 35000
  | .nichtOffenOhneBekBauUnter => 60000
  | .nichtOffenOhneBekLieferDienstUnter => 35000
  | .sonstigeBauUnter => 250000
  | .sonstigeLieferDienstWettbewerbUnter => 80000
  | .bauOber => 500000
  | .lieferDienstWettbewerbOber => 160000
  | .konzessionUnter => 250000
  | .konzessionOber => 500000

/-- Liegt die Art unter dem Schwellenwert für den Oberschwellenbereich? Direktvergaben gehören dazu. -/
def unterschwellig : Verfahrensart → Bool
  | .bauOber | .lieferDienstWettbewerbOber | .konzessionOber => false
  | _ => true

/-- § 21 Abs 1: die drei gebührenpflichtigen Anträge. -/
inductive Antrag where
  | nichtigerklaerung
  | feststellung
  | einstweiligeVerfuegung
  deriving DecidableEq, Repr

/-- § 21 Abs 5: Zeitpunkt der Zurückziehung. `spaeter`: nach der Verhandlung oder, ohne Verhandlung, nach der Entscheidung
(keine Ermäßigung), so auch wenn nicht zurückgezogen wird. -/
inductive Rueckzug where
  | keinOderSpaet
  | vorAnberaumung
  | zwischenAnberaumungUndVerhandlung
  deriving DecidableEq, Repr

/-- § 1 Abs 1 der Verordnung mit § 21 Abs 3 bis 6: die Pauschalgebühr in Cent. `losArt`: Unterschwellenverfahren, das dem Los
entspricht, wenn der Antrag nur ein Los unter dem Schwellenwert betrifft (Abs 6); eine Oberschwellenart als Los ist unmöglich.
`weiterer`: derselbe Antragsteller hat zum selben Verfahren schon einen Nachprüfungs- oder Feststellungsantrag eingebracht
(Abs 4). Vor dem 9. Juli 2019 `none`. -/
def pauschalgebuehr (stichtag : Datum) (art : Verfahrensart) (losArt : Option Verfahrensart) (antrag : Antrag)
    (weiterer : Bool) (rueckzug : Rueckzug) : Option Nat :=
  if Datum.lt stichtag ⟨2019, 7, 9⟩ || (losArt.map unterschwellig) == some false then none
  else
    let basis := grundgebuehr (losArt.getD art)
    let nachAntrag := match antrag with
      | .einstweiligeVerfuegung => basis * 50 / 100
      | _ => if weiterer then basis * 80 / 100 else basis
    some (match rueckzug with
      | .keinOderSpaet => nachAntrag
      | .vorAnberaumung => nachAntrag * 50 / 100
      | .zwischenAnberaumungUndVerhandlung => nachAntrag * 80 / 100)

/-- § 1 Abs 2 der Verordnung: Antrag auf Teilnahme am Nachprüfungsverfahren, die halbe Gebühr. Vor dem 9. Juli 2019 `none`. -/
def teilnahmeGebuehr (stichtag : Datum) (art : Verfahrensart) : Option Nat :=
  if Datum.lt stichtag ⟨2019, 7, 9⟩ then none else some (grundgebuehr art * 50 / 100)

/-- Die Sätze der Verordnung liegen zwischen 200 und 5.000 Euro. -/
theorem noe_gebuehr_spanne (a : Verfahrensart) : 20000 ≤ grundgebuehr a ∧ grundgebuehr a ≤ 500000 := by
  cases a <;> decide

/-- Alle Sätze, der Reihe nach wie in § 1 Abs 1 der Verordnung. -/
example : [Verfahrensart.direktvergabe, .direktMitBekBau, .direktMitBekLieferDienst, .verhandlungOhneBekBauUnter,
    .verhandlungOhneBekLieferDienstUnter, .verhandlungOhneBekGeistigUnter, .nichtOffenOhneBekBauUnter,
    .nichtOffenOhneBekLieferDienstUnter, .sonstigeBauUnter, .sonstigeLieferDienstWettbewerbUnter, .bauOber,
    .lieferDienstWettbewerbOber, .konzessionUnter, .konzessionOber].map grundgebuehr =
    [20000, 80000, 30000, 40000, 30000, 35000, 60000, 35000, 250000, 80000, 500000, 160000, 250000, 500000] := by decide

/-- Rechnung nach § 21 Abs 3 bis 5 bei sonstigen Lieferaufträgen im Unterschwellenbereich (800 Euro): Nichtigerklärung 800,
weiterer Antrag 640, einstweilige Verfügung 400 (auch als weiterer), zurückgezogen vor der Anberaumung 400, danach vor der
Verhandlung 640, Verfügung zurückgezogen 200. -/
theorem noe_gebuehr_rueckzug :
    let g := pauschalgebuehr ⟨2026, 3, 2⟩ .sonstigeLieferDienstWettbewerbUnter none
    g .nichtigerklaerung false .keinOderSpaet = some 80000 ∧ g .feststellung true .keinOderSpaet = some 64000 ∧
    g .einstweiligeVerfuegung false .keinOderSpaet = some 40000 ∧ g .einstweiligeVerfuegung true .keinOderSpaet = some 40000 ∧
    g .nichtigerklaerung false .vorAnberaumung = some 40000 ∧
    g .nichtigerklaerung false .zwischenAnberaumungUndVerhandlung = some 64000 ∧
    g .einstweiligeVerfuegung false .vorAnberaumung = some 20000 := by
  decide

/-- § 21 Abs 6: Betrifft der Antrag nur ein Los unter dem Schwellenwert, zählt dessen Verfahren; eine Oberschwellenart als Los
ist keine Eingabe, die das Gesetz kennt. Vor dem 9. Juli 2019 kein Ergebnis, ab diesem Tag die Gebühr. -/
example : pauschalgebuehr ⟨2026, 3, 2⟩ .bauOber (some .sonstigeBauUnter) .nichtigerklaerung false .keinOderSpaet = some 250000 ∧
    pauschalgebuehr ⟨2026, 3, 2⟩ .bauOber none .nichtigerklaerung false .keinOderSpaet = some 500000 ∧
    pauschalgebuehr ⟨2026, 3, 2⟩ .bauOber (some .lieferDienstWettbewerbOber) .nichtigerklaerung false .keinOderSpaet = none ∧
    pauschalgebuehr ⟨2019, 7, 8⟩ .direktvergabe none .nichtigerklaerung false .keinOderSpaet = none ∧
    pauschalgebuehr ⟨2019, 7, 9⟩ .direktvergabe none .nichtigerklaerung false .keinOderSpaet = some 20000 := by
  decide

/-- § 1 Abs 2 der Verordnung: Teilnahmeantrag kostet die Hälfte (Bau im Oberschwellenbereich 2.500 Euro). -/
example : teilnahmeGebuehr ⟨2026, 3, 2⟩ .bauOber = some 250000 ∧ teilnahmeGebuehr ⟨2019, 7, 8⟩ .bauOber = none ∧
    teilnahmeGebuehr ⟨2019, 7, 9⟩ .direktvergabe = some 10000 := by
  decide

end AustrianLawLean.NoeVergNG.Gebuehren
