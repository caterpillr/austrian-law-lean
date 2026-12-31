import AustrianLawLean.Berufsanerkennung.Anerkennung
import AustrianLawLean.Berufsanerkennung.Voraussetzungen
import AustrianLawLean.KBQAG.Fristen

/-!
# Kärnten: Dienstleistungsfreiheit, Berufsbezeichnung, Vorwarnung und Strafen (K-BQAG §§ 2 lit m, 14 bis 17, 19b, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gesamtfassung am 31. Dezember 2026, Gesetzesnummer 20000212, CC BY 4.0: § 2 (`LKT40015065`, seit 29. Oktober 2020), § 14 (`LKT40015069`), § 15
(`LKT40015070`), § 16 (`LKT40010612`), § 17 (`LKT40012575`), § 19b (`LKT40012578`), § 20 (`LKT40010619`).

Zitate:
* § 14 Abs 1 lit b: „diese Tätigkeit in einem oder mehreren Mitgliedstaaten mindestens ein Jahr während der vorhergehenden zehn Jahre ausgeübt haben.“
* § 15 Abs 3: „hat der Dienstleister spätestens mit Beginn der Ausübung der Tätigkeit die Behörde von dieser Meldung zu informieren.“
* § 17 Abs 1 lit a: „wenn die Entscheidung der Behörde gemäß § 16 Abs. 3 nicht innerhalb eines Monats oder der gemäß § 16 Abs. 3 letzter Satz verlängerten Frist erfolgt;“
* § 20: „begeht eine Verwaltungsübertretung und ist mit einer Geldstrafe bis 2.000 Euro zu bestrafen“

## Geltungsbeginn

§ 14 und § 15 gelten in dieser Fassung seit 31. Oktober 2020, § 17 und § 19b seit 1. Dezember 2018, § 16 und § 20 seit
18. Jänner 2016. Vor dem jeweiligen Tag gibt jede Funktion mit Datum `none` (`vorwarnpflichtig` hat keines); frühere Fassungen sind nicht verglichen.

## Lesarten

* **Berufe ohne Gesundheits- oder Sicherheitsbezug.** § 16 Abs 1 erlaubt die Überprüfung nur bei Tätigkeiten, die die
  öffentliche Gesundheit oder die Sicherheit berühren, § 16 Abs 3 und § 17 Abs 1 unterscheiden nicht. Vor Entscheidung oder
  Fristablauf ist die Antwort für die übrigen Berufe deshalb `offen`.
* **Anzeige.** Ohne Anzeige oder deren Ersatz (§ 15 Abs 3, 4) und vor ihr antwortet `dienstleistungNachAnzeige` mit `nein`.
* **Europäischer Berufsausweis.** Am Tag mit derselben Zahl im achtzehnten Folgemonat ist `offen`, ob er noch gilt.
* **Information am Tag des Beginns.** `information` wertet sie als rechtzeitig („spätestens mit Beginn“); die Frist des § 16
  Abs 3 läuft dann erst ab diesem Tag, und `dienstleistungNachAnzeige` antwortet bei Berufen mit Gesundheits- oder
  Sicherheitsbezug bis dahin mit `nein`.
* **Frist ohne Entscheidung.** Ob die Frist des § 16 Abs 3 abgelaufen ist, kommt aus `KBQAG.pruefungEntschieden`.
* **Vorübergehend und gelegentlich.** Das Modell setzt voraus, dass die Tätigkeit nur vorübergehend und gelegentlich ausgeübt wird.
* **Jährliche Erneuerung (§ 15 Abs 2).** `anzeige` ist die erste, `letzteAnzeige` die letzte Erneuerung (oder die erste). Ein Jahr
  nach der Anzeige, die am Tag gelten soll, ist ohne Erneuerung das Ergebnis höchstens `offen`: § 15 verlangt die Erneuerung, nennt
  aber keine Folge für das Erbringen, und ‚einmal jährlich‘ kann Kalenderjahr oder Zwölfmonatszeitraum meinen. Beim Europäischen
  Berufsausweis (18 Monate) gilt dieselbe vorsichtige Lesart.
