import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Pferdewagen, Handwagen und andere Fuhrwerke (§§ 70 bis 75 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 70 (`NOR40175087`) in Kraft ab 6. Oktober 2015; § 71 (`NOR12146664`), § 72 (`NOR12146665`) und § 74 (`NOR12146667`) in Kraft ab 1. Oktober 1964;
§ 73 (`NOR12146666`) und § 75 (`NOR12146668`) in Kraft ab 1. Jänner 1961.

* **Lenken** darf man ein Fuhrwerk ab 16, in der Ausbildung an der landwirtschaftlichen Fachschule ein Gespann ab 15, wenn ein Fahrlehrer oder geprüfter Fahrinstruktor dabei ist.
* **Handwagen:** Hoch beladen muss man ihn ziehen und darf ihn nicht schieben. Bergab darauf sitzend zu fahren ist verboten.
* **Maße:** gewöhnliche Wagen höchstens 10 m lang, 2,20 m breit und samt Ladung 3,80 m hoch; loses Heu bis 3,50 m breit.
* **Gewicht:** Einspänner bis 2 t, Zweispänner bis 4,8 t, in der Ebene mehr, nie über 10 t.
* **Licht und Bremse:** zwei Lampen und zwei Rückstrahler, beim Handwagen je eines. Fackeln sind verboten. Fuhrwerke brauchen Bremsen, Handwagen und zweirädrige Karren nicht.
* **Zugtiere** müssen gesund sein; bei Glätte brauchen Pferde einen Gleitschutz.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §70“ bis „StVO §75“; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Zu §§ 71, 72, 74 und 75 fand sich keiner.

* **OGH 2 Ob 190/60** (Dokumentnummer `JJR_19600909_OGH0002_0020OB00190_6000000_001`): Ein »hochgradig schwerhöriger alter Mann« ist kein geeigneter Lenker eines Pferdefuhrwerks.
* **OGH 2 Ob 635/57** (Dokumentnummer `JJR_19580123_OGH0002_0020OB00635_5700000_001`), noch vor der StVO 1960: Sieht man an der Kreuzung nicht genug, muss man anhalten, an die Spitze des Fuhrwerks gehen und nachsehen.
* **OGH 2 Ob 489/60** (Dokumentnummer `JJR_19601216_OGH0002_0020OB00489_6000000_001`): Ein Pferdeschlitten mit unzulänglichem Geschirr und ohne Schellen begründet Verschulden des Lenkers. Auch der Dienstherr haftet, der das gekannt und geduldet hat.
* **OGH 2 Ob 288/98m** (Dokumentnummern `JJR_19981112_OGH0002_0020OB00288_98M0000_001` und `JJR_19981112_OGH0002_0020OB00288_98M0000_002`): Die Beleuchtung ist Sache des Lenkers und des Besitzers. Wer sein schlecht beleuchtetes Fuhrwerk fahren lässt und mitfährt, trägt ein erhebliches Mitverschulden, dort die Hälfte.
* **OGH 2 Ob 377/65** (Dokumentnummer `JJR_19651216_OGH0002_0020OB00377_6500000_001`): »Ein händisch gezogener Fahrradanhänger steht einem Handwagen gleich.« Bei Dunkelheit braucht er also eine Lampe.
* **OGH 8 Ob 230/80** (Dokumentnummer `JJR_19801204_OGH0002_0080OB00230_8000000_001`): Wer einen Handwagen auf einem belebten Markt abstellt, muss ihn sichern wie ein unbespanntes Fuhrwerk auf der Fahrbahn.

## Befunde

* **Mit 16 am Kutschbock** (`fuhrwerk_alter`): Für die Kutsche genügt das Alter; einen Führerschein nennt § 70 nicht.
* **Heufuhre** (`masse_grenzen`): Loses Heu darf 3,50 m breit sein, viel breiter als der Wagen, solange die Fuhre nicht länger als 11 m ist.
* **Zehn Tonnen** (`stvo_fuhrwerk_gewicht`): Mehr ist nie erlaubt, auch nicht mit sechs Pferden.
* **Hupe verboten, Schellen erlaubt** (`stvo_fuhrwerk_ausstattung`): Schall- und Blinkzeichen darf nur das Fuhrwerk hinter einer Zugmaschine haben.
* **Gleitschutz fürs Pferd, nicht fürs Rind** (`zugtier_beispiele`).
* **Ein Anhänger, höchstens 16 m** (`ankoppeln_beispiele`).

## Auslegung

* **Länge der Heufuhre:** Für die 11 m zählt das Modell das Längere von Fuhrwerk samt Deichsel und Ladung.
* **Kräftige Pferde und Luftreifen zusammen:** Das Modell rechnet das Drittel auch auf die erhöhten Gewichte von 2,5 und 5,5 t. Eine Entscheidung dazu wurde nicht gefunden.
* **Kein Zugtier:** Für Handwagen nennt § 71 Abs 4 kein Höchstgewicht.

## Zeitlicher Bereich

* Das Mindestalter 15 in der Ausbildung gilt seit 6. Oktober 2015. Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Fuhren im landwirtschaftlichen Betrieb: § 30, `BesondereBenuetzer`. Wann beleuchtet werden muss: § 60, `FahrzeugUndLadung`. Reiten und Viehtrieb: `Tiere`.
* @nicht-modelliert p70/abs3/satz1: Pflicht des Besitzers, nur ein vorschriftsmäßiges Fuhrwerk in Betrieb nehmen zu lassen; die Einzelpflichten stehen in §§ 71 bis 74.
* @nicht-modelliert p72/abs2: Breite der Felgen ohne Maß.
* @nicht-modelliert p72/abs3/satz3: Technik des Bremsens und Schutz der Fahrbahn.
* @nicht-modelliert p72/abs4/satz3: Form und Befestigung der Schneeketten ohne Maße.
* @nicht-modelliert p72/abs5: Schutz der Fahrbahn vor Nägeln, Wülsten und gezogenen Geräten.
* @nicht-modelliert p73/abs1/satz2: Anbringung der Lampen ohne feste Maße.
* @nicht-modelliert p73/abs4: Rückstrahler an der Deichsel (Sichtweite 150 m, Prüfwert einer 25-Watt-Lampe).
* @nicht-modelliert p73/abs5: Wartung der Lampen und Rückstrahler.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 70 bis 75 StVO | `fuhrwerk_alter`, `masse_grenzen`, `stvo_fuhrwerk_gewicht`, `stvo_fuhrwerk_ausstattung`, `zugtier_beispiele`, `ankoppeln_beispiele`

namespace AustrianLawLean.StVO.Fuhrwerk

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Lenken (§ 70) -/

/-- § 70 Abs 1: Darf die Person das Fuhrwerk lenken? Ab 16; ein Gespann schon ab 15, wenn es zur Ausbildung an einer landwirtschaftlichen Fachschule gehört und ein geprüfter Fahrinstruktor oder Fahrlehrer dabei ist. Für Wirtschaftsfuhren gilt § 30
    (`BesondereBenuetzer.darfWirtschaftsfuhreLenken`).
    * @key p70/abs1 -/
def darfLenken (alter : Nat) (ausbildungFachschule fahrlehrerDabei : Bool) : Bool := 16 ≤ alter || (15 ≤ alter && ausbildungFachschule && fahrlehrerDabei)

/-- § 70 Abs 2: Ist die Benützung des Handwagens oder Handkarrens verboten? Hochbeladen darf man ihn nicht schieben, sondern muss ihn ziehen; bergab darauf sitzend fahren darf man nie.
    * @key p70/abs2/satz1
    * @key p70/abs2/satz2 -/
def handwagenVerboten (hochbeladen : Wertung) (geschoben sitzendBergab : Bool) : Wertung := oder (und hochbeladen (ofBool geschoben)) (ofBool sitzendBergab)

/-- § 70 Abs 3 Satz 2: Braucht das Fuhrwerk eine zweite Person, die das Ende beaufsichtigt? Wenn Frachtstücke auf ein geteiltes Fahrzeug geladen sind, dessen hinterer Teil frei beweglich ist.
    * @key p70/abs3/satz2 -/
def zweitePersonNoetig (frachtstueckeGeladen geteiltesFahrzeug hintererTeilFreiBeweglich : Bool) : Bool := frachtstueckeGeladen && geteiltesFahrzeug && hintererTeilFreiBeweglich

/-- § 70 Abs 4: Sind Personen auf dem Fuhrwerk richtig untergebracht? Wenn sie den sicheren Betrieb und den Verkehr nicht beeinträchtigen und gefahrlos befördert werden können.
    * @key p70/abs4 -/
def personenRichtigUntergebracht (beeintraechtigenSicherheit gefahrlos : Wertung) : Wertung := und (nicht beeintraechtigenSicherheit) gefahrlos

/-- Befund (Grenzen beidseitig): Den Pferdewagen darf man ab 16 lenken, mit 15 nur in der Ausbildung an der landwirtschaftlichen Fachschule im Beisein eines Fahrlehrers oder geprüften Fahrinstruktors. -/
theorem fuhrwerk_alter :
    darfLenken 16 false false = true ∧ darfLenken 15 false false = false ∧ darfLenken 15 true true = true ∧ darfLenken 14 true true = false ∧ darfLenken 15 true false = false ∧ darfLenken 15 false true = false ∧
    handwagenVerboten ja true false = ja ∧ handwagenVerboten ja false false = nein ∧ handwagenVerboten nein true false = nein ∧ handwagenVerboten nein false true = ja ∧
    zweitePersonNoetig true true true = true ∧ zweitePersonNoetig true true false = false ∧ zweitePersonNoetig true false true = false ∧ zweitePersonNoetig false true true = false ∧
    personenRichtigUntergebracht nein ja = ja ∧ personenRichtigUntergebracht ja ja = nein ∧ personenRichtigUntergebracht nein nein = nein := by
  decide

/-! ## Maße und Gewichte (§ 71) -/

/-- Bauart des Fuhrwerks, soweit § 71 unterscheidet. -/
inductive Wagenart where
  | moebelwagen
  | theaterkulissenwagen
  | langgutwagen
  | anderes
  deriving DecidableEq, Repr

/-- Möbel-, Theaterkulissen- und Langgutwagen; für sie gelten eigene Längen. -/
def Wagenart.langeLadungErlaubt (w : Wagenart) : Bool := w != .anderes

/-- Maße in Zentimetern. -/
structure Masse where
  /-- Länge des Fuhrwerks ohne Deichsel. -/
  laengeOhneDeichsel : Nat
  deichsel : Nat
  breite : Nat
  /-- Höhe samt Ladung. -/
  hoeheMitLadung : Nat
  ladungLaenge : Nat
  ladungBreite : Nat
  /-- Wie weit die Ladung über die Hinterachse hinausragt. -/
  ladungUeberHinterachse : Nat
  achsabstand : Nat
  /-- Erntefuhre oder Fuhre mit losem Heu, Stroh oder Schilf (Abs 2 Satz 2). -/
  ernteOderLosesHeu : Bool
  deriving DecidableEq, Repr

/-- § 71 Abs 1 Satz 1: Ist das Fuhrwerk kurz genug? Höchstens 10 m; die Deichsel zählt nur bei Möbel-, Theaterkulissen- und Langgutwagen nicht mit.
    * @key p71/abs1/satz1 -/
def laengeErlaubt (w : Wagenart) (m : Masse) : Bool := (if w.langeLadungErlaubt then m.laengeOhneDeichsel else m.laengeOhneDeichsel + m.deichsel) ≤ 1000

/-- § 71 Abs 1 Satz 2: Ist die Ladung kurz genug? Bei Möbel-, Theaterkulissen- und Langgutwagen höchstens 16 m, sonst höchstens den halben Achsabstand über die Hinterachse hinaus.
    * @key p71/abs1/satz2 -/
def ladungslaengeErlaubt (w : Wagenart) (m : Masse) : Bool := if w.langeLadungErlaubt then m.ladungLaenge ≤ 1600 else 2 * m.ladungUeberHinterachse ≤ m.achsabstand

/-- § 71 Abs 2 Satz 1: Ist das Fuhrwerk schmal genug? Möbelwagen höchstens 2,40 m, andere 2,20 m.
    * @key p71/abs2/satz1 -/
def breiteErlaubt (w : Wagenart) (m : Masse) : Bool := m.breite ≤ (if w == .moebelwagen then 240 else 220)

/-- § 71 Abs 2 Satz 2 und 3: Ist die Ladung schmal genug? Sie darf nicht breiter als das Fuhrwerk sein. Nur Erntefuhren und Fuhren mit losem Heu, Stroh oder Schilf dürfen bis 3,50 m breit sein, wenn sie nicht länger als 11 m sind. Als Länge der Fuhre zählt hier
    das Längere von Fuhrwerk (samt Deichsel) und Ladung (Lesart).
    * @key p71/abs2/satz2
    * @key p71/abs2/satz3 -/
def ladungsbreiteErlaubt (m : Masse) : Bool :=
  m.ladungBreite ≤ m.breite || (m.ernteOderLosesHeu && max (m.laengeOhneDeichsel + m.deichsel) m.ladungLaenge ≤ 1100 && m.ladungBreite ≤ 350)

/-- § 71 Abs 3: Ist das Fuhrwerk samt Ladung niedrig genug? Höchstens 3,80 m.
    * @key p71/abs3 -/
def hoeheErlaubt (m : Masse) : Bool := m.hoeheMitLadung ≤ 380

/-- § 71 Abs 1 bis 3: Hält das Fuhrwerk alle Maße ein? -/
def masseErlaubt (w : Wagenart) (m : Masse) : Bool := laengeErlaubt w m && ladungslaengeErlaubt w m && breiteErlaubt w m && ladungsbreiteErlaubt m && hoeheErlaubt m

/-- Ein gewöhnlicher Wagen, der alle Maße genau ausschöpft. -/
def grenzwagen : Masse :=
  { laengeOhneDeichsel := 700, deichsel := 300, breite := 220, hoeheMitLadung := 380, ladungLaenge := 600, ladungBreite := 220, ladungUeberHinterachse := 150, achsabstand := 300, ernteOderLosesHeu := false }

/-- Befund (Grenzen beidseitig): Gewöhnliche Wagen dürfen samt Deichsel 10 m lang, 2,20 m breit und 3,80 m hoch sein. Eine Fuhre mit losem Heu darf 3,50 m breit sein, solange sie nicht länger als 11 m ist. -/
theorem masse_grenzen :
    masseErlaubt .anderes grenzwagen = true ∧
    -- Ein einziges überschrittenes Maß genügt.
    masseErlaubt .anderes { grenzwagen with deichsel := 301 } = false ∧ masseErlaubt .anderes { grenzwagen with ladungUeberHinterachse := 151 } = false ∧ masseErlaubt .anderes { grenzwagen with breite := 221 } = false ∧
    masseErlaubt .anderes { grenzwagen with ladungBreite := 221 } = false ∧ masseErlaubt .anderes { grenzwagen with hoeheMitLadung := 381 } = false ∧
    laengeErlaubt .anderes { grenzwagen with deichsel := 301 } = false ∧ laengeErlaubt .langgutwagen { grenzwagen with laengeOhneDeichsel := 1000 } = true ∧ laengeErlaubt .theaterkulissenwagen { grenzwagen with laengeOhneDeichsel := 1001 } = false ∧
    ladungslaengeErlaubt .anderes { grenzwagen with ladungUeberHinterachse := 151 } = false ∧ ladungslaengeErlaubt .moebelwagen { grenzwagen with ladungLaenge := 1600, ladungUeberHinterachse := 900 } = true ∧
    ladungslaengeErlaubt .langgutwagen { grenzwagen with ladungLaenge := 1601 } = false ∧
    breiteErlaubt .anderes { grenzwagen with breite := 221 } = false ∧ breiteErlaubt .langgutwagen { grenzwagen with breite := 221 } = false ∧ breiteErlaubt .moebelwagen { grenzwagen with breite := 240 } = true ∧
    breiteErlaubt .moebelwagen { grenzwagen with breite := 241 } = false ∧
    ladungsbreiteErlaubt { grenzwagen with ladungBreite := 221 } = false ∧ ladungsbreiteErlaubt { grenzwagen with ladungBreite := 350, ernteOderLosesHeu := true } = true ∧
    ladungsbreiteErlaubt { grenzwagen with ladungBreite := 351, ernteOderLosesHeu := true } = false ∧ ladungsbreiteErlaubt { grenzwagen with ladungBreite := 350, ernteOderLosesHeu := true, ladungLaenge := 1100 } = true ∧
    ladungsbreiteErlaubt { grenzwagen with ladungBreite := 350, ernteOderLosesHeu := true, ladungLaenge := 1101 } = false ∧
    ladungsbreiteErlaubt { grenzwagen with ladungBreite := 350, ernteOderLosesHeu := true, deichsel := 401 } = false ∧
    hoeheErlaubt { grenzwagen with hoeheMitLadung := 381 } = false := by
  decide

/-- Was das zulässige Gewicht bestimmt. Gewichte in Kilogramm. -/
structure Gespannlage where
  /-- Zahl der Zugtiere (Ein-, Zwei-, Mehrspänner). -/
  zugtiere : Nat
  ebenesGelaende : Bool
  besondersKraeftigePferde : Wertung
  /-- Luftbereift **und** mit Wälzlagern. -/
  luftreifenUndWaelzlager : Bool
  /-- Das Gesamtgewicht übersteigt, was das Gespann auf dieser Strecke, Steigung und bei diesem Wetter leisten kann. -/
  ueberfordertGespann : Wertung
  deriving DecidableEq, Repr

/-- § 71 Abs 4 Satz 2 bis 4, Abs 5: Hält das Gesamtgewicht die Höchstzahl ein? Einspänner 2 t, Zweispänner 4,8 t; in der Ebene mit besonders kräftigen Pferden 2,5 und 5,5 t, mit Luftreifen und Wälzlagern um ein Drittel mehr. Ab drei Zugtieren höchstens 10 t. Dass sich
    beide Erhöhungen verbinden lassen, ist Lesart. Ohne Zugtier (Handwagen) nennt Abs 4 keine Höchstzahl: `ja`.
    * @key p71/abs4/satz2
    * @key p71/abs4/satz3
    * @key p71/abs4/satz4
    * @key p71/abs5 -/
def hoechstgewichtEingehalten (g : Gespannlage) (gesamtKg : Nat) : Wertung :=
  -- `3 * gesamt ≤ 4 * grenze` ist die Erhöhung um ein Drittel ohne Rundung.
  let bis (grenze : Nat) : Bool := if g.ebenesGelaende && g.luftreifenUndWaelzlager then 3 * gesamtKg ≤ 4 * grenze else gesamtKg ≤ grenze
  let mitPferden (normal kraeftig : Nat) : Wertung := oder (ofBool (bis normal)) (und (und (ofBool g.ebenesGelaende) g.besondersKraeftigePferde) (ofBool (bis kraeftig)))
  match g.zugtiere with
  | 0 => ja
  | 1 => mitPferden 2000 2500
  | 2 => mitPferden 4800 5500
  | _ => ofBool (gesamtKg ≤ 10000)

/-- § 71 Abs 4 und 5: Ist das Gewicht zulässig? Die Höchstzahl muss eingehalten sein, und das Gespann muss es auf dieser Strecke auch schaffen.
    * @key p71/abs4/satz1 -/
def gewichtErlaubt (g : Gespannlage) (gesamtKg : Nat) : Wertung := und (hoechstgewichtEingehalten g gesamtKg) (nicht g.ueberfordertGespann)

/-- Ein Gespann am Berg ohne Besonderheiten. -/
def amBerg (zugtiere : Nat) : Gespannlage := ⟨zugtiere, false, ja, true, nein⟩

/-- Ein Gespann in der Ebene; `kraeftig`: besonders kräftige Pferde, `reifen`: Luftreifen und Wälzlager. -/
def inDerEbene (zugtiere : Nat) (kraeftig : Wertung) (reifen : Bool) : Gespannlage := ⟨zugtiere, true, kraeftig, reifen, nein⟩

/-- Befund (Grenzen beidseitig): Ein Pferd darf einen Wagen bis 2 t ziehen, zwei Pferde bis 4,8 t. In der Ebene ist mehr erlaubt, am Berg nicht. Mehr als 10 t sind nie erlaubt. Auch unter der Höchstzahl ist zu schwer, was die Tiere überfordert. -/
theorem stvo_fuhrwerk_gewicht :
    gewichtErlaubt (amBerg 1) 2000 = ja ∧ gewichtErlaubt (amBerg 1) 2001 = nein ∧ gewichtErlaubt (amBerg 2) 4800 = ja ∧ gewichtErlaubt (amBerg 2) 4801 = nein ∧
    gewichtErlaubt (inDerEbene 1 ja false) 2500 = ja ∧ gewichtErlaubt (inDerEbene 1 ja false) 2501 = nein ∧ gewichtErlaubt (inDerEbene 2 ja false) 5500 = ja ∧ gewichtErlaubt (inDerEbene 2 ja false) 5501 = nein ∧
    gewichtErlaubt (inDerEbene 1 nein false) 2001 = nein ∧ gewichtErlaubt (inDerEbene 1 offen false) 2001 = offen ∧
    gewichtErlaubt (inDerEbene 1 nein true) 2666 = ja ∧ gewichtErlaubt (inDerEbene 1 nein true) 2667 = nein ∧ gewichtErlaubt (inDerEbene 2 nein true) 6400 = ja ∧ gewichtErlaubt (inDerEbene 2 nein true) 6401 = nein ∧
    gewichtErlaubt (inDerEbene 2 ja true) 7333 = ja ∧ gewichtErlaubt (inDerEbene 2 ja true) 7334 = nein ∧
    gewichtErlaubt (amBerg 3) 10000 = ja ∧ gewichtErlaubt (inDerEbene 4 ja true) 10001 = nein ∧ gewichtErlaubt (amBerg 0) 300 = ja ∧
    gewichtErlaubt { amBerg 1 with ueberfordertGespann := ja } 1500 = nein := by
  decide

/-! ## Ausstattung und Licht (§§ 72, 73) -/

/-- Handwagen, Handkarren, Handschlitten und zweirädrige Karren haben erleichterte Regeln. -/
inductive Bauart where
  | handwagenOderHandkarren
  | handschlitten
  | zweiraedrigerKarren
  | andere
  deriving DecidableEq, Repr

/-- Von Hand bewegte Fahrzeuge, für die § 73 nur eine Lampe und einen Rückstrahler verlangt. -/
def Bauart.vonHand (b : Bauart) : Bool := b == .handwagenOderHandkarren || b == .handschlitten

/-- § 72 Abs 1: Darf das Fuhrwerk diese Vorrichtung für Schall- oder Blinkzeichen verwenden? Nur, wenn eine Zugmaschine es zieht. Glocken und Schellen an Zugtieren und Schlitten sind immer erlaubt.
    * @key p72/abs1/satz1
    * @key p72/abs1/satz2 -/
def warnvorrichtungErlaubt (vonZugmaschineGezogen glockeAnTierOderSchlitten : Bool) : Bool := vonZugmaschineGezogen || glockeAnTierOderSchlitten

/-- § 72 Abs 3 Satz 1 und 2: Muss das Fuhrwerk Bremsen haben? Ja, außer es ist ein zweirädriger Karren, Handwagen, Handkarren oder Handschlitten.
    * @key p72/abs3/satz1
    * @key p72/abs3/satz2 -/
def bremsenNoetig (b : Bauart) : Bool := b == .andere

/-- Hilfen, die die Bremswirkung verstärken. -/
inductive Bremshilfe where
  | radschuh
  | kette
  deriving DecidableEq, Repr

/-- § 72 Abs 4 Satz 1: Darf die Bremshilfe verwendet werden? Radschuhe nur gegen eine Gefahr, Ketten nur bei Glatteis oder Schnee auf der Fahrbahn.
    * @key p72/abs4/satz1 -/
def bremshilfeErlaubt (h : Bremshilfe) (gefahrAbwenden : Wertung) (glatteisOderSchnee : Bool) : Wertung :=
  match h with
  | .radschuh => gefahrAbwenden
  | .kette => ofBool glatteisOderSchnee

/-- § 72 Abs 4 Satz 2: Sind die Glieder der Schneekette klein genug? Aus starrem Material ohne elastischen Überzug höchstens 3 cm lang und 2 cm hoch (Maße in Millimetern).
    * @key p72/abs4/satz2 -/
def kettengliedErlaubt (starrOhneUeberzug : Bool) (laengeMm hoeheMm : Nat) : Bool := !starrOhneUeberzug || (laengeMm ≤ 30 && hoeheMm ≤ 20)

/-- § 73 Abs 1: Wie viele Lampen braucht das Fuhrwerk, wenn es zu beleuchten ist (§ 60 Abs 3)? Zwei, Handwagen, Handkarren und Handschlitten nur eine. Jede leuchtet nach vorne weiß und nach hinten rot.
    * @key p73/abs1/satz1
    * @key p73/abs1/satz3 -/
def lampen (b : Bauart) : Nat := if b.vonHand then 1 else 2

/-- § 73 Abs 3: Wie viele rote Rückstrahler braucht das Fuhrwerk hinten? Zwei, von Hand bewegte nur einen.
    * @key p73/abs3/satz1
    * @key p73/abs3/satz2 -/
def rueckstrahler (b : Bauart) : Nat := if b.vonHand then 1 else 2

/-- § 73 Abs 2: Darf das Fuhrwerk so beleuchtet werden? Fackeln und Laternen mit offenem Licht sind verboten.
    * @key p73/abs2 -/
def lichtquelleErlaubt (fackelOderOffenesLicht : Bool) : Bool := !fackelOderOffenesLicht

/-- Befund: Die Kutsche darf keine Hupe haben, Glocken am Pferd schon. Sie braucht Bremsen und bei Dunkelheit zwei Lampen; der Handwagen kommt ohne Bremse und mit einer Lampe aus. Fackeln sind nie erlaubt. -/
theorem stvo_fuhrwerk_ausstattung :
    warnvorrichtungErlaubt false false = false ∧ warnvorrichtungErlaubt false true = true ∧ warnvorrichtungErlaubt true false = true ∧
    bremsenNoetig .andere = true ∧ bremsenNoetig .zweiraedrigerKarren = false ∧ bremsenNoetig .handwagenOderHandkarren = false ∧ bremsenNoetig .handschlitten = false ∧
    bremshilfeErlaubt .radschuh ja false = ja ∧ bremshilfeErlaubt .radschuh nein true = nein ∧ bremshilfeErlaubt .kette ja false = nein ∧ bremshilfeErlaubt .kette nein true = ja ∧
    kettengliedErlaubt true 30 20 = true ∧ kettengliedErlaubt true 31 20 = false ∧ kettengliedErlaubt true 30 21 = false ∧ kettengliedErlaubt false 40 40 = true ∧
    lampen .andere = 2 ∧ lampen .zweiraedrigerKarren = 2 ∧ lampen .handwagenOderHandkarren = 1 ∧ lampen .handschlitten = 1 ∧
    rueckstrahler .andere = 2 ∧ rueckstrahler .zweiraedrigerKarren = 2 ∧ rueckstrahler .handschlitten = 1 ∧ rueckstrahler .handwagenOderHandkarren = 1 ∧
    lichtquelleErlaubt true = false ∧ lichtquelleErlaubt false = true := by
  decide

/-! ## Zugtiere (§ 74) -/

/-- Zustand und Ausrüstung eines Zugtiers. -/
structure Zugtier where
  rind : Bool
  /-- Zum Ziehen tauglich. -/
  tauglich : Wertung
  /-- Lahm, übermüdet oder durch Leiden oder Wunden weniger geeignet. -/
  lahmMuedeOderKrank : Wertung
  bissig : Wertung
  maulkorb : Bool
  /-- Scharfe Hufeisen oder ein anderes geeignetes Gleitschutzmittel. -/
  gleitschutz : Bool
  deriving DecidableEq, Repr

/-- § 74 Abs 1 und 2: Darf das Tier das Fuhrwerk ziehen? Es muss tauglich sein und darf nicht lahm, übermüdet oder krank sein. Bissige Tiere brauchen einen Maulkorb, bei Schnee- oder Eisglätte braucht jedes Tier außer Rindern einen Gleitschutz.
    * @key p74/abs1/satz1
    * @key p74/abs1/satz2
    * @key p74/abs2/satz1
    * @key p74/abs2/satz2 -/
def darfZiehen (t : Zugtier) (schneeOderEisglaette : Bool) : Wertung :=
  und (und t.tauglich (nicht t.lahmMuedeOderKrank)) (und (nicht (und t.bissig (ofBool (!t.maulkorb)))) (ofBool (!schneeOderEisglaette || t.rind || t.gleitschutz)))

/-- Wo ein mitgeführtes, nicht eingespanntes Tier angebunden ist. -/
inductive Mitfuehrort where
  | rechts
  | hinten
  | links
  deriving DecidableEq, Repr

/-- § 74 Abs 3: Ist das nicht eingespannte Tier richtig angebunden? An einem Zugtier oder am Fuhrwerk, sodass es nur rechts daneben oder dahinter gehen kann und niemanden behindert.
    * @key p74/abs3 -/
def mitfuehrenRichtig (angebunden : Bool) (o : Mitfuehrort) (behindert : Wertung) : Wertung := und (ofBool (angebunden && o != .links)) (nicht behindert)

/-- § 74 Abs 4: Sind Geschirr und Zügel erlaubt? Zweckmäßig, in gutem Zustand und keine Gabelzügel.
    * @key p74/abs4/satz1
    * @key p74/abs4/satz2 -/
def geschirrErlaubt (zweckmaessigUndGut : Wertung) (gabelzuegel : Bool) : Wertung := und zweckmaessigUndGut (ofBool (!gabelzuegel))

/-- Ein gesundes Pferd ohne besondere Ausrüstung. -/
def gesundesPferd : Zugtier := ⟨false, ja, nein, nein, false, false⟩

/-- Befund: Ein lahmes oder übermüdetes Pferd darf nicht ziehen. Bei Eis braucht das Pferd einen Gleitschutz, das Rind nicht. -/
theorem zugtier_beispiele :
    darfZiehen gesundesPferd false = ja ∧ darfZiehen gesundesPferd true = nein ∧ darfZiehen { gesundesPferd with gleitschutz := true } true = ja ∧ darfZiehen { gesundesPferd with rind := true } true = ja ∧
    darfZiehen { gesundesPferd with lahmMuedeOderKrank := ja } false = nein ∧ darfZiehen { gesundesPferd with tauglich := nein } false = nein ∧
    darfZiehen { gesundesPferd with bissig := ja } false = nein ∧ darfZiehen { gesundesPferd with bissig := ja, maulkorb := true } false = ja ∧
    mitfuehrenRichtig true .rechts nein = ja ∧ mitfuehrenRichtig true .hinten nein = ja ∧ mitfuehrenRichtig true .links nein = nein ∧ mitfuehrenRichtig false .hinten nein = nein ∧ mitfuehrenRichtig true .hinten ja = nein ∧
    geschirrErlaubt ja false = ja ∧ geschirrErlaubt ja true = nein ∧ geschirrErlaubt nein false = nein := by
  decide

/-! ## Ankoppeln (§ 75) -/

/-- Beladung zweier gekoppelter Fuhrwerke. -/
structure Wagenzug where
  /-- Zahl der angekoppelten Fuhrwerke hinter dem ersten. -/
  angekoppelt : Nat
  /-- Beide sind mit besonders leichtem Gut oder nur mäßig beladen. -/
  beideLeichtBeladen : Wertung
  /-- Das zweite ist leer, ein zweirädriger Karren oder ein Handwagen. -/
  zweitesLeerOderKarren : Bool
  /-- Es kann nicht losreißen. -/
  sicherGekoppelt : Wertung
  /-- Länge samt Deichsel und Ladung in Zentimetern. -/
  laenge : Nat
  deriving DecidableEq, Repr

/-- § 75 Abs 1 und 2: Ist das Ankoppeln erlaubt? Höchstens ein weiteres Fuhrwerk, entweder beide leicht beladen oder das zweite leer, ein Karren oder ein Handwagen; sicher befestigt und zusammen höchstens 16 m lang.
    * @key p75/abs1/satz1
    * @key p75/abs1/satz2
    * @key p75/abs1/satz3
    * @key p75/abs2 -/
def koppelnErlaubt (z : Wagenzug) : Wertung :=
  if z.angekoppelt = 0 then ja
  else und (ofBool (z.angekoppelt == 1 && z.laenge ≤ 1600)) (und (oder z.beideLeichtBeladen (ofBool z.zweitesLeerOderKarren)) z.sicherGekoppelt)

/-- § 75 Abs 3: Darf das Fuhrwerk an ein Kraftfahrzeug gekoppelt werden? Bestimmt das Kraftfahrrecht etwas anderes, gilt das (`kfzRecht`); sonst dieselben Regeln.
    * @key p75/abs3 -/
def koppelnAnKfzErlaubt (kfzRecht : Option Bool) (z : Wagenzug) : Wertung :=
  match kfzRecht with
  | some erlaubt => ofBool erlaubt
  | none => koppelnErlaubt z

/-- Befund (Grenzen beidseitig): An die Kutsche darf höchstens ein weiterer Wagen, zusammen höchstens 16 m lang. Voll beladen darf der zweite nur sein, wenn er ein Karren oder Handwagen ist. -/
theorem ankoppeln_beispiele :
    koppelnErlaubt ⟨0, nein, false, nein, 0⟩ = ja ∧ koppelnErlaubt ⟨1, ja, false, ja, 1600⟩ = ja ∧ koppelnErlaubt ⟨1, ja, false, ja, 1601⟩ = nein ∧ koppelnErlaubt ⟨2, ja, true, ja, 1200⟩ = nein ∧
    koppelnErlaubt ⟨1, nein, false, ja, 1200⟩ = nein ∧ koppelnErlaubt ⟨1, nein, true, ja, 1200⟩ = ja ∧ koppelnErlaubt ⟨1, ja, true, nein, 1200⟩ = nein ∧
    koppelnAnKfzErlaubt none ⟨1, ja, false, ja, 1601⟩ = nein ∧ koppelnAnKfzErlaubt (some true) ⟨1, ja, false, ja, 1601⟩ = ja ∧ koppelnAnKfzErlaubt (some false) ⟨1, ja, false, ja, 1200⟩ = nein := by
  decide

end AustrianLawLean.StVO.Fuhrwerk
