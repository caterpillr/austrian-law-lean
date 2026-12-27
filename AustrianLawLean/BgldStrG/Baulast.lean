import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländisches Straßengesetz 2005: wer die Straße bezahlt und räumt (§§ 7 und 10 bis 14)

Fassung: RIS, Landesrecht Burgenland, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000352.
Geltende Dokumente: § 7 `LBG40028077` (seit 23. 5. 2025), § 10 `LBG40005847`, § 11 `LBG40005848`, § 13 `LBG40005850`, § 14 `LBG40005851`
(alle seit 1. 10. 2005), § 12 `LBG40028078` (seit 23. 5. 2025), § 42 `LBG40028082`.
Zitate (RIS, Landesrecht Burgenland, Gesetzesnummer 20000352):
* **§ 7 Abs 5:** „Der Winterdienst (Aufstellen von Schneezeichen und Schneezäunen, Schneeräumung und Streuung) auf den öffentlichen Straßen obliegt dem jeweiligen Straßenerhalter.“
* **§ 7 Abs 6:** „Auf Verkehrsflächen von untergeordneter Bedeutung, an denen keine bewohnten Gebäude liegen, kann der Winterdienst entfallen. Auf den Entfall ist jedoch in geeigneter Weise aufmerksam zu machen.“
* **§ 10:** „Die Kosten des Baues und der Erhaltung der Straßen sind vom jeweiligen Straßenerhalter zu tragen, sofern sich nicht aus den folgenden Bestimmungen etwas anderes ergibt oder von Dritten auf Grund eines besonderen Rechtstitels Verpflichtungen des Straßenerhalters übernommen werden.“
* **§ 11 Abs 2:** „Werden neben den Landesstraßen im Freiland Begleitwege, Gehsteige, Gehwege oder Radwege auf Wunsch der Gemeinde errichtet, sind die Kosten der Asphaltierung von den Gemeinden zu tragen.“
* **§ 12 Abs 2 (Schluss):** „Für die unter lit. c) bis e) genannten Bestandteile haben die Gemeinden die Kosten aber nur zu tragen, wenn diese Bestandteile im Einvernehmen mit der Gemeinde errichtet wurden.“
* **§ 12 Abs 5:** „Das Land (die Landesstraßenverwaltung) kann für den Bau von Über- und Unterführungen für Fußgänger und Radfahrer nach Maßgabe der für den Durchzugsverkehr erzielbaren Vorteile oder allfällig ersparter sonstiger Aufwendungen einen Beitrag bis höchstens 50 von Hundert der Baukosten einer einfachen Bauausführung leisten.“
* **§ 13 Abs 2:** „Die Straßenbaulast für den Bau und die Erhaltung von Gemeindestraßen, die die Grenze zwischen zwei Gemeinden bilden, sowie von Brücken über solche Gewässer, obliegt beiden Gemeinden zu gleichen Teilen.“
* **§ 14 Abs 1 (Schluss):** „so hat das Unternehmen oder der Verkehrsinteressent dem Straßenerhalter die Mehrkosten zu vergüten.“
* **§ 42 Abs 2:** „Die Kostenbeitragsverpflichtung gemäß § 12 Abs. 2 lit. b gilt nur für nach dem Inkrafttreten dieses Gesetzes fertiggestellte Straßenbestandteile (Gehsteige, Gehwege, Parkplätze etc).“

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 12 wird in der Fassung ab 23. 5. 2025 modelliert (LGBl. Nr. 34/2025 ließ Abs 3 entfallen): `ortsgebietBaukosten` und `ortsgebietErhaltung`
sagen für frühere Tage `none`. Die §§ 7, 10, 11, 13 und 14 werden ohne Stichtag in der Fassung am Stichtag 27. 12. 2026 wiedergegeben.
§ 7 gilt in dieser Fassung seit 23. 5. 2025; die Vorfassung (`LBG40007623`, gelesen zum 1. 1. 2025) hat in Abs 5 und 6
denselben Wortlaut.

Die Funktionen mit dem Namen `…Am` nehmen den Stichtag; die gleichnamigen ohne `Am` geben nur den Inhalt der
modellierten Fassung wieder und sind nicht für frühere Fälle gedacht.

## Lesarten

* **§ 12 Abs 2 lit b und § 42 Abs 2:** Der Oberbau der Anlagen des Abs 1 lit f fällt der Gemeinde nur für nach dem 1. 10. 2005 fertiggestellte
  Bestandteile zu. Gelesen wird ‚nach dem Inkrafttreten‘ als ab dem 2. 10. 2005; der 1. 10. 2005 selbst bleibt `none`. Für ältere Bestandteile
  sagt das Modell nicht, wer zahlt (`nichtGeregelt`).
