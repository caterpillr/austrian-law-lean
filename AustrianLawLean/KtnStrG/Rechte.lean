import AustrianLawLean.KtnStrG.Benuetzung

/-!
# Kärntner Straßengesetz 2017: Widmungszweck, Sonderbenützung, Auflassung und Straßenbeitrag (§§ 2, 6, 23, 57)

Fassung: RIS, Landesrecht Kärnten, Stichtag 27. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000303. § 2 `LKT40011335` und § 57
`LKT40011390` (gültig ab 10. 3. 2017), § 6 `LKT40018175` (ab 1. 7. 2023), § 23 `LKT40016639` (ab 1. 1. 2022).
Zitate (RIS, Landesrecht Kärnten):
* **§ 2 Abs 3 Satz 2:** „Insbesondere sind Grundstücke, die im Grundbuch als öffentliches Gut eingetragen sind, nur dann öffentliche Straßen, wenn sie dem allgemeinen öffentlichen Verkehr dienen.“
* **§ 2 Abs 5:** „Jede Benützung einer öffentlichen Straße der im Abs. 1 lit. a angeführten Art aus einem anderen als dem durch die Widmung bestimmten Zweck (Sonderbenützung) bedarf – unbeschadet der Bestimmungen der Straßenverkehrsvorschriften – der Zustimmung der Straßenverwaltung (§ 63), die nur soweit erteilt werden darf, als hierdurch der bestimmungsgemäße Verkehr auf der Straße nicht beeinträchtigt wird (§ 57).“
* **§ 6 Abs 1 Satz 2:** „Durch Straßenumlegung oder Umbaumaßnahmen entbehrlich gewordene Teile von Landesstraßen werden von der Landesregierung mit Bescheid aufgelassen.“
* **§ 6 Abs 2:** „Werden aufgelassene Straßen (Abs. 1) oder Teile solcher Straßen zu öffentlichen Straßen einer anderen Straßengruppe (§ 3) erklärt, so sind sie für diesen Zweck kostenlos zu überlassen. Ein als Landesstraße oder Eisenbahnzufahrtsstraße aufgelassener Straßenzug oder Straßenteil ist im Falle einer Übertragung in das Eigentum eines Trägers der Straßenbaulast von Straßen niedriger gereihter Straßen (§ 3) in einem seiner künftigen Benützung entsprechenden Zustand zu übergeben.“
* **§ 6 Abs 3:** „Wenn aufgelassene Straßen oder Straßenteile nicht mehr Verkehrszwecken dienen sollen, so sind sie vom bisherigen Straßenerhalter hinsichtlich ihrer Kulturgattung in einen den anrainenden Grundstücken ähnlichen Zustand zu versetzen (Rekultivierung).“
* **§ 23 Abs 3 und 4:** „Der Straßenbeitrag ist einmalig für alle Grundstücke, die von einem Bebauungsplan erfaßt sind und die durch die herzustellenden Straßen aufgeschlossen werden, zu entrichten.“ „Beitragspflichtig sind die Eigentümer der im Abs. 3 angeführten Grundstücke.“
* **§ 23 Abs 8 Satz 2:** „Für den aushaftenden Beitrag sind Stundungszinsen vorzuschreiben.“
* **§ 57 Abs 1:** „Abgeschlossene Vereinbarungen binden im Fall einer Einreihung der Straße in eine andere Straßengruppe auch die nach der Umreihung in Betracht kommende Straßenverwaltung. Durch die Einräumung der Sonderbenützung wird weder ein dingliches noch ein verbücherungsfähiges Recht begründet.“
* **§ 57 Abs 3 lit b bis e:** „für den Fall des Eigentumswechsels an einer Liegenschaft oder einer Anlage (Abs. 2) sich der bisherige Eigentümer zu einer Anzeige dieses Eigentumswechsels verpflichtet;“ „eine entsprechende Änderung der Vereinbarung ohne Entschädigung durch den Straßenerhalter für den Fall vorgesehen wird, dass die Änderung der Einrichtungen (Abs. 1) wegen der baulichen Umgestaltung der Straße oder aus Rücksichten des Verkehrs notwendig wird;“ „das Erlöschen der Vereinbarung ohne Entschädigung durch den Straßenerhalter für den Fall vorgesehen wird, dass die gänzliche Entfernung der Einrichtungen (Abs. 1) wegen der baulichen Umgestaltung der Straße oder aus Rücksichten des Verkehrs notwendig wird;“ „eine wesentliche Beeinträchtigung des Gemeingebrauchs entsprechend dem Umfang der Nutzung der Straße nicht zu befürchten ist.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 27. 12. 2026: `LStG Krnt 2017` §§ 6, 23 und 57 je 0 Treffer; § 2 ein Treffer (Ra 2018/06/0263,
Parteistellung bei der Öffentlichkeitserklärung; hier nicht gerechnet). Zur Vorgängerbestimmung `LStG Krnt 1991` § 2 30 Treffer; die
Texte nach ‚öffentliches Gut‘, ‚Sonderbenützung‘ und Abs 3 oder 5 durchsucht: kein Treffer dazu. OGH-Entscheidungstexte, Suchworte zur Sonderbenützung nach dem
Kärntner Straßengesetz: ein Treffer (1 Ob 544/89 von 1989, zum früheren Gesetz; nicht ausgewertet).

