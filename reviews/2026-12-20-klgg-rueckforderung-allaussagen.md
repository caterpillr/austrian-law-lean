# Review KlGG Rückforderungsfristen, Allaussagen (20. 12. 2026)

Geprüft: `AustrianLawLean/KlGG/PachtzinsAllaussagen.lean` und `AustrianLawLean/Fragen/KleingartenRueckforderung.lean` (Branch `fleet/klgg-rueckforderung-allaussagen`, ein Commit, keine Definition in `KlGG/Pachtzins.lean` geändert). Quelle: `.ris-cache/` (NOR12146550, NOR12146556, NOR12018626); kein RIS-Zugriff.

## Ergebnis

Klasse 1: 0. Klasse 2: 0. Klasse 3: 3. Klasse 4: 5.

Der Bau beider Module ist mit `--wfail` grün. Die geprüften Sätze hängen nur an `propext`, `Classical.choice`, `Quot.sound`, kein `sorry`. Die Beweise tragen, was ihre Typen sagen. Alle Wochentage der Beispiele stimmen (10. 5. 2028 Mittwoch, 28. 2. 2028 Montag, 10. 6. 2028 Samstag, 10. 6. 2029 Sonntag); die Klemmregel (29. 2. 2028 bis 28. 2. 2029, § 902 Abs 2 ABGB: „auf den letzten Tag dieses Monats“) stimmt mit dem Cache. Die Wortlautzitate „innerhalb eines Jahres, gerechnet vom Zeitpunkt der Leistung“ (§ 11 Abs 5 Satz 2) und „innerhalb von drei Jahren, gerechnet vom Zeitpunkt der Leistung“ (§ 5 Abs 4, § 11 Abs 6 Satz 1) stehen wörtlich in den Normtexten.

## Klasse 3: überzogene oder nicht mitbewiesene Behauptungen

1. **`Fragen/KleingartenRueckforderung.lean`, `frage_abloese_vs_pachtzins`, und `PachtzinsAllaussagen.lean`, `abloese_ja_pachtzins_ja`.** Frage und Docstring sprechen vom überhöhten Pachtzins „aus derselben Zahlung“ bzw. „aus derselben Leistung“, und die Frage setzt „egal wann ich sie bezahlt habe“. Der Satz vergleicht nur zwei Fristen (ein und drei Jahre) für dasselbe Leistungsdatum. Ablöse (§ 11 Abs 5, Entschädigung nach § 16) und Unterpachtzins (§ 11 Abs 6) sind verschiedene Leistungen; ob eine Zahlung das eine oder das andere ist, ist die Rechtsfrage, die das Modell offen lässt. „Egal wann“ gilt nur für gültige Leistungsdaten ab dem Jahr 2000 (Hypothesen `hd`, `h2000`; die Antwort nennt das, die Frage nicht), und die Voraussetzung ist `ja` für die Ablöse, nicht „noch möglich“ (`offen` am Karfreitag zählt nicht). Vorschlag: „zwei Zahlungen am selben Tag“ statt „dieselbe Zahlung“, Frage ohne „egal wann“ oder mit der Annahme in der Frage.
2. **`PachtzinsAllaussagen.lean`, `pachtzins_nein_abloese_nein` (Docstring und Kopf).** „Ist der Pachtzins am Stichtag verjährt (`nein`)“: `nein` heißt im Modell nur „Frist ohne Hemmung abgelaufen“. Die Hemmung nach § 5 Abs 4 Satz 2 und § 11 Abs 6 Satz 2 läuft in der Verjährung des Pachtzinses weiter; mit anhängigem Verfahren ist der Anspruch nicht verjährt, obwohl das Modell `nein` gibt (der Kopf von `KlGG.Pachtzins` sagt das beim `@nicht-modelliert`: „gibt damit bei Hemmung zu früh das Ende der Frist an“). Dasselbe gilt für das Wort „verjährt“ im Kopf („Ist der Pachtzins verjährt (`nein`)“) und für `verspaetet_nach_verschiebung` („immer `nein`“). Der Kopf nennt die Hemmung nur für § 11 Abs 6 Satz 2, nicht für § 5 Abs 4 Satz 2, und nennt sie unter „Lesart“ und „Nicht modelliert“, aber nicht dort, wo `nein` gelesen wird. Vorschlag: „nach Ablauf der Frist ohne Hemmung (`nein`)“ und § 5 Abs 4 Satz 2 ergänzen. Die Sätze selbst bleiben richtig (sie gelten im Modell).
3. **Stichtage vor der Leistung (Kopf, `rueckforderbar_frueher`, `rueckforderbar_bis_rechnerisches_ende`).** Kopf: „konnte es an jedem früheren (ab der Leistung)“. Der Satz hat keine Hypothese „Stichtag ab der Leistung“; und `rueckforderbar_bis_rechnerisches_ende` („Bis zum rechnerischen Ende ist die Rückforderung immer `ja`“) gilt auch für Stichtage vor der Leistung (Gegenbeispiel: Stichtag 1. 1. 2020, Leistung 10. 5. 2027, Ergebnis `ja`). Das Modell prüft den Beginn nicht (eine Rückforderung vor der Leistung gibt es nicht). Entweder die Klammer streichen und im Docstring sagen, dass der Beginn nicht geprüft wird, oder eine Hypothese `leistung.toTag ≤ stichtag.toTag` aufnehmen; die Aussage „immer“ ohne diesen Hinweis ist stärker als das, was das Gesetz meint.

