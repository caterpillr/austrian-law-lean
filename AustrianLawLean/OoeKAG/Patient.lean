import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Krankenanstaltengesetz 1997: Auskunft, Krankengeschichte, Aufnahme, Entlassung, Obduktion (§§ 20, 21, 46, 48, 49 Oö. KAG 1997)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 26. Dezember 2026 (Gesetzesnummer 10000568): § 20 (`LOO40026309`, seit 1. September 2025),
§ 21 (`LOO40020824`, seit 24. Dezember 2019), § 46 (`LOO40012496`, seit 1. August 2012), § 48 (`LOO40020839`, seit 1. Jänner 2020),
§ 49 (`LOO40011355`, seit 5. August 2011). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Öffentlich oder privat:** §§ 46, 48 und 49 stehen im 3. Hauptstück für öffentliche Krankenanstalten; §§ 20 und 21 gelten nach § 88
Abs 1 auch für private. Für private gilt vom 3. Hauptstück nach § 88 Abs 1 (`LOO40020833`, seit 24. Dezember 2019) nur ein Teil: § 49
„mit der Maßgabe, dass Obduktionen durchzuführen sind, wenn diese wegen diagnostischer Unklarheiten des Falles oder wegen eines
vorgenommenen operativen Eingriffs erforderlich sind“, sowie § 48 Abs 1 zweiter und dritter Satz, Abs 2 und Abs 4; § 46 ist nicht genannt.
Die Funktionen ohne ‚Privat‘ im Namen setzen eine öffentliche Anstalt voraus, `entlassungPrivat` und `obduktionPrivat` rechnen die private.
§ 86 lässt §§ 46 und 48 für Unterbringungen nur gelten, soweit das Unterbringungsgesetz nichts anderes ergibt; das Modell setzt
keine Unterbringung voraus.

* **§ 20 Abs 5:** „Sofern es der Patient nicht ausdrücklich untersagt, kann von den in der Krankenanstalt tätigen Personen auf Anfragen
  im Einzelfall Auskunft erteilt werden, ob ein Patient in die Krankenanstalt aufgenommen ist und wo er angetroffen werden kann. Für den
  Fall, daß der Patient diese Auskunftserteilung untersagt, darf auch der Name des Patienten außerhalb des Krankenzimmers nicht angebracht
  werden. Die Verpflichtung zur Auskunftserteilung nach anderen Bestimmungen wird durch diese Bestimmung nicht berührt.“
* **§ 21 Abs 5:** „Nach ihrem Abschluß sind Vormerke gemäß Abs. 1 Z 2, 3 und 4 mindestens 30 Jahre, allenfalls in Form von Mikrofilmen
  oder auf einem zur Speicherung geeigneten Medium der elektronischen Datenverarbeitung (Magnetband, Diskette, Bildplatte usw.) in
  doppelter Ausfertigung, getrennt aufzubewahren; Hilfsmittel zur Erstellung von Befunden (wie Röntgenbilder, Videoaufnahmen, Präparate,
  EEG- und EKG-Aufzeichnungen und dgl.) sowie Vormerke gemäß Abs. 1 Z 2 und 3 bei ambulanter Untersuchung oder Behandlung sind
  mindestens zehn Jahre aufzubewahren, falls nicht der jeweilige Abteilungsleiter (Leiter der Krankenanstalt) eine längere Aufbewahrung
  anordnet.“ Z 2 sind die Krankengeschichten, Z 3 die Operationsniederschriften, Z 4 die Niederschriften über Entnahmen.
* **§ 21 Abs 6:** Kopien sind den Gerichten und Verwaltungsbehörden, den Sozialversicherungsträgern und weiteren Stellen sowie den
  behandelnden Ärzten und Krankenanstalten „ohne Verzug kostenlos auszufolgen“. „Anderen Versicherungsträgern sind Kopien der
  Krankengeschichten ihrer Versicherten gegen Kostenersatz auszufolgen, wenn der Versicherte dem Rechtsträger gegenüber ausdrücklich
  schriftlich zugestimmt hat oder soweit dies zur Wahrung überwiegender berechtigter Interessen des Versicherungsträgers notwendig ist.“
* **§ 21 Abs 7:** „Personen, auf die sich die Krankengeschichte bezieht sowie ihre Vertreter mit einer besonderen Vollmacht, die sich auf
  die Einsicht oder Ausfolgung bezieht, haben das Recht auf Einsicht sowie nach Maßgabe des Art. 15 Abs. 3 der Verordnung (EU) 2016/679
  (Datenschutz-Grundverordnung) auf Ausfolgung von Kopien der Krankengeschichte. Dieses Recht besteht jedoch nicht, wenn wichtige
  medizinische oder therapeutische Gründe dagegen sprechen und dies auf Grund der besonderen Umstände des Einzelfalles zum Wohl des
  Patienten unvermeidlich ist.“
* **§ 46 Abs 2 Satz 3:** „Unabweisbare Kranke müssen jedenfalls in Anstaltspflege genommen werden.“
* **§ 46 Abs 4:** „Als unabweisbar im Sinn des Abs. 2 sind Personen zu betrachten, deren geistiger oder körperlicher Zustand wegen
  Lebensgefahr oder wegen Gefahr einer sonst nicht vermeidbaren schweren Gesundheitsschädigung sofortige Anstaltsbehandlung erfordert,
  sowie jedenfalls Frauen, wenn die Entbindung unmittelbar bevorsteht. Ferner sind Personen, die auf Grund besonderer Vorschriften von
  einer Behörde eingewiesen werden, als unabweisbar anzusehen.“
