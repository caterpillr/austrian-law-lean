import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notare: Testamentsregister, Treuhandregister, Urkundenarchiv (§§ 140b bis 140e NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 140b (`NOR40203015`) seit 25. Mai 2018, § 140c (`NOR40114730`) seit 1. Jänner 2010, § 140d (`NOR40263758`) seit 1. Jänner 2025, § 140e (`NOR40094861`) seit 1. Jänner 2008.
Die Funktionen zu §§ 140b, 140c und 140e antworten ab 25. Mai 2018, die zu § 140d ab 1. Jänner 2025; davor `none`.

Zitate:
* **§ 140b NO:**
  * § 140b Abs 1 Satz 1: „Die Österreichische Notariatskammer ist ermächtigt, nach Maßgabe der folgenden Bestimmungen“
  * § 140b Abs 1 Z 1: „das … Österreichische Zentrale Testamentsregister … ,“
  * § 140b Abs 1 Z 2: „das … Treuhandregister des österreichischen Notariats … ,“
  * § 140b Abs 1 Z 3: „das nach § 91d Abs. 2 GOG hoheitlich zu führende … Urkundenarchiv des österreichischen Notariats … sowie ein elektronisches Verzeichnis für die Beurkundungs- und Notarsignaturen (§ 91c Abs. 2 erster Satz GOG), … ,“
  * § 140b Abs 1 Z 5: „das … Zeitstempelregister des österreichischen Notariats … ,“
  * § 140b Abs 1 Z 6: „das … Österreichische Zentrale Vertretungsverzeichnis … und“
  * § 140b Abs 1 Z 7: „das … Patientenverfügungsregister des österreichischen Notariats“
  * § 140b Abs 1 Schlussteil: „einzurichten, zu führen und zu überwachen.“
  * § 140b Abs 2 Satz 1: „Das Urkundenarchiv und die Register (einschließlich des Österreichischen Zentralen Vertretungsverzeichnisses) können mittels automationsunterstützten Datenverkehrs geführt werden.“
  * § 140b Abs 2 Satz 2: „Die Österreichische Notariatskammer hat dabei die erforderliche, dem jeweiligen Stand der Technik entsprechende Datensicherheit zu gewährleisten.“
  * § 140b Abs 2 Satz 3: „Die Heranziehung Dritter zu Dienstleistungen im Datenverkehr ist zulässig, sofern die Einhaltung der Verschwiegenheit und der erforderlichen Datensicherheit gewährleistet ist.“
  * § 140b Abs 3: „Für die Eintragungen, Abfragen und Löschungen sowie für die Einsichtnahme ist eine zur Deckung des Aufwands notwendige Gebühr zu entrichten.“
  * § 140b Abs 4 Satz 1: „Aus dem elektronischen Verzeichnis für die Beurkundungs- und Notarsignaturen müssen die Berechtigungen für die elektronischen Beurkundungssignaturen und die elektronischen Notarsignaturen der Notare und ihrer Substituten ersichtlich sein.“
  * § 140b Abs 4 Satz 2: „Dieses Verzeichnis kann auch im Rahmen des Verzeichnisses nach § 140a Abs. 2 Z 11 geführt werden und muss über die Website der Österreichischen Notariatskammer zugänglich sein.“
  * § 140b Abs 5 Satz 1: „Die Österreichische Notariatskammer hat in Richtlinien nähere Vorschriften für die Führung des Urkundenarchivs des österreichischen Notariats nach § 140e und des elektronischen Verzeichnisses für die Beurkundungs- und Notarsignaturen sowie die Register zu erlassen, insbesondere über Gestaltung und Form der Eintragungen, der Protokollierung in Ansehung der Speichervorgänge, der Abfrage und der zu erteilenden Auskünfte sowie die Modalitäten des elektronischen Zugangs und der Einsichtnahme einschließlich der Erteilung und zeitlichen Ausgestaltung der Einsichtsberechtigungen der Parteien und der von diesen ermächtigten Personen und die Höhe und die Art der Entrichtung der dafür notwendigen Gebühren.“
  * § 140b Abs 5 Satz 2: „Soweit das Urkundenarchiv des österreichischen Notariats der Speicherung von Urkunden dient, die für den elektronischen Rechtsverkehr mit den Gerichten bestimmt sind, haben die Richtlinien allen Anforderungen der Verordnung nach § 91b Abs. 5 Z 2 bis 5 GOG zu entsprechen.“
  * § 140b Abs 6: „Die Österreichische Notariatskammer hat bei der Einstellung von Urkunden in das Urkundenarchiv des österreichischen Notariats nach § 140e jene Mitglieder der Notariatskollegien als Organe im Sinn des § 91d GOG heranzuziehen, an die Ausweiskarten für die elektronische Beurkundungssignatur ausgegeben worden sind.“
  * § 140b Abs 7 Satz 1: „Bei Datenverarbeitungen zur Führung der Register nach Abs. 1 Z 1, 2 und 7, des Urkundenarchivs nach Abs. 1 Z 3 und des Verzeichnisses nach Abs. 1 Z 6 richten sich die sich aus Art. 12 bis 22 und Art. 34 DSGVO sowie die sich aus dem Recht auf Auskunft, Richtigstellung und Löschung nach § 1 DSG ergebenden Rechte und Pflichten sowie deren Durchsetzung nach den Vorschriften dieses Bundesgesetzes sowie der nach § 140a Abs. 2 Z 8 erlassenen Richtlinien, im Fall des Urkundenarchivs nach Abs. 1 Z 3 ferner nach den Vorschriften des § 91c GOG.“
  * § 140b Abs 7 Satz 2: „Sonstige Rechte und Pflichten des Verantwortlichen für diese Datenverarbeitungen treffen die Österreichische Notariatskammer, soweit nicht in den im ersten Satz angeführten Vorschriften eine Zuständigkeit des einzelnen Notars angeordnet ist.“
* **§ 140c NO:**
  * § 140c Abs 1: „Das … Österreichische Zentrale Testamentsregister (ÖZTR) … dient der Registrierung der Verwahrung der bei Gerichten, Notaren und Rechtsanwälten hinterlegten letztwilligen Anordnungen, Erbverträge, Vermächtnisverträge, Erb- und Pflichtteilsverzichtsverträge sowie weiteren Urkunden über sonstige Erklärungen auf den Todesfall.“
  * § 140c Abs 2 Satz 1: „Gerichte und Notare sind zur Meldung der bei ihnen hinterlegten, in Abs. 1 genannten Urkunden an das ÖZTR verpflichtet.“
  * § 140c Abs 2 Satz 2: „Rechtsanwälten steht die Meldung frei.“
  * § 140c Abs 2 Satz 3: „Bei der Meldung sind insbesondere Vor- und Zuname sowie das Geburtsdatum der Partei anzugeben.“
  * § 140c Abs 3 Satz 1: „Die Österreichische Notariatskammer hat die registrierten Daten“
  * § 140c Abs 3 lit a: „bei Anfragen von Verlassenschaftsgerichten und öffentlichen Notaren als Gerichtskommissär in Verlassenschaftssachen an diese und“
  * § 140c Abs 3 lit b: „zu Kontrollzwecken an Gerichte, Notare und Rechtsanwälte auf deren Verlangen hinsichtlich der von ihnen gemeldeten Daten registrierungsfähiger Urkunden“
  * § 140c Abs 3 Schlussteil: „zu übermitteln.“
* **§ 140d NO:**
  * § 140d Abs 1 Satz 1: „Das … Treuhandregister des österreichischen Notariats (THR) … dient der Registrierung der nach § 109a Abs. 2 eintragungspflichtigen Treuhandschaften.“
  * § 140d Abs 1 Satz 2: „Einzutragen sind insbesondere der Notar, die Versicherung des Notars, der Treuhandrahmen, die Treugeber und der Beginn und das Ende der Treuhandschaft.“
  * § 140d Abs 1 Satz 3: „Ferner sind gegebenenfalls Angaben zu solchen Risikofaktoren für ein potenziell geringeres oder höheres Risiko von Geldwäscherei (§ 165 StGB) oder Terrorismusfinanzierung (§ 278d StGB) oder der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung zu machen, die in den Richtlinien (§ 109a Abs. 6 und § 140a Abs. 2 Z 8) aus den in der Anlage II und III zum FM-GwG angeführten Faktoren unter Einbeziehung der auf Unionsebene, innerstaatlicher Ebene und auf Ebene der Notare ermittelten berufsspezifischen Risiken von Geldwäscherei und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung festgelegt wurden.“
  * § 140d Abs 2: „Jeder Treugeber ist berechtigt, von der Österreichischen Notariatskammer darüber Auskunft zu verlangen, ob die ihn betreffende Treuhandschaft im THR registriert ist und in welcher Höhe dafür Versicherungsschutz besteht.“
* **§ 140e NO:**
  * § 140e Abs 1 Satz 1: „Das Urkundenarchiv des österreichischen Notariats dient der Speicherung der Urkunden nach § 110 Abs. 3.“
  * § 140e Abs 1 Satz 2: „Auf Antrag der Parteien hat der Notar in sinngemäßer Anwendung des § 110 Abs. 3 auch sonstige Urkunden zu speichern.“
  * § 140e Abs 1 Satz 3: „Das Urkundenarchiv dient auch der Speicherung von Urkunden, die für den elektronischen Urkundenverkehr mit den Gerichten bestimmt sind.“
  * § 140e Abs 1 Satz 4: „Insoweit ist den Anforderungen der Verordnung nach § 91b Abs. 5 Z 2 bis 5 GOG zu entsprechen.“
  * § 140e Abs 1 Satz 5: „§ 91c und § 91d GOG sind anzuwenden.“
  * § 140e Abs 2 Satz 1: „Der Notar hat grundsätzlich unbeschränkten Zugriff zu den von ihm im Urkundenarchiv gespeicherten Daten.“
  * § 140e Abs 2 Satz 2: „Zu Daten der von ihm nicht errichteten Urkunden sowie zu Daten, die von einem anderen Notar gespeichert wurden, hat ein Notar nur mit Zustimmung desjenigen Zugriff, den die Partei beim Ersuchen auf Speicherung der Urkunde als Berechtigten bezeichnet hat.“
  * § 140e Abs 2 Satz 3: „Die Bestimmung des Berechtigten kann von der Partei geändert werden.“
  * § 140e Abs 2 Satz 4: „Die Bestimmungen des IV.“
  * § 140e Abs 2 Satz 5: „Abschnitts des V. Hauptstücks sind sinngemäß anzuwenden.“
  * § 140e Abs 3: „In den von der Österreichischen Notariatskammer nach § 140b Abs. 5 zu erlassenden Richtlinien sind unter Bedachtnahme auf die technischen und personellen Möglichkeiten auch die Art der speicherbaren Privaturkunden und der Zeitpunkt der Aufnahme des Betriebs des Urkundenarchivs und der Speicherungspflicht zu regeln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: `NO §140c` (Justiz, nur Rechtssätze): 0 Treffer; Volltext ‚Testamentsregister‘ 26 Treffer, ‚Treuhandregister‘ 11; die unten genannten im Volltext oder auszugsweise gelesen.
* OGH 6 Ob 147/24x (`ECLI:AT:OGH0002:2024:0060OB00147.24X.1211.000`), im Volltext gelesen: Nach § 140c Abs 3 werden die Daten nur an Verlassenschaftsgerichte und Gerichtskommissäre in Verlassenschaftssachen und zur Kontrolle an die Meldenden übermittelt; nach Punkt 15 der Richtlinien erhält die betroffene Person Auskunft über eigene Registrierungen; der Erbe ist nicht genannt, und kein Jedermann-Recht auf gelöschte Daten.
* OGH 2 Ob 145/19s, gesehen in der Trefferliste (Ausschnitt): Die Übergabe loser Blätter zur Registrierung ersetzt die äußere Urkundeneinheit nicht. Die Registrierung heilt also keinen Formfehler.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 140c sagt nichts darüber, ob der Testierende selbst seine Registrierung erfragen kann; die Entscheidung 6 Ob 147/24x leitet es aus den Richtlinien ab. Das Modell antwortet für ihn `offen` aus der NO.
* Die NO sagt nichts darüber, ob eine letztwillige Anordnung ohne Meldung gilt; die Formvorschriften stehen in §§ 577 ff ABGB; die in `ABGB.TestamentForm` zitierten §§ 577 bis 580, 583 und 584 nennen keine Registrierung.

## Befunde

* Gerichte und Notare müssen hinterlegte letztwillige Anordnungen melden, Rechtsanwälte dürfen (`meldung_140c`).
* Auskunft aus dem Testamentsregister nach der NO bekommen nur Verlassenschaftsgericht und Gerichtskommissär sowie Meldende zur Kontrolle (`auskunft_140c`).

## Annahmen

* Wer anfragt und wofür, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 10001677/p140b/abs1/satz1: Ermächtigung der Österreichischen Notariatskammer, die Register einzurichten.
* @nicht-modelliert 10001677/p140b/abs1/z1: Testamentsregister (Aufzählung).
* @nicht-modelliert 10001677/p140b/abs1/z2: Treuhandregister (Aufzählung).
* @nicht-modelliert 10001677/p140b/abs1/z3: Urkundenarchiv und Signaturverzeichnis (Aufzählung).
* @nicht-modelliert 10001677/p140b/abs1/z5: Zeitstempelregister (Aufzählung).
* @nicht-modelliert 10001677/p140b/abs1/z6: Vertretungsverzeichnis (Aufzählung).
* @nicht-modelliert 10001677/p140b/abs1/z7: Patientenverfügungsregister (Aufzählung).
* @nicht-modelliert 10001677/p140b/abs1/s1: Ermächtigung, diese zu führen und zu überwachen.
* @nicht-modelliert 10001677/p140b/abs2/satz1: automationsunterstützte Führung zulässig.
* @nicht-modelliert 10001677/p140b/abs2/satz2: Datensicherheit.
* @nicht-modelliert 10001677/p140b/abs3: Gebühr für Eintragungen, Abfragen, Löschungen und Einsichtnahme (ohne Voraussetzung, Höhe in den Richtlinien).
* @nicht-modelliert 10001677/p140b/abs4/satz1: Inhalt des Signaturverzeichnisses.
* @nicht-modelliert 10001677/p140b/abs4/satz2: Zugänglichkeit des Verzeichnisses.
* @nicht-modelliert 10001677/p140b/abs5/satz1: Richtlinienauftrag.
* @nicht-modelliert 10001677/p140b/abs5/satz2: Anforderungen an Richtlinien (GOG).
* @nicht-modelliert 10001677/p140b/abs6: Organe im Sinn des § 91d GOG.
* @nicht-modelliert 10001677/p140b/abs7/satz2: Pflichten des Verantwortlichen.
* @nicht-modelliert 10001677/p140c/abs1: Zweck des Testamentsregisters (Aufzählung der Urkunden).
* @nicht-modelliert 10001677/p140d/abs1/satz1: Zweck des Treuhandregisters.
* @nicht-modelliert 10001677/p140d/abs1/satz3: Angaben zu Risikofaktoren nach den Richtlinien.
* @nicht-modelliert 10001677/p140e/abs1/satz1: Zweck des Urkundenarchivs.
* @nicht-modelliert 10001677/p140e/abs1/satz3: Zweck für den elektronischen Urkundenverkehr.
* @nicht-modelliert 10001677/p140e/abs1/satz4: Anforderungen nach der Verordnung (§ 91b GOG).
* @nicht-modelliert 10001677/p140e/abs1/satz5: §§ 91c und 91d GOG.
* @nicht-modelliert 10001677/p140e/abs2/satz4: Teil des Verweises ‚Die Bestimmungen des IV.‘ (Zerlegung des RIS-Texts).
* @nicht-modelliert 10001677/p140e/abs2/satz5: Fortsetzung des Verweises auf Abschnitt IV des V. Hauptstücks.
* @nicht-modelliert 10001677/p140e/abs3: Richtlinienauftrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 140b bis 140e NO (Meldung und Auskunft im Testamentsregister, Treuhandregister, Zugriff im Urkundenarchiv) | `meldung_140c`, `auskunft_140c`, `archiv_140e`

namespace AustrianLawLean.NO.Register

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Ab wann die Funktionen zu §§ 140b, 140c und 140e antworten. -/
def abRegister (stichtag : Datum) : Bool := Datum.le ⟨2018, 5, 25⟩ stichtag

/-- § 140b Abs 2 Satz 3 NO: Darf ein Dritter für den Datenverkehr herangezogen werden? Bei gewahrter Verschwiegenheit und Datensicherheit; sonst sagt
    der Satz nichts.
    @key 10001677/p140b/abs2/satz3 -/
def dritteZulaessig140b (stichtag : Datum) (verschwiegenheit datensicherheit : Bool) : Option Wertung :=
  if !abRegister stichtag then none else some (if verschwiegenheit && datensicherheit then .ja else .offen)

/-- Das Register, um dessen Datenschutzrechte es geht. -/
inductive Register140b where
  | testament
  | treuhand
  | urkundenarchiv
  | zeitstempel
  | vertretung
  | patientenverfuegung
  deriving DecidableEq, Repr

/-- § 140b Abs 7 Satz 1 NO: Richten sich Betroffenenrechte nach NO und Richtlinien (beim Archiv auch § 91c GOG)? Für Z 1, 2, 3, 6 und 7; zum
    Zeitstempelregister sagt der Satz nichts.
    @key 10001677/p140b/abs7/satz1 -/
def rechteNachNO140b (stichtag : Datum) (r : Register140b) : Option (Wertung × Bool) :=
  if !abRegister stichtag then none
  else some (match r with
    | .zeitstempel => (.offen, false)
    | .urkundenarchiv => (.ja, true)
    | _ => (.ja, false))

/-- Wer die hinterlegte Urkunde verwahrt. -/
inductive Verwahrer140c where
  | gericht
  | notar
  | rechtsanwalt
  deriving DecidableEq, Repr

/-- § 140c Abs 2 Satz 1 und 2 NO: Muss gemeldet werden? Gerichte und Notare ja, Rechtsanwälten steht es frei.
    @key 10001677/p140c/abs2/satz1
    @key 10001677/p140c/abs2/satz2 -/
def meldepflicht140c (stichtag : Datum) (v : Verwahrer140c) : Option Bool :=
  if !abRegister stichtag then none else some (match v with | .rechtsanwalt => false | _ => true)

/-- § 140c Abs 2 Satz 3 NO: die Daten, die ‚insbesondere‘ anzugeben sind.
    @key 10001677/p140c/abs2/satz3 -/
def meldedaten140c (stichtag : Datum) : Option (List String) :=
  if !abRegister stichtag then none else some ["Vorname", "Zuname", "Geburtsdatum der Partei"]

/-- Wer Auskunft verlangt. -/
inductive Anfragender140c where
  | verlassenschaftsgericht (inVerlassenschaftssache : Bool)
  | gerichtskommissaer (inVerlassenschaftssache : Bool)
  /-- Meldender (Gericht, Notar, Rechtsanwalt) zur Kontrolle über selbst gemeldete Daten. -/
  | melder (eigeneDaten : Bool)
  | testierender
  | erbe
  | andere
  deriving DecidableEq, Repr

/-- § 140c Abs 3 NO: Muss die Kammer die Daten an diese Person übermitteln? `nein`, wenn lit a und b sie nicht nennen; für den Testierenden bleibt es nach der
    NO allein offen (vgl. 6 Ob 147/24x).
    @key 10001677/p140c/abs3/satz1
    @key 10001677/p140c/abs3/lita
    @key 10001677/p140c/abs3/litb
    @key 10001677/p140c/abs3/s1 -/
def uebermittlung140c (stichtag : Datum) (a : Anfragender140c) : Option Wertung :=
  if !abRegister stichtag then none
  else some (match a with
    | .verlassenschaftsgericht s | .gerichtskommissaer s => if s then .ja else .nein
    | .melder e => if e then .ja else .nein
    | .testierender => .offen
    | .erbe | .andere => .nein)

/-- § 140d Abs 1 Satz 2 NO: die Pflichtangaben im Treuhandregister (‚insbesondere‘).
    @key 10001677/p140d/abs1/satz2 -/
def angaben140d (stichtag : Datum) : Option (List String) :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none else some ["Notar", "Versicherung des Notars", "Treuhandrahmen", "Treugeber", "Beginn", "Ende"]

/-- § 140d Abs 2 NO: Kann der Anfragende Auskunft über Registrierung und Versicherungshöhe verlangen? Jeder Treugeber für die ihn betreffende Treuhandschaft;
    sonst sagt Abs 2 nichts.
    @key 10001677/p140d/abs2 -/
def auskunftTreugeber140d (stichtag : Datum) (treugeber dieTreuhandschaftBetrifftIhn : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2025, 1, 1⟩ then none else some (if treugeber && dieTreuhandschaftBetrifftIhn then .ja else .offen)

/-- § 140e Abs 1 Satz 2 NO: Muss der Notar auf Antrag der Parteien auch eine sonstige Urkunde speichern? Geprüft wird nur der Antrag; die Art der
    speicherbaren Privaturkunde (Abs 3, Richtlinien) nicht.
    @key 10001677/p140e/abs1/satz2 -/
def speichernAufAntrag140e (stichtag : Datum) (antragDerParteien : Bool) : Option Wertung :=
  if !abRegister stichtag then none else some (if antragDerParteien then .ja else .offen)

/-- Die Daten, auf die der Notar zugreifen will. -/
structure Zugriff140e where
  vonIhmGespeichert : Bool
  vonIhmErrichtet : Bool
  zustimmungDesBerechtigten : Bool

/-- § 140e Abs 2 Satz 1 und 2 NO: Darf der Notar zugreifen? Auf selbst gespeicherte Daten selbst errichteter Urkunden unbeschränkt; auf nicht errichtete oder
    von einem anderen gespeicherte nur mit Zustimmung des Berechtigten.
    @key 10001677/p140e/abs2/satz1
    @key 10001677/p140e/abs2/satz2 -/
def zugriff140e (stichtag : Datum) (z : Zugriff140e) : Option Bool :=
  if !abRegister stichtag then none
  else some ((z.vonIhmGespeichert && z.vonIhmErrichtet) || z.zustimmungDesBerechtigten)

/-- § 140e Abs 2 Satz 3 NO: Wer kann den Berechtigten ändern?
    @key 10001677/p140e/abs2/satz3 -/
def aenderungBerechtigter140e (stichtag : Datum) : Option String :=
  if !abRegister stichtag then none else some "die Partei"

/-- Gerichte und Notare müssen melden, Rechtsanwälte dürfen. -/
theorem meldung_140c :
    meldepflicht140c ⟨2026, 1, 1⟩ .gericht = some true ∧ meldepflicht140c ⟨2026, 1, 1⟩ .notar = some true ∧
    meldepflicht140c ⟨2026, 1, 1⟩ .rechtsanwalt = some false ∧ meldepflicht140c ⟨2018, 5, 24⟩ .notar = none ∧
    (meldedaten140c ⟨2026, 1, 1⟩).map List.length = some 3 := by
  decide

/-- Auskunft nur an die genannten Stellen; beim Testierenden offen; Erben und andere nein. -/
theorem auskunft_140c :
    uebermittlung140c ⟨2026, 1, 1⟩ (.verlassenschaftsgericht true) = some .ja ∧ uebermittlung140c ⟨2026, 1, 1⟩ (.verlassenschaftsgericht false) = some .nein ∧
    uebermittlung140c ⟨2026, 1, 1⟩ (.gerichtskommissaer true) = some .ja ∧ uebermittlung140c ⟨2026, 1, 1⟩ (.gerichtskommissaer false) = some .nein ∧
    uebermittlung140c ⟨2026, 1, 1⟩ (.melder true) = some .ja ∧ uebermittlung140c ⟨2026, 1, 1⟩ (.melder false) = some .nein ∧
    uebermittlung140c ⟨2026, 1, 1⟩ .testierender = some .offen ∧ uebermittlung140c ⟨2026, 1, 1⟩ .erbe = some .nein ∧
    uebermittlung140c ⟨2026, 1, 1⟩ .andere = some .nein := by
  decide

/-- Betroffenenrechte nach NO außer beim Zeitstempelregister; Dritte nur bei Verschwiegenheit und Sicherheit. -/
theorem register_140b :
    rechteNachNO140b ⟨2026, 1, 1⟩ .testament = some (.ja, false) ∧ rechteNachNO140b ⟨2026, 1, 1⟩ .urkundenarchiv = some (.ja, true) ∧
    rechteNachNO140b ⟨2026, 1, 1⟩ .zeitstempel = some (.offen, false) ∧ rechteNachNO140b ⟨2026, 1, 1⟩ .patientenverfuegung = some (.ja, false) ∧
    dritteZulaessig140b ⟨2026, 1, 1⟩ true true = some .ja ∧ dritteZulaessig140b ⟨2026, 1, 1⟩ false true = some .offen ∧
    dritteZulaessig140b ⟨2026, 1, 1⟩ true false = some .offen := by
  decide

/-- Treugeber erfahren Registrierung und Versicherungshöhe. -/
theorem treuhandregister_140d :
    (angaben140d ⟨2026, 1, 1⟩).map List.length = some 6 ∧ angaben140d ⟨2024, 12, 31⟩ = none ∧
    auskunftTreugeber140d ⟨2026, 1, 1⟩ true true = some .ja ∧ auskunftTreugeber140d ⟨2026, 1, 1⟩ true false = some .offen ∧
    auskunftTreugeber140d ⟨2026, 1, 1⟩ false true = some .offen := by
  decide

/-- Fremde Daten nur mit Zustimmung; Speichern auf Antrag. -/
theorem archiv_140e :
    zugriff140e ⟨2026, 1, 1⟩ ⟨true, true, false⟩ = some true ∧ zugriff140e ⟨2026, 1, 1⟩ ⟨true, false, false⟩ = some false ∧
    zugriff140e ⟨2026, 1, 1⟩ ⟨false, true, false⟩ = some false ∧ zugriff140e ⟨2026, 1, 1⟩ ⟨false, false, true⟩ = some true ∧
    speichernAufAntrag140e ⟨2026, 1, 1⟩ true = some .ja ∧ speichernAufAntrag140e ⟨2026, 1, 1⟩ false = some .offen ∧
    aenderungBerechtigter140e ⟨2026, 1, 1⟩ = some "die Partei" := by
  decide

/-- Die ersten Tage der gelesenen Fassungen. -/
theorem stichtage_register :
    abRegister ⟨2018, 5, 25⟩ = true ∧ abRegister ⟨2018, 5, 24⟩ = false ∧ zugriff140e ⟨2018, 5, 24⟩ ⟨true, true, true⟩ = none ∧
    angaben140d ⟨2024, 12, 31⟩ = none ∧ (angaben140d ⟨2025, 1, 1⟩).isSome = true ∧
    auskunftTreugeber140d ⟨2024, 12, 31⟩ true true = none ∧ auskunftTreugeber140d ⟨2025, 1, 1⟩ true true = some .ja := by
  decide

end AustrianLawLean.NO.Register
