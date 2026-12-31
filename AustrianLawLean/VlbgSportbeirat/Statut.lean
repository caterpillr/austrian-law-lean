import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Statut für den Vorarlberger Sportbeirat: Entsendung, Einberufung und Beschlussfähigkeit

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Verordnung der Landesregierung über das Statut für den Sportbeirat (Vorarlberg), Gesetzesnummer `20000432`, Fassung vom
31. Dezember 2026, CC BY 4.0.
Fassung: Gesetzesnummer `20000432`, § 4 (`LVB40006116`), § 5 (`LVB40006117`) in der Fassung LGBl.Nr. 8/1984 (ab 8. März 1984), § 7 (`LVB40006110`) ab 30. März 1968.

Zitate (wörtlich, Auszüge):

* **§ 2 Abs 2 lit e** (nicht als Fassung geführt, nur umschrieben): die angeschlossenen Sportvereine müssen zusammen mindestens 1 000 aktive Mitglieder haben.
* **§ 4 Abs 1:** „Für diese Berechnung kommen nur aktive Mitglieder von solchen Sportvereinen in Frage, die ihren Sitz in Vorarlberg
  haben.“
* **§ 4 Abs 2:** „Die Anzahl der auf der Grundlage nach Abs. 1 zu entsendenden Mitglieder beträgt bei Dachverbänden mit einer
  Mitgliederzahl“ von 1.000 bis 5.000: 1; über 5.000 bis 10.000: 2; über 10.000 bis 15.000: 3; über 15.000 bis 20.000: 4; über
  20.000 bis 25.000: 5; über 25.000 bis 30.000: 6; über 30.000 „für je angefangene 10.000 zusätzlich 1“.
* **§ 5:** „Eine Einberufung hat auch zu erfolgen, wenn dies ein Viertel der Mitglieder des Sportbeirates unter gleichzeitiger
  Angabe des Grundes verlangt.“ „Der Einladung, die mindestens acht Tage vor der Sitzung zuzustellen ist, ist die Tagesordnung
  anzuschließen.“
* **§ 7:** „Der Sportbeirat ist beschlussfähig, wenn die Einladung ordnungsgemäß erfolgt und mindestens die Hälfte der Mitglieder anwesend ist.“

## Geltungsbeginn

Modelliert ist die heute geltende Fassung: § 4 und § 5 ab 8. März 1984 (Fassung LGBl. 8/1984), § 7 ab 30. März 1968. Für einen
Stichtag davor antworten die Funktionen mit `none`; die Fassung von § 4 vor 1984 (1980 bis 1984, 1968 bis 1979) ist nicht gelesen.

## Rechtsprechung

Titel-Abfrage ‚Verordnung der Landesregierung über das Statut für den Sportbeirat‘ im nächtlichen Durchlauf (Vwgh, Lvwg, Vfgh) ohne
Treffer; Justiz nicht abgefragt.

## Spannungen

Keine.

## Befunde

* Ein Dachverband mit 5 000 aktiven Mitgliedern entsendet einen Sitz, mit 5 001 zwei; die Stufen sind oben geschlossen, die
  Grenzen gehören zur unteren Stufe (`sitze`, Beispiel).
* Unter 1 000 aktiven Mitgliedern regelt § 4 Abs 2 keine Zahl; ob der Dachverband überhaupt entsenden darf, bestimmt § 2 Abs 2
  lit e. Das Modell gibt dort `none` aus, nicht null Sitze (`sitze`).
* Die Zahl der Sitze nimmt mit den Mitgliedern nie ab (`sitze_monoton`).

## Annahmen

* „Mitgliederzahl“ in § 4 Abs 2 ist die Zahl der aktiven Mitglieder nach § 4 Abs 1 (eine Eingabe, keine Voreinstellung).
* „Ein Viertel der Mitglieder“ (§ 5) ist erreicht, wenn die Verlangenden mindestens ein Viertel der Mitgliederzahl ausmachen, also
  `Mitglieder ≤ 4 · Verlangende` (wie in `GemeindeOrdnung.Beschluss`).
* „Mindestens die Hälfte der Mitglieder“ (§ 7) ist `Mitglieder ≤ 2 · Anwesende` (ebenda).
* Die Frist „mindestens acht Tage vor der Sitzung“ ist eine Rückwärtsfrist nach `GemeindeOrdnung.Sitzungsfristen`: Liegt der
  rechnerische Tag an einem Samstag, Sonntag oder Feiertag, bleibt das Ende zwischen dem vorangehenden Werktag und dem rechnerischen
  Tag offen.

## Nicht modelliert

