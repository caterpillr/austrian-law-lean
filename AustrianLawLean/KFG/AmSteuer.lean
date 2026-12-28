import AustrianLawLean.Grundlagen.Wertung

/-!
# Am Steuer: Handy, Lenkrad, Driften, Lärm, Motor laufen lassen, Aussteigen (§ 102 Abs 3, 3c, 4 und 6 bis 8 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 102 (`NOR40279609`).

* **Handy:** Während der Fahrt darf man nur mit Freisprecheinrichtung telefonieren. Als Navi darf es verwendet werden, wenn es befestigt ist. Alles andere ist verboten, etwa Nachrichten lesen, auch wenn das Handy in der Halterung steckt.
* **Aufheben und in die Halterung stecken** ist keine verbotene Verwendung.
* **Lenkrad:** mindestens eine Hand.
* **Driften, Wheelie, absichtlich durchdrehende Reifen:** verboten. Die Polizei darf die Weiterfahrt für höchstens 72 Stunden unterbinden, wenn eine Wiederholung zu erwarten ist.
* **Motor warmlaufen lassen:** immer vermeidbar und daher verboten.
* **Aussteigen:** Motor abstellen und das Fahrzeug gegen Unbefugte sichern, wenn man es nicht mehr überwachen kann.
* **Seit wann:** § 102 gilt in dieser Fassung seit 1. Oktober 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze). VwGH: `KFG 1967 §102 Abs3` 29 Treffer, alle gelesen; `§102 Abs4` 24, davon die 20 neuesten gelesen; `§102 Abs6` 10, alle gelesen; `§102 Abs3a` keine.

* **VwGH Ra 2023/11/0101, 29. 8. 2023** (`ECLI:AT:VWGH:2023:RA2023110101.L01`): »nicht jegliches Anfassen bzw. Ergreifen eines Mobiltelefons« ist verboten. Es kommt darauf an, ob man eine Funktion des Geräts nutzt, etwa im Internet surft oder Nachrichten liest. Ebenso Ra 2023/11/0133 (12. 6. 2025): Ein hinuntergefallenes Handy aufheben und in die Halterung stecken ist erlaubt.
* **VwGH 2012/02/0070, 28. 3. 2014** (`ECLI:AT:VWGH:2014:2012020070.X02`): Wer auf der Fahrbahn »nur kurzfristig verkehrsbedingt« wartet, etwa den Gegenverkehr ab, und dabei voll aufmerksam sein muss, darf nicht ohne Freisprecheinrichtung telefonieren. Das Verbot soll Ablenkung »während seiner Teilnahme am Verkehr« verhindern (`.X01`).
* **VwGH Ra 2025/11/0018, 1. 7. 2025** (`ECLI:AT:VWGH:2025:RA2025110018.L01`): Ein nicht befestigtes Handy als Navi zu nutzen ist verboten.
* **VwGH Ra 2023/02/0175, 22. 11. 2023** (`ECLI:AT:VWGH:2023:RA2023020175.L01`): Das bloße Halten ist dann strafbar, »wenn mit dem Halten eine Verwendung verbunden ist«.
* **VwGH Ra 2018/11/0220, 15. 11. 2018** (`ECLI:AT:VWGH:2018:RA2018110220.L01`): Mit dem Motorrad absichtlich nur auf dem Hinterrad zu fahren widerspricht seiner Eigenart.
* **VwGH Ra 2026/02/0117, 29. 6. 2026** (`ECLI:AT:VWGH:2026:RA2026020117.L01`): Es ist gleichgültig, durch welche eingebauten Einrichtungen das verbotene Fahrverhalten entsteht.
* **VwGH 88/02/0123, 16. 11. 1988** (`ECLI:AT:VWGH:1988:1988020123.X04`): Kein ungebührlicher Lärm, wenn man so fährt, wie es im Straßenverkehr üblich ist. Kommt der Lärm von einem Defekt, gilt § 102 Abs 1 (`.X01`).
* **VwGH 95/03/0083, 14. 5. 1997** (`ECLI:AT:VWGH:1997:1995030083.X01`): Wer das Auto verlässt, muss jede zumutbare Sicherung treffen. Den Schlüssel stecken zu lassen ist verboten, »selbst wenn sich Sicherheitswacheorgane in der Nähe des Fahrzeuges befinden«.
* **VwGH 0327/72, 3. 11. 1972** (`ECLI:AT:VWGH:1972:1972000327.X01`): Wer den Zündschlüssel abzieht, schafft ein beträchtliches Hindernis für Unbefugte. Es darf aber kein zweiter Schlüssel im Auto sein.

