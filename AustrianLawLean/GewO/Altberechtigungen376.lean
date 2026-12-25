import AustrianLawLean.GewO.Vorwarnung373j
import AustrianLawLean.Grundlagen.Datum

/-!
# Gewerbeordnung: was alte Gewerbeberechtigungen heute wert sind (§§ 376 Z 4 bis 16a, 377, 378 und 379 Abs 8 bis 12 GewO 1994)

Wer vor einer Reform ein Gewerbe ausüben durfte, soll es meist behalten. § 376 GewO sagt je Gewerbe, in welcher Form: als reglementiertes oder freies Gewerbe, mit den alten Grenzen, mit neuen Pflichten
(etwa einer Haftpflichtversicherung) oder unter neuer Bezeichnung. ‚Reglementiert‘ heißt: es braucht einen Befähigungsnachweis; ‚frei‘ heißt: es braucht keinen. Ein ‚Pächter‘ übt das Gewerbe des
Inhabers im eigenen Namen aus; seit 1. August 2002 dürfen keine neuen Pächter bestellt werden.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 376 (`NOR40281316`) seit 30. Oktober 2026, § 377 (`NOR40023876`) seit 1. Jänner 2002,
§ 378 (`NOR12082659`) seit 19. März 1994, § 379 (`NOR40212636`) seit 29. Dezember 2018. Vor dem Beginn der Fassung gibt das Modul keine Antwort.

Zitate:
* **§ 376 GewO** (`NOR40281316`):
  * § 376 Z 4 Abs 1 Satz 1: „Sofern dieses Bundesgesetz nicht anderes bestimmt, gelten erlangte Gewerbeberechtigungen als Gewerbeberechtigungen für reglementierte Gewerbe oder freie Gewerbe je nach der Einstufung, die die betreffende Tätigkeit auf Grund dieses Bundesgesetzes in seiner jeweils geltenden Fassung erhält.“
  * § 376 Z 4 Abs 2 Satz 1: „Ist der Berechtigungsumfang des Gewerbes, dem die betreffende Tätigkeit neu eingereiht wird, größer als der Berechtigungsumfang des bis zum Zeitpunkt des Inkrafttretens der Neueinstufung bestehenden Gewerbes, so gelten, sofern in diesem Bundesgesetz nicht anderes bestimmt wird, die im Zeitpunkt des Inkrafttretens der Neueinstufung bereits erlangten und gemäß Abs. 1 neu eingestuften Gewerbeberechtigungen als auf jene Tätigkeiten eingeschränkt, die dem bisherigen Berechtigungsumfang entsprechen.“
  * § 376 Z 4 Abs 3 Satz 1: „Der Befähigungsnachweis für ein reglementiertes Gewerbe ist nach der gemäß § 375 Abs. 1 Z 74 weiter geltenden Befähigungsnachweisverordnung für das gebundene Gewerbe oder Handwerk zu erbringen, das seiner Bezeichnung oder seinem Berufsbild nach dem neu geschaffenen reglementierten Gewerbe entspricht.“
  * § 376 Z 4 Abs 3 Satz 2: „Unter den Voraussetzungen des Abs. 2 gilt der Befähigungsnachweis gemäß dem ersten Satz nur für jene Tätigkeiten als erbracht, die dem bisherigen Berechtigungsumfang des neu eingestuften Gewerbes entsprechen.“
  * § 376 Z 4 Abs 4 Satz 1: „Im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. Nr. 29/1993 gemäß dem bisher geltenden § 103 Abs. 1 lit. b Z 25 erlangte Gewerbeberechtigungen für die uneingeschränkte Ausübung des Handelsgewerbes gelten als Gewerbeberechtigungen für das Handelsgewerbe gemäß § 124 Z 11.“
  * § 376 Z 4a: „Im Zeitpunkt des Inkrafttretens des Bankwesengesetzes, BGBl. Nr. 532/1993, auf Grund der Bestimmungen des Kreditwesengesetzes erteilte Konzessionen zur Ausübung des Wechselstubengeschäftes gelten als Bewilligungen gemäß § 248.“
  * § 376 Z 5: „Auf Personengesellschaften des Handelsrechtes, bei denen im Zeitpunkt des Inkrafttretens der Gewerbeordnung 1973 der gemäß §§ 3 und 55 der Gewerbeordnung in der bis zum Inkrafttreten der Gewerbeordnung 1973 geltenden Fassung bestellte Geschäftsführer nicht auch ein dem § 14d Abs. 1 und 4, § 13e Abs. 2 oder § 23a Abs. 4 der oben angeführten Gewerbeordnung entsprechender Gesellschafter ist, findet § 9 Abs. 3 bis zum Ausscheiden des Geschäftsführers oder des befähigten Gesellschafters keine Anwendung.“
  * § 376 Z 5a: „Auf noch nicht im Firmenbuch eingetragene Personengesellschaften des Handelsrechtes, deren Gewerbeberechtigung auf einer vor In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 161/2006 erstatteten Gewerbeanmeldung beruht, sind die Bestimmungen des § 10 und des § 85 Z 2 in der bis zum In-Kraft-Treten des vorangeführten Bundesgesetzes geltenden Fassung anzuwenden.“
  * § 376 Z 6: „§ 18 Abs. 1 Z 7 gilt nicht für Absolventen, die den erfolgreichen Abschluß der Meisterschule oder Meisterklasse nicht durch die erfolgreiche Ablegung einer Abschlußprüfung nachgewiesen haben.“
  * § 376 Z 7 Abs 2 Satz 1: „Personen, die nach den bis zum Inkrafttreten der Gewerbeordnung 1973 geltenden Vorschriften den Befähigungsnachweis für ein handwerksmäßiges Gewerbe erbringen, das nunmehr Teil eines Handwerks gemäß § 94 ist, erbringen den Befähigungsnachweis für dieses Handwerk gemäß § 94.“
  * § 376 Z 8: „Gewerbetreibende, die im Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 63/1997 zur Ausübung eines Gewerbes berechtigt sind, das in ein verbundenes Gewerbe eingeordnet wird, sind unter den Voraussetzungen des § 30 Abs. 1 und 4 berechtigt, die Leistungen der anderen Gewerbe zu erbringen, aus denen sich das verbundene Gewerbe zusammensetzt.“
  * § 376 Z 9: „Soweit bei Gewerben, deren Ausübung den Nachweis einer Befähigung voraussetzt, für den Nachweis der Befähigung weder durch dieses Bundesgesetz noch durch Verordnungen auf Grund dieses Bundesgesetzes Vorsorge getroffen wird, ist die Befähigung nachzuweisen durch Belege, die außer jeden Zweifel stellen, daß wegen der Kenntnisse und Fähigkeiten des Gewerbeanmelders auf dem Gebiet der in Aussicht genommenen gewerblichen Tätigkeit eine fachlich einwandfreie Ausübung dieses Gewerbes zu erwarten ist.“
  * § 376 Z 9a Satz 1: „Im Zeitpunkt des In-Kraft-Tretens des Bundesgesetzes BGBl. I Nr. 111/2002, aufrechte Pachtverhältnisse werden nicht beeinträchtigt.“
  * § 376 Z 9a Satz 2: „Auf die Tätigkeit der Pächter sind die bisherigen Vorschriften weiter anzuwenden.“
  * § 376 Z 9a Satz 3: „Ab dem im ersten Satz genannten Zeitpunkt dürfen Pächter nicht neu bestellt werden.“
  * § 376 Z 9a Satz 4: „Die Daten über bestehende Pächter und den Widerruf der Übertragung der Ausübung des Gewerbes an einen Pächter sind im GISA weiter zu führen.“
  * § 376 Z 9b: „Vordrucke, Bestellscheine, Websites und E-Mail-Adressen haben bei den in § 63 Abs. 1 genannten Gewerbetreibenden spätestens ab 1. Jänner 2010 dem § 63 Abs. 1 in der Fassung des Bundesgesetzes BGBl. I Nr. 161/2006 zu entsprechen, soweit die dort festgelegten Anforderungen von den bis zum 31.12.2006 geltenden Bestimmungen abweichen.“
  * § 376 Z 10: „§ 68 Abs. 1 gilt sinngemäß auch für Unternehmen, denen die Auszeichnung, im geschäftlichen Verkehr das Bundeswappen der Republik Österreich zu führen, vor dem Inkrafttreten der Gewerbeordnung 1973 verliehen wurde.“
  * § 376 Z 12: „Personen, die im Zeitpunkt des Inkrafttretens der Gewerbeordnung 1973 zur Ausübung eines handwerksmäßigen Gewerbes berechtigt sind, das nunmehr Teil eines Handwerks gemäß § 94 ist, sind zur Ausübung dieses Handwerks gemäß § 94 berechtigt.“
  * § 376 Z 13 Satz 2: „Erfolgt ein solcher Nachweis nicht rechtzeitig, so ist § 99 Abs. 10 sinngemäß anzuwenden.“
  * § 376 Z 14: „Fahrradmechanikern, die ihre Berechtigung nach den bis zum Inkrafttreten der Gewerbeordnung 1973 geltenden Bestimmungen erlangt haben, steht auch die Befugnis zur Instandsetzung von Motorrädern mit einem Hubraum von nicht mehr als 150 cm 3 und von Motorfahrrädern zu.“
  * § 376 Z 14a: „Gewerbetreibende, die am 1. Jänner 1992 zur Ausübung des gebundenen Gewerbes Unternehmensberater einschließlich der Unternehmensorganisatoren (§ 124 Z 16) berechtigt sind, sind auch zur Ausübung der auf den Personenkreis der Führungskräfte eingeschränkten Arbeitsvermittlung berechtigt, ohne hiefür gemäß § 172 den für diese Tätigkeit vorgeschriebenen Teil des Befähigungsnachweises erbringen zu müssen.“
  * § 376 Z 14d Satz 1: „Gewerbetreibende, die innerhalb eines Jahres vor dem In-Kraft-Treten des Bundesgesetzes BGBl. I Nr. 111/2002 mindestens sechs Monate lang im Rahmen ihrer Gewerbeberechtigung überwiegend den Handel mit Medizinprodukten ausgeübt haben, sind berechtigt, bis zum 1. Juli 2004 den Medizinproduktehandel weiter auszuüben, ohne das entsprechende reglementierte Gewerbe anzumelden.“
  * § 376 Z 14d Satz 2: „Bisher bestehende Rechte einzelner reglementierter Gewerbe zum Handel mit Medizinprodukten stehen diesen Gewerben auch weiterhin zu. (Anm.: Z 14e aufgehoben durch BGBl. I Nr. 18/2015)“
  * § 376 Z 15 Abs 3: „Der Befähigungsnachweis für den Antiquitäten- und Kunstgegenständehandel wird auch durch Personen erbracht, die im Zeitpunkt des Inkrafttretens der Gewerbeordnung 1973 den Befähigungsnachweis für die Ausübung des Handels mit Antiquitäten und Kunstgegenständen nach den bis zum Inkrafttreten dieses Bundesgesetzes geltenden Vorschriften erbringen; hiebei haben sie eine mindestens einjährige kaufmännische Tätigkeit im Handel mit Antiquitäten und Kunstgegenständen nachzuweisen.“
  * § 376 Z 15 Abs 4: „Gewerbetreibende, die am Tag vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 85/2012 das Pressefotografengewerbe ausgeübt haben, sind berechtigt, das Gewerbe Pressefotografie und Fotodesign im Umfang des § 150 Abs. 5 letzter Satz auszuüben.“
  * § 376 Z 15a: „Gewerbetreibende, die vor dem Inkrafttreten des Bundesgesetzes BGBl. Nr. 399/1988 eine Gewerbeberechtigung für das Gewerbe der Chemischputzer oder für das Gewerbe der Wäscher und Wäschebügler erlangt haben, sind zur Übernahme von Arbeiten für das Handwerk der Textilreiniger berechtigt.“
  * § 376 Z 16a Abs 1 Satz 1: „Personen, die schon vor dem Inkrafttreten des § 117 Abs. 7 die Berechtigung zur Ausübung des Gewerbes der Immobilientreuhänder besessen haben, sind verpflichtet, der Behörde vor Ablauf von sechs Monaten nach Inkrafttreten dieser Bestimmung den Bestand einer Vermögensschadenhaftpflichtversicherung nach § 117 Abs. 7 nachzuweisen.“
  * § 376 Z 16a Abs 1 Satz 2: „Erfolgt ein solcher Nachweis nicht rechtzeitig, so hat die Behörde unverzüglich ein Gewerbeentziehungsverfahren einzuleiten.“
  * § 376 Z 16a Abs 1 Satz 3: „Die Einleitung des Gewerbeentziehungsverfahrens ist in diesem Fall im GISA zu vermerken.“
  * § 376 Z 16a Abs 2 Satz 1: „Gewerbetreibende, die am Tag vor dem Inkrafttreten des Bundesgesetzes BGBl. I Nr. 85/2013 das Gewerbe der Immobilientreuhänder ausgeübt haben, sind verpflichtet, der Behörde vor Ablauf von sechs Monaten nach Inkrafttreten des Bundesgesetzes BGBl. I Nr. 85/2013 den Bestand einer Vermögensschadenhaftpflichtversicherung nach § 117 Abs. 7 nachzuweisen.“
  * § 376 Z 16a Abs 2 Satz 2: „Erfolgt ein solcher Nachweis nicht rechtzeitig, so ist § 117 Abs. 10 sinngemäß anzuwenden.“
