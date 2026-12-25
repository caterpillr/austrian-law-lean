import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Campingplatzgesetz (VbgCampG): Zuverlässigkeit des Inhabers, Aufstellen und Bauteile, Sperre (§ 7 Abs 1 und 2, § 9 Abs 1 bis 3, § 12 Abs 1 und 2)

Fassung: RIS, Landesrecht Vorarlberg, Fassung vom 25. Dezember 2026, CC BY 4.0. Campingplatzgesetz (Gesetzesnummer `20000745`). § 7 `LVB40040934` (seit 18. 4. 2020), § 9 `LVB40045790` (seit 11. 7. 2026, LGBl.Nr. 34/2026), § 12 `LVB40033094` (seit 1. 1. 2018). Gelesene frühere Fassungen: § 7 `LVB40033089` (2018 bis 17. 4. 2020: ‚eigenberechtigt‘), § 9 die Fassung LGBl.Nr. 12/2010, 78/2017, 40/2019, 24/2021 (gelesen zum Stichtag 1. 6. 2025).

Zitate (wörtlich, heutige Fassung):
* **§ 7 Abs 1 VbgCampG (erster Satz, Anfang):** „Der Inhaber muss volljährig und entscheidungsfähig sein und die Zuverlässigkeit, die für den ordnungsgemäßen Betrieb eines Campingplatzes erforderlich ist, besitzen.“
* **§ 9 Abs 1 VbgCampG (Schlussteil, Anfang):** „sofern sie keine Fundamente haben – ausgenommen kleine Punktfundamente – und demontierbar sind.“
* **§ 9 Abs 2 VbgCampG:** „Die Zelte und Wohnwagen dürfen auf dem Campingplatz nur auf Dauerstandplätzen länger als acht Wochen aufgestellt bleiben. Der Ablauf der Frist wird durch kurze Unterbrechungen der Aufstellung nicht beeinflusst.“
* **§ 9 Abs 3 VbgCampG:** „Einfriedungen im Sinne des § 2 Abs. 1 lit. e des Baugesetzes sind auf Standplätzen nicht zulässig.“
* **§ 12 Abs 1 VbgCampG (zweiter Satz):** „Wird dem Auftrag zur Behebung der Mängel nicht entsprochen, hat die Behörde den Campingplatz oder die betroffenen Teile desselben bis zur Behebung der Mängel zu sperren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Übergangsbestimmungen (§§ 20 bis 25) sind gelesen; § 24 Abs 2 (Dauerstandplätze) rechnet `VbgCampG.Bewilligung`.

* **Zuverlässigkeit (§ 7):** ab 18. April 2020; davor `none`.
* **Aufstellen länger als acht Wochen (§ 9 Abs 2) und Sperre (§ 12):** ab 1. Jänner 2018; davor `none`.
* **Bauteile (§ 9 Abs 1):** ab 11. Juli 2026 die heutigen Ausnahmen (demontierbar), vom 1. Jänner 2021 bis 10. Juli 2026 die engeren (Unterbauten und Anbauten nur im Eingangsbereich, alle drei nur ‚leicht demontierbar‘); davor `none`.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (VwGH, VfGH und LVwG, Suchwort ‚Campingplatzgesetz‘; VwGH, Norm ‚CampingplatzG Vlbg 1981 §9‘). Zu § 7 und § 12 keine Entscheidung gefunden. **VwGH Ra 2024/06/0105, 19. September 2024** (ECLI:AT:VWGH:2024:RA2024060105.L01): Bodenbeläge im Zusammenhang mit Zelten oder Wohnwagen sind bauliche Anlagen, auch wenn sie nicht betoniert sind. Das Gericht: »Bodenbeläge im Zusammenhang mit Zelten oder Wohnwagen sind demnach als bauliche Anlagen im Sinn des Campingplatzgesetzes zu verstehen, auch wenn sie nicht betoniert sind«. Die Entscheidung erging zur Fassung vor dem LGBl.Nr. 34/2026.

## Befunde