## Geltungsbeginn

Die Funktionen nehmen den Tag (`tag`) und sagen davor `none`: §§ 2 und 57 ab 10. 3. 2017, § 6 ab 1. 7. 2023, § 23 ab 1. 1. 2022.
Frühere Fassungen und das Straßengesetz vor 2017 sind nicht ausgewertet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 2 Abs 5 (stillschweigend gewidmete Straßen):** Abs 5 nennt nur die Straßen der lit a. § 57 Abs 1 verlangt für Einrichtungen auf
  „der öffentlichen Straße“ eine Vereinbarung. `zustimmungNachAbs5` sagt für lit b nichts (`nichtGeregelt`).

## Befunde

* **Das Grundbuch allein macht keine Straße (`oeffentlichesGutIstStrasse`).**
* **Ohne die Klausel zum Erlöschen darf die Straßenverwaltung nicht abschließen (`abschlussNichtAusgeschlossen`).**
* **Die Anzeigepflicht beim Eigentumswechsel braucht es nur bei Einrichtungen, die zu einer Liegenschaft oder Anlage gehören
  (`abschlussNichtAusgeschlossen`).**

## Nicht modelliert

* § 2 Abs 2 (Art der Benützung folgt der Widmung; Begriff) und Abs 7 (Zuständigkeit).
* § 6 Abs 2 Satz 1 (kostenlose Überlassung), § 57 Abs 1 Sätze 2 und 3 (Bindung nach Umreihung, kein dingliches Recht): Die Rechtsfolge
  steht ohne weitere Voraussetzung fest.
* § 23 Abs 1 (Ermächtigung der Gemeinden); die Höhe und die Fristen stehen in `KtnStrG.Pflichten`.
* § 57 Abs 4 Gebrauchsabgabe steht in `KtnStrG.Benuetzung.entgeltVerboten`; § 58.
-/

-- Modultabelle: §§ 2, 6, 23, 57 Kärntner Straßengesetz (Sonderbenützung und Vereinbarung, Auflassung und Rekultivierung, Beitragspflicht) | `oeffentlichesGutIstStrasse`, `abschlussNichtAusgeschlossen`

namespace AustrianLawLean.KtnStrG.Rechte

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.KtnStrG.Benuetzung (Widmung Gruppe ab2017 ab2023 seit)

/-- Inkrafttreten der Fassung des § 23. -/
def ab23 : Datum := ⟨2022, 1, 1⟩

/-! ## Widmung und Sonderbenützung (§ 2) -/

