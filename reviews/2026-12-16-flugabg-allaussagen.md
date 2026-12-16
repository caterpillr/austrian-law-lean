Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

# Review: FlugAbgG Allaussagen und Fragen Flugabgabe (2026-12-16)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: `AustrianLawLean/FlugAbgG/AbgabeAllaussagen.lean`, `AustrianLawLean/Fragen/Flugabgabe.lean`; Ausgangsmodul `AustrianLawLean/FlugAbgG/Abgabe.lean`.
Quelle des Gesetzestexts: die Zitate im Kopf von `Abgabe.lean` (kein RIS-Zugriff, kein `ris.py`). Dateien wurden nicht geändert, die Beweise nicht neu gebaut.

## Ergebnis in Kürze

Die Sätze selbst stimmen: Alle Ungleichungsrichtungen und alle „genau dann“ sind richtig (je Fall nachgerechnet). Beanstandet wird die Prosa: In Befunden, Docstrings und Fragen steht „seit 1. September 2020“, wo der Satz nur für die Fassung `.ab2020` gilt. Der Befund zur Umsatzsteuer geht über § 5 Abs 3 hinaus, und eine Frage ist nicht ganz zu Ende beantwortet. Funde der Klasse 1 gibt es keine.

## Geprüft und in Ordnung

* `betrag_neu_gdw`, `betrag_neu_fallend_in_entfernung`: Richtung stimmt. `e ≤ e'` ergibt `b' ≤ b`, also „nicht steigend“. Grenzen 349 999 m (3000) und 350 000 m (1200) stimmen mit „weniger als 350 km“ (`e < kurzstreckeMeter`) überein.
* `neu_billiger_gdw`: Alle Fälle nachgerechnet. Unter 350 km ist n = 3000 und damit größer als jedes a (350, 750, 1750). Ab 350 km ist n = 1200, und nur bei `.lang` (1750) gilt n < a. Das Beispiel deckt lang/350 000, lang/349 999 und mittel/350 000 ab.
* `fassungFuer_frueher_gdw`, `fassungFuer_bis2020_gdw`, `fassungFuer_ab2020_gdw`: stimmen mit `fassungFuer` überein. Zusammen sind sie eine vollständige und disjunkte Einteilung, weil `Fassung` genau drei Konstruktoren hat.
* `fassungFuer_monoton`, `rechtsgeschaeft_ab_2020_ohne_wirkung`: stimmen mit dem Docstring überein (Fälle a < 2018, a ≤ 31. 8. 2020, später; `none` gegen `some g`, g ≥ 1. 9. 2020 geben dasselbe Ergebnis).
* `abgabe_neu_grenzen`: `1200 * zahlende ≤ x ≤ 3000 * zahlende` entspricht dem Docstring.
* `abgabe_append`: gilt für beliebiges `f`, ohne Zusatzannahme zur Pflicht. Dort, wo nur `abgabepflichtig` zählt, folgt das aus dem Beweis; der Docstring ist richtig.
* Zahlenbeispiele am Ende von `AbgabeAllaussagen.lean`: 50 mal 12 Euro = 60 000 Cent, 38 mal 12 Euro = 45 600 Cent, Summe 105 600 Cent, 88 mal 30 Euro = 264 000 Cent. Alles richtig.
* Lesart zu § 16 Abs 7 Satz 4 („Rechtsgeschäft zu Grunde liegt“): Die zeitliche Lesart (das Modell prüft nicht, ob das Rechtsgeschäft vor dem Abflug liegt) ist in Befund und Docstring von `altes_rechtsgeschaeft_haelt_alt` benannt. Der Wortlaut im Kopf von `Abgabe.lean` stimmt mit dem Zitat im Befund überein.

## Funde

### Klasse 2: Aussage zu weit

1. **Umsatzsteuer gilt nicht für alle Abgaben (Befund „Abgabe eines Abflugs“ im Kopf von `AbgabeAllaussagen.lean`).**
   Dort steht: „Die Umsatzsteuer ist nach § 5 Abs 3 im Betrag enthalten“. Der Wortlaut (Kopf von `Abgabe.lean`) lautet aber: „Die Abgabe für Kurzstreckenflüge versteht sich einschließlich einer allenfalls anfallenden Umsatzsteuer.“ Das betrifft nur die Kurzstreckenflüge. Im Kopf von `Abgabe.lean` heißt es dazu in Annahme (5), das sei eine Lesart (geltende Fassung: Flüge unter 350 km; alte Fassung: Kurzstrecke der Anlage 1).
   Der Befund verallgemeinert auf jede Abgabe und lässt das Wort „Lesart“ weg. Für einen Flug von 350 km oder mehr (12 Euro) sagt Abs 3 nichts. Vorschlag: auf Flüge unter 350 km beschränken und Annahme (5) verweisen, oder streichen.

