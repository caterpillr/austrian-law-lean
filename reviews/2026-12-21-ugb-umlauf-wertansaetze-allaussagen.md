# Semantisches Review vom 21. Dezember 2026: UGB §§ 206 bis 209, Allaussagen und Fragen zum Umlaufvermögen

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3.

## Gegenstand

* `AustrianLawLean/UGB/UmlaufvermoegenWertansaetzeAllaussagen.lean` (Modulkopf, `## Befunde`, alle Sätze und Beispiele).
* `AustrianLawLean/Fragen/UmlaufvermoegenAllaussagen.lean` (fünf Fragen).
* Zum Verständnis gelesen: `AustrianLawLean/UGB/UmlaufvermoegenWertansaetze.lean` (Wortlaut §§ 206 bis 209 im Kopf, Definitionen, Spannungen, Annahmen).

## Prüfumfang

* Kein RIS-Abruf: Der Wortlaut der Normen steht im Kopf des Ausgangsmoduls; die Allaussagen fügen keine Zitate hinzu.
* Lean: `lake build AustrianLawLean.Fragen.UmlaufvermoegenAllaussagen --wfail` grün (26 Jobs).
* Satznamen: alle 40 Namen (Sätze, Hilfsdefinitionen, Fragen) im Projekt genau einmal als `theorem`/`def`/`lemma` deklariert (grep über `AustrianLawLean`), keine Kollision.
* Handrechnung der Beispiele: 600/1000/5000 gibt min(1000, 5000) − 600 = 400; (10·100 + 30·200)/40 = 7000/40 = 175; (2·5 + 2·8)/4 = 26/4 = 6 (6·4 = 24 ≤ 26 < 28); FIFO mit `[(30,200),(10,100)]` und 15 Stück: 10·100 + 5·200 = 2000, LIFO 15·200 = 3000. Alle stimmen.
* Die Richtung jeder Ungleichung und jedes `↔` gegen die Definitionen gelesen (`gruppe_nein_gdw` an allen drei Zweigen, `festwertAnpassung_none_gdw`, `vertriebskosten_ja_gdw`, `zuschreibung_obergrenze` mit und ohne `b ≤ k`).

## Gesamturteil

Die Beweise sind richtig herum und tragen ihre Sätze; keine verdrehte Ungleichung. Die Probleme liegen in den Behauptungen daneben: Zwei Befund- und Frageaussagen sagen mehr als der Beweis oder der Wortlaut (Monotonie „im Vergleichswert“, „nie eine Zuschreibung“ beim Firmenwert), die Gruppenbewertung der Wertpapiere hat eine ungekennzeichnete Lesart, und mehrere Allsätze tragen im Befund versteckte Hypothesen.

**Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 8, Klasse 4: 5.**

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine.

## Klasse 2: Direkte sachliche Widersprüche

**1. Befund „Niederstwertprinzip“: „Der Wert ist in Kosten und Vergleichswert nicht fallend (`abschreibungswert_mono_kosten`, `abschreibungswert_mono_markt`)“ sagt mehr als bewiesen.**
`abschreibungswert_mono_markt` gilt nur für `some m` (Börsenkurs oder Marktpreis). Für den beizulegenden Wert (`none`-Zweig, § 207 Satz 2) gibt es keinen Monotoniesatz. „Vergleichswert“ ist im selben Befund aber als „Börsenkurs oder Marktpreis, ersatzweise beizulegender Wert“ erklärt. Entweder Satz für `none` ergänzen (`umlaufAbschreibungswert k none b ≤ umlaufAbschreibungswert k none b'` für `b ≤ b'`, gleicher Beweis) oder den Befund auf „Börsenkurs oder Marktpreis“ einschränken. Gleiche Stelle: „ist genau einer von beiden“ liest sich wie ausschließendes Oder; `abschreibungswert_eq_kosten_oder_vergleichswert` beweist nur das einschließende (bei Gleichheit sind es beide). „einer von beiden (nicht notwendig verschieden)“ schreiben.

