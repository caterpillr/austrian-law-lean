import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.SprengmG.Besitz

/-!
# Sprengmittelgesetz 2010 (Gesetzesnummer 20006570): Verantwortliche, Handelsbefugnis und Mischladegeräte

Fassung: RIS, Bundesrecht, Sprengmittelgesetz 2010 (Gesetzesnummer `20006570`), geltende Fassung am 30. Dezember 2026.
Dokumentnummern der geltenden Fassungen:
§ 14 (`NOR40112198`), § 16 (`NOR40112200`), § 20 (`NOR40112204`), § 26 (`NOR40112210`), § 27 (`NOR40112211`) und § 37
(`NOR40112221`), alle seit 1. 1. 2010; § 21 (`NOR40175949`) (seit 1. 4. 2016).

Frühere Fassung, gelesen: § 21 `NOR40112205` (bis 31. 3. 2016); Abs 6 nannte § 12h nicht, sonst gleich.

Modelliert sind: die Voraussetzungen der Herstellerbefugnis (§ 14) und der Handelsbefugnis (§ 20), die Verantwortlichen
für Herstellung und Handel samt ihrer Stellung im Betrieb (§§ 16, 21), der Beauftragte für Schieß- und Sprengmittel (§ 26),
die vier Monate für die Nachbestellung (§§ 16 Abs 7, 21 Abs 7, 27 Abs 1), die Meldung vor Auflösung oder Sitzänderung
(§ 27 Abs 4), die Überprüfung alle fünf Jahre und die Bedienung von Mischladegeräten (§ 37).

## Geltungsbeginn

Das Gesetz gilt seit 1. 1. 2010 (§ 47 Abs 1). Die Fristfunktionen geben für ein Ausgangsdatum davor `none`. Wer am
Inkrafttreten eine Befugnis nach dem Gesetz von 1935 hatte, musste den Verantwortlichen bis 30. 6. 2010 anzeigen (§ 48
Abs 2, nicht modelliert).

## Annahmen und Lesarten

* Alle Funktionen setzen voraus, dass das Gesetz nach § 2 Abs 1 bis 3 gilt; die Ausnahmen (etwa für Gebietskörperschaften
  oder Lager nach dem MinroG) sind keine Eingaben.
* **Ende an einem freien Tag:** Die Nachbestellung und Anzeige sind Handlungen: Das Modell rechnet mit § 33 Abs 2 AVG und
  Art 5 EuFrÜb (`GrundverkehrFrist.antragsfrist`); am Karfreitag und 24. Dezember `offen`. Die Meldung nach § 27 Abs 4 läuft
  rückwärts: Liegt der 28. Tag davor auf einem freien Tag, ist ein Tag zwischen dem vorangehenden nicht freien Tag
  und diesem Tag `offen`; Art 5 EuFrÜb gilt rückwärts nicht.
* **Frühjahr 2020:** wie in `GrundverkehrFrist.antragsfrist` (verlängertes Ende `offen`).
* Am fünften Jahrestag sind die fünf Jahre noch nicht vergangen: Die Frist läuft bis zum Ende dieses Tages (§ 32 Abs 2 AVG,
  **Lesart**).
* Die ‚zumindest zweijährige Tätigkeit‘ ist eine Tatfrage (Eingabe `zweiJahreTaetigkeit`): Wie Unterbrechungen zählen,
  sagt der Text nicht.
* „vollendet“ ist das Lebensjahr mit dem Beginn des Geburtstags (§ 903 Satz 1 ABGB; Geburt am 29. Februar: 28. Februar).
* Die Erklärungen über Verlässlichkeit nach § 5 stehen in `Besitz.verlaesslichkeit`.

## Rechtsprechung

Normsuchen im RIS am 1. 1. 2027 zu „SprengmG 2010“ §§ 16 und 27 (Justiz, §§ 16 auch VwGH und LVwG): kein Rechtssatz; die
Suche zum Sprengmittelgesetz 2010 ergab insgesamt keine Rechtssätze.

