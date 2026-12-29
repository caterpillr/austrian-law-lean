# Review 29. 12. 2026 vor dem PR: ADBG 2021 §§ 22 und 28 Abs 2, 6, 7, Grenzmengenverordnung 2015

Geprüft: `ADBG/Fristen.lean`, `ADBG/Grenzmengen.lean`, `ADBG/GrenzmengenDaten.lean`, `Fragen/AntiDoping.lean`, gegen den gespeicherten Gesetzes- und Verordnungstext (ohne neue RIS-Abfrage).

## Kurzurteil

**Noch nicht einreichen.** Ein Fund der Klasse 1 (eine Frage wird mit dem Gegenteil beantwortet) und einige der Klasse 2, zum Teil solche, die ein früheres Review schon nannte und die nicht oder nur teilweise erledigt sind. Die Daten der Anlage sind richtig.

## Geprüft und in Ordnung

* **Anlage 1:** Alle Zeilen maschinell gegen die Tabelle verglichen, Name, Form, Menge und Einheit: 94 Einträge; der Text hat 97 Tabellenzeilen, davon drei Überschriftzeilen (Prasteron, Testosteron, Tetracosactid). Keine Zeile fehlt, keine Menge weicht ab (auch Depot, Pflaster, IE, µg, 4,5 mg, 0,25 mg, 1,5 mg).
* „übersteigende Menge“ ist strikt (`>`). Die Daten- und Verfahrensreihenfolge in `besitzStrafbar` (Stichtag zuerst) stimmt.
* `einleitungFristgerecht`: verspäteter Brief mit rechtzeitigem Versuch und offene Verschiebung mit Versuch `ja` sind richtig.
* Stichproben zu „keine Wirkung“: § 1 (samt Abs 3), § 19 und § 26 ADBG; keine Folge für §§ 22 und 28 Abs 2, die das Modell übersieht.

## Funde

### Klasse 1

1. **`Fragen/AntiDoping.lean`, `frage_pflaster_ohne_vorsatz` (Zeile 37 f.):** Die Frage lautet „Darf ich es besitzen?“, die Antwort „**Nein.**“. Gelesen heißt das „du darfst nicht“; bewiesen ist das Gegenteil, nämlich dass § 28 Abs 2 nicht erfüllt ist. Dazu schließt „nicht verkaufen oder weitergeben“ eine Anwendung bei anderen nicht aus. Kleinste Behebung: „Ich will es weder weitergeben noch bei anderen anwenden. Mache ich mich durch den Besitz nach § 28 Abs 2 strafbar?“ und „Nein, nicht nach Abs 2 …; ob der Besitz sonst erlaubt ist, sagt das Modell nicht.“

### Klasse 2

2. **`Fristen.lean`, `benachrichtigungRechtzeitig` (Zeilen 86 bis 91): verspätet, obwohl eine offene Lesart rechtzeitig ergibt.** Karfreitag und 24. Dezember sind keine Feiertage im Sinn der Eingabe `amEndeFeiertag`, verschieben aber etwa nach § 33 Abs 2 AVG das Fristende (im Modul selbst als möglicher Rahmen offen gelassen). Beispiel, nachgerechnet: Verstoß 26. März 2022, Jahrestag Karfreitag 26. März 2032, Benachrichtigung 30. März 2032 (Dienstag nach Ostern): `verspaetet`, `einleitungFristgerecht … nein = nein`. Kleinste Behebung: `Grundlagen/Fristende` verwenden (AGENTS: Fristen nie von Hand rechnen) und zwischen frühem und spätem Ende `offen` geben.
3. **Ebenda, `verschiebungstage`: offen, obwohl jede Lesart verspätet ergibt.** Verstoß 15. März 2021, Jahrestag Samstag 15. März 2031, Benachrichtigung 18. März 2031 (Dienstag): `offen`. Spätestens endet die Frist am Montag, 17. März. Die sieben Tage stehen nicht unter `## Annahmen`. Die Behebung aus Fund 2 löst auch das.
4. **`frage_verjaehrung_am_jahrestag` (Zeile 19 f.):** „Darf er das Verfahren einleiten? **Ja.**“ Der letzte Satz der Antwort sagt selbst, dass § 22 nur eine notwendige Bedingung ist. Kleinste Behebung: „Ist die Frist des § 22 gewahrt?“
5. **`frage_verjaehrung_vor_2021` (Zeile 32):** nennt nur § 36 Abs 1 („nur anhängige Verfahren“). Abs 2 gilt für Verfahren wegen Verstößen gegen das ADBG 2007 ohne diese Beschränkung (Verfahrensbestimmungen zur Tatzeit, außer das neue Recht ist günstiger). Der Modulkopf sagt das richtig; den Satz in die Antwort übernehmen. Das Ergebnis „Offen“ bleibt.
6. **`Fristen.lean`, `benachrichtigungRechtzeitig`: unmögliche Eingabe ergibt `ja`.** Eine Benachrichtigung vor dem Verstoß (1. Jänner 2021 bei Verstoß 10. März 2022) ist `rechtzeitig`. Kleinste Behebung: `if Datum.lt benachrichtigt verstoss then .offen` (oder eigener Ausgang), dazu ein Beispiel.
7. **`GrenzmengenDaten.lean`, Kopf (Zeilen 10 bis 14):** „sie setzt die Grenzmenge nach § 28 Abs 7 ADBG 2021 fest“ stellt die in `Grenzmengen.lean` offene Lesart als Text dar (§ 1 der Verordnung nennt § 22a Abs 7 ADBG 2007). „Der Text gibt die Mengen ‚bezogen auf die Reinsubstanz des Wirkstoffes‘ an“: Das sagt § 28 Abs 7, nicht die Anlage. Beide Sätze entsprechend umformulieren.

