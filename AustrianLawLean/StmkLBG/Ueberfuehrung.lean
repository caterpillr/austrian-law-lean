import AustrianLawLean.StmkLBG.Grab

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010: Sarg, Thanatopraxie, Feuerbestattung und Überführung (StLBG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, LGBl. Nr. 78/2010, Gesetzesnummer 20000024, Fassung vom
28. Dezember 2026, CC BY 4.0. Fassung: § 19 (`LST40000220`), § 20 (`LST40000221`), § 22 (`LST40000223`), § 26
(`LST40000227`), § 27 (`LST40000228`), § 28 (`LST40000229`), § 31 (`LST40000232`).

**§ 19 Abs 2** (Auszug): „Für die Beerdigung sind dichtschließende Särge aus Holz oder gleichwertigem und nachweislich zur
Gänze verrottbarem Material zu verwenden, die den Zerfall der Leiche nicht behindern.“ Satz 2 und 3: „Die Friedhofsordnung
kann unter Festsetzung der hygienischen Voraussetzungen Friedhofsareale für Beerdigungen ohne Sarg freigeben. Bis zum
offenen Grab ist jedenfalls ein Sarg zu verwenden.“

**§ 19 Abs 3:** „In ausgemauerten Grabstellen (Grüften) dürfen nur Metallsärge, mit Metall ausgelegte Holzsärge oder
Holzsärge mit dichtschließenden Metallsärgen als Übersärge verwendet werden.“

**§ 19 Abs 4** (Auszug): „Für die Feuerbestattung sind Särge aus Holz oder hinsichtlich der Brennbarkeit gleichwertigen
Materialien zu verwenden;“

**§ 20** (Auszug): „Das darüber zu führende Protokoll ist von der Bestatterin/vom Bestatter mindestens zehn Jahre
aufzubewahren.“

**§ 22 Abs 2:** „Die Feuerbestattungsanstalt darf eine Leiche nur einäschern, wenn der amtliche Totenbeschauschein vorher
beigebracht wurde.“

**§ 26 Abs 2** Satz 1: „Die Bewilligung ist zu erteilen, wenn sanitätspolizeiliche Bedenken nicht entgegenstehen und bei
Überführung ins Ausland die Einhaltung der Bestimmungen über die internationale Überführung von Leichen gewährleistet ist.“

**§ 27 Abs 1:** „Die Überführung einer Leiche darf nur in einem geschlossenen Sarg erfolgen.“

**§ 31** Satz 1: „Soll eine enterdigte Leiche überführt werden, ist zugleich mit der Bewilligung zur Enterdigung auch die
Bewilligung zur Überführung unter Vorschreibung der erforderlichen sanitätspolizeilichen Auflagen zu erteilen.“

## Geltungsbeginn

Das Gesetz gilt seit 17. September 2010 (§ 46). Jede Funktion sagt für Tage davor nichts (`none`).

## Lesarten

* § 19 Abs 2: ‚dichtschließend‘, ‚zur Gänze verrottbar‘ (nachweislich) und ‚Zerfall nicht behindern‘ sind Voraussetzungen;
  ob ein anderes Material als Holz gleichwertig und zur Gänze verrottbar ist, sagt die Eingabe `gleichwertigVerrottbar`.
  Ein Metallsarg erfüllt das für die Erde nicht (Metall verrottet nicht zur Gänze).
* § 19 Abs 4: Metall ist nicht brennbar wie Holz; ob ein anderes Material der Brennbarkeit nach gleichwertig ist, ist eine
  Wertung.
* § 22 Abs 3: ‚kann … veranlassen‘ ist eine Befugnis; die Person ist eingeschränkt, die Veranlassung nicht angeordnet.
* § 26 Abs 2 Satz 1 ist eine gebundene Entscheidung: Liegen die Voraussetzungen vor, ist die Bewilligung zu erteilen. Der
  Totenbeschauschein ist nach Abs 1 beizulegen; fehlt er, sagt das Modell `offen` (der Antrag ist unvollständig, die
  Folge nennt das Gesetz nicht).
* § 27 Abs 2: Die Fahrzeuganforderungen regelt eine Verordnung der Landesregierung; `fahrzeugEntspricht` ist Eingabe.

## Befunde

* **Ein Metallsarg darf nicht in die Erde, in die Gruft schon (`metallsarg_erde_gruft`, ausgewiesen).**
* **Ist der Totenbeschauschein beigelegt, ist die Überführungsbewilligung zu erteilen, wenn keine sanitätspolizeilichen
  Bedenken bestehen und im Ausland die internationalen Regeln gesichert sind (`bewilligung_gebunden`).**

## Rechtsprechung

Zu diesen Bestimmungen keine einschlägige Entscheidung gefunden: Wortsuche am 28. Dezember 2026 bei VwGH und LVwG nach
‚Leichenbestattungsgesetz‘ (ab 2014 zwei Treffer, beide LVwG Tirol; zur Norm Stmk keine).

## Nicht modelliert

* § 19 Abs 1 (Pietät und Würde), § 20 Satz 1 und 3 im Übrigen (Räume), § 22 Abs 1 (Bewilligung der Feuerbestattungsanstalt
  selbst).
* § 26 Abs 2 Satz 2 und 3 (Auflagen, Ausfolgung des Scheins), § 28 Abs 2 im Übrigen (Zeitpunkt der Übergabe: ‚unmittelbar‘).
* § 29 und § 30 stehen in `StmkLBG.Grab` und `StmkLBG.Totenbeschau`.

@nicht-modelliert 20000024/p19/abs1: Pietät und Würde bei der Einsargung, ein Verhaltensmaßstab ohne eigene Rechtsfolge
@nicht-modelliert 20000024/p26/abs2/satz2: sanitätspolizeiliche Auflagen der Bewilligung, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p26/abs2/satz3: Ausfolgung des Totenbeschauscheins mit der Bewilligung, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p27/abs2/satz2: Verantwortung der Bestattungsunternehmen, in diesem Paket nicht modelliert
-/

-- Modultabelle: §§ 19, 20, 22, 26, 27, 28, 31 StLBG (Steiermark) | `bewilligung_gebunden`, `sarg_erde_gruft_feuer`, `metallsarg_erde_gruft` (ausgewiesen)

namespace AustrianLawLean.StmkLBG.Ueberfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkLBG.Grab (ab inKraft)

/-! ## § 19: Sarg -/

/-- Sargmaterial. -/
inductive Sarg where
  | holz
  /-- Anderes Material, weder Holz noch Metall. -/
  | anderesMaterial
  | metall
  /-- Holz, mit Metall ausgelegt. -/
  | holzMetallausgelegt
  /-- Holzsarg mit dichtschließendem Metallsarg als Übersarg. -/
  | holzMitMetallUebersarg
  deriving DecidableEq, Repr

/-- Wofür der Sarg verwendet wird. -/
inductive Zweck where
  | beerdigung
  | gruft
  | feuerbestattung
  deriving DecidableEq, Repr

/-- § 19 Abs 2 bis 4: Darf dieser Sarg verwendet werden? `dicht`: dichtschließend; `zerfallNichtBehindert`: behindert den
Zerfall nicht; `gleichwertigVerrottbar` (nur für `anderesMaterial` in der Erde): gleichwertig und nachweislich zur Gänze
verrottbar; `brennbarGleichwertig` (nur für anderes Material bei Feuerbestattung); `beigabenBrennbar` (nur
Feuerbestattung): Sargeinlagen und Sargbeigaben erfüllen dieselbe Anforderung. `ja` heißt nur: diese Bestimmung steht nicht entgegen.
@key 20000024/p19/abs2/satz1
@key 20000024/p19/abs3
@key 20000024/p19/abs4 -/
def sargZulaessig (stichtag : Datum) (zweck : Zweck) (s : Sarg) (dicht zerfallNichtBehindert : Bool)
    (gleichwertigVerrottbar brennbarGleichwertig beigabenBrennbar : Wertung) : Option Wertung :=
  ab inKraft stichtag <|
    match zweck, s with
    | .beerdigung, .holz => Wertung.ofBool (dicht && zerfallNichtBehindert)
    | .beerdigung, .anderesMaterial =>
        Wertung.und (Wertung.ofBool (dicht && zerfallNichtBehindert)) gleichwertigVerrottbar
    | .beerdigung, _ => .nein
    | .gruft, .metall | .gruft, .holzMetallausgelegt | .gruft, .holzMitMetallUebersarg => .ja
    | .gruft, _ => .nein
    | .feuerbestattung, .holz => beigabenBrennbar
    | .feuerbestattung, .anderesMaterial => Wertung.und brennbarGleichwertig beigabenBrennbar
    | .feuerbestattung, _ => .nein

/-- § 19 Abs 2 Satz 2 und 3: Darf ohne Sarg beerdigt werden? Nur auf einem Areal, das die Friedhofsordnung unter
Festsetzung der hygienischen Voraussetzungen freigegeben hat, und bis zum offenen Grab ist ein Sarg zu verwenden.
`hygieneErfuellt`: die festgesetzten Voraussetzungen sind eingehalten.
@key 20000024/p19/abs2/satz2
@key 20000024/p19/abs2/satz3 -/
def ohneSargZulaessig (stichtag : Datum) (arealFreigegeben hygieneErfuellt sargBisZumOffenenGrab : Bool) : Option Bool :=
  ab inKraft stichtag (arealFreigegeben && hygieneErfuellt && sargBisZumOffenenGrab)

/-! ## § 20: Thanatopraxie -/

/-- § 20 Satz 1: Darf Thanatopraxie durchgeführt werden? „darf nur“ nennt Bedingungen: `ja` heißt nur: diese Bestimmung steht nicht entgegen.
@key 20000024/p20/t1/satz1 -/
def thanatopraxieZulaessig (stichtag : Datum) (berechtigtePerson geeigneterRaum : Wertung) : Option Wertung :=
  ab inKraft stichtag (Wertung.und berechtigtePerson geeigneterRaum)

/-- § 20 Satz 2: Muss die Bestatterin das Protokoll an diesem Tag noch aufbewahren? Die zehn Jahre rechnen ab `beginn`
(vom Gesetz nicht genannt); der gleich bezifferte Tag zehn Jahre später zählt noch mit (§ 902 Abs 2 ABGB, als Lesart).
@key 20000024/p20/t1/satz2 -/
def thanatopraxieProtokollAufzubewahren (beginn tag : Datum) : Option Bool :=
  ab inKraft tag (Datum.le tag (Datum.plusJahre beginn 10))

/-- § 20 Satz 2 und 3: Sind die Pflichten nach einer Thanatopraxie erfüllt? Protokoll und Anzeige an die zuständige
Totenbeschauerin.
@key 20000024/p20/t1/satz3 -/
def thanatopraxiePflichtenErfuellt (stichtag : Datum) (durchgefuehrt protokollGefuehrt angezeigt : Bool) : Option Bool :=
  ab inKraft stichtag (!durchgefuehrt || (protokollGefuehrt && angezeigt))

/-! ## § 22: Feuerbestattung -/

/-- § 22 Abs 1 und 2: Darf die Leiche eingeäschert werden? `bewilligteAnlage`: in einer behördlich bewilligten Anlage;
`scheinVorher`: der amtliche Totenbeschauschein wurde vorher beigebracht.
`true` heißt nur: Abs 1 und 2 stehen nicht entgegen.
@key 20000024/p22/abs1
@key 20000024/p22/abs2 -/
def einaescherungZulaessig (stichtag : Datum) (bewilligteAnlage scheinVorher : Bool) : Option Bool :=
  ab inKraft stichtag (bewilligteAnlage && scheinVorher)

/-- Wer den Herzschrittmacher entfernt. -/
inductive Entfernende where
  | aerztinSelbststaendig
  | inKrankenanstalt
  | thanatopraxieBerechtigte
  | sonst
  deriving DecidableEq, Repr

/-- § 22 Abs 3: Darf diese Person den Herzschrittmacher entfernen?
@key 20000024/p22/abs3 -/
def entfernungDurch (stichtag : Datum) (e : Entfernende) : Option Bool :=
  ab inKraft stichtag (e != .sonst)

/-! ## §§ 26 bis 28 und 31: Überführung -/

/-- Ergebnis eines Ansuchens um Überführungsbewilligung. -/
inductive Bewilligung where
  | zuErteilen
  | nichtZuErteilen
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 1 und 2 Satz 1: `scheinBeigelegt`; `bedenkenFrei`: keine sanitätspolizeilichen Bedenken; `ausland`;
`internationalGesichert`: nur bei Auslandsüberführung von Bedeutung.
@key 20000024/p26/abs1
@key 20000024/p26/abs2/satz1 -/
def bewilligungUeberfuehrung (stichtag : Datum) (scheinBeigelegt ausland : Bool)
    (bedenkenFrei internationalGesichert : Wertung) : Option Bewilligung :=
  ab inKraft stichtag <|
    match Wertung.und bedenkenFrei (if ausland then internationalGesichert else .ja) with
    | .nein => .nichtZuErteilen
    | .offen => .offen
    | .ja => if scheinBeigelegt then .zuErteilen else .offen

/-- § 26 Abs 3: Hat die zuständige Behörde Auflagen für die Versargung festzusetzen? `verwesungsgefahrBeiLangemTransport`,
`umstaendeErfordern`: je nach sanitätspolizeilichem Standpunkt.
@key 20000024/p26/abs3 -/
def versargungsauflagen (stichtag : Datum) (verwesungsgefahrBeiLangemTransport umstaendeErfordern : Wertung) : Option Wertung :=
  ab inKraft stichtag (Wertung.oder verwesungsgefahrBeiLangemTransport umstaendeErfordern)

/-- § 26 Abs 4: Hat das Bestattungsunternehmen Maßnahmen im Sinne des Abs 3 eigenverantwortlich durchzuführen?
`massnahmenNoetig`: Maßnahmen im Sinne des Abs 3 sind nötig.
@key 20000024/p26/abs4 -/
def unternehmenVerantwortet (stichtag : Datum) (bewilligungNachParagraph25Noetig : Bool) (massnahmenNoetig : Wertung) :
    Option Wertung :=
  ab inKraft stichtag (Wertung.und (Wertung.ofBool (!bewilligungNachParagraph25Noetig)) massnahmenNoetig)

/-- § 27: Darf die Überführung so durchgeführt werden? `geschlossenerSarg`; `durchBestattungsunternehmen`;
`fahrzeugEntspricht`: den Anforderungen der Verordnung. `true` heißt nur: § 27 steht nicht entgegen; die Anzeige oder
Bewilligung nach § 25 ist nicht geprüft.
@key 20000024/p27/abs1
@key 20000024/p27/abs2/satz1 -/
def durchfuehrungZulaessig (stichtag : Datum) (geschlossenerSarg durchBestattungsunternehmen fahrzeugEntspricht : Bool) :
    Option Bool :=
  ab inKraft stichtag (geschlossenerSarg && durchBestattungsunternehmen && fahrzeugEntspricht)

/-- Pflichten beim Eintreffen am Bestimmungsort. -/
structure Ankunft where
  friedhofOderAnstaltVerstaendigt : Bool
  ausfertigungAnGemeinde : Bool
  leicheUndScheinUebergeben : Bool
  uebernahmeSchriftlichBestaetigt : Bool
  deriving DecidableEq, Repr

/-- § 28 Abs 1 und 2: Sind alle Pflichten erfüllt? `bestaetigt` ist die schriftliche Bestätigung der Übernahme.
@key 20000024/p28/abs1
@key 20000024/p28/abs2 -/
def ankunftErfuellt (stichtag : Datum) (a : Ankunft) : Option Bool :=
  ab inKraft stichtag
    (a.friedhofOderAnstaltVerstaendigt && a.ausfertigungAnGemeinde && a.leicheUndScheinUebergeben && a.uebernahmeSchriftlichBestaetigt)

/-- § 31: Ist die Enterdigung regelgerecht? Soll die Leiche überführt werden, muss die Bewilligung zur Überführung zugleich
mit der zur Enterdigung erteilt sein (Satz 1) und bei der Enterdigung der den Auflagen entsprechende Sarg bereitstehen
(Satz 2) und die Leiche bzw. die Leichenreste sofort darin aufgenommen werden. Ohne geplante Überführung verlangt § 31
nichts. Bei einer behördlich angeordneten Enterdigung (§ 29 Abs 1) gibt es keine Enterdigungsbewilligung; wie Satz 1 dann
gilt, ist offen (`none`). Satz 2 (Sarg bereit, sofort aufnehmen) gilt auch dann: Fehlt eines davon, ist das Ergebnis
`some false`.
@key 20000024/p31 -/
def enterdigungRegelgerecht (stichtag : Datum)
    (ueberfuehrungGeplant behoerdlichAngeordnet zugleichBewilligt sargBereit sofortAufgenommen : Bool) :
    Option Bool :=
  if ueberfuehrungGeplant && behoerdlichAngeordnet && sargBereit && sofortAufgenommen then none
  else if ueberfuehrungGeplant && behoerdlichAngeordnet then ab inKraft stichtag false
  else ab inKraft stichtag (!ueberfuehrungGeplant || (zugleichBewilligt && sargBereit && sofortAufgenommen))

/-! ## Sätze -/

/-- **Satz:** Bei beigelegtem Schein und ohne sanitätspolizeiliche Bedenken ist im Inland zu erteilen, im Ausland nur bei
gesicherten internationalen Regeln. -/
theorem bewilligung_gebunden (ausland : Bool) (w : Wertung) (h : ausland = false ∨ w = .ja) :
    bewilligungUeberfuehrung ⟨2026, 3, 1⟩ true ausland .ja w = some .zuErteilen := by
  have hk : Datum.le inKraft ⟨2026, 3, 1⟩ = true := by decide
  rcases h with h | h <;> subst h
  · unfold bewilligungUeberfuehrung ab; rw [ite_eq_left hk]; cases w <;> rfl
  · unfold bewilligungUeberfuehrung ab; rw [ite_eq_left hk]; cases ausland <;> rfl

example : bewilligungUeberfuehrung ⟨2026, 3, 1⟩ true true .ja .ja = some .zuErteilen :=
  bewilligung_gebunden true .ja (Or.inr rfl)

/-- **Satz:** Ein dichter Holzsarg geht in Erde und Feuer (Beigaben vorausgesetzt), nicht in die Gruft; ein Metallsarg geht in die
Gruft, nicht ins Feuer. -/
theorem sarg_erde_gruft_feuer :
    sargZulaessig ⟨2026, 3, 1⟩ .beerdigung .holz true true .offen .offen .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .gruft .holz true true .offen .offen .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .feuerbestattung .holz true true .offen .offen .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .gruft .metall true true .offen .offen .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .feuerbestattung .metall true true .offen .offen .ja = some .nein := by decide

/-- **Satz (ausgewiesen):** Der Metallsarg ist für die Erde ausgeschlossen, für die Gruft erlaubt. -/
theorem metallsarg_erde_gruft :
    sargZulaessig ⟨2026, 3, 1⟩ .beerdigung .metall true true .ja .ja .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .gruft .metall false false .nein .nein .ja = some .ja := by decide

/-! ## Beispiele -/

example : sargZulaessig ⟨2026, 3, 1⟩ .beerdigung .holz false true .ja .ja .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .beerdigung .holz true false .ja .ja .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .beerdigung .anderesMaterial true true .offen .ja .ja = some .offen ∧
    sargZulaessig ⟨2026, 3, 1⟩ .beerdigung .anderesMaterial true true .ja .ja .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .beerdigung .holzMetallausgelegt true true .ja .ja .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .gruft .holzMetallausgelegt true true .ja .ja .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .gruft .holzMitMetallUebersarg true true .ja .ja .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .gruft .anderesMaterial true true .ja .ja .ja = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .feuerbestattung .anderesMaterial true true .ja .ja .ja = some .ja ∧
    sargZulaessig ⟨2026, 3, 1⟩ .feuerbestattung .anderesMaterial true true .ja .nein .ja = some .nein ∧
    sargZulaessig ⟨2010, 9, 16⟩ .gruft .holz true true .ja .ja .ja = none := by decide
example : sargZulaessig ⟨2026, 3, 1⟩ .feuerbestattung .holz true true .ja .ja .nein = some .nein ∧
    sargZulaessig ⟨2026, 3, 1⟩ .gruft .metall true true .ja .ja .nein = some .ja := by decide
example : ohneSargZulaessig ⟨2026, 3, 1⟩ true true true = some true ∧ ohneSargZulaessig ⟨2026, 3, 1⟩ false true true = some false ∧
    ohneSargZulaessig ⟨2026, 3, 1⟩ true false true = some false ∧ ohneSargZulaessig ⟨2026, 3, 1⟩ true true false = some false := by
  decide
example : thanatopraxieZulaessig ⟨2026, 3, 1⟩ .ja .ja = some .ja ∧ thanatopraxieZulaessig ⟨2026, 3, 1⟩ .ja .nein = some .nein ∧
    thanatopraxieZulaessig ⟨2026, 3, 1⟩ .nein .ja = some .nein := by decide
example : thanatopraxieProtokollAufzubewahren ⟨2026, 3, 1⟩ ⟨2036, 3, 1⟩ = some true ∧
    thanatopraxieProtokollAufzubewahren ⟨2026, 3, 1⟩ ⟨2036, 3, 2⟩ = some false := by decide +kernel
example : thanatopraxiePflichtenErfuellt ⟨2026, 3, 1⟩ true true true = some true ∧
    thanatopraxiePflichtenErfuellt ⟨2026, 3, 1⟩ true false true = some false ∧
    thanatopraxiePflichtenErfuellt ⟨2026, 3, 1⟩ true true false = some false ∧
    thanatopraxiePflichtenErfuellt ⟨2026, 3, 1⟩ false false false = some true := by decide
example : einaescherungZulaessig ⟨2026, 3, 1⟩ true true = some true ∧ einaescherungZulaessig ⟨2026, 3, 1⟩ false true = some false ∧
    einaescherungZulaessig ⟨2026, 3, 1⟩ true false = some false := by decide
example : entfernungDurch ⟨2026, 3, 1⟩ .aerztinSelbststaendig = some true ∧
    entfernungDurch ⟨2026, 3, 1⟩ .inKrankenanstalt = some true ∧
    entfernungDurch ⟨2026, 3, 1⟩ .thanatopraxieBerechtigte = some true ∧
    entfernungDurch ⟨2026, 3, 1⟩ .sonst = some false := by decide
example : bewilligungUeberfuehrung ⟨2026, 3, 1⟩ true false .nein .ja = some .nichtZuErteilen ∧
    bewilligungUeberfuehrung ⟨2026, 3, 1⟩ true true .ja .nein = some .nichtZuErteilen ∧
    bewilligungUeberfuehrung ⟨2026, 3, 1⟩ true false .ja .nein = some .zuErteilen ∧
    bewilligungUeberfuehrung ⟨2026, 3, 1⟩ false false .ja .ja = some .offen ∧
    bewilligungUeberfuehrung ⟨2026, 3, 1⟩ true true .ja .offen = some .offen := by decide
example : versargungsauflagen ⟨2026, 3, 1⟩ .ja .nein = some .ja ∧ versargungsauflagen ⟨2026, 3, 1⟩ .nein .ja = some .ja ∧
    versargungsauflagen ⟨2026, 3, 1⟩ .nein .nein = some .nein := by decide
example : unternehmenVerantwortet ⟨2026, 3, 1⟩ false .ja = some .ja ∧ unternehmenVerantwortet ⟨2026, 3, 1⟩ true .ja = some .nein ∧
    unternehmenVerantwortet ⟨2026, 3, 1⟩ false .nein = some .nein := by decide
example : durchfuehrungZulaessig ⟨2026, 3, 1⟩ true true true = some true ∧
    durchfuehrungZulaessig ⟨2026, 3, 1⟩ false true true = some false ∧
    durchfuehrungZulaessig ⟨2026, 3, 1⟩ true false true = some false ∧
    durchfuehrungZulaessig ⟨2026, 3, 1⟩ true true false = some false := by decide
example : ankunftErfuellt ⟨2026, 3, 1⟩ ⟨true, true, true, true⟩ = some true ∧
    ankunftErfuellt ⟨2026, 3, 1⟩ ⟨false, true, true, true⟩ = some false ∧
    ankunftErfuellt ⟨2026, 3, 1⟩ ⟨true, false, true, true⟩ = some false ∧
    ankunftErfuellt ⟨2026, 3, 1⟩ ⟨true, true, false, true⟩ = some false ∧
    ankunftErfuellt ⟨2026, 3, 1⟩ ⟨true, true, true, false⟩ = some false := by decide
example : enterdigungRegelgerecht ⟨2026, 3, 1⟩ true false true true true = some true ∧
    enterdigungRegelgerecht ⟨2026, 3, 1⟩ true false false true true = some false ∧
    enterdigungRegelgerecht ⟨2026, 3, 1⟩ true false true false true = some false ∧
    enterdigungRegelgerecht ⟨2026, 3, 1⟩ true false true true false = some false ∧
    enterdigungRegelgerecht ⟨2026, 3, 1⟩ false false false false false = some true ∧
    enterdigungRegelgerecht ⟨2026, 3, 1⟩ true true false true true = none ∧
    enterdigungRegelgerecht ⟨2026, 3, 1⟩ true true false false true = some false ∧
    enterdigungRegelgerecht ⟨2026, 3, 1⟩ true true false true false = some false := by decide

end AustrianLawLean.StmkLBG.Ueberfuehrung
