import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gewerbeordnung: Vorübergehende grenzüberschreitende Dienstleistung (§§ 373a und 373b GewO 1994)

Wer in einem anderen EU- oder EWR-Staat niedergelassen ist und dort befugt arbeitet, darf in Österreich vorübergehend und gelegentlich tätig werden, ohne den österreichischen
Befähigungsnachweis. Für reglementierte Gewerbe ist vorher eine Anzeige nötig, bei einigen prüft das Ministerium zuerst. Staatsangehörige der Schweiz dürfen höchstens 90 Arbeitstage im Jahr.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 373a (`NOR40202661`), seit 25. Mai 2018; § 373b (`NOR40177505`), seit 18. Jänner 2016.
Vor diesen Tagen gibt das Modul keine Antwort. Die Ministerbezeichnungen im Text (Wirtschaft und Arbeit; Wissenschaft, Forschung und Wirtschaft) meinen denselben Wirtschaftsminister.

Zitate:
* **§ 373a GewO 1994:**
  * § 373a Abs 1 Satz 1: „Staatsangehörige eines Mitgliedstaates der EU oder eines Vertragsstaates des EWR, die in einem anderen Mitgliedstaat der EU oder Vertragsstaat des EWR niedergelassen sind und dort eine Tätigkeit befugt ausüben, auf die die Bestimmungen dieses Bundesgesetzes anzuwenden wären, dürfen diese Tätigkeit vorübergehend und gelegentlich unter den gleichen Voraussetzungen wie Inländer in Österreich ausüben.“
  * § 373a Abs 1 Satz 2: „Die Erbringung des allenfalls vorgeschriebenen Befähigungsnachweises ist nicht erforderlich,“
  * § 373a Abs 1 Z 1: „wenn die gewerbliche Tätigkeit im Niederlassungsmitgliedstaat reglementiert ist oder eine reglementierte Ausbildung im Sinne des Art. 3 lit. e der Richtlinie 2005/36/EG vorliegt oder“
  * § 373a Abs 1 Z 2: „wenn die gewerbliche Tätigkeit oder die Ausbildung zwar nicht im Sinne der Z 1 reglementiert ist, der Dienstleister die gewerbliche Tätigkeit aber mindestens ein Jahr während der vorhergehenden zehn Jahre im Niederlassungsmitgliedstaat ausgeübt hat.“
  * § 373a Abs 1 Schlussteil Satz 1: „Der Bundesminister für Wirtschaft und Arbeit hat die Ausübung der den Gegenstand der Dienstleistung bildenden Tätigkeit zu verbieten, wenn die vorgenannten Voraussetzungen für die Erbringung der Dienstleistung nicht erfüllt sind oder wenn einer der im § 87 Abs. 1 angeführten Entziehungsgründe oder der im § 85 Z 2 angeführte Endigungsgrund oder der Entziehungsgrund des § 135 Abs. 5 auf den Dienstleistungserbringer zutrifft.“
  * § 373a Abs 1 Schlussteil Satz 2: „Wurde eine vorgeschriebene Meldung nach diesem Bundesgesetz nicht erstattet oder gegen die Informationspflichten gemäß Abs. 8 verstoßen, kann der Bundesminister für Wirtschaft und Arbeit die Ausübung für eine dem Grunde des Verbotes angemessene Dauer untersagen.“
  * § 373a Abs 1 Schlussteil Satz 3: „Zuwiderhandlungen gegen die Bestimmungen dieses Absatzes sind gemäß § 366 Abs. 1 Z 1 zu bestrafen.“
  * § 373a Abs 2 Satz 1: „Der Dienstleister hat bei der Ausübung der den Gegenstand seiner Dienstleistung bildenden Tätigkeit die Ausübungsvorschriften nach diesem Bundesgesetz und den nach diesem Bundesgesetz erlassenen Verordnungen zu beachten.“
  * § 373a Abs 2 Satz 2: „Zuwiderhandlungen gegen dieses Gebot sind nach den §§ 367 und 368 zu ahnden.“
  * § 373a Abs 3 Satz 1: „Die Bestimmungen der Abs. 1 und 2 gelten auch für Gesellschaften im Sinne des Art. 34 des EWR-Abkommens, die nach den Rechtsvorschriften einer EWR-Vertragspartei gegründet wurden und ihren satzungsgemäßen Sitz, ihre Hauptverwaltung oder ihre Hauptniederlassung in einem EWR-Vertragsstaat haben.“
  * § 373a Abs 3 Satz 2: „Wenn die genannten Gesellschaften lediglich ihren satzungsgemäßen Sitz in einem EWR-Vertragsstaat haben, muss ihre Tätigkeit in tatsächlicher und dauerhafter Verbindung mit der Wirtschaft eines EWR-Vertragsstaates stehen.“
  * § 373a Abs 4 Satz 1: „Hat die grenzüberschreitende Tätigkeit ein im § 94 angeführtes Gewerbe oder Tätigkeiten, die diesen Gewerben zuzuordnen sind, zum Gegenstand, so hat der Dienstleister dem Bundesminister für Wirtschaft und Arbeit die erstmalige Aufnahme der Tätigkeit vorher schriftlich anzuzeigen und diesen dabei über Einzelheiten zu einem Versicherungsschutz oder einer anderen Art des individuellen oder kollektiven Schutzes in Bezug auf die Berufshaftpflicht zu informieren.“
  * § 373a Abs 4 Satz 2: „Diese Anzeige ist einmal jährlich zu erneuern, wenn der Dienstleister beabsichtigt, während des betreffenden Jahres vorübergehend oder gelegentlich Dienstleistungen zu erbringen.“
  * § 373a Abs 4 Satz 3: „Der Erstanzeige und einer weiteren jährlichen Anzeige bei wesentlichen Änderungen sind folgende Dokumente anzuschließen:“
  * § 373a Abs 4 Z 1: „ein Nachweis über die Staatsangehörigkeit des Dienstleisters;“
  * § 373a Abs 4 Z 2: „eine Bescheinigung darüber, dass der Dienstleister in einem Mitglied- oder Vertragsstaat rechtmäßig zur Ausübung der betreffenden Tätigkeiten niedergelassen ist, einschließlich der Adresse der Niederlassung, und dass ihm die Ausübung dieser Tätigkeiten zum Zeitpunkt der Vorlage der Bescheinigung nicht, auch nicht vorübergehend, untersagt ist;“
  * § 373a Abs 4 Z 3: „ein Berufsqualifikationsnachweis des Dienstleisters;“
  * § 373a Abs 4 Z 4: „in den in Abs. 1 Z 2 genannten Fällen ein Nachweis darüber, dass der Dienstleister die betreffende Tätigkeit während der vorhergehenden zehn Jahre mindestens ein Jahr lang ausgeübt hat;“
  * § 373a Abs 4 Z 5 Satz 1: „sofern die Dienstleistung das Sicherheitsgewerbe (Berufsdetektive, Bewachungsgewerbe) gemäß § 94 Z 62, das Waffengewerbe gemäß § 94 Z 80 oder die Errichtung von Alarmanlagen für Betriebe, Gebäude oder Grundstücke gemäß § 106 Abs. 1 Z 3 zum Gegenstand hat, der Nachweis, dass beim Dienstleister und seinen Arbeitnehmern keine Vorstrafen vorliegen.“
  * § 373a Abs 4 Z 5 Satz 2: „Ist der Dienstleister eine Gesellschaft im Sinne des Abs. 3, so sind der Anzeige die in Z 2 und 4 angeführten Dokumente sowie ein Berufsqualifikationsnachweis des verantwortlichen gesetzlichen Vertreters anzuschließen.“
  * § 373a Abs 5 Satz 1: „Bei Anzeigen über die erstmalige Aufnahme einer Tätigkeit gemäß Abs. 4 ist vom Bundesminister für Wissenschaft, Forschung und Wirtschaft wie folgt zu verfahren:“
  * § 373a Abs 5 Z 1: „Die Anzeigen über die erstmalige Aufnahme einer Tätigkeit gemäß Abs. 4 sind zu überprüfen; dem Antragsteller ist binnen eines Monats der Empfang der Unterlagen zu bestätigen; gegebenenfalls ist ihm mitzuteilen, welche Unterlagen gemäß Abs. 4 fehlen bzw. dass gegen die Ausübung der Tätigkeit kein Einwand besteht.“
  * § 373a Abs 5 Z 2 Satz 1: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat vor der ersten Ausübung einer gewerblichen Tätigkeit neben dem Vorliegen der im Abs. 1 festgelegten Voraussetzungen zu überprüfen, ob aufgrund der mangelnden Berufsqualifikation des Dienstleisters eine schwerwiegende Beeinträchtigung der öffentlichen Gesundheit oder Sicherheit bzw. der Gesundheit oder Sicherheit des Dienstleistungsempfängers zu befürchten ist, sofern es sich um folgende Gewerbe oder diesen Gewerben zuzuordnende Tätigkeiten handelt:“
  * § 373a Abs 5 Z 2 lit a: „die Gewerbe gemäß § 94 Z 2 und 4, das Gewerbe gemäß § 94 Z 5 hinsichtlich der Planung, Berechnung und Leitung von Bauten, die Gewerbe gemäß § 94 Z 14, 23, 32, 33, 34, 41, 46, 48, 53 hinsichtlich der Orthopädieschuhmacher, 55, 62, 69 und 81, und das Gewerbe gemäß § 94 Z 82 hinsichtlich der Planung, Berechnung und Leitung von Holzbauten,“
  * § 373a Abs 5 Z 2 lit b: „das Gewerbe gemäß § 94 Z 5 hinsichtlich der ausführenden Tätigkeiten, die Gewerbe gemäß § 94 Z 6, 10, 16,, 18, 25, 28, 30, 42, 43, 58, 65, 66 und 80, und das Gewerbe gemäß § 94 Z 82 hinsichtlich der ausführenden Tätigkeiten, wenn der Dienstleister die Anerkennungsvoraussetzungen gemäß der nach § 373c Abs. 2 erlassenen Verordnung nicht erfüllt, und“
  * § 373a Abs 5 Z 2 lit c: „die gegebenenfalls gemäß Abs. 6 Z 2 durch Verordnung festgelegten weiteren Gewerbe.“
  * § 373a Abs 5 Z 3 Satz 1: „Bei der Überprüfung nach Z 2 ist wie folgt weiter zu verfahren:“
  * § 373a Abs 5 Z 3 lit a Satz 1: „Wenn eine Beeinträchtigung aufgrund mangelnder Berufsqualifikation nicht zu befürchten ist, ist dies dem Anzeiger binnen einer Frist von höchstens einem Monat nach Eingang der vollständigen Unterlagen mitzuteilen.“
  * § 373a Abs 5 Z 3 lit a Satz 2: „In diesem Fall ist die Tätigkeit ab Einlangen der Mitteilung des Bundesministers für Wissenschaft, Forschung und Wirtschaft beim Antragsteller zulässig.“
  * § 373a Abs 5 Z 3 lit b Satz 1: „Die Anzeige ist binnen einer Frist von höchstens einem Monat nach Eingang der vollständigen Unterlagen nur unter der Bedingung der Ablegung einer Eignungsprüfung nach Abs. 7 mit Bescheid zur Kenntnis zu nehmen, wenn zwischen der beruflichen Qualifikation des Dienstleisters und der in Österreich geforderten Ausbildung ein wesentlicher Unterschied in der Art besteht, dass dies der öffentlichen Gesundheit oder Sicherheit abträglich ist, und dieser Unterschied durch Berufserfahrung oder durch Kenntnisse, Fähigkeiten und Kompetenzen des Dienstleisters, die durch lebenslanges Lernen erworben und hiefür förmlich von einer dafür zuständigen Stelle als gültig anerkannt wurden, nicht ausgeglichen wird.“
  * § 373a Abs 5 Z 3 lit b Satz 2: „Der Inhalt der Eignungsprüfung ist vom Bundesminister für Wissenschaft, Forschung und Wirtschaft im Bescheid festzulegen.“
  * § 373a Abs 5 Z 3 lit b Satz 3: „Die Erbringung der Dienstleistung muss innerhalb des Monats erfolgen können, der auf die Entscheidung des Bundesministers für Wissenschaft, Forschung und Wirtschaft folgt.“
  * § 373a Abs 5 Z 3 lit c Satz 1: „Wenn im Verfahren Schwierigkeiten auftreten, die zu einer Verzögerung führen könnten, so unterrichtet der Bundesminister für Wissenschaft, Forschung und Wirtschaft den Antragsteller innerhalb eines Monats nach Eingang der Anzeige und der Begleitdokumente über die Gründe für diese Verzögerung und über den Zeitplan für eine Entscheidung.“
  * § 373a Abs 5 Z 3 lit c Satz 2: „Die Entscheidung muss vor Ablauf des zweiten Monats ab Eingang der vollständigen Unterlagen beim Bundesminister für Wissenschaft, Forschung und Wirtschaft ergehen.“
  * § 373a Abs 5 Z 3 lit d: „Wenn bis zum Ablauf des zweiten Monats ab Eingang der vollständigen Unterlagen beim Bundesminister für Wissenschaft, Forschung und Wirtschaft keine Reaktion des Bundesministers für Wissenschaft, Forschung und Wirtschaft erfolgt, darf die Tätigkeit erbracht werden.“
  * § 373a Abs 5 Schlussteil: „Der Bundesminister für Wissenschaft, Forschung und Wirtschaft hat Dienstleister im Sinne des Abs. 4 bzw. des Abs. 6 Z 1 unter Angabe von Name (Firma), Vorname, Geburtsdatum, Staatsangehörigkeit, Adresse der Niederlassung, einer etwaigen Kontaktadresse, etwaigen sonstigen Kontaktdaten im Inland und der ausgeübten Tätigkeit im Internet sichtbar zu machen.“
  * § 373a Abs 6 Satz 1: „Der Bundesminister für Wirtschaft und Arbeit kann durch Verordnung“
  * § 373a Abs 6 Z 1: „zusätzlich zu den Gewerben gemäß § 94 auch freie Gewerbe bezeichnen, bei denen wegen Vorliegen einer Gefährdung der öffentlichen Ordnung, Sicherheit, Gesundheit oder des Schutzes der Umwelt eine Anzeige gemäß Abs. 4, jedoch ohne Verpflichtung zur Vorlage der Dokumente gemäß Abs. 4 Z 3 und 4, vorzunehmen ist, sowie“
  * § 373a Abs 6 Z 2 Satz 1: „weitere Gewerbe gemäß § 94 (bzw. § 31) bezeichnen, für die eine Überprüfung gemäß Abs. 5 vorzunehmen ist.“
  * § 373a Abs 6 Z 2 Satz 2: „Unter Bedachtnahme auf die Richtlinie 2005/36/EG hat der Bundesminister für Wirtschaft und Arbeit dabei Gewerbe zu bezeichnen, die die öffentliche Gesundheit oder Sicherheit berühren und bei denen bei mangelnder Berufsqualifikation eines Dienstleisters eine schwerwiegende Beeinträchtigung der Gesundheit oder Sicherheit von Personen zu erwarten ist.“
  * § 373a Abs 7 Satz 1: „Die im Abs. 5 genannte Eignungsprüfung ist vor einer von der Meisterprüfungstelle zu bildenden Kommission abzulegen.“
  * § 373a Abs 7 Satz 2: „Dem Anzeiger ist zu ermöglichen, die Eignungsprüfung innerhalb eines Monats nach Rechtskraft des Bescheides abzulegen.“
  * § 373a Abs 7 Satz 3: „Auf die Durchführung der Eignungsprüfung sind die Bestimmungen der §§ 350 bis 352 sinngemäß anzuwenden.“
  * § 373a Abs 7 Satz 4: „Sofern die Eignungsprüfung oder ein Anpassungslehrgang gemäß Abs. 5 vom Prüfungswerber nicht erfolgreich absolviert worden sind, darf er die den Gegenstand seiner Anzeige bildende Dienstleistung nicht erbringen.“
  * § 373a Abs 7 Satz 5: „Zuwiderhandlungen gegen dieses Verbot sind gemäß § 366 Abs. 1 Z 1 zu bestrafen.“
  * § 373a Abs 8 Satz 1: „In Fällen von Gewerben gemäß Abs. 5 Z 2 und Abs. 6 Z 2 hat die Dienstleistung unter der Berufsbezeichnung des Aufnahmemitgliedstaates, in allen anderen Fällen unter der Berufsbezeichnung des Niederlassungsmitgliedstaates, sofern eine solche nicht existiert, unter Angabe des Ausbildungsnachweises in einer Amtssprache des Niederlassungsmitgliedstaates zu erfolgen.“
  * § 373a Abs 8 Satz 2: „Bei nicht dem Abs. 5 Z 2 oder Abs. 6 unterliegenden Gewerben hat der Dienstleister zusätzlich zur Erfüllung sonstiger Informationsanforderungen dem Dienstleistungsempfänger schriftlich vor Vertragsabschluß folgende Informationen zu liefern:“
  * § 373a Abs 8 Z 1: „falls der Dienstleister in ein Handelsregister oder ein ähnliches öffentliches Register eingetragen ist, das Register, in das er eingetragen ist, und die Nummer der Eintragung oder gleichwertige, der Identifikation dienende Angaben aus diesem Register;“
  * § 373a Abs 8 Z 2: „falls die Tätigkeit im Niederlassungsmitgliedstaat zulassungspflichtig ist, den Namen und die Anschrift der zuständigen Aufsichtsbehörde;“
  * § 373a Abs 8 Z 3: „die Berufskammern oder vergleichbare Organisationen, denen der Dienstleister angehört;“
  * § 373a Abs 8 Z 4: „die Berufsbezeichnung oder, falls eine solche Berufsbezeichnung nicht existiert, den Ausbildungsnachweis des Dienstleisters und den Mitgliedstaat, in dem die Berufsbezeichnung verliehen bzw. der Ausbildungsnachweis ausgestellt wurde;“
  * § 373a Abs 8 Z 5: „falls der Dienstleister eine mehrwertsteuerpflichtige Tätigkeit ausübt, die Umsatzsteueridentifikationsnummer nach Artikel 22 Absatz 1 der Richtlinie 77/388/EWG zur Harmonisierung der Rechtsvorschriften der Mitgliedstaaten über die Umsatzsteuern – Gemeinsames Mehrwertsteuersystem: einheitliche steuerpflichtige Bemessungsgrundlage;“
  * § 373a Abs 8 Z 6: „Einzelheiten zu einem Versicherungsschutz oder einer anderen Art des individuellen oder kollektiven Schutzes in Bezug auf die Berufshaftpflicht.“
