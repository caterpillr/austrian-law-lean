import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.DatumOrdnung

/-!
# Tiroler Wohnbauförderungsgesetz 1991: Voraussetzungen der Förderung, Kredit, Stundung, Neufestlegung (§§ 6, 23, 31, 32 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 28. Dezember 2026:
§ 6 (`LTI40051021`, in Kraft seit 1. September 2024), § 23 (`LTI40045115`), § 31 (`LTI40033776`, seit 1. Juli 2012),
§ 32 (`LTI40040208`, seit 1. Oktober 2017). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 6 Abs 3 lit b:** „zum Zeitpunkt der Einbringung des Förderungsansuchens die Erteilung der Baubewilligung länger als 20 Jahre
  zurückliegt; dies gilt nicht bei Maßnahmen nach § 2 Abs. 8 lit. c bis i“.
* **§ 6 Abs 5 lit c Z 1:** „die Laufzeit mindestens 20 Jahre, bei der Gewährung einer Förderung für die Errichtung oder den Ersterwerb eines
  Eigenheimes oder einer Wohnung durch natürliche Personen und bei der Gewährung einer Förderung für Vorhaben der Wohnhaussanierung
  mindestens zehn Jahre beträgt; dies gilt nicht für zinsenlose Kredite“.
* **§ 6 Abs 5 lit c Z 3:** „der Sollzinssatz höchstens 1,75 Prozentpunkte über dem 3-Monats-Euribor oder einem an dessen Stelle tretenden
  Wert, kaufmännisch gerundet auf die zweite Dezimalstelle (Nachkommastelle), liegt“.
* **§ 23 Abs 4:** „Das Land Tirol kann im Fall der Kündigung die Verzinsung der zugezählten Kreditbeträge vom Eintritt des Kündigungsgrundes
  an mit dem nach § 6 Abs. 5 lit. c Z 3 höchstzulässigen Zinssatz verlangen, wobei § 6 Abs. 5 lit. c Z 4 sinngemäß gilt.“
* **§ 31 Abs 1 (Auszug):** „Das Land Tirol kann zur Vermeidung sozialer Härten oder für die Dauer einer außerordentlichen wirtschaftlichen
  Belastung eines Förderungswerbers ohne Verrechnung von Verzugszinsen Rückzahlungsraten eines Förderungskredits stunden“.
* **§ 32 Abs 1 (Auszug):** „Dabei darf jedoch die Gesamtlaufzeit nicht auf weniger als 20 Jahre verkürzt und ein jährlicher Zinssatz von
  6 v. H. nicht überschritten werden.“
* **§ 32 Abs 3 Satz 2:** „Dabei dürfen die neu festgelegten Annuitätenzuschüsse 50 v.H. der ursprünglich gewährten nicht unterschreiten.“

## Geltungsbeginn

Die Funktionen, die einen Stichtag nehmen, antworten vor dem Beginn der zitierten Fassung mit `none`; `teilbetrag` und
`anpassungstermin` nehmen keinen. Welche Fassung des § 6 für ein vor dem
1. September 2024 eingebrachtes Ansuchen gilt, sagt der Text nicht; das Modell stellt auf den Tag der Beurteilung ab (**Lesart**).