* **Frühjahr 2020.** Die Frist der Überprüfung rechnet `pruefungEntschieden` samt der Hemmung von 22. März bis 30. April 2020;
  die übrigen Zeiträume hier (Berufsausweis, ein Jahr Berufsausübung, Tageszahlen) sind keine Verfahrensfristen.

## Rechtsprechung

Abgefragt am 29. und 31. Dezember 2026 auf der Website des RIS (Gesetzesname und Abkürzung; VwGH, VfGH, OGH, LVwG): keine
Entscheidung, die eine der hier gerechneten Regeln auslegt. Der einzige Treffer mit der Abkürzung (LVwG Kärnten 5. 6. 2015, KLVwG-130/6/2015) betrifft das Wettengesetz und nennt das K-BQAG
nur in einer Verweisung. Nach einzelnen Paragraphen ist nur teilweise gesucht. Deshalb steht
hier kein Rechtssatz; die Lesarten sind Annahmen des Modells, keine Rechtsprechung.

## Befunde

* **Schweigen der Behörde erlaubt die Dienstleistung (`kbqag_schweigen_erlaubt`)**, sobald die Frist des § 16 Abs 3 abgelaufen ist.
* **Die Vorwarnung betrifft in Kärnten auch Gesundheitsberufe**; Oberösterreich nennt nur Pflege und Erziehung Minderjähriger
  (§ 26 Abs 1 Oö. BQAG).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 20 lit e nennt „§ 13 Abs. 3“, § 13 hat aber nur zwei
Absätze; § 16 Abs 5 (Frist nach der Eignungsprüfung) verweist auf „§ 3 Abs. 1 Z 2 lit. a“, eine Stelle, die § 3 nicht hat. Auch § 16 Abs 4 verweist auf „Abs. 3 Z 1 lit. a“; Z 1 des Abs 3 hat keine Buchstaben, gemeint ist offenbar
Z 2 lit a.

Zu § 20 lit e (Fehler schon in LGBl. Nr. 23/2016) und zu § 16 gibt es Fehlerseiten.

## Nicht modelliert

* § 15 Abs 1 lit a bis f (vorzulegende Unterlagen), Abs 2 Satz 2 (Unterlagen bei wesentlicher Änderung), § 16 Abs 2 (Anhörung), Abs 5 (Frist nach der
  Eignungsprüfung), § 17 Abs 3 und 4 (Inhalt der Informationen), § 19b Abs 3 und 4 (unverzüglich; Rechtsschutz).
* § 15 Abs 4: Verlängerung und Erweiterung des Europäischen Berufsausweises und Ausweise, die für die Dauer ihrer Gültigkeit
  gelten (andere Bundesländer).
* § 20: Verjährung nach § 31 VStG, Strafbemessung, Versuch.
* § 4d (Teilqualifikation) nur als Eingabe bei der Berufsbezeichnung.

Stellen ohne Modell:

@nicht-modelliert 20000212/p14/abs2: Anwendbare Berufs- und Disziplinarvorschriften: Verweisung ohne eigene Rechnung.
@nicht-modelliert 20000212/p15/abs2/satz2: Unterlagen zur Änderung bei der Erneuerung: vorzulegende Unterlagen.
@nicht-modelliert 20000212/p17/abs3, 20000212/p17/abs4: Inhalt der Informationen an die Dienstleistungsempfänger: noch nicht modelliert.
@nicht-modelliert 20000212/p19b/abs3, 20000212/p19b/abs4: Unverzügliche Unterrichtung, Rechtsschutz gegen die Warnung und Hinweis darauf: noch nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 14 bis 17, 19b, 20 K-BQAG | `dienstleistungNachAnzeige`, `kbqag_schweigen_erlaubt`

namespace AustrianLawLean.KBQAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Fassung der §§ 14 und 15 seit dem 31. Oktober 2020. -/
def inkraftDienstleistung : Datum := ⟨2020, 10, 31⟩

