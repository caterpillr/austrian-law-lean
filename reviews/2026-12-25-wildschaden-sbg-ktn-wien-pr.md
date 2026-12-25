# Semantisches Review vom 25. Dezember 2026: Wildschaden in Salzburg, Kärnten und Wien (vor dem PR)

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine
Rechtsauskunft.

## Gegenstand und Prüfumfang

`AustrianLawLean/SbgJagdG/Wildschaden.lean`, `AustrianLawLean/KtnJG/Wildschaden.lean`, `AustrianLawLean/WrJagdG/Wildschaden.lean`,
`AustrianLawLean/Fragen/WildschadenSbgKtnWien.lean` und das Prüfblatt.

* Zuerst Gesetzestext, Fragentexte und Signaturen, dann Modell, erst danach das frühere Review. Dessen Erledigungen sind im Code
  vorhanden.
* Zusätzlich gelesen: Sbg § 10, Ktn § 15, Wien § 9 (Ruhen der Jagd). Nachgelesen aus den Abschnitten ohne Wirkung: Sbg § 89,
  Sbg § 97, Ktn § 72. Sbg § 89 und Ktn § 72 sind bestätigt. Sbg § 97 Abs 6 verlangt das rechtzeitige Ansuchen um Fortsetzung, nennt
  aber selbst keine Folge; der Kopf sagt das.
* Abfragen ohne Paragraph und mit anderer Abkürzung wiederholt (siehe 4.1). LVwG Wien VGW-101/014/6465/2020 im Volltext gelesen: Die
  Wiedergabe zur Anrufung durch den Geschädigten trifft zu.
* Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind von Hand aus den Definitionen gerechnet.

**Funde: Klasse 1: 0, Klasse 2: 3, Klasse 3: 3, Klasse 4: 4.**

## Klasse 1: Falsches Ergebnis

Keine gefunden.

## Klasse 2: Nicht gekennzeichnete Lesart, Widerspruch

**2.1 Kärnten: ruhende Jagd gibt bei Tieren „nein“, sonst `none`.** `KtnJG.Wildschaden.ersatz`, Zweig `.wild`.
§ 75 Abs 6 verweist für Grundstücke mit ruhender Jagd auf das ABGB, „unbeschadet der Bestimmungen der Abs. 3 und 3a“. Abs 3a
betrifft gerade Haustiere, Nutztiere und Fische. Das spricht dafür, dass auch Tierschäden dort nach dem ABGB zu beurteilen sind.
`ersatz … { musterSchaden with jagdRuht := true, gegenstand := .tier } = some .nein`, dagegen beim Grundschaden `none`.
Vorschlag: auch für Tiere `none` (dann Beispiel anpassen) oder die Gegenlesart aus § 74 Abs 2 Z 1 im Doc-Kommentar nennen.

**2.2 Salzburg: Vereitelung wirkt nur bei Garten und Wertkultur.** `SbgJagdG.Wildschaden.ersatz`, `Schaden.vereitelt`.
§ 92 Abs 2 spricht von Wildschäden, „die an Kulturen trotz getroffener Vorkehrungen“ entstanden sind. Er steht in § 92, sagt aber
nicht „solche Kulturen“. Gegenbeispiel: eingezäunter Acker, der Geschädigte lässt nachweislich schuldhaft das Tor offen:
`ersatz … { musterSchaden with vereitelt := .ja } = some .ja`. Die enge Lesart ist vertretbar, aber weder als Lesart benannt noch
offen gehalten. Vorschlag: bei `.allgemein` und `vereitelt = .ja` `offen`, oder die Lesart im Doc-Kommentar mit Beispiel nennen.

**2.3 Wien: ohne Mitteilung nie zulässig, auch bei gefährdeter Beurteilung.** `WrJagdG.Wildschaden.anmeldungZulaessig`.
§ 106 Abs 1 letzter Satz erlaubt bei Gefährdung die frühere Anrufung „unbeschadet der Verpflichtung, noch vor einer Verhandlung“
eine gütliche Vereinbarung zu suchen. Ob die Mitteilung dann nachgeholt werden kann, ist offen. § 112 Abs 2 lit b setzt außerdem
voraus, dass auch ohne Einigungsversuch entschieden werden kann. `mitgeteilt := false, gefaehrdet := .ja` gibt `.nein`.
Vorschlag: in diesem Fall `offen`.

## Klasse 3: Fehlende Voraussetzung

