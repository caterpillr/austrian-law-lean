import AustrianLawLean.VbgStrG.Zustimmung

/-!
# Vorarlberger Straßengesetz: Maut- und Benützungsgebühren (§§ 58a bis 58e, 58g, 68)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. § 58a `LVB40044389`,
§ 58b `LVB40044390`, § 58c `LVB40044391`, § 58e `LVB40044393`, § 58g `LVB40044395`, § 68 `LVB40044400`, alle gültig ab 10. 8. 2024
(LGBl. Nr. 51/2024).
Zitate (RIS):
* **§ 58a lit c:** „schweres Nutzfahrzeug: Kraftfahrzeug mit einer technisch zulässigen Gesamtmasse im beladenen Zustand von mehr als 3,5 t;“
* **§ 58a lit e:** „Personenkraftwagen: leichtes Nutzfahrzeug, das für die Beförderung von bis zu acht Fahrgästen (zusätzlich zum Lenker) bestimmt ist;“
* **§ 58b Abs 2 Satz 2:** „Für die Benützung von Genossenschaftsstraßen dürfen Maut- oder Benützungsgebühren nur von Nichtmitgliedern eingehoben werden.“
* **§ 58b Abs 6 Satz 2:** „Soweit es sich um Genossenschaftsstraßen oder öffentliche Privatstraßen handelt, ist von diesen Kosten ein der Benützung der Straße durch die Genossenschaftsmitglieder bzw. den Straßenerhalter entsprechender Betrag abzuziehen.“
* **§ 58b Abs 8 Satz 2:** „Schuldner der Maut- oder Benützungsgebühr ist der Lenker des Kraftfahrzeuges oder dessen Zulassungsbesitzer, sofern der Lenker nicht feststellbar ist.“
* **§ 58c Abs 2 Satz 2:** „Der Monatstarif darf nicht mehr als 10 % des Jahrestarifs, der Wochentarif nicht mehr als 5 % des Jahrestarifs und der Tagestarif nicht mehr als 2 % des Jahrestarifs betragen.“
* **§ 58c Abs 3 Satz 2:** „Der Zweimonatstarif darf nicht mehr als 30 % des Jahrestarifs, der Monatstarif nicht mehr als 19 % des Jahrestarifs, der Zehn-Tages-Tarif nicht mehr als 12 % des Jahrestarifs, der Wochentarif nicht mehr als 11 % des Jahrestarifs und der Tagestarif nicht mehr als 9 % des Jahrestarifs betragen.“
* **§ 58g Abs 3:** „Im Informationsschreiben nach Abs. 2 ist der Zulassungsbesitzer zur Zahlung einer Ersatzgebühr in Höhe von höchstens 100 Euro aufzufordern; wird diese Ersatzgebühr entrichtet, hat der Straßenerhalter von weiteren rechtlichen Schritten abzusehen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

RIS-Normsuche vom 28. 12. 2026, `LStG Vlbg 2013 §58b` (VwGH, OGH, LVwG): je 0 Treffer. VwGH Ra 2014/06/0038 (22. 11. 2017,
`ECLI:AT:VWGH:2017:RA2014060038.L06`) sagt zum früheren § 32, dass die Mauteinhebung den Gemeingebrauch nicht ausschließt.

## Geltungsbeginn

Die Funktionen mit einem Tag sagen vor dem 10. 8. 2024 `none`: Davor standen die Gebühren in den §§ 24 und 32, die nicht
ausgewertet sind. Genehmigungen nach diesen Bestimmungen, die am 10. 8. 2024 aufrecht waren, gelten nach § 68 als Genehmigungen
nach § 58e (`altgenehmigungGiltAls58e`).

## Befunde

* **Ein Behindertenausweis nach § 29b StVO befreit nur im Personenkraftwagen (bis acht Fahrgäste), nach dem Wortlaut nicht im
  Kleinbus oder im Lieferwagen (im Modell; `ausweis_befreit_nur_im_pkw` entfaltet die Definition).**

