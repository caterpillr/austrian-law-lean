import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MaklerG.Provision

/-!
# Versicherungsmakler (§§ 26 bis 32 MaklerG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, Maklergesetz (Gesetzesnummer `10003415`): § 26 (`NOR40058539`), § 27 (`NOR40212703`), § 28 (`NOR40212704`), § 29 (`NOR12038541`), § 30 (`NOR12038542`), § 31 (`NOR12038543`), § 31a (`NOR40120152`), § 32 (`NOR12038544`).
Vorfassungen, am RIS gelesen am 22. Dezember 2026: § 26 bis 14. 1. 2005 (`NOR12038538`, ohne Abs 2 Satz 2), § 27 bis 14. 1. 2005 (`NOR12038539`) und bis 28. 12. 2018 (`NOR40058540`), § 28 bis 14. 1. 2005 (`NOR12038540`), bis 30. 6. 2012 (`NOR40058541`) und bis 28. 12. 2018 (`NOR40138362`), § 31a bis 2010 (`NOR40058542`).

Zitate:
* **§ 26 MaklerG** (`NOR40058539`):
  * § 26 Abs 1 Satz 1: „Versicherungsmakler ist, wer als Handelsmakler Versicherungsverträge vermittelt.“
  * § 26 Abs 1 Satz 2: „Eine bloße Rahmenprovisionsvereinbarung mit einem Versicherer ändert nichts an der Eigenschaft als Versicherungsmakler, ebensowenig eine ständige Betrauung durch den Versicherungskunden.“
  * § 26 Abs 2 Satz 1: „Die für Versicherungsmakler geltenden Bestimmungen dieses Bundesgesetzes sind auch auf den anzuwenden, der eine entgeltliche Vermittlungstätigkeit bloß gelegentlich ausübt.“
  * § 26 Abs 2 Satz 2: „Weiters sind sie anzuwenden, solange ein Versicherungsvermittler den Versicherungskunden nicht darüber informiert hat, dass er nicht als Versicherungsmakler tätig ist.“
  * § 26 Abs 3: „Soweit die §§ 43 ff. des Versicherungsvertragsgesetzes 1958, BGBl. Nr. 2/1959, anzuwenden sind, ist dieses Bundesgesetz auf die dort geregelten Fragen nicht anzuwenden.“
  * § 26 Abs 4: „Die Bestimmungen über Schlußnoten und Tagebücher sind auf den Versicherungsmakler nicht anzuwenden.“
* **§ 27 MaklerG** (`NOR40212703`):
  * § 27 Abs 1: „Der Versicherungsmakler hat trotz Tätigkeit für beide Parteien des Versicherungsvertrags überwiegend die Interessen des Versicherungskunden zu wahren.“
  * § 27 Abs 2: „Der Versicherungsmakler hat gegenüber dem Versicherungskunden die Pflicht, die in den Standesregeln zu dessen Schutz vorgesehene Information und Beratung samt Dokumentation zu erteilen und sich nach Kräften um die Geschäftsvermittlung zu bemühen.“
  * § 27 Abs 3 Satz 1: „Der Versicherungsmakler ist mangels abweichender Vereinbarung mit dem Versicherer nicht befugt, Erklärungen und Zahlungen des Versicherungskunden für den Versicherer rechtswirksam entgegenzunehmen.“
  * § 27 Abs 3 Satz 2: „§ 2 Abs. 2 bleibt unberührt.“
  * § 27 Abs 3 Satz 3: „Er hat kein Aufrechnungs- oder Zurückbehaltungsrecht an Zahlungen, die er für den Versicherungskunden oder für den Versicherer entgegennimmt.“
* **§ 28 MaklerG** (`NOR40212704`):
  * § 28 Satz 1: „Die Interessenwahrung gemäß § 3 Abs. 1 und Abs. 3 und gemäß § 27 Abs. 1 umfaßt die Aufklärung und Beratung des Versicherungskunden über den zu vermittelnden Versicherungsschutz sowie insbesondere auch folgende Pflichten des Versicherungsmaklers:“
  * § 28 Z 1: „Erstellung einer angemessenen Risikoanalyse und eines angemessenen Deckungskonzeptes sowie Erfüllung der in den Standesregeln zum Schutz des Versicherungskunden vorgesehenen Dokumentationspflicht;“
  * § 28 Z 2: „Beurteilung der Solvenz des Versicherers im Rahmen der zugänglichen fachlichen Informationen, soweit dies bei der Auswahl des Versicherers zur sorgfältigen Wahrung der Interessen des Versicherungskunden im Einzelfall notwendig ist;“
  * § 28 Z 3: „Vermittlung des nach den Umständen des Einzelfalls bestmöglichen Versicherungsschutzes, wobei sich die Interessenwahrung aus sachlich gerechtfertigten Gründen auf bestimmte örtliche Märkte oder bestimmte Versicherungsprodukte beschränken kann, sofern der Versicherungsmakler dies dem Versicherungskunden ausdrücklich bekanntgibt;“
  * § 28 Z 4: „Bekanntgabe der für den Versicherungskunden durchgeführten Rechtshandlungen sowie Aushändigung einer Durchschrift der Vertragserklärung des Versicherungskunden, sofern sie schriftlich erfolgte; Aushändigung des Versicherungsscheins (Polizze) sowie der dem Vertrag zugrundeliegenden Versicherungsbedingungen einschließlich der Bestimmungen über die Festsetzung der Prämie;“
  * § 28 Z 5: „Prüfung des Versicherungsscheins (Polizze);“
  * § 28 Z 6: „Unterstützung des Versicherungskunden bei der Abwicklung des Versicherungsverhältnisses vor und nach Eintritt des Versicherungsfalls, namentlich auch bei Wahrnehmung aller für den Versicherungskunden wesentlichen Fristen;“
  * § 28 Z 7: „laufende Überprüfung der bestehenden Versicherungsverträge sowie gegebenenfalls Unterbreitung geeigneter Vorschläge für eine Verbesserung des Versicherungsschutzes.“
