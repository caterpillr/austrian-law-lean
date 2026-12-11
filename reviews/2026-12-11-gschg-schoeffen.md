# Review: GSchG (Geschworene und Schöffen)

**Umfang.** Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md` der neuen, noch nicht
committeten Dateien `AustrianLawLean/GSchG/Berufung.lean`, `AustrianLawLean/GSchG/Listen.lean`,
`AustrianLawLean/Fragen/Schoeffen.lean` und `AustrianLawLean/Faelle/Schoeffenbrief.lean`. Grundlage: die am 11. 12. 2026
gespeicherten RIS-Seiten (GSchG in der Fassung vom 11. 12. 2026 und vom 1. 1. 2028, StPO §§ 32 und 48, VwGH 99/10/0048 und
2000/19/0154 mit allen Rechtssätzen und Volltexten, OGH 15 Os 45/04, 13 Os 61/09h, 11 Os 151/16i, 15 Os 95/07w im Volltext,
RS0119077, RS0122934, RS0114836, RS0059283, VwGH 92/01/0049). Kein neuer RIS-Abruf. Geprüft: jedes Zitat im Dateikopf
(maschinell gegen die gespeicherten Texte, Kurzzitate von Hand), alle NOR-Nummern, jede Grenze und Ungleichung, jedes Datum und
jeder Wochentag in Beispielen, Fall und Fragen, die Befunde gegen die Sätze, die Kernlogik-Regeln (AGENTS.md 3.2). Der Bau der
beiden Zielmodule (`lake build AustrianLawLean.Faelle.Schoeffenbrief AustrianLawLean.Fragen.Schoeffen --wfail`) ist grün;
`verify/kernlogik.py` meldet für die neuen Dateien weder Fehler noch Warnung. Gegenbeispiele unten wurden in einer
Testdatei mit `decide` bestätigt (danach gelöscht).

**Ergebnis vorweg.** Keine verdrehte Ungleichung und keine falsche Grenze: Altersgrenzen (§ 1 Abs 2), „mehr als sechs
Monate“ (§ 2 Z 4, streng), zwei Jahre (§ 4), Auflage, Vorlage, Sitzungen, Ladung, Ordnungsstrafe und Einspruchsfrist sind
richtig gerichtet und beidseitig abgesichert. Alle Wochentage und Lebensalter in Beispielen, Fall und Fragen stimmen
(15. 11. 2024 Freitag, 2025 Samstag, 2026 Sonntag; 10. 12. 2026 und 24. 12. 2026 Donnerstag; 11. 1. 2027 Montag;
28 Tage vor 1. 4./1. 7./1. 10. 2027 = 4. 3./3. 6./3. 9. 2027). Alle Zitate aus dem GSchG, der StPO und den Entscheidungen
stehen wörtlich in den Quellen, alle NOR-Nummern (auch § 19 `NOR12035422`, StPO § 32 `NOR40279850`, § 48 `NOR40250146`)
stimmen. Die Funde betreffen vor allem die Rechtsprechung zu § 15 Abs 2 (RS0119077) und versteckte Annahmen bei der
Befreiung.

---

## Klasse 1: Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2: Direkte sachliche Widersprüche

### 2.1 `frage_aerztin`: „Befreit wird nur bei einer unverhältnismäßigen Belastung“ widerspricht § 4

* **Datei:** `AustrianLawLean/Fragen/Schoeffen.lean`, Z. 37–42, `frage_aerztin`; dazu `AustrianLawLean/GSchG/Berufung.lean`,
  Z. 681–684, `lageAus`.
* **Behauptung (Antwort):** „Befreit wird nur bei einer unverhältnismäßigen Belastung im Einzelfall, etwa wenn …“
* **Gesetz:** § 4 befreit auch nach Z 1 (wer in den vorangegangenen Jahreslisten gedient hat) und nach Z 2 zweiter Fall bei
  einer „schwerwiegenden und nicht anders abwendbaren Gefährdung öffentlicher Interessen“. Gerade bei einer Ärztin (etwa
  einziger Arzt im Ort, Bereitschaftsdienst) ist der zweite Fall der naheliegende.
* **Lean:** `befreiung (lageAus [.beruf]) = .nichtBefreit` gilt nur, weil `lageAus` die Wertung `gefaehrdung := .nein` und
  die Tatsache `vorigeListenGedient := false` fest einsetzt. Weder Frage noch Antwort nennen diese Annahmen.
* **Gegenbeispiel:** `befreiung ⟨true, false, belastung ⟨2027,1,1⟩ [.beruf], .offen⟩ = .offen` (mit `decide` geprüft): Mit
  offener Gefährdung ist die Antwort „offen“, nicht „Nein“.
* **Vorschlag:** In der Antwort „nur“ streichen, die beiden anderen Befreiungsgründe nennen und die Annahmen („keine Gefährdung
  öffentlicher Interessen, in den vorigen Listen nicht gedient“) dort angeben, wo das Ergebnis steht (AGENTS.md 3.2: „Wer eine
  Wertung entscheidet, nennt die Annahme dort, wo der Leser das Ergebnis liest“).

---

## Klasse 3: Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `zweifelDargelegt` macht aus „das Modell weiß es nicht“ ein „Zweifel dargelegt“

* **Datei:** `AustrianLawLean/GSchG/Berufung.lean`, Z. 407–410 (`zweifelDargelegt`), Z. 134–135 (Annahme 5), Z. 755–767
  (`rs0119077_zweifel_genuegen_nicht`, `rs0119077_beispiel`).
* **Behauptung:** § 15 Abs 2 verlangt, dass Angeklagter oder Staatsanwalt „Umstände darlegen, die geeignet sind, eine
  persönliche Voraussetzung … in Zweifel zu ziehen“; RS0119077 spricht von „substantiierten Zweifeln“, 11 Os 151/16i von
  „konkret und substantiiert zu behauptender“ Unfähigkeit. Das Modell setzt `zweifelDargelegt e := e != .berufbar`.
* **Problem:** `Ergebnis.offen` entsteht, wenn eine Wertung des § 2 Z 1 oder 2 nicht entschieden ist, also auch, wenn niemand
  etwas vorgebracht hat; `Person.zustandHindert` und `Person.spracheHindert` haben die Voreinstellung `.offen`. Damit ist bei
  jeder Person, über die das Modell nichts weiß, ein Antrag nach § 15 Abs 2 „getragen“. Das ist eine Projektion des
  Offen-Ausgangs auf `true` (AGENTS.md 3.2, ehrliche Ergebnistypen): „offen“ heißt hier „nicht gewertet“, nicht „Umstände
  dargelegt“.
* **Gegenbeispiel:** `zweifelDargelegt (ergebnis muster 2027) = true` (Musterperson ohne jedes Vorbringen; im Satz
  `rs0119077_beispiel` sogar als Beleg verwendet: „Bei der Musterperson mit offenen Wertungen sind Zweifel dargelegt“).
* **Vorschlag:** Das Darlegen als eigene Tatsache bzw. Wertung („Umstände dargelegt, die geeignet sind …“) führen, statt es aus
  dem Offen-Ausgang abzuleiten; oder die Funktion ehrlich benennen („nicht feststehend berufbar“) und den Docstring von
  `rs0119077_beispiel` korrigieren.

### 3.2 RS0119077 ist unvollständig wiedergegeben: Beisatz T1 schließt die Besetzungsrüge auch bei feststehendem Fehlen aus

* **Datei:** `AustrianLawLean/GSchG/Berufung.lean`, Z. 96–102 (Kopf), Z. 412–414 (`fehlenFestgestellt`), Z. 755–767.
* **Behauptung:** „Zweifel (Ergebnis `offen`) tragen den Antrag, nicht den Nichtigkeitsgrund (Lesart: der Nichtigkeitsgrund
  braucht das feststehende Fehlen).“ `rs0119077_beispiel` zeigt dazu: „bei der Richterin steht es fest“.
* **Rechtsprechung:** Derselbe Rechtssatz trägt den Beisatz T1 (13 Os 61/09h), im Volltext (`R3-ogh-13Os61_09h-text`):
  „Der konkreten Bestellung (§ 14 Abs 1 erster Satz GSchG) ist die Dienstliste … zu Grunde zu legen, womit eine Rüge nach § 345
  Abs 1 Z 1 StPO nicht auf die Behauptung gegründet werden kann, ein in Entsprechung der Dienstliste herangezogener
  Geschworener sei, zu Unrecht in diese aufgenommen worden“; mangelnde persönliche Voraussetzungen sind im besonderen Verfahren
  (§§ 5 bis 9, 12 f, 15 GSchG) geltend zu machen. Der Satz „braucht das feststehende Fehlen“ ist als notwendige Bedingung nicht
  falsch, legt aber nahe, dass feststehendes Fehlen den Nichtigkeitsgrund trägt; nach T1 trägt es ihn bei Bestellung nach der
  Dienstliste gerade nicht. Die Lesart ist also durch die Rechtsprechung überholt, nicht offen.
* **Ferner:** `rs0119077_zweifel_genuegen_nicht` heißt Rechtsprechungssatz, ist aber nur `rw [h]; decide` über zwei
  Definitionen (siehe 4.5); einen Nichtigkeitsgrund modelliert das Modul nicht.
* **Vorschlag:** T1 in den Kopf aufnehmen (der Volltext ist gelesen und in `GSchG/Listen.lean` schon zitiert), die Lesart
  ersetzen („Z 1 ist nach der Dienstliste zu beurteilen; das Fehlen ist über § 15 Abs 2 geltend zu machen“), das Beispiel mit
  der Richterin umformulieren. Ein Eintrag unter `## Spannungen` (Art: Ergänzung) liegt nahe: Wortlaut § 15 Abs 2 gegenüber
  OGH 13 Os 61/09h.

