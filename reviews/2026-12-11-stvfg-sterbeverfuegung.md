# Semantisches Review vom 11. Dezember 2026: StVfG (Sterbeverfügungsgesetz): Errichtung, Wirksamkeit, Fragen

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` (Abschnitt 3) und `PAKET.md` („Was du lieferst“, „Häufige Fehler“). Gegenstand: Commit `9791db4` (Branch `fleet/stvfg-sterbeverfuegung`, Bereich `HEAD~1..HEAD`) mit drei neuen Dateien: `AustrianLawLean/StVfG/Errichtung.lean` (364 Zeilen), `AustrianLawLean/StVfG/Wirksamkeit.lean` (389 Zeilen) und `AustrianLawLean/Fragen/Sterbeverfuegung.lean` (65 Zeilen). Kein `sorry`, kein `axiom`, kein `native_decide`, kein `#exit`. Bestehender Code ist nicht geändert. Das Review ändert keine Datei außer diesem Bericht und macht keinen Commit.

## Gesamturteil: übernehmen mit Korrekturen

Die Wortlaute stimmen mit dem RIS (alle acht zitierten Paragraphen, dazu drei historische Fassungen). Die VfGH-Entscheidung G 229/2023 ist richtig und wörtlich wiedergegeben, ebenso die Materialien, soweit ich sie lesen konnte. Die Ergebnistypen sind ehrlich: Es gibt eigene Ausgänge für „Wertung offen“ und „nur fristgerecht“, kein Bool-Feld hat eine Voreinstellung, und die Wertungen des § 6 sind `Wertung`. Die Ungleichungsrichtungen stimmen, und fast jede Grenze ist beidseitig abgesichert.

Ein Fund betrifft den Code: `Errichtung.pruefe` prüft nicht, ob die Aufklärungen der Errichtung vorangehen (§ 7 Abs 1 „voranzugehen“). Eine zweite Aufklärung oder eine Aufklärung über die Behandlungsalternativen **nach** der Errichtung ergibt `zulaessigImModell`. Die übrigen Funde betreffen Prosa, Kennzeichnung und Grenzen.

Funde nach Schwere: **hoch 0, mittel 1, niedrig 7**. Nach den Klassen des Skills: Klasse 1 (verdrehte Ungleichung, falsche Rundung): 0; Klasse 2 (Widerspruch zwischen Recht und Modell): 1 (Fund 1); Klasse 3 (überzogene Behauptung, nicht mitbewiesen): 4 (Funde 2 bis 4 und 7); Klasse 4 (Unschärfe, Grenzen, Kennzeichnung): 3 (Funde 5, 6 und 8).

## Werkzeuge und Quellen

* **RIS-Normtexte** (über das Gate, `tools/ris.py "Sterbeverfügungsgesetz" § …`, Fassung vom 11. 12. 2026). Gelesen: § 1 (`NOR40279539`), § 3 (`NOR40240921`, Z 8), § 6 (`NOR40279540`), § 7 (`NOR40240925`), § 8 (`NOR40279541`), § 8a (`NOR40279545`), § 10 (`NOR40279543`), § 11 (`NOR40240929`) und § 14 (`NOR40279544`). Jedes `„…“`-Zitat in beiden Modulköpfen habe ich von Hand mit dem Text verglichen: alle gefunden. Das „abgeben“ in § 11 Abs 3 steht so im RIS.
* **Historische Fassungen:**
  * § 8 am 29. 7. 2026: `NOR40240926`, alter dritter Satz, kein fünfter Satz. Damit ist bestätigt, dass die Novelle erst ab dem 30. 7. 2026 gilt (`inkrafttretenNovelle`).
  * § 10 am 1. 7. 2026: `NOR40267600`, ohne Jahresfrist.
  * § 10 am 31. 5. 2026: `NOR40240928`, Stammfassung mit Jahresfrist.

  Alle drei Wortlaute stimmen mit den Köpfen.
