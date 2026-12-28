import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KFG.Abmeldung

/-!
# Typenschein, Duplikat und Genehmigungsdatenbank (§§ 30, 30a und 31 Abs 8 KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 30 (`NOR40277013`), § 30a (`NOR40279584`), § 31 (`NOR40277015`), § 31a (`NOR40251897`).

* **Typenschein verloren:** Stehen alle Daten in der Genehmigungsdatenbank, macht die Zulassungsstelle das Duplikat (§ 37 Abs 2c, siehe `KFG.Abmeldung`). Sonst stellt der Hersteller oder sein Vertreter einen neuen Typenschein aus. Dafür braucht er die Zustimmung der Behörde am Wohnsitz und eine Abfrage, ob das Auto unbedenklich ist.
* **Alte Autos:** Wurde das Auto vor dem 1. Juli 2007 erstmals zugelassen, kann beim Hersteller die Abfrage entfallen, die Zustimmung nicht.
* **Verkauf nach Umbau:** Wurden wesentliche Merkmale verändert, darf der Typenschein nicht an den Käufer weitergegeben werden. Er ist vorher bei der Behörde abzugeben.
* **Falsche Daten:** Ist das Auto zugelassen, ändert nur der Landeshauptmann die Daten, und nur auf Antrag. Die Zulassungsstelle darf das nicht.
* **Eigentum:** Für den Kauf ist der Typenschein nicht entscheidend.
* **Seit wann:** § 30 gilt in dieser Fassung seit 24. April 2026. Für § 30a galt am 29. Juli 2026 dasselbe; geändert wurde dann nur, welche Finanzbehörden eine Sperre verfügen. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH `KFG 1967 §30` 2 Treffer, `§30a` 6, OGH und VfGH je 0, alle gelesen. Der Satz des OGH stammt aus der Suche zu `§31`.

* **OGH RS0011135, 20. 12. 2016** (`ECLI:AT:OGH0002:1976:RS0011135`): Der Käufer wird auch ohne Typenschein Eigentümer. Der Typenschein allein macht ihn umgekehrt nicht dazu.
* **VwGH Ro 2016/16/0001, 24. 1. 2017** (`ECLI:AT:VWGH:2017:RO2016160001.J01`): Eine Sperre in der Datenbank wegen der Steuer kann nur die Finanz veranlassen. Wer die Normverbrauchsabgabe zurückhaben will, muss sie nicht gesondert beantragen (`J02`).

## Zweifel

* **Doppelte Verneinung:** Die Behörde stimmt zu, „wenn keine Bedenken dagegen bestehen, dass nach dem Fahrzeug nicht als gestohlen gefahndet wird“. Das Modell liest: wenn nichts auf einen Diebstahl hindeutet.
* **Datenauszug:** Für das Duplikat eines Datenauszugs verlangt § 30a Abs 4b die Abfrage immer, ebenso § 37 Abs 2c bei der Zulassungsstelle. Die Ausnahme für alte Autos fehlt an beiden Stellen.
* **Löschen nach zehn Jahren:** Die Daten „können“ gelöscht werden. Das Modell nennt den frühesten Tag.

## Nicht modelliert