### 3.3 „Ein Geschworenengericht braucht viermal so große Listen“: der Satz beweist das nicht, und die Mindestzahl ist nicht das Vierfache

* **Datei:** `AustrianLawLean/GSchG/Listen.lean`, Z. 93–95 (Befund), Z. 283–289 (`hauptdienstlisteSollErfuellt`),
  Z. 301–308 (`geschworene_viermal`).
* **Behauptung (Befund und Docstring):** „braucht viermal so große Listen“ / „braucht … viermal so viele Personen“.
* **Lean:** `geschworene_viermal` zeigt nur: `p` genügt beim Schöffengericht genau dann, wenn `4 · p` beim
  Geschworenengericht genügt. Über die kleinste genügende Zahl sagt das nichts; sie ist wegen der Ganzzahligkeit nicht das
  Vierfache.
* **Gegenbeispiel (mit `decide` geprüft):** 1 Verhandlungstag: Schöffengericht genügt 1 Person, Geschworenengericht genügen
  3 (nicht 4). 2 Verhandlungstage: 2 gegen 5 (nicht 8). Nur bei durch 5 teilbaren Produkten (etwa 30 Tage: 18 gegen 72) ist es
  genau das Vierfache.
* **Zusätzlich (Rundung):** Das Modell rechnet „erforderlich“ als Bruch (`laienrichter g * tage / 5`, „exakt, ohne
  Rundung“). Personen sind ganze Zahlen; liest man „erforderlich“ als aufgerundete Personenzahl, verlangt 1 Tag eines
  Schöffengerichts 1 · 1,5 → 2 Personen statt 1. Die Lesart ist im Docstring nicht als solche ausgewiesen.
