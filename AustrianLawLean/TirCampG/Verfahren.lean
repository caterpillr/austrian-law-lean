import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Campinggesetz 2001 (TirCampG): Anzeigeverfahren, Fristen, Meldepflichten und Untersagung des Betriebes (§ 4 Abs 4, 5, 8 und 9, § 6 Abs 2 lit a, § 9, § 17 Abs 3 und 5)

Fassung: RIS, Landesrecht Tirol, Fassung vom 25. Dezember 2026, CC BY 4.0. Campinggesetz 2001, Tiroler (Gesetzesnummer `20000099`). Dokumentnummern (heute): § 4 `LTI40051520` (seit 16. 11. 2024), § 6 `LTI40051521`, § 9 `LTI40036901` (seit 26. 11. 2014), § 17 `LTI40045717` (seit 26. 3. 2021). Gelesene frühere Fassungen von § 4: `LTI40002804` (ab 1. 6. 2001, zwei Monate), `LTI40036899` (26. 11. 2014 bis 25. 3. 2021, vier Monate), `LTI40045713` (bis 15. 11. 2024, vier Monate).

Zitate (wörtlich):
* **§ 4 Abs 4 TirCampG (Anfang):** „Liegt eine vollständige Anzeige vor, so hat die Behörde innerhalb von vier Monaten“
* **§ 4 Abs 5 TirCampG (Ende):** „so darf es ausgeführt werden.“
* **§ 4 Abs 8 TirCampG (zweiter Satz, Anfang):** „Wird das Vorhaben nicht innerhalb eines Monats nach der Untersagung nachträglich angezeigt oder wird dieses nach Abs. 4 lit. c untersagt“
* **§ 6 Abs 2 lit a TirCampG:** „der Behörde unverzüglich die Aufnahme des Betriebes, die beabsichtigte Unterbrechung des Betriebes für die Dauer von mehr als einem Jahr und die Stilllegung des Betriebes schriftlich anzuzeigen und“
* **§ 9 Abs 1 lit b TirCampG:** „Vorschreibungen in Entscheidungen nach § 4 Abs. 4 lit. b nicht eingehalten werden.“
* **§ 17 Abs 5 TirCampG (Schluss):** „so verlängert sich diese Frist um einen Monat ab dem Ende des Zeitraumes der Fristenhemmung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

* **Frist der Behörde:** nach dem Tag der vollständigen Anzeige: ab 26. November 2014 (LGBl. Nr. 150/2014) vier Monate, davor zwei und ohne Fiktion des § 4 Abs 5. Läuft die Zweimonatsfrist über den 26. November 2014 hinaus, ist offen, welche Dauer gilt (keine Übergangsregel). Vor dem 1. Juni 2001 (§ 18 Abs 1) gilt das Gesetz nicht. Die Übergangsbestimmungen (§ 17) sind gelesen.
* **Betriebsuntersagung (§ 9 Abs 1):** die Fassung ab 26. November 2014; davor `none` (andere Voraussetzungen).
* **Bestandsmeldung (§ 17 Abs 3) und Hemmung (§ 17 Abs 5):** Inkrafttreten des LGBl. Nr. 48/2021 am 26. März 2021.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (LVwG, Suchworte ‚Campinggesetz‘; LVwG Tirol, Norm ‚CampingG Tir 2001 §16‘). Norm ‚CampingG Tir 2001 §4‘ (16 Treffer). **LVwG-2021/22/2370-13, 26. Juli 2022:** Wurde innerhalb der vier Monate untersagt, kann man sich nicht auf § 4 Abs 5 stützen; bestätigt die Verbotsfolge vor Fristablauf. **LVwG-2024/34/1628-15, 23. Juli 2024:** die Monatsfrist des § 4 Abs 8 gilt für Mobilheime sinngemäß, und die nachträgliche Anzeige hängt nicht von ihren Erfolgsaussichten ab. LVwG-2021/22/3270-7 zu § 4 Abs 9 nur im Register gesehen. Zu § 17 Abs 5 nichts gelesen.

## Befunde

