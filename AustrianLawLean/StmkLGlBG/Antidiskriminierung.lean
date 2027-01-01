import AustrianLawLean.StmkLGlBG.Fristen

/-!
# Steiermärkisches Landes-Gleichbehandlungsgesetz 2023: Benachteiligungsverbot (§ 28) und Antidiskriminierung (§§ 29 bis 33)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `20001756`). Quellen (RIS, Landesnormen, CC BY 4.0): § 28
(`LST40036346`), § 29 (`LST40030742`), § 30 (`LST40030743`), § 31 (`LST40030744`), § 32 (`LST40036347`), § 33 (`LST40030746`).
§§ 28 und 32 Abs 1 gelten in dieser Fassung seit 22. 7. 2026 (LGBl. Nr. 70/2026, § 58a Abs 2).

Ergänzend gelesen, ohne eigene Rechnung: § 2 Abs 2, §§ 4, 26 und 27 Abs 4 und 7 StLGBG 2023, § 28 in der Fassung ab 1. Juni 2023.

## Anwendungsbereich

Der 3. Teil gilt für Organe und Personen nach § 29 Abs 3 und für Personen, die durch diese Organe in Vollziehung der Gesetze
benachteiligt sind (§ 2 Abs 2). § 28 gilt für Bedienstete und, bei Freizügigkeit und der Richtlinie 2024/1233, auch für
Bewerberinnen und Bewerber zum Land, zu einer Gemeinde oder einem Gemeindeverband.

## Geltungsbeginn

Das Gesetz stammt aus dem Jahr 2023; die Fristenunterbrechung 2020 (COVID-19) betrifft seine Fristen nicht.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Entscheidungstexte, Suchworte ‚Landes-Gleichbehandlungsgesetz 2023‘ mit Steiermark): Justiz und
Landesverwaltungsgerichte je 0 Treffer. VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

### Wer muss die Kündigungsgründe schriftlich darlegen?

**Art:** Höchstgericht
**Wortlaut:** § 28 Abs 4 Satz 3: „Im Falle der Kündigung wegen Beantragung oder der Inanspruchnahme der Rechte gemäß Art. 4, 5
oder 6 muss der Dienstnehmer diese Gründe schriftlich darlegen.“ Satz 2 gibt dem Bediensteten das Recht, Gründe vom Dienstgeber
zu verlangen.
**Rechtsprechung:** keine gefunden. Art 12 Abs 2 der Richtlinie (EU) 2019/1158 sieht die schriftliche Darlegung durch den
Arbeitgeber vor; so steht es hier nicht.
**Modell:** wer schriftlich darlegen muss, ist bei Art 4 bis 6 offen (`gruendeSchriftlich`).

## Befunde

* **Benachteiligungsverbot (`stlgbg_repressalien`):** Wer sich in der Steiermark beschwert, ein Verfahren einleitet oder dabei
  unterstützt, darf nach § 28 nicht deswegen gekündigt, entlassen oder sonst benachteiligt werden.
* **Verbot in der Vollziehung (`stlgbg_antidiskriminierung`):** Behörden und beauftragte Private dürfen im Land nicht wegen
  eines Diskriminierungsgrundes benachteiligen; die Staatsangehörigkeit ist ausgenommen, außer EU-Recht verlangt Gleichstellung.
* **Verjährung (`stlgbg_anspruch_verjaehrt`):** Ansprüche wegen Diskriminierung verjähren in drei Jahren.

## Annahmen und Lesarten

* ‚Als Reaktion‘ ist ein Merkmal der Handlung und eine Wertung. Fehlt es, sagt das Modell nichts über andere Normen (offen).
* Ob eine Diskriminierung nach §§ 4 und 10 vorliegt (auch die sachliche Rechtfertigung der mittelbaren nach § 4 Abs 2), ist eine
  Eingabe. § 30 wird nur bei einer Ungleichbehandlung geprüft, nicht bei Belästigung.
* Die Verjährung von drei Jahren (§ 32 Abs 3) beginnt mit einem Tag, den § 1486 ABGB nennt; er ist eine Eingabe. Fällt das Ende
  auf einen freien Tag, bleibt die Rechtzeitigkeit offen.

## Mutation

`tools/mutiere.py`: 97 Mutanten, 86 gültig. Sechs Überlebende ändern in der Vergleichseingabe `ohneRechtfertigung` ein einzelnes
`nein` auf `offen`; an Konjunktionen mit einem weiteren `nein` ändert das nichts (gleichwertig). Die übrigen Überlebenden
(Grenztag 22. 7. 2026) sind durch Beispiele geschlossen.