* **§ 29 MaklerG** (`NOR12038541`):
  * § 29 Satz 1: „Im Verhältnis zum Versicherer hat der Versicherungsmakler vorwiegend jene Interessen zu wahren, die auch der Versicherungskunde selbst vor und nach Abschluß des Versicherungsvertrags dem Versicherer gegenüber zu beachten hat.“
  * § 29 Satz 2: „Im besonderen ist der Versicherungsmakler verpflichtet, den Versicherer bei der Vertragsanbahnung über ihm bekannte oder erkennbare besondere Risken zu informieren.“
* **§ 30 MaklerG** (`NOR12038542`):
  * § 30 Abs 1 Satz 1: „Wenn nicht ausdrücklich und schriftlich etwas Abweichendes vereinbart ist, steht dem Versicherungsmakler aus dem Maklervertrag mit dem Versicherungskunden keine Provision, sonstige Vergütung oder Aufwandsentschädigung zu.“
  * § 30 Abs 1 Satz 2: „Bei erfolgreicher Vermittlung gebührt ihm Provision aus dem mit dem Versicherer geschlossenen Maklervertrag nach Maßgabe des § 6, § 7 Abs. 2 und § 8 Abs. 1 und Abs. 3.“
  * § 30 Abs 2 Satz 1: „Der Anspruch auf Provision entsteht mit der Rechtswirksamkeit des vermittelten Geschäfts, wenn und soweit der Versicherungskunde die geschuldete Prämie bezahlt hat oder zahlen hätte müssen, hätte der Versicherer seine Verpflichtungen erfüllt.“
  * § 30 Abs 2 Satz 2: „Wenn der Versicherer gerechtfertigte Gründe für eine Beendigung des Versicherungsvertrags oder eine betragsmäßige Herabsetzung der Versicherungsprämie hat, entfällt bzw. vermindert sich der Provisionsanspruch.“
  * § 30 Abs 3: „Eine überwiegende Verdienstlichkeit im Sinn des § 6 Abs. 5 liegt bei dem Versicherungsmakler vor, der den vom Versicherungskunden unterfertigten Antrag an den Versicherer weitergeleitet hat.“
  * § 30 Abs 4: „Ist im Maklervertrag mit dem Versicherer bestimmt, daß dem Versicherungsmakler nach Beendigung des Vertragsverhältnisses für bereits erfolgreich vermittelte Versicherungsverträge weitere Abschlußprovisionen nicht mehr zustehen, so ist diese Vereinbarung insoweit unwirksam, als der Versicherer den Maklervertrag einseitig aufgelöst hat, ohne daß dafür wichtige, vom Versicherungsmakler verschuldete Gründe vorliegen.“
* **§ 31 MaklerG** (`NOR12038543`):
  * § 31 Satz 1: „Die Abrechnung der Provisionsansprüche durch den Versicherer hat längstens einen Monat nach der Entstehung des Provisionsanspruchs zu erfolgen.“
  * § 31 Satz 2: „Die Fälligkeit tritt an dem Tag ein, an dem die Abrechnung erfolgt oder spätestens zu erfolgen hat.“
* **§ 31a MaklerG** (`NOR40120152`):
  * § 31a Satz 1: „Vom Versicherungskunden für den Versicherer oder vom Versicherer für den Versicherungskunden bestimmte Geldbeträge sind stets über streng getrennte, bei einem Kreditinstitut geführte Kundenkonten (offene Treuhandkonten, Anderkonten) weiterzuleiten.“
  * § 31a Satz 2: „Für diese Konten gelten zugunsten der berechtigten Versicherungskunden das Widerspruchsrecht gemäß § 37 EO sowie das Aussonderungsrecht gemäß § 44 IO Vom Makler entgegengenommene Barbeträge sind unverzüglich auf diese Kundenkonten einzuzahlen.“
* **§ 32 MaklerG** (`NOR12038544`):
  * § 32: „Von § 4 Abs. 2, § 13, § 27 und § 28 erster Satz und Z 1 bis Z 3 kann nicht zum Nachteil des Versicherungskunden abgegangen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Welche Fassung von §§ 26 Abs 2, 27 Abs 2, 28 und 31a gilt, entscheidet `MaklerG.Uebergang` nach dem Tag der Handlung; ohne Vertragstag oder bei einem früher geschlossenen Vertrag bleibt das Ergebnis `offen`, wenn die Fassungen verschieden antworten.

Die Funktionen mit einem Ergebnis für den konkreten Fall fragen zuerst den Tag des Maklervertrags ab: vor dem 1. 7. 1996 oder ohne Tag `offen` (`bestimmungenAnwendbar`: davor `nein`). Der Begriff `istVersicherungsmakler` und die Teilbausteine `nachRegime`, `dokumentationspflicht` (nur über `pflicht27` und `geschuldet28`), `provisionAusPraemie` (bekommt den datierten Anspruch), `nachVersicherergruenden` und `ueberwiegenNach30` prüfen ihn nicht und gelten nur für Verträge ab dem 1. 7. 1996.

## Rechtsprechung

Abfragen am 22. Dezember 2026 (RIS Justiz): § 26 (5), § 28 (3), § 30 (3), §§ 27, 29, 31, 31a, 32 (je 0). VwGH: Ro 2025/15/0017 (§§ 1 und 26 Abs 1, Einkommensteuer), Rechtssätze gelesen. VfGH: keine.