* **§ 377 GewO** (`NOR40023876`):
  * § 377 Abs 8: „Inhaber einer Gewerbeberechtigung gemäß Abs. 1 und 3 in der Fassung der Gewerbeordnung 1973, BGBl. Nr. 50/1974, dürfen das Gewerbe nur ausüben, wenn sie den erforderlichen Befähigungsnachweis erbringen; ansonsten haben sie einen Geschäftsführer (§ 39) zu bestellen.“
  * § 377 Abs 10: „Wer ein Gewerbe gemäß Abs. 1 und 3 in der Fassung der Gewerbeordnung 1973, BGBl. Nr. 50/1974, ausübt, ohne selbst oder durch einen von ihm bestellten Geschäftsführer den erforderlichen Befähigungsnachweis zu erbringen, begeht eine Verwaltungsübertretung, die mit einer Geldstrafe bis zu 2 180 € zu ahnden ist.“
* **§ 378 GewO** (`NOR12082659`):
  * § 378 Satz 1: „Verlagsindustrielle Unternehmungen der Stickerei-, Spitzen-, Gardinen-, Posamenten-, Kunstblumen-, Schmuckfedern- und Zwirnknopferzeugung und der Konfektion von Textilwaren, die im Zeitpunkt des Inkrafttretens der Gewerberechtsnovelle 1952, BGBl. Nr. 179, auf Grund einer entsprechenden Gewerbeberechtigung betrieben worden sind, dürfen – abgesehen von den ihren Inhabern auf Grund der bisherigen Gewerbeberechtigung weiterhin zustehenden Befugnissen – auch von deren Rechtsnachfolgern hinsichtlich des Unternehmens ungeachtet etwaiger einer solchen Gewerbeberechtigung entgegenstehender gewerberechtlicher Bestimmungen auf Grund einer der bisherigen gleichen Gewerbeberechtigung fortbetrieben werden.“
  * § 378 Satz 2: „Dies gilt sinngemäß auch für den Inhaber im Falle der Verlegung des Betriebes (§ 49 Abs. 1).“
