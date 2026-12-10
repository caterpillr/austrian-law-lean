import AustrianLawLean.GrStG.Steuer

/-!
# Bodenwertabgabe auf unbebaute Grundstücke (BWAG §§ 1 bis 5, 9)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, Bodenwertabgabegesetz (BWAG; BGBl. Nr. 285/1960,
Gesetzesnummer 10003924). § 1 (`NOR12043599`), § 2 (`NOR12043600`), § 3 (`NOR40013786`), § 4
(`NOR40013787`), § 5 (`NOR12043601`), § 9 (`NOR12044594`). Dazu BewG 1955 § 55 (`NOR12042689`).
Das RIS führt das Gesetz unter dem Kurztitel „Bodenwertabgabegesetz“, die gesetzliche Abkürzung ist
BWAG (seit BGBl. I Nr. 34/2010).

Zitate:
* **§ 1 BWAG:** „Gegenstand der Bodenwertabgabe sind die unbebauten Grundstücke gemäß § 55 des
  Bewertungsgesetzes 1955, BGBl. Nr. 148, einschließlich der Betriebsgrundstücke.“
* **§ 55 Abs 1 und 2 BewG 1955:** „Unbebaute Grundstücke sind mit dem gemeinen Wert zu bewerten.“
  „Als unbebaute Grundstücke gelten auch Grundstücke, auf denen sich Gebäude befinden, deren Wert und
  Zweckbestimmung gegenüber dem Wert und der Zweckbestimmung des Grund und Bodens von untergeordneter
  Bedeutung sind.“
* **§ 2 BWAG:** „Bemessungsgrundlage für die Bodenwertabgabe ist der für den Beginn des jeweiligen
  Kalenderjahres maßgebende Einheitswert des einzelnen Abgabegegenstandes.“
* **§ 3 Abs 1 BWAG:** „Soweit für unbebaute Grundstücke keine Grundsteuer zu entrichten ist, entfällt
  auch die Entrichtung der Bodenwertabgabe.“
* **§ 3 Abs 2 BWAG:** „Die Entrichtung der Bodenwertabgabe entfällt außerdem 1. für unbebaute
  Grundstücke mit einem Einheitswert bis einschließlich 14 600 Euro, 2. für unbebaute Grundstücke, a)
  die im Eigentum von Gebietskörperschaften stehen und nicht Betriebsgrundstücke sind oder b) die im
  Eigentum von gemeinnützigen Bau-, Wohnungs- und Siedlungsvereinigungen stehen, […] oder c) die im
  Eigentum von Vereinigungen stehen, deren statutenmäßige Aufgabe überwiegend die Schaffung von
  Wohnungseigentum ist, […] oder d) die nachhaltig land- und forstwirtschaftlich genutzt werden und für
  die aus diesem Grunde die für land- und forstwirtschaftliche Betriebe vorgesehene Abgabe im Sinne des
  Bundesgesetzes vom 14. Juli 1960, BGBl. Nr. 166, zu entrichten ist oder e) auf denen sich
  Superädifikate befinden oder f) für die ein den flächenmäßig überwiegenden Teil des Grundstückes
  betreffendes Bauverbot oder eine Bausperre besteht.“
* **§ 4 Abs 2 BWAG:** „Für das Kalenderjahr 1962 und die folgenden Kalenderjahre beträgt die
  Bodenwertabgabe 1 vH des maßgebenden Einheitswertes, soweit dieser 14 600 Euro übersteigt.“
* **§ 5 Abs 1 und 2 BWAG:** „Abgabeschuldner ist derjenige, der für den im § 1 bezeichneten
  Abgabegegenstand gemäß § 9 des Grundsteuergesetzes 1955, BGBl. Nr. 149, Schuldner der Grundsteuer
  ist.“ „Bei unbebauten Grundstücken, die als Kleingärten im Sinne des § 1 des Kleingartengesetzes,
  BGBl. Nr. 6/1959, gelten und verpachtet sind, darf die Bodenwertabgabe auf den Pächter nicht
  überwälzt werden.“