* **OGH RS0114041** (`ECLI:AT:OGH0002:2000:RS0114041`): »Der Versicherungsmakler im Sinne der §§ 26 ff MaklerG ist zwar regelmäßig ein Doppelmakler (vgl § 27 MaklerG) wird aber trotzdem als Hilfsperson des Versicherungsnehmers dessen Sphäre zugerechnet und hat primär als "Bundesgenosse" des Versicherten dessen Interessen zu wahren.«
* **OGH RS0116570** (`ECLI:AT:OGH0002:2002:RS0116570`): »Der Maklervertrag zwischen Versicherungsmakler und Versicherer wird auf Grund der Rahmenprovisionsvereinbarung im Einzelfall geschlossen.«
* **OGH RS0118256** (`ECLI:AT:OGH0002:2003:RS0118256`): »Bloß gelegentlich Versicherungsverträge vermittelnde Personen sind keine Versicherungsmakler im Sinne des § 26 Abs 1 MaklerG auch wenn nach dieser Norm die Bestimmungen des MaklerG auf solche Gelegenheitsmakler anzuwenden sind.« Deshalb trennt das Modell ‚ist Versicherungsmakler‘ von ‚Bestimmungen anwendbar‘.
* **OGH RS0117490** (`ECLI:AT:OGH0002:2003:RS0117490`): »Ein gleichzeitiges Tätigwerden als Versicherungsmakler und Berater in Versicherungsangelegenheiten in derselben Sache ist verboten« (Gewerberecht, nicht modelliert)
* **OGH RS0124727** (`ECLI:AT:OGH0002:2009:RS0124727`): »Der zum Schutz des Versicherungsnehmers normierte Wahlgerichtsstand des § 48 VersVG gilt nach seinem eindeutigen Wortlaut sowohl für den Abschlussagenten als auch für den Vermittlungsagenten, aber nicht für den Versicherungsmakler.« (§ 48 VersVG)
* **OGH RS0118893** (`ECLI:AT:OGH0002:2004:RS0118893`): »Als Fachmann auf dem Gebiet des Versicherungswesens ist es Hauptaufgabe des Versicherungsmaklers, dem Klienten mit Hilfe seiner Kenntnisse und Erfahrung bestmöglichen, den jeweiligen Bedürfnissen und Notwendigkeiten entsprechenden Versicherungsschutz zu verschaffen.« Entspricht Z 3; die Erfüllung ist Wertung.
* **OGH RS0125794** (`ECLI:AT:OGH0002:2010:RS0125794`): »Eine Einschränkung der Möglichkeiten des Versicherungsnehmers, den Versicherungsvertrag zu stornieren, allein aus dem Vertrag zum Versicherungsmakler sieht das Gesetz nicht vor.«
* **OGH RS0117197** (`ECLI:AT:OGH0002:2002:RS0117197`): »Löst ein Versicherer einen Versicherungsvertrag vorzeitig auf, so entfällt der Provisionsanspruch des Versicherungsmaklers jedenfalls auch dann, wenn der dafür ausschlaggebende wichtige Grund aus der Sphäre des Maklers stammt.« Passt zu § 30 Abs 2 Satz 2.
* **OGH RS0116571** (`ECLI:AT:OGH0002:2002:RS0116571`): »Für Berechtigung und Höhe der Provision ist auch der Inhalt der Courtagevereinbarung in Bezug auf die im Einzelfall gesetzten Maßnahmen ausschlagebend.« Vertragsinhalt, nicht modelliert.
* **VwGH Ro 2025/15/0017** (`ECLI:AT:VWGH:2026:RO2025150017.J02`): »Nach § 26 Abs. 1 MaklerG ändert daran auch eine bloße Rahmenprovisionsvereinbarung mit einem Versicherer oder eine ständige Betrauung durch einen Versicherungskunden nichts« Bestätigt Abs 1 Satz 2 (`rahmenvereinbarung_unerheblich`). J01, J03 bis J05 betreffen die Einkommensteuer und die GewO.
* **Gelesen, nicht modelliert:** RS0118895, RS0118896 (Erklärungen des Maklers).

## Spannungen

**Wortlautfragen** (nicht als Spannung geführt):
* § 28 Z 2 bezieht die Solvenzprüfung auf ‚soweit dies … notwendig ist‘; die frühere Fassung (bis 30. 6. 2012) kannte diese Einschränkung nicht. Welche Fassung für einen älteren Vertrag mit späterer Handlung gilt, sagt § 41 Abs 2 nicht.
* § 30 Abs 2 spricht von ‚wenn und soweit der Versicherungskunde die geschuldete Prämie bezahlt hat oder zahlen hätte müssen‘; das Modell rechnet den Anteil aus gezahlter und geschuldeter Prämie, nur wenn er aufgeht.
* § 31 Satz 1 sagt ‚längstens einen Monat‘; das Modell verschiebt ein Ende an einem freien Tag auf den nächsten Werktag (Annahme).

## Befunde

* **Ohne ausdrückliche und schriftliche Vereinbarung schuldet der Kunde nichts (`kunde_schuldet_nichts`).**
* **Die Solvenzprüfung ist vor dem 1. 7. 2012 unbedingt, seither nur soweit notwendig (`solvenz_grenze_2012`).**
* **Aufklärung und Beratung verlangt § 28 Satz 1 in allen Fassungen, die Dokumentation der Standesregeln (vorher der GewO) verlangt das Gesetz erst ab 15. 1. 2005 ausdrücklich; davor sagt der Wortlaut zur Dokumentation nichts (`offen`, `pflichten27_grenzen`).**

**Annahmen:** (1) Eine Handlung vor dem Stichtag richtet sich nach der alten Fassung. (2) ‚Ein Monat‘ (§ 31) wird mit dem gleichnamigen Tag des Folgemonats gerechnet und bei freiem Tag auf den Werktag verschoben. (3) Beträge in Cent.

## Nicht modelliert

* @nicht-modelliert p29/t1/satz1: Verweis auf die Interessen, die der Versicherungskunde selbst zu beachten hat; ohne eigene Rechenregel.
* @nicht-modelliert p26/abs4: über `MaklerG.Handelsmakler.schlussnoteUndTagebuchAnwendbar` gerechnet (dort Versicherungsmakler als Ausschluss).
* Standesregeln der Versicherungsmakler und die GewO-Informationspflichten (nicht gelesen).

Keine Rechtsauskunft. Siehe README.

## Mutation

Stand 22. Dezember 2026, die bei der Review-Behebung geänderten Definitionen: 55 gültige Mutanten, 49 getötet; die 6 Überlebenden sind gleichwertig.
-/

-- Modultabelle: §§ 26–32 MaklerG, OGH RS0114041, RS0118256, RS0117197, VwGH Ro 2025/15/0017 | `rahmenvereinbarung_unerheblich`, `solvenz_grenze_2012`, `pflichten27_grenzen`, `kunde_schuldet_nichts`, `abrechnung_faellig_grenzfaelle`

namespace AustrianLawLean.MaklerG.Versicherungsmakler

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MaklerG.Allgemein (ausTatsache)
open AustrianLawLean.MaklerG.Uebergang (Regime regime2005 regime2012 regime2018)