**2. `Fragen/UmlaufvermoegenAllaussagen.lean`, `frage_firmenwert`: „beim Geschäfts(Firmen)wert gibt es nie eine Zuschreibung“ geht über den Wortlaut hinaus.**
§ 208 Abs 2 sagt nur: „Abs. 1 gilt nicht bei Abschreibungen des Geschäfts(Firmen)werts.“ Das nimmt die Zuschreibungspflicht weg; ein Verbot einer Zuschreibung steht dort nicht. Die Frage „Müssen wir dann zuschreiben?“ mit „Nein“ ist richtig, die Begründung „gibt es nie eine Zuschreibung“ nicht. Dasselbe in `zuschreibung_geschaeftswert_keine` (Docstring „gibt es nie eine Zuschreibung“) und im Befund „Wertaufholung“. Besser: „keine Zuschreibungspflicht (§ 208 Abs 1 gilt nach Abs 2 nicht); der Konstruktor `keine` steht im Modell für ‚nichts zuzuschreiben‘, ein Verbot sagt der Text nicht“. Das berührt auch den Typ `Zuschreibung.keine` („Keine Zuschreibung“) im Ausgangsmodul.

## Klasse 3: Schwache oder überstarke Aussagen, versteckte Hypothesen, ungekennzeichnete Lesarten

**1. `gruppe_wertpapier_ja` und `gruppe_nein_gdw`: Lesart „Wertpapiere brauchen keine Gleichartigkeit“ ist nicht als Lesart gekennzeichnet.**
Der Wortlaut (§ 209 Abs 2 Satz 1) lautet: „Gleichartige Gegenstände des Finanzanlage- und des Vorratsvermögens, Wertpapiere (Wertrechte) sowie andere gleichartige oder annähernd gleichwertige bewegliche Vermögensgegenstände“. Ob „gleichartige“ auch „Wertpapiere“ erfasst, sagt der Satzbau nicht. Das Modell nimmt drei getrennte Gruppen an; `gruppe_wertpapier_ja` beweist darauf „was immer die Wertungen zu Gleichartigkeit und Gleichwertigkeit sind“ und stellt es als „feststehend schlägt offen“ dar. Nach AGENTS 3.2 („Offene Lesarten nicht im Code entscheiden“) braucht die fest verdrahtete Lesart eine Nennung als Lesart und einen Satz, der den Unterschied zeigt; im Ausgangsmodul steht zur Frage auch keine Wortlautfrage unter `## Spannungen`. Abhilfe: Wortlautfrage dort aufnehmen, Docstring und Befund mit „Lesart (drei Gruppen)“ versehen, oder die Gleichartigkeit der Wertpapiere als Eingabe mit `.offen` führen. Dasselbe gilt für die Lesart „Finanzanlage- und Vorratsvermögen“ als „oder“ (`finanzanlageOderVorrat`).

**2. `gruppe_nein_gdw`, Docstring: „Gruppe 1 ausscheidet (keine Finanzanlage oder kein Vorrat, …)“ ist falsch formuliert.**
Die Bedingung ist `f = false`, wobei `f` für „Finanzanlage oder Vorrat“ steht; es muss „weder Finanzanlage noch Vorrat“ heißen. „keine Finanzanlage oder kein Vorrat“ liest sich als „nicht beides“, das ist schwächer als der bewiesene Satz.

**3. `vertriebskosten_ja_gdw`, Befund „Ansatz von Vertriebskosten“: „soweit“ ist als „wenn“ gelesen, ohne dass der Satz es sagt.**
Der Text lautet „und soweit aus der weiteren Auftragsabwicklung keine Verluste drohen“; „soweit“ verlangt eine betragsmäßige Begrenzung, bei drohenden Verlusten kann ein Teilansatz bleiben. Das Ausgangsmodul führt das als Wortlautfrage; der Allsatz und der Befund sagen „`ja` genau dann, wenn alle vier Bedingungen feststehen“ und bilden `verlusteDrohen = .ja → nicht ja` als Gleichwertiges ab, ohne die „soweit“-Lesart zu nennen. Außerdem: Der Wortlaut sagt „falls“/„wenn“, nicht „nur wenn“; die Notwendigkeit jeder Bedingung (`nein` bei fehlender) ist ein Umkehrschluss aus dem Verbot in § 203 Abs 3 letzter Satz, der Befund nennt ihn nicht. Der Befund sollte beides nennen; `ja` heißt „das Wahlrecht besteht dem Grunde nach“, nicht „Ansatz in dieser Höhe“. Das Ausgangsmodul zählt im Befund „alle fünf Bedingungen“, die neuen Dateien vier; angleichen.

