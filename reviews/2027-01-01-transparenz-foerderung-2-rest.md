# Review: Bgld FTG und Tiroler Arbeitnehmerförderungsgesetz (§ 12 Abs 4), Fragen

Geprüft: `BgldFTG/Fristen.lean`, `TirAFG/Fristen.lean`, `Fragen/FoerdertransparenzRest.lean`, soweit gebraucht `Foerdertransparenz/Fristen.lean`.
Gegen die ganzen Texte beider Gesetze (Fassung 2. Januar 2027) und Tirol § 12 in der Fassung 2015 bis 2018.

| Klasse | Datei, Deklaration | Text | Modell | Vorschlag |
| --- | --- | --- | --- | --- |
| 1 | Fragen, `frage_bgld_vollstaendigkeit_2026` | Bgld § 9 Abs 3: „die Vollständigkeit der Anlage der Leistungsangebote samt deren Aktualisierung durch Vorlage von Vollständigkeitserklärungen an den Bundesminister für Finanzen zu bestätigen bzw. fehlende Leistungsangebote anzuführen und zu begründen“ | Frage: muss das Land erklären, dass die Angaben vollständig sind? „Ja“ | Fragen: Muss bis 1. März 2027 die Vollständigkeit bestätigt oder Fehlendes angeführt und begründet werden? Pflichtig ist die leistungsdefinierende Stelle (§ 5), Empfänger der Bundesminister für Finanzen. |
| 1 | Fragen, `frage_bgld_mitteilung_vierzehn_tage` | Bgld § 10 Abs 1: „spätestens innerhalb von 14 Tagen“. Ein Verbot der verspäteten Meldung steht nicht da. | „Darf das Land die Mitteilung am 17. März 2026 noch machen? Nein.“ | Fragen: „Ist eine Mitteilung am 17. März 2026 noch rechtzeitig? Nein.“ |
| 2 | TirAFG, Nicht modelliert und `@nicht-modelliert …/p7` | Tir § 7 Abs 2: „Die Parteien haben der Landesregierung innerhalb eines Monats nach der Neuwahl der Landesregierung so viele Personen vorzuschlagen … Wird ein Vorschlag nicht rechtzeitig erstattet, so ist die Bestellung ohne Vorschlag vorzunehmen.“ | Frist mit Ende und Rechtsfolge fehlt, Grund nur „Zuständigkeit“. | Monatsfrist mit Rechtsfolge modellieren (freier Tag offen), mindestens ausdrücklich nennen. |
| 2 | TirAFG, Nicht modelliert und `@nicht-modelliert …/p8` | Tir § 8 Abs 5: „Erfolgt keine Stimmabgabe binnen offener Frist, so gilt dies als Ablehnung.“ Abs 1: „binnen zwei Wochen dann einzuberufen, wenn …“ | „Organpflichten ohne Rechtsfolge im Gesetz“: für Abs 5 falsch. | Ablehnungsfiktion und Zwei-Wochen-Frist modellieren oder den Grund berichtigen. Auch § 5 Abs 3 und 4 (Darlehen, Bürgschaften) sind rechenbare Regeln, nicht bloß „Begriffe“. |
| 2 | BgldFTG, `zeitlichePflichtBgld`, `Geltungsbereich` | Bgld § 14 Abs 2: „gemäß § 2 Abs. 5 Z 1 und 2 durch Landesorgane sind jedenfalls ab 28. Februar 2026“ | `.privatwirtschaft` und `.hoheitlich` geben ab 28.2.2026 `ja`, auch wenn nicht ein Landesorgan meldet. Dafür nennt der Text kein Datum. | Eingabe „durch Landesorgan“; sonst `offen` oder als Lesart ausweisen. |
| 2 | BgldFTG, `vollstaendigkeitBgld` und Annahme „Vollständigkeit ab 2025“ | § 14 Abs 2 betrifft nur „Leistungsmitteilungen“; § 9 Abs 3 betrifft Leistungsangebote der leistungsdefinierenden Stellen. | Eine Funktion für § 9 Abs 3 und § 10 Abs 4; der Grund für `offen` 2025 (Z 3 erst ab 28.8.2026) passt auf § 9 Abs 3 nicht. | Trennen oder für § 9 Abs 3 eigenen Grund nennen (2025 nur ein Teiljahr) bzw. die Lesart dort anders entscheiden. |
| 2 | BgldFTG, `loeschungNachAbwicklungBgld`, Annahme „Ausnahme des § 12 Abs 8“ | Bgld § 12 Abs 8: „und eine selektive frühere Löschung gemäß Abs. 4 Z 6 nicht stattfindet“ | Selektive Löschung geht als `ausnahme = ja` ein und hebt die Pflicht für alle Daten auf (`nein`). „Selektiv“ erfasst nur einen Teil. | `ausnahme` nur für die entgegenstehende Verpflichtung; sagen, dass die Funktion noch nicht selektiv gelöschte Daten betrifft. |
| 2 | TirAFG, Geltungsbeginn, `loeschungFoerderverfahren` (Jahr < 2015) | § 12 Abs 4 (2027) enthält keine Einschränkung nach dem Ende des Verfahrens. Eine Übergangsregel ist nicht belegt. | Kopf behauptet: für Enden vor 2015 „gilt die frühere Fassung“. | Als offene Lesart formulieren („ob … ist nicht geprüft“), nicht als Tatsache. |
| 2 | BgldFTG, `leistungsmitteilungPflichtBgld` (Doc) | § 10 Abs 1: „oder aus Datenbanken des Dachverbands der Sozialversicherungsträger abgefragt werden können“ | Die Aufzählung zu `ausgenommen` nennt diese Ausnahme nicht. | Ergänzen, auch in Frage 1 („nicht schon anders gemeldet“ deckt sie nicht). |
| 3 | BgldFTG, Annahme „Unverzüglichkeit“ | § 10 Abs 1: „unverzüglich oder, wenn dies unzumutbar ist, …“ | „die Unzumutbarkeit ist eine eigene Eingabe“: es gibt keine. Auch ist `unverzueglich = nein` darstellbar und ergibt `offen`. | Satz berichtigen. |
| 3 | BgldFTG Befunde; Frage 1 | wie oben: unzumutbar sein kann nur die unverzügliche Meldung | „auch wenn die Mitteilung unzumutbar war/ist“ | „auch wenn die unverzügliche Mitteilung unzumutbar war“. |
| 3 | BgldFTG, Geltungsbeginn | § 14 Abs 2: „betreffend Leistungsmitteilungen“ | „Die Pflichten gelten …“ | „Die Pflichten zu Leistungsmitteilungen …“. |
| 3 | TirAFG, `@nicht-modelliert …/p12/abs3`; Zuordnung | Tir § 12 Abs 3: Verarbeitung „in anonymisierter Form zu statistischen Zwecken“ | „Schutzmaßnahmen nach dem Datenschutzgesetz 2000“ (alte Fassung). § 12 Abs 5 bis 7 ohne Zuordnung; `tools/stellen.py` meldet dafür Fehler. | Text berichtigen, Abs 5 bis 7 zuordnen, Abs 6 und 7 auch unter Nicht modelliert. |
| 3 | TirAFG, Nicht modelliert § 15; Geltungsbeginn | Tir § 15: „Dieses Gesetz tritt mit 1. Februar 1992 in Kraft.“ | „und Übergangsrecht“ (gibt es dort nicht); „in Kraft seit 1. Januar 2015 in der jetzt gelesenen Form“ (die gelesene Fassung gilt seit 2019). | Berichtigen. |
| 3 | Fragen, `frage_tir_loeschung_sieben_jahre`; TirAFG Beispiel-Doc | § 12 Abs 4: „in anhängigen Verfahren benötigt“; „Beendigung des Förderverfahrens“ | „kein anhängiges Verfahren“; „Ihre Förderung … wurde beendet“; „Eine anhängige Verfahren“ | „in keinem anhängigen Verfahren gebraucht“; „das Förderverfahren“; Grammatik. |

