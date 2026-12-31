import AustrianLawLean.BaeckAG.Arbeitszeit
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.FeiertagsruheG.Feiertage
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# BäckAG: Zuschläge, Pausen, Lehrlinge, Ausgleichsruhen, Feiertage, Urlaubstag, Ausnahmen, Strafen (§§ 4, 6, 8, 8a, 8c, 10 bis 17, 20, 22b)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bäckereiarbeiter/innengesetz 1996 (Gesetzesnummer `10009018`), Stand 29. Dezember 2026, abgerufen am
30. Dezember 2026. Dokumentnummern: § 1 (`NOR40044454`), § 4 (`NOR12112072`), § 6 (`NOR12112074`), § 8 (`NOR40044457`), § 8a (`NOR40034244`),
§ 8c (`NOR40034246`), § 10 (`NOR12112078`), § 11 (`NOR12112079`), § 12 (`NOR12112080`), § 13 (`NOR12112081`),
§ 14 (`NOR40213433`), § 14a (`NOR40213434`), § 15 (`NOR12112083`), § 16 (`NOR12112084`), § 17 (`NOR12112085`),
§ 19 (`NOR12112087`), § 20 (`NOR40034253`), § 22b (`NOR40213435`). In Kraft: § 8 seit 1. 7. 2003; §§ 8a, 8c und 20 seit 1. 8. 2002; §§ 14, 14a und
22b seit 22. 3. 2019; die übrigen seit 1. 7. 1996.

Zeiten sind Minuten, Geld sind Cent.

Zitate (Wortlaut der Fassung):
* **§ 4 Abs 2:** „Der Überstundenzuschlag beträgt mindestens 50 vH des auf die Normalarbeitsstunde entfallenden Lohnes.“
* **§ 6 Abs 1:** „Die Arbeitszeit ist durch eine Ruhepause von einer halben Stunde zu unterbrechen. Eine Viertelstunde dieser Ruhepause ist in die Arbeitszeit einzurechnen.“
* **§ 12 Abs 1 Satz 2:** „Die Ersatzruhe ist im Ausmaß der während der wöchentlichen Ruhezeit geleisteten Arbeit zu gewähren, die innerhalb von 36 Stunden vor dem Arbeitsbeginn in der nächsten Arbeitswoche erbracht wurde.“
* **§ 13:** „Die Arbeit an Sonntagen ist mit einem Sonntagszuschlag zu entlohnen.“
* **§ 14 Abs 1 Satz 1:** „eine ununterbrochene Ruhezeit von mindestens 24 Stunden, die frühestens um 0 Uhr und spätestens um 6 Uhr des Feiertages beginnen muß“
* **§ 14a Abs 1:** „Der Arbeitnehmer hat den Zeitpunkt spätestens drei Monate im Vorhinein schriftlich bekannt zu geben.“
* **§ 20:** „mit Geldstrafen von 20 Euro bis 1 090 Euro, im Wiederholungsfalle von 145 Euro bis 2 180 Euro zu bestrafen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

@nicht-modelliert 10009018/p1/abs1: Abgrenzung der Backwaren-Erzeugungsbetriebe; vorausgesetzt.
@nicht-modelliert 10009018/p1/abs2: Ausnahme der Gastgewerbebetriebe; vorausgesetzt.
@nicht-modelliert 10009018/p1/abs3: Ausnahme für Konditoren und Haushalte; vorausgesetzt.
@nicht-modelliert 10009018/p8a/abs1: im Modul `Arbeitszeit` (`nachtNach8a`).
@nicht-modelliert 10009018/p8a/abs2: im Modul `Arbeitszeit` (`istNachtarbeitnehmer`).
@nicht-modelliert 10009018/p8a/abs3: Begriff, der auf Art VII des Nachtschwerarbeitsgesetzes und Verordnungen verweist.
@nicht-modelliert 10009018/p12/abs2: Beschäftigungsverbot während der Ersatzruhe, ohne Rechenregel.
@nicht-modelliert 10009018/p14/abs4: Anrechnung auf die wöchentliche Ruhe nur, soweit sie zusammenfallen.
@nicht-modelliert 10009018/p14/abs1/satz2: Beschäftigungsverbot mit Verweis auf § 17; die Ausnahmen stehen dort.
@nicht-modelliert 10009018/p16/abs3: der Durchschnitt nennt keine Bezugseinheit (Tag, Woche, Stunde).
@nicht-modelliert 10009018/p17/abs1: Liste der erlaubten Arbeiten (Katalog).
@nicht-modelliert 10009018/p17/abs3/z1: Befugnis (kann) des Landeshauptmanns an kalendermäßig bestimmten Tagen; wer Landespatron ist, steht im Landesrecht.
@nicht-modelliert 10009018/p17/abs4: nur die unbedingt erforderliche Zahl an Arbeitnehmern, Wertung ohne Maß.
@nicht-modelliert 10009018/p19/abs1: Pflicht, Arbeitsstunden aufzuzeichnen; ohne Rechenregel.
@nicht-modelliert 10009018/p22b/abs1: Unwirksamkeit kollektivvertraglicher Karfreitagsregeln, ohne Rechenregel.

## Rechtsprechung

Abfragen in den Rechtssätzen (30. 12. 2026): „BäckAG“ 36 Treffer (VwGH, zum größten Teil zum BäckAG 1955) und 5 (Justiz);
„Bäckereiarbeiter/innengesetz“ 0. Von den gelesenen (10 der 36 und die 5) entscheidet keiner eine der Lesarten unten. OGH 17. 10. 2006, 4 Ob 170/06p (RS0121499):
»Die Manipulation an bereits vollendetem Backgut, insbesondere daher die Auslieferung, ist keine Tätigkeit bei dessen«
‚Erzeugung‘.
Das betrifft den Geltungsbereich (§ 1), der hier als Eingabe vorausgesetzt ist.

## Geltungsbeginn

Die datierten Funktionen geben vor dem Tag, an dem die gelesene Fassung gilt, `none` oder `nichtModelliert`: § 8 vor dem 1. 7. 2003,
§§ 8a, 8c und 20 vor dem 1. 8. 2002, §§ 14 und 14a vor dem 22. 3. 2019. Die übrigen Bestimmungen gelten seit 1. 7. 1996.
Funktionen ohne Datumsangabe gelten nur für Sachverhalte ab diesen Tagen. Frühere Fassungen wurden nicht gelesen.

## Nicht modelliert

* § 1 (Geltungsbereich; Jugendliche nach § 1 Abs 4: §§ 3, 4, 7, 9 bis 12, 14, 16, 17 und 19 gelten für sie nicht, das ist
  nur dort als Eingabe geführt, wo die Funktion eine Rechtsfolge gibt), § 5 (Nachtzuschlag, siehe `Arbeitszeit`).
