import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Tatbestand
import AustrianLawLean.JGG.Strafmuendigkeit
import AustrianLawLean.StGB.AllgemeinerTeil
import AustrianLawLean.StGB.Strafbarkeit

/-!
# Schuld im Finanzstrafrecht (§§ 6 bis 10 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. FinStrG § 6 `NOR40088708`, § 7 `NOR40254858`, § 8 `NOR40173948`, § 9 `NOR40173949`, § 10 `NOR12043041`.

* **§ 6:** „Strafbar ist nur, wer schuldhaft handelt.“
* **§ 7:** „(1) Wer zur Zeit der Tat wegen einer Geisteskrankheit, wegen einer geistigen Behinderung, wegen einer tiefgreifenden Bewußtseinsstörung oder wegen einer anderen schweren, einem dieser Zustände gleichwertigen seelischen Störung
  unfähig ist, das Unrecht seiner Tat einzusehen oder nach dieser Einsicht zu handeln, handelt nicht schuldhaft. (2) Nicht strafbar ist, wer zur Zeit der Tat das 14. Lebensjahr noch nicht vollendet hat. (3) Ist der Täter zur Zeit der Tat
  zwar 14, aber noch nicht 18 Jahre alt, so ist er nicht strafbar, wenn er aus bestimmten Gründen noch nicht reif genug ist, das Unrecht der Tat einzusehen oder nach dieser Einsicht zu handeln.“
* **§ 8 Abs 1 und 3:** im Kopf von `FinStrG/Tatbestand.lean`. **§ 8 Abs 2 Satz 2:** „Fahrlässig handelt auch, wer es für möglich hält, daß er einen solchen Sachverhalt verwirkliche, ihn aber nicht herbeiführen will.“
* **§ 9:** „Dem Täter wird weder Vorsatz noch Fahrlässigkeit zugerechnet, wenn ihm bei einer Tat ein entschuldbarer Irrtum unterlief, der ihn das Vergehen oder das darin liegende Unrecht nicht erkennen ließ; ist der Irrtum unentschuldbar, so
  ist dem Täter grobe Fahrlässigkeit zuzurechnen. Dem Täter wird Fahrlässigkeit auch dann nicht zugerechnet, wenn ihm bei der Tat eine entschuldbare Fehlleistung unterlief.“
* **§ 10:** „Eine Tat ist nicht strafbar, wenn sie durch Notstand (§ 10 StGB) entschuldigt oder, obgleich sie dem Tatbild eines Finanzvergehens entspricht, vom Gesetz geboten oder erlaubt ist.“

## Ältere Fassungen

* **§ 7 Abs 3:** Die Reifeprüfung reichte vom 1. Jänner 1989 bis 25. Juni 2002 (`NOR12049659`) bis zum 19. Geburtstag, davor (`NOR12043038`) und seit 26. Juni 2002 (`NOR40032066`) bis zum 18. In **Abs 1** heißt es seit 22. Juli 2023
  „geistigen Behinderung“, davor „Schwachsinns“; das Modell behandelt beides gleich.
* **§ 8 Abs 3 und § 9:** Grobe Fahrlässigkeit gibt es seit 1. Jänner 2016. Davor (`NOR12043039`, `NOR12043040`) machte der unentschuldbare Irrtum „Fahrlässigkeit“.

## Rechtsprechung

Abfragen am 23. Dezember 2026: ‚FinStrG § 6‘ bis ‚§ 10‘ bei OGH und VwGH, dazu im Volltext ‚entschuldbare Fehlleistung‘ (VwGH 21 Treffer) und ‚§ 7 Abs 3 FinStrG‘ (Justiz 0). Entscheidungen des Bundesfinanzgerichts sind nicht durchsucht.

* **OGH RS0132727:** »Ein Irrtum über den Umfang abgabenrechtlicher Erklärungspflichten betrifft ein normatives Tatbestandsmerkmal und ist als Kehrseite des Tatbildvorsatzes von § 8 Abs 1 FinStrG (nicht etwa von § 9 FinStrG) erfasst«. Wer
  so irrt, hat keinen Vorsatz; die Eingabe `irrtum` ist dann `keiner`, die Schuldform ergibt sich aus § 8.
