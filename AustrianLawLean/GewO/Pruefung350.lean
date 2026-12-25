import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Die Meister- und Befähigungsprüfung (§§ 350 bis 352b GewO 1994)

Wer ein reglementiertes Gewerbe will, legt oft eine Meister- oder Befähigungsprüfung ab. Die Prüfung organisiert die ‚Meisterprüfungsstelle‘ bei der Wirtschaftskammer. Hier geht es darum, wie die
Prüfungskommission zusammengesetzt ist, bis wann man sich anmeldet, was bei Stimmengleichheit gilt, wann man eine abweichende Prüfungsmethode verlangen kann und wogegen man sich wehren kann. Welche Teile
die Prüfung hat, steht im Modul `Meisterpruefung20`.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 350 (`NOR40194297`), § 351 (`NOR40194298`), § 352 (`NOR40194299`),
§ 352a (`NOR40194300`) seit 1. Jänner 2018, § 352b (`NOR40202659`) seit 25. Mai 2018. Das Modul gibt vor dem jeweiligen Beginn keine Antwort.

Zitate:
* **§ 350 GewO 1994:**
  * § 350 Satz 1: „Zur Durchführung der Meister- und Befähigungsprüfungen und der Unternehmerprüfung sind im übertragenen Wirkungsbereich der Landeskammern der gewerblichen Wirtschaft Meisterprüfungsstellen eingerichtet.“
  * § 350 Satz 2: „Diese werden durch einen Leiter vertreten.“
  * § 350 Satz 3: „Dieser muss mit den bezüglichen Rechtsvorschriften vertraut sein und über die für diese Tätigkeit erforderlichen Kenntnisse, Fertigkeiten und Kompetenz verfügen.“
  * § 350 Satz 4: „Die Landeskammer der gewerblichen Wirtschaft hat die Funktion des Leiters der Meisterprüfungsstelle öffentlich in geeigneter Weise auszuschreiben.“
  * § 350 Satz 5: „Die Bestellung erfolgt durch das satzungsgebende Organ der Landeskammer.“
* **§ 351 GewO 1994:**
  * § 351 Abs 1 Satz 1: „Die Meisterprüfungsstelle hat zur Durchführung der Prüfungen der Module 1 bis 3 der Meister- oder Befähigungsprüfungen sowie der Unternehmerprüfung bzw. im Fall einer gemäß § 22 Abs. 2 abweichenden inhaltlichen Struktur der Prüfungsordnung der den Modulen 1 bis 3 entsprechenden Prüfungsgegenstände die erforderliche Anzahl von Prüfungskommissionen zu bilden.“
  * § 351 Abs 1 Satz 2: „Diese bestehen aus dem Vorsitzenden und zwei Beisitzern.“
  * § 351 Abs 2 Satz 1: „Der Kommission hat höchstens ein weiterer Beisitzer anzugehören, wenn dessen Mitwirkung im Hinblick auf das zu prüfende Fachgebiet der Meister- oder Befähigungsprüfung in der Prüfungsordnung angeordnet wird.“
  * § 351 Abs 2 Satz 2: „Soweit dies in der jeweiligen Prüfungsordnung angeordnet wird, haben den Kommissionen für das Gewerbe der Baumeister, das Gewerbe der Holzbau-Meister sowie für das Gewerbe der Ingenieurbüros (Beratende Ingenieure) jeweils höchstens zwei weitere Beisitzer anzugehören.“
  * § 351 Abs 3 Satz 1: „Die Vorsitzenden sind vom Landeshauptmann mit Bescheid auf die Dauer von fünf Jahren zu bestellen.“
  * § 351 Abs 3 Satz 2: „Sie müssen mit den für die Durchführung der Prüfung relevanten Rechtsvorschriften vertraut sein, über prüfungsdidaktische Kompetenz verfügen und zum Zeitpunkt ihrer Bestellung eine aktive Berufstätigkeit ausüben.“
  * § 351 Abs 3 Satz 3: „Weiters ist bei der Bestellung des Vorsitzenden darauf zu achten, dass dieser im Gewerbe, auf das sich die jeweilige Prüfung bezieht, nicht selbständig tätig ist, keine interessenpolitische Funktion ausübt und in keinem Beschäftigungsverhältnis zu einer entsprechenden Interessenvertretung steht.“
  * § 351 Abs 3 Satz 4: „Die Funktion des Vorsitzenden ist regelmäßig öffentlich in geeigneter Weise auszuschreiben.“
  * § 351 Abs 3 Satz 5: „Das Ausschreibungs- und Auswahlverfahren ist vom Leiter der Meisterprüfungsstelle durchzuführen.“
  * § 351 Abs 3 Satz 6: „Die Meisterprüfungsstelle hat eine öffentlich einsehbare Liste über sämtliche Vorsitzende (Vorname, Familienname, Nachname) aufzulegen.“
  * § 351 Abs 4 Satz 1: „Die Beisitzer sind von der Meisterprüfungsstelle mit Bescheid auf die Dauer von fünf Jahren zu bestellen.“
  * § 351 Abs 4 Satz 2: „Sie müssen über eine der zu prüfenden Meister- oder Befähigungsprüfung entsprechende fachbezogene Qualifikation verfügen, im entsprechenden Beruf praktisch tätig sein und über mindestens fünf Jahre Berufserfahrung in verantwortlicher Stellung verfügen.“
  * § 351 Abs 4 Satz 3: „Die Meisterprüfungsstelle hat eine öffentlich einsehbare Liste über sämtliche Beisitzer (Vorname, Familienname, Nachname) aufzulegen.“
  * § 351 Abs 5 Satz 1: „Die Meisterprüfungsstellen haben darauf hinzuwirken, dass Prüfer in ausreichender Zahl zur Verfügung stehen und die betrauten Personen nach Möglichkeit abwechselnd eingesetzt werden.“
  * § 351 Abs 5 Satz 2: „Die Meisterprüfungsstelle kann bei Verhinderung eines Vorsitzenden gemäß Abs. 3 oder Beisitzers gemäß Abs. 4 eine andere Person, die über die jeweiligen gesetzlichen Voraussetzungen verfügt, ad hoc mit der Übernahme der jeweiligen Prüftätigkeit betrauen.“
  * § 351 Abs 5 Satz 3: „Personen mit Interesse an der Prüftätigkeit können bei der Meisterprüfungsstelle einen Antrag auf Eintragung in die Liste der Beisitzer stellen; diesem Ansuchen ist stattzugeben, wenn die betreffende Person über die Voraussetzungen gemäß Abs. 4 verfügt.“
  * § 351 Abs 5 Satz 4: „Auf Verlangen ist über die Nicht-Eintragung mit Bescheid zu entscheiden.“
  * § 351 Abs 6 Satz 1: „Die Prüfer haben ihre Tätigkeit im öffentlichen Interesse unparteiisch auszuüben.“
  * § 351 Abs 6 Satz 2: „Sie haben sich als befangen zu erklären, wenn sie in einem Naheverhältnis zum Prüfungskandidaten, zB aufgrund eines Verwandtschaftsverhältnisses oder bei Beschäftigung im selben Unternehmen, stehen bzw. in den vergangenen zwei Jahren standen.“
  * § 351 Abs 6 Satz 3: „Der Vorsitzende hat die Beisitzer vor Beginn der Prüfung über allfällige Ausschließungsgründe zu befragen.“
  * § 351 Abs 6 Satz 4: „Die Prüfer haben dem Leiter der Meisterprüfungsstelle die gewissenhafte und unparteiische Ausübung ihres Amtes schriftlich oder mündlich zu versprechen.“
  * § 351 Abs 6 Satz 5: „Wenn dieses Versprechen bereits einmal abgelegt wurde, genügt es, wenn an dieses Versprechen erinnert wird.“
  * § 351 Abs 6 Satz 6: „Über den Ausschluss von Mitgliedern der Prüfungskommission entscheidet der Leiter der Meisterprüfungsstelle.“
  * § 351 Abs 7: „Von der Bildung einer Prüfungskommission kann abgesehen werden, wenn in einem Bundesland keine ausreichende Zahl von Prüfungskandidaten im betreffenden Beruf zu erwarten ist oder wenn die für die Prüfung benötigte Infrastruktur nicht zur Verfügung steht.“
  * § 351 Abs 8: „Der Landeshauptmann kann zur Überwachung des ordnungsgemäßen Vorganges bei der Prüfung einen Vertreter zur Prüfung entsenden.“