* @nicht-modelliert 10011384/p30/abs1: Der Hersteller stellt für jedes Auto einen Typenschein aus.
* @nicht-modelliert 10011384/p30/abs1a/satz2: Anmerkung des RIS.
* @nicht-modelliert 10011384/p30/abs2: Muster und Fälschungsschutz.
* @nicht-modelliert 10011384/p30/abs3: Verlust der Vertretung.
* @nicht-modelliert 10011384/p30/abs4/satz1: Verzeichnis der ausgestellten Typenscheine.
* @nicht-modelliert 10011384/p30/abs5/satz4: Angabe der Vorbesitzer.
* @nicht-modelliert 10011384/p30/abs5/satz5: Eintrag der Vorbesitzer.
* @nicht-modelliert 10011384/p30/abs5/satz7: Hinweis auf § 33 bei einem umgebauten Auto.
* @nicht-modelliert 10011384/p30/abs5/satz8: Der neue Typenschein ist als Duplikat zu bezeichnen.
* @nicht-modelliert 10011384/p30/abs5/satz9: Muster des Duplikats.
* @nicht-modelliert 10011384/p30/abs5/satz10: Verweis auf § 30a Abs 4a.
* @nicht-modelliert 10011384/p30/abs6: Verbot für unzuverlässige Aussteller.
* @nicht-modelliert 10011384/p30/abs7: Heeresfahrzeuge.
* @nicht-modelliert 10011384/p30a/abs1: Wer die Datenbank führt und was darin steht.
* @nicht-modelliert 10011384/p30a/abs2: Zugriff der Behörden und Zulassungsstellen.
* @nicht-modelliert 10011384/p30a/abs3: Inhalt der Genehmigungsdaten.
* @nicht-modelliert 10011384/p30a/abs4: Wer die Daten erstmals einträgt.
* @nicht-modelliert 10011384/p30a/abs4a: Autos, die nach einer Zulassung im Ausland zurückkommen.
* @nicht-modelliert 10011384/p30a/abs5: Typendaten bei kleinen Stückzahlen.
* @nicht-modelliert 10011384/p30a/abs6: Inhalt der Typendaten.
* @nicht-modelliert 10011384/p30a/abs7/satz2: Mitteilung der Sperre gegen Änderungen.
* @nicht-modelliert 10011384/p30a/abs7/satz4: Tarif für die Änderung; die Höhe steht in einer Verordnung.
* @nicht-modelliert 10011384/p30a/abs8/satz1: Ermächtigung der Hersteller zur Eingabe.
* @nicht-modelliert 10011384/p30a/abs8/z1: Sitz oder Vollmacht.
* @nicht-modelliert 10011384/p30a/abs8/z2: Geeignetes Personal.
* @nicht-modelliert 10011384/p30a/abs8/z3: Kontakt zum Hersteller.
* @nicht-modelliert 10011384/p30a/abs8/z4: Zugang zu den Genehmigungen.
* @nicht-modelliert 10011384/p30a/abs8/z5: Software.
* @nicht-modelliert 10011384/p30a/abs8/z6: Qualitätssicherung.
* @nicht-modelliert 10011384/p30a/abs8/s1/satz1: Vertrauenswürdigkeit.
* @nicht-modelliert 10011384/p30a/abs8/s1/satz2: Anzeige von Änderungen.
* @nicht-modelliert 10011384/p30a/abs8/s1/satz3: Kontrolle durch den Minister.
* @nicht-modelliert 10011384/p30a/abs8/s1/satz4: Anordnungen gegen Mängel.
* @nicht-modelliert 10011384/p30a/abs8/s1/satz5: Pflicht, Anordnungen zu befolgen.
* @nicht-modelliert 10011384/p30a/abs8/s1/satz6: Zulassungssperre durch den Minister.
* @nicht-modelliert 10011384/p30a/abs8/s1/satz7: Widerruf der Ermächtigung.
* @nicht-modelliert 10011384/p30a/abs8/s1/satz8: Anzeige beim Verlust der Vertretung.
* @nicht-modelliert 10011384/p30a/abs8a: Freigabe von Genehmigungsnummern.
* @nicht-modelliert 10011384/p30a/abs9: Sperre für Fahrzeuge, deren Type veraltet ist; zur Ausnahme siehe `KFG.Einzelgenehmigung`.
* @nicht-modelliert 10011384/p30a/abs9a: Sperre durch die Finanz bis zur Zahlung der Abgaben.
* @nicht-modelliert 10011384/p30a/abs10/satz3: Vermerk der Löschung.
* @nicht-modelliert 10011384/p30a/abs11: Ermächtigung für eine Verordnung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 30, 30a, 31 Abs 8 KFG: Typenschein (Duplikat nach Verlust, keine Weitergabe nach großem Umbau) und Genehmigungsdatenbank (wer Daten ändert, wann sie gelöscht werden) | `duplikat_typenschein`, `duplikat_zwei_wege`, `typenschein_nach_umbau`, `datenbank_aendern`, `datenbank_loeschen`

namespace AustrianLawLean.KFG.Typenschein

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)

/-! ### Duplikat nach Verlust -/

/-- Verlorenes Papier. -/
inductive Papier where
  | typenschein
  /-- Bescheid über die Einzelgenehmigung oder EU-Einzelgenehmigungsbogen. -/
  | einzelgenehmigung
  /-- Datenauszug aus der Genehmigungsdatenbank. -/
  | datenauszug
  deriving DecidableEq, Repr

/-- Vor diesem Tag erstmals zugelassene Autos brauchen keine Abfrage. -/
def stichtag : Datum := ⟨2007, 7, 1⟩

/-- §§ 30 Abs 5 Satz 6, 30a Abs 4b, 31 Abs 8, 31a Abs 9: Braucht das Duplikat eine Abfrage, ob das Auto unbedenklich ist? Nicht bei Erstzulassung vor dem 1. Juli 2007. Beim Datenauszug immer.
    * @key 10011384/p30/abs5/satz6
    * @key 10011384/p30a/abs4b
    * @key 10011384/p31/abs8/satz2 -/
