# Review der Lean-Aussagen (nur Lesen, kein Build)

## Klasse 1 (falsches Rechtsergebnis)

1. `TirolKrankenfuersorge/Gemeinsam.kuraufenthalt` (über `Landeslehrer.kur`, `Landesbeamte.kur`): Bei `tage ≠ 21` wird `direktverrechnung` nicht gelesen. `kuraufenthalt 10 .ja .ja .nein 0 0` ergibt `ja`, obwohl § 14 Abs 6 Satz 1 (beide Verordnungen) ohne Direktverrechnung Ersatz nur bei angemessener Zahl der Anwendungen vorsieht. Der Docstring sagt selbst: ohne Direktverrechnung `offen`. Fix: `und nachweis (und (if tage = 21 then ja else beruecksichtigungswuerdig) (if direktverrechnung = ja then ja else offen))`.

## Klasse 2 (Prosa sagt mehr als bewiesen)

2. `Fragen/EhrungenRest2.frage_er2_sbg_schild`: Antwort „Nein“, sagt aber selbst, dass eine Berechtigung aus anderem Landesgesetz nicht geprüft ist (ebenso Abs 1 und 3). Voraussetzung in die Frage nehmen oder „Offen“.
3. `Fragen/WahlkammernKaernten.frage_ktn_paechter_zwei_hektar`: „Nein“ auf „Dürfen Sie wählen?“, danach „andere Gründe nicht beantwortet“ (`sonstigeGrundlage := false` ist gesetzt). Alle anderen Gründe in der Frage ausschließen oder „Nein, nicht als Pächter“ nach der Frage „Reicht die Pacht?“.
4. `KrntHeizG/Brennstoffe`, Befund `heizoel_leicht_nur_neu`: „seit 2018 unabhängig von der Leistung“: Der Satz zeigt nur 500 kW (und zwei neue Anlagen), und das Modell antwortet vor dem 1.12.2019 `none`. Allsatz über `nennwaerme` beweisen, „seit 2018“ auf die gelesene Fassung beschränken.
5. `KrntHeizG/Entgelt`, Befund „Ohne Änderungen wird die Dimensionierung nur einmal bezahlt“: Nichts über Zahlungen bewiesen; `entgelt_werte` liest nur die Tabelle. Titel ändern oder streichen.
6. `KrntHeizG/Sanierung`, Befund `alt_kleine_ueberschreitung`: „Eine Altanlage mit geringer Überschreitung … bis zu acht Jahre“ ohne Leistungsgrenze; bei mittelgroßer Feuerungsanlage (ab 1 MW) gibt das Modell `offen`. „unter 1 MW“ ergänzen.
7. `site/beitraege/befunde/APneu.md`, Heizkessel: „Abgasverlust aber nur mäßig“ stimmt nicht allgemein (bis 20 % Überschreitung passt nur die Zwei-Jahres-Stufe). „um mehr als 20 %, höchstens 100 %“, dazu „rechtmäßig errichtet“.
8. `site/beitraege/fristen/K-HeizVO.md`: „muss erneuert werden, ist die Frist länger“: nicht immer (`bhkw_acht_wochen`: BHKW ab 1 MW bleibt bei acht Wochen). Auf „unter 1 MW oder Altanlage“ einschränken.
9. `APneu.md`, Kärntner Wahl: „die Fristen … werden nicht auf Werktage verschoben (§ 69)“ steht als Text da, ist laut Kopf von `KtnLWKWO/Fristen` eine Lesart. Kennzeichnen.
10. `APneu.md`, Zeilen Tirol und Salzburg/Steiermark: bloße Wiedergabe von Definitionen, keine Befunde. „Übergang zum GKUFG 1998“ ist verkehrt (altes Gesetz gilt aus). „Zuschläge nur auf Verlangen“ liest sich, als gelte das für alle drei genannten Größen. Streichen.
11. `SbgWappen/Landeswappen`, Befunde: „Widerruf bleibt offen“ (`widerruf_offen_bleibt_sbg` zeigt nur drei Belegungen, kein ∀); „Gestattete Verwendung ist nie nein“ (`verwendung_nie_nein_sbg` spricht über `befugnis`, nicht über `verwendungGestattet`, und folgt aus der Definition); „Ehrenzeichen ohne Verstoß“ entfaltet nur die Definition.
12. `StmkFleischUEV`, Befunde `pauschale_zwei_einheiten`, `sieben_einheiten_zeitgebuehr`, `zeit_exakt_oder_offen`: reine Entfaltungen als Befunde (AGENTS.md: nicht als Schlüsselsatz).

