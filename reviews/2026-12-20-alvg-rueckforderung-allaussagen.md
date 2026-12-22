Reviewer: Claude-Subagent (nur lesend, kein Build, kein RIS-Zugriff)

# Review: AlVG §§ 24, 25 (Rückforderung), Allaussagen und Fragen

Datum: 20. 12. 2026. Maßstab: `.agents/skills/semantische-pruefung/SKILL.md` und AGENTS.md 3.2 (Kernlogik-Regeln).

## Gegenstand und Methode

Geprüft wurden gegen den Wortlaut im Kopf von `AlVG/Rueckforderung.lean` (Zitate dort, Quelle `.ris-cache/`):

* `AustrianLawLean/AlVG/RueckforderungAllaussagen.lean` (Basis `AlVG/Rueckforderung.lean`, dort keine Definition geändert)
* `AustrianLawLean/Fragen/RueckforderungAllaussagen.lean`

Jeder Satz wurde ohne Blick auf den Docstring in Worte übersetzt (Richtungstest) und mit Zahlenbeispielen in beide Richtungen gegengeprüft. Satznamen sind projektweit eindeutig (grep). Die Beweise über `Wertung` (`ersatz_*`) wurden von Hand über die Kleene-Tabelle nachvollzogen; die Aussagen sind richtig.

Zusammenfassung: Die Arithmetik und die Logik der Sätze stimmen (keine verdrehte Ungleichung, keine falsche Rundungsrichtung). Der Schwachpunkt ist, dass der Satz über die Wochen (Abs 2 Satz 2) eine feste Lesart der Basis („zumindest sechs“ als genau sechs) zu einer Allaussage und einer Fragenantwort ausbaut, und dass zwei Befunde Umkehrschlüsse aus „ist vorzuschreiben“ und „kann“ als „nur“ und „notwendig“ lesen.

## Klasse 1: verdrehte Ungleichungen / falsche Rundungsrichtung

Keine. Nachgerechnet: `aufrechnung_maximal` (a ≤ l − a ⇒ a ≤ ⌊l/2⌋), `aufrechnung_scharf` (l = 3001: Aufrechnung 1500, Rest 1501, Rest ≤ Aufrechnung + 1), `rueckforderungsBetrag_deckel` (min), `rueckforderungWochen_mono` (schwach monoton, Richtung richtig), `nichtLaenger_ja_bis_gleiches_datum` (Hypothese `≤` am Fristende, Richtung richtig).

## Klasse 2: direkte sachliche Widersprüche zum Text / fest verdrahtete offene Lesart

### 2.1 Abs 2 Satz 2: „zumindest sechs Wochen“ wird als genau sechs fortgeschrieben, daraus „höchstens acht“ und die Antwort „Nein“

