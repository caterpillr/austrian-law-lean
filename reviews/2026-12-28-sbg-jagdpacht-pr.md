# Review: Salzburger Jagdpacht (§§ 15 bis 18, 20, 21, 25 bis 40 Salzburger Jagdgesetz 1993)

28. Dezember 2026. Nur offline: zwischengespeicherte RIS-Texte und Gesamtfassungen, kein Build, keine RIS-Abfrage.
Keine Rechtsauskunft.

## Ergebnis

Keine verdrehte Ungleichung gefunden. Die von Hand nachgerechneten Grenztage stimmen mit den Beispielen überein, auch die
zurückgerechneten: § 17 Abs 1 und § 30 Abs 1 (30. Juni 2033), § 28 Abs 2 (31. August 2033), § 30 Abs 2 und 4, § 32,
§ 33, § 34, § 36, § 38. Für einen freien Tag (30. Juni 2029, Samstag; 31. August 2042, Sonntag) liefert die Rechnung
`offen` und verschiebt nie nach hinten. Zu korrigieren sind Prosa, zwei fehlende Voraussetzungen und kleinere Punkte.

## Funde

### Klasse 2: Widerspruch zwischen Prosa und Code

1. **Zurückgerechnete Fristen: Docstring sagt das Gegenteil.** `AustrianLawLean/SbgJagdG/Jagdgebiet.lean:152-153`
   (`vorpachtantragRechtzeitig`) und `Verpachtung.lean:80` (`pachtbedingungenRechtzeitig`, darauf verweist
   `beschlussRechtzeitig`): „an einem freien Tag bis zum vorangehenden offen“. Tatsächlich ist es bis zum vorangehenden
   Werktag `ja`, danach bis zum rechnerischen Tag `offen` (29. Juni 2029 `ja`, 30. Juni `offen`). Vorschlag: „bis zum
   vorangehenden Werktag rechtzeitig, danach bis zum rechnerischen Tag offen“.

### Klasse 3: überzogene Aussagen und fehlende Voraussetzungen

2. **Ausrufpreis: Satz beweist die Halbierung nicht.** `Verpachtung.lean:221`, `ausrufpreis_halbiert`:
   `2 * neuerAusrufpreis p ≤ p` gilt auch für eine Funktion, die immer 0 liefert. Docstring und Befund (Zeile 43) sagen
   „halbiert“. Vorschlag: zusätzlich `p ≤ 2 * neuerAusrufpreis p + 1` beweisen.
3. **Jagdgesellschaft: Befund ohne Bedingungen.** `Paechter.lean:40-41`: „ist die Pacht erloschen, kann aber fortgesetzt
   werden“. § 26 Abs 6 verlangt § 25 Abs 2 und seit 4. Mai 2024 die Zustimmung des Verpächters;
   `ausscheiden … 1 .ja false = some .erloschen`. Vorschlag: beide Bedingungen nennen.
4. **Jagdleiter: § 27 Abs 3 Satz 1 fehlt.** `Paechter.lean:195`, `jagdleiterBestellbar`: „Der Jagdleiter muß zur Führung
   eines ordnungsgemäßen Jagdbetriebes in der Lage sein“ (`LSB12008352`). Weder Eingabe noch unter „Nicht modelliert“
   (dort nur Abs 3 Satz 2). Das `ja` ist damit zu weit. Vorschlag: Wertung `inDerLage`.
5. **Freies Übereinkommen nach vorzeitigem Ende: Bestätigung fehlt.** `Pachtende.lean:143`, `nachEnde`: § 38 Abs 1
   verlangt den „von den Grundeigentümern bestätigten Beschluß“. Die Funktion kennt nur den Tag der Anzeige; eine
   rechtzeitige Anzeige ohne Bestätigung ergibt `uebereinkommen`. `none` ergibt außerdem schon vor Ablauf der vier Monate
   sicher `versteigerung`. Vorschlag: Eingabe `bestaetigt`; im Docstring sagen, dass nach Ablauf der Frist gefragt wird.
6. **Zuschlag: Eignung der Bieter fehlt.** `Verpachtung.lean:110`, `zuschlagMoeglich`: Nach § 28 Abs 1 bleiben Anbote
   ungeeigneter Bieter außer Betracht. Weder Eingabe noch Annahme. Vorschlag: im Docstring „`anbote` sind die Anbote
   zugelassener, nach §§ 25 und 26 geeigneter Bieter“.
7. **Auflösung: Docstring sagt mehr als der Satz.** `Pachtende.lean:181-182`, `zahlung_nur_auf_antrag`: „die übrigen auch
   von Amts wegen“ wird nicht bewiesen (nur lit b bis e). Der Name „zahlung“ passt nur zu lit d und e (b ist der
   Jagdleiter, c die Jagdkarte). Vorschlag: zweiten Satz für `gr.vonAmts = true` ergänzen und etwa in
   `lit_b_bis_e_nur_auf_antrag` umbenennen.

### Klasse 4: kleinere Unschärfen

8. **Teilung mit weniger als zwei Teilen.** `Jagdgebiet.lean:109`: `teilungMoeglich true .ja .ja [] = .ja`, ebenso mit
   einem Teil. Vorschlag: bei `teile.length < 2` `nein`.
