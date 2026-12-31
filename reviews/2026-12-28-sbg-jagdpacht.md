# Review Salzburger Jagdgesetz 1993: Jagdgebiete, Verpachtung, Pächter, Pachtende (§§ 15 bis 18, 20, 21, 25 bis 40)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Zweiter Leser: zuerst Normtext, Fragen und Signaturen (eigene Antworten und Grenztage), dann der Code. Nichts gebaut; die
Gegenbeispiele sind von Hand aus den Definitionen gerechnet. `tools/zitate.py` über die vier Module: ohne Beanstandung.
Die Antworten auf die neun Fragen und die Grenztage stimmen mit dem Modell überein (Einschränkungen: Befunde 3, 17 und 18).

Nachgelesen, außer den zitierten Bestimmungen: §§ 19, 22, 24, 161, 162 bis 164, § 26 Stand 1. 1. 2020, § 37 Stand 1. 1. 2018,
§ 34 bis 31. 12. 2024, § 15 Stand 1. 1. 2010. Rechtssätze zu § 18 (1 Treffer, wie angegeben) und § 17 (L06.1, L12 bestätigt).

Pfade: `G` = AustrianLawLean/SbgJagdG/Jagdgebiet.lean, `V` = …/Verpachtung.lean, `P` = …/Paechter.lean,
`E` = …/Pachtende.lean, `F` = AustrianLawLean/Fragen/JagdpachtSalzburg.lean.

## Klasse 1 (falsches Ergebnis)

1. **`P` `einschlussPachtfaehig`: Ausschlüsse fallen weg.**
   § 25 Abs 2 und 3 schließen „von der Pacht des Jagdrechtes“ aus, auch beim Jagdeinschluss. Die Funktion nimmt `Ausschluss`
   nicht entgegen: Wer in der letzten Periode vertragsbrüchig war, erhält mit Jagdleiter `some true`. Ebenso ein
   Zehnjähriger mit Verweigerungsgrund; ob der letzte Satz des Abs 1 auch Alter, Entscheidungsfähigkeit und § 44 erlässt,
   ist eine nicht benannte Lesart. Auch die Ausübung des Vorpachtrechts ist keine Eingabe.
   Vorschlag: `Ausschluss` und `vorpachtrecht` als Eingaben, Ergebnis `Option Wertung`; bei Alter und § 44 `offen`.

2. **`V` `vereinbarungWirksam`: aus „mündlich unwirksam“ wird „schriftlich wirksam“.**
   § 31 Abs 1: „Mündliche Vereinbarungen sind unwirksam.“ Über schriftliche sagt der Satz nichts; § 28 Abs 4 lit b und § 35
   Abs 1 machen auch schriftliche unwirksam. `schriftlich = true` gibt `some true`.
   Vorschlag: `some .nein` bei mündlich, sonst `some .offen`, oder eine Funktion, die nur den Formmangel nennt.

3. **`E` `erbenTretenEin`, `pachtBleibtVorlaeufig`: Voraussetzungen fehlen.**
   § 36 Abs 2 beginnt mit „Wurde eine Erklärung nach Abs. 1 abgegeben“. Ohne sie ist die Pacht nach drei Monaten erloschen,
   `erbenTretenEin .ja …` sagt trotzdem `ja`. Außerdem verlangen Abs 1 und 2 eine **schriftliche** Erklärung; eine mündliche
   geht durch (auch `F` `frage_tod` spricht nur von „erklärt“).
   Vorschlag: Eingaben `erklaerungAbs1` und `schriftlich`, je ein Gegenbeispiel.

4. **`E` `nachEnde`: teilweise Verpachtung verdrängt die Versteigerung ganz.**
   § 38 Abs 1: zu versteigern, „soweit keine teilweise Verpachtung gemäß § 24 Abs. 2 erfolgt“. § 24 Abs 2 betrifft nur
   Abrundungs- und Austauschflächen; der Rest bleibt zu versteigern oder frei zu vergeben. `nachEnde true …` gibt nur
   `.teilweise`.
   Vorschlag: `teilweise` aus dem Ergebnis des Rests herausnehmen (Ergebnis für die übrige Fläche) oder ein eigener Ausgang
   „teilweise, Rest wie sonst“.