* **Vorschlag:** Befund auf „für gleich viele Tage genügt beim Geschworenengericht das Vierfache einer beim Schöffengericht
  genügenden Liste“ abschwächen; die Bruch-Lesart unter „Annahmen“ nennen und mit einem Beispiel gegen die Aufrundungs-Lesart
  vergleichen (AGENTS.md 3.2, „Äquivalenz zum Gesetzestext“).

### 3.4 Allein erziehend mit Unterstützung ergibt feststehend „keine Belastung“: unmarkierter Umkehrschluss, und nicht monoton im Alter des Kindes

* **Datei:** `AustrianLawLean/GSchG/Berufung.lean`, Z. 380–393 (`Vorbringen.beitrag`), Z. 708–721
  (`vwgh_99_10_0048_alleinerziehend`), Z. 131–134 (Annahme 4).
* **Behauptung:** „Steht ausreichende Unterstützung zur Verfügung, trägt er [der Rechtssatz] nicht (nicht befreit)“.
* **Rechtsprechung:** VwGH 99/10/0048 X01 und die Materialien sagen nur, worauf sich allein Erziehende ohne Unterstützung
  „berufen“ können. Dass allein Erziehende *mit* Unterstützung feststehend nicht unverhältnismäßig belastet sind (`.nein`), ist
  ein Umkehrschluss (allenfalls mit X05 zu den Betreuungskosten begründbar). AGENTS.md 3.2 verlangt, Umkehrschlüsse als
  Analogie oder Lehrmeinung zu kennzeichnen; der Docstring kennzeichnet nur die positive Seite („Anwendung“).