* **Rechtsprechung:** `ris.py judikatur --suchworte "Sterbeverfügungsgesetz" --gericht Vfgh --text` lieferte einen Treffer, den Rechtssatz zu G 229/2023 ua vom 12. 12. 2024. Wörtlich bestätigt sind:
  * die Aufhebung „, sowie nach Ablauf eines Jahres nach ihrer Errichtung“ mit „Inkrafttreten dieser Aufhebung mit Ablauf des 31.05.2026“;
  * die Abweisung der Anträge zu „§6 Abs3, §7 und §8 Abs1“;
  * die Zitate zur Wartefrist („grundsätzliche Anordnung einer "Wartefrist"“, „trägt Einzelfällen Rechnung“), zur palliativmedizinischen Qualifikation, zu „(nur) insoweit Bedeutung“, „nicht sachlich gerechtfertigt …“ und „offensteht, die Wirksamkeitsdauer … mit einem Jahr zu begrenzen“.
* **Materialien** (parlament.gv.at, sparsam abgerufen):
  * **ErläutRV 525 d.B.:** Bestätigt sind das Beispiel 5. 1. 2026 / 22. 12. 2026 / 6. 1. 2027 / 5. 1. 2031 / 4. 1. 2032, die Gültigkeitsdauer der Erneuerung ab „dem Datum der Erneuerung“, „Der Ausstellungszeitpunkt wird daher mit dem Tag der Überprüfung der Voraussetzungen zusammenfallen müssen“, die Erneuerung vor einer ärztlichen Person „erst ab 1. Jänner 2027“ und zu § 14 „davor ausgestellte Bestätigungen sollen für ihren Gültigkeitszeitraum von einem Jahr weiterhin hinreichend für die Errichtung einer Sterbeverfügung sein“ (siehe Fund 7).
  * **AB 567 d.B.:** Bestätigt sind „soll auch auf die Zeit zwischen der ärztlichen Aufkläung und der Errichtung der Sterbeverfügung übertragen werden“ (Schreibfehler im Original) und „dass eine Sterbeverfügung auch kurz vor dem Ablauf ihrer Wirksamkeit erneuert werden kann“. Den 1. Jänner 2027 nennt der Berichtstext nicht (siehe Hinweis 1).
* **Lean:** Eine Testdatei unter `paket/tmp-review/` mit `#eval` (`tools/begrenzt.sh lake env lean -M 2048`), danach gelöscht. Die gebauten `.olean` beider Module lagen vor. Ich habe nicht die ganze Bibliothek gebaut und nicht `ris.py stand` laufen lassen.
* **Code:** alle drei Dateien ganz gelesen, dazu `Grundlagen/Datum.lean` (`le`, `lt`, `toTag`, `plusMonate`, `plusJahre`, `tageImMonat`) und `Grundlagen/Wertung.lean` (`und`).

## Funde

### Klasse 2 (mittel)

1. **`StVfG/Errichtung.lean:151–179, 218–228` (`Errichtungsfall`, `pruefe`): Die zeitliche Reihenfolge der Aufklärungen wird nicht geprüft. Eine zweite Aufklärung oder eine Aufklärung über die Behandlungsalternativen nach der Errichtung ergibt `zulaessigImModell`. Schwere: mittel.**
   * **Was falsch ist:** `pruefe` vergleicht die Errichtung nur mit `ersteAufklaerung` (Wartefrist), mit `zweiteAufklaerung` (`innerhalbEinesJahres` prüft nur `errichtung ≤ zweite + 1 Jahr`) und mit `behandlungsaufklaerung` (`fuenfJahresgrenzeEingehalten` prüft nur `errichtung ≤ Aufklärung + 5 Jahre`). Keine dieser Prüfungen verlangt, dass die zweite Aufklärung oder die Aufklärung über die Behandlungsalternativen **vor** der Errichtung liegt. Ein Tag nach der Errichtung erfüllt beide Bedingungen sogar trivial. Das Feld `zweiAerztlichePersonen : Bool` sagt nichts über die Zeit, und der Dateikopf nennt die Reihenfolge weder als Annahme noch unter „Nicht modelliert“.
   * **Beleg (RIS):** § 7 Abs 1: „Der Errichtung einer Sterbeverfügung hat eine Aufklärung durch zwei ärztliche Personen **voranzugehen** …“. § 8 Abs 1 fünfter Satz: „innerhalb von fünf Jahren **nach** der ärztlichen Aufklärung über die Behandlungsalternativen errichtet werden“.
   * **Gegenbeispiele** (`#eval` nachgerechnet): `pruefe .tagGleicherBenennung { beispiel ⟨2027, 2, 1⟩ with zweiteAufklaerung := ⟨2027, 3, 1⟩ }` ergibt `zulaessigImModell`, obwohl die zweite Aufklärung erst einen Monat nach der Errichtung stattfindet. Ebenso `{ beispiel ⟨2027, 2, 1⟩ with behandlungsaufklaerung := ⟨2030, 3, 1⟩ }`: `zulaessigImModell`. Die Fünfjahresgrenze greift also nie, wenn der Aufrufer ein späteres Datum einträgt.
   * **Zusätzlich offen:** § 7 Abs 3 sagt, „nicht jede ärztliche Person [muss] über sämtliche in Abs. 2 angeführten Inhalte aufklären“. Klären beide über die Behandlungsalternativen auf, ist offen, ab welcher Aufklärung die fünf Jahre laufen. Der AB sagt dazu nichts. Das Modell nimmt ein vom Aufrufer geliefertes Datum, ohne das als Lesart zu nennen.
   * **Vorschlag:** In `pruefe` vor der Wartefrist prüfen: `Datum.le f.ersteAufklaerung f.zweiteAufklaerung && Datum.le f.zweiteAufklaerung f.errichtung && Datum.le f.behandlungsaufklaerung f.errichtung`. Andernfalls `.aufklaerungUnvollstaendig` oder ein eigener Ausgang wie `aufklaerungNichtVorangegangen`. Dazu Grenzsätze (zweite Aufklärung am Tag der Errichtung, am Tag danach) und einen Satz „`pruefe l f = .zulaessigImModell → Datum.le f.zweiteAufklaerung f.errichtung`“. Wer das nicht im Code will, schreibt es mindestens als Annahme (4) in den Kopf. Die Lesart zur Behandlungsaufklärung (frühere oder spätere, wenn beide aufklären) in Annahme (3) nennen.

