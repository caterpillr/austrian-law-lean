Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: Kinderzuschlag (§ 104 EStG 1988), Allaussagen und Fragen

Geprüft: `AustrianLawLean/EStG/KinderzuschlagAllaussagen.lean` (neu), `AustrianLawLean/Fragen/Kinderzuschlag.lean` (neu), gegen `AustrianLawLean/EStG/Kinderzuschlag.lean` (unverändert, Kopf zitiert § 104 Abs 1 bis 5 wörtlich).
Kein RIS-Abruf, kein Build; geprüft wurde im Quelltext (Richtungstest und Zahlenbeispiele von Hand).

## Was stimmt (Stichproben, kein Fund)

* `valorisiere_nah`: Ergebnis `R = 10 q`, `q = ⌊(2bz + 10n) / 20n⌋`. Aus `20 n q ≤ 2bz + 10n` folgt `n R ≤ bz + 5n`, aus `2bz + 10n < 20 n (q+1)` folgt `bz < nR + 5n`. Der exakte Wert `bz/n` liegt also in `[R - 5, R + 5)`: untere Grenze geschlossen, obere offen. Docstring und Befund sagen das richtig. Gegenprobe: 61,65 Euro rundet auf 61,70 (untere Grenze des Intervalls von 61,70 enthalten), 61,75 Euro rundet auf 61,80 (obere Grenze von 61,70 ausgeschlossen).
* `valorisiere_nie_niedriger` und `valorisiere_faktor_eins`: Hypothesen (`n > 0`, `b % 10 = 0`, `n ≤ z`) stehen im Docstring; die Aussage "senkt nie" entspricht `b ≤ valorisiere …`.
* `vorAchtz_ja_gdw`, `vorAchtz_nein_ab_geburtsmonat`, `vorAchtz_offen_nur`: stimmen mit `vorAchtzehntemGeburtstagsmonat` überein (`m + 1 < m18` ja, `m + 1 = m18` je nach Tag offen/ja, sonst nein).
* `kinderzuschlag_zu_gdw` und `kinderzuschlag_offen_gdw`: Die Aufzählung im Befund (sieben Bedingungen) deckt sich mit dem Satz; "feststehend schlägt offen" gilt in der Wertung (`Wertung.und (ofBool …)`), `lesartOffen` nur bei sonst erfüllten Bedingungen.
* `betragOffen_vor_nein` ist als Modellgrenze (nicht Gesetzesaussage) richtig eingeordnet, der Docstring sagt es ausdrücklich. Lesarten (Rundung auf zehn Cent, Geburtstag am Monatsersten) sind als Lesart gekennzeichnet.
* Zahlen: 25 725 / 26 419,60 / 27 317,90 Euro und 60 / 61,60 / 63,70 Euro stimmen mit dem Kopf (Fußnoten) überein; die Beispiel-Rechnungen (61,62 Euro, 1000 · 6160 usw.) sind richtig.
* Abs 4 Satz 1 ("erstmals der Kinderzuschlag ab Jänner 2026 sowie der Grenzbetrag betreffend Einkommensteuerbescheide des Kalenderjahres 2025") ist in `betrag_wechselt_im_anspruchszeitraum` und Frage 3 richtig wiedergegeben.

## Funde

### Klasse 1 (falsche Aussage über Gesetz oder Modell)

1. **`KinderzuschlagAllaussagen.lean`, Befund "Der Betrag steigt nie, hat nur drei Werte …" und Docstring `betrag_mono` ("Satz (Betrag steigt nie)")**: Richtung verdreht. `betrag_mono` beweist `x ≤ y` für einen späteren Monat, also "der Betrag sinkt nie" (nie kleiner als früher). Der Betrag steigt im Modell sehr wohl (60, 61,60, 63,70 Euro), und derselbe Befund sagt im selben Satz, dass er von 60 auf 61,60 wechselt. Der Text des Docstrings nach der Überschrift ("nie kleiner") ist richtig, nur Überschrift und Befund-Titel nicht. Vorschlag: "Der Betrag sinkt nie" bzw. "fällt nie".

### Klasse 2 (Prosa sagt mehr als der Satz)