/-- **§ 2 Abs 3 Satz 2**: Ist ein als öffentliches Gut eingetragenes Grundstück eine öffentliche Straße? Nur dann, wenn es dem
    allgemeinen öffentlichen Verkehr dient: Fehlt das, nein; sonst sagt die Eintragung nichts Weiteres (`offen`, die übrigen
    Voraussetzungen des § 2 Abs 1 entscheiden).
    @key 20000303/p2@LKT40011335/abs3/satz2 -/
def oeffentlichesGutIstStrasse (tag : Datum) (dientAllgemeinemVerkehr : Bool) : Option Wertung :=
  seit ab2017 tag (if dientAllgemeinemVerkehr then .offen else .nein)

/-- Die Antwort zur Sonderbenützung nach Abs 5. -/
inductive Zustimmung where
  /-- Keine Sonderbenützung: die Benützung entspricht dem Widmungszweck. -/
  | keineNoetig
  /-- Zustimmung der Straßenverwaltung nötig und vorhanden. -/
  | vorhanden
  /-- Ohne Zustimmung nicht erlaubt. -/
  | fehlt
  /-- § 2 Abs 5 nennt diese Straße nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- **§ 2 Abs 5**: Braucht eine Benützung die Zustimmung der Straßenverwaltung, und liegt sie vor? Nur bei ausdrücklich gewidmeten
    Straßen (lit a).
    @key 20000303/p2@LKT40011335/abs5 -/
def zustimmungNachAbs5 (tag : Datum) (w : Widmung) (zweckfremd zustimmung : Bool) : Option Zustimmung :=
  seit ab2017 tag (match w with
    | .stillschweigend => .nichtGeregelt
    | .ausdruecklich =>
      if !zweckfremd then .keineNoetig else if zustimmung then .vorhanden else .fehlt)

/-- **§ 2 Abs 5 letzter Halbsatz**: Darf zugestimmt werden? Nur soweit der bestimmungsgemäße Verkehr nicht beeinträchtigt wird.
    `ja` heißt nur, dass dieser Halbsatz nicht entgegensteht.
    @key 20000303/p2@LKT40011335/abs5 -/
def zustimmungNichtAusgeschlossen (tag : Datum) (beeintraechtigtVerkehr : Wertung) : Option Wertung :=
  seit ab2017 tag (Wertung.nicht beeintraechtigtVerkehr)

/-! ## Vereinbarung über Einrichtungen (§ 57) -/

/-- **§ 57 Abs 1 Satz 1**: Darf die Straße durch Einrichtungen zweckfremd benützt werden? Nur auf Grund einer Vereinbarung: ohne sie
    nein, mit ihr ist die Antwort hier `offen` („nur auf Grund“). Für andere Benützungen sagt der Satz nichts (`some none`).
    @key 20000303/p57/abs1/satz1 -/
def einrichtungErlaubt (tag : Datum) (einrichtung zweckfremd vereinbarung : Bool) : Option (Option Wertung) :=
  seit ab2017 tag (if einrichtung && zweckfremd then some (if vereinbarung then .offen else .nein) else none)

/-- Die Klauseln und Tatsachen, die § 57 Abs 3 verlangt. -/
structure Vereinbarung where
  /-- lit a: Schäden an der Straße sind nicht zu befürchten. -/
  keineSchaeden : Wertung
  /-- lit a: Bauvorhaben und Erhaltung werden nicht erheblich erschwert. -/
  keineErschwernis : Wertung
  /-- lit b setzt voraus: die Einrichtung gehört zu einer Liegenschaft oder Anlage (Abs 2). -/
  gehoertZuLiegenschaft : Bool
  /-- Abs 2: Vertragspartner ist der Eigentümer der Liegenschaft bzw. der Anlage. -/
  vertragspartnerIstEigentuemer : Bool
  /-- lit b: Anzeigepflicht des bisherigen Eigentümers beim Eigentumswechsel. -/
  anzeigeklausel : Bool
  /-- lit c: Änderung ohne Entschädigung vorgesehen. -/
  aenderungsklausel : Bool
  /-- lit d: Erlöschen ohne Entschädigung vorgesehen. -/
  erloeschensklausel : Bool
  /-- lit e: wesentliche Beeinträchtigung des Gemeingebrauchs nicht zu befürchten. -/
  keineBeeintraechtigung : Wertung

