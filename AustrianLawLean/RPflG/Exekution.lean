import AustrianLawLean.RPflG.Verlassenschaft

/-!
# Richter oder Rechtspfleger in Exekutionssachen (§ 17 RPflG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 30. Dezember 2026. Rechtspflegergesetz (Gesetzesnummer `10002703`), § 17 (`NOR40243569`, in Kraft seit
1. Mai 2022 nach § 45 Abs 17).

Zitate:
* **§ 17 Abs 1:** „Der Wirkungskreis in Zivilprozeßsachen umfaßt ausschließlich die Geschäfte nach § 16 Abs. 1.“
* **§ 17 Abs 2 Z 3:** „die Aufnahme eines Vermögensverzeichnisses;“
* **§ 17 Abs 3 Z 3:** „die Festsetzung des Schadens und die Auferlegung einer Mutwillensstrafe nach § 63b EO.“

## Geltungsbeginn

Die hier modellierte Fassung des § 17 Abs 2 gilt seit 1. Mai 2022 (§ 45 Abs 17). Für einen früheren Stichtag gibt das Modell
`fassungNichtModelliert` aus. Der Stichtag ist der Tag, an dem der Antrag bei Gericht einlangt oder die Entscheidung von Amts wegen
getroffen wird (**Lesart** nach dem Muster des § 46 Abs 4).

## Befunde

* **Der Zusammenhang entscheidet mit.** Aufschiebungsanträge gehen an den Rechtspfleger nur im Zusammenhang mit den Geschäften der Z 1 und 2,
  Vollzugsbeschwerden auch im Zusammenhang mit dem Vermögensverzeichnis (Z 3). Ein Aufschiebungsantrag zum Vermögensverzeichnis bleibt
  beim Richter (`aufschiebung_beim_vermoegensverzeichnis`, **Lesart** aus dem Wortlaut der Z 4 gegenüber Z 5 und aus § 1).
* **Was § 17 nicht nennt**, ordnet das Modell dem Richter zu (**Lesart** aus § 1: nur übertragene Geschäfte); die Zwangsverwaltung ist bei der
  Sicherstellung ausdrücklich ausgenommen, die Zwangsversteigerung einer Liegenschaft kommt in Abs 2 nicht vor.
* **Vorbehalte gehen vor** (außer dem Vorbehalt der Beschwerden bei Vollzugsbeschwerden, `vorbehaltGreift`, **Lesart**): Ausländisches
  Recht, Eid, Haft, Berichte und Beschwerden (§ 16 Abs 2) und ein ausländischer Titel bis zur
  Rechtskraft seiner Vollstreckbarerklärung gehen vor jeder Zuteilung (`auslandstitel_richter`).

## Rechtsprechung

OGH 17. 9. 1986, 3Ob82/86, RS0072259, ECLI:AT:OGH0002:1986:RS0072259 (zu § 17 Abs 2 in der Stammfassung BGBl. Nr. 560/1985): »Der Wirkungskreis des Rechtspflegers in Zivilprozeßsachen und Exekutionssachen umfaßt einstweilige Verfügungen und deren Vollziehung nicht«.
Auch die heutige Aufzählung nennt sie nicht; die Übertragung auf die heutige Fassung ist eine **Analogie** (`einstweilige_verfuegung_richter`). Der Entscheidungstext ist
nicht gelesen. Darüber hinaus nichts gefunden (VwGH, Wortsuche ‚RpflG‘, 31. 12. 2026).

## Spannungen

Keine bekannt.

## Nicht modelliert

* Die Richtigkeit der Einordnung eines Exekutionsmittels nach der EO; die Art des Geschäfts ist Eingabe.
* § 9 und § 10 (der Richter kann die Erledigung an sich ziehen oder vorbehalten; Vorlagepflicht): das Modell sagt, wer nach dem
  Wirkungskreis zuständig ist.
