import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Fischereigesetz 2020: Tiroler Fischerkarte ab 14 Jahren

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 17. Dezember 2026, § 16 (`LTI40050113`), § 17 (`LTI40046284`), § 18 (`LTI40045324`), § 28 (`LTI40045334`), § 31 (`LTI40045337`), § 32 (`LTI40045338`), § 42 (`LTI40046288`), § 62 (`LTI40045368`), § 66 (`LTI40045372`); Gesetzesnummer
20000855, ‚Gesetz vom 18. November 2020, mit dem die Fischerei in Tirol geregelt wird (Tiroler Fischereigesetz
2020)‘, LGBl Nr 3/2021. Nach § 66 Abs 2 tritt das Tiroler Fischereigesetz 2002 gleichzeitig mit dem Inkrafttreten
(1. Jänner 2021, § 66 Abs 1) außer Kraft; dieser Vorgänger ist nicht modelliert.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 16 Abs 2:** „Eine Tiroler Fischerkarte darf nur an Personen ausgestellt werden, die das 14. Lebensjahr
  vollendet haben, und fachlich geeignet im Sinn des Abs. 3 sind.“
* **§ 16 Abs 3:** Der Nachweis der fachlichen Eignung kann durch ein Zeugnis über die Fischerprüfung (§ 17) oder die
  Fischereiaufsichtsprüfung (§ 42) erbracht werden (lit a), ebenso durch die weiteren Zeugnisse und Nachweise der folgenden
  litterae (etwa Prüfung in einem anderen Land, gleichwertige Ausbildung, Facharbeiterprüfung).
* **§ 18 Abs 1:** Die Ausstellung der Tiroler Fischerkarte ist „trotz Vorliegens der Voraussetzungen nach § 16“ Personen zu
  versagen, auf die einer der Gründe lit a bis e zutrifft. Die Dauer der Versagung ist je Grund begrenzt: lit a (schwerwiegende
  oder wiederholte Übertretung, bestraft) und lit e (Versagung oder Entzug in einem anderen Land oder Staat) „zumindest für ein Jahr,
  längstens jedoch für drei Jahre“; lit c (gerichtliche Verurteilung nach §§ 137 ff StGB) und lit d (Disziplinarstrafe des strengen
  Verweises) „zumindest für ein Jahr, längstens jedoch für sechs Jahre“; lit b (Aberkennung nach § 62 Abs 5) trägt keine
  solche Dauer. Der letzte Satz nimmt lit a, c, d und e aus, wenn die Versagung wegen Geringfügigkeit „außer Verhältnis zu den
  negativen Folgen der Versagung für den Antragsteller stünde“.
* **§ 62 Abs 5:** „Im Straferkenntnis kann auch auf den zeitlichen oder dauernden Verlust der Fähigkeit eine Tiroler Fischerkarte
  oder Gastfischerkarte zu erlangen, erkannt werden.“
* **§ 17 Abs 5:** Zur Fischerprüfung sind Personen zuzulassen, die „im Jahr der Prüfung das 14. Lebensjahr
  vollenden oder vollendet haben“ (nicht modelliert).
* **§ 32 Abs 1 und 2:** Schonzeiten und Brittelmaße setzt die Landesregierung durch Verordnung fest; das Fangen
  während der Schonzeit oder unter dem Brittelmaß ist nach § 32 Abs 2 verboten. Die Schonzeiten selbst sind hier
  nicht modelliert.

## Rechtsprechung

Kein Rechtssatz des VwGH zu §§ 16, 18 Tiroler Fischereigesetz 2020 gefunden. Die Rechtssätze VwGH Ro 2017/03/0012 und 86/03/0134 betreffen Vorgängerfassungen (Tiroler Fischereigesetze 1925, 1952, 2002) und andere Paragraphen. Die einzige gefundene Entscheidung, LVwG Tirol LVwG-2026/50/0987-4 vom 17. 6. 2026 (ECLI:AT:LVWGTI:2026:LVwG.2026.50.0987.4), betrifft den Nachweis der fachlichen Eignung nach § 16; sie ist kein Höchstgericht und wird hier nicht herangezogen (RIS-Abfragen am 17. 12. 2026).

## Befunde

* **Ausstellung erst ab 14 (`tirolKarteVoraussetzungen_unter_vierzehn`):** Die Karte setzt nach § 16 Abs 2 das vollendete
  14. Lebensjahr und die fachliche Eignung voraus. Unter 14 liegen die Voraussetzungen im Modell nicht vor, auch mit Eignung
  und gleich, wie § 18 Abs 1 bewertet ist.
* **Eignung als Tatsache:** `geeignet` übernimmt das Modell als Parameter; ob ein Zeugnis nach § 16 Abs 3 vorliegt,
  wird nicht geprüft.
