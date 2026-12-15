# Review: FSG Vormerksystem, Allaussagen und Fragen (2026-12-16)

Gemini nicht verfügbar; Prüfung durch einen Claude-Subagenten.

Geprüft (nur gelesen, nichts gebaut, kein RIS-Zugriff; Wortlaute aus dem Kopf von `AustrianLawLean/FSG/Vormerksystem.lean`):
`AustrianLawLean/FSG/VormerksystemAllaussagen.lean`, `AustrianLawLean/Fragen/Vormerkungen.lean`, nach `.agents/skills/semantische-pruefung/SKILL.md`.

Ergebnis in Kürze: Keine verdrehte Ungleichung (Klasse 1) und kein direkter Widerspruch zwischen Satz und Prosa (Klasse 2) gefunden. Alle Sätze habe ich von Hand
gegen die Definitionen `paare`, `dritteImFenster`, `zweiteImFenster`, `folgeAus`, `folge` nachgerechnet, ebenso jedes `decide`-Beispiel und jede Frage (Zahlen stimmen).
Die Funde betreffen überzogene Formulierungen und fehlende Randfälle.

## Funde

### 1. Klasse 3: Befund `z14_ohne_zweite` schreibt die Lesart dem Wortlaut zu
Datei `VormerksystemAllaussagen.lean`, Kopf (Zeilen 46 bis 47) und Docstring von `z14_ohne_zweite`.
Der Befund sagt „Das folgt dem Wortlaut von § 30a Abs 4 Satz 2“. Der Wortlaut („Wurde innerhalb dieses zweijährigen Zeitraumes ein zweites Vormerkdelikt begangen, so verlängert sich
der Zeitraum auf drei Jahre“) sagt nicht, wo der Zeitraum beginnt; dass er am früheren der beiden Delikte anknüpft und das neue Delikt bis `min + 36` reicht, ist die Lesart des Modells
(dieselbe Lesart steht auch hinter Befund 1 „Das Fenster beginnt nie neu mit dem zweiten Delikt“). Zudem wird die Wortlaut-Wiedergabe des Satzes 2 dort korrekt zitiert, aber nicht als Lesart markiert.
Vorschlag: „Das entspricht der Lesart des Modells (Zeitraum beginnt mit dem ersten Delikt), die dem Wortlaut von … folgt; ob die Verwaltungspraxis anders zählt, ist nicht geprüft“; ebenso bei Befund 1.
Die Überschrift „nicht ‚strenger‘ im Sinn eines kleineren Fensters“ ist missverständlich (gemeint: Das Fenster ist größer, Z 14 impliziert die zweite Vormerkung nicht); besser „Z 14 gilt auch dort, wo ein einzelnes früheres Delikt schon außerhalb des Zwei-Jahres-Fensters läge“.

### 2. Klasse 3: Kopf behauptet „für alle Registerstände“, die geschlossenen Formeln gelten nur für höchstens zwei frühere Delikte
Datei `VormerksystemAllaussagen.lean`, Kopf (Zeilen 8 bis 9, 25 bis 26).
`ein_fruehere_folge` (genau ein früheres Delikt), `dritte_zwei_gdw`, `dritte_grenzen`, `dritte_nie_bei_langem_abstand`, `nach_fenster_nur_vormerkung` (genau zwei) sind keine Aussagen über alle Register.
Über beliebige Register sprechen nur `zweite_gdw`, `folge_*_gdw` und die Verschiebungssätze, diese aber über die Definitionen `dritteImFenster`/`zweiteImFenster`, nicht über Abstände.
Es gibt weder ein Beispiel noch einen Satz für drei oder mehr frühere Delikte (z. B. `[0, 30, 40]`, `[0, 0, 0]`, `[0, 10, 50]`), obwohl „Nicht modelliert“ die Reihenfolge nur für „längere Listen“ als „nicht untersucht“ nennt.
Vorschlag: „für alle Monate und alle Registerstände“ ersetzen durch „für alle Monate, und für Register mit höchstens zwei früheren Delikten in geschlossener Form“; ein bis zwei `decide`-Beispiele mit drei früheren Delikten ergänzen
(etwa `dritteImFenster { fruehere := [0, 30, 40] } 50` gegen `{ fruehere := [0, 30] }`), oder einen Satz „Z 14 genau dann, wenn ein Paar der Liste …“ (das ist `dritteImFenster` selbst) ausdrücklich so benennen.

