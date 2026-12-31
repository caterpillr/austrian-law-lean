import AustrianLawLean.GebAG.TarifUntersuchung

/-!
# Tarife der Ärzte, Anthropologen und Dentisten (§§ 43 bis 45 GebAG)

Fassung: RIS, Gebührenanspruchsgesetz (Gesetzesnummer `10002337`), geltende Fassung am 31. Dezember 2026. § 43 (`NOR40227469`), seit 1. 1.
2021, § 44 (`NOR40021683`), § 45 (`NOR40021684`). Beträge ab 1. 1. 2024: Verordnung BGBl. II Nr. 430/2023 (`NOR40259332`, `NOR40259333`), als
Anmerkungen des RIS beim Gesetzestext.

Zitate:
* **§ 43 Abs 1 Z 2 lit d GebAG:** „bei erschwerenden äußeren Umständen, wie etwa bei großer Kälte oder sonstigen widrigen Wetterverhältnissen,
  bei einer Veränderung der Leiche durch Fäulnis oder nach Enterdigung, das Eineinhalbfache der in den Buchstaben a bis c festgesetzten
  Gebühren“
* **§ 43 Abs 1 Z 7 lit e GebAG:** „in der Zeit von 20 Uhr bis 6 Uhr das Doppelte der in den Buchstaben a bis c festgesetzten Gebühren“
* **§ 43 Abs 1 Z 12 lit c GebAG:** „bei Verwendung eines Kontrastmittels das Eineinhalbfache der in den Buchstaben a und b festgesetzten
  Gebühren“
* **§ 43 Abs 1a GebAG:** „Mit Ausnahme von Arbeitsrechtssachen nach § 50 Abs. 2 ASGG und Sozialrechtssachen nach § 65 ASGG kann anstelle der in
  Abs. 1 Z 1 Buchstaben d und e festgesetzten Gebühren die Gebühr für Mühewaltung bei einer besonders zeitaufwändigen psychiatrischen
  Untersuchung samt Befund und Gutachten oder einer Untersuchung samt Befund und Gutachten zur Beurteilung, ob eine psychisch kranke Person ohne
  Gefahr in anderer Weise als durch Unterbringung in einer psychiatrischen Abteilung oder durch strafrechtliche Unterbringung behandelt oder
  betreut werden kann, nach der für die Untersuchung samt Befund und Gutachten aufgewendeten Zeit angesprochen werden, wobei die Gebühr für
  jede, wenn auch nur begonnene Stunde 110 € beträgt.“
* **§ 43 Abs 2 GebAG:** „Soweit sich dies nicht bereits aus dem Abs. 1 ergibt, hat der Sachverständige für die Untersuchung mehrerer Personen
  oder Gegenstände Anspruch je auf die volle Gebühr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

`stichtag` ist in diesem Modul der Tag, an dem die Tätigkeit begonnen wurde.

Gelesen: §§ 69 und 69a GebAG (Abs 3: § 43 Abs 1 Z 1 lit d und e und Abs 1a für Tätigkeiten ab dem 1. 1. 2021), § 2 der Verordnung BGBl. II
Nr. 430/2023. Die Funktionen liefern nur Beträge für Tätigkeiten ab dem 1. 1. 2024 (`none` davor). Frühjahr 2020: Keine Funktion rechnet eine
Frist.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (`ris.py judikatur "GebAG §43"`, Justiz: 20 Rechtssätze, die ersten zehn gelesen; VwGH: einer; zu §§ 44 und 45 nicht abgefragt).

* RS0059366 (OGH, zuletzt 12Os22/10t, `ECLI:AT:OGH0002:1989:RS0059366`): Die Gebühr des § 43 Abs 1 Z 1 ist »eine Gesamtgebühr für Befund und
  Gutachten«; integrierte psychodiagnostische Tests sind in der Regel nicht gesondert zu vergüten. Seit der Änderung der Ausbildungsordnung
  anders für reine Testverfahren (RS0125844, `AustrianLawLean.GebAG.TarifUntersuchung`).
