# Review: `AustrianLawLean/SbgGSG/Bringungsrecht.lean`, `AustrianLawLean/Fragen/SbgGSG.lean`, Prüfblatt und Abgleich (S.GSG, 10000188)

Nur gelesen (kein Build, kein RIS-Abruf). Vorfassungen und Kundmachung LGBl 79/2014 liegen nicht vor und sind nicht erraten. Die Wochentage stimmen.
Die „…“-Zitate der beiden Lean-Dateien und des Abgleichs stehen so im Text (§§ 2, 14, 16, 22, 24). Blind gelöst ergaben Fristenden und Strafdeckel dieselben Werte.

## Klasse 1: falsches Ergebnis oder falsche Aussage

- **K1-1** `Bringungsrecht.lean:20-21, 122-125, 150-158, 199-201`; `Fragen/SbgGSG.lean:7`: „Einräumung, Tat oder Rechnung aus der Zeit vor 2014: `offen`“ stimmt nicht.
  `inFassung` prüft in den Fristen nur `geltendAm`: `dreiJahresfrist ⟨2013,6,14⟩ ⟨2016,6,14⟩` gibt `.ja`, mit späterem Antrag `.nein`; `zweiWochenFrist ⟨2014,11,20⟩ ⟨2014,12,3⟩` gibt `.ja`.
  `faelligkeit` prüft gar kein Datum, `strafrahmen .zeichen .nein … ` sagt auch vor 2014 `keineUebertretung`. `beispiel_dreijahresfrist_vorfassung` deckt das nicht auf, weil beide Tage vor dem Stichtag liegen.
  Behebung: auch `beginn` bzw. `zugang` durch `inFassung` führen (samt Beispiel) oder die Aussage auf den Tag der Geltendmachung einschränken und die Altfälle begründen.
- **K1-2** `Fragen/SbgGSG.lean:34-39`: „ohne Bewilligung errichtet“ trägt die Strafe nicht. § 22 Abs 1 Z 1 verlangt eine Bringungsanlage entgegen Gesetz, Verordnung oder Bescheid; eine Bewilligung nennt § 7 Abs 1
  nur für die Inbetriebnahme von Seilwegen mit Personenbeförderung, andere Anlagen sind anzuzeigen (§ 7 Abs 2). Ob die Seilbahn überhaupt Bringungsanlage ist (§ 3 Abs 1) und wogegen verstoßen wurde, setzt `tat = .ja` still voraus.
  Die Übersichtszeile zum Betrag („Anlage ohne Bewilligung“) hat denselben Fehler.

## Klasse 2: überzogen oder Bedingung fehlt

- **K2-1** `Bringungsrecht.lean:101-108`: `ja` = „die Pflicht zur Einräumung entsteht“. Es fehlen der Antrag des Grundeigentümers (§ 2 Abs 1 lit a), die Zustimmung nach Abs 5 (Werks- oder Lagerplatz) und das Projekt nach Abs 9
  („darf … nur eingeräumt werden, wenn“). Als Eingaben führen oder im Docstring und in „Nicht modelliert“ als ungeprüft nennen.
- **K2-2** `Bringungsrecht.lean:10, 45-47`: § 2 Abs 10 Satz 3 zweiter Halbsatz ist nicht modelliert. Umfasst das Recht Errichtung **oder Ausgestaltung** (§ 1 Abs 2 Z 1), läuft die Frist ab Bewilligung der Inbetriebnahme bzw. unbeanstandeter Überprüfung.
  Welcher Beginn gilt, ist eine Rechtsregel und keine bloße Tatfrage; wer die Einräumung als `beginn` eingibt, erhält ein falsches `nein`. Das Prüfblatt führt § 1 entsprechend zu Unrecht als „no effect“.
