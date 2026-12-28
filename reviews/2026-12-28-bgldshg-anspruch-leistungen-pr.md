# Semantische Zweitprüfung: Bgld. SHG 2024, §§ 6 bis 48 (Anspruch, Leistungen, Verfahren, Fragen)

Datum: 28. Dezember 2026. Geprüft: `AustrianLawLean/BgldSHG/Anspruch.lean`, `Leistungen.lean`, `Verfahren.lean`,
`AustrianLawLean/Fragen/SozialhilfeBurgenland.lean`. Vorgehen: Zuerst eigene Antworten aus Gesetzestext und Signaturen, dann Vergleich mit dem
Code. Grundlage ist der gespeicherte Gesetzestext; nichts neu abgerufen, nichts gebaut, keine Datei außer diesem Bericht geändert. Die
Rechtsprechungsabschnitte der Module wurden nicht nachgeprüft. Keine Rechtsauskunft.

Klassen: 1 falsches Ergebnis; 2 fehlende Bedingung oder zu bestimmt; 3 kleinere Unschärfe im Modell; 4 Text.

## Funde

| Nr. | Klasse | Datei und Deklaration | Wortlaut | Fund und Vorschlag |
|---|---|---|---|---|
| 1 | 1 | `Leistungen.lean:258`, `foerderungEndet` | § 17 Abs 8 Satz 2: „Besorgt die namhaft gemachte Betreuungskraft gleichzeitig die 24-Stunden-Betreuung für die pflegedürftige Person und wird dafür bereits eine Förderung aus Landesmitteln gewährt“ | Die zweite Voraussetzung fehlt. `foerderungEndet .vierundzwanzigStunden .ja true false = .ja`, auch wenn für die 24-Stunden-Betreuung nichts aus Landesmitteln gefördert wird; dann gilt nur Satz 1, richtig ist `offen`. Vorschlag: Parameter `dafuerLandesfoerderung`, Schranke nur bei beidem; Beispiel und Docstring anpassen. |
| 2 | 2 | `Leistungen.lean:176`, `foerderungsvoraussetzungen` | § 17 Abs 8 Satz 2: „kann eine Förderung nach dieser Bestimmung nur gewährt werden, sofern keine andere Betreuungskraft gemäß Abs. 2 namhaft gemacht werden kann“; Abs 7 Z 2 und 3 | Der Satz ist eine Gewährungsvoraussetzung, sie fehlt: Antrag mit selbst besorgter, vom Land geförderter 24-Stunden-Betreuung und anderer verfügbarer Kraft ergibt `ja`. Ebenso bleibt unberücksichtigt, dass bei 24-Stunden-Betreuung ohne berücksichtigungswürdigen Einzelfall oder bei Heimunterbringung die Förderung sofort wieder endet. Vorschlag: Felder ergänzen oder als Annahme im Docstring ausweisen (Satz 2 jedenfalls als Feld). |
| 3 | 2 | `Leistungen.lean:190`, `ausbildungsFristende` | § 17 Abs 4 Z 4 lit d: „aus besonders berücksichtigungswürdigen Gründen kann die Frist für den Abschluss der Ausbildung erstreckt werden“ | Nach Fristablauf liefert das Ende hart `nein` (Beispiel: 3. März 2027), obwohl erstreckt werden kann. Vorschlag: Eingabe zur Erstreckung als `Wertung` mit Voreinstellung `.offen`, danach `offen` statt `nein`. Nebenbei: Die Förderung ist privatrechtlich (§ 14 Abs 3), das AVG gilt nach § 37 dort nicht; die Begründung der Verschiebung nennen. |
| 4 | 2 | `Verfahren.lean:170`, `entscheidungRechtzeitig` | § 42 Abs 2: „ohne unnötigen Aufschub, spätestens jedoch binnen drei Monaten“ | `ja` für jeden Bescheid bis zum Fristende. Die drei Monate sind nur die Höchstfrist; ein Bescheid innerhalb davon kann verspätet sein. Vorschlag: Eingabe `ohneUnnoetigenAufschub` (Voreinstellung `.offen`), oder Funktion und Docstring auf die Höchstfrist benennen (`…HoechstfristGewahrt`). |
| 5 | 2 | `Leistungen.lean:225`, `pruefTakt` | § 17 Abs 4 Z 6: „es sei denn, die namhaft gemachte Betreuungskraft verfügt über die Berufsberechtigung […]; in diesem Fall hat die Überprüfung in den Pflegegeldstufen 4 bis 7 einmal monatlich stattzufinden“ | Stufe 3 mit diplomierter Kraft ergibt fest `monatlich`. Die Ausnahme („es sei denn“) nimmt die Grundregel weg und regelt nur Stufe 4 bis 7; ob bei Stufe 3 monatlich oder gar nicht geprüft wird, ist offen. Auch `none` bei diplomierter Kraft und abweichendem Bedarf ist nur eine Lesart (der Vorbehalt steht im ersten Satzteil). Vorschlag: beides als offene Lesart führen. |
| 6 | 2 | `Anspruch.lean:236`, `verfolgungVerlangt` | § 7 Abs 6 Satz 1: „Ansprüche gegen Dritte, bei deren Erfüllung Leistungen nach diesem Gesetz nicht oder nicht im erhaltenen Ausmaß erforderlich wären“ | Diese Voraussetzung fehlt: Für jeden Anspruch gegen Dritte kommt `ja`, auch wenn seine Erfüllung am Bedarf nichts ändert. Vorschlag: Eingabe `wuerdeLeistungMindern`. |
| 7 | 2 | `Anspruch.lean:249`, `kuerzungVerboten` | § 7 Abs 6 Satz 2: „Solange der Hilfesuchende alle gebotenen Handlungen zur Durchsetzung solcher Ansprüche unternimmt, dürfen ihm …“ | Der Satz nennt nur, wann nicht gekürzt werden darf. `kuerzungVerboten .nein .ja = .nein` (und ebenso bei nicht erforderlicher Leistung) schließt daraus, Kürzen sei nicht verboten. Vorschlag: außer bei `ja` und `ja` das Ergebnis `offen`. |
| 8 | 2 | `Leistungen.lean:101`, `unterbringungZulaessig` | § 15 Abs 2: „Es ist darauf Bedacht zu nehmen, dass […] ausgeschöpft wurden und die tatsächliche Notwendigkeit der Unterbringung vorliegt.“ | „Bedacht“ regiert beide Halbsätze. Der Code behandelt die Ausschöpfung weich (`offen`), die Notwendigkeit hart (`nein`). Vorschlag: die harte Notwendigkeit im Kopf als Lesart nennen und begründen (etwa § 4 Abs 2) oder wie die Ausschöpfung behandeln. |
| 9 | 2 | `Anspruch.lean:48` (Befund), `Verfahren.lean` (Befund, `strafhaft_ruht_nie_mit_anspruch`) | § 21 Abs 2: „Für den Zeitraum von maximal 90 Tagen sind zweckgebundene Leistungen wie Mietkosten […] weiterzugewähren.“ | Der Befund sagt, § 21 Abs 1 Z 2 regle neu nur die vorbeugende Maßnahme. Das beweist kein Satz, und es übergeht Abs 2 und 3: An das Ruhen knüpft die Weiterzahlung der Miete, was mit „Keinen Anspruch“ in § 6 Abs 6 Z 4 in Spannung steht. Vorschlag: den letzten Halbsatz streichen und die Spannung im Befund nennen. |
| 10 | 2 | `Fragen:35`, `frage_bestattung` | § 6 Abs 2: „sofern dieses Gesetz nicht anderes bestimmt, nur Personen gewährt werden, die ihren Hauptwohnsitz und ihren tatsächlichen Aufenthalt im Burgenland haben“; § 12 Abs 1: „einfachen Bestattung“ | Die Frage sagt nur „im Burgenland stirbt“. Ob die Voraussetzungen des § 6 für die verstorbene Person gelten, sagt § 12 nicht; die Antwort „Ja, darauf besteht ein Anspruch“ ist zu bestimmt. Außerdem fehlt, dass 4 000 Euro die Kosten einer einfachen Bestattung sein müssen. Vorschlag: in der Frage „mit Hauptwohnsitz im Burgenland“ und „eine einfache Bestattung kostet 4 000 Euro“. |
| 11 | 2 | `Fragen:49`, `frage_stufe_vier` | § 15 Abs 3: „Stufe 0 bis 3 oder von einem anderen Staat beziehen“; § 18 Abs 1: „Zur Feststellung der Pflege- und Betreuungserfordernisse ist ein pflegerisches oder ärztliches […] Gutachten einzuholen.“ | Die Antwort gilt nicht für Pflegegeld Stufe 4 aus einem anderen Staat, und „ohne Gutachten“ verschweigt das Gutachten zu den Pflegeerfordernissen. Vorschlag: „Ja, bei österreichischem Pflegegeld ab Stufe 4 wird die Notwendigkeit angenommen. Wie viel Pflege nötig ist, wird trotzdem durch ein Gutachten festgestellt.“ |
| 12 | 3 | `Verfahren.lean:151`, `zustaendig` | § 39 Abs 1 Z 2: „(teilstationäre Betreuung, vertragliche Kostenersätze, Hauskrankenpflege, Wundmanagement, Kurzzeitpflege)“ | Stationäre Pflege steht nicht in der Liste; `zustaendig .pflegeStationaer true = .landesregierung` ist eine nicht ausgewiesene Lesart (§ 39 Abs 4 und § 15 sprechen für die Bezirksverwaltungsbehörde). Vorschlag: als Lesart nennen oder offen lassen. |
| 13 | 3 | `Verfahren.lean:268`, `neubemessungWirksamAb` | § 48 Abs 5 und 6 (Minderung, höhere Leistung) | Für gleiche Höhe ordnet der Text keinen Tag an; die Funktion liefert fest den 1. Oktober 2024. Vorschlag: `Option Datum`, `none` bei `gleich`. |
| 14 | 3 | `Leistungen.lean:112`, `kostenStufe` | § 15 Abs 4: „können die Kosten […] vorläufig auf Basis der Pflegegeldstufe 4 […] übernommen werden“ | `some 4` sieht wie eine feste Anordnung aus; das „können“ steht nur im Docstring. Vorschlag: Ergebnis mit `Wertung` oder Namen wie `kostenStufeMoeglich`. |
| 15 | 3 | `Anspruch.lean:318`, `ueberfuehrungErsatzfaehig` | § 12 Abs 2: „Abs. 1 gilt im Übrigen sinngemäß.“ | `ja`, auch wenn Nachlass oder Verpflichtete die Überführung tragen; der Verweis auf Abs 1 fehlt. Vorschlag: Eingabe zur anderweitigen Deckung oder Einschränkung im Docstring. |
| 16 | 3 | `Anspruch.lean:275`, `bekleidungsbeihilfeHoechstCent` | § 10 Abs 2: „kann […] zusätzlich zur Leistung gemäß Abs. 1 […] gewährt werden“ | Dass Hilfe zum Lebensunterhalt bezogen wird, ist weder Eingabe noch ausgewiesene Annahme. Der Docstring spricht von „Anspruch“, obwohl keiner besteht (§ 9 Abs 2). |
| 17 | 3 | `Anspruch.lean:333`, `darlehenZulaessig` | § 13 Abs 1: „sozialen Gefährdung ausgesetzt sind und der Hilfe der Gemeinschaft bedürfen“ | Der Name sagt „zulässig“, geprüft werden nur zwei Schranken. Vorschlag: Abs 1 als Eingabe oder Name `darlehensSchrankenGewahrt`. |
| 18 | 3 | `Verfahren.lean:222`, `beschwerdeRechtzeitig`, `aufschiebendeWirkung` | § 48 Abs 7: „Dies gilt auch für Beschwerdeverfahren.“ | Für Beschwerden über Ersatz oder Rückerstattung zu Leistungen vor dem 1. Oktober 2024 gilt das alte Recht; die Funktionen haben weder Datum noch Hinweis im Docstring. |
| 19 | 4 | `Fragen:49` und `Fragen:55`, `frage_stufe_vier`, `frage_urlaub_zehn_tage` | | Weder Frage noch Antwort nennen das Burgenland. Vorschlag: „im Burgenland“ in die Frage. Bei der Urlaubsfrage auch Lebensgefährten nennen (§ 21 Abs 3: „Angehöriger oder Lebensgefährten“). |
| 20 | 4 | `Fragen:43`, `frage_selbstbehalt` | | „den rechnet das Modell nicht“ ist Werkzeugsprache. Vorschlag: „Dazu kommt ein Beitrag aus dem Einkommen, soweit es über dem Höchstsatz liegt.“ |
| 21 | 4 | `Fragen:28`, `frage_fuenf_jahre_niedergelassen` | § 6 Abs 2: „Hauptwohnsitz und ihren tatsächlichen Aufenthalt“ | „wohnen“ reicht nicht; in der Antwort Hauptwohnsitz und tatsächlichen Aufenthalt nennen. |
| 22 | 4 | `Leistungen.lean` `aufteilung_vollstaendig`; `Fragen` `frage_selbstbehalt`, `frage_beschwerde` | | Kurzname kommt in der Bibliothek schon vor (`EStG/Sonderzahlungen`, `Fragen/Produkthaftung`, `Fragen/EuropawahlAblauf`). Namen sollen projektweit eindeutig sein. |

