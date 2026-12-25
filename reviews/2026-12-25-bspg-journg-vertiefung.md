# Review 2026-12-25: BSpG und JournG, Vertiefung

Umfang: `BSpG/Strafe.lean`, `BSpG/Geschaeft.lean`, `BSpG/Konzession.lean`, `JournG/Gesamtvertraege.lean`,
`JournG/Arbeitsvertrag.lean`, die Fragen `BausparkassenAufsicht` und `JournalistenVertraege`, dazu die geänderten Verweise
in den bestehenden Köpfen. Methode: `.agents/skills/semantische-pruefung/SKILL.md`; zuerst Gesetzestext und Fragen mit eigenen
Antworten, dann der Diff. Kein Build (Review am Text).

## Geprüft ohne Befund

* § 15 BSpG: Höchststrafen und Fassungsgrenzen (30./31. 3. 2006, 30. 4. 2012; RIS-Abfragen zum 1. 1. 1995, 30. 3. 2006,
  31. 3. 2006, 30. 4. 2012), Gerichtsklausel der alten Fassungen.
* § 2 Abs 1 Z 2 lit b (Fünffaches, nur Refinanziertes; Dreifaches 1995), § 2 Abs 1 Z 4 bis 7. 7. 2022.
* § 8 Abs 3 Z 1 vor und ab 1. 4. 2012, § 16 Abs 4 (1. 1. 1997 noch geduldet), § 4 Abs 1 Z 3 (Mindestwartezeit, 1995 und
  10. 12. 2021), § 7 Abs 1 (Z 8 nur Anzeige), § 7 Abs 2 am Monatsende (`offen`).
* § 22 Abs 5 JournG (eine Woche), § 23 am Tag des neuen Vertrags, § 12 Abs 3 (485 Euro beidseitig).
* Die Antworten aller zwölf Fragen stimmen mit den eigenen überein, bis auf die Einschränkung in Befund 4.
* Rechtsprechung wiederholt: `judikatur "BSpG §15" --gericht Vwgh`, 0 Treffer (nur Rechtssätze).

## Klasse 1

Keine.

## Klasse 2

1. **`BSpG/Geschaeft.lean`, `Geschaeft.garantie` / `zulaessig`: Bezug zu eng.** Der Docstring verlangt `zusammenhang` „mit
   einem Bauspardarlehen“. § 2 Abs 1 Z 5 verlangt den Zusammenhang „mit der Gewährung von Darlehen einer Bausparkasse für
   wohnungswirtschaftliche Maßnahmen sowie für Maßnahmen der Bildung oder Pflege“. Wer für eine Garantie zu einem
   Zwischendarlehen nach dem Docstring `false` eingibt, bekommt `some false`.
2. **`BSpG/Geschaeft.lean`, `Gewaehrung.ausland` / `auslandsmasseOk`: zwei Voraussetzungen fehlen.** § 9 Abs 1 Satz 3 gilt
   für „Bauspardarlehen, die für wohnungswirtschaftliche Maßnahmen außerhalb des Bundesgebietes verwendet werden sollen“.
   Das Feld heißt nur „für Maßnahmen außerhalb des Bundesgebietes“, und `Gewaehrung` ist eine beliebige
   „Darlehensgewährung“. Ein Bauspardarlehen für eine Ausbildung im Ausland (§ 1 Abs 4, keine wohnungswirtschaftliche
   Maßnahme) oder ein anderes Darlehen ergibt ohne gesonderte Masse `.nein`.
3. **§ 9 Abs 2 gab es schon vor dem 1. April 2002.** Kopf (`## Frühere Fassungen`: „Abs 2 (Absehen) seit 1. April 2002“,
   `## Geltungsbeginn`) und Docstring von `massenZulaessig` („Abs 2 gab es noch nicht“) sind falsch. RIS zum 1. 1. 2000,
   `NOR12056743`: „Der Bundesminister für Finanzen kann auf Antrag einer Bausparkasse im Einzelfall von der Pflicht zur
   Bildung einer getrennten Zuteilungsmasse absehen“. BGBl. I Nr. 97/2001 hat die Zuständigkeit geändert. Vorschlag: Text
   berichtigen und die Grenze von `massenZulaessig` auf den 1. 1. 1999 legen oder das `none` mit der Zuständigkeit begründen.
