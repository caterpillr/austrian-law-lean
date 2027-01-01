import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Baulärmverordnung 2016: Bauzeiten nach Gebäudeempfindlichkeit und Abstand (§ 2 bis § 3, § 5)

Keine Rechtsauskunft. Siehe README.

Gesetz: Baulärmverordnung 2016 (Tirol), Gesetzesnummer 20000657, Landesrecht Tirol.
Fassung: Gesetzesnummer 20000657, RIS, geltend am 1. Jänner 2027; seit 16. Dezember 2016 (§ 3 bis § 5 `LTI40039209`, `LTI40039210`, `LTI40039211`;
§ 2 `LTI40039208`; § 1 `LTI40039207`; § 6 `LTI40039212`; Anlage 1 `LTI40039213`). Die Baulärmverordnung 1998 (LGBl Nr 91/1998) ist
mit dem Inkrafttreten außer Kraft getreten (§ 6); sie ist nicht modelliert.

Zitate (RIS, CC BY 4.0):
* **§ 3 Abs 1:** „Bauarbeiten, die Baulärm verursachen, an Werktagen nach Maßgabe der folgenden Bestimmungen … zulässig:“ (Z 1 „uneingeschränkt“,
  Z 2 „außer im Fall einer Ausnahmebewilligung (§ 33 Abs. 2 der Tiroler Bauordnung 2011) nur mit Maßnahmen zur Lärmminderung“, Z 3 „ausschließlich
  aufgrund einer Ausnahmebewilligung“). Zeichen der Tabelle: „+ Bauarbeiten uneingeschränkt zulässig.“, „o Bauarbeiten außer im Fall einer
  Ausnahmebewilligung nur mit Maßnahmen zur Lärmminderung zulässig.“, „- Bauarbeiten ausschließlich aufgrund einer Ausnahmebewilligung zulässig.“
* **§ 3 Abs 2:** „Für Bauarbeiten, die Baulärm verursachen, an Samstagen gelten: a) in der Zeit von 6.00 Uhr bis 15.00 Uhr die Anforderungen nach
  Abs. 1 lit. a, b oder c, jeweilige Spalte 1, b) in der Zeit von 15.00 bis Uhr bis 19.00 Uhr die Anforderungen nach Abs. 1 lit. a, b oder c, jeweilige
  Spalte 2, c) in der Zeit von 0.00 Uhr bis 6.00 Uhr und von 19.00 bis 22.00 Uhr die Anforderungen nach Abs. 1 lit. a, b oder c, jeweilige Spalte 3.“
* **§ 3 Abs 3:** „An Sonn- oder Feiertagen, beginnend jeweils mit 22.00 Uhr des Vortages und endend mit 6.00 Uhr des Folgetages, sind Bauarbeiten,
  die Baulärm verursachen, ausschließlich aufgrund einer Ausnahmebewilligung zulässig.“
* **§ 2 Abs 9:** „Tagesstunden sind die Stunden von 6.00 Uhr bis 19.00 Uhr, Abendstunden die Stunden von 19.00 Uhr bis 22.00 Uhr und Nachtstunden die
  übrigen Stunden.“ § 2 Abs 8: „Werktage sind die Wochentage von Montag bis Freitag, soweit sie nicht auf einen gesetzlichen Feiertag fallen.“
* **§ 2 Abs 3 lit a bis c, Abs 4 lit a bis f, Abs 5 lit a bis d:** die Gebäudearten nach Empfindlichkeit (Krankenanstalten, Kuranstalten; Wohngebäude,
  Schulen und Kindergärten, Heime, Tourismusbetriebe, Handel und Dienstleistungen; Industrie, produzierendes Gewerbe, Hofstellen).
* **§ 5 Abs 1:** „Die Verpflichtung, Maßnahmen zur Lärmminderung zu treffen, besteht nicht, wenn sich in den aufgrund ihres Abstandes zum Bauplatz
  betroffenen Gebäuden im Zeitraum der Durchführung der betreffenden Bauarbeiten nachweislich keine Personen dauerhaft aufhalten.“ Abs 2: „… entfällt
  weiters das Erfordernis einer Ausnahmebewilligung.“