* **§ 352 GewO 1994:**
  * § 352 Abs 1 Satz 1: „Die Meisterprüfungsstellen haben zur Durchführung der Prüfungen unter Berücksichtigung der Zahl der zu erwartenden Prüfungskandidaten regelmäßig Termine festzusetzen und für deren entsprechende Verlautbarung zu sorgen.“
  * § 352 Abs 1 Satz 2: „Zwischen den Prüfungsterminen soll in der Regel ein Zeitraum von höchstens sechs Monaten liegen; jedenfalls ist ein Termin einmal im Jahr anzuberaumen.“
  * § 352 Abs 2 Satz 1: „Die Anmeldung zur Prüfung hat spätestens sechs Wochen vor dem festgesetzten Termin (Abs. 1) bei der Meisterprüfungsstelle zu erfolgen.“
  * § 352 Abs 2 Satz 2: „Die Wahl der Meisterprüfungsstelle steht den Prüfungskandidaten frei.“
  * § 352 Abs 3 Satz 1: „Prüfungskandidaten sind von der Meisterprüfungsstelle rechtzeitig zur Prüfung einzuladen.“
  * § 352 Abs 3 Satz 2: „Sind die Voraussetzungen für die Zulassung zur Prüfung nicht erfüllt, hat die Meisterprüfungsstelle mit Bescheid die Zulassung zu verweigern.“
  * § 352 Abs 4 Satz 1: „Der mündliche Teil der Prüfung ist öffentlich, sofern der Prüfungskandidat dagegen keinen Einspruch erhebt und die räumlichen Verhältnisse es zulassen.“
  * § 352 Abs 4 Satz 2: „Im Zweifelsfall entscheidet der Vorsitzende.“
  * § 352 Abs 4 Satz 3: „Der mündliche Teil der Prüfung ist vor der gesamten Prüfungskommission abzulegen.“
  * § 352 Abs 4 Satz 4: „Die Prüfungsordnungen können eine davon abweichende Regelung treffen, sofern dies aufgrund des Umfangs der Prüfung sachlich gerechtfertigt ist und die Unmittelbarkeit der Beurteilung durch die Mitglieder der Prüfungskommission, zB durch Abgrenzung nach einzelnen Prüfungsgegenständen, gewährleistet ist.“
  * § 352 Abs 4 Satz 5: „Das Ergebnis des mündlichen Teils der Prüfung ist dem Prüfungskandidaten durch den Vorsitzenden vor der gesamten Prüfungskommission bekannt zu geben.“
  * § 352 Abs 5 Satz 1: „Das Ergebnis des schriftlichen Teils der Prüfung ist durch die Meisterprüfungsstelle schriftlich bekannt zu geben.“
  * § 352 Abs 5 Satz 2: „Dem Prüfungskandidaten ist auf sein Ersuchen innerhalb eines Jahres nach der Prüfung in der Meisterprüfungsstelle Einsicht in die Beurteilung seiner schriftlichen Prüfungsarbeiten zu gewähren.“
  * § 352 Abs 6: „Über den Verlauf der Prüfung und die Beratung der Prüfungskommission ist eine Niederschrift anzufertigen, die von allen Prüfern zu unterzeichnen ist.“
  * § 352 Abs 7 Satz 1: „Eine Prüfung ist positiv absolviert, wenn in allen Modulen bzw. im Fall einer gemäß § 22 Abs. 2 abweichenden inhaltlichen Struktur der Prüfungsordnung in allen vorgeschriebenen Prüfungsgegenständen die für die selbständige Berufsausübung erforderlichen Kenntnisse, Fertigkeiten und Kompetenz gemäß dem vorgeschriebenen Qualifikationsniveau nachgewiesen wurden.“
  * § 352 Abs 7 Satz 2: „Die Absolvierung mit Auszeichnung setzt eine exzellente Beherrschung der fachlich-praktischen Kenntnisse und Fertigkeiten sowie Problemlösungs- und Innovationsfähigkeit auch in unvorhersehbaren Arbeitskontexten voraus.“
  * § 352 Abs 7 Satz 3: „Das Ergebnis bestimmt sich nach der Stimmenmehrheit, bei Stimmengleichheit entscheidet der Vorsitzende.“
  * § 352 Abs 8 Satz 1: „Die Meisterprüfungsstelle hat für jedes positiv absolvierte Modul einer Prüfung eine Bestätigung auszustellen.“
  * § 352 Abs 8 Satz 2: „Wurden sämtliche Module bzw. alle vorgeschriebenen Prüfungsgegenstände positiv absolviert, ist ein Meisterprüfungszeugnis oder Befähigungsprüfungszeugnis auszustellen.“
  * § 352 Abs 8 Satz 3: „Sind die Voraussetzungen dafür nicht erfüllt, hat die Meisterprüfungsstelle über Verlangen des Prüfungskandidaten einen Bescheid zu erlassen.“
  * § 352 Abs 9 Satz 1: „Hat der Prüfungskandidat die Prüfung lediglich teilweise bestanden, kann die Prüfungskommission unter Berücksichtigung der bei der Prüfung festgestellten Kenntnisse, Fertigkeiten und Kompetenz festlegen, welcher Prüfungsgegenstand bei der Prüfung nicht zu wiederholen ist.“
  * § 352 Abs 9 Satz 2: „Über Verlangen des Prüfungskandidaten hat die Meisterprüfungsstelle darüber einen Bescheid zu erlassen.“
  * § 352 Abs 10: „Bei der Durchführung der Prüfungen haben die Prüfungskandidaten ein Recht auf eine abweichende Prüfungsmethode, wenn eine Behinderung nachgewiesen wird, die die Ablegung der Prüfung in der vorgeschriebenen Methode unmöglich macht und der Inhalt und die Anforderungen der Prüfung dadurch erfüllt werden können.“
  * § 352 Abs 11: „Prüfungen oder einzelne Module, deren Ergebnis durch eine gerichtlich strafbare Handlung herbeigeführt oder auf andere Weise erschlichen worden ist oder deren Aufgabenstellung oder Abwicklung nachweisbar schwere Mängel aufweist, können vom Landeshauptmann mit Bescheid für ungültig erklärt werden.“
  * § 352 Abs 12: „Gegen Bescheide der Meisterprüfungsstelle steht dem Prüfungskandidaten das Recht auf Beschwerde an das Verwaltungsgericht des Landes zu.“
  * § 352 Abs 13: „Alle Schriften, Zeugnisse und Amtshandlungen in Prüfungsangelegenheiten sind von den Gebühren gemäß dem Gebührengesetz 1957 und den Bundesverwaltungsabgaben befreit.“