- **K2-3** `Fragen/SbgGSG.lean:15-18`: „Können Sie … eine Entschädigung verlangen? … ja“. Geprüft ist nur die Frist, nicht der Anspruch (vermögensrechtlicher Nachteil, kein Übereinkommen). Antwort: „Die Frist ist noch offen.“
- **K2-4** `Fragen/SbgGSG.lean:24-32`: Die Frage sagt „schickt Ihnen die Rechnung am 1. Juni“, der Satz rechnet den 1. Juni als **Zugang** (so auch `Bringungsrecht.lean:44`). Kommt die Rechnung am 3. Juni an, ist „15. Juni“ falsch.
- **K2-5** `Bringungsrecht.lean:75-78, 122-125`: Die COVID-Hemmung nennt das Prüfblatt eine offene, ungeprüfte Lesart; das Modell gibt trotzdem festes `.nein`, auch für Fristen, die über März/April 2020 laufen.
  Ob §§ 1, 2 COVID-19-VwBG greifen (vor allem beim Antrag nach § 14 Abs 4 an die Behörde), ist hier an keinem Text geprüft. Prüfen oder dort `offen` geben.
- **K2-6** `Bringungsrecht.lean:227-231`: Docstring „Z 1 hat die dreifache Obergrenze der Z 2 und 3“, der Satz `strafrahmen_drittel` enthält nur `.anlage` und `.hinderung`, `.zeichen` fehlt.

## Klasse 3: Wortlaut oder Prüfblatt

- **K3-1** `Bringungsrecht.lean:119-120`: „`nein`: … versäumt (… der Anspruch besteht damit noch nicht)“ ergibt keinen Sinn; gemeint ist wohl: Die Frist ist notwendige Bedingung, bei `nein` kann er nicht mehr geltend gemacht werden.
- **K3-2** `Bringungsrecht.lean:101`: „ohne zumutbare Bringungsmöglichkeit“; § 2 Abs 2 Z 1 sagt „keine oder nur eine unzulängliche“.
- **K3-3** `Bringungsrecht.lean:11, 119`: § 14 Abs 4 als Antrag „bei Einbeziehung“; Satz 1 erfasst auch die Erhöhung des Anteils (Frist ab Rechtswirksamkeit des Beschlusses). Ebenso die Übersichtszeile zum Antrag.
- **K3-4** `Bringungsrecht.lean:15-16`: § 24 (`LSB40016610`) trägt im Zwischenspeicher den 29.11.2014, nicht den 1.12.2014.
- **K3-5** `Bringungsrecht.lean:236-239`: Der Docstring zu `verhandlungVorher` nennt den Zeitpunkt nicht (Verhandlung **bis zum 1.12.2014**, § 24 Abs 1 und 2).
- **K3-6** Prüfblatt Abschnitt 3: „(Vwgh, Lvwg, Vfgh, Justiz): 0 Treffer“; der Index belegt nur Vwgh, Lvwg und Vfgh (so auch der Modulkopf).
- **K3-7** Prüfblatt Abschnitt 4: Überschrift „vor dem Modell gerechnet“, darunter nur „standen in den Beispielen, bevor gebaut wurde“. Das ist nicht dasselbe und belegt keine unabhängige Handrechnung.
- **K3-8** Übersichtszeile Entschädigung: „ab der rechtskräftigen Einräumung oder ab Inbetriebnahme“ liest sich als Wahl; die Bedingung aus K2-2 und die Beendigung von Maßnahmen fehlen.

## Klasse 4: Prosa

- **K4-1** `Bringungsrecht.lean:197, 213, 227`: „3,000 €“ und „1,000 €“ heißen auf Deutsch drei bzw. ein Euro; richtig „3.000 €“.
- **K4-2** `Bringungsrecht.lean:75-77`: Satz unverständlich („§ 33 AVG … gelten … nicht eigens“), obwohl das Modell die Verschiebung nach § 33 Abs 2 AVG als eine Lesart rechnet.
- **K4-3** `Bringungsrecht.lean:109-110`: „keinen anderen Weg, der öffentliche Interessen nicht verletzt“ gibt die vier Eingaben nicht wieder (Abs 6 fehlt).
- **K4-4** `Bringungsrecht.lean:196`: `tat` als „entgegen dem Gesetz gehandelt“ passt nicht zu Z 2 und 3 (und lässt bei Z 1 Verordnung und Bescheid weg).
- **K4-5** `Fragen/SbgGSG.lean:24-25`: Die Frage enthält die Antwort („bis zum 15. Juni 2026 … Bis wann ist das?“).

## Zweite Durchsicht (nach Erweiterung)

