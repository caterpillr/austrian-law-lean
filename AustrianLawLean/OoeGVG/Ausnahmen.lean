import AustrianLawLean.OoeGVG.Genehmigung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. GVG 1994: Geltungsbereich, Freizeitwohnsitz, nahe Angehörige (§§ 1 Abs 3, 2 Abs 6 bis 8, 4 Abs 1 lit d)

Fassung: RIS, Oö. Grundverkehrsgesetz 1994 (Oö. GVG 1994), Gesetzesnummer `10000413`, CC BY 4.0. Dokumentnummern:
§ 1 (`LOO40018975`, in Kraft seit 28. Juli 2018), § 2 (`LOO40022310`, seit 1. Juli 2021), § 4 (`LOO40018977`; ab
1. Jänner 2027 gilt eine neue Fassung des § 4, siehe `OoeGVG.Genehmigung`).

Zitate (wörtlich, RIS):
* **§ 1 Abs 3:** „Den Bestimmungen dieses Landesgesetzes unterliegen nicht Rechtserwerbe an Grundstücken, wenn
  1. das Grundstück in das Eisenbahnbuch eingetragen ist, 2. der Rechtserwerb von der Vermessungsbehörde beurkundet den
  Voraussetzungen des § 13 oder der §§ 15 bis 22 des Liegenschaftsteilungsgesetzes, BGBl. Nr. 3/1930, in der Fassung des
  Bundesgesetzes BGBl. I Nr. 190/2013, entspricht“, „die Agrarbehörde bestätigt, dass das Rechtsgeschäft nicht den
  Zielsetzungen des Abs. 1 widerspricht“ (Z 3), „im Zug einer agrarpolitischen Förderungsmaßnahme einer Gebietskörperschaft
  abgeschlossen wird und dies die Landesregierung bestätigt“ (Z 4).
* **§ 2 Abs 6:** „in einem Gebäude bzw. in einem Teil eines Gebäudes (Wohnung) begründet“, „nicht zur Deckung eines ganzjährig gegebenen Wohnbedarfs, sondern zum Aufenthalt während des
  Wochenendes, des Urlaubs, der Ferien oder sonst nur zeitweilig zu Erholungszwecken“; ausgenommen sind „auf bewilligten
  Campingplätzen oder sonst kürzer als zwei Monate abgestellt“ (Z 4, Wohnwägen und Mobilheime).
* **§ 2 Abs 7:** „Verwandte oder Verschwägerte in gerader Linie und bis zum dritten Grad der Seitenlinie sowie deren
  Ehegattinnen bzw. Ehegatten, eingetragene Partnerinnen bzw. Partner oder Lebensgefährtinnen bzw. Lebensgefährten“,
  „Wahl-, Stief- oder Pflegekinder sowie deren …“; „Der Tod einer Partnerin bzw. eines Partners einer ein
  Schwägerschafts- oder Stiefkindschaftsverhältnis begründenden Ehe oder eingetragenen Partnerschaft beendet dieses nicht.“
* **§ 2 Abs 8:** „durch mindestens drei Jahre hindurch in einer in wirtschaftlicher Hinsicht gleich einer Ehe
  eingerichteten Haushaltsgemeinschaft leben“
* **§ 4 Abs 1 lit d:** „wenn durch die Übertragung Alleineigentum eines nahen Angehörigen (§ 2 Abs. 7) oder Miteigentum
  von nahen Angehörigen, die Ehegatten, eingetragene Partnerinnen bzw. Partner oder Lebensgefährtinnen bzw.
  Lebensgefährten sind, begründet wird“

## Geltungsbeginn

Die Funktionen mit `stichtag` (Tag des Rechtsgeschäfts) sagen vor dem 28. Juli 2018 (§ 1) bzw. vor dem 1. Juli 2021
(§ 2) `none`: Ab diesen Tagen führt das RIS die geltende Fassung. Frühere Fassungen sind nicht modelliert. Rechtstitel
von vor dem 1. Dezember 1994 nimmt § 36 Abs 3 ganz aus.

