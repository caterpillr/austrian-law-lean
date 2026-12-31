import AustrianLawLean.StmkVolksrechteG.Versammlung

/-!
# Steiermärkisches Volksrechtegesetz, Landesebene: Petitions- und Beschwerderecht (§§ 110 bis 115)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Volksrechtegesetz (Gesetzesnummer 20000542), Gesamtfassung in Kraft am 29. Dezember 2026, abgerufen am
28. Dezember 2026, CC BY 4.0. Fassung je Bestimmung: § 110 `LST40035192`, § 111 `LST40009079`, § 114 `LST40035198`, § 115 `LST40035193`.

Wortlaut (Auszug):

* § 110 Abs 2: „Die Eingabe muss ein Begehren oder eine Anregung allgemeiner Art zum Gegenstand haben. Sie muss den Namen, die Adresse und
  die eigenhändige Unterschrift der Petitionswerberinnen/Petitionswerber enthalten.“
* § 111 Abs 3: „Bei schriftlichen Eingaben an andere Organe des Landes, die nicht umgehend behandelt werden können, ist dem Unterzeichner
  der Eingabe innerhalb von zwei Wochen schriftlich mitzuteilen, daß seine Eingabe eingelangt ist, wer der Sachbearbeiter ist und wo dieser
  erreicht werden kann.“
* § 111 Abs 4: „Gibt der Unterzeichner keine Erläuterung ab, ist das Organ nicht verpflichtet, die Eingabe weiter zu behandeln.“
* § 115 Abs 1: „Beschwerden, die bei einem unzuständigen Organ eingebracht worden sind, sind unverzüglich an das zuständige Organ
  weiterzuleiten. Wurde eine Beschwerde mündlich bei einem unzuständigen Organ vorgebracht, ist der Beschwerdeführer an das zuständige
  Organ zu verweisen.“

## Geltungsbeginn

Modelliert ist die Fassung vom 29. Dezember 2026. Laut RIS stammen die heutigen Fassungen der §§ 110, 114 und 115 vom 1. September 2025 (LGBl.
Nr. 69/2025; § 195 Abs 12 nennt davon nur § 115 Abs 1 Satz 1), § 111 gilt seit 1. Jänner 1987. Verglichen: § 110 Abs 2 lautet in der Fassung
seit 1. September 2017 (`LST40021358`) gleich; § 115 Abs 1 Satz 2 und 3 und § 114 lauten in den Fassungen seit 12. Oktober 1990 (`LST40009083`,
`LST40009082`) gleich. Nur Satz 1 des § 115 Abs 1 nannte damals die Amtsverschwiegenheit statt der Geheimhaltungspflichten. Die mit `…Ab`
gekennzeichneten Funktionen geben vor diesen Daten `none`; die übrigen rechnen nach der heutigen Fassung.

## Lesarten

* **§ 110 Abs 2 Satz 3 („Im Hinblick auf § 32 Abs. 4 der Geschäftsordnung des Landtages“):** Vor- und Familienname, Geburtsdatum und
  steirische Wohnadresse werden bei Eingaben an den Landtag verlangt. Der Satz sagt „die Eingabe“; ob er auch für Eingaben an andere
  Organe gilt, ist am Wortlaut nicht sicher: Fehlen die Angaben dort, ist das Ergebnis `offen`.
* **§ 115 Abs 1 Satz 2 und 3:** Lesart: Bei mündlicher Beschwerde tritt das Verweisen an die Stelle der Weiterleitung (Satz 2 ist
  allgemein gefasst, Satz 3 regelt den mündlichen Fall eigens).
* **§ 111 Abs 3:** Die Mitteilung schuldet nur, wer die Eingabe nicht umgehend behandeln kann; für den Landtag gilt Abs 2 (Ausschuss).
* **§ 111 Abs 4, § 114 Abs 2, § 115 Abs 1 Satz 1, Abs 4 und 5:** gleichlautend mit §§ 182 Abs 3, 185 Abs 2 und 186 für die Gemeinde; die dortigen
  Funktionen werden übernommen (`eingabeBehandlungEntfaellt`, `beschwerdeZuBehandeln`, `punktAufzuklaeren`, `beschwerdeMitteilung`,
  `beschwerdeBehandlungEntfaellt`), Fristen nach § 190.

## Rechtsprechung

Abgefragt am 30. Dezember 2026: ‚VolksrechteG Stmk 1986‘ bei Vwgh (Rechtssätze, alle 12 Treffer gesehen) und Lvwg (21 Treffer), am
28. Dezember 2026 bei Vfgh und Justiz (null Treffer).

* VwGH 9. 8. 2021, Ra 2021/03/0053, ECLI:AT:VWGH:2021:RA2021030053.L03 (§ 111 Abs 1): Die Vorschriften zur Petition räumen keinen
  inhaltlichen Erledigungsanspruch ein. Das Modell rechnet keinen.
