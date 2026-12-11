# Semantisches Review vom 11. Dezember 2026: Geschworenen- und Schöffengesetz 1990 (GSchG), PR `gschg-schoeffen`

Reviewer: frischer Gegenleser (ein zweites Modell, GPT-5.5), nicht der Autor des Pakets. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, Abschnitte 2 und 3, und nach `AGENTS.md` Abschnitt 3 (Wertung und `offen`, „feststehend schlägt offen“, ehrliche Ergebnistypen, Rechtsprechungssatz gegen Quelle, Wortlauttreue, Befunde mit Annahmen) sowie `PLAN.md` („Wann ein Modul fertig ist“).

## Gegenstand

* `AustrianLawLean/GSchG/Berufung.lean` (Kopf, Definitionen, Sätze, Beispiele; 834 Zeilen)
* `AustrianLawLean/GSchG/Listen.lean` (Kopf, Definitionen, Sätze, Beispiele; 511 Zeilen)
* `AustrianLawLean/Fragen/Schoeffen.lean` (sechs Fragen)
* `AustrianLawLean/Faelle/Schoeffenbrief.lean` (Fall „Der Brief aus dem Gemeindeamt“)
* `stand.json` (GSchG-Einträge, § 1 bis § 5, § 6, § 10, § 13, § 14, § 15, § 16, § 19), `site/module.md` (zwei Module und ein Fall), `site/befunde.md` (ein Absatz)

## Werkzeuge und Prüfungen

* **Quellen:** Der Gesetzestext (RIS-Webseite, Fassung 11. 12. 2026, am selben Tag gespeichert) wurde vollständig gelesen. Die Fassung vom 1. 1. 2028 stimmt im Wortlaut überein (Vergleich ab „Langtitel“). Die Volltexte VwGH 99/10/0048 und 2000/19/0154, OGH 13 Os 61/09h, 15 Os 95/07w und 15 Os 45/04 sowie die Rechtssätze RS0119077, RS0122934, RS0114836, RS0059283 und VwGH 92/01/0049 wurden gelesen. Die StPO-Fassungen §§ 32 und 48 wurden gelesen. Das RIS wurde für dieses Review nicht erneut abgefragt.
* **Wortlaut:** Alle Gesetzeszitate in den Dateiköpfen von `Berufung.lean` und `Listen.lean` gegen den gespeicherten Gesetzestext verglichen. Alle Rechtssatz- und Entscheidungszitate in Anführungszeichen gegen die gespeicherten Volltexte verglichen (Ergebnis in Klasse 2).
* **Lean:** Eine Testdatei (`paket/tmp-review-gschg/Test.lean`, nach dem Review gelöscht) mit `lake env lean -M 2048` gegen die gebauten Oleans. Dabei: `verurteilungSchliesstAus 0 [{ rechtskraft := 0, lebenslang := true }]` ergibt `false`; `Vorbringen.beitrag ⟨2027,1,1⟩ (.alleinerziehend ⟨2013,1,2⟩ .nein)` ergibt `ja`; `massgeblicheDienstliste ⟨2006,12,15⟩ ⟨2007,4,16⟩` ergibt `(2007, 2)`; `auszulosen false 200 = 1`, `auszulosen false 199 = 0`. Die Oleans der Module und der beiden Fall- und Fragendateien sind vorhanden.
* **Zahlen und Daten:** Wochentage (15. 11. 2026 ist Sonntag, 13. 11. 2026 Freitag; 11. 1. 2027 ist Montag), Fristenläufe (10. 12. + 14 = 24. 12.; 12. 12. + 14 = 26. 12., Samstag und Feiertag, dann 28. 12.), Mindestzahlen § 13 Abs 5 (30 Tage: 72 bzw. 18 Personen; 71 und 17 genügen nicht), Vierfach-Satz, Sitzungsfristen (4. 3./5. 3., 3. 6./4. 6., 3. 9./4. 9. 2027) und die Altersgrenzen (1. 1. und 2. 1. 2002; 2. 1. 1962 bis 31. 12. 2028) nachgerechnet.
* **Nicht ausgeführt:** `verify/`-Skripte, `lake build` des Gesamtprojekts, Kernlogik-Gate.

## Gesamturteil

Die Kernaussagen zu den Altersgrenzen, zu § 2 Z 4 (Strafdrohung „mehr als sechs Monate“), zum Ausschluss durch Verdächtige, zu § 3, zu § 4 Z 1 und zu den Fristen in `Listen.lean` sind wortgetreu, und die Ungleichungen laufen in die behauptete Richtung. Kein Befund widerspricht dem Gesetz in einer Zahl oder einer Grenze, die im Modell auf das Ergebnis durchschlägt (Ausnahme: Klasse 1, Punkt 1.1, mitigiert).

Die Funde betreffen vor allem die Rechtsprechungsseite. Mehrere Rechtssätze und Befunde sagen mehr, als die Entscheidungen tragen: Der VwGH hat „generelle“ Befreiungen verneint und den Einzelfall offen gelassen; der OGH hat die gegenteilige Behauptung des Beschwerdeführers zurückgewiesen, dass das GSchG die Dienstliste nicht bestimme; ein Zitat ist nicht wörtlich. Die Lean-Funktion `verurteilungSchliesstAus` gibt für eine lebenslange Verurteilung das falsche Ergebnis, ist aber in den Ergebnissen des Moduls nur über eine unverbundene Tatsache (`Person.unbeschraenkteVerurteilung`) angeschlossen.

**Funde: Klasse 1: 1, Klasse 2: 7, Klasse 3: 6, Klasse 4: 7.**