* **Versagung trotz Voraussetzungen (§ 18 Abs 1, `tirolKarteVoraussetzungen_aberkannt`, `tirolKarteVoraussetzungen_grund`):**
  Die Ausstellung ist trotz Vorliegens der Voraussetzungen nach § 16 Personen zu versagen, auf die einer der Versagungsgründe
  des § 18 Abs 1 lit a bis e zutrifft. Lit b (Aberkennung nach § 62 Abs 5) versagt, solange der Verlust besteht, ohne die
  Ausnahme des letzten Satzes. Wann ein zeitlicher Verlust (§ 62 Abs 5: „zeitlichen oder dauernden Verlust“) endet, rechnet
  `litB` in `TirFischG/Versagung.lean`: mit seinem letzten Tag (Lesart, dort mit Gegenlesart). Für lit a, c, d und e ist die Dauer zu bemessen (mindestens ein Jahr;
  höchstens drei Jahre bei lit a und e, höchstens sechs Jahre bei lit c und d), und der letzte Satz nimmt die Versagung aus, wenn sie
  außer Verhältnis stünde; beides führt das Modell als Wertung (`versagungACDE`). Das Modell bündelt die vier Gründe in einem
  `grund` und einer Wertung `dauerLaeuft`; bei einem einzigen Grund ist das eine Wertung je Merkmal, beim Zusammentreffen von
  Gründen mit verschiedener Höchstdauer fasst sie diese zusammen, was das Modell nicht trennt. In `versagungACDE` stecken Mindest- und
  Höchstdauer in der Wertung; `TirFischG/Versagung.lean` rechnet sie je Grund. Liegt kein Grund vor, kommt es auf diese Wertungen nicht an
  (`tirolKarteVoraussetzungen_ohne_grund`).
* **Gastfischerkarte (§ 31 Abs 2 lit a):** Auch die Gastfischerkarte darf nur an Personen ausgegeben werden, die „das 14. Lebensjahr vollendet haben“;
  das Modell bildet sie nicht ab.
* **Begleitfischen unter 14 (§ 28 Abs 2 lit a):** Personen unter 14 Jahren (und Personen mit physischer oder
  psychischer Einschränkung nach lit b) dürfen mit schriftlicher Zustimmung des Fischereiausübungsberechtigten ohne
  die Voraussetzungen nach § 28 Abs 1 fischen, wenn sie von einer Person begleitet werden, die rechtmäßig fischt.
  Das Modell erfasst nur die Ausstellung der Karte, nicht diese Begleitregel.

**Reichweite:** `ja` heißt nur: die in § 16 Abs 2 und § 18 Abs 1 geprüften Voraussetzungen liegen vor; Zuständigkeit
(§ 16 Abs 1), Nachweis (§ 16 Abs 3) und Antrag sind nicht geprüft.

## Nicht modelliert

* § 16 Abs 1, 3 und 4 (Zuständigkeit, Nachweis der Eignung, JAFAT); § 17 (Fischerprüfung, Zulassung ab 14 im Jahr der
  Prüfung); § 18 Abs 1 lit a, c, d und e im Einzelnen (nur als Tatsache `grund`; die Gründe sind gebündelt) und die Bemessung der Dauer
  (die Rahmen von einem Jahr bis drei oder sechs Jahren rechnet `TirFischG/Versagung.lean`), § 18 Abs 2 und 3
  (Einziehung, Verständigung; den Neubeginn der Dauer nach Abs 2 Satz 2 rechnet `TirFischG/Versagung.lean`); § 28 (Begleitfischen); § 31 (Gastfischerkarte, ab 14); § 32 (Schonzeiten und Brittelmaße, Verordnung);
  § 62 Abs 5 nur als Grundlage der Tatsache `aberkannt` (Straferkenntnis, Verlust der Fähigkeit), nicht als eigene Prüfung (Beginn und Ende
  eines zeitlichen Verlusts: `TirFischG/Versagung.lean`).
-/

-- Modultabelle: Tiroler Fischereigesetz 2020 §§ 16, 18 (Fischerkarte ab 14) | `tirolKarteVoraussetzungen`, `versagungACDE`

namespace AustrianLawLean.TirFischG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 18 Abs 1 lit a, c, d und e mit den beiden letzten Sätzen: Ist die Ausstellung nach einem dieser Gründe zu versagen?
`grund` (Tatsache): einer der Gründe lit a, c, d oder e liegt vor (Bestrafung, Verurteilung, Disziplinarstrafe, Versagung in
einem anderen Land). `dauerLaeuft` (Wertung): die nach dem vorletzten Satz zu bemessende Dauer läuft noch (mindestens ein Jahr; höchstens drei Jahre
bei lit a und e, sechs Jahre bei lit c und d). `ausserVerhaeltnis` (Wertung): die Versagung stünde nach dem letzten Satz wegen
Geringfügigkeit außer Verhältnis zu ihren Folgen. **Bündelung:** Vier Gründe mit zwei verschiedenen Höchstdauern gehen als ein `grund`
und eine Wertung `dauerLaeuft` ein; bei einem einzigen Grund ist das eine Wertung je Merkmal, beim Zusammentreffen mehrerer Gründe
kann sie nicht beide Fristen einzeln tragen. Die Bemessung der Dauer (auch die Mindestdauer von einem Jahr) ist nicht ausgerechnet. -/
def versagungACDE (grund : Bool) (dauerLaeuft ausserVerhaeltnis : Wertung) : Wertung :=
  und (ofBool grund) (und dauerLaeuft (nicht ausserVerhaeltnis))