**4. `festwert_ja_gdw`, Befund „Festwert und Gruppenbewertung“: „Der Festwert steht genau dann zu“.**
Der Text sagt „können … angesetzt werden, wenn …“ (Wahlrecht, Voraussetzungen) und nicht „nur wenn“; „genau dann“ enthält denselben Umkehrschluss wie bei Fund 3. Der Docstring („zulässig (`ja`)“) ist richtig; im Befund „zulässig“ statt „steht zu“ und die Lesart nennen. Gleiches gilt für `zuschreibung_nein_keine`: Der Text ordnet die Zuschreibung für den Fall an, dass die Gründe „nicht mehr bestehen“; dass sie bei fortbestehenden Gründen nicht zulässig ist, ist der Umkehrschluss (Lesart), nicht der Wortlaut.

**5. `festwertAnpassung_wert` („kein dritter Wert“) widerspricht nicht, aber verdeckt „insoweit“.**
§ 209 Abs 1 Satz 3: „so ist insoweit der Wert anzupassen“ meint eine Anpassung im Umfang der Änderung; das Modell setzt bei `.ja` den ganzen neuen Wert (`some neu`). Der Satz „der Festwert ist der bisherige oder der neue Wert“ beweist die Eigenschaft des Modells, nicht des Gesetzes; der Docstring sollte das sagen (Ausgangsmodul führt die Einzelheiten der Bestandsaufnahme unter „Nicht modelliert“, aber nicht dieses „insoweit“). Zudem heißen die Sätze `festwertAnpassung_…`, die Definition `festwertNachBestandsaufnahme`: umbenennen (Klasse 4) oder `festwertAnpassung` einführen.

