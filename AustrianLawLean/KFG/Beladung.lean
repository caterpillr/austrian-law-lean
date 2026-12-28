import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ladung: Gewicht, Überstand, Sicherung, Abwiegen (§§ 101, 101a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 101 (`NOR40279594`), § 101a (`NOR40190185`), § 101b (`NOR40213202`).

* **Überstand:** Die Ladung darf das Fahrzeug insgesamt um höchstens ein Viertel seiner Länge verlängern. Auto und Anhänger zählen dabei je für sich. Ragt sie vorne oder hinten mehr als 1 m hinaus, muss das gut erkennbar gemacht sein.
* **Gewicht, Breite, Höhe:** Höchstgewicht, Achslasten und Fahrzeugbreite dürfen nicht überschritten werden, bei Auto und Anhänger je für sich und beim Gewicht auch zusammen. Mit Ladung darf das Fahrzeug höchstens 4 m hoch sein.
* **Sichern:** Alles, was den Laderaum verlassen oder jemanden gefährden kann, muss gesichert sein. Das gilt auch für Tiere. Die Sicherung muss auch eine Vollbremsung aushalten.
* **Wer haftet:** Lenker, Zulassungsbesitzer und wer die Beladung vor Ort bestimmt, nebeneinander.
* **Abwiegen:** Auf Verlangen der Polizei muss man zu einer Waage fahren, wenn sie höchstens 10 km vom Weg entfernt ist. Wer sich weigert, gilt als überladen.
* **Seit wann:** § 101 gilt in dieser Fassung seit 30. Juli 2026, § 101a seit 7. Mai 2017. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze). VwGH: `KFG 1967 §101 Abs1 lite` 9 Treffer, `§101 Abs1a` 11, `§101 Abs5` 8, `§101 Abs7` 16, `§101a` und `§101b` keine. OGH: `§101` 4. VfGH: `§101` 2. Alle diese Treffer sind gelesen, die übrigen des VwGH zu § 101 (281 insgesamt) nicht.

* **VwGH Ra 2020/02/0212, 19. 3. 2021** (`ECLI:AT:VWGH:2021:RA2020020212.L01`): »jegliche Ladung« ist zu sichern, außer sie kann den Laderaum nicht verlassen und gefährdet weder den Betrieb noch jemanden. Auch Tiere sind Ladung.
* **VwGH Ra 2018/02/0001, 4. 4. 2018** (`ECLI:AT:VWGH:2018:RA2018020001.L02`): »Auch eine Vollbremsung gehört zum "normalen Fahrbetrieb"«.
* **VwGH 2012/02/0181, 28. 3. 2014** (`ECLI:AT:VWGH:2014:2012020181.X01`): Anordnungsbefugt ist, wer die Beladung vornimmt, ihren Ablauf gestaltet und damit vor allem die Menge bestimmt. Allgemeine Anweisungen ohne Einfluss vor Ort genügen dafür nicht (87/03/0280, 19. 10. 1988).
* **VwGH Ra 2025/02/0076, 27. 5. 2025** (`ECLI:AT:VWGH:2025:RA2025020076.L01`): Ein Anordnungsbefugter »enthebt den Lenker und den Zulassungsbesitzer« nicht von ihren eigenen Pflichten.
* **VwGH 85/18/0068, 8. 7. 1988** (`ECLI:AT:VWGH:1988:1985180068.X02`): Das Gewicht ist für Auto und Anhänger »jeweils gesondert« einzuhalten. Dass auch die Summe zählt, steht heute ausdrücklich in Abs 1 lit a. Nach 87/03/0280 (`.X03`) durfte damals niemand als Anordnungsbefugter wegen Überladung des ganzen Zuges bestraft werden.
* **VwGH 92/03/0019, 22. 4. 1992** (`ECLI:AT:VWGH:1992:1992030019.X01`): Man muss auch dann zur Waage fahren, wenn sie in der Gegenrichtung liegt.
* **VwGH 97/03/0149, 5. 11. 1997** (`ECLI:AT:VWGH:1997:1997030149.X01`): Wer sein Fahrtziel schon erreicht hat, muss nicht mehr zu einer Waage fahren.
* **VwGH 92/11/0225, 12. 1. 1993** (`ECLI:AT:VWGH:1993:1992110225.X01`): Liegt das gemessene Gewicht nur im Rahmen des möglichen Messfehlers über der Grenze, muss der Zulassungsbesitzer das Wiegen nicht zahlen.