* **§ 12 Abs 2 letzter Satz:** Die Einschränkung nennt lit c bis e, nicht lit a, b und f.

## Rechtsprechung

Abfrage vom 27. 12. 2026 (nur Rechtssätze). Norm ‚Bgld StraßenG 2005‘ §§ 7, 10, 18, 26 (VwGH) sowie §§ 12, 14, 19, 35, 37, 41 (VwGH, auch ‚StraßenG Bgld 2005‘ §§ 12, 14, 37): 0 Treffer; Wortsuche ‚Straßengesetz Burgenland Sondernutzung‘ (VwGH, Justiz): 0. Die übrigen Paragraphen dieses Moduls wurden nicht einzeln abgefragt. Das Modell folgt dem Wortlaut.

## Nicht modelliert

* @nicht-modelliert 20000352/p12/abs4: Vereinbarung eines Kostenersatzes mit Anliegern (‚können‘), ohne Maß außer der Angemessenheit
* Welche Anlage im Einzelfall unter welche Litera fällt (etwa ‚in der verkehrstechnisch notwendigen Breite‘): Der Aufrufer nennt den Anlagenteil.
* § 11 Abs 1 und 3, § 12 Abs 6 Satz 2, § 15 (Entscheidung im Streit), §§ 16 und 17.
-/

-- Modultabelle: §§ 7, 10 bis 14, 42 Abs 2 Bgld. Straßengesetz 2005 (Baulast, Ortsgebiet, Winterdienst, Mehrkosten) | `winterdienstEntfallMoeglich_gdw`, `beitrag_hoechstens_haelfte`, `grenzstrasse_haelften`

namespace AustrianLawLean.BgldStrG.Baulast

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Tag gilt § 12 in der modellierten Fassung. -/
def geltungP12 : Datum := ⟨2025, 5, 23⟩

/-- Wer die Kosten trägt. -/
inductive Traeger where
  /-- Das Land (Landesstraßenverwaltung). -/
  | land
  /-- Die Gemeinde. -/
  | gemeinde
  /-- Der jeweilige Straßenerhalter (§ 10). -/
  | strassenerhalter
  /-- § 12 sagt für diesen Fall nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-! ## § 12: Landesstraßen in Ortsgebieten -/

/-- Die Anlagenteile des § 12 Abs 1 und 2 (Bau). -/
inductive Anlage where
  /-- Abs 1 lit a bis e, g: Fahrstreifen der Hauptfahrbahn, Randstein, Fahrbahnteiler, Grünstreifen, Busbucht, Wasserableitung. -/
  | fahrbahn
  /-- Abs 1 lit f: Unterbau und Oberbau bis zum Planum der ungebundenen Tragschicht von Gehsteigen, Radwegen usw. -/
  | unterbauNebenanlage
  /-- Abs 2 lit b: Oberbau ab dem Planum dieser Anlagen; `fertig` ist der Tag der Fertigstellung. -/
  | oberbauNebenanlage (fertig : Datum)
  /-- Abs 2 lit c: Nebenfahrbahn. -/
  | nebenfahrbahn (einvernehmen : Bool)
  /-- Abs 2 lit d: Parkplatz. -/
  | parkplatz (einvernehmen : Bool)
  /-- Abs 2 lit e: Über- oder Unterführung für Fußgänger und Radfahrer. -/
  | unterfuehrung (einvernehmen : Bool)
  /-- Abs 2 lit f: Straßenbeleuchtung; `verkehrsanlage` für die Beleuchtung von Schutzwegen und anderen Einrichtungen zur Regelung und
      Sicherung des Verkehrs, die lit f ausnimmt. -/
  | beleuchtung (verkehrsanlage : Bool)
  deriving DecidableEq, Repr

/-- **§ 12 Abs 1 und 2**: Wer die Baukosten eines Anlagenteils einer Landesstraße im Ortsgebiet trägt, am Tag `stichtag`. Ohne Einvernehmen
    (lit c bis e) trägt sie die Gemeinde nicht; wer sie dann trägt, sagt § 12 nicht. Die ausgenommene Verkehrsbeleuchtung bleibt ebenso offen.
    `none` vor dem 23. 5. 2025 und beim Oberbau, der am 1. 10. 2005 fertig wurde.
    @key 20000352/p12/abs1
    @key 20000352/p12/abs2
    @key 20000352/p42/abs2 -/
