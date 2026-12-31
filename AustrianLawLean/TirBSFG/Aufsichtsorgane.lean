import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirBSFG.Befugnis

/-!
# Tiroler Bergsportführergesetz: Kontrolle der Ausübung und Aufsichtsorgane des Verbands (§§ 25k bis 25n)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 29. Dezember 2026 (Gesetzesnummer 10000261). Modelliert: § 25k (`LTI40046101`, ab 3. Juli
2021), § 25l (`LTI40049898`, ab 1. Jänner 2024), § 25m (`LTI40046103`, ab 3. Juli 2021), § 25n (`LTI40046104`, ab 3. Juli 2021).
(CC BY 4.0)

Zitate (wörtlich):
* **§ 25k Abs 1** (Anfang): „Die Bezirksverwaltungsbehörde und der Tiroler Bergsportführerverband sind befugt, die Berg- und
  Schiführer, die Bergwanderführer, die Schluchtenführer, die Sportkletterlehrer und die Berg- und Schiführeranwärter, soweit sie
  Tätigkeiten nach § 14 Abs. 3 selbstständig ausüben, dahingehend zu kontrollieren, dass sie ihren Verpflichtungen nach § 8
  nachkommen.“
* **§ 25l Abs 1 lit b**: „volljährig und entscheidungsfähig sowie verlässlich, körperlich und geistig geeignet sind und für die
  keine aufrechte Vertretung nach § 1034 ABGB vorliegt“
* **§ 25n Abs 2 lit a**: „eine der Voraussetzungen nach § 25l lit. a und b nachträglich weggefallen ist“
* **§ 25n Abs 4** (Ende): „Er wird mit dem Einlangen der Verzichtserklärung bei der Landesregierung unwiderruflich und, sofern in
  der Verzichtserklärung nicht ein späterer Zeitpunkt angegeben ist, wirksam.“

## Annahmen und Lesarten

1. **Kontrolle**: Bergsportführer nach § 2 Abs 3 und § 2a werden nur auf die Pflichten nach § 8 Abs 2 bis 4 (gegebenenfalls mit
   § 2a Abs 4) kontrolliert. Sportkletterlehreranwärter nennt Abs 1 nicht (‚nicht genannt‘, nicht ‚frei‘).
2. **Verweis des § 25n Abs 2 lit a**: ‚§ 25l lit. a und b‘ wird als § 25l Abs 1 lit a und b gelesen (nur Abs 1 hat literae a bis c).
   Ein nachträglicher Wegfall der Prüfung (lit c) ist danach kein Widerrufsgrund nach lit a.
3. **Widerruf**: ‚Hat … zu widerrufen‘ ist eine Pflicht, wenn ein Grund vorliegt; ob das Verhalten nach lit b oder c vorliegt
   oder unvereinbar ist, sind Wertungen. Für lit d genügt der Antrag des Verbands aus ‚sonstigen wichtigen Gründen‘ (Wertung).

## Befunde

* Für den Widerruf wegen sonstiger wichtiger Gründe nennt § 25n Abs 3 nur den Verband als Partei; ob das Aufsichtsorgan dort nach
  § 8 AVG Partei ist, bleibt offen.
* Ein nachträglicher Wegfall der Prüfung ist nach dem Verweis kein Widerrufsgrund nach lit a (Lesart).

## Geltungsbeginn

Die §§ 25k, 25m und 25n gelten ab 3. Juli 2021, § 25l im modellierten Wortlaut ab 1. Jänner 2024; die frühere Fassung des § 25l
(`LTI40046102`) ist nicht gelesen. Die Funktionen mit Stichtag antworten davor mit `none`.

## Rechtsprechung

Abfragen `judikatur "BergsportführerG Tir 1998"` und `"BergsportführerG Tir"` (29. 12. 2026): kein Treffer zu §§ 25k bis 25n.

## Nicht modelliert

* **§ 25k Abs 1 Satz 2 bis 5, Abs 2, 4 bis 6**: Prüfmaßstab, Bestellung mit Bescheid und Zustimmung, Ausweispflichten,
  Verhältnismäßigkeit, Anzeige.
