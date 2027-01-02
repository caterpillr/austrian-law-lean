import AustrianLawLean.BDG.LehrerDienst
import AustrianLawLean.Grundlagen.Datum

/-!
# Vertragslehrpersonen des Bundes: Anwendung, Ausschreibung, Zuordnung zur Entlohnungsgruppe pd, Befristung (§§ 37 bis 38a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 37 (`NOR40274523`), § 37a (`NOR40230346`), § 38 (`NOR40274585`), § 38a (`NOR40246079`). Personenkreis: Vertragslehrpersonen des
Bundes (§ 37 Abs 4); nicht Beamte, nicht Landesvertragslehrpersonen (dort das Landesvertragslehrpersonengesetz 1966) und nicht
Gemeindebedienstete. Die Teilpensions- und Herabsetzungsregeln des § 37 rechnen mit `BDG.LehrerDienst`.

Zitate:
* **§ 37 Abs 1 VBG:** „für Vertragslehrpersonen des Bundes, deren Dienstverhältnis mit Beginn des Schuljahres 2019/2020 oder danach beginnt.“
* **§ 38 Abs 1 VBG:** „ist die Entlohnungsgruppe pd vorgesehen.“
* **§ 38 Abs 4 VBG (Auszug):** „steht einer Einreihung in die Entlohnungsgruppe pd nicht entgegen, wenn die Vertragslehrperson sich verpflichtet, diese ergänzende Lehramtsausbildung bzw. diese pädagogisch-didaktische Ausbildung innerhalb von acht Jahren berufsbegleitend zu absolvieren.“
* **§ 38a Abs 3 VBG:** „§ 4 Abs. 4 ist nicht anzuwenden.“ „Übersteigt die Dauer eines oder mehrerer mit einer Vertragslehrperson eingegangenen befristeten Dienstverhältnisse fünf Jahre, gilt das zuletzt eingegangene Dienstverhältnis ab diesem Zeitpunkt als unbefristetes Dienstverhältnis.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (`ris.py judikatur`, Gericht Justiz, erste zehn Treffer je Paragraf): `"VBG §37"` (1), `"VBG §37a"` (0),
`"VBG §38"` (12, zehn gelesen), `"VBG §38a"` (0). VwGH und VfGH nicht abgefragt.
* **OGH RS0103200, RS0081609, RS0081784, RS0081579, RS0081733, RS0103199, RS0081602, RS0081574, RS0081726:** ergangen zur früheren
  Fassung (damals Vertretung und befristete Vertragslehrer in „§ 38 Abs 3“); der heutige § 38 regelt die Zuordnung. Nicht angewendet.
* **OGH RS0081874 (4 Ob 58/81 u. a.):** »§ 36 VBG setzt voraus, daß in Ausnahmefällen Regelungen getroffen werden sollen, die von den Bestimmungen des VBG abweichen.« Lehre für den Sondervertrag des § 38 Abs 11a (Fehlen des Befähigungsnachweises, damals geregelt in „§ 38 Abs 3“); nicht gerechnet.
* **OGH RS0081592 (4 Ob 36/76):** zur Abfertigung eines Landesvertragslehrers nach § 35; betrifft § 37 in der heutigen Fassung nicht.

## Spannungen

### § 38 Abs 3a: Hochschulbildung Z 1.12a
**Art:** Wortlaut.
**Wortlaut:** Z 1 lässt „Z 1.12 oder Z 1.12a der Anlage 1 bzw. § 235 BDG 1979“ zu, Z 3 lit b nennt für 90 ECTS „Z 1.12a BDG 1979“ ohne „Anlage 1“.
**Rechtsprechung:** keine gefunden (Abfrage „VBG §38“). **Modell:** liest beides als Anlage 1 Z 1.12a.

## Befunde

* Eine befristete Vertragslehrperson gilt erst nach mehr als fünf Jahren als unbefristet; bei genau fünf Jahren noch nicht (`vbg_lp_befristung_ueber_fuenf_jahre`).

## Annahmen

* Das Schuljahr wird als Kalenderjahr seines Beginns übergeben (2019 steht für das Schuljahr 2019/2020).
* Wer die Festlegung nach § 37 Abs 2 oder nach dem LVG getroffen hat, ist nach ihr zu behandeln; Personen mit Lehrerdienstverhältnis vor 2014/2015 unterliegen dem alten Recht (§ 37 Abs 3), auch wenn eine Festlegung eingegeben wäre.
* Zeiten befristeter Dienstverhältnisse werden als volle Monate mit Resttagen gezählt.

## Nicht modelliert

* Begriffsregeln (§ 37 Abs 5), die Ermächtigungen (§ 38 Abs 14), die Wissensgebiete der Anlage 2 (§ 38 Abs 15) und die Sonderernennungserfordernisse der §§ 204 bis 206 BDG (§ 38 Abs 10) sind unten je Stelle begründet.
* Verordnungen nach § 38 Abs 14: gefunden und nur dem Titel bzw. Inhalt nach durchgesehen wurden die Praxiserfordernis-Verordnungen BGBl II 86/2017 (`20009841`, für land- und forstwirtschaftliche Fachrichtungen, mit Verkürzung auf die Hälfte) und BGBl II 296/2017 (`20010027`, zum LLVG); sie sind nicht gerechnet.

## Mutation

