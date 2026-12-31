# Review ASVG Paket 18 (§§ 23 bis 32h), Branch asvg-18

Stand 29. 12. 2026. Nur gelesen, nichts gebaut. Inoffiziell, keine Rechtsauskunft.

**Funde: K1 5, K2 3, K3 2, K4 4.**

## K1 (falsches Rechtsergebnis)

**K1.1 Foto auf der e-card: Altersausnahme ab 70 und Pflege fehlen.** `ASVG/Ecard31a.lean` (`lichtbildNoetig`, `beibringungspflicht`, Annahme ‚Verordnung nicht gelesen‘), `Fragen/Krankenkasse.lean` (`frage_ecard_foto`), `Altersgrenzen/ASVG18.lean` und `site/beitraege/altersgrenzen/ASVG-18.md`.
§ 31a Abs 12 Satz 2: „Ebenso können in der Verordnung für einen zwölfjährigen Übergangszeitraum altersbedingte Ausnahmen festgelegt werden.“
Die Verordnung BGBl. II Nr. 231/2019 § 2 Abs 3 (`NOR40216940`, gelesen): „Von der verpflichtenden Beibringung eines Lichtbildes sind Personen ausgenommen, die bis 31. Dezember 2031 im Jahr der Ausgabe einer e-card das 70. Lebensjahr vollenden oder bereits vollendet haben.“ § 2 Abs 2: Befreiung bei gesundheitlicher Unmöglichkeit, jedenfalls bei Pflegegeld ab Stufe 4 oder stationärer Anstaltspflege (mit den dort genannten Zeitbedingungen).
Folge: `beibringungspflicht none 75 nein` ergibt ja. Die Frage sagt einer 75-jährigen Person, sie müsse ein Foto bringen.
Zweitens ergibt `lichtbildNoetig … ja` nein. Die Verordnung befreit nur vom Beibringen. Liegt ein Registerfoto vor, kommt es auf die Karte.
Vorschlag: § 2 der Verordnung lesen und rechnen (Alter im Ausgabejahr, bis 2031, Pflegestufe, Anstaltspflege). Frage und Altersgrenzen um die 70 ergänzen. `lichtbildNoetig` bei Ausnahme ohne Registerfoto rechnen, sonst offen.

**K1.2 Befund Notfalldaten erlaubt zu viel.** `site/beitraege/befunde/ASVG-18.md`, Kopf `Ecard31a.lean`.
Text: „für andere Zwecke als jene der medizinischen Versorgung des Karteninhabers (der Karteninhaberin) ist verboten“.
Der Befund sagt „für andere als medizinische Zwecke“. Medizinische Forschung oder die Versorgung anderer sehen dadurch erlaubt aus. Er nennt außerdem nur das Verwerten, nicht auch Erheben, Verlangen und Annehmen.
Vorschlag: „Wer Notfalldaten Ihrer e-card für etwas anderes als Ihre medizinische Versorgung erhebt, verlangt, annimmt oder verwertet …“.

**K1.3 § 28 Z 2 lit i: Kranken- und Pensionsversicherung fallen weg.** `ASVG/Traegerzustaendigkeit.lean` (`UvKreis.teil8Z3cInEinrichtung`, Annahme ‚svsNachAbisC‘).
Text: „sofern die Sozialversicherungsanstalt der Selbständigen für sie nach lit. a bis c dieses Bundesgesetzes in Verbindung mit § 3 des … (SVSG) zur Durchführung der **Kranken-, Unfall- oder Pensionsversicherung** sachlich zuständig ist“.
Das Modell fragt `svsNachAbisC`, also die Zuständigkeit nach lit a bis c (Unfallversicherung), wie bei lit f. Wer nur kranken- oder pensionsversichert bei der SVS ist (etwa gewerblich), landet mit false bei der AUVA.
Vorschlag: eigener Parameter ‚SVS für KV, UV oder PV zuständig‘, Annahme und Beispiel anpassen.