* **§ 6:** „Diese Verordnung tritt mit dem Ablauf des Tages der Kundmachung in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage ‚Baulärmverordnung Tir 2016‘ (Lvwg, Vwgh): 0 Treffer unter diesem Namen. Unter ‚BauO Tir 2018‘ (Vwgh 129, Lvwg 790 Treffer) und
‚BauO Tir 2022‘ (Vwgh 67, Lvwg 678 Treffer) stehen Entscheidungen zur Bauordnung, nicht zu dieser Verordnung. Eine Durchsicht der Treffer nach
den Bestimmungen der Verordnung ist nicht erfolgt; der Stand bleibt `offen`. Das Modell setzt keine Rechtsprechung voraus.

## Geltungsbeginn

Die Verordnung tritt mit dem Ablauf des Tages der Kundmachung in Kraft (§ 6). Das RIS nennt den 16. Dezember 2016 als Beginn; den
Kundmachungstag haben wir nicht im LGBl nachgesehen. Vor diesem Tag gibt `ergebnis` `none` aus, an ihm selbst `offen`.

## Annahmen

* **Stunden (Eingabe):** Die Stunde ist die Stunde, in der die Arbeit beginnt (`stunde`, 0 bis 23). Ob eine Arbeit innerhalb einer Stunde
  die Grenze überschreitet (etwa von 18.30 bis 19.30 Uhr), rechnet das Modell nicht: Jede berührte Stunde ist einzeln zu fragen.
* **Abstand in Zentimetern:** Die Tabellen nennen Meter. Das Modell rechnet in Zentimetern, damit „0-50“ und „50-100“ an der Grenze 50 m
  gemeinsam treffen. Auf der Grenze entscheidet ein Treffer in beiden Zeilen nur, wenn beide dieselbe Zeichen geben; sonst ist es `offen`.
* **Ruhetag-Fenster (Lesart):** § 3 Abs 3 nennt als Fenster „beginnend … 22.00 Uhr des Vortages und endend mit 6.00 Uhr des Folgetages“ für
  jeden Sonn- oder Feiertag. Der Wortlaut zieht das ganze Fenster vom Vorabend bis zum Morgen des Folgetags; so rechnet das Modell
  (`ruhetag`). Die Gegenlesart, nur die Nachtstunden, würde den ganzen Sonntag unter § 3 Abs 1 bis 2 stellen; sie ist nicht gerechnet.
* **Gebäudeempfindlichkeit (Eingabe):** Ob ein Gebäude besonders hoch, hoch oder niedrig empfindlich ist, ist eine Tatsache nach § 2 Abs 3 bis 5;
  die Zuordnung eines Gebäudes mit gemischter Nutzung ist nicht geregelt und wird als Eingabe gesetzt.
* **Keine dauerhaften Personen (§ 5, Wertung):** Der Nachweis ist eine Wertung (Pflichteingabe). Ein Ja wirkt nur auf die Maßnahmen und die
  Ausnahme, also auf die Zeichen `o` und `-`; ein `+` bleibt `+`.
* **§ 5 Abs 2 auch für das Ruhetag-Fenster (Lesart):** Der Wortlaut sagt „entfällt weiters das Erfordernis einer Ausnahmebewilligung“ ohne Einschränkung
  auf § 3 Abs 1; das Modell wendet es auch auf das Ruhetag-Fenster an. Der Gegenschluss ist nicht gezogen.

## Nicht modelliert

* § 1 Abs 2 (Verantwortung).
* § 1 (Geltungsbereich: Gebäude mit Aufenthaltsräumen im Umkreis): nur als Eingabe, nicht als Rechenregel.
* **§ 3 Abs 4 (Abschlussarbeiten, die über die Fenster hinausgehen dürfen, wenn rechtzeitig begonnen):** nicht eingegeben. Das ist kein
  bloßer Hinweis: innerhalb eines Fensters mit `o` oder `-` kann diese Arbeit zulässig sein, das Modell sagt es nicht.
