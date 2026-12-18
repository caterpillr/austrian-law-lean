Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

# Review: Tanzschulgesetze Wien (1996), Oberösterreich (2010), Steiermark (2014)

Geprüft: `AustrianLawLean/WrTanzG/Bewilligung.lean`, `OoeTanzG/Bewilligung.lean`, `StmkTanzG/Bewilligung.lean`,
`Fragen/Tanzschulen.lean` gegen die Normtexte im Zwischenspeicher (`.ris-cache/LWI40017086`, `…088`, `…097`, `…104`,
`LOO40025129`, `…17968`, `…13397`, `…10425`, `LST40016826`, `…828`, `…830`, `…835`, `…836`, `…845`). Kein Netz, kein Build.

**Wortlaut (Prüfpunkt 1):** Alle Zitate in „…“ stehen wörtlich im Zwischenspeicher, auch die Zitate in „Nicht modelliert“
(Oö § 4 Abs 1 Satz 2, Wien § 4 Abs 4, Stmk § 5 Abs 1 Z 1 Satz 2). Die Dokumentnummern stimmen. Die Schwellen (`3 < monate`,
`180 < tagessaetze`, `alter < 24`) setzen „übersteigend“, „mehr als“ und „bis zur Vollendung“ richtig um; Wien § 29 (3 500 und
2 100 Euro, in Cent 350000 und 210000) stimmt. Die Kleene-Verknüpfung in `OoeTanzG.ausschlussNachSatz1` ist richtig
(feststehendes `nein` der Auskunft schlägt offene Wertungen). Fristen sind nirgends von Hand gerechnet.

## Klasse 1 (verdrehte Ungleichungen, Rundung)

Keine Funde.

## Klasse 2 (direkte sachliche Widersprüche)

1. **`Fragen/Tanzschulen.lean`, `frage_stmk_untersagung_nach_fuenf_monaten`:** Die Frage nennt eine Untersagung nach fünf
   Monaten. Das Argument `binnenVierMonatenUntersagt` heißt aber „binnen vier Monaten untersagt“; bei fünf Monaten steht
   es fest auf `.nein`, nicht auf `.offen`. Der Satz beweist `berechtigtNachAbs1 true .offen = .offen`, also einen anderen
   Sachverhalt als den der Frage. Mit dem richtigen Argument liefert das Modell `berechtigtNachAbs1 true .nein = .ja`, das
   widerspricht der Antwort „Offen“. Das Modell kann die späte Untersagung gar nicht ausdrücken. Der Satz
   `spaete_untersagung_offen` in `StmkTanzG/Bewilligung.lean` ist derselbe Fall (siehe Klasse 3, Nr. 1). Abhilfe: eigener
   Eingang oder Ausgang „spät untersagt“ mit `.offen`, oder die Frage ohne Beweis ehrlich als „vom Modell nicht erfasst“ kennzeichnen.

## Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

1. **`StmkTanzG/Bewilligung.lean`, `berechtigtNachAbs1`, Befund „Berechtigung nach Anzeige“, Annahmen „Lesart (späte
   Untersagung)“:** Die Prosa sagt, das Modell habe für die spätere Untersagung den Ausgang `offen`. Tatsächlich liefert
   die Funktion bei „nicht binnen vier Monaten untersagt“ (`.nein`) und vollständiger Anzeige `.ja`. Das schließt eine
   spätere Untersagung stillschweigend aus und entscheidet damit die Lesart im Code (AGENTS 3.2, „Offene Lesarten nicht im
   Code entscheiden“). Gesetz: § 7 Abs 2 sagt nur, die Behörde habe „binnen vier Monaten … zu untersagen“. Zur Folge einer
   späteren Untersagung sagt der Text nichts.
2. **`StmkTanzG.berechtigtNachAbs1` und `OoeTanzG.berechtigtNachAbs1`: `.ja` trotz feststehendem Ausschluss.** Beide liefern
   `.ja`, ohne den Ausschluss zu berücksichtigen (Stmk § 5 Abs 1 Z 1: „darf nicht erteilt werden“; Oö § 4 Abs 1 Satz 1:
   „jedenfalls ausgeschlossen“). Beispiel: Wer nach Stmk § 5 Abs 1 Z 1 feststehend ausgeschlossen ist
   (`ausschlussNachZ1 … = true`), bekommt bei vollständiger Anzeige und ohne Untersagung `berechtigtNachAbs1 = .ja`. Der Docstring
   in Stmk erwähnt, dass § 5 „unabhängig“ gilt. Der Ergebnisname und das `.ja` sagen aber „berechtigt“. Nach dem Grundsatz
   „Feststehend schlägt offen“ und „Tat- und Rechtsfrage“ wäre die praktische Antwort `nein` oder zumindest `offen`. Das
   Gleiche gilt für die Frage `frage_ooe_untersagung_spaet` („Ohne Bescheid bleibt die Berechtigung bestehen“). Das Ergebnis
   ist nur als „nach § 7 Abs 1“ lesbar. Das muss am Ergebnis stehen (Name `…NachAbs1` genügt kaum), oder die Ausschlussfunktion
   wird eingebunden. In Wien ist es anders: § 3 (Zuverlässigkeit) steckt dort im Eingang `voraussetzungen`.
