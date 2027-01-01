import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Abwesenheit, ärztliche Untersuchung, Meldepflichten, Benachteiligungsverbot, Dienstweg und Wohnsitz (§§ 51 bis 55 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 51 (`NOR12098860`), § 52 (`NOR40078365`), § 53 (`NOR40265548`), § 53a (`NOR40265549`), § 54 (`NOR40251033`), § 55 (`NOR12098864`).

Geltung: Text, wie er am 1. Jänner 2027 gilt. Personenkreis: Beamtinnen und Beamte des Bundes im Dienststand; für den Ruhestand siehe § 61
(Modul `Nebenpflichten`). Vertragsbedienstete, Landes- und Gemeindebeamte und Richterinnen und Richter sind nicht erfasst.

Zitate:
* **§ 51 Abs 2 BDG:** „Ist der Beamte durch Krankheit, Unfall oder Gebrechen an der Ausübung seines Dienstes verhindert, so hat er
  seinem Vorgesetzten eine ärztliche Bescheinigung über den Beginn der Krankheit und nach Möglichkeit über die voraussichtliche Dauer
  der Dienstverhinderung vorzulegen, wenn er dem Dienst länger als drei Arbeitstage fernbleibt oder der Vorgesetzte oder der Leiter der
  Dienststelle es verlangt.“
* **§ 52 Abs 2 Satz 3 BDG:** „Eine Anordnung im Sinne des ersten Satzes ist spätestens drei Monate nach Beginn der Abwesenheit vom
  Dienst und sodann in Abständen von längstens drei Monaten zu erteilen.“
* **§ 53 Abs 1 BDG:** „Wird dem Beamten in Ausübung seines Dienstes der begründete Verdacht einer von Amts wegen zu verfolgenden
  gerichtlich strafbaren Handlung bekannt, die den Wirkungsbereich der Dienststelle betrifft, der er angehört, so hat er dies
  unverzüglich dem Leiter der Dienststelle zu melden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (VwGH, Rechtssätze): `ris.py judikatur "BDG 1979 §51" --gericht Vwgh` (266 Treffer) und `… §52` (77 Treffer), je die ersten zehn
nach Norm gesehen. Zu §§ 53 bis 55 wurde nicht abgefragt.
* **VwGH Ra 2024/12/0128 (ECLI:AT:VWGH:2026:RA2024120128.L01):** Die Pflicht zur zumutbaren Mitwirkung an einer ärztlichen Untersuchung
  ist nicht schon verletzt, weil der Beamte »nicht regelmäßig in Kontakt tritt«; sie setzt voraus, dass die Dienstbehörde eine
  Aufforderung zur Kenntnis bringt, der der Beamte trotz Zumutbarkeit nicht nachkommt. Im Modell ist die Verweigerung eine Eingabe, die
  eine solche Aufforderung voraussetzt.
* **VwGH Ra 2023/12/0152 (ECLI:AT:VWGH:2026:RA2023120152.L02):** »Die Anordnung einer ärztlichen Untersuchung nach § 51 Abs. 2 letzter Satz in Verbindung mit § 52 Abs. 2 BDG 1979 hat in der Form einer Weisung zu erfolgen«. Das Modell führt die Anordnung als Eingabe.

## Spannungen

### § 51 Abs 2 BDG: Bescheinigung und Vertrauen auf sie
**Art:** Ergänzung. **Wortlaut:** Satz 1 verlangt die ärztliche Bescheinigung; ob ihr vertraut werden darf, sagt der Text nicht.
**Rechtsprechung:** Nach VwGH Ra 2024/12/0116 (ECLI:AT:VWGH:2026:RA2024120116.L01, Stammrechtssatz wie 2003/12/0054) darf der Beamte auf die vorgelegte Bestätigung vertrauen,
bis ihm die Dienstbehörde Entgegenstehendes nachweislich mitteilt. **Modell:** bildet nur die Pflichten des Wortlauts ab.

## Befunde

* **Mehr als drei Arbeitstage:** Ohne Verlangen ist die ärztliche Bescheinigung erst ab dem vierten Arbeitstag vorzulegen
  (`bdg_bescheinigung_ab_viertem_tag`).
* **Vertrauensverhältnis:** Wo die Meldung eine Vertrauensarbeit beeinträchtigen würde, entfällt die Meldepflicht, außer die Leitung
  verfügt sie (`bdg_vertrauensverhaeltnis_entlastet`).

## Annahmen

* „Unverzüglich“ ist nicht in Tage übersetzt.
* Die Dreimonatsfrist des § 52 Abs 2 wird mit Monatsaddition gerechnet; ein Ende am Wochenende wird nicht verschoben (Höchstfrist der Behörde).
* Begründeter Verdacht, Beeinträchtigung und Zumutbarkeit sind Feststellungen des Aufrufers.

## Nicht modelliert

* Das Verfahren der internen und externen Stellen nach dem HSchG und das BAK-G selbst; Schutz- und Beweisregeln des 4. Hauptstücks des HSchG.

@nicht-modelliert p52/abs2/satz2: Fachärzte sind beizuziehen, soweit erforderlich; die Erforderlichkeit ist eine Beurteilung im Einzelfall
@nicht-modelliert p54/abs1/satz2: Pflicht zur unverzüglichen Weiterleitung ohne weitere Voraussetzung
@nicht-modelliert p55/abs1/satz1: Beeinträchtigung durch den Wohnsitz ist eine Wertung im Einzelfall und die einzige Voraussetzung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51 bis 55 BDG (Abwesenheit, Untersuchung, Meldepflichten, Benachteiligungsverbot, Dienstweg, Wohnsitz), VwGH Ra 2024/12/0128, Ra 2023/12/0152 | `bdg_bescheinigung_ab_viertem_tag`, `bdg_vertrauensverhaeltnis_entlastet`, `bdg_keine_benachteiligung_bei_gutem_glauben`

namespace AustrianLawLean.BDG.Meldungen

open AustrianLawLean.Grundlagen

/-! ## Abwesenheit (§ 51 BDG) -/

/-- § 51 Abs 1: Wer abwesend ist, ohne befreit oder enthoben zu sein, hat den Grund unverzüglich zu melden und die Abwesenheit zu
    rechtfertigen.
    @key p51/abs1 -/
def abwesenheitZuMelden (abwesend befreit enthoben : Bool) : Bool := abwesend && !befreit && !enthoben

/-- § 51 Abs 2 Satz 1: Ärztliche Bescheinigung bei Verhinderung durch Krankheit, Unfall oder Gebrechen: länger als drei Arbeitstage oder auf
    Verlangen. @key p51/abs2/satz1 -/
def bescheinigungVorzulegen (krankOderUnfall : Bool) (arbeitstage : Nat) (verlangt : Bool) : Bool :=
  krankOderUnfall && (decide (3 < arbeitstage) || verlangt)

/-- § 51 Abs 2 Satz 2: Gilt die Abwesenheit als nicht gerechtfertigt? Nur diese drei Fälle sagen es; sonst bleibt offen, ob sie gerechtfertigt ist.
    @key p51/abs2/satz2 -/
def nichtGerechtfertigt (bescheinigungNichtVorgelegt entziehtZumutbarerBehandlung verweigertZumutbareMitwirkung : Bool) : Option Bool :=
  if bescheinigungNichtVorgelegt || entziehtZumutbarerBehandlung || verweigertZumutbareMitwirkung then some true else none

/-- Befund: Ohne Verlangen ist die Bescheinigung erst ab dem vierten Arbeitstag fällig. -/
theorem bdg_bescheinigung_ab_viertem_tag : bescheinigungVorzulegen true 3 false = false ∧ bescheinigungVorzulegen true 4 false = true := by
  decide

example : abwesenheitZuMelden true false false = true ∧ abwesenheitZuMelden false false false = false ∧
    abwesenheitZuMelden true true false = false ∧ abwesenheitZuMelden true false true = false ∧
    bescheinigungVorzulegen true 1 true = true ∧ bescheinigungVorzulegen false 9 true = false ∧
    nichtGerechtfertigt true false false = some true ∧ nichtGerechtfertigt false true false = some true ∧
    nichtGerechtfertigt false false true = some true ∧ nichtGerechtfertigt false false false = none := by
  decide

/-! ## Ärztliche Untersuchung (§ 52 BDG) -/

/-- § 52 Abs 1 und Abs 2 Satz 1: Muss sich der Beamte auf Anordnung der Dienstbehörde untersuchen lassen?
    @key p52/abs1 @key p52/abs2/satz1 -/
def untersuchungZuDulden (anordnung berechtigteZweifelEignung abwesendWegenKrankheit : Bool) : Option Bool :=
  if anordnung && (berechtigteZweifelEignung || abwesendWegenKrankheit) then some true else none

/-- § 52 Abs 2 Satz 3: Spätester Tag für die nächste Anordnung: drei Monate nach Beginn der Abwesenheit, danach drei Monate nach der letzten.
    @key p52/abs2/satz3 -/
def naechsteAnordnungSpaetestens (beginnAbwesenheit : Datum) (letzteAnordnung : Option Datum) : Datum :=
  match letzteAnordnung with
  | none => beginnAbwesenheit.plusMonate 3
  | some d => d.plusMonate 3

example : untersuchungZuDulden true true false = some true ∧ untersuchungZuDulden true false true = some true ∧
    untersuchungZuDulden true false false = none ∧ untersuchungZuDulden false true true = none ∧
    naechsteAnordnungSpaetestens ⟨2027, 1, 15⟩ none = ⟨2027, 4, 15⟩ ∧
    naechsteAnordnungSpaetestens ⟨2027, 1, 15⟩ (some ⟨2027, 4, 1⟩) = ⟨2027, 7, 1⟩ := by
  decide +kernel

/-! ## Meldepflichten (§ 53 BDG)

@nicht-modelliert p53/abs1b/satz1: Einleitung („Der Leiter der Dienststelle kann aus“); die Verfügung ist in `meldepflicht` Eingabe
@nicht-modelliert p53/abs1b/s1: Schlussteil der Ermächtigung, in `meldepflicht` als Eingabe `leiterVerfuegt` berücksichtigt
-/

/-- Angaben zum Verdacht einer Straftat (§ 53 Abs 1). -/
structure Verdacht where
  /-- In Ausübung des Dienstes bekannt geworden. -/
  inAusuebungDesDienstes : Bool
  /-- Begründeter Verdacht. -/
  begruendet : Bool
  /-- Von Amts wegen zu verfolgende, gerichtlich strafbare Handlung. -/
  vonAmtsWegen : Bool
  /-- Betrifft den Wirkungsbereich der eigenen Dienststelle. -/
  eigeneDienststelle : Bool
  /-- Die Meldung würde eine amtliche Tätigkeit beeinträchtigen, deren Wirksamkeit eines persönlichen Vertrauensverhältnisses bedarf (Abs 1a). -/
  vertrauensverhaeltnis : Bool
  /-- Die Leitung hat aus Gründen der Person oder der Tätigkeit eine Meldepflicht verfügt (Abs 1b). -/
  leiterVerfuegt : Bool
  /-- Es wurde bereits nach § 53a gemeldet oder ein Hinweis gegeben (Abs 1d). -/
  nach53aGemeldet : Bool

/-- Folge für den Verdacht. -/
inductive Verdachtsfolge where
  /-- Unverzüglich der Leitung der Dienststelle zu melden. -/
  | melden
  /-- Nach § 53 keine Meldepflicht (aus anderen Vorschriften kann sich eine ergeben). -/
  | keinePflichtNach53
  /-- Die Pflicht ist durch die Meldung nach § 53a erfüllt. -/
  | erfuellt
  deriving DecidableEq, Repr

/-- § 53 Abs 1, 1a, 1b und 1d.
    @key p53/abs1 @key p53/abs1a @key p53/abs1b/z1 @key p53/abs1b/z2 @key p53/abs1d -/
def meldepflicht (v : Verdacht) : Verdachtsfolge :=
  if !v.inAusuebungDesDienstes || !v.begruendet || !v.vonAmtsWegen || !v.eigeneDienststelle then .keinePflichtNach53
  else if v.vertrauensverhaeltnis && !v.leiterVerfuegt then .keinePflichtNach53
  else if v.nach53aGemeldet then .erfuellt
  else .melden

/-- Muster: begründeter Verdacht aus dem eigenen Dienst. -/
def verdachtMuster : Verdacht :=
  { inAusuebungDesDienstes := true, begruendet := true, vonAmtsWegen := true, eigeneDienststelle := true, vertrauensverhaeltnis := false,
    leiterVerfuegt := false, nach53aGemeldet := false }

/-- Befund: Das Vertrauensverhältnis entlastet, die Verfügung der Leitung hebt das auf. -/
theorem bdg_vertrauensverhaeltnis_entlastet : meldepflicht { verdachtMuster with vertrauensverhaeltnis := true } = .keinePflichtNach53 ∧
    meldepflicht { verdachtMuster with vertrauensverhaeltnis := true, leiterVerfuegt := true } = .melden := by
  decide

example : meldepflicht verdachtMuster = .melden ∧ meldepflicht { verdachtMuster with nach53aGemeldet := true } = .erfuellt ∧
    meldepflicht { verdachtMuster with inAusuebungDesDienstes := false } = .keinePflichtNach53 ∧
    meldepflicht { verdachtMuster with begruendet := false } = .keinePflichtNach53 ∧
    meldepflicht { verdachtMuster with vonAmtsWegen := false } = .keinePflichtNach53 ∧
    meldepflicht { verdachtMuster with eigeneDienststelle := false } = .keinePflichtNach53 := by
  decide

/-- § 53 Abs 1c: Dienstverhinderung durch Einwirken Dritter: unverzüglich der Dienstbehörde melden und auf Verlangen Daten und Beweismittel für
    Ersatzansprüche bekanntgeben.
    @key p53/abs1c/satz1 @key p53/abs1c/satz2 -/
def dritteinwirkungZuMelden (dienstverhindert durchDritteGanzOderTeilweise : Bool) : Bool := dienstverhindert && durchDritteGanzOderTeilweise

/-- § 53 Abs 2: Dinge, die der Beamte der Dienstbehörde zu melden hat (soweit andere Vorschriften nicht weitere Meldepflichten festlegen). -/
inductive Aenderung where
  /-- Z 1: Namensänderung. -/
  | name
  /-- Z 2: Standesveränderung. -/
  | stand
  /-- Z 3: Staatsbürgerschaft, Staatsangehörigkeit oder Arbeitsmarktzugang. -/
  | staatsbuergerschaft
  /-- Z 4: Wohnsitz. -/
  | wohnsitz
  /-- Z 5: Verlust einer erforderlichen Berechtigung oder Befähigung, der Dienstkleidung, des Abzeichens, Ausweises oder Sachbehelfs. -/
  | berechtigungVerlust
  /-- Z 5a: Waffenverbot (nur wenn eine Dienstwaffe zugeteilt ist). -/
  | waffenverbot (dienstwaffeZugeteilt : Bool)
  /-- Z 6: Bescheid nach § 14 Abs 1 oder 2 BEinstG. -/
  | behindertenbescheid
  deriving DecidableEq, Repr

/-- § 53 Abs 2: Ist die Änderung zu melden?
    @key p53/abs2/satz1 @key p53/abs2/z1 @key p53/abs2/z2 @key p53/abs2/z3 @key p53/abs2/z4 @key p53/abs2/z5 @key p53/abs2/z5a
    @key p53/abs2/z6 -/
def zuMelden : Aenderung → Bool
  | .waffenverbot dienstwaffe => dienstwaffe
  | _ => true

example : dritteinwirkungZuMelden true true = true ∧ dritteinwirkungZuMelden true false = false ∧ dritteinwirkungZuMelden false true = false ∧
    zuMelden .name = true ∧ zuMelden .wohnsitz = true ∧ zuMelden (.waffenverbot true) = true ∧ zuMelden (.waffenverbot false) = false := by
  decide

/-- Was eine interne oder externe Meldestelle nach dem HSchG mit einem stichhaltigen Verdacht tut (§ 53 Abs 1e). -/
inductive Stellenverdacht where
  /-- Gerichtlich strafbare Handlung nach § 4 Abs 1 BAK-G. -/
  | bakDelikt
  /-- Andere von Amts wegen zu verfolgende Straftat. -/
  | sonstigeStraftat
  /-- Ausschließlich Dienstpflichtverletzung. -/
  | nurDienstpflichtverletzung
  deriving DecidableEq, Repr

/-- Rechtsfolge für die Meldestelle. -/
inductive Stellenfolge where
  /-- Anzeige erstatten. -/
  | anzeige
  /-- Unverzüglich der Leitung der betroffenen Dienststelle mitteilen. -/
  | mitteilungDienststelle
  /-- Unverzüglich der Leitung der Dienstbehörde (bei ihrer Betroffenheit: der Zentralstelle) mitteilen. -/
  | mitteilungDienstbehoerde
  /-- Z 1 und 2 gelten nicht: Die Stelle hat Aufgaben der Strafrechtspflege. -/
  | ziffernNichtAnwendbar
  deriving DecidableEq, Repr

/-- § 53 Abs 1e: Folge für die Meldestelle. `mitteilungZuUnterlassen`: Die Mitteilung muss aus Ermittlungs- oder Sicherheitsgründen unterbleiben
    und kann auch nicht an die Zentralstelle gehen; dann erstattet die Stelle Anzeige.
    @key p53/abs1e/satz1 @key p53/abs1e/z1 @key p53/abs1e/z2/satz1 @key p53/abs1e/z2/satz2 @key p53/abs1e/z2/satz3
    @key p53/abs1e/z3 @key p53/abs1e/s1 -/
def stellenfolge (v : Stellenverdacht) (strafrechtspflege mitteilungZuUnterlassen : Bool) : Stellenfolge :=
  match v with
  | .bakDelikt => if strafrechtspflege then .ziffernNichtAnwendbar else .anzeige
  | .sonstigeStraftat =>
    if strafrechtspflege then .ziffernNichtAnwendbar
    else if mitteilungZuUnterlassen then .anzeige else .mitteilungDienststelle
  | .nurDienstpflichtverletzung => .mitteilungDienstbehoerde

example : stellenfolge .bakDelikt false false = .anzeige ∧ stellenfolge .bakDelikt true false = .ziffernNichtAnwendbar ∧
    stellenfolge .sonstigeStraftat false false = .mitteilungDienststelle ∧ stellenfolge .sonstigeStraftat false true = .anzeige ∧
    stellenfolge .sonstigeStraftat true true = .ziffernNichtAnwendbar ∧ stellenfolge .nurDienstpflichtverletzung true false =
      .mitteilungDienstbehoerde := by
  decide

/-! ## Benachteiligungsverbot (§ 53a BDG)

@nicht-modelliert p53a/t1/satz3: Sinngemäße Anwendung des 4. Hauptstücks des HSchG (dort modellierte Schutzregeln werden hier nicht nachgebaut)
-/

/-- Wie gemeldet wurde. -/
inductive Meldeweg where
  /-- Meldung eines Verdachts nach § 4 Abs 1 BAK-G gemäß § 53 Abs 1 (Satz 1). -/
  | bakVerdachtNach53
  /-- Hinweis nach dem HSchG (Satz 1). -/
  | hinweisHSchG
  /-- Melderecht nach § 5 Abs 3 BAK-G oder Hinweisgebung nach § 6 oder § 14 Abs 2 HSchG an interne oder externe Stelle (Satz 2). -/
  | melderecht
  /-- Anderer Verdacht nach § 53 Abs 1 ohne HSchG-Bezug. -/
  | andererVerdachtNach53
  deriving DecidableEq, Repr

/-- § 53a Satz 1 und 2: Ist eine Benachteiligung als Reaktion auf die Meldung verboten? Für andere Wege sagt die Bestimmung nichts. Ob der
    gute Glaube auch beim Hinweis nach dem HSchG und beim Melderecht verlangt ist („Dasselbe gilt“), lässt der Satzbau offen; ohne ihn `none`.
    @key p53a/t1/satz1 @key p53a/t1/satz2 -/
def benachteiligungVerboten (w : Meldeweg) (guterGlaube : Bool) : Option Bool :=
  match w with
  | .bakVerdachtNach53 | .hinweisHSchG | .melderecht => if guterGlaube then some true else none
  | .andererVerdachtNach53 => none

/-- Befund: Wer gutgläubig einen Korruptionsverdacht meldet, darf deshalb nicht benachteiligt werden. -/
theorem bdg_keine_benachteiligung_bei_gutem_glauben : benachteiligungVerboten .bakVerdachtNach53 true = some true ∧
    benachteiligungVerboten .bakVerdachtNach53 false = none := by
  decide

example : benachteiligungVerboten .hinweisHSchG true = some true ∧ benachteiligungVerboten .melderecht true = some true ∧
    benachteiligungVerboten .hinweisHSchG false = none ∧ benachteiligungVerboten .melderecht false = none ∧
    benachteiligungVerboten .andererVerdachtNach53 true = none := by
  decide

/-! ## Dienstweg (§ 54 BDG) -/

/-- § 54 Abs 3: Eingaben, die in Dienstrechts- und Disziplinarangelegenheiten ohne Dienstweg eingebracht werden können. -/
inductive Eingabe where
  /-- Z 1: Rechtsmittel. -/
  | rechtsmittel
  /-- Z 2: Säumnisbeschwerden und Fristsetzungsanträge. -/
  | saeumnisOderFristsetzung
  /-- Z 3: Wiederaufnahme und Wiedereinsetzung. -/
  | wiederaufnahmeOderWiedereinsetzung
  /-- Z 4: Beschwerde an den VfGH und Revision an den VwGH. -/
  | hoechstgericht
  /-- Anderes Anbringen zum Dienstverhältnis oder zu den Aufgaben. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 54 Abs 1 bis 4: Muss der Dienstweg eingehalten werden? `dienstrechtsOderDisziplinarsache` gilt für Abs 3.
    @key p54/abs1/satz1 @key p54/abs2 @key p54/abs3/satz1 @key p54/abs3/z1 @key p54/abs3/z2 @key p54/abs3/z3 @key p54/abs3/z4
    @key p54/abs4 -/
def dienstwegErforderlich (e : Eingabe) (dienstrechtsOderDisziplinarsache gefahrImVerzug unzumutbar meldungNach53a : Bool) : Bool :=
  !(gefahrImVerzug || unzumutbar || meldungNach53a || (dienstrechtsOderDisziplinarsache && e != .sonstiges))

example : dienstwegErforderlich .sonstiges true false false false = true ∧ dienstwegErforderlich .rechtsmittel true false false false = false ∧
    dienstwegErforderlich .rechtsmittel false false false false = true ∧
    dienstwegErforderlich .saeumnisOderFristsetzung true false false false = false ∧
    dienstwegErforderlich .wiederaufnahmeOderWiedereinsetzung true false false false = false ∧
    dienstwegErforderlich .hoechstgericht true false false false = false ∧ dienstwegErforderlich .sonstiges false true false false = false ∧
    dienstwegErforderlich .sonstiges false false true false = false ∧ dienstwegErforderlich .sonstiges false false false true = false := by
  decide

/-! ## Wohnsitz (§ 55 BDG)

@nicht-modelliert p55/abs1/satz2: Keine Begünstigung allein wegen der Wohnungslage, „soweit gesetzlich nicht anderes bestimmt ist“ (Vorbehalt anderer Gesetze)
-/

/-- § 55 Abs 2: Dienstwohnung beziehen, wenn die Aufgaben es erfordern und sie zumutbar ist. @key p55/abs2 -/
def dienstwohnungZuBeziehen (aufgabenErfordern zugewiesen zumutbar : Bool) : Bool := aufgabenErfordern && zugewiesen && zumutbar

/-- § 55 Abs 3: Auf Anordnung darf bei besonderen dienstlichen Verhältnissen Dienstort oder Amtsgebiet nicht verlassen werden.
    @key p55/abs3 -/
def verlassenVerboten (anordnung besondereVerhaeltnisse : Bool) : Bool := anordnung && besondereVerhaeltnisse

example : dienstwohnungZuBeziehen true true true = true ∧
    dienstwohnungZuBeziehen false true true = false ∧ dienstwohnungZuBeziehen true false true = false ∧
    dienstwohnungZuBeziehen true true false = false ∧ verlassenVerboten true true = true ∧ verlassenVerboten true false = false ∧
    verlassenVerboten false true = false := by
  decide

end AustrianLawLean.BDG.Meldungen
