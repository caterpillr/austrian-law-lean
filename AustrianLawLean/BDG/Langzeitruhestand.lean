import AustrianLawLean.BDG.Ruhestand
import AustrianLawLean.BDG.Laufbahn

/-!
# Bundesbeamte: Ruhestand nach langer Dienstzeit und altes Ruhestandsrecht (§§ 236a, 236b, 236d BDG 1979)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979),
Gesetzesnummer `10008470`: § 236a (`NOR12111524`), § 236b (`NOR40206393`), § 236d (`NOR40220046`).
Personenkreis: Beamtinnen und Beamte des Bundes (§ 1 BDG). Für Vertragsbedienstete, Landes- und Gemeindebeamte und
Richterinnen und Richter gilt das nicht. Eine Dienstrechts-Novelle vom Dezember 2026, die diese Paragrafen ändert, wurde
in den BGBl. I Nr. 104 bis 151/2026 (Titel) nicht gefunden.

Zitate:
* **§ 236d Abs 1 BDG:** „Nach dem 31. Dezember 1953 geborene Beamtinnen und Beamte können durch schriftliche Erklärung, aus dem Dienststand
  ausscheiden zu wollen, ihre Versetzung in den Ruhestand frühestens mit Ablauf des Monats bewirken, in dem sie das 62. Lebensjahr vollenden,
  wenn sie zum Zeitpunkt der Wirksamkeit der Versetzung in den Ruhestand eine beitragsgedeckte Gesamtdienstzeit von 42 Jahren aufweisen.
  § 15b Abs. 4 bis 6 ist sinngemäß anzuwenden.“
* **§ 236d Abs 2 Z 4 BDG:** „Zeiten der Kindererziehung im Sinne der §§ 8 Abs. 1 Z 2 lit. g bzw. 227a ASVG, soweit sich diese Zeiten nicht mit
  Zeiten nach Z 1 bis 3 und 5 decken, bis zum Höchstausmaß von 60 Monaten; dieses Höchstausmaß verkürzt sich um beitragsfrei zur
  ruhegenussfähigen Bundesdienstzeit zählende Zeiten einer Karenz nach dem MSchG oder dem VKG oder entsprechenden Bestimmungen,“
* **§ 236d Abs 4 BDG:** „Beamtinnen und Beamte des Dienststandes können eine bescheidmäßige Feststellung ihrer beitragsgedeckten
  Gesamtdienstzeit zu dem dem Einlangen des Antrags folgenden Monatsletzten beantragen. Dieses Antragsrecht wird mit Rechtskraft der
  Feststellung konsumiert.“
* **§ 236a Abs 2 BDG:** „Der Beamte des Ruhestandes kann aus dienstlichen Gründen durch Ernennung wieder in den Dienststand aufgenommen
  werden, wenn er 1. im Fall des § 14 Abs. 1 Z 2 in der bis zum Ablauf des 31. Dezember 1995 geltenden Fassung oder 2. im Fall des § 207
  in der bis zum Ablauf des 31. August 1996 geltenden Fassung seine Dienstfähigkeit wieder erlangt hat. Ein Ansuchen des Beamten ist nicht
  erforderlich. § 16 Abs. 2 und 3 ist anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Rechtssätze des VwGH zu § 236b (RIS, CC BY 4.0; von 59 Treffern die neuesten gelesen, Entscheidungstexte nicht):
* **Ra 2025/12/0048 (2. April 2026):** Die Ungleichbehandlung des Jahrgangs 1954 gegenüber 1953 braucht nach Art 6 Abs 1
  RL 2000/78/EG eine eigene sachliche Rechtfertigung; dass sie unionsrechtswidrig ist, hat der VwGH nicht ausgesprochen.
* **Ra 2021/12/0002 (28. April 2022):** Fehlt die Rechtfertigung (dort Jahrgang 1955), ist die Erklärung nach § 15 in
  Verbindung mit § 236b wirksam. `langzeitRuhestand` bildet nur den Gesetzeswortlaut ab und prüft das nicht.
* **Ra 2023/12/0050 (21. November 2024):** Eine Versetzung nach § 236d wird nicht nachträglich auf § 236b umgestellt.

## Befunde

* **Der Jahrgang vor 1954 ist nicht mehr im Dienst (`bdg_jahrgang_1953_im_ruhestand`):** Wer am 31. Dezember 1953 oder früher geboren ist, tritt nach § 13
  Abs 1 mit höchstens fünf Jahren Aufschub spätestens mit Ablauf des Jahres 2023 in den Ruhestand. § 236b wirkt deshalb nur mehr über die
  Rückerstattung (Abs 7).