## Geprüft ohne Fund

* **§ 1 Abs 2 (Altersgrenzen):** Die Lesart „am Anfang des 1. Jänner“ (`mindestalterErreicht`, `hoechstalterErreicht`) entspricht dem Befund für 1. 1. 2002 (25 am 1. 1. 2027) und 2. 1. 2002 (nicht). `alter_grenzen`, `alter_grenzen_scharf` und `alter_waehrend_der_dienstzeit` stimmen: Zwischen 1. 1. 2027 und 31. 12. 2028 ist der Bereich 25 bis 66 erreicht, und die Obergrenze 66 wird von einem am 2. 1. 1962 Geborenen am 31. 12. 2028 erreicht. Nachgerechnet, ob 67 oder 24 möglich ist: nein.
* **`lesart_nur_fuer_neujahr`:** Der Beweis zeigt, dass die beiden Lesarten nur bei einem 1. Jänner als Geburtstag abweichen. Die Befund-Formulierung „ändert ... nur für Personen, die am 1. Jänner geboren sind“ stimmt damit.
* **§ 2 Z 4:** Grenze 6 < m (strenge Grenze) richtig; Verdächtige nie ausgeschlossen; Privatanklage nicht ausgeschlossen. Die Zitate aus § 48 Abs 1 Z 1 bis 3 StPO stimmen.
* **§ 3 Z 1 bis 7:** Alle Stellungen richtig gegliedert; Z 6 (Bezirkshauptmannschaft) entspricht dem Volltext von 13 Os 61/09h („keineswegs um eine nachgeordnete Bundesdienststelle … sondern um eine erstinstanzliche Landesbehörde“).
* **§ 5 Abs 1 Satz 4 (`inAuslosung`):** Richtig. `berufbar_dann_in_auslosung` und das Gegenbeispiel `auslosung_nicht_hinreichend` (Richterin) stimmen.
* **`bewerte`, `berufbar_iff`, `feststehend_schlaegt_offen`:** Die Auswertung entspricht „feststehend schlägt offen“ (Tatsache vor Wertung), und `bewerte` gibt bei `ja` keinen Wert `berufbar` aus.
* **§ 4 Einleitung (zwei Jahre) und Z 2 (oder):** `befreiungsdauerZulaessig` (24 ja, 25 nein) und die Kleene-Verknüpfung „oder“ richtig. Z 1 vor Z 2 richtig, weil feststehend.
* **§ 15 Abs 2:** Der Antrag ist nur vor Beginn der Vernehmung zulässig (`enthebungsantrag`), und die Wertung wird nicht vorweg als `ja` gesetzt.
* **Zitate, die exakt stimmen:** § 1, § 2, § 3, § 4, § 5 Abs 1 Satz 4, § 15 Abs 2 (Berufung-Kopf); § 5 Abs 1 Satz 1, Abs 3, Abs 4, § 6, § 10 Abs 2, § 13 Abs 1 Satz 1 und 2, Abs 5, Abs 6 Satz 2, § 14 Abs 2 und 3, § 16 Abs 1 Satz 3, § 19 (Listen-Kopf); § 20 Abs 1 bis 1d (Stichtage vor 2017, Nicht-modelliert-Satz richtig); § 32 Abs 1 StPO (in Kraft seit 1. 8. 2026, BGBl. I Nr. 62/2026, wie im Kopf).
* **Rechtssätze und Zitate, die exakt stimmen:** OGH RS0119077 (Wortlaut „substantiierten Zweifeln“, „bloße Zweifel“); 13 Os 61/09h (Beisatz T1 und „willkürlich, also in sachlich unvertretbarer Weise“); 15 Os 45/04 (Datum 27. 5. 2004); 11 Os 151/16i als Fundstelle der RS0119077-Liste; 15 Os 95/07w (Datum 22. 11. 2007, Wortlaut „stets jene Dienstliste“, Zitat „dem GSchG gar keine ausdrückliche Regelung …“); VwGH 99/10/0048 X01 (Wortlaut „Auf § 4 Z 2 GSchG können sich etwa …“), X02, X03 (Wortlaut „keine geeignete Grundlage für eine generelle Befreiung iSd § 4 Z 2 GSchG“); VwGH 2000/19/0154 X01 („grundsätzlich von den Angehörigen aller Berufsgruppen ausgeübt werden soll“), X03, X04 („grundsätzlich auch einem Arzt selbst … zuzumuten“), X06, X07 („mangelnde Motivation“), und die Wiedergabe „Da sie nicht allein erziehend ist …“; VwGH 92/01/0049 X03; RS0114836 (Termini Haupt- und Ergänzungsliste gegen „Geschworene“ und „Ersatzgeschworene“ nach § 300 StPO).
* **Fristen in `Listen.lean`:** `auflage_grenzen` (1. bis 8. Juni genügt, 7. Juni nicht; Einspruch am 8. ja, 9. nein), `vorlage_grenze`, `sitzung_grenzen` (7. 12. ja, 8. 12. nein; 4. 3. ja, 5. 3. nein; 3. 6. ja, 4. 6. nein; 3. 9. ja, 4. 9. nein), `ladung_grenze`, `ordnungsstrafe_grenze` (100 000 Cent ja, 100 001 nein), `entscheidungsfrist_*` (2026: Freitag, 13. 11.; 16. 11. nach § 33 Abs 2 AVG).
* **Auslosung:** `auszulosen` mit Abrundung; 199 und 200 bzw. 99 und 100 Personen; Wien doppelt bis auf eine Person (`wien_doppelt`, Richtung richtig).
* **Dienstlisten:** `hauptdienstlisteSollErfuellt` (3·L·T ≤ 10·p entspricht „mindestens um die Hälfte mehr als erforderlich“); `geschworene_viermal` (äquivalent, nachgerechnet); `viermal_nicht_minimal`; `lesarten_hauptdienstliste` (Gleichheit bei Teilbarkeit durch fünf und das Gegenbeispiel 1 Tag Schöffengericht).
* **`heranziehungZulaessig`:** Fünf geplante Tage als Grenze, sechs nicht; die Ausnahme bei erschöpfter Jahresliste (§ 14 Abs 3 Satz 3 mit § 13 Abs 6 letzter Satz) richtig eingebaut.
* **Befreiung (VwGH-Sätze):** `vwgh_2000_19_0154` (Beruf und Betreuungskosten ohne Befreiung), `verworfen_keine_belastung` (jede Kombination der fünf Gründe ergibt nein, bei den verworfenen Gründen selbst richtig). `vwgh_99_10_0048_alleinerziehend`: Die Grenze am 14. Geburtstag (2. 1. 2013 befreit, 1. 1. 2013 offen) stimmt mit § 21 Abs 2 ABGB („vierzehnte Lebensjahr noch nicht vollendet“) bei Anfang-Lesart.
* **Fragen:** `frage_neujahrskind`, `frage_alleinerziehend` (Befund stimmt bis auf Klasse 2.4), `frage_aerztin` (drei Ausgänge `nichtBefreit`, `offen`, `offen`), `frage_neun_tage`.
* **Fall:** Zahlen (17 Ausgeloste, acht Tage Auflage, Einspruch am 5. Juni rechtzeitig, am 9. Juni nicht, Vorlage 28. 9., Frist 13. 11., Ladung 23. 12. rechtzeitig, 3 Tage geplant, 7 Diensttage, erstes Viertel 2027) gegen das Modell geprüft. Keine Namen von Privatpersonen; Beteiligte heißen nach Rollen.

