import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Stichtag

/-!
# Führerscheinregister: Daten und Zugriffe (§§ 16, 16a, 16b FSG)

Welche Daten stehen im Register, wer darf sie sehen und wer eintragen? Das Gesetz zählt die Daten auf; sie sind hier eine Tabelle, die Zugriffe eine zweite.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 16 (`NOR40277341`), § 16a (`NOR40277404`), § 16b (`NOR40277405`) FSG, Gesetzesnummer `10012723`; Vorfassungen bis 31. August 2026: § 16a (`NOR40277342`), § 16b (`NOR40277343`).
Die Zugriffstabelle gilt für die Fassung ab 1. September 2026 (§ 43 Abs 36); für frühere Tage antwortet sie `offen`.

§ 16 Abs 1 FSG (Auszug): „Verantwortlicher im Sinne des Art. 4 Z 7 DSGVO ist aufgrund Art. 10 Abs. 1 Z 9 B-VG das Bundesministerium für Innovation, Mobilität und Infrastruktur, welches auch das Verfahrensverzeichnis gemäß Art. 30 DSGVO führt.“ Weiters (Z 1) „ermitteln und verarbeiten die in § 16b Abs. 2 und 3 genannten Behörden in mittelbarer Bundesverwaltung die personenbezogenen Daten im Führerscheinregister im gesetzlichen Auftrag eigenverantwortlich und werden insoweit als Verantwortliche gemäß Art. 4 Z 7 DSGVO tätig;“ (Z 2) „ist der Landeshauptmann für die in § 16b Abs. 3a und 4b genannten Verarbeitungsvorgänge als Verantwortlicher gemäß Art. 4 Z 7 DSGVO tätig.“ Schlussteil: „Die in § 16b Abs. 1, 1a und 4 genannten sonstigen Stellen ermitteln und verarbeiten die personenbezogenen Daten im Führerscheinregister als Auftragsverarbeiter für die in Z 1 genannten Behörden gemäß Art. 28 DSGVO.“

§ 16 Abs 2 Satz 4 FSG: „Personenbezogene Daten der in § 16a Abs. 1 Z 10 bis 14 genannten Dritten dürfen nur verarbeitet werden, wenn deren Auswählbarkeit aus der Gesamtheit der gespeicherten Daten nicht vorgesehen ist.“

§ 16 Abs 3a Satz 2 FSG: „Die Suche nach Daten in Führerscheinregistern anderer EWR-Staaten darf nur aufgrund der vollständigen Eingabe von Vor- und Zunamen sowie des Geburtsdatums erfolgen.“

§ 16 Abs 5 FSG: „Hat eine Person, die gemäß § 37 Abs. 3 Z 1 und 2, Abs. 4 Z 2 oder gemäß § 99 Abs. 1 bis 1b, Abs. 2 lit. a, c und d StVO 1960 bestraft wurde, ihren Wohnsitz nicht innerhalb des örtlichen Wirkungsbereiches der Behörde, die das Verwaltungsstrafverfahren durchgeführt hat, so hat die Strafbehörde erster Instanz die Wohnsitzbehörde von der rechtskräftigen Bestrafung zu verständigen.“

§ 16a Abs 1 Satz 1 FSG: „Zum Zwecke der Erteilung oder Ausdehnung der Lenkberechtigung oder zur Durchführung sonstiger behördlicher Verfahren sind folgende Daten zu verarbeiten:“

§ 16a Abs 1 Z 1 lit o FSG: „Telefonnummer und E-Mailadresse, sofern vorhanden; diese Daten dürfen nur mit Zustimmung der betreffenden Person erfasst werden und nur zum Zweck der Führung von führerscheinrechtlichen Verfahren verwendet werden;“

§ 16a Abs 2 FSG: „Daten über Mopedausweise sind bis zur Mitteilung über das Ableben des Besitzers des Mopedausweises längstens aber 100 Jahre nach der erstmaligen Ausstellung des Mopedausweises aufzubewahren.“

§ 16b Abs 1 FSG (Auszug): „Die Fahrschule darf in die in § 16a Abs. 1 Z 1 lit. a bis i, l, m und Z 2 lit. a, b, c (soweit es das Ergebnis der Verkehrszuverlässigkeitsprüfung betrifft), d, e (soweit es das Ergebnis der Untersuchung betrifft), f (jedoch nicht den Grund für die Befristung, Beschränkung oder Auflage), g bis k und Z 3 lit. a bis e und l bis n genannten Daten Einsicht nehmen. Sofern die Lenkberechtigung aufgrund des ärztlichen Gutachtens durch Zahlencodes einzuschränken ist, dürfen diese Zahlencodes ausschließlich für die Erstellung des vorläufigen Führerscheines in nicht verbalisierter Form abgerufen werden.“

§ 16b Abs 1a Satz 1 FSG: „Der Verein von Kraftfahrzeugbesitzern, sofern er im Kraftfahrbeirat vertreten ist sowie die Schule, dürfen – soweit es für die Erteilung der Lenkberechtigung für die Klasse AM erforderlich ist – in die in § 16a Abs. 1 Z 1 lit. a bis i, l, m und Z 2 lit. a, b, c (soweit es das Ergebnis der Verkehrszuverlässigkeitsprüfung betrifft), e (soweit es das Ergebnis der Untersuchung betrifft), f (jedoch nicht den Grund für die Befristung, Beschränkung oder Auflage), g, h und Z 3 lit. a bis e und l bis n genannten Daten Einsicht nehmen.“

§ 16b Abs 6 FSG (Auszug): „Eine Suche von Daten einzelner Antragsteller durch die in Abs. 1, 1a und 4 genannten beteiligten Stellen darf nur mit engen Suchkriterien erfolgen und nur entweder“ (Z 1) „zumindest über die Eingabe des Vor- und Zunamens sowie des Geburtsdatums oder“ (Z 2) „die Antragsnummer“ Schlussteil: „möglich sein. Die in Abs. 1, 1a und 4 genannten beteiligten Stellen dürfen die ihnen zugänglichen oder von ihnen verarbeiteten personenbezogenen Daten der Führerscheinbesitzer nur für die Erfüllung der ihnen im Rahmen dieses Bundesgesetzes übertragenen Aufgaben verarbeiten.“

§ 16b Abs 7 FSG: „Das Führerscheinregister hat eine vollständige Protokollierung aller erfolgter und versuchter Datenabfragen vorzunehmen aus der erkennbar ist, welcher Person welche Daten aus dem Führerscheinregister übermittelt wurde. Diese Protokolldaten sind zu speichern und drei Jahre nach der Entstehung dieser Daten zu löschen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Katalog