## Befunde

* **Handelsbefugnis (`handelsbefugnis`):** Alle sechs Voraussetzungen sind kumulativ; bei der Ausbildung (Z 5) genügt eine
  der genannten.
* **Stellung im Betrieb (`stellungErfuellt`):** Wer dem Organ der Gesellschaft angehört, braucht dafür weder die halbe
  Arbeitszeit noch die Versicherung; ein im Betrieb beschäftigter Arbeitnehmer braucht beides und die Anordnungsbefugnis.
* **Nachbestellung (`nachbestellungRechtzeitig`):** Vier Monate ab dem Ausscheiden.
* **Mischladegerät (`bedienungZulaessig`):** Zwei geeignete Personen, eine allein nur mit automatischer Abschaltung.

## Nicht modelliert

* Die unverzüglichen Meldungen (§§ 16 Abs 7 und 8, 21 Abs 7 und 8, 26 Abs 6, 27 Abs 2) und die Entziehung.
* Die Erzeugungsgenehmigung (§ 17), die Herstellerbefugnis juristischer Personen (§ 15), der Bescheid über die Bestellung
  (§§ 16 Abs 2, 21 Abs 2, 26 Abs 4), § 26 Abs 1 und 2 (wann ein Beauftragter nötig ist, seine Aufgaben).
* § 27 Abs 3 (Anordnungen der Behörde).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 16, 20, 21, 26, 27, 37 Sprengmittelgesetz 2010 (Befugnisse, Verantwortliche, Mischladegerät) | `handelsbefugnis`, `stellungErfuellt`, `nachbestellungRechtzeitig`, `bedienungZulaessig`

namespace AustrianLawLean.SprengmG.Verantwortliche

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)
open AustrianLawLean.SprengmG.Besitz (Verlaesslichkeit)

/-- Inkrafttreten (§ 47 Abs 1). -/
def inkrafttreten : Datum := ⟨2010, 1, 1⟩

/-- Verlässlichkeit nach § 5 als Wertung. -/
def verlaesslichW : Verlaesslichkeit → Wertung
  | .verlaesslich => .ja
  | .nichtVerlaesslich => .nein
  | .offen => .offen

/-- Das Lebensjahr `n` ist am Tag `tag` vollendet. -/
def vollendet (geburt tag : Datum) (n : Nat) : Wertung :=
  Wertung.ofBool (Datum.vollendetAmAnfang geburt tag n)

/-- § 14 Abs 1: Voraussetzungen der allgemeinen Herstellerbefugnis einer natürlichen Person. Sind alle erfüllt, ist sie
    auszustellen.
    @key 20006570/p14/abs1 -/
def herstellerbefugnis (pruefung : Verlaesslichkeit) (wohnsitzInland kenntnisse studiumChemie zweiJahreTaetigkeit : Wertung) : Wertung :=
  Wertung.und (verlaesslichW pruefung)
    (Wertung.und wohnsitzInland
      (Wertung.und kenntnisse (Wertung.und studiumChemie zweiJahreTaetigkeit)))

/-- § 20 Abs 1: Voraussetzungen der Handelsbefugnis einer natürlichen Person.
    `fachkundeSprengarbeiten`: Nachweis nach §§ 62 f ASchG; `lehrabschluss`, `htlZeugnis`, `studium`: die Alternativen
    der Z 5 (Waffen- und Munitionshändler oder Büchsenmacher; genannte HTL; Studium oder Fachhochschul-Studiengang); `gesetzeskenntnisse`: Z 4 Halbsatz 2.
    @key 20006570/p20/abs1
    @nicht-modelliert 20006570/p20/abs3: Handelsbefugnis juristischer Personen, Verantwortlicher in `verantwortlicherBestellbar` -/