* Die Vorgängerfassungen des § 17 (2021, 2017 und früher) und die Übergangsregeln des § 46 Abs 4 für Anträge ab 2017.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 17 RPflG (Richter oder Rechtspfleger in Zivilprozess- und Exekutionssachen: Pfändung, Sicherstellung, Vermögensverzeichnis, Aufschiebung, Vollzugsbeschwerde, ausländischer Titel) | `auslandstitel_richter`, `aufschiebung_beim_vermoegensverzeichnis`, `einstweilige_verfuegung_richter`

namespace AustrianLawLean.RPflG.Exekution

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.RPflG.Verlassenschaft (Zustaendigkeit AllgemeineVorbehalte GemeinsamesGeschaeft musterOhneVorbehalt)

/-- Beginn der modellierten Fassung des § 17 (1. Mai 2022). -/
def beginnFassung : Tag := tagNr 2022 5 1

/-- Worauf sich ein Aufschiebungsantrag oder eine Beschwerde bezieht. -/
inductive Zusammenhang where
  /-- Ein Geschäft der Z 1 (Exekution zur Hereinbringung). -/
  | hereinbringung
  /-- Ein Geschäft der Z 2 (Sicherstellung). -/
  | sicherstellung
  /-- Die Aufnahme eines Vermögensverzeichnisses (Z 3). -/
  | vermoegensverzeichnis
  /-- Ein anderes Exekutionsverfahren. -/
  | anderes
  deriving Repr, DecidableEq

/-- Die Gründe eines Aufschiebungsantrags, die § 17 Abs 2 Z 4 nennt. -/
inductive Aufschiebungsgrund where
  /-- § 42 Abs 1 Z 2a EO (außerordentliche Revision gegen das Berufungsurteil). -/
  | eo42z2a
  /-- Eine Ziffer des § 42 Abs 1 EO ohne Buchstabenzusatz. -/
  | eo42 (ziffer : Nat)
  /-- § 45a EO. -/
  | eo45a
  /-- § 264 EO. -/
  | eo264
  /-- § 11 Abs 3 GEG. -/
  | geg11Abs3
  /-- Anlässlich eines Antrags auf Aufhebung einer gesetzwidrig oder irrtümlich erteilten Bestätigung der Vollstreckbarkeit. -/
  | bestaetigungAufheben
  /-- Ein anderer Grund. -/
  | anderer
  deriving Repr, DecidableEq

/-- Steht der Grund in § 17 Abs 2 Z 4? Von § 42 Abs 1 EO nur die Ziffern 2a, 3, 4 und 6; die Ziffer 2 (Wiederaufnahme,
Wiedereinsetzung, Aufhebung eines Schiedsspruchs) gehört nicht dazu. -/
def Aufschiebungsgrund.genannt : Aufschiebungsgrund → Bool
  | .eo42 z => z == 3 || z == 4 || z == 6
  | .eo42z2a | .eo45a | .eo264 | .geg11Abs3 | .bestaetigungAufheben => true
  | .anderer => false

/-- Das Geschäft in einer Exekutionssache. -/
inductive Geschaeft where
  /-- Zwangsweise Pfandrechtsbegründung nach §§ 88 bis 96 EO (Z 1 lit a). -/
  | pfandrechtsbegruendung
  /-- Exekution auf das bewegliche Vermögen nach §§ 249 bis 345 EO (Z 1 lit b). -/
  | beweglichesVermoegen
  /-- Exekution zur Sicherstellung nach §§ 371, 372 EO oder Sicherstellungsaufträgen nach §§ 232, 233 BAO (Z 2). `mittelNach374` sagt, ob
  sie mit den Exekutionsmitteln des § 374 Abs 1 EO geführt wird, `zwangsverwaltung`, ob es eine Zwangsverwaltung ist. -/
  | sicherstellung (mittelNach374 zwangsverwaltung : Bool)
  /-- Aufnahme eines Vermögensverzeichnisses (Z 3). -/
  | vermoegensverzeichnis
  /-- Entscheidung über einen Aufschiebungsantrag (Z 4). -/
  | aufschiebung (grund : Aufschiebungsgrund) (zu : Zusammenhang)
  /-- Vollzugsbeschwerde nach § 68 EO oder Beschwerde nach § 84 Abs 3 EO (Z 5). -/
  | vollzugsbeschwerde (zu : Zusammenhang)
  /-- Festsetzung des Schadens und Mutwillensstrafe nach § 63b EO (Abs 3 Z 3). -/
  | mutwillensstrafe
  /-- Versagung der Vollstreckung eines ausländischen Titels (Abs 3 Z 2). -/
  | versagungAuslandstitel
  /-- Eine einstweilige Verfügung oder deren Vollziehung (3Ob82/86). -/
  | einstweiligeVerfuegung
  /-- Ein Geschäft, das jeder Wirkungskreis umfasst (§ 16 Abs 1). -/
  | gemeinsam (g : GemeinsamesGeschaeft)
  /-- Eine andere Exekution, etwa die Zwangsversteigerung oder Zwangsverwaltung einer Liegenschaft. -/
  | anderesGeschaeft
  deriving Repr, DecidableEq

