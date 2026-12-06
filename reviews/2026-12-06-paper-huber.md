# Review vom 6. Dezember 2026: Paper „Dual-Use-Verträge, formalisiert“ (Huber, ALJ 2018)

Geprüft: `Literatur/huber-2018/dual-use-vertraege-formalisiert.tex` gegen `paket/tmp-AP100/quelle/huber.txt` (Seitenzählung der Zeitschrift, 89 bis 113),
`AustrianLawLean/KSchG/GemischterZweck.lean`, `AustrianLawLean/Literatur/Huber2018/Argument.lean`, `Literatur/huber-2018/NOTIZEN.md`,
`reviews/2026-12-06-ap100.md`, den lokalen Texten von RL 2011/83 und RL 2019/771, Gruber (C-464/01) und den Entscheidungstexten in
`paket/tmp-AP100/quelle/texte` (4 Ob 121/19a, 6 Ob 119/21z, 7 Ob 94/14w, 11 R 8/25i, 16 R 58/26f). Keine RIS-Abfrage nötig: Daten, Geschäftszahlen und
Rechtssatztexte stehen in den lokalen Entscheidungstexten.

## Funde und Änderungen (nur in der .tex-Datei; Lean unverändert)

1. **Zitat mit Auslassung** (Abschnitt 4.1, S. 95): „viele prozessrechtliche Gründe, die sich nicht auf den materiellrechtlichen Verbraucherbegriff übertragen
   lassen“. Huber schreibt „viele prozessrechtliche Gründe **an**, die sich …“ (der EuGH führte sie an). Das Wort „an“ fehlte ohne Kennzeichnung.
   Umgestellt: Der EuGH führe „viele prozessrechtliche Gründe“ an, „die sich nicht … übertragen lassen“.
2. **Nicht wörtliche Zitate:** (a) „spricht dafür“ (Abschnitt 3.2) steht bei Huber nicht; im Quelltext heißt es „Es sprechen gute Gründe“ (S. 107) und „scheint
   gerechtfertigt“ (S. 107). Ersetzt. (b) „zum Betrieb gehört“ (Abschnitt 2) kürzt § 1 KSchG ohne Kennzeichnung; jetzt „zum Betrieb seines Unternehmens gehört“.
   (c) Das Zitat „keine klaren Hinweise“ (S. 109) steht bei Huber großgeschrieben („Keine klaren Hinweise ergibt die historische Auslegung“); jetzt „[K]eine …“.
   (d) „(\enquote{Geschäft gehört zum Betrieb})“ als Name des alten Bool-Felds war kein Zitat; jetzt `geschaeftGehoertZumBetrieb`.
3. **„Es sprechen gute Gründe“ nach beiden Abschnitten** (Abschnitt 5, dritter Fehlertyp). Der Satz steht bei Huber nur einmal, im Zwischenfazit nach Systematik und
   Zweck (S. 107), nicht nach jedem Abschnitt. Korrigiert („erst im Zwischenfazit nach beiden Abschnitten“).
4. **„Der Aufsatz hat bei jeder Regel Seite und Zitat“** (Abschnitte 3.2 und 5). Im Quelltext haben alle Felder eine Seite, aber nicht alle ein Zitat
   (`vrrlUeberwiegen`, `kohaerenz`, `teleologieSpricht`, `kschgUeberwiegenZulaessig`); die Regeln `R_erwGr`, `R_kohaerenz`, `R_gleicheBegriffe`, `R_mindest` haben Seite, aber
   kein Zitat. Umformuliert: „mit Seite und meist mit kurzem Zitat“, bei den Regeln „soweit der Aufsatz es hergibt“.
5. **„Das Rechtsmodell stützt sich nur auf Gesetz und Rechtsprechung“** (Einleitung). Die Aufspaltung bei teilbarer Leistung (`einordnungMitAufspaltung`) ist eine
   Lehrmeinung (Kronthaler/Schwangler), die das Modul nur aus Hubers Fn 154 kennt (Review AP 100, Nr. 9). Ausnahme im Text genannt; ebenso in Abschnitt 2, wo die „vierte
   Antwort“ jetzt als Vorschlag der Lehre mit Quelle (nach Huber Fn 154) steht.