## Zweifel

* **Langholz, Geräte an Traktoren, Autotransporte (Abs 2):** Wie weit sie Länge, Breite und Höhe überschreiten dürfen, steht in einer Verordnung (KDV). Ergebnis `offen`. Mehr Gewicht erlaubt Abs 2 bei ihnen nicht. Das geht nur bei anderen Transporten in Ausnahmefällen, etwa bei unteilbaren Gütern; auch dort ist das Ergebnis `offen`.
* **Laderaum ganz voll:** Abs 1 lit e Satz 4 nennt das ausreichend, wenn die Wände fest genug sind. Ob das auch gilt, wenn die Ladung trotzdem jemanden gefährdet, ist `offen`.
* **Letzter Tag der Bewilligung:** Ob „für die Dauer eines Jahres“ am gleichnamigen Tag des nächsten Jahres noch gilt oder am Tag davor endet, sagt das Gesetz nicht. Dieser eine Tag ist `offen` (`hoechstensEinJahr`, auch für § 104 Abs 9).
* **Drei Monate für die Entscheidung:** Sie zählen vom Tag des Einlangens an, der gleichnamige Tag zählt mit. Verlängerungen wegen Sonn- und Feiertagen sind nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 10011384/p101/abs1/lite/satz3: Beispiele für Sicherungsmittel.
* @nicht-modelliert 10011384/p101/abs1/lite/satz5: Verordnung über mangelhafte Sicherung.
* @nicht-modelliert 10011384/p101/abs1/lite/satz6: Mängelgruppen und Formblatt.
* @nicht-modelliert 10011384/p101/abs1b: Öffnen von Firmenplomben durch die Polizei.
* @nicht-modelliert 10011384/p101/abs5/s1/satz1: Höchstgeschwindigkeit in der Bewilligung.
* @nicht-modelliert 10011384/p101/abs5/s1/satz2: Auflagen in der Bewilligung.
* @nicht-modelliert 10011384/p101/abs5/s1/satz3: Verweis auf §§ 36, 39 und 40.
* @nicht-modelliert 10011384/p101/abs6: Verordnung zu Abs 2.
* @nicht-modelliert 10011384/p101/abs7/satz4: Der Landeshauptmann stellt Waagen bereit.
* @nicht-modelliert 10011384/p101/abs7a: Zahl der Kontrollen und Aufzeichnungen.
* @nicht-modelliert 10011384/p101/abs7b: Meldung ausländischer Lenker an die Kontaktstelle.
* @nicht-modelliert 10011384/p101/abs8: Einsatzübungen des Bundesheers.
* @nicht-modelliert 10011384/p101a/abs1/satz2: Wer als Spediteur gilt.
* @nicht-modelliert 10011384/p101a/abs2: Papiere des Spediteurs.
* @nicht-modelliert 10011384/p101b/abs1: automatische Waagen in der Fahrbahn.
* @nicht-modelliert 10011384/p101b/abs2: Daten aus automatischen Waagen.
* @nicht-modelliert 10011384/p101b/abs3: Unkenntlichmachen anderer Personen.
* @nicht-modelliert 10011384/p101b/abs4: Statistik.
* Wie die Kennzeichnung aussehen muss (KDV). Regeln der StVO zur Ladung: `StVO.FahrzeugUndLadung`. Wann die Polizei die Weiterfahrt verhindert: § 102 Abs 12.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 101, 101a KFG: Überstand, Gewicht, Ladungssicherung, Tiere im Auto, Verantwortliche, Bewilligung für Sondertransporte, Abwiegen | `ueberstand_ein_viertel`, `gespann_je_fahrzeug`, `ladung_sichern`, `waage_umweg`

