import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Zu Fuß unterwegs: Gehsteig, Überqueren, geschlossene Züge (§§ 76, 77, 78 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 76 (`NOR40245688`) und § 78 (`NOR40245691`) in Kraft ab 1. Oktober 2022; § 77 (`NOR12146672`) in Kraft ab 1. Juli 1983.

* **Gehsteig:** Ist einer da und zumutbar, muss man ihn benützen. Sonst geht man auf dem Bankett, zuletzt am äußersten Fahrbahnrand, außerhalb des Ortes grundsätzlich links.
* **Ampel:** Die Fahrbahn darf man nur bei Grün betreten. Wechselt das Licht, während man quert, darf man fertig gehen, bei einer Schutzinsel nur bis zu dieser.
* **Schutzweg in der Nähe:** Ist er höchstens 25 m entfernt, muss man ihn benützen, außer die Verkehrslage lässt es zweifellos anders zu und kein Fahrzeug wird behindert.
* **Überqueren ohne Ampel:** Man muss gerade hinübergehen und sich vorher vergewissern, dass man niemanden gefährdet, auch auf dem Schutzweg. Den Schutzweg darf man außerdem nicht unmittelbar vor einem herannahenden Fahrzeug überraschend betreten.
* **Haltestelle:** Zur Straßenbahn darf man erst auf die Fahrbahn, wenn sie eingefahren ist, zum Bus erst, wenn er steht.
* **Umzüge** gehen auf der Fahrbahn, Kindergruppen nur, wenn es keinen Gehsteig, Gehweg und kein Bankett gibt.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §76“, „StVO §77“, „StVO §78“ und nach einzelnen Absätzen; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

*Gehen (§ 76 Abs 1, 2)*

* **VwGH Ra 2025/02/0053** (`ECLI:AT:VWGH:2026:RA2025020053.L07`): Ob eine Fläche ein Gehsteig ist, hängt nicht von ihrer Breite ab; benützen muss man sie nur, »wenn dies auch zumutbar ist«.
* **VwGH Ro 2023/02/0001** (`ECLI:AT:VWGH:2025:RO2023020001.J04`): Wer einen Rollstuhl mit eigener Kraft bewegt oder geschoben wird, ist wie ein Fußgänger zu behandeln. Der selbstfahrende Rollstuhl fällt nicht darunter (`ECLI:AT:VWGH:2025:RO2023020001.J05`).
* **OGH RS0073316** (`ECLI:AT:OGH0002:1967:RS0073316`): Ein mit Gras bewachsener Streifen neben der Fahrbahn ist »kein Bankett«.
* **OGH RS0134301** (`ECLI:AT:OGH0002:2023:RS0134301`): Auf einem Privatweg für Radfahrer und Fußgänger muss man nicht am äußersten Rand gehen.
* **OGH 8 Ob 55/87** (Dokumentnummer `JJR_19880301_OGH0002_0080OB00055_8700000_003`): Rechts ausweichen und links vorgehen gilt für alle Fußgänger. Nebeneinander zu gehen ist auch auf schmalen Gehsteigen nicht allgemein verboten.

*Überqueren (§ 76 Abs 3 bis 6)*

* **OGH 2 Ob 111/76** (Dokumentnummer `JJR_19760624_OGH0002_0020OB00111_7600000_002`): Unmittelbar vor einem Fahrzeug heißt so knapp, dass ein vorschriftsmäßig und aufmerksam fahrender Lenker nicht mehr rechtzeitig anhalten kann. **RS0075009** (`ECLI:AT:OGH0002:1976:RS0075009`): Überraschend heißt, dass andere »nicht damit rechnen konnten« und nicht mehr reagieren konnten.
* **OGH RS0134032** (`ECLI:AT:OGH0002:2022:RS0134032`): Auch bevor man einen Geh- und Radweg quert, muss man sich vergewissern, dass man niemanden gefährdet.
* **OGH RS0075656** (`ECLI:AT:OGH0002:1960:RS0075656`): In der Straßenmitte muss man noch einmal nach rechts schauen und stehen bleiben, wenn ein Fahrzeug zu nahe ist. **RS0075672** (`ECLI:AT:OGH0002:1975:RS0075672`): Man muss »in angemessener Eile« gehen; das stand bis 30. September 2022 ausdrücklich in § 76 Abs 5, seither nicht mehr.
* **OGH RS0075504** (`ECLI:AT:OGH0002:1968:RS0075504`): Wer aus dem Auto steigt und auf der Fahrbahn geht, ist Fußgänger.

*Geschlossene Züge (§ 77)*

* **OGH 2 Ob 17/98h** (Dokumentnummern `JJR_19980212_OGH0002_0020OB00017_98H0000_001`, `JJR_19980212_OGH0002_0020OB00017_98H0000_002` und `JJR_19980212_OGH0002_0020OB00017_98H0000_003`), zu einer Wallfahrergruppe: Ein geschlossener Zug braucht eine größere Zahl von Personen und eine äußere Ordnung, aber keine
  militärische Formation. Er muss rechts gehen. Ist er nicht vorschriftsmäßig beleuchtet, verstößt jeder Teilnehmer gegen § 77.

## Befunde

* **26 Meter** (`ueberqueren_beispiele`): Ist der Schutzweg weiter als 25 m weg, muss man ihn nicht benützen.
* **Einzelne gehen links, der Umzug rechts** (`gehen_beispiele`): Auf der Freilandstraße geht man allein grundsätzlich links; für den geschlossenen Zug gilt nach dem OGH das Rechtsfahrgebot.
* **Halbe Straße bei Rot** (`ampelwechsel_beispiele`): Ohne Schutzinsel darf man die Fahrbahn fertig überqueren.
* **Auch am Schutzweg erst schauen** (`ueberqueren_beispiele`): Wer ihn betritt, ohne sich zu vergewissern, verstößt gegen § 76 Abs 4.
* **Straßenbahn und Bus** (`einsteigen_beispiele`): Auf die Fahrbahn darf man bei der Straßenbahn schon, wenn sie noch rollt, beim Bus erst im Stillstand.

## Auslegung

* **Gehsteig vorhanden, aber unzumutbar:** § 76 Abs 1 sagt nicht, wohin man dann ausweicht. Das Modell behandelt ihn, als wäre er nicht da.
* **„unmittelbar … und … überraschend“** (Abs 4 lit b): Beides muss zusammenkommen.
* **Haltestelleninsel (Abs 6):** Ob man auf dem Weg zu ihr den nahen Schutzweg benützen muss, bleibt `offen`. Bis 30. September 2022 sagte der Text ausdrücklich, dass die Erlaubnis dieser Pflicht vorgeht; seither fehlt der Satz. Eine Entscheidung zur neuen Fassung wurde nicht gefunden.
* **Grün blinkend** ist noch „grünes Licht“ im Sinn des Abs 3; es kündigt nur dessen Ende an (§ 38 Abs 6).

## Zeitlicher Bereich

* Bis 30. September 2022 durfte man im Ort ohne nahen Schutzweg grundsätzlich nur an Kreuzungen queren. Seither fehlt diese Regel. Ältere Rechtssätze zu Abs 4 bis 6 zählen die Absätze noch anders. Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Pflichten der Lenker am Schutzweg: `Schutzweg`. Bedeutung der Ampel: `Lichtzeichen`. Fußgänger auf der Autobahn: `Autobahn`. Kinder: § 29a, `BesondereBenuetzer`. Fußgängerzone und Wohnstraße: `Verkehrszonen`.
* @nicht-modelliert p76/abs10: Entfallen.
* @nicht-modelliert p77/abs1/satz4-5: Verweis auf die Fahrregeln und auf Arm- und Lichtzeichen; der Zug wird wie ein Fahrzeug behandelt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76, 77, 78 StVO | `gehen_beispiele`, `stvo_fussgaengergruppe`, `ampel_beispiele`, `ampelwechsel_beispiele`, `ueberqueren_beispiele`, `einsteigen_beispiele`, `absperrung_und_last_beispiele`, `zug_beispiele`, `unter_fussgaengern_beispiele`

namespace AustrianLawLean.StVO.Fussverkehr

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Wo man geht (§ 76 Abs 1 und 2) -/

/-- Teil der Straße, auf dem man gehen muss. -/
inductive Gehort where
  | gehsteigOderGehweg
  | bankett
  /-- Äußerster Fahrbahnrand. -/
  | fahrbahnrand
  /-- Hängt davon ab, ob der Gehsteig zumutbar ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 76 Abs 1 Satz 1 und 2: Wo muss man gehen? `gehsteigZumutbar`: Ein Gehsteig oder Gehweg ist da und seine Benützung zumutbar.
    * @key p76/abs1/satz1 -/
def gehort (gehsteigZumutbar : Wertung) (bankettVorhanden : Bool) : Gehort :=
  match gehsteigZumutbar with
  | ja => .gehsteigOderGehweg
  | nein => if bankettVorhanden then .bankett else .fahrbahnrand
  | Wertung.offen => .offen

/-- § 76 Abs 1 Satz 2 letzter Halbsatz: Muss man links gehen? Auf Freilandstraßen, wenn man auf dem Bankett oder am Fahrbahnrand geht und es zumutbar ist.
    * @key p76/abs1/satz2 -/
def linksGehen (o : Gehort) (freiland : Bool) (zumutbar : Wertung) : Wertung :=
  match o with
  | .bankett | .fahrbahnrand => und (ofBool freiland) zumutbar
  | .gehsteigOderGehweg => nein
  | .offen => und (und (ofBool freiland) zumutbar) Wertung.offen

/-- Rollstuhl. -/
inductive Rollstuhl where
  /-- Von Hand bewegt oder geschoben: gilt als Fußgänger. -/
  | muskelkraft
  | selbstfahrend
  deriving DecidableEq, Repr

/-- § 76 Abs 1 Satz 3: Darf man mit dem Rollstuhl auf Gehsteig, Gehweg und in der Fußgängerzone fahren? Mit dem selbstfahrenden in Schrittgeschwindigkeit; mit dem anderen ist man Fußgänger (VwGH Ro 2023/02/0001).
    * @key p76/abs1/satz3 -/
def rollstuhlAmGehsteig (r : Rollstuhl) (schrittgeschwindigkeit : Bool) : Bool := r == .muskelkraft || schrittgeschwindigkeit

/-- Befund: Ist kein Gehsteig da, geht man auf dem Bankett, sonst am Fahrbahnrand; auf der Freilandstraße links. -/
theorem gehen_beispiele :
    gehort ja true = .gehsteigOderGehweg ∧ gehort nein true = .bankett ∧ gehort nein false = .fahrbahnrand ∧ gehort Wertung.offen true = .offen ∧
    linksGehen .fahrbahnrand true ja = ja ∧ linksGehen .bankett true nein = nein ∧ linksGehen .bankett true ja = ja ∧ linksGehen .fahrbahnrand false ja = nein ∧ linksGehen .gehsteigOderGehweg true ja = nein ∧
    linksGehen .offen true ja = Wertung.offen ∧ linksGehen .offen false ja = nein ∧ linksGehen .offen true nein = nein ∧
    rollstuhlAmGehsteig .muskelkraft false = true ∧ rollstuhlAmGehsteig .selbstfahrend true = true ∧ rollstuhlAmGehsteig .selbstfahrend false = false := by
  decide

/-- Auf welcher Seite Fußgänger einander begegnen. -/
inductive Seite where
  | rechts
  | links
  deriving DecidableEq, Repr

/-- § 76 Abs 2: Weicht man richtig aus und geht richtig vor? Nur wenn die Umstände es erfordern: rechts ausweichen (`vorgehen = false`), links vorgehen (`vorgehen = true`). -/
def ausweichenRichtig (umstaendeErfordern : Wertung) (vorgehen : Bool) (s : Seite) : Wertung := oder (nicht umstaendeErfordern) (ofBool (s == (if vorgehen then .links else .rechts)))

/-- § 76 Abs 2: Verhält sich die Gruppe richtig? Sie darf niemanden gefährden oder behindern und muss richtig ausweichen.
    * @key p76/abs2 -/
def gruppeRichtig (gefaehrdet behindert ausgewichen : Wertung) : Wertung := und (nicht (oder gefaehrdet behindert)) ausgewichen

/-- Befund: Nebeneinander zu gehen ist erst verboten, wenn es andere gefährdet oder behindert. -/
theorem stvo_fussgaengergruppe :
    ausweichenRichtig ja false .rechts = ja ∧ ausweichenRichtig ja false .links = nein ∧ ausweichenRichtig ja true .links = ja ∧ ausweichenRichtig ja true .rechts = nein ∧ ausweichenRichtig nein false .links = ja ∧
    gruppeRichtig nein nein ja = ja ∧ gruppeRichtig ja nein ja = nein ∧ gruppeRichtig nein ja ja = nein ∧ gruppeRichtig nein nein nein = nein := by
  decide

/-! ## Überqueren mit Ampel oder Verkehrsposten (§ 76 Abs 3) -/

/-- Was für den Fußgänger maßgeblich ist. -/
inductive Zeichen where
  /-- Eigene Fußgängerampel. -/
  | fussgaengerampel (gruen : Bool)
  /-- Nur Zeichen für den Fahrzeugverkehr: Auf der Fahrbahn, die man queren will, gilt „Halt“ (`true`) oder nicht. -/
  | fahrzeugeHalt (halt : Bool)
  /-- Gelbes, nicht blinkendes Licht. -/
  | gelb
  /-- Der Verkehrsposten hält einen Arm senkrecht nach oben. -/
  | armNachOben
  deriving DecidableEq, Repr

/-- § 76 Abs 3 Satz 1 bis 3: Darf man die Fahrbahn betreten?
    * @key p76/abs3/satz1
    * @key p76/abs3/satz2
    * @key p76/abs3/satz3 -/
def betretenErlaubt : Zeichen → Bool
  | .fussgaengerampel gruen => gruen
  | .fahrzeugeHalt halt => halt
  | .gelb | .armNachOben => false

/-- Befund: Ohne eigene Fußgängerampel richtet man sich nach der Ampel für die Fahrzeuge auf der Fahrbahn, die man quert: Dort muss „Halt“ gelten. -/
theorem ampel_beispiele :
    betretenErlaubt (.fussgaengerampel true) = true ∧ betretenErlaubt (.fussgaengerampel false) = false ∧ betretenErlaubt (.fahrzeugeHalt true) = true ∧ betretenErlaubt (.fahrzeugeHalt false) = false ∧
    betretenErlaubt .gelb = false ∧ betretenErlaubt .armNachOben = false := by
  decide

/-- Wie weit man nach dem Wechsel des Zeichens noch gehen darf. -/
inductive Weitergehen where
  | bisAufDieAndereSeite
  | bisZurSchutzinsel
  /-- Nicht geregelt, weil man die Fahrbahn schon verbotenerweise betreten hat. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 76 Abs 3 Satz 4: Das Zeichen wechselt, während man auf der Fahrbahn ist. `schutzinselVorAus`: Auf dem restlichen Weg liegt eine Schutzinsel.
    * @key p76/abs3/satz4 -/
def nachWechsel (richtigBetreten schutzinselVorAus : Bool) : Weitergehen := if !richtigBetreten then .nichtGeregelt else if schutzinselVorAus then .bisZurSchutzinsel else .bisAufDieAndereSeite

/-- Befund: Wer bei Grün losgegangen ist, darf bei Rot fertig gehen, aber nicht über die Schutzinsel hinaus. -/
theorem ampelwechsel_beispiele :
    nachWechsel true false = .bisAufDieAndereSeite ∧ nachWechsel true true = .bisZurSchutzinsel ∧ nachWechsel false false = .nichtGeregelt := by
  decide

/-! ## Überqueren ohne Ampel (§ 76 Abs 4 bis 6) -/

/-- Umstände beim Überqueren an einer Stelle ohne Ampel und Verkehrsposten. -/
structure Querung where
  /-- Entfernung zum nächsten Schutzweg in Zentimetern; `some 0`: Man geht auf ihm. `none`: Es gibt keinen. -/
  schutzwegCm : Option Nat
  /-- Auf geradem Weg. -/
  gerade : Bool
  /-- Vor dem Betreten vergewissert, dass man sich und andere nicht gefährdet und niemanden übermäßig behindert. -/
  vergewissert : Bool
  /-- Das Fahrzeug ist so nahe, dass es nicht mehr rechtzeitig anhalten kann. -/
  unmittelbarVorFahrzeug : Wertung
  /-- Der Lenker konnte damit nicht rechnen. -/
  ueberraschend : Wertung
  /-- Die Verkehrslage lässt das Überqueren neben dem Schutzweg zweifellos zu. -/
  verkehrslageZweifellos : Wertung
  behindertFahrzeuge : Wertung
  /-- Der Weg führt zu einer Haltestelleninsel oder von ihr weg. -/
  haltestelleninsel : Bool
  deriving DecidableEq, Repr

/-- § 76 Abs 5 und 6: Muss man zum Schutzweg gehen? Er ist da oder höchstens 25 m entfernt, und die Ausnahme des Abs 5 gilt nicht. Auf dem Weg zu einer Haltestelleninsel ist es `offen`.
    * @key p76/abs5
    * @key p76/abs6 -/
def Querung.schutzwegPflicht (q : Querung) : Wertung :=
  match q.schutzwegCm with
  | none => nein
  | some cm => und (ofBool (decide (cm ≤ 2500))) (und (nicht (und q.verkehrslageZweifellos (nicht q.behindertFahrzeuge))) (if q.haltestelleninsel then Wertung.offen else ja))

/-- § 76 Abs 4 bis 6: Darf man hier überqueren? Immer auf geradem Weg und nach Vergewissern; am Schutzweg außerdem nicht unmittelbar vor einem Fahrzeug und überraschend, anderswo nur ohne Pflicht zum Schutzweg.
    * @key p76/abs4/satz1
    * @key p76/abs4/lita
    * @key p76/abs4/litb -/
def Querung.erlaubt (q : Querung) : Wertung :=
  und (ofBool (q.gerade && q.vergewissert)) (if q.schutzwegCm = some 0 then nicht (und q.unmittelbarVorFahrzeug q.ueberraschend) else nicht q.schutzwegPflicht)

/-- Beispiel: gerader Weg, vergewissert, Schutzweg genau 25 m entfernt, dichter Verkehr. -/
def naherSchutzweg : Querung := ⟨some 2500, true, true, nein, nein, nein, nein, false⟩

/-- Befund: Bei 25 m Entfernung muss man zum Schutzweg, bei mehr nicht. Ist die Straße zweifellos frei, darf man auch daneben queren. Auch auf dem Schutzweg muss man gerade gehen und sich vergewissern, und man darf nicht überraschend unmittelbar vor ein Fahrzeug treten. -/
theorem ueberqueren_beispiele :
    naherSchutzweg.erlaubt = nein ∧ { naherSchutzweg with schutzwegCm := some 2501 }.erlaubt = ja ∧ { naherSchutzweg with schutzwegCm := none }.erlaubt = ja ∧
    { naherSchutzweg with verkehrslageZweifellos := ja }.erlaubt = ja ∧ { naherSchutzweg with verkehrslageZweifellos := ja, behindertFahrzeuge := ja }.erlaubt = nein ∧ { naherSchutzweg with verkehrslageZweifellos := Wertung.offen }.erlaubt = Wertung.offen ∧
    { naherSchutzweg with haltestelleninsel := true }.erlaubt = Wertung.offen ∧ { naherSchutzweg with haltestelleninsel := true, gerade := false }.erlaubt = nein ∧ { naherSchutzweg with haltestelleninsel := true, schutzwegCm := some 2501 }.erlaubt = ja ∧
    { naherSchutzweg with haltestelleninsel := true, verkehrslageZweifellos := ja }.erlaubt = ja ∧
    { naherSchutzweg with schutzwegCm := some 0, vergewissert := false }.erlaubt = nein ∧ { naherSchutzweg with schutzwegCm := some 0, gerade := false }.erlaubt = nein ∧
    { naherSchutzweg with schutzwegCm := none, gerade := false }.erlaubt = nein ∧ { naherSchutzweg with schutzwegCm := none, vergewissert := false }.erlaubt = nein ∧
    { naherSchutzweg with schutzwegCm := some 0 }.erlaubt = ja ∧ { naherSchutzweg with schutzwegCm := some 0, unmittelbarVorFahrzeug := ja, ueberraschend := ja }.erlaubt = nein ∧
    { naherSchutzweg with schutzwegCm := some 0, unmittelbarVorFahrzeug := ja }.erlaubt = ja ∧ naherSchutzweg.schutzwegPflicht = ja := by
  decide

/-! ## Haltestelle, Absperrung, Lasten (§ 76 Abs 7 bis 9) -/

/-- Was das Fahrzeug an der Haltestelle gerade tut. -/
inductive Einfahrt where
  | nochNichtImHaltestellenbereich
  | faehrtImHaltestellenbereich
  | steht
  deriving DecidableEq, Repr

/-- § 76 Abs 7: Darf man die Fahrbahn zum Einsteigen betreten? Bei Schienenfahrzeugen nach dem Einfahren in den Haltestellenbereich, sonst erst im Stillstand.
    * @key p76/abs7 -/
def einsteigenBetreten (schienenfahrzeug : Bool) (e : Einfahrt) : Bool := e == .steht || (schienenfahrzeug && e == .faehrtImHaltestellenbereich)

/-- Befund: Bei der Straßenbahn darf man schon auf die Fahrbahn, wenn sie in den Haltestellenbereich eingefahren ist. -/
theorem einsteigen_beispiele :
    einsteigenBetreten true .faehrtImHaltestellenbereich = true ∧ einsteigenBetreten false .faehrtImHaltestellenbereich = false ∧ einsteigenBetreten false .steht = true ∧ einsteigenBetreten true .steht = true ∧
    einsteigenBetreten true .nochNichtImHaltestellenbereich = false := by
  decide

/-- Umgang mit einer Schranke, einem Absperrseil oder einer Kette. -/
inductive Absperrung where
  | uebersteigen
  | durchschluepfen
  | oeffnen (eigenmaechtig : Bool)
  /-- Außen herumgehen; dazu sagt Abs 8 nichts. -/
  | umgehen
  deriving DecidableEq, Repr

/-- § 76 Abs 8: Ist das verboten? `false` heißt nur, dass Abs 8 es nicht verbietet.
    * @key p76/abs8 -/
def Absperrung.verboten : Absperrung → Bool
  | .uebersteigen | .durchschluepfen => true
  | .oeffnen eigenmaechtig => eigenmaechtig
  | .umgehen => false

/-- § 76 Abs 9: Darf man mit einem Kleinfahrzeug (nicht Kinderwagen oder Rollstuhl) oder als Lastenträger Gehsteig, Gehweg oder Bankett benützen? Wenn der Fußgängerverkehr nicht übermäßig behindert wird. Mit dem Schubkarren im Ort nahe einer Baustelle,
    Landwirtschaft oder einem Garten darf man Gehsteig und Gehweg jedenfalls der Länge nach befahren.
    * @key p76/abs9/satz1
    * @key p76/abs9/satz2 -/
def lastAmGehsteig (uebermaessigBehindert : Wertung) (schubkarrenImOrtNaheBaustelleHofGarten aufBankett : Bool) : Wertung := oder (nicht uebermaessigBehindert) (ofBool (schubkarrenImOrtNaheBaustelleHofGarten && !aufBankett))

/-- Befund: Der Schubkarren nahe der Baustelle darf auf den Gehsteig, auch wenn er stört. -/
theorem absperrung_und_last_beispiele :
    Absperrung.uebersteigen.verboten = true ∧ Absperrung.durchschluepfen.verboten = true ∧ (Absperrung.oeffnen true).verboten = true ∧ (Absperrung.oeffnen false).verboten = false ∧ Absperrung.umgehen.verboten = false ∧
    lastAmGehsteig nein false false = ja ∧ lastAmGehsteig ja false false = nein ∧ lastAmGehsteig ja true false = ja ∧ lastAmGehsteig ja true true = nein := by
  decide

/-! ## Geschlossene Züge (§ 77) -/

/-- § 77 Abs 1 Satz 1 und 2: Muss der geschlossene Zug auf der Fahrbahn gehen? Kinder- und Schülergruppen nur, wenn Gehsteig, Gehweg und Bankett fehlen.
    * @key p77/abs1/satz1
    * @key p77/abs1/satz2 -/
def zugAufFahrbahn (kindergruppe gehsteigGehwegOderBankett : Bool) : Bool := !kindergruppe || !gehsteigGehwegOderBankett

/-- § 77 Abs 1 Satz 3: Ist der Gleichschritt verboten? Über Brücken und Stege.
    * @key p77/abs1/satz3 -/
def gleichschrittVerboten (aufBrueckeOderSteg : Bool) : Bool := aufBrueckeOderSteg

/-- § 77 Abs 2: Wie viele Lampen braucht der Zug an Spitze (weiß) und Ende (rot) je? Bei Dämmerung, Dunkelheit, Nebel oder schlechter Witterung, wenn die sonstige Beleuchtung nicht ausreicht: eine bei einer Reihe, zwei bei mehreren. `none`: hängt von der
    Wertung ab.
    * @key p77/abs2/satz1
    * @key p77/abs2/satz2 -/
def lampenJeEnde (aufFahrbahn : Bool) (dunkelOderSchlechteSicht sonstBeleuchtet : Wertung) (reihen : Nat) : Option Nat :=
  match und (ofBool aufFahrbahn) (und dunkelOderSchlechteSicht (nicht sonstBeleuchtet)) with
  | ja => some (if reihen ≤ 1 then 1 else 2)
  | nein => some 0
  | Wertung.offen => none

/-- § 77 Abs 3: Genügt die Beleuchtung durch mitfahrende Fahrzeuge? Vorne weiß, hinten rot, und das linke Licht in einer Linie mit den links Gehenden.
    * @key p77/abs3/satz1
    * @key p77/abs3/satz2
    * @key p77/abs3/satz3 -/
def fahrzeugeBeleuchten (vorneWeissHintenRot linkesLichtInLinie : Bool) : Bool := vorneWeissHintenRot && linkesLichtInLinie

/-- Befund: Die Schulklasse geht am Gehsteig, der Festzug auf der Fahrbahn. In Zweierreihen braucht der Zug bei Dunkelheit vorne und hinten je zwei Lampen. -/
theorem zug_beispiele :
    zugAufFahrbahn false true = true ∧ zugAufFahrbahn true true = false ∧ zugAufFahrbahn true false = true ∧ gleichschrittVerboten true = true ∧ gleichschrittVerboten false = false ∧
    lampenJeEnde true ja nein 1 = some 1 ∧ lampenJeEnde true ja nein 2 = some 2 ∧ lampenJeEnde true ja ja 2 = some 0 ∧ lampenJeEnde true nein nein 2 = some 0 ∧ lampenJeEnde false ja nein 2 = some 0 ∧
    lampenJeEnde true Wertung.offen nein 2 = none ∧ fahrzeugeBeleuchten true true = true ∧ fahrzeugeBeleuchten true false = false ∧ fahrzeugeBeleuchten false true = false := by
  decide

/-! ## Verhalten unter Fußgängern (§ 78) -/

/-- § 78: Ist das auf Flächen mit Fußgängerverkehr verboten? Andere gefährden, etwa mit scharfen oder spitzen Gegenständen, oder den Fußgängerverkehr mutwillig behindern.
    * @key p78/t1
    * @key p78/lita
    * @key p78/litb -/
def unterFussgaengernVerboten (gefaehrdet behindert mutwillig : Wertung) : Wertung := oder gefaehrdet (und behindert mutwillig)

/-- Befund: Fußgänger nur zu behindern, ohne Mutwillen und ohne Gefahr, verbietet § 78 nicht. -/
theorem unter_fussgaengern_beispiele :
    unterFussgaengernVerboten ja nein nein = ja ∧ unterFussgaengernVerboten nein ja ja = ja ∧ unterFussgaengernVerboten nein ja nein = nein ∧ unterFussgaengernVerboten nein nein ja = nein := by
  decide

end AustrianLawLean.StVO.Fussverkehr