* VwGH 19. 6. 2020, Ra 2019/06/0176, ECLI:AT:VWGH:2020:RA2019060176.L02 (§ 114): Aus § 114 folgt keine Zuständigkeit des
  Verwaltungsgerichtes für eine Verhaltensbeschwerde.
* VwGH 28. 1. 2010, 2009/12/0211, ECLI:AT:VWGH:2010:2009120211.X02 (§§ 114, 115 Abs 1 idF LGBl. Nr. 74/1990): Rechte gibt § 114 nur dem,
  der sich beschwert, nicht einem davon betroffenen Beamten.

## Nicht modelliert

* § 110 Abs 1 und 3 (Recht für jedermann, Verwaltungsrecht unberührt), § 111 Abs 1 („umgehend“ ohne Zahl) und Abs 2 (Petitionsausschuss,
  Geschäftsordnung), § 112 (Jahresbericht), § 115 Abs 2 und 3 (Hinweis auf Maßnahmen, keine Landesverwaltungsabgaben).
* @nicht-modelliert 20000542/p110/abs1: Eingaberecht für jedermann.
* @nicht-modelliert 20000542/p110/abs3: Verwaltungsrecht bleibt unberührt.
* @nicht-modelliert 20000542/p111/abs1: „umgehend“ ohne Frist in Zahlen.
* @nicht-modelliert 20000542/p111/abs2: Petitionsausschuss nach der Geschäftsordnung des Landtages.
* @nicht-modelliert 20000542/p115/abs2: Hinweis auf getroffene Maßnahmen.
* @nicht-modelliert 20000542/p115/abs3: keine Landesverwaltungsabgaben, ohne Rechenregel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 110, 111, 114, 115 Stmk VolksrechteG (Petitionen und Beschwerden an das Land) | `eingabe_land_grenze`, `weiterleitung_grenze`

namespace AustrianLawLean.StmkVolksrechteG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Petition (§§ 110, 111) -/

/-- Die Angaben einer Eingabe an ein Organ des Landes. -/
structure LandesEingabe where
  anLandtag : Bool
  begehrenAllgemeinerArt : Wertung
  name : Bool
  adresse : Bool
  unterschrift : Bool
  geburtsdatum : Bool
  wohnsitzSteiermark : Bool

/-- § 110 Abs 2: Entspricht die Eingabe den Anforderungen?
    @key 20000542/p110/abs2 -/
def eingabeLandErfuellt (e : LandesEingabe) : Wertung :=
  Wertung.und e.begehrenAllgemeinerArt
    (Wertung.und (Wertung.ofBool (e.name && e.adresse && e.unterschrift))
      (if e.geburtsdatum && e.wohnsitzSteiermark then .ja else if e.anLandtag then .nein else .offen))

/-- Eine Eingabe an den Landtag ohne steirischen Wohnsitz erfüllt die Anforderungen nicht. -/
theorem landtag_braucht_wohnsitz (e : LandesEingabe) (h : e.anLandtag = true) (w : e.wohnsitzSteiermark = false) :
    eingabeLandErfuellt e = .nein := by
  cases e with
  | mk l b n a u g s =>
    simp_all [eingabeLandErfuellt]
    cases b <;> cases n <;> cases a <;> cases u <;> rfl

/-- Muster: vollständige Petition an den Landtag. -/
def musterEingabe : LandesEingabe :=
  { anLandtag := true, begehrenAllgemeinerArt := .ja, name := true, adresse := true, unterschrift := true, geburtsdatum := true,
    wohnsitzSteiermark := true }

example : eingabeLandErfuellt { musterEingabe with wohnsitzSteiermark := false } = .nein := landtag_braucht_wohnsitz _ rfl rfl

theorem eingabe_land_grenze :
    eingabeLandErfuellt musterEingabe = .ja ∧
    eingabeLandErfuellt { musterEingabe with name := false } = .nein ∧
    eingabeLandErfuellt { musterEingabe with adresse := false } = .nein ∧
    eingabeLandErfuellt { musterEingabe with unterschrift := false } = .nein ∧
    eingabeLandErfuellt { musterEingabe with geburtsdatum := false } = .nein ∧
    eingabeLandErfuellt { musterEingabe with anLandtag := false, geburtsdatum := false } = .offen ∧
    eingabeLandErfuellt { musterEingabe with anLandtag := false, wohnsitzSteiermark := false } = .offen ∧
    eingabeLandErfuellt { musterEingabe with anLandtag := false } = .ja ∧
    eingabeLandErfuellt { musterEingabe with begehrenAllgemeinerArt := .nein } = .nein ∧
    eingabeLandErfuellt { musterEingabe with begehrenAllgemeinerArt := .offen } = .offen := by decide

/-- § 111 Abs 3: Mitteilung binnen zwei Wochen nur an andere Organe als den Landtag, bei schriftlichen, nicht umgehend behandelten
    Eingaben; `none` heißt: nach dieser Bestimmung nicht geschuldet.
    @key 20000542/p111/abs3 -/