## Die Funde

### Klasse 1: Falsches Ergebnis in einer Gesetzesfunktion

**1.1 Lebenslange Verurteilung wird als nicht ausschließend gerechnet** (`AustrianLawLean/GSchG/Berufung.lean`, `verurteilungSchliesstAus`, Zeile 226; Satz `kurze_strafe_schliesst_nicht_aus`, Zeile 688; Ursache in `AustrianLawLean/TilgG/Auskunft.lean`, `beschraenktBei`)

* *Problem:* `verurteilungSchliesstAus 0 [{ rechtskraft := 0, lebenslang := true }]` ergibt im Modell `false` („nicht ausgeschlossen“). Nach § 5 Abs 1 TilgG („Verurteilungen zu lebenslanger Freiheitsstrafe werden nicht getilgt“) ist die Auskunft nie beschränkt, also schließt die Verurteilung nach § 2 Z 3 GSchG aus. Das TilgG-Modul kennt diese Regel (`TilgG/Tilgungsfrist.lean`, `lebenslang_untilgbar`, Zeile 561), `TilgG/Auskunft.lean` (`beschraenktBei`, Zeile 485) aber nicht: Dort wird eine lebenslange Verurteilung mit 0 Tagen Freiheitsstrafe sofort beschränkt.
* *Befund:* Der Befund in `Berufung.lean` sagt „nicht lebenslang“ und der Docstring von `kurze_strafe_schliesst_nicht_aus` erwähnt das Problem. Trotzdem ist die Hypothese `_hl : v.lebenslang = false` im Beweis unbenutzt (der Beweis läuft über `kleine_strafe_sofort_beschraenkt`), und der Docstring sagt gleichzeitig „Die Annahme ist nötig“ und „Der Beweis braucht sie nicht“.
* *Auswirkung:* Die Funktion `verurteilungSchliesstAus` ist öffentlich und ist die Brücke zu § 2 Z 3. `Person` nimmt die Tatsache aber als eigenes Bool entgegen (Klasse 3.1), sodass `ergebnis` den Fehler nicht übernimmt. Der Befund ist also nicht falsch, die Funktion aber schon.
* *Vorschlag:* In `TilgG/Auskunft.lean` `beschraenktBei` die lebenslange Verurteilung als untilgbar behandeln (nie beschränkt), oder kurzfristig in `verurteilungSchliesstAus` `v.lebenslang || …` schreiben. Danach `kurze_strafe_schliesst_nicht_aus` ohne unbenutzte Hypothese formulieren oder die Hypothese in der Aussage führen, und den Docstring auf den einen Satz kürzen: „Die Funktion ist für lebenslange Strafen nicht anwendbar; siehe TilgG-Befund.“ Den Test `verurteilungSchliesstAus … lebenslang := true = true` ergänzen. Die Änderung in `TilgG` gehört in dessen eigenen Commit (das TilgG-Modul ist nicht Teil dieses PR).

### Klasse 2: Behauptung oder Zitat stärker als die Quelle; falsch zugeschriebene Quelle

**2.1 OGH RS0122934: „Das Gesetz sagt nicht, welche Dienstliste gilt“ ist die Behauptung des Beschwerdeführers, nicht des OGH** (`AustrianLawLean/GSchG/Listen.lean`, Rechtssatz-Docstring von `rs0122934_beginn_entscheidet`, Zeile 450 bis 454; Satz Zeile 455; Befund-Absatz „Rechtsprechung“ im Dateikopf)

