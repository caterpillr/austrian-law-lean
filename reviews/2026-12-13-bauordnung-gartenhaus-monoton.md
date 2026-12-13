# Review: Bauordnung/GartenhausMonoton (Gartenhaus, kleiner nie strenger)

Gemini nicht verfügbar (Kontingent); Review durch Claude-Subagent

Gegenstand: `AustrianLawLean/Bauordnung/GartenhausMonoton.lean`, die zwei neuen Fragen am Ende von
`AustrianLawLean/Fragen/Bauen.lean` (`gartenhaus_kleiner_nicht_strenger`, `gartenhaus_stmk_abstandsflaechen_offen`)
und die Gartenhaus-Zweige von `verfahren` in den neun `Querschnitt.lean`. Kein neuer Gesetzestext, daher
keine RIS-Abfrage nötig; geprüft wurde Modell gegen Aussage.

Ergebnis in Kürze: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 5.

## Gegenprobe

Jeder Zweig `.gartenhaus` der neun `verfahren`-Funktionen wurde von Hand gelesen. Zusätzlich wurde in einer
Wegwerf-Datei (nicht im Repo) ein Brute-Force-Lauf gerechnet: alle neun Länder, Widmung (Bauland, Grünland,
Bauland-Sondergebiet), Schutzzone, angebaut, Erleichterung genutzt, geländegleich je an/aus, Abstandsflächen
eingehalten, Zugänglichkeit an/aus, 13 Flächen (5 m² bis 41 m², jeweils an den Grenzen 10/12/15/25/35/40 m²
und eins darüber), 6 Höhen (2,00 bis 3,51 m), 3 längste Seiten (3,00 / 4,00 / 4,01 m), alle Paare
`f' ≤ f`, `h' ≤ h`, `s' ≤ s`. Ergebnis: 0 Verletzungen von `rang kleiner ≤ rang größer`. `kleiner_nie_strenger`
stimmt also mit dem Modell überein; die Richtung der Ungleichung ist richtig (kleineres Häuschen hat den
kleineren oder gleichen `rang`).

Zahlen je Land (Hausgarten, 2,50 m, 3 m; größer gegen kleiner):

* Wien: frei bis 12 m² und 2,50 m, darüber Bewilligung. Monoton.
* Niederösterreich: frei bis 10 m² und 3 m (sonst Lage), vereinfacht bis 10 m² und 3 m, darüber Bewilligung.
  Monoton.
* Oberösterreich: frei bis 15 m², Anzeige bis 35 m², darüber Bewilligung. Monoton.
* Salzburg: frei bis 12 m², 4 m, 2,50 m, sonst Bewilligung. Monoton.
* Steiermark: Mitteilung bis 40 m² (nur bei eingehaltenen Abständen), darüber vereinfacht. Monoton nur mit `habst`.
* Tirol: frei bis 15 m², 2,80 m (mit Zugänglichkeit `d`), sonst Bewilligung. Monoton bei gleichem `d`.
* Vorarlberg: Anzeige bis 25 m², 3,50 m, sonst Bewilligung. Monoton.
* Kärnten: Mitteilung bis 25 m², 3,50 m, sonst Bewilligung. Monoton.
* Burgenland: Mitteilung bis 20 m² (Widmung, nicht angebaut), darüber `none` (Rang 5). Monoton, aber siehe Fund 3.1.

## Klasse 1: Fehler im Modell

Keine.

## Klasse 2: Aussage weiter als der Beweis

**2.1 „An jeder Grenze, die in den Querschnitten steht“ (`strenger_beispiel`, Kopf `## Befunde`, 4. Punkt, und
Docstring von `strenger_beispiel`).** Der Satz beweist nur drei Grenzen: Wien (Fläche 12 m²), Salzburg (längste
Seite 4 m), Kärnten (Fläche 25 m²). Es gibt weitere Grenzen in denselben Querschnitten (Höhe in Wien, Salzburg,
Kärnten, Tirol, Vorarlberg, NÖ; Fläche in NÖ, OÖ, Tirol, Vorarlberg, Steiermark, Burgenland). Beim Burgenland
(20 m²) wird das Häuschen darüber nicht „strenger“, sondern `none`: `rang` steigt zwar von 1 auf 5, das Modell
sagt dort aber nichts über eine strengere Behandlung. Der Kopf sagt „An jeder Grenze … wird das Häuschen
… strenger“ und zählt dann drei Beispiele auf; der Docstring „An den Grenzen der Querschnitte“. Vorschlag:
„An drei Grenzen (Beispiele)“ statt „jeder“, und das Burgenland ausdrücklich ausnehmen oder ein Beispiel mit
Hinweis auf `none` ergänzen.

