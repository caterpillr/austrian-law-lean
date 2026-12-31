import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Kindergartengesetz: Widerruf, Aufsicht und Zusammenarbeit mit den Eltern (§§ 4, 11, 12 WKGG)

Fassung: RIS, Fassung vom 14. Dezember 2026, CC BY 4.0. Wiener Kindergartengesetz – WKGG, LGBl. für Wien Nr. 17/2003, zuletzt
geändert durch LGBl. für Wien Nr. 26/2025 (Gesetzesnummer `20000263`).
Fassung: § 4 (`LWI40015677`, ab 10. Dezember 2022), § 11 (`LWI40015681`, ab 10. Dezember 2022), § 12 (`LWI40016064`, ab 14.
Juli 2023) WKGG, Gesetzesnummer `20000263`.

Zitate:
* **§ 4 Abs 2 WKGG:** „Innerhalb eines Kindergartenjahres, das sich vom 1. September bis zum 31. August des Folgejahres
  erstreckt, ist mindestens ein gemeinsames Gespräch zwischen den Fachkräften des Kindergartens und den
  Erziehungsberechtigten der Kinder durchzuführen (Elternabend).“
* **§ 4 Abs 3 Satz 2 WKGG:** „Dazu ist mindestens einmal im Kindergartenjahr ein Gespräch mit dem pädagogischen
  Fachpersonal anzubieten.“
* **§ 4 Abs 5 Satz 2 WKGG:** „Werden diese nicht bei der Leiterin oder dem Leiter eingebracht, so ist diese oder dieser
  unverzüglich davon in Kenntnis zu setzen.“
* **§ 11 Abs 1 WKGG:** „Die Bewilligung ist von der Behörde zu widerrufen, wenn 1. Mängel festgestellt werden, die eine
  Gefahr für das Leben oder die Gesundheit der im Kindegarten betreuten Kinder darstellen, sofern diese Mängel nicht
  sofort behoben werden, 2. die gesetzlichen oder in der Verordnung nach § 9 vorgesehenen Voraussetzungen für den
  Betrieb des Kindergartens nicht mehr gegeben sind, sofern diese Mängel nicht binnen einer vom Magistrat
  festzusetzenden angemessenen Frist behoben werden, 3. die pädagogische Bildungsarbeit nicht entsprechend den §§ 1, 1a
  und 2 erfolgt, sofern dieser Mangel nicht binnen einer vom Magistrat festzusetzenden angemessenen Frist behoben wird,
  4. gegen Auflagen, Bedingungen oder Befristungen verstoßen wird, 5. der Kindergarten länger als sechs Monate nicht
  betrieben wird, 6. ein Insolvenzverfahren über die Trägerin oder den Träger des Kindergartens eröffnet wird oder
  mangels kostendeckenden Vermögens nicht eröffnet wird.“
* **§ 11 Abs 2 WKGG:** „Beschwerden (§ 15 Abs. 2) gegen Bescheide, mit denen die Bewilligung für den Betrieb eines
  Kindergartens gemäß Abs. 1 Z 1 oder Z 6 widerrufen wurde, kommt keine aufschiebende Wirkung zu.“
* **§ 11 Abs 3 WKGG:** „Wird die Bewilligung für den Betrieb eines Kindergartens gemäß Abs. 1 widerrufen, kann von der
  in der Verordnung nach § 9 festgelegten Höchstzahl von Kindern in einer Gruppe eines anderen Kindergartens
  vorübergehend abgesehen werden, wenn dies zur Sicherstellung der weiteren Betreuung der Kinder notwendig ist und die
  pädagogische Bildungsarbeit entsprechend §§ 1, 1a und 2 gewährleistet wird.“
* **§ 12 Abs 1 Satz 2 WKGG:** „Die Behörde hat sich durch Aufsichtsorgane in angemessenen Zeitabständen, mindestens aber
  einmal jährlich, davon zu überzeugen, dass die Kindergärten den vorgeschriebenen Erfordernissen entsprechen.“