* § 4 (Maßnahmen zur Lärmminderung, Aufzeichnungen, Information der Betroffenen): Pflichten ohne Frist.
* § 2 Abs 6 und 7 (lärmarmer Baubetrieb, lärmarme Baumethoden): Begriffe.
* **Anlage 1 (höchstzulässiger Schallleistungspegel je Maschine):** Die Grenzwerte sind Formeln mit dem Zehnerlogarithmus der Leistung oder der Masse
  (`lg P`, `lg m`), und das Modell rechnet nicht mit reellen Zahlen; die Anlage ist nicht formalisiert. Sie gehört zum Regelungsgehalt (kein Katalog)
  und bleibt ein offener Punkt der Familie.

## Befunde

* **An einem Sonntag ist die ganze Zeit nur mit Ausnahme zulässig (`ruhetag_nur_ausnahme`):** Das folgt aus dem Fenster des § 3 Abs 3
  als Lesart (siehe Annahmen); für Feiertage gilt dasselbe, ist aber nicht eigens bewiesen. Abschlussarbeiten nach Abs 4 sind nicht
  eingegeben (siehe Nicht modelliert). Halten sich nachweislich keine Personen dauerhaft dort auf, entfällt die Ausnahme (§ 5 Abs 2,
  `mitKeinePersonen`).
* **Ein Grenzfall an 50 m, 100 m oder 200 m ist `offen`, wenn die beiden Zeilen verschieden zulassen (`grenze_50_offen`):** Die Tabelle
  nennt „0-50“ und „50-100“ und „100-200“ und damit beide Zeilen auf der Grenze; das Modell gibt dort nicht das günstigere Ergebnis aus.
* **Samstag um 22 Uhr (`samstag_vor_sonntag`):** Der Abs 2 nennt 22 bis 24 Uhr nicht; diese Stunden deckt das Sonntagsfenster des
  Abs 3, das am Samstag um 22 Uhr beginnt.
* **Eine Vorgabe, die vor dem 16. Dezember 2016 galt, gibt die Funktion nicht aus (`stichtag_2016`, geprüft am 15. Dezember 2016).**

## Beispiele
-/
-- Modultabelle: §§ 2, 3, 5, 6 Tiroler Baulärmverordnung 2016 (Bauzeiten nach Gebäudeart und Abstand, Samstag, Ruhetag, Ausnahme) | `grenze_50_offen`, `stichtag_2016`

namespace AustrianLawLean.TirBLV.Bauzeiten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Gebäudeempfindlichkeit nach § 2 Abs 3 bis 5. -/
inductive Empfindlichkeit where
  /-- § 2 Abs 3: Krankenanstalten, Kuranstalten und Einrichtungen, überwiegend diesen Zwecken dienende Gebäude. -/
  | besondersHoch
  /-- § 2 Abs 4: Wohngebäude, Schulen und Kindergärten, Heime, Tourismus, Handel und Dienstleistungen. -/
  | hoch
  /-- § 2 Abs 5: alle übrigen Gebäude, insbesondere Industrie und Großhandel, Hofstellen. -/
  | niedrig
  deriving DecidableEq, Repr

/-- Zeitspalte der Tabelle des § 3 Abs 1: Tagesstunden (Spalte 1), Abendstunden (Spalte 2), Nachtstunden (Spalte 3). -/
inductive Zeitspalte where
  | tag
  | abend
  | nacht
  deriving DecidableEq, Repr

/-- Das Zeichen einer Zelle der Tabelle, oder `offen`, wenn Zeilen zusammentreffen, die verschieden zulassen. -/
inductive Zulassung where
  /-- Zeichen „+“: uneingeschränkt zulässig. -/
  | uneingeschraenkt
  /-- Zeichen „o“: nur mit Maßnahmen zur Lärmminderung (außer mit Ausnahmebewilligung). -/
  | mitLaermminderung
  /-- Zeichen „-“: ausschließlich aufgrund einer Ausnahmebewilligung. -/
  | nurAusnahme
  /-- Nicht entschieden: eine Lücke des Textes, ein Grenzfall oder eine Lesart. -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Zeile der Tabelle: Abstand in Zentimetern von `von` bis `bis` (beide eingeschlossen; `none`: ohne Obergrenze), dazu die drei Spalten. -/
structure Zeile where
  von : Nat
  bis : Option Nat
  tagesstunden : Zulassung
  abendstunden : Zulassung
  nachtstunden : Zulassung

