# Anleitung für ein Gesetzespaket

[AGENTS.md](AGENTS.md) ist die vollständige Fassung; **(A …)** nennt die Stelle zum Nachschlagen. Alles auf Deutsch.

**Umfang ([CONTRIBUTING.md](CONTRIBUTING.md)):** ein ganzes Gesetz oder ein zusammenhängender Teil eines großen
(Richtwert 20 bis 40 Bestimmungen ohne Lücken), mit Fragen und nach Möglichkeit einem Fall. Breite vor Tiefe: jede
Bestimmung schlicht modellieren, Schwieriges wird Eingabe oder „Nicht modelliert“.

## 1. Vorbereiten und RIS (A 3.1, 3d)

* Nie aus dem Gedächtnis: `python3 tools/ris.py "<Titel>" § <Nr>` (`--datum`, `--land`; `ris.py gesetz` für Nummer und
  Liste), `python3 tools/saetze.py <Kurz> "§ N"` (Stellen mit Schlüssel). Sparsam, mit Pause, nicht parallel.
* `python3 tools/paket_vorbereiten.py <Nr> --pakete <Liste> --gesetz <Kurz> --aus <Verzeichnis>` liefert Stellen
  (`stellen.md`, die Arbeitsliste), Rechtssätze, Modulgerüste und belegte Namen (`namen.md`: nicht verwenden).
* Zuerst lesen: vorhandene Module zum Gesetz und zur selben Frage. Auch nach Kurzschlüsseln suchen (`grep -rn 'p18b/' AustrianLawLean`): Der Stellenbericht
  nennt Module ohne Schlüssel nicht. Nicht doppelt modellieren, nicht widersprechen,
  Gerechnetes (auch anderer Gesetze) importieren, eine ältere Funktion zur selben Frage aus der neuen definieren.
  Prüfen, welche Dokumente schon erfasst sind.
* Geltung je Modul angeben (ab wann es gilt); widersprechen sich RIS und
  Repo zur Aufhebung, die Vermerke lesen. Aufgehoben ist nicht ‚gibt es nicht‘.

## 2. Modul (A 3.2)

`AustrianLawLean/<Gesetz>/<Thema>.lean`, ohne Umlaute. Kopf `/-! … -/`: Titel, wörtliche Zitate (RIS, CC BY 4.0,
Fassungsdatum, Zeile „Fassung:“ mit § und `NOR…`, genau in der Form „§ 51 (`NOR40250135`)“ ohne Zusatz in der Klammer, sonst fehlt der Eintrag in `stand/`), dann `## Rechtsprechung`, `## Spannungen`, `## Befunde`,
`## Annahmen`, `## Nicht modelliert`, Schluss „Keine Rechtsauskunft. Siehe README.“. Definitionen nennen im Docstring die Stelle. Unter dem Kopf die Zeile
``-- Modultabelle: §§ … GESETZ, OGH RS… | `satz_a`, `satz_b` ``.
Die Schlussbestimmungen des eigenen Gesetzes nach Befristungen, Außerkrafttreten und verlängerten Fristen durchsuchen; nur ergänzend gelesene Bestimmungen stehen in einem eigenen Absatz, nicht unter „Fassung:“.

* Lean-4-Core ohne Mathlib. Verboten: `sorry`, `axiom`, `native_decide`, `#exit`, `debug.`,
  `implemented_by`. Geld in Cent, Quoten ganzzahlig oder `Rat`. Verweise sind Imports.
* **Stellen-Tags:** jede Stelle (jeder Satz) bekommt `@key <Gesetzesnummer>/p<Nr>/abs<N>/satz<M>` an der Definition oder
  `@nicht-modelliert <Schlüssel>: <Grund>`. Kurzform ohne Nummer und Bereiche erlaubt (A 3d). `@key` nur, wo der Satz
  wirklich gerechnet wird. Der Grund muss tragen: Zahl, Frist, Ausnahme und Verweis mit eigener Rechtsfolge sind
  modellierbar.