## Nicht modelliert

* § 58b Abs 3 und 5 (Diskriminierungs- und Wettbewerbsverbote) außer als Eingabe `uebrige` der Genehmigung; § 58b Abs 8 Satz 3 und
  Abs 9 (Hinweisschild, ordentlicher Rechtsweg).
* § 58c Abs 2 Satz 1: Die Höchstsätze des Anhangs II der Richtlinie 1999/62/EG für schwere Nutzfahrzeuge (Unionsrecht, nicht gelesen);
  Abs 1 (Verhältnis zur Dauer) ohne Maß.
* § 58d (System der Einhebung, Verordnung), § 58f (Datenverarbeitung), § 58g Abs 1, 2 und 4 (Registerabfrage, Informationsschreiben).
* Die Tatbestände der § 62 Abs 1 lit n und o sind nicht modelliert; `VbgStrG.Pflichten` rechnet nur die Höchststrafe für eine als
  Eingabe festgestellte Übertretung.
-/

-- Modultabelle: §§ 58a bis 58e, 58g, 68 Vorarlberger Straßengesetz (Maut: Fahrzeugklassen, Tarifdeckel, Befreiungen, Schuldner, Genehmigung) | `deckel_schwer_strenger`

namespace AustrianLawLean.VbgStrG.Gebuehren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.VbgStrG.Zustimmung (seit)

/-- Inkrafttreten des 12. Abschnitts (LGBl. Nr. 51/2024). -/
def ab2024 : Datum := ⟨2024, 8, 10⟩

/-! ## Fahrzeuge (§ 58a) -/

/-- Wofür das Fahrzeug bestimmt ist. -/
inductive Bestimmung where
  /-- Beförderung von Fahrgästen, zusätzlich zum Lenker so viele. -/
  | personen (fahrgaeste : Nat)
  /-- Güterkraftverkehr. -/
  | gueter
  deriving DecidableEq, Repr

/-- Die Fahrzeugklassen des § 58a. -/
inductive Klasse where
  | schweresNutzfahrzeug
  | personenkraftwagen
  | kleinbus
  | leichtesGewerblichesNutzfahrzeug
  deriving DecidableEq, Repr

/-- **§ 58a lit c bis g**: Klasse nach der technisch zulässigen Gesamtmasse im beladenen Zustand (kg) und der Bestimmung. Über 3 500 kg
    schwer, sonst leicht: bis acht Fahrgäste Personenkraftwagen, mehr Kleinbus, Güterverkehr leichtes gewerbliches Nutzfahrzeug.
    @key 20000752/p58a -/
def klasse (massekg : Nat) (b : Bestimmung) : Klasse :=
  if 3500 < massekg then .schweresNutzfahrzeug
  else match b with
    | .personen n => if n ≤ 8 then .personenkraftwagen else .kleinbus
    | .gueter => .leichtesGewerblichesNutzfahrzeug

/-! ## Tarife (§ 58c) -/

/-- Zeiträume einer Benützungsgebühr. -/
inductive Zeitraum where
  | tag
  | woche
  | zehnTage
  | monat
  | zweiMonate
  | jahr
  deriving DecidableEq, Repr

/-- **§ 58c Abs 2 Satz 2 und Abs 3 Satz 2**: Höchster Anteil am Jahrestarif in Prozent. `none`, wo der Text keinen nennt (Jahr; bei
    schweren Nutzfahrzeugen zehn Tage und zwei Monate).
    @key 20000752/p58c/abs2/satz2
    @key 20000752/p58c/abs3/satz2 -/
def deckelProzent : Klasse → Zeitraum → Option Nat
  | .schweresNutzfahrzeug, .monat => some 10
  | .schweresNutzfahrzeug, .woche => some 5
  | .schweresNutzfahrzeug, .tag => some 2
  | .schweresNutzfahrzeug, _ => none
  | _, .zweiMonate => some 30
  | _, .monat => some 19
  | _, .zehnTage => some 12
  | _, .woche => some 11
  | _, .tag => some 9
  | _, .jahr => none