## Rechtsprechung

Keine zu den hier modellierten Regeln gefunden. Abgefragt am 28. 12. 2026, ‚GVG OÖ 1994 §1‘ und ‚§2‘, nur VwGH: je ein
Rechtssatz (Ra 2021/11/0032 zu Auflagen; 97/16/0035 zu § 2 Abs 2 in einer alten Fassung). LVwG und OGH nicht abgefragt.

## Lesarten

* § 2 Abs 7: Die Beziehung wird von der Person aus gesehen, deren Angehöriger gesucht ist (beim § 4 Abs 1 lit d von der
  übertragenden Person aus). Stiefeltern sind in gerader Linie verschwägert und damit erfasst. Wahleltern nennt Z 3
  nicht; ob sie als Verwandte in gerader Linie zählen, lässt der Wortlaut offen (`offen`). Pflegeeltern sind nicht
  genannt.
* § 2 Abs 6 Z 4: „auf bewilligten Campingplätzen“ gilt ohne Zeitgrenze, „sonst“ nur bei kürzer als zwei Monaten.
* § 2 Abs 6 Satz 1 spricht von Gebäuden. Ob ein Wohnwagen, der sonst zwei Monate oder länger steht, ein
  Freizeitwohnsitz sein kann (Umkehrschluss aus Z 4) oder nie (kein Gebäude), bleibt `offen`.
* Fristen: `bis` ist der Tag, an dem der Wagen entfernt wird; ‚zwei Monate‘ endet mit dem Tag, der dem ersten Tag nach
  zwei Monaten entspricht (Gegenlesart: der letzte Standtag zählt voll mit, dann ein Tag früher). Die drei Jahre des
  Abs 8 sind am entsprechenden Kalendertag voll (Gegenlesart: schon am Vortag).

## Nicht modelliert

* § 2 Abs 1 bis 5 (Grundstücksarten, Ausländer, Hauptwohnsitz): Art und Staatsangehörigkeit sind Eingaben; Ausländer
  stehen in `OoeGVG.Auslaender`.
* Ob jemand die Absicht hat, den Ort nur zeitweilig zu nutzen, ist eine Wertung.
* `naheAngehoerig` und `litD` liefern eine `Wertung`, `Genehmigung.Erwerb` verlangt `Bool`: Nur ein entschiedenes
  Ergebnis darf dort eingetragen werden, ein `offen` nicht als `false`.
* @nicht-modelliert 10000413/p1/abs1: Ziele des Gesetzes, ohne eigene Rechtsfolge.
* @nicht-modelliert 10000413/p1/abs2: die erfassten Rechtserwerbe; die Art ist in `OoeGVG.Genehmigung` Eingabe.
* @nicht-modelliert 10000413/p1/abs4: Vorbehalt anderer Landesgesetze und der Zuständigkeit des Bundes.
* @nicht-modelliert 10000413/p4/abs2: Genehmigungsvoraussetzungen, in `OoeGVG.Genehmigung`.
* @nicht-modelliert 10000413/p4/abs3: ordnungsgemäße Bewirtschaftung, in `OoeGVG.Erwerber`.
* @nicht-modelliert 10000413/p4/abs4: zweijährige Tätigkeit, in `OoeGVG.Erwerber`.
* @nicht-modelliert 10000413/p4/abs4a: juristische Personen, in diesem Modul nicht geführt.
* @nicht-modelliert 10000413/p4/abs5: überwiegendes Interesse, in `OoeGVG.Genehmigung` als `offen`.
* @nicht-modelliert 10000413/p4/abs6: Untersagungsgründe, in `OoeGVG.Genehmigung`.
* @nicht-modelliert 10000413/p4/abs7: Verordnung über Freigebiete; ob ein Gebiet darunter fällt, ist Eingabe.
* @nicht-modelliert 10000413/p4/abs8: Anteilserwerb an Gesellschaften, in `OoeGVG.Erwerber`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Abs 3, 2 Abs 6 bis 8, 4 Abs 1 lit d Oö. GVG 1994 | `zwei_geschwister_nicht`, `ausserhalb_frei`

