Gemini nicht verfügbar (Kontingent erschöpft); Review durch einen unabhängigen Claude-Subagenten.

# Review: Paket Studentenheimgesetz (StudHG)

Geprüft: `AustrianLawLean/StudHG/Vertrag.lean`, `StudHG/Verlaengerung.lean`, `StudHG/Heimbetrieb.lean`, `Fragen/Studentenheim.lean`
gegen den RIS-Text vom 13. 12. 2026 (`gesetz.txt`). Nicht gebaut, kein RIS (Vorgabe); Beweise wurden gelesen, nicht ausgeführt.

## Ergebnis in Kürze

* **Alle Ungleichungen und Grenzen stimmen mit dem Wortlaut überein** (Richtungstest und Randwerte nachgerechnet):
  48 Stunden (`48 ≤ stundenVorher`), nicht mehr als 30 Heimplätze (`≤ 30`), absolute Mehrheit (`vorsitzende < 2 * stimmen`),
  Kaution `≤ 2 * entgelt`, mehr als 500 (`500 <`), eineinhalbfache Studiendauer (`3 v + 2 f < 2 s`, Beispiele 6/7 Semester und
  mit Funktionär 7/8 stimmen), Rückstand `2 ≤ n`, Fristen 30. 11./30. 4. mit `≤`, Kündigungsende 28 bis 61 Tage (nachgerechnet:
  31. 1. bis 28. 2. = 28; 1. 12. bis 31. 1. = 61; 1. 1. bis 28. 2. = 58).
* Wörtliche Zitate in allen drei Dateiköpfen stimmen mit `gesetz.txt` überein (Stichprobe aller Zitate).
* Nirgends wird eine `Wertung` über `== .ja` o. ä. auf `Bool` gepresst; Structures haben keine stillen Defaults; feststehende Mängel
  schlagen offene Wertungen (`Wertung.und` mit `nein` links und rechts; `anspruch` prüft `ueberschritten` zuerst).
* Funde unten betreffen Lesarten, Randbedingungen und Prosa.

## Funde

### Klasse 1

**1.1 `StudHG/Vertrag.lean`, Abschnitt `## Befunde`, 2. Punkt (zu `wirksamesEnde_le_vereinbart`) und `wirksamesEnde_ge_gesetzlich`.**
Der Befund sagt: „Eine vereinbarte längere Frist kann das gesetzliche Ende nie hinausschieben (`wirksamesEnde_le_vereinbart`)“.
Der Satz beweist das Gegenteil der Aussage: `Datum.le (wirksamesEnde …) vereinbart`, also das wirksame Ende liegt nie **nach dem
vereinbarten** Ende (und nur unter der Hypothese `Datum.le (kuendigungsende k) vereinbart`). Eine längere vereinbarte Frist schiebt
das Ende sehr wohl über das gesetzliche hinaus (`wirksamesEnde_beispiele`, Zeile 1: 31. 7. 2027 statt 31. 12. 2026). Auch
„ein früheres als der Ablauf des Folgemonats gibt es nie (`wirksamesEnde_ge_gesetzlich`)“ nennt die Hypothese (vereinbart ist nicht
kürzer als das gesetzliche Ende) nicht.
Vorschlag: „Das wirksame Ende liegt nie nach dem vereinbarten Ende (wenn dieses nicht vor dem Ablauf des Folgemonats liegt) und nie
vor dem Ablauf des Folgemonats unter derselben Annahme.“

**1.2 `StudHG/Vertrag.lean`, `anhoerungNoetig` / `betreiberkuendigung` (`angehoert = false` ergibt feststehend `nein`).**
Wortlaut § 12 Abs 6: „In Zeiten, in denen die Heimvertretung nicht zusammentreten kann, darf der Studentenheimbetreiber bei Gefahr
in Verzug die Kündigung oder eine Vertragsauflösung nach Abs. 5 ohne Anhörung der Heimvertretung aussprechen.“ Ebenso § 8 Abs 2
Satz 1 (ohne Heimvertretung nach zwei Monaten sind Anhörungen entbehrlich) und § 12 Abs 2 Satz 2 (Anhörung durch Sprecher oder
Ombudsstelle). Das Modell meldet bei fehlender Anhörung für Z 2, 3 und 6 feststehend `nein`; in diesen Ausnahmen wäre das
Ergebnis nicht `nein`. Der Dateikopf listet unter „Nicht modelliert“ nur die Verständigungspflicht nach Abs 6 Satz 2 und
Abs 2 Satz 2, nicht aber, dass der Mangel „keine Anhörung“ ausnahmsweise entfällt. Das widerspricht „feststehend schlägt offen“
nicht, wohl aber der ehrlichen Aussage des Ergebnisses (ein feststehendes `nein`, das das Gesetz in Ausnahmen nicht trägt).
Vorschlag: Feld `anhoerungEntbehrlich : Bool` (Tatsachenfeststellung) oder das Ergebnis bei fehlender Anhörung auf `offen`
abschwächen und die Ausnahmen ausdrücklich unter „Nicht modelliert“ nennen.