/-- Hält der Tarif (in Cent) den Deckel des Jahrestarifs ein? `some none` = der Text setzt für diesen Zeitraum keinen Deckel; `none` vor
    dem 10. 8. 2024. Die Höchstsätze der Richtlinie 1999/62/EG sind nicht geprüft.
    @key 20000752/p58c/abs2/satz2
    @key 20000752/p58c/abs3/satz2 -/
def tarifImDeckel (tag : Datum) (k : Klasse) (z : Zeitraum) (tarifCent jahrCent : Nat) : Option (Option Bool) :=
  seit ab2024 tag ((deckelProzent k z).map (fun p => decide (tarifCent * 100 ≤ p * jahrCent)))

/-- **§ 58c Abs 2 Satz 1 und Abs 3 Satz 1**: Werden alle vorgeschriebenen Zeiträume angeboten? Schwer: Tag, Woche, Monat und Jahr. Leicht:
    Tag, Woche oder zehn Tage, Monat oder zwei Monate, Jahr.
    @key 20000752/p58c/abs2/satz1
    @key 20000752/p58c/abs3/satz1 -/
def angebotVollstaendig (k : Klasse) (angeboten : Zeitraum → Bool) : Bool :=
  match k with
  | .schweresNutzfahrzeug => angeboten .tag && angeboten .woche && angeboten .monat && angeboten .jahr
  | _ => angeboten .tag && (angeboten .woche || angeboten .zehnTage) && (angeboten .monat || angeboten .zweiMonate) && angeboten .jahr

/-- **§ 58c Abs 3 Satz 3**: Sind die Sätze für leichte gewerbliche Nutzfahrzeuge zulässig, wenn sie sich von denen für
    Personenkraftwagen unterscheiden? Dann müssen sie höher sein.
    @key 20000752/p58c/abs3/satz3 -/
def gewerbeTarifZulaessig (gewerbeCent pkwCent : Nat) : Bool := decide (gewerbeCent = pkwCent ∨ pkwCent < gewerbeCent)

/-! ## Befreiungen und Schuldner (§ 58b) -/

/-- Fahrzeuge und Personen des § 58b Abs 7. -/
inductive Befreiung where
  | sicherheitsdienst
  | feuerwehr
  | behoerde
  | heer
  | rettung
  /-- Pannenfahrzeug; `imEinsatz` gehört nach dem Satzbau zu diesem Fall. -/
  | pannenfahrzeug (imEinsatz : Bool)
  /-- Gelenkt oder als Mitfahrer benützt von einer Person mit Ausweis nach § 29b Abs 1 StVO oder vergleichbarem Ausweis. -/
  | ausweis29b (k : Klasse)
  | keine
  deriving DecidableEq, Repr

/-- **§ 58b Abs 7**: Darf keine Gebühr verlangt werden?
    @key 20000752/p58b/abs7 -/
def befreit (tag : Datum) (b : Befreiung) : Option Bool :=
  seit ab2024 tag (match b with
    | .sicherheitsdienst | .feuerwehr | .behoerde | .heer | .rettung => true
    | .pannenfahrzeug e => e
    | .ausweis29b k => k == .personenkraftwagen
    | .keine => false)

/-- Wer die Gebühr schuldet. -/
inductive Schuldner where
  | lenker
  | zulassungsbesitzer
  deriving DecidableEq, Repr

/-- **§ 58b Abs 8 Satz 2**: Der Lenker, sofern er feststellbar ist, sonst der Zulassungsbesitzer.
    @key 20000752/p58b/abs8/satz2
    @nicht-modelliert 20000752/p58b/abs8/satz1: Die Schuld entsteht mit dem Beginn der Benützung; ohne eigene Rechnung.
    @nicht-modelliert 20000752/p58b/abs8/satz3: Hinweisschild am Beginn der Strecke. -/