* RS0125248 (OGH 12Os106/09v, 27. 8. 2009): Erschwerende Umstände nach Z 2 lit d sind Wetter und Zustand der Leiche; auch Infektionen mit
  besonderer Ansteckungsgefahr »rechtfertigen eine Erhöhung der Gebühr«.
* RL0000221 (OLG Linz 9Bs143/22a, 15. 7. 2022): Ein Kostenersatz für die Nutzung ihrer Obduktionsräume »steht der vom Bund finanzierten
  Universität nicht zu«.
* RL0000254 (OLG Linz 9Bs109/23b): Für die Zahl der Mühewaltungsgebühren ist maßgeblich, zu wie vielen selbstständigen Themenkreisen
  Aussagen zu machen sind. RG0000096 (OLG Graz 10Bs207/13m): Allein zur Zurechnungsfähigkeit zum Tatzeitpunkt steht die Gebühr nur einmal zu.
  Die Zahl ist hier Eingabe (`personen`).
* RL0000100 (OLG Linz 12Rs13/11k): Der Tarif je Röntgenaufnahme (Z 12) passt nicht für Serienbilder der Computertomographie.
* VwGH 97/03/0147 (11. 7. 2001, `ECLI:AT:VWGH:2001:1997030147.X02`, zu einer früheren Fassung): Z 1 lit e setze »eine körperliche
  Untersuchung zur Voraussetzung«; der heutige Text nennt auch neurologische und psychiatrische Untersuchungen. Die Untersuchung ist mit der
  gewählten Position vorausgesetzt.

## Spannungen

### Kostenersatz für eigene Obduktionsräume einer vom Bund finanzierten Universität
**Art:** Einschränkung

**Wortlaut:** § 43 Abs 1 Z 2 lit e GebAG (`NOR40227469`) sieht eine Gebühr für die Nutzung externer Untersuchungsräume vor und nennt keine Ausnahme.

**Rechtsprechung:** RL0000221 (OLG Linz 9Bs143/22a, 15. 7. 2022): Der Kostenersatz »steht der vom Bund finanzierten
Universität nicht zu«.

**Modell:** folgt dem Rechtssatz (`untersuchungsraum_universitaet`).

## Befunde

* Die Abrechnung nach Zeit (§ 43 Abs 1a) zahlt sich gegenüber dem höchsten Untersuchungstarif (Z 1 lit e, 283,30 Euro) erst ab der dritten
  begonnenen Stunde aus, gegenüber lit d (168,50 Euro) ab der zweiten (`zeit_gegen_tarif`).

## Nicht modelliert

* § 43 Abs 1 Z 7: Ein genau dreijähriges Kind nennt der Wortlaut weder in lit a („über drei Jahren“) noch in lit b („unter drei Jahren“); den Posten wählt der Aufrufer.
* Die Wahl der Position (welche Untersuchung und wie eingehend begründet) und die nächstähnliche Leistung
  (`AustrianLawLean.GebAG.TarifUntersuchung.nichtAngefuehrt`); Serienbilder (RL0000100); Gebühren für Tätigkeiten vor 2024.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 43 bis 45 GebAG: ärztliche, anthropologische und zahnärztliche Tarife samt Zuschlägen | `zeit_gegen_tarif`, `ab2024_verordnung`

namespace AustrianLawLean.GebAG.TarifAerzte

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GebAG.Sachverstaendige (Verfahrensart inkraftBetraege beispielZivil)
open AustrianLawLean.GebAG.TarifUntersuchung (ab2024 ab2024_seit mitZuschlag Gebuehr flach_monoton)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)

/-! ## § 43 Abs 1: die Posten -/