* **§ 46 Abs 5:** „Ist die Aufnahme eines unabweisbaren Kranken (Abs. 4) in die allgemeine Gebührenklasse wegen Platzmangels nicht möglich,
  so hat ihn die Krankenanstalt ohne Verrechnung von Mehrkosten so lange in die Sonderklasse aufzunehmen, bis der Platzmangel in der
  allgemeinen Gebührenklasse behoben ist und der Zustand des Kranken die Verlegung zuläßt.“
* **§ 46 Abs 6:** „Kann ein Säugling nur gemeinsam mit der nicht anstaltsbedürftigen Mutter oder einer anderen Begleitperson oder eine
  anstaltsbedürftige Mutter nur gemeinsam mit ihrem Säugling aufgenommen werden, so sind Mutter (Begleitperson) und Säugling gemeinsam in
  Krankenanstaltspflege zu nehmen.“
* **§ 46 Abs 7:** „In sonstigen Fällen ist die Aufnahme nicht anstaltsbedürftiger Begleitpersonen nur in besonders berücksichtigungswürdigen
  Fällen mit Zustimmung des ärztlichen Leiters der Krankenanstalt zulässig, wenn die Unterbringung der Begleitperson in der Krankenanstalt
  möglich ist.“
* **§ 46 Abs 8:** „Fondskrankenanstalten sind, soweit die Voraussetzungen nach Abs. 1 bis 7 gegeben sind, verpflichtet, Personen als
  Patienten aufzunehmen, für die Leistungsansprüche aus der Sozialversicherung bestehen.“
* **§ 48 Abs 1 Satz 1 und 2:** „Patienten, die auf Grund des durch anstaltsärztliche Untersuchung festgestellten Behandlungserfolges der
  Anstaltspflege nicht mehr bedürfen, sind aus der Anstaltspflege ohne Verzug zu entlassen. Anstaltsbedürftige Patienten sind zu entlassen,
  wenn ihre Überstellung in eine andere Krankenanstalt notwendig und sichergestellt ist.“
* **§ 48 Abs 3:** „Kann ein Patient nicht sich selbst überlassen werden und steht nicht die Übernahme des Patienten durch Angehörige oder
  sonst ihm nahestehende Personen fest, ist der Sozialhilfeträger rechtzeitig vor der Entlassung zu verständigen.“
* **§ 48 Abs 4:** „Wünschen der Patient, seine Angehörigen oder sein gesetzlicher Vertreter die vorzeitige Entlassung, so hat der
  behandelnde Arzt bzw. Zahnarzt auf allfällige für die Gesundheit nachteilige Folgen aufmerksam zu machen und darüber eine Niederschrift
  aufzunehmen. Eine vorzeitige Entlassung ist nicht zulässig, wenn der Patient auf Grund besonderer Vorschriften von einer Behörde in
  Krankenanstaltspflege eingewiesen worden ist.“
* **§ 49 Abs 1:** „Die Leichen der in öffentlichen Krankenanstalten verstorbenen Patienten sind zu obduzieren, wenn die Obduktion
  sanitätspolizeilich oder strafprozessual angeordnet wurde oder zur Wahrung anderer öffentlicher oder wissenschaftlicher Interessen,
  insbesondere wegen diagnostischer Unklarheit des Falles oder wegen eines vorgenommenen operativen Eingriffs, erforderlich ist.“
* **§ 49 Abs 2:** „Liegt keiner der im Abs. 1 erwähnten Fälle vor und hat der Verstorbene nicht schon bei Lebzeiten einer Obduktion
  zugestimmt, darf eine Obduktion nur mit Zustimmung der nächsten Angehörigen vorgenommen werden.“

## Stichtage

Jede Funktion, deren Regel eine zeitliche Grenze hat, nimmt einen Stichtag und gibt vor der zitierten Fassung `offen` (bzw. `none`):
§ 21 ab 24. Dezember 2019 (die Zahlen 30 und 10 Jahre standen schon in der Vorfassung `LOO40017434`, die sich nur bei Eintragung
gesetzlicher Vertreter, Einsicht und Auftragsverarbeitung unterschied), § 46 ab 1. August 2012 (die Vorfassung `LOO40001584` hatte keinen
Abs 9), § 48 ab 1. Jänner 2020, § 49 ab 5. August 2011 (die Vorfassung `LOO40009826` nannte ‚gerichtlich oder durch die
Staatsanwaltschaft‘ statt ‚strafprozessual‘), § 20 Abs 5 ab 1. September 2025.

## Rechtsprechung

* VwGH 25. 5. 2022, Ra 2020/11/0007 (ECLI:AT:VWGH:2022:RA2020110007.L06): stationär aufgenommen werden können neben Anstaltsbedürftigen
  auch Personen, die, ohne anstaltsbedürftig zu sein, sich einem operativen Eingriff unterziehen.
* OGH 20. 9. 2012, 2 Ob 149/12v (RS0128458, ECLI:AT:OGH0002:2012:RS0128458): die Interessenabwägung nach § 20 Abs 2 kann im Einzelfall
  auch die Preisgabe der Identität eines Patienten rechtfertigen. § 20 Abs 2 ist nicht modelliert.
* OGH 23. 5. 1984, 1 Ob 550/84 (RS0009005): »eine Verpflichtung zur Einsicht kann nach Abwägung der Interessen, insbes auch von
  Persönlichkeitsrechten des Verstorbenen auf Wahrung seiner Geheimsphäre, auch den Erben und nahen Angehörigen gegenüber bestehen.«
  Der Rechtssatz stützt das auf den Behandlungsvertrag, nicht auf § 21 Abs 7 (`einsicht`: dort `offen`).
* Abfragen nach ‚Oö. KAG 1997 § 48‘ (Justiz, VwGH, LVwG) ohne Treffer, § 21 nur VwGH 28. 2. 2002, 2000/09/0122 (Suspendierung wegen
  mangelhafter Krankengeschichten, ohne Aussage zur Aufbewahrung). Stand 26. Dezember 2026, nur Rechtssätze.

