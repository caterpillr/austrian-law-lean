# Gerichtsfristen im Frühjahr 2020 in ZPO, AußStrG und EO

Bericht vom 25. Dezember 2026. Die Module haben Eingaben, die während der Unterbrechung des § 1 1. COVID-19-JuBG noch offen waren, als verspätet beurteilt. Keine Rechtsauskunft.

## Rechtslage

§ 1 Abs 1 1. COVID-19-JuBG (`NOR40222702`, Fassung vom 1. Mai 2020): „In gerichtlichen Verfahren werden alle verfahrensrechtlichen Fristen, deren fristauslösendes Ereignis in die Zeit nach Inkrafttreten dieses Bundesgesetzes fällt, sowie verfahrensrechtliche Fristen, die bis zum Inkrafttreten dieses Bundesgesetzes noch nicht abgelaufen sind, bis zum Ablauf des 30. April 2020 unterbrochen. Sie beginnen neu zu laufen.“ Für § 125 Abs 1 und 2 ZPO gilt der 1. Mai 2020 als Ereignistag bzw. Beginntag. Ausgenommen sind Verfahren über die Rechtmäßigkeit eines aufrechten Freiheitsentzuges (Unterbringungs-, Heimaufenthalts-, Tuberkulose-, Epidemiegesetz) und Leistungsfristen. Nach Abs 2 kann das Gericht anderes aussprechen und eine neue Frist setzen (nicht anfechtbar). § 2 ordnet für Klagen, Anträge und Erklärungen nur eine Hemmung an.

Die Stammfassung (22. März bis 4. April 2020) sagte „Sie beginnen mit 1. Mai 2020 neu zu laufen“.

## Umsetzung

Neuer Baustein `Grundlagen/GerichtsfristFruehjahr2020.lean`: `unterbrochen`, `beginnNach`, `letzterTag`. `KartG/Fruehjahr2020` nutzt ihn jetzt (Ergebnisse unverändert). ‚Noch nicht abgelaufen‘ fragt nach dem letzten Tag samt Verschiebung nach § 126 Abs 2 ZPO.

## Fristen und Betroffenheit

Betroffen ist eine Frist, wenn sie eine verfahrensrechtliche Frist einer Partei oder eines Beteiligten gegenüber dem Gericht ist und das Modul Fälle aus dem Frühjahr 2020 beantwortet.

