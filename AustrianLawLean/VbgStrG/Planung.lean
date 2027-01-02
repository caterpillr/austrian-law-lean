import AustrianLawLean.VbgStrG.Zustimmung

/-!
# Vorarlberger Straßengesetz: Straßenkorridor, Umweltprüfung, Kosten der Gemeinde (§§ 8 bis 10, 12, 14, 16, 20, 56)

Fassung: RIS, Landesrecht Vorarlberg, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000752. §§ 8 `LVB40009672` und 12
`LVB40009676` (gültig ab 1. 1. 2013), § 14 `LVB40009714` (ab 1. 1. 2014), §§ 10 `LVB40042543`, 16 `LVB40042545`, 20 `LVB40042549` und 56
`LVB40042553` (ab 1. 7. 2022).
Zitate (RIS):
* **§ 8 Abs 2 Satz 1:** „Die Festlegung des ungefähren Straßenverlaufs nach Abs. 1 hat durch Festlegung eines Korridors für die beabsichtigte Straße in einer Breite von höchstens 200 m zu erfolgen.“
* **§ 12 Abs 5 lit b:** „die kleinräumige Verlegung von bestehenden Landesstraßen, sofern die Straßenachse um nicht mehr als 100 m verlegt wird.“
* **§ 14 Abs 3:** „Die Kosten für den Bau der kombinierten Geh- und Radwege im Ortsgebiet an Landesstraßen sowie für den Bau der erforderlichen Anlagen für die Straßenbeleuchtung im Ortsgebiet an Landesstraßen sind zur Hälfte vom Land und zur Hälfte von der Gemeinde zu tragen; die Kosten für die Erhaltung, einschließlich der Kosten für den Betrieb, sind zur Gänze von der Gemeinde zu tragen.“
* **§ 20 Abs 6** (Ausschnitt): „der Bürgermeister diesen Rechtserwerb mindestens zwei Wochen auf dem Veröffentlichungsportal im Internet veröffentlicht“
* **§ 20 Abs 7:** „Landesstraßen dürfen von der Gemeindevertretung nicht als Gemeindestraßen erklärt werden.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

RIS-Normsuche vom 28. 12. 2026: `LStG Vlbg 2013 §20` (VwGH, OGH, LVwG) und §§ 8, 12, 14, 16, 56 (VwGH, LVwG; OGH nicht
abgefragt) je 0 Treffer; § 10 nicht abgefragt.

## Geltungsbeginn

Die Funktionen nehmen den Stichtag und sagen vor dem Beginn `none`: §§ 8 und 12 ab 1. 1. 2013, § 14 ab 1. 1. 2014, die §§ 10, 16, 20 und 56
ab 1. 7. 2022. Vor dem 1. 7. 2022 begonnene Veröffentlichungen nach §§ 10 Abs 3, 16 Abs 4, 20 Abs 6 und 56 Abs 1 laufen nach altem
Recht (§ 67 Abs 2; beim Rechtserwerb ergibt `erklaerungNichtAufgeschoben` dafür `none`); § 12 Abs 4 gilt nicht für vor dem 1. 1. 2013 eingeleitete Verfahren (§ 64 Abs 4).

## Spannungen

Keine bekannt.

## Befunde

* **Für die Verlegung einer Gemeindestraße ohne Korridor gilt die halbe Schwelle der Landesstraße (50 m statt 100 m), und auch der
  Korridor selbst ist bei Gemeinden höchstens 50 m statt 200 m breit.**

## Nicht modelliert

* §§ 9 und 17 (Pflicht zur Umweltprüfung), 10 Abs 1, 2 und 4 bis 9, 16 Abs 4 Satz 1, 11, 18, 19 (Umweltprüfung und Veröffentlichung im Übrigen).
* § 12 Abs 1, 3, 7, 8, 10 und § 20 Abs 1, 3, 8, 9 (Begriff, weitere Straßen, Form der Verordnung, Auflassung, Anhörung).
* § 13 (Beauftragung der Gemeinde), § 14 Abs 5 (Streit entscheidet die Landesregierung) und Abs 6 (Verweis auf § 21).
* § 16 Abs 3 und 6; § 56 Abs 2 bis 5.
-/