def eingangsmitteilungLand (anLandtag : Bool) (zuBehandeln : Wertung) (schriftlich umgehendBehandelt : Bool)
    (eingang mitteilung : Datum) : Option Wertung :=
  if anLandtag then none else eingangsmitteilung zuBehandeln schriftlich umgehendBehandelt eingang mitteilung

theorem eingangsmitteilung_land_grenze :
    eingangsmitteilungLand false .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    eingangsmitteilungLand false .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein ∧
    eingangsmitteilungLand true .ja true false ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = none ∧
    eingangsmitteilungLand false .ja true true ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = none ∧
    eingangsmitteilungLand false .ja false false ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = none := by decide +kernel

/-- § 111 Abs 4: ohne Erläuterung nach Einladung mit Hinweis ist das Organ nicht verpflichtet, weiterzubehandeln.
    @key 20000542/p111/abs4 -/
theorem eingabe_land_erlaeuterung :
    eingabeBehandlungEntfaellt true true true .ja = .ja ∧ eingabeBehandlungEntfaellt true true true .nein = .nein ∧
    eingabeBehandlungEntfaellt true true false .ja = .offen ∧ eingabeBehandlungEntfaellt true false true .ja = .nein := by decide

/-! ## Beschwerde (§§ 114, 115) -/

/-- § 114 Abs 1 und 2: Beschwerde in Angelegenheiten des selbständigen Wirkungsbereiches des Landes, mit Name und Adresse, anonym nicht.
    @key 20000542/p114/abs1
    @key 20000542/p114/abs2 -/
theorem beschwerde_land_grenze :
    beschwerdeZuBehandeln false true .ja = .ja ∧ beschwerdeZuBehandeln true true .ja = .nein ∧
    beschwerdeZuBehandeln false true .nein = .nein ∧ beschwerdeZuBehandeln false false .ja = .offen := by decide

/-- Was mit einer Beschwerde bei einem Organ zu tun ist (§ 115 Abs 1 Satz 2 und 3). -/
inductive Zustaendigkeitsfolge where
  | aufklaeren
  | weiterleiten
  | verweisen
  deriving DecidableEq, Repr

/-- § 115 Abs 1: beim unzuständigen Organ eingebracht: weiterzuleiten; mündlich vorgebracht: an das zuständige Organ zu verweisen.
    @key 20000542/p115/abs1 -/
def beschwerdeWeiterleitung (zustaendig muendlich : Bool) : Zustaendigkeitsfolge :=
  if zustaendig then .aufklaeren else if muendlich then .verweisen else .weiterleiten

theorem weiterleitung_grenze :
    beschwerdeWeiterleitung true true = .aufklaeren ∧ beschwerdeWeiterleitung true false = .aufklaeren ∧
    beschwerdeWeiterleitung false true = .verweisen ∧ beschwerdeWeiterleitung false false = .weiterleiten := by decide

/-- § 115 Abs 1 Satz 1, Abs 4 und 5: Aufklärung je Punkt, die Zwei-Wochen-Mitteilung und die Befreiung nach Fristversäumnis (mindestens 14 Tage, angemessen), wie § 186.
    @key 20000542/p115/abs1/satz1
    @key 20000542/p115/abs4
    @key 20000542/p115/abs5 -/
theorem beschwerde_land_fristen :
    punktAufzuklaeren .ja = .nein ∧ punktAufzuklaeren .nein = .ja ∧
    beschwerdeMitteilung false ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = some .ja ∧
    beschwerdeMitteilung false ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = some .nein ∧
    beschwerdeBehandlungEntfaellt true true true false true 14 .ja = .ja ∧
    beschwerdeBehandlungEntfaellt true true true false true 13 .ja = .nein := by decide +kernel

/-! ## Fassungsgrenzen -/

/-- § 110 Abs 2: gleichlautend seit 1. September 2017. -/
def eingabeLandErfuelltAb (stichtag : Datum) (e : LandesEingabe) : Option Wertung :=
  mitFassung ⟨2017, 9, 1⟩ stichtag (eingabeLandErfuellt e)

/-- § 115 Abs 1 Satz 2 und 3: gleichlautend seit 12. Oktober 1990. -/
def beschwerdeWeiterleitungAb (stichtag : Datum) (zustaendig muendlich : Bool) : Option Zustaendigkeitsfolge :=
  mitFassung ⟨1990, 10, 12⟩ stichtag (beschwerdeWeiterleitung zustaendig muendlich)

theorem eingaben_land_fassung_grenze :
    eingabeLandErfuelltAb ⟨2017, 8, 31⟩ musterEingabe = none ∧ eingabeLandErfuelltAb ⟨2017, 9, 1⟩ musterEingabe = some .ja ∧
    beschwerdeWeiterleitungAb ⟨1990, 10, 11⟩ false false = none ∧
    beschwerdeWeiterleitungAb ⟨1990, 10, 12⟩ false false = some .weiterleiten := by decide +kernel

end AustrianLawLean.StmkVolksrechteG
