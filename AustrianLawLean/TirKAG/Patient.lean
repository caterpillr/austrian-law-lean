import AustrianLawLean.SKAG.Patient
import AustrianLawLean.SKAG.Gebuehren

/-!
# Tiroler Krankenanstaltengesetz: Aufnahme, Entlassung, Krankengeschichte, Obduktion, Ambulanz (§§ 15, 33 bis 38 Tir KAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 26. Dezember 2026 (Gesetzesnummer 20000190): § 15 (`LTI40053864`, seit 30. Dezember 2025), § 33
(`LTI40043608`), § 34 (`LTI40043609`), § 35 (`LTI40053866`, seit 30. Dezember 2025), § 36 (`LTI40043611`), § 37 (`LTI40043612`),
§ 38 (`LTI40051400`, seit 1. Jänner 2024), § 55 (`LTI40030094`), § 59 (`LTI40043632`). Quelle: Rechtsinformationssystem des Bundes
(RIS), CC BY 4.0.

* **§ 15 Abs 1 lit d:** „die Krankengeschichten mindestens 30 Jahre, allenfalls in Form von Mikrofilmen in doppelter Ausfertigung oder
  auf anderen gleichwertigen Informationsträgern“ und „Röntgenbilder, Videoaufnahmen und andere Hilfsmittel zur Erstellung von
  Befunden sind mindestens zehn Jahre aufzubewahren“
* **§ 15 Abs 5:** „Für ambulante Untersuchungen und Behandlungen gilt Abs. 1 sinngemäß mit der Maßgabe, daß die Aufbewahrungsfrist
  mindestens zehn Jahre beträgt.“
* **§ 33 Abs 2:** „Die Aufnahme von Patienten ist auf anstaltsbedürftige Personen und auf Personen, die sich einem operativen Eingriff
  unterziehen, beschränkt.“ und „Unabweisbare Personen müssen in Anstaltspflege genommen werden.“
* **§ 33 Abs 4:** „Als unabweisbar im Sinne des Abs. 2 gelten Personen, deren geistiger oder körperlicher Zustand wegen Lebensgefahr
  oder wegen Gefahr einer sonst nicht vermeidbaren schweren Gesundheitsschädigung sofortige Anstaltsbehandlung erfordert, sowie
  Frauen, wenn die Entbindung unmittelbar bevorsteht.“
* **§ 34 Abs 2:** „so sind Mutter (Begleitperson) und Säugling gemeinsam in Anstaltspflege zu nehmen.“
* **§ 35 Abs 1:** „Patienten, die der Anstaltspflege nicht mehr bedürfen, sind zu entlassen.“
* **§ 35 Abs 3:** „Aus der Anstaltspflege zu entlassen sind auch Patienten, bei denen sich im Laufe der Anstaltsbehandlung
  Unheilbarkeit ergeben hat“
* **§ 36 Abs 1:** „Ist ein Patient in der Krankenanstalt gestorben, so hat diese die ihr bekannten Angehörigen unverzüglich zu
  verständigen.“
* **§ 38 Abs 5:** „Mit der Durchführung der angezeigten Untersuchungen und Behandlungen kann begonnen werden, soweit dies von der
  Landesregierung nicht binnen sechs Wochen nach dem Einlangen der Anzeige untersagt wird.“

**Öffentlich oder privat:** §§ 33 bis 38 stehen im Hauptstück C (öffentliche Anstalten). Für private Anstalten gilt nach § 59 davon
die erste Hilfe (lit b: „Unbedingt notwendige Erste ärztliche Hilfe darf auch in privaten Krankenanstalten niemandem verweigert
werden.“), von der Entlassung § 35 Abs 1 zweiter Satz, Abs 2, 4 und 6 (lit c), von der Obduktion die Pflicht bei diagnostischer
Unklarheit oder Eingriff (lit d: „Leichenöffnungen im Sinn des § 37 sind durchzuführen, wenn diese wegen diagnostischer Unklarheiten
des Falles oder wegen eines vorgenommenen operativen Eingriffes erforderlich sind.“) und die Ambulanz nach § 38 (lit e). Zum Rest
schweigt § 59; das Modell antwortet dort `offen`. § 15 steht im Hauptstück B und gilt für alle.

