import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Was ist ein Arzneimittel? (§ 1 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 1 (`NOR40256788`).

* **Zwei Wege zum Arzneimittel:** „zur Anwendung im oder am menschlichen Körper und als Mittel mit Eigenschaften zur Heilung oder zur Linderung oder zur Verhütung menschlicher Krankheiten oder krankhafter Beschwerden bestimmt sind, oder“ … „im oder am menschlichen Körper angewendet oder einem Menschen verabreicht werden können“ (Abs 1 Z 1 und 2). Ein Weg genügt.
* **Gegenstände:** Auch ein Gegenstand, der ein Arzneimittel enthält oder trägt und für den Körper bestimmt ist, gilt als Arzneimittel (Abs 2).
* **Ausnahmen:** Elf Gruppen sind keine Arzneimittel (Abs 3), jede mit ihren eigenen Bedingungen.
* **Vorrang:** „Erfüllt ein Produkt sowohl die Definition des Arzneimittels gemäß Abs. 1 bis 3 als auch die Definition eines in einem anderen Bundesgesetz geregelten Produktes, so sind auf dieses Produkt ausschließlich die Bestimmungen dieses Bundesgesetzes anzuwenden.“ (Abs 3a)
* **Feststellung:** „Das Bundesamt für Sicherheit im Gesundheitswesen hat auf Antrag einer Person, die ein Produkt in Verkehr bringen will, festzustellen, ob ein Produkt unter die Definition des Arzneimittels fällt.“ (Abs 3b)
* **Seit wann:** Abs 1, Abs 2, Abs 3 Z 1 bis 5, 10 und 11 sowie Abs 8 bis 25 gelten in dieser Fassung seit 1. Jänner 2024 (§ 95 Abs 22 in der Fassung BGBl. I Nr. 186/2023). Für frühere Tage antwortet das Modell `offen`.

Ob ein Produkt eine Wirkung hat, ob es für etwas bestimmt ist oder ob es unter eine Ausnahme fällt, ist eine Wertung, die der Aufrufer trifft.

## Rechtsprechung

Gesucht am 1. Jänner 2027 über die Norm `AMG §1` bei OGH (Justiz) und VwGH; nur ein Teil der Treffer ist gelesen, alle genannten als Rechtssatz.

* **Bezeichnung (Abs 1 Z 1):** »Die Formulierung "dazu bestimmt" in § 1 Abs 1 AMG ist im Sinne einer "Präsentation" zu verstehen« (OGH RS0126741, zuletzt 4 Ob 80/22a). Maßgebend ist die allgemeine Verkehrsauffassung nach dem Gesamteindruck der Angaben, nicht, wie der Anbieter sie verstanden wissen will; Zweifel gehen zu dessen Lasten (RS0051461, zuletzt 4 Ob 80/22a). Danach ist `bestimmtAlsHeilmittel` zu beurteilen.
* **Ohne Wirkung:** Auch ein Mittel, das keine arzneilichen Wirkungen entfalten kann, aber als Arzneimittel bezeichnet ist, ist ein Arzneimittel (RS0051388, RS0051393, beide zuletzt 4 Ob 30/19v). `praesentation` verlangt daher keine Wirkung.
* **Medizinprodukte:** »Ein Produkt kann nicht zugleich Arzneimittel und Medizinprodukt sein.« (OGH 4 Ob 190/17w, RS0131916).
* **Ein Weg genügt:** »Das Vorliegen einer dieser beiden Definitionen bedingt unabhängig davon, ob auch die andere bejaht werden kann, schon für sich allein die Einstufung des Produkts als Arzneimittel« (VwGH Ra 2023/10/0366, 11. April 2024, ECLI:AT:VWGH:2024:RA2023100366.L01).
* **Zweifel:** Bei Zweifeln an der Einordnung gebührt dem Arzneimittelrecht der Union der Vorrang, für beide Arten (VwGH, ECLI:AT:VWGH:2024:RA2023100366.L02, mit EuGH C-760/21 Kwizda; das Urteil des EuGH ist nicht selbst gelesen). `anwendbaresRechtBeiZweifel`.

## Spannungen

### Zweifel an der Einordnung und Abs 3a

* **Art:** Unionsrecht.
* **Wortlaut:** § 1 Abs 3a: „Erfüllt ein Produkt sowohl die Definition des Arzneimittels gemäß Abs. 1 bis 3 als auch die Definition eines in einem anderen Bundesgesetz geregelten Produktes“.
* **Rechtsprechung:** VwGH Ra 2023/10/0366 wendet bei Zweifeln den Vorrang des Art 2 Abs 2 RL 2001/83/EG an (ECLI:AT:VWGH:2024:RA2023100366.L02), obwohl Abs 3a dem Wortlaut nach eine erfüllte Definition verlangt.
* **Modell:** `anwendbaresRecht` folgt dem Wortlaut, `anwendbaresRechtBeiZweifel` zusätzlich der Zweifelsregel. Ob Zweifel bleiben, ist Eingabe.

## Annahmen

* **Heilvorkommen (Abs 3 Z 7):** Die Worte „sofern nicht“ erfassen beide folgenden Fälle, die Beifügung von Stoffen und die zu erwartenden unerwünschten Wirkungen (Lesart).
* **Erlassene Bioverfügbarkeitsstudien (Abs 18 und § 10 Abs 9):** Sind die Studien erlassen, gilt das Präparat als Generikum, obwohl Abs 18 den Nachweis durch Studien nennt (Lesart).

## Nicht modelliert

* @nicht-modelliert p1/abs3b/satz2-3: Feststellung von Amts wegen (Ermessen) und Gutachten des Abgrenzungsbeirats, ohne Rechtsfolge für die Einordnung selbst.
* @nicht-modelliert p1/abs4: Begriff ‚Stoffe‘: Aufzählung von Herkunftsarten ohne eigene Rechtsfolge; ob etwas ein Stoff ist, ist Eingabe bei `arzneimittel`.
* @nicht-modelliert p1/abs4a: Begriff ‚Wirkstoff‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs4b: Begriff ‚Hilfsstoff‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs6a: Begriff der Arzneimittel für neuartige Therapien durch Verweis auf Unionsrecht; er ist bei `AMG.Zulassungspflicht` Eingabe.
* @nicht-modelliert p1/abs7: Begriff ‚Dentalarzneimittel‘, ohne eigene Rechtsfolge (Eingabe in `AMG.Antrag`).
* @nicht-modelliert p1/abs8: Begriff ‚homöopathisch‘ über die Herstellung nach Arzneibuch; in `AMG.Registrierung` ist er Eingabe.
* @nicht-modelliert p1/abs9: Begriff ‚radioaktiv‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs10: Begriff ‚biologisches Arzneimittel‘ mit Verweis auf Unionsrecht; ohne eigene Rechtsfolge in diesem Abschnitt.
* @nicht-modelliert p1/abs11: Begriff ‚Generator‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs12: Begriff ‚Kit‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs13: Begriff ‚Vorstufe‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs14: Begriff ‚Name des Arzneimittels‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs15: Begriff ‚Stärke‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs16: Begriff ‚Primärverpackung‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs17: Begriff ‚Agentur‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p1/abs20: Begriff ‚pflanzliche Stoffe‘, botanische Beschreibung.
* @nicht-modelliert p1/abs21: Begriff ‚pflanzliche Zubereitungen‘, Beschreibung der Behandlungen.
* @nicht-modelliert p1/abs22: Begriff ‚pflanzliche Arzneimittel‘; die Zulassung von Vitaminen daneben regelt § 12 Abs 3 (siehe `AMG.Pflanzlich`).
* @nicht-modelliert p1/abs23: Begriff, der auf die Voraussetzungen des § 12 verweist; sie sind in `AMG.Pflanzlich` gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 AMG: Begriff des Arzneimittels, Ausnahmen, Vorrang, Feststellung, Spezialität, Generikum, Fälschung | `amg_ausnahme_schlaegt`, `amg_einordnung_beispiele`, `amg_vorrang_beispiele`

namespace AustrianLawLean.AMG.Begriff

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die heutige Fassung der §§ 1 ff (BGBl. I Nr. 186/2023) gilt ab 1. Jänner 2024 (§ 95 Abs 22). -/
def heutigeFassung (tag : Datum) : Bool := Datum.le ⟨2024, 1, 1⟩ tag

/-! ## § 1 Abs 1 und 2: die beiden Wege -/

/-- Merkmale eines Produkts für die Definition des § 1 Abs 1 und 2. -/
structure Produkt where
  /-- Stoff oder Zubereitung aus Stoffen (Abs 1, Abs 4). -/
  stoffOderZubereitung : Wertung
  /-- Zur Anwendung am oder im Körper und als Mittel mit Heil-, Linderungs- oder Verhütungseigenschaften bestimmt (Abs 1 Z 1). -/
  bestimmtAlsHeilmittel : Wertung
  /-- Kann am oder im Körper angewendet oder einem Menschen verabreicht werden (Abs 1 Z 2). -/
  anwendbar : Wertung
  /-- Beeinflusst die physiologischen Funktionen durch pharmakologische, immunologische oder metabolische Wirkung (Z 2 lit a). -/
  physiologischeWirkung : Wertung
  /-- Dient als Grundlage für eine medizinische Diagnose (Z 2 lit b). -/
  diagnosegrundlage : Wertung
  /-- Gegenstand, der ein Arzneimittel enthält oder auf den eines aufgebracht ist (Abs 2). -/
  gegenstandMitArzneimittel : Wertung
  /-- Der Gegenstand ist zur Anwendung am oder im menschlichen Körper bestimmt (Abs 2). -/
  fuerDenKoerper : Wertung

/-- Beispiel- und Ausgangsprodukt ohne jede Eigenschaft: alles `nein`. -/
def muster : Produkt := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- Weg nach Abs 1 Z 1 (Bezeichnung bzw. Bestimmung).
    * @key p1/abs1/z1 -/
def praesentation (p : Produkt) : Wertung := und p.stoffOderZubereitung p.bestimmtAlsHeilmittel

/-- Weg nach Abs 1 Z 2 (Funktion): anwendbar und Wirkung (lit a) oder Diagnose (lit b).
    * @key p1/abs1/z2 -/
def funktion (p : Produkt) : Wertung :=
  und p.stoffOderZubereitung (und p.anwendbar (oder p.physiologischeWirkung p.diagnosegrundlage))

/-- § 1 Abs 1 und 2 ohne die Ausnahmen: ein Weg genügt; Gegenstände nach Abs 2 gelten als Arzneimittel.
    * @key p1/abs1/satz1
    * @key p1/abs2 -/
def erfuelltDefinition (p : Produkt) : Wertung :=
  oder (oder (praesentation p) (funktion p)) (und p.gegenstandMitArzneimittel p.fuerDenKoerper)

/-! ## § 1 Abs 3: die Ausnahmen -/

/-- Merkmale für die elf Ausnahmen des § 1 Abs 3. -/
structure Ausnahmen where
  /-- Z 1: Tierarzneimittel nach dem Tierarzneimittelgesetz. -/
  tierarzneimittel : Wertung
  /-- Z 2: Lebensmittel nach Art 2 der Verordnung (EG) Nr. 178/2002. -/
  lebensmittel : Wertung
  /-- Z 3: Gebrauchsgegenstand oder Lebensmittelzusatzstoff. -/
  gebrauchsgegenstandOderZusatzstoff : Wertung
  /-- Z 4: kosmetisches Mittel. -/
  kosmetikum : Wertung
  /-- Z 4: Anwendung und Wirkung sind auf Haut, Anhangsgebilde und Mundhöhle beschränkt. -/
  kosmetikBeschraenkt : Wertung
  /-- Z 5: Tabakerzeugnis. -/
  tabakerzeugnis : Wertung
  /-- Z 6: in der Zahnmedizin verwendet. -/
  zahnmedizin : Wertung
  /-- Z 6: im physikalisch stabilen Zustand ohne pharmakologische Wirkung. -/
  ohnePharmakologischeWirkung : Wertung
  /-- Z 7: natürliches Heilvorkommen oder Produkt daraus. -/
  heilvorkommen : Wertung
  /-- Z 7: Zusammensetzung durch Stoffe mit Einfluss auf die Wirksamkeit verändert. -/
  zusammensetzungVeraendert : Wertung
  /-- Z 7: auch bei bestimmungsgemäßem Gebrauch unerwünschte Wirkungen zu erwarten. -/
  unerwuenschteWirkungen : Wertung
  /-- Z 8: ausschließlich prophylaktisch gegen Erreger, Parasiten oder körperfremde Stoffe. -/
  nurProphylaktisch : Wertung
  /-- Z 8: Anwendung und Wirkung auf die gesunde Haut und ihre Anhangsgebilde beschränkt. -/
  nurGesundeHaut : Wertung
  /-- Z 8: zur Anwendung am Patienten vor einem Eingriff mit Hautdesinfektion bestimmt. -/
  vorEingriff : Wertung
  /-- Z 9: ausschließlich zur Anwendung nach komplementärmedizinischen Methoden bestimmt. -/
  nurKomplementaer : Wertung
  /-- Z 9: dient den Zwecken des Abs 1 oder ist dazu bestimmt. -/
  dientZweckenDesAbs1 : Wertung
  /-- Z 9: nach homöopathischen Grundsätzen hergestellt. -/
  homoeopathischHergestellt : Wertung
  /-- Z 10: Medizinprodukt nach dem Medizinproduktegesetz 2021. -/
  medizinprodukt : Wertung
  /-- Z 11: Organ oder Organteil nach dem Organtransplantationsgesetz. -/
  organ : Wertung

/-- Kein Ausnahmegrund: alles `nein`. -/
def keineAusnahme : Ausnahmen :=
  ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

/-- Z 4: Kosmetikum nur bei Beschränkung auf Haut, Anhangsgebilde und Mundhöhle.
    * @key p1/abs3/z4 -/
def ausnahmeKosmetik (a : Ausnahmen) : Wertung := und a.kosmetikum a.kosmetikBeschraenkt

/-- Z 6: Zahnmedizinische Stoffe nur ohne pharmakologische Wirkung im stabilen Zustand.
    * @key p1/abs3/z6 -/
def ausnahmeZahnmedizin (a : Ausnahmen) : Wertung := und a.zahnmedizin a.ohnePharmakologischeWirkung

/-- Z 7: Heilvorkommen, außer verändert oder mit zu erwartenden unerwünschten Wirkungen.
    * @key p1/abs3/z7 -/
def ausnahmeHeilvorkommen (a : Ausnahmen) : Wertung :=
  und a.heilvorkommen (und a.zusammensetzungVeraendert.nicht a.unerwuenschteWirkungen.nicht)

/-- Z 8: prophylaktisch, auf die gesunde Haut beschränkt und nicht vor Eingriffen bestimmt.
    * @key p1/abs3/z8 -/
def ausnahmeProphylaxe (a : Ausnahmen) : Wertung := und a.nurProphylaktisch (und a.nurGesundeHaut a.vorEingriff.nicht)

/-- Z 9: komplementärmedizinisch ohne die Zwecke des Abs 1, aber nicht bei homöopathischer Herstellung.
    * @key p1/abs3/z9 -/
def ausnahmeKomplementaer (a : Ausnahmen) : Wertung :=
  und a.nurKomplementaer (und a.dientZweckenDesAbs1.nicht a.homoeopathischHergestellt.nicht)

/-- § 1 Abs 3: Fällt das Produkt unter eine Ausnahme? Die Ziffern 1, 2, 3, 5, 10 und 11 haben keine weiteren Bedingungen.
    * @key p1/abs3/satz1
    * @key p1/abs3/z1
    * @key p1/abs3/z2
    * @key p1/abs3/z3
    * @key p1/abs3/z5
    * @key p1/abs3/z10
    * @key p1/abs3/z11 -/
def ausgenommen (a : Ausnahmen) : Wertung :=
  oder a.tierarzneimittel (oder a.lebensmittel (oder a.gebrauchsgegenstandOderZusatzstoff (oder (ausnahmeKosmetik a)
    (oder a.tabakerzeugnis (oder (ausnahmeZahnmedizin a) (oder (ausnahmeHeilvorkommen a) (oder (ausnahmeProphylaxe a)
      (oder (ausnahmeKomplementaer a) (oder a.medizinprodukt a.organ)))))))))

/-- Ist das Produkt am Tag `tag` ein Arzneimittel nach § 1 Abs 1 bis 3? Vor dem 1. Jänner 2024 `offen`. -/
def arzneimittel (tag : Datum) (p : Produkt) (a : Ausnahmen) : Wertung :=
  if heutigeFassung tag then und (erfuelltDefinition p) (ausgenommen a).nicht else .offen

/-- **Die Ausnahme schlägt die Definition:** Fällt ein Produkt unter Abs 3, ist es kein Arzneimittel, auch wenn es die Definition erfüllt. -/
theorem amg_ausnahme_schlaegt (tag : Datum) (p : Produkt) (a : Ausnahmen) (ht : heutigeFassung tag = true) (h : ausgenommen a = .ja) :
    arzneimittel tag p a = .nein := by
  unfold arzneimittel
  rw [ite_eq_left ht, h]
  cases erfuelltDefinition p <;> rfl

/-- Beispiele: Ein Mittel mit pharmakologischer Wirkung ist ein Arzneimittel, ebenso eines, das nur als Heilmittel bestimmt ist, und ein Pflaster mit Wirkstoff.
    Ein Lebensmittel nicht; ein Kosmetikum, das tiefer wirkt, bleibt ein Arzneimittel; ein homöopathisch hergestelltes Komplementärmittel ist nicht ausgenommen.
    Vor 2024 ist es offen. -/
theorem amg_einordnung_beispiele :
    arzneimittel ⟨2027, 1, 1⟩ { muster with stoffOderZubereitung := .ja, anwendbar := .ja, physiologischeWirkung := .ja } keineAusnahme = .ja ∧
    arzneimittel ⟨2027, 1, 1⟩ { muster with stoffOderZubereitung := .ja, anwendbar := .ja, diagnosegrundlage := .ja } keineAusnahme = .ja ∧
    arzneimittel ⟨2027, 1, 1⟩ { muster with stoffOderZubereitung := .ja, bestimmtAlsHeilmittel := .ja } keineAusnahme = .ja ∧
    arzneimittel ⟨2027, 1, 1⟩ { muster with gegenstandMitArzneimittel := .ja, fuerDenKoerper := .ja } keineAusnahme = .ja ∧
    arzneimittel ⟨2027, 1, 1⟩ { muster with gegenstandMitArzneimittel := .ja } keineAusnahme = .nein ∧
    arzneimittel ⟨2027, 1, 1⟩ { muster with stoffOderZubereitung := .ja, bestimmtAlsHeilmittel := .ja } { keineAusnahme with lebensmittel := .ja } = .nein ∧
    arzneimittel ⟨2027, 1, 1⟩ { muster with stoffOderZubereitung := .ja, bestimmtAlsHeilmittel := .ja } { keineAusnahme with kosmetikum := .ja } = .ja ∧
    arzneimittel ⟨2027, 1, 1⟩ { muster with stoffOderZubereitung := .ja, bestimmtAlsHeilmittel := .ja } { keineAusnahme with kosmetikum := .ja, kosmetikBeschraenkt := .ja } = .nein ∧
    ausgenommen { keineAusnahme with nurKomplementaer := .ja } = .ja ∧
    ausgenommen { keineAusnahme with nurKomplementaer := .ja, homoeopathischHergestellt := .ja } = .nein ∧
    ausgenommen { keineAusnahme with nurKomplementaer := .ja, dientZweckenDesAbs1 := .ja } = .nein ∧
    ausgenommen { keineAusnahme with zahnmedizin := .ja, ohnePharmakologischeWirkung := .ja } = .ja ∧
    ausgenommen { keineAusnahme with zahnmedizin := .ja } = .nein ∧
    ausgenommen { keineAusnahme with heilvorkommen := .ja } = .ja ∧
    ausgenommen { keineAusnahme with heilvorkommen := .ja, zusammensetzungVeraendert := .ja } = .nein ∧
    ausgenommen { keineAusnahme with heilvorkommen := .ja, unerwuenschteWirkungen := .ja } = .nein ∧
    ausgenommen { keineAusnahme with nurProphylaktisch := .ja, nurGesundeHaut := .ja } = .ja ∧
    ausgenommen { keineAusnahme with nurProphylaktisch := .ja } = .nein ∧
    ausgenommen { keineAusnahme with nurProphylaktisch := .ja, nurGesundeHaut := .ja, vorEingriff := .ja } = .nein ∧
    ausgenommen { keineAusnahme with tierarzneimittel := .ja } = .ja ∧
    ausgenommen { keineAusnahme with gebrauchsgegenstandOderZusatzstoff := .ja } = .ja ∧
    ausgenommen { keineAusnahme with tabakerzeugnis := .ja } = .ja ∧
    ausgenommen { keineAusnahme with medizinprodukt := .ja } = .ja ∧
    ausgenommen { keineAusnahme with organ := .ja } = .ja ∧
    ausgenommen keineAusnahme = .nein ∧
    arzneimittel ⟨2023, 12, 31⟩ { muster with stoffOderZubereitung := .ja, bestimmtAlsHeilmittel := .ja } keineAusnahme = .offen ∧
    arzneimittel ⟨2024, 1, 1⟩ { muster with stoffOderZubereitung := .ja, bestimmtAlsHeilmittel := .ja } keineAusnahme = .ja := by
  decide

/-! ## § 1 Abs 3a und 3b: Vorrang und Feststellung -/

/-- Welches Recht gilt (§ 1 Abs 3a)? -/
inductive Recht where
  /-- Ausschließlich das AMG. -/
  | nurAmg
  /-- Das AMG, es gibt kein anderes Produktrecht, das zurücktreten müsste. -/
  | amg
  /-- Das Produkt ist kein Arzneimittel; Abs 3a sagt nichts. -/
  | keinArzneimittel
  /-- Noch nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1 Abs 3a: Erfüllt ein Produkt die Definition des Arzneimittels und die eines anderen Bundesgesetzes, gilt nur das AMG. Die Regel setzt die Definition (Abs 1 bis 3) voraus und entscheidet keine Zweifel darüber.
    * @key p1/abs3a -/
def anwendbaresRecht (arzneimittel : Wertung) (auchAnderesProduktrecht : Bool) : Recht :=
  match arzneimittel with
  | .ja => if auchAnderesProduktrecht then .nurAmg else .amg
  | .nein => .keinArzneimittel
  | .offen => .offen

/-- § 1 Abs 3a mit der Zweifelsregel des Art 2 Abs 2 RL 2001/83/EG, wie sie der VwGH wiedergibt: Bleibt nach Würdigung aller Eigenschaften zweifelhaft, ob ein Produkt Arzneimittel ist, und fällt es auch unter anderes Produktrecht, geht das Arzneimittelrecht vor. Sonst wie `anwendbaresRecht`.
    * @key p1/abs3a -/
def anwendbaresRechtBeiZweifel (arzneimittel : Wertung) (auchAnderesProduktrecht bleibendeZweifel : Bool) : Recht :=
  if arzneimittel == .offen && auchAnderesProduktrecht && bleibendeZweifel then .nurAmg
  else anwendbaresRecht arzneimittel auchAnderesProduktrecht

/-- Zweifel helfen nur, wo die Einordnung offen ist: Ein Produkt, das sicher kein Arzneimittel ist, wird durch sie keines. -/
theorem amg_zweifel_beispiele :
    anwendbaresRechtBeiZweifel .offen true true = .nurAmg ∧ anwendbaresRechtBeiZweifel .offen true false = .offen ∧ anwendbaresRechtBeiZweifel .offen false true = .offen ∧
    anwendbaresRechtBeiZweifel .nein true true = .keinArzneimittel ∧ anwendbaresRechtBeiZweifel .ja true true = .nurAmg ∧ anwendbaresRechtBeiZweifel .ja false false = .amg := by
  decide

/-- § 1 Abs 3b Satz 1: Muss das Bundesamt auf Antrag feststellen, ob ein Produkt Arzneimittel ist? `ja` nur, wenn ein Antrag einer Person vorliegt, die es in Verkehr bringen will. Von Amts wegen darf es das immer (Satz 2), muss aber nicht.
    * @key p1/abs3b/satz1 -/
def feststellungspflicht (antrag willInVerkehrBringen : Bool) : Wertung :=
  ofBool (antrag && willInVerkehrBringen)

/-- Vorrang und Feststellungspflicht. -/
theorem amg_vorrang_beispiele :
    anwendbaresRecht .ja true = .nurAmg ∧ anwendbaresRecht .ja false = .amg ∧ anwendbaresRecht .nein true = .keinArzneimittel ∧
    anwendbaresRecht .offen true = .offen ∧ feststellungspflicht true true = .ja ∧ feststellungspflicht true false = .nein ∧ feststellungspflicht false true = .nein := by
  decide

/-! ## § 1 Abs 5, 6, 19: Arzneispezialität, apothekeneigene Spezialität, Referenzarzneimittel -/

/-- Merkmale für § 1 Abs 5. -/
structure Form where
  /-- Im Voraus stets in gleicher Zusammensetzung hergestellt. -/
  imVorausGleich : Bool
  /-- Unter der gleichen Bezeichnung in Verkehr gebracht. -/
  gleicheBezeichnung : Bool
  /-- In einer zur Abgabe an den Verbraucher oder Anwender bestimmten Form. -/
  zurAbgabe : Bool
  /-- Bei der Herstellung wird sonst ein industrielles Verfahren angewendet. -/
  industriell : Bool
  /-- Gewerbsmäßig hergestellt. -/
  gewerbsmaessig : Bool

/-- § 1 Abs 5: Arzneispezialität, wenn im Voraus gleich, gleich bezeichnet und zur Abgabe bestimmt; oder zur Abgabe bestimmt und industriell oder gewerbsmäßig hergestellt. Die Form muss ein Arzneimittel sein.
    * @key p1/abs5 -/
def arzneispezialitaet (istArzneimittel : Bool) (f : Form) : Bool :=
  istArzneimittel && ((f.imVorausGleich && f.gleicheBezeichnung && f.zurAbgabe) || (f.zurAbgabe && (f.industriell || f.gewerbsmaessig)))

/-- § 1 Abs 6: apothekeneigene Arzneispezialität. `nurArzneitaxe`: Bestandteile, die keine Hilfsstoffe sind, stehen alle in der Arzneitaxe.
    * @key p1/abs6 -/
def apothekeneigen (spezialitaet nurArzneitaxe rezeptpflichtigNachDosierungOderArt nurInHerstellenderApotheke : Bool) : Bool :=
  spezialitaet && nurArzneitaxe && !rezeptpflichtigNachDosierungOderArt && nurInHerstellenderApotheke

/-- § 1 Abs 19: Referenzarzneimittel ist eine in Österreich oder einem anderen EWR-Staat zugelassene Arzneispezialität.
    * @key p1/abs19 -/
def referenzarzneimittel (spezialitaet zugelassenInOesterreich zugelassenImUebrigenEwr : Bool) : Bool :=
  spezialitaet && (zugelassenInOesterreich || zugelassenImUebrigenEwr)

/-- Spezialität, apothekeneigene Spezialität und Referenzarzneimittel. -/
theorem amg_spezialitaet_beispiele :
    arzneispezialitaet true ⟨true, true, true, false, false⟩ = true ∧
    arzneispezialitaet true ⟨false, true, true, false, false⟩ = false ∧
    arzneispezialitaet true ⟨true, false, true, false, false⟩ = false ∧
    arzneispezialitaet true ⟨true, true, false, true, true⟩ = false ∧
    arzneispezialitaet true ⟨false, false, true, true, false⟩ = true ∧
    arzneispezialitaet true ⟨false, false, true, false, true⟩ = true ∧
    arzneispezialitaet false ⟨true, true, true, true, true⟩ = false ∧
    apothekeneigen true true false true = true ∧ apothekeneigen false true false true = false ∧ apothekeneigen true false false true = false ∧
    apothekeneigen true true true true = false ∧ apothekeneigen true true false false = false ∧
    referenzarzneimittel true false true = true ∧ referenzarzneimittel true true false = true ∧ referenzarzneimittel true false false = false ∧ referenzarzneimittel false true true = false := by
  decide

/-! ## § 1 Abs 18: Generikum -/

/-- § 1 Abs 18 Satz 2: Sind zwei Wirkstoffformen derselbe Wirkstoff? `abwandlung`: Salz, Ester, Ether, Isomer, Mischung, Komplex oder Derivat; `erheblichVerschieden`: Eigenschaften unterscheiden sich erheblich bei Sicherheit oder Wirksamkeit.
    * @key p1/abs18/satz2 -/
def gleicherWirkstoff (identisch abwandlung : Bool) (erheblichVerschieden : Wertung) : Wertung :=
  if identisch then .ja else if abwandlung then erheblichVerschieden.nicht else .nein

/-- § 1 Abs 18 Satz 3: Bei erheblich verschiedenen Eigenschaften muss der Antragsteller ergänzende Daten vorlegen.
    * @key p1/abs18/satz3 -/
def ergaenzendeDatenNoetig (abwandlung : Bool) (erheblichVerschieden : Wertung) : Wertung :=
  if abwandlung then erheblichVerschieden else .nein

/-- § 1 Abs 18 Satz 4: Gleiche Darreichungsform; orale Formen mit sofortiger Freisetzung gelten als eine.
    * @key p1/abs18/satz4 -/
def gleicheDarreichungsform (dieselbeForm beideOralSofort : Bool) : Bool := dieselbeForm || beideOralSofort

/-- § 1 Abs 18 Satz 1: Generikum: gleiche qualitative und quantitative Wirkstoffzusammensetzung, gleiche Darreichungsform und Bioäquivalenz durch Studien (oder diese nach § 10 Abs 9 erlassen, Lesart).
    * @key p1/abs18/satz1 -/
def generikum (gleicheZusammensetzung gleicheForm : Wertung) (bioaequivalenzNachgewiesen studienErlassen : Bool) : Wertung :=
  und gleicheZusammensetzung (und gleicheForm (ofBool (bioaequivalenzNachgewiesen || studienErlassen)))

/-- Generikum und Wirkstoffgleichheit. -/
theorem amg_generikum_beispiele :
    gleicherWirkstoff true false .offen = .ja ∧ gleicherWirkstoff false true .nein = .ja ∧ gleicherWirkstoff false true .ja = .nein ∧ gleicherWirkstoff false false .nein = .nein ∧
    ergaenzendeDatenNoetig true .ja = .ja ∧ ergaenzendeDatenNoetig true .nein = .nein ∧ ergaenzendeDatenNoetig false .ja = .nein ∧
    gleicheDarreichungsform false true = true ∧ gleicheDarreichungsform true false = true ∧ gleicheDarreichungsform false false = false ∧
    generikum .ja .ja true false = .ja ∧ generikum .ja .ja false true = .ja ∧ generikum .ja .ja false false = .nein ∧ generikum .nein .ja true false = .nein ∧ generikum .ja .nein true false = .nein := by
  decide

/-! ## § 1 Abs 24 und 25: Fälschung -/

/-- § 1 Abs 24: gefälschtes Arzneimittel: gefälscht bei Identität (Z 1), Herkunft (Z 2) oder Vertriebsunterlagen (Z 3); eines genügt.
    * @key p1/abs24 -/
def gefaelschtesArzneimittel (identitaet herkunft vertriebsunterlagen : Wertung) : Wertung :=
  oder identitaet (oder herkunft vertriebsunterlagen)

/-- § 1 Abs 25: gefälschter Wirkstoff: Kennzeichnung auf dem Behältnis (Z 1) oder Unterlagen zu Herstellern und Vertriebswegen (Z 2).
    * @key p1/abs25 -/
def gefaelschterWirkstoff (kennzeichnung unterlagen : Wertung) : Wertung := oder kennzeichnung unterlagen

/-- Fälschung. -/
theorem amg_faelschung_beispiele :
    gefaelschtesArzneimittel .ja .nein .nein = .ja ∧ gefaelschtesArzneimittel .nein .ja .nein = .ja ∧ gefaelschtesArzneimittel .nein .nein .ja = .ja ∧
    gefaelschtesArzneimittel .nein .nein .nein = .nein ∧ gefaelschtesArzneimittel .nein .offen .nein = .offen ∧
    gefaelschterWirkstoff .ja .nein = .ja ∧ gefaelschterWirkstoff .nein .ja = .ja ∧ gefaelschterWirkstoff .nein .nein = .nein := by
  decide

/-- Ohne Stoff oder ohne Anwendbarkeit trägt keiner der beiden Wege. -/
theorem amg_wege_brauchen_alle_merkmale :
    praesentation { muster with bestimmtAlsHeilmittel := .ja } = .nein ∧
    funktion { muster with anwendbar := .ja, physiologischeWirkung := .ja } = .nein ∧
    funktion { muster with stoffOderZubereitung := .ja, physiologischeWirkung := .ja } = .nein := by
  decide

example : keineAusnahme = ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ := rfl

end AustrianLawLean.AMG.Begriff