* § 7, § 8d, § 9 (siehe `Arbeitszeit`), § 14 Abs 4 (Anrechnung auf die wöchentliche Ruhe).
* § 16 Abs 3 (Durchschnitt der letzten 13 Wochen bei leistungsbezogenem Entgelt): der Text nennt nicht, je Tag, Woche oder Stunde.
* § 17 Abs 1 Z 1 bis 6 (Liste der erlaubten Arbeiten), Abs 3 Z 1 und Abs 4; § 18, § 19 Abs 1, § 21, § 22, § 22a, § 23.
* Verschulden, außerordentliche Milderung und Verjährung bei den Strafen (VStG).
* Frühjahr 2020: Die Fristen des § 8a Abs 5 und des § 14a sind Fristen des Arbeitsrechts, keine Verfahrensfristen; die
  Unterbrechungen der COVID-19-Gesetze sind auf sie nicht angewandt.

## Befunde

* **Die Strafbestimmung nennt die Zuschläge nicht (`strafbarNachP20`):** §§ 4, 5, 13 und 16 fehlen in der Aufzählung des § 20.
  Andere Strafbestimmungen, etwa die zur Unterentlohnung in § 29 LSD-BG, sind hier nicht modelliert.
* **Ersatzruhe gebührt nur für Arbeit in den letzten 36 Stunden vor dem nächsten Arbeitsbeginn (`ersatzruheMin`):** Arbeit, die
  weiter zurückliegt, zählt nicht.
* **Der eigene Urlaubstag verlangt drei Monate Vorlauf (`urlaubstagAngekuendigt`):** Der Tag genau drei Monate vorher ist noch
  rechtzeitig. Fällt er auf einen Sonn- oder Feiertag, ist die Zeit dazwischen `offen`. Die Regel rechnet wie § 7a ARG
  (`urlaubstag_wie_arg`).
-/
-- Modultabelle: §§ 4, 6, 8, 8a, 8c, 10 bis 17, 20, 22b BäckAG | `ersatzruheMin`, `urlaubstagAngekuendigt`, `strafeP20`, `zusatzruhe_eq`

namespace AustrianLawLean.BaeckAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zuschläge (§§ 4, 13) und Entgelt (§ 16) -/

/-- § 4: Jede Überstunde ist mit einem Zuschlag von mindestens 50 vH des Normalstundenlohns zu entlohnen. Geprüft ohne Runden:
    `120 × Zuschlag ≥ Stundenlohn × Überstunden-Minuten`. Für Jugendliche gilt § 4 nicht (`none`, § 1 Abs 4).
    @key 10009018/p4 -/
def ueberstundenZuschlagGenuegt (jugendlich : Bool) (stundenlohnCent ueberMin zuschlagCent : Nat) : Option Bool :=
  if jugendlich then none else some (decide (stundenlohnCent * ueberMin ≤ 120 * zuschlagCent))

example : ueberstundenZuschlagGenuegt false 1500 60 750 = some true := by decide
example : ueberstundenZuschlagGenuegt false 1500 60 749 = some false := by decide
example : ueberstundenZuschlagGenuegt true 1500 60 0 = none := by decide

/-- § 13: Sonntagsarbeit: Zuschlag von 100 vH je geleisteter Stunde, bezogen auf den Normallohn an Werktagen.
    @key 10009018/p13 -/
def sonntagszuschlagGenuegt (stundenlohnCent sonntagMin zuschlagCent : Nat) : Bool :=
  decide (stundenlohnCent * sonntagMin ≤ 60 * zuschlagCent)

example : sonntagszuschlagGenuegt 1500 120 3000 = true := by decide
example : sonntagszuschlagGenuegt 1500 120 2999 = false := by decide

/-- § 16 Abs 1, 2 und 4: Entgelt für einen Feiertag oder die Ersatzruhe: das ausgefallene Entgelt. Wer während der Feiertagsruhe arbeitet,
    bekommt zusätzlich das Entgelt für die Arbeit, außer es ist Zeitausgleich nach § 14 Abs 6 vereinbart. `none` für Jugendliche (§ 1 Abs 4)
    und für Feiertage, die auf einen Sonntag fallen (dann gelten §§ 9 bis 13, § 14 Abs 7).
    @key 10009018/p16/abs1
    @key 10009018/p16/abs2
    @key 10009018/p16/abs4 -/
def feiertagsEntgelt (jugendlich feiertagAmSonntag : Bool) (ausgefallenCent arbeitsCent : Nat) (gearbeitet zeitausgleich : Bool) : Option Nat :=
  if jugendlich || feiertagAmSonntag then none
  else some (ausgefallenCent + if gearbeitet && !zeitausgleich then arbeitsCent else 0)

example : feiertagsEntgelt false false 10000 8000 false false = some 10000 := by decide
example : feiertagsEntgelt false false 10000 8000 true false = some 18000 := by decide
example : feiertagsEntgelt false false 10000 8000 true true = some 10000 := by decide
example : feiertagsEntgelt true false 10000 8000 true false = none := by decide
example : feiertagsEntgelt false true 10000 8000 true false = none := by decide

/-- § 14 Abs 6: Ein für die Normalarbeitszeit an Feiertagen vereinbarter Zeitausgleich muss mindestens einen Kalendertag oder 36
    Stunden umfassen. `none` für Jugendliche.
    @key 10009018/p14/abs6 -/
def zeitausgleichGenuegt (jugendlich ganzerKalendertag : Bool) (minuten : Nat) : Option Bool :=
  if jugendlich then none else some (ganzerKalendertag || decide (2160 ≤ minuten))

example : zeitausgleichGenuegt false false 2159 = some false := by decide
example : zeitausgleichGenuegt false false 2160 = some true := by decide
example : zeitausgleichGenuegt false true 1440 = some true := by decide
example : zeitausgleichGenuegt true true 2160 = none := by decide

/-! ## Ruhepause (§ 6) -/

/-- Das Ergebnis der Pausenprüfung. -/
inductive Pause where
  /-- Eine Unterbrechung von mindestens 30 Minuten. -/
  | eingehalten
  /-- Zusammen mindestens 30 Minuten aus mehreren Unterbrechungen: der Text verlangt „eine Ruhepause“, die Lesart ist offen. -/
  | offen
  /-- Zu wenig. -/
  | nichtEingehalten
  deriving DecidableEq, Repr

/-- § 6: Die Arbeitszeit ist durch eine Ruhepause von einer halben Stunde zu unterbrechen; Unterbrechungen unter 15 Minuten gelten nicht
    als Ruhepausen (Abs 2). `unterbrechungen` sind die Dauern in Minuten der Unterbrechungen, die nicht arbeitsbedingt sind
    (arbeitsbedingte gelten nach Abs 2 nicht als Ruhepausen und gehören nicht in die Liste).
    @key 10009018/p6/abs1/satz1
    @key 10009018/p6/abs2 -/
def ruhepause (unterbrechungen : List Nat) : Pause :=
  let echte := unterbrechungen.filter (fun m => decide (15 ≤ m))
  if echte.any (fun m => decide (30 ≤ m)) then .eingehalten
  else if 30 ≤ echte.sum then .offen
  else .nichtEingehalten

