import AustrianLawLean.GewO.Handwerk100
import AustrianLawLean.GewO.Bestellungen54

/-!
# Inkasso, Lebensberatung, Berufsdetektive und Bewachung (§§ 118, 119, 129 GewO 1994)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 118 (`NOR40032625`), § 119 (`NOR40058392`), § 129 (`NOR40247752`).

Zitate:
* **§ 118 GewO 1994:**
  * § 118 Abs 1: „Einer Gewerbeberechtigung für das Gewerbe der Inkassoinstitute (§ 94 Z 36) bedarf es für die Einziehung fremder Forderungen.“
  * § 118 Abs 2: „Die Gewerbetreibenden, die zur Ausübung des Gewerbes der Inkassoinstitute berechtigt sind, sind nicht berechtigt, Forderungen gerichtlich einzutreiben oder sich Forderungen abtreten zu lassen, auch wenn die Abtretung nur zu Zwecken der Einziehung erfolgen sollte.“
  * § 118 Abs 3: „Die Gewerbetreibenden, die zur Ausübung des Gewerbes der Inkassoinstitute berechtigt sind, sind zur Einziehung einer fremden Forderung, die dem Ersatz eines Schadens ohne Beziehung auf einen Vertrag (§ 1295 ABGB) dient, nur berechtigt, wenn diese Forderung unbestritten ist.“
* **§ 119 GewO 1994:**
  * § 119 Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Lebens- und Sozialberatung (§ 94 Z 46) bedarf es für die Beratung und Betreuung von Menschen, insbesondere im Zusammenhang mit Persönlichkeitsproblemen, Ehe- und Familienproblemen, Erziehungsproblemen, Berufsproblemen und sexuellen Problemen.“
  * § 119 Abs 1 Satz 2: „Dazu gehört auch die psychologische Beratung mit Ausnahme der Psychotherapie.“
  * § 119 Abs 1 Satz 3: „Personen, die das Gewerbe der Lebens- und Sozialberatung ausüben, sind auch zur Ausübung von Ernährungsberatung berechtigt, wenn sie die erfolgreiche Absolvierung der Studienrichtung Ernährungswissenschaften an einer inländischen Universität oder die erfolgreiche Ausbildung zum Diätassistenten/zur Diätassistentin nachweisen.“
  * § 119 Abs 1 Satz 4: „Personen, die das Gewerbe der Lebens- und Sozialberatung ausüben, sind auch zur sportwissenschaftlichen Beratung berechtigt, wenn sie die erfolgreiche Absolvierung der Studienrichtungen Sportwissenschaften oder Leibeserziehung an einer inländischen Universität oder einen Diplomabschluss in einer Trainerausbildung an einer Sportakademie des Bundes nachweisen.“
  * § 119 Abs 2: „Personen, die den Befähigungsnachweis für das Gewerbe der Lebens- und Sozialberatung in vollem Umfang erbringen, dürfen die Bezeichnung … Diplom-Lebensberater/Diplom-Lebensberaterin … führen.“
  * § 119 Abs 3: „Gewerbetreibende, die zur Ausübung des Gewerbes der Lebens- und Sozialberatung berechtigt sind, dürfen zur Ausübung der im Abs. 1 genannten Tätigkeiten nur Arbeitnehmer verwenden, die eigenberechtigt sind und die für diese Verwendung erforderliche fachliche Eignung besitzen.“
  * § 119 Abs 4 Satz 1: „Gewerbetreibende, die zur Ausübung des Gewerbes der Lebens- und Sozialberatung berechtigt sind, sowie deren Arbeitnehmer sind zur Verschwiegenheit über die ihnen anvertrauten Angelegenheiten verpflichtet.“
  * § 119 Abs 4 Satz 2: „Diese Verschwiegenheitspflicht besteht nicht, wenn und insoweit der Auftraggeber ausdrücklich von dieser Pflicht entbindet.“
  * § 119 Abs 5 Satz 1: „Für die Veranstaltung des Lehrganges für Lebens- und Sozialberatung bedarf es der Genehmigung durch die beim Fachverband des Allgemeinen Gewerbes eingerichtete Zertifizierungsstelle.“
  * § 119 Abs 5 Satz 2: „Die Genehmigung ist auf Antrag zu erteilen, wenn“
  * § 119 Abs 5 Z 1: „die für die Lehrgangsveranstaltung verantwortlichen Personen die erforderliche fachliche Eignung besitzen,“
  * § 119 Abs 5 Z 2: „die Personen, die zur Vermittlung der Methoden der Lebens- und Sozialberatung und der Krisenintervention herangezogen werden, fachlich geeignet sind,“
  * § 119 Abs 5 Z 3: „das Ausbildungscurriculum die vorgeschriebenen Lehrinhalte aufweist und Maßnahmen zur Sicherung der Qualität vorsieht und“
  * § 119 Abs 5 Z 4: „der Lehrgangsveranstalter über die zur Ausbildung erforderliche Einrichtung und Ausstattung verfügt.“
  * § 119 Abs 5 Schlussteil Satz 1: „Zeugnisse nicht genehmigter Lehrgänge sind bei der Anmeldung des Gewerbes nicht zu berücksichtigen.“
  * § 119 Abs 5 Schlussteil Satz 2: „Die Genehmigung ist zu widerrufen, wenn die Voraussetzungen für ihre Erteilung nicht mehr zur Gänze erfüllt sind.“
  * § 119 Abs 5 Schlussteil Satz 3: „Die Lehrgangsveranstalter haben jede Änderung des Ausbildungscurriculums und des fachlich qualifizierten Personals der Zertifizierungsstelle anzuzeigen.“
