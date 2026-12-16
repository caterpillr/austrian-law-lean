Gemini nicht verfügbar; Review durch Claude-Subagent.

# Review: AStG Fristen für alle Eingaben (Allaussagen) und Fragen

Geprüft (nur Quelltext, kein RIS, kein `lake`): `AustrianLawLean/AStG/VerfahrenAllaussagen.lean`,
`AustrianLawLean/Fragen/StreitbeilegungFristen.lean` gegen `AustrianLawLean/AStG/Verfahren.lean` (Wortlaut im Kopf dort).
Nach `.agents/skills/semantische-pruefung/SKILL.md`, Achsen 1 und 2.

## Ergebnis in Kürze

Keine Fund der Klasse 1. Alle Schranken (1096/1097, 89 bis 92, 1184, 1188, 365/366, 69) stimmen mit der Rechnung überein, die
Richtung jeder Ungleichung stimmt, die Fragen antworten richtig. Zwei Funde der Klasse 2 (Prosa über den Sätzen), vier der Klasse 4.

## Nachgerechnet (ohne Fund)

* Beginn: Ablauf 1095 oder 1096 Tage (`Datum.jahre_laenge`, k = 3), Folgetag, also 1096 oder 1097 (`loeschzeitraum_beginn_tage`).
* Länge: Ende liegt 88 bis 91 Tage nach dem Beginn (`monate_laenge` 89 bis 92 ab Ablauf, Beginn = Ablauf + 1), also 89 bis 92 Tage
  mit beiden Enden (`loeschzeitraum_laenge`). Die vier Beispiele in `loeschzeitraum_schranken_erreicht` stimmen (1. 1. 2025, 1. 3. 2025, 31. 1. 2027, 1. 7. 2027).
* `loeschlage_sicher`: Beginn >= m+1096 gibt "nicht fällig" bis 1095; Beginn <= m+1097 und Ende >= m+1096+88 = m+1184 gibt
  "im Zeitraum" für 1097 bis 1184; Ende <= m+1097+91 = m+1188 gibt "überfällig" ab 1189. Beide Seiten jeder Schranke sind richtig gewählt.
  Beispiel 2098: 1095 + 89 = 1184 (2100 ist kein Schaltjahr), Tag 1185 überfällig: stimmt.
* 365/366: Zwölf Monate haben mindestens 365 Tage (`monateUntergrenze`), höchstens 366 (`monateObergrenzeScharf 12`). Beispiele
  15. 3. 2026 (365) und 15. 3. 2027 (366, Schalttag 2028) stimmen. Frage 1: 20. 5. 2027 bis 19. 5. 2028 sind 365 Tage (Schalttag 2028 liegt dazwischen), 22. 5. 2028 sind 368: stimmt.
* 69 = 90 - 21; Beispiel 4. 1. 2027 (Montag) gibt 25. 1. und 4. 4. 2027: stimmt.
* Dopplung mit `Verfahren.lean`: keine. `nicht_ablehnbar_binnen_365_tagen` ist nicht `einreichfrist_ein_jahr_nie_abgelehnt` (Tage statt
  `plusJahre`, gilt auch für Fristen unter zwölf Monaten); `loeschlage_gdw` und `ablehnbar_gdw` stehen dort nicht.
* Alle Bezeichner in Backticks im Kopf von `VerfahrenAllaussagen.lean` bis auf den unten genannten existieren (`Datum.jahre_laenge`,
  `monate_laenge`, `monate_obergrenze_scharf`, `plusMonate_mono`, `toTag_folgetag` gefunden in `Grundlagen/Datum*.lean`).

## Funde

### Klasse 2 (Prosa über dem Satz)

1. **Nicht vorhandener Satz im Befund.** Kopf von `VerfahrenAllaussagen.lean`, Befund "Einreichfrist in Tagen", nennt
   `ablehnbar_spaeter_bleibt` ("Ein späterer Eingang macht die Ablehnbarkeit nie rückgängig"). Diese Deklaration gibt es nirgends im Repository
   (Grep über `AustrianLawLean/`); der Bau würde den Namen nicht auflösen. Die Aussage folgt aus `ablehnbar_gdw` (Eingang nur nach hinten),
   ist aber nicht bewiesen. Behebung: Satz ergänzen (zwei Zeilen aus `ablehnbar_gdw`) oder den Halbsatz streichen.