/-- Die Posten des § 43 Abs 1 mit festem Betrag. -/
inductive Arzt where
  | koerperEinfach | koerperB | koerperC | koerperD | koerperE
  | oeffnungEinfach | oeffnungBegruendet | oeffnungBesonders
  | aeussereBesichtigung | werkzeuge
  | harnUntersuchung | histologie | histochemie | operationspraeparat
  | blutfleckUhlenhut | blutfleckOuchterlony | blutfleckSonst | blutfleckGruppe | blutfleckMerkmal
  | entnahmeVene | entnahmeKindUnterDrei | entnahmeLeicheGrosseVene | entnahmeZellen
  | blutArt | blutgruppe | blutUntergruppe | blutFaktor | blutAbsorption | enzymmerkmal | serumgruppe | ausscheider
  | leukozytenMerkmal | leukozytenGewinnung
  | bakterienKultur | bakterienSonst | virologie | virologiePassagen | abdruck
  | roentgenAufnahme | durchleuchtung | biostatistik
  deriving DecidableEq, Repr

namespace Arzt

/-- Betrag ab 1. 1. 2024 in Cent. -/
def cent : Arzt → Nat
  | koerperEinfach => 4390 | koerperB => 5760 | koerperC => 8570 | koerperD => 16850 | koerperE => 28330
  | oeffnungEinfach => 13560 | oeffnungBegruendet => 18980 | oeffnungBesonders => 27140
  | aeussereBesichtigung => 2070 | werkzeuge => 2070
  | harnUntersuchung => 2420 | histologie => 3030 | histochemie => 6790 | operationspraeparat => 5420
  | blutfleckUhlenhut => 3900 | blutfleckOuchterlony => 5990 | blutfleckSonst => 2100 | blutfleckGruppe => 5420 | blutfleckMerkmal => 5990
  | entnahmeVene => 1220 | entnahmeKindUnterDrei => 2100 | entnahmeLeicheGrosseVene => 3030 | entnahmeZellen => 3630
  | blutArt => 3410 | blutgruppe => 2100 | blutUntergruppe => 2100 | blutFaktor => 2100 | blutAbsorption => 5990 | enzymmerkmal => 3630
  | serumgruppe => 3630 | ausscheider => 2100
  | leukozytenMerkmal => 3630 | leukozytenGewinnung => 3630
  | bakterienKultur => 3630 | bakterienSonst => 1830 | virologie => 7500 | virologiePassagen => 14950 | abdruck => 1390
  | roentgenAufnahme => 4390 | durchleuchtung => 2760 | biostatistik => 6790

end Arzt

/-- **§ 43 Abs 1 mit Abs 2:** Jede untersuchte Person und jeder Gegenstand gibt die volle Gebühr.

@key 10002337/p43/abs1
@key 10002337/p43/abs2/satz1 -/
def aerztlich (stichtag : Tag) (p : Arzt) (personen : Nat) : Option Nat := ab2024 stichtag (personen * p.cent)

/-- Zwei Untersuchungen lit b. -/
example : aerztlich (tagNr 2026 3 1) .koerperB 2 = some 11520 ∧ aerztlich (tagNr 2023 12 31) .koerperB 2 = none ∧
    aerztlich (tagNr 2024 1 1) .koerperE 1 = some 28330 := by decide

/-- **Lit d und e und Abs 1a** stehen mit dem Grundbetrag der Fassung 2021 im Gesetzestext; der Betrag ab 2024 ist er mit 45 bzw. 10 vH
Zuschlag (Abs 1a: Verordnung § 1 Abs 2). -/
theorem ab2024_verordnung : Arzt.koerperD.cent = mitZuschlag 11620 ∧ Arzt.koerperE.cent = mitZuschlag 19540 ∧ 11000 * 110 / 100 = 12100 := by decide

/-! ## Z 2: Leichenöffnung -/

/-- Die Posten, auf die Z 2 lit d das Eineinhalbfache anwendet. -/
def istOeffnung : Arzt → Bool
  | .oeffnungEinfach | .oeffnungBegruendet | .oeffnungBesonders => true
  | _ => false

/-- **§ 43 Abs 1 Z 2 lit a bis d:** Bei erschwerenden äußeren Umständen das Eineinhalbfache. `keinPosten`, wenn der Posten keine
Leichenöffnung ist.

