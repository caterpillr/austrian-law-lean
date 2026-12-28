import AustrianLawLean.HebG.Pflichten

/-!
# Entziehung, Dokumentation, Anzeige, Fortbildung und Haftpflicht der MTD-Berufe (§§ 31, 34, 37, 38, 40 MTD-Gesetz 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Bundesgesetz über die gehobenen medizinisch-therapeutisch-diagnostischen
Gesundheitsberufe (MTD-Gesetz 2024), BGBl. I Nr. 100/2024, Gesetzesnummer `20012653`. Dokumentnummern: § 31 (`NOR40264036`), § 34
(`NOR40264039`), § 37 (`NOR40264042`), § 38 (`NOR40264043`), § 40 (`NOR40264045`), § 59 (`NOR40264064`).

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 31 Abs 1 MTD-Gesetz 2024:** „die Berechtigung zur Ausübung des MTD-Berufs zu entziehen, wenn eine der in § 27 genannten
  Voraussetzungen bereits anfänglich nicht gegeben war oder nachträglich weggefallen ist.“
* **§ 34 Abs 3 MTD-Gesetz 2024:** „Bei freiberuflicher Berufsausübung sowie nach deren Beendigung sind die Aufzeichnungen sowie die
  sonstigen der Dokumentation dienlichen Unterlagen zehn Jahre aufzubewahren. Nach Ende der Aufbewahrungspflicht ist die Dokumentation
  unwiederbringlich zu vernichten.“
* **§ 37 Abs 2 Z 2 MTD-Gesetz 2024:** „die Anzeige im konkreten Fall die berufliche Tätigkeit beeinträchtigen würde, deren Wirksamkeit
  eines persönlichen Vertrauensverhältnisses bedarf, sofern nicht eine unmittelbare Gefahr für diese oder eine andere Person besteht,
  oder“
* **§ 38 Abs 1 MTD-Gesetz 2024:** „innerhalb von jeweils fünf Jahren Fortbildungen im Ausmaß von mindestens 60 Stunden zu besuchen.“
* **§ 40 Abs 2 Z 1 MTD-Gesetz 2024:** „die Mindestversicherungssumme hat für jeden Versicherungsfall zur Deckung der aus der
  Berufsausübung entstehenden Schadenersatzansprüche vierhunderttausend Euro zu betragen. Eine Haftungshöchstgrenze darf pro
  einjähriger Versicherungsperiode das Dreifache der Mindestversicherungssumme nicht unterschreiten,“
* **§ 59 Abs 5 MTD-Gesetz 2024:** „haben bis längstens 31. Dezember 2024 eine Berufshaftpflichtversicherung gemäß § 40
  abzuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Das Gesetz gilt seit 1. September 2024 (§ 60 Abs 1; §§ 31, 34, 37, 38, 40 gehören nicht zu den erst ab 1. September 2025 geltenden
Bestimmungen des Abs 2). Die Funktionen mit Datum oder mit der Endung `Am` (Antwort für einen Stichtag) geben für frühere Tage `none`; die übrigen
formulieren nur die Regel der gelesenen Fassung. Das MTD-Gesetz 1992 ist nicht gelesen.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 beim OGH (Justiz) und beim VwGH (‚MTDG 2024 §31‘, ‚§37‘, ‚§38‘), siehe den Prüfbericht; keine
Entscheidung ist eingearbeitet.

## Nicht modelliert

* § 32, § 33 stehen in `MTDG/Notfall.lean` (Abs 3 und Abs 2). §§ 27 bis 30, 35 und 36 stehen in `MTDG/Ausuebung.lean`.
* § 31 Abs 2 bis 5 (Benachrichtigungen; Wiedererteilung, wenn keine Bedenken mehr bestehen).
* § 34 Abs 1, 2 und 4 (Inhalt, Einsicht, Vernichtung durch Rechtsnachfolger) und Abs 3 Satz 3 (Weiterführung durch Nachfolger).
* § 40 Abs 3 bis 5 (Meldung des Versicherers, Direktanspruch), § 41 bis § 43, § 48, § 51, § 54 bis § 56. § 39 steht in
  `MTDG/Ausuebung.lean`, §§ 44 bis 53 teils in `MTDG/Anerkennung.lean` und `MTDG/Dienstleistung.lean`.

