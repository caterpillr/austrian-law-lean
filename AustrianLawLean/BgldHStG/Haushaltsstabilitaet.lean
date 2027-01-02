import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Haushaltsstabilitätsgesetz (Burgenland, Gesetzesnummer 20001559)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländisches Haushaltsstabilitätsgesetz, Gesetzesnummer 20001559, Fassung, die am 2. Jänner 2027 gilt (abgerufen am
1. Jänner 2027). Dokumentnummern (`LBG…`) der zitierten Paragraphen: § 4 `LBG40029104`, § 7 `LBG40029107`, § 9 `LBG40029109`. Für
§ 3 und § 6 gibt es eine Fassung ab 1. Jänner 2028. Sie betrifft den Höchstbetrag der Gesamtausgaben und das
Nivellierungskonto; gelesen, nicht modelliert.

Modelliert sind § 4 Abs 1 (Saldo 1: Gleichgewicht ab 2026, Überschuss von mindestens 5 % ab 2027), § 4 Abs 2 (Saldo 3: ausgeglichen ab
2028) und § 7 (Schuldenhöchstgrenze von 600 Millionen Euro und ihr Unterschreiten ab 31. Dezember 2028). Tatsächliche Zahlen (Salden,
Schulden, Bezugsgrößen) sind Eingaben in Cent. Das Gesetz tritt nach § 9 am 1. Jänner 2026 in Kraft.

Fassung: Gesetzesnummer `20001559`: § 4 (`LBG40029104`), § 7 (`LBG40029107`), § 9 (`LBG40029109`).

## Geltungsbeginn

Nach § 9 gilt das Gesetz ab 1. Jänner 2026. Jede Funktion antwortet für ein früheres Jahr mit `none`.

## Lesarten

* **„ausgeglichen“ im Jahr 2026 (§ 4 Abs 1 Satz 1, Saldo 1 gemäß VRV 2015).** Ausgeglichen heißt Saldo null. Ein Überschuss im Jahr 2026
  ist nach dem Wortlaut nicht ausgeglichen; das Modell gibt dort `offen` an, weil „ausgeglichen“ auch als Gegensatz zu einem Defizit
  gelesen werden kann. Ein Defizit ist `nein`.
* **Überschuss ab 2027 (§ 4 Abs 1 Satz 2).** Das Gesetz nennt keine Bezugsgröße für die „5%“. Die Funktion nimmt sie als Eingabe
  (in Cent, größer als null); die Antwort gilt nur für die gewählte Bezugsgröße. Ein Defizit ist auch ohne Bezugsgröße `nein`.
* **Saldo 3 ab 2028 (§ 4 Abs 2).** Der Absatz gilt „unter Berücksichtigung der in § 3 angeführten Ausnahmen“. Ob die Ausnahme des § 3 Abs 2
  (Betriebsabgang der Fondskrankenanstalten) auch den Saldo erfasst, ist nicht geklärt; die Regeln der Fassung ab 2028 (§ 3 Abs 3 bis 5:
  Guthaben, Umschichtungen, Ausgleich von Überschreitungen) handeln vom Höchstbetrag, nicht vom Saldo. Ein Saldo null ist `ja`; jeder andere Wert ist `offen`.
* **Schuldenhöchstgrenze (§ 7 Abs 1 und Abs 3).** Abs 1 sagt „nicht überschreiten“ (600 Millionen Euro selbst zulässig). Abs 3 sagt
  „dauerhaft zu unterschreiten“ (600 Millionen Euro genau nicht genug). Das ist ein Unterschied um einen Cent und wird hier getrennt
  modelliert. Als Stichtag für Abs 3 gilt der Stand am Jahresende 2028 (Lesart „spätestens ab dem 31. Dezember 2028“). Der 31. Dezember 2028
  ist ein Sonntag; es ist ein Stand am Jahresende, keine Frist für eine Handlung, daher verschiebt das Modell nichts (Lesart; der Text sagt
  dazu nichts). Ein Unterschreiten während des Jahres wird nicht geprüft; „dauerhaft“ ist als Folge des Jahresendstands verstanden.
* **Schulden für Fondskrankenanstalten (§ 7 Abs 2).** Sie werden von der Grenze ausgenommen; der Aufrufer zieht sie ab (Eingabe).

## Rechtsprechung

Suche nach dem Titel laut Abfrage vom 1. Jänner 2027 (Justiz, Vwgh, Vfgh, Lvwg): kein Treffer. Zu § 4 und § 7 wurde kein Rechtssatz gefunden.

## Befunde

* **Bei 600 Millionen Euro genau ist die Grenze nach Abs 1 eingehalten, nach Abs 3 nicht (`BgldHStG.schuldenObergrenze`, `BgldHStG.schuldenEnde`).**
  Das ist die Grenze zwischen „nicht überschreiten“ und „unterschreiten“.