### 3. Klasse 3: `fruehere_nach_neuem_ohne_wirkung` deckt nur ein einzelnes Delikt und nur `zweiteImFenster`, der Kopf sagt „beide Fensterprüfungen“
Datei `VormerksystemAllaussagen.lean`, Kopf (Zeilen 18 bis 19) und Zeilen 94 bis 98.
Der Satz ist für `fruehere = [p]` und `zweiteImFenster` bewiesen. Für `dritteImFenster` fehlt ein Satz (die Bedingung `max a b ≤ t` übergeht ein später liegendes Delikt, ist aber nirgends als Satz ausgewiesen; `dritte_zwei_gdw` liefert es für zwei Delikte implizit).
Außerdem verweist der Kopf auf „Annahme (2) im Kopf von `FSG/Vormerksystem.lean`“; diese Annahme sagt nur, die Liste enthalte zu berücksichtigende Vormerkungen, nicht, dass sie zeitlich vor dem neuen Delikt liegen.
Die Voraussetzung „früher als das neue“ ist also eine neue Annahme dieses Moduls.
Vorschlag: Kopf auf „das Zwei-Jahres-Fenster“ einschränken oder `∀ a b t, t < max a b → dritteImFenster {[a,b]} t = false` ergänzen; den Verweis auf Annahme (2) durch „zusätzliche Annahme dieses Moduls“ ersetzen.

### 4. Klasse 3: Z 15 hat im Modell kein Zeitfenster; das ist weder bewiesen noch ausgewiesen
Dateien `VormerksystemAllaussagen.lean` (`folge_z15_gdw`, Kopf „Vorrang“), `Fragen/Vormerkungen.lean` (`frage_nachschulung_bei_z15`).
Nach `folge_z15_gdw` gilt Z 15 genau, wenn kein Z 14 vorliegt und `massnahmeBereits = true`; weder Monat noch `fruehere` gehen ein (auch `{ massnahmeBereits := true }` mit leerer Liste und beliebigem Monat ergibt Z 15).
§ 30a Abs 4 Satz 1 verlangt aber ausdrücklich, dass die Z-15-Folgen nur eintreten, wenn die Delikte innerhalb von zwei (drei) Jahren begangen wurden; das Modell verlagert das in die Eingabe `massnahmeBereits`
(Annahme (2) und Parameter in `Vormerksystem.lean`). Der Kopf der neuen Datei nennt Z 15 beim Abschnitt „Fenster“ aber ohne diesen Hinweis; die Frage nennt ihn nur halb („Ob das Delikt zu berücksichtigen ist, ist im Modell Eingabe“).
Vorschlag: im Kopf unter „Vorrang“ und unter „Nicht modelliert“ festhalten: „`massnahmeBereits` trägt die Fristprüfung des § 30a Abs 4 selbst; das Modell prüft sie bei Z 15 nicht (`folge { massnahmeBereits := true } { monat := 1000 } = .bestimmteTatsacheZ15`)“, und dieses Beispiel als `example` ergänzen.
Entsprechend in der Frage: „zu berücksichtigen heißt: innerhalb der Frist des § 30a Abs 4; das prüft das Modell hier nicht“.