* **§ 25l Abs 2 bis 4**: Vom Verweis auf § 4 Abs 2 sind die Verurteilungen gerechnet (`Befugnis.unverlaesslich`); der Rest der
  Verlässlichkeit und § 4 Abs 3 (Eignung) sind Wertungen. Befangenheit und Aufsicht fehlen.
* **§ 25m**: Angelobung, Dienstausweis und Dienstabzeichen (Verordnung nicht gelesen).

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p25k@LTI40046101/abs1/satz3-4: Prüfmaßstab und Heranziehung von Bediensteten
@nicht-modelliert 10000261/p25k@LTI40046101/abs2/satz1-2: Bestellung mit Bescheid und Zustimmung
@nicht-modelliert 10000261/p25k@LTI40046101/abs4/satz1-3: Ausweis- und Auskunftspflichten der Kontrollierten
@nicht-modelliert 10000261/p25k@LTI40046101/abs5/satz1-2: Schonung und Dienstausweis
@nicht-modelliert 10000261/p25k@LTI40046101/abs6: Anzeigepflicht
@nicht-modelliert 10000261/p25l@LTI40049898/abs3: Befangenheit nach § 7 AVG
@nicht-modelliert 10000261/p25l@LTI40049898/abs4: Aufsicht der Landesregierung
@nicht-modelliert 10000261/p25m@LTI40046103/abs1/satz1-2: Angelobung und Ausfolgung
@nicht-modelliert 10000261/p25m@LTI40046103/abs2/satz1-3: Verordnung und Inhalt von Ausweis und Abzeichen
@nicht-modelliert 10000261/p25m@LTI40046103/abs3: Tragen des Abzeichens
@nicht-modelliert 10000261/p25m@LTI40046103/abs4: Rückgabe
@nicht-modelliert 10000261/p25n@LTI40046104/abs4/satz2: Schriftform
@nicht-modelliert 10000261/p25k@LTI40046101/abs3/satz1: Einleitungssatz, die Fälle stehen bei den Literae
@nicht-modelliert 10000261/p25l@LTI40049898/abs1/satz1: Einleitungssatz, die Fälle stehen bei den Literae
@nicht-modelliert 10000261/p25n@LTI40046104/abs2/satz1: Einleitungssatz, die Fälle stehen bei den Literae
-/

-- Modultabelle: §§ 25k bis 25n Tiroler Bergsportführergesetz (Kontrolle, Aufsichtsorgane) | `erloschen_gruende`, `tirbsfg_bestellbar_beispiele`

namespace AustrianLawLean.TirBSFG.Aufsichtsorgane

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Kontrollierbare Personen. -/
inductive Person where
  | bergUndSchifuehrer
  | bergwanderfuehrer
  | schluchtenfuehrer
  | sportkletterlehrer
  /-- Berg- und Schiführeranwärter; `selbststaendigAbs3` = übt Tätigkeiten nach § 14 Abs 3 selbstständig aus. -/
  | anwaerter (selbststaendigAbs3 : Bool)
  | sportkletteranwaerter
  /-- Ausübung unter § 2 Abs 3 oder § 2a. -/
  | ausflugsverkehr
  deriving DecidableEq, Repr

/-- Umfang der Kontrolle. -/
inductive Kontrolle where
  /-- Pflichten nach § 8 (ganz). -/
  | paragraf8
  /-- Pflichten nach § 8 Abs 2 bis 4, gegebenenfalls mit § 2a Abs 4. -/
  | paragraf8Abs2bis4
  /-- § 25k Abs 1 nennt die Person nicht. -/
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 25k Abs 1: Wen kontrollieren Bezirksverwaltungsbehörde und Verband, und worauf?

@key 10000261/p25k@LTI40046101/abs1/satz1-2 -/
def kontrolle : Person → Kontrolle
  | .bergUndSchifuehrer | .bergwanderfuehrer | .schluchtenfuehrer | .sportkletterlehrer => .paragraf8
  | .anwaerter true => .paragraf8
  | .anwaerter false => .nichtGenannt
  | .sportkletteranwaerter => .nichtGenannt
  | .ausflugsverkehr => .paragraf8Abs2bis4

/-- § 25k Abs 3: Die Organe dürfen in Ausübung des Dienstes die Identität verlangen (`lit a`), wenn die Person eine Tätigkeit ausübt oder
Grund zur Annahme dafür besteht.