/-- Fassung der §§ 17 und 19b seit dem 1. Dezember 2018. -/
def inkraftAusuebung : Datum := ⟨2018, 12, 1⟩

/-- § 14 Abs 1: berechtigt ist, wer in einem Mitgliedstaat niedergelassen ist und dort zur entsprechenden Tätigkeit berechtigt ist
    (lit a) oder, bei dort nicht geregelter Tätigkeit, sie mindestens ein Jahr in den letzten zehn Jahren in einem oder mehreren
    Mitgliedstaaten ausgeübt hat (lit b). Ob eine Berechtigung bei nicht geregelter Tätigkeit ohne das Jahr genügt, ist `offen`.

    @key 20000212/p14/abs1 -/
def dienstleistungsberechtigt (stichtag : Datum) (niedergelassen dortGeregelt dortBerechtigt : Wertung)
    (monateInZehnJahren : Nat) : Option Wertung :=
  if Datum.le inkraftDienstleistung stichtag then
    some (niedergelassen.und
      ((dortBerechtigt.und (dortGeregelt.oder .offen)).oder
        (dortGeregelt.nicht.und (Wertung.ofBool (decide (12 ≤ monateInZehnJahren))))))
  else none

/-- Wie die Behörde über die Dienstleistung entschieden hat (§ 16 Abs 3 bis 5, § 17 Abs 1). -/
inductive Stand where
  /-- Keine Entscheidung zugestellt. -/
  | keineEntscheidung
  /-- Entscheidung, den Ausbildungsnachweis nicht zu überprüfen (§ 17 Abs 1 lit b), mit Tag der Zustellung. -/
  | ohneUeberpruefung (zugestellt : Datum)
  /-- Überprüft, keine schwerwiegende Gefährdung (lit c Z 1), mit Tag der Zustellung der Entscheidung. -/
  | keineGefahr (zugestellt : Datum)
  /-- Eignungsprüfung aufgetragen und erfolgreich abgelegt (oder nicht). -/
  | eignungspruefung (zugestellt : Datum) (bestanden : Wertung)
  deriving DecidableEq

/-- § 15 Abs 2 Satz 1: Ist am Tag `tag` die erste Anzeige oder die letzte Erneuerung weniger als ein Jahr alt? Die Erneuerung
    wird „einmal jährlich“ verlangt; welche Folge ein Versäumnis hat, sagt § 15 nicht. -/
def anzeigeAktuell (anzeige letzteAnzeige tag : Datum) : Bool :=
  Datum.lt tag (anzeige.plusJahre 1) || (Datum.le letzteAnzeige tag && Datum.lt tag (letzteAnzeige.plusJahre 1))

/-- § 17 Abs 1 mit § 15 Abs 1 und § 16: darf die Dienstleistung am Tag `tag` erbracht werden? `angezeigtOderErsetzt`: die schriftliche
    Anzeige ist erfolgt oder ersetzt (§ 15 Abs 3 Information über die Meldung in einem anderen Bundesland, Abs 4 Europäischer
    Berufsausweis). Eine Eignungsprüfung, die erst nach Fristablauf aufgetragen wurde, hindert nicht mehr. Vorausgesetzt ist die Berechtigung nach § 14 Abs 1 (`dienstleistungsberechtigt`): `ja` heißt, dass nach
    diesem Verfahren nichts entgegensteht. `anzeige` (die erste), `vollstaendig` und `schwierigkeiten` bestimmen die Frist des § 16 Abs 3 (`pruefungEntschieden`).
    `letzteAnzeige` ist die erste Anzeige oder ihre letzte jährliche Erneuerung (§ 15 Abs 2). Ist sie ein Jahr oder länger vor
    `tag` und die erste auch, wird aus `ja` ein `offen` (`anzeigeAktuell`).

    @key 20000212/p15/abs1, 20000212/p15/abs2/satz1, 20000212/p17/abs1 -/