/-- Ergebnis aus beiden Fassungen: stimmen alte und neue überein, so gilt es, sonst bei offenem Regime `offen`. -/
def nachRegime (r : Regime) (alt neu : Wertung) : Wertung :=
  match r with
  | .alt => alt
  | .neu => neu
  | .offen => if alt = neu then alt else .offen

/-- @key p26/abs1/satz1, p26/abs1/satz2

    § 26 Abs 1: Versicherungsmakler ist, wer als Handelsmakler Versicherungsverträge vermittelt; eine Rahmenprovisionsvereinbarung mit einem Versicherer oder die ständige Betrauung durch den Kunden ändern nichts. -/
def istVersicherungsmakler (handelsmakler : Wertung) (vermitteltVersicherungen : Option Bool) (_rahmenprovisionOderStaendigBetraut : Option Bool) : Wertung :=
  und handelsmakler (ausTatsache vermitteltVersicherungen)

/-- @key p26/abs2/satz1, p26/abs2/satz2, p26/abs3

    § 26 Abs 2 und 3: Gelten die Bestimmungen für Versicherungsmakler auf eine Frage? Auch bei bloß gelegentlicher Vermittlung; ab 15. 1. 2005 auch, solange der Vermittler nicht informiert hat, dass er nicht als Versicherungsmakler tätig ist. Soweit §§ 43 ff VersVG anzuwenden sind, gilt das Maklergesetz auf die dort geregelten Fragen nicht; `frageDortGeregelt` sagt, ob die Frage dort geregelt ist (Abs 3 nimmt nur diese aus). Vor dem 1. 7. 1996 geschlossene Verträge: `nein` (Art 3 Abs 2). -/
def bestimmungenAnwendbar (vertrag handlung : Option Datum) (versicherungsmakler : Wertung) (gelegentlichEntgeltlich : Option Bool)
    (vermittler : Option Bool) (nichtInformiert : Option Bool) (versvg43Anwendbar frageDortGeregelt : Wertung) : Wertung :=
  let grund := oder versicherungsmakler (ausTatsache gelegentlichEntgeltlich)
  let neu := oder grund (und (ausTatsache vermittler) (ausTatsache nichtInformiert))
  und (Uebergang.stammgesetzAnwendbar vertrag)
    (und (nachRegime (regime2005 vertrag handlung) grund neu) (nicht (und versvg43Anwendbar frageDortGeregelt)))

/-- @key p27/abs1

    § 27 Abs 1: Der Versicherungsmakler verletzt die Interessenwahrung, wenn er die Kundeninteressen nicht überwiegend wahrt. -/
