# Review: Steiermärkisches Volksrechtegesetz, Landesebene (§§ 14 bis 18, 34 bis 38, 79, 80, 82 bis 115)

**K1: 0 · K2: 3 · K3: 5 · K4: 5**

Schwellen, Fristenden und Einspruchsberechtigte stimmen mit meiner unabhängigen Rechnung überein. Vor dem Merge sollten K2-1 bis K2-3 behoben werden. Inoffiziell, keine Rechtsauskunft.

Geprüft: `AustrianLawLean/StmkVolksrechteG/{LandesEinspruch,LandesBefragung,LandesEingaben}.lean`, `AustrianLawLean/Fragen/VolksrechteSteiermarkLand.lean`, dazu die wiederverwendeten Definitionen. Grundlage: die abgerufene Gesamtfassung; RIS nicht neu abgefragt, Rechtsprechung nicht nachgeprüft. Klassen: 1 falsches Ergebnis, 2 überzogen oder irreführend, 3 kleiner, 4 Prosa.

## Antworten aus Schritt 1 (nur Gesetzestext und Signaturen)

| Fall | Mein Wert | Modell |
|---|---|---|
| Befragung Land, 17.000 | Ja (Gegenstand zulässig) | gleich |
| Bezirk mit 30.000 | 6.000 (kleinere Zahl, Lesart) | gleich |
| Befragung über eine Person | Nein (§ 82 Abs 3) | gleich |
| 150 Stimmberechtigte Einspruch | Nein (200), außer Sonderberechtigte | gleich |
| Einleitung Volksbegehren 1.700 | Ja | gleich |
| Petition an den Landtag, Wohnsitz Wien | Nein (§ 110 Abs 2 Satz 3), sofern kein steirischer Wohnsitz | gleich |
| Eingangsmitteilung, zwei Wochen | Ja (Sachbearbeiter und Erreichbarkeit) | gleich |
| Mündliche Beschwerde, unzuständig | verweisen | gleich |
| Vier Wochen ab Montag 4.1.2027 | 1.2.; Ende am freien Tag: nächster Werktag | gleich |
| Ein Drittel von 48 | 16 | gleich |
| Sechs Monate ab 4.1.2027 | 5.7.2027 (4.7. ist Sonntag) | gleich |
| Vier Wochen rückwärts (§ 91) | 28. Tag davor; freier Tag offen | Land gleich, Gemeinde anders (K3-2) |
| 50 Gemeinden (§ 82 Abs 4 lit f) | nur bei gleichlautenden Beschlüssen | Bedingung fehlt (K2-1) |
| Sechs Monate, Entscheidung 1.10.2019, Stand 1.1.2027 | abgelaufen | `offen` (K3-1) |

## K2

**K2-1 `LandesBefragung.lean`, `befragungVerlangtLand` (`.gemeinden`): „gleichlautend“ fehlt.** § 82 Abs 4 lit f: „von mindestens 50 der Gemeinden des Landes Steiermark auf Grund gleichlautender Gemeinderatsbeschlüsse“. `befragungVerlangtLand (.gemeinden 50) = some true`, auch wenn die 50 Beschlüsse verschiedene Fragen tragen; die Bedingung ist weder Eingabe noch im Docstring oder unter „Nicht modelliert“ genannt. Dasselbe gilt für `feststellungFaellig`. Beim Antrag (`gemeindeAntragZulaessig`) ist sie Eingabe.
Vorschlag: `.gemeinden (zahl : Nat) (gleichlautend : Bool)` mit Grenzsatz.

**K2-2 `LandesBefragung.lean`, `befragungsStimmrecht`: Stimmliste weder Eingabe noch ausgewiesen.** § 95 Abs 1 erfasst die am Tag der Anordnung Stimmberechtigten in Stimmlisten, Abs 3 erklärt die §§ 25 bis 29 LTWO (Verzeichnisse, Abschluss) für sinngemäß anwendbar. `befragungsStimmrecht .ja false false false = .ja`, ohne dass die Person in einer Stimmliste steht. § 94 Abs 1 stellt auf den Tag der Befragung ab; wer erst nach der Anordnung stimmberechtigt wird, ist der Grenzfall, den der Text nicht auflöst. § 95 Abs 1 und 3 stehen auch nicht unter „Nicht modelliert“. Die Gemeindeseite (`befragungTeilnahme`) hat die Eingabe `imVerzeichnis`.
Vorschlag: Eingabe `inStimmliste : Wertung` wie in der Gemeinde, oder die Auslassung mit diesem Grenzfall ausweisen und die Antwort bei „nicht erfasst“ `offen` lassen.

