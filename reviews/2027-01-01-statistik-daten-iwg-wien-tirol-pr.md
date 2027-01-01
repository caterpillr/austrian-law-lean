# Review: WIWG 2022 (Wien) und IWG 2021 (Tirol)

## Blindantworten (nur aus dem Gesetzestext) gegen Modell
Alle 7 Fragen stimmen überein: Wien 29.12.2026; 4.1.2027 (§ 18 Abs 2); Verlängerung 26.1.2027, Mitteilung bis 22.12. (Datum 1.12. angenommen);
Bescheidantrag 29.12. (Zugang = 1.12.). Tirol 29.12. (bei Umfang/Komplexität 26.1.2027); 3./4.1.2027 offen; Verlangen 15.12.
Abweichungen nur bei Grenzfällen und Prosa (unten). Pfade unter AustrianLawLean/.

## Klasse 1: keine

## Klasse 2
1. IWG/Gemeinsam.lean, Kopf „Zählweise“, `ueberpruefungRechtzeitig` (auch Monats-/Jahresfunktionen in WienWIWG/Ersuchen.lean): „prüfen die Gesetzesmodule“ trifft nicht zu, kein Modul prüft freie Tage.
   Wien § 18 Abs 2: „Für die Berechnung der in diesem Gesetz festgelegten Fristen gelten die §§ 32 und 33“. Gegenbeispiel: letzte 2.1.2024, nächste Mo 4.1.2027 ergibt `false`; Fristende 2.1.2027 ist Samstag, also rechtzeitig.
   Für Vorlauffristen („spätestens zwei Monate vor“) ist die Verschiebung offen; das ist zu benennen.
2. IWG/Gemeinsam.lean, „Geltungsbeginn“: „wo eine Funktion ein Datum nimmt, gibt sie `none`“ ist falsch, alle Funktionen dort liefern `Bool`.
   Gegenbeispiel: `befreiungZulaessig ⟨2010,1,1⟩ ⟨2011,1,1⟩ = true`.
3. WienWIWG/Rechtsschutz.lean, `antragFristAb`: prüft den Zugang, § 23 Abs 2 knüpft an „Verfahren ... noch anhängig“ (altes Recht).
   Gegenbeispiel: Ersuchen 1.7.2022, Ablehnung 20.7.2022 ergibt `some`. Der Satz im Kopf („Abs 1 ist mit dem Stichtag verknüpft, nicht mit dem Zugang“) ist zudem unverständlich und widerspricht dem Code.
4. TirIWG/Verfahren.lean, Befunde Punkt 3 und `verlangenFrist`: „ohne Postlaufregel; gezählt wird das Einlangen“ ist unbelegt und widerspricht Punkt 1 (AVG-Geltung ungeprüft).
   § 14 Abs 6: Bescheid einer Behörde, AVG naheliegend (EGVG). Gegenbeispiel: Zustellung 1.12., Post am 15.12., Einlangen 17.12.: Modell `.nein`, nach § 33 Abs 3 AVG rechtzeitig. Richtig: offen.
5. Fragen/WeiterverwendungLaender.lean, `frage_wiwg_ablehnung_antrag`: „eingelangt oder vor diesem Tag der Post übergeben“. Übergabe am 29.12. selbst reicht
   (§ 33 Abs 3 AVG; der Satz beweist `antragRechtzeitig 29 29 = true`). Ebenso „vor dem Ende“ in Rechtsschutz.lean, Befunde Punkt 1.
6. WienWIWG/Ersuchen.lean, `verlaengerteBearbeitungsEnde`, und `frage_wiwg_verlaengerung`: „Kommt die Mitteilung am 23. Dezember, gibt es keine Verlängerung.“
   § 6 Abs 5 sagt nur „ist ... zu verständigen“, keine Rechtsfolge der Verspätung. Richtig: offen/nicht geregelt (AGENTS: Schweigen ist nicht nein).

## Klasse 3
1. `verlaengerteBearbeitungsEnde`: rechnet fest 8 Wochen ab Einlangen. § 6 Abs 5: „die in Abs. 3 genannte Frist um vier Wochen verlängert“.
   Gegenbeispiel: Einlangen 27.11.2026: Vier-Wochen-Ende 25.12., verschoben 28.12., plus 4 Wochen = 25.1.2027; Modell 22.1. Offene Lesart, fest entschieden.
