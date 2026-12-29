# Review NÖ Sportgesetz und StBSpG-DVO (29. 12. 2026)

Umfang: NOeSportG/Befugnisse.lean, StBSpGDVO/{Ausbildung,Nachweise}.lean, beide Fragen-Dateien, Befund APneu; gegen die lokalen Gesetzestexte (Schritt 1 vor den Modellen). Art: 1 falsches Ergebnis, 2 Grenze/Frist, 3 Prosa überzieht, 4 Stil. Kürzel: B = NOeSportG/Befugnisse, A = StBSpGDVO/Ausbildung, N = StBSpGDVO/Nachweise.

| Nr | Datei:Zeile | Art | Befund (Beleg) | Vorschlag |
|---|---|---|---|---|
| 1 | A:105-110 (auch 44-47, 23-25) | 1 | § 12 Abs 4 Z 1: nach Wiederholung der ganzen Prüfung darf ein einzelnes „nicht genügend“ nur „noch einmal“ wiederholt werden. Das Modell kennt das nicht: nach dieser einen Wiederholung gibt `[(.nichtGenuegend,1)]` wieder `gegenstandWiederholen`. Z 1/Z 2 fehlen in Zitat und Lesarten; „sagt der Text nicht“ ist insoweit falsch. | Eingabe „nach Gesamtwiederholung“ (dann Grenze 1 nach dieser), Z 1 zitieren, Frage 3 anpassen. |
| 2 | B:113-114, 130, 142 | 1 | § 15 Abs 2 Z 6 verlangt „fachliche Befähigung **und praktische Betätigung**“ (auch für § 28 Abs 1, Z 6). Die praktische Betätigung fehlt: mit bloßer Prüfung kommt `ja`. | Zweite Wertung `praktischeBetaetigung` in beiden Funktionen. |
| 3 | B:147-150 | 1 | § 26 Abs 1 „dürfen **nur** Personen zugelassen werden, die …“ ist notwendig, nicht hinreichend; das Modell gibt bei 17 + verlässlich `ja` = Zulassung (AGENTS: „nur wenn“). Beispiel B:224-225 ebenso. | Sonst `offen` bzw. Name/Doc „Voraussetzungen nach Abs 1 erfüllt“. |
| 4 | N:121-131 | 1 | Neuerliche Anzeige, `wesentlicheAenderung := offen`, alle Nachweise da und anerkannt, Versicherung da: beide Antworten ergäben `vollstaendig`, Modell sagt `offen` (feststehend schlägt offen). | Bei offen `vollstaendig`, wenn Nachweise und Anerkennung ja. |
| 5 | N:118, 42-45, 151-155 | 1/3 | EBA (§ 42 Abs 4) befreit hart auch von Abs 5 S 2 („Jedenfalls … Haftpflichtversicherung“, dort neuerliche Anzeige). Offene Lesart im Code entschieden; „(Befund unten)“ gibt es nicht, kein Satz zeigt den Unterschied. | Bei EBA + neuerlich + ohne Versicherung `offen`; Verweis streichen. |
| 6 | N:79-131 | 1/3 | § 42 Abs 1 gilt nur für Personen „eines anderen Bundeslandes oder eines anderen Staates“. Keine Eingabe, keine Annahme: für Steirer kommt `unvollstaendig`. | Feld bzw. Annahme im Kopf. |
| 7 | N:95-96, 119 | 3 | Abs 5 verlangt eine „**entsprechende**“ Haftpflicht (§ 2: 10 Mio je Schadensfall). `versicherung : Bool` ist nicht an `summeAusreichend` gebunden; Doc sagt nur „besteht“. Ferner: Abs 2 (Anerkennung „der Nachweise nach Abs. 1“) wird bei neuerlicher Anzeige ohne Änderung für Z 6 nicht geprüft. | Doc: „ausreichend nach § 2“; Annahme zu Abs 2 nennen. |
| 8 | B:152-155; Fragen/NOeSportG:31-33 | 3 | § 26b verpflichtet „Erziehungsberechtigte und Begleitpersonen“ sicherzustellen; nicht das Kind. „Muss es einen Helm tragen? Ja“ und Doc „Helmpflicht“ unterschlagen den Adressaten (auch: unbegleitetes Kind). | Antwort: Erziehungsberechtigte/Begleitpersonen müssen dafür sorgen. |
| 9 | site/beitraege/befunde/APneu.md:2 | 3 | Helm-Satz: „beim Befahren der Piste“, Text auch „pistenähnliches freies Gelände“, Adressaten fehlen, passt nicht unter den Titel Alter. | Ergänzen oder streichen. |
| 10 | A:125-127, 82-84 | 3 | § 8 Abs 1: „in Summe mindestens 5-tägigen Winter- **und** Sommereignungstest“. `eignungstestOk 5` gilt auch für 5 Tage nur Winter; Satz sagt „erfüllt ihn“. | Zwei Eingaben (Winter, Sommer > 0) oder nur „Tagesmaß erfüllt“. |
| 11 | A:135-141 | 3 | Satz „Sind zwei Gegenstände nicht genügend …“ trägt `rest = []`, gilt also nur ohne weitere Gegenstände; Kommentar nennt das nicht. | `hr` streichen (Beweis über `filter`). |
| 12 | N:157-162 | 3 | „Fehlt bei der ersten Anzeige ein Nachweis“: bewiesen nur für `staatsangehoerigkeit = false`. | Hypothese als Disjunktion der fünf. |
| 13 | A:53-54 | 3 | „§ 6 Abs 2 (Praxis), die hier nicht gelesen sind“: § 6 Abs 2 steht in dieser Verordnung (14 Tage, halb Sommer/Winter); „§ 10 … Zulassung“ (mit § 4 Abs 3) entscheidet über Zulassung, ist also kein Stoff, den man so abtun kann. A:51-52: § 8 Abs 3 Z 5 (und Grade Z 1-3) entscheidet, ist kein „Katalog“. | Als „noch nicht modelliert“ führen; nur § 4 StBSpG ungelesen. |
| 14 | A:105-110, 146 | 1 | `folge []` = `bestanden` (auch `folgeAm` am 13. 11. 2023): ohne jede Beurteilung „mit Erfolg bestanden“. | Leere Liste `none`. |
| 15 | A:31-32; B:149-155 | 2/3 | A-Kopf: Stichtag vor 13. 11. 2023 ergibt `none` – nur `folgeAm`; `dauerOk`, `eignungstestOk`, `aufstiegOk` (und `summeAusreichend`) kennen keinen Stichtag. B: `schilehrerAusbildung`/`helmWinter` antworten auch für Stichtage vor 2015. | Aussage auf die Funktionen mit Stichtag beschränken. |
| 16 | B:53-55 | 3 | Gegenlesart widerspricht sich: „bis zum Ablauf des Tages vor dem Geburtstag“ ist die Hauptlesart, soll aber am Geburtstag Pflicht ergeben. | „bis zum Ablauf des Geburtstags“. |
| 17 | B:6, 12-13, 69 | 3 | Titel „Helmpflichten (… 26c …)“, § 26c ist nicht modelliert („Eingabe, nicht modelliert“ widersprüchlich). | 26c aus Titel und Fassung nehmen oder modellieren. |
| 18 | B:113 | 3 | Feld-Doc „Prüfung nach Anlage A.8“ gilt auch für `bergfuehrer`; § 28 Abs 2 nennt Anlage A.7. | Doc: A.8 (Schischule) bzw. A.7 (Bergführer). |
| 19 | A:27; N:30 | 3 | „keine im RIS gefunden und gelesen (Abfrage nicht gemacht …)“: „keine gefunden“ ohne Suche. | „RIS-Judikatur nicht abgefragt“. |
| 20 | B:204-232; A:165-169 | 4 | Grenzen nicht beidseitig: Tag vor dem 24. und vor dem 15. Geburtstag fehlen, ebenso `dauerOk 60 29 = false`. | Drei Beispiele ergänzen. |
| 21 | B:70; B:62-71; N:54 | 4 | § 27 hat keinen Abs 2; § 14 fehlt bei „Nicht modelliert“; „§ 1 bis § 41 … siehe Ausbildung“ schließt den hier modellierten § 2 ein. | Berichtigen. |

