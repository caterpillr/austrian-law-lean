/-!
# Arbeitskräfteüberlassung: Begriff und Beurteilungsmaßstab (§§ 3, 4 AÜG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitskräfteüberlassungsgesetz (AÜG,
Gesetzesnummer 10008655) § 3 (`NOR12103808`), § 4 (`NOR12103809`).

Zitate:
* **§ 3 Abs 1 bis 3 AÜG:** „(1) Überlassung von Arbeitskräften ist die Zurverfügungstellung von
  Arbeitskräften zur Arbeitsleistung an Dritte. (2) Überlasser ist, wer Arbeitskräfte zur
  Arbeitsleistung an Dritte vertraglich verpflichtet. (3) Beschäftiger ist, wer Arbeitskräfte eines
  Überlassers zur Arbeitsleistung für betriebseigene Aufgaben einsetzt.“
* **§ 3 Abs 4 AÜG:** „Arbeitskräfte sind Arbeitnehmer und arbeitnehmerähnliche Personen.
  Arbeitnehmerähnlich sind Personen, die, ohne in einem Arbeitsverhältnis zu stehen, im Auftrag und
  für Rechnung bestimmter Personen Arbeit leisten und wirtschaftlich unselbständig sind.“
* **§ 4 Abs 1 AÜG:** „Für die Beurteilung, ob eine Überlassung von Arbeitskräften vorliegt, ist der
  wahre wirtschaftliche Gehalt und nicht die äußere Erscheinungsform des Sachverhaltes maßgebend.“