namespace AustrianLawLean.OoeGVG.Ausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der modellierten Fassung des § 1. -/
def paragraph1Ab : Datum := ⟨2018, 7, 28⟩

/-- Beginn der modellierten Fassung des § 2. -/
def paragraph2Ab : Datum := ⟨2021, 7, 1⟩

/-! ## § 1 Abs 3: Rechtserwerbe außerhalb des Gesetzes -/

/-- Die Tatsachen des § 1 Abs 3. -/
structure Geltung where
  /-- Z 1: das Grundstück ist in das Eisenbahnbuch eingetragen. -/
  eisenbahnbuch : Bool
  /-- Z 2: die Vermessungsbehörde beurkundet die §§ 13 oder 15 bis 22 Liegenschaftsteilungsgesetz. -/
  vermessungBeurkundet : Bool
  /-- Z 3: vor der Agrarbehörde als Bodenreform abgeschlossen oder durch sie festgestellt oder genehmigt. -/
  bodenreform : Bool
  /-- Z 3: die Agrarbehörde bestätigt, dass das Geschäft den Zielen des § 1 Abs 1 nicht widerspricht. -/
  agrarBestaetigt : Bool
  /-- Z 4: im Zug einer agrarpolitischen Förderungsmaßnahme einer Gebietskörperschaft. -/
  foerderung : Bool
  /-- Z 4: die Landesregierung bestätigt das. -/
  landesBestaetigt : Bool
  deriving Repr

/-- Eine der Ziffern des § 1 Abs 3 trifft zu. Z 3 und 4 brauchen die Bestätigung. -/
def ausserhalb (g : Geltung) : Bool :=
  g.eisenbahnbuch || g.vermessungBeurkundet || (g.bodenreform && g.agrarBestaetigt) || (g.foerderung && g.landesBestaetigt)

/-- § 1 Abs 3: Nimmt keine Ziffer des Abs 3 den Rechtserwerb aus dem Gesetz? `some true` heißt nur das: Ob der Erwerb zu den
    in Abs 2 erfassten gehört (unter Lebenden, Z 1 bis 6), ist damit nicht geprüft. `none` vor dem 28. Juli 2018.

    @key p1/abs3 -/
def nichtAusgenommen (stichtag : Datum) (g : Geltung) : Option Bool :=
  if Datum.lt stichtag paragraph1Ab then none else some (!ausserhalb g)

/-- Ausgewiesen (folgt unmittelbar aus den Definitionen): Bodenreform und Förderung nehmen den Erwerb ohne die Bestätigung nicht aus dem Gesetz. -/
theorem ohne_bestaetigung_nicht_ausgenommen (stichtag : Datum) (g : Geltung) (hs : Datum.lt stichtag paragraph1Ab = false)
    (he : g.eisenbahnbuch = false) (hv : g.vermessungBeurkundet = false) (ha : g.agrarBestaetigt = false)
    (hl : g.landesBestaetigt = false) : nichtAusgenommen stichtag g = some true := by
  simp [nichtAusgenommen, hs, ausserhalb, he, hv, ha, hl]

/-- Die Ausnahme des § 1 Abs 3 geht jeder Prüfung nach § 4 vor: Erwerbe außerhalb brauchen keine Genehmigung nach
    diesem Gesetz (`none`, wenn das Modell die Fassung nicht führt). Sonst entscheidet `OoeGVG.Genehmigung.ergebnis`, das § 4 in
    der Fassung bis 31. Dezember 2026 abbildet: ab dem 1. Jänner 2027 (LOO40027112) dann `none`. -/