* **§ 129 GewO 1994:**
  * § 129 Abs 1 Satz 1: „Einer Gewerbeberechtigung für das Gewerbe der Berufsdetektive (§ 94 Z 62) bedarf es für“
  * § 129 Abs 1 Z 1: „die Erteilung von Auskünften über Privatverhältnisse,“
  * § 129 Abs 1 Z 2: „die Vornahme von Erhebungen über strafbare Handlungen,“
  * § 129 Abs 1 Z 3: „die Beschaffung von Beweismitteln für Zwecke eines gerichtlichen oder verwaltungsbehördlichen Verfahrens,“
  * § 129 Abs 1 Z 4: „die Ausforschung von verschollenen oder sich verborgen haltenden Personen, der Verfasser, Schreiber oder Absender anonymer Briefe, der Urheber oder Verbreiter von Verleumdungen, Verdächtigungen oder Beleidigungen,“
  * § 129 Abs 1 Z 5: „die Beobachtung und Kontrolle der Treue von Arbeitnehmern,“
  * § 129 Abs 1 Z 6: „die Beobachtung von Kunden in Geschäftslokalen,“
  * § 129 Abs 1 Z 7: „den Schutz von Personen,“
  * § 129 Abs 1 Z 8: „Das Aufspüren von Geräten zur unberechtigten Übertragung von Bild und Ton, von elektronisch gespeicherten Daten und der damit verbundenen Schutzmaßnahmen Z 2 bleibt von dieser Bestimmung unberührt.“
  * § 129 Abs 2: „Gewerbetreibende, die zur Ausübung des Gewerbes der Berufsdetektive berechtigt sind, sind nicht zur Erteilung von Auskünften über Kreditverhältnisse zu geschäftlichen Zwecken berechtigt.“
  * § 129 Abs 3: „Die Behörde hat den zur Ausübung des Gewerbes der Berufsdetektive Berechtigten auf Antrag eine Gewerbelegitimation im Sinne des § 62 auszustellen.“
  * § 129 Abs 4: „Einer Gewerbeberechtigung für das Bewachungsgewerbe (§ 94 Z 62) unterliegt die Bewachung von Betrieben, Gebäuden, Anlagen, Baustellen, Grundstücken und von beweglichen Sachen sowie der Betrieb von Notrufzentralen.“
  * § 129 Abs 5 Satz 1: „Zu den im Abs. 4 genannten Tätigkeiten gehören insbesondere auch folgende Tätigkeiten:“
  * § 129 Abs 5 Z 1: „Sicherung und Regelung des Personen- und Fahrzeugverkehrs in Betrieben, in Gebäuden, auf Grundstücken und auf Verkehrswegen aller Art, insbesondere auch die Überwachung der Einhaltung der für den Personen- und Fahrzeugverkehr geltenden Rechtsvorschriften, die Fahrzeug- und Transportbegleitung, sofern es sich um den Transport gefährlicher Güter handelt, die Vornahme von Sicherheitskontrollen im Personen- und Fahrzeugverkehr, auch hinsichtlich mitgeführter oder aufgegebener Gepäck- oder Poststücke;“
  * § 129 Abs 5 Z 2: „Sicherung und Regelung des Personen- und Fahrzeugverkehrs auf Baustellen, jedoch unbeschadet der Rechte der für eine Baustelle verantwortlichen Gewerbetreibenden;“
  * § 129 Abs 5 Z 3: „Durchführung von Transporten von Geld und Wertgegenständen mit Fahrzeugen des Straßenverkehrs, soweit es für diese Tätigkeit nicht einer Gewerbeberechtigung gemäß dem Güterbeförderungsgesetz bedarf;“
  * § 129 Abs 5 Z 4: „Portierdienste;“
  * § 129 Abs 5 Z 5: „Ordner- und Kontrolldienste bei Veranstaltungen;“
  * § 129 Abs 5 Z 6: „Betriebsfeuerwehrdienste und Betriebslöschtruppdienste.“
  * § 129 Abs 6 Satz 1: „Der Gebrauch einer einheitlichen Berufskleidung bei Ausübung des Bewachungsgewerbes bedarf der Genehmigung des Bundesministers für Wirtschaft und Arbeit.“
  * § 129 Abs 6 Satz 2: „Diese ist zu erteilen, wenn eine Verwechslung mit Uniformen des öffentlichen Sicherheitsdienstes, der Zollverwaltung, der Justizwache und des Bundesheeres nicht zu befürchten ist.“
  * § 129 Abs 6 Satz 3: „Jedenfalls müssen auf allen Bekleidungsteilen, welche als Oberbekleidung Verwendung finden, deutlich erkennbare Bezeichnungen im Sinne der §§ 63 ff angebracht sein.“
  * § 129 Abs 6 Satz 4: „Die Genehmigung ist vom Bundesminister für Wirtschaft und Arbeit zu widerrufen, wenn auf Grund von Änderungen der Uniformen des öffentlichen Sicherheitsdienstes, der Zollverwaltung, der Justizwache oder des Bundesheeres eine Verwechslung der genehmigten Berufskleidung mit den neuen Uniformen der genannten staatlichen Organe nicht ausgeschlossen werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS-Abfrage vom 25. Dezember 2026 (Rechtssätze): VwGH ‚GewO 1994 § 118‘ 1, ‚§ 129‘ 7 Treffer; Justiz ‚§ 118‘ 1 Treffer. § 119 wurde nicht abgefragt.