def handelsbefugnis (geburt tag : Datum) (pruefung : Verlaesslichkeit)
    (wohnsitzInland fachkundeSprengarbeiten gesetzeskenntnisse lehrabschluss htlZeugnis studium zweiJahreTaetigkeit : Wertung) :
    Wertung :=
  Wertung.und (vollendet geburt tag 21)
    (Wertung.und (verlaesslichW pruefung)
      (Wertung.und wohnsitzInland
        (Wertung.und (Wertung.und fachkundeSprengarbeiten gesetzeskenntnisse)
          (Wertung.und (Wertung.oder lehrabschluss (Wertung.oder htlZeugnis studium))
            zweiJahreTaetigkeit))))

/-- §§ 16 Abs 4 und 21 Abs 4: Organ der Gesellschaft, oder im Betrieb beschäftigter Arbeitnehmer mit mindestens der halben wöchentlichen
    Normalarbeitszeit (Minuten), vollversichert nach § 4 ASVG und mit selbstverantwortlicher Anordnungsbefugnis.
    Ohne Normalarbeitszeit (0) ist die halbe nicht bestimmbar: `offen` für den Arbeitnehmerzweig.
    @key 20006570/p16/abs4
    @key 20006570/p21/abs4 -/
def stellungErfuellt (organ arbeitnehmerImBetrieb : Wertung) (wochenMinuten normalMinuten : Nat)
    (vollversichert anordnungsbefugnis : Wertung) : Wertung :=
  Wertung.oder organ
    (Wertung.und arbeitnehmerImBetrieb
      (Wertung.und
        (if normalMinuten = 0 then .offen else Wertung.ofBool (decide (normalMinuten ≤ 2 * wochenMinuten)))
        (Wertung.und vollversichert anordnungsbefugnis)))

/-- §§ 16 Abs 3 und 4, 21 Abs 3 und 4: Die Behörde bewilligt die Bestellung, wenn die natürliche Person die
    Voraussetzungen des § 14 Abs 1 (Herstellung) bzw. § 20 Abs 1 (Handel) erfüllt, nachweislich zustimmt und die Stellung hat.
    @key 20006570/p16/abs3
    @key 20006570/p21/abs3
    @nicht-modelliert 20006570/p16/abs1: Bestellungspflicht und Stellvertreter, Anzeige
    @nicht-modelliert 20006570/p16/abs2: Bescheid der Behörde
    @nicht-modelliert 20006570/p16/abs6: Verantwortung als verantwortlicher Beauftragter nach § 9 VStG
    @nicht-modelliert 20006570/p16/abs8: Meldung bei Wegfall einer Voraussetzung, unverzüglich
    @nicht-modelliert 20006570/p21/abs1: Bestellungspflicht und Anzeige
    @nicht-modelliert 20006570/p21/abs2: Bescheid der Behörde
    @nicht-modelliert 20006570/p21/abs6: Verantwortung als verantwortlicher Beauftragter nach § 9 VStG
    @nicht-modelliert 20006570/p21/abs8: Meldung bei Wegfall einer Voraussetzung, unverzüglich -/
def verantwortlicherBestellbar (natuerlichePerson voraussetzungen zustimmung stellung : Wertung) : Wertung :=
  Wertung.und natuerlichePerson (Wertung.und voraussetzungen (Wertung.und zustimmung stellung))

/-- § 26 Abs 3: Beauftragter für Schieß- und Sprengmittel. `dauerndOderOrgan`: im Betrieb dauernd beschäftigt oder
    Mitglied des vertretungsberufenen Organs.
    @key 20006570/p26/abs3
    @nicht-modelliert 20006570/p26/abs1: wann ein Beauftragter zu bestellen ist
    @nicht-modelliert 20006570/p26/abs2: Aufgaben und Verantwortung
    @nicht-modelliert 20006570/p26/abs4: Bescheid der Behörde
    @nicht-modelliert 20006570/p26/abs6: Meldung bei Wegfall einer Voraussetzung, unverzüglich -/
