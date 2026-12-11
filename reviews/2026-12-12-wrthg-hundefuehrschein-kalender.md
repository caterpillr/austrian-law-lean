# Semantisches Review vom 12. Dezember 2026: Wiener Hundeführschein (Pflichthunde, Prüfung, Fristen im Kalender)

Geprüft nach `AGENTS.md` (Abschnitt 3, 3.2 Wertungen und Kernlogik, 4.8 Spannungen), `PAKET.md` und
`.agents/skills/semantische-pruefung/SKILL.md`. Gegenstand: die ungetrackten neuen Dateien
`AustrianLawLean/WrTHG/Pflichthunde.lean`, `AustrianLawLean/WrTHG/Pruefung.lean`,
`AustrianLawLean/WrTHG/HundefuehrscheinFristen.lean` und die Änderungen an `AustrianLawLean/WrTHG/Hundefuehrschein.lean`
(nur Kopf), `AustrianLawLean/Fragen/Hunde.lean` (fünf neue Fragen), `AustrianLawLean/Hundehaltung.lean` (`rasseNoe`,
`listen_wien_noe`, Prosa), `AustrianLawLean/Faelle/RottweilerImOrtsbereich.lean` (Prosa, ein Beispiel); von den gemeinsamen
Dateien nur die Einträge in `stand.json` und die neue Zeile in `site/befunde.md`. Keine Datei außer diesem Bericht geändert.

## Gesamturteil: mergen nach Korrektur der drei Funde der Klasse 2

**Alle Zitate stimmen wörtlich**, die zwölf Rassen der Verordnung sind vollständig und in der Reihenfolge von § 1, die Aussage
zum Verordnungsgeber ist richtig, die Rechnungen (80 %-Schwelle, Fristlängen, 730/731/732 Tage) sind richtig, die fünf
Fragen beginnen mit Ja oder Nein und gehen im Modell so aus, wie die Antwort sagt. Kein Fund der Klasse 1. Drei Funde der
Klasse 2: Das Ergebnis von `nachVerordnung` hängt davon ab, wie tief der Stammbaum eingegeben wird (ein reinrassiger
Rottweiler wird `offen`); der Befund „Das Erscheinungsbild geht der Abstammung vor“ gilt nur in einer Richtung, die Lesart
für die andere fehlt in `## Befunde`; die Welpen-Aussage aus VGW-001/042/9497/2025 ist eine Bemerkung in Klammern in einem
Fall über einen erwachsenen Hund, wird aber in Frage, Befund und Startseite als Aussage „des Verwaltungsgerichts“
dargestellt.

| Klasse | Zahl | Wo |
|---|---|---|
| 1 (falsches Recht, falsches Ergebnis) | 0 | |
| 2 (Behauptung über den Beweis hinaus, Lesart fehlt) | 3 | `Pflichthunde.nachVerordnung`; `Pflichthunde` Befund zu Abs 10; Welpen-Frist (`HundefuehrscheinFristen`, `frage_wien_welpe_frist`, `site/befunde.md`) |
| 3 (Grenze, Beispiel, Test fehlt) | 3 | `maulkorbFolgeAm`; `modul3Zulaessig`; `schnellBewegend` als Konstante |
| 4 (Prosa) | 8 | siehe unten |

## Quellen und Werkzeuge

* **RIS, Landesrecht Wien:** Wiener Tierhaltegesetz § 5a, geltende Fassung (`LWI40016668`), Fassungen vom 1. 1. 2018
  (`LWI40010416`), 1. 1. 2020 und 1. 1. 2021 (beide `LWI40013313`); Verordnung LGBl. Nr. 33/2010 ganz (Gesetzesnummer
  20000217: Promulgationsklausel `LWI40004144`, § 1 `LWI40004142`, § 2 `LWI40004143`); Wiener Hundeführscheinverordnung ganz
  (Gesetzesnummer 20000209: §§ 0 bis 7).
