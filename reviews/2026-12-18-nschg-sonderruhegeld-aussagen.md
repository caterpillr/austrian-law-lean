Gemini nicht verfügbar (Kontingent erschöpft); Prüfung durch einen unabhängigen Claude-Subagenten.

# Review der Lean-Aussagen: Nachtschwerarbeitsgesetz (Nachtarbeit, Nachtschwerarbeitsmonat, Beitrag, Sonderruhegeld)

Geprüft: `AustrianLawLean/NSchG/Begriffe.lean`, `Monat.lean`, `Sonderruhegeld.lean`, `AustrianLawLean/Fragen/Nachtschwerarbeit.lean`,
`AustrianLawLean/Faelle/Nachtschwerarbeit.lean`, gegen den Gesetzestext in `texte.txt` (Fassung vom 13. 12. 2026). Nur gelesen; kein
`lake`, kein RIS-Abruf. Rechenwerte (Grenzen, Minuten, Cent und Hundertstelcent, Tage der Monatsregel) habe ich von Hand nachgerechnet;
sie stimmen. Keine Voreinstellung `Bool := true/false`, keine Projektion `== .ja`, keine `Option … := none` in den Strukturen
(`Belastungen` hat nur `Wertung := .offen`, `Tage` und `Lage` haben ausschließlich Pflichtfelder).

## Klasse 1: Fehler im Modell

Keine.

## Klasse 2: Prosa sagt anderes als der Satz oder der Code

**2.1 `Begriffe.lean`, Docstring von `laermZ4` (Zeile 236 bis 238).** Der Docstring sagt: „Lärm über 85 dB (A) …; ‚überschritten wird‘ gilt
im Modell auch für den Wert von 85 dB (A)“. Der Code ist `85 < dB`, und `laerm_grenze` beweist `laermZ4 85 = false`. Der zweite Halbsatz
behauptet das Gegenteil (85 dB zählt). Gemeint ist offenbar „gilt im Modell nur für Werte über 85 dB (A)“. Der Modulkopf (Nicht modelliert,
Z 4) sagt „mehr als 85 dB (A)“, ist also richtig; der Widerspruch steht nur im Docstring.

**2.2 `Begriffe.lean`, `nachtschwerarbeit_ohne_nachtarbeit_nein` (Zeile 306 bis 308).** Der Beweis ist `rfl`: Der Satz entfaltet die
Definition `Wertung.und nein _ = nein`. Er steht trotzdem als Schlüsselsatz in der Modultabelle (Zeile 123) und als eigener Befund
„Feststehend schlägt offen“ im Kopf, ohne im Docstring als „ausgewiesen: folgt aus der Definition“ gekennzeichnet zu sein (anders als
`beitrag_linear` oder `meldefrist_nicht_bestimmbar`). Nach AGENTS 3.2 („Namen, Überschriften und Befunde halten, was bewiesen ist“) gehört er
gekennzeichnet und nicht in die Modultabelle. Das Gleiche gilt für `kuehlraum_eng_impliziert_weit` (Modultabelle): ein `decide` über acht
Belegungen zweier Definitionen; hier ist das aber der eigentliche Inhalt des Befunds (Beziehung der Lesarten), also vertretbar.

**2.3 `Monat.lean`, `beitragMonat_ohne_nsm` (Zeile 199 bis 200).** `rfl` auf der Definition (`if false`), im Befund „fällt nur im
Nachtschwerarbeitsmonat an“ (Zeile 72 bis 75) als Beleg genannt, im Docstring nicht als ausgewiesen gekennzeichnet. `beitrag_linear` ist
dagegen im Docstring ausgewiesen, steht aber gleichwertig im selben Befund als Beleg, ohne dass der Befund das sagt.

**2.4 `Monat.lean`, `ersatz_hoechstens_110` (Zeile 248 bis 252) in Modultabelle (Zeile 108) und Befund.** Der Beweis ist
`Nat.min_le_left/right` auf der Definition `min …`; es ist die Definition des Deckels selbst, nicht als ausgewiesen gekennzeichnet, aber als
Schlüsselsatz verkauft. Der Satz beweist außerdem nicht, dass der Ersatz „die Aufwendungen“ ist, wenn der Deckel nicht greift
(nur die `ersatz_beispiele`, zwei Zahlen).

