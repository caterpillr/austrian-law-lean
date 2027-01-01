# Review: Vlbg. Pflegeheimgesetz, Anzeige und Untersagungsfrist (§§ 15, 16, 19)

Geprüft: `AustrianLawLean/VbgPflegeheimG/Anzeige.lean`, `AustrianLawLean/Fragen/VbgPflegeheimG.lean` gegen den gespeicherten Gesetzestext (Fassung 1. 1. 2027). Nur gelesen, nichts gebaut, kein RIS. Keine Rechtsauskunft.

## Schritt 1: eigene Antworten

* (a) § 15 Abs 3: ab Vorlage der vollständigen Anzeige; § 16 Abs 3: ab ihrem Vorliegen. Eine unvollständige Anzeige löst die Frist nicht aus.
* (b) Nein. Ausnahme: schriftliche Erklärung der Behörde an den Träger, dass keine Untersagungsgründe bestehen.
* (c) Nicht ausdrücklich geregelt, aber „bereits vor Ablauf dieser Frist“ setzt voraus, dass nach Ablauf ohne Untersagung begonnen werden darf (nach diesem Gesetz; Baurecht bleibt unberührt).
* (d) Nach § 15 nein (Abs 4 nur Zu- und Umbauten); nach § 16 Abs 4 ja.
* (e) Eine Verschiebung ordnet das Gesetz nicht an. Ohne: Ende am Sonntag. Mit § 33 Abs 2 AVG: nächster Werktag. Welche gilt, ist Lesart.
* (f) Die Sechsmonatsfrist ist abgelaufen; der damals erbrachte Nachweis begrenzt aber weiter den Bestandsschutz (§ 19 Abs 3 und 4).

## Funde

1. **Klasse 1** (Wertungsfrage, der am ehesten bestreitbare Fund). `Anzeige.lean:baubeginn` (Annahme 3, Befund, `baubeginn_nach_ablauf_offen`), `Fragen:frage_schweigen_offen`; § 15 Abs 3 Satz 2, § 16 Abs 3 Satz 2. Nach sicherem Ablauf ohne Untersagung kommt `offen`. „Die Errichtung darf bereits vor Ablauf dieser Frist begonnen werden, wenn …“ regelt eine Vorverlegung: Nach Ablauf ist der Beginn erst recht erlaubt. Sonst wäre ohne Erklärung nie ein `ja` erreichbar. Zu erwarten: `ja` nach `e.spaet` (im Sinne des PHG), zwischen `frueh` und `spaet` `offen`.
2. **Klasse 2.** `Anzeige.lean:untersagung_innerhalb_ja`, Docstring: „Am 15. Juni 2027 … (Frist bis 31. Mai 2027) ist eine Untersagung noch möglich“. Falsch, das Gegenteil folgt aus der Definition. Der Satz prüft den 31. Mai und den 1. Mai.
3. **Klasse 2.** `Anzeige.lean`, Befund zu § 19: „§ 19 Abs 3 (Weiterbetrieb im nachgewiesenen Umfang) gilt davon unabhängig“. § 19 Abs 3 knüpft ausdrücklich an den Umfang an, „der gemäß Abs. 2 nachgewiesen wurde“, ist also von Abs 2 abhängig.
4. **Klasse 2.** `Anzeige.lean:uebergang_2002` (Docstring und Befund): „Für jede spätere Anzeige ist sie verstrichen“, „sind verstrichen, wenn das Inkrafttreten im Jahr 2002 lag“. Bewiesen sind nur zwei Additionen (17. 4. und 31. 8. 2002); es gibt keinen Allsatz und keinen Begriff „verstrichen“. § 19 Abs 2 ist zudem keine „Anzeige“.
5. **Klasse 2.** `Anzeige.lean`, „Geltungsbeginn“: Die Funktionen „gelten für Anzeigen nach 2020 und sagen für frühere Zeiten nichts (offen)“. Sie rechnen für jedes Datum und geben auch `ja`/`nein` aus. Der nächste Absatz sagt außerdem „nach dem 1. Jänner 2018“: Widerspruch.
6. **Klasse 2.** `Fragen:frage_bau_mit_erklaerung` (auch Docstring `baubeginn`): „Ja“ auf „Dürfen Sie am 20. März beginnen?“. Die Erklärung beseitigt nur die Sperre des PHG; eine Baubewilligung (vgl. § 14 Abs 2, § 16 Abs 2 lit d) prüft das Modell nicht und die Antwort nennt das nicht.
7. **Klasse 3.** `Anzeige.lean:Anlass.zuUmbau`: „bloß geringfügig“ ist ein unbestimmter Rechtsbegriff, hier aber `Bool` und „Tatfrage“; `wesentlich` ist dagegen eine `Wertung`. Der Offen-Fall ist nicht darstellbar.
8. **Klasse 3.** `Anzeige.lean:baubeginn`, `untersagt : Bool`: ohne Datum. Eine nach Fristablauf ergangene Untersagung ergibt `nein`, obwohl `untersagungNoch` sie für nicht mehr möglich hält; wie ein verspäteter Bescheid wirkt, ist nicht als Annahme genannt.
9. **Klasse 4.** `Fragen:frage_schweigen_offen`: „Nach dem Wortlaut kann die Behörde … nicht mehr untersagen … das ist eine Lesart“: „Nach dem Wortlaut“ und „Lesart“ passen nicht zusammen.
10. **Klasse 4.** `Anzeige.lean`, Befund zum Zubau: nennt die Eingabe `geringfuegig`, sie heißt `nichtGeringfuegig`. „Nicht modelliert“ zu § 19: „Abs 4 und 2 sind mit Datum nicht gerechnet, sondern nur die Frist des Abs 2 als Eingabe“ ist unverständlich.