### Klasse 3 (niedrig)

2. **`StVfG/Wirksamkeit.lean:71–73, 77–80` (Befunde): Zwei Befunde sagen mehr als ihre Sätze. Schwere: niedrig.**
   * **„Lückenlos bei rechtzeitiger Erneuerung (`rechtzeitig_lueckenlos`)“** sagt: „ist die Sterbeverfügung an jedem Tag von der Errichtung bis zum Ende der erneuerten Wirksamkeit wirksam (ohne Widerruf)“. Der Satz (Z. 262–269) trägt die Hypothese `hf : fassungAm d = .novelle2026`, gilt also nur an Tagen ab dem 30. 7. 2026, und er gilt nur für **eine** Erneuerung (`⟨e, [r], none⟩`). Der Docstring nennt die Bedingung („wenn an diesem Tag die Novelle gilt“), der Befund nicht. In der Sache stimmt die Aussage auch für Tage vor der Novelle, wenn die Erneuerung fristgerecht ist: Dann liegt `r ≥ 30. 7. 2026`, also `e ≥ 30. 7. 2025`, und die Stammfassung deckt den Tag ohnehin. Das ist aber nicht bewiesen.
   * **„Erneuerbar bleiben beide (fünf Jahre ab Errichtung)“** (Z. 80) über die Verfügungen vom 29. 7. 2025 und 30. 7. 2025: `altverfuegung_uebergang` enthält keine `pruefeErneuerung`-Aussage. Nur `frage_altverfuegung` zeigt eine Erneuerung, und zwar für den 15. 7. 2025.
   * **Vorschlag:** Den Befund um „an Tagen, an denen die Novelle gilt, für eine Erneuerung“ ergänzen, oder den Satz auf eine Liste fristgerechter Erneuerungen und alle Tage verallgemeinern. In `altverfuegung_uebergang` die beiden `pruefeErneuerung`-Konjunkte ergänzen (etwa 29. 7. 2030 fristgerecht, 30. 7. 2030 nicht mehr).