2. **`Fragen/Kinderzuschlag.lean`, `frage_weniger_einkuenfte`, Antwort "Nein"**: Die Frage lautet "Kann ich den Kinderzuschlag verlieren, weil mein Einkommen im Vorjahr gesunken ist?", die Antwort "Nein. Wer bei höheren Einkünften Anspruch hat, hat ihn bei niedrigeren … in gleicher Höhe". Bewiesen ist (`kinderzuschlag_mono_einkuenfte`) nur: gleicher Fall, gleicher Bescheid, `gesamtbetragEinkuenfte` kleiner, alle anderen Felder (insbesondere `einkuenfteNachParagraph2Abs3Z1Bis4`, Z 1, Kinderabsetzbetrag) unverändert. Nach § 104 Abs 2 Z 2 Satz 1 müssen aber steuerpflichtige Einkünfte nach § 2 Abs 3 Z 1 bis 4 erzielt sein; sinken die Einkünfte auf null, kann das Feld kippen, und auch Z 1 (Berücksichtigung des Absetzbetrags im Bescheid) kann sich mit dem Bescheid ändern. Außerdem vergleicht der Satz zwei Einkünfte im selben Bescheid, nicht den Verlauf über Jahre (anderes Bescheidjahr, anderer Anspruchszeitraum). Die "Nein"-Antwort ist deshalb zu weit; sie müsste die Annahmen nennen (Einkünfte nach Z 1 bis 4 bleiben erzielt, Z 1 und Kinderabsetzbetrag bleiben, derselbe Bescheid) oder "Nein, solange …" lauten. Das Lean-Beispiel der Frage prüft zudem nur den Einzelwert 20 000 Euro und wendet den Satz nicht an.
3. **`KinderzuschlagAllaussagen.lean`, Befund zum Anspruch ("Mehr Einkünfte können den Anspruch nur beenden, nie begründen") und Docstring `kinderzuschlag_mono_einkuenfte` ("weniger Einkünfte schaden nie")**: Der Docstring hat die Klammer "sonst unverändert", der Befund nicht; "schaden nie" gilt nur für den Gesamtbetrag der Einkünfte bei festen übrigen Feldern (nicht für sonstige Bezüge, völkerrechtlich steuerfreie Einkünfte oder die Z-2-Bedingung nach § 2 Abs 3). Befund bitte mit "bei sonst gleichen Angaben (Gesamtbetrag der Einkünfte allein)" einschränken.
4. **`KinderzuschlagAllaussagen.lean`, Befund 1 ("je Anspruchszeitraum konstant und springt nur im Juli")**: Titel behauptet Konstanz im ganzen Anspruchszeitraum und Sprung "nur" im Juli. `bescheidjahr_anspruchszeitraum` nennt aber nur die Monate Juli, Dezember und Jänner bis Juni (August bis November fehlen), und kein Satz sagt "kein Sprung außerhalb des Juli". Beides folgt zwar aus `bescheidjahr_mono` zusammen mit den Randwerten, steht aber nicht als Satz da. Entweder "für jeden Monat" als ∀ über Juli bis Dezember (`7 ≤ m ∧ m ≤ 12`) beweisen oder die Prosa auf "Juli und Dezember" kürzen.
5. **`KinderzuschlagAllaussagen.lean`, Befund 2, Überschrift "für dieselben Monate modelliert, aber nicht umgekehrt"**: "dieselben Monate" widerspricht dem Zusatz "aber nicht umgekehrt". Bewiesen ist nur die Richtung Betrag impliziert Grenzbetrag (`betrag_hat_grenzbetrag`, für gültige Monate 1 bis 12); der Gegensatz folgt aus `betrag_ohne_grenzbetrag_gegenbeispiel`. Die Überschrift sollte lauten: "Zu jedem Monat mit Betrag gibt es einen Grenzbetrag, aber nicht umgekehrt".
6. **`Fragen/Kinderzuschlag.lean`, `frage_achtzehn_geburtstag`**: Die Frage lautet "Bis wann steht der Kinderzuschlag zu …?", die Antwort behauptet, der Monat bis Februar 2028 sei `ja`. Im Modell gibt es ab Jänner 2028 aber keinen Betrag (`kinderzuschlagBetrag 2028 _ = none`), `kinderzuschlag` selbst antwortet für Februar 2028 `betragOffen`, nicht `zu`. Der Satz prüft nur die Altersbedingung (`vorAchtzehntemGeburtstagsmonat`), die Antwort sagt das mit "der Anspruch hängt dann noch von den übrigen Voraussetzungen ab" nur teilweise. Es sollte stehen, dass das Modell für Monate nach Dezember 2027 keinen Betrag kennt (Fußnoten nennen Beträge bis 2027), und die Antwort "bis Februar 2028" ist deshalb reine Altersaussage.