### Klasse 2

**2.1 `StudHG/Vertrag.lean`, `wirksamesEnde` (Semesterende vor Ablauf des Folgemonats).** Die Bedingung
`Datum.le (kuendigungsende k) semesterende` steht nur im Docstring und im Beispiel, **nicht in `## Lesarten`** im Dateikopf.
Liegt das Semesterende vor dem Ablauf des Folgemonats (Beispiel 4: Semesterende 15. 12. 2026, Kündigung 30. 11. 2026), liefert das Modell
das vereinbarte Ende 31. 7. 2027, also das für den Heimbewohner ungünstigste. Wortlaut: „jedoch ist eine Kündigung zum
Semesterende jedenfalls wirksam, wenn diese für das Wintersemester bis zum 30. November … erfolgt“. Drei Lesarten sind möglich:
Semesterende (wörtlich), Ablauf des Folgemonats (gesetzliche Untergrenze, Satz 1), vereinbartes Ende (Modell). Der Docstring nennt
das Ergebnis „das früheste, das ein Satz dem Heimbewohner gibt“; das trifft hier nicht zu (Satz 1 gäbe den 31. 12. 2026).
Vorschlag: in `## Lesarten` aufnehmen und in diesem Fall mindestens `kuendigungsende k` zurückgeben (oder das Ergebnis als offen
führen); Docstring „früheste“ anpassen.

**2.2 `StudHG/Verlaengerung.lean`, `anspruch` / `ueberschritten` (Funktionärssemester).** Abs 8 Satz 5: „… ist der Benützungsvertrag um
jeweils ein Semester für je zwei Jahre Tätigkeit über die eineinhalbfache Studiendauer hinaus zu verlängern.“ Das Modell hebt nur
die Grenze an und verlangt darüber hinaus in Bundesheimen weiterhin Bedürftigkeit und günstigen Studienfortgang (`und sozial guenstig`).
Ob der Satz 5 diese Voraussetzungen ersetzt (er steht ohne Bedingung) oder nicht, sagt das Gesetz nicht; die Lesarten nennen nur
die Zählung „je zwei Jahre“ und die Beschränkung auf Bundesheime. Außerdem rechnet das Modell die Funktionärssemester in die
Grenze des **Anspruchs nach Abs 7**, Satz 5 ist aber eine Verlängerung „über die eineinhalbfache Studiendauer hinaus“.
Vorschlag: beide Punkte als Lesart nennen.

**2.3 `StudHG/Vertrag.lean`, `Kuendigungslage.grundLiegtVor` (Z 6, auch Z 5).** Der Feldkommentar sagt selbst: „Z 6: ob der Verstoß
grob ist, eine Wertung“, und Tatsache (Verstoß gegen eine Pflicht) und Rechtsfrage (grob) liegen in **einer** `Wertung`.
AGENTS 3.2 verlangt getrennte Felder oder Schritte. Folge: Steht fest, dass kein Verstoß vorliegt, kann das Modell das nicht
als feststehend ausdrücken.
Vorschlag: `verstossFeststeht : Bool` plus `grob : Wertung` für Z 6, analog für Z 5 (Tat und Schuld).

**2.4 `StudHG/Heimbetrieb.lean`, `zutritt .gefahr => .zuGewaehren`.** Wortlaut: „Zur Abwendung einer unmittelbar drohenden Gefahr ist
eine Ankündigung vor Betreten eines Heimplatzes nicht erforderlich“. Das Gesetz sagt, dass keine Ankündigung nötig ist, nicht
ausdrücklich, dass der Bewohner Zutritt zu gewähren hat (und nicht nur „bevollmächtigte Personen“ betreten). `## Lesarten`
kennzeichnet nur `nichtZuGewaehren` (fehlende Ankündigung), nicht diese Gleichsetzung; `frage_zutritt` gibt sie als Antwort
weiter („Bei unmittelbar drohender Gefahr … braucht es keine Ankündigung“ ist dort richtig formuliert, der Lean-Satz nennt aber
`zuGewaehren`).
Vorschlag: Lesart ergänzen oder `.gefahr` als eigenes Ergebnis `ohneAnkuendigungZulaessig` führen.