* **OGH RS0086084:** »ein erst nach Vollendung der Tat gefaßter Vorsatz (dolus superveniens) genügt - auch im Fall nachträglicher Billigung eines zunächst fahrlässig herbeigeführten Erfolges - nicht.«
* **VwGH Ra 2017/15/0059:** Ein nicht entschuldbarer Rechtsirrtum »schließt nach § 9 FinStrG Vorsatz aus und bewirkt lediglich das Vorliegen von (grober) Fahrlässigkeit.« (`unentschuldbarer_irrtum_kein_vorsatz`)
* **OGH RS0086153:** »Ein (angeblicher) Rechtsirrtum ist für den - nur auf den Sachverhalt bezogenen - Vorsatz ohne jeden Belang.« Der Vorsatz nach § 8 bleibt also bestehen; § 9 rechnet ihn nicht zu.
* **VwGH 2005/14/0077:** Der Irrtum nur über die Strafbarkeit ist »finanzstrafrechtlich unbeachtlich«: Eingabe `keiner`.
* **VwGH 99/14/0248:** Dass jemand den Betrieb aufrecht erhalten wollte, ist kein entschuldigender Notstand.
* **OGH RS0103987** (zum JGG): Am 14. Geburtstag ist der Täter noch nicht strafmündig, erst am Tag danach. Zu § 7 FinStrG ist keine eigene Entscheidung gefunden; das Modell zählt gleich, auch beim 18. Geburtstag (**Lesart**: der Wortlaut des
  Abs 2 ist derselbe wie im JGG).

## Befunde

* **Ein unentschuldbarer Irrtum schließt die Abgabenhinterziehung aus, nicht jede Strafe** (`irrtum_folgen_tatbestand`): Seit 2016 bleibt die grob fahrlässige Abgabenverkürzung (§ 34). Bei der Umsatzsteuer-Voranmeldung bleibt nach §§ 33, 34 nichts.
* **Eine entschuldbare Fehlleistung hilft nur bei Fahrlässigkeit** (`fehlleistung_nur_fahrlaessigkeit`), der Vorsatz bleibt.
* **Bewusste Fahrlässigkeit ist kein Vorsatz** (`schuldform_faelle`): Wer die Verkürzung für möglich hält, sich aber nicht damit abfindet, handelt fahrlässig.

**Wortlautfrage:** § 9 rechnet beim unentschuldbaren Irrtum „grobe Fahrlässigkeit“ zu, ohne danach zu fragen, ob der Täter sonst vorsätzlich oder nur leicht fahrlässig handelte. Das Modell nimmt den Text beim Wort (`irrtum_hebt_leichte_an`); eine
Entscheidung zu leichter Fahrlässigkeit mit unentschuldbarem Irrtum ist nicht gefunden.

## Nicht modelliert

* Wann Irrtum oder Fehlleistung entschuldbar sind; Beweis des Vorsatzes; berufstypische Sorgfalt von Steuerberatern.
* Strafmilderung bei verminderter Zurechnungsfähigkeit und die Sonderregeln für Jugendliche (§ 24 FinStrG).
* Taten vor dem 1. Jänner 1976: Die Fassungen davor sind nicht verglichen.
* § 10 Abs 2 Satz 2 StGB (irrtümliche Annahme des Notstands).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 bis 10 FinStrG (Schuld, Alter, Vorsatz und Fahrlässigkeit, Irrtum, Fehlleistung, Notstand), OGH RS0132727, RS0086084, RS0086153, RS0103987, VwGH Ra 2017/15/0059, 2005/14/0077, 99/14/0248 | `alter_grenztage`, `schuldform_faelle`, `zurechnung_fassungen`, `unentschuldbarer_irrtum_kein_vorsatz`, `irrtum_folgen_tatbestand`

