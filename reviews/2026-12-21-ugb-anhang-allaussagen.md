# Review: UGB §§ 236–242, Allaussagen zum Anhang

Gegenstand: `AustrianLawLean/UGB/AnhangAngabenAllaussagen.lean` und `AustrianLawLean/Fragen/AnhangAngabenAllaussagen.lean` (Sätze über `AustrianLawLean/UGB/AnhangAngaben.lean`, Fassung 16. 12. 2026). Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Der Bau beider Module läuft fehlerfrei durch (`lake build`), kein `sorry`, kein `axiom`. Der Wortlaut wurde mit dem Kopf von `AnhangAngaben.lean` verglichen; das RIS wurde nicht abgefragt (nicht nötig, es geht um Prosa gegen Satz). Mutationstest und Gate wurden nicht gelaufen.

Ergebnis: Kein Fehler im Modell und kein falscher Satz (Klasse 1: keine). Alle Sätze beweisen, was sie formal sagen. Die Prosa sagt aber an mehreren Stellen mehr als der Satz (Klasse 2).

## Klasse 1 (Fehler im Modell oder Satz)

Keine.

## Klasse 2 (Prosa sagt mehr oder anderes als der Beweis)

1. **`fuenfJahresSummen_kurz`: Name, Docstring und Befund sagen „höchstens fünf“, der Satz gilt nur für genau fünf.** Der Satz nimmt die Liste `[a, b, c, d, e]` (genau fünf Beträge). Docstring („Bei höchstens fünf Jahresbeträgen …“) und Dateikopf („Bei höchstens fünf Jahren ist die erste Lesart der Gesamtbetrag“) behaupten eine Allaussage über Listen der Länge höchstens 5, die nicht bewiesen ist (Listen mit 0 bis 4 Elementen kommen nur in Beispielen von `anhang_fuenf_jahressumme` vor). Der Satz sagt zudem etwas über die zweite Lesart (`.2 = b + c + d + e`), das der Docstring nicht nennt. Abhilfe: `∀ l, l.length ≤ 5 → (fuenfJahresSummen l).1 = l.foldl (· + ·) 0` beweisen, oder Namen und Prosa auf „genau fünf“ ändern.

2. **`fuenfJahresSummen_unterschied`: „Beträge ab dem siebten Jahr gehen in keine Lesart ein“ ist durch den Satz nicht bewiesen.** Die Gleichung `erste + sechstes = zweite + erstes` hielte auch, wenn beide Lesarten dieselbe Restsumme `rest` enthielten (sie kürzt sich). Der Satz beweist also nur den Unterschied, nicht die Unabhängigkeit von `rest`. Das steht im Docstring, im Dateikopf und in der Antwort von `frage_fuenf_jahre` („zählen in keiner Lesart (`fuenfJahresSummen_unterschied`)“). Abhilfe: ein Satz `(fuenfJahresSummen (l ++ rest)).1 = …` mit Länge 5 bzw. 6 (Unabhängigkeit von `rest`), oder die Behauptung streichen. Das Zahlenbeispiel 1 bis 7 in der Frage zeigt es nur für einen Fall.

3. **`nahestehende_nein_entscheidet`: Prosa sagt `nichtGeregelt`, der Satz nur `nichtGeregelt ∨ ausgeschlossen`.** Dateikopf („ist das Ergebnis `nichtGeregelt`“) und Docstring („ist die Angabe nicht geregelt“) lassen den zweiten Ausgang weg. Bei `t = true` und mittelgroß oder groß ist das Ergebnis `ausgeschlossen`. Der Kern (kein `offen`, kein `besteht`) stimmt, die Prosa ist zu stark. Abhilfe: Prosa anpassen oder zusätzlich `t = false → … = nichtGeregelt` beweisen. Verwandt: `umsatz_nein_entscheidet` hat die Voraussetzung `n = .ja`, der Name „…_nein_entscheidet“ passt dazu nicht ganz (Klasse 4).

