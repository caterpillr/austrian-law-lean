# Review: Fischerei Kärnten und Salzburg (Reviere, Pacht, Bewirtschaftung, Verbote), 27. Dezember 2026

Geprüft: sechs Module unter `AustrianLawLean/KtnFischG/` und `SbgFischG/` (Reviere, Pacht, Bewirtschaftung, Verbote), `Fragen/FischereiPachtKtnSbg.lean`
und das Prüfblatt. Zuerst eigene Antworten aus K-FG und Sbg FischereiG 2002, dann Vergleich mit dem Modell. VwGH-Abfrage zum K-FG einmal wiederholt
(4 Rechtssätze, wie im Paket). Keine Builds. Zeilen unter `AustrianLawLean/`. Keine Rechtsauskunft.

## Funde (nach Schwere)

1. **`KtnFischG/Bewirtschaftung.lean:191` `grundeigentuemerDuerfenFangen`:** § 45 Abs 2: Eigentümer dürfen erst, wenn die Woche ungenützt ist (oder unnötig aufgeschoben wird).
   Bei `ausgeuebt = some a` liest die Funktion `heute` nicht: Ablauf 1. 6., Ausübung 10. 6., heute 2. 6., Aufschub `nein` gibt `ja` (richtig `nein`).
   Auch die Frage „Durften Sie sie vorher fangen?“ wird mit uneingeschränktem „Ja“ beantwortet; richtig: erst ab 9. 6. (bei Ablauf 1. 6.). Vorschlag: `heute` in beiden Zweigen
   gegen Wochenende und Ausübungstag prüfen, `heute < abgelaufen` abfangen, Antwort und Beispiel anpassen.
2. **Höchstfristen der Behörde still verschoben:** `feststellungNochMoeglich`, `verwalterUnwirksamErklaerbar` (`KtnFischG/Pacht.lean:141, 114`), `auftragNochZulaessig`,
   `unwirksamErklaerbar` (`SbgFischG/Pacht.lean:166, 293`) nutzen `rechtzeitigAvgOderArt5`. Endet die Frist am Samstag (Anzeige 4. 4. 2026, Ende 4. 7.), sagt das Modell am
   Montag sicher `ja`. AGENTS 3.2 (Höchstfristen): beide Enden, dazwischen `offen`. Vorschlag: `rechtzeitigMitOderOhneVerschiebung`, je ein Wochenendfall.
   Ebenso prüfen: `karteFehlt_sonntag` entscheidet die Verschiebung eines Besitzstichtags fest (nur als „Lesart“ benannt).
3. **`SbgFischG/Verbote.lean:91` `nichtWeidgerecht .elektrischerStrom false _ = true`:** § 23 Abs 3 Z 1 lit b gilt „soweit § 24 nicht anders bestimmt“; § 24 Abs 6 befreit
   Bestandsuntersuchungen und die Schadensabwehr durch den Bewirtschafter von der Bewilligung. Das Modell nennt diesen erlaubten Fang nicht weidgerecht.
   „Nicht modelliert“ (nur Informationsfristen) deckt ein falsches `true` nicht. Vorschlag: Parameter „bewilligungsfrei nach Abs 6“ (mit Abs 3 Z 2 bis 5 sinngemäß).
4. **`KtnFischG/Pacht.lean:171, 196` `genehmigungZuVersagen`:** § 17 Abs 2 lit b lässt für die Genehmigung die Karte oder Bescheinigung eines **anderen Staates** genügen.
   Das Feld `karteMonate` zählt laut Doc nur Österreich und EU/EWR: Drittstaatsangehöriger mit vier Jahren Schweizer Karte ergibt `ja` (versagen). Vorschlag: eigenes Feld
   für Abs 2; im Doc nennen, dass `geeignet` nach Abs 1 lit b trotz Genehmigung die engere Karte verlangt (Spannung der beiden Absätze).
5. **`Fragen/…:53` `frage_ktn_speichersee` und `fangfaehigeFischeOhneGenehmigung`:** § 22 Abs 2 erlaubt den Besatz nur „vom Fischereiausübungsberechtigten“. Die Frage
   sagt nur „Sie“, die Antwort „Ja“. Vorschlag: in Frage und Signatur (oder als ausgewiesene Annahme) aufnehmen.
6. **`SbgFischG/Bewirtschaftung.lean:160` `verstaendigungRechtzeitig`:** § 14 Abs 1: „zeitgerecht, mindestens aber drei Wochen“. 21 Tage sind nur notwendig; das Modell
   sagt sicher `ja`, obwohl „zeitgerecht“ mehr verlangen kann. Vorschlag: ab 21 Tagen Wertung `zeitgerecht`, darunter `nein`.