* **§ 352a GewO 1994:**
  * § 352a Abs 1 Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat zum Zweck einer bundeseinheitlichen und transparenten Durchführung durch Verordnung nähere Bestimmungen zu erlassen über“
  * § 352a Abs 1 Z 1: „die Anberaumung der Prüfungstermine,“
  * § 352a Abs 1 Z 2: „die Anmeldung zur Prüfung,“
  * § 352a Abs 1 Z 3: „das Prüfungsverfahren,“
  * § 352a Abs 1 Z 4: „die auszustellenden Zeugnisse,“
  * § 352a Abs 1 Z 5: „die Prüfungsgebühr,“
  * § 352a Abs 1 Z 6: „die aus den Prüfungsgebühren zu bezahlende Entschädigung der Mitglieder der Prüfungskommission und“
  * § 352a Abs 1 Z 7: „die Voraussetzungen für die Rückzahlung der Prüfungsgebühr bei Nichtablegung oder teilweiser Ablegung der Prüfung sowie die Höhe der rückzuzahlenden Prüfungsgebühr.“
  * § 352a Abs 2 Satz 1: „Die zuständige Fachorganisation der Wirtschaftskammer Österreich kann in den Prüfungsordnungen unter Berücksichtigung der zu prüfenden Sachgebiete und von Art und Umfang der zu absolvierenden praktischen Arbeiten nähere Bestimmungen erlassen über“
  * § 352a Abs 2 Z 1: „die Zahl zusätzlicher Beisitzer,“
  * § 352a Abs 2 Z 2: „die an diese Beisitzer zu stellenden Anforderungen,“
  * § 352a Abs 2 Z 3: „die Kostentragung für einen allfälligen praktischen Teil der Prüfung und“
  * § 352a Abs 2 Z 4: „im Fall des lediglich teilweisen Bestehens der Prüfung zu wiederholende Prüfungsteile.“
  * § 352a Abs 3 Satz 1: „Die Prüfungsgebühren gemäß Abs. 1 Z 5 sind so zu bemessen, dass der Personal- und Sachaufwand der Meisterprüfungsstelle und eine angemessene Entschädigung der Mitglieder der Prüfungskommission gedeckt sind.“
  * § 352a Abs 3 Satz 2: „Auf die wirtschaftlichen Verhältnisse der Prüfungskandidaten kann durch Reduktion der Prüfungsgebühren Bedacht genommen werden.“
* **§ 352b GewO 1994:**
  * § 352b Satz 1: „Die Meisterprüfungsstellen sind zur Verarbeitung der nachstehenden personenbezogenen Daten sowie zu deren Übermittlung an die jeweiligen Oberbehörden ermächtigt, soweit die Verarbeitung Voraussetzung zur Durchführung der Verwaltungsverfahren sowie zur Erstellung von Statistiken über die abgelegten Prüfungen ist:“
  * § 352b Z 1: „Name (Vorname, Familienname, Nachname),“
  * § 352b Z 2: „bereichsspezifisches Personenkennzeichen „Bildung und Forschung“ (bPK-BF) gemäß Teil 1 der Anlage zu § 3 Abs. 1 E-Government-Bereichsabgrenzungsverordnung – E-Gov-BerAbgrV, BGBl. II Nr. 289/2004, in der jeweils geltenden Fassung,“
  * § 352b Z 3: „Geburtsdatum,“
  * § 352b Z 4: „Sozialversicherungsnummer,“
  * § 352b Z 5: „Geschlecht,“
  * § 352b Z 6: „Staatsangehörigkeit, Aufenthalts- und Arbeitsberechtigungen,“
  * § 352b Z 7: „Adresse des Wohnsitzes oder Aufenthaltsortes,“
  * § 352b Z 8: „Telefonnummer, E-Mail-Adresse,“
  * § 352b Z 9: „Beruf,“
  * § 352b Z 10: „Ergebnis der Prüfung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu § 352 weist die Suche im RIS (`ris.py judikatur "GewO 1994 § 352"`, Verwaltungsgerichtshof, Rechtssätze) keine Treffer aus. Die anderen Paragrafen wurden nicht abgefragt.

## Spannungen

Keine belegte.

## Befunde

* § 352 Abs 1 Satz 2 verlangt jedenfalls einen Termin „einmal im Jahr“, sagt aber nicht, ob das Kalenderjahr oder ein Zeitraum von zwölf Monaten gemeint ist.

## Annahmen

* Jahresfristen werden als gleichnamiger Tag ein Jahr später gerechnet; fällt er bei einer Frist des Kandidaten auf einen arbeitsfreien Tag, gilt § 33 Abs 2 AVG oder Art 5 EuFrÜb wie in `Grundlagen.Fristende`.
* Die Anmeldefrist von sechs Wochen ist rückwärts gerechnet; am arbeitsfreien Ende bleibt der Tag offen (`Fristfunktion.rueckwaertsBehoerde`).
* Die Einsicht setzt nach dem Modell das Ersuchen innerhalb eines Jahres voraus; ob auch die Einsicht selbst noch im Jahr stattfinden muss, ist offen gelassen.
* Am Tag, an dem das Naheverhältnis genau zwei Jahre zurückliegt, bleibt die Befangenheit offen.
* Die Auszeichnung setzt die exzellente Beherrschung voraus; dass sie dann auch zusteht, sagt Abs 7 Satz 2 nicht.

## Nicht modelliert

@nicht-modelliert 10007517/p350/t1/satz1: Einrichtung der Meisterprüfungsstellen; die Einordnung als übertragener Wirkungsbereich steht in `Kontrolle338`.
@nicht-modelliert 10007517/p350/t1/satz2: Vertretung durch einen Leiter, Organisation ohne Tatbestand.
@nicht-modelliert 10007517/p350/t1/satz3: Anforderungen an den Leiter ohne Rechtsfolge im Gesetz.
@nicht-modelliert 10007517/p350/t1/satz4: Ausschreibungspflicht der Funktion, ohne Tatbestand.
@nicht-modelliert 10007517/p350/t1/satz5: Zuständiges Organ für die Bestellung, ohne Tatbestand.
@nicht-modelliert 10007517/p351/abs3/satz4: Pflicht zur regelmäßigen Ausschreibung ohne festen Takt.
@nicht-modelliert 10007517/p351/abs3/satz5: Zuständigkeit für das Auswahlverfahren, ohne Tatbestand.
@nicht-modelliert 10007517/p351/abs3/satz6: Pflicht, eine Liste aufzulegen, ohne Tatbestand.
@nicht-modelliert 10007517/p351/abs4/satz3: Pflicht, eine Liste aufzulegen, ohne Tatbestand.
@nicht-modelliert 10007517/p351/abs5/satz1: Bemühenspflicht um genug Prüfer, ohne Tatbestand.
@nicht-modelliert 10007517/p351/abs6/satz1: Gebot der Unparteilichkeit, der Ausschlussgrund steht in Satz 2.
@nicht-modelliert 10007517/p351/abs6/satz3: Befragung vor Beginn, Pflicht ohne eigene Rechtsfolge.
@nicht-modelliert 10007517/p351/abs6/satz6: Zuständigkeit für den Ausschluss, ohne Tatbestand.
@nicht-modelliert 10007517/p351/abs8: Ermessen des Landeshauptmanns, einen Vertreter zu entsenden, ohne Tatbestand.
@nicht-modelliert 10007517/p352/abs1/satz1: Termine regelmäßig festsetzen und verlautbaren; die Häufigkeit steht in Satz 2.
@nicht-modelliert 10007517/p352/abs2/satz2: Freie Wahl der Meisterprüfungsstelle, ohne Voraussetzung.
@nicht-modelliert 10007517/p352/abs3/satz1: Einladung „rechtzeitig“, ohne bestimmte Frist.
@nicht-modelliert 10007517/p352/abs4/satz2: Zuständigkeit für Zweifelsfälle, ohne Tatbestand.
@nicht-modelliert 10007517/p352/abs6: Niederschrift, Dokumentationspflicht ohne Rechtsfolge.
@nicht-modelliert 10007517/p352a/abs1/satz1: Verordnungsauftrag an den Bundesminister.
@nicht-modelliert 10007517/p352a/abs1/z1: Gegenstand des Verordnungsauftrags.
@nicht-modelliert 10007517/p352a/abs1/z2: Gegenstand des Verordnungsauftrags.
@nicht-modelliert 10007517/p352a/abs1/z3: Gegenstand des Verordnungsauftrags.
@nicht-modelliert 10007517/p352a/abs1/z4: Gegenstand des Verordnungsauftrags.
@nicht-modelliert 10007517/p352a/abs1/z5: Gegenstand des Verordnungsauftrags.
@nicht-modelliert 10007517/p352a/abs1/z6: Gegenstand des Verordnungsauftrags.
@nicht-modelliert 10007517/p352a/abs1/z7: Gegenstand des Verordnungsauftrags.
@nicht-modelliert 10007517/p352a/abs2/satz1: Verordnungsermächtigung der Fachorganisation.
@nicht-modelliert 10007517/p352a/abs2/z1: Gegenstand der Verordnungsermächtigung.
@nicht-modelliert 10007517/p352a/abs2/z2: Gegenstand der Verordnungsermächtigung.
@nicht-modelliert 10007517/p352a/abs2/z3: Gegenstand der Verordnungsermächtigung.
@nicht-modelliert 10007517/p352a/abs2/z4: Gegenstand der Verordnungsermächtigung.
@nicht-modelliert 10007517/p352a/abs3/satz2: Ermessen zur Reduktion der Gebühren, ohne Tatbestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 350 bis 352b GewO 1994 | `kommissionZulaessig`, `anmeldungZurPruefungRechtzeitig`, `ergebnisNachStimmen`, `abweichendeMethodeRecht`

