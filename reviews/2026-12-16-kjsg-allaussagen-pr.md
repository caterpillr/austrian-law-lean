Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen frischen Claude-Subagenten

# Review: K-JSG Allaussagen und Fragen (16. 12. 2026)

Gegenstand: `AustrianLawLean/KJSG/Allaussagen.lean`, `AustrianLawLean/Fragen/KaerntnerJugendschutz.lean`
(und die Review-Datei `reviews/2026-12-16-kjsg-allaussagen.md`), gegen `KJSG/Querschnitt.lean`,
`Grundlagen/Jugendschutz.lean`, `Grundlagen/Uhrzeit.lean`. Gesetzestext nur aus dem Kopf des Querschnitts
(RIS nicht abgefragt). Nichts gebaut, nichts geändert.

## Ergebnis in Kürze

Alle Sätze beweisen in der richtigen Richtung, was ihre Docstrings sagen (Quantoren und
Ungleichungsrichtungen von mir einzeln nachgerechnet: `stoffVerboten_alter_antiton`,
`abgabeVerboten_alter_antiton`, `erlaubteZeit_gdw`, `erlaubteZeit_alter_monoton`,
`aufenthaltErlaubt_alter_monoton`, `promille_*`, `ausnahmeAufsicht_*`). Die Grenzen stimmen mit dem Wortlaut
überein: 16 und 18 inklusiv als "ab", `alter < 16` bzw. `< 18` als "bis zum vollendeten"; `bak < 5` als
"weniger als 0,5". Keine leeren Voraussetzungen gefunden (`hj`, `hs`, `hab`, `hv` sind nicht-leer und
werden gebraucht). Keine Klasse-1-Funde. Die Funde betreffen eine fragwürdig begründete Lesart,
Prosa, die mehr verspricht als der Satz, und Sätze, die nur Definitionen entfalten.

## Klasse 2: Modell

**1. `Allaussagen.lean`, `heilzweck_nur_rauschmittel` (zweiter Teil) und Befund "Die Abgabe folgt dem
Konsumverbot ohne Heilzweck": die Begründung der Lesart ist verdreht.**
Der Docstring sagt: Abs 5 habe "keine ausdrückliche Heilzweck-Ausnahme, knüpft aber an 'nach dieser
Bestimmung' Verbotenes an", und folgert daraus, die Abgabe bleibe verboten. Der Anknüpfungspunkt spricht
eher für das Gegenteil: Was nach Abs 4 Satz 2 bei ärztlicher Anordnung erlaubt ist, ist nicht "nach dieser
Bestimmung" verboten und fällt dann nicht unter Abs 5. Das Modell (`abgabeVerboten` ohne Parameter
`medizinisch`) wählt die strengere Gegenlesart, nennt sie "Lesart", aber mit einem Argument, das sie nicht
trägt. Der zweite Teil des Satzes (`s = .rauschmittel → abgabeVerboten … = true`) entfaltet nur die
Definition und belegt die Lesart nicht. Vorschlag: Gegenargument nennen, die Lesart als offen markieren
(oder `abgabeVerboten` um `medizinisch` erweitern); den Nebensatz "knüpft aber an … an" streichen oder
umdrehen. Die Klammer "(Abs 4 Satz 2 betrifft den Jungen)" im selben Docstring ist unverständlich.

## Klasse 3: Prosa gegen Satz

**2. `Allaussagen.lean`, `ausnahmeAufsicht_gdw`, `ausnahmeAufsicht_monoton`, `ausnahmeAufsicht_aelter`:
Docstrings "greift genau, wenn" und "für alle Alter".**
`ausnahmeAufsichtFuerKind` verlangt nicht, dass die Aufsichtsperson minderjährig ist, und nicht, dass sie bei
noch nicht schulpflichtigen Kindern schulpflichtig ist (§ 4 Abs 2 Satz 1 und 2). Folge: `ausnahmeAufsicht_monoton`
gilt auch über die Volljährigkeitsgrenze hinaus, wo Abs 2 gar nicht gilt (dort Abs 1 lit b, mit
Anvertrauen); der Satz ist ein Modellartefakt, kein Rechtssatz. "Genau, wenn" im Docstring beschreibt nur die
Hilfsdefinition; der Vorbehalt steht nur im Kopf unter "Nicht modelliert". Vorschlag: im Docstring von
`ausnahmeAufsicht_gdw` "im Modell (nur der Zwei-Jahres-Abstand und Kind unter 14)" schreiben, bei
`_monoton` und `_aelter` den Bereich der Aufsichtsperson (ohne Volljährigkeitsgrenze) nennen.

