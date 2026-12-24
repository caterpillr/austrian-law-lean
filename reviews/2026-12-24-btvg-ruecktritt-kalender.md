# Review BTVG § 5: Rücktrittsfrist immer mit Kalender (Issue #933)

## Gegenstand

* `AustrianLawLean/BTVG/Ruecktritt.lean`: `pruefen`, `pruefenFoerderung`, `erklaerung`, `letzterTag_le_42`, `nie_nach_sechs_wochen`,
  `nach_dem_ende_verspaetet`, `foerderung_nie_nach_sechs_wochen`, die Grenztagsätze, Modulkopf.
* `AustrianLawLean/BTVG/Uebergang.lean` (`ruecktrittPruefenAm`), `AustrianLawLean/Faelle/Neubauwohnung.lean`
  (`kaeuferin_ruecktritt`), `AustrianLawLean/Fragen/Bautraeger.lean` (`frage_ruecktritt_sechs_wochen`), `CORRECTIONS.md`.

Norm: § 5 BTVG (NOR40097180), § 3 Abs 4 KSchG (NOR40204682), § 902 ABGB (NOR12018626).

**Urteil:** Kein Ergebnis widerspricht dem Normtext in den nachgerechneten Fällen. Offen sind eine nicht benannte Gegenlesart zur
Sechs-Wochen-Grenze und kleine Ungenauigkeiten in Docstrings, Kopf und Korrekturzeile.

## Eigene Antworten vor Sichtung der Änderung

Regel: Tagesfrist ohne den Tag des Ereignisses (§ 902 Abs 1), Wochenfrist bis zum gleichen Wochentag (§ 902 Abs 2). Fällt das Ende
auf Sonntag oder Feiertag, gilt der nächste Werktag (§ 903 ABGB), nach Art 5 des Fristenübereinkommens auch beim Samstag. Die
Absendung genügt (§ 3 Abs 4 KSchG).

* (a) Vertrag Sa 10. 7. 2027, Unterlagen 30 Tage danach: 24. 8. nein. 23. 8. nur, wenn auch das Erlöschen nach sechs Wochen
  (Sa 21. 8.) auf den Montag rückt; vor der Sichtung hätte ich das als offen geführt (Höchstfrist).
* (b) Vertrag Mo 5. 7. 2027, vier Tage Vorlauf, Belehrung Tag 20: Tag 34 ist So 8. 8., letzter Tag Mo 9. 8. (Tag 35).
* (c) Vertrag Fr 12. 3. 2027, Information Tag 0: Tag 14 ist der Karfreitag. Je nach Wertung 26. 3. oder Di 30. 3.

Gesuchte Gegenfälle: Verträge bis 30. 6. 2008 haben andere Fristen (`ruecktrittPruefenAm` gibt `none`, `pruefen` hat keinen
Vertragstag, das steht im Kopf von `BTVG/Uebergang.lean`). Abs 3 zählt ab der Information über die Förderung, nicht ab dem
Vertrag (so modelliert). Die Woche des Abs 1 läuft vor der Vertragserklärung, nicht vor dem Vertragsschluss (so modelliert).

(b) und (c) stimmen mit dem Modell überein, (a) beim 24. 8. ebenfalls. Beim 23. 8. sagt das Modell `rechtzeitig` (Befund 1).

## Befunde

Klasse 1 (verdrehte Richtung, Rundung): keine. Klasse 2 (sachlicher Widerspruch): keine.

### 1. (Klasse 3) Sechs-Wochen-Grenze: Gegenlesart ohne Verschiebung fehlt

`Ruecktritt.lean`, Kopf, „Fristende an einem freien Tag“ (um Zeile 81 bis 84). Das Modell verschiebt auch das Erlöschen nach Tag 42
und antwortet in `frage_ruecktritt_sechs_wochen` und `ohne_info_sechs_wochen` bis Tag 44 mit `rechtzeitig`. Der Kopf nennt die
Anwendung von § 903 Satz 3 auf das Erlöschen eine Folgerung und stützt sich sonst auf Art 5. Die Lesart, dass „erlischt spätestens
sechs Wochen“ eine Höchstfrist ist, die am rechnerischen Tag endet, steht nirgends. Die genannte Gegenlesart betrifft nur § 903
und den Samstag, und kein Satz zeigt den Unterschied an einem Beispiel (AGENTS.md: eine fest verdrahtete Lesart nennt der
Doc-Kommentar, und ein Satz zeigt den Unterschied). Beispiel: Vertrag 10. 7. 2027, Erklärung am 23. 8.: Modell `rechtzeitig`,
unter § 903 nach seinem Wortlaut oder ohne Verschiebung `verspaetet`. Vorschlag: Gegenlesart im Kopf ergänzen und einen Satz mit
`Regel.abgb903` oder `Regel.keine` gegen `Regel.zivilrecht` an diesem Tag führen. Die Wahl von Art 5 selbst beanstande ich nicht:
Der Wortlaut erfasst Fristen, vor deren Ablauf eine Handlung vorzunehmen ist.