example : ruhepause [30] = .eingehalten := by decide
example : ruhepause [29] = .nichtEingehalten := by decide
example : ruhepause [15, 15] = .offen := by decide
example : ruhepause [14, 14, 14] = .nichtEingehalten := by decide
example : ruhepause [15, 14] = .nichtEingehalten := by decide

/-- § 6 Abs 1 Satz 2: Von der Ruhepause werden 15 Minuten in die Arbeitszeit eingerechnet, auch wenn sie länger dauert. `none` für eine
    Unterbrechung unter 15 Minuten, die keine Ruhepause ist (Abs 2).
    @key 10009018/p6/abs1/satz2 -/
def bezahltePausenMin (pauseMin : Nat) : Option Nat := if pauseMin < 15 then none else some 15

example : bezahltePausenMin 30 = some 15 := by decide
example : bezahltePausenMin 60 = some 15 := by decide
example : bezahltePausenMin 14 = none := by decide

/-- Kurze Unterbrechungen unter 15 Minuten ändern das Ergebnis nie. -/
theorem kurze_unterbrechung_egal (m : Nat) (hm : m < 15) (l : List Nat) : ruhepause (m :: l) = ruhepause l := by
  have h : decide (15 ≤ m) = false := decide_eq_false (by omega)
  simp [ruhepause, h]

example : ruhepause (10 :: [15, 15]) = ruhepause [15, 15] := kurze_unterbrechung_egal 10 (by decide) _

/-! ## Lehrlinge (§ 8) -/

/-- Was § 8 zum Arbeitsbeginn eines jugendlichen Bäckerlehrlings sagt. -/
inductive Fruehbeginn where
  /-- § 8 lässt den Beginn zu. -/
  | zulaessig
  /-- § 8 lässt ihn nicht zu. -/
  | unzulaessig
  /-- § 8 betrifft diesen Fall nicht (Beginn ab 6 Uhr, keine jugendlichen Bäckerlehrlinge). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 8: Jugendliche Lehrlinge im Lehrberuf Bäcker, die das 15. Lebensjahr vollendet haben, dürfen ab 4 Uhr mit Ausbildungsarbeiten
    beschäftigt werden; regelmäßig vor 6 Uhr nur mit Untersuchung vor Aufnahme und danach jährlich. `beginnMin` sind Minuten ab
    Mitternacht. Vor 4 Uhr und vor dem vollendeten 15. Lebensjahr erlaubt § 8 nichts. `none` vor dem 1. 7. 2003.
    @key 10009018/p8 -/
def lehrlingFruehbeginn (geburt tag : Datum) (jugendlicherBaeckerlehrling dientAusbildung regelmaessig untersucht : Bool)
    (beginnMin : Nat) : Option Fruehbeginn :=
  if !Datum.le ⟨2003, 7, 1⟩ tag then none
  else if !jugendlicherBaeckerlehrling || 360 ≤ beginnMin then some .nichtGeregelt
  else if beginnMin < 240 || !Datum.vollendetAmAnfang geburt tag 15 || !dientAusbildung || (regelmaessig && !untersucht) then
    some .unzulaessig
  else some .zulaessig

example : lehrlingFruehbeginn ⟨2011, 12, 30⟩ ⟨2026, 12, 29⟩ true true false false 240 = some .unzulaessig := by decide
example : lehrlingFruehbeginn ⟨2011, 12, 30⟩ ⟨2026, 12, 30⟩ true true false false 240 = some .zulaessig := by decide
example : lehrlingFruehbeginn ⟨2010, 1, 1⟩ ⟨2026, 12, 29⟩ true true false false 239 = some .unzulaessig := by decide
example : lehrlingFruehbeginn ⟨2010, 1, 1⟩ ⟨2026, 12, 29⟩ true true true false 300 = some .unzulaessig := by decide
example : lehrlingFruehbeginn ⟨2010, 1, 1⟩ ⟨2026, 12, 29⟩ true true true true 300 = some .zulaessig := by decide
example : lehrlingFruehbeginn ⟨2010, 1, 1⟩ ⟨2026, 12, 29⟩ true false false false 300 = some .unzulaessig := by decide
example : lehrlingFruehbeginn ⟨2010, 1, 1⟩ ⟨2026, 12, 29⟩ true true false false 360 = some .nichtGeregelt := by decide
example : lehrlingFruehbeginn ⟨2010, 1, 1⟩ ⟨2003, 6, 30⟩ true true false false 300 = none := by decide

/-! ## Nachtschwerarbeit und Versetzung (§§ 8a, 8c) -/

/-- § 8a Abs 4 Satz 2: Die zusätzliche Ruhe: Summe der Überschreitungen der acht Stunden an Nachtarbeitstagen abzüglich der Summe der
    Unterschreitungen (nie negativ). `tage` sind die Tagesarbeitszeiten in Minuten an Nachtarbeitstagen im Durchrechnungszeitraum.
    @key 10009018/p8a/abs4/satz2 -/
def zusatzruheMin (tage : List Nat) : Nat := (tage.map (· - 480)).sum - (tage.map (480 - ·)).sum

example : zusatzruheMin [600, 600] = 240 := by decide
example : zusatzruheMin [600, 360] = 0 := by decide
example : zusatzruheMin [600, 420] = 60 := by decide

/-- Hilfssatz: Überschreitungen minus Unterschreitungen ist die Gesamtdauer minus acht Stunden je Nacht. -/
theorem summe_bilanz (tage : List Nat) :
    (tage.map (· - 480)).sum + 480 * tage.length = tage.sum + (tage.map (480 - ·)).sum := by
  induction tage with
  | nil => rfl
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

/-- Die zusätzliche Ruhe ist genau, um wie viel die Gesamtdauer acht Stunden je Nachtarbeitstag übersteigt. Wie sich die Stunden auf die
    Nächte verteilen, ist gleich. -/
theorem zusatzruhe_eq (tage : List Nat) : zusatzruheMin tage = tage.sum - 480 * tage.length := by
  have h := summe_bilanz tage
  unfold zusatzruheMin
  omega

example : zusatzruheMin [600, 420, 540] = [600, 420, 540].sum - 480 * 3 := zusatzruhe_eq _

/-- § 8a Abs 4 Satz 1: Für Nachtschwerarbeiter/innen darf die durchschnittliche Arbeitszeit an Nachtarbeitstagen (26 Wochen) acht Stunden
    nur übersteigen, wenn eine Norm der kollektiven Rechtsgestaltung es zulässt. `none` vor dem 1. 8. 2002.
    @key 10009018/p8a/abs4/satz1 -/
def nachtschwerDurchschnittZulaessig (stichtag : Datum) (kollektivLaesstZu : Bool) (tage : List Nat) : Option Bool :=
  if !Datum.le ⟨2002, 8, 1⟩ stichtag then none
  else some (kollektivLaesstZu || decide (tage.sum ≤ 480 * tage.length))