def ortsgebietBaukosten (stichtag : Datum) (a : Anlage) : Option Traeger :=
  if stichtag.lt geltungP12 then none
  else match a with
    | .fahrbahn => some .land
    | .unterbauNebenanlage => some .land
    | .oberbauNebenanlage fertig =>
        if Datum.lt ⟨2005, 10, 1⟩ fertig then some .gemeinde
        else if fertig = ⟨2005, 10, 1⟩ then none else some .nichtGeregelt
    | .nebenfahrbahn e | .parkplatz e | .unterfuehrung e => some (if e then .gemeinde else .nichtGeregelt)
    | .beleuchtung v => some (if v then .nichtGeregelt else .gemeinde)

/-- **§ 12 Abs 2 letzter Satz: Ohne Einvernehmen mit der Gemeinde zahlt sie den Parkplatz nicht.** -/
theorem ohne_einvernehmen_nicht_gemeinde (d : Datum) :
    ortsgebietBaukosten d (.parkplatz false) ≠ some .gemeinde := by
  unfold ortsgebietBaukosten
  split <;> simp

/-- **§ 12 Abs 1 lit f und Abs 2 lit b: Beim selben Gehsteig zahlt das Land den Unterbau, die Gemeinde den Oberbau** (ab der modellierten
    Fassung, bei Fertigstellung nach dem 1. 10. 2005). -/
theorem gehsteig_geteilt (d f : Datum) (hd : d.lt geltungP12 = false) (hf : Datum.lt ⟨2005, 10, 1⟩ f = true) :
    ortsgebietBaukosten d .unterbauNebenanlage = some .land
      ∧ ortsgebietBaukosten d (.oberbauNebenanlage f) = some .gemeinde := by
  simp [ortsgebietBaukosten, hd, hf]

example : ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2005, 10, 2⟩) = some .gemeinde
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2005, 10, 1⟩) = none
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2005, 9, 30⟩) = some .nichtGeregelt
    ∧ ortsgebietBaukosten ⟨2025, 5, 22⟩ .fahrbahn = none ∧ ortsgebietBaukosten ⟨2025, 5, 23⟩ .fahrbahn = some .land
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.nebenfahrbahn true) = some .gemeinde
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.unterfuehrung false) = some .nichtGeregelt
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.beleuchtung false) = some .gemeinde
    ∧ ortsgebietBaukosten ⟨2026, 3, 1⟩ (.beleuchtung true) = some .nichtGeregelt := by decide
example : ortsgebietBaukosten ⟨2026, 3, 1⟩ (.oberbauNebenanlage ⟨2010, 6, 1⟩) = some .gemeinde :=
  (gehsteig_geteilt ⟨2026, 3, 1⟩ ⟨2010, 6, 1⟩ (by decide) (by decide)).2
example : ortsgebietBaukosten ⟨2026, 3, 1⟩ (.parkplatz false) ≠ some .gemeinde := ohne_einvernehmen_nicht_gemeinde _

/-- Die Anlagenteile, deren Erhaltung § 12 Abs 6 Satz 1 nennt. -/
inductive Erhaltungsteil where
  /-- Gehsteig, Gehweg, Hauszufahrtsbereich, Fahrgastaufstellfläche, Radweg, Parkplatz, Grünfläche oder Straßenbeleuchtung. -/
  | nebenanlage
  /-- Fahrbahn der Landesstraße. -/
  | fahrbahn
  /-- Abfuhr des vom Land von der Fahrbahn entfernten Schnees (Abs 7). -/
  | schneeabfuhr
  deriving DecidableEq, Repr

/-- **§ 12 Abs 6 und 7**: Erhaltung und Schneeabfuhr im Ortsgebiet. Die Fahrbahn bleibt beim Land (§ 11 Abs 1); die Übertragung nach Abs 6
    Satz 2 ist nicht modelliert. `none` vor dem 23. 5. 2025.
    @key 20000352/p12/abs6/satz1
    @key 20000352/p12/abs7 -/
def ortsgebietErhaltung (stichtag : Datum) (t : Erhaltungsteil) : Option Traeger :=
  if stichtag.lt geltungP12 then none
  else some (match t with
    | .nebenanlage | .schneeabfuhr => .gemeinde
    | .fahrbahn => .land)

example : ortsgebietErhaltung ⟨2026, 1, 1⟩ .nebenanlage = some .gemeinde
    ∧ ortsgebietErhaltung ⟨2026, 1, 1⟩ .fahrbahn = some .land
    ∧ ortsgebietErhaltung ⟨2026, 1, 1⟩ .schneeabfuhr = some .gemeinde
    ∧ ortsgebietErhaltung ⟨2025, 5, 22⟩ .nebenanlage = none := by decide