def abfrageNoetig (p : Papier) (erstzulassung : Option Datum) : Bool := p == .datenauszug || !erstzulassung.any (fun d => d.lt stichtag)

/-- § 30 Abs 5 Satz 3: Muss die Behörde dem Duplikat zustimmen? Ja, wenn nichts darauf hindeutet, dass das Auto als gestohlen gesucht wird.
    * @key 10011384/p30/abs5/satz3 -/
def zustimmungZuErteilen (diebstahlsverdacht : Wertung) : Wertung := Wertung.nicht diebstahlsverdacht

/-- §§ 30 Abs 5 Satz 1, 2 und 6, 31 Abs 8, 31a Abs 9: Darf das Duplikat ausgestellt werden? Immer nur, wenn der Verlust glaubhaft ist; beim Typenschein auch nur mit Zustimmung der Behörde. Für den Datenauszug nennt § 30a Abs 4b nur die Abfrage als Bedingung; dass ein Duplikat den Verlust voraussetzt, folgt dort aus dem Wort.
    * @key 10011384/p30/abs5/satz1
    * @key 10011384/p30/abs5/satz2
    * @key 10011384/p31/abs8/satz1
    * @key 10011384/p31a/abs9 -/
def duplikatErlaubt (p : Papier) (verlustGlaubhaft zustimmungBehoerde abfrageUnbedenklich : Bool) (erstzulassung : Option Datum) : Bool :=
  (abfrageUnbedenklich || !abfrageNoetig p erstzulassung) && verlustGlaubhaft && (p != .typenschein || zustimmungBehoerde)

/-! ### Verkauf nach Umbau -/

/-- Was beim Verkauf mit dem Typenschein geschieht. -/
inductive BeimVerkauf where
  /-- An den Käufer weitergeben. -/
  | weitergeben
  /-- Vor dem Verkauf bei der Behörde abliefern, die zuletzt den Zulassungsschein ausgestellt hat. -/
  | abliefern
  deriving DecidableEq, Repr

/-- § 30 Abs 1a Satz 1: Was geschieht mit dem Typenschein beim Verkauf? `wesentlichVeraendert`: Wesentliche technische Merkmale der Type wurden verändert.
    * @key 10011384/p30/abs1a/satz1 -/
def beimVerkauf (wesentlichVeraendert : Bool) : BeimVerkauf := if wesentlichVeraendert then .abliefern else .weitergeben

/-! ### Genehmigungsdatenbank -/

/-- Wer Daten in der Datenbank ändern will. -/
inductive Bearbeiter where
  /-- Stelle, die sie eingegeben hat. -/
  | eingeber
  | landeshauptmann
  | zulassungsstelle
  deriving DecidableEq, Repr

/-- § 30a Abs 7: Darf diese Stelle fehlerhafte Daten ändern? Vor der Zulassung in begründeten Fällen, wer sie eingegeben hat. Danach nur der örtlich zuständige Landeshauptmann auf Antrag. Die Zulassungsstelle nie. `zugelassen`: Das Auto wurde in Österreich je zugelassen, auch wenn es jetzt abgemeldet ist.
    * @key 10011384/p30a/abs7/satz1
    * @key 10011384/p30a/abs7/satz3
    * @key 10011384/p30a/abs7/satz5 -/
def darfAendern (b : Bearbeiter) (zugelassen begruendet antrag : Bool) : Bool :=
  match b with
  | .eingeber => !zugelassen && begruendet
  | .landeshauptmann => zugelassen && antrag
  | .zulassungsstelle => false

/-- Anlass für das Löschen. -/
inductive Anlass where
  /-- Letzte Abmeldung oder Aufhebung der Zulassung. -/
  | abgemeldet
  /-- Eingetragen, aber nie in Österreich zugelassen. -/
  | nieZugelassen
  deriving DecidableEq, Repr

/-- § 30a Abs 10: Ab wann dürfen die Daten gelöscht werden? Zehn Jahre nach der Abmeldung oder zwei Jahre nach der Eingabe ohne Zulassung.
    * @key 10011384/p30a/abs10/satz1
    * @key 10011384/p30a/abs10/satz2 -/
def loeschbarAb (a : Anlass) (am : Datum) : Datum :=
  match a with
  | .abgemeldet => am.plusJahre 10
  | .nieZugelassen => am.plusJahre 2

/-- § 30 Abs 4 Satz 2: Bis wann hebt der Aussteller sein Verzeichnis der Typenscheine auf? Zehn Jahre ab dem letzten darin.
    * @key 10011384/p30/abs4/satz2 -/
def verzeichnisBis (letzterTypenschein : Datum) : Datum := letzterTypenschein.plusJahre 10