* **OGH 1 Ob 46/03a** (RS0118730, 10. Februar 2004): Inkassoinstitute dürfen Forderungen nicht gerichtlich eintreiben, auch nicht nach einer Abtretung in eigenem Namen: ECLI:AT:OGH0002:2004:RS0118730.
* **VwGH Ra 2025/11/0065** (28. April 2026) und **Ra 2026/01/0089** (3. August 2026): Die §§ 129 und 130 geben Sicherheitsgewerben keine Befugnis zur Parteienvertretung: ECLI:AT:VWGH:2026:RA2025110065.L08, ECLI:AT:VWGH:2026:RA2026010089.L01.

## Spannungen

### Ein Satzfragment in der Liste der Detektivtätigkeiten
**Art:** Novelle

**Wortlaut:** § 129 Abs 1 Z 8 (`NOR40247752`): ‚Das Aufspüren von Geräten zur unberechtigten Übertragung von Bild und Ton, von elektronisch gespeicherten Daten und der damit verbundenen Schutzmaßnahmen Z 2 bleibt von dieser Bestimmung unberührt.‘ Zwischen Aufzählung und Vorbehalt fehlt ein Satzende.

**Modell:** `sicherheitsgewerbe` weist das Aufspüren dem Detektivgewerbe zu.

## Befunde

* **Inkassobüros dürfen nicht vor Gericht klagen (`inkasso_ohne_gericht_und_abtretung`).** Sie dürfen sich Forderungen auch nicht abtreten lassen; Schadenersatz ohne Vertrag dürfen sie nur einziehen, wenn er unbestritten ist.
* **Lebensberater beraten zu Ernährung und Sport nur mit dem passenden Studium oder der Ausbildung (`beratung_und_nachweise`).**
* **Schweigen müssen sie, soweit der Auftraggeber sie nicht ausdrücklich entbindet (`verschwiegenheit_nur_soweit_entbunden`).**
* **Personenschutz ist Sache der Berufsdetektive, Objektschutz der Bewachung (`detektiv_oder_bewachung`).**

## Annahmen

* ‚Psychotherapie‘ ist von der psychologischen Beratung ausgenommen und fällt aus dieser Stelle nicht unter das Gewerbe; ihr eigenes Recht ist nicht modelliert.
* Bei § 129 Abs 5 Z 3 ist Eingabe, ob der Transport eine Güterbeförderungsberechtigung bräuchte.
* Die Berufskleidung: ‚Verwechslung zu befürchten‘ und ‚nicht ausgeschlossen‘ sind Wertungen.

## Nicht modelliert


Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 118, 119, 129 GewO | `inkasso_ohne_gericht_und_abtretung`, `verschwiegenheit_nur_soweit_entbunden`, `detektiv_oder_bewachung`

namespace AustrianLawLean.GewO.Beratung118

open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Handwerk100 (Berechtigung)
open AustrianLawLean.GewO.Bestellungen54 (Anspruch62 anspruchAufLegitimation)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def fassung118 : Datum := ⟨2002, 8, 1⟩
def fassung119 : Datum := ⟨2004, 11, 30⟩
def fassung129 : Datum := ⟨2025, 1, 1⟩

/-! ## § 118: Inkassoinstitute -/

