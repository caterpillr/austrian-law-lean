# Review: Tiroler Landesrechnungshofgesetz (§§ 1, 3, 7, 9) und NÖ Volksanwaltschaft, Zuständigkeit (§§ 2, 3)

2. Jänner 2027. Zweite, unabhängige Gegenprüfung nach `.agents/skills/semantische-pruefung`. Keine Rechtsauskunft.

## Geprüft

`TirLRHG/Zustaendigkeit.lean`, `TirLRHG/Berichte.lean`, `TirLRHG/Direktor.lean`, `NOeVAZ/Beschwerde.lean`, `Fragen/RechnungshofAnwalt.lean`
gegen die RIS-Texte (`LTI40049091`, `LTI40035097`, `LTI40035099`, `LTI40041655`, `LTI40049092`, `LTI40035105`, `LNO40000133`,
`LNO40000134`, `LNO40000135`, `LNO40078481`) und gegen Art 67 und 68 der Tiroler Landesordnung 1989 (`LTI40034480`, `LTI40034481`).
Die Schwellen und die Liste des § 3 Abs 3 stimmen mit der Landesordnung überein. Eine neuere Kundmachung (seit 2. November 2026) zu beiden
Gesetzen wurde nicht gefunden. Wiederholte Rechtsprechungsabfrage („Landes-Kontrollamt“, VwGH, nur Rechtssätze): 0 Treffer.
Das Änderungsgesetz LGBl. Nr. 25/2023 selbst wurde nicht gelesen; die Aussage „keine Übergangsregel“ zu § 9 gilt nur für den konsolidierten Text.
Es wurde nichts gebaut; die Gegenbeispiele sind aus den Definitionen abgelesen.

## Funde

### Klasse 2

1. **`TirLRHG.unternehmenPruefbar` / `unternehmenPruefbarAm`, Satz `tirLRH_ohne_land_nicht_pruefbar`: „nein“ für Unternehmen weiterer Stufen.**
   § 1 Abs 1 lit e: „die Prüfungszuständigkeit erstreckt sich auch auf die Unternehmen jeder weiteren Stufe, bei denen diese Voraussetzungen vorliegen“.
   Gegenbeispiel: Das Land hält 100 % an A, A hält 100 % an B. Für B liefert `unternehmenPruefbarAm ⟨2025,1,1⟩ [(.andererRechtstraeger true, 100)] 100 false`
   das Ergebnis `.nein`, weil `landOderKleinBeteiligt` eine unmittelbare Beteiligung verlangt. Nach dem Wortlaut ist B erfasst.
   Der Kopf sagt „nur die erste Stufe ist gerechnet“, das Ergebnis ist aber ein festes „nein“, und der Doc-Kommentar des Satzes behauptet,
   ohne Land oder Kleingemeinde gebe es keine Prüfung nach lit e. Vorschlag: Hält kein Land und keine Kleingemeinde unmittelbar, aber prüfbare
   Rechtsträger mindestens die Hälfte, `.offen` (weitere Stufe nicht gerechnet); Satz und Lesart auf die erste Stufe beschränken.

2. **`TirLRHG` Kopf („Unmögliche Eingaben … sind `offen`“) gegen `verlangenWirksam`, `sonderpruefungAm`.**
   `verlangenWirksam` ist `Bool` und gibt für `gesamt = 0` oder mehr Abgeordnete als Mitglieder `false`
   (`tirLRH_drittel_unmoeglich`); `sonderpruefungAm ⟨2025,1,1⟩ 36 true true (.drittel 37)` ist `.nein`, nicht `.offen`.
   Nur die Anteile (`unternehmenPruefbarAm`) werden wie beschrieben abgefangen. Vorschlag: in `sonderpruefungAm` bei unmöglicher Eingabe
   `.offen` zurückgeben (mit Satz) oder den Kopf berichtigen.

### Klasse 3

