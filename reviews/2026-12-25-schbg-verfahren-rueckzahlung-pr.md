# Review (zweite, unabhängige Durchsicht): SchBG §§ 13 bis 23

Inoffiziell, keine Rechtsauskunft.

Gegenstand: `SchBG/Verfahren.lean`, `SchBG/Aenderung.lean`, `SchBG/Rueckzahlung.lean`,
`Fragen/SchuelerbeihilfeVerfahren.lean`. Methode nach `semantische-pruefung`: erst eigene Antworten aus dem Normtext,
dann Vergleich mit dem Modell. Kein `lake build`; die Beweise wurden nicht nachgebaut.

Klassen: 1 falsches Ergebnis, 2 Widerspruch oder unehrlicher Typ, 3 fehlende Prüfung, 4 Text.

## Funde (nach Schwere)

### 1. Pensionierung zählt ohne ihre Bedingung (Klasse 1)

`SchBG/Aenderung.lean`, `Ereignisart.todKrankheitPension`, `anlass`, `erhoehungBeantragbar`.

§ 17 Abs 1: „… durch den Tod, eine schwere Erkrankung, die Pensionierung (Berentung) eines leiblichen Elternteiles
(Wahlelternteiles) oder des Ehepartners oder eingetragenen Partners des Schülers, wegen Krankheit, Unfall oder
Erreichung der Altersgrenze oder durch Arbeitslosigkeit …“

Die Pensionierung ist nur ein Anlass, wenn sie wegen Krankheit, Unfall oder Erreichung der Altersgrenze eintritt. Das
Modell fragt den Grund nicht ab: Geht ein Elternteil aus einem anderen Grund vorzeitig in Pension, liefert
`anlass .todKrankheitPension .elternteil` trotzdem `ja`. Die alten Fassungen (`NOR12121100`, `NOR40113330`) enthalten
die Bedingung ebenso.

Vorschlag: Die Pensionierung als eigene Ereignisart mit dem Grund als Eingabe führen. Bei anderem Grund `offen` (es
bleibt „ein gleich schweres, von außen kommendes Ereignis“ zu prüfen).

### 2. Erschleichung: Rückforderung null oder offen, obwohl der Bescheid nichtig ist (Klasse 1)

`SchBG/Rueckzahlung.lean`, `rueckzahlungCent` (`.unwahreAngaben`), `nichts_zurueck_wenn_richtig`, erster Befund.

§ 21 Abs 1 Z 1: „deren Gewährung durch unvollständige oder unwahre Angaben maßgebender Tatsachen veranlaßt oder
erschlichen wurde“. § 16 Abs 5: „Wird der Bezug einer Beihilfe erschlichen, so ist der Bescheid, mit dem sie
zuerkannt wird, nichtig.“

`rueckzahlungCent` kennt die Erschleichung nicht. Bei erschlichener Beihilfe liefert sie `some 0`, wenn die Beihilfe
rechnerisch auch zugestanden wäre, und `none`, wenn ein Teil zustand. Nach § 16 Abs 5 fehlt dann aber der Titel für
den ganzen Bezug, und § 21 Abs 3 spricht von den „empfangenen Beträgen“. `Verfahren.lean` zitiert § 16 Abs 5, die
Rückzahlung berücksichtigt ihn nicht.

Vorschlag: `erschlichen : Wertung` als Eingabe. Bei `.ja` der empfangene Betrag (mit Verweis auf § 16 Abs 5) oder
mindestens `none`; bei `.offen` `none`, wo die Ergebnisse auseinandergehen. `nichts_zurueck_wenn_richtig` und den
Befund auf „nicht erschlichen“ einschränken.

### 3. § 20: eine offene Lesart ist als „nein“ verdrahtet (Klasse 2)

`SchBG/Aenderung.lean`, `minderungGeboten`.

§ 20: „Wurde die Beihilfe auf Grund einer Schätzung gemäß § 3 Abs. 3 bis 5 oder gemäß § 17 wegen Aufgabe oder
Einschränkung der Berufstätigkeit bewilligt und wurde wieder eine Berufstätigkeit aufgenommen …“