## 3. Modellierungsregeln

**Ehrliche Ergebnisse (A 3.2)**

* Schweigt der Text, ist das Ergebnis `none`, `.offen` oder ‚nicht geregelt‘, nie `false`, `.nein` oder 0. Kein
  Umkehrschluss.
* „nur, wenn“ ist notwendig: fehlt es, `ausgeschlossen`; ist es erfüllt, folgt allein noch kein `ja`. Auch sonst nie
  `ja` aus bloß notwendigen Bedingungen. Je ein Satz für beide Richtungen.
* „kann“, „darf“, „insbesondere“ sind keine Pflicht und kein Verbot; Ermessen ist erlaubt, ob das Gericht es übt, ist
  keine Eingabe. Bei ‚insbesondere‘ bleibt der Fall außerhalb der Beispiele offen. „höchstens“, „mindestens“ sind
  Grenzen. Ein Verbot erlaubt nicht das Gegenteil. Ordnungsvorschrift ohne Rechtsfolge ist kein Ausschlussgrund.
* Unbestimmte Begriffe und Ermessen sind `Grundlagen.Wertung.Wertung`, Voreinstellung nur `.offen`, nie `Bool`; nie
  `== .ja` zu `Bool` pressen, wo `.offen` anders ausgehen muss (dann heißt die Funktion `…Festgestellt`). Eine Wertung je
  Merkmal. Feststehendes (Ausschluss, Mangel) schlägt offen; sichere Teile eines Ergebnisses ausgeben.
* Offene Lesarten nicht im Code entscheiden (vorher Materialien lesen): `.offen` oder Eingabe; fest verdrahtet nur als benannte Lesart mit Satz,
  der den Unterschied zeigt.
* Jede Voraussetzung ist Eingabe oder ausgewiesene Annahme; Deckel, Mindestbetrag, Ausnahme wirken. ‚soweit‘ ist ein Teilbetrag. Sinngemäße Anwendung nimmt Voraussetzungen und Ausnahmen mit. Ersetzt ein
  Sonderweg oder eine Vereinbarung etwas, dann nur, was sie dürfen, und mit allen eigenen Voraussetzungen.
* Eine Rechtsfolge verlangt ihren eigenen Tatbestand (je Punkt geprüft, nicht alles oder nichts). Fehlt eine
  Voraussetzung, ist die Folge ausgeschlossen, nicht offen. Pflichten vor einer Entscheidung hängen am Tatbestand, nicht
  am Ergebnis; eine Voraussetzung der Entscheidung in der Sache ist keine dafür, dass entschieden wird.
* Zwei Funktionen beantworten dieselbe Frage nie verschieden (bei mehreren Wegen zur selben Folge ein Satz dazu).
* Entscheidungsbäume: Personenbegriffe in Auswahlantworten mit der Legaldefinition belegen und jedes Ja/Nein gegen alle Absätze des Paragraphen halten. Kundgemachte Werte des Folgejahrs nennen.
* Keine stillen Tatsachen-Voreinstellungen (`Bool := true/false`, `Option … := none`); Unbekanntes ist `Option`
  (`verify/kernlogik.py`; neue Option-Felder in `verify/option_alle.json`).
* Keine Scheinparameter und keine Funktion, die nur ihre Eingabe zurückgibt; ‚unerheblich‘ beweist ein Satz
  `f … true = f … false`. Unmögliche Eingaben (Teil größer als Ganzes) abfangen.
* Eingaben in der kleinsten Einheit, die der Text unterscheidet (Tage, Monate, Cent). Bezugsgrößen (‚ein Viertel
  seiner Mitglieder‘, ‚je Kind‘) sind Eingaben. Rollen je Fall am Text prüfen; Instanz als Eingabe, wo nötig. ‚Nicht zu ermitteln‘ und ‚noch nicht beurteilt‘ sind verschiedene Eingaben.