5. **`G` `Bewerber`, `V` `Widerspruch`: ganze Hektar kehren Ergebnisse um.**
   § 17 Abs 3a Z 1 entscheidet nach dem größten Anteil, § 30 Abs 2 nach der Hälfte der Fläche.
   (a) Anteile 40,9 ha (Grenze 250 m) und 40,2 ha (700 m), beide abgerundet 40: `vorpachtberechtigt` nennt den zweiten, nach
   dem Text steht das Recht dem ersten zu. (b) Fläche 100,6 ha, Widerspruch 50 ha, abgerundet 100 und 50: `zustimmungErteilt`
   ist `false`, obwohl weniger als die Hälfte widerspricht. Auch ein Drittel aus abgerundeter Gesamtfläche kann falsch
   erfüllt sein.
   Vorschlag: Flächen in Quadratmetern.

## Klasse 2 (fehlende Bedingung, Lesart als Tatsache, irreführend)

6. **`V` `ergaenzungNoetig`: „infolge ihrer Verwendung“ fehlt.**
   § 32 Abs 4: „Sinkt die Kaution infolge ihrer Verwendung unter den Betrag des jährlichen Pachtzinses“. Steigt nur der
   Pachtzins (Flächenvergrößerung, § 31 Abs 1), sagt das Modell trotzdem „ergänzen“. Der Docstring nennt die Bedingung, die
   Funktion nicht. Vorschlag: Eingabe `verwendet`.

7. **`E` `eigenjagdZuVersteigern`: offene Lesart hart als `nein`.**
   § 40 Abs 1 Satz 3 „in weiterer Folge“ folgt auf Satz 1 (Jagdleiter von Gesetzes wegen) **und** Satz 2 (Auftrag). Ohne
   Auftrag gibt das Modell `nein`. Die Lesart steht im Docstring, die Gegenlesart ist vertretbar.
   Vorschlag: `offen`, wenn der Jagdleiter ohne Auftrag bestellt ist.

8. **`G` `laufendePeriodeOffen`: Rechtssatz zur alten Fassung als harte Antwort.**
   VwGH 2012/03/0132 erging zu § 15 Abs 4 bis 6 alt (einvernehmliche Antragstellung). Der geltende § 18 Abs 2 verweist
   sinngemäß auf § 15 Abs 6 neu, wonach die laufende Periode die Zustimmung aller braucht. Das Modell sagt ohne Zustimmung
   `some true`. Der Kopf nennt die Fassung, führt aber weder den Wortlaut getrennt noch `## Spannungen`.
   Vorschlag: bei Abrundung ohne Zustimmung `offen` oder Wortlaut und Rechtssatz als zwei Funktionen, dazu der
   Spannungen-Eintrag (AGENTS.md, „Rechtssätze auf Fassung … prüfen“).

9. **`P` `ausscheiden`: Zustimmung nach Satz 1 fehlt, § 25 Abs 2 als `Bool`.**
   § 26 Abs 6 Satz 1: „Das Ausscheiden … bedarf der Zustimmung des Verpächters und ist der Jagdbehörde anzuzeigen.“ Weder
   Eingabe noch unter „Nicht modelliert“; `.bleibt` unterstellt ein wirksames Ausscheiden. `geeignet` ist dieselbe Prognose,
   die `pachtfaehig` als `Wertung` führt.
   Vorschlag: Annahme im Kopf und in `frage_gesellschaft` nennen (oder Eingabe), `geeignet : Wertung`.

