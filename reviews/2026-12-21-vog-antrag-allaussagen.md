# Review: VOG Antrag, Allaussagen und Fragen (§ 10 Abs 1 und 1a VOG)

Geprüft (nur Quelltext und die gespeicherte RIS-Seite, kein Netz):

* `AustrianLawLean/VOG/AntragAllaussagen.lean`
* `AustrianLawLean/Fragen/VerbrechensopferAntrag.lean`
* Bezug: `AustrianLawLean/VOG/Antrag.lean`, `AustrianLawLean/VOG/Leistungen.lean`
* Normtext: `fleet/state/ris-web/vog-antrag-allaussagen/L1-vog-par10-NOR40218028.html.txt`

Verfahren nach `.agents/skills/semantische-pruefung/SKILL.md`. Kein Lean-Build gelaufen; die Beweise wurden gelesen,
die Zahlenbeispiele von Hand nachgerechnet.

## Gesamturteil

Die Zitate stimmen mit dem Normtext überein. Alle Sätze gelten und sind richtig herum formuliert (keine Klasse 1).
Es gibt einen Widerspruch zwischen Prosa und Code bei der „Lesart“ (Klasse 2), zwei überzogene Aussagen, die über das
Bewiesene hinausgehen (Klasse 3), und mehrere Unschärfen (Klasse 4). Das Gegenbeispiel ist rechnerisch korrekt, aber seine
Einordnung als „Modell entscheidet es nicht“ ist falsch.

## Was stimmt

* **Zitate.** Abs 1 Satz 1 und Satz 2 im Kopf von `AntragAllaussagen` stimmen Wort für Wort mit dem Normtext
  (Absatz (1) der RIS-Seite) überein. Dasselbe gilt für Abs 1 Satz 4 und Abs 1a in `Antrag.lean`. Die Satzzählung (Satz 3 =
  Entscheidung von Amts wegen, Satz 4 = § 4 Abs 5) passt.
* **Richtung der Ungleichungen.** `verspaetet_beginn_monoton` (`b1 ≤ b2` für `s1 ≤ s2`) heißt wörtlich „der spätere Antrag beginnt
  nie früher“, Prosa und Satz stimmen. `abs1a_grenze`: `e + 36` rechtzeitig, `e + 37` nicht, passt zu `monatAntrag ≤ e + 36`.
* **Gegenbeispiel `spaeter_antrag_kann_frueher_beginnen`.** Nachgerechnet: Antrag 30 ≤ 0 + 36, also fristgerecht, Beginn = Voraussetzungsmonat 60;
  Antrag 40 > 36, Heilfürsorge in der Liste, kein Abs 1a (Voreinstellung `minderjaehrigBeiTat := false`), Beginn 41. Es
  widerlegt die Schlussfolgerung von `verspaetung_kostet_rueckwirkung` genau dort, wo dessen Hypothese `vor ≤ frueh` verletzt ist.
  Der Satz ist ein echtes Gegenbeispiel, kein Scheinbeweis.
* **Beispiele.** Zu jedem Satz gibt es ein `example` (zu `abs1a_nur_pauschale` und `abs1a_konkurriert_nicht_mit_satz2` gibt es
  keines, siehe Befund 6). Alle von Hand nachgerechneten Werte stimmen (z. B. 66 ≤ 30 + 36, 67 nicht).
* **Fragen, Zahlen.** `heilfuersorge_spaet_beantragt` (Monat 40 → 41) und `pauschale_spaet_beantragt` (`nichtGeregelt`) sind im Modell richtig.

## Befunde

### Klasse 2: direkter Widerspruch Prosa gegen Code

