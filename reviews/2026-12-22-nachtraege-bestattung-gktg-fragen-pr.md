# Gegenprüfung: Nachträge Bestattungsgesetze (Stmk, OÖ, Ktn, Bgld), GKTG, vier Fragen

Stand 22. 12. 2026. Geprüft: die geänderten Definitionen, Sätze, Köpfe und Antworten gegen die zwischengespeicherten
Normtexte (`LST40035726`, `LST40000218`, `LOO40024874`, `LBG40020402`, `LKT40017354`, `NOR12018626`, `NOR12018627`,
GKTG §§ 3 bis 6, 14 bis 19, 21, `NOR40178133`, `NOR40054054`, `NOR40256546`). Keine RIS-Abfrage, Lean nicht gebaut.
Vom Landesrecht liegen nur die genannten Paragraphen vor; Übergangs- und Inkrafttretensbestimmungen der Landesgesetze
sind deshalb nicht geprüft. OGH RS0111397 liegt nicht im Zwischenspeicher und ist nicht am Wortlaut geprüft.

Keine verdrehten Ungleichungen (Klasse 1), keine direkten Widersprüche zum Normtext (Klasse 2).

## Bestätigt

* `hoechstfristW`, `rechtzeitigW`, `obergrenzeMitKuehlungW`, `obergrenzeAchtTageW`: letzter sicherer und letzter
  möglicher Tag stimmen mit der Stunden- und der Tageslesart; die Wochentage der Beispiele (19., 27. und
  28. Dezember 2026) stimmen.
* `obsorge`, `haushalt_gdw`: Minderjährige schließen Haushalt und Gemeinde aus; die offenen Fälle sind als
  `nichtGeregelt` bzw. Lesart ausgewiesen.
* § 4 zweiter Halbsatz, § 6 Abs 1 („ist … festzusetzen“), § 17 letzter Halbsatz, § 21: Wiedergabe richtig.
* `frage_mindeststrafe_alttat` (905 und 906 Tage), `frage_strafverfuegung_nach_einem_jahr`, `frage_schmaler_streifen`:
  Aussagen durch die Konjunkte gedeckt.

## Funde

### Klasse 3

1. **`AustrianLawLean/Fragen/Mutterschutz.lean`, `frage_entlassung`: Abweichung vom Wortlaut nicht benannt.**
   Die Antwort sagt, Mitteilung und Nachweis müssten ‚nicht gleichzeitig‘ geschehen, und beruft sich auf
   RS0111397. § 10 Abs 2 Satz 3 MSchG sagt dagegen für die Einwendung innerhalb der Frist, „so hat
   sie gleichzeitig“ den Nachweis zu erbringen. Wer nur die Antwort liest, erfährt nicht, dass der Text anders lautet.
   Vorschlag: nach ‚Nachweis‘ ergänzen ‚nach dem Wortlaut gleichzeitig, nach RS0111397 nicht notwendig gleichzeitig‘;
   die Spannung im Kopf von `MSchG/Mutterschutz` nachtragen (dort steht sie nicht).

### Klasse 4

1. **`Fragen/Mutterschutz.lean`, `frage_entlassung`:** Die Bestätigung des Arztes kann nach § 10 Abs 2 Satz 3 auch
   „die Vermutung der Schwangerschaft“ nachweisen; das fehlt. Die Antwort beginnt zudem nicht mit Ja, Nein oder Offen
   (schon vorher so). Vorschlag: ‚Nein, wenn Sie …‘ voranstellen.
2. **`StmkLBG/Angehoerige.lean`, Kopf:** ‚kein Streit über die Art‘ sind eigene Wörter, stehen aber in „…“.
   Vorschlag: ‚…‘.
3. **`OoeLBG/Fristen.lean` und `BgldLBG/Fristen.lean`, Kopf:** Für das Fristende an einem freien Tag nennen sie nur
   § 903 Satz 3 ABGB. `StmkLBG/Fristen.lean` führt daneben Art 5 EuFrÜb (auch Samstag) als ungeklärte Möglichkeit.
   Endet die Frist an einem Samstag, sagt `.abgb903` am Montag `nein`, `.art5` dagegen `offen`. Vorschlag: denselben
   Satz zu `Regel.art5` in beide Köpfe aufnehmen.
4. **`GKTG/Amtshandlungen.lean`, `einzelgebuehr`:** `.schaetzungZumInventar` gibt auch ohne Inventar 0 zurück; nur
   `gesamt` fängt die unvollständige Eingabe ab. Vorschlag: im Doc-Kommentar sagen, dass die 0 nur neben `.inventar`
   gilt (oder `Option`).
5. **`Fragen/BestattungLaender.lean`, `frage_bgld_ab_totenbeschau`:** Die Ausnahme nach § 19 Abs 2 ist ohne ihre
   Voraussetzungen genannt. Vorschlag: ‚aus gewichtigen Gründen, ohne sanitätspolizeiliche Bedenken, nach Anhörung
   der Amtsärztin oder des Amtsarztes‘.
6. **`Fragen/Lebensmittel.lean`, `frage_mindeststrafe_alttat`:** Der Satz mit ‚wird (VwGH Ro 2022/02/0026), dafür
   mindestens 906 Tage …‘ ist schwer lesbar. Vorschlag: teilen: ‚… verkündet wird. Das setzt voraus, dass mindestens
   906 Tage … nicht eingerechnet werden und …‘.

## Erledigung

| Fund | Was geschah |
|---|---|
| Klasse 3, 1 | Wortlaut ‚gleichzeitig‘ und Abweichung des RS0111397 in der Antwort genannt; Spannung im Kopf von `MSchG/Mutterschutz.lean` eingetragen. |
| Klasse 4, 1 | ‚Vermutung der Schwangerschaft‘ ergänzt; die Antwort beginnt mit „Nein, wenn …“. |
| Klasse 4, 2 | Eigene Wörter in ‚…‘. |
| Klasse 4, 3 | Art 5 EuFrÜb in den Köpfen von `OoeLBG/Fristen.lean` und `BgldLBG/Fristen.lean` genannt. |
| Klasse 4, 4 | Doc-Kommentar des Konstruktors ergänzt. |
| Klasse 4, 5 | Voraussetzungen des § 19 Abs 2 genannt. |
| Klasse 4, 6 | Satz geteilt. |

RS0111397: Wortlaut am 22. 12. 2026 über die RIS-Schnittstelle abgerufen (`JJR_19981223_OGH0002_009OBA00303_98V0000_001`).