namespace AustrianLawLean.GewO.Pruefung350

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender rechtzeitigAvgOderArt5)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der §§ 350 bis 352a. -/
def fassung351 : Datum := ⟨2018, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 352b. -/
def fassung352b : Datum := ⟨2018, 5, 25⟩

/-! ## § 351: Die Kommission -/

/-- Das Gewerbe, nach dem sich die Höchstzahl zusätzlicher Beisitzer richtet. -/
inductive Kommissionsgewerbe where
  | baumeister | holzbauMeister | ingenieurbuero | anderes
  deriving DecidableEq, Repr

/-- Wie viele Beisitzer neben den zwei vorgeschriebenen höchstens dazukommen dürfen (nur, wenn die Prüfungsordnung es anordnet).
    @key 10007517/p351/abs2/satz1
    @key 10007517/p351/abs2/satz2 -/
def zusaetzlicheBeisitzerHoechstens (tag : Datum) (inPruefungsordnungAngeordnet : Bool) (g : Kommissionsgewerbe) : Option Nat :=
  seit fassung351 tag <|
    if !inPruefungsordnungAngeordnet then 0 else
    match g with
    | .anderes => 1
    | _ => 2

/-- Ist die Zahl der Beisitzer zulässig? Zwei, dazu die angeordneten weiteren.
    @key 10007517/p351/abs1/satz2 -/
def kommissionZulaessig (tag : Datum) (beisitzer : Nat) (inPruefungsordnungAngeordnet : Bool) (g : Kommissionsgewerbe) : Option Bool :=
  (zusaetzlicheBeisitzerHoechstens tag inPruefungsordnungAngeordnet g).map fun m => decide (2 ≤ beisitzer) && decide (beisitzer ≤ 2 + m)

/-- Wofür eine Kommission gebraucht wird. -/
inductive Pruefungsart where
  /-- Module 1 bis 3 der Meister- oder Befähigungsprüfung (oder die entsprechenden Gegenstände). -/
  | modul1bis3
  | unternehmerpruefung
  | anderePruefung
  deriving DecidableEq, Repr

/-- Muss die Meisterprüfungsstelle die erforderliche Zahl von Kommissionen bilden?
    @key 10007517/p351/abs1/satz1 -/
def kommissionenZuBilden (tag : Datum) (art : Pruefungsart) : Option (Aussage Bool) :=
  seit fassung351 tag <| if art == .anderePruefung then .nichtGeregelt else .gilt true

/-- Kann von der Bildung einer Kommission abgesehen werden? Wenn in einem Bundesland zu wenige Kandidaten zu erwarten sind oder die Infrastruktur fehlt.
    @key 10007517/p351/abs7 -/
def vonKommissionsbildungAbsehbar (tag : Datum) (zuWenigeKandidaten infrastrukturFehlt : Wertung) : Option Wertung :=
  seit fassung351 tag (zuWenigeKandidaten.oder infrastrukturFehlt)

/-- Ende der fünfjährigen Bestellung von Vorsitzenden (durch den Landeshauptmann) und Beisitzern (durch die Meisterprüfungsstelle), jeweils mit Bescheid.
    @key 10007517/p351/abs3/satz1
    @key 10007517/p351/abs4/satz1 -/
def bestellungBis (tag bestelltAm : Datum) : Option Datum := seit fassung351 tag (bestelltAm.plusJahre 5)

/-- Die zwingenden Voraussetzungen des Vorsitzenden bei der Bestellung.
    @key 10007517/p351/abs3/satz2 -/
def vorsitzGeeignet (tag : Datum) (rechtsvorschriftenVertraut pruefungsdidaktischKompetent aktivBerufstaetig : Wertung) : Option Wertung :=
  seit fassung351 tag ((rechtsvorschriftenVertraut.und pruefungsdidaktischKompetent).und aktivBerufstaetig)

/-- Worauf bei der Bestellung zu achten ist (kein Ausschlussgrund). -/
inductive Bedenken where
  | imGewerbeSelbstaendig | interessenpolitischeFunktion | beschaeftigtBeiInteressenvertretung
  deriving DecidableEq, Repr

/-- @key 10007517/p351/abs3/satz3 -/
def vorsitzZuBeachten (tag : Datum) (selbstaendigImGewerbe interessenpolitischTaetig beschaeftigtBeiInteressenvertretung : Bool) : Option (List Bedenken) :=
  seit fassung351 tag <|
    (if selbstaendigImGewerbe then [.imGewerbeSelbstaendig] else []) ++
    (if interessenpolitischTaetig then [.interessenpolitischeFunktion] else []) ++
    (if beschaeftigtBeiInteressenvertretung then [.beschaeftigtBeiInteressenvertretung] else [])

/-- Ist ein Beisitzer geeignet? Fachbezogene Qualifikation, praktisch tätig und mindestens fünf Jahre Berufserfahrung in verantwortlicher Stellung.
    @key 10007517/p351/abs4/satz2 -/
def beisitzerGeeignet (tag : Datum) (fachqualifikation praktischTaetig : Wertung) (jahreVerantwortlich : Nat) : Option Wertung :=
  seit fassung351 tag ((fachqualifikation.und praktischTaetig).und (Wertung.ofBool (decide (5 ≤ jahreVerantwortlich))))

/-- Darf bei Verhinderung eine andere Person ad hoc betraut werden? Wenn sie die gesetzlichen Voraussetzungen hat.
    @key 10007517/p351/abs5/satz2 -/
def adHocBetrauungZulaessig (tag : Datum) (verhindert : Bool) (voraussetzungen : Wertung) : Option Wertung :=
  seit fassung351 tag ((Wertung.ofBool verhindert).und voraussetzungen)

/-- Muss dem Antrag auf Eintragung in die Beisitzerliste stattgegeben werden? Ja, wenn die Voraussetzungen des Abs 4 vorliegen.
    @key 10007517/p351/abs5/satz3 -/
def eintragungStattzugeben (tag : Datum) (voraussetzungenAbs4 : Wertung) : Option (Aussage Wertung) :=
  seit fassung351 tag <| if voraussetzungenAbs4 == .nein then .nichtGeregelt else .gilt voraussetzungenAbs4

/-- @key 10007517/p351/abs5/satz4 -/
def bescheidUeberNichteintragung (tag : Datum) (verlangt : Bool) : Option (Aussage Bool) :=
  seit fassung351 tag <| if verlangt then .gilt true else .nichtGeregelt

/-- Ist ein Prüfer befangen? Bei einem Naheverhältnis jetzt oder in den letzten zwei Jahren. `frueherBisZum`: letzter Tag eines früheren Naheverhältnisses.
    @key 10007517/p351/abs6/satz2 -/
def befangen (tag : Datum) (naheverhaeltnisHeute : Wertung) (frueherBisZum : Option Datum) (pruefungstag : Datum) : Option Wertung :=
  seit fassung351 tag <|
    let frueher : Wertung :=
      match frueherBisZum with
      | none => .nein
      | some e => if Datum.lt pruefungstag (e.plusJahre 2) then .ja else if pruefungstag == e.plusJahre 2 then .offen else .nein
    naheverhaeltnisHeute.oder frueher

/-- Ablegen oder an das frühere Versprechen erinnern. -/
inductive Versprechen where
  | schriftlichOderMuendlichVersprechen | anDasVersprechenErinnern
  deriving DecidableEq, Repr

/-- @key 10007517/p351/abs6/satz4
    @key 10007517/p351/abs6/satz5 -/