## Befunde

* **Unabweisbar heißt nicht nur Lebensgefahr (`einweisung_unabweisbar`):** Auch die unmittelbar bevorstehende Entbindung und die
  Einweisung durch eine Behörde machen unabweisbar.
* **Behördlich Eingewiesene (`eingewiesen_kein_vorzeitig`):** Ihr Wunsch auf vorzeitige Entlassung ist unzulässig; die Entlassung nach
  § 48 Abs 1 bleibt davon unberührt (Lesart: Abs 4 Satz 2 spricht nur von der vorzeitigen Entlassung).

**Annahmen (Lesarten):** (1) Die Mindestfrist läuft ab dem Abschluss und endet am gleichen Tag 10 oder 30 Jahre später; an ihrem Ende
hängt keine Handlung, sie wird daher nicht verschoben. (2) Lebensgefahr, ‚schwere Gesundheitsschädigung‘, ‚besonders
berücksichtigungswürdig‘, ‚wichtige Gründe‘ und ‚erforderlich‘ sind Wertungen des Aufrufers. (3) Bei § 49 Abs 1 sind diagnostische
Unklarheit und ein operativer Eingriff Beispiele für Gründe; die Obduktion muss aber erforderlich sein.

## Geltungsbeginn

Siehe ‚Stichtage‘.

## Nicht modelliert

Die Führung und der Inhalt der Aufnahmebücher und Krankengeschichten (§ 21 Abs 1 bis 4), der Entlassungsbrief (§ 48 Abs 2 und 5),
die Übermittlung an die Landesregierung bei Auflassung (§ 21 Abs 5) und die Kosten der Kopien für Patienten selbst, die Niederschrift über die Obduktion (§ 49 Abs 3), § 88 im Übrigen (§§ 37, 47, 50, 54, 62 für private Anstalten), die Verschwiegenheit selbst (§ 20 Abs 1 bis 4) und die Ausbildungs- und
Ambulanzregeln (§§ 46 Abs 1 und 9, 50).

@nicht-modelliert 10000568/p20/abs1: Verschwiegenheitspflicht, allgemeine Pflicht ohne Frist; die Ausnahme nach Abs 2 ist eine Interessenabwägung.
@nicht-modelliert 10000568/p20/abs2: Ausnahme durch Gesetz oder überwiegende Interessen, Abwägung im Einzelfall.
@nicht-modelliert 10000568/p20/abs3: weitergehende Geheimhaltungspflichten anderer Vorschriften.
@nicht-modelliert 10000568/p20/abs4: wer über das Nichtbestehen der Verschwiegenheit entscheidet, Zuständigkeit.
@nicht-modelliert 10000568/p21/abs1: Inhalt der Aufnahmebücher und Krankengeschichten, Aufzählung der Eintragungen.
@nicht-modelliert 10000568/p21/abs2: wer die Aufzeichnungen führt, Zuständigkeit innerhalb der Anstalt.
@nicht-modelliert 10000568/p21/abs3: wer Niederschriften unterfertigt.
@nicht-modelliert 10000568/p21/abs4: Verbot, anvertraute Geheimnisse aufzunehmen.
@nicht-modelliert 10000568/p21/abs8: Mitteilungen an Gesundheitsbehörden.
@nicht-modelliert 10000568/p21/abs9: Vorbehalt zugunsten wissenschaftlicher Gutachten.
@nicht-modelliert 10000568/p21/abs10: Verarbeitung durch Auftragnehmer.
@nicht-modelliert 10000568/p46/abs1: Aufnahmeorgane und tagesklinische Aufnahme.
@nicht-modelliert 10000568/p46/abs3: Begriff der Anstaltsbedürftigkeit, ärztliche Feststellung; geht als Wertung in `voraussetzungen` ein.
@nicht-modelliert 10000568/p46/abs9: Zuordnung von Patienten dislozierter Betriebsformen.
@nicht-modelliert 10000568/p48/abs2: Entlassungsbrief, Inhalt und Empfänger.
@nicht-modelliert 10000568/p48/abs5: Abschlussdokumentation in der Ambulanz.
@nicht-modelliert 10000568/p49/abs3: Niederschrift über die Obduktion.
@nicht-modelliert 10000568/p88/abs2: sinngemäße Geltung des 6. Hauptstücks.
@nicht-modelliert 10000568/p88/abs3: Anzeige der Unterbrechung oder Auflassung privater Anstalten.
@nicht-modelliert 10000568/p88/abs4: Rechnung privater Anstalten.
-/

-- Modultabelle: §§ 20 Abs 5, 21, 46, 48, 49 Oö. KAG (Auskunft, Aufbewahrung, Einsicht, Aufnahme, Entlassung, Obduktion) | `unabweisbar_muss_aufgenommen`

namespace AustrianLawLean.OoeKAG.Patient

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Auskunft über den Aufenthalt (§ 20 Abs 5) -/