| Modul | Funktion | Frist | betroffen | geändert |
|---|---|---|---|---|
| ZPO/Fristberechnung125 | `notfristEndeTag`, `notfristEnde`, `notfristEndeImVerfahren` | Notfristen (damit Rekurs, Berufung, Revision, Rekursbeantwortung) | ja | ja |
| ZPO/Aufkuendigung560 | `einwendungsfristEnde562` | Einwendungen | ja | ja |
| ZPO/Auktorbenennung | `erklaerungsfristEnde` | Erklärung | ja | ja |
| ZPO/Berufung461 | `anmeldefristEnde` | Anmeldung der Berufung | ja | ja |
| ZPO/Berufungsmitteilung473a | `mitteilungsfristEnde` | Äußerung zur Mitteilung | ja | ja |
| ZPO/Berufungszuruecknahme484 | `kostenantragFristEnde` | Kostenantrag | ja | ja |
| ZPO/Bezirksgericht431 | `neuerlicheEinbringungFristEnde` | neuerliche Einbringung | ja | ja |
| ZPO/EuropaeischesMahnverfahren252 | `namhaftmachungsfristEnde` | Namhaftmachung | ja | ja |
| ZPO/Gutachtenserstattung357 | `mitwirkungsfristEnde` | Mitwirkung der Partei | ja | ja |
| ZPO/Gutachtenserstattung357 | `mitteilungsfristEnde` | Mitteilung der sachverständigen Person | ja | ja |
| ZPO/Kostenentscheidung48 | `einwendungsfristEnde`, `ergaenzungsfristEnde` | Einwendungen, Ergänzung | ja | ja |
| ZPO/Mahnverfahren245 | `einspruchFristEnde` | Einspruch | ja | ja |
| ZPO/Prozessfaehigkeitsmangel | `gerichtlicheFristEnde` (auch Klagebeantwortung u. a.) | richterliche Fristen | ja | ja |
| ZPO/SchriftsatzVerbesserung | `rueckgabefristEnde` (ohne Vereinbarung), `uebersendungsfristEnde`, `einsichtsfristEnde`, `neueFristEnde` | Übersendung, Einsicht, Verbesserung | ja | ja |
| ZPO/Zustellungsbevollmaechtigter | `befolgungsfristEnde` | Namhaftmachung | ja | ja |
| ZPO/Sicherheitsleistung56 | `fristEnde60` | Sicherheit | ja | ja |
| ZPO/UnterbrechungWirkung163 | `fristendeNachAufnahme` | Lauf nach Aufnahme | ja | ja |
| ZPO/Urteilsberichtigung419 | `ergaenzungsfristEnde` | Ergänzung | ja | ja |
| ZPO/Verfahrenshilfe69 | `rekursbeantwortungEnde` | Rekursbeantwortung | ja | ja |
| ZPO/VerfahrenshilfeFristlauf | `rechtzeitig` | Frist nach Verfahrenshilfe | ja | ja |
| ZPO/Verfahrenshilfeverlauf62 | `fristEnde68` | neue Frist | ja | ja |
| ZPO/VersaeumungWiedereinsetzung | `wiedereinsetzungsfristEnde` | Wiedereinsetzung | ja | ja |
| ZPO/Versaeumungsurteil396 | `widerspruchsfristEnde` | Widerspruch | ja | ja |
| ZPO/Wiederaufnahmsverfahren537 | `rekursfristEnde538` | Rekurs | ja | ja |
| ZPO/ZeugenAusbleiben333 | `kostenfeststellungFristEnde` | Kostenfeststellung | ja | ja |
| ZPO/Wechselmandat555 | neu `einwendungsfristEnde556` | Einwendungen | ja | ja |
| ZPO/Wechselmandat555 | `zahlungsfristEnde556` | Zahlung | nein, Leistungsfrist | nein |
| ZPO/DiagrammAblauf, DiagrammWiedereinsetzung | Sätze zu den Fristen | wie oben | ja | Sätze angepasst |
| ZPO/Besitzstoerung454, Bestandverfahren568, Wiederaufnahmsklage532, RechtsbehelfGegenSchiedsspruch611 | Klagefristen | Klage | nein, § 2 (Hemmung) | nein |
| ZPO, Schiedsverfahren | Fristen zwischen den Parteien | | nein (OGH 18 OCg 5/20i) | nein |
| ZPO/Raeumungsfrist573, Urteilsinhalt404 | Räumungs-, Leistungsfrist | | nein, Leistungsfrist oder § 2 | nein |
| ZPO/Urteilsfaellung412, SaeumnisantragZurueckweisung402, Ehesachen460, Versaeumungsurteil396 `entscheidungsfristEnde` | Fristen des Gerichts | | nein | nein |
| ZPO/RuhenVerfahren168 | Wartezeit | | nein | nein |
| ZPO/Unterlassungsauftrag549, Verbandsklage, TagsatzungAnberaumung `kostenverzeichnisEnde` | Bestimmungen aus der Zeit nach 2020 | | nein | nein |
| ZPO/VorbereitendeTagsatzung257 | Rückwärtsfrist | | nicht umgesetzt | nein |
| ZPO/Verfahrensgang | `fristEnde` (abstrakte Tageszahl ohne Kalender) | | ohne Kalender | nein |
| AussStrG/Rekurs | `rekursfristEnde46`, `beantwortungsfristEnde48` | Rekurs, Beantwortung | ja | ja |
| AussStrG/Revisionsrekurs | `zulassungsfristEnde63`, `revisionsrekursfristEnde65` | Zulassungsvorstellung, Revisionsrekurs | ja | ja |
| AussStrG/RevisionsrekursVerfahren | `beantwortungsfristEnde68` | Beantwortung | ja | ja |
| AussStrG/Beschluesse | `ergaenzungsfrist41` | Ergänzung | ja | ja |
| AussStrG/Abaenderungsantrag | `fristende74`, `fristende74Gehemmt`, `rechtzeitig74` | Abänderungsantrag (Notfrist) | § 1 oder § 2 nicht entschieden | ja, dazwischen `offen` |
| AussStrG/VorlaeufigeMassnahmenKjht | `rekursfristEnde107a` | Rekurs | ja | ja |
| AussStrG/AuslandsAnerkennung, SchutzentscheidungenAusland, Vollstreckbarerklaerung | `rekursfristAnerkennung`, `eigenfrist131c`, `eigenfrist114` | Rekurs | ja | ja |
| AussStrG/VorlaeufigeMassnahmenKjht | `antragsfristEnde107a1`, `antragsfristEnde107a2` | verfahrenseinleitender Antrag | nein, § 2 (nicht modelliert) | nein |
| AussStrG/Erbantrittsverfahren | `fristEnde158` | Edikt | offen (§ 1 oder § 2 nicht geklärt) | nein |
| AussStrG/ErwachsenenvertretungKontrolle | `berichtBis` | Berichtspflicht | nicht als Parteifrist behandelt | nein |
| AussStrG/Kindesrueckfuehrung, Eheverfahren | Fristen des Gerichts | | nein | nein |
| AussStrG/Fristen | `tagesfrist23` u. a. | Grundbausteine (auch für UbG) | bewusst ohne Neubeginn | nur Satz `keine_hemmung` |
| EO/Anpassung404 | `mitFrist404`, `fristEnde405`, `saeumig405` | Widerspruch, Erklärung | ja | ja |
| EO/Vollstreckbarerklaerungsrekurs411 | `fristEnde411` | Rekurs | ja | ja |
| EO/Versagung418 | `fristEnde418`, `fristEnde418Gehemmt`, `rechtzeitig418` | Einstellungsantrag | § 1 oder § 2 nicht entschieden | ja, dazwischen `offen` |
| EO/Rekurs65 | `rekursRechtzeitig65`, `rekursfristEnde65` | Rekurs (Modul setzt Anträge ab Juli 2021 voraus) | Folge des gemeinsamen Bausteins | ja |
| EO/Verfuegungsrekurs402 | `rekursfristEnde402` | Rekurs (ebenso) | ja | ja |
| EO/Pfandrecht88 | `rekursfristEnde89` | Rekurs (ebenso) | ja | ja |
| GBG/Rekursverfahren | `rekursfristEnde123` (nicht `klagerecht63MitZustellung`) | Rekurs nach § 123 GBG | ja | ja |
| MRG/Verfahren | `rechtsmittelfristEnde` | § 37 Abs 3 Z 15 und 16 MRG | ja | ja |
| übrige EO-Module | | setzen Anträge ab Juli 2021 voraus | nein | nein |