-- Modultabelle: §§ 8, 10, 12, 14, 16, 20, 56 Vorarlberger Straßengesetz (Korridorbreiten, Verlegung ohne Korridor, Auflagefristen, Kostenteilung Land und Gemeinde) | `verlegung_gemeinde_halb_so_weit`

namespace AustrianLawLean.VbgStrG.Planung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VbgStrG.Zustimmung (seit ab2013 ab2014)

/-- Inkrafttreten der Fassungen mit dem Veröffentlichungsportal (LGBl. Nr. 4/2022). -/
def ab2022 : Datum := ⟨2022, 7, 1⟩

/-- Die beiden Ebenen: Landesstraße oder Gemeindestraße. -/
inductive Ebene where
  | land
  | gemeinde
  deriving DecidableEq, Repr

/-- **§ 8 Abs 2 Satz 1 und § 16 Abs 2 Satz 1**: Höchstbreite des Korridors in Metern.
    @key 20000752/p8/abs2/satz1
    @key 20000752/p16/abs2/satz1 -/
def korridorHoechstbreite : Ebene → Nat
  | .land => 200
  | .gemeinde => 50

/-- Hält der Korridor die Höchstbreite ein? Gemeinde erst ab 1. 7. 2022 (frühere Fassung des § 16 nicht ausgewertet). -/
def korridorZulaessig (stichtag : Datum) (e : Ebene) (meter : Nat) : Option Bool :=
  seit (match e with | .land => ab2013 | .gemeinde => ab2022) stichtag (decide (meter ≤ korridorHoechstbreite e))

/-- Das Vorhaben. -/
inductive Vorhaben where
  /-- Ausbau einer bestehenden Straße samt Begleitwegen, Schutzbauten, Kreisverkehren und dergleichen. -/
  | ausbau
  /-- Verlegung einer bestehenden Straße; die Straßenachse rückt um so viele Meter, `kleinraeumig` ist die eigene Voraussetzung der lit b. -/
  | verlegung (meter : Nat) (kleinraeumig : Wertung)
  /-- Neue Straße. -/
  | neu
  deriving DecidableEq, Repr

/-- **§ 12 Abs 4 und 5, § 20 Abs 4 und 5**: Braucht die Erklärung zur Straße einen Korridor? Nicht beim Ausbau und bei einer
    kleinräumigen Verlegung der Achse um höchstens 100 m (Land) bzw. 50 m (Gemeinde). Bei größerer oder nicht kleinräumiger Verlegung ja. `altverfahren`: Für das Vorhaben wurde vor dem
    1. 1. 2013 ein UVP- oder Naturschutzverfahren eingeleitet (§ 64 Abs 4, nur für § 12 Abs 4, also Landesstraßen).
    @key 20000752/p12/abs4
    @key 20000752/p12/abs5
    @key 20000752/p20@LVB40042549/abs4
    @key 20000752/p20@LVB40042549/abs5
    @key 20000752/p64/abs4 -/
def korridorNoetig (stichtag : Datum) (e : Ebene) (v : Vorhaben) (altverfahren : Bool) : Option Wertung :=
  seit (match e with | .land => ab2013 | .gemeinde => ab2022) stichtag (if e == .land && altverfahren then .nein else match v with
    | .ausbau => .nein
    | .verlegung m k => if 100 / (match e with | .land => 1 | .gemeinde => 2) < m then .ja else Wertung.nicht k
    | .neu => .ja)

/-- **§ 20 Abs 7**: Darf die Gemeindevertretung die Straße als Gemeindestraße erklären? Landesstraßen nicht; für andere sagt dieser Satz
    nichts (`false` heißt: dieser Satz steht nicht entgegen; `none` heißt nur: vor dem 1. 7. 2022).
    @key 20000752/p20@LVB40042549/abs7 -/
def landesstrasseSperrt (stichtag : Datum) (istLandesstrasse : Bool) : Option Bool :=
  seit ab2022 stichtag istLandesstrasse

/-! ## Erklärung, Wirksamkeit, Auflassung, Erhalter (§§ 12 und 20) -/