**K2-3 `LandesBefragung.lean`, Kopf „Geltungsbeginn“: falsche Daten.** Außer §§ 82, 84, 85 und 95 sollen „die übrigen hier modellierten Bestimmungen in dieser Form seit 1. Jänner 1987 oder früher“ gelten. § 90 (`LST40009058`) und § 94 (`LST40009062`) gelten in dieser Form seit 14. Oktober 2005 (LGBl. Nr. 94/2005; § 195 Abs 5 nennt § 94 Abs 1 und den Entfall von § 90 Abs 2 lit d). Die Funktionen ohne `…Ab` rechnen also davor mit einer Fassung, die nicht galt, und der Kopf sagt das Gegenteil.

## K3

**K3-1 `LandesBefragung.lean`, `unterstuetzungRechtzeitig` und `feststellungFaellig`: Frühjahr 2020 bleibt für immer offen.** § 89 Abs 4: „jedenfalls aber nach sechs Monaten“. `unterstuetzungRechtzeitig ⟨2019,10,1⟩ ⟨2027,1,1⟩ = .offen` und `feststellungFaellig ⟨2019,10,1⟩ ⟨2027,1,1⟩ 0 = .offen`. Keine Unterbrechung oder Verlängerung reicht bis 2027; `binnen` begrenzt das `offen` deshalb auf das verlängerte Ende und gibt für dieselben Daten `nein`.
Vorschlag: dieselbe Begrenzung (`offenBis`) verwenden, mit Grenzsatz.

**K3-2 `LandesBefragung.lean`, `befragungsAuflageBeginn` gegen `auflageVorTagRechtzeitig`.** § 91 Satz 1 und § 138 (Gemeinde) verlangen beide die Auflage „während der letzten vier Wochen“ vor dem Tag. Beginn 8.3.2027, Tag 4.4.2027: Land `.offen`, Gemeinde `false`. Eine der beiden Lesarten ist im anderen Modul nicht genannt. Der Docstring verweist für Satz 2 auf die Gemeinde, für Satz 1 nicht auf den Unterschied.
Vorschlag: den Unterschied unter „Lesarten“ nennen oder angleichen.

**K3-3 `@key` über dem Modellierten.** `LandesEinspruch.lean` `einleitungSchwelle` trägt `p16/abs1` und `p16/abs2`, bildet aber nur die Unterschriftenzahl ab; der Inhalt nach lit a bis c (Entwurf, Begründung, Aufstellung) ist nirgends Eingabe des Einleitungsantrags und nicht ausgewiesen. Ebenso fehlen „den politischen Bezirk zu bezeichnen“ (§ 16 Abs 3, § 84 Abs 2) und die Nennung der zustellungsbevollmächtigten Gemeinde (§ 87 Abs 1 Satz 2). `befragung_nachreichen` (`p86/abs3`) beweist nur den Ausschluss eines anderen Einbringers, nicht die sechs Wochen.
Vorschlag: Eingaben oder `@nicht-modelliert` ergänzen, für § 86 Abs 3 einen Grenzsatz zum 42. Tag.

**K3-4 `LandesEingaben.lean`: § 115 Abs 1 Satz 1 behauptet, aber nicht vorhanden.** Die Lesarten sagen, `punktAufzuklaeren` werde für das Land übernommen; im Modul kommt die Funktion in keiner Definition und keinem Satz vor. `@key p115/abs1` an `beschwerdeWeiterleitung` deckt nur Satz 2 und 3.
Vorschlag: Grenzsatz zu `punktAufzuklaeren` mit `@key` je Satz.

**K3-5 `beschwerdeWeiterleitung` und `frage_stmk_land_muendlich`: Lesart nicht ausgewiesen.** § 115 Abs 1: Satz 2 ordnet die Weiterleitung für alle beim unzuständigen Organ eingebrachten Beschwerden an, Satz 3 für mündliche die Verweisung. Dass die Verweisung die Weiterleitung ersetzt (und nicht hinzutritt), ist die naheliegende Lesart, steht aber nicht unter „Lesarten“; die Antwort sagt ohne Vorbehalt „Nein“.

