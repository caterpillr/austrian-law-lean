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

* **Frist der Behörde:** nach dem Tag der vollständigen Anzeige: ab 26. November 2014 (LGBl. Nr. 150/2014) vier Monate, davor zwei. Läuft die Zweimonatsfrist über den 26. November 2014 hinaus, ist offen, welche Dauer gilt (keine Übergangsregel). Vor dem 1. Juni 2001 (§ 18 Abs 1) gilt das Gesetz nicht. Die Übergangsbestimmungen (§ 17) sind gelesen.
* **Betriebsuntersagung (§ 9 Abs 1):** die Fassung ab 26. November 2014; davor `none` (andere Voraussetzungen).
* **Bestandsmeldung (§ 17 Abs 3) und Hemmung (§ 17 Abs 5):** Inkrafttreten des LGBl. Nr. 48/2021 am 26. März 2021.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (LVwG, Suchworte ‚Campinggesetz‘; LVwG Tirol, Norm ‚CampingG Tir 2001 §16‘). Zu § 4 Abs 9: LVwG Tirol LVwG-2021/22/3270-7, 25. Juli 2022 (nur im Register gesehen, nicht gelesen, stützt keine Aussage). Zur Frist des § 4 Abs 4 und zur Hemmung des § 17 Abs 5 keine Entscheidung gelesen.

## Befunde

* **Schweigen der Behörde erlaubt das Vorhaben (`schweigen_erlaubt`):** Ist die vollständige Anzeige erledigt nicht binnen vier Monaten, darf es ausgeführt werden (§ 4 Abs 5).
* **Vor Fristende darf nicht begonnen werden (`vorher_verboten`):** außer die Behörde hat vorzeitig zugestimmt oder das Vorhaben zur Kenntnis genommen.
* **Die Frist war bis November 2014 halb so lang (`zwei_monate_frueher`).**
* **Eine verspätete Untersagung ist nicht entschieden (`spaete_untersagung`):** Das Gesetz sagt für den Ablauf, dass das Vorhaben ausgeführt werden darf, aber nicht, was ein danach zugestellter Bescheid bewirkt: `offen`.
* **Die Bestandsmeldung endete an einem Sonntag (`meldung_sonntag`):** 26. September 2021; der 27. September ist offen (§ 33 Abs 2 AVG oder keine Verschiebung).

**Annahmen (Lesarten):** (1) Monatsfristen enden am gleich bezeichneten Tag (§ 32 Abs 2 AVG). Fällt dieser auf einen Samstag, Sonntag oder Feiertag, ist offen, ob § 33 Abs 2 AVG die Entscheidungsfrist der Behörde verlängert: beide Enden, dazwischen `offen`. (2) „innerhalb“ der Frist heißt einschließlich des letzten Tages. (3) `erledigtAm` ist der Tag, an dem die Erledigung wirksam (zugestellt) ist. (4) Hemmung: die Tage vom Auftrag bis zum vollständigen Vorliegen; ob beide Randtage zählen, ist offen (zwei Werte). (5) Die COVID-Fristenunterbrechung 2020 ist nicht berücksichtigt.

## Nicht modelliert

Die Unterlagen nach § 4 Abs 2, 3 und 11, die elektronische Einbringung (§ 4a), die Hinterlegung (§ 4 Abs 6), die Herstellung des früheren Zustandes außerhalb der genannten Fälle, § 4 Abs 10, die Befugnisse der §§ 7 und 8, die Aufhebung der Untersagung (§ 9 Abs 2), § 11 (dingliche Wirkung) und § 17 Abs 1 und 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 4, 5, 8 und 9, § 6 Abs 2, § 9, § 17 Abs 3 und 5 TirCampG | `schweigen_erlaubt`, `vorher_verboten`, `spaete_untersagung`, `meldung_sonntag`, `hemmung_verlaengert`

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
  deriving DecidableEq, Repr

/-- Darf das Vorhaben am Stichtag ausgeführt werden? -/
inductive Ausfuehrung where
  | erlaubt
  | verboten
  | offen
  deriving DecidableEq, Repr

/-- § 4 Abs 4, 5 und 9: die Ausführung am Tag `tag`, für eine am `vollstaendig` vollständige Anzeige. `erledigtAm` ist der Tag der Zustellung der
    Erledigung (nur bei `erledigung ≠ .keine` gelesen). Eine Untersagung innerhalb der Frist verbietet; eine danach zugestellte ist `offen`. Die
    Zustimmung mit Auflagen erlaubt das Vorhaben nur mit den Auflagen (deren Einhaltung nicht geprüft wird). -/
