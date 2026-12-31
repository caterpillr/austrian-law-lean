import AustrianLawLean.BSVG.Beitragsgrundlage
import AustrianLawLean.GSVG.BeitraegeBesondere
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# BSVG: Option, Einkünfte, Angehörige, Höchst- und Mindestgrundlage, Zurechnung (§§ 23 bis 23b)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 23 (`NOR40225019`),
§ 23a (`NOR40182394`), § 23b (`NOR40120830`). Verordnungen BGBl. II Nr. 263/2025 (Beträge 2026) und BGBl. II Nr. 386/2026
(Beträge 2027). *BGBl. I Nr. 146/2026* ändert diese Paragraphen nicht.

Zitate:
* **§ 23 Abs 1a Satz 2 BSVG:** „Der Antrag ist bis zum 30. April des dem Beitragsjahr folgenden Jahres zu stellen, ab dem die
  Beitragsgrundlagenoption wirksam werden soll.“ Satz 3: „Ein solcher Antrag kann nur widerrufen werden, wenn eine Änderung
  in der Führung des land(forst)wirtschaftlichen Betriebes eintritt.“
* **§ 23 Abs 4 Satz 2 BSVG:** „Umfasst der Einkommensteuerbescheid auch Zeiträume, denen eine Vollpauschalierung zu Grunde
  liegt, so sind diese bei der Durchschnittsbetrachtung nicht zu berücksichtigen.“
* **§ 23 Abs 6 Z 1 BSVG:** „ein Drittel der gemäß Abs. 1 ermittelten Beitragsgrundlage“; „in der Pensionsversicherung jedoch
  die Hälfte dieser Beitragsgrundlage, wenn die nach § 2 Abs. 1 Z 2 pflichtversicherte Person das 27. Lebensjahr noch nicht
  vollendet hat“.
* **§ 23b Abs 2 Z 3 Satz 2 BSVG:** „Die Zurechnung ist hinsichtlich jeder betrieblichen Tätigkeit nur auf jeweils eine Person
  bis zu deren jeweils maßgeblicher Höchstbeitragsgrundlage zulässig.“

Ergänzend gelesen (nicht gehasht): BGBl. II Nr. 263/2025 und Nr. 386/2026, Abschnitte zum BSVG.

## Rechtsprechung

VwGH-Rechtssätze abgefragt am 31. Dezember 2026 für „BSVG §23“ (135 Treffer, die zehn neuesten gelesen, sie betreffen Abs 3)
und „BSVG §23b“ (0 Treffer). Justiz, VfGH, BVwG nicht abgefragt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Wortlautfrage zu § 23 Abs 6 Z 2:** Der Satz nennt „jeweils ein Sechstel der Beitragsgrundlage, die für den
land(forst)wirtschaftlichen Betrieb ermittelt wird, zuzüglich der Einkünfte nach Abs. 4, 4a und 4b“. Ob das Sechstel auch die
Einkünfte erfasst, sagt er nicht (bei der Z 3 nennt er die „Hälfte der Einkünfte“ eigens). Das Modell gibt beide Werte
(`ehegattenKinderGrundlage`).

## Befunde

* **Option bis zum 30. April des Folgejahres (`option_frist`):** Später ist nicht rechtzeitig; ein freier Tag ist offen.
* **Kinder unter 27 zählen in der Pensionsversicherung mit der Hälfte, sonst mit einem Drittel (`angehoerige_teile`).**
* **Zurechnung nach § 23b bis zwei Drittel, 100 Prozent oder die Hälfte (`zurechnung_grenzen`).**

## Annahmen

(1) Beträge in Cent. (2) Teile der Grundlage werden kaufmännisch auf Cent gerundet (Abs 6 Schlussteil: „auf Cent zu runden“).
(3) Ob ein Fristende an einem freien Tag auf den nächsten Werktag rückt, ist offen. (4) Die Beträge 2027 stammen aus
BGBl. II Nr. 386/2026; frühere und spätere Jahre sind nicht geführt (`none`).

Mutationstest: 223 Mutanten, 188 gültig, 183 getötet. Die fünf Überlebenden sind gleichwertig: Der 30. April ist nie
Karfreitag (dreimal Kalender), `max` ist vertauschbar, Familienzeit- und Übergangsgeld rechnen gleich.

## Nicht modelliert