def schuldner (tag : Datum) (lenkerFeststellbar : Bool) : Option Schuldner :=
  seit ab2024 tag (if lenkerFeststellbar then .lenker else .zulassungsbesitzer)

/-! ## Einhebung (§ 58b Abs 1, 2, 4, 6) -/

/-- Art der Straße nach § 58b Abs 1 und 2. -/
inductive Strasse where
  /-- Landes- oder Gemeindestraße: nur ohne Bundes-Mautabgabe und bei sachlich gerechtfertigter Gebühr. -/
  | landesOderGemeinde (bundesmaut : Bool) (hoherAufwandRechtfertigt : Wertung)
  /-- Genossenschaftsstraße; `mitglied`: der Benützer ist Mitglied der Genossenschaft. -/
  | genossenschaft (privateRechteEntgegen mitglied : Bool)
  /-- Öffentliche Privatstraße; `kfzGewidmet`: dem Gemeingebrauch durch Kraftfahrzeuge gewidmet (§ 30 Abs 2 Satz 2). -/
  | privat (privateRechteEntgegen kfzGewidmet : Bool)
  deriving DecidableEq, Repr

/-- **§ 58b Abs 1, 2 und § 30 Abs 2 Satz 2**: Steht § 58b der Einhebung von diesem Benützer nicht entgegen? `ja` heißt nur das:
    Abs 3 bis 7, der Kostendeckel und auf Genossenschafts- und Privatstraßen die Genehmigung (§ 58e) kommen dazu. `offen` ohne
    Kraftfahrzeug (§ 58a lit a und b kennen beide Gebühren nur für Kraftfahrzeuge, Abs 2 spricht von Fahrzeugen; nur Mitglieder
    sind auf Genossenschaftsstraßen jedenfalls ausgenommen) und auf einer Privatstraße, die nicht dem Kraftfahrzeugverkehr gewidmet
    ist: Dort gilt der 12. Abschnitt samt § 58b nicht, er erlaubt und verbietet nichts.
    @key 20000752/p58b/abs1
    @key 20000752/p58b/abs2
    @key 20000752/p30/abs2/satz2 -/
def einhebungNichtAusgeschlossen (tag : Datum) (s : Strasse) (kraftfahrzeug : Bool) : Option Wertung :=
  seit ab2024 tag (match s with
    | .landesOderGemeinde maut w => if !kraftfahrzeug then .offen else if maut then .nein else w
    | .genossenschaft r m => if m then .nein else if !kraftfahrzeug then .offen else .ofBool (!r)
    | .privat r w => if !w || !kraftfahrzeug then .offen else .ofBool (!r))

/-- **§ 58b Abs 4**: Dürfen für denselben Abschnitt und dieselbe Fahrzeugklasse beide Arten zugleich verlangt werden? Nie.
    @key 20000752/p58b/abs4 -/
def doppelteErhebungZulaessig (maut benuetzung : Bool) : Bool := !(maut && benuetzung)

/-- **§ 58b Abs 6**: Halten die voraussichtlichen Einnahmen eines Zeitraums den Kostendeckel ein? Kosten sind Erhaltung samt Tilgung;
    bei Genossenschafts- und Privatstraßen wird der Anteil der Mitglieder bzw. des Erhalters abgezogen (`eigenCent`, sonst ohne
    Wirkung). Cent.
    @key 20000752/p58b/abs6 -/
def einnahmenImDeckel (tag : Datum) (genossenschaftOderPrivat : Bool) (einnahmenCent kostenCent eigenCent : Nat) : Option Bool :=
  seit ab2024 tag (decide (einnahmenCent ≤ kostenCent - if genossenschaftOderPrivat then eigenCent else 0))

/-! ## Gleichbehandlung (§ 58b Abs 5) -/

/-- Die vier Umstände, die nach § 58b Abs 5 zu keiner unterschiedlichen Behandlung führen dürfen. -/
inductive Merkmal where
  | staatsangehoerigkeit
  | niederlassung
  | zulassung
  /-- Ausgangs- oder Zielpunkt der Fahrt; lit d nennt nur die Fahrt eines Verkehrsunternehmers. -/
  | ausgangOderZiel (verkehrsunternehmer : Bool)
  | anderes
  deriving DecidableEq, Repr