@key 10000261/p25k@LTI40046101/abs3/lita -/
def identitaetVerlangen (uebtAus grundZurAnnahme : Bool) : Bool := uebtAus || grundZurAnnahme

/-- § 25k Abs 3 lit b: Die Organe dürfen künstliche Kletteranlagen betreten; für andere Orte nennt lit b nichts.

@key 10000261/p25k@LTI40046101/abs3/litb -/
def betreten (kuenstlicheKletteranlage : Bool) : Option Bool := if kuenstlicheKletteranlage then some true else none

/-- § 25k Abs 3 lit c: Anzeige an die Bezirksverwaltungsbehörde bei Betreten auf frischer Tat oder Verdacht.

@key 10000261/p25k@LTI40046101/abs3/litc -/
def anzeigeBefugt (aufFrischerTat verdacht : Bool) : Bool := aufFrischerTat || verdacht

/-! ## Bestellung (§ 25l) -/

/-- Erster Tag der gelesenen Fassung des § 25l. -/
def ab25l : Datum := ⟨2024, 1, 1⟩

/-- Angaben zu einer Person, die Aufsichtsorgan werden soll. -/
structure Bewerber where
  geburtstag : Datum
  stichtag : Datum
  /-- § 25l Abs 1 lit a. -/
  oesterreichischeStaatsbuergerschaft : Bool
  entscheidungsfaehig : Wertung
  verlaesslichUndGeeignet : Wertung
  /-- Aufrechte Vertretung nach § 1034 ABGB. -/
  vertretung : Bool
  /-- § 25l Abs 2 mit § 4 Abs 2: Verurteilungen. -/
  verurteilungen : List Befugnis.Verurteilung
  /-- § 25l Abs 1 lit c: Berg- und Schiführer- oder Schluchtenführerprüfung oder vergleichbare, ersetzende oder gleichwertig anerkannte. -/
  pruefung : Bool

/-- § 25l Abs 1: Darf die Person bestellt werden? `nein` = eine Voraussetzung fehlt feststehend; `ja` = nach Abs 1 kann
bestellt werden (kein Anspruch).

Eine Verurteilung, die nach § 4 Abs 2 unverlässlich macht, schließt aus (§ 25l Abs 2).

@key 10000261/p25l@LTI40049898/abs2
@key 10000261/p25l@LTI40049898/abs1/lita
@key 10000261/p25l@LTI40049898/abs1/litb
@key 10000261/p25l@LTI40049898/abs1/litc -/
def bestellbar (b : Bewerber) : Option Wertung :=
  if b.stichtag.lt ab25l then none
  else some <|
    if !b.oesterreichischeStaatsbuergerschaft || Datum.lebensalter b.geburtstag b.stichtag < 18 || b.vertretung || !b.pruefung ||
        b.verurteilungen.any Befugnis.unverlaesslich then .nein
    else b.entscheidungsfaehig.und b.verlaesslichUndGeeignet

/-! ## Erlöschen (§ 25n) -/

/-- Erster Tag der gelesenen Fassung des § 25n. -/
def ab25n : Datum := ⟨2021, 7, 3⟩

/-- § 25n Abs 1: Die Bestellung erlischt mit dem Tod, dem Widerruf oder dem Verzicht.

@key 10000261/p25n@LTI40046104/abs1 -/
def erloschen (tod widerrufen verzichtet : Bool) : Bool := tod || widerrufen || verzichtet

/-- Angaben zum Widerruf nach § 25n Abs 2. -/
structure Widerrufslage where
  stichtag : Datum
  /-- Staatsbürgerschaft nach § 25l Abs 1 lit a besteht nicht mehr. -/
  staatsbuergerschaftWeg : Bool
  /-- Eine Voraussetzung nach § 25l Abs 1 lit b ist weggefallen. -/
  voraussetzungLitBWeg : Wertung
  /-- Befugnisse wiederholt überschritten oder Dienstaufträge wiederholt nicht oder nicht ordnungsgemäß ausgeführt. -/
  wiederholtVerletzt : Wertung
  /-- Mit der Stellung als Organ der öffentlichen Aufsicht unvereinbares Verhalten. -/
  unvereinbaresVerhalten : Wertung
  /-- Der Verband beantragt den Widerruf aus sonstigen wichtigen Gründen. -/
  antragVerband : Bool
  wichtigerGrund : Wertung