„wegen Aufgabe oder Einschränkung der Berufstätigkeit“ kann nur zu § 17 gehören oder auch zur Schätzung. Die
Schätzung nach § 3 Abs 4 und 5 setzt keine Berufsaufgabe voraus. Bei der anderen Lesart wäre
`minderungGeboten .schaetzung false true` wahr, das Modell sagt `false`. Die Lesart ist benannt, aber kein Satz stellt
beide gegenüber.

Vorschlag: Ergebnis `Wertung`, für `.schaetzung` ohne Berufsaufgabe `.offen`.

### 4. Stundung ohne neuen Anspruch wird als Anspruch ausgegeben (Klasse 2)

`SchBG/Rueckzahlung.lean`, `einbringung`.

§ 21 Abs 2: „Im Falle eines neuen Beihilfenanspruches ist die Rückzahlungsforderung gegen diesen aufzurechnen. Ist
eine Aufrechnung nicht möglich oder tunlich, so ist Stundung bis zu einem Jahr zu gewähren oder die Rückzahlung in
Teilbeträgen zu gestatten.“

Der zweite Satz kann an den Fall des ersten anknüpfen. Ohne neuen Anspruch liefert das Modell dennoch
`stundungOderRaten`, also ein Recht auf Stundung oder Raten. Die Lesart steht im Docstring, ein Satz zum Unterschied
fehlt.

Vorschlag: Für `neuerAnspruch = false` `.offen`, oder die Lesart als Eingabe mit Vorgabe `.offen`.

### 5. Zinsen: unter einem Jahr kommt null heraus (Klasse 3)

`SchBG/Rueckzahlung.lean`, `zinsenCent`.

§ 21 Abs 3: „die empfangenen Beträge ab deren Erhalt mit 4 vH zu verzinsen“.

Bei elf Monaten ergibt `volleJahre = 0` den Wert `some 0`, also „keine Zinsen“. Der Text verzinst ab Erhalt. Die
Einschränkung steht nur unter „Nicht modelliert“.

Vorschlag: Zeitraum in Tagen oder Monaten als Eingabe und `none`, wenn ein angebrochenes Jahr übrig bleibt.

### 6. § 17 vor dem 1. September 1988 aus ungelesenem Text beantwortet (Klasse 3)

`SchBG/Aenderung.lean`, `anlass`, `erhoehungBeantragbar`.

Die älteste genannte Fassung (`NOR12121100`) gilt seit 1. September 1988. `anlass` antwortet schon ab 9. September
1983 mit `ja` oder `nein`.

Vorschlag: `none` vor dem 1. September 1988, oder die ältere Fassung lesen und nennen.

### 7. Volljährige: auch ein Antrag einer beliebigen dritten Person ist „wirksam“ (Klasse 3)

`SchBG/Verfahren.lean`, `antragsform`, `antragsform_faelle`.

§ 14 Abs 2 regelt nur Minderjährige. `antragsform false false` heißt „volljährig, nicht von den
Erziehungsberechtigten eingebracht“ und ergibt `wirksam`, auch wenn nicht der Schüler selbst eingebracht hat. Der
Docstring sagt nur, der volljährige Schüler könne selbst einbringen.

Vorschlag: Wer einbringt als Aufzählung (Schüler, Erziehungsberechtigte, andere); „andere“ ergibt `nichtGeregelt`
(bei Minderjährigen `maengelbehebung`).

### 8. Frage „Vater arbeitslos“: Annahmen und Anrechnung (Klasse 4)

`Fragen/SchuelerbeihilfeVerfahren.lean`, `frage_vater_arbeitslos`.

Die Frage lautet „Wie viel noch nachgezahlt“. Wer schon Beihilfe bekommt, erhält nicht 1 200 Euro, sondern 1 200 Euro
abzüglich der für Jänner bis Juni schon gewährten Beihilfe gleicher Art (§ 17 Abs 2). Es fehlt auch die Annahme, dass
für dieses Schuljahr angesucht wurde und die Erhöhung beantragt wird (§ 17 Abs 1).

Vorschlag: „Offen: 1 200 Euro abzüglich dessen, was für Jänner bis Juni schon gezahlt wurde …“ mit beiden Annahmen.
Bei `frage_abbruch_januar` ebenso nennen: rechtzeitig beantragt, keine Semesterform.

### 9. Antworten mit Fachsprache des Projekts (Klasse 4)

