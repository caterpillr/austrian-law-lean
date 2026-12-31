import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger UUIG, 1. Abschnitt: IPPC-Anlagen (§§ 1 bis 13)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Umweltschutz- und Umweltinformationsgesetz (Gesetzesnummer 20000403), geltende Fassung am
31. Dezember 2026. Der Abschnitt stammt aus LGBl. Nr. 39/2014 (seit 1. Juni 2014, § 52 Abs 8), teils geändert durch LGBl. Nr. 33/2021
(kundgemacht am 6. April 2021, seit 7. April 2021), § 4 außerdem durch LGBl. Nr. 14/2024 und 121/2024 (§ 52 Abs 16 und 17).
Dokumente: § 1 (`LSB40024877`), § 2 (`LSB40024878`), § 3 (`LSB40016170`), § 4 (`LSB40028879`), § 5 (`LSB40024880`), § 6 (`LSB40024881`), § 7 (`LSB40024882`), § 8 (`LSB40024883`), § 9 (`LSB40024884`), § 10 (`LSB40024885`), § 11 (`LSB40016178`), § 12 (`LSB40024886`), § 13 (`LSB40024887`).

## Zitate (wörtlich, RIS)

* **§ 1 Abs 1 lit a:** „mit einer Feuerungswärmeleistung von 50 MW oder mehr“
* **§ 1 Abs 1 lit c:** „wenn die eingehende Milchmenge 200 t pro Tag übersteigt (Jahresdurchschnittswert)“
* **§ 2 Z 2 Satz 3:** „wenn die Änderung oder Erweiterung für sich genommen die Schwellenwerte des § 1 Abs 1 erreicht“
* **§ 3 Abs 2:** „spätestens vier Wochen vor ihrer Ausführung anzuzeigen“
* **§ 4 Abs 7:** „Innerhalb der Auflagefrist gemäß Abs 4 kann jede Person zum eingebrachten Antrag eine schriftliche Stellungnahme“
* **§ 6 Abs 1 Schlusssatz:** „ist der Antrag abzuweisen.“
* **§ 7 Z 5:** „mindestens alle zehn Jahre für den Boden durchgeführt werden“
* **§ 8 Abs 4:** „für einen Gesamtzeitraum von höchstens neun Monaten“
* **§ 10 Abs 1:** „Innerhalb von einem Jahr nach der Veröffentlichung von BVT-Schlussfolgerungen zur Haupttätigkeit einer Anlage“
* **§ 12 Abs 2:** „bis längstens 30. April des folgenden Kalenderjahres“
* **§ 13 Abs 2:** „ein Jahr bei Anlagen der höchsten Risikostufe und drei Jahre bei Anlagen der niedrigsten Risikostufe nicht überschreiten“

## Geltungsbeginn

* §§ 1 bis 13 in der Fassung LGBl. Nr. 39/2014: 1. Juni 2014. Frühere Tage: `offen`.
* § 12 Abs 2 und 3: Bis zur Novelle LGBl. Nr. 33/2021 war der 31. Mai der letzte Tag (`LSB40016179`). Für das Berichtsjahr 2020 fällt die
  Änderung (7. April 2021) in die laufende Frist, eine Übergangsregel fehlt: zwischen 30. April und 31. Mai 2021 `offen`.
* § 1 Abs 1 lit f nennt seit 2021 auch die Tätigkeiten der EG-PRTR-Verordnung; die Schwellen der lit a bis e sind seit 2014 gleich
  (`LSB40016168`). § 10 Abs 1 und 2: die Jahres- und Vierjahresfrist stehen schon in der Fassung 2014 (`LSB40016177`).

## Lesarten

* **Schwellen** (§ 1 Abs 1 lit b): Geflügel, Mastschweine und Säue werden nicht zusammengezählt.
* **Genau am Schwellenwert** (§ 1 Abs 1 lit b bis e neben lit f): lit f nennt die Tätigkeiten der EG-PRTR-Verordnung, deren Anhang I
  die Schwellen ohne ‚mehr als‘ angibt, deren Art 5 aber vom Überschreiten spricht. Dort `offen`.
* **‚Erreicht‘** (§ 2 Z 2): lit b bis e verlangen „mehr als“ bzw. „übersteigt“. Hat die Änderung für sich genau den Schwellenwert, ist
  offen, ob sie ihn „erreicht“.
* **Frist des § 3 Abs 2** (rückwärts): Liegt der letzte Tag auf einem freien Tag, ist eine Anzeige nach dem vorangehenden Werktag und bis
  zum rechnerisch letzten Tag `offen`, danach verspätet (`Fristfunktion.rueckwaerts`).