/-- Die Zeilen der Tabelle des § 3 Abs 1 lit a bis c. Die Grenzen überlappen so, wie der Text sie nennt („0-50“ und „50-100“). -/
def zeilen : Empfindlichkeit → List Zeile
  | .niedrig =>
    [ ⟨0, some 5000, .uneingeschraenkt, .mitLaermminderung, .nurAusnahme⟩,
      ⟨5000, some 10000, .uneingeschraenkt, .uneingeschraenkt, .mitLaermminderung⟩,
      ⟨10001, none, .uneingeschraenkt, .uneingeschraenkt, .uneingeschraenkt⟩ ]
  | .hoch =>
    [ ⟨0, some 5000, .mitLaermminderung, .nurAusnahme, .nurAusnahme⟩,
      ⟨5000, some 10000, .uneingeschraenkt, .mitLaermminderung, .nurAusnahme⟩,
      ⟨10000, some 20000, .uneingeschraenkt, .uneingeschraenkt, .mitLaermminderung⟩,
      ⟨20001, none, .uneingeschraenkt, .uneingeschraenkt, .uneingeschraenkt⟩ ]
  | .besondersHoch =>
    [ ⟨0, some 5000, .nurAusnahme, .nurAusnahme, .nurAusnahme⟩,
      ⟨5000, some 10000, .mitLaermminderung, .nurAusnahme, .nurAusnahme⟩,
      ⟨10000, some 20000, .uneingeschraenkt, .mitLaermminderung, .nurAusnahme⟩,
      ⟨20000, some 40000, .uneingeschraenkt, .uneingeschraenkt, .mitLaermminderung⟩,
      ⟨40001, none, .uneingeschraenkt, .uneingeschraenkt, .uneingeschraenkt⟩ ]

/-- Trifft eine Zeile den Abstand `cm`? -/
def trifft (cm : Nat) (z : Zeile) : Bool :=
  decide (z.von ≤ cm) && (match z.bis with
    | none => true
    | some b => decide (cm ≤ b))

/-- Die Spalte einer Zeile. -/
def spalte (t : Zeitspalte) (z : Zeile) : Zulassung :=
  match t with
  | .tag => z.tagesstunden
  | .abend => z.abendstunden
  | .nacht => z.nachtstunden

/-- **Tabelle des § 3 Abs 1 (Zelle):** Treffen mehrere Zeilen zu und lassen sie verschieden zu, ist das Ergebnis `offen`; trifft keine Zeile
    zu, ebenfalls `offen`. -/
def zelle (e : Empfindlichkeit) (t : Zeitspalte) (cm : Nat) : Zulassung :=
  match ((zeilen e).filter (trifft cm)).map (spalte t) with
  | [] => .offen
  | w :: ws => if ws.all (fun x => x == w) then w else .offen

/-- Die Spalte eines Werktags (§ 2 Abs 9): Tagesstunden 6 bis 18 (Beginn), Abendstunden 19 bis 21, sonst Nachtstunden. -/
def werktagSpalte (stunde : Nat) : Zeitspalte :=
  if 6 ≤ stunde ∧ stunde ≤ 18 then .tag
  else if 19 ≤ stunde ∧ stunde ≤ 21 then .abend
  else .nacht

/-- Die Spalte eines Samstags (§ 3 Abs 2): 6 bis 14 Uhr Spalte 1, 15 bis 18 Uhr Spalte 2, 0 bis 5 und 19 bis 21 Uhr Spalte 3;
    22 und 23 Uhr stehen nicht im Text, daher `none`. -/
def samstagSpalte (stunde : Nat) : Option Zeitspalte :=
  if 6 ≤ stunde ∧ stunde ≤ 14 then some .tag
  else if 15 ≤ stunde ∧ stunde ≤ 18 then some .abend
  else if stunde ≤ 5 ∨ (19 ≤ stunde ∧ stunde ≤ 21) then some .nacht
  else none