* **§ 373b GewO 1994:**
  * § 373b Abs 1 Satz 1: „Die Bestimmungen des § 373a gelten für Staatsangehörige der Schweizerischen Eidgenossenschaft und Gesellschaften, die nach schweizerischem Recht gegründet wurden und ihren satzungsgemäßen Sitz, ihre Hauptverwaltung oder ihre Hauptniederlassung in der Schweiz haben, sinngemäß mit der Maßgabe, dass von ihnen Dienstleistungen in Österreich erbracht werden dürfen, deren tatsächliche Dauer 90 Arbeitstage pro Kalenderjahr nicht überschreitet.“
  * § 373b Abs 1 Satz 2: „Hinsichtlich der Anerkennung von beruflichen Qualifikationen zum Zwecke der Gründung einer Niederlassung in Österreich sind Staatsangehörige der Schweizerischen Eidgenossenschaft Staatsangehörigen eines Mitgliedstaates der EU oder eines Vertragsstaates des EWR gleichgestellt.“
  * § 373b Abs 2 Satz 1: „Nachfolgende Personen sind Staatsangehörigen eines Mitgliedstaates der EU, eines Vertragsstaates des EWR hinsichtlich der Anwendung der Bestimmung des § 373a gleichgestellt:“
  * § 373b Abs 2 Z 1: „Familienangehörige von Staatsangehörigen eines Mitgliedstaates der EU oder eines Vertragsstaates des EWR, die zum Aufenthalt in einem Mitgliedstaat der EU oder einem Vertragsstaat des EWR berechtigt sind,“
  * § 373b Abs 2 Z 2: „Personen, die durch eine österreichische Asylbehörde oder den Asylgerichtshof den Status eines Asylberechtigten gemäß § 3 Asylgesetz 2005, BGBl. I Nr. 100 in der jeweils geltenden Fassung, oder den Status eines subsidiär Schutzberechtigten gemäß § 8 Asylgesetz 2005 oder einen entsprechenden Status nach den vor Inkrafttreten des Asylgesetzes 2005 geltenden asylrechtlichen Bestimmungen zuerkannt erhalten haben,“
  * § 373b Abs 2 Z 3: „Personen, die über einen Aufenthaltstitel mit einem Recht auf Niederlassung gemäß § 45 oder § 49 NAG verfügen,“
  * § 373b Abs 2 Z 4: „Personen, die über einen Aufenthaltstitel … Blaue Karte EU … gemäß § 42 NAG verfügen.“
  * § 373b Abs 3: „Hinsichtlich der in den §§ 373c bis 373f angeführten Tätigkeiten und Ausbildungen können Tätigkeiten und Ausbildungen aus einem Mitgliedstaat der EU, einem Vertragsstaat des EWR oder der Schweizerischen Eidgenossenschaft oder gleichgestellte Ausbildungsnachweise gemäß Art. 3 Abs. 3 der RL 2005/36/EG geltend gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Rechtssätze, abgefragt nach der Norm: § 373a 19 Treffer (10 gelesen); Ra 2017/04/0087 im Volltext. Verwaltungsgerichte und Unionsgerichte nicht abgefragt.

