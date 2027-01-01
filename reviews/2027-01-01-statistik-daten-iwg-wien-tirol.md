# Review: Informationsweiterverwendung Wien (WIWG 2022) und Tirol (IWG 2021)

Nur gelesen (kein Build, kein RIS); Maßstab sind die vorgelegten Gesamttexte. Dateien unter `AustrianLawLean/`.

## Klasse 1 (falsches Ergebnis oder falsche Aussage)

1. `IWG/Gemeinsam.lean`, `kulturDauerZulaessig`: Wien § 13 Abs 3 und Tirol § 13 Abs 5 erlauben mehr als zehn Jahre („im Allgemeinen“ bzw. „grundsätzlich“ höchstens zehn; „Wird es für mehr als zehn Jahre gewährt“, folgt die Überprüfung im elften Jahr). Das Modell gibt für 121 Monate `false`; der Docstring sagt „eine Ausnahme nennt das Gesetz nicht“. Beides ist falsch.
2. `WienWIWG/Rechtsschutz.lean`, Befunde: „Zu § 15 Abs 1 und § 17 Abs 1 nennt der Text keinen Fristbeginn“. § 17 Abs 1 sagt „innerhalb von vier Wochen ab Einlangen des Antrages“ (im Kopf derselben Datei zitiert). Richtig ist die Aussage nur für § 15 Abs 1.
3. `WienWIWG/Ersuchen.lean`, `verlaengerteBearbeitungsEnde`: § 6 Abs 5 verlängert „die in Abs. 3 genannte Frist um vier Wochen“, also auch die Frist der Zugangsregelung. Das Modell hat kein `vorrang` und liefert immer acht Wochen ab Einlangen.
4. `Fragen/WeiterverwendungLaender.lean`, `frage_wiwg_verlaengerung`: Gefragt wird nur nach „umfangreich“, Antwort „Ja“. § 6 Abs 5 verlangt „umfangreichen und komplexen Ersuchen“ (Tirol dagegen „oder“).
5. `Fragen/…`, `frage_iwg_tirol_verlangen`: „Bis 15. Dezember, wenn die Behörde die Mitteilung an diesem Tag zugestellt hat“. Maßgeblich ist die Zustellung am 1. Dezember, nicht am 15.
6. `TirIWG/Verfahren.lean`, `verlangenFrist`, `bescheidFrist`, Befunde: Dass §§ 32, 33 AVG nur „Lesart“ seien und keine Postlaufregel gelte, trifft für das Bescheidverfahren des § 14 voraussichtlich nicht zu: Nach Art I Abs 2 Z 1 EGVG (im Repo zitiert in `BgldJagdG/Jagdausschuss.lean`) gilt das AVG für das behördliche Verfahren der Verwaltungsbehörden. Dann wäre das Ende fest (nicht `offen`) und ein am letzten Tag zur Post gegebenes Verlangen rechtzeitig. Gegen EGVG und Rechtsprechung prüfen; für § 5 bleibt die Frage eigenständig.
7. `TirIWG/Verfahren.lean`, Kopf (COVID-19): Das Tiroler Vorgängergesetz LGBl. Nr. 4/2007 sei im Frühjahr 2020 in Kraft gewesen. Dieselbe Datei führt §§ 5 und 14 dieses Gesetzes seit 26. August 2015 als geltend (§ 20 Abs 2 hebt 4/2007 auf). Derselbe Satz steht in den beiden Wiener Dateien.
8. `IWG/Gemeinsam.lean`, „Geltungsbeginn“: Vor Inkrafttreten gebe es `none` „in den Gesetzesmodulen“. Solche Funktionen zu § 13 und § 14/§ 15 gibt es nicht. Auch „Fassung seit 15. Juli 2021“ für Wien widerspricht „Seit 9. Juli 2022“ in `Ersuchen.lean`.

## Klasse 2 (fehlende Ausnahme, falsche Grenze)