* **42 beitragsgedeckte Jahre (`bdg_langzeit_braucht_504_monate`):** Der Ruhestand ist ab 62 möglich; 503 Monate genügen nicht. Zur beitragsgedeckten Zeit
  zählen nur die Zeiten des Abs 2; Kindererziehung höchstens 60 Monate, weniger beitragsfreie Karenz.

**Annahmen und Lesarten:**
* Die Zeiten der Eingabe sind nicht doppelt gezählt (Abs 2 Schlussteil); die Zahl der Monate ist die zum Zeitpunkt der Wirksamkeit.
* § 15b Abs 4 Satz 3 (sechs Monate bei nicht festgestellten Schwerarbeitsmonaten) wird wie bei § 15c nicht angewendet: Es gibt hier keine
  Feststellung von Schwerarbeitsmonaten (sinngemäß, **Lesart**).
* Die Zwölf-Monats-Grenze der Erklärung rechnet wie in `BDG.Ruhestand` nach Monaten.

**Mutation:** Zwei Mutanten von `rueckerstattung` (`< 1954` zu `≤ 1954` oder `< 1955`) sind gleichwertig, weil der Jahrgang 1954 vorher abgefangen ist. `bdg_jahrgang_1953_im_ruhestand` bricht bei keinem Mutanten dieses Moduls: Er prüft `BDG.Ruhestand`. Alle übrigen Mutanten sind getötet.

## Nicht modelliert

@nicht-modelliert p236a/abs1: verbraucht: Verfahren, die vor Ende 1995 eingeleitet wurden, sind abgeschlossen; kein Fall mehr
@nicht-modelliert p236b/abs1: verbraucht: nur vor 1954 Geborene; diese sind seit spätestens Ende 2023 im Ruhestand (`bdg_jahrgang_1953_im_ruhestand`)
@nicht-modelliert p236b/abs2: Zurechnung der Zeiten für Abs 1, verbraucht mit Abs 1
@nicht-modelliert p236b/abs3: verbraucht: Nachkauf nur für Beamtinnen und Beamte des Dienststandes mit Geburt vor 1954
@nicht-modelliert p236b/abs4: Höhe des Nachkaufbeitrags, verbraucht mit Abs 3
@nicht-modelliert p236b/abs5: verbraucht: Nachzahlung für vor 1954 Geborene des Dienststandes mit Bezug auf Abs 1
@nicht-modelliert p236b/abs6: verbraucht: Feststellung für den Dienststand vor 1954 Geborener
@nicht-modelliert p236b/abs7/satz2: Aufwertung mit den Faktoren der §§ 108 Abs 4 und 108c ASVG; die Faktoren stehen in Verordnungen und sind hier nicht erfasst
@nicht-modelliert p236b/abs8: verbraucht: Hinweis im Bescheid nur für vor 1954 Geborene
@nicht-modelliert p236d/abs2/z1: Begriff der ruhegenussfähigen Bundesdienstzeit nach § 6 Abs 2 PG 1965, als Eingabe in Monaten
@nicht-modelliert p236d/abs3/satz4: Beweislast und Glaubhaftmachung der entfertigten Monate, Verfahrensfrage
@nicht-modelliert p236d/abs5/satz2: Aufwertung mit den Faktoren der §§ 108 Abs 4 und 108c ASVG; die Faktoren stehen in Verordnungen und sind hier nicht erfasst

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 236a, 236b, 236d BDG (Ruhestand nach langer Dienstzeit, Nachkauf, Rückerstattung, Wiederaufnahme) | `bdg_jahrgang_1953_im_ruhestand`, `bdg_langzeit_braucht_504_monate`, `bdg_kindererziehung_hoechstens_sechzig`, `bdg_rueckerstattung_jahrgaenge`

namespace AustrianLawLean.BDG.Langzeitruhestand

open Grundlagen
open Grundlagen.Wertung
open Grundlagen.Datum
open AustrianLawLean.BDG.Ruhestand

