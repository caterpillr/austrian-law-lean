import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Krankenanstalten.Anstaltsart

/-!
# Salzburger Krankenanstaltengesetz 2000: Krankengeschichte, Entlassung, Obduktion, Begleitperson (§§ 35, 55, 56 und 57 SKAG)

Keine Rechtsauskunft. Siehe README.

**Öffentlich oder privat:** §§ 55 bis 57 stehen im Abschnitt über öffentliche Krankenanstalten. Für private gelten nach § 80 SKAG
(`LSB40023179`, ab 1. Dezember 2019) nur § 56 Abs 1 zweiter Satz, Abs 2 (mit Maßgabe), Abs 3 und 4 (sinngemäß), dazu die
eigenen Sätze § 80 Abs 5 (Überstellung) und Abs 6 (Obduktion). § 55 nennt § 80 nicht. § 35 (Aufbewahrung) gehört zum 1. und 2.
Abschnitt und gilt für alle (§ 80 Abs 1 Satz 1). Die Erste Hilfe gilt ebenfalls für alle (§ 27 Abs 1 SKAG, `LSB40028704`:
„Unbedingt notwendige erste ärztliche Hilfe darf in Krankenanstalten niemanden verweigert werden.“).

* **§ 80 Abs 5:** „Patienten sind aus privaten Krankenanstalten zu entlassen, wenn ihre Überstellung in eine andere Krankenanstalt
  notwendig wird und sichergestellt ist.“
* **§ 80 Abs 6:** „§ 57 (Leichenöffnung) findet mit der Maßgabe Anwendung, dass Obduktionen durchzuführen sind, wenn diese wegen
  diagnostischer Unklarheiten des Falles oder wegen eines vorgenommenen operativen Eingriffes erforderlich sind. Über jede
  Leichenöffnung ist eine Niederschrift aufzunehmen.“

**Frühere Fassungen des § 80** (soweit die Funktionen einen Stichtag haben): `LSB40001014` (ab 26. Februar 2000) übernimmt aus den
§§ 55 bis 57 nur § 56 Abs 2; `LSB40007059` (ab 1. Jänner 2005) und `LSB40007364` (ab 1. April 2006) § 56 Abs 2 bis 4 und Abs 5
Überstellung, nicht § 56 Abs 1; `LSB40012568` (ab 1. Juni 2011) ebenso; `LSB40014396` (ab 1. Jänner 2013) nimmt § 56 Abs 1
zweiter Satz auf, hat aber noch keinen Abs 6; die Obduktionsmaßgabe steht erst in `LSB40023179`.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000045): § 35 (`LSB40021757`, ab 23. November 2018),
§ 55 (`LSB40000991`, ab 26. Februar 2000), § 56 (`LSB40023147`, ab 1. Jänner 2020), § 57 (`LSB40012044`, ab 1. Jänner 2011).
Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

* **§ 35 Abs 8:** „Krankengeschichten sind nach ihrem Abschluss mindestens dreißig Jahre, allenfalls in Form von Mikrofilmen in
  doppelter Ausfertigung, oder auf anderen gleichwertigen Informationsträgern, deren Lesbarkeit für den Aufbewahrungszeitraum
  gesichert sein muss, aufzubewahren; für Röntgenbilder, Videoaufnahmen und andere Bestandteile von Krankengeschichten, deren
  Beweiskraft nicht dreißig Jahre hindurch gegeben ist, sowie für Aufzeichnungen über ambulante Untersuchungen und Behandlungen
  beträgt die Aufbewahrungsfrist mindestens zehn Jahre.“
* **§ 35 Abs 5:** „Die Dokumentation ist für einen Zeitraum von mindestens 30 Jahren aufzubewahren.“
* **§ 55:** „Kann ein Säugling nur gemeinsam mit der nicht anstaltsbedürftigen Mutter oder einer anderen Begleitperson oder eine
  anstaltsbedürftige Mutter nur gemeinsam mit ihrem Säugling aufgenommen werden, sind Mutter (Begleitperson) und Säugling
  gemeinsam in Krankenanstaltspflege zu nehmen.“ Sonst ist die Aufnahme „nur in besonders berücksichtigungswürdigen Fällen mit
  Einwilligung des ärztlichen Leiters der Anstalt zulässig, wenn die Unterbringung der Begleitperson in der Krankenanstalt möglich ist.“