9. **Widerspruch: falsche Einheit und zu weite Eigentümerzahl.** `Verpachtung.lean:122`: „in Hektar“, die Felder sind
   Quadratmeter. Zeile 124: „Zahl aller Grundeigentümer“; gemeint sind die nach § 19 Abs 1 vertretenen (ohne Flächen, auf
   denen die Jagd ruht), vgl. § 30 Abs 1 und 2.
10. **Gleichstand beim Vorpachtrecht.** `Jagdgebiet.lean:59` (Befund): „sagt der Text nichts“. § 17 Abs 3a hat einen
    Auffangsatz (Reihenfolge nach der längsten Grenze), der bei drei Bewerbern einen dritten mit längerer Grenze treffen
    könnte. Vorschlag: „löst der Text nicht eindeutig“.
11. **30. Juni ohne Jahr.** `Jagdgebiet.lean:60-62`: Der Befund gilt für 2033 (Donnerstag); an einem freien 30. Juni ist
    das Ergebnis `offen`.
12. **Grenzfälle am Wochenende fehlen** für `pachtbedingungenRechtzeitig` und `beschlussRechtzeitig` (etwa 2043:
    31. August 2042 ist ein Sonntag).
13. **Reine Auswertungen als Befund.** `kommission_ohne_ortsausschuss` und `juristische_person_ohne_karte`
    (`Paechter.lean:227, 244`) entfalten nur die Definition; im Docstring nicht so gekennzeichnet.
14. **`beschlussfaehig`** (`Paechter.lean:102`) prüft nur die zwei Voraussetzungen des § 21 Abs 3 Satz 1; `true` ist
    notwendig, nicht hinreichend. Im Docstring sagen.
15. **`teilverpachtungZulaessig`, `eigenpachtKuendbar`** (`Pachtende.lean:159-163`): „zulässig“ ohne § 39 Abs 1 (Dauer);
    `false` bei der Kündbarkeit heißt nur „nicht nach § 39 Abs 3“, andere Gründe des Vertrags sind nicht geprüft.
16. **`mindestmassGewahrt`** (`Jagdgebiet.lean:177`) rechnet mit abgerundeten Hektar: Eine Verkleinerung innerhalb
    desselben Hektars unter 115 ha gilt als gewahrt. Vorschlag: Quadratmeter.
17. **Fragen ohne Land.** In `Fragen/JagdpachtSalzburg.lean` nennen `frage_widerspruch`, `frage_ausrufpreis`,
    `frage_verfall`, `frage_gesellschaft`, `frage_aufloesung`, `frage_tod` und `frage_kaution` Salzburg weder in Frage
    noch Antwort (nur die Überschrift).

## Nicht prüfbar (Entscheidungstexte nicht gespeichert)

* VwGH Ra 2018/03/0035 (L06.1 und L12)
* VwGH 2012/03/0132 X01, samt wörtlichem Zitat unter „Spannungen“
* VwGH 99/03/0012 X01
* VwGH 2000/03/0246 und VfSlg 15.579/1999

Geprüft ist VwGH Ra 2025/03/0105 L01: Die Wiedergabe in `Paechter.lean` passt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Docstrings von `vorpachtantragRechtzeitig` und `pachtbedingungenRechtzeitig` berichtigt. |
| 2 | `ausrufpreis_halbiert` beweist zusätzlich `p ≤ 2 * neuerAusrufpreis p + 1`. |
| 3 | Befund nennt § 25 Abs 2 und die Zustimmung des Verpächters. |
| 4 | `jagdleiterBestellbar` und `stellvertreterBestellbar` haben die Wertung `inDerLage` (§ 27 Abs 3 Satz 1), mit Beispielen. |
| 5 | `nachEnde` hat die Eingabe `bestaetigt`; der Docstring sagt, dass nach Ablauf der Frist gefragt wird. |
| 6 | `zuschlagMoeglich`: Annahme zu den geeigneten Bietern (§ 28 Abs 1) im Docstring. |
| 7 | Satz in `lit_b_bis_e_nur_auf_antrag` umbenannt; neuer Satz `uebrige_auch_von_amts`. |
| 8 | `teilungMoeglich` verlangt mindestens zwei entstehende Gebiete, mit Beispielen. |
| 9 | `Widerspruch`: Quadratmeter und die nach § 19 Abs 1 vertretenen Eigentümer. |
| 10 | Befund: „löst der Text den Fall nicht eindeutig“. |
| 11 | Befund nennt den 30. Juni 2033. |
| 12 | Beispiele zum 31. August 2042 (Sonntag) und 30. Juni 2040 (Samstag). |
| 13 | Beide Sätze als ausgewiesen gekennzeichnet. |
| 14 | `beschlussfaehig`: „notwendig, nicht hinreichend“ im Docstring. |
| 15 | `teilverpachtungZulaessig` prüft die Dauer nach § 39 Abs 1; `eigenpachtKuendbar` abgegrenzt. |
| 16 | `mindestmassGewahrt` rechnet in Quadratmetern, mit Grenzbeispiel. |
| 17 | Die sieben Fragen nennen Salzburg. |