* **Neun Monate** (§ 8 Abs 4): Ob der Tag, der dem Beginn neun Monate später entspricht, noch dazugehört, sagt der Text nicht; dort `offen`.
* **Fristen im Frühjahr 2020**: bei Fristen von Personen im Verfahren und bei Behördenfristen wie in `Grundlagen.GrundverkehrFrist`;
  `anpassungRechtzeitig` rechnet ohne Verschiebung.
* **Einlangen**: Die Postlaufzeit (§ 33 Abs 3 AVG) ist nicht gerechnet.

## Rechtsprechung

VwGH, VfGH und OGH über den Kurztitel ‚UUIG Slbg‘ ohne Treffer, LVwG über die Norm ‚UUIG‘ zwei Entscheidungen, beide nicht zu den §§ 1 bis 13
(abgefragt am 30. Dezember 2026). Am 31. Dezember 2026 zusätzlich: VwGH und LVwG über die Norm ‚UUIG Slbg 2005‘ ohne Treffer; VwGH über die
Wörter des Gesetzestitels nur Ro 2018/10/0010 (Forstrecht, entscheidet keine Bestimmung dieses Gesetzes); LVwG Salzburg über dieselben
Wörter (ab 2014) acht Erkenntnisse, die nur die Umweltinformation (§§ 24 bis 31) oder das Umweltinformationsgesetz des Bundes betreffen.

## Befunde

* Eine Änderung, die für sich die Schwelle überschreitet, braucht eine Genehmigung, auch wenn sie keine erheblichen Auswirkungen hat
  (`schwelle_genuegt`).
* Die Berichtsfrist wurde 2021 um einen Monat auf den 30. April vorgezogen (`bericht_frueher`).

## Nicht modelliert

§ 2 (übrige Begriffe), § 4 Abs 1, 2, 5, 6, 8 und 9 (Unterlagen, weitere Auflage, andere Verfahren), § 5 Abs 1 und 3 bis 4, § 6 Abs 1a bis 4,
§ 7 Z 1 bis 4, 6 und 6a, § 8 Abs 1 bis 3 und 5 bis 7, § 9, § 10 Abs 2a und 4 bis 7, § 11, § 12 Abs 1 und 4 bis 11, § 13 Abs 1, 1a, 1b, 3, 4 und 6,
§ 14 (verweist auf die Industrieemissionsrichtlinie), § 51 (Übergang für Anlagen, die am 1. November 2005 bestanden).
-/
-- Modultabelle: §§ 1 bis 13 Salzburger UUIG: IPPC-Anlagen (Schwellen, Genehmigung, Fristen, Überwachung) | `SbgUIG.Anlagen.schwelle_genuegt`

namespace AustrianLawLean.SbgUIG.Anlagen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33 endeAvgOderArt5 rechtzeitigAvgOderArt5 rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (offenBis beruehrt2020 spaeter verlaengertAntrag behoerdenfrist)

/-- § 52 Abs 8: Inkrafttreten der §§ 1 bis 15. -/
def inkrafttreten : Datum := ⟨2014, 6, 1⟩

/-- § 1 Abs 1: die Anlage mit ihrer Kapazität. Leistung in kW, Mengen in kg pro Tag. -/
inductive Anlage where
  /-- lit a: Feuerungsanlage, Feuerungswärmeleistung in kW. -/
  | feuerung (kw : Nat)
  /-- lit b Z 1: Plätze für Geflügel. -/
  | gefluegel (plaetze : Nat)
  /-- lit b Z 2: Plätze für Mastschweine über 30 kg. -/
  | mastschweine (plaetze : Nat)
  /-- lit b Z 3: Plätze für Säue. -/
  | saeue (plaetze : Nat)
  /-- lit c: ausschließliche Milchverarbeitung, Jahresdurchschnitt der Eingangsmenge. -/
  | milch (kgProTag : Nat)
  /-- lit d: Schlachtkapazität (Tierkörper). -/
  | schlachten (kgProTag : Nat)
  /-- lit e: Tierkörperbeseitigung und -verwertung. -/
  | tierkoerper (kgProTag : Nat)
  /-- lit f: Tätigkeit des Anhangs I der Industrieemissionsrichtlinie oder der EG-PRTR-VO. -/
  | sonstige (imAnhang : Wertung)

/-- Kapazität und Schwellenwert der lit a bis e; `true` heißt, der Schwellenwert selbst genügt („oder mehr“). -/
def schwelle : Anlage → Option (Nat × Nat × Bool)
  | .feuerung kw => some (kw, 50000, true)
  | .gefluegel n => some (n, 40000, false)
  | .mastschweine n => some (n, 2000, false)
  | .saeue n => some (n, 750, false)
  | .milch m => some (m, 200000, false)
  | .schlachten m => some (m, 50000, false)
  | .tierkoerper m => some (m, 10000, false)
  | .sonstige _ => none