* **Schweigen der Behörde erlaubt das Vorhaben (`schweigen_erlaubt`):** Wird die vollständige Anzeige nicht binnen vier Monaten erledigt, darf es ausgeführt werden (§ 4 Abs 5). Vor dem 26. November 2014 gab es diese Regel nicht.
* **Vor Fristende darf nicht begonnen werden (`vorher_verboten`):** außer die Behörde hat vorzeitig zugestimmt oder das Vorhaben zur Kenntnis genommen.
* **Die Frist war bis November 2014 halb so lang, und ihr Ablauf hatte keine angeordnete Folge (`zwei_monate_frueher`).**
* **Eine verspätete Untersagung ist nicht entschieden (`spaete_untersagung`):** Das Gesetz sagt für den Ablauf, dass das Vorhaben ausgeführt werden darf, aber nicht, was ein danach zugestellter Bescheid bewirkt: `offen`.
* **Die Bestandsmeldung endete an einem Sonntag (`meldung_sonntag`):** 26. September 2021; der 27. September ist offen (§ 33 Abs 2 AVG oder keine Verschiebung).

**Annahmen (Lesarten):** (1) Monatsfristen enden am gleich bezeichneten Tag (§ 32 Abs 2 AVG). Fällt dieser auf einen Samstag, Sonntag oder Feiertag, ist offen, ob § 33 Abs 2 AVG die Entscheidungsfrist der Behörde verlängert: beide Enden, dazwischen `offen`. (2) „innerhalb“ der Frist heißt einschließlich des letzten Tages. (3) `erledigtAm` ist der Tag, an dem die Erledigung wirksam (zugestellt) ist. (4) Hemmung: die Tage vom Auftrag bis zum vollständigen Vorliegen; ob beide Randtage zählen, ist offen (zwei Werte), das obere Ende auch nach § 33 Abs 2 AVG verschoben. (5) Die COVID-Fristenunterbrechung 2020 ist nicht berücksichtigt.

## Nicht modelliert

Die Unterlagen nach § 4 Abs 2, 3 und 11, die elektronische Einbringung (§ 4a; nach einer Zurückweisung gemäß § 4a Abs 3 ist die Ausführung `offen`, weil § 4 Abs 5 sie nicht nennt), die Hinterlegung (§ 4 Abs 6), die Herstellung des früheren Zustandes außerhalb der genannten Fälle, § 4 Abs 9 zweiter Satz (Wiederherstellung nach Untersagung eines vorzeitig begonnenen Vorhabens) und Abs 10, die Aufhebung der Untersagung (§ 9 Abs 2) und § 17 Abs 1 und 2; § 7 Abs 1, 2 und 4 sowie §§ 8 und 11 stehen (zum Teil) in `TirCampG.Betrieb`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 4, 5, 8 und 9, § 6 Abs 2, § 9, § 17 Abs 3 und 5 TirCampG | `schweigen_erlaubt`, `vorher_verboten`, `spaete_untersagung`, `meldung_sonntag`, `hemmung_verlaengert_tircamp`

namespace AustrianLawLean.TirCampG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende fristendeAvg33)

/-! ## Die Frist der Behörde (§ 4 Abs 4) -/

/-- Inkrafttreten des Gesetzes (§ 18 Abs 1). -/
def inKraft : Datum := ⟨2001, 6, 1⟩

/-- Seit diesem Tag beträgt die Frist vier Monate (LGBl. Nr. 150/2014). -/
def vierMonateSeit : Datum := ⟨2014, 11, 26⟩

/-- Ein rechnerisches Fristende, mit oder ohne Verschiebung nach § 33 Abs 2 AVG (Annahme 1). -/
def endeMitOderOhne (rechnerisch : Datum) : Ende :=
  Ende.aus rechnerisch.toTag (fristendeAvg33 rechnerisch).toTag

/-- § 4 Abs 4: das Ende der Frist der Behörde nach der vollständigen Anzeige. `none`: vor Inkrafttreten, oder die Zweimonatsfrist läuft über die
    Änderung vom 26. November 2014 (keine Übergangsregel). -/
def behoerdenFrist (vollstaendig : Datum) : Option Ende :=
  if Datum.lt vollstaendig inKraft then none
  else if Datum.lt vollstaendig vierMonateSeit then
    if Datum.lt (Datum.plusMonate vollstaendig 2) vierMonateSeit then some (endeMitOderOhne (Datum.plusMonate vollstaendig 2))
    else none
  else some (endeMitOderOhne (Datum.plusMonate vollstaendig 4))