* **§ 56 Abs 1 Satz 1:** „Patienten, die nach anstaltsärztlicher Feststellung der Anstaltspflege nicht mehr bedürfen, sind unverzüglich
  aus der Anstaltspflege zu entlassen.“
* **§ 56 Abs 1 Satz 2:** „Anstaltsbedürftige Patienten sind zu entlassen, wenn ihre Überstellung in eine andere Krankenanstalt notwendig
  wird und sichergestellt ist oder wenn sie wiederholt oder gröblich gegen die Anstaltsordnung verstoßen und keine Unabweisbarkeit
  im Sinn des § 54 Abs 4 vorliegt.“
* **§ 56 Abs 3:** „Eine vorzeitige Entlassung ist nicht zulässig, wenn der Patient auf Grund besonderer Vorschriften von einer
  Behörde in Krankenanstaltspflege eingewiesen worden ist.“
* **§ 57 Abs 1:** „Die Leichen der in öffentlichen Krankenanstalten verstorbenen Patienten sind zu obduzieren, wenn die Obduktion
  sanitätspolizeilich oder strafprozessual angeordnet worden oder zur Wahrung anderer öffentlicher oder wissenschaftlicher
  Interessen, insbesondere wegen diagnostischer Unklarheit des Falles oder wegen eines vorgenommenen operativen Eingriffes,
  erforderlich ist.“
* **§ 57 Abs 2:** „Liegt keiner der im Abs 1 erwähnten Fälle vor und hat der Verstorbene nicht schon bei Lebzeiten einer Obduktion
  zugestimmt, darf eine Obduktion nur mit Zustimmung der nächsten Angehörigen (§ 15 Abs 1 des Salzburger Leichen- und
  Bestattungsgesetzes 1986) vorgenommen werden.“

## Stichtage

* **Aufbewahrung (`mindestfristAbgelaufen`):** der Tag, an dem vernichtet werden soll. Gerechnet wird die ab 1. Juni 2013 im RIS
  geführte Fassung; davor `offen`. Die Zahlen 30 und 10 Jahre stehen schon in der Fassung vom 26. Februar 2000 (ohne
  ‚Videoaufnahmen‘); Fassungen zwischen 2001 und Mai 2013 sind nicht gelesen.
* **Entlassung (`zuEntlassen`):** ab 1. Juni 2011 (`LSB40012567`, bis 30. November 2019, in diesen Sätzen gleich wie heute), davor `offen`. Die Fassung im Dezember 2019 ist nicht
  zitiert; das Modell rechnet sie mit (**Lesart**).
* **Obduktion (`obduktion`):** ab 1. Jänner 2011, davor `offen`. Für private Anstalten vor dem 1. Dezember 2019 ‚nicht geregelt‘.
* **Begleitperson (`begleitperson`):** ab 26. Februar 2000, davor `offen`.

## Rechtsprechung

Keine Entscheidung zu §§ 35, 55, 56 und 57 SKAG gefunden (RIS am 25. Dezember 2026): Abfragen nach der Norm ‚SKAG § 35‘ und ‚§ 56‘
(Justiz, VwGH, LVwG) ohne Treffer; Suchworte ‚Krankengeschichte‘ und ‚Aufbewahrung‘ (LVwG: zwei Treffer aus anderen Ländern, nicht
gelesen), ‚Obduktion‘ und ‚Krankenanstalt‘ und ‚Angehörigen‘ ohne Treffer. Ein Stand der Suche, kein Beweis, dass es keine gibt.

## Befunde