/-- Was mit der Forderung geschieht. -/
inductive Inkassohandlung where
  /-- Außergerichtlich einziehen; `deliktOhneVertrag`: Schadenersatz nach § 1295 ABGB ohne Beziehung auf einen Vertrag. -/
  | einziehen (deliktOhneVertrag : Bool) (unbestritten : Wertung)
  | gerichtlichEintreiben
  /-- Forderung abtreten lassen, auch nur zur Einziehung. -/
  | abtretenLassen
  deriving Repr

inductive Inkassoantwort where
  | gestattet
  | verboten
  | offen
  deriving DecidableEq, Repr

/-- **§ 118 Abs 2 und 3:** Darf das Inkassoinstitut das? Gerichtlich eintreiben und sich abtreten lassen: nein. Deliktische Schadenersatzforderungen
    ohne Vertrag: nur unbestrittene.

    @key 10007517/p118/abs2
    @key 10007517/p118/abs3 -/
def inkassoDarf (tag : Datum) (h : Inkassohandlung) : Option Inkassoantwort :=
  seit fassung118 tag (match h with
    | .gerichtlichEintreiben => .verboten
    | .abtretenLassen => .verboten
    | .einziehen false _ => .gestattet
    | .einziehen true .ja => .gestattet
    | .einziehen true .nein => .verboten
    | .einziehen true .offen => .offen)

/-- **§ 118 Abs 1:** Braucht es das Gewerbe? Für die Einziehung fremder Forderungen. Bei eigenen Forderungen sagt die Stelle nichts.

    @key 10007517/p118/abs1 -/
def inkassoGewerbe (tag : Datum) (fremdeForderung : Bool) : Option Berechtigung :=
  seit fassung118 tag (if fremdeForderung then .brauchtGewerbe else .ausDieserStelleNicht)

/-! ## § 119: Lebens- und Sozialberatung -/

inductive Beratungsgegenstand where
  /-- Persönlichkeits-, Ehe-, Familien-, Erziehungs-, Berufs-, sexuelle Probleme und andere Beratung und Betreuung von Menschen, auch psychologische Beratung. -/
  | lebensberatung
  | psychotherapie
  /-- Ernährungsberatung; `studiumOderDiaet`: Ernährungswissenschaften an inländischer Universität oder Diätassistenz. -/
  | ernaehrung (studiumOderDiaet : Bool)
  /-- Sportwissenschaftliche Beratung. -/
  | sport (studiumOderTrainerdiplom : Bool)
  deriving DecidableEq, Repr

/-- **§ 119 Abs 1:** Braucht es das Gewerbe der Lebens- und Sozialberatung? Ernährungs- und sportwissenschaftliche Beratung: Recht der Lebens- und
    Sozialberater nur mit Nachweis. Psychotherapie ist ausgenommen.

    @key 10007517/p119/abs1/satz1
    @key 10007517/p119/abs1/satz2
    @key 10007517/p119/abs1/satz3
    @key 10007517/p119/abs1/satz4 -/
def lebensberatung (tag : Datum) (g : Beratungsgegenstand) : Option Berechtigung :=
  seit fassung119 tag (match g with
    | .lebensberatung => .brauchtGewerbe
    | .psychotherapie => .ausDieserStelleNicht
    | .ernaehrung n => if n then .nebenrecht else .ausDieserStelleNicht
    | .sport n => if n then .nebenrecht else .ausDieserStelleNicht)

/-- Umfang, in dem der Befähigungsnachweis erbracht ist. -/
inductive Befaehigungsumfang where
  | voll
  | eingeschraenkt
  | keiner
  deriving DecidableEq, Repr

/-- **§ 119 Abs 2:** ‚Diplom-Lebensberater‘: nur mit dem Befähigungsnachweis in vollem Umfang.

    @key 10007517/p119/abs2 -/
def diplomLebensberaterZulaessig (tag : Datum) (u : Befaehigungsumfang) : Option Bool :=
  seit fassung119 tag (decide (u = .voll))

/-- **§ 119 Abs 3:** Verwendbar sind nur eigenberechtigte Arbeitnehmer mit der fachlichen Eignung.

    @key 10007517/p119/abs3 -/
def beratungsArbeitnehmerZulaessig (tag : Datum) (eigenberechtigt : Bool) (fachlichGeeignet : Wertung) : Option Wertung :=
  seit fassung119 tag (Wertung.und (Wertung.ofBool eigenberechtigt) fachlichGeeignet)

/-- **§ 119 Abs 4:** Besteht die Verschwiegenheitspflicht über die anvertraute Angelegenheit? Sie entfällt, wenn und insoweit der Auftraggeber
    ausdrücklich entbindet.

    @key 10007517/p119/abs4/satz1
    @key 10007517/p119/abs4/satz2 -/
