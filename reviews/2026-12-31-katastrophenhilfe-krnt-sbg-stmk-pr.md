# Zweitprüfung: Katastrophenhilfe Kärnten, Salzburg, Steiermark (31. 12. 2026)

## Vorgehen

Zuerst aus den drei Gesamtfassungen (`.ris-cache`, Stichtag 31. 12. 2026), den Fragen und den Signaturen eigene Antworten und Grenztage bestimmt, dann
die Module, das erste Review, Prüfblatt und gespeicherte RIS-Seiten gelesen. Keine RIS-Abfrage, kein Projekt-Build. Die Fälle zu den Befunden 1, 2, 3
und 10 sind mit einer Testdatei außerhalb des Repositorys nachgerechnet (`#eval`, alle wie unten beschrieben). Pfade relativ zu `AustrianLawLean/`.

Ergebnis: **Nicht reif.** Mehrere feste Antworten und Befunde sind falsch, und das Zitat-Gate ist für zwei Dateien des Pakets rot.

## Befunde

### Klasse 2 (sachliche Widersprüche)

1. **Falsches „nein“ am Karfreitag; eigene Hilfsfunktion statt Kalenderbaustein.** `Grundlagen/SicherWerktag.lean`, `sicherWerktag`; wirkt in
   `KtnKHG/Entschaedigung.anmeldungRechtzeitig` und `KtnKHG/Notfallplaene.planRechtzeitig`. Karfreitag und 24. Dezember gelten als „sicher Werktag“.
   Beispiel: Schaden 6. 2. 2026, Fristende Karfreitag 3. 4. 2026, 6. 4. Ostermontag; `anmeldungRechtzeitig … ⟨2026,4,7⟩ .nein = .nein`. Nach der
   Zivilrechtsregel des Projekts (`Regel.art5`, Karfreitag offen) ist das `offen`. Ebenso Ende 24. 12. 2026 (Schaden 29. 10.), nach `avg33` frei.
   `Grundlagen/Fristende` (`Regel.ende`, `argKalender`, `Ende.rechtzeitig`) und `FristendeWerktag` leisten das schon; `SicherWerktag` ist eine
   unvollständige Zweitfassung und widerspricht der Regel „Fristen nie von Hand rechnen“.
   Behebung: Fristende über `Fristende` rechnen (bis zum rechnerischen Tag `ja`, bis zum spätesten verschobenen Tag `offen`, danach `nein`) und
   `SicherWerktag.lean` streichen.

2. **Befund zu 2020 ist im Code nicht vorhanden.** `KtnKHG/Entschaedigung.lean`, Befund „Frühjahr 2020“: „das Modell antwortet dann nicht ‚nein‘,
   sondern ‚offen‘“. Die Funktion kennt keine Hemmung: `anmeldungRechtzeitig ⟨2020,1,30⟩ ⟨2020,4,15⟩ .nein = .nein` (Ende Donnerstag 26. 3. 2020).
   Behebung: den Zeitraum im Code `offen` machen (vorhandene Bausteine zum Frühjahr 2020) oder den Befund richtigstellen und die Grenze nennen.

3. **Rechtzeitige Ladung wird `offen`.** `SbgKatBeirat/Sitzung.ladungRechtzeitig`. § 3 Abs 2: „mindestens zwei Wochen vor der ordentlichen Sitzung“.
   Ist der 14. Tag davor kein Werktag, ergibt jede frühere Ladung `offen`, auch `⟨2027,1,4⟩` für die Sitzung am 6. 6. 2027 (fünf Monate vorher).
   Unter jeder Lesart ist das rechtzeitig. Das Beispiel 20. 5. / 6. 6. 2027 legt den Fehler fest.
   Behebung: `ja`, wenn die Ladung spätestens am letzten Werktag vor dem 14. Tag liegt; `offen` nur dazwischen.