* Datei/Deklaration: `AlVG/RueckforderungAllaussagen.lean`, `rueckforderungWochen_grenzen` (Docstring „mindestens sechs und höchstens acht“), `rueckforderungWochen_mono`, Befund „Wochen der Rückforderung“ („stets bei sechs oder acht“); `Fragen/RueckforderungAllaussagen.lean`, `frage_betretung`. Ursache in der Basis: `Rueckforderung.rueckforderungWochen` liefert `some 6` und `some 8`.
* Text: „Das Arbeitslosengeld (die Notstandshilfe) ist für zumindest sechs Wochen, für jede weitere Betretung bis zum Erwerb einer neuen Anwartschaft für acht Wochen, zurückzufordern.“ „Zumindest“ ist eine Untergrenze (AGENTS 3.2, Bedingungswörter: „höchstens“, „mindestens“ und „bis zu“ sind Grenzen, nie feste Werte). Eine Obergrenze acht für die erste Betretung steht nicht im Text.
* Folge: Der Satz `rueckforderungWochen_grenzen` liest wie ein Gesetzessatz („sind es mindestens sechs und höchstens acht“), ist aber nur eine Folge der festen Zahl `some 6` im Modell. Bei der Fragenantwort „Nein, die Rückforderung kann beim zweiten Mal nicht kürzer sein“ trägt der Text sie nicht: Wäre beim ersten Mal wegen „zumindest“ länger als acht Wochen zurückgefordert worden, wäre die zweite Rückforderung (acht Wochen) kürzer. Die Basis nennt diese Lesart weder im Docstring noch unter „Spannungen“ (dort steht nur das Zählen der Betretungen); ein Satz, der den Unterschied zeigt, fehlt. Das ist eine offene Lesart, die im Code entschieden wird (AGENTS 3.2, „Offene Lesarten nicht im Code entscheiden“).
* Vorschlag: In der Basis `rueckforderungWochen` als Untergrenze führen (etwa `Nat` Mindestwochen, oder Ergebnis „mindestens 6“ und „für die weitere Betretung 8“ getrennt), oder die Lesart ausdrücklich als Lesart in Docstring und `## Spannungen` nennen. Bis dahin: `_grenzen` streichen oder als Modellsatz kennzeichnen („im Modell, nicht im Text“), im Befund „höchstens acht“ entfernen, `frage_betretung` mit „im Modell, das ‚zumindest sechs‘ als sechs rechnet“ beantworten (die Antwort sagt bisher nur „Im Modell“ ohne diesen Grund).

## Klasse 3: überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 Sonderbeitrag: „nur bei …“ liest die Bedingung als notwendig

* Datei/Deklaration: `sonderbeitrag_nur_bei_verspaeteter_meldung`, Docstring („…gibt es keinen Sonderbeitrag“) und Befund („fällt nur im Fall bei fehlender oder verspäteter Meldung an“).
* Text: „Erfolgte in einem solchen Fall keine zeitgerechte Meldung …, so ist dem Dienstgeber … ein Sonderbeitrag … vorzuschreiben.“ Das ist eine hinreichende Bedingung für die Pflicht, kein „nur“. Aus ihr folgt nicht, dass es bei zeitgerechter Meldung keinen Sonderbeitrag gibt (Schweigen ist nicht „nein“; AGENTS 3.2).
* Der Satz beweist nur, dass `sonderbeitragsHoehe` `none` liefert, wenn die Bedingung fehlt, also das Ausrollen der Definition; `none` heißt in der Basis „nicht nach Satz 3 vorzuschreiben“. Docstring und Befund sollen genau das sagen („Satz 3 verlangt keinen Sonderbeitrag“), nicht „gibt es keinen“; der Satz ist als „ausgewiesen“ zu kennzeichnen (siehe 3.4).

### 3.2 Dritte Person: „jede der drei Voraussetzungen ist notwendig“ ist ein Umkehrschluss aus „kann“

* Datei/Deklaration: Befund „Dritte Person“ (`dritte_gdw`) und Docstring von `dritte_gdw`.
* Text: Abs 3: „Wenn eine dritte Person … hat, kann sie zum Ersatz verpflichtet werden.“ Das gibt eine Befugnis unter diesen Bedingungen. Dass ohne eine der Bedingungen Ersatz ausgeschlossen ist, sagt der Text nicht; die Basis gibt dann `false` (Schweigen als „nein“, hier nicht als eigener Ausgang „nicht geregelt“). `dritte_gdw` beweist die Notwendigkeit nur für das Modell.
* Außerdem widerspricht sich der Kopf: Der Satz ist im Docstring als „ausgewiesen“ gekennzeichnet („zählen nicht als Befund“), steht aber als Befund, und zwar mit der Aussage „notwendig“.
* Vorschlag: Befund auf „im Modell“ beschränken und den Umkehrschluss als Annahme nennen, oder den Punkt aus den Befunden nehmen.

### 3.3 Deckel beim Steuerbescheid: „ist das Minimum“ ist der Höchstwert, nicht die Pflicht

