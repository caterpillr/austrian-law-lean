import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# NÖ GVG 2007: Antrag, Interessentenverfahren, ausländische Personen, Unwirksamkeit, Versteigerung und Strafen (§§ 10 bis 40)

Fassung: RIS, NÖ Grundverkehrsgesetz 2007, Gesetzesnummer 20001061 (Landesrecht Niederösterreich), Fassung vom
25. Dezember 2026, CC BY 4.0. Dokumentnummern: § 10 (`LNO40088270`), § 11 (`LNO40041035`), § 17 (`LNO40012347`), § 18 (`LNO40041042`),
§ 19 (`LNO40012349`), § 22 (`LNO40012352`), § 24 (`LNO40082581`), § 25 (`LNO40012355`), § 27 (`LNO40012357`),
§ 30 (`LNO40041054`), § 31 (`LNO40012361`), § 32 (`LNO40041056`), § 38 (`LNO40041062`), § 39 (`LNO40041063`),
§ 40 (`LNO40082597`); zum Vergleich die frühere Fassung des § 10 (`LNO40012340`).

Zitate:
* **§ 10 Abs 1:** „Der Rechtserwerber oder die Rechtserwerberin muss innerhalb von drei Monaten ab Vertragsabschluss bei
  der Grundverkehrsbehörde schriftlich um Genehmigung ansuchen.“
* **§ 11 Abs 3:** „Die Anmeldefrist beträgt drei Wochen und beginnt mit dem Tag der Übermittlung der Kundmachung an die
  Bezirksbauernkammer.“
* **§ 11 Abs 8:** „Langt bei der Grundverkehrsbehörde weder eine fachlich begründete Stellungnahme noch eine
  Interessentenanmeldung ein, hat sie das Rechtsgeschäft zu genehmigen, wenn kein Grund vorliegt, der einer Genehmigung
  offensichtlich entgegensteht.“
* **§ 24:** „spätestens aber drei Monate nach dem jeweiligen Einlangen zu entscheiden.“
* **§ 31 Abs 3:** „Wird von der Behörde innerhalb dieser Frist keine Entscheidung gefällt, gilt die Zulassung als erteilt.“
* **§ 38 Abs 2:** „Die Verfolgungs - und Strafbarkeitsverjährung beginnt im Falle des Abs. 1 Z 1 mit der Einbringung des
  Antrages, sonst mit der Beseitigung des rechtswidrigen Zustandes.“
* **§ 38 Abs 4:** „mit einer Geldstrafe bis € 21.800,-, im Falle der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe
  bis zu 3 Wochen zu bestrafen.“

## Rechtsprechung

* VwGH 15. 3. 2022, Ra 2019/11/0187, `ECLI:AT:VWGH:2022:RA2019110187.L04`: Folge eines verspäteten Antrags ist
  »nicht dessen Zurückweisung, sondern die Verhängung einer Verwaltungsstrafe« (`folgeVerspaetet`).
* VwGH 23. 9. 2026, Ro 2025/11/0011, `ECLI:AT:VWGH:2026:RO2025110011.J05`: Die Interessenteneigenschaft ist bereits
  während der Anmeldefrist glaubhaft zu machen; `anmeldungRechtzeitig` prüft nur den Tag, nicht diesen Inhalt.

## Geltungsbeginn

§ 40 Abs 1: „Dieses Gesetz tritt am 1. Jänner 2007 in Kraft.“ § 39 Abs 3 ordnet an, dass auf Rechtsgeschäfte, die vor dem
Ablauf des Tages der Kundmachung der Novelle LGBl. Nr. 38/2019 abgeschlossen wurden, die frühere Fassung anzuwenden ist. Die
Funktionen für vertragsgebundene Fristen geben für Verträge vor dem 7. Mai 2019 (dem Tag, ab dem das RIS die Fassung führt)
`none`. § 10 wurde mit 10. November 2026 geändert (Abs 4 über das Formular entfiel, LGBl. Nr. 52/2026); die Frist der drei
Monate ist gleich. § 24 gilt in der Fassung LGBl. Nr. 104/2025 erst seit 1. Jänner 2026 (§ 40 Abs 6); davor war er
entfallen. § 39 Abs 3 knüpft an den Vertragsabschluss: Die Funktionen für Übermittlung, Aufforderung oder Einlangen prüfen
nur deren Datum und setzen einen Vertrag ab dem 7. Mai 2019 voraus.

