# Review: Wiener Leichen- und Bestattungsgesetz (Totenbeschau, Obduktion, Bestattung, Urne, Fragen, Fall)

Gutachter: Claude (Gemini nicht verfügbar)

Geprüft: `AustrianLawLean/WrLBG/Totenbeschau.lean`, `AustrianLawLean/WrLBG/Obduktion.lean`, `AustrianLawLean/WrLBG/Bestattung.lean`,
`AustrianLawLean/WrLBG/Urne.lean`, `AustrianLawLean/Fragen/Bestattung.lean`, `AustrianLawLean/Faelle/Bestattung.lean`, die neue Zeile in
`site/befunde.md`. Gelesen: der Wortlaut im Zwischenspeicher (`.ris-cache/LWI40012817.txt` § 1, `LWI40005112` § 2, `LWI40016399` § 10,
`LWI40005123` § 13, `LWI40016400` § 18, `LWI40016401` § 19, `LWI40016403` § 25, `LWI40016404` § 25a, `LWI40005139` § 27, `LWI40012877` § 28,
`LWI40016406` § 30, `LWI40016408` § 36), der Entscheidungstext VwGH Ra 2021/11/0167 und `Grundlagen/Fristende.lean`. Wochentage und Feiertage
2025 bis 2028 sind nachgerechnet. Alle Kalenderangaben in Docstrings, Fragen und Fall stimmen: 14. 12. 2026 ist ein Montag, 18. 12. ein Freitag,
23. 12. ein Mittwoch, 26. 4. 2026 ein Sonntag, 1. 5. 2026 ein Freitag, 28. 2. 2027 ein Sonntag, 27. 3. 2027 ein Samstag. Die Funde stehen unten.

## Klasse 1: verdrehte Ungleichungen, falsche Rundung

Keine. Grenzen und Operatoren entsprechen dem Wortlaut: 500 g „mindestens“ gegen „weniger als“ (`einordnung`), „unter 120 mm“ als `< 120`,
„vier Wochen nicht überschreiten“ als `≤ 28`, „weniger als“ und „mehr als“ ein halbes Jahr als strenge Vergleiche, `stadtKosten` mit
`Nat`-Subtraktion, die bei Überdeckung auf 0 klemmt.

## Klasse 2: sachliche Widersprüche

**2.1 `Totenbeschau.lean`, `einordnung` (Z. 126–130), `lebenszeichen_ist_lebendgeboren` (Z. 138–141), Befund „Ein Lebenszeichen schlägt jedes
Gewicht“ (Z. 70–71).** § 1 Abs 3 sagt wörtlich: Eine Totgeburt liegt vor, wenn nach dem vollständigen Austritt „entweder keine Atmung eingesetzt hat
oder kein anderes Lebenszeichen erkennbar ist“. Logisch heißt das: keine Atmung *oder* kein anderes Zeichen, also nicht beides. Eine Leibesfrucht mit
3 000 g, mit Herzschlag und ohne Atmung ist nach dem Wortlaut eine Totgeburt. Das Modell führt Atmung und die anderen Zeichen in einem einzigen
`lebenszeichen : Bool` und ordnet sie als `.lebendgeboren` ein. Der Docstring beruft sich auf „§ 1 Abs 3 und 4“ für eine Aussage, der Abs 3
wörtlich widerspricht. Wahrscheinlich ist „weder … noch“ gemeint: Abs 4 spricht von „keines der unter Abs. 3 angeführten Lebenszeichen“, und
§ 8 PStG ist ähnlich gefasst. Dann bleibt es aber eine offene Lesart, die der Code still entscheidet. Sie steht nicht unter „Lesarten“, und kein Satz
zeigt den Unterschied. Das Feld kann den Fall „Herzschlag ohne Atmung“ nicht einmal ausdrücken. Vorschlag: zwei Felder (`atmung`,
`anderesLebenszeichen`), die Lesart im Kopf nennen, einen Satz zum Unterschied aufnehmen, dazu ein Eintrag unter „Wortlautfragen ohne eigenen
Rechtssatz“ oder unter `site/fehler/` (nach Prüfung der Fassungsgeschichte).