/-- **§ 12 Abs 5 Satz 1 und 2**: der höchstmögliche Beitrag des Landes zu einer Fußgänger- oder Radfahrerunterführung in Cent. Beim Neubau
    höchstens 50 von Hundert der Baukosten einer einfachen Bauausführung (abgerundet: ‚höchstens‘); bei der durch Baumaßnahmen des Landes
    nötigen Erweiterung oder Wiederherstellung trägt das Land die Baumaßnahmen zur Gänze.
    @key 20000352/p12/abs5 -/
def landesbeitragHoechstensCent (wiederherstellung : Bool) (einfacheBaukostenCent : Nat) : Nat :=
  if wiederherstellung then einfacheBaukostenCent else einfacheBaukostenCent / 2

/-- **Beim Neubau gibt das Land nie mehr als die Hälfte.** -/
theorem beitrag_hoechstens_haelfte (k : Nat) : 2 * landesbeitragHoechstensCent false k ≤ k := by
  simp only [landesbeitragHoechstensCent, Bool.false_eq_true, ite_false]
  omega

example : landesbeitragHoechstensCent false 10000001 = 5000000 ∧ landesbeitragHoechstensCent true 10000001 = 10000001 := by decide
example : 2 * landesbeitragHoechstensCent false 9 ≤ 9 := beitrag_hoechstens_haelfte 9

/-! ## §§ 10, 11 Abs 2, 13 Abs 2 und 14 -/

/-- **§ 10 Satz 1**: die allgemeine Baulast. Ein Dritter mit besonderem Rechtstitel oder eine Sonderbestimmung geht vor.
    @key 20000352/p10 -/
def allgemeineBaulast (sonderbestimmung dritterMitTitel : Bool) : Traeger :=
  if sonderbestimmung || dritterMitTitel then .nichtGeregelt else .strassenerhalter

/-- **§ 11 Abs 2**: Asphaltierung von Begleitwegen, Gehsteigen, Gehwegen und Radwegen neben Landesstraßen im Freiland: Die Gemeinde zahlt,
    wenn sie auf ihren Wunsch errichtet werden; sonst sagt die Bestimmung nichts.
    @key 20000352/p11/abs2 -/
def asphaltierungFreiland (wunschDerGemeinde : Bool) : Traeger :=
  if wunschDerGemeinde then .gemeinde else .nichtGeregelt

/-- **§ 13 Abs 2**: Anteil einer von zwei Gemeinden an einer Grenzstraße in Cent, `(erste, zweite)`; der Cent bei ungeradem Betrag wird
    der ersten zugeschlagen (Lesart: die Teilung in ganze Cent regelt das Gesetz nicht).
    @key 20000352/p13/abs2 -/
def grenzstrasseAnteileCent (kostenCent : Nat) : Nat × Nat := (kostenCent - kostenCent / 2, kostenCent / 2)

/-- **Die beiden Anteile ergeben die Kosten und unterscheiden sich um höchstens einen Cent.** -/
theorem grenzstrasse_haelften (k : Nat) :
    (grenzstrasseAnteileCent k).1 + (grenzstrasseAnteileCent k).2 = k
      ∧ (grenzstrasseAnteileCent k).1 - (grenzstrasseAnteileCent k).2 ≤ 1 := by
  simp only [grenzstrasseAnteileCent]; omega

/-- **§ 14 Abs 1**: Muss die Straße wegen besonderer Art oder Häufigkeit der Benützung durch ein Unternehmen oder einen Verkehrsinteressenten
    (samt Kundschaften und Zulieferern) aufwändiger gebaut oder erhalten werden, als der allgemeine Verkehr verlangt, so sind die Mehrkosten zu
    vergüten. `aufwaendiger` und `durchSie` sind Tatsachen der Lage.
    @key 20000352/p14/abs1 -/
def mehrkostenZuVerguetenCent (stichtag : Datum) (durchSie aufwaendiger : Wertung) (aufwaendigCent ueblichCent : Nat) : Option Nat :=
  if stichtag.lt ⟨2005, 10, 1⟩ then none else match Wertung.und durchSie aufwaendiger with
  | .ja => some (aufwaendigCent - ueblichCent)
  | .nein => some 0
  | .offen => none

example : mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ ja ja 500000 300000 = some 200000
    ∧ mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ nein offen 500000 300000 = some 0
    ∧ mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ ja nein 500000 300000 = some 0
    ∧ mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ offen ja 500000 300000 = none
    ∧ mehrkostenZuVerguetenCent ⟨2026, 1, 1⟩ ja ja 300000 500000 = some 0
    ∧ allgemeineBaulast false false = .strassenerhalter ∧ allgemeineBaulast true false = .nichtGeregelt
    ∧ allgemeineBaulast false true = .nichtGeregelt
    ∧ asphaltierungFreiland true = .gemeinde ∧ asphaltierungFreiland false = .nichtGeregelt
    ∧ grenzstrasseAnteileCent 101 = (51, 50) := by decide
