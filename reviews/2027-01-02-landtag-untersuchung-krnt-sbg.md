# Review: K-UAG und Salzburger LT-UAVO (landtag-untersuchung-krnt-sbg)

Gegen die RIS-Texte in `fleet/state/topics/landtag-2/`. Kein Lean-Lauf, kein RIS-Abruf.

## Klasse 1 (falsches Ergebnis oder nicht gedeckte Rechtsaussage)

- 1 · `SbgLTUAVO/Einsetzung.lean` · `verlangenMoeglich` (Z. 76): § 1 Abs 1 „kann auch von jeder Landtagspartei einmal …“. Keine Eingabe sagt, ob eine Partei verlangt: `verlangenMoeglich 36 0 false true = true`, auch 8 Abgeordnete ohne Partei „können“. Fix: Eingabe `istLandtagspartei` (`viertel || (istLandtagspartei && !schonGestellt)`); Sätze, Frage und Docstring anpassen.
- 1 · `SbgLTUAVO/Einsetzung.lean` · Kopf „Nicht modelliert“ (Z. 53): „nur mit Zustimmung des Kerns“. Text § 1 Abs 2: „gegen den Willen der Antragsteller nur konkretisiert oder erweitert werden, wenn dadurch der Kern … unberührt bleibt und keine wesentliche Verzögerung … zu erwarten ist“. Von einer Zustimmung steht dort nichts. Fix: so wiedergeben.

## Klasse 2 (überzogener Docstring, fehlende Voraussetzung, Lesart nicht markiert)

- 2 · `SbgLTUAVO/Einsetzung.lean` · `ausschlussVerlangbar`, Befund Z. 46 f.; `Fragen` Z. 42–48: § 8 Abs 2 „ist die Öffentlichkeit ausgeschlossen, wenn überwiegende schutzwürdige Interessen der Allgemeinheit dies gebieten“. Die Bedingung fehlt als Eingabe, im Docstring, im Befund („genügen fünf“) und in der Antwort; „Nicht modelliert“ nennt nur Satz 2. Fix: Wertung als Eingabe, oder Name/Docstring „Mehrheit erreicht“ und die Bedingung nennen.
- 2 · `SbgLTUAVO/Einsetzung.lean` · § 1: Abs 2 „Gleichzeitig mit dem Verlangen … ist ein Antrag zur Festlegung des Gegenstandes der Untersuchung im Landtag einzubringen.“ Diese Voraussetzung fehlt; „Nicht modelliert“ führt Abs 2 nur als „Wertung des Landtages“. Fix: als Annahme bei `verlangenMoeglich` nennen.
- 2 · `SbgLTUAVO/Einsetzung.lean` · `einwendungInFrist`, Befund Z. 48: „binnen drei Tagen“. `4 ⇒ false` steht fest, obwohl das Ende am Wochenende oder Feiertag ungeprüft ist (Kopf); bei Fristende Samstag kann Tag 4 oder 5 rechtzeitig sein. Auch AGENTS „Fristen nie von Hand rechnen“. Fix: Fristende-Baustein mit offenem Rahmen, oder Befund und Docstring „ohne Verschiebung gezählt“.
- 2 · `KtnUAG/Verlangen.lean` · Docstring `ladungVerlangbar` (Z. 96): „höchstens zwei Ladungen bisher“. Code: `bisherigeLadungen < 2` (richtig nach § 16 Abs 2 „höchstens zweimal geladen“). Bei zwei bisherigen wäre laut Docstring noch eine möglich. Fix: „höchstens eine Ladung bisher“.
- 2 · `KtnUAG/Verlangen.lean` · `verlangenWirksam`, `ladungVerlangbar`: § 13 Abs 1 und § 16 Abs 1 „in einer Sitzung … schriftlich“, § 13 Abs 2 „ist zu begründen“, § 16 Abs 1 „die Auskunftspersonen und die Themen der Befragung zu benennen … zu begründen“. Weder Eingabe noch ausgewiesene Annahme; „Nicht modelliert“ nennt nur § 13 Abs 2. Fix: Annahme im Docstring und Kopf (Form, Sitzung, Benennung, Begründung erfüllt).
- 2 · `KtnUAG/Beweisaufnahme.lean` · `zweiDrittelMehrheit`: § 8 Abs 2 „Abweichend von Abs. 1 … eine Mehrheit von zwei Dritteln der abgegebenen Stimmen“. Ob das Anwesenheitsquorum des Abs 1 auch hier gilt, ist eine Lesart; die Funktion prüft es nicht und der Kopf sagt nichts. Fix: als offene Lesart nennen (oder beide Lesarten führen).
- 2 · `KtnUAG/Beweisaufnahme.lean` · `verlaengerungZulaessig`: § 40 Abs 2 „Sofern die Beweisaufnahme nicht vorher gesetzlich endet … durch Beschluss“. Die Bedingung fehlt: `false true 6 = true`, auch wenn § 40 Abs 1 (fünf Monate vor Periodenende, Auflösung) schon beendet hat. Der Kopf nennt nur die Enden, nicht die Bedingung der Verlängerung. Fix: Eingabe `nichtVorherGeendet` oder Annahme im Docstring.

## Klasse 3 (Wortlaut, Kleinigkeiten)