def beauftragterBestellbar (natuerlichePerson : Wertung) (pruefung : Verlaesslichkeit)
    (fachkunde dauerndOderOrgan : Wertung) (geburt tag : Datum) (zustimmung anordnungsbefugnis : Wertung) : Wertung :=
  Wertung.und natuerlichePerson
    (Wertung.und (verlaesslichW pruefung)
      (Wertung.und fachkunde
        (Wertung.und dauerndOderOrgan
          (Wertung.und (vollendet geburt tag 21) (Wertung.und zustimmung anordnungsbefugnis)))))

/-- §§ 16 Abs 7, 21 Abs 7, 27 Abs 1: Wurde der neue Verantwortliche oder Beauftragte am Tag `tag` noch binnen vier Monaten
    ab dem Ausscheiden bestellt und angezeigt? `none`: Ausscheiden vor dem 1. 1. 2010. Ein Tag vor dem Ausscheiden: `offen`.
    @key 20006570/p16/abs7
    @key 20006570/p21/abs7
    @key 20006570/p27/abs1
    @nicht-modelliert 20006570/p27/abs2: Meldung und Vorgehen bei Entzug der Fachkenntnisse, unverzüglich
    @nicht-modelliert 20006570/p27/abs3: Anordnungen der Behörde -/
def nachbestellungRechtzeitig (ausgeschieden tag : Datum) : Option Wertung :=
  if ausgeschieden.lt inkrafttreten then none
  else if tag.lt ausgeschieden then some .offen
  else some (antragsfrist ausgeschieden (ausgeschieden.plusMonate 4) tag)

/-- § 27 Abs 4: Ist die Meldung am Tag `tag` spätestens vier Wochen vor dem Tag `aenderung` (Auflösung oder Sitzänderung)
    erstattet? Rückwärtsfrist an die Behörde: Fällt der 28. Tag davor auf einen freien Tag, ist zwischen dem vorangehenden
    nicht freien Tag und dem rechnerischen Tag `offen`; ein späterer Werktag genügt nicht (`Fristfunktion.rueckwaertsBehoerde`).
    `none`: Änderung vor dem 1. 1. 2010. Liegt der 28. Tag davor noch vor dem Inkrafttreten, oder der Meldetag vor dem
    Jahr 2000, ist das Ergebnis `offen`.
    @key 20006570/p27/abs4 -/
def meldungVorAufloesung (aenderung tag : Datum) : Option Wertung :=
  if aenderung.lt inkrafttreten then none
  else if tag.lt ⟨2000, 1, 1⟩ then some .offen
  else if aenderung.toTag - 28 < inkrafttreten.toTag then some .offen
  else some ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (aenderung.toTag - 28)).rechtzeitig tag.toTag)

/-- §§ 14 Abs 2, 16 Abs 5, 20 Abs 2, 21 Abs 5 und 26 Abs 5: Muss die Behörde am Tag `tag` prüfen, weil seit der Erteilung
    oder letzten Überprüfung fünf Jahre vergangen sind oder Anhaltspunkte gegen die Verlässlichkeit vorliegen? Welche
    Voraussetzungen sie prüft, sagt die jeweilige Vorschrift. Bei Anhaltspunkten `ja`; sonst `none` für einen
    Ausgangstag vor dem 1. 1. 2010.
    @key 20006570/p14/abs2/satz1
    @key 20006570/p14/abs2/satz2
    @nicht-modelliert 20006570/p14/abs2/satz3: Entziehung durch die Behörde bei weggefallenen Voraussetzungen
    @key 20006570/p16/abs5/satz1
    @key 20006570/p16/abs5/satz2
    @nicht-modelliert 20006570/p16/abs5/satz3: Entziehung durch die Behörde bei weggefallenen Voraussetzungen
    @key 20006570/p20/abs2/satz1
    @key 20006570/p20/abs2/satz2
    @nicht-modelliert 20006570/p20/abs2/satz3: Entziehung durch die Behörde bei weggefallenen Voraussetzungen
    @key 20006570/p21/abs5/satz1
    @key 20006570/p21/abs5/satz2
    @nicht-modelliert 20006570/p21/abs5/satz3: Entziehung durch die Behörde bei weggefallenen Voraussetzungen
    @key 20006570/p26/abs5/satz1
    @key 20006570/p26/abs5/satz2
    @nicht-modelliert 20006570/p26/abs5/satz3: Entziehung durch die Behörde bei weggefallenen Voraussetzungen -/