**2.2 `Urne.lean`, `verwendungZulaessig` (Z. 412–418), `verstreuen_nur_im_streubereich` (Z. 420–424).** § 30 Abs 5 Satz 1 erlaubt die Beisetzung
„mit oder ohne Behältnis, in eine Erdgrabstelle einer Bestattungsanlage oder einer Privatbegräbnisstätte“. Satz 2 beschränkt nur „ein sonstiges
Verstreuen … oder Verbringen von Leichenasche in die Erde“ auf vorgesehene Bereiche. Das Modell fasst unter `Verwendung.verstreuen` ausdrücklich
auch das „Verbringen in die Erde“ (Z. 400–401) und gibt für `.verstreuen` an einer Grabstelle oder Privatbegräbnisstätte `false`, also „das Gesetz
schließt sie aus“. Der Docstring des Satzes zählt „Grabstelle, Privatbegräbnisstätte“ ausdrücklich zu den verbotenen Orten. Asche ohne Behältnis in
die Erdgrabstelle einzubringen ist aber genau die Beisetzung „ohne Behältnis“ nach Satz 1. Das Wort „sonstiges“ in Satz 2 nimmt sie aus. Das Modell
behandelt dieselbe Handlung im vorgesehenen Bereich selbst als Beisetzung (Docstring Z. 410–411: „Die Beisetzung im vorgesehenen Bereich ist ein
Verbringen in die Erde nach Satz 2“), an der Grabstelle aber nicht. „Sonstiges“ ist nicht modelliert. Vorschlag: `verstreuen` nur für Verstreuen
außerhalb einer Beisetzung nach Satz 1, an Grabstelle und Privatbegräbnisstätte höchstens `none` oder offen, Docstring des Satzes berichtigen.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

**3.1 `Totenbeschau.lean`, `grundstellen` (Z. 254–259), Feld `totOderFehlgeburt`, `arzt_hebamme_pflichtig`.** § 2 Abs 6 verpflichtet „der beigezogene
Arzt oder die beigezogene Hebamme“. Das Modell setzt `Stelle.arztHebamme` bei jeder Tot- oder Fehlgeburt auf die Liste der Pflichtigen, auch wenn
niemand beigezogen war. Eine Voraussetzung der Stelle fehlt also, und die Ausgabe nennt einen Verpflichteten, den es im Einzelfall nicht geben muss.
Das Feld fehlt (etwa `arztOderHebammeBeigezogen`).

**3.2 `Totenbeschau.lean`, Lesart zu § 2 Abs 4 (Z. 51–52) gegen `grundstellen` und `beispiel_pflegeheim`.** Der Kopf sagt: „Ob die Angehörigen im
Krankenhaus entlastet sind, ist offen.“ Der Code entscheidet es trotzdem fest: Leiter *und* Familie sind verpflichtet
(`beispiel_pflegeheim = [.leiter, .gruppe .familie]`). AGENTS.md 3.2 erlaubt eine fest verdrahtete Lesart nur, wenn ein Satz den Unterschied zur
anderen Lesart an einem Beispiel zeigt. Ein solcher Satz fehlt, und der Ausgang hat keine Möglichkeit, „offen“ zu sagen. Für die Familie im
Anstaltsfall sollte der Ausgang offen sein, oder die Lesart wird eine Eingabe.

**3.3 `Fragen/Bestattung.lean`, `frage_anzeige_familie` (Z. 56–64), `Faelle/Bestattung.lean`, `anzeige` (Z. 59–61).** Die Lesart von „vorhanden“
lautet im Kopf von `Totenbeschau.lean`: „die Person ist da *und* kennt den Todesfall“. Gerichtsentscheidungen dazu sind nicht genannt. In der Frage ist
nur gesagt, dass die Tochter vom Todesfall weiß, nicht dass sie da ist. Im Fall leben die Kinder in Salzburg. Trotzdem lauten die Antworten
„Nein“ und „der Lebensgefährte als Mitbewohner ist nicht verpflichtet“, ohne Einschränkung. Ob Angehörige in einem anderen Bundesland im Sinn von
§ 2 Abs 3 „vorhanden“ sind, ist genau die offene Frage. Sie entscheidet die Antwort, und Frage wie Fall verkaufen sie als Ergebnis. Die Antworten
brauchen dort „im Modell, wenn die Tochter als vorhanden gilt“, und der Fall eine Annahme im Abschnitt „Nicht modelliert“, die über die Kenntnis
hinausgeht.