/-- § 1 Abs 1: Fällt die Anlage unter den Abschnitt? Hat eine Anlage der lit b bis e genau den Schwellenwert, erfüllt sie diese litera
    nicht; lit f nennt aber auch die Tätigkeiten der EG-PRTR-Verordnung, deren Anhang I die Schwellen ohne ‚mehr als‘ angibt: `offen`.
    @key 20000403/p1/abs1 -/
def erfasstNachAbs1 (a : Anlage) : Wertung :=
  match schwelle a with
  | some (n, s, inklusiv) => if s < n then .ja else if n = s then (if inklusiv then .ja else .offen) else .nein
  | none => match a with
    | .sonstige w => w
    | _ => .offen

/-- § 1 Abs 1 und 2: nicht in Angelegenheiten, in denen die Gesetzgebung Bundessache ist.
    @key 20000403/p1/abs2 -/
def anwendbar (a : Anlage) (bundessache : Wertung) : Wertung :=
  Wertung.und (erfasstNachAbs1 a) (Wertung.nicht bundessache)

/-- § 2 Z 2 Satz 3: Erreicht die Änderung für sich genommen den Schwellenwert? Genau am Wert einer ‚mehr als‘-Schwelle ist das wie bei
    § 1 Abs 1 `offen`. -/
def aenderungErreicht (a : Anlage) : Wertung := erfasstNachAbs1 a

/-- Welches Verfahren eine Änderung braucht. -/
inductive Aenderung where
  /-- § 3 Abs 1: wesentliche Änderung. -/
  | genehmigung
  /-- § 3 Abs 2: Anzeige. -/
  | anzeige
  | keines
  | offen
  deriving DecidableEq, Repr

/-- §§ 2 Z 2 und 3: Verfahren für eine Änderung. `erheblich`: kann erhebliche nachteilige Auswirkungen haben; `auswirkung`: kann
    Auswirkungen auf die Umwelt haben; `fuerSich`: erreicht für sich die Schwelle (`aenderungErreicht`).
    Von § 3 Abs 1 nur die wesentliche Änderung: Errichtung, Betrieb und das Sanierungskonzept nach § 10 Abs 4 sind nicht abgebildet.
    @key 20000403/p2/z2
    @key 20000403/p3/abs1
    @key 20000403/p3/abs2 -/
def aenderung (fuerSich erheblich auswirkung : Wertung) : Aenderung :=
  match Wertung.oder fuerSich erheblich, auswirkung with
  | .ja, _ => .genehmigung
  | .nein, .ja => .anzeige
  | .nein, .nein => .keines
  | _, _ => .offen

/-- Der Tag liegt ab dem 1. Juni 2014; erst dort wird mit Tagesnummern gerechnet. -/
def zaehlbar (d : Datum) : Bool := !Datum.lt d inkrafttreten

/-- § 3 Abs 2: Ist die Anzeige spätestens vier Wochen vor der Ausführung eingebracht? Die Frist ist zurückgerechnet: Ist der
    rechnerisch letzte Tag frei, ist zwischen dem vorangehenden Werktag und diesem Tag `offen`. Ausführung vor dem 1. Juni 2014 `offen`,
    ebenso eine verspätete Anzeige vor der Ausführung, deren vier Wochen das Frühjahr 2020 berühren. Ab dem Tag der Ausführung ist
    sie nicht mehr ‚vor ihrer Ausführung‘.
    @key 20000403/p3/abs2 -/
def anzeigeRechtzeitig (ausfuehrung eingang : Datum) : Wertung :=
  if zaehlbar ausfuehrung then
    let letzter := Datum.ofTag (ausfuehrung.toTag - 28)
    match (AustrianLawLean.Grundlagen.Fristende.Fristfunktion.rueckwaerts.ende AustrianLawLean.Grundlagen.Fristende.argKalender letzter.toTag).rechtzeitig eingang.toTag with
    | .ja => .ja
    | w => if Datum.le ausfuehrung eingang then .nein else if beruehrt2020 letzter ausfuehrung then .offen else w
  else .offen

/-- Frist einer Person im Verfahren, mit § 33 Abs 2 AVG und dem Frühjahr 2020. -/
def verfahrensfrist (beginn ende eingang : Datum) : Wertung :=
  if !zaehlbar beginn then .offen else
  offenBis (Wertung.ofBool (Datum.le eingang (fristendeAvg33 ende))) (beruehrt2020 beginn ende)
    (endeAvgOderArt5 (spaeter (verlaengertAntrag beginn ende) (Datum.plusTage ⟨2020, 5, 1⟩ (ende.toTag - beginn.toTag)))) eingang