* **§ 12 Abs 2 WKGG:** „Aufsichtsorgane müssen die fachlichen Voraussetzungen nach § 3 Abs. 2 Z 1 erfüllen und als
  Leitung in einem Kindergarten tätig gewesen sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Widerruf (§ 11): `zuWiderrufenAm` antwortet ab 3. März 2018 (`LWI40012534`, `LWI40015681`; dazwischen kam nur § 1a zu den
Verweisen in Z 3 und Abs 3), davor `none`. Überprüfung (§ 12): die gelesene Fassung gilt seit 14. Juli 2023; `ueberpruefungUeberfaellig`
antwortet davor `none`. § 4 wurde nur in der Fassung seit 10. Dezember 2022 gelesen; für frühere Kindergartenjahre sagen die
Funktionen zu § 4 nichts.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 im RIS (Suchwort „Kindergartenverordnung“: VwGH drei, VfGH keine, Landesverwaltungsgericht
Wien vier Entscheidungen; Norm ‚KindergartenG Wien 2019 §11‘ beim VwGH ohne Treffer).

* **LVwG Wien 21. 9. 2020, VGW-122/008/403/2020** (ECLI:AT:LVWGWI:2020:VGW.122.008.403.2020): Bei Z 2 hat die Behörde eine
  angemessene Frist zur Mängelbehebung zu setzen; eine Frist von rund eineinhalb Jahren für eine fehlende Leitung war angemessen.
  Der Widerrufsgrund der Z 4 lag nicht vor, weil die beanstandeten Auflagen inzwischen erfüllt wurden: `Grund.auflagenVerstoss`
  meint deshalb einen Verstoß, der im maßgeblichen Zeitpunkt noch besteht (**Lesart**). Die
  Aussage zu Z 4 steht dort nur der Vollständigkeit halber; die Revision wurde zurückgewiesen (VwGH 5. 11. 2020,
  Ra 2020/10/0146, laut Anmerkung im RIS; nicht gelesen).
* **LVwG Wien 6. 10. 2015, VGW-101/056/8034/2015** (ECLI:AT:LVWGWI:2015:VGW.101.056.8034.2015): § 11 sieht kein gelinderes Mittel
  vor, der Widerruf ist verpflichtend; ob eine Frist zur Behebung angemessen war, wird je Mangel geprüft.
* **LVwG Wien 11. 2. 2020, VGW-122/043/11295/2018** (ECLI:AT:LVWGWI:2020:VGW.122.043.11295.2018): Z 2 verlangt einen Auftrag zur
  Mängelbehebung mit angemessener Frist, Z 4 führt ohne ihn zum Widerruf (an einer anderen Stelle nennt die
  Entscheidung den Auftrag auch für Z 4 als Voraussetzung); Mängel ohne Behebungsauftrag blieben außer Betracht. Ein
  Auflagenverstoß, der bei Erlassung des Bescheides nicht mehr bestand, trug den Widerruf nicht. Auf welchen Zeitpunkt es bei Z 4
  ankommt (Bescheid oder Entscheidung des Gerichts), ist höchstgerichtlich nicht geklärt.
* **VwGH 11. 11. 2022, Ro 2020/10/0036** und **5. 11. 2020, Ra 2020/10/0060** betreffen den Widerruf nach § 11, heben aber wegen
  des Verfahrens auf (Berichtigung des mündlich verkündeten Erkenntnisses); auf welchen Zeitpunkt ein Widerrufsgrund zu beurteilen
  ist, entscheiden sie nicht.

## Spannungen

### Verspätete Behebung vor der Entscheidung: die Entscheidungen begründen verschieden
**Art:** Gerichte

**Wortlaut:** § 11 Abs 1 Z 2 WKGG: „sofern diese Mängel nicht binnen einer vom Magistrat festzusetzenden angemessenen Frist behoben werden“ (`LWI40015681`)

**Rechtsprechung:** LVwG Wien, ECLI:AT:LVWGWI:2020:VGW.122.008.403.2020, 21. 9. 2020 (Z 2): Es komme darauf an, ob die Behebung innerhalb der gesetzten Frist erfolgt; der Mangel bestand dort auch noch bei der Entscheidung. LVwG Wien, ECLI:AT:LVWGWI:2020:VGW.122.043.11295.2018, 11. 2. 2020 (Z 3): Nach Ablauf der Frist, aber vor dem Bescheid behoben; der Widerrufsgrund lag bei Erlassung des Bescheides nicht (mehr) vor.

**Modell:** `Behebung.verspaetetBehoben` gibt für Z 2 und Z 3 `Folge.strittig`, und `zuWiderrufen` ist dann `offen`, wenn kein anderer Grund feststeht.

## Befunde

* **Vier der sechs Widerrufsgründe lassen Zeit zur Behebung oder knüpfen an eine Dauer (`widerruf`):** Lebensgefahr muss sofort
  behoben werden, fehlende Voraussetzungen und pädagogische Mängel binnen der gesetzten Frist; ein Verstoß gegen Auflagen und die
  Insolvenz führen ohne Frist zum Widerruf (`auflagenverstoss_ohne_frist`).