namespace AustrianLawLean.FinStrG.Schuld

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open Geltung
open Tatbestand (Schuldform)

/-! ## Alter und Zurechnungsfähigkeit (§ 7) -/

/-- § 7 Abs 3: Bis zu welchem vollendeten Lebensjahr reicht die Reifeprüfung am Tag der Tat? 19 vom 1. Jänner 1989 bis 25. Juni 2002, sonst 18. -/
def reifegrenze (tat : Datum) : Nat := if seit .unter19 tat && !seit .unter18 tat then 19 else 18

/-- § 7 Abs 2 und 3: Schließt das Alter die Strafbarkeit aus? `reifeFehlt`: aus bestimmten Gründen noch nicht reif genug (zählt nur bei Jugendlichen). -/
def alterSchliesstAus (geb tat : Datum) (reifeFehlt : Wertung) : Wertung :=
  if !JGG.Strafmuendigkeit.strafmuendigAmTag geb tat then .ja
  else if !Datum.vollendetNachAblauf geb tat (reifegrenze tat) then reifeFehlt
  else .nein

/-- § 7: Ist der Täter schuldunfähig oder wegen seines Alters nicht strafbar? Abs 1 fragt dasselbe wie § 11 StGB (`StGB.Strafbarkeit.zurechnungsunfaehigW`). -/
def nichtSchuldfaehig (geb tat : Datum) (zustand : StGB.Strafbarkeit.Zustand) (einsichtsunfaehig handlungsunfaehig reifeFehlt : Wertung) : Wertung :=
  Wertung.oder (alterSchliesstAus geb tat reifeFehlt) (StGB.Strafbarkeit.zurechnungsunfaehigW zustand einsichtsunfaehig handlungsunfaehig)

/-- Grenztage: Am 14. Geburtstag ist die Tat noch nicht strafbar, am Tag danach kommt es auf die Reife an, nach dem 18. Geburtstag nicht mehr. Vom 1. Jänner 1989 bis 25. Juni 2002 lag die obere Grenze beim 19. Geburtstag. -/
theorem alter_grenztage :
    alterSchliesstAus ⟨2010, 5, 10⟩ ⟨2024, 5, 10⟩ .nein = .ja ∧ alterSchliesstAus ⟨2010, 5, 10⟩ ⟨2024, 5, 11⟩ .nein = .nein ∧
    alterSchliesstAus ⟨2010, 5, 10⟩ ⟨2024, 5, 11⟩ .ja = .ja ∧ alterSchliesstAus ⟨2010, 5, 10⟩ ⟨2024, 5, 11⟩ .offen = .offen ∧
    alterSchliesstAus ⟨2006, 5, 10⟩ ⟨2024, 5, 10⟩ .ja = .ja ∧ alterSchliesstAus ⟨2006, 5, 10⟩ ⟨2024, 5, 11⟩ .ja = .nein ∧
    alterSchliesstAus ⟨1984, 1, 1⟩ ⟨2002, 6, 25⟩ .ja = .ja ∧ alterSchliesstAus ⟨1984, 1, 1⟩ ⟨2002, 6, 26⟩ .ja = .nein ∧
    alterSchliesstAus ⟨1970, 6, 1⟩ ⟨1988, 12, 31⟩ .ja = .nein ∧ alterSchliesstAus ⟨1970, 6, 1⟩ ⟨1989, 1, 1⟩ .ja = .ja ∧
    alterSchliesstAus ⟨1980, 5, 10⟩ ⟨1999, 5, 10⟩ .ja = .ja ∧ alterSchliesstAus ⟨1980, 5, 10⟩ ⟨1999, 5, 11⟩ .ja = .nein := by
  decide +kernel

/-- **Satz (§ 7 Abs 2):** Wer bei der Tat noch nicht strafmündig ist, ist nie strafbar, was auch immer über Reife und Zustand gilt. -/
theorem unmuendig_nie_schuldfaehig (geb tat : Datum) (h : JGG.Strafmuendigkeit.strafmuendigAmTag geb tat = false) (z : StGB.Strafbarkeit.Zustand) (e u r : Wertung) : nichtSchuldfaehig geb tat z e u r = .ja := by
  unfold nichtSchuldfaehig alterSchliesstAus
  rw [h]
  rfl

