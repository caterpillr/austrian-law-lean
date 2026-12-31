import AustrianLawLean.MusThG.Berechtigung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Eintragung in die Musiktherapeutenliste, vorübergehende Dienstleistung und Wiedereintragung (§§ 15, 17 Abs 11, 20, 22, 23 Musiktherapiegesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Musiktherapiegesetz (MusThG), Gesetzesnummer `20005868`: § 15 (`NOR40261848`),
§ 17 (`NOR40261849`), § 20 (`NOR40261851`), in Kraft seit 1. 1. 2025; § 22 (`NOR40099605`), § 23 (`NOR40099606`), in Kraft seit
1. 7. 2009.

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 15 Abs 2 Z 1:** „eine Bescheinigung der zuständigen Behörde des Heimat- oder Herkunftsstaats vorzulegen, die bei Vorlage nicht
  älter als zwölf Monate sein darf“
* **§ 15 Abs 3 Z 1:** „einmal jährlich zu erneuern, wenn der Dienstleistungserbringer (die Dienstleistungserbringerin) beabsichtigt,
  während des betreffenden Jahres Tätigkeiten im Sinne des Abs. 1 auszuüben“
* **§ 17 Abs 11:** „Im Falle der Entziehung der musiktherapeutischen Berufsberechtigung mangels Vertrauenswürdigkeit ist eine
  Wiedereintragung in die Musiktherapeutenliste frühestens nach Ablauf von fünf Jahren nach rechtskräftiger Entziehung der
  Berufsberechtigung möglich.“
* **§ 20 Abs 3:** „Das ärztliche Zeugnis darf zum Zeitpunkt der Anmeldung zur Eintragung nicht älter als drei Monate sein.“
* **§ 20 Abs 4a:** „Der Nachweis der Sprachkenntnisse kann entfallen, wenn eine der folgenden Voraussetzungen erfüllt ist“
* **§ 22 Abs 1:** „Der Bundesminister (Die Bundesministerin) für Gesundheit, Familie und Jugend hat jede Anmeldung ohne unnötigen
  Aufschub, spätestens jedoch binnen vier Monaten nach Einlangen der vollständigen Unterlagen, zu erledigen.“
* **§ 23:** „sofern die Antragsunterlagen vollständig eingelangt sind, spätestens binnen vier Monaten nach deren Einlangen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 20 Abs 3 und 4 (Alter der Nachweise drei Monate) und §§ 22 und 23 gelten dem Inhalt nach seit dem 1. 7. 2009; die früheren Fassungen
des § 20 sind am 30. Dezember 2026 gelesen. Der Sprachnachweis (§ 20 Abs 4a) gilt seit dem 18. 1. 2016. Die Sperre vor der
Wiedereintragung (§ 17 Abs 11) gilt seit dem 1. 1. 2025; die früheren Fassungen des § 17 kennen keine Entziehung und keine solche
Sperre, das Modell gibt für eine frühere Rechtskraft offen. Die Funktionen zu § 15 antworten nur für die heutige Rechtslage.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: Titelsuche „Musiktherapiegesetz“ bei Vwgh, Lvwg und Vfgh: kein Rechtssatz. Keine Lesart dieses Moduls
ist durch eine Entscheidung gestützt oder widerlegt.

## Lesarten

* **Alter der Bescheinigungen:** „nicht älter als drei Monate“ bzw. „zwölf Monate“ ist am gleich bezeichneten Monatstag noch erfüllt.
  Fehlt der Tag im Zielmonat, gilt dessen letzter Tag. Fällt dieser Tag auf einen freien Tag, ist es bis zum nächsten Werktag offen
  (ob § 33 Abs 2 AVG auf das Höchstalter eines Nachweises wirkt), danach nicht mehr erfüllt.
* **Nachprüfung (§ 15 Abs 5 Satz 3):** nur der rechnerische Tag; ob er an einem freien Tag rückt oder 2020 verlängert war, sagt das
  Modell nicht.
* **Erledigungsfrist (§ 22 Abs 1):** Ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, ist offen (Frist der Behörde). Für
  Fristen, die den Zeitraum vom 22. März bis 30. April 2020 berühren, gilt `Grundlagen.GrundverkehrFrist.behoerdenfrist`
  (COVID-19-VwBG).
* **Hemmung beim Ersuchen nach § 20 Abs 5:** Sie beginnt am Tag des Ersuchens. Langen die Auskünfte innerhalb von drei Monaten ein,
  endet sie mit dem Einlangen. Langen sie später oder gar nicht ein, sagt Satz 2 „bis zu jenem Zeitpunkt … in dem die Auskünfte …
  einlangen“, Satz 3 ordnet die Fortsetzung nach drei Monaten an; wie viele Tage dann gehemmt waren, lässt das Modell offen.
* **Wiedereintragung (§ 17 Abs 11):** „nach Ablauf von fünf Jahren“: Am fünften Jahrestag noch gesperrt, ab dem Folgetag nicht mehr.
  Die Sperre ist ein bloßer Zeitablauf; das Modell verschiebt ihr Ende nicht auf einen Werktag (Gegenlesart: § 33 Abs 2 AVG).
* **Nachweis der Vertrauenswürdigkeit (§ 20 Abs 4):** „insbesondere“: Die genannten Bescheinigungen sind nicht die einzigen Nachweise;
  das Modell prüft nur, ob die vorgelegten dem Alter und dem Inhalt nach genügen.

## Befunde

* **Ein Sprachzertifikat ist nicht immer nötig, ein deutschsprachiges Studium allein erspart es aber nicht sicher
  (`sprachnachweisW`):** Ergeben sich die Kenntnisse aus den Unterlagen, braucht es kein Zertifikat; bei den vier Fällen des § 20
  Abs 4a heißt es nur „kann entfallen“.

## Nicht modelliert

* @nicht-modelliert 20005868/p15/abs2/z2: die weiteren Unterlagen der Meldung (Qualifikations- und Staatsangehörigkeitsnachweis,
  Haftpflichtversicherung, Unbescholtenheit, Spracherklärung).
* @nicht-modelliert 20005868/p15/abs5/satz1: Unterrichtung binnen eines Monats nach vollständiger Meldung (Behördenpflicht).
* @nicht-modelliert 20005868/p15/abs5/satz2: Mitteilung über eine Verzögerung binnen eines Monats (Behördenpflicht).
* @nicht-modelliert 20005868/p15/abs4: Ermessen der Bundesministerin zur Nachprüfung der Qualifikation.
* @nicht-modelliert 20005868/p15/abs6: Eignungsprüfung und Untersagung bei wesentlichem Unterschied (Wertungen ohne Zahl außer der
  Monatsfrist der Behörde).
* @nicht-modelliert 20005868/p15/abs7: Berufspflichten und Anzeige an den Herkunftsstaat.
* @nicht-modelliert 20005868/p15/abs8: Auskunftsverkehr zwischen Behörden.
* @nicht-modelliert 20005868/p15/abs9: Bescheinigung für die Dienstleistung im Ausland.
* @nicht-modelliert 20005868/p15/abs10: Übermittlung an andere Mitgliedstaaten.
* @nicht-modelliert 20005868/p20/abs1: Formblatt, Unterschrift und Anmeldestelle; die Pflicht zur Anmeldung vor Aufnahme steht in § 22
  Abs 4.
* @nicht-modelliert 20005868/p20/abs2: Ausländerbeschäftigungsrechtlicher Nachweis (anderes Gesetz).
* @nicht-modelliert 20005868/p20/abs6: Angabe der Arbeitsorte in der Anmeldung.
* @nicht-modelliert 20005868/p20/abs7: Beglaubigte Übersetzung auf Verlangen.
* @nicht-modelliert 20005868/p20/abs5: Ersuchen an die ausländische Stelle (Ermessen); seine Wirkung auf die Frist steht in § 22 Abs 1.
* @nicht-modelliert 20005868/p22/abs3: Eintragung mitverantwortlich Berechtigter; das Modul führt die Voraussetzungen des § 12.
* @nicht-modelliert 20005868/p22/abs4: Aufnahme erst nach Eintragung; die Eintragung ist in `AustrianLawLean.MusThG.Berechtigung`
  Voraussetzung des Ausübens.
* @nicht-modelliert 20005868/p21: Fakultative Daten der Liste (Registerführung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 15 Abs 2, 3 und 5, 17 Abs 11, 20 Abs 3 bis 4a, 22 und 23 Musiktherapiegesetz | `wiedereintragung_fruehestens_nach_fuenf_jahren`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MusThG.Eintragung

/-- Beginn der heutigen Fassung des § 17 (BGBl. I Nr. 49/2024). -/
def fassung2025 : Datum := ⟨2025, 1, 1⟩

/-- Inkrafttreten des Gesetzes (§ 39 Abs 1). -/
def inkrafttreten : Datum := ⟨2009, 7, 1⟩

/-! ## Alter der Nachweise (§ 20 Abs 3 und 4, § 15 Abs 2) -/

/-- Ob ein Nachweis, ausgestellt am `ausgestellt`, am `tag` nicht älter als `monate` Monate ist. Fällt das Ende auf einen freien Tag,
ist es bis zum nächsten Werktag `offen` (§ 33 Abs 2 AVG als Gegenlesart); ein erst nach `tag` ausgestellter Nachweis: `offen`. -/
def nichtAelterAlsW (monate : Nat) (ausgestellt tag : Datum) : Wertung :=
  if Datum.le ausgestellt tag then
    Fristende.rechtzeitigMitOderOhneVerschiebung (ausgestellt.plusMonate monate) tag
  else offen

/-- @key 20005868/p20/abs3

§ 20 Abs 3: ärztliches Zeugnis, ohne eine Beeinträchtigung, die eine verlässliche Berufsausübung nicht erwarten lässt
(`beeintraechtigung`), bei der Anmeldung nicht älter als drei Monate. Vor dem 1. 7. 2009 offen. -/
def zeugnisGenuegtW (ausgestellt anmeldung : Datum) (beeintraechtigung : Wertung) : Wertung :=
  if Datum.le inkrafttreten anmeldung then und (nichtAelterAlsW 3 ausgestellt anmeldung) (nicht beeintraechtigung)
  else offen

/-- @key 20005868/p20/abs4

§ 20 Abs 4: Strafregisterbescheinigung und, wenn der Heimat- oder Herkunftsstaat sie vorsieht (`disziplinar` ist dann der Ausstellungstag),
Disziplinarstrafregisterbescheinigung: nicht älter als drei Monate und ohne schädliche Verurteilung. -/
def vertrauensnachweisGenuegtW (strafregister : Datum) (disziplinarVorgesehen : Bool) (disziplinar : Option Datum) (anmeldung : Datum)
    (schaedlicheVerurteilung : Wertung) : Wertung :=
  if Datum.le inkrafttreten anmeldung then
    und (nichtAelterAlsW 3 strafregister anmeldung)
      (und (if disziplinarVorgesehen then
          match disziplinar with
          | some d => nichtAelterAlsW 3 d anmeldung
          | none => nein
        else ja)
        (nicht schaedlicheVerurteilung))
  else offen

/-- Inkrafttreten des § 20 Abs 4a. -/
def inkraftSprachnachweis : Datum := ⟨2016, 1, 18⟩

/-- Die vier Fälle des § 20 Abs 4a Z 1 bis 4. -/
structure Sprachbildung where
  /-- Z 1: erfolgreiche Musiktherapie-Ausbildung in deutscher Sprache in Österreich oder im sonstigen deutschsprachigen Raum. -/
  musiktherapieDeutsch : Bool
  /-- Z 2: deutschsprachiges sonstiges Hochschulstudium. -/
  hochschulstudiumDeutsch : Bool
  /-- Z 3: erfolgreich absolviertes Studium der deutschen Sprache. -/
  deutschstudium : Bool
  /-- Z 4: deutschsprachige Matura oder gleichartiger und gleichwertiger Schulabschluss. -/
  maturaDeutsch : Bool

/-- Ob einer der vier Fälle vorliegt. -/
def Sprachbildung.einerDerFaelle (s : Sprachbildung) : Bool :=
  s.musiktherapieDeutsch || s.hochschulstudiumDeutsch || s.deutschstudium || s.maturaDeutsch

/-- @key 20005868/p20/abs4a

§ 20 Abs 4a: ob der Sprachnachweis erbracht ist. Zertifikat (mindestens B2) oder Kenntnisse, die sich aus den Unterlagen nachweislich
ergeben; in den vier Fällen „kann“ er entfallen (offen). Vor dem 18. 1. 2016 offen. -/
def sprachnachweisW (zertifikatB2 ausUnterlagen : Bool) (bildung : Sprachbildung) (anmeldung : Datum) : Wertung :=
  if Datum.le inkraftSprachnachweis anmeldung then
    if zertifikatB2 || ausUnterlagen then ja else if bildung.einerDerFaelle then offen else nein
  else offen

/-- Muster ohne einen der vier Fälle. -/
def musterSprachbildung : Sprachbildung := ⟨false, false, false, false⟩

example : zeugnisGenuegtW ⟨2026, 9, 29⟩ ⟨2026, 12, 29⟩ nein = ja ∧ zeugnisGenuegtW ⟨2026, 9, 29⟩ ⟨2026, 12, 30⟩ nein = nein ∧
    zeugnisGenuegtW ⟨2026, 12, 1⟩ ⟨2026, 12, 29⟩ ja = nein ∧ zeugnisGenuegtW ⟨2026, 12, 1⟩ ⟨2026, 12, 29⟩ offen = offen ∧
    zeugnisGenuegtW ⟨2009, 6, 1⟩ ⟨2009, 6, 30⟩ nein = offen ∧
    zeugnisGenuegtW ⟨2009, 6, 1⟩ ⟨2009, 7, 1⟩ nein = ja := by decide

/-- Ausgestellt am 30. November: rechnerisches Ende am Sonntag, dem 28. Februar 2027; am Montag offen. Ein nach der Anmeldung
ausgestelltes Zeugnis: offen. -/
example : zeugnisGenuegtW ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ nein = ja ∧ zeugnisGenuegtW ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ nein = offen ∧
    zeugnisGenuegtW ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ nein = nein ∧ zeugnisGenuegtW ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ nein = offen := by
  decide +kernel

example : vertrauensnachweisGenuegtW ⟨2026, 10, 1⟩ false none ⟨2026, 12, 29⟩ nein = ja ∧
    vertrauensnachweisGenuegtW ⟨2026, 10, 1⟩ true none ⟨2026, 12, 29⟩ nein = nein ∧
    vertrauensnachweisGenuegtW ⟨2026, 10, 1⟩ true (some ⟨2026, 9, 28⟩) ⟨2026, 12, 29⟩ nein = nein ∧
    vertrauensnachweisGenuegtW ⟨2026, 10, 1⟩ true (some ⟨2026, 9, 29⟩) ⟨2026, 12, 29⟩ nein = ja ∧
    vertrauensnachweisGenuegtW ⟨2026, 9, 28⟩ false none ⟨2026, 12, 29⟩ nein = nein ∧
    vertrauensnachweisGenuegtW ⟨2026, 10, 1⟩ false none ⟨2026, 12, 29⟩ ja = nein ∧
    vertrauensnachweisGenuegtW ⟨2009, 6, 1⟩ false none ⟨2009, 6, 30⟩ nein = offen := by decide

example : sprachnachweisW true false musterSprachbildung ⟨2026, 12, 29⟩ = ja ∧
    sprachnachweisW false true musterSprachbildung ⟨2026, 12, 29⟩ = ja ∧
    sprachnachweisW false false musterSprachbildung ⟨2026, 12, 29⟩ = nein ∧
    sprachnachweisW false false { musterSprachbildung with musiktherapieDeutsch := true } ⟨2026, 12, 29⟩ = offen ∧
    sprachnachweisW false false { musterSprachbildung with hochschulstudiumDeutsch := true } ⟨2026, 12, 29⟩ = offen ∧
    sprachnachweisW false false { musterSprachbildung with deutschstudium := true } ⟨2026, 12, 29⟩ = offen ∧
    sprachnachweisW false false { musterSprachbildung with maturaDeutsch := true } ⟨2026, 12, 29⟩ = offen ∧
    sprachnachweisW true true musterSprachbildung ⟨2016, 1, 17⟩ = offen ∧
    sprachnachweisW true true musterSprachbildung ⟨2016, 1, 18⟩ = ja := by decide

/-! ## Vorübergehende Dienstleistung (§ 15) -/

/-- Wann die Meldung an die Bundesministerin zu erstatten ist. -/
inductive Meldezeit where
  /-- Kein vorübergehender Aufenthalt in Österreich: § 15 Abs 2 verlangt keine Meldung. -/
  | keine
  /-- Vor Ausübung der Tätigkeit. -/
  | vorher
  /-- Unverzüglich nach Erbringung der Dienstleistung. -/
  | nachher
  deriving DecidableEq

/-- @key 20005868/p15/abs2

§ 15 Abs 2: Meldung nur vor Tätigkeiten, die einen vorübergehenden Aufenthalt im Bundesgebiet erfordern; ist sie aus Gründen der
Dringlichkeit nicht möglich, nachträglich. -/
def meldezeit (aufenthaltNoetig vorherNichtMoeglich : Bool) : Meldezeit :=
  if !aufenthaltNoetig then .keine else if vorherNichtMoeglich then .nachher else .vorher

/-- § 15 Abs 2 Z 1: Bescheinigung des Herkunftsstaats, bei Vorlage nicht älter als zwölf Monate. -/
def bescheinigungAktuellW (ausgestellt vorlage : Datum) : Wertung := nichtAelterAlsW 12 ausgestellt vorlage

/-- @key 20005868/p15/abs3

§ 15 Abs 3: Meldung neu zu erstatten bei Absicht, in einem weiteren Jahr tätig zu sein (einmal jährlich), und unabhängig davon
unverzüglich bei wesentlicher Änderung der Tätigkeit. -/
def neueMeldungNoetig (taetigInNeuemJahr wesentlicheAenderung : Bool) : Bool := taetigInNeuemJahr || wesentlicheAenderung

/-- @key 20005868/p15/abs5

§ 15 Abs 5 Satz 3: spätestes Ende der Entscheidung über die Nachprüfung, zwei Monate nach Vorlage der vollständigen Unterlagen,
als rechnerischer Tag. -/
def nachpruefungEnde (unterlagenVollstaendig : Datum) : Datum := unterlagenVollstaendig.plusMonate 2

example : meldezeit false false = .keine ∧ meldezeit false true = .keine ∧ meldezeit true false = .vorher ∧
    meldezeit true true = .nachher := by decide
example : bescheinigungAktuellW ⟨2025, 12, 29⟩ ⟨2026, 12, 29⟩ = ja ∧ bescheinigungAktuellW ⟨2025, 12, 28⟩ ⟨2026, 12, 29⟩ = nein := by
  decide +kernel
example : neueMeldungNoetig false false = false ∧ neueMeldungNoetig true false = true ∧ neueMeldungNoetig false true = true := by decide
example : nachpruefungEnde ⟨2026, 10, 15⟩ = ⟨2026, 12, 15⟩ ∧ nachpruefungEnde ⟨2026, 12, 31⟩ = ⟨2027, 2, 28⟩ := by decide

/-! ## Erledigung der Anmeldung (§§ 22 und 23) -/

/-- Ein Ersuchen an eine ausländische Stelle nach § 20 Abs 5. -/
inductive Ersuchen where
  /-- Kein Ersuchen. -/
  | keines
  /-- Ersuchen am `am`; `einlangen` ist der Tag, an dem die Auskünfte einlangten (`none`, wenn sie nicht einlangten). -/
  | am (am : Datum) (einlangen : Option Datum)

/-- @key 20005868/p22/abs1

§ 22 Abs 1 Satz 1 bis 3: rechnerisches Ende der Erledigungsfrist, vier Monate nach Einlangen der vollständigen Unterlagen, verlängert
um die gehemmten Tage. `none`: Einlangen vor dem 1. 7. 2009, oder die Dauer der Hemmung ist offen (Auskünfte nicht innerhalb von drei Monaten) oder das Ersuchen liegt
vor den vollständigen Unterlagen (nicht geregelt), oder es liegt nach dem rechnerischen Ende, aber noch nicht nach dem nächsten
Werktag. Ein noch später gestelltes Ersuchen hemmt die abgelaufene Frist nicht. -/
def erledigungsfristEnde (vollstaendig : Datum) (e : Ersuchen) : Option Datum :=
  if !Datum.le inkrafttreten vollstaendig || !Datum.le ⟨2000, 1, 1⟩ vollstaendig then none
  else match e with
  | .keines => some (vollstaendig.plusMonate 4)
  | .am ersuchen einlangen =>
    if Datum.lt (GrundverkehrFrist.spaetestesEnde (vollstaendig.plusMonate 4)) ersuchen then some (vollstaendig.plusMonate 4)
    else if (match einlangen with | some d => Datum.le ersuchen d && Datum.le d vollstaendig | none => false) then
      some (vollstaendig.plusMonate 4)
    else if Datum.le vollstaendig ersuchen && Datum.le ersuchen (vollstaendig.plusMonate 4) then
      match einlangen with
      | some d =>
        if Datum.le ersuchen d && Datum.le d (ersuchen.plusMonate 3) then
          some (Datum.plusTage (vollstaendig.plusMonate 4) (d.toTag - ersuchen.toTag))
        else none
      | none => none
    else none

/-- @key 20005868/p22/abs1

§ 22 Abs 1: ob die Erledigung am `erledigt` rechtzeitig war. Binnen vier Monaten ist sie es ohne Rücksicht auf eine Hemmung (sie
verlängert nur); vor dem 1. 7. 2009 offen, danach bei offener Hemmung offen. -/
def erledigungRechtzeitigW (vollstaendig erledigt : Datum) (e : Ersuchen) : Wertung :=
  if Datum.le inkrafttreten vollstaendig && Datum.le ⟨2000, 1, 1⟩ vollstaendig then
    if GrundverkehrFrist.behoerdenfrist vollstaendig (vollstaendig.plusMonate 4) erledigt = ja then ja
    else match erledigungsfristEnde vollstaendig e with
    | some ende => GrundverkehrFrist.behoerdenfrist vollstaendig ende erledigt
    | none =>
      match e with
      | .am ersuchen einlangen =>
        -- Fehlt die Auskunft drei Monate lang, ist die Frist jedenfalls diese drei Monate gehemmt.
        let spaet := match einlangen with | some d => Datum.lt (ersuchen.plusMonate 3) d | none => true
        if spaet && Datum.le vollstaendig ersuchen && Datum.le ersuchen (vollstaendig.plusMonate 4)
            && GrundverkehrFrist.behoerdenfrist vollstaendig
              (Datum.plusTage (vollstaendig.plusMonate 4) ((ersuchen.plusMonate 3).toTag - ersuchen.toTag)) erledigt = ja
        then ja else offen
      | .keines => offen
  else offen

example : erledigungsfristEnde ⟨2026, 3, 10⟩ .keines = some ⟨2026, 7, 10⟩ ∧
    erledigungsfristEnde ⟨2026, 3, 10⟩ (.am ⟨2026, 4, 1⟩ (some ⟨2026, 5, 1⟩)) = some ⟨2026, 8, 9⟩ ∧
    erledigungsfristEnde ⟨2026, 3, 10⟩ (.am ⟨2026, 4, 1⟩ (some ⟨2026, 7, 2⟩)) = none ∧
    erledigungsfristEnde ⟨2026, 3, 10⟩ (.am ⟨2026, 4, 1⟩ none) = none ∧
    erledigungsfristEnde ⟨2026, 3, 10⟩ (.am ⟨2026, 3, 9⟩ (some ⟨2026, 4, 1⟩)) = none ∧
    erledigungsfristEnde ⟨2026, 3, 10⟩ (.am ⟨2026, 7, 11⟩ (some ⟨2026, 8, 1⟩)) = some ⟨2026, 7, 10⟩ ∧
    erledigungsfristEnde ⟨2009, 6, 30⟩ .keines = none ∧ erledigungsfristEnde ⟨2009, 7, 1⟩ .keines = some ⟨2009, 11, 1⟩ := by
  decide +kernel

example : erledigungRechtzeitigW ⟨2026, 3, 10⟩ ⟨2026, 7, 10⟩ .keines = ja ∧
    erledigungRechtzeitigW ⟨2026, 3, 10⟩ ⟨2026, 7, 11⟩ .keines = nein ∧
    erledigungRechtzeitigW ⟨2026, 3, 11⟩ ⟨2026, 7, 13⟩ .keines = offen ∧
    erledigungRechtzeitigW ⟨2026, 3, 11⟩ ⟨2026, 7, 14⟩ .keines = nein ∧
    erledigungRechtzeitigW ⟨2009, 6, 30⟩ ⟨2009, 7, 1⟩ .keines = offen ∧
    erledigungRechtzeitigW ⟨2026, 3, 10⟩ ⟨2026, 7, 10⟩ (.am ⟨2026, 4, 1⟩ none) = ja ∧
    erledigungRechtzeitigW ⟨2026, 3, 10⟩ ⟨2026, 7, 11⟩ (.am ⟨2026, 4, 1⟩ none) = ja ∧
    erledigungRechtzeitigW ⟨2026, 3, 10⟩ ⟨2026, 11, 2⟩ (.am ⟨2026, 4, 1⟩ none) = offen ∧
    erledigungRechtzeitigW ⟨2026, 3, 10⟩ ⟨2026, 7, 13⟩ (.am ⟨2026, 3, 2⟩ (some ⟨2026, 3, 5⟩)) = nein := by decide +kernel

/-- Berührt die Frist den Zeitraum vom 22. März bis 30. April 2020, ist ein späterer Tag nicht sicher verspätet. -/
example : erledigungRechtzeitigW ⟨2020, 2, 3⟩ ⟨2020, 6, 10⟩ .keines = offen := by decide +kernel

/-- Was mit einer Anmeldung geschieht. -/
inductive Ausgang where
  /-- Eintragung in die Liste (§ 22 Abs 2). -/
  | eintragen
  /-- Versagung mit Bescheid (§ 23). -/
  | versagen
  /-- Die Antragsunterlagen sind nicht vollständig eingelangt: noch kein Versagungsbescheid nach § 23. -/
  | unterlagenFehlen
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq

/-- @key 20005868/p22/abs2
@key 20005868/p23

§§ 22 Abs 2 und 23: Ausgang eines Antrags auf Eintragung zur eigenverantwortlichen Berufsausübung nach § 12 (nicht: nach § 13 oder
den Übergangsbestimmungen); die Eintragung selbst ist hier noch nicht Voraussetzung. `versagen` heißt nur: für diese Berufsausübung.
Lesart: „sofern die Antragsunterlagen vollständig eingelangt sind“ wird als Bedingung des Bescheids geführt. `abs11NichtEntgegen`
sagt, ob § 17 Abs 11 der Eintragung nicht entgegensteht: `ja` bei einer ersten Anmeldung, nach einer Entziehung das Ergebnis von
`wiedereintragungW`. -/
def eintragungsausgang (p : Berechtigung.Person) (unterlagenVollstaendig : Bool) (abs11NichtEntgegen : Wertung) : Ausgang :=
  if !unterlagenVollstaendig then .unterlagenFehlen
  else match und abs11NichtEntgegen (Berechtigung.voraussetzungenW { p with eingetragen := true, eingetragenNach36 := false }) with
    | .ja => .eintragen
    | .nein => .versagen
    | .offen => .offen

/-- Ausgewiesen (folgt aus der Definition). Im Modell gibt es ohne vollständige Unterlagen keinen Versagungsbescheid (§ 23). -/
theorem versagung_nur_mit_vollstaendigen_unterlagen (p : Berechtigung.Person) (v : Bool) (w : Wertung)
    (h : eintragungsausgang p v w = .versagen) : v = true := by
  cases v
  · simp [eintragungsausgang] at h
  · rfl

example : eintragungsausgang Berechtigung.musterErfuellt true ja = .eintragen ∧
    eintragungsausgang { Berechtigung.musterErfuellt with eingetragen := false } true ja = .eintragen ∧
    eintragungsausgang { Berechtigung.musterErfuellt with sprachkenntnisse := false } true ja = .versagen ∧
    eintragungsausgang { Berechtigung.musterErfuellt with sprachkenntnisse := false } false ja = .unterlagenFehlen ∧
    eintragungsausgang { Berechtigung.musterErfuellt with vertrauenswuerdig := Wertung.offen } true ja = .offen := by decide

example : eintragungsausgang { Berechtigung.musterErfuellt with ausbildungAbgeschlossen := false, eingetragenNach36 := true } true ja
    = .versagen := by decide

example : (true : Bool) = true := versagung_nur_mit_vollstaendigen_unterlagen
  { Berechtigung.musterErfuellt with sprachkenntnisse := false } true ja (by decide)

/-- Während der fünf Jahre nach einer Entziehung mangels Vertrauenswürdigkeit wird nicht eingetragen (§ 17 Abs 11). -/
example : eintragungsausgang Berechtigung.musterErfuellt true nein = .versagen ∧
    eintragungsausgang Berechtigung.musterErfuellt true offen = .offen := by decide

/-! ## Wiedereintragung nach Entziehung (§ 17 Abs 11) -/

/-- @key 20005868/p17/abs11

§ 17 Abs 11: ob einer Wiedereintragung am `tag` nichts aus diesem Absatz entgegensteht. Bei Entziehung mangels Vertrauenswürdigkeit
müssen fünf Jahre seit Rechtskraft abgelaufen sein und die wiederhergestellte Vertrauenswürdigkeit nachgewiesen sein
(`wiederhergestellt`) sowie dargetan, welche Maßnahmen dafür gesetzt wurden (Satz 2, `massnahmenNachgewiesen`). Bei anderen Entziehungsgründen sagt Abs 11 nichts (offen). Vor dem 1. 1. 2025 offen. -/
def wiedereintragungW (mangelsVertrauen : Bool) (rechtskraft tag : Datum) (massnahmenNachgewiesen wiederhergestellt : Wertung) :
    Wertung :=
  if Datum.le fassung2025 rechtskraft && mangelsVertrauen then
    und (ofBool (Datum.lt (rechtskraft.plusJahre 5) tag)) (und massnahmenNachgewiesen wiederhergestellt)
  else offen

/-- Vor Ablauf der fünf Jahre ist die Wiedereintragung bei Entziehung mangels Vertrauenswürdigkeit nie möglich (§ 17 Abs 11). -/
theorem wiedereintragung_fruehestens_nach_fuenf_jahren (rechtskraft tag : Datum) (m w : Wertung)
    (hf : Datum.le fassung2025 rechtskraft = true) (h : Datum.le tag (rechtskraft.plusJahre 5) = true) :
    wiedereintragungW true rechtskraft tag m w = nein := by
  have hlt := Datum.lt_eq_false_of_le _ _ h
  simp [wiedereintragungW, hf, hlt, ofBool, und]

example : wiedereintragungW true ⟨2026, 3, 16⟩ ⟨2031, 3, 16⟩ ja ja = nein ∧ wiedereintragungW true ⟨2026, 3, 16⟩ ⟨2031, 3, 17⟩ ja ja = ja ∧
    wiedereintragungW true ⟨2026, 3, 16⟩ ⟨2031, 3, 17⟩ ja offen = offen ∧ wiedereintragungW true ⟨2026, 3, 16⟩ ⟨2031, 3, 17⟩ nein ja = nein ∧
    wiedereintragungW true ⟨2026, 3, 16⟩ ⟨2031, 3, 17⟩ ja nein = nein ∧
    wiedereintragungW false ⟨2026, 3, 16⟩ ⟨2027, 1, 1⟩ ja ja = offen ∧ wiedereintragungW true ⟨2024, 3, 16⟩ ⟨2030, 1, 1⟩ ja ja = offen := by
  decide

example : wiedereintragungW true ⟨2026, 3, 16⟩ ⟨2031, 3, 16⟩ ja ja = nein :=
  wiedereintragung_fruehestens_nach_fuenf_jahren _ _ _ _ (by decide) (by decide)

end AustrianLawLean.MusThG.Eintragung