## Schritt-1-Antworten
NÖ: § 15 Abs 2: Sammelplatz und Büro und Z 1-7 (24. Geburtstag genügt, Vortag nicht); § 28 Abs 1: Z 1, 2, 4-7 ohne Alter. § 26: 17. Geburtstag genügt, plus Verlässlichkeit, nur notwendig. § 26b/c: unter 15, Pflicht der Erwachsenen, keine Strafe in § 32.
NÖ offen/Nachbarn: Maß der „praktischen Betätigung“, Begleitperson; §§ 15a, 19, 20 (2 Monate, 5. folgende Wintersaison, 1 Monat/1. 12.), 21 Abs 2 (Entzug), 30.
Stmk: § 7: 90 = 60 + 30; § 8: 5 Tage Winter und Sommer, 1000 hm in höchstens 1:45; § 10 Abs 2: § 4 StBSpG, Kurs/Lehrgang, Hochtouren II, Praxis; § 12: bestanden ohne NG, 1 NG höchstens zweimal, nach Gesamtwiederholung noch einmal. Offen: Zahl der Gesamtwiederholungen.
Stmk: § 42/43: nur andere Länder/Staaten, erstmals; 6 Nachweise, anerkannt; EBA frei; neuerlich nur bei Änderung, Versicherung immer. § 45: 13. 11. 2023.