## Lesarten

* Antragsfristen: `Grundlagen.GrundverkehrFrist.antragsfrist` (Ende am freien Tag nach § 33 Abs 2 AVG oder Art 5
  EuFrÜb, sonst `offen`).
* Behördenfristen (§§ 11, 24, 30 bis 32): ob ein Ende am freien Tag verschoben wird, ist offen.
* Frühjahr 2020 (§§ 1, 2 und 6 COVID-19-VwBG): Berührt eine Frist den Zeitraum, ist das Ergebnis bis zum spätesten
  verlängerten Ende `offen` (Kopf von `Grundlagen.GrundverkehrFrist`).
* § 24 gilt nur, wenn mit dem Erwerb ein beruflicher Zweck verfolgt wird.
* `stellungnahmeNachAnmeldefrist` rechnet die 35 Tage am Stück. Endet die Anmeldefrist erst an einem späteren Werktag
  (Feiertag am 21. Tag), beginnen die zwei Wochen entsprechend später; dazwischen gibt die Funktion `offen`.

## Nicht modelliert

Inzwischen abgebildet, auch wenn unten noch genannt: `NoeGVG.Zwangsversteigerung` (§ 31 Abs 6 und 7), `NoeGVG.Erwerber` (§ 38 Abs 5).

* §§ 8, 9, 12 bis 17, 20, 21, 23, 26, 28, 29, 33 bis 37 (Gericht, Ortsvertretung, Behörden, Anhörungen, Grundbuch,
  Rückabwicklung im Einzelnen, Feilbietung, Feststellungsklage, Auflagen, Abgaben).
* § 11 Abs 7 Z 1; § 28 Abs 2 (eigene Verweigerungsregel bei der Rückabwicklung); § 33 (für Entscheidungen nach § 31 Abs 2
  gelten § 6 Abs 2 Z 1 und 4 nicht).
* § 31 Abs 5 bis 7 (geringstes Gebot, Ausfall des neuen Termins), § 38 Abs 3 (Versuch) und Abs 5 (Nutzungsverbot),
  Verschulden.
* Der Vorrang gerichtlich strafbarer Handlungen nach § 38 Abs 4.
* Rechtsprechung: VwGH-Rechtssätze zu §§ 11 und 38 abgefragt (erste Trefferseite); LVwG und OGH nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 40 NÖ GVG (Fristen, Interessenten, Ausländer, Versteigerung, Strafen) | `strafe_schliesst_aus`, `schweigen_laesst_zu`

namespace AustrianLawLean.NoeGVG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist antragsfristAnhaengig behoerdenfrist leistungsfristAnhaengig
  spaetestesEnde covidNeubeginn)

/-- Verträge ab diesem Tag unterliegen der Fassung der Novelle LGBl. Nr. 38/2019 (§ 39 Abs 3). -/
def novelle2019 : Datum := ⟨2019, 5, 7⟩

/-- § 24 in der geltenden Fassung seit diesem Tag (§ 40 Abs 6). -/
def paragraph24Ab : Datum := ⟨2026, 1, 1⟩

/-! ## Antrag (§§ 10, 22) -/

/-- § 10 Abs 1 und § 22 Abs 1: Ansuchen innerhalb von drei Monaten ab Vertragsabschluss. -/
def antragRechtzeitig (vertrag tag : Datum) : Option Wertung :=
  if Datum.lt vertrag novelle2019 then none
  else some (antragsfrist vertrag (Datum.plusMonate vertrag 3) tag)