/-- § 30a Abs 8: Wann endet die Ermächtigung zur Dateneingabe, wenn der Hersteller sie zurücklegt? Zwei Monate nach der Ankündigung.
    * @key 10011384/p30a/abs8/s1/satz9 -/
def ermaechtigungEndet (angekuendigt : Datum) : Datum := angekuendigt.plusMonate 2

/-! ### Sätze -/

/-- **Duplikat des Typenscheins:** Verlust glaubhaft machen, Zustimmung der Behörde, Abfrage ohne Bedenken. Bei Erstzulassung bis 30. Juni 2007 geht es ohne Abfrage, nie aber ohne Zustimmung. -/
theorem duplikat_typenschein :
    duplikatErlaubt .typenschein true true true (some ⟨2015, 5, 1⟩) = true ∧ duplikatErlaubt .typenschein true true false (some ⟨2015, 5, 1⟩) = false ∧ duplikatErlaubt .typenschein true true false (some ⟨2007, 6, 30⟩) = true ∧ duplikatErlaubt .typenschein true true false (some ⟨2007, 7, 1⟩) = false ∧ duplikatErlaubt .typenschein true true false none = false ∧
    duplikatErlaubt .typenschein true false true (some ⟨2005, 1, 1⟩) = false ∧ duplikatErlaubt .typenschein false true true (some ⟨2015, 5, 1⟩) = false ∧ zustimmungZuErteilen .nein = .ja ∧ zustimmungZuErteilen .ja = .nein ∧ zustimmungZuErteilen .offen = .offen := by decide

/-- **Zwei Wege:** Sind die Daten in der Datenbank, macht die Zulassungsstelle das Duplikat, aber auch bei einem alten Auto nur nach der Abfrage. Fehlen sie, geht es zum Aussteller, und dort kann die Abfrage bei einem alten Auto entfallen. -/
theorem duplikat_zwei_wege :
    Abmeldung.duplikat true true true = .zulassungsstelle ∧ Abmeldung.duplikat true true false = .keines ∧ Abmeldung.duplikat true false false = .aussteller ∧ duplikatErlaubt .typenschein true true false (some ⟨2005, 1, 1⟩) = true := by decide

/-- **Andere Papiere:** Das Duplikat der Einzelgenehmigung braucht keine Zustimmung. Beim Datenauszug ist die Abfrage auch für alte Autos nötig. -/
theorem duplikat_andere :
    duplikatErlaubt .einzelgenehmigung true false true (some ⟨2015, 5, 1⟩) = true ∧ duplikatErlaubt .einzelgenehmigung true false false (some ⟨2005, 1, 1⟩) = true ∧ duplikatErlaubt .einzelgenehmigung false false true (some ⟨2015, 5, 1⟩) = false ∧ duplikatErlaubt .datenauszug true false false (some ⟨2005, 1, 1⟩) = false ∧ duplikatErlaubt .datenauszug true false true (some ⟨2015, 5, 1⟩) = true ∧ duplikatErlaubt .datenauszug false false true (some ⟨2015, 5, 1⟩) = false := by decide

/-- **Verkauf nach großem Umbau:** Der alte Typenschein geht nicht an den Käufer, sondern vorher an die Behörde. -/
theorem typenschein_nach_umbau : beimVerkauf true = .abliefern ∧ beimVerkauf false = .weitergeben := by decide

/-- **Falsche Daten:** Nach der Zulassung ändert sie nur der Landeshauptmann auf Antrag. -/
theorem datenbank_aendern :
    darfAendern .landeshauptmann true false true = true ∧ darfAendern .landeshauptmann true true false = false ∧ darfAendern .landeshauptmann false true true = false ∧ darfAendern .eingeber false true false = true ∧ darfAendern .eingeber true true true = false ∧ darfAendern .eingeber false false true = false ∧ darfAendern .zulassungsstelle true true true = false ∧ darfAendern .zulassungsstelle false true true = false := by decide

/-- **Löschen:** frühestens zehn Jahre nach der Abmeldung. Der Aussteller hebt sein Verzeichnis ebenfalls zehn Jahre auf. -/
theorem datenbank_loeschen :
    loeschbarAb .abgemeldet ⟨2026, 5, 4⟩ = ⟨2036, 5, 4⟩ ∧ loeschbarAb .nieZugelassen ⟨2026, 5, 4⟩ = ⟨2028, 5, 4⟩ ∧ verzeichnisBis ⟨2026, 5, 4⟩ = ⟨2036, 5, 4⟩ ∧ ermaechtigungEndet ⟨2026, 5, 4⟩ = ⟨2026, 7, 4⟩ := by decide +kernel

end AustrianLawLean.KFG.Typenschein