**K1.4 Frage Unfallversicherung Bauern.** `Fragen/Krankenkasse.lean` (`frage_unfall_landwirt`).
a) „Ist die AUVA für Ihren Arbeitsunfall zuständig? Nein“: Wer nebenbei angestellt ist und dort verunglückt, gehört zur AUVA. § 28 ordnet die Versicherung nach Personengruppen zu, nicht jeden Unfall einer Bäuerin oder eines Bauern. Vorschlag: „Arbeitsunfall auf Ihrem Hof“.
b) „Einen Anspruch gegen den falschen Träger können Sie nicht durchsetzen (§ 28 ASVG)“ ist irreführend. § 361 Abs 4: Ein Antrag beim anderen Träger ist weiterzuleiten und „gilt mit dem Tage des Einlangens bei der anderen Stelle als … rechtswirksam eingebracht“. RS0083755 betrifft die Klage (passive Klagelegitimation), nicht den Antrag, und steht nicht in § 28. Vorschlag: „Ein Antrag bei der falschen Anstalt wird weitergeleitet und wahrt den Tag. Klagen müssen Sie gegen die zuständige Anstalt.“
c) „§ 8 Abs 1 Z 3 lit h, i und l“ versteht niemand. Gemeint sind Schüler, Studierende und Kinder im letzten Kindergartenjahr.

**K1.5 Drei Monate am Monatsende um einen Tag zu kurz.** `Traegerzustaendigkeit.lean` (`letzterTagDreiMonate`).
`plusMonate` klemmt auf das Monatsende, danach wird noch der Vortag genommen. Beginn 30. 11. 2026 ergibt 27. 2. 2027 statt 28. 2. Beginn 31. 1. 2027 ergibt 29. 4. statt 30. 4. `abs2Haelt` sagt am letzten Tag nein.
Vorschlag: Baustein aus `Grundlagen/Fristende` verwenden oder bei geklemmtem Tag keinen Vortag nehmen, mit Beispiel am Monatsende.

## K2 (unehrlicher Typ, Widerspruch)

**K2.1 Zwei Funktionen, zwei Antworten.** `Ecard31a.lean`: `verarbeitungZulaessig (.gesetzlicheZiffer 3)` und `… 4` ergeben ja. `abs4aZulaessig 3 false false` ergibt nein. § 31a Abs 4a Satz 1: „darf jeweils nur auf ausdrückliches Verlangen“. Vorschlag: Z 3 und 4 in `verarbeitungZulaessig` an das Verlangen binden oder offen lassen.

**K2.2 Frage kurzer Wechsel.** „Sonst ist für die Krankenversicherung nach dem ASVG die Österreichische Gesundheitskasse zuständig.“ Auf „Wechseln Sie?“ heißt das für Leser: bei mehr als drei Monaten zur ÖGK. Wer dann nach B-KUVG oder GSVG versichert ist, gehört nicht zur ÖGK. Das Modul selbst schreibt: „welcher Träger dann zuständig ist, sagt er nicht“. Vorschlag: „Dauert es länger, hilft diese Regel nicht; dann zählt die neue Tätigkeit.“ Oder den Satz streichen.

**K2.3 `austauschUeberfaellig`** ergibt für jede Karte ohne Foto ab 2024 true, auch für Kinder unter 14 und für Befreite (K1.1). § 31a Abs 8 Satz 2 steht hinter Satz 1 (ab 14). Vorschlag: Alter und Ausnahme als Eingabe, sonst offen.

## K3 (fehlende Prüfung)

**K3.1 Kundgemachte Fassungen ab 1. 1. 2027 fehlen (in drei Tagen).**
* § 32a `NOR40279629` (ab 1. 1. 2027, BGBl. I Nr. 62/2026; die alte Fassung endet am 31. 12. 2026): neuer Abs 4, jährlicher Bericht des Dachverbands im Internet und Datenpflicht der Träger.
* § 32b `NOR40279576` (ab 1. 1. 2027, laut RIS zuletzt BGBl. I Nr. 64/2026): Die Honorarnotenpflicht gilt dann auch für Zahnärztinnen, Zahnärzte, (zahn)ärztliche Gruppenpraxen, eigene Einrichtungen der KV-Träger und selbständige Ambulatorien. `honorarnotenPflicht` kennt nur „freiberuflichOderGruppenpraxis“.
Das Modul nennt nur „geltende Fassung am 29. Dezember 2026“. Vorschlag: beide Fassungen lesen, Datumsweiche, `stand/`. §§ 23 bis 31d zeigen zum 1. 7. 2027 dieselben Dokumente wie im Modul.