def verschwiegenheit (tag : Datum) (anvertraut ausdruecklichEntbunden angelegenheitErfasst : Bool) : Option Bool :=
  seit fassung119 tag (anvertraut && !(ausdruecklichEntbunden && angelegenheitErfasst))

/-- Die vier Voraussetzungen der Lehrgangsgenehmigung. -/
structure Lehrgang where
  verantwortlicheGeeignet : Wertung
  vermittelndeGeeignet : Wertung
  curriculumUndQualitaet : Wertung
  einrichtungVorhanden : Wertung
  deriving Repr

/-- **§ 119 Abs 5:** Ist die Genehmigung zu erteilen (auf Antrag; Widerruf, wenn nicht mehr zur Gänze erfüllt)? Zeugnisse nicht genehmigter Lehrgänge
    zählen bei der Anmeldung nicht.

    @key 10007517/p119/abs5/satz1
    @key 10007517/p119/abs5/satz2
    @key 10007517/p119/abs5/z1
    @key 10007517/p119/abs5/z2
    @key 10007517/p119/abs5/z3
    @key 10007517/p119/abs5/z4
    @key 10007517/p119/abs5/s1/satz2 -/
def lehrgangGenehmigungsfaehig (tag : Datum) (l : Lehrgang) : Option Wertung :=
  seit fassung119 tag (Wertung.und l.verantwortlicheGeeignet
    (Wertung.und l.vermittelndeGeeignet (Wertung.und l.curriculumUndQualitaet l.einrichtungVorhanden)))

/-- **§ 119 Abs 5 Schlussteil Satz 1:** Wird der Nachweis bei der Anmeldung berücksichtigt? Ein Lehrgangszeugnis nur, wenn der Lehrgang genehmigt ist;
    über andere Nachweise sagt der Satz nichts.

    @key 10007517/p119/abs5/s1/satz1 -/
def zeugnisZaehlt (tag : Datum) (istLehrgangszeugnis lehrgangGenehmigt : Bool) : Option Bool :=
  if istLehrgangszeugnis then seit fassung119 tag lehrgangGenehmigt else none

/-- **§ 119 Abs 5 Schlussteil Satz 3:** Muss der Veranstalter der Zertifizierungsstelle eine Änderung anzeigen? Änderungen des Curriculums oder des
    fachlich qualifizierten Personals.

    @key 10007517/p119/abs5/s1/satz3 -/
def aenderungAnzuzeigen (tag : Datum) (curriculumGeaendert qualifiziertesPersonalGeaendert : Bool) : Option Bool :=
  seit fassung119 tag (curriculumGeaendert || qualifiziertesPersonalGeaendert)

/-! ## § 129: Berufsdetektive und Bewachung -/

inductive Sicherheitstaetigkeit where
  | auskuenftePrivatverhaeltnisse
  | erhebungenStraftaten
  | beweismittelBeschaffen
  | ausforschungPersonen
  | treuekontrolleArbeitnehmer
  | beobachtungVonKunden
  | personenschutz
  /-- Aufspüren von Abhör- und Aufnahmegeräten (Z 8). -/
  | aufspuerenVonGeraeten
  /-- Bewachung von Betrieben, Gebäuden, Anlagen, Baustellen, Grundstücken, Sachen; Notrufzentralen. -/
  | bewachung
  /-- Personen- und Fahrzeugverkehr sichern (Betriebe, Gebäude, Grundstücke, Verkehrswege, Sicherheitskontrollen, Gefahrgutbegleitung). -/
  | verkehrSichern
  | baustellenverkehrSichern
  /-- Transport von Geld und Wertgegenständen; `gueterbefoerderungNoetig`: dafür bräuchte es das Güterbeförderungsgesetz. -/
  | geldtransport (gueterbefoerderungNoetig : Wertung)
  | portierdienst
  | ordnerdienstVeranstaltung
  | betriebsfeuerwehr
  | andere
  deriving Repr

inductive Sicherheitsgewerbe where
  | berufsdetektive
  | bewachung
  /-- Die Stelle weist die Tätigkeit keinem der beiden Gewerbe zu. -/
  | ausDieserStelleKeines
  | offen
  deriving DecidableEq, Repr

/-- **§ 129 Abs 1, 4 und 5:** Welches Gewerbe? Zum Schutz von Personen ist der Detektiv berufen, die Bewachung von Sachen der Bewachung. Die
    Aufzählung des Abs 5 beginnt mit ‚insbesondere‘; ein dort nicht genannter Fall ist `offen`.

    @key 10007517/p129/abs1/satz1
    @key 10007517/p129/abs1/z1
    @key 10007517/p129/abs1/z2
    @key 10007517/p129/abs1/z3
    @key 10007517/p129/abs1/z4
    @key 10007517/p129/abs1/z5
    @key 10007517/p129/abs1/z6
    @key 10007517/p129/abs1/z7
    @key 10007517/p129/abs1/z8
    @key 10007517/p129/abs4
    @key 10007517/p129/abs5/satz1
    @key 10007517/p129/abs5/z1
    @key 10007517/p129/abs5/z2
    @key 10007517/p129/abs5/z3
    @key 10007517/p129/abs5/z4
    @key 10007517/p129/abs5/z5
    @key 10007517/p129/abs5/z6 -/