**2.5 `Monat.lean`, `meldefrist` und `meldefrist_nicht_bestimmbar` (Zeile 259 bis 275), `Fragen`, `frage_meldefrist`, `site/befunde.md` Zeile 459.**
`meldefrist` ist eine Konstante mit ungelesenem Parameter (`_monat`), der Typ `Meldefrist` hat genau einen Konstruktor. Nach AGENTS 3.2
(„Ein Parameter, den die Funktion nicht liest, eine Konstante und eine Identität sind kein Modell“) trägt das keine Aussage: Der Satz
beweist nur, was in die Definition geschrieben wurde. Er steht dennoch als Schlüsselsatz in der Modultabelle (Zeile 108), als Beleg des
Befunds auf `site/befunde.md` („die dort nicht (mehr) steht (`meldefrist_nicht_bestimmbar`)“) und als Beweis einer Frage
(`frage_meldefrist`, Antwort „Offen“). Die Aussage, dass § 33 Abs. 1 ASVG die Frist von drei Tagen nicht enthält, ist eine Lektüre des
RIS, kein Lean-Satz. Vorschlag: Befund und Frage ohne den Verweis auf den Satz formulieren (oder den Satz aus Modultabelle und Befund nehmen)
und die Frage im Docstring als „Antwort aus der Lektüre, nicht aus dem Satz“ bezeichnen.

**2.6 `Monat.lean`, Befund zu `nsm_sechs_monate_braucht_durchrechnung` (Zeile 64 bis 65).** „greift eine von ihnen, ist der Monat auch ohne
Durchrechnung einer, siehe `nsm_monoton`“. `nsm_monoton` ist monoton in den Tagen bei fester Durchrechnung `d`; es sagt nichts darüber, dass
die Zwölf- oder Achtzehn-Tage-Regel ohne Durchrechnung genügt. Der Verweis stützt die Aussage nicht (sie folgt aus der Definition).

**2.7 `Sonderruhegeld.lean`, Befund „Kein Anspruch ohne Mangelmeldung“ (Zeile 55 bis 56).** `anspruch_gdw_keine_maengel` ist eine echte
Äquivalenz (Name passt), aber ein Entfalten der beiden Definitionen, im Docstring nicht als ausgewiesen gekennzeichnet; `anspruch_iff`
dagegen ist ausgewiesen. Außerdem sagt der Befund „jeder fehlende Punkt (…) kommt einzeln heraus“ allquantifiziert; `maengel_einzeln` und
`maengel_alle_drei` sind drei Zahlenbeispiele. Der Titel „Kein Anspruch ohne Mangelmeldung“ liest sich wie die Richtung
„Anspruch → Mangelmeldung leer“; bewiesen ist die Äquivalenz.

**2.8 `Sonderruhegeld.lean`, Befund „Vorfrage verboten“ (Zeile 57 bis 59), `leistungssache_ohne_feststellung`.** Im Docstring ausgewiesen als
„folgt aus der Definition“, im Befund ohne diesen Hinweis. Der Befund liest sich wie ein bewiesenes Verbot; bewiesen ist nur, dass die
selbstgeschriebene `if`-Definition ihre zwei Zweige hat.

**2.9 `Begriffe.lean`, `feuerwehr_ohne_abs1_bereitschaft` (Zeile 359 bis 363) und Befund (Zeile 73 bis 75).** Der Befund sagt
„Arbeitsbereitschaft schadet bei der Feuerwehr nicht“, der Docstring „ändert bei der Feuerwehr nichts“. Das ist eine Allaussage, der Satz
ist ein einzelnes Zahlenbeispiel (eine Schicht), und `feuerwehrNachtschwerarbeit` hat gar keinen Parameter für die Arbeitsbereitschaft:
Die Unabhängigkeit gilt per Konstruktion (nicht gelesener Umstand), nicht per Satz. Nach AGENTS „unerheblich → ein Satz beweist `f … true = f … false`“
ist das entweder durch einen Parameter und einen Satz `f … b = f … b'` zu zeigen oder als „im Modell, zum Beispiel“ zu formulieren.
Der Name „Satz“ im Docstring ist ebenfalls zu stark für ein Beispiel.