## Klasse 3: Lesart oder Annahme fehlt

**3.1 `none` als größter Rang macht die Aussage dort leer, wo das größere Häuschen `none` hat
(`GartenhausMonoton.rang`, `kleiner_nie_strenger`, Kopf `## Befunde`, 1. Punkt).** Ist die Antwort für das
größere Häuschen `none` (Burgenland über 20 m², Lage mit Widmung/Schutzzone), ist die rechte Seite 5 und die
Ungleichung gilt für jede Antwort des kleineren Häuschens. Der Satz sagt dort also nichts. Der Kopf nennt
das nur indirekt („`none` zählt als größter Wert“); der Befund-Text „in keinem Land strenger behandelt“ liest
sich stärker. Gegenprobe: Burgenland, 25 m² gegen 10 m²: `rang none = 5`, `rang (some .mitteilung) = 1`, der
Satz gilt, trägt aber keine Information. Vorschlag: im Befund ausdrücklich schreiben, dass die Aussage nur
dort etwas sagt, wo das Modell das größere Häuschen kennt (`kleiner_bleibt_modelliert` ist die belastbare
Formulierung dafür).

**3.2 Die Lesart der Ordnung ist enger robust, als der Kopf sagt.** Der Kopf hält offen, dass die Ordnung
Mitteilung/Anzeige „vom Land abhängt“. Tatsächlich kommen in den neun Gartenhaus-Zweigen nie zwei
Zwischenstufen im selben Land vor: Wien und Salzburg frei/Bewilligung; NÖ frei/vereinfacht/Bewilligung; OÖ
frei/Anzeige/Bewilligung; Steiermark Mitteilung/vereinfacht; Kärnten Mitteilung/Bewilligung; Vorarlberg
Anzeige/Bewilligung; Burgenland Mitteilung/`none`; Tirol frei/Bewilligung. Der Satz hängt daher nur an
„frei ist am mildesten, Bewilligung am strengsten“ und an der Reihenfolge innerhalb von NÖ (frei < vereinfacht
< Bewilligung), OÖ (frei < Anzeige < Bewilligung) und Steiermark (Mitteilung < vereinfacht). Ob Mitteilung
milder als Anzeige ist, geht nirgends ein; kein Land macht den Satz dadurch irreführend. Das ist eine
Annahme, die der Kopf ohne Aufwand ehrlicher und stärker nennen kann (ein Satz im Abschnitt „Lesart“).
Ein Land, in dem Mitteilung und Anzeige anders einzuordnen wären, gibt es für das Gartenhaus nicht.
Offen bleibt, dass diese Robustheit nicht bewiesen ist, sondern aus der Durchsicht der Zweige folgt.

## Klasse 4: Prosa

**4.1 „mit einem Dezimeter mehr“ (Kopf, 4. Punkt von `## Befunde`).** Gemeint sind bei Flächen ein
Quadratdezimeter (`qm 12 + 1`), bei der Seite ein Zentimeter (401 gegen 400). Der Docstring von
`strenger_beispiel` sagt richtiger „Dezimeter oder Zentimeter“, nennt aber ebenfalls nicht „Quadrat-“.

**4.2 Frage `gartenhaus_stmk_abstandsflaechen_offen`: Antwortbeginn „Offen“.** Die Frage lautet „Sagt das
Modell, dass es dann weniger streng behandelt wird …?“. Die genaue Antwort auf diese Frage ist „Nein, das
Modell sagt das nicht“; offen ist die Rechtsfrage selbst. Das Bild stimmt in der Sache (40 m²: `none`, 41 m²:
vereinfachte Bewilligung, beides im Satz bewiesen, `decide` läuft), der Einstieg ist aber ein Gemisch aus
Modell- und Rechtsfrage. Vorschlag: „Nein, das Modell sagt es nicht, die Antwort ist offen.“ oder die Frage
auf das Recht richten.