* **Zehn oder dreißig Jahre für Bilder (`roentgen_lesarten`):** Ob der Nachsatz ‚deren Beweiskraft nicht dreißig Jahre hindurch
  gegeben ist‘ auch Röntgenbilder und Videoaufnahmen meint oder nur die ‚anderen Bestandteile‘, sagt der Satz nicht eindeutig. Bei
  haltbaren Bildern gibt das Modell zwischen dem elften und dem dreißigsten Jahr `offen`.
* **Hausordnung und Unabweisbarkeit (`verstoss_unabweisbar_bleibt`):** Wer wiederholt oder gröblich gegen die Anstaltsordnung
  verstößt, ist zu entlassen, aber nicht, wer unabweisbar ist.

**Annahmen (Lesarten):** (1) Die Mindestfrist läuft ab dem Abschluss und endet am gleichen Tag 10 oder 30 Jahre später
(`Datum.plusJahre`); weil an ihrem Ende keine Handlung mit Frist hängt, wird nicht auf den nächsten Werktag verschoben.
(2) ‚Nicht anstaltsbedürftig‘, ‚besonders berücksichtigungswürdig‘, ‚gröblich‘ und ‚unabweisbar‘ sind Wertungen des Aufrufers.
(3) Bei privaten Anstalten gilt von der Obduktion nur die Maßgabe des § 80 Abs 6: liegen diagnostische Unklarheit oder ein
Eingriff nicht vor oder ist ein anderer Grund zu prüfen, ist das Ergebnis `offen` (wie weit die Maßgabe § 57 verdrängt, sagt das
Gesetz nicht).

## Geltungsbeginn

Siehe ‚Stichtage‘; jede Funktion nimmt einen Stichtag und gibt davor `offen`.

## Nicht modelliert

Die Inhalte der Aufnahmebücher und Krankengeschichten, die Übermittlung von Kopien und die Einsicht (§ 35 Abs 9 bis 15), die
Ausscheidung und Übergabe bei Auflassung (§ 35 Abs 8 letzte Sätze), die Aufnahme (§ 54, siehe `SKAG/Betrieb.lean`), Entlassungsbrief
und Befunde (§ 56 Abs 2 und 4 bis 6 im Übrigen), die Niederschrift über die Obduktion (§ 57 Abs 3).

@nicht-modelliert 20000045/p35/abs1: Führung von Aufnahmebüchern, Organisationspflicht ohne Frist oder Ausnahme, die hier gefragt ist.
@nicht-modelliert 20000045/p35/abs2: Inhalt der Krankengeschichte, Aufzählung der Eintragungen.
@nicht-modelliert 20000045/p35/abs3: wer die Aufzeichnungen führt, Zuständigkeit innerhalb der Anstalt.
@nicht-modelliert 20000045/p35/abs4: Verbot, anvertraute Geheimnisse der psychologischen Berufe aufzunehmen; nicht Gegenstand dieses Moduls.
@nicht-modelliert 20000045/p35/abs6: Unterfertigung der Krankengeschichte.
@nicht-modelliert 20000045/p35/abs7: Schutz vor missbräuchlicher Kenntnisnahme, unbestimmte Sorgfaltspflicht.
@nicht-modelliert 20000045/p35/abs9: Übermittlung von Kopien an Behörden, Versicherungen und Ärzte; eigenes Paket.
@nicht-modelliert 20000045/p35/abs10: Einsicht privater Krankenversicherer und der Patienten; eigenes Paket.
@nicht-modelliert 20000045/p35/abs11: Datenübermittlung an den Gesundheitsfonds.
@nicht-modelliert 20000045/p35/abs12: Datenübermittlung an die Landesregierung.
@nicht-modelliert 20000045/p35/abs13: Mitteilungen an die Gesundheitsbehörden.
@nicht-modelliert 20000045/p35/abs14: Vorbehalt zugunsten wissenschaftlicher Gutachten.
@nicht-modelliert 20000045/p35/abs15: Verarbeitung durch Auftragnehmer.
@nicht-modelliert 20000045/p56/abs2: Entlassungsbrief, Inhalt und Empfänger.
@nicht-modelliert 20000045/p56/abs4: Untersuchung vor der Entlassung und Bestätigung.
@nicht-modelliert 20000045/p56/abs5: Verständigung des Sozialhilfeträgers und Todesnachricht.
@nicht-modelliert 20000045/p56/abs6: Abschlussdokumentation in der Ambulanz.
@nicht-modelliert 20000045/p57/abs3: Niederschrift über die Obduktion.
-/