**2.10 `Fragen/Nachtschwerarbeit.lean`, `frage_kuehlraum_grenze`.** Die Antwort beginnt mit „Nein“, hängt aber „jedenfalls nicht nach der
Temperatur“ an und lässt Wechsel und alle anderen Belastungen offen. Bewiesen ist nur, dass beide Lesarten von Z 3 bei überwiegendem
Aufenthalt, –21 Grad und ohne Wechsel `false` ergeben. Die Frage („Ist das Nachtschwerarbeit?“) wird mit dem Satz nicht beantwortet
(das Ergebnis der Gesamtfrage wäre `offen`, nicht `nein`). Die einleitende Antwort „Nein“ sollte „Z 3 ist nicht erfüllt“ heißen.

**2.11 `Fragen/Nachtschwerarbeit.lean`, `frage_nachtschwerarbeitsbeitrag` und `Faelle/Nachtschwerarbeit.lean`, `fall_beitrag`.** Die Antwort „80 Euro“
steht als Kopfantwort, obwohl `Monat.lean` selbst sagt, dass eine Verordnung nach Art. XI Abs. 5 den Satz in den freien Jahren geändert
haben kann und das nicht gesucht wurde. Der Hinweis steht in beiden, aber nach der Zahl. Der Verdacht (nicht geprüft, ohne Netz): Der Satz
von 2 vH ist der Grundwert von 1981; die Sperrjahre in Art. XIII Abs. 12 (1997 bis 2011, 2017, 2020 bis 2025) sind nur sinnvoll, wenn der
Satz dazwischen durch Verordnung geändert wurde. Die Antwort sollte mit der Annahme beginnen („nach dem Wortlaut des Gesetzes 2 vH; der
heute geltende Satz ist nicht ermittelt“) und der Befundtitel „Der Beitrag von 2 vH ist exakt gerechnet“ (Monat, Zeile 72) „Der Beitrag
nach dem gesetzlichen Satz von 2 vH“ heißen. Die Frage sollte vor einer Veröffentlichung gegen die Verordnung geprüft werden.

## Klasse 3: Fehlende Beweise oder Beispiele

**3.1 `Begriffe.lean`, Z 3 im Fall (`Faelle`, `fall_nachtschwerarbeit`, Prosa Zeile 26: „in der engen wie in der weiten Lesart“).** Der Fall
rechnet nur `kuehlraumEng`. Die weite Lesart wird nicht ausgewertet; `kuehlraum_eng_impliziert_weit` würde den Schluss tragen, wird
aber nicht aufgerufen. Ein zweites Beispiel mit `kuehlraumWeit` oder ein Satz fehlt.

**3.2 `Faelle/Nachtschwerarbeit.lean`, `fall_beitrag`.** Rechnet `beitragMonat true …` mit festem `true`; der Zusammenhang „April ist ein
Nachtschwerarbeitsmonat“ aus `fall_monate` wird nicht in die Rechnung übernommen (kein `nachtschwerarbeitsmonat … ⟨5, 8, 4, 9, 0, 0⟩` als Argument).
Die Verkettung der drei Gesetzesstufen, die der Fall vorführen will, steht nur in der Prosa.

**3.3 `Begriffe.lean`, `nachtschwerarbeit_monoton` (Zeile 322 bis 327).** Die Hypothesen sind erfüllbar, aber kein Beispiel zeigt eine echte
Verfeinerung (`offen` zu `ja` bei `n` und bei `irgendeine`). Der Satz folgt unmittelbar aus `Wertung.und_mono`; er ist im Docstring nicht
als Wiederholung der Bibliothek gekennzeichnet. Die Verfeinerungsbeziehung `hb` steht auf `irgendeine`, nicht auf den Feldern von `Belastungen`;
ein Satz „Entscheidet man ein Feld, verfeinert sich `irgendeine`“ fehlt. Er ist die eigentliche Schnittstelle für Aufrufer (AGENTS: Schnittstelle für
Offen-Ausgänge). Eine Instanz `Verfeinerbar` und ein Satz `… : Monoton …` aus `Grundlagen.WertungSchnittstelle` sind für `nachtarbeit` und
`nachtschwerarbeit` nicht vorhanden (das Modul importiert `WertungSchnittstelle`, verwendet es aber nicht).

