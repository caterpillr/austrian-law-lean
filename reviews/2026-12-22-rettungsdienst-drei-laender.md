# Semantische Prüfung: Rettungsdienst NÖ, Kärnten, Steiermark (22. 12. 2026)

Geprüft gegen den RIS-Wortlaut im Zwischenspeicher. Grenzwerte (5 Jahre, 500 bis 20 000 Euro, 2 bis 28 Tage, mehr als 12 Monate, 2180 und 3634 Euro, 6 Monate, 85/15) sind in der Richtung richtig.
Zeilenformat: Klasse · Datei:Zeile · Deklaration · Stelle · Begründung.

## Klasse 1

- 1 · Fragen/Rettungsdienst3.lean:20 · `frage_noe_laufzeit_vier_jahre` · NÖ § 3 Abs 1, 4 · „Die Gemeinde schließt“ den Vertrag ist falsch: „Der NÖ Krankenanstaltensprengel hat … durch Abschluss eines Vertrages mit anerkannten Rettungsorganisationen (§ 7) sicher zu stellen.“
- 1 · Fragen/Rettungsdienst3.lean:51, KtnRDG:53, 146 · `frage_ktn_notarzt_gemeinde`, `gemeindeanteilCent`, `gemeindeanteil_halb` · K-RDG § 9a Abs 1, 2 · „die Gemeinde trägt 500 Euro“ ist falsch: „Die Gemeinden haben … in Höhe von 50 vH zu erstatten“; die einzelne Gemeinde trägt nur ihren Teil „nach Maßgabe ihrer gewichteten Volkszahl“.
- 1 · KtnRDG:41-43, 94-101; Fragen:37-38; site/befunde.md (neuer Punkt) · `verlaesslichkeit_grenze`, `fahrlaessig_nicht_ausgeschlossen`, `frage_ktn_dreizehn_monate` · K-RDG § 5 Abs 2 lit c · „nur bei mehr als zwölf Monaten“, „schließt nicht aus“, „erst über zwölf Monate“, „genügen nicht“ sind Umkehrschlüsse. „Verläßlichkeit ist jedenfalls dann ausgeschlossen, wenn …“ ist nur hinreichend; auch sonst können „Bedenken“ bestehen. Es muss „nicht jedenfalls“ heißen.
- 1 · KtnRDG:66-67 · Nicht modelliert · K-RDG § 9 Abs 5 Z 1, Abs 7 · „Z 1 und Abs 7 (Förderung nach Kilometern, Personen und Einsätzen)“: Z 1 betrifft die Vorhaltungsbeiträge für „Organisationen …, die die Vorhaltung eines 24-Stunden-Dienstes und eine landesweit flächendeckende Versorgung gewährleisten“; die drei Parameter stehen nur in Abs 7.
- 1 · KtnRDG:55, 163, 167; StmkRDG:54, 149 · `geldstrafeHoechstens`, `geldstrafe_hoechstens` · K-RDG § 12 Abs 2, StRDG § 16 Abs 1 · „eine Untergrenze gibt es nicht“, „auch Null ist zulässig“: Der Text sagt „mit Geldstrafe bis zu 2180 Euro zu bestrafen“ und ordnet keine Nullstrafe an; die allgemeine Mindeststrafe des § 13 VStG (7 Euro, nicht im Zwischenspeicher, im RIS nachlesen) fehlt. Höchstens „dieses Gesetz nennt keine Untergrenze“.
- 1 · StmkRDG:45-47, 96; Fragen:61 · Befund, `fiktion_trotz_maengel`, `frage_stmk_fiktion` · StRDG § 4 Abs 3 · „Ob die Behörde … versagen muss, sagt der Wortlaut nicht ausdrücklich“ ist falsch: „Die Genehmigung ist zu versagen, wenn der Vertrag den Bestimmungen des Abs. 2 nicht entspricht …“. Offen ist höchstens, was gilt, wenn sie es binnen sechs Monaten nicht tut.

## Klasse 2

