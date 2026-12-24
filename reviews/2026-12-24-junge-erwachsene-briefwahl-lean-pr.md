# Review: Lean-Aussagen junge Erwachsene (Tirol, Steiermark) und BPräsWG-Briefwahl

Geprüft wurden nur die Definitionen, Sätze und Beispiele gegen Docstrings, Modulköpfe, Fragen, `site/befunde.md` und
`site/module.md` (AGENTS.md 3.2). Kein Build, keine neue RIS-Abfrage (nur der vorhandene Zwischenspeicher zu § 15 TKJHG
sowie §§ 31, 44 StKJHG und § 5a BPräsWG). Keine Rechtsauskunft.

Klassen: 1 verdrehte Ungleichung oder Rundung, 2 sachlicher Widerspruch, 3 überzogene Behauptung oder fehlender Fall,
4 kleine Unschärfe. Ergebnis: kein Fund der Klasse 1 oder 2.

## Klasse 3

1. `StKJHG/JungeErwachsene.lean`, `hilfeMoeglich`: Kein Beispiel und kein Satz setzt `weiterNotwendig := .nein`. Die im
   Kopf und am Feld genannte notwendige Bedingung („nur solange“) ist ungeprüft; `wennOhneNein` auch darauf anzuwenden,
   bräche nichts. Abhilfe: Satz für 18 bis 20 Jahre mit Zustimmung und `weiterNotwendig = .nein` ergibt `some .nein`.
2. `StKJHG/JungeErwachsene.lean`, `kostenersatzStmk`: Keiner der vier feststehenden Ausschlüsse (`unterhaltspflichtig`,
   `vorlaeufigUebernommen`, `volleErziehungOderBetreuung`, `unterhaltGeleistet` je `false`) kommt vor; jeder Zweig lässt
   sich streichen. Abhilfe: je ein Beispiel mit `.nein`.
3. `TKJHG/JungeErwachsene.lean`, `kostenersatzTirol`: Ebenso fehlen Beispiele für `unterhaltspflichtig := false`,
   `sozialerDienstOderUnterstuetzung := true` und `volleErziehung := false`. Abhilfe: je ein Beispiel.
4. `TKJHG/JungeErwachsene.lean`, `leistungMoeglich`: Der Ausschluss ohne beide Wege (`fortsetzung` und `anschluss`
   `false`), im Kopf unter „Wege des § 5 Abs 3“ behauptet, hat weder Satz noch Beispiel. Abhilfe: Satz.
5. `TKJHG/JungeErwachsene.lean`, `Lage`: `fortsetzung := true` zusammen mit `anschluss := true` ist widersprüchlich und
   liefert trotzdem ein Ergebnis; ohne Einverständnis gewinnt still die Fortsetzung (`.nein`), obwohl der Weg „Anschluss“
   `.offen` ergäbe. Abhilfe: ein Aufzählungstyp für den Weg (keiner, Fortsetzung, Anschluss) oder `none` für beide.
6. `BPraesWG/Briefwahl.lean`, `z6` und `zeitlichNichtig`: `wahltag` und `erster` sind unverbunden. Ein zweiter Wahlgang
   am oder vor dem ersten liefert ein Ergebnis, und `.wahllokal` gibt dann in `z6` fest `.nein` (setzt stillschweigend
   `erster + 9 ≤ wahltag` voraus). Abhilfe: `none`, wenn `wahltag < erster + 9`, oder die Annahme im Docstring nennen und
   die Eingabe auf `zweiterWahlgang erster` festlegen.
7. `site/befunde.md`, „Großeltern zahlen nicht überall“: „Die Steiermark kennt beides nicht“ sagt mehr als gelesen. Belegt
   ist nur, dass § 44 StKJHG weder Großeltern-Ausnahme noch Härteklausel nennt. „Bei gleichen Angaben zahlt ein
   leistungsfähiger Großelternteil dort, hier nicht“ ist zudem unverständlich (welches ist „dort“?). Abhilfe: „§ 44 StKJHG
   nennt beides nicht. Im Modell zahlt ein unterhaltspflichtiger, leistungsfähiger Großelternteil in der Steiermark, in
   Tirol nicht.“