* **Ungereimtheit (mit `decide` geprüft):** `belastung ⟨2027,1,1⟩ [.alleinerziehend ⟨2017,6,1⟩ .ja] = .nein`, aber
  `belastung ⟨2027,1,1⟩ [.alleinerziehend ⟨2010,1,1⟩ .ja] = .offen`. Ein älteres, nicht mehr unmündiges Kind mit
  ausreichender Unterstützung führt zu einem *günstigeren* (offenen) Ergebnis als ein neunjähriges mit Unterstützung.
* **Vorschlag:** Für „mit Unterstützung“ entweder `.offen` liefern oder den Schluss ausdrücklich als Umkehrschluss/Analogie zu
  X05 kennzeichnen und dann auch für ältere Kinder anwenden.

### 3.5 „Muss ich weiter hingehen? Ja.“: die Fortsetzungspflicht steht nicht im Lean-Satz

* **Datei:** `AustrianLawLean/Fragen/Schoeffen.lean`, Z. 51–55 (`frage_neun_tage`); ebenso
  `AustrianLawLean/Faelle/Schoeffenbrief.lean`, „Sieben Tage, obwohl nur fünf“ und `fall_verhandlung`, sowie
  `AustrianLawLean/GSchG/Listen.lean`, Z. 388–396 (`jahreswechsel`: „die Laienrichter setzen die Verhandlung … fort“).
* **Lean:** `heranziehungZulaessig false [⟨2, 9⟩] = true ∧ diensttage [⟨2, 9⟩] = 9`. Das sind zwei Rechnungen über
  Definitionen (Summe der geplanten Tage ≤ 5; Summe der tatsächlichen Tage). Eine Pflicht, die Verhandlung fortzusetzen (§ 14
  Abs 3 Satz 2), gibt es im Modell nicht; die beiden Aussagen gälten genauso, wenn das Gesetz die Fortsetzung verböte. Die
  Kernaussage der Antwort (und die Lesart, dass Fortsetzungstage nicht unter die fünf Tage fallen) ist nur Prosa.
* **Vorschlag:** Entweder eine Funktion für die Pflicht (etwa `fortsetzungPflicht : begonnen → bis Urteil`) mit einem Satz, der
  sie von `heranziehungZulaessig` trennt, oder die Antwort ausdrücklich als „im Modell ausgewiesen: Rechnung über die Lesart (3)“
  kennzeichnen.

### 3.6 Die Rechtsprechungssätze zur Befreiung verschweigen die in `lageAus` gesetzten Annahmen

* **Datei:** `AustrianLawLean/GSchG/Berufung.lean`, Z. 681–684 (`lageAus`), Z. 700–706 (`vwgh_2000_19_0154`,
  `vwgh_99_10_0048_ausland`); `AustrianLawLean/Fragen/Schoeffen.lean`, `frage_alleinerziehend` (zweites Glied,
  `betreuungskosten` → `nichtBefreit`).