## Nicht modelliert

* @nicht-modelliert p30/abs4: Beispiele der Ungleichbehandlung nach Abs 3 mit ‚insbesondere‘; sie fallen unter die drei Voraussetzungen des Abs 3.
* @nicht-modelliert p31/t1/satz2: Verweis auf § 26 zur Höhe: die Bemessung nach dem Gewicht der Beeinträchtigung ist Wertung.
-/

-- Modultabelle: §§ 28 bis 33 Steiermärkisches Landes-Gleichbehandlungsgesetz 2023 | `stlgbg_repressalien`, `stlgbg_antidiskriminierung`, `stlgbg_anspruch_verjaehrt`

set_option autoImplicit false

namespace AustrianLawLean.StmkLGlBG.Antidiskriminierung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 28: Benachteiligungsverbot von Bediensteten -/

/-- Worauf die Benachteiligung eine Reaktion ist (§ 28 Abs 1 bis 5). -/
inductive Anlass where
  /-- Gleichbehandlungsgebot (Abs 1). -/
  | gleichbehandlung
  /-- Freizügigkeit nach Art 45 AEUV (Abs 2). -/
  | freizuegigkeit
  /-- Richtlinie (EU) 2019/1152, transparente Arbeitsbedingungen (Abs 3). -/
  | arbeitsbedingungen
  /-- Richtlinie (EU) 2019/1158, Art 4, 5, 6 und 9, Vereinbarkeit (Abs 4). -/
  | vereinbarkeit
  /-- Richtlinie (EU) 2024/1233, Art 14 (Abs 5). -/
  | richtlinie1233
  deriving DecidableEq, Repr

/-- Wer geschützt sein will. -/
inductive Geschuetzte where
  /-- Bedienstete, die selbst beschweren, ein Verfahren einleiten oder die Rechte gebrauchen. -/
  | bedienstete
  /-- Bedienstete, die als Zeugen, Auskunftspersonen oder Unterstützer auftreten (Abs 1 Satz 2). -/
  | zeugeOderUnterstuetzer
  /-- Personen, die ein Dienstverhältnis zum Land, zu einer Gemeinde oder einem Gemeindeverband anstreben. -/
  | bewerber
  deriving DecidableEq, Repr

/-- Reicht der Schutz des Absatzes bis zu dieser Person? Zeugen und Unterstützer nennt nur Abs 1, Bewerberinnen und Bewerber
    nur Abs 2 und 5. -/
def geschuetzt : Anlass → Geschuetzte → Bool
  | _, .bedienstete => true
  | .gleichbehandlung, .zeugeOderUnterstuetzer => true
  | .freizuegigkeit, .bewerber => true
  | .richtlinie1233, .bewerber => true
  | _, _ => false

/-- § 28 Abs 1 bis 5: Darf die Dienstgeberin nicht entlassen, kündigen oder sonst benachteiligen? `ja` nur, wenn die Person
    geschützt ist und die Handlung eine Reaktion auf die Beschwerde, das Verfahren oder die Unterstützung ist; sonst sagt § 28
    nichts. Für Tage vor dem 22. 7. 2026 `none`.
    @key 20001756/p28/abs1/satz1
    @key 20001756/p28/abs1/satz2
    @key 20001756/p28/abs2/satz1
    @key 20001756/p28/abs2/satz2
    @key 20001756/p28/abs3/satz1
    @key 20001756/p28/abs4/satz1
    @key 20001756/p28/abs5/satz1
    @key 20001756/p28/abs5/satz2 -/
def benachteiligungVerboten (tag : Datum) (anlass : Anlass) (wer : Geschuetzte) (alsReaktion : Wertung) : Option Wertung :=
  if Datum.lt tag Fristen.fassungAb27 then none
  else some (if geschuetzt anlass wer && (alsReaktion == .ja) then .ja else .offen)

