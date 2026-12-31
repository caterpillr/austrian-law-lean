# Gegenprüfung vor dem PR: WrLDHG, BgldLDHG, Fragen/LehrerDiensthoheit (30. 12. 2026)

**Blindrechnung:** Frage 1 Nein, Frage 3 Ja: gleich. Frage 2 Nein, aber mit anderem Fristende (31. 8. 2019 statt 31. 8. 2024, Befund 1).
Frage 4 Nein: gleich (nach dem Wortlaut schon ab 16. 5. 2029, das Modell erst ab 23. 5.).
Fallrecht wiederholt: VwGH „Diensthoheitsgesetz 1995“ und „Disziplinarkommission“, 0 Treffer. Zitate maschinell gegen den Gesamttext verglichen.

## Befunde

**1. Klasse 1: Die Nominierungsfrist liegt fünf Jahre zu spät.**
`WrLDHG.nominierungRechtzeitig`, `funktionsperiodeEnde`, `frage_wien_nominierung_zu_spaet`, Kopf („Lesart Schuljahr“, „Befunde“).
§ 14 Abs 1: „für die Dauer von fünf Schuljahren (Funktionsperiode) jeweils vor Ablauf des fünften Schuljahres … zu nominieren und gelten mit dem
Einlangen der Nominierung auf die Dauer der Funktionsperiode als bestellt.“ Nominiert wird vor dem Ende der laufenden Periode für die nächste,
nicht bis zum Ende der Periode, für die man nominiert ist (gleich gebaut: §§ 6 und 12 Abs 5 „jeweils vor dem Ablauf … zu bestellen“).
Eingabe: `nominierungRechtzeitig 2019 ⟨2021, 6, 1⟩` ergibt `ja`. Richtig: Für die Periode ab 1. 9. 2019 (§ 18a Abs 1) war bis Ablauf des
31. 8. 2019 zu nominieren; 2021 ist zu spät, § 14 Abs 2 gilt. Die Antwort der Frage nennt den 31. 8. 2024 als Ende der Frist.
Behebung: Fristende ist der 31. 8. des Jahres `s`, in dem die neue Periode beginnt (`⟨s, 8, 31⟩`); Funktion, Beispiele, Frage, Kopf und
Befund nachziehen. `funktionsperiodeEnde` bleibt als Ende der Periode, ist aber nicht das Fristende.

**2. Klasse 2: Sicheres Nein am Wochenende.**
`WrLDHG.nominierungRechtzeitig`. Der 31. 8. 2019 und der 31. 8. 2024 sind Samstage; die Funktion gibt am Sonntag, 1. 9., `nein`. Ob das
Fristende auf den nächsten Werktag rückt, sagt das Gesetz nicht; `BgldLDHG.bindungAnVorschlag` hält dieselbe Frage offen.
Eingabe: nach Befund 1 `nominierungRechtzeitig 2019 ⟨2019, 9, 2⟩`. Behebung: fällt der 31. 8. auf ein Wochenende, bis zum nächsten Werktag `offen`.

**3. Klasse 2: Ein Vorschlag von vor der Wahl bindet.**
`BgldLDHG.bindungAnVorschlag`. § 16 Abs 4: „innerhalb von zwei Monaten nach der Wahl“.
Eingabe: `bindungAnVorschlag ⟨2029, 3, 15⟩ (some ⟨2024, 1, 1⟩) ⟨2029, 6, 1⟩` ergibt `ja`. Behebung: liegt `d` vor `wahl`, `offen`.

**4. Klasse 2: Übergang ohne Ausscheiden.**
`WrLDHG.uebergangBleibtFestgestellt`. § 18a Abs 1 Satz 4 rechnet selbst mit dem „Ausscheiden eines Mitgliedes oder Ersatzmitgliedes“ vor dem
1. 9. 2019; § 8 Abs 2 nennt die Gründe. Eingabe: Disziplinarstrafe rechtskräftig im März 2019, `true true ⟨2019, 5, 1⟩` ergibt `true`.
Behebung: Eingabe „bis zum Tag nicht ausgeschieden“; Tage vor dem 1. 1. 2019 nicht mit `true` beantworten.

**5. Klasse 3: Eingetretener Stellvertreter.**
Kopf WrLDHG („Lesart Verhinderung“): „ob er danach als Vertreter gilt, sagt das Gesetz nicht“. § 17 Abs 4: „tritt er oder sie als Vertreter …
ein“, und dann ist ein neuer Stellvertreter zu nominieren. Er ist also Vertreter, Z 3 gilt für ihn. Behebung: Satz berichtigen.

**6. Klasse 3: Anführungszeichen.**
WrLDHG: „§ 13 Abs 1 Z 2 und 5 sowie § 13 Abs 3 Z 2“ ist nicht wörtlich (Gesetz: „Abs.“); „ist verhindert“ weicht vom Wortlaut ab; eigene
Wörter („nein“, „nicht erfasst“; „nein“ auch in BgldLDHG) stehen in „…“. Behebung: wörtlich zitieren, eigene Wörter in ‚…‘.

**7. Klasse 3: § 20 Abs 3 Wien fehlt.**
Kopf („Nicht modelliert“) und Prüfblatt führen § 20 nur als Verweisung. Abs 3 ist eine Zuständigkeitsregel (Landesregierung für die Verleihung
von Lehrerstellen bei schulfesten Stellen). Behebung: nennen.

**8. Klasse 3: Prüfblatt, Grenztage.**
`einberufungRechtzeitig` bei 7 Tagen ergibt `nein` (nicht `offen`); `bindungAnVorschlag` am 16. 5. 2029 ohne Vorschlag ergibt `offen` (nicht
`nein`). Behebung: Tabelle berichtigen.

**9. Klasse 3: Docstrings.**
Der Docstring zu § 12 Abs 1 Satz 2 steht an `fruehere` statt an `ersteVerletzung`. `beschluss_gleich_vorsitz` hat keinen und entfaltet nur die
Definition. `lfBeschluss`: dass `ja` und `nein` die Senatsgröße ergeben, wird nicht geprüft (`lfBeschluss 0 0 true = .ja`). Behebung: verschieben,
ausweisen, Satz als Annahme formulieren.

## Erledigung

| Befund | Was geschah |
| --- | --- |
| 1, 2 | `nominierungRechtzeitig` rechnet mit dem 31. August des Jahres `s`; am Wochenende bis zum nächsten Werktag `offen`; Frage, Kopf, Befunde, Beispiele nachgezogen |
| 3 | Vorschlag vor der Wahl: `offen` |
| 4 | Eingabe `nichtAusgeschieden`; vor 2019 nicht mehr `true` |
| 5, 6, 7 | Kopf berichtigt, eigene Wörter nicht mehr in Gesetzesanführung, § 20 Abs 3 genannt |
| 8, 9 | Prüfblatt nachgetragen, Satz ausgewiesen; Docstring-Ort und Senatsgröße unverändert (ohne Wirkung auf ein Ergebnis) |
