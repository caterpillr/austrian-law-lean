# Review: Nationalrats-Wahlordnung 1992, Wahlvorgang (§§ 22 bis 83, 91), 27. 12. 2026

Semantische Gegenprüfung von `NRWO/Ausschluss.lean`, `NRWO/Waehlerverzeichnis.lean`, `NRWO/Wahlhandlung.lean`,
`NRWO/Stimmzettel.lean` und `Fragen/NationalratswahlVorgang.lean`. Zuerst wurden die Fragen und Grenzfälle allein am
Normtext beantwortet, dann mit dem Modell verglichen. Keine Datei außer diesem Bericht wurde geändert.

## Geprüft und bestätigt

* Einsicht zum Stichtag 9. 7. 2024: lang 30. 7. bis 8. 8., kurz 2. bis 8. 8.
* Beschwerde bei Zustellung am Tag t: letzter Tag t+2, § 123 verschiebt nicht.
* Wahl am 29. 9. 2024: Wahlzeugen bis 19. 9., Austausch bis 26. 9.; Daten nach § 27 Abs 5 vom 17. bis 26. 8.
* Die Antworten der Fragen stimmen (Einschränkung bei `frage_ohne_ausweis`, siehe unten).
* Wiederholte Abfragen VfGH `NRWO §22`, `§28`, `§81`: Die »…«-Zitate der vier Module stehen wörtlich in den Texten.
* Stichprobe ‚no effect‘: §§ 34, 51, 69 ohne Einwand; § 31 siehe Fund 8.
* Gegenbeispiele unten mit `#eval` nachgerechnet. `tools/hinweise.py --nur-fehler` ohne Fehler; `verify/zitate_gate.py`
  meldet nichts zu den NRWO-Dateien.

## Klasse 1: falsches Ergebnis

1. **`Ausschluss.ausschluss`, Urteile vor dem 1. 10. 2011.** Gerechnet werden allein die neuen Voraussetzungen. Nach VfGH
   WIV4/2016 (im selben Modulkopf angeführt) waren weiter ausgeschlossen nur Personen, die nach der alten Fassung
   **gesetzlich ausgeschlossen waren** und auf die zusätzlich die neuen Gründe zutrafen. Die alte Fassung verlangte eine
   vorsätzliche Tat und eine **mehr als** einjährige Freiheitsstrafe (VfGH B669/02, B1842/06; bedingte Strafen zählten
   nicht). Gegenbeispiele: `ausschluss (inkrafttreten - 1) false .verbotsgesetz ⟨12, 12⟩ = .ja` und
   `… (.stgb 24 false) ⟨24, 24⟩ = .ja` (fahrlässig); richtig ist jeweils `.nein`.
   Vorschlag: für Altfälle zusätzlich `vorsaetzlich d` und `12 < s.unbedingtMonate` verlangen (teilbedingt nach alter
   Fassung gesondert prüfen, sonst `.offen`), beidseitige Sätze bei 12 und 13 Monaten; im Kopf nennen, dass alte Fassung,
   Nachsicht nach § 44 Abs 2 StGB und das damalige Ende des Ausschlusses nicht gerechnet sind.

## Klasse 2: wesentliche Auslassung oder still entschiedene Frage

2. **`Wahlhandlung.identitaetZugelassen`, Satz `ohne_ausweis`.** `identitaetZugelassen true false true = true`: Trotz
   Einspruchs ‚zugelassen‘. Nach § 71 Abs 1 und 2 entscheidet bei Zweifeln über die Identität die Wahlbehörde, auf
   Einspruch und endgültig; ein Ausweis nimmt ihr das nicht. Vorschlag: Ergebnis `Wertung`; mit Einspruch und Ausweis
   `.offen`, ohne Ausweis mit Einspruch `.nein` (§ 67 Abs 3).
3. **`Stimmzettel.vorzugsstimme`, Name in der Spalte einer anderen Partei.** Bei Kreuz für Partei 1 und Eintragung eines
   Bewerbers der Partei 1 im Landesfeld der Spalte 2 ergibt das Modell `some 7`. § 79 Abs 2 verlangt die Eintragung ‚in
   dem hierfür vorgesehenen Feld‘; die Felder stehen je Partei in ihrer Spalte (§ 75 Abs 1: Bewerber ‚der gewählten
   Partei‘). Ob die Stimme zählt, sagt weder Kopf noch Lesart. Vorschlag: nur Eintragungen mit `spalte == p` zählen oder
   den Fall als offen ausweisen, mit Satz und Lesart.

## Klasse 3: kleinere Punkte

4. **`Ausschluss.aufnahmeBegehrbar`.** `none` (dauert an) gibt `.nein`, `some 125` am Tag 120 (dauert an) gibt `.offen`.
   Der Kopf nennt das bevorstehende Ende offen; `none` sollte ebenfalls `.offen` sein oder die Lesart begründet werden.
5. **`Ausschluss.ausschluss`** setzt `inlaendischesGericht` und `rechtskraeftig` still auf `true`. Als Eingaben
   durchreichen oder im Docstring als Annahme nennen.