/-- **§ 12 Abs 2 und § 20 Abs 2**: Muss die Straße erklärt werden? Die für den überörtlichen (Land) bzw. vorwiegend innerörtlichen Verkehr
    (Gemeinde) notwendigen Straßen; keine Notwendigkeit, wenn von anderer Seite vorgesorgt wird. Bei der Gemeinde kommen die finanziellen
    Mittel dazu (`mittel`, beim Land ohne Wirkung). `korridor`: § 12 Abs 4 bzw. § 20 Abs 4 steht nicht entgegen, weil der Verlauf durch
    einen Korridor festgelegt ist und die Erklärung ihm nicht widerspricht oder keiner nötig ist (`korridorNoetig`). Ein
    Rechtsanspruch besteht nie. `nein` heißt: keine Pflicht.
    @key 20000752/p12/abs2
    @key 20000752/p20@LVB40042549/abs2
    @nicht-modelliert 20000752/p12/abs1: Begriff: durch Verordnung erklärte Straßen.
    @nicht-modelliert 20000752/p20@LVB40042549/abs1: Begriff: durch Verordnung erklärte Straßen.
    @nicht-modelliert 20000752/p12/abs3: Befugnis, weitere gemeindeverbindende Straßen zu erklären.
    @nicht-modelliert 20000752/p20@LVB40042549/abs3: Befugnis, weitere wichtige Straßen zu erklären.
    @nicht-modelliert 20000752/p12/abs7: Form der Verordnung (Name, Nummer, planliche Straßenachse).
    @nicht-modelliert 20000752/p20@LVB40042549/abs8: Form der Verordnung (planliche Straßenachse).
    @nicht-modelliert 20000752/p12/abs10: Anhörung der Gemeinden vor der Verordnung.
    @nicht-modelliert 20000752/p12/abs8: Auflassung durch Verordnung, soweit die Voraussetzungen weggefallen sind; bloße Wertung ohne Rechnung.
    @nicht-modelliert 20000752/p20@LVB40042549/abs9: Auflassung durch Verordnung, wenn die Voraussetzungen weggefallen sind; bloße Wertung ohne Rechnung. -/
def erklaerungPflicht (stichtag : Datum) (e : Ebene) (notwendigerVerkehr anderweitigVorgesorgt mittel korridor : Wertung) :
    Option Wertung :=
  seit (match e with | .land => ab2013 | .gemeinde => ab2022) stichtag
    (Wertung.und (Wertung.und (Wertung.und notwendigerVerkehr (Wertung.nicht anderweitigVorgesorgt))
      (match e with | .land => .ja | .gemeinde => mittel)) korridor)

/-- **§ 12 Abs 6 und § 20 Abs 6**: Ist die aufschiebende Bedingung erfüllt? Hat die Gebietskörperschaft schon das Verfügungsrecht, gibt
    es keine; sonst braucht es den Erwerb und beim Land dessen Kundmachung im Landesgesetzblatt (`imLgbl`), bei der Gemeinde die
    Veröffentlichung auf dem Veröffentlichungsportal durch mindestens zwei Wochen (`portalTage`). `beginn` ist der Tag, an dem diese
    Veröffentlichung begonnen hat (ohne Bedeutung beim Land und bei vorhandenem Verfügungsrecht). Begann sie vor dem 1. 7. 2022, gilt
    die alte Fassung (§ 67 Abs 2), die nicht ausgewertet ist: `none`.
    @key 20000752/p12/abs6 -/
def erklaerungNichtAufgeschoben (stichtag : Datum) (e : Ebene) (verfuegungsrechtSchon erworben imLgbl : Bool) (beginn : Datum)
    (portalTage : Nat) : Option Bool :=
  if e == .gemeinde && !verfuegungsrechtSchon && erworben && beginn.lt ab2022 then none
  else seit (match e with | .land => ab2013 | .gemeinde => ab2022) stichtag
    (verfuegungsrechtSchon || (erworben && match e with | .land => imLgbl | .gemeinde => decide (14 ≤ portalTage)))

/-- Der Straßenerhalter. -/
inductive Erhalter where
  | land
  | gemeinde
  deriving DecidableEq, Repr

/-- **§ 12 Abs 9 und § 20 Abs 10**: Wer erhält die Straße?
    @key 20000752/p12/abs9
    @key 20000752/p20@LVB40042549/abs10 -/