def dienstleistungNachAnzeige (anzeige letzteAnzeige vollstaendig tag : Datum) (angezeigtOderErsetzt : Bool)
    (beruehrtGesundheitOderSicherheit schwierigkeiten : Wertung) (stand : Stand) : Option Wertung :=
  if ¬ Datum.le inkraftDienstleistung tag ∨ Datum.lt letzteAnzeige anzeige then none
  else if ¬ angezeigtOderErsetzt ∨ Datum.lt tag anzeige then some .nein
  else
    -- Ein Bescheid, der erst nach dem Tag `tag` zugestellt wird, zählt an diesem Tag noch nicht.
    let stand : Stand :=
      match stand with
      | .eignungspruefung zugestellt b => if Datum.lt tag zugestellt then .keineEntscheidung else .eignungspruefung zugestellt b
      | .ohneUeberpruefung zugestellt => if Datum.lt tag zugestellt then .keineEntscheidung else .ohneUeberpruefung zugestellt
      | .keineGefahr zugestellt => if Datum.lt tag zugestellt then .keineEntscheidung else .keineGefahr zugestellt
      | .keineEntscheidung => .keineEntscheidung
    let geprueft : Option Wertung :=
      match stand with
      | .keineEntscheidung =>
        (pruefungEntschieden anzeige vollstaendig tag schwierigkeiten).map (·.nicht)
      | .ohneUeberpruefung _ | .keineGefahr _ => some .ja
      | .eignungspruefung zugestellt b =>
        (pruefungEntschieden anzeige vollstaendig zugestellt schwierigkeiten).map fun rechtzeitig =>
          match rechtzeitig with
          | .nein => .ja
          | .ja => b
          | .offen => if b = .ja then .ja else .offen
    let nachBeruf : Option Wertung :=
      match beruehrtGesundheitOderSicherheit with
      | .ja => geprueft
      | .nein | .offen => geprueft.map fun g => if g = .ja then .ja else .offen
    if anzeigeAktuell anzeige letzteAnzeige tag then nachBeruf
    else nachBeruf.map fun g => if g = .ja then .offen else g

/-- Welcher Berufsbezeichnung sich der Dienstleister bedienen muss oder darf. -/
inductive Bezeichnung where
  /-- Die Berufsbezeichnung (oder der Ausbildungsnachweis) des Herkunftsstaats. -/
  | herkunft
  /-- Ob die Überprüfung erfolgreich war, steht noch nicht fest. -/
  | offen
  /-- Er darf auch die landesgesetzliche Bezeichnung führen. -/
  | auchLandesbezeichnung
  deriving DecidableEq

/-- § 17 Abs 2: die Bezeichnung des Herkunftsstaats; nach einer Überprüfung (Abs 1 lit c) und Zustellung der Entscheidung darf die
    landesgesetzliche geführt werden, außer bei Teilqualifikation (§ 4d).

    @key 20000212/p17/abs2 -/
def berufsbezeichnung (stichtag : Datum) (stand : Stand) (teilqualifikation : Bool) : Option Bezeichnung :=
  if Datum.le inkraftAusuebung stichtag then
    some (match stand, teilqualifikation with
      | .keineGefahr z, false => if Datum.lt stichtag z then .herkunft else .auchLandesbezeichnung
      | .eignungspruefung z .ja, false => if Datum.lt stichtag z then .herkunft else .auchLandesbezeichnung
      | .eignungspruefung z .offen, false => if Datum.lt stichtag z then .herkunft else .offen
      | _, _ => .herkunft)
  else none

/-- § 15 Abs 3: Ist die Behörde rechtzeitig von der Meldung in einem anderen Bundesland informiert („spätestens mit Beginn“)?

    @key 20000212/p15/abs3 -/
def information (beginn informiert : Datum) : Option Bool :=
  if Datum.le inkraftDienstleistung beginn then some (Datum.le informiert beginn) else none

/-- § 15 Abs 4: ein übermittelter Europäischer Berufsausweis gilt 18 Monate als Anzeige.

    @key 20000212/p15/abs4 -/
def ausweisGiltAlsAnzeige (uebermittelt tag : Datum) : Option Wertung :=
  if Datum.le inkraftDienstleistung tag then ausweisAlsAnzeige uebermittelt tag else none