theorem stlgbg_repressalien :
    benachteiligungVerboten ⟨2027, 1, 4⟩ .gleichbehandlung .zeugeOderUnterstuetzer ja = some ja ∧
    benachteiligungVerboten ⟨2026, 7, 22⟩ .gleichbehandlung .bedienstete ja = some ja ∧
    benachteiligungVerboten ⟨2026, 7, 21⟩ .gleichbehandlung .bedienstete ja = none ∧
    benachteiligungVerboten ⟨2027, 1, 4⟩ .freizuegigkeit .bewerber ja = some ja ∧
    benachteiligungVerboten ⟨2027, 1, 4⟩ .richtlinie1233 .bewerber ja = some ja ∧
    benachteiligungVerboten ⟨2027, 1, 4⟩ .arbeitsbedingungen .bewerber ja = some offen ∧
    benachteiligungVerboten ⟨2027, 1, 4⟩ .vereinbarkeit .zeugeOderUnterstuetzer ja = some offen ∧
    benachteiligungVerboten ⟨2027, 1, 4⟩ .freizuegigkeit .zeugeOderUnterstuetzer ja = some offen ∧
    benachteiligungVerboten ⟨2027, 1, 4⟩ .gleichbehandlung .bedienstete nein = some offen ∧
    benachteiligungVerboten ⟨2027, 1, 4⟩ .gleichbehandlung .bedienstete offen = some offen := by decide +kernel

/-- Welche Richtlinienrechte die Bediensteten meinen, wegen derer gekündigt wurde. -/
inductive Kuendigungsanlass where
  /-- Richtlinie 2019/1152: Kündigung oder Maßnahme mit gleicher Wirkung (Abs 3). -/
  | transparenzRl
  /-- Art 4, 5 oder 6 der Richtlinie 2019/1158 (Vaterschaftsurlaub, Elternurlaub, Pflege; Abs 4). -/
  | urlaubsrechte
  /-- Art 9 der Richtlinie 2019/1158 (flexible Arbeitsregelungen; Abs 4). -/
  | flexibleArbeit
  deriving DecidableEq, Repr

/-- § 28 Abs 3 Satz 2 und Abs 4 Satz 2: Wer meint, deswegen gekündigt worden zu sein, kann hinreichend genaue Gründe verlangen;
    bei Abs 3 auch für Maßnahmen mit gleicher Wirkung, bei Abs 4 nur für eine Kündigung.
    @key 20001756/p28/abs3/satz2
    @key 20001756/p28/abs4/satz2 -/
def gruendeVerlangen (tag : Datum) (anlass : Kuendigungsanlass) (meintDeswegen gekuendigt gleicheWirkung : Bool) :
    Option Wertung :=
  if Datum.lt tag Fristen.fassungAb27 then none
  else some (
    if meintDeswegen && (gekuendigt || (anlass == .transparenzRl && gleicheWirkung)) then .ja else .offen)

/-- § 28 Abs 3 Satz 3 und Abs 4 Satz 3: Muss die Dienstgeberin die verlangten Gründe schriftlich darlegen? Bei Abs 3 ja. Bei
    Art 4 bis 6 nennt der Text ‚den Dienstnehmer‘ (Spannungen): offen. Bei Art 9 sagt er nichts zur Schriftform: offen.
    @key 20001756/p28/abs3/satz3
    @key 20001756/p28/abs4/satz3 -/
def gruendeSchriftlich : Kuendigungsanlass → Wertung
  | .transparenzRl => .ja
  | .urlaubsrechte => .offen
  | .flexibleArbeit => .offen

theorem stlgbg_kuendigungsgruende :
    gruendeVerlangen ⟨2027, 1, 4⟩ .transparenzRl true false true = some ja ∧
    gruendeVerlangen ⟨2027, 1, 4⟩ .urlaubsrechte true true false = some ja ∧
    gruendeVerlangen ⟨2027, 1, 4⟩ .flexibleArbeit true false true = some offen ∧
    gruendeVerlangen ⟨2027, 1, 4⟩ .transparenzRl false true true = some offen ∧
    gruendeVerlangen ⟨2026, 7, 21⟩ .transparenzRl true true false = none ∧
    gruendeVerlangen ⟨2026, 7, 22⟩ .transparenzRl true true false = some ja ∧
    gruendeSchriftlich .transparenzRl = ja ∧ gruendeSchriftlich .urlaubsrechte = offen ∧
    gruendeSchriftlich .flexibleArbeit = offen := by decide +kernel

/-- § 28 Abs 6: Die 14 Tage des § 27 Abs 4 gelten sinngemäß: Anfechtung binnen 14 Tagen ab Zugang.
    @key 20001756/p28/abs6 -/
def anfechtungsEnde (zugang : Datum) : Datum := Fristen.anfechtung14Tage zugang

/-- § 28 Abs 6 mit § 27 Abs 7: Die Beweislast kehrt sich sinngemäß um, wenn Tatsachen glaubhaft gemacht werden, die eine
    Diskriminierung vermuten lassen. Ohne Glaubhaftmachung sagt die Norm nichts. -/
