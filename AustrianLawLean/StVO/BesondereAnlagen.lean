import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Nebenfahrbahn, Gehsteig, Radfahranlage und Tunnel (§§ 8, 8a, 8b StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 8 (`NOR40245667`) in Kraft ab
1. Oktober 2022, § 8a (`NOR40245668`) in Kraft ab 1. Oktober 2022, § 8b (`NOR40147676`) in Kraft ab 31. März 2013.

* **Der Gehsteig ist für Fahrzeuge gesperrt,** auch für Fahrräder. Über ihn hinweg in eine Einfahrt darf man nur an der dafür vorgesehenen Stelle und ohne jemanden zu gefährden oder zu behindern.
* **Radwege und Radfahrstreifen** sind Fahrrädern vorbehalten. Auf einen Mehrzweckstreifen dürfen andere Fahrzeuge ausweichen, wenn ihr Fahrstreifen zu schmal ist oder Pfeile es anordnen.
* **Richtung:** Radwege ohne Richtungspfeile darf man in beide Richtungen befahren, Radfahrstreifen nur in der Richtung des Fahrstreifens daneben.
* **Nahe bei Fußgängern** gelten für Kraftfahrzeuge, die auf einem Geh- und Radweg fahren dürfen, 10 km/h.
* **Nebenfahrbahn:** Durchfahren dürfen nur Radfahrer, und nur ohne eigene Radanlage; Autos nur zum Zu- und Abfahren. Verkehrszeichen können anderes bestimmen.
* **Im Tunnel,** der mit dem Zeichen „Tunnel“ gekennzeichnet ist, darf man weder umkehren noch rückwärtsfahren. Bei einer Panne muss man, soweit möglich, in die Pannenbucht.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §8“, „StVO §8a“ und „StVO §8b“; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze.

* **VwGH Ra 2025/02/0053** (`ECLI:AT:VWGH:2026:RA2025020053.L02`): Was ein Gehsteig ist, »richtet sich ausschließlich nach den äußeren Merkmalen, die für jedermann deutlich erkennbar sind«. Eine Mindestbreite gibt es nicht (`ECLI:AT:VWGH:2026:RA2025020053.L05`), und ob dort jemand geht, ist egal (`ECLI:AT:VWGH:2026:RA2025020053.L10`). Auch Pflastersteine auf gleicher Höhe mit der Fahrbahn genügen (`ECLI:AT:VWGH:2026:RA2025020053.L03`).
* **VwGH Ra 2023/02/0182** (`ECLI:AT:VWGH:2024:RA2023020182.L05`): Der Geh- und Radweg ist Teil der Fahrbahn, der Gehsteig »überhaupt nicht für den Fahrzeugverkehr bestimmt«. Deshalb müssen Fußgänger dort nicht mit Fahrzeugen rechnen.
* **OGH RS0131243** (`ECLI:AT:OGH0002:2017:RS0131243`): »§ 8a StVO trifft keine Regelung darüber, ob Radfahrstreifen in Einbahnstraßen in beiden Richtungen oder nur gegen die Einbahnrichtung befahren werden dürfen.« Gegen die Einbahn braucht es nach einem späteren Vermerk zu diesem Rechtssatz die Zusatztafel, die Radfahrer ausnimmt.
* **OGH RS0113966** (Dokumentnummer `JJR_20000629_OGH0002_0020OB00172_00H0000_001`): Nur ohne (gültige und erkennbare) Richtungspfeile »darf ein Radweg in beiden Fahrtrichtungen befahren werden«.
* **OGH RS0073527** (Dokumentnummer `JJR_19910723_OGH0002_0140OS00067_9100000_001`): Wer an der vorgesehenen Stelle einen Radfahrstreifen quert und dort wegen des Querverkehrs warten muss, hält nicht verboten.
* **OGH RS0073522** (`ECLI:AT:OGH0002:1994:RS0073522`): Wer aus einer Einfahrt kommt, darf darauf vertrauen, dass »der für ihn uneinsehbare Gehsteigbereich« nicht verbotenerweise von einem Radfahrer befahren wird, den er noch nicht sehen kann.
* **OGH RS0073129** (`ECLI:AT:OGH0002:1980:RS0073129`): Der selbständige Gleiskörper gehört zur Straße, aber nicht zur Fahrbahn.

## Befunde

* **Radfahren am leeren Gehsteig ist verboten** (`gehsteig_befahren_beispiele`): Entlangfahren darf man auch dann nicht, wenn niemand dort geht. Erlaubt ist nur das Überqueren an der vorgesehenen Stelle.
* **Kehrmaschine** (`arbeitsfahrt_grenze`): Bis 1 500 kg Gesamtgewicht darf sie auf Gehsteig und Radweg, darüber nicht.
* **Lücke in der Einbahnstraße** (`radstreifen_nur_in_fahrtrichtung`): Die Regel über die Fahrtrichtung auf Radfahrstreifen nimmt Einbahnen aus, sagt aber nicht, was dort gilt.
* **E-Moped auf dem Radweg** (`radanlage_andere_fahrzeuge`): Die Behörde kann es nur außerhalb des Ortsgebiets erlauben.

## Auslegung

* **Einbahnstraße:** Dort wendet das Modell die allgemeine Regel an: Gegen die Einbahn nur, wenn Radfahrer ausgenommen sind oder in einer Wohnstraße.
* **Mehrzweckstreifen** ist nach der Begriffsbestimmung ein Radfahrstreifen; das Modell wendet die Regel über die Fahrtrichtung auch auf ihn an.
* **Pannenbucht:** Die Pflicht steht in der Bestimmung über Tunnel. Das Modell bezieht sie nur auf Tunnel.
* **Schutzinsel:** Unter den Flächen, die man an vorgesehener Stelle überqueren darf, nennt das Gesetz sie nicht. Das Modell gibt dafür keine Ausnahme.

## Zeitlicher Bereich

* Die §§ 8 und 8a gelten in dieser Fassung seit 1. Oktober 2022, § 8b seit 31. März 2013. Ältere Fassungen rechnet das Modell nicht; künftige enthält das RIS nicht.

## Nicht modelliert

* Ausnahmen aus anderen Bestimmungen, etwa Bewilligungen (§ 45), Straßendienst (§ 27) und öffentlicher Dienst (`StVO.Einsatzfahrzeug`).
* Die Pflicht, Radwege und Gehsteige zu benützen (§§ 68 und 76).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 8a, 8b StVO | `gehsteig_befahren_beispiele`, `arbeitsfahrt_grenze`, `radstreifen_nur_in_fahrtrichtung`, `tunnel_beispiele`

namespace AustrianLawLean.StVO.BesondereAnlagen

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Was Straßenverkehrszeichen oder Bodenmarkierungen für den Fall anordnen, wenn das Gesetz ihnen den Vorrang lässt. -/
inductive Zeichen where
  /-- Es gibt kein Zeichen, das etwas anderes sagt. -/
  | keines
  /-- Das Zeichen erlaubt, was sonst verboten ist. -/
  | erlaubt
  /-- Das Zeichen verbietet, was sonst erlaubt ist. -/
  | verbietet
  deriving DecidableEq, Repr

/-- Ein Zeichen geht der Regel vor; ohne Zeichen gilt die Regel. -/
def Zeichen.sonst (z : Zeichen) (regel : Bool) : Bool :=
  match z with
  | .keines => regel
  | .erlaubt => true
  | .verbietet => false

/-! ## Nebenfahrbahn (§ 8 Abs 1) -/

/-- Wie jemand die Straße benützt. -/
inductive Benuetzung where
  /-- Ziehen oder Schieben von Handwagen, Handkarren oder Handschlitten, Schieben eines einspurigen Fahrzeugs. -/
  | ziehenOderSchieben
  /-- Fahren mit dem Fahrrad. -/
  | radfahren
  /-- Fahren mit einem anderen Fahrzeug. -/
  | anderesFahrzeug
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Satz 1: Wer einen Handwagen zieht oder schiebt oder ein einspuriges Fahrzeug schiebt, **muss** die Nebenfahrbahn benützen.
    `false` heißt nur, dass Satz 1 niemanden dorthin verweist.
    * @key p8/abs1/satz1 -/
def nebenfahrbahnPflicht (nebenfahrbahnVorhanden : Bool) (b : Benuetzung) : Bool := nebenfahrbahnVorhanden && b == .ziehenOderSchieben

/-- § 8 Abs 1 Satz 1 bis 3: Darf die Nebenfahrbahn benützt werden? Schieben und Ziehen immer; Radfahrer auch zum Durchfahren, wenn kein
    Radfahrstreifen, Radweg oder Geh- und Radweg vorhanden ist (`radanlage`); sonst nur zum Zu- oder Abfahren, sofern Zeichen oder
    Bodenmarkierungen nichts anderes ergeben.
    * @key p8/abs1/satz2
    * @key p8/abs1/satz3 -/
def nebenfahrbahnErlaubt (b : Benuetzung) (radanlage zuOderAbfahren : Bool) (z : Zeichen) : Bool :=
  match b with
  | .ziehenOderSchieben => true
  | .radfahren => !radanlage || z.sonst zuOderAbfahren
  | .anderesFahrzeug => z.sonst zuOderAbfahren

/-- § 8 Abs 1 Satz 4: Auf der Nebenfahrbahn darf nur in der Richtung des nächstgelegenen Fahrstreifens der Hauptfahrbahn gefahren werden, wenn
    Straßenverkehrszeichen nichts anderes ergeben.
    * @key p8/abs1/satz4 -/
def nebenfahrbahnRichtungErlaubt (wieHauptfahrbahn : Bool) (z : Zeichen) : Bool := z.sonst wieHauptfahrbahn

/-- Befund: Durchfahren darf auf der Nebenfahrbahn nur der Radfahrer, und nur ohne Radfahrstreifen, Radweg oder Geh- und Radweg; das Auto nur zum Zu- oder
    Abfahren oder wenn ein Zeichen es erlaubt. Ein Zeichen kann auch das Zufahren verbieten. -/
theorem nebenfahrbahn_beispiele :
    nebenfahrbahnErlaubt .radfahren false false .keines = true ∧ nebenfahrbahnErlaubt .radfahren true false .keines = false ∧
    nebenfahrbahnErlaubt .radfahren true true .keines = true ∧ nebenfahrbahnErlaubt .anderesFahrzeug false false .keines = false ∧
    nebenfahrbahnErlaubt .anderesFahrzeug false true .keines = true ∧ nebenfahrbahnErlaubt .anderesFahrzeug false false .erlaubt = true ∧
    nebenfahrbahnErlaubt .anderesFahrzeug false true .verbietet = false ∧ nebenfahrbahnErlaubt .ziehenOderSchieben true false .verbietet = true ∧
    nebenfahrbahnPflicht true .ziehenOderSchieben = true ∧ nebenfahrbahnPflicht true .radfahren = false ∧
    nebenfahrbahnPflicht false .ziehenOderSchieben = false ∧
    nebenfahrbahnRichtungErlaubt true .keines = true ∧ nebenfahrbahnRichtungErlaubt false .keines = false ∧
    nebenfahrbahnRichtungErlaubt false .erlaubt = true := by
  decide

/-! ## Schutzinsel, Parkplatz und Platz (§ 8 Abs 2 und 3) -/

/-- Wo eine Schutzinsel oder ein Parkplatz liegt. -/
inductive InselLage where
  /-- In der Mitte einer Straße. -/
  | strassenmitte
  /-- In einer Einbahnstraße oder in einer Fahrbahnhälfte. -/
  | einbahnOderFahrbahnhaelfte
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Darf an der Schutzinsel oder am Parkplatz auf dieser Seite vorbeigefahren werden? In der Straßenmitte nur rechts; in einer
    Einbahnstraße oder Fahrbahnhälfte auf beiden Seiten, wenn Zeichen oder Bodenmarkierungen nichts anderes ergeben. Den Vorbehalt für Zeichen macht
    das Gesetz nur im zweiten Fall.
    * @key p8/abs2/satz1
    * @key p8/abs2/satz2 -/
def inselVorbeifahrtErlaubt (l : InselLage) (rechts : Bool) (z : Zeichen) : Bool :=
  match l with
  | .strassenmitte => rechts
  | .einbahnOderFahrbahnhaelfte => z.sonst true

/-- § 8 Abs 3: Liegt im Zuge einer Straße ein Platz, darf in der gedachten Verlängerung der Straße weitergefahren werden, wenn Zeichen oder
    Bodenmarkierungen nichts anderes ergeben.
    * @key p8/abs3 -/
def platzGeradeausErlaubt (z : Zeichen) : Bool := z.sonst true

/-- Befund: Links an der Insel vorbei geht nur in der Einbahnstraße oder innerhalb der Fahrbahnhälfte, und nur ohne gegenteiliges Zeichen. -/
theorem insel_beispiele :
    inselVorbeifahrtErlaubt .strassenmitte true .keines = true ∧ inselVorbeifahrtErlaubt .strassenmitte false .keines = false ∧
    inselVorbeifahrtErlaubt .einbahnOderFahrbahnhaelfte false .keines = true ∧
    inselVorbeifahrtErlaubt .einbahnOderFahrbahnhaelfte false .verbietet = false ∧
    platzGeradeausErlaubt .keines = true ∧ platzGeradeausErlaubt .verbietet = false := by
  decide

/-! ## Gehsteig, Gehweg, Schutzinsel, Radfahranlage (§ 8 Abs 4) -/

/-- Straßenteile, die nicht für jedes Fahrzeug da sind (§ 2 Abs 1 Z 7 bis 13). -/
inductive Anlage where
  | gehsteig
  | gehweg
  | schutzinsel
  | radfahrstreifen
  | mehrzweckstreifen
  | radweg
  | gehUndRadweg
  | radfahrerueberfahrt
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 11b: Radfahranlage ist ein Radfahrstreifen, Mehrzweckstreifen, Radweg, Geh- und Radweg oder eine Radfahrerüberfahrt.
    * @key p2/abs1/z11b -/
def Anlage.radfahranlage : Anlage → Bool
  | .gehsteig | .gehweg | .schutzinsel => false
  | _ => true

/-- § 8 Abs 4 Satz 1: Das Verbot ohne Ausnahmen. Gehsteige, Gehwege und Schutzinseln sind für alle Fahrzeuge gesperrt, auch für Fahrräder;
    Radfahranlagen für alle Fahrzeuge, die keine Fahrräder sind.
    * @key p8/abs4/satz1 -/
def grundverbot (a : Anlage) (fahrrad : Bool) : Bool := !a.radfahranlage || !fahrrad

/-- Umstände, unter denen das Verbot des § 8 Abs 4 nicht gilt. -/
structure Ausnahmen where
  /-- Z 1: Die Anlage wird überquert (nicht der Länge nach befahren). -/
  ueberqueren : Bool
  /-- Z 1: an einer dafür vorgesehenen Stelle. -/
  vorgeseheneStelle : Bool
  /-- Z 1 und 2: Fußgänger oder Radfahrer werden gefährdet, gehindert oder behindert. -/
  gefaehrdetOderBehindert : Wertung
  /-- Z 2: Der links angrenzende Fahrstreifen ist für das Fahrzeug nicht breit genug. -/
  fahrstreifenZuSchmal : Wertung
  /-- Z 2: Richtungspfeile ordnen das Befahren zum Einordnen an. -/
  richtungspfeile : Bool
  /-- Z 3: Arbeitsfahrt mit einem Fahrzeug oder einer Arbeitsmaschine für Schneeräumung, Streuung, Reinigung oder Pflege. -/
  arbeitsfahrt : Bool
  /-- Z 3: Gesamtgewicht (§ 2 Abs 1 Z 20) in Kilogramm. -/
  gesamtgewichtKg : Nat
  deriving DecidableEq, Repr

/-- § 8 Abs 4 Z 1: Überqueren an der dafür vorgesehenen Stelle, ohne Fußgänger oder Radfahrer zu gefährden oder zu hindern. Die Schutzinsel nennt
    Z 1 nicht.
    * @key p8/abs4/z1 -/
def Ausnahmen.z1 (u : Ausnahmen) (a : Anlage) : Wertung :=
  if a == .schutzinsel || !u.ueberqueren || !u.vorgeseheneStelle then nein else nicht u.gefaehrdetOderBehindert

/-- § 8 Abs 4 Z 2: Befahren eines Mehrzweckstreifens, wenn der Fahrstreifen links daneben zu schmal ist oder Richtungspfeile es anordnen, ohne
    Radfahrer zu gefährden oder zu behindern (ebenso die Begriffsbestimmung in § 2 Abs 1 Z 7a).
    * @key p8/abs4/z2
    * @key p2/abs1/z7a -/
def Ausnahmen.z2 (u : Ausnahmen) (a : Anlage) : Wertung :=
  if a != .mehrzweckstreifen then nein
  else und (oder u.fahrstreifenZuSchmal (ofBool u.richtungspfeile)) (nicht u.gefaehrdetOderBehindert)

/-- § 8 Abs 4 Z 3: Arbeitsfahrt für Schneeräumung, Streuung, Reinigung oder Pflege mit höchstens 1 500 kg Gesamtgewicht.
    * @key p8/abs4/z3 -/
def Ausnahmen.z3 (u : Ausnahmen) : Bool := u.arbeitsfahrt && u.gesamtgewichtKg ≤ 1500

/-- § 8 Abs 4: Ist die Benützung der Anlage mit dem Fahrzeug **nach dieser Bestimmung** verboten? Ausnahmen aus anderen Bestimmungen (Bewilligung nach
    § 8a Abs 3, §§ 26, 26a, 27, Halten und Parken nach §§ 23 und 24) sind nicht berücksichtigt. Nur für Fahrzeuge; Rollstühle, Kinderwagen und
    dergleichen sind keine (§ 2 Abs 1 Z 19).
    * @key p8/abs4/satz2 -/
def benuetzungVerboten (a : Anlage) (fahrrad : Bool) (u : Ausnahmen) : Wertung :=
  und (ofBool (grundverbot a fahrrad)) (nicht (oder (u.z1 a) (oder (u.z2 a) (ofBool u.z3))))

/-- Ohne besondere Umstände: der Länge nach fahren, niemand wird behindert, 1 800 kg. -/
def laengsfahrt : Ausnahmen :=
  { ueberqueren := false, vorgeseheneStelle := false, gefaehrdetOderBehindert := nein, fahrstreifenZuSchmal := nein, richtungspfeile := false, arbeitsfahrt := false,
    gesamtgewichtKg := 1800 }

/-- Befund: Auf dem Gehsteig ist auch das Radfahren verboten, auch wenn niemand behindert wird. Auf dem Radweg und dem Geh- und Radweg darf nur das
    Fahrrad fahren. Über den Gehsteig in die Einfahrt darf man an der vorgesehenen Stelle, wenn niemand behindert wird, über die Schutzinsel nie. -/
theorem gehsteig_befahren_beispiele :
    benuetzungVerboten .gehsteig true laengsfahrt = ja ∧ benuetzungVerboten .gehweg false laengsfahrt = ja ∧
    benuetzungVerboten .radweg true laengsfahrt = nein ∧ benuetzungVerboten .radweg false laengsfahrt = ja ∧
    benuetzungVerboten .gehUndRadweg true laengsfahrt = nein ∧ benuetzungVerboten .radfahrstreifen false laengsfahrt = ja ∧
    benuetzungVerboten .radfahrerueberfahrt false laengsfahrt = ja ∧
    benuetzungVerboten .gehsteig false { laengsfahrt with ueberqueren := true, vorgeseheneStelle := true } = nein ∧
    benuetzungVerboten .gehsteig false { laengsfahrt with ueberqueren := true } = ja ∧
    benuetzungVerboten .gehsteig false { laengsfahrt with vorgeseheneStelle := true } = ja ∧
    benuetzungVerboten .gehsteig false { laengsfahrt with ueberqueren := true, vorgeseheneStelle := true, gefaehrdetOderBehindert := ja } = ja ∧
    benuetzungVerboten .gehsteig false { laengsfahrt with ueberqueren := true, vorgeseheneStelle := true, gefaehrdetOderBehindert := offen } = offen ∧
    benuetzungVerboten .schutzinsel false { laengsfahrt with ueberqueren := true, vorgeseheneStelle := true } = ja := by
  decide

/-- Befund: Den Mehrzweckstreifen dürfen andere Fahrzeuge befahren, wenn der Fahrstreifen daneben zu schmal ist oder Pfeile es anordnen, und nur ohne
    Behinderung der Radfahrer. Beim gewöhnlichen Radfahrstreifen hilft das nicht. -/
theorem mehrzweckstreifen_beispiele :
    benuetzungVerboten .mehrzweckstreifen false laengsfahrt = ja ∧
    benuetzungVerboten .mehrzweckstreifen false { laengsfahrt with fahrstreifenZuSchmal := ja } = nein ∧
    benuetzungVerboten .mehrzweckstreifen false { laengsfahrt with richtungspfeile := true } = nein ∧
    benuetzungVerboten .mehrzweckstreifen false { laengsfahrt with fahrstreifenZuSchmal := ja, gefaehrdetOderBehindert := ja } = ja ∧
    benuetzungVerboten .radfahrstreifen false { laengsfahrt with fahrstreifenZuSchmal := ja } = ja := by
  decide

/-- Befund (Grenze beidseitig): Die Kehrmaschine darf mit 1 500 kg auf den Gehsteig, mit 1 501 kg nicht. -/
theorem arbeitsfahrt_grenze :
    benuetzungVerboten .gehsteig false { laengsfahrt with arbeitsfahrt := true, gesamtgewichtKg := 1500 } = nein ∧
    benuetzungVerboten .gehsteig false { laengsfahrt with arbeitsfahrt := true, gesamtgewichtKg := 1501 } = ja ∧
    benuetzungVerboten .gehsteig false { laengsfahrt with gesamtgewichtKg := 1500 } = ja := by
  decide

/-! ## Schutzweg der Länge nach, Gleiskörper (§ 8 Abs 4a und 5) -/

/-- § 8 Abs 4a: Einen Schutzweg in Gehrichtung der Fußgänger zu befahren ist verboten, außer mit dem Fahrrad, wenn links und rechts des Schutzwegs die
    Quermarkierungen der Radfahrerüberfahrt (§ 2 Abs 1 Z 12a) angebracht sind.
    * @key p8/abs4a -/
def schutzwegInGehrichtungVerboten (fahrrad quermarkierungBeidseits : Bool) : Bool := !(fahrrad && quermarkierungBeidseits)

/-- Wessen Fahrzeug auf den selbständigen Gleiskörper (§ 2 Abs 1 Z 14) will. -/
inductive GleisNutzer where
  | schienenfahrzeug
  /-- Fahrzeug des Verkehrsunternehmens, das die Schienenfahrzeuge betreibt, oder in dessen Auftrag. -/
  | verkehrsunternehmen
  | strassendienst
  | sonstige
  deriving DecidableEq, Repr

/-- § 8 Abs 5: Darf der selbständige Gleiskörper befahren werden? Andere als Schienenfahrzeuge weder der Länge nach noch, außer an den dazu bestimmten
    Stellen, quer. Ausgenommen sind Verkehrsunternehmen und Straßendienst.
    * @key p8/abs5/satz1
    * @key p8/abs5/satz2 -/
def gleiskoerperErlaubt (n : GleisNutzer) (ueberqueren bestimmteStelle : Bool) : Bool := n != .sonstige || (ueberqueren && bestimmteStelle)

/-- Befund: Über den Zebrastreifen darf nur das Fahrrad der Länge nach fahren, und nur mit Radfahrerüberfahrt daneben. Der eigene Gleiskörper der
    Straßenbahn ist für das Auto auch zum Queren nur an den vorgesehenen Stellen offen. -/
theorem schutzweg_und_gleise :
    schutzwegInGehrichtungVerboten true true = false ∧ schutzwegInGehrichtungVerboten true false = true ∧
    schutzwegInGehrichtungVerboten false true = true ∧
    gleiskoerperErlaubt .sonstige false true = false ∧ gleiskoerperErlaubt .sonstige true false = false ∧
    gleiskoerperErlaubt .sonstige true true = true ∧ gleiskoerperErlaubt .strassendienst false false = true ∧
    gleiskoerperErlaubt .verkehrsunternehmen false false = true ∧ gleiskoerperErlaubt .schienenfahrzeug false false = true := by
  decide

/-! ## Radfahranlagen: Richtung, andere Fahrzeuge, Tempo (§ 8a) -/

/-- § 8a Abs 1 und 2: Darf die Radfahranlage gegen die Richtung des angrenzenden Fahrstreifens befahren werden? Grundsätzlich ja, wenn Richtungspfeile
    nichts anderes ergeben. Auf dem Radfahrstreifen (und auf der Radfahrerüberfahrt, die an ihn anschließt) nein, außer in Einbahnstraßen. In der
    Einbahnstraße trifft § 8a keine Regelung (OGH RS0131243); dort entscheidet § 7 Abs 5: gegen die Einbahn nur mit Verordnung oder als Radfahrer in einer
    Wohnstraße (`einbahnAusnahme`, siehe `StVO.Fahrordnung.einbahnGegenrichtungErlaubt`). Der Mehrzweckstreifen ist nach § 2 Abs 1 Z 7a ein Radfahrstreifen.
    * @key p8a/abs1
    * @key p8a/abs2 -/
def gegenrichtungErlaubt (a : Anlage) (schliesstAnRadfahrstreifen einbahn einbahnAusnahme : Bool) (z : Zeichen) : Wertung :=
  let streifen := a == .radfahrstreifen || a == .mehrzweckstreifen || (a == .radfahrerueberfahrt && schliesstAnRadfahrstreifen)
  if !a.radfahranlage then nein
  else if !streifen then ofBool (z.sonst true)
  else if !einbahn then nein
  else if z == .verbietet then nein
  else ofBool einbahnAusnahme

/-- Befund: Auf dem Radweg darf man ohne Pfeile in beide Richtungen fahren, auf dem Radfahrstreifen nur in der Richtung des Fahrstreifens daneben. In der
    Einbahnstraße geht die Gegenrichtung nur, wenn Radfahrer von der Einbahn ausgenommen sind. -/
theorem radstreifen_nur_in_fahrtrichtung :
    gegenrichtungErlaubt .radweg false false false .keines = ja ∧ gegenrichtungErlaubt .radweg false false false .verbietet = nein ∧
    gegenrichtungErlaubt .gehUndRadweg false false false .keines = ja ∧
    gegenrichtungErlaubt .radfahrstreifen false false false .keines = nein ∧ gegenrichtungErlaubt .mehrzweckstreifen false false false .keines = nein ∧
    gegenrichtungErlaubt .radfahrerueberfahrt true false false .keines = nein ∧ gegenrichtungErlaubt .radfahrerueberfahrt false false false .keines = ja ∧
    gegenrichtungErlaubt .radfahrstreifen false true true .keines = ja ∧ gegenrichtungErlaubt .radfahrstreifen false true false .keines = nein ∧
    gegenrichtungErlaubt .radfahrstreifen false true true .verbietet = nein ∧ gegenrichtungErlaubt .gehsteig false false false .keines = nein := by
  decide

/-- Fahrzeuge, denen die Behörde Radfahranlagen öffnen kann. -/
inductive Sonderfahrzeug where
  | landwirtschaftlich
  /-- Klasse L1e mit elektrischem Antrieb (E-Moped). -/
  | l1eElektrisch
  | anderes
  deriving DecidableEq, Repr

/-- § 8a Abs 3 Satz 1: **Kann** die Behörde das Befahren der Radfahranlage erlauben? Landwirtschaftlichen Fahrzeugen überall, elektrischen Fahrzeugen der
    Klasse L1e nur außerhalb des Ortsgebiets. `false` heißt nur, dass Abs 3 die Befugnis nicht gibt; andere Befugnisse (etwa nach §§ 43 und 45) prüft die
    Funktion nicht.
    * @key p8a/abs3/satz1 -/
def behoerdeKannErlauben (f : Sonderfahrzeug) (ortsgebiet : Bool) : Bool :=
  match f with
  | .landwirtschaftlich => true
  | .l1eElektrisch => !ortsgebiet
  | .anderes => false

/-- § 8a Abs 3 Satz 2: Höchstgeschwindigkeit in km/h, die Abs 3 dem Lenker eines Kraftfahrzeugs auf einem Geh- und Radweg vorgibt, wenn er sich
    Fußgängern nähert; `none`, wenn Abs 3 keine nennt (andere Grenzen, etwa § 20, bleiben).
    * @key p8a/abs3/satz2 -/
def tempoNahFussgaenger (a : Anlage) (kraftfahrzeug naehertSichFussgaengern : Bool) : Option Nat :=
  if a == .gehUndRadweg && kraftfahrzeug && naehertSichFussgaengern then some 10 else none

/-- Befund: Das E-Moped kann nur außerhalb des Ortsgebiets auf Radfahranlagen zugelassen werden, der Traktor überall. Auf dem Geh- und Radweg gelten nahe
    bei Fußgängern 10 km/h für Kraftfahrzeuge. -/
theorem radanlage_andere_fahrzeuge :
    behoerdeKannErlauben .l1eElektrisch true = false ∧ behoerdeKannErlauben .l1eElektrisch false = true ∧
    behoerdeKannErlauben .landwirtschaftlich true = true ∧ behoerdeKannErlauben .anderes false = false ∧
    tempoNahFussgaenger .gehUndRadweg true true = some 10 ∧ tempoNahFussgaenger .gehUndRadweg true false = none ∧
    tempoNahFussgaenger .gehUndRadweg false true = none ∧ tempoNahFussgaenger .radweg true true = none := by
  decide

/-! ## Tunnel (§ 8b) -/

/-- § 8b Abs 1: Rückwärtsfahren und Umkehren sind in Tunneln verboten, die mit dem Hinweiszeichen „Tunnel“ (§ 53 Abs 1 Z 9g) gekennzeichnet sind.
    `false` heißt nur, dass § 8b es nicht verbietet (§ 14 bleibt zu prüfen).
    * @key p8b/abs1/satz1
    * @key p8b/abs1/z1
    * @key p8b/abs1/z2 -/
def tunnelVerbot (gekennzeichnet rueckwaertsOderUmkehren : Bool) : Bool := gekennzeichnet && rueckwaertsOderUmkehren

/-- § 8b Abs 2: Muss das Fahrzeug in der Pannenbucht abgestellt werden? Wenn wegen einer Panne, in einem Notfall oder bei Gefahr angehalten werden muss
    und die gekennzeichnete Pannenbucht erreichbar ist („soweit möglich“). Dass Abs 2 nur für Tunnel gilt, ist Lesart: Er knüpft an Abs 1 an.
    * @key p8b/abs2 -/
def pannenbuchtPflicht (mussAnhalten : Bool) (moeglich : Wertung) : Wertung := und (ofBool mussAnhalten) moeglich

/-- Befund: Im gekennzeichneten Tunnel darf man weder wenden noch rückwärts fahren; bei einer Panne muss man, soweit möglich, in die Pannenbucht. -/
theorem tunnel_beispiele :
    tunnelVerbot true true = true ∧ tunnelVerbot false true = false ∧ tunnelVerbot true false = false ∧
    pannenbuchtPflicht true ja = ja ∧ pannenbuchtPflicht true nein = nein ∧ pannenbuchtPflicht true offen = offen ∧
    pannenbuchtPflicht false ja = nein := by
  decide

end AustrianLawLean.StVO.BesondereAnlagen