### 5. Klasse 4: Die Fenster-Lesart ist als Lesart gekennzeichnet, aber Untergrenze, Monatsraster und die „sofern“-Klausel fehlen
Datei `VormerksystemAllaussagen.lean`, Kopf (Zeilen 11 bis 19) und Docstring `zweite_gdw`.
(a) Positiv: „höchstens 24 (36) Monate“ ist ausdrücklich „Lesart“, beide Enden inklusive sind durch `zweite_grenzen` (`p + 24` ja, `p + 25` nein, `p` ja) und `dritte_grenzen` belegt, der Wortlaut § 30a Abs 4 steht richtig im Kopf.
(b) Das Monatsraster kann in beide Richtungen abweichen (Delikt 1. 1. und Delikt 31. 1. zwei Jahre später: Modell Monat 0 und 24 = im Fenster, tagesgenau knapp außerhalb; umgekehrt kann ein Abstand von 24 Monaten und 30 Tagen im Raster als 24 erscheinen). Der Kopf nennt nur „tagesgenaue Fristen nicht modelliert“; die Richtung der möglichen Abweichung fehlt, und dass die Untergrenze „gleicher Monat zählt“ (`p ≤ t`) eine eigene Lesart ist, steht nirgends.
(c) Das Zitat von § 30b Abs 1 Z 2 bricht nach „(§ 30a Abs. 4)“ ab, ohne `[…]`; der Nebensatz „sofern wegen des ersten Deliktes nicht bereits eine Maßnahme gemäß Z 1 angeordnet wurde“ gehört zur Z 2 und wird weder zitiert noch unter „Nicht modelliert“ erwähnt (er steckt im Parameter `massnahmeBereits`, der aber Z 15 auslöst, nicht Z 2).
Vorschlag: Zitat mit `[…]` kennzeichnen und die „sofern“-Klausel in „Nicht modelliert“ aufnehmen; einen Satz zur Rastergrenze ergänzen („gleicher Monat zählt als im Fenster“).

### 6. Klasse 4: `tateinheit_nie_milder` und `massnahme_bereits_nie_milder` gelten nur für den `rang`
Datei `VormerksystemAllaussagen.lean`, Kopf (Zeile 31) und Docstrings (Zeilen 233, 242).
„Nie milder“ ist bewiesen als `rang ≤ rang`; `Folge.rang` setzt `abstandVonMassnahme` und `besondereMassnahme` gleich (Rang 1). Ob Abstand milder ist als eine besondere Maßnahme, entscheidet der Satz also nicht (das Modell hält Abstand und Maßnahme für gleichrangig, die Wirkung für den Betroffenen ist verschieden).
Vorschlag: im Kopf und in den Docstrings „(nach `Folge.rang`, Abstand und Maßnahme zählen gleich)“ ergänzen.

### 7. Klasse 4: Fehlende Randfälle und Gegenbeispiele
Datei `VormerksystemAllaussagen.lean`.
Es fehlen: (i) ein Beispiel, in dem Z 14 bei `t = max a b` gerade noch gilt und bei `t = max a b - 1` nicht (die Untergrenze des Drei-Jahres-Fensters ist nur aus `dritte_zwei_gdw` ableitbar, `dritte_grenzen` sichert nur das obere Ende; der Kopf nennt das „scharf“);
(ii) ein Beispiel für den Abstand der beiden früheren genau 24 (ja) und 25 (nein) bei gleichzeitig offenem dritten Fenster, wo es auch die Folge (nicht nur `dritteImFenster`) zeigt: `[0, 25]` bei 30 ergibt wegen `zweite` eine besondere Maßnahme, nicht eine Vormerkung (das steht zwar in `Vormerksystem.lean`, nicht aber hier);
(iii) ein Beispiel mit `monat` kleiner als die früheren Delikte für die ganze `folge` (nicht nur `zweiteImFenster`);
(iv) ein Beispiel `massnahmeBereits := true` mit leerer Liste (siehe Fund 4);
(v) ein Beispiel, das zeigt, dass im Monat 37 nach Delikten 0 und 24 nicht die Vormerkung, sondern wegen `zweite` die besondere Maßnahme folgt (Befund 1 sagt „im Monat 37 nicht mehr“ und meint Z 14; ein Leser kann „nicht mehr“ als „nur Vormerkung“ lesen).
Vorschlag: je ein `decide`-Beispiel, bei (v) Befundtext „kein Z 14 mehr (es bleibt die besondere Maßnahme nach der zweiten Vormerkung)“.