/-- Umfasst der Wirkungskreis des Rechtspflegers das Geschäft (§ 17 Abs 2)?

@key 10002703/p17/abs2/satz1
@key 10002703/p17/abs2/z1
@key 10002703/p17/abs2/z2
@key 10002703/p17/abs2/z3
@key 10002703/p17/abs2/z4
@key 10002703/p17/abs2/z5 -/
def Geschaeft.imWirkungskreis : Geschaeft → Bool
  | .pfandrechtsbegruendung | .beweglichesVermoegen | .vermoegensverzeichnis => true
  | .sicherstellung m z => m && !z
  | .aufschiebung g zu => g.genannt && (zu == .hereinbringung || zu == .sicherstellung)
  | .vollzugsbeschwerde zu => zu != .anderes
  | .gemeinsam g => g.erfasst
  | .einstweiligeVerfuegung | .mutwillensstrafe | .versagungAuslandstitel | .anderesGeschaeft => false

/-- Ein Exekutionsfall. -/
structure Fall where
  geschaeft : Geschaeft
  /-- Ein ausländischer Exekutionstitel, dessen Vollstreckbarerklärung oder Anpassung noch nicht rechtskräftig ist (§ 17 Abs 3 Z 1). -/
  auslandstitelVorRechtskraft : Bool
  vorbehalte : AllgemeineVorbehalte
  deriving Repr

/-- Die Vorbehalte des § 16 Abs 2, soweit sie dem Geschäft entgegenstehen. **Lesart:** § 17 Abs 2 Z 5 teilt Vollzugsbeschwerden und
Beschwerden nach § 84 Abs 3 EO dem Rechtspfleger zu; der Vorbehalt ‚die Erledigung von Beschwerden‘ (§ 16 Abs 2 Z 3) greift für sie nicht,
weil Z 5 sonst leer liefe. -/
def vorbehaltGreift (g : Geschaeft) (v : AllgemeineVorbehalte) : Bool :=
  match g with
  | .vollzugsbeschwerde _ => AllgemeineVorbehalte.greift { v with beschwerde := false }
  | _ => v.greift

/-- Wer in einer Exekutionssache zuständig ist. `stichtag` ist der Tag, an dem der Antrag einlangt oder von Amts wegen entschieden wird.

@key 10002703/p17/abs3 -/
def zustaendig (stichtag : Tag) (f : Fall) : Zustaendigkeit :=
  if stichtag < beginnFassung then .fassungNichtModelliert
  else if f.auslandstitelVorRechtskraft || vorbehaltGreift f.geschaeft f.vorbehalte || !f.geschaeft.imWirkungskreis then .richter
  else .rechtspfleger

/-- In Zivilprozesssachen (§ 17 Abs 1) umfasst der Wirkungskreis ‚ausschließlich‘ die Geschäfte des § 16 Abs 1; alles
andere entscheidet der Richter, auch ein dort genanntes Geschäft außerhalb der jeweiligen Bedingung (etwa das
Mahnverfahren, sobald eine Tagsatzung anzuordnen ist).