/-- § 4 Abs 4 und 7: Ist die Stellungnahme innerhalb der sechswöchigen Auflagefrist eingelangt? Auflage vor dem 1. Juni 2014 oder Eingang vor Beginn der Auflage: `offen`.
    Eingang ist der Tag, an dem die Stellungnahme bei der Behörde einlangt; die Postlaufzeit (§ 33 Abs 3 AVG) ist nicht gerechnet.
    @key 20000403/p4/abs4
    @key 20000403/p4/abs7 -/
def stellungnahmeRechtzeitig (auflageBeginn eingang : Datum) : Wertung :=
  if Datum.lt auflageBeginn inkrafttreten || Datum.lt eingang auflageBeginn then .offen
  else verfahrensfrist auflageBeginn (Datum.plusTage auflageBeginn 42) eingang

/-- § 5 Abs 2: Die Frist für den ausländischen Staat beträgt mindestens acht Wochen; ob sie darüber hinaus „angemessen“ ist, bleibt
    eine Wertung.
    @key 20000403/p5/abs2 -/
def auslandsfristZulaessig (wochen : Nat) (angemessen : Wertung) : Wertung := Wertung.und (Wertung.ofBool (8 ≤ wochen)) angemessen

/-- Entscheidung über den Genehmigungsantrag. -/
inductive Genehmigung where
  | erteilen
  | mitAuflagen
  | abweisen
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 1: Sind alle Voraussetzungen der Z 1 bis 8 erfüllt, ist zu genehmigen; sonst mit Auflagen, wenn diese sie erfüllen, sonst
    ist abzuweisen.
    @key 20000403/p6/abs1 -/
def genehmigung (erfuellt durchAuflagen : Wertung) : Genehmigung :=
  match erfuellt, durchAuflagen with
  | .ja, _ => .erteilen
  | .nein, .ja => .mitAuflagen
  | .nein, .nein => .abweisen
  | _, _ => .offen

/-- § 7 Z 5: Höchstabstand der Bodenüberwachung in Jahren; bei systematischer Beurteilung des Risikos gibt das Gesetz keinen an.
    @key 20000403/p7/z5 -/
def bodenueberwachungHoechstabstand (systematischBeurteilt : Bool) : Option Nat := if systematischBeurteilt then none else some 10

/-- § 8 Abs 4: Hält eine Abweichung für Zukunftstechniken vom `beginn` bis zum `ende` die neun Monate ein? Am Tag, der dem Beginn
    neun Monate später entspricht, ist die Zählweise `offen`.
    @key 20000403/p8/abs4 -/
def zukunftstechnikDauerZulaessig (beginn ende : Datum) : Wertung :=
  if Datum.lt ende beginn then .offen
  else if Datum.lt ende (Datum.plusMonate beginn 9) then .ja
  else if ende = Datum.plusMonate beginn 9 then .offen
  else .nein

/-- § 10 Abs 1: Ist die Mitteilung binnen eines Jahres nach Veröffentlichung der BVT-Schlussfolgerungen eingelangt?
    @key 20000403/p10/abs1 -/
def mitteilungRechtzeitig (veroeffentlichung eingang : Datum) : Wertung :=
  let ende := Datum.plusJahre veroeffentlichung 1
  if Datum.lt veroeffentlichung inkrafttreten || Datum.lt eingang veroeffentlichung then .offen
  else offenBis (rechtzeitigAvgOderArt5 ende eingang) (beruehrt2020 veroeffentlichung ende)
    (endeAvgOderArt5 (verlaengertAntrag veroeffentlichung ende)) eingang

/-- § 10 Abs 2: Läuft die vierjährige Frist der Behörde zur Überprüfung am `tag` noch?
    @key 20000403/p10/abs2 -/
def ueberpruefungsfristOffen (veroeffentlichung tag : Datum) : Wertung :=
  if Datum.lt veroeffentlichung inkrafttreten then .offen
  else behoerdenfrist veroeffentlichung (Datum.plusJahre veroeffentlichung 4) tag

/-- § 10 Abs 2a, 2b und 7: Wurde die Anlage rechtzeitig angepasst? `festgelegt` ist der von der Behörde festgesetzte andere Tag.
    @key 20000403/p10/abs2b -/
def anpassungRechtzeitig (veroeffentlichung : Datum) (festgelegt : Option Datum) (angepasst : Datum) : Wertung :=
  if Datum.lt veroeffentlichung inkrafttreten then .offen
  else rechtzeitigMitOderOhneVerschiebung (festgelegt.getD (Datum.plusJahre veroeffentlichung 4)) angepasst