* **Behauptung:** „… ist nicht zu befreien“ / „ist deshalb nicht zu befreien“.
* **Lean:** Das Ergebnis `.nichtBefreit` hängt an `gefaehrdung := .nein` (Wertung, fest eingesetzt) und
  `vorigeListenGedient := false`; beides steht nur im Docstring von `lageAus`, nicht bei den Sätzen und Fragen, deren Ergebnis
  man liest. Für 2000/19/0154 ist die Annahme gedeckt (der VwGH: der Fall der Gefährdung „kann hier außer Betracht bleiben“),
  sie sollte aber dort stehen. Siehe auch 2.1.
* **Vorschlag:** In den Docstrings „(Antrag gestellt, vorher nicht gedient, keine Gefährdung öffentlicher Interessen)“
  ergänzen.

---

## Klasse 4: Kleinere Unschärfen

### 4.1 `kurze_strafe_schliesst_nicht_aus` lässt eine lebenslange Strafe durch

* **Datei:** `AustrianLawLean/GSchG/Berufung.lean`, Z. 630–650; Befund Z. 118–120.
* **Behauptung:** „Eine einzige Verurteilung zu höchstens drei Monaten … schließt ab ihrer Rechtskraft nie … aus.“
* **Lean:** Hypothese nur `freiheitUndErsatz v ≤ 90`; `TilgG.Tilgungsfrist.Verurteilung` führt die lebenslange Strafe als
  eigenes Feld `lebenslang` mit `freiheitTage := 0` als Voreinstellung, und `TilgG.Auskunft.abs2` prüft `lebenslang` nicht.
* **Gegenbeispiel (mit `decide` geprüft):**
  `verurteilungSchliesstAus 12 [{ rechtskraft := 0, lebenslang := true, unbedingt := true }] = false`.
* **Vorschlag:** Hypothese `v.lebenslang = false` ergänzen (und die Lücke in `TilgG.Auskunft.abs2` als eigenes Issue melden; dort
  ist sie eine stille Voreinstellung im Sinn von AGENTS.md 3.2).

### 4.2 Befund-Überschriften ohne die Bedingungen der Sätze

* `AustrianLawLean/GSchG/Berufung.lean`, Z. 121–122: „Verdächtige sind nie ausgeschlossen“ gilt nur für § 2 Z 4
  (`verdaechtiger_nie_ausgeschlossen` spricht von `Strafverfahren.schliesstAus`); ein Verdächtiger kann nach § 2 Z 1 bis 3
  ausgeschlossen sein. Vorschlag: „… nach § 2 Z 4 nie ausgeschlossen“.
* `AustrianLawLean/GSchG/Listen.lean`, Z. 88–90: „Höchstens fünf Verhandlungen im Jahr“; `hoechstens_fuenf_verhandlungen`
  setzt voraus, dass die Jahresliste nicht erschöpft ist (§ 13 Abs 6 Satz 2) und jede Verhandlung auf mindestens einen Tag
  geladen ist.

### 4.3 Rechtsprechung zu § 3 Z 6 übersehen (in einem gelesenen Volltext)

* **Datei:** `AustrianLawLean/GSchG/Berufung.lean`, Z. 67–70 („GSchG §3“ ohne Treffer), Z. 139–140 (Nicht modelliert: „wer
  Bediensteter nach § 3 Z 6 ist“).
* OGH 13 Os 61/09h (Volltext gelesen, in `GSchG/Listen.lean` zitiert) entscheidet: Die Bezirkshauptmannschaft ist „keineswegs
  … eine nachgeordnete Bundesdienststelle der Bundesministerien für Inneres oder für Justiz iSd § 3 Z 6 GSchG, sondern … eine
  erstinstanzliche Landesbehörde, die auch Angelegenheiten der Bundesverwaltung besorgt“. Die Normsuche fand das nicht, weil der
  Rechtssatz nur bei § 15 Abs 2 verschlagwortet ist. Vorschlag: im Kopf als Rechtsprechung zu § 3 Z 6 nennen (Docstring von
  `Stellung.innenOderJustiz`), ggf. ein Beispiel.