* **Der Überschuss von 5 % ist nicht an einer Zahl festgemacht (`BgldHStG.saldo1`).** Ohne Bezugsgröße im Gesetz gibt es keine feste Antwort.
* **Saldo 3 ab 2028 ist nur bei null sicher (`BgldHStG.saldo3`).** Jedes andere Ergebnis hängt daran, wie weit die Ausnahmen des § 3 auf den Saldo wirken; das sagt der Text nicht.

## Nicht modelliert

* § 1 Abs 1 (Gleichgewicht „auf Dauer“) und Abs 2 (Pflicht der Landesregierung): Zielsatz ohne Rechenregel.
* § 2 (Geltungsbereich: Finanzgebarung des Landes, Landesvorschlag, Haushaltsvollzug): Anwendungsbereich.
* § 3 Abs 1 (Höchstbetrag der Gesamtausgaben nach VRV 2015): kein Betrag im Gesetz, nur ein Verfahren.
* § 3 Abs 2 (Betriebsabgang der Fondskrankenanstalten ist vom Höchstbetrag ausgenommen): Ausnahme von einer Ausgabengrenze, die nicht gerechnet wird.
* § 3 Abs 3 bis 5 (Fassung ab 2028): Regeln zum Höchstbetrag und zum Nivellierungskonto, nicht modelliert.
* § 5 (außerordentlicher Zahlungsbedarf bei Naturkatastrophen: Erhöhung des Höchstbetrags): Wertung, keine Zahl.
* § 6 (Nivellierungskonto, Fassung ab 2028): nicht modelliert.
* § 8 (Verweis auf VRV 2015 und auf landesrechtliche Regelungen in der jeweils geltenden Fassung): Verweise ohne eigene Rechtsfolge.

-/

namespace AustrianLawLean.BgldHStG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Schuldenhöchstgrenze in Cent: 600 Millionen Euro (§ 7 Abs 1). -/
def hoechstgrenzeCent : Nat := 60000000000

/-- § 4 Abs 1 (Saldo 1 gemäß VRV 2015): Ab 2026 ausgeglichen (Saldo null, Lesart im Kopf), ab 2027 ein Überschuss von mindestens 5 %
der Bezugsgröße `bezugCent` (Eingabe, im Gesetz nicht genannt). Vor 2026 `none`. Ein Defizit ist ab 2026 `nein`, auch ohne Bezugsgröße.
Ohne Bezugsgröße und bei Überschuss ab 2027 `none`.
@key p4/abs1
-/
def saldo1 (jahr : Nat) (saldo1Cent : Int) (bezugCent : Nat) : Option Wertung :=
  if jahr < 2026 then none
  else if jahr = 2026 then
    some (if saldo1Cent = 0 then ja else if saldo1Cent < 0 then nein else offen)
  else if saldo1Cent < 0 then some nein
  else if bezugCent = 0 then none
  else some (if (5 : Int) * (bezugCent : Int) ≤ 100 * saldo1Cent then ja else nein)

/-- § 4 Abs 2 (Saldo 3 gemäß VRV 2015, ab 2028 ausgeglichen, „unter Berücksichtigung“ der Ausnahmen des § 3): Vor 2028 `none`.
Ab 2028 ist ein Saldo null `ja`; jeder andere Wert `offen`, weil der Text nicht sagt, wie weit die Ausnahmen des § 3 auf den Saldo wirken.
@key p4/abs2
-/
def saldo3 (jahr : Nat) (saldo3Cent : Int) : Option Wertung :=
  if jahr < 2028 then none
  else some (if saldo3Cent = 0 then ja else offen)

/-- § 7 Abs 1 („die Summe … darf die Schuldenhöchstgrenze von 600 Millionen Euro nicht überschreiten“), nach Abzug der Ausnahme des
Abs 2 (`ausgenommenCent`, Eingabe, höchstens die Summe). Bis einschließlich 600 Millionen Euro `ja`, darüber `nein`. Vor 2026 `none`.
@key p7/abs1
@key p7/abs2
-/
def schuldenObergrenze (jahr : Nat) (summeCent ausgenommenCent : Nat) : Option Wertung :=
  if jahr < 2026 then none
  else if summeCent < ausgenommenCent then none
  else some (if summeCent - ausgenommenCent ≤ hoechstgrenzeCent then ja else nein)