@key 10002703/p17/abs1 -/
def zustaendigZivilprozess (stichtag : Tag) (gemeinsam : Option GemeinsamesGeschaeft) (v : AllgemeineVorbehalte) : Zustaendigkeit :=
  if stichtag < beginnFassung then .fassungNichtModelliert
  else match gemeinsam with
    | some (.mahnverfahren t) => Verlassenschaft.zustaendigGemeinsam stichtag (.mahnverfahren t) v
    | some g => if g.erfasst then Verlassenschaft.zustaendigGemeinsam stichtag g v else .richter
    | none => .richter

/-- Ein von § 16 Abs 1 genanntes Geschäft macht der Rechtspfleger, ein dort außerhalb der Bedingung genanntes der Richter. -/
example : zustaendigZivilprozess (tagNr 2026 6 1) (some .ordnungsstrafe) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigZivilprozess (tagNr 2026 6 1) (some (.rechtshilfe false)) musterOhneVorbehalt = .richter := by decide

/-- Beide Funktionen antworten beim Mahnverfahren gleich. -/
theorem mahnverfahren_gleich (t : Tag) (ht : beginnFassung ≤ t) (b : Bool) (v : AllgemeineVorbehalte) :
    zustaendigZivilprozess t (some (.mahnverfahren b)) v = Verlassenschaft.zustaendigGemeinsam t (.mahnverfahren b) v := by
  simp [zustaendigZivilprozess, Nat.not_lt.mpr ht]

/-- Ein ausländischer Titel vor Rechtskraft der Vollstreckbarerklärung geht an den Richter, gleich welches Geschäft. -/
theorem auslandstitel_richter (t : Tag) (ht : beginnFassung ≤ t) (g : Geschaeft) (v : AllgemeineVorbehalte) :
    zustaendig t ⟨g, true, v⟩ = .richter := by
  simp [zustaendig, Nat.not_lt.mpr ht]

example : zustaendig (tagNr 2027 1 4) ⟨.beweglichesVermoegen, true, musterOhneVorbehalt⟩ = .richter :=
  auslandstitel_richter _ (by decide) _ _

/-- Greift ein Vorbehalt des § 16 Abs 2 gegen das Geschäft, entscheidet der Richter, auch bei einem Geschäft des Wirkungskreises. -/
theorem vorbehalt_richter (t : Tag) (ht : beginnFassung ≤ t) (g : Geschaeft) (b : Bool) (v : AllgemeineVorbehalte)
    (hv : vorbehaltGreift g v = true) : zustaendig t ⟨g, b, v⟩ = .richter := by
  simp [zustaendig, Nat.not_lt.mpr ht, hv]

example : zustaendig (tagNr 2027 1 4) ⟨.beweglichesVermoegen, false, ⟨false, false, true, false, false⟩⟩ = .richter :=
  vorbehalt_richter _ (by decide) _ _ _ (by decide)

/-- Rechtsprechung (3Ob82/86, RS0072259, ECLI:AT:OGH0002:1986:RS0072259, zur Stammfassung; auf die heutige Fassung als **Analogie**):
Einstweilige Verfügungen und ihre Vollziehung entscheidet der Richter, gleich welche Vorbehalte vorliegen. -/
theorem einstweilige_verfuegung_richter (t : Tag) (ht : beginnFassung ≤ t) (b : Bool) (v : AllgemeineVorbehalte) :
    zustaendig t ⟨.einstweiligeVerfuegung, b, v⟩ = .richter := by
  simp [zustaendig, Geschaeft.imWirkungskreis, Nat.not_lt.mpr ht]

example : zustaendig (tagNr 2027 1 4) ⟨.einstweiligeVerfuegung, false, musterOhneVorbehalt⟩ = .richter :=
  einstweilige_verfuegung_richter _ (by decide) _ _