## Ohne Fund

Fünf-Jahres-Grenze (am Jahrestag erfüllt), Ausschluss ab sechs Monaten gegen Ruhen ab mehr als sechs Monaten, zwei Jahre Hauptwohnsitz mit
sechs Monaten Unterbrechung, Selbstbehalt und Wochenstunden je Stufe, Auslandsaufenthalt ab acht Tagen, Ruhen ab dem zweiten Tag,
Inkrafttreten des § 10 Abs 3 am 30. Dezember 2025, Ende der Beschwerdefrist über Karfreitag, § 48 Abs 3 bis 7.

## Erledigung

| Nr. | Ergebnis |
|---|---|
| 1 | Behoben: `foerderungEndet` hat die Eingabe `dafuerLandesfoerderung`; die Schranke gilt nur, wenn beides zutrifft. |
| 2 | Behoben: Feld `kraftBesorgt24MitLandesfoerderung` in `Antrag17`; die Gründe des Abs 7 prüft `foerderungEndet` (im Docstring genannt). |
| 3 | Behoben: neue Funktion `ausbildungRechtzeitig` mit der Erstreckung als Wertung; die Verschiebung ist als Lesart genannt. |
| 4 | Behoben: Name `hoechstfristGewahrt`, Docstring nennt den unnötigen Aufschub. |
| 5 | Behoben: Stufe 3 mit diplomierter Kraft ohne Takt (`none`), als Lesart genannt; bei abweichendem Bedarf ordnet der Satz ebenfalls keinen Takt an. |
| 6 | Behoben: Eingabe `wuerdeMindern` in `verfolgungVerlangt`. |
| 7 | Behoben: `kuerzungVerboten` ist außer bei `ja` und `ja` offen. |
| 8 | Behoben: Notwendigkeit und Ausschöpfung stehen beide unter `bedacht`. |
| 9 | Behoben: Halbsatz gestrichen, die Spannung zu § 21 Abs 2 genannt. |
| 10, 11, 19, 20, 21 | Behoben: Fragen neu gefasst. |
| 12, 18 | Behoben: Lesart und Vorbehalt zu § 48 Abs 7 ausgewiesen. |
| 13 | Behoben: `neubemessungWirksamAb` gibt für gleiche Höhe `none`. |
| 14 | Behoben: Name `kostenStufeMoeglich`. |
| 15, 16 | Behoben: Docstrings. |
| 17 | Behoben: Name `darlehensSchrankenGewahrt`. |
| 22 | Behoben: Sätze umbenannt. |