## Geänderte Ergebnisse

Alle Änderungen beruhen auf § 1 Abs 1 (bei § 74 AußStrG und § 418 EO auch § 2) 1. COVID-19-JuBG und betreffen nur Fristen, die am 22. März 2020 noch liefen oder bis 30. April 2020 ausgelöst wurden.

| Modul oder Norm | Beispiel | vorher | nachher |
|---|---|---|---|
| Notfristen der ZPO (`notfristEndeTag`), 14 Tage | Zustellung 7. März | 23. März | 15. Mai |
| Notfristen der ZPO, vier Wochen | Zustellung 1. März | 30. März | 29. Mai |
| 14-Tage-Fristen der ZPO (§§ 248 ff., 461, 556, 562 u. a.) | Zustellung 7. März | 23. März | 15. Mai |
| Einspruch nach § 248 ZPO | Zustellung 22. Februar | 23. März | 29. Mai |
| Übersendung und Einsicht, § 82 ZPO | Verlangen 23. März | 26. März | 4. Mai |
| Verbesserung § 85, Namhaftmachung § 98, Mitteilung § 357 ZPO | Zustellung 16. März, 14 Tage | 30. März | 15. Mai |
| § 74 AußStrG | Ereignis 9. März | 6. April | bis 18. Mai rechtzeitig, bis 29. Mai `offen` |
| § 123 GBG (Inland) | Zustellung 2. März | 1. April | rechtzeitig bis 2. Juni |
| § 37 MRG | Zustellung 6. März | 3. April | 29. Mai |
| AußStrG § 46 Rekurs und übrige 14-Tage-Fristen | Zustellung 7. März | 23. März | 15. Mai |
| AußStrG § 131c, ein Monat | Zustellung 2. März | 2. April | 2. Juni |
| EO § 405 | Zustellung 22. Februar | 23. März | 29. Mai |
| EO § 411, acht Wochen | Zustellung 2. März | 27. April | 26. Juni |
| EO § 418 | Beginn 27. Jänner | 23. März | bis 4. Mai nicht geregelt, bis 26. Juni `offen` |