def sicherheitsgewerbe (tag : Datum) (t : Sicherheitstaetigkeit) : Option Sicherheitsgewerbe :=
  seit fassung129 tag (match t with
    | .auskuenftePrivatverhaeltnisse => .berufsdetektive
    | .erhebungenStraftaten => .berufsdetektive
    | .beweismittelBeschaffen => .berufsdetektive
    | .ausforschungPersonen => .berufsdetektive
    | .treuekontrolleArbeitnehmer => .berufsdetektive
    | .beobachtungVonKunden => .berufsdetektive
    | .personenschutz => .berufsdetektive
    | .aufspuerenVonGeraeten => .berufsdetektive
    | .bewachung => .bewachung
    | .verkehrSichern => .bewachung
    | .baustellenverkehrSichern => .bewachung
    | .geldtransport g => (match g with | .ja => .ausDieserStelleKeines | .nein => .bewachung | .offen => .offen)
    | .portierdienst => .bewachung
    | .ordnerdienstVeranstaltung => .bewachung
    | .betriebsfeuerwehr => .bewachung
    | .andere => .offen)

/-- **§ 129 Abs 2:** Auskünfte über Kreditverhältnisse zu geschäftlichen Zwecken: Berufsdetektive dürfen sie nicht erteilen.

    @key 10007517/p129/abs2 -/
def detektivKreditauskunftVerboten (tag : Datum) (kreditverhaeltnisse geschaeftlicherZweck : Bool) : Option Bool :=
  seit fassung129 tag (kreditverhaeltnisse && geschaeftlicherZweck)

/-- **§ 129 Abs 3:** Anspruch auf eine Gewerbelegitimation im Sinne des § 62. Ohne Gewerbeberechtigung nicht; sonst entscheidet § 62 Abs 1 (Antrag,
    Identitätsnachweis, Daten; `Bestellungen54.anspruchAufLegitimation`).

    @key 10007517/p129/abs3 -/
def detektivLegitimation (tag : Datum) (berechtigt antrag identitaetNachgewiesen datenEnthalten : Bool) : Option Anspruch62 :=
  (seit fassung129 tag ()).bind fun _ =>
    if berechtigt then anspruchAufLegitimation tag .gewerbetreibender true antrag identitaetNachgewiesen datenEnthalten else some .keinAnspruch

/-- **§ 129 Abs 6 Satz 1 und 2:** Darf die einheitliche Berufskleidung der Bewachung getragen werden (genehmigt, keine Verwechslungsgefahr mit den
    genannten Uniformen) und sind die Kennzeichnungen nach §§ 63 ff angebracht?

    @key 10007517/p129/abs6/satz1
    @key 10007517/p129/abs6/satz3 -/
def berufskleidungZulaessig (tag : Datum) (genehmigt bezeichnungAufOberbekleidung : Bool) : Option Bool :=
  seit fassung129 tag (genehmigt && bezeichnungAufOberbekleidung)

/-- **§ 129 Abs 6 Satz 2 und 4:** Ist die Genehmigung zu erteilen (keine Verwechslung zu befürchten), und bei geänderten Uniformen zu widerrufen
    (Verwechslung nicht ausgeschlossen)?

    @key 10007517/p129/abs6/satz2 -/
def berufskleidungGenehmigen (tag : Datum) (verwechslungZuBefuerchten : Wertung) : Option Wertung :=
  seit fassung129 tag (Wertung.nicht verwechslungZuBefuerchten)

/-- @key 10007517/p129/abs6/satz4 -/
def berufskleidungWiderrufen (tag : Datum) (uniformAenderung : Bool) (verwechslungNichtAusgeschlossen : Wertung) : Option Wertung :=
  seit fassung129 tag (Wertung.und (Wertung.ofBool uniformAenderung) verwechslungNichtAusgeschlossen)

/-! ## Sätze -/