def beweislastBeiDienstgeber28 (glaubhaft : Wertung) : Wertung := if glaubhaft == .ja then .ja else .offen

theorem stlgbg_anfechtung_frist :
    anfechtungsEnde ⟨2027, 1, 4⟩ = ⟨2027, 1, 18⟩ ∧ anfechtungsEnde ⟨2027, 2, 20⟩ = ⟨2027, 3, 6⟩ ∧
    beweislastBeiDienstgeber28 ja = ja ∧ beweislastBeiDienstgeber28 offen = offen ∧
    beweislastBeiDienstgeber28 nein = offen := by decide +kernel

/-! ## § 29 und § 30: Diskriminierungsverbot in der Vollziehung -/

/-- Die Angelegenheiten des § 29 Abs 2. -/
inductive Angelegenheit where
  | gesundheit
  | soziales
  | bildung
  | gueterUndDienstleistungen
  | erwerbstaetigkeit
  | andere
  deriving DecidableEq, Repr

/-- Wer handelt (§ 29 Abs 3). -/
inductive Handelnde where
  | landesorgan
  | gemeindeorgan
  | selbstverwaltung
  | beauftragtePrivate
  /-- Sonstige Person, soweit ihre Tätigkeit der Regelungskompetenz des Landes unterliegt (Z 5). -/
  | sonstigePerson
  | andere
  deriving DecidableEq, Repr

/-- Worauf die Benachteiligung beruht. -/
inductive Grund where
  | diskriminierungsgrund
  /-- Staatsangehörigkeit oder die Rechtsstellung von Drittstaatsangehörigen und Staatenlosen (Abs 4). -/
  | staatsangehoerigkeit
  /-- Diskriminierungsgrund Alter. -/
  | alter
  deriving DecidableEq, Repr

/-- Form der Handlung (§ 29 Abs 1). -/
inductive Form where
  | ungleichbehandlung
  | belaestigung
  deriving DecidableEq, Repr

/-- § 30 Abs 1 bis 3: Die Wertungen zur Rechtfertigung; Abs 3 nur beim Alter. -/
structure Rechtfertigung where
  /-- Abs 1: Das Merkmal ist wegen der Art der Tätigkeit eine wesentliche und entscheidende Voraussetzung. -/
  wesentlich : Wertung
  /-- Abs 1: rechtmäßiger Zweck. -/
  zweck : Wertung
  /-- Abs 1: angemessene Anforderung. -/
  angemessen : Wertung
  /-- Abs 2: Maßnahme zur Förderung der Gleichstellung. -/
  foerdermassnahme : Wertung
  /-- Abs 3 Z 1: objektiv und angemessen. -/
  altersObjektiv : Wertung
  /-- Abs 3 Z 2: durch ein legitimes Ziel gerechtfertigt. -/
  altersZiel : Wertung
  /-- Abs 3 Z 3: Mittel angemessen und erforderlich. -/
  altersMittel : Wertung
  deriving DecidableEq, Repr

/-- § 30 Abs 1 bis 3: Liegt einer der Rechtfertigungsgründe vor? `nein` heißt: keiner des § 30.
    @key 20001756/p30/abs1
    @key 20001756/p30/abs2
    @key 20001756/p30/abs3 -/
def gerechtfertigtNach30 (r : Rechtfertigung) (grund : Grund) : Wertung :=
  ((r.wesentlich.und (r.zweck.und r.angemessen)).oder r.foerdermassnahme).oder
    (if grund == .alter then r.altersObjektiv.und (r.altersZiel.und r.altersMittel) else .nein)

/-- Ergebnis zum Verbot des § 29. -/
inductive Verbot where
  /-- Verboten. -/
  | verboten
  /-- § 29 erfasst den Fall nicht; über andere Normen sagt das nichts. -/
  | nichtErfasst
  | offen
  deriving DecidableEq, Repr

/-- § 29: Fällt die Handlung unter das Verbot? Angelegenheit und handelnde Stelle müssen genannt sein, die Angelegenheit in die
    Regelungskompetenz des Landes fallen, und es muss ein Diskriminierungsgrund wirken. Bei der Staatsangehörigkeit nur, wenn
    EU-Vorschriften oder Staatsverträge entgegenstehen (Abs 4). Eine Ungleichbehandlung mit Rechtfertigung nach § 30 ist keine
    Diskriminierung; Belästigung lässt sich nicht so rechtfertigen.
    @key 20001756/p29/abs1
    @key 20001756/p29/abs2
    @key 20001756/p29/abs2/z1
    @key 20001756/p29/abs2/z2
    @key 20001756/p29/abs2/z3
    @key 20001756/p29/abs2/z4
    @key 20001756/p29/abs2/z5
    @key 20001756/p29/abs3
    @key 20001756/p29/abs4 -/