/-- § 12 Abs 2 und 3: Ist der Bericht für das Berichtsjahr rechtzeitig? Bis Berichtsjahr 2019 bis 31. Mai, ab 2021 bis 30. April des
    Folgejahres; 2020 dazwischen `offen`. Berichtsjahre vor 2014 `offen`: ihre Frist lag vor dem 1. Juni 2014.
    @key 20000403/p12/abs2
    @key 20000403/p12/abs3 -/
def berichtRechtzeitig (berichtsjahr : Nat) (eingang : Datum) : Wertung :=
  if berichtsjahr < 2014 then .offen
  else
    let mai := rechtzeitigMitOderOhneVerschiebung ⟨berichtsjahr + 1, 5, 31⟩ eingang
    let april := rechtzeitigMitOderOhneVerschiebung ⟨berichtsjahr + 1, 4, 30⟩ eingang
    if berichtsjahr < 2019 then mai
    else if berichtsjahr = 2019 then
      offenBis mai true (endeAvgOderArt5 (verlaengertAntrag ⟨2019, 12, 31⟩ ⟨2020, 5, 31⟩)) eingang
    else if berichtsjahr = 2020 then (if april = mai then april else .offen)
    else april

/-- Risikostufe einer Anlage nach § 13 Abs 2. -/
inductive Risiko where
  | hoechste
  | mittlere
  | niedrigste
  deriving DecidableEq, Repr

/-- § 13 Abs 2: Höchstabstand zweier Besichtigungen in Monaten; für mittlere Stufen nennt das Gesetz keinen.
    @key 20000403/p13/abs2 -/
def inspektionsHoechstabstand : Risiko → Option Nat
  | .hoechste => some 12
  | .mittlere => none
  | .niedrigste => some 36

/-- § 13 Abs 2 Satz 4: Zusätzliche Besichtigung nach schwerwiegendem Verstoß binnen sechs Monaten; ist sie am `tag` noch offen? -/
def nachpruefungsfristOffen (inspektion tag : Datum) : Wertung :=
  if Datum.lt inspektion inkrafttreten then .offen else behoerdenfrist inspektion (Datum.plusMonate inspektion 6) tag

/-- § 13 Abs 5: Zweimonatsfrist für den Bericht an den Inhaber, viermonatige für die Veröffentlichung; ist sie am `tag` noch offen?
    @key 20000403/p13/abs5 -/
def berichtsfristOffen (inspektion : Datum) (veroeffentlichung : Bool) (tag : Datum) : Wertung :=
  if Datum.lt inspektion inkrafttreten then .offen
  else behoerdenfrist inspektion (Datum.plusMonate inspektion (if veroeffentlichung then 4 else 2)) tag

/-! ## Sätze -/

/-- Überschreitet die Änderung für sich die Schwelle, braucht sie eine Genehmigung, was auch immer sonst gilt. -/
theorem schwelle_genuegt (e a : Wertung) : aenderung .ja e a = .genehmigung := by
  cases e <;> cases a <;> rfl

/-- Die Berichtsfrist endet seit dem Berichtsjahr 2021 einen Monat früher. -/
theorem bericht_frueher :
    berichtRechtzeitig 2018 ⟨2019, 5, 31⟩ = .ja ∧ berichtRechtzeitig 2022 ⟨2023, 5, 31⟩ = .nein := by decide +kernel

/-- Die Ausnahme für Bundessache schließt jede Anlage aus. -/
theorem bundessache_sperrt (a : Anlage) : anwendbar a .ja = .nein := by
  unfold anwendbar
  cases erfasstNachAbs1 a <;> rfl

/-! ## Beispiele -/

example : erfasstNachAbs1 (.feuerung 50000) = .ja ∧ erfasstNachAbs1 (.feuerung 49999) = .nein := by decide
example : erfasstNachAbs1 (.gefluegel 40000) = .offen ∧ erfasstNachAbs1 (.gefluegel 39999) = .nein ∧ erfasstNachAbs1 (.gefluegel 40001) = .ja := by decide
example : erfasstNachAbs1 (.mastschweine 2000) = .offen ∧ erfasstNachAbs1 (.saeue 751) = .ja := by decide
example : erfasstNachAbs1 (.milch 200000) = .offen ∧ erfasstNachAbs1 (.schlachten 50001) = .ja ∧
    erfasstNachAbs1 (.tierkoerper 10000) = .offen := by decide
example : anwendbar (.sonstige .ja) .nein = .ja ∧ anwendbar (.sonstige .ja) .offen = .offen := by decide
example : aenderungErreicht (.gefluegel 40000) = .offen ∧ aenderungErreicht (.feuerung 50000) = .ja ∧
    aenderungErreicht (.gefluegel 39999) = .nein := by decide
example : aenderung .nein .nein .ja = .anzeige ∧ aenderung .nein .nein .nein = .keines ∧ aenderung .nein .offen .ja = .offen := by
  decide
