import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Straßengesetz: Maut- und Benützungsgebühren auf Straßen (§§ 58a bis 58e, 58g, 62)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer `20000752`. § 30 `LVB40044396`, § 58a `LVB40044389`, § 58b `LVB40044390`, § 58c `LVB40044391`,
§ 58d `LVB40044392`, § 58e `LVB40044393`, § 58g `LVB40044395`, § 62 `LVB40044398`, § 68 `LVB40044400`, alle ab 10. 8. 2024 (LGBl. Nr. 51/2024).
Zitate (RIS):
* **§ 30 Abs 2 Satz 2:** „Auf die im Abs. 1 genannten Straßen, die nicht dem Gemeingebrauch durch Kraftfahrzeuge gewidmet sind, finden die Bestimmungen des 12. Abschnittes keine Anwendung.“
* **§ 58a lit c:** „schweres Nutzfahrzeug: Kraftfahrzeug mit einer technisch zulässigen Gesamtmasse im beladenen Zustand von mehr als 3,5 t;“
* **§ 58a lit e und f:** „Personenkraftwagen: leichtes Nutzfahrzeug, das für die Beförderung von bis zu acht Fahrgästen (zusätzlich zum Lenker) bestimmt ist;“ und „Kleinbus: leichtes Nutzfahrzeug, das für die Beförderung von mehr als acht Fahrgästen (zusätzlich zum Lenker) bestimmt ist;“
* **§ 58b Abs 1:** „Der Straßenerhalter kann für die Benützung einer Landes- oder Gemeindestraße oder von Teilen davon mit Kraftfahrzeugen, soweit für diese Straße keine Mautabgabe zu entrichten ist, eine Maut- oder Benützungsgebühr einheben, wenn dies aufgrund des besonders hohen Bau- bzw. Erhaltungsaufwandes sachlich gerechtfertigt ist.“
* **§ 58b Abs 2:** „Der Straßenerhalter kann für die Benützung einer Genossenschaftsstraße oder einer öffentlichen Privatstraße oder von Teilen davon mit Fahrzeugen, soweit nicht private Rechte entgegenstehen, eine Maut- oder Benützungsgebühr einheben. Für die Benützung von Genossenschaftsstraßen dürfen Maut- oder Benützungsgebühren nur von Nichtmitgliedern eingehoben werden.“
* **§ 58b Abs 7:** „Für Fahrzeuge des Sicherheitsdienstes und der Feuerwehr sowie für Behörden-, Heeres- und Rettungsfahrzeuge, für Pannenfahrzeuge im Einsatz und für Personenkraftwagen, die von Personen gelenkt oder als Mitfahrer benützt werden, die über einen Ausweis gemäß § 29b Abs. 1 der Straßenverkehrsordnung 1960 oder einen diesem vergleichbaren Ausweis verfügen, darf keine Maut- oder Benützungsgebühr verlangt werden.“
* **§ 58b Abs 8 Satz 2:** „Schuldner der Maut- oder Benützungsgebühr ist der Lenker des Kraftfahrzeuges oder dessen Zulassungsbesitzer, sofern der Lenker nicht feststellbar ist.“
* **§ 58c Abs 2 Satz 2:** „Der Monatstarif darf nicht mehr als 10 % des Jahrestarifs, der Wochentarif nicht mehr als 5 % des Jahrestarifs und der Tagestarif nicht mehr als 2 % des Jahrestarifs betragen.“
* **§ 58c Abs 3 Satz 2:** „Der Zweimonatstarif darf nicht mehr als 30 % des Jahrestarifs, der Monatstarif nicht mehr als 19 % des Jahrestarifs, der Zehn-Tages-Tarif nicht mehr als 12 % des Jahrestarifs, der Wochentarif nicht mehr als 11 % des Jahrestarifs und der Tagestarif nicht mehr als 9 % des Jahrestarifs betragen.“
* **§ 58c Abs 3 Satz 3:** „Wenn für leichte gewerbliche Nutzfahrzeuge andere Benützungsgebühren als für Personenkraftwagen festgelegt werden, sind für leichte gewerbliche Nutzfahrzeuge höhere Benützungsgebührensätze festzulegen als für Personenkraftwagen.“
* **§ 58e Abs 1:** „Die Festsetzung und Einhebung von Maut- oder Benützungsgebühren auf Genossenschaftsstraßen und öffentlichen Privatstraßen bedürfen der Genehmigung der Behörde.“
* **§ 58e Abs 3:** „Wird der Behörde nach Erteilung der Genehmigung bekannt, dass die Einnahmen die im § 58b Abs. 6 genannten Aufwendungen erheblich übersteigen, so ist die Genehmigung von der Behörde mit Bescheid zu widerrufen.“
* **§ 58g Abs 3:** „Im Informationsschreiben nach Abs. 2 ist der Zulassungsbesitzer zur Zahlung einer Ersatzgebühr in Höhe von höchstens 100 Euro aufzufordern; wird diese Ersatzgebühr entrichtet, hat der Straßenerhalter von weiteren rechtlichen Schritten abzusehen.“
* **§ 62 Abs 2 und 3:** „Übertretungen nach Abs. 1 sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 2.000 Euro zu bestrafen.“ und „Der Versuch ist strafbar.“
* **§ 68 Satz 1:** „Im Zeitpunkt des Inkrafttretens der Novelle LGBl.Nr. 51/2024 aufrechte Genehmigungen nach den §§ 24 Abs. 3 oder 32 Abs. 3 in der Fassung vor der Novelle LGBl.Nr. 51/2024 gelten als Genehmigungen gemäß § 58e.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