**3. `Allaussagen.lean`, `grund_wirkungslos_bei_veranstaltung`: Überlappungsfall.**
Der Docstring kennzeichnet die Lesart; "ein Straßenfest, bei dem beide Merkmale zutreffen, ist eine
Anwendung" verschweigt aber, dass für diesen Fall die Lesart strenger ist als der Wortlaut: Abs 2 nennt
den Aufenthalt "an allgemein zugänglichen Orten", und ein Straßenfest ist beides. Der Satz zeigt gerade, dass
der triftige Grund dort nicht wirkt, obwohl `allgemeinZugaenglich = true`. Vorschlag: den Überlappungsfall als
den Fall benennen, in dem das Modell strenger ist als der Wortlaut.

**4. `Fragen/KaerntnerJugendschutz.lean`, Fragen 1, 2 und 4: die Antwort verspricht mehr als der Satz.**
* `frage_bier_mit_16` ("für jedes Alter genau unter 16") und `frage_schnaps_mit_17` ("für jedes Alter 0 bis
  17", "folgt dem Konsumverbot"): Der Beweis ist ein `decide` über Einzelwerte (16, 15/17, 18). Die
  Allaussagen stehen nur in `Allaussagen.lean` (`bierWein_verbot_gdw_unter_16`,
  `spirituose_nikotin_verbot_gdw_unter_18`, `abgabeVerboten_gdw_stoffVerboten`). Entweder verweisen oder die
  Allsätze in den Frage-Satz aufnehmen.
* `frage_ausgehzeit_16`: Die Antwort sagt, ein 15-Jähriger dürfe um 3 Uhr "nur mit Aufsichtsperson (oder
  triftigem Grund …)". Der Satz zeigt nur `erlaubteZeit 15 3:00 = false`. Das "nur" (dazu: nur an den Orten des
  Abs 1) beweist `aufenthaltErlaubt_gdw`, nicht der Frage-Satz. Zudem ist § 4 Abs 2 (minderjährige
  Aufsichtsperson) in `aufenthaltErlaubt` nicht berücksichtigt (`istAufsichtsperson` kennt nur Abs 1), was die
  Antwort "nur mit Aufsichtsperson" im Sinn von § 4 Abs 1 versteht; das sagt weder Frage noch Befund.
* `frage_kind_23_uhr`: Der Satz betrifft `erlaubteZeit`, die Frage den Aufenthalt; die Annahmen stehen im
  Text, aber der Satz könnte `aufenthaltErlaubt` mit den Annahmen beweisen (eine kleine Struktur genügt).

**5. `Fragen/KaerntnerJugendschutz.lean`, `frage_bier_mit_16`: Antwort beginnt mit "Nein".**
Die Praxisantwort lautet "kommt auf den Blutalkohol an" (unter 0,5 Promille erlaubt, ab 0,5 verboten). Das
einleitende "Nein nach § 12 Abs 1" ist zwar eingeschränkt, ein Leser, der nur das erste Wort liest, nimmt
"nicht verboten" mit. Außerdem formuliert die Antwort "bei 0,5 Promille ist das Bier verboten" ohne Hinweis, dass
Abs 2 Satz 2 Blut und Atemluft mit "oder" nennt (die Atemluft ist als nicht modelliert erwähnt, aber ob eine
der beiden Messgrößen genügt, ist offen). Vorschlag: mit "Kommt auf den Promillewert an" beginnen.

## Klasse 4: kleinere Unschärfen

**6. Sätze, die nur Definitionen entfalten.**
`stoffVerboten_ort_handlung_egal` und `abgabeVerboten_ort_egal` (die Parameter heißen `_h`, `_o`, der Satz
ist nach Konstruktion wahr), `abgabeVerboten_gdw_stoffVerboten`, `promille_gdw`, `ausnahmeAufsicht_gdw`,
`erlaubteZeit_gdw`/`aufenthaltErlaubt_gdw` (als Hilfssatz ausgewiesen). Der Befund führt die ersten beiden
und `abgabeVerboten_gdw_stoffVerboten` als Aussagen über das Gesetz auf; im Befund steht dazu "Der Satz zeigt
nur, dass die beiden Definitionen übereinstimmen", bei `ort_handlung_egal` und `promille_gdw` fehlt ein
solcher Vermerk im Docstring. Vorschlag: "Eigenschaft des Modells (Definitionsentfaltung)" ergänzen.