/-- **§ 58b Abs 5**: Verbietet dieser Absatz eine unterschiedliche Behandlung nach dem Umstand? `false` heißt nur: Abs 5 nennt ihn
    nicht (Abs 3 bleibt).
    @key 20000752/p58b/abs5
    @nicht-modelliert 20000752/p58b/abs3: Wertung über Diskriminierung und Wettbewerbsverzerrung; Teil der Eingabe `vorgaben`.
    @nicht-modelliert 20000752/p58b/abs9: Streit zwischen Erhalter und Benützer geht auf den ordentlichen Rechtsweg.
    @nicht-modelliert 20000752/p58c/abs1: Verhältnis zur Dauer der Benützung ist eine Wertung; Teil der Eingabe `hoehe`.
    @nicht-modelliert 20000752/p58g/abs1: Weg der Registerabfrage über die Nationale Kontaktstelle.
    @nicht-modelliert 20000752/p58g/abs2: Inhalt nach der Richtlinie (EU) 2019/520 (nicht gelesen) und Sprache des Schreibens.
    @nicht-modelliert 20000752/p58g/abs4: Die Bezirkshauptmannschaft wendet im Strafverfahren Abs 1 und 2 sinngemäß an, nicht Abs 3. -/
def nachAbs5Verboten (tag : Datum) (m : Merkmal) : Option Bool :=
  seit ab2024 tag (match m with
    | .staatsangehoerigkeit | .niederlassung | .zulassung => true
    | .ausgangOderZiel verkehrsunternehmer => verkehrsunternehmer
    | .anderes => false)

/-! ## Genehmigung (§§ 58e und 68) -/

/-- **§ 58e Abs 1**: Braucht die Gebühr eine Genehmigung der Behörde nach dieser Bestimmung? Auf Genossenschaftsstraßen und auf
    öffentlichen Privatstraßen, die dem Kraftfahrzeugverkehr gewidmet sind; auf anderen gilt § 58e nicht (§ 30 Abs 2 Satz 2), `false`
    heißt dort nicht, dass eine Gebühr erlaubt wäre.
    @key 20000752/p58e/abs1 -/
def genehmigungNoetig (tag : Datum) : Strasse → Option Bool
  | .landesOderGemeinde _ _ => seit ab2024 tag false
  | .genossenschaft _ _ => seit ab2024 tag true
  | .privat _ kfzGewidmet => seit ab2024 tag kfzGewidmet

/-- **§ 58e Abs 2**: Ist die Genehmigung zu erteilen? Wenn die Vorgaben des § 58b Abs 1 bis 5 und 7 (`vorgaben`), die Höhe nach § 58b Abs 6
    und bei Benützungsgebühren § 58c (`hoehe`) und das System nach § 58d (`system`) stimmen. `nein` heißt nur: keine Pflicht nach Abs 2.
    @key 20000752/p58e/abs2 -/
def genehmigungZuErteilen (tag : Datum) (vorgaben hoehe system : Wertung) : Option Wertung :=
  seit ab2024 tag (Wertung.und vorgaben (Wertung.und hoehe system))

/-- **§ 68 Satz 1**: Gilt eine Genehmigung nach § 24 Abs 3 oder § 32 Abs 3 alter Fassung als Genehmigung nach § 58e? Wenn sie beim
    Inkrafttreten (10. 8. 2024) aufrecht war.
    @key 20000752/p68/t1/satz1
    @key 20000752/p68/t1/satz3 -/
def altgenehmigungGiltAls58e (nachAltemRecht aufrechtBeimInkrafttreten : Bool) : Bool :=
  nachAltemRecht && aufrechtBeimInkrafttreten

