import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Campingplatzgesetz 1999: Errichtungsanzeige nach Stichtag, Behörde, Fertigstellung (§§ 2 bis 4, 12 Abs 3 NÖ CPG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Fassung vom 25. Dezember 2026, CC BY 4.0 (Gesetzesnummer `20000657`). Dokumentnummern:
§ 2 `LNO40082286`, § 3 `LNO40082287`, § 12 `LNO40082296` (seit 1. Jänner 2026 bzw. 30. Dezember 2025), § 4 `LNO40005914` (seit
1. Jänner 2015). Frühere Fassungen (Fassung vom 1. Juni 2025): § 2 `LNO40005912`, § 3 `LNO40005913`.

Zitate:
* **§ 2 Abs 2:** „Behörde ist der Bürgermeister, in Städten mit eigenem Statut der Magistrat. Die Berufung gegen Bescheide ist
  ausgeschlossen.“
* **§ 3 Abs 1 (seit 1. Jänner 2026):** „Die Errichtung sowie jede Erweiterung eines Campingplatzes ist mindestens 6 Wochen vorher
  anzuzeigen. Der Anzeige ist ein Plan und eine Beschreibung (2-fach) anzuschließen.“
* **§ 3 Abs 1 (seit 1. Jänner 2026, Sätze 3 und 4):** „Diese Anzeige kann auch in elektronischer Form eingebracht werden. In diesem
  Fall entfällt die Verpflichtung zur Vorlage der Unterlagen in mehrfacher Ausfertigung.“
* **§ 3 Abs 1 (bis 31. Dezember 2025, `LNO40005913`):** „Die Errichtung sowie jede Erweiterung eines Campingplatzes ist mindestens
  8 Wochen vorher anzuzeigen.“
* **§ 4 Abs 3:** „Wird bei der Überprüfung festgestellt, daß der Campingplatz nicht anzeigegemäß ausgeführt wurde, hat die Behörde
  unter Gewährung einer angemessenen Frist die gesetzmäßige Herstellung zu verfügen.“
* **§ 12 Abs 3 Satz 2:** „Die am Tag des Inkrafttretens dieses Landesgesetzes in der Fassung von LGBl. Nr. 104/2025 anhängigen
  Verfahren sind nach den bisherigen Bestimmungen zu Ende zu führen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 1 Abs 1, § 2 Abs 2 und § 3 in der Fassung LGBl. Nr. 104/2025 treten am 1. Jänner 2026 in Kraft (§ 12 Abs 3 Satz 1). Für Anzeigen
davor gilt die frühere Fassung (acht Wochen), auch weiter in damals anhängigen Verfahren. Für Anzeigen vor dem 1. Jänner 2015 sagt das
Modell nichts.

## Rechtsprechung

Keine Entscheidung zu §§ 2 bis 4 NÖ CPG gefunden. Abgefragt am 25. Dezember 2026 im RIS: VwGH, Norm und Suchworte ‚CampingplatzG NÖ
1999‘ (0 Treffer); Landesverwaltungsgerichte, Suchworte ‚NÖ Campingplatzgesetz‘ (7 Treffer, nach den angegebenen Normen zum IFG, zur
BauO und zum Naturschutz, keine zum Campingplatzgesetz).

## Befunde

* **Acht Wochen vor 2026, sechs seither (`anzeige_stichtag`):** Eine Anzeige 45 Tage vor Beginn genügt 2026, 2025 genügte sie nicht.
* **Ein freier Tag am Ende der Rückwärtsfrist bleibt offen (`anzeige_sonntag`):** Ist der rechnerisch letzte Anzeigetag ein Sonntag,
  lässt das Modell offen, ob eine Anzeige nach dem letzten Werktag davor noch genügt; später genügt sie nicht.
* **Elektronisch genügt eine Ausfertigung erst seit 2026 (`unterlagen_noecpg`):** Für frühere elektronische Anzeigen regelt der Text
  nichts.
* **Kein Betrieb vor der Feststellung (`betrieb_vor_feststellung`):** Die Fertigstellungsanzeige allein erlaubt den Betrieb nicht
  (§ 11 Abs 1 Z 2), anders als in Kärnten (`KtnCPG.Verfahren`).

**Annahmen (Lesarten):** (1) Eine Woche sind sieben Tage. (2) Die Frist ist zurückberechnet und rückt nie nach
hinten; ob sie bei einem freien Tag auf den Werktag davor rückt (spiegelbildlich zu § 33 Abs 2 AVG), ordnet der Text nicht an:
dazwischen ist das Ergebnis offen. (3) Das Feststellen
nach § 4 (§ 11 Abs 1 Z 2: „vor Feststellung nach § 4“) ist eine Eingabe.

## Nicht modelliert

§ 2 Abs 1 (eigener Wirkungsbereich); § 3 Abs 2 (das Anzeigeverfahren: „§ 15 Abs. 3 bis 7 der NÖ Bauordnung 2014“ sinngemäß, früher
§ 15 Abs 3 bis 5 der Bauordnung 1996). Der heute geltende § 15 NÖ Bauordnung 2014 (`LNO40085453`, Fassung vom 25. Dezember 2026) hat
keine Absätze; wohin der Verweis heute führt, ist hier nicht geklärt; die Zuständigkeit vor 2026 (§ 2 NÖ Bauordnung 1996); § 13 (Inkrafttreten 1999).
-/

-- Modultabelle: §§ 2 bis 4, 12 Abs 3 NÖ CPG | `anzeige_stichtag`, `anzeige_sonntag`, `unterlagen_noecpg`, `betrieb_vor_feststellung`

namespace AustrianLawLean.NOeCPG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende argKalender vorangehenderTagAvg)

