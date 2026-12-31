# Review: ADBG 2021 – Verfahren, Ausnahmegenehmigung, Pflichten

Geprüft: `ADBG/Verfahren.lean`, `ADBG/Ausnahmegenehmigung.lean`, `ADBG/Pflichten.lean`, `Fragen/AntiDopingVerfahren.lean` gegen den Gesetzestext (Stand 29. 12. 2026), ohne RIS-Zugriff. Zuerst Fragen und Signaturen selbst beantwortet, dann die Rümpfe verglichen; einzelne Ausgaben mit `#eval` bestätigt. Alle acht Fragen-Antworten stimmen mit meiner Lösung überein. Nicht geprüft: Rechtsprechung, Gate, frühere Fassungen.

## Klasse 1 (falsches Ergebnis)

1. `Verfahren.kostentragung`: § 23 Abs 8 Satz 2 fehlt („Auf Antrag des jeweils zuständigen Bundes-Sportfachverbandes sind diese Kosten … der betroffenen Person zum Ersatz aufzuerlegen.“). Antrag der Dopingkontrolleinrichtung, bestätigt, 4 000 €, Verband stellt den Antrag: Ausgabe `.fachverband 400000`, richtig wäre die betroffene Person. Vorschlag: Eingabe für den Verbandsantrag.
2. `Verfahren.verhandlungDarfUnterbleiben`: Der Verzicht nach § 20 Abs 4 Z 2 („auf eine mündliche Verhandlung verzichten“) ist keine Eingabe. Wer den Vorwurf schriftlich bekämpft, aber verzichtet (`⟨false, nein, true⟩`), bekommt `nein`. Vorschlag: Feld `verzichtet`; dann mindestens `offen`.
3. `Pflichten.einsatzNachSperre`, `einsatzNachSanktion`: `ja` („darf eingesetzt werden“) prüft nur Z 1 bzw. Z 2. § 24 Abs 4 Z 3 (fehlende Verpflichtung) und Abs 2 Z 12 („Personen, die eine Sicherungs- oder Disziplinarmaßnahme verbüßen, nicht als Betreuungspersonen“) bleiben außen. Sperre ab 1. 3. 2027, Tag 1. 2. 2027, Person vorläufig suspendiert: `ja`. Vorschlag: wie `entsendungNichtAusgeschlossen` nur `nein`/`offen`, oder die übrigen Voraussetzungen als Eingaben.

## Klasse 2 (irreführend oder zu weit)

4. `Pflichten.verschiebungMeldungRechtzeitig`: rückwärts gerechnet („spätestens einen Tag vor Beginn“), aber ohne die im Dateikopf angenommene Sonntagsregel. Beginn Mo 31. 5. 2027, Meldung So 30. 5.: `ja`; nach der eigenen Lesart `offen`.
5. `einsatzNachSanktion` mit `sanktionsende = none`: immer `nein`. Eine Sanktion ohne Dauer (Geldstrafe) sperrt nach Z 2 nur sechs Jahre; Eingabe 1. 3. 2027, `none`, Tag 2040: `nein`. Vorschlag: „ohne Dauer“ und „unbefristet“ trennen, mindestens im Doc-Kommentar.
6. `startNachSperreVorlauf` (§ 25 Abs 8): Die Verfügbarkeit für Kontrollen („bis sie oder er für Dopingkontrollen zur Verfügung steht“) ist keine Eingabe, `ja` sagt also zu viel. Zudem `meldung < ausscheiden` nicht abgefangen: Ausscheiden 1. 6. 2027, Sperre bis 31. 12. 2027, Meldung 2. 1. 2027, Wettkampf 1. 9. 2027 (in der Sperre): `ja`. In `rueckkehrNachLaufbahnende` sind Schriftform und beide Empfänger (§ 25 Abs 7) weder Eingabe noch Annahme.
7. `Verfahren.verbandsersatzRueckzuerstatten`: § 10 Abs 5 nennt neben Schiedskommission und CAS die Feststellung durch „ein Zivilgericht“; `angerufen` ist aber nur „Die Schiedskommission oder der CAS wurde angerufen“. Feststellung allein durch das Zivilgericht: `false ja` ergibt `nein`.
8. `Ausnahmegenehmigung.befristungZulaessig`: „auf die Dauer der notwendigen … Behandlung“, das Modell gibt für jede kürzere Befristung `true` (notwendig bis 30. 6., genehmigt bis 1. 1.). Vorschlag: nur `false` bei längerer, sonst offen, oder umbenennen.
9. `Verfahren.antragsberechtigt`: § 19 Abs 4 („§ 20 Abs. 2 bis 9 und § 23 finden keine Anwendung“) ist weder Eingabe noch unter „Nicht modelliert“. Nach einvernehmlicher Beilegung: `.entscheidungOeadr .betroffene` = `ja`.
10. Prüfblatt, § 9 „ohne Wirkung“ ist falsch: Abs 8 letzter Satz: Meldepflichten entstehen erst mit Information durch den Verband und Verpflichtungserklärung. `quartalsangabeNoetig .top 4` = `true` und `dreiVersaeumnisseVerstoss .top` = `ja` setzen das stillschweigend voraus (nicht als Annahme genannt).
11. Prüfblatt, § 6 „ohne Wirkung“: Abs 13 verlangt für zur Rechtsverfolgung und Dokumentation verarbeitete Daten „zehn Jahre aufzubewahren“. Das steht neben den zwölf Monaten des § 12 Abs 2 (`gesundheitsdatenHoechstensBis`) und gehört als Wortlautfrage in den Kopf. (§ 11 ebenfalls nachgelesen: passt.)

