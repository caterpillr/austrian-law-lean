import AustrianLawLean.VbgBergfG.Befugnis

/-!
# Vorarlberger Bergführergesetz: Betrieb der Schulen (§§ 27 Abs 3 und 6, 28, 29 Abs 1 bis 3, 31, 33 Abs 4)

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000436` (Abruf 27. Dezember 2026). Dokumentnummern: § 27 `LVB40039725`,
§ 28 `LVB40039726`, § 29 `LVB40039727`, § 30 `LVB40039728`, § 33 `LVB40039730` (je ab 1. März 2020), § 31 `LVB40011850` (ab 13. Mai
2016).

## Geltungsbeginn

Die Funktionen antworten vor dem 1. März 2020 mit `none` (§ 31: vor dem 13. Mai 2016).

## Wortlaut

* **§ 27 Abs 3:** „Die Bewilligung kann einer Person oder mehreren Personen gemeinsam erteilt werden. Sind es mehrere Personen, so muss
  jede einzelne alle Voraussetzungen erfüllen und ist jede allein für die Einhaltung dieses Gesetzes verantwortlich.“
* **§ 27 Abs 6:** „Die Bezeichnung „Schule für Bergsteigen“, „Schule für Canyoning“, „Schule für Sportklettern“ oder „Schule für
  Wandern“ und andere Bezeichnungen, die auf die Vermittlung von Fertigkeiten und Kenntnissen im Bergsteigen, Begehen von Schluchten,
  Sportklettern oder Bergwandern hinweisen, sind den nach Abs. 1 bewilligten Schulen vorbehalten.“
* **§ 28 Abs 1:** „Der Bewilligungsinhaber hat die Schule gemäß § 27 Abs. 1 selbst zu leiten. Er hat für den Fall der Verhinderung einen
  Stellvertreter zu bestellen. Dieser muss die Voraussetzungen des § 27 Abs. 2 erfüllen.“
* **§ 29 Abs 2:** „Als Lehrkräfte für die bei Schitouren erforderlichen Fertigkeiten und Kenntnissen dürfen auch Schiführer, soweit sie
  aufgrund ihrer Ausbildung und Prüfung (§ 20 Schischulgesetz) dazu qualifiziert sind, eingesetzt werden.“
* **§ 29 Abs 3:** „Bergführeranwärter, Canyoning-Führeranwärter und Sportkletterlehreranwärter dürfen unter der Leitung und Aufsicht von
  Bergführern, Canyoning-Führern und Sportkletterlehrern als Gehilfen für Tätigkeiten entsprechend dem jeweiligen Ausbildungsniveau
  herangezogen werden.“
* **§ 31 Abs 1:** „Der Bewilligungsinhaber darf nur Lehrkräfte und Gehilfen verwenden, die gegen Haftpflicht versichert sind;
  allenfalls hat er eine Haftpflichtversicherung abzuschließen.“
* **§ 33 Abs 4:** „Wenn die Bewilligung mehreren Personen gemeinsam erteilt worden ist und nicht alle auf die Bewilligung verzichten
  oder nicht bei allen die Konzession als Bergführer, Canyoning-Führer bzw. Sportkletterlehrer oder die Berechtigung als Wanderführer
  endet, geht die Bewilligung auf die übrigen Bewilligungsinhaber über.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* § 29 Abs 1: Schiführer sind nur für die Fertigkeiten bei Schitouren zusätzlich zugelassen (Abs 2), nicht für die übrigen Fächer.
* § 33 Abs 4: Wer selbst verzichtet oder dessen Berechtigung endet, scheidet aus; die Bewilligung bleibt, solange mindestens ein
  Inhaber übrig ist. Scheiden alle aus, sagt Abs 4 nichts (Ende nach Abs 1 oder 2).

## Nicht modelliert

* § 28 Abs 2 und 3 (Anzeigen ohne Frist), § 30 Abs 1 (Verweis auf §§ 13 bis 15, nicht gerechnet), § 30 Abs 2
  (Anzeige ohne Frist, ohne Funktion), § 30 Abs 3 (Ausweisen), § 31 Abs 2 und 3 (Mindestsumme durch Verordnung, Überwachung), § 32
  (Lehrstoff: Katalog), § 33 Abs 1 (Verzicht auf die Bewilligung).
* Die fachliche Befähigung selbst (§§ 5 bis 11, 24) ist Eingabe (Teile in `VbgBergfG.Anerkennung`); die Gehilfen an Kletterwänden mit ihrer
  Anzeigefrist in `VbgBergfG.Schulen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 27–31, 33 Vbg. Bergführergesetz | `bergsteigerschule_leitung_faelle`, `uebergang_faelle`