example : nachtschwerDurchschnittZulaessig ⟨2026, 12, 29⟩ false [480, 480] = some true := by decide
example : nachtschwerDurchschnittZulaessig ⟨2026, 12, 29⟩ false [480, 481] = some false := by decide
example : nachtschwerDurchschnittZulaessig ⟨2026, 12, 29⟩ true [600] = some true := by decide
example : nachtschwerDurchschnittZulaessig ⟨2002, 7, 31⟩ true [480] = none := by decide

/-- § 8a Abs 5 Satz 2: Jede zusätzliche Ruhezeit hat mindestens zwölf Stunden (720 Minuten) zu betragen; sie müssen zusammen die
    Summe aus Abs 4 decken.
    @key 10009018/p8a/abs5/satz2 -/
def zusatzruhenDecken (anspruchMin : Nat) (ruhenMin : List Nat) : Bool :=
  (ruhenMin.all fun r => decide (720 ≤ r)) && decide (anspruchMin ≤ ruhenMin.sum)

example : zusatzruhenDecken 720 [720] = true := by decide
example : zusatzruhenDecken 240 [240] = false := by decide
example : zusatzruhenDecken 1440 [720] = false := by decide

/-- § 8a Abs 5 Satz 1: ohne Schichtarbeit sind die Ruhen bis zum Ablauf von vier Kalenderwochen nach Ende des Zeitraums zu gewähren.
    Zwei Lesarten: 28 Tage ab dem Ende, oder vier volle Kalenderwochen (bis zum Sonntag der vierten Woche nach der Woche des Endes).
    Dazwischen `offen`; fällt ein Ende auf einen freien Tag, ist es bis zum nächsten Werktag `offen`. Bei Schichtarbeit (Ende des
    nächsten Schichtturnusses) ist die Frist eine Eingabe und hier `none`.
    @key 10009018/p8a/abs5/satz1 -/
def zusatzruheFrist (schichtarbeit : Bool) (zeitraumEnde gewaehrt : Datum) : Option Wertung :=
  if schichtarbeit then none
  else
    let tage := Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage zeitraumEnde 28) gewaehrt
    let wochen := Fristende.rechtzeitigMitOderOhneVerschiebung
      (Datum.plusTage zeitraumEnde (6 - Datum.wochentag zeitraumEnde + 28)) gewaehrt
    some (if tage == .ja then .ja else if wochen == .nein then .nein else .offen)

/-- Ende Dienstag, 3. 11. 2026: 28 Tage sind der 1. 12.; vier volle Kalenderwochen reichen bis Sonntag, 6. 12. -/
example : zusatzruheFrist false ⟨2026, 11, 3⟩ ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
example : zusatzruheFrist false ⟨2026, 11, 3⟩ ⟨2026, 12, 2⟩ = some .offen := by decide +kernel
example : zusatzruheFrist false ⟨2026, 11, 3⟩ ⟨2026, 12, 9⟩ = some .nein := by decide +kernel
example : zusatzruheFrist true ⟨2026, 11, 3⟩ ⟨2026, 12, 1⟩ = none := by decide

/-- § 8c: Anspruch auf Versetzung auf einen Tagesarbeitsplatz bei nachgewiesener Gesundheitsgefährdung (Z 1) oder unbedingt notwendigen
    Betreuungspflichten gegenüber Kindern bis zu zwölf Jahren (Z 2), jeweils entsprechend den betrieblichen Möglichkeiten. „Bis zu zwölf
    Jahren“ (Lesart): vor dem 12. Geburtstag ja, ab dem 13. nein, dazwischen `offen`. Beide
    Angaben zugleich widersprechen sich: `offen`.
    @key 10009018/p8c -/
def versetzung (nachtarbeitnehmerin : Bool) (gesundheitGefaehrdet betreuungNotwendig moeglich : Wertung)
    (kindUnter12 kindAb13 : Bool) : Wertung :=
  if !nachtarbeitnehmerin then .nein
  else
    let kind : Wertung := if kindUnter12 && kindAb13 then .offen else if kindUnter12 then .ja else if kindAb13 then .nein else .offen
    Wertung.und (Wertung.oder gesundheitGefaehrdet (Wertung.und betreuungNotwendig kind)) moeglich

example : versetzung true .ja .nein .ja false false = .ja := by decide
example : versetzung true .nein .ja .ja true false = .ja := by decide
example : versetzung true .nein .ja .ja false false = .offen := by decide
example : versetzung true .nein .ja .ja false true = .nein := by decide
example : versetzung true .nein .ja .ja true true = .offen := by decide
example : versetzung false .ja .ja .ja true false = .nein := by decide

/-! ## Wochenruhe, Schichtruhe, Ersatzruhe (§§ 10 bis 12) -/

/-- § 10: Wer während der Wochenendruhe arbeitet, hat Anspruch auf 36 Stunden Wochenruhe, die einen ganzen Wochentag einschließt.
    `beginn` und `ende` sind Minuten ab Montag 0:00; der eingeschlossene Tag `tag` (0 bis 6) wird genannt. `none` für Jugendliche.
    @key 10009018/p10 -/
def wochenruheErfuellt (jugendlich : Bool) (beginn ende tag : Nat) : Option Bool :=
  if jugendlich then none
  else some (decide (2160 ≤ ende - beginn) && decide (beginn ≤ tag * 1440) && decide ((tag + 1) * 1440 ≤ ende))

example : wochenruheErfuellt false 720 2880 1 = some true := by decide
example : wochenruheErfuellt false 721 2880 1 = some false := by decide
example : wochenruheErfuellt false 1440 3599 1 = some false := by decide
example : wochenruheErfuellt false 1440 3600 1 = some true := by decide
example : wochenruheErfuellt true 0 4000 1 = none := by decide

/-- § 11: Bei Schichtarbeit kann durch Betriebsvereinbarung (ohne Betriebsrat: schriftliche Vereinbarung) die wöchentliche Ruhe bis auf
    24 Stunden gekürzt werden, wenn in vier Wochen durchschnittlich 36 Stunden gesichert sind; nur Ruhezeiten von mindestens 24 Stunden
    zählen. `ruhen` sind die vier wöchentlichen Ruhezeiten in Minuten. `none` ohne Vereinbarung (dann gelten §§ 9 und 10) und für
    Jugendliche.
    @key 10009018/p11/abs1
    @key 10009018/p11/abs2 -/
def schichtruheZulaessig (jugendlich vereinbart : Bool) (ruhen : List Nat) : Option Bool :=
  if jugendlich || !vereinbart then none
  else some ((ruhen.length == 4) && (ruhen.all fun r => decide (1440 ≤ r)) && decide (4 * 2160 ≤ ruhen.sum))