* *Problem:* Der Docstring nennt als Rechtssatz des OGH: „Das Gesetz sagt nicht, welche von mehreren Dienstlisten gilt …“. Im Volltext 15 Os 95/07w sagt der Beschwerdeführer genau das („dem GSchG gar keine ausdrückliche Regelung zu entnehmen sei, welche von mehreren Dienstlisten heranzuziehen sei“). Der OGH widerspricht dem: „Denn sowohl aus § 13 Abs 5 erster Satz wie auch aus § 14 Abs 3 zweiter Satz GSchG ergibt sich, dass die Geltungsdauer der Dienstliste stets mit der Tätigkeit des Laienrichters korreliert.“ Das Gesetz regelt die Frage also nach Ansicht des OGH (aus dem Zusammenhang), und der Satz im Docstring stellt es falsch dar.
* *Auswirkung:* Die Lean-Aussage (Beginn der Hauptverhandlung bestimmt die Liste) ist richtig und stützt sich auf die richtige Stelle. Nur die Zuschreibung ist falsch, und das Wort „Gesetz sagt nicht“ wird vom Modell als Lesart ausgegeben, die der OGH verworfen hat.
* *Vorschlag:* Docstring so fassen: „Der Beschwerdeführer hatte geltend gemacht, dem GSchG sei nicht zu entnehmen, welche Dienstliste gilt. Der OGH leitet aus § 13 Abs 5 Satz 1 und § 14 Abs 3 Satz 2 GSchG ab, dass die Dienstliste stets mit der Tätigkeit der Laienrichter korreliert; für die Berufung gilt die Liste des Beginns der Hauptverhandlung.“ Die Zeile „Allgemein hängt die Liste nicht vom Anfall ab“ als Modellfolgerung aus „stets“ kennzeichnen.

**2.2 Zitat im Dateikopf von `Berufung.lean` ist nicht wörtlich: VwGH 2000/19/0154 X05** (`AustrianLawLean/GSchG/Berufung.lean`, Dateikopf, Abschnitt „Rechtsprechung“, Punkt VwGH 19. 12. 2000)

* *Problem:* Der Kopf zitiert in Anführungszeichen: „Angesichts des relativ geringen Umfanges der Inanspruchnahme von Schöffen und Geschworenen in zeitlicher Hinsicht handelt es sich bei allenfalls anfallenden Betreuungskosten (für Kinder) nicht um eine unverhältnismäßige wirtschaftliche Belastung.“ Im Volltext steht: „Angesichts des dargelegten relativ geringen Umfanges der Inanspruchnahme von Schöffen und Geschworenen in zeitlicher Hinsicht kann aber auch diesbezüglich nicht davon die Rede sein, dass es sich bei den allenfalls anfallenden Betreuungskosten um eine unverhältnismäßige wirtschaftliche Belastung handelt.“
* *Auswirkung:* Der Inhalt stimmt im Kern, aber die Anführungszeichen versprechen Wortlaut.
* *Vorschlag:* Wörtlich zitieren (mit „dargelegten“ und dem Nebensatz „kann aber auch diesbezüglich nicht davon die Rede sein, dass …“), oder die Passage ohne Anführungszeichen paraphrasieren.

**2.3 „Befreit nicht“ für Auslandsaufenthalt: der VwGH sagt nur „keine generelle Befreiung“ und lässt den Einzelfall offen** (`AustrianLawLean/GSchG/Berufung.lean`, `vwgh_99_10_0048_ausland`, Zeile 763 bis 766; Befund „Beruf, Betreuungskosten, Ausland und fehlende Lust befreien nicht“ im Abschnitt „Befunde“ von `Berufung.lean`; `site/befunde.md`, GSchG-Absatz: „Nach dem VwGH befreien Beruf, Kosten der Kinderbetreuung, ein privater Auslandsaufenthalt oder fehlende Motivation nicht“)

* *Problem:* Der Volltext 99/10/0048 X03 lautet: das Vorbringen „stellt keine geeignete Grundlage für eine generelle Befreiung iSd § 4 Z 2 GSchG dar“, und unmittelbar anschließend: „Einer sofortigen Rückreise aus dem Ausland mag im Einzelfall ein unabwendbares Hin[dernis] …“. Der Satz verneint also nur die generelle Befreiung aus dieser Begründung; der Einzelfall ist ausdrücklich offen. Der Docstring („Wer … privat im Ausland verbringt, ist deshalb nicht zu befreien“) und der Befund („befreien nicht“) gehen weiter.
* *Auswirkung:* Das Modell gibt `.auslandsaufenthalt` als `nein` zur Belastung (richtig als Lesart für die Belastung allein), aber die Prosa sagt „nicht zu befreien“ als Ergebnis.
* *Vorschlag:* Docstring und Befund auf „trägt für sich allein keine generelle Befreiung (VwGH 99/10/0048 X03: „keine geeignete Grundlage für eine generelle Befreiung“; der Einzelfall bleibt offen)“ umstellen. Im Befund das Wort „befreien nicht“ durch „tragen für sich allein keine Befreiung“ ersetzen. Die gleiche Einschränkung in `site/befunde.md`.

**2.4 „Allein erziehend ist auf Antrag zu befreien“ als Rechtsprechungssatz bezeichnet, die Quelle sagt „können sich berufen“** (`AustrianLawLean/GSchG/Berufung.lean`, Docstring und Satz `vwgh_99_10_0048_alleinerziehend`, Zeile 768 bis 782; Befund „allein Erziehen mit einem unmündigen Kind ohne Hilfe schon (`vwgh_99_10_0048_alleinerziehend`)“; `site/befunde.md`; `AustrianLawLean/Fragen/Schoeffen.lean`, `frage_alleinerziehend`; `AustrianLawLean/Faelle/Schoeffenbrief.lean`, `fall_pflegerin`)