### 4.4 Anführungszeichen um nicht wörtliche Wendungen

In `AustrianLawLean/GSchG/Berufung.lean` stehen in Anführungszeichen Wendungen, die so nicht im Gesetz oder Urteil stehen:
Z. 204 „weist gerichtliche Verurteilungen auf, die …“ (Gesetz: „die gerichtliche Verurteilungen aufweisen, die …“);
Z. 81 und 383 „können sich berufen“ (Quelle: „berufen können“ bzw. „… berufen“); Z. 134 „Umstände, die geeignet sind, …“
(Gesetz: „Umstände darlegen, die geeignet sind“); Z. 370 „nicht bestimmbaren Teils des Jahres“ (Quelle: „nicht bestimmbaren
Teil des Jahres“); Z. 380–381 „unverhältnismäßige Belastung“, „keine ausreichende Unterstützung“ (Paraphrasen). In
`AustrianLawLean/GSchG/Listen.lean`, Z. 70–71, steht „(zu RS0119077, Beisatz T1)“ vor einem Zitat, das nicht der Beisatz,
sondern ein anderer Satz des Volltexts ist. Vorschlag: wörtlich zitieren oder die Anführungszeichen weglassen.

### 4.5 Rechtsprechungssätze, die nur Definitionen entfalten, sind nicht ausgewiesen

`rs0119077_zweifel_genuegen_nicht` (Beweis `rw [h]; decide`) und `verworfen_keine_belastung` (die `.nein` stehen wörtlich in
`Vorbringen.beitrag`) heißen im Kopf „Rechtsprechungssatz“, folgen aber unmittelbar aus den Definitionen. PAKET.md verlangt,
solche Sätze im Docstring *ausgewiesen* zu nennen (wie es `rs0122934_beginn_entscheidet` für seinen allgemeinen Teil tut).

### 4.6 `Vorbringen.beruf` verallgemeinert eine Einzelfallwürdigung

`AustrianLawLean/GSchG/Berufung.lean`, Z. 367–369: „Zugehörigkeit zu einer Berufsgruppe … und die daraus folgenden Einbußen,
auch des Dienstgebers“ ergibt stets `.nein`. VwGH 2000/19/0154 sagt „grundsätzlich“ (X04) und befreit „im Einzelfall“ (X01);
im Volltext waren die Einbußen des Dienstgebers nicht unverhältnismäßig, weil sie die bei Heranziehung des Arztes selbst nicht
überstiegen. Wirtschaftliche Belastung „für … Dritte“ nennt § 4 Z 2 ausdrücklich. Die Grenze zu `Vorbringen.unverzichtbar` ist
im Docstring nicht scharf; Vorschlag: `.beruf` auf „die bloße Berufszugehörigkeit und die gewöhnlichen Einbußen jeder
Abwesenheit“ beschränken und auf `.unverzichtbar` verweisen.

### 4.7 `vierteljahresSitzungRechtzeitig` ohne Schutz für `q`

`AustrianLawLean/GSchG/Listen.lean`, Z. 250–254: Der Docstring sagt „`q` (2, 3 oder 4)“, die Funktion nimmt jedes `q`. Für
`q = 1` ergibt sie den 4. Dezember des Vorjahres (strenger als § 13 Abs 1 Satz 1 mit dem 7. Dezember, `ersteSitzungRechtzeitig`),
für `q = 0` rechnet sie mit Monat 0. Vorschlag: `q` als eigener Typ oder `Option`.

### 4.8 Kleinigkeiten