* **Ein getilgtes Urteil zählt nicht (`urteil_getilgt`):** Ein Urteil nach lit a schadet nur, wenn es weder getilgt ist noch der beschränkten Auskunft unterliegt.
* **Drei Strafen allein reichen nicht (`drei_strafen`):** Lit b braucht zusätzlich die Befürchtung weiteren vorschriftswidrigen Verhaltens; bei lit b kann die Behörde mit Androhung oder Befristung auskommen.
* **Acht Wochen (`dauer_grenze_vbgcamp`):** 56 Tage sind auf jedem Standplatz zulässig, 57 nur auf einem Dauerstandplatz.
* **Ein Bodenbelag ist eine bauliche Anlage (`bodenbelag_anlage`):** nach VwGH Ra 2024/06/0105 zulässig nur, soweit er unter eine Ausnahme fällt (die Einordnung als Anlage ist Rechtsprechung, die Folge ergibt sich aus § 9 Abs 1).
* **Seit Juli 2026 sind Unterbauten und Anbauten nicht mehr an den Eingang gebunden (`anbau_eingang`).**
* **Fundament und Demontierbarkeit gelten für alle drei Ausnahmen (`schlussteil_alle_drei`):** nicht nur für Schutzdächer.

**Annahmen (Lesarten):** (1) Bei § 9 Abs 2 sind kurze Unterbrechungen Teil der Tagezahl. (2) ‚Bauteil‘ und seine Eigenschaften (Fundamente, demontierbar, Lage) sind Tatsachen des Aufrufers; die Flächengrenzen (`VbgCampG.Bewilligung`, § 2 Abs 7 und eine Verordnung nach § 2 Abs 8) prüft dieses Modul nicht. (3) § 12 Abs 2 lit a erfasst auch ‚Teile desselben‘; das Modell spricht von der Sperre des Betroffenen. (4) Der Nachsatz ‚sofern sie keine Fundamente haben – ausgenommen kleine Punktfundamente – und demontierbar sind‘ steht im RIS nach der Aufzählung als eigener Absatz; das Modell rechnet ihn für alle drei Ausnahmen. Bei Anbauten passt das zum Rechtssatz VwGH Ra 2024/06/0105 (zur früheren Fassung), nach dem betonierte Platten- oder Streifenfundamente nach den Erläuterungen nicht erlaubt sind.

## Nicht modelliert

Die Flächengrenze von 45 m² je Wohnwagen samt Bestandteilen und Anlagen, die § 9 Abs 1 bis 10. Juli 2026 selbst nannte. Die juristische Person (§ 7 Abs 3), der Platzwart (§ 10 Abs 1), die Sauberkeit und die Meldung einer ansteckenden Krankheit (§ 10 Abs 2 und 3), die Platzordnung (§ 8), zusätzliche Auflagen (§ 11), die Einstellung und das Ruhen (§ 13), die Ersatzfreiheit und die Bundespolizei (§§ 16 bis 18) und die frühere Fassung vor 2018.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 1 und 2, § 9 Abs 1 bis 3, § 12 Abs 1 und 2 VbgCampG | `urteil_getilgt`, `drei_strafen`, `dauer_grenze_vbgcamp`, `anbau_eingang`, `schlussteil_alle_drei`, `sperre_stufen`

namespace AustrianLawLean.VbgCampG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zuverlässigkeit (§ 7 Abs 1) -/

/-- Die Umstände eines Inhabers. -/
structure Inhaber where
  volljaehrig : Bool
  entscheidungsfaehig : Bool
  /-- Verurteilung wegen einer vorsätzlichen Tat mit mehr als einjähriger Strafdrohung oder gegen die sexuelle Integrität. -/
  urteilNachLitA : Bool
  getilgt : Bool
  beschraenkteAuskunft : Bool
  /-- Zahl der Bestrafungen nach diesem Gesetz. Getilgte zählen nicht (§ 55 VStG). -/
  bestrafungen : Nat
  /-- Ist weiteres vorschriftswidriges Verhalten zu befürchten? (Wertung.) -/
  weiteresBefuerchtet : Wertung
  /-- Rechtfertigt sonstiges Verhalten die Annahme eines gesetzwidrigen Betriebs (lit c)? (Wertung.) -/
  sonstigesVerhalten : Wertung
  deriving DecidableEq