2. **„Seit 1. September 2020“ gilt nur für die Fassung `.ab2020`, nicht für jeden Abflug seit diesem Tag.**
   Betroffen sind:
   * der Befund „Je weiter, desto billiger“ („Seit 1. September 2020 ist der Tarif ... nicht steigend“);
   * der Docstring von `betrag_neu_fallend_in_entfernung`;
   * der Befund „Wann die Neufassung billiger ist“ („seit 1. September 2020 genau dann niedriger“);
   * der Docstring von `abgabe_neu_grenzen` („Seit 1. September 2020 liegt die Abgabe ... zwischen 12 Euro ... und 30 Euro“);
   * der Befund „Abgabe eines Abflugs“.

   Die Sätze handeln von `.ab2020`. Nach § 16 Abs 7 Satz 4 gilt aber auch für Abflüge nach dem 31. August 2020 die alte Staffel, wenn ihnen ein früheres Rechtsgeschäft zugrunde liegt. Das Modul beweist das selbst (`altes_rechtsgeschaeft_haelt_alt`, Beispiel Abflug 2030 mit Ticket vom 31. August 2020).
   Gegenbeispiel zur Aussage über 12 bis 30 Euro: Abflug am 1. 6. 2030 mit Rechtsgeschäft vom 31. 8. 2020 ergibt `fassungFuer = .bis2020`, Tarif 350 Cent bei Zone `.kurz`. Das liegt unter 1200 Cent. Der Satz gilt also nur „für Abflüge, auf die die geltende Fassung anzuwenden ist“. Vorschlag: „nach der geltenden Fassung (Abflüge nach dem 31. August 2020 ohne älteres Rechtsgeschäft)“. Die Aussage im Ausgangsmodul `neu_mindestens_12_euro` („für jeden Flug“) hat denselben Mangel (vorbestehend).

3. **`Fragen/Flugabgabe.lean`, `frage_kurzer_flug_teurer`: Annahme fehlt.**
   Antwort „Ja ... der Tarif steigt mit der Entfernung nie“ gilt nur für die geltende Fassung. Mit einem Rechtsgeschäft (Ticket) vor dem 1. 9. 2020 gilt für denselben Flug die Staffel. Dort steigt der Tarif mit der Zone, also in der Regel mit der Entfernung (Salzburg Zone 1: 3,50 Euro; Lissabon: nach der Anlage 2 Zone 2 oder 3, jedenfalls mehr). Die Antwort „Ja“ würde dann kippen. Die Annahmenliste („gewöhnlicher Passagier, abgabepflichtiger Abflug, Großkreisentfernung gegeben“) nennt das nicht. Vorschlag: Annahme „Abflug nach dem 31. August 2020 ohne vor dem 1. September 2020 geschlossenes Rechtsgeschäft“ ergänzen.

4. **`Fragen/Flugabgabe.lean`, `frage_saeugling_und_summe`: Antwort „ja zur zweiten Frage“ ist widersprüchlich und der Satz beweist sie nicht.**
   Frage: „wird der Flug mit der Zahl der Reisenden *immer* teurer?“ Antwort: „ja ... soweit abgabepflichtig; ... eine befreite Person ändert sie nicht“. „Immer teurer“ heißt streng wachsend; eine befreite Person ändert nichts. Die richtige Antwort ist „nicht immer; nie billiger, und nur jede nicht befreite Person erhöht um den Tarif“.
   Der Satz beweist nur `personBefreit ⟨10, false, false, none⟩ = true` und `abgabe_append`. Weder „befreite Person ändert nichts“ noch „nicht befreite Person erhöht um genau den Tarif“ noch „nie weniger“ (`abgabe_monoton_passagiere` in `Abgabe.lean`) wird dort bewiesen. Auch ist `abgabe_append` für sich keine Aussage über die Wirkung einer einzelnen Person. Vorschlag: „Nein, nicht immer, aber nie billiger“ und einen Satz für die Einzelperson ergänzen (etwa über `abgabe_append` mit `ps = [p]`), oder die Antwort kürzen.

5. **`Fragen/Flugabgabe.lean`, `frage_ticket_august_2020`: Lesart „Ticketkauf ist das Rechtsgeschäft“ nicht ausgewiesen.**
   § 16 Abs 7 Satz 4 spricht von einem Rechtsgeschäft, „das vor dem 1. September 2020 abgeschlossen worden ist“. Dass der Ticketkauf (Beförderungsvertrag) dieses Rechtsgeschäft ist, steht nicht im Gesetzestext. Es ist eine Lesart, die auch den Fall einer Umbuchung nach dem 31. 8. 2020 offenlässt. Die Annahmen nennen nur „das Rechtsgeschäft liegt dem Abflug zugrunde“ und lassen das Wort Lesart weg. Auch im Docstring von `altes_rechtsgeschaeft_haelt_alt` wird nur die zeitliche Lesart genannt. Vorschlag: „Lesart: der Ticketkauf ist das Rechtsgeschäft im Sinn des Satzes 4“ in die Annahmen der Frage und, kurz, in den Befund.