/-- **§ 58e Abs 3 und § 68 Satz 2**: Ist die Genehmigung zu widerrufen, wenn der Behörde Folgendes bekannt wird? Wenn die Einnahmen die
    Aufwendungen erheblich übersteigen; bei Altgenehmigungen auch, wenn die Voraussetzungen des § 58e Abs 2 fehlen. `nein` heißt nur:
    kein Widerruf nach diesen Sätzen.
    @key 20000752/p58e/abs3
    @key 20000752/p68/t1/satz2
    @key 20000752/p68/t1/satz4 -/
def zuWiderrufen (tag : Datum) (altgenehmigung : Bool) (voraussetzungenFehlen einnahmenErheblichUeber : Wertung) : Option Wertung :=
  seit ab2024 tag (Wertung.oder einnahmenErheblichUeber (Wertung.und (.ofBool altgenehmigung) voraussetzungenFehlen))

/-! ## Ersatzgebühr (§ 58g Abs 3) -/

/-- **§ 58g Abs 3**: Darf die Ersatzgebühr so hoch sein? Höchstens 100 Euro.
    @key 20000752/p58g/abs3 -/
def ersatzgebuehrZulaessig (tag : Datum) (betragCent : Nat) : Option Bool :=
  seit ab2024 tag (decide (betragCent ≤ 10000))

/-- **§ 58g Abs 3 letzter Halbsatz**: Muss der Straßenerhalter von weiteren rechtlichen Schritten absehen? Nach Entrichtung ja; vorher
    sagt der Text nichts (`none`).
    @key 20000752/p58g/abs3 -/
def schritteAusgeschlossen (bezahlt : Bool) : Option Bool := if bezahlt then some true else none

/-! ## Sätze -/

/-- **Der Ausweis nach § 29b StVO befreit nur im Personenkraftwagen.** Im Kleinbus und im Lieferwagen nach dem Wortlaut nicht.
    Ausgewiesen: entfaltet die Definition. -/
theorem ausweis_befreit_nur_im_pkw (tag : Datum) (h : tag.lt ab2024 = false) (k : Klasse) :
    befreit tag (.ausweis29b k) = some true ↔ k = .personenkraftwagen := by
  cases k <;> simp [befreit, seit, h]

example : befreit ⟨2026, 6, 1⟩ (.ausweis29b (klasse 2000 (.personen 8))) = some true :=
  (ausweis_befreit_nur_im_pkw _ (by decide) _).2 (by decide)

/-- **Ein Tagestarif für schwere Nutzfahrzeuge ist genau bis 2 % des Jahrestarifs im Deckel.** Ausgewiesen: entfaltet die
    Definition. -/
theorem tagestarif_deckel_schwer (tag : Datum) (h : tag.lt ab2024 = false) (t j : Nat) :
    tarifImDeckel tag .schweresNutzfahrzeug .tag t j = some (some (decide (t * 100 ≤ 2 * j))) := by
  simp [tarifImDeckel, seit, h, deckelProzent]

-- Jahrestarif 1 000 Euro: Tagestarif 20 Euro ja, 20,01 Euro nein.
example : tarifImDeckel ⟨2026, 1, 1⟩ .schweresNutzfahrzeug .tag 2000 100000 = some (some true) :=
  by rw [tagestarif_deckel_schwer _ (by decide)]; decide
example : tarifImDeckel ⟨2026, 1, 1⟩ .schweresNutzfahrzeug .tag 2001 100000 = some (some false) := by decide

/-- **Wo beide eine Zahl haben, ist der Deckel für schwere Nutzfahrzeuge strenger als der für Personenkraftwagen.** -/
theorem deckel_schwer_strenger (z : Zeitraum) (s l : Nat) (hs : deckelProzent .schweresNutzfahrzeug z = some s)
    (hl : deckelProzent .personenkraftwagen z = some l) : s < l := by
  cases z <;> simp [deckelProzent] at hs hl <;> omega

example : (2 : Nat) < 9 := deckel_schwer_strenger .tag 2 9 rfl rfl

