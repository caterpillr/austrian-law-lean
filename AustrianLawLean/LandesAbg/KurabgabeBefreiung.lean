import AustrianLawLean.LandesAbg.Sonderabgaben
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Steiermärkische Kurabgabe: alle Befreiungen und die Ermäßigung (§ 2 Kurabgabegesetz 1980, Issue #968)

**Stand:** 25. Dezember 2026. Kurabgabegesetz 1980 (Gesetzesnummer 20000710), § 2 (`LST40022624`, gültig seit 1. Juli 2018, zuletzt LGBl. Nr. 54/2018), § 3 Abs 1 (`LST40010272`),
§ 7 (`LST40022625`). Ergänzt `LandesAbg.Sonderabgaben.kurabgabe`, das nur die Befreiungen lit a (Hauptwohnsitz) und lit b (Alter) kennt.

**Keine Rechtsauskunft. Siehe README.**

## Wortlaut

* **§ 2 Abs 1:** „Abgabenpflichtig sind die Kurgäste, das sind jene Personen, die sich während der Kursaison durch einen in der Kurordnung festgesetzten Mindestzeitraum im Kurort (Kurbezirk) aufhalten und nicht
  nach Abs. 2 von der Entrichtung der Abgabe ausgenommen sind.“
* **§ 2 Abs 2:** „Von der Abgabepflicht sind ausgenommen: a) Personen, die im Kurort (Kurbezirk) ihren Hauptwohnsitz haben, und deren unterhaltsberechtigte Familienangehörige; b) Kinder und Jugendliche bis zur
  Vollendung des 15. Lebensjahres; c) Personen, die nachweisen, dass sie die Einrichtungen und Anlagen des Kurortes (Kurbezirkes) nicht benützen;“ lit d ist entfallen; „e) Personen, die zum erforderlichen
  Pflegepersonal eines Kurgastes gehören oder im Kurort (Kurbezirk) beruflich beschäftigt sind, und Personen, die, ohne im Kurort (Kurbezirk) ständig zu wohnen, Eigentümer oder Pächter einer im Kurort
  (Kurbezirk) befindlichen Liegenschaft oder eines Betriebes sind, sofern sie die Einrichtungen und Anlagen des Kurortes (Kurbezirkes) nicht benützen; f) Kurgäste, die länger als ein Jahr im Kurort Aufenthalt
  nehmen, ab Beginn des 2.Jahres; g) Kriegsbeschädigte mit einer mindestens 50 %igen Minderung ihrer Erwerbsfähigkeit; h) Inhaber von Amtsbescheinigungen (Opferfürsorge) und Opferausweisen; i)
  Heeresversorgungsberechtigte (Beschädigtenrentner) mit einer mindestens 50 %igen Minderung ihrer Erwerbsfähigkeit.“
* **§ 2 Abs 3:** „Kurgäste, für deren Aufenthalt ein Träger der gesetzlichen Sozialversicherung die gesamten Kosten des Kuraufenthaltes übernimmt, erhalten eine 20 %ige Ermäßigung der Kurabgabe, sofern sie in Heimen
  untergebracht sind.“
* **§ 7 Abs 5:** „In der Fassung des Gesetzes LGBl. Nr. 54/2018 treten § 2 Abs. 2 lit. b, lit. c und Abs. 4 mit dem der Kundmachung folgenden Monatsersten, das ist der 1. Juli 2018 , in Kraft.“

## Geltungsbeginn

Das Modell gilt für Nächte ab dem 1. Juli 2018 (§ 7 Abs 5). Für frühere Nächte ist das Ergebnis `nichtErfasst`: Die ältere Fassung des § 2 (`LST40010271`) befreite „Kinder unter 14 Jahren“ und
Personen mit „ordentlichen Wohnsitz“, eine noch ältere (`LST40032658`) auch Angehörige des ärztlichen Berufsstandes und akkreditierte Diplomaten (lit d).

## Rechtsprechung

* **VwGH 2002/17/0346** (30. 1. 2007, ECLI:AT:VWGH:2007:2002170346.X01): »Dabei kommt es nicht darauf an, ob diese Personen auf Grund irgendwelcher Umstände die Einrichtungen nicht in Anspruch nehmen können oder ob sie
  - obwohl ihnen dies möglich wäre - dies de facto nicht tun.« (lit c; im Modell eine einzige Wertung `nachweisNichtbenuetzung`, ohne Unterschied nach dem Grund).