namespace AustrianLawLean.KFG.Beladung

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Maße und Gewicht eines beladenen Fahrzeugs. Auto und Anhänger sind je eine eigene Fuhre. Längen in Zentimetern, Gewicht in Kilogramm. `hoehe` ist die Höhe samt Ladung, `laenge` die des Fahrzeugs ohne Ladung. -/
structure Fuhre where
  gewicht : Nat
  hoechstgewicht : Nat
  /-- Keine Achse trägt mehr, als sie darf. -/
  achslastenEingehalten : Bool
  /-- Die Ladung steht seitlich über das Fahrzeug hinaus. -/
  breiterAlsFahrzeug : Bool
  hoehe : Nat
  laenge : Nat
  ueberstandVorne : Nat
  ueberstandHinten : Nat
  deriving DecidableEq, Repr

/-- § 101 Abs 1 lit a: Hält das Fahrzeug für sich das Gewicht und die Achslasten ein? -/
def gewichtEingehalten (f : Fuhre) : Bool := decide (f.gewicht ≤ f.hoechstgewicht) && f.achslastenEingehalten

/-- § 101 Abs 1 lit a bis c: Hält das Fahrzeug für sich die Grenzen für Gewicht, Breite, Höhe und Länge ein? Bei einem Gespann kommt `zugGewichtEingehalten` dazu.
    * @key 10011384/p101/abs1/lita
    * @key 10011384/p101/abs1/litb
    * @key 10011384/p101/abs1/litc -/
def masseEingehalten (f : Fuhre) : Bool :=
  gewichtEingehalten f && !f.breiterAlsFahrzeug && decide (f.hoehe ≤ 400) && decide (4 * (f.ueberstandVorne + f.ueberstandHinten) ≤ f.laenge)

/-- § 101 Abs 1 lit a: Wiegen Auto und Anhänger zusammen nicht zu viel? `zusammen`: tatsächliches Gewicht des ganzen Zugs. `abzug`: bei einem Starrdeichselanhänger die größere der beiden höchsten zulässigen Stützlasten, bei einem Sattelkraftfahrzeug die größere Sattellast, sonst 0. -/
def zugGewichtEingehalten (auto anhaenger : Fuhre) (zusammen abzug : Nat) : Bool := decide (zusammen + abzug ≤ auto.hoechstgewicht + anhaenger.hoechstgewicht)

/-- § 101 Abs 4: Muss man die überstehende Ladung kennzeichnen? Bei einem Gespann zählt der Überstand vorne am Auto und hinten am letzten Anhänger; ohne Anhänger `none`.
    * @key 10011384/p101/abs4 -/
def kennzeichnen (auto : Fuhre) (anhaenger : Option Fuhre) : Bool := decide (100 < auto.ueberstandVorne) || decide (100 < (anhaenger.getD auto).ueberstandHinten)

/-- Wie die Ladung verstaut ist. -/
structure Verstauung where
  /-- Sie hält Bremsen, auch eine Vollbremsung, Kurven und Unebenheiten aus. -/
  haelt : Wertung
  /-- Die Teile können ihre Lage höchstens geringfügig ändern. -/
  verrutschtKaum : Wertung
  /-- Sie kann den Laderaum verlassen. -/
  kannHinaus : Bool
  /-- Sie beeinträchtigt den sicheren Betrieb oder gefährdet jemanden, auch im Fahrzeug. -/
  gefaehrdet : Wertung
  /-- Die ganze Ladefläche ist in jeder Lage ausgefüllt und die Wände sind fest genug. -/
  ganzVollMitFestenWaenden : Bool
  deriving DecidableEq, Repr

/-- § 101 Abs 1 lit e: Ist die Ladung richtig gesichert? Gilt auch für Tiere.
    * @key 10011384/p101/abs1/lite/satz1
    * @key 10011384/p101/abs1/lite/satz2
    * @key 10011384/p101/abs1/lite/satz4 -/