* Text eines Schlussteils nach einer Aufzählung gilt für alle Glieder (Auszeichnung ansehen, `…/s1`). Hat der Text eine
  Definition, geht sie der Rechtsprechung zur alten Fassung vor. Bei gleichem Tag oder Zeitpunkt eigens entscheiden.
  Ist der Vorrang einer anderen Rechtsordnung offen, ist das ganze Ergebnis offen. Rechnet das Modell anders als der
  Text (andere Formel, Verfahren), braucht es Äquivalenzsatz oder Vergleichsbeispiele. Gleichartige Verordnungen als
  Schema und Instanzen (A 3.2 „Gruppen“).
* **Abwandlung durch andere Gesetze:** Vor dem Modellieren suchen, ob ein anderes Gesetz den Paragraphen ändert („§ N ASVG ist
  so anzuwenden, dass …“; etwa § 7 APG für Jahrgänge ab 1955). Sonst rechnet das Modell für viele Personen falsch. Auch Gesetze suchen, die an den Paragraphen Rechtsfolgen knüpfen (‚in den Fällen des § N‘, etwa § 68 ASGG zu § 362 ASVG).

**Fristen (A 3.2)**

* Nie von Hand: `Grundlagen/Fristende.lean` und vorhandene Bausteine mit Kalender (vor 2000 wie
  `WGG.UebergangBestand.fristBis`), mit Beispiel auf Samstag, Sonntag, Feiertag. Verschiebung vom rechnerisch letzten Tag
  vorwärts, nie nur den Vortag eines Ereignisses prüfen.
* Der Rahmen (AVG, ZPO, ABGB § 903, Art 5 EuFrÜb, AußStrG § 23) ist belegt oder Parameter; § 903 nennt nur Sonntag und
  Feiertag, der Samstag kommt aus Art 5 EuFrÜb. Rückwärts-, Höchst- und Verjährungsfristen nicht still verschieben oder
  still stehen lassen (offen zwischen beiden Enden). Bloßer Zeitablauf ohne Handlung darf stehen bleiben, als Lesart mit
  Gegenlesart.
* Maßgeblicher Tag nach dem Text; je Stichtag ein eigenes Datum; eine Erklärung nach Fristablauf hat ihren eigenen Tag.
  Welches Rechtsmittel unterbricht, ist Eingabe. Vor jeder Säumnisfolge prüfen, ob die Frist überhaupt
  läuft; solange sie läuft, ist nichts versäumt. ‚verlängert sich‘ verkürzt nie. Zählweise als Annahme nennen.
* Einmalige oder wiederkehrende Pflichten als Fälligkeit, nicht als Dauerzustand. Sonderfristen nennt auch die
  Rechtzeitigkeitsfunktion des allgemeinen Teils. An die Fristenunterbrechung 2020
  denken (modellieren oder benennen).

**Zeit und Beträge**

* Geltung und Übergangsrecht: eine Datumsweiche entscheidet; neues Recht nie auf frühere Tage anwenden. ‚Anhängig sind
  oder anhängig werden‘ erfasst laufende Verfahren. ‚In Kraft‘ heißt nicht ‚Beginn eingetreten‘. ‚Nicht in Kraft‘ nur,
  wenn es die Bestimmung nicht gab (der RIS-Geltungsbeginn ist oft nur die älteste Fassung): sonst `offen` oder
  Vorfassung rechnen. Gab es sie nicht, das eigens ausgeben.
* Vorfassungen einzeln und Absatz für Absatz vergleichen; Bekanntes rechnen, Unbelegtes `offen`; vor dem ältesten
  gelesenen Stand keine Antwort. Künftige, schon kundgemachte Fassungen beachten. Verweist das Gesetz für Ausnahmen auf eine Verordnung, diese lesen; sonst `offen`. Verschiebt eine Verordnung ein
  Inkrafttreten, prüfen, welche Paragraphen sie nennt.
* Valorisierte Beträge mit Geltungstag, aus der Kundmachung, nie selbst hochgerechnet (dann Parameter); Grundbetrag und
  geltender Wert getrennt. ‚Nicht gefunden‘ ist nicht ‚gibt es nicht‘.