### Klasse 4: Prosa

6. **Überschrift „Je weiter, desto billiger“** (Befund und Docstring von `betrag_neu_fallend_in_entfernung`) klingt streng. Der Satz ist nur schwach monoton (Treppe mit einer Stufe bei 350 km): 400 km und 4 000 km kosten gleich viel. Der Text darunter sagt „nicht steigend“, die Überschrift sollte das auch tun (etwa „Je weiter, nie teurer“).

7. **Name `abgabe_gdw_pflichtig`** ist eine Implikation (mit Voraussetzung `betrag f z e = some b` und `abgabepflichtig a = true`), kein „genau dann“. Die Gegenrichtung steht in `abgabe_nicht_pflichtig_null` (nur für `f ≠ .frueher`). Vorschlag: Namen ändern oder im Docstring ausweisen.

8. **Befund „Welche Fassung gilt“** schreibt die vollständige Einteilung („drei Fassungen“, einschließlich `frueher`) § 16 Abs 7 Satz 3 und 4 zu. Die Grenze 1. Jänner 2018 stammt nicht aus Abs 7 Satz 3 und 4, sondern (laut Docstring `fassungFuer` in `Abgabe.lean`) aus § 16 Abs 5, der im Kopf nicht zitiert ist. Die Abs-7-Sätze betreffen nur die Grenze 2020. Ebenso nennt der Befund „Abgabe eines Abflugs“ das Ergebnis `none` für die Fassung vor 2018, aber kein Satz dieses Moduls beweist es (nur das `example` in `Abgabe.lean`). Vorschlag: Abs 5 mit Wortlaut im Kopf von `Abgabe.lean` nachtragen oder die Zuschreibung einschränken; `none` für `.frueher` als Satz ergänzen.

9. **Zahlenbeispiel Frage 1:** Wien–Lissabon sind nach allgemeinem Wissen rund 2 300 km (nicht „rund 2 000 km“). Für den Satz unerheblich, aber die Prosa ist ungenau (ohne Quelle; allgemeines Wissen).

10. **Grenzbeispiele:**
    * `abgabe_neu_grenzen` hat kein Beispiel auf beiden Seiten der Grenze (349 999 m/350 000 m mit Abgabe); es gibt nur 300 km und 1 000 km.
    * Der Fassungswechsel wird im Modul nur mit einem Abflug im Jahr 2030 und mit dem Abflug am 31. 8. 2020 selbst gezeigt. Der erste Tag danach (1. 9. 2020) mit einem Rechtsgeschäft vom 31. 8. 2020 fehlt im Modul; das Ausgangsmodul zeigt ihn nur mit 1. 10. 2020.
    * Beim Beispiel zu `neu_billiger_gdw` fehlt Zone `.kurz`/`.mittel` bei 349 999 m und `.kurz` bei 350 000 m. Dort gilt es für alle Entfernungen über `neu_kurzstrecke_teurer`, aber nur für `.kurz`.

## Erledigung

| Fund | Erledigt |
|---|---|
| 1 Umsatzsteuer | Befund nennt sie nur noch als nicht modelliert (Lesart, Annahme 5 in `FlugAbgG.Abgabe`) |
| 2 „seit 1. 9. 2020“ | Befunde und Docstrings sagen „geltende Fassung `.ab2020`“, mit Hinweis auf alte Rechtsgeschäfte; `neu_mindestens_12_euro` im Ausgangsmodul bleibt unverändert (vorbestehend, in PR-Text genannt) |
| 3 Frage Kurzflug | Annahme „Ticket nicht vor dem 1. 9. 2020“ ergänzt |
| 4 Frage Säugling/Summe | Frage und Antwort umgestellt: Summe der Teile, nie niedriger, nicht streng |
| 5 Frage Ticket | Lesart „Ticketkauf = Rechtsgeschäft“ und offene Umbuchung in den Annahmen |
| 6 bis 8 Prosa | Überschrift „Mit der Entfernung nie teurer“; `abgabe_gdw_pflichtig` als Implikation bezeichnet; Herkunft der Grenze 2018 und `none` vermerkt |
| 9 Entfernung | „mehr als 350 km“ |
| 10 Grenzbeispiele | Beispiele bei 349 999/350 000 m für alle Zonen, Abgabe beidseitig, Rechtsgeschäft 31. 8./Abflug 1. 9. 2020 ergänzt |