* VwGH 16. 5. 2018, Ra 2017/04/0087 (`ECLI:AT:VWGH:2018:RA2017040087.L04`): Die fehlende Anzeige nach § 373a Abs 4 ist keine Übertretung nach § 366 Abs 1 Z 1.
* Derselbe Beschluss (`.L05` bis `.L07`): ‚Vorübergehend und gelegentlich‘ richtet sich nach Dauer, Häufigkeit, Regelmäßigkeit und Kontinuität (nach dem EuGH); das Modell führt es als Wertung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 373a Abs 5 Z 2 lit b schreibt ‚16,, 18‘ (doppelter Beistrich); gemeint ist die Aufzählung Z 16, 18. Alle genannten Ziffern stehen im geltenden § 94.

## Befunde

* **Ein Befähigungsnachweis entfällt schon mit Reglementierung im Herkunftsstaat oder mit einem Jahr Praxis in zehn Jahren (`ein_jahr_in_zehn`).**
* **Schweigt das Ministerium, darf nach Ablauf des zweiten Monats gearbeitet werden (`schweigen_zwei_monate`).**
* **Für Schweizer gilt eine Grenze von 90 Arbeitstagen im Kalenderjahr (`neunzig_arbeitstage`).**

## Annahmen

* Ein Jahr sind zwölf Monate Ausübung innerhalb der letzten zehn Jahre; die Monatszahl ist Eingabe.
* Bei einer Gesellschaft ersetzt der Nachweis des verantwortlichen Vertreters den Nachweis der Staatsangehörigkeit und der Qualifikation des Dienstleisters; der Wortlaut zählt nur Z 2 und 4 auf.
* Die Monatsfristen des Abs 5 sind Fristen der Behörde. Fällt ein Ende auf einen freien Tag, bleibt offen, ob es auf den nächsten Werktag rückt.