2. Ebd. mit `vorrang`: `none` heißt hier „nicht gerechnet“, sonst „keine Verlängerung“. Der Text verlängert auch die Frist der Zugangsregelung (sie ist „die in Abs. 3 genannte“).
3. IWG/Gemeinsam.lean `zweiMonateVorher`: Wien § 13 Abs 2 Satz 4 gilt nur für „nach dem Inkrafttreten dieses Gesetzes getroffene“ Vereinbarungen; fehlt in Code und Kopf (Vertrag von 2020: `false`, obwohl keine Pflicht).
4. Fragen, `frage_iwg_tirol_antwort_bis_29_dezember`: § 5 Abs 5 Satz 2 (acht Wochen, 26.1.2027) fehlt; „muss bis 29.12.“ ist zu weit. Keine Tiroler Frage nennt die Verlängerung.
5. WienWIWG/Rechtsschutz.lean, `bescheidFrist_nie_frueher`: Docstring „Kein Bescheid- oder Antragsende liegt vor ...“, bewiesen nur `bescheidFrist`.
6. IWG/Gemeinsam.lean `befreiungZulaessig`: prüft nur die Dauer; § 14 Abs 2 verlangt auch Einnahmenstelle und wesentliche Haushaltswirkung. Name/Docstring einschränken.

## Klasse 4
- Gemeinsam.lean: `@nicht-modelliert p13/abs3/satz2-4` („ohne Zahl im Modell“), aber `kulturUeberpruefungFaellig` rechnet Satz 2.
- Gemeinsam.lean „Altbestand“: Tirol § 13 Abs 7 verweist im Wortlaut auf „Abs. 2 zweiter Satz“ und „Abs. 4“ (gemeint wohl Abs 1 und 5); still als „Abs 2 und 3“ wiedergegeben, Verweisfehler nicht genannt.
- `grenzkostenZulaessig`: Docstring lässt „Schutz vertraulicher Geschäftsinformationen“ weg.
- `parallelbetriebZulaessig`: offen, ob `ende` letzter Tag ist (1.3. bis einschließlich 30.4. sind volle zwei Monate, Modell `false`).
- Ersuchen.lean und TirIWG: Verweis auf das „Steiermärkische Gesetz“; ein Modul dazu gibt es im Baum nicht.
- `frage_wiwg_verlaengerung`: Die Frage nennt kein Einlangensdatum, die Antwort setzt den 1.12. voraus.
- „Nicht-trivial“ bei direkten Lemma-Anwendungen (`..._nie_frueher`, `..._werktag`).
- Keine Grenzbeispiele für `einstellungAngekuendigt`, `antragFristAb`.

## Prüfblatt
- Nachgelesen: Wien § 9, Wien §§ 20–22, Tirol § 8 (dazu §§ 10, 18): „keine Wirkung“ bestätigt.
- Rechtsprechungssuche wiederholt (Vwgh, Titel WIWG 2022): 0 Treffer, bestätigt.
- Fehler: § 1 nennt `kulturDauerZulaessig` (gibt es nicht, heißt `kulturUeberpruefungFaellig`); § 2 „Fassungen gelten erst ab 2021/2022“ falsch für Tirol §§ 5, 14 (2015).

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 2.1 | `ueberpruefungRechtzeitig` dreiwertig; Kopf berichtigt. |
| 2.2 | Kopf: keine Stichtagsprüfung. |
| 2.3 | `antragFristAb` prüft den Tag des Ersuchens. |
| 2.4 | `verlangenRechtzeitig` mit offenem Ausgang bei Postaufgabe. |
| 2.5 | Frage und Befund: „spätestens an diesem Tag“. |
| 2.6, 3.1 | späte Verständigung: nicht geregelt; verschobenes Vier-Wochen-Ende: keine Rechnung. |
| 3.4 | Antwort nennt die Verlängerung. |
| 3.5, 3.6, 4 (Zins) | Docstrings berichtigt. |
| übrige 3 und 4 | offene Punkte, nicht geändert. |
