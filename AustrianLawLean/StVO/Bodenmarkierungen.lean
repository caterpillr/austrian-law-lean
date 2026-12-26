import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Verhalten bei Bodenmarkierungen (§ 9 Abs 1, 3 bis 8 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 9 (`NOR40128456`) in Kraft ab
31. Mai 2011.

* **Sperrlinien** darf man nicht überfahren, Sperrflächen nicht befahren. Liegen Sperr- und Leitlinie nebeneinander, zählt die nähere.
* **Haltelinie:** Bei Rot darf man nur bis zu ihr vorfahren, beim Zeichen „Halt“ muss man an ihr stehen bleiben. Gibt es zwei, dürfen einspurige Fahrzeuge, die sich nach vorne schlängeln dürfen, bis zur vorderen.
* **Richtungspfeile binden:** Wer falsch eingeordnet ist, muss trotzdem dorthin fahren, wohin der Pfeil zeigt.
* **Parkfelder:** Mehrere Motorräder teilen sich ein Autofeld, wenn der Platz reicht.
* **In der Baustelle** gelten nur die vorübergehenden Markierungen.

Das Verhalten vor dem Zebrastreifen (Abs 2) steht in `StVO.Schutzweg`.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §9“; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Die meisten betreffen den Schutzweg (`StVO.Schutzweg`).

* **VwGH 2000/02/0298** (Dokumentnummer `JWR_2000020298_20010420X02`): Die Richtungspfeile können auch das Umkehren verbieten, weil »schon die Einleitung des Umkehrmanövers nicht erlaubt ist«. Siehe `StVO.Fahrmanoever`.
* **VwGH Ra 2020/11/0221** (`ECLI:AT:VWGH:2022:RA2020110221.L02`): Wer in einem langen Autobahntunnel mit Gegenverkehr über eine doppelte Sperrlinie umkehrt, begeht mehrere schwere Verstöße zugleich. Dass damit »besonders gefährlicher Verhältnisse« im Sinn des Führerscheingesetzes vorliegen, ist nach dem VwGH »nicht von der Hand zu weisen«.

## Befunde

* **Wer sich verfährt, muss weiter in die falsche Richtung** (`pfeil_bindet_auch_falsch_eingeordnete`): Im Linksabbiegestreifen geradeaus zu fahren ist verboten, auch wenn frei ist.
* **Zusatzzeichen nur für Rad und Linienbus:** Nur sie kann ein Hinweiszeichen von der Pfeilrichtung befreien, ein Auto nicht.
* **Zwei Haltelinien** (`haltelinie_beispiele`): Nur das einspurige Fahrzeug, das vorfahren darf, kommt bis zur vorderen.

## Auslegung

* **Zwei Haltelinien, andere Fahrzeuge:** Das Gesetz erlaubt nur einspurigen Fahrzeugen die vordere Linie. Das Modell liest daraus, dass für alle anderen die hintere gilt.
* **Einspurige Fahrzeuge im Autofeld:** „Mehrere“ setzt voraus, dass dort noch kein mehrspuriges Fahrzeug steht.

## Zeitlicher Bereich

* § 9 gilt in dieser Fassung seit 31. Mai 2011. Ältere Fassungen rechnet das Modell nicht; eine künftige enthält das RIS nicht.

## Nicht modelliert

* Wie die Markierungen aussehen müssen: § 55, `StVO.Leiteinrichtungen`; Maße in der Bodenmarkierungsverordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 9 Abs 1, 3 bis 8 StVO | `sperrlinie_beispiele`, `haltelinie_beispiele`, `pfeil_bindet_auch_falsch_eingeordnete`

namespace AustrianLawLean.StVO.Bodenmarkierungen

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Sperrlinie und Sperrfläche (Abs 1) -/

/-- Welche Linie oder Fläche der Lenker überfahren will. -/
inductive Markierung where
  /-- Unterbrochene Leitlinie allein. -/
  | leitlinie
  /-- Durchgezogene Sperrlinie allein (§ 55 Abs 2). -/
  | sperrlinie
  /-- Sperrlinie und Leitlinie nebeneinander; `sperrlinieNaeher`: Die Sperrlinie liegt dem eigenen Fahrstreifen näher. -/
  | sperrUndLeitlinie (sperrlinieNaeher : Bool)
  /-- Sperrfläche (§ 55 Abs 4). -/
  | sperrflaeche
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Ist das Überfahren oder Befahren der Markierung verboten? Bei der Doppellinie zählt die dem eigenen Fahrstreifen nähere. `false` heißt nur, dass
    Abs 1 es nicht verbietet.
    * @key p9/abs1/satz1
    * @key p9/abs1/satz2 -/
def ueberfahrenVerboten : Markierung → Bool
  | .leitlinie => false
  | .sperrlinie => true
  | .sperrUndLeitlinie naeher => naeher
  | .sperrflaeche => true

/-- Befund: Liegen Sperr- und Leitlinie nebeneinander, darf nur die Seite hinüber, der die unterbrochene Linie näher liegt. -/
theorem sperrlinie_beispiele :
    ueberfahrenVerboten .sperrlinie = true ∧ ueberfahrenVerboten .leitlinie = false ∧ ueberfahrenVerboten .sperrflaeche = true ∧
    ueberfahrenVerboten (.sperrUndLeitlinie true) = true ∧ ueberfahrenVerboten (.sperrUndLeitlinie false) = false := by
  decide

/-! ## Haltelinie (Abs 3, 4, 4a) -/

/-- Haltelinien vor der Kreuzung. -/
inductive Haltelinien where
  | keine
  | eine
  /-- Zwei parallele Linien; Platz für einspurige Fahrzeuge dazwischen. -/
  | zwei
  deriving DecidableEq, Repr

/-- Was vor der Kreuzung zum Stehenbleiben führt. -/
inductive Grund where
  /-- Geregelte Kreuzung (Ampel, Verkehrsposten), an der angehalten wird. -/
  | geregelteKreuzung
  /-- Vorschriftszeichen „Halt“. -/
  | haltTafel
  deriving DecidableEq, Repr

/-- Welche Haltelinie zählt. -/
inductive Linie where
  /-- Die vom Kreuzungsmittelpunkt weiter entfernte oder die einzige. -/
  | hintereOderEinzige
  /-- Die dem Kreuzungsmittelpunkt nähere. -/
  | vordere
  deriving DecidableEq, Repr

/-- Bis wohin oder wo zu halten ist. -/
inductive Halteort where
  /-- Es darf nur bis zu dieser Linie herangefahren werden (Abs 3). -/
  | heranfahrenBis (l : Linie)
  /-- An dieser Linie ist anzuhalten (Abs 4). -/
  | anhaltenAn (l : Linie)
  /-- § 9 bestimmt keinen Ort. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 9 Abs 3, 4 und 4a: Bis zu welcher Linie darf herangefahren werden (geregelte Kreuzung) oder an welcher ist anzuhalten („Halt“)? Bis zur zweiten Linie
    dürfen nur einspurige Fahrzeuge, die nach § 12 Abs 5 vorfahren dürfen (`vorfahrenNach12Abs5`; dazu `StVO.Fahrordnung`). Bei zwei Linien gilt für alle
    anderen die erste; das ist Lesart, Abs 4a nennt nur die Erlaubnis für einspurige Fahrzeuge.
    * @key p9/abs3
    * @key p9/abs4
    * @key p9/abs4a -/
def halteort (h : Haltelinien) (g : Grund) (einspurig vorfahrenNach12Abs5 : Bool) : Halteort :=
  let linie : Linie := if h == .zwei && einspurig && vorfahrenNach12Abs5 then .vordere else .hintereOderEinzige
  match h, g with
  | .keine, _ => .nichtGeregelt
  | _, .geregelteKreuzung => .heranfahrenBis linie
  | _, .haltTafel => .anhaltenAn linie

/-- Befund: Nur das einspurige Fahrzeug, das vorfahren darf, kommt bis zur vorderen Linie. An der Ampel ist die Linie die Grenze für das Heranfahren, beim Zeichen „Halt“ der Ort, an dem
    man stehen bleiben muss. -/
theorem haltelinie_beispiele :
    halteort .zwei .geregelteKreuzung true true = .heranfahrenBis .vordere ∧ halteort .zwei .geregelteKreuzung false true = .heranfahrenBis .hintereOderEinzige ∧
    halteort .zwei .geregelteKreuzung true false = .heranfahrenBis .hintereOderEinzige ∧ halteort .eine .geregelteKreuzung true true = .heranfahrenBis .hintereOderEinzige ∧
    halteort .eine .haltTafel true true = .anhaltenAn .hintereOderEinzige ∧ halteort .zwei .haltTafel true true = .anhaltenAn .vordere ∧
    halteort .keine .haltTafel true true = .nichtGeregelt ∧ halteort .keine .geregelteKreuzung true true = .nichtGeregelt := by
  decide

/-! ## Einordnen nach Markierungen (Abs 5 und 6) -/

/-- Verhalten auf einem Straßenteil, der für bestimmte Fahrzeugarten markiert ist. -/
inductive Einordnung where
  /-- Die genannte Fahrzeugart muss sich hier einordnen. -/
  | hierEinordnen
  /-- Alle anderen müssen den Straßenteil freihalten. -/
  | freihalten
  deriving DecidableEq, Repr

/-- § 9 Abs 5: Bodenmarkierungen für bestimmte Fahrzeugarten binden beide Seiten: die genannten müssen hin, die anderen müssen freihalten.
    * @key p9/abs5/satz1
    * @key p9/abs5/satz2 -/
def einordnungFahrzeugart (gehoertZurGenanntenArt : Bool) : Einordnung := if gehoertZurGenanntenArt then .hierEinordnen else .freihalten

/-- Fahrtrichtungen eines Richtungspfeils. -/
inductive Richtung where
  | links
  | geradeaus
  | rechts
  deriving DecidableEq, Repr

/-- § 9 Abs 6: Darf aus einem Fahrstreifen mit den Pfeilen `pfeile` in Richtung `r` weitergefahren werden? Nur im Sinn der Pfeile, auch wenn man sich falsch
    eingeordnet hat. Radfahrer und Fahrzeuge des Kraftfahrlinienverkehrs können durch Hinweiszeichen befreit sein (`befreitDurchHinweiszeichen`), sonst
    niemand (`radOderLinienbus`). Eine leere Liste heißt: keine Pfeile, Abs 6 gilt nicht.
    * @key p9/abs6/satz2
    * @key p9/abs6/satz3 -/
def weiterfahrtErlaubt (pfeile : List Richtung) (r : Richtung) (radOderLinienbus befreitDurchHinweiszeichen : Bool) : Bool :=
  pfeile.isEmpty || pfeile.contains r || (radOderLinienbus && befreitDurchHinweiszeichen)

/-- § 9 Abs 6 Satz 1: Hat sich der Lenker richtig eingeordnet? Ohne Pfeile verlangt Abs 6 nichts; die Regeln des § 12 bleiben.
    * @key p9/abs6/satz1 -/
def richtigEingeordnet (pfeile : List Richtung) (absicht : Richtung) : Bool := pfeile.isEmpty || pfeile.contains absicht

/-- Befund: Wer auf dem Linksabbiegestreifen steht, muss links abbiegen, auch wenn er geradeaus wollte. Das Fahrrad und der Linienbus dürfen geradeaus nur mit
    Hinweiszeichen; ein Auto hilft das Zeichen nichts. -/
theorem pfeil_bindet_auch_falsch_eingeordnete :
    weiterfahrtErlaubt [.links] .geradeaus false false = false ∧ weiterfahrtErlaubt [.links] .links false false = true ∧
    weiterfahrtErlaubt [.links, .geradeaus] .geradeaus false false = true ∧ weiterfahrtErlaubt [.rechts] .geradeaus true true = true ∧
    weiterfahrtErlaubt [.rechts] .geradeaus true false = false ∧ weiterfahrtErlaubt [.rechts] .geradeaus false true = false ∧
    weiterfahrtErlaubt [] .geradeaus false false = true ∧
    richtigEingeordnet [.links] .geradeaus = false ∧ richtigEingeordnet [.links] .links = true ∧ richtigEingeordnet [] .links = true ∧
    einordnungFahrzeugart true = .hierEinordnen ∧ einordnungFahrzeugart false = .freihalten := by
  decide

/-! ## Aufstellen und vorübergehende Markierungen (Abs 7 und 8) -/

/-- § 9 Abs 7 Satz 1 und 2: Steht das Fahrzeug so, wie die Bodenmarkierung es vorgibt? Auf einer Fläche für mehrspurige Fahrzeuge dürfen und sollen nach Platz
    mehrere einspurige stehen (`platzReicht`, Wertung); ein zweites mehrspuriges Fahrzeug hat dort keinen Platz.
    * @key p9/abs7/satz1
    * @key p9/abs7/satz2 -/
def dazustellen (einspurig nurEinspurigeSchonDort : Bool) (platzReicht : Wertung) : Wertung := und (ofBool (einspurig && nurEinspurigeSchonDort)) platzReicht

/-- § 9 Abs 8: Welche Markierung gilt, wenn vorübergehende angebracht sind (§ 55 Abs 6 Satz 2)? Nur die vorübergehende.
    * @key p9/abs8 -/
def geltende {α : Type} (dauernd : α) (voruebergehend : Option α) : α := voruebergehend.getD dauernd

/-- Befund: Ein Motorrad darf sich zu einem anderen in das Autofeld stellen, wenn der Platz reicht. In der Baustelle gilt nur die vorübergehende Linie, auch
    wenn sie erlaubt, was die alte verbietet. -/
theorem aufstellen_und_baustelle :
    dazustellen true true ja = ja ∧ dazustellen true true nein = nein ∧ dazustellen true true offen = offen ∧
    dazustellen false true ja = nein ∧ dazustellen true false ja = nein ∧
    ueberfahrenVerboten (geltende .sperrlinie (some .leitlinie)) = false ∧ ueberfahrenVerboten (geltende .sperrlinie none) = true ∧
    ueberfahrenVerboten (geltende .leitlinie (some .sperrlinie)) = true := by
  decide

end AustrianLawLean.StVO.Bodenmarkierungen
