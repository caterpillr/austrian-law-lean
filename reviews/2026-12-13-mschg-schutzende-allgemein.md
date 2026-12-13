Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: MSchG/SchutzfristenAllgemein (Ende des Kündigungsschutzes nach der Entbindung)

Datum: 13. 12. 2026. Gegenstand: `AustrianLawLean/MSchG/SchutzfristenAllgemein.lean` und `frage_schutzende_februar`
in `AustrianLawLean/Fragen/Mutterschutz.lean`. Verglichen mit `MSchG/Schutzfristen.lean` (`volleMonateSeit`,
`geschuetztNachEntbindungAm`, `geschuetztNachModulAm`) und `MSchG/Mutterschutz.lean` (`inSchutzfrist`) sowie den
Sätzen `Datum.plusMonate_mono`, `Datum.plusMonate_mono_monate` in `Grundlagen/Datum.lean`. Nur gelesen: kein Netz
(Wortlaut von § 10 Abs 1 MSchG und § 902 Abs 2 ABGB nicht neu gegen das RIS geprüft, nur gegen die Zitate in
`Schutzfristen.lean`), kein `lake` (Beweise nicht neu gebaut; die Beweisskizzen wurden von Hand nachvollzogen).

## Ergebnis

Keine Fehler der Klasse 1 oder 2. Die Sätze sind richtig formuliert und passen zu den Definitionen, die Beispiele
rechnen richtig, Issue #99 wird nicht überzogen. Zwei Funde der Klasse 3 (Frage unvollständig, Etikett
„Zählung nach § 902 Abs 2“), mehrere der Klasse 4.

## Prüfung der fünf Punkte

1. **Quantoren, Voraussetzungen, Richtung, Einschließlichkeit.**
   * `modul_gleich_tag`: `∀ b k`, gültig, Jahr ≥ 2000; Gleichheit zweier `Bool`. Ablauf von Hand geprüft:
     `volleMonateSeit = |{m < 13 | plusMonate b m < k}| - 1`. Ist `plusMonate b 4 < k`, sind wegen der
     Antitonie die Monate 0 bis 4 gezählt (mindestens 5, also `- 1 ≥ 4`, nicht `< 4`, `inSchutzfrist = false`;
     `le k (plusMonate b 4) = false`). Sonst höchstens 4 (`- 1 < 4`, `true`; `le = true`). Richtig. Die
     Nat-Subtraktion bei Zählung 0 (k nicht nach b) ist unschädlich.
   * `schutz_gdw_tageszahl`: `k ≤ Ende` mit Tageszahlen, einschließlich; Docstring stimmt.
   * `schutz_endet_endgueltig`: richtig (Kontraposition über `schutz_gdw_tageszahl`).
   * `schutzende_mono`: Voraussetzung `b ≤ b'`, Folgerung: geschützt für `b` am Tag `k` also geschützt für `b'`
     am Tag `k`. Richtung stimmt (`plusMonate_mono`: späterer Beginn, Ende nicht früher). Docstring und Kopf
     sagen ehrlich, dass Tage vor der Entbindung `b'` nicht Gegenstand sind. Der Satz selbst verlangt `k` nicht nach
     `b'`; für `k < b'` ist er inhaltsleer (siehe Fund 4.5).
   * `lt_iff_toTag`, `le_iff_toTag`, `plusMonate_ok`: Hilfssätze, Voraussetzungen vollständig.
2. **Beispiele.** 31. 10. 2026 plus 4 Monate: Monatsindex 9 + 4 = 13, Jahr 2027, Monat 2, `min 31 28 = 28`, also
   28. 2. 2027. Richtig. 30. 10. 2026 ergibt ebenfalls den 28. 2. 2027 (Klemmregel); die Aussage „Grenze fällt
   auf denselben Tag“ stimmt. 1. 3. und 2. 3. 2027 liegen danach: `false`. Alle sechs Konjunkte von
   `modul_gleich_tag_beispiel` sind richtig. Das `example` zu `schutzende_mono` (30. 10. auf 31. 10., Tag
   28. 2. 2027) erfüllt alle Voraussetzungen.
