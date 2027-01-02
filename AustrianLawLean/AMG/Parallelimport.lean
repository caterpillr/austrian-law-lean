import AustrianLawLean.AMG.Antrag

/-!
# Parallelimport: Genehmigung, Antrag, Meldung, Anzeige (§ 10c AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 10c (`NOR40153261`).

* **Genehmigung:** Arzneispezialitäten, die einer in Österreich zugelassenen oder registrierten entsprechen, aus dem EWR eingeführt werden und deren Beurteilung ohne Gesundheitsrisiko übernommen werden kann, „dürfen nur in Verkehr gebracht werden, wenn das Bundesamt für Sicherheit im Gesundheitswesen eine Genehmigung für den Vertrieb im Parallelimport erteilt hat“ (§ 10c Abs 1). Die Einordnung rechnet `AMG.Zulassung.parallelimport`.
* **Zentral zugelassen:** Meldung statt Genehmigung, dafür mit deutschsprachiger Kennzeichnung, Gebrauchs- und Fachinformation (Abs 4).
* **Anzeige:** Der Antragsteller muss den Antrag oder die Meldung gleichzeitig dem Inhaber der Zulassung anzeigen (Abs 5).
* **Seit wann:** § 10c in dieser Fassung seit 3. August 2013.

## Rechtsprechung

* **OGH 4 Ob 243/06y, 13. 2. 2007** (RS0121932, ECLI:AT:OGH0002:2007:RS0121932): Die österreichische Zulassung eines Arzneimittels gilt nur für das vom Zulassungswerber vorgesehene Produkt; ein gleiches Produkt ohne österreichische Zulassungsnummer ist nicht zugelassen, sonst wären die Regeln über die vereinfachte Zulassung von Parallelimporten nicht nötig (zu § 11 AMG alter Fassung, heute § 7; nur der Rechtssatz gelesen).
* Zu § 10c wurde über die Norm bei OGH und VwGH abgefragt (1. Jänner 2027): keine Treffer.

## Annahmen

* **Gleichzeitig (Abs 5):** Anzeige am selben Tag wie der Antrag oder die Meldung; eine spätere Anzeige ist nicht gleichzeitig, bei früherer Anzeige bleibt es offen (Lesart).

## Nicht modelliert

* @nicht-modelliert p10c/abs3/z1-13: Inhalt des Antrags, Angaben ohne eigene Rechtsfolge außer der Vollständigkeit; die Erklärung nach Z 12 wirkt über Abs 6.
* @nicht-modelliert p10c/abs3/satz1: Einleitung der Aufzählung.
* @nicht-modelliert p10c/abs4/z1-7: Inhalt der Meldung, Angaben ohne eigene Rechtsfolge.
* @nicht-modelliert p10c/abs4/satz2: Einleitung der Aufzählung der Meldung.
* @nicht-modelliert p10c/abs4/s1: Gebühr an die Agentur nach Unionsrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10c AMG: Genehmigung oder Meldung, Antragsberechtigung, Pflicht zur Anzeige an den Inhaber | `amg_ohne_genehmigung_kein_vertrieb`, `amg_anzeige_beispiele`

namespace AustrianLawLean.AMG.Parallelimport

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

open Zulassung (ParallelimportFall Parallelimport)

/-- § 10c Abs 1 und 4: Darf die Spezialität in Verkehr gebracht werden? `genehmigt`: Genehmigung nach Abs 1 erteilt; `meldungVollstaendigDeutsch`: Bei zentraler Zulassung liegen deutschsprachige Kennzeichnung, Gebrauchs- und Fachinformation vor und die Meldung ist vorher erfolgt. Ist es kein Parallelimport im Sinne des § 10c, sagt der Paragraph nichts.
    * @key p10c/abs1/satz1
    * @key p10c/abs1/z1
    * @key p10c/abs1/z2
    * @key p10c/abs1/z3
    * @key p10c/abs1/s1
    * @key p10c/abs4/satz1 -/
def vertriebErlaubt (f : ParallelimportFall) (genehmigt meldungVollstaendigDeutsch : Bool) : Wertung :=
  match Zulassung.parallelimport f with
  | .genehmigungNoetig => ofBool genehmigt
  | .meldungNoetig => ofBool meldungVollstaendigDeutsch
  | .keinParallelimport => .offen

/-- **Ohne Genehmigung kein Vertrieb:** Wer die drei Merkmale erfüllt und nicht zentral zugelassen ist, darf nur mit Genehmigung vertreiben. -/
theorem amg_ohne_genehmigung_kein_vertrieb :
    vertriebErlaubt ⟨true, true, true, false⟩ false true = .nein ∧ vertriebErlaubt ⟨true, true, true, false⟩ true false = .ja ∧
    vertriebErlaubt ⟨true, true, true, true⟩ true false = .nein ∧ vertriebErlaubt ⟨true, true, true, true⟩ false true = .ja ∧
    vertriebErlaubt ⟨false, true, true, false⟩ true true = .offen := by
  decide

/-- § 10c Abs 2: Wer darf den Antrag stellen? § 9 Abs 1 und § 9a Abs 1 Z 1 gelten sinngemäß.
    * @key p10c/abs2 -/
def antragsberechtigt (a : Antrag.Antragsteller) : Bool := Antrag.antragsberechtigt a

/-- § 10c Abs 5: Wurde die Anzeige an den Inhaber der Zulassung oder Registrierung gleichzeitig erstattet? `einreichung`: Tag des Antrags (Abs 3) oder der Meldung (Abs 4).
    * @key p10c/abs5/satz1
    * @key p10c/abs5/satz2 -/
def anzeigeGleichzeitig (einreichung anzeige : Datum) : Wertung :=
  if anzeige = einreichung then .ja else if Datum.lt einreichung anzeige then .nein else .offen

/-- § 10c Abs 6: Darf bei der Primärverpackung von der Erklärung nach Abs 3 Z 12 abgewichen werden? Nur wenn es aus Gründen der Arzneimittelsicherheit nötig ist und das Bundesamt zustimmt.
    * @key p10c/abs6 -/
def abweichungErlaubt (ausSicherheitNoetig : Wertung) (zustimmungDesBundesamts : Bool) : Wertung := und ausSicherheitNoetig (ofBool zustimmungDesBundesamts)

/-- Anzeige, Abweichung und Berechtigung. -/
theorem amg_anzeige_beispiele :
    anzeigeGleichzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ anzeigeGleichzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧ anzeigeGleichzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧
    abweichungErlaubt .ja true = .ja ∧ abweichungErlaubt .ja false = .nein ∧ abweichungErlaubt .nein true = .nein ∧ abweichungErlaubt .offen true = .offen ∧
    antragsberechtigt ⟨false, true, false, false⟩ = true ∧ antragsberechtigt ⟨false, false, false, false⟩ = false := by
  decide

end AustrianLawLean.AMG.Parallelimport