* Datei/Deklaration: `rueckforderungsBetrag_deckel` (Docstring „(und ist das Minimum beider)“), Befund „Rückforderungsbetrag“, `frage_steuerbescheid`.
* Text: „darf jedoch der Rückforderungsbetrag das erzielte Einkommen nicht übersteigen“. Das ist eine Obergrenze. Die Basis setzt den Betrag auf den größten zulässigen Wert; die Gleichung `= min u e` zeigt das Modell, nicht den Text. Der Befund sagt zu Recht „übersteigt nie“, der Satz beweist darüber hinaus die Gleichheit; der Docstring soll sagen, dass das Modell den Höchstbetrag als Betrag führt. In der Frage („sind es höchstens 3 000 Euro“) stimmt die Wortwahl, der Satz `frage_steuerbescheid` beweist aber `= 300000`.
* Der Satz verbindet außerdem `ersatzPflicht` und `rueckforderungsBetrag` nicht: „nur wegen des Steuerbescheids“ ist ein Eingabeparameter, aus `Tatbestaende` nicht abgeleitet. Das ist in der Frage als Annahme genannt („beruht nur auf …“), im Befund („bei Rückforderung nur wegen des Steuerbescheids“) auch; kein Fehler, aber die Frage nennt nicht die weitere Voraussetzung „ohne dessen Verschulden“ (Satz 3).

### 3.4 Kopf: „Sätze, die nur eine Definition ausrollen, sind als ‚ausgewiesen‘ gekennzeichnet“ stimmt nur für `dritte_gdw`

* Datei: `RueckforderungAllaussagen.lean`, Modulkopf Zeile 11.
* Ausrollen der Definition ohne Kennzeichnung: `ersatz_nein_gdw` und `ersatz_offen_gdw` (Fallunterscheidung über alle Belegungen, entfaltet `ersatzPflicht`; als Charakterisierung nützlich, aber nicht ausgewiesen), `sonderbeitrag_hoehe`, `sonderbeitrag_nur_bei_verspaeteter_meldung`, `dritte_vorsatz_oder_grobe_gleich` (Symmetrie von `||`, trägt für sich nichts über das Gesetz; fällt bei der Mutation `||` zu `&&` nicht), `rueckforderungsBetrag_deckel` (zweiter und dritter Teil). Der Kopf verspricht eine Kennzeichnung, die es nicht gibt. Nicht gekennzeichnet sind sie keine falschen Sätze, aber (AGENTS 3.2, „Namen, Überschriften und Befunde halten, was bewiesen ist“) die Befunde führen sie wie Rechtsbefunde.
* Als wirklich nichttrivial können gelten: `ersatz_ja_bei_feststehendem_tatbestand`, `ersatz_offen_entscheidet`, `aufrechnung_maximal`, `aufrechnung_scharf`, `rueckforderungWochen_mono` (Letzteres wegen der Verdrahtung, siehe 2.1, nur im Modell).

### 3.5 „Frist“: Befund und Abschnittsüberschrift nennen die falsche Stelle; „alle Tage“ mit Klemmregel

* Datei/Deklaration: Abschnittsüberschrift „§ 24 Abs 2 Satz 3 und § 25 Abs 6: Frist von drei Jahren“ vor `nichtLaenger_ja_bis_gleiches_datum`; Befund „Frist“.
* Der Satz betrifft `nichtLaengerAlsDreiJahreZurueck` (Antrag oder Verfügung der Nachzahlung: § 24 Abs 2 Satz 4, § 25 Abs 6 Satz 2 und 3), nicht Satz 3 (das ist `zulaessig`). Der Docstring spricht vom „Antrag“, die Überschrift nicht.
* „Alle Tage“ stützt sich auf `plusJahre`, das für den 29. Februar auf den 28. Februar klemmt (Grundlagen/Datum.lean). Die Zählweise „Tag gleichen Datums, sonst letzter Tag des Monats“ steht nicht als Annahme im Kopf von `Rueckforderung.lean` (dort nur „Tag gleichen Datums“); AGENTS 3.2 verlangt sie (Zählweise als Annahme im Kopf). Bei einem Leistungstag am 29. 2. ist die Lesart unterschieden („alle Tage“ gilt für das Modell mit Klemmregel).