* **RIS, Rechtsprechung (Volltexte gelesen):** VGW-001/042/9497/2025 (28. 7. 2025), VGW-001/042/1418/2021 (25. 6. 2021),
  VGW-001/004/4420/2018 (9. 5. 2019), VGW-001/016/11933/2021 (22. 9. 2021), Rechtssatz VGW-001/019/10957/2019 (30. 9. 2019),
  dazu VGW-001/016/5364/2022 (15. 7. 2022, Verwahrer). Normabfrage `TierhalteG Wr §5a` beim Verwaltungsgericht: 34 Treffer
  (der `stand.json`-Eintrag erfasst damit auch die Schreibweisen „TierhalteG Wr 1987“ und „TierhalteG Wr.“).
* **Lean:** alle drei neuen Dateien und alle Diffs vollständig gelesen; eine Testdatei mit `#eval` unter `paket/tmp-review/`
  (Gegenbeispiele unten).

## Prüfaufträge im Einzelnen

### Zitate

* § 5a Abs 1, 2, 4 Satz 1, 8 Satz 1 und 2, 8a Satz 2 und 5, 10, 12 Satz 5 und 6 (geltende Fassung) und Abs 2 in der Fassung
  vom 1. 1. 2018: wörtlich richtig.
* Verordnung LGBl. Nr. 33/2010: Titel, Promulgationsklausel und § 1 wörtlich richtig; zwölf Rassen, `liste` und `gelistet`
  stimmen (`zwoelf_rassen`).
* Hundeführscheinverordnung § 1, § 2 Abs 1 bis 3 (Auszug), § 5 Abs 3 Satz 1 und Abs 4, § 6a Z 1: wörtlich richtig; die
  vierzehn Situationen von `Pruefung.Aufgabe` stimmen mit § 5 Abs 4 überein. Kopfangaben (Landesregierung, § 8 Abs 8,
  zuletzt geändert durch ABl. Nr. 25/2023) stimmen.
* Gerichtszitate: alle wörtlich im Volltext gefunden (in 1418/2021 samt dem Tippfehler „hundeführscheinpflichten“ des
  Originals). Der Rechtssatz VGW-001/019/10957/2019 stimmt.

### Verordnungsgeber (Landesregierung gegen Magistrat)

Richtig. Die Verordnung nennt sich „Verordnung der Wiener Landesregierung“ und stützt sich auf § 5a Abs 2 in der Fassung
LGBl. Nr. 29/2010; § 5a Abs 2 nannte am 1. 1. 2018 „Die Landesregierung“, die geltende Fassung „Der Magistrat“. Ergänzend:
Schon die Fassung vom 1. 1. 2020 (`LWI40013313`) nennt den Magistrat, und das Verwaltungsgericht Wien wendet die Verordnung
von 2010 unter dieser Fassung ausdrücklich an: VGW-001/016/11933/2021 zitiert Abs 2 mit „hat der Magistrat der Stadt Wien
durch Verordnung festzulegen“ und fährt fort „Die – auf Grund des § 5a Abs. 2 Wiener Tierhaltegesetz erlassene –
Verordnung“. Das stützt den Befund; siehe Hinweis 4.8 unten.

### Lesarten

* **Spätere Generation `offen`:** vertretbar und als Lesart gekennzeichnet; der Wortlaut („Kreuzungen dieser Hunde
  untereinander bzw. mit anderen Hunden“) unterscheidet sich tatsächlich von § 2 Abs 2 NÖ Hundehaltegesetz („Rassen oder
  Kreuzungen sowie deren Kreuzungen untereinander oder mit anderen Hunden“), die Gegenüberstellung in `Hundehaltung.lean`
  ist richtig. VGW-001/016/11933/2021 spricht von einer „Kreuzung mit der Beteiligung eines ‚Pit Pull Terriers‘“ ohne
  Generation, entscheidet die Frage also nicht. Die Umsetzung hat aber einen Fehler (Fund 2.1).