/-- Vertrag am 2. März 2026: der 2. Juni ist rechtzeitig, der 3. Juni nicht; Vertrag von 2018 nicht geregelt. -/
example : antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some .ja
    ∧ antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein
    ∧ antragRechtzeitig ⟨2018, 3, 2⟩ ⟨2018, 4, 2⟩ = none := by decide +kernel

/-- Folgen eines nach § 10 Abs 1 verspäteten Antrags. -/
structure Folge where
  /-- Ist der Antrag deshalb zurückzuweisen? -/
  zurueckweisung : Bool
  /-- Ist eine Verwaltungsstrafe vorgesehen (§ 38 Abs 1 Z 1)? -/
  verwaltungsstrafe : Bool
  deriving DecidableEq, Repr

/-- § 38 Abs 1 Z 1 in der Auslegung des VwGH (`ECLI:AT:VWGH:2022:RA2019110187.L04`): `none`, solange nicht feststeht,
    dass der Antrag verspätet ist. -/
def folgeVerspaetet (rechtzeitig : Wertung) : Option Folge :=
  match rechtzeitig with
  | .nein => some ⟨false, true⟩
  | _ => none

/-- Rechtsprechungssatz (`ECLI:AT:VWGH:2022:RA2019110187.L04`): Keine Lage führt zur Zurückweisung wegen Verspätung. -/
theorem verspaetet_keine_zurueckweisung (w : Wertung) (f : Folge) (h : folgeVerspaetet w = some f) :
    f.zurueckweisung = false ∧ f.verwaltungsstrafe = true := by
  cases w <;> simp [folgeVerspaetet] at h
  subst h
  exact ⟨rfl, rfl⟩

/-- Antrag am 3. Juni 2026 zu einem Vertrag vom 2. März 2026: keine Zurückweisung, aber Strafe. -/
example : antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some .nein
    ∧ folgeVerspaetet .nein = some ⟨false, true⟩ ∧ folgeVerspaetet .ja = none := by decide +kernel

/-! ## Interessentenverfahren (§ 11) -/

/-- § 11 Abs 3: Anmeldefrist drei Wochen (21 Tage) ab der Übermittlung der Kundmachung an die Bezirksbauernkammer. -/
def anmeldungRechtzeitig (uebermittlung tag : Datum) : Option Wertung :=
  if Datum.lt uebermittlung novelle2019 then none
  else some (antragsfristAnhaengig uebermittlung (Datum.plusTage uebermittlung 21) (Datum.plusTage covidNeubeginn 21) tag)

/-- Übermittlung am 3. August 2026: der 24. August ist der 21. Tag, der 25. August zu spät. -/
example : anmeldungRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 8, 24⟩ = some .ja
    ∧ anmeldungRechtzeitig ⟨2026, 8, 3⟩ ⟨2026, 8, 25⟩ = some .nein := by decide +kernel

/-- § 11 Abs 7 Z 2: Stellungnahme der Bezirksbauernkammer innerhalb von zwei Wochen nach Ablauf der Anmeldefrist
    (Ende 21 Tage nach der Übermittlung, also 35 Tage). -/
def stellungnahmeNachAnmeldefrist (uebermittlung tag : Datum) : Option Wertung :=
  if Datum.lt uebermittlung novelle2019 then none
  else
    let rechnerisch := Datum.plusTage uebermittlung 35
    let spaet := Datum.plusTage (spaetestesEnde (Datum.plusTage uebermittlung 21)) 14
    let neu := Datum.plusTage covidNeubeginn 35
    some (match leistungsfristAnhaengig uebermittlung rechnerisch neu tag with
      | .ja => .ja
      | x => if leistungsfristAnhaengig uebermittlung spaet neu tag = .nein then x else .offen)

example : stellungnahmeNachAnmeldefrist ⟨2026, 8, 3⟩ ⟨2026, 9, 7⟩ = some .ja
    ∧ stellungnahmeNachAnmeldefrist ⟨2026, 8, 3⟩ ⟨2026, 9, 8⟩ = some .nein := by decide +kernel