4. **Hundertprozentige Töchter (Dateikopf, `nahestehende_tochter_ausgeschlossen`): Reichweite von § 238 Abs 1 Z 12 Satz 3 zu weit gefasst.** Der Wortlaut nimmt nur „Geschäfte zwischen verbundenen Unternehmen“ aus, wenn die beteiligten Tochterunternehmen hundertprozentig gehalten werden. Die Prosa („Bei hundertprozentigem Anteilsbesitz der Töchter ist die Angabe über nahe stehende Geschäfte … ausgeschlossen“) liest wie ein Ausschluss für alle Geschäfte mit nahe stehenden Personen. Der Bool `hundertProzentTochter` trägt die Voraussetzung (Geschäft zwischen verbundenen Unternehmen, alle beteiligten Töchter hundertprozentig) nur im Namen. Abhilfe: im Befund und im Docstring der Sätze nennen, dass der Bool genau diese Eingabe bedeutet. Dazu: Der Befund verweist auf `nahestehende_tochter_*`, es gibt aber nur `nahestehende_tochter_ausgeschlossen`; „für kleine nicht geregelt“ steht in `nahestehende_klein_nicht_geregelt` (Verweis ungenau).

5. **`aufschluesselung_gdw`: „darf genau dann unterbleiben“ ist ein Umkehrschluss.** Der Satz beweist `Regelungslage = besteht ↔ …`. § 242 Abs 4 sagt nur „dürfen unterbleiben“ unter einer Bedingung; sonst sagt er nichts (im Modell `nichtGeregelt`). Docstring und Dateikopf formulieren „Sie darf genau dann unterbleiben“ und legen nahe, sonst dürfe sie nicht unterbleiben. Abhilfe: „Die Stelle gestattet das Unterlassen genau in diesen Fällen; sonst sagt sie nichts.“ Ebenso `aufschluesselung_mono` („Darf sie … unterbleiben, dann auch …“).

6. **Dateikopf: „Die Angaben des § 241 genau die mittelgroßen und großen Aktiengesellschaften (`pflicht_aktien_gdw`)“.** Der Satz behandelt nur `Angabe.aktienGattungen`, nicht alle sechs Angaben des § 241. Abhilfe: Satz für alle `a` mit `gruppe a = .aktiengesellschaftenMittelUndGross` formulieren (wie bei `pflicht_alle_gruppe`) oder die Prosa auf „die Angabe über Aktiengattungen“ beschränken. Dasselbe, schwächer, bei `pflicht_umsatz_gdw_gross`: „Die Umsatzaufgliederung besteht genau für große Gesellschaften“ sagt dem Grunde nach (Gruppe), ohne die Voraussetzungen des § 240 (erhebliche Unterschiede, kein erheblicher Nachteil). Im Ausgangsmodul widersprechen sich daher `pflicht .gross _ .umsatzAufgliederung = besteht` und `umsatzAufgliederungErforderlich .gross .nein .nein = nichtGeregelt`; die Prosa sollte „dem Grunde nach, ohne die Voraussetzungen des § 240“ sagen.

7. **`gesamtbezuege_ohne_verbundene` (Dateikopf: „sind für die Gesamtbezüge unerheblich“).** Das ist eine Lesart des Ausgangsmoduls (Bezüge von verbundenen Unternehmen stehen nicht in den Gesamtbezügen). § 239 Abs 1 Z 4 lit a Satz 3 sagt nur „gesondert anzugeben“; ob sie auch in die „für die Tätigkeit im Geschäftsjahr gewährten Gesamtbezüge“ fallen, lässt der Text offen. Der Satz folgt aus der Definition (`rfl`). Der Dateikopf-Annahmenabsatz nennt zwar „Sätze über das Modell“, der Befund liest sich aber wie eine Gesetzesaussage. Nach der Regel „Offene Lesarten nicht im Code entscheiden“ sollte der Docstring die Lesart als Lesart benennen. Außerdem fehlt der Hinweis, dass der Beweis `rfl` ist (AGENTS 3.2: Sätze, die nur eine Definition entfalten, sind als solche zu kennzeichnen und gehören nicht in die Modultabelle). Dasselbe gilt für `gesondertAnzugeben_nur_verbundene`.

## Klasse 3 (Verbesserungen)

1. **Fragen, `frage_fuenf_jahre`: Frage und Antwort passen nicht zusammen.** Die Frage lautet „Wie weit liegen die beiden Summen **höchstens** auseinander?“, die Antwort nennt den Unterschied (sechstes minus erstes Jahr), keine Höchstgrenze (die Differenz ist unbeschränkt). Außerdem gilt die Antwort nur bei mindestens sechs Jahresbeträgen; die Voraussetzung steht nur indirekt in der Frage. Vorschlag: „Um wie viel unterscheiden sich die beiden Summen?“ und „bei mindestens sechs Beträgen“ in die Antwort.