def ergebnis (stichtag : Datum) (g : Geltung) (e : Genehmigung.Erwerb) (w : Genehmigung.Wertungen) :
    Option Genehmigung.Ergebnis :=
  (nichtAusgenommen stichtag g).bind fun u =>
    if u then (if Datum.lt stichtag ⟨2027, 1, 1⟩ then some (Genehmigung.ergebnis e w) else none) else some .frei

/-- Ein Erwerb außerhalb des Gesetzes ist frei, gleich wie die Wertungen ausfallen. -/
theorem ausserhalb_frei (stichtag : Datum) (g : Geltung) (e : Genehmigung.Erwerb) (w : Genehmigung.Wertungen)
    (hs : Datum.lt stichtag paragraph1Ab = false) (h : ausserhalb g = true) :
    ergebnis stichtag g e w = some .frei := by
  simp [ergebnis, nichtAusgenommen, hs, h]

/-- Musterwerte für die Beispiele. -/
def musterGeltung : Geltung :=
  { eisenbahnbuch := false, vermessungBeurkundet := false, bodenreform := false, agrarBestaetigt := false,
    foerderung := false, landesBestaetigt := false }

example : nichtAusgenommen ⟨2026, 1, 1⟩ musterGeltung = some true
    ∧ nichtAusgenommen ⟨2026, 1, 1⟩ { musterGeltung with eisenbahnbuch := true } = some false
    ∧ nichtAusgenommen ⟨2026, 1, 1⟩ { musterGeltung with vermessungBeurkundet := true } = some false
    ∧ nichtAusgenommen ⟨2026, 1, 1⟩ { musterGeltung with bodenreform := true } = some true
    ∧ nichtAusgenommen ⟨2026, 1, 1⟩ { musterGeltung with bodenreform := true, agrarBestaetigt := true } = some false
    ∧ nichtAusgenommen ⟨2026, 1, 1⟩ { musterGeltung with foerderung := true, landesBestaetigt := true } = some false
    ∧ nichtAusgenommen ⟨2018, 7, 27⟩ musterGeltung = none
    ∧ nichtAusgenommen ⟨2018, 7, 28⟩ musterGeltung = some true := by decide

example : ergebnis ⟨2026, 1, 1⟩ { musterGeltung with eisenbahnbuch := true }
    { art := .eigentum, landForstlich := true, freigebiet := false, anMiteigentuemer := false,
      fuehrtNichtZurTeilung := false, ehegattenOderPartner := false, betriebAnNaheAngehoerige := false,
      flaecheZehnJahre := 50000, angrenzend := false, anderenBereitsGenutzt := false }
    { untersagungsgrund := .ja } = some .frei := ausserhalb_frei _ _ _ _ (by decide) (by decide)

/-! ## § 2 Abs 7: nahe Angehörige -/

/-- Das Verhältnis der Person zur Bezugsperson. -/
inductive Grund where
  /-- Z 1: Ehegattin, Ehegatte, eingetragene Partnerin, Partner, Lebensgefährtin oder Lebensgefährte. -/
  | partner
  /-- Verwandt in gerader Linie (Kinder, Enkel, Eltern, Großeltern). -/
  | verwandtGerade
  /-- Verschwägert in gerader Linie (etwa Schwiegerkind, Stiefelternteil). -/
  | verschwaegertGerade
  /-- Verwandt in der Seitenlinie im Grad `n` (Geschwister 2, Onkel und Neffe 3, Cousins 4). -/
  | verwandtSeite (grad : Nat)
  /-- Verschwägert in der Seitenlinie im Grad `n`. -/
  | verschwaegertSeite (grad : Nat)
  /-- Z 3: Wahl-, Stief- oder Pflegekind. -/
  | wahlStiefPflegekind
  /-- Wahlelternteil. -/
  | wahlelternteil
  /-- Pflegeelternteil. -/
  | pflegeelternteil
  | sonstige
  deriving DecidableEq, Repr

