import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Straßengesetz: Bausperre, Betreten von Grundstücken und aufschiebende Wirkung (§§ 59, 60, 75a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol (CC BY 4.0), Gesetzesnummer 20000250, abgerufen am 28. Dezember 2026. § 59 `LTI40019112` (seit
1. 3. 1998), § 60 `LTI40049844` (seit 1. 1. 2024), § 75a `LTI40039649` (seit 1. 5. 2017).

Zitate (RIS):
* **§ 59 Abs 1:** „das Betreten dieser Grundstücke durch Organe und sonstige Beauftragte der Behörde zum Zweck der Beweisaufnahme“ und „das Betreten dieser Grundstücke durch Organe und sonstige Beauftragte des Straßenverwalters zum Zweck der Kennzeichnung der Grundstücke nach § 42 Abs. 6 oder nach § 68 Abs. 3 zu dulden.“
* **§ 60 Abs 2:** „Besteht bei einem geplanten Neubau einer öffentlichen Interessentenstraße noch keine Straßeninteressentschaft, so kann ein Antrag nach Abs. 1 von der Gemeinde gestellt werden, auf deren Gebiet die geplante öffentliche Interessentenstraße bzw. der betreffende Teil davon liegt.“
* **§ 60 Abs 4:** „Auf den von einer Bausperre betroffenen Grundflächen dürfen neue bauliche Anlagen nicht errichtet und bestehende bauliche Anlagen nicht durch einen Zubau vergrößert werden.“
* **§ 60 Abs 6:** „Wurde eine bauliche Anlage entgegen der Vorschrift des Abs. 4 errichtet oder vergrößert, so hat die Behörde auf Antrag des Straßenverwalters dem Eigentümer der Anlage bzw. dem sonst hierüber Verfügungsberechtigten die Beseitigung der Anlage aufzutragen.“
* **§ 60 Abs 7:** „Eine Verordnung nach Abs. 1 tritt mit dem Eintritt der Rechtskraft der Straßenbaubewilligung, spätestens aber nach fünf Jahren außer Kraft.“
* **§ 60 Abs 9:** „Auf öffentliche Wege sind die Abs. 1 bis 8 nicht anzuwenden.“
* **§ 75a Abs 1:** „In den Angelegenheiten dieses Landesgesetzes haben Beschwerden gemäß Art. 130 Abs. 1 Z 1 B-VG keine aufschiebende Wirkung, wenn durch den angefochtenen Bescheid eine Berechtigung eingeräumt wird.“

## Rechtsprechung

VwGH-Normsuche vom 28. 12. 2026: § 60 ein Treffer (VwGH 19. 11. 1998, 96/06/0102, ECLI:AT:VWGH:1998:1996060102.X04, der Abs 9 nur als Beispiel dafür nennt, dass
das Gesetz öffentliche Privatstraßen gesondert regelt), § 75a 0 Treffer, § 59 nicht abgefragt. Zu den modellierten Sätzen wurde
nichts gefunden.

## Geltungsbeginn

`sperreBesteht` und die übrigen Funktionen mit Stichtag geben an jedem Tag vor dem Beginn der modellierten Fassung `none`: § 59 vor dem 1. 3.
1998, § 60 (samt `verordnungGilt`) vor dem 1. 1. 2024, § 75a vor dem 1. 5. 2017. `zuVerordnen`, `zulassung`, `beseitigungAufzutragen` und
`zuzuerkennen` haben keinen Stichtag und beschreiben nur die modellierte Fassung. Frühere Fassungen sind nicht ausgewertet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Ende der fünf Jahre (§ 60 Abs 7):** Ob die Verordnung am fünften Jahrestag ihrer Wirksamkeit noch gilt, sagt der Absatz nicht. Das
  Modell gibt für diesen Tag `offen`.

## Befunde

* **Die Bausperre für die Trassen der Anlage 3 besteht ohne Verordnung; die Fünfjahresgrenze des Abs 7 nennt nur die Verordnung
  (`anlage3_ohne_frist`).**

## Nicht modelliert

* @nicht-modelliert 20000250/p60/abs3: Anhörung, Lageplan und Kundmachung ohne genannte Rechtsfolge
* @nicht-modelliert 20000250/p60/abs4/s1/satz1-2: Bedingungen und Auflagen ‚soweit erforderlich‘ und Parteistellung, ohne Maßstab
* @nicht-modelliert 20000250/p60/abs5: keine Vergütung, Rechtsfolge ohne Voraussetzung
* § 60 Abs 8, soweit er § 49 sinngemäß anwendet.
* @nicht-modelliert 20000250/p59/abs2: Verweis auf § 58 Abs 2 erster und dritter Satz (Schonung und Mitteilung beim Betreten)
* @nicht-modelliert 20000250/p75a/abs3: Beschwerde gegen den Bescheid nach Abs 2 ohne aufschiebende Wirkung, Verfahrensregel
-/

-- Modultabelle: §§ 59, 60, 75a Tiroler Straßengesetz (Bausperre für höchstens fünf Jahre, Ausnahmen, Beseitigung, aufschiebende Wirkung) | `anlage3_ohne_frist`, `gemeinde_abs2_nur_ohne_interessentschaft`

namespace AustrianLawLean.TirStrG.Bausperre

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 60 Abs 1, 2 und 9: Erlassung der Bausperre -/

/-- Die Straßen, deren Neu- oder Ausbau gesichert werden soll. -/
inductive Strasse where
  | landesstrasse
  | gemeindestrasse
  /-- Öffentliche Interessentenstraße; `interessentschaft`: besteht schon eine Straßeninteressentschaft? -/
  | interessentenstrasse (interessentschaft : Bool)
  /-- Öffentliche Privatstraße; `interesseFestgestellt`: die Behörde hat mit Bescheid das öffentliche Verkehrsinteresse
      festgestellt (Abs 9). -/
  | privatstrasse (interesseFestgestellt : Bool)
  | oeffentlicherWeg
  deriving DecidableEq, Repr

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- § 2 Abs 7: wem als Träger von Privatrechten Bau, Erhaltung und Verwaltung der Straße obliegen. Eine Gemeinde ist bei ihrer
      Gemeindestraße Straßenverwalterin und fällt hierunter. -/
  | strassenverwalter
  /-- Die Gemeinde nur in der Rolle des Abs 2: Auf ihrem Gebiet liegt die geplante öffentliche Interessentenstraße (bzw. der Teil),
      und sie verwaltet die Straße nicht selbst. -/
  | gemeindeDesGebiets
  | sonstige
  deriving DecidableEq, Repr

/-- Die Voraussetzungen der Verordnung nach Abs 1. -/
structure Antrag where
  strasse : Strasse
  antragsteller : Antragsteller
  /-- Abs 2: Es ist ein Neubau geplant (kein Ausbau); zählt nur für den Antrag der Gemeinde. -/
  neubau : Bool
  /-- lit a: Mit dem Baubeginn ist in absehbarer Zeit zu rechnen. -/
  baubeginnAbsehbar : Wertung
  /-- lit b: Die Freihaltung ist schon durch Flächenwidmungs- oder Bebauungsplan oder eine Bausperre des TROG gesichert. -/
  freihaltungGesichert : Bool
  /-- lit b: Es ist anzunehmen, dass Anlagen errichtet werden, die den Bau erheblich erschweren oder wesentlich verteuern. -/
  erschwerendeAnlagenAnzunehmen : Wertung

/-- Darf dieser Antragsteller den Antrag stellen? Die Gemeinde in der Rolle des Abs 2 nur beim geplanten Neubau einer
    Interessentenstraße ohne Interessentschaft; als Straßenverwalterin ist sie `strassenverwalter`. -/
def antragsberechtigt (s : Strasse) (neubau : Bool) : Antragsteller → Bool
  | .strassenverwalter => true
  | .gemeindeDesGebiets => s == .interessentenstrasse false && neubau
  | .sonstige => false

/-- Gilt § 60 für die Straße überhaupt (Abs 9)? -/
def erfasst : Strasse → Bool
  | .oeffentlicherWeg => false
  | .privatstrasse b => b
  | _ => true

/-- **§ 60 Abs 1**: Hat die Behörde die Bausperre zu verordnen? `nein` heißt: nach § 60 besteht keine Pflicht dazu.
    @key 20000250/p60/abs1/satz1
    @key 20000250/p60/abs1/lita
    @key 20000250/p60/abs1/litb
    @key 20000250/p60/abs2
    @key 20000250/p60/abs9 -/
def zuVerordnen (a : Antrag) : Wertung :=
  if !erfasst a.strasse || !antragsberechtigt a.strasse a.neubau a.antragsteller || a.freihaltungGesichert then nein
  else und a.baubeginnAbsehbar a.erschwerendeAnlagenAnzunehmen

/-- Muster: Landesstraße, alle Voraussetzungen erfüllt. -/
def musterAntrag : Antrag :=
  { strasse := .landesstrasse, antragsteller := .strassenverwalter, neubau := true, baubeginnAbsehbar := ja, freihaltungGesichert := false,
    erschwerendeAnlagenAnzunehmen := ja }

/-- **In der Rolle des Abs 2 kann die Gemeinde den Antrag nur stellen, solange keine Interessentschaft besteht.** -/
theorem gemeinde_abs2_nur_ohne_interessentschaft (a : Antrag) (h : a.antragsteller = .gemeindeDesGebiets)
    (hs : a.strasse ≠ .interessentenstrasse false) : zuVerordnen a = nein := by
  have : antragsberechtigt a.strasse a.neubau a.antragsteller = false := by
    rw [h]
    simp [antragsberechtigt, hs]
  simp [zuVerordnen, this]

example : zuVerordnen musterAntrag = ja ∧ zuVerordnen { musterAntrag with baubeginnAbsehbar := offen } = offen
    ∧ zuVerordnen { musterAntrag with erschwerendeAnlagenAnzunehmen := nein } = nein
    ∧ zuVerordnen { musterAntrag with freihaltungGesichert := true } = nein
    ∧ zuVerordnen { musterAntrag with strasse := .oeffentlicherWeg } = nein
    ∧ zuVerordnen { musterAntrag with strasse := .privatstrasse false } = nein
    ∧ zuVerordnen { musterAntrag with strasse := .privatstrasse true } = ja
    ∧ zuVerordnen { musterAntrag with strasse := .interessentenstrasse false, antragsteller := .gemeindeDesGebiets } = ja
    ∧ zuVerordnen { musterAntrag with strasse := .interessentenstrasse true, antragsteller := .gemeindeDesGebiets } = nein
    ∧ zuVerordnen { musterAntrag with antragsteller := .sonstige } = nein
    ∧ zuVerordnen { musterAntrag with strasse := .interessentenstrasse false, antragsteller := .gemeindeDesGebiets, neubau := false } = nein := by decide
example : zuVerordnen { musterAntrag with antragsteller := .gemeindeDesGebiets } = nein :=
  gemeinde_abs2_nur_ohne_interessentschaft _ rfl (by decide)

/-- Die Gemeinde als Straßenverwalterin ihrer Gemeindestraße stellt den Antrag wie jeder Straßenverwalter; nur in der Rolle des
    Abs 2 kann sie es bei dieser Straße nicht. -/
example : zuVerordnen { musterAntrag with strasse := .gemeindestrasse, antragsteller := .strassenverwalter } = ja
    ∧ zuVerordnen { musterAntrag with strasse := .gemeindestrasse, antragsteller := .gemeindeDesGebiets } = nein := by decide

/-! ## § 60 Abs 1 Satz 2, Abs 7 und Abs 8: Wirksamkeit -/

/-- Ab diesem Tag gilt die modellierte Fassung des § 60. -/
def giltAb : Datum := ⟨2024, 1, 1⟩

/-- **§ 60 Abs 7**: Gilt die Verordnung am Tag `s`? `wirksam` ist der Beginn ihrer Wirksamkeit, `rechtskraft` der Eintritt der
    Rechtskraft der Straßenbaubewilligung. Am fünften Jahrestag `offen`; `none`: `s` liegt vor der modellierten Fassung.
    @key 20000250/p60/abs7 -/
def verordnungGilt (wirksam : Datum) (rechtskraft : Option Datum) (s : Datum) : Option Wertung :=
  if Datum.lt s giltAb then none
  else some <|
    if Datum.lt s wirksam then nein
    else if (match rechtskraft with | some r => Datum.le r s | none => false) then nein
    else if Datum.lt s (wirksam.plusJahre 5) then ja
    else if s = wirksam.plusJahre 5 then offen
    else nein

/-- Woraus die Sperre folgt. Angenommen ist, dass die Grundfläche von der Verordnung bzw. nach der Rechtskraft vom Bauvorhaben
    betroffen ist (Abs 1 und 8); das prüft das Modell nicht. -/
structure Sperre where
  /-- Die Straße (Abs 9: öffentliche Wege und Privatstraßen ohne Feststellung sind nicht erfasst). -/
  strasse : Strasse
  /-- Beginn der Wirksamkeit einer Verordnung nach Abs 1, `none`: keine erlassen. -/
  verordnung : Option Datum
  /-- Der Grundstücksteil liegt in der künftigen Trasse einer Straße der Anlage 3 (Abs 1 Satz 2). -/
  anlage3Trasse : Bool
  /-- Eintritt der Rechtskraft der Straßenbaubewilligung. -/
  rechtskraft : Option Datum
  /-- Ist die Straßenbaubewilligung am Stichtag wirksam (Abs 8)? Nur nach Eintritt der Rechtskraft von Bedeutung. -/
  bewilligungWirksam : Wertung

/-- **§ 60 Abs 1 Satz 2, Abs 7 und 8**: Gelten am Tag `s` die Verbote des Abs 4? `none`: vor der modellierten Fassung.
    Ab der Rechtskraft der Straßenbaubewilligung gelten Abs 4 bis 6 während deren Wirksamkeit sinngemäß (Abs 8). Die Sperre für eine
    Trasse der Anlage 3 nennt kein Ende: Ist die Bewilligung nicht (mehr) wirksam, bleibt dort `offen`, ob die gesetzliche Sperre
    weiter besteht. Auf öffentliche Wege und Privatstraßen ohne Feststellung sind Abs 1 bis 8 nicht anzuwenden (Abs 9).
    @key 20000250/p60/abs1/s1
    @key 20000250/p60/abs8 -/
def sperreBesteht (g : Sperre) (s : Datum) : Option Wertung :=
  if Datum.lt s giltAb then none
  else if !erfasst g.strasse then some nein
  else if (match g.rechtskraft with | some r => Datum.le r s | none => false) then
    some (if g.anlage3Trasse then oder g.bewilligungWirksam offen else g.bewilligungWirksam)
  else if g.anlage3Trasse then some ja
  else match g.verordnung with
    | some w => verordnungGilt w g.rechtskraft s
    | none => some nein

/-- **Für eine Trasse der Anlage 3 läuft keine Fünfjahresfrist**: Vor der Rechtskraft der Straßenbaubewilligung besteht die Sperre an
    jedem Tag der Fassung. -/
theorem anlage3_ohne_frist (g : Sperre) (s : Datum) (he : erfasst g.strasse = true) (h : g.anlage3Trasse = true)
    (hr : g.rechtskraft = none)
    (hs : Datum.lt s giltAb = false) : sperreBesteht g s = some ja := by
  simp [sperreBesteht, he, h, hr, hs]

example : sperreBesteht ⟨.landesstrasse, none, true, none, nein⟩ ⟨2040, 1, 1⟩ = some ja :=
  anlage3_ohne_frist _ _ rfl rfl rfl (by decide)
example : verordnungGilt ⟨2025, 3, 3⟩ none ⟨2025, 3, 2⟩ = some nein ∧ verordnungGilt ⟨2025, 3, 3⟩ none ⟨2025, 3, 3⟩ = some ja
    ∧ verordnungGilt ⟨2025, 3, 3⟩ none ⟨2030, 3, 2⟩ = some ja ∧ verordnungGilt ⟨2025, 3, 3⟩ none ⟨2030, 3, 3⟩ = some offen
    ∧ verordnungGilt ⟨2025, 3, 3⟩ none ⟨2030, 3, 4⟩ = some nein
    ∧ verordnungGilt ⟨2025, 3, 3⟩ (some ⟨2026, 1, 1⟩) ⟨2025, 12, 31⟩ = some ja
    ∧ verordnungGilt ⟨2025, 3, 3⟩ (some ⟨2026, 1, 1⟩) ⟨2026, 1, 1⟩ = some nein
    ∧ verordnungGilt ⟨2020, 3, 3⟩ none ⟨2023, 12, 31⟩ = none
    ∧ verordnungGilt ⟨2023, 6, 1⟩ none ⟨2024, 1, 1⟩ = some ja := by decide
/-- Am Tag der Rechtskraft gilt schon Abs 8. -/
example : sperreBesteht ⟨.landesstrasse, some ⟨2025, 3, 3⟩, false, some ⟨2026, 1, 1⟩, ja⟩ ⟨2026, 1, 1⟩ = some ja := by decide
example : sperreBesteht ⟨.landesstrasse, some ⟨2025, 3, 3⟩, false, some ⟨2026, 1, 1⟩, ja⟩ ⟨2027, 1, 1⟩ = some ja
    ∧ sperreBesteht ⟨.landesstrasse, some ⟨2025, 3, 3⟩, false, some ⟨2026, 1, 1⟩, nein⟩ ⟨2027, 1, 1⟩ = some nein
    ∧ sperreBesteht ⟨.landesstrasse, none, true, some ⟨2025, 1, 1⟩, nein⟩ ⟨2027, 1, 1⟩ = some offen
    ∧ sperreBesteht ⟨.landesstrasse, none, true, some ⟨2025, 1, 1⟩, ja⟩ ⟨2027, 1, 1⟩ = some ja
    ∧ sperreBesteht ⟨.oeffentlicherWeg, none, true, none, ja⟩ ⟨2027, 1, 1⟩ = some nein
    ∧ sperreBesteht ⟨.landesstrasse, none, false, none, ja⟩ ⟨2027, 1, 1⟩ = some nein
    ∧ sperreBesteht ⟨.landesstrasse, none, true, none, ja⟩ ⟨2023, 12, 31⟩ = none := by decide

/-! ## § 60 Abs 4 und 6: Verbot, Ausnahme und Beseitigung -/

/-- Die Art des Vorhabens auf der gesperrten Fläche. -/
inductive Vorhaben where
  | neueAnlage
  /-- Vergrößerung einer bestehenden Anlage durch einen Zubau. -/
  | zubau
  /-- Anderes, etwa ein Umbau ohne Vergrößerung: Abs 4 nennt es nicht. -/
  | anderes
  deriving DecidableEq, Repr

/-- Die Tatsachen zu Abs 4. -/
structure Bau where
  art : Vorhaben
  /-- Mit der Ausführung wurde vor der Sperre in rechtlich zulässiger Weise begonnen (letzter Satz; der Satz nennt die Sperre durch
      Verordnung, für die Trassen der Anlage 3 und nach Abs 8 ist das eine **Analogie**). -/
  vorherBegonnen : Bool
  /-- Die Sperre beruht auf einer Verordnung nach Abs 1. `false`: Trasse der Anlage 3 oder Abs 8; dort sagt der letzte Satz des
      Abs 4 nichts, ein früherer Baubeginn führt auf `offen`. -/
  durchVerordnung : Bool
  /-- lit a: Erschwert oder verteuert das Vorhaben den geplanten Bau erheblich bzw. wesentlich? -/
  erschwert : Wertung
  /-- lit b: Ist die Ausnahme zum Schutz des Lebens oder der Gesundheit von Menschen erforderlich? -/
  schutzErforderlich : Wertung

/-- Ergebnis nach Abs 4, bei bestehender Sperre. -/
inductive Zulassung where
  /-- Abs 4 erfasst das Vorhaben nicht. -/
  | nichtErfasst
  /-- Auf Antrag des Bauwerbers ist eine Ausnahme zu bewilligen. -/
  | ausnahmeZuBewilligen
  /-- Es bleibt beim Verbot. -/
  | verboten
  | offen
  deriving DecidableEq, Repr

/-- **§ 60 Abs 4**: Die Ausnahme ist zu bewilligen, wenn das Vorhaben den Bau nicht erheblich erschwert oder wesentlich verteuert
    (lit a) **oder** die Ausnahme zum Schutz von Leben oder Gesundheit erforderlich ist (lit b).
    @key 20000250/p60/abs4/satz1
    @key 20000250/p60/abs4/lita
    @key 20000250/p60/abs4/litb
    @key 20000250/p60/abs4/satz2
    @key 20000250/p60/abs4/s1/satz3 -/
def zulassung (b : Bau) : Zulassung :=
  if b.art = .anderes then .nichtErfasst
  else if b.vorherBegonnen then (if b.durchVerordnung then .nichtErfasst else .offen)
  else match oder (nicht b.erschwert) b.schutzErforderlich with
    | ja => .ausnahmeZuBewilligen
    | nein => .verboten
    | Wertung.offen => .offen

/-- Muster: erschwerende neue Anlage ohne Gesundheitsgrund. -/
def musterBau : Bau := { art := .neueAnlage, vorherBegonnen := false, durchVerordnung := true, erschwert := ja, schutzErforderlich := nein }

/-- **Der Schutz von Leben oder Gesundheit trägt die Ausnahme auch, wenn das Vorhaben den Straßenbau erschwert.** -/
theorem bausperre_schutz_genuegt (b : Bau) (ha : b.art ≠ .anderes) (hv : b.vorherBegonnen = false) (hs : b.schutzErforderlich = ja) :
    zulassung b = .ausnahmeZuBewilligen := by
  have h : oder (nicht b.erschwert) b.schutzErforderlich = ja := by
    rw [hs]; cases b.erschwert <;> rfl
  simp [zulassung, ha, hv, h]

example : zulassung musterBau = .verboten ∧ zulassung { musterBau with erschwert := nein } = .ausnahmeZuBewilligen
    ∧ zulassung { musterBau with erschwert := offen } = .offen ∧ zulassung { musterBau with art := .anderes } = .nichtErfasst
    ∧ zulassung { musterBau with vorherBegonnen := true } = .nichtErfasst
    ∧ zulassung { musterBau with vorherBegonnen := true, durchVerordnung := false } = .offen := by decide
example : zulassung { musterBau with schutzErforderlich := ja } = .ausnahmeZuBewilligen :=
  bausperre_schutz_genuegt _ (by decide) rfl rfl

/-- **§ 60 Abs 6**: Ist die Beseitigung aufzutragen? `entgegen`: die Anlage wurde entgegen Abs 4 (ohne Ausnahme) errichtet oder durch
    Zubau vergrößert. Ohne Antrag des Straßenverwalters nicht.
    @key 20000250/p60/abs6 -/
def beseitigungAufzutragen (entgegen : Wertung) (antragVerwalter : Bool) : Wertung :=
  if antragVerwalter then entgegen else nein

example : beseitigungAufzutragen ja true = ja ∧ beseitigungAufzutragen ja false = nein ∧ beseitigungAufzutragen offen true = offen
    ∧ beseitigungAufzutragen nein true = nein := by decide

/-! ## § 59: Betreten von Grundstücken -/

/-- Wer das Grundstück betritt. -/
inductive Betretende where
  | behoerde
  | strassenverwalter
  deriving DecidableEq, Repr

/-- Zu welchem Zweck. -/
inductive Zweck where
  | beweisaufnahme
  /-- Kennzeichnung nach § 42 Abs 6 oder § 68 Abs 3. -/
  | kennzeichnung
  | sonstiger
  deriving DecidableEq, Repr

/-- Ab diesem Tag gilt die modellierte Fassung des § 59. -/
def giltAb59 : Datum := ⟨1998, 3, 1⟩

/-- **§ 59 Abs 1**: Muss das Betreten nach § 59 geduldet werden? Für die Art des Betretens gilt nach Abs 2 § 58 Abs 2 erster und
    dritter Satz sinngemäß (Schonung, schriftliche Mitteilung); das rechnet die Funktion nicht. `betroffen`: das Grundstück ist von einem Bauvorhaben mit Ansuchen
    nach § 41 oder von einem Enteignungsantrag betroffen. `none`: § 59 ordnet für diesen Fall nichts an (andere Titel, etwa § 58,
    bleiben möglich) oder der Tag liegt vor der Fassung.
    @key 20000250/p59/abs1 -/
def duldenNach59 (tag : Datum) (betroffen : Bool) (w : Betretende) (z : Zweck) : Option Bool :=
  if Datum.lt tag giltAb59 || !betroffen then none
  else match w, z with
    | .behoerde, .beweisaufnahme => some true
    | .strassenverwalter, .kennzeichnung => some true
    | _, _ => none

example : duldenNach59 ⟨2026, 1, 1⟩ true .behoerde .beweisaufnahme = some true
    ∧ duldenNach59 ⟨2026, 1, 1⟩ true .strassenverwalter .kennzeichnung = some true
    ∧ duldenNach59 ⟨2026, 1, 1⟩ true .strassenverwalter .beweisaufnahme = none
    ∧ duldenNach59 ⟨2026, 1, 1⟩ true .behoerde .kennzeichnung = none
    ∧ duldenNach59 ⟨2026, 1, 1⟩ false .behoerde .beweisaufnahme = none
    ∧ duldenNach59 ⟨1998, 2, 28⟩ true .behoerde .beweisaufnahme = none := by decide

/-! ## § 75a: Aufschiebende Wirkung der Beschwerde -/

/-- Ab diesem Tag gilt die modellierte Fassung des § 75a. -/
def giltAb75a : Datum := ⟨2017, 5, 1⟩

/-- **§ 75a Abs 1**: Hat die Beschwerde kraft § 75a keine aufschiebende Wirkung? `some true`: keine. `none`: Der Bescheid räumt keine
    Berechtigung ein, § 75a sagt dazu nichts, oder der Tag liegt vor der Fassung.
    @key 20000250/p75a/abs1 -/
def ohneAufschiebendeWirkung (tag : Datum) (raeumtBerechtigungEin : Bool) : Option Bool :=
  if Datum.lt tag giltAb75a || !raeumtBerechtigungEin then none else some true

/-- **§ 75a Abs 2**: Ist die aufschiebende Wirkung zuzuerkennen (bei einem Bescheid nach Abs 1)? Nur auf Antrag, wenn keine zwingenden
    öffentlichen Interessen entgegenstehen **und** nach Abwägung ein unverhältnismäßiger Nachteil verbunden wäre.
    @key 20000250/p75a/abs2 -/
def zuzuerkennen (antrag : Bool) (zwingendeInteressen nachteil : Wertung) : Wertung :=
  if antrag then und (nicht zwingendeInteressen) nachteil else nein

/-- **Zwingende öffentliche Interessen schließen die Zuerkennung aus, wie groß der Nachteil auch ist.** -/
theorem zwingende_interessen_sperren (a : Bool) (n : Wertung) : zuzuerkennen a ja n = nein := by
  cases a <;> cases n <;> rfl

example : ohneAufschiebendeWirkung ⟨2026, 1, 1⟩ true = some true ∧ ohneAufschiebendeWirkung ⟨2026, 1, 1⟩ false = none
    ∧ ohneAufschiebendeWirkung ⟨2017, 4, 30⟩ true = none := by decide
example : zuzuerkennen true nein ja = ja ∧ zuzuerkennen true nein offen = offen ∧ zuzuerkennen true nein nein = nein
    ∧ zuzuerkennen false nein ja = nein ∧ zuzuerkennen true ja ja = nein := by decide
example : zuzuerkennen true ja ja = nein := zwingende_interessen_sperren _ _

end AustrianLawLean.TirStrG.Bausperre