namespace AustrianLawLean.VbgBergfG.SchulBetrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VbgBergfG.Befugnis (ab geltungsbeginn2016 geltungsbeginn2020)

/-- § 27 Abs 3: Gemeinsame Bewilligung: Jede Person muss alle Voraussetzungen erfüllen (`personen`: Antwort je Person). Ohne Person
    `none`. -/
def gemeinsam (tag : Datum) (personen : List Wertung) : Option Wertung :=
  if personen.isEmpty then none else
  ab geltungsbeginn2020 tag (personen.foldl Wertung.und .ja)

/-- Eine Person ohne Voraussetzungen genügt. -/
theorem gemeinsam_faelle :
    gemeinsam ⟨2026, 1, 1⟩ [.ja, .ja] = some .ja ∧ gemeinsam ⟨2026, 1, 1⟩ [.ja, .nein] = some .nein ∧
    gemeinsam ⟨2026, 1, 1⟩ [.ja, .offen] = some .offen ∧ gemeinsam ⟨2026, 1, 1⟩ [] = none ∧
    gemeinsam ⟨2020, 2, 29⟩ [.ja] = none := by decide

/-- § 27 Abs 6 (nur der Vorbehalt; § 27 Abs 4 über den Namen ist nicht geprüft): Ist die Bezeichnung nicht vorbehalten? Vorbehalten sind die vier Namen und jede Bezeichnung, die auf die Vermittlung
    in diesen Bereichen hinweist. -/
def bezeichnungNichtVorbehalten (tag : Datum) (bewilligt : Bool) (einerDerVierNamen : Bool) (weistHin : Wertung) : Option Wertung :=
  ab geltungsbeginn2020 tag <|
    if bewilligt then .ja else (Wertung.ofBool einerDerVierNamen |>.oder weistHin).nicht

/-- Ohne Bewilligung ist jede hinweisende Bezeichnung unzulässig. -/
theorem bezeichnung_faelle :
    bezeichnungNichtVorbehalten ⟨2026, 1, 1⟩ true true .ja = some .ja ∧
    bezeichnungNichtVorbehalten ⟨2026, 1, 1⟩ false true .nein = some .nein ∧
    bezeichnungNichtVorbehalten ⟨2026, 1, 1⟩ false false .ja = some .nein ∧
    bezeichnungNichtVorbehalten ⟨2026, 1, 1⟩ false false .nein = some .ja ∧
    bezeichnungNichtVorbehalten ⟨2026, 1, 1⟩ false false .offen = some .offen := by decide

/-- § 28 Abs 1: Ist die Leitung in Ordnung? Der Inhaber leitet selbst (oder ist verhindert) und hat einen Stellvertreter, der § 27 Abs 2 erfüllt. -/
def leitungOrdnungsgemaess (tag : Datum) (leitetSelbst verhindert stellvertreterBestellt : Bool) (stellvertreterErfuellt27 : Wertung) :
    Option Wertung :=
  ab geltungsbeginn2020 tag <|
    if (leitetSelbst || verhindert) && stellvertreterBestellt then stellvertreterErfuellt27 else .nein

/-- Alle drei Voraussetzungen. -/
theorem bergsteigerschule_leitung_faelle :
    leitungOrdnungsgemaess ⟨2026, 1, 1⟩ false true true .ja = some .ja ∧
    leitungOrdnungsgemaess ⟨2026, 1, 1⟩ true false true .ja = some .ja ∧
    leitungOrdnungsgemaess ⟨2026, 1, 1⟩ false false true .ja = some .nein ∧
    leitungOrdnungsgemaess ⟨2026, 1, 1⟩ true false false .ja = some .nein ∧
    leitungOrdnungsgemaess ⟨2026, 1, 1⟩ true false true .offen = some .offen ∧
    leitungOrdnungsgemaess ⟨2026, 1, 1⟩ true false true .nein = some .nein := by decide