RIS-Normsuche vom 28. 12. 2026 in den Rechtssätzen (OGH: `Vbg Straßengesetz § 58c`; VwGH und VfGH: `Vlbg StraßenG`): kein Rechtssatz zu
§§ 58a bis 58g oder § 62 in der geltenden Fassung. Die Vorschriften gelten erst seit 2024. Entscheidungstexte nicht durchsucht.

## Geltungsbeginn

Seit 10. 8. 2024. Jede Funktion mit Tag sagt davor `none`: Vorher galten das Benützungsentgelt der §§ 24 und 32 (frühere Fassung) und § 62
Abs 1 lit c der früheren Fassung; beides ist nicht modelliert. § 68 führt alte Genehmigungen fort.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 58c Abs 3 Satz 3:** Sind die Sätze für leichte gewerbliche Nutzfahrzeuge „andere“ und zum Teil gleich, zum Teil höher, so ist offen, ob
  jeder Satz höher sein muss.
* **§ 58a lit d:** Als „leichtes Nutzfahrzeug“ gilt jedes Fahrzeug bis 3,5 t; die Höchstsätze des Abs 3 nennen nur Personenkraftwagen,
  Kleinbusse und leichte gewerbliche Nutzfahrzeuge. Für andere leichte Fahrzeuge gibt es keine Höchstsätze im Text.
  **Wortlautfrage:** Ein Motorrad mit Soziussitz kann nach dem Wortlaut des § 58a lit e (bis 3,5 t, bis acht Fahrgäste) als
  Personenkraftwagen gelesen werden (dann gelten Höchstsätze und Befreiung nach § 58b Abs 7 auch für es) oder als eigene Art. Die
  Einordnung ist die Eingabe `Bestimmung`; das Modell entscheidet sie nicht.
* **§ 58b Abs 7:** „im Einsatz“ steht nur bei den Pannenfahrzeugen.

## Befunde

* **Bis zu 11 Tagestickets (schwere Nutzfahrzeuge: 50) kosten nie mehr als die Jahreskarte:** Hält ein Tarif die Höchstsätze ein, zahlt ein
  Personenkraftwagen mit bis zu 11 Tagestickets höchstens so viel wie mit der Jahreskarte, ein schweres Nutzfahrzeug mit bis zu 50
  (`elf_tage_nicht_teurer`, `fuenfzig_tage_nicht_teurer`).

## Nicht modelliert

* @nicht-modelliert p58a: die Begriffe Mautgebühr und Benützungsgebühr (lit a und b).
* @nicht-modelliert p58b/abs3: Diskriminierungsverbot für den internationalen Verkehr (Wertung).
* @nicht-modelliert p58b/abs5: verbotene Unterscheidungsgründe; Teil der Vorgaben in `Genehmigung`.
* @nicht-modelliert p58c/abs1: Verhältnis zur Dauer (Wertung).
* @nicht-modelliert p58d/abs1-4: Einhebungssystem (Wertungen, Verordnungsermächtigung); als Eingabe `systemEntspricht`.
* @nicht-modelliert p58g/abs1: Abfrage über die Nationale Kontaktstelle.
* @nicht-modelliert p58g/abs2: Inhalt und Sprache des Informationsschreibens.
* @nicht-modelliert p58g/abs4: Anwendung der Abs 1 und 2 im Strafverfahren.
* @nicht-modelliert p58b/abs8/satz1: die Pflicht entsteht mit dem Beginn der Benützung.
* @nicht-modelliert p58b/abs8/satz3: Hinweisschild.
* @nicht-modelliert p58b/abs9: Bei Streit steht der ordentliche Rechtsweg offen.
* § 58f (Datenverarbeitung), die Höchstsätze der Richtlinie
  1999/62/EG (Anhang II; allenfalls Teil von `Genehmigung.hoeheEntspricht`, `maengel` prüft ihn nicht), Verjährung nach § 31 VStG und die übrigen lit des § 62 Abs 1
  (`VbgStrG.Pflichten.hoechststrafeCent`).
-/

-- Modultabelle: §§ 58a bis 58e, 58g und 62 Vorarlberger Straßengesetz (Maut, Benützungsgebühr, Befreiungen, Höchstsätze, Strafen) | `elf_tage_nicht_teurer`, `kein_befreiung_fuer_kleinbus_mit_ausweis`