## Klasse 4: kleinere Unschärfen

1. **`verspaetet_nach_verschiebung`, Anwendungsbeispiel und Frage `frage_ende_sonntag`.** Der Satz sagt „mehr als 14 Tage nach dem rechnerischen Ende“ (`ende + 14 < stichtag`). Das Beispiel schreibt „nach 14 weiteren Tagen (25. Mai)“: 14 Tage nach dem 10. Mai ist der 24. Mai, der 25. Mai ist der 15. Tag; und die Frage sagt „nach spätestens 14 Tagen über dem rechnerischen Ende … `nein`“, richtig wäre „mehr als 14 Tage nach“. Off-by-one im Text, nicht im Beweis.
2. **Kopf, Quellenzeile.** „§ 11 Abs 6 Satz 1 und § 5 Abs 4, NOR12146550“: NOR12146550 ist § 5; § 11 mit Abs 5 und 6 ist NOR12146556 (im selben Satz für Abs 5 genannt). Auch steht dort, § 11 Abs 6 sei die Verjährungsfrist „in jedem Fall“ (Wortlaut), das Modell rechnet aber Abs 5 (Ablöse, „können … zurückgefordert werden“) und Abs 6 mit derselben Funktion; das ist nicht falsch, aber nicht genannt.
3. **Kopf, Hausstil.** `rueckforderung_fristen_vergleich`: „nicht allgemein bewiesen“ steht in „…“, ist aber ein Zitat aus einem Docstring, kein Normtext; nach AGENTS.md 3.2 in ‚…‘ setzen. „Nichts über Fristen der §§ 11a“ ist ein Tippfehler (gemeint § 11a).
4. **`frage_abloese_ein_jahr` und `frage_ende_sonntag`.** Die Antwort zu Frage 1 stellt die Rückung als feste Rechnung dar („ein Ende an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag“); das gilt nur für `Regel.zivilrecht` (Art 5 EuFrÜb) und ist Lesart (§ 902 ABGB und die Rückung sind im Kopf von `KlGG.Pachtzins` als Lesart geführt, die Regel ist Parameter; unter `.abgb903` rückt der Samstag nicht). Die Antwort zu Frage 3 beginnt mit „Im Modell bis Montag …“ statt mit „Ja“, „Nein“ oder „Offen“ (PAKET.md: eine Antwort beginnt mit „Ja“ oder „Nein“, sonst ist sie „offen“); die Frage „Bis wann …?“ ist keine Ja/Nein-Frage. Als „Kann ich am 11. Juni 2029 noch zurückfordern?“ gestellt, wäre sie ein „Ja“, und der Satz trüge sie.
5. **Namen.** `abloese_ja_pachtzins_ja` und die Überschrift „Ablöse schlägt Pachtzins nie“ sind mehrdeutig („schlägt“ kann „hat Vorrang“ heißen); bewiesen ist: Ablöse rückforderbar (`ja`) impliziert Pachtzins rückforderbar (`ja`). Die Überschrift im Kopf genauer fassen (etwa „Ist die Ablöse rückforderbar, ist es auch der Pachtzins aus einer Leistung am selben Tag“). Der Kopf nennt die Annahme „gültige Daten ab dem Jahr 2000“ pauschal für alle Sätze; sie braucht nur `abloese_ja_pachtzins_ja`, `pachtzins_nein_abloese_nein`, `rueckforderbar_spaetere_leistung` (die übrigen Sätze haben keine Hypothese über das Datum).