4. **`JournG/Gesamtvertraege.lean`, `giltFuerMitarbeiter`: Geltungsbereich des Mitarbeiters fehlt.** §§ 18 Abs 1 und 19
   Abs 1 binden an den räumlichen, fachlichen und persönlichen Geltungsbereich; `imGeltungsbereich` gibt es nur am
   `Unternehmen`. Ein Mitarbeiter außerhalb des fachlichen Bereichs (Vertrag nur für Textbeiträge, er liefert nur Bilder)
   bekommt `.ja`, wenn das Unternehmen erfasst ist. Die Antwort in `frage_aussenseiter` nennt diese Bedingung auch nicht.
5. **`erstrecktSich`: `anderesBestimmt` verdeckt den Betriebsübergang.** „sofern er nicht anderes bestimmt“ steht in § 18
   Abs 1; Abs 2 („so erstreckt sich der Gesamtvertrag auch auf diesen“) hat den Vorbehalt nicht. Mit
   `betriebUebergegangen := true, anderesBestimmt := true` kommt `some .offen`, nach dem Wortlaut steht die Erstreckung
   fest. Vorschlag: den Übergang zuerst prüfen und einen Beispielsatz ergänzen.
6. **`erloeschenstag`: Voraussetzung des § 22 Abs 4 fehlt.** Abs 4 lässt nur „Ein von einer gesetzlichen
   Interessenvertretung abgeschlossener Gesamtvertrag“ erlöschen. `.vertragDerVereinigung w` mit
   `mitgliedDerVereinigung = true` liefert `some w` auch für den Vertrag einer anderen Berufsvereinigung. Die Eingabe fehlt
   in Typ und Docstring.
7. **`BSpG/Konzession.lean`, `uebertragungWirksam`: Übernehmer fehlt.** § 13 Abs 1 erlaubt die Übertragung nur „auf eine
   andere Bausparkasse“. Die Funktion fragt nicht danach und gibt für eine Übertragung an eine andere Bank mit Vertrag und
   Bewilligung `true`.

## Klasse 3

8. **`JournG/Gesamtvertraege.lean` beansprucht § 19 Abs 1.** Titel und Modultabelle nennen „19 Abs 1 und 3“; keine
   Definition bildet Abs 1 ab (kein `@key …/p19/abs1`, die Hauptregel „Bestandteil der Verträge“ fehlt auch unter
   `## Nicht modelliert`, dort stehen nur die schuldrechtlichen Bestimmungen). Abs 1 modellieren oder aus Titel und Tabelle
   nehmen. Daneben ist die Anwendung von § 19 Abs 3 auf den Erwerber nach § 18 Abs 2 (nicht Mitglied, also
   „vertragsangehörig“?) eine nicht genannte Lesart.
9. **`wirktNach`: früher geschlossener Einzelvertrag.** `neuerEinzelvertrag := some d` mit `d` vor dem Erlöschen (etwa eine
   Sondervereinbarung während der Geltung) beendet die Nachwirkung von Anfang an. Ob ein solcher Vertrag „neu“ im Sinn des
   § 23 ist, sagt weder der Feld-Docstring noch der Kopf; „nach dem Erlöschen“ dazuschreiben oder die Lesart nennen.
10. **`ruecknahmeNachBspg`:** `a.bwg = .nein` ergibt `.ja`. § 5 Abs 2 spricht von den Voraussetzungen des Abs 1 „außer aus
    den im § 6 Abs. 2 BWG genannten Gründen“; ob die Erfordernisse des § 5 Abs 1 BWG zu den ersteren gehören, ist eine
    Lesart, die weder Kopf noch Docstring nennt.