`tools/mutiere.py` (2. Jänner 2027). Nach dem Nachbessern der Beispiele überleben nur gleichwertige Mutanten: das Schuljahr des Musterfalls `lehrpersonMuster` (2025 und 2027 ergeben dasselbe Regime).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37 bis 38a VBG (Anwendungsbereich, Ausschreibung, Zuordnung zu pd, Befristung) | `vbg_lp_befristung_ueber_fuenf_jahre`, `vbg_lp_altrecht_vor_2014`, `vbg_lp_sondervertrag_hoechstens_dreissig_prozent`

namespace AustrianLawLean.VBG.PaedagogischerDienst

open AustrianLawLean AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-! ## Anwendungsbereich (§ 37)

@nicht-modelliert p37/abs5/satz1: Begriffsregel, Abschnitt I gilt ergänzend; die Abweichungen stehen bei den einzelnen Funktionen
@nicht-modelliert p37/abs5/satz2: Begriffsregel über Bestimmungen für andere Entlohnungsschemata, ohne eigene Rechtsfolge je Fall
@nicht-modelliert p37/abs2a/s1/satz2: Folge der Überstellung (Zielstufe, Wahrungszulagen nach § 169c GehG); das Gehaltsgesetz ist noch nicht formalisiert
@nicht-modelliert p37/abs11: Verweis auf §§ 48a bis 48d (Paket 6), dort zu rechnen
-/

/-- Welches Recht auf das Lehrerdienstverhältnis anzuwenden ist. -/
inductive Regime where
  /-- Sonderbestimmungen für Vertragsbedienstete im Pädagogischen Dienst (dieser Abschnitt). -/
  | paedagogischerDienst
  /-- Bestimmungen über Vertragsbedienstete im Lehramt (Abschnitt VIII 3. Unterabschnitt). -/
  | lehramtAlt
  /-- Der Dienstvertrag kommt ohne die Festlegung nicht zustande. -/
  | keinVertragOhneFestlegung
  /-- Das Dienstverhältnis beginnt vor dem Anwendungsbereich dieses Abschnitts; der Paragraf sagt dazu nichts Näheres. -/
  | vorDiesemAbschnitt
  deriving DecidableEq, Repr

/-- Angaben zur Vertragslehrperson. -/
structure Lehrperson where
  /-- Schuljahr, mit dem das Dienstverhältnis beginnt (Jahr des Beginns). -/
  beginnSchuljahr : Nat
  /-- Vor dem Schuljahr 2014/2015 schon in einem Lehrerdienstverhältnis zu Bund oder Land (Abs 3). -/
  lehrerVor2014 : Bool
  /-- Schriftliche, unwiderrufliche Festlegung: `some true` Pädagogischer Dienst, `some false` altes Lehramtsrecht, `none` keine. -/
  festlegung : Option Bool
  /-- Für ein Dienstverhältnis als Landesvertragslehrperson getroffene Festlegung (§ 2 Abs 2 LVG). -/
  festlegungLand : Option Bool

def lehrpersonMuster : Lehrperson := { beginnSchuljahr := 2026, lehrerVor2014 := false, festlegung := none, festlegungLand := none }

/-- § 37 Abs 1 bis 3: Welches Recht gilt? Altbestand vor 2014/2015 bleibt im alten Recht (Abs 3); sonst wirkt die Festlegung (auch die
    landesrechtliche) für alle späteren Dienstverhältnisse (Abs 2); ohne Festlegung gilt der Abschnitt ab dem Schuljahr 2019/2020 (Abs 1),
    im Übergangszeitraum 2015/2016 bis 2018/2019 ist die Festlegung Voraussetzung des Vertrags.
    @key p37/abs1 @key p37/abs2/satz1 @key p37/abs2/z1 @key p37/abs2/z2 @key p37/abs2/s1/satz1 @key p37/abs2/s1/satz2
    @key p37/abs2/s1/satz3 @key p37/abs2/s1/satz4 @key p37/abs3 -/
def regime (p : Lehrperson) : Regime :=
  if p.lehrerVor2014 then .lehramtAlt
  else match p.festlegung.or p.festlegungLand with
    | some true => .paedagogischerDienst
    | some false => .lehramtAlt
    | none =>
      if 2019 ≤ p.beginnSchuljahr then .paedagogischerDienst
      else if 2015 ≤ p.beginnSchuljahr then .keinVertragOhneFestlegung
      else .vorDiesemAbschnitt

/-- Befund: Wer schon vor 2014/2015 als Lehrperson beim Bund oder einem Land war, bleibt immer im alten Lehramtsrecht. -/
theorem vbg_lp_altrecht_vor_2014 (p : Lehrperson) (h : p.lehrerVor2014 = true) : regime p = .lehramtAlt := by
  simp [regime, h]

example : regime lehrpersonMuster = .paedagogischerDienst ∧
    regime { lehrpersonMuster with beginnSchuljahr := 2019 } = .paedagogischerDienst ∧
    regime { lehrpersonMuster with beginnSchuljahr := 2018 } = .keinVertragOhneFestlegung ∧
    regime { lehrpersonMuster with beginnSchuljahr := 2015 } = .keinVertragOhneFestlegung ∧
    regime { lehrpersonMuster with beginnSchuljahr := 2014 } = .vorDiesemAbschnitt ∧
    regime { lehrpersonMuster with festlegung := some false } = .lehramtAlt ∧
    regime { lehrpersonMuster with beginnSchuljahr := 2017, festlegung := some true } = .paedagogischerDienst ∧
    regime { lehrpersonMuster with festlegungLand := some false } = .lehramtAlt ∧
    regime { lehrpersonMuster with lehrerVor2014 := true, festlegung := some true } = .lehramtAlt := by decide

