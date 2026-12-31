# Semantische Prüfung: StraßentunnelSG (§§ 3, 4, 6, 7a, 9, 10) und ÖPNRV-G (§§ 26, 30b)

Stand 30. Dezember 2026. Nur gespeicherte Norm- und Entscheidungstexte, keine RIS-Abfrage. Keine Rechtsauskunft.

## Blindrechnung (vor dem Lesen des Diffs)

* Fragen 1 bis 6: Nein (72 Stunden; höchstens drei Jahre; Medien nur ohne Identifizierbarkeit; Meldebericht ein Monat; Großübung
  alle vier Jahre; wesentliche Änderung braucht Verfahren). Frage 7: Ja, wenn die Anzeige am 4. März eingelangt ist und die
  Änderung bloß anzeigepflichtig war (acht Wochen enden 29. April). Frage 9: Ja (30. Juni 2027, Mittwoch).
* Frage 8: Nach § 26 Abs 3 Satz 1 nein; ob Satz 2 („jedenfalls“, 5 813 826 Euro) Eigenmittel verlangt, sagt der Wortlaut nicht
  eindeutig. **Abweichung von der Antwort im Diff (Fund 1).**
* Grenzfälle (72 h genau, sechs Jahre am Jahrestag, Monatsletzter, Ende am freien Tag): Übereinstimmung mit den Sätzen.

## Funde

1. **Klasse 2** (für Fragende eine möglicherweise falsche Antwort). `Fragen/StrassentunnelPflichten.lean`, `frage_ohne_eigenmittel`.
   Die Antwort sagt ohne Einschränkung „Nein“. `OePNRV/Bundesmittel.lean` hält selbst fest, es sei offen, ob der Mindestbetrag
   des Satzes 2 nur gegen Eigenmittel fließt, und bindet ihn an keine Bedingung. Der Satz belegt nur Satz 1.
   Vorschlag: Frage auf den Beitrag nach § 26 Abs 3 Satz 1 einschränken oder antworten: „Nach Satz 1 nein; für den
   Mindestbetrag nach Satz 2 lässt der Wortlaut es offen.“
2. **Klasse 2.** `StrassentunnelSG/Video.lean`, Kopf, Lesart „72 Stunden“: „§ 903 ABGB nennt nur Tage, Wochen, Monate und Jahre“
   ist falsch. § 903 (`NOR12018627`) spricht vom „letzten Tag“ und vom Sonntag oder anerkannten Feiertag; die Aufzählung nach
   Tagen, Wochen, Monaten und Jahren steht in § 902 (`NOR12018626`).
   Vorschlag: „§ 902 regelt nur Fristen nach Tagen, Wochen, Monaten und Jahren; § 903 verschiebt nur einen letzten Tag.“
3. **Klasse 2.** `OePNRV/Bundesmittel.lean`, Docstring `fassungModelliert`: „§ 38: Die heutige Fassung … gilt seit 28. Mai 2015.“
   § 38 (`NOR40170113`, gespeicherter Text) nennt nur den 1. Jänner 2000 und den 1. Jänner 2002.
   Vorschlag: als Fassungsdatum laut RIS (`NOR40170110`, `NOR40170118`) ausweisen, „§ 38“ streichen.
4. **Klasse 3.** `Aenderungen.lean`, `vornahmeErlaubt`, und `frage_strassentunnelpflichten_acht_wochen`. Die Funktion kennt das
   Vorhaben nicht. Wer eine wesentliche, erhebliche Änderung im Betrieb (§ 10 Abs 1) bloß anzeigt und acht Wochen nichts hört,
   bekommt `ja`; das Schwesterbeispiel `frage_…_umbau` sagt, die Anzeige genüge nicht. § 10 Abs 3 und 4 kann man so lesen, der
   Kopf benennt die Frage aber nicht, und die Antwort nennt die Voraussetzung nicht. Vorschlag: als offene Lesart in den Kopf;
   Antwort um „bei einer bloß anzeigepflichtigen Änderung“ ergänzen (oder `weg` als Eingabe und sonst `offen`).
5. **Klasse 3.** `Video.lean`, `Alter.stunden : Nat`. 72 Stunden 30 Minuten als „72“ (vollendete Stunden) ergibt `darfBleiben`,
   obwohl Z 6 die Löschung verlangt. Vorschlag: im Feld „angefangene Stunden“ festlegen oder in Minuten rechnen.