/- Ausführung am 1. Juli 2026: vier Wochen davor ist der 3. Juni 2026. -/
example : anzeigeRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 6, 3⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 6, 5⟩ = .nein := by
  decide +kernel
/- Auflage ab Montag, 2. März 2026: sechs Wochen enden am 13. April 2026. -/
example : stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧ stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein := by
  decide +kernel
example : auslandsfristZulaessig 7 .ja = .nein ∧ auslandsfristZulaessig 8 .ja = .ja := by decide
example : genehmigung .ja .nein = .erteilen ∧ genehmigung .nein .ja = .mitAuflagen ∧ genehmigung .nein .nein = .abweisen ∧
    genehmigung .offen .ja = .offen := by decide
example : bodenueberwachungHoechstabstand false = some 10 ∧ bodenueberwachungHoechstabstand true = none := by decide
example : zukunftstechnikDauerZulaessig ⟨2026, 1, 15⟩ ⟨2026, 10, 14⟩ = .ja ∧ zukunftstechnikDauerZulaessig ⟨2026, 1, 15⟩ ⟨2026, 10, 15⟩ = .offen ∧
    zukunftstechnikDauerZulaessig ⟨2026, 1, 15⟩ ⟨2026, 10, 16⟩ = .nein := by decide +kernel
example : zukunftstechnikDauerZulaessig ⟨2026, 1, 15⟩ ⟨2026, 1, 14⟩ = .offen ∧
    stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen := by decide +kernel
example : mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = .ja ∧ mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = .nein := by
  decide +kernel
example : ueberpruefungsfristOffen ⟨2022, 3, 2⟩ ⟨2026, 3, 2⟩ = .ja ∧ ueberpruefungsfristOffen ⟨2022, 3, 2⟩ ⟨2026, 3, 3⟩ = .nein := by
  decide +kernel
example : anpassungRechtzeitig ⟨2022, 3, 2⟩ none ⟨2026, 3, 3⟩ = .nein ∧
    anpassungRechtzeitig ⟨2022, 3, 2⟩ (some ⟨2027, 3, 2⟩) ⟨2026, 3, 3⟩ = .ja := by decide +kernel
example : berichtRechtzeitig 2020 ⟨2021, 4, 30⟩ = .ja ∧ berichtRechtzeitig 2020 ⟨2021, 5, 20⟩ = .offen ∧
    berichtRechtzeitig 2020 ⟨2021, 6, 5⟩ = .nein := by decide +kernel
example : berichtRechtzeitig 2019 ⟨2020, 6, 15⟩ = .offen ∧ berichtRechtzeitig 2013 ⟨2014, 5, 1⟩ = .offen := by decide +kernel
example : inspektionsHoechstabstand .hoechste = some 12 ∧ inspektionsHoechstabstand .mittlere = none := by decide
example : nachpruefungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ = .ja ∧ nachpruefungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein := by
  decide +kernel
/- Zwei Monate ab 2. März 2026 enden am Samstag, 2. Mai: bis Montag, 4. Mai, ist die Verschiebung offen. -/
example : berichtsfristOffen ⟨2026, 3, 2⟩ false ⟨2026, 5, 2⟩ = .ja ∧ berichtsfristOffen ⟨2026, 3, 2⟩ false ⟨2026, 5, 4⟩ = .offen ∧
    berichtsfristOffen ⟨2026, 3, 2⟩ false ⟨2026, 5, 5⟩ = .nein := by decide +kernel
/- Ausführung am Sonntag, 12. Juli 2026: vier Wochen davor ist Sonntag, 14. Juni. -/
example : anzeigeRechtzeitig ⟨2026, 7, 12⟩ ⟨2026, 6, 12⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 7, 12⟩ ⟨2026, 6, 14⟩ = .offen ∧
    anzeigeRechtzeitig ⟨2026, 7, 12⟩ ⟨2026, 6, 15⟩ = .nein := by decide +kernel
example : anzeigeRechtzeitig ⟨2020, 5, 4⟩ ⟨2020, 4, 8⟩ = .offen ∧ anzeigeRechtzeitig ⟨2020, 5, 4⟩ ⟨2025, 1, 1⟩ = .nein ∧ anzeigeRechtzeitig ⟨2014, 5, 31⟩ ⟨2014, 4, 1⟩ = .offen := by
  decide +kernel
/- Frühjahr 2020: Die sechs Wochen ab 2. März laufen ab 1. Mai neu (bis 12. Juni). -/
example : stellungnahmeRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 6, 1⟩ = .offen := by decide +kernel
example : mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = .offen := by decide +kernel
/- Veröffentlichung am 29. Februar 2024: ein Jahr endet am 28. Februar 2025. -/
example : mitteilungRechtzeitig ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ = .ja ∧ mitteilungRechtzeitig ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ = .nein := by
  decide +kernel