Die Aufzählung der Daten (§ 16a Abs 1) ist ein Katalog: Formalisiert sind die Zuordnung zu Stellen und die Regeln mit Voraussetzungen; die Felder stehen als Daten.

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zu „FSG 1997 §16“ (1 Treffer), „§16a“ und „§16b“ (je 0 Treffer in den Rechtssätzen); VfGH zu §§ 16 bis 16b nicht eigens, OGH laut Paketvorbereitung 0 Treffer zu jeder der drei Normen.

* VwGH 16. 12. 2004, 2004/11/0139 (ECLI:AT:VWGH:2004:2004110139.X02) ist zu § 16 und § 7 Abs 5 verzeichnet; der Rechtssatz ist hier nicht ausgewertet.

## Befunde

**Befund:** Die Fahrschule sieht Befristung, Beschränkung und Auflage, aber nach § 16b Abs 1 nicht den Grund (`fsg_fahrschule_zugriff`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 16b Abs 1a: Satz 1 gibt dem Verein und der Schule die Einsicht, Satz 2 verpflichtet nur den Verein zum Eintragen; § 16 Abs 2 Satz 2 spricht dagegen auch von den Schulen. Das Modell lässt die Eintragung durch die Schule offen.
* § 16b Abs 6: In Z 2 fehlt ‚über‘ (‚die Antragsnummer möglich sein‘); gemeint ist die Eingabe der Antragsnummer. Der Satz steht schon in der Fassung vom 1. Februar 2013 (`NOR40129858`).

## Annahmen

Ein Feld ist durch Ziffer und Buchstabe des § 16a Abs 1 bestimmt. Einschränkungen (‚soweit es … betrifft‘, Zweckbindung) gibt das Modell nur als ‚eingeschränkt‘ aus, nicht den Umfang.

Protokolldaten: Den dritten Jahrestag der Entstehung rechnet das Modell noch zur Speicherzeit (wie beim Mopedausweis); die Gegenlesart, dass schon an diesem Tag zu löschen ist, ist auch vertretbar.

Die Vormerkung wegen eines Delikts nach § 30a Abs 2 trägt nach § 30a Abs 1 die Behörde des Verwaltungsstrafverfahrens ein, bei gerichtlicher Verurteilung die des Hauptwohnsitzes; § 30a ist nicht Teil dieses Moduls.

## Nicht modelliert

* @nicht-modelliert 10012723/p16/abs1/satz1: Organisationsnorm: Verfahren und Verwaltung laufen über das Register.
* @nicht-modelliert 10012723/p16/abs1/satz2: Führung bei der Bundesrechenzentrum GmbH nach Datenschutzrecht.
* @nicht-modelliert 10012723/p16/abs2/satz3: Technische Einrichtung der eingeschränkten Bereiche.
* @nicht-modelliert 10012723/p16/abs3a/satz1: Technischer Weg der Auskünfte über das europäische System.
* @nicht-modelliert 10012723/p16/abs4: Weiterführen der Daten durch die neu zuständige Behörde.
* @nicht-modelliert 10012723/p16a/abs1/satz1: Zweck der Datenverarbeitung; die Daten selbst stehen in der Tabelle.
* @nicht-modelliert 10012723/p16a/abs1/z13/s1: Herkunft der Daten aus der Fahrschuldatenbank.
* @nicht-modelliert 10012723/p16b/abs1/s1/satz1: Anfragepflicht an das Melderegister bei den Verfahren.
* @nicht-modelliert 10012723/p16b/abs1/s1/satz2: Gebührenfreiheit der Anfrage, ohne Bedingung.
* @nicht-modelliert 10012723/p16b/abs1a/s1/satz1: Anfragepflicht des Vereins an das Melderegister.
* @nicht-modelliert 10012723/p16b/abs1a/s1/satz2: Gebührenfreiheit der Anfrage, ohne Bedingung.
* @nicht-modelliert 10012723/p16b/abs2/z5/satz2: Anmerkung zur aufgehobenen Z 6.
* @nicht-modelliert 10012723/p16b/abs3/z5: Art der Ausbildung ist kein Feld des § 16a.
* @nicht-modelliert 10012723/p16b/abs3/z6: Zahl der theoretischen Prüfungsantritte ist kein Feld des § 16a.
* @nicht-modelliert 10012723/p16b/abs3/z7: Zahl der praktischen Prüfungsantritte ist kein Feld des § 16a.
* @nicht-modelliert 10012723/p16b/abs4a/satz2: Auswertung zur Qualitätssicherung, Datenverwendung ohne Zugriffsregel.
* @nicht-modelliert 10012723/p16b/abs4b/satz2: Auswertung zur Qualitätssicherung, Datenverwendung ohne Zugriffsregel.
* @nicht-modelliert 10012723/p16b/abs6/satz1: Verantwortung für die Richtigkeit trägt die eintragende Stelle.
* @nicht-modelliert 10012723/p16b/abs6/satz2: Protokollierbarkeit der Zugriffe als technische Vorgabe an den Betreiber.
* @nicht-modelliert 10012723/p16b/abs7/satz1: Inhalt der Protokollierung als technische Vorgabe.
* @nicht-modelliert 10012723/p16b/abs8: Übermittlung pseudonymisierter Daten an Statistik Austria.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16 bis 16b FSG (Führerscheinregister: Daten, Einsicht, Eintragung) | `fsg_fahrschule_zugriff`, `fsg_uebermittlung`, `fsg_mopedausweis_frist`, `fsg_zugriffstabelle_ausbildung`, `fsg_zugriffstabelle_beteiligte`, `fsg_zugriffstabelle_behoerden`, `fsg_zugriffstabelle_qualitaet`, `fsg_behoerden_einsicht`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Fuehrerscheinregister16

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Datenfeld des § 16a Abs 1: Ziffer, Buchstabe (leer, wo die Ziffer keine hat) und Kurztext. -/
structure Feld where
  ziffer : String
  lit : String
  text : String
  deriving DecidableEq, Repr

/-- § 16a Abs 1 Z 1 bis 14 (Z 7 ist aufgehoben): die Daten im Register.

* @key 10012723/p16a/abs1/z1
* @key 10012723/p16a/abs1/z2
* @key 10012723/p16a/abs1/z3
* @key 10012723/p16a/abs1/z4
* @key 10012723/p16a/abs1/z5
* @key 10012723/p16a/abs1/z6
* @key 10012723/p16a/abs1/z8
* @key 10012723/p16a/abs1/z9
* @key 10012723/p16a/abs1/z10
* @key 10012723/p16a/abs1/z11
* @key 10012723/p16a/abs1/z12
* @key 10012723/p16a/abs1/z13
* @key 10012723/p16a/abs1/z13a
* @key 10012723/p16a/abs1/z14 -/
def felder : List Feld := [
  ⟨"1", "a", "Familienname"⟩,
  ⟨"1", "b", "Vorname(n)"⟩,
  ⟨"1", "c", "Geburtsdatum und Geburtsort"⟩,
  ⟨"1", "d", "Familienname laut Geburtsurkunde"⟩,
  ⟨"1", "e", "frühere Familiennamen"⟩,
  ⟨"1", "f", "akademische Grade"⟩,
  ⟨"1", "g", "Geschlecht"⟩,
  ⟨"1", "h", "Staatsbürgerschaft"⟩,
  ⟨"1", "i", "Wohnsitz"⟩,
  ⟨"1", "j", "bereichsspezifisches Personenkennzeichen Verkehr und Technik"⟩,
  ⟨"1", "k", "letzter ausländischer Wohnsitz"⟩,
  ⟨"1", "l", "Identitätsnachweis"⟩,
  ⟨"1", "m", "Namensänderung"⟩,
  ⟨"1", "n", "Datum des Todes"⟩,
  ⟨"1", "o", "Telefonnummer und E-Mail-Adresse (mit Zustimmung)"⟩,
  ⟨"2", "a", "Eingangsdatum"⟩,
  ⟨"2", "b", "Antrag auf Erteilung oder Ausdehnung"⟩,
  ⟨"2", "c", "Nachweise der Verkehrszuverlässigkeit"⟩,
  ⟨"2", "d", "Unterweisung in Sofortmaßnahmen oder Erster Hilfe"⟩,
  ⟨"2", "e", "Daten über die gesundheitliche Eignung"⟩,
  ⟨"2", "f", "Befristung, Beschränkung, Auflage samt Grund und Zahlencodes"⟩,
  ⟨"2", "g", "Zuweisung zum Amtsarzt"⟩,
  ⟨"2", "h", "Nachweis der Fahrausbildung"⟩,
  ⟨"2", "i", "Einteilung der Fahrprüfungen"⟩,
  ⟨"2", "j", "Antreten und Bestehen der Fahrprüfungen"⟩,
  ⟨"2", "k", "Grundqualifikation für Berufskraftfahrer"⟩,
  ⟨"3", "a", "Ausstellungsbehörde"⟩,
  ⟨"3", "b", "Klasse, Berechtigung oder Gruppe"⟩,
  ⟨"3", "c", "Datum der erstmaligen Erteilung und der Wiedererteilung"⟩,
  ⟨"3", "d", "Datum der Ausstellung"⟩,
  ⟨"3", "e", "Antragsnummer"⟩,
  ⟨"3", "f", "Lichtbild und Unterschrift"⟩,
  ⟨"3", "g", "Befristung, Beschränkung, Auflage samt Grund"⟩,
  ⟨"3", "h", "Daten des früheren Führerscheins bei Umschreibung oder Ersatz"⟩,
  ⟨"3", "i", "Erlöschen der Lenkberechtigung und Grund"⟩,
  ⟨"3", "j", "Abhandenkommen des Dokuments"⟩,
  ⟨"3", "k", "ausländische Führerscheine eines Verfahrensbeteiligten"⟩,
  ⟨"3", "l", "vorläufiger Führerschein und Kostenblatt"⟩,
  ⟨"3", "m", "Zustelladresse"⟩,
  ⟨"3", "n", "Wunsch nach bevorzugter Produktion"⟩,
  ⟨"4", "a", "Anordnung einer Nachschulung"⟩,
  ⟨"4", "b", "Daten über die Probezeit"⟩,
  ⟨"4", "c", "Entziehung, Lenkverbot, Befristung, Auflage, begleitende Maßnahme"⟩,
  ⟨"4", "d", "Wiederausfolgung, Aufhebung eines Lenkverbots, Wiedererteilung"⟩,
  ⟨"4", "e", "vorläufige Abnahme"⟩,
  ⟨"4", "f", "Abweisung eines Antrags"⟩,
  ⟨"4", "g", "Verzicht"⟩,
  ⟨"4", "h", "Vormerkungen und besondere Maßnahmen"⟩,
  ⟨"5", "a", "Bestrafungen, die zu einem Lenkverbot führen"⟩,
  ⟨"5", "b", "Bestrafungen, die zu Entziehung oder Abweisung führen"⟩,
  ⟨"5", "c", "Bestrafungen ohne Lenkberechtigung"⟩,
  ⟨"5", "d", "schwere Verstöße in der Probezeit"⟩,
  ⟨"5", "e", "Bestrafungen nach § 99 StVO und § 37 FSG"⟩,
  ⟨"5", "f", "Bestrafungen wegen Vormerkdelikten"⟩,
  ⟨"5", "g", "Lenkverbot nach § 99d StVO samt Fahrzeug"⟩,
  ⟨"6", "", "Bewilligungen für Ausbildungs- und Übungsfahrten"⟩,
  ⟨"8", "a", "Ausstellungsdatum des Ausweises"⟩,
  ⟨"8", "b", "Ausweisnummer"⟩,
  ⟨"8", "c", "Ende der Bewilligung"⟩,
  ⟨"8", "d", "Beginn und Ende der Entziehung"⟩,
  ⟨"9", "", "Stand der Herstellung des Führerscheins"⟩,
  ⟨"10", "a", "Name"⟩,
  ⟨"10", "b", "Adresse"⟩,
  ⟨"10", "c", "Bestellungszeitraum"⟩,
  ⟨"11", "a", "Personendaten der Sachverständigen"⟩,
  ⟨"11", "b", "Bestellungszeitraum"⟩,
  ⟨"11", "c", "Klassen"⟩,
  ⟨"11", "d", "Widerruf"⟩,
  ⟨"11", "e", "Aussetzung"⟩,
  ⟨"11", "f", "theoretische Weiterbildung"⟩,
  ⟨"11", "g", "praktische Weiterbildung"⟩,
  ⟨"11", "h", "zusätzlich angeordnete Weiterbildung"⟩,
  ⟨"11", "i", "durchgeführtes Audit"⟩,
  ⟨"11", "j", "Heranziehung als Auditor"⟩,
  ⟨"11", "k", "Heranziehung als Fahrprüferprüfer"⟩,
  ⟨"12", "a", "Name"⟩,
  ⟨"12", "b", "Adresse"⟩,
  ⟨"12", "c", "Bestellungszeitraum"⟩,
  ⟨"13", "a", "Name des Inhabers"⟩,
  ⟨"13", "b", "Adresse des Standorts"⟩,
  ⟨"13", "c", "Zeiten der Bewilligung"⟩,
  ⟨"13", "d", "Umfang der Bewilligung"⟩,
  ⟨"13", "e", "zugriffsberechtigte Bedienstete"⟩,
  ⟨"13", "f", "Fahrlehrer"⟩,
  ⟨"13a", "a", "Ausbildungsstellen und Leiter"⟩,
  ⟨"13a", "b", "Adressen der Ausbildungsstellen"⟩,
  ⟨"13a", "c", "zugriffsberechtigte Bedienstete"⟩,
  ⟨"14", "", "für Nachschulungen ermächtigte Einrichtungen"⟩]

/-- Die Stellen, die § 16b nennt, mit der Behörde des Abs 5 (Sprengel des Sitzes). -/
inductive Stelle where
  | fahrschule
  | verein
  | schule
  | aufsichtsperson
  | fahrpruefer
  | hersteller
  | wohnsitzbehoerde
  | verfahrensbehoerde
  | landeshauptmann
  | bundesministerium
  | sprengelbehoerde
  deriving DecidableEq, Repr

inductive Art where
  | einsicht
  | eintragung
  deriving DecidableEq, Repr

/-- Eine Zeile der Zugriffstabelle: Stelle, Art, Ziffer, Buchstaben (leer bei Ziffern ohne Buchstaben) und ob nur eingeschränkt. -/
structure Recht where
  stelle : Stelle
  art : Art
  ziffer : String
  lits : List String
  eingeschraenkt : Bool
  deriving Repr

private def aBisI : List String := ["a", "b", "c", "d", "e", "f", "g", "h", "i"]
private def z1Alle : List String := aBisI ++ ["j", "k", "l", "m", "n", "o"]
private def z2Alle : List String := ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k"]
private def z3Alle : List String := ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n"]
private def z11Alle : List String := ["a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k"]

/-- § 16b Abs 1 bis 5: die Zugriffe. `private` Buchstabenlisten sind die Aufzählungen des Gesetzes. Beim Verein und bei der Schule die Einsicht nur, soweit es für die Klasse AM erforderlich ist, beim Eintragen nur
die Z 2 soweit sie diese Klasse betrifft. Bundesministerium (Abs 4a) und Landeshauptmann (Abs 4b) sehen ihre Daten zur Qualitätssicherung der Fahrprüfung (‚eingeschränkt‘).

* @key 10012723/p16/abs2/satz2
* @key 10012723/p16b/abs1/satz1
* @key 10012723/p16b/abs1/satz3
* @key 10012723/p16b/abs1/z1
* @key 10012723/p16b/abs1/z2
* @key 10012723/p16b/abs1/z3
* @key 10012723/p16b/abs1/z4
* @key 10012723/p16b/abs1a/satz1
* @key 10012723/p16b/abs1a/satz2
* @key 10012723/p16b/abs1a/z1
* @key 10012723/p16b/abs1a/z2
* @key 10012723/p16b/abs1a/z3
* @key 10012723/p16b/abs2/satz1
* @key 10012723/p16b/abs2/z1
* @key 10012723/p16b/abs2/z2
* @key 10012723/p16b/abs2/z3
* @key 10012723/p16b/abs2/z3a
* @key 10012723/p16b/abs2/z4
* @key 10012723/p16b/abs2/z5/satz1
* @key 10012723/p16b/abs3/satz1
* @key 10012723/p16b/abs3/satz2
* @key 10012723/p16b/abs3/z1
* @key 10012723/p16b/abs3/z2
* @key 10012723/p16b/abs3/z3
* @key 10012723/p16b/abs3/z3a
* @key 10012723/p16b/abs3/z3b
* @key 10012723/p16b/abs3/z4
* @key 10012723/p16b/abs3a/satz1
* @key 10012723/p16b/abs3a/satz2
* @key 10012723/p16b/abs4/satz1
* @key 10012723/p16b/abs4/z1
* @key 10012723/p16b/abs4/z2
* @key 10012723/p16b/abs4/z3
* @key 10012723/p16b/abs4a/satz1
* @key 10012723/p16b/abs4a/satz3
* @key 10012723/p16b/abs4b/satz1
* @key 10012723/p16b/abs5 -/
def rechte : List Recht := [
  -- Fahrschule, Abs 1
  ⟨.fahrschule, .einsicht, "1", aBisI ++ ["l", "m"], false⟩,
  ⟨.fahrschule, .einsicht, "2", ["a", "b", "d", "g", "h", "i", "j", "k"], false⟩,
  ⟨.fahrschule, .einsicht, "2", ["c", "e", "f"], true⟩,
  ⟨.fahrschule, .einsicht, "3", ["a", "b", "c", "d", "e", "l", "m", "n"], false⟩,
  ⟨.fahrschule, .eintragung, "1", aBisI ++ ["l", "m"], false⟩,
  ⟨.fahrschule, .eintragung, "2", ["a", "b", "d", "h", "i"], false⟩,
  ⟨.fahrschule, .eintragung, "3", ["m", "n"], false⟩,
  ⟨.fahrschule, .eintragung, "6", [""], true⟩,
  -- Verein und Schule, Abs 1a
  ⟨.verein, .einsicht, "1", aBisI ++ ["l", "m"], false⟩,
  ⟨.verein, .einsicht, "2", ["a", "b", "g", "h"], false⟩,
  ⟨.verein, .einsicht, "2", ["c", "e", "f"], true⟩,
  ⟨.verein, .einsicht, "3", ["a", "b", "c", "d", "e", "l", "m", "n"], false⟩,
  ⟨.schule, .einsicht, "1", aBisI ++ ["l", "m"], false⟩,
  ⟨.schule, .einsicht, "2", ["a", "b", "g", "h"], false⟩,
  ⟨.schule, .einsicht, "2", ["c", "e", "f"], true⟩,
  ⟨.schule, .einsicht, "3", ["a", "b", "c", "d", "e", "l", "m", "n"], false⟩,
  ⟨.verein, .eintragung, "1", aBisI ++ ["l", "m"], false⟩,
  ⟨.verein, .eintragung, "2", ["a", "b", "h"], true⟩,
  ⟨.verein, .eintragung, "3", ["m", "n"], false⟩,
  -- Abs 4: Aufsichtsperson, Fahrprüfer, Hersteller
  ⟨.aufsichtsperson, .einsicht, "1", aBisI, false⟩,
  ⟨.aufsichtsperson, .einsicht, "2", ["a", "b"], false⟩,
  ⟨.aufsichtsperson, .eintragung, "2", ["j"], true⟩,
  ⟨.fahrpruefer, .einsicht, "1", aBisI, false⟩,
  ⟨.fahrpruefer, .einsicht, "2", ["a", "b"], false⟩,
  ⟨.fahrpruefer, .eintragung, "2", ["j", "k"], true⟩,
  ⟨.hersteller, .einsicht, "1", aBisI, false⟩,
  ⟨.hersteller, .einsicht, "2", ["a", "b"], false⟩,
  ⟨.hersteller, .eintragung, "9", [""], false⟩,
  -- Abs 2: Wohnsitzbehörde
  ⟨.wohnsitzbehoerde, .eintragung, "1", ["n"], false⟩,
  ⟨.wohnsitzbehoerde, .eintragung, "4", ["a", "c", "d", "e"], false⟩,
  ⟨.wohnsitzbehoerde, .eintragung, "4", ["b", "h"], true⟩,
  ⟨.wohnsitzbehoerde, .eintragung, "5", ["a", "b", "c", "d", "e"], false⟩,
  ⟨.wohnsitzbehoerde, .eintragung, "8", ["a", "b", "c", "d"], false⟩,
  -- Abs 3: die das Verfahren führende Behörde
  ⟨.verfahrensbehoerde, .eintragung, "1", z1Alle, false⟩,
  ⟨.verfahrensbehoerde, .eintragung, "2", z2Alle, false⟩,
  ⟨.verfahrensbehoerde, .eintragung, "3", z3Alle, false⟩,
  ⟨.verfahrensbehoerde, .eintragung, "4", ["b"], true⟩,
  ⟨.verfahrensbehoerde, .eintragung, "4", ["f", "g"], false⟩,
  ⟨.verfahrensbehoerde, .eintragung, "5", ["g"], false⟩,
  ⟨.verfahrensbehoerde, .eintragung, "6", [""], true⟩,
  -- Abs 3a, 4a, 4b: Landeshauptmann und Bundesministerium
  ⟨.landeshauptmann, .eintragung, "11", ["b", "c", "d", "e", "f", "g", "h", "i", "j", "k"], false⟩,
  ⟨.bundesministerium, .eintragung, "11", ["i", "j"], true⟩,
  ⟨.bundesministerium, .einsicht, "1", z1Alle, true⟩,
  ⟨.bundesministerium, .einsicht, "11", z11Alle, true⟩,
  ⟨.landeshauptmann, .einsicht, "1", z1Alle, true⟩,
  ⟨.landeshauptmann, .einsicht, "11", z11Alle, true⟩,
  -- Abs 5: Behörde im Sprengel des Sitzes
  ⟨.sprengelbehoerde, .eintragung, "10", ["a", "b", "c"], false⟩,
  ⟨.sprengelbehoerde, .eintragung, "12", ["a", "b", "c"], false⟩,
  ⟨.sprengelbehoerde, .eintragung, "13", ["a", "b", "c", "d", "e", "f"], false⟩,
  ⟨.sprengelbehoerde, .eintragung, "13a", ["a", "b", "c"], false⟩,
  ⟨.sprengelbehoerde, .eintragung, "14", [""], false⟩]

/-- Die Antwort auf ‚Darf diese Stelle das?‘. `nichtEingeraeumt`: § 16b gibt das Recht nicht. -/
inductive Zugriff where
  | ja
  | eingeschraenkt
  | nichtEingeraeumt
  | offen
  deriving DecidableEq, Repr

/-- Wohnsitzbehörde, verfahrensführende Behörde und Sprengelbehörde. -/
def istBehoerde : Stelle → Bool
  | .wohnsitzbehoerde | .verfahrensbehoerde | .sprengelbehoerde => true
  | _ => false

/-- § 16b: Was darf `stelle` (Einsicht oder Eintragung) beim Feld `ziffer`, `lit` am Tag `tag`? `fuerKlasseAM` (nur Verein und Schule) zählt bei der Einsicht und beim Eintragen der Z 2: Erforderlich für die Klasse AM
beziehungsweise diese betreffend. Beim Eintragen durch die Schule sagt Abs 1a Satz 2 nichts (`offen`). Behörden dürfen nach § 16 Abs 2 Satz 1 die Daten des § 16a im Register verarbeiten, und zwar zur Erteilung oder
Ausdehnung der Lenkberechtigung oder in sonstigen behördlichen Verfahren (§ 16a Abs 1 Satz 1): Einsicht daher `eingeschraenkt`. Eine in § 16b nicht genannte Eintragung bleibt `offen`, ebenso beim Landeshauptmann und
beim Bundesministerium alles, was § 16b nicht nennt. Vor dem 1. September 2026 `offen`.

* @key 10012723/p16/abs2/satz1 -/
def zugriff (stelle : Stelle) (art : Art) (ziffer lit : String) (fuerKlasseAM : Wertung) (tag : Datum) : Zugriff :=
  if Datum.lt tag ⟨2026, 9, 1⟩ then .offen
  else if stelle = .schule ∧ art = .eintragung then .offen
  else
    let treffer := rechte.filter fun r => r.stelle == stelle && r.art == art && r.ziffer == ziffer && r.lits.contains lit
    if treffer.isEmpty then
      (if !felder.any fun f => f.ziffer == ziffer && f.lit == lit then .nichtEingeraeumt
       else if istBehoerde stelle then (if art = .einsicht then .eingeschraenkt else .offen)
       else if stelle = .landeshauptmann ∨ stelle = .bundesministerium then .offen
       else .nichtEingeraeumt)
    else if (stelle = .verein ∨ stelle = .schule) ∧ (art = .einsicht ∨ ziffer = "2") ∧ fuerKlasseAM ≠ .ja then
      (if fuerKlasseAM = .nein then .nichtEingeraeumt else .offen)
    else if treffer.all (·.eingeschraenkt) then .eingeschraenkt
    else .ja

/-- § 16b Abs 1 Satz 2: Darf die Fahrschule die Zahlencodes so abrufen? Nur wenn die Lenkberechtigung nach dem ärztlichen Gutachten durch Zahlencodes einzuschränken ist, nur für den vorläufigen Führerschein und
nicht in Worten.

* @key 10012723/p16b/abs1/satz2 -/
def zahlencodeAbruf (fuerVorlaeufigen inWorten : Bool) (durchCodesEinzuschraenken : Wertung) : Wertung :=
  if fuerVorlaeufigen && !inWorten then (if durchCodesEinzuschraenken = .ja then .ja else .offen) else .nein

/-- Wem soll die Behörde Daten übermitteln, mit der Voraussetzung des Gesetzes. -/
inductive Empfaenger where
  /-- Organ von Bund, Land oder Gemeinde; braucht es die Daten für seine gesetzlichen Aufgaben? -/
  | organInland (benoetigtSie : Wertung)
  /-- Behörde eines anderen Staats; ergibt sich die Verpflichtung aus FSG, Unionsrecht oder Abkommen? -/
  | behoerdeAndererStaat (verpflichtungErgibtSich : Wertung)
  deriving DecidableEq, Repr

/-- § 16 Abs 3: Muss die Behörde die Daten des § 16a (möglichst per Datenfernübertragung) übermitteln? An Organe von Bund, Ländern und Gemeinden, soweit diese sie für ihre Aufgaben brauchen, und an Behörden anderer Staaten,
sofern sich die Verpflichtung aus dem FSG, aus Unionsrecht oder aus Abkommen ergibt. Vor dem 1. September 2026 `offen`.

* @key 10012723/p16/abs3/satz1
* @key 10012723/p16/abs3/z1
* @key 10012723/p16/abs3/z2 -/
def uebermittlungsPflicht (empfaenger : Empfaenger) (tag : Datum) : Wertung :=
  Stichtag.seit ⟨2026, 9, 1⟩ tag
    (match empfaenger with
     | .organInland w => w
     | .behoerdeAndererStaat w => w)

/-- Wer ist wofür datenschutzrechtlich zuständig? -/
inductive Rolle where
  | verantwortlicher
  | auftragsverarbeiter
  deriving DecidableEq, Repr

/-- § 16 Abs 1: Verantwortliche sind das Bundesministerium, die Behörden des § 16b Abs 2 und 3 und der Landeshauptmann; die Stellen des § 16b Abs 1, 1a und 4 sind Auftragsverarbeiter. Die Sprengelbehörde des Abs 5 nennt der Absatz nicht (`none`).

* @key 10012723/p16/abs1/satz3
* @key 10012723/p16/abs1/satz4
* @key 10012723/p16/abs1/z1
* @key 10012723/p16/abs1/z2
* @key 10012723/p16/abs1/s1 -/
def rolle : Stelle → Option Rolle
  | .bundesministerium | .wohnsitzbehoerde | .verfahrensbehoerde | .landeshauptmann => some .verantwortlicher
  | .fahrschule | .verein | .schule | .aufsichtsperson | .fahrpruefer | .hersteller => some .auftragsverarbeiter
  | .sprengelbehoerde => none

/-- § 16 Abs 2 Satz 4: Daten Dritter (Z 10 bis 14) nur, wenn sie nicht aus der Gesamtheit ausgewählt werden sollen.

* @key 10012723/p16/abs2/satz4 -/
def dritteVerarbeitbar (auswaehlbarAusGesamtheitVorgesehen : Bool) : Wertung := if auswaehlbarAusGesamtheitVorgesehen then .nein else .offen

/-- § 16 Abs 3a Satz 2: Ist die Eingabe für die Suche in Registern anderer EWR-Staaten vollständig?

* @key 10012723/p16/abs3a/satz2 -/
def auslandssucheEingabeVollstaendig (vorname zuname geburtsdatum : Bool) : Bool := vorname && zuname && geburtsdatum

/-- § 16 Abs 5: Muss die Strafbehörde die Wohnsitzbehörde verständigen? Bei rechtskräftiger Bestrafung nach den genannten Bestimmungen und Wohnsitz außerhalb ihres Sprengels.

* @key 10012723/p16/abs5 -/
def wohnsitzbehoerdeZuVerstaendigen (bestraftNachGenannten rechtskraeftig wohnsitzImSprengel : Bool) : Bool :=
  bestraftNachGenannten && rechtskraeftig && !wohnsitzImSprengel

/-- § 16a Abs 1 Z 1 lit o: Darf Telefonnummer oder E-Mail-Adresse erfasst und verwendet werden? Nur mit Zustimmung und nur für führerscheinrechtliche Verfahren; lit o gilt seit 1. September 2026, davor `offen`.

* @key 10012723/p16a/abs1/z1/lito -/
def kontaktdatenZulaessig (zustimmung zweckFuehrerscheinverfahren : Bool) (tag : Datum) : Wertung :=
  Stichtag.seit ⟨2026, 9, 1⟩ tag (if zustimmung && zweckFuehrerscheinverfahren then .ja else .nein)

/-- § 16a Abs 2: Sind die Daten eines Mopedausweises noch aufzubewahren? Bis zur Mitteilung über das Ableben, längstens 100 Jahre ab der erstmaligen Ausstellung.

* @key 10012723/p16a/abs2 -/
def mopedausweisAufbewahren (erstausstellung heute : Datum) (ablebenMitgeteilt : Bool) : Bool :=
  !ablebenMitgeteilt && Datum.le heute (erstausstellung.plusJahre 100)

/-- § 16b Abs 6 Satz 3: Genügen die Suchkriterien der Fahrschule, des Vereins, der Aufsicht oder der Prüfer? Vor- und Zuname samt Geburtsdatum (auch mit mehr) oder die Antragsnummer.

* @key 10012723/p16b/abs6/satz3
* @key 10012723/p16b/abs6/z1
* @key 10012723/p16b/abs6/z2
* @key 10012723/p16b/abs6/s1/satz1 -/
def suchkriterienGenuegen (vorname zuname geburtsdatum antragsnummer : Bool) : Bool := (vorname && zuname && geburtsdatum) || antragsnummer

/-- § 16b Abs 6 Schlusssatz: Verarbeitung durch die beteiligten Stellen nur für ihre Aufgaben nach dem FSG.

* @key 10012723/p16b/abs6/s1/satz2 -/
def verarbeitungZulaessig (fuerAufgabenNachFsg : Bool) : Wertung := if fuerAufgabenNachFsg then .offen else .nein

/-- § 16b Abs 7 Satz 2: Protokolldaten sind zu speichern und drei Jahre nach der Entstehung zu löschen; bis einschließlich des dritten Jahrestags sind sie noch zu speichern.

* @key 10012723/p16b/abs7/satz2 -/
def protokollNochZuSpeichern (entstanden heute : Datum) : Bool := Datum.le heute (entstanden.plusJahre 3)

/-- Die Fahrschule sieht Befristung nur eingeschränkt, nicht den Wohnsitz im Ausland, nicht die Bestrafungen; vor dem 1. September 2026 keine Antwort. -/
theorem fsg_fahrschule_zugriff :
    zugriff .fahrschule .einsicht "2" "f" .offen ⟨2026, 9, 1⟩ = .eingeschraenkt ∧ zugriff .fahrschule .einsicht "2" "c" .offen ⟨2026, 9, 1⟩ = .eingeschraenkt ∧
    zugriff .fahrschule .einsicht "1" "i" .offen ⟨2026, 9, 1⟩ = .ja ∧ zugriff .fahrschule .einsicht "1" "k" .offen ⟨2026, 9, 1⟩ = .nichtEingeraeumt ∧
    zugriff .fahrschule .einsicht "3" "g" .offen ⟨2026, 9, 1⟩ = .nichtEingeraeumt ∧ zugriff .fahrschule .einsicht "5" "a" .offen ⟨2026, 9, 1⟩ = .nichtEingeraeumt ∧
    zugriff .fahrschule .einsicht "1" "a" .offen ⟨2026, 8, 31⟩ = .offen ∧ zugriff .fahrschule .eintragung "6" "" .offen ⟨2026, 9, 1⟩ = .eingeschraenkt := by
  decide +kernel

/-- Verein und Schule nur für die Klasse AM; beim Eintragen durch die Schule offen. -/
theorem fsg_verein_schule :
    zugriff .verein .einsicht "1" "a" .ja ⟨2026, 12, 1⟩ = .ja ∧ zugriff .verein .einsicht "1" "a" .nein ⟨2026, 12, 1⟩ = .nichtEingeraeumt ∧
    zugriff .verein .einsicht "1" "a" .offen ⟨2026, 12, 1⟩ = .offen ∧ zugriff .verein .einsicht "2" "d" .ja ⟨2026, 12, 1⟩ = .nichtEingeraeumt ∧
    zugriff .schule .einsicht "2" "c" .ja ⟨2026, 12, 1⟩ = .eingeschraenkt ∧ zugriff .schule .eintragung "1" "a" .ja ⟨2026, 12, 1⟩ = .offen ∧
    zugriff .verein .eintragung "2" "h" .ja ⟨2026, 12, 1⟩ = .eingeschraenkt ∧ zugriff .verein .eintragung "2" "i" .ja ⟨2026, 12, 1⟩ = .nichtEingeraeumt ∧
    zugriff .verein .eintragung "1" "a" .nein ⟨2026, 12, 1⟩ = .ja ∧ zugriff .verein .eintragung "3" "m" .nein ⟨2026, 12, 1⟩ = .ja ∧
    zugriff .verein .eintragung "2" "a" .nein ⟨2026, 12, 1⟩ = .nichtEingeraeumt ∧ zugriff .verein .eintragung "2" "a" .offen ⟨2026, 12, 1⟩ = .offen := by
  decide +kernel

/-- Die übrigen Stellen: Fahrprüfer und Aufsicht tragen die Prüfungsangaben ein, der Hersteller den Stand der Herstellung. -/
theorem fsg_uebrige_stellen :
    zugriff .aufsichtsperson .eintragung "2" "j" .offen ⟨2026, 12, 1⟩ = .eingeschraenkt ∧ zugriff .aufsichtsperson .eintragung "2" "k" .offen ⟨2026, 12, 1⟩ = .nichtEingeraeumt ∧
    zugriff .fahrpruefer .eintragung "2" "k" .offen ⟨2026, 12, 1⟩ = .eingeschraenkt ∧ zugriff .hersteller .eintragung "9" "" .offen ⟨2026, 12, 1⟩ = .ja ∧
    zugriff .hersteller .einsicht "1" "j" .offen ⟨2026, 12, 1⟩ = .nichtEingeraeumt ∧ zugriff .wohnsitzbehoerde .eintragung "1" "n" .offen ⟨2026, 12, 1⟩ = .ja ∧
    zugriff .verfahrensbehoerde .eintragung "3" "n" .offen ⟨2026, 12, 1⟩ = .ja ∧ zugriff .sprengelbehoerde .eintragung "14" "" .offen ⟨2026, 12, 1⟩ = .ja ∧
    zugriff .landeshauptmann .eintragung "11" "a" .offen ⟨2026, 12, 1⟩ = .offen ∧ zugriff .landeshauptmann .einsicht "11" "a" .offen ⟨2026, 12, 1⟩ = .eingeschraenkt ∧
    zugriff .bundesministerium .einsicht "11" "k" .offen ⟨2026, 12, 1⟩ = .eingeschraenkt := by
  decide +kernel

/-- § 16 Abs 3: Übermittlungspflicht nur, soweit die Voraussetzung vorliegt; seit 1. September 2026. -/
theorem fsg_uebermittlung :
    uebermittlungsPflicht (.organInland .ja) ⟨2026, 9, 1⟩ = .ja ∧ uebermittlungsPflicht (.organInland .nein) ⟨2026, 9, 1⟩ = .nein ∧
    uebermittlungsPflicht (.organInland .offen) ⟨2026, 9, 1⟩ = .offen ∧ uebermittlungsPflicht (.behoerdeAndererStaat .ja) ⟨2026, 9, 1⟩ = .ja ∧
    uebermittlungsPflicht (.behoerdeAndererStaat .nein) ⟨2026, 9, 1⟩ = .nein ∧ uebermittlungsPflicht (.organInland .ja) ⟨2026, 8, 31⟩ = .offen := by
  decide

/-- Was eine Stelle (bei der Klasse AM) sehen oder eintragen darf, als Liste der Felder; `*` heißt eingeschränkt. -/
private def zeile16b (s : Stelle) (a : Art) : String :=
  String.intercalate " " (felder.filterMap fun f => match zugriff s a f.ziffer f.lit .ja ⟨2026, 9, 1⟩ with
    | .ja => some (f.ziffer ++ f.lit)
    | .eingeschraenkt => some (f.ziffer ++ f.lit ++ "*")
    | _ => none)

/-- § 16b Abs 1 und 1a: Fahrschule, Verein und Schule, Feld für Feld. -/
theorem fsg_zugriffstabelle_ausbildung :
    zeile16b .fahrschule .einsicht = "1a 1b 1c 1d 1e 1f 1g 1h 1i 1l 1m 2a 2b 2c* 2d 2e* 2f* 2g 2h 2i 2j 2k 3a 3b 3c 3d 3e 3l 3m 3n" ∧
    zeile16b .fahrschule .eintragung = "1a 1b 1c 1d 1e 1f 1g 1h 1i 1l 1m 2a 2b 2d 2h 2i 3m 3n 6*" ∧
    zeile16b .verein .einsicht = "1a 1b 1c 1d 1e 1f 1g 1h 1i 1l 1m 2a 2b 2c* 2e* 2f* 2g 2h 3a 3b 3c 3d 3e 3l 3m 3n" ∧
    zeile16b .verein .eintragung = "1a 1b 1c 1d 1e 1f 1g 1h 1i 1l 1m 2a* 2b* 2h* 3m 3n" ∧
    zeile16b .schule .einsicht = "1a 1b 1c 1d 1e 1f 1g 1h 1i 1l 1m 2a 2b 2c* 2e* 2f* 2g 2h 3a 3b 3c 3d 3e 3l 3m 3n" ∧
    zeile16b .schule .eintragung = "" := by
  decide +kernel

/-- § 16b Abs 4: Aufsichtsperson, Fahrprüfer und Hersteller, Feld für Feld. -/
theorem fsg_zugriffstabelle_beteiligte :
    zeile16b .aufsichtsperson .einsicht = "1a 1b 1c 1d 1e 1f 1g 1h 1i 2a 2b" ∧
    zeile16b .aufsichtsperson .eintragung = "2j*" ∧
    zeile16b .fahrpruefer .einsicht = "1a 1b 1c 1d 1e 1f 1g 1h 1i 2a 2b" ∧
    zeile16b .fahrpruefer .eintragung = "2j* 2k*" ∧
    zeile16b .hersteller .einsicht = "1a 1b 1c 1d 1e 1f 1g 1h 1i 2a 2b" ∧
    zeile16b .hersteller .eintragung = "9" := by
  decide +kernel

/-- § 16b Abs 2, 3 und 5: die Eintragungen der Behörden, Feld für Feld. -/
theorem fsg_zugriffstabelle_behoerden :
    zeile16b .wohnsitzbehoerde .eintragung = "1n 4a 4b* 4c 4d 4e 4h* 5a 5b 5c 5d 5e 8a 8b 8c 8d" ∧
    zeile16b .verfahrensbehoerde .eintragung = "1a 1b 1c 1d 1e 1f 1g 1h 1i 1j 1k 1l 1m 1n 1o 2a 2b 2c 2d 2e 2f 2g 2h 2i 2j 2k 3a 3b 3c 3d 3e 3f 3g 3h 3i 3j 3k 3l 3m 3n 4b* 4f 4g 5g 6*" ∧
    zeile16b .sprengelbehoerde .eintragung = "10a 10b 10c 12a 12b 12c 13a 13b 13c 13d 13e 13f 13aa 13ab 13ac 14" := by
  decide +kernel

/-- § 16b Abs 3a bis 4b: Landeshauptmann und Bundesministerium, Feld für Feld. -/
theorem fsg_zugriffstabelle_qualitaet :
    zeile16b .landeshauptmann .einsicht = "1a* 1b* 1c* 1d* 1e* 1f* 1g* 1h* 1i* 1j* 1k* 1l* 1m* 1n* 1o* 11a* 11b* 11c* 11d* 11e* 11f* 11g* 11h* 11i* 11j* 11k*" ∧
    zeile16b .landeshauptmann .eintragung = "11b 11c 11d 11e 11f 11g 11h 11i 11j 11k" ∧
    zeile16b .bundesministerium .einsicht = "1a* 1b* 1c* 1d* 1e* 1f* 1g* 1h* 1i* 1j* 1k* 1l* 1m* 1n* 1o* 11a* 11b* 11c* 11d* 11e* 11f* 11g* 11h* 11i* 11j* 11k*" ∧
    zeile16b .bundesministerium .eintragung = "11i* 11j*" := by
  decide +kernel

/-- § 16 Abs 2 Satz 1: Die Behörden sehen jedes Feld, aber nur für ihre Verfahren. -/
theorem fsg_behoerden_einsicht :
    (felder.all fun f => [Stelle.wohnsitzbehoerde, .verfahrensbehoerde, .sprengelbehoerde].all fun s => zugriff s .einsicht f.ziffer f.lit .offen ⟨2026, 9, 1⟩ == .eingeschraenkt) = true ∧
    zugriff .landeshauptmann .einsicht "4" "a" .offen ⟨2026, 9, 1⟩ = .offen ∧ zugriff .bundesministerium .eintragung "1" "a" .offen ⟨2026, 9, 1⟩ = .offen ∧
    zugriff .wohnsitzbehoerde .einsicht "99" "" .offen ⟨2026, 9, 1⟩ = .nichtEingeraeumt := by
  decide +kernel

/-- In der Tabelle steht kein Feld doppelt. -/
theorem fsg_felder_eindeutig : (felder.map fun f => (f.ziffer, f.lit)).Nodup := by
  decide +kernel

theorem fsg_register_rollen :
    rolle .fahrschule = some .auftragsverarbeiter ∧ rolle .wohnsitzbehoerde = some .verantwortlicher ∧ rolle .bundesministerium = some .verantwortlicher ∧
    rolle .hersteller = some .auftragsverarbeiter ∧ rolle .sprengelbehoerde = none := by
  decide

theorem fsg_register_suche :
    suchkriterienGenuegen true true true false = true ∧ suchkriterienGenuegen true true false false = false ∧ suchkriterienGenuegen true false true false = false ∧
    suchkriterienGenuegen false true true false = false ∧ suchkriterienGenuegen false false false true = true ∧
    auslandssucheEingabeVollstaendig true true true = true ∧ auslandssucheEingabeVollstaendig true true false = false ∧
    auslandssucheEingabeVollstaendig false true true = false ∧ auslandssucheEingabeVollstaendig true false true = false ∧
    zahlencodeAbruf true false .ja = .ja ∧ zahlencodeAbruf true false .offen = .offen ∧ zahlencodeAbruf true false .nein = .offen ∧
    zahlencodeAbruf true true .ja = .nein ∧ zahlencodeAbruf false false .ja = .nein ∧
    verarbeitungZulaessig true = .offen ∧ verarbeitungZulaessig false = .nein ∧ dritteVerarbeitbar true = .nein ∧ dritteVerarbeitbar false = .offen := by
  decide

theorem fsg_register_verstaendigung_und_kontakt :
    wohnsitzbehoerdeZuVerstaendigen true true false = true ∧ wohnsitzbehoerdeZuVerstaendigen false true false = false ∧
    wohnsitzbehoerdeZuVerstaendigen true false false = false ∧ wohnsitzbehoerdeZuVerstaendigen true true true = false ∧
    kontaktdatenZulaessig true true ⟨2026, 9, 1⟩ = .ja ∧ kontaktdatenZulaessig false true ⟨2026, 9, 1⟩ = .nein ∧ kontaktdatenZulaessig true false ⟨2026, 9, 1⟩ = .nein ∧
    kontaktdatenZulaessig true true ⟨2026, 8, 31⟩ = .offen := by
  decide

theorem fsg_mopedausweis_frist :
    mopedausweisAufbewahren ⟨1990, 5, 1⟩ ⟨2090, 5, 1⟩ false = true ∧ mopedausweisAufbewahren ⟨1990, 5, 1⟩ ⟨2090, 5, 2⟩ false = false ∧
    mopedausweisAufbewahren ⟨1990, 5, 1⟩ ⟨2026, 1, 1⟩ true = false ∧
    protokollNochZuSpeichern ⟨2023, 6, 15⟩ ⟨2026, 6, 15⟩ = true ∧ protokollNochZuSpeichern ⟨2023, 6, 15⟩ ⟨2026, 6, 16⟩ = false := by
  decide +kernel

end AustrianLawLean.FSG.Fuehrerscheinregister16