7. **`KtnFischG/Pacht.lean:150, 162` `pachtdauer_unbefristet`:** „Rechtsprechungssatz“, beweist aber nur die eigene Wahl `offen`. X02 nennt gerade die unbestimmte Dauer
   **mit jährlichem Kündigungsrecht** nicht zulässig. Vorschlag: Kündigungsrecht als Eingabe (dann `nein`, Analogie) oder den Satz nicht als Rechtsprechungssatz führen.
8. **`KtnFischG/Reviere.lean:116, 120`:** `eigenrevierA_personenzahl` zeigt nur 1 gleich 5, der Befund sagt „Mehrere Personen“ allgemein. Der Doc nennt `personen`
   „unbeachtet“, die Funktion liest ihn (`0 < personen`). Vorschlag: Satz für alle `p q > 0`, Doc berichtigen.
9. **Geltungsbeginn:** `KtnFischG.Bewirtschaftung` und `SbgFischG.Pacht` sagen, jede Funktion mit Datum gebe davor `none`; `grundeigentuemerDuerfenFangen` und
   `unterpachtDauerPasst` tun es nicht. Vorschlag: `abGeltung` oder Kopf (und Prüfblatt) einschränken.
10. **Klein:** `mitpaechterGeeignet [] = true` (unmögliche Eingabe). `bewilligungMoeglich`: Doc sagt „auszuschließen“, § 11 Abs 2 sagt „zu erwarten“, die Ziele des § 1 fehlen.
    `uebertretung46` setzt „erhebliche“ Änderung durch technische Maßnahmen voraus, ohne das als Annahme zu nennen.
11. **Prüfblatt, Einordnung:** Viele Zeilen „ohne Wirkung“ tragen dieselbe Begründung ohne Prüfung. K-FG §§ 25, 28 bis 32 haben gerechnete Regeln (modelliert in
    `KtnFischG.Eignung`), Sbg § 19 in `SbgFischG.Eignung`: richtig wäre „kein Ergebnis hier“.

## Prüfblatt-Stichproben

* K-FG § 44 (Betreten fremder Grundstücke): eigene Rechtsfolgen (Anmeldung bei eingefriedeten Grundstücken, Duldung): „ohne Wirkung“ trifft nicht; „nicht gerechnet“.
* K-FG § 25 (Kinder, Erlaubnisschein): „ohne Wirkung“ falsch, siehe Fund 11.
* Sbg § 13 (Benutzung von Grundstücken): Verständigung des Eigentümers vor Zufahrt, Haftung: eigene Regel, ebenfalls nicht bloß Organisation.
* Grenztage der Tabelle 4: aus dem Wortlaut nachvollzogen, gleiche Ergebnisse; Vorbehalte nur bei Funden 1 und 2. Die übrigen Fragen stimmen mit der eigenen Antwort überein.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 | `grundeigentuemerDuerfenFangen` liest `heute` in beiden Zweigen (vor dem Ablaufen `nein`, spätere Ausübung zählt nicht), mit Stichtag; Frage neu gefasst. |
| 2 | Die vier Höchstfristen und `karteFehlt` rechnen mit `rechtzeitigMitOderOhneVerschiebung`, je mit Wochenendfall. |
| 3 | Neu `stromNachParagraph24` (Bewilligung oder bewilligungsfrei nach § 24 Abs 6). |
| 4 | `genehmigungZuVersagen` zählt die Karte jedes Staates in einer eigenen Eingabe; Unterschied zu Abs 1 im Doc genannt. |
| 5 | `fangfaehigeFischeOhneGenehmigung` verlangt den Fischereiausübungsberechtigten; Frage angepasst. |
| 6 | `verstaendigungRechtzeitig`: ab 21 Tagen entscheidet die Wertung `zeitgerecht`. |
| 7 | Satz nicht mehr als Rechtsprechungssatz geführt; Lesart und Rechtssatz im Doc. |
| 8 | `eigenrevierA_personenzahl` für alle positiven Personenzahlen; Doc berichtigt. |
| 9 | Stichtag bei `grundeigentuemerDuerfenFangen`; Kopf nennt die Ausnahme `unterpachtDauerPasst`. |
| 10 | Leere Mitpächterliste `false`; Doc zu `bewilligungMoeglich` und `uebertretung46` berichtigt. |
| 11 | Prüfblatt: Einordnung der genannten Paragraphen berichtigt. |

Nach dem Review, aus der Zeit- und Kalenderprüfung: Die Vorankündigungsfristen (§ 14, § 24 Sbg) sind an freien Tagen `offen`;
Dauern und Karteijahre werden aus Daten statt aus ganzen Jahren oder Monaten gerechnet. Diese Änderungen hat der Reviewer nicht gelesen.