6. **Klasse 3.** `Manager.lean`, `konformitaetRechtzeitig`. § 9 betrifft nur Tunnel, die bei Inkrafttreten schon freigegeben
   waren (Abs 1); die „Annahme“ im Kopf nennt nur § 1. Vorschlag: Annahme ergänzen.
7. **Klasse 3.** `Bundesmittel.lean`, Befund `bundesbeitrag_eigenmittel` („ohne Eigenmittel … keinen Cent“): Der Satz verlangt
   `z % 2 = 0`; `bundesbeitragHoechstensCent t 1001 0 .ja` ist `none`. Vorschlag: bei `eigenmittelCent = 0` immer `some 0`.
8. **Klasse 3.** `Manager.lean`, `meldeberichtRechtzeitig`: `none` heißt zugleich „keine Pflicht“ (`.nein`) und „vor der Fassung“;
   der Kopf spricht von ‚nicht modelliert‘. Vorschlag: im Kopf wie im Docstring `none` nennen oder die Fälle trennen. Der Kopf
   sagt zudem, § 4 Abs 7, 8, 10 hätten früher denselben Wortlaut, rechnet sie aber erst ab 2011: Grund angeben.
9. **Klasse 4.** `Video.lean`, Befund und Docstrings „nie“ (`medien_nie_identifizierend`, `gewoehnlich_nie_erkennbar`): bewiesen
   nur für den Stichtag 30. Dezember 2026. Vorschlag: Stichtag allquantifizieren (mit `fassungModelliert`).
10. **Klasse 4.** `Fragen`: „angezeigt am 4. März“ besser „bei der Behörde eingelangt“ (§ 10 Abs 4). Bei `frage_…_umbau` ist
    Maßstab nicht „die Sicherheit wesentlich verändert“, sondern eine wesentliche Änderung an Konstruktion, Ausstattung oder
    Betrieb, die die Sicherheitsdokumentation erheblich beeinflussen könnte.
11. **Klasse 4.** `Aenderungen.lean`, „Nicht modelliert“: Der Verweis des § 8 Abs 1 auf „§ 10 Abs. 2“ ist ein mutmaßlicher
    Textfehler; AGENTS.md 8a verlangt dafür eine Datei unter `site/fehler/` (Issue nur mit Freigabe).

## Geprüft ohne Fund

* Wörtliche Zitate der fünf neuen Module gegen die gespeicherten Texte: von Hand verglichen (nicht maschinell), keine Abweichung gesehen.
* Frühere Fassungen: § 4 (vier statt 72 Stunden), § 10, § 26 (anderer Unternehmenskreis in Abs 4), § 3 (gleiche Fristen) stimmen.
  Berichtszeiträume, § 9 Abs 5, acht Wochen nach § 32 Abs 2 AVG, Frühjahr 2020 (Monatsfrist): keine Abweichung.
* Prüfblatt „ohne Einfluss“, nachgelesen § 7, § 11, §§ 13a/13b: keine berechnete Frist oder Zahl, die ein Ergebnis ändert.
* Rechtsprechung nachgeprüft (StSG): sechs VwGH-Treffer und LVwG Burgenland erwähnen nur die Genehmigung nach § 7 Abs 1 bzw.
  das Gesetz allgemein; zu §§ 4, 7a, 10 nichts. In den gespeicherten ÖPNRV-Texten keine Stelle zu § 26 oder § 30b.
* Nicht geprüft: Build, Gate und Mutationstest.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | Frage und Antwort auf den Beitrag nach Satz 1 eingeschränkt, Mindestbetrag als offen genannt |
| 2 | behoben (§ 902 und § 903 ABGB) |
| 3 | Docstring nennt das Fassungsdatum laut RIS |
| 4 | offene Lesart im Kopf; die Frage nennt ‚bloß anzeigepflichtig‘ |
| 5 | Feld zählt angefangene Stunden |
| 6 | Annahme ergänzt |
| 7 | behoben: ohne Eigenmittel immer 0; der Satz braucht keine Teilbarkeit mehr |
| 8 | nicht geändert: `none` ist im Docstring beschrieben; die spätere Grenze 2011 ist die vorsichtigere Antwort |
| 9, 10 | Docstrings und Fragen berichtigt |
| 11 | als offene Frage im PR-Text; keine Fehlerseite ohne Issue |
