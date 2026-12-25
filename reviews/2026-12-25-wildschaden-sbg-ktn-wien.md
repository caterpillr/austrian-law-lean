# Semantisches Review vom 25. Dezember 2026: Wildschaden in Salzburg, Kärnten und Wien

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/SbgJagdG/Wildschaden.lean`, `AustrianLawLean/KtnJG/Wildschaden.lean`, `AustrianLawLean/WrJagdG/Wildschaden.lean`,
`AustrianLawLean/Fragen/WildschadenSbgKtnWien.lean` und das Prüfblatt.

## Prüfumfang

* Zuerst Gesetzestext (Sbg §§ 91 bis 100, Ktn §§ 74 bis 79 samt Anlage 1, Wien §§ 95 bis 112, frühere Fassungen), Fragentexte und
  Signaturen gelesen und Antworten, Grenztage und abweichende Fälle notiert, dann mit dem Modell verglichen. Die sechs Antworten in
  den Fragen stimmen mit den vorab notierten überein (Vorbehalte: 1.1, 1.2, 4.3).
* Kein Bau, keine Lean-Gegenproben; die Gegenbeispiele sind aus den Definitionen von Hand gerechnet. `tools/zitate.py` für die drei
  Module: ohne Fehler. `verify/kernlogik.py` und `tools/module_erzeugen.py --pruefen`: Fehler (4.1, 4.2).
* Rechtsprechung: gespeicherte Treffer gelesen. Zwei Abfragen wiederholt (VwGH zu Wien § 106: 0 Treffer; VwGH zu K-JG § 74:
  Ro 2014/03/0073 trägt die Wiedergabe im Kopf). Das LVwG-Erkenntnis zu Wien § 106 wurde nicht gelesen.
* Aus dem Prüfblatt nachgelesen: Sbg §§ 88 bis 90a und § 122 (bestätigt, ohne Wirkung auf den Anspruch); Wien §§ 102 bis 105,
  109 bis 111, 113 bis 115, 119 (nicht bestätigt, siehe 2.1 und 1.4).

**Funde: Klasse 1: 5, Klasse 2: 9, Klasse 3: 5, Klasse 4: 4.**

## Klasse 1: Falsches Ergebnis

**1.1 Kärnten und Wien: Eigenjagdgrund wird wie Gemeindejagdgrund behandelt**
`KtnJG.Wildschaden.ersatz`, `WrJagdG.Wildschaden.ersatz`.
K-JG § 74 Abs 3 Satz 1 und 2: Bei Grundstücken eines Eigenjagdgebiets richtet sich die Ersatzpflicht nach dem Rechtsverhältnis; sonst
haftet der Jagdausübungsberechtigte nur bei verschuldet unzureichendem Abschuss. Wien § 95 Abs 3: nach den Rechtsverhältnissen,
ordentlicher Rechtsweg; Abschnitt VI gilt nur für Abrundung und Jagdeinschluss. `Schaden` hat in beiden Modulen kein Feld dafür.
Gegenbeispiel: Rehverbiss auf eigenem Eigenjagdgrund, keine Vereinbarung, Abschuss ausreichend: `ersatz … musterSchaden = some .ja`.
Richtig: Kärnten nein, Wien `none`. `eigenjagdHaftung` und `eigenjagd` stehen daneben, `ersatz` ruft sie nicht auf, und weder
Docstring noch Kopf nennen die Annahme.
Vorschlag: Jagdgebietsart als Pflichtfeld in `Schaden` und in `ersatz` auswerten.

**1.2 Kärnten: § 75 Abs 3a Satz 2 (Almschutzgebiete und Weiden) fehlt**
`KtnJG.Wildschaden.ersatz`, Zweig `.tier`; Kopf, „Nicht modelliert“.
Das Schutzerfordernis für Haustiere, Nutztiere und Fische „gilt … nicht in Almschutzgebieten sowie auf Weiden, sofern keine andere
zufriedenstellende Lösung zur Verhütung ernster Schäden durch den Wolf besteht“. Die Ausnahme knüpft an den Ort an, nicht an das
schädigende Tier. Die Begründung im Kopf (der Wolf sei ohnehin ausgenommen) trägt nicht: Die Ausnahme vom Schutzerfordernis wirkt
für Schäden durch jedes nicht ausgenommene Wild.
Gegenbeispiel: Wildschwein verletzt ein Schaf im Almschutzgebiet ohne Vorkehrungen: `ersatz = some .nein`. Nach dem Wortlaut ist zu
ersetzen. Wie weit der Nebensatz mit dem Wolf auch die Almschutzgebiete bedingt, ist nicht eindeutig.
Vorschlag: Eingaben für Almschutzgebiet bzw. Weide und die fehlende andere Lösung; bei unklarer Lesart `offen`, nie `nein`.

**1.3 Wien: Vereitelung nach § 100 Abs 2 wirkt nur bei Gärten**
`WrJagdG.Wildschaden.ersatz`, `Schaden.vereitelt`.
§ 100 steht unter der Überschrift der Vorkehrungen des Pächters; Abs 2 („trotz solcher Vorkehrungen“) meint dessen Einzäunung nach
Abs 1 und gilt für jedes geschützte Grundstück. § 109 Abs 3 lit b nennt §§ 100 Abs 2 und 106 Abs 2 als Gründe, aus denen der Anspruch
verloren ist. Das Modell liest das Feld nur im Zweig `.garten` und verbindet es dort mit den Vorkehrungen des Geschädigten.
Gegenbeispiel: Pächter zäunt den Acker ein, der Geschädigte lässt schuldhaft das Tor offen, bewiesen:
`ersatz … { musterSchaden with vereitelt := .ja } = some .ja`. Richtig: nein.
Vorschlag: `vereitelt` für jeden Gegenstand des Wildschadens auswerten; der Docstring nennt die Vorkehrungen des Pächters.

**1.4 Wien: fehlende Mitteilung oder zu frühe Anrufung heißt „Anspruch erloschen“**
`WrJagdG.Wildschaden.gewahrt`, `anmeldungZulaessig`.
§ 106 Abs 2 lässt den Anspruch nur erlöschen, wenn die **rechtzeitige Anmeldung** beim Vorsitzenden unterbleibt. Der unterlassene
Einigungsversuch hat nach § 112 Abs 2 lit b eine Kostenfolge; dort wird also trotzdem über den Anspruch entschieden. `gewahrt` setzt
Zulässigkeit der Anrufung und Nicht-Erlöschen gleich.
Gegenbeispiele: `gewahrt { musterAnmeldung with mitgeteilt := false } .nein = .nein`; ebenso
`{ musterAnmeldung with keineEinigung := false, gefaehrdet := .nein }` (die Woche läuft noch, der Anspruch ist sicher nicht erloschen).
Vorschlag: `gewahrt` nur an die Rechtzeitigkeit (`wahrnehmbar`, Entschuldigung) knüpfen und in den beiden anderen Fällen höchstens
`offen` geben; ob eine unbezifferte Eingabe als Anmeldung zählt, ebenfalls als Lesart führen.

**1.5 Salzburg: unbezifferter Anspruch bei der Kommission ist immer verspätet**
`SbgJagdG.Wildschaden.kommissionRechtzeitig`.
§ 94 Abs 5: In den Fällen des § 93 Abs 2 und 3 kann die ziffernmäßige Höhe einer neuerlichen Verhandlung vorbehalten werden.
Gegenbeispiel: nicht erntereife Kultur, Antrag neun Tage nach der Geltendmachung mit Vorbehalt der Höhe:
`kommissionRechtzeitig .feld ⟨2026,6,1⟩ ⟨2026,6,10⟩ false = .nein`. Richtig: ja bzw. rechtzeitig. Dass Abs 5 unter „Nicht
modelliert“ steht, deckt ein festes `nein` nicht.
Vorschlag: Eingabe `vorbehaltNach93` und `.nein` nur ohne Betrag und ohne diesen Vorbehalt.

## Klasse 2: Irreführend, fehlende Voraussetzung oder nicht gekennzeichnete Lesart

**2.1 Wien § 110 Abs 3 fehlt: Anspruchsverlust bei versäumtem Antrag auf neuerliche Verhandlung.** Muss die Ernte abgewartet werden
und sucht der Geschädigte nicht rechtzeitig vor Erntebeginn an, gilt § 106 Abs 2 sinngemäß. Das Prüfblatt führt §§ 109 bis 111 als
bloßes Verfahren, der Kopf verschweigt die Folge, `gewahrt` sagt `ja`. Modellieren oder ausdrücklich nennen.

**2.2 Salzburg: `gewahrt` übersieht die Höchstfrist.** `gewahrt` („Ist der Anspruch nicht erloschen?“) kennt das Entstehen nicht.
Entstanden 1. Jänner, bemerkt 1. August, gemeldet 5. August 2026: `gewahrt = .ja`, `hoechstfrist .feld … = .nein`
(§ 94 Abs 2 letzter Satz). Entweder zusammenführen oder im Docstring und in den Befunden sagen, dass `ja` nur die Wochenfrist betrifft.

**2.3 Salzburg: Lesart zum Wald fest verdrahtet.** `kommissionRechtzeitig .wald` rechnet ein Monat plus ein Monat. § 94 Abs 3 nennt
für drei ersetzte Sätze drei Fristen; ebenso vertretbar ist ein Monat (Übereinkommen) plus die weitere Woche. Beispiel: 1. Juni
geltend gemacht, 3. August beantragt: Modell `.ja`, Gegenlesart `.nein`. Als **Lesart** bezeichnet, aber nach AGENTS.md 3.2 (offene
Lesarten nicht im Code entscheiden) dazwischen `offen`, mit Satz zum Unterschied.

**2.4 Salzburg: `saeumnis` ohne die Voraussetzung.** § 99 Abs 3 verlangt, dass das Verfahren nicht binnen sechs Monaten abgeschlossen
wurde. Die Funktion liest nur zwei Tage und gibt auch für ein längst abgeschlossenes Verfahren `.ja`. Eingabe ergänzen.

**2.5 Kärnten § 75 Abs 5 Satz 2.** Verlust „in dem Umfang“ der Mitverursachung. Der Kopf sagt, das Modell sage „nur, ob ein Verlust
droht“; es gibt aber weder Feld noch Ausgang dafür. Bei Futterlagerung im Freien, die den Schaden verursacht, bleibt `some .ja`.
Feld als `Wertung` (dann höchstens `offen`) oder den Satz im Kopf berichtigen und die Annahme am Ergebnis nennen.

**2.6 Kärnten: `wald : Bool` gilt auch für Jagdschäden.** Sechs Monate gelten nach § 76 nur „bei Wildschäden an Wald“; für einen
Jagdschaden am Wald bleiben 14 Tage. `anmeldungRechtzeitig true` fragt die Schadensart nicht ab. Parameter `wildschadenAnWald` nennen.

**2.7 Salzburg und Wien: Garten und erntereif schließen einander aus.** Erntereifes Gemüse im Gemüsegarten fällt unter beide Regeln
(Sbg § 92 Abs 1 und § 93 Abs 4; Wien § 99 Abs 1 und § 101 Abs 3). Wer `.erntereif` wählt, verliert das Zaunerfordernis, wer den
Garten wählt, die Einbringungsregel. Zwei unabhängige Merkmale führen.

**2.8 Wien: Zustimmung des Gegners nach § 112 Abs 2 lit b.** `amtskostenTraeger` gibt bei Abweisung oder unterlassenem Versuch immer
`some true`, ohne die Zustimmung zu anderem abzufragen; der Docstring behauptet, dafür komme `none`. Das trifft nie zu. Eingabe
ergänzen oder Docstring berichtigen und die Annahme nennen.

**2.9 Gleiche Frage, verschiedene Behandlung des freien Tages.** Kärnten lässt das Ende offen (materiell-rechtliche Frist),
Salzburg und Wien verschieben für die ebenso anspruchsvernichtende Geltendmachung fest (`bis`, als Lesart im Salzburger Kopf; der
Wiener Kopf hat dazu keine Annahme, nur der Docstring). Kenntnis am Samstag, 2. Mai 2026: Salzburg meldet am 11. Mai `.ja` ohne
Gegenlesart und ohne Beispiel. Mindestens in beiden Köpfen und mit einem Grenzfall belegen.

## Klasse 3: Dokumentation

**3.1** Alle drei Köpfe sagen, die Funktionen mit Datum gäben vor dem Geltungsbeginn `none`. Das gilt nur für `ersatz`. Die
Fristfunktionen rechnen ab dem Jahr 2000 (`anmeldungRechtzeitig .feld ⟨2020,6,1⟩ ⟨2020,6,8⟩ true` ist `.ja`, obwohl der Salzburger
Kopf die COVID-Hemmung ungelesen lässt).

**3.2** Kärnten, „Rechtsprechung“: „Seit 2018 bzw. 2025 sagt § 74 Abs 4 anderes“. 2018 stand der Ausschluss in § 74 Abs 2 Z 1;
Abs 4 betraf den Schadensfonds.

**3.3** `eigenjagdHaftung`: „bei angeschlossenen Grundstücken stets“. § 74 Abs 4 (ausgenommene Arten) und Vereinbarungen nach Abs 1
gehen vor; `eigenjagdHaftung true …` ist auch für einen Wolfsriss `.ja`.

**3.4** Wien: Befund „Ob die Anmeldung … rechtzeitig war, hängt nicht vom Kalender ab“ stützt sich auf `anmeldung_ohne_frist`, die
Auswertung eines einzigen Musters ohne Datum. Der Name sagt mehr, als bewiesen ist. `andere_arten_nie` sollte die Annahme zur
Verordnung nach § 97 Abs 2 im Docstring nennen; ob es eine solche Verordnung gibt, ist nicht als gesucht vermerkt.

**3.5** Wien: Das LVwG-Erkenntnis VGW-101/014/6465/2020 ist gerade zu §§ 102, 106 erschlossen; das Prüfblatt vermerkt „nicht gelesen“,
der Kopf nur „Keine zitiert“. Lesen (berührt womöglich 1.4) oder im Kopf als ungelesen nennen. Auch die Obliegenheit bei hoher
Schneelage (§ 99 Abs 2 Satz 2) fehlt unter „Nicht modelliert“.

## Klasse 4: Form und Gate

**4.1** `SbgJagdG.Wildschaden.Schaden.jungbaumSchutz : Bool := false` ist eine neue stille Voreinstellung; `verify/kernlogik.py`
endet mit hartem Fehler. Pflichtfeld daraus machen.

**4.2** `AustrianLawLean.lean` und `site/module.md` sind nicht neu erzeugt (`tools/module_erzeugen.py --pruefen` schlägt fehl); in
`stand/` wurde kein Eintrag für die Jagdgesetze dieses Pakets gefunden.

**4.3** `frage_wien_garten` fragt nach Hasen, rechnet aber mit `musterGarten`, das Rehwild (`.wild .rehwild`) setzt. `.feldhase`
einsetzen.

**4.4** Die Jungbaumregel `jungbaumSchutz` wirkt für jeden `gartenOderWertkultur`-Gegenstand, auch ohne junge Bäume; der Feldname
und ein Satz im Docstring sollten die Voraussetzung am Aufrufer festmachen.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 1.1 | Feld `eigenjagd` in `KtnJG.Wildschaden.Schaden` und `WrJagdG.Wildschaden.Schaden`; `ersatz` gibt dort `none`. |
| 1.2 | Feld `almWeideAusnahme` (`Wertung`), `ersatz` verbindet es bei Tieren mit `vorkehrungen`. |
| 1.3 | Wien: Feld `paechterVorkehrungen`; `vereitelt` wirkt bei jedem Wildschaden, nicht nur in Gärten. |
| 1.4 | Wien `gewahrt` prüft nur die Anmeldung (beziffert, durch den Geschädigten, beurteilbar) und die Entschuldigung. |
| 1.5 | Salzburg `kommissionRechtzeitig` mit `hoeheVorbehalten` (§ 94 Abs 5). |
| 2.1 | Wien `ansuchenRechtzeitig`, `neuerlichGewahrt` (§ 110 Abs 1 und 3); Prüfblatt berichtigt. |
| 2.2 | Salzburg `nichtVerfristet`; Doc-Kommentar von `gewahrt` eingeschränkt. |
| 2.3 | Drei Lesarten beim Wald, dazwischen `offen` (`zwischen`). |
| 2.4 | `saeumnis` mit `abgeschlossen`. |
| 2.5 | Kärnten `mitverursacht` (`Wertung`): sonst `offen` im Umfang. |
| 2.6 | Doc-Kommentar von `anmeldungRechtzeitig`: `wald` meint nur Wildschaden am Wald. |
| 2.7 | `erntereif` ist in Salzburg und Wien ein eigenes Feld, beide Voraussetzungen wirken. |
| 2.8 | Wien `gegnerStimmtAndererZu`; dann `none`. |
| 2.9 | Grenzbeispiele mit Samstag-Ende für Salzburg und Wien; die Abweichung Kärnten (`offen`) ist im Doc-Kommentar begründet. |
| 3.1–3.3 | Köpfe und Doc-Kommentare berichtigt. |
| 3.4 | Satz und Befund zur Anmeldung ohne Frist gestrichen; Befund nun `ohne_betrag_nie`. |
| 3.5 | LVwG Wien VGW-101/014/6465/2020 gelesen und zitiert (Anrufung nur durch den Geschädigten, neues Feld `vomGeschaedigten`); Schneehöhen-Obliegenheit unter „Nicht modelliert“. |
| 4.1, 4.4 | `jungeBaeumeGeschuetzt` ohne Voreinstellung, nur bei jungen Bäumen zu setzen. |
| 4.2 | Folgt mit dem Integrations-Commit (Importe, Modultabelle, Rechtsstand). |
| 4.3 | Frage zum Wiener Garten rechnet mit dem Feldhasen. |