* **§ 379 GewO** (`NOR40212636`):
  * § 379 Abs 8: „Im Zeitpunkt des gemäß § 382 Abs. 85 bestimmten Inkrafttretens des Bundesgesetzes BGBl. I Nr. 94/2017 bestehende Berechtigungen zur Ausübung des Teilgewerbes Erdbau gelten ab dem gemäß § 382 Abs. 85 bestimmten Zeitpunkt als Berechtigungen zur Ausübung des reglementierten Gewerbes Baugewerbetreibender, eingeschränkt auf Erdbau.“
  * § 379 Abs 9: „Im Zeitpunkt des gemäß § 382 Abs. 85 bestimmten Inkrafttretens des Bundesgesetzes BGBl. I Nr. 94/2017 bestehende Berechtigungen zur Ausübung des Teilgewerbes Betonbohren und -schneiden gelten ab dem gemäß § 382 Abs. 85 bestimmten Zeitpunkt als Berechtigungen zur Ausübung des reglementierten Gewerbes Baugewerbetreibender, eingeschränkt auf Betonbohren und -schneiden.“
  * § 379 Abs 10 Satz 1: „Für Gewerbetreibende, die zur Ausübung des Gewerbes der Baumeister in einem Umfang berechtigt sind, der nicht das Recht zur umfassenden Planung gemäß § 99 Abs. 1 Z 1 beinhaltet, hat die Bezeichnung der Gewerbeberechtigung … Baugewerbetreibender … unter Beifügung der entsprechenden Einschränkung zu lauten.“
  * § 379 Abs 10 Satz 2: „Sofern eine im GISA eingetragene Gewerbezeichnung nicht den Anforderungen des ersten Satzes entspricht, hat die Behörde von Amts wegen die Richtigstellung der Gewerbebezeichnung im GISA vorzunehmen und den Gewerbetreibenden von der Richtigstellung zu verständigen.“
  * § 379 Abs 11 Satz 1: „Für Gewerbetreibende, die zur Ausübung des Gewerbes der Holzbau-Meister in einem Umfang berechtigt sind, der nicht das Recht zur umfassenden Planung gemäß § 149 Abs. 4 beinhaltet, hat die Bezeichnung der Gewerbeberechtigung … Holzbaugewerbetreibender … unter Beifügung der entsprechenden Einschränkung zu lauten.“
  * § 379 Abs 11 Satz 2: „Sofern eine im GISA eingetragene Gewerbezeichnung nicht den Anforderungen des ersten Satzes entspricht, hat die Behörde von Amts wegen die Richtigstellung der Gewerbebezeichnung im GISA vorzunehmen und den Gewerbetreibenden von der Richtigstellung zu verständigen.“
  * § 379 Abs 12 Satz 1: „Für Gewerbetreibende, die zur Ausübung des Gewerbes der Steinmetzmeister in einem Umfang berechtigt sind, der nicht das Recht zur Planung gemäß § 133 Abs. 1 Z 1 beinhaltet, hat die Bezeichnung der Gewerbeberechtigung … Steinmetzgewerbetreibender … unter Beifügung der entsprechenden Einschränkung zu lauten.“
  * § 379 Abs 12 Satz 2: „Sofern eine im GISA eingetragene Gewerbezeichnung nicht den Anforderungen des ersten Satzes entspricht, hat die Behörde von Amts wegen die Richtigstellung der Gewerbebezeichnung im GISA vorzunehmen und den Gewerbetreibenden von der Richtigstellung zu verständigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen ‚GewO 1994 § 376‘ (12 Treffer, keiner zu den hier gerechneten Ziffern mit Ausnahme von Z 12) und ‚§ 377‘ (0 Treffer, auch in den Entscheidungstexten).

* ECLI:AT:VWGH:1998:1997040010.X02 (26. Mai 1998, 97/04/0010), zu § 376 Z 12: Der VwGH sah sich zu keinem Antrag nach Art 139a B-VG veranlasst.

Zu Pächtern (‚§ 376 Z 9a‘ und ‚Pächter‘) ergab die Suche in den Entscheidungstexten keinen Treffer. Zu §§ 378 und 379 Abs 8 bis 12 nicht abgefragt.

## Spannungen

**Wortlautfragen:**

* § 379 Abs 8 und 9 knüpfen an den ‚gemäß § 382 Abs. 85 bestimmten Zeitpunkt‘; § 382 Abs 85 hat seit der Neuzählung durch BGBl. I Nr. 150/2024 einen anderen Inhalt, gemeint ist der heutige Abs 90 (siehe die Fehlerseite zu den Verweisen in § 382).
* § 376 Z 12 spricht vom ‚handwerksmäßigen Gewerbe‘ und vom Handwerk ‚gemäß § 94‘; das Modell nimmt die Zuordnung als Eingabe.

## Befunde

* **Ein vor dem 1. August 2002 bestehendes Pachtverhältnis besteht weiter, ein neuer Pächter darf nicht bestellt werden (`kein_neuer_paechter`).**
* **Wer ohne Befähigung und ohne Geschäftsführer ein altes Gewerbe nach § 377 ausübt, ist bis 2 180 € strafbar (`alte_berechtigung_braucht_befaehigung`).**
* **Ein Baumeister ohne Planungsrecht heißt ‚Baugewerbetreibender‘, entsprechend der Holzbau-Meister und der Steinmetzmeister (`bezeichnung_ohne_planung`).**

## Annahmen

* ‚Soweit dieses Gesetz nicht anderes bestimmt‘, die Einstufung, die Zuordnung zu einem Handwerk oder verbundenen Gewerbe und ‚außer jeden Zweifel‘ sind Wertungen oder Eingaben.
* Stichtage der Übergänge (etwa das Inkrafttreten eines Bundesgesetzes) werden nicht gerechnet: die Eingabe sagt, ob die Berechtigung an diesem Tag bestand.

## Nicht modelliert

* @nicht-modelliert 10007517/p376/z4: Überschrift.
* @nicht-modelliert 10007517/p376/z4a: Überschrift.
* @nicht-modelliert 10007517/p376/z5: Überschrift.
* @nicht-modelliert 10007517/p376/z5a: Überschrift.
* @nicht-modelliert 10007517/p376/z6: Überschrift.
* @nicht-modelliert 10007517/p376/z7: Überschrift.
* @nicht-modelliert 10007517/p376/z8: Überschrift.
* @nicht-modelliert 10007517/p376/z9a: Überschrift.
* @nicht-modelliert 10007517/p376/abs3/z9a/s1/satz4: Führung der Daten im GISA; ein Verwaltungsvorgang ohne Rechtsfolge für Betroffene.
* @nicht-modelliert 10007517/p376/z9b: Überschrift.
* @nicht-modelliert 10007517/p376/abs3/z9b/s1: Die Frist (spätestens ab 1. Jänner 2010) ist abgelaufen; seither gilt § 63 Abs 1 ohnehin.
* @nicht-modelliert 10007517/p376/z10: Überschrift.
* @nicht-modelliert 10007517/p376/z12: Überschrift.
* @nicht-modelliert 10007517/p376/z14: Überschrift.
* @nicht-modelliert 10007517/p376/z14c: Überschrift.
* @nicht-modelliert 10007517/p376/abs2/z14c/s1: Die Frist zur Genehmigung der Lehrgänge (1. Jänner 2004) ist abgelaufen.
* @nicht-modelliert 10007517/p376/z14d: Überschrift.
* @nicht-modelliert 10007517/p376/abs2/z14d/s1/satz1: Das Recht endete am 1. Juli 2004.
* @nicht-modelliert 10007517/p376/z15/abs1: entfällt.
* @nicht-modelliert 10007517/p376/z15/abs2: entfällt.
* @nicht-modelliert 10007517/p376/z15a: Überschrift.
* @nicht-modelliert 10007517/p376/z16a: Überschrift.
* @nicht-modelliert 10007517/p377/abs1-7: nicht mehr in Geltung bzw. ohne eigene Rechtsfolge.
* @nicht-modelliert 10007517/p377/abs9: nicht mehr in Geltung bzw. ohne eigene Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 376 Z 4 bis 16a, 377, 378, 379 Abs 8 bis 12 GewO | `kein_neuer_paechter`, `alte_berechtigung_braucht_befaehigung`, `bezeichnung_ohne_planung`, `zulassung_nach_neueinstufung`

namespace AustrianLawLean.GewO.Altberechtigungen376

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Holzbau149 (Befugnis Schranke)
open AustrianLawLean.GewO.Vorwarnung373j (Pflicht)

/-- Beginn der gelesenen Fassung des § 376. -/
def fassung376 : Datum := ⟨2026, 10, 30⟩
/-- Beginn der gelesenen Fassung des § 377. -/
def fassung377 : Datum := ⟨2002, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 378. -/
def fassung378 : Datum := ⟨2000, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 379. -/
def fassung379 : Datum := ⟨2018, 12, 29⟩

/-- Als was eine alte Berechtigung heute gilt. -/
inductive Einstufung where
  | reglementiert
  | frei
  | andereRegel
  | offen
  deriving DecidableEq, Repr

/-- **§ 376 Z 4 Abs 1:** Alte Berechtigungen gelten als solche für reglementierte oder freie Gewerbe, je nachdem wie das Gesetz die Tätigkeit jeweils einstuft, soweit es nicht anderes bestimmt.
    * @key 10007517/p376/abs1/satz1 -/
def einstufung (tag : Datum) (dasGesetzBestimmtAnderes : Wertung) (taetigkeitJetztReglementiert : Bool) : Option Einstufung :=
  seit fassung376 tag (match dasGesetzBestimmtAnderes with
    | .ja => .andereRegel
    | .offen => .offen
    | .nein => if taetigkeitJetztReglementiert then .reglementiert else .frei)