def pruefersVersprechen (tag : Datum) (schonAbgelegt : Bool) : Option Versprechen :=
  seit fassung351 tag (if schonAbgelegt then .anDasVersprechenErinnern else .schriftlichOderMuendlichVersprechen)

/-! ## § 352: Termine, Anmeldung, Ablauf -/

/-- Ist mindestens einmal im Jahr ein Termin anberaumt? Nach beiden Lesarten (zwölf Monate, Kalenderjahr) ja, nach keiner nein, sonst offen.
    @key 10007517/p352/abs1/satz2 -/
def jahresterminErfuellt (tag voriger naechster : Datum) : Option Wertung :=
  seit fassung351 tag <|
    let zwoelfMonate := Datum.le naechster (voriger.plusJahre 1)
    let kalenderjahr := decide (naechster.jahr ≤ voriger.jahr + 1)
    if zwoelfMonate && kalenderjahr then .ja else if !zwoelfMonate && !kalenderjahr then .nein else .offen

/-- Liegen die Termine im Regelabstand von höchstens sechs Monaten? Eine Sollvorschrift.
    @key 10007517/p352/abs1/satz2 -/
def imRegelabstand (tag voriger naechster : Datum) : Option Bool :=
  seit fassung351 tag (Datum.le naechster (voriger.plusMonate 6))

/-- Erfolgt die Anmeldung spätestens sechs Wochen vor dem Termin? Rückwärts gerechnet; am freien Ende offen.
    @key 10007517/p352/abs2/satz1 -/
def anmeldungZurPruefungRechtzeitig (tag termin angemeldet : Datum) : Option Wertung :=
  seit fassung351 tag ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (termin.toTag - 42)).rechtzeitig angemeldet.toTag)

/-- Die Zulassung. -/
inductive Zulassung where
  | zulassen | verweigernMitBescheid | offen
  deriving DecidableEq, Repr

/-- @key 10007517/p352/abs3/satz2 -/
def zulassung (tag : Datum) (voraussetzungen : Wertung) : Option Zulassung :=
  seit fassung351 tag <|
    match voraussetzungen with
    | .ja => .zulassen
    | .nein => .verweigernMitBescheid
    | .offen => .offen

/-- Ist der mündliche Teil öffentlich? Wenn der Kandidat nicht widerspricht und die Räume es zulassen.
    @key 10007517/p352/abs4/satz1 -/
def muendlicherTeilOeffentlich (tag : Datum) (einspruch : Bool) (raeumeLassenZu : Wertung) : Option Wertung :=
  seit fassung351 tag ((Wertung.ofBool (!einspruch)).und raeumeLassenZu)

/-- Muss der mündliche Teil vor der gesamten Kommission abgelegt werden? Eine abweichende Regel der Prüfungsordnung wirkt nur, wenn sie sachlich gerechtfertigt ist und die Unmittelbarkeit der Beurteilung wahrt.
    @key 10007517/p352/abs4/satz3
    @key 10007517/p352/abs4/satz4 -/
def vorGesamterKommission (tag : Datum) (abweichendeRegelDerPruefungsordnung : Bool) (sachlichGerechtfertigt unmittelbarkeitGewahrt : Wertung) : Option Wertung :=
  seit fassung351 tag (((Wertung.ofBool abweichendeRegelDerPruefungsordnung).und (sachlichGerechtfertigt.und unmittelbarkeitGewahrt)).nicht)

/-- Der Prüfungsteil. -/
inductive Teil where
  | muendlich | schriftlich
  deriving DecidableEq, Repr

/-- Wer das Ergebnis wie bekannt gibt. -/
inductive Bekanntgabe where
  /-- Durch den Vorsitzenden vor der gesamten Kommission. -/
  | vorsitzVorDerKommission
  /-- Schriftlich durch die Meisterprüfungsstelle. -/
  | schriftlichDurchDieStelle
  deriving DecidableEq, Repr

/-- Ist das Ergebnis in der vorgeschriebenen Form bekannt gegeben? Das mündliche durch den Vorsitzenden vor der gesamten Kommission, das schriftliche schriftlich durch die Meisterprüfungsstelle.
    @key 10007517/p352/abs4/satz5
    @key 10007517/p352/abs5/satz1 -/
def ergebnisBekanntgabeOrdnungsgemaess (tag : Datum) (teil : Teil) (wie : Bekanntgabe) : Option Bool :=
  seit fassung351 tag (wie == (match teil with | .muendlich => .vorsitzVorDerKommission | .schriftlich => .schriftlichDurchDieStelle))

/-- Ist Einsicht in die Beurteilung der schriftlichen Arbeiten zu gewähren? Auf Ersuchen innerhalb eines Jahres nach der Prüfung.
    @key 10007517/p352/abs5/satz2 -/
def einsichtZuGewaehren (tag pruefung ersuchtAm : Datum) : Option Wertung :=
  seit fassung351 tag (rechtzeitigAvgOderArt5 (pruefung.plusJahre 1) ersuchtAm)

/-! ## § 352: Bestehen, Zeugnisse, Rechte -/

/-- Die Prüfung ist positiv, wenn in allen vorgeschriebenen Modulen die Kompetenz nachgewiesen ist. Ohne Angabe der Module ist offen.
    @key 10007517/p352/abs7/satz1 -/
def pruefungBestanden (tag : Datum) (module : List Wertung) : Option Wertung :=
  seit fassung351 tag (match module with | [] => .offen | m :: ms => ms.foldl Wertung.und m)

/-- Mit Auszeichnung? Ohne Bestehen oder exzellente Beherrschung nicht; sonst sagt der Satz nur, dass sie vorausgesetzt ist.
    @key 10007517/p352/abs7/satz2 -/
def auszeichnung (tag : Datum) (bestanden exzellent : Wertung) : Option (Aussage Bool) :=
  seit fassung351 tag <| if bestanden == .nein || exzellent == .nein then .gilt false else .nichtGeregelt

/-- Das Ergebnis nach Stimmen; bei Gleichstand entscheidet der Vorsitzende.
    @key 10007517/p352/abs7/satz3 -/
def ergebnisNachStimmen (tag : Datum) (dafuer dagegen : Nat) (vorsitzStimmtDafuer : Bool) : Option Bool :=
  seit fassung351 tag (if dagegen < dafuer then true else if dafuer < dagegen then false else vorsitzStimmtDafuer)

/-- Für welche Module eine Bestätigung auszustellen ist (Paar aus Modulnummer und Ergebnis).
    @key 10007517/p352/abs8/satz1 -/
def bestaetigungen (tag : Datum) (ergebnisse : List (Nat × Bool)) : Option (List Nat) :=
  seit fassung351 tag ((ergebnisse.filter (·.2)).map (·.1))

/-- Was am Ende auszustellen ist. -/
inductive Abschluss where
  | pruefungszeugnis | bescheid | nichts
  deriving DecidableEq, Repr

/-- @key 10007517/p352/abs8/satz2
    @key 10007517/p352/abs8/satz3 -/
def abschluss (tag : Datum) (alleBestanden bescheidVerlangt : Bool) : Option Abschluss :=
  seit fassung351 tag (if alleBestanden then .pruefungszeugnis else if bescheidVerlangt then .bescheid else .nichts)

/-- Darf die Kommission festlegen, welcher Gegenstand nicht zu wiederholen ist? Bei teilweisem Bestehen.
    @key 10007517/p352/abs9/satz1 -/
def nichtZuWiederholenFestlegbar (tag : Datum) (teilweiseBestanden : Bool) : Option (Aussage Bool) :=
  seit fassung351 tag <| if teilweiseBestanden then .gilt true else .nichtGeregelt

/-- @key 10007517/p352/abs9/satz2 -/
def bescheidUeberAnrechnung (tag : Datum) (verlangt : Bool) : Option (Aussage Bool) :=
  seit fassung351 tag <| if verlangt then .gilt true else .nichtGeregelt

/-- Recht auf eine abweichende Prüfungsmethode: nachgewiesene Behinderung, welche die vorgeschriebene Methode unmöglich macht, und Inhalt und Anforderungen können auf andere Weise erfüllt werden.
    @key 10007517/p352/abs10 -/