### Klasse 3 (fehlendes Beispiel oder fehlender Beweis)

7. **`Fragen/Kinderzuschlag.lean`, `frage_achtzehn_geburtstag`**: "auch später nicht wieder" ist als Allaussage nur zitiert (`vorAchtz_nein_bleibt`), im Lean-Satz steht ein Einzelwert (Juli 2031, `decide`). Besser den Satz anwenden (`vorAchtz_nein_bleibt … 2028 3 j' m'`), damit die Antwort die Allaussage trägt.
8. **`Fragen/Kinderzuschlag.lean`, `frage_weniger_einkuenfte` und Frage 4 insgesamt**: Die Annahmen des Beispiels (Kind unter 18, Kinderabsetzbetrag gewährt, Einkünfte nach § 2 Abs 3 Z 1 bis 4 erzielt, Alleinerzieherabsetzbetrag im Bescheid 2025) stehen nur teilweise in der Frage ("Alleinerzieherin, Bescheid 2025"). Siehe auch Fund 2.
9. **Beidseitige Absicherung der Grenzen**: Bei den Allaussagen sind die Grenzwerte im Ausgangsmodul abgedeckt (Grenzbetrag und ein Cent darüber, Geburtsmonat). Neu fehlt ein Satz zur oberen Grenze der Einkünfte als Allaussage (z. B. `grenzbetragEingehalten y s = some true ↔ s ≤ g`), nur die Monotonie (`grenze_monoton`) ist bewiesen. Kein Fehler, aber das Gegenstück zu "weniger schadet nie" ("mehr als der Grenzbetrag nie Anspruch") fehlt.

### Klasse 4 (Formulierung)

10. **Nicht als "ausgewiesen" gekennzeichnete Sätze, die nur eine Definition oder Tabelle entfalten** (Prüfpunkt 5 der Aufgabe): `bescheidjahr_anspruchszeitraum`, `bescheidjahr_mono`, `grenzbetrag_streng_steigend`, `betrag_mono`, `betrag_wechselt_im_anspruchszeitraum`, `betrag_ohne_grenzbetrag_gegenbeispiel`, `nachzahlung_hoechstens_zwoelf`, `nachzahlung_mono`, `nachzahlung_ab_zwoelf`, `vorAchtz_nein_ab_geburtsmonat`, `vorAchtz_ja_gdw`, `vorAchtz_offen_nur`, `grenze_monoton`. Gekennzeichnet sind nur `bescheidjahr_sprung_im_juli`, `grenzbetrag_isSome_gdw`, `betrag_isSome_gdw`, `betrag_nur_drei_werte`, `betrag_durch_zehn`, `grenzbetrag_durch_zehn`, `valorisiere_durch_zehn` und `kinderzuschlag_zu_gdw`. Für die genannten Sätze "Ausgewiesen: folgt aus der Definition/Tabelle" ergänzen (die Nachzahlungs-Sätze sind besonders klar nur `min`).
11. **`nachzahlung_ab_zwoelf` Docstring**: "Deckel des Abs 3 Satz 2: höchstens die zwölf Monate des Anspruchszeitraums" schreibt den Deckel dem Gesetz zu. Abs 3 Satz 2 spricht von "bisher unberücksichtigte Monate des Anspruchszeitraumes"; der Zwölf-Monats-Deckel folgt daraus (Anspruchszeitraum Juli bis Juni), steht aber nicht als Zahl im Satz. Besser: "folgt daraus, dass der Anspruchszeitraum zwölf Monate hat".
12. **`betrag_isSome_gdw` Docstring**: "genau von Juli 2025 bis Dezember 2027" gilt für beliebige `m` (auch 0 oder 13). "Für gültige Monate" ergänzen oder Satz auf `1 ≤ m ∧ m ≤ 12` beschränken.
13. **Befund 2 (Gegenbeispiel Jänner 2028)**: "ab Jänner 2028 gibt es für das Bescheidjahr 2026 noch einen Grenzbetrag, aber keinen Betrag mehr" gilt nur bis Juni 2028 (ab Juli 2028 ist das Bescheidjahr 2027, ohne Grenzbetrag). "Von Jänner bis Juni 2028" schreiben.
14. **`betragOffen_vor_nein`**: Die Beobachtung gilt nicht nur für fehlenden Kinderabsetzbetrag, sondern für jeden feststehenden Ausschluss (fehlende Einkünfte nach Z 1 bis 4, fehlende Z 1, Grenzbetrag überschritten, ab dem Monat des 18. Geburtstags), sobald kein Betrag oder Grenzbetrag modelliert ist. Der Befund nennt nur den Kinderabsetzbetrag. Das ist ein Verstoß des Ausgangsmoduls gegen "Feststehend schlägt offen" (AGENTS.md 3.2); die Dokumentation reicht, aber es sollte ein Issue mit Verweis in den Befund (Korrektur wäre ein Paket mit `…W`-Sicht und Neufassung von `kinderzuschlag`).
15. **`Fragen/Kinderzuschlag.lean`, Frage 1**: Die Antwort beginnt mit "Nein, ab März 2028 nicht mehr, und auch später nicht wieder"; die Frage hat zwei Teile ("Bis wann …, und kommt er danach je wieder?"). Das "Nein" beantwortet nur den zweiten Teil. Etwa "Bis Februar 2028 (Altersbedingung), danach nein, und es bleibt nein."
16. **`Fragen/Kinderzuschlag.lean`, Frage 2**: "Das Gesetz sagt nicht, ob ein Lebensjahr am Geburtstag selbst oder erst mit Ablauf des Vortags vollendet ist" ist eine Aussage über das Gesetz, die im Ausgangsmodul nur als Wortlautfrage ("sagt der Text nicht") geführt wird, ohne Rechtsprechungs- oder Lehrbeleg. Als Lesart kennzeichnen ("im Modell als offen behandelt") statt als Gesetzesaussage.
17. **Kopf `KinderzuschlagAllaussagen.lean`**: "Neue Zitate enthält dieses Modul nicht" stimmt, aber `„kaufmännisch auf eine Dezimalstelle“` steht in Anführungszeichen im Befund (wörtlich aus Abs 4 Satz 2, richtig); gegebenenfalls mit Fundstelle `§ 104 Abs 4 Satz 2` versehen, damit `tools/zitate.py` es zuordnen kann.