def erhalter : Ebene → Erhalter
  | .land => .land
  | .gemeinde => .gemeinde

/-! ## Mitwirkung (§§ 10 Abs 5, 16 Abs 5, 56 Abs 2) -/

/-- **§ 16 Abs 5 Satz 1**: Darf die Person Änderungsvorschläge zum Straßen- und Wegekonzept erstatten? Gemeindebürger und Eigentümer
    betroffener Grundstücke. `false` heißt nur: nicht nach diesem Satz.
    @key 20000752/p16/abs5
    @nicht-modelliert 20000752/p8/abs1: Befugnis der Landesregierung, den Verlauf festzulegen.
    @nicht-modelliert 20000752/p8/abs2/satz2: Beachtung der Grundsätze nach § 3.
    @nicht-modelliert 20000752/p8/abs2/satz3: Bedachtnahme auf Planungen anderer.
    @nicht-modelliert 20000752/p8/abs3: Der Korridor ist Planungsgrundlage für die Verordnung nach § 12 (siehe `korridorNoetig`).
    @nicht-modelliert 20000752/p10@LVB40042543/abs1: Bestandteile der Umweltprüfung.
    @nicht-modelliert 20000752/p10@LVB40042543/abs2: Verweis auf § 10b Raumplanungsgesetz (nicht gelesen).
    @nicht-modelliert 20000752/p10@LVB40042543/abs4: Verweis auf § 10d Raumplanungsgesetz (nicht gelesen).
    @nicht-modelliert 20000752/p10@LVB40042543/abs5: Stellungnahmen jeder natürlichen oder juristischen Person und deren Berücksichtigung.
    @nicht-modelliert 20000752/p10@LVB40042543/abs6: Verträglichkeitsprüfung für Europaschutzgebiete und Seveso-Schutzabstand als Fachwertungen.
    @nicht-modelliert 20000752/p10@LVB40042543/abs7: Inhalt der zusammenfassenden Erklärung.
    @nicht-modelliert 20000752/p10@LVB40042543/abs8: Verständigungen vom Beschluss.
    @nicht-modelliert 20000752/p10@LVB40042543/abs9: Überwachung durch die Landesregierung.
    @nicht-modelliert 20000752/p16/t1: Fassungsvermerk.
    @nicht-modelliert 20000752/p16/abs1: Soll-Vorschrift zur Erstellung und zum Inhalt des Konzepts.
    @nicht-modelliert 20000752/p16/abs2/satz2: Der Korridor ist Planungsgrundlage für die Verordnung nach § 20; die Folge steht in § 20 Abs 4 (siehe `korridorNoetig`).
    @nicht-modelliert 20000752/p16/abs4/satz1: Mitwirkung der Bevölkerung ‚in angemessener Weise‘, eine Wertung ohne weiteren Tatbestand; das Mindestmaß (Veröffentlichung) rechnet `langGenug`.
    @nicht-modelliert 20000752/p16/abs3: Grundsätze, Abstimmung mit Nachbargemeinden, Anhörung der Landesregierung.
    @nicht-modelliert 20000752/p16/abs6: Grundsätzliche Aussagen eines räumlichen Entwicklungsplans gelten als Konzept.
    @nicht-modelliert 20000752/p56/abs2: Schriftliche Stellungnahme jeder Person zum Aktionsplan.
    @nicht-modelliert 20000752/p56/abs3: Würdigung der Stellungnahmen.
    @nicht-modelliert 20000752/p56/abs4: Veröffentlichung des beschlossenen Aktionsplans.
    @nicht-modelliert 20000752/p56/abs5: Übermittlung an die Europäische Kommission. -/
def aenderungsvorschlagBerechtigt (stichtag : Datum) (gemeindebuerger eigentuemerBetroffen : Bool) : Option Bool :=
  seit ab2022 stichtag (gemeindebuerger || eigentuemerBetroffen)

/-! ## Veröffentlichungsfristen (§§ 10 Abs 3, 16 Abs 4, 20 Abs 6, 56 Abs 1) -/

/-- Was veröffentlicht wird. -/
inductive Veroeffentlichung where
  | korridorEntwurf
  | wegekonzeptEntwurf
  | aktionsplanEntwurf
  | rechtserwerb
  deriving DecidableEq, Repr