/-- Ein Zeitpunkt der Arbeit: Wochentag (0 Montag bis 6 Sonntag), Feiertag, Stunde des Beginns und die Ruhetage des Vortags und Folgetags. -/
structure Zeitpunkt where
  /-- 0 bis 6 (Montag bis Sonntag). -/
  wochentag : Nat
  feiertag : Bool
  /-- Beginn der Stunde, 0 bis 23. -/
  stunde : Nat
  /-- Der Vortag ist ein Sonn- oder Feiertag (Kalender). -/
  ruhetagGestern : Bool
  /-- Der Folgetag ist ein Sonn- oder Feiertag (Kalender). -/
  ruhetagMorgen : Bool

/-- **§ 3 Abs 3 (Ruhetag-Fenster):** `true`, wenn die Stunde im Fenster liegt: der Ruhetag selbst, ab 22 Uhr des Vortags eines Ruhetags, und
    bis 6 Uhr am Morgen nach einem Ruhetag (Lesart, siehe Annahmen). Der Samstag ist stets Vortag, der Montag stets Folgetag eines
    Sonntags; die beiden Eingaben tragen die Feiertage. -/
def ruhetag (z : Zeitpunkt) : Bool :=
  z.wochentag == 6 || z.feiertag || (22 ≤ z.stunde && (z.ruhetagMorgen || z.wochentag == 5)) ||
    (z.stunde ≤ 5 && (z.ruhetagGestern || z.wochentag == 0))

/-- **§ 3 Abs 1 bis 3 (Zeichen je Zeitpunkt):** Im Ruhetag-Fenster `nurAusnahme`; sonst an Samstagen die Spalte des Abs 2 (`offen`
    ohne Spalte), an Werktagen die Spalte des Abs 1. -/
def zulassungZeit (e : Empfindlichkeit) (z : Zeitpunkt) (cm : Nat) : Zulassung :=
  if ruhetag z then .nurAusnahme
  else if z.wochentag == 5 then
    match samstagSpalte z.stunde with
    | some t => zelle e t cm
    | none => .offen
  else zelle e (werktagSpalte z.stunde) cm

/-- **§ 5 Abs 1 und 2 (keine dauerhaften Personen):** Ein `ja` hebt Lärmminderung und Ausnahme auf: jedes der Zeichen `+`, `o`, `-` wird
    uneingeschränkt, auch bei einer offenen Zelle. Ein `offen` des Nachweises lässt nur `+` und sonst `offen`. -/
def mitKeinePersonen (w : Wertung) (z : Zulassung) : Zulassung :=
  match z, w with
  | .uneingeschraenkt, _ => .uneingeschraenkt
  | _, Wertung.ja => .uneingeschraenkt
  | .offen, _ => .offen
  | _, Wertung.nein => z
  | _, Wertung.offen => .offen

/-- **Anwendung der Verordnung (Ergebnis):** `none`, wenn kein Gebäude mit Aufenthaltsräumen im Umkreis betroffen ist (§ 1) oder die Arbeit vor
    dem 16. Dezember 2016 liegt; am 16. Dezember 2016 selbst `offen` (Kundmachungstag nicht geprüft); sonst das Zeichen der Tabelle mit § 5. -/
def ergebnis (umkreisBetroffen : Bool) (stichtag : Datum) (e : Empfindlichkeit) (z : Zeitpunkt) (cm : Nat) (keinePersonen : Wertung) :
    Option Zulassung :=
  if !umkreisBetroffen then none
  else if Datum.lt stichtag ⟨2016, 12, 16⟩ then none
  else if stichtag == ⟨2016, 12, 16⟩ then some .offen
  else some (mitKeinePersonen keinePersonen (zulassungZeit e z cm))

/-! ## Sätze -/

/-- **Am Sonntag nur mit Ausnahme (§ 3 Abs 3):** Für jede Stunde eines Sonntags ist die Zulassung `nurAusnahme`, auch
    tagsüber und unabhängig von der Gebäudeempfindlichkeit (Lesart, siehe Annahmen). -/
theorem ruhetag_nur_ausnahme (e : Empfindlichkeit) (z : Zeitpunkt) (h : z.wochentag = 6) (cm : Nat) :
    zulassungZeit e z cm = .nurAusnahme := by
  unfold zulassungZeit ruhetag
  simp [h]