/-- Darf am `stichtag` Auskunft erteilt werden, ob und wo ein Patient im Haus ist? `untersagt`: Er hat die Auskunft ausdrücklich
untersagt. `anderePflicht`: Eine andere Bestimmung verpflichtet zur Auskunft; sie bleibt nach Satz 3 unberührt, die Untersagung
ändert daran nichts. `ja` heißt „kann erteilt werden“. Vor dem 1. September 2025 `offen`.
@key 10000568/p20/abs5 -/
def auskunftZulaessig (stichtag : Datum) (untersagt : Bool) (anderePflicht : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then .offen else if untersagt then anderePflicht else .ja

/-- Darf der Name außerhalb des Krankenzimmers angebracht werden? Nach einer Untersagung nicht; sonst regelt § 20 Abs 5 nichts.
@key 10000568/p20/abs5 -/
def namensschildVerboten (stichtag : Datum) (untersagt : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then .offen else if untersagt then .ja else .offen

theorem ooekag_auskunft_grenze :
    auskunftZulaessig ⟨2025, 9, 1⟩ true .nein = .nein ∧ auskunftZulaessig ⟨2025, 9, 1⟩ false .nein = .ja ∧
      auskunftZulaessig ⟨2025, 9, 1⟩ true .ja = .ja ∧ auskunftZulaessig ⟨2025, 9, 1⟩ true .offen = .offen ∧
      auskunftZulaessig ⟨2025, 8, 31⟩ false .nein = .offen ∧ namensschildVerboten ⟨2026, 1, 1⟩ true = .ja ∧
      namensschildVerboten ⟨2026, 1, 1⟩ false = .offen := by decide +kernel

/-! ## Aufbewahrung (§ 21 Abs 5) -/

/-- Art der Aufzeichnung. -/
inductive Aufzeichnung where
  /-- Vormerke nach § 21 Abs 1 Z 2, 3, 4 (Krankengeschichte, Operations- und Entnahmeniederschrift) bei stationärer Behandlung. -/
  | stationaer
  /-- Vormerke nach Z 2 und 3 bei ambulanter Untersuchung oder Behandlung. -/
  | ambulant
  /-- Hilfsmittel zur Befunderstellung: Röntgenbilder, Videoaufnahmen, Präparate, EEG, EKG. -/
  | befundhilfsmittel
  /-- Aufnahmebuch (Z 1): § 21 Abs 5 nennt dafür keine Frist. -/
  | aufnahmebuch
  deriving DecidableEq, Repr

/-- Mindestjahre der Aufbewahrung; `none` für das Aufnahmebuch.
@key 10000568/p21/abs5 -/
def mindestjahre : Aufzeichnung → Option Nat
  | .stationaer => some 30
  | .ambulant => some 10
  | .befundhilfsmittel => some 10
  | .aufnahmebuch => none

/-- Darf am `heute` vernichtet werden? `ja`, wenn die Mindestfrist ab `abschluss` abgelaufen ist und keine längere Aufbewahrung
angeordnet ist; eine Anordnung einer längeren Frist verlängert bis zu ihrem Ablauf (`angeordnetBis`, der letzte Tag der Frist). Beim
stationären Vormerk ist `offen`, ob eine Anordnung auch die 30 Jahre verlängert (der Vorbehalt steht im Satzteil über die zehn
Jahre). Vor dem 24. Dezember 2019 und beim Aufnahmebuch `offen`.
@key 10000568/p21/abs5 -/
def vernichtungZulaessig (a : Aufzeichnung) (abschluss heute : Datum) (angeordnetBis : Option Datum) : Wertung :=
  if Datum.lt heute ⟨2019, 12, 24⟩ then .offen
  else match mindestjahre a with
    | none => .offen
    | some j =>
      if !Datum.lt (Datum.plusJahre abschluss j) heute then .nein
      else match angeordnetBis with
        | none => .ja
        | some b => if Datum.lt b heute then .ja else if a = .stationaer then .offen else .nein

theorem ooekag_stationaer_grenze :
    vernichtungZulaessig .stationaer ⟨2000, 6, 30⟩ ⟨2030, 6, 30⟩ none = .nein ∧
      vernichtungZulaessig .stationaer ⟨2000, 6, 30⟩ ⟨2030, 7, 1⟩ none = .ja ∧
      vernichtungZulaessig .stationaer ⟨2000, 6, 30⟩ ⟨2030, 7, 1⟩ (some ⟨2040, 1, 1⟩) = .offen ∧
      vernichtungZulaessig .ambulant ⟨2014, 1, 7⟩ ⟨2025, 1, 7⟩ (some ⟨2040, 1, 1⟩) = .nein := by decide +kernel

theorem ambulant_und_bilder_grenze :
    vernichtungZulaessig .ambulant ⟨2020, 2, 29⟩ ⟨2030, 2, 28⟩ none = .nein ∧
      vernichtungZulaessig .ambulant ⟨2020, 2, 29⟩ ⟨2030, 3, 1⟩ none = .ja ∧
      vernichtungZulaessig .befundhilfsmittel ⟨2014, 3, 10⟩ ⟨2024, 3, 11⟩ none = .ja ∧
      vernichtungZulaessig .aufnahmebuch ⟨2000, 1, 7⟩ ⟨2090, 1, 7⟩ none = .offen ∧
      vernichtungZulaessig .stationaer ⟨1980, 1, 7⟩ ⟨2019, 12, 23⟩ none = .offen := by decide +kernel

/-! ## Kopien und Einsicht (§ 21 Abs 6 und 7) -/

/-- Wer Kopien verlangt. -/
inductive Empfaenger where
  /-- Gericht oder Verwaltungsbehörde (Z 1): `bedeutsam`: der Gesundheitszustand ist für eine Entscheidung im öffentlichen Interesse
  von Bedeutung; `ersuchenBegruendet`: es liegt ein Ersuchen vor, das das öffentliche Interesse begründet. -/
  | gerichtOderBehoerde (bedeutsam : Wertung) (ersuchenBegruendet : Bool)
  /-- Sozialversicherung, Fürsorge, Gesundheitsfonds, Patientenvertretung, Entschädigungsfonds (Z 2), soweit für ihre Aufgaben
  wesentlich, auf Ersuchen. -/
  | sozialtraeger (wesentlichFuerAufgaben : Wertung) (ersuchen : Bool)
  /-- einweisende oder behandelnde Ärzte, Zahnärzte oder Krankenanstalten (Z 3), auf Ersuchen. -/
  | behandelnde (ersuchen : Bool)
  /-- andere Versicherungsträger: schriftliche Zustimmung oder überwiegende Interessen. -/
  | andereVersicherung (schriftlichZugestimmt : Bool) (ueberwiegendesInteresse : Wertung)
  /-- alle anderen: § 21 Abs 6 nennt sie nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis für die Ausfolgung. -/
inductive Ausfolgung where
  | kostenlos
  | gegenKostenersatz
  /-- § 21 Abs 6 gibt kein Recht. -/
  | keinAnspruch
  /-- § 21 Abs 6 sagt dazu nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 6. Vor dem 24. Dezember 2019 `offen`.
@key 10000568/p21/abs6 -/
def kopien (stichtag : Datum) : Empfaenger → Ausfolgung := fun e =>
  if Datum.lt stichtag ⟨2019, 12, 24⟩ then .offen
  else match e with
    | .gerichtOderBehoerde w b =>
      if !b then .keinAnspruch else match w with | .ja => .kostenlos | .nein => .keinAnspruch | .offen => .offen
    | .sozialtraeger w b =>
      if !b then .keinAnspruch else match w with | .ja => .kostenlos | .nein => .keinAnspruch | .offen => .offen
    | .behandelnde b => if b then .kostenlos else .keinAnspruch
    | .andereVersicherung z w =>
      if z then .gegenKostenersatz
      else match w with | .ja => .gegenKostenersatz | .nein => .keinAnspruch | .offen => .offen
    | .sonstige => .nichtGeregelt

theorem kopien_zustimmung_genuegt (w : Wertung) :
    kopien ⟨2026, 1, 1⟩ (.andereVersicherung true w) = .gegenKostenersatz := by cases w <;> decide +kernel

theorem kopien_faelle :
    kopien ⟨2026, 1, 1⟩ (.gerichtOderBehoerde .ja true) = .kostenlos ∧
      kopien ⟨2026, 1, 1⟩ (.gerichtOderBehoerde .ja false) = .keinAnspruch ∧
      kopien ⟨2026, 1, 1⟩ (.gerichtOderBehoerde .nein true) = .keinAnspruch ∧
      kopien ⟨2026, 1, 1⟩ (.gerichtOderBehoerde .offen true) = .offen ∧
      kopien ⟨2026, 1, 1⟩ (.sozialtraeger .ja true) = .kostenlos ∧ kopien ⟨2026, 1, 1⟩ (.sozialtraeger .ja false) = .keinAnspruch ∧
      kopien ⟨2026, 1, 1⟩ (.sozialtraeger .nein true) = .keinAnspruch ∧
      kopien ⟨2026, 1, 1⟩ (.behandelnde true) = .kostenlos ∧ kopien ⟨2026, 1, 1⟩ (.behandelnde false) = .keinAnspruch ∧
      kopien ⟨2026, 1, 1⟩ (.andereVersicherung false .nein) = .keinAnspruch ∧
      kopien ⟨2026, 1, 1⟩ .sonstige = .nichtGeregelt ∧ kopien ⟨2019, 12, 23⟩ (.behandelnde true) = .offen := by decide +kernel

/-- Recht auf Einsicht (§ 21 Abs 7): Patient oder besonders Bevollmächtigter; ausgeschlossen, wenn wichtige medizinische oder
therapeutische Gründe dagegen sprechen und das zum Wohl des Patienten unvermeidlich ist (`gruende`, Wertung). Gesetzliche Vertreter
(Eltern, Erwachsenenvertretung) nennt Abs 7 nicht; ihr Recht aus dem allgemeinen Vertretungsrecht ist `offen`. Ebenso `offen` für Erben
und nahe Angehörige eines Verstorbenen (`nachTodNahestehend`; RS0009005, Interessenabwägung). Wer zugleich der Patient selbst und
Hinterbliebener sein soll, ist eine unmögliche Angabe (`offen`). Vor dem 24. Dezember 2019 `offen`.
@key 10000568/p21/abs7 -/
def einsicht (stichtag : Datum) (patient besondereVollmacht gesetzlicherVertreter nachTodNahestehend : Bool) (gruende : Wertung) :
    Wertung :=
  if Datum.lt stichtag ⟨2019, 12, 24⟩ || (patient && nachTodNahestehend) then .offen
  else if patient || besondereVollmacht then gruende.nicht
  else if gesetzlicherVertreter || nachTodNahestehend then .offen else .nein

/-- Solange der Patient lebt, hat eine Person ohne besondere Vollmacht, die nicht gesetzlich vertritt, kein Einsichtsrecht. -/
theorem einsicht_ohne_vollmacht (g : Wertung) : einsicht ⟨2026, 1, 1⟩ false false false false g = .nein := by
  cases g <;> decide +kernel

theorem ooekag_einsicht_faelle :
    einsicht ⟨2026, 1, 1⟩ true false false false .nein = .ja ∧ einsicht ⟨2026, 1, 1⟩ false true false false .nein = .ja ∧
      einsicht ⟨2026, 1, 1⟩ true false false false .ja = .nein ∧ einsicht ⟨2026, 1, 1⟩ true false false false .offen = .offen ∧
      einsicht ⟨2026, 1, 1⟩ false false true false .nein = .offen ∧ einsicht ⟨2026, 1, 1⟩ false false false true .nein = .offen ∧
      einsicht ⟨2026, 1, 1⟩ true false false true .nein = .offen ∧ einsicht ⟨2019, 12, 23⟩ true false false false .nein = .offen := by
  decide +kernel

/-! ## Aufnahme (§ 46) -/

/-- Zustand und Umstände, die unabweisbar machen. -/
structure Zustand where
  /-- Lebensgefahr oder sonst nicht vermeidbare schwere Gesundheitsschädigung, sofortige Behandlung nötig. -/
  gefahr : Wertung
  /-- die Entbindung steht unmittelbar bevor. -/
  entbindungBevor : Bool
  /-- auf Grund besonderer Vorschriften von einer Behörde eingewiesen. -/
  eingewiesen : Bool
  deriving DecidableEq, Repr

/-- § 46 Abs 4. @key 10000568/p46/abs4 -/
def unabweisbar (z : Zustand) : Wertung :=
  (Wertung.ofBool (z.entbindungBevor || z.eingewiesen)).oder z.gefahr

theorem einweisung_unabweisbar (z : Zustand) (h : z.eingewiesen = true ∨ z.entbindungBevor = true) : unabweisbar z = .ja := by
  obtain ⟨g, e, w⟩ := z
  cases g <;> cases e <;> cases w <;> simp_all [unabweisbar, Wertung.ofBool, Wertung.oder]

/-- Die Aufnahmepflicht. -/
inductive Aufnahme where
  | muss
  /-- keine Pflicht aus § 46 Abs 2 Satz 3 oder Abs 8 festgestellt; ein Verbot sagt das Gesetz nicht. -/
  | keinePflichtNachDiesenSaetzen
  | offen
  deriving DecidableEq, Repr

/-- § 46 Abs 2 Satz 3 und Abs 8: unabweisbare Kranke immer; in Fondskrankenanstalten auch Personen mit Leistungsanspruch aus der
Sozialversicherung, wenn die Voraussetzungen nach Abs 1 bis 7 gegeben sind (`voraussetzungen`, Wertung). `ablehnungNach63`: darf die
Aufnahme nach § 63 Abs 1 (kein Wohnsitz im Bundesgebiet und nichts erlegt) oder Abs 1a (Versorgungsauftrag) abgelehnt oder ist sie auf
unabweisbare Fälle beschränkt? Steht das nicht fest verneint, ist das Ergebnis `offen`. Vor dem 1. August 2012 `offen`.
@key 10000568/p46/abs2
@key 10000568/p46/abs8 -/
def aufnahmepflicht (stichtag : Datum) (z : Zustand) (fonds svAnspruch : Bool) (voraussetzungen ablehnungNach63 : Wertung) :
    Aufnahme :=
  if Datum.lt stichtag ⟨2012, 8, 1⟩ then .offen
  else match unabweisbar z with
    | .ja => .muss
    | u =>
      if fonds && svAnspruch then
        match voraussetzungen with
        | .ja => if ablehnungNach63 = .nein then .muss else .offen
        | .nein => if u = .nein then .keinePflichtNachDiesenSaetzen else .offen
        | .offen => .offen
      else if u = .nein then .keinePflichtNachDiesenSaetzen else .offen

theorem unabweisbar_muss_aufgenommen (z : Zustand) (h : unabweisbar z = .ja) (f s : Bool) (v a : Wertung) :
    aufnahmepflicht ⟨2026, 1, 1⟩ z f s v a = .muss := by
  have hd : Datum.lt ⟨2026, 1, 1⟩ ⟨2012, 8, 1⟩ = false := by decide
  simp [aufnahmepflicht, hd, h]

theorem aufnahme_faelle :
    aufnahmepflicht ⟨2026, 1, 1⟩ ⟨.nein, true, false⟩ false false .offen .nein = .muss ∧
      aufnahmepflicht ⟨2026, 1, 1⟩ ⟨.nein, false, false⟩ true true .ja .nein = .muss ∧
      aufnahmepflicht ⟨2026, 1, 1⟩ ⟨.nein, false, false⟩ true true .ja .ja = .offen ∧
      aufnahmepflicht ⟨2026, 1, 1⟩ ⟨.nein, false, false⟩ false true .ja .nein = .keinePflichtNachDiesenSaetzen ∧
      aufnahmepflicht ⟨2026, 1, 1⟩ ⟨.nein, false, false⟩ true true .nein .nein = .keinePflichtNachDiesenSaetzen ∧
      aufnahmepflicht ⟨2026, 1, 1⟩ ⟨.offen, false, false⟩ false false .nein .nein = .offen ∧
      aufnahmepflicht ⟨2012, 7, 31⟩ ⟨.ja, false, false⟩ true true .ja .nein = .offen := by decide +kernel

/-- Wie der Kranke zur Sonderklasse steht. -/
inductive Sonderklasse where
  /-- er liegt (noch) nicht in der Sonderklasse. -/
  | nichtDort
  /-- er wurde wegen Platzmangels ohne Mehrkosten in die Sonderklasse aufgenommen. -/
  | wegenPlatzmangel
  /-- er liegt auf eigenen Wunsch gegen Entgelt in der Sonderklasse. -/
  | aufEigenenWunsch
  deriving DecidableEq, Repr

/-- § 46 Abs 5: Ist der unabweisbare Kranke wegen Platzmangels ohne Mehrkosten in der Sonderklasse aufzunehmen oder dort zu behalten?
„so lange …, bis der Platzmangel … behoben ist und der Zustand des Kranken die Verlegung zuläßt“: Wer wegen Platzmangels dort liegt,
bleibt, solange die Verlegung nicht zulässig ist, auch wenn wieder ein Bett frei ist. Steht die Unabweisbarkeit nicht fest, sagt Abs 5
nichts (`offen`); ebenso für den, der die Sonderklasse selbst gewählt hat. Vor dem 1. August 2012 `offen`. @key 10000568/p46/abs5 -/
def sonderklasseOhneMehrkosten (stichtag : Datum) (z : Zustand) (platzInAllgemeiner : Bool) (lage : Sonderklasse)
    (verlegungZulaessig : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2012, 8, 1⟩ || unabweisbar z != .ja then .offen
  else match lage with
    | .aufEigenenWunsch => .offen
    | .nichtDort => Wertung.ofBool (!platzInAllgemeiner)
    | .wegenPlatzmangel => if platzInAllgemeiner then verlegungZulaessig.nicht else .ja

/-- Je ein Fall pro Zweig. -/
theorem sonderklasse_faelle :
    sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.ja, false, false⟩ false .nichtDort .offen = .ja ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.ja, false, false⟩ true .nichtDort .nein = .nein ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.ja, false, false⟩ false .wegenPlatzmangel .ja = .ja ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.ja, false, false⟩ true .wegenPlatzmangel .nein = .ja ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.ja, false, false⟩ true .wegenPlatzmangel .ja = .nein ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.ja, false, false⟩ true .wegenPlatzmangel .offen = .offen ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.ja, false, false⟩ false .aufEigenenWunsch .nein = .offen ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.nein, false, false⟩ true .nichtDort .offen = .offen ∧
      sonderklasseOhneMehrkosten ⟨2026, 1, 1⟩ ⟨.offen, false, false⟩ true .wegenPlatzmangel .ja = .offen ∧
      sonderklasseOhneMehrkosten ⟨2012, 7, 31⟩ ⟨.ja, false, false⟩ false .nichtDort .nein = .offen := by decide +kernel

/-- Aufnahme einer nicht anstaltsbedürftigen Begleitperson. -/
inductive Begleitung where
  | muss
  | zulaessig
  | nichtZulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 46 Abs 6 und 7. `gemeinsamNoetig`: Säugling und Mutter (Begleitperson) können nur gemeinsam aufgenommen werden.
@key 10000568/p46/abs6
@key 10000568/p46/abs7 -/
def begleitperson (stichtag : Datum) (gemeinsamNoetig : Bool) (beruecksichtigungswuerdig : Wertung)
    (aerztlicherLeiterStimmtZu unterbringungMoeglich : Bool) : Begleitung :=
  if Datum.lt stichtag ⟨2012, 8, 1⟩ then .offen
  else if gemeinsamNoetig then .muss
  else if !(aerztlicherLeiterStimmtZu && unterbringungMoeglich) then .nichtZulaessig
  else match beruecksichtigungswuerdig with
    | .ja => .zulaessig
    | .nein => .nichtZulaessig
    | .offen => .offen

theorem ooekag_begleitung_faelle :
    begleitperson ⟨2026, 1, 1⟩ true .nein false false = .muss ∧
      begleitperson ⟨2026, 1, 1⟩ false .ja true true = .zulaessig ∧
      begleitperson ⟨2026, 1, 1⟩ false .ja false true = .nichtZulaessig ∧
      begleitperson ⟨2026, 1, 1⟩ false .ja true false = .nichtZulaessig ∧
      begleitperson ⟨2026, 1, 1⟩ false .nein true true = .nichtZulaessig ∧
      begleitperson ⟨2026, 1, 1⟩ false .offen true true = .offen := by decide +kernel

/-! ## Entlassung (§ 48) -/

/-- Muss der Patient entlassen werden? `beduerftig`: Wertung aus der anstaltsärztlichen Untersuchung. Für Anstaltsbedürftige nennt
Abs 1 die Überstellung; andere Gründe (etwa disziplinäre nach der Anstaltsordnung, § 10 Abs 3 Z 1) sind `offen`.
@key 10000568/p48/abs1 -/
def zuEntlassen (stichtag : Datum) (beduerftig : Wertung) (ueberstellungNoetigUndSicher : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then .offen
  else match beduerftig with
    | .nein => .ja
    | .ja => if ueberstellungNoetigUndSicher then .ja else .offen
    | .offen => if ueberstellungNoetigUndSicher then .ja else .offen

theorem ooekag_entlassung_faelle :
    zuEntlassen ⟨2026, 1, 1⟩ .nein false = .ja ∧ zuEntlassen ⟨2026, 1, 1⟩ .ja true = .ja ∧
      zuEntlassen ⟨2026, 1, 1⟩ .ja false = .offen ∧ zuEntlassen ⟨2019, 12, 31⟩ .nein true = .offen := by decide +kernel

/-- Vorzeitige Entlassung auf Wunsch (§ 48 Abs 4). -/
inductive Vorzeitig where
  /-- mit Belehrung über die Folgen und Niederschrift. -/
  | mitBelehrungUndNiederschrift
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 48 Abs 4. @key 10000568/p48/abs4 -/
def vorzeitigeEntlassung (stichtag : Datum) (eingewiesen : Bool) : Vorzeitig :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then .offen
  else if eingewiesen then .unzulaessig else .mitBelehrungUndNiederschrift

theorem eingewiesen_kein_vorzeitig :
    vorzeitigeEntlassung ⟨2026, 1, 1⟩ true = .unzulaessig ∧
      vorzeitigeEntlassung ⟨2026, 1, 1⟩ false = .mitBelehrungUndNiederschrift := by decide +kernel

/-- § 48 Abs 3: Ist vor der Entlassung der Sozialhilfeträger zu verständigen? @key 10000568/p48/abs3 -/
def sozialhilfeVerstaendigen (stichtag : Datum) (kannSichSelbstUeberlassenWerden uebernahmeFeststeht : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then .offen
  else Wertung.ofBool (!kannSichSelbstUeberlassenWerden && !uebernahmeFeststeht)

theorem sozialhilfe_faelle :
    sozialhilfeVerstaendigen ⟨2026, 1, 1⟩ false false = .ja ∧ sozialhilfeVerstaendigen ⟨2026, 1, 1⟩ false true = .nein ∧
      sozialhilfeVerstaendigen ⟨2026, 1, 1⟩ true false = .nein := by decide +kernel

/-! ## Obduktion (§ 49) -/

/-- Ergebnis für die Obduktion. -/
inductive Obduktion where
  | muss
  | darf
  | nichtZulaessig
  | offen
  deriving DecidableEq, Repr

/-- Die Umstände. `interesse`: eine Obduktion ist zur Wahrung öffentlicher oder wissenschaftlicher Interessen erforderlich (Wertung);
diagnostische Unklarheit und ein vorgenommener operativer Eingriff sind Beispiele für solche Gründe (‚insbesondere wegen‘) und gehen in
diese Wertung ein. -/
structure Todesfall where
  angeordnet : Bool
  interesse : Wertung
  zuLebzeitenZugestimmt : Bool
  angehoerigeZugestimmt : Bool
  deriving DecidableEq, Repr

/-- § 49 Abs 1 und 2. @key 10000568/p49/abs1
@key 10000568/p49/abs2 -/
def obduktion (stichtag : Datum) (t : Todesfall) : Obduktion :=
  if Datum.lt stichtag ⟨2011, 8, 5⟩ then .offen
  else if t.angeordnet then .muss
  else match t.interesse with
    | .ja => .muss
    | .offen => .offen
    | .nein => if t.zuLebzeitenZugestimmt || t.angehoerigeZugestimmt then .darf else .nichtZulaessig

theorem obduktion_faelle :
    obduktion ⟨2026, 1, 1⟩ ⟨true, .nein, false, false⟩ = .muss ∧ obduktion ⟨2026, 1, 1⟩ ⟨false, .ja, false, false⟩ = .muss ∧
      obduktion ⟨2026, 1, 1⟩ ⟨false, .nein, false, false⟩ = .nichtZulaessig ∧
      obduktion ⟨2026, 1, 1⟩ ⟨false, .nein, true, false⟩ = .darf ∧ obduktion ⟨2026, 1, 1⟩ ⟨false, .nein, false, true⟩ = .darf ∧
      obduktion ⟨2026, 1, 1⟩ ⟨false, .offen, false, false⟩ = .offen ∧
      obduktion ⟨2011, 8, 4⟩ ⟨true, .nein, false, false⟩ = .offen := by decide +kernel

/-- Ohne Anordnung und ohne erforderliches Interesse entscheidet allein die Zustimmung. -/
theorem obduktion_ohne_grund (z a : Bool) :
    obduktion ⟨2026, 1, 1⟩ ⟨false, .nein, z, a⟩ = if z || a then .darf else .nichtZulaessig := by
  cases z <;> cases a <;> decide +kernel

/-! ## Private Krankenanstalten (§ 88 Abs 1) -/

/-- Entlassung aus einer privaten Anstalt: § 48 Abs 1 erster Satz (‚nicht mehr bedürfen‘) gilt nicht; der zweite Satz ordnet die
Entlassung Anstaltsbedürftiger bei notwendiger und gesicherter Überstellung an. Für alle anderen Fälle `offen`. Vor dem 1. Jänner 2020
`offen`. @key 10000568/p88/abs1 -/
def entlassungPrivat (stichtag : Datum) (beduerftig : Wertung) (ueberstellungNoetigUndSicher : Bool) : Wertung :=
  if Datum.lt stichtag ⟨2020, 1, 1⟩ then .offen
  else if ueberstellungNoetigUndSicher && decide (beduerftig = .ja) then .ja else .offen

/-- Obduktion in einer privaten Anstalt: § 49 gilt „mit der Maßgabe“, dass Obduktionen durchzuführen sind, wenn sie wegen
diagnostischer Unklarheit oder eines operativen Eingriffs erforderlich sind (`erforderlich`, Wertung). Ob die Maßgabe die übrigen
Gründe des § 49 Abs 1 (andere öffentliche oder wissenschaftliche Interessen) ersetzt oder nur ergänzt, sagt der Text nicht: Ohne
Anordnung und ohne einen dieser zwei Gründe ist eine Obduktion mit Zustimmung jedenfalls erlaubt (§ 49 Abs 2, `darf`), ohne
Zustimmung `offen`. Eine Anordnung zählt als Grund (**Lesart**: § 49 Abs 1 gilt insoweit). Vor dem 24. Dezember 2019 `offen`.
@key 10000568/p88/abs1 -/
def obduktionPrivat (stichtag : Datum) (angeordnet : Bool) (erforderlich : Wertung)
    (zuLebzeitenZugestimmt angehoerigeZugestimmt : Bool) : Obduktion :=
  if Datum.lt stichtag ⟨2019, 12, 24⟩ then .offen
  else if angeordnet then .muss
  else match erforderlich with
    | .ja => .muss
    | .offen => .offen
    | .nein => if zuLebzeitenZugestimmt || angehoerigeZugestimmt then .darf else .offen

theorem ooekag_privat_faelle :
    entlassungPrivat ⟨2026, 1, 1⟩ .ja true = .ja ∧ entlassungPrivat ⟨2026, 1, 1⟩ .ja false = .offen ∧
      entlassungPrivat ⟨2026, 1, 1⟩ .nein true = .offen ∧ entlassungPrivat ⟨2019, 12, 31⟩ .ja true = .offen ∧
      obduktionPrivat ⟨2026, 1, 1⟩ false .ja false false = .muss ∧ obduktionPrivat ⟨2026, 1, 1⟩ true .nein false false = .muss ∧
      obduktionPrivat ⟨2026, 1, 1⟩ false .offen true true = .offen ∧
      obduktionPrivat ⟨2026, 1, 1⟩ false .nein false false = .offen ∧
      obduktionPrivat ⟨2026, 1, 1⟩ false .nein false true = .darf ∧ obduktionPrivat ⟨2026, 1, 1⟩ false .nein true false = .darf ∧
      obduktionPrivat ⟨2019, 12, 23⟩ true .ja true true = .offen := by decide +kernel

end AustrianLawLean.OoeKAG.Patient