* `AustrianLawLean/GSchG/Berufung.lean`, Z. 183: Tippfehler „Beschuldiger“ (statt „Beschuldigter“).
* `AustrianLawLean/Fragen/Schoeffen.lean`, `frage_vierundsechzig` (Z. 22–27): „Das Alter allein ist auch kein Befreiungsgrund
  nach § 4“ steht nicht im Lean-Satz (im Modell wäre es `Vorbringen.sonstiges` mit einer Wertung); die Frage „bis ich 66 bin“
  passt schlecht zur Antwort, denn die Pflicht reicht bis Ende 2028, also über den 66. Geburtstag (März 2028) hinaus.

---

## Hinweise (keine Funde)

* **Stütze für § 1 Abs 2:** Im Volltext von VwGH 99/10/0048 hat die belangte Behörde genau die Lesart des Moduls vertreten (der
  Beschwerdeführer vollendete das 65. Lebensjahr im September 2000; das habe „auf seine Berufung keinen Einfluss“). Der VwGH ist
  darauf nicht eingegangen; als Behördenauffassung könnte es bei `frage_vierundsechzig` stehen.
* **Mögliche Spannung (Materialien):** § 3 Z 7 sagt „keinen Hauptwohnsitz im Inland“, VwGH 99/10/0048 X02 nach den Materialien
  „Auslandsösterreicher …, die gar keinen Wohnsitz in Österreich haben“. Wer nur einen Nebenwohnsitz in Österreich hat, fällt
  nach dem Wortlaut unter Z 7; die Wendung des VwGH ist im Fall obiter (der Beschwerdeführer hatte einen Hauptwohnsitz). Das
  Modell folgt dem Wortlaut; ein Eintrag unter `## Spannungen` wäre möglich, ist aber nicht zwingend.
* **Materialien:** VwGH 99/10/0048 zitiert die ErläutRV selbst als „1193 BlgNR XVII. GP“; das stützt die Korrektur im Kopf von
  `GSchG/Berufung.lean` (Z. 56–57) besser als die Angabe zur Stammfassung allein.
* **Webseiten-Bau:** Einige Namen in Code-Schrift sind Parameter, keine Deklarationen (`jetzt`, `anfall`, `unterstuetzung`,
  `besondereUmstaende`); vor dem Commit `verify/check_links.sh` laufen lassen (nicht geprüft).
* Die Auslosungs-Lesart „abgerundet“ (`auszulosen`) bestimmt den Befund „erst ab 200 Personen wird jemand ausgelost“ allein;
  das ist im Befund als Lesart gekennzeichnet und deshalb kein Fund.

## Erledigung