@key 10002337/p43/abs1/z2/satz1
@key 10002337/p43/abs1/z2/litd -/
def leichenoeffnung (stichtag : Tag) (p : Arzt) (erschwerend : Wertung) : Gebuehr :=
  if stichtag < inkraftBetraege then .nichtErfasst
  else if !istOeffnung p then .keinPosten
  else match erschwerend with
    | .ja => .betrag (p.cent * 3 / 2)
    | .nein => .betrag p.cent
    | .offen => .offen

theorem gebag_leichenoeffnung_monoton (t : Tag) (p : Arzt) : Monoton (leichenoeffnung t p) := by
  apply flach_monoton
  by_cases h : t < inkraftBetraege
  · exact Or.inr (by simp [leichenoeffnung, h])
  cases h2 : istOeffnung p
  · exact Or.inr (by simp [leichenoeffnung, h, h2])
  · exact Or.inl (by simp [leichenoeffnung, h, h2])

/-- **§ 43 Abs 1 Z 2 lit e:** Nutzung externer Untersuchungsräume: 188,50 Euro, bei Veränderung der Leiche 261 Euro. Der Wortlaut nennt keine
Ausnahme; nach RL0000221 steht der vom Bund finanzierten Universität nichts zu. Das Modell folgt diesem Rechtssatz eines
Oberlandesgerichts (**Lesart**, `untersuchungsraum_universitaet`). -/
def untersuchungsraum (stichtag : Tag) (leicheVeraendert vomBundFinanzierteUniversitaet : Bool) : Option Nat :=
  if vomBundFinanzierteUniversitaet then ab2024 stichtag 0
  else ab2024 stichtag (if leicheVeraendert then 26100 else 18850)

/-- **Wo Rechtssatz und bloßer Wortlaut auseinandergehen:** Für die vom Bund finanzierte Universität gibt das Modell 0 statt 188,50 Euro. -/
theorem untersuchungsraum_universitaet :
    untersuchungsraum (tagNr 2026 3 1) false true = some 0 ∧ untersuchungsraum (tagNr 2026 3 1) false false = some 18850 := by decide

example : leichenoeffnung (tagNr 2026 3 1) .oeffnungEinfach .nein = .betrag 13560 ∧
    leichenoeffnung (tagNr 2026 3 1) .oeffnungEinfach .ja = .betrag 20340 ∧
    leichenoeffnung (tagNr 2026 3 1) .oeffnungEinfach .offen = .offen ∧ leichenoeffnung (tagNr 2026 3 1) .koerperB .offen = .keinPosten ∧
    leichenoeffnung (tagNr 2023 12 31) .oeffnungEinfach .offen = .nichtErfasst ∧
    untersuchungsraum (tagNr 2026 3 1) false false = some 18850 ∧ untersuchungsraum (tagNr 2026 3 1) true false = some 26100 ∧
    untersuchungsraum (tagNr 2026 3 1) true true = some 0 ∧ untersuchungsraum (tagNr 2023 12 31) true true = none := by decide

/-! ## Z 7 lit e und Z 12 lit c -/

/-- **§ 43 Abs 1 Z 7:** Blutentnahme; zwischen 20 und 6 Uhr gilt für lit a bis c das Doppelte, nicht für lit d. `none`, wenn der Posten keine
Entnahme ist.

@key 10002337/p43/abs1/z7 -/
def blutentnahme (stichtag : Tag) (p : Arzt) (nachts : Bool) : Option Nat :=
  match p with
  | .entnahmeVene | .entnahmeKindUnterDrei | .entnahmeLeicheGrosseVene => ab2024 stichtag (if nachts then 2 * p.cent else p.cent)
  | .entnahmeZellen => ab2024 stichtag p.cent
  | _ => none

/-- **§ 43 Abs 1 Z 12:** Röntgenaufnahmen (je Aufnahme) und Durchleuchtung, mit Kontrastmittel das Eineinhalbfache. -/
def roentgen (stichtag : Tag) (aufnahmen : Nat) (durchleuchtungen : Nat) (kontrastmittel : Bool) : Option Nat :=
  let basis := aufnahmen * Arzt.roentgenAufnahme.cent + durchleuchtungen * Arzt.durchleuchtung.cent
  ab2024 stichtag (if kontrastmittel then basis * 3 / 2 else basis)