**3.4 `Obduktion.lean`, `zulaessig` (Z. 125–133), `muster_zulaessig`, Modultabelle.** § 13 Abs 1 nennt mit „nur zulässig, wenn“ eine notwendige
Bedingung. § 13 Abs 5 verweist auf „§ 12 Abs. 3 bis 5 und 8 gilt sinngemäß“, und der Kopf sagt selbst: „der Text des § 12 ist nicht gelesen“. Dazu
kommen Abs 3 Satz 3 (die Anzeige vor der Obduktion) und Abs 4. Trotzdem gibt `zulaessig` `.ja` aus. Die Annahme im Docstring ist ehrlich, aber
AGENTS.md 3.2 verlangt, dass eine Verweisnorm modelliert und nicht nur zitiert wird, und dass „zulässig“ nur heißt, was alle Voraussetzungen
geprüft hat. Vorschlag: § 12 lesen und modellieren, oder den Ausgang `ja` umbenennen (etwa `voraussetzungenAbs1bis3`) bzw. bei erfüllten Abs 1
bis 3 `offen` ausgeben.

**3.5 `Bestattung.lean`, `kalender`, `ersterWerktag`, `fristEnde`, `magistratMussVeranlassen` (Z. 199–224).** Die Frist des § 19 Abs 6 ist von Hand
gerechnet, als `ausstellung.toTag + 5` mit eigener Werktagssuche und eigenem `<`-Vergleich, nicht über die Bausteine von
`Grundlagen/Fristende.lean` (`verschiebeP`, `argKalender` mit `feiertagPraedikat`, `Ende.rechtzeitig`). Das verstößt gegen die Regel „Fristen nie
von Hand rechnen“. Die Folge ist ein echter Fehler: Das Jahr `j` in `kalender j` ist vom Datum entkoppelt und deckt nur `j` und `j + 1` ab.
Gegenbeispiel: `fristEnde (kalender 2026) false ⟨2028, 12, 20⟩` ergibt Montag, 25. 12. 2028 (Weihnachten), weil die Feiertage 2028 nicht in der
Liste stehen. Richtig wäre Mittwoch, 27. 12. 2028. Nichts verhindert diesen Aufruf. Vorschlag: Kalender aus dem Datum ableiten
(`argKalender`-Prädikat mit eigener Menge freier Tage: Samstag, Sonntag, ARG-Feiertage, ohne Karfreitag und 24. 12.) und `verschiebeP`
verwenden.

**3.6 `Bestattung.lean`, Lesart „Nächster Werktag“ (Z. 69–72).** Der Kopf behauptet: „Beide Lesarten unterscheiden sich nur, wenn das rechnerische
Fristende auf einen Feiertag trifft, der unmittelbar vor einem Samstag liegt (Freitag)“. Das ist eine Allaussage ohne Satz, und sie ist falsch.
Gegenbeispiel: Ausstellung Samstag, 20. 12. 2025. Das rechnerische Ende ist Donnerstag, 25. 12. 2025, der 26. 12. ist ein Freitag und ebenfalls
Feiertag. Mit `samstagWerktag = true` endet die Frist am Samstag, 27. 12., sonst am Montag, 29. 12. 2025. Dasselbe gilt für 2031. Das
rechnerische Ende ist dort kein Freitag. Richtig wäre etwa: „wenn der erste Tag nach dem rechnerischen Ende, der weder Sonntag noch Feiertag ist,
ein Samstag ist“. Ein Satz dazu wäre besser.

**3.7 `Bestattung.lean`, `enterdigungsweg` (Z. 397–400), `enterdigungsweg_genau_halbes_jahr`, Lesart „Halbes Jahr“ (Z. 81–84), Befund „Lücke beim
halben Jahr“ (Z. 104–105), `site/befunde.md` (neue Zeile, zweiter Satz).** Die behauptete „Lücke im Wortlaut“ hält aus zwei Gründen nicht:
(a) § 18 knüpft an den „Todeszeitpunkt“, also an einen Zeitpunkt, nicht an einen Kalendertag. Am Tag mit genau sechs Monaten Abstand liegt der
Zeitpunkt der Enterdigung vor oder nach dem Todeszeitpunkt von vor sechs Monaten. Die ganztägige Lücke entsteht erst, weil das Modell in Tagen
rechnet. AGENTS.md 3.2 verlangt Eingaben in der kleinsten Einheit, die der Text unterscheidet. (b) § 18 Abs 3 verlangt für Enterdigungen „in
bereits aufgelassenen Bestattungsanlagen“ die Anzeige ohne Zeitgrenze. `enterdigungsweg` kennt Abs 3 nicht, und der Satz „§ 18 regelt dafür
weder Bewilligung noch Anzeige“ ist für diese Anlagen falsch. Die Ausgabe `none` ist unschädlich. Der Befund auf der Webseite sagt aber mehr, als
der Text hergibt. Vorschlag: den Befund als Folge der Tagesauflösung kennzeichnen (oder streichen) und Abs 3 als Eingabe oder als
Einschränkung nennen.