Nur gelesen (kein Build, kein RIS). Zuerst Gesetzestext und Signaturen, dann das Modell. Fristenden, Strafrahmen um 2002 und 2014 und der Beitrag am Ausscheidenstag stimmen mit der eigenen Lösung überein.
Beide VwGH-Zitate (»…«) stehen wörtlich in Ra 2024/07/0161 Rz 23 und 24. Dateien unter `AustrianLawLean/SbgGSG/`.

### Klasse 1: falsches Ergebnis oder falsche Aussage

- **K1-1** `Anlagen.lean`, `sicherungspflichtEigentuemer`: § 12 Abs 7 gilt nur, wenn ein Recht abgeändert oder aufgehoben wird („Antrag gemäß Abs 3“). Das Modell gibt `.nein ↦ .ja` für jede laufende Anlage,
  also Sicherungspflicht des Grundeigentümers neben § 3 Abs 3. Behebung: Eingabe `abgeaendertOderAufgehoben`; ohne sie nie `.ja`.
- **K1-2** `Fragen/SbgGSG.lean`, Dateikopf: „Vor 1. Dezember 2014 sagt das Modell nichts (`offen`)“ ist falsch (`zweiWochenFrist` ab 1971, `strafrahmen` ab 2002, `beitragErloschen`, §§ 9, 15, 20 ab 1970/71).
  Behebung: auf die Fragen bzw. die betroffenen Funktionen einschränken.

### Klasse 2: Bedingung fehlt oder überzogen

- **K2-1** `Bringungsrecht.lean`, `einraeumungPflicht`: § 2 Abs 4 Satz 3 („Andere erforderliche Bewilligungen … vor der Einräumung … einzuholen“) fehlt; `.ja` auch ohne nötige Bewilligung. „Nicht modelliert“ nennt von Abs 4 nur
  Rodung und Wasser. Altverfahren nach § 24 Abs 2 sind keine Eingabe. Behebung: Eingabe (oder ausdrücklich als ungeprüft nennen).
- **K2-2** `Bringungsrecht.lean`, `projektHindertNicht`: § 2 Abs 9 verlangt auch, dass die Anlage den Voraussetzungen des § 3 Abs 2 entspricht (allenfalls mit Auflagen). Docstring und Eingabe nennen nur das geeignete Projekt.
- **K2-3** `Gemeinschaft.lean`, `einbeziehungPflicht`: „anderer als der im § 1 Abs 1 genannten Grundstücke“ ist keine Eingabe (nur Klammer im Docstring). Behebung: Eingabe.
- **K2-4** `Gemeinschaft.lean`, `erklaerungHindertEinwendungenNicht`: Ra 2020/07/0060 (Beschluss) betrifft die Zustimmung zur Neufestsetzung der **Anteile** und schließt nur „stichhaltige materielle Gründe“ aus (Rz 9, 10).
  Modell und Docstring: jede „Festsetzung“, alle Gründe. Behebung: einschränken, Weiteres als Analogie kennzeichnen.
- **K2-5** `Anlagen.lean` `duldungWasserSchnee`, `Fragen` `frage_slbg_schnee`: § 6 Abs 2 gilt nur für an eine **Bringungsanlage** angrenzende Grundstücke und nur für die **notwendige** Schneeablagerung. Die Frage sagt „Güterweg“
  (nicht jeder ist Bringungsanlage, § 3 Abs 1) und antwortet „Ja“. Behebung: beide Bedingungen als Eingabe oder in Frage und Antwort.
- **K2-6** `Anlagen.lean`, `rueckuebertragungPflicht`: „Eingelöste oder enteignete Grundstücke“ steht nicht in den Eingaben. Ob Abs 8 eine Aufhebung oder Abänderung voraussetzt (Stellung in § 12), ist offen und nirgends genannt:
  Das Modell gibt `.ja` auch für die Fläche eines benützten Weges.