**4.3 Frage `gartenhaus_kleiner_nicht_strenger`: Annahmen und Beweis.** Die Antwort nennt Hausgarten und
eingehaltene Abstandsflächen, aber nicht „gleiche Zugänglichkeit“ (Tirol: ein kleineres, aber nicht von drei
Seiten zugängliches Häuschen wäre bewilligungspflichtig) und nicht, dass das Beispiel nur den Fall 6 m²
gegen 10 m² beweist, die Allaussage in `GartenhausMonoton.kleiner_nie_strenger` steht.

**4.4 Docstring des ersten `example` (`GartenhausMonoton`, nach `kleiner_bleibt_modelliert`).** Er sagt, das
kleinere Häuschen habe „in jedem eine Antwort“. Das beweist das erste `example` nicht (nur die
Ungleichung der Ränge); es beweist das zweite `example`. Zuordnung im Docstring nachziehen.

**4.5 `habst` wird nur in der Steiermark gebraucht.** Kopf und Docstring von `kleiner_nie_strenger` sagen
„Voraussetzung ist, dass die Abstandsflächen eingehalten werden“; das klingt, als gelte es für alle Länder.
Der Brute-Force-Lauf und die Zweige zeigen: nur `StmkBauG.meldung` macht daraus `none`. In den anderen
Ländern ist die Voraussetzung unschädlich, aber nicht nötig (Vorarlberg: ohne eingehaltene Abstände
Bewilligung für beide). `abstandsflaechen_voraussetzung` belegt die Notwendigkeit für die Steiermark richtig;
ein Halbsatz „nötig nur in der Steiermark“ würde das klarstellen.

## Zu den Prüffragen des Auftrags

1. Richtung, `none`/`rang`, `habst`: stimmen mit Docstring und Kopf überein (Gegenprobe oben), Vorbehalt
   Fund 3.1 und 4.5.
2. Ordnung als Lesart: ausreichend gekennzeichnet, Rest siehe 3.2.
3. Befunde und Grenzbeispiele (Wien 12 m², Salzburg 4 m, Kärnten 25 m²): jeweils richtig und durch
   `strenger_beispiel` und die `gartenhaus_randfaelle` der Querschnitte gedeckt; nur das „jeder“ ist zu weit
   (2.1).
4. `habst` ist als Annahme von `Lage.hausgarten` benannt und begründet; gleiche Zugänglichkeit `d` und gleiche
   `Lage` stehen im Kopf („Nicht modelliert“, Befund 1); `rang`/`none = 5` verbirgt die leere Aussage bei
   unbekanntem größerem Häuschen (3.1).
5. Frage 1: „Nein“ stimmt im Modell. Frage 2: „Offen“ ist in der Sache vertretbar, siehe 4.2.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 „an jeder Grenze“ | Kopf und Docstring von `strenger_beispiel` sagen jetzt „an drei Grenzen“ und nennen das Burgenland (`none`). |
| 3.1 `none` über Burgenland-Grenze | Kopf: `kleiner_nie_strenger` sagt dort nichts, belastbar ist `kleiner_bleibt_modelliert`; Befundüberschrift „wo das Modell das größere Häuschen kennt“. |
| 3.2 Mitteilung/Anzeige | Kopf: kein Zweig mischt beide, die Sätze hängen nicht an dieser Rangfolge. |
| 4.1 Dezimeter | „Quadratdezimeter“ bzw. „Zentimeter längste Seite“. |
| 4.2 Frage 2 | Antwort beginnt mit „Nein, das Modell sagt es nicht (Offen im Modell)“. |
| 4.3 Frage 1 | Antwort nennt die gleiche Zugänglichkeit. |
| 4.4 Docstring example | Auf „nicht strenger“ verengt, die Antwort-Aussage steht beim zweiten Beispiel. |
| 4.5 `habst` | Kopf: nur in der Steiermark nötig, im Satz für alle Länder zur einheitlichen Aussage. |
