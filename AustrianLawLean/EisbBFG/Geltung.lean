import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Anwendungsbereich, Verkehrsarten und Ausnahmen im Eisenbahn-Beförderungs- und Fahrgastrechtegesetz (§§ 1, 2, 3, 6, 10, 33 Abs 6 EisbBFG; Art. 2, 10, 12, 17, 18, 20 VO (EU) 2021/782)

Fassung: RIS, geltende Fassung am 10. Dezember 2026 (samt künftiger Fassung von § 2 ab 8. Juni 2030).
EisbBFG § 1 (`NOR40263466`), § 2 (`NOR40263467`, ab 8. Juni 2030 `NOR40263468`), § 3 (`NOR40148433`),
§ 6 (`NOR40263472`), § 10 (`NOR40263507`), § 33 (`NOR40263516`).
Unionsrecht (amtlicher deutscher Wortlaut aus EUR-Lex/CELLAR, ABl. L 172 vom 17.05.2021, S. 1,
CELEX 32021R0782): VO (EU) 2021/782 Art. 2, 10, 12, 17 (iVm Anhang I Titel IV Kapitel II, Art. 32 CIV),
Art. 18, 20 und 28.

Zitate:
* **§ 1 EisbBFG:** „Die Bestimmungen der Verordnung (EU) 2021/782 über die Rechte und Pflichten der
  Fahrgäste im Eisenbahnverkehr, ABl. Nr. L 172 vom 17.05.2021 S. 1, sind auf Beförderungen von
  Fahrgästen durch Eisenbahnverkehrsunternehmen auf Hauptbahnen und vernetzten Nebenbahnen
  anzuwenden.“