/-- Erwachsene: Ohne einen Zustand des Abs 1 schuldfähig, mit Zustand entscheidet die Unfähigkeit. -/
theorem erwachsener_faelle :
    nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .keiner .ja .ja .ja = .nein ∧ nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .geisteskrankheit .ja .nein .nein = .ja ∧
    nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .geisteskrankheit .nein .ja .nein = .ja ∧ nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .geisteskrankheit .nein .nein .nein = .nein ∧
    nichtSchuldfaehig ⟨1980, 1, 1⟩ ⟨2024, 5, 11⟩ .geisteskrankheit .offen .nein .nein = .offen := by
  decide +kernel

/-! ## Vorsatz und Fahrlässigkeit (§ 8) -/

/-- Was der Täter bei der Tat wusste, wollte und an Sorgfalt vermissen ließ. -/
structure InnereTatseite where
  /-- Er hält die Verwirklichung für gewiss. -/
  gewiss : Bool
  /-- Er will den Sachverhalt verwirklichen. -/
  will : Bool
  /-- Er hält die Verwirklichung (ernstlich) für möglich. -/
  fuerMoeglich : Bool
  /-- Er findet sich mit ihr ab. -/
  abgefunden : Bool
  /-- Er lässt die gebotene, ihm mögliche und zumutbare Sorgfalt außer Acht und erkennt deshalb nicht, dass er den Sachverhalt verwirklichen könne. -/
  sorgfaltswidrig : Bool
  /-- Ungewöhnlich und auffallend sorgfaltswidrig, sodass die Verwirklichung geradezu wahrscheinlich vorhersehbar war. -/
  auffallend : Bool
  deriving DecidableEq, Repr

/-- Musterfall: Der Täter wusste und wollte nichts und war sorgfältig. -/
def musterInnen : InnereTatseite := ⟨false, false, false, false, false, false⟩

/-- § 8: Die Schuldform; `none`: weder Vorsatz noch Fahrlässigkeit. Grobe Fahrlässigkeit gibt es seit 1. Jänner 2016, davor ist sie einfache. -/
def schuldform (tat : Datum) (i : InnereTatseite) : Option Schuldform :=
  if i.gewiss then some .wissentlich
  else if i.will || (i.fuerMoeglich && i.abgefunden) then some .vorsatz
  else if i.sorgfaltswidrig && i.auffallend && seit .grobeFahrlaessigkeit2016 tat then some .grobFahrlaessig
  else if i.sorgfaltswidrig || i.fuerMoeglich then some .leichtFahrlaessig
  else none

/-- Jede Stufe des § 8: für möglich halten mit und ohne Abfinden, Wollen, Gewissheit, einfache und auffallende Sorgfaltswidrigkeit vor und seit 2016, nichts davon. -/
theorem schuldform_faelle :
    schuldform ⟨2026, 12, 23⟩ { musterInnen with fuerMoeglich := true, abgefunden := true } = some .vorsatz ∧ schuldform ⟨2026, 12, 23⟩ { musterInnen with fuerMoeglich := true } = some .leichtFahrlaessig ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with will := true } = some .vorsatz ∧ schuldform ⟨2026, 12, 23⟩ { musterInnen with gewiss := true } = some .wissentlich ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with sorgfaltswidrig := true } = some .leichtFahrlaessig ∧
    schuldform ⟨2016, 1, 1⟩ { musterInnen with sorgfaltswidrig := true, auffallend := true } = some .grobFahrlaessig ∧
    schuldform ⟨2015, 12, 31⟩ { musterInnen with sorgfaltswidrig := true, auffallend := true } = some .leichtFahrlaessig ∧
    schuldform ⟨2026, 12, 23⟩ musterInnen = none ∧ schuldform ⟨2026, 12, 23⟩ { musterInnen with abgefunden := true } = none ∧ schuldform ⟨2026, 12, 23⟩ { musterInnen with auffallend := true } = none ∧
    schuldform ⟨2026, 12, 23⟩ { musterInnen with fuerMoeglich := true, abgefunden := true, sorgfaltswidrig := true, auffallend := true } = some .vorsatz := by
  decide +kernel