**2.1 „das Modell entscheidet es nicht“ ist falsch.**
`AustrianLawLean/VOG/AntragAllaussagen.lean`, Befund „Grenze der Aussage …“ und Docstring von `spaeter_antrag_kann_frueher_beginnen`.
Die Prosa sagt, ob Satz 2 so zu verstehen sei, sage der Text nicht, „und das Modell entscheidet es nicht“. Tatsächlich entscheidet
`Antrag.beginn` es fest: Der dritte Zweig liefert `.abMonat (a.monatAntrag + 1)`, unabhängig von `monatVoraussetzungen`; das
Gegenbeispiel zeigt gerade, dass dabei `.abMonat 41` herauskommt, obwohl die Voraussetzungen erst im Monat 60 erfüllt sind.
Das Modell hat die Lesart also eingebaut, statt `.offen` oder „nicht geregelt“ zu liefern. Nach den Kernlogik-Regeln („Offene
Lesarten nicht im Code entscheiden“) ist eine fest verdrahtete Lesart nur zulässig, wenn der Doc-Kommentar sie als Lesart nennt und
ein Satz den Unterschied am Beispiel zeigt. Beides leistet die neue Datei, aber der Zusatz „entscheidet es nicht“ widerspricht dem Code.
Gewichtiger: Satz 1 sagt ausdrücklich, Leistungen dürfen „nur von dem Monat an erbracht werden, in dem die Voraussetzungen hiefür
erfüllt sind“. Dass Satz 2 diese Untergrenze aufhebt (Beginn vor Erfüllung der Voraussetzungen), ist eher die fernliegendere
Lesart; naheliegender wäre ein Beginn ab dem späteren der beiden Monate. Das Gegenbeispiel zeigt also zugleich einen
möglichen Modellfehler, nicht nur eine „Grenze der Aussage“.
Vorschlag: Formulierung ändern in „das Modell legt sich hier fest (`beginn` liefert den Monat nach dem Antrag, auch wenn die
Voraussetzungen später erfüllt sind)“; die Lesart in `Antrag.lean` (Befund und Annahmen) selbst nennen und im Kopf von `Antrag.lean`
unter `## Spannungen` bzw. als „Wortlautfragen ohne eigenen Rechtssatz“ führen; besser noch `beginn` für `monatVoraussetzungen > monatAntrag + 1`
auf `.offen` stellen oder die Lesart `max` als Eingabe führen (Wertung mit Voreinstellung `.offen`).

### Klasse 3: überzogene oder nicht mitbewiesene Aussagen

**3.1 `verspaetet_beginn_nach_antrag` beweist weniger, als die Prosa sagt.**
Befund: „liegt der Beginn **im Monat nach dem Antrag**“. Der Satz beweist nur `∃ b, beginn a = .abMonat b ∧ a.monatAntrag < b`, also
„irgendein Monat nach dem Antrag“. Der Zeuge ist zwar `monatAntrag + 1`, aber die Aussage legt `b` nicht fest; eine Mutation von
`+ 1` auf `+ 2` in `beginn` würde den Satz nicht brechen. Docstring („im Monat nach dem Antrag, also immer nach dem Antragsmonat“)
verspricht dieselbe Genauigkeit. Vorschlag: `beginn a = .abMonat (a.monatAntrag + 1)` beweisen.

**3.2 „ein späterer Antrag beginnt nie früher“ ohne Einschränkung im Befund.**
Der Befund (Absatz „Verspätet beginnt nach dem Antrag, später Antrag später“) sagt „ein späterer Antrag beginnt nie früher“, ohne die
Beschränkung auf zwei **verspätete** Anträge. Der Satz `verspaetet_beginn_monoton` verlangt `e + 36 < s1`. Zwischen fristgerechtem und
verspätetem Antrag gilt es gerade nicht (Befund 7 derselben Datei, `spaeter_antrag_kann_frueher_beginnen`). Der Befund widerspricht sich
damit selbst. Vorschlag: „von zwei verspäteten Anträgen“ in den Befundtext aufnehmen.

**3.3 Krisenintervention in `nichtGeregelt_gdw`, im Beispiel und im Befund.**
Befund „`nichtGeregelt` genau dann“ nennt Krisenintervention als Fall „außerhalb der Satz-2-Liste“, ebenso das `example` zu
`nichtGeregelt_gdw` („Krisenintervention … nach drei Jahren sind `nichtGeregelt`“). Aber Abs 1 Satz 4 lautet „Anträge auf Leistungen gemäß § 4 Abs. 5
unterliegen keiner Frist“, und `Leistungen.lean` ordnet die Krisenintervention § 4 Abs 5 zu. Hier sagt der Text also etwas
(es gibt keine Frist), und „nicht geregelt“ ist falsch. `Antrag.lean` nennt das unter „Nicht modelliert“, die neue Datei nicht: deren
`## Nicht modelliert` verweist nur auf Abs 2. Der Satz stimmt im Modell (Gleichwertigkeit mit der Definition), aber Name und Prosa
tragen mehr, als man in Bezug auf das Gesetz sagen darf. Vorschlag: in `## Befunde`/`## Nicht modelliert` Satz 4 ausdrücklich
ausnehmen („Krisenintervention hat nach Satz 4 keine Frist, das Modell gibt dennoch `nichtGeregelt` aus“), im Beispiel die Krisenintervention
durch Bestattungskosten ersetzen und, wenn möglich, `beginn` für Krisenintervention anpassen (Ausgang „keine Frist“).