* @nicht-modelliert 20012653/p31/abs2: Benachrichtigung der Gesundheit Österreich GmbH.
* @nicht-modelliert 20012653/p31/abs3: Wiedererteilung, wenn keine Bedenken mehr bestehen: Prognose ohne Frist.
* @nicht-modelliert 20012653/p31/abs4: Verständigungen der Staatsanwaltschaften und Strafgerichte.
* @nicht-modelliert 20012653/p31/abs5: Verständigungen der Gerichte.
* @nicht-modelliert 20012653/p34/abs1: Dokumentationspflicht ohne Inhaltsregel.
* @nicht-modelliert 20012653/p34/abs2: Einsicht und erste Kopie unentgeltlich.
* @nicht-modelliert 20012653/p34/abs4: Vernichtung durch Rechtsnachfolger.
* @nicht-modelliert 20012653/p38/abs2: Bestätigung über Dauer und Inhalt.
* @nicht-modelliert 20012653/p40/abs3: Meldepflicht der Versicherer.
* @nicht-modelliert 20012653/p40/abs4: Nachweis auf Verlangen.
* @nicht-modelliert 20012653/p40/abs5: Direktanspruch gegen den Versicherer.
* @nicht-modelliert 20012653/p59/abs1: Fortbestand alter Berufsberechtigungen.
* @nicht-modelliert 20012653/p59/abs2: Fortbestand alter Bescheide.
* @nicht-modelliert 20012653/p59/abs3: Anhängige Verfahren.
* @nicht-modelliert 20012653/p59/abs4: Mehr als zwei Berufssitze im Bestand.
* § 59 Abs 6 (alte Sonderausbildungen) steht in `MTDG/Kompetenzen.lean`.

* @nicht-modelliert 20012653/p34/abs3/satz3: Weiterführung der Dokumentation durch eine weiterbetreuende Person mit Zustimmung.
* § 27 Abs 2 (nicht vertrauenswürdig nach Vorsatzverurteilung zu mehr als einem Jahr mit Rückfallbefürchtung): im Modell Teil der
  Wertung `eignungUndVertrauen`.

## Annahmen

Die Zehnjahresfrist des § 34 Abs 3 hat keinen genannten Beginn; er ist eine Eingabe. Am letzten Tag der zehn Jahre
(`Datum.plusJahre 10`) besteht die Pflicht noch (*Lesart*). Geld in Cent.
-/

-- Modultabelle: §§ 31, 34, 37, 38, 40 MTD-Gesetz 2024 | `vertrauen_ohne_gefahr_hebt_auf`, `nie_freiberuflich_keine_versicherung`

namespace AustrianLawLean.MTDG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (Anzeigelage Verdachtsfall abStichtag)

/-! ## § 31: Entziehung -/

/-- § 31 Abs 1 mit § 27 Abs 1 Z 1 bis 5: `ja` = zu entziehen. `v.imRegister` meint das Gesundheitsberuferegister.
@key 20012653/p31/abs1 -/
def zuEntziehen (v : HebG.Pflichten.Voraussetzungen) : Wertung := HebG.Pflichten.zuEntziehen v

/-- MTD-Gesetz und HebG entscheiden die Entziehung gleich (ausgewiesen: gleiche Definition, beide Texte ohne gelindere Maßnahmen). -/
theorem entziehung_wie_hebg (v : HebG.Pflichten.Voraussetzungen) : zuEntziehen v = HebG.Pflichten.zuEntziehen v := rfl

/-! ## § 34 Abs 3: Aufbewahrung und Vernichtung -/

/-- § 34 Abs 3 Satz 1 und 2: muss die Dokumentation am Tag `tag` aufbewahrt werden? Nach dem Ende der Pflicht ist sie zu vernichten
(`some false` heißt: nicht mehr aufzubewahren und zu vernichten). `none`: nicht freiberuflich (auch nicht nach Beendigung) oder Beginn
vor dem 1. September 2024.
@key 20012653/p34/abs3/satz1
@key 20012653/p34/abs3/satz2 -/
def aufbewahren (freiberuflich : Bool) (fristbeginn tag : Datum) : Option Bool :=
  if freiberuflich = false || Datum.lt fristbeginn ⟨2024, 9, 1⟩ then none
  else some (Datum.le tag (fristbeginn.plusJahre 10))