/-- § 2 Abs 7 Z 1 bis 3. Lebensgefährten sind `.partner` erst, wenn § 2 Abs 8 erfüllt ist (`lebensgefaehrten`).
    `partnerDavon` heißt: die Person ist nicht selbst in diesem Verhältnis, sondern Ehegatte,
    eingetragener Partner oder Lebensgefährte jemandes, der es ist (Z 2 und 3 „sowie deren …“). `none` vor dem 1. Juli
    2021.

    @key p2/abs7 -/
def naheAngehoerig (stichtag : Datum) (g : Grund) (partnerDavon : Bool) : Option Wertung :=
  if Datum.lt stichtag paragraph2Ab then none
  else some (match g with
    | .partner => if partnerDavon then .nein else .ja
    | .verwandtGerade | .verschwaegertGerade | .wahlStiefPflegekind => .ja
    | .verwandtSeite n | .verschwaegertSeite n => Wertung.ofBool (decide (2 ≤ n ∧ n ≤ 3))
    | .wahlelternteil => .offen
    | .pflegeelternteil | .sonstige => .nein)

/-- Ausgewiesen (folgt unmittelbar aus den Definitionen): Cousins (vierter Grad) sind keine nahen Angehörigen, Onkel und Neffen (dritter Grad) schon, auch als Verschwägerte. -/
theorem cousin_nicht (stichtag : Datum) (p : Bool) (hs : Datum.lt stichtag paragraph2Ab = false) :
    naheAngehoerig stichtag (.verwandtSeite 4) p = some .nein
    ∧ naheAngehoerig stichtag (.verwandtSeite 3) p = some .ja
    ∧ naheAngehoerig stichtag (.verschwaegertSeite 3) p = some .ja := by
  simp [naheAngehoerig, hs, Wertung.ofBool]

/-- Ausgewiesen (folgt unmittelbar aus den Definitionen): Partner eines Angehörigen zählen mit, Z 1 hat kein ‚sowie deren‘, der Partner eines Partners zählt nicht. -/
theorem schwiegerkind_zaehlt (stichtag : Datum) (hs : Datum.lt stichtag paragraph2Ab = false) :
    naheAngehoerig stichtag .verwandtGerade true = some .ja
    ∧ naheAngehoerig stichtag .wahlStiefPflegekind true = some .ja
    ∧ naheAngehoerig stichtag .partner true = some .nein := by
  simp [naheAngehoerig, hs]

example : naheAngehoerig ⟨2021, 6, 30⟩ .partner false = none
    ∧ naheAngehoerig ⟨2021, 7, 1⟩ .partner false = some .ja
    ∧ naheAngehoerig ⟨2026, 1, 1⟩ .wahlelternteil false = some .offen
    ∧ naheAngehoerig ⟨2026, 1, 1⟩ .pflegeelternteil false = some .nein
    ∧ naheAngehoerig ⟨2026, 1, 1⟩ (.verwandtSeite 2) false = some .ja
    ∧ naheAngehoerig ⟨2026, 1, 1⟩ (.verwandtSeite 1) false = some .nein
    ∧ naheAngehoerig ⟨2026, 1, 1⟩ .verschwaegertGerade false = some .ja := by decide

/-- § 4 Abs 1 lit d: Alle land- und forstwirtschaftlichen Grundstücke eines Betriebs gehen an einen nahen Angehörigen
    zu Alleineigentum oder an zwei nahe Angehörige zu Miteigentum, die untereinander Ehegatten, eingetragene Partner
    oder Lebensgefährten sind. `alleGrundstuecke`: alle Grundstücke des Betriebs werden übertragen. `gehoertDanachGanz`:
    nach der Übertragung gehören sie zur Gänze den Erwerbenden (nicht etwa nur zur Hälfte). `eigentum`: es wird Eigentum
    übertragen (lit d gilt nicht für die Verpachtung). Die Funktion hat keinen Stichtag und folgt der Fassung im Kopf. `erwerber` sind die
    Verhältnisse der Erwerbenden. Ohne Erwerber oder mit mehr als zweien ist die Ausnahme nicht erfüllt.

    @key p4/abs1/litd -/