/-- Entlohnungsgruppen, aus denen in pd überstellt wird, für das Besoldungsdienstalter (§ 37 Abs 2a). -/
inductive AlteGruppe where
  | l1
  | l2a2
  | andere
  deriving DecidableEq, Repr

/-- § 37 Abs 2a: Besoldungsdienstalter (Monate) nach der Überstellung einer nach § 94a Übergeleiteten, die den Pädagogischen Dienst
    gewählt hat. Aus l 1 unverändert, aus l 2a 2 um zwei Jahre vermindert; hat sie die Überleitungsstufe noch nicht erreicht,
    zusätzlich um eineinhalb Jahre verbessert. Für andere Gruppen und ohne Überleitung sagt der Absatz nichts.
    @key p37/abs2a/satz1 @key p37/abs2a/satz2 @key p37/abs2a/z1 @key p37/abs2a/z2 @key p37/abs2a/s1/satz1 -/
def besoldungsdienstalterNeu (nachParagraph94aUebergeleitet pdGewaehlt ueberleitungsstufeErreicht : Bool) (gruppe : AlteGruppe)
    (bdaMonate : Nat) : Option Nat :=
  if !(nachParagraph94aUebergeleitet && pdGewaehlt) then none
  else
    let verbesserung := if ueberleitungsstufeErreicht then 0 else 18
    match gruppe with
    | .l1 => some (bdaMonate + verbesserung)
    | .l2a2 => some (bdaMonate - 24 + verbesserung)
    | .andere => none

example : besoldungsdienstalterNeu true true true .l1 100 = some 100 ∧ besoldungsdienstalterNeu true true false .l1 100 = some 118 ∧
    besoldungsdienstalterNeu true true true .l2a2 100 = some 76 ∧ besoldungsdienstalterNeu true true false .l2a2 100 = some 94 ∧
    besoldungsdienstalterNeu true true true .andere 100 = none ∧ besoldungsdienstalterNeu false true true .l1 100 = none ∧
    besoldungsdienstalterNeu true false true .l1 100 = none := by decide

/-- Einrichtungen des Bundes, an denen Vertragslehrpersonen im Sinn des § 37 Abs 4 verwendet werden. -/
inductive Schulart where
  /-- Mittlere oder höhere Schule. -/
  | mittlereOderHoehere
  /-- An einer Pädagogischen Hochschule eingegliederte Praxisschule. -/
  | praxisschulePH
  /-- Bundes-Blindenerziehungsinstitut in Wien. -/
  | blindeninstitut
  /-- Bundesinstitut für Gehörlosenbildung. -/
  | gehoerlosenbildung
  /-- Uhrmacherfachschule Karlstein. -/
  | uhrmacherKarlstein
  /-- Eine andere Einrichtung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 37 Abs 4: Ist die Person Vertragslehrperson im Sinn des Abschnitts? Vertragsbedienstete im Lehramt an einer der genannten
    Einrichtungen.
    @key p37/abs4 -/
def istVertragslehrperson (vertragsbedienstete imLehramt : Bool) (schulart : Schulart) : Bool :=
  vertragsbedienstete && imLehramt && decide (schulart ≠ .andere)

example : istVertragslehrperson true true .uhrmacherKarlstein = true ∧ istVertragslehrperson true true .andere = false ∧
    istVertragslehrperson false true .praxisschulePH = false ∧ istVertragslehrperson true false .blindeninstitut = false := by decide

/-- Vorschriften, die § 37 für Vertragslehrpersonen ausschließt oder nur teilweise anordnet. -/
inductive Vorschrift where
  /-- §§ 47a bis 50 BDG (Dienstzeit). -/
  | bdgDienstzeit
  /-- Bundeslehrer-Lehrverpflichtungsgesetz. -/
  | blvg
  deriving DecidableEq, Repr

/-- § 37 Abs 6 und 8: Beide Vorschriften sind auf Vertragslehrpersonen im Pädagogischen Dienst nicht anzuwenden.
    @key p37/abs6 @key p37/abs8 -/
def istAnzuwenden (r : Regime) (_v : Vorschrift) : Option Bool :=
  if r = .paedagogischerDienst then some false else none

example : istAnzuwenden .paedagogischerDienst .blvg = some false ∧ istAnzuwenden .paedagogischerDienst .bdgDienstzeit = some false ∧
    istAnzuwenden .lehramtAlt .blvg = none := by decide

/-- § 37 Abs 7 und 12: Eine Werteinheit entspricht 1,2 Wochenstunden (Werteinheiten in Tausendstel, Ergebnis in Zehntausendstel
    Wochenstunden).
    @key p37/abs7 -/
def wochenstundenAusWerteinheiten (werteinheitenTausendstel : Nat) : Nat := werteinheitenTausendstel * 12

example : wochenstundenAusWerteinheiten 10000 = 120000 ∧ wochenstundenAusWerteinheiten 1000 = 12000 := by decide

/-- § 37 Abs 9: Das Prüfungstaxengesetz ist nur für Prüfungen an mittleren und höheren Schulen ab der neunten Schulstufe und für
    Externistenprüfungsvergütungen anzuwenden.
    @key p37/abs9 -/
def pruefungstaxengesetzAnzuwenden (mittlereOderHoehereAbNeunter externistenverguetung : Bool) : Bool :=
  mittlereOderHoehereAbNeunter || externistenverguetung

example : pruefungstaxengesetzAnzuwenden false false = false ∧ pruefungstaxengesetzAnzuwenden true false = true ∧
    pruefungstaxengesetzAnzuwenden false true = true := by decide