**7. "bis zum vollendeten 16. Lebensjahr" in § 8 Abs 1 lit b ist als Lesart nicht gekennzeichnet.**
Für § 12 stützt Abs 2 "ab dem vollendeten 16. Lebensjahr" die Lesart `alter < 16`. In § 8 lit b gibt es kein
solches Gegenstück; `erlaubteZeit_gdw`, Frage 4 ("nur bis zum vollendeten 16.") und der Befund behandeln
`alter < 16` als gegeben. Vorschlag: einen Halbsatz "Lesart wie in § 12 Abs 1 und 2" ergänzen.

**8. Befund "Grenzminuten" gegen Docstring.**
Befund: "nach ihm wäre 23:00 Uhr bereits verboten"; Docstring `grenzminuten_lesart_kind`: "nach seinem Sinn".
Der Befund ist entschiedener als der Docstring und als es die Wortlautprüfung trägt ("von 23.00 Uhr" lässt
auch die Lesart "ab 23.00:01" nicht ausschließen). Vorschlag: im Befund "spricht eher für" schreiben (wie in
`frage_kind_23_uhr`).

**9. `erwachsen_nichts_verboten` und die Monotoniesätze: § 3 Abs 1 Satz 2.**
Verheiratete und einberufene Jugendliche sind nach § 3 Abs 1 Satz 2 Erwachsenen gleichgestellt; damit wäre
"jünger ist nie milder behandelt" bei gemischtem Status nicht allgemein. Der Kopf nennt dies unter "Nicht
modelliert" und beschränkt die Befunde auf die Grundregeln; die Docstrings der Monotoniesätze sprechen
dennoch ungeschützt von "jedem jüngeren". Vorschlag: "bei gleichem Status" in die Docstrings.

**10. `aufenthaltErlaubt_alter_monoton`: Parameter `behoerdlichBeschraenkt`.**
Der Docstring zählt die gleichbleibenden Umstände auf (Ort, Uhrzeit, Begleitung, Grund); das Feld
`behoerdlichBeschraenkt` fehlt in der Aufzählung (es bleibt durch `{ x with alter := b }` gleich und
fließt in `aufenthaltErlaubt` nicht ein). Rein redaktionell.

## Bestätigt (ohne Fund)

* Beide Grenzbeispiele (15/16 bei Bier und Wein, 17/18 bei Spirituosen) und `promille_luecke_stoffVerboten`
  stimmen; die Lücke ist ehrlich benannt, `Jugendschutz.darf` (Kärnten) verwendet `stoffVerboten` tatsächlich
  ohne Promillegrenze, wie der Befund sagt.
* `erlaubteZeit_gdw` stimmt mit `Uhrzeit.zwischen` (beide Grenzen eingeschlossen, Mitternachtsfall) überein;
  die Grenzminuten-Sätze markieren 23:00, 1:00 und 5:00 als Lesart.
* "Rechtsprechung: keine eigene" ist ehrlich; eine Judikatur-Abfrage fehlt (RIS nicht verfügbar) und ist
  nachzuholen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 2) `heilzweck_nur_rauschmittel`, falsch begründete Lesart zur Abgabe | Docstring: Begründung über „nach dieser Bestimmung“ gestrichen, Lesart ausdrücklich als vom Wortlaut nicht entschieden gekennzeichnet, zweiter Teil als Entfaltung der Definition benannt |
| 2 (Klasse 3) `ausnahmeAufsicht_*` | Docstrings: nur für die Modellfunktion, prüft Minderjährigkeit und Schulpflicht nicht, Hilfssatz; Monotonie über 18 als Modellartefakt |
| 3 (Klasse 3) Straßenfest | Als Lesart gekennzeichnet (Modell strenger als der Wortlaut) |
| 4, 5 (Klasse 3) Fragen | Frage 1: Hinweis auf Promillewert in der Antwort; Frage 4: Hinweis, dass § 4 Abs 2 von `aufenthaltErlaubt` nicht geprüft wird |
| 6 (Klasse 4) Definitionsentfaltungen | Beim Hilfssatz zu § 4 Abs 2 gekennzeichnet; übrige im Kopf bereits als Hilfssätze beschrieben, keine weitere Änderung |
| 7 (Klasse 4) Formulierung der Grenzminute | „nach seinem Sinn“ im Befund angeglichen; lit b bleibt wie im Querschnitt modelliert |
| 8 (Klasse 4) „jedem jüngeren“ | Keine Änderung: Der Satz gilt ausdrücklich bei gleichen Umständen (Ort, Zeit, Begleitung, Grund), wie im Docstring steht |