2. **Fragen, `frage_wachsen_verliert_nichts`.** Die Antwort „Nein“ gilt nur für `pflicht` (Gruppenebene), das die Erleichterungen des § 242 ausdrücklich ausklammert. Die Frage lautet unbeschränkt „irgendeine Angabe im Anhang“. Ein Satz im Modell („im Modell“ steht da) genügt, aber „ohne Berücksichtigung der Entlastungen des § 242“ sollte dabeistehen. Ebenso bei `frage_kleine_ag_ereignisse` und `pflicht_klein_ag_gdw`: Eine Kleinst-AG, die die Angaben nach § 237 Abs 1 Z 2 und 3 unter der Bilanz macht, braucht nach § 242 Abs 1 keinen Anhang; `pflicht` sagt dort trotzdem `besteht`. Der Dateikopf nennt „die Klasse `kleinst` gilt im Modell wie klein“, aber nicht diese Folge.

3. **Fragen, `frage_ausgeschiedenes_mitglied`.** Beide Beispiele sind tätig `true`; die andere Seite (nicht tätig, also nicht genannt) fehlt in der Frage (in `anzugebendeMitglieder_mem` und im `example` ist sie abgedeckt). Die Frage spricht von „einer großen Gesellschaft“, die Funktion kennt die Größe nicht; die Größe kommt aus `pflicht … .organmitglieder` im Ausgangsmodul und wäre in der Antwort nennenswert. Zudem „Vorstandsmitglied“ und Rechtsform: Das Modell unterscheidet nicht Vorstand und Aufsichtsrat.

4. **`aufschluesselung_gdw`, Bezugsgröße.** „Betreffen die Aufschlüsselungen … weniger als drei Personen“: Ob die Zahl je Aufschlüsselung (Z 3, Z 4) oder insgesamt zählt, ist eine offene Bezugsfrage; das Modell nimmt `anzahlPersonen` als Eingabe, im Docstring sollte das als Annahme stehen.

5. **`umsatz_nein_entscheidet`.** § 240 Satz 2 sagt „soweit“ (teilweise Ausnahme); das Ausgangsmodell macht daraus Alles-oder-nichts. Der Befund („dass ein erheblicher Nachteil droht … ist das Ergebnis `nichtGeregelt`“) sollte das als Annahme nennen.

6. **Unerreichbarer Konstruktor.** `Gruppe.kleineAktiengesellschaften` wird von `gruppe` nie geliefert; ein Allsatz `∀ a, gruppe a ≠ .kleineAktiengesellschaften` würde das festhalten und zeigen, dass `pflicht_alle_gruppe` und `pflicht_nur_besteht_oder_nicht_geregelt` nicht an dem toten Zweig hängen.

7. **Beispiele.** Es fehlen kleine Beispiele (Beide Seiten der Grenze) für `pflicht_umsatz_gdw_gross` und `pflicht_aktien_gdw` (etwa mittel/ag, mittel/gmbh, klein/ag) und für `nahestehende_klein_nicht_geregelt`. `fuenfJahresSummen_unterschied`: Das Beispiel hat sieben Beträge; die Grenze sechs (genau) und fünf (kürzer, dort gilt die Gleichung nicht) fehlt im Modul (steht nur in `anhang_fuenf_jahressumme` des Ausgangsmoduls).

## Klasse 4 (Nits)