/-- Was die Behörde bis zum Stichtag zugestellt hat (§ 4 Abs 4 lit a bis c) oder ob sie schwieg. -/
inductive Erledigung where
  | keine
  | kenntnis
  | bescheidMitVorbehalt
  | untersagung
  /-- Zurückweisung der elektronischen Anzeige (§ 4a Abs 3). -/
  | zurueckweisung
  deriving DecidableEq, Repr

/-- Darf das Vorhaben am Stichtag ausgeführt werden? -/
inductive Ausfuehrung where
  | erlaubt
  | verboten
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 4, 5 und 9: die Ausführung am Tag `tag`, für eine am `vollstaendig` vollständige Anzeige. `erledigtAm` ist der Tag der Zustellung der
    Erledigung (nur bei `erledigung ≠ .keine` gelesen). Eine Untersagung innerhalb der Frist verbietet; eine danach zugestellte ist `offen`. Die
    Zustimmung mit Auflagen erlaubt das Vorhaben nur mit den Auflagen (deren Einhaltung nicht geprüft wird). `mobilheime`: die Anzeige betrifft
    auch Mobilheime; war sie am 26. März 2021 anhängig, kann die Frist nach § 17 Abs 5 gehemmt sein (`hemmungsEnde`), und aus dem Schweigen folgt
    nichts (`offen`). Vor dem 26. November 2014 ordnet § 4 keine Folge des Schweigens an: nach Fristablauf `offen`. -/
def ausfuehrung (vollstaendig tag : Datum) (erledigung : Erledigung) (erledigtAm : Datum) (vorzeitigeZustimmung mobilheime : Bool) : Ausfuehrung :=
  match behoerdenFrist vollstaendig with
  | none => .offen
  | some ende =>
    if Datum.lt tag vollstaendig then .verboten
    else if erledigung != .keine && Datum.lt erledigtAm vollstaendig then .offen
    else
      let zugestellt := erledigung != .keine && Datum.le erledigtAm tag
      let ohneErledigung : Ausfuehrung :=
        if vorzeitigeZustimmung then .erlaubt
        else match ende.rechtzeitig tag.toTag with
          | .ja => .verboten
          | .nein =>
            if Datum.lt vollstaendig vierMonateSeit then .offen
            else if mobilheime && Datum.lt vollstaendig ⟨2021, 3, 26⟩ && decide (Datum.toTag ⟨2021, 3, 26⟩ ≤ ende.spaet) then .offen
            else .erlaubt
          | .offen => .offen
      match erledigung with
      | .untersagung =>
        if zugestellt then
          match ende.rechtzeitig erledigtAm.toTag with
          | .ja => .verboten
          | _ => .offen
        else ohneErledigung
      | .kenntnis | .bescheidMitVorbehalt => if zugestellt then .erlaubt else ohneErledigung
      | .zurueckweisung => if zugestellt then .offen else ohneErledigung
      | .keine => ohneErledigung

/-- Anzeige am 2. März 2026 (Montag): die Frist endet am 2. Juli 2026. -/
theorem schweigen_erlaubt :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ .keine ⟨2026, 3, 2⟩ false false = .verboten ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ .keine ⟨2026, 3, 2⟩ false false = .erlaubt := by
  decide +kernel

theorem vorher_verboten :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ .keine ⟨2026, 3, 2⟩ false false = .verboten ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ .keine ⟨2026, 3, 2⟩ true false = .erlaubt ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ .kenntnis ⟨2026, 4, 1⟩ false false = .erlaubt ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ .kenntnis ⟨2026, 4, 1⟩ false false = .verboten ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ .keine ⟨2026, 3, 2⟩ true false = .verboten := by
  decide +kernel

theorem untersagung_in_der_frist :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ .untersagung ⟨2026, 7, 2⟩ false false = .verboten ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ .untersagung ⟨2026, 7, 2⟩ true false = .verboten := by
  decide +kernel

theorem spaete_untersagung :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ .untersagung ⟨2026, 7, 3⟩ false false = .offen ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩ .untersagung ⟨2026, 7, 3⟩ false false = .verboten := by
  decide +kernel

theorem zurueckweisung_offen :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ .zurueckweisung ⟨2026, 5, 4⟩ false false = .offen := by
  decide +kernel

