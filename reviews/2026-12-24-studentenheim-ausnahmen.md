# Review: StudHG Ausnahmen

## Eigene Antworten (Schritt 1)
- (a) § 12 Abs 5: Straftat zum Nachteil von Heimbewohnern, Betreiber oder dessen Leuten, ODER verursachte unmittelbar drohende Gefahr; dann „kann“ der Betreiber „nach Anhörung der Heimvertretung“ sofort auflösen. Abs 6: ohne Anhörung nur, wenn die Heimvertretung „nicht zusammentreten kann“ UND „bei Gefahr in Verzug“ („darf“; auch für die Kündigung); danach schriftliche Verständigung (Folge ihres Unterbleibens: Schweigen). Keine Heimvertretung eingerichtet: Abs 5 und 6 schweigen, die Ersatzanhörung steht in Abs 2 bei der Kündigung.
- (b) § 5b Abs 1: „Wenn“ das Heim nicht ausgelastet ist, „können“ kurzfristige Gastverträge mit Nicht-Studierenden (§ 4 Abs 1) geschlossen werden, „längstens“ bis Ende des Studentenheimjahres. Über Verträge mit Studierenden und bei vollem Heim sagt der Satz nichts Ausdrückliches.
- (c) § 5a Abs 2: Mit Studienanfängern „ist“ auf 24 Monate abzuschließen, „wenn“ ausdrücklich verlangt (Pflicht). Sonst gilt Abs 1 („ist auf die Dauer von 12 Monaten abzuschließen“; Abs 3 bis 5 abweichend, keine davon gibt Nicht-Anfängern 24 Monate).
- (d) § 21 Abs 4: §§ 5a, 5b, 12 idF BGBl. I Nr. 15/2019 ab 1. 9. 2019; davor alte Fassung (hier nicht vorliegend). Zu bestehenden Verträgen schweigt Abs 4 (anders Abs 3 für 1999).
- (e) 31. 8. 2019: offen. 1. 9. 2019, Grund und Anhörung: zulässig. Sommer 2024, Heimvertretung kann nicht zusammentreten, Gefahr in Verzug: Auflösung ohne Anhörung zulässig.

## Befunde
- **Klasse 1**, `Ausnahmen.lean`, `aufloesungZulaessig`: Ohne eingerichtete Heimvertretung (§ 7 Abs 2: Betreiber kann sie bei höchstens 30 Plätzen untersagen) und ohne Anhörung ist das Ergebnis `nein`. Abs 5 sagt nur „nach Anhörung der Heimvertretung“. Abs 2 Satz 2 („Ist keine Heimvertretung eingerichtet, ist das Anhörungsrecht …“) ist nicht ausdrücklich auf Abs 5 bezogen, die Ombudsstelle hört zudem nur „auf Verlangen des Heimbewohners“. Der Kopf behauptet ohne Vorbehalt, beide „gelten als Anhörung“. Es braucht einen eigenen Eingabewert und `offen`.
- **Klasse 1**, `zweijahresvertragZulaessig` (auch `…Am`, `zweijahresvertrag_nur_anfaenger`, `frage_zweijahresvertrag`): Für Nicht-Anfänger `offen`. Der Text schweigt nicht: Abs 1 „Der Benützungsvertrag ist auf die Dauer von 12 Monaten abzuschließen“, die Ausnahme gilt nur „mit Studienanfängern“. Ergebnis: keine 24 Monate. Zudem sagt der Dateikopf „Das Modell liest daraus: Kein 24-Monats-Vertrag mit anderen Studierenden“, der Code tut das Gegenteil.
- **Klasse 2**, `Aufloesungslage.grund`: Die Funktion liest das Feld nie (Scheinparameter), und kein Satz sagt, dass der Grund unerheblich ist.
- **Klasse 2**, `aufloesung_ausnahme_ja`, `aufloesung_ohne_gefahr_verzug`: Die Docstrings sind allgemein formuliert („Ohne Gefahr in Verzug hilft die Ausnahme nicht“), bewiesen ist je ein einzelner Wertesatz.
- **Klasse 2**, `gastvertragZulaessig`: „nur zulässig, wenn … und nur mit“; „nur“ steht nicht im Text („Wenn …, können … abgeschlossen werden“). Als Lesart ist nur die Auslastung genannt, nicht das `false` für Studierende (dafür ließe sich § 5 Abs 1 anführen: Vertrag mit Studierenden ist der Benützungsvertrag).
- **Klasse 2**, `StudHG/Vertrag.lean`, Kopf „Nicht modelliert“: nennt § 5b Abs 1 Satz 1, § 12 Abs 5 und 6 und § 5a Abs 2 weiter als nicht modelliert.
- **Klasse 2**, `site/befunde.md`: „wegen einer Straftat“ ist zu weit; der Text verlangt „zum Nachteil von Heimbewohnern, des Studentenheimbetreibers oder von dessen Leuten“.
- **Klasse 2**, `PRUEFBLATT.md`: Tabellen 1 bis 3 stimmen nicht in allen Zeilen (Tabelle 4: richtig). T1 „§ 5 … modelliert in `Vertrag.lean` (Dauer)“: Die Dauer ist § 5a, § 5 ist nicht modelliert. T1 „§ 6 … Abs 1 Z 3 und 4 in `Heimbetrieb.lean`“: modelliert ist Z 2. T1 „§ 20 … Ausnahme“: keine Ausnahme, die §§ 7 bis 12 gelten „mit der Maßgabe“ (Art 15 StGG, Konkordat), also auch für § 12 Abs 5. T2: § 4 Abs 1 verweist auf § 2 Abs 1 und 2 HSG 2014, die Zeile fehlt. T3 zu § 12: Die Abfragen „Studentenheimgesetz § 12“ und „StudHG § 12 Abs 5“ liefen laut `RIS-WEB.md` nicht (gesucht: „Studentenheimgesetz“, „StudHG“, „Studentenheim Auflösung Heimvertretung“).
- **Klasse 3**, § 12 Abs 6: „die Kündigung oder eine Vertragsauflösung nach Abs. 5 ohne Anhörung“. Die Kündigung fehlt; `Vertrag.betreiberkuendigung` gibt für Z 2, 3, 6 auch dann `nein`, wenn Abs 6 greift.
- **Klasse 3**, Nicht-Leerheit: Kein Beispiel erreicht `offen` aus einer offenen Wertung (nur über den Stichtag); `nein` von `gastvertragAm`, `zweijahresvertragAm` und `aufloesungZulaessigAm` wird nach dem Stichtag nie gezeigt.
- **Klasse 3**, `gastvertragZulaessig`: „kurzfristige“ ist weder Eingabe noch „Nicht modelliert“, die Höchstdauer (`gastvertragDauerZulaessig`) ist nicht verbunden; `true` heißt dennoch „zulässig“.
- **Klasse 3**, Altverträge: Die Lesart „Tag der Handlung“ ist fest verdrahtet, kein Beispiel zeigt den Unterschied, obwohl § 21 Abs 4 dazu schweigt. Dass § 5a Abs 2 eine Pflicht ist („ist … abzuschließen“), sagt „Zulässig“ nicht.

