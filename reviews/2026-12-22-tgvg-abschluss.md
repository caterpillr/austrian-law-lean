# Review: Tiroler Grundverkehrsgesetz 1996, Abschlussprüfung nach der Überarbeitung

Geprüft (nach `.agents/skills/semantische-pruefung/SKILL.md`): `AustrianLawLean/TGVG/Erwerber.lean`, `TGVG/Pflichten.lean`,
`TGVG/Fristen.lean`, `AustrianLawLean/Fragen/Grundverkehr.lean`, `AustrianLawLean/Faelle/Grundstueckserwerb.lean` gegen die gespeicherten
RIS-Texte und Rechtssätze. Kein Netzzugriff, kein Build; die Ergebnisse folgen unmittelbar aus den Definitionen.

## Stand der früheren Funde (Review mit 18 Funden)

* **Behoben:** Fristende am Sonntag (Anzeige: Montag `ja`; Bebauung und Vorlage: `offen`); „nie `nein`“ bei nicht geprüfter Ausnahme;
  Ehegatte aus einem Drittstaat (Satz entfernt, Frage und Fall `offen`); lit a als Wertung; originärer Erwerb nach § 12; Sacheinlage und
  Privatstiftung bei Baugrundstücken; Kreis der gesetzlichen Erben; Hinweis auf VfGH G 11/11-6; „0 von 0“; Annahmen in den Fragen;
  § 14 Abs 2 lit a zitiert; Bestanddauer mit Tagen; Kalenderbausteine; Entfaltungssätze ausgewiesen; `parallele_fristen_unabhaengig` entfernt.
* **Gegenstandslos:** Das Rechtssatz-Zitat »weder … noch« steht so im gespeicherten Rechtssatz.
* **Offen ausgewiesen:** `gilt` wird von den Pflichtfunktionen nicht gelesen (Annahme 6).
* **Teilweise:** Österreichische Verbände bei § 3 Abs 2 (siehe 4.5).

## Klasse 1 (falsche Rechtsaussage)

**1.1 Die Ausnahmen des § 5 wirken auf jedes Recht.** `Pflichten.lean`, `Ausnahme5`, `ausnahme5`, `pflicht4`. § 5 lit c nimmt nur aus,
dass der Übergeber alle Grundstücke „in das Eigentum einer Person überträgt oder ihr in Bestand gibt“, samt Dienstbarkeit der Wohnung.
`pflicht4` streicht die Pflicht aber für jedes `r`: `pflicht4 .landwirtschaftlich .baurecht (.angehoerige .ehegatteOderPartner true) = .nein`,
ebenso für `.fruchtgenuss`, `.sacheinlage`, `.privatstiftung` und `.teilung`. Entsprechend lit d, e, g und h: Sie sprechen vom
„Rechtserwerb“; `pflicht4 .landwirtschaftlich .teilung (.kleinflaeche 300 true true .ja) = .nein`, obwohl eine Teilung ohne Erwerb kein
Rechtserwerb ist (§ 4 Abs 2 lit a). Vorschlag: die Ausnahme an die Rechte binden, die der Wortlaut nennt (lit c: Eigentum, Bestand; die
Wohnungsdienstbarkeit als eigener Fall), bei Teilung höchstens `offen`.

## Klasse 2 (Prosa sagt mehr, als gilt)

**2.1** `Pflichten.lean`, Befund „Zwei Pflichten, die einander nicht ausschließen“: „Ausländer beim Erwerb einer bestehenden Wohnung nur
die Genehmigung“. Auch der EU-Bürger ist Ausländer (§ 2 Abs 7 lit a) und braucht keine (§ 3 Abs 1); in der Vorbehaltsgemeinde kommt
§ 14a Abs 1 lit c dazu. Ebenso „Ein Drittstaatsangehöriger … braucht … Genehmigung“: nur, wenn er nicht gleichgestellt ist (der Satz
setzt `.nein`) und keine Ausnahme greift.

**2.2** `Grundstueckserwerb.lean`, „Was der Fall zeigt“: „Die vier Pflichten des Gesetzes sind unabhängig voneinander“. § 14a Abs 1
lit a bis c hängt an den drei anderen Pflichten (so auch `erklaerung14a`). Im selben Abschnitt: „(§ 14a Abs 1 lit b und c) brauchen beide“;
A fällt nur unter lit b, lit c betrifft allein B und ist dort offen.

## Klasse 3 (unbenannte Lesart, Schweigen als „nein“, offen trotz feststehender Antwort)

**3.1** `Pflichten.lean`, `recht12`: `pflicht12 .ja .landwirtschaftlich .teilung .keine = .ja`. § 12 Abs 1 lit b erfasst den „Erwerb von
Rechten im Sinn des § 4“; die Teilung (§ 4 Abs 2 lit a) ist kein Erwerb eines Rechts. Annahme 5 setzt das voraus, ohne es als Lesart zu
begründen. Vorschlag: `offen`.

**3.2** `Fristen.lean`, `vorlageRechtzeitig` mit `.anhaengig`: `none` für jeden Tag. Innerhalb der sechs Monate ist die Vorlage jedenfalls
rechtzeitig (§ 16 Abs 2 verlängert nur: „endet … nicht vor“). Vorschlag: bis `vorlageEnde6` `some .ja`.