**6. Befund „Gewogener Durchschnitt“: versteckte Hypothesen und Ersatzzahl 0.**
(a) „Mit Menge mal Durchschnitt … weniger als Menge mal (Durchschnitt plus eins)“ gilt nur für `0 < gesamtMenge z` (`durchschnitt_obergrenze`); (b) „bei gleichem Preis aller Zugänge ist der Durchschnitt dieser Preis“ gilt nur für `0 < gesamtMenge z` (`durchschnitt_gleicher_preis`). Die Hypothesen stehen in den Docstrings, nicht im Befund. (c) `durchschnitt_untergrenze` gilt auch für die leere Liste, wo `gewogenerDurchschnitt = 0` die Ersatzzahl 0 für „kein Durchschnitt“ ist (AGENTS 3.2, „nicht angegeben ist `none`, nie die Ersatzzahl 0“; #940). Die Definition liegt im Ausgangsmodul; der Allsatz sollte die Hypothese `0 < gesamtMenge z` tragen oder der Befund die Lücke unter „Nicht modelliert“ nennen.

**7. Befund „Verbrauchsfolge“: „bei fallenden [Preisen] niedriger (`fifo_lifo_fallende_preise`)“ liest sich wie ein Allsatz.**
Der Satz beweist ein Zahlenbeispiel (Docstring: „Beispiel, kein Allsatz“), der Befund formuliert allgemein; unter „Nicht modelliert“ steht „nur Beispiele“. Im Befund „zum Beispiel“ oder „im Beispiel“ schreiben und den Satz aus der Liste der Schlüsselsätze nehmen (AGENTS 3.2, „Ein Zahlenbeispiel beweist keinen Allsatz“). Zusätzlich lässt das Modell einen Endbestand über der Gesamtmenge zu (`endbestand_ganz`, `endbestand_gesamtbestand_fifo_lifo` mit `gesamtMenge z ≤ m`); das ist physisch unmöglich und wird stillschweigend wie der ganze Bestand behandelt. Die Hypothese ist als „oder mehr“ ausgesprochen; entweder als Eingabeprüfung (unmögliche Eingabe abfangen) oder als Annahme nennen. Die Monotonie `endbestand_mono_menge` ist darüber konstant (nicht streng); der Befund sagt „nicht fallend“, das stimmt.

**8. Fragen: Annahmen und Bedingungen nicht genannt.**
* `frage_zuschreibung_deckel`: Die Antwort „Ja“ gilt nur, wenn die Gründe der Abschreibung nicht mehr bestehen (im Lean: `.ja`); die Frage nennt das nicht („nach einer Abschreibung“). Annahme in die Antwort. Außerdem „(Lesart des Modells nach § 208 Abs 1 und 2 UGB)“: Der Deckel der fortgeführten Kosten ist Lesart zu Abs 1; Abs 2 betrifft den Firmenwert. „Abs 1“ genügt.
* `frage_fifo_lifo`: Die Frage („Wir haben das ganze Lager verbraucht oder verkauft und bewerten nur den Rest“) passt nicht zur Antwort: Wer das ganze Lager verbraucht hat, hat Endbestand 0 (beide Folgen 0); die bewiesene Aussage gilt für Endbestand gleich der gesamten Menge, also nichts verbraucht. Die Antwort „Bei einem kleineren Endbestand und schwankenden Preisen schon“ ist als Allsatz falsch (gleiche Preise, Endbestand 0); „kann ein Unterschied sein“. Frage umformulieren („Bewerten wir den gesamten Bestand …“). „Euro-Einheiten“ im Beispiel: Die Preise sind laut Annahme Cent; „Geldeinheiten“.
* `frage_hoeherer_marktpreis` zitiert `abschreibungswert_le_kosten` für „nie höher“, beweist aber nur ein Zahlenbeispiel mit `decide`; ebenso `frage_zuschreibung_deckel` (zitiert `zuschreibung_obergrenze`). Beides ist als Beispiel zulässig, aber „nie“ im Antworttext braucht den Satz im Beweis oder „im Modell, zum Beispiel“.

## Klasse 4: Hinweise ohne Auswirkung auf die Richtigkeit

**1.** `zuschreibung_geschaeftswert_keine` steht in der Modultabelle und im Befund, ist aber der erste Zweig der Definition (`if geschaeftswert then .keine`); nach AGENTS 3.2 gehört ein Satz, der nur eine Definition entfaltet, als „ausgewiesen“ gekennzeichnet und nicht in die Modultabelle. Das gilt ähnlich für `zuschreibung_nein_keine`, `zuschreibung_offen_offen`, `zuschreibung_obergrenze`, `zuschreibung_hoechstens_werterhoehung`, `abschreibungswert_le_kosten`/`_le_markt`, `festwertAnpassung_wert` (Eigenschaften von `min`/`if`); die Docstrings kennzeichnen nur `ansatz_le_kosten` und `gewogenerDurchschnitt_eq` als ausgewiesen. Die Aussage „feststehend schlägt offen“ ist trotzdem ein brauchbares Satzziel; für die Tabelle besser `vertriebskosten_ja_gdw` und `gruppe_nein_gdw`.

**2.** `foldl_add_summe` und `gesamtWert_gleicher_preis` haben keinen Docstring (Hilfssätze); `gesamtWert` und `gesamtMenge` sind neue Definitionen im Namensraum des Ausgangsmoduls, während der Kopf sagt „ändert keine Definition“ (zutreffend, aber „fügt zwei Hilfsdefinitionen hinzu“ ergänzen). Satzname `gesamtWert_gleicher_preis` mischt Namensstile (`endbestand_le_gesamtwert`).

**3.** `zuschreibung_ohne_werterhoehung` zeigt, dass das Modell bei `v ≤ b` und `.ja` `pflicht 0` statt `keine` liefert (im Befund als „Beobachtung zum Modell“ ausgewiesen); das ist ehrlich, aber der Hinweis „dasselbe wirtschaftlich“ ist Wertung. Entweder im Ausgangsmodul bereinigen (`pflicht 0` nur bei echter Werterhöhung) oder den Satz bei den Beobachtungen belassen, aber nicht in den Schlüsselsätzen führen.

**4.** `vertriebskosten_kurzer_auftrag_nein`: „Dauert die Ausführung höchstens zwölf Monate“ ist für `ende < beginn` ebenfalls wahr (`ueberZwoelfMonate = false`), eine unmögliche Eingabe, die das Modell nicht abfängt. In den Docstring „oder das Ende liegt vor dem Beginn (unmögliche Eingabe)“ oder die Hypothese `a.beginn.toTag ≤ a.ende.toTag` aufnehmen. Der Befund trennt Dauerbedingung und Verbot richtig; „Dauer … gemessen in fortlaufenden Tagen“ in `vertriebskosten_dauer_mono` ist korrekt.

**5.** `abschreibungswert_le_markt`/`abschreibungswert_mono_markt`: Das Ausgangsmodul modelliert „Börsenkurs oder Marktpreis“ als einen Wert (`Option Nat`); der Text spricht vom „niedrigeren“ von beiden (§ 207 Satz 1). Mit beiden bekannt wäre der niedrigere maßgebend; das ist im Ausgangsmodul zu notieren (nicht Gegenstand dieser Dateien). Der Befund zur Lesart „Kosten als Obergrenze“ ist dagegen sauber: er nennt `§ 207 Satz 1` allein als nicht tragend und die Obergrenze als Folge von § 206 Abs 1 („Lesart“); § 207 Satz 2 nennt die Kosten ausdrücklich („übersteigen die Anschaffungs- oder Herstellungskosten den beizulegenden Wert“), was für den `none`-Zweig den Wortlaut trägt.

## Zu den fünf Prüfpunkten

1. **Namen und Aussagen:** `…_gdw` stehen alle bei Äquivalenzen (`vertriebskosten_ja_gdw`, `festwert_ja_gdw`, `festwertAnpassung_none_gdw`, `gruppe_nein_gdw`; alle als `↔` bewiesen). „nie“ trägt jeweils einen Allquantor (`ansatz_le_kosten`, `abschreibungswert_le_kosten`, `zuschreibung_obergrenze` mit `hb : b ≤ k`). Überzogen sind nur die Stellen aus Klasse 2 Fund 1, Klasse 3 Fund 6 und 7.
2. **Lesarten:** Kosten als Obergrenze (§ 207) ist als Lesart gekennzeichnet; Deckel der Zuschreibung durch fortgeführte Kosten ist in Docstring und Frage als Lesart genannt (Ausgangsmodul: eigene Spannung); die Abrundung des Durchschnitts steht im Befund als Lesart. Nicht gekennzeichnet sind die Lesarten aus Klasse 3 Fund 1, 3 und 4.
3. **Fragen:** Alle fünf beginnen mit Ja/Nein, die Rechenbeispiele stimmen; Mängel in Annahmen und Fragestellung stehen in Klasse 3 Fund 8.
4. **Schweigen als „nein“:** Klasse 2 Fund 2 (Firmenwert) und Klasse 3 Fund 3 und 4 (Umkehrschlüsse bei „können, wenn“).
5. **Satznamen:** alle eindeutig (grep), Namensstil siehe Klasse 4 Fund 2.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2-1 (Monotonie, „genau einer von beiden“) | Satz `abschreibungswert_mono_beizulegend` ergänzt; Befund sagt „einschließendes Oder“. |
| Klasse 2-2 (Geschäftswert „nie Zuschreibung“) | Kopf, Docstring, Frage: „keine Zuschreibungspflicht im Modell“, § 208 Abs 2 verbietet nichts; als ausgewiesen gekennzeichnet. |
| Klasse 3-1, 3-2 (Gruppen) | Lesart „getrennte Gruppen“ im Befund gekennzeichnet; Docstring „weder … noch“. |
| Klasse 3-3, 3-4 (Vertriebskosten, Festwert, Umkehrschluss) | Lesarten („soweit“ als „wenn“, abschließende Aufzählung, `nein` ⇒ `keine`) im Befund genannt; „zulässig“ statt „steht zu“. |
| Klasse 3-5 (insoweit) | im Befund als nicht modelliert genannt. |
| Klasse 3-6, 3-7 (Hypothesen, Zahlenbeispiel) | Hypothese `0 < gesamtMenge` und leere Liste im Befund; `fifo_lifo_fallende_preise` als Beispiel gekennzeichnet; Endbestand über Gesamtmenge genannt. |
| Klasse 3-8 (Fragen) | Annahme und Abs 1 korrigiert; FIFO/LIFO-Frage neu gefasst (Cent, kein Allsatz); Hinweis auf Rechenbeispiel. |
| Klasse 4 | Docstrings der Hilfssätze, „ausgewiesen“ gekennzeichnet, Modultabelle ohne `zuschreibung_geschaeftswert_keine`. Der Umstand, dass Börsenkurs und Marktpreis ein Wert sind, steht im Befund. Unmögliche Eingabe (Ende vor Beginn) bleibt offen: Ausgangsmodul, unverändert. |