11. **`besetzungRichtig`:** prüft nur die Zahlen; „richtig besetzt“ sagt mehr (Obmann nach Abs 2 ist nicht geprüft). Im
    Docstring auf die Zahl beschränken.

## Klasse 4

12. `BSpG/Strafe.lean`, `## Befunde`: „Die Höchststrafe stieg in drei Schritten“. Erhöhungen gab es zwei (20 000 auf 30 000
    auf 60 000 Euro); der Schritt 2002 von 300 000 S (rund 21 802 Euro) auf 20 000 Euro war eine Senkung.
13. `aussenseiter_wie_mitglied` und `nur_refinanzierte_zaehlen` sind `rfl`-Sätze, stehen als Schlüsselsätze in der
    Modultabelle bzw. im Befund und sind nicht als solche ausgewiesen. Der erste beweist zudem nur den Fall ohne anderen
    Gesamtvertrag, nicht das „bis“ des Befunds (das steht in `gilt_faelle`).
14. `obmannDurchWahl`: Die Lesart „drei von vier“ steht im Kopf, nicht am Docstring; die Gegenlesart (relative Mehrheit,
    etwa 2 : 1 : 1) wird nicht gezeigt.
15. `Gesamtvertraege`, `## Geltungsbeginn`: „Für frühere Tage antworten die Funktionen `none`“ gilt nicht für
    `erloeschenstag` und `erloeschensKundmachungRechtzeitig` (letztere gibt vor 2000 `some .offen`).
16. Prüfblatt (nicht im Repository): § 11 BSpG ist nicht „ohne Wirkung (Organisation)“, Verordnungen „können auch in
    bestehende Verträge eingreifen“. Im Modulkopf steht er richtig nur als nicht modelliert.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1 | Docstring `Geschaeft.garantie`: Zusammenhang mit Darlehen einer Bausparkasse für die genannten Maßnahmen. |
| 2 | `Gewaehrung` hat `bauspardarlehen` und `wohnungswirtschaftlich`; Satz 3 greift nur, wenn beides und `ausland` zutreffen. |
| 3 | Im RIS geprüft (`NOR12056743`, ab 1. Jänner 1999): Abs 2 bestand mit dem Bundesminister für Finanzen. Kopf berichtigt, `massenZulaessig` antwortet ab 1999, Feld `abgesehen`. |
| 4 | `giltFuerMitarbeiter` hat `mitarbeiterImGeltungsbereich`; Frage ergänzt. |
| 5 | `erstrecktSich`: Betriebsübergang (Abs 2) vor dem Vorbehalt des Abs 1, mit Beispiel. |
| 6 | `Erloeschensgrund.vertragDerVereinigung` verlangt `alterVonGesetzlicherVertretung`. |
| 7 | `uebertragungWirksam` hat `aufBausparkasse`. |
| 8 | § 19 Abs 1 aus Titel und Tabellenzeile; unter „Nicht modelliert“; Lesart zum Erwerber im Kopf. |
| 9 | `wirktNach` ist eine `Wertung`: Einzelvertrag von vor dem Erlöschen ergibt `offen`. |
| 10 | `ruecknahmeNachBspg`: Fehlen nur BWG-Erfordernisse, `offen`. |
| 11 | Docstring `besetzungRichtig`: nur die Zahlen. |
| 12 | Befund in `Strafe` und Aussage zur Günstigkeit berichtigt. |
| 13 | Beide Sätze als ausgewiesen gekennzeichnet und aus Tabellenzeile und Befunden genommen. |
| 14 | Lesart am Docstring, Gegenlesart `obmannRelativ` mit `obmann_lesarten`. |
| 15 | Kopf nennt die Funktionen ohne Tag. |
| 16 | Konzession, „Nicht modelliert“: Verordnungen nach § 11 können in Verträge eingreifen. |