6. **`Stimmzettel.pruefe`, zwei Bewerber derselben Partei auf derselben Liste ohne Kreuz:** `gueltig`. Vertretbar (§ 78
   Abs 2: ‚mindestens eines Bewerbers‘), aber § 79 Abs 5 lässt die Bezeichnung ‚als nicht beigesetzt‘ gelten. Als Lesart
   mit Gegenlesart und Satz aufnehmen.
7. **`Stimmzettel.kuvertStimme`:** `[.gueltig 1, .sonst (some 2) false]` ergibt `nichtGeregelt`. § 81 Abs 2 Satz 2
   (verschiedene Parteien: ein ungültiger Stimmzettel) spricht für ungültig. Übernahme aus der EuWO; die Lesart im
   NRWO-Kopf nennen oder ändern.
8. **§ 31 Abs 2** (Eintragung in die Wählerevidenz auf Antrag nach § 3 Abs 1 WEviG vor Ablauf des Einsichtszeitraums:
   auch ins Wählerverzeichnis) ist eine eigene Regel; das Prüfblatt führt § 31 als ‚no effect‘, der Kopf nennt nur die
   ‚Richtigstellung‘. Modellieren oder als `@nicht-modelliert 10001199/p31/abs2` mit Grund führen.
9. **`Fragen.frage_ohne_ausweis`:** Die Antwort ‚Ja, wenn niemand Einspruch erhebt‘ gilt nicht für Wahlkartenwähler
   (§ 70 Abs 1, `wahlkartenwaehlerZugelassen`). Die Einschränkung in Frage oder Antwort nennen.
10. **`Stimmzettel.ohneZ6`:** Bei mehreren Bewerbern entscheidet die Reihenfolge zwischen Z 4 und Z 5
    (`[(2,.bund),(2,.land)]` → 5, umgekehrt → 4). Z 5 nur, wenn alle von Bundeslisten sind.
11. **`Wahlhandlung.einspruchZulaessig`:** ‚nur so lange … als‘ ist eine notwendige Bedingung; `some true` prüft weder den
    Kreis der Berechtigten noch Identitätszweifel. Umbenennen (etwa `einspruchNochMoeglich`) oder Eingaben ergänzen.

## Klasse 4: Prosa

12. `Ausschluss.inkrafttreten`: Docstring nennt § 22 Abs 2, gemeint ist § 129 Abs 2.
13. `Waehlerverzeichnis`, Rechtsprechung: WIV1/2016 erging zur Bundespräsidentenwahl (§§ 28 bis 32 NRWO über § 5
    BPräsWG). Das dazusagen.
14. `Ausschluss.besteht`: `nurVorhaft` gibt `.nein`, auch wenn eine Maßnahme noch läuft. Wortlaut vertretbar, als Lesart
    nennen.
15. `Stimmzettel`, `## Befunde`: ‚Liste des Feldes‘; `nur_unveroeffentlicht_ungueltig` zeigt nur das Landesfeld (im
    Regionalfeld gilt Z 8).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `ausschluss` verlangt für Urteile vor dem 1. Oktober 2011 alte (`NOR12013919`) und neue Voraussetzungen; `alte_schwellen`, `altes_ende`; sechs Monate Nachlauf `offen`, Nachsicht nach altem Recht unter „Nicht modelliert“. |
| 2 | `identitaetZugelassen` liefert eine `Wertung`; Ausweis mit Einspruch `offen`. |
| 3 | `vorzugsstimme` zählt nur Felder der Spalte der gewählten Partei; `fremde_spalte`, Lesart im Kopf. |
| 4 | `aufnahmeBegehrbar` gibt ohne Ende `offen`. |
| 5 | `ausschluss` hat die Eingabe `inlaendischesGericht`; `urteil` ist der Tag der Rechtskraft. |
| 6, 7 | Als Lesarten mit Gegenlesart im Kopf von `NRWO/Stimmzettel.lean`. |
| 8 | Neu `ausEvidenzZuErfassen` (§ 31 Abs 2). |
| 9 | Frage `frage_ohne_ausweis` setzt „ohne Wahlkarte“ voraus. |
| 10 | Z 5 nur bei ausschließlich Bundeslisten-Bewerbern, Beispiel ergänzt. |
| 11 | Umbenannt in `einspruchFristOffen`, Grenze im Docstring. |
| 12 bis 15 | Docstring, Kopf zu WIV1/2016, Lesart zur Vorhaft, Befund auf das Landesfeld eingeschränkt. |

## Nachtrag: zweite Durchsicht (neue Funktionen)
Zuerst Grenzfälle am Normtext beantwortet, dann verglichen. Nur gelesen, nichts gebaut oder nachgerechnet.
`W` = `NRWO/Wahlhandlung.lean`, `V` = `NRWO/Waehlerverzeichnis.lean`.

**Klasse 1**

1. `W.urkundeGenuegt true .nein = .ja` (im `example` festgeschrieben). § 67 Abs 2 sagt nur ‚kommen in Betracht‘; Abs 1
   verlangt, dass die Identität einwandfrei ersichtlich ist. Auch ein Lichtbildausweis muss das leisten (`.nein` bleibt `.nein`).