example : (grenzstrasseAnteileCent 101).1 + (grenzstrasseAnteileCent 101).2 = 101 := (grenzstrasse_haelften 101).1

/-! ## § 7 Abs 5 und 6: Winterdienst -/

/-- **§ 7 Abs 6**: Darf der Winterdienst entfallen? Nur auf Verkehrsflächen untergeordneter Bedeutung ohne bewohnte Gebäude. Der Entfall ist
    ein ‚kann‘; `ja` heißt: er ist zulässig. Der Hinweis nach Satz 2 ist eine Pflicht beim Entfall, keine Voraussetzung.
    @key 20000352/p7/abs6 -/
def winterdienstEntfallMoeglich (untergeordnet : Wertung) (bewohnteGebaeude : Bool) : Wertung :=
  Wertung.und untergeordnet (Wertung.ofBool (!bewohnteGebaeude))

/-- **Der Entfall ist genau dann sicher zulässig, wenn die Fläche untergeordnet ist und kein bewohntes Gebäude daran liegt.** -/
theorem winterdienstEntfallMoeglich_gdw (u : Wertung) (b : Bool) :
    winterdienstEntfallMoeglich u b = ja ↔ u = ja ∧ b = false := by
  cases u <;> cases b <;> decide

example : winterdienstEntfallMoeglich ja false = ja ∧ winterdienstEntfallMoeglich ja true = nein
    ∧ winterdienstEntfallMoeglich offen false = offen ∧ winterdienstEntfallMoeglich offen true = nein := by decide
example : winterdienstEntfallMoeglich ja true ≠ ja := fun h => by
  have := (winterdienstEntfallMoeglich_gdw _ _).1 h; simp at this

/-! ## Mit Stichtag -/

/-- Ab diesem Tag sagen die Funktionen mit Stichtag etwas. -/
def inkraftAb : Datum := ⟨2005, 10, 1⟩

/-- Das Ergebnis der modellierten Fassung am Tag `stichtag`; `none` davor. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt inkraftAb then none else some x

/-- **Vor dem Geltungsbeginn sagt das Modell nichts.** -/
theorem vorher_nichts {α : Type} (stichtag : Datum) (x : α) (h : stichtag.lt inkraftAb = true) : amStichtag stichtag x = none := by
  simp [amStichtag, h]

/-- **§ 10 Satz 1**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def allgemeineBaulastAm (stichtag : Datum) (sonderbestimmung dritterMitTitel : Bool) : Option (Traeger) := amStichtag stichtag (allgemeineBaulast sonderbestimmung dritterMitTitel)

/-- **§ 11 Abs 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def asphaltierungFreilandAm (stichtag : Datum) (wunschDerGemeinde : Bool) : Option (Traeger) := amStichtag stichtag (asphaltierungFreiland wunschDerGemeinde)

/-- **§ 13 Abs 2**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def grenzstrasseAnteileAm (stichtag : Datum) (kostenCent : Nat) : Option (Nat × Nat) := amStichtag stichtag (grenzstrasseAnteileCent kostenCent)

/-- **§ 7 Abs 6**. Mit Stichtag; `none` vor dem Geltungsbeginn. -/
def winterdienstEntfallAm (stichtag : Datum) (untergeordnet : Wertung) (bewohnteGebaeude : Bool) : Option (Wertung) := amStichtag stichtag (winterdienstEntfallMoeglich untergeordnet bewohnteGebaeude)

example : winterdienstEntfallAm ⟨2005, 9, 30⟩ .ja false = none ∧ winterdienstEntfallAm ⟨2005, 10, 1⟩ .ja false = some (Wertung.ja) := by decide
example : allgemeineBaulastAm ⟨2005, 9, 30⟩ false false = none ∧ allgemeineBaulastAm ⟨2005, 10, 1⟩ false false = some (Traeger.strassenerhalter) := by decide
example : asphaltierungFreilandAm ⟨2005, 9, 30⟩ true = none ∧ asphaltierungFreilandAm ⟨2005, 10, 1⟩ true = some (Traeger.gemeinde) := by decide
example : grenzstrasseAnteileAm ⟨2005, 9, 30⟩ 2 = none ∧ grenzstrasseAnteileAm ⟨2005, 10, 1⟩ 2 = some ((1, 1)) := by decide

end AustrianLawLean.BgldStrG.Baulast
