# Review: Nachträge NÖ Hundehaltung, § 92 GOG-NR, zurückgerechnete Fristen gegenüber Behörden

Stand 23. Dezember 2026. Zuerst Gesetzestexte, Fragen und Signaturen gelesen und eigene Antworten notiert, dann Diff und Modell.
Keine Rechtsauskunft.

## Ergebnis

Kein Fund der Klasse 1 oder 2. Ein Fund der Klasse 3, vier der Klasse 4.

Eigene Antworten und Modell stimmen bei allen Fragen überein: allgemeine Sachkunde für den weiteren Hund nicht neu; nach dem
erneuten Biss drei Monate (Ende 30. November 2026); Haushaltsversicherung genügt bei eigenem Namen, Deckung je Hund und aufrechtem
Bestand; NÖ-Anmeldung am freien rechnerischen Tag offen; Mitunterzeichnen sperrt nicht (§ 92 Abs 1 Satz 3 GOG-NR).

Grenztage der zurückgerechneten Fristen nachgerechnet: Samstag und Sonntag (bestehende Sätze), Karfreitag 26. März 2027,
24. Dezember 2026 und Christi Himmelfahrt 6. Mai 2027 (mit `#eval`): am freien Tag `offen`, am vorangehenden nicht freien Tag `ja`.

## Klasse 3

1. **§ 13 Abs 6 still entschieden** (`NOeHHG/Nachweise.lean`, `versicherungGenuegt`, `ohneVersicherungZ7`). Alte gewöhnliche Hunde
   (vor dem 1. Juni 2023 gehalten, weder § 2 noch § 3) haben keine eigene Eingabe. § 13 Abs 6 gibt für den Nachweis ihrer
   Haftpflichtversicherung Zeit „bis zum 1. Juni 2025“. Ob die Versicherungspflicht selbst schon vorher bestand, sagt die
   Bestimmung nicht ausdrücklich. Gegenbeispiel: alter gewöhnlicher Hund ohne Versicherung am 1. Jänner 2024:
   `ohneVersicherungZ7 ⟨2024, 1, 1⟩ false false …` gibt `some .ja`, `versicherungGenuegt` verlangt die Versicherung.
   Die im Kopf angeführte Entscheidung betrifft nach `FuehrenAllaussagen` die Meldepflicht, nicht diese Frage.
   Vorschlag: Eingabe `altOhneListe` wie bei `stunden`; bis einschließlich 2. Juni 2025 `some .offen` (bei ausreichender
   Versicherung `.ja`), mit Lesart im Kopf, Grenzbeispiel und angepasstem Docstring von `ohneVersicherungZ7`.

## Klasse 4

2. **Satzname, den es nicht gibt** (`NOeHHG/Nachweise.lean`, `## Rechtsprechung`): `strafbarOhneVersicherung`.
   Vorschlag: `ohneVersicherungZ7`.
3. **Befund verschiebt die Grenze um einen Tag** (`NOeVAG/Anzeige.lean`, `## Befunde`): „vom vorangehenden nicht freien Tag bis
   zum rechnerischen Tag offen“. Am vorangehenden nicht freien Tag ist die Antwort `ja` (`anmeldung_am_samstag`, 14. Mai 2027).
   Vorschlag: „nach dem vorangehenden nicht freien Tag bis einschließlich des rechnerischen Tags offen“.
4. **Alte Bestätigung, anderer Hund** (`NOeHHG/Nachweise.lean`, `Nachweislage.alteBestaetigung`, `stunden`). § 13 Abs 8 nennt den
   Hund nicht. Dass die Bestätigung für die erweiterte Sachkunde nur für „diesen Hund“ zählt, ist eine Lesart (gestützt auf § 4
   Abs 6), steht aber nicht unter `**Lesarten:**`. Ein Feld trägt beide Wirkungen: Wer für einen anderen Hund `false` setzt und
   `erworben := false` lässt, bekommt auch drei Stunden allgemeine Sachkunde.
   Vorschlag: Lesart nennen; im Docstring des Felds sagen, dass dann `erworben := true` zu setzen ist.
5. **Bescheid vor, Rechtskraft nach dem 1. Juni 2023** (`pflichten`). Für § 3 Abs 2 wendet das Modell dann die neue Fassung an
   (Beispiel `⟨2023, 5, 3⟩ ⟨2023, 6, 1⟩`); offen gelassen wird nur der Zusatz nach § 13 Abs 10. Die Vorfassung ist nicht gelesen.
   Vorschlag: als Lesart nennen oder bei Bescheid vor dem 1. Juni 2023 `none`.

## Geprüft ohne Fund

* `debatteMitUnterzeichnern`: Anrechnung, klubloser Erstunterzeichner, nur Klublose, vier Unterschriften.
* `rueckwaertsBehoerde` in Heimrecht, K-HG, WWPG, K-PRG und NÖ VAG: Sätze und Docstrings decken sich.
* Sachkundeverordnung §§ 8, 9: Theorie, Praxis, anderer Hund.
* Prüfblatt, als wirkungslos geführt: § 4 Abs 9 (Meldung der Beendigung), § 5 (Anzahl), § 13 Abs 1 bis 3 NÖ Hundehaltegesetz:
  keine Wirkung auf die neuen Funktionen.

## Nicht geprüft

Rechtsprechungsabfragen ließen sich nicht wiederholen (der vorgeschriebene Zugang lässt `ris.py judikatur` nicht zu); das Zitat
aus LVwG-S-1455/001-2026 und die Trefferzahlen sind nicht nachgeprüft.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| Klasse 3: alte Hunde ohne Liste vor Ablauf der Meldefrist (§ 13 Abs 6) | behoben: Eingabe `altOhneListe`; fehlende Versicherung bis 2. 6. 2025 ist `offen`, Lesart im Kopf, Grenzbeispiele |
| Klasse 4: falscher Name in `NOeHHG/Nachweise.lean` | behoben |
| Klasse 4: Wortlaut zur offenen Spanne in `NOeVAG/Anzeige.lean` | behoben |
| Klasse 4: § 13 Abs 8 nur für diesen Hund | als Lesart im Kopf genannt |
| Klasse 4: Bescheid vor, Rechtskraft nach dem 1. 6. 2023 | als Lesart im Kopf genannt |
| Schlussprüfung: `stunden` verlangte für einen alten Hund, der erst später als auffällig festgestellt wurde, drei Stunden allgemeine Sachkunde; § 13 Abs 10 zählt sie nicht auf (Klasse 2) | behoben: `none` (nicht entschieden), Lesart 7 im Kopf, zwei Grenzbeispiele |