/-- **§ 57 Abs 3**: Darf die Straßenverwaltung die Vereinbarung abschließen? „nur … wenn“: alle Buchstaben. Lit a rechnet
    `KtnStrG.Benuetzung.sonderbenuetzungSchadenfrei` (beide Lesarten). Gehört die Einrichtung zu einer Liegenschaft oder Anlage, darf nur
    mit deren Eigentümer abgeschlossen werden (§ 57 Abs 2). Fehlende Klauseln oder ein falscher Vertragspartner entscheiden vor offenen Wertungen.
    `ja` heißt: die Abs 2 und 3 stehen nicht entgegen, nicht, dass abgeschlossen werden muss.
    @key 20000303/p57/abs2
    @key 20000303/p57/abs3/satz1
    @key 20000303/p57/abs3/litb
    @key 20000303/p57/abs3/litc
    @key 20000303/p57/abs3/litd
    @key 20000303/p57/abs3/lite -/
def abschlussNichtAusgeschlossen (tag : Datum) (v : Vereinbarung) : Option Wertung :=
  (Benuetzung.sonderbenuetzungSchadenfrei tag v.keineSchaeden v.keineErschwernis).map fun a =>
    if (v.gehoertZuLiegenschaft && (!v.anzeigeklausel || !v.vertragspartnerIstEigentuemer)) || !v.aenderungsklausel || !v.erloeschensklausel then .nein
    else Wertung.und a v.keineBeeintraechtigung

/-! ## Auflassung (§ 6) -/

/-- **§ 6 Abs 1 Satz 2**: Wird ein Teil einer Landesstraße mit Bescheid aufgelassen? Wenn er durch Umlegung oder Umbau entbehrlich
    wurde; für andere Gruppen sagt der Satz nichts (`none` innen). `nein` heißt nur: diese Stelle verpflichtet nicht; § 6 Abs 1
    Satz 1 bleibt daneben.
    @key 20000303/p6@LKT40018175/abs1/satz2 -/
def teilstueckAufzulassen (tag : Datum) (g : Gruppe) (entbehrlichDurchUmbau : Wertung) : Option (Option Wertung) :=
  seit ab2023 tag (if g == .landesstrasse then some entbehrlichDurchUmbau else none)

/-- **§ 6 Abs 2 Satz 2**: Ist der Teil in einem der künftigen Benützung entsprechenden Zustand zu übergeben? Wenn er als Landesstraße
    oder Eisenbahnzufahrtsstraße aufgelassen und an den Träger einer niedriger gereihten Straße übertragen wird; sonst nichts.
    @key 20000303/p6@LKT40018175/abs2/satz2 -/
def zustandBeiUebergabe (tag : Datum) (aufgelassenAls : Gruppe) (anNiedrigerGereihten : Bool) : Option (Option Bool) :=
  seit ab2023 tag (
    if (aufgelassenAls == .landesstrasse || aufgelassenAls == .eisenbahnzufahrtsstrasse) && anNiedrigerGereihten then some true
    else none)

/-- **§ 6 Abs 3**: Muss der bisherige Straßenerhalter rekultivieren? Wenn die aufgelassene Straße nicht mehr Verkehrszwecken dienen soll.
    `false` heißt: diese Stelle verpflichtet nicht.
    @key 20000303/p6@LKT40018175/abs3 -/
def rekultivierungNoetig (tag : Datum) (aufgelassen sollVerkehrDienen : Bool) : Option Bool :=
  seit ab2023 tag (aufgelassen && !sollVerkehrDienen)

/-! ## Straßenbeitrag (§ 23) -/