## Lesarten

Ehrlich genannt sind: § 902 ABGB mit Klemmregel (im Kopf und in den Fragen), die Fristverschiebung als Parameter `r` und Kalender `k` (jeder Satz quantifiziert über beide), die Grenze 14 als Modellgrenze (nicht Gesetz), `offen` nur über die Karfreitagsnotifikation (`entschieden_nie_offen`; die Umkehrung, dass `offen` dann auch vorkommt, behauptet niemand). Nicht genannt: die Hemmung nach § 5 Abs 4 Satz 2 (siehe Klasse 3, Nr. 2) und dass der Beginn der Frist (Stichtag nicht vor der Leistung) nicht geprüft wird (Klasse 3, Nr. 3). Mutationstest wurde nicht gefahren; die Beispiele im Anwendungs-`example` jedes Satzes beschränken beide Seiten der Grenzen (ja und nein).

## Erledigung

| Fund | Erledigung |
|---|---|
| K3-1 (dieselbe Zahlung, „egal wann“) | Frage und Docstrings: zwei Zahlungen am selben Tag, Voraussetzung `ja`, Annahme ab 2000 in der Antwort. |
| K3-2 („verjährt“, Hemmung) | „Frist ohne Hemmung abgelaufen“; § 5 Abs 4 Satz 2 und § 11 Abs 6 Satz 2 genannt. |
| K3-3 (Stichtag vor der Leistung) | Klammer gestrichen; Docstrings sagen, dass der Beginn nicht geprüft wird. |
| K4-1 (14 Tage) | „mehr als 14 Tage“, Beispiel „am 25. Mai“. |
| K4-2 (NOR-Nummer) | § 11 Abs 6: NOR12146556. |
| K4-3 (Hausstil, Tippfehler) | ‚…‘ statt „…“; „des § 11a“. |
| K4-4 (Fragen) | Frage 3 als Ja/Nein-Frage; Regel `.zivilrecht` und Lesart in Frage 1 genannt. |
| K4-5 (Namen, Annahme ab 2000) | Überschrift „Ist die Ablöse rückforderbar, ist es auch der Pachtzins“; Annahme ab 2000 nur bei drei Sätzen. Satzname `abloese_ja_pachtzins_ja` bleibt (sagt die Implikation). |

## Nachtrag (Zusammenlegung)

Die Sätze `abloese_ja_pachtzins_ja` und `pachtzins_nein_abloese_nein` samt Hilfssatz `plusJahre_tag_mono` und die zugehörige Frage wurden
entfernt: `KlGG/FristenAllaussagen.lean` beweist dieselben Aussagen als `abloese_ja_dann_pachtzins_ja` und `pachtzins_nein_dann_abloese_nein`.
