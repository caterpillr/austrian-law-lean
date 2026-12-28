import AustrianLawLean.FSG.Mindestalter6

/-!
# Fahrausbildung in Schulen, Behörden, Feuerwehr, Rettung und Bundesheer (§§ 119 bis 121 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 119 (`NOR40251927`), § 120 (`NOR40213199`), § 121 (`NOR40213200`).

* **Schulen:** Landwirtschaftsschulen dürfen ihre Schüler auf Traktoren ausbilden, HTL im 4. und 5. Jahrgang und technische Fachschulen in der 3. und 4. Klasse, wenn der Lehrplan es verlangt.
* **Behörden:** Bund, Länder und Gemeinden mit mehr als 50 000 Einwohnern dürfen eigene Leute ausbilden, die den Führerschein im Dienst brauchen.
* **Feuerwehr und Rettung** dürfen für Fahrzeuge bis 5 500 kg selbst zusätzlich ausbilden.
* **Tafeln:** Ein „L“ darf nur auf Fahrzeugen stehen, mit denen ausgebildet wird.
* **Seit wann:** § 119 gilt in dieser Fassung seit 1. Jänner 2024, §§ 120 und 121 seit 7. März 2019. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): `KFG 1967 §119`, `§120` und `§121` bei VwGH, OGH und VfGH keine Treffer.

## Zweifel

* **50 000 Einwohner:** Ob die Grenze in § 120 Abs 1 nur für Gemeinden oder auch für Gemeindeverbände gilt, sagt der Satz nicht klar. Für Verbände ist das Ergebnis `offen`.
* **Feuerwehr, Rettung und die übrigen Regeln:** Abs 5 lässt Abs 1 bis 4 „sinngemäß“ gelten. Was das im Einzelnen heißt, etwa bei freiwilligen Ausbildnern, prüft das Modell nicht.
* **Hellblau oder blau:** Bei Behörden ist das „L“ auf hellblauem Grund, in der Fahrschule auf blauem (§ 114 Abs 3). Das Modell unterscheidet die Farbe nicht.

## Nicht modelliert

* @nicht-modelliert 10011384/p119/abs5/satz1: Welche Regeln für Fahrschulen sinngemäß gelten.
* @nicht-modelliert 10011384/p119/abs5/satz2: Ein Leiter darf hier mehr als zwei Schulen betreuen.
* @nicht-modelliert 10011384/p120/abs4: Verordnung.
* @nicht-modelliert 10011384/p121/abs1/satz1: Das Heer bildet seine Lenker selbst aus. Der Heeresführerschein steht in `FSG.Heer22`.
* @nicht-modelliert 10011384/p121/abs1/satz2: Eignung der Heeresfahrlehrer.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 119 bis 121 KFG: Fahrausbildung in Landwirtschaftsschulen und HTL, bei Behörden, Feuerwehr, Rettung und Bundesheer | `schule_fahrausbildung`, `behoerde_fahrausbildung`, `feuerwehr_rettung_ausbildung`

namespace AustrianLawLean.KFG.AusbildungSonderfaelle

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)

/-! ### Schulen (§ 119) -/

/-- Welche Schule. Die Zahl ist der Jahrgang oder die Klasse. -/
inductive Schule where
  | landwirtschaft
  /-- HTL für Maschinenbau oder Elektrotechnik, höhere Lehranstalt für Landtechnik. -/
  | hoehere (jahrgang : Nat)
  /-- Fachschule für Maschinenbau oder Elektrotechnik. -/
  | fachschule (klasse : Nat)
  | andere
  deriving DecidableEq, Repr

/-- Worauf ausgebildet wird. -/
inductive Fahrzeug where
  /-- Traktor, Motorkarren oder selbstfahrende Arbeitsmaschine. -/
  | landmaschine
  | anderesKraftfahrzeug
  deriving DecidableEq, Repr

/-- § 119 Abs 1 und 3: Darf die Schule ihre Schüler im Fahren ausbilden? `lehrplanVerlangtEs`: Die Ausbildung ist nötig, um das Lehrziel zu erreichen.
    * @key 10011384/p119/abs1
    * @key 10011384/p119/abs3 -/