/-! ## Parteien und Rechtsmittel, weitere Überprüfung -/

/-- § 4 Abs 3: die Parteien im Genehmigungsverfahren. -/
inductive Partei where
  | antragsteller
  | grundeigentuemer
  | nachbar
  | gemeinde
  | landesumweltanwaltschaft
  | umweltorganisation
  | auslaendischeOrganisation
  deriving DecidableEq, Repr

/-- § 4 Abs 10 und 11: Beschwerde (`revision = false`) an das Landesverwaltungsgericht und Revision (`revision = true`) als
    ausdrücklich eingeräumtes Recht. Für Antragsteller, Grundeigentümer und Nachbarn sagen die beiden Absätze nichts: `offen`.
    Umweltanwaltschaft und Organisationen nennt Abs 11 nur für die Beschwerde, ihre Revision ist hier `offen`.
    @key 20000403/p4/abs3
    @key 20000403/p4/abs10
    @key 20000403/p4/abs11 -/
def rechtsmittelEingeraeumt (p : Partei) (revision : Bool) : Wertung :=
  match p with
  | .gemeinde => .ja
  | .landesumweltanwaltschaft | .umweltorganisation | .auslaendischeOrganisation => if revision then .offen else .ja
  | .antragsteller | .grundeigentuemer | .nachbar => .offen

/-- § 10 Abs 3: Zusätzliche Überprüfung, wenn eine der vier Ziffern zutrifft (Verschmutzung, Betriebssicherheit, neue Vorschrift,
    Entwicklung des Standes der Technik ohne BVT-Schlussfolgerungen).
    @key 20000403/p10/abs3 -/
def zusaetzlichZuUeberpruefen (verschmutzung betriebssicherheit neueVorschrift standDerTechnik : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder verschmutzung betriebssicherheit) (Wertung.oder neueVorschrift standDerTechnik)

example : rechtsmittelEingeraeumt .gemeinde true = .ja ∧ rechtsmittelEingeraeumt .umweltorganisation false = .ja ∧
    rechtsmittelEingeraeumt .umweltorganisation true = .offen ∧ rechtsmittelEingeraeumt .nachbar false = .offen := by decide
example : zusaetzlichZuUeberpruefen .nein .nein .ja .nein = .ja ∧ zusaetzlichZuUeberpruefen .nein .nein .nein .nein = .nein ∧
    zusaetzlichZuUeberpruefen .offen .nein .nein .nein = .offen := by decide
/-! ## Nicht modellierte Stellen

