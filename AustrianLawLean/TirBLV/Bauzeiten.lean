import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Baulärmverordnung 2016: Bauzeiten nach Gebäudeempfindlichkeit und Abstand (§§ 1 bis 3, 5, 6)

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
* **§ 2 Abs 2:** „Bauarbeiten sind Arbeitsvorgänge im Rahmen der Ausführung von Bauvorhaben nach dem 6. bis 8. Abschnitt der Tiroler
  Bauordnung 2011 einschließlich der Einrichtung und der Räumung von Baustellen.“
* **§ 3 Abs 4:** „Abschlussarbeiten im unbedingt erforderlichen Ausmaß oder witterungsbedingte Komplet-tierungsarbeiten, die über die im § 2
  Abs. 9 angeführten Zeiträume hinausgehen, dürfen jedenfalls beendet werden, sofern diese Arbeiten rechtzeitig begonnen wurden.“
* **§ 5 Abs 1:** „Die Verpflichtung, Maßnahmen zur Lärmminderung zu treffen, besteht nicht, wenn sich in den aufgrund ihres Abstandes zum Bauplatz
  betroffenen Gebäuden im Zeitraum der Durchführung der betreffenden Bauarbeiten nachweislich keine Personen dauerhaft aufhalten.“ Abs 2: „… entfällt
  weiters das Erfordernis einer Ausnahmebewilligung.“
* **§ 6:** „Diese Verordnung tritt mit dem Ablauf des Tages der Kundmachung in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verweis auf die Tiroler Bauordnung 2011

Die Verordnung wurde aufgrund des § 33 Abs 1 TBO 2011 erlassen und verweist in § 3 Abs 1 Z 2 auf § 33 Abs 2 TBO 2011, in § 2 Abs 2 auf den
6. bis 8. Abschnitt der TBO 2011; ein Zusatz, dass die jeweils geltende Fassung gemeint ist, fehlt. Die TBO 2011 ist als TBO 2018 (LGBl Nr 28/2018) und als
TBO 2022 (LGBl Nr 44/2022, anzuwenden ab 1. Mai 2022) wiederverlautbart worden. Der Baulärm steht heute in § 40 TBO 2022: Abs 1 Verordnung,
Abs 2 Ausnahmebewilligung, Abs 3 Verordnungen der Gemeinden (jede Lärmentwicklung oder bestimmte lärmerregende Arbeiten zu bestimmten Zeiten
untersagen). Art 41 der Tiroler Landesordnung 1989 (Wiederverlautbarung), § 71 TBO 2022 (Übergang) und Art 1 der Kundmachung LGBl Nr 44/2022
enthalten, soweit gelesen, keine Regel, wie ein Verweis einer Verordnung auf die TBO 2011 zu lesen ist. Das Modell spricht deshalb von einer
Ausnahmebewilligung, ohne die Fundstelle zu verlegen; die heutige Bewilligung steht in § 40 Abs 2 TBO 2022.

## Rechtsprechung

Abfrage ‚Baulärmverordnung Tir 2016‘ (Lvwg, Vwgh): 0 Treffer unter diesem Namen. Unter ‚BauO Tir 2018‘ (Vwgh 129, Lvwg 790 Treffer) und
‚BauO Tir 2022‘ (Vwgh 67, Lvwg 678 Treffer) stehen Entscheidungen zur Bauordnung, nicht zu dieser Verordnung. Eine Durchsicht der Treffer nach
den Bestimmungen der Verordnung ist nicht erfolgt; der Stand bleibt `offen`. Das Modell setzt keine Rechtsprechung voraus.

## Geltungsbeginn

Die Verordnung tritt mit dem Ablauf des Tages der Kundmachung in Kraft (§ 6). Kundgemacht wurde sie als LGBl Nr 135/2016 am 15. Dezember 2016
(PDF des RIS); der 16. Dezember 2016 ist damit der erste Geltungstag. Für frühere Tage gibt `ergebnis` `none` aus.

## Annahmen

* **Stunden (Eingabe):** Die Stunde ist die Stunde, in der die Arbeit beginnt (`stunde`, 0 bis 23). Der Wochentag folgt aus dem Datum. Ob eine Arbeit innerhalb einer Stunde
  die Grenze überschreitet (etwa von 18.30 bis 19.30 Uhr), rechnet das Modell nicht: Jede berührte Stunde ist einzeln zu fragen.