def schuleDarfAusbilden (s : Schule) (f : Fahrzeug) (lehrplanVerlangtEs : Bool) : Bool :=
  lehrplanVerlangtEs && (match s with
  | .landwirtschaft => f == .landmaschine
  | .hoehere j => j == 4 || j == 5
  | .fachschule k => k == 3 || k == 4
  | .andere => false)

/-- § 119 Abs 2: Darf eine Landwirtschaftsschule den Fahrkurs woanders abhalten? Nur in einer anderen solchen Schule, für deren Schüler und mit Bewilligung für genau diesen Kurs.
    * @key 10011384/p119/abs2/satz1
    * @key 10011384/p119/abs2/satz2 -/
def auswaertigerKurs (inAndererLandwirtschaftsschule nurDerenSchueler bewilligungFuerDiesenKurs : Bool) : Bool :=
  inAndererLandwirtschaftsschule && nurDerenSchueler && bewilligungFuerDiesenKurs

/-- Die persönlichen Voraussetzungen des § 109 Abs 1, nach Buchstaben. -/
inductive Voraussetzung where
  | alterUndStaat | vertrauen | leistungsfaehigkeit | persoenlicheLeitung | technischeAusbildung | fahrschullehrer | fahrpraxis | erfahrung
  deriving DecidableEq, Repr

/-- § 119 Abs 4: Braucht der Leiter der Fahrausbildung an einer Schule diese Voraussetzung? Alle, die ein Fahrschulinhaber braucht, außer Leistungsfähigkeit (lit c) und Jahre als Fahrschullehrer (lit h).
    * @key 10011384/p119/abs4 -/
def schulleiterBraucht (v : Voraussetzung) : Bool := v != .leistungsfaehigkeit && v != .erfahrung

/-! ### Behörden, Feuerwehr, Rettung (§ 120) -/

/-- Wer Bedienstete ausbilden will. -/
inductive Stelle where
  | bundOderLand
  | gemeindeverband
  | gemeinde (einwohner : Nat)
  /-- Unternehmen, das eine dieser Gebietskörperschaften unter ihrer Haftung betreibt. `traegerDarf`: Der Träger darf selbst ausbilden. -/
  | betriebMitHaftung (traegerDarf : Bool)
  | andere
  deriving DecidableEq, Repr

/-- § 120 Abs 1 Satz 1: Darf die Stelle eigene Fahrkurse abhalten? Gemeinden erst über 50 000 Einwohnern. Ob die Grenze auch für Gemeindeverbände gilt, ist offen (siehe Zweifel).
    * @key 10011384/p120/abs1/satz1 -/
def stelleDarfAusbilden (s : Stelle) : Wertung :=
  match s with
  | .bundOderLand => .ja
  | .gemeindeverband => .offen
  | .gemeinde n => Wertung.ofBool (decide (50000 < n))
  | .betriebMitHaftung t => Wertung.ofBool t
  | .andere => .nein

/-- § 120 Abs 1: Darf ein Bediensteter am `tag` in den Kurs? Er braucht den Führerschein für den Dienst, und höchstens drei Monate fehlen auf das Mindestalter. In der Fahrschule sind es sechs.
    * @key 10011384/p120/abs1/satz2 -/
def bediensteterDarfInKurs (s : Stelle) (fuerDienstNoetig : Bool) (ausbildnerAusEigenemPersonal : Bool) (ausbildnerGeeignet : Wertung) (geburt tag : Datum) (mindestalter : Nat) : Wertung :=
  Wertung.und (Wertung.und (stelleDarfAusbilden s) (Wertung.ofBool (fuerDienstNoetig && ausbildnerAusEigenemPersonal)))
    (Wertung.und ausbildnerGeeignet (FSG.Mindestalter6.vorVollendung geburt tag mindestalter 3))

/-- Wer eine Zusatzausbildung für Lenker anbietet. -/
inductive Organisation where
  /-- `inLandesschule`: in der Landesfeuerwehrschule, sonst direkt bei der Feuerwehr. -/
  | feuerwehr (inLandesschule : Bool)
  /-- Busunternehmen mit so vielen Bussen im Ortslinienverkehr oder für Stadtrundfahrten. -/
  | busunternehmen (busse : Nat)
  /-- Gesetzlich anerkannte Rettungsorganisation. -/
  | rettung
  deriving DecidableEq, Repr