Bis 31. August 2024 verlangte § 6 Abs 5 lit b einen Fixzinssatz über mindestens zehn statt fünf Jahre (RIS, Fassung vom 31. August 2024);
geändert mit LGBl. Nr. 52/2024, Art. I Z 4. Art. II nennt nur das Inkrafttreten, eine Übergangsbestimmung gibt es nicht. §§ 31 und 32 wurden
in den früheren Fassungen (Stichtage 30. Juni 2012 und 30. September 2017) nur sprachlich bzw. in einer Fundstelle geändert.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (RIS): VwGH ‚Wohnbauförderungsgesetz Tirol Eigenmittelersatzdarlehen‘ und ‚Eigenmittelersatzdarlehen Tirol‘ (drei
Treffer, keiner zum TWFG 1991), Justiz ‚Eigenmittelersatzdarlehen‘ (21 Treffer, die zehn neuesten gelesen) und ‚Wohnbauförderung Tirol
Veräußerungsverbot‘ (sechs Treffer, alle gelesen), VwGH und LVwG ‚Wohnbauförderungsbeirat‘ (kein Treffer). Die Volltexte sind nach den
Suchworten durchgesehen; keiner wendet eine der hier modellierten Bestimmungen an.
Norm-Abfragen ‚TWFG 1991 §6‘, ‚§12‘, ‚§45‘ und ‚WohnbauförderungsG Tir 1991‘ (VwGH, Justiz): kein Treffer. Volltext VwGH ‚Tiroler
Wohnbauförderungsgesetz 1991‘: neun Treffer, keiner legt eine der hier modellierten Bestimmungen aus. Nach VwGH 9. Juni 1994, 94/06/0100
(Beschluss), werden Förderungen nach diesem Gesetz nicht in der Hoheitsverwaltung gewährt.

## Lesarten

* **„darf nur gewährt werden, wenn“** (§ 6 Abs 1, 3, 4, 5) nennt notwendige Bedingungen: Fehlt eine, ist das Ergebnis `nein`; `ja` heißt
  nur, dass die genannten Bedingungen erfüllt sind, nicht, dass gefördert wird (Abs 6 erlaubt weitere).
* **„länger als 20 Jahre zurückliegt“:** Am 20. Jahrestag der Baubewilligung ist die Bedingung noch nicht erfüllt (§ 902 Abs 2 ABGB analog). Gegenlesart: schon am Jahrestag.
* **Kaufmännisch gerundet:** die Hälfte vom Nullpunkt weg, auch bei negativem Euribor.
* **Die Ausnahme für zinsenlose Kredite** („dies gilt nicht für zinsenlose Kredite“) steht in Z 1. Ob die Z 2 bis 4 für einen Kredit ohne
  Zinsen gelten, sagt der Text nicht; erfüllt er sie nicht, ist das Ergebnis `none`.
* **§ 32 „nicht auf weniger als 20 Jahre verkürzt“:** Verboten ist die Verkürzung unter die Grenze; eine schon kürzere Laufzeit, die nicht
  weiter verkürzt wird, verstößt nicht.
* **§ 31:** „kann“ gibt eine Befugnis zu den zwei genannten Zwecken; ein Anspruch des Förderungswerbers folgt daraus nicht.

## Befunde

* **Ein Fixzinskredit und ein Bausparkredit haben keinen Zinsdeckel** (`fixzins_ohne_deckel`, `bauspar_nur_aufteilung`): Die Grenze von 1,75
  Prozentpunkten über dem Euribor steht nur in lit c, lit b verlangt Z 3 nicht, lit a nur Z 5.

## Nicht modelliert

* § 6 Abs 1 lit a bis c, Abs 3 lit a und c sind Wertungen (Angemessenheit, Gestaltung, Wirtschaftlichkeit); Abs 2 (Vergabe- und
  Vorschlagsrecht der Gebietskörperschaft, „kann“) und Abs 6 (weitere Voraussetzungen).
* Die Bankarbeitstage zu Z 4 und der Euribor selbst: Der Wert ist Eingabe.
* Die Verordnungen nach § 32.

* @nicht-modelliert 20000205/p6/abs2: Die Förderung „kann“ von einem Vergabe- oder Vorschlagsrecht abhängig gemacht werden; Ermessen.
* @nicht-modelliert 20000205/p6/abs6: weitere Voraussetzungen „kann“ das Land verlangen; ihr Inhalt steht nicht im Gesetz.
* @nicht-modelliert 20000205/p31/abs2: Bemessung der Raten „unter Bedachtnahme“ auf Einkommen und Belastung; Ermessen ohne Maß.
* @nicht-modelliert 20000205/p32/abs4: Angleichung an dieses Gesetz „möglichst“; Zielvorgabe an die Verordnung ohne prüfbare Grenze.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 23 Abs 3 und 4, 31, 32 TWFG 1991 | `kreditZulaessig`, `fixzins_ohne_deckel`, `hoechstsatz_negativer_euribor`