6. **Abstract: „Der OGH verlangt, dass der berufliche Zweck nur eine ganz untergeordnete Rolle spielt“** ist einseitig; der Text selbst nennt zwei Linien
   (RS0115515: „zur Gänze als Unternehmensgeschäft“). Abstract benennt die Fertigparkett-Linie und die andere; „Maßstab des OGH“ heißt jetzt „Gruber-Maßstab des OGH“
   (auch in „Was bleibt“ gilt das Ergebnis dem Gruber-Test; mit der Ausschließlichkeit, Grenze 0, ist die These ohnehin unvereinbar, `these_unvereinbar_mit_gruber` mit `g = 0`).
7. **„Der Grund ist ein einziger Fall“ / „Unvereinbarkeit mit einem einzigen Grenzfall“** (Abschnitt 4.4, „Was bleibt“). Der Beweis nimmt nur z = 500, der Widerspruch besteht aber für
   jeden Anteil zwischen Grenze und Hälfte (These: Verbraucher, Gruber: nicht). Der Satz „einziger Grenzfall“ erweckte den Eindruck, die Unvereinbarkeit sei punktuell.
   Korrigiert; zugleich vermerkt, dass das Überwiegen als Schwelle bei 500 Promille gelesen ist (Gleichstand nicht überwiegend; Modul: „schlichte Lesart“).
8. **„Befunde, die von unserer Lesart nicht abhängen“** (Was bleibt). Alle drei hängen von der Übersetzung ab (Regel R_vorrang, Schwelle bei der Hälfte, These als Regel über
   Zweckanteile). Ersetzt durch „Nach dem Review bleiben drei Befunde stehen“.
9. **„Ein unabhängiges Review … fand drei Arten von Fehlern“** (Abschnitt 5) ließ aus, dass das Review (Nr. 1, 4, 5, 10, 11) auch Angaben zur Rechtsprechung (8 Ob 46/17y,
   5 Ob 113/09t) und überzogene Docstrings berichtigt hat. Ergänzt.
10. **Fairness: Zwischenergebnis und EuGH** (Abschnitt 4.1/4.2). „Eine Bedingung, über die der Aufsatz selbst sagt, dass sie der EuGH zu klären hat“: Huber sagt (S. 107), die
    Einordnung von Dual-Use-Verträgen sei vom EuGH zu klären, und (S. 112) „Unklar ist nämlich, wie Dual-Use-Verträge nach der VGK-RL zu beurteilen sind“. Das ist die
    Bedingung; ergänzt mit beiden Belegen, damit die Gleichsetzung nachvollziehbar ist.
11. **Fairness: Fn 130 und S. 109.** Die Fn 130 hängt am Satz über die Umsetzung der VRRL („Indiz, dass der Regel mittels Auslegung Wirksamkeit verschafft werden kann“);
    die „Spannung“ zum Haupttext war überzeichnet. Jetzt: historische Prämisse, nicht mit Materialien belegt, und der Haupttext (S. 109) hält „[K]eine klaren Hinweise“ fest.
12. **Fairness: „Mittellösung“.** Huber nennt Vernachlässigbarkeitstest und Überwiegensregel selbst in einem Atemzug „Mittellösung“ (S. 109), ohne ihr Verhältnis zu klären. Das
    stand nicht im Paper, so wirkte die Unvereinbarkeit stärker als ein Widerspruch zu Huber. Ergänzt (Abschnitt 4.4).
13. **Rechtsaussage statt Modellaussage:** „Die Brücke ist inzwischen auch rechtlich schwerer zu schlagen“ war eine Rechtsbehauptung (ErwGr 22 sagt „freistehen“, nicht
    „verlangt nicht“; Docstring von `nach_richtlinie_2019_771_greift_vorrang_nicht`). Jetzt „scheint … schwerer“ und „eine rechtliche Wertung, die wir nicht entscheiden“.
14. **`huberWelt`** wurde als „die Belegung, die der Aufsatz behauptet“ beschrieben, setzt aber `rlVerlangtUeberwiegen := True` und `objektivGenuegtOhneWillen := True`, die der Aufsatz
    nicht aufstellt (Brücke bzw. Lücke). Ergänzt: „samt den von uns ergänzten Annahmen“.