def ueberpruefungFaellig (seit tag : Datum) (anhaltspunkte : Wertung) : Option Wertung :=
  if anhaltspunkte = .ja then some .ja
  else if seit.lt inkrafttreten then none
  else some (Wertung.oder anhaltspunkte (Wertung.ofBool ((seit.plusJahre 5).lt tag)))

/-- § 37 Abs 1: Darf der Betreiber die Person zur Bedienung eines Mischladegeräts heranziehen? Notwendige
    Voraussetzungen; `ja` heißt, § 37 Abs 1 steht nicht entgegen.
    @key 20006570/p37/abs1 -/
def heranziehbar (geburt tag : Datum) (deutsch kenntnisse unterwiesen : Wertung) : Wertung :=
  Wertung.und (vollendet geburt tag 21) (Wertung.und deutsch (Wertung.und kenntnisse unterwiesen))

/-- § 37 Abs 2: Zusammenwirken von zwei Personen nach Abs 1; eine Person genügt bei automatischer Abschaltung des
    Ladevorgangs. `geeignet` ist die Zahl der Personen, die Abs 1 erfüllen.
    @key 20006570/p37/abs2 -/
def bedienungZulaessig (geeignet : Nat) (automatischeAbschaltung : Wertung) : Wertung :=
  if 2 ≤ geeignet then .ja
  else if geeignet = 1 then automatischeAbschaltung
  else .nein

/-! ## Beispiele -/

example : herstellerbefugnis .verlaesslich .ja .ja .ja .ja = .ja := by decide
example : herstellerbefugnis .verlaesslich .ja .ja .ja .nein = .nein := by decide
example : herstellerbefugnis .offen .ja .ja .ja .ja = .offen := by decide
example : herstellerbefugnis .offen .ja .ja .nein .ja = .nein := by decide

example : handelsbefugnis ⟨2005, 3, 2⟩ ⟨2026, 3, 2⟩ .verlaesslich .ja .ja .ja .nein .ja .nein .ja = .ja := by
  decide +kernel
example : handelsbefugnis ⟨2005, 3, 2⟩ ⟨2026, 3, 1⟩ .verlaesslich .ja .ja .ja .nein .ja .nein .ja = .nein := by
  decide +kernel
example : handelsbefugnis ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ .verlaesslich .ja .ja .ja .nein .nein .nein .ja = .nein := by
  decide +kernel
example : handelsbefugnis ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ .verlaesslich .ja .ja .ja .nein .nein .ja .nein = .nein := by
  decide +kernel

/- Halbe Normalarbeitszeit: 20 von 40 Stunden genügen, eine Minute weniger nicht. -/
example : stellungErfuellt .nein .ja 1200 2400 .ja .ja = .ja := by decide
example : stellungErfuellt .nein .ja 1199 2400 .ja .ja = .nein := by decide
/- Versichert und befugt, aber kein im Betrieb beschäftigter Arbeitnehmer. -/
example : stellungErfuellt .nein .nein 1200 2400 .ja .ja = .nein := by decide
example : stellungErfuellt .ja .nein 0 2400 .nein .nein = .ja := by decide
example : stellungErfuellt .nein .ja 1200 0 .ja .ja = .offen := by decide
example : verantwortlicherBestellbar .ja .ja .ja .ja = .ja := by decide
example : verantwortlicherBestellbar .ja .ja .nein .ja = .nein := by decide
example : verantwortlicherBestellbar .ja .offen .ja .ja = .offen := by decide