* *Problem:* Die Quelle (VwGH 99/10/0048 X01, Rechtssatz) sagt: „Auf § 4 Z 2 GSchG können sich etwa … allein erziehende Elternteile berufen, die unmündige Kinder zu betreuen haben, ohne auf ausreichende Unterstützung von dritter Seite zurückgreifen zu können.“ Das ist eine Aussage über die Berufbarkeit, und sie steht im Fall eines Mannes, der sich im Ausland aufhält; der VwGH hat über einen allein erziehenden Elternteil nicht entschieden. Das Lean-Ergebnis `.befreit` und die Unmündigkeitsgrenze folgen aus der Modellierung (`Vorbringen.beitrag`, Zeile 407 bis 418: Belastung `ja`), nicht aus der Entscheidung. Der Docstring sagt zwar „Anwendung“, der Satz ist aber als „Rechtsprechungssatz“ bezeichnet, und der Befund formuliert es als Feststellung des VwGH.
* *Auswirkung:* Die Befund-Aussage „ist auf Antrag zu befreien“ gilt nur unter der Lesart „Berufung auf die Materialien = unverhältnismäßige Belastung“. Das steht zwar in den Annahmen des Befunds (Punkt 4), der Befund selbst aber nicht.
* *Vorschlag:* Den Satz als `Anwendung der Materialien` (ohne Rechtsprechungssatz) bezeichnen, Name `vwgh_99_10_0048_alleinerziehend` unverändert lassen oder in `materialien_alleinerziehend` umbenennen. Im Befund: „Nach den Materialien, die VwGH 99/10/0048 X01 wiedergibt, können sich allein erziehende Elternteile ohne Unterstützung auf die Belastung berufen; das Modell liest das als Belastung (Lesart).“ Die Antwort in `frage_alleinerziehend` (Wort „können sich … berufen“) ist schon richtig und kann als Vorlage dienen.

**2.5 Fragen-Antwort „Droht mir Haft?“ mit „Nein“ beantwortet; das Modell prüft nur die Umwandlung in eine Ersatzfreiheitsstrafe** (`AustrianLawLean/Fragen/Schoeffen.lean`, `frage_ordnungsstrafe`, Zeile 62 bis 66; Satz `beiUneinbringlichkeit` in `Listen.lean`)

* *Problem:* Die Antwort lautet „Nein, eine Ersatzfreiheitsstrafe gibt es nicht (§ 16 Abs 1 Satz 3 GSchG)“, und die Frage war „Droht mir Haft“. § 16 Abs 1 Satz 3 schließt nur die Umwandlung der Geldstrafe in eine Ersatzfreiheitsstrafe aus. Welche andere Folge die Nichtzahlung hat, steht nicht im Gesetz und ist nicht modelliert. Der Theorem-Teil `beiUneinbringlichkeit = .keineUmwandlung` ist eine Konstante (`def beiUneinbringlichkeit : Uneinbringlich := .keineUmwandlung`), also kein Beleg.
* *Vorschlag:* Antwort: „Eine Umwandlung in eine Ersatzfreiheitsstrafe findet nicht statt (§ 16 Abs 1 Satz 3 GSchG). Ob und welche andere Folge eine nicht bezahlte Ordnungsstrafe hat, ist im Modell nicht erfasst.“ Im Docstring von `beiUneinbringlichkeit` die Konstante als Wiedergabe des Satzes kennzeichnen (nicht als Befund).

**2.6 Drei Quellen im Docstring ungeprüft übernommen: VwGH 95/08/0240 und RS0103987 (OGH zum JGG)** (`AustrianLawLean/GSchG/Berufung.lean`, Docstring `mindestalterErreicht`, Zeile 184 bis 186; Docstring `lesart_nur_fuer_neujahr`, Zeile 480 bis 482)

* *Problem:* Beide Quellen werden genannt, sind aber in diesem Quellenbestand nicht gespeichert und in diesem Review nicht gelesen. Die Lesart selbst ist durch § 903 Satz 1 ABGB (Anfang) und die Parallele in `PStG/Urkunden.lean` konsistent; die Zuschreibung „wie VwGH 95/08/0240“ und „die Regel des OGH zum JGG, RS0103987“ ist nicht belegt.
* *Vorschlag:* Im RIS nachlesen (Fundstelle, Wortlaut) und im Dateikopf unter „Rechtsprechung“ eintragen, oder die Nennung streichen und nur „Lesart (§ 903 Satz 1 ABGB)“ schreiben. Bis dahin im Docstring „(nicht gelesen)“ ergänzen.

**2.7 RS0122934 ist für die Fortsetzungspflicht nicht zitiert, sondern nur für die Dienstliste** (`AustrianLawLean/GSchG/Listen.lean`, Befund „Fünf Tage begrenzen die Heranziehung …“, Abschnitt „Befunde“, und Satz `jahreswechsel`)

* *Problem:* Der Befund sagt: „aber eine begonnene Verhandlung ist bis zum Urteil fortzusetzen, auch über den Jahreswechsel und mit der Dienstliste ihres Beginns (RS0122934)“. Die Fortsetzungspflicht stammt aus § 14 Abs 3 Satz 2 GSchG (das Gesetz) und ist im OGH-Volltext nicht Gegenstand; RS0122934 betrifft nur die Dienstliste. Die Klammer verteilt die Quelle falsch.
* *Vorschlag:* Den Befund in zwei Teile trennen: „eine begonnene Verhandlung ist bis zum Urteil fortzusetzen (§ 14 Abs 3 Satz 2 GSchG), auch über den Jahreswechsel; die Dienstliste bestimmt der Beginn der Hauptverhandlung (RS0122934).“