-- Grenze 3,5 t: 3 500 kg leicht, 3 501 kg schwer; acht Fahrgäste Pkw, neun Kleinbus.
example : klasse 3500 .gueter = .leichtesGewerblichesNutzfahrzeug ∧ klasse 3501 .gueter = .schweresNutzfahrzeug ∧
    klasse 3000 (.personen 8) = .personenkraftwagen ∧ klasse 3000 (.personen 9) = .kleinbus ∧
    klasse 3501 (.personen 1) = .schweresNutzfahrzeug := by decide
-- Deckel aller Klassen an der Grenze (Jahr 100 Euro).
example : tarifImDeckel ⟨2026, 1, 1⟩ .personenkraftwagen .tag 900 10000 = some (some true) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .personenkraftwagen .tag 901 10000 = some (some false) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .kleinbus .woche 1100 10000 = some (some true) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .kleinbus .woche 1101 10000 = some (some false) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .leichtesGewerblichesNutzfahrzeug .zehnTage 1200 10000 = some (some true) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .leichtesGewerblichesNutzfahrzeug .zehnTage 1201 10000 = some (some false) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .personenkraftwagen .monat 1900 10000 = some (some true) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .personenkraftwagen .monat 1901 10000 = some (some false) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .personenkraftwagen .zweiMonate 3000 10000 = some (some true) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .personenkraftwagen .zweiMonate 3001 10000 = some (some false) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .schweresNutzfahrzeug .woche 500 10000 = some (some true) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .schweresNutzfahrzeug .woche 501 10000 = some (some false) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .schweresNutzfahrzeug .monat 1000 10000 = some (some true) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .schweresNutzfahrzeug .monat 1001 10000 = some (some false) ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .schweresNutzfahrzeug .zehnTage 9999 10000 = some none ∧
    tarifImDeckel ⟨2026, 1, 1⟩ .personenkraftwagen .jahr 9999 10000 = some none ∧
    tarifImDeckel ⟨2024, 8, 9⟩ .personenkraftwagen .tag 1 10000 = none := by decide
example : angebotVollstaendig .schweresNutzfahrzeug (fun z => z != .zehnTage && z != .zweiMonate) = true ∧
    angebotVollstaendig .schweresNutzfahrzeug (fun z => z != .woche) = false ∧
    angebotVollstaendig .personenkraftwagen (fun z => z != .woche && z != .monat) = true ∧
    angebotVollstaendig .kleinbus (fun z => z != .woche && z != .zehnTage) = false ∧
    angebotVollstaendig .personenkraftwagen (fun z => z != .monat && z != .zweiMonate) = false ∧
    angebotVollstaendig .personenkraftwagen (fun z => z != .jahr) = false ∧
    angebotVollstaendig .personenkraftwagen (fun z => z != .tag) = false := by decide
example : gewerbeTarifZulaessig 1000 1000 = true ∧ gewerbeTarifZulaessig 1001 1000 = true ∧
    gewerbeTarifZulaessig 999 1000 = false := by decide
example : befreit ⟨2026, 1, 1⟩ .rettung = some true ∧ befreit ⟨2026, 1, 1⟩ (.pannenfahrzeug true) = some true ∧
    befreit ⟨2026, 1, 1⟩ (.pannenfahrzeug false) = some false ∧ befreit ⟨2026, 1, 1⟩ .keine = some false ∧
    befreit ⟨2026, 1, 1⟩ (.ausweis29b .kleinbus) = some false ∧ befreit ⟨2024, 8, 9⟩ .rettung = none ∧
    befreit ⟨2024, 8, 10⟩ .heer = some true := by decide
example : schuldner ⟨2026, 1, 1⟩ true = some .lenker ∧ schuldner ⟨2026, 1, 1⟩ false = some .zulassungsbesitzer ∧
    schuldner ⟨2024, 1, 1⟩ false = none := by decide
example : einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.landesOderGemeinde false .ja) true = some .ja ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.landesOderGemeinde true .ja) true = some .nein ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.landesOderGemeinde false .nein) true = some .nein ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.landesOderGemeinde false .ja) false = some .offen ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.genossenschaft false false) true = some .ja ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.genossenschaft false false) false = some .offen ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.genossenschaft false true) false = some .nein ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.genossenschaft false true) true = some .nein ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.genossenschaft true false) true = some .nein ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.privat false true) true = some .ja ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.privat false false) true = some .offen ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.privat false true) false = some .offen ∧
    einhebungNichtAusgeschlossen ⟨2026, 1, 1⟩ (.privat true true) true = some .nein := by decide
example : doppelteErhebungZulaessig true true = false ∧ doppelteErhebungZulaessig true false = true ∧
    doppelteErhebungZulaessig false true = true := by decide
example : einnahmenImDeckel ⟨2026, 1, 1⟩ false 1000 1000 300 = some true ∧
    einnahmenImDeckel ⟨2026, 1, 1⟩ false 1001 1000 0 = some false ∧
    einnahmenImDeckel ⟨2026, 1, 1⟩ true 700 1000 300 = some true ∧
    einnahmenImDeckel ⟨2026, 1, 1⟩ true 701 1000 300 = some false := by decide
example : genehmigungNoetig ⟨2026, 1, 1⟩ (.privat false true) = some true ∧
    genehmigungNoetig ⟨2026, 1, 1⟩ (.privat false false) = some false ∧
    genehmigungNoetig ⟨2026, 1, 1⟩ (.genossenschaft false false) = some true ∧
    genehmigungNoetig ⟨2026, 1, 1⟩ (.landesOderGemeinde false .ja) = some false := by decide
example : genehmigungZuErteilen ⟨2026, 1, 1⟩ .ja .ja .ja = some .ja ∧ genehmigungZuErteilen ⟨2026, 1, 1⟩ .ja .ja .nein = some .nein ∧
    genehmigungZuErteilen ⟨2026, 1, 1⟩ .nein .ja .ja = some .nein ∧ genehmigungZuErteilen ⟨2026, 1, 1⟩ .ja .nein .ja = some .nein ∧
    genehmigungZuErteilen ⟨2026, 1, 1⟩ .ja .offen .ja = some .offen := by decide
example : altgenehmigungGiltAls58e true true = true ∧ altgenehmigungGiltAls58e true false = false ∧
    altgenehmigungGiltAls58e false true = false := by decide
example : zuWiderrufen ⟨2026, 1, 1⟩ false .ja .nein = some .nein ∧ zuWiderrufen ⟨2026, 1, 1⟩ true .ja .nein = some .ja ∧
    zuWiderrufen ⟨2026, 1, 1⟩ true .nein .nein = some .nein ∧ zuWiderrufen ⟨2026, 1, 1⟩ false .nein .ja = some .ja ∧
    zuWiderrufen ⟨2026, 1, 1⟩ true .offen .nein = some .offen := by decide
example : ersatzgebuehrZulaessig ⟨2026, 1, 1⟩ 10000 = some true ∧ ersatzgebuehrZulaessig ⟨2026, 1, 1⟩ 10001 = some false ∧
    schritteAusgeschlossen true = some true ∧ schritteAusgeschlossen false = none := by decide

example : nachAbs5Verboten ⟨2026, 1, 1⟩ .staatsangehoerigkeit = some true ∧ nachAbs5Verboten ⟨2026, 1, 1⟩ .niederlassung = some true ∧
    nachAbs5Verboten ⟨2026, 1, 1⟩ .zulassung = some true ∧ nachAbs5Verboten ⟨2026, 1, 1⟩ (.ausgangOderZiel true) = some true ∧
    nachAbs5Verboten ⟨2026, 1, 1⟩ (.ausgangOderZiel false) = some false ∧
    nachAbs5Verboten ⟨2026, 1, 1⟩ .anderes = some false := by decide

end AustrianLawLean.VbgStrG.Gebuehren