## Nicht modelliert

* @nicht-modelliert 10007517/p373a/abs5/s1: Veröffentlichung der Dienstleister im Internet (Berichtswesen).
* @nicht-modelliert 10007517/p373a/abs6/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p373a/abs6/z1: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p373a/abs6/z2/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10007517/p373a/abs6/z2/satz2: Vorgabe für die Verordnung.
* @nicht-modelliert 10007517/p373b/abs3: Geltendmachen der Ausbildungen in den §§ 373c bis 373f; dort als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 373a, 373b GewO, VwGH 16. 5. 2018, Ra 2017/04/0087 (Dienstleistungsfreiheit, Anzeige, Prüfung, Fristen, Schweiz) | `ein_jahr_in_zehn`, `schweigen_zwei_monate`, `neunzig_arbeitstage`, `fehlende_anzeige_kein_366`

namespace AustrianLawLean.GewO.Dienstleistung373a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung des § 373a. -/
def fassung373a : Datum := ⟨2018, 5, 25⟩
/-- Beginn der gelesenen Fassung des § 373b. -/
def fassung373b : Datum := ⟨2016, 1, 18⟩

/-! ## Wer darf -/

/-- Die vier Gruppen, die § 373b Abs 2 gleichstellt. -/
inductive Gleichgestellt where
  | familienangehoerigerMitAufenthaltsrecht
  | asylOderSubsidiaer
  | niederlassungsrechtNach45oder49Nag
  | blaueKarteEu
  deriving DecidableEq, Repr

/-- Wer die Dienstleistung erbringt. -/
inductive Dienstleister where
  | ewrStaatsangehoeriger
  | schweizerStaatsangehoeriger
  | gleichgestellt (g : Gleichgestellt)
  /-- Gesellschaft nach Art. 34 EWR-Abkommen (Abs 3). -/
  | ewrGesellschaft (nurSatzungsSitz : Bool) (dauerhafteVerbindung : Wertung)
  | schweizerGesellschaft
  | andere
  deriving DecidableEq, Repr

/-- **§ 373a Abs 3 und § 373b Abs 1 und 2:** Gehört die Person zu den Begünstigten?
    * @key 10007517/p373a/abs3/satz1
    * @key 10007517/p373a/abs3/satz2
    * @key 10007517/p373b/abs2/satz1
    * @key 10007517/p373b/abs2/z1
    * @key 10007517/p373b/abs2/z2
    * @key 10007517/p373b/abs2/z3
    * @key 10007517/p373b/abs2/z4
    * @key 10007517/p373b/abs1/satz1 -/
def beguenstigt (d : Dienstleister) : Wertung :=
  match d with
  | .ewrStaatsangehoeriger | .schweizerStaatsangehoeriger | .schweizerGesellschaft => .ja
  | .gleichgestellt _ => .ja
  | .ewrGesellschaft false _ => .ja
  | .ewrGesellschaft true v => v
  | .andere => .nein

/-- Ist der Dienstleister aus der Schweiz (dann gilt die 90-Tage-Grenze)? -/
def ausDerSchweiz : Dienstleister → Bool
  | .schweizerStaatsangehoeriger | .schweizerGesellschaft => true
  | _ => false

/-- Die Lage des Dienstleisters. -/
structure Lage where
  wer : Dienstleister
  /-- In einem anderen Mitglied- oder Vertragsstaat (oder der Schweiz) niedergelassen und dort befugt tätig. -/
  niedergelassenUndBefugt : Bool
  voruebergehendUndGelegentlich : Wertung
  /-- Tatsächliche Arbeitstage in diesem Kalenderjahr (zählt nur bei der Schweiz). -/
  arbeitstageImKalenderjahr : Nat

/-- **§ 373a Abs 1 Satz 1 und § 373b Abs 1 Satz 1:** Darf die Tätigkeit unter den gleichen Voraussetzungen wie von Inländern ausgeübt werden? Die übrigen Voraussetzungen (Anzeige, Prüfung) stehen unten.
    `.nein` heißt: Diese Freiheit greift nicht; ob die Tätigkeit aus anderem Grund erlaubt ist, sagt die Stelle nicht.
    * @key 10007517/p373a/abs1/satz1
    * @key 10007517/p373b/abs1/satz1 -/
def darfDienstleisten (tag : Datum) (l : Lage) : Option Wertung :=
  seit fassung373a tag
    (Wertung.und (beguenstigt l.wer)
      (Wertung.und (Wertung.ofBool (l.niedergelassenUndBefugt && (!ausDerSchweiz l.wer || decide (l.arbeitstageImKalenderjahr ≤ 90))))
        l.voruebergehendUndGelegentlich))

/-- **§ 373a Abs 1 Satz 2, Z 1 und 2:** Entfällt der österreichische Befähigungsnachweis? Bei Reglementierung oder reglementierter Ausbildung im Herkunftsstaat, sonst mit mindestens zwölf Monaten
    Ausübung in den letzten zehn Jahren.
    * @key 10007517/p373a/abs1/satz2
    * @key 10007517/p373a/abs1/z1
    * @key 10007517/p373a/abs1/z2 -/
def befaehigungsnachweisEntfaellt (tag : Datum) (reglementiertImHerkunftsstaat : Bool) (monateAusuebungInZehnJahren : Nat) : Option (GewO.Aussage Bool) :=
  seit fassung373a tag (if reglementiertImHerkunftsstaat || decide (12 ≤ monateAusuebungInZehnJahren) then .gilt true else .nichtGeregelt)

/-- **§ 373b Abs 1 Satz 2:** Für die Anerkennung zum Zweck der Niederlassung sind Schweizer Staatsangehörige EU/EWR-Angehörigen gleichgestellt.
    * @key 10007517/p373b/abs1/satz2 -/