3. **`StVfG/Errichtung.lean:74–76, 238–246` (`lesarten_ein_tag`), dazu `232–236` (`terminal_nie_strenger`): Ein Satz zeigt nicht, was Befund und Docstring sagen, und zwei Sätze, die nur Definitionen entfalten, sind nicht als *ausgewiesen* markiert. Schwere: niedrig.**
   * **Was der Satz zeigt:** Befund und Docstring sagen, „die Lesarten liegen genau einen Tag auseinander“ und „umgekehrt ist sie es nach `nachFristablauf` am Tag nach jedem Tag, an dem sie nach `tagGleicherBenennung` abgelaufen ist“. Das zweite Konjunkt lautet aber `wartefristAbgelaufen .tagGleicherBenennung t a e = true ↔ a.toTag + wartetage t < e.toTag + 1`. Es erwähnt `.nachFristablauf` gar nicht. Es ist nur die Umformung `x ≤ y ↔ x < y + 1` der Definition. Die Verbindung zum Folgetag (ein Datum mit `toTag = e.toTag + 1`) muss der Leser selbst herstellen. Damit ist auch der Verweis in `lesarten_verschieden` („`lesarten_ein_tag` zeigt, dass es nur dieser eine Tag ist“) nicht gedeckt: Dass die Lesarten genau dann verschieden ausgehen, wenn `a.toTag + w = e.toTag`, steht in keinem Satz.
   * **`terminal_nie_strenger`** ist inhaltlich `14 ≤ 84` und folgt unmittelbar aus `wartetage`. Nach `PAKET.md` („Sätze, die nur eine Definition entfalten“) heißt so ein Satz im Docstring *ausgewiesen*, damit niemand ihn für einen Befund über das Recht hält.
   * **Vorschlag:** Das zweite Konjunkt als Aussage über beide Lesarten formulieren, etwa `(wartefristAbgelaufen .tagGleicherBenennung t a e = true ∧ wartefristAbgelaufen .nachFristablauf t a e = false) ↔ a.toTag + wartetage t = e.toTag`. Beide Sätze im Docstring als *ausgewiesen* kennzeichnen.

4. **`StVfG/Wirksamkeit.lean:66–70, 242–247` (`fruehe_erneuerung_nie_laenger`): „Früh erneuern bringt kein volles Jahr“ ist nicht bewiesen. Schwere: niedrig.**
   * **Was der Satz zeigt:** `Datum.le r ende = true → Datum.le (jahresende r) (jahresende ende) = true`, also „endet nie später“. Die Richtung stimmt.
   * **Was die Prosa behauptet:** Docstring und Befundtitel („Wer früh erneuert, gewinnt kein volles Jahr“) behaupten eine **echte** Verkürzung. Das ist eine strenge Aussage und folgt aus `≤` nicht. Für `r = ende` erfüllt der Satz seine Hypothese, und die Erneuerung gilt dann ein volles Jahr (vom Tag nach `ende` bis `jahresende ende`). Gezeigt ist die Verkürzung nur am Beispiel der Materialien (`beispiel_materialien`).
   * **Vorschlag:** Einen strengen Satz ergänzen (`Datum.lt r ende = true → Datum.lt (jahresende r) (jahresende ende) = true`, mit Gültigkeit der Daten und ohne den 29. Februar als Ende, wegen der Klemmregel in `plusJahre`). Sonst die Prosa auf „nie länger als bei Erneuerung am letzten Tag; im Beispiel der Materialien 14 Tage kürzer“ zurücknehmen.

5. **`StVfG/Errichtung.lean:86–88` (Annahme 1), `113–131`, sowie `Fragen/Sterbeverfuegung.lean:409–410`: Ab wann die zwei Wochen laufen, ist eine Lesart, aber nicht als solche genannt. Schwere: niedrig.**
   * **Was fehlt:** § 8 Abs 1 zweiter Satz sagt nur „so ist eine Errichtung **nach zwei Wochen** zulässig“, ohne Bezugspunkt. Das Modell zählt die 14 Tage ab der ersten Aufklärung (`wartefristAbgelaufen` mit `ersteAufklaerung`). Nicht gesagt wird auch, ob die Bestätigung der terminalen Phase vor einem bestimmten Tag vorliegen muss: `terminalBestaetigt` ist ein Bool ohne Datum. Eine Bestätigung zehn Wochen nach der ersten Aufklärung ließe die Errichtung im Modell sofort zu. Annahme 1 sagt nur „ebenso für zwei Wochen (14 Tage)“, und die Frage nennt „ab 16. November 2026“ ohne Vorbehalt.
   * **Beleg für die Lesart des Modells:** Der VfGH-Rechtssatz (G 229/2023) spricht von der Wartefrist von zwölf Wochen, die „auf zwei Wochen verkürzt ist“. Das stützt denselben Bezugspunkt.
   * **Vorschlag:** In Annahme 1 ausdrücklich sagen: „Die zwei Wochen laufen wie die zwölf ab der ersten Aufklärung (Lesart; VfGH G 229/2023: ‚auf zwei Wochen verkürzt‘). Wann die Bestätigung der terminalen Phase vorliegt, prüft das Modell nicht.“ Unter „Nicht modelliert“ den Zeitpunkt der Bestätigung nennen.