namespace AustrianLawLean.VbgStrG.Maut

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten der §§ 58a ff (LGBl. Nr. 51/2024). -/
def giltAb : Datum := ⟨2024, 8, 10⟩

/-- Wert nur ab dem Geltungsbeginn. -/
def seit {α : Type} (tag : Datum) (x : α) : Option α := if tag.lt giltAb then none else some x

/-! ## Fahrzeuge (§ 58a) und Befreiungen (§ 58b Abs 7) -/

/-- Wofür das Fahrzeug bestimmt ist. -/
inductive Bestimmung where
  /-- Personenbeförderung; Fahrgäste ohne den Lenker. -/
  | personen (fahrgaeste : Nat)
  /-- Güterkraftverkehr. -/
  | gueter
  | sonstiges
  deriving DecidableEq, Repr

/-- Fahrzeugklassen des § 58a. -/
inductive Klasse where
  | schwer
  | pkw
  | kleinbus
  | leichtGewerblich
  | leichtSonstiges
  deriving DecidableEq, Repr

/-- **§ 58a lit c bis g**: Klasse nach der technisch zulässigen Gesamtmasse (in kg) und der Bestimmung; über 3 500 kg ist das Fahrzeug
    schwer, sonst leicht.
    @key 20000752/p58a -/
def klasse (massKg : Nat) (b : Bestimmung) : Klasse :=
  if 3500 < massKg then .schwer
  else match b with
    | .personen n => if n ≤ 8 then .pkw else .kleinbus
    | .gueter => .leichtGewerblich
    | .sonstiges => .leichtSonstiges

/-- Fahrzeuge, die § 58b Abs 7 nach ihrem Zweck nennt. -/
inductive Dienst where
  | sicherheitsdienst
  | feuerwehr
  | behoerde
  | heer
  | rettung
  | pannenfahrzeug (imEinsatz : Bool)
  | keiner
  deriving DecidableEq, Repr

/-- **§ 58b Abs 7**: Darf eine Gebühr verlangt werden? `befreit = true` heißt: nein. Der Ausweis nach § 29b StVO (beim Lenker oder einem
    Mitfahrer, `ausweis`) befreit nur Personenkraftwagen.
    @key 20000752/p58b/abs7 -/
def befreit (tag : Datum) (d : Dienst) (k : Klasse) (ausweis : Bool) : Option Bool :=
  seit tag (match d with
    | .sicherheitsdienst | .feuerwehr | .behoerde | .heer | .rettung => true
    | .pannenfahrzeug imEinsatz => imEinsatz || (ausweis && k == .pkw)
    | .keiner => ausweis && k == .pkw)

/-- **Der Ausweis befreit den Kleinbus nicht.** -/
theorem kein_befreiung_fuer_kleinbus_mit_ausweis (tag : Datum) (h : tag.lt giltAb = false) :
    befreit tag .keiner .kleinbus true = some false := by
  unfold befreit seit; rw [h]; rfl

/-! ## Wer darf einheben, wer schuldet (§ 58b) -/

/-- Art der Straße. -/
inductive Strasse where
  | landesOderGemeinde
  | genossenschaft
  /-- `kfzGewidmet`: dem Gemeingebrauch durch Kraftfahrzeuge gewidmet (§ 30 Abs 2 Satz 2). -/
  | oeffentlichePrivat (kfzGewidmet : Bool)
  deriving DecidableEq, Repr

/-- **§ 30 Abs 2 Satz 2**: Gilt der 12. Abschnitt (§§ 58a bis 58g) für die Straße? Nicht für öffentliche Privatstraßen, die nicht dem
    Gemeingebrauch durch Kraftfahrzeuge gewidmet sind.
    @key 20000752/p30/abs2/satz3-4
    @nicht-modelliert 20000752/p30/abs1: Begriff und stillschweigende Widmung; die Straßenart ist Eingabe.
    @nicht-modelliert 20000752/p30/abs2/satz1-2: Nichtanwendung des 7. und 8. Abschnittes. -/
def abschnittAnwendbar : Strasse → Bool
  | .oeffentlichePrivat kfzGewidmet => kfzGewidmet
  | _ => true

/-- Angaben zur Einhebung. -/
structure Einhebung where
  strasse : Strasse
  kraftfahrzeug : Bool
  /-- Abs 1: Für die Straße ist eine Mautabgabe zu entrichten. -/
  mautabgabe : Bool
  /-- Abs 1: besonders hoher Bau- oder Erhaltungsaufwand rechtfertigt die Gebühr sachlich. -/
  aufwand : Wertung
  /-- Abs 2: private Rechte stehen entgegen. -/
  privateRechte : Wertung
  /-- Abs 2: Der Benützer ist Mitglied der Genossenschaft. -/
  mitglied : Bool