def gleichgestelltFuerAnerkennung (tag : Datum) (schweizerStaatsangehoeriger : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung373b tag (if schweizerStaatsangehoeriger then .gilt true else .nichtGeregelt)

/-! ## Verbot und Strafen -/

/-- Was der Minister tun muss oder darf. -/
inductive Verbot where
  | mussVerbieten
  | kannUntersagen
  | keinesNachDieserStelle
  deriving DecidableEq, Repr

/-- **§ 373a Abs 1 Schlussteil:** Verbot, wenn Voraussetzungen fehlen oder ein Entziehungsgrund des § 87 Abs 1, der Endigungsgrund des § 85 Z 2 oder der Entziehungsgrund des § 135 Abs 5 vorliegt; Untersagung möglich bei fehlender Meldung oder verletzter Information.
    * @key 10007517/p373a/abs1/s1/satz1
    * @key 10007517/p373a/abs1/s1/satz2 -/
def verbot (tag : Datum) (voraussetzungenErfuellt : Bool) (entziehungsOderEndigungsgrund meldungFehltOderInfoVerletzt : Bool) : Option Verbot :=
  seit fassung373a tag
    (if !voraussetzungenErfuellt || entziehungsOderEndigungsgrund then .mussVerbieten
     else if meldungFehltOderInfoVerletzt then .kannUntersagen
     else .keinesNachDieserStelle)

/-- Was verletzt wird. -/
inductive Verstoss where
  | gegenAbs1
  | ausuebungsvorschrift
  /-- Dienstleistung trotz nicht bestandener Eignungsprüfung (Abs 7). -/
  | trotzPruefungNichtBestanden
  | anzeigeNachAbs4Fehlt
  deriving DecidableEq, Repr

/-- Welche Strafbestimmung. -/
inductive Strafe where
  | paragraph366Abs1Z1
  | paragraphen367Und368
  | keineNachDiesenStellen
  deriving DecidableEq, Repr

/-- **§ 373a Abs 1 Schlussteil Satz 3, Abs 2 und Abs 7 Satz 5:** Verstöße gegen Abs 1 und Arbeiten trotz nicht bestandener Prüfung fallen unter § 366 Abs 1 Z 1, Verstöße gegen die Ausübungsvorschriften
    unter §§ 367 und 368; die fehlende Anzeige ist nach dem VwGH keine Übertretung nach § 366 Abs 1 Z 1.
    * @key 10007517/p373a/abs1/s1/satz3
    * @key 10007517/p373a/abs2/satz1
    * @key 10007517/p373a/abs2/satz2
    * @key 10007517/p373a/abs7/satz5 -/
def strafbestimmung (tag : Datum) (v : Verstoss) : Option Strafe :=
  seit fassung373a tag
    (match v with
     | .gegenAbs1 | .trotzPruefungNichtBestanden => .paragraph366Abs1Z1
     | .ausuebungsvorschrift => .paragraphen367Und368
     | .anzeigeNachAbs4Fehlt => .keineNachDiesenStellen)

/-! ## Abs 4: die Anzeige -/

/-- **§ 373a Abs 4 Satz 1:** Ist eine vorherige Anzeige nötig? Bei Gewerben des § 94 und bei den durch Verordnung bezeichneten freien Gewerben (Abs 6 Z 1).
    * @key 10007517/p373a/abs4/satz1 -/
def anzeigeNoetig (tag : Datum) (gewerbeNach94 freiesNachVerordnung : Bool) : Option Bool :=
  seit fassung373a tag (gewerbeNach94 || freiesNachVerordnung)

/-- **§ 373a Abs 4 Satz 2:** Jährlich erneuern, wenn man im Jahr Dienstleistungen erbringen will.
    * @key 10007517/p373a/abs4/satz2 -/
def jaehrlichZuErneuern (tag : Datum) (beabsichtigtImJahr : Bool) : Option (GewO.Aussage Bool) :=
  seit fassung373a tag (if beabsichtigtImJahr then .gilt true else .nichtGeregelt)

/-- Die Unterlagen. -/
inductive Unterlage where
  | staatsangehoerigkeit
  | niederlassungsbescheinigung
  | berufsqualifikation
  | qualifikationDesVertreters
  | einJahrPraxis
  | keineVorstrafen
  deriving DecidableEq, Repr

/-- Der Fall einer Anzeige. -/
structure Anzeige where
  /-- Erstanzeige oder jährliche Anzeige nach wesentlichen Änderungen. -/
  erstOderWesentlicheAenderung : Bool
  gesellschaft : Bool
  /-- Fall des Abs 1 Z 2 (Praxis statt Reglementierung). -/
  praxisfall : Bool
  /-- Sicherheitsgewerbe (§ 94 Z 62), Waffengewerbe (Z 80) oder Alarmanlagen (§ 106 Abs 1 Z 3). -/
  sicherheitsOderWaffenOderAlarm : Bool
  /-- Freies Gewerbe nach Abs 6 Z 1 (ohne Qualifikations- und Praxisnachweis). -/
  freiesNachVerordnung : Bool

/-- **§ 373a Abs 4 Satz 3 mit Z 1 bis 5 und Abs 6 Z 1:** Welche Unterlagen sind anzuschließen? Ohne Erst- oder Änderungsanzeige keine.
    * @key 10007517/p373a/abs4/satz3
    * @key 10007517/p373a/abs4/z1
    * @key 10007517/p373a/abs4/z2
    * @key 10007517/p373a/abs4/z3
    * @key 10007517/p373a/abs4/z4
    * @key 10007517/p373a/abs4/z5/satz1
    * @key 10007517/p373a/abs4/z5/satz2 -/
def unterlagen (tag : Datum) (a : Anzeige) : Option (List Unterlage) :=
  seit fassung373a tag
    (if !a.erstOderWesentlicheAenderung then []
     else
       (if a.gesellschaft then [.niederlassungsbescheinigung, .qualifikationDesVertreters]
        else [.staatsangehoerigkeit, .niederlassungsbescheinigung] ++ (if a.freiesNachVerordnung then [] else [.berufsqualifikation])) ++
       (if a.praxisfall && !a.freiesNachVerordnung then [.einJahrPraxis] else []) ++
       (if a.sicherheitsOderWaffenOderAlarm then [.keineVorstrafen] else []))

/-! ## Abs 5: die Überprüfung -/

/-- Das Gewerbe nach § 94 und was davon ausgeübt wird. -/
structure Gewerbefall where
  ziffer94 : Nat
  /-- Bei Z 5 und Z 82: Planung, Berechnung und Leitung (sonst ausführend). -/
  planend : Bool
  /-- Bei Z 53: Orthopädieschuhmacher. -/
  orthopaedieschuhmacher : Bool
  /-- Die Anerkennungsvoraussetzungen der Verordnung nach § 373c Abs 2 sind erfüllt. -/
  anerkennungsvoraussetzungenErfuellt : Bool
  /-- Durch Verordnung nach Abs 6 Z 2 bezeichnet. -/
  durchVerordnungBezeichnet : Bool

/-- Die Ziffern der lit a ohne Einschränkung. -/
def litAZiffern : List Nat := [2, 4, 14, 23, 32, 33, 34, 41, 46, 48, 55, 62, 69, 81]
/-- Die Ziffern der lit b ohne Einschränkung. -/
def litBZiffern : List Nat := [6, 10, 16, 18, 25, 28, 30, 42, 43, 58, 65, 66, 80]

/-- **§ 373a Abs 5 Z 2:** Wird vor der ersten Ausübung geprüft, ob eine schwerwiegende Beeinträchtigung zu befürchten ist?
    * @key 10007517/p373a/abs5/z2/satz1
    * @key 10007517/p373a/abs5/z2/lita
    * @key 10007517/p373a/abs5/z2/litb
    * @key 10007517/p373a/abs5/z2/litc -/
def pruefpflichtig (tag : Datum) (g : Gewerbefall) : Option Bool :=
  seit fassung373a tag
    (litAZiffern.contains g.ziffer94 ||
     (g.ziffer94 == 53 && g.orthopaedieschuhmacher) ||
     ((g.ziffer94 == 5 || g.ziffer94 == 82) && g.planend) ||
     (!g.anerkennungsvoraussetzungenErfuellt &&
       (litBZiffern.contains g.ziffer94 || ((g.ziffer94 == 5 || g.ziffer94 == 82) && !g.planend))) ||
     g.durchVerordnungBezeichnet)

/-- Die Antwort des Ministers auf die Anzeige. -/
inductive Antwort where
  /-- Noch nichts eingelangt. -/
  | keine
  /-- Mitteilung, dass nichts zu befürchten ist, eingelangt am. -/
  | keineBeeintraechtigung (eingelangt : Datum)
  /-- Bescheid: nur nach Eignungsprüfung. -/
  | eignungspruefungVerlangt (bestanden : Bool)
  deriving DecidableEq, Repr

/-- **§ 373a Abs 5 Z 3 und Abs 7:** Darf bei einem prüfpflichtigen Gewerbe die Arbeit am Tag `heute` begonnen werden? `vollstaendig` ist der Tag des Eingangs der vollständigen Unterlagen.
    * @key 10007517/p373a/abs5/z3/lita/satz2
    * @key 10007517/p373a/abs5/z3/litd
    * @key 10007517/p373a/abs7/satz4 -/
def darfBeginnen (vollstaendig heute : Datum) (a : Antwort) : Option Wertung :=
  seit fassung373a vollstaendig
    (match a with
     | .keineBeeintraechtigung e => Wertung.ofBool (Datum.le e heute)
     | .eignungspruefungVerlangt b => Wertung.ofBool b
     | .keine => Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vollstaendig 2) heute))