def abweichendeMethodeRecht (tag : Datum) (behinderungNachgewiesen : Bool) (vorgeschriebeneMethodeUnmoeglich inhaltUndAnforderungenErfuellbar : Wertung) : Option Wertung :=
  seit fassung351 tag (((Wertung.ofBool behinderungNachgewiesen).und vorgeschriebeneMethodeUnmoeglich).und inhaltUndAnforderungenErfuellbar)

/-- Kann der Landeshauptmann mit Bescheid für ungültig erklären?
    @key 10007517/p352/abs11 -/
def ungueltigErklaerbar (tag : Datum) (durchStraftatHerbeigefuehrt erschlichen nachweisbarSchwereMaengel : Wertung) : Option Wertung :=
  seit fassung351 tag ((durchStraftatHerbeigefuehrt.oder erschlichen).oder nachweisbarSchwereMaengel)

/-- Hat der Kandidat gegen diesen Bescheid Beschwerde an das Landesverwaltungsgericht?
    @key 10007517/p352/abs12 -/
def beschwerderechtKandidat (tag : Datum) (bescheidDerMeisterpruefungsstelle vomKandidaten : Bool) : Option (Aussage Bool) :=
  seit fassung351 tag <| if bescheidDerMeisterpruefungsstelle && vomKandidaten then .gilt true else .nichtGeregelt

/-- Die Abgabe. -/
inductive Abgabe where
  | gebuehrNachGebuehrengesetz | bundesverwaltungsabgabe | pruefungsgebuehr
  deriving DecidableEq, Repr

/-- Sind Schriften, Zeugnisse und Amtshandlungen in Prüfungsangelegenheiten davon befreit? Die Prüfungsgebühr nennt der Absatz nicht.
    @key 10007517/p352/abs13 -/
def befreit (tag : Datum) (a : Abgabe) : Option (Aussage Bool) :=
  seit fassung351 tag <| if a == .pruefungsgebuehr then .nichtGeregelt else .gilt true

/-- Deckt die Summe der Prüfungsgebühren den Personal- und Sachaufwand der Stelle und die Entschädigung der Kommission (in Cent)?
    @key 10007517/p352a/abs3/satz1 -/
def gebuehrenDeckend (tag : Datum) (gebuehrenCent aufwandCent entschaedigungCent : Nat) : Option Bool :=
  seit fassung351 tag (decide (aufwandCent + entschaedigungCent ≤ gebuehrenCent))

/-! ## § 352b: Daten -/

/-- Die in § 352b genannten Daten und sonstige. -/
inductive Datenart where
  | name | bpkBildungUndForschung | geburtsdatum | sozialversicherungsnummer | geschlecht | staatsangehoerigkeitUndBerechtigungen
  | wohnsitzOderAufenthalt | telefonOderEMail | beruf | pruefungsergebnis
  | anderes
  deriving DecidableEq, Repr

/-- Ist die Meisterprüfungsstelle zur Verarbeitung und Übermittlung an die Oberbehörden ermächtigt? Nur soweit die Verarbeitung für die Verfahren oder die Prüfungsstatistik erforderlich ist.
    @key 10007517/p352b/t1/satz1
    @key 10007517/p352b/z1
    @key 10007517/p352b/z2
    @key 10007517/p352b/z3
    @key 10007517/p352b/z4
    @key 10007517/p352b/z5
    @key 10007517/p352b/z6
    @key 10007517/p352b/z7
    @key 10007517/p352b/z8
    @key 10007517/p352b/z9
    @key 10007517/p352b/z10 -/
def verarbeitungErmaechtigt (tag : Datum) (art : Datenart) (erforderlich : Wertung) : Option (Aussage Wertung) :=
  seit fassung352b tag <| if art == .anderes then .nichtGeregelt else .gilt erforderlich

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **Satz (Fassungsbeginn):** Vorher keine Antwort. -/
theorem meisterpruefung_vor_fassung_ohne_antwort :
    kommissionZulaessig ⟨2017, 12, 31⟩ 2 false .anderes = none ∧ pruefungBestanden ⟨2017, 12, 31⟩ [.ja] = none ∧
    verarbeitungErmaechtigt ⟨2018, 5, 24⟩ .name .ja = none := by decide

/-- **Satz (Kommission):** Zwei Beisitzer, ein dritter nur auf Anordnung; bei Baumeistern zwei dazu. -/
theorem kommission_faelle :
    zusaetzlicheBeisitzerHoechstens heute false .baumeister = some 0 ∧ zusaetzlicheBeisitzerHoechstens heute true .anderes = some 1 ∧
    zusaetzlicheBeisitzerHoechstens heute true .baumeister = some 2 ∧ zusaetzlicheBeisitzerHoechstens heute true .holzbauMeister = some 2 ∧
    zusaetzlicheBeisitzerHoechstens heute true .ingenieurbuero = some 2 ∧
    kommissionZulaessig heute 2 false .anderes = some true ∧ kommissionZulaessig heute 1 false .anderes = some false ∧
    kommissionZulaessig heute 3 false .anderes = some false ∧ kommissionZulaessig heute 4 true .baumeister = some true ∧
    kommissionZulaessig heute 4 true .anderes = some false ∧
    kommissionenZuBilden heute .modul1bis3 = some (.gilt true) ∧ kommissionenZuBilden heute .anderePruefung = some .nichtGeregelt ∧
    vonKommissionsbildungAbsehbar heute .ja .nein = some .ja ∧ vonKommissionsbildungAbsehbar heute .nein .nein = some .nein := by decide

/-- **Satz (Bestellung und Eignung):** Je ein Fall. -/
theorem pruefer_bestellung_und_eignung :
    bestellungBis heute ⟨2024, 3, 1⟩ = some ⟨2029, 3, 1⟩ ∧ vorsitzGeeignet heute .ja .ja .nein = some .nein ∧
    vorsitzZuBeachten heute true false true = some [.imGewerbeSelbstaendig, .beschaeftigtBeiInteressenvertretung] ∧
    beisitzerGeeignet heute .ja .ja 4 = some .nein ∧ beisitzerGeeignet heute .ja .ja 5 = some .ja ∧
    adHocBetrauungZulaessig heute false .ja = some .nein ∧ eintragungStattzugeben heute .ja = some (.gilt .ja) ∧
    eintragungStattzugeben heute .nein = some .nichtGeregelt ∧ bescheidUeberNichteintragung heute true = some (.gilt true) ∧
    pruefersVersprechen heute true = some .anDasVersprechenErinnern ∧ pruefersVersprechen heute false = some .schriftlichOderMuendlichVersprechen := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Befangenheit):** Heute nahe, früher nahe innerhalb zweier Jahre, am Stichtag offen, länger her nicht. -/
theorem befangen_faelle :
    befangen heute .ja none heute = some .ja ∧ befangen heute .nein (some ⟨2026, 1, 1⟩) heute = some .ja ∧
    befangen heute .nein (some ⟨2024, 12, 25⟩) heute = some .offen ∧ befangen heute .nein (some ⟨2024, 12, 24⟩) heute = some .nein ∧
    befangen heute .nein none heute = some .nein := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Termine und Anmeldung):** Sechs Wochen vor dem 15. Mai 2026 ist der 3. April (Karfreitag); dort offen, am 2. April rechtzeitig, am 4. April zu spät. -/
theorem termin_faelle :
    anmeldungZurPruefungRechtzeitig heute ⟨2026, 5, 15⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    anmeldungZurPruefungRechtzeitig heute ⟨2026, 5, 15⟩ ⟨2026, 4, 3⟩ = some .offen ∧
    anmeldungZurPruefungRechtzeitig heute ⟨2026, 5, 15⟩ ⟨2026, 4, 4⟩ = some .nein ∧
    jahresterminErfuellt heute ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧ jahresterminErfuellt heute ⟨2026, 3, 1⟩ ⟨2027, 6, 1⟩ = some .offen ∧
    jahresterminErfuellt heute ⟨2026, 3, 1⟩ ⟨2028, 6, 1⟩ = some .nein ∧
    imRegelabstand heute ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = some true ∧ imRegelabstand heute ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ = some false := by decide