/-- **§ 58b Abs 1 und 2**: Steht diesen Absätzen eine Gebühr nicht entgegen? Auf Landes- und Gemeindestraßen nur für Kraftfahrzeuge, ohne
    Mautabgabe und bei sachlich rechtfertigendem Aufwand; auf Genossenschaftsstraßen und öffentlichen Privatstraßen für Fahrzeuge, soweit
    keine privaten Rechte entgegenstehen, auf Genossenschaftsstraßen nur von Nichtmitgliedern. `ja` heißt: der Erhalter „kann“; die übrigen
    Vorgaben (Abs 3 bis 7) prüft diese Funktion nicht. Der innere Wert `none` heißt: Der 12. Abschnitt gilt für die Straße nicht (§ 30
    Abs 2); ob aus anderem Recht ein Entgelt verlangt werden darf, sagt das nicht.
    @key 20000752/p58b/abs1
    @key 20000752/p58b/abs2 -/
def einhebbar (tag : Datum) (e : Einhebung) : Option (Option Wertung) :=
  seit tag (match e.strasse with
    | .landesOderGemeinde => some (Wertung.und (Wertung.ofBool (e.kraftfahrzeug && !e.mautabgabe)) e.aufwand)
    | .genossenschaft => some (Wertung.und (Wertung.ofBool (!e.mitglied)) (Wertung.nicht e.privateRechte))
    | .oeffentlichePrivat true => some (Wertung.nicht e.privateRechte)
    | .oeffentlichePrivat false => none)

/-- **§ 58b Abs 4**: Dürfen für denselben Abschnitt und dieselbe Fahrzeugklasse Maut- und Benützungsgebühr zugleich eingehoben werden? Nein.
    `true` heißt, Abs 4 steht nicht entgegen.
    @key 20000752/p58b/abs4 -/
def nichtZugleich (maut benuetzung : Bool) : Bool := !(maut && benuetzung)

/-- **§ 58b Abs 6**: Übersteigen die voraussichtlichen Einnahmen eines Zeitraums die Kosten (Erhaltung samt Tilgung) nicht? Auf
    Genossenschaftsstraßen und öffentlichen Privatstraßen wird der Anteil der eigenen Benützung (Mitglieder oder Erhalter) abgezogen.
    Beträge in Cent.
    @key 20000752/p58b/abs6/satz1
    @key 20000752/p58b/abs6/satz2 -/
def kostendeckend (s : Strasse) (einnahmen kosten eigenanteil : Nat) : Bool :=
  decide (einnahmen ≤ (match s with
    | .landesOderGemeinde => kosten
    | .genossenschaft | .oeffentlichePrivat _ => kosten - eigenanteil))

/-- Der Abzug macht die Grenze auf Privatstraßen nie höher als auf einer Landesstraße mit denselben Kosten. -/
theorem abzug_senkt_grenze (s : Strasse) (einnahmen kosten eigenanteil : Nat)
    (h : kostendeckend s einnahmen kosten eigenanteil = true) : kostendeckend .landesOderGemeinde einnahmen kosten eigenanteil = true := by
  cases s <;> simp [kostendeckend] at h ⊢ <;> omega

/-- Wer die Gebühr schuldet. -/
inductive Schuldner where
  | lenker
  | zulassungsbesitzer
  deriving DecidableEq, Repr

/-- **§ 58b Abs 8 Satz 2**: Der Lenker, und der Zulassungsbesitzer, wenn der Lenker nicht feststellbar ist.
    @key 20000752/p58b/abs8/satz2 -/
def schuldner (tag : Datum) (lenkerFeststellbar : Bool) : Option Schuldner :=
  seit tag (if lenkerFeststellbar then .lenker else .zulassungsbesitzer)

/-! ## Höchstsätze und Zeiträume der Benützungsgebühr (§ 58c) -/

/-- Zeitraum einer Benützungsgebühr unterhalb des Jahres. -/
inductive Zeitraum where
  | tag
  | woche
  | zehnTage
  | monat
  | zweiMonate
  deriving DecidableEq, Repr

/-- Die angebotenen Tarife in Cent; `none` heißt: nicht angeboten. -/
structure Tarife where
  tag : Option Nat
  woche : Option Nat
  zehnTage : Option Nat
  monat : Option Nat
  zweiMonate : Option Nat
  jahr : Option Nat

/-- Tarif eines Zeitraums. -/
def Tarife.preis (t : Tarife) : Zeitraum → Option Nat
  | .tag => t.tag
  | .woche => t.woche
  | .zehnTage => t.zehnTage
  | .monat => t.monat
  | .zweiMonate => t.zweiMonate

/-- **§ 58c Abs 2 und 3**: Höchstsatz des Zeitraums in Prozent des Jahrestarifs, für schwere Nutzfahrzeuge und für Personenkraftwagen,
    Kleinbusse und leichte gewerbliche Nutzfahrzeuge. `none`, wo der Absatz keinen Höchstsatz nennt, so für andere leichte Fahrzeuge.
    @key 20000752/p58c/abs2/satz2
    @key 20000752/p58c/abs3/satz2 -/
