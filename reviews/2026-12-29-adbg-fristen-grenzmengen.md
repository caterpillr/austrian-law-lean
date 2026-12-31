# Review 29. 12. 2026: ADBG 2021 § 22 und § 28 Abs 2, Grenzmengenverordnung 2015 (`ADBG/*.lean`, `Fragen/AntiDoping.lean`)

Alle 94 Mengen und Einheiten in `GrenzmengenDaten` stimmen mit Anlage 1 überein (maschinell in Reihenfolge verglichen, einschließlich Testosteron, Prasteron, Tetracosactid je Form, mg/μg/IE). „übersteigend“ ist richtig strikt. Es gibt Funde der Klasse 1.

| Nr | Datei:Deklaration | Klasse | Befund | Quelle (Norm + Absatz) |
|---|---|---|---|---|
| 1 | `ADBG/Fristen.lean`: `einleitungFristgerecht` (Zweig `.offen`) | 1 | Samstags-Jahrestag, Benachrichtigung danach, `versuchInFrist = ja` ergibt `offen`. Die Bedingungen sind alternativ („oder“): richtig ist `ja`, gleich wie die Verschiebung ausgeht. Auch `nein` beim Versuch lässt es offen (richtig). Kein Satz deckt den Fall. | ADBG § 22 |
| 2 | `Fristen.lean`: `benachrichtigungRechtzeitig`, `Ergebnis.offen` | 1 | Bei Jahrestag am Wochenende/Feiertag ist jede spätere Benachrichtigung `offen`, auch eine im Jahr 2040. Offen ist höchstens der Zeitraum bis zum nächsten Werktag; danach ist sie nach beiden Lesarten verspätet. | ADBG § 22; § 903 ABGB |
| 3 | `Fristen.lean`: Kopf „Geltungsbeginn“ | 1 | § 36 Abs 1 verdreht: Es gilt das Recht zur Tatzeit, **es sei denn**, das Recht zur Entscheidungszeit ist günstiger. Der Kopf sagt, das Tatzeitrecht gelte nur, wenn es günstiger ist. | ADBG § 36 Abs 1 |
| 4 | `Fristen.lean`: Kopf; `frage_verjaehrung_vor_2021` | 1 | § 36 Abs 2 fehlt: Verfahren wegen Verstößen gegen das ADBG 2007 richten sich (ohne Beschränkung auf anhängige) nach den Verfahrensbestimmungen zur Tatzeit, außer das neue Recht ist günstiger. „regelt nur anhängige Verfahren“ stimmt nur für Abs 1. Ergebnis `offen` bleibt vertretbar. | ADBG § 36 Abs 2 |
| 5 | `Grenzmengen.lean`: Kopf „Auffangzeile“; `pruefe` | 1 | „Für alle anderen gibt es keine Grenzmenge in der Anlage“ ist falsch: Nicht genannte exogene anabol-androgene Steroide haben 100 mg. Das Modell hat keine Eingabe für die Gruppenzugehörigkeit, obwohl `GrenzmengenDaten` sie als „Eingabe des Aufrufers“ ankündigt. | GrenzmengenV Anl. 1 Z 1.1.a |
| 6 | `Grenzmengen.lean`: `besitzStrafbar` | 1 | `ja`, ohne dass der Stoff „in der Verbotsliste genannt“ ist: weder Eingabe noch ausgewiesene Annahme. Die Zeile in der Anlage ersetzt das nicht. | ADBG § 28 Abs 2 |
| 7 | `Fristen.lean`: Doc `einleitungFristgerecht` | 1 | „Das Verfahren darf eingeleitet werden, wenn …“ macht aus „nur dann, wenn“ eine hinreichende Bedingung; widerspricht dem Kopf. `ja` heißt nur: diese Voraussetzung ist erfüllt. | ADBG § 22 |
| 8 | `Grenzmengen.lean`: Kopf „Geltungsbeginn“ und „Fassung“ | 1 | „der Wortlaut des Absatzes 2 blieb dabei unverändert“ widerspricht oben „ist nicht verglichen … nicht gelesen“. Unbelegte Aussage streichen. | ADBG § 28 (NOR40204005 nicht gelesen) |
| 9 | `Fragen`: `frage_pflaster_ohne_vorsatz` | 2 | Beginnt nicht mit Ja/Nein/Offen. „Darf ich?“: aus `nein` zu Abs 2 folgt kein Dürfen (Besitz ist als vorschriftswidrig vorgegeben). „wäre überschritten“ beweist der Satz nicht. „nicht verkaufen oder weitergeben“ schließt Anwendung bei anderen nicht aus; „Ob du es weitergeben wolltest, ist Tatfrage“ widerspricht dem Sachverhalt. | ADBG § 28 Abs 2 |
| 10 | `Fragen`: `frage_insulin_einheit` | 2 | Beginnt nicht mit Ja/Nein/Offen; Frage unverständlich (IE-Zahl „in Mikrogramm gemessen“). „Nicht geregelt“ ist irreführend: Insulin ist geregelt, nur die Eingabeeinheit passt nicht. | Anl. 1 Z 3.5 |
| 11 | `Fragen`: `frage_verjaehrung_am_jahrestag` | 2 | „Darf er einleiten? Ja.“ ist zu weit: § 22 ist nur notwendig (der Nachsatz widerspricht dem „Ja“). Besser nach der Frist fragen. | ADBG § 22 |
| 12 | `Fragen`: `frage_verjaehrung_samstag` | 2 | „wenn nein, zu spät“ gilt nur ohne rechtzeitigen angemessenen Versuch (im Satz `versuch = offen`, in der Frage nicht erwähnt). | ADBG § 22 |
| 13 | `Grenzmengen.lean`: Kopf „Vorsatz“, Doc `vorsatz` | 2 | Verkürzt auf „Vorsatz zum Inverkehrbringen oder Anwenden“; es fehlt „zu Zwecken des Dopings im Zusammenhang mit jeglicher sportlichen Aktivität“ (steht nur im Zitat). | ADBG § 28 Abs 2 |
| 14 | `Grenzmengen.lean`: `suche` | 2 | Klassenzeilen (SARMs, Releasing Faktoren, IGF-1-, PPAR-delta-, AMPK-Zeile) treffen nur den Klassennamen; ein einzelner Wirkstoff ergibt `nichtGeregelt`, obwohl die Anlage ihn erfassen kann. Nicht ausgewiesen. | Anl. 1 Z 1.2, 2.5, 3.5 |
| 15 | `GrenzmengenDaten.lean`: Kopf | 2 | „sie setzt die Grenzmenge nach § 28 Abs 7 ADBG 2021 fest“ und „gilt für Besitz ab 2015“ stellen die in `Grenzmengen` offene Lesart als Text dar (§ 1 nennt § 22a Abs 7 ADBG 2007). „Der Text gibt die Mengen bezogen auf die Reinsubstanz an“: das sagt § 28 Abs 7, nicht die Anlage. | GrenzmengenV § 1; ADBG § 28 Abs 7 |
| 16 | `Fristen.lean`: `amEndeFeiertag`, `jahrestag` | 2 | Feiertag von Hand als `Bool` statt Kalender (AGENTS „Fristen nie von Hand rechnen“): 1. 1. 2031 mit `false` gilt als Werktag. 29. Februar als Beginn steht nicht unter den Annahmen. | AGENTS 3.2; § 22 |
| 17 | `Fristen.lean`: „Nicht modelliert“, COVID-Punkt | 2 | Behauptete Hemmung (22. 3. bis 30. 4. 2020) für diese Frist ohne Norm und Beleg; § 22 gilt erst seit 2021. | keine |
| 18 | `Fristen.lean`: Kopf | 3 | „§ 22 Satz 2“ gibt es nicht (ein Satz). „Verweis auf Anti-Doping-Regelungen als `versuchInFrist` mitgeführt“ ist falsch. „Voreinstellung `.offen`“: der Parameter hat keine. Befund 1 nennt nur den Satz für den Jahrestag, nicht `benachrichtigungVerspaetet_werktag`. | ADBG § 22 |