def litD (eigentum alleGrundstuecke gehoertDanachGanz untereinanderPaar : Bool) (erwerber : List Wertung) : Wertung :=
  if !eigentum || !alleGrundstuecke || !gehoertDanachGanz then .nein
  else match erwerber with
    | [a] => a
    | [a, b] => if untereinanderPaar then Wertung.und a b else .nein
    | _ => .nein

/-- Zwei Kinder, die nicht miteinander verheiratet sind, fallen nicht unter lit d, auch wenn beide nahe Angehörige sind. -/
theorem zwei_geschwister_nicht (alle ganz : Bool) (a b : Wertung) : litD true alle ganz false [a, b] = .nein := by
  cases alle <;> cases ganz <;> simp [litD]

/-- Gehören die Grundstücke den Erwerbenden nach der Übertragung nicht zur Gänze, ist lit d nicht erfüllt. -/
theorem halber_hof_nicht (alle paar : Bool) (e : List Wertung) : litD true alle false paar e = .nein := by
  cases alle <;> simp [litD]

example : litD true true true false [.ja] = .ja ∧ litD true true true true [.ja, .ja] = .ja
    ∧ litD true true true true [.ja, .nein] = .nein ∧ litD true true true true [.ja, .offen] = .offen
    ∧ litD true false true false [.ja] = .nein ∧ litD true true false false [.ja] = .nein ∧ litD true true true true [] = .nein
    ∧ litD true true true true [.ja, .ja, .ja] = .nein := by decide

/-! ## § 2 Abs 8: Lebensgefährten -/

/-- § 2 Abs 8: mindestens drei Jahre in einer wirtschaftlich eheähnlichen Haushaltsgemeinschaft. Ob sie so eingerichtet
    ist, ist eine Wertung; die drei Jahre werden gerechnet. `ununterbrochen`: die Gemeinschaft besteht seit `beginn` ohne
    Unterbrechung bis zum Stichtag. `none` vor dem 1. Juli 2021.

    @key p2/abs8 -/
def lebensgefaehrten (beginn stichtag : Datum) (ununterbrochen : Bool) (gleichEhe : Wertung) : Option Wertung :=
  if Datum.lt stichtag paragraph2Ab then none
  else some (if ununterbrochen && Datum.le (Datum.plusJahre beginn 3) stichtag then gleichEhe else .nein)

example : lebensgefaehrten ⟨2023, 3, 1⟩ ⟨2026, 3, 1⟩ true .ja = some .ja
    ∧ lebensgefaehrten ⟨2023, 3, 1⟩ ⟨2026, 2, 28⟩ true .ja = some .nein
    ∧ lebensgefaehrten ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ true .offen = some .offen
    ∧ lebensgefaehrten ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ false .ja = some .nein := by decide

/-! ## § 2 Abs 6: Freizeitwohnsitz -/

/-- Wo jemand wohnt (§ 2 Abs 6 Z 1 bis 4). -/
inductive Ort where
  /-- Gebäude oder Wohnung, keine der Ziffern. -/
  | gebaeude
  /-- Z 1: Gastgewerbebetrieb zur Beherbergung. -/
  | gastgewerbe
  /-- Z 2: Kur- und Erholungsheim von öffentlichen Einrichtungen, Betrieben oder der freien Jugendwohlfahrt. -/
  | kurheim
  /-- Z 3: Wohnraum der Privatzimmervermietung. -/
  | privatzimmer
  /-- Z 4: Wohnwagen oder Mobilheim auf bewilligtem Campingplatz. -/
  | campingBewilligt
  /-- Z 4: Wohnwagen oder Mobilheim sonst, abgestellt von `von` bis `bis`. -/
  | wohnwagenSonst (von bis : Datum)
  deriving DecidableEq, Repr