/-- § 37 Abs 10: Die Mentoringregeln der §§ 39a und 39c Abs 5 gelten auch für Bundeslehrer (7. Abschnitt BDG) und Vertragsbedienstete
    im alten Lehramtsrecht, wenn sie der Bestellung zustimmen. Für sonstige Personen sagt der Absatz nichts.
    @key p37/abs10 -/
def mentorRegelFuerAndere (bundeslehrerOderLehramtAlt zustimmung : Bool) : Wertung :=
  if bundeslehrerOderLehramtAlt then .ofBool zustimmung else .offen

example : mentorRegelFuerAndere true true = .ja ∧ mentorRegelFuerAndere true false = .nein ∧ mentorRegelFuerAndere false true = .offen := by
  decide

/-- § 37 Abs 12 Satz 1: Während der Wiedereingliederungsteilzeit darf die Wochendienstzeit 30 vH der Lehrverpflichtung nicht
    unterschreiten (Stunden in Hundertstel).
    @key p37/abs12/satz1 -/
def wiedereingliederungMindestmassGewahrt (vereinbart lehrverpflichtung : Nat) : Bool := decide (30 * lehrverpflichtung ≤ 100 * vereinbart)

example : wiedereingliederungMindestmassGewahrt 720 2400 = true ∧ wiedereingliederungMindestmassGewahrt 719 2400 = false := by decide

/-- § 37 Abs 12 Satz 2: Bei der Heranziehung zur Supplierverpflichtung steht § 20c Abs 3 (kein Mehrdienst in der
    Wiedereingliederungsteilzeit) nicht entgegen; ohne Wiedereingliederung stellt sich die Frage nicht.
    @key p37/abs12/satz2 -/
def supplierungTrotzWiedereingliederung (inWiedereingliederung anteiligeSupplierverpflichtung : Bool) : Option Bool :=
  if inWiedereingliederung && anteiligeSupplierverpflichtung then some true else none

example : supplierungTrotzWiedereingliederung true true = some true ∧ supplierungTrotzWiedereingliederung true false = none ∧
    supplierungTrotzWiedereingliederung false true = none := by decide

/-- § 37 Abs 13: Zulässiges Maß der Herabsetzung zur Teilpension (25, 50 oder 75 vH), wenn das genaue Maß nicht in ganzen
    Unterrichtsstunden möglich ist; dieselben Spannen wie für Beamte (`BDG.LehrerDienst.teilpensionMassZulaessig`).
    @key p37/abs13/satz1 @key p37/abs13/z1 @key p37/abs13/z2 @key p37/abs13/z3 @key p37/abs13/s1/satz1 @key p37/abs13/s1/satz2 -/
def teilpensionMass (ziel ist : Nat) (genauMoeglich ganzeStunden : Bool) : Bool :=
  BDG.LehrerDienst.teilpensionMassZulaessig ziel ist genauMoeglich ganzeStunden

example : teilpensionMass 25 25 true true = true ∧ teilpensionMass 25 35 false true = true ∧ teilpensionMass 25 36 false true = false ∧
    teilpensionMass 50 44 false true = false ∧ teilpensionMass 75 65 false true = true ∧ teilpensionMass 75 76 false true = false := by decide

/-- § 37 Abs 14: Während der Teilpensions-Herabsetzung Mehrdienst nur, wenn unverzüglich zur Schadensabwehr nötig und keine nicht
    herabgesetzte Lehrperson verfügbar ist (`BDG.LehrerDienst.mehrdienstTeilpension`).
    @key p37/abs14 -/
def mehrdienstBeiTeilpension (unverzueglichNotwendig andereLehrpersonVerfuegbar : Bool) : Bool :=
  BDG.LehrerDienst.mehrdienstTeilpension unverzueglichNotwendig andereLehrpersonVerfuegbar

example : mehrdienstBeiTeilpension true false = true ∧ mehrdienstBeiTeilpension true true = false ∧
    mehrdienstBeiTeilpension false false = false := by decide

/-! ## Ausschreibung (§ 37a)

@nicht-modelliert p37a/abs1/satz2: Verweis auf §§ 203 bis 203h und § 207m BDG, dort gerechnet (BDG.LehrerBewerbung), mit der Personalstelle statt der Dienstbehörde
-/

/-- § 37a Abs 1 und 2: Darf eine freie Planstelle ohne Ausschreibungs- und Bewerbungsverfahren besetzt werden? Nur bei
    unvorhergesehenem Freiwerden und so rascher Besetzung, dass das Verfahren nicht mehr durchführbar ist, und nur bis Ende des
    laufenden Unterrichtsjahres.
    @key p37a/abs1/satz1 @key p37a/abs2/satz1 -/
def besetzungOhneVerfahren (unvorhergesehenFrei verfahrenNichtDurchfuehrbar bisHoechstensUnterrichtsjahresende : Bool) : Bool :=
  unvorhergesehenFrei && verfahrenNichtDurchfuehrbar && bisHoechstensUnterrichtsjahresende

example : besetzungOhneVerfahren true true true = true ∧ besetzungOhneVerfahren false true true = false ∧
    besetzungOhneVerfahren true false true = false ∧ besetzungOhneVerfahren true true false = false := by decide

/-- § 37a Abs 2 Satz 2: Über das Ende des Unterrichtsjahres hinaus darf eine so Aufgenommene nur aufgrund eines Verfahrens nach Abs 1
    verwendet werden.
    @key p37a/abs2/satz2 -/