* Rundung: die Norm steht beim Rundungsschritt; schweigt sie, beide Lesarten rechnen. Wird ein Tatbestand verneint,
  keine Zahl ausgeben, deren Bemessung nicht gerechnet ist.

## 4. Sätze und Beispiele

* Zum Schluss jede Funktion Wort für Wort mit der Stelle vergleichen (Parameter, und/oder, Ausnahmen, Rechtsfolge,
  Schlüssel); im Bericht eine Tabelle Funktion, Stelle, tragende Worte in „…“.
* Je Modul ein nicht-trivialer Satz; Nicht-Leerheit: jeder Ausgang jeder Entscheidungsfunktion kommt in einem Beispiel
  vor, je gesetzlicher Alternative eines.
* Jede Grenze, Frist, Altersgrenze und jeder Geltungsbeginn beidseitig mit dem kleinsten Nachbarwert; ein Betrag in
  einer Formel mit exaktem Ergebnis, das er bestimmt. Je Ausnahme: greift, greift außerhalb nicht, `offen` bleibt.
* Sätze zeigen Rechtsregeln. Name und Docstring sagen nicht mehr als der Beweis (`…_gdw` nur bei Äquivalenz, „nie“ nur
  mit Allquantor, `ja` des Namens richtig herum). Folgerungen bekommen eigene Beweise; reine `rfl`-Sätze heißen
  ‚ausgewiesen‘ und stehen nicht in Modultabelle oder Befund. Satznamen projektweit eindeutig.
* Lean-Kniffe (A 3.2): `decide` rechnet nicht mit `Rat` (ganzzahlig in Bruchteilen rechnen), kein `decide` über große Fallzahlen, kein `omega` mit vielen Divisionen; nie `-/` im
  Kommentar (etwa „EU-/EWR“); Datumssätze mit `decide +kernel`.

## 5. Nachweise und Zitate (A 3.2)

* „…“ nur Normwortlaut; »…« wörtliche Rechtsprechung hinter RS-Nummer oder ECLI in derselben Zeile; ‚…‘ alles andere
  (Materialien, EU-Recht-Umschreibung, Überschriften, eigene Wörter).
* `ris.py judikatur "<Kurz> §N" --gericht Justiz|Vwgh|Vfgh` für die Kernbestimmung jeder Datei (`--text` zählt je
  Treffer ein Abruf). Ohne Treffer auch `--entscheidungstexte`, beim VfGH auch die Langform des
  Kürzels. ‚Nichts gefunden‘ nur mit Gericht, Suchform, Trefferzahl (`--anzahl`, alle Treffer geholt); Ungeprüftes heißt
  ‚nicht abgefragt‘. ‚Kein Höchstgericht hat entschieden‘ erst nach Volltextsuche.
* Jeden Rechtssatz am Text der Entscheidung einordnen: Paragraph, zustimmend oder ablehnend, später verworfen, frühere
  Fassung, anderes Gesetz, Instanz (`RW…`/`RL…`/`RG…` sind zweite Instanz, ein Leitsatz ist kein Rechtssatz). Nur
  anwenden, was im Wortlaut steht, mit seinen Bedingungen; sonst als **Analogie** oder **Lehre** kennzeichnen (anderes Rechtsmittel: Analogie, Eingabe ohne
  Vorgabe). ‚Rechtsprechungssatz‘ heißt nur, was über den Gesetzestext hinausgeht. Beispieldaten nur
  einer Entscheidung zuschreiben, die sie nennt. Fortgeltung alter Sätze belegen.
* Ein Rechtssatz im Kopf, der einer Funktion widerspricht: die Funktion wird offen oder Eingabe.
* Zitate und ECLI aus dem geladenen Datensatz kopieren (Geschäftszahl, Datum prüfen); `tools/zitate.py` am Ende ohne
  `--offline`. Materialien nur gelesen, mit BlgNR, GP und „Zu § …“. Richtlinien nur über `tools/richtlinien.py` mit
  Registereintrag (A 3.2). Keine Platzhalter (`__`, `UNGELESEN`, `ZUORDNEN`).