* **Abs 10 mit Kleene-`oder`:** für „Anhaltspunkte ja, kein Gutachten → ja“ und „Gutachten → nein“ trägt der Wortlaut,
  und VGW-001/004/4420/2018 entscheidet genau so. Für „keine Anhaltspunkte, Abstammung ja → ja“ ist es eine Lesart (im
  Docstring von `einstufung` so genannt), die gegen Satz 1 („nach dem äußeren Erscheinungsbild des Hundes vorzunehmen“)
  steht und in `## Befunde` fehlt (Fund 2.2).
* **Dreimonatsfrist ab dem späteren Tag:** Der zitierte Satz steht im Volltext, ist aber eine Klammerbemerkung in einem
  Fall über einen seit 2014 gehaltenen Hund; die Entscheidung ist ein Beschluss, die Revision wurde nicht zugelassen
  (Fund 2.3). Die Konvention „sechs Monate alt ab dem Tag gleicher Benennung“ passt zur Formulierung derselben
  Entscheidung („mit Beginn des siebenden Lebensmonats“).

## Funde

### Klasse 2

**2.1 `Pflichthunde.nachVerordnung`: das Ergebnis hängt von der Tiefe des eingegebenen Stammbaums ab.**
`nachVerordnung` prüft nur, ob ein Elternteil als `.rein` gelistet ist. Derselbe reinrassige Rottweiler gibt deshalb
`.ja`, wenn er als `.rein .rottweiler` oder `.kreuzung (.rein .rottweiler) (.rein .rottweiler)` eingegeben wird, aber
`.offen`, wenn die Großeltern angegeben sind:

```lean
#eval nachVerordnung (.kreuzung (.kreuzung (.rein .rottweiler) (.rein .rottweiler))
                                (.kreuzung (.rein .rottweiler) (.rein .rottweiler)))   -- offen
#eval nachVerordnung (.kreuzung (.kreuzung (.rein .americanStaffordshireTerrier) (.rein .pitBullTerrier))
                                (.kreuzung (.rein .americanStaffordshireTerrier) (.rein .pitBullTerrier)))  -- offen
```

Der zweite Hund hat nur gelistete Vorfahren, also eine „Kreuzung dieser Hunde untereinander“ im engsten Sinn. `offen` ist
zwar kein falsches „nein“, aber die Prosa („Offen bleibt nur die spätere Generation“, Annahme 2: „mindestens ein Elternteil
gehört reinrassig einer gelisteten Rasse an“) setzt stillschweigend voraus, dass ein reinrassiger Elternteil immer als
`.rein` eingegeben wird. Vorschlag: einen Elternteil als reinrassig gelistet ansehen, wenn alle Blätter seines Teilbaums
dieselbe gelistete Rasse sind (`reinGelistet` rekursiv), und mindestens den Fall „nur gelistete Vorfahren“ als `ja` oder
ausdrücklich als Teil der Lesart nennen; dazu ein Satz, dass `.kreuzung (.rein r) (.rein r)` und `.rein r` gleich ausgehen,
für jede Tiefe.

**2.2 `Pflichthunde`, Befund „Das Erscheinungsbild geht der Abstammung vor“: gilt nur in einer Richtung.**
`erscheinungsbild_vor_abstammung` zeigt: Anhaltspunkte ja schlagen eine Abstammung „nein“. In der Gegenrichtung entscheidet
das Modell umgekehrt: `einstufung .ja .nein false = .ja` (`ohne_anhaltspunkte_abstammung`), also schlägt die Abstammung ein
Erscheinungsbild ohne Anhaltspunkte. Abs 10 Satz 1 sagt, die Frage sei „nach dem äußeren Erscheinungsbild des Hundes
vorzunehmen“; dass ohne Anhaltspunkte ein Stammbaum entscheidet, ist eine Lesart, die nur im Docstring von `einstufung`
steht, nicht in `## Befunde` und nicht unter **Annahmen**. Vorschlag: die Überschrift auf „Anhaltspunkte aus dem
Erscheinungsbild gehen einer unverdächtigen Abstammung vor“ einschränken und die Lesart „ohne Anhaltspunkte entscheidet die
Abstammung“ als Annahme (4) in den Kopf aufnehmen.