### 3.6 `frage_unwahre_angaben`: Annahmen nicht genannt

* Datei/Deklaration: `Fragen/RueckforderungAllaussagen.lean`, `frage_unwahre_angaben`.
* Frage: „… ich habe wissentlich falsche Angaben gemacht“. Der Tatbestand verlangt, dass der Bezug „durch unwahre Angaben oder durch Verschweigung maßgebender Tatsachen herbeigeführt“ wurde, nicht Wissentlichkeit; es kommt auf die Verursachung des Bezugs an. Die Antwort „Nein“ gilt, wenn die Angaben den Bezug herbeigeführt haben; das steht nicht in der Frage. Auch die Maßnahme („widerrufen“) ist in der Frage vorhanden, nicht aber die Annahme, dass die Angaben ursächlich waren. Die Antwort sollte „im Modell, wenn die Angaben den Bezug herbeigeführt haben“ lauten und „wissentlich“ durch „unwahre“ ersetzen.
* Das Beispiel `decide` bringt nur `.offen` und `.nein` für „erkennen musste“; `.ja` deckt der Allsatz (Antwort „wie auch die Wertung steht“ richtig).

## Klasse 4: kleinere Unschärfen

### 4.1 `rueckforderungWochen_mono`: „steigt“ ist stärker als bewiesen

* Docstring: „Je Betretung (ab der ersten) steigt die Wochenzahl, nie sinkt sie.“ Bewiesen ist schwache Monotonie (ab der zweiten Betretung konstant 8). „Steigt“ ist zu streichen („wächst nicht weniger“, „nie weniger“). Dasselbe bei `aufrechnung_mono` („wächst mit der Leistung“ ist schwach gemeint).

### 4.2 `frage_aufrechnung`: Beispielzahl und „abgerundet“

* 3 001 Euro sind 300 100 Cent, die Hälfte (150 050 Cent) geht auf; „(abgerundet)“ ist hier falsch angebracht, und das Beispiel prüft den ungeraden Fall nicht (der steht im Satz `aufrechnung_scharf` und im `example` mit 3001 Cent). Besser 3 001 Cent oder ein Beispiel mit ungeradem Cent-Betrag, die Antwort „es bleibt der größere Teil“.
* „Kann mir weniger als die Hälfte bleiben? Nein“: Das gilt für die nach Abs 4 aufgerechnete Rückforderung im Modell; der Text sagt „können … aufgerechnet werden“ mit der Maßgabe. Die Frage nennt nicht, dass `leistung` der Leistungsbezug des Zeitraums ist, auf den aufgerechnet wird.

### 4.3 `frage_betretung`: „verbotene Tätigkeit“ und fehlende Voraussetzung

* „Betretung bei verbotener Tätigkeit“ gibt Abs 2 Satz 1 nicht wieder: Es geht um eine Tätigkeit nach § 12 Abs 3 lit a, b oder d, die nicht unverzüglich angezeigt wurde (`schliesstArbeitslosigkeitAus`). `rueckforderungWochen` nimmt die Zahl der Betretungen als gegeben; die Frage soll sagen „Betretungen, bei denen die Tätigkeit nicht unverzüglich angezeigt war“.

### 4.4 `ersatz_offen_entscheidet`: Schnittstelle `Exakt` nicht benutzt