* Jede zitierte NOR-Nummer, auch Vorfassungen (`historisch`), steht in `stand/`.
* **Spannungen** (A 4.8): Wortlaut und Rechtsprechung oder Materialien gehen belegt auseinander: `###`-Eintrag mit
  **Art** (Ergänzung, Einschränkung, Analogie, Unionsrecht, Höchstgericht, Materialien, Gerichte, Novelle,
  Verwaltungspraxis), **Wortlaut**, **Rechtsprechung**, **Modell**; feststellen, nicht entscheiden. Reine Wortlautfragen als
  Aufzählung unter fettem Satz. Fehler im Gesetzestext selbst: `site/fehler/` (A 4.8a).
* In Code-Schrift nur existierende, eindeutige Deklarationen und Module; Parameter, Felder und Wörter wie `offen`,
  `besteht`, `nichtGeregelt` in Prosa und Spannungen als Text (Link-Prüfung; Ausnahmen `site/code-ohne-api.txt`).
* Doppelt vorkommende Bezeichnungen (Anmerkungs- und Übergangsartikel): Schlüssel mit `@NOR…` (A 3d).
* Fälle: `Faelle/<Name>.lean` mit `# Fall N.M: Titel`, Sachverhalt, Was der Fall zeigt, Normen, Nicht modelliert.
* Keine Namen von Privatpersonen (A 4.12). Offene Rechtsfragen im Bericht nennen; sie werden Issues (A 4.6).

## 6. Fragen, Befunde, Übersichtsseiten

* **Fragen:** `AustrianLawLean/Fragen/<Thema>.lean`, Kopf `# Fragen: <Thema>`, Abschnitte `/-! ## … -/`, 3 bis 6
  Sätze mit `/-- **Frage:** … **Antwort:** … -/` (Beispiel: `Fragen/AntiDoping.lean`). ‚Sie‘-Form, klare Antwort zuerst
  (Ja, Nein oder ‚Das ist offen‘), höchstens fünf kurze Sätze, Alltagssprache mit den Begriffen des Gesetzes, Land
  genannt, nichts über das Modell, keine Geschäftszahlen, auch den Auslandsfall bedenken. Durch den Satz gedeckt (‚immer‘ braucht einen Allsatz, sonst ‚zum Beispiel‘). Neue Datei: Eintrag in `FRAGEN_GRUPPE` in
  `site/build.py`.
* **Befunde** (`site/beitraege/befunde/<Gesetz>.md`, erste Zeile die Überschrift aus `site/befunde.md`): je Paket höchstens drei kurze Aussagesätze ohne Lean-Namen, nicht mit „Ja:“ oder „Nein:“
  beginnend, nur Bewiesenes, mit Bedingungen und Lesart schon beim ersten Lesen.
  Ein Befund sagt etwas über das Recht, nie über das Projekt, seine Listen oder eine Frage aus einem Auftrag.
* **Übersichtsseiten mitziehen** (A 3b/3c): Frist, Altersgrenze, Meldepflicht, Betrag oder Aufbewahrungsdauer, die
  Privatpersonen oder kleine Betriebe im Alltag brauchen (keine Behördenfristen), kommt im selben Paket auf
  `site/fristen.md`, `altersgrenzen.md`, `meldepflichten.md`, `betraege.md`, `aufbewahrung.md`, samt Ausnahmen, mit
  Satz. Der Bericht sagt, was ergänzt wurde oder warum nichts. Nicht in diese Dateien schreiben, sondern je Gesetz
  `site/beitraege/<seite>/<Gesetz>.md`, ein Modul im Übersichtsordner und `verify/beitraege/<seite>/<Gesetz>.json`
  (Form: A 3 „Übersichtsseiten mitziehen“; Vorlage zum Kopieren: `UrhG.md`/`.json` unter `fristen`, dazu
  `Alltagsfristen/UrhG.lean`). Erst nach `integrieren.py` (die Dokumente müssen in `stand/` stehen)
  `python3 verify/test_uebersicht_beitraege.py --summen` für die Prüfsummen, dann ohne Schalter prüfen.
  Beitragsdateien enthalten nur Datenzeilen, keinen Tabellenkopf. Fristen-Beiträge brauchen die genaue ###-Unterüberschrift mit Tabelle; ‚Ab wann‘ hat je
  `Beginn`-Wert festen Wortlaut. Nach jeder Textänderung an einem Beitrag die Prüfsumme nachziehen.
  Links ab Wurzel; Fragenseiten-Namen aus der ganzen Überschrift.