3. **Lesart und Rechtsprechung (Issue #99).** Das Modul überzieht nichts: Kopf, „Rechtsprechung: Keine eigene“
   und der Satz „Die Sätze sagen nichts darüber, welche Lesart die Gerichte anwenden“ sind ehrlich und
   stimmen mit der Spannung in `Schutzfristen.lean` überein (keine Entscheidung gefunden, Gegenpunkt nur als
   Analogie). Kein Rechtsprechungssatz wird behauptet.
4. **Frage `frage_schutzende_februar`.** Die Aussage `geschuetztNachEntbindungAm ... = true ∧ ... = false`
   stimmt zum Beispiel. Der Hinweis auf Lesart und Issue #99 ist da. Mängel: Fund 3.1.
5. **Beschreibung von `schutzende_mono`.** Ehrlich: sie nennt die Richtung, die nicht strenge Monotonie
   (Klemmregel, `plusMonate_nicht_streng`) und den Ausschluss von Tagen vor der Entbindung. Die Kurzfassung im
   Kopf („bei späterer Entbindung endet der Schutz nicht früher“) und der Befund sind damit gedeckt. Eine
   Kleinigkeit: Fund 4.5.

## Funde

### Klasse 3 (Wertungs- oder Darstellungsfragen, kein Fehler im Beweis)

3.1 `Fragen/Mutterschutz.lean`, `frage_schutzende_februar`: Die Frage lautet „Bin ich … noch vor einer Kündigung
geschützt?“, die Antwort „Ja“ sagt nichts zur Ausnahme in § 10 Abs 1 („es sei denn, daß dem Dienstgeber die
Schwangerschaft beziehungsweise Entbindung nicht bekannt ist“). Der Satz belegt nur das Fristende, nicht die
Wirksamkeit der Kündigung. Vorschlag: in der Antwort ein Halbsatz „sofern dem Dienstgeber die Entbindung bekannt ist
(Kenntnis ist nicht Gegenstand dieses Satzes, siehe `MSchG.Mutterschutz.kuendigung`)“ oder die Frage auf das Fristende
verengen („Läuft die Viermonatsfrist am 28. Februar 2027 noch?“). Außerdem beantwortet die Antwort den zweiten Teil
(1. März nicht mehr) nur indirekt; ein ausdrückliches „am 1. März: nein, im Modell“ wäre klarer.

3.2 `SchutzfristenAllgemein.lean`, Docstring von `modul_gleich_tag`: Er nennt die eine Seite „die Zählung des Moduls“
und die andere „die Zählung nach § 902 Abs 2 ABGB“. Beide Seiten rechnen mit `plusMonate` und der Lesart des
entsprechenden Tages; `volleMonateSeit` beruft sich in `Schutzfristen.lean` ebenfalls auf § 902 Abs 2. Der Satz zeigt
die innere Übereinstimmung zweier Formulierungen des Modells (Schutz am Tag `k` gegen Zahl abgelaufener Monatsfristen
`< 4`), keine unabhängige Bestätigung gegen das Gesetz. Vorschlag: „Tagesvergleich mit dem Fristende“ gegen „Zählung
abgelaufener Monatsfristen, wie `Mutterschutz.inSchutzfrist` sie verlangt“ nennen.

### Klasse 4 (Prosa, Belege, Kleinigkeiten)

4.1 Kopf, dritter Absatz, und `site/module.md`: `volleMonate_hoechstens_12` steht unter „was daraus folgt“ und in der
Spalte der Hauptsätze. Der Satz folgt aber nicht aus der Übereinstimmung, sondern aus dem Bau von `volleMonateSeit`
(`List.range 13`), der Docstring sagt das selbst. Er ist ein Hilfs- bzw. Hygienesatz und gehört nicht in die Liste der
Hauptergebnisse.

4.2 Docstring von `modul_gleich_tag_beispiel`: Er nennt `modul_gleich_tag`, `schutz_gdw_tageszahl` und
`schutz_endet_endgueltig` als Quelle der Werte, der Beweis ist aber `decide +kernel` ohne diese Sätze. Entweder
„Kontrollrechnung mit `decide`“ schreiben oder die Sätze tatsächlich anwenden. Das folgende `example` nutzt nur
`modul_gleich_tag`; `schutz_gdw_tageszahl` und `schutz_endet_endgueltig` haben kein Anwendungsbeispiel an Daten
(die Anforderung „Nicht-Leerheit“ ist bei ihnen nur über die Bool-Beispiele indirekt erfüllt).

4.3 Kopf, Befund 1: „(29. im Schaltjahr)“ ist durch keinen Satz und kein Beispiel in der Datei belegt (folgt aber aus
`plusMonate` und `tageImMonat`). Ein Beispiel (31. 10. 2027 ergibt 29. 2. 2028) oder die Klammer streichen.
Der Kopf zitiert außerdem die Klemmregel des § 902 Abs 2 ABGB nicht wörtlich (der zitierte Satz in
`Schutzfristen.lean` enthält nur den ersten Halbsatz); die Klemmregel trägt aber das Hauptbeispiel. Wörtliches Zitat
des Satzes „fehlt dieser Tag …“ gegen `NOR12018626` ergänzen (in diesem Review nicht gegen das RIS geprüft).

4.4 Voraussetzung „gültig“: Kopf und `site/befunde.md` sagen „jede Entbindung und jeden Tag ab dem 1. Jänner 2000 /
ab 2000“. Die Sätze verlangen zusätzlich `gueltig = true`. Im Befund steht „gültige Daten ab 2000“, in Kopf und
Startseite nicht.

4.5 `schutz_endet_endgueltig`: Der Docstring „Ist die Entbindung an einem Tag `k` nicht mehr geschützt“ ist sprachlich
schief (die Entbindung ist nicht geschützt, die Dienstnehmerin); der Befund lässt „für dieselbe Entbindung“ weg.
`schutzende_mono`: Weil `k < b'` zulässig ist, gilt der Satz dort trivial (`geschuetztNachEntbindungAm` ist für Tage
vor der Entbindung `true`, `schutz_gdw_tageszahl` gilt auch dort); der Hinweis im Docstring ist ausreichend, eine
Voraussetzung `Datum.le b' k` wäre aber der deutlichere Satz. Ein Beispiel mit echt späterem Fristende (zum Beispiel
15. 10. gegen 20. 10. Entbindung) fehlt; das einzige Beispiel liegt im Klemmfall mit gleichem Ende.

4.6 `lt_antitone`: Der Docstring („Das Fristende nach `m` Monaten rückt nie vor, wenn `m` wächst“) beschreibt die
Aussage unscharf; gemeint ist: Liegt das Ende nach `m + 1` Monaten vor `k`, so auch das nach `m` Monaten. Der Name
ist zudem missverständlich (Antitonie von `m ↦ lt (plusMonate b m) k` gegenüber `m + 1`).

## Zusammenfassung der Eindrücke

Die Beweise und Aussagen sind sachlich korrekt und gut abgegrenzt. Zu beheben sind vor allem die Frage (Kenntnis des
Dienstgebers, Antwort zum 1. März), das Etikett „nach § 902 Abs 2“ in `modul_gleich_tag` und die Verweise im Docstring
des Beispielsatzes auf Sätze, die er nicht benutzt.

## Erledigung

| Fund | Erledigt |
|---|---|
| 3.1 | Frage auf das Fristende verengt, Kenntnis des Dienstgebers genannt, 1. März ausdrücklich beantwortet (`Fragen/Mutterschutz.lean`). |
| 3.2 | Docstring von `modul_gleich_tag` und Dateikopf: „Tagesvergleich“ gegen „Zählung abgelaufener Monatsfristen“, Hinweis auf innere Übereinstimmung. |
| 4.1 | `volleMonate_hoechstens_12` als Hilfssatz gekennzeichnet, aus der Tabelle in `site/module.md` genommen. |
| 4.2 | Docstring des Beispielsatzes: „Kontrollrechnung mit `decide`“; neues `example` wendet `schutz_gdw_tageszahl` und `schutz_endet_endgueltig` an. |
| 4.3 | `modul_gleich_tag_schaltjahr` belegt den 29. Februar. Die Klemmregel steht im Wortlaut-Zitat von § 902 Abs 2 ABGB in `MSchG/Schutzfristen.lean`; kein neues Zitat. |
| 4.4 | Kopf nennt „gültige Daten“. |
| 4.5 | Docstring umformuliert; Beispiel zu `schutzende_mono` mit echt späterem Ende (15. gegen 20. März). Voraussetzung `k` nach `b'` nicht ergänzt: Der Docstring nennt die Einschränkung. |
| 4.6 | Docstring von `lt_antitone` präzisiert. |