3. **`TirLRHG.Direktor.vorigeMitgliedschaftFrist`: Wer nie Regierungsmitglied war, ist nicht darstellbar.**
   § 9 Abs 2 lit d: „weder Mitglied … ist oder in den letzten fünf Jahren war“. `ende = none` bedeutet „derzeit Mitglied“ und ergibt `.nein`.
   Wer für „keine frühere Mitgliedschaft“ naheliegend `none` einsetzt, erhält „Hindernis“. Vorschlag: eigener Typ mit `nie`, `derzeit`,
   `beendet (ende)`; `nie` ergibt `.ja`. Dabei den Doc-Kommentar neu fassen: Der Satz zur Bedeutung von `ja` ist unverständlich.

### Klasse 4

4. **`Berichte.rechtzeitigBis`, `NOeVAZ.antwortRechtzeitig`: eigenes Sieben-Tage-Fenster.** `AGENTS.md` verlangt Fristenden über
   `Grundlagen/Fristende.lean` und nie `Tag + n` mit eigenem Vergleich, samt einem Grenzfall auf einem Feiertag. Das Fenster ist offengelegt und
   führt nicht zu einem falschen „nein“, lässt aber klare Fälle offen: 26. April 2024 ist ein Freitag, der 27. April ist `.offen`.
   In `Fragen.frage_tirLRH_bericht_jahresende` heißt ein Eingang am 1. Jänner 2026 eine „Frage der Verschiebung“, obwohl der 31. Dezember 2025
   ein Mittwoch ist. Vorschlag: Ende mit den Bausteinen rechnen; mindestens diesen Satz streichen.
5. **`NOeVAZ` Kopf, Lesart zu den acht Wochen:** „bis sieben Tage danach `offen`, später `nein`“ verschweigt, dass `antwortRechtzeitig` für
   Fristenden vom 22. März 2020 bis 30. Juni 2021 nie `nein` sagt. Vorschlag: im Kopf ergänzen.
6. **`TirLRHG` Kopf, „Nicht modelliert im Text … § 8 bis § 12“:** § 9 Abs 2 lit d und Abs 7 lit d stehen in `Direktor.lean`. Vorschlag:
   „§ 8, §§ 10 bis 12; § 9 siehe `Direktor.lean`“.

## Ohne Befund

Schwellen 9 999 / 10 000 und 50 / 49 %, Drittel und Viertel, „höchstens zweimal“, 15. November, die Fristen des § 7 in Monaten,
15. April, Ende mit dem Monat des 65. Geburtstags (auch Geburt am Monatsersten), Beschwerde nach § 2 Abs 1, 1. März 2024 plus 56 Tage,
Vergleich der Vorfassungen von Tirol § 1 lit c bis e und NÖ § 2 Abs 1 bis 3. Die Antworten der sechs Fragen entsprechen dem Wortlaut.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Unternehmen weiterer Stufen | `unternehmenPruefbarAm` antwortet `offen`, wenn nur prüfbare Träger mindestens die Hälfte halten; Doc-Kommentare auf die erste Stufe beschränkt; Satz `tirLRH_weitere_stufe_offen`. |
| 2 Unmögliche Zahlen | `sonderpruefungAm` antwortet `offen`. |
| 3 Nie Mitglied | Neuer Typ `Mitgliedschaft` mit `nie`, `derzeit`, `beendet`. |
| 4 Sieben-Tage-Fenster | Belassen: Das Modell sagt dort nur `offen`, nie `nein`, weil der Text keine Verschiebung regelt. Der Satz zum 1. Jänner 2026 in der Frage ist gestrichen. |
| 5 COVID-Fenster | Im Kopf ergänzt. |
| 6 Veralteter Kopf | Berichtigt; Bekanntgabe nach § 8 Abs 1 genannt. |
| Prüfblatt | Nicht vorhandene Satznamen und die Zeile zu § 8 berichtigt. |
| Docstring `tirLRH_weitere_stufe_offen` | Berichtigt; er beschrieb einen anderen Satz (Nachtrag der Schlussdurchsicht). |