def weiterverwendungNachUnterrichtsjahr (ohneVerfahrenAufgenommen verfahrenDurchgefuehrt : Bool) : Bool :=
  !ohneVerfahrenAufgenommen || verfahrenDurchgefuehrt

example : weiterverwendungNachUnterrichtsjahr true false = false ∧ weiterverwendungNachUnterrichtsjahr true true = true ∧
    weiterverwendungNachUnterrichtsjahr false false = true := by decide

/-! ## Zuordnung zur Entlohnungsgruppe pd (§ 38)

@nicht-modelliert p38/abs5/satz1: Einrichtung der Zertifizierungskommission durch das Ministerium, Organisationsvorschrift
@nicht-modelliert p38/abs10: die §§ 204 bis 206 BDG gelten als Zuordnungsvoraussetzungen (besondere Erfordernisse, Verweis)
@nicht-modelliert p38/abs14/satz1: Verordnungsermächtigung
@nicht-modelliert p38/abs14/z1: Verordnungsermächtigung
@nicht-modelliert p38/abs14/z2: Verordnungsermächtigung
@nicht-modelliert p38/abs14/z3: Verordnungsermächtigung
@nicht-modelliert p38/abs14/z4: Verordnungsermächtigung
@nicht-modelliert p38/abs15: Inhalt des Lehramtsstudiums nach Anlage 2, Wissensgebiete ohne Zahl
-/

/-- § 38 Abs 1: Für Vertragslehrpersonen ist die Entlohnungsgruppe pd vorgesehen. Für andere Personen sagt der Absatz nichts.
    @key p38/abs1 -/
def entlohnungsgruppe (vertragslehrperson : Bool) : Option String := if vertragslehrperson then some "pd" else none

example : entlohnungsgruppe true = some "pd" ∧ entlohnungsgruppe false = none := by decide

/-- § 38 Abs 2, 2a und 2d: Lehrbefähigung in der Allgemeinbildung. Bachelor (Lehramt, mindestens 180 ECTS) und darauf aufbauender
    Lehramts-Master (mindestens 60 ECTS); bei Religion auch ein polyvalentes Studium mit 300 ECTS; im naturwissenschaftlichen Fachbereich
    an BMHS auch Bachelor (180) und Master (60) ‚Naturwissenschaften (Umwelt)‘ an der Hochschule für Agrar- und Umweltpädagogik; als
    Praxislehrperson an einer PH zusätzlich ein Jahr Lehrpraxis. Nach Anlage 1 Z 23.1 Abs 1 oder 4 BDG gilt die Lehrbefähigung nach
    Z 1 und 2 als nachgewiesen (Abs 10a).
    @key p38/abs2/satz1 @key p38/abs2/satz2 @key p38/abs2/z1 @key p38/abs2/z2 @key p38/abs2/z3 @key p38/abs2a @key p38/abs2d @key p38/abs10a -/
def lehrbefaehigungAllgemein (bachelorEcts masterEcts polyvalentEcts : Nat) (religion : Bool) (umweltBachelorEcts umweltMasterEcts : Nat)
    (bmhsNaturwissenschaft anlage1Z23_1 praxislehrperson : Bool) (lehrpraxisMonate : Nat) : Bool :=
  ((decide (180 ≤ bachelorEcts) && decide (60 ≤ masterEcts)) || (religion && decide (300 ≤ polyvalentEcts)) ||
    (bmhsNaturwissenschaft && decide (180 ≤ umweltBachelorEcts) && decide (60 ≤ umweltMasterEcts)) || anlage1Z23_1) &&
  (!praxislehrperson || decide (12 ≤ lehrpraxisMonate))

example : lehrbefaehigungAllgemein 180 60 0 false 0 0 false false false 0 = true ∧ lehrbefaehigungAllgemein 179 60 0 false 0 0 false false false 0 = false ∧
    lehrbefaehigungAllgemein 180 59 0 false 0 0 false false false 0 = false ∧ lehrbefaehigungAllgemein 0 0 300 true 0 0 false false false 0 = true ∧
    lehrbefaehigungAllgemein 0 0 299 true 0 0 false false false 0 = false ∧ lehrbefaehigungAllgemein 0 0 300 false 0 0 false false false 0 = false ∧
    lehrbefaehigungAllgemein 0 0 0 false 180 60 true false false 0 = true ∧ lehrbefaehigungAllgemein 0 0 0 false 179 60 true false false 0 = false ∧
    lehrbefaehigungAllgemein 0 0 0 false 180 59 true false false 0 = false ∧ lehrbefaehigungAllgemein 0 0 0 false 180 60 false false false 0 = false ∧
    lehrbefaehigungAllgemein 0 0 0 false 0 0 false true false 0 = true ∧ lehrbefaehigungAllgemein 180 60 0 false 0 0 false false true 11 = false ∧
    lehrbefaehigungAllgemein 180 60 0 false 0 0 false false true 12 = true := by decide

/-- § 38 Abs 2b und 4: Berufsbildung: Bachelor (Lehramt, 180 ECTS) und drei Jahre Berufspraxis nach dem Bachelorgrad. Fehlt das
    Bachelorstudium, steht dies der Einreihung nicht entgegen, wenn sich die Person verpflichtet, es innerhalb von acht Jahren
    berufsbegleitend nachzuholen; als Praxis zählt dann die berufliche Tätigkeit, für die die Berufsausbildung geeignet qualifiziert (Abs 6 Satz 2).
    @key p38/abs2b/satz1 @key p38/abs2b/z1/lita @key p38/abs2b/z1/litb @key p38/abs2b/z2 @key p38/abs4 -/
