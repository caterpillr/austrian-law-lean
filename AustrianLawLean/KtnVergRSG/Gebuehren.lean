import AustrianLawLean.LandesVergabe.Gebuehren
import AustrianLawLean.KtnVergRSG.Nachpruefung

/-!
# Kärntner Vergaberechtsschutzgesetz 2018: Pauschalgebühr, Gebührenersatz, Mutwillensstrafe (§§ 11, 12, 21, 24)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000328, Gesamtfassung vom 25. Dezember 2026. Dokumentnummern: § 11
`LKT40012393`, § 12 `LKT40012394`, § 21 `LKT40012403`, § 24 `LKT40012406`; Übergang § 33 `LKT40012415`.

**§ 11 K-VergRG 2018** (Auszug): „Für Anträge gemäß den § 14 Abs. 1, § 22 Abs. 1 sowie Anträge gemäß § 25 Abs. 1 und 2 hat der
Antragsteller nach Maßgabe der folgenden Bestimmungen jeweils eine Pauschalgebühr zu entrichten“. Z 4: „Für Anträge gemäß § 22
Abs. 1 ist eine Gebühr in der Höhe von 50% der festgesetzten Gebühr zu entrichten.“ Z 5: für jeden weiteren Antrag
„eine Gebühr in der Höhe von 80 % der festgesetzten Gebühr“. Z 7: bei Zurückziehung „vor Durchführung der mündlichen
Verhandlung oder, wenn keine mündliche Verhandlung durchgeführt wird, vor Erlassung des Erkenntnisses oder Beschlusses“ ist
„lediglich eine Gebühr in der Höhe von 75 % der für den jeweiligen Antrag festgesetzten oder gemäß Z 5 reduzierten Gebühr zu
entrichten“. Z 8: „Die Gebührensätze bzw. Gebühren gemäß Z 1 und 2 sowie 4 bis 7 sind kaufmännisch auf ganze Euro zu runden.“

**§ 12 K-VergRG 2018** (Auszug): „Der vor dem Landesverwaltungsgericht wenn auch nur teilweise obsiegende Antragsteller hat
Anspruch auf Ersatz seiner gemäß § 11 entrichteten Gebühren durch den Auftraggeber.“

**§ 21 und § 24 Abs 3 K-VergRG 2018**: Höchstgrenze für Mutwillensstrafen „ein Prozent des geschätzten Auftragswertes,
höchstens jedoch 20.000,- Euro“.

## Geltungsbeginn

Das Gesetz gilt seit dem 18. Dezember 2018 (§ 33 Abs 1; `KtnVergRSG.Nachpruefung.inkraft`). Für ein früher eingeleitetes
Vergabeverfahren geben die Funktionen mit dem Parameter `eingeleitet` kein Ergebnis. Das ist eine vorsichtige Lesart: § 33 Abs 2
regelt nur anhängige Verfahren und bei beendeten Vergabeverfahren die Feststellung; für ein laufendes, noch nicht anhängiges
Vergabeverfahren sagt der Wortlaut nichts.

## Lesarten

* Die festgesetzten Gebührensätze sind ganze Euro (Z 8); gerechnet wird Stufe für Stufe mit kaufmännischer Rundung, erst
  Z 5, dann Z 7 (`rundung_stufenweise`).
* Z 7 nennt nur die nach Z 5 reduzierte Gebühr. Für den zurückgezogenen Antrag auf einstweilige Verfügung nimmt das Modell
  75 % der nach Z 4 halbierten Gebühr (sonst wäre die Gebühr nach der Zurückziehung höher als vorher).
* Z 5 gilt nur für Anträge nach § 14 Abs 1 und § 25 Abs 1 oder 2, nicht für die einstweilige Verfügung.
* Für Überführung, Erstreckung, Verfahrenshilfe und Unwirksamerklärung nennt § 11 keine Gebühr: ‚nicht geregelt‘.
* Für das Feststellungsverfahren nennt das Gesetz keine Höchstgrenze der Mutwillensstrafe: ‚nicht geregelt‘.
* Die Höchstgrenze nennt keinen höheren Betrag für Konzessionsverfahren (anders Salzburg, Burgenland, Steiermark und
  Vorarlberg mit 40.000 Euro).