* **VwGH 2010/17/0196** (22. 8. 2012, ECLI:AT:VWGH:2012:2010170196.X02): »Dass eine Person einzelne Einrichtungen und Anlagen eines Kurortes (Kurbezirks) nicht benützt, kann somit nicht zur Abgabenbefreiung führen.«
  (lit c: die Wertung betrifft die Gesamtheit). Zu lit c auch X07 (ECLI:AT:VWGH:2012:2010170196.X07), Beispiel bettlägrige Personen.
* **VwGH 2010/17/0196** (ECLI:AT:VWGH:2012:2010170196.X06): lit e sieht eine Ausnahme für Personengruppen vor, deren Aufenthalt »im Wesentlichen nicht den Zweck verfolgt, die Einrichtungen und Anlagen dieses Kurortes
  zu nutzen«.
* **VwGH 2010/17/0122** (21. 12. 2012, ECLI:AT:VWGH:2012:2010170122.X03): »Die Zuzahlung gemäß § 302 Abs. 4 ASVG bzw. § 307d Abs. 6 ASVG hindert nicht die Anwendung des reduzierten Satzes des § 2 Abs. 3 Stmk. KurabgabeG.«
  Dazu X02 (ECLI:AT:VWGH:2012:2010170122.X02): Übernahme der Kosten im Gegensatz zu einer bloßen Zuschussleistung.

RIS-Abfragen vom 25. Dezember 2026 (VwGH, Suchworte ‚Kurabgabe Steiermark‘: 19 Treffer, die ersten zehn gelesen; Norm ‚Stmk KurabgabeG 1980 §2‘ und ‚Kurabgabegesetz‘ je 0 Treffer).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): Der Halbsatz „sofern sie die Einrichtungen und Anlagen … nicht benützen“ in lit e steht nach den Eigentümern und Pächtern. Ob er auch für
das Pflegepersonal und die beruflich Beschäftigten gilt, sagt der Satzbau nicht sicher. Im Modell (**Lesart**): Benützen sie die Anlagen nicht, sind sie in beiden Lesarten ausgenommen; benützen sie diese, ist es offen.
Für Eigentümer und Pächter gilt die Bedingung eindeutig.

## Annahmen

(1) Beträge in Hundertstel Cent, damit die 20 % ohne Rundung auskommen (eine Rundungsregel nennt das Gesetz nicht). (2) Alter in vollendeten Jahren am Tag der Nacht; „bis zur Vollendung des 15. Lebensjahres“ gilt für Alter
unter 15 (**Lesart** wie in `LandesAbg.Sonderabgaben`). (3) lit f: Das 2. Jahr beginnt am ersten Jahrestag der Ankunft (**Lesart**; 29. Februar: `plusJahre`); wer an diesem Tag noch nächtigt, hält sich länger als ein Jahr auf.
(4) Ob jemand Kurgast ist (Kursaison und Mindestzeitraum der Kurordnung), ob die lit-a- und lit-h-Tatsachen vorliegen, sind Eingaben. (5) Die Meldung binnen 24 Stunden (Abs 4) nennt keine Folge ihrer Versäumnis und ist
darum keine Voraussetzung (keine Aussage darüber, ob die Behörde die Befreiung ohne Meldung anerkennt).

## Befunde

* Die Befreiungen lit a, b, f, g, h, i stehen aus den Tatsachen fest und schlagen jede offene Wertung (`feste_befreiung_schlaegt_offen`).
* Wer die 20 % Ermäßigung erhält, muss beides erfüllen: volle Kostenübernahme durch die Sozialversicherung und Unterbringung in einem Heim; eine Zuzahlung schadet nicht, ein bloßer Zuschuss reicht nicht
  (`ermaessigung_gdw`).
* Ohne weitere Befreiung stimmt das Ergebnis mit `Sonderabgaben.kurabgabe` überein (`ohne_weitere_gruende_wie_bisher`).

## Nicht modelliert