/-- **Grenze 50 m ist offen, wenn die Zeilen verschieden zulassen (§ 3 Abs 1, „0-50“ und „50-100“):** Für Gebäude hoher Empfindlichkeit
    am Abend bei genau 50 m ist die Zelle `offen`. -/
theorem grenze_50_offen : zelle .hoch .abend 5000 = .offen := by decide

/-- **Samstag ab 22 Uhr (§ 3 Abs 2 und 3):** Der Abs 2 nennt 22 bis 24 Uhr nicht; das Sonntagsfenster des Abs 3 beginnt am Samstag um
    22 Uhr, daher ist die Zulassung `nurAusnahme`, gleich was die Kalendereingaben sagen. -/
theorem samstag_vor_sonntag (e : Empfindlichkeit) (cm : Nat) (f g h : Bool) :
    zulassungZeit e ⟨5, f, 22, g, h⟩ cm = .nurAusnahme := by
  unfold zulassungZeit ruhetag
  simp

/-- **Vor dem Inkrafttreten gibt es keine Antwort (§ 6), zum Beispiel:** Eine Arbeit am 15. Dezember 2016 ist `none`, eine am
    16. Dezember 2016 `offen`. -/
theorem stichtag_2016 (z : Zeitpunkt) (e : Empfindlichkeit) (cm : Nat) (w : Wertung) :
    ergebnis true ⟨2016, 12, 15⟩ e z cm w = none ∧ ergebnis true ⟨2016, 12, 16⟩ e z cm w = some .offen := by
  unfold ergebnis
  simp [Datum.lt]

/-! ## Beispiele

Jede Grenze wird an beiden Seiten gezeigt. Das Gebiet „niedrig“ hat bei 100 m noch die Zeile „50-100“, bei mehr als 100 m nur „>100“. -/

example : zelle .niedrig .tag 5000 = .uneingeschraenkt := by decide

example : zelle .niedrig .abend 5000 = .offen := by decide

example : zelle .niedrig .nacht 10000 = .mitLaermminderung := by decide

example : zelle .niedrig .nacht 10001 = .uneingeschraenkt := by decide

/-- Eine Arbeit am Dienstag um 20 Uhr bei 60 m zu Wohngebäuden: Abend, Zeile „50-100“, Zeichen „o“. -/
example : zulassungZeit .hoch ⟨1, false, 20, false, false⟩ 6000 = .mitLaermminderung := by decide

/-- Dieselbe Arbeit um 23 Uhr: Nacht, Zeile „50-100“, Zeichen „-“. -/
example : zulassungZeit .hoch ⟨1, false, 23, false, false⟩ 6000 = .nurAusnahme := by decide

/-- Die Maßnahmen entfallen, wenn keine Personen dauerhaft dort wohnen (§ 5). -/
example : mitKeinePersonen Wertung.ja .mitLaermminderung = .uneingeschraenkt := by decide

example : mitKeinePersonen Wertung.offen .nurAusnahme = .offen := by decide

/-- Die Stunden an den Rändern der Spalten: Werktag 5 und 6 Uhr, 18 und 19 Uhr, 21 und 22 Uhr. -/
example : werktagSpalte 5 = .nacht ∧ werktagSpalte 6 = .tag ∧ werktagSpalte 18 = .tag ∧ werktagSpalte 19 = .abend ∧
    werktagSpalte 21 = .abend ∧ werktagSpalte 22 = .nacht := by decide

/-- Samstag: 14 und 15 Uhr, 19 Uhr, 22 Uhr (nicht im Text). -/
example : samstagSpalte 14 = some .tag ∧ samstagSpalte 15 = some .abend ∧ samstagSpalte 19 = some .nacht ∧
    samstagSpalte 22 = none := by decide

/-- Nach dem Stichtag, am Dienstag, dem 20. Dezember 2016, gilt die Verordnung ( Abstand 60 m, Tagesstunden, keine Personen-Angabe). -/
example : ergebnis true ⟨2016, 12, 20⟩ .hoch ⟨1, false, 10, false, false⟩ 6000 Wertung.nein = some .uneingeschraenkt := by decide

end AustrianLawLean.TirBLV.Bauzeiten