Offen:
- Ob § 28 Abs 2 in NOR40204005 gleich lautet; ob die Verordnung 2015 fortgilt (Lesart, als `offen` richtig geführt).
- Die Rechtsprechungssuche (Befund „kein Rechtssatz“) habe ich nicht wiederholt.
- Die Funde 1 und 2 sind aus dem Code gelesen, nicht mit `#eval` nachgerechnet; kein Build ausgeführt.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben: `Fristen.einleitungFristgerecht` gibt bei `offen` mit Versuch `ja` jetzt `ja`. |
| 2 | Behoben: `Fristen.benachrichtigungRechtzeitig` gibt `offen` nur für Benachrichtigungen bis sieben Tage nach dem Jahrestag (Annahme `verschiebungstage`); später `verspaetet`. Beispiel `frage…` mit 1. April 2031. |
| 3 | Behoben: § 36 Abs 1 im Kopf richtig wiedergegeben (Recht zur Tatzeit, außer Recht zur Entscheidungszeit ist günstiger). |
| 4 | Behoben: § 36 Abs 2 im Kopf genannt; Ergebnis bleibt `offen`. |
| 5 | Behoben: Auffangzeile im Kopf und in `pruefe` richtig beschrieben; Gruppenzugehörigkeit nicht modelliert, Ergebnis `nichtGeregelt`. |
| 6 | Behoben: `inVerbotsliste : Bool` als Tatsache eingeführt; ohne sie `nein`. Alle Aufrufe angepasst. |
| 7 | Behoben: Doc-Kommentar „nur dann, wenn“ als notwendige Bedingung. |
| 8 | Behoben: Kopf sagt nur noch, dass der Wortlaut von Abs 2 in der älteren Fassung nicht verglichen ist. |
| Klasse 2 | Fragen beginnen mit Ja, Nein oder Offen; Frage zum Insulin und zum Pflaster umgeschrieben. Die anderen Punkte (verkürzter Vorsatz, Feiertag als Bool) bleiben offen, siehe PR.md. |
| Zusatz | Die Dokumentnummer von ADBG § 28 war falsch (NOR40271368 ist BSFG § 28); richtig ist NOR40271030, Vorfassung NOR40229477. Zweite Zitatprüfung durch den Leser: nur noch eine Meldung, dort als eigener Wortlaut gekennzeichnet. |