/-- lit a: das Urteil zählt, wenn es weder getilgt ist noch der beschränkten Auskunft unterliegt. -/
def litA (i : Inhaber) : Bool :=
  i.urteilNachLitA && !i.getilgt && !i.beschraenkteAuskunft

/-- lit b: mindestens drei Bestrafungen und weiteres Verhalten zu befürchten. -/
def litB (i : Inhaber) : Wertung :=
  (Wertung.ofBool (decide (3 ≤ i.bestrafungen))).und i.weiteresBefuerchtet

/-- Die Voraussetzungen des Abs 1 ohne lit b: volljährig, entscheidungsfähig, kein Urteil (lit a), kein sonstiger Grund (lit c). -/
def ohneLitB (i : Inhaber) : Wertung :=
  (Wertung.ofBool (i.volljaehrig && i.entscheidungsfaehig && !litA i)).und i.sonstigesVerhalten.nicht

/-- Der Stichtag der heutigen Fassung des § 7. -/
def seit2020 : Datum := ⟨2020, 4, 18⟩

/-- § 7 Abs 1: erfüllt der Inhaber die Voraussetzungen? `none` vor dem 18. April 2020. -/
def zuverlaessig (stichtag : Datum) (i : Inhaber) : Option Wertung :=
  if Datum.lt stichtag seit2020 then none
  else some ((ohneLitB i).und (litB i).nicht)

/-- Was die Behörde nach § 7 Abs 2 anzuordnen hat. -/
inductive Anordnung where
  | keine
  | untersagen
  /-- Nur lit b: Untersagung androhen oder befristen. -/
  | androhenOderBefristen
  | offen
  deriving DecidableEq, Repr

/-- § 7 Abs 2: die Anordnung; `mildereGenuegt` ist die Erwartung, dass die mildere Maßnahme ein einwandfreies Verhalten sichert. -/
def anordnung (stichtag : Datum) (i : Inhaber) (mildereGenuegt : Wertung) : Option Anordnung :=
  if Datum.lt stichtag seit2020 then none
  else some (match ohneLitB i, litB i with
    | .nein, _ => .untersagen
    | .ja, .nein => .keine
    | .ja, .ja => match mildereGenuegt with
      | .ja => .androhenOderBefristen
      | .nein => .untersagen
      | .offen => .offen
    | .offen, .ja => if mildereGenuegt = .nein then .untersagen else .offen
    | _, _ => .offen)

/-- Ein volljähriger, entscheidungsfähiger Inhaber ohne Befund. -/
def musterInhaber : Inhaber :=
  ⟨true, true, false, false, false, 0, .nein, .nein⟩

theorem urteil_getilgt :
    zuverlaessig ⟨2026, 1, 1⟩ { musterInhaber with urteilNachLitA := true } = some .nein ∧
      zuverlaessig ⟨2026, 1, 1⟩ { musterInhaber with urteilNachLitA := true, getilgt := true } = some .ja ∧
      zuverlaessig ⟨2026, 1, 1⟩ { musterInhaber with urteilNachLitA := true, beschraenkteAuskunft := true } = some .ja ∧
      zuverlaessig ⟨2026, 1, 1⟩ musterInhaber = some .ja ∧
      zuverlaessig ⟨2020, 4, 17⟩ musterInhaber = none ∧
      zuverlaessig ⟨2020, 4, 18⟩ musterInhaber = some .ja ∧
      zuverlaessig ⟨2026, 1, 1⟩ { musterInhaber with volljaehrig := false } = some .nein := by
  decide