4. **Der Beirat hat nicht 15, sondern 14 stimmberechtigte Sitze.** `Fragen/KatastrophenhilfeKrntSbgStmk.frage_kh_sbg_beschlussfaehig`,
   `SbgKatBeirat/Sitzung.lean` (Befunde, Beispiele), PRUEFBLATT Abschnitt 4. § 2 Abs 1: Z 1 bis 4 je eine Person, Z 5 „je ein Vertreter bzw je eine
   Vertreterin“ von Bergrettung, Wasserrettung und Höhlenrettung (drei), Z 6 bis 12 je eine: 14. Die Frage fragt nach „15 stimmberechtigten
   Mitgliedern“ und antwortet „sieben reichen nicht“; im wirklichen Beirat (voll besetzt) sind sieben genau die Hälfte und reichen.
   Behebung: Frage und Beispiele auf 14 (sieben ja, sechs nein); unbesetzte Sitze (§ 2 Abs 5) als Lesart nennen.

5. **§ 2a Abs 4 zweiter Satz falsch zugeordnet.** `KtnKHG/Notfallplaene.lean`, Befund „Für Altbetriebe …“ und Docstring `informationenFrist`:
   „Für später in Betrieb gehende Betriebe gilt § 2a Abs 4 zweiter Satz“. Der Text: „Bei Betrieben, für die erst **nach ihrer Inbetriebnahme** ein
   externer Notfallplan zu erstellen ist, …“. Neu in Betrieb gehende Betriebe fallen unter Satz 1 („angemessenen Frist vor der Inbetriebnahme“).
   Behebung: beide Texte auf den Wortlaut von Satz 2 stellen; bei `false` nicht auf Satz 2 verweisen.

6. **Antwort widerspricht sich.** `Fragen/…frage_kh_krnt_anmeldung_nach_frist`: „Nur, wenn Sie … nicht in der Lage waren, sich zu melden […]. Wenn
   Sie nicht in der Lage waren, nein.“ Gemeint ist „Wenn Sie in der Lage waren, nein.“ Zudem steht „wegen Krankheit oder einem ähnlichen Grund“
   nicht im Gesetz (§ 8 Abs 5: „nicht in der Lage war, seinen Anspruch anzumelden“, ohne Grund). Behebung: Satz berichtigen, Zusatz streichen.

7. **Stand der Rechtsprechungsabfrage falsch.** Alle fünf Fachmodule: „die Abfrage ist ausstehend“; PRUEFBLATT Abschnitt 3 und PR.md: VwGH, VfGH,
   LVwG zum K-KHG „nicht abgefragt“ bzw. „fehlen noch“; erstes Review, Nachtrag: „offen“. Die gespeicherten Seiten `2-{justiz,vwgh,vfgh,bvwg,lvwg}-
   norm-*` zeigen für beide Schreibweisen „keine Treffer“, ebenso die zehn Suchwort-Seiten zu Beirat und Medaille (RIS-WEB.md §§ 2 bis 4). Kein
   Treffer berührt eine Lesart. Behebung: Abfragen mit 0 Treffern eintragen (Norm-Suche, BVwG und LVwG ab 2014).

8. **„2.180 Euro von 1980 bis heute“.** `KtnKHG/Strafen.lean`, Geltungsbeginn und Befund „Der Betrag hängt vom Tatzeitpunkt ab“. 1980 gab es keinen
   Euro; die RIS-Seite „§ 9, Fassung vom 01.01.1990“ zeigt den durch LGBl. Nr. 60/2000 geänderten Text, nicht den damaligen. Das widerspricht auch dem
   `offen` bis Ende 2000. Behebung: den Satz und „in allen gelesenen Fassungen“ streichen; belegt ist der Betrag ab 2002.

9. **„Fällig ab“ statt „spätestens“.** `SbgKatBeirat/Sitzung.ordentlicheSitzungFaellig`: § 3 Abs 1 „mindestens alle zwei Jahre“. Der Tag „letzte plus
   zwei Jahre“ ist der späteste zulässige, nicht der erste; `false` am 28. 2. 2027 (letzte 1. 3. 2025) liest sich als „noch nicht einzuberufen“,
   obwohl dann nicht einmal mehr die Ladungsfrist gewahrt werden kann. Schon im ersten Review (Befund 13), nicht erledigt. Behebung: als
   Höchstabstand modellieren („Abstand eingehalten“: Sitzung bis zum Tag `ja`).