@nicht-modelliert p23/abs1a/satz3: Widerruf nur bei Änderung in der Betriebsführung, die Änderung ist selbst die ganze Voraussetzung
@nicht-modelliert p23/abs7: Nach dem Tod zählt die letzte Grundlage davor, ohne eigene Rechnung
@nicht-modelliert p23/abs4a/satz1: Einleitung der Z 1 und 2
@nicht-modelliert p23/abs4a/z1/satz1: Einleitung der lit a und b
@nicht-modelliert p23/abs4a/z2/satz1: Einleitung der lit a und b
@nicht-modelliert p23/abs6/satz1: Einleitung der Z 1 bis 4
@nicht-modelliert p23/abs9/satz2: Einleitung der lit a bis c
@nicht-modelliert p23/abs10/satz1: Einleitung der lit a bis e
@nicht-modelliert p23/abs10/lita/satz1: Einleitung der sublit aa bis bb
@nicht-modelliert p23/abs10/lita/s1: Einleitung der sublit ba und bb, die Option rechnet `mindestgrundlage`
@nicht-modelliert p23/abs11: Begriffsbestimmung des Beitragsmonats ohne eigene Rechtsfolge
@nicht-modelliert p23/abs12/satz2: Anmerkungen mit den Beträgen je Jahr, die Werte 2026 und 2027 stehen in `mindestgrundlage`
@nicht-modelliert p23a/t1/satz3: Die Aufwertung ist kundgemacht, die Werte stehen in `GSVG.BeitraegeBesondere.festbetrag`
@nicht-modelliert p23a/t1/satz4: Anmerkung mit den Beträgen je Jahr
@nicht-modelliert p23b/abs2/satz1: Einleitung der Z 1 bis 3
@nicht-modelliert p23b/abs2/z3/satz1: Die Höchstausmaße rechnet `zurechnungHoechst`, dieser Teilsatz gehört zur Z 3

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 Abs 1a, 1b, 4 bis 4e, 6 bis 12, 23a, 23b BSVG (Option, Einkünfte, Angehörige, Höchst- und Mindestgrundlage, Zurechnung) | `option_frist`, `angehoerige_teile`, `zurechnung_grenzen`, `mindest_2026_2027`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Grundlage

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-! ## § 23 Abs 1a und 1b: Anträge -/

/-- § 23 Abs 1a Satz 1: Die Beitragsgrundlagenoption können Betriebsführer (§ 2 Abs 1 Z 1) beantragen, wenn ein Einheitswert
    festgestellt wird; bei gemeinsamer Betriebsführung braucht der Antrag die Zustimmung aller (Satz 5).
    @key p23/abs1a/satz1
    @key p23/abs1a/satz5 -/
def optionZulaessig (betriebsfuehrer einheitswertFestgestellt gemeinsam alleZugestimmt : Bool) : Bool :=
  betriebsfuehrer && einheitswertFestgestellt && (!gemeinsam || alleZugestimmt)

/-- § 23 Abs 1a Satz 2: Antrag bis 30. April des Jahres nach dem Beitragsjahr, ab dem er wirken soll.
    @key p23/abs1a/satz2 -/
def optionAntragRechtzeitig (wirksamAbJahr : Nat) (antragstag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) ⟨wirksamAbJahr + 1, 4, 30⟩ antragstag

/-- § 23 Abs 1a Satz 4: Widerruf bis längstens 30. April des der Änderung folgenden Jahres.
    @key p23/abs1a/satz4 -/
def optionWiderrufRechtzeitig (aenderungsJahr : Nat) (tag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) ⟨aenderungsJahr + 1, 4, 30⟩ tag

/-- § 23 Abs 1b Satz 1 und 4: Der Antrag auf die Einkünfte aus Nebentätigkeiten steht Betriebsführern offen, mit Zustimmung
    aller bei gemeinsamer Führung, für mindestens ein Beitragsjahr.
    @key p23/abs1b/satz1
    @key p23/abs1b/satz4 -/
def nebenAntragZulaessig (betriebsfuehrer gemeinsam alleZugestimmt : Bool) (beitragsjahre : Nat) : Bool :=
  betriebsfuehrer && (!gemeinsam || alleZugestimmt) && decide (1 ≤ beitragsjahre)

/-- § 23 Abs 1b Satz 2 und 3: Antrag und Widerruf je bis 30. April des Jahres nach dem Beitragsjahr, ab dem sie wirken
    sollen.
    @key p23/abs1b/satz2
    @key p23/abs1b/satz3 -/
def nebenAntragRechtzeitig (wirksamAbJahr : Nat) (tag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) ⟨wirksamAbJahr + 1, 4, 30⟩ tag

/-! ## § 23 Abs 4 bis 4e: Einkünfte -/