/-- **§ 23 Abs 3 und 4**: Ist der Beitrag für dieses Grundstück vom Befragten zu entrichten? Eigentümer eines Grundstücks, das vom
    Bebauungsplan erfasst und durch die herzustellenden Straßen aufgeschlossen wird; nur einmal (`bereitsEntrichtet`).
    Vorausgesetzt ist die Verordnung der Gemeinde.
    @key 20000303/p23/abs3
    @key 20000303/p23/abs4 -/
def beitragspflichtig (tag : Datum) (vomPlanErfasst aufgeschlossen eigentuemer bereitsEntrichtet : Bool) : Option Bool :=
  seit ab23 tag (vomPlanErfasst && aufgeschlossen && eigentuemer && !bereitsEntrichtet)

/-- **§ 23 Abs 8 Satz 2**: Sind Zinsen vorzuschreiben? Für den gestundeten, aushaftenden Beitrag ja. Die Höhe begrenzt Satz 3
    (`KtnStrG.Pflichten.hoechstzinsenCent`).
    @key 20000303/p23/abs8/satz2 -/
def stundungszinsenVorzuschreiben (tag : Datum) (gestundet : Bool) (aushaftendCent : Nat) : Option Bool :=
  seit ab23 tag (gestundet && decide (0 < aushaftendCent))

/-! ## Sätze -/

/-- **Die Eintragung als öffentliches Gut ergibt nie allein ein „ja“.** Ausgewiesen: entfaltet nur die Definition. -/
theorem grundbuch_allein_nie_ja (tag : Datum) (dient : Bool) : oeffentlichesGutIstStrasse tag dient ≠ some .ja := by
  unfold oeffentlichesGutIstStrasse seit
  split
  · simp
  · cases dient <;> simp

/-- **Ohne Klausel über das Erlöschen ohne Entschädigung ist der Abschluss ausgeschlossen**, wie gut alles andere auch steht. Ausgewiesen: entfaltet nur die Definition. -/
theorem ohne_erloeschensklausel_nein (tag : Datum) (h : tag.lt ab2017 = false) (v : Vereinbarung) (hk : v.erloeschensklausel = false) :
    abschlussNichtAusgeschlossen tag v = some .nein := by
  simp [abschlussNichtAusgeschlossen, Benuetzung.sonderbenuetzungSchadenfrei, seit, h, hk]

/-- **Gehört die Einrichtung zu keiner Liegenschaft oder Anlage, kommt es auf die Anzeigeklausel nicht an.** Ausgewiesen: entfaltet nur die Definition. -/
theorem anzeigeklausel_nur_bei_zugehoerigkeit (tag : Datum) (v : Vereinbarung) (h : v.gehoertZuLiegenschaft = false) (a : Bool) :
    abschlussNichtAusgeschlossen tag { v with anzeigeklausel := a } = abschlussNichtAusgeschlossen tag v := by
  simp [abschlussNichtAusgeschlossen, h]

/-- Muster: alle Voraussetzungen erfüllt, die Einrichtung gehört zu einer Liegenschaft. -/
def musterVereinbarung : Vereinbarung := ⟨.ja, .ja, true, true, true, true, true, .ja⟩

example : oeffentlichesGutIstStrasse ⟨2026, 1, 1⟩ false = some .nein ∧ oeffentlichesGutIstStrasse ⟨2026, 1, 1⟩ true = some .offen ∧
    oeffentlichesGutIstStrasse ⟨2017, 3, 9⟩ true = none := by decide
example : zustimmungNachAbs5 ⟨2026, 1, 1⟩ .ausdruecklich true false = some .fehlt ∧
    zustimmungNachAbs5 ⟨2026, 1, 1⟩ .ausdruecklich true true = some .vorhanden ∧
    zustimmungNachAbs5 ⟨2026, 1, 1⟩ .ausdruecklich false false = some .keineNoetig ∧
    zustimmungNachAbs5 ⟨2026, 1, 1⟩ .stillschweigend true false = some .nichtGeregelt ∧
    zustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .ja = some .nein ∧ zustimmungNichtAusgeschlossen ⟨2026, 1, 1⟩ .nein = some .ja := by decide