namespace AustrianLawLean.TirWFG.Kreditbedingungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der geltenden Fassung des § 6 (`LTI40051021`). -/
def fassung6 : Datum := ⟨2024, 9, 1⟩

/-- Beginn der geltenden Fassung des § 31 (`LTI40033776`). -/
def fassung31 : Datum := ⟨2012, 7, 1⟩

/-- Beginn der geltenden Fassung des § 32 (`LTI40040208`). -/
def fassung32 : Datum := ⟨2017, 10, 1⟩

/-- `some x` ab dem Beginn der Fassung, davor `none`. -/
def ab {α : Type} (beginn stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag beginn then none else some x

/-! ## § 6: Errichtung, Ersterwerb, Sanierung -/

/-- Ein Vorhaben der Errichtung oder des Ersterwerbs (Abs 1). -/
structure Neubau where
  verdichtet : Bool
  /-- Mehr als zwei Wohnungen oder Gesamtanlage (lit c). -/
  mehrAlsZweiOderGesamtanlage : Bool
  preisAngemessen : Wertung := .offen
  gestaltungZeitgemaess : Wertung := .offen
  architekturQualitaetsvoll : Wertung := .offen

/-- § 6 Abs 1: Sind die Bedingungen der lit a bis c erfüllt? lit a gilt nur bei verdichteter Bauweise, lit c nur bei mehr als zwei Wohnungen
    oder Gesamtanlagen.
    @key 20000205/p6/abs1 -/
def neubauBedingungen (stichtag : Datum) (n : Neubau) : Option Wertung :=
  ab fassung6 stichtag <|
    Wertung.und (if n.verdichtet then n.preisAngemessen else .ja)
      (Wertung.und n.gestaltungZeitgemaess (if n.mehrAlsZweiOderGesamtanlage then n.architekturQualitaetsvoll else .ja))

/-- Ein Sanierungsvorhaben (Abs 3). -/
structure Sanierung where
  baubewilligtAm : Datum
  ansuchenAm : Datum
  /-- Maßnahme nach § 2 Abs 8 lit c bis i (dann gilt die Wartezeit der lit b nicht). -/
  massnahmeLitCbisI : Bool
  /-- Zentralheizung wird errichtet oder umgestaltet. -/
  zentralheizungNeu : Bool
  angeschlosseneWohnungen : Nat
  /-- Geräte zur Erfassung des Heizwärmebedarfes je Wohnung. -/
  erfassungsgeraete : Bool
  /-- Wohnhaus oder Wohnheim (nur dafür gilt lit e). -/
  wohnhausOderHeim : Bool
  erheblicherKostenaufwand : Bool
  kostenAngemessen : Wertung := .offen
  wirtschaftlichVertretbar : Wertung := .offen
  zeitgemaesseAusstattungDanach : Wertung := .offen

/-- § 6 Abs 3 lit b: Liegt die Baubewilligung beim Ansuchen länger als 20 Jahre zurück, oder ist die Maßnahme ausgenommen?
    @key 20000205/p6/abs3 -/
def alterErfuellt (s : Sanierung) : Bool :=
  s.massnahmeLitCbisI || Datum.lt (Datum.plusJahre s.baubewilligtAm 20) s.ansuchenAm

/-- § 6 Abs 3 lit d: Die Geräte sind nur bei neuer oder umgestalteter Zentralheizung mit mindestens zwei Wohnungen nötig. -/
def heizungErfuellt (s : Sanierung) : Bool :=
  !(s.zentralheizungNeu && decide (2 ≤ s.angeschlosseneWohnungen)) || s.erfassungsgeraete

/-- § 6 Abs 3: Sind die Bedingungen der lit a bis e erfüllt?
    @key 20000205/p6/abs3 -/
def sanierungBedingungen (stichtag : Datum) (s : Sanierung) : Option Wertung :=
  ab fassung6 stichtag <|
    Wertung.und (Wertung.ofBool (alterErfuellt s && heizungErfuellt s))
      (Wertung.und s.kostenAngemessen
        (Wertung.und s.wirtschaftlichVertretbar
          (if s.wohnhausOderHeim && s.erheblicherKostenaufwand then s.zeitgemaesseAusstattungDanach else .ja)))

/-! ## § 6 Abs 5: der hypothekarisch gesicherte Kredit -/

/-- Kaufmännisches Runden von Tausendstel-Prozent auf zwei Dezimalstellen (Ergebnis wieder in Tausendstel). -/
def aufHundertstel (t : Int) : Int :=
  if 0 ≤ t then (t + 5) / 10 * 10 else -(((-t) + 5) / 10 * 10)

/-- § 6 Abs 5 lit c Z 3: Höchstzulässiger Sollzinssatz in Tausendstel-Prozent zum 3-Monats-Euribor (Tausendstel-Prozent).
    @key 20000205/p6/abs5 -/
def hoechstsatz (euriborTausendstel : Int) : Int := aufHundertstel euriborTausendstel + 1750

/-- Art des Kredits (lit a bis c). -/
inductive Kreditart where
  /-- lit a: Bausparkasse oder Wohnbauinvestitionsbank. -/
  | bausparOderWbib
  /-- lit b: Fixzinssatz über die genannte Zahl von Monaten. -/
  | fixzins (fixMonate : Nat)
  /-- lit c: sonstiger Kredit, hier mit Sollzins und Euribor in Tausendstel-Prozent. -/
  | sonstig (sollzins euribor : Int)
  deriving Repr

/-- Der Kredit und das geförderte Vorhaben. -/
structure Kredit where
  art : Kreditart
  laufzeitMonate : Nat
  zinsenlos : Bool
  zinsenDekursiv : Bool
  /-- Z 4: Anpassung je zum 1. Jänner, 1. April, 1. Juli und 1. Oktober nach dem Euribor vereinbart. -/
  anpassungVereinbart : Bool
  /-- Z 1 zweiter Fall: Errichtung oder Ersterwerb eines Eigenheimes oder einer Wohnung durch natürliche Personen, oder Wohnhaussanierung. -/
  zehnJahreGenuegen : Bool
  /-- Z 5: Förderung für die Errichtung von Eigentumswohnungen. -/
  errichtungEigentumswohnungen : Bool
  /-- Z 5: Kreditgeber stimmt der Aufteilung des Pfandrechts auf die Anteile zu. -/
  pfandaufteilungZugestimmt : Bool

/-- Z 1: Laufzeit; bei zinsenlosen Krediten nicht geprüft. -/
def z1 (k : Kredit) : Bool :=
  k.zinsenlos || decide ((if k.zehnJahreGenuegen then 120 else 240) ≤ k.laufzeitMonate)

/-- Z 5: nur bei Errichtung von Eigentumswohnungen. -/
def z5 (k : Kredit) : Bool := !k.errichtungEigentumswohnungen || k.pfandaufteilungZugestimmt

/-- § 6 Abs 5: Erfüllt der Kredit eine der lit a bis c? `none`, wo das Modell nicht entscheidet: beim Fixzins unter fünf Jahren (er erfüllt
    lit b nicht; verfehlt er Z 1 oder Z 2, ist es `false`, sonst hängt lit c von seinem Sollzins ab, dann als `sonstig` angeben) und beim zinsenlosen Kredit, der die
    Z 2 bis 4 nicht alle erfüllt (ob sie ohne Zinsen gelten, ist offen).
    @key 20000205/p6/abs5 -/
def kreditZulaessig (stichtag : Datum) (k : Kredit) : Option Bool :=
  if Datum.lt stichtag fassung6 then none
  else if !z5 k then some false
  else
    match k.art with
    | .bausparOderWbib => some true
    | .fixzins m =>
      if m < 60 then (if !k.zinsenlos && !(z1 k && k.zinsenDekursiv) then some false else none) else some (z1 k && k.zinsenDekursiv)
    | .sonstig s e =>
      let z2bis4 := k.zinsenDekursiv && decide (s ≤ hoechstsatz e) && k.anpassungVereinbart
      if k.zinsenlos then (if z2bis4 then some true else none) else some (z1 k && z2bis4)

/-- § 6 Abs 4: Ohne gesicherte Finanzierung darf nicht gefördert werden.
    @key 20000205/p6/abs4 -/
def abs4Erfuellt (stichtag : Datum) (finanzierungGesichert : Bool) : Option Bool := ab fassung6 stichtag finanzierungGesichert

/-! ## § 23 Abs 3 und 4: Teilkündigung und Zins nach der Kündigung -/

/-- § 23 Abs 3: Der Kündigung unterliegt nur der Teil des Kredits, der nach dem Berechnungsschlüssel (§ 2 Abs 14) auf die Wohnung entfällt.
    `none` bei unmöglichem Schlüssel.
    @key 20000205/p23/abs3 -/
def teilbetrag (kreditCent anteil gesamt : Nat) : Option Rat :=
  if gesamt = 0 || gesamt < anteil then none else some ((kreditCent : Rat) * anteil / gesamt)

/-- § 23 Abs 4: Höchster Zinssatz, den das Land ab dem Eintritt des Kündigungsgrundes verlangen kann (Tausendstel-Prozent).
    @key 20000205/p23/abs4 -/
def zinsNachKuendigungHoechstens (stichtag : Datum) (euriborTausendstel : Int) : Option Int :=
  ab ⟨2021, 1, 1⟩ stichtag (hoechstsatz euriborTausendstel)

/-- § 6 Abs 5 lit c Z 4 (sinngemäß nach § 23 Abs 4): Ist der Tag ein Anpassungstermin? -/
def anpassungstermin (d : Datum) : Bool :=
  decide (d.tag = 1) && (decide (d.monat = 1) || decide (d.monat = 4) || decide (d.monat = 7) || decide (d.monat = 10))

/-! ## §§ 31 und 32 -/

/-- § 31 Abs 1: Ist eine Stundung, Ratenzahlung oder ein Erlass von Verzugszinsen nach einem der zwei Zwecke gedeckt?
    @key 20000205/p31/abs1 -/
def erleichterungGedeckt (stichtag : Datum) (sozialeHaerte ausserordentlicheBelastung : Wertung) : Option Wertung :=
  ab fassung31 stichtag (Wertung.oder sozialeHaerte ausserordentlicheBelastung)

/-- Die Grenzen der Verordnung nach § 32 Abs 1 (Förderungskredit: `false`) und Abs 2 (Eigenmittelersatzdarlehen: `true`). Zinssatz in
    Tausendstel-Prozent, Laufzeiten in Monaten.
    @key 20000205/p32/abs1
    @key 20000205/p32/abs2 -/
def neufestlegungInGrenzen (stichtag : Datum) (eigenmittelersatz : Bool) (alteLaufzeit neueLaufzeit : Nat) (zinsTausendstel : Int) :
    Option Bool :=
  let mindest := if eigenmittelersatz then 120 else 240
  ab fassung32 stichtag
    (!(decide (neueLaufzeit < alteLaufzeit) && decide (neueLaufzeit < mindest)) && decide (zinsTausendstel ≤ 6000))

/-- § 32 Abs 3: Der neue Annuitätenzuschuss unterschreitet die Hälfte des ursprünglichen nicht.
    @key 20000205/p32/abs3 -/
def zuschussNeuInGrenzen (stichtag : Datum) (urspruenglichCent neuCent : Nat) : Option Bool :=
  ab fassung32 stichtag (decide (urspruenglichCent ≤ 2 * neuCent))

/-! ## Beispiele und Sätze -/

def heute2026 : Datum := ⟨2026, 12, 28⟩

/-- Muster: variabler Kredit zum Euribor 2,100 % mit 3,850 % Sollzins, 20 Jahre, Errichtung von Eigentumswohnungen. -/
def musterKredit : Kredit :=
  { art := .sonstig 3850 2100, laufzeitMonate := 240, zinsenlos := false, zinsenDekursiv := true, anpassungVereinbart := true,
    zehnJahreGenuegen := false, errichtungEigentumswohnungen := true, pfandaufteilungZugestimmt := true }

/-- Am Höchstsatz zulässig, ein Tausendstel darüber nicht. -/
theorem sollzins_grenze :
    kreditZulaessig heute2026 musterKredit = some true ∧
    kreditZulaessig heute2026 { musterKredit with art := .sonstig 3851 2100 } = some false := by decide

/-- 20 Jahre Laufzeit nötig, ein Monat weniger reicht nur im zweiten Fall der Z 1 oder ohne Zinsen. -/
theorem laufzeit_grenze :
    kreditZulaessig heute2026 { musterKredit with laufzeitMonate := 239 } = some false ∧
    kreditZulaessig heute2026 { musterKredit with laufzeitMonate := 239, zehnJahreGenuegen := true } = some true ∧
    kreditZulaessig heute2026 { musterKredit with laufzeitMonate := 119, zehnJahreGenuegen := true } = some false ∧
    kreditZulaessig heute2026 { musterKredit with laufzeitMonate := 120, zehnJahreGenuegen := true } = some true ∧
    kreditZulaessig heute2026 { musterKredit with laufzeitMonate := 12, zinsenlos := true } = some true ∧
    kreditZulaessig heute2026 { musterKredit with zinsenlos := true, anpassungVereinbart := false } = none := by decide

/-- Ohne Zustimmung zur Pfandaufteilung, ohne Anpassungsvereinbarung oder mit antizipativen Zinsen scheitert der Kredit. -/
theorem weitere_bedingungen :
    kreditZulaessig heute2026 { musterKredit with pfandaufteilungZugestimmt := false } = some false ∧
    kreditZulaessig heute2026 { musterKredit with pfandaufteilungZugestimmt := false, errichtungEigentumswohnungen := false } = some true ∧
    kreditZulaessig heute2026 { musterKredit with anpassungVereinbart := false } = some false ∧
    kreditZulaessig heute2026 { musterKredit with zinsenDekursiv := false } = some false ∧
    kreditZulaessig ⟨2024, 8, 31⟩ musterKredit = none := by decide

/-- Beim Fixzinskredit über mindestens fünf Jahre prüft das Gesetz keine Zinshöhe; unter fünf Jahren gibt das Modell keine Antwort. -/
theorem fixzins_ohne_deckel :
    kreditZulaessig heute2026 { musterKredit with art := .fixzins 60, anpassungVereinbart := false } = some true ∧
    kreditZulaessig heute2026 { musterKredit with art := .fixzins 59 } = none := by decide

/-- Beim Bauspar- oder WBIB-Kredit prüft das Gesetz nur die Pfandaufteilung. -/
theorem bauspar_nur_aufteilung (k : Kredit) (h : k.art = .bausparOderWbib) :
    kreditZulaessig heute2026 k = some (z5 k) := by
  have hd : Datum.lt heute2026 fassung6 = false := by decide
  cases hz : z5 k <;> simp [kreditZulaessig, h, hd, hz]

example : kreditZulaessig heute2026 { musterKredit with art := .bausparOderWbib, laufzeitMonate := 1 } = some true := by decide

/-- Runden auf Hundertstel und Höchstsatz, auch unter null. -/
theorem hoechstsatz_negativer_euribor :
    hoechstsatz 2104 = 3850 ∧ hoechstsatz 2105 = 3860 ∧ hoechstsatz (-504) = 1250 ∧ hoechstsatz (-505) = 1240 := by decide

theorem hoechstsatz_monoton (a b : Int) (h : a ≤ b) : hoechstsatz a ≤ hoechstsatz b := by
  unfold hoechstsatz aufHundertstel
  split <;> split <;> omega

example : hoechstsatz 2000 ≤ hoechstsatz 3000 := hoechstsatz_monoton _ _ (by decide)

/-- Sanierung: am 20. Jahrestag noch zu früh, am Tag danach nicht mehr; ausgenommene Maßnahmen sofort. -/
def musterSanierung : Sanierung :=
  { baubewilligtAm := ⟨2000, 5, 4⟩, ansuchenAm := ⟨2020, 5, 5⟩, massnahmeLitCbisI := false, zentralheizungNeu := true,
    angeschlosseneWohnungen := 2, erfassungsgeraete := true, wohnhausOderHeim := true, erheblicherKostenaufwand := true,
    kostenAngemessen := .ja, wirtschaftlichVertretbar := .ja, zeitgemaesseAusstattungDanach := .ja }

theorem sanierung_grenzen :
    sanierungBedingungen heute2026 musterSanierung = some .ja ∧
    sanierungBedingungen heute2026 { musterSanierung with ansuchenAm := ⟨2020, 5, 4⟩ } = some .nein ∧
    sanierungBedingungen heute2026 { musterSanierung with ansuchenAm := ⟨2001, 1, 1⟩, massnahmeLitCbisI := true } = some .ja ∧
    sanierungBedingungen heute2026 { musterSanierung with erfassungsgeraete := false } = some .nein ∧
    sanierungBedingungen heute2026 { musterSanierung with erfassungsgeraete := false, angeschlosseneWohnungen := 1 } = some .ja ∧
    sanierungBedingungen heute2026 { musterSanierung with zeitgemaesseAusstattungDanach := .nein } = some .nein ∧
    sanierungBedingungen heute2026
      { musterSanierung with zeitgemaesseAusstattungDanach := .nein, erheblicherKostenaufwand := false } = some .ja ∧
    sanierungBedingungen heute2026 { musterSanierung with wirtschaftlichVertretbar := .offen } = some .offen := by decide

theorem neubau_grenzen :
    neubauBedingungen heute2026
      { verdichtet := false, mehrAlsZweiOderGesamtanlage := false, preisAngemessen := .nein, gestaltungZeitgemaess := .ja,
        architekturQualitaetsvoll := .nein } = some .ja ∧
    neubauBedingungen heute2026
      { verdichtet := true, mehrAlsZweiOderGesamtanlage := false, preisAngemessen := .nein, gestaltungZeitgemaess := .ja } = some .nein ∧
    neubauBedingungen heute2026
      { verdichtet := false, mehrAlsZweiOderGesamtanlage := true, gestaltungZeitgemaess := .ja } = some .offen := by decide

theorem teilkuendigung_und_termine :
    teilbetrag 10000000 25 100 = some 2500000 ∧ teilbetrag 100 101 100 = none ∧
    anpassungstermin ⟨2026, 4, 1⟩ = true ∧ anpassungstermin ⟨2026, 4, 2⟩ = false ∧ anpassungstermin ⟨2026, 3, 1⟩ = false ∧
    zinsNachKuendigungHoechstens heute2026 2100 = some 3850 ∧ abs4Erfuellt heute2026 false = some false := by decide +kernel

/-- § 32: 20 Jahre (Eigenmittelersatzdarlehen 10) als Untergrenze der Verkürzung und 6 % als Obergrenze. -/
theorem neufestlegung_grenzen :
    neufestlegungInGrenzen heute2026 false 300 240 6000 = some true ∧
    neufestlegungInGrenzen heute2026 false 300 239 6000 = some false ∧
    neufestlegungInGrenzen heute2026 true 300 120 6000 = some true ∧
    neufestlegungInGrenzen heute2026 true 300 119 6000 = some false ∧
    neufestlegungInGrenzen heute2026 false 180 180 6000 = some true ∧
    neufestlegungInGrenzen heute2026 false 300 300 6001 = some false ∧
    zuschussNeuInGrenzen heute2026 1000 500 = some true ∧ zuschussNeuInGrenzen heute2026 1000 499 = some false := by decide

theorem erleichterung_ein_zweck_genuegt :
    erleichterungGedeckt heute2026 .ja .nein = some .ja ∧ erleichterungGedeckt heute2026 .nein .nein = some .nein ∧
    erleichterungGedeckt heute2026 .offen .nein = some .offen := by decide

end AustrianLawLean.TirWFG.Kreditbedingungen