## Geltungsbeginn

Die Funktionen rechnen die gelesene Rechtslage ab dem 1. Jänner 2020 und geben davor `offen`: Die gelesenen Fassungen der §§ 33, 34,
36 und 37 gelten seit diesem Tag; die Vorfassungen von § 15 (`LTI40043597`) und § 35 (`LTI40043610`), in Kraft ab 1. Jänner 2020,
unterscheiden sich von der geltenden nur in der Bezeichnung der Gesundheitsberufe und in der Schreibung. Frühere Fassungen sind nicht
gelesen. § 38 Abs 1 lit i (Aufgaben nach ÖSG, RSG und Krankenanstaltenplan) gilt erst seit 1. Jänner 2024.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: Suche in den Entscheidungstexten mit ‚Tiroler Krankenanstaltengesetz Entlassung Patient‘ (Justiz, ohne
Treffer) und ‚Tiroler Krankenanstaltengesetz Krankengeschichte‘ (LVwG, 3 Treffer, die zum Gegenstand der Gebühren oder der
Anstaltsordnung ergingen und nichts zur Aufbewahrungsdauer oder Aufnahme sagen). Ein Stand der Suche, kein Beweis, dass es keine gibt.

## Befunde

* **Anstaltsordnung:** § 35 nennt den Verstoß gegen die Anstaltsordnung nicht als Entlassungsgrund, anders als § 56 Abs 1 SKAG. Die
  Anstaltsordnung kann nach § 10 Abs 1 lit h Näheres zu Aufnahme und Entlassung regeln; sie ist nicht modelliert.
* **Unheilbarkeit:** § 35 Abs 3 ordnet die Entlassung an, auch wenn der Patient noch Anstaltspflege braucht (Wortlaut; `entlassung_faelle_tir`).

**Annahmen (Lesarten):** (1) Die Aufbewahrungsfrist endet am gleichen Tag 10 oder 30 Jahre nach dem Beginn, den der Aufrufer angibt; § 15
nennt keinen Beginn. (2) Ohne Verschiebung: Am Ende hängt keine Handlung.

**Krisenverordnungen (§ 64c, seit 18. April 2020):** Die Landesregierung kann in einer Krisensituation durch Verordnung für höchstens
sechs Monate Ausnahmen unter anderem von den §§ 5, 6a, 8, 9 und 38 vorsehen. Solche Verordnungen sind nicht gelesen; die Funktionen
setzen voraus, dass keine gilt.

## Nicht modelliert

Die Aufnahme durch die Anstaltsleitung auf Grund einer Untersuchung (§ 33 Abs 1 Satz 1), die Tagesklinik (Abs 1 Satz 2), die
Zurechnung dislozierter Betriebsformen (Abs 6), der Entlassungsbrief (§ 35 Abs 6 und 7), die Niederschrift zur Obduktion, die
Würde der Leiche (§ 36 Abs 2), die Unterbringung (§ 55: §§ 33, 34 Abs 2 und 3 und 35 nur, soweit das Unterbringungsgesetz nichts
anderes ergibt).

