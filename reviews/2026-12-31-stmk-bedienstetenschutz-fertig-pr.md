# Review Stmk BSG (20000224): `AustrianLawLean/StmkBSG/`, `Fragen/StmkBedienstetenschutz.lean`

Zwei Schritte: zuerst Gesetzestext, Fragen und Signaturen, dann das Modell. Keine Abfragen an das RIS, kein Bau (Beispiele und
Sätze nur gelesen). Keine Rechtsauskunft.

Die Antworten aller Fragen stimmen mit meinen aus dem Text überein. Grenzen (5/10 Einwände, 3/4 Tage, 5+5, 50 Minuten, mehr als
drei Sitzungen, Hälfte der ständigen Mitglieder, 15./16. September 2027, 30. Jänner 2010, 1. Mai 2000) sind richtig inklusiv
bzw. exklusiv. Die Verweise in §§ 56 Abs 3 und 57 Abs 3 auf den fehlenden § 52 Abs 4 und auf § 54 Abs 2 Z 6 bestehen.

## Funde

### 1. Klasse 1: `Arbeitsplatz.bildschirmpause` mit verlegter Pause hat keine Obergrenze

`AustrianLawLean/StmkBSG/Arbeitsplatz.lean`, `bildschirmpause`, Konstruktor `Pause.verlegt`.

§ 40 Abs 3 Z 1 erlaubt nur, die erste Pause „in die anschließende zweite Stunde“ zu verlegen. Mit `zulaessigVerlegt = true`
antwortet die Funktion für jede Minutenzahl ab 50 `verlegt` („steht dort zu, nicht jetzt“), auch `bildschirmpause ⟨2027, 2, 1⟩
false .ja 200 true = some .verlegt`. Nach Ablauf der zweiten Stunde (120 Minuten ununterbrochen) ist die verlegte Pause
überfällig; „nicht jetzt“ ist dann falsch. Innerhalb der zweiten Stunde sagt der Text auch nicht, dass sie noch nicht zusteht.

Vorschlag: `verlegt` nur für `minuten < 120`, sonst `zehnMinuten`; Docstring von `verlegt` entsprechend („spätestens in der
zweiten Stunde“); Beispiele bei 119 und 120.

### 2. Klasse 2: `Baubestand.anwendung` nennt `zurBeseitigung` „ausgenommen“, auch wenn die Kostenfrage offen ist

`AustrianLawLean/StmkBSG/Baubestand.lean`, `Anwendung.zurBeseitigung`, `anwendung`.

`anwendung … false .ja .offen = some .zurBeseitigung`. Der Docstring des Konstruktors sagt „Sie ist ausgenommen, aber nicht so
weit, wie die Beseitigung … sie braucht“. Bei offener Unverhältnismäßigkeit steht die Ausnahme nicht fest; fest steht nur,
dass mindestens das zur Beseitigung Erforderliche zu tun ist, darüber hinaus kann die Anforderung voll gelten.

Vorschlag: Docstring: „Mindestens so weit einzuhalten, wie die Beseitigung es braucht; ob darüber hinaus die Ausnahme greift,
richtet sich nach Abs 1.“

### 3. Klasse 3: Verbesserungspflicht der §§ 17 und 18 fehlt bei `zurBeseitigung`

Ebenda. Für den über die Beseitigung hinausgehenden, ausgenommenen Teil bleibt bei §§ 17 und 18 die Pflicht aus § 64 Abs 1
Satz 2. `zurBeseitigung` trägt sie nicht, anders als `ausgenommen true`. Der Befund „Bei §§ 17 und 18 bleibt auch in der
Ausnahme eine Pflicht“ ist richtig, das Ergebnis zeigt es in diesem Zweig nicht. Vorschlag: Docstring ergänzen oder dem
Konstruktor dasselbe Kennzeichen geben.

### 4. Klasse 4: Kleinigkeiten

* `Fragen.frage_stmk_aufzeichnung`: Der Satz rechnet `aufzeichnungenBis ⟨2027, 3, 1⟩`, die Frage nennt keinen Tag.
* Hausstil: „erlaubt“, „nicht verboten“ (`Arbeitsplatz`), „tödlich oder schwer“ (`Aufzeichnungen`, Docstring) und
  „Unentschuldigt mehr als drei Sitzungen“ (`Kommission`) stehen in Gesetzesanführung, sind aber eigene oder gebeugte Wörter.
* `Untersuchungen`: Das Beschäftigungsverbot des § 6 Abs 3 (bekannte körperliche Schwächen oder Gebrechen) steht in keinem
  „Nicht modelliert“. Das Ergebnis `nichtGehindert` ist richtig auf „diese Sätze“ beschränkt.

## Gegengelesen: Abschnitte „keine Wirkung“ (PRUEFBLATT)

* §§ 3 bis 7: keine gerechnete Rechtsfolge wird geändert; § 6 Abs 3 und 4 sind eigene Beschäftigungsverbote (Fund 4).
* § 44: ein Recht auf Untersuchung auf Wunsch, kein Verbot; in `Untersuchungen` als nicht modelliert genannt.
* §§ 59 bis 62: keine Wirkung auf die Funktionen. § 60 hat feste Termine für die Berichte (31. März, 30. Juni jedes zweiten
  Jahres); in `Kommission` als nicht modelliert genannt.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | `bildschirmpause`: `verlegt` nur unter 120 Minuten, sonst `zehnMinuten`; Beispiele bei 119 und 120. |
| 2, 3 | Docstring von `Anwendung.zurBeseitigung` neu: mindestens das zur Beseitigung Nötige; darüber hinaus Abs 1 samt Verbesserungspflicht. |
| 4 | Datum in der Frage genannt; eigene Wörter in ‚…‘; § 6 Abs 3 unter „Nicht modelliert“. |