* **Abstand in Zentimetern:** Die Tabellen nennen Meter. Das Modell rechnet in Zentimetern, damit „0-50“ und „50-100“ an der Grenze 50 m
  gemeinsam treffen. Auf der Grenze entscheidet ein Treffer in beiden Zeilen nur, wenn beide dieselbe Zeichen geben; sonst ist es `offen`.
* **Abschlussarbeiten (§ 3 Abs 4):** Ob es Abschlussarbeiten im unbedingt erforderlichen Ausmaß oder witterungsbedingte
  Komplettierungsarbeiten sind, die über den Zeitraum hinausgehen, in dem sie begonnen wurden (`abschluss`), und ob rechtzeitig begonnen wurde (`rechtzeitig`), sind Wertungen ohne Maßstab. Treffen beide zu,
  darf in einer sonst beschränkten Zeit beendet werden (`beendenZulaessig`); ob dann Maßnahmen zur Lärmminderung nötig sind, sagt der Text
  nicht. Abs 4 nennt die Zeiträume des § 2 Abs 9 (Tages-, Abend- und Nachtstunden), nicht das Fenster des § 3 Abs 3: im Ruhetag-Fenster ist es
  `offen` (Lesart).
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

@nicht-modelliert 20000657/p1@LTI40039207/abs2: Verantwortung von Bauherr und Bauverantwortlichem; bestimmt nicht, wann gebaut werden darf.
@nicht-modelliert 20000657/p2@LTI40039208/abs1: Begriff Baulärm („störendes Geräusch“); die Funktionen setzen ihn voraus.
@nicht-modelliert 20000657/p2@LTI40039208/abs6: Begriff lärmarmer Baubetrieb; hängt an der Anlage mit Schallleistungspegeln.
@nicht-modelliert 20000657/p2@LTI40039208/abs7: Begriff lärmarme Baumethoden, Aufzählung „insbesondere“.
@nicht-modelliert 20000657/p4@LTI40039210: Wie die Maßnahmen zur Lärmminderung auszuführen und aufzuzeichnen sind; ändert das Zeichen der Tabelle nicht.
@nicht-modelliert 20000657/p6@LTI40039212/t1/satz2: Außerkrafttreten der Baulärmverordnung 1998; deren Inhalt ist nicht gelesen.

Daneben, nicht geprüft: Verordnungen der Gemeinden nach § 40 Abs 3 TBO 2022 (strengere Zeiten) und das Tiroler Landes-Polizeigesetz
(ungebührliche Lärmerregung).
* **Anlage 1 (höchstzulässiger Schallleistungspegel je Maschine):** Die Grenzwerte sind Formeln mit dem Zehnerlogarithmus der Leistung oder der Masse
  (`lg P`, `lg m`), und das Modell rechnet nicht mit reellen Zahlen; die Anlage ist nicht formalisiert. Sie gehört zum Regelungsgehalt (kein Katalog)
  und bleibt ein offener Punkt der Familie.

## Befunde

* **An einem Sonntag ist die ganze Zeit nur mit Ausnahme zulässig (`ruhetag_nur_ausnahme`):** Das folgt aus dem Fenster des § 3 Abs 3
  als Lesart (siehe Annahmen); für Feiertage gilt dasselbe, ist aber nicht eigens bewiesen. Für Abschlussarbeiten im Ruhetag-Fenster ist es
  `offen`. Halten sich nachweislich keine Personen dauerhaft dort auf, entfällt die Ausnahme (§ 5 Abs 2,
  `mitKeinePersonen`).
* **Ein Grenzfall an 50 m, 100 m oder 200 m ist `offen`, wenn die beiden Zeilen verschieden zulassen (`grenze_50_offen`):** Die Tabelle
  nennt „0-50“ und „50-100“ und „100-200“ und damit beide Zeilen auf der Grenze; das Modell gibt dort nicht das günstigere Ergebnis aus.
* **Samstag um 22 Uhr (`samstag_vor_sonntag`):** Der Abs 2 nennt 22 bis 24 Uhr nicht; diese Stunden deckt das Sonntagsfenster des
  Abs 3, das am Samstag um 22 Uhr beginnt.
* **Vor dem 16. Dezember 2016 gibt die Funktion keine Antwort (`stichtag_2016`, geprüft am 15. und 16. Dezember 2016).**

## Beispiele
-/
-- Modultabelle: §§ 1 bis 3, 5, 6 Tiroler Baulärmverordnung 2016 (Bauzeiten nach Gebäudeart und Abstand, Samstag, Ruhetag, Ausnahme) | `grenze_50_offen`, `stichtag_2016`