**3.4 `Sonderruhegeld.lean`, `Lage`.** Die Eingaben lassen Lagen zu, die es nicht geben kann: `beitragsmonate360 > 360`, `beitragsmonateGesamt <
beitragsmonate360`. Kein Satz und keine Hypothese schließt sie aus; `anspruch` rechnet mit ihnen weiter (Beispiel: 360 in 360, 0 insgesamt: Wartezeit
erfüllt über Weg 1, obwohl insgesamt weniger als in den 360). Ebenso `Monat.lean`, `ersatzHundertstelCent` (`gesamtCent < sonderruhegeldCent`
ist unmöglich, weil der Sonderruhegeldaufwand Teil der Aufwendungen ist) und `nachtschwerarbeitsmonat true false true ⟨0, …⟩` (Randausfall
ohne einen einzigen Nachtschwerarbeitstag). Als Hypothese oder als Bemerkung im Docstring festhalten.

**3.5 `Begriffe.lean`, Z 3.** Das Gesetz lässt „solchen“ offen (zwei Lesarten, im Kopf als Spannung geführt). Das Modell liefert beide
Funktionen, aber keine Verbindung zur `Wertung`: Es fehlt die Funktion, die bei Zusammenfallen `ja`/`nein` ausgibt und dazwischen `.offen`
(`ja`, wenn die enge Lesart gilt; `nein`, wenn die weite nicht gilt; sonst `offen`). So muss der Aufrufer die Lesart wählen (AGENTS:
„Offene Lesarten nicht im Code entscheiden“). Die Docstring-Zusage „Das Modell entscheidet nicht zwischen ihnen“ stimmt nur, solange
der Aufrufer beide Funktionen kennt; im Fall wird still die enge verwendet (`belastungen`, `kuehlraumEng`).

## Klasse 4: Prosa und Form

**4.1 `Begriffe.lean`, Abschnitt „Spannungen“ (Z 3 Kühlräume).** Es gibt keinen Rechtssatz, der zum Wortlaut in Spannung steht; der Eintrag
benennt selbst, dass RS0125486 zur Frage schweigt. Nach AGENTS Abschnitt 4 Nr. 8 ist das eine „Wortlautfrage ohne eigenen Rechtssatz“ und gehört
als Aufzählung unter den fetten Einleitungssatz, nicht als `###`-Eintrag mit „Art: Ergänzung“.

**4.2 `Begriffe.lean`, `laermZ4`.** `false` für Werte bis 85 dB (A) steht für „Z 4 nicht erfüllt“, obwohl die zweite Alternative (nicht andauernder
Lärm mit wirkungsäquivalentem Pegel) nicht modelliert ist. Das `false` ist deshalb kein „nein“ zu Z 4 insgesamt (Umkehrschluss-Gefahr). Der
Docstring nennt die Lücke; die Eingabe sollte als „andauernd starker Lärm: Pegel überschritten“ benannt werden (etwa `laermAndauerndZ4`) oder
die Funktion eine `Wertung` liefern.

**4.3 `Monat.lean`, Befundtitel „Mehr Tage zählen nie weniger (`nsm_monoton`)“.** Der Satz verlangt für alle sechs Monate `≤`, nicht „in einem“;
das ist stärker als der Befundtext („in einem der sechs Monate ein Tag mehr“) und gilt auch dort. Kein Fehler, aber der Text sollte so
formuliert sein, wie der Satz lautet („in keinem Monat weniger“).

**4.4 `Monat.lean`, `abs5Anwendbar`, `aenderungBeachtlich`.** Beide Funktionen sind von nichts verwendet (kein Beitragsmodell liest sie; es
gibt kein Jahr in `beitragMonat`). Sie bleiben Einzeldefinitionen mit Beispielen. Die Befunde (Sperrjahre, Schwelle von fünf Prozentpunkten)
sind daher nur Beispiele der Definitionen, keine Eigenschaften eines Modells; der Befundtitel „Kein Zugriff der Verordnung in vielen Jahren“ ist
im Rahmen der Beispiele richtig, sollte aber „Jahre, in denen Art. XI Abs. 5 nicht anzuwenden ist“ heißen. `abs5Anwendbar` gibt zudem für
Jahre vor 1981 `true`.