2. `W.barrierefreiheit` und `W.datenWeiterleitung` rechnen Wahltage ab 2028 mit der Fassung Z 49, die nach § 129 Abs 15
   mit 31. 12. 2027 außer Kraft tritt. Z 50 ist im geprüften Text nicht enthalten: lesen oder ab 2028 `none`. Der
   Kopfhinweis auf die zwei Fassungen wurde gestrichen.

**Klasse 2**

3. `V.einsichtZulaessig`: am Sonntag, 4. 8. 2024 (Stichtag 9. 7.) `some true`, obwohl die Einsicht nach § 25 Abs 2 an
   Samstagen, Sonntagen und Feiertagen unterbleiben kann. Im Internet erlaubt Abs 3 zudem nur die Prüfung der eigenen
   Eintragung; `imInternet && signatur` liest sich als Einsicht in das ganze Verzeichnis.
4. `W.abgabeEigeneBehoerde w false true = some false`, während `W.ersatzStimmzettel w false true` einen Ersatz gibt. § 68
   Abs 1 gilt für ‚jeden Wahlkartenwähler‘; die Spannung zu § 70 Abs 2 ist zu benennen oder `offen` zu führen.
5. § 57 Abs 4 und 6 wurden 2023 geändert (§ 129 Abs 14). `W.wahlzelleGeeignet` und `W.barrierefreieZelle` haben keinen
   Wahltag, und der Kopf zählt § 57 zu den nicht betroffenen.
6. `@key p52/abs6` an `W.barrierefreiheit`: die Pflicht zu Leitsystemen (‚sind vorzusehen‘) fehlt ohne
   `@nicht-modelliert` und Grund. `lokale`/`barrierefrei` gelten je Gebäude, was nur der Docstring andeutet;
   `barrierefrei > lokale` wird nicht abgefangen.
7. `@nicht-modelliert p73/abs2/satz1` (und `p66/abs5`) begründet mit ‚§ 72 nicht modelliert‘; das ist kein Grund. § 72
   Abs 3 und 4 haben klare Regeln (unbeobachtet, §§ 68 und 70). Ebenso trägt ‚§§ 72, 74: Ermessen‘ nicht für § 72 Abs 1
   Satz 3 und Abs 2.
8. `@nicht-modelliert p52/abs5`: ‚Ermessen‘ gilt nur für die Zahl, nicht für ‚zugleich‘ mit den Sprengeln und die
   Kundmachungspflicht (Satz 2).

**Klasse 3 und 4**

9. `V.sonntag_hindert_nicht` trägt `@key p123/abs1/satz2` (Samstag, Karfreitag), zeigt aber nur einen Sonntag.
10. § 52 Abs 8 verweist auf ‚Abs. 6‘ statt Abs 7: nur als Lesart notiert; nach AGENTS 8a gehört ein Fehler im Text
    (nach Prüfung der Fassung Z 50) nach `site/fehler/` und in ein Issue.
11. Teilweise abgebildet trotz ganzem `@key`: § 52 Abs 4 (Verbotszonen durch die Nachbargemeinde), Abs 7 Satz 1
    (Weiterleitung an die Landeswahlbehörden), § 68 Abs 1 (Eintragung von Nummer und Buchstabe auf dem leeren
    Stimmzettel, Vernichten des Kuverts), § 73 Abs 3 (versiegelte Behältnisse, Stimmzettelprüfung, Niederschrift).
12. `V.wahlbeobachterEinsicht`, Docstring: ‚bis zum Ende gilt Abs 3‘ trifft für Tage vor der Auflegung nicht zu;
    außerhalb der Amtsstunden kommt `some false`, der Satz liest sich wie `none`.

### Erledigung (zweite Durchsicht)

| Nr | Erledigung |
|---|---|
| 1 | `urkundeGenuegt` verlangt Urkunde und einwandfreie Identität. |
| 2 | Fassung ab 2028 (`NOR40250853`) gelesen: alle Lokale barrierefrei, Leitsysteme; das Modell stimmt, Kopf nennt sie. |
| 3 | Freie Tage am Amt `none`; im Internet nur die eigene Eintragung. |
| 4 | Ohne den ausgefolgten Stimmzettel `offen`, als Lesart im Kopf. |
| 5 | `wahlzelleGeeignet` und `barrierefreieZelle` mit Wahltag. |
| 6 | Leitsysteme gerechnet, unmögliche Zahlen `none`. |
| 7 | Begründung berichtigt; § 72 bleibt offen (eigenes Paket). |
| 8 | Abs 5 gerechnet (`besondereBehoerdenVerfuegt`). |
| 9 | Beispiele für Samstag und Karfreitag. |
| 10 | Offen: Verweis „Abs. 6“ in § 52 Abs 8; kein Issue aus dem Fork, im PR-Text genannt. |
| 11 | Fehlende Teile unter „Nicht modelliert“ genannt. |
| 12 | Docstring berichtigt. |