**3.8 `Bestattung.lean`, `stadtKosten` (Z. 278), Befund „Die Stadt zahlt nur den Rest“ (Z. 100–101), Modultabelle „§ 30 Abs 2 und 3“.** § 30 Abs 3
Satz 2 sagt: „Die Kosten für die Einäscherung dieser Leichen und anschließende Bestattung der Leichenasche hat die Stadt Wien zu tragen“, also
ohne Abzug von Dritten und Verlassenschaft. `stadtKosten` hat keine Eingabe für diesen Fall und auch keine dafür, dass überhaupt eine Bestattung
nach § 19 Abs 6 vorliegt. Für eine Seuchenleiche liefert es den Rest nach Abzug, im Widerspruch zu § 30 Abs 3. Der Befund verallgemeinert
„zahlt nur den Rest“. § 30 Abs 3 (auch Satz 1, die Veranlassung durch den Magistrat) ist weder modelliert noch unter „Nicht modelliert“ genannt.
Trotzdem beansprucht ihn die Modultabelle.

**3.9 `Bestattung.lean`, `uebertragungMoeglich` (Z. 167–168), `uebertragung_beispiele`; `Fragen/Bestattung.lean`, `frage_lebensgefaehrtin`
(Z. 48–54).** § 27 Abs 3 nennt nur notwendige Bedingungen: „setzt voraus“ und „kann nur auf … erfolgen“. Nach AGENTS.md 3.2 (Bedingungswörter)
macht ihre Erfüllung das Ergebnis nicht schon zu „ja“. Weitere Voraussetzungen (Friedhofsordnung, Rechtsträger, Form) sind nicht geprüft. Trotzdem
heißt die Funktion „möglich“, und die Frage antwortet: „Ein Grabstellenrecht kann ihr die allein Berechtigte nach § 27 Abs 3 aber zu Lebzeiten
übertragen.“ Richtig wäre „§ 27 Abs 3 steht nicht entgegen“ (wie bei `urneAbgabeErlaubt`), und der Name sollte entsprechend lauten.

## Klasse 4: kleinere Unschärfen

**4.1 Abschnitte „Rechtsprechung“** in `Totenbeschau.lean` (Z. 64–65), `Bestattung.lean` (Z. 90) und `Urne.lean` (Z. 74–75): Dort steht „gibt es im
RIS keine Rechtsprechung“. Belegt ist nur „bei der Abfrage nach der Norm … nicht gefunden“, und so sollte es auch dastehen.

**4.2 Schlüsselsätze, die nur eine Definition entfalten:** `anzeigegruppe_erste` (Modultabelle `Totenbeschau.lean`), `lebzeiten_genuegt`
(Modultabelle `Obduktion.lean`), `seuche_feuerpflicht`, `verfuegung_geht_vor`, `lebensgefaehrte_unterschied` (Modultabelle `Bestattung.lean`)
sind Entfaltungen mit `simp`/`decide`. Ihre Docstrings sind nicht als ausgewiesen gekennzeichnet, und sie stehen als Schlüsselsätze in der
Modultabelle (AGENTS.md 3.2, „Namen … halten, was bewiesen ist“). Beim Befund zu `anzeigegruppe…` ist es ehrlich gesagt.

**4.3 `Totenbeschau.lean`, `arzt_hebamme_pflichtig` (Z. 270–277):** „auch wenn schon jemand anderer angezeigt hat“. Das Modell hat keine Eingabe für
eine erstattete Anzeige, der Zusatz ist also nicht bewiesen, sondern leer.

**4.4 `Totenbeschau.lean`, `Unterbringung.tage`, `unterbringung_grenze`:** Die Dauer zählt der Aufrufer von Hand, und die offene Zählweise (ob der Tag
der Unterbringung mitzählt) wandert in die Eingabe. „Scharf: 28 Tage zulässig, 29 nicht“ gilt nur für die eingegebene Zahl. Besser wäre eine
Rechnung aus Datum der Unterbringung und Stichtag mit beiden Zählweisen, dazwischen offen.