### Klasse 3: Überzogene Behauptung, fehlende Grenze, unmarkierte Lesart

**3.1 Die Tatsache „unbeschränkte Verurteilung“ ist nicht an das Modell der Auskunft gebunden** (`AustrianLawLean/GSchG/Berufung.lean`, `structure Person`, Feld `unbeschraenkteVerurteilung : Bool`, Zeile 266; Annahme (3) im Befund)

* *Problem:* Die Person nimmt die Verurteilungen nur als ein Bool. Nichts verbindet es mit `verurteilungSchliesstAus`. Eine Person mit einer 2-Monats-Verurteilung kann `unbeschraenkteVerurteilung := true` setzen; das Modell sagt dann „ausgeschlossen“, obwohl der Befund für genau diese Strafe „schließt nie aus“ sagt.
* *Vorschlag:* `Person` die Verurteilungen (`List TilgG.Tilgungsfrist.Verurteilung`) und den Monat `jetzt` übergeben lassen; `hindernisse` rechnet dann `verurteilungSchliesstAus jetzt vs`. Alternativ den Befund so fassen, dass die Eingabe Ergebnis einer Rechnung sein muss, und einen Satz ergänzen, der die Verbindung prüft.

**3.2 Die Befreiung gilt bis zu zwei Jahre, das Unmündigkeits-Stichtag nur für 1. 1. 2027** (`AustrianLawLean/GSchG/Berufung.lean`, Docstring `vwgh_99_10_0048_alleinerziehend`, Zeile 768 bis 782, und Befund (4) „Der Stichtag für die Unmündigkeit ist ein Parameter“)

* *Problem:* Die Befreiung nach § 4 Einleitung gilt „für einen Zeitraum von höchstens zwei Jahren“. Das Modell prüft die Unmündigkeit nur am 1. 1. 2027. Ein am 2. 1. 2013 geborenes Kind (vom Satz selbst als „befreit“ eingestuft) ist ab 2. 1. 2027 nicht mehr unmündig; die Befreiung für 2027 und 2028 hat dann keinen Grund mehr nach der Materialie, die die Lean-Grenze trägt. Der Befund sagt das nicht.
* *Vorschlag:* Im Befund ergänzen: „Die Befreiung gilt für die Dauer der Jahreslisten; ein Kind, das in dieser Zeit 14 wird, trägt die Befreiung nicht mehr. Das Modell prüft nur den Stichtag.“ Optional einen Satz `befreit_bis_14` oder einen zweiten Stichtag hinzufügen.

**3.3 „Verworfen“ und „gleich wie viele es sind“ gehen über die Quellen hinaus** (`AustrianLawLean/GSchG/Berufung.lean`, `Vorbringen.verworfen`, Zeile 423; `verworfen_keine_belastung`, Zeile 746 bis 754; Docstring „Ein Vorbringen, das nach der Rechtsprechung des VwGH für sich allein keine unverhältnismäßige Belastung ist.“)

* *Problem:* (a) Der VwGH hat das Vorbringen „Beruf“ nicht verworfen, sondern festgestellt, dass Ärzte und andere Berufstätige grundsätzlich zumutbar belastet sind (2000/19/0154 X04) und dass die Mitarbeit einer Ersatzkraft zu prüfen ist; „verworfen“ ist eine Zusammenfassung. (b) Der Satz „gleich wie viele es sind“ (Kumulation mehrerer verworfener Gründe) hat im VwGH-Text keine Entsprechung. Er ist Modellfolgerung, aber der Rechtssatz trägt die Überschrift „Rechtsprechungssatz“.
* *Vorschlag:* Den Rechtssatz als „Rechtsprechungssatz (Einzelgründe)“ und die Kumulation als „Lesart“ führen. Den Docstring von `Vorbringen.verworfen` mit „nach der Rechtsprechung für sich allein nicht ausreichend (Beruf: grundsätzlich zumutbar, X04)“ wiedergeben.

**3.4 Befund-Überschrift „Ärztin zu sein befreit nicht“ ist zu allgemein** (`site/befunde.md`, GSchG-Absatz, Überschrift; `AustrianLawLean/Fragen/Schoeffen.lean`, `frage_aerztin`)

* *Problem:* Der VwGH sagt: einem Arzt selbst ist die Ausübung „grundsätzlich … zuzumuten“ (X04). Die Frage-Antwort des Moduls sagt das richtig („nicht schon wegen des Berufs“). Die Überschrift im Befund lässt die Einschränkung („allein“, „grundsätzlich“) weg, und sie widerspricht nicht dem Modell, weil dort die `unverzichtbar`-Lage offen bleibt.
* *Vorschlag:* Überschrift „Ärztin zu sein befreit für sich allein nicht.“

**3.5 „Bedienstete einer Bezirkshauptmannschaft fallen nicht unter Z 6“ ist ein Schluss des Modells** (`AustrianLawLean/GSchG/Berufung.lean`, Docstring von `Stellung.innenOderJustiz`, Zeile 246 bis 248)

* *Problem:* 13 Os 61/09h sagt, die Bezirkshauptmannschaft sei keine „nachgeordnete Bundesdienststelle … iSd § 3 Z 6“, sondern eine Landesbehörde. Dass ihre Bediensteten deshalb nicht unter Z 6 fallen, folgt daraus, ist aber nicht die Aussage des OGH und nicht als Lesart markiert.
* *Vorschlag:* „Der OGH sieht die Bezirkshauptmannschaft nicht als Bundesdienststelle iSd § 3 Z 6 (13 Os 61/09h); daraus folgt im Modell, dass ihre Bediensteten nicht unter Z 6 fallen (Schluss des Modells).“