* **Mehr als sechs Monate Stillstand (`stillstand_grenze`):** Genau sechs Monate genügen nicht.
* **Kraft Gesetzes keine aufschiebende Wirkung in zwei Fällen (`aufschiebende_wirkung_gdw`):** Lebensgefahr und Insolvenz,
  auch wenn der Grund bestritten wird. In den anderen Fällen kann die Behörde sie mit Bescheid ausschließen (§ 13 Abs 2 VwGVG).

## Nicht modelliert

Der Anspruch auf Darlegung der Konzepte und Namen und die Information der Erziehungsberechtigten (§ 4 Abs 1 und 6).
Die Sonderauskünfte (§ 10a), die Datenverarbeitung (§ 12a), die Kontrolle der Förderungen (§ 12 Abs 3), die Dokumentation des
Überprüfungsergebnisses (§ 12 Abs 1 letzter Satz), die Verwaltungsübertretungen (`WrKGG.Betrieb`) und der Elternabend auf Verlangen
(§ 4 Abs 4, `WrKGG.Betrieb`).

Projekte mit Abweichungen (§ 3 Abs 1b WKGG) sind nicht berücksichtigt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 Abs 2, 3 und 5, 11, 12 Abs 1 und 2 WKGG | `auflagenverstoss_ohne_frist`, `stillstand_grenze`, `aufschiebende_wirkung_gdw`, `aufsicht_organ_gdw`

namespace AustrianLawLean.WrKGG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Widerruf der Bewilligung (§ 11 Abs 1) -/

/-- Stand der Behebung eines Mangels mit Frist oder Behebungspflicht. -/
inductive Behebung where
  /-- Innerhalb der gesetzten Frist behoben. -/
  | behoben
  /-- Erst nach Ablauf der Frist, aber vor der Entscheidung behoben: Die Entscheidungen gehen auseinander (siehe
      „Spannungen“). -/
  | verspaetetBehoben
  /-- Die vom Magistrat gesetzte angemessene Frist läuft noch, oder es wurde noch keine angemessene Frist gesetzt (Z 2, 3;
      VGW-122/043/11295/2018). -/
  | fristLaeuft
  /-- Nicht behoben: sofort nicht behoben (Z 1) bzw. eine angemessene Frist ist fruchtlos abgelaufen (Z 2, 3). -/
  | unterblieben
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 1 bis 6: die Widerrufsgründe mit den Tatsachen, an die sie anknüpfen. -/
inductive Grund where
  /-- Z 1: Gefahr für Leben oder Gesundheit; `sofortBehoben`: ob die Mängel sofort behoben werden. -/
  | gefahr (sofortBehoben : Bool)
  /-- Z 2: gesetzliche oder verordnete Voraussetzungen fehlen. -/
  | voraussetzungen (stand : Behebung)
  /-- Z 3: Bildungsarbeit entspricht nicht den §§ 1, 1a und 2 (vor 10. Dezember 2022 ohne § 1a). -/
  | paedagogik (stand : Behebung)
  /-- Z 4: Verstoß gegen Auflagen, Bedingungen oder Befristungen, der im Zeitpunkt der Entscheidung besteht (siehe Kopf). -/
  | auflagenVerstoss
  /-- Z 5: nicht betrieben ab dem Tag `seit`; `bis_` ist der erste Tag, an dem wieder betrieben wird (bzw. der Tag der Frage). -/
  | stillstand (seit bis_ : Datum)
  /-- Z 6: Insolvenzverfahren eröffnet oder mangels kostendeckenden Vermögens nicht eröffnet. -/
  | insolvenz (eroeffnet oderMangelsMasseNichtEroeffnet : Bool)
  deriving DecidableEq, Repr

/-- Folge eines Grundes. -/
inductive Folge where
  | widerruf
  /-- Die Behebungsfrist läuft noch: Aus diesem Grund ist (noch) nicht zu widerrufen. -/
  | abwarten
  /-- Verspätete Behebung: Ob der Grund noch trägt, ist offen. -/
  | strittig
  /-- Der Tatbestand der Ziffer ist nicht erfüllt. -/
  | keinGrund
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 5: „länger als sechs Monate nicht betrieben“: der erste Tag des Wiederbetriebs liegt nach dem Tag, der sechs
    Monate nach dem ersten Tag des Stillstands kommt (**Lesart** der Monatszählung, `Datum.plusMonate`). -/