### 2. (Klasse 4) Docstring von `nie_nach_sechs_wochen`

Zeile 246: „Eine frühere Information verlängert nie über dieses Ende hinaus.“ Gemeint ist jede, vor allem eine späte oder
fehlende Information; eine frühere verlängert ohnehin nicht. Der Satz gilt für alle `i`.

### 3. (Klasse 4) Kopf, `## Befunde`, falscher Satzverweis

Zeile 94: „Ein Ende am Samstag verlängert auf den Montag (`samstag_als_fristende`)“ steht im Punkt zu den sechs Wochen.
`samstag_als_fristende` zeigt nur das Ende der 14 Tage. Den Samstag an Tag 42 zeigt `ohne_info_sechs_wochen`.

### 4. (Klasse 4) Docstring von `Ergebnis.offen`

Zeile 140: „bei § 5 Abs 3 die Voraussetzungen, sonst nur die Notifikation des Karfreitags“. Auch bei Abs 3 kann `offen` vom
Karfreitag kommen (`foerderung_grenze`, Information 12. 3. 2027, Tag 15).

### 5. (Klasse 4) `CORRECTIONS.md`, neue Zeile

„ist … der Tag 35 rechtzeitig (vorher `offen`) und Tag 36 verspätet“: Auch Tag 36 war vorher `offen`. Die Klammer sollte für beide
Tage gelten.

## Geprüft ohne Befund

* Grenztage von Hand nachgerechnet: 10. 7. (Tage 14, 16, 17, 42, 44, 45), 12. 7. (14, 15, 42, 43), 5. 7. (34, 35, 36),
  12. 3. 2027 (14, 18, 19). Sie passen zu den Sätzen, zum Fall und zur Frage.
* `nie_nach_sechs_wochen`, `nach_dem_ende_verspaetet`, `foerderung_nie_nach_sechs_wochen`: Hypothesen und Aussagen passen zu den
  Namen. Die Allaussagen gelten für jedes Datum, jede Lage der Information und jede Wertung.
* Fall und Frage nennen Datum und Lesart; das angenommene Datum im Fall ist als solches bezeichnet.
* Entfernte Namen (`pruefenKalender`, `verschiebungHoechstens`, `frist_grenze` und `kalender_grenze_*` dieses Moduls,
  `nie_nach_tag_46`): Außerhalb von Reviews stehen sie nur in der neuen und in einer früheren Zeile von `CORRECTIONS.md`
  (Geschichte) und im Aufgabentitel zu #933 in `site/mitarbeit.json`.
* RS0119293: Kopf gibt den Rechtssatz als Beweislastregel wieder und leitet daraus nichts zu den Fristen ab.

## Nicht geprüft

* Nicht gebaut: Kein Lean-Lauf, kein Gate, keine Mutation. Ob die Beweise durchgehen, ist hier nicht bestätigt.
* Rechtsprechung und Materialien nicht neu abgefragt; § 903 ABGB, Art 5 und der Stand zum Karfreitag nur nach Kopf,
  `Grundlagen/Fristende.lean` und eigenem Wissen.
* Die Fassung des § 5 bis 30. 6. 2008 und `ruecktrittRechtzeitigAlt` (nur ein Docstring-Verweis geändert).

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 (Höchstfrist unverschoben als Gegenlesart) | Im Kopf von `BTVG/Ruecktritt.lean` als zweite Gegenlesart genannt; neuer Satz `hoechstfrist_gegenlesart` zeigt den Unterschied. Das Verhalten bleibt wie bisher in der Kalenderfassung. |
| 2 (Docstring `nie_nach_sechs_wochen`) | Neu formuliert: keine Information, auch keine späte oder fehlende, verlängert über das Ende hinaus. |
| 3 (Verweis im Befund) | Verweist auf `ohne_info_sechs_wochen` für Tag 42. |
| 4 (Docstring `Ergebnis.offen`) | Neu formuliert. |
| 5 (`CORRECTIONS.md`) | Tag 35 und 36 waren vorher beide `offen`. |

Der Satz zum Samstag heißt inzwischen `samstag_als_fristende` (der frühere Name war in einem anderen Modul schon vergeben).
