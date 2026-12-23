# Semantische Gegenprüfung: IVF-Fonds-Gesetz, Materialien (Sterilität bei zwei Frauen, Eileiterschwangerschaft)

Datum: 23. 12. 2026. Gegenstand: `AustrianLawLean/IVFFondsG/Anspruch.lean`, `AustrianLawLean/Fragen/Kinderwunsch.lean`,
`AustrianLawLean/Faelle/Kinderwunsch.lean` (Änderung). Keine Rechtsauskunft.

## Vorgehen

Zuerst nur Gesetzestext (Gesamtfassung) und Materialien (ErläutRV 445 BlgNR 25. GP, 464 BlgNR 24. GP, 369 BlgNR 22. GP,
Beschluss zu 369) gelesen und drei Fragen selbst beantwortet, dann mit der Änderung verglichen. Kein Build (Sätze gelesen,
nicht nachgerechnet vom Kernel), keine RIS-Abfrage. Die Rechtsprechungsabfrage ließ sich aus dem lokalen Zwischenspeicher
nicht wiederholen (keine Treffer zum IVF-Fonds darin); sie ist hier nicht geprüft.

## Eigene Antworten und Vergleich

| Fall | Eigene Antwort | Modell |
|---|---|---|
| (a) zwei Frauen, nur die nicht austragende hat Endometriose | Nein nach ErläutRV 445; § 4 Abs 1 Z 1 („der Frau“) sagt nicht, welche | Nein, als Lesart gekennzeichnet: gleich |
| (b) vier Fondsversuche, der zweite behandelte Eileiterschwangerschaft, fünfter | Wortlaut (§ 4 Abs 2, § 1a Abs 2 „intakte“) nein, Materialien ja | offen: gleich |
| (b) spontan zurückgebildet | nein | nein: gleich |
| (b) Frau bei Beginn 40 | nein (§ 4 Abs 4 Z 1) | `anspruchW` nein: gleich |
| (c) selbst bezahlt, ohne Nachweis der IVF-Methode | nein (§ 4 Abs 2 Satz 3) | nein in beiden Lesarten: gleich |

## Klasse 1 (falsches Rechtsergebnis)

Kein Fund. `anspruchW` ist richtig gebaut: Offen nur, wenn die Lesart der Materialien Anspruch gibt und der Wortlaut nicht
(`lesart_materialien_weiter` schließt das Umgekehrte aus). Feststehende Mängel ergeben Nein.

## Klasse 2 (irreführend oder unbewiesen)

1. `Anspruch.lean`, Befund „Vier Versuche …“, und `Fragen/Kinderwunsch.lean`, `frage_fuenfter_versuch` (beide unverändert, durch
   die Änderung jetzt überholt): „höchstens vier“ und „vier weitere gibt es erst nach einer Schwangerschaft im Sinn des § 1a
   Abs 2“ gelten nur nach dem Wortlaut. Mit einer behandelten Eileiterschwangerschaft unter den vier Versuchen sagt die neue
   Frage „offen“. An beiden Stellen „nach dem Wortlaut“ und den Verweis auf die Eileiterschwangerschaft ergänzen.
2. `Anspruch.lean`, „Nicht modelliert“, Punkt zu § 4 Abs 3: „dann ist `false` einzusetzen und nur die andere Ursache anzugeben“.
   Bei zwei Frauen, wenn die andere Ursache bei der nicht austragenden Partnerin liegt, widerspricht das der neuen Bedeutung von
   `sterilitaet`: Wer sie dort einträgt, erhält `anspruch`, nach ErläutRV 445 besteht keiner. Einschränken (gilt für Frau und
   Mann; bei zwei Frauen zählt nur die Ursache der austragenden).
3. `Anspruch.lean`, Befund „Eileiterschwangerschaft“: „Ist schon aus einem anderen Grund kein Anspruch gegeben, bleibt die
   Antwort Nein“ ist eine Allaussage, belegt nur durch ein Beispiel (`eileiter_und_zu_alt`). Vorschlag: Satz
   `pruefenLesart true a ≠ .anspruch → anspruchW { a with eileiterZaehlt := .offen } = .nein`, oder „zum Beispiel“.
4. `frage_nach_eileiterschwangerschaft`: Die Frage nennt weder „alle übrigen Voraussetzungen sind erfüllt“ noch, dass die drei
   anderen Versuche erfolglos waren. Mit 40 ist die Antwort Nein, mit einem intakten Erfolg unter den vier Ja. Beides ergänzen.
5. `Anspruch.lean`, „Materialien“, ErläutRV 445: „Ebenso das Vorblatt derselben Regierungsvorlage.“ Der vorliegende Text der
   Regierungsvorlage (Allgemeiner und Besonderer Teil) enthält kein Vorblatt, die Aussage steht darin nur im Besonderen Teil.
   Am Vorblatt belegen oder streichen. Die Aussagen über die Ausschussberichte 450 und 551 konnten ebenfalls nicht geprüft
   werden (Texte lagen nicht vor).