* Hausstil Zitatformen: Eigene Wörter stehen in „…“ (`„verboten“` in `frage_kleine_ag_ereignisse`, `„ausgeschieden“` im Docstring von `anzugebendeMitglieder_ausgeschieden_egal` und im Dateikopf). Nach dem Hausstil ‚…‘. „folgenden fünf Jahren“ (Dativ) in Dateikopf und Frage ist keine Wortlautform (Wortlaut: „der folgenden fünf Jahre“).
* `giltAlsDerivat_gdw`: Docstring „Die Ware gilt … als Derivat“; gemeint ist der Vertrag über Waren. Der Satz steht weder im Dateikopf noch in der Modultabelle und beweist nur die Definition per Fallunterscheidung.
* `anzugebendeMitglieder_mem`: Kommt dieselbe Nummer mit `tätig = true` und `tätig = false` vor, steht sie in der Angabe (der Satz sagt „eine Eintragung … als tätig“, korrekt); die Prosa „genau dann, wenn sie im Geschäftsjahr tätig war“ setzt eine widerspruchsfreie Liste voraus.
* Dateikopf nennt „Dokumentnummern (`NOR40167663` bis `NOR40216777`)“; es sind sieben nicht lückenlos aufeinanderfolgende Nummern, besser die Liste verweisen.
* Docstring von `umsatz_nein_entscheidet`: „ob die andere Wertung offen ist oder nicht“ ist holprig; besser „auch wenn die andere Wertung offen ist“.

## Geprüft und in Ordnung

* `pflicht_mono_klasse`: Aussage, Voraussetzungen (Rang aus `Klasse.rang`, Kleinst = 0, klein = 1) und Prosa stimmen; die Voraussetzung `hb` ist erfüllbar.
* `pflicht_nur_besteht_oder_nicht_geregelt`: Aussage und Prosa stimmen.
* `pflicht_alle_gruppe`, `pflicht_umsatz_gdw_gross`, `pflicht_aktien_gdw` (Satz), `pflicht_klein_ag_gdw` (Satz, Voraussetzung `k.rang ≤ 1` im Docstring genannt): richtig.
* `nahestehende_tochter_ausgeschlossen`, `nahestehende_klein_nicht_geregelt`: richtig; „Feststehend schlägt offen“ wird in `nahestehendeAngabe` und `umsatzAufgliederungErforderlich` korrekt umgesetzt (Kleene `und`/`nicht`; `v = nein` oder `n = ja` entscheidet).
* `anzugebendeMitglieder_ausgeschieden_egal`, `fuenfJahresSummen_unterschied` (als Gleichung), `aufschluesselung_gdw`, `aufschluesselung_mono`, `giltAlsDerivat_gdw`: beweisen, was formal dasteht.

## Erledigung

| Befund | Erledigt |
|---|---|
| Klasse 2: `fuenfJahresSummen_kurz` „höchstens fünf“ | Docstring und Kopf auf „genau fünf Beträge“ |
| Klasse 2: „ab dem siebten Jahr“ | Kopf und Frage: nur die Gleichung ist bewiesen, der Rest folgt aus der Definition |
| Klasse 2: `nahestehende_nein_entscheidet` | Prosa nennt `nichtGeregelt` oder `ausgeschlossen`, nie `offen` |
| Klasse 2: hundertprozentige Töchter, Verweis `nahestehende_tochter_*` | Wortlaut von Satz 3 genannt, Verweise auf die zwei vorhandenen Sätze |
| Klasse 2: `aufschluesselung_*` Umkehrschluss | Prosa: Modell liefert `besteht`, sonst nichts geregelt |
| Klasse 2: `pflicht_aktien_gdw`, `pflicht_umsatz_gdw_gross` | Als Beispiel der Gruppe bzw. dem Grunde nach bezeichnet; Entlastungen des § 242 genannt |
| Klasse 2: `gesamtbezuege_ohne_verbundene` | Als Lesart des Ausgangsmoduls und als Entfaltung (`rfl`) ausgewiesen |
| Klasse 3: `frage_fuenf_jahre`, `frage_wachsen_verliert_nichts`, `frage_kleine_ag_ereignisse`, `frage_ausgeschiedenes_mitglied` | Frage umformuliert, § 242 genannt, Gegenseite (nicht tätig) ergänzt |
| Klasse 3: unerreichter Konstruktor, fehlende Beispiele | `gruppe_nie_kleine_ag` und Beispiele ergänzt |
| Klasse 3: Bezugsgröße Abs 4, „soweit“ § 240 | Bleibt als Lesart des Ausgangsmoduls; Hinweis in `PR.md` |
| Klasse 4 | Zitatform ‚…‘, „Vertrag über Waren“, Liste der Dokumentnummern, Docstring umformuliert |

Nachtrag: `frage_fuenf_jahre` heißt jetzt `frage_anhang_fuenf_jahre` (Satznamen sind im Projekt eindeutig).