/-- **Satz (Ablauf):** Zulassung, Öffentlichkeit, Kommission, Bekanntgabe. -/
theorem meisterpruefung_zulassung_oeffentlichkeit_bekanntgabe :
    zulassung heute .ja = some .zulassen ∧ zulassung heute .nein = some .verweigernMitBescheid ∧ zulassung heute .offen = some .offen ∧
    muendlicherTeilOeffentlich heute false .ja = some .ja ∧ muendlicherTeilOeffentlich heute true .ja = some .nein ∧
    vorGesamterKommission heute false .ja .ja = some .ja ∧ vorGesamterKommission heute true .ja .ja = some .nein ∧
    vorGesamterKommission heute true .nein .ja = some .ja ∧
    ergebnisBekanntgabeOrdnungsgemaess heute .muendlich .vorsitzVorDerKommission = some true ∧ ergebnisBekanntgabeOrdnungsgemaess heute .muendlich .schriftlichDurchDieStelle = some false ∧
    ergebnisBekanntgabeOrdnungsgemaess heute .schriftlich .schriftlichDurchDieStelle = some true ∧ ergebnisBekanntgabeOrdnungsgemaess heute .schriftlich .vorsitzVorDerKommission = some false := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Einsicht):** Innerhalb eines Jahres; danach nicht. -/
theorem einsicht_faelle :
    einsichtZuGewaehren heute ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧ einsichtZuGewaehren heute ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein := by decide

/-- **Satz (Bestehen und Zeugnisse):** Alle Module, Auszeichnung nur mit beidem, Stimmenmehrheit, Stichentscheid. -/
theorem bestehen_faelle :
    pruefungBestanden heute [.ja, .ja, .ja] = some .ja ∧ pruefungBestanden heute [.ja, .nein] = some .nein ∧
    pruefungBestanden heute [.ja, .offen] = some .offen ∧ pruefungBestanden heute [] = some .offen ∧
    auszeichnung heute .ja .nein = some (.gilt false) ∧ auszeichnung heute .ja .ja = some .nichtGeregelt ∧
    ergebnisNachStimmen heute 2 1 false = some true ∧ ergebnisNachStimmen heute 1 2 true = some false ∧
    ergebnisNachStimmen heute 2 2 true = some true ∧ ergebnisNachStimmen heute 2 2 false = some false ∧
    bestaetigungen heute [(1, true), (2, false), (3, true)] = some [1, 3] ∧
    abschluss heute true false = some .pruefungszeugnis ∧ abschluss heute false true = some .bescheid ∧ abschluss heute false false = some .nichts := by decide

/-- **Satz (Rechte):** Anrechnung, abweichende Methode, Ungültigkeit, Beschwerde, Gebühren, Daten. -/
theorem rechte_faelle :
    nichtZuWiederholenFestlegbar heute true = some (.gilt true) ∧ bescheidUeberAnrechnung heute false = some .nichtGeregelt ∧
    abweichendeMethodeRecht heute true .ja .ja = some .ja ∧ abweichendeMethodeRecht heute true .nein .ja = some .nein ∧
    abweichendeMethodeRecht heute false .ja .ja = some .nein ∧ abweichendeMethodeRecht heute true .ja .nein = some .nein ∧
    ungueltigErklaerbar heute .nein .ja .nein = some .ja ∧ ungueltigErklaerbar heute .nein .nein .nein = some .nein ∧
    beschwerderechtKandidat heute true true = some (.gilt true) ∧ beschwerderechtKandidat heute true false = some .nichtGeregelt ∧
    befreit heute .gebuehrNachGebuehrengesetz = some (.gilt true) ∧ befreit heute .pruefungsgebuehr = some .nichtGeregelt ∧
    gebuehrenDeckend heute 1000 700 300 = some true ∧ gebuehrenDeckend heute 999 700 300 = some false ∧
    verarbeitungErmaechtigt heute .sozialversicherungsnummer .ja = some (.gilt .ja) ∧ verarbeitungErmaechtigt heute .anderes .ja = some .nichtGeregelt := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Randfälle):** Ein vor eineinhalb Jahren beendetes Naheverhältnis befangt noch; Bestätigungen nur für bestandene Gegenstände. -/
theorem pruefer_befangenheit_und_bestaetigung_randfaelle :
    befangen ⟨2026, 12, 25⟩ .nein (some ⟨2024, 6, 1⟩) ⟨2025, 12, 1⟩ = some .ja ∧
    bestaetigungen ⟨2026, 12, 25⟩ [(1, true), (2, false), (3, true)] = some [1, 3] := by decide

/-- **Satz (kumulativ):** Jede Eignungsvoraussetzung zählt; ohne Bestehen keine Auszeichnung; der Bescheid kommt auf Verlangen. -/
theorem pruefer_eignung_braucht_alles :
    vorsitzGeeignet ⟨2026, 12, 25⟩ .ja .nein .ja = some .nein ∧ beisitzerGeeignet ⟨2026, 12, 25⟩ .nein .ja 5 = some .nein ∧
    auszeichnung ⟨2026, 12, 25⟩ .nein .ja = some (.gilt false) ∧ bescheidUeberAnrechnung ⟨2026, 12, 25⟩ true = some (.gilt true) := by decide