**2.3 Welpen-Frist: Klammerbemerkung eines Landesverwaltungsgerichts als Aussage „des Verwaltungsgerichts“.**
VGW-001/042/9497/2025 betrifft einen Hund, den die Halterin „etwa 2014 erworben“ hat; eingestellt wurde, weil kein
Aufenthalt von mehr als einer Woche in Wien erweisbar war. Der Satz zum sechsten Lebensmonat steht in einer Klammer
(„daher mit Ablauf der Dreimonatsfrist beginnend mit dem Zeitpunkt, in welchem kumulativ …“) und war für die Entscheidung
nicht tragend; die Entscheidung ist ein Beschluss eines Landesverwaltungsgerichts, die Revision nicht zugelassen. Der
Abschnitt „Rechtsprechung“ in `HundefuehrscheinFristen.lean` gibt den Sachverhalt richtig wieder. Trotzdem heißt es
in `frage_wien_welpe_frist` („läuft nach dem Verwaltungsgericht Wien … erst ab dem Tag“), im Befund („nach der Lesart des
Verwaltungsgerichts“) und in `site/befunde.md` („hat nach dem Verwaltungsgericht Wien drei Monate ab dem Tag“). Die Antwort
„Nein“ auf die Frage hält auch ohne die Entscheidung (am 15. 8. 2026 ist der Welpe noch kein Hund nach Abs 1), das Enddatum
1. 12. 2026 aber nicht. Vorschlag: in Spannung, Frage und Startseite „in einer Nebenbemerkung (Beschluss, erwachsener
Hund)“ ergänzen und „Lesart“ beim Fristbeginn sagen, nicht nur bei der Monatsrechnung.

### Klasse 3

**3.1 `HundefuehrscheinFristen.maulkorbFolgeAm` beachtet den Stichtag nur beim fehlenden Nachweis.** Ein weiterer
Verstoß oder ein Nachweis nach dem Stichtag zählt mit, ein Nachweis vor dem ersten Verstoß gilt als rechtzeitig:

```lean
#eval maulkorbFolgeAm ⟨2026, 3, 15⟩ (some ⟨2027, 1, 1⟩) (some ⟨2026, 5, 1⟩) ⟨2026, 6, 1⟩  -- fuehrscheinWiederholen
#eval maulkorbFolgeAm ⟨2026, 3, 15⟩ none (some ⟨2025, 1, 1⟩) ⟨2026, 6, 1⟩               -- sechsTrainingsstunden
```

Am 1. 6. 2026 steht ein Verstoß vom 1. 1. 2027 noch nicht fest. Vorschlag: `zweiter` nur zählen, wenn er nicht nach dem
Stichtag liegt, und den Nachweis nur im Zeitraum vom ersten Verstoß bis `nachweisBis`; je ein Beispiel für beide Seiten.
Dazu: Ein weiterer Verstoß nach mehr als zwei Jahren ergibt `sechsTrainingsstunden`; ob er als neuer „erster“ Verstoß wieder
Trainingsstunden auslöst, sagt das Modell nicht (die Zeile im Docstring „nur die Trainingsstunden“ liest sich wie eine
Rechtsfolge des zweiten Verstoßes; besser „keine Wiederholung nach Satz 6“).

**3.2 `Pruefung.modul3Zulaessig` zählt Wiederholungen und `sonstige` zu den vier Aufgaben.**
`modul3Zulaessig true [.andereHunde, .andereHunde, .andereHunde, .jogger] = .ja`. § 5 Abs 3 Satz 2 (im Kopf nicht zitiert)
lautet: „Je nach Anlassfall können auch mehr als vier Situationen, einzelne Situationen mehrfach oder zusätzliche Situationen
abverlangt werden.“ Das spricht dafür, dass die Mindestzahl von vier Aufgaben „gemäß Abs. 4“ verschiedene Situationen
meint und Wiederholungen und zusätzliche Situationen darüber hinaus kommen. Vorschlag: Satz 2 zitieren und entweder
verschiedene Aufgaben zählen (`eraseDups`) oder die Zählweise als Annahme nennen; ein Beispiel mit Wiederholung.

