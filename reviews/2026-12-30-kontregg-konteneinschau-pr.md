# Semantisches Review: KontRegG §§ 4, 5, 7, 8, 9 (Kontenregister und Konteneinschau), 30. 12. 2026

**Gegenstand:** `AustrianLawLean/KontRegG/Kontenregister.lean`, `AustrianLawLean/KontRegG/Konteneinschau.lean`,
`AustrianLawLean/Fragen/KontenregisterKonteneinschau.lean`.

**Geprüft gegen:** KontRegG in der Fassung vom 30. 12. 2026 (§ 4 `NOR40278471`, § 5 `NOR40246334`, § 7 `NOR40246335` und
`NOR40185977`, § 8 `NOR40278472`, § 9 `NOR40278473`, §§ 1 bis 15 im Gesamttext), BAO § 143 (`NOR12043917`) und § 165
(`NOR12043939`), Rechtssätze des VwGH zu KontRegG §§ 4, 8 und 9 und RS0143722. In den Rechtssätzen zu §§ 8 und 9 zeigt die
Abfrage keine spätere Gegenentscheidung. Entscheidungstexte und Materialien wurden nicht gelesen.

**Ergebnis:** drei Funde der Klasse 1, einer der Klasse 2, vier der Klasse 3, vier der Klasse 4. Die Daten des Geltungsbeginns,
die Strafrahmen, die Grenztage (22./23. 1. 2021, 19./20. 7. 2022, 31. 12. 2030/1. 1. 2031) und die angeführten wörtlichen
Zitate aus den Rechtssätzen stimmen.

## Klasse 1: falsches Ergebnis

### 1.1 Die Registereinsicht braucht keine Bewilligung des Bundesfinanzgerichts

`Fragen/KontenregisterKonteneinschau.lean`, `frage_veranlagung_bankauskunft`, Zeile 21: „Jede Auskunft braucht außerdem die
Bewilligung des Bundesfinanzgerichts (§ 9 KontRegG).“ Die Frage betrifft die Einsicht ins Kontenregister. § 9 Abs 2 verlangt die
Bewilligung nur für „Auskunftsverlangen (§ 8)“, also für die Auskunft des Kreditinstituts. Die Auskunft aus dem Register (§ 4) ist
im Wege elektronischer Einsicht zu erteilen und kennt keine Bewilligung.

**Behebung:** „Nur die Auskunft der Bank (Konteneinschau, § 8) braucht außerdem die Bewilligung des Bundesfinanzgerichts (§ 9).
Die Einsicht ins Kontenregister braucht sie nicht.“

### 1.2 Die Maßgabe des § 165 BAO fehlt

`Konteneinschau.lean`, `Auskunft.imErmittlungsverfahren` (Zeile 96), `abs1` (Zeile 128) und Kopf (Zeile 28). § 8 Abs 1 erlaubt
das Verlangen „in einem Ermittlungsverfahren nach Maßgabe des § 165“ BAO. § 165 BAO beschreibt keine Verfahrensart, sondern die
Nachrangigkeit: Andere Personen sollen erst herangezogen werden, „wenn die Verhandlungen mit dem Abgabepflichtigen nicht zum Ziel
führen oder keinen Erfolg versprechen“. Diese Voraussetzung ist keine Eingabe und steht nicht unter „Nicht modelliert“.

**Gegenbeispiel:** Außenprüfung, begründete Zweifel, Eignung und Verhältnismäßigkeit `ja`, der Abgabepflichtige wurde noch nie
gefragt, Verhandlungen mit ihm versprechen Erfolg. `auskunftZulaessig` liefert `.ja`.

**Behebung:** eigene `Wertung` in `Auskunft` (etwa `verhandlungenErfolglos`, § 165 BAO), in `abs1` mit `und` verknüpft, dazu ein
Grenzbeispiel. `imErmittlungsverfahren` heißt „in einem Ermittlungsverfahren“, § 165 BAO gehört zum neuen Feld.

### 1.3 Verwertungsverbot bei überschießender Auskunft

`Konteneinschau.lean`, `verwertungsverbot` (Zeile 192), `Rekurs`, Befund (Zeilen 46 und 47), `verwertung_nur_zu_unrecht`. Das
Modell gibt ein Verbot nur, wenn das Bundesfinanzgericht im Rekurs die Bewilligung für unrechtmäßig hält; bei `.keinRekurs` und
`.bestaetigt` steht `.nein`. VwGH 28. 6. 2023, Ra 2023/13/0036 (ECLI:AT:VWGH:2023:RA2023130036.L05): »Sollte das Kreditinstitut
allenfalls irrtümlich über die eingeschränkte Bewilligung hinausgehend Auskunft erteilen, unterliegt diese überschießende
Auskunft im Abgabenverfahren einem Verwertungsverbot (§ 9 Abs. 5 KontRegG 2015).« Das gilt ohne Rekursentscheidung. Das Modul
führt denselben Rechtssatz (Zeile 71) nur für die Mitteilung des Spruchs an.