def gesichert (v : Verstauung) : Wertung :=
  if v.ganzVollMitFestenWaenden then (if v.gefaehrdet = .nein then .ja else .offen)
  else if v.kannHinaus then Wertung.und (Wertung.und v.haelt v.verrutschtKaum) (Wertung.nicht v.gefaehrdet)
  else Wertung.nicht v.gefaehrdet

inductive Transport where
  | gewoehnlich
  /-- Langholz, Stangen und Ähnliches. -/
  | langgut
  /-- Wirtschaftsfuhren, Großvieh, Autos, Boote, Flugzeuge, Geräte an Zugmaschinen (Abs 2). Nur die Maße dürfen größer sein, nicht das Gewicht. -/
  | besonders
  /-- Ein anderer Transport in einem Ausnahmefall, etwa ein unteilbares Gut (Abs 2). Hier kann auch mehr Gewicht erlaubt sein. -/
  | ausnahmefall
  deriving DecidableEq, Repr

/-- § 101 Abs 1, 2 und 5: Darf man mit diesem Fahrzeug so fahren? Bei einem Gespann muss das für Auto und Anhänger gelten, siehe `gespannErlaubt`. `bewilligt`: Es gibt eine Bewilligung des Landeshauptmanns für diesen Transport. `auflagenErfuellt`: Ihre Auflagen sind eingehalten.
    * @key 10011384/p101/abs1/satz1
    * @key 10011384/p101/abs1/litd
    * @key 10011384/p101/abs2/satz1
    * @key 10011384/p101/abs2/satz2
    * @key 10011384/p101/abs5/satz1 -/
def beladungErlaubt (t : Transport) (f : Fuhre) (v : Verstauung) (bewilligt auflagenErfuellt : Bool) : Wertung :=
  let zuLang := t = .langgut ∧ 1600 < f.laenge + f.ueberstandVorne + f.ueberstandHinten
  let masse : Wertung :=
    if bewilligt then Wertung.ofBool auflagenErfuellt
    else if zuLang then .nein
    else if masseEingehalten f then .ja
    else match t with
      | .gewoehnlich => .nein
      | .langgut | .besonders => if gewichtEingehalten f then .offen else .nein
      | .ausnahmefall => .offen
  Wertung.und masse (gesichert v)

/-- § 101 Abs 1, 2 und 5: Darf man mit diesem Gespann so fahren? Auto und Anhänger müssen je für sich stimmen, dazu die Summe der Gewichte. -/
def gespannErlaubt (t : Transport) (auto anhaenger : Fuhre) (zusammen abzug : Nat) (vAuto vAnhaenger : Verstauung) (bewilligt auflagenErfuellt : Bool) : Wertung :=
  let summe : Wertung := if bewilligt || zugGewichtEingehalten auto anhaenger zusammen abzug then .ja else if t = .ausnahmefall then .offen else .nein
  Wertung.und summe (Wertung.und (beladungErlaubt t auto vAuto bewilligt auflagenErfuellt) (beladungErlaubt t anhaenger vAnhaenger bewilligt auflagenErfuellt))

/-- Wer mit der Beladung zu tun hat. -/
inductive Rolle where
  | lenker
  | zulassungsbesitzer
  /-- Wer die Beladung vor Ort vornimmt oder gestaltet und die Menge bestimmt. -/
  | bestimmtBeladung
  /-- Wer nur allgemein anweist oder den Auftrag gibt, ohne Einfluss vor Ort. -/
  | nurAuftraggeber
  deriving DecidableEq, Repr

/-- § 101 Abs 1a, § 102 Abs 1, § 103 Abs 1: Muss diese Person dafür sorgen, dass richtig beladen ist? `auflage`: Es geht um eine Auflage aus einer Bewilligung; dafür nennt Abs 1a den Anordnungsbefugten nicht.
    * @key 10011384/p101/abs1a -/