**K3.2 § 31a Abs 4a Satz 2 hat eine Strafe.** „Abs. 6 zweiter Satz ist anzuwenden“: Wer einen Anspruch von Z 3 oder 4 abhängig macht oder ihn beeinflusst, riskiert bis 18 890 €. Weder gerechnet noch unter ‚Nicht modelliert‘; `abs4aZulaessig` sagt nur nein. Auch ‚inhaltlich zu beeinflussen‘ fehlt als Eingabe.
Nebenbei: Zum Rechtsbehelf gegen eine verweigerte Bewilligung (Bescheid, Klage) sagt `Erstattungsfaehigkeit30b.lean` nichts, auch nicht als ‚Nicht modelliert‘.

## K4 (Text)

1. `Traegerzustaendigkeit.lean`, Spannung § 28 Z 2 lit f: Reine Wortlautfragen gehören als Aufzählung unter fetten Satz, nicht als `###` mit Art ‚Ergänzung‘. Inhaltlich: § 22a versichert nur Mitglieder (Abs 1 Z 1 bis 3, Abs 3 Satz 2). Lesart A (‚kein Mitglied und zusatzversichert‘) ist daher praktisch leer und grammatisch die naheliegende. Beides gehört genannt; `.offen` ist vertretbar.
2. `frage_ausserhalb_kodex`: „Sonst ist es ohne diese Gründe offen“ ist kaum verständlich. Vorschlag: „Fehlen diese Gründe, ist es offen: …“.
3. `Erstattungsfaehigkeit30b.lean`, 10ObS104/12k: „gesetzlich verankert“ ist die Formulierung aus der Revision der Kasse. Der OGH sagt selbst (Pkt 1), dass Mittel außerhalb des Kodex nur nach ärztlicher Bewilligung verschrieben werden dürfen. Diese Stelle zitieren.
4. `DachverbandRichtlinien.lean` `uebertragbar`: Die Kennzahlen 301, 302, 303 für §§ 30a, 30b, 30c sind unleserlich; ein Aufzählungstyp wäre besser.

## Zu den Schwerpunkten ohne Befund
* §§ 26 bis 29, sonst: § 29 Abs 2 Z 1 (Ziffern 17, 19, 20, 21, 23, 24; „sofern“ nur für Z 38 und Abs 6), § 28 Z 2 lit a bis h, j, k und § 27 stimmen.
* § 30b nennt keine 90 oder 180 Tage; das Modul behauptet keine. Streichung und Preisverfahren liegen in `Erstattungskodex351c` (hier nicht geprüft). Rot: ‚darf‘, Gelb: ‚höchstens‘, richtig gerechnet.
* § 30a Abs 1: Der Katalog ist als ‚ohne eigene Rechtsfolge‘ tragfähig ausgeschieden; Verbindlichkeit Z 9, 12, 39 und Träger (§ 30 Abs 3) stimmt. § 30a hat in der geltenden Fassung keine Zustimmung der Ministerin, nur Weisungsbindung (Z 9, 12, 24, 39). Z 9 und 12 Weisung stimmt.
* § 31d: Abs 3 Z 3 lautet auch zum 1. 7. 2027 unverändert („bis längstens zum 31. Dezember 2026“). `NOR40272331` nennt BGBl. I Nr. 71/2025. Eine Nachfolgeregel Ende 2026 wurde nicht gefunden (BGBl-Volltext ‚Zugangsportal‘ ab 1. 7. 2026: 1 Treffer, ESAP-JuG).
* VfGH G 78/2019: Aufhebung von § 30a Abs 2 Satz 2 und 3, § 30b Abs 3, § 30c Abs 3 im Spruch bestätigt; modellierte Sätze gelten.
* Befund Erstattungskodex: anderswo auf der Seite nicht gefunden; eher Wiedergabe des Gesetzes, aber richtig.
* Rechtssätze RS0083755, RS0083753, RS0083806, RS0106385, RS0106386, RS0113499, RS0105519 und 2Ob67/26f am Text bestätigt.

