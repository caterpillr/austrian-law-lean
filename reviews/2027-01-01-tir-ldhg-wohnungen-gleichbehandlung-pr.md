# Review: Tiroler Lehrer-Diensthoheitsgesetz 2014 (Stellvertretung, Gleichbehandlung, Sicherheit, Naturalwohnungen, Daten)

Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`, 1. 1. 2027. Zuerst wurden der Gesetzestext
(Gesetzesnummer 20000562, Tirol, Fassung 30. 12. 2026) und die Fragen ohne Antworten gelesen, dann Module, Antworten und Prüfblatt.
Module nicht geändert, kein `lake build`; die Ergebnisse unten sind am Code gelesen, nicht ausgeführt. Frühere Fassungen nur
stichprobenweise gegengelesen (§§ 3, 20, 21, 22, 23). Keine Rechtsauskunft. Pfade ohne Vorsatz liegen unter `AustrianLawLean/`.

## Klasse 1: falsche Ergebnisse

### 1. Acht-Wochen-Vorfrist um einen Tag zu großzügig
`TirLDHG/Stellvertretung.lean`, `ersuchenRechtzeitig` (§ 6 Abs 3, § 10 Abs 3, § 21 Abs 3: „spätestens acht Wochen vor dem Ablauf der
Funktionsdauer“). `ablauf` ist der erste Tag nach der Funktionsdauer, gerechnet wird `ablauf − 56`. Endet die Funktionsdauer mit
31. 12. 2023, liefert die Funktion für ein Ersuchen am 6. 11. 2023 sicher `ja`. Vom 6. 11. bis zum Ablauf am 31. 12. um 24 Uhr
bleiben aber keine vollen acht Wochen, sobald das Ersuchen nach 0 Uhr zugeht; acht Wochen vor dem Ende des 31. 12. (Sonntag) ist
Sonntag, der 5. 11. Der 6. 11. ist damit höchstens `offen`, richtig `nein`. Das Beispiel und das Prüfblatt (Abschnitt 4) halten den
6. 11. fest, das zweite Beispiel verschiebt sich ebenso.
**Vorschlag:** vom letzten Tag der Funktionsdauer zurückrechnen (`ablauf.toTag - 57`), Beispiele anpassen (5. 11. 2023 ist ein Sonntag:
3. 11. `ja`, 5. 11. `offen`, 6. 11. `nein`). Wer die Zählung ab dem ersten Tag danach halten will, gibt den 6. 11. als `offen` aus.

## Klasse 2: Widerspruch zum Text

### 2. Gemeinsame Vertrauensperson an landwirtschaftlichen Schulen sicher „nein“
`TirLDHG/Sicherheit.lean`, `gemeinsamePerson`. § 30 regelt nur allgemein bildende Pflichtschulen und Berufsschulen. Für land- und
forstwirtschaftliche Schulen verweist § 31 auf die „nach den dienstrechtlichen Vorschriften des Bundes erforderlichen“
Sicherheitsvertrauenspersonen; über eine gemeinsame Person sagt das Tiroler Gesetz nichts. Die Funktion gibt für
`[.landwirtschaftlich, .landwirtschaftlich]` `.nein`, ein Beispiel hält das fest (Schweigen ist nicht „nein“).
**Vorschlag:** bestehen alle Schulen aus `.landwirtschaftlich`, `.offen`; Docstring und Beispiel anpassen. Mischungen mit Pflicht- oder
Berufsschulen bleiben `nein`.

## Klasse 3: überzogene Aussagen, fehlende Voraussetzungen

### 3. Frage zur Verhinderung gilt nicht für jede Tiroler Schule
`Fragen/TirLehrerDienst.lean`, `frage_tir_svp_verhindert`. Gefragt wird nach „einer Tiroler Schule“, geantwortet „Nein“ nach § 30 Abs 3
lit e. An einer land- oder forstwirtschaftlichen Berufs- oder Fachschule gilt § 30 nicht (§ 31, Bundesdienstrecht). Auch `endetSvp` und
`sicherheitsperson_endet_verhinderung` nennen die Beschränkung nicht.
**Vorschlag:** „an einer Tiroler Mittelschule“; im Docstring von `endetSvp` „nach § 30 (Pflicht- und Berufsschulen)“.

## Klasse 4: Unschärfen

4. `TirLDHG/Naturalwohnungen.lean` (Lesart Beginn der Räumungsfrist) und `TirLDHG/Stellvertretung.lean` (Lesart Fristende): Die Prosa sagt,
   an einem freien Tag sei offen, ob verschoben wird, „dazwischen `offen`“. `endeAvgOderArt5` verschiebt Samstag und Sonntag nach beiden
   Regeln: Der 3. 8. 2026 ist sicher `ja`; offen bleibt nur, wo die beiden Regeln auseinandergehen (24. 12., Karfreitag). Das Ergebnis ist
   mit Art 5 EuFrÜb vertretbar, die Beschreibung nicht. **Vorschlag:** „Verschoben wird nach § 33 Abs 2 AVG oder Art 5 EuFrÜb; `offen` nur,
   wo beide verschieden rechnen.“ Im Kopf der Naturalwohnungen dazu sagen, warum trotz „materiellrechtlich“ verschoben wird.
5. `TirLDHG/Naturalwohnungen.lean`, `raeumungsfristZulaessig`: „bis höchstens ein Jahr verlängert“ kann die Gesamtfrist oder die
   Verlängerung meinen (dann bis 15 Monate). Die Gesamtfrist liegt wegen „bis auf einen Monat verkürzt“ näher; die Lesart nennt die
   Gegenlesart aber nicht, und 13 bis 15 Monate sind sicher `nein`. **Vorschlag:** Gegenlesart im Kopf nennen oder 13 bis 15 `offen`.
   Die Antwort zu 18 Monaten bleibt in beiden Lesarten richtig.
6. `Fragen/TirLehrerDienst.lean`, `frage_tir_wohnung_raeumen`: „Dienstwohnung“; § 33 regelt die Naturalwohnung. **Vorschlag:** „Naturalwohnung“.
7. Sätze, die nur eine Definition entfalten, stehen ohne Kennzeichnung als Schlüsselsatz in Modultabelle oder Befund:
   `privatwirtschaft_laenger` (nur die Konstanten 10 und 30, Befund „Dieselben Daten …“), `cluster_endet`, `antrag_geht_vor`,
   `sicherheitsperson_endet_verhinderung`. **Vorschlag:** im Docstring „ausgewiesen“ und, wo möglich, `enthaltung_wie_nein`-artige Sätze
   mit Gehalt in die Modultabelle nehmen. `cluster_endet` sagt zudem nichts über den Unterschied Abs 6/Abs 7, den der Befund beschreibt, und
   `stellvertreterEndetClusterbedingt` setzt die Voraussetzung „im Abs 1 genannte Schule“ nur im Docstring voraus.
8. `TirLDHG/Gleichbehandlung.lean`, `schlichtungBeginnt`, `schlichtungBeendet`: Die Voraussetzung „mit dem eine Schlichtung begehrt wird“
   (§ 22 Abs 2) ist in `angebracht` nicht beschrieben; `schlichtungBeendet false false = false` entscheidet auch den im Text nicht geregelten
   Fall der Zurückziehung. **Vorschlag:** beides im Docstring sagen.
9. `TirLDHG/Stellvertretung.lean`: „Nicht modelliert“ nennt „§ 4“, den der Gesamttext nicht enthält. Dass „an denen kein ständiger
   Stellvertreter bestellt ist“ auch für Volksschulen und sonstige Pflichtschulen gelesen wird (nicht nur für Berufsschulen), steht nicht
   unter den Lesarten.

## Ohne Befund

Eigene Antworten zu den Fragen 1 bis 4, 6, 8 und 10 stimmen mit den Antworten überein; Frage 9 („offen“) ist wegen § 36 Abs 5 und 7
richtig. § 3 (Abs 1 bis 4, 6, 7), § 5, § 20 Abs 6, 9 bis 11 (Quorum, Enthaltung, Stichentscheid, Umlauf), § 21 Abs 5 (Stichtage 1. 6. und
12. 11. 2026 gegen die alten Fassungen), § 23, § 28, § 29, § 30 Abs 3, § 33 Abs 3 bis 8 und § 36 Abs 4 und 5 sind sonst klauselweise
passend. Von den Einträgen „ohne Wirkung“ im Prüfblatt wurden §§ 18/19, 24 bis 26 und 35 nachgelesen: kein gerechnetes Ergebnis hängt
daran.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 (Vorfrist acht Wochen) | Bis zum 57. Tag davor `ja`, nach dem 56. `nein`, dazwischen `offen`; Beispiel und Lesart angepasst. |
| 2 (landwirtschaftliche Schulen) | Nur landwirtschaftliche Schulen: `offen`. |
| 3 (Frage Sicherheitsvertrauensperson) | Frage nennt eine Mittelschule; der Docstring des Satzes nennt § 30. |
| 4 (Prosa zum freien Tag) | Beide Lesarten im Kopf berichtigt; Verschiebung der Räumungsfrist als Lesart genannt. |
| 5 (Verlängerung bis höchstens ein Jahr) | Gegenlesart genannt; 13 bis 15 Monate bei Glaubhaftmachung `offen`. |
| 6 | „Naturalwohnung“. |
| 7 | Als ausgewiesen gekennzeichnet und aus der Modultabelle genommen. |
| 8 | In den Docstrings von `schlichtungBeginnt` und `schlichtungBeendet` gesagt. |
| 9 | Verweis auf § 4 gestrichen; Lesart „ständiger Stellvertreter“ genannt. |