/-- Zeiten nach § 236d Abs 2 in Monaten, ohne Doppelzählung. -/
structure Zeiten where
  /-- Z 1: ruhegenussfähige Bundesdienstzeit (Teilbeschäftigung voll gezählt). -/
  bundesdienst : Nat
  /-- Z 2 und 2a: angerechnete Zeiten einer Erwerbstätigkeit mit Überweisungsbetrag von mindestens 7 % oder besonderem Pensionsbeitrag. -/
  erwerbstaetigkeit : Nat
  /-- Z 3: Präsenz- oder Zivildienst. -/
  praesenzZivil : Nat
  /-- Z 4: Kindererziehung, soweit nicht mit Z 1 bis 3 oder 5 gedeckt. -/
  kindererziehung : Nat
  /-- Z 4: beitragsfrei zur Bundesdienstzeit zählende Karenz (MSchG, VKG), verkürzt das Höchstausmaß. -/
  beitragsfreieKarenz : Nat
  /-- Z 5: Zeiten mit Anspruch auf Wochengeld. -/
  wochengeld : Nat
  /-- Z 6: nachgekaufte Zeiten, ohne Schul- und Studienzeiten und ohne Zeiten vor dem 18. Lebensjahr. -/
  nachgekauft : Nat
  /-- Abs 3 Satz 5: nachgezahlte entfertigte Zeiten, die als Ruhegenussvordienstzeit anzurechnen gewesen wären. -/
  entfertigtAnrechenbar : Nat
  deriving DecidableEq, Repr

/-- § 236d Abs 2 Z 4: Die zählenden Monate der Kindererziehung: höchstens 60, weniger die beitragsfreie Karenz.
    @key p236d/abs2/z4 -/
def kindererziehungZaehlt (monate beitragsfreieKarenz : Nat) : Nat := min monate (60 - beitragsfreieKarenz)

/-- § 236d Abs 2: die beitragsgedeckte Gesamtdienstzeit in Monaten.

    @key p236d/abs2/satz1, p236d/abs2/z2, p236d/abs2/z2a, p236d/abs2/z3, p236d/abs2/z5, p236d/abs2/z6, p236d/abs2/s1, p236d/abs3/satz5 -/
def beitragsgedeckt (z : Zeiten) : Nat :=
  z.bundesdienst + z.erwerbstaetigkeit + z.praesenzZivil + kindererziehungZaehlt z.kindererziehung z.beitragsfreieKarenz +
    z.wochengeld + z.nachgekauft + z.entfertigtAnrechenbar

/-- Ergebnis der Prüfung einer Erklärung nach § 236d. -/
inductive Ergebnis where
  /-- Wirksam mit Ablauf dieses Monats (Monatsindex). -/
  | wirksam (monatsindex : Nat)
  /-- Das 62. Lebensjahr ist zum Wirksamkeitsmonat noch nicht vollendet. -/
  | alterNochNichtErreicht
  /-- Es fehlen Monate an beitragsgedeckter Zeit. -/
  | dienstzeitFehlt (fehlend : Nat)
  /-- Mehr als zwölf Monate vor dem Wirksamkeitstermin abgegeben. -/
  | erklaerungZuFrueh
  /-- Vor dem 1. Jänner 1954 geboren: § 236d gilt nicht; § 236b ist verbraucht, das Ergebnis bleibt offen. -/
  | nichtNachDieserBestimmung
  deriving DecidableEq, Repr

/-- § 236d Abs 1: Versetzung in den Ruhestand durch Erklärung nach 42 beitragsgedeckten Jahren, frühestens mit Ablauf des
    Monats der Vollendung des 62. Lebensjahres. `abgabe` und `gewuenscht` sind Monatsindizes; § 15b Abs 4 bis 6 gilt sinngemäß
    (`BDG.Ruhestand.wirksamMonat`, `widerrufWirksam`, `wirksamTrotzSuspendierung`).

    @key p236d/abs1/satz1, p236d/abs1/satz2 -/
def langzeitRuhestand (geburt : Datum) (z : Zeiten) (abgabe : Nat) (gewuenscht : Option Nat) : Ergebnis :=
  let w := wirksamMonat abgabe gewuenscht true
  if lt geburt ⟨1954, 1, 1⟩ then .nichtNachDieserBestimmung
  else if 12 < w - abgabe then .erklaerungZuFrueh
  else if w < fruehestensMonat geburt 62 then .alterNochNichtErreicht
  else if beitragsgedeckt z < 504 then .dienstzeitFehlt (504 - beitragsgedeckt z)
  else .wirksam w