/-- Die Anzeige am 4. März 2026: das rechnerische Ende 4. Juli 2026 ist ein Samstag; am Montag, 6. Juli, ist die Ausführung offen. -/
theorem wochenende_offen :
    ausfuehrung ⟨2026, 3, 4⟩ ⟨2026, 7, 4⟩ .keine ⟨2026, 3, 4⟩ false false = .verboten ∧
      ausfuehrung ⟨2026, 3, 4⟩ ⟨2026, 7, 6⟩ .keine ⟨2026, 3, 4⟩ false false = .offen ∧
      ausfuehrung ⟨2026, 3, 4⟩ ⟨2026, 7, 7⟩ .keine ⟨2026, 3, 4⟩ false false = .erlaubt := by
  decide +kernel

theorem zwei_monate_frueher :
    ausfuehrung ⟨2013, 3, 4⟩ ⟨2013, 5, 4⟩ .keine ⟨2013, 3, 4⟩ false false = .verboten ∧
      ausfuehrung ⟨2013, 3, 4⟩ ⟨2013, 5, 7⟩ .keine ⟨2013, 3, 4⟩ false false = .offen ∧
      ausfuehrung ⟨2015, 3, 4⟩ ⟨2015, 5, 7⟩ .keine ⟨2015, 3, 4⟩ false false = .verboten := by
  decide +kernel

/-- Vor dem 1. Juni 2001 und für eine Zweimonatsfrist, die über den 26. November 2014 läuft, gibt es kein Fristende. -/
theorem frist_ohne_antwort :
    behoerdenFrist ⟨2001, 5, 31⟩ = none ∧ behoerdenFrist ⟨2014, 10, 1⟩ = none ∧
      (behoerdenFrist ⟨2014, 9, 24⟩).isSome = true ∧ (behoerdenFrist ⟨2014, 11, 26⟩).isSome = true := by
  decide +kernel

/-- § 17 Abs 5: Anzeige am 15. Jänner 2021, am 26. März 2021 anhängig: ob Mobilheime betroffen sind, entscheidet über die Folge des Schweigens. -/
theorem schweigen_mit_hemmung :
    ausfuehrung ⟨2021, 1, 15⟩ ⟨2021, 5, 18⟩ .keine ⟨2021, 1, 15⟩ false true = .offen ∧
      ausfuehrung ⟨2021, 1, 15⟩ ⟨2021, 5, 18⟩ .keine ⟨2021, 1, 15⟩ false false = .erlaubt := by
  decide +kernel

/-! ## Ohne Anzeige ausgeführt (§ 4 Abs 8 und 9) -/

/-- Was die Behörde bei einem Vorhaben anzuordnen hat, das nach Beginn oder ohne Anzeige ausgeführt wurde. -/
inductive Folge where
  /-- Fortsetzung und Betrieb untersagen. -/
  | fortsetzungUntersagen
  /-- Zusätzlich die Wiederherstellung des früheren Zustandes auftragen. -/
  | wiederherstellen
  /-- Rechtzeitig nachträglich angezeigt und nicht untersagt: keine Wiederherstellung; was aus der Untersagung wird, regelt Abs 8 nicht. -/
  | keineWiederherstellung
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 8: Vorhaben ohne Anzeige ausgeführt, Untersagung der Fortsetzung am `untersagtAm`. `nachtraeglich` ist der Tag der nachträglichen Anzeige,
    `nachtraeglichUntersagt`, ob diese nach Abs 4 lit c untersagt wurde. Die Monatsfrist läuft ab der Untersagung. -/
def ohneAnzeige (untersagtAm heute : Datum) (nachtraeglich : Option Datum) (nachtraeglichUntersagt : Bool) : Folge :=
  if Datum.lt untersagtAm vierMonateSeit || Datum.lt heute untersagtAm then .offen
  else if (nachtraeglich.map (fun t => decide (t.jahr < 2000))).getD false then .offen
  else
    let ende := endeMitOderOhne (Datum.plusMonate untersagtAm 1)
    let rechtzeitig : Wertung := match nachtraeglich with
      | none => .nein
      | some t => ende.rechtzeitig t.toTag
    if nachtraeglichUntersagt then .wiederherstellen
    else match rechtzeitig with
      | .ja => .keineWiederherstellung
      | .offen => .offen
      | .nein => match ende.rechtzeitig heute.toTag with
        | .ja => .fortsetzungUntersagen
        | .offen => .offen
        | .nein => .wiederherstellen