## Geprüft ohne Fund

* Fristbeginn und Monatsrechnung (Klemmung 31. 12. 2026 auf 28. 2. 2027); Sonntag 28. 2. und Montag 31. 5. 2027 stimmen.
* Verschiebung: nicht fest verdrahtet, Unterschied als `offen`, als Lesart ausgewiesen (`untersagungsEndeOffen`, `untersagung_wochenende_offen`).
* Kein Beginn vor Ablauf ohne Erklärung; Erklärung ab ihrem Tag; Erklärung zugleich mit Untersagung `offen`.
* `pflichtZu15`, `pflichtZu16`: Verpachtung, Zubau, wesentliche Richtlinienänderung entsprechen § 15 Abs 4 und § 16 Abs 4; der Geringfügigkeitsvorbehalt steht richtig nur bei Zu- und Umbauten.
* Die Zitate im Modulkopf stimmen dem Sinn und den geprüften Stellen nach mit dem Text überein.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (Klasse 1, nach Ablauf `offen` statt `ja`) | Nicht geändert, Begründung: „darf bereits vor Ablauf begonnen werden, wenn …“ regelt die Vorverlegung und sagt nicht, dass nach Ablauf ausdrücklich erlaubt ist. Das `ja` wäre eine Analogie zu einer Ausnahme. Als offene Lesart in Annahme 3, Befund und Frage ausgewiesen. Offen für die Entscheidung des Maintainers. |
| 2 (Docstring `untersagung_innerhalb_ja`) | Behoben: Docstring nennt 1. Mai und 31. Mai 2027, wie der Satz prüft. |
| 3 (§ 19 Abs 3 hängt an Abs 2) | Behoben: Befund nennt die Abhängigkeit von der Nachweispflicht. |
| 4 (`uebergang_2002` „verstrichen“) | Behoben: Docstring und Befund sagen nur die Rechnung; ob die Frist verstrichen ist, hängt am Inkrafttreten. |
| 5 (Geltungsbeginn widersprüchlich) | Behoben: Abschnitt „Geltungsbeginn“ nennt Anzeigen nach dem 1. 1. 2018 und 30. 4. 2020 einheitlich; Fälle davor nicht gelesen. |
| 6 (Frage Erklärung und Baubewilligung) | Behoben: Antwort nennt Baubewilligung und Pläne ausdrücklich als nicht berührt. |
| 7 (`Bool` für geringfügig) | Nicht geändert: Tatsache als Eingabe, Auslegung von „bloß geringfügig“ als offene Frage im Befund genannt. |
| 8 (`untersagt` nach Fristablauf) | Behoben: Annahme 5 nennt, dass nach Fristablauf keine Untersagung vorgesehen ist und sie als `nein` gelesen wird. |
| 9 (Wortlaut / Lesart) | Behoben: Frage sagt „nach der Lesart der Frist“. |
| 10 (Name `geringfuegig`, Nicht-modelliert-Satz) | Behoben: Befund nennt `nichtGeringfuegig`; Satz zu § 19 neu formuliert. |