theorem drei_strafen :
    anordnung ⟨2026, 1, 1⟩ { musterInhaber with bestrafungen := 3 } .ja = some .keine ∧
      anordnung ⟨2026, 1, 1⟩ { musterInhaber with bestrafungen := 3, weiteresBefuerchtet := .ja } .ja = some .androhenOderBefristen ∧
      anordnung ⟨2026, 1, 1⟩ { musterInhaber with bestrafungen := 3, weiteresBefuerchtet := .ja } .nein = some .untersagen ∧
      anordnung ⟨2026, 1, 1⟩ { musterInhaber with bestrafungen := 2, weiteresBefuerchtet := .ja } .nein = some .keine ∧
      anordnung ⟨2026, 1, 1⟩ { musterInhaber with bestrafungen := 3, weiteresBefuerchtet := .offen } .ja = some .offen ∧
      anordnung ⟨2026, 1, 1⟩ { musterInhaber with urteilNachLitA := true } .ja = some .untersagen ∧
      anordnung ⟨2026, 1, 1⟩ { musterInhaber with sonstigesVerhalten := .offen, bestrafungen := 3, weiteresBefuerchtet := .ja } .nein = some .untersagen := by
  decide

/-! ## Aufstellen länger als acht Wochen (§ 9 Abs 2) -/

/-- § 9 Abs 2: dürfen Zelt oder Wohnwagen `tage` Tage aufgestellt bleiben? Länger als acht Wochen (56 Tage) nur auf Dauerstandplätzen.
    `none` vor 2018. -/