theorem inkasso_ohne_gericht_und_abtretung :
    inkassoDarf ⟨2026, 12, 25⟩ .gerichtlichEintreiben = some .verboten ∧
    inkassoDarf ⟨2026, 12, 25⟩ .abtretenLassen = some .verboten ∧
    inkassoDarf ⟨2026, 12, 25⟩ (.einziehen false .nein) = some .gestattet ∧
    inkassoDarf ⟨2026, 12, 25⟩ (.einziehen true .ja) = some .gestattet ∧
    inkassoDarf ⟨2026, 12, 25⟩ (.einziehen true .nein) = some .verboten ∧
    inkassoDarf ⟨2026, 12, 25⟩ (.einziehen true .offen) = some .offen ∧
    inkassoGewerbe ⟨2026, 12, 25⟩ true = some .brauchtGewerbe ∧ inkassoGewerbe ⟨2026, 12, 25⟩ false = some .ausDieserStelleNicht := by decide

theorem beratung_und_nachweise :
    lebensberatung ⟨2026, 12, 25⟩ .lebensberatung = some .brauchtGewerbe ∧
    lebensberatung ⟨2026, 12, 25⟩ .psychotherapie = some .ausDieserStelleNicht ∧
    lebensberatung ⟨2026, 12, 25⟩ (.ernaehrung true) = some .nebenrecht ∧
    lebensberatung ⟨2026, 12, 25⟩ (.ernaehrung false) = some .ausDieserStelleNicht ∧
    lebensberatung ⟨2026, 12, 25⟩ (.sport true) = some .nebenrecht ∧
    lebensberatung ⟨2026, 12, 25⟩ (.sport false) = some .ausDieserStelleNicht ∧
    diplomLebensberaterZulaessig ⟨2026, 12, 25⟩ .voll = some true ∧
    diplomLebensberaterZulaessig ⟨2026, 12, 25⟩ .eingeschraenkt = some false ∧
    beratungsArbeitnehmerZulaessig ⟨2026, 12, 25⟩ true .ja = some .ja ∧
    beratungsArbeitnehmerZulaessig ⟨2026, 12, 25⟩ false .ja = some .nein := by decide

/-- Die Entbindung wirkt nur, insoweit sie reicht. -/
theorem verschwiegenheit_nur_soweit_entbunden :
    verschwiegenheit ⟨2026, 12, 25⟩ true true true = some false ∧
    verschwiegenheit ⟨2026, 12, 25⟩ true true false = some true ∧
    verschwiegenheit ⟨2026, 12, 25⟩ true false true = some true ∧
    verschwiegenheit ⟨2026, 12, 25⟩ false false false = some false := by decide

theorem lehrgang_vier_voraussetzungen :
    lehrgangGenehmigungsfaehig ⟨2026, 12, 25⟩ ⟨.ja, .ja, .ja, .ja⟩ = some .ja ∧
    lehrgangGenehmigungsfaehig ⟨2026, 12, 25⟩ ⟨.ja, .ja, .ja, .nein⟩ = some .nein ∧
    lehrgangGenehmigungsfaehig ⟨2026, 12, 25⟩ ⟨.ja, .nein, .ja, .ja⟩ = some .nein ∧
    zeugnisZaehlt ⟨2026, 12, 25⟩ true false = some false ∧ zeugnisZaehlt ⟨2026, 12, 25⟩ true true = some true ∧
    zeugnisZaehlt ⟨2026, 12, 25⟩ false true = none ∧
    aenderungAnzuzeigen ⟨2026, 12, 25⟩ true false = some true ∧ aenderungAnzuzeigen ⟨2026, 12, 25⟩ false true = some true ∧
    aenderungAnzuzeigen ⟨2026, 12, 25⟩ false false = some false := by decide

theorem detektiv_oder_bewachung :
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .auskuenftePrivatverhaeltnisse = some .berufsdetektive ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .erhebungenStraftaten = some .berufsdetektive ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .beweismittelBeschaffen = some .berufsdetektive ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .ausforschungPersonen = some .berufsdetektive ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .treuekontrolleArbeitnehmer = some .berufsdetektive ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .beobachtungVonKunden = some .berufsdetektive ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .personenschutz = some .berufsdetektive ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .aufspuerenVonGeraeten = some .berufsdetektive ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .bewachung = some .bewachung ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .verkehrSichern = some .bewachung ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .baustellenverkehrSichern = some .bewachung ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ (.geldtransport .ja) = some .ausDieserStelleKeines ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ (.geldtransport .nein) = some .bewachung ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ (.geldtransport .offen) = some .offen ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .portierdienst = some .bewachung ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .ordnerdienstVeranstaltung = some .bewachung ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .betriebsfeuerwehr = some .bewachung ∧
    sicherheitsgewerbe ⟨2026, 12, 25⟩ .andere = some .offen := by decide