### Klasse 4 (niedrig)

6. **`StVfG/Wirksamkeit.lean:87–95, 221–228` (`pruefeErneuerung`): Der Anlass der Erneuerung („wegen (drohenden) Ablaufs der Wirksamkeit oder nach Widerruf“) ist weder modelliert noch unter „Nicht modelliert“ genannt. Schwere: niedrig.**
   * **Beleg (RIS):** § 8a Abs 1: „Eine Sterbeverfügung kann wegen (drohenden) Ablaufs der Wirksamkeit oder nach Widerruf innerhalb von fünf Jahren ab ihrer Errichtung schriftlich erneuert werden.“ AB 567 d.B.: „dass eine Sterbeverfügung auch kurz vor dem Ablauf ihrer Wirksamkeit erneuert werden kann“.
   * **Gegenbeispiel** (`#eval`): `pruefeErneuerung ⟨2026, 8, 1⟩ ⟨2026, 8, 2⟩ ⟨2026, 8, 2⟩ false` ergibt `fristgerecht`, eine Erneuerung einen Tag nach der Errichtung. Ob da ein Ablauf „droht“, ist eine Wertung. „`fristgerecht` heißt nur: Die Fristen sind eingehalten“ (Docstring) ist ehrlich, aber der Kopf sollte die fehlende Voraussetzung nennen.
   * **Vorschlag:** Unter „Nicht modelliert“ ergänzen: „Anlass der Erneuerung (drohender Ablauf oder Widerruf, § 8a Abs 1 erster Satz): eine Wertung, die das Modell nicht prüft; `fristgerecht` sagt darüber nichts.“ Optional einen Parameter `anlass : Wertung` mit Offen-Ausgang einführen.

7. **`StVfG/Wirksamkeit.lean:381–382` (`erneuerung_grenzen`, letztes Konjunkt): Eine Erneuerung mit einer Bestätigung von vor der Novelle wird als `fristgerecht` bestätigt, obwohl das Übergangsrecht dafür offen ist. Schwere: niedrig.**
   * **Was der Satz zeigt:** Die Erneuerung am 30. 7. 2026 mit einer Bestätigung vom **1. 7. 2026** ergibt `fristgerecht`. Mit `#eval` geht das auch mit einer Bestätigung vom 30. 7. 2025.
   * **Beleg (RIS):** § 14 Abs 2: „§ 8 Abs. 1 dritter und vierter Satz gilt für Bestätigungen, die nach diesem Zeitpunkt ausgestellt werden.“ § 8a Abs 1 verlangt „die Bestätigung einer ärztlichen Person nach § 8 Abs. 1 dritter Satz“. Die ErläutRV erklären ältere Bestätigungen nur „für die **Errichtung** einer Sterbeverfügung“ weiter für hinreichend, nicht für die Erneuerung.
   * **Was fehlt:** `Errichtung.lean` nennt die Übergangsregel für ältere Bestätigungen unter „Nicht modelliert“, `Wirksamkeit.lean` nicht. Der Grenzsatz verwendet ausgerechnet so eine Bestätigung. Weil `fristgerecht` nur die Fristen meint, ist das kein Widerspruch im Code. Das Beispiel legt aber eine offene Frage stillschweigend fest.
   * **Vorschlag:** Im Grenzsatz eine Bestätigung vom 30. 7. 2026 verwenden. Unter „Nicht modelliert“ von `Wirksamkeit.lean` ergänzen: „Ob eine vor dem 30. 7. 2026 ausgestellte Bestätigung (alter dritter Satz) für eine Erneuerung genügt; die ErläutRV nennen nur die Errichtung.“ Wenn die Frage nicht zu entscheiden ist, ein Issue anlegen (siehe unten).