example : beauftragterBestellbar .ja .verlaesslich .ja .ja ⟨2005, 3, 2⟩ ⟨2026, 3, 2⟩ .ja .ja = .ja := by
  decide +kernel
example : beauftragterBestellbar .ja .verlaesslich .ja .ja ⟨2005, 3, 3⟩ ⟨2026, 3, 2⟩ .ja .ja = .nein := by
  decide +kernel
example : beauftragterBestellbar .ja .nichtVerlaesslich .ja .ja ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ .ja .ja = .nein := by
  decide +kernel

/- Ausgeschieden Montag, 2. 3. 2026: vier Monate bis Donnerstag, 2. 7. 2026. -/
example : nachbestellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 7, 2⟩ = some .ja := by decide +kernel
example : nachbestellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ = some .nein := by decide +kernel
example : nachbestellungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = some .offen := by decide +kernel
/- Ende am Sonntag, 5. 7. 2026 (ausgeschieden 5. 3.): Montag genügt. -/
example : nachbestellungRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 7, 6⟩ = some .ja := by decide +kernel
example : nachbestellungRechtzeitig ⟨2026, 3, 5⟩ ⟨2026, 7, 7⟩ = some .nein := by decide +kernel
example : nachbestellungRechtzeitig ⟨2009, 3, 5⟩ ⟨2010, 7, 1⟩ = none := by decide +kernel

/- Änderung am Montag, 30. 3. 2026: 28 Tage davor ist Montag, 2. 3. 2026. -/
example : meldungVorAufloesung ⟨2026, 3, 30⟩ ⟨2026, 3, 2⟩ = some .ja := by decide +kernel
example : meldungVorAufloesung ⟨2026, 3, 30⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel
/- Änderung am Samstag, 28. 3. 2026: der 28. Tag davor ist Samstag, 28. 2.; bis Freitag, 27. 2., sicher, am Samstag
   offen, am Montag, 2. 3., zu spät. -/
example : meldungVorAufloesung ⟨2026, 3, 28⟩ ⟨2026, 2, 27⟩ = some .ja := by decide +kernel
example : meldungVorAufloesung ⟨2026, 3, 28⟩ ⟨2026, 2, 28⟩ = some .offen := by decide +kernel
example : meldungVorAufloesung ⟨2026, 3, 28⟩ ⟨2026, 3, 2⟩ = some .nein := by decide +kernel
example : meldungVorAufloesung ⟨2026, 3, 30⟩ ⟨1999, 3, 2⟩ = some .offen := by decide +kernel
example : meldungVorAufloesung ⟨2010, 1, 5⟩ ⟨2009, 12, 1⟩ = some .offen := by decide +kernel
example : meldungVorAufloesung ⟨2009, 12, 1⟩ ⟨2009, 11, 1⟩ = none := by decide +kernel

example : ueberpruefungFaellig ⟨2021, 3, 2⟩ ⟨2026, 3, 1⟩ .nein = some .nein := by decide
example : ueberpruefungFaellig ⟨2021, 3, 2⟩ ⟨2026, 3, 2⟩ .nein = some .nein := by decide
example : ueberpruefungFaellig ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ .nein = some .ja := by decide
example : ueberpruefungFaellig ⟨2021, 3, 2⟩ ⟨2022, 1, 1⟩ .ja = some .ja := by decide
example : ueberpruefungFaellig ⟨2009, 3, 2⟩ ⟨2026, 1, 1⟩ .nein = none := by decide
example : ueberpruefungFaellig ⟨2009, 3, 2⟩ ⟨2026, 1, 1⟩ .ja = some .ja := by decide

example : heranziehbar ⟨2005, 3, 2⟩ ⟨2026, 3, 2⟩ .ja .ja .ja = .ja := by decide +kernel
example : heranziehbar ⟨2005, 3, 3⟩ ⟨2026, 3, 2⟩ .ja .ja .ja = .nein := by decide +kernel
example : heranziehbar ⟨1990, 3, 3⟩ ⟨2026, 3, 2⟩ .ja .ja .nein = .nein := by decide +kernel
example : bedienungZulaessig 2 .nein = .ja := by decide
example : bedienungZulaessig 1 .ja = .ja := by decide
example : bedienungZulaessig 1 .nein = .nein := by decide
example : bedienungZulaessig 1 .offen = .offen := by decide
example : bedienungZulaessig 0 .ja = .nein := by decide