## Klasse 3 (klein)

13. Ohne jedes Beispiel: `KtnLWKWO.Wahlrecht.waehlbar`, `wahlvorschlagEingebracht`, `wahltagZulaessig`; `KtnLWKWO.Fristen.beschwerdeRechtzeitig`; innerer `none`-Ausgang (Gleichstand) von `mandateAm`; `SbgWappen.verleihungVoraussetzung`; `Landeslehrer`/`Landesbeamte.kostenersatzAm` (auch der `offen`-Zweig vor der Fassung).
14. `Gemeinsam.amStichtag` wird von keinem Modul benutzt (toter Code; `kostenersatzAm` rechnet selbst).
15. `gkufg_ja_iff_vor_inkrafttreten` entfaltet nur die Definition, steht aber in der Modultabelle.
16. `frage_slbg_schafe_ermaessigung`: „Ja, aber nur dann, wenn“ ohne die Voraussetzungen in der Frage; eher „Offen/hängt davon ab“. Werktag ist nicht genannt.
17. `SlbgFleischUGV`: Befundtitel „senkt nie über den Regelsatz hinaus“ ist unverständlich („ist nie höher als“). `rueckstand_volle_einheit` belegt nur Hühner. Docstring zu `zuschlagProzent` hängt am `inductive Tagesart`.
18. `KtnLWKWO`: Docstring `rechenbarTag` „`toTag` zählt ab 2000“ (es zählt ab 1600); Kopf `Wahlrecht` nennt `paechter`, der Parameter heißt `pachtM2`.
19. `Grenzwerte`, Befund Holzgas: „beide Leistungsklassen“ mit „unter 1 MW“ ergänzen.

Keine stillen `Bool`-Defaults, keine `Wertung`-Voreinstellungen, keine unbenutzten Parameter außer Fund 1 gefunden; alle Fragen beginnen mit Ja, Nein oder Offen.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Behoben: Kuraufenthalt ohne Direktverrechnung ist `offen`. |
| 2, 3 | Behoben: Antworten zum Schild und zur Pacht genauer gefasst. |
| 4, 5, 6 | Behoben: Befunde zu Heizöl, Dimensionierung und Altanlage auf das Bewiesene eingeschränkt. |
| 7 bis 10 | Behoben: Befundzeilen berichtigt; die Zeilen zu Tirol und zu den Fleischuntersuchungen sind gestrichen. |
| 11, 12 | Behoben: Die genannten Befunde sind gestrichen oder berichtigt. |
| 13 | Behoben: Beispiele für die genannten Funktionen ergänzt; `beschwerdeRechtzeitig` und der Gleichstand in `mandateAm` haben Beispiele. |
| 14, 15, 16 | Nicht geändert. |
| 17, 18, 19 | Behoben, bis auf das fehlende weitere Beispiel zum Rückstandssatz. |

## Schlusskontrolle des Bündels

Jede neue Definition, jeder Satz und jede Frage wurde nach den Korrekturen noch einmal neben den Gesetzestext gelegt. Geändert:

* `KrntHeizG/Entgelt`, `dimensionierungZuPruefen`: Hat sich nur die Anlage oder nur der Wärmebedarf geändert, ist die Antwort `offen` statt „ja“ (§ 19 Abs 4 verbindet die beiden Fälle mit „oder“).
* Frage zu Heizöl leicht: 30 kW genannt, weil neu errichtete Anlagen über 400 kW es verwenden dürfen.
* `SlbgFleischUGV`: Die Ermäßigung setzt eine Schlachtkapazität von mehr als 300 Tieren im Jahr voraus, nicht so viele Schlachtungen. Samstagsbeispiele liegen jetzt auf einem Samstag (ebenso Steiermark).
* `TirolKrankenfuersorge/Landesbeamte`: Härtefälle bis 95 v.H. des Tarifes, nicht 90 (§ 8 Abs 6 Satz 3). Die Fragen nennen ihre Voraussetzungen; in den Kurbeispielen zählt eine Kur des letzten Jahres auch in den fünf Jahren.