/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem meisterpruefung_beginn_je_funktion :
    (∀ (inPruefungsordnungAngeordnet : Bool) (g : Kommissionsgewerbe), (zusaetzlicheBeisitzerHoechstens ⟨2018, 1, 1⟩ inPruefungsordnungAngeordnet g).isSome = true ∧ zusaetzlicheBeisitzerHoechstens ⟨2017, 12, 31⟩ inPruefungsordnungAngeordnet g = none) ∧
    (∀ (art : Pruefungsart), (kommissionenZuBilden ⟨2018, 1, 1⟩ art).isSome = true ∧ kommissionenZuBilden ⟨2017, 12, 31⟩ art = none) ∧
    (∀ (zuWenigeKandidaten infrastrukturFehlt : Wertung), (vonKommissionsbildungAbsehbar ⟨2018, 1, 1⟩ zuWenigeKandidaten infrastrukturFehlt).isSome = true ∧ vonKommissionsbildungAbsehbar ⟨2017, 12, 31⟩ zuWenigeKandidaten infrastrukturFehlt = none) ∧
    (∀ (bestelltAm : Datum), (bestellungBis ⟨2018, 1, 1⟩ bestelltAm).isSome = true ∧ bestellungBis ⟨2017, 12, 31⟩ bestelltAm = none) ∧
    (∀ (rechtsvorschriftenVertraut pruefungsdidaktischKompetent aktivBerufstaetig : Wertung), (vorsitzGeeignet ⟨2018, 1, 1⟩ rechtsvorschriftenVertraut pruefungsdidaktischKompetent aktivBerufstaetig).isSome = true ∧ vorsitzGeeignet ⟨2017, 12, 31⟩ rechtsvorschriftenVertraut pruefungsdidaktischKompetent aktivBerufstaetig = none) ∧
    (∀ (selbstaendigImGewerbe interessenpolitischTaetig beschaeftigtBeiInteressenvertretung : Bool), (vorsitzZuBeachten ⟨2018, 1, 1⟩ selbstaendigImGewerbe interessenpolitischTaetig beschaeftigtBeiInteressenvertretung).isSome = true ∧ vorsitzZuBeachten ⟨2017, 12, 31⟩ selbstaendigImGewerbe interessenpolitischTaetig beschaeftigtBeiInteressenvertretung = none) ∧
    (∀ (fachqualifikation praktischTaetig : Wertung) (jahreVerantwortlich : Nat), (beisitzerGeeignet ⟨2018, 1, 1⟩ fachqualifikation praktischTaetig jahreVerantwortlich).isSome = true ∧ beisitzerGeeignet ⟨2017, 12, 31⟩ fachqualifikation praktischTaetig jahreVerantwortlich = none) ∧
    (∀ (verhindert : Bool) (voraussetzungen : Wertung), (adHocBetrauungZulaessig ⟨2018, 1, 1⟩ verhindert voraussetzungen).isSome = true ∧ adHocBetrauungZulaessig ⟨2017, 12, 31⟩ verhindert voraussetzungen = none) ∧
    (∀ (voraussetzungenAbs4 : Wertung), (eintragungStattzugeben ⟨2018, 1, 1⟩ voraussetzungenAbs4).isSome = true ∧ eintragungStattzugeben ⟨2017, 12, 31⟩ voraussetzungenAbs4 = none) ∧
    (∀ (verlangt : Bool), (bescheidUeberNichteintragung ⟨2018, 1, 1⟩ verlangt).isSome = true ∧ bescheidUeberNichteintragung ⟨2017, 12, 31⟩ verlangt = none) ∧
    (∀ (naheverhaeltnisHeute : Wertung) (frueherBisZum : Option Datum) (pruefungstag : Datum), (befangen ⟨2018, 1, 1⟩ naheverhaeltnisHeute frueherBisZum pruefungstag).isSome = true ∧ befangen ⟨2017, 12, 31⟩ naheverhaeltnisHeute frueherBisZum pruefungstag = none) ∧
    (∀ (schonAbgelegt : Bool), (pruefersVersprechen ⟨2018, 1, 1⟩ schonAbgelegt).isSome = true ∧ pruefersVersprechen ⟨2017, 12, 31⟩ schonAbgelegt = none) ∧
    (∀ (voriger naechster : Datum), (jahresterminErfuellt ⟨2018, 1, 1⟩ voriger naechster).isSome = true ∧ jahresterminErfuellt ⟨2017, 12, 31⟩ voriger naechster = none) ∧
    (∀ (voriger naechster : Datum), (imRegelabstand ⟨2018, 1, 1⟩ voriger naechster).isSome = true ∧ imRegelabstand ⟨2017, 12, 31⟩ voriger naechster = none) ∧
    (∀ (termin angemeldet : Datum), (anmeldungZurPruefungRechtzeitig ⟨2018, 1, 1⟩ termin angemeldet).isSome = true ∧ anmeldungZurPruefungRechtzeitig ⟨2017, 12, 31⟩ termin angemeldet = none) ∧
    (∀ (voraussetzungen : Wertung), (zulassung ⟨2018, 1, 1⟩ voraussetzungen).isSome = true ∧ zulassung ⟨2017, 12, 31⟩ voraussetzungen = none) ∧
    (∀ (einspruch : Bool) (raeumeLassenZu : Wertung), (muendlicherTeilOeffentlich ⟨2018, 1, 1⟩ einspruch raeumeLassenZu).isSome = true ∧ muendlicherTeilOeffentlich ⟨2017, 12, 31⟩ einspruch raeumeLassenZu = none) ∧
    (∀ (abweichendeRegelDerPruefungsordnung : Bool) (sachlichGerechtfertigt unmittelbarkeitGewahrt : Wertung), (vorGesamterKommission ⟨2018, 1, 1⟩ abweichendeRegelDerPruefungsordnung sachlichGerechtfertigt unmittelbarkeitGewahrt).isSome = true ∧ vorGesamterKommission ⟨2017, 12, 31⟩ abweichendeRegelDerPruefungsordnung sachlichGerechtfertigt unmittelbarkeitGewahrt = none) ∧
    (∀ (teil : Teil) (wie : Bekanntgabe), (ergebnisBekanntgabeOrdnungsgemaess ⟨2018, 1, 1⟩ teil wie).isSome = true ∧ ergebnisBekanntgabeOrdnungsgemaess ⟨2017, 12, 31⟩ teil wie = none) ∧
    (∀ (pruefung ersuchtAm : Datum), (einsichtZuGewaehren ⟨2018, 1, 1⟩ pruefung ersuchtAm).isSome = true ∧ einsichtZuGewaehren ⟨2017, 12, 31⟩ pruefung ersuchtAm = none) ∧
    (∀ (module : List Wertung), (pruefungBestanden ⟨2018, 1, 1⟩ module).isSome = true ∧ pruefungBestanden ⟨2017, 12, 31⟩ module = none) ∧
    (∀ (bestanden exzellent : Wertung), (auszeichnung ⟨2018, 1, 1⟩ bestanden exzellent).isSome = true ∧ auszeichnung ⟨2017, 12, 31⟩ bestanden exzellent = none) ∧
    (∀ (dafuer dagegen : Nat) (vorsitzStimmtDafuer : Bool), (ergebnisNachStimmen ⟨2018, 1, 1⟩ dafuer dagegen vorsitzStimmtDafuer).isSome = true ∧ ergebnisNachStimmen ⟨2017, 12, 31⟩ dafuer dagegen vorsitzStimmtDafuer = none) ∧
    (∀ (ergebnisse : List (Nat × Bool)), (bestaetigungen ⟨2018, 1, 1⟩ ergebnisse).isSome = true ∧ bestaetigungen ⟨2017, 12, 31⟩ ergebnisse = none) ∧
    (∀ (alleBestanden bescheidVerlangt : Bool), (abschluss ⟨2018, 1, 1⟩ alleBestanden bescheidVerlangt).isSome = true ∧ abschluss ⟨2017, 12, 31⟩ alleBestanden bescheidVerlangt = none) ∧
    (∀ (teilweiseBestanden : Bool), (nichtZuWiederholenFestlegbar ⟨2018, 1, 1⟩ teilweiseBestanden).isSome = true ∧ nichtZuWiederholenFestlegbar ⟨2017, 12, 31⟩ teilweiseBestanden = none) ∧
    (∀ (verlangt : Bool), (bescheidUeberAnrechnung ⟨2018, 1, 1⟩ verlangt).isSome = true ∧ bescheidUeberAnrechnung ⟨2017, 12, 31⟩ verlangt = none) ∧
    (∀ (behinderungNachgewiesen : Bool) (vorgeschriebeneMethodeUnmoeglich inhaltUndAnforderungenErfuellbar : Wertung), (abweichendeMethodeRecht ⟨2018, 1, 1⟩ behinderungNachgewiesen vorgeschriebeneMethodeUnmoeglich inhaltUndAnforderungenErfuellbar).isSome = true ∧ abweichendeMethodeRecht ⟨2017, 12, 31⟩ behinderungNachgewiesen vorgeschriebeneMethodeUnmoeglich inhaltUndAnforderungenErfuellbar = none) ∧
    (∀ (durchStraftatHerbeigefuehrt erschlichen nachweisbarSchwereMaengel : Wertung), (ungueltigErklaerbar ⟨2018, 1, 1⟩ durchStraftatHerbeigefuehrt erschlichen nachweisbarSchwereMaengel).isSome = true ∧ ungueltigErklaerbar ⟨2017, 12, 31⟩ durchStraftatHerbeigefuehrt erschlichen nachweisbarSchwereMaengel = none) ∧
    (∀ (bescheidDerMeisterpruefungsstelle vomKandidaten : Bool), (beschwerderechtKandidat ⟨2018, 1, 1⟩ bescheidDerMeisterpruefungsstelle vomKandidaten).isSome = true ∧ beschwerderechtKandidat ⟨2017, 12, 31⟩ bescheidDerMeisterpruefungsstelle vomKandidaten = none) ∧
    (∀ (a : Abgabe), (befreit ⟨2018, 1, 1⟩ a).isSome = true ∧ befreit ⟨2017, 12, 31⟩ a = none) ∧
    (∀ (gebuehrenCent aufwandCent entschaedigungCent : Nat), (gebuehrenDeckend ⟨2018, 1, 1⟩ gebuehrenCent aufwandCent entschaedigungCent).isSome = true ∧ gebuehrenDeckend ⟨2017, 12, 31⟩ gebuehrenCent aufwandCent entschaedigungCent = none) ∧
    (∀ (art : Datenart) (erforderlich : Wertung), (verarbeitungErmaechtigt ⟨2018, 5, 25⟩ art erforderlich).isSome = true ∧ verarbeitungErmaechtigt ⟨2018, 5, 24⟩ art erforderlich = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Pruefung350