/-- Wie weit die neu eingestufte Berechtigung reicht. -/
inductive Umfang where
  | aufBisherigesEingeschraenkt
  | ausDieserStelleNichtEingeschraenkt
  | offen
  deriving DecidableEq, Repr

/-- **§ 376 Z 4 Abs 2:** Ist der Umfang des Gewerbes, in das die Tätigkeit neu eingereiht wird, größer, gelten schon erlangte Berechtigungen nur im bisherigen Umfang, sofern nichts anderes bestimmt ist.
    * @key 10007517/p376/abs2/satz1 -/
def umfang (tag : Datum) (neuerUmfangGroesser beiInkrafttretenErlangt : Bool) (anderesBestimmt : Wertung) : Option Umfang :=
  seit fassung376 tag (if neuerUmfangGroesser && beiInkrafttretenErlangt then
    (match anderesBestimmt with
      | .nein => .aufBisherigesEingeschraenkt
      | .ja => .ausDieserStelleNichtEingeschraenkt
      | .offen => .offen)
    else .ausDieserStelleNichtEingeschraenkt)

/-- **§ 376 Z 4 Abs 3:** Die Befähigung für ein neu geschaffenes reglementiertes Gewerbe wird mit der weiter geltenden Befähigungsnachweisverordnung des entsprechenden gebundenen Gewerbes oder Handwerks erbracht; ist der Umfang
    begrenzt (Abs 2), nur für die Tätigkeiten des bisherigen Umfangs.
    * @key 10007517/p376/abs3/satz1
    * @key 10007517/p376/abs3/satz2 -/
def befaehigungNeuesGewerbe (tag : Datum) (nachAlterVerordnungErbracht entsprechendesGewerbe : Wertung) (umfangBegrenzt taetigkeitImBisherigenUmfang : Bool) : Option Befugnis :=
  seit fassung376 tag (.aus (Wertung.und (Wertung.und nachAlterVerordnungErbracht entsprechendesGewerbe) (.ofBool (!umfangBegrenzt || taetigkeitImBisherigenUmfang))))

/-- **§ 376 Z 4 Abs 4:** Die beim Inkrafttreten von BGBl. Nr. 29/1993 erlangten Berechtigungen zur uneingeschränkten Ausübung des Handelsgewerbes (§ 103 Abs 1 lit b Z 25 alt) gelten als solche für das Handelsgewerbe
    gemäß § 124 Z 11.
    * @key 10007517/p376/abs4/satz1 -/
def alteHandelsberechtigung (tag : Datum) (beim1993erInkrafttretenErlangt uneingeschraenktNach103Abs1litbZ25 : Bool) : Option (Aussage String) :=
  seit fassung376 tag (if beim1993erInkrafttretenErlangt && uneingeschraenktNach103Abs1litbZ25 then .gilt "§ 124 Z 11" else .nichtGeregelt)

/-- **§ 376 Z 4a:** Wechselstubenkonzessionen, die beim Inkrafttreten des Bankwesengesetzes auf Grund des Kreditwesengesetzes erteilt waren, gelten als Bewilligungen nach § 248.
    * @key 10007517/p376/abs4/z4a/s1 -/
def wechselstubeAlsBewilligung (tag : Datum) (konzessionNachKreditwesengesetz beimInkrafttretenBwgErteilt : Bool) : Option (Aussage String) :=
  seit fassung376 tag (if konzessionNachKreditwesengesetz && beimInkrafttretenBwgErteilt then .gilt "§ 248" else .nichtGeregelt)

/-- **§ 376 Z 5:** Bei alten Personengesellschaften, deren Geschäftsführer nicht auch der befähigte Gesellschafter ist, gilt § 9 Abs 3 nicht, bis der Geschäftsführer oder der befähigte Gesellschafter ausscheidet.
    * @key 10007517/p376/abs4/z5/s1 -/
def paragraph9Abs3Ausgesetzt (tag : Datum) (altePersonengesellschaftOhneEntsprechendenGesellschafter geschaeftsfuehrerAusgeschieden befaehigterGesellschafterAusgeschieden : Bool) : Option (Aussage Bool) :=
  seit fassung376 tag (if altePersonengesellschaftOhneEntsprechendenGesellschafter then .gilt (!geschaeftsfuehrerAusgeschieden && !befaehigterGesellschafterAusgeschieden) else .nichtGeregelt)

/-- **§ 376 Z 5a:** Auf noch nicht im Firmenbuch eingetragene Personengesellschaften mit Anmeldung vor BGBl. I Nr. 161/2006 sind § 10 und § 85 Z 2 in der alten Fassung anzuwenden.
    * @key 10007517/p376/abs4/z5a/s1 -/
def alteParagraphen10und85Anwenden (tag : Datum) (personengesellschaftImFirmenbuchEingetragen anmeldungVorBgbl161_2006 : Bool) : Option (Aussage Bool) :=
  seit fassung376 tag (if !personengesellschaftImFirmenbuchEingetragen && anmeldungVorBgbl161_2006 then .gilt true else .nichtGeregelt)

/-- Ob § 18 Abs 1 Z 7 auf den Absolventen anzuwenden ist. -/
inductive Z7Anwendung where
  /-- § 376 Z 6 nimmt die Regel nicht zurück; ob § 18 Abs 1 Z 7 erfüllt ist, sagt diese Stelle nicht. -/
  | anwendbar
  | nichtAnwendbar
  deriving DecidableEq, Repr

/-- **§ 376 Z 6:** § 18 Abs 1 Z 7 gilt nicht für Absolventen, die den Abschluss der Meisterschule oder -klasse nicht durch eine Abschlussprüfung nachgewiesen haben.
    * @key 10007517/p376/abs4/z6/s1 -/
def paragraph18Abs1Z7 (tag : Datum) (meisterschuleAbsolviert abschlusspruefungAbgelegt : Bool) : Option Z7Anwendung :=
  seit fassung376 tag (if meisterschuleAbsolviert && !abschlusspruefungAbgelegt then .nichtAnwendbar else .anwendbar)

/-- **§ 376 Z 7:** Wer nach den Vorschriften vor 1973 die Befähigung für ein handwerksmäßiges Gewerbe hat, das nun Teil eines Handwerks ist, erbringt damit den Befähigungsnachweis für dieses Handwerk.
    * @key 10007517/p376/abs2/satz1 -/
def befaehigungFuerHandwerk (tag : Datum) (alteBefaehigungVor1973 nunTeilEinesHandwerks : Wertung) : Option Befugnis :=
  seit fassung376 tag (.aus (Wertung.und alteBefaehigungVor1973 nunTeilEinesHandwerks))

/-- **§ 376 Z 8:** Wer 1997 ein Gewerbe ausüben durfte, das in ein verbundenes Gewerbe eingeordnet wurde, darf unter den Voraussetzungen des § 30 Abs 1 und 4 auch die Leistungen der anderen Gewerbe erbringen.
    * @key 10007517/p376/abs3/z8/s1 -/
def verbundeneLeistungen (tag : Datum) (beim1997erBerechtigt inVerbundenesGewerbeEingeordnet : Bool) (voraussetzungenParagraph30 : Wertung) : Option Befugnis :=
  seit fassung376 tag (.aus (Wertung.und (.ofBool (beim1997erBerechtigt && inVerbundenesGewerbeEingeordnet)) voraussetzungenParagraph30))

/-- Ob eine Befähigung nachgewiesen ist. -/
inductive Nachweis where
  | erbracht
  | nichtErbracht
  | offen
  deriving DecidableEq, Repr

/-- **§ 376 Z 9:** Fehlt für ein Gewerbe mit Befähigungsnachweis jede Regel, ist die Befähigung durch Belege nachzuweisen, die außer jeden Zweifel stellen, dass eine fachlich einwandfreie Ausübung zu erwarten ist.
    * @key 10007517/p376/z9 -/
def befaehigungOhneRegel (tag : Datum) (befaehigungNoetig regelVorgesehen : Bool) (belegeAusserZweifel : Wertung) : Option (Aussage Nachweis) :=
  seit fassung376 tag (if befaehigungNoetig && !regelVorgesehen then
    .gilt (match belegeAusserZweifel with | .ja => .erbracht | .nein => .nichtErbracht | .offen => .offen)
    else .nichtGeregelt)