### Klasse 3 (überzogen, Ausnahmen übersehen)

10. **Nach einem Wochenend-Ende für immer `offen`, bei Abs 6 dagegen hartes `nein`.** `anmeldungRechtzeitig ⟨2026,2,1⟩ ⟨2030,1,1⟩ .nein = .offen`,
    `planRechtzeitig ⟨2024,3,1⟩ ⟨2030,1,1⟩ = .offen`: Offen ist höchstens der nächste Werktag. Umgekehrt sagt `ueberpruefungInFrist ⟨2024,3,7⟩
    ⟨2027,3,8⟩` `nein`, obwohl der 7. 3. 2027 ein Sonntag ist, entgegen der im selben Modul genannten Lesart. Behebung: wie Befund 1, für alle drei.

11. **Stmk, getilgte Verurteilung.** `Fragen/…frage_kh_stmk_ausschluss` antwortet ohne Vorbehalt „Ja“; `StmkKatMedaille/Verleihung.ausschlussDurchStrafe`
    hat keine Eingabe zur Tilgung und nennt sie nirgends. § 1 Abs 2 TilgG 1972 lässt mit der Tilgung die gesetzlichen Nachteile der Verurteilung
    erlöschen (so im Projekt `OoeFwG/Mitglieder`). PRUEFBLATT verweist auf eine Eingabe „verurteilt“, die es nicht gibt. Behebung: Merkmal
    „nicht getilgt“ als Pflichteingabe und in Frage und Antwort nennen.

12. **Ladungsfrage ohne „ordentliche“.** `Fragen/…frage_kh_sbg_ladung`: „Reicht … eine Ladung am 1. Juni 2027 für eine Sitzung am 14. Juni?“ „Nein“.
    Für die außerordentliche Sitzung genügt „angemessener Vorlaufzeit“ (§ 4 Abs 2). Ebenso bei der Beschlussfähigkeit (dort 15 statt 30 Minuten,
    § 4 Abs 4). Die Frage zur Ladung nennt auch den Beirat nicht. Behebung: „ordentliche Sitzung des Landes-Katastrophenhilfebeirats“ in beide Fragen.

13. **§ 4 „ohne feste Zahl“.** `SbgKatBeirat/Sitzung.lean`, „Nicht modelliert“, und PRUEFBLATT Zeile § 4. § 4 Abs 4 und 6 nennen „mindestens die
    Hälfte“, „15 Minuten“ und die Mehrheit wie § 3. Von drei selbst gewählten Zeilen „ohne Wirkung“ (K-KHG § 6, Stmk § 3, Sbg § 4) hält diese nicht;
    die anderen zwei halten. Behebung: Grund richtigstellen oder § 4 Abs 4 modellieren.

### Klasse 4

14. **Zitat-Gate rot** (`python3 verify/zitate_gate.py`). `StmkKatMedaille/Verleihung.lean`, Zeilen 26 und 74: eigene Wörter in „…“ (‚…‘ verwenden).
    `SbgKatBeirat/Sitzung.lean`, Zeile 59: „anwesend bzw gemäß Abs 9 teilnimmt“; der Wortlaut ist „anwesend ist bzw gemäß Abs 9 teilnimmt“.
15. **Befunde wiederholen den Text** („Acht Wochen sind 56 Tage“, „‚Bis zu‘ ist eine Obergrenze“, „Die Frist für den Plan läuft ab der Übermittlung“,
    „Der Ausschluss braucht fünf Merkmale“, „Eine Stufe nur einmal“). Ein eigener Befund ist nur die Bronze-Frage. Außer in Stmk kein `theorem`,
    nirgends ein Rechtsprechungssatz, keine Zeile `-- Modultabelle:`.