/-- § 7 Abs 3 („spätestens ab dem 31. Dezember 2028 dauerhaft zu unterschreiten“): Stand am Jahresende `jahr`. Ab 2028 ist der
gezählte Betrag (ohne Abs 2) unter 600 Millionen Euro `ja`; genau 600 Millionen Euro oder mehr `nein`. Vor 2028 `none`.
Lesart: der Stichtag ist das Jahresende 2028; was während des Jahres geschieht, wird nicht geprüft.
@key p7/abs3
-/
def schuldenEnde (jahr : Nat) (gezaehltCent : Nat) : Option Wertung :=
  if jahr < 2028 then none
  else some (if gezaehltCent < hoechstgrenzeCent then ja else nein)

/-! ## Beispiele und Sätze -/

/-- Vor dem Geltungsbeginn 2026 gibt es kein Ergebnis (`none`). -/
theorem bgldhstg_vor_2026 : saldo1 2025 0 100000 = none ∧ schuldenObergrenze 2025 0 0 = none := by decide

/-- Saldo 1 im Jahr 2026: null ist ausgeglichen, ein Defizit `nein`, ein Überschuss `offen` (Lesart). -/
theorem bgldhstg_saldo1_2026 :
    saldo1 2026 0 100000 = some ja ∧ saldo1 2026 (-1) 100000 = some nein ∧ saldo1 2026 1 100000 = some offen := by decide

/-- Grenzfall Saldo 1 im Jahr 2027: genau 5 % der Bezugsgröße (5000 von 100000 Cent) ist zulässig, einen Cent weniger nicht. -/
theorem bgldhstg_saldo1_grenze_2027 :
    saldo1 2027 5000 100000 = some ja ∧ saldo1 2027 4999 100000 = some nein := by decide

/-- Vier Prozent im Jahr 2027 sind zu wenig (Beispiel mit 100000 Cent Bezugsgröße). -/
theorem bgldhstg_saldo1_vier_prozent :
    saldo1 2027 4000 100000 = some nein := by decide

/-- Allgemein: Ist der Überschuss genau vier Prozent einer Bezugsgröße größer als null, ist die Vorgabe von 2027 sicher verletzt. -/
theorem bgldhstg_saldo1_vier_prozent_allg (s : Int) (b : Nat) (hb : 0 < b) (h : 100 * s = 4 * (b : Int)) :
    saldo1 2027 s b = some nein := by
  have hb0 : b ≠ 0 := by omega
  have hnot : ¬ ((5 : Int) * (b : Int) ≤ 100 * s) := by omega
  have hpos : ¬ (s < 0) := by omega
  unfold saldo1
  simp [hb0, hnot, hpos]

/-- Ein Defizit ab 2027 ist auch ohne Bezugsgröße `nein`. -/
theorem bgldhstg_saldo1_defizit_ohne_bezug : saldo1 2027 (-5) 0 = some nein := by decide

/-- Ohne Bezugsgröße gibt es bei Überschuss keine Antwort für 2027 (`none`). -/
theorem bgldhstg_saldo1_ohne_bezug : saldo1 2027 5000 0 = none := by decide

/-- Saldo 3: vor 2028 nicht geregelt; ab 2028 ist nur ein Saldo null sicher `ja`. -/
theorem bgldhstg_saldo3_beispiele :
    saldo3 2027 0 = none ∧ saldo3 2028 0 = some ja ∧ saldo3 2028 (-100) = some offen := by decide

/-- Grenzfall Schulden (§ 7 Abs 1): genau 600 Millionen Euro ist zulässig, ein Cent mehr nicht. -/
theorem bgldhstg_schulden_grenze :
    schuldenObergrenze 2026 60000000000 0 = some ja ∧ schuldenObergrenze 2026 60000000001 0 = some nein := by decide

/-- Abzug der Ausnahme (§ 7 Abs 2): Was für Fondskrankenanstalten aufgenommen wurde, zählt nicht mit. -/
theorem bgldhstg_schulden_ausnahme :
    schuldenObergrenze 2026 60000000005 5 = some ja ∧ schuldenObergrenze 2026 60000000010 5 = some nein := by decide

/-- Eine Ausnahme größer als die Summe ist eine unmögliche Eingabe und ergibt `none`. -/
theorem bgldhstg_schulden_unmoeglich : schuldenObergrenze 2026 5 6 = none := by decide

/-- Zwischen § 7 Abs 1 und Abs 3 liegt ein Cent: bei genau 600 Millionen Euro ist die Grenze eingehalten, aber nicht unterschritten. -/
theorem bgldhstg_zwischen_abs1_und_abs3 :
    schuldenObergrenze 2028 hoechstgrenzeCent 0 = some ja ∧ schuldenEnde 2028 hoechstgrenzeCent = some nein := by decide

/-- Ende 2028 unter 600 Millionen Euro ist `ja`, vor 2028 nicht geregelt. -/
theorem bgldhstg_schulden_ende_beispiele :
    schuldenEnde 2028 59999999999 = some ja ∧ schuldenEnde 2027 0 = none := by decide

end AustrianLawLean.BgldHStG