theorem ohne_anzeige_monat :
    ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ none false = .fortsetzungUntersagen ∧
      ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ none false = .wiederherstellen ∧
      ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 2⟩) false = .keineWiederherstellung ∧
      ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 3⟩) false = .wiederherstellen ∧
      ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ (some ⟨2026, 3, 3⟩) true = .wiederherstellen ∧
      ohneAnzeige ⟨2013, 3, 4⟩ ⟨2013, 6, 1⟩ none false = .offen := by
  decide +kernel

/-! ## Anzeigen über den Betrieb (§ 6 Abs 2 lit a) -/

/-- Was am Betrieb geschieht. -/
inductive Betriebsvorgang where
  | aufnahme
  | unterbrechung (monate : Nat)
  | stilllegung
  deriving DecidableEq, Repr

/-- § 6 Abs 2 lit a: ist der Vorgang unverzüglich anzuzeigen? Unterbrechungen nur, wenn sie mehr als ein Jahr dauern sollen (in vollen Monaten,
    angebrochene Monate als voller Monat gezählt). Die Pflicht lautet seit dem Inkrafttreten gleich. -/
def anzeigepflichtig : Betriebsvorgang → Bool
  | .aufnahme => true
  | .unterbrechung m => decide (12 < m)
  | .stilllegung => true

theorem unterbrechung_grenze_tircamp :
    anzeigepflichtig (.unterbrechung 12) = false ∧ anzeigepflichtig (.unterbrechung 13) = true ∧
      anzeigepflichtig .aufnahme = true ∧ anzeigepflichtig .stilllegung = true := by
  decide

/-! ## Untersagung des Betriebes (§ 9) -/

/-- § 9 Abs 1: Hat die Behörde den Betrieb nach diesem Absatz zu untersagen? `auftragNichtErfuellt`: ein Auftrag nach § 6 Abs 3 oder § 8 Abs 2
    wurde nicht rechtzeitig oder nicht vollständig erfüllt (lit a); `vorschreibungVerletzt`: Vorschreibungen nach § 4 Abs 4 lit b werden nicht
    eingehalten (lit b). `some false` heißt nur ‚nicht nach § 9 Abs 1‘: Untersagungen ordnen auch § 4 Abs 8 (`ohneAnzeige`) und Abs 9 an.
    Vor dem 26. November 2014 `none`. -/
def untersagungNachPar9Abs1 (stichtag : Datum) (auftragNichtErfuellt vorschreibungVerletzt : Bool) : Option Bool :=
  if Datum.lt stichtag vierMonateSeit then none else some (auftragNichtErfuellt || vorschreibungVerletzt)

/-- § 9 Abs 3: Ist die Schließung aufzutragen? Erhebliche Beeinträchtigung und Behebung technisch nicht möglich oder wirtschaftlich nicht
    vertretbar (Wertungen). -/
def schliessungAuftragen (erhebliche technischUnmoeglich wirtschaftlichUnvertretbar : Wertung) : Wertung :=
  erhebliche.und (technischUnmoeglich.oder wirtschaftlichUnvertretbar)

theorem untersagung_gruende :
    untersagungNachPar9Abs1 ⟨2026, 1, 1⟩ false false = some false ∧ untersagungNachPar9Abs1 ⟨2026, 1, 1⟩ true false = some true ∧
      untersagungNachPar9Abs1 ⟨2026, 1, 1⟩ false true = some true ∧ untersagungNachPar9Abs1 ⟨2014, 11, 25⟩ true true = none ∧
      untersagungNachPar9Abs1 ⟨2014, 11, 26⟩ false false = some false := by
  decide

theorem schliessung_beispiel :
    schliessungAuftragen .ja .nein .ja = .ja ∧ schliessungAuftragen .ja .nein .nein = .nein ∧
      schliessungAuftragen .nein .ja .ja = .nein ∧ schliessungAuftragen .ja .nein .offen = .offen := by
  decide

/-! ## Bestandsmeldung für Mobilheime (§ 17 Abs 3) -/

/-- Die sechs Monate des § 17 Abs 3 ab dem 26. März 2021: rechnerisch der 26. September 2021, ein Sonntag (Annahme 1). -/
def bestandsmeldungEnde : Ende := endeMitOderOhne (Datum.plusMonate ⟨2021, 3, 26⟩ 6)