8. **`StVfG/Wirksamkeit.lean:92–94, 194–198, 271–286, 343–353`: Die Grenze von Annahme 4 und zwei Ausgänge von `aerztlichePersonen` sind nicht abgesichert. Schwere: niedrig.**
   * **Annahme 4:** „eine Verfügung, deren Jahr schon vor dem 1. 6. 2026 abgelaufen war, lebt dadurch nicht wieder auf“. Umgesetzt ist das durch `Datum.le letzterTagStammfassung (jahresende sv.errichtung)`. Der Grenzfall ist die Verfügung vom **31. 5. 2025**: Ihr Jahr endet „mit Ablauf“ des 31. 5. 2026, also im selben Augenblick, in dem die Aufhebung wirksam wird („Inkrafttreten dieser Aufhebung mit Ablauf des 31.05.2026“). Das Modell lässt sie weiter gelten (`#eval`: 31. 5. 2025 ergibt `true` am 15. 6. 2026, 30. 5. 2025 ergibt `false`). Das ist eine vertretbare, aber eigene Lesart. Sie steht nicht in Annahme 4, und kein Satz sichert die Grenze ab (`altverfuegung_uebergang` prüft nur den 1. 3. 2025, weit weg von der Grenze). Nach `PAKET.md` („Grenzen beidseitig absichern“) fehlen die Sätze für den 31. 5. 2025 und den 30. 5. 2025.
   * **`aerztlichePersonen`:** Die Ausgänge `none` (`.nachAufhebung`) und `some 2` unter `.novelle2026` (nach fünf Jahren) erreicht kein Beispiel (`#eval`: `(some 2, none)`). Auch die Grenze `d = plusJahre e 5` gegen den Tag danach fehlt.
   * **Hinweis zur Darstellung:** Der Befund „Drei Fassungen, ein abrupter Übergang“ zeigt mit dem 29. 7. 2025 eine Verfügung, deren Jahr ohnehin am 29. 7. 2026 endet. Den Sprung zeigt erst eine Verfügung wie die vom 15. 7. 2025 (`frage_altverfuegung`): im Modell vom 16. bis 29. 7. 2026 wirksam, obwohl ihr Jahr abgelaufen ist, und ab dem 30. 7. 2026 nicht mehr. Kein Fehler, aber das bessere Beispiel für den Befund.
   * **Vorschlag:** Annahme 4 um „ein Jahr, das mit Ablauf des 31. 5. 2026 endet, gilt als nicht abgelaufen (Lesart)“ ergänzen und einen Grenzsatz für den 31. 5. 2025 und den 30. 5. 2025 anfügen. Für `aerztlichePersonen` ein Beispiel je Ausgang und die Fünfjahresgrenze beidseitig.

## Hinweise (keine Funde)

1. **`Wirksamkeit.lean:60–61`:** „Die Regierungsvorlage **und der Ausschussbericht** nennen … den 1. Jänner 2027“. Für die ErläutRV bestätigt („erst ab 1. Jänner 2027 zulässig sein“). Im Text des AB 567 d.B. steht „2027“ nicht. Der angeschlossene Gesetzentwurf (Anlage) war mir nicht zugänglich, deshalb habe ich den Teil zum AB nicht verifiziert. Bitte die Fundstelle (Anlage zum AB oder Abänderungsantrag im Plenum) nennen oder den Satz auf die RV beschränken.
2. **Integration:** Der Commit enthält nur die drei Lean-Dateien. `AustrianLawLean.lean` (Importe), `stand.json`, `site/module.md`, `site/befunde.md` und `PLAN.md` enthalten noch nichts zum StVfG (grep ohne Treffer). Nach `AGENTS.md` 4.3 macht das der Hauptagent. Für ein neues Gesetzesverzeichnis braucht es einen Eintrag in `THEMA_GESETZ` (`site/build.py`) und für die Fragen eine Gruppe.
3. **Spannung (zur Erwägung):** Die Abweichung des kundgemachten Datums (1. 2. 2027) von den Materialien (1. 1. 2027) ist im Kopf unter `## Materialien` sauber vermerkt. Ob sie als `## Spannungen` (Art: Materialien) auf die Seite gehört, entscheidet der Hauptagent. Wahrscheinlich ist es nur eine Änderung im Plenum, keine echte Spannung.

## Geprüft und richtig