1. `Gemeinsam`, `zweiMonateVorher`, `ueberpruefungRechtzeitig`, `veroeffentlichungspflichtSeit2019`: Die Digitalisierung von Kulturbeständen ist ausgenommen (Wien § 13 Abs 2 letzter Satz; Tirol § 13 Abs 5 „Die Abs. 1, 2 und 3 gelten nicht“). Fehlt.
2. `altbestandEndetSpaetestens`: Nur am 17. Juli 2013 bestehende Vereinbarungen, mit Ausnahmen (Wien „nicht unter die Ausnahmen des Abs. 2 und Abs. 3“; Tirol entsprechend, mit offenbar verfehlten Verweisen). Beides fehlt.
3. `Ersuchen.lean`, `@key p6/abs2/satz2-3`: Neubeginn der Frist und „gilt das Ersuchen als nicht eingebracht“ sind nirgends umgesetzt; `bearbeitungsEnde` kennt keine Präzisierung.
4. `verlaengerteBearbeitungsEnde`: „umfangreich und komplex“ ist weder Eingabe noch Annahme. Für die verspätete Verständigung nennt § 6 Abs 5 keine Rechtsfolge; Docstring und Frage sagen dennoch „keine Verlängerung“ ohne Lesartvermerk.
5. `bearbeitungsEnde` und Rechtsschutz: § 3 Abs 2 (nur § 6 Abs 3 Z 2, 4 und Abs 4 bis 6 für ausgenommene Dokumente) und § 6 Abs 7 (Bildungs- und Forschungseinrichtungen) werden weder geprüft noch in den Fragen genannt.
6. `TirIWG`, `saeumnis`: § 14 Abs 3 setzt voraus, dass der Antrag nicht „erledigt“ wurde. Das ist keine Eingabe; auch ein erledigter Antrag gibt `ja`.
7. `vertragsangebotBearbeitung`: § 14 Abs 2 verweist auf den ganzen § 5 Abs 5, also auch auf acht Wochen. Nur vier sind gerechnet.
8. `mindestensMonateVorher`: „zwei Monate vor“ ist vorwärts mit Klemmung gerechnet. Rückwärts vom 28. Februar wäre der 28. Dezember der späteste Tag, nicht der 31. Die offene Lesart entscheidet das Modell.
9. `grenzkostenZulaessig`: Die Ausnahmen (Wien § 8 Abs 4, Tirol § 7 Abs 2) und die Unentgeltlichkeit von Forschungsdaten (Wien § 8 Abs 1, Tirol § 1 Abs 4) fehlen im Docstring und als Eingabe.

## Klasse 3 (Wortlaut, Dokumentation)

1. Satzzählung Wien § 13 Abs 2 um eins verschoben: zwei Monate ist Satz 4, 16. Juli 2019 Satz 5, Überprüfung Satz 2; ebenso die `@key`/`@nicht-modelliert`-Tags.
2. Keine wörtlichen Zitate: `Gemeinsam` „…Durchführungsrechtsaktes“ bei Wien § 14 Abs 2 (Text: „Durchführungsrechtsakts“) und „mindestens alle drei Jahre“ („mindestens jedoch alle“); `Rechtsschutz` „binnen vier Wochen ab Zugang des Vertragsangebots“ („innerhalb von …“); `TirIWG` zweimal „spätestens innerhalb von drei Wochen“ („spätestens aber innerhalb“).
3. `TirIWG`: Der 15. Dezember 2026 ist ein Dienstag, nicht Donnerstag. Beim `verlangenFrist`-Beispiel steht „Einlangen“ statt Zustellung.
4. `wochenEnde_frueh` beweist nicht „die Verschiebung macht es nie kürzer“ (nur `frueh`). `bescheidFrist_nie_frueher` sagt nichts über Antragsenden.
5. `Rechtsschutz` „Geltungsbeginn“: „prüfen den Stichtag nicht“ widerspricht `antragFristAb`; § 23 Abs 2 knüpft an anhängige Verfahren, nicht an den Zugang.
6. `Gemeinsam` sagt, freie Tage prüften die Gesetzesmodule; bei § 7 Abs 6 bis 8 WIWG geschieht das nicht, trotz § 18 Abs 2.
7. `grenzkostenZulaessig`: Der Docstring lässt „Maßnahmen zum Schutz vertraulicher Geschäftsinformationen“ weg. Der Verweis auf `state/work/…/PRUEFBLATT.md` zeigt nicht ins Repository.

## Geprüft ohne Befund

Zahlen und Grenzen: Wien § 6 Abs 2 und Tirol § 5 Abs 2 (höchstens 14 Tage); Wien § 6 Abs 3 und Tirol § 5 Abs 5 (4 und 8 Wochen, Anzeige 3 Wochen); Wien § 7 Abs 6 bis 8 (2, 2, 3 Monate); Wien § 8 Abs 6, 7 und Tirol § 7 Abs 3, 5 (Zins plus 5 Punkte); Wien § 14 Abs 2 und Tirol § 15 Abs 3 (höchstens 2 Jahre); 18. Juli 2043; Wien §§ 15, 16 (4, 8, 2 Wochen); Tirol § 14 Abs 4, 6 (2, 8 Wochen). Beispieltage (1. und 6. Dezember 2026 als Beginn, 29.12., 4.1., 26.1., 1.2.) stimmen.