2. **Band von `loeschlage_sicher` zu eng belegt.** Befund und Docstring sagen, bei 1096 und 1185 bis 1188 Tagen "hängt die Lage vom Datum ab
   (`loeschlage_band_beispiele`)". Die Beispiele zeigen beide Ausgänge nur bei 1096. Bei 1185 steht nur "überfällig" (2098), bei 1188 nur "im Zeitraum"
   (1. 3. 2025); 1186 und 1187 kommen gar nicht vor. Der Satz beweist nur, wo es sicher ist, nicht dass es dazwischen unsicher ist. Behebung:
   Beispiele für die jeweils andere Seite von 1185 und 1188 sowie für 1186 und 1187 ergänzen (z. B. 31. 1. 2025: Ende nach 1185 Tagen; 1. 3. 2025: 1188 im Zeitraum, 2098: 1188 überfällig),
   oder den Befund auf "kann vom Datum abhängen (belegt bei 1096, 1185, 1188 je einseitig)" abschwächen.

### Klasse 4 (kleinere Unschärfen)

3. **`verstaendigung_vor_ergebnisfrist` ist nicht als ausgewiesen gekennzeichnet.** Der Satz ist Folgerung aus `Verfahren.verstaendigung_gdw`, `Verfahren.mitteilung_rechtzeitig_gdw`
   und `Datum.toTag_plusTage` (Entfaltung plus Subtraktion 90 - 21); die Docstrings der anderen Entfaltungssätze (`loeschlage_gdw`, `ablehnbar_gdw`)
   tragen den Vermerk. Zudem gilt der 69-Tage-Teil unabhängig von der Hypothese; das Befund-Wort "Abstand" ist deshalb ein reiner Rechenbefund.
4. **Frage 3 (`frage_ablehnung_und_ergebnis`) beantwortet die zweite Hälfte nicht klar.** "Kann sie mir zugleich noch bis zum Ende der 90 Tage
   mitteilen, wie das Verfahren ausgeht?" Die Antwort beginnt mit "Ja" für die Rechtzeitigkeit der Verständigung, die zweite Hälfte steht nur als
   Annahme (gleicher Beginn, 69 Tage). Gefragt wäre zudem, was nach einer Ablehnung noch ein "Ergebnis des Verfahrens" (§ 14) ist; das beantwortet
   das Modell nicht. Vorschlag: Frage auf die Verständigung kürzen oder die zweite Hälfte mit "nur unter der Annahme ..." beantworten.
5. **Wortlaut-Unschärfen.** (a) Befund: "die Schranke 1184 wird im Beispiel mit Beginn 2098 erreicht" meint die Mitteilung am 31. 1. 2098 (der Beginn liegt 2101).
   (b) Docstring `ablehnbar_zwoelf_monate_nach_366`: "nach 367 Tagen immer ablehnbar" meint "ab dem 367. Tag" (der Satz hat `366 <` Tage), Name und Docstring sind uneinheitlich.
   (c) Kopf: "eine spätere Eingabe die Lage nie verbessert" gilt für die Rangfolge nicht fällig / im Zeitraum / überfällig (`loeschlage_rang_mono`), "verbessert" ist dort wertend.
6. **Doppelte Beweise.** Die drei `example` am Ende von `VerfahrenAllaussagen.lean` (365 Tage, 15. 3. 2027, 4. 1. 2027) sind dieselben Aussagen mit demselben Beweis wie die Fragen in
   `StreitbeilegungFristen.lean`; unschädlich, aber Pflegeaufwand bei einer Änderung.

## Fragen (Punkt 3 des Auftrags)

* Frage 1: Antwort "Nein" stimmt im Modell, Annahmen (Rechnung des Modells, Zugangsvorbehalt nach § 6 Abs 6 letzter Satz, Schalttag am 366. Tag) sind genannt.
* Frage 2: Daten stimmen (15. 3. 2030; 16. 3. bis 15. 6. 2030; ab 16. 6. überfällig; allgemein nach 1188 Tagen). Annahmen genannt (Rechnung des Modells, früheres Löschen offen).
* Frage 3: siehe Fund 4; Wochentage (Montag 4. und 25. 1. 2027) und "am 26. verspätet" (`= .nein`) stimmen.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Verweis auf `ablehnbar_spaeter_bleibt` im Befund gestrichen (Satz entfiel, folgt aus `ablehnbar_gdw`). |
| 2 | Befund und Docstring abgeschwächt: „kann abhängen“; belegt ist beidseitig nur 1096, bei 1185 und 1188 je ein Ausgang. |
| 3 | `verstaendigung_vor_ergebnisfrist` als ausgewiesen gekennzeichnet, 69-Tage-Teil ohne Voraussetzung vermerkt. |
| 4 | Frage 3 auf die Verständigung gekürzt, die 90 Tage nur noch als Annahme. |
| 5 | „ab dem 367. Tag“, Mitteilung am 31. Jänner 2098, „Lage geht nie zurück“ statt „verbessert“. |
| 6 | Doppelte Beweise bewusst belassen (Beispiele im Modul, Fragen für Laien). |