### Klasse 3

**3.1 `StudHG/Vertrag.lean`, `betreiberkuendigung`: keine Nicht-Leerheit.** Kein Beispiel erreicht `ja` oder `offen`
(z. B. Z 4 mit `rueckstandMonate = 2`, gemahnt: `ja`; Z 6 mit gemahnt, angehört, `grundLiegtVor = .offen`: `offen`). Für die Grenze
`2 ≤ n` fehlt der Satz für den ersten Wert, der passt (`n = 2`). Für die im Docstring genannte fehlende Anhörung gibt es keinen
Satz (nur `…_ohne_mahnung` und `…_rueckstand_zu_kurz`).
Vorschlag: drei `decide`-Beispiele (`ja`, `offen`, `nein`) und `betreiberkuendigung_ohne_anhoerung` (für Z 2, 3, 6).

**3.2 `StudHG/Vertrag.lean`, Abschnitt „Kündigung und Auflösung durch den Betreiber (§ 12 Abs 1, 2, 5, 6)“.** Abs 5 (Auflösung mit
sofortiger Wirkung) und Abs 6 Satz 1 sind zitiert, aber nicht modelliert und stehen nicht unter „Nicht modelliert“. Auch die
Kündigungswirkung der Betreiberkündigung (§ 12 Abs 1 Einleitung: „frühestens zum Ablauf des nächstfolgenden Kalendermonats“,
„vor Ablauf der Vertragsdauer“) ist nicht modelliert, nur für den Heimbewohner (`kuendigungsende`).
Vorschlag: unter „Nicht modelliert“ nennen; Überschrift anpassen.

**3.3 `StudHG/Vertrag.lean`, `Vertragsart.studienanfaenger24` / `unterjaehrig24`.** Die Voraussetzungen von Abs 2 (Studienanfänger,
ausdrückliches Verlangen, nachweisliche Information) und die Vorgabe von Abs 5 (`kuerzer ende` nur kürzer als das Regelende) werden
nicht geprüft und stehen nicht unter „Nicht modelliert“.

**3.4 `StudHG/Heimbetrieb.lean`, „Nicht modelliert“:** § 15 Abs 3 Satz 1, 2 und 4 (Einvernehmen, Nichteinigung,
Kenntnisnahme „rechtzeitig vor Vertragsverlängerung“) fehlen in der Liste (genannt sind § 15 Abs 1, 2 und 4).

### Klasse 4

**4.1 `StudHG/Vertrag.lean`, Dateikopf `## Rechtsprechung`:** „das Ergebnis `Aufloesung` unten“. Eine Deklaration `Aufloesung` gibt es
nicht (Modul enthält nur `Kuendigungslage`/`betreiberkuendigung`, Ergebnis `Wertung`). Beim Linkcheck (`verify/check_links.sh`) wird der
Name in Code-Schrift als unauflösbar gemeldet. Vorschlag: Satz umformulieren oder streichen.

**4.2 `StudHG/Vertrag.lean`, Befund 3:** „offene Wertungen bleiben offen, nie zu `ja` oder `nein` gepresst
(`betreiberkuendigung_monoton`)“. Der Satz beweist nur Monotonie (offen unterhalb von allem), nicht „bleiben offen“; erst die
fehlenden `offen`-Beispiele (3.1) zeigen, dass der Ausgang erreichbar ist.

**4.3 `StudHG/Vertrag.lean`, `wirksamesEnde`:** Der Parameter `semesterfrist : Bool` ist von `k` entkoppelt (Eingaben wie
`semesterfrist = true` bei Kündigung am 1. 12. sind möglich); die Kopplung steht nur im Docstring und in `frage_semesterkuendigung`.
Der Befund „Das Semesterfenster ist nach vorn offen“ (z. B. Kündigung im Sommer für das Winter-Semesterende) beruht auf „bis zum“
und gehört als Lesart in den Kopf.

