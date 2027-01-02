import AustrianLawLean.VBG.Urlaub
import AustrianLawLean.BDG.Hochschullehrpersonen
import AustrianLawLean.BDG.UniversitaetsLehrer
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vertragshochschullehrpersonen des Bundes: Anwendung, Dienstverhältnis, Lehrverpflichtung (§§ 48e bis 48n VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`)
§ 48e (`NOR40230392`), § 48f (`NOR40139727`), § 48g (`NOR40249726`), § 48h (`NOR40249727`), § 48i (`NOR40265681`), § 48j (`NOR40139731`),
§ 48k (`NOR40139732`), § 48l (`NOR40139733`), § 48m (`NOR40230394`), § 48n (`NOR40270967`).
Personenkreis: Vertragshochschullehrpersonen des Bundes (Entlohnungsgruppen ph 1, ph 2, ph 3), die ausschließlich an Pädagogischen
Hochschulen verwendet werden; nicht Lehrpersonen an Praxisschulen, nicht Beamtinnen und Beamte (`AustrianLawLean.BDG.Hochschullehrpersonen`),
nicht Landesvertragslehrpersonen. Für andere geben die Funktionen keine Antwort (`offen` oder `none`).

Zitate:
* **§ 48e Abs 6 Satz 2 VBG:** „Übersteigt die Dauer der mit einer Vertragshochschullehrperson aufeinanderfolgend eingegangenen befristeten
  Dienstverhältnisse fünf Jahre, gilt das zuletzt eingegangene Dienstverhältnis ab diesem Zeitpunkt als unbefristetes Dienstverhältnis.“
* **§ 48e Abs 8 VBG:** „Das Dienstverhältnis gemäß Abs. 7 verlängert sich um Zeiten eines Beschäftigungsverbotes nach den §§ 3 bis 5 MSchG, einer
  Karenz nach dem MSchG oder dem VKG, der Leistung des Präsenz-, Ausbildungs- oder Zivildienstes, längstens jedoch um zwei Jahre.“
* **§ 48h Abs 2 Schlussteil Satz 2 VBG:** „Die Beauftragung darf im Bedarfsfall bis zu 320 weitere Lehrveranstaltungsstunden umfassen, wobei in
  der Entlohnungsgruppe ph 1 die Beauftragung mit mehr als 64 weiteren Lehrveranstaltungsstunden, in den übrigen Entlohnungsgruppen die
  Beauftragung mit mehr als 160 weiteren Lehrveranstaltungsstunden der Zustimmung der Vertragshochschullehrperson bedarf.“
* **§ 48h Abs 7 Satz 1 VBG:** „Für Vertragshochschullehrpersonen in der Funktion Assistenz hat sich die Beauftragung mit Aufgaben in der Lehre
  zumindest auf die Mitwirkung an der Abhaltung von Lehrveranstaltungen im Ausmaß von 160 Lehrveranstaltungsstunden zu beziehen.“
* **§ 48n Abs 7 VBG:** „Das Ausmaß des Erholungsurlaubes beträgt für Vertragshochschullehrpersonen, die vor dem 1. September 2013 in ein
  (nunmehr) der Pädagogischen Hochschule zugeordnetes Dienstverhältnis aufgenommen worden sind und seit diesem Zeitpunkt ununterbrochen in einem
  solchen Dienstverhältnis stehen, in jedem Kalenderjahr 240 Stunden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, Abfragen „VBG §48e“ bis „§48n“ am 2. Jänner 2027: je 0 Rechtssätze. Entscheidungstexte nicht durchsucht, VwGH und VfGH nicht
abgefragt.

## Spannungen

* **§ 48e Abs 6 und Abs 7 und 8.** Die Assistenz läuft zunächst zwei und mit Verlängerung vier Jahre, Abs 8 verlängert um bis zu zwei weitere
  Jahre. Abs 6 macht befristete Dienstverhältnisse nach mehr als fünf Jahren unbefristet und nimmt die Assistenz nicht aus (Abs 7 Satz 3 schließt
  nur § 4 Abs 4 aus). Ob eine Assistenz über fünf Jahre unbefristet wird, entscheidet das Modell nicht.
* **§ 48h Abs 7.** Für die Assistenz nennt der Absatz nur eine Untergrenze; ob die Obergrenzen des Abs 2 auch für sie gelten, sagt er nicht.

## Befunde

Keine zusätzlichen Befunde über den Wortlaut hinaus.

## Annahmen und Lesarten

* Die Zahlen der §§ 48h Abs 2 und 48n Abs 4 bis 5a werden wie bei `AustrianLawLean.BDG.Hochschullehrpersonen` gerechnet (gleicher Wortlaut zu
  §§ 200e und 200l BDG, hier am VBG-Text geprüft); bei Teilbeschäftigung abgerundet.
* § 48n Abs 4 gilt „wenn dies aus Gründen … erforderlich ist“ und für überwiegend in der Fortbildung Eingesetzte; der Fall
  `fortbildungSpezialisierung` steht für beides.
* Die Obergrenze von 192 Stunden nach § 48i Abs 2 wird bei Teilbeschäftigung nicht gekürzt, der Wortlaut nennt keine Kürzung.

## Nicht modelliert

Aufgabenbeschreibungen (§§ 48g, 48i Abs 1), Verordnungen nach § 48h Abs 9 (nicht gelesen), Veröffentlichungsrecht und Mitautorenschaft
(§ 48m), das Sabbatical nach § 48n Abs 2 Z 5 mit §§ 20a, 20b und 91d VBG (anderes Paket).

Mutationsprüfung (`tools/mutiere.py`): 131 von 134 gültigen Mutanten getötet; bei beauftragung durch Beispiele ergänzt. Übrig: in einreihungPh1 und freistellung ein ja statt offen in einer Verknüpfung mit offen (gleichwertig). Ohne gültigen Mutanten: regelnBeiZuweisung, zustaendigFreistellung und bdgAusgeschlossen (reine Zuordnungen bzw. Weiterleitung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48e bis 48n VBG (Vertragshochschullehrpersonen: Dienstverhältnis, Assistenz, Lehrverpflichtung, Freistellung, Urlaub) | `vbg_ph_befristet_nach_fuenf_jahren`, `vbg_assistenz_verlaengerung_hoechstens_zwei_jahre`

namespace AustrianLawLean.VBG.Hochschullehrpersonen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Hochschullehrpersonen (PH Unterschreitung)
open AustrianLawLean.BDG.UniversitaetsLehrer (Ausnahme)

/-! ## Geltung und Dienstverhältnis (§ 48e) -/

/-- § 48e Abs 2 und 3: Gilt Abschnitt IIa? `vertragsbediensteterPh`: Entlohnungsgruppe ph 1, ph 2 oder ph 3;
    `ausschliesslichPh`: ausschließlich an Pädagogischen Hochschulen (auch privaten, Studiengängen, Lehrgängen) verwendet;
    `praxisschule`: der Praxisschule zur Dienstleistung zugewiesen.
    @key p48e/abs1 @key p48e/abs2 @key p48e/abs3 -/
def istVertragshochschullehrperson (vertragsbediensteterPh ausschliesslichPh praxisschule : Bool) : Bool :=
  vertragsbediensteterPh && ausschliesslichPh && !praxisschule

/-- § 48e Abs 4 und § 48n Abs 1: Ist eine Bestimmung des Abschnitts I anzuwenden? `abweichendIIa`: Abschnitt IIa bestimmt anderes;
    `nurAndereSchemata`: sie bezieht sich ausschließlich auf andere Entlohnungsschemata; `p27aAbs4`: es geht um § 27a Abs 4.
    @key p48e/abs4/satz1 @key p48e/abs4/satz2 @key p48e/abs4/satz3 @key p48n/abs1 -/
def abschnittIAnwendbar (abweichendIIa nurAndereSchemata p27aAbs4 : Bool) : Bool := !abweichendIIa && !nurAndereSchemata && !p27aAbs4

/-- § 48e Abs 5: Ein von vornherein auf Perioden (Studienjahr, Semester) abgestelltes Dienstverhältnis gilt als auf bestimmte Zeit
    eingegangen; für andere sagt der Absatz nichts.
    @key p48e/abs5 -/
def befristetDurchPerioden (vonVornhereinAufPerioden : Bool) : Wertung := if vonVornhereinAufPerioden then .ja else .offen

example : istVertragshochschullehrperson true true false = true ∧ istVertragshochschullehrperson false true false = false ∧
    istVertragshochschullehrperson true false false = false ∧ istVertragshochschullehrperson true true true = false ∧
    abschnittIAnwendbar false false false = true ∧ abschnittIAnwendbar true false false = false ∧
    abschnittIAnwendbar false true false = false ∧ abschnittIAnwendbar false false true = false ∧
    befristetDurchPerioden true = .ja ∧ befristetDurchPerioden false = .offen := by decide

/-- § 48e Abs 6 Satz 2: Gilt das zuletzt eingegangene befristete Dienstverhältnis als unbefristet, weil die aufeinanderfolgenden Dienstverhältnisse
    zusammen fünf Jahre übersteigen? Dauer in ganzen Monaten und weiteren Tagen. Für die Assistenz über fünf Jahre `offen` (Spannungen).
    § 4 Abs 4 gilt nicht (Satz 1). @key p48e/abs6/satz1 @key p48e/abs6/satz2 -/
def gilteAlsUnbefristet (assistenz : Bool) (monate tage : Nat) : Wertung :=
  if 60 < monate ∨ (monate = 60 ∧ 0 < tage) then (if assistenz then .offen else .ja) else .nein

/-- Befund: Genau fünf Jahre übersteigen nicht, ein Tag mehr schon. -/
theorem vbg_ph_befristet_nach_fuenf_jahren :
    gilteAlsUnbefristet false 60 0 = .nein ∧ gilteAlsUnbefristet false 60 1 = .ja ∧ gilteAlsUnbefristet false 61 0 = .ja ∧
    gilteAlsUnbefristet false 59 30 = .nein ∧ gilteAlsUnbefristet true 60 0 = .nein ∧ gilteAlsUnbefristet true 60 1 = .offen := by decide

/-- § 48e Abs 6 Satz 3: Neuerliches Dienstverhältnis oder Verwendung über die fünf Jahre hinaus nur bei Bewährung; die Bewährung genügt
    allein nicht.
    @key p48e/abs6/satz3 -/
def weiterverwendungZulaessig (ueberFuenfJahre bewaehrt : Bool) : Wertung := if ueberFuenfJahre && !bewaehrt then .nein else .offen

example : weiterverwendungZulaessig true false = .nein ∧ weiterverwendungZulaessig true true = .offen ∧
    weiterverwendungZulaessig false false = .offen := by decide

/-! ## Assistenz (§ 48e Abs 7 und 8) -/

/-- § 48e Abs 7 Satz 2: Darf eine als Assistenz gewidmete Planstelle (Entlohnungsgruppe ph 2) mit der Person besetzt werden? `abschluss`:
    Universitäts- oder Hochschulabschluss mit Diplom- oder Mastergrad; `doktorat`: einschlägiges Doktoratsstudium wird betrieben.
    @key p48e/abs7/satz1 @key p48e/abs7/satz2 -/
def assistenzBesetzbar (ph2Gewidmet abschluss doktorat : Bool) : Wertung :=
  if ph2Gewidmet && abschluss && doktorat then .ja else .offen

/-- § 48e Abs 7 Satz 3 und 4 und Abs 8: Dauer der Assistenz in Monaten: zunächst 24, mit Verlängerung wegen Bewährung 48, dazu Zeiten des
    Beschäftigungsverbots, der Karenz und des Präsenz-, Ausbildungs- oder Zivildienstes, längstens 24; nicht für eine Ersatzkraft.
    @key p48e/abs7/satz3 @key p48e/abs7/satz4 @key p48e/abs8/satz1 @key p48e/abs8/satz2 -/
def assistenzDauerMonate (verlaengert ersatzkraft : Bool) (hemmMonate : Nat) : Nat :=
  (if verlaengert then 48 else 24) + (if ersatzkraft then 0 else min 24 hemmMonate)

/-- Befund: Zeiten nach Abs 8 verlängern die Assistenz höchstens um zwei Jahre. -/
theorem vbg_assistenz_verlaengerung_hoechstens_zwei_jahre (v e : Bool) (m : Nat) :
    assistenzDauerMonate v e m ≤ assistenzDauerMonate v e 0 + 24 := by
  unfold assistenzDauerMonate; cases e <;> simp <;> omega

/-- § 48e Abs 7 Satz 4: Die Verlängerung um zwei Jahre setzt Bewährung voraus; ohne sie sagt der Satz nichts. -/
def assistenzVerlaengerungZulaessig (bewaehrt : Bool) : Wertung := if bewaehrt then .ja else .offen

example : assistenzBesetzbar true true true = .ja ∧ assistenzBesetzbar false true true = .offen ∧ assistenzBesetzbar true false true = .offen ∧
    assistenzBesetzbar true true false = .offen ∧ assistenzDauerMonate false false 0 = 24 ∧ assistenzDauerMonate true false 0 = 48 ∧
    assistenzDauerMonate false false 10 = 34 ∧ assistenzDauerMonate true false 30 = 72 ∧ assistenzDauerMonate true true 30 = 48 ∧
    assistenzVerlaengerungZulaessig true = .ja ∧ assistenzVerlaengerungZulaessig false = .offen := by decide

/-! ## Überstellung in ph 1 (§ 48e Abs 9) -/

/-- § 48e Abs 9 Satz 1 und 3: Darf in ph 1 eingereiht werden? Ohne Ausschreibungs- und Bewerbungsverfahren (§ 20 HG) und ohne nachgewiesene
    Voraussetzungen der Anlage 1 Z 22a BDG nicht; mit beidem noch nicht von selbst.
    @key p48e/abs9/satz1 @key p48e/abs9/satz3 -/
def einreihungPh1 (ausschreibung voraussetzungenNachgewiesen : Bool) : Wertung :=
  .und (BDG.Hochschullehrpersonen.ueberstellungPh1Zulaessig ausschreibung) (if voraussetzungenNachgewiesen then .offen else .nein)

/-- § 48e Abs 9 Satz 2: Das Rektorat stellt die Voraussetzungen binnen vier Monaten ab Einlangen der vollständigen Unterlagen fest.
    @key p48e/abs9/satz2 -/
def feststellungBis (einlangen : Datum) : Datum := Datum.plusMonate einlangen 4

/-- § 48e Abs 9 Satz 4: Kann das Rektorat die Frist nicht einhalten, ist die Besetzung auch rückwirkend möglich.
    @key p48e/abs9/satz4 -/
def rueckwirkendMoeglich (fristNichtMoeglich : Bool) : Wertung := if fristNichtMoeglich then .ja else .offen

example : einreihungPh1 true true = .offen ∧ einreihungPh1 false true = .nein ∧ einreihungPh1 true false = .nein ∧
    feststellungBis ⟨2027, 2, 15⟩ = ⟨2027, 6, 15⟩ ∧ rueckwirkendMoeglich true = .ja ∧ rueckwirkendMoeglich false = .offen := by
  decide +kernel

/-! ## Vorübergehende Verwendung (§ 48f) -/

/-- § 48f Abs 1 bis 3: Vorübergehende Zuweisung an eine Verwaltungsdienststelle (Bedarf), eine Schule (wichtige dienstliche Gründe) oder eine
    andere Hochschule (dienstliche Gründe, Auftrag der Personalstelle): nur mit Zustimmung, mit dem jeweiligen Anlass und vorübergehend.
    @key p48f/abs1/satz1 @key p48f/abs2/satz1 @key p48f/abs3 -/
def zuweisungZulaessig (zustimmung anlass voruebergehend : Bool) : Bool :=
  BDG.Hochschullehrpersonen.zuweisungZulaessig zustimmung anlass voruebergehend

/-- Wohin zugewiesen wird. -/
inductive Zuweisungsziel
  | verwaltungsdienststelle | schule | andereHochschule
  deriving DecidableEq, Repr

/-- § 48f Abs 1 Satz 2 und Abs 2 Satz 2: Welche Regeln gelten während der Zuweisung für Tätigkeit, Pflichten, Feiertagsruhe und Urlaub?
    `none`: § 48f Abs 3 sagt dazu nichts.
    @key p48f/abs1/satz2 @key p48f/abs2/satz2 @key p48f/abs2/satz3 -/
def regelnBeiZuweisung : Zuweisungsziel → Option String
  | .verwaltungsdienststelle => some "Vertragsbedienstete der Verwaltungsdienststelle"
  | .schule => some "Abschnitt II"
  | .andereHochschule => none

example : zuweisungZulaessig true true true = true ∧ zuweisungZulaessig false true true = false ∧
    zuweisungZulaessig true false true = false ∧ zuweisungZulaessig true true false = false ∧
    regelnBeiZuweisung .verwaltungsdienststelle = some "Vertragsbedienstete der Verwaltungsdienststelle" ∧
    regelnBeiZuweisung .schule = some "Abschnitt II" ∧ regelnBeiZuweisung .andereHochschule = none := by decide

/-! ## Lehrverpflichtung (§§ 48h, 48i Abs 2, 48n Abs 4 bis 5a) -/

/-- Wessen Lehrverpflichtung gefragt ist. -/
inductive Rolle
  /-- Vertragshochschullehrperson ohne Funktion Assistenz oder Institutsleitung, Gruppe und Unterschreitungsgrund. -/
  | normal (g : PH) (u : Unterschreitung)
  /-- Funktion Assistenz (§ 48h Abs 7); `forschung`: überwiegende Mitwirkung bei Aufgaben nach § 48g Abs 2 Z 2. -/
  | assistenz (forschung : Bool)
  /-- Leitung eines Instituts (§ 48i). -/
  | institutsleitung
  deriving DecidableEq, Repr

/-- § 48h Abs 2, Abs 5 und Abs 7, § 48i und § 48n Abs 4 bis 5a: Ist die Beauftragung mit `stunden` Lehrveranstaltungsstunden im Studienjahr
    zulässig? `promille`: Beschäftigungsausmaß (1000 = voll); `bedarf`: Bedarfsfall; `zustimmung` der Lehrperson. Assistenz: nur die
    Untergrenze von 160 (bei Forschung 80) steht fest, darüber `offen`, bei Teilbeschäftigung `offen`.
    @key p48h/abs2/satz2 @key p48h/abs2/z1 @key p48h/abs2/z2 @key p48h/abs2/s1/satz1 @key p48h/abs2/s1/satz2 @key p48h/abs2/s1/satz3
    @key p48h/abs5 @key p48h/abs7/satz1 @key p48h/abs7/satz3 @key p48i/abs1/satz1 @key p48i/abs2
    @key p48n/abs4 @key p48n/abs5 @key p48n/abs5a/satz1 -/
def beauftragung (r : Rolle) (stunden promille : Nat) (bedarf zustimmung : Bool) : Wertung :=
  match r with
  | .normal g u => Wertung.ofBool (BDG.Hochschullehrpersonen.beauftragungZulaessig g u stunden promille bedarf zustimmung)
  | .assistenz forschung =>
      if promille ≠ 1000 then .offen else if stunden < (if forschung then 80 else 160) then .nein else .offen
  | .institutsleitung => Wertung.ofBool (BDG.Hochschullehrpersonen.institutsleitungLehre zustimmung stunden)

example : beauftragung (.normal .ph2 .keine) 320 1000 false false = .ja ∧ beauftragung (.normal .ph2 .keine) 319 1000 false false = .nein ∧
    beauftragung (.normal .ph1 .keine) 545 1000 true false = .nein ∧ beauftragung (.normal .ph1 .keine) 545 1000 true true = .ja ∧
    beauftragung (.normal .ph2 .qualitaetssicherung) 240 1000 false false = .ja ∧
    beauftragung (.normal .ph2 .keine) 160 500 false false = .ja ∧ beauftragung (.normal .ph2 .keine) 800 1000 false true = .nein ∧
    beauftragung (.normal .ph2 .keine) 481 1000 false true = .nein ∧ beauftragung (.normal .ph2 .keine) 481 1000 true false = .ja ∧
    beauftragung (.assistenz false) 159 1000 false false = .nein ∧ beauftragung (.assistenz false) 160 1000 false false = .offen ∧
    beauftragung (.assistenz true) 80 1000 false false = .offen ∧ beauftragung (.assistenz true) 79 1000 false false = .nein ∧
    beauftragung (.assistenz false) 10 500 false false = .offen ∧ beauftragung .institutsleitung 192 1000 false true = .ja ∧
    beauftragung .institutsleitung 193 1000 true true = .nein ∧ beauftragung .institutsleitung 10 1000 true false = .nein := by decide

/-- § 48h Abs 4: Darf die Beauftragung Lehre oder Aufgaben an einer Universität umfassen? Antrag der Universität, Zustimmung der Lehrperson,
    Interesse der Kooperation und Kostenersatz.
    @key p48h/abs4 -/
def universitaetslehreZulaessig (antrag zustimmung interesse kostenersatz : Bool) : Wertung :=
  Wertung.ofBool (antrag && zustimmung && interesse && kostenersatz)

/-- § 48h Abs 6 Satz 2: Dürfen einzelne Aufgaben ohne örtliche Bindung wahrgenommen werden? Nur ohne Beeinträchtigung und mit gesicherter
    Erreichbarkeit, und nur wenn es bestimmt wird.
    @key p48h/abs6/satz1 @key p48h/abs6/satz2 -/
def ortsungebundenMoeglich (ohneBeeintraechtigung erreichbar : Bool) : Wertung :=
  if ohneBeeintraechtigung && erreichbar then .offen else .nein

/-- § 48h Abs 8: Das BLVG gilt für Vertragshochschullehrpersonen nicht.
    @key p48h/abs8 -/
def blvgAnwendbar (vertragshochschullehrperson : Bool) : Wertung := if vertragshochschullehrperson then .nein else .offen

example : universitaetslehreZulaessig true true true true = .ja ∧ universitaetslehreZulaessig false true true true = .nein ∧
    universitaetslehreZulaessig true false true true = .nein ∧ universitaetslehreZulaessig true true false true = .nein ∧
    universitaetslehreZulaessig true true true false = .nein ∧ ortsungebundenMoeglich true true = .offen ∧
    ortsungebundenMoeglich false true = .nein ∧ ortsungebundenMoeglich true false = .nein ∧ blvgAnwendbar true = .nein ∧
    blvgAnwendbar false = .offen := by decide

/-! ## Freistellung (§ 48j) -/

/-- § 48j Abs 1 Satz 1: Freistellung für Forschungs- oder Lehrzwecke: nur ph 1, Zweck in den wissenschaftlich-berufsfeldbezogenen
    Forschungsaufgaben begründet, nach sieben Jahren ununterbrochener Beschäftigung an der Hochschule, bis sechs Monate; „kann“.
    @key p48j/abs1/satz1 -/
def freistellung (g : PH) (zweckForschungOderLehre : Bool) (jahreUnunterbrochen monate : Nat) : Wertung :=
  .und (BDG.Hochschullehrpersonen.freistellungPh g jahreUnunterbrochen monate) (if zweckForschungOderLehre then .offen else .nein)

/-- § 48j Abs 1 Satz 2: Bis zu einem Monat gewährt die Rektorin oder der Rektor namens des Ministeriums.
    @key p48j/abs1/satz2 -/
def zustaendigFreistellung (monate : Nat) : String := BDG.Hochschullehrpersonen.zustaendigPh monate

/-- § 48j Abs 2: Wie viele Monate der Freistellung zählen für dienstzeitabhängige Rechte? Unter Beibehaltung der Bezüge alle (der Satz
    begrenzt nur die Freistellung unter Entfall), unter Entfall höchstens fünf Jahre insgesamt.
    @key p48j/abs2/satz1 @key p48j/abs2/z1 @key p48j/abs2/z2 @key p48j/abs2/s1/satz1 @key p48j/abs2/s1/satz2 -/
def freistellungAnrechenbar (entfallDerBezuege : Bool) (monate : Nat) : Nat :=
  if entfallDerBezuege then BDG.Hochschullehrpersonen.berueckPhMonate monate else monate

example : freistellung .ph1 true 7 6 = .offen ∧ freistellung .ph1 false 7 6 = .nein ∧ freistellung .ph1 true 6 6 = .nein ∧
    freistellung .ph1 true 7 7 = .nein ∧ freistellung .ph2 true 20 1 = .nein ∧
    zustaendigFreistellung 1 = "Rektorin oder Rektor" ∧ zustaendigFreistellung 2 = "Bundesministerin oder Bundesminister" ∧
    freistellungAnrechenbar true 72 = 60 ∧ freistellungAnrechenbar true 59 = 59 ∧ freistellungAnrechenbar false 72 = 72 := by decide

/-! ## Dienstzeit und Verwendungsbezeichnungen (§§ 48k, 48l) -/

/-- § 48k Abs 1 und 3: Wer teilt die Wochendienstzeit ein und sorgt für ihre Einhaltung?
    @key p48k/abs1/satz1 @key p48k/abs3 -/
def einteiler (institutZugeordnet : Bool) : String := if institutZugeordnet then "Institutsleitung" else "Rektorin oder Rektor"

/-- § 48k Abs 2: Ist die eingeteilte Dienstzeit einzuhalten?
    @key p48k/abs2 -/
def dienstzeitEinzuhalten (befreit enthoben gerechtfertigtAbwesend : Bool) : Bool := !(befreit || enthoben || gerechtfertigtAbwesend)

example : einteiler true = "Institutsleitung" ∧ einteiler false = "Rektorin oder Rektor" ∧
    dienstzeitEinzuhalten false false false = true ∧ dienstzeitEinzuhalten true false false = false ∧
    dienstzeitEinzuhalten false true false = false ∧ dienstzeitEinzuhalten false false true = false := by decide

/-- § 48l: Verwendungsbezeichnung. Assistenz ist eine Widmung in ph 2 (§ 48e Abs 7); trifft Institutsleitung und Assistenz zu, ist der
    Text nicht auf den Fall eingerichtet (`none`).
    @key p48l/abs1/satz1 @key p48l/abs1/z1 @key p48l/abs1/z2 @key p48l/abs2 @key p48l/abs3 -/
def verwendungsbezeichnung (g : PH) (institutsleitung assistenz : Bool) : Option String :=
  if institutsleitung && assistenz then none
  else if assistenz then (if g = .ph2 then some "Assistentin oder Assistent" else none)
  else some (BDG.Hochschullehrpersonen.bezeichnung g institutsleitung)

example : verwendungsbezeichnung .ph1 false false = some "Hochschulprofessorin oder Hochschulprofessor" ∧
    verwendungsbezeichnung .ph2 false false = some "Professorin oder Professor" ∧
    verwendungsbezeichnung .ph3 false false = some "Professorin oder Professor" ∧
    verwendungsbezeichnung .ph1 true false = some "Institutsleiterin oder Institutsleiter" ∧
    verwendungsbezeichnung .ph2 false true = some "Assistentin oder Assistent" ∧
    verwendungsbezeichnung .ph1 false true = none ∧ verwendungsbezeichnung .ph2 true true = none := by decide

/-! ## Maßgaben (§ 48n) -/

/-- Wege der Meldung, die die Geheimhaltung nicht verletzen (§ 48n Abs 2 Z 2). -/
inductive Meldeweg
  | bakG | hschgInternP12 | hschgExternP15 | hschgP14Abs2 | sonstiger
  deriving DecidableEq, Repr

/-- § 48n Abs 2 Z 2: Verletzt die Meldung die Geheimhaltungspflicht? Für die genannten Wege nicht; sonst sagt die Ziffer nichts.
    @key p48n/abs2/z2 -/
def meldungVerletztGeheimhaltung : Meldeweg → Wertung
  | .bakG | .hschgInternP12 | .hschgExternP15 | .hschgP14Abs2 => .nein
  | .sonstiger => .offen

/-- § 48n Abs 2 Z 3: Urlaub darf der Terminisierung der Lehrveranstaltungsstunden nicht widersprechen; nicht an die lehrveranstaltungsfreie
    Zeit gebunden.
    @key p48n/abs2/z3 -/
def urlaubZulaessig (widersprichtLehrveranstaltungstermin : Bool) : Wertung :=
  BDG.Hochschullehrpersonen.urlaubPhZulaessig widersprichtLehrveranstaltungstermin

/-- § 48n Abs 2 Z 3: Ein Urlaubstag sind acht Stunden. -/
def urlaubstageInStunden (tage : Nat) : Nat := 8 * tage

/-- Die in § 48n Abs 2 Z 4 genannten Bestimmungen des BDG. -/
inductive BdgRegel
  | p47a | p48 | p48aBis48e | p49 | andere
  deriving DecidableEq, Repr

/-- § 48n Abs 2 Z 4: Welche Bestimmungen des BDG gelten nicht? § 48 nur mit Abs 1, Abs 2 Satz 3, Abs 2a Satz 1 und 2, Abs 3 bis 6.
    @key p48n/abs2/z4 -/
def bdgAusgeschlossen : BdgRegel → Ausnahme
  | .p47a | .p48aBis48e | .p49 => .ganz
  | .p48 => .teilweise
  | .andere => .keine

example : meldungVerletztGeheimhaltung .bakG = .nein ∧ meldungVerletztGeheimhaltung .hschgInternP12 = .nein ∧
    meldungVerletztGeheimhaltung .hschgExternP15 = .nein ∧ meldungVerletztGeheimhaltung .hschgP14Abs2 = .nein ∧
    meldungVerletztGeheimhaltung .sonstiger = .offen ∧ urlaubZulaessig true = .nein ∧ urlaubZulaessig false = .offen ∧
    urlaubstageInStunden 1 = 8 ∧ urlaubstageInStunden 25 = 200 ∧ bdgAusgeschlossen .p47a = .ganz ∧ bdgAusgeschlossen .p48 = .teilweise ∧
    bdgAusgeschlossen .p48aBis48e = .ganz ∧ bdgAusgeschlossen .p49 = .ganz ∧ bdgAusgeschlossen .andere = .keine := by decide

/-- § 48n Abs 7: Urlaubsausmaß in Stunden: 240 bei Aufnahme vor dem 1. September 2013 in ein (nunmehr) der Hochschule zugeordnetes
    Dienstverhältnis und seither ununterbrochenem Verbleib; sonst nach § 27a VBG (`VBG.Urlaub.grundausmass`).
    @key p48n/abs7 -/
def urlaubStunden (aufnahme : Datum) (ununterbrochen : Bool) (geburt : Datum) (jahr : Nat) : Nat :=
  if Datum.lt aufnahme ⟨2013, 9, 1⟩ && ununterbrochen then 240 else Urlaub.grundausmass geburt jahr

example : urlaubStunden ⟨2013, 8, 31⟩ true ⟨2000, 1, 1⟩ 2027 = 240 ∧ urlaubStunden ⟨2013, 9, 1⟩ true ⟨2000, 1, 1⟩ 2027 = 200 ∧
    urlaubStunden ⟨2013, 8, 31⟩ false ⟨2000, 1, 1⟩ 2027 = 200 ∧ urlaubStunden ⟨2020, 9, 1⟩ true ⟨1984, 6, 30⟩ 2027 = 240 := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p48g/abs1: Aufgabenbeschreibung (Beitrag zu den Aufgaben nach § 8 Abs 1 bis 3 HG) ohne Zahl und Bedingung
@nicht-modelliert p48g/abs2/satz1: Einleitung der Aufgabenliste ‚nach Maßgabe der Qualifikation und Beauftragung‘
@nicht-modelliert p48g/abs2/z1: Aufgabe Lehre und Prüfungen; Inhaltsliste
@nicht-modelliert p48g/abs2/z2: Aufgabe Forschung; Inhaltsliste
@nicht-modelliert p48g/abs2/z3: Aufgabe Beratung und Betreuung von Studierenden; Inhaltsliste
@nicht-modelliert p48g/abs2/z4: Aufgabe Organisation, Evaluierung, Qualitätssicherung; Inhaltsliste (Folge für die Stundenzahl bei § 48n Abs 5a)
@nicht-modelliert p48g/abs2/z5: Aufgabe Bildungsangebote; Inhaltsliste
@nicht-modelliert p48g/abs2/z6: Aufgabe Begleitung von Schulentwicklungsprozessen; Inhaltsliste (Folge für die Stundenzahl bei § 48n Abs 5)
@nicht-modelliert p48g/abs3: Assistenz wirkt mit; ohne Zahl
@nicht-modelliert p48h/abs1: Schriftliche Festlegung der Aufgaben je Studienjahr durch den Rektor; Verfahren
@nicht-modelliert p48h/abs2/satz1: Lehre bezieht sich auf Lehrveranstaltungen in Studiengängen und Lehrgängen; Begriff
@nicht-modelliert p48h/abs3: Forschung im Rahmen des Ziel- und Leistungsplans; ohne Zahl
@nicht-modelliert p48h/abs7/satz2: Bedachtnahme auf die Zeit für das Doktorat; Ermessen ohne Maßstab
@nicht-modelliert p48h/abs9/satz1: Verordnung über Aufgaben in der Schulentwicklung; nicht gelesen
@nicht-modelliert p48h/abs9/satz2: Verordnung über Qualifikationsanforderungen; nicht gelesen
@nicht-modelliert p48i/abs1/satz2: Aufgaben der Institutsleitung; Inhaltsbeschreibung
@nicht-modelliert p48j/abs3: Bedachtnahme auf Leistungen Dritter und Mehraufwand bei der Entscheidung nach Abs 2; Maßstab ohne Zahl
@nicht-modelliert p48k/abs1/satz2: Bedachtnahme auf Aufgaben und Interessen bei der Einteilung; Maßstab ohne Zahl
@nicht-modelliert p48m/abs1: Art und Umfang der Mitarbeit sind in der Veröffentlichung zu bezeichnen; Pflicht ohne Bedingung und Zahl
@nicht-modelliert p48m/abs2/satz1: Recht auf selbstständige Veröffentlichung eigener Arbeiten; Recht ohne Bedingung
@nicht-modelliert p48m/abs2/satz2: Nennung als Mitautorin oder Mitautor bei eigenem Beitrag; Pflicht ohne Zahl
@nicht-modelliert p48n/abs2/satz1: Einleitung zu Z 1 bis 5
@nicht-modelliert p48n/abs2/z1: Mitarbeitergespräch: als Vorgesetzte kommen auch Institutsleitung und Rektorat in Betracht; Zuständigkeit
@nicht-modelliert p48n/abs2/z5: Sabbatical mit den Maßgaben des § 91d (§§ 20a, 20b VBG); gehört zu anderen Paketen
@nicht-modelliert p48n/abs3: § 83 Abs 3 VBG (Lehrervermittlungs- und Austauschprogramm) gilt; anderes Paket
@nicht-modelliert p48n/abs5a/satz2: Anmerkung zum Außerkrafttreten des Abs 6; kein Normgehalt
-/

end AustrianLawLean.VBG.Hochschullehrpersonen