/-! ## Irrtum und Fehlleistung (§ 9) -/

/-- § 9: Ein Irrtum, der den Täter das Vergehen oder das Unrecht nicht erkennen ließ. -/
inductive Irrtum where
  /-- Kein solcher Irrtum; auch: Irrtum nur über die Strafbarkeit (VwGH 2005/14/0077) oder über Erklärungspflichten (OGH RS0132727, betrifft schon den Vorsatz). -/
  | keiner
  | entschuldbar
  | unentschuldbar
  /-- Es liegt ein Irrtum vor; ob er entschuldbar ist, ist nicht entschieden. -/
  | entschuldbarkeitOffen
  deriving DecidableEq, Repr

/-- Was dem Täter zugerechnet wird. -/
inductive Zurechnung where
  | schuld (s : Schuldform)
  /-- Weder Vorsatz noch Fahrlässigkeit: nicht schuldhaft (§ 6). -/
  | keine
  /-- Hängt von einer nicht entschiedenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Fahrlässigkeit, die § 9 beim unentschuldbaren Irrtum zurechnet: seit 1. Jänner 2016 grobe, davor schlicht Fahrlässigkeit. -/
def irrtumsfahrlaessigkeit (tat : Datum) : Schuldform := if seit .grobeFahrlaessigkeit2016 tat then .grobFahrlaessig else .leichtFahrlaessig

/-- § 9 Satz 2: Eine entschuldbare Fehlleistung schließt Fahrlässigkeit aus, Vorsatz nicht. -/
def mitFehlleistung (s : Schuldform) (fehlleistung : Wertung) : Zurechnung :=
  if s.istVorsatz then .schuld s
  else match fehlleistung with
    | .ja => .keine
    | .nein => .schuld s
    | .offen => .offen

/-- § 9: Was wird dem Täter zugerechnet, der nach § 8 mit der Schuldform `s` handelte? -/
def zurechnung (tat : Datum) (s : Schuldform) (i : Irrtum) (fehlleistung : Wertung) : Zurechnung :=
  match i with
  | .keiner => mitFehlleistung s fehlleistung
  | .entschuldbar => .keine
  | .unentschuldbar => mitFehlleistung (irrtumsfahrlaessigkeit tat) fehlleistung
  | .entschuldbarkeitOffen => if fehlleistung = .ja then .keine else .offen

/-- Irrtum und Fehlleistung in jeder Verbindung, vor und seit 2016. Ist der Irrtum offen, die Fehlleistung aber entschuldbar, steht das Ergebnis fest: Zu Vorsatz führt der Weg nicht mehr. -/
theorem zurechnung_fassungen :
    zurechnung ⟨2016, 1, 1⟩ .vorsatz .unentschuldbar .nein = .schuld .grobFahrlaessig ∧ zurechnung ⟨2015, 12, 31⟩ .vorsatz .unentschuldbar .nein = .schuld .leichtFahrlaessig ∧
    zurechnung ⟨2026, 12, 23⟩ .vorsatz .entschuldbar .nein = .keine ∧ zurechnung ⟨2026, 12, 23⟩ .vorsatz .keiner .nein = .schuld .vorsatz ∧
    zurechnung ⟨2026, 12, 23⟩ .grobFahrlaessig .keiner .ja = .keine ∧ zurechnung ⟨2026, 12, 23⟩ .grobFahrlaessig .keiner .nein = .schuld .grobFahrlaessig ∧
    zurechnung ⟨2026, 12, 23⟩ .grobFahrlaessig .keiner .offen = .offen ∧ zurechnung ⟨2026, 12, 23⟩ .vorsatz .unentschuldbar .ja = .keine ∧
    zurechnung ⟨2026, 12, 23⟩ .vorsatz .entschuldbarkeitOffen .nein = .offen ∧ zurechnung ⟨2026, 12, 23⟩ .vorsatz .entschuldbarkeitOffen .ja = .keine := by
  decide +kernel