def laengerAlsSechsMonate (seit bis_ : Datum) : Bool := Datum.lt (Datum.plusMonate seit 6) bis_

/-- § 11 Abs 1: die Folge eines Grundes. -/
def widerruf : Grund → Folge
  | .gefahr sofort => if sofort then .keinGrund else .widerruf
  | .voraussetzungen s | .paedagogik s =>
    match s with
    | .behoben => .keinGrund
    | .fristLaeuft => .abwarten
    | .unterblieben => .widerruf
    | .verspaetetBehoben => .strittig
  | .auflagenVerstoss => .widerruf
  | .stillstand a b => if laengerAlsSechsMonate a b then .widerruf else .keinGrund
  | .insolvenz e m => if e || m then .widerruf else .keinGrund

/-- § 11 Abs 1: Die Bewilligung ist zu widerrufen, wenn mindestens ein Grund vorliegt; steht keiner fest, ist aber einer strittig,
    ist es offen. -/
def zuWiderrufen (gruende : List Grund) : Wertung :=
  if gruende.any (fun g => widerruf g == .widerruf) then .ja
  else if gruende.any (fun g => widerruf g == .strittig) then .offen else .nein

/-- **Satz:** Ein weiterer Grund hebt einen Widerruf nie auf. -/
theorem kindergarten_widerruf_monoton (g : Grund) (gs : List Grund) (h : zuWiderrufen gs = .ja) :
    zuWiderrufen (g :: gs) = .ja := by
  have h' : gs.any (fun g => widerruf g == .widerruf) = true := by
    unfold zuWiderrufen at h
    split at h
    · assumption
    · split at h <;> cases h
  unfold zuWiderrufen
  rw [List.any_cons, h', Bool.or_true]
  rfl

/-- **Satz:** Ein Verstoß gegen Auflagen führt ohne Behebungsfrist zum Widerruf, eine fehlende Voraussetzung bei laufender Frist
    nicht. -/
theorem auflagenverstoss_ohne_frist :
    widerruf .auflagenVerstoss = .widerruf ∧ widerruf (.voraussetzungen .fristLaeuft) = .abwarten ∧
    widerruf (.voraussetzungen .unterblieben) = .widerruf ∧ widerruf (.paedagogik .behoben) = .keinGrund ∧
    widerruf (.gefahr true) = .keinGrund ∧ widerruf (.gefahr false) = .widerruf ∧
    widerruf (.insolvenz false true) = .widerruf ∧ widerruf (.insolvenz false false) = .keinGrund := by decide

/-- **Satz (sechs Monate):** Still ab 1. Februar und am 1. August wieder in Betrieb sind es sechs Monate (kein Widerrufsgrund), erst am 2. August mehr. -/
theorem stillstand_grenze :
    widerruf (.stillstand ⟨2027, 2, 1⟩ ⟨2027, 8, 1⟩) = .keinGrund ∧
    widerruf (.stillstand ⟨2027, 2, 1⟩ ⟨2027, 8, 2⟩) = .widerruf := by decide

example : zuWiderrufen [.voraussetzungen .fristLaeuft] = .nein ∧ zuWiderrufen [.voraussetzungen .fristLaeuft, .auflagenVerstoss] = .ja ∧
    zuWiderrufen [.voraussetzungen .verspaetetBehoben] = .offen ∧ zuWiderrufen [.paedagogik .verspaetetBehoben, .auflagenVerstoss] = .ja := by
  decide

/-- § 11 Abs 1 an einem `stichtag`: vor dem 3. März 2018 `none` (frühere Fassung nicht gelesen). -/
def zuWiderrufenAm (stichtag : Datum) (gruende : List Grund) : Option Wertung :=
  if Datum.le ⟨2018, 3, 3⟩ stichtag then some (zuWiderrufen gruende) else none

example : zuWiderrufenAm ⟨2018, 3, 3⟩ [.auflagenVerstoss] = some .ja ∧
    zuWiderrufenAm ⟨2018, 3, 2⟩ [.auflagenVerstoss] = none := by decide

/-! ## Keine aufschiebende Wirkung (§ 11 Abs 2) -/

/-- § 11 Abs 2: Beschwerden gegen den Widerruf nach Abs 1 Z 1 oder Z 6 haben keine aufschiebende Wirkung. -/
def ohneAufschiebendeWirkung : Grund → Bool
  | .gefahr _ => true
  | .insolvenz _ _ => true
  | _ => false

/-- § 11 Abs 2 für den Bescheid: ohne aufschiebende Wirkung kraft Gesetzes, wenn er auf Z 1 oder Z 6 gestützt ist. `gruende`
    sind die Ziffern, auf die der Bescheid gestützt ist; ob sie wirklich vorliegen, klärt erst die Beschwerde. Den Ausschluss
    durch die Behörde im Einzelfall (§ 13 Abs 2 VwGVG) rechnet `VwGVG.Beschwerde.ausschlussMoeglich`. -/
def beschwerdeOhneWirkung (gruende : List Grund) : Bool := gruende.any ohneAufschiebendeWirkung

/-- **Satz:** Kraft § 11 Abs 2 hat die Beschwerde genau dann keine aufschiebende Wirkung, wenn der Bescheid auf Z 1 oder Z 6
    gestützt ist. -/
theorem aufschiebende_wirkung_gdw (gs : List Grund) :
    beschwerdeOhneWirkung gs = true ↔ ∃ g ∈ gs, (∃ s, g = .gefahr s) ∨ ∃ e m, g = .insolvenz e m := by
  unfold beschwerdeOhneWirkung
  rw [List.any_eq_true]
  constructor
  · rintro ⟨g, hg, h⟩
    refine ⟨g, hg, ?_⟩
    cases g <;> simp_all [ohneAufschiebendeWirkung]
  · rintro ⟨g, hg, h⟩
    refine ⟨g, hg, ?_⟩
    rcases h with ⟨s, rfl⟩ | ⟨e, m, rfl⟩ <;> rfl

/-- Der Träger bestreitet den Grund (Mängel sofort behoben), der Bescheid ist aber auf Z 1 gestützt: keine aufschiebende
    Wirkung. Ein nur auf Z 4 gestützter Bescheid verliert sie nicht kraft Gesetzes. -/
example : widerruf (.gefahr true) = .keinGrund ∧ beschwerdeOhneWirkung [.gefahr true] = true ∧
    beschwerdeOhneWirkung [.auflagenVerstoss] = false ∧ beschwerdeOhneWirkung [.auflagenVerstoss, .gefahr false] = true := by
  decide

/-! ## Überschreitung der Höchstzahl nach einem Widerruf (§ 11 Abs 3) -/

/-- Folge nach § 11 Abs 3 für die Überschreitung der Höchstzahl in einem anderen Kindergarten. -/
inductive Ueberschreitung where
  /-- Zulässig; der Träger hat sie unverzüglich anzuzeigen (Satz 2). -/
  | voruebergehendZulaessig
  /-- Die Voraussetzungen liegen nicht vor; die Behörde hat dies mit Bescheid festzustellen (Satz 3). -/
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 3: Von der Höchstzahl kann vorübergehend abgesehen werden, wenn nach einem Widerruf (Abs 1) die Überschreitung zur
    Sicherstellung der weiteren Betreuung notwendig ist und die Bildungsarbeit den §§ 1, 1a und 2 entspricht. Ohne Widerruf gilt die
    Höchstzahl. -/
def ueberschreitung (nachWiderruf : Bool) (notwendig paedagogikGewahrt : Wertung) : Ueberschreitung :=
  if !nachWiderruf then .unzulaessig
  else match notwendig, paedagogikGewahrt with
    | .nein, _ => .unzulaessig
    | _, .nein => .unzulaessig
    | .ja, .ja => .voruebergehendZulaessig
    | _, _ => .offen

/-- **Satz:** Zulässig nur nach Widerruf und wenn beide Voraussetzungen feststehen. -/
theorem ueberschreitung_zulaessig_gdw (w : Bool) (n p : Wertung) :
    ueberschreitung w n p = .voruebergehendZulaessig ↔ w = true ∧ n = .ja ∧ p = .ja := by
  cases w <;> cases n <;> cases p <;> decide

example : ueberschreitung true .ja .ja = .voruebergehendZulaessig ∧ ueberschreitung true .offen .ja = .offen ∧
    ueberschreitung false .ja .ja = .unzulaessig := by decide

/-! ## Aufsicht (§ 12) -/

/-- § 12 Abs 2: „Aufsichtsorgane müssen die fachlichen Voraussetzungen nach § 3 Abs. 2 Z 1 erfüllen und als Leitung in einem
    Kindergarten tätig gewesen sein.“ -/
def aufsichtsorganGeeignet (fachlicheVoraussetzungen warLeitung : Bool) : Bool := fachlicheVoraussetzungen && warLeitung

/-- **Satz:** Beide Voraussetzungen zusammen. -/
theorem aufsicht_organ_gdw (f l : Bool) : aufsichtsorganGeeignet f l = true ↔ f = true ∧ l = true := by
  simp [aufsichtsorganGeeignet]

/-- § 12 Abs 1 Satz 2: „mindestens aber einmal jährlich“. Ob „jährlich“ das Kalenderjahr oder zwölf Monate meint, sagt der Text
    nicht; das Modell prüft beide Lesarten und antwortet nur, wo sie übereinstimmen. `letzte` ist die letzte Überprüfung,
    `stichtag` der Tag der Frage. -/
def ueberpruefungUeberfaellig (letzte stichtag : Datum) : Option Wertung :=
  let kalenderjahr : Bool := decide (letzte.jahr + 1 < stichtag.jahr)
  let zwoelfMonate : Bool := Datum.lt (Datum.plusMonate letzte 12) stichtag
  if Datum.lt stichtag ⟨2023, 7, 14⟩ then none
  else if kalenderjahr && zwoelfMonate then some .ja
  else if !kalenderjahr && !zwoelfMonate then some .nein
  else some .offen

/-- **Satz:** Innerhalb von zwölf Monaten nicht überfällig; zwischen den Lesarten offen; nach beiden Lesarten überfällig. -/
theorem ueberpruefung_grenzen :
    ueberpruefungUeberfaellig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some .nein ∧
    ueberpruefungUeberfaellig ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = some .offen ∧
    ueberpruefungUeberfaellig ⟨2027, 3, 1⟩ ⟨2029, 1, 1⟩ = some .ja ∧
    ueberpruefungUeberfaellig ⟨2021, 1, 1⟩ ⟨2023, 7, 13⟩ = none := by decide

/-! ## Zusammenarbeit mit den Erziehungsberechtigten (§ 4 Abs 2, 3 und 5) -/

/-- § 4 Abs 2: Das Kindergartenjahr „vom 1. September bis zum 31. August des Folgejahres“, benannt nach dem Jahr seines
    Beginns. -/
def kindergartenjahr (t : Datum) : Nat := if 9 ≤ t.monat then t.jahr else t.jahr - 1

/-- **Satz:** Der 31. August gehört noch zum alten, der 1. September zum neuen Jahr. -/
theorem kindergartenjahr_grenze :
    kindergartenjahr ⟨2027, 8, 31⟩ = 2026 ∧ kindergartenjahr ⟨2027, 9, 1⟩ = 2027 ∧ kindergartenjahr ⟨2028, 1, 15⟩ = 2027 := by
  decide

/-- § 4 Abs 2: Im Kindergartenjahr hat mindestens ein Elternabend stattgefunden. -/
def elternabendImJahr (jahr : Nat) (abende : List Datum) : Bool := abende.any (fun t => kindergartenjahr t == jahr)

/-- § 4 Abs 3 Satz 2: Im Kindergartenjahr ist mindestens ein Gespräch mit dem pädagogischen Fachpersonal anzubieten. Maßgeblich
    ist das Angebot, nicht die Teilnahme. -/
def gespraechAngeboten (jahr : Nat) (angebote : List Datum) : Bool := angebote.any (fun t => kindergartenjahr t == jahr)

/-- **Satz:** Ein Abend am 31. August zählt für das alte Jahr, nicht für das neue. -/
theorem elternabend_jahr_grenze :
    elternabendImJahr 2026 [⟨2027, 8, 31⟩] = true ∧ elternabendImJahr 2027 [⟨2027, 8, 31⟩] = false ∧
    gespraechAngeboten 2027 [] = false ∧ gespraechAngeboten 2027 [⟨2027, 10, 4⟩] = true := by decide

/-- § 4 Abs 5: Bei wem Vorschläge, Wünsche und Beschwerden angebracht werden. -/
inductive Stelle where
  | leitung
  | fachkraft
  | traeger
  deriving DecidableEq, Repr

/-- § 4 Abs 5 Satz 2: Ging das Vorbringen nicht bei der Leitung ein, ist sie unverzüglich zu verständigen. -/
def leitungZuVerstaendigen (s : Stelle) : Bool := s != .leitung

/-- **Satz:** Nur beim Vorbringen an die Leitung selbst entfällt die Verständigung. -/
theorem leitung_verstaendigung_gdw (s : Stelle) : leitungZuVerstaendigen s = false ↔ s = .leitung := by cases s <;> decide

end AustrianLawLean.WrKGG.Aufsicht