/-- Ausgang des § 11 Abs 8 und 9. -/
inductive Weiter where
  /-- Abs 8: zu genehmigen. -/
  | genehmigen
  /-- Abs 9: weitere Ermittlungen (nach Stellungnahme oder Anmeldung). -/
  | ermitteln
  /-- Abs 8: kein Eingang, aber ein Grund steht offensichtlich entgegen oder ist offen: nicht nach Abs 8 zu genehmigen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 8 und 9. `entgegensteht`: ein Grund, der der Genehmigung offensichtlich entgegensteht. -/
def nachEingang (stellungnahme anmeldung : Bool) (entgegensteht : Wertung) : Weiter :=
  if stellungnahme || anmeldung then .ermitteln
  else match entgegensteht with
    | .nein => .genehmigen
    | _ => .offen

/-- Ohne Stellungnahme und Anmeldung und ohne entgegenstehenden Grund ist zu genehmigen. -/
theorem ohne_meldung_genehmigen : nachEingang false false .nein = .genehmigen := by decide

/-- Eine rechtzeitige Meldung führt nie unmittelbar zur Genehmigung. -/
theorem meldung_ermittelt (a : Bool) (w : Wertung) : nachEingang true a w = .ermitteln := by
  simp [nachEingang]

example : nachEingang false true .nein = .ermitteln ∧ nachEingang false false .ja = .offen := by decide

/-! ## Ausländische Personen (§§ 18, 19, 24) -/

/-- § 18 Abs 1: Tatsachen der Ausnahmen. -/
structure Ausnahme18 where
  /-- Z 1: gemeinsamer Erwerb von Ehegatten oder eingetragenen Partnern, von denen einer die Staatsbürgerschaft hat
      oder gleichgestellt ist. -/
  gemeinsamMitOesterreicher : Bool
  /-- Z 2: Ehegatten oder eingetragene Partner: Dauer der Ehe oder Partnerschaft in vollendeten Jahren; `none`, wenn
      es keine gibt. -/
  eheJahre : Option Nat
  /-- Z 2: Verwandte in gerader Linie oder Geschwister ohne Adoption. -/
  verwandt : Bool
  /-- Z 2: Verwandtschaft durch Adoption: Tag der Adoption; `none`, wenn keine. -/
  adoptionSeit : Option Datum
  /-- Der Tag, an dem die Dauer der Adoption beurteilt wird. -/
  stichtag : Datum
  /-- Z 3: Aufteilung zwischen früheren Ehegatten oder Partnern. -/
  aufteilung : Bool
  /-- Z 3: seit der Rechtskraft der Scheidung oder Auflösung höchstens zwei Jahre („innerhalb von zwei Jahren“). -/
  binnenZweiJahren : Bool
  /-- Z 4: Übertragung nach § 13 oder § 15 des Liegenschaftsteilungsgesetzes. -/
  liegenschaftsteilung : Bool

/-- § 18 Abs 1: Genehmigungsfrei? -/
def genehmigungsfrei18 (a : Ausnahme18) : Bool :=
  a.gemeinsamMitOesterreicher
    || (match a.eheJahre with | some j => decide (10 ≤ j) | none => false)
    || a.verwandt
    || (match a.adoptionSeit with | some d => Datum.lt (Datum.plusJahre d 10) a.stichtag | none => false)
    || (a.aufteilung && a.binnenZweiJahren)
    || a.liegenschaftsteilung

/-- Nach zehnjähriger Ehe frei, nach neun nicht; eine Adoption muss „seit mehr als zehn Jahren“ bestehen. -/
example : genehmigungsfrei18 ⟨false, some 10, false, none, ⟨2026, 6, 1⟩, false, false, false⟩ = true
    ∧ genehmigungsfrei18 ⟨false, some 9, false, none, ⟨2026, 6, 1⟩, false, false, false⟩ = false
    ∧ genehmigungsfrei18 ⟨false, none, false, some ⟨2016, 6, 1⟩, ⟨2026, 6, 1⟩, false, false, false⟩ = false
    ∧ genehmigungsfrei18 ⟨false, none, false, some ⟨2016, 6, 1⟩, ⟨2026, 6, 2⟩, false, false, false⟩ = true := by
  decide +kernel

