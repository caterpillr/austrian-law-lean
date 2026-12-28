import AustrianLawLean.Grundlagen.Wertung

/-!
# Zusatzlichter am Auto: Nebelscheinwerfer, Warnleuchten, bunte Lichter (§ 20 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 20 (`NOR40238345`). Blaulicht behandelt `KFG.Blaulicht`, die vorgeschriebenen Leuchten `KFG.Leuchten`. Wann welches Licht einzuschalten ist, steht in `KFG.Beleuchtung`.

* **Ohne Bewilligung erlaubt:** Innenbeleuchtung, Taxischild, Nebel-, Such-, Rückfahr- und Arbeitsscheinwerfer, gelbrote Warnleuchten und an größeren Fahrzeugen auffällige Markierungen.
* **Bewilligung:** Von den hier gerechneten Lichtern braucht alles andere, etwa Unterbodenlicht oder beleuchtete Werbung, eine Bewilligung des Landeshauptmanns. Die gibt es nur bei dringendem beruflichem oder wirtschaftlichem Bedarf.
* **Farben:** nach vorne nie rot, nach hinten nie weiß oder gelb. Es gibt Ausnahmen, etwa Rückfahrscheinwerfer und Taxischild.
* **Blinken** dürfen nur Blinker und Warnleuchten.
* **Nebelscheinwerfer:** am mehrspurigen Fahrzeug nur zwei und nicht höher als das Abblendlicht.
* **Rote Streifen** über die ganze Seite oder das ganze Heck, die höher als 10 cm sind, darf nur die Polizei haben.
* **Seit wann:** Die Fassung gilt seit 1. November 2021. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §20` 70 Treffer, OGH 3, VfGH 1, alle gelesen. Die meisten betreffen das Blaulicht.

* **VwGH 2013/02/0049, 21. 6. 2013** (`ECLI:AT:VWGH:2013:2013020049.X01`): Warnleuchten mit gelbrotem Licht dürfen ohne Bewilligung angebracht sein.

## Zweifel

* **Dringender Bedarf** und Ablenkung anderer beurteilt die Behörde. Eingaben des Modells.
* **Nebelscheinwerfer an einspurigen Fahrzeugen:** Der Satz über zwei Stück gilt nur für mehrspurige, und nicht für Klasse L. Für die anderen sagt er nichts.

## Nicht modelliert

* @nicht-modelliert 10011384/p20/abs1/z7/satz2: Ladewarnleuchten gehören möglichst an den Rand.
* @nicht-modelliert 10011384/p20/abs2/satz2: Nebelscheinwerfer sind symmetrisch anzubringen.
* @nicht-modelliert 10011384/p20/abs3/satz2: Parkleuchten müssen auf 50 m erkennbar sein.
* @nicht-modelliert 10011384/p20/abs7/satz1: Zusatzlichter dürfen nicht blenden und andere Leuchten nicht stören.
* @nicht-modelliert 10011384/p20/abs7/satz4: Was eine Leuchte mit Drehlicht ist.
* @nicht-modelliert 10011384/p20/abs7/satz6: Gutachten bei Bedenken der Behörde.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 20 KFG: Zusatzlichter ohne und mit Bewilligung, Farben nach vorne und hinten, Blinklicht, Nebelscheinwerfer, Parkleuchten, rote Streifen | `zusatzlicht_erlaubt`, `zusatzlicht_bewilligung`, `zusatzlicht_farben`, `rote_streifen`

namespace AustrianLawLean.KFG.Zusatzlichter

open Grundlagen.Wertung (Wertung)

/-- Zusätzliche Lichter. -/
inductive Licht where
  /-- Z 1: Innenraum, Kontrollgeräte, Taxischild, Fahrpreisanzeiger. -/
  | innenraumTaxischild
  /-- Z 2: Linien- und Zielschild, Licht an geöffneter Tür. -/
  | zielschildTuerlicht
  /-- Z 2 und Abs 3: Parkleuchte. Länge und Breite in cm. -/
  | parkleuchte (pkw : Bool) (laenge breite : Nat)
  /-- Z 3: Nebel-, Such-, Rückfahr- oder Arbeitsscheinwerfer, Nebelschluss- oder Seitenleuchte. -/
  | nebelSuchArbeitslicht
  /-- Z 6: Warnleuchte mit gelbrotem Licht. -/
  | gelbroteWarnleuchte
  /-- Z 7: Ladewarnleuchten an Anbaugerät oder Hubladebühne. -/
  | ladewarnleuchte
  /-- Z 9: beleuchtete Warnleiteinrichtung. `berechtigt`: Polizei, Straßenaufsicht, Straßendienst, Feuerwehr, Pannen- oder Abschleppdienst. -/
  | warnleiteinrichtung (berechtigt : Bool)
  /-- Z 5: Scheinwerfer, der die Flaggen am Streu- oder Schneeräumfahrzeug beleuchtet, je einer quer zur Fahrt. `strassendienst`: Das Fahrzeug dient nur dem Straßendienst und ist dafür gebaut oder ausgerüstet. -/
  | flaggenscheinwerfer (strassendienst : Bool)
  /-- Z 8: auffällige Markierung nach den UN-Regelungen. `grossesFahrzeug`: Bus, Lkw, Lieferwagen oder Anhänger über 750 kg (Klassen M2, M3, N, O2 bis O4). -/
  | auffaelligeMarkierung (grossesFahrzeug : Bool)
  /-- Z 10: altes Licht am historischen Fahrzeug, um das Aussehen zu erhalten. Auf Straßen mit öffentlichem Verkehr darf es nicht wie eine Beleuchtung nach § 99 verwendet werden. -/
  | historisch (historischesFahrzeug : Bool)
  /-- Z 2: Leuchte, deren Anbringen nach § 33 nicht anzuzeigen ist. -/
  | anzeigefrei
  /-- Andere, etwa Unterbodenlicht oder beleuchtete Werbung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 20 Abs 1 und Abs 3 Satz 1: Darf das Licht ohne Bewilligung angebracht sein? Parkleuchten nur am Pkw oder an Fahrzeugen bis 6 m Länge und 2 m Breite. Blaulicht steht in `KFG.Blaulicht`.
    * @key 10011384/p20/abs1/satz1
    * @key 10011384/p20/abs1/z1
    * @key 10011384/p20/abs1/z2
    * @key 10011384/p20/abs1/z3
    * @key 10011384/p20/abs1/z5/satz1
    * @key 10011384/p20/abs1/z5/satz2
    * @key 10011384/p20/abs1/z6
    * @key 10011384/p20/abs1/z7/satz1
    * @key 10011384/p20/abs1/z8
    * @key 10011384/p20/abs1/z9
    * @key 10011384/p20/abs1/z10
    * @key 10011384/p20/abs3/satz1 -/
def ohneBewilligung : Licht → Bool
  | .parkleuchte pkw l b => pkw || (decide (l ≤ 600) && decide (b ≤ 200))
  | .warnleiteinrichtung b | .flaggenscheinwerfer b | .auffaelligeMarkierung b => b
  | .historisch h => h
  | .andere => false
  | _ => true

/-- § 20 Abs 4: Ist ein anderes Licht zu bewilligen? Dringender beruflicher oder wirtschaftlicher Bedarf, keine Gefahr für die Sicherheit, keine Ablenkung oder Täuschung anderer.
    * @key 10011384/p20/abs4/satz1
    * @key 10011384/p20/abs4/satz2 -/
def bewilligen (dringenderBedarf beeintraechtigtSicherheit lenktAb : Wertung) : Wertung := Wertung.und dringenderBedarf (Wertung.und (Wertung.nicht beeintraechtigtSicherheit) (Wertung.nicht lenktAb))

/-! ### Farben und Blinken (Abs 7) -/

/-- Lichtfarbe. -/
inductive Farbe where
  | rot
  | gelbrot
  | gelb
  | weiss
  deriving DecidableEq, Repr

/-- Was die Ausnahme von der Farbregel begründet. -/
inductive Farbausnahme where
  | keine
  /-- Fluoreszierende Farbe an Feuerwehr- oder Rettungsfahrzeugen (nach vorne). -/
  | fluoreszierendFeuerwehrRettung
  /-- Rückfahrscheinwerfer, Kennzeichentafel, Warntafel, Taxischild, retroreflektierende Markierung oder Tafel für Leichtkraftfahrzeuge (nach hinten). -/
  | hintenZugelassen
  /-- Fahrzeug des Straßendienstes, Überbreite oder Überlänge, hinausragende Ladung: Kennzeichnung mit fluoreszierender Farbe oder rückstrahlendem Material. -/
  | kenntlichmachung
  deriving DecidableEq, Repr

/-- § 20 Abs 7 Satz 2: Darf diese Farbe in diese Richtung leuchten oder rückstrahlen? Nach vorne nie rot, nach hinten nie weiß oder gelb. Ob das Licht eine Bewilligung braucht, sagt die Funktion nicht, siehe `ohneBewilligung`.
    * @key 10011384/p20/abs7/satz2 -/
def farbeErlaubt (nachVorne : Bool) (f : Farbe) (a : Farbausnahme) : Bool :=
  a == .kenntlichmachung || (if nachVorne then f != .rot || a == .fluoreszierendFeuerwehrRettung else !(f == .weiss || f == .gelb) || a == .hintenZugelassen)

/-- § 20 Abs 3 Satz 3: Darf die Parkleuchte diese Farbe haben? Vorne gelbrot, gelb oder weiß, hinten gelbrot oder rot.
    * @key 10011384/p20/abs3/satz3 -/
def parkleuchteFarbe (nachVorne : Bool) (f : Farbe) : Bool := if nachVorne then f != .rot else f == .gelbrot || f == .rot

/-- Bewegtes Licht. -/
inductive Bewegung where
  | blinklicht
  | drehlicht
  deriving DecidableEq, Repr

/-- § 20 Abs 7 Satz 3: Darf das Licht blinken oder sich drehen? Blinken nur als Blinker oder Warnleuchte, Drehlicht nur als Warnleuchte.
    * @key 10011384/p20/abs7/satz3 -/
def bewegtErlaubt (b : Bewegung) (blinker warnleuchte : Bool) : Bool := warnleuchte || (b == .blinklicht && blinker)

/-! ### Nebelscheinwerfer und Streifen -/

/-- Fahrzeug, soweit es für die Zahl der Nebelscheinwerfer zählt. -/
inductive Spur where
  | mehrspurig
  /-- Motorrad oder Moped. Auch dafür gilt nach § 15 EU-Recht. -/
  | einspurig
  /-- Mehrspuriges Fahrzeug der Klasse L, etwa ein Quad. Für diese Fahrzeuge verweist § 15 auf EU-Recht. -/
  | mehrspurigKlasseL
  deriving DecidableEq, Repr

/-- § 20 Abs 2: Sind die Nebelscheinwerfer richtig? Am mehrspurigen Fahrzeug höchstens zwei. Für Motorräder, Mopeds und andere Fahrzeuge der Klasse L gilt diese Zahl nicht; bei mehr als zwei bleibt es dort `offen`. Ihre Lichtfläche liegt nicht höher als der höchste Punkt der Lichtfläche für das Abblendlicht (Höhen in mm).
    * @key 10011384/p20/abs2/satz1
    * @key 10011384/p20/abs2/satz3 -/
def nebelscheinwerferRichtig (s : Spur) (anzahl hoehe hoeheAbblendlicht : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (hoehe ≤ hoeheAbblendlicht)))
    (if anzahl ≤ 2 then .ja else match s with | .mehrspurig => .nein | .einspurig | .mehrspurigKlasseL => .offen)

/-- § 20 Abs 8: Sind rote fluoreszierende oder rückstrahlende Streifen erlaubt? Über die ganze Seite oder das ganze Heck höchstens 100 mm hoch, und das Auto darf nicht mit einem Polizeiauto verwechselt werden können. Die Polizei selbst ist ausgenommen.
    * @key 10011384/p20/abs8/satz1
    * @key 10011384/p20/abs8/satz2 -/
def roterStreifenErlaubt (polizei ganzeSeiteOderHeck : Bool) (hoeheMm : Nat) (verwechselbar : Wertung) : Wertung :=
  if polizei then .ja else if ganzeSeiteOderHeck && 100 < hoeheMm then .nein else Wertung.nicht verwechselbar

/-! ### Sätze -/

/-- **Ohne Bewilligung:** Nebelscheinwerfer, Taxischild und gelbrote Warnleuchten ja, Unterbodenlicht nein. Parkleuchten nur am Pkw oder an kleinen Fahrzeugen, auffällige Markierungen nur an größeren. -/
theorem zusatzlicht_erlaubt :
    [Licht.innenraumTaxischild, .zielschildTuerlicht, .nebelSuchArbeitslicht, .gelbroteWarnleuchte, .ladewarnleuchte, .anzeigefrei].all ohneBewilligung = true ∧ ohneBewilligung .andere = false ∧
    ohneBewilligung (.parkleuchte true 650 210) = true ∧ ohneBewilligung (.parkleuchte false 600 200) = true ∧ ohneBewilligung (.parkleuchte false 601 200) = false ∧ ohneBewilligung (.parkleuchte false 600 201) = false ∧
    ohneBewilligung (.warnleiteinrichtung true) = true ∧ ohneBewilligung (.warnleiteinrichtung false) = false ∧ ohneBewilligung (.flaggenscheinwerfer true) = true ∧ ohneBewilligung (.flaggenscheinwerfer false) = false ∧ ohneBewilligung (.auffaelligeMarkierung true) = true ∧ ohneBewilligung (.auffaelligeMarkierung false) = false ∧ ohneBewilligung (.historisch true) = true ∧ ohneBewilligung (.historisch false) = false := by decide

/-- **Mit Bewilligung:** nur bei dringendem Bedarf, ohne Gefahr und ohne Ablenkung. Dass es gut aussieht, genügt nicht. -/
theorem zusatzlicht_bewilligung :
    bewilligen .ja .nein .nein = .ja ∧ bewilligen .nein .nein .nein = .nein ∧ bewilligen .ja .ja .nein = .nein ∧ bewilligen .ja .nein .ja = .nein ∧ bewilligen .offen .nein .nein = .offen := by decide

/-- **Farben:** nach vorne nie rot, nach hinten nie weiß oder gelb, außer in den Ausnahmen. Drehlicht nur als Warnleuchte. -/
theorem zusatzlicht_farben :
    farbeErlaubt true .rot .keine = false ∧ farbeErlaubt true .rot .fluoreszierendFeuerwehrRettung = true ∧ farbeErlaubt true .rot .hintenZugelassen = false ∧ farbeErlaubt true .weiss .keine = true ∧ farbeErlaubt false .weiss .keine = false ∧ farbeErlaubt false .gelb .keine = false ∧ farbeErlaubt false .rot .keine = true ∧ farbeErlaubt false .gelbrot .keine = true ∧
    farbeErlaubt false .weiss .hintenZugelassen = true ∧ farbeErlaubt false .weiss .fluoreszierendFeuerwehrRettung = false ∧ farbeErlaubt true .rot .kenntlichmachung = true ∧
    parkleuchteFarbe true .rot = false ∧ parkleuchteFarbe true .gelb = true ∧ parkleuchteFarbe false .rot = true ∧ parkleuchteFarbe false .gelbrot = true ∧ parkleuchteFarbe false .weiss = false ∧ parkleuchteFarbe false .gelb = false ∧
    bewegtErlaubt .blinklicht true false = true ∧ bewegtErlaubt .drehlicht true false = false ∧ bewegtErlaubt .drehlicht false true = true ∧ bewegtErlaubt .blinklicht false false = false := by decide

/-- **Nebelscheinwerfer:** am Auto höchstens zwei und nicht höher als das Abblendlicht. -/
theorem nebelscheinwerfer_anzahl :
    nebelscheinwerferRichtig .mehrspurig 2 700 700 = .ja ∧ nebelscheinwerferRichtig .mehrspurig 3 700 700 = .nein ∧ nebelscheinwerferRichtig .mehrspurig 2 701 700 = .nein ∧ nebelscheinwerferRichtig .einspurig 3 700 700 = .offen ∧ nebelscheinwerferRichtig .mehrspurigKlasseL 3 700 700 = .offen ∧ nebelscheinwerferRichtig .mehrspurigKlasseL 2 700 700 = .ja ∧ nebelscheinwerferRichtig .mehrspurigKlasseL 3 701 700 = .nein := by decide

/-- **Rote Streifen:** über das ganze Heck höchstens 10 cm hoch, und das Auto darf nicht wie ein Polizeiauto aussehen. -/
theorem rote_streifen :
    roterStreifenErlaubt false true 100 .nein = .ja ∧ roterStreifenErlaubt false true 101 .nein = .nein ∧ roterStreifenErlaubt false false 101 .nein = .ja ∧ roterStreifenErlaubt false true 50 .ja = .nein ∧ roterStreifenErlaubt false true 50 .offen = .offen ∧ roterStreifenErlaubt true true 300 .ja = .ja := by decide

end AustrianLawLean.KFG.Zusatzlichter