@nicht-modelliert 20000190/p15/abs1/satz1: Einleitungssatz des Abs 1.
@nicht-modelliert 20000190/p15/abs1/lita: Vormerke über Aufnahme, Entlassung und Ablehnung; Dokumentationsinhalt.
@nicht-modelliert 20000190/p15/abs1/litb: Inhalt der Krankengeschichte.
@nicht-modelliert 20000190/p15/abs1/litc: Niederschrift über die Organ- und Gewebeentnahme.
@nicht-modelliert 20000190/p15/abs1/litd/satz2: Sicherung der Verwahrung gegen missbräuchliche Kenntnisnahme, keine Rechenregel.
@nicht-modelliert 20000190/p15/abs1/lite: Auskünfte an Gerichte, Behörden und Versicherungsträger.
@nicht-modelliert 20000190/p15/abs1/litf: Mitteilungen an Gesundheitsbehörden.
@nicht-modelliert 20000190/p15/abs1/litg: Dokumentation von Patientenverfügungen.
@nicht-modelliert 20000190/p15/abs1/lith: Dokumentation von Widersprüchen.
@nicht-modelliert 20000190/p15/abs2: wer die Aufzeichnungen führt.
@nicht-modelliert 20000190/p15/abs3: Inhalt und Unterfertigung der Niederschrift zur Organentnahme.
@nicht-modelliert 20000190/p15/abs4: Vorbehalt zugunsten wissenschaftlicher Gutachten.
@nicht-modelliert 20000190/p15/abs6: Verbot, anvertraute Geheimnisse aufzunehmen; Berufsrecht der Psychotherapie und Psychologie.
@nicht-modelliert 20000190/p33/abs1: Aufnahme durch die Anstaltsleitung und Tagesklinik.
@nicht-modelliert 20000190/p33/abs6: Zurechnung bei dislozierten Betriebsformen.
@nicht-modelliert 20000190/p35/abs4: Feststellung geheilt, gebessert, ungeheilt; Dokumentation.
@nicht-modelliert 20000190/p35/abs6: Entlassungsbrief, Inhalt und Empfänger.
@nicht-modelliert 20000190/p35/abs7: Abschlussdokumentation der Ambulanz.
@nicht-modelliert 20000190/p36/abs2: würdiges Aussehen der Leiche, keine Rechenregel.
@nicht-modelliert 20000190/p36/abs3: Vorbehalt zugunsten des Gemeindesanitätsdienstgesetzes.
@nicht-modelliert 20000190/p37/abs3: Niederschrift über die Obduktion.
@nicht-modelliert 20000190/p38/abs2: Gesundenuntersuchungen, Anzeige.
@nicht-modelliert 20000190/p38/abs3: Universitätskliniken, Forschung und Lehre.
@nicht-modelliert 20000190/p38/abs4: Vereinbarungen mit anderen Trägern, Genehmigung.
@nicht-modelliert 20000190/p59/lita: Maßgabe zur Arzneimittelkontrolle nach § 32, der nicht zu diesem Paket gehört.
@nicht-modelliert 20000190/p59/litd/satz2: Niederschrift über jede Leichenöffnung.
@nicht-modelliert 20000190/p59/lite: Private Anstalten können ambulant unter den Voraussetzungen des § 38 behandeln; das ist eine Erlaubnis ohne eigene Zahl oder Frist.
@nicht-modelliert 20000190/p59/litg: Arzneimittelkommissionen nach § 31b, der nicht zu diesem Paket gehört.
@nicht-modelliert 20000190/p59/lith/satz1: Gemeinnützigkeit nach § 24; sie ist im Modell die Anstaltsart, eine Eingabe.
@nicht-modelliert 20000190/p59/lith/satz2: Zuständigkeit der Landesregierung für die Feststellung.
@nicht-modelliert 20000190/p59/liti: verweist auf § 32a, der nicht zu diesem Paket gehört.
@nicht-modelliert 20000190/p59/litj: Primärversorgungseinheiten; ärztliche Leitung und Gesellschafterkreis.
@nicht-modelliert 20000190/p55: Vorrang des Unterbringungsgesetzes; dessen Regeln sind nicht gelesen.
-/

-- Modultabelle: §§ 15, 33 bis 38 und 59 Tir KAG (Aufbewahrung, Aufnahme, Entlassung, Obduktion, Ambulanz) | `entlassung_faelle_tir`, `aufnahme_faelle_tir`

namespace AustrianLawLean.TirKAG.Patient

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Krankenanstalten
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.SKAG.Gebuehren (handlungRechtzeitig)
open AustrianLawLean.SKAG.Patient

/-- Ab diesem Tag rechnen die Funktionen. -/
def stichtagAb : Datum := ⟨2020, 1, 1⟩

/-! ## Aufbewahrung (§ 15 Abs 1 lit d und Abs 5) -/

/-- Art des Stücks. -/
inductive Akte where
  | krankengeschichte
  /-- Röntgenbilder, Videoaufnahmen und andere Hilfsmittel zur Erstellung von Befunden. -/
  | befundhilfsmittel
  /-- Aufzeichnungen über ambulante Untersuchungen und Behandlungen. -/
  | ambulant
  deriving DecidableEq, Repr