- 2 · KtnRDG:84-92; Fragen:35-36 · `Verurteilung`, `verlaesslichkeitJedenfallsAusgeschlossen` · § 5 Abs 2 lit c · Es fehlen „durch ein inländisches Gericht“ und „satzungsgemäß zur Vertretung … berufene Person“ (bzw. die Person nach Abs 2a), als Eingabe oder ausgewiesene Annahme; eine ausländische Verurteilung wäre sonst „ausgeschlossen“. Die Frage nennt beides nicht („Obmann“).
- 2 · Fragen:27-30; NoeRDG:151-155 · `frage_noe_kostenrest`, `ersatzBetrag` · NÖ § 11 Abs 1 · „Muss die Patientin den Rest zahlen? Ja“: Der Sprengel „kann … Kostenersätze einheben“. Die Frage muss annehmen, dass er einhebt, dass es der vertraglich sichergestellte regionale Dienst ist und dass die 40 Euro „an den NÖ Krankenanstaltensprengel“ fließen.
- 2 · NoeRDG:92-94 · `pflichtinhaltVollstaendig` · NÖ § 3 Abs 3 Z 7 · Laufzeit mit `5 ≤`, Kündigungsfrist mit `= 1`: Dass längere Mindestlaufzeiten genügen, längere Fristen aber zur Versagung führen, ist eine nicht ausgewiesene Lesart („eine Mindestvertragslaufzeit von fünf Jahren und danach eine jährliche Kündigungsfrist … von einem Jahr“).
- 2 · NoeRDG:112, 119 · `muster_nicht_versagt`, `genehmigungZuVersagen_gdw` · NÖ § 3 Abs 5 · „wird nie versagt“ folgt nicht: Abs 5 sagt nur, wann „zu versagen“ ist. Richtig: „nicht nach Abs 5 wegen Abs 3 zu versagen“.
- 2 · StmkRDG:85-90 · `genehmigungErteilt` · § 4 Abs 3 · Die ausdrückliche Genehmigung fehlt: Bei Genehmigung im dritten Monat liefert das Modell `false`. Der Name müsste die Fiktion nennen oder die Genehmigung Eingabe sein.
- 2 · StmkRDG:64 · Nicht modelliert · § 4 Abs 3 Satz 3 · „Nur die Genehmigungsfiktion und die Versagung sind modelliert“: Eine Versagungspflicht gibt es im Modul nicht, auch nicht den zweiten Grund („offensichtlich nicht zu gewährleisten vermag“).
- 2 · StmkRDG:114-117 · `halbjahresraten` · § 11 Abs 3 · „je zur Hälfte“: Die ungleichen Raten bei ungeradem Cent sind eine gesetzte Rundung, nicht als Lesart gekennzeichnet; „Diese Beträge“ meint zudem die 85 % und die 15 % je für sich.
- 2 · StmkRDG:53, 131-135; KtnRDG:54, 141-144 · `anteilOrganisationCent`, `anteilNotarztCent`, `gemeindeanteilCent` · § 11 Abs 3, § 9a Abs 1 · Der Befund sagt, die Rundung „bleibt offen“, die Funktionen runden aber still ab (bei 101 Cent ergeben 85 + 15 nur 100).
- 2 · Fragen:66 · `frage_stmk_strafe_obergrenze` · StRDG § 16 · Die Frage lässt „eine Gemeinde“ die Strafe zahlen; das Gesetz straft „Wer … begeht“, und „Geldstrafen fließen der Gemeinde zu“. Als Täter eine Person nennen.

## Klasse 3

- 3 · Fragen:53 · `frage_ktn_notarzt_gemeinde` · Die Antwort beginnt weder mit Ja noch mit Nein.
- 3 · KtnRDG:53-54 · Befund · Für „genau der Hälfte“ wird `gemeindeanteil_halb` genannt; das beweist `gemeindeanteil_gerade`. `_halb` zeigt nur „≤“.
- 3 · KtnRDG:47-49 · Befund · „Das Modell rechnet deshalb mit dem Stammbetrag als Eingabe“: `stammbetragJeEinwohner` ist eine Konstante, keine Eingabe.
- 3 · StmkRDG:43-44, 97 · `fiktion_trotz_maengel` · Der Satz hat keinen Mangel als Eingabe und wiederholt `fiktion_nach_sechs_monaten`; Name und Docstring sagen mehr als bewiesen.
- 3 · NoeRDG:43, 119-122 · `genehmigungZuVersagen_gdw` · Entfaltet nur die Definition, ist nicht als solcher ausgewiesen und steht als Befundsatz.
- 3 · NoeRDG:210 · `strafbar_nie_bei_gericht` · Bewiesen ist nur „keine Verwaltungsübertretung“; bei Gerichtszuständigkeit kann die Tat sehr wohl strafbar sein.
- 3 · NoeRDG:69-70 · Nicht modelliert § 14 · Die Eintrittsregel (Abs 10) ist nicht „abgelaufen“ („nur für die Gegenwart geltend“ ist unverständlich); auch die Anerkennungsfiktion des Abs 3 ist keine Übergangsfrist und fehlt.
- 3 · NoeRDG:131, 201 · `Anerkennung`, `Verstoss` · „statutengemäß“ (§ 7 Abs 2 Z 1) und „oder ernstlich behindert“ (§ 12 Abs 1 Z 5) fehlen in Feldnamen und Docstrings; `anerkennungsvoraussetzungenErfuellt` hat kein Beispiel.
- 3 · KtnRDG:43, 88-89; NoeRDG:91 · Zitate · Nicht wörtlich in „…“: „Mehr als einjährig“, „ein Jahr“; im Docstring steht „verurteilt wurde.“, der Text hat „verurteilt wurde;“.
- 3 · alle drei Modulköpfe:6 · „Dokumentnummern (NOR)“: Es sind Landesnummern (`LNO…`, `LKT…`, `LST…`).