/-- § 19 Z 1 bis 3: Voraussetzungen der Genehmigung. -/
structure Auslaender where
  /-- Z 1: staatspolitische oder sonstige öffentliche Interessen beeinträchtigt. -/
  interessenBeeintraechtigt : Wertung
  /-- Z 2 lit a: längste rechtskräftige Freiheitsstrafe eines inländischen Gerichts wegen Vorsatztaten in Monaten. -/
  freiheitsstrafeMonate : Nat
  /-- Z 2 lit b: rechtskräftig zu einer Freiheitsstrafe wegen eines Finanzvergehens verurteilt. -/
  finanzstrafeFreiheit : Bool
  /-- Z 3 lit a: Interesse des Landes oder einer Gemeinde. -/
  landesinteresse : Wertung
  /-- Z 3 lit b: Jahre mit Hauptwohnsitz in Österreich. -/
  hauptwohnsitzJahre : Nat

/-- § 19: Darf die Genehmigung erteilt werden? `nein`, wenn eine Voraussetzung fehlt. `ja` heißt nur: § 19 steht nicht entgegen („nur erteilen, wenn“ ist eine notwendige Bedingung). -/
def keinHindernisParagraph19 (a : Auslaender) : Wertung :=
  if decide (6 < a.freiheitsstrafeMonate) || a.finanzstrafeFreiheit then .nein
  else
    Wertung.und (Wertung.nicht a.interessenBeeintraechtigt)
      (if 10 ≤ a.hauptwohnsitzJahre then .ja else a.landesinteresse)

/-- Eine Freiheitsstrafe über sechs Monate oder eine Finanzstrafe mit Freiheitsstrafe schließt immer aus. -/
theorem strafe_schliesst_aus (a : Auslaender) (h : 6 < a.freiheitsstrafeMonate ∨ a.finanzstrafeFreiheit = true) :
    keinHindernisParagraph19 a = .nein := by
  unfold keinHindernisParagraph19
  rcases h with h | h <;> simp [h]

/-- Genau sechs Monate schaden nicht; zehn Jahre Hauptwohnsitz ersetzen das Landesinteresse. -/
example : keinHindernisParagraph19 ⟨.nein, 6, false, .nein, 10⟩ = .ja ∧ keinHindernisParagraph19 ⟨.nein, 7, false, .ja, 10⟩ = .nein
    ∧ keinHindernisParagraph19 ⟨.nein, 0, false, .nein, 9⟩ = .nein ∧ keinHindernisParagraph19 ⟨.nein, 0, false, .ja, 0⟩ = .ja := by
  decide

/-- § 24: Entscheidung bei beruflichem Zweck binnen drei Monaten ab Einlangen; die Bestimmung nennt als Behörde die
    Landesregierung und steht bei den Regeln für ausländische Personen (§§ 17 ff, **Lesart**: nur dort gerechnet). `none`: keine Frist des § 24 (kein
    beruflicher Zweck oder Einlangen vor dem 1. Jänner 2026). -/
def entscheidungBeruflich (einlangen tag : Datum) (beruflich : Bool) : Option Wertung :=
  if !beruflich || Datum.lt einlangen paragraph24Ab then none
  else some (behoerdenfrist einlangen (Datum.plusMonate einlangen 3) tag)

/-- Einlangen am 2. Februar 2026: die drei Monate enden am Samstag, dem 2. Mai; bis Montag, den 4. Mai, ist offen, ob das
    Ende verschoben ist, am 5. Mai ist die Frist vorbei. -/