## K4

* `LandesEinspruch.lean`, Docstring `aeusserung_land_grenze`: „wie in § 122 für die Gemeinde (`aeusserungRechtzeitig`)“. Die Funktion setzt § 123 Abs 2 um.
* `LandesEingaben.lean`, „Geltungsbeginn“: § 195 Abs 12 nennt weder § 110 noch § 114. Das Datum 1. September 2025 stimmt mit den RIS-Dokumenten überein, die Fundstelle trägt es nur für § 115 Abs 1 Satz 1.
* `LandesBefragung.lean`, Lesart „Schwellen“: „Ein Drittel der Mitglieder des Landtages“ steht in Anführungszeichen, ist aber nicht der Wortlaut („von mindestens einem Drittel der Mitglieder des Landtages“).
* `LandesBefragung.lean`, „Nicht modelliert“: es fehlen § 83 Abs 3, § 86 Abs 2, § 97 und § 98 Abs 3 (§ 95 Abs 1 und 3 siehe K2-2).
* `Fragen/VolksrechteSteiermarkLand.lean`: `frage_stmk_land_einspruch` verschweigt, dass daneben etwa der Zustellungsbevollmächtigte allein berechtigt sein kann; `frage_stmk_land_petition` setzt voraus, dass auch kein zweiter Wohnsitz in der Steiermark besteht (der Text verlangt „Wohnsitz“, nicht Hauptwohnsitz).

## Ohne Befund

Schwellen 17.000, 85.000, 1.700, 8.500, 20 v.H. oder 10.000, 2 v.H. oder 1.000 (aufgerundet, Lesart ausgewiesen), Drittel, zehn und 50 Gemeinden; Einspruchsberechtigte nach §§ 34, 79, 107; vier, sechs und drei Wochen; Postlauf (Lesart im Modul `Volksrechte`); Kuvert nach § 98 Abs 2; §§ 92 und 63 gleichlautend; §§ 111, 115 Abs 4 und 5 gegenüber §§ 182, 186 gleichlautend. Die Jahresfrist nach § 37 Abs 2 rechnet ab der Vorlage (ausgewiesene Lesart; ein `ja` hängt an ihr). Alle Fragen beginnen mit Ja oder Nein.

## Erledigung

| Fund | Was getan wurde |
| --- | --- |
| K2-1 (§ 82 Abs 4 lit f ohne ‚gleichlautend‘) | `Verlangen.gemeinden` und `feststellungFaellig` haben die Eingabe `gleichlautend`; Grenzfälle mit `false`. |
| K2-2 (§ 94, § 95 ohne Stimmliste) | `befragungsStimmrecht` hat `inStimmliste`; stimmberechtigt, aber in keiner Liste: `offen` (Lesart im Doc-Kommentar). |
| K2-3 (Geltungsbeginn §§ 90, 94) | Kopf berichtigt. |
| K3-1 (§ 89: nach 2020 ewig `offen`) | `unterstuetzungRechtzeitig` begrenzt `offen` auf das verlängerte Ende; Beispiel 2027. |
| K3-2 (Unterschied zur Gemeinde bei der Auflage) | Im Kopf als Lesart benannt. |
| K3-3 (`@key` zu weit) | `einleitungInhalt` modelliert die lit a bis c; §§ 84 Abs 2 Satz 1 und 87 Abs 1 Satz 2 unter ‚Nicht modelliert‘; `befragung_nachreichen` prüft die sechs Wochen. |
| K3-4 (`punktAufzuklaeren` nicht verwendet) | In `beschwerde_land_fristen` geprüft. |
| K3-5 (Verweisen statt Weiterleiten) | Als Lesart im Kopf; Antwort der Frage ohne Pflichtbehauptung. |
| K4 | § 122 → § 123 Abs 2; § 195 Abs 12 und Fassungsdaten der §§ 110 bis 115 nach Vergleich der früheren Dokumente berichtigt; Umschreibung in ‚…‘; ‚Nicht modelliert‘ ergänzt; beide Fragen ergänzt. |

Zusätzlich nach dem Review: frühere Fassungen verglichen (§ 82 Abs 4 lit f: bis 31. Dezember 2014 80 Gemeinden) und Rechtsprechung zu den
modellierten Paragraphen nachgetragen.