* Die Übertragung der Rechtsprechung zum Ersatz wegen Klaglosstellung (Salzburg) ist eine **Analogie**
  (`LandesVergabe.Gebuehren`).

* Für das Feststellungsverfahren dürfte über die Verweisung auf das AVG die Höchstgrenze des § 35 AVG selbst gelten; das ist nicht
  modelliert.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (VwGH und Lvwg, Normtreffer ‚LVergRG Krnt 2018 §11‘ und ‚§12‘, dazu ‚LVergRG Krnt 2014 §12‘):
beim VwGH keine Rechtssätze; beim LVwG Kärnten 4, 5 und 10 Entscheidungen; sie wurden nur nach Stichworten (klaglos, zweckentsprechend, Prozentsätze) durchsucht, nicht gelesen. Zum Ersatz wegen Klaglosstellung
führt nur die Salzburger Rechtsprechung des VwGH weiter (`LandesVergabe.Gebuehren`).

EuGH 14. Juli 2022, C-274/21 und C-275/21 (EPIC Financial Consulting), Spruchpunkt 6: Art. 47 der Charta steht einer Regelung
entgegen, nach der bei einem Verfahren ohne vorherige Bekanntmachung »Pauschalgebühren in nicht absehbarer Höhe zu entrichten«
sind. Spruchpunkt 5 betrifft Ermittlungen zur Gebühr vor der Entscheidung über den Eilantrag. Die Kärntner Vergabe-Pauschalgebührenverordnung – K-VPV 2019 (§§ 1 und 2) staffelt nach Art
des Verfahrens und des Auftrags und nach dem Auftragswert im Vielfachen des Schwellenwerts; eine
Ersatzregel wie § 340 Abs 6 BVergG 2018 für unbekannte Angaben haben wir darin nicht gefunden. Ob die Höhe bei einem Verfahren
ohne Bekanntmachung vorhersehbar ist, ist damit zweifelhaft; entschieden haben wir das nicht.

## Befunde

* **Mutwillensstrafe bei Konzessionen (`ktn_deckel_ohne_unterscheidung`):** In Kärnten bleibt es bei 20.000 Euro.
* **Gerundet wird stufenweise (`rundung_stufenweise`):** Bei einem Satz von 7 Euro ergibt der zurückgezogene weitere Antrag
  5 Euro, die Rechnung in einem Schritt (60 %) ergäbe 4 Euro.

## Nicht modelliert

* Die Folge einer nicht entrichteten Gebühr für den Antrag (Zulässigkeit, Verbesserungsauftrag).
* Eine bewilligte Verfahrenshilfe (für Feststellungsanträge; § 8a VwGVG): ob sie von der Pauschalgebühr befreit, ist nicht modelliert;
  alle Beträge gelten ohne Verfahrenshilfe.
* Die Höhe der Gebührensätze (Verordnung der Landesregierung), die Entrichtungsart (Z 3) und die Objektivität der Staffelung.
* § 12 Abs 3 (Entscheidung binnen drei Wochen; ohne Rechtsfolge).
* Ob der Mutwille vorliegt (§ 35 AVG) und die Bemessung nach § 19 VStG.
-/

-- Modultabelle: §§ 11, 12, 21, 24 Abs 3 K-VergRG 2018: Pauschalgebühr mit Ermäßigungen und Index, Ersatz, Mutwillensstrafe | `ktn_deckel_ohne_unterscheidung`, `rundung_stufenweise`

namespace AustrianLawLean.KtnVergRSG.Gebuehren

open AustrianLawLean.Grundlagen
open AustrianLawLean.LandesVergabe.Gebuehren
open AustrianLawLean.LandesVergabe.Nachpruefung (abInkraft)

/-- § 11 Einleitungssatz: Für welche Anträge ist eine Pauschalgebühr zu entrichten? `none`: § 11 nennt den Antrag nicht. -/
def gebuehrenpflichtig : Antragsart → Option Bool
  | .nachpruefung => some true
  | .einstweiligeVerfuegung => some true
  | .feststellung => some true
  | _ => none

/-- Kaufmännisches Runden (Z 8) von `euro · prozent / 100` auf ganze Euro. -/
def runde (euro prozent : Nat) : Nat := (euro * prozent + 50) / 100