**3.4 `fristgerecht_antragsmonat_gleichgueltig` lässt unmögliche Eingaben zu.**
Hypothesen sind nur `f1 ≤ e + 36` und `f2 ≤ e + 36`. Damit zählt auch ein Antrag **vor** dem Ereignismonat (`f < e`) als „innerhalb der Frist“.
Die Prosa („gleich in welchem Monat der Frist“) meint den Zeitraum ab der Tat. Kernlogik-Regel: unmögliche Eingaben werden abgefangen.
Der Satz ist zudem nur eine Entfaltung von `beginn` (der erste Zweig ignoriert `monatAntrag`); als solcher ist er im Docstring nicht
ausgewiesen. Vorschlag: `e ≤ f1`, `e ≤ f2` ergänzen (Satz wird dadurch nur schwächer, die Aussage ehrlicher) oder den Docstring um
„ausgewiesen: folgt durch Auffalten“ ergänzen.

**3.5 Frage 2 (`pauschale_spaet_beantragt`): Antwort unvollständig und unklar formuliert.**
„Offen, nicht dasselbe“: Das Modell liefert `nichtGeregelt`, also eine bestimmte Auskunft („das Gesetz sagt es nicht“); „Offen“ verwischt das,
weil `.offen` im Projekt eine Wertungsstufe ist. Besser: „Nicht geregelt (im Modell); nicht dieselbe Regel“. Die Ausnahme nach Abs 1a nennt nur
„bei der Tat minderjährig“ und „schwere Körperverletzung ausdrücklich bestätigt“, nicht die dritte Voraussetzung: Antrag binnen drei
Jahren nach rechtskräftigem Ende oder Einstellung des Strafverfahrens. Die Ausnahme wird in der Frage auch nicht durch den Satz belegt
(der Satz beweist nur den Ausgangsfall; die Ausnahme beweist `Antrag.minderjaehrige_pauschale_nach_strafverfahren`). Eine ausdrückliche
Annahme („binnen drei Jahren = höchstens 36 Monate“) fehlt in dieser Frage, in Frage 1 steht sie.

### Klasse 4: kleinere Unschärfen

**4.1 Falsche Satzangabe bei `abs1a_nur_pauschale`.** Docstring: „Abs 1a Satz 2: Ist Abs 1a erfüllt, ist die Leistung die Pauschalentschädigung (§ 2 Z 10)“.
Die Beschränkung auf § 2 Z 10 steht in Abs 1a **Satz 1** („die Leistung nach § 2 Z 10“); Satz 2 regelt die Voraussetzung der schweren Körperverletzung.

**4.2 Entfaltungssätze nicht ausgewiesen.** `abs1a_nur_pauschale`, `abs1a_konkurriert_nicht_mit_satz2` und `abs1a_grenze` folgen unmittelbar aus
den Definitionen (`abs1aErfuellt` prüft `a.leistung == .pauschalentschaedigung` bzw. `≤ e + 36`; `beiVerspaetungZuErbringen .pauschalentschaedigung = false`).
Nur `beginn_fallunterscheidung` weist das im Docstring aus. Die Befund-Überschriften nennen sie dennoch als Ergebnis („beide Wege überschneiden sich nie“).
Das Gate-Wort („Sätze, die nur eine Definition entfalten, sind als ausgewiesen gekennzeichnet“) verlangt den Hinweis auch dort.
Außerdem fehlt zu `abs1a_nur_pauschale` und `abs1a_konkurriert_nicht_mit_satz2` je ein `example` (die Regel „jeder Satz ein Beispiel“ erfüllt
nur teilweise `abs1a_grenze`).

