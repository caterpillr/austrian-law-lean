import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wann darf mich die Polizei wegschicken? (§ 38 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 38 (`NOR40204848`) in Kraft ab 15. August 2018.

* **Störung:** Wer die öffentliche Ordnung stört und sich so verhält, dass andere zu Recht daran Anstoß nehmen können, darf vom Ort der Störung weggewiesen werden.
* **Gaffen:** Unbeteiligte, die Helfer behindern oder die Privatsphäre von Unfallopfern unzumutbar verletzen, dürfen weggewiesen werden.
* **Gefahr:** Aus einem Gefahrenbereich darf die Polizei jeden wegweisen.
* **Fremdes Grundstück:** Auf Verlangen des Besitzers darf sie auch jemanden wegweisen, der ohne Recht eingedrungen ist und nicht geht.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 38 SPG.

* **VwGH 96/01/0596** (Dokumentnummer `JWR_1996010596_20000629X01`): »Allein daraus, dass ein Sicherheitswacheorgan eine Aufforderung zum Verlassen einer Örtlichkeit ausspricht«, folgt noch keine Wegweisung. Dazu muss Zwang ausgeübt werden oder bei Nichtbefolgung drohen.
* **VwGH Ra 2025/01/0173** (`ECLI:AT:VWGH:2025:RA2025010173.L01`), zur Ordnungsstörung: Nötig ist »eine Änderung des Ablaufs des äußeren Zusammenlebens von Menschen, in wahrnehmbarer Weise«.
* **VwGH Ra 2018/01/0402** (`ECLI:AT:VWGH:2020:RA2018010402.L03`): Neben einer einstweiligen Verfügung des Gerichts bleibt die Wegweisung nach Abs 5 möglich.
* **VwGH 2002/01/0360** (Dokumentnummer `JWR_2002010360_20030909X01`) betrifft noch die alte Fassung. Was dort zu Abs 1 steht (Vorfall und Unbeteiligter), regelt heute Abs 1a.

## Befunde

* **Bloß dasitzen reicht nicht** (`spg_wegweisung_stoerung`): Ohne Störung der öffentlichen Ordnung gibt Abs 1 keine Befugnis, auch wenn sich jemand ärgert.
* **Demonstrieren:** Übt jemand ein Grundrecht aus und ist das Verhalten dadurch gerechtfertigt, darf ihn die Polizei nach Abs 1 nicht wegweisen (`spg_wegweisung_stoerung`).
* **Hausbesetzer:** Nach Abs 5 geht es nur, wenn der Besitzer es verlangt (`spg_wegweisung_besitzer`).
* **Keine Dauer** (`spg_wegweisung_zurueckkommen`): Wie lange man wegbleiben muss, sagt § 38 nicht. Ein Verbot zurückzukommen kennt das SPG nur in den §§ 36 bis 37, 38a und 49a.

## Auslegung

* **Befehl oder Bitte:** Eine Bitte ohne angedrohten Zwang ist keine Wegweisung. Wer ihr nicht folgt, verletzt § 38 nicht.
* **Zurückkommen:** Wer die Störung wiederholt, kann neuerlich weggewiesen werden. Ob schon die bloße Rückkehr die Wegweisung verletzt, sagt das Gesetz nicht. Das Modell antwortet `offen`.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 38 gilt so seit 15. August 2018.

## Nicht modelliert

* Die Strafen für Ordnungsstörung und Behinderung von Helfern und das gelindere Mittel statt der Festnahme (§ 81 SPG); siehe `SPG.Ordnungsstoerung`.
* Wegweisung nach Landesgesetzen, etwa wegen Bettelns.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 38 SPG, VwGH 96/01/0596, Ra 2025/01/0173, Ra 2018/01/0402 | `spg_wegweisung_stoerung`, `spg_wegweisung_gaffer`, `spg_wegweisung_gefahr`, `spg_wegweisung_besitzer`, `spg_wegweisung_zurueckkommen`, `spg_wegweisung_verhaeltnismaessig`

namespace AustrianLawLean.SPG.Wegweisung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Der Grund für die Wegweisung. -/
inductive Grund where
  /-- `aergerniserregend`: Das Verhalten ist geeignet, berechtigtes Ärgernis zu erregen. `stoertOrdnung`: Es stört die öffentliche Ordnung. `gerechtfertigt`: etwa durch ein Grundrecht wie die Versammlungsfreiheit. -/
  | stoerung (aergerniserregend stoertOrdnung gerechtfertigt : Wertung)
  /-- Am Ort einer Hilfeleistung oder gleich daneben. `unbeteiligt`: Die Person hat mit dem Vorfall nichts zu tun. `behindertHilfe`: Sie behindert die Hilfe. `privatsphaere`: Sie beeinträchtigt die Privatsphäre Betroffener unzumutbar. -/
  | amUnfallort (unbeteiligt : Bool) (behindertHilfe privatsphaere : Wertung)
  /-- `gefahrFuerViele`: allgemeine Gefahr für Leben oder Gesundheit mehrerer Menschen oder für Eigentum oder Umwelt in großem Ausmaß. `behoerdeHatVerordnet`: Die Behörde ist schon selbst mit einer Verordnung nach § 36 Abs 2 eingeschritten. -/
  | gefahrenbereich (gefahrFuerViele : Wertung) (behoerdeHatVerordnet : Bool)
  /-- Die Polizei beendet gerade einen Angriff. `selbstGefaehrdet`: Leben und Gesundheit der Person sind dadurch gefährdet. -/
  | polizeieinsatz (selbstGefaehrdet : Wertung)
  /-- Stelle in einer Anlage. `anfaellig`: für Angriffe gegen viele Menschen besonders anfällig. `geeignet`: Die Stelle ist für einen solchen Angriff auch tatsächlich geeignet. -/
  | anlage (anfaellig geeignet : Wertung) (allgemeinZugaenglich : Bool)
  /-- Fremdes Grundstück oder fremder Raum, ohne Rechtsgrund und ohne Duldung betreten. `greiftSchwerwiegendEin`: Das Bleiben greift schwerwiegend in die Rechte des Besitzers ein. -/
  | fremderBesitz (ohneRechtsgrund ohneDuldung greiftSchwerwiegendEin : Wertung) (besitzerVerlangt : Bool)
  deriving DecidableEq, Repr

/-- § 38: Darf die Polizei aus diesem Grund wegweisen? Dazu muss sie verhältnismäßig handeln; siehe `darfWegweisen`.
    * @key p38/abs1
    * @key p38/abs1a
    * @key p38/abs2
    * @key p38/abs3
    * @key p38/abs4
    * @key p38/abs5 -/
def Grund.traegt : Grund → Wertung
  | .stoerung aergernis stoert gerechtfertigt => und aergernis (und stoert (nicht gerechtfertigt))
  | .amUnfallort unbeteiligt behindert privat => und (ofBool unbeteiligt) (oder behindert privat)
  | .gefahrenbereich gefahr verordnet => und gefahr (ofBool (!verordnet))
  | .polizeieinsatz gefaehrdet => gefaehrdet
  | .anlage anfaellig geeignet zugaenglich => und (ofBool (!zugaenglich)) (und anfaellig geeignet)
  | .fremderBesitz ohneRecht ohneDuldung schwer verlangt => und (ofBool verlangt) (und ohneRecht (und ohneDuldung schwer))

/-- §§ 29, 38: Darf sie es in diesem Fall? -/
def darfWegweisen (g : Grund) (verhaeltnismaessig : Wertung) : Wertung := und g.traegt verhaeltnismaessig

/-- Was nach einer Wegweisung nach § 38 geschieht. -/
inductive Danach where
  | bleibt
  /-- Geht, kommt aber später wieder, ohne neuerlich zu stören. -/
  | kommtZurueck
  /-- Hält sich anderswo auf. -/
  | anderswo
  deriving DecidableEq, Repr

/-- § 38: Verletzt das die Wegweisung? Sie gilt für den Ort; über die Dauer sagt das Gesetz nichts. -/
def Danach.verletzt : Danach → Wertung
  | .bleibt => ja
  | .kommtZurueck => offen
  | .anderswo => nein

/-- Befund: Nötig sind Ärgernis und Störung der Ordnung. Ein gerechtfertigtes Verhalten, etwa eine Versammlung, trägt die Wegweisung nicht. -/
theorem spg_wegweisung_stoerung :
    (Grund.stoerung ja ja nein).traegt = ja ∧ (Grund.stoerung ja nein nein).traegt = nein ∧ (Grund.stoerung nein ja nein).traegt = nein ∧ (Grund.stoerung ja ja ja).traegt = nein ∧
    (Grund.stoerung ja ja offen).traegt = offen := by
  decide

/-- Befund: Unbeteiligte dürfen weggewiesen werden, wenn sie Helfer behindern oder die Privatsphäre verletzen, Beteiligte nach dieser Regel nicht. -/
theorem spg_wegweisung_gaffer :
    (Grund.amUnfallort true ja nein).traegt = ja ∧ (Grund.amUnfallort true nein ja).traegt = ja ∧ (Grund.amUnfallort true nein nein).traegt = nein ∧ (Grund.amUnfallort false ja ja).traegt = nein := by
  decide

/-- Aus einem Gefahrenbereich darf die Polizei jeden wegweisen, solange die Behörde nicht selbst eingeschritten ist. Ebenso, wer bei einem Einsatz selbst gefährdet ist, und an anfälligen Stellen ohne allgemeinen Zugang. -/
theorem spg_wegweisung_gefahr :
    (Grund.gefahrenbereich ja false).traegt = ja ∧ (Grund.gefahrenbereich ja true).traegt = nein ∧ (Grund.gefahrenbereich nein false).traegt = nein ∧
    (Grund.polizeieinsatz ja).traegt = ja ∧ (Grund.polizeieinsatz nein).traegt = nein ∧
    (Grund.anlage ja ja false).traegt = ja ∧ (Grund.anlage ja ja true).traegt = nein ∧ (Grund.anlage nein ja false).traegt = nein ∧ (Grund.anlage ja nein false).traegt = nein := by
  decide

/-- Befund: Vom fremden Grundstück weist die Polizei nach Abs 5 nur auf Verlangen des Besitzers weg, und nur bei einem schwerwiegenden Eingriff. -/
theorem spg_wegweisung_besitzer :
    (Grund.fremderBesitz ja ja ja true).traegt = ja ∧ (Grund.fremderBesitz ja ja ja false).traegt = nein ∧ (Grund.fremderBesitz nein ja ja true).traegt = nein ∧
    (Grund.fremderBesitz ja nein ja true).traegt = nein ∧ (Grund.fremderBesitz ja ja nein true).traegt = nein := by
  decide

/-- Befund: Wer nicht geht, verletzt die Wegweisung. Ob man wiederkommen darf, regelt § 38 nicht. -/
theorem spg_wegweisung_zurueckkommen :
    Danach.bleibt.verletzt = ja ∧ Danach.kommtZurueck.verletzt = offen ∧ Danach.anderswo.verletzt = nein := by
  decide

/-- Auch bei einem Grund muss die Wegweisung verhältnismäßig sein. -/
theorem spg_wegweisung_verhaeltnismaessig :
    darfWegweisen (.stoerung ja ja nein) ja = ja ∧ darfWegweisen (.stoerung ja ja nein) nein = nein ∧ darfWegweisen (.stoerung ja nein nein) ja = nein := by
  decide

end AustrianLawLean.SPG.Wegweisung