-- Modultabelle: §§ 35, 55 bis 57 SKAG (Aufbewahrung, Begleitperson, Entlassung, Obduktion) | `verstoss_unabweisbar_bleibt`

namespace AustrianLawLean.SKAG.Patient

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten

/-! ## Aufbewahrung (§ 35 Abs 5 und 8) -/

/-- Art des Bestandteils der Krankengeschichte.
@key 20000045/p35/abs8 -/
inductive Bestandteil where
  | krankengeschichte
  /-- Röntgenbilder und Videoaufnahmen; `haltbar`: die Beweiskraft ist dreißig Jahre hindurch gegeben. -/
  | bildOderVideo (haltbar : Bool)
  /-- andere Bestandteile; `haltbar` wie oben. -/
  | andererBestandteil (haltbar : Bool)
  | ambulant
  /-- Dokumentation der Entnahmeeinheiten und Transplantationszentren (§ 35 Abs 5). -/
  | transplantation
  deriving DecidableEq, Repr

/-- Mindestjahre nach der strengeren (`lang`) oder der kürzeren Lesart; sie unterscheiden sich nur bei haltbaren Bildern. -/
def mindestjahre (lang : Bool) : Bestandteil → Nat
  | .krankengeschichte => 30
  | .bildOderVideo true => if lang then 30 else 10
  | .bildOderVideo false => 10
  | .andererBestandteil true => 30
  | .andererBestandteil false => 10
  | .ambulant => 10
  | .transplantation => 30

/-- Ist die Mindestfrist am Tag `heute` abgelaufen (`ja`: der Tag liegt nach ihrem letzten Tag)? Vor dem 1. Juni 2013 `offen`.
@key 20000045/p35/abs8
@key 20000045/p35/abs5 -/
def mindestfristAbgelaufen (b : Bestandteil) (abschluss heute : Datum) : Wertung :=
  if Datum.lt heute ⟨2013, 6, 1⟩ then .offen
  else
    let nachLang := Datum.lt (Datum.plusJahre abschluss (mindestjahre true b)) heute
    let nachKurz := Datum.lt (Datum.plusJahre abschluss (mindestjahre false b)) heute
    if nachLang then .ja else if nachKurz then .offen else .nein

theorem krankengeschichte_grenze :
    mindestfristAbgelaufen .krankengeschichte ⟨2000, 3, 15⟩ ⟨2030, 3, 15⟩ = .nein ∧
      mindestfristAbgelaufen .krankengeschichte ⟨2000, 3, 15⟩ ⟨2030, 3, 16⟩ = .ja := by
  decide +kernel

theorem ambulant_grenze :
    mindestfristAbgelaufen .ambulant ⟨2020, 2, 29⟩ ⟨2030, 2, 28⟩ = .nein ∧
      mindestfristAbgelaufen .ambulant ⟨2020, 2, 29⟩ ⟨2030, 3, 1⟩ = .ja := by
  decide +kernel

theorem transplantation_grenze :
    mindestfristAbgelaufen .transplantation ⟨2014, 1, 7⟩ ⟨2044, 1, 7⟩ = .nein ∧
      mindestfristAbgelaufen .transplantation ⟨2014, 1, 7⟩ ⟨2044, 1, 8⟩ = .ja := by
  decide +kernel