example : schichtruheZulaessig false true [1440, 2880, 1440, 2880] = some true := by decide
example : schichtruheZulaessig false true [1440, 2880, 1440, 2879] = some false := by decide
example : schichtruheZulaessig false true [1439, 4000, 2000, 2000] = some false := by decide
example : schichtruheZulaessig false true [4000, 4000, 4000] = some false := by decide
example : schichtruheZulaessig false false [2160, 2160, 2160, 2160] = none := by decide
example : schichtruheZulaessig true true [2160, 2160, 2160, 2160] = none := by decide

/-- Ein Arbeitsintervall während der wöchentlichen Ruhezeit: Beginn und Ende in Minuten **vor** dem Arbeitsbeginn der nächsten Woche
    (`von` ist der frühere, also größere Wert). -/
structure Einsatz where
  /-- Minuten vor dem nächsten Arbeitsbeginn, an denen der Einsatz beginnt. -/
  von : Nat
  /-- Minuten vor dem nächsten Arbeitsbeginn, an denen er endet. -/
  bis : Nat
  deriving DecidableEq, Repr

/-- Der Teil eines Einsatzes, der in die letzten 36 Stunden (2160 Minuten) fällt. -/
def Einsatz.imFenster (e : Einsatz) : Nat := min e.von 2160 - e.bis

/-- § 12 Abs 1: Ersatzruhe im Ausmaß der während der wöchentlichen Ruhezeit geleisteten Arbeit, die innerhalb von 36 Stunden vor dem
    Arbeitsbeginn der nächsten Woche erbracht wurde. Die Einsätze liegen in der Ruhezeit und überschneiden sich nicht (Annahme). `none`
    für Jugendliche (§ 1 Abs 4).
    @key 10009018/p12/abs1 -/
def ersatzruheMin (jugendlich : Bool) (einsaetze : List Einsatz) : Option Nat :=
  if jugendlich then none else some (einsaetze.map Einsatz.imFenster).sum

example : ersatzruheMin false [⟨600, 300⟩] = some 300 := by decide
example : ersatzruheMin false [⟨2400, 2000⟩] = some 160 := by decide
example : ersatzruheMin false [⟨2600, 2160⟩] = some 0 := by decide
example : ersatzruheMin false [⟨2600, 2160⟩, ⟨100, 0⟩] = some 100 := by decide
example : ersatzruheMin true [⟨600, 300⟩] = none := by decide

/-- Arbeit, die mehr als 36 Stunden vor dem nächsten Arbeitsbeginn endet, gibt nie Ersatzruhe. -/
theorem alter_einsatz_zaehlt_nicht (j : Bool) (e : Einsatz) (h : 2160 ≤ e.bis) (l : List Einsatz) :
    ersatzruheMin j (e :: l) = ersatzruheMin j l := by
  have h0 : e.imFenster = 0 := by unfold Einsatz.imFenster; omega
  simp [ersatzruheMin, h0]

example : ersatzruheMin false (⟨3000, 2500⟩ :: [⟨100, 0⟩]) = ersatzruheMin false [⟨100, 0⟩] :=
  alter_einsatz_zaehlt_nicht false ⟨3000, 2500⟩ (by decide) _

/-- § 12 Abs 2 und 3: Die Ersatzruhe liegt unmittelbar vor dem Beginn der folgenden wöchentlichen Ruhezeit, soweit nicht vor Antritt der
    Arbeit anderes vereinbart wurde. `none`: anderes vereinbart (die Lage folgt der Vereinbarung) oder Jugendliche.
    @key 10009018/p12/abs3 -/
def ersatzruheLage (jugendlich andersVereinbart : Bool) (ersatzruheEnde naechsteRuheBeginn : Nat) : Option Bool :=
  if jugendlich || andersVereinbart then none else some (decide (ersatzruheEnde = naechsteRuheBeginn))

example : ersatzruheLage false false 5000 5000 = some true := by decide
example : ersatzruheLage false false 4999 5000 = some false := by decide
example : ersatzruheLage false true 1 5000 = none := by decide
example : ersatzruheLage true false 5000 5000 = none := by decide

/-! ## Feiertagsruhe (§ 14) -/

/-- § 14 Abs 2: die 13 Feiertage sind dieselben wie in § 7 Abs 2 ARG; Karfreitag gehört nicht dazu. `none` vor dem 22. 3. 2019.
    @key 10009018/p14/abs2 -/
def istFeiertag (d : Datum) : Option Bool :=
  if !Datum.le ⟨2019, 3, 22⟩ d then none else some (ARG.Feiertage.istFeiertag d)

example : istFeiertag ⟨2027, 1, 6⟩ = some true := by decide
example : istFeiertag ⟨2027, 3, 26⟩ = some false := by decide
example : istFeiertag ⟨2027, 3, 29⟩ = some true := by decide
example : istFeiertag ⟨2027, 12, 24⟩ = some false := by decide
example : istFeiertag ⟨2019, 1, 1⟩ = none := by decide

/-- § 14 Abs 1: mindestens 24 Stunden Ruhe, die zwischen 0 und 6 Uhr des Feiertags beginnt. `beginn` und `ende` sind Minuten ab
    0:00 des Feiertags, negativ für den Vortag. Beginnt die Ruhe schon vor 0 Uhr und reicht bis zum Ende des Feiertags, ist es `offen`
    (der Text nennt als frühesten Beginn 0 Uhr). Für mehrschichtige Arbeit gilt Abs 5.
    @key 10009018/p14/abs1/satz1 -/
def feiertagsruhe (jugendlich : Bool) (beginn ende : Int) : Option Wertung :=
  if jugendlich then none
  else some (
    if 360 < beginn || ende - beginn < 1440 then .nein
    else if 0 ≤ beginn then .ja
    else if 1440 ≤ ende then .offen
    else .nein)

example : feiertagsruhe false 0 1440 = some .ja := by decide
example : feiertagsruhe false 360 1800 = some .ja := by decide
example : feiertagsruhe false 361 1801 = some .nein := by decide
example : feiertagsruhe false 0 1439 = some .nein := by decide
example : feiertagsruhe false (-120) 1440 = some .offen := by decide
example : feiertagsruhe false (-120) 1400 = some .nein := by decide
example : feiertagsruhe true 0 1440 = none := by decide

/-- § 14 Abs 5: bei mehrschichtiger Arbeit beginnt die Feiertagsruhe spätestens mit dem Ende der Nachtschicht zum Feiertag und endet
    frühestens mit dem Beginn der Nachtschicht zum nächsten Werktag, oder ab 12 Uhr, wenn das vereinbart ist. Ist die Ruhe dabei kürzer
    als die 24 Stunden des Abs 1, ist es `offen` (ob Abs 5 diese Dauer verdrängt, sagt der Text nicht). `none` für Jugendliche.
    @key 10009018/p14/abs5 -/