/-- **Satz (§ 9 Satz 1, VwGH Ra 2017/15/0059):** Wer in einem beachtlichen Irrtum handelte, dem wird nie Vorsatz zugerechnet, ob der Irrtum entschuldbar war oder nicht. -/
theorem unentschuldbarer_irrtum_kein_vorsatz (tat : Datum) (s s' : Schuldform) (i : Irrtum) (hi : i ≠ .keiner) (f : Wertung) (h : zurechnung tat s i f = .schuld s') : s'.istVorsatz = false := by
  cases i with
  | keiner => exact absurd rfl hi
  | entschuldbar => simp [zurechnung] at h
  | entschuldbarkeitOffen => cases f <;> simp [zurechnung] at h
  | unentschuldbar =>
      cases hs : seit .grobeFahrlaessigkeit2016 tat <;> cases f <;> simp [zurechnung, irrtumsfahrlaessigkeit, mitFehlleistung, hs, Schuldform.istVorsatz] at h <;> subst h <;> rfl

/-- **Satz (§ 9 Satz 2):** Ohne Irrtum bleibt der Vorsatz trotz entschuldbarer Fehlleistung; Fahrlässigkeit entfällt. -/
theorem fehlleistung_nur_fahrlaessigkeit (tat : Datum) (s : Schuldform) : zurechnung tat s .keiner .ja = if s.istVorsatz then .schuld s else .keine := by
  cases s <;> rfl

/-- Die Wortlautfrage des § 9: Auch dem nur leicht Fahrlässigen wird beim unentschuldbaren Irrtum nach dem Text grobe Fahrlässigkeit zugerechnet. -/
theorem irrtum_hebt_leichte_an : zurechnung ⟨2026, 12, 23⟩ .leichtFahrlaessig .unentschuldbar .nein = .schuld .grobFahrlaessig := by
  decide +kernel

/-- **Befund (§ 9 mit §§ 33, 34):** Die Abgabenverkürzung bei der Jahreserklärung ist mit unentschuldbarem Irrtum seit 2016 eine grob fahrlässige Verkürzung; bei der Umsatzsteuer-Voranmeldung
    sind §§ 33 und 34 nicht erfüllt. -/
theorem irrtum_folgen_tatbestand :
    zurechnung ⟨2026, 12, 23⟩ .wissentlich .unentschuldbar .nein = .schuld .grobFahrlaessig ∧
    Tatbestand.ergebnis { schuld := .grobFahrlaessig } = .grobFahrlaessigeVerkuerzung ∧
    Tatbestand.ergebnis { weg := .voranmeldung, schuld := .grobFahrlaessig } = .tatbestandNichtErfuellt .wissentlichkeitFehlt := by
  decide +kernel

/-! ## Notstand, Gebot und Erlaubnis (§ 10) -/

/-- § 10: Ist die Tat nicht strafbar, weil sie durch Notstand (§ 10 StGB) entschuldigt oder vom Gesetz geboten oder erlaubt ist? -/
def nachParagraph10Straflos (n : Option StGB.AllgemeinerTeil.NotstandLage) (gebotenOderErlaubt : Bool) : Bool :=
  n.any StGB.AllgemeinerTeil.entschuldigterNotstand || gebotenOderErlaubt

/-- Notstand mit allen Voraussetzungen, ohne Verhältnismäßigkeit, kein Notstand, gesetzliche Erlaubnis. -/
theorem paragraph10_faelle :
    nachParagraph10Straflos (some ⟨true, true, true, false⟩) false = true ∧ nachParagraph10Straflos (some ⟨true, false, true, false⟩) false = false ∧
    nachParagraph10Straflos none false = false ∧ nachParagraph10Straflos none true = true := by
  decide

end AustrianLawLean.FinStrG.Schuld