/-- § 11 Z 4, 5 und 7: die Gebühr in ganzen Euro. `satz` ist der festgesetzte Satz, `weiterer` sagt, dass derselbe
Antragsteller zum selben Vergabeverfahren schon einen Antrag nach § 14 Abs 1 oder § 25 Abs 1 oder 2 gestellt hat,
`vorDerVerhandlungZurueckgezogen` nennt die Zurückziehung nach Z 7. `none` für nicht genannte Antragsarten und für früher
eingeleitete Verfahren. -/
def gebuehr (eingeleitet : Datum) (art : Antragsart) (weiterer vorDerVerhandlungZurueckgezogen : Bool) (satz : Nat) :
    Option Nat :=
  let grund : Option Nat :=
    match art with
    | .einstweiligeVerfuegung => some (runde satz 50)
    | .nachpruefung | .feststellung => some (if weiterer then runde satz 80 else satz)
    | _ => none
  grund.bind fun g =>
    abInkraft Nachpruefung.inkraft eingeleitet (if vorDerVerhandlungZurueckgezogen then runde g 75 else g)

/-- Z 7 Satz 2: „Bereits entrichtete Mehrbeträge sind zurückzuerstatten.“ -/
def mehrbetrag (entrichtet geschuldet : Nat) : Nat := entrichtet - geschuldet

/-- § 11 Z 6: Ein Antrag nur zu einem Los unter dem Schwellenwert kostet die Gebühr des Unterschwellenbereichs. -/
def satzFuerAntrag (nurLosUnterSchwelle : Bool) (satzVerfahren satzUnterschwelle : Nat) : Nat :=
  if nurLosUnterSchwelle then satzUnterschwelle else satzVerfahren

/-- § 11 Z 2: der neue Satz nach der Veränderung des Verbraucherpreisindex (Indexzahlen in Zehnteln), kaufmännisch auf ganze
Euro gerundet (Z 8). `none` bei einer Indexzahl 0. -/
def indexSatz (satz indexAlt indexNeu : Nat) : Option Nat :=
  if indexAlt = 0 then none else some ((satz * indexNeu * 2 + indexAlt) / (indexAlt * 2))

/-- § 11 Z 2 letzter Satz: Die neuen Sätze gelten ab dem der Kundmachung folgenden Monatsersten. -/
def indexGueltigAb (kundmachung : Datum) : Datum :=
  if kundmachung.monat = 12 then ⟨kundmachung.jahr + 1, 1, 1⟩ else ⟨kundmachung.jahr, kundmachung.monat + 1, 1⟩

/-- § 12 Abs 1: Ersatz für den Nachprüfungs- oder Feststellungsantrag. -/
def ersatz (eingeleitet : Datum) (e : Erfolg) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (ersatzHauptAnalogie e)

/-- § 12 Abs 2: Ersatz für den Antrag auf einstweilige Verfügung. -/
def ersatzEV (eingeleitet : Datum) (l : EvLage) : Option Wertung.Wertung :=
  abInkraft Nachpruefung.inkraft eingeleitet (evErsatz false true l)

/-- § 21 und § 24 Abs 3: die Höchstgrenze der Mutwillensstrafe in Cent. -/
def mutwillenHoechst (eingeleitet : Datum) (art : Antragsart) (auftragswertCent : Nat) : Option Nat :=
  match art with
  | .nachpruefung | .einstweiligeVerfuegung =>
    abInkraft Nachpruefung.inkraft eingeleitet (mutwillenHoechstCent auftragswertCent 2000000)
  | _ => none

/-- § 21 nennt keinen höheren Betrag für Konzessionen, die Funktion kennt daher keine solche Unterscheidung: Bei 10 Millionen Euro
Auftragswert ist die Höchstgrenze 20.000 Euro, im Feststellungsverfahren ist nichts geregelt. -/
theorem ktn_deckel_ohne_unterscheidung :
    mutwillenHoechst ⟨2026, 1, 5⟩ .nachpruefung 1000000000 = some 2000000 ∧
    mutwillenHoechst ⟨2026, 1, 5⟩ .feststellung 1000000000 = none := by decide +kernel