8. `StKJHG/JungeErwachsene.lean`, `stkjhg_kostenersatz_oder`: Der Docstring („Ist man jetzt oder damals imstande, ist der
   Ersatz nicht feststehend ausgeschlossen“) passt nicht zum Satz. Der Satz hat keine solche Hypothese und zeigt nur die
   Gleichheit mit `oder`. Abhilfe: Docstring „Ohne feststehenden Ausschluss ist das Ergebnis die Oder-Verknüpfung beider
   Wertungen“ (weiter als ausgewiesen).

## Klasse 4

9. `StKJHG/JungeErwachsene.lean`: Altersgrenze 20/21 und 18 ohne Beispiel (nur 19). `21 ≤` durch `20 ≤` zu ersetzen,
   bräche keinen Satz. Abhilfe: Beispiele mit 20 (`some .ja`) und 18; in Tirol ein Beispiel mit 18.
10. `jungerErwachsener` (beide Module): wird nirgends verwendet, die Funktionen rechnen 18 und 21 selbst; die Modultabelle
    nennt § 3 Z 2 bzw. § 2 Abs 2. Abhilfe: in `hilfeMoeglich`/`leistungMoeglich` verwenden oder durch einen Satz
    verbinden.
11. `und_nein` doppelt angelegt (beide Module, dazu `wennOhneNein` doppelt); in `StKJHG` wird `und_nein` nicht verwendet,
    obwohl das Modul `TKJHG` importiert. Abhilfe: in `StKJHG` streichen, `wennOhneNein` aus `TKJHG` verwenden.
12. `stkjhg_unter_18`, `stkjhg_grenze_21`, `stkjhg_ohne_zustimmung`, `tkjhg_unter_18`, `tkjhg_grenze_21`,
    `tkjhg_fortsetzung_ohne_einverstaendnis`, `tirol_grosseltern_frei`, `weiterleitung_pflicht_gdw`, `vor_2024`:
    entfalten im Wesentlichen die Definition und sind nicht als „ausgewiesen“ gekennzeichnet;
    `weiterleitung_pflicht_gdw` steht zudem als Schlüsselsatz in der Modultabelle. Abhilfe: kennzeichnen.
13. Modulzeilen `TKJHG`/`StKJHG` (`-- Modultabelle:` und `site/module.md`): In der Spalte für Sätze stehen Definitionen.
    Abhilfe: Sätze nennen (z. B. `tkjhg_lebenssituation_nein`, `tirol_grosseltern_frei`, `stkjhg_grenze_21`).
14. `TKJHG`: `tkjhg_unter_18` ist ein Satz, der Docstring sagt „Beispiel“; das Beispiel zu ‚wenn‘ heißt umgekehrt „Satz“.
    `tkjhg_lebenssituation_nein` sagt „wenn der Weg eröffnet“, verlangt aber `fortsetzung = true`. Abhilfe:
    Bezeichnungen tauschen; Hypothese auf `(l.fortsetzung || l.anschluss) = true` verallgemeinern.
15. `TKJHG`, Kopf „Nicht modelliert“: `sozialerDienst` gibt es nicht; das Feld heißt `sozialerDienstOderUnterstuetzung`.
16. `leistungMoeglichAm`, `hilfeMoeglichAm`, `kostenersatzStmkAm`: Grenztage unvollständig (`leistungMoeglichAm` und
    `kostenersatzStmkAm` ohne jedes Beispiel, `hilfeMoeglichAm` nur 30. 12. 2013). Abhilfe: je beide Seiten. Ebenso
    `kostenersatzTirol` mit `haerte := .offen`.