### Klasse 3

8. `Fristen.lean`, Kopf: „§ 22 Satz 2“ gibt es nicht (§ 22 ist ein Satz). „Voreinstellung `.offen`“ für `versuchInFrist`: Der Parameter hat keine. „Der Verweis … auf die Anti-Doping-Regelungen … als Eingabe `versuchInFrist` mitgeführt“ ist falsch. Die Hemmung durch die COVID-19-Maßnahmen steht ohne Norm und Beleg. Die Zählung bei einem Verstoß am 29. Februar steht nicht unter `## Annahmen`.
9. `Fristen.lean`, Zeile 147: „Feststehend rechtzeitig … unabhängig vom Versuch“. Das Beispiel liegt nach einem Samstags-Jahrestag und ist ohne Versuch `offen` (so auch `frage_verjaehrung_samstag`). Richtig: „bei festgestelltem Versuch erfüllt“.
10. `frage_verjaehrung_samstag`: „wenn nein, zu spät“ gilt nur ohne rechtzeitigen angemessenen Versuch.
11. `frage_insulin_einheit`: „401 Internationale Einheiten, aber in Mikrogramm gemessen“ ist unverständlich.
12. `Grenzmengen.lean`, „Nicht modelliert“: § 28 hat keinen Abs 8. Der letzte Punkt dieses Abschnitts und der Doc-Kommentar von `Ergebnis` („die Grenzmenge wird übersteigen“) sind verunglückt.
13. `Grenzmengen.lean`, `suche`: nicht ausgewiesen ist, dass die Klassenzeilen (SARMs, Releasing Faktoren, IGF-1 Analoga, PPAR-delta, AMPK) nur den Klassennamen treffen; ein einzelner Wirkstoff ergibt `nichtGeregelt`. Ebenso ist ein Pflaster mit Prasteron oder Tetracosactid eine „andere Zubereitung“, ergibt aber `nichtGeregelt`.
14. `GrenzmengenDaten.lean`, Kopf: „Die Namen stehen genau so im Text“ stimmt nicht ganz („synonym …“ steht hier in Klammern, „3, 17-dion“ ohne Leerzeichen); eine Einheit `mikro` gibt es nicht.
15. `site/befunde.md` (Grenzmenge ohne Gleichheit) und Modulkopf kürzen den Vorsatz auf „Inverkehrbringen oder Anwenden“; es fehlt „zu Zwecken des Dopings im Zusammenhang mit jeglicher sportlichen Aktivität“.

## Nicht geprüft

Rechtsprechungssuche nicht wiederholt. Frühere Fassung von § 28, ADBG 2007 und Verordnung 2010 nicht gelesen. Kein voller Build; nur einzelne `#eval` zu den Funden 2, 3, 6 und 13.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| Klasse 1 | Frage und Antwort fragen nach der Strafbarkeit nach § 28 Abs 2, nicht nach dem Dürfen. |
| Fristende und Sieben-Tage-Fenster | `benachrichtigungRechtzeitig` rechnet mit `Fristende.rechtzeitigMitOderOhneVerschiebung`; dazwischen `offen`, Beispiel Karfreitag 2032. |
| Benachrichtigung vor dem Verstoß | `offen`, mit Beispiel. |
| Fragen zu § 22 und § 36 | Umformuliert; § 36 Abs 2 genannt. |
| Kopf der Datenmodule | Keine Entscheidung mehr über die Grundlage der Verordnung; § 28 Abs 7 richtig zugeordnet. |
| Klasse 3 (8 bis 15) | Köpfe, Doc-Kommentare, Frage zu Insulin und Befund berichtigt. |

### Nachtrag (Schlussprüfung vor dem PR)

* Die frühere Fassung des § 28 (`NOR40229477`) ist jetzt gelesen und verglichen: Abs 1 bis 6 gleich, Abs 7 ändert nur die Bezeichnung der
  zuständigen Ministerinnen und Minister. Der Modulkopf sagt das.
* Der Befund auf der Seite ist in Alltagssprache neu geschrieben.