* Meldung und Bescheinigung nach Abs 4 (Verfahren ohne eigene Rechtsfolge), die Nachtragsabgabe und Haftung der Einhebungspflichtigen (§§ 4, 5, 6).
* Die Fassungen vor dem 1. Juli 2018.
* Die Höhe je Kurort (Kurordnung, Verordnung) außer dem Höchstbetrag von 1 Euro (§ 3 Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Steiermark Kurabgabegesetz 1980 § 2 (alle Befreiungen lit a bis i und 20 % Ermäßigung), § 7 Abs 5, VwGH 2002/17/0346, 2010/17/0196, 2010/17/0122 | `feste_befreiung_schlaegt_offen`, `ermaessigung_gdw`, `ohne_weitere_gruende_wie_bisher`, `befreiung_monoton`

namespace AustrianLawLean.LandesAbg.KurabgabeBefreiung

open AustrianLawLean.AVG.Fristen (Datum plusJahre)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 2 Abs 3: Was die gesetzliche Sozialversicherung am Kuraufenthalt trägt. -/
inductive Kostentraeger where
  /-- Sie übernimmt die gesamten Kosten (auch wenn eine Zuzahlung nach § 302 Abs 4 oder § 307d Abs 6 ASVG anfällt, VwGH 2010/17/0122). -/
  | gesamteKosten
  /-- Sie gibt nur einen Zuschuss. -/
  | zuschuss
  /-- Sie trägt nichts. -/
  | nichts
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen zu einer Person und einer Nacht. -/
structure Gast where
  /-- § 2 Abs 1: Aufenthalt während der Kursaison über den Mindestzeitraum der Kurordnung. -/
  istKurgast : Bool
  /-- § 2 Abs 2 lit a: Hauptwohnsitz im Kurort. -/
  hauptwohnsitzImKurort : Bool
  /-- § 2 Abs 2 lit a: unterhaltsberechtigter Familienangehöriger einer Person mit Hauptwohnsitz im Kurort. -/
  angehoerigerEinesEinwohners : Bool
  /-- § 2 Abs 2 lit b: Alter in vollendeten Jahren. -/
  alter : Nat
  /-- § 2 Abs 2 lit c: Ist nachgewiesen, dass die Person die Einrichtungen und Anlagen des Kurortes insgesamt nicht benützt? -/
  nachweisNichtbenuetzung : Wertung := .offen
  /-- § 2 Abs 2 lit e: gehört zum erforderlichen Pflegepersonal eines Kurgastes. -/
  erforderlichesPflegepersonal : Wertung := .offen
  /-- § 2 Abs 2 lit e: im Kurort beruflich beschäftigt. -/
  beruflichImKurort : Bool
  /-- § 2 Abs 2 lit e: Eigentümer oder Pächter einer Liegenschaft oder eines Betriebes im Kurort, ohne dort ständig zu wohnen. -/
  eigentuemerOderPaechterOhneWohnsitz : Bool
  /-- § 2 Abs 2 lit e: benützt die Einrichtungen und Anlagen des Kurortes nicht. -/
  benuetztAnlagenNicht : Wertung := .offen
  /-- § 2 Abs 2 lit f: Tag der Ankunft des laufenden Aufenthalts. -/
  ankunft : Datum
  /-- § 2 Abs 2 lit g: Minderung der Erwerbsfähigkeit als Kriegsbeschädigter in Prozent (0, wenn nicht kriegsbeschädigt). -/
  kriegsbeschaedigungProzent : Nat
  /-- § 2 Abs 2 lit h: Inhaber einer Amtsbescheinigung (Opferfürsorge) oder eines Opferausweises. -/
  opferausweisOderAmtsbescheinigung : Bool
  /-- § 2 Abs 2 lit i: Minderung der Erwerbsfähigkeit als Heeresversorgungsberechtigter in Prozent (0, wenn keiner). -/
  heeresversorgungProzent : Nat
  /-- § 2 Abs 3: Kostenübernahme der Sozialversicherung. -/
  kostentraeger : Kostentraeger
  /-- § 2 Abs 3: in einem Heim untergebracht. -/
  imHeim : Bool

/-- § 2 Abs 2 lit a, b, f, g, h, i für die Nacht `stichtag`: Befreiungen, die allein aus den Tatsachen feststehen. -/
def festBefreit (g : Gast) (stichtag : Datum) : Bool :=
  g.hauptwohnsitzImKurort || g.angehoerigerEinesEinwohners || decide (g.alter < 15) ||
    (plusJahre g.ankunft 1).le stichtag || decide (50 ≤ g.kriegsbeschaedigungProzent) ||
    g.opferausweisOderAmtsbescheinigung || decide (50 ≤ g.heeresversorgungProzent)

/-- § 2 Abs 2 lit e, erste Gruppe (Pflegepersonal, beruflich Beschäftigte): ausgenommen, wenn die Anlagen nicht benützt werden; sonst offen (**Lesart**, siehe Kopf). -/
def litEDienst (pflege : Wertung) (beruflich : Bool) (nichtBenuetzt : Wertung) : Wertung :=
  Wertung.und (Wertung.oder pflege (Wertung.ofBool beruflich)) (Wertung.oder nichtBenuetzt .offen)

/-- § 2 Abs 2: Die Ausnahme als Wertung aus den festen Gründen (`fest`), lit c (`nachweis`) und den beiden Gruppen der lit e. -/
def befreiung (fest : Bool) (nachweis pflege : Wertung) (beruflich eigentum : Bool) (nichtBenuetzt : Wertung) : Wertung :=
  Wertung.oder (Wertung.oder (Wertung.ofBool fest) nachweis)
    (Wertung.oder (litEDienst pflege beruflich nichtBenuetzt) (Wertung.und (Wertung.ofBool eigentum) nichtBenuetzt))

/-- Die Ausnahmen nach § 2 Abs 2 für eine Person und Nacht. -/
def befreiungGast (g : Gast) (stichtag : Datum) : Wertung :=
  befreiung (festBefreit g stichtag) g.nachweisNichtbenuetzung g.erforderlichesPflegepersonal g.beruflichImKurort
    g.eigentuemerOderPaechterOhneWohnsitz g.benuetztAnlagenNicht

/-- § 2 Abs 3: Die Ermäßigung steht bei voller Kostenübernahme und Unterbringung in einem Heim zu. -/
def ermaessigt (k : Kostentraeger) (imHeim : Bool) : Bool := decide (k = .gesamteKosten) && imHeim

/-- Ergebnis für eine Nacht. -/
inductive Ergebnis where
  /-- Keine Abgabe: kein Kurgast (§ 2 Abs 1). -/
  | keinKurgast
  /-- Von der Abgabe ausgenommen (§ 2 Abs 2). -/
  | befreit
  /-- Abgabe in Hundertstel Cent. -/
  | abgabe (hundertstelCent : Nat)
  /-- Ob eine Ausnahme gilt, hängt an einer offenen Wertung. -/
  | offen
  /-- Die Nacht liegt vor dem 1. Juli 2018 oder der Satz übersteigt den Höchstbetrag von 1 Euro (§ 3 Abs 1). -/
  | nichtErfasst
  deriving DecidableEq, Repr

instance : AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  AustrianLawLean.Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- Der erste Tag, für den das Modell gilt (§ 7 Abs 5). -/
def abTag : Datum := ⟨2018, 7, 1⟩

/-- Die Kurabgabe für eine Nacht bei einem Satz `satz` in Cent (§ 2 Abs 1 bis 3, § 3 Abs 1). -/
def kurabgabeNacht (g : Gast) (satz : Nat) (stichtag : Datum) : Ergebnis :=
  if abTag.le stichtag = false ∨ 100 < satz then .nichtErfasst
  else if !g.istKurgast then .keinKurgast
  else match befreiungGast g stichtag with
    | .ja => .befreit
    | .offen => .offen
    | .nein => .abgabe (satz * (if ermaessigt g.kostentraeger g.imHeim then 80 else 100))

/-! ## Sätze -/

/-- § 2 Abs 2 lit a, b, f bis i: Eine aus den Tatsachen feststehende Ausnahme schlägt jede offene Wertung. -/
theorem feste_befreiung_schlaegt_offen (n p : Wertung) (b e : Bool) (u : Wertung) : befreiung true n p b e u = .ja := by
  cases n <;> cases p <;> cases u <;> cases b <;> cases e <;> rfl

/-- § 2 Abs 2 lit c und e: Verfeinert man eine offene Wertung, verfeinert sich nur, was offen war (Monotonie). -/
theorem befreiung_monoton (f : Bool) (n n' p p' : Wertung) (b e : Bool) (u u' : Wertung)
    (hn : n = .offen ∨ n' = n) (hp : p = .offen ∨ p' = p) (hu : u = .offen ∨ u' = u) :
    befreiung f n p b e u = .offen ∨ befreiung f n' p' b e u' = befreiung f n p b e u := by
  revert hn hp hu
  cases f <;> cases n <;> cases n' <;> cases p <;> cases p' <;> cases b <;> cases e <;> cases u <;> cases u' <;> decide

/-- § 2 Abs 3: Die Ermäßigung genau dann, wenn die Sozialversicherung die gesamten Kosten übernimmt und die Person in einem Heim untergebracht ist. -/
theorem ermaessigung_gdw (k : Kostentraeger) (h : Bool) : ermaessigt k h = true ↔ k = .gesamteKosten ∧ h = true := by
  cases k <;> cases h <;> decide

/-- Ohne weiteren Ausnahmegrund rechnet das Modul wie `Sonderabgaben.kurabgabe` (für eine Nacht, in Hundertstel Cent): kein lit a zweiter Fall, c, e, f, g, h, i und keine Ermäßigung. -/
theorem ohne_weitere_gruende_wie_bisher (g : Gast) (satz : Nat) (stichtag : Datum) (hs : satz ≤ 100) (ht : abTag.le stichtag = true)
    (hk : g.istKurgast = true) (ha : g.angehoerigerEinesEinwohners = false) (hf : (plusJahre g.ankunft 1).le stichtag = false)
    (hg : g.kriegsbeschaedigungProzent < 50) (hh : g.opferausweisOderAmtsbescheinigung = false) (hi : g.heeresversorgungProzent < 50)
    (hn : g.nachweisNichtbenuetzung = .nein) (hp : g.erforderlichesPflegepersonal = .nein) (hb : g.beruflichImKurort = false)
    (he : g.eigentuemerOderPaechterOhneWohnsitz = false) (hz : ermaessigt g.kostentraeger g.imHeim = false)
    (hw : g.hauptwohnsitzImKurort = false) (hal : 15 ≤ g.alter) :
    kurabgabeNacht g satz stichtag = .abgabe (100 * satz) ∧ Sonderabgaben.kurabgabe satz 1 g.alter g.hauptwohnsitzImKurort = some satz := by
  have h1 : ¬ (abTag.le stichtag = false ∨ 100 < satz) :=
    fun h => h.elim (fun h => by rw [ht] at h; cases h) (Nat.not_lt.mpr hs)
  have h2 : ¬ g.alter < 15 := by omega
  have hfest : festBefreit g stichtag = false := by
    have : ¬ 50 ≤ g.kriegsbeschaedigungProzent := by omega
    have : ¬ 50 ≤ g.heeresversorgungProzent := by omega
    simp [festBefreit, *]
  have hbef : befreiungGast g stichtag = .nein := by
    unfold befreiungGast befreiung litEDienst
    rw [hfest, hn, hp, hb, he]
    cases g.benuetztAnlagenNicht <;> rfl
  refine ⟨?_, ?_⟩
  · simp [kurabgabeNacht, h1, hk, hbef, hz, Nat.mul_comm]
  · simp [Sonderabgaben.kurabgabe, hs, h2, hw]

/-! ## Beispiele an den Grenzen -/

/-- Ein Gast ohne jeden Ausnahmegrund: 40 Jahre, angekommen am 1. Juli 2026. -/
def beispielGast : Gast :=
  { istKurgast := true, hauptwohnsitzImKurort := false, angehoerigerEinesEinwohners := false, alter := 40, nachweisNichtbenuetzung := .nein,
    erforderlichesPflegepersonal := .nein, beruflichImKurort := false, eigentuemerOderPaechterOhneWohnsitz := false, benuetztAnlagenNicht := .nein,
    ankunft := ⟨2026, 7, 1⟩, kriegsbeschaedigungProzent := 0, opferausweisOderAmtsbescheinigung := false, heeresversorgungProzent := 0,
    kostentraeger := .nichts, imHeim := false }

/-- Alter, Behinderung und Jahresfrist auf beiden Seiten der Grenze (Satz 80 Cent; Jahrestag der Ankunft 1. Juli 2027). -/
theorem beispiel_grenzen :
    kurabgabeNacht beispielGast 80 ⟨2026, 7, 2⟩ = .abgabe 8000 ∧
    kurabgabeNacht { beispielGast with alter := 14 } 80 ⟨2026, 7, 2⟩ = .befreit ∧
    kurabgabeNacht { beispielGast with alter := 15 } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 ∧
    kurabgabeNacht { beispielGast with angehoerigerEinesEinwohners := true } 80 ⟨2026, 7, 2⟩ = .befreit ∧
    kurabgabeNacht beispielGast 80 ⟨2027, 6, 30⟩ = .abgabe 8000 ∧
    kurabgabeNacht beispielGast 80 ⟨2027, 7, 1⟩ = .befreit ∧
    kurabgabeNacht { beispielGast with kriegsbeschaedigungProzent := 49 } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 ∧
    kurabgabeNacht { beispielGast with kriegsbeschaedigungProzent := 50 } 80 ⟨2026, 7, 2⟩ = .befreit ∧
    kurabgabeNacht { beispielGast with heeresversorgungProzent := 49 } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 ∧
    kurabgabeNacht { beispielGast with heeresversorgungProzent := 50 } 80 ⟨2026, 7, 2⟩ = .befreit ∧
    kurabgabeNacht { beispielGast with opferausweisOderAmtsbescheinigung := true } 80 ⟨2026, 7, 2⟩ = .befreit := by
  decide +kernel

/-- Ermäßigung, Nachweis, lit e und die Randfälle. -/
theorem beispiel_wertungen :
    kurabgabeNacht { beispielGast with kostentraeger := .gesamteKosten, imHeim := true } 80 ⟨2026, 7, 2⟩ = .abgabe 6400 ∧
    kurabgabeNacht { beispielGast with kostentraeger := .gesamteKosten, imHeim := false } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 ∧
    kurabgabeNacht { beispielGast with kostentraeger := .zuschuss, imHeim := true } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 ∧
    kurabgabeNacht { beispielGast with nachweisNichtbenuetzung := .ja } 80 ⟨2026, 7, 2⟩ = .befreit ∧
    kurabgabeNacht { beispielGast with nachweisNichtbenuetzung := .offen } 80 ⟨2026, 7, 2⟩ = .offen ∧
    kurabgabeNacht { beispielGast with beruflichImKurort := true, benuetztAnlagenNicht := .ja } 80 ⟨2026, 7, 2⟩ = .befreit ∧
    kurabgabeNacht { beispielGast with beruflichImKurort := true } 80 ⟨2026, 7, 2⟩ = .offen ∧
    kurabgabeNacht { beispielGast with eigentuemerOderPaechterOhneWohnsitz := true } 80 ⟨2026, 7, 2⟩ = .abgabe 8000 ∧
    kurabgabeNacht { beispielGast with eigentuemerOderPaechterOhneWohnsitz := true, benuetztAnlagenNicht := .ja } 80 ⟨2026, 7, 2⟩ = .befreit ∧
    kurabgabeNacht { beispielGast with istKurgast := false } 80 ⟨2026, 7, 2⟩ = .keinKurgast ∧
    kurabgabeNacht beispielGast 101 ⟨2026, 7, 2⟩ = .nichtErfasst ∧
    kurabgabeNacht beispielGast 80 ⟨2018, 6, 30⟩ = .nichtErfasst ∧
    kurabgabeNacht { beispielGast with ankunft := ⟨2018, 7, 1⟩ } 80 ⟨2018, 7, 1⟩ = .abgabe 8000 ∧
    kurabgabeNacht { beispielGast with ankunft := ⟨1999, 5, 1⟩ } 80 ⟨2026, 7, 2⟩ = .befreit := by
  decide +kernel

example : befreiung true .offen .offen false false .offen = .ja := feste_befreiung_schlaegt_offen _ _ _ _ _

example : befreiung false .offen .nein false false .nein = .offen ∨
    befreiung false .ja .nein false false .nein = befreiung false .offen .nein false false .nein :=
  befreiung_monoton _ _ _ _ _ _ _ _ _ (Or.inl rfl) (Or.inr rfl) (Or.inr rfl)

example : kurabgabeNacht beispielGast 80 ⟨2026, 7, 2⟩ = .abgabe (100 * 80) :=
  (ohne_weitere_gruende_wie_bisher beispielGast 80 ⟨2026, 7, 2⟩ (by decide) (by decide) rfl rfl (by decide)
    (by decide) rfl (by decide) rfl rfl rfl rfl (by decide) rfl (by decide)).1

end AustrianLawLean.LandesAbg.KurabgabeBefreiung