17. `stmk_tirol_grosseltern_unterschied`: „Mit denselben Tatsachen“ trifft nur teilweise zu; die Eingaben haben
    verschiedene Felder, die Steiermark-Seite hat gar kein Großeltern-Feld (der Großelternteil steht nur im Docstring).
    Abhilfe: „bei entsprechenden Angaben; § 44 fragt nicht nach Großeltern“.
18. `Fragen/JungeErwachsene2.lean`: „egal wie die übrigen Umstände sind“ steht an einem Einzelbeispiel; Abhilfe:
    `tkjhg_grenze_21` anführen oder anwenden. „Ist eine 19-Jährige nach § 31 StKJHG zu verneinen“ ist unverständlich;
    Abhilfe: „Ist die Hilfe für eine 19-Jährige ausgeschlossen, wenn …?“
19. `BPraesWG/Briefwahl.lean`, `Auslandsstelle`: `vertretung true true` (im EWR und in der Schweiz) ist unmöglich und wird
    angenommen; `woertlich_immer_ausserhalb` braucht deshalb eine Hypothese trotz „immer“ im Namen. Abhilfe: Aufzählungstyp
    (EWR, Schweiz, sonst).
20. `BPraesWG/Briefwahl.lean`, `weiterleitung`: Langt die Karte erst nach dem Wahltag ein, ergibt
    `gewaehrleistet := .ja` trotzdem `.zulaessig`, obwohl rechtzeitiges Einlangen dann unmöglich ist. Abhilfe: in diesem
    Fall `gewaehrleistet` als `.nein` behandeln oder die Annahme nennen.
21. `BPraesWG/Briefwahl.lean`, Grenzen: `z6` für `.gemeinde` am Tag `erster + 9` (`.nein`) ohne Beispiel. Abhilfe:
    Beispiel am 2. Mai 2028.
22. `BPraesWG/Briefwahl.lean`, Kopf „Geltungsbeginn“: „beide Funktionen geben `none` (`vor_2024`)“; `vor_2024` gilt nur
    für `zeitlichNichtig`, für `weiterleitung` gibt es nur Beispiele. Abhilfe: Satz ergänzen oder Verweis anpassen.

## Ohne Befund

`bezirk_zweiter_nein_gdw`, `bezirk_verspaetet`, `vor_dem_neunten_tag`, `hinterlegt_vor_dem_neunten_tag`,
`bezirk_rechtzeitig_haengt_an_wertung`, `in_kenntnis_genuegt`: Hypothesen erfüllbar, Aussage wie beschrieben. Die Fragen
zur Briefwahl passen zu den Aussagen. `.offen` wird nirgends still in `Bool` gepresst. Die Lesarten zu ‚wenn‘, zu
„außerhalb“ und zur Ausnahme des § 5a Abs 17 sind genannt.

## Erledigung

| Fund | Erledigung |
|---|---|
|1-4|Beispiele zu `weiterNotwendig = nein`, allen Ausschlüssen beider Kostenersatz-Funktionen und zum Fall ohne Weg.|
|5|`Weg` als Aufzählung.|
|6|Annahme zu `erster` und `wahltag` im Docstring von `z6`.|
|7|Befund in `site/befunde.md` neu gefasst.|
|8, 12, 14|Entfaltende Sätze als „Ausgewiesen“ gekennzeichnet, Beispiel und Satz richtig benannt, Hypothese in `tkjhg_lebenssituation_nein` auf beide Wege erweitert.|
|9-11, 13|Beispiele mit 18 und 20 Jahren; `jungerErwachsener` verwendet; doppelte Hilfssätze in `StKJHG` entfernt; Sätze in der Modultabelle.|
|15, 16, 18|Feldname berichtigt, Stichtag-Grenzbeispiele ergänzt, Fragen neu formuliert.|
|17|Docstring des Vergleichs: § 44 fragt nicht nach Großeltern.|
|19-22|Annahmen zu `vertretung` und `weiterleitung` in den Docstrings; Beispiel Gemeinde am neunten Tag; Verweis auf `vor_2024` berichtigt.|