def verantwortlich (r : Rolle) (auflage : Bool) : Bool :=
  match r with
  | .lenker | .zulassungsbesitzer => true
  | .bestimmtBeladung => !auflage
  | .nurAuftraggeber => false

/-- § 101 Abs 5 Z 1 und 2: Darf der Landeshauptmann den Transport bewilligen? `besondereGegebenheit`: unteilbare Ladung oder andere besondere Umstände. `bahnOderSchiff`: Der größte Teil der Strecke ginge mit vertretbarem Aufwand umweltfreundlicher.
    * @key 10011384/p101/abs5/z1
    * @key 10011384/p101/abs5/z2 -/
def bewilligungMoeglich (besondereGegebenheit bahnOderSchiff : Wertung) (luftlinieKm : Nat) : Wertung :=
  Wertung.und besondereGegebenheit (Wertung.oder (Wertung.ofBool (decide (luftlinieKm ≤ 65))) (Wertung.nicht bahnOderSchiff))

/-- § 101 Abs 5 Satz 2 und § 104 Abs 9 Satz 2: Darf die Bewilligung von `von` bis `bis` gelten? Erlaubt ist „höchstens für die Dauer eines Jahres“. Der gleichnamige Tag im nächsten Jahr ist `offen` (siehe Zweifel). `none`: Das Ende liegt vor dem Beginn.
    * @key 10011384/p101/abs5/satz2 -/
def hoechstensEinJahr (von bis : Datum) : Option Wertung :=
  if Datum.lt bis von then none else if Datum.lt bis (von.plusJahre 1) then some .ja else if bis = von.plusJahre 1 then some .offen else some .nein

/-- § 101 Abs 5 letzter Satz: Bis wann muss über den Antrag entschieden sein?
    * @key 10011384/p101/abs5/s1/satz4 -/
def entscheidungBis (eingelangt : Datum) : Datum := eingelangt.plusMonate 3

/-- Wo gewogen werden soll. -/
inductive Waage where
  /-- Mit einer mobilen Waage, wo man angehalten wurde. -/
  | anOrtUndStelle
  /-- Straßenkilometer vom Weg zum Fahrtziel bis zur Waage, in Metern. -/
  | entfernt (meter : Nat)
  deriving DecidableEq, Repr

/-- § 101 Abs 7 Satz 1: Muss man das Fahrzeug auf Verlangen der Polizei wiegen lassen? `langsam`: Bauartgeschwindigkeit höchstens 25 km/h. `amZiel`: Das Fahrtziel ist schon erreicht.
    * @key 10011384/p101/abs7/satz1 -/
def mussWiegen (w : Waage) (langsam amZiel : Bool) : Bool :=
  match w with
  | .anOrtUndStelle => true
  | .entfernt m => !amZiel && decide (m ≤ if langsam then 3000 else 10000)

/-- § 101 Abs 7 Satz 3: Gilt das Fahrzeug als überladen? `none`: Der Lenker weigert sich, zur Waage zu fahren.
    * @key 10011384/p101/abs7/satz3 -/
def giltAlsUeberladen (gemessen : Option Nat) (hoechstgewicht : Nat) : Bool :=
  match gemessen with
  | none => true
  | some g => decide (hoechstgewicht < g)

/-- § 101 Abs 7 Satz 2: Muss der Zulassungsbesitzer das Wiegen zahlen? `messfehler`: um so viel kann die Waage zu viel anzeigen.
    * @key 10011384/p101/abs7/satz2 -/
def wiegenZahlen (gemessen hoechstgewicht messfehler : Nat) : Bool := decide (hoechstgewicht + messfehler < gemessen)

/-- § 101a Abs 1 und 3: Der Spediteur muss dem Transportunternehmen das Gewicht des Containers schriftlich geben. Sind beide strafbar, weil die Angabe fehlt oder falsch ist?
    * @key 10011384/p101a/abs1/satz1
    * @key 10011384/p101a/abs3 -/
