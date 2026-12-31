# Review vor dem PR: K-OG, Leitungsfunktionen, KABEG und Wechsel ohne neues Verfahren (31. 12. 2026)

Umfang: `AustrianLawLean/KtnOG/Leitungsfunktionen.lean`, `AustrianLawLean/Fragen/LeitungsfunktionenKaernten.lean`, Änderung in
`AustrianLawLean/KtnOG/Objektivierung.lean`; dazu die Erledigung des ersten Reviews.

Methode: (1) Eigene Antworten und Grenztage nur aus Gesetzestext, Fragen und Signaturen. (2) Vergleich mit dem Modell, Satz für Satz.
(3) Erledigung des ersten Reviews nachgelesen. (4) §§ 2a, 19, 22, 24, 38, 38a, 39 in der zwischengespeicherten Gesamtfassung gelesen.
Keine RIS-Abfrage, kein Build.

## Ergebnis

Kein Fund der Klasse 1 oder 2. Antworten und Grenztage stimmen mit dem Modell überein; wo der Text nichts entscheidet (Wochenende vor dem
Ablauf, Monatsende, Tag vor dem siebten Jahrestag), sagt es `offen`.

## Funde

1. **Klasse 3, KABEG fehlt bei der Lehre** (`frage_ktn_lehre`, `lehrlingOhneVerfahren`): Die Frage fragt nach „einer Stelle“, die Antwort nennt
   die sechs Monate des § 6 Abs 1b. Für Planstellen der KABEG gilt § 21 Abs 2 (ein Jahr ab Abschluss der Ausbildung, auch nach einer Lehre
   beim Land); § 22 Abs 1 wendet den 2. Abschnitt nur an, soweit § 21 nichts anderes bestimmt. Wer sich acht Monate danach bei der KABEG
   bewirbt, braucht nach dem Gesetz kein Verfahren; die Antwort lässt das Gegenteil erwarten. Vorschlag: Frage und Docstring auf Stellen des
   Landes außerhalb der KABEG einschränken und auf `absolventOhneVerfahren` verweisen.
2. **Klasse 3, „nein“ reicht weiter als der Absatz** (`facharztStelleOhneAusschreibung`, `facharztAusschreibungUnterbleibt`,
   `mangelberufOhneVerfahren`): `nein` bzw. `some false` besagt nur, dass § 23 Abs 5, 6 bzw. 4 nicht greift. § 23 Abs 3 wendet § 4 Abs 3 bis 5
   und 6 lit a, e, f, h, i sinngemäß an; danach kann eine Ausschreibung auch ohne die Ausbildung nach Abs 5 unterbleiben oder ohne
   verordneten Mangel zu unterbleiben haben, und § 21 Abs 2 befreit ohne Mangelberuf vom Verfahren. Vorschlag: Das in den drei Docstrings
   sagen („nur nach diesem Absatz“).
3. **Klasse 4, Fundstelle des Übergangsrechts** (Modulkopf, „Übergang (§ 39)“): Die Regel für die am 1. 1. 2026 anhängigen Verfahren steht in
   Art X Abs 5 LGBl Nr 65/2025. Art VIII ist die Novelle des K-OG, auf die sie sich bezieht. Vorschlag: „(Art X Abs 5 LGBl Nr 65/2025)“.
4. **Klasse 4, Docstring enger und zugleich weiter als der Satz** (`wechsel_nur_sekretariat_und_klubs`): Der Docstring spricht von
   Ferialpraktikanten und „nie“. Der Satz gilt für jede Aufnahme außer lit b und c, aber nur bei nicht ausgenommener Zielstelle (sonst
   `offen`) und ab 2022. Vorschlag: „Außer nach lit b oder c gibt es die Befreiung beim Wechsel auf eine nicht ausgenommene Planstelle nicht.“
5. **Klasse 4, Rechtsprechungssatz** (`amtsantritt_erfahrung_zaehlt_nicht`): Der Rechtssatz betrifft die Erfahrung aus der zwischenzeitigen
   Ausübung der Funktion, nicht „aus dem Amtsantritt“. Der Satz entfaltet außerdem nur die Definition; der Docstring sagt das nicht.
   Vorschlag: Docstring berichtigen und die Entfaltung ausweisen.
6. **Klasse 4, Prüfung fehlt in der Antwort** (`frage_ktn_lehre`): „Lehre abgeschlossen“ statt der im Gesetz verlangten bestandenen
   Lehrabschlussprüfung. Vorschlag: „Sie haben nach Ihrer Lehre beim Land Kärnten die Lehrabschlussprüfung bestanden“.

Hinweis ohne Klasse: Das Paket bringt Fristen für den Alltag (Bewerbung nach Lehre oder Ausbildung, Mitteilung vor Ablauf). Nach
`AGENTS.md` 3c gehört dazu eine Zeile für die Fristenseite oder im Paketbericht der Grund, warum nicht.

## Erledigung des ersten Reviews

Nachgelesen in Modul, Fragen und Stand: Die Funde 1 bis 14 sind wie beschrieben behoben. Die Hemmung wird für vor 2024 abgelaufene Fristen
nicht mehr gerechnet, der Referent Landeshauptmann und der Beginn der Weiterverwendungszeit sind Eingaben, und die Antwort zur Mitteilung am
15. März passt zu den Sätzen.

Keine Rechtsauskunft.

## Erledigung dieses Reviews

| Fund | Erledigung |
|---|---|
| 1 | Frage und Docstring auf Stellen des Landes außerhalb der KABEG eingeschränkt, Verweis auf `absolventOhneVerfahren`. |
| 2 | Die drei Docstrings sagen, dass das Ergebnis nur den jeweiligen Absatz betrifft. |
| 3 | Fundstelle auf Art X Abs 5 LGBl Nr 65/2025 berichtigt (Gesamtfassung, `LKT40020668`). |
| 4 | Docstring an den Satz angeglichen. |
| 5 | Docstring berichtigt, Entfaltung ausgewiesen. |
| 6 | Frage nennt die bestandene Lehrabschlussprüfung. |
| Hinweis | Die Zeilen für die Fristenseite kommen mit dem Paket in die Übersicht. |
