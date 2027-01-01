import AustrianLawLean.ArbVG.Betriebsratsschutz
import AustrianLawLean.ArbVG.Betriebsratsmandat115

/-!
# Landarbeitsgesetz 2021: Kündigungs- und Entlassungsschutz der Betriebsratsmitglieder (§§ 367 bis 369 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 367 (`NOR40232986`), § 368 (`NOR40232987`), § 369 (`NOR40232988`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 367 Abs 1 Satz 1:** „Ein Mitglied des Betriebsrates darf bei sonstiger Rechtsunwirksamkeit nur nach vorheriger Zustimmung des Gerichts gekündigt oder entlassen werden.“
* **§ 367 Abs 3:** „Der sich aus den §§ 367 bis 368 ergebende Schutz beginnt mit dem Zeitpunkt der Annahme der Wahl durch das Betriebsratsmitglied und endet drei Monate nach Erlöschen der Mitgliedschaft zum Betriebsrat, im Falle der dauernden Einstellung des Betriebes mit Ablauf der Tätigkeitsdauer des Betriebsrates.“
* **§ 368 Abs 3:** „Das Gericht darf der Entlassung nicht zustimmen, wenn nach den besonderen Umständen des Falles der Betriebsinhaberin bzw. dem Betriebsinhaber die Weiterbeschäftigung des Betriebsratsmitgliedes zumutbar ist.“

## Rechtsprechung

RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 367 bis 369. VwGH und VfGH nicht abgefragt.

## Annahmen

* Die drei Monate sind eine Schutzdauer, keine Frist für eine Handlung: sie werden kalendermäßig ohne Verschiebung an freien Tagen berechnet; am letzten Tag besteht der Schutz noch (§§ 902 und 903 ABGB).
* Der Tag, an dem die Absicht zu kandidieren offenkundig wird (§ 367 Abs 4 Z 2), ist Eingabe; das Gesetz nennt kein Maß dafür.
* § 367 Abs 4 Z 1 schützt Ersatzmitglieder, die mindestens zwei Wochen ununterbrochen „vertreten haben“. Vor dem Ende der zwei Wochen ist das Ergebnis `offen`, wenn die Vertretung weiter läuft oder später zwei Wochen erreicht.

## Vergleich mit dem ArbVG

Gleich (Wortlaut): § 367 mit § 120, § 368 Abs 1 mit § 121, § 368 Abs 2 bis 4 mit § 122; dort wird `ArbVG.Betriebsratsschutz` verwendet. Abweichend: Die ArbVG-Funktionen zum Schutzende verschieben nach § 33 AVG; das LAG verweist nicht auf das AVG.

## Nicht modelliert