/-- Vernichtet wird erst nach Ablauf: am letzten Tag der zehn Jahre wird noch aufbewahrt, am Tag danach nicht (Beispieldatum). -/
theorem vernichtung_erst_danach :
    aufbewahren true ⟨2025, 3, 1⟩ ⟨2035, 3, 1⟩ = some true ∧ aufbewahren true ⟨2025, 3, 1⟩ ⟨2035, 3, 2⟩ = some false := by
  decide +kernel

example : aufbewahren false ⟨2025, 3, 1⟩ ⟨2030, 1, 1⟩ = none := by decide +kernel
example : aufbewahren true ⟨2024, 8, 31⟩ ⟨2030, 1, 1⟩ = none := by decide +kernel

/-! ## § 37: Anzeigepflicht -/

/-- § 37 Abs 3: die Anzeige kann in Fällen der Z 2 des Abs 1 (Kinder und Jugendliche) unterbleiben.
@key 20012653/p37/abs3 -/
def darfUnterbleiben (l : Anzeigelage) : Wertung := HebG.Pflichten.darfUnterbleiben l

/-- § 37 Abs 1 bis 3: die Pflicht. Wortlaut wie § 6a Abs 1, 3 und 4 HebG, bis auf die Bezeichnung der betreuten Person.
@key 20012653/p37/abs1
@key 20012653/p37/abs2 -/
def anzeigepflicht (l : Anzeigelage) : Wertung := HebG.Pflichten.anzeigepflicht l

/-- Das Vertrauensverhältnis hebt die Pflicht auf, wenn keine unmittelbare Gefahr besteht und sonst kein Ausschlussgrund greift. -/
theorem vertrauen_ohne_gefahr_hebt_auf (l : Anzeigelage) (hv : l.vertrauenBeeintraechtigt = .ja) (hg : l.gefahr = .nein) :
    anzeigepflicht l = .nein := by
  cases ha : l.inBerufsausuebung <;> cases hb : l.begruendet <;> cases hd : darfUnterbleiben l <;> cases hw : (l.volljaehrig && l.entscheidungsfaehig && l.widerspricht) <;>
    cases hm : l.dienstgeberHatAngezeigt <;>
    simp only [anzeigepflicht, HebG.Pflichten.anzeigepflicht, darfUnterbleiben] at * <;>
    simp [ha, hv, hg, hb, hd, hw, hm, Wertung.und, Wertung.oder, Wertung.nicht, Wertung.ofBool]

example : anzeigepflicht { HebG.Pflichten.beispielWille with widerspricht := false, vertrauenBeeintraechtigt := .ja } = .nein := by decide

/-! ## § 38 Abs 1: Fortbildung -/

/-- § 38 Abs 1: mindestens 60 Stunden innerhalb von fünf Jahren. `none`: Zeitraum beginnt vor dem 1. September 2024.
@key 20012653/p38/abs1 -/
def fortbildungErfuellt (fensterBeginn : Datum) (stunden : Nat) : Option Bool :=
  if Datum.lt fensterBeginn ⟨2024, 9, 1⟩ then none else some (decide (60 ≤ stunden))

/-- Die Grenze für jeden Zeitraum ab Geltung. -/
theorem fortbildung_ab_60_stunden (d : Datum) (h : Datum.lt d ⟨2024, 9, 1⟩ = false) (s : Nat) :
    fortbildungErfuellt d s = some (decide (60 ≤ s)) := by
  simp [fortbildungErfuellt, h]

example : fortbildungErfuellt ⟨2025, 1, 1⟩ 60 = some true := by decide +kernel
example : fortbildungErfuellt ⟨2025, 1, 1⟩ 59 = some false := by decide +kernel
example : fortbildungErfuellt ⟨2024, 8, 31⟩ 80 = none := by decide +kernel

/-! ## § 40: Berufshaftpflichtversicherung -/

/-- § 40 Abs 2 Z 1: 400 000 Euro je Versicherungsfall, in Cent. -/
def mindestsummeCent : Nat := 40000000

/-- Versicherungsvertrag: Summe je Fall, Haftungshöchstgrenze je einjähriger Periode (`none` = keine vereinbart) und ein Ausschluss
oder eine zeitliche Begrenzung der Nachhaftung. -/
structure Vertrag where
  summeCent : Nat
  jahresGrenzeCent : Option Nat
  nachhaftungBeschraenkt : Bool