/-! ## Errichtungsanzeige (§ 3) -/

/-- § 3 Abs 1 und § 12 Abs 3: Wie viele Wochen vorher ist anzuzeigen? Maßgeblich ist der Tag der Anzeige (ein am 1. Jänner 2026
    anhängiges Verfahren läuft nach altem Recht weiter). `none` vor dem 1. Jänner 2015. -/
def vorlaufWochen (anzeige : Datum) : Option Nat :=
  if Datum.lt anzeige ⟨2015, 1, 1⟩ then none
  else if Datum.lt anzeige ⟨2026, 1, 1⟩ then some 8
  else some 6

theorem vorlauf_faelle :
    vorlaufWochen ⟨2014, 12, 31⟩ = none ∧ vorlaufWochen ⟨2015, 1, 1⟩ = some 8 ∧ vorlaufWochen ⟨2025, 12, 31⟩ = some 8 ∧
      vorlaufWochen ⟨2026, 1, 1⟩ = some 6 := by
  decide

/-- § 3 Abs 1: War die Anzeige rechtzeitig vor dem Beginn der Errichtung? Eine zurückberechnete Frist: Nach dem rechnerisch letzten
    Tag `nein`; bis zum letzten Werktag davor (spiegelbildlich zu § 33 Abs 2 AVG) `ja`; dazwischen `offen`. Ein Beginn vor 2000
    ist `offen`. -/
def anzeigeRechtzeitig (anzeige beginn : Datum) : Wertung :=
  match vorlaufWochen anzeige with
  | none => .offen
  | some w =>
    if Datum.lt beginn ⟨2000, 1, 1⟩ then .offen else
    let letzter := beginn.toTag - 7 * w
    (Ende.aus (vorangehenderTagAvg (argKalender .offen) letzter) letzter).rechtzeitig anzeige.toTag

theorem anzeige_grenze_verfahren :
    anzeigeRechtzeitig ⟨2026, 4, 20⟩ ⟨2026, 6, 1⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 4, 21⟩ ⟨2026, 6, 1⟩ = .nein := by
  decide +kernel

/-- Dieselben 45 Tage Vorlauf: 2026 rechtzeitig, 2025 zu spät. -/
theorem anzeige_stichtag :
    anzeigeRechtzeitig ⟨2026, 4, 17⟩ ⟨2026, 6, 1⟩ = .ja ∧ anzeigeRechtzeitig ⟨2025, 4, 17⟩ ⟨2025, 6, 1⟩ = .nein ∧
      anzeigeRechtzeitig ⟨2025, 4, 4⟩ ⟨2025, 6, 1⟩ = .ja := by
  decide +kernel

/-- Beginn 14. Juni 2026: der 42. Tag davor ist Sonntag, 3. Mai; der letzte Werktag davor ist Donnerstag, 30. April (1. Mai
    Feiertag). Bis dahin `ja`, vom 1. bis 3. Mai offen, Montag, 4. Mai, ist zu spät. -/
theorem anzeige_sonntag :
    anzeigeRechtzeitig ⟨2026, 4, 30⟩ ⟨2026, 6, 14⟩ = .ja ∧ anzeigeRechtzeitig ⟨2026, 5, 1⟩ ⟨2026, 6, 14⟩ = .offen ∧
      anzeigeRechtzeitig ⟨2026, 5, 3⟩ ⟨2026, 6, 14⟩ = .offen ∧ anzeigeRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 14⟩ = .nein := by
  decide +kernel

/-- § 3 Abs 1: Genügen die Ausfertigungen von Plan und Beschreibung? Seit 2026 reicht bei elektronischer Einbringung eine. Davor
    regelt der Text die elektronische Form nicht. -/
def unterlagenGenuegen (anzeige : Datum) (ausfertigungen : Nat) (elektronisch : Bool) : Wertung :=
  if Datum.lt anzeige ⟨2015, 1, 1⟩ then .offen
  else if 2 ≤ ausfertigungen then .ja
  else if ausfertigungen = 0 then .nein
  else if !elektronisch then .nein
  else if Datum.lt anzeige ⟨2026, 1, 1⟩ then .offen
  else .ja

