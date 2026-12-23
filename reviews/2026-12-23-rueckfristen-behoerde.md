# Review: zurückgerechnete Fristen gegenüber Behörden (Heime, K-PRG, NÖ Veranstaltungsgesetz)

Gegenprüfung nach `.agents/skills/semantische-pruefung`. Zuerst wurden eigene Antworten aus dem Normtext (`.ris-cache/`) und § 33 AVG
gebildet, dann wurde die Änderung gelesen. Kein Bau, kein Testlauf, keine RIS- oder Judikaturabfrage.

## Eigene Antworten und Abgleich

| Fall | eigene Antwort | Modell |
|---|---|---|
| NÖ, Gemeinde, Fest Sa 12. 6. 2027, Eingang 14. / 15. / 16. 5. | ja / offen / nein | gleich (`anmeldung_am_samstag`, `frage_noe_anmeldung_samstag`) |
| K-PRG, Arbeit Mo 8. 3. 2027, Eingang 5. / 6. / 7. / 8. 3. | ja / offen / offen / nein | gleich (`meldung_ein_tag_grenze`) |
| K-HG acht Wochen, Durchführung So 1. 3. 2026, Eingang 2. / 3. / 4. 1. | ja / offen / offen | gleich (`acht_wochen_sonntag`) |

Gesucht, ohne Gegenfall zum Ergebnis: Alle betroffenen Anbringen gehen an Behörden (Landesregierung, Magistrat, Bürgermeister und
Behörde nach § 16 K-PRG, Gemeinde, Bezirksverwaltungsbehörde). § 32 Abs 5 WWPG enthält zwar eine weitere Rückwärtsfrist, sie ist aber
eine abgelaufene Übergangsfrist. Der Postlauf (§ 33 Abs 3 AVG) könnte aus einem „nein“ ein „ja“ machen; das ist in
`Heimrecht/Rueckfrist` (Annahme 3), `NOeVAG/Anzeige` (Annahme 2) und in der Frage ausgewiesen.

## Befunde

**Klasse 1 und 2:** keine. Die Sätze `anmeldung_am_nein_iff`, `anmeldung_am_ja`, `rechtzeitig_ja_beide` und `rechtzeitig_nein_keiner`
sagen, was ihre Docstrings sagen. Die Richtungen stimmen.

**Klasse 3**

1. `NOeVAG/Anzeige.lean`, `anmeldungRechtzeitig`: `.gemeinde 28` ergibt `true` („ist sie rechtzeitig“), auch wenn der 28. Tag ein
   Samstag ist. Für dieselben Tatsachen sagt `anmeldungRechtzeitigAm` `offen`. Annahme 2 sagt nur, die Funktion zähle die Tage.
   Der Docstring sollte nennen, dass das Ja nur gilt, wenn der rechnerische Tag nicht frei ist, und auf `anmeldungRechtzeitigAm`
   verweisen. `frage_noe_anmeldung_zu_spaet` ist nicht betroffen (Nein bleibt Nein).

**Klasse 4**

2. `WrWWPG/Anzeige.lean` `wwpg_anzeige_monatsende` und `KtnHG/Aenderungen.lean` `einstellung_monatsende`: Die Docstrings sagen
   „rückwärts wäre der 28. November der letzte Tag, eine am 27. rechtzeitig“. Der 28. 11. 2026 ist ein Samstag. Rückwärts ist jetzt
   zwischen 27. und 28. offen, und eine Anzeige am 28. 11. wechselt von `ja` zu `offen`. Kein Satz hält das fest. Vorschlag: den
   28. 11. (`.offen`) in beide Sätze aufnehmen und den Samstag nennen. Die Monatsfristen haben sonst keinen Fall, der
   `rueckwaertsBehoerde` von `rueckwaerts` unterscheidet (THPG: 28. 8. 2026 ist ein Freitag).
3. `NOeVAG/Anzeige.lean` `anmeldung_am_samstag`: „Ebenso die Nachreichung“ klingt nach allen drei Ausgängen; bewiesen ist nur
   `offen` am 15. 5.
4. `NOeVAG/Anzeige.lean`, Befund „bleibt der letzte Tag offen“: Offen ist der ganze Abschnitt nach dem vorangehenden nicht freien Tag
   bis zum rechnerischen Tag, also auch zwei oder mehr Tage. Belegt ist das nur am Beispiel; die genannten Sätze zeigen nur die
   Grenzen von `nein` und `ja`.
5. `KtnProstG/Querschnitt.lean` `meldungRechtzeitig` (schon vor der Änderung): Weder Postlauf noch Tag des Einlangens stehen als
   Annahme da. Der Wortlaut sagt „einen Tag vor“; dass das „spätestens“ heißt („früher ist immer rechtzeitig“), ist eine Lesart und
   nicht als solche genannt.
6. Hinweis aus dem Gedächtnis, nicht am RIS geprüft: Ein Eingang am freien Tag oder außerhalb der Amtsstunden gilt nach § 13 AVG
   unter Umständen erst später als eingebracht. „Tag des Einlangens“ lässt das offen; ein Satz in den Annahmen wäre genug.

Kein veralteter Text zum Samstag als Werktag in den geprüften Modulen und Fragen gefunden; in `site/befunde.md` fand die Suche keine
betroffene Aussage. `CORRECTIONS.md` enthält den Eintrag einmal.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 `anmeldungRechtzeitig` | Docstring: nur die Zählung der Tage, Verweis auf `anmeldungRechtzeitigAm`. Die Funktion bleibt unverändert. |
| 2 Samstag 28. 11. 2026 | `wwpg_anzeige_monatsende` und `einstellung_monatsende` prüfen den Tag (`offen`), Docstrings nennen den Samstag. |
| 3 Nachreichung | `anmeldung_am_samstag` beweist alle drei Ausgänge. |
| 4 Befund | Neu gefasst: offen vom vorangehenden nicht freien Tag bis zum rechnerischen Tag, als Beispiel. |
| 5 K-PRG | Lesart „spätestens am Vortag“, Einlangen und Postlauf im Docstring genannt. |
| 6 § 13 AVG | In `NOeVAG/Anzeige.lean` und bei `meldungRechtzeitig` als nicht modelliert genannt. |