def hoechstProzent : Klasse → Zeitraum → Option Nat
  | .schwer, .tag => some 2
  | .schwer, .woche => some 5
  | .schwer, .monat => some 10
  | .schwer, .zehnTage | .schwer, .zweiMonate => none
  | .leichtSonstiges, _ => none
  | _, .tag => some 9
  | _, .woche => some 11
  | _, .zehnTage => some 12
  | _, .monat => some 19
  | _, .zweiMonate => some 30

/-- Ein Mangel eines Tarifs. -/
inductive Mangel where
  /-- Kein Jahrestarif. -/
  | fehltJahr
  | fehltTag
  /-- Schwere: keine Woche. Leichte: weder Woche noch zehn Tage. -/
  | fehltWoche
  /-- Schwere: kein Monat. Leichte: weder Monat noch zwei Monate. -/
  | fehltMonat
  | zuHoch (z : Zeitraum)
  deriving DecidableEq, Repr

/-- Ist der Tarif eines Zeitraums höher als sein Höchstsatz erlaubt? Ohne Jahrestarif oder Höchstsatz nicht. -/
def zuTeuer (k : Klasse) (t : Tarife) (z : Zeitraum) : Bool :=
  match t.preis z, t.jahr, hoechstProzent k z with
  | some p, some j, some h => decide (j * h < p * 100)
  | _, _, _ => false

/-- **§ 58c Abs 2 Satz 1 und Abs 3 Satz 1**: fehlende Zeiträume. -/
def fehlende (k : Klasse) (t : Tarife) : List Mangel :=
  (if t.jahr.isNone then [Mangel.fehltJahr] else []) ++
  (if t.tag.isNone then [Mangel.fehltTag] else []) ++
  (if t.woche.isNone && (k == .schwer || t.zehnTage.isNone) then [Mangel.fehltWoche] else []) ++
  (if t.monat.isNone && (k == .schwer || t.zweiMonate.isNone) then [Mangel.fehltMonat] else [])

/-- **§ 58c Abs 2 und 3**: alle Mängel eines Tarifs: fehlende Zeiträume und Überschreitungen der Höchstsätze. Eine leere Liste heißt
    nur, dass diese beiden Regeln erfüllt sind (Anhang II, Abs 1 und Abs 3 Satz 3 sind eigens). `none` vor dem 10. 8. 2024; der innere Wert `none` für andere leichte Fahrzeuge, die Abs 2 und 3 nicht nennen.
    @key 20000752/p58c/abs2/satz1
    @key 20000752/p58c/abs3/satz1 -/
def maengel (tag : Datum) (k : Klasse) (t : Tarife) : Option (Option (List Mangel)) :=
  seit tag (if k == .leichtSonstiges then none else some (fehlende k t ++
    ([Zeitraum.tag, .woche, .zehnTage, .monat, .zweiMonate].filter (zuTeuer k t)).map Mangel.zuHoch))

/-- **§ 58c Abs 3 Satz 3**: Vergleich der Sätze für leichte gewerbliche Nutzfahrzeuge (`g`) mit denen für Personenkraftwagen (`p`), je
    Zeitraum, für die beide anbieten. Alle gleich oder alle höher: ja. Einer niedriger: nein. Teils gleich, teils höher: offen.
    @key 20000752/p58c/abs3/satz3 -/
def gewerblichHoeher (paare : List (Nat × Nat)) : Wertung :=
  if paare.isEmpty then .offen
  else if paare.any (fun x => decide (x.1 < x.2)) then .nein
  else if paare.all (fun x => x.1 == x.2) || paare.all (fun x => decide (x.2 < x.1)) then .ja
  else .offen

/-- **Bis zu elf Tagestickets sind nie teurer als das Jahr** (Personenkraftwagen, Kleinbus, leichtes gewerbliches Nutzfahrzeug), wenn der Tagessatz den Höchstsatz einhält. -/
theorem elf_tage_nicht_teurer (k : Klasse) (hs : k ≠ .schwer) (ho : k ≠ .leichtSonstiges) (t : Tarife) (p j n : Nat)
    (ht : t.tag = some p) (hj : t.jahr = some j) (h : zuTeuer k t .tag = false) (hn : n ≤ 11) : n * p ≤ j := by
  have h' : p * 100 ≤ j * 9 := by
    cases k <;> simp_all [zuTeuer, Tarife.preis, hoechstProzent] <;> omega
  have : n * p ≤ 11 * p := Nat.mul_le_mul_right p hn
  omega