**3.3** `Pflichten.lean`, `recht12Bau`, `rechte9`: `.ueberlassungAndereNutzung _ => .nein`, und `recht4`: `.sonstigeUeberlassung _ => .nein`.
Beides sind Überlassungen; bei Baugrundstücken entscheidet die ähnliche Stellung (§ 9 lit e, § 12 lit a Z 6), bei land- und
forstwirtschaftlichen die Beeinträchtigung der Nutzung (§ 4 Abs 1 lit g). Wer den anderen Konstruktor wählt, erhält `nein`.
Vorschlag: `offen`.

**3.4** `Fragen/Grundverkehr.lean`, `frage_anzeige_acht_wochen`: „Am 28. April wäre es zu spät.“ Gilt § 33 AVG, werden nach dessen Abs 3
die Tage des Postlaufs nicht eingerechnet. Die Antwort sollte sagen, dass `tag` der Tag des Einlangens ist und der Postlauf nicht
gerechnet wird.

## Klasse 4 (Form)

* **4.1** `Fristen.lean`, `bebauungsfrist_bauvereinigung`: Der 16. November 2045 ist ein Donnerstag, nicht Freitag.
* **4.2** `Fristen.lean`, „Übergangsrecht“: „deshalb sind die Beispiele Erwerbe ab dem 14. Oktober 2025“ trifft nicht zu
  (`beginn_entwicklungsbereich` rechnet Eingänge am 15. März 2024).
* **4.3** Abgebrochene Sätze im Kopf: `Erwerber.lean` („trägt das den keine Aussage über andere Grundlagen“), `Pflichten.lean`,
  Rechtsprechung („Das ist der Die vier Möglichkeiten“).
* **4.4** `Fristen.lean`, „Nicht modelliert“: Gebäude untergeordneter Bedeutung und nicht zugängliche Grundstücke seien „als Eingabe“
  geführt; eine solche Eingabe gibt es nicht.
* **4.5** `Erwerber.lean`: Der Docstring von `euEwrGruendungUndSitz` nennt nicht, dass nach Annahme 2 für österreichische Verbände
  `false` zu setzen ist; Annahme 4 lässt für den Verband mit Sitz im Inland dagegen Abs 2 (`freiheit`) zu.
* **4.6** `Pflichten.lean`, Annahme 0a spricht vom originären Erwerb bei Baugrundstücken; `recht12` gibt `offen` für jede Grundstücksart.
* **4.7** `Pflichten.lean`, „Nicht modelliert“: „Abs 3 lit a und c bis h“ meint § 1 Abs 3, nicht § 5.
* **4.8** `Grundstueckserwerb.lean`: „Der Wortlaut steht in den Modulen“ gilt für § 40 nicht; kein Modul zitiert § 40 Abs 4.
* **4.9** Wörtliche Rechtsprechung in „…“ statt »…«: `Pflichten.lean` („für sich genommen“), `Erwerber.lean` („keinerlei Anhaltspunkte“).
* **4.10** `Fristen.lean`, `uebersteigtAchtProzent`: Bei `wohnungen = 0` (keine Angabe) und `fws > 0` ergibt sich „übersteigt“.

## Geprüft ohne Fund

Übergangsrecht zu § 14a (§ 40 Abs 4 als Voraussetzung `vorbehalt`); Enden an Samstag und Sonntag; Kreise nach § 5 lit c und § 10 lit b;
§ 12 Abs 2 lit b nur bei Baugrundstücken; Grenzen 60 und 120 Monate, 300 m², 3 ha, 8 v. H.; alle Antworten der Fragen beginnen mit Ja,
Nein oder Offen.

Zahl der Funde: Klasse 1: 1; Klasse 2: 2; Klasse 3: 4; Klasse 4: 10.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1.1 | `Ausnahme5.reicht` und `ausnahme5Fuer`: lit c nur Eigentum und Bestand, keine Ausnahme erreicht Teilung, Sacheinlage oder Privatstiftung sicher (`offen`); neuer Satz `ausnahme_reichweite`, Annahme 7. |
| 2.1 | Befund in `TGVG/Pflichten.lean` mit den Voraussetzungen (ohne Gleichstellung und Ausnahme) und § 14a. |
| 2.2 | Fall: keine Aussage mehr über vier unabhängige Pflichten; § 14a nach lit b. |
| 3.1 | `recht12`: Teilung bei Land- und Forstgrundstücken `offen`. |
| 3.2 | `vorlageRechtzeitig` bei anhängigem Verfahren `ja` bis zum Ende der sechs Monate, mit Beispiel. |
| 3.3 | `sonstigeUeberlassung` in § 4 und `ueberlassungAndereNutzung` in § 12 lit a sind `offen`. |
| 3.4 | Frage nennt den Tag des Einlangens; die Aufgabe zur Post wird nicht geprüft. |
| 4.1 bis 4.9 | Wochentag, Übergangsrecht, abgebrochene Sätze, „Nicht modelliert“, Lesart zu österreichischen Verbänden, Annahme 0a, § 1 Abs 3, Verweis auf die Module im Fall und »…« berichtigt. |
| 4.10 | `uebersteigtAchtProzent` ist bei null Wohnungen `false`. |
| Integration | Als letzter Commit des Beitrags (Tabellenzeilen, Stand). |

Die Übergangsbestimmungen der einzelnen Novellen sind nicht gelesen; die Module sagen das.