* **Wortlaute:** alle Zitate in beiden Köpfen (§ 1 Abs 2, § 3 Z 8, § 6 Abs 1 bis 3, § 7 Abs 1, § 8 Abs 1 alt und neu, § 8a Abs 1 und 2, § 10 Abs 2 in drei Fassungen, § 11 Abs 1 und 3, § 14 Abs 2). Ebenso die Dokumentnummern und der Beginn der Novellenfassung am 30. 7. 2026 (am 29. 7. 2026 liefert das RIS noch `NOR40240926`).
* **Rechtsprechung:** Alle VfGH-Zitate stehen im Rechtssatz `JFR_20241212_23G00229_01`. Die palliativmedizinische Qualifikation ist richtig als „über den Wortlaut hinaus“ gekennzeichnet, `vfgh_vorgabe_erneuerung` richtig als *ausgewiesen*. Die Judikatur-Abfrage für die Kernbestimmung ist mit Suchworten belegt.
* **Operatoren und Grenzen:**
  * Wartefrist 83/84 Tage und 84/85 Tage je Lesart (`wartefrist_grenze_regel`), terminal 13/14 Tage.
  * Jahresgrenze 9./10. 11. 2027, Bestätigung 1./2. 11. 2028, Fünfjahresgrenze 2./3. 11. 2031.
  * Stichtag der Fünfjahresgrenze 29./30. 7. 2026 (`fuenf_jahre_nicht_rueckwirkend`, entspricht § 14 Abs 2 „nach diesem Zeitpunkt errichtet“).
  * Stammfassung 1./2. 3. 2026, Fassungswechsel 31. 5./1. 6. und 29./30. 7. 2026.
  * Erneuerung 5./6. 1. 2031 (Materialien), Bestätigung 1./2. 12. 2027, ärztliche Person 31. 1./1. 2. 2027 (§ 14 Abs 2 RIS), Novelle 29./30. 7. 2026.

  Jede Grenze ist beidseitig mit dem kleinsten Schritt (ein Tag) abgesichert, außer den in Fund 8 genannten.
* **Richtungen:**
  * `terminal_nie_strenger`: abgelaufen bei 84 Tagen, also auch bei 14.
  * `fruehe_erneuerung_nie_laenger`: endet nie später.
  * `hoechstens_sechs_jahre`: Ende ≤ Jahresende des fünften Jahrestags; der Name ist grob, der Docstring genau.
  * Mit Zahlen in beide Richtungen nachgerechnet: Beispiel der Materialien und 29. Februar (`jahresende ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩`, Klemmregel wie § 902 Abs 2 ABGB, als Analogie gekennzeichnet).
* **Ehrliche Ergebnistypen:**
  * `Errichtung.Ergebnis` hat `wertungOffen` und heißt nur „`zulaessigImModell`“; `offen_nie_zulaessig` beweist, dass eine offene Wertung nie zulässig wird.
  * `ErneuerungsErgebnis.fristgerecht` sagt nur „Fristen eingehalten“.
  * `abgabeZulaessig` gibt ohne Wirksamkeit nie `true` (`ohne_wirksamkeit_keine_abgabe`, *ausgewiesen*).
  * Keine Struktur-Voreinstellungen, keine `Bool := true`.
* **Verdeckte Zweige:** Die `if`-Kette in `pruefe` verdeckt keinen Beispielfall. Jeder Konstruktor von `Ergebnis`, `ErneuerungsErgebnis` und `Fassung` wird erreicht (`alle_ausgaenge`, Grenzsätze). `fuenf_jahre_ohne_ausweg` und `ohne_bestaetigung_nach_einem_jahr` haben Nicht-Leerheits-Beispiele (`annahmen_erfuellbar`).
* **§ 14 Abs 2:** Rückwirkung von § 10 Abs 2 und § 8a auf ältere Verfügungen. Die ErläutRV stützen das Modell ausdrücklich („dass die in § 10 Abs. 2 wieder in Kraft gesetzte einjährige Frist auch für Sterbeverfügungen gilt, die vor dem Inkrafttreten der Novelle errichtet wurden“).
* **Widerruf** (Annahme 3): Ein Widerruf beendet jede frühere Errichtung oder Erneuerung, eine spätere wirkt wieder. `widerruf_und_erneuerung` zeigt beide Seiten.
* **Fragen:** Alle vier beginnen mit „Nein“, die Fachbegriffe stimmen („Wartefrist“, „Erneuerung“, „terminale Phase“), und die Antworten decken sich mit den Sätzen. In `frage_wartefrist` sind beide Lesarten genannt, in `frage_altverfuegung` ist das „Jahr am 15. Juli 2026 abgelaufen“, die Wirkung tritt erst am 30. 7. 2026 ein. Das ist richtig, weil gefragt ist, ob die Verfügung im August wirksam ist. Format: eine Leerzeile zwischen den Fragen, keine Aufzählungen.
* **Kopf:** „Keine Rechtsauskunft. Siehe README.“ steht in allen drei Dateien. Es gibt die Abschnitte `## Rechtsprechung`, `## Materialien`, `## Befunde`, Annahmen als Lesarten und `## Nicht modelliert`. Es kommen keine Namen von Privatpersonen vor, und es gibt kein `-/` in Kommentaren.

