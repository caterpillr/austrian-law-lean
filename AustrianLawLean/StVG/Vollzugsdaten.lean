import AustrianLawLean.StVG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafvollzug: Datenverarbeitung, Zugriffsschranken und Löschung (§§ 15a bis 15d, 19 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 15a (`NOR40281192`), davor `NOR40203091`, § 15b (`NOR40281193`), davor `NOR40203092`,
§ 15c (`NOR40281194`), davor `NOR40203093`, § 15d (`NOR40281249`), neu seit 1. November 2026, und § 19 (`NOR12028179`). §§ 15a bis 15c gelten in dieser Fassung seit 1. November 2026; die früheren
Fassungen waren enger (Kreis der Dritten in § 15a Abs 2 Z 1 und 2, kein § 15b Abs 4a, § 15c Abs 5 ohne Z 5). Regeln, die es davor noch nicht gab (§ 15b Abs 4a, § 15d, die Frist für die Kontaktpersonen im Hausarrest
nach § 15c Abs 5), geben vorher keine Antwort; die übrigen Löschfristen nach § 15c Abs 5 galten ab dem gelesenen Stand (25. Mai 2018) schon gleich.

Zitate:
* **§ 15a StVG:**
  * § 15a Abs 1 Satz 1: „Die Vollzugsverwaltung kann sich für Zwecke des Strafvollzuges der automationsunterstützten Datenverarbeitung bedienen.“
  * § 15a Abs 1 Satz 2: „Für diese Zwecke dürfen die zuständigen Stellen auch personenbezogene, einschließlich der in § 39 Datenschutzgesetz – DSG, BGBl. I Nr. 165/1999, genannten Daten über Insassen der Justizanstalten automationsunterstützt verarbeiten, soweit sich diese Daten auf strafbare Handlungen der Insassen oder auf ihre vollzugsrelevanten Lebensumstände in und außerhalb der Justizanstalt beziehen, die Verarbeitung dieser Daten in den Fällen des § 38 DSG erforderlich, in den Fällen des § 39 DSG unbedingt erforderlich und in beiden Fällen verhältnismäßig ist und wirksame Maßnahmen zum Schutz der Rechte und Freiheiten der betroffenen Personen getroffen werden.“
  * § 15a Abs 2 Satz 1: „Die Vollzugsverwaltung darf für Zwecke des Strafvollzuges (§ 20) auch personenbezogene Daten (§§ 38, 39 DSG)“
  * § 15a Abs 2 Z 1: „von Personen, die im Rahmen der Seelsorge (§ 85) oder des Verkehrs mit der Außenwelt (§§ 86 bis 100, 126 und 147) mit Insassen verkehren oder die Anstalt nach § 101 Abs. 2 betreten, an die in den Fällen des § 54 Abs. 2 und des § 54a Leistungen erbracht werden sollen oder die zur medizinischen Behandlung eines Strafgefangenen beigezogen werden (§ 70),“
  * § 15a Abs 2 Z 2: „von Personen, die mit der Vollzugsverwaltung in vollzugs- (§ 20a, § 46, § 126 Abs. 3) oder privatwirtschaftlichem Kontakt stehen,“
  * § 15a Abs 2 Z 3: „von Opfern, insbesondere zur Gewährleistung der Verständigungspflicht nach § 149 Abs. 5,“
  * § 15a Abs 2 Z 4: „von Personen, die im begründeten Verdacht stehen, eine Verwaltungsübertretung nach § 180a oder eine strafbare Handlung nach § 300 StGB begangen zu haben, sowie“
  * § 15a Abs 2 Z 5: „von Personen, mit denen der Strafgefangene im Rahmen des elektronisch überwachten Hausarrests in Kontakt tritt,“
  * § 15a Abs 2 Schlussteil: „automationsunterstützt verarbeiten, soweit dies in den Fällen des § 38 DSG erforderlich, in den Fällen des § 39 DSG unbedingt erforderlich und in beiden Fällen verhältnismäßig ist und wirksame Maßnahmen zum Schutz der Rechte und Freiheiten der betroffenen Personen getroffen werden.“
  * § 15a Abs 3 Satz 1: „Das Bundesministerium für Justiz (§ 13) und die Vollzugsbehörden erster Instanz (§ 11) sind gemeinsame Verantwortliche (§ 47 DSG).“
  * § 15a Abs 3 Satz 2: „Die Pflichten des Verantwortlichen nach den §§ 46, 52 und 54 DSG werden für die zentralen, vom Bundesministerium für Justiz vorgegeben Datenanwendungen von diesem, für andere im Verzeichnis der Verarbeitungstätigkeiten der Vollzugsbehörde erster Instanz aufgenommene Datenverarbeitungen von den Vollzugsbehörden erster Instanz wahrgenommen.“
  * § 15a Abs 3 Satz 3: „Das Verzeichnis der Verarbeitungstätigkeiten (§ 49 DSG) wird für die zentralen Datenanwendungen vom Bundesministerium für Justiz und im Übrigen bei den Vollzugsbehörden erster Instanz geführt.“
  * § 15a Abs 3 Satz 4: „Die Wahrnehmung der Rechte nach den §§ 42 bis 45 DSG der betroffenen Personen gemäß Abs. 1 und 2 obliegt den Vollzugsbehörden erster Instanz für die in ihrem Verzeichnis der Verarbeitungstätigkeiten aufgenommenen Datenverarbeitungen.“
  * § 15a Abs 4: „Die Vollzugsverwaltung kann nach Maßgabe des § 48 DSG zur Datenverarbeitung einen Auftragsverarbeiter (§ 36 Abs. 9 Z 9 DSG) heranziehen, soweit dies der Einfachheit, Zweckmäßigkeit und Kostenersparnis dient.“
  * § 15a Abs 5: „Die Übermittlung von Daten im Sinne der Abs. 1 und 2 durch den Auftragsverarbeiter an andere Rechtsträger ist nur auf Grund einer Weisung eines Verantwortlichen (§ 48 Abs. 6 DSG) zulässig.“
* **§ 15b StVG:**
  * § 15b Abs 1 Satz 1: „Die Übermittlung von Daten gemäß § 15a Abs. 1 und 2 zwischen Vollzugsbehörden untereinander sowie zwischen Vollzugsbehörden und Gerichten, Staatsanwaltschaften, Sicherheitsbehörden und Einrichtungen der Bewährungshilfe sowie anderen Stellen, mit denen die Vollzugsbehörden kraft Gesetzes oder kraft Vereinbarung Daten auszutauschen haben, hat nach Maßgabe der technischen Möglichkeiten und unter Bedachtnahme auf die wirtschaftliche Vertretbarkeit automationsunterstützt und elektronisch im Wege des elektronischen Rechtsverkehrs gemäß §§ 89a bis 89d Gerichtsorganisationsgesetz – GOG, RGBl. Nr. 217/1896, zu erfolgen.“
  * § 15b Abs 1 Satz 2: „Vor jeder Übermittlung personenbezogener Daten ist deren Richtigkeit, Vollständigkeit, Aktualität und Zuverlässigkeit soweit als möglich zu überprüfen.“
  * § 15b Abs 2: „Die in Abs. 1 genannten Stellen sind ermächtigt, personenbezogene Daten, die sie rechtmäßig verarbeitet haben, auch für einen anderen in § 36 Abs. 1 DSG angeführten Verwendungszweck zu verarbeiten, sofern die Voraussetzungen der §§ 38 und 39 DSG erfüllt sind.“
  * § 15b Abs 3: „Wird eine Person, die polizeilich angehalten wird, einer Justizanstalt überstellt (eingeliefert), dann hat die Sicherheitsbehörde alle personenbezogene Daten nach Maßgabe des Abs. 1 an die Justizanstalt zu übermitteln, die dort zum Vollzug benötigt werden.“
  * § 15b Abs 4: „Wird eine Person, die von einer Justizanstalt angehalten wird, an eine Sicherheitsbehörde übergeben, dann hat die Justizanstalt alle personenbezogene Daten nach Maßgabe des Abs. 1 an die Sicherheitsbehörde zu übermitteln, die dort zum Vollzug benötigt werden.“
  * § 15b Abs 4a Satz 1: „Ist ein Verurteilter oder Strafgefangener flüchtig, hat der Anstaltsleiter alle relevanten Informationen und personenbezogene Daten nach Maßgabe des Abs. 1 an die Sicherheitsbehörde zu übermitteln, die dort für die Aufenthaltsermittlung benötigt werden.“
  * § 15b Abs 4a Satz 2: „Die Sicherheitsbehörden dürfen personenbezogene Daten für den Zweck der Ermittlung des Aufenthalts der genannten Personen automationsunterstützt verarbeiten.“
  * § 15b Abs 4a Satz 3: „§ 58 Abs. 1 Z 1 Sicherheitspolizeigesetz, BGBl. Nr. 566/1991, in der jeweils geltenden Fassung, gilt sinngemäß für sämtliche von ihnen zu diesem Zweck verarbeiteten Daten.“
  * § 15b Abs 5: „Die Vollzugsbehörden dürfen Daten gemäß § 15a Abs. 1 und 2 nach Maßgabe des Abs. 1 sowie unter sinngemäßer Anwendung des § 77 Abs. 2 StPO auch für im öffentlichen Interesse liegende Archivzwecke, wissenschaftliche oder historische Forschungszwecke oder statistische Zwecke übermitteln.“
* **§ 15c StVG:**
  * § 15c Abs 1 Satz 1: „Auf Daten von ehemaligen Strafgefangenen – mit Ausnahme der in Abs. 3 angeführten Daten – ist nach Ablauf von zehn Jahren ab dem Zeitpunkt, zu dem die letzte Haft oder Unterbringung beendet wurde, der Zugriff nur durch den Bundesminister für Justiz, den Anstaltsleiter oder durch von diesen dazu bestimmte Bedienstete zulässig (eingeschränkter Datenzugriff).“
  * § 15c Abs 1 Satz 2: „Solche Abfragen sind besonders zu protokollieren.“
  * § 15c Abs 1 Satz 3: „Die Protokolldatei über diese Datenzugriffe ist dem Bundesministerium für Justiz vierteljährlich vorzulegen und mindestens ein Jahr zu speichern.“
  * § 15c Abs 2: „Die Daten unterliegen nicht dem eingeschränkten Datenzugriff, sobald die betreffende Person neuerlich in einer Justizanstalt angehalten wird.“
  * § 15c Abs 3 Satz 1: „Nicht dem eingeschränkten Datenzugriff unterliegen:“
  * § 15c Abs 3 Z 1: „Name, Vorname,“
  * § 15c Abs 3 Z 2: „Geburtsdatum, Geburtsort,“
  * § 15c Abs 3 Z 3: „Vornamen der Eltern und Alias-Namen sowie weitere Daten, wenn sie zur eindeutigen Identifizierung bei der Aufnahme dienen.“
  * § 15c Abs 4: „Sämtliche Daten sind jedenfalls 80 Jahre nach dem Zeitpunkt, zu dem die letzte Haft oder Unterbringung beendet wurde, zu löschen.“
  * § 15c Abs 5: „In den Fällen des § 15a Abs. 2 Z 1 bis 3 und 5 sind die Daten der betroffenen Personen, die keine Insassen sind, drei Jahre, mit Zustimmung der Betroffenen fünf Jahre nach dem letzten Kontakt zur Vollzugsbehörde von Amts wegen oder auf Antrag zu löschen, in den Fällen des § 15a Abs. 2 Z 4 zehn Jahre nach dem letzten Kontakt zur Vollzugsbehörde.“
* **§ 15d StVG:**
  * § 15d Abs 1 Satz 1: „Soweit dies zur Erfüllung der Vollzugsaufgaben oder zur Durchführung eines Verfahrens vor der Vollzugsbehörde erforderlich ist und Vollzugsbehörden zur Verarbeitung dieser Daten ermächtigt sind, sind diese berechtigt, die Behörden des Bundes, der Länder und der Gemeinden, die Geschäftsstellen des Arbeitsmarktservice, die Träger der Sozialversicherung, die Träger öffentlicher Krankenanstalten, die Betreuungstellen (§ 90b Abs. 6) sowie Nachbetreuungseinrichtungen (§ 179a Abs. 1), die rechtmäßig personenbezogene Daten von Insassen verarbeiten, um die Übermittlung dieser Daten zu ersuchen.“
  * § 15d Abs 1 Satz 2: „Die erwähnten Behörden und Einrichtungen sind ermächtigt, den Vollzugsbehörden diese Daten zu den genannten Zwecken zu übermitteln.“
  * § 15d Abs 1 Satz 3: „Bei der Übermittlung personenbezogener Daten durch Betreuungsstellen und Nachbetreuungseinrichtungen ist dem besonderen Vertrauensverhältnis zur betroffenen Person Rechnung zu tragen.“
  * § 15d Abs 1 Satz 4: „Informationen dürfen von diesen Einrichtungen nur übermittelt werden, soweit dies zur Aufrechterhaltung der Sicherheit und Ordnung im Vollzug oder zur Abwehr von Gefahren für Personen erforderlich ist.“
  * § 15d Abs 1 Satz 5: „Die Übermittlung hat sich auf das unbedingt erforderliche Ausmaß zu beschränken.“
  * § 15d Abs 2 Satz 1: „Ein Ersuchen nach Abs. 1 hat alle erforderlichen Angaben, einschließlich des Zwecks der Datenverarbeitung, zu enthalten und ist, sofern keine ernste Gefahr für Leben, Gesundheit, körperliche Unversehrtheit einer Person oder ernste Gefahr für Freiheit Dritter (Gefahr im Verzug) vorliegt, zu begründen.“
  * § 15d Abs 2 Satz 2: „Dem Ersuchen ist ehestmöglich zu entsprechen oder es sind entgegenstehende Hindernisse unverzüglich bekannt zu geben.“
  * § 15d Abs 2 Satz 3: „Eine Verweigerung der Auskunft ist nur zulässig, soweit andere öffentliche Interessen überwiegen oder eine über die in § 46 Abs. 1 Beamten-Dienstrechtsgesetz 1979 – BDG 1979, BGBl. Nr. 333/1979, in der jeweils geltenden Fassung, genannten Gründe hinausgehende sonstige gesetzliche Pflicht zur Geheimhaltung besteht.“
  * § 15d Abs 3: „Zu den in Abs. 1 genannten Zwecken dürfen Vollzugsbehörden auch Gesundheitsdaten im Sinne des § 36 Abs. 2 Z 14 DSG nach Maßgabe des § 39 DSG verarbeiten, soweit diese für die Untersuchung oder die Krankenbehandlung von Insassen unbedingt erforderlich sind.“
* **§ 19 StVG:**
  * § 19 Abs 1: „In jeder Anstalt zum Vollzug von Freiheitsstrafen ist ein Verzeichnis aller Strafgefangenen zu führen.“
  * § 19 Abs 2: „Alle denselben Strafgefangenen betreffenden Geschäftsstücke sind als Personalakt dieses Strafgefangenen zu vereinigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `StVG §15a` bis `§15d` und `§19`, keine Treffer. Die Datenschutz-Entscheidungen zum DSG sind nicht abgefragt.

## Spannungen


**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Verhältnis zum DSG.** §§ 15a bis 15d sind eine Ermächtigung im Sinne der §§ 38 und 39 DSG; ein `.nein` heißt nur, dass diese Ermächtigung den Fall nicht erfasst, nicht, dass jede Verarbeitung unzulässig ist.

## Befunde

* **Eingeschränkter Zugriff erst nach Ablauf der zehn Jahre und nicht für Stammdaten (`stvgEingeschraenkterZugriffNachZehnJahren`).**
* **Drei Jahre, mit Zustimmung fünf, zehn für Verdächtige (`stvgLoeschfristenDritter`).**

**Annahme:** Ein Zehnjahres- und ein Achtzigjahreszeitraum werden nach Kalenderjahren gezählt; „nach Ablauf“ beginnt am Folgetag.

## Nicht modelliert

* Die technische Abwicklung (elektronischer Rechtsverkehr, Prüfung der Richtigkeit), die Sicherheitspolizei-Verweisung und die Aktenführung nach § 19.
* Die früheren Fassungen der §§ 15a bis 15c, außer soweit sie mit der heutigen übereinstimmen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15a bis 15d, 19 StVG (Datenverarbeitung, Verantwortliche, Übermittlung, eingeschränkter Zugriff, Löschfristen) | `stvgEingeschraenkterZugriffNachZehnJahren`, `stvgLoeschfristenDritter`

namespace AustrianLawLean.StVG.Vollzugsdaten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Geltung

/-! ## § 15a: Verarbeitung -/

/-- Voraussetzungen der Verarbeitung: bei besonderen Daten (§ 39 DSG) unbedingt erforderlich, sonst erforderlich, jeweils verhältnismäßig und mit wirksamen Schutzmaßnahmen. -/
structure Voraussetzungen where
  /-- Die Verarbeitung geschieht „für Zwecke des Strafvollzuges“. -/
  zweckStrafvollzug : Wertung
  /-- Erforderlich (Fall des § 38 DSG). -/
  erforderlich : Wertung
  /-- Unbedingt erforderlich (Fall des § 39 DSG). -/
  unbedingtErforderlich : Wertung
  /-- Verhältnismäßig. -/
  verhaeltnismaessig : Wertung
  /-- Wirksame Schutzmaßnahmen. -/
  schutzmassnahmen : Wertung

/-- Zweck des Strafvollzuges, Erforderlichkeit (je nach Datenart), Verhältnismäßigkeit und Schutz. -/
def datenVoraussetzungen (besondereDaten : Bool) (v : Voraussetzungen) : Wertung :=
  Wertung.und v.zweckStrafvollzug
    (Wertung.und (if besondereDaten then v.unbedingtErforderlich else v.erforderlich)
      (Wertung.und v.verhaeltnismaessig v.schutzmassnahmen))

/-- Verarbeitung von Daten über Insassen: Bezug auf strafbare Handlungen oder vollzugsrelevante Lebensumstände.
@key p15a/abs1/satz2
@nicht-modelliert p15a/abs1/satz1: Ermächtigung zur automationsunterstützten Verarbeitung ohne Bedingung -/
def insassendatenErlaubt (bezugStraftatOderLebensumstaende : Wertung) (besondereDaten : Bool) (v : Voraussetzungen) : Wertung :=
  Wertung.und bezugStraftatOderLebensumstaende (datenVoraussetzungen besondereDaten v)

/-- Personen, die keine Insassen sind. -/
inductive Personengruppe where
  /-- Seelsorge, Außenkontakt, Anstaltsbesuch, Leistungsempfänger, beigezogene Behandler (Z 1). -/
  | verkehrMitInsassen
  /-- In vollzugs- oder privatwirtschaftlichem Kontakt (Z 2). -/
  | vertragspartner
  /-- Opfer, insbesondere für die Verständigung nach § 149 Abs 5 (Z 3). -/
  | opfer
  /-- Im begründeten Verdacht nach § 180a oder § 300 StGB (Z 4). -/
  | verdaechtige
  /-- Kontakt im elektronisch überwachten Hausarrest (Z 5). -/
  | hausarrestKontakt
  /-- Keine dieser Gruppen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Verarbeitung von Daten Dritter. Vor dem 1. November 2026 keine Antwort.
@key p15a/abs2/satz1
@key p15a/abs2/z1
@key p15a/abs2/z2
@key p15a/abs2/z3
@key p15a/abs2/z4
@key p15a/abs2/z5
@key p15a/abs2/s1 -/
def drittdatenErlaubt (tag : Datum) (g : Personengruppe) (besondereDaten : Bool) (v : Voraussetzungen) : Option Wertung :=
  match fassung standP9 tag with
  | some .neu => some (Wertung.und (Wertung.ofBool (g != .sonstige)) (datenVoraussetzungen besondereDaten v))
  | _ => none

/-- Stellen, die die Vollzugsverwaltung bilden. -/
inductive Stelle where
  | bundesministerium
  | behoerdeErsterInstanz
  deriving DecidableEq, Repr

/-- Pflichten nach §§ 46, 52, 54 DSG und das Verzeichnis: für zentrale Datenanwendungen das Ministerium, sonst die Behörde erster Instanz (gemeinsame Verantwortliche).
@key p15a/abs3/satz1
@key p15a/abs3/satz2
@key p15a/abs3/satz3 -/
def verantwortlich (zentraleAnwendung : Bool) : Stelle :=
  if zentraleAnwendung then .bundesministerium else .behoerdeErsterInstanz

/-- Betroffenenrechte nach §§ 42 bis 45 DSG: die Behörde erster Instanz für ihr Verzeichnis; für zentrale Anwendungen nennt Satz 4 niemanden.
@key p15a/abs3/satz4 -/
def betroffenenrechte (zentraleAnwendung : Bool) : Option Stelle :=
  if zentraleAnwendung then none else some .behoerdeErsterInstanz

/-- Darf ein Auftragsverarbeiter Daten an andere Rechtsträger übermitteln? Nur auf Weisung eines Verantwortlichen. `none`: Für andere Stellen sagt Abs 5 nichts.
@key p15a/abs5
@nicht-modelliert p15a/abs4: Heranziehung eines Auftragsverarbeiters nach Maßgabe des § 48 DSG ist eine Ermessensregel ohne weitere Voraussetzung als Zweckmäßigkeit -/
def uebermittlungDurchAuftragsverarbeiter (istAuftragsverarbeiter weisungVorliegt : Bool) : Option Bool :=
  if istAuftragsverarbeiter then some weisungVorliegt else none

/-! ## § 15b: Übermittlung -/

/-- Zweckänderung: nur für rechtmäßig verarbeitete Daten, für einen in § 36 Abs 1 DSG angeführten Zweck und wenn §§ 38 und 39 DSG erfüllt sind.
@key p15b/abs2
@nicht-modelliert p15b/abs1/satz1: Weg der Übermittlung (elektronischer Rechtsverkehr nach technischen Möglichkeiten)
@nicht-modelliert p15b/abs1/satz2: Sorgfaltspflicht zur Prüfung vor jeder Übermittlung -/
def andererZweckZulaessig (rechtmaessigVerarbeitet : Bool) (zweckInP36Abs1 voraussetzungenP38P39 : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool rechtmaessigVerarbeitet) (Wertung.und zweckInP36Abs1 voraussetzungenP38P39)

/-- Richtung der Überstellung. -/
inductive Ueberstellung where
  /-- Von der polizeilichen Anhaltung in die Justizanstalt. -/
  | indieAnstalt
  /-- Von der Justizanstalt an die Sicherheitsbehörde. -/
  | anDieSicherheitsbehoerde
  deriving DecidableEq, Repr

/-- Wer übermitteln muss. -/
inductive Uebermittler where
  | sicherheitsbehoerde
  | justizanstalt
  deriving DecidableEq, Repr

/-- Wer bei einer Überstellung die zum Vollzug benötigten Daten übermitteln muss: die abgebende Seite. `none`, wenn nichts benötigt wird.
@key p15b/abs3
@key p15b/abs4 -/
def uebermittlungspflichtig (r : Ueberstellung) (zumVollzugBenoetigt : Bool) : Option Uebermittler :=
  if !zumVollzugBenoetigt then none
  else match r with
    | .indieAnstalt => some .sicherheitsbehoerde
    | .anDieSicherheitsbehoerde => some .justizanstalt

/-- Muss der Anstaltsleiter die Sicherheitsbehörde über eine flüchtige Person informieren? Soweit die Daten für die Aufenthaltsermittlung benötigt werden. `none` vor dem 1. November 2026: § 15b Abs 4a gab es noch nicht.
@key p15b/abs4a/satz1
@nicht-modelliert p15b/abs4a/satz2: Ermächtigung der Sicherheitsbehörden
@nicht-modelliert p15b/abs4a/satz3: Verweisung auf § 58 SPG
@nicht-modelliert p15b/abs5: Ermächtigung zur Übermittlung für Archiv-, Forschungs- und Statistikzwecke nach Maßgabe des § 77 Abs 2 StPO -/
def fluchtdatenPflicht (tag : Datum) (fluechtig benoetigtFuerAufenthaltsermittlung : Wertung) : Option Wertung :=
  match fassung standP9 tag with
  | some .neu => some (Wertung.und fluechtig benoetigtFuerAufenthaltsermittlung)
  | _ => none

/-! ## § 15c: eingeschränkter Zugriff und Löschung -/

/-- Ist der Zugriff nur noch den bestimmten Personen offen? Nach Ablauf von zehn Jahren seit Ende der letzten Haft, nicht für Name, Geburtsdaten und Identifizierungsmerkmale, nicht bei neuerlicher Anhaltung.
@key p15c/abs1/satz1
@key p15c/abs2
@key p15c/abs3/satz1
@key p15c/abs3/z1
@key p15c/abs3/z2
@key p15c/abs3/z3 -/
def eingeschraenkterZugriff (tag endeLetzteHaft : Datum) (neuerlichAngehalten identifizierungsdatum : Bool) : Bool :=
  !neuerlichAngehalten && !identifizierungsdatum && Datum.lt (endeLetzteHaft.plusJahre 10) tag

/-- Wer greifen darf. -/
inductive Rolle where
  | bundesminister
  | anstaltsleiter
  | bestimmterBediensteter
  | andere
  deriving DecidableEq, Repr

/-- Zugriff bei eingeschränktem Datenzugriff. -/
def zugriffBerechtigt (r : Rolle) : Bool := r != .andere

/-- Muss die Protokolldatei an diesem Tag noch gespeichert sein? Mindestens ein Jahr seit der Abfrage.
@key p15c/abs1/satz3
@nicht-modelliert p15c/abs1/satz2: besondere Protokollierung, technische Pflicht -/
def protokollZuSpeichern (abfrage tag : Datum) : Bool := !Datum.lt (abfrage.plusJahre 1) tag

/-- Sind alle Daten zu löschen? Ab 80 Jahren seit Ende der letzten Haft oder Unterbringung.
@key p15c/abs4 -/
def loeschungNach80Jahren (endeLetzteHaft tag : Datum) : Bool := Datum.le (endeLetzteHaft.plusJahre 80) tag

/-- Löschfrist in Jahren nach dem letzten Kontakt für Daten von Personen, die keine Insassen sind: Z 1 bis 3 und 5 drei Jahre, mit Zustimmung fünf; Z 4 zehn. `none`: keine dieser Gruppen; für die Z 5 (Hausarrest) vor dem
    1. November 2026, weil § 15c Abs 5 sie noch nicht nannte; vor dem 25. Mai 2018 ist die Vorfassung nicht gelesen.
@key p15c/abs5 -/
def drittdatenLoeschfristJahre (tag : Datum) (g : Personengruppe) (zustimmung : Bool) : Option Nat :=
  match fassung standP9 tag with
  | none => none
  | some f =>
    match g with
    | .verdaechtige => some 10
    | .sonstige => none
    | .hausarrestKontakt => if f = .neu then some (if zustimmung then 5 else 3) else none
    | _ => some (if zustimmung then 5 else 3)

/-! ## § 15d: Auskunftsersuchen und Gesundheitsdaten -/

/-- Wen eine Vollzugsbehörde ersuchen kann (Aufzählung des § 15d Abs 1 Satz 1). -/
inductive Adressat where
  /-- Behörde des Bundes, eines Landes oder einer Gemeinde. -/
  | behoerde
  /-- Geschäftsstelle des Arbeitsmarktservice. -/
  | arbeitsmarktservice
  /-- Träger der Sozialversicherung. -/
  | sozialversicherung
  /-- Träger einer öffentlichen Krankenanstalt. -/
  | oeffentlicheKrankenanstalt
  /-- Betreuungsstelle nach § 90b Abs 6. -/
  | betreuungsstelle
  /-- Nachbetreuungseinrichtung nach § 179a Abs 1. -/
  | nachbetreuungseinrichtung
  /-- Jede andere Stelle. -/
  | andereStelle
  deriving DecidableEq, Repr

/-- Darf eine Vollzugsbehörde eine Stelle um Daten ersuchen? Die Stelle muss in Abs 1 genannt sein und die Daten rechtmäßig verarbeiten (Lesart: das gilt für alle genannten Stellen, nicht nur die zuletzt genannte), die Übermittlung
    erforderlich und die Vollzugsbehörde zur Verarbeitung ermächtigt sein. Eine andere Stelle: nach dieser Bestimmung nein. `none` vor dem 1. November 2026: § 15d gab es noch nicht.
@key p15d/abs1/satz1
@nicht-modelliert p15d/abs1/satz2: Ermächtigung der ersuchten Stellen
@nicht-modelliert p15d/abs1/satz3: Rücksicht auf das Vertrauensverhältnis, Abwägungsmaßstab
@nicht-modelliert p15d/abs1/satz5: Beschränkung des Umfangs auf das unbedingt Erforderliche -/
def ersuchenZulaessig (tag : Datum) (a : Adressat) (erforderlich : Wertung) (verarbeitungsermaechtigt : Bool) (verarbeitetRechtmaessig : Wertung) : Option Wertung :=
  match fassung standP9 tag with
  | some .neu => some (Wertung.und (Wertung.ofBool (a != .andereStelle))
      (Wertung.und erforderlich (Wertung.und (Wertung.ofBool verarbeitungsermaechtigt) verarbeitetRechtmaessig)))
  | _ => none

/-- Betreuungsstellen und Nachbetreuungseinrichtungen dürfen nur übermitteln, soweit zur Sicherheit und Ordnung im Vollzug oder zur Gefahrenabwehr erforderlich. `none` vor dem 1. November 2026: § 15d gab es noch nicht.
@key p15d/abs1/satz4 -/
def betreuungsstelleDarfUebermitteln (tag : Datum) (sicherheitUndOrdnung gefahrenabwehr : Wertung) : Option Wertung :=
  match fassung standP9 tag with
  | some .neu => some (Wertung.oder sicherheitUndOrdnung gefahrenabwehr)
  | _ => none

/-- Ist das Ersuchen zu begründen? Außer bei Gefahr im Verzug. `none` vor dem 1. November 2026: § 15d gab es noch nicht.
@key p15d/abs2/satz1
@nicht-modelliert p15d/abs2/satz2: unverzügliche Erledigung, ohne Frist -/
def ersuchenZuBegruenden (tag : Datum) (gefahrImVerzug : Bool) : Option Bool :=
  match fassung standP9 tag with
  | some .neu => some (!gefahrImVerzug)
  | _ => none

/-- Darf die Auskunft verweigert werden? `none` vor dem 1. November 2026: § 15d gab es noch nicht.
@key p15d/abs2/satz3 -/
def verweigerungZulaessig (tag : Datum) (andereInteressenUeberwiegen weitergehendeGeheimhaltungspflicht : Wertung) : Option Wertung :=
  match fassung standP9 tag with
  | some .neu => some (Wertung.oder andereInteressenUeberwiegen weitergehendeGeheimhaltungspflicht)
  | _ => none

/-- Gesundheitsdaten nur, soweit für Untersuchung oder Krankenbehandlung unbedingt erforderlich und nach § 39 DSG. `none` vor dem 1. November 2026: § 15d gab es noch nicht.
@key p15d/abs3
@nicht-modelliert p19/abs1: Verzeichnis der Strafgefangenen, Verwaltungspflicht
@nicht-modelliert p19/abs2: Personalakt, Verwaltungspflicht -/
def gesundheitsdatenZulaessig (tag : Datum) (fuerBehandlungUnbedingtErforderlich nachP39 : Wertung) : Option Wertung :=
  match fassung standP9 tag with
  | some .neu => some (Wertung.und fuerBehandlungUnbedingtErforderlich nachP39)
  | _ => none

/-! ## Sätze -/

/-- Der Zugriff wird erst am Tag nach den zehn Jahren eingeschränkt, nicht für Identifizierungsdaten und nicht bei neuer Anhaltung. -/
theorem stvgEingeschraenkterZugriffNachZehnJahren :
    eingeschraenkterZugriff ⟨2036, 11, 30⟩ ⟨2026, 11, 30⟩ false false = false ∧ eingeschraenkterZugriff ⟨2036, 12, 1⟩ ⟨2026, 11, 30⟩ false false = true
      ∧ eingeschraenkterZugriff ⟨2040, 1, 1⟩ ⟨2026, 11, 30⟩ true false = false ∧ eingeschraenkterZugriff ⟨2040, 1, 1⟩ ⟨2026, 11, 30⟩ false true = false
      ∧ zugriffBerechtigt .andere = false ∧ zugriffBerechtigt .anstaltsleiter = true := by decide

/-- Löschfristen für Dritte; Protokoll mindestens ein Jahr; nach 80 Jahren alles. -/
theorem stvgLoeschfristenDritter :
    drittdatenLoeschfristJahre ⟨2026, 11, 1⟩ .opfer false = some 3 ∧ drittdatenLoeschfristJahre ⟨2026, 11, 1⟩ .hausarrestKontakt true = some 5
      ∧ drittdatenLoeschfristJahre ⟨2026, 11, 1⟩ .verdaechtige true = some 10 ∧ drittdatenLoeschfristJahre ⟨2026, 11, 1⟩ .sonstige true = none
      ∧ protokollZuSpeichern ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = true ∧ protokollZuSpeichern ⟨2027, 1, 1⟩ ⟨2028, 1, 2⟩ = false
      ∧ loeschungNach80Jahren ⟨2026, 1, 1⟩ ⟨2105, 12, 31⟩ = false ∧ loeschungNach80Jahren ⟨2026, 1, 1⟩ ⟨2106, 1, 1⟩ = true := by decide

/-- Vor dem 1. November 2026 nennt § 15c Abs 5 die Kontaktpersonen im Hausarrest nicht; die übrigen Fristen galten ab dem 25. Mai 2018 schon gleich. -/
theorem stvgLoeschfristenVorNovelle :
    drittdatenLoeschfristJahre ⟨2026, 10, 31⟩ .hausarrestKontakt false = none ∧ drittdatenLoeschfristJahre ⟨2026, 11, 1⟩ .hausarrestKontakt false = some 3
      ∧ drittdatenLoeschfristJahre ⟨2026, 10, 31⟩ .verkehrMitInsassen true = some 5 ∧ drittdatenLoeschfristJahre ⟨2026, 10, 31⟩ .verdaechtige false = some 10
      ∧ drittdatenLoeschfristJahre ⟨2018, 5, 25⟩ .opfer false = some 3 ∧ drittdatenLoeschfristJahre ⟨2018, 5, 24⟩ .opfer false = none := by decide

/-- Die Erlaubnis für Insassendaten verlangt Bezug, Vollzugszweck, Erforderlichkeit, Verhältnismäßigkeit und Schutz; für besondere Daten unbedingte Erforderlichkeit. -/
theorem stvgDatenVoraussetzungenBeispiele :
    insassendatenErlaubt .ja false ⟨.ja, .ja, .nein, .ja, .ja⟩ = .ja ∧ insassendatenErlaubt .ja true ⟨.ja, .ja, .nein, .ja, .ja⟩ = .nein
      ∧ insassendatenErlaubt .nein false ⟨.ja, .ja, .ja, .ja, .ja⟩ = .nein ∧ insassendatenErlaubt .ja false ⟨.ja, .ja, .ja, .ja, .nein⟩ = .nein
      ∧ insassendatenErlaubt .ja false ⟨.ja, .ja, .ja, .offen, .ja⟩ = .offen
      ∧ insassendatenErlaubt .ja false ⟨.nein, .ja, .ja, .ja, .ja⟩ = .nein
      ∧ drittdatenErlaubt ⟨2026, 11, 1⟩ .opfer false ⟨.ja, .ja, .ja, .ja, .ja⟩ = some .ja
      ∧ drittdatenErlaubt ⟨2026, 11, 1⟩ .opfer false ⟨.nein, .ja, .ja, .ja, .ja⟩ = some .nein
      ∧ drittdatenErlaubt ⟨2026, 11, 1⟩ .sonstige false ⟨.ja, .ja, .ja, .ja, .ja⟩ = some .nein
      ∧ drittdatenErlaubt ⟨2026, 10, 31⟩ .opfer false ⟨.ja, .ja, .ja, .ja, .ja⟩ = none := by decide

/-- Verantwortung, Weisung, Überstellung, Zweckänderung. -/
theorem stvgDatenwegeBeispiele :
    verantwortlich true = .bundesministerium ∧ verantwortlich false = .behoerdeErsterInstanz ∧ betroffenenrechte true = none
      ∧ uebermittlungDurchAuftragsverarbeiter true false = some false ∧ uebermittlungDurchAuftragsverarbeiter false false = none
      ∧ andererZweckZulaessig false .ja .ja = .nein ∧ andererZweckZulaessig true .nein .ja = .nein ∧ andererZweckZulaessig true .ja .nein = .nein
      ∧ andererZweckZulaessig true .ja .ja = .ja ∧ andererZweckZulaessig true .offen .ja = .offen
      ∧ uebermittlungspflichtig .anDieSicherheitsbehoerde true = some .justizanstalt
      ∧ uebermittlungspflichtig .indieAnstalt true = some .sicherheitsbehoerde ∧ uebermittlungspflichtig .indieAnstalt false = none := by decide

/-- Betroffenenrechte; Flucht, Ersuchen, Auskunft und Gesundheitsdaten am 1. November 2026: jede einzelne Voraussetzung reicht oder fehlt wie angegeben. -/
theorem stvgBetroffeneUndBedingungen :
    betroffenenrechte false = some .behoerdeErsterInstanz
      ∧ fluchtdatenPflicht ⟨2026, 11, 1⟩ .ja .ja = some .ja ∧ fluchtdatenPflicht ⟨2026, 11, 1⟩ .ja .nein = some .nein ∧ fluchtdatenPflicht ⟨2026, 11, 1⟩ .nein .ja = some .nein
      ∧ ersuchenZulaessig ⟨2026, 11, 1⟩ .behoerde .ja true .ja = some .ja ∧ ersuchenZulaessig ⟨2026, 11, 1⟩ .andereStelle .ja true .ja = some .nein
      ∧ ersuchenZulaessig ⟨2026, 11, 1⟩ .arbeitsmarktservice .ja false .ja = some .nein ∧ ersuchenZulaessig ⟨2026, 11, 1⟩ .sozialversicherung .nein true .ja = some .nein
      ∧ ersuchenZulaessig ⟨2026, 11, 1⟩ .oeffentlicheKrankenanstalt .ja true .nein = some .nein ∧ ersuchenZulaessig ⟨2026, 11, 1⟩ .nachbetreuungseinrichtung .ja true .offen = some .offen
      ∧ ersuchenZuBegruenden ⟨2026, 11, 1⟩ true = some false ∧ ersuchenZuBegruenden ⟨2026, 11, 1⟩ false = some true
      ∧ verweigerungZulaessig ⟨2026, 11, 1⟩ .nein .nein = some .nein ∧ verweigerungZulaessig ⟨2026, 11, 1⟩ .ja .nein = some .ja ∧ verweigerungZulaessig ⟨2026, 11, 1⟩ .nein .ja = some .ja
      ∧ betreuungsstelleDarfUebermitteln ⟨2026, 11, 1⟩ .nein .ja = some .ja ∧ betreuungsstelleDarfUebermitteln ⟨2026, 11, 1⟩ .ja .nein = some .ja
      ∧ gesundheitsdatenZulaessig ⟨2026, 11, 1⟩ .nein .ja = some .nein ∧ gesundheitsdatenZulaessig ⟨2026, 11, 1⟩ .ja .ja = some .ja
      ∧ drittdatenErlaubt ⟨2026, 11, 1⟩ .verdaechtige false ⟨.ja, .ja, .ja, .ja, .ja⟩ = some .ja
      ∧ drittdatenErlaubt ⟨2026, 11, 1⟩ .opfer true ⟨.ja, .ja, .nein, .ja, .ja⟩ = some .nein := by decide

/-- Vor dem 1. November 2026 gab es §§ 15b Abs 4a und 15d noch nicht: keine Antwort. -/
theorem stvgNeueRegelnVorNovelleOhneAntwort :
    fluchtdatenPflicht ⟨2026, 10, 31⟩ .ja .ja = none ∧ ersuchenZulaessig ⟨2026, 10, 31⟩ .behoerde .ja true .ja = none
      ∧ betreuungsstelleDarfUebermitteln ⟨2026, 10, 31⟩ .ja .ja = none ∧ ersuchenZuBegruenden ⟨2026, 10, 31⟩ false = none
      ∧ verweigerungZulaessig ⟨2026, 10, 31⟩ .ja .ja = none ∧ gesundheitsdatenZulaessig ⟨2026, 10, 31⟩ .ja .ja = none := by decide

end AustrianLawLean.StVG.Vollzugsdaten