example : entscheidungBeruflich ⟨2026, 2, 2⟩ ⟨2026, 5, 4⟩ true = some .offen
    ∧ entscheidungBeruflich ⟨2026, 2, 2⟩ ⟨2026, 5, 5⟩ true = some .nein
    ∧ entscheidungBeruflich ⟨2026, 2, 2⟩ ⟨2026, 5, 5⟩ false = none
    ∧ entscheidungBeruflich ⟨2025, 12, 1⟩ ⟨2026, 1, 5⟩ true = none := by decide +kernel

/-! ## Schwebezustand (§§ 25, 27) -/

/-- § 25 und § 27 Abs 1: Frist von vier Wochen nach Aufforderung durch die Behörde. -/
def nachAufforderung (aufforderung tag : Datum) : Option Wertung :=
  if Datum.lt aufforderung novelle2019 then none
  else some (antragsfristAnhaengig aufforderung (Datum.plusTage aufforderung 28) (Datum.plusTage covidNeubeginn 28) tag)

/-- § 27 Abs 4: Löschung, wenn die Genehmigung rechtskräftig versagt wird oder der Antrag nicht fristgerecht kommt. -/
def loeschung (versagtRechtskraeftig antragNichtFristgerecht : Bool) : Bool :=
  versagtRechtskraeftig || antragNichtFristgerecht

example : loeschung false false = false ∧ loeschung false true = true := by decide

/-! ## Versteigerung und Überbot (§§ 30 bis 32) -/

/-- § 30 Abs 1, § 31 Abs 2, § 32 Abs 1: Antrag innerhalb von vier Wochen (ab Aufforderung oder Bekanntmachung). -/
def antragBeimGericht (ereignis tag : Datum) : Option Wertung := nachAufforderung ereignis tag

/-- § 30 Abs 2: vier Monate ab Einlangen des vollständigen Antrags für den Bescheid. -/
def bescheidInDerFrist (einlangen tag : Datum) : Option Wertung :=
  if Datum.lt einlangen novelle2019 then none
  else some (behoerdenfrist einlangen (Datum.plusMonate einlangen 4) tag)

/-- § 31 Abs 2 und 3: Entscheidet die Behörde nicht binnen zehn Wochen (70 Tage) „nach dem Einlangen eines
    vollständigen Antrages“, gilt die Zulassung als erteilt. Ohne vollständigen Antrag läuft die Frist nicht (`nein`);
    zum verspäteten Antrag (nicht binnen vier Wochen) sagt das Modell nichts (`none`). -/
def zulassungGiltAlsErteilt (einlangen tag : Datum) (fristgerecht vollstaendig : Bool) : Option Wertung :=
  if Datum.lt einlangen novelle2019 || !fristgerecht then none
  else if !vollstaendig then some .nein
  else some (Wertung.nicht (behoerdenfrist einlangen (Datum.plusTage einlangen 70) tag))

example : zulassungGiltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 11, 11⟩ true false = some .nein
    ∧ zulassungGiltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 11, 11⟩ false true = none := by decide +kernel

/-- Am 71. Tag gilt die Zulassung als erteilt, am 70. nicht. -/
theorem schweigen_laesst_zu :
    zulassungGiltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 11, 11⟩ true true = some .ja
    ∧ zulassungGiltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 11, 10⟩ true true = some .nein := by decide +kernel

/-- § 31 Abs 4: mindestens sechs Monate zwischen Bekanntmachung und Versteigerung. **Lesart:** Der Termin genau sechs Monate nach der Bekanntmachung genügt. -/
def terminAbstandGenuegt (bekanntmachung termin : Datum) : Bool :=
  Datum.le (Datum.plusMonate bekanntmachung 6) termin

example : terminAbstandGenuegt ⟨2026, 2, 2⟩ ⟨2026, 8, 2⟩ = true ∧ terminAbstandGenuegt ⟨2026, 2, 2⟩ ⟨2026, 8, 1⟩ = false := by
  decide +kernel

/-! ## Strafen (§ 38) -/