16. **Kleines.** `Notfallplaene.fassungInkraft`: 15. 7. 2015 ist das Inkrafttreten, nicht die „Kundmachung“. `Entschaedigung.fassungInkraft`: das Gesetz
    ist vom 26. 6. 1980, der 27. 9. 1980 ist das Inkrafttreten. `beschlussfaehigNachWartezeit` verlangt die Ladung auch für Satz 2 (unbenannte Lesart).
    PRUEFBLATT, ABGLEICH.md und PR.md sind veraltet (kein `nein` nach dem Ende; `plusTage 42`; „sieben Fragen“ statt acht); in der Salzburg-Tabelle
    fehlen §§ 8 und 9.

## Geprüft und richtig

2.180 Euro für 2020; 41 Tage Auflage `nein` (bei Zählung beider Tage, benannte Lesart); zweite Bronze-Verleihung `nein`; Ausschluss erst ab
4. 5. 2019 (Fassung vom 3. 5. 2019 ohne Abs 4 gelesen); acht Wochen ab 1. 1. 2026 bis 26. 2. 2026 und `nein` am 27. 2. bei verneinter Ausnahme;
Ladung 14./15. 6. 2027; die Aussage zu LGBl. Nr. 149/2026 (Abs 1, 2, 4 und 6 des § 3 unberührt).

## Fragen aus Schritt 1 mit Abweichung

| Frage | eigene Antwort | Modell |
| --- | --- | --- |
| Sbg Quorum, sieben anwesend | ja (14 Sitze) | nein (unterstellt 15) |
| Sbg Ladung 1. 6. für 14. 6. | nein bei ordentlicher Sitzung | nein ohne Einschränkung |
| Stmk zwei Jahre unbedingt | ja, wenn nicht getilgt | ja |
| Fristende Karfreitag, Anmeldung am Dienstag nach Ostern | offen | nein |
| Ladung Monate vor Sonntagssitzung | ja | offen |

## Erledigung

| Nr. | Was geschah |
| --- | --- |
| 1 | `Grundlagen/SicherWerktag.lean` gestrichen; § 8 rechnet mit `GrundverkehrFrist.antragsfrist`. Schaden 6. 2. 2026: am 7. 4. `offen`. |
| 2 | Frühjahr 2020 ist jetzt im Code (`antragsfrist`), Beispiel 30. 1. / 15. 4. 2020. |
| 3 | `ladungRechtzeitig` mit `Fristfunktion.rueckwaerts`: frühe Ladungen `ja`. |
| 4 | Frage und Beispiele auf 14 Sitze (6 nein, 7 ja). |
| 5 | Befund und Docstring auf den Wortlaut von § 2a Abs 4 Satz 2 gestellt. |
| 6 | Antwort berichtigt, ‚Krankheit‘ gestrichen. |
| 7 | Abfragen ohne Treffer in den Modulen, im Prüfblatt und im PR-Text eingetragen. |
| 8 | Aussage ‚seit 1980‘ gestrichen; 2.180 Euro nur ab 2002. |
| 9 | `ordentlicheSitzungFaellig` ersetzt durch `abstandEingehalten` (Höchstabstand). |
| 10 | Alle drei Fristfunktionen antworten nach dem verschobenen Ende `nein`, am Sonntag-Ende der Überprüfung nicht mehr hart. |
| 11 | Pflichteingabe `getilgt`; Frage nennt die Tilgung. |
| 12 | Fragen nennen die ordentliche Sitzung. |
| 13 | Grund für § 4 berichtigt. |
| 14 | Zitate berichtigt. |
| 15 | Befunde gekürzt, `-- Modultabelle:`-Zeilen ergänzt, ein allgemeiner Satz zur Ausnahme des § 8 Abs 5. Rechtsprechungssatz: keiner, es gibt keine Entscheidung. |
| 16 | Datumsangaben und Lesart der Ladung bei Satz 2 berichtigt; Prüfblatt, Abgleich und PR-Text nachgeführt. |
