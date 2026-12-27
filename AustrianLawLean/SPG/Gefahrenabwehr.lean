import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Muss die Polizei einschreiten? (§§ 20, 21, 27, 28a Abs 1, 33 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 20 (`NOR40179865`) in Kraft ab 1. März 2016, § 21 (`NOR40179884`) in Kraft ab 1. Juli 2016,
§ 27 (`NOR12063329`) und § 33 (`NOR12063335`) in Kraft ab 1. Mai 1993, § 28a (`NOR40010886`) in Kraft ab 1. Oktober 2000.

* **Einschreiten:** Die Polizei muss einem gefährlichen Angriff (siehe `SPG.GefaehrlicherAngriff`) sofort ein Ende setzen. Wenn nötig, darf sie dazu befehlen und Zwang anwenden.
* **Was zählt:** Einschreiten darf die Polizei schon, wenn die Beamten das Verhalten vertretbar für einen Angriff halten.
* **Kein allgemeiner Anspruch:** Das Gesetz allein gibt in der Regel kein Recht auf Schutz durch die Polizei. Aus den Grundrechten kann sich eines ergeben.
* **Polizeirecht oder Strafprozess:** Ist nach der Tat ein Verdächtiger bekannt, gilt für die Aufklärung die Strafprozessordnung. Schutz und Vorbeugung nach dem SPG bleiben.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 20, 21, 22, 27, 28a und 33 SPG; die neuesten und die meistzitierten Rechtssätze gelesen.

* **VwGH Ra 2025/01/0020** (`ECLI:AT:VWGH:2026:RA2025010020.L01`): Zum Beenden genügt ein Verhalten, das »zumindest vertretbar als den Tatbestand eines gefährlichen Angriffes erfüllend qualifiziert werden konnte«.
* **VwGH 2008/09/0075** (`ECLI:AT:VWGH:2011:2008090075.X02`): Das SPG begründet »im Allgemeinen ohne weiteres keinen Anspruch auf polizeiliches Einschreiten und auf polizeilichen Schutz«. Aus Grundrechten kann er sich ergeben.
* **VwGH 98/01/0096** (Dokumentnummer `JWR_1998010096_19990308X03`): Wie der Angriff beendet wird, »hängt jeweils von den konkreten Umständen des Einzelfalles ab«.
* **VwGH Ra 2024/01/0037** (`ECLI:AT:VWGH:2025:RA2024010037.L01`): Beim Einschreiten »im Dienste der Strafjustiz«, also bei der Aufklärung der Tat, gelten »ausschließlich die Bestimmungen der StPO«, sobald ein bestimmter Mensch verdächtig ist.
* **VwGH Ra 2024/01/0037** (`ECLI:AT:VWGH:2025:RA2024010037.L02`): Der Erkennungsdienst (§§ 64 bis 80) ist eine der Ausnahmen; dort gilt weiter das SPG.
* **VfGH B1613/99** (Dokumentnummer `JFR_09998787_99B01613_01`): Aus § 27 Abs 1 folgt, dass die Polizei »gezielte Störungen einer gesetzmäßigen Ausübung von Grundrechten an öffentlichen Orten« unterbinden muss.
* **VfGH B1499/00** (Dokumentnummer `JFR_09989075_00B01499_01`), zu §§ 27a und 48a: Ob ein Veranstalter die Auflagen des Veranstaltungsrechts einhält, ist keine Angelegenheit der allgemeinen Sicherheitspolizei. Siehe `SPG.Bewachung`.

## Befunde

* **Irrtum der Polizei** (`spg_einschreiten`): Stellt sich später heraus, dass kein Angriff vorlag, war das Einschreiten trotzdem erlaubt, wenn die Annahme vertretbar war.
* **Schutz einklagen** (`spg_schutzanspruch`): Mit dem SPG allein geht das in der Regel nicht. Weil der VwGH nur „im Allgemeinen“ sagt, antwortet das Modell `offen`.
* **Fingerabdrücke nach der Tat** (`spg_recht_nach_der_tat`): Sie richten sich weiter nach dem SPG, auch wenn der Verdächtige bekannt ist. Zur Aufklärung der Tat gilt sonst die StPO.
* **Schutz nach der Tat** (`spg_recht_nach_der_tat`): Betretungsverbot, Fallkonferenz und Warnung bleiben möglich, auch wenn der Verdächtige bekannt ist.
* **Polizei im Flugzeug** (`spg_flugzeug`): An Bord darf sie nur Angriffe auf Leben, Gesundheit, Freiheit und Eigentum abwehren, und nur auf Ersuchen des Halters oder zur Erfüllung gesetzlicher Aufgaben.

## Auslegung

* **Wer urteilt:** Eingabe ist, ob die Annahme eines Angriffs aus Sicht der Beamten vertretbar war, nicht ob er wirklich stattfand.
* **Pflicht bei vertretbarer Annahme:** § 21 Abs 2 verpflichtet bei einem Angriff. Die Entscheidungen zur vertretbaren Annahme behandeln nur, was die Polizei darf. Dass sie dann auch muss, ist die Lesart des Modells.
* **Reichweite des § 22 Abs 3 Satz 2:** Er folgt auf die Pflicht, die Tat zu klären. Das Modell bezieht ihn daher nur darauf. § 38a Abs 1 und § 22 Abs 2 nennen selbst einen vorangegangenen Angriff als Anhaltspunkt.
* **Aufschub:** Darf die Polizei nach § 23 warten (`SPG.Aufschub`), muss sie den Angriff nicht sofort beenden.
* **Lokal mit Eintritt:** Ein Ort ist nach § 27 Abs 2 öffentlich, wenn er „von einem nicht von vornherein bestimmten Personenkreis betreten werden“ kann. Das Modell zählt daher auch Orte dazu, die jeder gegen Bezahlung betreten darf.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p20: Inhaltsübersicht zum 2. Hauptstück; die Teile sind in `SPG.VorbeugenderSchutz` und `SPG.Fahndung`.
* @nicht-modelliert p21/abs1: siehe `SPG.GefaehrlicherAngriff`; weist den Behörden die Abwehr allgemeiner Gefahren zu.
* @nicht-modelliert p21/abs2a/satz2: Anmerkung des RIS zu einem aufgehobenen Absatz.
* @nicht-modelliert p27/abs1/satz2: Die Polizei muss auf die Grundrechte besonders Bedacht nehmen; siehe `SPG.Verhaeltnismaessigkeit`.
* @nicht-modelliert p28a/abs2, p28a/abs3: siehe `SPG.Verhaeltnismaessigkeit`; allgemeine Regeln für Eingriffe.
* Die besonderen Befugnisse ab § 35 und der Waffengebrauch (siehe `WaffGG.Waffengebrauch`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20, 21, 22 Abs 3, 27, 28a Abs 1, 33 SPG, VwGH Ra 2025/01/0020, 2008/09/0075, 98/01/0096, Ra 2024/01/0037 | `spg_einschreiten`, `spg_schutzanspruch`, `spg_flugzeug`, `spg_recht_nach_der_tat`, `spg_gefahrenerforschung`, `spg_oeffentlicher_ort`

namespace AustrianLawLean.SPG.Gefahrenabwehr

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

structure Einsatz where
  /-- Die Beamten durften das Verhalten vertretbar für einen gefährlichen Angriff halten. -/
  vertretbarAngenommen : Wertung
  /-- Die Polizei darf nach § 23 warten; siehe `SPG.Aufschub.Lage.darfWarten`. -/
  darfWarten : Wertung
  /-- Das gewählte Mittel ist verhältnismäßig; siehe `SPG.Verhaeltnismaessigkeit`. -/
  verhaeltnismaessig : Wertung
  deriving DecidableEq, Repr

/-- § 21 Abs 2 Satz 1: Muss die Polizei den Angriff sofort beenden? Dass dafür die vertretbare Annahme genügt, ist eine Lesart (siehe Auslegung).
    * @key p21/abs2/satz1 -/
def Einsatz.mussBeenden (e : Einsatz) : Wertung := und e.vertretbarAngenommen (nicht e.darfWarten)

/-- § 33: Darf sie das mit Befehl und Zwang tun?
    * @key p33/t1 -/
def Einsatz.darfZwang (e : Einsatz) : Wertung := und e.vertretbarAngenommen e.verhaeltnismaessig

/-- Worauf jemand einen Anspruch auf Schutz stützt. -/
inductive Anspruchsgrund where
  | nurSpg
  /-- Ein Grundrecht, etwa das Recht auf Leben. `gebietetSchutz`: Es verlangt in diesem Fall Schutz durch den Staat. -/
  | grundrecht (gebietetSchutz : Wertung)
  deriving DecidableEq, Repr

/-- VwGH 2008/09/0075: Hat der Betroffene ein Recht darauf, dass die Polizei einschreitet? Das SPG allein gibt es »im Allgemeinen« nicht; Ausnahmen lässt der Rechtssatz zu, daher `offen`. -/
def schutzanspruch : Anspruchsgrund → Wertung
  | .nurSpg => offen
  | .grundrecht gebietetSchutz => gebietetSchutz

inductive Rechtsgut where
  | leben
  | gesundheit
  | freiheit
  | eigentum
  /-- Zum Beispiel die Ehre oder die Umwelt. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 21 Abs 2a: Darf die Polizei den Angriff an Bord eines Zivilflugzeugs abwehren? `ersuchen`: auf begründetes Ersuchen des Halters an Bord. `gesetzlicheAufgabe`: zur Erfüllung gesetzlicher Aufgaben an Bord.
    * @key p21/abs2a/satz1 -/
def anBord (gut : Rechtsgut) (ersuchen gesetzlicheAufgabe voelkerrechtDagegen : Wertung) : Wertung :=
  und (ofBool (gut != .anderes)) (und (oder ersuchen gesetzlicheAufgabe) (nicht voelkerrechtDagegen))

/-- Bestimmungen des SPG, geordnet nach § 22 Abs 3 Satz 2. -/
inductive Bestimmung where
  /-- § 53 Abs 1: wofür Daten verarbeitet werden dürfen. -/
  | datenzwecke
  /-- § 53a Abs 2 bis 4 und 6: Datenverarbeitungen der Behörden. -/
  | datenverarbeitungen
  /-- § 57. -/
  | zentraleInformationssammlung
  /-- §§ 58 und 58a bis 58d. -/
  | loeschungUndEvidenzen
  /-- §§ 64 bis 80, etwa Fingerabdrücke und Fotos. -/
  | erkennungsdienst
  /-- Alle anderen Befugnisse des SPG. -/
  | andere
  deriving DecidableEq, Repr

/-- Wozu die Polizei handelt. -/
inductive Aufgabe where
  /-- Einen laufenden Angriff beenden (§ 21 Abs 2). -/
  | beenden
  /-- Schützen und weiteren Angriffen vorbeugen, etwa Betretungsverbot, Fallkonferenz oder Warnung. -/
  | schuetzenUndVorbeugen
  /-- Nach dem Angriff klären, was geschehen ist und wer es war (§ 22 Abs 3 Satz 1). -/
  | klaeren
  deriving DecidableEq, Repr

/-- § 21 Abs 2 Satz 2, § 22 Abs 3 Satz 2: Gilt für diese Aufgabe noch diese Bestimmung des SPG? Nur die Klärung der Tat geht in die StPO über. `verdaechtigerBekannt`: Ein bestimmter Mensch ist der Tat verdächtig.
    * @key p21/abs2/satz2
    * @key p22/abs3/satz2 -/
def spgGilt (aufgabe : Aufgabe) (verdaechtigerBekannt : Bool) (b : Bestimmung) : Bool :=
  aufgabe != .klaeren || !verdaechtigerBekannt || b != .andere

/-- § 22 Abs 3 Satz 1: Muss die Polizei nach dem Angriff klären, was geschehen ist und wer es war? `noetigGegenWeitere`: Das ist nötig, um weiteren Angriffen vorzubeugen. Die Aufgaben nach der StPO kommen dazu.
    * @key p22/abs3/satz1 -/
def mussKlaeren (angriffVorbei noetigGegenWeitere : Wertung) : Wertung := und angriffVorbei noetigGegenWeitere

/-- § 28a Abs 1: Muss die Polizei der Gefahr nachgehen? `aufgetragen`: Die Abwehr solcher Gefahren ist ihre Aufgabe.
    * @key p28a/abs1 -/
def mussGefahrErforschen (bestimmteTatsachen : Wertung) (aufgetragen : Bool) : Wertung := und bestimmteTatsachen (ofBool aufgetragen)

/-- Wer einen Ort betreten darf. -/
inductive Zugang where
  | jeder
  /-- Jeder, der bezahlt, etwa im Lokal oder Stadion. -/
  | jederGegenEntgelt
  /-- Ein vorher bestimmter Kreis, etwa geladene Gäste oder Bewohner. -/
  | bestimmterKreis
  deriving DecidableEq, Repr

/-- § 27: Muss die Polizei dort die öffentliche Ordnung aufrechterhalten? Nur an öffentlichen Orten.
    * @key p27/abs1/satz1
    * @key p27/abs2 -/
def oeffentlicherOrt : Zugang → Bool
  | .jeder | .jederGegenEntgelt => true
  | .bestimmterKreis => false

/-- Befund: Durfte die Polizei vertretbar einen Angriff annehmen, muss sie ihn beenden und darf dazu verhältnismäßigen Zwang anwenden. Darf sie warten, muss sie nicht sofort eingreifen. -/
theorem spg_einschreiten :
    let e : Einsatz := ⟨ja, nein, ja⟩
    e.mussBeenden = ja ∧ e.darfZwang = ja ∧ { e with darfWarten := ja }.mussBeenden = nein ∧ { e with darfWarten := ja }.darfZwang = ja ∧
    { e with verhaeltnismaessig := nein }.darfZwang = nein ∧ { e with vertretbarAngenommen := nein }.mussBeenden = nein ∧
    { e with vertretbarAngenommen := nein }.darfZwang = nein ∧ { e with darfWarten := offen }.mussBeenden = offen := by
  decide

/-- Befund: Auf das SPG allein lässt sich in der Regel kein Anspruch auf Schutz stützen (`offen`), auf ein Grundrecht schon. -/
theorem spg_schutzanspruch : schutzanspruch .nurSpg = offen ∧ schutzanspruch (.grundrecht ja) = ja ∧ schutzanspruch (.grundrecht offen) = offen := by decide

/-- Befund: An Bord braucht es ein Ersuchen oder eine gesetzliche Aufgabe und eines der vier genannten Rechtsgüter. -/
theorem spg_flugzeug :
    anBord .leben ja nein nein = ja ∧ anBord .eigentum nein ja nein = ja ∧ anBord .gesundheit nein nein nein = nein ∧ anBord .freiheit ja nein ja = nein ∧
    anBord .anderes ja ja nein = nein := by
  decide

/-- Befund: Zum Beenden, Schützen und Vorbeugen gilt das SPG, auch wenn der Verdächtige bekannt ist. Zur Klärung der Tat gelten dann nur noch die aufgezählten Bestimmungen, darunter der Erkennungsdienst. -/
theorem spg_recht_nach_der_tat :
    spgGilt .beenden true .andere = true ∧ spgGilt .schuetzenUndVorbeugen true .andere = true ∧ spgGilt .klaeren false .andere = true ∧ spgGilt .klaeren true .andere = false ∧
    (∀ b, b ≠ .andere → spgGilt .klaeren true b = true) ∧ mussKlaeren ja ja = ja ∧ mussKlaeren ja nein = nein ∧ mussKlaeren nein ja = nein := by
  refine ⟨by decide, by decide, by decide, by decide, ?_, by decide, by decide, by decide⟩
  intro b h; cases b <;> first | rfl | exact absurd rfl h

/-- Bestimmte Tatsachen und die Zuständigkeit braucht es beide. -/
theorem spg_gefahrenerforschung : mussGefahrErforschen ja true = ja ∧ mussGefahrErforschen nein true = nein ∧ mussGefahrErforschen ja false = nein := by decide

/-- Lokal und Stadion sind öffentliche Orte, die private Feier nicht. -/
theorem spg_oeffentlicher_ort : oeffentlicherOrt .jeder = true ∧ oeffentlicherOrt .jederGegenEntgelt = true ∧ oeffentlicherOrt .bestimmterKreis = false := by decide

end AustrianLawLean.SPG.Gefahrenabwehr