/-- Mindestdauer in Tagen: vier Wochen, beim Rechtserwerb zwei.
    @key 20000752/p10@LVB40042543/abs3/satz1
    @key 20000752/p16/abs4/satz2
    @key 20000752/p20@LVB40042549/abs6
    @key 20000752/p56/abs1/satz1 -/
def mindestdauer : Veroeffentlichung → Nat
  | .rechtserwerb => 14
  | _ => 28

/-- War lange genug veröffentlicht? Für Veröffentlichungen, die ab dem 1. 7. 2022 begonnen haben (`beginn`). -/
def langGenug (beginn : Datum) (v : Veroeffentlichung) (tage : Nat) : Option Bool :=
  seit ab2022 beginn (decide (mindestdauer v ≤ tage))

/-- **§ 10 Abs 3 Satz 1 und 3, § 16 Abs 4 Satz 2 und 3, § 56 Abs 1**: Sind Mindestdauer und Pflichthinweis erfüllt? Beim Entwurf
    muss die Veröffentlichung auf die Möglichkeit zur Stellungnahme bzw. zu Änderungsvorschlägen hinweisen (`hinweisEnthalten`);
    die Veröffentlichung eines Rechtserwerbs (§ 20 Abs 6) kennt keinen Hinweis. `true` sagt nur, dass diese beiden Erfordernisse
    erfüllt sind.
    @key 20000752/p10@LVB40042543/abs3/satz3
    @key 20000752/p16/abs4/satz3
    @key 20000752/p56/abs1/satz2 -/
def dauerUndHinweisErfuellt (beginn : Datum) (v : Veroeffentlichung) (tage : Nat) (hinweisEnthalten : Bool) : Option Bool :=
  (langGenug beginn v tage).map (fun lang => lang && (v == .rechtserwerb || hinweisEnthalten))

/-- Wer nach § 10 Abs 3 Satz 2 von der Veröffentlichung des Korridorentwurfs zu verständigen sein kann. -/
inductive Stelle where
  | amtDerLandesregierung
  | gemeinde
  | oeffentlicheStelle
  | raumplanungsgemeinschaft
  deriving DecidableEq, Repr

/-- **§ 10 Abs 3 Satz 2**: Ist die Stelle von der Veröffentlichung zu verständigen? Das Amt der Landesregierung immer; die anderen
    genannten, deren Interessen durch den Korridor wesentlich berührt werden (Wertung).
    @key 20000752/p10@LVB40042543/abs3/satz2 -/
def zuVerstaendigen (stichtag : Datum) (s : Stelle) (wesentlichBeruehrt : Wertung) : Option Wertung :=
  seit ab2022 stichtag (if s == .amtDerLandesregierung then .ja else wesentlichBeruehrt)

/-! ## Kosten (§ 14) -/

/-- Die Kostenposten an Landesstraßen. -/
inductive Posten where
  /-- Grunderwerb für ein Vorhaben nach § 12 Abs 5. -/
  | grunderwerbAusbau
  | gehsteigBau
  | gehsteigErhaltung
  | gehRadwegBau
  | gehRadwegErhaltung
  | beleuchtungBau
  | beleuchtungErhaltung
  deriving DecidableEq, Repr

/-- **§ 14 Abs 1 bis 3**: Anteil der Gemeinde in Prozent, wenn nichts Abweichendes vereinbart ist. Gehsteige: ganz die Gemeinde
    (Ortsgebiet); Geh- und Radweg und Beleuchtung: Bau hälftig, Erhaltung samt Betrieb ganz die Gemeinde.
    @key 20000752/p14/abs1/satz1
    @key 20000752/p14/abs2
    @key 20000752/p14/abs3
    @nicht-modelliert 20000752/p14/abs1/satz2: Sonstiger Grunderwerb: Kostenbeteiligung nur nach Vereinbarung.
    @nicht-modelliert 20000752/p14/abs4: Mehrkosten einer besonderen Ausführung nach Vereinbarung.
    @nicht-modelliert 20000752/p14/abs5: Bei Streit entscheidet auf Antrag des Landes oder der Gemeinde die Landesregierung mit Bescheid.
    @nicht-modelliert 20000752/p14/abs6: Für die Gehsteigkosten der Gemeinde gilt § 21 sinngemäß (Beiträge der Grundeigentümer, siehe `VbgStrG.Pflichten`). -/