/-- Mindestdauer in Jahren (§ 15 Abs 1 lit d, Abs 5).
@key 20000190/p15/abs1/litd/satz1
@key 20000190/p15/abs1/litd/satz3
@key 20000190/p15/abs5 -/
def mindestjahreTir : Akte → Nat
  | .krankengeschichte => 30
  | .befundhilfsmittel => 10
  | .ambulant => 10

/-- Ist die Mindestfrist am Tag `heute` abgelaufen (der Tag liegt nach ihrem letzten Tag)? Ab 1. Jänner 2020, davor `offen`. -/
def mindestfristAbgelaufen (a : Akte) (beginn heute : Datum) : Wertung :=
  if Datum.lt heute stichtagAb then .offen
  else .ofBool (Datum.lt (Datum.plusJahre beginn (mindestjahreTir a)) heute)

theorem aufbewahrung_grenze_tir :
    mindestfristAbgelaufen .krankengeschichte ⟨2000, 3, 15⟩ ⟨2030, 3, 15⟩ = .nein ∧
      mindestfristAbgelaufen .krankengeschichte ⟨2000, 3, 15⟩ ⟨2030, 3, 16⟩ = .ja ∧
      mindestfristAbgelaufen .befundhilfsmittel ⟨2016, 3, 15⟩ ⟨2026, 3, 15⟩ = .nein ∧
      mindestfristAbgelaufen .befundhilfsmittel ⟨2016, 3, 15⟩ ⟨2026, 3, 16⟩ = .ja ∧
      mindestfristAbgelaufen .ambulant ⟨2020, 2, 29⟩ ⟨2030, 3, 1⟩ = .ja ∧
      mindestfristAbgelaufen .ambulant ⟨2000, 1, 1⟩ ⟨2019, 12, 31⟩ = .offen := by
  decide +kernel

/-! ## Aufnahme (§ 33 Abs 2 bis 5) -/

/-- Sachverhalt bei der Aufnahme. -/
structure Aufnahmelage where
  /-- Lebensgefahr oder Gefahr einer sonst nicht vermeidbaren schweren Gesundheitsschädigung, die sofortige Behandlung erfordert. -/
  gefahrSofort : Wertung
  /-- Die Entbindung steht unmittelbar bevor. -/
  entbindungBevorstehend : Bool
  /-- auf Grund besonderer Vorschriften von einer Behörde eingewiesen. -/
  behoerdlichEingewiesen : Bool
  /-- ein Anstaltsbedürftigkeitsgrund nach Abs 3 lit a bis d (Zustand, Begutachtung, klinische Prüfung, Fortpflanzungsmedizin). -/
  anstaltsbeduerftig : Wertung
  /-- unterzieht sich einem operativen Eingriff. -/
  operativerEingriff : Bool

/-- Ergebnis der Aufnahme. -/
inductive Aufnahme where
  | muss
  /-- Die Aufnahme ist innerhalb der Beschränkung des Abs 2 (eine Pflicht sagt § 33 nicht). -/
  | imRahmen
  | nichtZulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 33 Abs 2 bis 4 für öffentliche Anstalten; für private gilt § 33 nicht (§ 59 nennt ihn nicht): `offen`.
@key 20000190/p33/abs2
@key 20000190/p33/abs3
@key 20000190/p33/abs4 -/
def aufnahme (stichtag : Datum) (art : Anstaltsart) (l : Aufnahmelage) : Aufnahme :=
  if Datum.lt stichtag stichtagAb then .offen
  else if art != .oeffentlich then .offen
  else
    let unabweisbar := Wertung.oder l.gefahrSofort (.ofBool (l.entbindungBevorstehend || l.behoerdlichEingewiesen))
    match unabweisbar with
    | .ja => .muss
    | .offen => .offen
    | .nein =>
      match Wertung.oder l.anstaltsbeduerftig (.ofBool l.operativerEingriff) with
      | .ja => .imRahmen
      | .nein => .nichtZulaessig
      | .offen => .offen