/-- Ein Aufschiebungsantrag zum Vermögensverzeichnis bleibt beim Richter, gleich aus welchem Grund; die Vollzugsbeschwerde dazu nicht. -/
theorem aufschiebung_beim_vermoegensverzeichnis (g : Aufschiebungsgrund) :
    (Geschaeft.aufschiebung g .vermoegensverzeichnis).imWirkungskreis = false ∧
    (Geschaeft.vollzugsbeschwerde .vermoegensverzeichnis).imWirkungskreis = true := by
  simp [Geschaeft.imWirkungskreis]

example : (Geschaeft.aufschiebung .eo45a .vermoegensverzeichnis).imWirkungskreis = false :=
  (aufschiebung_beim_vermoegensverzeichnis _).1

/-- Die einzelnen Zuteilungen und die Grenze 30. April / 1. Mai 2022. -/
theorem beispiel_exekution :
    zustaendig (tagNr 2027 1 4) ⟨.beweglichesVermoegen, false, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.pfandrechtsbegruendung, false, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.sicherstellung true false, false, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.sicherstellung true true, false, musterOhneVorbehalt⟩ = .richter ∧
    zustaendig (tagNr 2027 1 4) ⟨.sicherstellung false false, false, musterOhneVorbehalt⟩ = .richter ∧
    zustaendig (tagNr 2027 1 4) ⟨.aufschiebung (.eo42 6) .hereinbringung, false, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.aufschiebung (.eo42 5) .hereinbringung, false, musterOhneVorbehalt⟩ = .richter ∧
    zustaendig (tagNr 2027 1 4) ⟨.vollzugsbeschwerde .anderes, false, musterOhneVorbehalt⟩ = .richter ∧
    zustaendig (tagNr 2027 1 4) ⟨.mutwillensstrafe, false, musterOhneVorbehalt⟩ = .richter ∧
    zustaendig (tagNr 2027 1 4) ⟨.anderesGeschaeft, false, musterOhneVorbehalt⟩ = .richter ∧
    zustaendig (tagNr 2027 1 4) ⟨.gemeinsam (.mahnverfahren false), false, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.gemeinsam (.mahnverfahren true), false, musterOhneVorbehalt⟩ = .richter ∧
    zustaendig (tagNr 2027 1 4) ⟨.aufschiebung .eo42z2a .hereinbringung, false, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.aufschiebung (.eo42 2) .hereinbringung, false, musterOhneVorbehalt⟩ = .richter ∧
    zustaendig (tagNr 2027 1 4) ⟨.vollzugsbeschwerde .hereinbringung, false, ⟨false, true, false, false, false⟩⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.beweglichesVermoegen, false, ⟨false, true, false, false, false⟩⟩ = .richter ∧
    zustaendig (tagNr 2022 4 30) ⟨.beweglichesVermoegen, false, musterOhneVorbehalt⟩ = .fassungNichtModelliert ∧
    zustaendig (tagNr 2022 5 1) ⟨.beweglichesVermoegen, false, musterOhneVorbehalt⟩ = .rechtspfleger ∧
    zustaendig (tagNr 2027 1 4) ⟨.beweglichesVermoegen, false, ⟨false, false, false, false, true⟩⟩ = .richter := by
  decide

/-- Zivilprozess: das Mahnverfahren macht der Rechtspfleger, alles andere (hier: keines der gemeinsamen Geschäfte) der Richter. -/
theorem beispiel_zivilprozess :
    zustaendigZivilprozess (tagNr 2027 1 4) (some (.mahnverfahren false)) musterOhneVorbehalt = .rechtspfleger ∧
    zustaendigZivilprozess (tagNr 2027 1 4) (some (.mahnverfahren true)) musterOhneVorbehalt = .richter ∧
    zustaendigZivilprozess (tagNr 2027 1 4) none musterOhneVorbehalt = .richter ∧
    zustaendigZivilprozess (tagNr 2022 4 30) none musterOhneVorbehalt = .fassungNichtModelliert := by
  decide

end AustrianLawLean.RPflG.Exekution