/-- Wie ein Pachtverhältnis steht. -/
inductive Pachtfolge where
  /-- Es wird nicht beeinträchtigt; auf die Pächter gelten die bisherigen Vorschriften weiter. -/
  | bisherigeVorschriftenWeiter
  | ausDieserStelleNicht
  deriving DecidableEq, Repr

/-- **§ 376 Z 9a Satz 1 und 2:** Beim Inkrafttreten von BGBl. I Nr. 111/2002 (1. August 2002) aufrechte Pachtverhältnisse werden nicht beeinträchtigt; die bisherigen Vorschriften gelten weiter.
    * @key 10007517/p376/abs3/z9a/s1/satz1
    * @key 10007517/p376/abs3/z9a/s1/satz2 -/
def bestehendePacht (tag : Datum) (am1August2002Aufrecht : Bool) : Option Pachtfolge :=
  seit fassung376 tag (if am1August2002Aufrecht then .bisherigeVorschriftenWeiter else .ausDieserStelleNicht)

/-- **§ 376 Z 9a Satz 3:** Seither dürfen Pächter nicht neu bestellt werden. Vor dem Stichtag verbietet diese Stelle nichts.
    * @key 10007517/p376/abs3/z9a/s1/satz3 -/
def neuerPaechter (tag : Datum) (bestellungsTag : Datum) : Option Schranke :=
  seit fassung376 tag (.nur (.ofBool (!Datum.le ⟨2002, 8, 1⟩ bestellungsTag)))

/-- **§ 376 Z 10:** § 68 Abs 1 gilt sinngemäß auch für Unternehmen, denen das Bundeswappen vor dem Inkrafttreten der Gewerbeordnung 1973 (1. August 1974) verliehen wurde.
    * @key 10007517/p376/abs3/z10/s1 -/
def wappenVor1973 (tag : Datum) (auszeichnungVerliehenAm : Datum) : Option (Aussage String) :=
  seit fassung376 tag (if Datum.le auszeichnungVerliehenAm ⟨1974, 7, 31⟩ then .gilt "§ 68 Abs 1 sinngemäß" else .nichtGeregelt)

/-- **§ 376 Z 12:** Wer beim Inkrafttreten der Gewerbeordnung 1973 ein handwerksmäßiges Gewerbe ausüben durfte, das nun Teil eines Handwerks ist, darf dieses Handwerk ausüben.
    * @key 10007517/p376/abs3/z12/s1 -/
def handwerkAusAltberechtigung (tag : Datum) (beimInkrafttreten1973Berechtigt nunTeilEinesHandwerks : Wertung) : Option Befugnis :=
  seit fassung376 tag (.aus (Wertung.und beimInkrafttreten1973Berechtigt nunTeilEinesHandwerks))

/-- **§ 376 Z 13:** Wer am Tag vor BGBl. I Nr. 85/2013 das Baumeister- oder ein Teilgewerbe daraus ausübte, musste bis 31. Dezember 2013 die Haftpflichtversicherung nachweisen; sonst gilt § 99 Abs 10 sinngemäß.
    * @key 10007517/p376/z13/satz1
    * @key 10007517/p376/z13/satz2 -/
def baumeisterversicherungNachtrag (tag : Datum) (amVortagAusgeuebt : Bool) (nachgewiesenAm : Option Datum) : Option (Aussage Bool) :=
  seit fassung376 tag (if amVortagAusgeuebt then
    .gilt (match nachgewiesenAm with
      | some d => !Datum.le d ⟨2013, 12, 31⟩
      | none => true)
    else .nichtGeregelt)

/-- Fahrzeuge, um die es in Z 14 geht. -/
inductive Fahrzeug where
  | motorrad (hubraumCm3 : Nat)
  | motorfahrrad
  | anderes

/-- **§ 376 Z 14:** Fahrradmechaniker mit Berechtigung aus der Zeit vor 1973 dürfen auch Motorräder bis 150 cm 3 und Motorfahrräder instandsetzen.
    * @key 10007517/p376/abs3/z14/s1 -/
def fahrradmechanikerDarf (tag : Datum) (berechtigungVorGewo1973 : Bool) (f : Fahrzeug) : Option Befugnis :=
  seit fassung376 tag (.aus (.ofBool (berechtigungVorGewo1973 && match f with
    | .motorrad h => h ≤ 150
    | .motorfahrrad => true
    | .anderes => false)))

/-- **§ 376 Z 14a:** Am 1. Jänner 1992 berechtigte Unternehmensberater dürfen auch die auf Führungskräfte eingeschränkte Arbeitsvermittlung, ohne den Befähigungsteil dafür.
    * @key 10007517/p376/z14a -/
def beraterArbeitsvermittlung (tag : Datum) (am1Jaenner1992Berechtigt nurFuehrungskraefte : Bool) : Option Befugnis :=
  seit fassung376 tag (.aus (.ofBool (am1Jaenner1992Berechtigt && nurFuehrungskraefte)))

/-- **§ 376 Z 14d Satz 2:** Bisher bestehende Rechte einzelner reglementierter Gewerbe zum Handel mit Medizinprodukten stehen diesen Gewerben weiterhin zu; neue gibt die Stelle nicht.
    * @key 10007517/p376/abs2/z14d/s1/satz2 -/
def medizinproduktehandelBisherig (tag : Datum) (reglementiertesGewerbe : Bool) (rechtBestandSchon : Wertung) : Option Befugnis :=
  seit fassung376 tag (.aus (Wertung.und (.ofBool reglementiertesGewerbe) rechtBestandSchon))

/-- **§ 376 Z 15 Abs 3:** Den Befähigungsnachweis für den Antiquitätenhandel erbringt auch, wer ihn 1973 nach altem Recht hatte und mindestens ein Jahr kaufmännische Tätigkeit in diesem Handel nachweist.
    * @key 10007517/p376/z15/abs3 -/
def antiquitaetenBefaehigung (tag : Datum) (befaehigungNachAltemRecht1973 : Bool) (monateKaufmaennisch : Nat) : Option Befugnis :=
  seit fassung376 tag (.aus (.ofBool (befaehigungNachAltemRecht1973 && 12 ≤ monateKaufmaennisch)))

/-- **§ 376 Z 15 Abs 4:** Pressefotografen am Tag vor BGBl. I Nr. 85/2012 dürfen Pressefotografie und Fotodesign im Umfang des § 150 Abs 5 letzter Satz ausüben.
    * @key 10007517/p376/z15/abs4 -/
def pressefotografie (tag : Datum) (amVortagPressefotografAusgeuebt imUmfangDes150Abs5LetzterSatz : Bool) : Option Befugnis :=
  seit fassung376 tag (.aus (.ofBool (amVortagPressefotografAusgeuebt && imUmfangDes150Abs5LetzterSatz)))

/-- **§ 376 Z 15a:** Wer vor BGBl. Nr. 399/1988 als Chemischputzer oder Wäscher und Wäschebügler berechtigt war, darf Arbeiten für das Handwerk der Textilreiniger übernehmen.
    * @key 10007517/p376/abs4/z15a/s1 -/
def textilreinigerArbeiten (tag : Datum) (vorBgbl399_1988AlsPutzerOderWaescherBerechtigt : Bool) : Option Befugnis :=
  seit fassung376 tag (.aus (.ofBool vorBgbl399_1988AlsPutzerOderWaescherBerechtigt))

/-- Wen die Versicherungspflicht der Immobilientreuhänder nach § 376 Z 16a trifft. -/
inductive Treuhaenderfall where
  /-- Berechtigt schon vor Inkrafttreten des § 117 Abs 7. -/
  | vorParagraph117Abs7
  /-- Ausgeübt am Tag vor BGBl. I Nr. 85/2013. -/
  | vorBgbl85_2013

/-- Was folgt, wenn der Versicherungsnachweis nicht rechtzeitig kommt. -/
inductive Versicherungsfolge where
  | keine
  /-- Unverzüglich ein Entziehungsverfahren, im GISA vermerkt. -/
  | entziehungsverfahrenMitVermerk
  /-- § 117 Abs 10 sinngemäß. -/
  | paragraph117Abs10
  | offen
  deriving DecidableEq, Repr