* Der Befund nennt den Offen-Ausgang „exakt“, ohne `Verfeinerbar`, `Monoton` und `Exakt` aus `Grundlagen.WertungSchnittstelle` anzuwenden (AGENTS 3.2, Schnittstelle für Offen-Ausgänge; bestehende Module ziehen bei Berührung nach). Inhaltlich stimmt es: Der Satz beweist genau die Eigenschaft, die `Exakt` fordert (offen ⇒ zwei Verfeinerungen mit verschiedenen entschiedenen Ergebnissen). Die Gegenrichtung („bei entschiedenem Ergebnis ändert keine Verfeinerung etwas“, `Monoton`) steht in keinem Satz. Vorschlag: `Monoton (ersatzPflicht m)` und `Exakt` mit der Schnittstelle beweisen, `offen_gdw` nutzen; bis dahin im Befund „exakt im Sinn von: offen führt zu zwei verschiedenen Ergebnissen“ schreiben.
* Die Fragen enthalten keine Frage mit Offen-Ausgang (etwa „erkennen musste“ unklar und kein anderer Tatbestand: Antwort offen), obwohl `ersatz_offen_entscheidet` der Schlüsselsatz der Modultabelle ist.

### 4.5 Fragen: Modul-Importe und Verweis

* Der Kopf von `Fragen/RueckforderungAllaussagen.lean` nennt „(§ 25 AlVG)“; `frage_aufrechnung` und `frage_betretung` zitieren Abs 4 Satz 1 und Abs 2 Satz 2 richtig, die Fundstelle bei `frage_unwahre_angaben` fehlt (Abs 1 Satz 1).

## Zu Punkt 4 des Auftrags (offene Lesarten, Schweigen als „nein“)

* Fest verdrahtet: 2.1 (zumindest sechs). Schweigen als `false`/`none` ohne eigenen Ausgang: 3.1 (Sonderbeitrag `none`), 3.2 (dritte Person `false`).
* Ordentlich geführt: `ersatz_ohne_massnahme` (Docstring nennt „Lesart des Modells: die Maßnahme ist Voraussetzung“; das Beispiel `ersatzPflicht false ⟨true, .ja, …⟩ = .nein` in der Basis zeigt den Unterschied); Feststehend schlägt offen (`ersatz_ja_bei_feststehendem_tatbestand`, mit `…W`-Sicht entspricht die Funktion selbst); `erkennenMusste` bleibt Eingabe; Frist offen bei freiem Tag (die Sätze benutzen die Bausteine mit Kalender, keine Handrechnung).

## Offen

* Nicht gebaut, keine Mutation geprüft; ein Mutationstest der Allaussagen gegen die Basis wurde nicht gemacht.
* Rechtsprechung (VwGH) zu § 25 AlVG nicht abgefragt, Materialien nicht gelesen.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: `rueckforderungWochen_grenzen`, `rueckforderungWochen_mono`, `frage_betretung` machen aus „zumindest“ genau sechs Wochen | Docstrings und Frage nennen die Lesart (Untergrenze als Wert, keine Aussage über das Gesetz); Frage antwortet „im Modell“ und nennt die Voraussetzungen |
| Klasse 3: `sonderbeitrag_nur_bei_verspaeteter_meldung`, `dritte_gdw` Umkehrschluss | als Lesart (Umkehrschluss) im Docstring gekennzeichnet; Modulkopf nennt beide |
| Klasse 3: `rueckforderungsBetrag_deckel`, `frage_steuerbescheid` | Modellannahme (Höchstwert als Betrag, ohne Verschulden) in Befund und Frage genannt |
| Klasse 3: Modulkopf „ausgewiesen“ | Kopf nennt nur `dritte_gdw` als ausgewiesen |
| Klasse 3: Abschnittsüberschrift Frist, Klemmung 29. 2. | Überschrift auf Satz 4 und Abs 6 Satz 2 und 3 korrigiert; Klemmung als Annahme im Docstring |
| Klasse 3: `frage_unwahre_angaben` | Annahmen und Fundstelle ergänzt |
| Klasse 4 | „schwach monoton“; ungerades Beispiel in `frage_aufrechnung`; „Monoton/Exakt“-Schnittstelle nicht benutzt (Typ `Wertung` mit `ersatz_offen_entscheidet` als direkter Ersatz), offen |