def interessenDesKundenVerletzt (vertrag : Option Datum) (kundeUeberwiegendGewahrt : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (nicht kundeUeberwiegendGewahrt)

/-- Die Pflichten des § 27 Abs 2. -/
inductive Pflicht27 where
  | bemuehen
  | information
  | beratung
  | dokumentation
  deriving DecidableEq, Repr

/-- Die Dokumentationspflicht (§ 27 Abs 2 und § 28 Z 1 kommen auf dieselbe Antwort): seit 15. 1. 2005 ausdrücklich geschuldet; davor sagt der Wortlaut dazu nichts (`offen`). -/
def dokumentationspflicht (vertrag handlung : Option Datum) : Wertung :=
  Uebergang.nurAbStamm vertrag (nachRegime (regime2005 vertrag handlung) .offen .ja)

/-- @key p27/abs2

    § 27 Abs 2 mit § 28 Satz 1: Schuldet der Versicherungsmakler diese Pflicht? Das Bemühen nach allen Fassungen. Information und Beratung in allen Fassungen: § 28 Satz 1 verlangt seit der Stammfassung die ‚Aufklärung und Beratung‘ des Versicherungskunden über den Versicherungsschutz; die Fassungen des § 27 Abs 2 (2005: GewO, seit 29. 12. 2018: Standesregeln, § 41 Abs 4) ändern nur ihren Inhalt. Die Dokumentation wie in § 28 Z 1 (`dokumentationspflicht`). -/
def pflicht27 (vertrag handlung : Option Datum) : Pflicht27 → Wertung
  | .bemuehen => Uebergang.nurAbStamm vertrag (Allgemein.bemuehenPflicht (some false) (some true) (some false))
  | .information | .beratung => Uebergang.nurAbStamm vertrag .ja
  | .dokumentation => dokumentationspflicht vertrag handlung

/-- @key p27/abs3/satz1, p27/abs3/satz2

    § 27 Abs 3: Darf der Versicherungsmakler Erklärungen und Zahlungen des Kunden für den Versicherer entgegennehmen? Ohne abweichende Vereinbarung mit dem Versicherer nein. § 2 Abs 2 bleibt unberührt (`Allgemein.erklaerungAnMaklerMoeglich`). -/
def befugtFuerVersicherer (vertrag : Option Datum) (abweichendeVereinbarung : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (match abweichendeVereinbarung with
    | some false => .nein
    | _ => .offen)

/-- @key p27/abs3/satz3

    § 27 Abs 3 Satz 3: Darf der Makler gegen Zahlungen für Kunden oder Versicherer aufrechnen oder sie zurückbehalten? Nein. -/
def aufrechnenOderZurueckbehalten (vertrag : Option Datum) (zahlungFuerKundeOderVersicherer : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (match zahlungFuerKundeOderVersicherer with
    | some true => .nein
    | _ => .offen)

/-- Die Pflichten des § 28. -/
inductive Pflicht28 where
  /-- Z 1: Risikoanalyse und Deckungskonzept. -/
  | risikoanalyse
  /-- Z 1: Dokumentationspflicht (ab 2005). -/
  | dokumentation
  /-- Z 2: Solvenzprüfung. -/
  | solvenz
  /-- Z 3: bestmöglicher Versicherungsschutz. -/
  | bestmoeglicherSchutz
  /-- Z 4: Bekanntgabe der Rechtshandlungen, Aushändigung von Polizze und Bedingungen. -/
  | aushaendigung
  /-- Z 4: Durchschrift der Vertragserklärung (nur wenn schriftlich). -/
  | durchschrift
  /-- Z 5: Prüfung des Versicherungsscheins. -/
  | polizzenpruefung
  /-- Z 6: Unterstützung bei der Abwicklung. -/
  | unterstuetzung
  /-- Z 7: laufende Überprüfung. -/
  | laufendeUeberpruefung
  deriving DecidableEq, Repr

/-- @key p28/t1/satz1, p28/z1, p28/z2, p28/z4, p28/z5, p28/z6, p28/z7

    § 28: Ist die Pflicht geschuldet? `solvenzNotwendig` betrifft Z 2 seit dem 1. 7. 2012, `schriftlicheErklaerung` die Durchschrift. -/
def geschuldet28 (vertrag handlung : Option Datum) (p : Pflicht28) (solvenzNotwendig : Wertung) (schriftlicheErklaerung : Option Bool) : Wertung :=
  match p with
  | .dokumentation => dokumentationspflicht vertrag handlung
  | .solvenz => Uebergang.nurAbStamm vertrag (nachRegime (regime2012 vertrag handlung) .ja solvenzNotwendig)
  | .durchschrift => Uebergang.nurAbStamm vertrag (ausTatsache schriftlicheErklaerung)
  | .risikoanalyse | .bestmoeglicherSchutz | .aushaendigung | .polizzenpruefung | .unterstuetzung | .laufendeUeberpruefung => Uebergang.nurAbStamm vertrag .ja

/-- @key p28/z3

    § 28 Z 3: Darf sich die Interessenwahrung auf bestimmte örtliche Märkte oder Produkte beschränken? Aus sachlich gerechtfertigten Gründen, wenn es dem Kunden ausdrücklich bekanntgegeben wurde. -/
def beschraenkungZulaessig (vertrag : Option Datum) (sachlichGerechtfertigt : Wertung) (ausdruecklichBekanntgegeben : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (und sachlichGerechtfertigt (ausTatsache ausdruecklichBekanntgegeben))

/-- @key p29/t1/satz2

    § 29 Satz 2: Muss der Versicherungsmakler den Versicherer über ein Risiko informieren? Wenn es ein besonderes ist und ihm bekannt oder erkennbar. -/
def risikoAnzuzeigen (vertrag : Option Datum) (besonderes : Wertung) (bekannt : Option Bool) (erkennbar : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (und besonderes (oder (ausTatsache bekannt) erkennbar))

/-! ## Provision (§§ 30, 31) -/

/-- @key p30/abs1/satz1

    § 30 Abs 1 Satz 1: Steht dem Makler aus dem Vertrag mit dem Kunden eine Provision, Vergütung oder Aufwandsentschädigung zu? Nur bei ausdrücklicher und schriftlicher Vereinbarung; dann folgt sie aus der Vereinbarung (offen). -/
def kundeSchuldet (vertrag : Option Datum) (ausdruecklichVereinbart : Wertung) (schriftlich : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (match und ausdruecklichVereinbart (ausTatsache schriftlich) with
    | .nein => .nein
    | _ => .offen)

/-- @key p30/abs1/satz2, p30/abs2/satz1

    § 30 Abs 1 Satz 2 und Abs 2 Satz 1: Provision aus dem Vertrag mit dem Versicherer, nach Maßgabe von § 6 (Anspruch dem Grunde nach) und § 7 Abs 2: entsteht mit Rechtswirksamkeit, soweit der Kunde die geschuldete Prämie bezahlt hat oder hätte zahlen müssen. Betrag in Cent; `none`, wenn offen oder der Anteil nicht aufgeht. -/
def provisionAusPraemie (anspruch : Provision.Anspruch) (provision geschuldetePraemie bezahltOderZuZahlen : Nat) : Option Nat :=
  match anspruch with
  | .bestehtNicht _ => some 0
  | .besteht =>
    if geschuldetePraemie = 0 then none
    else
      let anteil := min bezahltOderZuZahlen geschuldetePraemie
      if provision * anteil % geschuldetePraemie = 0 then some (provision * anteil / geschuldetePraemie) else none
  | _ => none

/-- @key p30/abs2/satz2

    § 30 Abs 2 Satz 2: Bei gerechtfertigten Gründen des Versicherers für eine Beendigung entfällt die Provision, für eine Herabsetzung der Prämie vermindert sie sich (auf den verbleibenden Betrag). -/
def nachVersicherergruenden (provision : Nat) (beendigungGerechtfertigt herabsetzungGerechtfertigt : Option Bool) (verbleibendeProvision : Nat) : Option Nat :=
  match beendigungGerechtfertigt, herabsetzungGerechtfertigt with
  | some true, _ => some 0
  | some false, some true => some (min verbleibendeProvision provision)
  | some false, some false => some provision
  | _, _ => none

/-- @key p30/abs3

    § 30 Abs 3: Überwiegend verdienstlich im Sinn des § 6 Abs 5 ist, wer den vom Kunden unterfertigten Antrag an den Versicherer weitergeleitet hat: die Nummer des einzigen Weiterleitenden, sonst nicht feststellbar. -/
def ueberwiegenNach30 (weitergeleitet : List Bool) : Provision.Ueberwiegen :=
  match (List.range weitergeleitet.length).filter (fun i => weitergeleitet.getD i false) with
  | [i] => .eindeutig i
  | _ => .nichtFeststellbar []

/-- @key p30/abs4

    § 30 Abs 4: Ist die Klausel unwirksam, nach der nach Beendigung keine weiteren Abschlussprovisionen mehr zustehen? Soweit der Versicherer einseitig aufgelöst hat, ohne wichtige, vom Makler verschuldete Gründe. -/
def abschlussprovisionKlauselUnwirksam (vertrag : Option Datum) (einseitigVomVersichererAufgeloest : Option Bool) (wichtigeVerschuldeteGruende : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (und (ausTatsache einseitigVomVersichererAufgeloest) (nicht wichtigeVerschuldeteGruende))

/-- @key p31/t1/satz1

    § 31 Satz 1: Spätestes Datum der Abrechnung: ein Monat nach der Entstehung; freie Tage nach dem Zivilrecht. `ja`, wenn am Tag `abgerechnet` noch rechtzeitig. -/
def abrechnungRechtzeitig (vertrag : Option Datum) (entstanden abgerechnet : Datum) : Wertung :=
  Uebergang.nurAbStamm vertrag ((Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) (Datum.plusMonate entstanden 1).toTag).rechtzeitig abgerechnet.toTag)

/-- @key p31/t1/satz2

    § 31 Satz 2: Ist der Anspruch am Tag `tag` fällig? Am Tag der Abrechnung oder des spätesten Zeitpunkts, je nachdem, was früher ist (bei offenem Ende durch Karfreitag nur, wenn beide Grenzen dasselbe sagen). -/
def faellig (vertrag : Option Datum) (entstanden : Datum) (abgerechnet : Option Datum) (tag : Datum) : Wertung :=
  let spaetestens := Fristende.Regel.zivilrecht.ende (Fristende.argKalender .offen) (Datum.plusMonate entstanden 1).toTag
  Uebergang.nurAbStamm vertrag (oder (match abgerechnet with
      | none => .nein
      | some a => ofBool (Datum.le a tag))
    (if spaetestens.spaet ≤ tag.toTag then .ja else if tag.toTag < spaetestens.frueh then .nein else .offen))

/-! ## Kundengelder und zwingendes Recht (§§ 31a, 32) -/

/-- @key p31a/t1/satz1, p31a/t1/satz2

    § 31a: Stehen dem berechtigten Kunden Widerspruchsrecht (§ 37 EO) und Aussonderungsrecht (§ 44 IO) an den Geldern zu? Auf Kundenkonten (Treuhand, Anderkonten), ab 15. 1. 2005; sonst offen. -/
def widerspruchUndAussonderung (vertrag handlung : Option Datum) (ueberGetrenntesKundenkonto : Option Bool) : Wertung :=
  Uebergang.nurAbStamm vertrag (nachRegime (regime2005 vertrag handlung) .offen (Allgemein.nurWennFeststeht (ausTatsache ueberGetrenntesKundenkonto)))

/-- Bestimmungen, von denen beim Versicherungsmakler nicht zum Nachteil des Kunden abgegangen werden darf. -/
inductive Vorschrift32 where
  | paragraph4Abs2
  | paragraph13
  | paragraph27
  /-- § 28 erster Satz und Z 1 bis 3. -/
  | paragraph28Satz1BisZ3
  /-- § 28 Z 4 bis 7. -/
  | paragraph28Z4BisZ7
  | andere
  deriving DecidableEq, Repr

/-- @key p32/t1

    § 32: nachteilige Abweichung von den genannten Bestimmungen ist unwirksam. -/
def abweichung32 (vertrag : Option Datum) (v : Vorschrift32) (nachteil : Wertung) : Wertung :=
  Uebergang.nurAbStamm vertrag (Allgemein.abweichungWirksam (match v with
    | .paragraph4Abs2 | .paragraph13 | .paragraph27 | .paragraph28Satz1BisZ3 => true
    | .paragraph28Z4BisZ7 | .andere => false) nachteil)

/-! ## Sätze -/

/-- § 26 Abs 1 Satz 2: Rahmenprovisionsvereinbarung und ständige Betrauung sind unerheblich. -/
theorem rahmenvereinbarung_unerheblich (h : Wertung) (v : Option Bool) :
    istVersicherungsmakler h v (some true) = istVersicherungsmakler h v (some false) := rfl

/-- § 26 Abs 1 bis 3. -/
theorem anwendbar_grenzfaelle :
    istVersicherungsmakler .ja (some true) none = .ja ∧ istVersicherungsmakler .ja (some false) none = .nein ∧
    bestimmungenAnwendbar (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) .nein (some true) (some false) (some false) .nein .nein = .ja ∧
    bestimmungenAnwendbar (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) .nein (some false) (some true) (some true) .nein .nein = .ja ∧
    bestimmungenAnwendbar (some ⟨2003, 3, 2⟩) (some ⟨2004, 4, 1⟩) .nein (some false) (some true) (some true) .nein .nein = .nein ∧
    bestimmungenAnwendbar (some ⟨2003, 3, 2⟩) (some ⟨2026, 4, 1⟩) .nein (some false) (some true) (some true) .nein .nein = .offen ∧
    bestimmungenAnwendbar (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) .ja (some false) (some false) (some false) .ja .ja = .nein ∧
    bestimmungenAnwendbar (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) .ja (some false) (some false) (some false) .ja .nein = .ja ∧
    bestimmungenAnwendbar (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) .ja (some false) (some false) (some false) .ja .offen = .offen ∧
    bestimmungenAnwendbar (some ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) .nein (some false) (some true) (some false) .nein .nein = .nein ∧
    bestimmungenAnwendbar (some ⟨1996, 6, 30⟩) (some ⟨2026, 4, 1⟩) .ja (some false) (some false) (some false) .nein .nein = .nein ∧
    bestimmungenAnwendbar none (some ⟨2026, 4, 1⟩) .ja (some false) (some false) (some false) .nein .nein = .offen := by
  decide

/-- § 27 Abs 2 mit § 28 Satz 1: Information und Beratung in allen Fassungen, die Dokumentation erst ab 15. 1. 2005; ohne Vertragstag oder vor dem 1. 7. 1996 nichts. -/
theorem pflichten27_grenzen :
    pflicht27 (some ⟨1996, 7, 1⟩) (some ⟨1996, 7, 1⟩) .information = .ja ∧ pflicht27 (some ⟨1996, 7, 1⟩) (some ⟨1996, 7, 1⟩) .beratung = .ja ∧
    pflicht27 (some ⟨1996, 6, 30⟩) (some ⟨2026, 1, 1⟩) .beratung = .offen ∧ pflicht27 (some ⟨1996, 6, 30⟩) (some ⟨2026, 1, 1⟩) .bemuehen = .offen ∧
    pflicht27 none none .information = .offen ∧ pflicht27 (some ⟨2018, 12, 28⟩) (some ⟨2018, 12, 28⟩) .beratung = .ja ∧
    pflicht27 (some ⟨2018, 12, 28⟩) (some ⟨2018, 12, 28⟩) .bemuehen = .ja ∧
    pflicht27 (some ⟨2005, 1, 14⟩) (some ⟨2005, 1, 14⟩) .dokumentation = .offen ∧
    pflicht27 (some ⟨2005, 1, 15⟩) (some ⟨2005, 1, 15⟩) .dokumentation = .ja ∧
    pflicht27 (some ⟨2003, 1, 1⟩) (some ⟨2026, 1, 1⟩) .dokumentation = .offen := by
  decide

/-- § 27 Abs 2 und § 28 Z 1 antworten zur Dokumentation immer gleich. -/
theorem dokumentation27_wie_28 (vertrag handlung : Option Datum) (s : Wertung) (e : Option Bool) :
    pflicht27 vertrag handlung .dokumentation = geschuldet28 vertrag handlung .dokumentation s e := rfl

/-- § 28 Z 2: unbedingt bis 30. 6. 2012, seither soweit notwendig; bei offener Fassung nur, wenn beide übereinstimmen. -/
theorem solvenz_grenze_2012 :
    geschuldet28 (some ⟨2012, 6, 30⟩) (some ⟨2012, 6, 30⟩) .solvenz .nein none = .ja ∧
    geschuldet28 (some ⟨2012, 7, 1⟩) (some ⟨2012, 7, 1⟩) .solvenz .nein none = .nein ∧
    geschuldet28 (some ⟨2012, 7, 1⟩) (some ⟨2012, 7, 1⟩) .solvenz .ja none = .ja ∧
    geschuldet28 (some ⟨2010, 1, 1⟩) (some ⟨2026, 1, 1⟩) .solvenz .nein none = .offen ∧
    geschuldet28 (some ⟨2010, 1, 1⟩) (some ⟨2026, 1, 1⟩) .solvenz .ja none = .ja := by
  decide

/-- § 28: die übrigen Pflichten, die Dokumentation ab 2005 und die Durchschrift nur bei schriftlicher Erklärung. -/
theorem pflichten28_grenzfaelle :
    geschuldet28 (some ⟨2026, 3, 2⟩) none .risikoanalyse .offen none = .ja ∧ geschuldet28 (some ⟨2026, 3, 2⟩) none .bestmoeglicherSchutz .offen none = .ja ∧
    geschuldet28 (some ⟨2026, 3, 2⟩) none .aushaendigung .offen none = .ja ∧ geschuldet28 (some ⟨2026, 3, 2⟩) none .polizzenpruefung .offen none = .ja ∧
    geschuldet28 (some ⟨2026, 3, 2⟩) none .unterstuetzung .offen none = .ja ∧ geschuldet28 (some ⟨2026, 3, 2⟩) none .laufendeUeberpruefung .offen none = .ja ∧
    geschuldet28 (some ⟨2026, 3, 2⟩) none .durchschrift .offen (some true) = .ja ∧ geschuldet28 (some ⟨2026, 3, 2⟩) none .durchschrift .offen (some false) = .nein ∧
    geschuldet28 (some ⟨2005, 1, 14⟩) (some ⟨2005, 1, 14⟩) .dokumentation .offen none = .offen ∧
    geschuldet28 (some ⟨2005, 1, 15⟩) (some ⟨2005, 1, 15⟩) .dokumentation .offen none = .ja ∧
    geschuldet28 (some ⟨1996, 6, 30⟩) none .risikoanalyse .offen none = .offen ∧ geschuldet28 none none .laufendeUeberpruefung .offen none = .offen ∧
    geschuldet28 (some ⟨1996, 6, 30⟩) (some ⟨2026, 1, 1⟩) .solvenz .ja none = .offen ∧ geschuldet28 (some ⟨1996, 6, 30⟩) none .durchschrift .offen (some true) = .offen := by
  decide

/-- § 27 Abs 1 und 3, § 29 Satz 2 und § 28 Z 3. -/
theorem befugnis_grenzfaelle :
    interessenDesKundenVerletzt (some ⟨2026, 3, 2⟩) .ja = .nein ∧ interessenDesKundenVerletzt (some ⟨2026, 3, 2⟩) .nein = .ja ∧
    befugtFuerVersicherer (some ⟨2026, 3, 2⟩) (some false) = .nein ∧ befugtFuerVersicherer (some ⟨2026, 3, 2⟩) (some true) = .offen ∧
    aufrechnenOderZurueckbehalten (some ⟨2026, 3, 2⟩) (some true) = .nein ∧ aufrechnenOderZurueckbehalten (some ⟨2026, 3, 2⟩) (some false) = .offen ∧
    beschraenkungZulaessig (some ⟨2026, 3, 2⟩) .ja (some true) = .ja ∧ beschraenkungZulaessig (some ⟨2026, 3, 2⟩) .ja (some false) = .nein ∧ beschraenkungZulaessig (some ⟨2026, 3, 2⟩) .nein (some true) = .nein ∧
    risikoAnzuzeigen (some ⟨2026, 3, 2⟩) .ja (some true) .nein = .ja ∧ risikoAnzuzeigen (some ⟨2026, 3, 2⟩) .ja (some false) .nein = .nein ∧ risikoAnzuzeigen (some ⟨2026, 3, 2⟩) .ja (some false) .ja = .ja ∧
    risikoAnzuzeigen (some ⟨2026, 3, 2⟩) .nein (some true) .ja = .nein := by
  decide

/-- § 30 Abs 1 Satz 1: Ohne beides schuldet der Kunde nichts. -/
theorem kunde_schuldet_nichts :
    kundeSchuldet (some ⟨2026, 3, 2⟩) .nein (some true) = .nein ∧ kundeSchuldet (some ⟨2026, 3, 2⟩) .ja (some false) = .nein ∧ kundeSchuldet (some ⟨2026, 3, 2⟩) .ja (some true) = .offen ∧
    kundeSchuldet (some ⟨2026, 3, 2⟩) .offen (some true) = .offen := by
  decide

/-- § 30 Abs 1 bis 4. -/
theorem versicherer_provision_grenzfaelle :
    provisionAusPraemie .besteht 1000 200 200 = some 1000 ∧ provisionAusPraemie .besteht 1000 200 100 = some 500 ∧
    provisionAusPraemie .besteht 1000 200 0 = some 0 ∧ provisionAusPraemie .besteht 1000 200 300 = some 1000 ∧
    provisionAusPraemie (.bestehtNicht .keinGeschaeft) 1000 200 200 = some 0 ∧ provisionAusPraemie .offen 1000 200 200 = none ∧
    provisionAusPraemie .besteht 1000 3 1 = none ∧ provisionAusPraemie .besteht 1000 0 0 = none ∧
    nachVersicherergruenden 1000 (some true) none 400 = some 0 ∧ nachVersicherergruenden 1000 (some false) (some true) 400 = some 400 ∧
    nachVersicherergruenden 1000 (some false) (some true) 1400 = some 1000 ∧ nachVersicherergruenden 1000 (some false) (some false) 400 = some 1000 ∧
    nachVersicherergruenden 1000 none (some false) 400 = none ∧ nachVersicherergruenden 1000 (some false) none 400 = none := by
  decide

/-- § 30 Abs 3 und 4. -/
theorem weiterleitung_und_klausel_grenzfaelle :
    ueberwiegenNach30 [false, true, false] = .eindeutig 1 ∧ ueberwiegenNach30 [true, true] = .nichtFeststellbar [] ∧
    ueberwiegenNach30 [false, false] = .nichtFeststellbar [] ∧ ueberwiegenNach30 [] = .nichtFeststellbar [] ∧
    abschlussprovisionKlauselUnwirksam (some ⟨2026, 3, 2⟩) (some true) .nein = .ja ∧ abschlussprovisionKlauselUnwirksam (some ⟨2026, 3, 2⟩) (some true) .ja = .nein ∧
    abschlussprovisionKlauselUnwirksam (some ⟨2026, 3, 2⟩) (some false) .nein = .nein ∧ abschlussprovisionKlauselUnwirksam (some ⟨2026, 3, 2⟩) (some true) .offen = .offen := by
  decide

/-- § 31: Entstehung 10. 9. 2026: Abrechnung bis Samstag, 10. 10., also bis Montag, 12. 10. Fälligkeit mit der Abrechnung oder spätestens dann. -/
theorem abrechnung_faellig_grenzfaelle :
    abrechnungRechtzeitig (some ⟨2026, 3, 2⟩) ⟨2026, 9, 10⟩ ⟨2026, 10, 12⟩ = .ja ∧ abrechnungRechtzeitig (some ⟨2026, 3, 2⟩) ⟨2026, 9, 10⟩ ⟨2026, 10, 13⟩ = .nein ∧
    faellig (some ⟨2026, 3, 2⟩) ⟨2026, 9, 10⟩ (some ⟨2026, 9, 20⟩) ⟨2026, 9, 20⟩ = .ja ∧ faellig (some ⟨2026, 3, 2⟩) ⟨2026, 9, 10⟩ (some ⟨2026, 9, 20⟩) ⟨2026, 9, 19⟩ = .nein ∧
    faellig (some ⟨2026, 3, 2⟩) ⟨2026, 9, 10⟩ none ⟨2026, 10, 11⟩ = .nein ∧ faellig (some ⟨2026, 3, 2⟩) ⟨2026, 9, 10⟩ none ⟨2026, 10, 12⟩ = .ja ∧
    abrechnungRechtzeitig (some ⟨2026, 3, 2⟩) ⟨2026, 3, 3⟩ ⟨2026, 4, 7⟩ = .offen ∧ faellig (some ⟨2026, 3, 2⟩) ⟨2026, 3, 3⟩ none ⟨2026, 4, 3⟩ = .offen := by
  decide +kernel

/-- § 31a und § 32. -/
theorem konto_und_zwingend_grenzfaelle :
    widerspruchUndAussonderung (some ⟨2026, 1, 1⟩) (some ⟨2026, 1, 2⟩) (some true) = .ja ∧
    widerspruchUndAussonderung (some ⟨1996, 6, 30⟩) (some ⟨2026, 1, 2⟩) (some true) = .offen ∧
    widerspruchUndAussonderung (some ⟨2026, 1, 1⟩) (some ⟨2026, 1, 2⟩) (some false) = .offen ∧
    widerspruchUndAussonderung (some ⟨2003, 1, 1⟩) (some ⟨2004, 1, 2⟩) (some true) = .offen ∧
    widerspruchUndAussonderung (some ⟨2003, 1, 1⟩) (some ⟨2026, 1, 2⟩) (some true) = .offen ∧
    abweichung32 (some ⟨2026, 3, 2⟩) .paragraph4Abs2 .ja = .nein ∧ abweichung32 (some ⟨2026, 3, 2⟩) .paragraph13 .ja = .nein ∧ abweichung32 (some ⟨2026, 3, 2⟩) .paragraph27 .ja = .nein ∧
    abweichung32 (some ⟨2026, 3, 2⟩) .paragraph28Satz1BisZ3 .ja = .nein ∧ abweichung32 (some ⟨2026, 3, 2⟩) .paragraph28Z4BisZ7 .ja = .offen ∧ abweichung32 (some ⟨2026, 3, 2⟩) .andere .ja = .offen := by
  decide

/-- Art 3 Abs 2: Vor dem 1. 7. 1996 sagt das MaklerG nichts. -/
theorem vertragstag_versicherungsmakler :
    interessenDesKundenVerletzt (some ⟨1996, 6, 30⟩) .nein = .offen ∧ befugtFuerVersicherer (some ⟨1996, 6, 30⟩) (some false) = .offen ∧
    aufrechnenOderZurueckbehalten (some ⟨1996, 6, 30⟩) (some true) = .offen ∧ beschraenkungZulaessig (some ⟨1996, 6, 30⟩) .ja (some true) = .offen ∧
    risikoAnzuzeigen (some ⟨1996, 6, 30⟩) .ja (some true) .ja = .offen ∧ kundeSchuldet (some ⟨1996, 6, 30⟩) .nein (some true) = .offen ∧
    abschlussprovisionKlauselUnwirksam (some ⟨1996, 6, 30⟩) (some true) .nein = .offen ∧ abrechnungRechtzeitig (some ⟨1996, 6, 30⟩) ⟨2026, 9, 10⟩ ⟨2026, 9, 11⟩ = .offen ∧
    faellig (some ⟨1996, 6, 30⟩) ⟨2026, 9, 10⟩ none ⟨2026, 10, 13⟩ = .offen ∧ abweichung32 (some ⟨1996, 6, 30⟩) .paragraph13 .ja = .offen := by
  decide +kernel

end AustrianLawLean.MaklerG.Versicherungsmakler