**3.1 Frage zum Wiener Garten: „Ja“ ohne die entscheidende Annahme.** `frage_wien_garten`.
Nach § 9 Abs 1 lit c ruht die Jagd in Hausgärten, die zu Häusern und Gehöften gehören; § 99 Abs 1 Satz 2 nennt das Ruhen
ausdrücklich. Ein eingezäunter „Gemüsegarten“ ist oft ein solcher Hausgarten; dann ist nach diesem Abschnitt nichts zu ersetzen
(`ersatz` gäbe `none`). Die Antwort und die Frage nennen nur Zaun, Pächter und Eigenjagd. Ergänzen: „wenn dort die Jagd nicht ruht
(kein Hausgarten beim Haus) und der Anspruch richtig angemeldet wird“.

**3.2 Frage zur Kärntner Baumschule: „Ja“ ohne die Anzeigefrist.** `frage_ktn_zaun`.
Ohne Anzeige oder Anmeldung binnen 14 Tagen erlischt der Anspruch (§ 76). `ersatz` prüft die Frist nicht. Die Antwort nennt sie
nicht. Ergänzen: „wenn Sie den Schaden binnen 14 Tagen anzeigen und die Jagd dort nicht ruht“. Bei `frage_sbg_woche` fehlt
ebenso, dass keine besondere Vereinbarung besteht (§ 94 Abs 1 und 2).

**3.3 Salzburg: ein Feld für zwei Arten von Vorkehrungen.** `Schaden.vorkehrungErwiesen`.
Das Feld steht für den Schutz der Anpflanzung (§ 92 Abs 1) und für den Schutz der im Freien aufbewahrten Erzeugnisse
(§ 93 Abs 4). Erntereifes Gemüse in einem gut eingezäunten Garten, aber ohne die übliche Sicherung der Ernte, lässt sich nicht
eingeben. Mit `gartenOderWertkultur, erntereif := true, vorkehrungErwiesen := .ja, vereitelt := .nein` kommt `some .ja`.
Vorschlag: eigenes Feld für § 93 Abs 4.

## Klasse 4: Text

**4.1 Rechtsprechungsabfragen.** Das RIS führt Salzburg als „Sbg JagdG“, nicht „JagdG Sbg“. „Sbg JagdG“ liefert Rechtssätze des
OGH, zu §§ 91 bis 94 aber keine, und in den gezeigten Sätzen nichts zu Wild- oder Jagdschäden. Das Ergebnis „keine zitiert“ bleibt;
im Kopf die richtige Abkürzung nennen.

**4.2 Wien, Abschnitt „Rechtsprechung“ und Prüfblatt.** „zur gleichlautenden Bestimmung“ ist unklar: Das Erkenntnis wendet § 106
Wiener Jagdgesetz selbst an. Die Aussage zum Erlöschen steht dort nur ergänzend („Der Vollständigkeit halber“). Das Prüfblatt sagt
noch „nicht gelesen … keine zitiert“.

**4.3 Salzburg: Jungbaumschutz verlangt Zaun und Umkleidung.** `Schaden.jungeBaeumeGeschuetzt`.
§ 92 Abs 1 Satz 2 nennt Einfriedung „sowie“ Umkleidung, geeignet, das Wild „vom Grundstück oder von einzelnen Pflanzen“
fernzuhalten. Dass jedes für sich genügt, ist eine mögliche Lesart. Sie nennen; das Feld liefert ohne beides kein „nein“.

**4.4 Namen und Befunde.** `nichtVerfristet` prüft die Wochenfrist bei der Kommission nicht (§ 94 Abs 2 Satz 2, Abs 4), und
`kommissionRechtzeitig` kennt die Entschuldigung nach Abs 4 nicht; im Doc-Kommentar sagen. Der Befund „Zwei Fristenpaare
(`fristen_wald_laenger`)“ nennt sechs Fristen, der Satz rechnet nur die Erstanmeldung an einem Datum: „zum Beispiel“ ergänzen.
Zu `andere_arten_nie` und `frage_wien_art` ist weiterhin nicht vermerkt, ob nach einer Verordnung gemäß § 97 Abs 2 gesucht wurde.

## Erledigung

| Nr. | Was geschehen ist |
|---|---|
| 2.1 | Bei ruhender Jagd gibt `ersatz` (Kärnten) auch für Tiere `none`. |
| 2.2 | Vereitelung bei anderen Kulturen gibt `offen`, als Lesart genannt. |
| 2.3 | Ohne Mitteilung, aber gefährdet: `offen`. |
| 3.1, 3.2 | Antworten um die entscheidenden Annahmen ergänzt. |
| 3.3 | Eigene Eingabe `ernteGesichert` für § 93 Abs 4. |
| 4.1 bis 4.4 | Köpfe und Doc-Kommentare berichtigt. |