@nicht-modelliert 20000403/p1/abs3: Bindet Verordnungen der Landesregierung an Art 17 der Industrieemissionsrichtlinie (nicht gelesen).
@nicht-modelliert 20000403/p2: die übrigen Begriffsbestimmungen; modelliert ist Z 2.
@nicht-modelliert 20000403/p7: die übrigen Inhalte des Bescheids; modelliert ist der Höchstabstand der Z 5.
@nicht-modelliert 20000403/p4/abs1: Liste der Antragsunterlagen (14 Ziffern); ob sie vollständig sind, ist Sache des Verfahrens.
@nicht-modelliert 20000403/p4/abs2: Ermessen der Behörde über zusätzliche oder entbehrliche Unterlagen.
@nicht-modelliert 20000403/p4/abs5: erneute Auflage bei Aktualisierung einer Genehmigung mit Ausnahme; die Frist ist die des Abs 4.
@nicht-modelliert 20000403/p4/abs6: später zugängliche Informationen werden aufgelegt; ohne eigene Frist.
@nicht-modelliert 20000403/p4/abs8: Entfall anderer landesrechtlicher Bewilligungen; hängt an deren Vorschriften.
@nicht-modelliert 20000403/p4/abs9: Koordinierung mit bundesrechtlichen Verfahren.
@nicht-modelliert 20000403/p5/abs1: Übermittlung an den betroffenen Staat (Auslöser sind Wertungen ohne Frist).
@nicht-modelliert 20000403/p5/abs2a: Mitteilung der Entscheidung an die konsultierten Staaten.
@nicht-modelliert 20000403/p5/abs3: Vorgehen bei Verfahren eines anderen Staates.
@nicht-modelliert 20000403/p5/abs4: Gegenseitigkeit und Staatsverträge.
@nicht-modelliert 20000403/p6/abs1a: Maßstab für den Stand der Technik ohne BVT-Schlussfolgerung (Anhang III IE-Richtlinie, nicht gelesen).
@nicht-modelliert 20000403/p6/abs1b: Gleichwertigkeit ohne assoziierte Emissionswerte; reine Wertung.
@nicht-modelliert 20000403/p6/abs1c: Auflagen nach dem Stand der Technik ohne BVT-Schlussfolgerung.
@nicht-modelliert 20000403/p6/abs2: Bescheid und sechs Wochen Auflage der Entscheidung; an die Auflage knüpft der Absatz keine Rechtsfolge.
@nicht-modelliert 20000403/p6/abs3: Inhalt der Veröffentlichung im Internet.
@nicht-modelliert 20000403/p6/abs4: Kenntnisnahme der Anzeige mit Auflagen; Erforderlichkeit und Auflagen sind Ermessen.
@nicht-modelliert 20000403/p8/abs1: Messpunkt der Emissionsgrenzwerte.
@nicht-modelliert 20000403/p8/abs2: Festsetzung der Grenzwerte nach den BVT-Schlussfolgerungen (Unionsrecht, nicht gelesen).
@nicht-modelliert 20000403/p8/abs3: weniger strenge Grenzwerte nach Kosten-Nutzen-Bewertung.
@nicht-modelliert 20000403/p8/abs5: zusätzliche Auflagen wegen Umweltqualitätsnormen.
@nicht-modelliert 20000403/p8/abs6: Treibhausgase im Emissionshandel (Emissionszertifikategesetz 2011, nicht gelesen).
@nicht-modelliert 20000403/p8/abs7: Änderung alter Bescheide zum Emissionshandel.
@nicht-modelliert 20000403/p10/abs2a: längerer Zeitraum im Bescheid; Ermessen unter § 8 Abs 3.
@nicht-modelliert 20000403/p10/abs4: Aufforderung zum Sanierungskonzept mit angemessener Frist.
@nicht-modelliert 20000403/p10/abs5: Antrag oder Anzeige in der von der Behörde gesetzten Frist.
@nicht-modelliert 20000403/p10/abs6: Informationen auf Verlangen.
@nicht-modelliert 20000403/p12/abs1: Zutritts-, Einsichts- und Auskunftspflichten.
@nicht-modelliert 20000403/p10/abs7: Befugnis und Pflicht der Behörde zur Schließung; ob die Anpassung nach Ablauf der Fristen fehlt und von
welchen Anlagenteilen eine Verschmutzung ausgeht, ist Feststellung im Einzelfall, die Partei hat keine Frist und keinen Betrag.
@nicht-modelliert 20000403/p12/abs4: Aufforderung zur Herstellung des rechtmäßigen Zustands und Anordnung von Maßnahmen; Verdacht,
angemessene Frist und erforderliche Maßnahmen bestimmt die Behörde.
@nicht-modelliert 20000403/p12/abs5: Schließungspflicht der Behörde bei offenkundig fehlender Genehmigung; die Offenkundigkeit ist eine
Feststellung, eine Frist oder Zahl enthält der Absatz nicht.
@nicht-modelliert 20000403/p12/abs6: Maßnahmenpflicht der Behörde bei Gefährdung; die Gefährdung ist eine Wertung, eine Frist oder Zahl
enthält der Absatz nicht.
@nicht-modelliert 20000403/p12/abs7: keine aufschiebende Wirkung der Beschwerde gegen diese Bescheide und Aufhebung der Maßnahmen
„ehestmöglich“, keine rechenbare Frist.
@nicht-modelliert 20000403/p12/abs8: nachträgliche Vorschreibung von Maßnahmen.
@nicht-modelliert 20000403/p12/abs9: unverzügliche Meldung und Maßnahmen bei Vorfällen; „unverzüglich“ ist keine rechenbare Frist.
@nicht-modelliert 20000403/p12/abs9a: Anordnungen der Behörde bei Vorfällen und Verstößen.
@nicht-modelliert 20000403/p12/abs10: Aufhebung oder Änderung von Auflagen.
@nicht-modelliert 20000403/p12/abs11: Auftrag bei Auflassung ohne die nötigen Maßnahmen.
@nicht-modelliert 20000403/p13/abs1: Inspektionspflicht ohne eigenen Abstand; dieser steht in Abs 2.
@nicht-modelliert 20000403/p13/abs1a: Umweltinspektionsplan der Landesregierung.
@nicht-modelliert 20000403/p13/abs1b: Inhalt des Plans.
@nicht-modelliert 20000403/p13/abs3: Kriterien der Risikobeurteilung.
@nicht-modelliert 20000403/p13/abs4: nicht routinemäßige Inspektionen „sobald wie möglich“.
@nicht-modelliert 20000403/p13/abs6: Maßnahmen aus dem Bericht in angemessener Frist.
-/

end AustrianLawLean.SbgUIG.Anlagen