def schichtFeiertagsruhe (jugendlich : Bool) (beginn ende schichtendeZumFeiertag schichtbeginnZumWerktag : Int)
    (bisZwoelfVereinbart : Bool) : Option Wertung :=
  if jugendlich then none
  else some (
    if decide (beginn ≤ schichtendeZumFeiertag) && decide ((if bisZwoelfVereinbart then 720 else schichtbeginnZumWerktag) ≤ ende) then
      (if 1440 ≤ ende - beginn then .ja else .offen)
    else .nein)

example : schichtFeiertagsruhe false (-120) 1320 360 1320 false = some .ja := by decide
example : schichtFeiertagsruhe false 361 1320 360 1320 false = some .nein := by decide
example : schichtFeiertagsruhe false 360 1319 360 1320 false = some .nein := by decide
example : schichtFeiertagsruhe false 360 720 360 1320 true = some .offen := by decide
example : schichtFeiertagsruhe true 360 1320 360 1320 false = none := by decide

/-- § 14 Abs 7: Fällt ein Feiertag auf einen Sonntag, sind §§ 9 bis 13 anzuwenden statt der Feiertagsregeln. `none` für Tage, die kein
    Feiertag sind (dazu sagt Abs 7 nichts), und vor dem 22. 3. 2019.
    @key 10009018/p14/abs7 -/
def sonntagsregelnGelten (d : Datum) : Option Bool :=
  if !Datum.le ⟨2019, 3, 22⟩ d || !ARG.Feiertage.istFeiertag d then none else some (ARG.Feiertage.istSonntag d)

/-- 1. November 2026 (Allerheiligen) ist ein Sonntag. -/
example : sonntagsregelnGelten ⟨2026, 11, 1⟩ = some true := by decide
example : sonntagsregelnGelten ⟨2027, 11, 1⟩ = some false := by decide
example : sonntagsregelnGelten ⟨2026, 11, 8⟩ = none := by decide

/-! ## Der persönliche Feiertag (§§ 14a, 22b) -/

/-- § 14a Abs 1 Satz 2 und § 22b Abs 2: War der Zeitpunkt rechtzeitig bekannt gegeben? Der Wortlaut („spätestens drei Monate im
    Vorhinein schriftlich“) ist derselbe wie in § 7a Abs 1 ARG, deshalb rechnet die Funktion mit
    `FeiertagsruheG.Feiertage.bekanntgabe`: Derselbe Monatstag drei Monate vor dem Urlaubstag ist der letzte zulässige Tag;
    fällt er auf einen Sonn- oder Feiertag, ist die Zeit dazwischen `offen`. In den drei Monaten ab 22. 3. 2019 genügten zwei Wochen
    (§ 22b Abs 2, Zählung: ab 15 Tagen ja, 14 offen); liegt der Urlaubstag nach dem 22. 6. 2019, ist diese Erleichterung `offen`,
    weil der Text nicht sagt, ob die drei Monate für die Wahl oder für den gewählten Tag gelten. Annahme im Übergang: Die
    Bekanntgabe war „frühestmöglich“ (§ 22b Abs 2), das prüft die Funktion nicht. `none` für eine Bekanntgabe vor dem 22. 3. 2019
    und für einen Urlaubstag vor diesem Tag.
    @key 10009018/p14a/abs1/satz2
    @key 10009018/p22b/abs2 -/
def urlaubstagAngekuendigt (schriftlich : Bool) (bekanntgabe urlaubstag : Datum) : Option Wertung :=
  if !Datum.le ⟨2019, 3, 22⟩ bekanntgabe then none
  else (FeiertagsruheG.Feiertage.bekanntgabe urlaubstag schriftlich bekanntgabe).map fun regel =>
    if schriftlich && Datum.le bekanntgabe ⟨2019, 6, 22⟩ then
      (if bekanntgabe.toTag + 15 ≤ urlaubstag.toTag then
         (if Datum.le urlaubstag ⟨2019, 6, 22⟩ then .ja else Wertung.oder regel .offen)
       else if bekanntgabe.toTag + 14 = urlaubstag.toTag then Wertung.oder regel .offen else regel)
    else regel

example : urlaubstagAngekuendigt true ⟨2019, 4, 1⟩ ⟨2019, 6, 22⟩ = some .ja ∧
    urlaubstagAngekuendigt true ⟨2019, 4, 1⟩ ⟨2019, 6, 23⟩ = some .offen := by decide +kernel

/-- Nach dem Übergang (Bekanntgabe nach dem 22. 6. 2019) antwortet die Bäckerei-Regel wie § 7a ARG. -/
theorem urlaubstag_wie_arg (s : Bool) (a u : Datum) (h : Datum.le ⟨2019, 3, 22⟩ a = true)
    (h2 : Datum.le a ⟨2019, 6, 22⟩ = false) :
    urlaubstagAngekuendigt s a u = FeiertagsruheG.Feiertage.bekanntgabe u s a := by
  unfold urlaubstagAngekuendigt
  simp [h, h2]

/-- Urlaubstag 10. 3. 2027 (Mittwoch): der letzte zulässige Tag ist der 10. 12. 2026 (Donnerstag), am 11. 12. ist es zu spät. -/
example : urlaubstagAngekuendigt true ⟨2026, 12, 9⟩ ⟨2027, 3, 10⟩ = some .ja := by decide +kernel
example : urlaubstagAngekuendigt true ⟨2026, 12, 10⟩ ⟨2027, 3, 10⟩ = some .ja := by decide +kernel
example : urlaubstagAngekuendigt true ⟨2026, 12, 11⟩ ⟨2027, 3, 10⟩ = some .nein := by decide +kernel
/-- Der letzte Tag, drei Monate vor Montag, 15. 3. 2027, ist der 15. 12. 2026 (Dienstag). -/
example : urlaubstagAngekuendigt true ⟨2026, 12, 16⟩ ⟨2027, 3, 15⟩ = some .nein := by decide +kernel
/-- 8. 3. 2027: drei Monate vorher ist der 8. 12. 2026, ein Feiertag: am Feiertag selbst offen. -/
example : urlaubstagAngekuendigt true ⟨2026, 12, 8⟩ ⟨2027, 3, 8⟩ = some .offen := by decide +kernel
/-- 2019, Übergang: zwei Wochen genügen. -/
example : urlaubstagAngekuendigt true ⟨2019, 4, 1⟩ ⟨2019, 4, 16⟩ = some .ja := by decide +kernel
example : urlaubstagAngekuendigt true ⟨2019, 4, 1⟩ ⟨2019, 4, 15⟩ = some .offen := by decide +kernel
example : urlaubstagAngekuendigt true ⟨2019, 4, 1⟩ ⟨2019, 4, 14⟩ = some .nein := by decide +kernel
/-- Urlaubstag nach dem 22. 6. 2019, Bekanntgabe knapp vorher: offen. -/
example : urlaubstagAngekuendigt true ⟨2019, 6, 20⟩ ⟨2019, 7, 10⟩ = some .offen := by decide +kernel
example : urlaubstagAngekuendigt false ⟨2026, 12, 9⟩ ⟨2027, 3, 10⟩ = some .nein := by decide +kernel
example : urlaubstagAngekuendigt true ⟨2019, 3, 21⟩ ⟨2019, 9, 1⟩ = none := by decide +kernel

