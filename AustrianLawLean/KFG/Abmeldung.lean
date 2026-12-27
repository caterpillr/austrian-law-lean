import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KFG.Zulassung

/-!
# Auto abmelden und Ende der Zulassung (§§ 37 Abs 2c und 3, 43, 44 Abs 4 und 5, 44a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 37 (`NOR40279585`), § 43 (`NOR40277026`), § 44 (`NOR40273762`), § 44a (`NOR40213178`).

* **Abgemeldet** ist ein Auto erst, wenn auch Zulassungsschein und Kennzeichentafeln abgegeben sind. Sind sie weg, genügt es, den Verlust glaubhaft zu machen.
* **Wer?** Der Zulassungsbesitzer; mehrere nur gemeinsam. Der Käufer eines Gebrauchtwagens kann das Auto des Verkäufers nicht abmelden.
* **Wann?** Spätestens zugleich mit dem Anlass, etwa dem Verkauf oder dem Umzug zu einer anderen Behörde.
* **Verschrottung:** Bei Pkw, Klein-Lkw und dreirädrigen Kraftfahrzeugen braucht man einen Verwertungsnachweis.
* **Seit wann:** § 44a (Aussetzung) gilt seit 20. Mai 2018. § 44 in der heutigen Fassung gilt seit 1. Juli 2026; Abs 3 bis 5 lauteten davor in den gerechneten Teilen gleich (verglichen am 1. Jänner 2023 und am 30. Juni 2026).
* **Aufhebung durch die Behörde:** Sie wirkt ab der Vollstreckbarkeit. Bei Verkehrsunsicherheit und fehlender Versicherung ist das sofort nach der Zustellung.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `KFG 1967 §43` und `§44a`, nur Rechtssätze): § 43 beim VwGH 44 Treffer, OGH 3, VfGH 2; § 44a keine. Die Rechtssätze sind gelesen. Tragend:

* **VwGH 82/11/0135, 20. 6. 1984** (`ECLI:AT:VWGH:1984:1982110135.X01` und `X02`): Zwei Zulassungsbesitzer können nur gemeinsam abmelden. »Erst damit und nicht schon auf Grund der Abmeldung allein erlischt die Zulassung«, nämlich mit der Ablieferung von Schein und Tafeln.
* **VwGH 88/02/0177, 22. 2. 1989** (`ECLI:AT:VWGH:1989:1988020177.X01`): Ohne Schein genügt es, seinen Verlust glaubhaft zu machen.
* **VwGH 86/03/0201, 29. 4. 1987** (`ECLI:AT:VWGH:1987:1986030201.X03`): Die Pflicht ist verletzt, »wenn die Abmeldung nicht spätestens gleichzeitig mit dem Eintritt einer der in lit a bis lit d angeführten Tatbestände erstattet wird«.
* **VwGH 85/11/0290, 9. 4. 1986** (`ECLI:AT:VWGH:1986:1985110290.X01`): Das Kennzeichen wird nach einer Abmeldung freigehalten, nicht nach einer Aufhebung.
* **VwGH 2001/02/0029, 11. 5. 2004** (`ECLI:AT:VWGH:2004:2001020029.X01` und `X02`): Die Aufhebung wirkt ab der Vollstreckbarkeit, in den Fällen des § 44 Abs 3 sofort. Der Bescheid muss zugestellt sein.
* **OGH 7 Ob 22/73, 25. 4. 1973** (RS0065469): Die Abmeldung beendet den Haftpflichtvertrag grundsätzlich nicht.
* **OGH 11 Os 142/87, 2. 12. 1987** (RS0065867): Wer nach der Abmeldung durch den Verkäufer die Tafeln als gestohlen anzeigt, um weiterzufahren, und dabei weiß, dass der Verkäufer sie abgenommen und abgegeben hat, macht sich strafbar (§ 298 StGB).

## Zweifel