**3.6 Der Fall setzt Staatsbürgerschaft und Hauptwohnsitz des Bankangestellten voraus, ohne sie zu nennen** (`AustrianLawLean/Faelle/Schoeffenbrief.lean`, Sachverhalt und `bankangestellter`, `fall_bankangestellter`, Zeile 37 bis 40 und 91)

* *Problem:* Der Sachverhalt nennt für den Bankangestellten nur Geburtsdatum und Einspruch. Das Ergebnis „berufbar“ setzt aber österreichische Staatsbürgerschaft und Hauptwohnsitz im Inland voraus (`{ pflegerin with geburt := … }` erbt beides als `true`). Das ist eine unmarkierte Annahme im Fall.
* *Vorschlag:* Im Sachverhalt „österreichischer Staatsbürger mit Hauptwohnsitz in der Gemeinde“ ergänzen.

### Klasse 4: Wortlaut, Kleinigkeiten

**4.1 Hypothese `_hl` in `kurze_strafe_schliesst_nicht_aus` widersprüchlich beschrieben** (`AustrianLawLean/GSchG/Berufung.lean`, Zeile 683 bis 688). Der Docstring sagt „Die Annahme ist nötig“ und „Der Beweis braucht sie nicht“. Das ist richtig, aber verwirrend. Umformulieren: „Die Hypothese ist für die Rechtslage nötig (siehe Klasse 1.1); der Beweis braucht sie nicht.“

**4.2 Antwort „am 1. Jänner 2027 ist die Person noch 64“ nicht bewiesen** (`AustrianLawLean/Fragen/Schoeffen.lean`, `frage_vierundsechzig`, Zeile 25 bis 29). Der Satz prüft nur `alterPasst` und das Lebensalter am 31. 12. 2028. Ergänzen: `Grundlagen.Datum.lebensalter ⟨1962, 3, 10⟩ ⟨2027, 1, 1⟩ = 64`.

**4.3 Dateikopf `Berufung.lean`: „eine künftige Fassung ist nicht kundgemacht“ ist nicht belegt.** Der gespeicherte Stand zeigt nur die Fassung vom 1. 1. 2028 mit gleichem Text, nicht die Abwesenheit einer Kundmachung. Umformulieren: „Im RIS-Abruf vom 11. 12. 2026 ist die Fassung vom 1. 1. 2028 textgleich.“

**4.4 Docstring `enthebungsantrag_frist`** (`AustrianLawLean/GSchG/Berufung.lean`, Zeile 790 bis 793): „ist nie begründet, gleich wie gewichtig die Umstände sind (feststehend schlägt offen)“. Die Klammer passt nicht zu einem Antrag, dessen Frist abgelaufen ist; streichen oder „(die Frist steht als Tatsache fest)“ schreiben.

**4.5 Docstring `vorlageRechtzeitig`** (`AustrianLawLean/GSchG/Listen.lean`, Zeile 179 bis 181): Der Zeilenumbruch mitten im Zitat („der Auslosung vor („Spätestens im September des Jahres der Auslosung“). `d` ist der Tag der Vorlage.“) ist unschön; das Zitat einmal sauber zeilenumbrechen.

**4.6 Fall „Der Brief aus dem Gemeindeamt“: Parameter `tageBisher` passt nicht zum Sachverhalt** (`AustrianLawLean/Faelle/Schoeffenbrief.lean`, `fall_verhandlung`, `Listen.mussFortsetzen true false false 5`). Der Sachverhalt hat sieben Diensttage; der Parameter ist unbenutzt, sollte aber mit dem Fall übereinstimmen: `7`.

**4.7 Frage „Droht mir Haft“ und der Satz `beiUneinbringlichkeit`** siehe Klasse 2.5 (Konstante als Beleg). Eine weitere Kleinigkeit: der Docstring von `frage_ordnungsstrafe` nennt den 24. Dezember „nach der StPO kein freier Tag“, was zutrifft (§ 84 Abs 1 Z 5 StPO nennt keine Feiertage außer gesetzlichen Feiertagen und Karfreitag); der Hinweis ist aber an dieser Stelle überflüssig.

## Hinweise (keine Funde, nicht gezählt)

* **TilgG-Modul:** Der Fehler aus 1.1 liegt in `AustrianLawLean/TilgG/Auskunft.lean`, nicht in diesem PR. Es lohnt sich, ihn im TilgG-Modul zu beheben, bevor GSchG darauf aufbaut.
* **Lesart Fortsetzungstage (Listen, Annahme 3):** Die Lesart, dass Fortsetzungstage nicht zu den fünf Tagen des § 14 Abs 3 Satz 1 zählen, ist gekennzeichnet und mit dem VwGH-Wort „grundsätzlich“ begründet. Sie ist vertretbar; der Befund sollte sie nicht als Ergebnis formulieren. Die Antwort „Ja“ in `frage_neun_tage` ist durch § 14 Abs 3 Satz 2 („verpflichtet“) gedeckt.
* **Zu erfassende Quellen:** VwGH 92/01/0049 wird in `Listen.lean` zitiert, aber der Datenschutz ist nicht modelliert; der Befund dazu steht richtig unter „Nicht modelliert“.
* **NOR-Nummern:** Die Nummern in den Dateiköpfen und in `stand.json` sind in den gespeicherten Seiten nicht sichtbar (die Seiten enthalten keine NOR-Angaben); sie kamen über den API-Abruf und wurden hier nicht nachgeprüft.