### 8. Klasse 4: Frage `frage_drittes_delikt` spricht von „Entziehung“, das Modell liefert die bestimmte Tatsache
Datei `Fragen/Vormerkungen.lean`, Zeilen 23 bis 25.
Die Frage fragt, ob das dritte Delikt „die Entziehung (§ 7 Abs 3 Z 14 FSG) auslösen“ kann; das Modell beweist nur `.bestimmteTatsacheZ14` (Verkehrsunzuverlässigkeit); die Entziehung nach § 25 ist ausdrücklich nicht modelliert.
Die Antwort nennt ferner nicht, dass beide früheren Delikte rechtskräftig bestraft und zu berücksichtigen sein müssen, und der Test deckt nur den Fall zweier Delikte im selben Monat (die Antwort „bis 36 Monate nach dem ersten“ gilt im Modell allgemein für `a ≤ b ≤ a + 24`, belegt ist aber nur `[0, 0]`).
Vorschlag: „… die bestimmte Tatsache nach § 7 Abs 3 Z 14 (Verkehrsunzuverlässigkeit, Entziehung folgt nach § 25, nicht modelliert) auslösen“ und eine Zeile „(Rechtskraft der Bestrafungen ist hier vorausgesetzt)“; optional zweites Beispiel `[0, 24]` bei 36 und 37.
Die drei Fragen sind sonst konsistent mit den Sätzen (Ja / bis 36 Monate / Nein), Annahmen stehen im Kopf der Datei, die Antworten sind nicht gleichförmig.

## Bestätigt (kein Fund)

* `zweite_gdw`, `ein_fruehere_folge`, `dritte_zwei_gdw` (Richtung `≤` und Quantoren, `paare [a,b] = [(min,max)]`), `dritte_grenzen` (Hypothesen `a ≤ b ≤ a + 24` vollständig genannt), `dritte_nie_bei_langem_abstand`, `nach_fenster_nur_vormerkung` (beide Schwellen `a + 36 < t` und `b + 24 < t` sind nötig und genannt), die `folgeAus`-Hilfssätze und alle `folge_*_gdw`-Sätze stimmen mit Docstring und Kopf überein.
* `nachschulung_aendert_nur_massnahme` / `begleitend_aendert_nur_massnahme`: Aussage („nur besondere Maßnahme wird zum Abstand“) deckt sich mit dem Satz; § 30b Abs 2 Z 1 vorangestellt entspricht dem Wortlaut.
* `folge_zeitverschiebung`: gilt für Verschiebung nach oben (`k : Nat`); der Kopf übertreibt nicht.
* Alle `decide`-Beispiele und alle Frageantworten habe ich von Hand nachgerechnet und für richtig befunden.
* `AustrianLawLean.lean` importiert beide neuen Dateien (Zeilen 1466 und 2021).

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Befund `z14_ohne_zweite` als Lesart gekennzeichnet (Beginn des Zeitraums beim früheren Delikt), Überschrift geändert. |
| 2 | Kopf auf „höchstens zwei frühere Delikte“ eingeschränkt; Beispiele mit drei früheren Delikten in `dritte_drei_fruehere`. |
| 3 | Kopf: Annahme als eigene Annahme dieses Moduls, nur für die Zwei-Jahres-Prüfung untersucht; Verweis auf „Annahme (2)“ entfernt. |
| 4 | Neuer Satz `z15_ohne_fenster` mit Beispiel Monat 1000; Grenze im Kopf genannt. |
| 5 | Zusatz „sofern … Z 1 angeordnet wurde“ und Monatsraster (gleicher Monat zählt, Grenze inklusive) im Kopf genannt. |
| 6 | Docstrings von `tateinheit_nie_milder` und `massnahme_bereits_nie_milder`: „nach `Folge.rang`“. |
| 7 | Randfälle (Untergrenze `t = max a b`, Monat davor, `[0, 25]` bei 30, Monat vor den früheren, Monat 37) in `dritte_drei_fruehere`; Befund 1 präzisiert. |
| 8 | Frage: „bestimmte Tatsache“, Rechtskraft genannt, Fall `[0, 24]` erwähnt. |