/-- **§ 376 Z 16a:** Alte Immobilientreuhänder hatten sechs Monate, die Vermögensschadenhaftpflichtversicherung nachzuweisen; versäumt das, folgt je nach Übergang ein Entziehungsverfahren oder § 117 Abs 10.
    * @key 10007517/p376/abs1/satz2
    * @key 10007517/p376/abs1/satz3
    * @key 10007517/p376/abs2/satz2 -/
def versicherungsFolge (tag : Datum) (f : Treuhaenderfall) (binnenSechsMonatenNachgewiesen : Wertung) : Option Versicherungsfolge :=
  seit fassung376 tag (match binnenSechsMonatenNachgewiesen with
    | .ja => .keine
    | .offen => .offen
    | .nein => match f with
      | .vorParagraph117Abs7 => .entziehungsverfahrenMitVermerk
      | .vorBgbl85_2013 => .paragraph117Abs10)

/-- **§ 377 Abs 8:** Inhaber einer Berechtigung nach § 377 Abs 1 und 3 in der Fassung 1973 dürfen das Gewerbe nur mit Befähigungsnachweis ausüben oder müssen einen Geschäftsführer bestellen.
    * @key 10007517/p377/abs8 -/
def alte377Ausuebung (tag : Datum) (alteBerechtigungNach377 befaehigungSelbst : Bool) (geschaeftsfuehrerBestellt : Bool) : Option Schranke :=
  seit fassung377 tag (.nur (.ofBool (!alteBerechtigungNach377 || befaehigungSelbst || geschaeftsfuehrerBestellt)))

/-- **§ 377 Abs 10:** Ohne eigene Befähigung und ohne befähigten Geschäftsführer droht bis 2 180 € Geldstrafe.
    * @key 10007517/p377/abs10 -/
def alte377Hoechststrafe (tag : Datum) (alteBerechtigungNach377 uebtAus befaehigungSelbstOderDurchGeschaeftsfuehrer : Bool) : Option (Aussage Nat) :=
  seit fassung377 tag (if alteBerechtigungNach377 && uebtAus && !befaehigungSelbstOderDurchGeschaeftsfuehrer then .gilt 2180 else .nichtGeregelt)

/-- Wer ein altes Verlagsunternehmen fortführt. -/
inductive Fortfuehrer where
  | rechtsnachfolger
  | inhaberNachVerlegung
  | andere

/-- **§ 378:** Die 1952 betriebenen verlagsindustriellen Unternehmungen dürfen auf Grund einer gleichen Berechtigung auch von Rechtsnachfolgern fortgeführt werden, sinngemäß vom Inhaber nach einer Betriebsverlegung.
    * @key 10007517/p378/t1/satz1
    * @key 10007517/p378/t1/satz2 -/
def fortbetriebVerlag (tag : Datum) (verlagsunternehmen1952 : Bool) (wer : Fortfuehrer) : Option Befugnis :=
  seit fassung378 tag (.aus (.ofBool (verlagsunternehmen1952 && match wer with
    | .rechtsnachfolger | .inhaberNachVerlegung => true
    | .andere => false)))

/-- Die beiden alten Teilgewerbe und was aus ihnen wird. -/
inductive Teilgewerbe where
  | erdbau
  | betonbohrenUndSchneiden
  | anderes

/-- **§ 379 Abs 8 und 9:** Beim Inkrafttreten bestehende Berechtigungen für Erdbau bzw. Betonbohren und -schneiden gelten als Berechtigungen ‚Baugewerbetreibender‘ mit der entsprechenden Einschränkung.
    * @key 10007517/p379/abs8
    * @key 10007517/p379/abs9 -/
def teilgewerbeUeberleitung (tag : Datum) (bestandBeiInkrafttreten : Bool) (art : Teilgewerbe) : Option (Aussage String) :=
  seit fassung379 tag (if bestandBeiInkrafttreten then
    (match art with
      | .erdbau => .gilt "Baugewerbetreibender, eingeschränkt auf Erdbau"
      | .betonbohrenUndSchneiden => .gilt "Baugewerbetreibender, eingeschränkt auf Betonbohren und -schneiden"
      | .anderes => .nichtGeregelt)
    else .nichtGeregelt)

/-- Die drei Meistergewerbe mit Bezeichnungsregel. -/
inductive Meisterart where
  | baumeister
  | holzbauMeister
  | steinmetzmeister

/-- **§ 379 Abs 10 bis 12 Satz 1:** Wer ohne das Recht zur (umfassenden) Planung berechtigt ist, führt die Bezeichnung ‚…gewerbetreibender‘ mit der Einschränkung.
    * @key 10007517/p379/abs10/satz1
    * @key 10007517/p379/abs11/satz1
    * @key 10007517/p379/abs12/satz1 -/
def bezeichnungOhnePlanung (tag : Datum) (art : Meisterart) (planungsrecht : Bool) : Option (Aussage String) :=
  seit fassung379 tag (if planungsrecht then .nichtGeregelt else
    .gilt (match art with
      | .baumeister => "Baugewerbetreibender"
      | .holzbauMeister => "Holzbaugewerbetreibender"
      | .steinmetzmeister => "Steinmetzgewerbetreibender"))

/-- **§ 379 Abs 10 bis 12 Satz 2:** Entspricht die im GISA eingetragene Bezeichnung nicht, muss die Behörde sie von Amts wegen richtigstellen und verständigen.
    * @key 10007517/p379/abs10/satz2
    * @key 10007517/p379/abs11/satz2
    * @key 10007517/p379/abs12/satz2 -/
def richtigstellungImGisa (tag : Datum) (planungsrecht eintragEntsprichtSatz1 : Bool) : Option Pflicht :=
  seit fassung379 tag (.aus (.ofBool (!planungsrecht && !eintragEntsprichtSatz1)))

/-! ## Sätze -/

/-- Alte Pacht läuft weiter, neue Bestellungen sind seit dem 1. August 2002 ausgeschlossen. -/
theorem kein_neuer_paechter :
    bestehendePacht ⟨2026, 12, 25⟩ true = some .bisherigeVorschriftenWeiter ∧ bestehendePacht ⟨2026, 12, 25⟩ false = some .ausDieserStelleNicht ∧
    neuerPaechter ⟨2026, 12, 25⟩ ⟨2002, 8, 1⟩ = some .verletzt ∧ neuerPaechter ⟨2026, 12, 25⟩ ⟨2002, 7, 31⟩ = some .stehtNichtEntgegen ∧
    neuerPaechter ⟨2026, 10, 29⟩ ⟨2026, 1, 1⟩ = none := by decide

/-- Ohne Befähigung und Geschäftsführer ist die Ausübung nach § 377 verboten und strafbar. -/
theorem alte_berechtigung_braucht_befaehigung :
    alte377Ausuebung ⟨2026, 12, 25⟩ true false false = some .verletzt ∧ alte377Ausuebung ⟨2026, 12, 25⟩ true false true = some .stehtNichtEntgegen ∧
    alte377Ausuebung ⟨2026, 12, 25⟩ true true false = some .stehtNichtEntgegen ∧ alte377Ausuebung ⟨2026, 12, 25⟩ false false false = some .stehtNichtEntgegen ∧
    alte377Hoechststrafe ⟨2026, 12, 25⟩ true true false = some (.gilt 2180) ∧ alte377Hoechststrafe ⟨2026, 12, 25⟩ true true true = some .nichtGeregelt ∧
    alte377Hoechststrafe ⟨2026, 12, 25⟩ true false false = some .nichtGeregelt := by decide

/-- Die Bezeichnung ohne Planungsrecht und die Berichtigung von Amts wegen. -/
theorem bezeichnung_ohne_planung :
    bezeichnungOhnePlanung ⟨2026, 12, 25⟩ .baumeister false = some (.gilt "Baugewerbetreibender") ∧
    bezeichnungOhnePlanung ⟨2026, 12, 25⟩ .holzbauMeister false = some (.gilt "Holzbaugewerbetreibender") ∧
    bezeichnungOhnePlanung ⟨2026, 12, 25⟩ .steinmetzmeister false = some (.gilt "Steinmetzgewerbetreibender") ∧
    bezeichnungOhnePlanung ⟨2026, 12, 25⟩ .baumeister true = some .nichtGeregelt ∧
    richtigstellungImGisa ⟨2026, 12, 25⟩ false false = some .trifft ∧ richtigstellungImGisa ⟨2026, 12, 25⟩ false true = some .ausDieserStelleNicht ∧
    richtigstellungImGisa ⟨2026, 12, 25⟩ true false = some .ausDieserStelleNicht ∧
    teilgewerbeUeberleitung ⟨2026, 12, 25⟩ true .erdbau = some (.gilt "Baugewerbetreibender, eingeschränkt auf Erdbau") ∧
    teilgewerbeUeberleitung ⟨2026, 12, 25⟩ false .erdbau = some .nichtGeregelt := by decide