/-- Die Behördenfristen. -/
inductive Behoerdenfrist where
  /-- Empfang der Unterlagen bestätigen (Z 1). -/
  | empfangsbestaetigung
  /-- Mitteilung oder Bescheid (lit a und b). -/
  | entscheidungNachVollstaendigkeit
  /-- Über Verzögerung unterrichten (lit c Satz 1). -/
  | verzoegerungsinformation
  /-- Entscheidung bei Verzögerung (lit c Satz 2). -/
  | entscheidungBeiVerzoegerung
  deriving DecidableEq, Repr

/-- Wie viele Monate die Frist dauert. -/
def Behoerdenfrist.monate : Behoerdenfrist → Nat
  | .empfangsbestaetigung | .entscheidungNachVollstaendigkeit | .verzoegerungsinformation => 1
  | .entscheidungBeiVerzoegerung => 2

/-- **§ 373a Abs 5 Z 1 und Z 3:** Ist die Behörde am Tag `gehandelt` rechtzeitig? `beginn` ist der Tag, an dem die Frist zu laufen beginnt (Eingang der Anzeige oder der vollständigen Unterlagen).
    * @key 10007517/p373a/abs5/satz1
    * @key 10007517/p373a/abs5/z1
    * @key 10007517/p373a/abs5/z3/satz1
    * @key 10007517/p373a/abs5/z3/lita/satz1
    * @key 10007517/p373a/abs5/z3/litb/satz1
    * @key 10007517/p373a/abs5/z3/litc/satz1
    * @key 10007517/p373a/abs5/z3/litc/satz2 -/
def behoerdeRechtzeitig (f : Behoerdenfrist) (beginn gehandelt : Datum) : Option Wertung :=
  seit fassung373a beginn (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate beginn f.monate) gehandelt)

/-- **§ 373a Abs 5 Z 3 lit b Satz 1:** Liegt ein wesentlicher Unterschied vor, der der Gesundheit oder Sicherheit schadet und nicht ausgeglichen ist, wird nur unter der Bedingung der Eignungsprüfung zur Kenntnis genommen.
    * @key 10007517/p373a/abs5/z3/litb/satz1 -/
def eignungspruefungNoetig (tag : Datum) (wesentlicherSchaedlicherUnterschied ausgeglichenDurchErfahrungOderLernen : Wertung) : Option Wertung :=
  seit fassung373a tag (Wertung.und wesentlicherSchaedlicherUnterschied (Wertung.nicht ausgeglichenDurchErfahrungOderLernen))

/-- Pflichten zur Eignungsprüfung. -/
inductive Pruefungspflicht where
  /-- Der Bescheid legt den Inhalt fest (lit b Satz 2). -/
  | inhaltImBescheid
  /-- Ablegung binnen eines Monats nach Rechtskraft ermöglichen (Abs 7 Satz 2). -/
  | ablegungBinnenEinesMonats
  /-- Dienstleistung im Monat nach der Entscheidung möglich (lit b Satz 3). -/
  | erbringungImFolgemonat
  /-- Vor einer Kommission der Meisterprüfungsstelle (Abs 7 Satz 1). -/
  | vorKommission
  /-- §§ 350 bis 352 sinngemäß (Abs 7 Satz 3). -/
  | paragraphen350bis352
  deriving DecidableEq, Repr

/-- **§ 373a Abs 5 Z 3 lit b Satz 2 und 3, Abs 7 Satz 1 bis 3:** Die Regeln zur Prüfung, wenn eine Eignungsprüfung verlangt wird; sonst keine.
    * @key 10007517/p373a/abs5/z3/litb/satz2
    * @key 10007517/p373a/abs5/z3/litb/satz3
    * @key 10007517/p373a/abs7/satz1
    * @key 10007517/p373a/abs7/satz2
    * @key 10007517/p373a/abs7/satz3 -/
def pruefungsPflichten (tag : Datum) (eignungspruefungVerlangt : Bool) : Option (List Pruefungspflicht) :=
  seit fassung373a tag
    (if eignungspruefungVerlangt then [.inhaltImBescheid, .erbringungImFolgemonat, .vorKommission, .ablegungBinnenEinesMonats, .paragraphen350bis352] else [])

/-! ## Abs 8: Berufsbezeichnung und Informationen -/

/-- Welche Bezeichnung geführt wird. -/
inductive Bezeichnung where
  | desAufnahmestaates
  | desNiederlassungsstaates
  | ausbildungsnachweisInAmtsspracheDesNiederlassungsstaates
  deriving DecidableEq, Repr

/-- **§ 373a Abs 8 Satz 1:** Unter welcher Bezeichnung?
    * @key 10007517/p373a/abs8/satz1 -/
def berufsbezeichnung (tag : Datum) (gewerbeAbs5Z2OderAbs6Z2 bezeichnungImHerkunftsstaatVorhanden : Bool) : Option Bezeichnung :=
  seit fassung373a tag
    (if gewerbeAbs5Z2OderAbs6Z2 then .desAufnahmestaates
     else if bezeichnungImHerkunftsstaatVorhanden then .desNiederlassungsstaates
     else .ausbildungsnachweisInAmtsspracheDesNiederlassungsstaates)

/-- Die Informationen vor Vertragsabschluss (Z 1 bis 6). -/
inductive Information where
  | registereintrag | aufsichtsbehoerde | berufskammern | berufsbezeichnung | ustId | versicherungsschutz
  deriving DecidableEq, Repr

/-- Die Umstände des Dienstleisters. -/
structure Umstaende where
  /-- In einem Handels- oder ähnlichen Register eingetragen. -/
  imRegister : Bool
  /-- Die Tätigkeit ist im Niederlassungsstaat zulassungspflichtig. -/
  zulassungspflichtig : Bool
  mehrwertsteuerpflichtig : Bool