## Zusammenfassung

Ein Fund der Klasse 1 (Richtung "steigt nie" gegenüber "sinkt nie" bei `betrag_mono`), fünf der Klasse 2 (zwei davon zur Frage "weniger Einkünfte schaden nie"), drei der Klasse 3, sieben der Klasse 4. Die Beweise selbst und die Rundungsaussagen (`valorisiere_nah` mit halboffenem Intervall) stimmen mit Docstring, Befund und Gesetzestext (§ 104 Abs 1 bis 4, wie im Kopf des Ausgangsmoduls zitiert) überein.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | „steigt nie“ zu „sinkt nie“ in Befund, Docstring und Überschrift von `betrag_mono` berichtigt. |
| 2, 8 | `frage_weniger_einkuenfte`: Annahmen genannt (Kind unter 18, Kinderabsetzbetrag, Einkünfte nach Z 1 bis 4, Z 1, Bescheid desselben Jahres), Frage auf den Gesamtbetrag der Einkünfte bezogen. |
| 3 | Befund nennt „sonst unverändert“ und dass nur der Gesamtbetrag der Einkünfte bewiesen ist. |
| 4 | `bescheidjahr_anspruchszeitraum` jetzt für jeden Monat (7 bis 12 und 1 bis 6); Befund nennt „Sprung um eins im Juli“ statt „nur im Juli“. |
| 5, 13 | Überschrift des Befunds zu Betrag und Grenzbetrag und „von Jänner bis Juni 2028“ berichtigt. |
| 6, 7, 15 | Frage 1 auf „kommt er wieder“ verengt, Altersbedingung statt Anspruch, neuer Satz `frage_achtzehn_geburtstag_spaeter` wendet `vorAchtz_nein_bleibt` für jeden späteren Monat an. |
| 9 | Neuer Satz `grenzbetragEingehalten_gdw` mit Beispiel. |
| 10, 11, 12 | „ausgewiesen“ in den Docstrings ergänzt; Zwölf-Monats-Deckel mit Begründung; `betrag_isSome_gdw` nennt jede Monatszahl. |
| 14 | Befund nennt jeden feststehenden Ausschluss; Definition bleibt unverändert, Punkt steht in PR.md. |
| 16 | Frage 2: Lesart des Modells gekennzeichnet. |
| 17 | Fundstelle der Rundung (§ 104 Abs 4 Satz 2, Wortlaut im Kopf von `EStG.Kinderzuschlag`) genannt. |