* **§ 4 Abs 2 AÜG:** „Arbeitskräfteüberlassung liegt insbesondere auch vor, wenn die Arbeitskräfte
  ihre Arbeitsleistung im Betrieb des Werkbestellers in Erfüllung von Werkverträgen erbringen, aber
  1. kein von den Produkten, Dienstleistungen und Zwischenergebnissen des Werkbestellers
  abweichendes, unterscheidbares und dem Werkunternehmer zurechenbares Werk herstellen oder an dessen
  Herstellung mitwirken oder 2. die Arbeit nicht vorwiegend mit Material und Werkzeug des
  Werkunternehmers leisten oder 3. organisatorisch in den Betrieb des Werkbestellers eingegliedert
  sind und dessen Dienst- und Fachaufsicht unterstehen oder 4. der Werkunternehmer nicht für den
  Erfolg der Werkleistung haftet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "AÜG §4" --gericht Justiz` am 4. Dezember 2026.
* **RS0129695** (OGH, `ECLI:AT:OGH0002:2014:RS0129695`): „Der Gesetzgeber stellt mit der Verwendung
  des Wortes ‚oder‘ klar, dass der wahre wirtschaftliche Gehalt schon dann der einer
  Arbeitskräfteüberlassung ist, wenn auch nur eines der demonstrativ aufgezählten
  Tatbestandselemente zutrifft.“ Das ist die Grundlage von `ein_kriterium_genuegt`.

## Befunde

* **Ein Kriterium genügt (`ein_kriterium_genuegt`):** Trifft bei einem Werkvertrag im Betrieb des
  Werkbestellers auch nur eines der vier Merkmale des § 4 Abs 2 zu, liegt im Modell
  Arbeitskräfteüberlassung vor; nur wenn alle vier Merkmale „gut“ ausfallen, bleibt `keinIndiz`.
* **Kein Freispruch durch `keinIndiz`:** Das Modell sagt dann nur, dass § 4 Abs 2 nichts ergibt. Ob
  nach § 4 Abs 1 (wahrer wirtschaftlicher Gehalt) trotzdem eine Überlassung vorliegt, bleibt offen;
  deshalb ist das Ergebnis kein „Werkvertrag“ (Ergebnistyp `Beurteilung`).
* **Annahme:** Die vier Merkmale und ob jemand Arbeitnehmer oder wirtschaftlich unselbständig ist,
  sind Parameter (Tatfragen).

## Nicht modelliert

* Wann ein Merkmal tatsächlich erfüllt ist (Abgrenzung Werkvertrag und Dienstverschaffung im Einzelfall,
  Gesamtbetrachtung nach § 4 Abs 1), arbeitnehmerähnliche Personen im Einzelnen, Arbeitsvermittlung,
  Konzernprivileg und Ausnahmen vom Anwendungsbereich (§ 1 AÜG), Gewerbeberechtigung (§ 4 Abs 3 GewO).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AUeG.Begriff

/-- Eine Person, die Arbeit leistet, mit den Tatsachen aus § 3 Abs 4 AÜG. -/
structure Person where
  /-- Die Person steht in einem Arbeitsverhältnis (Arbeitnehmer). -/
  arbeitsverhaeltnis : Bool
  /-- Sie leistet im Auftrag und für Rechnung bestimmter Personen Arbeit. -/
  imAuftragFuerRechnung : Bool := false
  /-- Sie ist wirtschaftlich unselbständig. -/
  wirtschaftlichUnselbstaendig : Bool := false
  deriving DecidableEq, Repr

/-- § 3 Abs 4 AÜG: Arbeitskräfte sind Arbeitnehmer und arbeitnehmerähnliche Personen. Arbeitnehmerähnlich
    ist, wer ohne Arbeitsverhältnis im Auftrag und für Rechnung bestimmter Personen Arbeit leistet und
    wirtschaftlich unselbständig ist. -/
def istArbeitskraft (p : Person) : Bool :=
  p.arbeitsverhaeltnis || (p.imAuftragFuerRechnung && p.wirtschaftlichUnselbstaendig)

/-- Der Einsatz einer Person bei einem Dritten (§ 3 Abs 1 bis 3 AÜG). -/
structure Einsatz where
  /-- Die Person, die arbeitet. -/
  person : Person
  /-- § 3 Abs 1 und 2: Ein anderer (der Überlasser) hat sie vertraglich zur Arbeitsleistung an einen
      Dritten verpflichtet und stellt sie ihm zur Verfügung. -/
  anDrittenZurVerfuegung : Bool
  /-- § 3 Abs 3: Der Dritte setzt sie für betriebseigene Aufgaben ein. -/
  betriebseigeneAufgaben : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 4 AÜG: Überlassung von Arbeitskräften ist die Zurverfügungstellung von
    Arbeitskräften zur Arbeitsleistung an Dritte. -/
def istUeberlassung (e : Einsatz) : Bool :=
  istArbeitskraft e.person && e.anDrittenZurVerfuegung

/-- § 3 Abs 3 AÜG: Der Dritte ist Beschäftiger, wenn er Arbeitskräfte eines Überlassers für
    betriebseigene Aufgaben einsetzt. -/
def istBeschaeftiger (e : Einsatz) : Bool :=
  istUeberlassung e && e.betriebseigeneAufgaben

/-- Die vier Merkmale eines Werkvertrags im Betrieb des Werkbestellers nach § 4 Abs 2 AÜG, jeweils so
    formuliert, dass `true` für einen echten Werkvertrag spricht. -/
structure Werkvertrag where
  /-- Z 1: Es wird ein vom Werkbesteller unterscheidbares, dem Werkunternehmer zurechenbares Werk
      hergestellt (oder an dessen Herstellung mitgewirkt). -/
  unterscheidbaresWerk : Bool
  /-- Z 2: Die Arbeit wird vorwiegend mit Material und Werkzeug des Werkunternehmers geleistet. -/
  vorwiegendEigenesMaterial : Bool
  /-- Z 3: Die Arbeitskräfte sind organisatorisch in den Betrieb des Werkbestellers eingegliedert und
      unterstehen dessen Dienst- und Fachaufsicht (`true` spricht hier für Überlassung). -/
  eingegliedertUnterAufsicht : Bool
  /-- Z 4: Der Werkunternehmer haftet für den Erfolg der Werkleistung. -/
  haftetFuerErfolg : Bool
  deriving DecidableEq, Repr

/-- Welche Ziffern des § 4 Abs 2 AÜG zutreffen (Z 1: kein unterscheidbares Werk, Z 2: nicht vorwiegend
    eigenes Material und Werkzeug, Z 3: eingegliedert und unterstellt, Z 4: keine Erfolgshaftung). -/
def zutreffendeZiffern (w : Werkvertrag) : List Nat :=
  (if w.unterscheidbaresWerk then [] else [1]) ++
  (if w.vorwiegendEigenesMaterial then [] else [2]) ++
  (if w.eingegliedertUnterAufsicht then [3] else []) ++
  (if w.haftetFuerErfolg then [] else [4])

/-- Ergebnis der Prüfung nach § 4 Abs 2 AÜG (ehrlicher Ergebnistyp). -/
inductive Beurteilung where
  /-- Mindestens eine Ziffer des § 4 Abs 2 trifft zu: Arbeitskräfteüberlassung (mit den Ziffern). -/
  | ueberlassung (ziffern : List Nat)
  /-- Keine Ziffer trifft zu. Das ist kein Freispruch: § 4 Abs 1 (wahrer wirtschaftlicher Gehalt)
      bleibt zu prüfen. -/
  | keinIndiz
  deriving DecidableEq, Repr

/-- § 4 Abs 2 AÜG: Überlassung, sobald auch nur eine der vier Ziffern zutrifft. -/
def beurteilung (w : Werkvertrag) : Beurteilung :=
  match zutreffendeZiffern w with
  | [] => .keinIndiz
  | zs => .ueberlassung zs

/-- Satz zu § 4 Abs 2 AÜG mit RS0129695: Trifft auch nur eine der vier Ziffern zu, ist es Überlassung;
    nur wenn keine zutrifft, bleibt `keinIndiz`. -/
theorem ein_kriterium_genuegt (w : Werkvertrag) :
    (beurteilung w ≠ .keinIndiz) ↔
      (w.unterscheidbaresWerk = false ∨ w.vorwiegendEigenesMaterial = false ∨
       w.eingegliedertUnterAufsicht = true ∨ w.haftetFuerErfolg = false) := by
  obtain ⟨a, b, c, d⟩ := w
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- Nicht-Leerheit: Ein Werkvertrag, bei dem alle vier Merkmale für ein echtes Werk sprechen, ergibt
    `keinIndiz`. -/
example : beurteilung ⟨true, true, false, true⟩ = .keinIndiz := by decide

/-- Eingegliedert und unter fremder Aufsicht, aber mit eigenem Werk, Material und Erfolgshaftung: Z 3
    allein genügt. -/
example : beurteilung ⟨true, true, true, true⟩ = .ueberlassung [3] := by decide

/-- Ohne Erfolgshaftung (Z 4) und ohne eigenes Werkzeug (Z 2): zwei Ziffern. -/
example : beurteilung ⟨true, false, false, false⟩ = .ueberlassung [2, 4] := by decide

/-- Ein Arbeitnehmer, der bei einem Dritten für dessen betriebseigene Aufgaben arbeitet, ist
    überlassen (`true`); ein Selbständiger nicht (`false`). -/
example :
    istBeschaeftiger ⟨⟨true, false, false⟩, true, true⟩ = true ∧
    istUeberlassung ⟨⟨false, false, false⟩, true, true⟩ = false ∧
    istBeschaeftiger ⟨⟨true, false, false⟩, true, false⟩ = false := by decide

/-- Arbeitnehmerähnliche Personen sind Arbeitskräfte, wenn beide Tatsachen vorliegen; eine nur im
    Auftrag Arbeitende, aber wirtschaftlich Selbständige nicht. -/
theorem arbeitnehmeraehnlich_braucht_beides :
    istArbeitskraft ⟨false, true, true⟩ = true ∧
    istArbeitskraft ⟨false, true, false⟩ = false ∧
    istArbeitskraft ⟨false, false, true⟩ = false := by decide

/-- Jeder Arbeitnehmer ist Arbeitskraft. -/
theorem arbeitnehmer_ist_arbeitskraft (p : Person) (h : p.arbeitsverhaeltnis = true) :
    istArbeitskraft p = true := by
  simp [istArbeitskraft, h]

end AustrianLawLean.AUeG.Begriff
