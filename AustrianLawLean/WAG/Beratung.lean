import AustrianLawLean.WAG.Kundeneinstufung

/-!
# Geeignetheit, Angemessenheit und Execution-only (§§ 56, 57, 58 WAG 2018)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wertpapieraufsichtsgesetz 2018 (WAG 2018), Gesetzesnummer `20009943`: § 56 (`NOR40244333`), § 57 (`NOR40195453`), § 58 (`NOR40195454`).
Eine zum 1. 1. 2027 oder später kundgemachte andere Fassung dieser drei Paragraphen gibt es nicht (Abfrage mit Stichtag 2. 1. 2027 liefert dieselben Normen).

Zitate:
* **§ 56 Abs 1 WAG 2018:** „damit er dem Kunden Wertpapierdienstleistungen und Finanzinstrumente empfehlen kann, die für ihn geeignet sind“
* **§ 56 Abs 4 Satz 1 WAG 2018:** „Die Anforderungen nach Abs. 3 gelten nicht für Dienstleistungen, die professionellen Kunden gemäß § 66 erbracht werden, es sei denn, diese Kunden erklären in elektronischer Form oder auf Papier, dass sie von dieser Ausnahmebestimmung nicht Gebrauch machen möchten.“
* **§ 57 Abs 2 WAG 2018:** „so warnt er den Kunden. Dieser Hinweis kann in standardisierter Form erfolgen.“
* **§ 57 Abs 3 Satz 1 WAG 2018:** „hat der Rechtsträger den Kunden zu warnen, dass er ohne diese Informationen nicht beurteilen kann, ob die angebotenen oder gewünschten Produkte oder Dienstleistungen für ihn angemessen sind.“
* **§ 58 WAG 2018:** „darf diese Wertpapierdienstleistungen für seine Kunden erbringen, ohne zuvor die Angaben gemäß § 57 Abs. 1 einholen oder bewerten zu müssen, wenn die nachstehenden Voraussetzungen erfüllt sind“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Anschluss: `WAG.Kundeneinstufung` (der professionelle Kunde nach § 66 für § 56 Abs 4), `WAG.Kosten`, `WAG.Aufzeichnung`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WAG 2018 §56"` beim OGH (`Justiz`) und beim VwGH, `"WAG 2018 §57"` beim OGH; jeweils 0 Treffer, keine Rechtssätze zu §§ 56 bis 58 WAG 2018 gefunden. Es wird keine Rechtsprechung zitiert; die Rechtsprechung zu § 44 und § 45 WAG 2007 (Anlageberatung) bleibt unberücksichtigt, weil sie zu anderen Normen ergangen ist.

## Befunde

* **Drei Prüfstufen (`pruefart`):** Anlageberatung und Portfolioverwaltung verlangen die Geeignetheitsprüfung (§ 56), die anderen Wertpapierdienstleistungen die Angemessenheitsprüfung (§ 57). Wer nur ausführt oder Aufträge annimmt und übermittelt, darf nach § 58 ohne Angemessenheitsprüfung arbeiten, wenn alle vier Voraussetzungen vorliegen
  (nicht komplexes Instrument, Veranlassung durch den Kunden, klarer Hinweis, §§ 45 und 46 eingehalten). Fehlt eine, kehrt die Angemessenheitsprüfung zurück (`ohne_ausnahme_wieder_angemessenheit`, `komplexes_instrument_angemessenheit`).