- 3 · `KtnUAG/Beweisaufnahme.lean` Z. 64: „§ 8 Abs 3 bis 5“ gibt es nicht (§ 8 hat Abs 1 und 2); die genannten Inhalte stehen anderswo. Streichen.
- 3 · `Fragen` Z. 18–22: „Kann der Kärntner Landtag … einsetzen“ und „prüft die Präsidialkonferenz (§ 1 Abs 5)“: Der Präsident setzt ein und weist zurück (Abs 3, 5), die Präsidialkonferenz berät. Auch Form und Gegenstand (Abs 2, 5) sind vorausgesetzt.
- 3 · `Fragen` Z. 22: „Acht Unterschriften reichen nicht.“ Nur als Viertel; ein Klub, dessen alle Mitglieder unterschreiben, kann nach § 1 Abs 1 Satz 2 mit weniger verlangen. „für das Viertel“ ergänzen.
- 3 · `Fragen` Z. 59: Antwort beginnt „Das ist offen“ statt „Offen“. Zudem spricht „auch von jeder Landtagspartei“ deutlich für ein Recht ohne Viertel (sonst leer); Kärnten wird beim Klub ohne „offen“ behandelt (`Verlangen.lean` Z. 36–38, „sagt der Text nicht“ trotz „Darüber hinaus“).
- 3 · `KtnUAG/Beweisaufnahme.lean` `beschlussGueltig`: unmögliche Eingaben (mehr Stimmen als Anwesende, `anwesend > n`) liefern still ein Ergebnis (AGENTS: abfangen). Z. 38: Klammersatz zur Enthaltung sprachlich verunglückt.

## Geprüft, ohne Befund

- K-UAG § 1 Abs 1 (Viertel 36→9, 37→10; Klub: alle, einmal; Sperre), § 13 Abs 1 und 3 und § 16 Abs 1 (Mehrheit der Mitglieder, Bedenken), § 16 Abs 2 im Code.
- § 8 Abs 1 (Hälfte anwesend, mehr als die Hälfte), Zwei-Drittel-Schwelle, Enthaltung als Lesart, § 40 Abs 2 (einmal, höchstens 6, vor Ablauf), § 44 Abs 1 und 2 (alle Beträge).
- Salzburg: Viertel, Sperre § 1 Abs 4, Mehrheit 8→5 und 7→4, Grenze drei Tage ohne Verschiebung.
- Übergang Anl. 1 Art IV Abs 3: ausgewiesen.
- Zitate in „…“ der drei Module zu K-UAG §§ 1, 8, 10, 13, 16, 36, 40, 44 und LT-UAVO §§ 1, 8, 17: wortgleich.

## Nicht geprüft

- Lean-Bau und Beweise; Zitat § 65 Abs 2 K-LTGO gegen den RIS-Text; Dokumentnummern, Fassungsdaten; Rechtsprechungsabfragen und VfGH UA5/2015; Salzburger § 3 (subsidiäres Recht, etwa zum Viertel oder zur Fristberechnung).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| Klasse 1: `SbgLTUAVO/Einsetzung.lean` `verlangenMoeglich` ohne Partei-Eingabe | Eingabe `istLandtagspartei` ergänzt; Sätze `keine_partei_keine_einsetzung`, `partei_allein_lesart` und Frage angepasst |
| Klasse 1: Kopf Salzburg, „nur mit Zustimmung des Kerns“ | Wortlaut des § 1 Abs 2 wiedergegeben; Annahme (Antrag gleichzeitig) und Wertung ausgewiesen |
| Klasse 2: `ausschlussVerlangbar` ohne Bedingung des Satzes | Docstring und Frage nennen die Bedingung „überwiegende Interessen“ als nicht geprüfte Wertung |
| Klasse 2: § 1 Abs 2 Antrag | als Annahme im Kopf |
| Klasse 2: `einwendungInFrist` Zählweise | Docstring nennt die Zählung ohne Verschiebung |
| Klasse 2: Docstring `ladungVerlangbar` | korrigiert (weniger als zwei bisherige Ladungen) |
| Klasse 2: Form und Begründung bei § 13 und § 16 | als Annahme im Kopf ausgewiesen |
| Klasse 2: Anwesenheitsquorum bei Zwei-Drittel-Fällen | als `offen` im Kopf ausgewiesen |
| Klasse 2: Verlängerung nur, wenn nicht vorher beendet | als Annahme im Kopf; keine Eingabe |
| Klasse 3: „§ 8 Abs 3 bis 5“ | gestrichen |
| Klasse 3: Fragen Kärnten (Präsident, Präsidialkonferenz, Klub) | Antwort präzisiert |
| Klasse 3: Frage Salzburg „Das ist offen“ | „Offen.“ |
| Klasse 3: Klub ohne Viertel im Kopf | Lesart umformuliert |
| Klasse 3: `beschlussGueltig` unmögliche Eingaben | `anwesend ≤ n` als Bedingung; Docstring überarbeitet |
| Nicht geprüft durch den Prüfer | Lean-Bau (durch das Gate geprüft), § 65 Abs 2 K-LTGO gegen den RIS-Text (nur aus dem Modul KLTGO übernommen), Rechtsprechung (Abfrage im Kopf), Salzburger § 3 |