15. **`bool_ist_sonderfall`** (Abschnitt 3): Hypothese `grenzePromille < 1000` fehlte im Text; ergänzt. „Alles, was vorher bewiesen war, bleibt gültig“ ersetzt durch „das bisherige
    Modul bleibt unverändert“ (der Satz sagt nichts über Beweise).
16. **`beispiel_inklusion_ohne_annahme`:** „kehrt sich die zweite Inklusion um“ ist über das Beispiel hinaus (es zeigt nur, dass die Inklusion nicht gilt: 550 Promille bei Grenze 600).
    Umformuliert mit dem Gegenbeispiel.
17. **`unabhaengig_von_344`:** „ohne sie folgt die Unabhängigkeit schon aus dem Vorrang“ ist nur bedingt (`kschg_bedingt`, falls die Richtlinie es verlangt). Jetzt: „braucht die
    bedingte Folgerung `kschg_bedingt` den Satz zu § 344 UGB gar nicht“.
18. **„Das Lehrbuchbeispiel ist der Pkw eines Freiberuflers“:** unbelegt. Huber nennt den Pkw-Kauf als Beispiel (S. 89); jetzt „ein typisches Beispiel, das auch Huber nennt (S. 89)“.
19. **Rechtsprechung, „nur zwei Entscheidungen des OLG Wien“:** Der Modulkopf sagt „soweit die Abfragen reichen“. Jetzt „unter den gefundenen Entscheidungen“.
20. **Listing `lst:vorrang`:** Der Docstring war eine Paraphrase, die im Quelltext so nicht steht. Jetzt der Original-Docstring von `R_vorrang`; Bildunterschriften der drei
    Listings sagen, dass Kommentare weggelassen sind.

Im Lean nichts gefunden, was zu ändern wäre. Beobachtung (keine Änderung): Der Docstring von `Welt` nennt `huberWelt` „die Belegung, die der Aufsatz behauptet“; die Felder
`rlVerlangtUeberwiegen` und `objektivGenuegtOhneWillen` sind aber ergänzt (siehe Nr. 14). Das Paper stellt es jetzt richtig.

## Ohne Fund

* **Lean-Bezeichner** (alle 26 `\code{...}` existieren): `K_344`, `Welt`, `ausschliesslichkeit_ist_grenze_null`, `beispiel_inklusion_ohne_annahme`, `bool_ist_sonderfall`, `bruecke_fehlt`,
  `fertigparkett_weicht_ab`, `gruber_nicht_per_se`, `huberWelt`, `inklusion_kette`, `kschg_bedingt`, `kschg_unbedingt`, `monoton_beruflicher_anteil`, `monoton_grenze`,
  `nach_richtlinie_2019_771_greift_vorrang_nicht`, `ohne_bruecke_nicht_unbedingt`, `pkw_weicht_ab`, `praemissen_erfuellbar`, `systematik_spricht_fuer_ueberwiegen`,
  `telos_spricht_fuer_ueberwiegen`, `these_bestimmt_lesart_nicht`, `these_vertraeglich_mit_grosser_grenze`, `unabhaengig_von_344`, `zulaessig_ueber_mindestharmonisierung`,
  `zweifel_gegensaetzlich`, `these_unvereinbar_mit_gruber` (Listing). Voraussetzungen, Richtung und Quantoren stimmen mit dem Text (nach den Änderungen oben): sieben Annahmen und drei
  Regeln bei der Systematik (`r1 r2 r3`, `f_erwgr f_beachtlich f_objektiv f_zeit f_fragment f_gleich t_objektiv`), zwei bei Zweck und Gruber; `bruecke_fehlt` und
  `ohne_bruecke_nicht_unbedingt` sind Gegenmodelle aus `huberWelt`; `these_vertraeglich_mit_grosser_grenze` braucht `500 ≤ g`; `fertigparkett_weicht_ab` (Grenze unter 333) und
  `pkw_weicht_ab` (unter 200) stimmen, auch die Aussage über den OGH („keinesfalls“, kein Anteil festgestellt).