| Fund | Erledigung |
|---|---|
| 2.1 `frage_aerztin` | Antwort neu: „nicht schon wegen des Berufs“, nennt § 4 Z 1 und Z 2 zweiter Fall und die Annahmen aus `lageAus`; der Satz zeigt zusätzlich, dass die Befreiung bei offener Gefährdung offen bleibt. |
| 3.1 `zweifelDargelegt` | Entfernt. Neu `Enthebungsantrag` mit der Tatsache „vor Beginn der Vernehmung“ und der eigenen Wertung `umstaendeGeeignet`; `enthebungsantrag` prüft die Frist vor der Wertung (`enthebungsantrag_frist`). Annahme (5) im Kopf neu gefasst. |
| 3.2 RS0119077 T1 | Beisatz T1 und die Stellen aus dem Volltext von 13 Os 61/09h (besonderes Verfahren, willkürliche Abweichung) in den Kopf aufgenommen. Neu `Ruege` und `ruegeTraegt` (Zweifel: nein; zu Unrecht in der Liste: nein; willkürliche Abweichung: Wertung). `rs0119077_ruege` ersetzt die alten Sätze und ist als ausgewiesen gekennzeichnet; das Beispiel mit der Richterin zeigt jetzt, dass auch feststehendes Fehlen die Rüge nicht trägt. Kein Eintrag unter `## Spannungen`: der Wortlaut des § 345 Abs 1 Z 1 StPO ist nicht gelesen, ohne ihn lässt sich die Spannung nicht belegen (offener Punkt im PR-Text). |
| 3.3 `geschworene_viermal` | Docstring und Befund auf „das Vierfache genügt“ abgeschwächt; neu `viermal_nicht_minimal` (die Gegenbeispiele des Reviews), die Aufrundungs-Lesart `hauptdienstlisteSollErfuelltGerundet` und der Äquivalenzsatz `lesarten_hauptdienstliste` (gleich, wenn die Laienrichtertage durch fünf teilbar sind) mit `lesarten_beispiel`; die Bruch-Lesart steht unter den Annahmen. |
| 3.4 allein erziehend mit Unterstützung | `Vorbringen.beitrag` gibt jetzt nur bei Unterstützung `nein` (und unmündigem Kind) `ja`, sonst `offen` (kein Umkehrschluss); damit auch monoton im Alter des Kindes. `vwgh_99_10_0048_alleinerziehend` angepasst (mit Unterstützung: offen). |
| 3.5 Fortsetzungspflicht | Neu `mussFortsetzen` (§ 14 Abs 3 Satz 2) und `fortsetzung_ohne_obergrenze` (ausgewiesen); `frage_neun_tage`, `jahreswechsel` und `fall_verhandlung` verwenden sie; die Frage nennt den Satz ausgewiesen. |
| 3.6 Annahmen aus `lageAus` | In `vwgh_2000_19_0154`, `vwgh_99_10_0048_ausland`, `vwgh_99_10_0048_alleinerziehend`, `frage_alleinerziehend`, im Befund und im Fall genannt. |
| 4.1 lebenslang | Annahme `v.lebenslang = false` in `kurze_strafe_schliesst_nicht_aus`, Begründung im Docstring; die Lücke in `TilgG.Auskunft.abs2` ist als offener Punkt im PR-Text vermerkt (Modul nicht Teil dieses Beitrags). |
| 4.2 Befund-Überschriften | „nach § 2 Z 4“ ergänzt; „höchstens fünf Verhandlungen“ mit den Bedingungen (nicht erschöpft, je mindestens ein Tag). |
| 4.3 § 3 Z 6 | 13 Os 61/09h zur Bezirkshauptmannschaft im Kopf und im Docstring von `Stellung.innenOderJustiz`. |
| 4.4 Anführungszeichen | Zitate wörtlich gemacht (§ 2 Z 3, „nicht bestimmbaren Teil des Jahres“) oder Anführungszeichen entfernt (Paraphrasen in `Vorbringen.beitrag`, „berufen“); der Hinweis auf T1 in `GSchG/Listen.lean` richtiggestellt. |
| 4.5 ausgewiesen | `verworfen_keine_belastung` und `rs0119077_ruege` als ausgewiesen gekennzeichnet; der alte Satz entfällt. |
| 4.6 `Vorbringen.beruf` | Auf die bloße Berufszugehörigkeit und gewöhnliche Einbußen beschränkt, mit Verweis auf `unverzichtbar` für besonders gelagerte Umstände. |
| 4.7 `q` | Eigener Typ `WeiteresViertel` (zweites, drittes, viertes) mit `ersterMonat`. |
| 4.8 Kleinigkeiten | Tippfehler behoben; `frage_vierundsechzig` fragt jetzt nach dem Ausschluss wegen des Alters, die Aussage zu § 4 ist entfernt. |
| Hinweis § 1 Abs 2 (Behördenauffassung in 99/10/0048) | Nicht übernommen: Die Behörde schrieb „im ersten Jahr … vollendeten“, das ist eine andere Wendung als „zu Beginn des ersten Jahres“, und der VwGH ging darauf nicht ein; als Stütze ungeeignet. |
| Hinweis XVII. GP | Im Kopf ergänzt (VwGH 99/10/0048 zitiert „1193 BlgNR XVII. GP“). |
| Hinweis § 3 Z 7 / Nebenwohnsitz | Nicht als Spannung aufgenommen: Die Wendung des VwGH ist im Fall nicht tragend (der Beschwerdeführer hatte einen Hauptwohnsitz); das Modell folgt dem Wortlaut. |

Keine Rechtsauskunft. Siehe README.