def ausfuehrung (vollstaendig tag : Datum) (erledigung : Erledigung) (erledigtAm : Datum) (vorzeitigeZustimmung : Bool) : Ausfuehrung :=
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
          | .nein => .erlaubt
          | .offen => .offen
      match erledigung with
      | .untersagung =>
        if zugestellt then
          match ende.rechtzeitig erledigtAm.toTag with
          | .ja => .verboten
          | _ => .offen
        else ohneErledigung
      | .kenntnis | .bescheidMitVorbehalt => if zugestellt then .erlaubt else ohneErledigung
      | .keine => ohneErledigung

/-- Anzeige am 2. März 2026 (Montag): die Frist endet am 2. Juli 2026. -/
theorem schweigen_erlaubt :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ .keine ⟨2026, 3, 2⟩ false = .verboten ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ .keine ⟨2026, 3, 2⟩ false = .erlaubt := by
  decide +kernel

theorem vorher_verboten :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ .keine ⟨2026, 3, 2⟩ false = .verboten ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ .keine ⟨2026, 3, 2⟩ true = .erlaubt ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ .kenntnis ⟨2026, 4, 1⟩ false = .erlaubt ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ .kenntnis ⟨2026, 4, 1⟩ false = .verboten ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ .keine ⟨2026, 3, 2⟩ true = .verboten := by
  decide +kernel

theorem untersagung_in_der_frist :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ .untersagung ⟨2026, 7, 2⟩ false = .verboten ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ .untersagung ⟨2026, 7, 2⟩ true = .verboten := by
  decide +kernel

theorem spaete_untersagung :
    ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 8, 1⟩ .untersagung ⟨2026, 7, 3⟩ false = .offen ∧
      ausfuehrung ⟨2026, 3, 2⟩ ⟨2026, 7, 1⟩ .untersagung ⟨2026, 7, 3⟩ false = .verboten := by
  decide +kernel

/-- Die Anzeige am 4. März 2026: das rechnerische Ende 4. Juli 2026 ist ein Samstag; am Montag, 6. Juli, ist die Ausführung offen. -/
theorem wochenende_offen :
    ausfuehrung ⟨2026, 3, 4⟩ ⟨2026, 7, 4⟩ .keine ⟨2026, 3, 4⟩ false = .verboten ∧
      ausfuehrung ⟨2026, 3, 4⟩ ⟨2026, 7, 6⟩ .keine ⟨2026, 3, 4⟩ false = .offen ∧
      ausfuehrung ⟨2026, 3, 4⟩ ⟨2026, 7, 7⟩ .keine ⟨2026, 3, 4⟩ false = .erlaubt := by
  decide +kernel

theorem zwei_monate_frueher :
    ausfuehrung ⟨2013, 3, 4⟩ ⟨2013, 5, 7⟩ .keine ⟨2013, 3, 4⟩ false = .erlaubt ∧
      ausfuehrung ⟨2015, 3, 4⟩ ⟨2015, 5, 7⟩ .keine ⟨2015, 3, 4⟩ false = .verboten := by
  decide +kernel

/-- Vor dem 1. Juni 2001 und für eine Zweimonatsfrist, die über den 26. November 2014 läuft, gibt es kein Fristende. -/
theorem frist_ohne_antwort :
    behoerdenFrist ⟨2001, 5, 31⟩ = none ∧ behoerdenFrist ⟨2014, 10, 1⟩ = none ∧
      (behoerdenFrist ⟨2014, 9, 24⟩).isSome = true ∧ (behoerdenFrist ⟨2014, 11, 26⟩).isSome = true := by
  decide +kernel

/-! ## Ohne Anzeige ausgeführt (§ 4 Abs 8 und 9) -/

/-- Was die Behörde bei einem Vorhaben anzuordnen hat, das nach Beginn oder ohne Anzeige ausgeführt wurde. -/
inductive Folge where
  /-- Fortsetzung und Betrieb untersagen. -/
  | fortsetzungUntersagen
  /-- Zusätzlich die Wiederherstellung des früheren Zustandes auftragen. -/
  | wiederherstellen
  | keineAnordnung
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
      | .ja => .fortsetzungUntersagen
      | .offen => .offen
      | .nein => match ende.rechtzeitig heute.toTag with
        | .ja => .fortsetzungUntersagen
        | .offen => .offen
        | .nein => .wiederherstellen