/-- Wer in der Schule eingesetzt werden soll. -/
inductive Lehrperson where
  /-- § 29 Abs 1: fachlich befähigte Person. -/
  | befaehigt (nachgewiesen : Wertung)
  /-- § 29 Abs 2: Schiführer; `qualifiziert`: nach Ausbildung und Prüfung dazu qualifiziert. -/
  | schifuehrer (qualifiziert : Wertung) (fuerSchitour : Bool)
  /-- § 29 Abs 3: Anwärter als Gehilfe. -/
  | anwaerter (unterAufsicht niveauPasst : Bool)
  deriving DecidableEq

/-- § 29 Abs 1 bis 3: Darf die Person eingesetzt werden? -/
def einsatzZulaessig (tag : Datum) : Lehrperson → Option Wertung
  | .befaehigt w => ab geltungsbeginn2020 tag w
  | .schifuehrer q s => ab geltungsbeginn2020 tag (if s then q else .nein)
  | .anwaerter a n => ab geltungsbeginn2020 tag (Wertung.ofBool (a && n))

/-- Die drei Fälle. -/
theorem lehrkraft_faelle :
    einsatzZulaessig ⟨2026, 1, 1⟩ (.befaehigt .ja) = some .ja ∧
    einsatzZulaessig ⟨2026, 1, 1⟩ (.schifuehrer .ja true) = some .ja ∧
    einsatzZulaessig ⟨2026, 1, 1⟩ (.schifuehrer .ja false) = some .nein ∧
    einsatzZulaessig ⟨2026, 1, 1⟩ (.anwaerter true true) = some .ja ∧
    einsatzZulaessig ⟨2026, 1, 1⟩ (.anwaerter false true) = some .nein ∧
    einsatzZulaessig ⟨2026, 1, 1⟩ (.anwaerter true false) = some .nein ∧
    einsatzZulaessig ⟨2020, 2, 29⟩ (.befaehigt .ja) = none := by decide

/-- § 31 Abs 1: Darf der Bewilligungsinhaber die Lehrkraft oder den Gehilfen verwenden? Versichert sein muss die Person; hat sie keine
    Versicherung, schließt sie der Inhaber ab (`inhaberVersichert`). -/
def verwendenVersichert (tag : Datum) (personVersichert inhaberVersichert : Bool) : Option Bool :=
  ab geltungsbeginn2016 tag (personVersichert || inhaberVersichert)

/-- Eine Versicherung genügt. -/
theorem versichert_faelle :
    verwendenVersichert ⟨2026, 1, 1⟩ false false = some false ∧
    verwendenVersichert ⟨2026, 1, 1⟩ true false = some true ∧
    verwendenVersichert ⟨2026, 1, 1⟩ false true = some true ∧
    verwendenVersichert ⟨2016, 5, 12⟩ true true = none := by decide

/-- § 33 Abs 4: Bleibt die gemeinsame Bewilligung bestehen? `ausgeschieden`: je Inhaber, ob er verzichtet hat oder seine
    Berechtigung geendet hat. `some true`: sie geht auf die übrigen über. `none`: weniger als zwei Inhaber (dann gilt Abs 4 nicht) oder
    alle ausgeschieden. -/
def gehtUeber (tag : Datum) (ausgeschieden : List Bool) : Option Bool :=
  if ausgeschieden.length < 2 || ausgeschieden.all id then none else
  ab geltungsbeginn2020 tag (ausgeschieden.any id)

/-- Einer von zweien scheidet aus: Übergang; alle: keine Antwort. -/
theorem uebergang_faelle :
    gehtUeber ⟨2026, 1, 1⟩ [true, false] = some true ∧ gehtUeber ⟨2026, 1, 1⟩ [false, false] = some false ∧
    gehtUeber ⟨2026, 1, 1⟩ [true, true] = none ∧ gehtUeber ⟨2026, 1, 1⟩ [true] = none ∧
    gehtUeber ⟨2020, 2, 29⟩ [true, false] = none := by decide

end AustrianLawLean.VbgBergfG.SchulBetrieb