/-- Neueinstufung und Umfang. -/
theorem zulassung_nach_neueinstufung :
    einstufung ⟨2026, 12, 25⟩ .nein true = some .reglementiert ∧ einstufung ⟨2026, 12, 25⟩ .nein false = some .frei ∧
    einstufung ⟨2026, 12, 25⟩ .ja true = some .andereRegel ∧ einstufung ⟨2026, 12, 25⟩ .offen true = some .offen ∧
    umfang ⟨2026, 12, 25⟩ true true .nein = some .aufBisherigesEingeschraenkt ∧ umfang ⟨2026, 12, 25⟩ false true .nein = some .ausDieserStelleNichtEingeschraenkt ∧
    befaehigungNeuesGewerbe ⟨2026, 12, 25⟩ .ja .ja true false = some .ausDieserStelleNicht ∧ befaehigungNeuesGewerbe ⟨2026, 12, 25⟩ .ja .ja false false = some .ja ∧
    baumeisterversicherungNachtrag ⟨2026, 12, 25⟩ true (some ⟨2013, 12, 31⟩) = some (.gilt false) ∧
    baumeisterversicherungNachtrag ⟨2026, 12, 25⟩ true (some ⟨2014, 1, 1⟩) = some (.gilt true) ∧
    fahrradmechanikerDarf ⟨2026, 12, 25⟩ true (.motorrad 150) = some .ja ∧ fahrradmechanikerDarf ⟨2026, 12, 25⟩ true (.motorrad 151) = some .ausDieserStelleNicht ∧
    antiquitaetenBefaehigung ⟨2026, 12, 25⟩ true 12 = some .ja ∧ antiquitaetenBefaehigung ⟨2026, 12, 25⟩ true 11 = some .ausDieserStelleNicht := by decide

/-! ## Grenzen und Einzelfälle -/

/-- §§ 376 bis 379 haben je einen eigenen Fassungsbeginn. -/
theorem fassungsbeginn_377_bis_379 :
    (einstufung ⟨2026, 10, 30⟩ .nein true).isSome = true ∧
    (einstufung ⟨2026, 10, 29⟩ .nein true).isSome = false ∧
    (alte377Ausuebung ⟨2002, 1, 1⟩ true true false).isSome = true ∧
    (alte377Ausuebung ⟨2001, 12, 31⟩ true true false).isSome = false ∧
    (fortbetriebVerlag ⟨2000, 1, 1⟩ true .rechtsnachfolger).isSome = true ∧
    (fortbetriebVerlag ⟨1999, 12, 31⟩ true .rechtsnachfolger).isSome = false ∧
    (bezeichnungOhnePlanung ⟨2018, 12, 29⟩ .baumeister false).isSome = true ∧
    (bezeichnungOhnePlanung ⟨2018, 12, 28⟩ .baumeister false).isSome = false ∧
    (richtigstellungImGisa ⟨2018, 12, 29⟩ false false).isSome = true ∧
    (richtigstellungImGisa ⟨2018, 12, 28⟩ false false).isSome = false := by decide

/-- Einstufung, Umfang und alte Handelsberechtigungen. -/
theorem faelle_alte_handelsrechte :
    einstufung ⟨2026, 12, 25⟩ .nein false = some .frei ∧
    einstufung ⟨2026, 12, 25⟩ .nein true = some .reglementiert ∧
    einstufung ⟨2026, 12, 25⟩ .ja true = some .andereRegel ∧
    umfang ⟨2026, 12, 25⟩ true true .nein = some .aufBisherigesEingeschraenkt ∧
    umfang ⟨2026, 12, 25⟩ false true .nein = some .ausDieserStelleNichtEingeschraenkt ∧
    umfang ⟨2026, 12, 25⟩ true false .nein = some .ausDieserStelleNichtEingeschraenkt ∧
    befaehigungNeuesGewerbe ⟨2026, 12, 25⟩ .ja .ja false false = some .ja ∧
    befaehigungNeuesGewerbe ⟨2026, 12, 25⟩ .ja .ja true true = some .ja ∧
    befaehigungNeuesGewerbe ⟨2026, 12, 25⟩ .ja .ja true false = some .ausDieserStelleNicht ∧
    befaehigungNeuesGewerbe ⟨2026, 12, 25⟩ .ja .nein false false = some .ausDieserStelleNicht ∧
    befaehigungNeuesGewerbe ⟨2026, 12, 25⟩ .nein .ja false true = some .ausDieserStelleNicht ∧
    alteHandelsberechtigung ⟨2026, 12, 25⟩ true true = some (.gilt "§ 124 Z 11") ∧
    alteHandelsberechtigung ⟨2026, 12, 25⟩ false true = some .nichtGeregelt ∧
    alteHandelsberechtigung ⟨2026, 12, 25⟩ true false = some .nichtGeregelt ∧
    wechselstubeAlsBewilligung ⟨2026, 12, 25⟩ true true = some (.gilt "§ 248") ∧
    wechselstubeAlsBewilligung ⟨2026, 12, 25⟩ false true = some .nichtGeregelt ∧
    wechselstubeAlsBewilligung ⟨2026, 12, 25⟩ true false = some .nichtGeregelt ∧
    paragraph9Abs3Ausgesetzt ⟨2026, 12, 25⟩ true false false = some (.gilt true) ∧
    paragraph9Abs3Ausgesetzt ⟨2026, 12, 25⟩ true true false = some (.gilt false) ∧
    paragraph9Abs3Ausgesetzt ⟨2026, 12, 25⟩ true false true = some (.gilt false) ∧
    paragraph9Abs3Ausgesetzt ⟨2026, 12, 25⟩ false false false = some .nichtGeregelt ∧
    alteParagraphen10und85Anwenden ⟨2026, 12, 25⟩ false true = some (.gilt true) ∧
    alteParagraphen10und85Anwenden ⟨2026, 12, 25⟩ true true = some .nichtGeregelt ∧
    alteParagraphen10und85Anwenden ⟨2026, 12, 25⟩ false false = some .nichtGeregelt ∧
    paragraph18Abs1Z7 ⟨2026, 12, 25⟩ true true = some .anwendbar ∧
    paragraph18Abs1Z7 ⟨2026, 12, 25⟩ true false = some .nichtAnwendbar ∧
    paragraph18Abs1Z7 ⟨2026, 12, 25⟩ false false = some .anwendbar := by decide

/-- Alte Befähigungen, Pacht, Wappen und Versicherungsnachtrag. -/
theorem faelle_alte_befaehigungen :
    befaehigungFuerHandwerk ⟨2026, 12, 25⟩ .ja .ja = some .ja ∧
    befaehigungFuerHandwerk ⟨2026, 12, 25⟩ .ja .nein = some .ausDieserStelleNicht ∧
    befaehigungFuerHandwerk ⟨2026, 12, 25⟩ .nein .ja = some .ausDieserStelleNicht ∧
    handwerkAusAltberechtigung ⟨2026, 12, 25⟩ .ja .ja = some .ja ∧
    handwerkAusAltberechtigung ⟨2026, 12, 25⟩ .ja .nein = some .ausDieserStelleNicht ∧
    handwerkAusAltberechtigung ⟨2026, 12, 25⟩ .nein .ja = some .ausDieserStelleNicht ∧
    verbundeneLeistungen ⟨2026, 12, 25⟩ true true .ja = some .ja ∧
    verbundeneLeistungen ⟨2026, 12, 25⟩ false true .ja = some .ausDieserStelleNicht ∧
    verbundeneLeistungen ⟨2026, 12, 25⟩ true false .ja = some .ausDieserStelleNicht ∧
    verbundeneLeistungen ⟨2026, 12, 25⟩ true true .nein = some .ausDieserStelleNicht ∧
    befaehigungOhneRegel ⟨2026, 12, 25⟩ true false .ja = some (.gilt .erbracht) ∧
    befaehigungOhneRegel ⟨2026, 12, 25⟩ true false .nein = some (.gilt .nichtErbracht) ∧
    befaehigungOhneRegel ⟨2026, 12, 25⟩ true false .offen = some (.gilt .offen) ∧
    befaehigungOhneRegel ⟨2026, 12, 25⟩ false false .ja = some .nichtGeregelt ∧
    befaehigungOhneRegel ⟨2026, 12, 25⟩ true true .ja = some .nichtGeregelt ∧
    bestehendePacht ⟨2026, 12, 25⟩ false = some .ausDieserStelleNicht ∧
    wappenVor1973 ⟨2026, 12, 25⟩ ⟨1974, 7, 31⟩ = some (.gilt "§ 68 Abs 1 sinngemäß") ∧
    wappenVor1973 ⟨2026, 12, 25⟩ ⟨1974, 8, 1⟩ = some .nichtGeregelt ∧
    baumeisterversicherungNachtrag ⟨2026, 12, 25⟩ true none = some (.gilt true) ∧
    baumeisterversicherungNachtrag ⟨2026, 12, 25⟩ true (some ⟨2013, 12, 31⟩) = some (.gilt false) ∧
    baumeisterversicherungNachtrag ⟨2026, 12, 25⟩ true (some ⟨2014, 1, 1⟩) = some (.gilt true) ∧
    baumeisterversicherungNachtrag ⟨2026, 12, 25⟩ false none = some .nichtGeregelt := by decide