10. **`P` `ueberlassungZulaessig`, `G` `abrundungZulaessig`: „zulässig“ sagt mehr als geprüft.**
    § 35 Abs 1 Satz 3 nimmt Jagdeinschluss und Abrundungsflächen nur vom Verbot aus; `.ganz true` gibt `true`. § 18 Abs 3 ist
    nur eine Schranke neben Zweckmäßigkeit und Einvernehmen. Zudem verbietet Abs 3 nur das **Herabsetzen** unter 115 ha: Ein
    Gebiet, das schon vorher kleiner war und nicht verkleinert wird, macht die Abrundung im Modell unzulässig.
    Vorschlag: umbenennen (`…NichtVerboten`, `mindestmassGewahrt`) oder `offen`; Größen vorher und nachher.

## Klasse 3 (Prosa stimmt nicht)

11. **`E` Befunde: „Die Zahlungsgründe (lit b bis e)“.** lit b ist der fehlende Jagdleiter, lit c die fehlende Jagdkarte;
    Zahlungen betreffen nur d und e. Vorschlag: „Die Gründe lit b bis e“. Ebenso „haftet der Pächter für die Betriebsgründe“:
    Es geht um die Auflösung, nicht um Haftung.

12. **`E` Kopf nennt `aufloesungVonAmts`.** Die Deklaration gibt es nicht; die Namensauflösung beim Bau der Webseite wird
    scheitern. Vorschlag: streichen.

13. **`P` Kopf, „Geltungsbeginn“.** „ab dem Beginn der zitierten Fassung … davor `none`“: § 26 ist ab 4. 5. 2024 zitiert,
    `ausscheiden` rechnet ab 16. 10. 2019 (in der Sache richtig, die frühere Fassung wurde nachgelesen). Der Docstring von
    `vonDerGemeinde` („ein Mitglied, das die Gemeinde entsendet …“) ist verstümmelt, ebenso der letzte Punkt unter „Nicht
    modelliert“ (§ 37).

14. **`E` Befund „Befugnis, kein Automatismus“.** Satz 2 sagt „Die Auflösung hat über Antrag … zu erfolgen“. Das lässt sich
    als Pflicht lesen; das Modell entscheidet für „kann“, ohne die Gegenlesart zu nennen. Vorschlag: beide Sätze zitieren.

15. **Nicht modelliert, aber nirgends genannt.** § 24 Abs 2 letzter Satz hat eine eigene Rechtsfolge (Zupachtverträge enden
    mit dem vorzeitigen Ende der Pacht im angrenzenden Gebiet); der Titel von `V` nennt § 24. § 22 Abs 1 Satz 2 (Urkunden
    brauchen zwei Unterschriften, betrifft den Pachtvertrag) und Abs 2 lit a; § 20 Abs 3; § 21 Abs 2 und Abs 3 Satz 4
    (neue Sitzung binnen eines Monats); § 30 Abs 3 Satz 4 bis 6 (Feststellung binnen vier Wochen, Rücknahme).

## Klasse 4 (Unschärfen)

16. **`E` `jagdleiterNoetig`:** § 40 Abs 1 Satz 2 (Auftrag der Behörde) fehlt; mit Karte und Auftrag sagt das Modell `false`.
17. **`F` `frage_kaution`:** „Die Kaution ist am … mit dem Pachtvertrag fällig geworden“. Am 2. März wird der Vertrag
    geschlossen, fällig ist die Kaution erst vier Wochen später. Vorschlag: „Der Pachtvertrag wurde am … geschlossen.“
18. **`F` `frage_gesellschaft`:** setzt voraus, dass der Verpächter dem Ausscheiden selbst zugestimmt hat (Befund 9).
19. **`P` `beschlussfaehig`, `angenommen`:** „vom Vorsitzenden“ eingeladen ist keine Eingabe; die Lesart „Enthaltungen zählen
    nicht“ ist fest verdrahtet, ohne Beispiel für den Unterschied.