/-- § 19b Abs 1: eine Warnung, wenn einem Angehörigen eines Gesundheitsberufs oder eines Berufs der Pflege und Erziehung
    Minderjähriger die Ausübung untersagt oder beschränkt worden ist; nach dem Schlussteil des Abs 2 außerdem bei jedem Beruf,
    sobald gerichtlich festgestellt ist, dass die Anerkennung mit gefälschten Nachweisen beantragt wurde.

    @key 20000212/p19b/abs1 -/
def vorwarnpflichtig (untersagtOderBeschraenkt gesundheitsberuf pflegeOderErziehungMinderjaehriger faelschungFestgestellt : Bool) :
    Bool :=
  faelschungFestgestellt || (untersagtOderBeschraenkt && (gesundheitsberuf || pflegeOderErziehungMinderjaehriger))

/-- § 19b Abs 2 (Übermittlung der Warnung, ab der Entscheidung) und Abs 5 (Löschung, ab Aufhebung oder Ablauf): „längstens drei
    Tage“ bzw. „innerhalb von drei Tagen“.

    @key 20000212/p19b/abs2, 20000212/p19b/abs5 -/
def dreiTageOffen (ereignis tag : Datum) : Option Wertung :=
  if Datum.le inkraftAusuebung ereignis then some (dreiTage ereignis tag) else none

/-- Die Übertretungen des § 20. -/
inductive Tat where
  | dienstleistungOhneAnzeige | vorDemZeitpunktDes17 | bezeichnungEntgegen17 | informationenNicht17 | bezeichnungOderInfoEntgegen13

/-- Das Ergebnis der Strafdrohung nach § 20. -/
inductive Strafe where
  /-- Geldstrafe bis zu diesem Betrag in Cent. -/
  | bisCent (betrag : Nat)
  /-- Eine andere Verwaltungsstrafbestimmung droht strenger: § 20 tritt zurück. -/
  | strengereBestimmung
  | offen
  deriving DecidableEq

/-- § 20: Geldstrafe bis 2.000 Euro, subsidiär. `strengerAnderswo`: eine andere Verwaltungsstrafbestimmung droht strenger.
    Die Tat (lit a bis e) ändert den Rahmen nicht.

    @key 20000212/p20 -/
def strafrahmen (tattag : Datum) (_tat : Tat) (strengerAnderswo : Wertung) : Option Strafe :=
  if Datum.le inkraftBedingungenStrafe tattag then
    some (match strengerAnderswo with
      | .nein => .bisCent 200000
      | .ja => .strengereBestimmung
      | .offen => .offen)
  else none
where inkraftBedingungenStrafe : Datum := ⟨2016, 1, 18⟩

/-- § 2 lit m: für Staatsangehörige der Schweiz darf die Dauer der Dienstleistung 90 Arbeitstage pro Kalenderjahr nicht
    überschreiten.

    @key 20000212/p2 -/
def schweizerArbeitstageGewahrt (stichtag : Datum) (arbeitstageImKalenderjahr : Nat) : Option Bool :=
  if Datum.le ⟨2020, 10, 29⟩ stichtag then some (decide (arbeitstageImKalenderjahr ≤ 90)) else none

/-! ## Sätze -/

/-- 90 Arbeitstage, beide Seiten. -/
theorem schweizer_grenze :
    schweizerArbeitstageGewahrt ⟨2026, 3, 1⟩ 90 = some true ∧ schweizerArbeitstageGewahrt ⟨2026, 3, 1⟩ 91 = some false := by
  decide +kernel

/-- Ist die Anzeige erfolgt und die Frist des § 16 Abs 3 ohne Entscheidung abgelaufen, darf die Dienstleistung erbracht werden. -/
theorem kbqag_schweigen_erlaubt (anzeige vollstaendig tag : Datum) (schw : Wertung)
    (h : Datum.le inkraftDienstleistung tag)
    (ha : Datum.lt tag anzeige = false) (hj : Datum.lt tag (anzeige.plusJahre 1) = true)
    (hf : pruefungEntschieden anzeige vollstaendig tag schw = some .nein) :
    dienstleistungNachAnzeige anzeige anzeige vollstaendig tag true .ja schw .keineEntscheidung = some .ja := by
  have hl : Datum.lt anzeige anzeige = false := by simp [Datum.lt]
  simp [dienstleistungNachAnzeige, anzeigeAktuell, ha, h, hf, hj, hl, Wertung.nicht]