/-- § 38 Abs 1 Z 1 bis 5. -/
inductive Uebertretung where
  /-- Z 1: Antrag nach §§ 10, 22, 30, 32 nicht fristgerecht. -/
  | antragVersaeumt
  /-- Z 2: vorsätzlich unwahre oder unvollständige Angaben. -/
  | falscheAngaben
  /-- Z 3: Umgehung. -/
  | umgehung
  /-- Z 4: Nutzung ohne Genehmigung. -/
  | nutzungOhneGenehmigung
  /-- Z 5: Auflagen oder Pflichten nicht erfüllt. -/
  | auflagen
  deriving DecidableEq, Repr

/-- § 38 Abs 4: Höchstbetrag der Geldstrafe in Euro (für alle Fälle gleich). Abs 4 gilt nur, „sofern die Tat nicht den
    Tatbestand“ einer gerichtlich strafbaren Handlung bildet; das prüft die Konstante nicht. -/
def hoechststrafeEuro : Nat := 21800

/-- § 38 Abs 4: Ersatzfreiheitsstrafe bis zu drei Wochen. -/
def ersatzfreiheitsstrafeTage : Nat := 21

/-- § 38 Abs 2: Beginn der Verjährung; `none`, solange das maßgebende Ereignis nicht eingetreten ist. -/
def verjaehrungsBeginn (u : Uebertretung) (antragEingebracht zustandBeseitigt : Option Datum) : Option Datum :=
  match u with
  | .antragVersaeumt => antragEingebracht
  | _ => zustandBeseitigt

/-- Solange der Zustand andauert, beginnt bei Z 2 bis 5 keine Verjährung, auch wenn ein Antrag gestellt ist. -/
theorem zustand_vor_antrag (u : Uebertretung) (h : u ≠ .antragVersaeumt) (a : Option Datum) :
    verjaehrungsBeginn u a none = none := by
  cases u <;> first | rfl | exact absurd rfl h

example : verjaehrungsBeginn .antragVersaeumt (some ⟨2026, 4, 1⟩) none = some ⟨2026, 4, 1⟩
    ∧ hoechststrafeEuro = 21800 ∧ ersatzfreiheitsstrafeTage = 21 := by decide

/-- Fristende unter der Woche und Neubeginn 2020; 21. Tag an einem Samstag: am Ende der Stellungnahmefrist `offen`. -/
example : nachAufforderung ⟨2026, 6, 10⟩ ⟨2026, 7, 8⟩ = some .ja ∧ nachAufforderung ⟨2026, 6, 10⟩ ⟨2026, 7, 9⟩ = some .nein
    ∧ nachAufforderung ⟨2020, 3, 10⟩ ⟨2020, 5, 29⟩ = some .offen ∧ nachAufforderung ⟨2020, 3, 10⟩ ⟨2020, 6, 1⟩ = some .nein
    ∧ anmeldungRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 5, 22⟩ = some .offen ∧ anmeldungRechtzeitig ⟨2020, 3, 10⟩ ⟨2020, 5, 25⟩ = some .nein
    ∧ stellungnahmeNachAnmeldefrist ⟨2020, 3, 10⟩ ⟨2020, 6, 29⟩ = some .offen
    ∧ stellungnahmeNachAnmeldefrist ⟨2020, 3, 10⟩ ⟨2020, 6, 30⟩ = some .nein
    ∧ stellungnahmeNachAnmeldefrist ⟨2026, 8, 1⟩ ⟨2026, 9, 7⟩ = some .offen := by
  decide +kernel

/-- 21. Tag unter der Woche (Mittwoch); fällt er auf Fronleichnam 2026, ist die Stellungnahme noch am 19. Juni `offen`. -/
example : anmeldungRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 7, 1⟩ = some .ja ∧ anmeldungRechtzeitig ⟨2026, 6, 10⟩ ⟨2026, 7, 2⟩ = some .nein
    ∧ stellungnahmeNachAnmeldefrist ⟨2026, 5, 14⟩ ⟨2026, 6, 19⟩ = some .offen
    ∧ stellungnahmeNachAnmeldefrist ⟨2026, 5, 14⟩ ⟨2026, 6, 22⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.NoeGVG.Verfahren