/-- § 23 Abs 4 Satz 1: Wann zählen die Einkünfte? Versicherungswert nicht ermittelbar, Gesellschafter (§ 2 Abs 1 Z 1a),
    Option oder Antrag nach Abs 1b.
    @key p23/abs4/satz1 -/
def einkuenfteMassgeblich (vwNichtErmittelbar gesellschafter option1a antrag1b : Bool) : Bool :=
  vwNichtErmittelbar || gesellschafter || option1a || antrag1b

/-- Ein Monat der Erwerbstätigkeit mit seinen Einkünften (Cent) und der Angabe, ob Vollpauschalierung zugrunde liegt. -/
structure Monat where
  einkuenfte : Int
  vollpauschaliert : Bool

/-- § 23 Abs 4 Satz 2: Zeiträume mit Vollpauschalierung bleiben außer Betracht: Summe und Zahl der übrigen Monate.
    @key p23/abs4/satz2 -/
def ohneVollpauschalierung (monate : List Monat) : Int × Nat :=
  let rest := monate.filter (fun m => !m.vollpauschaliert)
  ((rest.map (·.einkuenfte)).sum, rest.length)

/-- § 23 Abs 4 Satz 3, Z 1 und 2: Die Grundlage aus den Einkünften zuzüglich der vorgeschriebenen Beiträge, abzüglich der
    Veräußerungsgewinne, zwischen `mind` und `hoechst` (`BSVG.Beitragsgrundlage.bglOption`).
    @key p23/abs4/satz3
    @key p23/abs4/z1
    @key p23/abs4/z2 -/
def ausEinkuenften (mind hoechst : Nat) (j : GSVG.Beitragsgrundlage.Jahr) : Nat :=
  BSVG.Beitragsgrundlage.bglOption mind hoechst j

/-- § 23 Abs 4a Z 1: Vorläufige Grundlage ohne festgestellten Einheitswert oder als Gesellschafter: bis zum ersten Bescheid
    die Mindestbeitragsgrundlage, mit einem rechtskräftigen Bescheid für ein früheres Jahr die daraus gerechnete Grundlage.
    @key p23/abs4a/z1/lita
    @key p23/abs4a/z1/litb -/
def vorlaeufigOhneEinheitswert (mindest : Nat) (ausFrueheremBescheid : Option Nat) : Nat := ausFrueheremBescheid.getD mindest

/-- § 23 Abs 4a Z 1 Schlussteil: Wird nie ein Bescheid erlassen, ist die vorläufige Grundlage die endgültige.
    @key p23/abs4a/z1/s1 -/
def endgueltigOhneBescheid (bescheidErlassen : Bool) (vorlaeufig : Nat) : Option Nat :=
  if bescheidErlassen then none else some vorlaeufig

/-- § 23 Abs 4a Z 2 und Schlussteil: Vorläufige Grundlage bei Option. Liegt die Mitteilung vor, dass kein Bescheid erging,
    gilt bis zum nächsten Bescheid die Mindestgrundlage der Option; sonst `BSVG.Beitragsgrundlage.bglOptionVorlaeufig`.
    @key p23/abs4a/z2/lita
    @key p23/abs4a/z2/litb
    @key p23/abs4a/s1/satz1
    @key p23/abs4a/s1/satz2 -/
def vorlaeufigBeiOption (hs : BSVG.Beitragsgrundlage.Hundertsaetze) (ew mindOption hoechst : Nat)
    (ausFrueheremBescheid : Option Nat) (mitteilungKeinBescheid : Bool) : Nat :=
  if mitteilungKeinBescheid then mindOption
  else BSVG.Beitragsgrundlage.bglOptionVorlaeufig hs ew mindOption hoechst ausFrueheremBescheid

/-- § 23 Abs 4b Satz 1 und 2: 30 % der Einnahmen samt Umsatzsteuer, verteilt auf die Monate der Ausübung (12, bei
    unterjährigem Beginn oder Ende weniger), in Cent abgerundet.
    @key p23/abs4b/satz1
    @key p23/abs4b/satz2 -/
def pauschalMonat (einnahmenJahr monate : Nat) : Nat := einnahmenJahr * 30 / 100 / monate

/-- § 23 Abs 4c: Mit Antrag gilt der auf die Tätigkeit entfallende Teil der Grundlage nach Abs 4, mindestens der Betrag nach
    Abs 10a.
    @key p23/abs4c -/
def nebenEndgueltig (teilNachAbs4 mindest10a : Nat) : Nat := max teilNachAbs4 mindest10a