/-- **§ 373a Abs 8 Satz 2 und Z 1 bis 6:** Welche Informationen schriftlich vor Vertragsabschluss? Nur bei Gewerben, die weder Abs 5 Z 2 noch Abs 6 unterliegen.
    * @key 10007517/p373a/abs8/satz2
    * @key 10007517/p373a/abs8/z1
    * @key 10007517/p373a/abs8/z2
    * @key 10007517/p373a/abs8/z3
    * @key 10007517/p373a/abs8/z4
    * @key 10007517/p373a/abs8/z5
    * @key 10007517/p373a/abs8/z6 -/
def informationen (tag : Datum) (gewerbeAbs5Z2OderAbs6 : Bool) (u : Umstaende) : Option (List Information) :=
  seit fassung373a tag
    (if gewerbeAbs5Z2OderAbs6 then []
     else (if u.imRegister then [.registereintrag] else []) ++
       (if u.zulassungspflichtig then [.aufsichtsbehoerde] else []) ++
       [.berufskammern, .berufsbezeichnung] ++
       (if u.mehrwertsteuerpflichtig then [.ustId] else []) ++
       [.versicherungsschutz])

/-! ## Sätze -/

/-- Muster: deutsche Handwerkerin, vorübergehend. -/
def musterEwr : Lage := ⟨.ewrStaatsangehoeriger, true, .ja, 40⟩

theorem ewr_darf_vorueberghend :
    darfDienstleisten ⟨2026, 12, 25⟩ musterEwr = some .ja ∧
    darfDienstleisten ⟨2026, 12, 25⟩ { musterEwr with niedergelassenUndBefugt := false } = some .nein ∧
    darfDienstleisten ⟨2026, 12, 25⟩ { musterEwr with voruebergehendUndGelegentlich := .nein } = some .nein ∧
    darfDienstleisten ⟨2026, 12, 25⟩ { musterEwr with voruebergehendUndGelegentlich := .offen } = some .offen ∧
    darfDienstleisten ⟨2026, 12, 25⟩ { musterEwr with wer := .andere } = some .nein ∧
    darfDienstleisten ⟨2018, 5, 24⟩ musterEwr = none := by decide

theorem gleichgestellte_und_gesellschaften :
    beguenstigt (.gleichgestellt .blaueKarteEu) = .ja ∧ beguenstigt (.gleichgestellt .asylOderSubsidiaer) = .ja ∧
    beguenstigt (.ewrGesellschaft false .nein) = .ja ∧ beguenstigt (.ewrGesellschaft true .ja) = .ja ∧
    beguenstigt (.ewrGesellschaft true .nein) = .nein ∧ beguenstigt (.ewrGesellschaft true .offen) = .offen ∧
    beguenstigt .andere = .nein := by decide

theorem neunzig_arbeitstage :
    darfDienstleisten ⟨2026, 12, 25⟩ ⟨.schweizerStaatsangehoeriger, true, .ja, 90⟩ = some .ja ∧
    darfDienstleisten ⟨2026, 12, 25⟩ ⟨.schweizerStaatsangehoeriger, true, .ja, 91⟩ = some .nein ∧
    darfDienstleisten ⟨2026, 12, 25⟩ ⟨.schweizerGesellschaft, true, .ja, 91⟩ = some .nein ∧
    darfDienstleisten ⟨2026, 12, 25⟩ ⟨.ewrStaatsangehoeriger, true, .ja, 200⟩ = some .ja ∧
    gleichgestelltFuerAnerkennung ⟨2026, 12, 25⟩ true = some (.gilt true) ∧
    gleichgestelltFuerAnerkennung ⟨2026, 12, 25⟩ false = some .nichtGeregelt := by decide

theorem ein_jahr_in_zehn :
    befaehigungsnachweisEntfaellt ⟨2026, 12, 25⟩ true 0 = some (.gilt true) ∧
    befaehigungsnachweisEntfaellt ⟨2026, 12, 25⟩ false 12 = some (.gilt true) ∧
    befaehigungsnachweisEntfaellt ⟨2026, 12, 25⟩ false 11 = some .nichtGeregelt := by decide

theorem verbot_und_strafe :
    verbot ⟨2026, 12, 25⟩ false false false = some .mussVerbieten ∧
    verbot ⟨2026, 12, 25⟩ true true false = some .mussVerbieten ∧
    verbot ⟨2026, 12, 25⟩ true false true = some .kannUntersagen ∧
    verbot ⟨2026, 12, 25⟩ true false false = some .keinesNachDieserStelle ∧
    strafbestimmung ⟨2026, 12, 25⟩ .gegenAbs1 = some .paragraph366Abs1Z1 ∧
    strafbestimmung ⟨2026, 12, 25⟩ .ausuebungsvorschrift = some .paragraphen367Und368 ∧
    strafbestimmung ⟨2026, 12, 25⟩ .trotzPruefungNichtBestanden = some .paragraph366Abs1Z1 := by decide

theorem fehlende_anzeige_kein_366 :
    strafbestimmung ⟨2026, 12, 25⟩ .anzeigeNachAbs4Fehlt = some .keineNachDiesenStellen := by decide

theorem anzeige_und_unterlagen :
    anzeigeNoetig ⟨2026, 12, 25⟩ true false = some true ∧
    anzeigeNoetig ⟨2026, 12, 25⟩ false true = some true ∧
    anzeigeNoetig ⟨2026, 12, 25⟩ false false = some false ∧
    jaehrlichZuErneuern ⟨2026, 12, 25⟩ true = some (.gilt true) ∧
    jaehrlichZuErneuern ⟨2026, 12, 25⟩ false = some .nichtGeregelt ∧
    unterlagen ⟨2026, 12, 25⟩ ⟨true, false, true, true, false⟩ = some [.staatsangehoerigkeit, .niederlassungsbescheinigung, .berufsqualifikation, .einJahrPraxis, .keineVorstrafen] ∧
    unterlagen ⟨2026, 12, 25⟩ ⟨true, true, false, false, false⟩ = some [.niederlassungsbescheinigung, .qualifikationDesVertreters] ∧
    unterlagen ⟨2026, 12, 25⟩ ⟨true, false, true, false, true⟩ = some [.staatsangehoerigkeit, .niederlassungsbescheinigung] ∧
    unterlagen ⟨2026, 12, 25⟩ ⟨false, false, true, true, false⟩ = some [] := by decide

theorem pruefung_nach_ziffer :
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨62, false, false, true, false⟩ = some true ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨5, true, false, true, false⟩ = some true ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨5, false, false, true, false⟩ = some false ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨5, false, false, false, false⟩ = some true ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨82, true, false, true, false⟩ = some true ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨80, false, false, true, false⟩ = some false ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨80, false, false, false, false⟩ = some true ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨53, false, true, true, false⟩ = some true ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨53, false, false, false, false⟩ = some false ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨1, false, false, false, false⟩ = some false ∧
    pruefpflichtig ⟨2026, 12, 25⟩ ⟨1, false, false, true, true⟩ = some true := by decide