theorem unterlagen_noecpg :
    unterlagenGenuegen ⟨2026, 3, 1⟩ 1 true = .ja ∧ unterlagenGenuegen ⟨2025, 3, 1⟩ 1 true = .offen ∧
      unterlagenGenuegen ⟨2026, 3, 1⟩ 1 false = .nein ∧ unterlagenGenuegen ⟨2026, 3, 1⟩ 2 false = .ja ∧
      unterlagenGenuegen ⟨2026, 3, 1⟩ 0 true = .nein ∧ unterlagenGenuegen ⟨2014, 3, 1⟩ 2 false = .offen := by
  decide

/-! ## Behörde (§ 2 Abs 2) -/

/-- Die Behörde erster (und seit 2026 einziger) Instanz. -/
inductive Behoerde where
  /-- Bürgermeister -/
  | buergermeister
  /-- Magistrat einer Stadt mit eigenem Statut -/
  | magistrat
  deriving DecidableEq, Repr

/-- § 2 Abs 2: die zuständige Behörde; `none` vor dem 1. Jänner 2026 (Verweis auf die Bauordnung 1996, nicht modelliert) und in
    damals anhängigen Verfahren (`altverfahren`, § 12 Abs 3 Satz 2). -/
def behoerde (stichtag : Datum) (statutarstadt altverfahren : Bool) : Option Behoerde :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ || altverfahren then none
  else some (if statutarstadt then .magistrat else .buergermeister)

theorem behoerde_noecpg :
    behoerde ⟨2026, 1, 1⟩ false false = some .buergermeister ∧ behoerde ⟨2026, 1, 1⟩ true false = some .magistrat ∧
      behoerde ⟨2025, 12, 31⟩ false false = none ∧ behoerde ⟨2026, 3, 1⟩ false true = none := by
  decide

/-! ## Fertigstellung (§ 4) -/

/-- Stand der Fertigstellung eines Platzes. -/
structure Fertigstellung where
  /-- Errichtung abgeschlossen. -/
  abgeschlossen : Bool
  /-- dies der Behörde angezeigt (§ 4 Abs 1). -/
  angezeigt : Bool
  /-- Feststellung nach § 4 liegt vor. -/
  festgestellt : Bool

/-- § 4 Abs 1: Ist die Anzeige der Fertigstellung noch geschuldet? -/
def anzeigeGeschuldet (f : Fertigstellung) : Bool := f.abgeschlossen && !f.angezeigt

/-- § 11 Abs 1 Z 2: Betreiben vor der Feststellung nach § 4 ist strafbar. Für einen Altbestand aus der Zeit vor dem Gesetz, der
    nie eine solche Feststellung hatte (`altbestand`), sagt der Text nichts: `offen`. -/
def betriebStrafbar (f : Fertigstellung) (altbestand : Bool) : Wertung :=
  if f.festgestellt then .nein else if altbestand then .offen else .ja

/-- § 4 und § 11 Abs 1 Z 2: Die Anzeige allein erlaubt den Betrieb nicht. -/
theorem betrieb_vor_feststellung (f : Fertigstellung) (h : f.festgestellt = false) (a : Bool) :
    betriebStrafbar { f with angezeigt := a } false = .ja := by
  simp [betriebStrafbar, h]

example : betriebStrafbar { abgeschlossen := true, angezeigt := true, festgestellt := false } false = .ja :=
  betrieb_vor_feststellung { abgeschlossen := true, angezeigt := false, festgestellt := false } rfl true

theorem fertigstellung_faelle :
    anzeigeGeschuldet { abgeschlossen := true, angezeigt := false, festgestellt := false } = true ∧
      anzeigeGeschuldet { abgeschlossen := false, angezeigt := false, festgestellt := false } = false ∧
      anzeigeGeschuldet { abgeschlossen := true, angezeigt := true, festgestellt := false } = false ∧
      betriebStrafbar { abgeschlossen := true, angezeigt := true, festgestellt := true } false = .nein ∧
      betriebStrafbar { abgeschlossen := true, angezeigt := false, festgestellt := false } true = .offen := by
  decide

/-- § 4 Abs 3: Ist der Platz nicht anzeigegemäß ausgeführt, ist die gesetzmäßige Herstellung zu verfügen. -/
def herstellungZuVerfuegen (anzeigegemaess : Wertung) : Wertung := anzeigegemaess.nicht

theorem herstellung_faelle :
    herstellungZuVerfuegen .nein = .ja ∧ herstellungZuVerfuegen .ja = .nein ∧ herstellungZuVerfuegen .offen = .offen := by
  decide

end AustrianLawLean.NOeCPG.Verfahren