## Zweifel

* **Handy an der roten Ampel oder im Stau:** Das Verbot gilt »während des Fahrens«. Beim kurzen Warten auf den Gegenverkehr gilt es (VwGH 2012/02/0070). Zur roten Ampel und zum Stau sagen die gelesenen Rechtssätze nichts. Ergebnis `offen`. Der Zweck des Verbots spricht auch dort dafür.
* **Hände weg vom Lenkrad mit Assistenzsystem:** Eine Verordnung nach Abs 3a kann das für bestimmte Systeme erlauben. Sie ist hier nicht geprüft, das Ergebnis ist dann `offen`.
* **Aus Gründen der Lage durchdrehende Reifen** (Glatteis, Notbremsung) nimmt Abs 3c Z 1 und 2 aus. Ob ein Fall so liegt, ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 10011384/p102/abs3/satz6: Verordnung über Freisprecheinrichtungen.
* @nicht-modelliert 10011384/p102/abs3/satz7: Produktsicherheit der Freisprecheinrichtung.
* @nicht-modelliert 10011384/p102/abs3a: Verordnung über Tests mit automatisierten Fahrzeugen.
* Strafen: `KFG.Strafen` (Handy: 100 Euro an Ort und Stelle, sonst bis 140 Euro). Nachschulung im Probeführerschein: `FSG.Probezeit4`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 102 Abs 3, 3c, 4, 6 bis 8 KFG: Handy am Steuer, Hand am Lenkrad, Driften und Wheelie, Warmlaufenlassen, Fahrzeug verlassen und sichern, Unfall dem Halter melden | `handy_am_steuer`, `driften_nie_erlaubt`, `warmlaufen_verboten`

namespace AustrianLawLean.KFG.AmSteuer

open Grundlagen.Wertung (Wertung)

inductive Bewegung where
  | faehrt
  /-- Ganz kurzer Halt, der volle Aufmerksamkeit verlangt, etwa um den Gegenverkehr abzuwarten. -/
  | wartetAufmerksam
  /-- Halt bei Rot oder im Stau. -/
  | wartet
  | geparkt
  deriving DecidableEq, Repr

inductive Handynutzung where
  | telefonierenMitFreisprecheinrichtung
  | telefonierenOhneFreisprecheinrichtung
  /-- Als Navi, im Wageninneren befestigt. -/
  | naviBefestigt
  /-- Als Navi in der Hand oder lose im Auto. -/
  | naviLose
  /-- Nachrichten lesen oder schreiben, surfen, filmen, Musik auswählen, auch in der Halterung. -/
  | andereFunktion
  /-- Nur aufheben, weglegen oder in die Halterung stecken, ohne eine Funktion zu nutzen. -/
  | nurAngreifen
  deriving DecidableEq, Repr

/-- § 102 Abs 3 Satz 5: Darf der Lenker das Handy so verwenden?
    * @key 10011384/p102/abs3/satz5 -/
def handyErlaubt (b : Bewegung) (n : Handynutzung) : Wertung :=
  match n with
  | .telefonierenMitFreisprecheinrichtung | .naviBefestigt | .nurAngreifen => .ja
  | .telefonierenOhneFreisprecheinrichtung | .naviLose | .andereFunktion =>
    match b with
    | .faehrt | .wartetAufmerksam => .nein
    | .wartet => .offen
    | .geparkt => .ja