theorem ohne_anzeige_monat :
    ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ none false = .fortsetzungUntersagen ∧
      ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ none false = .wiederherstellen ∧
      ohneAnzeige ⟨2026, 3, 2⟩ ⟨2026, 5, 1⟩ (some ⟨2026, 4, 2⟩) false = .fortsetzungUntersagen ∧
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

theorem unterbrechung_grenze :
    anzeigepflichtig (.unterbrechung 12) = false ∧ anzeigepflichtig (.unterbrechung 13) = true ∧
      anzeigepflichtig .aufnahme = true ∧ anzeigepflichtig .stilllegung = true := by
  decide

/-! ## Untersagung des Betriebes (§ 9) -/

/-- § 9 Abs 1: Hat die Behörde den Betrieb zu untersagen? `auftragNichtErfuellt`: ein Auftrag nach § 6 Abs 3 oder § 8 Abs 2 wurde nicht
    rechtzeitig oder nicht vollständig erfüllt (lit a); `vorschreibungVerletzt`: Vorschreibungen nach § 4 Abs 4 lit b werden nicht eingehalten
    (lit b). Vor dem 26. November 2014 `none`. -/
def betriebZuUntersagen (stichtag : Datum) (auftragNichtErfuellt vorschreibungVerletzt : Bool) : Option Bool :=
  if Datum.lt stichtag vierMonateSeit then none else some (auftragNichtErfuellt || vorschreibungVerletzt)

/-- § 9 Abs 3: Ist die Schließung aufzutragen? Erhebliche Beeinträchtigung und Behebung technisch nicht möglich oder wirtschaftlich nicht
    vertretbar (Wertungen). -/
def schliessungAuftragen (erhebliche technischUnmoeglich wirtschaftlichUnvertretbar : Wertung) : Wertung :=
  erhebliche.und (technischUnmoeglich.oder wirtschaftlichUnvertretbar)

theorem untersagung_gruende :
    betriebZuUntersagen ⟨2026, 1, 1⟩ false false = some false ∧ betriebZuUntersagen ⟨2026, 1, 1⟩ true false = some true ∧
      betriebZuUntersagen ⟨2026, 1, 1⟩ false true = some true ∧ betriebZuUntersagen ⟨2014, 11, 25⟩ true true = none := by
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
    `randtage` die Zahl der gehemmten Tage. Verbleibt nach der Hemmung weniger als ein Monat, gilt ein Monat ab deren Ende. -/
def nachHemmung (endeAlt vollstaendig : Datum) (randtage : Nat) : Datum :=
  let verschoben := Datum.plusTage endeAlt randtage
  let mindest := Datum.plusMonate vollstaendig 1
  if Datum.lt verschoben mindest then mindest else verschoben

/-- Zahl der gehemmten Tage zwischen Auftrag und vollständigem Vorliegen: ohne und mit beiden Randtagen (Annahme 4). -/
def gehemmteTage (auftrag vollstaendig : Datum) : Nat × Nat :=
  (vollstaendig.toTag - auftrag.toTag, vollstaendig.toTag - auftrag.toTag + 1)

/-- § 17 Abs 5: die beiden Enden der gehemmten Frist (`Ende.offen`, wenn die Randtage den Ausschlag geben). -/
def hemmungsEnde (endeAlt auftrag vollstaendig : Datum) : Ende :=
  let t := gehemmteTage auftrag vollstaendig
  Ende.aus (nachHemmung endeAlt vollstaendig t.1).toTag (nachHemmung endeAlt vollstaendig t.2).toTag

theorem hemmung_verlaengert :
    hemmungsEnde ⟨2021, 5, 10⟩ ⟨2021, 5, 3⟩ ⟨2021, 5, 10⟩ = .am (Datum.toTag ⟨2021, 6, 10⟩) ∧
      hemmungsEnde ⟨2021, 7, 30⟩ ⟨2021, 4, 1⟩ ⟨2021, 4, 15⟩ = .offen (Datum.toTag ⟨2021, 8, 13⟩) (Datum.toTag ⟨2021, 8, 14⟩) := by
  decide +kernel

theorem auftragsfrist_grenze : auftragsfristZulaessig 28 = true ∧ auftragsfristZulaessig 29 = false := by
  decide

end AustrianLawLean.TirCampG.Verfahren