def spediteurUndFraechterStrafbar (angegeben : Option Nat) (tatsaechlich : Nat) (ueberladen : Bool) : Bool := ueberladen && decide (angegeben ≠ some tatsaechlich)

/-! ### Sätze -/

/-- Beispiel: ein 4 m langes Auto mit Brettern, die hinten 1 m überstehen. -/
def bretter : Fuhre := ⟨1700, 1900, true, false, 160, 400, 0, 100⟩

/-- Beispiel: gut verzurrte Ladung, die ohne Gurte hinausfallen könnte. -/
def verzurrt : Verstauung := ⟨.ja, .ja, true, .nein, false⟩

/-- **Ein Viertel:** Bei 4 m Fahrzeuglänge ist insgesamt 1 m Überstand erlaubt. Vorne und hinten zählen zusammen. -/
theorem ueberstand_ein_viertel :
    masseEingehalten bretter = true ∧ masseEingehalten { bretter with ueberstandHinten := 101 } = false ∧ masseEingehalten { bretter with ueberstandVorne := 1 } = false ∧ masseEingehalten { bretter with ueberstandVorne := 50, ueberstandHinten := 50 } = true := by decide

/-- **Kennzeichnen** muss man erst, was vorne oder hinten mehr als 1 m hinausragt. Bei einem Auto von höchstens 4 m Länge ist so viel Überstand gar nicht erlaubt. -/
theorem ueberstand_kennzeichnen :
    kennzeichnen bretter none = false ∧ kennzeichnen { bretter with laenge := 480, ueberstandHinten := 101 } none = true ∧ kennzeichnen { bretter with laenge := 480, ueberstandVorne := 101, ueberstandHinten := 0 } none = true ∧
    kennzeichnen { bretter with ueberstandHinten := 101 } (some bretter) = false ∧ kennzeichnen bretter (some { bretter with laenge := 480, ueberstandHinten := 101 }) = true ∧
    (∀ f : Fuhre, masseEingehalten f = true → f.laenge ≤ 400 → kennzeichnen f none = false) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, fun f h l => ?_⟩
  simp only [masseEingehalten, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [kennzeichnen, Option.getD_none, Bool.or_eq_false_iff, decide_eq_false_iff_not]
  omega

/-- **Gewicht, Achsen, Breite, Höhe:** Jede Überschreitung allein macht die Fuhre unzulässig. -/
theorem ladung_masse_grenzen :
    masseEingehalten { bretter with gewicht := 1900 } = true ∧ masseEingehalten { bretter with gewicht := 1901 } = false ∧ masseEingehalten { bretter with achslastenEingehalten := false } = false ∧
    masseEingehalten { bretter with breiterAlsFahrzeug := true } = false ∧ masseEingehalten { bretter with hoehe := 400 } = true ∧ masseEingehalten { bretter with hoehe := 401 } = false := by decide

/-- Beispiel: ein leichter Anhänger, 2 m lang, mit Ladung 600 kg schwer. -/
def anhaengerBeispiel : Fuhre := ⟨600, 750, true, false, 150, 200, 0, 50⟩

/-- **Gespann:** Auto und Anhänger zählen je für sich. Ein überladener Anhänger ist auch verboten, wenn das Auto noch Reserve hat, und das Viertel misst man am Anhänger, nicht am ganzen Zug. Dazu darf die Summe nicht zu groß sein, bei einer starren Deichsel um die Stützlast weniger. -/
theorem gespann_je_fahrzeug :
    gespannErlaubt .gewoehnlich bretter anhaengerBeispiel 2300 0 verzurrt verzurrt false false = .ja ∧ gespannErlaubt .gewoehnlich bretter { anhaengerBeispiel with gewicht := 751 } 2451 0 verzurrt verzurrt false false = .nein ∧ gespannErlaubt .gewoehnlich { bretter with gewicht := 1901 } anhaengerBeispiel 2501 0 verzurrt verzurrt false false = .nein ∧
    gespannErlaubt .gewoehnlich bretter { anhaengerBeispiel with ueberstandHinten := 51 } 2300 0 verzurrt verzurrt false false = .nein ∧ gespannErlaubt .gewoehnlich bretter anhaengerBeispiel 2650 0 verzurrt verzurrt false false = .ja ∧ gespannErlaubt .gewoehnlich bretter anhaengerBeispiel 2651 0 verzurrt verzurrt false false = .nein ∧
    gespannErlaubt .gewoehnlich bretter anhaengerBeispiel 2575 75 verzurrt verzurrt false false = .ja ∧ gespannErlaubt .gewoehnlich bretter anhaengerBeispiel 2576 75 verzurrt verzurrt false false = .nein ∧ gespannErlaubt .ausnahmefall bretter anhaengerBeispiel 2651 0 verzurrt verzurrt false false = .offen ∧ gespannErlaubt .besonders bretter anhaengerBeispiel 2651 0 verzurrt verzurrt false false = .nein ∧
    gespannErlaubt .gewoehnlich bretter anhaengerBeispiel 2651 0 verzurrt verzurrt true true = .ja ∧ gespannErlaubt .gewoehnlich bretter anhaengerBeispiel 2300 0 verzurrt { verzurrt with haelt := .nein } false false = .nein ∧ gespannErlaubt .gewoehnlich bretter anhaengerBeispiel 2300 0 { verzurrt with haelt := .nein } verzurrt false false = .nein := by decide

/-- **Sichern:** Was hinausfallen oder jemanden gefährden kann, muss gesichert sein. Was im Laderaum bleibt und niemanden gefährdet, nicht. -/
theorem ladung_sichern :
    gesichert verzurrt = .ja ∧ gesichert { verzurrt with haelt := .nein } = .nein ∧ gesichert { verzurrt with verrutschtKaum := .nein } = .nein ∧ gesichert { verzurrt with gefaehrdet := .ja } = .nein ∧
    gesichert ⟨.nein, .nein, false, .nein, false⟩ = .ja ∧ gesichert ⟨.nein, .nein, false, .ja, false⟩ = .nein ∧ gesichert ⟨.nein, .nein, true, .nein, true⟩ = .ja ∧ gesichert ⟨.nein, .nein, true, .ja, true⟩ = .offen := by decide

/-- **Bewilligung:** Gewöhnliche Fuhren über den Grenzen brauchen eine. Langgut braucht sie schon ab mehr als 16 m Gesamtlänge. Für besondere Transporte gelten bei den Maßen die Grenzen der Verordnung. Zu schwer dürfen auch sie nicht sein, außer in Ausnahmefällen wie bei unteilbaren Gütern. -/
theorem beladung_bewilligung :
    beladungErlaubt .gewoehnlich bretter verzurrt false false = .ja ∧ beladungErlaubt .gewoehnlich { bretter with gewicht := 1901 } verzurrt false false = .nein ∧
    beladungErlaubt .besonders { bretter with gewicht := 1901 } verzurrt false false = .nein ∧ beladungErlaubt .besonders { bretter with achslastenEingehalten := false } verzurrt false false = .nein ∧ beladungErlaubt .langgut { bretter with gewicht := 1901 } verzurrt false false = .nein ∧
    beladungErlaubt .besonders { bretter with hoehe := 401 } verzurrt false false = .offen ∧ beladungErlaubt .ausnahmefall { bretter with gewicht := 1901 } verzurrt false false = .offen ∧ beladungErlaubt .ausnahmefall bretter verzurrt false false = .ja ∧ beladungErlaubt .gewoehnlich { bretter with gewicht := 1901 } verzurrt true true = .ja ∧ beladungErlaubt .gewoehnlich bretter verzurrt true false = .nein ∧
    beladungErlaubt .langgut { bretter with laenge := 1300, ueberstandHinten := 300 } verzurrt false false = .ja ∧ beladungErlaubt .langgut { bretter with laenge := 1300, ueberstandHinten := 301 } verzurrt false false = .nein ∧
    beladungErlaubt .langgut { bretter with laenge := 1300, ueberstandVorne := 1, ueberstandHinten := 300 } verzurrt false false = .nein ∧ beladungErlaubt .gewoehnlich { bretter with laenge := 1300, ueberstandHinten := 301 } verzurrt false false = .ja ∧
    beladungErlaubt .langgut { bretter with laenge := 1000, ueberstandHinten := 400 } verzurrt false false = .offen ∧ beladungErlaubt .langgut { bretter with laenge := 1300, ueberstandHinten := 301 } verzurrt true true = .ja ∧
    beladungErlaubt .gewoehnlich bretter { verzurrt with haelt := .nein } true true = .nein := by decide

/-- **Verantwortlich** sind Lenker, Zulassungsbesitzer und wer die Beladung bestimmt. Ein bloßer Auftraggeber ist es nicht. -/
theorem beladung_verantwortlich :
    (∀ a, verantwortlich .lenker a = true ∧ verantwortlich .zulassungsbesitzer a = true ∧ verantwortlich .nurAuftraggeber a = false) ∧ verantwortlich .bestimmtBeladung false = true ∧ verantwortlich .bestimmtBeladung true = false := by decide

/-- **Voraussetzungen der Bewilligung:** besondere Gegebenheiten und entweder höchstens 65 km Luftlinie oder kein vertretbarer Weg mit Bahn oder Schiff. -/
theorem sondertransport_voraussetzungen :
    bewilligungMoeglich .ja .ja 65 = .ja ∧ bewilligungMoeglich .ja .ja 66 = .nein ∧ bewilligungMoeglich .ja .nein 66 = .ja ∧ bewilligungMoeglich .nein .nein 10 = .nein ∧ bewilligungMoeglich .ja .offen 66 = .offen ∧
    hoechstensEinJahr ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ = some .ja ∧ hoechstensEinJahr ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = some .offen ∧ hoechstensEinJahr ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = some .nein ∧ hoechstensEinJahr ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧ hoechstensEinJahr ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧ entscheidungBis ⟨2027, 3, 1⟩ = ⟨2027, 6, 1⟩ := by decide +kernel

/-- **Umweg zur Waage:** höchstens 10 km, bei langsamen Fahrzeugen 3 km. Wer schon am Ziel ist, muss nur eine Waage an Ort und Stelle dulden. -/
theorem waage_umweg :
    mussWiegen (.entfernt 10000) false false = true ∧ mussWiegen (.entfernt 10001) false false = false ∧ mussWiegen (.entfernt 3000) true false = true ∧ mussWiegen (.entfernt 3001) true false = false ∧
    mussWiegen (.entfernt 500) false true = false ∧ mussWiegen .anOrtUndStelle false true = true := by decide

/-- **Weigerung:** Wer nicht zur Waage fährt, gilt als überladen. Zahlen muss der Zulassungsbesitzer nur bei einer Überladung über dem Messfehler. -/
theorem weigerung_gilt_als_ueberladen :
    (∀ h, giltAlsUeberladen none h = true) ∧ giltAlsUeberladen (some 3500) 3500 = false ∧ giltAlsUeberladen (some 3501) 3500 = true ∧
    wiegenZahlen 3520 3500 20 = false ∧ wiegenZahlen 3521 3500 20 = true := by
  refine ⟨fun h => rfl, by decide, by decide, by decide, by decide⟩

/-- **Container:** Fehlt das Gewicht oder ist es falsch und ist das Fahrzeug überladen, sind Spediteur und Transportunternehmen strafbar. -/
theorem container_gewicht :
    spediteurUndFraechterStrafbar none 20000 true = true ∧ spediteurUndFraechterStrafbar (some 18000) 20000 true = true ∧ spediteurUndFraechterStrafbar (some 20000) 20000 true = false ∧ spediteurUndFraechterStrafbar none 20000 false = false := by decide

end AustrianLawLean.KFG.Beladung