/-- Die zwei Lesarten des Nachsatzes zeigen sich an haltbaren Bildern: nach dem zehnten Jahr `offen`, nach dem dreißigsten `ja`. -/
theorem roentgen_lesarten :
    mindestfristAbgelaufen (.bildOderVideo true) ⟨2015, 1, 7⟩ ⟨2025, 1, 7⟩ = .nein ∧
      mindestfristAbgelaufen (.bildOderVideo true) ⟨2015, 1, 7⟩ ⟨2025, 1, 8⟩ = .offen ∧
      mindestfristAbgelaufen (.bildOderVideo true) ⟨2015, 1, 7⟩ ⟨2045, 1, 8⟩ = .ja ∧
      mindestfristAbgelaufen (.bildOderVideo false) ⟨2015, 1, 7⟩ ⟨2025, 1, 8⟩ = .ja ∧
      mindestfristAbgelaufen (.andererBestandteil true) ⟨2015, 1, 7⟩ ⟨2025, 1, 8⟩ = .nein ∧
      mindestfristAbgelaufen (.andererBestandteil false) ⟨2015, 1, 7⟩ ⟨2025, 1, 8⟩ = .ja ∧
      mindestfristAbgelaufen (.andererBestandteil false) ⟨2015, 1, 7⟩ ⟨2012, 12, 31⟩ = .offen := by
  decide +kernel

/-! ## Begleitperson (§ 55) -/

/-- Ergebnis: muss, darf (mit Einwilligung), nicht zulässig, offen. -/
inductive Begleitung where
  | muss
  | zulaessig
  | nichtZulaessig
  /-- keine Pflicht zur Aufnahme; ein Verbot sagt der Text nicht. -/
  | keinePflicht
  | offen
  deriving DecidableEq, Repr

/-- § 55. `gemeinsamNoetig`: Säugling und Mutter bzw. Begleitperson können nur gemeinsam aufgenommen werden. § 55 gilt für private
Anstalten nicht (§ 80 SKAG nennt ihn nicht): dort `offen`.
@key 20000045/p55 -/
def begleitperson (stichtag : Datum) (art : Anstaltsart) (gemeinsamNoetig : Bool) (beruecksichtigungswuerdig : Wertung)
    (einwilligungLeitung unterbringungMoeglich : Bool) : Begleitung :=
  if Datum.lt stichtag ⟨2000, 2, 26⟩ then .offen
  else if art != .oeffentlich then .offen
  else if gemeinsamNoetig then .muss
  else if !(einwilligungLeitung && unterbringungMoeglich) then .nichtZulaessig
  else match beruecksichtigungswuerdig with
    | .ja => .zulaessig
    | .nein => .nichtZulaessig
    | .offen => .offen

/-- Ein Säugling, der nur mit der Mutter aufgenommen werden kann, bringt die Mutter mit, auch ohne Einwilligung. -/
theorem saeugling_mit_mutter (s : Datum) (h : Datum.lt s ⟨2000, 2, 26⟩ = false) (w : Wertung) (e u : Bool) :
    begleitperson s .oeffentlich true w e u = .muss := by
  simp [begleitperson, h]

/-- In privaten Anstalten gibt § 55 nichts her, weder eine Pflicht noch ein Verbot. -/
theorem begleitung_privat_offen :
    begleitperson ⟨2026, 1, 7⟩ .privat true .ja true true = .offen ∧
      begleitperson ⟨2026, 1, 7⟩ .privatGemeinnuetzig false .nein false false = .offen := by
  decide +kernel

/-- Ohne Einwilligung der ärztlichen Leitung oder ohne Platz ist die sonstige Begleitperson nicht zulässig. -/
theorem begleitung_braucht_einwilligung :
    begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .ja false true = .nichtZulaessig ∧
      begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .ja true false = .nichtZulaessig ∧
      begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .ja true true = .zulaessig ∧
      begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .nein true true = .nichtZulaessig ∧
      begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .offen true true = .offen ∧
      begleitperson ⟨1999, 1, 7⟩ .oeffentlich true .ja true true = .offen := by
  decide +kernel

/-! ## Entlassung (§ 56) -/