namespace AustrianLawLean.TirBLV.Bauzeiten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Gebäudeempfindlichkeit nach § 2 Abs 3 bis 5.

    @key 20000657/p2@LTI40039208/abs3
    @key 20000657/p2@LTI40039208/abs4
    @key 20000657/p2@LTI40039208/abs5 -/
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
  /-- § 3 Abs 4: begonnene Abschluss- oder Komplettierungsarbeiten dürfen beendet werden. Ob dann Maßnahmen zur Lärmminderung nötig sind, sagt der
      Text nicht. -/
  | beendenZulaessig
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

/-- Die Zeilen der Tabelle des § 3 Abs 1 lit a bis c. Die Grenzen überlappen so, wie der Text sie nennt („0-50“ und „50-100“).

    @key 20000657/p3@LTI40039209/abs1/satz1
    @key 20000657/p3@LTI40039209/abs1/lita
    @key 20000657/p3@LTI40039209/abs1/litb
    @key 20000657/p3@LTI40039209/abs1/litc
    @key 20000657/p3@LTI40039209/abs1/s2
    @key 20000657/p3@LTI40039209/abs1/z1
    @key 20000657/p3@LTI40039209/abs1/z2
    @key 20000657/p3@LTI40039209/abs1/z3
    @key 20000657/p3@LTI40039209/abs1/s1 -/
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

/-- Die Spalte eines Werktags (§ 2 Abs 9): Tagesstunden 6 bis 18 (Beginn), Abendstunden 19 bis 21, sonst Nachtstunden.

    @key 20000657/p2@LTI40039208/abs8
    @key 20000657/p2@LTI40039208/abs9 -/
def werktagSpalte (stunde : Nat) : Zeitspalte :=
  if 6 ≤ stunde ∧ stunde ≤ 18 then .tag
  else if 19 ≤ stunde ∧ stunde ≤ 21 then .abend
  else .nacht

/-- Die Spalte eines Samstags (§ 3 Abs 2): 6 bis 14 Uhr Spalte 1, 15 bis 18 Uhr Spalte 2, 0 bis 5 und 19 bis 21 Uhr Spalte 3;
    22 und 23 Uhr stehen nicht im Text, daher `none`.

    @key 20000657/p3@LTI40039209/abs2 -/
def samstagSpalte (stunde : Nat) : Option Zeitspalte :=
  if 6 ≤ stunde ∧ stunde ≤ 14 then some .tag
  else if 15 ≤ stunde ∧ stunde ≤ 18 then some .abend
  else if stunde ≤ 5 ∨ (19 ≤ stunde ∧ stunde ≤ 21) then some .nacht
  else none

/-- Ein Zeitpunkt der Arbeit: das Datum (der Wochentag folgt daraus), die Stunde des Beginns und die Feiertage (Vortag, Tag, Folgetag). -/
structure Zeitpunkt where
  datum : Datum
  /-- Beginn der Stunde, 0 bis 23. -/
  stunde : Fin 24
  feiertag : Bool
  /-- Der Vortag ist ein gesetzlicher Feiertag (Kalender). -/
  feiertagGestern : Bool
  /-- Der Folgetag ist ein gesetzlicher Feiertag (Kalender). -/
  feiertagMorgen : Bool

/-- **§ 3 Abs 3 (Ruhetag-Fenster):** `true`, wenn die Stunde im Fenster liegt: Sonn- oder Feiertag selbst, ab 22 Uhr am Vortag eines solchen
    und bis 6 Uhr am Morgen danach (Lesart, siehe Annahmen). Sonntag folgt aus dem Datum (Wochentag 6; Vortag 5, Folgetag 0).

    @key 20000657/p3@LTI40039209/abs3 -/
def ruhetag (z : Zeitpunkt) : Bool :=
  z.datum.wochentag == 6 || z.feiertag || (22 ≤ z.stunde.val && (z.feiertagMorgen || z.datum.wochentag == 5)) ||
    (z.stunde.val ≤ 5 && (z.feiertagGestern || z.datum.wochentag == 0))

/-- **§ 2 Abs 8 und 9, § 3 Abs 1 bis 3 (Zeichen je Zeitpunkt):** Im Ruhetag-Fenster `nurAusnahme`; sonst an Samstagen die Spalte des Abs 2
    (`offen` ohne Spalte), an den übrigen Tagen die Spalte des Abs 1. -/