**Gegenbeispiel:** Das Gericht bewilligt ein Jahr, die Bank liefert zwei, niemand erhebt Rekurs. Modell: `.nein`.

**Behebung:** Eingabe `ueberDieBewilligungHinaus` (dann `.ja`, als Rechtssatz-Lesart mit einem Satz), den Rechtssatz unter
„Rechtsprechung“ zitieren, Befund und Satzname anpassen (der Satz zeigt kein „nur“ für alle Ausgänge).

## Klasse 2: irreführend

### 2.1 Die Teilbewilligung ist vom VwGH entschieden

`Konteneinschau.lean`, Zeilen 59 und 60 sowie 70: Die Teilbewilligung heißt „offen“ bzw. „bleibt außerhalb“, und angeführt ist
nur, dass sich das Verbot nicht aus dem Wortlaut ergibt. Ra 2023/13/0036 geht weiter: Eine Einschränkung überschreitet die
Sache nicht (L03), eine nur gänzliche Bewilligung oder Abweisung ist nicht gemeint (L02), die Bank erteilt Auskunft nur im
bewilligten Umfang (L05). Mehr oder anderes als beantragt darf das Gericht nicht bewilligen (L01).

**Behebung:** „Nach Ra 2023/13/0036 zulässig (weniger, nie mehr als beantragt); hier nicht modelliert.“

## Klasse 3: kleinere sachliche Mängel

### 3.1 Sicheres „nein“ im Verfahren zu Scheinunternehmen

`auskunftZulaessig` (Zeile 148) fragt laut Doc-Kommentar nach einem „Auskunftsverlangen nach § 8“, rechnet aber nur Abs 1. Für
ein Verlangen des Amtes für Betrugsbekämpfung nach Abs 1a ohne Ermittlungsverfahren der Abgabenbehörde kommt `.nein` heraus.
**Behebung:** Doc-Kommentar und Frage auf „Auskunftsverlangen der Abgabenbehörde nach § 8 Abs 1“ einschränken und auf Abs 1a
verweisen.

### 3.2 Der Ergänzungsauftrag ist eine Lesart

§ 8 Abs 3 lautet „nach Ausräumung von Zweifeln durch einen Ergänzungsauftrag nach § 161 Abs. 1 BAO“. Das Modell liest: die
Zweifel sind nicht ausgeräumt (`ergaenzungsErfolglos`). Als Lesart steht das nur am Feld; der Kopf (Zeile 31) und die Antwort
(Zeile 19) stellen es als Gesetzesinhalt dar. **Behebung:** Wortlaut zitieren und die Lesart an beiden Stellen nennen.

### 3.3 Die Antwort zur Veranlagung nennt nicht alle Voraussetzungen

Zeilen 18 und 19: „Nein, nur wenn …“ zählt für die Registereinsicht drei Bedingungen auf. Es fehlen § 4 Abs 1 Z 3 („zweckmäßig
und angemessen“) und Abs 3a (nur im Einzelfall). Für die Bankauskunft fehlen die Voraussetzungen des § 8 Abs 1, die nach Abs 3
sinngemäß gelten. **Behebung:** „Nur unter weiteren Voraussetzungen“ und diese nennen.

### 3.4 § 4 Abs 3a ist nicht bloß Organisation

`Kontenregister.lean`, Zeile 62: „Organisation ohne Rechtsfolge“. Satz 1 lässt Auskünfte „nur im Einzelfall“ zu; das ist eine
Voraussetzung der Auskunft und passt zur Frage nach der Suche über eine Region. **Behebung:** unter „Nicht modelliert“ als
Voraussetzung nennen.

## Klasse 4: Prosa

* `frage_aufbewahrung_2020`: Die Antwort auf „Wie lange …?“ beginnt mit „Ja,“. **Behebung:** „Mindestens bis zum Ende des
  Jahres 2030 …“ (§ 5 Abs 1 ordnet die Aufbewahrung an, nicht die Löschung).
* `Kontenregister.lean`, Zeile 64: § 7 Abs 2 steht unter „Nicht modelliert“ und verweist auf einen Befund, den es so nicht gibt.
  `strafbarNach7` und `hoechststrafe` bilden Abs 2 ab. **Behebung:** Punkt streichen.