* **Nur Warnpflicht bei der Angemessenheit (`angemessenheit_warnung`):** Ist das Produkt nicht angemessen oder fehlen die Angaben des Kunden, muss der Rechtsträger den Kunden warnen (§ 57 Abs 2 und 3). Ein Verbot, das Geschäft auszuführen, steht in diesen Absätzen nicht; das Modell gibt daher keinen Verbotstyp, sondern die Warnung als Ergebnis zurück.
* **Geeignetheit: Informationen (`geeignetheit_informationen_vollstaendig`):** § 56 Abs 1 verlangt, drei Gruppen von Informationen einzuholen (Kenntnisse und Erfahrungen, finanzielle Verhältnisse samt Verlusttragung, Anlageziele samt Risikotoleranz), „damit“ der Rechtsträger Geeignetes empfehlen kann.
  Was geschieht, wenn eine Gruppe fehlt, steht in § 56 selbst nicht; das Modell sagt nur, ob alle drei Gruppen eingeholt sind, und zieht keine Rechtsfolge (siehe Nicht modelliert).
* **Umschichtung und professionelle Kunden (`umschichtung_analyse`):** Die Analyse der Kosten und des Nutzens bei einer Umschichtung (§ 56 Abs 3) entfällt bei professionellen Kunden nach § 66, es sei denn, der Kunde erklärt, dass er die Ausnahme nicht wünscht (Abs 4). Die Erklärung ist aufzuzeichnen (Abs 4 Satz 2).
  Der Kunde mit höherem Schutzniveau nach § 66 Abs 4 gilt nicht als professionell (`WAG.Kundeneinstufung.istProfessionell`) und behält daher die Analyse (`umschichtung_hoeheres_schutzniveau`).
* **Ausgewiesen:** `komplexes_instrument_angemessenheit`, `ohne_ausnahme_wieder_angemessenheit` und `beratung_immer_geeignetheit` entfalten `pruefart`; `pruefart_beispiele` sind Rechenbeispiele.

**Annahmen:** Ob ein Instrument komplex ist (§ 1 Z 8 WAG), ob die Dienstleistung auf Veranlassung des Kunden erbracht wurde und ob die Pflichten der §§ 45 und 46 erfüllt sind, sind Angaben des Aufrufers.
Die Angemessenheit selbst (Beurteilung nach den Kenntnissen und Erfahrungen des Kunden) ist ein Schalter `angemessen`; das Modell beurteilt sie nicht. Erbringt der Rechtsträger andere Dienstleistungen als § 56 und § 58 erfasst, gilt § 57.

## Nicht modelliert

* Was die Geeignetheit inhaltlich verlangt (Empfehlung passt zu Risikotoleranz und Verlusttragung), die Rechtsfolge fehlender Informationen nach § 56, gebündelte Pakete (§ 56 Abs 2, § 57 Abs 1 Satz 2) und die Geeignetheitserklärung gegenüber Privatkunden.
* Die Rechtsfolge einer Verletzung (Haftung, Verwaltungsstrafe nach § 94 ff. siehe `WAG.Strafen`), die Beweislast, Produktüberwachung (§ 60 ff.).
* Die Einstufung des Instruments als komplex oder nicht komplex (§ 1 Z 8).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WAG.Beratung

open AustrianLawLean.WAG.Kundeneinstufung (Einstufung istProfessionell)

/-- Die erbrachte Dienstleistung, soweit für §§ 56 bis 58 erheblich. -/
inductive Dienstleistung where
  /-- Anlageberatung (§ 56). -/
  | anlageberatung
  /-- Portfolioverwaltung (§ 56). -/
  | portfolioverwaltung
  /-- Ausführung von Kundenaufträgen, Annahme und Übermittlung von Kundenaufträgen (§ 58), mit oder ohne Nebendienstleistungen. -/
  | ausfuehrungOderUebermittlung
  /-- Andere Wertpapierdienstleistung (§ 57). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Umstände des § 58 (alle Angaben des Aufrufers). -/
structure Umstaende where
  /-- Z 1: Die Dienstleistung bezieht sich auf nicht komplexe Finanzinstrumente (§ 1 Z 8). -/
  nichtKomplex : Bool
  /-- Z 2: Die Dienstleistung wird auf Veranlassung des Kunden erbracht. -/
  aufVeranlassungDesKunden : Bool
  /-- Z 3: Der Kunde wurde eindeutig informiert, dass die Angemessenheit nicht geprüft wird. -/
  kundeInformiert : Bool
  /-- Z 4: Der Rechtsträger kommt seinen Pflichten nach §§ 45 und 46 nach. -/
  pflichten45und46 : Bool
  deriving DecidableEq, Repr

