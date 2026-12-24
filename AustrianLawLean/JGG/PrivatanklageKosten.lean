import AustrianLawLean.JGG.Geltung

/-!
# Privatanklage, Privatbeteiligte und Kosten in Jugendstrafsachen (§§ 44, 45 JGG 1988)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, JGG 1988 (Gesetzesnummer `10002825`): § 44 (`NOR40267270`), § 45 (`NOR40281177`).

Als frühere Fassungen gelesen (historisch): § 44 `NOR40093037`, `NOR40177408`; § 45 `NOR40093038`.

Zitate:
* **§ 44 JGG 1988** (`NOR40267270`):
  * § 44 Abs 1 Satz 1: „Privatanklagen wegen Jugendstraftaten sind unzulässig.“
  * § 44 Abs 1 Satz 2: „Straftaten, die sonst nur auf Verlangen des Opfers verfolgt werden können, hat mit dessen Ermächtigung die Staatsanwaltschaft zu verfolgen, jedoch nur, wenn dies aus pädagogischen Gründen oder um berechtigter, über das Vergeltungsbedürfnis hinausgehender Interessen des Opfers willen geboten ist.“
  * § 44 Abs 2: „Die Rechte gemäß §§ 72, 195, 197c und 282 Abs. 2 StPO stehen Privatbeteiligten in Verfahren wegen einer Jugendstraftat nicht zu.“
* **§ 45 JGG 1988** (`NOR40281177`):
  * § 45 Abs 1: „Das Gericht hat die vom Verurteilten zu ersetzenden Kosten des Strafverfahrens ganz oder teilweise auch dann für uneinbringlich zu erklären, wenn die Verpflichtung zum Kostenersatz das Fortkommen des Verurteilten erschweren würde.“
  * § 45 Abs 2: „Von einem Pauschalkostenbeitrag gemäß § 388 StPO ist abzusehen, wenn die Zahlung dieses Beitrags das Fortkommen des Jugendlichen erschweren würde.“
  * § 45 Abs 3: „Die durch eine Ton- und Bildaufnahme einer Vernehmung (§ 36a Abs. 2), eine medizinische Untersuchung (§ 37a) sowie durch Jugenderhebungen (§§ 43, 48 Z 2) verursachten Kosten sind bei der Bemessung der Kosten eines Strafverfahrens sowie des Pauschalkostenbeitrages (§§ 381, 388 StPO) nicht zu berücksichtigen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Am 23. Dezember 2026 in den Entscheidungstexten (Justiz, VfGH, VwGH) nach ‚§ N JGG‘ gesucht: § 44 ohne Treffer, § 45 sieben Treffer (Justiz). Unter der Norm (Justiz): beide ohne Treffer. Zu § 45 im Volltext gelesen:

* **OLG Wien 21Bs255/26t** und **21Bs252/26a** (August 2026): Die Kosten sind nach §§ 389, 390 StPO ohne Rücksicht auf das Vermögen aufzuerlegen; uneinbringlich sind sie nach § 391 StPO und zusätzlich nach § 45 Abs 1 JGG zu erklären, wenn die Zahlung das Fortkommen erschwert (etwa Ausbildungskosten oder eine nötige eigene Wohnung). Eine Erklärung als ‚dauernd‘ uneinbringlich hat keine eigene Wirkung; der Beschluss kann aufgehoben werden, wenn sich die Umstände ändern.
* **OLG Graz 10Bs28/26g** und **OGH 12Os165/09w** nennen § 45 nur als Hinweis.


## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 45 Abs 3 nennt die Jugenderhebungen mit den §§ 43 und 48 Z 2; § 48 Z 1 beschreibt die Jugenderhebungen, Z 2 die Mitwirkung am Tatausgleich. Das Wort ‚Jugenderhebungen‘ ist eindeutig, die Ziffer passt nicht dazu; der Fehler steht schon im BGBl I 91/2026 (site/fehler/jgg-45-abs-3-verweis-48-z-2). Das Modell rechnet nach dem Wort (siehe `kostenBemessung45`).
* § 44 Abs 2 nennt § 197c StPO, der nach seinem Wortlaut Personen betrifft, die Opfer sein könnten, nicht Privatbeteiligte.
* § 45 Abs 1 und 2 sind ‚Fortkommen‘ als unbestimmter Begriff; Abs 2 nennt Jugendliche, § 46a Abs 2 erstreckt § 45 auf junge Erwachsene.

## Annahmen

* § 44 knüpft an die Jugendstraftat (Alter bei der Tat); junge Erwachsene sind nicht erfasst (§ 46a Abs 2 nennt § 44 nicht). § 45 gilt für Jugendliche zur Zeit der Handlung und nach § 46a Abs 2.
* § 44 Abs 2 rechnet ab 1. Jänner 2016 (ab 2025 mit § 197c); die Fassung von 2008 bis 2015 sprach von Verfahren gegen jugendliche Beschuldigte und ist nicht gerechnet. § 44 Abs 1 und § 45 Abs 1 und 2 ab 1. Jänner 2008, § 45 Abs 3 ab 30. Oktober 2026.

## Nicht modelliert

