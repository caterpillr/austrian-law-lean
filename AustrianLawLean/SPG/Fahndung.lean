import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wann sucht die Polizei nach jemandem? (§ 24 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 24 (`NOR40239007`) in Kraft ab 7. März 2023.

* **Vermisste:** Die Polizei sucht, wenn zu befürchten ist, dass jemand sich das Leben nimmt oder Opfer einer Gewalttat oder eines Unfalls wurde.
* **Kranke Menschen:** Sie sucht auch, wenn jemand wegen einer psychischen Beeinträchtigung hilflos ist oder andere ernstlich gefährdet.
* **Kinder:** Sie sucht, wenn die Erziehungsberechtigten oder ein Gericht sie um Mitwirkung ersuchen.
* **Festnahme:** Sie sucht nach Menschen, gegen die eine Festnahmeanordnung besteht.
* **Gegenstände:** Sie sucht gestohlene Sachen und solche, die sie zur Klärung eines Angriffs braucht.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 24 SPG; beim VfGH gab es keinen Treffer.

* **VwGH 2000/01/0018** (Dokumentnummer `JWR_2000010018_20010130X02`): Bei der Fahndung geht es »lediglich um die Ermittlung des Aufenthaltsortes eines Menschen, nach dem gesucht wird«. Wer vor den Beamten steht, dessen Daten sie nur abfragen, nach dem wird nicht gefahndet.
* **VwGH 2007/05/0266** (Dokumentnummer `JWR_2007050266_20090430X02`): Die Fahndung wegen einer Festnahmeanordnung »ist auch eine Aufgabe im Rahmen der Vorbeugung gerichtlich strafbarer Handlungen«.

## Befunde

* **Keine Wartefrist** (`spg_vermisst`): Das Gesetz nennt keine 24 Stunden und keine andere Frist. Es zählt nur, was zu befürchten ist.
* **Erwachsene dürfen gehen** (`spg_vermisst`): Ist jemand bloß verschwunden und nichts Schlimmes zu befürchten, ist das für sich allein kein Grund für die Fahndung.
* **Verloren ist nicht gestohlen** (`spg_sachenfahndung`): Für eine bloß verlorene Sache begründet § 24 keine Fahndungsaufgabe. Zuständig ist die Fundbehörde.

## Auslegung

* **Jugendliche:** Ob ein Kind oder Jugendlicher gesucht wird, richtet sich nach Z 4 oder, wenn Schlimmes zu befürchten ist, nach Z 2. Das Modell lässt beide Gründe nebeneinander gelten.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* Was die Polizei bei der Suche darf, etwa Veröffentlichung von Fotos oder Ortung des Handys (§§ 53, 53b, 68 SPG).
* Ob die Voraussetzungen des Ersuchens nach § 162 Abs 1 ABGB oder nach dem Außerstreitgesetz vorliegen, ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 SPG, VwGH 2000/01/0018, 2007/05/0266 | `spg_vermisst`, `spg_personenfahndung`, `spg_sachenfahndung`

namespace AustrianLawLean.SPG.Fahndung

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-- Was über einen Menschen bekannt ist, dessen Aufenthalt gesucht wird. -/
structure Gesuchter where
  /-- Anordnung zur Festnahme nach Art 4 Abs 1, 2 oder 4 des Bundesverfassungsgesetzes über den Schutz der persönlichen Freiheit. -/
  festnahmeanordnung : Bool
  /-- Der Mensch ist abgängig. -/
  abgaengig : Bool
  /-- Zu befürchten ist Selbstmord, eine Gewalttat oder ein Unfall. -/
  schlimmesZuBefuerchten : Wertung
  psychischBeeintraechtigt : Wertung
  /-- Deshalb hilflos. -/
  hilflos : Wertung
  /-- Er gefährdet deshalb Leben oder Gesundheit anderer ernstlich und erheblich. -/
  gefaehrdetAndere : Wertung
  /-- Ein Ersuchen, den Aufenthalt eines Minderjährigen zu ermitteln (§ 162 Abs 1 ABGB, § 107 Abs 3 Z 4 oder § 111c AußStrG). -/
  ersuchenFuerMinderjaehrigen : Bool
  /-- Eine gerichtliche Verfügung zum Wohl einer vertretenen Person (§ 259 Abs 4 ABGB). -/
  verfuegungZumWohl : Bool
  deriving DecidableEq, Repr

/-- Ausgangspunkt der Beispiele: Kein Grund für eine Fahndung liegt vor. -/
def beispielOhneGrund : Gesuchter :=
  { festnahmeanordnung := false, abgaengig := false, schlimmesZuBefuerchten := nein, psychischBeeintraechtigt := nein, hilflos := nein,
    gefaehrdetAndere := nein, ersuchenFuerMinderjaehrigen := false, verfuegungZumWohl := false }

/-- § 24 Abs 1: Muss die Polizei nach diesem Menschen fahnden? Einer der Gründe genügt.
    * @key p24/abs1/satz1
    * @key p24/abs1/z1
    * @key p24/abs1/z2
    * @key p24/abs1/z3
    * @key p24/abs1/z4
    * @key p24/abs1/z5 -/
def Gesuchter.fahndung (g : Gesuchter) : Wertung :=
  oder (ofBool (g.festnahmeanordnung || g.ersuchenFuerMinderjaehrigen || g.verfuegungZumWohl))
    (oder (und (ofBool g.abgaengig) g.schlimmesZuBefuerchten) (und g.psychischBeeintraechtigt (oder g.hilflos g.gefaehrdetAndere)))

/-- § 24 Abs 2: Muss die Polizei nach der Sache suchen? `entzogen`: durch einen gefährlichen Angriff gegen das Vermögen weggenommen. `zurKlaerungNoetig`: zur Klärung eines gefährlichen Angriffs benötigt.
    * @key p24/abs2 -/
def sachenfahndung (entzogen zurKlaerungNoetig : Wertung) : Wertung := oder entzogen zurKlaerungNoetig

/-- Befund: Nach einem Vermissten wird gesucht, wenn Schlimmes zu befürchten ist. Verschwunden sein allein genügt nicht. -/
theorem spg_vermisst :
    ({ beispielOhneGrund with abgaengig := true, schlimmesZuBefuerchten := ja } : Gesuchter).fahndung = ja ∧ ({ beispielOhneGrund with abgaengig := true } : Gesuchter).fahndung = nein ∧
    ({ beispielOhneGrund with schlimmesZuBefuerchten := ja } : Gesuchter).fahndung = nein ∧ ({ beispielOhneGrund with abgaengig := true, schlimmesZuBefuerchten := offen } : Gesuchter).fahndung = offen := by
  decide

/-- Die anderen Gründe: Festnahmeanordnung, Ersuchen für ein Kind, Verfügung des Gerichts, psychische Beeinträchtigung mit Hilflosigkeit oder Gefahr für andere. -/
theorem spg_personenfahndung :
    ({ beispielOhneGrund with festnahmeanordnung := true } : Gesuchter).fahndung = ja ∧ ({ beispielOhneGrund with ersuchenFuerMinderjaehrigen := true } : Gesuchter).fahndung = ja ∧
    ({ beispielOhneGrund with verfuegungZumWohl := true } : Gesuchter).fahndung = ja ∧ ({ beispielOhneGrund with psychischBeeintraechtigt := ja, hilflos := ja } : Gesuchter).fahndung = ja ∧
    ({ beispielOhneGrund with psychischBeeintraechtigt := ja, gefaehrdetAndere := ja } : Gesuchter).fahndung = ja ∧ ({ beispielOhneGrund with psychischBeeintraechtigt := ja } : Gesuchter).fahndung = nein ∧
    ({ beispielOhneGrund with hilflos := ja } : Gesuchter).fahndung = nein ∧ beispielOhneGrund.fahndung = nein := by
  decide

/-- Befund: Suchen muss die Polizei gestohlene Sachen und Beweismittel. Für bloß verlorene verlangt § 24 das nicht. -/
theorem spg_sachenfahndung : sachenfahndung ja nein = ja ∧ sachenfahndung nein ja = ja ∧ sachenfahndung nein nein = nein := by decide

end AustrianLawLean.SPG.Fahndung
