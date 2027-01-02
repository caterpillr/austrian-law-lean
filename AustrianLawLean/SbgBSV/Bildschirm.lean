import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburger Bedienstetenschutzverordnung 2021: Bildschirmarbeit (§ 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Bedienstetenschutzverordnung 2021, Gesetzesnummer `20001319`, § 12 (`LSB40024921`),
seit 1. Mai 2021. Die RIS-Tabelle nennt für § 12 keine andere Fassung. Abruf am 1. Jänner 2027, gerechnet für den Stand am
2. Jänner 2027.

Zitate (Wortlaut der Fassung):
* § 12 Z 1: „regelmäßig mehr als drei Stunden ihrer Tagesarbeitszeit mit Bildschirmarbeit beschäftigt sind“
* § 12 Z 2, Satz 2 und 3: „eine Pause von zehn Minuten zu folgen“; „Für die letzte Dienststunde des Tages gebührt keine Pause.“
* § 12 Z 2 Abs 1 Z 1: „Als regelmäßige Abstände für diese Untersuchungen gelten drei Jahre.“

Annahmen und Lesarten:
* **Verordnung zu einem Landesgesetz**: § 12 nennt die Bundesverordnung BS-V und verweist auf „§ 44 BSG“. Nach der
  Eingangsformel der Verordnung ist „BSG“ das Bediensteten-Schutzgesetz des Landes Salzburg, LGBl. Nr. 103/2000 (RIS-Gesetzesnummer
  20000082). Dieses Gesetz ist nicht gelesen; seine Regeln über Bedienstete können die Ergebnisse dieses Moduls ändern.
* **Schwelle (Z 1)**: Sie entscheidet, ob ein nicht unwesentlicher Teil der Arbeit Bildschirmarbeit ist. Nur dann gilt die Ersatzregel
  der Z 2. `regelmaessig` ist eine Wertung (`Wertung`), die das Gesetz nicht näher bestimmt. Die Tagesminuten sind eine Tatsache
  (Eingabe). Liegen sie bei höchstens drei Stunden, steht ‚nein‘ fest, auch wenn die Regelmäßigkeit offen wäre.
* **Pause oder Wechsel (Z 2)**: Nach dem Text ist die Bildschirmarbeit so einzuteilen, dass sie durch andere dienstliche
  Tätigkeiten unterbrochen wird. Eine Pause von zehn Minuten folgt auf jede volle Stunde nur, „wenn aus dienstlichen Gründen
  keine Möglichkeit für einen solchen [Wechsel] besteht“. Das ist die Eingabe `wechselMoeglich`: ist ein Wechsel möglich,
  entfällt die Pause (0 Minuten). ‚Volle Stunde‘ ist als volle Stunde der Bildschirmarbeit gelesen (Lesart).
  ‚Letzte Dienststunde des Tages‘ ist die Stunde, die am Tagesende liegt; ist sie eine Bildschirmstunde, entfällt ihre Pause.
* **Untersuchungsabstand (Z 2 Abs 1 Z 1)**: gerechnet wird ein Abstand von drei Jahren ab der letzten Untersuchung. Der Text sagt
  nicht, von wann der Abstand läuft; das ist eine Lesart. Die Regel gilt für die Augenuntersuchungen nach Z 2 Abs 1 Z 1.

Rechtsprechung: RIS-Abfrage am 2. Jänner 2027 nach ‚Bildschirmarbeit‘ (VwGH, Rechtssätze): 0 Treffer.

## Geltungsbeginn

§ 12 gilt seit 1. Mai 2021 in dieser Fassung. `pausenMinutenAm` gibt vor diesem Tag `none`; `untersuchungFaelligAm` prüft kein
Datum vor diesem Tag.

## Befunde

* **Die Schwelle von drei Stunden steuert den ganzen Abschnitt** (`nichtUnwesentlich_unter_schwelle`): Bei höchstens drei Stunden
  Bildschirmarbeit am Tag ist die Antwort ‚nein‘, unabhängig von der Regelmäßigkeit.
* **Die Pause ist nur der Ersatz für fehlende Wechselmöglichkeit** (`pausenMinuten_wechsel_moeglich`): Ist ein Wechsel möglich,
  verlangt der Text keine zehn Minuten; bei fehlendem Wechsel gilt die letzte Stunde des Tages nicht (`pause_letzte_stunde`).

## Nicht modelliert

* § 12 Z 2 Satz 1 und § 12 Satz 1 (Geltungsklausel, Verweis auf die BS-V) und Satz 4 (Pausen zählen zur Arbeitszeit): keine Zahl
  und keine Frist, die hier gerechnet wird.
* § 12 Z 2 Abs 1 Z 2 und Z 3, Abs 2 bis 4 (Sehhilfen, Wahl des Facharztes, Kosten, Information und Anhörung): keine Zahl, keine Frist.
* Das Salzburger Bediensteten-Schutzgesetz 2000 (20000082), auf das die Verordnung gestützt ist: nicht gelesen.
* Die Landes-Bedienstetenschutzkommissions-Verordnung (20000140), nach dem Titel eine andere Verordnung: nicht gelesen.
-/

namespace AustrianLawLean.SbgBSV.Bildschirm

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der gerechneten Fassung (LSB40024921, seit 1. Mai 2021). -/
def fassungBeginn : Datum := ⟨2021, 5, 1⟩

/-- § 12 Z 1: Bildschirmarbeit „regelmäßig mehr als drei Stunden“ der Tagesarbeitszeit ist ein nicht unwesentlicher Teil der
normalen Arbeit; nur dann gilt die Ersatzregel der Z 2. Liegen die Minuten bei höchstens 180, steht `nein` fest (Tatsache vor
Wertung); sonst entscheidet die Wertung `regelmaessig`, die das Gesetz nicht bestimmt.

@key p12/z1 -/
def nichtUnwesentlich (tagesMinuten : Nat) (regelmaessig : Wertung) : Wertung :=
  if 180 < tagesMinuten then regelmaessig else .nein

/-- § 12 Z 2, Sätze 2 und 3: auf jede volle Stunde Bildschirmarbeit folgen zehn Minuten Pause, wenn kein Tätigkeitswechsel möglich
ist (`wechselMoeglich = false`); die letzte Dienststunde des Tages hat keine Pause. Ergebnis in Minuten. Lesart: siehe Dateikopf.

@key p12/t1/satz2-3

@nicht-modelliert p12/z2, p12/t1/satz1, p12/t1/satz4, p12/abs2, p12/abs3, p12/abs4: Geltungsklausel, Einrechnung der Pausen in die Arbeitszeit, Sehhilfen, Wahl des Facharztes, Kosten und Information; keine Zahl und keine Frist -/
def pausenMinuten (vollStunden : Nat) (letzteStundeBildschirm : Bool) (wechselMoeglich : Bool) : Nat :=
  if wechselMoeglich then 0 else 10 * (if letzteStundeBildschirm then vollStunden - 1 else vollStunden)

/-- Pausen am `stichtag`: vor dem Beginn der Fassung `none`. -/
def pausenMinutenAm (stichtag : Datum) (vollStunden : Nat) (letzteStundeBildschirm : Bool) (wechselMoeglich : Bool) : Option Nat :=
  if Datum.lt stichtag fassungBeginn then none else some (pausenMinuten vollStunden letzteStundeBildschirm wechselMoeglich)

/-- § 12 Z 2 Abs 1 Z 1: Untersuchung der Augen in Abständen von drei Jahren, gezählt ab der letzten Untersuchung (Lesart).
Fällig, wenn `heute` nicht vor dem Tag liegt, der drei Jahre nach `letzte` kommt (Monatsende klemmt, siehe `Datum.plusJahre`).

@key p12/abs1/z1/satz2 -/
def untersuchungFaelligAm (letzte heute : Datum) : Bool :=
  Datum.le (letzte.plusJahre 3) heute

/-! ## Beispiele und Sätze -/

/-- Beispiel: 180 Minuten (genau drei Stunden) sind nicht mehr als drei Stunden; die Antwort steht fest auf `nein`. -/
example : nichtUnwesentlich 180 .ja = .nein := rfl

/-- Beispiel: 181 Minuten und eine bejahte Regelmäßigkeit ergeben `ja`. -/
example : nichtUnwesentlich 181 .ja = .ja := rfl

/-- Beispiel: 181 Minuten mit offener Regelmäßigkeit bleiben offen. -/
example : nichtUnwesentlich 181 .offen = .offen := rfl

/-- Beispiel: zwei volle Stunden ohne Wechselmöglichkeit, letzte Stunde keine Bildschirmstunde: zwanzig Minuten Pause; mit drei Stunden:
dreißig. Ist ein Wechsel möglich, entfällt die Pause. -/
example : pausenMinuten 2 false false = 20 := rfl
example : pausenMinuten 3 false false = 30 := rfl
example : pausenMinuten 3 false true = 0 := rfl

/-- Beispiel: drei volle Stunden, und die letzte davon ist die Bildschirmstunde am Tagesende: nur zwanzig Minuten. -/
example : pausenMinuten 3 true false = 20 := rfl

/-- Beispiel: drei Jahre nach dem 31. Jänner 2024 ist der 31. Jänner 2027 fällig, der Tag davor nicht. -/
example : untersuchungFaelligAm ⟨2024, 1, 31⟩ ⟨2027, 1, 30⟩ = false := by decide
example : untersuchungFaelligAm ⟨2024, 1, 31⟩ ⟨2027, 1, 31⟩ = true := by decide

/-- Beispiel (Monatsende): drei Jahre nach dem 29. Februar 2024 ist der 28. Februar 2027 fällig (Klemmung). -/
example : untersuchungFaelligAm ⟨2024, 2, 29⟩ ⟨2027, 2, 27⟩ = false := by decide
example : untersuchungFaelligAm ⟨2024, 2, 29⟩ ⟨2027, 2, 28⟩ = true := by decide

/-- Beispiel: vor dem 1. Mai 2021 keine Antwort. -/
example : pausenMinutenAm ⟨2021, 4, 30⟩ 2 false false = none := by decide

/-- Ausgewiesen: die letzte Stunde des Tages verkürzt die Pause um genau eine Stunde (ohne Wechselmöglichkeit). -/
theorem pause_letzte_stunde (n : Nat) : pausenMinuten (n + 1) true false = pausenMinuten n false false := by
  simp [pausenMinuten]

/-- Ausgewiesen: ist ein Wechsel möglich, verlangt der Text keine Pausenminuten. -/
theorem pausenMinuten_wechsel_moeglich (n : Nat) (letzte : Bool) : pausenMinuten n letzte true = 0 := by
  simp [pausenMinuten]

/-- Satz: liegen die Tagesminuten bei höchstens 180, ist die Antwort unabhängig von der Regelmäßigkeit `nein`. -/
theorem nichtUnwesentlich_unter_schwelle (m : Nat) (w : Wertung) (h : m ≤ 180) :
    nichtUnwesentlich m w = .nein := by
  unfold nichtUnwesentlich
  simp [show ¬ (180 < m) from Nat.not_lt.mpr h]

end AustrianLawLean.SbgBSV.Bildschirm