* § 1 (Aufgabe) und § 3 (Mitglieder: Wohnsitz, Abberufung nach Abs 2): Voraussetzungen der Bestellung sind Tatsachen ohne eigene Zahl.
* § 4 Abs 3 (Festsetzung alle drei Jahre) und Abs 4 (Ersatzmitglieder, Vertretung): kein Rechenwert.
* § 5 Satz 3, zweiter Teil (Anschließen der Tagesordnung an die Einladung) und § 5 Satz 2 ohne Angabe des Grundes und ohne Vorschlag: nicht geprüft; die Funktion `einberufungVerlangt` prüft nur die Zahl der Verlangenden.
* § 6 (Vorsitz durch das zuständige Regierungsmitglied) und § 7 zur Stimmenmehrheit (der Vorsitzende ist nicht stimmberechtigt): die
  Mehrheitsregel ist nicht als Lesart festgelegt; offen, ob „Stimmenmehrheit“ die anwesenden stimmberechtigten Mitglieder oder die
  abgegebenen Stimmen meint.
* § 8 (Vertreter nicht angeschlossener Vereine, Auskunftspersonen) und § 9 (Niederschrift; Einwendungen bis zur nächsten Sitzung, sonst gilt die Niederschrift als genehmigt (umschrieben, nicht als Fassung geführt)).
* § 10 ist aufgehoben (LGBl.Nr. 28/1973).
* @nicht-modelliert 20000432/p4/abs3: Festsetzung der Mitgliederzahl alle drei Jahre (Verfahren, kein Rechenwert).
* @nicht-modelliert 20000432/p4/abs4: Ersatzmitglieder und Vertretung (Personenfragen; § 3 sinngemäß).
* @nicht-modelliert 20000432/p5/t1/satz1: Einberufung nach Bedarf durch den Vorsitzenden (Verfahren).
* @nicht-modelliert 20000432/p5/t1/satz5: Fußnote zur Fassung (LGBl.Nr. 53/1979, 8/1984), kein Satz der Norm.
* @nicht-modelliert 20000432/p5/t1/satz4: Verständigung des Ersatzmitglieds bei Verhinderung (Verfahren).
* @nicht-modelliert 20000432/p7/t1/satz2: Stimmenmehrheit; ob die anwesenden stimmberechtigten Mitglieder oder die abgegebenen Stimmen zählen, ist im Text nicht festgelegt (offen).
* @nicht-modelliert 20000432/p7/t1/satz3: Nichtstimmberechtigung des Vorsitzenden (Personenfrage).
-/

-- Modultabelle: §§ 4 Abs 2, 5, 7 des Sportbeirat-Statuts Vorarlberg | `sitze_grenzen`, `sitze_monoton`

namespace AustrianLawLean.VlbgSportbeirat.Statut

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Geltungsbeginn der Fassung von § 4 (und § 5) mit LGBl. 8/1984. -/
def beginn4 : Datum := ⟨1984, 3, 8⟩

/-- Geltungsbeginn der Fassung von § 7 (ursprünglich seit 1968). -/
def beginn7 : Datum := ⟨1968, 3, 30⟩

/-- Zahl der Sitze eines Dachverbandes nach § 4 Abs 2 bei `n` aktiven Mitgliedern (§ 4 Abs 1). Unter 1 000 regelt die Stufentabelle
keine Zahl: `none` (nicht geregelt; die Entsendung hängt an § 2 Abs 2 lit e). Die Stufen sind oben geschlossen: 1 000 bis 5 000 ein
Sitz, 5 001 bis 10 000 zwei, und so fort bis 30 000 (sechs Sitze); darüber je angefangene 10 000 ein weiterer. 
@key 20000432/p4/abs1/satz1 @key 20000432/p4/abs1/satz2 @key 20000432/p4/abs2 -/
def sitze (n : Nat) : Option Nat :=
  if n < 1000 then none
  else if n ≤ 30000 then some ((n + 4999) / 5000)
  else some (6 + (n - 30000 + 9999) / 10000)

/-- Sitze nach § 4 Abs 2 mit Geltungsbeginn; davor `none`. -/
def sitzeAm (stichtag : Datum) (n : Nat) : Option Nat :=
  seit beginn4 stichtag (sitze n) |>.bind id

/-- Beispiel: Grenzen beidseitig. 999 ist nicht geregelt, 1 000 und 5 000 ergeben einen Sitz, 5 001 zwei, 30 000 sechs, 30 001 und
40 000 sieben, 40 001 acht. -/
example : sitze 999 = none ∧ sitze 1000 = some 1 ∧ sitze 5000 = some 1 ∧ sitze 5001 = some 2 ∧ sitze 30000 = some 6 ∧
    sitze 30001 = some 7 ∧ sitze 40000 = some 7 ∧ sitze 40001 = some 8 := by decide +kernel