* `@nicht-modelliert 20011524/p367/abs1/satz2: Auftrag an das Gericht, den Schutz des § 362 Abs 3 wahrzunehmen, ohne eigenes Tatbestandsmerkmal`
* `@nicht-modelliert 20011524/p367/abs2: Parteistellung im Verfahren`
* `@nicht-modelliert 20011524/p369/t1/satz1: Verordnungsermächtigung`
* `@nicht-modelliert 20011524/p369/z1: Gegenstand der Verordnung`
* `@nicht-modelliert 20011524/p369/z2: Gegenstand der Verordnung`
* `@nicht-modelliert 20011524/p369/z3: Gegenstand der Verordnung`
* `@nicht-modelliert 20011524/p369/z4: Gegenstand der Verordnung`
* `@nicht-modelliert 20011524/p369/z5: Gegenstand der Verordnung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 367 bis 369 LAG (Besonderer Schutz der Betriebsratsmitglieder, Zustimmung des Gerichts) | `lag_brSchutz_dauer`, `lag_brSchutz_gruende`

namespace AustrianLawLean.LAG.Betriebsratsschutz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG.Betriebsratsschutz (Zustimmung120 Wirkung120 BrEntlassungsgrund GerichtsVoraussetzung Kuendigung121 Entlassung122)

/-- Liegt `tag` im Schutz vom ersten Tag `beginn` bis zum letzten Tag `ende`, beide eingeschlossen? -/
def lag_bisEnde (beginn ende tag : Datum) : Bool := Datum.le beginn tag && Datum.le tag ende

/-- § 367 Abs 3: Besteht der Schutz eines Mitglieds am Tag `tag`? `erloschen`: Tag des Erlöschens der Mitgliedschaft; bei dauernder Einstellung des Betriebes endet er mit Ablauf der Tätigkeitsdauer.
    @key 20011524/p367/abs3 -/
def lag_mitgliedSchutz (annahme : Datum) (erloschen : Option Datum) (dauerndEingestellt : Bool) (ablaufDauer tag : Datum) : Bool :=
  if dauerndEingestellt then lag_bisEnde annahme ablaufDauer tag
  else match erloschen with
    | none => Datum.le annahme tag
    | some e => lag_bisEnde annahme (e.plusMonate 3) tag

/-- § 367 Abs 4 Z 1: Besteht der Schutz eines Ersatzmitglieds? Nach mindestens zwei Wochen ununterbrochener Vertretung, bis drei Monate nach deren Ende, wenn die
    Betriebsinhaberin von Beginn und Ende ohne unnötigen Aufschub in Kenntnis gesetzt wurde (`informiert`). `vertretungsEnde`: letzter Tag der ununterbrochenen Vertretung, `none`, solange sie läuft.
    @key 20011524/p367/abs4/satz1
    @key 20011524/p367/abs4/z1 -/
def lag_ersatzSchutz (vertretungsBeginn : Datum) (vertretungsEnde : Option Datum) (informiert : Wertung) (tag : Datum) : Wertung :=
  let vierzehnterTag := vertretungsBeginn.plusTage 13
  if Datum.lt tag vertretungsBeginn then .nein
  else match vertretungsEnde with
    | none => informiert.und (if Datum.le tag vierzehnterTag then .offen else .ja)
    | some e =>
      if Datum.lt e vierzehnterTag then .nein
      else informiert.und (if Datum.le tag vierzehnterTag then .offen else .ofBool (Datum.le tag (e.plusMonate 3)))

/-- § 367 Abs 4 Z 2: Von wann bis wann sind Wahlvorstand und Wahlwerber geschützt?
    @key 20011524/p367/abs4/z2/satz1
    @key 20011524/p367/abs4/z2/satz2
    @key 20011524/p367/abs4/z2/satz3 -/
def lag_wahlSchutz (p : ArbVG.Betriebsratsmandat115.Wahlperson) (einreichungsEnde anfechtungsEnde tag : Datum) : Bool :=
  lag_bisEnde (ArbVG.Betriebsratsmandat115.wahlschutzBeginn p) (ArbVG.Betriebsratsmandat115.wahlschutzEnde p einreichungsEnde anfechtungsEnde) tag

/-- § 367 Abs 4 Z 3: Schutz der Mitglieder, die die Geschäfte nach § 303 Abs 2 weiterführen: drei Monate nach Ende dieser Tätigkeit.
    @key 20011524/p367/abs4/z3 -/
def lag_weiterfuehrungSchutz (beginnWeiterfuehrung endeWeiterfuehrung tag : Datum) : Bool :=
  lag_bisEnde beginnWeiterfuehrung (endeWeiterfuehrung.plusMonate 3) tag

/-- § 367 Abs 1 Satz 1: Wirkung der Kündigung eines geschützten Mitglieds.
    @key 20011524/p367/abs1/satz1 -/
def lag_kuendigungWirkung (geschuetzt : Bool) (z : Zustimmung120) : Wirkung120 := ArbVG.Betriebsratsschutz.kuendigungWirkung120 geschuetzt z

/-- § 367 Abs 1 Satz 1 und § 368 Abs 4: Wirkung der Entlassung; nachträgliche Zustimmung nur bei Z 2 und Z 5.
    @key 20011524/p368/abs4/satz1
    @key 20011524/p368/abs4/satz2 -/
def lag_entlassungWirkung (geschuetzt : Bool) (grund : BrEntlassungsgrund) (z : Zustimmung120) : Wirkung120 :=
  ArbVG.Betriebsratsschutz.entlassungWirkung120 geschuetzt grund z

/-- § 368 Abs 1 mit § 367 Abs 1 Satz 3: Darf das Gericht der Kündigung zustimmen?
    @key 20011524/p367/abs1/satz3
    @key 20011524/p368/abs1/satz1
    @key 20011524/p368/abs1/z1
    @key 20011524/p368/abs1/z2
    @key 20011524/p368/abs1/z3 -/
def lag_kuendigungZustimmbar (k : Kuendigung121) : GerichtsVoraussetzung := ArbVG.Betriebsratsschutz.voraussetzung121 k

/-- § 368 Abs 2 und 3: Darf das Gericht der Entlassung zustimmen?
    @key 20011524/p368/abs2/satz1
    @key 20011524/p368/abs2/z1
    @key 20011524/p368/abs2/z2
    @key 20011524/p368/abs2/z3
    @key 20011524/p368/abs2/z4
    @key 20011524/p368/abs2/z5
    @key 20011524/p368/abs3 -/
def lag_entlassungZustimmbar (e : Entlassung122) : GerichtsVoraussetzung := ArbVG.Betriebsratsschutz.voraussetzung122 e

/-! ## Sätze -/

/-- Ersatzmitglied: Vertretung ab 1. März 2027. Am 14. März sind zwei Wochen voll, ab 15. März steht der Schutz fest; endet die Vertretung an diesem Tag, dauert er bis 14. Juni. -/
theorem lag_ersatzSchutz_grenzen :
    lag_ersatzSchutz ⟨2027, 3, 1⟩ none .ja ⟨2027, 2, 28⟩ = .nein ∧ lag_ersatzSchutz ⟨2027, 3, 1⟩ none .ja ⟨2027, 3, 1⟩ = .offen ∧
    lag_ersatzSchutz ⟨2027, 3, 1⟩ none .ja ⟨2027, 3, 14⟩ = .offen ∧ lag_ersatzSchutz ⟨2027, 3, 1⟩ none .ja ⟨2027, 3, 15⟩ = .ja ∧
    lag_ersatzSchutz ⟨2027, 3, 1⟩ none .nein ⟨2027, 3, 15⟩ = .nein ∧ lag_ersatzSchutz ⟨2027, 3, 1⟩ none .offen ⟨2027, 3, 15⟩ = .offen ∧
    lag_ersatzSchutz ⟨2027, 3, 1⟩ (some ⟨2027, 3, 13⟩) .ja ⟨2027, 3, 20⟩ = .nein ∧
    lag_ersatzSchutz ⟨2027, 3, 1⟩ (some ⟨2027, 3, 14⟩) .ja ⟨2027, 3, 14⟩ = .offen ∧
    lag_ersatzSchutz ⟨2027, 3, 1⟩ (some ⟨2027, 3, 14⟩) .ja ⟨2027, 3, 15⟩ = .ja ∧
    lag_ersatzSchutz ⟨2027, 3, 1⟩ (some ⟨2027, 3, 14⟩) .ja ⟨2027, 6, 14⟩ = .ja ∧
    lag_ersatzSchutz ⟨2027, 3, 1⟩ (some ⟨2027, 3, 14⟩) .ja ⟨2027, 6, 15⟩ = .nein ∧
    lag_ersatzSchutz ⟨2027, 3, 1⟩ (some ⟨2027, 3, 14⟩) .nein ⟨2027, 3, 20⟩ = .nein := by decide +kernel

/-- Mitglieder bis drei Monate nach dem Erlöschen, bei dauernder Einstellung bis zum Ablauf der Tätigkeitsdauer; Wahl und Weiterführung. -/
theorem lag_brSchutz_dauer :
    lag_mitgliedSchutz ⟨2027, 1, 10⟩ none false ⟨2032, 1, 9⟩ ⟨2027, 1, 9⟩ = false ∧
    lag_mitgliedSchutz ⟨2027, 1, 10⟩ none false ⟨2032, 1, 9⟩ ⟨2027, 1, 10⟩ = true ∧
    lag_mitgliedSchutz ⟨2027, 1, 10⟩ (some ⟨2028, 3, 10⟩) false ⟨2032, 1, 9⟩ ⟨2027, 1, 9⟩ = false ∧
    lag_mitgliedSchutz ⟨2027, 1, 10⟩ (some ⟨2028, 3, 10⟩) false ⟨2032, 1, 9⟩ ⟨2028, 6, 10⟩ = true ∧
    lag_mitgliedSchutz ⟨2027, 1, 10⟩ (some ⟨2028, 3, 10⟩) false ⟨2032, 1, 9⟩ ⟨2028, 6, 11⟩ = false ∧
    lag_mitgliedSchutz ⟨2027, 1, 10⟩ (some ⟨2028, 3, 10⟩) true ⟨2032, 1, 9⟩ ⟨2032, 1, 9⟩ = true ∧
    lag_mitgliedSchutz ⟨2027, 1, 10⟩ none true ⟨2032, 1, 9⟩ ⟨2032, 1, 10⟩ = false ∧
    lag_wahlSchutz ⟨false, false, ⟨2027, 3, 2⟩, ⟨2027, 3, 10⟩⟩ ⟨2027, 3, 20⟩ ⟨2027, 5, 20⟩ ⟨2027, 3, 20⟩ = true ∧
    lag_wahlSchutz ⟨false, false, ⟨2027, 3, 2⟩, ⟨2027, 3, 10⟩⟩ ⟨2027, 3, 20⟩ ⟨2027, 5, 20⟩ ⟨2027, 3, 21⟩ = false ∧
    lag_wahlSchutz ⟨false, true, ⟨2027, 3, 2⟩, ⟨2027, 3, 10⟩⟩ ⟨2027, 3, 20⟩ ⟨2027, 5, 20⟩ ⟨2027, 3, 9⟩ = false ∧
    lag_wahlSchutz ⟨false, true, ⟨2027, 3, 2⟩, ⟨2027, 3, 10⟩⟩ ⟨2027, 3, 20⟩ ⟨2027, 5, 20⟩ ⟨2027, 5, 20⟩ = true ∧
    lag_wahlSchutz ⟨true, false, ⟨2027, 3, 2⟩, ⟨2027, 3, 10⟩⟩ ⟨2027, 3, 20⟩ ⟨2027, 5, 20⟩ ⟨2027, 3, 2⟩ = true ∧
    lag_weiterfuehrungSchutz ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 5, 1⟩ = true ∧
    lag_weiterfuehrungSchutz ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 5, 2⟩ = false := by decide +kernel

/-- Ohne Zustimmung unwirksam; nachträglich nur bei Straftat und Tätlichkeit; Gründe taxativ, Mandatsklausel und Zumutbarkeit. -/
theorem lag_brSchutz_gruende :
    lag_kuendigungWirkung true .keine = .rechtsunwirksam ∧ lag_kuendigungWirkung true .vorher = .nichtWegenSchutzUnwirksam ∧
    lag_kuendigungWirkung false .keine = .nichtWegenSchutzUnwirksam ∧
    lag_entlassungWirkung true .straftat .nachtraeglichErteilt = .nichtWegenSchutzUnwirksam ∧
    lag_entlassungWirkung true .irrtum .nachtraeglichErteilt = .rechtsunwirksam ∧
    lag_kuendigungZustimmbar ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .nichtErfuellt ∧
    lag_kuendigungZustimmbar ⟨.nein, .nein, .nein, .nein, .nein, .ja, .ja, .ja⟩ = .nichtErfuellt ∧
    lag_kuendigungZustimmbar ⟨.nein, .nein, .nein, .nein, .nein, .ja, .ja, .nein⟩ = .erfuellt ∧
    lag_entlassungZustimmbar ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein⟩ = .erfuellt ∧
    lag_entlassungZustimmbar ⟨.ja, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .ja⟩ = .nichtErfuellt ∧
    lag_entlassungZustimmbar ⟨.nein, .nein, .nein, .nein, .nein, .nein, .ja, .ja, .nein⟩ = .nichtErfuellt := by decide +kernel

end AustrianLawLean.LAG.Betriebsratsschutz