/-- § 17 Abs 3: war die Meldung am Tag `gemeldet` rechtzeitig? -/
def bestandsmeldungRechtzeitig (gemeldet : Datum) : Wertung :=
  if gemeldet.jahr < 2000 then .offen else bestandsmeldungEnde.rechtzeitig gemeldet.toTag

theorem meldung_sonntag :
    bestandsmeldungRechtzeitig ⟨2021, 9, 26⟩ = .ja ∧ bestandsmeldungRechtzeitig ⟨2021, 9, 27⟩ = .offen ∧
      bestandsmeldungRechtzeitig ⟨2021, 9, 28⟩ = .nein := by
  decide +kernel

/-! ## Hemmung bei fehlenden Unterlagen (§ 17 Abs 5) -/

/-- § 17 Abs 5 Satz 2: die Frist zum Nachreichen ist längstens vier Wochen. -/
def auftragsfristZulaessig (tage : Nat) : Bool :=
  decide (tage ≤ 28)

/-- § 17 Abs 5 Satz 3 und 4: das Ende der Behördenfrist nach der Hemmung, für eine am 26. März 2021 anhängige Anzeige, die Mobilheime betrifft.
    `endeAlt` ist das Ende ohne Hemmung, `auftrag` der Tag des Auftrags, `vollstaendig` der Tag, an dem die fehlenden Unterlagen vorliegen,
    `tage` die Zahl der gehemmten Tage. Verbleibt nach der Hemmung weniger als ein Monat, gilt ein Monat ab deren Ende. -/
def nachHemmung (endeAlt vollstaendig : Datum) (tage : Nat) : Datum :=
  let verschoben := Datum.plusTage endeAlt tage
  let mindest := Datum.plusMonate vollstaendig 1
  if Datum.lt verschoben mindest then mindest else verschoben

/-- Zahl der gehemmten Tage zwischen Auftrag und vollständigem Vorliegen: ohne und mit beiden Randtagen (Annahme 4). -/
def gehemmteTage (auftrag vollstaendig : Datum) : Nat × Nat :=
  (vollstaendig.toTag - auftrag.toTag, vollstaendig.toTag - auftrag.toTag + 1)

/-- § 17 Abs 5: die beiden Enden der gehemmten Frist (`Ende.offen`, wenn die Randtage den Ausschlag geben). `none` für unmögliche Eingaben:
    ein Auftrag nach Ablauf der Frist kann sie nicht mehr hemmen, und die Unterlagen liegen nicht vor dem Auftrag vollständig vor. -/
def hemmungsEnde (endeAlt auftrag vollstaendig : Datum) : Option Ende :=
  if Datum.lt endeAlt auftrag || Datum.lt vollstaendig auftrag then none
  else
    let t := gehemmteTage auftrag vollstaendig
    some (Ende.aus (nachHemmung endeAlt vollstaendig t.1).toTag (fristendeAvg33 (nachHemmung endeAlt vollstaendig t.2)).toTag)

theorem hemmung_verlaengert_tircamp :
    hemmungsEnde ⟨2021, 5, 10⟩ ⟨2021, 5, 3⟩ ⟨2021, 5, 10⟩ = some (.am (Datum.toTag ⟨2021, 6, 10⟩)) ∧
      hemmungsEnde ⟨2021, 7, 30⟩ ⟨2021, 4, 1⟩ ⟨2021, 4, 15⟩ = some (.offen (Datum.toTag ⟨2021, 8, 13⟩) (Datum.toTag ⟨2021, 8, 16⟩)) ∧
      hemmungsEnde ⟨2021, 5, 10⟩ ⟨2021, 5, 11⟩ ⟨2021, 5, 20⟩ = none ∧ hemmungsEnde ⟨2021, 5, 10⟩ ⟨2021, 5, 3⟩ ⟨2021, 5, 2⟩ = none ∧
      (hemmungsEnde ⟨2021, 5, 10⟩ ⟨2021, 5, 10⟩ ⟨2021, 5, 20⟩).isSome = true ∧
      (hemmungsEnde ⟨2021, 5, 10⟩ ⟨2021, 5, 3⟩ ⟨2021, 5, 3⟩).isSome = true := by
  decide +kernel

theorem auftragsfrist_grenze_tircamp : auftragsfristZulaessig 28 = true ∧ auftragsfristZulaessig 29 = false := by
  decide

end AustrianLawLean.TirCampG.Verfahren