/-- Beispiel: vor dem 8. März 1984 gibt es für die Sitzzahl keine Antwort. -/
example : sitzeAm ⟨1984, 3, 7⟩ 5001 = none ∧ sitzeAm ⟨2026, 12, 31⟩ 5001 = some 2 := by decide +kernel

/-- Jede Mitgliederzahl ab 1 000 ergibt mindestens einen Sitz (`sitze_grenzen`): die Stufen beginnen bei 1 000. -/
theorem sitze_grenzen (n : Nat) (hn : 1000 ≤ n) : ∃ k, sitze n = some k ∧ 1 ≤ k := by
  unfold sitze
  simp only [show ¬ n < 1000 by omega, ↓reduceIte]
  split
  · exact ⟨_, rfl, by omega⟩
  · exact ⟨_, rfl, by omega⟩

/-- Die Sitzzahl nimmt mit der Mitgliederzahl nie ab: aus `sitze n = some a`, `sitze m = some b` und `n ≤ m` folgt `a ≤ b`. -/
theorem sitze_monoton (n m a b : Nat) (hn : sitze n = some a) (hm : sitze m = some b) (h : n ≤ m) : a ≤ b := by
  unfold sitze at hn hm
  by_cases h1 : n < 1000 <;> by_cases h2 : n ≤ 30000 <;> by_cases h3 : m < 1000 <;> by_cases h4 : m ≤ 30000 <;>
    simp only [h1, h2, h3, h4, ↓reduceIte, Option.some.injEq, reduceCtorEq] at hn hm <;> omega

/-- Beschlussfähigkeit nach § 7: die Einladung ist ordnungsgemäß (Wertung, Eingabe) und mindestens die Hälfte der Mitglieder ist
anwesend. Mehr Anwesende als Mitglieder sind unmöglich: `offen`. 
@key 20000432/p7/t1/satz1 -/
def beschlussfaehig (einladungOrdnungsgemaess : Wertung) (anwesend mitglieder : Nat) : Wertung :=
  Wertung.und einladungOrdnungsgemaess (pruefeZahl anwesend mitglieder (mindestensHaelfte anwesend mitglieder))

/-- Beschlussfähigkeit mit Geltungsbeginn (§ 7 seit 1968); davor `none`. -/
def beschlussfaehigAm (stichtag : Datum) (einladungOrdnungsgemaess : Wertung) (anwesend mitglieder : Nat) : Option Wertung :=
  seit beginn7 stichtag (beschlussfaehig einladungOrdnungsgemaess anwesend mitglieder)

/-- Einberufung auf Verlangen (§ 5): „ein Viertel der Mitglieder“ (Lesart: `mitglieder ≤ 4 · verlangende`). Mehr Verlangende als
Mitglieder sind unmöglich: `offen`. 
@key 20000432/p5/t1/satz2 -/
def einberufungVerlangt (stichtag : Datum) (verlangende mitglieder : Nat) : Option Wertung :=
  seit beginn4 stichtag (pruefeZahl verlangende mitglieder (mindestensEinTeil 4 verlangende mitglieder))

/-- Zustellung der Einladung „mindestens acht Tage vor der Sitzung“ (§ 5): Rückwärtsfrist nach `GemeindeOrdnung.Sitzungsfristen`
(`Fristfunktion.rueckwaertsBehoerde` über `vorDemTagRueckwaerts`). 
@key 20000432/p5/t1/satz3 -/
def einladungRechtzeitig (stichtag : Datum) (sitzung zustellung : Datum) : Option Wertung :=
  seit beginn4 stichtag (vorDemTagRueckwaerts sitzung zustellung 8)

/-- Beispiel: 10 Mitglieder des Beirats, 2 Verlangende genügen nicht (ein Viertel von 10 ist 2,5); 3 genügen. -/
example : einberufungVerlangt ⟨2026, 12, 31⟩ 3 10 = some .ja ∧ einberufungVerlangt ⟨2026, 12, 31⟩ 2 10 = some .nein := by
  decide +kernel

/-- Beispiel: 10 Mitglieder, 6 anwesend sind beschlussfähig, 4 nicht; ist die Einladung nicht ordnungsgemäß, ist es nie
beschlussfähig. -/
example : beschlussfaehig .ja 6 10 = .ja ∧ beschlussfaehig .ja 4 10 = .nein ∧ beschlussfaehig .nein 10 10 = .nein := by
  decide +kernel

/-- Beispiel: die Zustellung am Freitag, dem 8. Jänner 2027, ist für die Sitzung am Montag, dem 18. Jänner 2027, rechtzeitig; ab
dem Montag danach nicht mehr. -/
example : einladungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 8⟩ = some .ja ∧
    einladungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 1, 18⟩ ⟨2027, 1, 11⟩ = some .nein := by decide +kernel

end AustrianLawLean.VlbgSportbeirat.Statut