/-- § 2 Abs 6 Z 1 bis 4: dort kann kein Freizeitwohnsitz begründet werden. ‚Kürzer als zwei Monate‘: Der Wagen wird
    vor dem Tag entfernt, der dem Anfang nach zwei Monaten entspricht. -/
def ausgeschlossen : Ort → Bool
  | .gebaeude => false
  | .gastgewerbe | .kurheim | .privatzimmer | .campingBewilligt => true
  | .wohnwagenSonst von bis => Datum.le von bis && Datum.lt bis (Datum.plusMonate von 2)

/-- § 2 Abs 6: Freizeitwohnsitz in einem Gebäude, wenn die Absicht auf zeitweilige Nutzung zu Erholungszwecken
    gerichtet ist. Beim lang abgestellten Wohnwagen abseits des Campingplatzes ist höchstens `offen` (kein Gebäude).
    `none` vor dem 1. Juli 2021 und bei einem Ende vor dem Anfang.

    @key p2/abs6 -/
def freizeitwohnsitz (stichtag : Datum) (o : Ort) (zeitweiligZurErholung : Wertung) : Option Wertung :=
  if Datum.lt stichtag paragraph2Ab then none
  else match o with
    | .wohnwagenSonst von bis =>
      if Datum.lt bis von then none
      else some (if ausgeschlossen o then .nein else Wertung.und zeitweiligZurErholung .offen)
    | .gebaeude => some zeitweiligZurErholung
    | .gastgewerbe | .kurheim | .privatzimmer | .campingBewilligt => some .nein

/-- In einem ausgeschlossenen Ort entsteht kein Freizeitwohnsitz, was auch die Absicht ist. -/
theorem ausgeschlossen_nie_ooe (stichtag : Datum) (o : Ort) (a : Wertung) (hs : Datum.lt stichtag paragraph2Ab = false)
    (h : ausgeschlossen o = true) : freizeitwohnsitz stichtag o a = some .nein := by
  cases o with
  | wohnwagenSonst von bis =>
    have hn : Datum.lt bis von = false := by
      simp only [ausgeschlossen, Bool.and_eq_true] at h
      have hv := h.1
      simp [Datum.le, Datum.lt] at hv ⊢
      omega
    simp [freizeitwohnsitz, hs, hn, h]
  | gebaeude => simp [ausgeschlossen] at h
  | gastgewerbe => simp [freizeitwohnsitz, hs]
  | kurheim => simp [freizeitwohnsitz, hs]
  | privatzimmer => simp [freizeitwohnsitz, hs]
  | campingBewilligt => simp [freizeitwohnsitz, hs]

/-- Beide Seiten der zwei Monate (Beispiel: ab 1. Juni). -/
example : ausgeschlossen (.wohnwagenSonst ⟨2026, 6, 1⟩ ⟨2026, 7, 31⟩) = true
    ∧ ausgeschlossen (.wohnwagenSonst ⟨2026, 6, 1⟩ ⟨2026, 8, 1⟩) = false := by decide

example : freizeitwohnsitz ⟨2026, 6, 1⟩ .gebaeude .ja = some .ja
    ∧ freizeitwohnsitz ⟨2026, 6, 1⟩ .campingBewilligt .ja = some .nein
    ∧ freizeitwohnsitz ⟨2026, 6, 1⟩ .privatzimmer .ja = some .nein
    ∧ freizeitwohnsitz ⟨2026, 9, 1⟩ (.wohnwagenSonst ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩) .ja = some .offen
    ∧ freizeitwohnsitz ⟨2026, 9, 1⟩ (.wohnwagenSonst ⟨2026, 8, 1⟩ ⟨2026, 6, 1⟩) .ja = none
    ∧ freizeitwohnsitz ⟨2021, 6, 30⟩ .gebaeude .ja = none := by decide

end AustrianLawLean.OoeGVG.Ausnahmen