Die Korrekturen wurden nicht noch einmal gegengelesen. Der frühere Bericht zu diesem Paket nennt die alten Namen.

## Nachtrag: Schlussdurchsicht

Ein weiterer KI-Agent hat den Gesetzestext Satz für Satz neben die Definitionen und die Korrekturen oben gelegt. Geändert wurde:

| Deklaration | Änderung |
|---|---|
| `Verfahren.ruhtStationaer` | Trägt keiner der genannten Träger die Kosten, ist das Ergebnis `nein`, auch bei einer Aufnahme vor dem Jahr 2000 (vorher `offen`). |
| `Leistungen.foerderungsvoraussetzungen` | § 17 Abs 8 Satz 2 nennt eine notwendige Bedingung: Ist sie erfüllt, ist das Ergebnis `offen` (vorher `ja`), fehlt sie, bleibt es `nein`. |
| Befund zu Strafhaft und Ruhen | Auf die unbedingte Freiheitsstrafe begrenzt; vorbeugende Maßnahmen nennt nur § 21 Abs 1 Z 2. |
| `Leistungen.spitalUeberEinMonat` | Gegenlesart genannt (mindestens zwei Aufenthalte von je einem Monat). |
| `frage_sechs_monate_haft` | Die Frage lautet jetzt auf den Anspruch. |