/-- § 236d Abs 4 und Abs 3 Satz 1: Können Feststellung oder Nachzahlung beantragt werden? Nur Beamtinnen und Beamte des Dienststandes;
    nach rechtskräftiger Feststellung ist das Antragsrecht zur Feststellung verbraucht.

    @key p236d/abs4/satz1, p236d/abs4/satz2 -/
def feststellungBeantragbar (dienststand rechtskraeftigFestgestellt : Bool) : Bool := dienststand && !rechtskraeftigFestgestellt

/-- § 236d Abs 4 Satz 1: Stichtag der Feststellung: der Monatsletzte, der dem Einlangen folgt. Langt der Antrag an einem
    Monatsletzten ein, ist nach dem Wortlaut offen, ob dieser oder der nächste gemeint ist. -/
def feststellungsStichtag (einlangen : Datum) : Option Datum :=
  if lt einlangen (monatsletzter einlangen) then some (monatsletzter einlangen) else none

/-- § 236d Abs 3 Sätze 1 bis 3: Der Nachzahlungsbetrag in Cent für entfertigte Zeiten: je Monat der Erstattungsbetrag, je Resttag
    ein Dreißigstel, vervielfacht mit dem auf drei Kommastellen gerundeten Faktor (in Tausendstel). Nur für den Dienststand auf
    Antrag; sonst `none`.

    @key p236d/abs3/satz1, p236d/abs3/satz2, p236d/abs3/satz3 -/
def nachzahlung (dienststand antrag : Bool) (monatsbetrag monate resttage faktorTausendstel : Nat) : Option Rat :=
  if dienststand && antrag then
    some (((monatsbetrag * (monate * 30 + resttage) * faktorTausendstel : Nat) : Rat) / 30000)
  else none

/-- Wie die besonderen Pensionsbeiträge für Schul- und Studienzeiten (alte Fassung vor dem Budgetbegleitgesetz 2011) zurückkommen. -/
inductive Rueckerstattung where
  /-- Geburtsjahrgang 1954: ohne Antrag. -/
  | vonAmtsWegen
  /-- Vor 1954 geboren: auf Antrag im beantragten Ausmaß. -/
  | aufAntrag
  /-- Kein Antrag gestellt: kein Anlass. -/
  | nochKeinAntrag
  /-- Nichts entrichtet. -/
  | keine
  /-- Jahrgänge ab 1955 nennen beide Absätze nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 236b Abs 7 Satz 1 und § 236d Abs 5 Satz 1: Rückerstattung, ohne Frist im Text.

    @key p236b/abs7/satz1, p236d/abs5/satz1 -/
def rueckerstattung (geburtsjahr : Nat) (beitraegeEntrichtet antrag : Bool) : Rueckerstattung :=
  if !beitraegeEntrichtet then .keine
  else if geburtsjahr == 1954 then .vonAmtsWegen
  else if geburtsjahr < 1954 then (if antrag then .aufAntrag else .nochKeinAntrag)
  else .offen

/-- § 236b Abs 7: Von Amts wegen nur der Jahrgang 1954; ab 1955 sagt der Satz nichts. -/
example : rueckerstattung 1954 true false = .vonAmtsWegen ∧ rueckerstattung 1955 true true = .offen := by decide

/-- § 236a Abs 2: Wiederaufnahme aus dem Ruhestand nach § 14 Abs 1 Z 2 (bis Ende 1995) oder § 207 (bis 31. August 1996).
    `altfall` besagt, dass der Ruhestand so eingetreten ist; sonst sagt die Bestimmung nichts (`.offen`). § 16 Abs 2 und 3 gelten.

    @key p236a/abs2/satz1, p236a/abs2/z1, p236a/abs2/z2, p236a/abs2/s1/satz1, p236a/abs2/s1/satz2, p236a/abs2/s1/satz3 -/
def wiederaufnahmeAltfall (altfall : Bool) (geburt tag : Datum) (dienstfaehigWieder : Bool)
    (fuenfJahreWahrscheinlich dienstlicheGruende : Wertung) : Wertung :=
  if altfall then
    AustrianLawLean.BDG.Laufbahn.wiederaufnahmeZulaessig geburt tag true dienstfaehigWieder fuenfJahreWahrscheinlich dienstlicheGruende
  else .offen

/-- Befund: Wer vor 1954 geboren ist, war auch mit fünf Jahren Aufschub spätestens Ende 2023 nicht mehr im Dienststand. -/
theorem bdg_jahrgang_1953_im_ruhestand :
    letzterDiensttag ⟨1953, 12, 31⟩ 60 = ⟨2023, 12, 31⟩ ∧ status ⟨1953, 12, 31⟩ 60 ⟨2027, 1, 1⟩ = .ruhestand := by
  decide