Nicht geprüft: Fassungsdaten und Dokumentnummern (LNO…/LST…), Judikaturangaben, frühere Fassungen; kein Lean-Build.

## Erledigung

Alle 21 Befunde sind geprüft; die folgenden sind erledigt (Befund-Nummern wie oben):

| Nr | Erledigung |
|---|---|
| 1 | `folgeNachGesamt` (offen für einen Gegenstand nach Gesamtwiederholung); `folge` bleibt für die Einzelprüfung; Kopf Nr. 4/5 |
| 2 | Feld `praktischeBetaetigung` in `Bewerber`, in `bewilligung` und `bergfuehrer` |
| 3 | `schilehrerNichtAusgeschlossen` (nur notwendige Bedingung, Ergebnis „steht nicht entgegen“) |
| 4 | `nachweis`: offen bei offener Wesentlichkeit prüft die Nachweise; Beispiel |
| 5 | EBA ohne Versicherung: `offen` (Kopf Nr. 2 neu) |
| 6 | Feld `anderesLandOderStaat`, Ergebnis `nichtAnwendbar` |
| 7 | Doc zu `versicherung` (Summe nach § 2) |
| 8 | Doc und Frage: Erziehungsberechtigte und Begleitpersonen sind Adressaten |
| 9 | Befund (Übergabe) nennt Adressaten; Piste |
| 10 | Doc „in Summe“: Winter- und Sommertest zusammen (der Wortlaut sagt „in Summe“) |
| 11 | `zwei_nicht_genuegend_ganze` ohne `rest = []` |
| 12 | Doc: Hypothese ist die Staatsangehörigkeit |
| 13 | Nicht-modelliert-Liste berichtigt (§ 6 Abs 2, § 10 Abs 2) |
| 14 | `folgeAm` gibt `none` bei leerer Beurteilung |
| 15 | Geltungsbeginn nennt, welche Funktionen einen Stichtag tragen |
| 16 | Gegenlesart der Helmpflicht neu gefasst |
| 17 | Titel ohne § 26c (§ 26c bleibt im Kopf als nicht modelliert) |
| 18 | Doc: Anlage A.8 (Schischule) bzw. A.7 (Bergführer, § 28 Abs 2) |
| 19 | RIS-Judikatur: „keine Abfrage“, keine Behauptung „keine gefunden“ |
| 20 | Grenzbeispiele: Vortag des 24. und 15. Geburtstags, `dauerOk 60 29` |
| 21 | § 27 ohne Abs 2, § 14 unter „Nicht modelliert“, § 1 bis 41 eingegrenzt |

Befund 1 ist mit dem Wortlaut von § 12 Abs 4 Satz 3 Z 1 nicht entschieden, sondern als offen geführt. Befund 10 folgt dem Wortlaut „in Summe“ und ist kein Fehler im Modell.