## Erledigung

Jeder Fund wurde zuerst gegen Code und Quelle geprüft.

| Fund | Erledigung |
|---|---|
| 1.1 | Behoben in `GSchG/Berufung.lean`: `verurteilungSchliesstAus` schließt bei lebenslanger Strafe aus (§ 5 Abs 1 TilgG), Docstring nennt den Grund; neuer Satz `lebenslang_schliesst_aus` mit Beispiel; die Annahme in `kurze_strafe_schliesst_nicht_aus` wird jetzt im Beweis gebraucht. `TilgG/Auskunft.lean` bleibt unverändert (nicht Teil dieses Beitrags). |
| 2.1 | Behoben: Docstring von `rs0122934_beginn_entscheidet` gibt die Behauptung als die des Beschwerdeführers wieder und die Ableitung des OGH aus § 13 Abs 5 Satz 1 und § 14 Abs 3 Satz 2. |
| 2.2 | Nicht geändert, kein Fehler: Das Zitat ist der Wortlaut des Rechtssatzes X05 (ECLI:AT:VWGH:2000:2000190154.X05), nicht des Volltexts; der Kopf nennt es als „X05:“. |
| 2.3 | Behoben: `vwgh_99_10_0048_ausland`, Befund im Kopf und `site/befunde.md` sagen „keine geeignete Grundlage für eine generelle Befreiung“; der Kopf zitiert den Verweis des VwGH auf § 16 Abs 1 für den Einzelfall. |
| 2.4 | Behoben: `vwgh_99_10_0048_alleinerziehend` heißt jetzt „Anwendung (Materialien, wiedergegeben in VwGH 99/10/0048 X01; kein Rechtsprechungssatz)“, mit „können sich berufen“; ebenso Kopf, Befund, `site/befunde.md`, `frage_alleinerziehend` und der Fall. |
| 2.5 | Behoben: Antwort in `frage_ordnungsstrafe` zitiert § 16 Abs 1 Satz 3 wörtlich und sagt, dass andere Folgen nicht modelliert sind; die Konstante ist als Wiedergabe genannt. |
| 2.6 | Behoben: Die Docstrings verweisen auf die Module, in denen die Entscheidungen gelesen und belegt sind (`Grundlagen.Lebensalter` für VwGH 95/08/0240, `JGG/Strafmuendigkeit.lean` für RS0103987), und sagen, dass sie hier nicht eigens gelesen sind. |
| 2.7 | Behoben: Befund in `GSchG/Listen.lean` trennt § 14 Abs 3 Satz 2 (Fortsetzung) und RS0122934 (Dienstliste). |
| 3.1 | Nicht geändert, offengelegt: In der `Person` ist die Verurteilung eine Tatsache (Annahme 3); der Befund nennt jetzt ausdrücklich, dass „kurze Strafen schließen nicht aus“ für die Funktion `verurteilungSchliesstAus` gilt. Das Feld durch eine Liste zu ersetzen, würde die Prüfung an das TilgG-Modell binden; das ist ein späterer Ausbau. |
| 3.2 | Behoben: Der Stichtag der Unmündigkeit ist in den Beispielen das Ende der zwei Jahre (31. 12. 2028), gestützt auf die Materialien zu § 8 („im wesentlichen während der gesamten Amtsperiode“, wiedergegeben in LVwG Steiermark 13. 11. 2024, LVwG 41.39-4300/2024); Grenze jetzt 1. 1. 2015 (befreit) gegen 31. 12. 2014 (offen). |
| 3.3 | Behoben: `verworfen_keine_belastung` heißt „Satz (Lesart; je Grund VwGH …)“, die Häufung ist als Lesart gekennzeichnet, mit dem Hinweis, dass in 2000/19/0154 zwei Gründe zusammen nicht genügten. |
| 3.4 | Behoben: Überschrift in `site/befunde.md` „befreit für sich allein nicht“. |
| 3.5 | Behoben: Docstring von `Stellung.innenOderJustiz` nennt den Schluss als Schluss. |
| 3.6 | Behoben: Sachverhalt des Falls nennt Staatsbürgerschaft, Hauptwohnsitz und fehlende Verurteilung des Bankangestellten. |
| 4.1 | Behoben mit 1.1. |
| 4.2 | Behoben: `frage_vierundsechzig` beweist auch das Alter 64 am 1. 1. 2027. |
| 4.3 | Behoben: „eine abweichende künftige Fassung war im RIS am 11. Dezember 2026 nicht zu sehen“ (beide Module). |
| 4.4 | Behoben: Docstring von `enthebungsantrag_frist` („die Frist ist eine Tatsache und wird vor der Wertung geprüft“). |
| 4.5 | Behoben: Docstring von `vorlageRechtzeitig` neu umbrochen. |
| 4.6 | Behoben: `fall_verhandlung` mit sieben Tagen. |
| 4.7 | Behoben mit 2.5; der Hinweis zum 24. Dezember bleibt, weil er das Ergebnis der Frist erklärt. |

Zusätzlich, aus der Abfrage der Landesverwaltungsgerichte (26 Entscheidungstexte zum GSchG, gelesen): ein Abschnitt im Kopf von
`GSchG/Berufung.lean` (Quelle, kein Rechtsprechungssatz) und eine Spannung (Art: Gerichte) zur Frage, ob ein berufstätiger
Elternteil im Haushalt ausreichende Unterstützung ist; das Modell lässt sie als Wertung.

Keine Rechtsauskunft. Siehe README.