/-- Stufenweise gerundet: erst 80 %, dann 75 %. -/
theorem rundung_stufenweise :
    gebuehr ⟨2026, 1, 5⟩ .nachpruefung true true 7 = some 5 ∧ runde 7 60 = 4 := by decide +kernel

/-- Die Zurückziehung macht die Gebühr nie höher; die ermäßigte Gebühr ist nie höher als der Satz. -/
theorem zurueckziehen_nie_teurer (g : Nat) : runde g 75 ≤ g ∧ runde g 80 ≤ g ∧ runde g 50 ≤ g := by
  unfold runde
  omega

/-- Am Beispiel eines Satzes von 3.000 Euro: Nachprüfung 3.000, einstweilige Verfügung 1.500, weiterer Antrag 2.400, nach
Zurückziehung 2.250 bzw. 1.125 bzw. 1.800; ein weiterer Antrag auf einstweilige Verfügung bleibt bei 1.500. -/
example :
    gebuehr ⟨2026, 1, 5⟩ .nachpruefung false false 3000 = some 3000 ∧
    gebuehr ⟨2026, 1, 5⟩ .einstweiligeVerfuegung false false 3000 = some 1500 ∧
    gebuehr ⟨2026, 1, 5⟩ .einstweiligeVerfuegung true false 3000 = some 1500 ∧
    gebuehr ⟨2026, 1, 5⟩ .feststellung true false 3000 = some 2400 ∧
    gebuehr ⟨2026, 1, 5⟩ .nachpruefung false true 3000 = some 2250 ∧
    gebuehr ⟨2026, 1, 5⟩ .einstweiligeVerfuegung false true 3000 = some 1125 ∧
    gebuehr ⟨2026, 1, 5⟩ .nachpruefung true true 3000 = some 1800 ∧
    gebuehr ⟨2026, 1, 5⟩ .verfahrenshilfe false false 3000 = none ∧
    mehrbetrag 3000 2250 = 750 := by decide +kernel

/-- Index 100,0 auf 103,5: 3.000 Euro werden 3.105 Euro; die Hälfte eines Euro rundet auf. Kundmachung am 15. Juli: ab 1.
August, Kundmachung im Dezember: ab 1. Jänner. -/
example : indexSatz 3000 1000 1035 = some 3105 ∧ indexSatz 100 1000 1005 = some 101 ∧ indexSatz 100 1000 1004 = some 100 ∧
    indexSatz 100 0 1000 = none ∧ indexGueltigAb ⟨2026, 7, 15⟩ = ⟨2026, 8, 1⟩ ∧ indexGueltigAb ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ :=
  by decide +kernel

/-- Gegenlesart zu Z 7 beim Eilantrag: 75 % des vollen Satzes wären mehr, als der Antrag überhaupt gekostet hat. -/
example : runde 3000 75 > runde 3000 50 ∧ gebuehr ⟨2026, 1, 5⟩ .einstweiligeVerfuegung false true 3000 = some 1125 := by decide +kernel

/-- Los unter dem Schwellenwert: Unterschwellensatz. -/
example : satzFuerAntrag true 6000 2000 = 2000 ∧ satzFuerAntrag false 6000 2000 = 6000 := by decide +kernel

/-- Geltungsbeginn: am 17. Dezember 2018 kein Ergebnis, am 18. Dezember ja; § 12 Abs 2 am Beispiel. -/
example :
    gebuehr ⟨2018, 12, 17⟩ .nachpruefung false false 100 = none ∧
    gebuehr ⟨2018, 12, 18⟩ .nachpruefung false false 100 = some 100 ∧
    ersatz ⟨2018, 12, 17⟩ ⟨true, false, .offen, .offen⟩ = none ∧
    ersatz ⟨2018, 12, 18⟩ ⟨true, false, .offen, .offen⟩ = some .ja ∧
    ersatz ⟨2026, 1, 5⟩ ⟨false, true, .offen, .offen⟩ = some .offen ∧
    ersatzEV ⟨2026, 1, 5⟩ ⟨.nicht, true, .nichtEntschieden, .ja, .ja, .nein, .ja⟩ = some .ja ∧
    gebuehrenpflichtig .ueberfuehrung = none ∧ gebuehrenpflichtig .einstweiligeVerfuegung = some true := by decide +kernel

end AustrianLawLean.KtnVergRSG.Gebuehren