/-- § 102 Abs 3 Satz 1 bis 3: Darf man so fahren? `haende`: Hände am Lenkrad. `vertraut`: Man kennt die Bedienung des Fahrzeugs. `besondersVorsichtig`: Man fährt deshalb besonders vorsichtig. `erlaubtesSystem`: Ein Assistenzsystem lenkt und eine Verordnung lässt dafür Ausnahmen zu.
    * @key 10011384/p102/abs3/satz1
    * @key 10011384/p102/abs3/satz2
    * @key 10011384/p102/abs3/satz3 -/
def lenkenRichtig (haende : Nat) (vertraut besondersVorsichtig erlaubtesSystem : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (vertraut || besondersVorsichtig)) (if 1 ≤ haende then .ja else if erlaubtesSystem then .offen else .nein)

/-- Fahrweisen, die Abs 3c nennt. -/
inductive Manoever where
  /-- Reifen nicht nur kurz durchdrehen, blockieren oder schleudern lassen, etwa beim Anfahren mit quietschenden Reifen. -/
  | durchdrehendeReifen
  /-- Nicht alle Räder am Boden, etwa ein Wheelie. -/
  | raederInDerLuft
  /-- Driften oder sich am Stand im Kreis drehen. -/
  | driften
  /-- Die Karosserie oder einzelne Räder mit Pumpen anheben. -/
  | huepfen
  deriving DecidableEq, Repr

/-- § 102 Abs 3 Satz 4 und Abs 3c Z 1 bis 4: Ist das Manöver verboten? `durchLageBedingt`: Die Verkehrssituation führt dazu, etwa Glatteis oder eine Notbremsung.
    * @key 10011384/p102/abs3/satz4
    * @key 10011384/p102/abs3c/satz1
    * @key 10011384/p102/abs3c/z1
    * @key 10011384/p102/abs3c/z2
    * @key 10011384/p102/abs3c/z3
    * @key 10011384/p102/abs3c/z4 -/
def manoeverVerboten (m : Manoever) (durchLageBedingt : Wertung) : Wertung :=
  match m with
  | .durchdrehendeReifen | .raederInDerLuft => Wertung.nicht durchLageBedingt
  | .driften | .huepfen => .ja

/-- § 102 Abs 3c letzter Satzteil: Darf die Polizei die Weiterfahrt jetzt unterbinden, etwa die Schlüssel abnehmen? `wahrgenommen`: Sie hat das verbotene Manöver selbst gesehen. `wiederholung`: Nach der Lage vor Ort ist eine Wiederholung oder Fortsetzung zu erwarten. `stunden`: seit Beginn der Maßnahme.
    * @key 10011384/p102/abs3c/s1/satz1
    * @key 10011384/p102/abs3c/s1/satz2 -/
def weiterfahrtUnterbinden (m : Manoever) (durchLageBedingt : Wertung) (wahrgenommen : Bool) (wiederholung : Wertung) (stunden : Nat) : Wertung :=
  if 72 < stunden then .nein else Wertung.und (manoeverVerboten m durchLageBedingt) (Wertung.und (Wertung.ofBool wahrgenommen) wiederholung)

/-- Woher Lärm oder Abgase kommen. -/
inductive Belastung where
  /-- Motor am Stand warmlaufen lassen. -/
  | warmlaufen
  /-- Kühlung der Ladung auf Raststationen und Rastplätzen mit Verbrennungsmotor. `stromanschluss`: Ein freier Anschluss ist da und das Fahrzeug kann ihn nutzen. -/
  | ladungKuehlen (stromanschluss : Bool)
  /-- Lärm, Rauch, Geruch oder Abgase. `vermeidbar`: mehr, als bei ordentlichem Zustand und sachgemäßem Betrieb nötig ist. -/
  | sonst (vermeidbar : Wertung)
  deriving DecidableEq, Repr