example : blutentnahme (tagNr 2026 3 1) .entnahmeVene false = some 1220 ∧ blutentnahme (tagNr 2026 3 1) .entnahmeVene true = some 2440 ∧
    blutentnahme (tagNr 2026 3 1) .entnahmeZellen true = some 3630 ∧ blutentnahme (tagNr 2026 3 1) .virologie true = none ∧
    roentgen (tagNr 2026 3 1) 2 1 false = some 11540 ∧ roentgen (tagNr 2026 3 1) 2 1 true = some 17310 := by decide

/-! ## Z 5 lit e: Skelettteile -/

/-- **§ 43 Abs 1 Z 5 lit e:** 54,20 Euro bis zu drei Bruchstücken, für jedes weitere 5,80 Euro. `none` ohne Bruchstück.

@key 10002337/p43/abs1/z5/lite -/
def skelettteil (stichtag : Tag) (bruchstuecke : Nat) : Option Nat :=
  if bruchstuecke = 0 then none else ab2024 stichtag (5420 + (bruchstuecke - 3) * 580)

example : skelettteil (tagNr 2026 3 1) 3 = some 5420 ∧ skelettteil (tagNr 2026 3 1) 4 = some 6000 ∧ skelettteil (tagNr 2026 3 1) 0 = none := by
  decide

/-! ## Abs 1a: Abrechnung nach Zeit -/

/-- **§ 43 Abs 1a:** Statt lit d oder e je begonnene Stunde 121 Euro (110 Euro plus 10 vH). Nur für eine besonders zeitaufwändige
psychiatrische Untersuchung (`besondersZeitaufwaendig`) oder eine Unterbringungsbeurteilung, nie in Arbeits- und Sozialrechtssachen
(`keinPosten`).

@key 10002337/p43/abs1a -/
def nachZeit (stichtag : Tag) (v : Verfahrensart) (besondersZeitaufwaendig : Wertung) (unterbringungsBeurteilung : Bool) (minuten : Nat) :
    Gebuehr :=
  if stichtag < inkraftBetraege then .nichtErfasst
  else if v.arbeitsrechtssacheNach50Abs2 || v.sozialrechtssache then .keinPosten
  else if unterbringungsBeurteilung then .betrag ((minuten + 59) / 60 * 12100)
  else match besondersZeitaufwaendig with
    | .ja => .betrag ((minuten + 59) / 60 * 12100)
    | .nein => .keinPosten
    | .offen => .offen

theorem nachZeit_monoton (t : Tag) (v : Verfahrensart) (u : Bool) (m : Nat) : Monoton (fun w : Wertung => nachZeit t v w u m) := by
  apply flach_monoton
  by_cases h : t < inkraftBetraege
  · exact Or.inr (by simp [nachZeit, h])
  unfold nachZeit
  simp only [h, ite_false]
  split
  · exact Or.inr ⟨rfl, rfl⟩
  · split
    · exact Or.inr ⟨rfl, rfl⟩
    · exact Or.inl rfl

example : nachZeit (tagNr 2026 3 1) beispielZivil .ja false 121 = .betrag 36300 ∧
    nachZeit (tagNr 2026 3 1) beispielZivil .nein true 60 = .betrag (11000 * 110 / 100) ∧
    nachZeit (tagNr 2026 3 1) beispielZivil .offen false 121 = .offen ∧
    nachZeit (tagNr 2026 3 1) beispielZivil .nein false 121 = .keinPosten ∧
    nachZeit (tagNr 2026 3 1) { beispielZivil with sozialrechtssache := true } .offen false 121 = .keinPosten ∧
    nachZeit (tagNr 2026 3 1) { beispielZivil with arbeitsrechtssacheNach50Abs2 := true } .ja false 121 = .keinPosten ∧
    nachZeit (tagNr 2023 12 31) beispielZivil .ja false 121 = .nichtErfasst := by decide