* „Nicht modelliert“ in beiden Modulen nennt §§ 1 bis 3 und § 6 sowie § 4 Abs 1a nicht. **Behebung:** je eine Zeile.
* `aufbewahrungNoetig` und `suchbegriffZulaessig` haben keinen Stichtag, obwohl die früheren Fassungen nicht verglichen sind;
  § 4 Abs 2 fehlt unter „Geltungsbeginn“. **Behebung:** dort „nur für die geltende Fassung“ sagen.

## Zweite Durchsicht: nur die Lean-Aussagen

| # | Kl. | Stelle | Befund |
| --- | --- | --- | --- |
| S1 | 1 | `site/beitraege/befunde/APneu.md` | Ergänzungsauftrag auch der Registereinsicht zugeschrieben, „Bedenken“ fehlt. |
| S2 | 1 | `frage_veranlagung_bankauskunft` | „Jede Auskunft braucht die Bewilligung“ erfasst auch das Register. |
| S3 | 2 | `abs3SchrankeFrei`, `ergaenzungsErfolglos` | Lesart fest verdrahtet, kein Satz zum Unterschied. |
| S4 | 2 | `Konteneinschau`, Rechtsprechung J07, `vorlageReicht` | J07 stützt die Folgerung nicht; Name verspricht mehr als die Vollständigkeit. |
| S5 | 3 | `frage_strafe_bank` | Kernantwort (heute strafbar) nicht im Satz. |
| S6 | 4 | `gericht_ahndet_nie` | „nie“ trotz Stichtagshypothese; `.nein` liest sich als „straflos“. |
| S7 | 3 | `verwertung_nur_zu_unrecht` | „nur“ nicht bewiesen, `.anhaengig` ohne Beleg. |
| S8 | 3 | Beispiele | Nicht-Inhaber, offene Wertung, `.keinRekurs`, `.anhaengig` fehlen. |
| S9 | 3 | beide Module | Nur Entfaltungen, kein Rechtsprechungssatz. |
| S10 | 4 | Kopf, „Sätze“ | Als Satz geführt, was kein Theorem hat. |
| S11 | 4 | Modultabelle | Nennt Definitionen statt Sätze. |
| S12 | 3 | `hoechststrafe`, `aufbewahrungNoetig` | Ohne Stichtag, Kopf sagt „in beiden Fassungen“. |
| S13 | 4 | `frage_aufbewahrung_2020` | „Ja,“ auf eine Wie-lange-Frage. |

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| 1.1, S2 | Antwort trennt Register und Bank; Bewilligung nur für das Verlangen an die Bank; Voraussetzungen § 4 Abs 1 Z 3, 3a, § 8 Abs 1 genannt. |
| 1.2 | § 165 BAO gelesen; neue Wertung `nachrangigkeit`; nicht gewahrt oder offen ergibt höchstens `offen` (Sollvorschrift, Folge nicht geregelt), mit Beispiel. |
| 1.3 | `verwertungsverbot` mit `ueberschiessend`; `ueberschiessend_verboten` als Rechtsprechungssatz (L05); Befund und Satzname angepasst. |
| 2.1 | Teilbewilligung als möglich beschrieben, weiter nicht gerechnet. |
| 3.1 | Docstring und Kopf beschränkt auf § 8 Abs 1. |
| 3.2, S3 | Zwei Angaben (`ergaenzungsauftrag`, `zweifelVerblieben`); Zweifel ausgeräumt ergibt `offen`; Lesart im Kopf, Satz `ergaenzung_ohne_zweifel_offen`. |
| 3.3 | Siehe 1.1. |
| 3.4 | § 4 Abs 3a als nicht geprüfte Voraussetzung geführt. |
| 4 | „Ja,“ gestrichen; falsche Zeile zu § 7 Abs 2 gestrichen; „Nicht modelliert“ um §§ 1-3, 6, § 4 Abs 1a ergänzt; Stichtaglosigkeit unter Geltungsbeginn genannt (kein neues Datumsgatter, ältere Fassungen nicht gelesen). |
| S1 | Befundeintrag trennt Register und Bank. |
| S4 | Folgerung gestrichen; `vorlageReicht` heißt `vorlageVollstaendigAb`. |
| S5 | Satz um die Strafbarkeit 2026 ergänzt. |
| S6 | `gericht_ahndet_nicht_ab_2016`; `.nein` als Unzuständigkeit erklärt. |
| S7 | `verwertung_ja_gdw`, Beispiele aller Ausgänge. |
| S8 | Beispiele ergänzt. |
| S9 | `veranlagung_ja_braucht_alles`, `nichtInhaber_ohne_gehoer`, `ueberschiessend_verboten`; Entfaltungen im Docstring als solche bezeichnet. |
| S10, S11 | „Sätze“ nennt nur vorhandene Theoreme; Modultabellen nennen Sätze. |
| S12 | Docstrings sagen, dass kein Stichtag eingeht. |
| S13 | Gestrichen. |