/-- Die Umstände am Tag der Entlassungsentscheidung. -/
structure Lage where
  /-- anstaltsärztlich festgestellt: der Anstaltspflege nicht mehr bedürftig. -/
  beduerftigNichtMehr : Wertung
  /-- Überstellung in eine andere Krankenanstalt notwendig **und** sichergestellt. -/
  ueberstellung : Bool
  /-- wiederholter oder gröblicher Verstoß gegen die Anstaltsordnung. -/
  verstoss : Wertung
  /-- unabweisbar nach § 54 Abs 4. -/
  unabweisbar : Wertung
  /-- auf Grund besonderer Vorschriften von einer Behörde eingewiesen (§ 54 Abs 5: Unabweisbaren gleichzuhalten; ob das auch für
  § 56 Abs 1 gilt, der nur Abs 4 nennt, ist offen). -/
  eingewiesen : Bool

/-- Der Entlassungsgrund des Verstoßes gegen die Anstaltsordnung (§ 56 Abs 1 Satz 2). -/
def verstossGrund (l : Lage) : Wertung :=
  Wertung.und l.verstoss (Wertung.und (Wertung.nicht l.unabweisbar) (if l.eingewiesen then .offen else .ja))

/-- Ist zu entlassen? § 56 Abs 1; für private Anstalten nur der zweite Satz (ab 2013) und § 80 Abs 5. Der erste Satz (nicht mehr
anstaltsbedürftig) gilt für private nicht: dafür gibt das Modell `offen`, kein `nein`.
@key 20000045/p56/abs1
@key 20000045/p80/abs5
@key 20000045/p80/abs1 -/
def zuEntlassen (stichtag : Datum) (art : Anstaltsart) (l : Lage) : Wertung :=
  if Datum.lt stichtag ⟨2011, 6, 1⟩ then .offen
  else match art with
    | .oeffentlich => Wertung.oder l.beduerftigNichtMehr
        (Wertung.oder (Wertung.ofBool l.ueberstellung) (verstossGrund l))
    | _ => Wertung.oder (if l.beduerftigNichtMehr == .nein then .nein else .offen)
        (Wertung.oder (Wertung.ofBool l.ueberstellung)
          (if Datum.lt stichtag ⟨2013, 1, 1⟩ then (if l.verstoss == .nein then .nein else .offen) else verstossGrund l))

/-- Wer unabweisbar ist, wird wegen Verstößen gegen die Anstaltsordnung nicht entlassen (die anderen Gründe bleiben). -/
theorem verstoss_unabweisbar_bleibt (s : Datum) (h : Datum.lt s ⟨2011, 6, 1⟩ = false) (v : Wertung) (e : Bool) :
    zuEntlassen s .oeffentlich ⟨.nein, false, v, .ja, e⟩ = .nein := by
  cases v <;> cases e <;> simp [zuEntlassen, verstossGrund, h, Wertung.oder, Wertung.und, Wertung.nicht, Wertung.ofBool]

theorem entlassung_gruende :
    zuEntlassen ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, .nein, .ja, false⟩ = .ja ∧
      zuEntlassen ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, true, .nein, .ja, false⟩ = .ja ∧
      zuEntlassen ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, .ja, .nein, false⟩ = .ja ∧
      zuEntlassen ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, .nein, .nein, false⟩ = .nein ∧
      zuEntlassen ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, .ja, .offen, false⟩ = .offen ∧
      zuEntlassen ⟨2010, 1, 7⟩ .oeffentlich ⟨.ja, false, .nein, .nein, false⟩ = .offen ∧
      zuEntlassen ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, .ja, .nein, true⟩ = .offen := by
  decide +kernel

/-- Private Anstalten: Überstellung und (ab 2013) der Verstoß gegen die Anstaltsordnung sind Gründe; der Satz ‚nicht mehr
anstaltsbedürftig‘ gilt dort nicht (`offen`). -/
theorem entlassung_privat :
    zuEntlassen ⟨2026, 1, 7⟩ .privat ⟨.ja, false, .nein, .nein, false⟩ = .offen ∧
      zuEntlassen ⟨2026, 1, 7⟩ .privat ⟨.nein, true, .nein, .nein, false⟩ = .ja ∧
      zuEntlassen ⟨2026, 1, 7⟩ .privatGemeinnuetzig ⟨.nein, false, .ja, .nein, false⟩ = .ja ∧
      zuEntlassen ⟨2026, 1, 7⟩ .privat ⟨.nein, false, .nein, .nein, false⟩ = .nein ∧
      zuEntlassen ⟨2012, 12, 31⟩ .privat ⟨.nein, false, .ja, .nein, false⟩ = .offen ∧
      zuEntlassen ⟨2013, 1, 1⟩ .privat ⟨.nein, false, .ja, .nein, false⟩ = .ja := by
  decide +kernel