theorem detektiv_und_berufskleidung :
    detektivKreditauskunftVerboten ⟨2026, 12, 25⟩ true true = some true ∧
    detektivKreditauskunftVerboten ⟨2026, 12, 25⟩ true false = some false ∧
    detektivKreditauskunftVerboten ⟨2026, 12, 25⟩ false true = some false ∧
    detektivLegitimation ⟨2026, 12, 25⟩ true true true true = some .besteht ∧
    detektivLegitimation ⟨2026, 12, 25⟩ true false true true = some .keinAnspruch ∧
    detektivLegitimation ⟨2026, 12, 25⟩ false true true true = some .keinAnspruch ∧
    detektivLegitimation ⟨2026, 12, 25⟩ true true false true = some .antragUnvollstaendig ∧
    berufskleidungZulaessig ⟨2026, 12, 25⟩ true true = some true ∧ berufskleidungZulaessig ⟨2026, 12, 25⟩ true false = some false ∧
    berufskleidungZulaessig ⟨2026, 12, 25⟩ false true = some false ∧
    berufskleidungGenehmigen ⟨2026, 12, 25⟩ .nein = some .ja ∧ berufskleidungGenehmigen ⟨2026, 12, 25⟩ .ja = some .nein ∧
    berufskleidungWiderrufen ⟨2026, 12, 25⟩ true .ja = some .ja ∧ berufskleidungWiderrufen ⟨2026, 12, 25⟩ false .ja = some .nein := by decide

/-- Am Tag vor dem Beginn der gelesenen Fassung gibt es keine Antwort, ab dem Beginn eine. -/
theorem beratung_fassungsgrenzen_gewo5 :
    (inkassoDarf ⟨2002, 7, 31⟩ .gerichtlichEintreiben).isSome = false ∧ (inkassoDarf ⟨2002, 8, 1⟩ .gerichtlichEintreiben).isSome = true ∧
    (inkassoGewerbe ⟨2002, 7, 31⟩ true).isSome = false ∧ (inkassoGewerbe ⟨2002, 8, 1⟩ true).isSome = true ∧
    (lebensberatung ⟨2004, 11, 29⟩ .lebensberatung).isSome = false ∧ (lebensberatung ⟨2004, 11, 30⟩ .lebensberatung).isSome = true ∧
    (diplomLebensberaterZulaessig ⟨2004, 11, 29⟩ .voll).isSome = false ∧ (diplomLebensberaterZulaessig ⟨2004, 11, 30⟩ .voll).isSome = true ∧
    (beratungsArbeitnehmerZulaessig ⟨2004, 11, 29⟩ true .ja).isSome = false ∧ (beratungsArbeitnehmerZulaessig ⟨2004, 11, 30⟩ true .ja).isSome = true ∧
    (verschwiegenheit ⟨2004, 11, 29⟩ true true true).isSome = false ∧ (verschwiegenheit ⟨2004, 11, 30⟩ true true true).isSome = true ∧
    (lehrgangGenehmigungsfaehig ⟨2004, 11, 29⟩ ⟨.ja, .ja, .ja, .ja⟩).isSome = false ∧ (lehrgangGenehmigungsfaehig ⟨2004, 11, 30⟩ ⟨.ja, .ja, .ja, .ja⟩).isSome = true ∧
    (zeugnisZaehlt ⟨2004, 11, 29⟩ true false).isSome = false ∧ (zeugnisZaehlt ⟨2004, 11, 30⟩ true false).isSome = true ∧
    (aenderungAnzuzeigen ⟨2004, 11, 29⟩ true false).isSome = false ∧ (aenderungAnzuzeigen ⟨2004, 11, 30⟩ true false).isSome = true ∧
    (sicherheitsgewerbe ⟨2024, 12, 31⟩ .auskuenftePrivatverhaeltnisse).isSome = false ∧ (sicherheitsgewerbe ⟨2025, 1, 1⟩ .auskuenftePrivatverhaeltnisse).isSome = true ∧
    (detektivKreditauskunftVerboten ⟨2024, 12, 31⟩ true true).isSome = false ∧ (detektivKreditauskunftVerboten ⟨2025, 1, 1⟩ true true).isSome = true ∧
    (detektivLegitimation ⟨2024, 12, 31⟩ false true true true).isSome = false ∧ (detektivLegitimation ⟨2024, 12, 31⟩ true true true true).isSome = false ∧ (detektivLegitimation ⟨2025, 1, 1⟩ true true true true).isSome = true ∧
    (berufskleidungZulaessig ⟨2024, 12, 31⟩ true true).isSome = false ∧ (berufskleidungZulaessig ⟨2025, 1, 1⟩ true true).isSome = true ∧
    (berufskleidungGenehmigen ⟨2024, 12, 31⟩ .nein).isSome = false ∧ (berufskleidungGenehmigen ⟨2025, 1, 1⟩ .nein).isSome = true ∧
    (berufskleidungWiderrufen ⟨2024, 12, 31⟩ true .ja).isSome = false ∧ (berufskleidungWiderrufen ⟨2025, 1, 1⟩ true .ja).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Beratung118