def zuordnungBerufsbildung (bachelorEcts praxisMonateNachBachelor : Nat) (verpflichtungAchtJahre : Bool) : Bool :=
  (decide (180 ≤ bachelorEcts) || verpflichtungAchtJahre) && decide (36 ≤ praxisMonateNachBachelor)

example : zuordnungBerufsbildung 180 36 false = true ∧ zuordnungBerufsbildung 179 36 false = false ∧ zuordnungBerufsbildung 179 36 true = true ∧
    zuordnungBerufsbildung 180 35 true = false := by decide

/-- § 38 Abs 2c: Fachtheorie in der Wirtschaftspädagogik: polyvalenter Master- oder Diplomgrad (270 ECTS) und zwei Jahre Berufspraxis
    nach dem facheinschlägigen Master.
    @key p38/abs2c/satz1 @key p38/abs2c/z1 @key p38/abs2c/z2 -/
def zuordnungWirtschaftspaedagogik (polyvalentEcts praxisMonateNachMaster : Nat) : Bool :=
  decide (270 ≤ polyvalentEcts) && decide (24 ≤ praxisMonateNachMaster)

example : zuordnungWirtschaftspaedagogik 270 24 = true ∧ zuordnungWirtschaftspaedagogik 269 24 = false ∧
    zuordnungWirtschaftspaedagogik 270 23 = false := by decide

/-- § 38 Abs 6: Anrechenbare Berufspraxis: berufliche Tätigkeit (in Monaten), in der Allgemeinbildung zusätzlich bis zu zwei Jahre
    lehramtliche Verwendung. Welche Tätigkeit ‚geeignet‘ ist, entscheidet die Person, die die Eingabe macht.
    @key p38/abs6/satz1 @key p38/abs6/satz2 @key p38/abs6/satz3 -/
def anrechenbarePraxis (beruflichMonate lehramtlichMonate : Nat) (allgemeinbildung : Bool) : Nat :=
  beruflichMonate + (if allgemeinbildung then min lehramtlichMonate 24 else 0)

example : anrechenbarePraxis 12 30 true = 36 ∧ anrechenbarePraxis 12 30 false = 12 ∧ anrechenbarePraxis 12 10 true = 22 := by decide

/-- Art des Quereinstiegs. -/
inductive Quereinstieg where
  /-- Regulär nach Abs 3. -/
  | regulaer
  /-- Bei Mangel an Bewerbern nach Abs 3a. -/
  | mangel
  deriving DecidableEq, Repr

/-- § 38 Abs 3, 3a und 4: Quereinstieg mit fachlich geeigneter Hochschulbildung (Z 1.12, bei Mangel auch Z 1.12a), drei Jahren
    Berufspraxis und pädagogisch-didaktischer Ausbildung (60 ECTS, bei Z 1.12a 90 ECTS). Die Ausbildung kann durch die Verpflichtung,
    sie binnen acht Jahren nachzuholen, ersetzt werden. Abs 3a gilt nur, solange nicht ausreichend Personen mit den Erfordernissen nach
    Abs 2 bis 3 zur Verfügung stehen.
    @key p38/abs3/satz1 @key p38/abs3/z1 @key p38/abs3/z2 @key p38/abs3/z3 @key p38/abs3/s1 @key p38/abs3a/satz1 @key p38/abs3a/z1
    @key p38/abs3a/z2 @key p38/abs3a/z3/satz1 @key p38/abs3a/z3/lita @key p38/abs3a/z3/litb -/
def zuordnungQuereinstieg (art : Quereinstieg) (hochschulbildungZ112 hochschulbildungZ112a mangel : Bool) (praxisMonate ausbildungEcts : Nat)
    (verpflichtungAchtJahre : Bool) : Bool :=
  let noetigEcts := if hochschulbildungZ112 then 60 else 90
  let ausbildung := decide (noetigEcts ≤ ausbildungEcts) || verpflichtungAchtJahre
  let praxis := decide (36 ≤ praxisMonate)
  match art with
  | .regulaer => hochschulbildungZ112 && praxis && (decide (60 ≤ ausbildungEcts) || verpflichtungAchtJahre)
  | .mangel => mangel && (hochschulbildungZ112 || hochschulbildungZ112a) && praxis && ausbildung

example : zuordnungQuereinstieg .regulaer true false false 36 60 false = true ∧ zuordnungQuereinstieg .regulaer true false false 35 60 false = false ∧
    zuordnungQuereinstieg .regulaer true false false 36 59 false = false ∧ zuordnungQuereinstieg .regulaer true false false 36 0 true = true ∧
    zuordnungQuereinstieg .regulaer false true true 36 90 false = false ∧ zuordnungQuereinstieg .mangel false true true 36 90 false = true ∧
    zuordnungQuereinstieg .mangel false true true 36 89 false = false ∧ zuordnungQuereinstieg .mangel false true false 36 90 false = false ∧
    zuordnungQuereinstieg .mangel true false true 36 60 false = true ∧
    zuordnungQuereinstieg .mangel true false true 36 59 false = false ∧ zuordnungQuereinstieg .mangel false false true 36 90 false = false := by decide

/-- § 38 Abs 7: Lehrpersonen, die die Einreihungsvoraussetzungen l 1 oder l 2a 2 nach dem Stand vom 31. August 2015 erfüllen: mit
    Lehramtsstudium beide Gruppen; ohne Lehramtsstudium nur l 2a 2 und nur mit Verpflichtung zur Ausbildung von 60 ECTS.
    @key p38/abs7/satz1 @key p38/abs7/satz2 -/