/-- § 23 Abs 4d lit a und b: Vorläufig gilt der Betrag nach Abs 10a, mit Bescheid für ein früheres Jahr der Teil nach
    Abs 4, mindestens der Betrag nach Abs 10a.
    @key p23/abs4d/satz1
    @key p23/abs4d/lita
    @key p23/abs4d/litb -/
def nebenVorlaeufig (teilFruehererBescheid : Option Nat) (mindest10a : Nat) : Nat :=
  match teilFruehererBescheid with
  | none => mindest10a
  | some t => nebenEndgueltig t mindest10a

/-- § 23 Abs 4d Schlussteil und Abs 4e: Die Mitteilung, dass kein Bescheid erging, steht einem Bescheid gleich: Die
    vorläufige Grundlage wird endgültig; bis zum nächsten Bescheid gilt der Betrag nach Abs 10a.
    @key p23/abs4d/s1/satz1
    @key p23/abs4d/s1/satz2
    @key p23/abs4e -/
def nebenOhneBescheid (mitteilung : Bool) (vorlaeufig mindest10a : Nat) : Option (Nat × Nat) :=
  if mitteilung then some (vorlaeufig, mindest10a) else none

/-- § 23 Abs 10a: Der Betrag, der mindestens hinzuzurechnen ist (2026: 1 091,21 Euro, 2027: 1 141,41 Euro).
    @key p23/abs10a/satz1
    @key p23/abs10a/satz2 -/
def mindest10a : Nat → Option Nat
  | 2026 => some 109121
  | 2027 => some 114141
  | _ => none

/-! ## § 23 Abs 6 bis 9: Angehörige, Todesfall und Höchstgrundlage -/