**4.5 `Monat.lean`, Befund „Verweis ins Leere“ (Zeile 83 bis 89).** Nach AGENTS Abschnitt 4 Nr. 8a gehört ein mutmaßlicher Fehler im geltenden
Text in ein Issue und eine Datei `site/fehler/<name>.md`; in `site/fehler/` liegt keine Datei dazu. Außerdem sollte der Befund vor der Behauptung
die Übergangsbestimmungen prüfen (der Verweis kann sich auf die frühere Fassung des § 33 ASVG beziehen). Ob ein Issue besteht, konnte ich nicht
prüfen.

**4.6 `Sonderruhegeld.lean`, Modultabelle (Zeile 80).** `frau_nie_schlechter` steht als Schlüsselsatz; der Satz hängt am Wortlaut „52 Jahre“, dessen
Verhältnis zum Bundesverfassungsgesetz über unterschiedliche Altersgrenzen im Kopf als „nicht geprüft“ steht. Der Name „nie“ ist durch den Allquantor
über `l` gedeckt, gilt aber nur im Modell der Altersgrenzen; ein Hinweis im Docstring („nach dem Wortlaut von Art. X Abs. 1“) fehlt.

**4.7 `Fragen/Nachtschwerarbeit.lean`, `frage_sonderruhegeld_frau`.** Die Teilfrage „Ein Mann braucht 57 Jahre“ wird nur auf der Seite 56 Jahre
bewiesen (`.mann`, 56, `false`); die Gegenseite (57 genügt) steht in `anspruch_grenzen`, nicht in der Frage.

## Zusammenfassung der Prüfpunkte

1. **Leere Voraussetzungen:** Keine unerfüllbare Hypothese gefunden. `unter_sechs_stunden_keine_nachtarbeit` (Beispiel mit 300 Minuten im Fall),
   `nachtschwerarbeit_atemschutz_ja` (Beispiel `{ z6Atemschutz := .ja }`), `nsm_monoton`, `anspruch_monoton`, `frau_nie_schlechter`
   (`beispielMann`) sind erfüllbar. Für `nachtschwerarbeit_monoton` fehlt ein Beispiel mit echter Verfeinerung (3.3).
2. **Sätze aus Definitionen:** 2.2 bis 2.5, 2.7, 2.8.
3. **Prosa über dem Satz:** 2.1, 2.6, 2.7, 2.9, 2.10, 2.11.
4. **Wertung und Bool, Voreinstellungen, Umkehrschluss:** Keine stille Projektion und keine Voreinstellung. Offen: `laermZ4` (4.2), `meldefrist` (2.5),
   unerreichbare Eingaben (3.4).
5. **Fragen und Fall:** Alle Zahlen stimmen mit den Sätzen überein; Abweichungen nur in der Formulierung (2.10, 2.11, 3.1, 3.2).

Funde: Klasse 1: 0, Klasse 2: 11, Klasse 3: 5, Klasse 4: 7

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 2.1, 4.2 | `laermAndauerndZ4` in Zehntel-dB, Docstring berichtigt. |
| 2.2 bis 2.4, 2.7, 2.8 | Sätze aus Definitionen ausgewiesen oder entfernt (`beitragMonat_ohne_nsm`, `ersatz_hoechstens_110`); Modultabellen bereinigt. |
| 2.5 | `meldefrist` entfernt; der Befund ist als Lektüre ohne Lean-Satz formuliert. |
| 2.6, 4.3 | Befunde an `nsm_monoton` angepasst. |
| 2.9 | Einsatz- und Bereitschaftsminuten getrennt; `feuerwehr_feststehend_nein`. |
| 2.10, 2.11, 4.7 | Fragen neu gefasst; der Beitrag ist „Offen“. |
| 3.1, 3.2 | Fall verwendet `kuehlraumZ3` und rechnet den Monat aus den Tagen. |
| 3.3 | `irgendeine_monoton` und Beispiel einer Verfeinerung. |
| 3.4 | `anspruchGeprueft`; unmögliche Minuten und Tage sind `offen`. |
| 3.5 | `kuehlraumZ3` mit Offen-Ausgang. |
| 4.1 | Als Wortlautfrage geführt. |
| 4.4, 4.6 | `abs5Gesperrt`, Docstrings ergänzt. |
| 4.5 | Offen: keine Seite unter `site/fehler/`, weil ältere Fassungen des § 33 ASVG nicht geprüft sind. |