* Der Umfang, in dem Kosten ‚ganz oder teilweise‘ uneinbringlich erklärt werden; § 391 StPO und die Höhe des Pauschalkostenbeitrags (siehe `StPO.Kostenersatzpflicht`); die Rechtsstellung der Privatbeteiligten im Übrigen (§ 67 StPO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 45 JGG 1988, §§ 72, 195, 197c, 282, 381, 388 StPO | `jggPrivatanklage_faelle`, `jggKosten_bemessung`

namespace AustrianLawLean.JGG.PrivatanklageKosten

open Grundlagen Grundlagen.Wertung
open AustrianLawLean.JGG.Geltung

/-! ## § 44: Privatanklage und Privatbeteiligte -/

/-- Jugendstraftat im Sinne des § 1 Abs 1 Z 3 (Alter bei der Tat, heutige oder damalige Altersgrenze am Tag der Verfahrenshandlung). -/
def jugendstraftat44 (alterBeiTat : Nat) (tag : Datum) : Wertung := Wertung.ofBool (istJugendlichAm tag alterBeiTat)

/-- § 44 Abs 1 Satz 1: Ist eine Privatanklage unzulässig? Wegen Jugendstraftaten ja. `nichtGeregelt`: § 44 sagt dazu nichts.
    @key p44/abs1/satz1 -/
def privatanklageUnzulaessig44 (alterBeiTat : Nat) (tag : Datum) : Option (Jgg Bool) :=
  if !gilt .bgbl93_2007 tag then none else some (Jgg.aus (jugendstraftat44 alterBeiTat tag) true)

/-- § 44 Abs 1 Satz 2: Hat die Staatsanwaltschaft eine sonst nur auf Verlangen des Opfers verfolgbare Straftat zu verfolgen? Nur mit Ermächtigung und nur, wenn aus pädagogischen Gründen oder wegen berechtigter Interessen des Opfers über das Vergeltungsbedürfnis hinaus geboten. Ein Grund genügt.
    @key p44/abs1/satz2 -/
def verfolgungspflicht44 (alterBeiTat : Nat) (tag : Datum) (ermaechtigung : Bool) (paedagogischGeboten interessenDesOpfers : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl93_2007 tag then none
  else some (Jgg.aus (jugendstraftat44 alterBeiTat tag)
    (Wertung.und (Wertung.ofBool ermaechtigung) (Wertung.oder paedagogischGeboten interessenDesOpfers)))

/-- Rechte, die Privatbeteiligte nach der StPO haben können. -/
inductive Recht44 where
  /-- § 72: Subsidiaranklage. -/
  | subsidiaranklage
  /-- § 195: Antrag auf Fortführung. -/
  | fortfuehrungsantrag
  /-- § 197c: Antrag auf Verfolgung (seit 2025 in § 44 Abs 2). -/
  | antragAufVerfolgung
  /-- § 282 Abs 2: Nichtigkeitsbeschwerde zum Nachteil. -/
  | nichtigkeitsbeschwerde
  /-- Ein anderes Recht, etwa die Anschlusserklärung. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 44 Abs 2: Steht das Recht Privatbeteiligten in Verfahren wegen einer Jugendstraftat nicht zu? Die genannten Rechte; § 197c seit 1. Jänner 2025. Andere Rechte schließt Abs 2 nicht aus (`false`). Außerhalb der Jugendstraftat sagt § 44 nichts.
    @key p44/abs2 -/
def rechtAusgeschlossen44 (alterBeiTat : Nat) (tag : Datum) (recht : Recht44) : Option (Jgg Bool) :=
  if !gilt .bgbl154_2015 tag then none
  else some (Jgg.aus (jugendstraftat44 alterBeiTat tag) (match recht with
    | .subsidiaranklage | .fortfuehrungsantrag | .nichtigkeitsbeschwerde => true
    | .antragAufVerfolgung => gilt .bgbl157_2024 tag
    | .anderes => false))

/-- **Sätze (§ 44):** Privatanklage nur bei Jugendstraftat unzulässig; ein Grund samt Ermächtigung verpflichtet; § 197c erst seit 2025. -/
theorem jggPrivatanklage_faelle :
    privatanklageUnzulaessig44 17 ⟨2024, 1, 1⟩ = some (.geregelt true) ∧ privatanklageUnzulaessig44 19 ⟨2024, 1, 1⟩ = some .nichtGeregelt ∧
    privatanklageUnzulaessig44 17 ⟨2007, 12, 31⟩ = none ∧
    verfolgungspflicht44 16 ⟨2024, 1, 1⟩ true .ja .nein = some (.geregelt .ja) ∧
    verfolgungspflicht44 16 ⟨2024, 1, 1⟩ true .nein .ja = some (.geregelt .ja) ∧
    verfolgungspflicht44 16 ⟨2024, 1, 1⟩ true .nein .nein = some (.geregelt .nein) ∧
    verfolgungspflicht44 16 ⟨2024, 1, 1⟩ false .ja .ja = some (.geregelt .nein) ∧
    rechtAusgeschlossen44 16 ⟨2024, 1, 1⟩ .subsidiaranklage = some (.geregelt true) ∧
    rechtAusgeschlossen44 16 ⟨2024, 1, 1⟩ .anderes = some (.geregelt false) ∧
    rechtAusgeschlossen44 16 ⟨2024, 12, 31⟩ .antragAufVerfolgung = some (.geregelt false) ∧
    rechtAusgeschlossen44 16 ⟨2025, 1, 1⟩ .antragAufVerfolgung = some (.geregelt true) ∧
    rechtAusgeschlossen44 16 ⟨2015, 12, 31⟩ .nichtigkeitsbeschwerde = none ∧
    rechtAusgeschlossen44 19 ⟨2024, 1, 1⟩ .subsidiaranklage = some .nichtGeregelt := by
  decide

/-! ## § 45: Kosten -/

/-- Persönlicher Bereich des § 45 samt § 46a Abs 2. -/
def bereich45 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) : Wertung :=
  jugendOderJunge .p45 alterBeiTat alterBeiHandlung tag

/-- § 45 Abs 1: Hat das Gericht die vom Verurteilten zu ersetzenden Kosten ganz oder teilweise für uneinbringlich zu erklären? Auch dann, wenn die Verpflichtung zum Ersatz das Fortkommen erschweren würde (‚auch‘: die allgemeinen Gründe bleiben daneben).
    @key p45/abs1 -/
def uneinbringlich45 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (fortkommenErschwert : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl93_2007 tag then none
  else some (Jgg.aus (bereich45 alterBeiTat alterBeiHandlung tag) fortkommenErschwert)

/-- § 45 Abs 2: Ist vom Pauschalkostenbeitrag nach § 388 StPO abzusehen (Diversion: vorläufiger Rücktritt, Einstellung; nicht der Beitrag nach § 381 Abs 1 Z 1 StPO bei Verurteilung, den erfasst Abs 1)? Wenn die Zahlung das Fortkommen erschweren würde.
    @key p45/abs2 -/
def pauschalbeitragAbsehen45 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (fortkommenErschwert : Wertung) : Option (Jgg Wertung) :=
  if !gilt .bgbl93_2007 tag then none
  else some (Jgg.aus (bereich45 alterBeiTat alterBeiHandlung tag) fortkommenErschwert)

/-- Kosten eines Strafverfahrens in Cent, aufgeteilt nach § 45 Abs 3. -/
structure Kosten45 where
  /-- Alle übrigen Kosten. -/
  uebrige : Nat
  /-- Durch eine Ton- und Bildaufnahme einer Vernehmung (§ 36a Abs 2) verursacht. -/
  aufnahme : Nat
  /-- Durch eine medizinische Untersuchung (§ 37a) verursacht. -/
  untersuchung : Nat
  /-- Durch Jugenderhebungen (§§ 43, 48) verursacht. -/
  jugenderhebungen : Nat
  deriving DecidableEq, Repr

/-- § 45 Abs 3: Die bei der Bemessung der Kosten und des Pauschalkostenbeitrags zu berücksichtigende Summe; die drei genannten Posten bleiben außer Betracht. `none`: vor dem 30. Oktober 2026 (Regel noch nicht in Kraft, nicht gerechnet).
    @key p45/abs3 -/
def kostenBemessung45 (alterBeiTat : Nat) (alterBeiHandlung : Option Nat) (tag : Datum) (k : Kosten45) : Option (Jgg Nat) :=
  if !gilt .bgbl91_2026 tag then none
  else some (Jgg.aus (bereich45 alterBeiTat alterBeiHandlung tag) k.uebrige)

/-- Gegenprobe: die Summe aller Posten, wie sie ohne § 45 Abs 3 zu berücksichtigen wäre. -/
def kostenGesamt45 (k : Kosten45) : Nat := k.uebrige + k.aufnahme + k.untersuchung + k.jugenderhebungen

/-- **Sätze (§ 45):** Ausgenommene Posten zählen nicht; Uneinbringlichkeit bei erschwertem Fortkommen; vor dem 30. Oktober 2026 keine Antwort zu Abs 3. -/
theorem jggKosten_bemessung :
    kostenBemessung45 16 (some 16) ⟨2026, 10, 30⟩ ⟨100, 20, 30, 40⟩ = some (.geregelt 100) ∧ kostenGesamt45 ⟨100, 20, 30, 40⟩ = 190 ∧
    kostenBemessung45 16 (some 16) ⟨2026, 10, 29⟩ ⟨100, 20, 30, 40⟩ = none ∧
    uneinbringlich45 19 (some 19) ⟨2024, 1, 1⟩ .ja = some (.geregelt .ja) ∧
    uneinbringlich45 19 (some 19) ⟨2024, 1, 1⟩ .nein = some (.geregelt .nein) ∧
    uneinbringlich45 30 (some 30) ⟨2024, 1, 1⟩ .ja = some .nichtGeregelt ∧
    pauschalbeitragAbsehen45 16 (some 16) ⟨2024, 1, 1⟩ .offen = some (.geregelt .offen) ∧
    uneinbringlich45 16 (some 16) ⟨2007, 12, 31⟩ .ja = none := by
  decide

end AustrianLawLean.JGG.PrivatanklageKosten