def aufstelldauerZulaessig (stichtag : Datum) (tage : Nat) (dauerstandplatz : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2018, 1, 1⟩ then none else some (decide (tage ≤ 56) || dauerstandplatz)

theorem dauer_grenze_vbgcamp :
    aufstelldauerZulaessig ⟨2026, 1, 1⟩ 56 false = some true ∧ aufstelldauerZulaessig ⟨2026, 1, 1⟩ 57 false = some false ∧
      aufstelldauerZulaessig ⟨2026, 1, 1⟩ 57 true = some true ∧ aufstelldauerZulaessig ⟨2017, 12, 31⟩ 10 true = none := by
  decide

/-! ## Bauteile auf dem Standplatz (§ 9 Abs 1 und 3) -/

/-- Die Eigenschaften, an die der Schlussteil des § 9 Abs 1 die drei Ausnahmen knüpft. -/
structure Bauweise where
  /-- Hat der Bauteil Fundamente, gleich welcher Art? -/
  fundamente : Bool
  /-- Falls ja: nur kleine Punktfundamente? (‚klein‘ ist eine Wertung.) -/
  nurKleinePunktfundamente : Wertung
  /-- Demontierbar (Fassung seit 11. Juli 2026). (Wertung.) -/
  demontierbar : Wertung
  /-- Leicht demontierbar (Fassung 2021 bis 10. Juli 2026). (Wertung.) -/
  leichtDemontierbar : Wertung
  deriving DecidableEq, Repr

/-- Was auf einem Standplatz gebaut werden soll. -/
inductive Bauteil where
  /-- Fester Unterbau innerhalb eines Vorzelts zu einem Wohnwagen. -/
  | unterbauImVorzelt (imEingangsbereich : Bool) (w : Bauweise)
  /-- Fester Anbau an einen Wohnwagen. -/
  | anbau (imEingangsbereich : Bool) (w : Bauweise)
  /-- Festes flaches Schutzdach für Wohnwagen oder Anbau. -/
  | schutzdach (w : Bauweise)
  /-- Sonstige feste An-, Unter- oder Überbauten, auch ein Bodenbelag ohne Ausnahme. -/
  | sonstigeAnlage
  /-- Einfriedung (§ 9 Abs 3). -/
  | einfriedung
  deriving DecidableEq, Repr

/-- Der Schlussteil nach der Aufzählung: keine Fundamente (kleine Punktfundamente ausgenommen) und demontierbar, in der Fassung 2021 leicht
    demontierbar. -/
def schlussteil (neu : Bool) (w : Bauweise) : Wertung :=
  (if w.fundamente then w.nurKleinePunktfundamente else .ja).und (if neu then w.demontierbar else w.leichtDemontierbar)

/-- § 9 Abs 1 und 3: Ist der Bauteil zulässig? Heutige Fassung seit 11. Juli 2026; davor (seit 2021) Unterbauten und Anbauten nur im
    Eingangsbereich und alle drei Ausnahmen nur leicht demontierbar. Früher `none`. -/
def bauteilZulaessig (stichtag : Datum) (b : Bauteil) : Option Wertung :=
  if Datum.lt stichtag ⟨2021, 1, 1⟩ then none
  else
    let neu := !Datum.lt stichtag ⟨2026, 7, 11⟩
    some (match b with
      | .unterbauImVorzelt eingang w | .anbau eingang w =>
        if !(neu || eingang) then .nein else schlussteil neu w
      | .schutzdach w => schlussteil neu w
      | .sonstigeAnlage => .nein
      | .einfriedung => .nein)

/-- Ohne Fundament, demontierbar und leicht demontierbar. -/
def musterBauweise : Bauweise := ⟨false, .nein, .ja, .ja⟩

theorem anbau_eingang :
    bauteilZulaessig ⟨2026, 7, 11⟩ (.anbau false musterBauweise) = some .ja ∧ bauteilZulaessig ⟨2026, 7, 10⟩ (.anbau false musterBauweise) = some .nein ∧
      bauteilZulaessig ⟨2026, 7, 10⟩ (.anbau true musterBauweise) = some .ja ∧
      bauteilZulaessig ⟨2026, 7, 11⟩ (.unterbauImVorzelt false musterBauweise) = some .ja ∧
      bauteilZulaessig ⟨2026, 7, 10⟩ (.unterbauImVorzelt false musterBauweise) = some .nein ∧
      bauteilZulaessig ⟨2020, 12, 31⟩ (.anbau true musterBauweise) = none ∧
      bauteilZulaessig ⟨2021, 1, 1⟩ (.anbau true musterBauweise) = some .ja := by
  decide

/-- Der Schlussteil gilt auch für Unterbauten und Anbauten: Fundament (außer kleinen Punktfundamenten) oder nicht demontierbar ist unzulässig. -/
theorem schlussteil_alle_drei :
    bauteilZulaessig ⟨2026, 8, 1⟩ (.anbau false { musterBauweise with fundamente := true }) = some .nein ∧
      bauteilZulaessig ⟨2026, 8, 1⟩ (.unterbauImVorzelt false { musterBauweise with fundamente := true }) = some .nein ∧
      bauteilZulaessig ⟨2026, 8, 1⟩ (.anbau false { musterBauweise with demontierbar := .nein }) = some .nein ∧
      bauteilZulaessig ⟨2026, 8, 1⟩ (.anbau false { musterBauweise with fundamente := true, nurKleinePunktfundamente := .ja }) = some .ja ∧
      bauteilZulaessig ⟨2026, 8, 1⟩ (.anbau false { musterBauweise with demontierbar := .offen }) = some .offen ∧
      bauteilZulaessig ⟨2025, 8, 1⟩ (.anbau true { musterBauweise with leichtDemontierbar := .nein }) = some .nein ∧
      bauteilZulaessig ⟨2025, 8, 1⟩ (.unterbauImVorzelt true { musterBauweise with leichtDemontierbar := .nein }) = some .nein ∧
      bauteilZulaessig ⟨2026, 8, 1⟩ (.anbau false { musterBauweise with leichtDemontierbar := .nein }) = some .ja := by
  decide

theorem dach_fundamente :
    bauteilZulaessig ⟨2026, 8, 1⟩ (.schutzdach ⟨true, .ja, .ja, .nein⟩) = some .ja ∧
      bauteilZulaessig ⟨2026, 8, 1⟩ (.schutzdach ⟨true, .nein, .ja, .ja⟩) = some .nein ∧
      bauteilZulaessig ⟨2025, 8, 1⟩ (.schutzdach ⟨false, .nein, .ja, .nein⟩) = some .nein ∧
      bauteilZulaessig ⟨2025, 8, 1⟩ (.schutzdach ⟨false, .nein, .ja, .ja⟩) = some .ja ∧
      bauteilZulaessig ⟨2026, 8, 1⟩ (.schutzdach ⟨true, .offen, .ja, .ja⟩) = some .offen ∧
      bauteilZulaessig ⟨2026, 8, 1⟩ .einfriedung = some .nein := by
  decide

/-- VwGH Ra 2024/06/0105: ein Bodenbelag ist eine bauliche Anlage; er ist nur zulässig, soweit er unter eine Ausnahme fällt (der Rechtssatz nennt
    als Beispiel aus den Materialien den Sitzplatz mit Bodenbelag im Eingangsbereich als Anbau nach lit b). Ausgewiesen: folgt aus der Definition. -/
theorem bodenbelag_anlage :
    bauteilZulaessig ⟨2025, 1, 1⟩ .sonstigeAnlage = some .nein ∧ bauteilZulaessig ⟨2025, 1, 1⟩ (.anbau true musterBauweise) = some .ja := by
  decide

/-! ## Mängel und Sperre (§ 12) -/

/-- Der Stand eines Campingplatzes für § 12. -/
structure Lage where
  /-- Entspricht der Platz nicht dem Gesetz, den Verordnungen oder Entscheidungen? -/
  mangelhaft : Bool
  /-- Wurde dem Auftrag zur Behebung (nach Fristablauf) entsprochen? `none`: es gibt noch keinen Auftrag oder die Frist läuft. Besteht trotz
      `some true` ein Mangel, ist er neu zu beauftragen. -/
  auftragEntsprochen : Option Bool
  ohneBewilligung : Bool
  inhaberUntersagt : Bool
  /-- Gefährden Missstände das Leben oder die Gesundheit von Menschen? (Wertung.) -/
  lebensgefahr : Wertung

/-- Die Maßnahme der Behörde. -/
inductive Massnahme where
  | keine
  | auftragErteilen
  | sperren
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 1 und 2: ohne vorherigen Auftrag wird bei Betrieb ohne Bewilligung oder trotz Untersagung oder bei Lebensgefahr gesperrt, sonst bei
    Mängeln zuerst beauftragt und nach Nichtbefolgung gesperrt. `none` vor 2018. -/
def massnahme (stichtag : Datum) (l : Lage) : Option Massnahme :=
  if Datum.lt stichtag ⟨2018, 1, 1⟩ then none
  else some (
    if l.ohneBewilligung || l.inhaberUntersagt then .sperren
    else if l.mangelhaft && l.auftragEntsprochen == some false then .sperren
    else match l.lebensgefahr with
      | .ja => .sperren
      | .offen => .offen
      | .nein =>
        if !l.mangelhaft then .keine
        else match l.auftragEntsprochen with
          | some false => .sperren
          | some true => .auftragErteilen
          | none => .auftragErteilen)

theorem sperre_stufen :
    massnahme ⟨2026, 1, 1⟩ ⟨true, none, false, false, .nein⟩ = some .auftragErteilen ∧
      massnahme ⟨2026, 1, 1⟩ ⟨true, some false, false, false, .nein⟩ = some .sperren ∧
      massnahme ⟨2026, 1, 1⟩ ⟨true, some true, false, false, .nein⟩ = some .auftragErteilen ∧
      massnahme ⟨2026, 1, 1⟩ ⟨false, none, true, false, .nein⟩ = some .sperren ∧
      massnahme ⟨2026, 1, 1⟩ ⟨false, none, false, true, .nein⟩ = some .sperren ∧
      massnahme ⟨2026, 1, 1⟩ ⟨false, none, false, false, .ja⟩ = some .sperren ∧
      massnahme ⟨2026, 1, 1⟩ ⟨false, none, false, false, .offen⟩ = some .offen ∧
      massnahme ⟨2026, 1, 1⟩ ⟨true, some false, false, false, .offen⟩ = some .sperren ∧
      massnahme ⟨2026, 1, 1⟩ ⟨false, none, false, false, .nein⟩ = some .keine ∧
      massnahme ⟨2017, 12, 31⟩ ⟨true, none, false, false, .nein⟩ = none := by
  decide

end AustrianLawLean.VbgCampG.Verfahren