/-- § 102 Abs 4 Satz 1, 3 und 4: Ist die Belastung verboten?
    * @key 10011384/p102/abs4/satz1
    * @key 10011384/p102/abs4/satz3
    * @key 10011384/p102/abs4/satz4 -/
def belastungVerboten (b : Belastung) : Wertung :=
  match b with
  | .warmlaufen => .ja
  | .ladungKuehlen s => if s then .ja else .offen
  | .sonst v => v

/-- Warum das Fahrzeug steht. -/
inductive Halt where
  /-- Anhalten in einem Tunnel. -/
  | tunnel
  /-- Der Lenker geht weg. `ueberwachbar`: Er kann das Fahrzeug weiter überwachen. -/
  | lenkerWeg (ueberwachbar : Bool)
  deriving DecidableEq, Repr

/-- § 102 Abs 4 Satz 2, Abs 6: Muss der Motor aus sein? `treibtMaschine`: Er treibt auch andere Maschinen an, etwa einen Kran.
    * @key 10011384/p102/abs4/satz2 -/
def motorAbstellen (h : Halt) (treibtMaschine : Bool) : Bool :=
  !treibtMaschine && match h with
    | .tunnel => true
    | .lenkerWeg ueberwachbar => !ueberwachbar

/-- § 102 Abs 6: Hat der Lenker das Fahrzeug richtig verlassen? `gesichert`: Unbefugte müssten ein beträchtliches Hindernis überwinden, etwa ein versperrtes Auto ohne Schlüssel darin.
    * @key 10011384/p102/abs6 -/
def richtigVerlassen (ueberwachbar motorAus treibtMaschine : Bool) (gesichert : Wertung) : Wertung :=
  if ueberwachbar then .ja else Wertung.und (Wertung.ofBool (motorAus || !motorAbstellen (.lenkerWeg false) treibtMaschine)) gesichert

/-- § 102 Abs 7: Muss der Lenker einen Unfall unverzüglich dem Zulassungsbesitzer melden? Bei einem Mietwagen dem Mieter (§ 103a Abs 1 Z 1). `eigenesAuto`, `eigenerAnhaenger`: Er ist selbst Zulassungsbesitzer; ohne Anhänger `none`.
    * @key 10011384/p102/abs7 -/
def unfallMelden (eigenesAuto : Bool) (eigenerAnhaenger : Option Bool) : Bool := !eigenesAuto || eigenerAnhaenger == some false

/-- § 102 Abs 8: Darf der Lenker jemand anderen fahren lassen? Bei einem Mietwagen entscheidet der Mieter. Der andere braucht außerdem den richtigen Führerschein.
    * @key 10011384/p102/abs8 -/
def weitergeben (eigenesAuto zustimmung : Bool) : Bool := eigenesAuto || zustimmung

/-! ### Sätze -/

/-- **Handy während der Fahrt:** Erlaubt sind Freisprechen, das befestigte Navi und bloßes Angreifen, sonst nichts. Dasselbe gilt, während man kurz den Gegenverkehr abwartet. -/
theorem handy_am_steuer (n : Handynutzung) :
    (handyErlaubt .faehrt n = .ja ↔ n = .telefonierenMitFreisprecheinrichtung ∨ n = .naviBefestigt ∨ n = .nurAngreifen) ∧ handyErlaubt .wartetAufmerksam n = handyErlaubt .faehrt n := by
  cases n <;> decide

/-- **Handy an der Ampel und geparkt:** Im geparkten Auto ist alles erlaubt, bei Rot ist es für die verbotenen Nutzungen `offen`. -/
theorem handy_ampel :
    (∀ n, handyErlaubt .geparkt n = .ja) ∧ handyErlaubt .wartet .andereFunktion = .offen ∧ handyErlaubt .wartet .telefonierenOhneFreisprecheinrichtung = .offen ∧ handyErlaubt .wartet .naviLose = .offen ∧ handyErlaubt .wartet .naviBefestigt = .ja ∧
    handyErlaubt .faehrt .naviLose = .nein ∧ handyErlaubt .faehrt .andereFunktion = .nein ∧ handyErlaubt .faehrt .telefonierenOhneFreisprecheinrichtung = .nein := by
  refine ⟨fun n => by cases n <;> rfl, by decide⟩