/-- § 16 Abs 2 und § 18 Abs 1: Liegen die Voraussetzungen der Ausstellung vor, und steht kein Versagungsgrund entgegen?
`ja` heißt nur das (nicht: dass die Karte ausgestellt wird; Zuständigkeit nach § 16 Abs 1, Nachweis nach § 16 Abs 3 und
Antrag sind nicht geprüft). § 16 Abs 2 verlangt das vollendete 14. Lebensjahr und fachliche Eignung (`geeignet`, Tatsache;
`alter` in vollendeten Jahren). § 18 Abs 1 lit b (`aberkannt`, Tatsache: der Verlust der Fähigkeit, eine Karte zu erlangen, nach
§ 62 Abs 5 besteht noch; wann ein zeitlicher Verlust endet, rechnet `TirFischG.litB`) versagt ohne die Ausnahme des
letzten Satzes; die übrigen Gründe gehen über `versagungACDE` ein. Feststehend schlägt offen:
Fehlt Alter oder Eignung oder ist lit b erfüllt, ist das Ergebnis `nein`, auch wenn eine Wertung offen ist. -/
def tirolKarteVoraussetzungen (alter : Nat) (geeignet aberkannt grund : Bool) (dauerLaeuft ausserVerhaeltnis : Wertung) :
    Wertung :=
  und (ofBool (decide (14 ≤ alter) && geeignet && !aberkannt)) (nicht (versagungACDE grund dauerLaeuft ausserVerhaeltnis))

/-- § 16 Abs 2: unter 14 liegen die Voraussetzungen nicht vor, gleich wie § 18 bewertet ist (ausgewiesen: folgt aus der Definition). -/
theorem tirolKarteVoraussetzungen_unter_vierzehn (alter : Nat) (g a gr : Bool) (d v : Wertung) (h : alter < 14) :
    tirolKarteVoraussetzungen alter g a gr d v = nein := by
  have h3 : ¬ 14 ≤ alter := by omega
  cases d <;> cases v <;> cases gr <;> simp [tirolKarteVoraussetzungen, versagungACDE, h3, ofBool, und, nicht]

/-- § 18 Abs 1 lit b: solange der Verlust der Fähigkeit nach § 62 Abs 5 besteht (`aberkannt`), liegen die Voraussetzungen nicht
vor; die Ausnahme des letzten Satzes gilt für lit b nicht. Über einen abgelaufenen zeitlichen Verlust sagt der Satz nichts (ausgewiesen: entfaltet die Definition). -/
theorem tirolKarteVoraussetzungen_aberkannt (alter : Nat) (g gr : Bool) (d v : Wertung) :
    tirolKarteVoraussetzungen alter g true gr d v = nein := by
  cases g <;> cases d <;> cases v <;> cases gr <;> simp [tirolKarteVoraussetzungen, versagungACDE, ofBool, und, nicht]

/-- § 16 Abs 2 und § 18 Abs 1: ab 14, mit Eignung und ohne Grund nach lit a bis e liegen die geprüften Voraussetzungen vor,
gleich wie Dauer und Verhältnismäßigkeit bewertet wären (ausgewiesen: folgt aus der Definition). -/
theorem tirolKarteVoraussetzungen_ohne_grund (alter : Nat) (d v : Wertung) (h : 14 ≤ alter) :
    tirolKarteVoraussetzungen alter true false false d v = ja := by
  cases d <;> cases v <;> simp [tirolKarteVoraussetzungen, versagungACDE, h, ofBool, und, nicht]

/-- § 18 Abs 1 letzter Satz: liegt ein Grund nach lit a, c, d oder e vor und läuft die Dauer, entscheidet die
Verhältnismäßigkeit: `ja` (außer Verhältnis) heißt keine Versagung, `nein` Versagung, `offen` bleibt offen (ausgewiesen: entfaltet die
Definition). -/
theorem tirolKarteVoraussetzungen_grund (alter : Nat) (v : Wertung) (h : 14 ≤ alter) :
    tirolKarteVoraussetzungen alter true false true ja v = v := by
  cases v <;> simp [tirolKarteVoraussetzungen, versagungACDE, h, ofBool, und, nicht]

example : tirolKarteVoraussetzungen 13 true false false nein nein = nein := by decide
example : tirolKarteVoraussetzungen 13 true false false offen offen = nein := by decide
example : tirolKarteVoraussetzungen 14 true false false nein nein = ja := by decide
example : tirolKarteVoraussetzungen 14 false false false nein nein = nein := by decide
example : tirolKarteVoraussetzungen 14 true true false nein ja = nein := by decide
example : tirolKarteVoraussetzungen 14 true false true ja nein = nein := by decide
example : tirolKarteVoraussetzungen 14 true false true ja ja = ja := by decide
example : tirolKarteVoraussetzungen 14 true false true offen nein = offen := by decide
example : tirolKarteVoraussetzungen 14 true false true nein nein = ja := by decide

end AustrianLawLean.TirFischG