/-- Vorzeitige Entlassung auf Wunsch. -/
inductive Vorzeitig where
  /-- zulässig nach Aufklärung über nachteilige Folgen und Niederschrift. -/
  | mitNiederschrift
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 56 Abs 3; er gilt für private Anstalten sinngemäß (§ 80 Abs 1 SKAG, seit 2005), darum keine Eingabe zur Art der Anstalt.
`eingewiesen`: auf Grund besonderer Vorschriften von einer Behörde in Krankenanstaltspflege eingewiesen.
@key 20000045/p56/abs3 -/
def vorzeitig (stichtag : Datum) (eingewiesen : Bool) : Vorzeitig :=
  if Datum.lt stichtag ⟨2011, 6, 1⟩ then .offen
  else if eingewiesen then .unzulaessig else .mitNiederschrift

theorem vorzeitig_faelle_sbg :
    vorzeitig ⟨2026, 1, 7⟩ true = .unzulaessig ∧ vorzeitig ⟨2026, 1, 7⟩ false = .mitNiederschrift ∧
      vorzeitig ⟨2010, 1, 7⟩ false = .offen := by
  decide +kernel

/-! ## Obduktion (§ 57) -/

/-- Ergebnis: ist zu obduzieren, darf, darf nicht, nicht geregelt, offen. -/
inductive Obduktion where
  | muss
  | darf
  | darfNicht
  /-- private Krankenanstalt vor dem 1. Dezember 2019: § 80 SKAG übernahm § 57 nicht. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Die Regel des § 57 Abs 1 und 2 für öffentliche Anstalten ohne Stichtag (`StKAG` § 71 lautet in diesen Punkten gleich).
`unklarOderEingriff` ist einer der in Abs 1 genannten Gründe und zählt wie `interesse`. -/
def obduktionRegel (angeordnet : Bool) (interesse unklarOderEingriff : Wertung)
    (lebzeitenZugestimmt angehoerigeStimmenZu : Bool) : Obduktion :=
  let w := Wertung.oder interesse unklarOderEingriff
  if angeordnet || w == .ja then .muss
  else if w == .offen then .offen
  else if lebzeitenZugestimmt || angehoerigeStimmenZu then .darf
  else .darfNicht

/-- Die Maßgabe für private Anstalten (§ 80 Abs 6 SKAG, § 105 Z 2 StKAG): Ist die Obduktion wegen diagnostischer Unklarheiten oder
eines Eingriffs erforderlich, ist sie durchzuführen; sonst sagt die Maßgabe nichts. -/
def obduktionMassgabe (unklarOderEingriff : Wertung) : Obduktion :=
  if unklarOderEingriff == .ja then .muss else .offen

/-- § 57 Abs 1 und 2, für private Anstalten § 80 Abs 6. `angeordnet`: sanitätspolizeilich oder strafprozessual; `interesse`: andere
öffentliche oder wissenschaftliche Interessen; `unklarOderEingriff`: wegen diagnostischer Unklarheit oder eines operativen
Eingriffs erforderlich; `lebzeitenZugestimmt`; `angehoerigeStimmenZu`.
@key 20000045/p57/abs1
@key 20000045/p57/abs2
@key 20000045/p80/abs6