/-- **Eine Hand am Lenkrad** genügt. Wer das Auto noch nicht kennt, muss besonders vorsichtig fahren. -/
theorem lenkrad_eine_hand :
    lenkenRichtig 1 true false false = .ja ∧ lenkenRichtig 0 true false false = .nein ∧ lenkenRichtig 0 true false true = .offen ∧ lenkenRichtig 2 false false false = .nein ∧ lenkenRichtig 2 false true false = .ja := by decide

/-- **Driften und »Hüpfen«** sind auf Straßen mit öffentlichem Verkehr immer verboten, auch wenn sie leer sind. Durchdrehende Reifen und Räder in der Luft nur, wenn die Lage sie nicht erklärt. -/
theorem driften_nie_erlaubt :
    (∀ w, manoeverVerboten .driften w = .ja ∧ manoeverVerboten .huepfen w = .ja) ∧ manoeverVerboten .raederInDerLuft .nein = .ja ∧ manoeverVerboten .durchdrehendeReifen .nein = .ja ∧ manoeverVerboten .durchdrehendeReifen .ja = .nein ∧ manoeverVerboten .raederInDerLuft .offen = .offen := by
  refine ⟨fun w => ⟨rfl, rfl⟩, by decide⟩

/-- **72 Stunden:** So lange darf die Polizei die Weiterfahrt höchstens unterbinden, und nur wenn sie das Manöver gesehen hat und eine Wiederholung zu erwarten ist. -/
theorem weiterfahrt_72_stunden :
    weiterfahrtUnterbinden .driften .nein true .ja 0 = .ja ∧ weiterfahrtUnterbinden .driften .nein true .ja 72 = .ja ∧ weiterfahrtUnterbinden .driften .nein true .ja 73 = .nein ∧ weiterfahrtUnterbinden .driften .nein false .ja 0 = .nein ∧
    weiterfahrtUnterbinden .driften .nein true .nein 0 = .nein ∧ weiterfahrtUnterbinden .driften .nein true .offen 0 = .offen ∧ weiterfahrtUnterbinden .durchdrehendeReifen .ja true .ja 0 = .nein := by decide

/-- **Warmlaufenlassen** ist immer eine vermeidbare Luftverunreinigung. -/
theorem warmlaufen_verboten :
    belastungVerboten .warmlaufen = .ja ∧ belastungVerboten (.ladungKuehlen true) = .ja ∧ belastungVerboten (.ladungKuehlen false) = .offen ∧ belastungVerboten (.sonst .nein) = .nein := by decide

/-- **Motor aus:** im Tunnel beim Anhalten sofort und beim Weggehen, wenn man das Fahrzeug nicht mehr überwachen kann. -/
theorem motor_abstellen :
    motorAbstellen .tunnel false = true ∧ motorAbstellen .tunnel true = false ∧ motorAbstellen (.lenkerWeg false) false = true ∧ motorAbstellen (.lenkerWeg true) false = false ∧
    richtigVerlassen false true false .ja = .ja ∧ richtigVerlassen false false false .ja = .nein ∧ richtigVerlassen false false true .ja = .ja ∧ richtigVerlassen false true false .nein = .nein ∧ richtigVerlassen true false false .nein = .ja := by decide

/-- **Geborgtes Auto:** Einen Unfall muss man dem Halter sofort melden, und ohne seine Zustimmung darf niemand anderer fahren. -/
theorem geborgtes_auto :
    unfallMelden false none = true ∧ unfallMelden true none = false ∧ unfallMelden true (some false) = true ∧ unfallMelden true (some true) = false ∧ weitergeben false false = false ∧ weitergeben false true = true ∧ weitergeben true false = true := by decide

end AustrianLawLean.KFG.AmSteuer