theorem aufnahme_faelle_tir :
    aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.ja, false, false, .nein, false⟩ = .muss ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, true, false, .nein, false⟩ = .muss ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, true, .nein, false⟩ = .muss ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.offen, false, false, .ja, false⟩ = .offen ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, false, .ja, false⟩ = .imRahmen ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, false, .nein, true⟩ = .imRahmen ∧
      aufnahme ⟨2026, 1, 7⟩ .oeffentlich ⟨.nein, false, false, .nein, false⟩ = .nichtZulaessig ∧
      aufnahme ⟨2019, 12, 31⟩ .oeffentlich ⟨.ja, false, false, .ja, false⟩ = .offen ∧
      aufnahme ⟨2026, 1, 7⟩ .privat ⟨.ja, false, false, .ja, false⟩ = .offen := by
  decide +kernel

/-- § 33 Abs 5: Eine unabweisbare Person, die wegen Platzmangels nicht in die allgemeine Gebührenklasse kann, ist ohne Mehrkosten in
die Sonderklasse aufzunehmen. `none`: dazu sagt Abs 5 nichts.
@key 20000190/p33/abs5 -/
def sonderklasseOhneMehrkosten (stichtag : Datum) (art : Anstaltsart) (unabweisbar platzInAllgemeiner : Bool) : Option Bool :=
  if Datum.lt stichtag stichtagAb || art != .oeffentlich then none
  else if unabweisbar && !platzInAllgemeiner then some true else none

theorem platzmangel_faelle :
    sonderklasseOhneMehrkosten ⟨2026, 1, 7⟩ .oeffentlich true false = some true ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 7⟩ .oeffentlich true true = none ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 7⟩ .oeffentlich false false = none ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 7⟩ .privat true false = none ∧
      sonderklasseOhneMehrkosten ⟨2019, 12, 31⟩ .oeffentlich true false = none := by
  decide +kernel

/-! ## Erste Hilfe und Begleitperson (§ 34) -/