/-- Die Art der Übertretung (lit a bis e) ändert den Strafrahmen nicht. -/
theorem strafrahmen_unabhaengig_von_tat (tattag : Datum) (t u : Tat) (s : Wertung) :
    strafrahmen tattag t s = strafrahmen tattag u s := rfl

/-- Ohne Anzeige und ohne ihren Ersatz (§ 15 Abs 3, 4) darf nie erbracht werden. -/
theorem ohne_anzeige_nie (anzeige letzte vollstaendig tag : Datum) (b s : Wertung) (st : Stand)
    (h : Datum.le inkraftDienstleistung tag) (hl : Datum.lt letzte anzeige = false) :
    dienstleistungNachAnzeige anzeige letzte vollstaendig tag false b s st = some .nein := by
  simp [dienstleistungNachAnzeige, h, hl]

/-- Anzeige und Unterlagen am 1. März 2026: am 1. April 2026 läuft die Frist noch, am 2. April nicht mehr; ein Bescheid zählt erst
    ab seiner Zustellung. -/
theorem kbqag_schweigen_grenze :
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ true .ja .nein .keineEntscheidung = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true .ja .nein .keineEntscheidung = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true .nein .nein .keineEntscheidung = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ true .ja .nein (.eignungspruefung ⟨2026, 6, 1⟩ .nein) = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ true .nein .nein .keineEntscheidung = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true .ja .nein (.eignungspruefung ⟨2026, 3, 2⟩ .nein) = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true .offen .nein (.keineGefahr ⟨2026, 3, 2⟩) = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true .ja .nein (.keineGefahr ⟨2026, 3, 3⟩) = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 3⟩ true .ja .nein (.ohneUeberpruefung ⟨2026, 3, 3⟩) = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ true .ja .nein (.ohneUeberpruefung ⟨2026, 3, 3⟩) = some .nein ∧
    dienstleistungNachAnzeige ⟨2020, 10, 1⟩ ⟨2020, 10, 1⟩ ⟨2020, 10, 1⟩ ⟨2020, 10, 30⟩ true .ja .nein (.keineGefahr ⟨2020, 10, 2⟩) = none := by
  decide +kernel

/-- **Jährliche Erneuerung (§ 15 Abs 2):** Anzeige am 1. März 2026. Am 28. Februar 2027 noch `ja`, am 1. März 2027 `offen`;
    nach Erneuerung am 1. März 2027 wieder `ja` (bis zum 29. Februar 2028), ab dem 1. März 2028 `offen`. -/
theorem kbqag_erneuerung_grenze :
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ true .ja .nein .keineEntscheidung = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ true .ja .nein .keineEntscheidung = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ true .ja .nein .keineEntscheidung = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2028, 2, 29⟩ true .ja .nein .keineEntscheidung = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ true .ja .nein .keineEntscheidung = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2027, 4, 1⟩ ⟨2026, 3, 1⟩ ⟨2027, 3, 15⟩ true .ja .nein .keineEntscheidung = some .offen ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true .ja .nein .keineEntscheidung = none := by
  decide +kernel

/-- Berechtigung: dort berechtigt genügt; bei nicht geregelter Tätigkeit genügt ein Jahr, elf Monate nicht. -/
theorem kbqag_berechtigung_beispiele :
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .ja .ja .ja 0 = some .ja ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .ja .nein .nein 12 = some .ja ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .ja .nein .nein 11 = some .nein ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .ja .nein .ja 0 = some .offen ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .ja .ja .nein 120 = some .nein ∧
    dienstleistungsberechtigt ⟨2026, 3, 1⟩ .nein .ja .ja 0 = some .nein := by decide +kernel

