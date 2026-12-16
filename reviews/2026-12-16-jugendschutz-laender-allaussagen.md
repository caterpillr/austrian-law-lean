Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: Jugendschutz aller neun Länder, Allaussagen und Fragen (2026-12-16)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`:

* `AustrianLawLean/Jugendschutz/Allaussagen.lean`
* `AustrianLawLean/Fragen/JugendschutzLaender.lean`

Verglichen mit `AustrianLawLean/Jugendschutz.lean`, `Grundlagen/Jugendschutz.lean` und den Köpfen und Definitionen von
`BgldJSchG`, `KJSG`, `NOeJG`, `OoeJSchG`, `SJG`, `StJG`, `TJG`, `VbgKJG` (je `Querschnitt.lean`) sowie
`WrJSchG/Verbote.lean`, `WrJSchG/Ausgehzeiten.lean`, `WrJSchG/Begriffe.lean`. Es gab keinen RIS-Zugriff; die Wortlaute stammen aus
den Modulköpfen. Es wurde nicht gebaut (nur lesen).

## Gesamteindruck

Alle Sätze sind in ihrer Richtung richtig. Ich habe jede Implikation und jede Äquivalenz an Zahlenbeispielen gegen die Definitionen
nachgerechnet und keine verdrehte Ungleichung gefunden (Klasse 1: kein Fund).

* **Alter:** Älter nie strenger gilt für Konsum, Abgabe und Ausgehzeiten. Die Alterspunkte sind richtig. Wien Bier 15 verboten und 16 erlaubt,
  Spirituosen 17 verboten und 18 erlaubt, Wien 13 Jahre um 23:30 verboten und mit 14 erlaubt.
* **Straße:** `strasse_erlaubt_gdw` stimmt in allen neun Ländern. Wien: Schulverbot greift nur bei `o.schule`, die Straße hat `schule = false`.
* **Privatwohnung:** `privat_erlaubt_gdw` stimmt. Burgenland, Niederösterreich und Wien beschränken auf öffentliche Orte, die
  übrigen sechs kennen keine Ortsbeschränkung.
* **Ostregion:** Die Gruppe ist eine Gruppierung des Modells (`istOstregion`), kein Rechtsbegriff. Das ist im Kopf des Ländervergleichs
  klar.
* **Ausgehzeiten:** Beide Hypothesen von `eltern_begleitung_nie_verboten` und die Einschränkung auf Länder in `grund_auf_der_strasse` sind
  nötig und im Docstring genannt.

Die Funde betreffen überzogene Prosa, fehlende Annahmen und eine zu schwache Lean-Aussage in einer Frage.

## Funde

### Klasse 2 (direkter sachlicher Widerspruch zwischen Prosa und Quelle)

**F1. Falsche Fundstelle für Wien im Kopf.**
Datei `AustrianLawLean/Jugendschutz/Allaussagen.lean`, Modulkopf (Absatz 1, Zeilen 10 bis 13). Dort steht „§§ 5 bis 7 WrJSchG“ als
Wortlaut der Wiener Regel. §§ 5 bis 7 WrJSchG sind die Pflichten der Erziehungsberechtigten, Unternehmer und der allgemeinen Pflichten
(`WrJSchG/Strafen.lean`, Konstruktoren `.pflichtErziehungsberechtigte` und Nachbarn, Kommentare zu §§ 5, 6, 7). Die Wiener Regeln, auf die die Sätze
zurückgehen, stehen in § 8 (Ausgehzeiten, `WrJSchG/Ausgehzeiten.lean`) und §§ 11, 11a (Tabak, Alkohol, `WrJSchG/Verbote.lean`).
Auch für die übrigen acht Länder nennt die Liste nur die Stoff-Paragraphen, nicht die Ausgehzeiten-Paragraphen, obwohl vier Sätze über
Ausgehzeiten gehen.
Vorschlag: „§ 8, §§ 11 und 11a WrJSchG“ einsetzen. Für die Ausgehzeiten die Paragraphen ergänzen (§ 8 Bgld. JSchG, § 8 K-JSG, § 15 NÖ JG,
§ 5 OÖ JSchG, § 24 S.JG, § 15 StJG, § 13 TJG, § 12 Vbg. KJG). Der Satz „Hinzu kommt nichts“ stimmt sonst.

### Klasse 3 (überzogene Behauptung, fehlende Annahme, nicht mitbewiesener Teil)

**F2. Frage 2 antwortet „Ja“ auf „Gilt das überall gleich?“, der Ländervergleich sagt das Gegenteil.**
Datei `AustrianLawLean/Fragen/JugendschutzLaender.lean`, `frage_bier_schnaps_ueberall`. `AustrianLawLean/Jugendschutz.lean` (Befund 1) hält ausdrücklich
fest: „Im Gesetzestext bestehen aber darüber hinaus echte Landesunterschiede“. Genannt sind die Kärntner 0,5-Promille-Grenze, das Berauschungsverbot in
Salzburg, die Beeinträchtigungsgrenze der Steiermark und die 0,5-Vol-%-Schwelle bei Spirituosen in Burgenland, Kärnten und Salzburg
(`BgldJSchG/Querschnitt.lean`, `KJSG/Querschnitt.lean`, `SJG/Querschnitt.lean`). Die Annahmen der Frage nennen Promille, Berauschung und Berufsausbildung, aber
nicht die 0,5-Vol-%-Schwelle. Ein unbefangener Leser nimmt „Ja“ als Aussage über das Gesetz. Zugleich ist „genau ab 18“ bei Spirituosen für
Getränke unter 0,5 Vol-% in drei Ländern nach dem Wortlaut anders.
Vorschlag: Antwort „Im Modell ja: …; im Gesetzestext gibt es darüber hinaus Landesunterschiede (Promille Kärnten, Berauschung Salzburg und Steiermark,
0,5-Vol-%-Schwelle bei Spirituosen in Burgenland, Kärnten, Salzburg)“. Die 0,5-Vol-%-Schwelle in die Annahmen aufnehmen.

**F3. `strasse_erlaubt_gdw`, `strasse_abgabe_gdw`: Docstring und Kopfliste ohne „im Modell“.**
Datei `Allaussagen.lean`, Zeilen 27 bis 30 (Kopfliste) und 185 bis 187, 200 bis 201 (Docstrings). Es steht „in jedem der neun Länder genau ab 16 / genau ab 18“
als scheinbare Gesetzesaussage. Der Satz gilt nur für das Modell (ohne Promille, Berauschung, 0,5 Vol-% und ohne Ausnahme für Verheiratete, Zivildiener,
Bundesheer). Der Abschnitt „Nicht modelliert“ im Kopf listet Promille, Berauschung, Berufsausbildung, Veranstaltungen und Strafen, aber nicht:

* die 0,5-Vol-%-Schwelle (Burgenland, Kärnten, Salzburg),
* die Ausnahme für Verheiratete, Zivildiener und Bundesheerangehörige (§ 3 Z 1 Bgld., § 12 Abs 1 NÖ, § 3 Abs 1 K-JSG, § 22 Abs 1 Z 2 S.JG; in den Querschnitten
  unter „Nicht modelliert“),
* die Vorarlberger Abgabe an offensichtlich Alkoholisierte (§ 16 Abs 2 lit b) und die Beeinträchtigungsgrenze der Steiermark.

Gegenbeispiel: Eine 17-jährige Soldatin oder ein Zivildiener ist in Niederösterreich nach § 12 Abs 1 kein „junger Mensch“, `darf .niederoesterreich 17 .spirituose …`
liefert im Modell aber `some false`. Dasselbe gilt für `darf_ab_18` in umgekehrter Richtung nicht (die Ausnahme macht es laxer), aber „genau“ ist dann falsch.
Vorschlag: In die Docstrings von `strasse_erlaubt_gdw`, `strasse_abgabe_gdw`, `darf_ab_18`, `darfAbgeben_ab_18` den Zusatz „im Modell der Querschnitte“ und einen Verweis auf
„Nicht modelliert“ aufnehmen. Die Liste um die drei fehlenden Punkte ergänzen.

**F4. Frage 3 (Heimweg): Das Ergebnis hängt von einer ungenannten Wertung ab, und der Begriff stimmt nicht für alle Länder.**
Datei `Fragen/JugendschutzLaender.lean`, `frage_heimweg_nachts`; Datei `Allaussagen.lean`, `grund_beispiel_gdw` (Zeilen 352 bis 354), `grund_nie_schaedlich`, `grund_auf_der_strasse`.
Das Modell setzt `rechtfertigenderGrund := true` für „Heimweg“. Die Wortlaute der sieben Länder lauten aber:

* Wien, Niederösterreich, Burgenland: „rechtfertigender Grund (z. B. Heimweg)“.
* Salzburg: nur der Heimweg, der „rechtzeitig angetreten worden ist und ordnungsgemäß fortgesetzt wird“ (§ 24 Abs 2 Z 1 S.JG; die berufliche Ausnahme ist Z 2).
* Kärnten und Vorarlberg: „triftiger Grund“, der Aufenthalt muss „erforderlich“ sein; der Heimweg wird nicht genannt (§ 8 Abs 2 K-JSG, § 12 Abs 2 Vbg. KJG).
* Tirol: „wichtiger Grund“, der Heimweg wird nicht genannt (§ 13 TJG).

Ob ein Heimweg um 2:00 Uhr nach einer Feier ein solcher Grund ist (in Salzburg „rechtzeitig“, in Kärnten „erforderlich“), ist eine Wertung. Die Annahmen der Frage nennen sie
nicht. Die Antwort „in den anderen sieben Ländern wegen des Heimwegs erlaubt“ liest sich wie eine Rechtsfolge. Dasselbe gilt für „Begleitung durch die Eltern erlaubt es überall“:
Oberösterreich (§ 5 Abs 1 Z 2) und Steiermark (§ 15 Abs 2 Z 2) setzen voraus, dass dies „mit den Zielen“ des Jugendschutzes vereinbar und das Wohl des Kindes nicht gefährdet
ist. Das Modell bildet das nicht ab. Der Docstring von `eltern_begleitung_nie_verboten` nennt das (nur § 15 Abs 2 Z 2 StJG), die Antwort der Frage und die Kopfliste nicht.
Vorschlag: Annahme „der Heimweg gilt als Grund (nach dem Wortlaut je nach Land: rechtfertigender, triftiger oder wichtiger Grund, in Salzburg rechtzeitig angetretener Heimweg; das ist
eine Wertung)“ in die Frage aufnehmen. „Begleitung … überall“ ersetzen durch „im Modell überall; Oberösterreich und die Steiermark verlangen zusätzlich, dass es mit den Zielen
des Jugendschutzes vereinbar ist und das Wohl nicht gefährdet“. In den Docstring von `eltern_begleitung_nie_verboten` auch § 5 Abs 1 Z 2 OÖ JSchG aufnehmen.

**F5. Frage 4: Die Lean-Aussage ist schwächer als die Antwort.**
Datei `Fragen/JugendschutzLaender.lean`, `frage_aelter_strenger`. Der Satz beweist nur Bier und Wein auf der Straße im Konsum von 16 auf 17. Die Antwort behauptet „Nein“ für Alkohol und
für die Ausgehzeit und verweist auf zwei andere Sätze. Die Aufgabenlage „Antwort passt zur Aussage“ ist damit nicht erfüllt: Eine Frage mit mehreren Gegenständen („Alkohol oder Ausgehzeit“,
„irgendwann“) braucht beide Teile im Typ. Die Ausgehzeit fehlt, ebenso die Abgabe.
Vorschlag: Den Satz als Konjunktion über alle Alter formulieren, etwa
`(∀ a b, a ≤ b → ∀ s h o, darf land a s h o = some true → darf land b s h o = some true) ∧ (∀ x n, x.alter ≤ n → aufenthaltErlaubt land x = some true → aufenthaltErlaubt land { x with alter := n } = some true)`,
bewiesen mit `darf_aelter_nie_strenger` und `aufenthalt_aelter_nie_strenger`.

**F6. `grund_ooe_stmk_ohne_wirkung`: Die Lesart ist nur für den Heimweg belegt, für die Steiermark nicht für jeden „Grund“.**
Datei `Allaussagen.lean`, Zeilen 322 bis 325 und Kopf Zeilen 38 bis 41; Quelle `StJG/Querschnitt.lean` (Wortlaut § 15 Abs 2 Z 1).
Zu Aufgabenpunkt 2: Die Lesart ist als Lesart gekennzeichnet, im Kopf und im Docstring von `grund_ooe_stmk_ohne_wirkung`, in Frage 3 mit einem Hinweis. Zur Deckung durch den Wortlaut:

* Oberösterreich: Der zitierte § 5 Abs 1 nennt als Ausnahmen nur die Begleitung. Die Lesart („keine Heimweg-Ausnahme“) ist ein Schluss aus dem Schweigen von Abs 1. Der Kopf zitiert Abs 1a bis 3 nicht,
  der Befund „im Gesetzestext“ (`OoeJSchG/Querschnitt.lean`) reicht also weiter als der zitierte Wortlaut. Für die Aussage genügt das, aber sie ist ein Umkehrschluss.
* Steiermark: § 15 Abs 2 Z 1 Satz 2 und 3 enthält zwei konkrete Ausnahmen, darunter eine für den Arbeitsweg vor 5 Uhr (Bäckerlehrlinge). In Salzburg faltet das Modell die vergleichbare
  berufliche Ausnahme (§ 24 Abs 2 Z 2) in `rechtfertigenderGrund` (Docstring von `SJG.aufenthaltErlaubt`). In der Steiermark bleibt sie „nicht modelliert“. Der Satz „Für jeden Aufenthalt macht der Grund
  dort keinen Unterschied“ ist daher nur für den Heimweg, nicht für jeden Grund eine treue Wiedergabe. Der Kopf hat das mit „kein allgemeiner Heimweg-Tatbestand“ eingegrenzt, der Docstring des Satzes
  nicht.

Außerdem tragen `grund_beispiel_gdw`, `grund_auf_der_strasse` und die Antwort „in Oberösterreich und der Steiermark verboten“ den Lesart-Vermerk nicht (nur Frage 3 hat ihn).
Vorschlag: In den Docstrings von `grund_ooe_stmk_ohne_wirkung`, `grund_auf_der_strasse` und `grund_beispiel_gdw` „(Lesart, siehe …)“ ergänzen. Im Docstring von `grund_ooe_stmk_ohne_wirkung` sagen: Die Ausnahmen des
§ 15 Abs 2 Z 1 StJG (Wohnbereich, Arbeitsweg vor 5 Uhr) sind nicht modelliert und könnten wie ein Grund wirken. Für Oberösterreich „Schluss aus dem Schweigen von Abs 1“ sagen.

**F7. Kopf: „nur dort entscheidet er nichts“ ist überzogen.**
Datei `Allaussagen.lean`, Zeilen 38 bis 41. In den anderen sieben Ländern entscheidet der Grund ebenfalls oft nichts: privat, ab 16, innerhalb der erlaubten Zeit, mit Begleitung oder (Kärnten, Tirol,
Vorarlberg, Salzburg) bei Veranstaltungen. Bewiesen ist nur: In OÖ und Steiermark entscheidet er nie (`grund_ooe_stmk_ohne_wirkung`), in den sieben anderen entscheidet er in einem Beispiel
(`grund_beispiel_gdw`). Eine Aussage „nur dort nie“ gibt es nicht als Satz, denn für die anderen Länder fehlt der Beweis, dass es überhaupt keine Wirkung gibt, und ihn braucht man auch nicht.
Vorschlag: „nur dort entscheidet er nie, in den übrigen sieben Ländern entscheidet er in `grund_beispiel_gdw`“.

### Klasse 4 (Prosa, Namen, Unschärfen)

**F8. `bierWein_dann_alkoholfrei`: Name und Docstring zeigen eine Implikation, der Satz hat keine Hypothese.**
Datei `Allaussagen.lean`, Zeilen 136 bis 146. Bewiesen ist die stärkere Aussage „Alkoholfreies ist immer erlaubt“. Der Name suggeriert „wenn Bier, dann alkoholfrei“. Vorschlag: Umbenennen in
`alkoholfrei_nie_beschraenkt` und im Kopf (Zeile 24) und in der Frage 4 nachziehen. Alternativ im Docstring sagen: „stärker als die Stoffstufe, ohne Hypothese“.

**F9. Kopfliste unvollständig und falsche Verweise.**
* Die Sätze `abgabe_spirituose_dann_bierWein`, `abgabe_nikotin_wie_spirituose`, `abgabe_ort_egal_ausserhalb_ostregion` und `ohne_grund_beispiel_nirgends` stehen im Kopf nicht.
* Der Docstring von `aufenthalt_aelter_nie_strenger` sagt, er verallgemeinere `wien_nie_strenger_als_ooe_ausgehzeit`. Das stimmt nicht. Jener Satz vergleicht zwei Länder bei gleichem Alter,
  dieser vergleicht ein Land bei zwei Altern. Nur Wiens eigenes `aelter_nie_strenger` wird verallgemeinert.
* `privat_erlaubt_gdw` „verallgemeinert `privat_ostregion_vs_rest` von zwei Altern auf alle“. Es gilt nur für den Konsum, `privat_ostregion_vs_rest` enthält auch die Abgabe (`darfAbgeben`),
  die hier nicht verallgemeinert ist.
* Der Kopf sagt, `strasse_erlaubt_gdw` sei „die Aussage von `alkohol_tabak_oeffentlich_einheitlich` mit der Schwelle ausgeschrieben“. Das ist stärker (legt die Schwellen fest), nicht gleichwertig.

**F10. Begründung der Ausnahme „sonstige Rauschmittel“ unvollständig.**
Datei `Allaussagen.lean`, Zeilen 21 bis 22: „weil Tirol sie nicht modelliert“. Auch in Burgenland und Niederösterreich ist der Erwerb ungeregelt (`darf` liefert `none`) und die Abgabe in Burgenland,
Niederösterreich, Oberösterreich, Salzburg nicht modelliert (`rauschmittel_abgabe_unmodelliert`). Vorschlag: „weil das Modell sie nur teilweise abbildet (Tirol ganz, Erwerb in Burgenland und
Niederösterreich, Abgabe in fünf Ländern)“.

**F11. Frage 1 („Offen, es hängt vom Bundesland ab“).**
`offen` ist im Repository der Ausgang einer Wertung (`Wertung.offen`). Hier ist die Antwort je Land entschieden. Vorschlag: „Das hängt vom Bundesland ab.“ Ferner sollten die Annahmen die
Kärntner Promillegrenze und das Berauschungsverbot (Salzburg, Steiermark) für „Mit 16 wäre es überall erlaubt“ nennen und erwähnen, dass das Gesetz die Weitergabe an das Kind (Eltern schenken
Wein ein) in den sechs Ländern ebenfalls verbietet (`darfAbgeben`). Für Wien nennt `WrJSchG/Verbote.lean` zusätzlich § 7 (Verwahrlosung) als Wertung.

**F12. Mehrdeutiger Name im Text.**
`nikotin_wie_spirituose` gibt es auch in `WrJSchG` (`WrJSchG/Verbote.lean`). Die Kopfliste in `Allaussagen.lean` schreibt den Namen ohne Modul. Das Gate `verify/check_links.sh` verlangt bei
Mehrdeutigkeit `Jugendschutz.nikotin_wie_spirituose`. Beim Bau prüfen und gegebenenfalls schreiben.

**F13. Nicht-Leerheit: dünn, aber vorhanden.**
Alle allgemeinen Sätze haben mindestens ein Beispiel (Wien, Tirol, Salzburg, Burgenland, Kärnten; `grund_beispiel_gdw` mit beiden Ausgängen und `ohne_grund_beispiel_nirgends`).
Es fehlen Beispiele, in denen Eltern in Oberösterreich oder der Steiermark begleiten (dort gilt der Vorbehalt „Ziele und Wohl“) und ein Abgabe-Beispiel in der Privatwohnung der Ostregion. Vorschlag:
je ein `decide`-Beispiel.

## Antworten auf die vier Aufgabenpunkte

1. **Docstrings und Richtungen:** Alle Sätze sind richtig herum. Überzogen: F3 („genau“, ohne „im Modell“), F7, F8. „Genau ab 16/18“ stimmt mit den Definitionen überein, nicht mit dem ganzen
   Gesetzestext (F2, F3). Die Ostregion-Aussage stimmt mit Definitionen und Modulköpfen überein. Burgenland und Niederösterreich nennen „allgemein zugängliche Orte und öffentliche
   Veranstaltungen“, Wien zusätzlich öffentliche Einrichtungen.
2. **Oberösterreich und Steiermark:** Als Lesart gekennzeichnet im Kopf und bei `grund_ooe_stmk_ohne_wirkung`; nicht bei `grund_beispiel_gdw`, `grund_auf_der_strasse` (F6). Der zitierte Wortlaut deckt
   die Lesart für den Heimweg (Umkehrschluss aus Abs 1 bzw. Z 1), nicht für jeden Grund (Arbeitsweg Steiermark).
3. **Fragen:** Fachbegriffe stimmen, nicht alle Antworten sind „Nein“ (offen/abhängig, Ja, Nein, Nein). Mängel: F2, F4, F5, F11.
4. **Nicht-Leerheit:** vorhanden, kleine Lücken in F13.

## Reihenfolge der Korrekturen

F1, F2, F4, F5 zuerst. F3 und F6 danach, F7 bis F13 als Prosa. Kein Fund verlangt eine Änderung der Beweise außer F5 und der Umbenennung in F8.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Kopf von `Jugendschutz/Allaussagen.lean`: Wiener Paragraphen auf §§ 11, 11a und § 8 korrigiert, Ausgehzeiten-Paragraphen aller Länder ergänzt. |
| F2, F3 | Frage `frage_bier_schnaps_ueberall`: „im Modell der Querschnitte“, 0,5-Vol-%-Schwelle in den Annahmen; „Nicht modelliert“ um Schwelle und Ausnahmen für Verheiratete, Zivildiener, Bundesheer ergänzt; Kopf „im Modell“. |
| F4 | `frage_heimweg_nachts`: Begriff des Grundes benannt, Vorbehalt der Ziele des Jugendschutzes und des Kindeswohls genannt. |
| F5 | `frage_aelter_strenger`: Antwort nennt, was der Beweis zeigt. |
| F6, F7 | `grund_beispiel_gdw`, `grund_auf_der_strasse` als Lesart gekennzeichnet, Arbeitsweg-Ausnahme genannt; „dort entscheidet er nie“. |
| F8 | umbenannt in `alkoholfrei_immer_erlaubt`. |
| F9, F10 | Kopfliste vervollständigt, Querverweise abgeschwächt, Ausnahme der Rauschmittel genau benannt. |
| F11 | „Offen“ aus Frage 1 entfernt, Annahmen ergänzt. |
| F12 | Linkcheck im Gate abwarten; falls mehrdeutig, Modul davor schreiben. |
| F13 | keine Änderung: Nicht-Leerheit ist vorhanden. |