* **§ 2 Abs 1 EisbBFG:** „Vom Anwendungsbereich der Verordnung (EU) 2021/782 ist eine Beförderung im
  Stadtverkehr ausgenommen. Dies gilt jedoch nicht für folgende Bestimmungen der Verordnung (EU)
  2021/782: 1. Art. 5 (nichtdiskriminierende Vertragsbedingungen und Tarife), 2. Art. 11
  (Verfügbarkeit von Fahrkarten und Buchungen), 3. Art. 13 (Haftung für Fahrgäste und Gepäck), 4.
  Art. 14 (Versicherung und Haftungsdeckung), 5. Art. 21 bis 23 (Anspruch auf Beförderung,
  Information von Personen mit Behinderungen und Personen mit eingeschränkter Mobilität sowie
  Hilfeleistung an Bahnhöfen und im Zug, 6. Art. 27 (persönliche Sicherheit der Fahrgäste) und 7.
  Art. 28 (Beschwerden)“
* **§ 2 Abs 2 EisbBFG:** „Von der Anwendung auf eine Beförderung im Vorortverkehr ist Art. 12
  (Durchgangsfahrkarten) und von der Anwendung auf eine Beförderung im Vorort- und Regionalverkehr
  sind Art. 18 Abs. 5, Art. 19 Abs. 1 bis 4 und Abs. 7 bis 9, Art. 20 Abs. 4 sowie Art. 29 Abs. 1
  und 2 der Verordnung (EU) 2021/782 ausgenommen. Für Beförderungen im Vorort- und Regionalverkehr
  ist weiters die Anwendung des Art. 17 (Haftung für Verspätungen, verpasste Anschlüsse und
  Zugausfälle) in Verbindung mit Anhang I Titel IV Kapitel II der Verordnung (EU) 2021/782 insofern
  ausgenommen, als ein Fahrgast verpflichtet ist, vorrangig zumutbare alternative öffentliche
  Verkehrsmittel zu benützen, und die Höhe einer Entschädigung mit 65 Euro für eine erforderliche
  Taxibenützung und mit 100 Euro für eine erforderliche Übernachtung begrenzt ist. Für Personen mit
  Behinderung und Personen mit eingeschränkter Mobilität sind auch jene Kosten zu ersetzen, die
  notwendig waren und die Höchstbeträge der Entschädigung übersteigen.“
* **§ 2 Abs 3 EisbBFG** (Fassung `NOR40263467` bis 7. Juni 2030): „Die Anwendung des Art. 10 der
  Verordnung (EU) 2021/782 ist für ein Eisenbahninfrastrukturunternehmen solange ausgenommen, als es
  für ein solches technisch nicht durchführbar ist, Echtzeitdaten gemäß Art. 10 Abs. 1 der Verordnung
  (EU) 2021/782 an Eisenbahnunternehmen, Fahrkartenverkäufer, Reiseveranstalter oder
  Bahnhofsbetreiber weiterzugeben.“
* **§ 2 Abs 5 EisbBFG:** „Der im Abs. 1 verwendete Begriff des Stadtverkehrs umfasst jenen Verkehr,
  dessen Hauptzweck es ist den Verkehrsbedarf eines Stadtgebietes abzudecken. Der Begriff des
  Vorortverkehrs umfasst jenen Verkehr, dessen Hauptzweck es ist den Verkehrsbedarf zwischen einem
  Stadtgebiet und dem Umland abzudecken. Der Begriff Regionalverkehr bezeichnet jenen Verkehr, dessen
  Hauptzweck es ist, die Verkehrsbedürfnisse einer — gegebenenfalls auch grenzüberschreitenden —
  Region abzudecken.“
* **§ 3 EisbBFG:** „Die Bestimmungen dieses Hauptstückes sind auf Beförderungen von Fahrgästen mit
  Jahreskarten oder anderen Zeitfahrkarten auf Hauptbahnen und vernetzten Nebenbahnen anzuwenden.
  Beförderungen im Stadtverkehr sind ausgenommen.“
* **§ 6 EisbBFG:** „Die Bestimmungen dieses Abschnittes sind auf Beförderungen von Fahrgästen auf
  Hauptbahnen und vernetzten Nebenbahnen anzuwenden, soweit nicht die Bestimmungen der Verordnung
  (EU) 2021/782 anzuwenden sind. Beförderungen im Stadtverkehrs fallen, mit Ausnahme des § 9, nicht
  unter den Anwendungsbereich dieses Abschnittes.“
* **§ 10 EisbBFG:** „Die Bestimmungen dieses Abschnittes sind auf Beförderungen von Fahrgästen auf
  Hauptbahnen und Nebenbahnen anzuwenden, soweit nicht die Bestimmungen der Verordnung (EU)
  2021/782 anzuwenden sind.“
* **§ 33 Abs 6 EisbBFG:** „§ 2 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 114/2024 tritt mit
  Ablauf des 7. Juni 2030 außer Kraft.“

Quelle aller nationalen Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlautabgleich mit der VO (EU) 2021/782 (CELEX 32021R0782)

Verordnung (EU) 2021/782 (CELEX 32021R0782, ABl. L 172 vom 17. 5. 2021, S. 1), **am Wortlaut aus CELLAR geprüft,
10. Dezember 2026** (deutsche Fassung; Abruf `publications.europa.eu/resource/celex/32021R0782` mit
`Accept: application/xhtml+xml`, ohne die EUR-Lex-Webseite). Wörtlich gelesen und mit dem EisbBFG abgeglichen:

* **Art 2 Abs 6 Buchst. a:** „Vorbehaltlich des Absatzes 8 können die Mitgliedstaaten die folgenden Dienste von der
  Anwendung dieser Verordnung ausnehmen“, nämlich „Schienenpersonenverkehrsdienste des Stadtverkehrs, Vorortverkehrs
  und Regionalverkehrs“.
* **Art 2 Abs 8:** „Gemäß Absatz 6 Buchstabe a gewährte Ausnahmen gelten nicht in Bezug auf die Artikel 5, 11, 13, 14,
  21, 22, 27 und 28.“ (UAbs 1); „Wenn diese Ausnahmen Schienenpersonenverkehrsdienste des Regionalverkehrs betreffen,
  gelten sie außerdem nicht in Bezug auf Artikel 6 und 12, Artikel 18 Absatz 3 und Kapitel V.“ (UAbs 2); „Ungeachtet
  des Unterabsatzes 2 des vorliegenden Absatzes können Schienenpersonenverkehrsdiensten des Regionalverkehrs gewährte
  Ausnahmen von der Anwendung des Artikels 12 Absatz 1 und des Artikels 18 Absatz 3 bis zum 7. Juni 2028 gelten.“
  (UAbs 3). **Abgleich:** § 2 Abs 1 Z 1 bis 7 deckt sich mit UAbs 1 bis auf Art 23: Die VO nennt in UAbs 1 nur Art 21 und
  22, § 2 Abs 1 Z 5 „Art. 21 bis 23“; Österreich lässt Art 23 (Hilfeleistung an Bahnhöfen und im Zug) auch im
  Stadtverkehr gelten, das geht über die Mindestliste hinaus und ist zulässig, weil Art 2 Abs 6 nur ein „können“ ist.
  Dass § 2 Abs 2 Art 12 nur für den Vorortverkehr ausnimmt und Art 18 Abs 3 und Kapitel V nicht ausnimmt, entspricht
  UAbs 2; von der Übergangsfrist des UAbs 3 (bis 7. Juni 2028) macht das EisbBFG keinen Gebrauch.
* **Art 2 Abs 5 und Art 10 Abs 1:** „Bis zum 7. Juni 2030 können Mitgliedstaaten festlegen, dass Artikel 10 nicht zur
  Anwendung kommt, wenn es für einen Infrastrukturbetreiber nicht technisch durchführbar ist, Echtzeitdaten im Sinne von
  Artikel 10 Absatz 1 an Eisenbahnunternehmen, Fahrkartenverkäufern, Reiseveranstaltern oder Bahnhofsbetreibern
  weiterzugeben.“ Das entspricht § 2 Abs 3 Satz 1 und dem Stichtag in § 33 Abs 6 EisbBFG; die Ausnahme betrifft nur die
  Weitergabe der Echtzeitdaten nach Art 10 Abs 1, nicht Art 10 Abs 2 (Mindestreiseinformationen).
* **Art 12 Abs 1, 3 bis 7:** Pflicht zu Durchgangsfahrkarten im Fern- und Regionalverkehr bei einem einzigen
  Eisenbahnunternehmen (Abs 1, 3); kombiniert ein Fahrkartenverkäufer oder Reiseveranstalter Fahrkarten im Rahmen einer
  einzigen geschäftlichen Transaktion auf eigene Initiative, haftet er bei verpasstem Anschluss auf Erstattung des
  Gesamtbetrags zuzüglich 75 % Entschädigung binnen 30 Tagen nach Eingang des Antrags (Abs 4 UAbs 1, Abs 7 Satz 2;
  weitergehender nationaler Schadensersatz bleibt nach Abs 4 UAbs 2 unberührt), außer bei vorheriger Information und
  Ausweisung als getrennte Beförderungsverträge „auf den Fahrkarten oder einer anderen Unterlage oder in einem
  elektronischen Format“ (Abs 5); die Beweislast für die Informationserteilung liegt beim Verkäufer (Abs 6).
* **Art 17:** „Vorbehaltlich der Bestimmungen dieses Kapitels ist die Haftung der Eisenbahnunternehmen für
  Verspätungen, verpasste Anschlüsse und Zugausfälle in Anhang I Titel IV Kapitel II geregelt.“ Dieses Kapitel ist
  Art 32 CIV; sein Abs 1 Satz 2 lautet: „Der Schadensersatz umfasst die dem Reisenden im Zusammenhang mit der
  Übernachtung und mit der Benachrichtigung der ihn erwartenden Personen entstandenen angemessenen Kosten.“ Abs 3:
  „Ob und inwieweit der Beförderer für andere als die in Absatz 1 vorgesehenen Schäden Ersatz zu leisten hat, richtet
  sich nach Landesrecht.“ **Ein Euro-Höchstbetrag steht weder in Art 17 noch in Art 32 CIV;** die 65 Euro für Taxi und
  die 100 Euro für Übernachtung kommen allein aus § 2 Abs 2 Satz 2 EisbBFG. Ein Taxi nennt Art 32 Abs 1 CIV nicht.
* **Art 18 Abs 1, 3, 4 und 5:** Erstattung oder Weiterreise ab 60 Minuten erwarteter Ankunftsverspätung (Abs 1). Werden
  dem Fahrgast die Weiterreiseoptionen „nicht binnen 100 Minuten nach der planmäßigen Abfahrtszeit des verspäteten oder
  ausgefallenen Verkehrsdienstes oder des verpassten Anschlusses mitgeteilt“, ist er nach Abs 3 UAbs 2 berechtigt, einen
  Vertrag „mit anderen Anbietern öffentlicher Verkehrsdienste mit der Eisenbahn, dem Reisebus oder dem Bus“ zu schließen;
  das Eisenbahnunternehmen „erstattet dem Fahrgast die dadurch entstandenen notwendigen, angemessenen und zumutbaren
  Kosten“. Ein Euro-Betrag steht dort nicht; ein Taxi wird bei den genannten Anbietern nicht genannt. Abs 3 UAbs 3:
  „Dieser Absatz berührt nicht die nationale Rechts- und Verwaltungsvorschriften, die Fahrgästen günstigere Bedingungen
  für die Weiterreise mit geänderter Streckenführung gewähren.“ (§ 2 Abs 2 Satz 2 EisbBFG mit Deckel und Alternativpflicht
  und § 2 Abs 4 EisbBFG zur Zuggattungsausweisung gewähren nach dem Wortlaut keine günstigeren Bedingungen im Sinn des
  UAbs 3.) Abs 3 gilt auch im Vorort- und Regionalverkehr (§ 2 Abs 2 nimmt nur Art 18 Abs 5 aus); Abs 4 betrifft
  Personen mit Behinderungen oder eingeschränkter Mobilität.
* **Art 19:** Abs 1: Die Mindestentschädigung beträgt „25 % des Preises der Fahrkarte bei einer Verspätung von 60 bis
  119 Minuten“ und „50 % des Preises der Fahrkarte ab einer Verspätung von 120 Minuten“. Abs 10 UAbs 2: „Streiks des
  Personals des Eisenbahnunternehmens, Handlungen oder Unterlassungen eines anderen Unternehmens, das dieselbe
  Eisenbahninfrastruktur nutzt, und Handlungen oder Unterlassungen der Infrastrukturbetreiber und Bahnhofsbetreiber
  fallen nicht unter die Ausnahme nach Unterabsatz 1 Buchstabe c.“ (Art 19 Abs 1 bis 4 und 7 bis 9 gelten im Vorort-
  und Regionalverkehr nach § 2 Abs 2 Satz 1 EisbBFG nicht; Abs 10 wird nicht ausgenommen.)
* **Art 20 Abs 2 Buchst. b und Abs 5:** Kostenlose Hilfeleistung ab 60 Minuten Verspätung „oder im Falle eines
  Zugausfalls“, einschließlich Hotelunterbringung und Beförderung, wenn „ein Aufenthalt von einer oder mehreren Nächten
  notwendig wird oder ein zusätzlicher Aufenthalt notwendig wird, sofern dies praktisch durchführbar ist“; „In Fällen,
  in denen ein solcher Aufenthalt aufgrund der in Artikel 19 Absatz 10 genannten Umstände erforderlich wird, kann das
  Eisenbahnunternehmen die Dauer der Unterbringung auf höchstens drei Nächte begrenzen.“ Auch hier steht kein
  Euro-Höchstbetrag; § 2 Abs 2 EisbBFG nimmt nur Art 20 Abs 4 aus, nicht Abs 2.

## Rechtsprechung

Abgefragt am 10. Dezember 2026 (`ris.py judikatur`): Die Norm `EisbBFG` und die Suchworte `EisbBFG` und
`Fahrgastrechte` ergeben beim VwGH, bei der Justiz und beim VfGH keinen Treffer. Zu §§ 1, 2, 3, 6, 10 und 33
EisbBFG liegt damit keine Entscheidung eines Höchstgerichts vor; das Modell gibt den Gesetzeswortlaut und
die einschlägigen Bestimmungen der VO (EU) 2021/782 wieder. Beim BVwG gibt es Entscheidungstexte zu § 4 EisbBFG und zu
§ 78a EisbG (siehe `EisbBFG.Entschaedigung` und `EisbBFG.Schlichtung`); sie binden nicht und tragen keinen Satz dieses
Moduls. Eine Vorlage des BVwG an den EuGH (`W282 2315826-1`, 16. 10. 2025, `ECLI:AT:BVWG:2025:W282.2315826.1.00`)
betrifft den Begriff der „Verspätung“ nach Art 3 Nr 17 VO (EU) 2021/782. Dessen Wortlaut (CELLAR, 10. Dezember 2026):
„‚Verspätung‘ die Zeitdifferenz zwischen der planmäßigen Ankunftszeit des Fahrgasts gemäß dem veröffentlichten Fahrplan
und dem Zeitpunkt seiner tatsächlichen oder erwarteten Ankunft am Zielbahnhof“; was der EuGH daraus macht, steht noch
aus.

## Befunde

* **Erstattung greift auch im Stadtverkehr, Zeitkarten-Entschädigung nicht (`stadtverkehr_ausnahmen`):**
  Im Stadtverkehr entfallen zwar wesentliche Teile der VO (EU) 2021/782 sowie die
  Zeitfahrkarten-Entschädigungen des 2. Hauptstücks (§ 3), die Erstattungsregeln des § 9 EisbBFG
  bleiben jedoch über § 6 Satz 2 anwendbar.
* **Vorortverkehr ohne Art 12, Regionalverkehr mit Art 12 (`durchgangsfahrkarte_vorort_vs_regional`,
  `art12_kombination_75_prozent_beispiel`):** Durchgangsfahrkarten nach Art. 12 VO (EU) 2021/782 sind nach
  § 2 Abs 2 Satz 1 nur im Vorortverkehr ausgenommen, im Regional- und Fernverkehr dagegen anwendbar —
  einschließlich der 75-%-Entschädigung bei eigeninitiativer Kombination durch Verkäufer oder
  Reiseveranstalter (Art. 12 Abs. 4), sofern keine Ausweisung als getrennte Verträge erfolgte (Abs. 5).
* **Taxi- (65 Euro) und Hoteldeckel (100 Euro) aus § 2 Abs 2 EisbBFG vs. Personen mit Behinderung
  (`vorort_regional_kostendeckel`, `prm_ohne_kostendeckel`, `prm_nie_schlechter_als_nicht_prm`,
  `taxi_deckel_grenze`, `hotel_deckel_grenze`, `prm_alternativpflicht_lesarten_divergenz`):** Im Vorort-
  und Regionalverkehr kappt § 2 Abs 2 Satz 2 notwendige Taxi- bzw. Übernachtungskosten bei 6 500 bzw.
  10 000 Cent (ein nationaler Deckel, nicht Teil von Art. 17 VO); für Personen mit Behinderung oder
  eingeschränkter Mobilität (PRM) sind nach Satz 3 auch notwendige Kosten über diesen Höchstbeträgen zu
  ersetzen. Greift Satz 3 nicht, bleibt für PRM jedenfalls der gedeckelte Anspruch nach Satz 2 erhalten,
  sodass PRM nie schlechter gestellt sind als Nicht-PRM (`prm_nie_schlechter_als_nicht_prm`). Ob die
  Vorrangpflicht für zumutbare alternative öffentliche Verkehrsmittel aus Satz 2 auch für Satz 3 gilt oder
  Satz 3 eigenständig allein an die Notwendigkeit anknüpft, bleibt im Wortlaut offen und ist als
  Lesartenpaar (`PrmAlternativpflichtLesart`) modelliert; im Stadt- und Fernverkehr liefert das Modell für
  § 2 Abs 2 `.nichtGeregelt` (`kosten_nicht_geregelt`).
* **Drei-Nächte-Deckel bei Hilfeleistung (Art 20 Abs 2 Buchst. b VO (EU) 2021/782,
  `art20_hotel_drei_naechte_grenze`, `art20_hotel_deckel_hoechstens_drei`):** Außerhalb des Stadtverkehrs
  greift die kostenlose Hotelunterbringung ab 60 Minuten Verspätung oder bei Zugausfall, sofern ein Aufenthalt
  von einer oder mehreren Nächten oder ein zusätzlicher Aufenthalt notwendig und praktisch durchführbar wird
  (Art 20 Abs 2 Buchst. b; als `Grundlagen.Wertung.Wertung` modelliert); das Eisenbahnunternehmen darf sie auf
  höchstens drei Nächte begrenzen, wenn der Aufenthalt wegen der in Art 19 Abs 10 genannten Umstände erforderlich
  wird (ebenfalls `Wertung`); ohne solche Umstände kennt Art 20 Abs 2 Buchst. b keine starre Nächtegrenze.
* **Selbstvornahme nach 100 Minuten (Art 18 Abs 1 und Abs 3 UAbs 2 VO (EU) 2021/782,
  `art18_selbstvornahme_100min_grenze`):** Ist vernünftigerweise von mindestens 60 Minuten
  Ankunftsverspätung auszugehen (Art 18 Abs 1) und werden dem Fahrgast außerhalb des Stadtverkehrs binnen
  100 Minuten nach planmäßiger Abfahrt keine Optionen für die Weiterreise mitgeteilt, darf er selbst
  Verträge mit anderen öffentlichen Bahn-, Reisebus- oder Busanbietern schließen (59 vs. 60 Min. erwartete
  Verspätung; 99 vs. 100 Min. Wartezeit).
* **Befristete Echtzeitdaten-Ausnahme bis 7. Juni 2030 (`echtzeit_ausnahme_ablauf_grenze`):** Bis
  einschließlich 7. Juni 2030 darf ein Eisenbahninfrastrukturunternehmen bei technischer
  Undurchführbarkeit von Art 10 Abs 1 VO (EU) 2021/782 abweichen; ab 8. Juni 2030 tritt § 2 Abs 3
  außer Kraft (§ 33 Abs 6 EisbBFG, Art 2 Abs 5 VO, künftige Fassung `NOR40263468`).

## Wertungen

Die unbestimmten Rechtsbegriffe Erfüllung der Alternativpflicht / Erforderlichkeit nach § 2 Abs 2 Satz 2,
Notwendigkeit der Mehrkosten für PRM nach § 2 Abs 2 Satz 3 sowie Notwendigkeit/praktische Durchführbarkeit der
Übernachtung und Vorliegen von Art-19-Abs-10-Umständen nach Art 20 Abs 2 Buchst. b VO (EU) 2021/782 werden als
`Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) ohne stille Voreinstellung geführt; die Ergebnistypen
`ZusatzkostenErgebnis` und `HotelNaechteErgebnis` tragen dafür eigene Offen-Ausgänge (`.wertungOffen`) neben den
Unanwendbarkeitsausgängen (`.nichtGeregelt`, `.nichtAnwendbarStadtverkehr`).

**Annahmen:** (1) Beträge in ganzen Cent (`Nat`), Stichtage über `AVG.Fristen.tagNr`. (2) Ob
alternative öffentliche Verkehrsmittel (insbesondere barrierefrei für PRM, Art 18 Abs 4 und Art 20
Abs 5 VO (EU) 2021/782) zumutbar sind, ob Taxi oder Hotel „erforderlich“ bzw. für PRM „notwendig“ waren,
ob ein Hotelaufenthalt nach Art 20 Abs 2 Buchst. b notwendig und praktisch durchführbar ist und ob Echtzeitdaten
technisch undurchführbar sind, sind Parameter (`Wertung` für die Wertungen in `erstattbareZusatzkostenCentNach`,
`erstattbareZusatzkostenCent` und `erstattbareHotelNaechteArt20`). (3) **Lesarten zu § 2 Abs 2 Satz 2–3
(PRM-Alternativpflicht):** `erstattbareZusatzkostenCent` folgt der engen Lesart
(`PrmAlternativpflichtLesart.alternativpflichtAuchFuerPrm`): Satz 3 hebt nur die Höchstbeträge auf, nicht
die Pflicht zur vorrangigen Benützung zumutbarer Alternativen; fehlt die Erforderlichkeit (`.nein`), ergibt sich
`.betragCent 0` (das Gesetz nennt die Rechtsfolge eines Pflichtverstoßes nicht ausdrücklich), bei `.offen`
`.wertungOffen`. Die Gegenlesart (`PrmAlternativpflichtLesart.satz3EigenstaendigNotwendig`) liest Satz 3 als
eigenständigen Maßstab der Notwendigkeit für PRM, sodass notwendige PRM-Kosten unabhängig von allgemeinen
öffentlichen Alternativen ersetzt werden (`prm_alternativpflicht_lesarten_divergenz`). (4) **Ehrliche
Ergebnistypen; Herkunft der Deckel:** Die Höchstbeträge von 65 und 100 Euro stehen nicht in der VO (siehe
Art 17 und Art 32 CIV im Kopf), sondern allein in § 2 Abs 2 Satz 2; ob eine solche Teilausnahme „insofern“ von
Art 17 von der Option des Art 2 Abs 6 gedeckt ist, sagt der Wortlaut der VO nicht ausdrücklich (nicht beurteilt).
Im Stadtverkehr gilt Art 17 der VO nicht (§ 2 Abs 1 nennt ihn nicht unter den weitergeltenden Bestimmungen), im
Fernverkehr regelt § 2 Abs 2 nichts (dort greift unmittelbar Art 17 iVm Art 32 CIV sowie Art 20 Abs 2 der VO);
`erstattbareZusatzkostenCent` liefert dort `.nichtGeregelt`, nicht „voller Ersatz“. (5) **Anwendungsvorrang:**
Die Abschnitte der §§ 6 und 10 gelten nur, „soweit nicht die Bestimmungen der Verordnung (EU) 2021/782 anzuwenden
sind“; das Modell prüft diesen Vorbehalt nicht selbst (`zeitfahrkartenGelten`, `erstattungGilt` und
`abschnitt2Gilt` sagen nur, ob das EisbBFG den Bereich erfasst); wo die VO gilt, entscheidet `euBestimmungGilt`.
(6) **Definitionssätze:** `stadtverkehr_ausnahmen`, `durchgangsfahrkarte_vorort_vs_regional`,
`prm_ohne_kostendeckel`, `kein_ersatz_ohne_erforderlichkeit`, `nicht_prm_lesarten_immer_einig` und
`kosten_nicht_geregelt` entfalten nur die Definitionen und zeigen die Zuordnung zum Wortlaut; die Grenzsätze
(`taxi_deckel_grenze`, `hotel_deckel_grenze`, `echtzeit_ausnahme_ablauf_grenze`,
`art20_hotel_drei_naechte_grenze`, `art18_selbstvornahme_100min_grenze`) prüfen die Schwellen an beiden Seiten.
Die Stichtage 7. und 8. Juni 2030 folgen dem Wortlaut („tritt mit Ablauf des 7. Juni 2030 außer Kraft“, § 33 Abs 6).

## Nicht modelliert

* Nicht vernetzte Nebenbahnen außerhalb des 2. Abschnitts des 3. Hauptstücks (§ 10 EisbBFG) und
  Schienenersatzverkehr im Einzelnen.
* Die materiellen Haftungsbefreiungen des Art 32 Abs 2 CIV (Anhang I Titel IV Kapitel II), die praktische
  Durchführbarkeit der Hotelunterbringung (Art 20 Abs 2 Buchst. b), die Notwendigkeit, Angemessenheit und
  Zumutbarkeit der Selbstvornahmekosten (Art 18 Abs 3 UAbs 2), das Verhältnis zwischen dem Drei-Nächte-Deckel
  des Art 20 Abs 2 Buchst. b VO und dem 100-Euro-Deckel des § 2 Abs 2 Satz 2 EisbBFG im Vorort- und
  Regionalverkehr sowie die Angemessenheit einzelner Hilfeleistungen (Mahlzeiten/Erfrischungen nach Art 20 Abs 2
  Buchst. a, Beförderung vom blockierten Zug nach Buchst. c). Die Fahrpreisentschädigung bei Verspätung nach
  Art 19 VO (EU) 2021/782 ist in `EisbBFG.Entschaedigung` modelliert.
* Die Überprüfung durch die Schienen-Control GmbH nach § 2 Abs 3 Satz 2 und 3 EisbBFG und die
  Ausweisung des Vorort- und Regionalverkehrs mit der Zuggattungsbezeichnung (§ 2 Abs 4 EisbBFG); die
  Verkehrsart (`Verkehrsart`) ist ein Parameter nach dem Hauptzweck des Verkehrs (§ 2 Abs 5).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbBFG.Geltung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung

/-- Art der Schienenstrecke (§§ 1, 3, 6, 10 EisbBFG). -/
inductive Streckenart where
  | hauptbahn
  | vernetzteNebenbahn
  | nichtVernetzteNebenbahn
  deriving DecidableEq, Repr

/-- Verkehrsart im Eisenbahnpersonenverkehr (§ 2 Abs 1, 2 und 5 EisbBFG). -/
inductive Verkehrsart where
  /-- Stadtverkehr (§ 2 Abs 5 Satz 1): Verkehrsbedarf eines Stadtgebietes. -/
  | stadtverkehr
  /-- Vorortverkehr (§ 2 Abs 5 Satz 2): Stadtgebiet und Umland. -/
  | vorortverkehr
  /-- Regionalverkehr (§ 2 Abs 5 Satz 3): Verkehrsbedürfnisse einer Region. -/
  | regionalverkehr
  /-- Sonstiger Personenverkehr (Fernverkehr). -/
  | fernverkehr
  deriving DecidableEq, Repr

/-- Prüft, ob eine Hauptbahn oder vernetzte Nebenbahn vorliegt (§§ 1, 3, 6 EisbBFG). -/
def istHauptOderVernetzt : Streckenart → Bool
  | .hauptbahn => true
  | .vernetzteNebenbahn => true
  | .nichtVernetzteNebenbahn => false

/-- Ausgewählte Bestimmungen der VO (EU) 2021/782 zur Prüfung gegen § 2 Abs 1 und 2 EisbBFG
    (verifiziert am amtlichen deutschen Wortlaut, ABl. L 172 vom 17.05.2021, S. 1). -/
inductive EuBestimmung where
  /-- Art. 5, 11, 13, 14, 21–23, 27, 28 (auch im Stadtverkehr anwendbar, § 2 Abs 1 EisbBFG; Art 2 Abs 8
      UAbs 1 VO nennt Art 23 nicht, das EisbBFG lässt ihn darüber hinaus weitergelten). -/
  | stadtverkehrKern
  /-- Art. 12 Durchgangsfahrkarten (§ 2 Abs 2 Satz 1: im Stadt- und Vorortverkehr ausgenommen;
      im Regional- und Fernverkehr anwendbar im Einklang mit Art. 2 Abs. 8 UAbs. 2 VO). -/
  | art12Durchgangsfahrkarte
  /-- Art. 18 Abs. 5, Art. 19 Abs. 1–4 und 7–9, Art. 20 Abs. 4 sowie Art. 29 Abs. 1–2
      (§ 2 Abs 2 Satz 1: im Stadt-, Vorort- und Regionalverkehr ausgenommen). -/
  | vorortRegionalAusgenommen
  /-- Art. 17 Verspätungshaftung (verweist auf Anhang I Titel IV Kapitel II, Art 32 CIV: „angemessene Kosten“,
      kein Euro-Betrag, am Wortlaut aus CELLAR geprüft) mit nationaler Deckelung nach § 2 Abs 2 Satz 2–3
      EisbBFG im Vorort- und Regionalverkehr; die 65 und 100 Euro stammen aus dem EisbBFG, nicht aus der VO. -/
  | art17Haftung
  /-- Sonstige Bestimmungen der VO (EU) 2021/782 (u. a. Art. 18 Abs. 1–4, Art. 20 Abs. 1–3 und 5)
      auf Haupt- und vernetzten Nebenbahnen (außerhalb des Stadtverkehrs anwendbar). -/
  | sonstigeVo
  deriving DecidableEq, Repr

/-- §§ 1, 2 Abs 1–2 EisbBFG: Gilt die EU-Bestimmung auf der jeweiligen Strecke und Verkehrsart? -/
def euBestimmungGilt (st : Streckenart) (va : Verkehrsart) (b : EuBestimmung) : Bool :=
  if !istHauptOderVernetzt st then false
  else match va with
    | .stadtverkehr => b == .stadtverkehrKern
    | .vorortverkehr => b != .art12Durchgangsfahrkarte && b != .vorortRegionalAusgenommen
    | .regionalverkehr => b != .vorortRegionalAusgenommen
    | .fernverkehr => true

/-- §§ 3 und 6 EisbBFG: Erfasst das EisbBFG das 2. Hauptstück (Zeitfahrkarten, §§ 4–5) und den
    1. Abschnitt des 3. Hauptstücks (§§ 6–9, außer § 9 im Stadtverkehr)? Gilt auf Haupt- und vernetzten
    Nebenbahnen außerhalb des Stadtverkehrs; im Vorortverkehr gilt es also. Der Vorbehalt „soweit nicht die
    Bestimmungen der Verordnung (EU) 2021/782 anzuwenden sind“ (§ 6 Satz 1) ist nicht geprüft. -/
def zeitfahrkartenGelten (st : Streckenart) (va : Verkehrsart) : Bool :=
  istHauptOderVernetzt st && va != .stadtverkehr

/-- § 6 Satz 2 EisbBFG: Die Erstattung nach § 9 gilt auch im Stadtverkehr auf Haupt- und vernetzten
    Nebenbahnen. -/
def erstattungGilt (st : Streckenart) : Bool :=
  istHauptOderVernetzt st

/-- § 10 EisbBFG: Der 2. Abschnitt (§§ 10–21, darunter §§ 15, 19, 20) gilt auf Hauptbahnen und allen
    Nebenbahnen, auch den nicht vernetzten; der Wert `true` für jede Streckenart ist also die Aussage des
    Gesetzes (Definitionssatz). Der Vorbehalt „soweit nicht die Bestimmungen der Verordnung (EU) 2021/782 anzuwenden sind“
    ist nicht geprüft. -/
def abschnitt2Gilt (_st : Streckenart) : Bool :=
  true

/-- Art der Zusatzkosten nach § 2 Abs 2 Satz 2 EisbBFG. -/
inductive Zusatzkostenart where
  | taxi
  | uebernachtung
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Satz 2–3 EisbBFG: Höchstbetrag der Entschädigung bei erforderlicher Taxibenützung
    (6 500 Cent) oder Übernachtung (10 000 Cent) im Vorort- und Regionalverkehr; für Personen mit
    Behinderung oder eingeschränkter Mobilität (`prm = true`) entfällt der Höchstbetrag. `none` heißt nur:
    § 2 Abs 2 setzt keinen Höchstbetrag; in anderen Verkehrsarten gilt § 2 Abs 2 nicht (dort gelten
    unmittelbar Art. 17 iVm Art. 32 CIV sowie Art. 20 Abs. 2 VO (EU) 2021/782). -/
def kostenDeckelCent (va : Verkehrsart) (prm : Bool) (art : Zusatzkostenart) : Option Nat :=
  if prm then none
  else match va with
    | .vorortverkehr | .regionalverkehr =>
      match art with
      | .taxi => some 6500
      | .uebernachtung => some 10000
    | _ => none

/-- Lesarten zum Verhältnis von § 2 Abs 2 Satz 2 (Pflicht zur vorrangigen Benützung zumutbarer
    alternativer öffentlicher Verkehrsmittel) und Satz 3 (Ersatz notwendiger Mehrkosten für Personen mit
    Behinderung oder eingeschränkter Mobilität, PRM). Rechtsprechung im RIS: keine gefunden. -/
inductive PrmAlternativpflichtLesart where
  /-- Enge Wortlautlesart: Satz 3 hebt nur die Höchstbeträge (65/100 Euro) auf; die Pflicht aus Satz 2,
      vorrangig zumutbare Alternativen zu benützen, gilt auch für PRM. -/
  | alternativpflichtAuchFuerPrm
  /-- Eigenständige Notwendigkeitslesart: Satz 3 stellt für PRM allein darauf ab, dass die Kosten
      notwendig waren, ohne Sperrwirkung allgemeiner öffentlicher Alternativen nach Satz 2. -/
  | satz3EigenstaendigNotwendig
  deriving DecidableEq, Repr

/-- Ergebnis der Zusatzkostenprüfung nach § 2 Abs 2 Satz 2–3 EisbBFG (ehrlicher Ergebnistyp mit
    Offen-Ausgang für unentschiedene Wertungen nach `Grundlagen.Wertung.Wertung`). -/
inductive ZusatzkostenErgebnis where
  /-- Feststehender ersatzfähiger Betrag in Cent (einschließlich `0` bei verneinter Erforderlichkeit). -/
  | betragCent (cent : Nat)
  /-- Eine entscheidungserhebliche Wertung (Alternativpflicht/Erforderlichkeit oder PRM-Notwendigkeit) ist
      noch offen (`Wertung.offen`). -/
  | wertungOffen
  /-- Im Stadt- und Fernverkehr regelt § 2 Abs 2 EisbBFG nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Satz 2–3 EisbBFG mit ausdrücklicher Lesart (`PrmAlternativpflichtLesart`) und expliziten
    Wertungen (`Grundlagen.Wertung.Wertung`): `alternativpflichtErfuellt` bewertet, ob keine zumutbare
    öffentliche Alternative bestand bzw. diese vorrangig benützt wurde (Satz 2); `prmNotwendig` bewertet, ob
    die Kosten für eine Person mit Behinderung oder eingeschränkter Mobilität notwendig waren (Satz 3).
    Satz 3 erweitert den Ersatz für PRM über die Höchstbeträge hinaus; greift Satz 3 nicht (`.nein`), fällt
    die Berechnung auf den gedeckelten Satz-2-Anspruch zurück, sodass PRM nie schlechter gestellt sind als
    Nicht-PRM. Bleibt eine entscheidungserhebliche Wertung `.offen`, liefert das Modell `.wertungOffen`; im
    Stadt- und Fernverkehr liefert es unabhängig von den Wertungen `.nichtGeregelt`. -/
def erstattbareZusatzkostenCentNach (l : PrmAlternativpflichtLesart) (va : Verkehrsart)
    (prm : Bool) (alternativpflichtErfuellt prmNotwendig : Wertung) (art : Zusatzkostenart)
    (aufwandCent : Nat) : ZusatzkostenErgebnis :=
  match va with
  | .vorortverkehr | .regionalverkehr =>
    let cap : Nat := match art with
      | .taxi => 6500
      | .uebernachtung => 10000
    let satz2 : ZusatzkostenErgebnis := match alternativpflichtErfuellt with
      | .ja => .betragCent (Nat.min aufwandCent cap)
      | .nein => .betragCent 0
      | .offen => .wertungOffen
    if !prm then satz2
    else match l with
      | .alternativpflichtAuchFuerPrm =>
        match alternativpflichtErfuellt with
        | .nein => .betragCent 0
        | .offen => .wertungOffen
        | .ja =>
          match prmNotwendig with
          | .ja => .betragCent aufwandCent
          | .nein => .betragCent (Nat.min aufwandCent cap)
          | .offen => if aufwandCent ≤ cap then .betragCent aufwandCent else .wertungOffen
      | .satz3EigenstaendigNotwendig =>
        match prmNotwendig with
        | .ja => .betragCent aufwandCent
        | .nein => satz2
        | .offen => .wertungOffen
  | .stadtverkehr | .fernverkehr => .nichtGeregelt

/-- § 2 Abs 2 Satz 2–3 EisbBFG: Ersatzfähiger Betrag in Cent für Taxi oder Übernachtung bei Zugausfall
    oder Verspätung nach der engen Lesart (`PrmAlternativpflichtLesart.alternativpflichtAuchFuerPrm`,
    wobei `erforderlich : Wertung` sowohl die Erfüllung der Alternativpflicht nach Satz 2 als auch die
    Notwendigkeit nach Satz 3 abbildet). Bei `.offen` liefert die Funktion im Vorort- und Regionalverkehr
    `.wertungOffen`, im Stadt- und Fernverkehr `.nichtGeregelt`. -/
def erstattbareZusatzkostenCent (va : Verkehrsart) (prm : Bool) (erforderlich : Wertung)
    (art : Zusatzkostenart) (aufwandCent : Nat) : ZusatzkostenErgebnis :=
  erstattbareZusatzkostenCentNach .alternativpflichtAuchFuerPrm va prm erforderlich erforderlich art aufwandCent

/-- Ergebnis der Hotelunterbringungs-Prüfung nach Art 20 Abs 2 Buchst. b VO (EU) 2021/782 (ehrlicher
    Ergebnistyp mit Offen-Ausgang für unentschiedene Wertungen). -/
inductive HotelNaechteErgebnis where
  /-- Feststehende Anzahl zu gewährender Hotelnächte (`0`, wenn kein Auslöser oder kein Aufenthalt notwendig). -/
  | naechte (anzahl : Nat)
  /-- Eine entscheidungserhebliche Wertung (Notwendigkeit/praktische Durchführbarkeit des Aufenthalts oder
      Vorliegen von Umständen nach Art 19 Abs 10 bei Begrenzung über 3 Nächte hinaus) ist offen. -/
  | wertungOffen
  /-- Im Stadtverkehr ist Art 20 VO (EU) 2021/782 nach § 2 Abs 1 EisbBFG ausgenommen. -/
  | nichtAnwendbarStadtverkehr
  deriving DecidableEq, Repr

/-- Art 20 Abs 2 Buchst. b VO (EU) 2021/782 (iVm § 2 Abs 1–2 EisbBFG): Kostenlose Hotelunterbringung ab
    60 Minuten Verspätung oder bei Zugausfall, **sofern** ein Aufenthalt von einer oder mehreren Nächten oder
    ein zusätzlicher Aufenthalt notwendig und praktisch durchführbar wird
    (`aufenthaltNotwendigUndDurchfuehrbar : Wertung`), mit Begrenzung auf höchstens drei Nächte, wenn der
    Aufenthalt aufgrund der in Art 19 Abs 10 genannten Umstände (`aussergewoehnlicheUmstaendeArt19Abs10 :
    Wertung`) erforderlich wird und das Eisenbahnunternehmen von der Begrenzung Gebrauch macht
    (`begrenzungAngewandt = true`). Im Stadtverkehr gilt Art 20 nicht (`.nichtAnwendbarStadtverkehr`); im
    Vorort- und Regionalverkehr nimmt § 2 Abs 2 Satz 1 nur Art 20 Abs 4 aus, sodass Art 20 Abs 2 gilt. -/
def erstattbareHotelNaechteArt20 (va : Verkehrsart)
    (verspaetungMin : Nat) (zugausfall : Bool)
    (aufenthaltNotwendigUndDurchfuehrbar : Wertung)
    (aussergewoehnlicheUmstaendeArt19Abs10 : Wertung)
    (begrenzungAngewandt : Bool)
    (notwendigeNaechte : Nat) : HotelNaechteErgebnis :=
  match va with
  | .stadtverkehr => .nichtAnwendbarStadtverkehr
  | .vorortverkehr | .regionalverkehr | .fernverkehr =>
    if !zugausfall && verspaetungMin < 60 then .naechte 0
    else match aufenthaltNotwendigUndDurchfuehrbar with
      | .nein => .naechte 0
      | .offen => if notwendigeNaechte = 0 then .naechte 0 else .wertungOffen
      | .ja =>
        if !begrenzungAngewandt || notwendigeNaechte ≤ 3 then .naechte notwendigeNaechte
        else match aussergewoehnlicheUmstaendeArt19Abs10 with
          | .ja => .naechte 3
          | .nein => .naechte notwendigeNaechte
          | .offen => .wertungOffen

/-- Art. 18 Abs. 1 und Abs. 3 UAbs. 2 VO (EU) 2021/782 (iVm §§ 1, 2 Abs 1–2 EisbBFG): Muss bei Abfahrt,
    verpasstem Anschluss oder Zugausfall vernünftigerweise von mindestens 60 Minuten Ankunftsverspätung am
    Zielort ausgegangen werden (Abs. 1) und werden dem Fahrgast die verfügbaren Optionen für eine Weiterreise
    mit geänderter Streckenführung nicht binnen 100 Minuten nach der planmäßigen Abfahrtszeit mitgeteilt
    (Abs. 3 UAbs. 2), darf er selbst Verträge mit anderen Anbietern öffentlicher Verkehrsdienste mit
    Eisenbahn, Reisebus oder Bus schließen. Gilt auf Haupt- und vernetzten Nebenbahnen außerhalb des
    Stadtverkehrs (§ 2 Abs 2 nimmt nur Art. 18 Abs. 5 aus, nicht Abs. 3); sonst `none`.
    **Lesart (Grenzwert):** „nicht binnen 100 Minuten“ ist als „100 Minuten oder mehr ohne Mitteilung“
    (`100 ≤ wartezeitMinOhneMitteilung`) gelesen; ob bei genau 100 Minuten noch „binnen“ vorliegt, ist
    Auslegungsfrage. `wartezeitMinOhneMitteilung` zählt ab der planmäßigen Abfahrtszeit. -/
def selbstvornahmeArt18Abs3Zulaessig (st : Streckenart) (va : Verkehrsart)
    (erwarteteAnkunftsverspaetungMin wartezeitMinOhneMitteilung : Nat) : Option Bool :=
  if !istHauptOderVernetzt st || va == .stadtverkehr then none
  else some (decide (60 ≤ erwarteteAnkunftsverspaetungMin ∧ 100 ≤ wartezeitMinOhneMitteilung))

/-- Art. 12 Abs. 4 und 5 VO (EU) 2021/782 (iVm § 2 Abs 1–2 EisbBFG): Kombiniert ein Fahrkartenverkäufer
    oder Reiseveranstalter Fahrkarten im Rahmen einer einzigen geschäftlichen Transaktion auf eigene
    Initiative, haftet er bei Anschlussversäumnis auf Erstattung des Gesamtbetrags zuzüglich 75 %
    Entschädigung (auf ganze Cent abgerundet), sofern nicht nach Abs. 5 als getrennte Beförderungsverträge
    ausgewiesen und vorab informiert. Gilt im Regional- und Fernverkehr; im Stadt- und Vorortverkehr ist
    Art. 12 ausgenommen (`none`). -/
def kombinationHaftungArt12Abs4Cent (va : Verkehrsart) (gesamtpreisCent : Nat)
    (getrenntAusgewiesenUndInformiert : Bool) : Option Nat :=
  match va with
  | .regionalverkehr | .fernverkehr =>
    if getrenntAusgewiesenUndInformiert then some 0
    else some (gesamtpreisCent + gesamtpreisCent * 75 / 100)
  | .stadtverkehr | .vorortverkehr => none

/-- § 2 Abs 3 iVm § 33 Abs 6 EisbBFG und Art. 2 Abs. 5 VO (EU) 2021/782: Gilt die Ausnahme für
    Echtzeitdaten (Art. 10 VO (EU) 2021/782) bei technischer Undurchführbarkeit noch am Stichtag? Bis
    Ablauf des 7. Juni 2030 ja (`NOR40263467`), ab 8. Juni 2030 nicht mehr (`NOR40263468`). -/
def echtzeitAusnahmeGilt (stichtag : Tag) (technischUndurchfuehrbar : Bool) : Bool :=
  technischUndurchfuehrbar && decide (stichtag ≤ tagNr 2030 6 7)

/-- Befund (§§ 2 Abs 1, 3, 6 Satz 2; Definitionssatz, ausgewiesen: entfaltet die Definitionen): Im
    Stadtverkehr entfallen Zeitfahrkarten-Entschädigungen (§ 3) und Art. 12 der VO (Durchgangsfahrkarten;
    Art. 17 ist nicht Gegenstand dieses Satzes), die Erstattung nach
    § 9 EisbBFG gilt jedoch weiter. -/
theorem stadtverkehr_ausnahmen (st : Streckenart) (h : istHauptOderVernetzt st = true) :
    zeitfahrkartenGelten st .stadtverkehr = false ∧
    euBestimmungGilt st .stadtverkehr .art12Durchgangsfahrkarte = false ∧
    euBestimmungGilt st .stadtverkehr .stadtverkehrKern = true ∧
    erstattungGilt st = true := by
  simp [zeitfahrkartenGelten, euBestimmungGilt, erstattungGilt, h]

/-- Befund (§ 2 Abs 2 Satz 1; Definitionssatz, ausgewiesen): Durchgangsfahrkarten (Art. 12) gelten im
    Regionalverkehr, im Vorortverkehr dagegen nicht. -/
theorem durchgangsfahrkarte_vorort_vs_regional :
    euBestimmungGilt .hauptbahn .vorortverkehr .art12Durchgangsfahrkarte = false ∧
    euBestimmungGilt .hauptbahn .regionalverkehr .art12Durchgangsfahrkarte = true := by
  decide

/-- Befund (Art. 12 Abs. 4–5 VO (EU) 2021/782 iVm § 2 Abs 2 EisbBFG): Rechenbeispiel für die Haftung auf
    Erstattung zuzüglich 75 % Entschädigung bei eigeninitiativer Kombination (100 Euro → 175 Euro im
    Regionalverkehr, `some 0` bei Ausweisung nach Abs. 5, `none` im Vorortverkehr). -/
theorem art12_kombination_75_prozent_beispiel :
    kombinationHaftungArt12Abs4Cent .regionalverkehr 10000 false = some 17500 ∧
    kombinationHaftungArt12Abs4Cent .regionalverkehr 10000 true = some 0 ∧
    kombinationHaftungArt12Abs4Cent .vorortverkehr 10000 false = none := by
  decide

/-- Befund (§ 2 Abs 2 Satz 2): Im Vorort- und Regionalverkehr ist jeder feststehende ersatzfähige Betrag für
    Taxi nie höher als 65 Euro und für Übernachtung nie höher als 100 Euro (ohne PRM, für jede Wertung
    `erf : Wertung`). -/
theorem vorort_regional_kostendeckel (va : Verkehrsart) (erf : Wertung) (aufwand : Nat)
    (hva : va = .vorortverkehr ∨ va = .regionalverkehr) :
    (∀ t, erstattbareZusatzkostenCent va false erf .taxi aufwand = .betragCent t → t ≤ 6500) ∧
    (∀ t, erstattbareZusatzkostenCent va false erf .uebernachtung aufwand = .betragCent t → t ≤ 10000) := by
  rcases hva with rfl | rfl <;> cases erf <;>
    simp [erstattbareZusatzkostenCent, erstattbareZusatzkostenCentNach] <;>
    first | exact ⟨Nat.min_le_right _ _, Nat.min_le_right _ _⟩ | (intro t h; omega)

/-- § 2 Abs 2 Satz 2: Beidseitige Grenzabsicherung für den 65-Euro-Taxideckel (6 500 vs 6 501 Cent;
    Wertung: Erforderlichkeit mit `.ja` angenommen; bei `.offen` ergibt sich `.wertungOffen`). -/
theorem taxi_deckel_grenze :
    erstattbareZusatzkostenCent .regionalverkehr false .ja .taxi 6500 = .betragCent 6500 ∧
    erstattbareZusatzkostenCent .regionalverkehr false .ja .taxi 6501 = .betragCent 6500 ∧
    erstattbareZusatzkostenCent .regionalverkehr false .offen .taxi 6501 = .wertungOffen := by
  decide

/-- § 2 Abs 2 Satz 2: Beidseitige Grenzabsicherung für den 100-Euro-Hoteldeckel (10 000 vs 10 001 Cent;
    Wertung: Erforderlichkeit mit `.ja` angenommen). -/
theorem hotel_deckel_grenze :
    erstattbareZusatzkostenCent .vorortverkehr false .ja .uebernachtung 10000 = .betragCent 10000 ∧
    erstattbareZusatzkostenCent .vorortverkehr false .ja .uebernachtung 10001 = .betragCent 10000 := by
  decide

/-- Befund (§ 2 Abs 2 Satz 3; Definitionssatz, ausgewiesen): Personen mit Behinderung oder eingeschränkter
    Mobilität erhalten im Vorort- und Regionalverkehr auch notwendige Kosten über 65 bzw. 100 Euro voll
    ersetzt, sofern die Taxibenützung oder Übernachtung erforderlich war (Wertung `.ja`). -/
theorem prm_ohne_kostendeckel (va : Verkehrsart) (art : Zusatzkostenart) (aufwand : Nat)
    (hva : va = .vorortverkehr ∨ va = .regionalverkehr) :
    erstattbareZusatzkostenCent va true .ja art aufwand = .betragCent aufwand := by
  rcases hva with rfl | rfl <;> cases art <;>
    simp [erstattbareZusatzkostenCent, erstattbareZusatzkostenCentNach]

/-- Lesart (Annahme 3; Definitionssatz, ausgewiesen): Ohne Erforderlichkeit (Wertung `.nein`) gibt es nach
    der engen Lesart im Vorort- und Regionalverkehr keinen Ersatz, auch nicht für Personen mit eingeschränkter
    Mobilität. -/
theorem kein_ersatz_ohne_erforderlichkeit (va : Verkehrsart) (prm : Bool) (art : Zusatzkostenart)
    (aufwand : Nat) (hva : va = .vorortverkehr ∨ va = .regionalverkehr) :
    erstattbareZusatzkostenCent va prm .nein art aufwand = .betragCent 0 := by
  rcases hva with rfl | rfl <;> cases prm <;>
    simp [erstattbareZusatzkostenCent, erstattbareZusatzkostenCentNach]

/-- Befund (§ 2 Abs 2 Satz 2–3, Lesartenvergleich): Bestand eine allgemeine öffentliche Alternative
    (`alternativpflichtErfuellt = .nein`, Wertung), waren die Taxikosten für eine PRM aber notwendig
    (`prmNotwendig = .ja`, Wertung), trennen sich die beiden Lesarten: die enge Lesart liefert
    `.betragCent 0`, die eigenständige Notwendigkeitslesart `.betragCent 12000` (selbst bei
    `alternativpflichtErfuellt = .offen`). -/
theorem prm_alternativpflicht_lesarten_divergenz :
    erstattbareZusatzkostenCentNach .alternativpflichtAuchFuerPrm .regionalverkehr true .nein .ja .taxi 12000
      = .betragCent 0 ∧
    erstattbareZusatzkostenCentNach .satz3EigenstaendigNotwendig .regionalverkehr true .nein .ja .taxi 12000
      = .betragCent 12000 ∧
    erstattbareZusatzkostenCentNach .satz3EigenstaendigNotwendig .regionalverkehr true .offen .ja .taxi 12000
      = .betragCent 12000 := by
  decide

/-- Befund (§ 2 Abs 2 Satz 2–3 EisbBFG): Eine Person mit Behinderung oder eingeschränkter Mobilität erhält
    im Vorort- und Regionalverkehr unter beiden Lesarten nie weniger Ersatz als ein Fahrgast ohne Behinderung
    bei sonst gleichem Sachverhalt (greift Satz 3 nicht, bleibt jedenfalls der gedeckelte Satz-2-Anspruch
    erhalten). -/
theorem prm_nie_schlechter_als_nicht_prm (l : PrmAlternativpflichtLesart) (va : Verkehrsart)
    (alt prmNotw : Wertung) (art : Zusatzkostenart) (aufwand bNichtPrm bPrm : Nat)
    (h1 : erstattbareZusatzkostenCentNach l va false alt prmNotw art aufwand = .betragCent bNichtPrm)
    (h2 : erstattbareZusatzkostenCentNach l va true alt prmNotw art aufwand = .betragCent bPrm) :
    bNichtPrm ≤ bPrm := by
  cases va <;> cases l <;> cases alt <;> cases prmNotw <;> cases art <;>
    simp [erstattbareZusatzkostenCentNach] at h1 h2 <;>
    (try split at h2) <;>
    (try simp at h2) <;>
    subst_vars <;>
    first | exact Nat.le_refl _ | exact Nat.zero_le _ | exact Nat.min_le_left _ _

/-- Befund (§ 2 Abs 2 Satz 2–3; Definitionssatz, ausgewiesen): Für Fahrgäste ohne Behinderung oder
    eingeschränkte Mobilität stimmen beide PRM-Lesarten für alle Verkehrsarten, Wertungen und Aufwände überein. -/
theorem nicht_prm_lesarten_immer_einig (va : Verkehrsart) (alt erf : Wertung) (art : Zusatzkostenart)
    (aufwand : Nat) :
    erstattbareZusatzkostenCentNach .alternativpflichtAuchFuerPrm va false alt erf art aufwand =
    erstattbareZusatzkostenCentNach .satz3EigenstaendigNotwendig va false alt erf art aufwand := by
  cases va <;> simp [erstattbareZusatzkostenCentNach]

/-- Annahme 4 (Definitionssatz, ausgewiesen): Im Stadt- und Fernverkehr liefert der Ersatz nach § 2 Abs 2
    `.nichtGeregelt` (unabhängig von `erf`, auch bei `.offen`), nie einen Betrag. -/
theorem kosten_nicht_geregelt (prm : Bool) (erf : Wertung) (art : Zusatzkostenart) (aufwand : Nat) :
    erstattbareZusatzkostenCent .stadtverkehr prm erf art aufwand = .nichtGeregelt ∧
    erstattbareZusatzkostenCent .fernverkehr prm erf art aufwand = .nichtGeregelt := by
  simp [erstattbareZusatzkostenCent, erstattbareZusatzkostenCentNach]

/-- Befund (Art 20 Abs 2 Buchst. b VO (EU) 2021/782): Bei Umständen nach Art 19 Abs 10 (`.ja`) und Ausübung
    der Begrenzung sind außerhalb des Stadtverkehrs höchstens drei Hotelnächte zu gewähren (unter 60 Minuten
    ohne Zugausfall oder ohne Notwendigkeit des Aufenthalts null Nächte). -/
theorem art20_hotel_deckel_hoechstens_drei (va : Verkehrsart) (versp : Nat) (ausfall : Bool)
    (notw : Wertung) (naechte : Nat) (hva : va ≠ .stadtverkehr) :
    ∀ n, erstattbareHotelNaechteArt20 va versp ausfall notw .ja true naechte = .naechte n → n ≤ 3 := by
  cases va with
  | stadtverkehr => exact absurd rfl hva
  | vorortverkehr | regionalverkehr | fernverkehr =>
    intro n h
    unfold erstattbareHotelNaechteArt20 at h
    by_cases ht : (!ausfall && decide (versp < 60)) = true
    · simp [ht] at h; omega
    · simp [ht] at h
      cases notw <;> simp at h
      · by_cases hle : naechte ≤ 3
        · simp [hle] at h; omega
        · simp [hle] at h; omega
      · omega
      · split at h <;> simp at h; omega

/-- Art 20 Abs 2 Buchst. b VO (EU) 2021/782: Beidseitige Grenzabsicherung für den Auslöser (59 vs. 60
    Minuten bzw. Zugausfall), die Notwendigkeitsbedingung (`.nein` → 0 Nächte, `.offen` → `.wertungOffen`)
    und den Drei-Nächte-Deckel (3 vs. 4 Nächte bei Art-19-Abs-10-Umständen `.ja`; bei 3 Nächten bleibt der
    Anspruch auch bei offenem Art 19 Abs 10 bestimmt; ohne solche Umstände `.nein` 4 Nächte unbegrenzt;
    im Stadtverkehr `.nichtAnwendbarStadtverkehr`). -/
theorem art20_hotel_drei_naechte_grenze :
    erstattbareHotelNaechteArt20 .fernverkehr 59 false .offen .offen true 3 = .naechte 0 ∧
    erstattbareHotelNaechteArt20 .fernverkehr 60 false .nein .ja true 3 = .naechte 0 ∧
    erstattbareHotelNaechteArt20 .fernverkehr 60 false .offen .ja true 3 = .wertungOffen ∧
    erstattbareHotelNaechteArt20 .fernverkehr 60 false .ja .offen true 3 = .naechte 3 ∧
    erstattbareHotelNaechteArt20 .fernverkehr 60 false .ja .offen true 4 = .wertungOffen ∧
    erstattbareHotelNaechteArt20 .fernverkehr 60 false .ja .ja true 4 = .naechte 3 ∧
    erstattbareHotelNaechteArt20 .fernverkehr 0 true .ja .ja true 4 = .naechte 3 ∧
    erstattbareHotelNaechteArt20 .fernverkehr 60 false .ja .nein true 4 = .naechte 4 ∧
    erstattbareHotelNaechteArt20 .regionalverkehr 60 false .ja .ja true 4 = .naechte 3 ∧
    erstattbareHotelNaechteArt20 .stadtverkehr 60 false .offen .offen true 2 = .nichtAnwendbarStadtverkehr := by
  decide

/-- Art. 18 Abs. 1 und Abs. 3 UAbs. 2 VO (EU) 2021/782: Beidseitige Grenzabsicherung für den
    60-Minuten-Auslöser (59 vs. 60 Min. erwartete Ankunftsverspätung) und das Selbstvornahmerecht nach
    100 Minuten ohne Mitteilung von Weiterreiseoptionen (99 vs. 100 Min. im Fern- und Regionalverkehr,
    `none` im Stadtverkehr). -/
theorem art18_selbstvornahme_100min_grenze :
    selbstvornahmeArt18Abs3Zulaessig .hauptbahn .fernverkehr 59 100 = some false ∧
    selbstvornahmeArt18Abs3Zulaessig .hauptbahn .fernverkehr 60 99 = some false ∧
    selbstvornahmeArt18Abs3Zulaessig .hauptbahn .fernverkehr 60 100 = some true ∧
    selbstvornahmeArt18Abs3Zulaessig .hauptbahn .regionalverkehr 60 100 = some true ∧
    selbstvornahmeArt18Abs3Zulaessig .hauptbahn .stadtverkehr 60 120 = none := by
  decide

/-- Befund (§ 2 Abs 3 iVm § 33 Abs 6 EisbBFG): Beidseitige Stichtagsgrenze 7. Juni vs. 8. Juni 2030
    für die technische Echtzeitdaten-Ausnahme. -/
theorem echtzeit_ausnahme_ablauf_grenze :
    echtzeitAusnahmeGilt (tagNr 2030 6 7) true = true ∧
    echtzeitAusnahmeGilt (tagNr 2030 6 8) true = false := by
  decide

/-- Nicht-Leerheit: Alle Strecken-, Verkehrsarten, Deckel- (inkl. Satz-2-Rückfall für PRM bei
    `prmNotwendig = .nein` und `.wertungOffen` bei offenem `prmNotwendig` über dem Deckel) und VO-Fälle
    sind erreichbar. -/
example :
    euBestimmungGilt .nichtVernetzteNebenbahn .fernverkehr .sonstigeVo = false ∧
    euBestimmungGilt .hauptbahn .fernverkehr .vorortRegionalAusgenommen = true ∧
    abschnitt2Gilt .nichtVernetzteNebenbahn = true ∧
    erstattbareZusatzkostenCent .regionalverkehr true .nein .taxi 12000 = .betragCent 0 ∧
    erstattbareZusatzkostenCent .regionalverkehr true .ja .taxi 12000 = .betragCent 12000 ∧
    erstattbareZusatzkostenCentNach .alternativpflichtAuchFuerPrm .regionalverkehr true .ja .nein .taxi 6000
      = .betragCent 6000 ∧
    erstattbareZusatzkostenCentNach .alternativpflichtAuchFuerPrm .regionalverkehr true .ja .nein .taxi 8000
      = .betragCent 6500 ∧
    erstattbareZusatzkostenCentNach .alternativpflichtAuchFuerPrm .regionalverkehr true .ja .offen .taxi 6000
      = .betragCent 6000 ∧
    erstattbareZusatzkostenCentNach .alternativpflichtAuchFuerPrm .regionalverkehr true .ja .offen .taxi 8000
      = .wertungOffen ∧
    erstattbareZusatzkostenCent .fernverkehr false .offen .taxi 12000 = .nichtGeregelt ∧
    erstattbareZusatzkostenCent .stadtverkehr false .offen .taxi 12000 = .nichtGeregelt ∧
    selbstvornahmeArt18Abs3Zulaessig .nichtVernetzteNebenbahn .fernverkehr 60 120 = none := by
  decide

end AustrianLawLean.EisbBFG.Geltung