/-- Welche Prüfung verlangt das Gesetz? -/
inductive Pruefart where
  /-- § 56: Geeignetheit (Anlageberatung, Portfolioverwaltung). -/
  | geeignetheit
  /-- § 57: Angemessenheit. -/
  | angemessenheit
  /-- § 58: keine Prüfung nach § 57 (Execution-only). -/
  | keinePruefung
  deriving DecidableEq, Repr

/-- Alle vier Voraussetzungen des § 58 liegen vor. -/
def ausnahme58 (u : Umstaende) : Bool :=
  u.nichtKomplex && u.aufVeranlassungDesKunden && u.kundeInformiert && u.pflichten45und46

/-- Welche Prüfung greift: Geeignetheit bei Anlageberatung und Portfolioverwaltung, bei Ausführung und Übermittlung keine Prüfung, wenn § 58 erfüllt ist, sonst Angemessenheit. -/
def pruefart (d : Dienstleistung) (u : Umstaende) : Pruefart :=
  match d with
  | .anlageberatung => .geeignetheit
  | .portfolioverwaltung => .geeignetheit
  | .ausfuehrungOderUebermittlung => if ausnahme58 u then .keinePruefung else .angemessenheit
  | .sonstige => .angemessenheit

/-- Ergebnis der Angemessenheitsprüfung nach § 57. -/
inductive Warnung where
  /-- Kein Hinweis nötig. -/
  | keine
  /-- § 57 Abs 2: Das Produkt ist nicht angemessen; der Kunde ist zu warnen. -/
  | nichtAngemessen
  /-- § 57 Abs 3: Der Kunde hat die Angaben nicht oder unzureichend gemacht; er ist zu warnen, dass die Angemessenheit nicht beurteilt werden kann. -/
  | angabenFehlen
  deriving DecidableEq, Repr

/-- Die Warnung nach § 57. Fehlen die Angaben (Abs 3), geht die Warnung wegen fehlender Beurteilung vor (die Angemessenheit lässt sich dann nicht beurteilen). -/
def angemessenheitWarnung (angabenGemacht angemessen : Bool) : Warnung :=
  if !angabenGemacht then .angabenFehlen
  else if !angemessen then .nichtAngemessen
  else .keine

/-- Alle drei Informationsgruppen des § 56 Abs 1 sind eingeholt: Kenntnisse und Erfahrungen, finanzielle Verhältnisse samt Fähigkeit zur Verlusttragung, Anlageziele samt Risikotoleranz. -/
def informationenVollstaendig (kenntnisse finanzen ziele : Bool) : Bool :=
  kenntnisse && finanzen && ziele

/-- Muss der Rechtsträger bei einer Umschichtung Kosten und Nutzen analysieren (§ 56 Abs 3, Abs 4)? Nein ohne Umschichtung; bei professionellen Kunden nach § 66 nur, wenn sie erklärt haben, die Ausnahme nicht zu wollen. -/
def umschichtungAnalysePflicht (umschichtung : Bool) (e : Einstufung) (erklaerungKeineAusnahme : Bool) : Bool :=
  umschichtung && (!istProfessionell e || erklaerungKeineAusnahme)

/-! ## Sätze -/

/-- Anlageberatung und Portfolioverwaltung verlangen immer die Geeignetheitsprüfung, gleich welche Umstände vorliegen; ausgewiesen: entfaltet `pruefart`. -/
theorem beratung_immer_geeignetheit (u : Umstaende) :
    pruefart .anlageberatung u = .geeignetheit ∧ pruefart .portfolioverwaltung u = .geeignetheit := by
  simp [pruefart]