## Issue-Kandidaten

1. **Genügt für eine Erneuerung nach § 8a eine ärztliche Bestätigung, die vor dem Inkrafttreten der StVfG-Novelle 2026 ausgestellt wurde?** (§ 14 Abs 2 zweiter Satz; die ErläutRV nennen nur die Errichtung.) Datei `StVfG/Wirksamkeit.lean`, `pruefeErneuerung` und `erneuerung_grenzen`. Erst nach einer Websuche (Erlass des BMJ oder BMSGPK, Literatur) anlegen.
2. **Von welcher Aufklärung laufen die fünf Jahre des § 8 Abs 1 fünfter Satz, wenn beide ärztlichen Personen über die Behandlungsalternativen aufgeklärt haben?** Datei `StVfG/Errichtung.lean`, `Errichtungsfall.behandlungsaufklaerung`.

Keine Rechtsauskunft; das Projekt ist inoffiziell.

## Erledigung

| Fund | Was geändert ist |
|---|---|
| 1 (mittel) | `Errichtung.reihenfolgeEingehalten` (erste ≤ zweite ≤ Errichtung, Behandlungsaufklärung ≤ Errichtung) mit neuem Ausgang `aufklaerungNichtVorangegangen` in `pruefe`; Satz `zulaessig_nur_nach_aufklaerung`, Grenzen `reihenfolge_grenze` (zweite Aufklärung am Tag der Errichtung genügt, am Tag danach nicht). Annahme (3) nennt die Reihenfolge und die offene Frage, ab welcher Aufklärung die fünf Jahre laufen, wenn beide über die Behandlungsalternativen aufklären. |
| 2 | Befund „Lückenlos“ nennt jetzt die Bedingungen (eine Erneuerung, Tage ab 30. 7. 2026). „Erneuerbar bleiben beide“ ersetzt durch eine bewiesene Aussage: `altverfuegung_uebergang` enthält jetzt `pruefeErneuerung` für 29. 7. 2030 (fristgerecht) und 30. 7. 2030 (`fuenfJahreVerstrichen`). |
| 3 | `lesarten_ein_tag` sagt jetzt: Die Lesarten gehen genau dann verschieden aus, wenn `a.toTag + wartetage t = e.toTag`. Dieser Satz und `terminal_nie_strenger` sind als *ausgewiesen* markiert. |
| 4 | Prosa zurückgenommen: „nie länger als eine Erneuerung am letzten Tag; im Beispiel der Materialien 14 Tage kürzer“. Der Docstring nennt die Klemmregel am 29. Februar, wegen der ein strenger Satz allgemein nicht gilt. |
| 5 | Annahme (4) in `Errichtung.lean`: Die zwei Wochen laufen ab der ersten Aufklärung (Lesart, gestützt auf den VfGH „auf zwei Wochen verkürzt“). Die erste Frage nennt das. |
| 6 | Unter „Nicht modelliert“ in `Wirksamkeit.lean`: der Anlass der Erneuerung als Wertung; `pruefeErneuerung` prüft nur Fristen. |
| 7 | Neuer Ausgang `bestaetigungVorNovelleOffen`: Eine Bestätigung von vor dem 30. 7. 2026 lässt das Modell offen; `erneuerung_grenzen` zeigt 29. 7. 2026 (offen) und 30. 7. 2026 (fristgerecht). Unter „Nicht modelliert“ beschrieben; im PR als offener Punkt genannt (Issue-Kandidat 1). |
| 8 | `aufhebung_grenze` (errichtet 31. 5. 2025 im Juni 2026 wirksam, 30. 5. 2025 nicht) und `aerztliche_personen_beispiele` (some 1, some 2, none). |
| Hinweis 1 | Der Satz nennt jetzt nur die Erläuterungen der Regierungsvorlage für den 1. Jänner 2027. |
| Hinweis 2 | Integration im letzten Commit (`Integration: stvfg-sterbeverfuegung`). |
| Hinweis 3 | Keine Spannung eingetragen: Die Abweichung ist eine Änderung im Gesetzgebungsverfahren, kein Widerspruch zwischen Wortlaut und Rechtsprechung. |