**4.4 `StudHG/Verlaengerung.lean`, Befund 1:** Grammatikfehler „reicht ein feststehendes fehlende soziale Bedürftigkeit …“ (Zeile 52 f.).

**4.5 `StudHG/Heimbetrieb.lean`, Befund Kaution:** „jeder zulässige Betrag liegt unter oder bei der Grenze (`kaution_monoton` …)“:
Das ist die Definition; `kaution_monoton` beweist „eine kleinere Kaution bleibt zulässig“. Nur den zweiten Teil behalten.

**4.6 `StudHG/Heimbetrieb.lean`, Lesart § 8 Abs 2:** „bis zu diesem Tag die Heimvertretung noch eingerichtet werden kann“ ist
mehrdeutig (schließt „dieser Tag“ ein?); das Modell lässt das Recht an diesem Tag (`≤`) beginnen. Außerdem wird `eingerichtet` am
Tag `heute` geprüft, nicht am Fristende: Wird die Heimvertretung nach dem 1. 11. noch eingerichtet, schließt das Modell das
Recht wieder aus. Beides als Lesart nennen.

**4.7 `StudHG/Heimbetrieb.lean`, „Nicht modelliert“:** Der Hinweis auf den „Widerspruch im Text“ von § 8 Abs 2 (Satz 1 „zwei Monate“,
Satz 2 „ersten Monats“) ist eine mutmaßliche Textunstimmigkeit im geltenden Gesetz. Nach AGENTS 4 Nr. 8a gehört dafür ein Issue
und `site/fehler/<name>.md` (nur Belegtes: RIS `NOR40212079`, Wortlaut Satz 1 und 2).

**4.8 `Fragen/Studentenheim.lean`, `frage_semesterkuendigung`:** Doppelfrage („am 30. November, und am 1. Dezember?“) mit Antwort „Ja
… nein“ und nicht mit Ja/Nein begonnen. „Nein am 1. Dezember“ ist missverständlich: Kündigen kann der Heimbewohner auch am 1. 12.,
nur wird das Semesterende nicht nach § 12 Abs 3 Satz 2 „jedenfalls“ wirksam; die Antwort erklärt das im Folgesatz. Vorschlag: zwei
Fragen oder „Kann ich … zum Ende des Wintersemesters kündigen, wenn ich am 30. November kündige?“. Ebenso `frage_verlaengerung`:
„Regelstudiendauer“ statt des Fachbegriffs „studienrechtlich vorgesehene Studiendauer“ (AP-10-Lehre).

## Zählung

* Klasse 1: 2 (1.1, 1.2)
* Klasse 2: 4 (2.1 bis 2.4)
* Klasse 3: 4 (3.1 bis 3.4)
* Klasse 4: 8 (4.1 bis 4.8)
* Kein Fund zu verdrehten Ungleichungen, Rundung, falschen Zitaten oder stillen Defaults.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 1.1 (Befund zu `wirksamesEnde_le_vereinbart` / `_ge_gesetzlich`) | Befund in `StudHG/Vertrag.lean` neu gefasst, Annahmen der beiden Sätze genannt. |
| Klasse 1.2 (Ausnahmen bei der Anhörung) | Unter „Lesarten“ und „Nicht modelliert“ ausgewiesen (§ 12 Abs 2 Satz 2, Abs 5, Abs 6); neuer Satz `betreiberkuendigung_ohne_anhoerung`. |
| Klasse 2 (Semesterende vor Folgemonat; Funktionärssemester; Z 6 Tat/Wertung; Gefahr) | Je als Lesart im Dateikopf gekennzeichnet (`Vertrag`, `Verlaengerung`, `Heimbetrieb`). |
| Klasse 3 (Beispiele `ja`/`offen`; Abs 5 und 6; Abs 2 und 5 des § 5a; § 15 Abs 3) | `betreiberkuendigung_beispiele` mit allen drei Ausgängen; „Nicht modelliert“ ergänzt. |
| Klasse 4 (nicht vorhandene Deklaration, Fragen, Fachbegriff) | Kopf korrigiert; Doppelfrage geteilt; „studienrechtlich vorgesehene Studiendauer“ in der Frage. |
| Widerspruch § 8 Abs 2 (zwei Monate / erster Monat) | Im Kopf von `Heimbetrieb` unter „Nicht modelliert“ festgehalten; kein Issue und keine Datei `site/fehler/` angelegt (der Fork darf nichts auf upstream eröffnen); Hinweis in PR.md. |