/-- § 120 Abs 5: Darf die Organisation Lenker für Fahrzeuge mit dieser höchsten zulässigen Gesamtmasse (in kg) selbst zusätzlich ausbilden? Den Führerschein ersetzt das nicht.
    * @key 10011384/p120/abs5/satz1
    * @key 10011384/p120/abs5/z1
    * @key 10011384/p120/abs5/z2
    * @key 10011384/p120/abs5/z3 -/
def zusatzausbildungErlaubt (o : Organisation) (masseKg : Nat) : Bool :=
  match o with
  | .feuerwehr schule => schule || decide (masseKg ≤ 5500)
  | .busunternehmen n => decide (50 < n)
  | .rettung => decide (masseKg ≤ 5500)

/-! ### Fahrzeuge und Papiere (§§ 120, 121) -/

/-- Welches Fahrzeug eine Behörde oder das Heer verwendet und wie es bezeichnet ist. -/
structure Kursfahrzeug where
  wirdZurAusbildungVerwendet : Bool
  /-- Tafeln »L« und eine Aufschrift, aus beiden Richtungen lesbar. -/
  gekennzeichnet : Bool
  /-- Man kann vom Beifahrersitz aus eingreifen. -/
  eingriffMoeglich : Bool
  /-- Es liegen besondere Umstände vor, unter denen es auch ohne geht. -/
  besondereUmstaende : Wertung
  deriving DecidableEq, Repr

/-- § 120 Abs 2 und § 121 Abs 2: Ist das Auto richtig ausgestattet und bezeichnet? Wer nicht ausbildet, darf die Tafeln nicht führen.
    * @key 10011384/p120/abs2/satz1
    * @key 10011384/p120/abs2/satz2
    * @key 10011384/p120/abs2/satz3
    * @key 10011384/p121/abs2/satz1
    * @key 10011384/p121/abs2/satz2
    * @key 10011384/p121/abs2/satz3 -/
def kursfahrzeugRichtig (f : Kursfahrzeug) : Wertung :=
  if !f.wirdZurAusbildungVerwendet then Wertung.ofBool (!f.gekennzeichnet) else
  Wertung.und (Wertung.ofBool f.gekennzeichnet) (Wertung.oder (Wertung.ofBool f.eingriffMoeglich) f.besondereUmstaende)

/-- Wer in der Fahrstunde unterrichtet. -/
inductive Lehrer where
  | behoerdenausbildner
  | heeresfahrlehrer
  deriving DecidableEq, Repr

/-- Was er mithat. -/
inductive Papier where
  /-- Bescheinigung der Dienststelle, dass er zum Ausbildner bestellt ist. -/
  | bescheinigungDienststelle
  | heeresfahrlehrerausweis
  | nichts
  deriving DecidableEq, Repr

/-- § 120 Abs 3 Satz 1, § 121 Abs 1 Satz 3 und Abs 3 Satz 1: Hat er das richtige Papier mit?
    * @key 10011384/p120/abs3/satz1
    * @key 10011384/p121/abs1/satz3
    * @key 10011384/p121/abs3/satz1 -/
def papierRichtig (l : Lehrer) (p : Papier) : Bool :=
  match l with
  | .behoerdenausbildner => p == .bescheinigungDienststelle
  | .heeresfahrlehrer => p == .heeresfahrlehrerausweis

/-! ### Sätze -/

/-- **Schulen:** Landwirtschaftsschulen für Traktoren, HTL in der 4. und 5., Fachschulen in der 3. und 4. Klasse, und nur, wenn der Lehrplan es verlangt. -/
theorem schule_fahrausbildung :
    schuleDarfAusbilden .landwirtschaft .landmaschine true = true ∧ schuleDarfAusbilden .landwirtschaft .anderesKraftfahrzeug true = false ∧ schuleDarfAusbilden .landwirtschaft .landmaschine false = false ∧
    (List.range 6).map (fun j => schuleDarfAusbilden (.hoehere j) .anderesKraftfahrzeug true) = [false, false, false, false, true, true] ∧ (List.range 5).map (fun k => schuleDarfAusbilden (.fachschule k) .anderesKraftfahrzeug true) = [false, false, false, true, true] ∧
    schuleDarfAusbilden .andere .landmaschine true = false ∧ auswaertigerKurs true true true = true ∧ auswaertigerKurs false true true = false ∧ auswaertigerKurs true false true = false ∧ auswaertigerKurs true true false = false ∧
    schulleiterBraucht .erfahrung = false ∧ schulleiterBraucht .leistungsfaehigkeit = false ∧ [Voraussetzung.alterUndStaat, .vertrauen, .persoenlicheLeitung, .technischeAusbildung, .fahrschullehrer, .fahrpraxis].all schulleiterBraucht = true := by decide