/-- Ab der dritten begonnenen Stunde bringt die Abrechnung nach Zeit mehr als lit e, ab der zweiten mehr als lit d. -/
theorem zeit_gegen_tarif (m : Nat) : (Arzt.koerperE.cent < (m + 59) / 60 * 12100 ↔ 121 ≤ m) ∧
    (Arzt.koerperD.cent < (m + 59) / 60 * 12100 ↔ 61 ≤ m) := by
  show (28330 < (m + 59) / 60 * 12100 ↔ 121 ≤ m) ∧ (16850 < (m + 59) / 60 * 12100 ↔ 61 ≤ m)
  omega

example : Arzt.koerperE.cent < (121 + 59) / 60 * 12100 := (zeit_gegen_tarif 121).1.mpr (by decide)

/-! ## § 44: Anthropologen -/

/-- Die Posten des § 44. -/
inductive Anthropologie where
  | morphologie | haar | geschmack | gaumenfalten | wirbelsaeule | nebenhoehlen | daktyloskopie | biostatistik
  deriving DecidableEq, Repr

namespace Anthropologie

/-- Der Betrag nach der Verordnung von 2007 in Cent. -/
def grund : Anthropologie → Nat
  | morphologie => 8810 | haar => 1900 | geschmack => 1700 | gaumenfalten => 3740 | wirbelsaeule => 8630 | nebenhoehlen => 8630
  | daktyloskopie => 1520 | biostatistik => 4680

/-- Der Betrag ab 1. 1. 2024 in Cent. -/
def cent : Anthropologie → Nat
  | morphologie => 12770 | haar => 2760 | geschmack => 2470 | gaumenfalten => 5420 | wirbelsaeule => 12510 | nebenhoehlen => 12510
  | daktyloskopie => 2200 | biostatistik => 6790

theorem gebag_cent_eq (p : Anthropologie) : p.cent = mitZuschlag p.grund := by cases p <;> decide

end Anthropologie

/-- **§ 44:** Für jede untersuchte Person; bei Z 7 (Abdrücke) ist `anzahl` die Zahl der Abdrücke.

@key 10002337/p44 -/
def anthropologie (stichtag : Tag) (p : Anthropologie) (anzahl : Nat) : Option Nat := ab2024 stichtag (anzahl * p.cent)

example : anthropologie (tagNr 2026 3 1) .morphologie 2 = some 25540 ∧ anthropologie (tagNr 2026 3 1) .daktyloskopie 10 = some 22000 := by decide

/-! ## § 45: Dentisten -/

/-- Die Posten des § 45. -/
inductive Dentist where
  | mundEinfach | mundBegruendet | mundNachAbnahme | technikEinfach | technikBegruendet | material
  deriving DecidableEq, Repr

namespace Dentist

/-- Der Betrag nach der Verordnung von 2007 in Cent. -/
def grund : Dentist → Nat
  | mundEinfach => 1520 | mundBegruendet => 3030 | mundNachAbnahme => 5100 | technikEinfach => 1160 | technikBegruendet => 3970
  | material => 5250

/-- Der Betrag ab 1. 1. 2024 in Cent. -/
def cent : Dentist → Nat
  | mundEinfach => 2200 | mundBegruendet => 4390 | mundNachAbnahme => 7400 | technikEinfach => 1680 | technikBegruendet => 5760
  | material => 7610

theorem gebag_cent_eq (p : Dentist) : p.cent = mitZuschlag p.grund := by cases p <;> decide

end Dentist

/-- **§ 45:** Gebühr für Befund und Gutachten.

@key 10002337/p45 -/
def dentist (stichtag : Tag) (p : Dentist) : Option Nat := ab2024 stichtag p.cent

example : dentist (tagNr 2026 3 1) .mundEinfach = some 2200 ∧ dentist (tagNr 2026 3 1) .material = some 7610 ∧
    dentist (tagNr 2023 12 31) .material = none := by decide

end AustrianLawLean.GebAG.TarifAerzte