def gemeindeAnteil (stichtag : Datum) : Posten → Option Nat
  | .grunderwerbAusbau | .gehRadwegBau | .beleuchtungBau => seit ab2014 stichtag 50
  | _ => seit ab2014 stichtag 100

/-! ## Sätze -/

/-- **Die Gemeinde trägt die erforderlichen Gehsteige im Ortsgebiet an Landesstraßen allein, Bau und Erhaltung.** Ausgewiesen: entfaltet die Definition. -/
theorem gehsteig_zahlt_die_gemeinde (stichtag : Datum) (h : stichtag.lt ab2014 = false) :
    gemeindeAnteil stichtag .gehsteigBau = some 100 ∧ gemeindeAnteil stichtag .gehsteigErhaltung = some 100 := by
  simp [gemeindeAnteil, seit, h]

/-- **Eine kleinräumige Verlegung, die bei einer Landesstraße noch ohne Korridor geht, braucht bei der Gemeindestraße schon einen, wenn sie mehr als
    50 m weit ist.** -/
theorem verlegung_gemeinde_halb_so_weit (stichtag : Datum) (h : stichtag.lt ab2013 = false) (h' : stichtag.lt ab2022 = false) (m : Nat)
    (hm : 50 < m) (hm' : m ≤ 100) :
    korridorNoetig stichtag .land (.verlegung m .ja) false = some .nein ∧
      korridorNoetig stichtag .gemeinde (.verlegung m .ja) false = some .ja := by
  have h1 : ¬ 100 < m := by omega
  simp [korridorNoetig, seit, h, h', h1, hm, Wertung.nicht]

example : korridorNoetig ⟨2026, 1, 1⟩ .land (.verlegung 80 .ja) false = some .nein ∧
    korridorNoetig ⟨2026, 1, 1⟩ .gemeinde (.verlegung 80 .ja) false = some .ja :=
  verlegung_gemeinde_halb_so_weit _ (by decide) (by decide) 80 (by omega) (by omega)

example : korridorZulaessig ⟨2026, 1, 1⟩ .land 200 = some true ∧ korridorZulaessig ⟨2026, 1, 1⟩ .land 201 = some false ∧
    korridorZulaessig ⟨2026, 1, 1⟩ .gemeinde 50 = some true ∧ korridorZulaessig ⟨2026, 1, 1⟩ .gemeinde 51 = some false ∧
    korridorZulaessig ⟨2022, 6, 30⟩ .gemeinde 50 = none ∧ korridorZulaessig ⟨2012, 12, 31⟩ .land 1 = none := by decide
example : korridorNoetig ⟨2026, 1, 1⟩ .land (.verlegung 100 .ja) false = some .nein ∧
    korridorNoetig ⟨2026, 1, 1⟩ .land (.verlegung 101 .ja) false = some .ja ∧
    korridorNoetig ⟨2026, 1, 1⟩ .land (.verlegung 100 .nein) false = some .ja ∧
    korridorNoetig ⟨2026, 1, 1⟩ .land (.verlegung 100 .offen) false = some .offen ∧
    korridorNoetig ⟨2026, 1, 1⟩ .gemeinde (.verlegung 50 .ja) false = some .nein ∧
    korridorNoetig ⟨2026, 1, 1⟩ .gemeinde (.verlegung 51 .ja) false = some .ja ∧
    korridorNoetig ⟨2026, 1, 1⟩ .land .ausbau false = some .nein ∧ korridorNoetig ⟨2026, 1, 1⟩ .gemeinde .neu false = some .ja ∧
    korridorNoetig ⟨2026, 1, 1⟩ .land .neu true = some .nein ∧ korridorNoetig ⟨2026, 1, 1⟩ .gemeinde .neu true = some .ja := by decide
example : landesstrasseSperrt ⟨2026, 1, 1⟩ true = some true ∧ landesstrasseSperrt ⟨2026, 1, 1⟩ false = some false := by decide
example : langGenug ⟨2026, 1, 1⟩ .korridorEntwurf 28 = some true ∧ langGenug ⟨2026, 1, 1⟩ .wegekonzeptEntwurf 27 = some false ∧
    langGenug ⟨2026, 1, 1⟩ .aktionsplanEntwurf 28 = some true ∧ langGenug ⟨2026, 1, 1⟩ .rechtserwerb 14 = some true ∧
    langGenug ⟨2026, 1, 1⟩ .rechtserwerb 13 = some false ∧ langGenug ⟨2022, 6, 30⟩ .korridorEntwurf 40 = none := by decide
example : gemeindeAnteil ⟨2026, 1, 1⟩ .grunderwerbAusbau = some 50 ∧ gemeindeAnteil ⟨2026, 1, 1⟩ .gehRadwegBau = some 50 ∧
    gemeindeAnteil ⟨2026, 1, 1⟩ .beleuchtungBau = some 50 ∧ gemeindeAnteil ⟨2026, 1, 1⟩ .gehRadwegErhaltung = some 100 ∧
    gemeindeAnteil ⟨2026, 1, 1⟩ .beleuchtungErhaltung = some 100 ∧ gemeindeAnteil ⟨2013, 12, 31⟩ .gehsteigBau = none := by decide

example : erklaerungPflicht ⟨2026, 1, 1⟩ .land .ja .nein .nein .ja = some .ja ∧
    erklaerungPflicht ⟨2026, 1, 1⟩ .land .ja .ja .ja .ja = some .nein ∧
    erklaerungPflicht ⟨2026, 1, 1⟩ .land .nein .nein .ja .ja = some .nein ∧
    erklaerungPflicht ⟨2026, 1, 1⟩ .land .ja .nein .ja .nein = some .nein ∧
    erklaerungPflicht ⟨2026, 1, 1⟩ .gemeinde .ja .nein .nein .ja = some .nein ∧
    erklaerungPflicht ⟨2026, 1, 1⟩ .gemeinde .ja .nein .ja .ja = some .ja := by decide
example : erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .land true false false ⟨2025, 1, 1⟩ 0 = some true ∧
    erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .land false true true ⟨2025, 1, 1⟩ 0 = some true ∧
    erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .land false true false ⟨2025, 1, 1⟩ 14 = some false ∧
    erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .land false false true ⟨2025, 1, 1⟩ 0 = some false ∧
    erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .gemeinde false true false ⟨2025, 1, 1⟩ 14 = some true ∧
    erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .gemeinde false true true ⟨2025, 1, 1⟩ 13 = some false ∧
    erklaerungNichtAufgeschoben ⟨2022, 6, 30⟩ .gemeinde false true true ⟨2025, 1, 1⟩ 14 = none ∧
    erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .gemeinde false true false ⟨2015, 1, 1⟩ 0 = none ∧
    erklaerungNichtAufgeschoben ⟨2026, 1, 1⟩ .gemeinde true true false ⟨2015, 1, 1⟩ 0 = some true := by decide
example : dauerUndHinweisErfuellt ⟨2026, 1, 1⟩ .korridorEntwurf 28 true = some true ∧
    dauerUndHinweisErfuellt ⟨2026, 1, 1⟩ .korridorEntwurf 28 false = some false ∧
    dauerUndHinweisErfuellt ⟨2026, 1, 1⟩ .rechtserwerb 14 false = some true ∧
    zuVerstaendigen ⟨2026, 1, 1⟩ .amtDerLandesregierung .nein = some .ja ∧ zuVerstaendigen ⟨2026, 1, 1⟩ .gemeinde .nein = some .nein ∧
    zuVerstaendigen ⟨2026, 1, 1⟩ .raumplanungsgemeinschaft .offen = some .offen := by decide
example : erhalter .land = .land ∧ erhalter .gemeinde = .gemeinde := by decide
example : aenderungsvorschlagBerechtigt ⟨2026, 1, 1⟩ true false = some true ∧
    aenderungsvorschlagBerechtigt ⟨2026, 1, 1⟩ false true = some true ∧
    aenderungsvorschlagBerechtigt ⟨2026, 1, 1⟩ false false = some false := by decide

end AustrianLawLean.VbgStrG.Planung
