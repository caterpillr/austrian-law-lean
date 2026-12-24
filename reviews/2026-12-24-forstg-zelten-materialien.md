# Semantische Gegenprüfung: § 33 ForstG, Materialien zum Zelten in Flächen des Abs 2 (Issue #138)

Stand 24. 12. 2026. Gegenstand: der neue Punkt ‚Materialien zu Abs 2 und 3‘ im Modulkopf von
`AustrianLawLean/ForstG/Betreten.lean` (nur Dokumentation). Geprüft gegen § 33 ForstG (`NOR12132163`), ErläutRV 1266 BlgNR
XIII. GP (Seitenbilder: Gesetzestext S. 14, Einleitung zum Unterabschnitt III/C S. 94 f, Zu § 35 S. 96; übrige Stellen
im OCR-Text gesucht) und AB 1677 BlgNR XIII. GP (Seite 2 als Bild, Rest im OCR-Text gesucht). Zuerst wurden die Quellen ohne
die Änderung gelesen, dann verglichen. Materialien späterer Novellen und Rechtsprechung wurden nicht gelesen. Keine
Rechtsauskunft.

## Eigene Einschätzung vor dem Vergleich

Die Materialien entscheiden die Frage nicht.

* **Für ‚Abs 2 geht vor‘:** Der Grund für die Ausnahme ist der Schutz der Fläche und der Besucher. Kulturen sind durch
  Waldbrand und Lagern stärker gefährdet (S. 96), Betriebsstätten sind Stätten dauernder forstlicher Arbeit (S. 96), und
  S. 95 nennt Gefahren für Besucher aus forstlichen Arbeiten. Diese Gründe fallen mit einer Zustimmung nicht weg.
* **Für ‚die Zustimmung hilft‘:** Abs 2 wird als Ausnahme vom allgemeinen Betretungsrecht und von der Duldungspflicht des
  Abs 1 erklärt (S. 95, S. 96). Schäden werden ‚in Auswirkung der Waldöffnung‘ befürchtet. Abs 3 betrifft Erholung über die
  generelle Berechtigung des Abs 1 hinaus und überlässt sie dem Eigentümer (S. 96).
* **Ohne Gewicht:** AB 1677 erläutert zu § 33 nur Abs 3 (kommerzielle Veranstaltungen). Die ‚Sperre‘ kraft Gesetzes steht in
  einem Satz über die Kennzeichnung.

## Verifizierte Teile (ohne Befund)

* Alle wörtlichen Stellen in ‚…‘ stimmen mit dem Seitenbild überein, ebenso die Überschrift ‚Zu § 35 (Arten der Benützung)‘
  und die Seite 96.
* § 35 des Entwurfs entspricht dem heutigen § 33. Lit c galt im Entwurf bis zwei Meter. Die Ausschussfassung hat in Abs 3
  ‚Lagern über den Tag hinaus‘. Der Ausschussbericht erläutert von § 33 nur Abs 3.
* Die Aussage, dass die Vorlage die Frage nicht ausdrücklich entscheidet, trägt.
* Der neue Punkt widerspricht dem übrigen Modulkopf nicht. ‚Abs 2 geht vor‘ bleibt Modellannahme.

## Befunde nach Schweregrad

### Klasse 1 — Falsche Aussagen

Keine Funde.

### Klasse 2 — Direkte sachliche Widersprüche

Keine Funde.

### Klasse 3 — Fehlendes oder über die Quelle hinaus

1. **Die Einleitung zum Unterabschnitt fehlt** (`AustrianLawLean/ForstG/Betreten.lean`, Punkt ‚Materialien zu Abs 2 und 3‘). S. 95 sagt zur
   Frage mehr als die angeführte Satzhälfte: ‚Ausgenommen von dem allgemeinen Betretungsrecht sollen nur Waldflächen bleiben,
   die, wie etwa Aufforstungsflächen, in Auswirkung der Waldöffnung möglichen Schädigungen ausgesetzt wären, weiters jene
   Waldteile, in denen für den Waldbesucher aus forstlichen Arbeiten Gefahren entstehen können, und schließlich Waldflächen,
   die sich der Eigentümer für Sonderzwecke vorbehält‘. Die Stelle wirkt in beide Richtungen (Ausnahme vom allgemeinen Recht;
   Schutzzweck einschließlich der Gefahr für Besucher). Die Gefahr für Besucher, das stärkste Argument für die
   Betriebsstätten der lit b, kommt in der Zusammenfassung nicht vor. Vorschlag: die Stelle mit S. 95 aufnehmen und beiden
   Lesarten zuordnen.
2. **Das Gegenargument aus Abs 3 reicht weiter als der Satz.** Zitiert ist, die Entscheidung sei ‚dem freien Verfügungsrecht
   des Waldeigentümers zu überlassen‘. Im Original geht es um ‚die Entscheidung über diese besonderen Arten der
   Waldbenützung‘, also um Nutzungsarten, nicht um Flächen. Zu den Flächen des Abs 2 sagt der Satz nichts. Vorschlag: die
   Worte ‚über diese besonderen Arten der Waldbenützung‘ mitzitieren und dazuschreiben, dass der Satz die Flächen des Abs 2
   nicht erwähnt.

### Klasse 4 — Text

3. **‚Sperre‘ ohne Zusammenhang.** Der Satz, aus dem ‚kraft Gesetzes vorgesehenen Sperre‘ stammt, begründet nur, dass keine
   Kennzeichnung nötig ist (heute § 34 Abs 5 Satz 2). Als Argument für ‚Abs 2 geht vor‘ ist er schwach. Vorschlag: ‚beim
   Verzicht auf die Kennzeichnung‘ ergänzen. Die Vorlage nennt dort ‚lit. b‘, meint nach ihrem eigenen Gesetzestext aber
   lit c.
4. **‚Ältere Fassung‘ ungenau.** Auch der Entwurf selbst hat ‚Lagern über den Tag hinaus‘ (S. 14), nicht nur der Ausschuss.
   Die Ausschussfassung hat in lit c schon drei Meter; die zwei Meter betreffen nur die Regierungsvorlage.
5. **Umfang der Suche.** Gelesen ist nur die Stammfassung. Der Punkt sollte sagen, dass Materialien späterer Novellen zu
   § 33 nicht gelesen sind, damit ‚teilweise‘ zu Issue #138 verständlich bleibt.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 3, Einleitung zum Unterabschnitt, S. 95, fehlt) | Stelle wörtlich aufgenommen (gegen das Seitenbild geprüft), Gefahr für Besucher als Schutzzweck genannt. |
| 2 (Klasse 3, Zitat zum Verfügungsrecht verkürzt) | ‚die Entscheidung über diese besonderen Arten der Waldbenützung‘ mitzitiert; gesagt, dass es um Nutzungsarten geht. |
| 3 (Klasse 4, Zusammenhang der „Sperre“) | Als schwächeres Argument mit Zusammenhang (Kennzeichnung) und dem ‚lit. b‘ der Vorlage beschrieben. |
| 4 (Klasse 4, „ältere Fassung“) | Auf Stammfassung umgestellt; Entwurf (zwei Meter) und Ausschussfassung (drei Meter) getrennt. |
| 5 (Klasse 4, spätere Novellen) | Satz ergänzt: nicht gelesen. |