def verbot29 (a : Angelegenheit) (kompetenzLand : Wertung) (h : Handelnde) (grund : Grund) (diskriminiert : Wertung)
    (euEntgegen : Wertung) (form : Form) (r : Rechtfertigung) : Verbot :=
  if a == .andere || h == .andere then .nichtErfasst
  else
    let tatbestand := (kompetenzLand.und diskriminiert).und (if grund == .staatsangehoerigkeit then euEntgegen else .ja)
    let rechtfertigt := if form == .belaestigung then .nein else gerechtfertigtNach30 r grund
    match tatbestand.und rechtfertigt.nicht with
    | .ja => .verboten
    | .nein => .nichtErfasst
    | .offen => .offen

/-- Keine Rechtfertigung nach § 30 geltend. -/
def ohneRechtfertigung : Rechtfertigung := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩

theorem stlgbg_antidiskriminierung :
    verbot29 .gesundheit ja .landesorgan .diskriminierungsgrund ja nein .ungleichbehandlung ohneRechtfertigung = .verboten ∧
    verbot29 .andere ja .landesorgan .diskriminierungsgrund ja nein .ungleichbehandlung ohneRechtfertigung = .nichtErfasst ∧
    verbot29 .soziales ja .andere .diskriminierungsgrund ja nein .ungleichbehandlung ohneRechtfertigung = .nichtErfasst ∧
    verbot29 .bildung nein .gemeindeorgan .diskriminierungsgrund ja nein .ungleichbehandlung ohneRechtfertigung = .nichtErfasst ∧
    verbot29 .bildung offen .gemeindeorgan .diskriminierungsgrund ja nein .ungleichbehandlung ohneRechtfertigung = .offen ∧
    verbot29 .gueterUndDienstleistungen ja .beauftragtePrivate .diskriminierungsgrund nein nein .ungleichbehandlung
      ohneRechtfertigung = .nichtErfasst ∧
    verbot29 .erwerbstaetigkeit ja .selbstverwaltung .staatsangehoerigkeit ja nein .ungleichbehandlung ohneRechtfertigung
      = .nichtErfasst ∧
    verbot29 .erwerbstaetigkeit ja .sonstigePerson .staatsangehoerigkeit ja ja .ungleichbehandlung ohneRechtfertigung
      = .verboten ∧
    verbot29 .soziales ja .landesorgan .staatsangehoerigkeit ja offen .ungleichbehandlung ohneRechtfertigung = .offen ∧
    verbot29 .soziales ja .landesorgan .diskriminierungsgrund ja nein .ungleichbehandlung
      ⟨ja, ja, ja, nein, nein, nein, nein⟩ = .nichtErfasst ∧
    verbot29 .soziales ja .landesorgan .diskriminierungsgrund ja nein .ungleichbehandlung
      ⟨ja, ja, nein, nein, nein, nein, nein⟩ = .verboten ∧
    verbot29 .soziales ja .landesorgan .diskriminierungsgrund ja nein .ungleichbehandlung
      ⟨nein, nein, nein, ja, nein, nein, nein⟩ = .nichtErfasst ∧
    verbot29 .soziales ja .landesorgan .alter ja nein .ungleichbehandlung ⟨nein, nein, nein, nein, ja, ja, ja⟩ = .nichtErfasst ∧
    verbot29 .soziales ja .landesorgan .alter ja nein .ungleichbehandlung ⟨nein, nein, nein, nein, ja, ja, nein⟩ = .verboten ∧
    verbot29 .soziales ja .landesorgan .diskriminierungsgrund ja nein .ungleichbehandlung
      ⟨nein, nein, nein, nein, ja, ja, ja⟩ = .verboten ∧
    verbot29 .soziales ja .landesorgan .diskriminierungsgrund ja nein .belaestigung ⟨ja, ja, ja, ja, nein, nein, nein⟩
      = .verboten ∧
    verbot29 .soziales ja .landesorgan .diskriminierungsgrund ja nein .ungleichbehandlung
      ⟨offen, ja, ja, nein, nein, nein, nein⟩ = .offen := by decide

/-! ## §§ 31 und 32: Ersatz, Vertretung, Beweislast und Verjährung -/