/-- § 25n Abs 2: Hat die Landesregierung die Bestellung zu widerrufen?

@key 10000261/p25n@LTI40046104/abs2/lita
@key 10000261/p25n@LTI40046104/abs2/litb
@key 10000261/p25n@LTI40046104/abs2/litc
@key 10000261/p25n@LTI40046104/abs2/litd -/
def widerrufGeboten (l : Widerrufslage) : Option Wertung :=
  if l.stichtag.lt ab25n then none
  else some <|
    (Wertung.ofBool l.staatsbuergerschaftWeg).oder <| l.voraussetzungLitBWeg.oder <| l.wiederholtVerletzt.oder <|
      l.unvereinbaresVerhalten.oder <| (Wertung.ofBool l.antragVerband).und l.wichtigerGrund

/-- Die vier Fälle des § 25n Abs 2. -/
inductive Widerrufsfall where
  | litA
  | litB
  | litC
  | litD
  deriving DecidableEq, Repr

/-- Parteien im Widerrufsverfahren. -/
structure Parteien where
  verband : Bool
  organ : Wertung
  deriving DecidableEq, Repr

/-- § 25n Abs 3: Der Verband ist immer Partei, das Aufsichtsorgan jedenfalls in den Fällen der lit a bis c. Für lit d nennt Abs 3
das Organ nicht; ob es dort nach § 8 AVG Partei ist, sagt der Text nicht (`offen`).

@key 10000261/p25n@LTI40046104/abs3 -/
def parteien (f : Widerrufsfall) : Parteien := ⟨true, if f = .litD then .offen else .ja⟩

/-- § 25n Abs 4 Satz 3: Der Verzicht wird mit dem Einlangen wirksam, sofern kein späterer Zeitpunkt angegeben ist.

@key 10000261/p25n@LTI40046104/abs4/satz1
@key 10000261/p25n@LTI40046104/abs4/satz3 -/
def verzichtWirksam (einlangen : Datum) (spaeter : Option Datum) : Datum :=
  match spaeter with
  | some d => if einlangen.lt d then d else einlangen
  | none => einlangen

/-! ## Muster und Sätze -/

/-- Muster: österreichische Person, 30 Jahre, alles erfüllt (Muster, nicht Voreinstellung). -/
def musterBewerber : Bewerber :=
  { geburtstag := ⟨1996, 1, 1⟩, stichtag := ⟨2026, 6, 1⟩, oesterreichischeStaatsbuergerschaft := true,
    entscheidungsfaehig := .ja, verlaesslichUndGeeignet := .ja, vertretung := false, pruefung := true,
    verurteilungen := [] }

theorem tirbsfg_bestellbar_beispiele :
    bestellbar musterBewerber = some .ja ∧
    bestellbar { musterBewerber with oesterreichischeStaatsbuergerschaft := false } = some .nein ∧
    bestellbar { musterBewerber with vertretung := true } = some .nein ∧
    bestellbar { musterBewerber with pruefung := false } = some .nein ∧
    bestellbar { musterBewerber with geburtstag := ⟨2008, 6, 1⟩ } = some .ja ∧
    bestellbar { musterBewerber with geburtstag := ⟨2008, 6, 2⟩ } = some .nein ∧
    bestellbar { musterBewerber with verlaesslichUndGeeignet := .offen } = some .offen ∧
    bestellbar { musterBewerber with stichtag := ⟨2023, 12, 31⟩ } = none := by
  decide +kernel

/-- § 25l Abs 2 mit § 4 Abs 2: Eine Verurteilung der genannten Art schließt aus, auch wenn die Verlässlichkeit sonst bejaht
wird; getilgt, auskunftsbeschränkt oder anderer Art tut sie das nicht. -/
theorem tirbsfg_bestellbar_verurteilung (k : Befugnis.Kategorie) (h : k ≠ .andere) :
    bestellbar { musterBewerber with verurteilungen := [⟨k, false, false⟩] } = some .nein ∧
    bestellbar { musterBewerber with verurteilungen := [⟨k, true, false⟩] } = some .ja ∧
    bestellbar { musterBewerber with verurteilungen := [⟨k, false, true⟩] } = some .ja ∧
    bestellbar { musterBewerber with verurteilungen := [⟨.andere, false, false⟩] } = some .ja := by
  cases k <;> first | exact absurd rfl h | decide +kernel

