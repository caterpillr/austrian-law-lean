import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Bergsportführergesetz: Antrag, Genehmigungsfiktion, Erlöschen, Ruhendstellung, Strafen, Altrechte

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000715` (Abruf 24. Dezember 2026). Dokumentnummern (alle seit 1. April 2011):
§ 12 `LSB40012271`, § 14 `LSB40012273`, § 15 `LSB40012274`, § 30 `LSB40012289`, § 32 `LSB40012291`.

## Geltungsbeginn

Jede Funktion nimmt den maßgeblichen Tag und antwortet vor dem 1. April 2011 mit `none` (§ 32 Abs 1: davor galt das
Salzburger Bergführergesetz).
Ohne Tag ist `altfortbildungErfuellt`: Sie rechnet nur die Nachfrist des § 32 Abs 2 aus dem Jahr 2011/2012.

## Wortlaut

* **§ 14 Abs 1 Satz 2:** „Die Nachweise gemäß § 13 Abs 2 bis 4 dürfen nicht älter als drei Monate sein.“
* **§ 14 Abs 3 Satz 1:** „Die Bewilligung gilt als erteilt, wenn die Landesregierung nicht binnen einer Entscheidungsfrist von drei
  Monaten den Bescheid erlässt.“
* **§ 15 Abs 2 Z 2:** „ein Bergsportführer der Verpflichtung zur Teilnahme an Fortbildungsveranstaltungen öfter als zweimal nicht
  nachgekommen ist.“
* **§ 15 Abs 3 Satz 3:** „Er wird mit dem Einlangen der Verzichtserklärung bei der Landesregierung unwiderruflich und wirkt, wenn nicht
  in der Verzichtserklärung ein späterer Zeitpunkt angegeben ist, ab diesem Zeitpunkt.“
* **§ 15 Abs 4 Satz 3:** „Ist der Zeitraum zwischen dem Tag der Ruhendstellung und der Erklärung über die Wiederaufnahme der Tätigkeit
  größer als der Zeitraum zwischen den zwingend vorgeschriebenen Fortbildungsmaßnahmen bei durchgehend aktiven Bergsportführern, ist in
  der Erklärung über die Wiederaufnahme der Tätigkeit der Besuch eines Fortbildungskurses nachzuweisen, damit die Befugnis wieder wirksam
  wird.“
* **§ 30 Abs 2:** „Verwaltungsübertretungen gemäß Abs 1 sind mit Geldstrafe bis zu 5.000 € und für den Fall der Uneinbringlichkeit mit
  Ersatzfreiheitsstrafe bis zu einer Woche zu ahnden.“
* **§ 30 Abs 3 (Anfang):** „Neben der Verhängung einer Geldstrafe ist das vorübergehende Verbot der Tätigkeit als Bergsportführer für die
  Dauer von höchstens zwei Jahren auszusprechen“
* **§ 32 Abs 2 Satz 2:** „Liegt eine Fortbildung zum Zeitpunkt des Inkrafttretens dieses Gesetzes bereits länger als zwei Jahre zurück,
  so ist innerhalb eines Jahres ab Inkrafttreten dieses Gesetzes eine den bisher geltenden Vorschriften entsprechende Fortbildung zu
  absolvieren.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 24. 12. 2026 (Suchwort ‚Bergsportführergesetz‘, Justiz, Vwgh, Lvwg, Vfgh, Rechtssätze): keine Treffer zum Salzburger Gesetz (19 Treffer bei Lvwg zu anderen Ländern, vor allem Tirol). Entscheidungstexte dieses Gesetzes wurden am
22. und 23. 12. 2026 gesucht (siehe `SbgBSFG.Bergfuehrer`), ohne Entscheidung zu den hier modellierten Paragraphen. Kein Rechtssatz in diesem Modul.

## Befunde

* **Die Fiktion schlägt ein `nein` der Voraussetzungen (`fiktion_ohne_bescheid`):** Erlässt die Landesregierung binnen drei Monaten keinen
  Bescheid, gilt die Bewilligung als erteilt, gleich ob die Voraussetzungen des § 13 erfüllt sind. `SbgBSFG.Bergfuehrer.erteilungsfaehig`
  sagt daher nur, ob sie erteilt werden darf, nicht ob jemand sie hat.
* **Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt):** Ob die Frist der Behörde an einem freien Tag auf den nächsten
  Werktag rückt (§ 33 Abs 2 AVG), ist hier nicht entschieden; am Tag dazwischen ist das Ergebnis `offen`. Ebenso sagt das Gesetz nicht,
  ab wann die Frist bei unvollständigen Anträgen läuft; `eingang` ist der Tag, den der Aufrufer dafür hält.
* **Prüfungszeugnis ohne Altersgrenze:** § 14 Abs 1 nennt „§ 13 Abs 2 bis 4“, nicht Abs 5: Das Zeugnis über die Prüfung darf älter sein
  (`nachweisArt_pruefungszeugnis`).

## Nicht modelliert

* §§ 1 bis 6 (Anwendungsbereich, Befugnisumfang, Dienstleistung) stehen in `SbgBSFG.Umfang`, §§ 7 und 12 in `SbgBSFG.Pflichten`, §§ 8 bis
  11 in `SbgBSFG.Ausbildung`, §§ 16 bis 29 in `SbgBSFG.Verband`.
* § 30 Abs 3: ob das Verbot auszusprechen ist (Prognose); modelliert ist nur die Höchstdauer.
* § 32 Abs 3 ff außer dem Übergangsrecht für Canyoningführer (30 Tage, zwei Jahre), Abs 4 (Bundessportakademie gilt zwei Jahre als
  Ausbildung und Prüfung) und Abs 5, 6 (Verband, Aufnahme als Mitglied).
* § 32 Abs 2 Satz 1 (eine am 1. April 2011 aufrechte Bergführerbewilligung gilt als Berg- und Schiführerbewilligung): nichts zu rechnen.
* Die COVID-19-Sonderregeln für Fristen im Frühjahr 2020 (`antragsstand` antwortet dort `none`).
* Verfolgungsverjährung (§ 31 VStG) und das Günstigkeitsprinzip (§ 1 Abs 2 VStG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 14, 15, 30, 32 Salzburger Bergsportführergesetz | `fiktion_ohne_bescheid`, `entzug_fortbildung_grenze`, `sbg_strafe_hoechstens`, `altbewilligung_fortbildung_grenze`

namespace AustrianLawLean.SbgBSFG.Befugnis

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Inkrafttreten des Gesetzes (§ 32 Abs 1). -/
def inkraft : Datum := ⟨2011, 4, 1⟩

/-- `some antwort` ab dem Inkrafttreten, sonst `none`. -/
def ab {α : Type} (tag : Datum) (antwort : α) : Option α :=
  if Datum.le inkraft tag then some antwort else none

/-! ## Nachweise (§ 14 Abs 1) -/

/-- Art eines Nachweises nach § 13. -/
inductive Nachweis where
  /-- § 13 Abs 2: ärztliches Zeugnis. -/
  | aerztlichesZeugnis
  /-- § 13 Abs 3: Strafregisterbescheinigung. -/
  | strafregister
  /-- § 13 Abs 4: Bestätigung der Haftpflichtversicherung. -/
  | versicherung
  /-- § 13 Abs 5: Prüfungszeugnis. -/
  | pruefungszeugnis
  deriving DecidableEq, Repr

/-- § 14 Abs 1: Ist der Nachweis bei der Einbringung alt genug? Die Grenze gilt nur für Abs 2 bis 4 (**Lesart**: genau drei Monate alt
    ist nicht älter; maßgeblich ist die Einbringung). -/
def nachweisAktuell (art : Nachweis) (ausgestellt einbringung : Datum) : Option Bool :=
  if Datum.lt einbringung ausgestellt then none else
  ab einbringung <|
    match art with
    | .pruefungszeugnis => true
    | _ => Datum.le einbringung (ausgestellt.plusMonate 3)

/-- Das Prüfungszeugnis hat keine Altersgrenze. -/
theorem nachweisArt_pruefungszeugnis (ausgestellt einbringung : Datum) (h : Datum.le inkraft einbringung = true)
    (ha : Datum.lt einbringung ausgestellt = false) :
    nachweisAktuell .pruefungszeugnis ausgestellt einbringung = some true := by
  unfold nachweisAktuell ab
  simp [h, ha]

example : nachweisAktuell .pruefungszeugnis ⟨2001, 1, 1⟩ ⟨2026, 1, 1⟩ = some true :=
  nachweisArt_pruefungszeugnis _ _ (by decide) (by decide)

/-- Die drei Monate, beide Seiten. -/
theorem sbg_nachweis_grenze :
    nachweisAktuell .strafregister ⟨2026, 3, 10⟩ ⟨2026, 6, 10⟩ = some true ∧
    nachweisAktuell .versicherung ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some false ∧
    nachweisAktuell .aerztlichesZeugnis ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some false ∧
    nachweisAktuell .strafregister ⟨2011, 3, 1⟩ ⟨2011, 3, 31⟩ = none := by decide

/-! ## Genehmigungsfiktion (§ 14 Abs 3) -/

/-- Stand eines Antrags auf Bewilligung an einem Tag. -/
inductive Antragsstand where
  /-- Ein Bescheid erging rechtzeitig; die Bewilligung hängt an seinem Inhalt. -/
  | bescheid
  /-- Die Bewilligung gilt als erteilt. -/
  | fingiert
  /-- Offen, ob die Frist an einem freien Tag verschoben ist. -/
  | offen
  /-- Die Frist läuft noch. -/
  | laeuft
  deriving DecidableEq, Repr

/-- § 14 Abs 3: `eingang` ist der Tag, ab dem die drei Monate laufen; `bescheid` der Tag der Erlassung (Zustellung), `heute` der Tag der
    Betrachtung. Die Frist endet am selben Monatstag drei Monate später; ob sie an einem freien Tag auf den nächsten Werktag rückt, ist
    offen (`Grundlagen.rechtzeitigMitOderOhneVerschiebung`). Reicht die Frist in die Zeit vom
    22. März bis 30. April 2020 (Sonderrecht wegen COVID-19 für Fristen in Verwaltungsverfahren), antwortet das Modell mit `none`, auch
    wenn das Ende auf den Samstag davor (21. März) fällt und durch Verschiebung in diese Zeit käme. Ein Bescheid vor dem Eingang ist
    unmöglich (`none`). -/
def antragsstand (eingang : Datum) (bescheid : Option Datum) (heute : Datum) : Option Antragsstand :=
  let ende := eingang.plusMonate 3
  if Datum.le eingang ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 21⟩ ende then none else
  if (bescheid.map (fun b => Datum.lt b eingang)).getD false then none else
  ab eingang <|
    let ergangen : Wertung :=
      match bescheid with
      | some b => if Datum.le b heute then rechtzeitigMitOderOhneVerschiebung ende b else .nein
      | none => .nein
    match ergangen with
    | .ja => .bescheid
    | .offen => .offen
    | .nein =>
      match rechtzeitigMitOderOhneVerschiebung ende heute with
      | .ja => .laeuft
      | .offen => .offen
      | .nein => .fingiert

/-- Ohne Bescheid und nach Ablauf der Frist gilt die Bewilligung als erteilt, unabhängig von den Voraussetzungen (die Funktion liest sie
    nicht). -/
theorem fiktion_ohne_bescheid :
    antragsstand ⟨2026, 1, 12⟩ none ⟨2026, 4, 12⟩ = some .laeuft ∧
    antragsstand ⟨2026, 1, 12⟩ none ⟨2026, 4, 14⟩ = some .fingiert ∧
    antragsstand ⟨2026, 1, 12⟩ (some ⟨2026, 3, 30⟩) ⟨2026, 6, 1⟩ = some .bescheid ∧
    antragsstand ⟨2026, 1, 12⟩ (some ⟨2026, 5, 4⟩) ⟨2026, 6, 1⟩ = some .fingiert ∧
    antragsstand ⟨2026, 1, 12⟩ (some ⟨2026, 1, 11⟩) ⟨2026, 6, 1⟩ = none ∧
    antragsstand ⟨2026, 1, 12⟩ (some ⟨2026, 1, 12⟩) ⟨2026, 6, 1⟩ = some .bescheid ∧
    antragsstand ⟨2026, 1, 12⟩ (some ⟨2026, 3, 30⟩) ⟨2026, 3, 30⟩ = some .bescheid ∧
    antragsstand ⟨2026, 1, 12⟩ (some ⟨2026, 5, 4⟩) ⟨2026, 4, 14⟩ = some .fingiert := by decide +kernel

/-- Fristen, die in die Zeit vom 22. März bis 30. April 2020 reichen, beurteilt das Modell nicht. -/
theorem fiktion_covid_fenster :
    antragsstand ⟨2019, 12, 20⟩ none ⟨2020, 9, 1⟩ = some .fingiert ∧
    antragsstand ⟨2019, 12, 21⟩ none ⟨2020, 9, 1⟩ = none ∧
    antragsstand ⟨2020, 4, 30⟩ none ⟨2020, 9, 1⟩ = none ∧
    antragsstand ⟨2020, 5, 1⟩ none ⟨2020, 9, 1⟩ = some .fingiert := by decide +kernel

/-- Fällt das Fristende auf einen Sonntag (12. April 2026), ist der Montag offen und erst der Dienstag die Fiktion; an einem Werktag (14.
    April 2026, Dienstag) gibt es keinen offenen Tag. -/
theorem fiktion_freier_tag :
    antragsstand ⟨2026, 1, 12⟩ none ⟨2026, 4, 13⟩ = some .offen ∧
    antragsstand ⟨2026, 1, 14⟩ none ⟨2026, 4, 14⟩ = some .laeuft ∧
    antragsstand ⟨2026, 1, 14⟩ none ⟨2026, 4, 15⟩ = some .fingiert ∧
    antragsstand ⟨2011, 3, 31⟩ none ⟨2012, 1, 1⟩ = none := by decide +kernel

/-! ## Erlöschen und Entziehung (§ 15) -/

/-- § 15 Abs 2 (nach § 12 Abs 2 entschuldigte Versäumnisse sind nicht mitzuzählen): Hat die Landesregierung die Befugnis zu entziehen? Weggefallen ist eine Voraussetzung (Wertung, weil Verlässlichkeit und
    Eignung dazu gehören), oder die Fortbildungspflicht wurde öfter als zweimal nicht erfüllt. -/
def entzug (tag : Datum) (voraussetzungWeggefallen : Wertung) (fortbildungVersaeumt : Nat) : Option Wertung :=
  ab tag (if 2 < fortbildungVersaeumt then .ja else voraussetzungWeggefallen)

/-- Zweimal versäumt reicht nicht, dreimal schon; ein Wegfall einer Voraussetzung reicht für sich. -/
theorem entzug_fortbildung_grenze :
    entzug ⟨2026, 1, 1⟩ .nein 2 = some .nein ∧
    entzug ⟨2026, 1, 1⟩ .nein 3 = some .ja ∧
    entzug ⟨2026, 1, 1⟩ .offen 2 = some .offen ∧
    entzug ⟨2026, 1, 1⟩ .offen 3 = some .ja ∧
    entzug ⟨2026, 1, 1⟩ .ja 0 = some .ja ∧
    entzug ⟨2011, 3, 31⟩ .ja 3 = none := by decide

/-- § 15 Abs 3: Ab wann wirkt der Verzicht? Ab dem Einlangen, außer die Erklärung nennt einen späteren Tag. Ein früher genannter Tag
    zählt nicht („ein späterer Zeitpunkt“). -/
def verzichtWirksam (einlangen : Datum) (angegeben : Option Datum) : Option Datum :=
  ab einlangen <|
    match angegeben with
    | some d => if Datum.lt einlangen d then d else einlangen
    | none => einlangen

/-- Ein früher angegebener Tag wirkt nicht zurück. -/
theorem sbg_verzicht_beispiele :
    verzichtWirksam ⟨2026, 4, 1⟩ none = some ⟨2026, 4, 1⟩ ∧
    verzichtWirksam ⟨2026, 4, 1⟩ (some ⟨2026, 3, 1⟩) = some ⟨2026, 4, 1⟩ ∧
    verzichtWirksam ⟨2026, 4, 1⟩ (some ⟨2026, 12, 31⟩) = some ⟨2026, 12, 31⟩ ∧
    verzichtWirksam ⟨2011, 3, 31⟩ none = none := by decide

/-- § 15 Abs 4: Braucht die Wiederaufnahme den Nachweis eines Fortbildungskurses? Ja, wenn mehr als zwei Jahre (der Abstand nach § 12
    Abs 1) zwischen Ruhendstellung und Erklärung liegen. -/
def kursNoetig (ruhendSeit wiederaufnahme : Datum) : Option Bool :=
  if Datum.lt wiederaufnahme ruhendSeit then none else
  ab wiederaufnahme (Datum.lt (ruhendSeit.plusJahre 2) wiederaufnahme)

/-- Genau zwei Jahre sind nicht „größer“. -/
theorem kurs_noetig_grenze :
    kursNoetig ⟨2024, 5, 3⟩ ⟨2026, 5, 3⟩ = some false ∧
    kursNoetig ⟨2024, 5, 3⟩ ⟨2026, 5, 4⟩ = some true := by decide

/-! ## Strafen (§ 30) -/

/-- Die vier Tatbestände des § 30 Abs 1. -/
inductive Tatbestand where
  /-- Z 1: Tätigkeit ohne Befugnis ausüben oder anbieten. -/
  | taetigkeitOhneBefugnis
  /-- Z 2: unbefugte Berufsbezeichnung. -/
  | bezeichnung
  /-- Z 3: unbefugtes oder verwechselbares Abzeichen. -/
  | abzeichen
  /-- Z 4: als Bergsportführer Gebote und Verbote des Gesetzes nicht einhalten. -/
  | pflichtverletzung
  deriving DecidableEq, Repr

/-- Höchstmaß der Strafe nach § 30 Abs 2. -/
structure Strafrahmen where
  /-- höchste Geldstrafe in Cent. -/
  geldCent : Nat
  /-- höchste Ersatzfreiheitsstrafe in Tagen. -/
  ersatzTage : Nat
  deriving DecidableEq, Repr

/-- § 30 Abs 1 und 2: kein Rahmen, wenn die Tat den Tatbestand einer gerichtlich strafbaren Handlung bildet. Für alle vier Tatbestände
    gilt derselbe Rahmen. -/
def strafrahmen (tattag : Datum) (_t : Tatbestand) (gerichtlich : Bool) : Option Strafrahmen :=
  if gerichtlich then none else ab tattag ⟨500000, 7⟩

/-- Der Tatbestand der Z 1 bis 4 ändert den Rahmen nie. -/
theorem strafrahmen_tatbestand_gleich (tag : Datum) (t t' : Tatbestand) (g : Bool) : strafrahmen tag t g = strafrahmen tag t' g := rfl

/-- Kein Rahmen übersteigt 5 000 Euro und eine Woche. -/
theorem sbg_strafe_hoechstens (tag : Datum) (t : Tatbestand) (g : Bool) (r : Strafrahmen) (h : strafrahmen tag t g = some r) :
    r.geldCent ≤ 500000 ∧ r.ersatzTage ≤ 7 := by
  unfold strafrahmen ab at h
  split at h
  · cases h
  · split at h
    · injection h with h
      subst h
      decide
    · cases h

example : (⟨500000, 7⟩ : Strafrahmen).geldCent ≤ 500000 :=
  (sbg_strafe_hoechstens ⟨2026, 1, 1⟩ .bezeichnung false _ (by decide)).1

/-- Beispiele: Subsidiarität und Geltungsbeginn. -/
theorem straf_beispiele :
    strafrahmen ⟨2026, 1, 1⟩ .taetigkeitOhneBefugnis false = some ⟨500000, 7⟩ ∧
    strafrahmen ⟨2026, 1, 1⟩ .taetigkeitOhneBefugnis true = none ∧
    strafrahmen ⟨2011, 3, 31⟩ .abzeichen false = none := by decide

/-- § 30 Abs 3: Liegt die Dauer eines Tätigkeitsverbots (in Monaten) innerhalb der Höchstdauer von zwei Jahren? Ob es auszusprechen ist
    (Prognose, ob die Tätigkeit Bergsportwesen oder Tourismus schädigt), ist nicht modelliert. -/
def verbotsdauerZulaessig (tattag : Datum) (monate : Nat) : Option Bool :=
  ab tattag (decide (monate ≤ 24))

/-- Die Höchstdauer, beide Seiten. -/
theorem verbotsdauer_grenze :
    verbotsdauerZulaessig ⟨2026, 1, 1⟩ 24 = some true ∧ verbotsdauerZulaessig ⟨2026, 1, 1⟩ 25 = some false := by decide

/-! ## Altrechte (§ 32 Abs 2, 3) -/

/-- § 32 Abs 2 Satz 2: Rechtzeitigkeit der nachzuholenden Fortbildung. Nachzuholen ist nur, wenn die letzte Fortbildung am 1. April 2011
    länger als zwei Jahre zurücklag (vor dem 1. April 2009). Die Jahresfrist endet am 1. April 2012, einem Sonntag; ob sie auf den
    Montag rückt, ist offen. `nachgeholt = none`: die Fortbildung wurde nicht nachgeholt. -/
def altfortbildungErfuellt (letzte : Datum) (nachgeholt : Option Datum) : Wertung :=
  if Datum.lt letzte ⟨2009, 4, 1⟩ then
    match nachgeholt with
    | some d => if Datum.le inkraft d then rechtzeitigMitOderOhneVerschiebung ⟨2012, 4, 1⟩ d else .offen
    | none => .nein
  else .ja

/-- Beide Grenzen: Alter der letzten Fortbildung und Ende der Nachfrist. -/
theorem altbewilligung_fortbildung_grenze :
    altfortbildungErfuellt ⟨2009, 4, 1⟩ none = .ja ∧
    altfortbildungErfuellt ⟨2009, 3, 31⟩ none = .nein ∧
    altfortbildungErfuellt ⟨2009, 3, 31⟩ (some ⟨2012, 4, 1⟩) = .ja ∧
    altfortbildungErfuellt ⟨2009, 3, 31⟩ (some ⟨2012, 4, 2⟩) = .offen ∧
    altfortbildungErfuellt ⟨2009, 3, 31⟩ (some ⟨2012, 4, 3⟩) = .nein := by decide +kernel

/-- § 32 Abs 3 Satz 2: Wer vor dem 1. April 2011 an mindestens 30 Tagen erwerbsmäßig Canyoningtouren geführt hat, durfte bis zum
    Ablauf von zwei Jahren weiter führen. Am 1. April 2013 (Ende) antwortet das Modell `offen`. `nein` betrifft nur Satz 2, nicht die Sätze 1 und 3. -/
def canyoningUebergang (tag : Datum) (tageVorher : Nat) : Option Wertung :=
  ab tag <|
    if tageVorher < 30 then .nein
    else if Datum.lt tag ⟨2013, 4, 1⟩ then .ja
    else if tag = ⟨2013, 4, 1⟩ then .offen
    else .nein

/-- Schwelle von 30 Tagen und Ende der zwei Jahre. -/
theorem canyoning_grenzen :
    canyoningUebergang ⟨2012, 1, 1⟩ 29 = some .nein ∧
    canyoningUebergang ⟨2012, 1, 1⟩ 30 = some .ja ∧
    canyoningUebergang ⟨2013, 3, 31⟩ 30 = some .ja ∧
    canyoningUebergang ⟨2013, 4, 1⟩ 30 = some .offen ∧
    canyoningUebergang ⟨2013, 4, 2⟩ 30 = some .nein := by decide

end AustrianLawLean.SbgBSFG.Befugnis