## Gegen das Modell geprüft
- 31. 8. / 1. 9. 2019: alle drei `…Am` geben `offen` bzw. die Regel (`Datum.le` schließt den 1. 9. ein): stimmt.
- Heimvertretung verhindert, Gefahr in Verzug `ja`, Grund `ja`: `ja`; Gefahr `nein`: `nein`; Heimvertretung kann zusammentreten, keine Anhörung: `nein`: stimmt.
- Anfänger mit/ohne Verlangen: `ja`/`nein`: stimmt. Nicht-Anfänger: `offen` (Befund). Gastvertrag voll bzw. Studierender: `false` (vertretbar).
- Nur gelesen, nicht gebaut. Offengelegt: `ABGLEICH.md` des Autors wurde nach dem Lesen von Modell und Gesetz mitgeöffnet; die Befunde stützen sich auf den Gesetzestext.

## Schlussurteil
Klasse 1: 2, Klasse 2: 6, Klasse 3: 4.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Befund | Erledigung |
|---|---|
| Klasse 1, Ersatzanhörung bei fehlender Heimvertretung | `Aufloesungslage.angehoert` ist jetzt eine Wertung; „unklar“ ist `offen` (Test `aufloesung_offen_beispiel`); Kopf „Lesarten“ und „Nicht modelliert“ angepasst |
| Klasse 1, § 5a Abs 2 für Nicht-Anfänger | Ergebnis `nein` als Lesart aus § 5a Abs 1 (Dateikopf, Docstring, Frage, Prüfblatt); `offen` verworfen |
| Klasse 2, Scheinparameter `grund` | Feld entfernt; die beiden Gründe des Abs 5 sind eine Wertung `grundLiegtVor` (Docstring) |
| Klasse 2, allgemeine Docstrings der Beispiele | als Beispiel bezeichnet (`aufloesung_ausnahme_ja`, `aufloesung_ohne_gefahr_verzug`) |
| Klasse 2, „nur … wenn“ bei § 5b | Docstring als Lesart gekennzeichnet; Studierende `false` begründet aus dem Personenkreis |
| Klasse 2, `Vertrag.lean` „Nicht modelliert“ | Verweise auf `Ausnahmen` gesetzt; § 5b Abs 2 und § 5a Abs 5 bleiben offen |
| Klasse 2, `site/befunde.md` „Straftat“ | Wortlaut „zum Nachteil von Heimbewohnern oder des Betreibers“ übernommen |
| Klasse 2, Prüfblatt Tabellen 1 bis 3 | Tabellen neu geschrieben: § 5, § 6 Z 2, § 20, § 21, HSG 2014, Suchworte als tatsächlich gelaufen |
| Klasse 3, § 12 Abs 6 bei der Kündigung | offener Punkt (Dateikopf, PR.md); `Vertrag.lean` unverändert |
| Klasse 3, Nicht-Leerheit | Beispiele für `offen` (Ersatzanhörung) und für `nein` nach dem Stichtag ergänzt |
| Klasse 3, „kurzfristig“ und Höchstdauer | als nicht modelliert genannt |
| Klasse 3, Altverträge | Stichtag ist Parameter des Aufrufers; Lesart im Kopf benannt, kein Beispiel-Unterschied gezeigt (offener Punkt) |