/-- **Behörden:** Bund, Länder und Gemeinden über 50 000 Einwohnern, frühestens drei Monate vor dem Mindestalter. -/
theorem behoerde_fahrausbildung :
    stelleDarfAusbilden .bundOderLand = .ja ∧ stelleDarfAusbilden (.gemeinde 50000) = .nein ∧ stelleDarfAusbilden (.gemeinde 50001) = .ja ∧ stelleDarfAusbilden .gemeindeverband = .offen ∧ stelleDarfAusbilden (.betriebMitHaftung true) = .ja ∧ stelleDarfAusbilden (.betriebMitHaftung false) = .nein ∧ stelleDarfAusbilden .andere = .nein ∧
    bediensteterDarfInKurs .bundOderLand true true .ja ⟨2009, 6, 10⟩ ⟨2027, 3, 9⟩ 18 = .nein ∧ bediensteterDarfInKurs .bundOderLand true true .ja ⟨2009, 6, 10⟩ ⟨2027, 3, 10⟩ 18 = .ja ∧ bediensteterDarfInKurs .bundOderLand false true .ja ⟨2009, 6, 10⟩ ⟨2027, 3, 10⟩ 18 = .nein ∧
    bediensteterDarfInKurs .bundOderLand true false .ja ⟨2009, 6, 10⟩ ⟨2027, 3, 10⟩ 18 = .nein ∧ bediensteterDarfInKurs .bundOderLand true true .offen ⟨2009, 6, 10⟩ ⟨2027, 3, 10⟩ 18 = .offen ∧ bediensteterDarfInKurs .andere true true .ja ⟨2009, 6, 10⟩ ⟨2027, 3, 10⟩ 18 = .nein := by decide

/-- **Feuerwehr und Rettung** bilden für Fahrzeuge bis 5 500 kg selbst aus. Für schwerere muss die Feuerwehr in die Landesschule. -/
theorem feuerwehr_rettung_ausbildung :
    zusatzausbildungErlaubt (.feuerwehr false) 5500 = true ∧ zusatzausbildungErlaubt (.feuerwehr false) 5501 = false ∧ zusatzausbildungErlaubt (.feuerwehr true) 14000 = true ∧ zusatzausbildungErlaubt .rettung 5500 = true ∧ zusatzausbildungErlaubt .rettung 5501 = false ∧
    zusatzausbildungErlaubt (.busunternehmen 50) 18000 = false ∧ zusatzausbildungErlaubt (.busunternehmen 51) 18000 = true := by decide

/-- **Fahrzeuge und Papiere:** Tafeln nur an Autos, mit denen ausgebildet wird. Das Heer hat einen eigenen Ausweis. -/
theorem kursfahrzeug_und_papiere :
    kursfahrzeugRichtig ⟨true, true, true, .nein⟩ = .ja ∧ kursfahrzeugRichtig ⟨true, false, true, .nein⟩ = .nein ∧ kursfahrzeugRichtig ⟨true, true, false, .nein⟩ = .nein ∧ kursfahrzeugRichtig ⟨true, true, false, .ja⟩ = .ja ∧ kursfahrzeugRichtig ⟨true, true, false, .offen⟩ = .offen ∧
    kursfahrzeugRichtig ⟨false, true, true, .ja⟩ = .nein ∧ kursfahrzeugRichtig ⟨false, false, false, .nein⟩ = .ja ∧
    papierRichtig .behoerdenausbildner .bescheinigungDienststelle = true ∧ papierRichtig .behoerdenausbildner .heeresfahrlehrerausweis = false ∧ papierRichtig .heeresfahrlehrer .heeresfahrlehrerausweis = true ∧ papierRichtig .heeresfahrlehrer .nichts = false := by decide

end AustrianLawLean.KFG.AusbildungSonderfaelle