## Klasse 3 (klein)

12. „Vor 2021 offen“ laut Köpfen gilt nicht für `verschiebungMeldungRechtzeitig`, `mannschaftsMeldungRechtzeitig`, `kostenersatzRechtzeitig`, `vertreterEntsendungRechtzeitig` (Daten 2019 ergeben `ja`).
13. „Nicht modelliert“ in `Verfahren` nennt § 23 Abs 1 Satz 3 (aufschiebende Wirkung), Abs 5 Satz 1 und 4 (Vertretungskosten, Zurückziehung) und Abs 8 Satz 2 nicht; `tools/stellen.py` prüft erst nach den Stand-Einträgen.
14. `Kostenfall.vorschuss` und `streitwertstufe` sagen „die betroffene Person“; beim reinen Kostenbegehren zahlt der Verband vorab (§ 23 Abs 10 Z 1), und `kostentragung` gibt dafür `.nichtGeregelt`, obwohl Abs 5 bis 9 „sinngemäß“ gelten (besser `offen`).
15. § 23 Abs 10 Z 2 verweist für die Nichtgewährung auf „§ 12 Abs. 7“, geregelt ist sie in Abs 6: mutmaßlicher Textfehler, weder vermerkt noch als Seite unter `site/fehler/` angelegt (AGENTS 8a).
16. Frage `frage_ausnahme_kontrolle`: „Verstöße …, bei denen es um den Wirkstoff oder die Methode selbst geht“ schlösse auch den Handel (Z 9) ein, den § 1 Abs 3 nicht nennt. Besser die Ziffern 1 bis 3 und 6 benennen.
17. `antragszeit`: § 12 Abs 1 sagt „nicht dieser zuständig ist **oder** keine gültige Ausnahmegenehmigung … vorliegt“; das Modell liest „und“ (sinnvoll), nennt die Lesart aber nicht.
18. `sperreUeber24Monate`: Sperre 29. 2. 2028 bis 28. 2. 2030 gilt als „über 24 Monate“ (Klemmung); ob das übersteigt, ist offen.
19. Kopf `Verfahren`, „Spannungen“: „nicht einzurechnen“ steht in „…“, ist aber kein Gesetzeswortlaut (Hausstil ‚…‘).

Hinweis (kein Fund): Die Angaben zur Rechtsprechung in Köpfen und Prüfblatt sind anzugleichen.

## Erledigung

| Nr. | Änderung |
|---|---|
| 1 | `Kostenfall.verbandsantrag` eingefügt; mit Antrag trägt die betroffene Person die Kosten bis zum Höchstbetrag. `usk_ersatz_hoechstens` entsprechend gefasst. |
| 2 | `Verhandlungslage.verzichtet`; bekämpft, aber verzichtet: offen. |
| 3 | Umbenannt in `nachSperreNichtAusgeschlossen` und `nachSanktionNichtAusgeschlossen`; Doc-Kommentar: `ja` heißt nur, dass diese Ziffer nicht entgegensteht. |
| 4 | Rückwärts mit offenem Sonntag gerechnet, Beispiel ergänzt. |
| 5 | Ohne Ende der Sanktion: sechs Jahre nein, danach offen. |
| 6 | Verfügbarkeit, Schriftform und beide Empfänger als Eingaben; Meldung vor dem Ausscheiden offen; Wettkampf in der Sperre nein. |
| 7 | Zivilgericht im Doc-Kommentar aufgenommen. |
| 8 | `befristungZulaessig` dreiwertig: länger nein, gleich ja, kürzer offen. |
| 9 | § 19 im Kopf unter „Nicht modelliert“, mit Annahme für `antragsberechtigt`. |
| 10 | Annahme zum Entstehen der Meldepflichten im Kopf von `Pflichten`. |
| 11 | Wortlautfrage im Kopf von `Ausnahmegenehmigung`. |
| 12 | Die vier Funktionen geben vor 2021 offen. |
| 13 | § 23 Abs 1 Satz 3 und Abs 5 Satz 1 und 4 unter „Nicht modelliert“; Abs 8 Satz 2 modelliert. |
| 14 | Kostenbegehren des Verbandes: offen; Doc-Kommentar zum Vorschuss berichtigt. |
| 15 | Mutmaßlicher Verweisfehler im Kopf von `Verfahren` vermerkt; eine Seite unter `site/fehler/` braucht ein Issue und wurde nicht angelegt. |
| 16 | Die Frage nennt die vier Verstöße. |
| 17 | Lesart im Kopf erklärt. |
| 18 | Geklemmtes Ende nach 24 Monaten: nach den Schranken offen. |
| 19 | Anführungszeichen berichtigt. |

## Nach dem Review ergänzt (Rechtsprechung)

Die Suche lag beim Review noch nicht vor. Wegen EuGH C-474/24 (BVwG W108 2250401-1) ist `informationDarfUnterbleiben` außerhalb der Ausnahmen jetzt offen; die bisherige Funktion heißt `informationDarfUnterbleibenWortlaut`; neu `information_abwaegung_c47424` und ein Eintrag unter „Spannungen“. Diese Ergänzung wurde nicht unabhängig geprüft.