def zulassungZeit (e : Empfindlichkeit) (z : Zeitpunkt) (cm : Nat) : Zulassung :=
  if ruhetag z then .nurAusnahme
  else if z.datum.wochentag == 5 then
    match samstagSpalte z.stunde.val with
    | some t => zelle e t cm
    | none => .offen
  else zelle e (werktagSpalte z.stunde.val) cm

/-- **§ 5 Abs 1 und 2 (keine dauerhaften Personen):** Ein `ja` hebt Lärmminderung und Ausnahme auf: jedes der Zeichen `+`, `o`, `-` wird
    uneingeschränkt, auch bei einer offenen Zelle. Ein `offen` des Nachweises lässt nur `+` und sonst `offen`.

    @key 20000657/p5@LTI40039211/abs1
    @key 20000657/p5@LTI40039211/abs2 -/
def mitKeinePersonen (w : Wertung) (z : Zulassung) : Zulassung :=
  match z, w with
  | .uneingeschraenkt, _ => .uneingeschraenkt
  | _, Wertung.ja => .uneingeschraenkt
  | .offen, _ => .offen
  | _, Wertung.nein => z
  | _, Wertung.offen => .offen

/-- **§ 3 Abs 4 (Abschlussarbeiten):** Sind die Arbeiten Abschluss- oder Komplettierungsarbeiten über den Zeitraum ihres Beginns hinaus (`abschluss`) und wurde rechtzeitig begonnen
    (`rechtzeitig`), darf in einer sonst beschränkten Zeit beendet werden; im Ruhetag-Fenster (`imFenster`) ist das `offen` (Lesart). Fehlt eine
    der beiden Voraussetzungen, bleibt es beim Zeichen der Tabelle; ist eine offen, ist das Ergebnis `offen`. Was ohnehin uneingeschränkt ist,
    bleibt es.

    @key 20000657/p3@LTI40039209/abs4 -/
def beendigung (abschluss rechtzeitig : Wertung) (imFenster : Bool) (z : Zulassung) : Zulassung :=
  match z, Wertung.und abschluss rechtzeitig with
  | .uneingeschraenkt, _ => .uneingeschraenkt
  | _, Wertung.ja => if imFenster then .offen else .beendenZulaessig
  | _, Wertung.nein => z
  | _, Wertung.offen => .offen

/-- **Anwendung der Verordnung (Ergebnis):** `none`, wenn kein Gebäude mit Aufenthaltsräumen im Umkreis betroffen ist (§ 1), die Arbeit nicht im
    Rahmen eines Bauvorhabens nach dem 6. bis 8. Abschnitt der TBO 2011 steht (§ 2 Abs 2, `imBauvorhaben`) oder vor dem 16. Dezember 2016 liegt;
    sonst das Zeichen der Tabelle mit § 5 und § 3 Abs 4.

    @key 20000657/p1@LTI40039207/abs1
    @key 20000657/p2@LTI40039208/abs2
    @key 20000657/p6@LTI40039212/t1/satz1 -/
def ergebnis (umkreisBetroffen imBauvorhaben : Bool) (e : Empfindlichkeit) (z : Zeitpunkt) (cm : Nat) (keinePersonen abschluss rechtzeitig : Wertung) :
    Option Zulassung :=
  if !umkreisBetroffen || !imBauvorhaben then none
  else if Datum.lt z.datum ⟨2016, 12, 16⟩ then none
  else some (beendigung abschluss rechtzeitig (ruhetag z) (mitKeinePersonen keinePersonen (zulassungZeit e z cm)))

/-! ## Sätze -/

/-- **Am Sonntag nur mit Ausnahme (§ 3 Abs 3):** Für jede Stunde eines Sonntags ist die Zulassung `nurAusnahme`, auch
    tagsüber und unabhängig von der Gebäudeempfindlichkeit (Lesart, siehe Annahmen). -/
theorem ruhetag_nur_ausnahme (e : Empfindlichkeit) (z : Zeitpunkt) (h : z.datum.wochentag = 6) (cm : Nat) :
    zulassungZeit e z cm = .nurAusnahme := by
  unfold zulassungZeit ruhetag
  simp [h]

/-- **Grenze 50 m ist offen, wenn die Zeilen verschieden zulassen (§ 3 Abs 1, „0-50“ und „50-100“):** Für Gebäude hoher Empfindlichkeit
    am Abend bei genau 50 m ist die Zelle `offen`. -/
theorem grenze_50_offen : zelle .hoch .abend 5000 = .offen := by decide

/-- **Wohngebäude an Werktagen (Zellen abseits der Grenzen):** Tabelle der Lärmseite: unter 50 m o, −, −; über 50 bis unter 100 m +, o, −;
    über 100 bis 200 m +, +, o; über 200 m +, +, +. -/