* **§ 9 BWAG:** „Wird auf einem der Bodenwertabgabe unterliegenden unbebauten Grundstück ein
  Einfamilienhaus errichtet und erfolgt aus diesem Grunde eine Artfortschreibung, so ist, wenn das
  Einfamilienhaus vom Abgabeschuldner (§ 5) selbst errichtet wurde, die für die letzten fünf Jahre vor
  dem Fortschreibungszeitpunkt erfolgte Festsetzung der Bodenwertabgabe von Amts wegen aufzuheben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde `ris.py judikatur` beim VwGH zu „Bodenwertabgabegesetz“, „BWAbgG“ und „BWAG“ (auch
mit § 4): jeweils 0 Treffer; eine Volltextsuche nach „Bodenwertabgabe“ im RIS (VwGH) findet 31 Rechtssätze aus
den Jahren 1962 bis 1994, keiner zur Berechnung nach § 4 Abs 2 (zwei zur Fassung für 1962 mit dem
zweieinhalbfachen Einheitswert, VwGH 808/63 und 178/63).
* **UFS Klagenfurt, 26. 3. 2010, GZ RV/0049-K/09** (Berufungsentscheidung zur Bodenwertabgabe 2009, Findok;
  der UFS war die Berufungsbehörde der Finanzverwaltung vor dem BFG, kein Gericht): Im Spruch wird die
  Bodenwertabgabe für 2009 „mit € 140,--“ festgesetzt. Die Begründung rechnet: „Maßgebender Einheitswert
  € 28.600,--“, „-frei nach § 3 Abs. 2 Z 1 BWAG € 14.600“, „Bemessungsgrundlage € 14.000“, „Bodenwertabgabe
  1 % € 140,--“. Das ist die Lesart des Modells (1 Prozent nur vom Teil über 14 600 Euro); die Auslegung war
  dort nicht streitig und wird nicht begründet. Eine Entscheidung des VwGH oder eines Verwaltungsgerichts
  dazu fand sich nicht.
* **BMF, Seite „Bodenwertabgabe“** (https://www.bmf.gv.at/themen/steuern/immobilien-grundstuecke/grundbesitzabgaben-einheitsbewertung/bodenwertabgabe.html,
  gelesen am 6. Dezember 2026, am 7. Dezember 2026 wörtlich bestätigt; Verwaltungsinformation, kein
  Erlass, bindet kein Gericht): „Der Steuersatz beträgt 1 Prozent des 14.600 Euro übersteigenden
  Einheitswertes.“ Die Finanzverwaltung rechnet also auch nach der Überschusslesart; eine gerichtliche
  Entscheidung ist das nicht (Issue 89, teilweise).