/-- Muster: nichts liegt vor. -/
def musterLage : Widerrufslage :=
  { stichtag := ⟨2026, 6, 1⟩, staatsbuergerschaftWeg := false, voraussetzungLitBWeg := .nein, wiederholtVerletzt := .nein,
    unvereinbaresVerhalten := .nein, antragVerband := false, wichtigerGrund := .offen }

/-- Ohne einen Grund ist kein Widerruf geboten; jeder Grund allein genügt; lit d braucht Antrag und wichtigen Grund. -/
theorem tirbsfg_widerruf_gruende :
    widerrufGeboten musterLage = some .nein ∧
    widerrufGeboten { musterLage with staatsbuergerschaftWeg := true } = some .ja ∧
    widerrufGeboten { musterLage with voraussetzungLitBWeg := .ja } = some .ja ∧
    widerrufGeboten { musterLage with wiederholtVerletzt := .ja } = some .ja ∧
    widerrufGeboten { musterLage with unvereinbaresVerhalten := .offen } = some .offen ∧
    widerrufGeboten { musterLage with antragVerband := true, wichtigerGrund := .ja } = some .ja ∧
    widerrufGeboten { musterLage with wichtigerGrund := .ja } = some .nein ∧
    widerrufGeboten { musterLage with antragVerband := true } = some .offen ∧
    widerrufGeboten { musterLage with stichtag := ⟨2021, 7, 2⟩ } = none := by
  decide +kernel

/-- Eine fehlende Prüfung ist beim Widerruf kein Feld: § 25n Abs 2 lit a nennt nur § 25l Abs 1 lit a und b. Die fehlende Prüfung
hindert die Bestellung; unter den Widerrufsgründen nach lit a kommt sie nicht vor (lit d bleibt möglich). -/
theorem pruefung_kein_wegfallgrund :
    bestellbar { musterBewerber with pruefung := false } = some .nein ∧ widerrufGeboten musterLage = some .nein := by
  decide +kernel

/-- Den Verband nennt Abs 3 immer als Partei, das Organ nur für lit a bis c; bei lit d bleibt seine Stellung offen.
Ausgewiesen: folgt aus der Definition. -/
theorem parteistellung_organ_bei_litd_offen (f : Widerrufsfall) :
    (parteien f).verband = true ∧ ((parteien f).organ = .offen ↔ f = .litD) := by
  cases f <;> decide

theorem tirbsfg_kontrolle_beispiele :
    kontrolle (.anwaerter true) = .paragraf8 ∧ kontrolle (.anwaerter false) = .nichtGenannt ∧
    kontrolle .sportkletteranwaerter = .nichtGenannt ∧ kontrolle .ausflugsverkehr = .paragraf8Abs2bis4 ∧
    kontrolle .bergwanderfuehrer = .paragraf8 := by decide

theorem befugnisse_der_organe :
    identitaetVerlangen false true = true ∧ identitaetVerlangen false false = false ∧ betreten true = some true ∧
    betreten false = none ∧ anzeigeBefugt false true = true ∧ anzeigeBefugt false false = false := by decide

theorem erloschen_gruende :
    erloschen false false false = false ∧ erloschen true false false = true ∧ erloschen false true false = true ∧
    erloschen false false true = true ∧
    verzichtWirksam ⟨2026, 3, 1⟩ none = ⟨2026, 3, 1⟩ ∧ verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) = ⟨2026, 4, 1⟩ ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 2, 1⟩) = ⟨2026, 3, 1⟩ := by
  decide +kernel

/-- Die ersten Tage der gelesenen Fassungen rechnen schon; das Organ ist in den Fällen lit a bis c Partei. -/
theorem tirbsfg_randtage :
    bestellbar { musterBewerber with stichtag := ⟨2024, 1, 1⟩ } = some .ja ∧
    widerrufGeboten { musterLage with stichtag := ⟨2021, 7, 3⟩ } = some .nein ∧
    (parteien .litA).organ = .ja ∧ (parteien .litC).organ = .ja := by
  decide +kernel

end AustrianLawLean.TirBSFG.Aufsichtsorgane