/-- Was aus dem eigenen Urlaubstag wird. -/
inductive Urlaubstag where
  /-- Urlaub wie bekannt gegeben. -/
  | urlaub
  /-- Auf Ersuchen gearbeitet: Anspruch auf den Urlaubstag bleibt, dazu Urlaubsentgelt und Arbeitsentgelt; das Recht ist verbraucht. -/
  | gearbeitetDoppeltesEntgelt
  /-- Trotz Ersuchen nicht gearbeitet: Urlaub (§ 14a Abs 2 gibt nur das Recht, auf Ersuchen zu arbeiten). -/
  | urlaubTrotzErsuchen
  /-- Gearbeitet ohne Ersuchen des Arbeitgebers: dazu sagt § 14a nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 14a Abs 2: Auf Ersuchen des Arbeitgebers steht es frei, den bekannt gegebenen Urlaubstag nicht anzutreten, also doch zu arbeiten.
    @key 10009018/p14a/abs2 -/
def urlaubstagVerlauf (ersuchen gearbeitet : Bool) : Urlaubstag :=
  if ersuchen then (if gearbeitet then .gearbeitetDoppeltesEntgelt else .urlaubTrotzErsuchen)
  else if gearbeitet then .nichtGeregelt else .urlaub

example : urlaubstagVerlauf true true = .gearbeitetDoppeltesEntgelt := by decide
example : urlaubstagVerlauf true false = .urlaubTrotzErsuchen := by decide
example : urlaubstagVerlauf false false = .urlaub := by decide
example : urlaubstagVerlauf false true = .nichtGeregelt := by decide

/-- § 14a Abs 1 Satz 1: einmal je Urlaubsjahr, aus dem zustehenden Urlaub.
    @key 10009018/p14a/abs1/satz1 -/
def nochMoeglich (stichtag : Datum) (genutztImUrlaubsjahr : Nat) (urlaubOffen : Bool) : Option Bool :=
  if !Datum.le ⟨2019, 3, 22⟩ stichtag then none else some (genutztImUrlaubsjahr == 0 && urlaubOffen)

example : nochMoeglich ⟨2027, 1, 1⟩ 0 true = some true := by decide
example : nochMoeglich ⟨2027, 1, 1⟩ 1 true = some false := by decide

/-! ## Religiöse Pflichten (§ 15) -/

/-- § 15 Abs 2: Wurde der Anspruch rechtzeitig geltend gemacht? Bei der Vereinbarung, spätestens aber zwei Tage vor dem Einsatz; bei
    späterer Vereinbarung sofort (Lesart: spätestens am Tag der Vereinbarung). Fällt der zweite Tag vor dem Einsatz auf einen freien Tag, ist es
    zwischen dem vorangehenden Werktag (der Samstag bleibt) und diesem Tag `offen`. `offen` auch für Vereinbarungen vor dem Jahr 2000.
    @key 10009018/p15/abs2 -/
def freizeitRechtzeitig (vereinbart geltend einsatz : Datum) : Wertung :=
  if vereinbart.jahr < 2000 then .offen
  else if vereinbart.toTag + 2 ≤ einsatz.toTag then
    (if Datum.le geltend vereinbart then .ja
     else (Fristende.Fristfunktion.rueckwaerts.ende (Fristende.argKalender .offen) (einsatz.toTag - 2)).rechtzeitig geltend.toTag)
  else Wertung.ofBool (Datum.le geltend vereinbart)

example : freizeitRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 8⟩ ⟨2027, 1, 10⟩ = .ja := by decide +kernel
example : freizeitRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 9⟩ ⟨2027, 1, 10⟩ = .nein := by decide +kernel
example : freizeitRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 1, 9⟩ ⟨2027, 1, 10⟩ = .ja := by decide +kernel
example : freizeitRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ = .nein := by decide +kernel
/-- Schon vor der späten Vereinbarung geltend gemacht: rechtzeitig. -/
example : freizeitRechtzeitig ⟨2027, 1, 9⟩ ⟨2027, 1, 8⟩ ⟨2027, 1, 10⟩ = .ja := by decide +kernel
/-- Einsatz Dienstag, 12. 1. 2027: zwei Tage vorher ist Sonntag. -/
example : freizeitRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 9⟩ ⟨2027, 1, 12⟩ = .ja := by decide +kernel
example : freizeitRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 10⟩ ⟨2027, 1, 12⟩ = .offen := by decide +kernel
example : freizeitRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ ⟨2027, 1, 12⟩ = .nein := by decide +kernel
example : freizeitRechtzeitig ⟨1999, 1, 4⟩ ⟨1999, 1, 4⟩ ⟨1999, 1, 10⟩ = .offen := by decide

/-- § 15 Abs 1: Anspruch auf die notwendige Freizeit, wenn die Pflichten nicht außerhalb der Arbeitszeit erfüllbar sind und die
    Freistellung mit den Erfordernissen des Betriebs vereinbar ist.
    @key 10009018/p15/abs1 -/
def freizeitAnspruch (rechtzeitig : Wertung) (waehrendRuheBeschaeftigt ausserhalbNichtMoeglich : Bool) (vereinbar : Wertung) : Wertung :=
  if waehrendRuheBeschaeftigt && ausserhalbNichtMoeglich then Wertung.und rechtzeitig vereinbar else .nein

example : freizeitAnspruch .ja true true .ja = .ja := by decide
example : freizeitAnspruch .ja true true .offen = .offen := by decide
example : freizeitAnspruch .offen true true .ja = .offen := by decide
example : freizeitAnspruch .nein true true .ja = .nein := by decide

/-! ## Grenzen der Ausnahmen (§ 17 Abs 2 und 3) -/

/-- § 17 Abs 2 Z 1: aus den Gründen des § 3 Abs 2 oder für Bau- und Maschinenarbeiten höchstens fünfmal im Kalenderjahr an Wochenenden und
    zweimal an Feiertagen. `bisher` zählt die schon genutzten Male dieses Jahres. `ja` heißt nur: die Grenze hindert nicht.
    @key 10009018/p17/abs2/satz1
    @key 10009018/p17/abs2/z1 -/
def ausnahmeAnlassMoeglich (jugendlich grundVorliegt feiertag : Bool) (bisher : Nat) : Option Bool :=
  if jugendlich then none else some (grundVorliegt && decide (bisher < if feiertag then 2 else 5))

example : ausnahmeAnlassMoeglich false true false 4 = some true := by decide
example : ausnahmeAnlassMoeglich false true false 5 = some false := by decide
example : ausnahmeAnlassMoeglich false true true 1 = some true := by decide
example : ausnahmeAnlassMoeglich false true true 2 = some false := by decide
example : ausnahmeAnlassMoeglich false false true 0 = some false := by decide