theorem tabelle_wohngebaeude :
    [3000, 7500, 15000, 30000].map (fun cm => [Zeitspalte.tag, .abend, .nacht].map (fun t => zelle .hoch t cm)) =
      [[.mitLaermminderung, .nurAusnahme, .nurAusnahme], [.uneingeschraenkt, .mitLaermminderung, .nurAusnahme],
       [.uneingeschraenkt, .uneingeschraenkt, .mitLaermminderung], [.uneingeschraenkt, .uneingeschraenkt, .uneingeschraenkt]] := by
  decide

/-- **Samstag ab 22 Uhr (§ 3 Abs 2 und 3):** Der Abs 2 nennt 22 bis 24 Uhr nicht; das Sonntagsfenster des Abs 3 beginnt am Samstag um
    22 Uhr, daher ist die Zulassung `nurAusnahme`, gleich was die Feiertagseingaben sagen (2. Jänner 2027 ist ein Samstag). -/
theorem samstag_vor_sonntag (e : Empfindlichkeit) (cm : Nat) (f g h : Bool) :
    zulassungZeit e ⟨⟨2027, 1, 2⟩, 22, f, g, h⟩ cm = .nurAusnahme := by
  have hw : (⟨2027, 1, 2⟩ : Datum).wochentag = 5 := by decide
  have hs : ((22 : Fin 24).val) = 22 := rfl
  unfold zulassungZeit ruhetag
  simp [hw, hs]

/-- **Vor dem Inkrafttreten gibt es keine Antwort (§ 6), zum Beispiel:** Eine Arbeit am 15. Dezember 2016 ist `none`, am 16. Dezember 2016
    (erster Geltungstag, ein Freitag) um 10 Uhr bei 60 m zu Wohngebäuden uneingeschränkt. -/
theorem stichtag_2016 :
    ergebnis true true .hoch ⟨⟨2016, 12, 15⟩, 10, false, false, false⟩ 6000 .nein .nein .nein = none ∧
    ergebnis true true .hoch ⟨⟨2016, 12, 16⟩, 10, false, false, false⟩ 6000 .nein .nein .nein = some .uneingeschraenkt := by
  decide

/-- **Außerhalb eines Bauvorhabens oder ohne betroffene Gebäude antwortet die Verordnung nicht (§ 1 Abs 1, § 2 Abs 2).** -/
theorem ausserhalb_none :
    ergebnis true false .hoch ⟨⟨2027, 1, 3⟩, 10, false, false, false⟩ 100 .nein .nein .nein = none ∧
    ergebnis false true .hoch ⟨⟨2027, 1, 3⟩, 10, false, false, false⟩ 100 .nein .nein .nein = none := by
  decide

/-- **Abschlussarbeiten (§ 3 Abs 4):** Am Dienstag um 20 Uhr in 30 m Abstand zu Wohngebäuden braucht es eine Ausnahme; als rechtzeitig begonnene
    Abschlussarbeit darf beendet werden, mit offener Voraussetzung ist es offen, am Sonntag ebenfalls. -/
theorem abschlussarbeiten_grenzen :
    ergebnis true true .hoch ⟨⟨2027, 1, 5⟩, 20, false, false, false⟩ 3000 .nein .nein .nein = some .nurAusnahme ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 5⟩, 20, false, false, false⟩ 3000 .nein .ja .ja = some .beendenZulaessig ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 5⟩, 20, false, false, false⟩ 3000 .nein .ja .offen = some .offen ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 5⟩, 20, false, false, false⟩ 3000 .nein .offen .ja = some .offen ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 5⟩, 20, false, false, false⟩ 3000 .nein .ja .nein = some .nurAusnahme ∧
    ergebnis true true .hoch ⟨⟨2027, 1, 3⟩, 20, false, false, false⟩ 3000 .nein .ja .ja = some .offen ∧
    beendigung .ja .ja true .uneingeschraenkt = .uneingeschraenkt ∧ beendigung .ja .ja false .mitLaermminderung = .beendenZulaessig := by
  decide

/-- **Wochentag folgt aus dem Datum:** Der 2. Jänner 2027 (Samstag) um 10 Uhr, der 3. Jänner (Sonntag) und der 4. Jänner (Montag) um 5 Uhr
    bei 200 m zu Wohngebäuden; ein Feiertag wirkt wie ein Sonntag, am Vorabend ab 22 Uhr, am Morgen danach bis 6 Uhr. -/