/-- § 40 Abs 2 Z 1 und 2.
@key 20012653/p40/abs2 -/
def vertragGenuegt (v : Vertrag) : Bool :=
  decide (mindestsummeCent ≤ v.summeCent) &&
    (match v.jahresGrenzeCent with | none => true | some g => decide (3 * mindestsummeCent ≤ g)) &&
    !v.nachhaftungBeschraenkt

/-- § 40 Abs 1 mit § 59 Abs 5: muss am Tag `tag` eine Versicherung bestehen? Abzuschließen ist sie vor Aufnahme der freiberuflichen
Berufsausübung und dann „während der Dauer ihrer Berufsberechtigung aufrechtzuerhalten“, also auch, wenn die Person inzwischen nur
noch angestellt arbeitet. `freiberuflichAufgenommen`: die freiberufliche Ausübung ist (vor oder am Tag) aufgenommen worden.
`altbestand`: am 1. September 2024 berechtigt und freiberuflich tätig; dann ist bis längstens 31. Dezember 2024 abzuschließen.
`none`: Tag vor dem 1. September 2024.
@key 20012653/p40/abs1
@key 20012653/p59/abs5 -/
def versicherungspflichtig (freiberuflichAufgenommen berechtigungAufrecht altbestand : Bool) (tag : Datum) : Option Bool :=
  if Datum.lt tag ⟨2024, 9, 1⟩ then none
  else some (freiberuflichAufgenommen && berechtigungAufrecht && (!altbestand || Datum.lt ⟨2024, 12, 31⟩ tag))

/-- Für den Altbestand beginnt die Pflicht erst nach dem 31. Dezember 2024, für neu Beginnende sofort. -/
theorem altbestand_frist :
    versicherungspflichtig true true true ⟨2024, 12, 31⟩ = some false ∧
    versicherungspflichtig true true true ⟨2025, 1, 1⟩ = some true ∧
    versicherungspflichtig true true false ⟨2024, 9, 1⟩ = some true := by
  decide +kernel

/-- Wer nie freiberuflich begonnen hat, ist nach § 40 nicht versicherungspflichtig. -/
theorem nie_freiberuflich_keine_versicherung (b a : Bool) (t : Datum) : versicherungspflichtig false b a t ≠ some true := by
  unfold versicherungspflichtig; split <;> simp

/-- Ohne aufrechte Berufsberechtigung endet die Pflicht. -/
example : versicherungspflichtig true false false ⟨2026, 1, 1⟩ = some false := by decide +kernel

example : vertragGenuegt ⟨40000000, some 120000000, false⟩ = true := by decide
example : vertragGenuegt ⟨39999999, none, false⟩ = false := by decide
example : vertragGenuegt ⟨40000000, some 119999999, false⟩ = false := by decide
example : vertragGenuegt ⟨40000000, none, true⟩ = false := by decide
example : versicherungspflichtig true true false ⟨2024, 8, 31⟩ = none := by decide +kernel

/-! ## Antworten für einen Stichtag (seit 1. September 2024) -/

/-- § 31 Abs 1 am Tag der Entscheidung. -/
def zuEntziehenAm (stichtag : Datum) (v : HebG.Pflichten.Voraussetzungen) : Option Wertung :=
  abStichtag ⟨2024, 9, 1⟩ stichtag (zuEntziehen v)

/-- § 37 Abs 1 bis 3 am Tag des Verdachts. -/
def anzeigepflichtAm (stichtag : Datum) (l : Anzeigelage) : Option Wertung :=
  abStichtag ⟨2024, 9, 1⟩ stichtag (anzeigepflicht l)

/-- § 40 Abs 2: genügt der Vertrag am Tag `stichtag`? -/
def vertragGenuegtAm (stichtag : Datum) (v : Vertrag) : Option Bool :=
  abStichtag ⟨2024, 9, 1⟩ stichtag (vertragGenuegt v)

example : zuEntziehenAm ⟨2024, 8, 31⟩ ⟨.ja, .ja, .ja, .ja, .ja⟩ = none := by decide +kernel
example : anzeigepflichtAm ⟨2024, 8, 31⟩ HebG.Pflichten.beispielWille = none := by decide +kernel
example : anzeigepflichtAm ⟨2024, 9, 1⟩ HebG.Pflichten.beispielWille = some .nein := by decide +kernel
example : vertragGenuegtAm ⟨2024, 8, 31⟩ ⟨40000000, none, false⟩ = none := by decide +kernel

end AustrianLawLean.MTDG.Pflichten