* **Materialien und Normgeschichte (Issue #89, Stand 10. 12. 2026):** Die Fassung ab 6. 1. 1962
  (BGBl. Nr. 4/1962, NOR40260303) lautet in § 4 Abs 2 „1 v. H. des maßgebenden Einheitswertes, soweit dieser 50.000 S
  übersteigt“, in § 3 Abs 2 Z 1 „bis einschließlich 50.000 S“ (NOR40260297); die Fassung vom 1. 1. 1990
  (NOR12045743) nennt 200.000 S in beiden, die Euro-Fassung 14 600 Euro in beiden. Der Wortlaut „soweit
  dieser … übersteigt“ blieb also bei allen Betragsumstellungen derselbe. Die Erläuternden Bemerkungen
  des Initiativantrags 153/A IX. GP (gescanntes Original, parlament.gv.at,
  gelesen am 10. 12. 2026), der § 4 Abs 2 in der Fassung 1962 so vorschlug, sagen: „Die Bodenwertabgabe soll
  nach dem Entwurf für das Kalenderjahr 1962 und die folgenden Jahre einheitlich 1 vom Hundert des
  maßgebenden Einheitswertes betragen, soweit dieser 50.000 S übersteigt. Der Freibetrag von 50.000 S
  wird allen Abgabepflichtigen zugute kommen. Bei einem Einheitswert zum 1. Jänner 1962 von 100.000 S ist
  daher die Bodenwertabgabe mit 1 vom Hundert von 50.000 S = 500 S zu berechnen.“ Das ist die
  Überschusslesart des Modells (Freibetrag, nicht Schwelle). Es sind Materialien eines Initiativantrags
  (kein Höchstgericht, keine Regierungsvorlage); die Beschlussfassung (Ausschussbericht) wurde nicht
  gelesen. Zum Thema „soweit dieser … übersteigt“ als Freibetrag gibt es keine Entscheidung des
  VwGH oder VfGH (VwGH 2029/63 zu 1962 betrifft nur § 3 Abs 2 Z 1 in der damaligen Fassung).
  Abgefragt (Issue #89, Stand 10. 12. 2026): RIS Judikatur VfGH, Suchwort „Bodenwertabgabe“ (9 Treffer,
  1932 bis 2026, VfGH B310/61 und B502/62 zu Befreiung lit b und c bzw. Kompetenz, nicht zur Berechnung);
  Justiz 0 Treffer; VwGH „Bodenwertabgabe Einheitswert übersteigt“ nur VwGH 2029/63. Eine Suche beim BFG war
  über die OGD-API nicht möglich (die Abfrage der Anwendung Bfg scheiterte am Schema); das BFG ist also ungeprüft.

## Befunde

* **Unter 14 600 Euro nichts (`unter_grenze_befreit`):** Bei einem Einheitswert bis einschließlich
  14 600 Euro (1 460 000 Cent) entfällt die Abgabe (§ 3 Abs 2 Z 1).
* **Ein Prozent nur vom Überschuss (`betrag_ueber_grenze`):** § 4 Abs 2 sagt „1 vH des
  maßgebenden Einheitswertes, soweit dieser 14 600 Euro übersteigt“. „Soweit“ begrenzt die Bemessung auf
  den Teil über 14 600 Euro: Das Modell liest einen Freibetrag, also 1 Prozent von Einheitswert minus
  14 600 Euro. § 3 Abs 2 Z 1 (bis einschließlich 14 600 Euro entfällt die Entrichtung) steht dazu nicht im
  Widerspruch, er stellt nur klar, dass unterhalb der Grenze nichts anfällt. Die andere Lesart (1 Prozent des
  **gesamten** Einheitswerts ab 14 600 Euro und einem Cent, dann wäre § 4 Abs 2 „soweit“ gleich „wenn“) ist
  als `betragGanz` mitgeführt; sie ist nie niedriger (`ueberschuss_nie_mehr`). Die Entscheidung UFS
  RV/0049-K/09 (siehe oben, keine höchstgerichtliche) rechnet mit dem Überschuss, ebenso die
  Materialien zur Fassung 1962 (siehe oben).
* **Befreit, wo keine Grundsteuer anfällt (`ohne_grundsteuer_befreit`):** Wer keine Grundsteuer
  schuldet, schuldet auch keine Bodenwertabgabe (§ 3 Abs 1).
* **Nur unbebaut (`bebaut_kein_gegenstand`):** Ein bebautes Grundstück ist kein Abgabegegenstand.
* **Monoton (`betrag_monoton`):** Ein höherer Einheitswert ergibt nie weniger Abgabe, sofern beide
  Grundstücke nicht befreit sind.
* **Eigenes Einfamilienhaus (`bebauung_hebt_auf`):** Baut der Abgabeschuldner selbst ein Einfamilienhaus
  und kommt es deshalb zur Artfortschreibung, ist die Festsetzung der letzten fünf Jahre aufzuheben
  (§ 9); das Modell gibt die Zahl der aufzuhebenden Jahre an.
* **Schuldner wie bei der Grundsteuer (`schuldner_wie_grundsteuer`):** § 5 Abs 1 verweist auf § 9 GrStG;
  das Modell verwendet `GrStG.Steuer.schuldner`.

## Nicht modelliert

* Ob ein Grundstück nach § 55 BewG „unbebaut“ ist, und die Bewertung (Einheitswert, Artfortschreibung)
  sind Eingaben (`unbebaut`, `einheitswertCent`). Der Einheitswert ist der festgestellte (in der Regel
  noch nach Wertverhältnissen von 1973), nicht der Verkehrswert.
* Die Befreiungsgründe des § 3 Abs 2 Z 2 sind nur als Aufzählung geführt; ob sie vorliegen, ist
  Parameter (auch die Nachweise der zweiten Satzhälften der lit b und c, die Anzeigepflicht des Abs 3).
* Die Befreiung nach § 3 Abs 1 (keine Grundsteuer zu entrichten) ist ein Parameter; sie kann aus
  `GrStG/Befreiung` kommen.
* Die Wirkung der Befreiung nur „soweit“ keine Grundsteuer anfällt (Teilbefreiung), Festsetzung durch
  Bescheid und Hauptveranlagungszeitraum (§ 4 Abs 3), Haftung (§ 6), Zuständigkeit (§ 7),
  Entrichtung (§ 8). Die Bodenwertabgabe ist im Gesetz nicht ausdrücklich als Gemeindeabgabe
  bezeichnet; in den zitierten Paragraphen steht darüber nichts, das Modell behauptet es nicht.
* Das Kalenderjahr 1961 (§ 4 Abs 1) und das Verhältnis zur Immobilienertragsteuer (Art II des
  Stammgesetzes, aufgehoben).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BWAG.Abgabe

/-- Grenze in Cent: 14 600 Euro (§ 3 Abs 2 Z 1, § 4 Abs 2). -/
def grenze : Nat := 1460000

/-- Befreiungsgründe des § 3 Abs 2 Z 2 (die Aufzählung des Gesetzes, ohne Nachweise). -/
inductive Befreiungsgrund where
  /-- Z 2 lit a: Eigentum einer Gebietskörperschaft, kein Betriebsgrundstück. -/
  | gebietskoerperschaft
  /-- Z 2 lit b: Eigentum gemeinnütziger Bau-, Wohnungs- und Siedlungsvereinigungen (oder Erwerb von
      diesen zum Zweck der Bebauung oder Begründung von Wohnungseigentum). -/
  | gemeinnuetzigeBauvereinigung
  /-- Z 2 lit c: Eigentum von Vereinigungen, deren Aufgabe überwiegend die Schaffung von
      Wohnungseigentum ist. -/
  | wohnungseigentumsVereinigung
  /-- Z 2 lit d: nachhaltig land- und forstwirtschaftlich genutzt, Abgabe für land- und
      forstwirtschaftliche Betriebe zu entrichten. -/
  | landUndForst
  /-- Z 2 lit e: Superädifikat auf dem Grundstück. -/
  | superaedifikat
  /-- Z 2 lit f: Bauverbot oder Bausperre für den flächenmäßig überwiegenden Teil. -/
  | bauverbot
  deriving DecidableEq, Repr

/-- Ein Grundstück, soweit es die Bodenwertabgabe betrifft (Beträge in Cent). -/
structure Grundstueck where
  /-- § 1 mit § 55 BewG: unbebautes Grundstück (Parameter). -/
  unbebaut : Bool
  /-- § 2: Einheitswert zu Beginn des Kalenderjahres, in Cent. -/
  einheitswertCent : Nat
  /-- § 3 Abs 1: Für das Grundstück ist keine Grundsteuer zu entrichten (Parameter). -/
  ohneGrundsteuer : Bool := false
  /-- § 3 Abs 2 Z 2: ein Befreiungsgrund liegt vor (Parameter). -/
  befreiungsgrund : Option Befreiungsgrund := none
  deriving DecidableEq, Repr

/-- Warum keine Abgabe zu entrichten ist. -/
inductive Entfall where
  /-- § 1: kein unbebautes Grundstück, kein Gegenstand. -/
  | keinGegenstand
  /-- § 3 Abs 1: keine Grundsteuer. -/
  | ohneGrundsteuer
  /-- § 3 Abs 2 Z 1: Einheitswert bis einschließlich 14 600 Euro. -/
  | untereGrenze
  /-- § 3 Abs 2 Z 2: Befreiungsgrund. -/
  | befreiung (grund : Befreiungsgrund)
  deriving DecidableEq, Repr

/-- Ergebnis für ein Kalenderjahr. -/
inductive Ergebnis where
  /-- Keine Abgabe zu entrichten (Grund siehe `Entfall`). -/
  | entfaellt (grund : Entfall)
  /-- Abgabe in Cent. -/
  | abgabe (cent : Nat)
  deriving DecidableEq, Repr

/-- § 4 Abs 2 in der Gegenlesart (nicht die der Entscheidung UFS RV/0049-K/09): 1 vH des gesamten Einheitswertes (Cent, abgerundet; das Gesetz regelt
    die Rundung nicht). Das Modell verwendet sie nicht (siehe `betragNurUeberschuss`). -/
def betragGanz (ew : Nat) : Nat := ew / 100

/-- § 4 Abs 2 („soweit dieser 14 600 Euro übersteigt“), wie das Modell und UFS RV/0049-K/09 rechnen: 1 vH nur des Teils des
    Einheitswertes über 14 600 Euro (Cent, abgerundet; das Gesetz regelt die Rundung nicht). -/
def betragNurUeberschuss (ew : Nat) : Nat := (ew - grenze) / 100

/-- §§ 1 bis 4: Die Bodenwertabgabe eines Kalenderjahres. Reihenfolge der Prüfung: Gegenstand (§ 1),
    Befreiung nach § 3 Abs 1, Befreiung nach § 3 Abs 2 Z 2, Grenze nach § 3 Abs 2 Z 1, sonst der Betrag
    nach § 4 Abs 2. -/
def beurteile (g : Grundstueck) : Ergebnis :=
  if !g.unbebaut then .entfaellt .keinGegenstand
  else if g.ohneGrundsteuer then .entfaellt .ohneGrundsteuer
  else match g.befreiungsgrund with
    | some b => .entfaellt (.befreiung b)
    | none =>
      if g.einheitswertCent ≤ grenze then .entfaellt .untereGrenze
      else .abgabe (betragNurUeberschuss g.einheitswertCent)

/-- Der zu zahlende Betrag in Cent (0, wenn nichts zu entrichten ist). -/
def betrag (g : Grundstueck) : Nat :=
  match beurteile g with
  | .abgabe c => c
  | .entfaellt _ => 0

/-- § 5 Abs 1: Abgabeschuldner ist, wer nach § 9 GrStG Schuldner der Grundsteuer ist. -/
def schuldner (k : GrStG.Steuer.Konstellation) : GrStG.Steuer.Schuldner := GrStG.Steuer.schuldner k

/-- § 9: Zahl der Jahre vor der Fortschreibung, für die die Festsetzung aufzuheben ist: fünf, wenn das
    Einfamilienhaus vom Abgabeschuldner selbst errichtet wurde und deshalb eine Artfortschreibung
    erfolgt, sonst keines. -/
def aufzuhebendeJahre (einfamilienhausErrichtet selbstErrichtet artfortschreibung : Bool) : Nat :=
  if einfamilienhausErrichtet && selbstErrichtet && artfortschreibung then 5 else 0

/-- Befund (§ 3 Abs 2 Z 1): Bis einschließlich 14 600 Euro entfällt die Abgabe, wenn kein anderer
    Grund früher greift. -/
theorem unter_grenze_befreit (ew : Nat) (h : ew ≤ grenze) :
    beurteile { unbebaut := true, einheitswertCent := ew } = .entfaellt .untereGrenze := by
  simp [beurteile, h]

/-- Befund (§ 4 Abs 2; UFS RV/0049-K/09 rechnet ebenso): Über der Grenze, unbebaut und ohne Befreiung: 1 Prozent des
    Einheitswerts, soweit er 14 600 Euro übersteigt. -/
theorem betrag_ueber_grenze (ew : Nat) (h : grenze < ew) :
    beurteile { unbebaut := true, einheitswertCent := ew } = .abgabe ((ew - grenze) / 100) := by
  have : ¬ ew ≤ grenze := by omega
  simp [beurteile, this, betragNurUeberschuss]

/-- Befund (§ 3 Abs 1): Ohne Grundsteuer keine Bodenwertabgabe, gleichgültig wie hoch der
    Einheitswert ist. -/
theorem ohne_grundsteuer_befreit (ew : Nat) :
    betrag { unbebaut := true, einheitswertCent := ew, ohneGrundsteuer := true } = 0 := by
  simp [betrag, beurteile]

/-- Befund (§ 1): Ein bebautes Grundstück ist kein Abgabegegenstand. -/
theorem bebaut_kein_gegenstand (ew : Nat) (o : Bool) (b : Option Befreiungsgrund) :
    beurteile { unbebaut := false, einheitswertCent := ew, ohneGrundsteuer := o,
                befreiungsgrund := b } = .entfaellt .keinGegenstand := by
  simp [beurteile]

/-- Befund (Monotonie): Bei zwei Grundstücken ohne Befreiung ist die Abgabe bei höherem Einheitswert
    nie niedriger. -/
theorem betrag_monoton (a b : Nat) (h : a ≤ b) :
    betrag { unbebaut := true, einheitswertCent := a } ≤
      betrag { unbebaut := true, einheitswertCent := b } := by
  unfold betrag beurteile
  by_cases ha : a ≤ grenze <;> by_cases hb : b ≤ grenze <;> simp [ha, hb, betragNurUeberschuss] <;> omega

/-- Befund (zwei Lesarten): Die Lesart des Modells („nur der Überschuss“) ist nie höher als die
    Gegenlesart „ganzer Einheitswert“. -/
theorem ueberschuss_nie_mehr (ew : Nat) : betragNurUeberschuss ew ≤ betragGanz ew := by
  simp only [betragNurUeberschuss, betragGanz]
  omega

/-- Befund (§ 5 Abs 1): Der Abgabeschuldner ist der Grundsteuerschuldner. -/
theorem schuldner_wie_grundsteuer (k : GrStG.Steuer.Konstellation) :
    schuldner k = GrStG.Steuer.schuldner k := rfl

/-- Befund (§ 9): Die Aufhebung der letzten fünf Jahre gibt es nur, wenn der Abgabeschuldner das
    Einfamilienhaus selbst errichtet hat. -/
theorem bebauung_hebt_auf (e s a : Bool) :
    aufzuhebendeJahre e s a = 5 ↔ (e = true ∧ s = true ∧ a = true) := by
  cases e <;> cases s <;> cases a <;> simp [aufzuhebendeJahre]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Issue #89: Die Grenze in beiden Lesarten bei 14 599, 14 600, 14 601 und 20 000 Euro Einheitswert.
    Die Befreiung nach § 3 Abs 2 Z 1 greift bis einschließlich 14 600 Euro; ab 14 601 Euro rechnet das Modell
    (Überschuss) 1 Cent, die Gegenlesart (ganzer Einheitswert) 146,01 Euro; bei 20 000 Euro 54 Euro gegenüber
    200 Euro. Oberhalb der Grenze trennt die Lesarten immer derselbe Betrag, 146 Euro (1 Prozent von 14 600 Euro);
    an der Grenze springt die Gegenlesart von 0 auf 146,01 Euro, das Modell von 0 auf 1 Cent. -/
theorem grenze_beide_lesarten :
    let g : Grundstueck := { unbebaut := true, einheitswertCent := 0 }
    beurteile { g with einheitswertCent := 1459900 } = .entfaellt .untereGrenze ∧
    beurteile { g with einheitswertCent := 1460000 } = .entfaellt .untereGrenze ∧
    beurteile { g with einheitswertCent := 1460100 } = .abgabe 1 ∧
    beurteile { g with einheitswertCent := 2000000 } = .abgabe 5400 ∧
    betragNurUeberschuss 1460100 = 1 ∧ betragGanz 1460100 = 14601 ∧
    betragNurUeberschuss 2000000 = 5400 ∧ betragGanz 2000000 = 20000 ∧
    betragNurUeberschuss 1460000 = 0 ∧ betragGanz 1460000 = 14600 := by
  decide

/-- Ein Baugrundstück, unbebaut, Einheitswert 40 000 Euro, keine Befreiung: 254 Euro im Jahr (1 Prozent
    von 25 400 Euro). Bei 14 600 Euro (genau die Grenze) nichts, bei 14 601 Euro 1 Cent (1 Prozent von einem
    Euro), bei Bauverbot nichts, bei Bebauung nichts; die Gegenlesart (ganzer Einheitswert) ergäbe 400 Euro. -/
theorem baugrund_beispiele :
    let g : Grundstueck := { unbebaut := true, einheitswertCent := 4000000 }
    beurteile g = .abgabe 25400 ∧ betrag g = 25400 ∧
    beurteile { g with einheitswertCent := 1460000 } = .entfaellt .untereGrenze ∧
    beurteile { g with einheitswertCent := 1460100 } = .abgabe 1 ∧
    beurteile { g with befreiungsgrund := some .bauverbot } = .entfaellt (.befreiung .bauverbot) ∧
    beurteile { g with unbebaut := false } = .entfaellt .keinGegenstand ∧
    beurteile { g with ohneGrundsteuer := true } = .entfaellt .ohneGrundsteuer ∧
    betragGanz 4000000 = 40000 ∧
    aufzuhebendeJahre true true true = 5 ∧ aufzuhebendeJahre true false true = 0 := by
  decide

end AustrianLawLean.BWAG.Abgabe