theorem wochentag_aus_datum :
    zulassungZeit .hoch ⟨⟨2027, 1, 2⟩, 10, false, false, false⟩ 30000 = .uneingeschraenkt ∧
    zulassungZeit .hoch ⟨⟨2027, 1, 3⟩, 10, false, false, false⟩ 30000 = .nurAusnahme ∧
    zulassungZeit .hoch ⟨⟨2027, 1, 4⟩, 5, false, false, false⟩ 30000 = .nurAusnahme ∧
    zulassungZeit .hoch ⟨⟨2027, 1, 4⟩, 6, false, false, false⟩ 30000 = .uneingeschraenkt ∧
    zulassungZeit .hoch ⟨⟨2027, 1, 5⟩, 22, false, false, true⟩ 30000 = .nurAusnahme ∧
    zulassungZeit .hoch ⟨⟨2027, 1, 5⟩, 21, false, false, true⟩ 30000 = .uneingeschraenkt ∧
    zulassungZeit .hoch ⟨⟨2027, 1, 7⟩, 5, false, true, false⟩ 30000 = .nurAusnahme ∧
    zulassungZeit .hoch ⟨⟨2027, 1, 6⟩, 10, true, false, false⟩ 30000 = .nurAusnahme := by
  decide +kernel

/-! ## Beispiele

Jede Grenze wird an beiden Seiten gezeigt. Das Gebiet „niedrig“ hat bei 100 m noch die Zeile „50-100“, bei mehr als 100 m nur „>100“. -/

example : zelle .niedrig .tag 5000 = .uneingeschraenkt := by decide

example : zelle .niedrig .abend 5000 = .offen := by decide

example : zelle .niedrig .nacht 10000 = .mitLaermminderung := by decide

example : zelle .niedrig .nacht 10001 = .uneingeschraenkt := by decide

/-- Eine Arbeit am Dienstag um 20 Uhr bei 60 m zu Wohngebäuden: Abend, Zeile „50-100“, Zeichen „o“. -/
example : zulassungZeit .hoch ⟨⟨2027, 1, 5⟩, 20, false, false, false⟩ 6000 = .mitLaermminderung := by decide

/-- Dieselbe Arbeit um 23 Uhr: Nacht, Zeile „50-100“, Zeichen „-“. -/
example : zulassungZeit .hoch ⟨⟨2027, 1, 5⟩, 23, false, false, false⟩ 6000 = .nurAusnahme := by decide

/-- Die Maßnahmen entfallen, wenn keine Personen dauerhaft dort wohnen (§ 5). -/
example : mitKeinePersonen Wertung.ja .mitLaermminderung = .uneingeschraenkt := by decide

example : mitKeinePersonen Wertung.offen .nurAusnahme = .offen := by decide

/-- Die Stunden an den Rändern der Spalten: Werktag 5 und 6 Uhr, 18 und 19 Uhr, 21 und 22 Uhr. -/
example : werktagSpalte 5 = .nacht ∧ werktagSpalte 6 = .tag ∧ werktagSpalte 18 = .tag ∧ werktagSpalte 19 = .abend ∧
    werktagSpalte 21 = .abend ∧ werktagSpalte 22 = .nacht := by decide

/-- Samstag: 14 und 15 Uhr, 19 Uhr, 22 Uhr (nicht im Text). -/
example : samstagSpalte 14 = some .tag ∧ samstagSpalte 15 = some .abend ∧ samstagSpalte 19 = some .nacht ∧
    samstagSpalte 22 = none := by decide

/-- Nach dem Stichtag, am Dienstag, dem 20. Dezember 2016, gilt die Verordnung (Abstand 60 m, Tagesstunden). -/
example : ergebnis true true .hoch ⟨⟨2016, 12, 20⟩, 10, false, false, false⟩ 6000 .nein .nein .nein = some .uneingeschraenkt := by decide

/-- **Samstag um 15 Uhr gilt die Abendspalte, am Freitag die Tagesspalte** (75 m, Wohngebäude; 8. und 9. Jänner 2027). -/
theorem samstag_nachmittag :
    zulassungZeit .hoch ⟨⟨2027, 1, 9⟩, 15, false, false, false⟩ 7500 = .mitLaermminderung ∧
    zulassungZeit .hoch ⟨⟨2027, 1, 8⟩, 15, false, false, false⟩ 7500 = .uneingeschraenkt := by
  decide

end AustrianLawLean.TirBLV.Bauzeiten