/-- **Bis zu 50 Tagestickets eines schweren Nutzfahrzeugs sind nie teurer als das Jahr.** -/
theorem fuenfzig_tage_nicht_teurer (t : Tarife) (p j n : Nat) (ht : t.tag = some p) (hj : t.jahr = some j)
    (h : zuTeuer .schwer t .tag = false) (hn : n ≤ 50) : n * p ≤ j := by
  have h' : p * 100 ≤ j * 2 := by
    simp [zuTeuer, Tarife.preis, ht, hj, hoechstProzent] at h; omega
  have : n * p ≤ 50 * p := Nat.mul_le_mul_right p hn
  omega

/-! ## Genehmigung und Widerruf (§ 58e, § 68) -/

/-- **§ 58e Abs 1**: Braucht die Gebühr eine Genehmigung der Behörde? Nur auf Genossenschaftsstraßen und öffentlichen Privatstraßen, auf
    diesen nur, wenn der 12. Abschnitt gilt (§ 30 Abs 2). `false` heißt, dass § 58e keine verlangt.
    @key 20000752/p58e/abs1 -/
def genehmigungNoetig : Strasse → Bool
  | .landesOderGemeinde => false
  | .genossenschaft => true
  | .oeffentlichePrivat kfzGewidmet => kfzGewidmet

/-- Angaben für die Genehmigung. -/
structure Genehmigung where
  /-- lit a: die Vorgaben des § 58b Abs 1 bis 5 und 7 sind erfüllt. -/
  vorgaben : Wertung
  /-- lit b: die Höhe widerspricht § 58b Abs 6 (bei Benützungsgebühren auch § 58c samt Anhang II) nicht. -/
  hoeheEntspricht : Wertung
  /-- lit c: Einhebung und Kontrolle widersprechen § 58d nicht. -/
  systemEntspricht : Wertung

/-- **§ 58e Abs 2**: Gebietet Abs 2 die Genehmigung? Bei allen drei Voraussetzungen ja. `nein` heißt, dass Abs 2 sie nicht gebietet; dass
    sie dann zu versagen ist, ist die naheliegende **Lesart**, sagt der Absatz aber nicht.
    @key 20000752/p58e/abs2 -/
def genehmigungGeboten (tag : Datum) (g : Genehmigung) : Option Wertung :=
  seit tag (Wertung.und g.vorgaben (Wertung.und g.hoeheEntspricht g.systemEntspricht))

/-- **§ 58e Abs 3, § 68**: Ist die Genehmigung zu widerrufen? Wenn der Behörde bekannt wird, dass die Einnahmen die Aufwendungen erheblich
    übersteigen; bei einer aus der alten Fassung fortgeltenden Genehmigung (§ 68) auch, wenn die Voraussetzungen des § 58e Abs 2 nicht
    vorliegen. Beide Eingaben meinen, was der Behörde nach Erteilung der Genehmigung **bekannt geworden** ist, nicht, was nur tatsächlich
    so ist.
    @key 20000752/p58e/abs3
    @key 20000752/p68 -/
def widerrufGeboten (tag : Datum) (altGenehmigung : Bool) (bekanntUeberschritten bekanntFehlen : Wertung) :
    Option Wertung :=
  seit tag (if altGenehmigung then Wertung.oder bekanntFehlen bekanntUeberschritten else bekanntUeberschritten)

/-! ## Ersatzgebühr und Strafen (§§ 58g, 62) -/

/-- **§ 58g Abs 3**: Ist der Betrag einer Ersatzgebühr (in Cent) zulässig? Höchstens 100 Euro. Betrifft das Informationsschreiben an
    Zulassungsbesitzer aus anderen EU-Mitgliedstaaten.
    @key 20000752/p58g/abs3 -/
def ersatzgebuehrZulaessig (tag : Datum) (betragCent : Nat) : Option Bool :=
  seit tag (decide (betragCent ≤ 10000))

/-- **§ 58g Abs 3 zweiter Halbsatz**: Sind weitere rechtliche Schritte des Erhalters ausgeschlossen? Nach Entrichtung der Ersatzgebühr ja;
    sonst sagt der Satz nichts (`none` im inneren Wert).
    @key 20000752/p58g/abs3 -/
def schritteAusgeschlossen (tag : Datum) (entrichtet : Bool) : Option (Option Bool) :=
  seit tag (if entrichtet then some true else none)

/-- Übertretungen des § 62 Abs 1, die die Gebühren betreffen. -/
inductive Delikt where
  /-- lit n: Benützung ohne Entrichtung der Gebühr bzw. der Ersatzgebühr. -/
  | ohneGebuehrBenuetzt
  /-- lit o: Einhebung ohne die erforderliche Genehmigung oder entgegen einer solchen. -/
  | ohneGenehmigungEingehoben
  deriving DecidableEq, Repr

/-- Angaben zur Übertretung. -/
structure Tat where
  delikt : Delikt
  /-- § 62 Abs 3: nur versucht. -/
  versuch : Bool
  /-- § 62 Abs 1: bereits nach straßenpolizeilichen Vorschriften strafbar. -/
  stvoStrafbar : Bool
  strasse : Strasse
  /-- lit o: Ohne Genehmigung, obwohl eine nötig wäre. -/
  ohneGenehmigung : Bool
  /-- lit o: entgegen einer erteilten Genehmigung. -/
  entgegenGenehmigung : Bool