* **Käufer mit Vollmacht:** Eine Vollmacht des Zulassungsbesitzers prüft das Modell nicht; er selbst ist dann der, der abmeldet.
* **Verkauf an jemanden, der das Auto ins Ausland bringt oder zerlegt:** Ob es damit „endgültig aus dem Verkehr gezogen“ ist, muss der Antragsteller erklären. Das Modell nimmt die Erklärung als gegeben.
* **Aussetzung nach § 44a:** „kann“. Die Behörde entscheidet, daher `offen`.

## Nicht modelliert

* @nicht-modelliert 10011384/p43/abs1/satz4: Keine Entschädigung für die Tafeln.
* @nicht-modelliert 10011384/p43/abs1/satz5: Verständigung der Interessenvertretung.
* @nicht-modelliert 10011384/p43/abs1a/satz2: Vernichtung des Genehmigungsdokuments.
* @nicht-modelliert 10011384/p43/abs1a/satz3: Erklärung, ob das Fahrzeug endgültig aus dem Verkehr kommt.
* @nicht-modelliert 10011384/p43/abs1a/satz4: Eintragung in die Datenbank.
* @nicht-modelliert 10011384/p43/abs1b: Halbjährliche Daten an das Umweltministerium.
* @nicht-modelliert 10011384/p43/abs2/satz1: Vorlage des Genehmigungsdokuments.
* @nicht-modelliert 10011384/p43/abs2/satz2: Bestätigung der Abmeldung.
* @nicht-modelliert 10011384/p43/abs2/satz4: Vermerk auf dem Schein und seine Rückgabe.
* @nicht-modelliert 10011384/p43/abs2/satz5: Lochung der Karte.
* @nicht-modelliert 10011384/p43/abs2/satz6: Bestätigung auf Teil II.
* @nicht-modelliert 10011384/p43/abs2/satz7: Rückgabe beider Teile.
* @nicht-modelliert 10011384/p43/abs7: Abwickler verständigen die Behörde von der Auflösung der Gesellschaft; eine Frist steht dort nicht.
* @nicht-modelliert 10011384/p44/abs4/satz3: Keine Entschädigung.
* @nicht-modelliert 10011384/p44/abs5/satz1: Bestätigung der Aufhebung.
* @nicht-modelliert 10011384/p37/abs2b: Zulassungsbestätigung und Genehmigungsdokument.
* @nicht-modelliert 10011384/p37/abs2c/satz4: Bezeichnung als Duplikat.
* @nicht-modelliert 10011384/p37/abs3/satz1: Auflagen aus der Genehmigung.
* @nicht-modelliert 10011384/p37/abs3/satz3: Sattelzug und Anhänger einzeln.
* @nicht-modelliert 10011384/p37/abs3/satz4: Hinweis auf den aufgehobenen Abs 4.
* Wann man abmelden muss (§ 43 Abs 4), rechnet `KFG.Zulassung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 37, 43, 44, 44a KFG: Auto abmelden, wer und wann, Verwertungsnachweis, Kennzeichen behalten, Wirkung der Aufhebung, verlorenes Genehmigungsdokument | `abmeldung_erst_mit_tafeln`, `kaeufer_kann_nicht_abmelden`, `abmeldung_spaetestens_am_tag`, `aufhebung_wirkt_ab`

namespace AustrianLawLean.KFG.Abmeldung

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Abmelden (§ 43 Abs 1, 1a, 2 und 5) -/

/-- Was mit dem Zulassungsschein oder den Tafeln geschehen ist. -/
inductive Verbleib where
  | abgeliefert
  /-- Verlust oder Untergang glaubhaft gemacht. -/
  | verlustGlaubhaft
  | nichtAbgeliefert
  deriving DecidableEq, Repr

/-- § 43 Abs 1 Satz 1 und 2, Abs 2 Satz 3: Ist die Zulassung durch die Abmeldung erloschen? `vonAllen`: Alle Zulassungsbesitzer haben abgemeldet.
    * @key 10011384/p43/abs1/satz1
    * @key 10011384/p43/abs1/satz2
    * @key 10011384/p43/abs2/satz3 -/
def zulassungErloschen (vonAllen : Bool) (schein tafeln : Verbleib) : Bool :=
  vonAllen && schein != .nichtAbgeliefert && tafeln != .nichtAbgeliefert

/-- § 43 Abs 1 Satz 3: Die Scheckkarte war bei der Abmeldung noch nicht zugestellt. Muss man sie nach Erhalt unverzüglich entwerten lassen?
    * @key 10011384/p43/abs1/satz3 -/
def karteEntwertenLassen (abgemeldet karteDanachZugestellt : Bool) : Bool := abgemeldet && karteDanachZugestellt

/-- Wer das Auto abmelden will. -/
inductive Wer where
  /-- Einziger Zulassungsbesitzer oder alle gemeinsam. -/
  | zulassungsbesitzer
  | einerVonMehreren
  /-- Käufer, ohne dass der Verkäufer das Auto auf Raten oder in Miete hatte. -/
  | kaeufer
  /-- Rechtmäßiger Besitzer, etwa die Leasingfirma; der Zulassungsbesitzer hatte das Auto auf Raten, in Miete oder im Leasing und hat es nicht mehr. `glaubhaft`: Der Besitz ist glaubhaft gemacht; `schonAbgemeldet`: Der Zulassungsbesitzer hat selbst abgemeldet. -/
  | besitzerNachRatenkaufOderMiete (glaubhaft schonAbgemeldet : Bool)
  deriving DecidableEq, Repr

/-- § 43 Abs 1 und 5: Darf diese Person abmelden?
    * @key 10011384/p43/abs5 -/
def darfAbmelden : Wer → Bool
  | .zulassungsbesitzer => true
  | .einerVonMehreren | .kaeufer => false
  | .besitzerNachRatenkaufOderMiete glaubhaft schonAbgemeldet => glaubhaft && !schonAbgemeldet

/-- § 43 Abs 4: Wurde rechtzeitig abgemeldet? Der Tag der Abmeldung darf nicht nach dem Tag des Anlasses liegen (VwGH 86/03/0201).
    * @key 10011384/p43/abs4/satz1 -/
def rechtzeitigAbgemeldet (anlass abmeldung : Datum) : Bool := Datum.le abmeldung anlass

/-- Fahrzeugklasse für den Verwertungsnachweis. -/
inductive Klasse where
  /-- Pkw (M1). -/
  | m1
  /-- Lkw bis 3,5 t (N1). -/
  | n1
  /-- Dreirädriges Kraftfahrzeug, das kein dreirädriges Kraftrad ist. -/
  | dreiraedrig
  /-- Alle anderen, etwa Motorräder, schwere Lkw und Anhänger. -/
  | andere
  deriving DecidableEq, Repr

/-- § 43 Abs 1a Satz 1: Braucht man zum Abmelden einen Verwertungsnachweis? `endgueltig`: Das Fahrzeug wird endgültig aus dem Verkehr gezogen.
    * @key 10011384/p43/abs1a/satz1 -/
def verwertungsnachweisNoetig (k : Klasse) (endgueltig : Bool) : Bool := endgueltig && k != .andere

/-- § 43 Abs 2a: Braucht man bei der nächsten Zulassung eine positive besondere Überprüfung nach § 56?
    * @key 10011384/p43/abs2a -/
def ueberpruefungBeiNeuzulassung (angeordnet abgemeldet : Bool) : Bool := angeordnet && abgemeldet

/-- Wodurch das Kennzeichen frei wird. -/
inductive Ende where
  | abmeldung
  | ummeldungAufWechselkennzeichen
  | zuweisungWunschkennzeichen
  /-- Aufhebung der Zulassung durch die Behörde. -/
  | aufhebung
  deriving DecidableEq, Repr

/-- § 43 Abs 3: Wird das alte Kennzeichen auf Antrag freigehalten? Seit 1. Mai 2023 zwölf Monate, davor sechs. Bis wann nach heutigem Recht, rechnet `KFG.Zulassung.freihaltungEnde`.
    * @key 10011384/p43/abs3 -/
def kennzeichenFreihalten (e : Ende) (antrag : Bool) : Bool := antrag && e != .aufhebung

/-- § 43 Abs 8: Muss nach einer Umgründung nach dem Umgründungssteuergesetz ab- und neu angemeldet werden? `gleicheBehoerde`: Die örtliche Zuständigkeit ändert sich nicht. Ist das nicht der Fall, sagt Abs 8 nicht, was gilt.
    * @key 10011384/p43/abs8 -/
def umgruendungNeuAnmelden (gleicheBehoerde : Bool) : Wertung := if gleicheBehoerde then .nein else .offen

/-- § 37 Abs 3 Satz 2: Darf das Fahrzeug nach dem Umzug zu einer anderen Behörde wieder zugelassen werden? Sicher nicht, bevor der alte Schein und die alten Tafeln abgeliefert sind. Sonst `offen`: Die Zulassung hat weitere Voraussetzungen, und verlorene Tafeln nennt Satz 2 nicht.
    * @key 10011384/p37/abs3/satz2 -/
def nachUmzugZulassbar (schein tafeln : Verbleib) : Wertung := if schein = .nichtAbgeliefert ∨ tafeln = .nichtAbgeliefert then .nein else .offen

/-! ### Aufhebung und Aussetzung (§§ 44, 44a) -/

/-- § 44 Abs 5 Satz 2 mit Abs 3: Ab welchem Tag ist die Zulassung aufgehoben? `zugestellt`: Tag der Zustellung des Bescheids; `vollstreckbar`: Tag, an dem er sonst vollstreckbar wird. `none`: noch nicht.
    * @key 10011384/p44/abs5/satz2 -/
def aufgehobenAb (g : Zulassung.Grund) (zugestellt vollstreckbar : Option Datum) : Option Datum :=
  match zugestellt with
  | none => none
  | some z => if Zulassung.ohneAufschiebendeWirkung g then some z else vollstreckbar

/-- § 44 Abs 4: Muss der bisherige Zulassungsbesitzer Schein und Tafeln unverzüglich abliefern? `zeitablauf`: Die Zulassung ist durch Zeitablauf erloschen.
    * @key 10011384/p44/abs4/satz1
    * @key 10011384/p44/abs4/satz2 -/
def tafelnAbliefern (aufgehobenSeit : Option Datum) (zeitablauf : Bool) (heute : Datum) : Bool :=
  zeitablauf || (match aufgehobenSeit with | some d => Datum.le d heute | none => false)

/-- § 44a Abs 1: Darf die Behörde die Zulassung aussetzen, weil bei der Begutachtung Mängel mit Gefahr im Verzug gemeldet wurden? Sie kann, muss aber nicht. `none`: vor dem 20. Mai 2018.
    * @key 10011384/p44a/abs1 -/
def aussetzung (gefahrGemeldet : Bool) (heute : Datum) : Option Wertung :=
  if Datum.lt heute ⟨2018, 5, 20⟩ then none else some (if gefahrGemeldet then .offen else .nein)

/-- § 44a Abs 2: Sind Schein und Tafeln wieder auszufolgen?
    * @key 10011384/p44a/abs2 -/
def aussetzungBeenden (maengelBehoben positivesGutachten : Bool) : Bool := maengelBehoben && positivesGutachten

/-! ### Verlorenes Genehmigungsdokument (§ 37 Abs 2c) -/

/-- Wer das Duplikat herstellt. -/
inductive Duplikat where
  /-- Die Zulassungsstelle aus der Genehmigungsdatenbank. -/
  | zulassungsstelle
  /-- Der Aussteller des bisherigen Nachweises; die Zulassungsstelle verbindet es mit der Bestätigung. -/
  | aussteller
  | keines
  deriving DecidableEq, Repr

/-- § 37 Abs 2c: Duplikat des Typenscheins oder eines anderen Genehmigungsdokuments. `inDatenbank`: Alle Daten stehen in der Genehmigungsdatenbank; `unbedenklich`: Die Abfrage hat bestätigt, dass nichts gegen ein Duplikat spricht.
    * @key 10011384/p37/abs2c/satz1
    * @key 10011384/p37/abs2c/satz2
    * @key 10011384/p37/abs2c/satz3 -/
def duplikat (verlustGlaubhaft inDatenbank unbedenklich : Bool) : Duplikat :=
  if !verlustGlaubhaft then .keines else if !inDatenbank then .aussteller else if unbedenklich then .zulassungsstelle else .keines

/-! ### Sätze -/

/-- **Erst mit Schein und Tafeln:** Wer nur Bescheid gibt, hat das Auto nicht abgemeldet. Verlorene Tafeln sind kein Hindernis, wenn der Verlust glaubhaft ist. -/
theorem abmeldung_erst_mit_tafeln :
    zulassungErloschen true .abgeliefert .abgeliefert = true ∧ zulassungErloschen true .abgeliefert .nichtAbgeliefert = false ∧ zulassungErloschen true .nichtAbgeliefert .abgeliefert = false ∧
    zulassungErloschen true .verlustGlaubhaft .verlustGlaubhaft = true ∧ zulassungErloschen false .abgeliefert .abgeliefert = false := by decide

/-- **Karte kommt nach der Abmeldung:** entwerten lassen. -/
theorem spaete_karte_entwerten : karteEntwertenLassen true true = true ∧ karteEntwertenLassen false true = false ∧ karteEntwertenLassen true false = false := by decide

/-- **Käufer und einzelne Mitbesitzer** können nicht abmelden. Eine Leasingfirma kann es, wenn der Kunde das Auto nicht mehr hat und es nicht selbst abmeldet. -/
theorem kaeufer_kann_nicht_abmelden :
    darfAbmelden .kaeufer = false ∧ darfAbmelden .einerVonMehreren = false ∧ darfAbmelden .zulassungsbesitzer = true ∧ darfAbmelden (.besitzerNachRatenkaufOderMiete true false) = true ∧
    darfAbmelden (.besitzerNachRatenkaufOderMiete false false) = false ∧ darfAbmelden (.besitzerNachRatenkaufOderMiete true true) = false := by decide

/-- **Verkauf am 10. März 2027:** Die Abmeldung am selben Tag oder davor ist rechtzeitig, am 11. März nicht mehr. -/
theorem abmeldung_spaetestens_am_tag :
    rechtzeitigAbgemeldet ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = true ∧ rechtzeitigAbgemeldet ⟨2027, 3, 10⟩ ⟨2027, 3, 1⟩ = true ∧ rechtzeitigAbgemeldet ⟨2027, 3, 10⟩ ⟨2027, 3, 11⟩ = false := by decide

/-- **Verschrotten:** Verwertungsnachweis für Pkw, Klein-Lkw und dreirädrige Kraftfahrzeuge, nicht für Motorräder und nicht beim Verkauf. -/
theorem verschrotten_mit_nachweis :
    verwertungsnachweisNoetig .m1 true = true ∧ verwertungsnachweisNoetig .n1 true = true ∧ verwertungsnachweisNoetig .dreiraedrig true = true ∧ verwertungsnachweisNoetig .andere true = false ∧ (∀ k, verwertungsnachweisNoetig k false = false) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro k; cases k <;> rfl

/-- **Altes Kennzeichen behalten:** auf Antrag, aber nicht nach einer Aufhebung durch die Behörde. -/
theorem kennzeichen_nicht_nach_aufhebung :
    kennzeichenFreihalten .abmeldung true = true ∧ kennzeichenFreihalten .ummeldungAufWechselkennzeichen true = true ∧ kennzeichenFreihalten .zuweisungWunschkennzeichen true = true ∧
    kennzeichenFreihalten .aufhebung true = false ∧ kennzeichenFreihalten .abmeldung false = false := by decide

/-- **Neue Zulassung:** Eine angeordnete Überprüfung entfällt durch die Abmeldung nicht. Nach dem Umzug müssen zuerst Schein und Tafeln zurück. -/
theorem neue_zulassung_huerden :
    ueberpruefungBeiNeuzulassung true true = true ∧ ueberpruefungBeiNeuzulassung false true = false ∧ ueberpruefungBeiNeuzulassung true false = false ∧
    nachUmzugZulassbar .abgeliefert .abgeliefert = .offen ∧ nachUmzugZulassbar .abgeliefert .verlustGlaubhaft = .offen ∧ nachUmzugZulassbar .abgeliefert .nichtAbgeliefert = .nein ∧ nachUmzugZulassbar .nichtAbgeliefert .abgeliefert = .nein ∧
    umgruendungNeuAnmelden true = .nein ∧ umgruendungNeuAnmelden false = .offen := by decide

/-- **Aufhebung:** Bescheid zugestellt am 1. März 2027, vollstreckbar am 30. März. Bei einem verkehrsunsicheren oder nicht versicherten Auto wirkt sie ab dem 1. März, bei missachteten Auflagen ab dem 30. März. Ohne Zustellung wirkt sie nie. -/
theorem aufhebung_wirkt_ab :
    aufgehobenAb .unsicherOderZuVielEmission (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 30⟩) = some ⟨2027, 3, 1⟩ ∧ aufgehobenAb .keinHaftenderVersicherer (some ⟨2027, 3, 1⟩) none = some ⟨2027, 3, 1⟩ ∧
    aufgehobenAb .auflagenMissachtet (some ⟨2027, 3, 1⟩) (some ⟨2027, 3, 30⟩) = some ⟨2027, 3, 30⟩ ∧ aufgehobenAb .auflagenMissachtet (some ⟨2027, 3, 1⟩) none = none ∧
    (∀ g v, aufgehobenAb g none v = none) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro g v; rfl

/-- **Tafeln abliefern:** ab dem Tag, an dem die Aufhebung wirkt, oder wenn die Zulassung abgelaufen ist. -/
theorem tafeln_abliefern_ab :
    tafelnAbliefern (some ⟨2027, 3, 30⟩) false ⟨2027, 3, 30⟩ = true ∧ tafelnAbliefern (some ⟨2027, 3, 30⟩) false ⟨2027, 3, 29⟩ = false ∧ tafelnAbliefern none false ⟨2027, 3, 30⟩ = false ∧ tafelnAbliefern none true ⟨2027, 3, 30⟩ = true := by decide

/-- **Gefahr im Verzug beim Pickerl:** Die Behörde kann die Tafeln abnehmen. Zurück gibt es sie mit behobenen Mängeln und positivem Gutachten. -/
theorem aussetzung_gefahr_im_verzug :
    aussetzung true ⟨2018, 5, 20⟩ = some .offen ∧ aussetzung false ⟨2027, 3, 1⟩ = some .nein ∧ aussetzung true ⟨2018, 5, 19⟩ = none ∧ aussetzungBeenden true true = true ∧ aussetzungBeenden true false = false ∧ aussetzungBeenden false true = false := by decide

/-- **Typenschein verloren:** Die Zulassungsstelle macht das Duplikat, wenn alle Daten gespeichert sind und nichts dagegenspricht, sonst der Aussteller. -/
theorem duplikat_beispiele :
    duplikat true true true = .zulassungsstelle ∧ duplikat true true false = .keines ∧ duplikat true false true = .aussteller ∧ duplikat false true true = .keines := by decide

end AustrianLawLean.KFG.Abmeldung