Grenztage: Ein Fristende am 20. März bleibt. Ein rechnerisches Ende am 21. oder 22. März (Wochenende) rückt auf den 23. März und ist damit noch offen. Ein Ereignis am 30. April ergibt dasselbe Ende wie eines am 1. Mai.

Bestehende öffentliche Signaturen sind unverändert, außer beim Satz `MRG.Verfahren.rechtsmittelfrist_wie_ausstrg` (Voraussetzung: Zustellung nach dem 30. April 2020) und beim Satz `GBG.Rekursverfahren.klagerecht63MitZustellung_ende` (rechte Seite). Neu sind `fristende74Gehemmt`, `rechtzeitig74` und `fristEnde418Gehemmt`. Zwei Sätze haben eine zusätzliche Voraussetzung (Zustellung nach dem 30. April 2020): `EO.Bewilligungsverfahren54b.einspruchsfrist54c_wie_126` und `EO.Pfandrecht88.rekursfrist89_wie_65`.

## Rechtsprechung

RIS Justiz, Abfragen am 25. Dezember 2026.

| Abfrage | Treffer |
|---|---|
| Norm „1. COVID-19-JuBG § 1“ (auch drei andere Schreibweisen), Rechtssätze | 0 |
| Norm „COVID-19-JuBG §2“, Rechtssätze | 1 (RS0133875, betrifft das 2. COVID-19-JuBG) |
| Suchworte „COVID-19-JuBG“, Rechtssätze | 13 |
| Suchworte „1. Mai 2020 neu zu laufen“, Rechtssätze | 1 (RS0133491, Strafsache) |
| Suchworte „COVID-19-JuBG Unterbrechung Frist“, Rechtssätze | 0 |
| Suchworte „COVID-19-JuBG“, Entscheidungstexte | 97, alle geholt, Fundstellen durchsucht |

Tragend:

* OGH 10 ObS 45/20w vom 26. Mai 2020 (zur selben Zahl gibt es eine zweite Entscheidung vom 28. Juli 2020) (`ECLI:AT:OGH0002:2020:010OBS00045.20W.0526.000`): Die am 22. März 2020 noch offene Revisionsbeantwortungsfrist habe neu zu laufen begonnen, „Letzter Tag der Frist ist demnach der 29. 5. 2020.“
* OGH 8 Ob 74/20w (`ECLI:AT:OGH0002:2020:0080OB00074.20W.0928.000`): 14-tägige Rekursfrist, Zustellung 10. März, letztmöglicher Tag 15. Mai 2020.
* OGH 10 ObS 141/20p: Die Klagefrist des § 67 Abs 2 ASGG ist nach § 2 nur gehemmt; die Entscheidung nennt auch die Besitzstörungsklage.
* OGH 1 Ob 188/22m (`ECLI:AT:OGH0002:2022:0010OB00188.22M.1122.000`), nach EuGH C-18/21: Die Unterbrechung darf auch die Einspruchsfrist des Art 16 Abs 2 EuMahnVO erfassen.
* OGH 9 Ob 34/20w: Eine vor dem 22. März abgelaufene Verbesserungsfrist bleibt abgelaufen.
* OGH 18 OCg 5/20i: § 1 gilt nicht für Schiedsverfahren.