## Bestätigt
Wortlaut-Zitate beider Module stimmen wörtlich. Grenztage richtig: 16./17. März 2026; 1./2. März 2026 offen (Sonntag); 1. März 2027; Bgld 28.2. und 28.8.2026;
Löschung 1. Juni 2033 offen, 2. Juni fällig; 2036 offen bis 3. Juni (Pfingstmontag). Beispiele belegen, was ihre Kommentare sagen. Bgld: außer § 10 Abs 3 (Monat unklar, zu Recht offen) keine rechenbare Frist übergangen.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| Klasse 1: `frage_bgld_vollstaendigkeit_2026` | Frage umformuliert: Vollständigkeitserklärung abgeben oder fehlende Leistungsangebote anführen (§ 9 Abs 3 Bgld FTG); Antwort „Ja, bis 1. März 2027“. |
| Klasse 1: `frage_bgld_mitteilung_vierzehn_tage` | Frage umformuliert: „Ist eine Mitteilung ... noch rechtzeitig?“; Antwort „Nein“ mit Verweis auf die 14-Tage-Grenze (§ 10 Abs 1). |
| Klasse 2: Tirol § 7 Abs 2 (Monatsfrist ab Neuwahl) | Nicht gerechnet, im Modul unter Nicht modelliert mit Grund (Neuwahl-Datum nicht im Gesetz) und offen im PR. |
| Klasse 2: Tirol § 8 Abs 1 und 5 | Grund berichtigt: Fristen mit Rechtsfolge (Ablehnungsfiktion), nicht gerechnet, offen im PR. |
| Klasse 2: Tirol § 5 Abs 3 und 4 | Kein Fristenende: Voraussetzungen der Darlehen und Bürgschaften. Grund im Modul genannt. |
| Klasse 2: Bgld § 14 Abs 2 „durch Landesorgane“ | Eingabe `landesorgan` eingeführt; ohne Landesorgan für Z 1 und 2 ist die Pflicht `offen`, nicht `ja`. Beispiele angepasst. |
| Klasse 2: `vollstaendigkeitBgld` (2025) | Annahme neu begründet; die Zuordnung zu § 9 Abs 3 und § 10 Abs 4 als Lesart genannt. |
| Klasse 2: `loeschungNachAbwicklungBgld` | `ausnahme` nur die rechtliche Verpflichtung; die selektive Löschung nimmt nur die selektiv gelöschten Daten aus. |
| Klasse 2: Tirol Geltungsbeginn vor 2015 | Als offene Lesart formuliert (nicht geprüfte Fassung 1992 bis 2014), nicht als Tatsache. |
| Klasse 2: Dachverband-Ausnahme § 10 Abs 1 | Im Docstring genannt und in `ausgenommen` erfasst; Frage 1 nennt sie jetzt. |
| Klasse 3: Unverzüglichkeit, Befunde, Geltungsbeginn | Berichtigt (keine Eingabe „Unzumutbarkeit“; „Pflichten zu Leistungsmitteilungen“). |
| Klasse 3: § 12 Abs 3 und Abs 5 bis 7 Tirol | Zuordnung nachgezogen; § 12 Abs 3 als statistische Verwendung beschrieben. |
| Klasse 3: § 15 Tirol | „Übergangsrecht“ gestrichen; Inkrafttreten 1. Februar 1992 genannt. |
| Klasse 3: Fragen und Beispiele Tirol | Wortwahl korrigiert („anhängiges Verfahren“, „Ihre Daten“). |

Zur Erledigung nicht übernommen: Die Einordnung von § 5 Abs 3 und 4 als „rechenbare Regel“ beruht auf einem Begriff, den der Text
nicht als Frist verwendet; die Voraussetzungen bleiben unter Nicht modelliert.