## Erledigung

| Befund | Erledigung |
|---|---|
| Klasse 1.1 Kulturbestände | Geändert: `kulturUeberpruefungFaellig` (mehr als 120 Monate = Überprüfung ab dem elften Jahr); keine Höchstgrenze mehr behauptet; Ausnahme nicht geregelt, Kopf vermerkt. |
| Klasse 1.2 § 17 Fristbeginn | Befund korrigiert (§ 17 Abs 1 nennt Einlangen). |
| Klasse 1.3 Verlängerung bei Zugangsregelung | Geändert: `verlaengerteBearbeitungsEnde` nimmt `vorrang`; bei Vorrang `none` (nicht gerechnet). |
| Klasse 1.4 „umfangreich und komplex“ | Geändert: Frage und Docstring nennen beides; Prüfung der Voraussetzung bleibt Eingabe. |
| Klasse 1.5 Tirol Frage Verlangen | Antworttext präzisiert (Zustellung am 1. Dezember). |
| Klasse 1.6 AVG für Tirol (EGVG) | Offen: Befund im Tirol-Kopf ergänzt; Geltung des AVG nicht geprüft, Ende bleibt `offen`. Gegenprüfung EGVG steht aus. |
| Klasse 1.7 COVID-Kopf | Geändert: Vorgänger und Fassung 2015 (Tirol) richtig benannt; Hemmung für Tirol als offene Frage. |
| Klasse 1.8 Geltungsbeginn | Geändert: Abschnitt neu gefasst (Wien 9. Juli 2022, Tirol §§ 5, 14 seit 26. August 2015, §§ 13, 15 seit 15. Juli 2021). |
| Klasse 2.1 Kulturbestände als Ausnahme | Nicht geregelt im Modell; im Kopf „Nicht modelliert (gemeinsam)“ aufgeführt, Aufrufer muss ausschließen. |
| Klasse 2.2 Altbestand-Ausnahmen | Nicht modelliert, im Kopf genannt. |
| Klasse 2.3 Präzisierung Neubeginn | Tag von `@key` auf `@nicht-modelliert` geändert. |
| Klasse 2.4 „umfangreich“ ohne Voraussetzung | wie 1.4. |
| Klasse 2.5 § 3 Abs 2, § 6 Abs 7 | § 3 Abs 2 im Kopf als nicht geprüft; § 6 Abs 7 war schon genannt. |
| Klasse 2.6 Säumnis bei erledigtem Antrag | Docstring: Eingabe nur für nicht erledigte Anträge. |
| Klasse 2.7 Vertragsangebot acht Wochen | Docstring und Stellenliste: nur vier Wochen gerechnet, acht nicht. |
| Klasse 2.8 Monatsfrist rückwärts | Offen: Funktion rechnet vorwärts von der Veröffentlichung; Rückwärtsrechnung vom Inkrafttreten nicht modelliert (Lesart offen). |
| Klasse 2.9 Grenzkosten-Ausnahmen | Kopf „Nicht modelliert (gemeinsam)“ ergänzt. |
| Klasse 3.1 Satzzählung Wien § 13 Abs 2 | Geändert: Satz 2 Überprüfung, Satz 4 zwei Monate, Satz 5 Veröffentlichung 2019, Satz 6 Kultur; Tags neu. |
| Klasse 3.2 Zitate | Geändert: „Durchführungsrechtsakts“, „innerhalb von vier Wochen ab Zugang“, „spätestens aber innerhalb von drei Wochen“. „mindestens jedoch alle drei Jahre“ war korrekt. |
| Klasse 3.3 Dienstag | Geändert: 15. Dezember 2026 ist Dienstag. |
| Klasse 3.4 `wochenEnde_frueh` | Docstring eingeschränkt. |
| Klasse 3.5 Rechtsschutz Stichtag | Geändert: `antragFristAb` prüft den Stichtag, Kopf korrigiert. |
| Klasse 3.6 § 7 Abs 6–8 freie Tage | Offen: keine Verschiebung gerechnet; im Kopf genannt (Befund). |
| Klasse 3.7 Grenzkosten-Docstring, Pfad | Pfadverweis entfernt; Docstring unverändert (Schutz vertraulicher Geschäftsinformationen steht in der Kostenliste im Kopf). |