## Klasse 3 (Lücke)

1. `CORRECTIONS.md`: Beide Ergebnisse ändern sich gegenüber dem bisherigen Modell (Partnerin: vorher Anspruch, jetzt keiner;
   Eileiterschwangerschaft: vorher nein, jetzt offen). Nach AGENTS.md gehört je eine Zeile dorthin.
2. `eroeffnetNeu` (schon vorher so): § 4 Abs 2 Satz 3 sagt nur „eine Schwangerschaft“, ohne „im Sinne des § 1a Abs. 2“. Dass
   auch beim selbst bezahlten Versuch eine intakte verlangt wird („Gleiches gilt“), ist naheliegend, aber eine Lesart und nicht
   als solche genannt.
3. `Versuch.eileiterschwangerschaft`: ErläutRV 369 verlangt für die Dokumentation Ultraschall unter Einbeziehung
   schwangerschaftsspezifischer Hormonparameter. Das steht weder im Docstring noch im Dateikopf.

## Klasse 4 (Wortlaut)

1. Abschnitt „Spannungen“: „nennt die „dokumentierten Eileiterschwangerschaft“ als eigenes Ende“ ist grammatisch schief; etwa
   „nennt in Z 3 den Nachweis „einer dokumentierten Eileiterschwangerschaft“ als eigenes Ende“.
2. Docstring `fuenfter_nach_eileiter`: „offen ist im Modell beides“ ist unverständlich; gemeint ist „ohne Entscheidung der
   Lesart ist das Ergebnis offen“.

## Geprüft ohne Fund

* Die Zitate aus ErläutRV 445, 464 und 369 stimmen Zeichen für Zeichen mit den Texten überein; Gesetzgebungsperioden und
  Beilagennummern passen. Die Gesetzeszitate im Kopf stimmen (Abweichungen nur im Leerraum der Textfassung).
* Richtung von `verbraucht_nachMaterialien_le`, `versuchGedeckt_nachMaterialien`, `lesart_materialien_weiter`; Grenzen in
  `eileiter_materialien_grenze`, `eileiter_spontan`, `eileiter_privat`; „Geltungsbeginn“ gegen §§ 9a, 10.
* Prüfblatt: §§ 3, 5a und 7 selbst nachgelesen, „ohne Wirkung“ auf den Anspruch trifft zu (§ 3 Abs 2 wirkt nur über den
  Verweis in § 4 Abs 4 Z 2 lit d, im Modell eine Tatsache). Der dort offene Punkt Rechtsprechung ist noch nachzutragen.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| Klasse 2.1 (vier Versuche nur nach Wortlaut) | Befund im Kopf von `IVFFondsG/Anspruch.lean` und Docstring von `frage_fuenfter_versuch` ergänzt. |
| Klasse 2.2 (§ 4 Abs 3, „nur die andere Ursache“) | „Nicht modelliert“ auf die Frau, die das Kind austragen will, und den Mann eingeschränkt. |
| Klasse 2.3 (Allaussage mit einem Beispiel) | Satz `anspruchW_nein_feststehend` für alle Anträge bewiesen, mit Anwendungsbeispiel. |
| Klasse 2.4 (Frage ohne Annahmen) | `frage_nach_eileiterschwangerschaft` nennt die Annahmen. |
| Klasse 2.5 (Vorblatt 445 BlgNR) | Belegt: Das Vorblatt derselben Regierungsvorlage ist eine eigene Datei auf parlament.gv.at und lag der Prüfung nicht vor; es sagt dasselbe. Unverändert. |
| Klasse 3 (CORRECTIONS.md) | Zwei Zeilen ergänzt. |
| Klasse 3 (intakte Schwangerschaft beim selbst bezahlten Versuch) | Bestehende Lesart der Eingabe `Versuch.schwangerschaft`, nicht Teil dieser Änderung; unverändert. |
| Klasse 3 (Dokumentation nach ErläutRV 369) | Im Kopf unter „Materialien“ ergänzt. |
| Klasse 4 | Beide Formulierungen berichtigt. |

Nach dem Review ergänzt (nicht Teil der Gegenprüfung): Für Versuche, die vor dem 1. Oktober 2018 begonnen wurden (§ 9a Abs 2,
§ 10 Abs 3), antworten `pruefen` und `anspruchW` mit `offen` (`altfall`, `altfall_grenze`); die allgemeinen Sätze tragen dafür
die Voraussetzung `altfall a = false`. Die Judikaturabfrage vom 23. 12. 2026 (im Modulkopf) ergab keine Entscheidung zu den
beiden Lesarten.