**3.3 `Pruefung.schnellBewegend`: die offene Wertung „Radfahrer“ ist eine Konstante, kein Parameter.** AGENTS.md 3.2
verlangt, unbestimmte Rechtsbegriffe als Parameter zu modellieren. Wer die Frage „Radfahrer sind sich schnell bewegende
Menschen“ entscheiden will, kann es nicht; `modul3_radfahrer_offen` bleibt dann immer `offen`. Vorschlag: eine
`Wertung` als Parameter (Voreinstellung nur im Beispiel), dazu `Monoton`.

### Klasse 4

* **4.1** `Pflichthunde.lean`, Beispiel zu `nein_gdw`: Der Docstring sagt „Labrador mal Pudel“, der Code rechnet
  `.kreuzung (.rein .sonstige) (.rein .miniaturBullterrier)`.
* **4.2** `HundefuehrscheinFristen.beginn_spaeteres`: Der Docstring sagt „und er liegt nicht vor der Aufnahme“; das zeigt
  erst `aufnahme_le_beginn`, nicht dieser Satz.
* **4.3** `Pflichthunde.lean`, Kopf zu VGW-001/004/4420/2018: „Der Halter behauptete“; der Beschwerdeführer war Verwahrer
  (Halterin war seine Ehefrau, „den von ihm verwahrten hundeführscheinpflichtigen Hund“), er nannte den Hund einen Cane
  Corso. Für `erscheinungsbild_vor_abstammung` ändert das nichts.
* **4.4** `frage_wien_miniatur_bullterrier`: Die Antwort „Ja“ ruht auf der Annahme, die Behörde bejahe Anhaltspunkte. In
  VGW-001/042/1418/2021 lag es anders: Die Rasse wurde nach dem Hundepass und der Anmeldung zur Hundesteuer festgestellt
  („Zur Rasseneinstufung war mangels gegenteiliger Beweismittel den Angaben anlässlich der Anmeldung zur Hundesteuer zu
  folgen“), ohne fachtierärztliches Gutachten und ohne Abs 10 zu erörtern; der Hund war nicht hundeführscheinpflichtig. Ein
  Satz dazu in der Antwort verhindert, dass ein Leser das Ergebnis des echten Falls umgekehrt versteht.
* **4.5** `frage_wien_wiederholung_fenster`: „Darf ich die vorgeschriebene Wiederholung schon am 28. Februar 2028 machen?
  Nein“. Verboten ist eine frühere Prüfung nicht; das Modell zeigt nur, dass sie nicht im Zeitraum liegt. Besser: „Zählt eine
  Wiederholung am 28. Februar 2028 als die vorgeschriebene Wiederholung?“
* **4.6** `fensterBeginn`/`imFenster`: Dass der Zeitraum „von 21 bis 24 Monaten“ schon am Tag gleicher Benennung nach
  21 Monaten beginnt (einschließlich), ist eine eigene Lesart; Annahme 1 spricht nur vom Ende einer Frist.
* **4.7** `site/befunde.md`, neue Zeile: wie 2.3; außerdem fehlt der Modulpfad (`WrTHG/HundefuehrscheinFristen.lean`), den
  die übrigen Zeilen nennen.
* **4.8** `Pflichthunde.lean`, Befund „Verordnungsgeber“: Er könnte den Zeitpunkt nennen (Abs 2 nennt den Magistrat
  spätestens in der Fassung vom 1. 1. 2020, `LWI40013313`) und VGW-001/016/11933/2021 als Beleg dafür, dass das Gericht die
  Verordnung von 2010 unter der neuen Fassung anwendet.

### Hinweis (kein Fund)

VGW-001/042/9497/2025 liest § 5a Abs 4 Satz 2 so, dass „in diesem Dreimonatszeitraum auch ein Verwahrer ohne Ablegung
eines Hundeführscheins … berechtigt ist“; der Wortlaut sagt „muss ab Beginn ihrer oder seiner Tätigkeit die
Hundeführscheinprüfung positiv absolviert haben, ist … jedoch berechtigt, auch mit einem ungeprüften Hund“ zu arbeiten, und
VGW-001/016/5364/2022 gibt den Wortlaut so wieder. Die Frist des Verwahrers ist nicht modelliert; wer sie später modelliert,
findet hier eine mögliche Spannung (Art: Gerichte).