Keine gefundene Entscheidung weicht vom Gerechneten ab; die Durchsicht der 97 Texte war eine Suche nach den Fundstellen, keine vollständige Lektüre. Es gibt keine neue Frage auf der Webseite und keine neue Spannung.

## Mutationsprüfung

`tools/mutiere.py`, `-j 1`, nur die geänderten Definitionen in 40 Dateien: 252 Mutanten, 192 gültig, 186 getötet, 6 überlebt, 60 ungültig. Zwei neue Beispielglieder töten drei davon (`inKraft` um einen Tag nach beiden Seiten, Widerspruch nach § 404 am Zustellungstag); der Nachlauf über die beiden Dateien hatte keine Überlebenden. Drei bleiben und sind gleichwertig: die Wertung zum Karfreitag in `erklaerungsfristEnde` und `gerichtlicheFristEnde` (für `zpo126` unerheblich) und vertauschte Summanden in `Gutachtenserstattung357.mitteilungsfristEnde` (unverändert, wegen Namensgleichheit mitgeprüft).

Ohne gültigen Mutanten (der einzige Mutant vertauscht Argumente und ist typfalsch oder ungültig): `fristEnde411`, `mitteilungsfristEnde`, `neuerlicheEinbringungFristEnde`, `namhaftmachungsfristEnde`, `mitwirkungsfristEnde`, `fristEnde60`, `fristendeNachAufnahme`. Grenztage mit Beispielsätzen haben der Baustein, `notfristEndeTag`, § 46 AußStrG, §§ 248, 461 und 556 ZPO, die Monatsfrist des § 131c AußStrG und §§ 405, 411 und 418 EO; die übrigen umgestellten Funktionen haben keine eigenen Beispiele für 2020.

Nachlauf nach dem Review (nur die dort geänderten und neuen Definitionen in neun Dateien, `-j 1`): 75 Mutanten, 54 gültig, 47 getötet, 7 gleichwertige Überlebende, 21 ungültig; Einzelheiten in den Modulköpfen.

## Offen und nicht geprüft

* § 1 Abs 2 und 3 (abweichender Ausspruch des Gerichts) sind nur in `KartG` Eingabe, sonst angenommen: kein Ausspruch.
* Eine Verlängerung der Unterbrechung durch Verordnung nach § 8 wurde vom Review im BGBl II gesucht; gefunden wurde keine. Die angeführte Rechtsprechung rechnet ab 1. Mai 2020.
* § 2 (Hemmung für Klagen, Anträge, Erklärungen) ist nur für § 74 AußStrG und § 418 EO als zweite Lesart gerechnet, sonst in den Klage- und Antragsfristen nicht; die betroffenen Module sagen es im Kopf.
* Nicht geändert, nicht geprüft (Folgearbeit): IO (dort zuerst § 7 1. COVID-19-JuBG), `LiegTeilG.Aufforderung`, `NO.Standesverfahren`, `AktG.Ueberpruefung225c`.
* `GBG.Rekursverfahren.klagerecht63MitZustellung` (§ 63 GBG) rechnet Anmerkungsgesuch und Klage ohne Frühjahr 2020.
* Die Einordnung bei § 74 AußStrG und § 418 EO ist offen und als solche im Ergebnis ausgewiesen.
* `AussStrG/Erbantrittsverfahren.fristEnde158` blieb unverändert.
* Die Lesart, dass ‚noch nicht abgelaufen‘ den verschobenen letzten Tag meint, ist nicht durch Rechtsprechung belegt.

## Gate

Volles Gate am 25. Dezember 2026 auf `9519e83c6`: alle Spalten 0, Negativkontrollen nicht gelaufen (kein Prüfcode geändert).