/-- **§ 62 Abs 1 lit n und o, Abs 2 und 3**: Höchststrafe in Cent. `none` für Taten vor dem 10. 8. 2024 (dann nicht modelliert), `some none`,
    wenn diese Vorschrift die Tat nicht erfasst (nach der StVO strafbar, auf der Straße gilt der 12. Abschnitt nicht, oder bei lit o keine
    der beiden Arten). Der Versuch ist strafbar.
    @key 20000752/p62/abs1
    @key 20000752/p62/abs2
    @key 20000752/p62/abs3 -/
def hoechststrafeCent (tatTag : Datum) (t : Tat) : Option (Option Nat) :=
  seit tatTag (
    if t.stvoStrafbar || !abschnittAnwendbar t.strasse then none
    else match t.delikt with
      | .ohneGebuehrBenuetzt => some 200000
      | .ohneGenehmigungEingehoben =>
        if (genehmigungNoetig t.strasse && t.ohneGenehmigung) || t.entgegenGenehmigung then some 200000 else none)

/-- Der Versuch hat dieselbe Höchststrafe (ausgewiesen, § 62 Abs 3). -/
theorem versuch_gleich (tag : Datum) (t : Tat) :
    hoechststrafeCent tag { t with versuch := true } = hoechststrafeCent tag { t with versuch := false } := rfl

/-! ## Beispiele -/

/-- Ein Tarif, der die Höchstsätze genau ausschöpft (PKW, Jahr 100 Euro). -/
def musterTarif : Tarife := ⟨some 900, some 1100, some 1200, some 1900, some 3000, some 10000⟩

def tag2025 : Datum := ⟨2025, 6, 1⟩

example : maengel tag2025 .pkw musterTarif = some (some []) := by decide
example : maengel tag2025 .pkw { musterTarif with tag := some 901 } = some (some [.zuHoch .tag]) := by decide
example : maengel tag2025 .pkw { musterTarif with woche := some 1101, zehnTage := some 1201, monat := some 1901, zweiMonate := some 3001 } =
    some (some [.zuHoch .woche, .zuHoch .zehnTage, .zuHoch .monat, .zuHoch .zweiMonate]) := by decide
example : maengel tag2025 .pkw { musterTarif with woche := none, zweiMonate := none } = some (some []) := by decide
example : maengel tag2025 .pkw { musterTarif with tag := none, woche := none, zehnTage := none, monat := none, zweiMonate := none, jahr := none } =
    some (some [.fehltJahr, .fehltTag, .fehltWoche, .fehltMonat]) := by decide
-- Schwere Nutzfahrzeuge brauchen Woche und Monat, andere Zeiträume ersetzen sie nicht.
example : maengel tag2025 .schwer ⟨some 200, none, some 500, none, some 2000, some 10000⟩ = some (some [.fehltWoche, .fehltMonat]) := by decide
example : maengel tag2025 .schwer ⟨some 201, some 500, none, some 1001, none, some 10000⟩ = some (some [.zuHoch .tag, .zuHoch .monat]) := by decide
example : maengel ⟨2024, 8, 9⟩ .pkw musterTarif = none := by decide
example : 11 * 900 ≤ 10000 := elf_tage_nicht_teurer .pkw (by decide) (by decide) musterTarif 900 10000 11 rfl rfl (by decide) (by omega)
example : 50 * 200 ≤ 10000 :=
  fuenfzig_tage_nicht_teurer ⟨some 200, some 500, none, some 1000, none, some 10000⟩ 200 10000 50 rfl rfl (by decide) (by omega)

example : maengel tag2025 .leichtSonstiges musterTarif = some none := by decide

example : gewerblichHoeher [(1000, 900), (2000, 1800)] = .ja ∧ gewerblichHoeher [(900, 900), (1800, 1800)] = .ja ∧
    gewerblichHoeher [(1000, 900), (1800, 1800)] = .offen ∧ gewerblichHoeher [] = .offen ∧ gewerblichHoeher [(800, 900), (2000, 1800)] = .nein := by decide

example : klasse 3500 (.personen 8) = .pkw ∧ klasse 3501 (.personen 8) = .schwer ∧ klasse 3500 (.personen 9) = .kleinbus ∧
    klasse 3000 .gueter = .leichtGewerblich ∧ klasse 200 .sonstiges = .leichtSonstiges := by decide

example : befreit tag2025 .keiner .pkw true = some true ∧ befreit tag2025 .keiner .schwer true = some false ∧
    befreit tag2025 .rettung .kleinbus false = some true ∧ befreit tag2025 (.pannenfahrzeug true) .schwer false = some true ∧
    befreit tag2025 (.pannenfahrzeug false) .schwer false = some false ∧ befreit ⟨2024, 1, 1⟩ .feuerwehr .schwer false = none := by decide