/-- Bei einem komplexen Instrument greift § 58 nicht: Es bleibt bei der Angemessenheitsprüfung; ausgewiesen. -/
theorem komplexes_instrument_angemessenheit (u : Umstaende) (h : u.nichtKomplex = false) :
    pruefart .ausfuehrungOderUebermittlung u = .angemessenheit := by
  simp [pruefart, ausnahme58, h]

/-- Fehlt eine der vier Voraussetzungen (hier: der Hinweis an den Kunden), kehrt die Angemessenheitsprüfung zurück; ausgewiesen. -/
theorem ohne_ausnahme_wieder_angemessenheit (u : Umstaende) (h : u.kundeInformiert = false) :
    pruefart .ausfuehrungOderUebermittlung u = .angemessenheit := by
  simp [pruefart, ausnahme58, h]

/-- Sind alle vier Voraussetzungen erfüllt, entfällt die Prüfung nach § 57 bei reiner Ausführung. -/
theorem ausnahme_alle_voraussetzungen :
    pruefart .ausfuehrungOderUebermittlung ⟨true, true, true, true⟩ = .keinePruefung := by decide

/-- Die Warnung nach § 57 Abs 3 geht vor, wenn die Angaben fehlen; sonst richtet sie sich nach der Angemessenheit. -/
theorem angemessenheit_warnung (a : Bool) :
    angemessenheitWarnung false a = .angabenFehlen ∧
    angemessenheitWarnung true false = .nichtAngemessen ∧
    angemessenheitWarnung true true = .keine := by
  cases a <;> decide

/-- Alle drei Informationsgruppen eingeholt genau dann, wenn jede einzelne eingeholt ist. -/
theorem geeignetheit_informationen_vollstaendig (k f z : Bool) :
    informationenVollstaendig k f z = true ↔ (k = true ∧ f = true ∧ z = true) := by
  cases k <;> cases f <;> cases z <;> simp [informationenVollstaendig]

/-- Ohne Umschichtung gibt es keine Analysepflicht nach § 56 Abs 3. -/
theorem umschichtung_analyse (e : Einstufung) (b : Bool) : umschichtungAnalysePflicht false e b = false := by
  simp [umschichtungAnalysePflicht]

/-- Der Kunde mit höherem Schutzniveau nach § 66 Abs 4 gilt nicht als professionell und behält die Analyse bei einer Umschichtung (§ 56 Abs 4 greift nicht). -/
theorem umschichtung_hoeheres_schutzniveau (b : Bool) :
    umschichtungAnalysePflicht true .hoeheresSchutzniveau b = true := by
  simp [umschichtungAnalysePflicht, istProfessionell]

/-- Ein professioneller Kunde ohne Erklärung bekommt keine Analyse, mit Erklärung schon (§ 56 Abs 4). -/
theorem umschichtung_professionell :
    umschichtungAnalysePflicht true .professionellKraftGesetz false = false ∧
    umschichtungAnalysePflicht true .professionellKraftGesetz true = true := by decide

/-! ## Beispiele; jeder Ausgang wird erreicht -/

theorem pruefart_beispiele :
    pruefart .anlageberatung ⟨true, true, true, true⟩ = .geeignetheit ∧
    pruefart .sonstige ⟨true, true, true, true⟩ = .angemessenheit ∧
    pruefart .ausfuehrungOderUebermittlung ⟨true, true, true, true⟩ = .keinePruefung ∧
    pruefart .ausfuehrungOderUebermittlung ⟨false, true, true, true⟩ = .angemessenheit := by
  decide

theorem warnung_beispiele :
    angemessenheitWarnung false true = .angabenFehlen ∧
    angemessenheitWarnung true false = .nichtAngemessen ∧
    angemessenheitWarnung true true = .keine := by
  decide

end AustrianLawLean.WAG.Beratung