* **Listings:** `lst:lesarten` (`verbraucherGanz`), `lst:unvereinbar` (`HuberHinreichend`, `GruberNotwendig`, `these_unvereinbar_mit_gruber`) stimmen mit dem Quelltext überein; `lst:vorrang`
  (`R_vorrang`, `kschg_bedingt`, `bruecke_fehlt`) ebenfalls, ab jetzt mit dem Original-Docstring.
* **Zitate aus Huber**, wörtlich und mit richtiger Seite: S. 93 „Bei welcher Gewichtung …“ (Wortlaut); S. 95 „per se“; S. 99 „ob ein subjektiver Wille …“; S. 100 „sowohl der subjektive …“;
  S. 107 Zwischenfazit mit `[\dots]` (Auslassung „wie sie auch in ErwGr 17 VRRL geregelt ist,“ gekennzeichnet) und „Letztendlich …“; S. 108 „ist vom Vorrang jener Methode …“;
  S. 109 These „nicht überwiegend zum Betrieb des Unternehmens gehört“; Fn 130 („davon auszugehen, dass der Gesetzgeber mit § 1 KSchG …“); S. 110 „Zweifel (non liquet) …“. Seitenangaben der
  Paraphrasen (S. 94, 99 bis 106, 102, 107, 108, 110 f, 112) stimmen; die Zusammenfassung des Aufsatzes lässt die Gewichtung („Argumente“, „lässt sich“) offen, das Paper gibt das so wieder.
* **Mindestharmonisierung:** bei Huber nur der eine Satz S. 107 f (Art 8 Abs 2 VGK-RL, „hätte … angewendet werden können“); das Paper sagt „nur in einem Satz“ zu Recht.
* **Normtexte und Entscheidungen:** § 1 Abs 1 KSchG; ErwGr 17 RL 2011/83 (ABl L 304 vom 22. 11. 2011, S. 64); ErwGr 22 RL (EU) 2019/771 (ABl L 136 vom 22. 5. 2019, S. 28) und ErwGr 17
  RL (EU) 2019/770; Gruber-Tenor (C-464/01, 20. 1. 2005) mit „ganz untergeordnete Rolle“ und „überwiegt … ohne Bedeutung“; RS0115515 („teils zur privaten, teils zur unternehmerischen Sphäre
  … zur Gänze als Unternehmensgeschäft zu werten“) und 4 Ob 121/19a (24. 9. 2019); RS0065326 [T5] („ausschließlich von den Umständen des Einzelfalls“); 7 Ob 94/14w (18. 2. 2015,
  Pkt 1.2; „im Einklang mit der Wertung“; „keinesfalls davon auszugehen“; Versicherungsmakler, Fertigparkett, Arbeitszimmer); 6 Ob 119/21z (22. 12. 2021; keine Aufteilung); OLG Wien
  11 R 8/25i (11. 6. 2025) und 16 R 58/26f (29. 6. 2026), beide verwenden „Dual Use“; Issue #111 (Review AP 100).
* **Entstehung:** „mindestens sechzehn Stellen wörtlich verglichen“ deckt sich mit „an 16 Stellen wörtlich richtig“ im Review AP 100 (aufgezählt sind mehr als 16 Fundstellen). Die drei
  Fehlerarten (gelesene Lücken: Review Nr. 2 und 3; zirkuläre Gegenmodelle: Nr. 2; überflüssig nur in unserer Fassung: Nr. 6) und die Aussagen über § 344 UGB (Huber: Zweifelsregel S. 110,
  Unabhängigkeit S. 112, `K_344` Regel der Formalisierung) stimmen mit dem Review und dem Aufsatz. Abschnitt „Einsatz von KI“: Rollenverteilung wie im Review (zweiter Agent verglich am PDF).
* **Sprache:** keine Floskeln gefunden, die einer Änderung bedürfen.

## Bau

`cd Literatur/huber-2018 && latexmk -pdf -interaction=nonstopmode dual-use-vertraege-formalisiert.tex` baut ohne Fehler, keine Overfull-Boxen (`grep -c Overfull *.log`: 0).