3. **`StmkTanzG/Bewilligung.lean`, `ausschlussNachZ1`, `Verurteilung` ohne Rechtskraft; `Fragen`,
   `frage_stmk_vier_monate`:** Der Wortlaut sagt „verurteilt wurde“, ohne Rechtskraft zu nennen (Wien sagt „rechtskräftig“).
   Der Kopf nennt das eine „Lesart“. Das Ergebnis ist aber ein festes `Bool` (`true` bei jeder nicht getilgten
   Verurteilung). Es gibt weder ein Eingabefeld mit `.offen` noch einen Satz, der den Unterschied zeigt. Das verlangt
   AGENTS 3.2 (Lesart nur mit Beispielsatz oder als Eingabe). Die Antwort „nein“ in `frage_stmk_vier_monate` („Darf ich eine
   Tanzschule anzeigen?“) nennt die Rechtskraft nicht als Annahme. Außerdem fragt die Frage nach der Anzeige, die Norm
   verbietet das „Erteilen“ von Unterricht.
4. **`WrTanzG/Bewilligung.lean`, `kindFortfuehrungAlter`, Befund „Fortführung durch Kinder“ (`kind_23_fortfuehrung`);
   `StmkTanzG`, `fortbetriebKind`, `kind_23_fortbetrieb`:** Der Befund sagt „bei 23 vollendeten Jahren … die Fortführung
   gilt“ bzw. „der Fortbetrieb gilt noch“. Bewiesen ist nur `alter < 24`. Wien § 13 Abs 1 Z 3 verlangt zusätzlich die
   Voraussetzungen der Z 2 (rechtlicher Besitz durch Rechtsnachfolge von Todes wegen oder Schenkung auf den Todesfall). In
   Stmk § 15 kommen Abs 2 (Entstehen) und Abs 5 (Ende) hinzu. Das Alter ist ein Teil, kein „Fortführungsrecht“. Die
   Docstrings schränken das richtig mit „nur das Alter“ ein, die Befunde in der Prosa nicht. Der Name `fortbetriebKind` ist
   ebenfalls zu weit; besser `…Alter`.
5. **`Fragen/Tanzschulen.lean`, `frage_ooe_untersagung_spaet`:** Die Antwort „Ja, das Gesetz setzt für die Untersagung
   keine Frist“ macht aus dem Schweigen des Textes ein „zulässig“ (Umkehrschluss). § 7 Abs 2 sagt, bei Zweifeln habe die
   Landesregierung zu prüfen und „im Fall der Nichterfüllung“ zu untersagen. Zu Fristen und zu einer späteren Untersagung
   steht nichts. Der Satz „Bloße Zweifel hätten dafür nicht gereicht“ ist eine Lesart (der Text sagt „im Fall der
   Nichterfüllung“, von einer Feststellung ist nicht die Rede) und steht nicht als solche da. Der Beweis zeigt nur zwei
   Funktionswerte. Die Antwort sollte „nach dem Wortlaut keine Frist genannt“ lauten.

## Klasse 4 (kleinere Unschärfen)

1. **`WrTanzG.befugnisNachAbs1`, Fall `.ja => .nein`:** § 2 Abs 1 sagt „befugt, wenn … nicht untersagt“. Das ist eine
   hinreichende Bedingung, kein „nur wenn“. Dass die Untersagung die Befugnis (auch aus anderen Quellen, etwa
   § 13 Fortführung) beendet, steht nicht im Text. Das `.nein` ist daher streng nur „nicht nach Abs 1 befugt“. Der Docstring sagt das
   („Befugnis nach Abs 1“), der Befund und `untersagung_binnen_monat` könnten es deutlicher sagen.
2. **`Strafe.freiheit monate tage` (Wien und Stmk):** „Tage unter einem Monat, höchstens 27“ wird nicht durch den Typ
   erzwungen. Beispiel: `freiheit 2 40` (nicht normalisiert) liefert `strafeUebersteigt = false`, obwohl 2 Monate und 40 Tage
   mehr als drei Monate sind. Ein Satz oder ein Unterstrukturtyp (`tage < 28`) wäre sicherer; sonst steht die Normalform nur in der Annahme.
3. **`OoeTanzG/Bewilligung.lean`, Kopf „Nicht modelliert“:** Der letzte Satz lautet „Die Überschriften und Inhalte dieser
   Paragraphen sind nicht gelesen“. Dieselbe Liste nennt aber Inhalte („Formen des Unterrichts“, „Anerkennung nach dem Oö. BAG“,
   „Überwachung“, „Strafen“, „Übergangsbestimmungen“) für §§ 1, 2, 5, 6, 8, 9, 11 bis 14. Im Zwischenspeicher liegen nur §§ 3,
   4, 7, 10. Entweder sind die Angaben belegt (Fundstelle fehlt) oder zu streichen. Außerdem nennt der Kopf „§ 2 mit Anmerkung
   LGBl. Nr. 59/2024“ ohne zitierte Fundstelle. Ähnlich Stmk: Die Inhaltsangaben zu §§ 1 bis 4, 6, 8, 10 bis 13, 16 bis 26
   sind nicht aus dem Zwischenspeicher belegbar; die Aufzählung nennt § 1, § 2 Abs 1 (Anzeige) und § 24 Abs 1 (Tatbestände) nicht.