- **K2-7** `Bringungsrecht.lean`, `dreiJahresfrist`: Berührt die Frist 2020, ist alles `offen`, auch eine sicher rechtzeitige Handlung (`⟨2018,1,10⟩ ⟨2018,2,1⟩`). Eine Hemmung verlängert nur. Behebung: bis zum rechnerischen Ende `.ja`.
- **K2-8** `Bringungsrecht.lean`, `beruehrtCovid`: prüft nur das unverschobene Ende. `zweiWochenFrist ⟨2020,3,7⟩ ⟨2020,3,24⟩` (Ende Samstag 21.3., verschoben 23.3.) gibt `.nein`, obwohl die verschobene Lesart in die Hemmungszeit reicht.
  Ebenso `dreiJahresfrist ⟨2017,3,21⟩`. Behebung: das verschobene Ende prüfen.

### Klasse 3: Wortlaut und Belege

- **K3-1** `Anlagen.lean`, `aufhebungPflicht`: Wer antragsberechtigt ist (§ 12 Abs 1 Satz 3), sagt der Docstring nicht.
- **K3-2** `Gemeinschaft.lean`, Rechtsprechung: Ra 2024/07/0161 ist ein Kärntner Fall zum K-GSLG; die Sätze zu § 13 Abs 3 S.GSG sind Wiedergabe in den Gründen. Das sollte dastehen.
- **K3-3** `Bringungsrecht.lean`, `zweiWochenFrist`: Die Rechnung mit der Aufforderung (§ 16 Abs 2 Satz 2) ist stillschweigend vorausgesetzt; als Annahme nennen.

### Klasse 4: Prosa

- **K4-1** `Fragen`, `frage_slbg_einspruch`: „wenn die Rechnung an diesem Tag … eingelangt ist“ bezieht sich auf den 15. Juni; richtig „am 1. Juni“.
- **K4-2** `Fragen`, `frage_slbg_entschaedigung`: Ja/Nein-Frage ohne „Ja“/„Nein“ am Anfang (je Tag beantworten). „Sie haben … ein Bringungsrecht über Ihr Grundstück bekommen“: eingeräumt wird es anderen.
- **K4-3** `Bringungsrecht.lean`, „Nicht modelliert“: „§ 33 AVG und die Hemmung … gelten … nicht eigens“ widerspricht den Lesarten (beide werden berücksichtigt) und ist unverständlich. „Spring 2020“ ist Englisch.

### Drei nicht modellierte Stellen gelesen
§ 8 (Mitbenützung gegen Beitrag), § 17 (Aufsicht, Sachwalter), § 23 (Übergang 1955/1970): keine ändert ein Ergebnis für heutige Fälle. § 8 Abs 1 gehört bei `tat` in § 22 mitbedacht (befugte Mitbenützung ist kein Verstoß).

## Erledigung (zweite Durchsicht)

| Befund | Erledigt durch |
| --- | --- |
| K1-1 § 12 Abs 7 | `sicherungspflichtEigentuemer` verlangt `abgeaendertOderAufgehoben` |
| K1-2 Kopf der Fragen | Aussage zu Tagen vor 2014 eingeschränkt |
| K2-1 § 2 Abs 4 Satz 3 | `einraeumungPflicht` mit Eingabe `andereBewilligungen` |
| K2-2 § 2 Abs 9 | `projektHindertNicht` mit Eingabe `entsprichtParagraph3` |
| K2-3 § 13 Abs 3 | `einbeziehungPflicht` mit Eingabe `andereGrundstuecke` |
| K2-4 Ra 2020/07/0060 | auf Zustimmung zur Neubeanteilung und materielle Gründe beschränkt, Rest als Analogie |
| K2-5 § 6 Abs 2 | Eingaben `angrenzend`, `notwendig`; Frage neu gefasst |
| K2-6 § 12 Abs 8 | Eingaben `eingeloestOderEnteignet`, `rechtBeendet` (ohne sie `offen`) |
| K2-7, K2-8 Frühjahr 2020 | `fristErgebnis`: bis zum gewöhnlichen Ende `ja`, verschobenes Ende geprüft, offen nur bis zum verlängerten Ende; Beispiel `sbggsg_beispiel_frist_2020` |
| K3-1, K3-2, K3-3 | Antragsberechtigte, Kärntner Fall und Rechnung mit Aufforderung im Text genannt |
| K4-1 bis K4-3 | Fragen und „Nicht modelliert“ neu gefasst |