/-- § 34 Abs 1, für private § 59 lit b: Ob unbedingt notwendige erste ärztliche Hilfe verweigert werden darf.
@key 20000190/p34/abs1
@key 20000190/p59/litb -/
def ersteHilfeVerweigerbar (stichtag : Datum) (unbedingtNotwendig : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb then .offen else if unbedingtNotwendig then .nein else .offen

theorem erste_hilfe_nie_verweigerbar :
    ersteHilfeVerweigerbar ⟨2026, 1, 7⟩ true = .nein ∧ ersteHilfeVerweigerbar ⟨2026, 1, 7⟩ false = .offen ∧
      ersteHilfeVerweigerbar ⟨2019, 12, 31⟩ true = .offen := by
  decide +kernel

/-- § 34 Abs 2 und 3. `gemeinsamNoetig`: Säugling und Mutter (Begleitperson) können nur gemeinsam aufgenommen werden; `interesse`: die
Aufnahme liegt im Interesse des Patienten; `raeumlichMoeglich`. Abs 3 sagt ‚zulässig … wenn‘, nicht ‚nur wenn‘: Ohne Interesse oder Platz ist das Ergebnis `offen` (Lesart). Für private Anstalten
sagt § 59 nichts: `offen`.
@key 20000190/p34/abs2
@key 20000190/p34/abs3 -/
def begleitperson (stichtag : Datum) (art : Anstaltsart) (gemeinsamNoetig : Bool) (interesse : Wertung) (raeumlichMoeglich : Bool) :
    Begleitung :=
  if Datum.lt stichtag stichtagAb || art != .oeffentlich then .offen
  else if gemeinsamNoetig then .muss
  else match Wertung.und interesse (.ofBool raeumlichMoeglich) with
    | .ja => .zulaessig
    | .nein => .offen
    | .offen => .offen

theorem begleitung_faelle_tir :
    begleitperson ⟨2026, 1, 7⟩ .oeffentlich true .nein false = .muss ∧
      begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .ja true = .zulaessig ∧
      begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .ja false = .offen ∧
      begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .nein true = .offen ∧
      begleitperson ⟨2026, 1, 7⟩ .oeffentlich false .offen true = .offen ∧
      begleitperson ⟨2026, 1, 7⟩ .privat true .ja true = .offen ∧ begleitperson ⟨2019, 12, 31⟩ .oeffentlich true .ja true = .offen := by
  decide +kernel

/-! ## Entlassung (§ 35) -/

/-- Ergebnis: zu entlassen, § 35 gibt keinen Grund, offen. -/
inductive Entlassung where
  | zuEntlassen
  | keinGrundInP35
  | offen
  deriving DecidableEq, Repr

/-- § 35 Abs 1 und 3. `beduerftigNichtMehr`: der Patient braucht keine Anstaltspflege mehr; `ueberstellung`: die Überstellung in eine
andere Anstalt ist notwendig und sichergestellt; `unheilbar`: Unheilbarkeit hat sich ergeben, oder ein unheilbar Kranker, der wegen
einer anderen Krankheit aufgenommen wurde, braucht wegen dieser keine Anstaltspflege mehr. Für private Anstalten gilt nach § 59 lit c
von Abs 1 nur der zweite Satz (Überstellung); ohne Überstellung gibt § 35 ihnen keinen Grund.
@key 20000190/p35/abs1/satz1
@key 20000190/p35/abs1/satz2
@key 20000190/p35/abs3
@key 20000190/p59/litc -/
def entlassung (stichtag : Datum) (art : Anstaltsart) (beduerftigNichtMehr : Wertung) (ueberstellung unheilbar : Bool) : Entlassung :=
  if Datum.lt stichtag stichtagAb then .offen
  else if ueberstellung then .zuEntlassen
  else if art != .oeffentlich then .keinGrundInP35
  else match Wertung.oder beduerftigNichtMehr (.ofBool unheilbar) with
    | .ja => .zuEntlassen
    | .nein => .keinGrundInP35
    | .offen => .offen

theorem entlassung_faelle_tir :
    entlassung ⟨2026, 1, 7⟩ .oeffentlich .ja false false = .zuEntlassen ∧
      entlassung ⟨2026, 1, 7⟩ .oeffentlich .nein false true = .zuEntlassen ∧
      entlassung ⟨2026, 1, 7⟩ .oeffentlich .nein true false = .zuEntlassen ∧
      entlassung ⟨2026, 1, 7⟩ .oeffentlich .offen false false = .offen ∧
      entlassung ⟨2026, 1, 7⟩ .privat .ja false false = .keinGrundInP35 ∧
      entlassung ⟨2026, 1, 7⟩ .privat .nein false true = .keinGrundInP35 ∧
      entlassung ⟨2026, 1, 7⟩ .privatGemeinnuetzig .ja true false = .zuEntlassen ∧
      entlassung ⟨2019, 12, 31⟩ .oeffentlich .ja true true = .offen := by
  decide +kernel

/-- § 35 nennt nur seine eigenen Gründe: Mit Anstaltsbedürftigkeit und ohne Überstellung oder Unheilbarkeit
gibt § 35 keinen Grund. -/
theorem anstaltsbeduerftig_kein_grund_in_p35 :
    entlassung ⟨2026, 1, 7⟩ .oeffentlich .nein false false = .keinGrundInP35 := by
  decide +kernel

/-- § 35 Abs 2: vorzeitige Entlassung auf Wunsch; für private Anstalten sinngemäß (§ 59 lit c). Nach Aufklärung und Niederschrift,
nicht bei behördlicher Einweisung.
@key 20000190/p35/abs2
@key 20000190/p59/litc -/
def vorzeitig (stichtag : Datum) (eingewiesen : Bool) : Vorzeitig :=
  if Datum.lt stichtag stichtagAb then .offen else if eingewiesen then .unzulaessig else .mitNiederschrift

theorem vorzeitig_faelle_tir :
    vorzeitig ⟨2026, 1, 7⟩ true = .unzulaessig ∧ vorzeitig ⟨2026, 1, 7⟩ false = .mitNiederschrift ∧
      vorzeitig ⟨2019, 12, 31⟩ false = .offen := by
  decide +kernel

/-- § 35 Abs 5: Kann der Patient nicht sich selbst überlassen werden, ist der Träger der Sozialhilfe rechtzeitig zu verständigen, wenn
nicht die Übernahme durch Angehörige oder Nahestehende schon feststeht. Private: nicht übernommen (§ 59 lit c), `offen`.
@key 20000190/p35/abs5 -/
def sozialhilfeVerstaendigen (stichtag : Datum) (art : Anstaltsart) (kannNichtSichSelbst : Wertung) (uebernahmeSteht : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb || art != .oeffentlich then .offen
  else kannNichtSichSelbst.und (.ofBool (!uebernahmeSteht))

theorem sozialhilfe_faelle_tir :
    sozialhilfeVerstaendigen ⟨2026, 1, 7⟩ .oeffentlich .ja false = .ja ∧
      sozialhilfeVerstaendigen ⟨2026, 1, 7⟩ .oeffentlich .ja true = .nein ∧
      sozialhilfeVerstaendigen ⟨2026, 1, 7⟩ .oeffentlich .nein false = .nein ∧
      sozialhilfeVerstaendigen ⟨2026, 1, 7⟩ .privat .ja false = .offen ∧
      sozialhilfeVerstaendigen ⟨2019, 1, 7⟩ .oeffentlich .ja false = .offen := by
  decide +kernel

/-! ## Tod und Obduktion (§§ 36, 37) -/

/-- § 36 Abs 1: unverzügliche Verständigung der bekannten Angehörigen. Private: § 59 nennt § 36 nicht, `offen`.
@key 20000190/p36/abs1 -/
def angehoerigeVerstaendigen (stichtag : Datum) (art : Anstaltsart) (angehoerigeBekannt : Bool) : Wertung :=
  if Datum.lt stichtag stichtagAb || art != .oeffentlich then .offen else .ofBool angehoerigeBekannt

theorem angehoerige_faelle_tirkag :
    angehoerigeVerstaendigen ⟨2026, 1, 7⟩ .oeffentlich true = .ja ∧ angehoerigeVerstaendigen ⟨2026, 1, 7⟩ .oeffentlich false = .nein ∧
      angehoerigeVerstaendigen ⟨2026, 1, 7⟩ .privat true = .offen ∧ angehoerigeVerstaendigen ⟨2019, 1, 7⟩ .oeffentlich true = .offen := by
  decide +kernel

/-- § 37 Abs 1 und 2 (die Regel ist die des § 57 SKAG, `SKAG.Patient.obduktionRegel`); für private Anstalten § 59 lit d
(`SKAG.Patient.obduktionMassgabe`).
@key 20000190/p37/abs1
@key 20000190/p37/abs2
@key 20000190/p59/litd/satz1 -/
def obduktion (stichtag : Datum) (art : Anstaltsart) (angeordnet : Bool) (interesse unklarOderEingriff : Wertung)
    (lebzeitenZugestimmt angehoerigeStimmenZu : Bool) : Obduktion :=
  if Datum.lt stichtag stichtagAb then .offen
  else match art with
    | .oeffentlich => obduktionRegel angeordnet interesse unklarOderEingriff lebzeitenZugestimmt angehoerigeStimmenZu
    | _ => obduktionMassgabe unklarOderEingriff

theorem obduktion_faelle_tir :
    obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein false false = .darfNicht ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein false true = .darf ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .nein true false = .darf ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich true .nein .nein false false = .muss ∧
      obduktion ⟨2026, 1, 7⟩ .oeffentlich false .nein .ja false false = .muss ∧
      obduktion ⟨2026, 1, 7⟩ .privat false .nein .ja false false = .muss ∧
      obduktion ⟨2026, 1, 7⟩ .privat true .nein .nein true true = .offen ∧
      obduktion ⟨2019, 12, 31⟩ .oeffentlich true .ja .ja true true = .offen := by
  decide +kernel

/-! ## Ambulanz (§ 38) -/

/-- Die Gründe des § 38 Abs 1 (lit a bis i). -/
inductive Ambulanzgrund where
  | ersteHilfe
  | nachErsterHilfeOderPflege
  | behelfeNichtErreichbar
  | zuweisungVorAufnahme
  | spende
  | klinischePruefung
  | fortpflanzungsmedizin
  | blutabnahmeStvo
  /-- lit i, seit 1. Jänner 2024. -/
  | planAufgaben
  | keiner
  deriving DecidableEq, Repr

/-- § 38 Abs 1: Ob eine nicht aufnahmebedürftige Person ambulant zu untersuchen oder zu behandeln ist. Gilt für öffentliche allgemeine
und Sonderkrankenanstalten (`spitalsambulanzPflicht`: die Anstalt ist eine solche). `offen`, wo § 38 keine Pflicht nennt.
@key 20000190/p38/abs1 -/
def ambulantZuBehandeln (stichtag : Datum) (spitalsambulanzPflicht : Bool) (grund : Ambulanzgrund) : Wertung :=
  if Datum.lt stichtag stichtagAb || !spitalsambulanzPflicht then .offen
  else match grund with
    | .keiner => .offen
    | .planAufgaben => if Datum.lt stichtag ⟨2024, 1, 1⟩ then .offen else .ja
    | _ => .ja

theorem ambulanz_faelle_tir :
    ambulantZuBehandeln ⟨2026, 1, 7⟩ true .ersteHilfe = .ja ∧ ambulantZuBehandeln ⟨2023, 12, 31⟩ true .planAufgaben = .offen ∧
      ambulantZuBehandeln ⟨2024, 1, 1⟩ true .planAufgaben = .ja ∧ ambulantZuBehandeln ⟨2026, 1, 7⟩ true .keiner = .offen ∧
      ambulantZuBehandeln ⟨2026, 1, 7⟩ false .ersteHilfe = .offen ∧ ambulantZuBehandeln ⟨2019, 1, 7⟩ true .ersteHilfe = .offen := by
  decide +kernel

/-- § 38 Abs 5: Beginn angezeigter Behandlungen außerhalb der Anstalt am Tag `beginn`, nach Anzeige mit Einlangen am `einlangen`;
`untersagt`: die Landesregierung hat binnen der sechs Wochen untersagt (eine spätere Untersagung ist nicht Gegenstand dieser
Funktion). Binnen sechs Wochen (42 Tage) kann noch untersagt werden; erst danach ist der Beginn
gedeckt (*Lesart*: der Wortlaut ‚kann begonnen werden, soweit dies ... nicht binnen sechs Wochen ... untersagt wird‘ lässt auch den
Beginn vor Fristende zu, deshalb dort `offen`). Fällt der 42. Tag auf einen freien Tag, ist auch die Zeit bis nach dem verschobenen
Tag `offen`.
**Annahme:** Ein Ausnahmefall im öffentlichen Interesse nach Satz 1 liegt vor; das prüft die Funktion nicht.
Bei Einlangen vor dem 1. Mai 2020 bleibt es `offen` (die COVID-Unterbrechung von Verwaltungsfristen ist nicht geprüft).
@key 20000190/p38/abs5 -/
def beginnAusserhalb (angezeigt untersagt : Bool) (einlangen beginn : Datum) (k : Fristkalender) : Wertung :=
  if Datum.lt einlangen ⟨2020, 5, 1⟩ then .offen
  else if !angezeigt || untersagt || Datum.lt beginn einlangen then .nein
  else if handlungRechtzeitig (Datum.plusTage einlangen 42) beginn none k == .nein then .ja else .offen

theorem beginn_ausserhalb_faelle :
    beginnAusserhalb true false ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ kalender2026 = .offen ∧
      beginnAusserhalb true false ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ kalender2026 = .ja ∧
      beginnAusserhalb true false ⟨2026, 2, 28⟩ ⟨2026, 4, 13⟩ kalender2026 = .offen ∧
      beginnAusserhalb false false ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ kalender2026 = .nein ∧
      beginnAusserhalb true true ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ kalender2026 = .nein ∧
      beginnAusserhalb true false ⟨2019, 1, 7⟩ ⟨2019, 6, 1⟩ kalender2026 = .offen ∧
      beginnAusserhalb true false ⟨2026, 3, 2⟩ ⟨2026, 1, 1⟩ kalender2026 = .nein := by
  decide +kernel

end AustrianLawLean.TirKAG.Patient