/-- Alte Tätigkeitsrechte verlangen jede ihrer Bedingungen. -/
theorem faelle_alte_taetigkeiten :
    fahrradmechanikerDarf ⟨2026, 12, 25⟩ true (.motorrad 150) = some .ja ∧
    fahrradmechanikerDarf ⟨2026, 12, 25⟩ true (.motorrad 151) = some .ausDieserStelleNicht ∧
    fahrradmechanikerDarf ⟨2026, 12, 25⟩ true .motorfahrrad = some .ja ∧
    fahrradmechanikerDarf ⟨2026, 12, 25⟩ false .motorfahrrad = some .ausDieserStelleNicht ∧
    fahrradmechanikerDarf ⟨2026, 12, 25⟩ true .anderes = some .ausDieserStelleNicht ∧
    beraterArbeitsvermittlung ⟨2026, 12, 25⟩ true true = some .ja ∧
    beraterArbeitsvermittlung ⟨2026, 12, 25⟩ true false = some .ausDieserStelleNicht ∧
    beraterArbeitsvermittlung ⟨2026, 12, 25⟩ false true = some .ausDieserStelleNicht ∧
    medizinproduktehandelBisherig ⟨2026, 12, 25⟩ true .ja = some .ja ∧
    medizinproduktehandelBisherig ⟨2026, 12, 25⟩ true .nein = some .ausDieserStelleNicht ∧
    medizinproduktehandelBisherig ⟨2026, 12, 25⟩ false .ja = some .ausDieserStelleNicht ∧
    antiquitaetenBefaehigung ⟨2026, 12, 25⟩ true 12 = some .ja ∧
    antiquitaetenBefaehigung ⟨2026, 12, 25⟩ true 11 = some .ausDieserStelleNicht ∧
    antiquitaetenBefaehigung ⟨2026, 12, 25⟩ false 12 = some .ausDieserStelleNicht ∧
    pressefotografie ⟨2026, 12, 25⟩ true true = some .ja ∧
    pressefotografie ⟨2026, 12, 25⟩ true false = some .ausDieserStelleNicht ∧
    pressefotografie ⟨2026, 12, 25⟩ false true = some .ausDieserStelleNicht ∧
    textilreinigerArbeiten ⟨2026, 12, 25⟩ true = some .ja ∧
    textilreinigerArbeiten ⟨2026, 12, 25⟩ false = some .ausDieserStelleNicht ∧
    versicherungsFolge ⟨2026, 12, 25⟩ .vorParagraph117Abs7 .ja = some .keine ∧
    versicherungsFolge ⟨2026, 12, 25⟩ .vorParagraph117Abs7 .offen = some .offen ∧
    versicherungsFolge ⟨2026, 12, 25⟩ .vorParagraph117Abs7 .nein = some .entziehungsverfahrenMitVermerk ∧
    versicherungsFolge ⟨2026, 12, 25⟩ .vorBgbl85_2013 .nein = some .paragraph117Abs10 ∧
    alte377Ausuebung ⟨2026, 12, 25⟩ true false false = some .verletzt ∧
    alte377Ausuebung ⟨2026, 12, 25⟩ true false true = some .stehtNichtEntgegen ∧
    alte377Hoechststrafe ⟨2026, 12, 25⟩ true true false = some (.gilt 2180) ∧
    alte377Hoechststrafe ⟨2026, 12, 25⟩ true false false = some .nichtGeregelt ∧
    alte377Hoechststrafe ⟨2026, 12, 25⟩ true true true = some .nichtGeregelt ∧
    fortbetriebVerlag ⟨2026, 12, 25⟩ true .rechtsnachfolger = some .ja ∧
    fortbetriebVerlag ⟨2026, 12, 25⟩ true .inhaberNachVerlegung = some .ja ∧
    fortbetriebVerlag ⟨2026, 12, 25⟩ true .andere = some .ausDieserStelleNicht ∧
    fortbetriebVerlag ⟨2026, 12, 25⟩ false .rechtsnachfolger = some .ausDieserStelleNicht ∧
    richtigstellungImGisa ⟨2026, 12, 25⟩ false false = some .trifft ∧
    richtigstellungImGisa ⟨2026, 12, 25⟩ true false = some .ausDieserStelleNicht ∧
    richtigstellungImGisa ⟨2026, 12, 25⟩ false true = some .ausDieserStelleNicht := by decide

/-- Jede Funktion beginnt mit der Fassung ihres Paragraphen, nicht früher. -/
theorem fassungsbeginn_je_funktion :
    (umfang ⟨2026, 10, 29⟩ true true .nein).isSome = false ∧
    (befaehigungNeuesGewerbe ⟨2026, 10, 29⟩ .ja .ja false false).isSome = false ∧
    (alteHandelsberechtigung ⟨2026, 10, 29⟩ true true).isSome = false ∧
    (wechselstubeAlsBewilligung ⟨2026, 10, 29⟩ true true).isSome = false ∧
    (paragraph9Abs3Ausgesetzt ⟨2026, 10, 29⟩ true false false).isSome = false ∧
    (alteParagraphen10und85Anwenden ⟨2026, 10, 29⟩ false true).isSome = false ∧
    (paragraph18Abs1Z7 ⟨2026, 10, 29⟩ true true).isSome = false ∧
    (befaehigungFuerHandwerk ⟨2026, 10, 29⟩ .ja .ja).isSome = false ∧
    (verbundeneLeistungen ⟨2026, 10, 29⟩ true true .ja).isSome = false ∧
    (befaehigungOhneRegel ⟨2026, 10, 29⟩ true false .ja).isSome = false ∧
    (bestehendePacht ⟨2026, 10, 29⟩ true).isSome = false ∧
    (wappenVor1973 ⟨2026, 10, 29⟩ ⟨1970, 1, 1⟩).isSome = false ∧
    (handwerkAusAltberechtigung ⟨2026, 10, 29⟩ .ja .ja).isSome = false ∧
    (baumeisterversicherungNachtrag ⟨2026, 10, 29⟩ true none).isSome = false ∧
    (fahrradmechanikerDarf ⟨2026, 10, 29⟩ true .motorfahrrad).isSome = false ∧
    (beraterArbeitsvermittlung ⟨2026, 10, 29⟩ true true).isSome = false ∧
    (medizinproduktehandelBisherig ⟨2026, 10, 29⟩ true .ja).isSome = false ∧
    (antiquitaetenBefaehigung ⟨2026, 10, 29⟩ true 12).isSome = false ∧
    (pressefotografie ⟨2026, 10, 29⟩ true true).isSome = false ∧
    (textilreinigerArbeiten ⟨2026, 10, 29⟩ true).isSome = false ∧
    (versicherungsFolge ⟨2026, 10, 29⟩ .vorParagraph117Abs7 .ja).isSome = false ∧
    (alte377Hoechststrafe ⟨2001, 12, 31⟩ true true false).isSome = false ∧
    (teilgewerbeUeberleitung ⟨2018, 12, 29⟩ true .erdbau).isSome = true ∧
    umfang ⟨2026, 12, 25⟩ true true .ja = some .ausDieserStelleNichtEingeschraenkt := by decide

end AustrianLawLean.GewO.Altberechtigungen376