/-- Bezeichnung, Information, Vorwarnung und Strafe an Beispielen. -/
theorem bezeichnung_und_strafe :
    berufsbezeichnung ⟨2026, 3, 1⟩ (.keineGefahr ⟨2026, 3, 1⟩) false = some .auchLandesbezeichnung ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ (.keineGefahr ⟨2026, 3, 2⟩) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ (.ohneUeberpruefung ⟨2026, 3, 1⟩) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ (.eignungspruefung ⟨2026, 3, 1⟩ .ja) true = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ (.eignungspruefung ⟨2026, 3, 1⟩ .ja) false = some .auchLandesbezeichnung ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ (.eignungspruefung ⟨2026, 3, 2⟩ .ja) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ (.eignungspruefung ⟨2026, 3, 1⟩ .offen) false = some .offen ∧
    information ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧ information ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = some false ∧
    vorwarnpflichtig true true false false = true ∧ vorwarnpflichtig true false false false = false ∧
    vorwarnpflichtig false true true false = false ∧ vorwarnpflichtig false false false true = true ∧
    strafrahmen ⟨2026, 3, 1⟩ .dienstleistungOhneAnzeige .nein = some (.bisCent 200000) ∧
    strafrahmen ⟨2026, 3, 1⟩ .dienstleistungOhneAnzeige .ja = some .strengereBestimmung ∧
    strafrahmen ⟨2016, 1, 17⟩ .dienstleistungOhneAnzeige .nein = none ∧
    dreiTageOffen ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ = some .ja ∧ dreiTageOffen ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ = some .nein ∧
    ausweisGiltAlsAnzeige ⟨2026, 1, 15⟩ ⟨2027, 7, 14⟩ = some .ja := by decide +kernel

/-- Beispiel zu `kbqag_schweigen_erlaubt` und `ohne_anzeige_nie`. -/
example : dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true .ja .nein .keineEntscheidung = some .ja ∧
    dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ false .ja .nein .keineEntscheidung = some .nein :=
  ⟨kbqag_schweigen_erlaubt _ _ _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel),
    ohne_anzeige_nie _ _ _ _ _ _ _ (by decide +kernel) (by decide +kernel)⟩

/-- Ist offen, ob die Entscheidung rechtzeitig kam, steht ein negatives Ergebnis nicht fest. -/
example : dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ true .ja .offen
    (.eignungspruefung ⟨2026, 4, 20⟩ .nein) = some .offen := by decide +kernel

/-- § 17 Abs 2: erfasst ab dem ersten Tag; vor der Zustellung die Herkunftsbezeichnung, danach bei offenem Ergebnis offen. -/
example : berufsbezeichnung inkraftAusuebung .keineEntscheidung false = some .herkunft ∧
    berufsbezeichnung ⟨2018, 11, 30⟩ .keineEntscheidung false = none ∧
    berufsbezeichnung ⟨2026, 3, 1⟩ (.eignungspruefung ⟨2026, 4, 1⟩ .offen) false = some .herkunft ∧
    berufsbezeichnung ⟨2026, 5, 1⟩ (.eignungspruefung ⟨2026, 4, 1⟩ .offen) false = some .offen := by decide +kernel

/-- Ein Bescheid wirkt erst ab seiner Zustellung; am Zustelltag schon. -/
example :
    dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ true .ja .nein
      (.eignungspruefung ⟨2026, 3, 20⟩ .nein) =
      dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ true .ja .nein .keineEntscheidung ∧
    dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ true .ja .nein
      (.eignungspruefung ⟨2026, 3, 20⟩ .nein) = some .nein ∧
    dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ true .ja .offen
      (.eignungspruefung ⟨2026, 4, 20⟩ .ja) = some .ja := by decide +kernel

/-- Am Tag der Zustellung zählt der Bescheid schon. -/
example : dienstleistungNachAnzeige ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 3, 20⟩ true .ja .nein
    (.eignungspruefung ⟨2026, 3, 20⟩ .ja) = some .ja := by decide +kernel

end AustrianLawLean.KBQAG