## Geprüft und in Ordnung

* `Pruefung`: `theorie_mindestens_richtig` (`(4g+4)/5` ist vier Fünftel aufgerundet), `theorie_gdw_fehler`
  (`4g ≤ 5r ⇔ g − r ≤ ⌊g/5⌋` bei `r ≤ g`), Grenzen 30/24/23 und 31/25/24 (24 von 31 sind 77,4 %), Katalog 150/149;
  `bestanden_gdw` als „ausgewiesen“ gekennzeichnet. Die Frage `frage_wien_theorie_fehler` (30 Fragen, 7 falsch: Nein) stimmt.
* `HundefuehrscheinFristen`: Fristlängen 89 bis 92 Tage (Minimum 1. 2. → 1. 5., Maximum 1. 7. → 1. 10.), beide Werte von
  `fenster_laenge` erreicht; 31. 5. 2026 + 21 Monate = 29. 2. 2028; „binnen 2 Jahren“: bis 730 Tage immer, ab 732 nie, am
  731. Tag beides (15. 3. 2026 → 15. 3. 2028 über den 29. 2. 2028; 15. 3. 2028 → 16. 3. 2030 ohne); 29. 2. 2028 → 28. 2. 2030
  geklemmt. `erforderlich_erst_nach_ablauf` ist die genaue Ergänzung zu `rechtzeitig`. Hypothesen „gültig, ab 2000“ stehen
  in der Prosa.
* `Pflichthunde`: `kreuzung_mit_gelistetem_ja` ist ein echter Allsatz über Rasse und anderen Elternteil; `nein_gdw` und
  `offen_nur_spaetere_generation` stimmen mit ihrer Prosa überein (bis auf 2.1); `einstufung_monoton` ist bewiesen;
  `nachAbs2Festgestellt` projiziert eine `Wertung` nur unter dem erlaubten Namen und ist als „nicht festgestellt“
  dokumentiert. Keine neue `Bool`- oder `Wertung`-Voreinstellung in den drei Dateien.
* `Hundehaltung.listen_wien_noe`: sieben gemeinsame Rassen, fünf nur in Wien, Bandog nur in Niederösterreich; Zählung und
  Zuordnung `rasseNoe` stimmen, „Pit Bull Terriers“ gleich „Pit-Bull“ als Lesart gekennzeichnet.
* `Faelle/RottweilerImOrtsbereich.lean`: Rocco ist bei der Aufnahme acht Monate alt; mit dem Geburtstag 15. 12. 2025 beginnt
  die Frist am 15. 8. 2026 und endet am 15. 11. 2026, am 4. 12. 2026 „erforderlich“: richtig und zum Sachverhalt passend.
* Fragen: alle fünf beginnen mit Ja oder Nein; die Lean-Aussagen decken jede Teilaussage der Antworten (die Kreuzungsfrage
  zeigt auch die Großeltern-Variante `offen`, die Welpenfrage auch den 16. 8. 2026).
* `stand.json`: neue `normen`-Einträge (Verordnung §§ 0 und 1, Hundeführscheinverordnung §§ 1, 2, 5, 6a) mit richtigen
  Gesetzesnummern und Dokumentnummern; `LWI40010416` als `historisch` beim Eintrag zu § 5a; der `judikatur`-Eintrag
  `TierhalteG Wr §5a` (Lvwg) trifft 34 Entscheidungen, die Notiz nennt die gelesenen richtig.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigt |
|---|---|
| 2.1 `nachVerordnung` hängt von der Tiefe des Stammbaums ab | Statt `reinGelistet` zählt jetzt `nurGelistet` (alle angegebenen Vorfahren gelistet, rekursiv): Ein solcher Hund und eine Kreuzung mit einem solchen Elternteil ergeben `ja`. Neue Sätze `nur_gelistet_ja` (jede Tiefe) und `rein_erweitert` (`.kreuzung (.rein r) (.rein r)` wie `.rein r`, für jede Rasse), Beispiele mit den beiden Hunden aus dem Fund; `offen_nur_spaetere_generation` und Annahme 2 entsprechend umformuliert („spätere Generation mit fremdem Blut“). |
| 2.2 Abs 10 nur in einer Richtung | Befund-Überschrift eingeschränkt („Anhaltspunkte … gehen einer unverdächtigen Abstammung vor“), Gegenrichtung genannt; neue Annahme 4 (ohne Anhaltspunkte entscheidet die Abstammung, Lesart gegen Abs 10 Satz 1); `ohne_anhaltspunkte_abstammung` verweist darauf. |
| 2.3 Welpen-Frist als Aussage „des Verwaltungsgerichts“ | Rechtsprechung, Spannung (neuer Titel), Befund, Annahme 5, Docstring von `beginn`, `frage_wien_welpe_frist` und Startseiten-Befund sagen jetzt: Beschluss, nicht tragende Nebenbemerkung zu einem erwachsenen Hund; der Fristbeginn ist eine Lesart. Die Antwort „Nein“ stützt sich zuerst auf § 5a Abs 1. |
| 3.1 `maulkorbFolgeAm` ohne Stichtag | Ein weiterer Verstoß zählt nur, wenn er nicht nach dem Stichtag liegt; ein Nachweis nur zwischen erstem Verstoß und Stichtag. Drei neue Fälle in `maulkorb_kalender_beispiele` (beide Seiten des Stichtags, Nachweis vor dem ersten Verstoß); Docstring sagt „keine Wiederholung nach Satz 6“ und nennt das Ungeklärte. |
| 3.2 `modul3Zulaessig` zählt Wiederholungen | § 5 Abs 3 Satz 2 zitiert; `anzahlAbs4` zählt verschiedene Situationen des Abs 4 ohne `sonstige` (Annahme 3, Lesart); neuer Satz `wiederholung_zaehlt_nicht` (für jede Situation), Beispiele mit Wiederholung und `sonstige`. |
| 3.3 `schnellBewegend` als Konstante | Wertung `radfahrer` ist Parameter von `schnellBewegend`, `enthaeltSchnell`, `modul3Zulaessig`; `modul3_radfahrer_offen` zeigt alle drei Ausgänge, neuer Satz `modul3_monoton`. |
| 4.1 Beispiel zu `nein_gdw` | Docstring an den Code angepasst. |
| 4.2 `beginn_spaeteres` | Docstring sagt nur noch, was der Satz beweist, und verweist auf `aufnahme_le_beginn`. |
| 4.3 „Der Halter behauptete“ | Beschwerdeführer als Verwahrer (Halterin seine Ehefrau), Cane Corso genannt; ebenso in `erscheinungsbild_vor_abstammung`. |
| 4.4 `frage_wien_miniatur_bullterrier` | Antwort nennt die Feststellung der Rasse in VGW-001/042/1418/2021 und das Ergebnis dort; im Kopf von `Pflichthunde.lean` ebenso, mit Zitat. |
| 4.5 `frage_wien_wiederholung_fenster` | Frage lautet „Zählt eine Wiederholung … als die vorgeschriebene Wiederholung?“. |
| 4.6 Beginn des Fensters einschließlich | Neue Annahme 4 in `HundefuehrscheinFristen.lean` (beide Enden, Lesart), `imFenster` verweist darauf. |
| 4.7 Startseite | Befund neu formuliert (wie 2.3), mit Modulpfad. |
| 4.8 Verordnungsgeber | Befund nennt die Fassung vom 1. März 2019 (`LWI40013313`, im RIS abgefragt; auch in `stand.json` unter `historisch`) und zitiert VGW-001/016/11933/2021. |
| Hinweis (Verwahrer nach 9497/2025) | Kein Fund; die Frist des Verwahrers bleibt unter „Nicht modelliert“. |