4. **`StmkTanzG`, Kopf „LGBl. Nr. 68/2025, geltend ab 1. September 2025“:** Die gespeicherten Texte der zitierten
   Paragraphen tragen „LGBl. Nr. 65/2014“ und Stichtag 24.06.2014. Die Aussage zur Fassung 68/2025 lässt sich anhand der
   geprüften Dateien nicht belegen (vermutlich Gesamtfassung der Gesetzesnummer), sollte mit Dokumentnummer des
   Gesamtdokuments gestützt werden.
5. **`StmkTanzG`, `fahrlaessig_ausschluss`:** Der Name und der Befund („schließt auch eine fahrlässige Verurteilung …
   aus“) behaupten etwas über Fahrlässigkeit. Das Modell hat kein Vorsatzfeld; der Satz beweist nur
   `freiheit 12 0, nicht getilgt → true`. Ein Satz über Vorsatz ist im Modell nicht ausdrückbar. Der Name ist daher
   ein Zahlenbeispiel; im Docstring als solches nennen oder umbenennen (`zwoelf_monate_ausschluss`).
6. **`StmkTanzG.fortbetriebKind` (Bezug der Altersgrenze):** „Kindern, Wahlkindern und Enkeln und Kindern der Wahlkinder
   bis zur Vollendung des 24. Lebensjahres“. Der Bezug von „bis zur Vollendung …“ (nur auf die letzte Gruppe oder auf alle)
   ist nach dem Satzbau nicht eindeutig. Das Modell wendet es auf alle an (auch Docstring „Kinder und Enkel“) und nennt das
   nicht als Lesart. Wien ist eindeutiger („den Kindern … sowie den Kindern der Wahlkinder … bis zur Vollendung“).
7. **`WrTanzG`, `abs1_hoeher_als_abs2`:** Der Satz entfaltet nur die Definition `strafeMax` und ist nicht als solcher
   ausgewiesen („Befund“). Er gehört nicht in die Reihe der Befunde, wenn er nichts über das Gesetz zeigt. Der Satz
   `strafeMax` ist zudem ein reiner Zahlenträger ohne Verwendung in einem anderen Satz.
8. **`OoeTanzG.verwendungAusreichend`:** Der Name sagt „ausreichend“, geprüft wird nur der Teil „mindestens dreijährige
   Verwendung“ (der Befund sagt das). Die Einheit „Jahre“ ist ohne Annahme „vollendete Jahre“ nicht ganz eindeutig (für
   die Schwelle 3 exakt). Name besser `dreiJahreVerwendung`.
9. **`Fragen/Tanzschulen.lean`, `frage_ooe_betrug_ausschluss`:** Die Antwort „Offen“ nennt nicht, dass § 4 Abs 1 Satz 2
   (Untersagung wegen drohenden Missbrauchs) und §§ 3 und 6 nicht geprüft sind. Die Frage lautet allgemein „Darf ich Tanzunterricht
   anbieten?“. Ein Satz „nach Satz 1“ im Antworttext fehlt. Dasselbe gilt für `frage_wien_ohne_untersagung` und
   `frage_stmk_kind_23` (dort genannt) in schwächerer Form.

Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 5, Klasse 4: 9

## Erledigung

* Klasse 2 und Klasse 3 Nr. 1: `StmkTanzG.berechtigtNachAbs1` nimmt jetzt die Eingabe `Untersagung` (`keine`, `binnenFrist`, `nachFrist`, `unbekannt`); eine Untersagung nach der Frist und der unbekannte Fall ergeben `offen` (`spaete_untersagung_offen`). Die Frage `frage_stmk_untersagung_nach_fuenf_monaten` beweist `nachFrist`.
* Klasse 3 Nr. 2: Der Docstring nennt das Ergebnis ausdrücklich „nach § 7 Abs 1 und 2“ und die Fragen nennen den ungeprüften Ausschluss; eine Zusammenführung mit dem Ausschluss ist nicht gemacht (Ergebnis nur nach § 7).
* Klasse 3 Nr. 3 und 5, Klasse 4: Lesarten (Rechtskraft, Altersgrenze, Tage, `nein` bei Untersagung) im Kopf genannt, Fragen mit Annahmen, `fahrlaessig_ausschluss` zu `zwoelf_monate_ausschluss`, `fortbetriebKind` zu `fortbetriebAlterErfuellt`, `verwendungAusreichend` zu `dreiJahreVerwendung`, die Listen „Nicht modelliert“ nennen nur Stellen, die Fassungsangabe der Steiermark ist auf das Belegte beschränkt.
* Klasse 3 Nr. 4 und Klasse 4 (`abs1_hoeher_als_abs2`): offen geblieben als Hinweis (Befund nennt „nur das Alter“; der Betragssatz ist jetzt festgenagelt).