/-- Vollständige Unterlagen am Montag, 1. März 2027: Schweigt das Ministerium, endet der zweite Monat am Samstag, 1. Mai. -/
theorem schweigen_zwei_monate :
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ .keine = some .nein ∧
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 5, 3⟩ .keine = some .offen ∧
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ .keine = some .ja ∧
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (.keineBeeintraechtigung ⟨2027, 3, 20⟩) = some .ja ∧
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 3, 19⟩ (.keineBeeintraechtigung ⟨2027, 3, 20⟩) = some .nein ∧
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (.eignungspruefungVerlangt false) = some .nein ∧
    darfBeginnen ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (.eignungspruefungVerlangt true) = some .ja := by decide +kernel

theorem behoerdenfristen_373a :
    behoerdeRechtzeitig .empfangsbestaetigung ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ = some .ja ∧
    behoerdeRechtzeitig .empfangsbestaetigung ⟨2027, 6, 1⟩ ⟨2027, 7, 2⟩ = some .nein ∧
    behoerdeRechtzeitig .entscheidungBeiVerzoegerung ⟨2027, 6, 1⟩ ⟨2027, 8, 2⟩ = some .offen ∧
    behoerdeRechtzeitig .entscheidungBeiVerzoegerung ⟨2027, 6, 1⟩ ⟨2027, 8, 3⟩ = some .nein ∧
    behoerdeRechtzeitig .entscheidungNachVollstaendigkeit ⟨2027, 6, 1⟩ ⟨2027, 7, 2⟩ = some .nein ∧
    behoerdeRechtzeitig .verzoegerungsinformation ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ = some .ja := by decide +kernel

theorem pruefungsbedingung :
    eignungspruefungNoetig ⟨2026, 12, 25⟩ .ja .nein = some .ja ∧
    eignungspruefungNoetig ⟨2026, 12, 25⟩ .ja .ja = some .nein ∧
    eignungspruefungNoetig ⟨2026, 12, 25⟩ .nein .nein = some .nein ∧
    eignungspruefungNoetig ⟨2026, 12, 25⟩ .offen .nein = some .offen ∧
    pruefungsPflichten ⟨2026, 12, 25⟩ true = some [.inhaltImBescheid, .erbringungImFolgemonat, .vorKommission, .ablegungBinnenEinesMonats, .paragraphen350bis352] ∧
    pruefungsPflichten ⟨2026, 12, 25⟩ false = some [] := by decide

theorem bezeichnung_und_informationen :
    berufsbezeichnung ⟨2026, 12, 25⟩ true true = some .desAufnahmestaates ∧
    berufsbezeichnung ⟨2026, 12, 25⟩ false true = some .desNiederlassungsstaates ∧
    berufsbezeichnung ⟨2026, 12, 25⟩ false false = some .ausbildungsnachweisInAmtsspracheDesNiederlassungsstaates ∧
    informationen ⟨2026, 12, 25⟩ true ⟨true, true, true⟩ = some [] ∧
    informationen ⟨2026, 12, 25⟩ false ⟨true, true, true⟩ = some [.registereintrag, .aufsichtsbehoerde, .berufskammern, .berufsbezeichnung, .ustId, .versicherungsschutz] ∧
    informationen ⟨2026, 12, 25⟩ false ⟨false, false, false⟩ = some [.berufskammern, .berufsbezeichnung, .versicherungsschutz] := by decide

/-- Alle Ziffern des § 94 bis 100, ausführend und ohne erfüllte Anerkennungsvoraussetzungen: geprüft werden genau die der lit a und b. -/
theorem gepruefte_ziffern :
    (List.range 101).filter (fun z => pruefpflichtig ⟨2026, 12, 25⟩ ⟨z, false, false, false, false⟩ == some true) =
      [2, 4, 5, 6, 10, 14, 16, 18, 23, 25, 28, 30, 32, 33, 34, 41, 42, 43, 46, 48, 55, 58, 62, 65, 66, 69, 80, 81, 82] ∧
    (List.range 101).filter (fun z => pruefpflichtig ⟨2026, 12, 25⟩ ⟨z, false, false, true, false⟩ == some true) =
      [2, 4, 14, 23, 32, 33, 34, 41, 46, 48, 55, 62, 69, 81] := by decide +kernel

/-- Jede Antwort beginnt mit der gelesenen Fassung: am Vortag keine, am Stichtag eine. -/
theorem fassungsgrenzen_373a :
    (darfDienstleisten ⟨2018, 5, 24⟩ musterEwr).isNone = true ∧
    (darfDienstleisten ⟨2018, 5, 25⟩ musterEwr).isSome = true ∧
    (befaehigungsnachweisEntfaellt ⟨2018, 5, 24⟩ true 0).isNone = true ∧
    (befaehigungsnachweisEntfaellt ⟨2018, 5, 25⟩ true 0).isSome = true ∧
    (verbot ⟨2018, 5, 24⟩ true false false).isNone = true ∧
    (verbot ⟨2018, 5, 25⟩ true false false).isSome = true ∧
    (strafbestimmung ⟨2018, 5, 24⟩ .gegenAbs1).isNone = true ∧
    (strafbestimmung ⟨2018, 5, 25⟩ .gegenAbs1).isSome = true ∧
    (anzeigeNoetig ⟨2018, 5, 24⟩ true true).isNone = true ∧
    (anzeigeNoetig ⟨2018, 5, 25⟩ true true).isSome = true ∧
    (jaehrlichZuErneuern ⟨2018, 5, 24⟩ true).isNone = true ∧
    (jaehrlichZuErneuern ⟨2018, 5, 25⟩ true).isSome = true ∧
    (unterlagen ⟨2018, 5, 24⟩ ⟨false, false, false, false, false⟩).isNone = true ∧
    (unterlagen ⟨2018, 5, 25⟩ ⟨false, false, false, false, false⟩).isSome = true ∧
    (pruefpflichtig ⟨2018, 5, 24⟩ ⟨1, false, false, false, false⟩).isNone = true ∧
    (pruefpflichtig ⟨2018, 5, 25⟩ ⟨1, false, false, false, false⟩).isSome = true ∧
    (darfBeginnen ⟨2018, 5, 24⟩ ⟨2018, 5, 24⟩ .keine).isNone = true ∧
    (darfBeginnen ⟨2018, 5, 25⟩ ⟨2018, 5, 25⟩ .keine).isSome = true ∧
    (behoerdeRechtzeitig .empfangsbestaetigung ⟨2018, 5, 24⟩ ⟨2018, 5, 24⟩).isNone = true ∧
    (behoerdeRechtzeitig .empfangsbestaetigung ⟨2018, 5, 25⟩ ⟨2018, 5, 25⟩).isSome = true ∧
    (eignungspruefungNoetig ⟨2018, 5, 24⟩ .ja .nein).isNone = true ∧
    (eignungspruefungNoetig ⟨2018, 5, 25⟩ .ja .nein).isSome = true ∧
    (pruefungsPflichten ⟨2018, 5, 24⟩ true).isNone = true ∧
    (pruefungsPflichten ⟨2018, 5, 25⟩ true).isSome = true ∧
    (berufsbezeichnung ⟨2018, 5, 24⟩ true true).isNone = true ∧
    (berufsbezeichnung ⟨2018, 5, 25⟩ true true).isSome = true ∧
    (informationen ⟨2018, 5, 24⟩ true ⟨true, true, true⟩).isNone = true ∧
    (informationen ⟨2018, 5, 25⟩ true ⟨true, true, true⟩).isSome = true ∧
    (gleichgestelltFuerAnerkennung ⟨2016, 1, 17⟩ true).isNone = true ∧
    (gleichgestelltFuerAnerkennung ⟨2016, 1, 18⟩ true).isSome = true := by decide +kernel

end AustrianLawLean.GewO.Dienstleistung373a