/-- Beispiele: 62 Jahre (Geburt 15. 6. 1965, Vollendung im Juni 2027), 504 Monate; ein Monat weniger fehlt; vor dem Alter, mehr
    als zwölf Monate vorher und Jahrgang 1953 andere Ausgänge. -/
theorem bdg_langzeit_braucht_504_monate :
    let z : Zeiten := ⟨420, 60, 6, 18, 0, 0, 0, 0⟩
    let maerz := monatsindex ⟨2027, 3, 1⟩
    langzeitRuhestand ⟨1965, 6, 15⟩ z maerz none = .wirksam (monatsindex ⟨2027, 6, 1⟩) ∧
    langzeitRuhestand ⟨1965, 6, 15⟩ { z with bundesdienst := 419 } maerz none = .dienstzeitFehlt 1 ∧
    langzeitRuhestand ⟨1965, 6, 15⟩ z (monatsindex ⟨2027, 2, 1⟩) none = .alterNochNichtErreicht ∧
    langzeitRuhestand ⟨1965, 6, 15⟩ z maerz (some (monatsindex ⟨2028, 3, 1⟩)) = .wirksam (monatsindex ⟨2028, 3, 1⟩) ∧
    langzeitRuhestand ⟨1965, 6, 15⟩ z maerz (some (monatsindex ⟨2028, 4, 1⟩)) = .erklaerungZuFrueh ∧
    langzeitRuhestand ⟨1953, 12, 31⟩ z maerz none = .nichtNachDieserBestimmung ∧
    langzeitRuhestand ⟨1954, 1, 1⟩ z maerz none = .wirksam (monatsindex ⟨2027, 6, 1⟩) := by
  decide

/-- Beispiele zur Zeitrechnung: 60 Monate Höchstausmaß, bei 10 Monaten beitragsfreier Karenz 50. -/
theorem bdg_kindererziehung_hoechstens_sechzig :
    kindererziehungZaehlt 72 0 = 60 ∧ kindererziehungZaehlt 72 10 = 50 ∧ kindererziehungZaehlt 24 10 = 24 ∧
    kindererziehungZaehlt 72 61 = 0 ∧
    beitragsgedeckt ⟨300, 40, 8, 72, 10, 4, 12, 5⟩ = 419 := by
  decide

/-- Rückerstattung je Jahrgang. -/
theorem bdg_rueckerstattung_jahrgaenge :
    rueckerstattung 1954 true false = .vonAmtsWegen ∧ rueckerstattung 1953 true true = .aufAntrag ∧
    rueckerstattung 1953 true false = .nochKeinAntrag ∧ rueckerstattung 1955 true true = .offen ∧
    rueckerstattung 1954 false true = .keine := by
  decide

/-- Feststellung und Stichtag. -/
example : feststellungBeantragbar true false = true ∧ feststellungBeantragbar true true = false ∧
    feststellungBeantragbar false false = false ∧
    feststellungsStichtag ⟨2027, 3, 10⟩ = some ⟨2027, 3, 31⟩ ∧ feststellungsStichtag ⟨2027, 3, 31⟩ = none := by
  decide

/-- Nachzahlung: 3 000 Cent je Monat, 2 Monate und 15 Tage, Faktor 1,234: 9 255 Cent. -/
example : nachzahlung true true 3000 2 15 1234 = some 9255 ∧ nachzahlung false true 3000 2 15 1234 = none ∧
    nachzahlung true false 3000 2 15 1234 = none := by decide +kernel

/-- Wiederaufnahme nach altem Recht: Geburt 10. Mai 1967. -/
example :
    wiederaufnahmeAltfall true ⟨1967, 5, 10⟩ ⟨2027, 5, 9⟩ true .ja .ja = .ja ∧
    wiederaufnahmeAltfall true ⟨1967, 5, 10⟩ ⟨2027, 5, 10⟩ true .ja .ja = .nein ∧
    wiederaufnahmeAltfall true ⟨1967, 5, 10⟩ ⟨2027, 5, 9⟩ false .ja .ja = .nein ∧
    wiederaufnahmeAltfall false ⟨1967, 5, 10⟩ ⟨2027, 5, 9⟩ true .ja .ja = .offen := by
  decide

end AustrianLawLean.BDG.Langzeitruhestand