`Fragen/SchuelerbeihilfeVerfahren.lean`: „die Übertragung auf den Antrag ist eine Anwendung“
(`frage_minderjaehrig_selbst`), „rechnet das Modell nicht“ (`frage_verjaehrung_2030`).

Vorschlag: „Das hat der Verwaltungsgerichtshof für die Berufung entschieden; für den Antrag nehmen wir dasselbe an.“
und „Annahme: Nichts hat die Verjährung unterbrochen oder gehemmt.“

### 10. Strafbarkeit: „außer“ liest sich wie „dann nicht strafbar“ (Klasse 4)

`frage_hilfe_strafbar`. „Ja, als Verwaltungsübertretung …, außer die Tat ist anderswo strenger bedroht“.

Vorschlag: „Ja. Ist die Tat anderswo strenger bedroht, etwa als Beitrag zum Betrug, wird nach dieser strengeren
Bestimmung bestraft, sonst …“.

### 11. Befund zur Meldepflicht zu weit (Klasse 4)

`SchBG/Aenderung.lean`, zweiter Befund und `meldepflichtig_ohne_unterhalt`. § 19 nennt § 21 Abs 1 Z 3, nicht Z 4.
Daraus folgt nur, dass § 19 diese Meldung nicht verlangt, nicht „ist nicht zu melden“.

Vorschlag: Überschrift „§ 19 verlangt für eine nachträglich höhere Unterhaltsleistung keine Meldung“.

### 12. Rechtssatz X02 überzeichnet (Klasse 4)

`SchBG/Rueckzahlung.lean`, Abschnitt Rechtsprechung: VwGH 95/10/0195 (X02) sei zur „Haftung der nach § 14 Abs 2
Einbringenden“. Der Rechtssatz entscheidet nicht über die Haftung. Er nutzt sie als Argument, § 14 Abs 2 auch auf die
Berufung zu beziehen.

Vorschlag: So formulieren.

## Geprüft ohne Fund

* Frage zur Ergänzung: 2. Juli 2027 ist ein Freitag, Montag ist zu spät.
* Abbruch im Jänner: fünf Zehntel, 625 Euro (deckt sich mit BVwG I413 2296270-1).
* Verjährung: Ende 31. Dezember 2029 (Montag); Wochenendfälle 2028/29 als `offen`.
* Entscheidungsfrist mit Monatsende und freiem Tag; Löschfrist; Fälligkeit nach zwei Wochen.
* Rechtsprechung: VwGH 95/10/0195 (X01, X03), 92/10/0386, 95/10/0165 und BVwG I413, I415, W227, W203 2232967-2 sagen,
  was angegeben ist (X02 siehe Fund 12). Zusätzliche Suchen ohne „AND“ (Verjährung, Erschleichung, Minderung bei
  Berufstätigkeit) ergaben in den jeweils abgefragten Gerichten keine Treffer.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Eigene Ereignisart `pensionAndererGrund`, Ergebnis `offen` für Eltern und Partner. |
| 2 | Eigener Grund `erschlichen`: alles Empfangene, als Lesart der §§ 16 Abs 5 und 21 Abs 3 benannt; Satz und Befund auf „nicht erschlichen“ eingeschränkt. |
| 3 | `minderungGeboten` gibt eine `Wertung`; Schätzung ohne Berufsaufgabe ist `offen`. |
| 4 | Ohne neuen Anspruch `offen`. |
| 5 | Zinsen unter einem vollen Jahr: `none`. |
| 6 | `anlass` antwortet erst ab 1. September 1988. |
| 7 | Wer einbringt ist eine Aufzählung (`Einbringer`); andere Personen bei Volljährigen `nichtGeregelt`. |
| 8 bis 12 | Fragen, Befund und Rechtsprechungsabschnitt wie vorgeschlagen umformuliert. |

Nachtrag der Schlussprüfung: `anlass` gab bei Tod, Krankheit oder Pensionierung einer in § 17 Abs 1 nicht genannten Person (etwa
schwere Erkrankung des Schülers selbst) `nein`; das kann aber ein gleich schweres, von außen kommendes Ereignis sein, jetzt `offen`.
Ebenso beim eingetragenen Partner vor 2010.