@key 20000045/p80/abs6/satz1
@nicht-modelliert 20000045/p80/abs6/satz2: Niederschrift über die Obduktion.
@nicht-modelliert 20000045/p80/abs3: Konsiliarapotheker in selbstständigen Ambulatorien, Organisationspflicht.
@nicht-modelliert 20000045/p80/abs4: Regeln für Psychiatrie in privaten Anstalten; Unterbringung ist hier nicht Gegenstand.
@key 20000045/p80/abs2/satz1
@nicht-modelliert 20000045/p80/abs2/satz2: Zuständigkeit für die Feststellung der Gemeinnützigkeit. -/
def obduktion (stichtag : Datum) (art : Anstaltsart) (angeordnet : Bool) (interesse unklarOderEingriff : Wertung)
    (lebzeitenZugestimmt angehoerigeStimmenZu : Bool) : Obduktion :=
  if Datum.lt stichtag ⟨2011, 1, 1⟩ then .offen
  else match art with
    | .oeffentlich => obduktionRegel angeordnet interesse unklarOderEingriff lebzeitenZugestimmt angehoerigeStimmenZu
    | _ => if Datum.lt stichtag ⟨2019, 12, 1⟩ then .nichtGeregelt else obduktionMassgabe unklarOderEingriff

/-- Ohne Anordnung, Interesse, eigene Zustimmung und Zustimmung der Angehörigen darf nicht obduziert werden. -/
theorem ohne_zustimmung_nicht (s : Datum) (h : Datum.lt s ⟨2011, 1, 1⟩ = false) :
    obduktion s .oeffentlich false .nein .nein false false = .darfNicht := by
  simp [obduktion, obduktionRegel, Wertung.oder, h]

theorem obduktion_faelle_sbg :
    obduktion ⟨2026, 1, 7⟩ .oeffentlich true .nein .nein false false = .muss ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .ja .nein false false = .muss ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .ja false false = .muss ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein true false = .darf ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein false true = .darf ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .offen .nein false false = .offen ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .offen true true = .offen ∧
      obduktion ⟨2010, 12, 31⟩ .oeffentlich true .ja .ja true true = .offen := by
  decide +kernel

/-- Private Anstalten: ab Dezember 2019 gilt die Maßgabe (Pflicht bei Unklarheit oder Eingriff, sonst `offen`), davor nichts. -/
theorem obduktion_privat_sbg :
    obduktion ⟨2026, 3, 9⟩ .privat false .nein .ja false false = .muss ∧
      obduktion ⟨2019, 12, 1⟩ .privatGemeinnuetzig false .nein .ja false false = .muss ∧
      obduktion ⟨2026, 3, 9⟩ .privat true .ja .nein true true = .offen ∧
      obduktion ⟨2026, 3, 9⟩ .privat false .nein .offen false false = .offen ∧
      obduktion ⟨2019, 11, 30⟩ .privat true .ja .ja true true = .nichtGeregelt := by
  decide +kernel

/-- Anwendungen der allgemeinen Sätze. -/
example : begleitperson ⟨2026, 1, 7⟩ .oeffentlich true .nein false false = .muss :=
  saeugling_mit_mutter ⟨2026, 1, 7⟩ (by decide +kernel) .nein false false
example : zuEntlassen ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, .ja, .ja, false⟩ = .nein :=
  verstoss_unabweisbar_bleibt ⟨2026, 1, 7⟩ (by decide +kernel) .ja false
example : obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein false false = .darfNicht :=
  ohne_zustimmung_nicht ⟨2026, 1, 7⟩ (by decide +kernel)
/-- Private Anstalt vor 2013: ein bestrittener Verstoß entfällt als Grund (`nein`), ein vorliegender bleibt `offen`. -/
example : zuEntlassen ⟨2012, 12, 31⟩ .privat ⟨.nein, false, .nein, .nein, false⟩ = .nein ∧
    zuEntlassen ⟨2012, 12, 31⟩ .privat ⟨.nein, false, .ja, .nein, false⟩ = .offen ∧
    zuEntlassen ⟨2013, 1, 1⟩ .privat ⟨.nein, false, .ja, .nein, false⟩ = .ja := by decide +kernel
/-- Öffentliche Anstalt: die Zustimmung zu Lebzeiten allein und die der Angehörigen allein genügen. -/
example : obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein true false = .darf ∧
    obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein false true = .darf := by decide +kernel

end AustrianLawLean.SKAG.Patient