**4.3 `abs1a_grenze` Docstring „für alle Ereignismonate“.** Die Variable `e` ist der Monat des Endes des Strafverfahrens, nicht der Ereignismonat
(`monatEreignis := 0` ist fest). Der Satz hängt von `monatEreignis` nicht ab; der Docstring benennt es falsch. Außerdem beweist er
`abs1aErfuellt`, nicht `beginn`; „bei sonst erfüllten Voraussetzungen“ meint die Felder der Struktur, das sollte im Docstring stehen.

**4.4 Strukturvorgaben in den Sätzen.** `fristgerecht_antragsmonat_gleichgueltig`, `verspaetet_beginn_monoton`, `spaeter_antrag_kann_frueher_beginnen` und
`nichtGeregelt_gdw`-Beispiele nehmen die Voreinstellungen `minderjaehrigBeiTat := false`, `monatEndeStrafverfahren := none` stillschweigend an.
Der Docstring von `verspaetet_beginn_monoton` sagt „(ohne Abs 1a)“; die anderen nennen es nicht. Die Voreinstellungen stehen im bestehenden
Modul (Ratchet-Bestand), neu ist nur das Verlassen darauf; ein Satz im Befund dazu genügt.

**4.5 Kein `@key`/`@nicht-modelliert` für Satz 4.** Das neue Modul trägt nur `@nicht-modelliert p10/abs2`. Siehe 3.3: Abs 1 Satz 3 (Entscheidung von
Amts wegen über Zusatzleistung) und Satz 4 sind hier nicht erwähnt, obwohl das Modul eine Aussage über „alle Anträge“ macht.

**4.6 Fragen: kleine Wort- und Zählfragen.** Frage 1 sagt „im 40. Monat danach“, im Modell ist es `monatAntrag := 40` bei `monatEreignis := 0` (40 Monate nach dem
Ereignismonat). Die Antwort „Ja“ setzt voraus, dass der Anspruch sonst besteht; das steht in der Annahme („Voraussetzungen lagen vor dem Antrag vor“), sollte aber lauten
„die Voraussetzungen waren schon im Monat der Tat erfüllt“, denn das Beispiel wählt `monatVoraussetzungen := 0`.

## Kurze Prüfliste

| Frage des Auftrags | Ergebnis |
|---|---|
| Prosa, Satznamen, Befunde nicht stärker als bewiesen | Nein in 3.1, 3.2, 3.3, 3.4, 4.1 bis 4.3 |
| Lesart und Gegenbeispiel korrekt und ehrlich | Gegenbeispiel richtig; Einordnung „Modell entscheidet nicht“ falsch (2.1) |
| Zitate gegen RIS-Text | stimmen |
| Fragen: Antworten im Modell richtig, Annahmen genannt | Antworten richtig; Frage 2 ohne Annahme, unvollständig (3.5) |
| Jeder Satz mit konkretem Beispiel | Zwei Sätze ohne Beispiel (4.2) |

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 Lesart „Modell entscheidet nicht“ falsch | Prosa korrigiert: `beginn` verdrahtet die Lesart fest; als möglicher Modellfehler benannt, Definition unverändert (im PR-Text genannt) |
| 3.1 `verspaetet_beginn_nach_antrag` | Aussage auf `= antrag + 1` verschärft |
| 3.2 Befund „nie früher“ | Einschränkung „von zwei verspäteten Anträgen“ und Verweis auf das Gegenbeispiel |
| 3.3 Krisenintervention (Abs 1 Satz 4) | Beispiel auf Bestattungskosten umgestellt; Modellgrenze im Befund genannt, Satz 3 und 4 unter „Nicht modelliert“ |
| 3.4 Anträge vor dem Ereignis, Entfaltung | im Docstring genannt, als ausgewiesen gekennzeichnet |
| 3.5 Frage 2 | Antwort und Annahme (36 Monate, Voraussetzungen von Abs 1a) ergänzt |
| 4.1 bis 4.3 | Satz 1 statt Satz 2, Entfaltungen ausgewiesen, Beispiel zu zwei Sätzen ergänzt, Docstring von `abs1a_grenze` korrigiert |
| 4.4 Voreinstellungen | im Docstring von `abs1a_grenze` genannt |
| 4.5 | Satz 3 und 4 unter „Nicht modelliert“ |
| 4.6 | Frage 1 auf „40 Monate nach dem Monat der Tat“ |