def zuordnungAltrecht2015 (erfuelltL1 erfuelltL2a2 lehramtsstudium verpflichtung60 : Bool) : Bool :=
  (lehramtsstudium && (erfuelltL1 || erfuelltL2a2)) || (!lehramtsstudium && erfuelltL2a2 && verpflichtung60)

example : zuordnungAltrecht2015 true false true false = true ∧ zuordnungAltrecht2015 false true false true = true ∧
    zuordnungAltrecht2015 true false false true = false ∧ zuordnungAltrecht2015 false true false false = false ∧
    zuordnungAltrecht2015 false false true true = false := by decide

/-- § 38 Abs 5 Sätze 2 bis 4: Zusammensetzung der Zertifizierungskommission: vier, bei Bedarf sechs Mitglieder, je zur Hälfte Frauen.
    @key p38/abs5/satz2 @key p38/abs5/satz3 @key p38/abs5/satz4 -/
def kommissionOrdnungsgemaess (mitglieder frauen : Nat) (bedarfNachSechs : Bool) : Bool :=
  (decide (mitglieder = 4) || (bedarfNachSechs && decide (mitglieder = 6))) && decide (2 * frauen = mitglieder)

example : kommissionOrdnungsgemaess 4 2 false = true ∧ kommissionOrdnungsgemaess 6 3 true = true ∧ kommissionOrdnungsgemaess 6 3 false = false ∧
    kommissionOrdnungsgemaess 4 1 false = false ∧ kommissionOrdnungsgemaess 5 3 true = false := by decide

/-- Stand im Auswahlverfahren nach § 38 Abs 5 Satz 5 und 6. -/
inductive Eignungsstand where
  /-- Nachweis liegt rechtzeitig vor oder ist nicht erforderlich. -/
  | erfuellt
  /-- Noch nicht erhalten: vorläufig weiter im Auswahlverfahren. -/
  | vorlaeufig
  deriving DecidableEq, Repr

/-- § 38 Abs 5 Satz 5 und 6: Quereinsteigerinnen (Abs 3 oder 3a) in allgemeinbildenden Gegenständen brauchen den Nachweis der
    pädagogischen Eignung bis zum Auswahlverfahren; fehlt er noch, nehmen sie vorläufig weiter teil.
    @key p38/abs5/satz5 @key p38/abs5/satz6 -/
def paedagogischeEignung (quereinsteigerin allgemeinbildend nachweisErhalten : Bool) : Eignungsstand :=
  if quereinsteigerin && allgemeinbildend && !nachweisErhalten then .vorlaeufig else .erfuellt

example : paedagogischeEignung true true false = .vorlaeufig ∧ paedagogischeEignung true true true = .erfuellt ∧
    paedagogischeEignung true false false = .erfuellt ∧ paedagogischeEignung false true false = .erfuellt := by decide

/-- § 38 Abs 8 und 9: Zusätzliche Voraussetzungen: für Religion die kirchlich oder religionsgesellschaftlich erklärte Befähigung; an
    zweisprachigen oder anderssprachigen Schulen die Befähigung in der Unterrichtssprache, sofern in ihr unterrichtet wird.
    @key p38/abs8 @key p38/abs9 -/
def besondereZusatzerfordernisse (religion kirchlicheErmaechtigung andereUnterrichtssprache unterrichtetInIhr spracheNachgewiesen : Bool) : Bool :=
  (!religion || kirchlicheErmaechtigung) && (!(andereUnterrichtssprache && unterrichtetInIhr) || spracheNachgewiesen)

example : besondereZusatzerfordernisse true false false false false = false ∧ besondereZusatzerfordernisse true true false false false = true ∧
    besondereZusatzerfordernisse false false true true false = false ∧ besondereZusatzerfordernisse false false true false false = true ∧
    besondereZusatzerfordernisse false false true true true = true := by decide

/-- § 38 Abs 11: Aufnahme, obwohl die Zuordnungsvoraussetzungen nicht zur Gänze erbracht sind: nur solange trotz Ausschreibung niemand
    mit den Voraussetzungen zu finden ist und zu erwarten ist, dass die Person sie erfüllen wird. Ein ‚darf‘.
    @key p38/abs11 -/
def aufnahmeOhneVolleVoraussetzungen (geeigneteNichtGefunden ausgeschrieben : Bool) (erfuellungErwartet : Wertung) : Wertung :=
  if geeigneteNichtGefunden && ausgeschrieben then erfuellungErwartet else .nein

example : aufnahmeOhneVolleVoraussetzungen true true .ja = .ja ∧ aufnahmeOhneVolleVoraussetzungen true false .ja = .nein ∧
    aufnahmeOhneVolleVoraussetzungen false true .ja = .nein ∧ aufnahmeOhneVolleVoraussetzungen true true .offen = .offen := by decide

/-- § 38 Abs 11a: Beim Sondervertrag darf das Entgelt das pd-Entgelt um bis zu 30 vH unterschreiten (Cent).
    @key p38/abs11a -/
def sondervertragEntgeltZulaessig (geeigneteNichtGefunden ausgeschrieben : Bool) (pdEntgelt vereinbart : Nat) : Bool :=
  geeigneteNichtGefunden && ausgeschrieben && decide (70 * pdEntgelt ≤ 100 * vereinbart)