/-! ## Sätze -/

/-- §§ 16 Abs 4 Z 1, 21 Abs 4 Z 1: Wer dem vertretungsberufenen Organ angehört, erfüllt die Stellung unabhängig von
    Arbeitszeit, Versicherung und Anordnungsbefugnis. -/
theorem organ_genuegt (b : Wertung) (w n : Nat) (v a : Wertung) : stellungErfuellt .ja b w n v a = .ja := by
  simp [stellungErfuellt, Wertung.oder]

example : stellungErfuellt .ja .nein 0 2400 .nein .nein = .ja := organ_genuegt .nein 0 2400 .nein .nein

/-- § 20 Abs 1 Z 5: Lehrabschluss und Studium sind austauschbar (ausgewiesen: nur die Vertauschbarkeit des „oder“). -/
theorem ausbildung_austauschbar (g t : Datum) (v : Verlaesslichkeit) (w f k a b c z : Wertung) :
    handelsbefugnis g t v w f k a b c z = handelsbefugnis g t v w f k c b a z := by
  have h : Wertung.oder a (Wertung.oder b c) = Wertung.oder c (Wertung.oder b a) := by
    cases a <;> cases b <;> cases c <;> rfl
  simp only [handelsbefugnis, h]

/-- § 20 Abs 1 Z 5: auch Lehrabschluss und Reifezeugnis der HTL sind austauschbar (ausgewiesen). -/
theorem ausbildung_austauschbar_htl (g t : Datum) (v : Verlaesslichkeit) (w f k a b c z : Wertung) :
    handelsbefugnis g t v w f k a b c z = handelsbefugnis g t v w f k b a c z := by
  have h : Wertung.oder a (Wertung.oder b c) = Wertung.oder b (Wertung.oder a c) := by
    cases a <;> cases b <;> cases c <;> rfl
  simp only [handelsbefugnis, h]

example : handelsbefugnis ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ .verlaesslich .ja .ja .ja .ja .nein .nein .ja
    = handelsbefugnis ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ .verlaesslich .ja .ja .ja .nein .ja .nein .ja :=
  ausbildung_austauschbar_htl _ _ _ _ _ _ _ _ _ _

example : handelsbefugnis ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ .verlaesslich .ja .ja .ja .ja .nein .nein .ja
    = handelsbefugnis ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ .verlaesslich .ja .ja .ja .nein .nein .ja .ja :=
  ausbildung_austauschbar _ _ _ _ _ _ _ _ _ _

/-- § 37 Abs 2: Mit zwei geeigneten Personen kommt es auf die automatische Abschaltung nicht an. -/
theorem zwei_personen_genuegen (n : Nat) (h : 2 ≤ n) (a : Wertung) : bedienungZulaessig n a = .ja := by
  simp [bedienungZulaessig, h]

example : bedienungZulaessig 3 .nein = .ja := zwei_personen_genuegen 3 (by decide) _

/-- § 26 Abs 3 Z 4: Wer erst 20 Jahre alt ist, kann nicht Beauftragter für Schieß- und Sprengmittel sein. -/
theorem sprengm_beauftragter_unter_21_nein :
    beauftragterBestellbar .ja .verlaesslich .ja .ja ⟨2005, 3, 3⟩ ⟨2026, 3, 2⟩ .ja .ja = .nein := by decide +kernel

/-- § 37 Abs 2: Ohne automatische Abschaltung genügt eine Person allein nicht. -/
theorem sprengm_mischladegeraet_allein_nein : bedienungZulaessig 1 .nein = .nein := by decide

end AustrianLawLean.SprengmG.Verantwortliche