Gesamt: 25 Befunde (Klasse 1: 6, Klasse 2: 9, Klasse 3: 10)

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 Klasse 1, Frage NÖ Vertrag („Die Gemeinde schließt“) | Frage geändert: der Sprengel schließt für die Gemeinden. |
| 1 Klasse 1, Ktn Gemeindeanteil als Anteil einer Gemeinde | Frage und Docstring: 50 v.H. sind der Gesamtanteil aller Gemeinden; der Einzelanteil ist nicht modelliert. `gemeindeanteil_halb` umbenannt in `gemeindeanteil_nicht_mehr_als_land`. |
| 1 Klasse 1, Ktn § 5 Umkehrschlüsse | Verurteilung um inländisches Gericht und Vertretungsberechtigung ergänzt; Docstring, Befund und Fragen: die Regel nennt nur einen hinreichenden Grund, „nicht erfüllt“ ist nicht „gegeben“. Theorem `fahrlaessig_nicht_jedenfalls_ausgeschlossen`, neues Theorem `auslaendisches_gericht_nicht_ausgeschlossen`. |
| 1 Klasse 1, Ktn § 9 Abs 5 Z 1 / Abs 7 | Nicht-modelliert-Eintrag gegen den Wortlaut korrigiert. |
| 1 Klasse 1, Strafrahmen „Null zulässig“ | Satz `geldstrafe_hoechstens` ohne den Nullfall; Befund: eine Untergrenze nennt der Text nicht, das Mindestmaß des Verwaltungsstrafrechts ist nicht modelliert. |
| 1 Klasse 1, StRDG Fiktion („Wortlaut sagt nicht, ob zu versagen“) | Befund neu gefasst: Versagungspflicht nach Abs 3 Satz 3 steht im Text; offen ist nur, ob die Fiktion auch bei Mängeln greift. Theorem `fiktion_trotz_maengel` entfernt. |
| 2 Klasse 2, Ktn fehlende Tatbestandsmerkmale | Gericht und Vertretungsberechtigung als Felder ergänzt; Abs 2a (Einsatzzentrale, Bereichsbeauftragter) bleibt nicht modelliert. |
| 2 Klasse 2, NÖ Frage zum Kostenersatz | Frage nennt die Annahmen (Einhebung durch den Sprengel, Höhe als Eingabe, Zahlung an den Sprengel). |
| 2 Klasse 2, NÖ Laufzeit „5 ≤“ und Kündigung „= 1“ | Lesart im Docstring ausgewiesen. |
| 2 Klasse 2, NÖ `muster_nicht_versagt`/`gdw` („nie versagt“) | Docstring des Satzes auf „ausgewiesen“ und den Wortlaut „zu versagen“ umgestellt; Befundtext angepasst. |
| 2 Klasse 2, StRDG `genehmigungErteilt` ohne ausdrückliche Genehmigung | Umbenannt in `genehmigungFiktiv`; Docstring sagt, dass nur die Fiktion gemodelt ist. Frage und Modultabelle angepasst. |
| 2 Klasse 2, StRDG Versagungspflicht nicht modelliert | Nicht-modelliert-Eintrag ergänzt (Abs 2, zweiter Versagungsgrund). |
| 2 Klasse 2, Halbjahresraten und Rundung 85/15 | Abrundung als Lesart gekennzeichnet (Docstrings und Befunde); Befund „bleibt offen“ durch die tatsächliche Rundung ersetzt. |
| 2 Klasse 2, StRDG Frage „eine Gemeinde“ zahlt | Frage nennt eine Person als Täterin, Gemeinde nur als Empfängerin der Geldstrafe. |
| 3, Frage Ktn ohne Ja/Nein | Frage in Ja/Nein-Form umgeformt. |
| 3, Befund „Stammbetrag als Eingabe“ | Befund: der Stammbetrag ist eine Konstante des Wortlauts. |
| 3, Satznamen `strafbar_nie_bei_gericht` und `fiktion_trotz_maengel` | Umbenannt (`keine_uebertretung_bei_gericht`); der zweite Satz entfernt. |
| 3, NÖ § 14 und Befund zur Gemeinde-Fiktion | Nicht-modelliert-Eintrag neu: Abs 3, Abs 4 (Frist 2017), Abs 10 (Eintritt des Sprengels). |
| 3, NÖ `statutengemäß` und `ernstlich behindert` | Docstring von `Anerkennung.leistungsfaehig`; Feld `rettungsereignisBehindert` ergänzt; Beispielsatz `anerkennung_muster`. |
| 3, Zitate „mehr als einjährig“, „verurteilt wurde.“ | Eigene Wörter in ‚…‘; Wortlautzitat mit […] gekürzt. Zitat-Gate ohne Fehler. |
| 3, Modulkopf „Dokumentnummern (NOR)“ | Zu „Landesnummern, NOR“ geändert. |
| 3, `_gdw` als bloße Entfaltung | Als „ausgewiesen“ gekennzeichnet. |

Offen nach der Erledigung: die Lesart der Fiktion bei Mängeln (StRDG § 4 Abs 3) und die Zählweise der Monate und Jahre; sie stehen als offen in den Befunden. Die Valorisierungsverordnungen (K-RBV 2026, steiermärkische Indexanpassung) und das Mindestmaß des VStG sind nicht gelesen.