/-- § 17 Abs 2 Z 2: aus Anlass von Messen höchstens zweimal im Kalenderjahr an Wochenenden, nur örtlich und für die Dauer.
    @key 10009018/p17/abs2/z2 -/
def messeAusnahmeMoeglich (jugendlich imOrtUndWaehrendDerMesse : Bool) (bisher : Nat) : Option Bool :=
  if jugendlich then none else some (imOrtUndWaehrendDerMesse && decide (bisher < 2))

example : messeAusnahmeMoeglich false true 1 = some true := by decide
example : messeAusnahmeMoeglich false true 2 = some false := by decide

/-- § 17 Abs 3 Z 2: Ausnahmen des Landeshauptmanns für eine Gemeinde höchstens an 15 Tagen im Kalenderjahr.
    @key 10009018/p17/abs3/satz1
    @key 10009018/p17/abs3/z2 -/
def gemeindeAusnahmeTageZulaessig (bisherTage neueTage : Nat) : Bool := decide (bisherTage + neueTage ≤ 15)

example : gemeindeAusnahmeTageZulaessig 14 1 = true := by decide
example : gemeindeAusnahmeTageZulaessig 14 2 = false := by decide

/-! ## Aufzeichnung der Ruhepausen (§ 19 Abs 2) -/

/-- § 19 Abs 2: Ruhepausen müssen nicht aufgezeichnet werden, wenn durch Betriebsvereinbarung Beginn und Ende festgelegt oder innerhalb
    eines Zeitraums überlassen sind (Z 1), keine längeren Pausen als das Mindestmaß vorgesehen sind (Z 2) und davon nicht abgewichen
    wird (Z 3). `none` für Jugendliche.
    @key 10009018/p19/abs2 -/
def pausenAufzeichnungEntfaellt (jugendlich betriebsvereinbarung zeitFestgelegtOderUeberlassen laengerePausenVorgesehen abgewichen : Bool) :
    Option Bool :=
  if jugendlich then none
  else some (betriebsvereinbarung && zeitFestgelegtOderUeberlassen && !laengerePausenVorgesehen && !abgewichen)

example : pausenAufzeichnungEntfaellt false true true false false = some true := by decide
example : pausenAufzeichnungEntfaellt false true true true false = some false := by decide
example : pausenAufzeichnungEntfaellt false false true false false = some false := by decide
example : pausenAufzeichnungEntfaellt true true true false false = none := by decide

/-! ## Strafen (§ 20) -/

/-- Die Bestimmungen, die Übertretungen haben können. -/
inductive Vorschrift where
  | p2 | p3 | p4 | p5 | p6 | p7 | p8 | p8aAbs4oder5 | p8bAbs1 | p9bis12 | p13 | p14 | p14a | p15Abs1 | p16 | p17 | p19
  deriving DecidableEq, Repr

/-- § 20: die genannten Bestimmungen. `p9bis12` steht für §§ 9 bis 12.
    @key 10009018/p20 -/
def strafbarNachP20 : Vorschrift → Bool
  | .p4 | .p5 | .p13 | .p14a | .p16 => false
  | .p2 | .p3 | .p6 | .p7 | .p8 | .p8aAbs4oder5 | .p8bAbs1 | .p9bis12 | .p14 | .p15Abs1 | .p17 | .p19 => true

/-- Die Zuschläge (§§ 4, 5, 13) sind nach § 20 nicht strafbewehrt. -/
example : strafbarNachP20 .p4 = false ∧ strafbarNachP20 .p5 = false ∧ strafbarNachP20 .p13 = false := by decide
example : strafbarNachP20 .p3 = true := by decide

/-- § 1 Abs 4: Bestimmungen, die auf Jugendliche nicht anzuwenden sind (von §§ 9 bis 12, 14, 17, 19, 3, 4, 7 und 16; § 2 nur in Abs 5,
    daher hier nicht genannt).
    @key 10009018/p1/abs4 -/
def giltNichtFuerJugendliche : Vorschrift → Bool
  | .p3 | .p4 | .p7 | .p9bis12 | .p14 | .p16 | .p17 | .p19 => true
  | _ => false

example : giltNichtFuerJugendliche .p3 = true ∧ giltNichtFuerJugendliche .p6 = false := by decide

/-- Das Ergebnis des § 20. -/
inductive Strafe where
  /-- Geldstrafe in Euro. -/
  | rahmen (min max : Nat)
  /-- Die Bestimmung ist in § 20 nicht genannt. -/
  | nichtInP20
  /-- Die Bestimmung gilt für Jugendliche nicht (§ 1 Abs 4). -/
  | nichtFuerJugendliche
  /-- Nach anderen Vorschriften strenger bedroht. -/
  | strengereVorschrift
  /-- Vor dem 1. 8. 2002: andere Fassung. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 20: der Strafrahmen gegen Arbeitgeber/innen und deren Bevollmächtigte.
    @key 10009018/p20 -/
def strafeP20 (tattag : Datum) (v : Vorschrift) (jugendlich wiederholung strengerBedroht : Bool) : Strafe :=
  if !Datum.le ⟨2002, 8, 1⟩ tattag then .nichtModelliert
  else if !strafbarNachP20 v then .nichtInP20
  else if jugendlich && giltNichtFuerJugendliche v then .nichtFuerJugendliche
  else if strengerBedroht then .strengereVorschrift
  else if wiederholung then .rahmen 145 2180 else .rahmen 20 1090

example : strafeP20 ⟨2026, 12, 29⟩ .p3 false false false = .rahmen 20 1090 := by decide
example : strafeP20 ⟨2026, 12, 29⟩ .p9bis12 false true false = .rahmen 145 2180 := by decide
example : strafeP20 ⟨2026, 12, 29⟩ .p13 false false false = .nichtInP20 := by decide
example : strafeP20 ⟨2026, 12, 29⟩ .p6 false false true = .strengereVorschrift := by decide
example : strafeP20 ⟨2002, 7, 31⟩ .p3 false false false = .nichtModelliert := by decide
example : strafeP20 ⟨2026, 12, 29⟩ .p3 true false false = .nichtFuerJugendliche := by decide
example : strafeP20 ⟨2026, 12, 29⟩ .p6 true false false = .rahmen 20 1090 := by decide

/-- Für eine nicht genannte Bestimmung gibt es nie einen Strafrahmen aus § 20. -/
theorem nichtgenannt_keine_strafe (t : Datum) (v : Vorschrift) (j w s : Bool) (h : strafbarNachP20 v = false) (a b : Nat) :
    strafeP20 t v j w s ≠ .rahmen a b := by
  unfold strafeP20
  split
  · exact fun e => by cases e
  · simp [h]

example : strafeP20 ⟨2026, 1, 1⟩ .p16 false false false ≠ .rahmen 20 1090 := nichtgenannt_keine_strafe _ _ _ _ _ rfl _ _

end AustrianLawLean.BaeckAG