/-- Befund: Beim Sondervertrag darf das Entgelt nie unter 70 vH des pd-Entgelts liegen. -/
theorem vbg_lp_sondervertrag_hoechstens_dreissig_prozent (a b : Bool) (e v : Nat)
    (h : sondervertragEntgeltZulaessig a b e v = true) : 70 * e ≤ 100 * v := by
  simp only [sondervertragEntgeltZulaessig, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

example : sondervertragEntgeltZulaessig true true 100000 70000 = true ∧ sondervertragEntgeltZulaessig true true 100000 69999 = false ∧
    sondervertragEntgeltZulaessig false true 100000 100000 = false ∧ sondervertragEntgeltZulaessig true false 100000 100000 = false := by decide

/-- § 38 Abs 12 Z 1 und 2, Abs 13: Dauer der Einführungslehrveranstaltung in Tagen. Wer ein Lehramts- oder polyvalentes Studium (mindestens
    Bachelor-Niveau) oder 120 ECTS eines Lehramtsstudiums hat: fünf Tage; alle übrigen zehn. Wer mindestens ein Jahr Lehrpraxis mit
    mindestens 25 vH an einer einschlägigen Schule hat, ist befreit (0).
    @key p38/abs12/z1 @key p38/abs12/z2 @key p38/abs13 -/
def einfuehrungTage (abschlussMindestensBachelorNiveau : Bool) (lehramtEcts lehrpraxisMonate lehrpraxisProzent : Nat) : Nat :=
  if 12 ≤ lehrpraxisMonate ∧ 25 ≤ lehrpraxisProzent then 0
  else if abschlussMindestensBachelorNiveau || decide (120 ≤ lehramtEcts) then 5 else 10

example : einfuehrungTage true 0 0 0 = 5 ∧ einfuehrungTage false 120 0 0 = 5 ∧ einfuehrungTage false 119 0 0 = 10 ∧
    einfuehrungTage false 0 12 25 = 0 ∧ einfuehrungTage false 0 11 25 = 10 ∧ einfuehrungTage false 0 12 24 = 10 := by decide

/-- § 38 Abs 12: Beginn des Dienstverhältnisses, wenn die Lehrveranstaltung unmittelbar vor Unterrichtsbeginn besucht wird: ihr erster
    Tag statt des Schuljahresbeginns.
    @key p38/abs12/satz1 -/
def dienstbeginn (schuljahresbeginn : Datum) (ersterLehrveranstaltungstag : Option Datum) : Datum :=
  ersterLehrveranstaltungstag.getD schuljahresbeginn

example : dienstbeginn ⟨2027, 9, 1⟩ none = ⟨2027, 9, 1⟩ ∧ dienstbeginn ⟨2027, 9, 1⟩ (some ⟨2027, 8, 23⟩) = ⟨2027, 8, 23⟩ := by decide

/-- § 38 Abs 12: Nachholen der Lehrveranstaltung ‚ehestmöglich‘, wenn das Dienstverhältnis im laufenden Unterrichtsjahr beginnt oder
    die Teilnahme unverschuldet nicht möglich war. Sonst sagt der Absatz zum Nachholen nichts. Reisegebühren gibt es für die
    Teilnahme nicht.
    @key p38/abs12/satz2 @key p38/abs12/satz3 @key p38/abs12/satz4 -/
def nachholen (imLaufendenUnterrichtsjahr unverschuldetVerhindert : Bool) : Option Bool :=
  if imLaufendenUnterrichtsjahr || unverschuldetVerhindert then some true else none

example : nachholen true false = some true ∧ nachholen false true = some true ∧ nachholen false false = none := by decide

/-! ## Dienstvertrag (§ 38a) -/

/-- § 38a Abs 1 und 2: Gilt das Dienstverhältnis als auf bestimmte Zeit eingegangen? Ja, wenn von vornherein auf Unterrichtsperioden
    abgestellt; zwingend befristet ist es auf die Schuljahre der Induktionsphase, im Fall des § 38 Abs 11 auf die Ausbildungsphase. Sonst
    richtet es sich nach der Vereinbarung.
    @key p38a/abs1 @key p38a/abs2 -/
def befristet (unterrichtsperiodenAbgestellt inInduktionsphase aufgenommenNachParagraph38Abs11 : Bool) (vereinbartBefristet : Bool) : Bool :=
  unterrichtsperiodenAbgestellt || inInduktionsphase || aufgenommenNachParagraph38Abs11 || vereinbartBefristet

example : befristet true false false false = true ∧ befristet false true false false = true ∧ befristet false false true false = true ∧
    befristet false false false true = true ∧ befristet false false false false = false := by decide

/-- § 38a Abs 3: Ist die Dauer aller befristeten Dienstverhältnisse (volle Monate, dazu `resttage`) größer als fünf Jahre, gilt das letzte
    ab diesem Zeitpunkt als unbefristet. § 4 Abs 4 ist nicht anzuwenden.
    @key p38a/abs3/satz1 @key p38a/abs3/satz2 -/
def unbefristetAbFuenfJahren (monate : Nat) (resttage : Bool) : Bool := decide (60 < monate) || (decide (monate = 60) && resttage)

/-- Befund: Genau fünf Jahre befristet reichen noch nicht; mehr schon. -/
theorem vbg_lp_befristung_ueber_fuenf_jahre :
    unbefristetAbFuenfJahren 60 false = false ∧ unbefristetAbFuenfJahren 60 true = true ∧ unbefristetAbFuenfJahren 61 false = true ∧
    unbefristetAbFuenfJahren 59 true = false := by decide

end AustrianLawLean.VBG.PaedagogischerDienst