## Übersichtsseiten (Vorschläge)
* Altersgrenzen: 70 (kein Foto-Beibringen, bis 2031; VO § 2 Abs 3).
* Beträge: Strafe bis 18 890 € (§ 31a Abs 6).

## Wortvergleich
| Funktion | Stelle | Ergebnis |
|---|---|---|
| kvTraeger, uebernahmeZulaessig, krankenanstaltBetriebspflicht, ausbildungKvTraeger | §§ 23, 26 | stimmt |
| abs2Haelt | § 26 Abs 2 | K1.5 |
| svsBeiTaetigkeit, svsZustaendig, uvTraeger | § 28 | lit i K1.3, lit f K4.1, sonst stimmt |
| klageGegenUv | RS0083755 | stimmt (Frage: K1.4) |
| pvTraeger, lufBetrieb, gleichgestellt, gehoertDemDachverband | §§ 27, 29, 30 | stimmt |
| verbindlichFuer, uebertragenerWirkungsbereich, inhaltlichZulaessig, uebertragbar, zuwendungenUnterDeckel, neuBeschlussVersaeumt | § 30a | stimmt |
| dienstrichtlinie…, rueckwirkendAenderbar, kundmachungErfuellt, verbindlichAb/Am, berichtigung…, dachverbandAuftragsverarbeiter, haftungAusgeschlossen, kostenbeitrag… | §§ 30a, 30b, 30d, 31 | stimmt |
| aufnahmeMoeglich, bewilligungErforderlich, preisZulaessig, bereichMagistral, ausnahmeNachSatz2, ausserhalbDesKodex, bewilligungAusserhalb | § 30b Abs 1 Z 4 | stimmt |
| speicherbar, schluesselpflichtErfuellt, notfalldatenSpeicherbar, notfalldatenFolge, ecardPflichtWahlordination, lichtbildQuelle, beibringungsstelle, loeschenSpaetestens, dreiViertelMehrheit, ecardAussteller | §§ 31a, 31b | stimmt |
| verarbeitungZulaessig, abs4aZulaessig | § 31a Abs 4, 4a | K2.1, K3.2 |
| lichtbildNoetig, beibringungspflicht, austauschUeberfaellig | § 31a Abs 8, 9, 12 | K1.1, K2.3 |
| zugangsportalNachZ3, kontrolleMitEcardZulaessig, mitwirkungspflicht | §§ 31d, 32a, 32b | stimmt (Fassung: K3.1) |
| honorarnotenPflicht | § 32b Abs 2 | bis 31. 12. 2026 stimmt, danach K3.1 |

## Werkzeuge
`stellen.py --streng` (4 Module): 0 Fehler, 0 Warnungen. `hinweise.py`: 0. `zitate.py --offline`: OK (8 Dokumente ohne Text im Zwischenspeicher, nicht geprüft). `kernlogik.py`: 0 harte Verstöße. `vorpruefung.py`: 1 Hinweis (Kostenbeitrags-Verordnung ohne Übersichtsseite, unkritisch). `stellen.py` gesamt: 11 Fehler in nicht geänderten Dateien (EO, ZPO); vor dem Merge gegen main prüfen.

## Nicht geprüft
Kompilieren, Mutation, Gate. `Erstattungskodex351c`, `Beitraege31c73` (nur Stichprobe § 31c). VfGH G 26/2018, G 105/2025, VwGH 2007/08/0113, RS0106387, RS0106388, 10ObS75/06m (nur Stichworte). Nur die Verordnung § 2 und § 3 gelesen. Mitgelieferte frühere Funde: keine Liste ‚behoben‘ zum Nachprüfen gefunden.

## Zur PAKET.md
K1.1 (Verordnung zu einer Ausnahme nicht gelesen) und K3.1 (künftige Fassungen) sind teils abgedeckt: PAKET.md verlangt künftige Fassungen, aber nicht, ausdrücklich vom Gesetz verwiesene Ausnahme-Verordnungen zu lesen.