example : einrichtungErlaubt ⟨2026, 1, 1⟩ true true false = some (some .nein) ∧
    einrichtungErlaubt ⟨2026, 1, 1⟩ true true true = some (some .offen) ∧
    einrichtungErlaubt ⟨2026, 1, 1⟩ false true false = some none := by decide
example : abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ musterVereinbarung = some .ja ∧
    abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ { musterVereinbarung with anzeigeklausel := false } = some .nein ∧
    abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ { musterVereinbarung with anzeigeklausel := false, gehoertZuLiegenschaft := false } = some .ja ∧
    abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ { musterVereinbarung with vertragspartnerIstEigentuemer := false } = some .nein ∧
    abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ { musterVereinbarung with vertragspartnerIstEigentuemer := false, gehoertZuLiegenschaft := false } = some .ja ∧
    abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ { musterVereinbarung with aenderungsklausel := false } = some .nein ∧
    abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ { musterVereinbarung with keineBeeintraechtigung := .offen } = some .offen ∧
    abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ { musterVereinbarung with keineSchaeden := .nein } = some .offen ∧
    abschlussNichtAusgeschlossen ⟨2026, 1, 1⟩ { musterVereinbarung with keineSchaeden := .nein, keineErschwernis := .nein } = some .nein ∧
    abschlussNichtAusgeschlossen ⟨2017, 3, 9⟩ musterVereinbarung = none := by decide
example : teilstueckAufzulassen ⟨2026, 1, 1⟩ .landesstrasse .ja = some (some .ja) ∧
    teilstueckAufzulassen ⟨2026, 1, 1⟩ .gemeindestrasse .ja = some none ∧
    teilstueckAufzulassen ⟨2023, 6, 30⟩ .landesstrasse .ja = none ∧
    zustandBeiUebergabe ⟨2026, 1, 1⟩ .eisenbahnzufahrtsstrasse true = some (some true) ∧
    zustandBeiUebergabe ⟨2026, 1, 1⟩ .gemeindestrasse true = some none ∧
    zustandBeiUebergabe ⟨2026, 1, 1⟩ .landesstrasse false = some none ∧
    rekultivierungNoetig ⟨2026, 1, 1⟩ true false = some true ∧ rekultivierungNoetig ⟨2026, 1, 1⟩ true true = some false := by decide
example : beitragspflichtig ⟨2026, 1, 1⟩ true true true false = some true ∧ beitragspflichtig ⟨2026, 1, 1⟩ true false true false = some false ∧
    beitragspflichtig ⟨2026, 1, 1⟩ false true true false = some false ∧ beitragspflichtig ⟨2026, 1, 1⟩ true true false false = some false ∧
    beitragspflichtig ⟨2026, 1, 1⟩ true true true true = some false ∧ beitragspflichtig ⟨2021, 12, 31⟩ true true true false = none ∧
    stundungszinsenVorzuschreiben ⟨2026, 1, 1⟩ true 1 = some true ∧ stundungszinsenVorzuschreiben ⟨2026, 1, 1⟩ true 0 = some false ∧
    stundungszinsenVorzuschreiben ⟨2026, 1, 1⟩ false 100 = some false := by decide
example : oeffentlichesGutIstStrasse ⟨2026, 3, 1⟩ true ≠ some .ja := grundbuch_allein_nie_ja _ _
example : abschlussNichtAusgeschlossen ⟨2026, 3, 1⟩ { musterVereinbarung with erloeschensklausel := false } = some .nein :=
  ohne_erloeschensklausel_nein _ (by decide) _ rfl
example : abschlussNichtAusgeschlossen ⟨2026, 3, 1⟩ { { musterVereinbarung with gehoertZuLiegenschaft := false } with
    anzeigeklausel := false } = some .ja :=
  (anzeigeklausel_nur_bei_zugehoerigkeit _ _ rfl false).trans (by decide)

end AustrianLawLean.KtnStrG.Rechte