**4.5 `Totenbeschau.lean`, `strafe_hoechst_zwanzigtausend_euro`:** Der Satz ist eine Identität zu einer Konstanten (`2_000_000 = 20000 * 100`) und
kein Modell (AGENTS.md 3.2, keine Identitäten).

**4.6 `Totenbeschau.lean`, Befund Z. 69–70:** „Totgeburt, Fehlgeburt und lebendgeborenes Kind trennen sich an zwei scharfen Grenzen: 500 Gramm … und
120 mm“. Die 120 mm trennen nur die Fehlgeburt mit Beschau von der ohne. Lebendgeboren und tot trennt das Lebenszeichen.

**4.7 `Obduktion.lean`, `Lage`/`Angehoerige` (Z. 75–89), ebenso `Urne.lean` § 25a Abs 1 Z 2:** „Kinder“ ist eine Gruppe mit einem einzigen Wert.
Der Docstring sagt nicht, dass `zugestimmt` die Zustimmung *aller* Kinder (und bei § 25a ihre Schriftform) verlangt und dass ein verweigerndes Kind
`nichtZugestimmt` ergibt. Gerade „einvernehmlich“ hängt daran.

**4.8 `Bestattung.lean`, Lesart zu den drei Tagen des § 18 (Z. 64–66), `untersagungsfristEnde`:** Die Lesart nennt als Alternative zum
„Nicht-Verschieben“ nur § 33 Abs 2 AVG. Art 5 EuFrÜb (VwGH 95/18/0786: materiellrechtliche Fristen des Verwaltungsrechts) steht in
`Grundlagen/Fristende.lean`, und der Satz „steht in keiner gefundenen Entscheidung“ übergeht das. Das Ergebnis bleibt vorsichtig: `avg33` verschiebt
mindestens so weit wie `art5` (`ende_art5_le_avg33`), dessen Ende liegt also im offenen Bereich. Die Begründung sollte es trotzdem nennen.

**4.9 `Urne.lean`, `letzterWerktagBis` (Z. 251–255):** Für die Lesart „auf den Werktag davor“ zählt das Modell auch den 24. Dezember und den
Karfreitag zu den freien Tagen von § 33 Abs 2 AVG, obwohl beide Werktage sind. Gegenbeispiel: Beendigung am 26. 1. 2027. Das rechnerische Ende ist
Samstag, 26. 12. 2026, das frühe Ende wird Mittwoch, 23. 12. Eine Anzeige am Donnerstag, 24. 12. ist dann `offen`, obwohl sie nach allen drei Lesarten
rechtzeitig ist: Das Ende bleibt am 26., rückt auf den 24. (Werktag) oder auf den 28. Hier schlägt das Feststehende das Offene nicht.

**4.10 `Fragen/Bestattung.lean`, `frage_bestattung_frist` (Z. 17–21):** „Kann ich mit der Bestattung … warten“. § 19 Abs 6 knüpft an das
*Veranlassen*, nicht an die Bestattung selbst. Die Frage sollte den Fachbegriff verwenden. Auch „die allein Berechtigte“ in `frage_lebensgefaehrtin`
ist ohne Bezug.

**4.11 `Urne.lean`, `Privatbegraebnis.eigentuemer : Verhaeltnis` (Z. 314):** § 25 Abs 1 Z 1 spricht von „Grundeigentümer“ im Plural. Bei mehreren
Eigentümern sagt das Modell nicht, ob alle nahe Angehörige sein müssen. Das Feld lässt nur einen zu.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 9, Klasse 4: 11

## Stand nach der Endprüfung (offen)

Die Funde 2.1, 2.2, 3.5 und 3.6 sind gegen Code und Zwischenspeicher nachgeprüft und berechtigt (§ 1 Abs 3 „entweder keine Atmung
eingesetzt hat oder kein anderes Lebenszeichen erkennbar ist“; § 30 Abs 5 Satz 1 „mit oder ohne Behältnis“; `kalender j` hängt nicht am
Datum; Gegenbeispiel 20. 12. 2025). Teilweise erledigt: 3.5 (die Werktagssuche läuft jetzt über `Grundlagen.Fristende.verschiebeP`, der
Kalender ist noch vom Datum entkoppelt). Alle übrigen Funde sind offen und vor einem Pull Request zu beheben oder hier zu beantworten.