example : befreit tag2025 .keiner .kleinbus true = some false := kein_befreiung_fuer_kleinbus_mit_ausweis _ (by decide)

/-- Eine Landesstraße ohne Mautabgabe mit sehr hohem Erhaltungsaufwand. -/
def musterEinhebung : Einhebung := ⟨.landesOderGemeinde, true, false, .ja, .offen, false⟩

example : einhebbar tag2025 musterEinhebung = some (some .ja) := by decide
example : einhebbar tag2025 { musterEinhebung with mautabgabe := true } = some (some .nein) := by decide
example : einhebbar tag2025 { musterEinhebung with kraftfahrzeug := false } = some (some .nein) := by decide
example : einhebbar tag2025 { musterEinhebung with strasse := .genossenschaft, privateRechte := .nein, kraftfahrzeug := false } =
    some (some .ja) := by decide
example : einhebbar tag2025 { musterEinhebung with strasse := .genossenschaft, privateRechte := .nein, mitglied := true } =
    some (some .nein) := by decide
example : einhebbar tag2025 { musterEinhebung with strasse := .oeffentlichePrivat true, privateRechte := .ja } = some (some .nein) := by decide
example : einhebbar tag2025 { musterEinhebung with strasse := .oeffentlichePrivat true } = some (some .offen) := by decide

example : einhebbar tag2025 { musterEinhebung with strasse := .oeffentlichePrivat false, privateRechte := .nein } = some none := by decide
example : abschnittAnwendbar (.oeffentlichePrivat false) = false ∧ abschnittAnwendbar .genossenschaft = true := by decide

example : nichtZugleich true true = false ∧ nichtZugleich true false = true := by decide
example : kostendeckend .landesOderGemeinde 1000 1000 400 = true ∧ kostendeckend .genossenschaft 1000 1000 400 = false ∧
    kostendeckend .genossenschaft 600 1000 400 = true ∧ kostendeckend (.oeffentlichePrivat true) 601 1000 400 = false := by decide
example : kostendeckend .landesOderGemeinde 600 1000 400 = true := abzug_senkt_grenze .genossenschaft 600 1000 400 (by decide)
example : schuldner tag2025 true = some .lenker ∧ schuldner tag2025 false = some .zulassungsbesitzer := by decide

example : genehmigungNoetig .genossenschaft = true ∧ genehmigungNoetig .landesOderGemeinde = false := by decide
example : genehmigungNoetig (.oeffentlichePrivat true) = true ∧ genehmigungNoetig (.oeffentlichePrivat false) = false := by decide
example : genehmigungGeboten tag2025 ⟨.ja, .ja, .ja⟩ = some .ja ∧ genehmigungGeboten tag2025 ⟨.ja, .nein, .offen⟩ = some .nein ∧
    genehmigungGeboten tag2025 ⟨.ja, .offen, .ja⟩ = some .offen := by decide
example : widerrufGeboten tag2025 false .nein .ja = some .nein ∧ widerrufGeboten tag2025 true .nein .ja = some .ja ∧
    widerrufGeboten tag2025 false .ja .nein = some .ja := by decide

example : ersatzgebuehrZulaessig tag2025 10000 = some true ∧ ersatzgebuehrZulaessig tag2025 10001 = some false := by decide
example : schritteAusgeschlossen tag2025 true = some (some true) ∧ schritteAusgeschlossen tag2025 false = some none := by decide

/-- Benützung einer Landesstraße ohne Gebühr, nicht nach der StVO strafbar. -/
def musterTat : Tat := ⟨.ohneGebuehrBenuetzt, false, false, .landesOderGemeinde, false, false⟩

example : hoechststrafeCent tag2025 musterTat = some (some 200000) := by decide
example : hoechststrafeCent tag2025 { musterTat with strasse := .oeffentlichePrivat false } = some none := by decide
example : hoechststrafeCent tag2025 { musterTat with stvoStrafbar := true } = some none := by decide
example : hoechststrafeCent tag2025 { musterTat with delikt := .ohneGenehmigungEingehoben, ohneGenehmigung := true } = some none := by
  decide
example : hoechststrafeCent tag2025
    { musterTat with delikt := .ohneGenehmigungEingehoben, strasse := .genossenschaft, ohneGenehmigung := true } = some (some 200000) := by
  decide
example : hoechststrafeCent tag2025 { musterTat with delikt := .ohneGenehmigungEingehoben, entgegenGenehmigung := true } =
    some (some 200000) := by decide
example : hoechststrafeCent ⟨2024, 8, 9⟩ musterTat = none := by decide
example : hoechststrafeCent tag2025 { musterTat with versuch := true } = hoechststrafeCent tag2025 { musterTat with versuch := false } :=
  versuch_gleich _ _

end AustrianLawLean.VbgStrG.Maut