/-- § 31 Satz 1: Anspruch auf Ersatz des Vermögensschadens und Entschädigung bei Verstoß gegen § 29.
    @key 20001756/p31/t1/satz1 -/
def anspruch31 : Verbot → Wertung
  | .verboten => .ja
  | .nichtErfasst => .nein
  | .offen => .offen

/-- § 32 Abs 1: Eine Interessenvertretung darf mit Zustimmung der benachteiligten Person in deren Namen klagen. Für Tage vor
    dem 22. 7. 2026 `none`.
    @key 20001756/p32/abs1 -/
def vertretungBerechtigt (tag : Datum) (zustimmung inDerenNamen : Bool) (sachlichInBetracht : Wertung) : Option Wertung :=
  if Datum.lt tag Fristen.fassungAb27 then none
  else some ((Wertung.ofBool (zustimmung && inDerenNamen)).und sachlichInBetracht)

/-- § 32 Abs 2: Vor dem ordentlichen Gericht muss die klagende Person die Verletzung glaubhaft machen; dann hat die beklagte zu
    beweisen, dass kein Diskriminierungsgrund maßgebend war. Ohne Glaubhaftmachung kehrt sich die Last nicht um.
    @key 20001756/p32/abs2/satz1
    @key 20001756/p32/abs2/satz2 -/
def beweislastBeiBeklagten32 (ordentlichesGericht : Bool) (glaubhaft : Wertung) : Wertung :=
  if !ordentlichesGericht then .offen else glaubhaft

/-- § 32 Abs 3: Rechtzeitig geltend gemacht, wenn die Klage innerhalb von drei Jahren ab dem Beginn nach § 1486 ABGB einlangt
    (Wochenende am Ende offen).
    @key 20001756/p32/abs3 -/
def nichtVerjaehrt (beginn klage : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Fristen.dreiJahre beginn) klage

theorem stlgbg_ersatz_vertretung :
    anspruch31 .verboten = ja ∧ anspruch31 .nichtErfasst = nein ∧ anspruch31 .offen = offen ∧
    vertretungBerechtigt ⟨2027, 1, 4⟩ true true ja = some ja ∧
    vertretungBerechtigt ⟨2027, 1, 4⟩ false true ja = some nein ∧
    vertretungBerechtigt ⟨2027, 1, 4⟩ true false ja = some nein ∧
    vertretungBerechtigt ⟨2027, 1, 4⟩ true true offen = some offen ∧
    vertretungBerechtigt ⟨2026, 7, 21⟩ true true ja = none ∧
    vertretungBerechtigt ⟨2026, 7, 22⟩ true true ja = some ja ∧
    beweislastBeiBeklagten32 true ja = ja ∧ beweislastBeiBeklagten32 true nein = nein ∧
    beweislastBeiBeklagten32 false ja = offen := by decide +kernel

theorem stlgbg_anspruch_verjaehrt :
    nichtVerjaehrt ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = ja ∧ nichtVerjaehrt ⟨2027, 1, 4⟩ ⟨2030, 1, 5⟩ = nein ∧
    nichtVerjaehrt ⟨2027, 1, 5⟩ ⟨2030, 1, 6⟩ = offen ∧ nichtVerjaehrt ⟨2027, 1, 5⟩ ⟨2030, 1, 8⟩ = nein := by
  decide +kernel

/-! ## § 33: Benachteiligungsverbot in der Vollziehung -/

/-- § 33: Organe nach § 29 Abs 3 dürfen niemanden als Reaktion auf eine Beschwerde oder ein Verfahren benachteiligen, auch nicht
    Zeugen, Auskunftspersonen oder Unterstützer.
    @key 20001756/p33/t1/satz1
    @key 20001756/p33/t1/satz2 -/
def repressalieVerboten33 (h : Handelnde) (beschwerdeVerfahrenOderUnterstuetzung alsReaktion : Wertung) : Wertung :=
  if h == .andere then .offen
  else if (beschwerdeVerfahrenOderUnterstuetzung.und alsReaktion) == .ja then .ja else .offen

theorem stlgbg_repressalie_vollziehung :
    repressalieVerboten33 .landesorgan ja ja = ja ∧ repressalieVerboten33 .sonstigePerson ja ja = ja ∧
    repressalieVerboten33 .andere ja ja = offen ∧ repressalieVerboten33 .gemeindeorgan nein ja = offen ∧
    repressalieVerboten33 .gemeindeorgan ja offen = offen := by decide

end AustrianLawLean.StmkLGlBG.Antidiskriminierung