* Neues Gesetz: Gesetzesseite (`site/gesetze/liste.json`, `gesetze_gliederung.py abholen`, A 3 „Gesetzesseiten“) und
  `THEMA_GESETZ` in `site/build.py`. Neue ZPO- oder StPO-Module ändern die Verweisdiagramme (A 3d, 3.3).
* Entscheidungsbäume: jeden Kasten und jede Frage Wort für Wort mit dem Normtext vergleichen, nicht nur mit dem Modell; nach der Versicherung oder dem Vertrag fragen, nicht nach der Person.

## 7. Stand, Prüfen, Abgeben

1. `python3 tools/integrieren.py --eintraege <Module>`, dann `python3 tools/ris.py stand --hash-nachtragen --gesetz
   <Kurz>`, dann `python3 tools/module_erzeugen.py`. Fremde Dateien in `stand/`, die dabei nur neue Indizes bekommen, zurücksetzen.
   Erzeugtes und `stand/` nie von Hand ändern (Ausnahme: ein aufgehobener Paragraph ohne Normtext bekommt dort eine `notiz`). Doppelt vergebene
   Paragraphennummern (`verify/test_ris.py`) im Bericht nennen.
2. Während der Arbeit: `tools/begrenzt.sh lake build <Module> --wfail` (nur eigene und direkte Aufrufer),
   `python3 tools/zitate.py <Module>`, `tools/stellen.py --streng <Module>` (0 Warnungen), `tools/hinweise.py <Module>`,
   `tools/hinweise.py --nur-fehler` (ganzes Repo, 0 Fehler).
3. `python3 tools/mutiere.py <neue Module> --mut <Verzeichnis>`: jeder Überlebende, jeder Satz ohne Mutanten und jede
   Definition ohne Killer wird durch einen Satz getötet oder begründet, das Ergebnis steht im Modul.
4. `bash verify/check_sources.sh` und `python3 verify/zitate_gate.py`, `test_ris.py`, `test_gesetze.py`,
   `test_rechtsprechung.py`, `hash_gate.py`, `kernlogik.py`, `test_uebersicht_*.py`. Links ohne Seitenbau (nach dem Bau):
   `lake env lean --run verify/ApiIndex.lean > api.tsv && python3 site/build.py --check-only --api-index api.tsv`
   (Datei nicht ins Repo).
5. **Vor dem Review:** `python3 tools/vorpruefung.py --gegen main`; Hinweise beheben oder begründen.
6. Ergebnisse, die sich an veröffentlichten Modulen ändern: Zeile in `CORRECTIONS.md` und im Bericht (Modul/Norm,
   vorher, nachher, Bestimmung). Vor Commit bzw. Pull Request gilt A 3.3 und [CONTRIBUTING.md](CONTRIBUTING.md);
   Commit-Nachricht deutsch.

**Bericht** kurz: Commit, Bestimmungen, nicht Modelliertes mit Grund, Wortvergleich, Mutation, Rechtsprechung
(gelesen, nicht abgefragt), geänderte Ergebnisse und Signaturen, Übersichtsseiten, Offenes. Grün heißt: endete mit „OK“;
nichts behaupten, was der Code nicht rechnet.