private def rund (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-- § 23 Abs 6 Z 1: Mitarbeitende Kinder (§ 2 Abs 1 Z 2): ein Drittel, in der Pensionsversicherung vor dem 27. Geburtstag
    die Hälfte der Grundlage des Betriebs.
    @key p23/abs6/z1 -/
def kindGrundlage (betriebsGrundlage : Nat) (pensionsversicherung unter27 : Bool) : Nat :=
  if pensionsversicherung && unter27 then rund betriebsGrundlage 2 else rund betriebsGrundlage 3

/-- § 23 Abs 6 Z 2: Zwei Ehegatten, die beide als Kind oder Schwiegerkind versichert sind: je ein Sechstel der Grundlage des
    Betriebs, zuzüglich der Einkünfte. Zurück beide Lesarten: (Einkünfte voll, Einkünfte ebenfalls zu einem Sechstel).
    @key p23/abs6/z2 -/
def ehegattenKinderGrundlage (betriebsGrundlage einkuenfte : Nat) : Nat × Nat :=
  (rund betriebsGrundlage 6 + einkuenfte, rund (betriebsGrundlage + einkuenfte) 6)

/-- § 23 Abs 6 Z 3: Ehegatten, die den Betrieb gemeinsam führen (§ 2a Abs 1): je die Hälfte von Grundlage und Einkünften.
    @key p23/abs6/z3 -/
def ehegattenGrundlage (betriebsGrundlage einkuenfte : Nat) : Nat := rund (betriebsGrundlage + einkuenfte) 2

/-- § 23 Abs 6 Z 4: Versicherte nach § 2 Abs 1 Z 4: die Hälfte der Grundlage des Betriebsführers.
    @key p23/abs6/z4 -/
def z4Grundlage (betriebsGrundlage : Nat) : Nat := rund betriebsGrundlage 2

/-- § 23 Abs 6 Schlussteil: Eine Zurechnung nach § 23b erhöht die Grundlage der Person und verringert die der
    Betriebsführer um denselben Betrag.
    @key p23/abs6/s1 -/
def mitZurechnung (betriebsfuehrer person betrag : Nat) : Nat × Nat := (betriebsfuehrer - betrag, person + betrag)

/-- § 23 Abs 8: Für die Versicherten nach § 2 Abs 6 das Dreißigfache des Betrags nach § 44 Abs 6 lit a ASVG (Eingabe).
    @key p23/abs8 -/
def abs8Grundlage (tagesbetrag : Nat) : Nat := 30 * tagesbetrag

/-- Versichertengruppen des § 23 Abs 9 und 10. -/
inductive Gruppe where
  /-- § 2 Abs 1 Z 1, 1a oder 3. -/
  | betrieb
  /-- § 2 Abs 1 Z 2. -/
  | kind (unter27 : Bool)
  /-- §§ 2a Abs 1, 2b Abs 1: Ehegatten, die gemeinsam den Betrieb führen. -/
  | ehegattenBetrieb
  /-- §§ 2a Abs 2, 2b Abs 2: Ehegatten, die gemeinsam mitarbeiten. -/
  | ehegattenMitarbeit
  /-- § 2 Abs 1 Z 4. -/
  | z4
  deriving DecidableEq, Repr

/-- Versicherungszweig. -/
inductive Zweig where
  | kv
  | pv
  | uv
  deriving DecidableEq, Repr

/-- § 23 Abs 9: Höchstbeitragsgrundlage in Cent aus dem Betrag `h` der §§ 48 und 53a GSVG: für Betriebsführer voll, für
    mitarbeitende Kinder ein Drittel, in der Pensionsversicherung unter 27 die Hälfte, nach § 2 Abs 1 Z 4 die Hälfte. Für
    Ehegatten nach §§ 2a und 2b nennt Abs 9 keinen eigenen Betrag (`none`).
    @key p23/abs9/satz1
    @key p23/abs9/lita
    @key p23/abs9/litb
    @key p23/abs9/litc -/
def hoechstgrundlage (g : Gruppe) (z : Zweig) (h : Nat) : Option Nat :=
  match g with
  | .betrieb => some h
  | .kind unter27 => some (if z = .pv && unter27 then rund h 2 else rund h 3)
  | .z4 => some (rund h 2)
  | .ehegattenBetrieb => none
  | .ehegattenMitarbeit => none

/-- § 23 Abs 9 Schlussteil und Abs 10 Schlussteil Satz 2: Treffen ein Beschäftigungsverhältnis (§ 2 Abs 1 Z 2 oder 3) und eine
    Erwerbstätigkeit (Z 1 oder 1a) zusammen, werden Höchst- und Mindestgrundlage gesondert angesetzt.
    @key p23/abs9/s1
    @key p23/abs10/s1/satz2 -/
def gesondert (beschaeftigungZ2oder3 erwerbZ1oder1a : Bool) : Bool := beschaeftigungZ2oder3 && erwerbZ1oder1a

private def mindestKvPv (jahr : Nat) : Option Nat :=
  if jahr = 2026 then some BSVG.Beitragsgrundlage.mindestKvPv2026
  else if jahr = 2027 then some BSVG.Beitragsgrundlage.mindestKvPv2027
  else none

private def litA (jahr : Nat) (z : Zweig) (option : Bool) : Option Nat :=
  match z with
  | .kv => mindestKvPv jahr
  | .pv => if option then (mindest10a jahr) else mindestKvPv jahr
  | .uv =>
    if option then (if jahr = 2026 then some 205052 else if jahr = 2027 then some 214484 else none)
    else mindest10a jahr

/-- § 23 Abs 10 lit a bis e: Mindestbeitragsgrundlage je Gruppe, Zweig und Jahr (2026 und 2027) in Cent. Mit Option gelten
    für die Betriebsführer die eigenen Beträge der sublit ba und bb (PV 1 091,21 und UV 2 050,52 Euro 2026; 1 141,41 und
    2 144,84 Euro 2027); die festen Beträge der sublit ab, ba und bb sind jährlich aufgewertet. Ehegatten und Personen nach
    Z 4 zahlen die Hälfte; für Ehegatten nennen die lit c und d nur Pensions- und Krankenversicherung (`none` in der
    Unfallversicherung).
    @key p23/abs10/lita/litaa
    @key p23/abs10/lita/litab
    @key p23/abs10/lita/litba
    @key p23/abs10/lita/litbb
    @key p23/abs10/lita/s2/satz1
    @key p23/abs10/lita/s2/satz2
    @key p23/abs10/litb
    @key p23/abs10/litc
    @key p23/abs10/litd
    @key p23/abs10/lite -/
def mindestgrundlage (jahr : Nat) (g : Gruppe) (z : Zweig) (option : Bool) : Option Nat :=
  match g with
  | .betrieb => litA jahr z option
  | .kind _ => mindestKvPv jahr
  | .ehegattenBetrieb => if z = .uv then none else (litA jahr z option).map (rund · 2)
  | .ehegattenMitarbeit => if z = .uv then none else (mindestKvPv jahr).map (rund · 2)
  | .z4 => (litA jahr z option).map (rund · 2)

/-- § 23 Abs 10 Schlussteil Satz 1: Bei Option und weiteren Grundlagen ist die höhere der Mindestgrundlagen maßgeblich.
    @key p23/abs10/s1/satz1 -/
def hoehereMindestgrundlage (mindestOption andere : Nat) : Nat := max mindestOption andere

/-- § 23 Abs 12 Satz 1: Zum Stichtag noch nicht nachbemessene vorläufige Grundlagen gelten als endgültig.
    @key p23/abs12/satz1 -/
def amStichtagEndgueltig (nachbemessen : Bool) (vorlaeufig : Nat) : Option Nat :=
  if nachbemessen then none else some vorlaeufig

/-! ## § 23a: Teilversicherte -/

/-- Die Teilversicherten nach § 4a Abs 1. -/
inductive Teilfall where
  /-- Z 1 lit a, Z 2 und Z 4. -/
  | festbetrag
  /-- Z 3: Übergangsgeld. -/
  | uebergangsgeld (cent : Nat)
  /-- Z 1 lit b: Monatsgeld, Zulagen und Prämien des Ausbildungsdienstes. -/
  | ausbildungsdienst (cent : Nat)
  /-- Z 5: Familienzeitbonus. -/
  | familienzeit (cent : Nat)

/-- § 23a Satz 1 und 2: Die Beitragsgrundlage in Cent mal 100 (`GSVG.BeitraegeBesondere.teilBglMal100`, derselbe Betrag
    wie im GSVG: 2026 2 468,01 und 2027 2 581,54 Euro).
    @key p23a/t1/satz1
    @key p23a/t1/satz2 -/
def teilGrundlageMal100 (jahr : Nat) : Teilfall → Option Nat
  | .festbetrag => GSVG.BeitraegeBesondere.teilBglMal100 jahr .festbetrag
  | .uebergangsgeld c => GSVG.BeitraegeBesondere.teilBglMal100 jahr (.uebergangsgeld c)
  | .ausbildungsdienst c => GSVG.BeitraegeBesondere.teilBglMal100 jahr (.ausbildungsdienst c)
  | .familienzeit c => GSVG.BeitraegeBesondere.teilBglMal100 jahr (.familienzeit c)

/-! ## § 23b: Zurechnung -/

/-- § 23b Abs 1: Die Zurechnung beantragt die betriebsführende Person, für mindestens ein Beitragsjahr; bei gemeinsamer
    Führung mit Zustimmung aller. Antrag und Widerruf sind bis 30. April des Jahres nach dem Beitragsjahr zu stellen, ab dem
    sie wirken sollen (`nebenAntragRechtzeitig`).
    @key p23b/abs1/satz1
    @key p23b/abs1/satz2
    @key p23b/abs1/satz3
    @key p23b/abs1/satz4 -/
def zurechnungAntragZulaessig (betriebsfuehrer gemeinsam alleZugestimmt : Bool) (beitragsjahre : Nat) : Bool :=
  nebenAntragZulaessig betriebsfuehrer gemeinsam alleZugestimmt beitragsjahre

/-- Wem zugerechnet wird. -/
inductive Empfaenger where
  | kind
  | ehegatte
  | z4
  deriving DecidableEq, Repr

/-- § 23b Abs 2: Höchstbetrag der Zurechnung in Cent: beim Kind zwei Drittel, beim Ehegatten (§ 2 Abs 1 Z 3) 100 %, bei
    Z 4 die Hälfte des Teils aus der Nebentätigkeit, und nur bis zur Höchstbeitragsgrundlage der Person; je Tätigkeit nur an
    eine Person.
    @key p23b/abs2/z1
    @key p23b/abs2/z2
    @key p23b/abs2/z3/satz2 -/
def zurechnungHoechst (e : Empfaenger) (nebenTeil personGrundlage personHoechst : Nat) : Nat :=
  let ausmass := match e with
    | .kind => 2 * nebenTeil / 3
    | .ehegatte => nebenTeil
    | .z4 => nebenTeil / 2
  min ausmass (personHoechst - personGrundlage)

/-- § 23b Abs 2 Z 3 Satz 2: Je Tätigkeit nur an eine Person.
    @key p23b/abs2/z3/satz2 -/
def empfaengerZahlZulaessig (personenJeTaetigkeit : Nat) : Bool := decide (personenJeTaetigkeit ≤ 1)

/-! ## Sätze -/

/-- Befund: Die Option ist bis 30. April des Folgejahres rechtzeitig; der 1. Mai 2027 (Samstag) ist offen, der 4. Mai nicht
    mehr. -/
theorem option_frist :
    optionAntragRechtzeitig 2026 ⟨2027, 4, 30⟩ = .ja ∧ optionAntragRechtzeitig 2026 ⟨2027, 5, 4⟩ = .nein ∧
    optionWiderrufRechtzeitig 2026 ⟨2027, 4, 30⟩ = .ja ∧ optionWiderrufRechtzeitig 2026 ⟨2027, 5, 4⟩ = .nein ∧
    nebenAntragRechtzeitig 2025 ⟨2026, 4, 30⟩ = .ja ∧ nebenAntragRechtzeitig 2025 ⟨2026, 5, 5⟩ = .nein := by
  decide +kernel

/-- Befund: Kinder ein Drittel, unter 27 in der Pensionsversicherung die Hälfte; Z 4 die Hälfte. -/
theorem angehoerige_teile :
    kindGrundlage 300000 true true = 150000 ∧ kindGrundlage 300000 true false = 100000 ∧
    kindGrundlage 300000 false true = 100000 ∧ z4Grundlage 300000 = 150000 ∧ ehegattenGrundlage 300000 100000 = 200000 ∧
    ehegattenKinderGrundlage 600000 60000 = (160000, 110000) ∧ ehegattenKinderGrundlage 600000 0 = (100000, 100000) := by
  decide

/-- Befund: Zurechnung bis zwei Drittel, ganz oder die Hälfte, und nie über die Höchstbeitragsgrundlage der Person. -/
theorem zurechnung_grenzen :
    zurechnungHoechst .kind 90000 0 1000000 = 60000 ∧ zurechnungHoechst .ehegatte 90000 0 1000000 = 90000 ∧
    zurechnungHoechst .z4 90000 0 1000000 = 45000 ∧ zurechnungHoechst .ehegatte 90000 950000 1000000 = 50000 ∧
    empfaengerZahlZulaessig 1 = true ∧ empfaengerZahlZulaessig 2 = false := by
  decide

/-- Befund: Mindestgrundlagen 2026 und 2027: Kranken- und Pensionsversicherung der Betriebsführer 551,10 Euro, Unfall 1 091,21
    Euro; bei Option in der Unfallversicherung 2 050,52 Euro (2027: 1 141,41 und 2 144,84 Euro). -/
theorem mindest_2026_2027 :
    mindestgrundlage 2026 .betrieb .kv false = some 55110 ∧ mindestgrundlage 2026 .betrieb .pv false = some 55110 ∧
    mindestgrundlage 2026 .betrieb .pv true = some 109121 ∧ mindestgrundlage 2026 .betrieb .uv false = some 109121 ∧
    mindestgrundlage 2026 .betrieb .uv true = some 205052 ∧ mindestgrundlage 2027 .betrieb .uv true = some 214484 ∧
    mindestgrundlage 2027 .betrieb .pv true = some 114141 ∧ mindestgrundlage 2025 .betrieb .kv false = none ∧
    mindestgrundlage 2026 (.kind true) .pv false = some 55110 ∧
    mindestgrundlage 2026 .ehegattenBetrieb .pv false = some 27555 ∧
    mindestgrundlage 2026 .ehegattenBetrieb .uv false = none ∧
    mindestgrundlage 2026 .ehegattenMitarbeit .kv false = some 27555 ∧
    mindestgrundlage 2026 .ehegattenMitarbeit .uv false = none ∧
    mindestgrundlage 2026 .z4 .pv true = some 54561 := by
  decide +kernel

/-- Beispiele zu Höchstgrundlage und Teilversicherten (Nicht-Leerheit). -/
example :
    hoechstgrundlage .betrieb .kv 808500 = some 808500 ∧ hoechstgrundlage (.kind true) .pv 808500 = some 404250 ∧
    hoechstgrundlage (.kind false) .pv 808500 = some 269500 ∧ hoechstgrundlage (.kind true) .kv 808500 = some 269500 ∧
    hoechstgrundlage .z4 .kv 808500 = some 404250 ∧ hoechstgrundlage .ehegattenBetrieb .kv 808500 = none ∧
    hoechstgrundlage .ehegattenMitarbeit .kv 808500 = none ∧
    gesondert true true = true ∧ gesondert true false = false ∧ gesondert false true = false ∧
    teilGrundlageMal100 2026 .festbetrag = some 24680100 ∧ teilGrundlageMal100 2027 .festbetrag = some 25815400 ∧
    teilGrundlageMal100 2026 (.uebergangsgeld 1000) = some 100000 ∧
    teilGrundlageMal100 2026 (.ausbildungsdienst 1000) = some 133000 ∧
    teilGrundlageMal100 2026 (.familienzeit 700) = some 70000 := by
  decide

/-- Beispiele zu den Anträgen (beide Ausgänge je Voraussetzung). -/
example :
    optionZulaessig true true false false = true ∧ optionZulaessig false true false true = false ∧
    optionZulaessig true false false true = false ∧ optionZulaessig true true true false = false ∧
    optionZulaessig true true true true = true ∧ nebenAntragZulaessig true false false 1 = true ∧
    nebenAntragZulaessig true false false 0 = false ∧ nebenAntragZulaessig false false true 1 = false ∧
    nebenAntragZulaessig true true false 1 = false ∧ zurechnungAntragZulaessig true true true 2 = true ∧
    zurechnungAntragZulaessig true true false 2 = false := by
  decide

/-- Beispiele zu den Einkünften und den Übergangsfällen. -/
example :
    einkuenfteMassgeblich false false false false = false ∧ einkuenfteMassgeblich true false false false = true ∧
    einkuenfteMassgeblich false true false false = true ∧ einkuenfteMassgeblich false false true false = true ∧
    einkuenfteMassgeblich false false false true = true ∧
    ohneVollpauschalierung [⟨1000, false⟩, ⟨9999, true⟩, ⟨-200, false⟩] = (800, 2) ∧
    ausEinkuenften 0 1000000 ⟨1200000, 12, 0, 0⟩ = 100000 ∧
    vorlaeufigOhneEinheitswert 55110 none = 55110 ∧ vorlaeufigOhneEinheitswert 55110 (some 90000) = 90000 ∧
    endgueltigOhneBescheid false 55110 = some 55110 ∧ endgueltigOhneBescheid true 55110 = none ∧
    vorlaeufigBeiOption BSVG.Beitragsgrundlage.hundertsaetze2026 10000 109121 808500 (some 700000) true = 109121 ∧
    vorlaeufigBeiOption BSVG.Beitragsgrundlage.hundertsaetze2026 10000 109121 808500 (some 700000) false = 700000 ∧
    vorlaeufigBeiOption BSVG.Beitragsgrundlage.hundertsaetze2026 10000 109121 808500 none false = 273913 ∧
    pauschalMonat 1200000 12 = 30000 ∧ pauschalMonat 1200000 6 = 60000 ∧ nebenEndgueltig 50000 109121 = 109121 ∧
    nebenEndgueltig 200000 109121 = 200000 ∧ nebenVorlaeufig none 109121 = 109121 ∧
    nebenVorlaeufig (some 200000) 109121 = 200000 ∧ nebenOhneBescheid true 50000 109121 = some (50000, 109121) ∧
    nebenOhneBescheid false 50000 109121 = none ∧ mindest10a 2026 = some 109121 ∧ mindest10a 2027 = some 114141 ∧
    mindest10a 2025 = none := by
  decide

/-- Beispiele: Zurechnung, Tod, Teilversicherte nach § 2 Abs 6, Stichtag, höhere Mindestgrundlage. -/
example :
    mitZurechnung 300000 100000 50000 = (250000, 150000) ∧ abs8Grundlage 100 = 3000 ∧
    hoehereMindestgrundlage 55110 109121 = 109121 ∧ hoehereMindestgrundlage 205052 55110 = 205052 ∧
    amStichtagEndgueltig false 70000 = some 70000 ∧ amStichtagEndgueltig true 70000 = none := by
  decide

/-- Grenztage der Antragsfristen zum 30. April: der 1. Mai ist zu spät; fällt der 30. April 2028 auf einen Sonntag, ist der
    2. Mai offen. -/
example :
    optionAntragRechtzeitig 2025 ⟨2026, 5, 1⟩ = .nein ∧ optionAntragRechtzeitig 2027 ⟨2028, 5, 2⟩ = .offen ∧
    optionWiderrufRechtzeitig 2025 ⟨2026, 5, 1⟩ = .nein ∧ optionWiderrufRechtzeitig 2027 ⟨2028, 5, 2⟩ = .offen ∧
    nebenAntragRechtzeitig 2025 ⟨2026, 5, 1⟩ = .nein ∧ nebenAntragRechtzeitig 2027 ⟨2028, 5, 2⟩ = .offen ∧
    mindestKvPv 2027 = some 55110 ∧ mindestKvPv 2028 = none ∧
    teilGrundlageMal100 2026 (.familienzeit 1000) = some 100000 := by
  decide +kernel

end AustrianLawLean.BSVG.Grundlage