20. **`V` `ergaenzungRechtzeitig`, `nachzahlungRechtzeitig`:** die schriftliche Aufforderung (§ 32 Abs 4, § 33 Abs 2) wird
    vorausgesetzt, ohne als Annahme im Docstring zu stehen (bei § 33 Abs 2 genannt, aber nicht als Eingabe).

## Prüfblatt

§ 19: „keine Wirkung“ vertretbar (Abs 2 schließt nur ein Ausübungsrecht der einzelnen Eigentümer aus). § 22: die
Einordnung „ohne Zahl oder Frist“ trägt Abs 1 Satz 2 nicht. § 24: „Grundsatz“ trägt Abs 2 letzter Satz nicht (Befund 15).

## Vor dem Commit

Die vier Module und die Fragendatei stehen noch nicht in `AustrianLawLean.lean`, `site/module.md` und `stand/`
(Einpflegen nach AGENTS.md Abschnitt 4 offen).

## Erledigung

| Befund | Was getan wurde |
|---|---|
| 1 | `einschlussPachtfaehig` nimmt die Ausschlüsse und das Vorpachtrecht als Eingaben; Alter, Entscheidungsfähigkeit und § 44 beim Vorpachtberechtigten mit Jagdleiter: `offen` |
| 2 | `vereinbarungWirksam`: mündlich `nein`, schriftlich `offen` |
| 3 | `pachtBleibtVorlaeufig` und `erbenTretenEin` verlangen Schriftform, `erbenTretenEin` die Erklärung nach Abs 1; Gegenbeispiele ergänzt, Frage angepasst |
| 4 | `nachEnde` gilt für die nicht teilweise verpachtete Fläche, der Ausgang `teilweise` ist entfallen |
| 5 | Anteile und Flächen für § 17 Abs 3 und 3a und § 30 Abs 2 in Quadratmetern; die Schwellen 115 ha und 300 ha bleiben in abgerundeten Hektar (Abrunden ändert dort nichts) |
| 6 | `ergaenzungNoetig` hat die Eingabe Verwendung; ohne sie `offen` |
| 7 | `eigenjagdZuVersteigern` ohne Auftrag `offen` |
| 8 | `laufendePeriodeOffen` gibt bei Abrundung ohne Zustimmung `offen`; Abschnitt „Spannungen“ in `Jagdgebiet.lean` |
| 9 | `ausscheiden`: Zustimmung zum Ausscheiden als Annahme im Docstring und in der Frage, Prognose als `Wertung` |
| 10 | umbenannt in `ueberlassungNichtVerboten` und `mindestmassGewahrt`; dieses vergleicht Größe vorher und nachher |
| 11, 12, 13 | Prosa berichtigt, nicht vorhandener Name gestrichen, Geltungsbeginn von `ausscheiden` genannt |
| 14 | Befund nennt beide Sätze und die Lesart |
| 15 | unter „Nicht modelliert“ genannt |
| 16 | `jagdleiterNoetig` mit Auftrag der Jagdbehörde |
| 17, 18 | Fragetexte berichtigt |
| 19 | „vom Vorsitzenden“ ist eine Eingabe; Beispiel zur Lesart ohne Enthaltungen |
| 20 | Annahme in den Docstrings |

Zum Hinweis „Vor dem Commit“: Das Einpflegen folgt im Integrationsschritt.

Nachtrag nach dem Prüflauf (nach der Durchsicht geändert, nur durch Beispiele geprüft): Die zurückgerechneten Fristen in
`vorpachtantragRechtzeitig`, `pachtbedingungenRechtzeitig` und `beschlussRechtzeitig` rücken nicht mehr nach hinten
(Fristfunktion für Anbringen an eine Behörde), `ausgeschiedenHaftungsfrei` rechnet von der Auflösung zurück, und
`beschlussfaehig`, `anschlagAusreichend` und `bisZivil` zählen Tage ohne eigene Rechnung mit Tageszahlen bzw. geben für
Daten vor 2000 `offen`.
