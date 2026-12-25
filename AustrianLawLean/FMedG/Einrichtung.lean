import AustrianLawLean.FMedG.Zulaessigkeit
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Medizinisch unterstützte Fortpflanzung: Meldung, Zulassung und Verwendung der Zellen (§§ 5, 9, 14 Abs 3 FMedG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Fortpflanzungsmedizingesetz, Gesetzesnummer `10003046`). § 5
(`NOR40096658`, seit 20. 3. 2008), § 9 (`NOR40168496`), § 14 (`NOR40168501`), beide seit 24. 2. 2015. Quelle: RIS, CC BY 4.0.

Zitate:
* **§ 5 Abs 1 FMedG:** „Der ärztliche Leiter einer Krankenanstalt und der Facharzt haben die Absicht, in der Krankenanstalt
  bzw. Ordinationsstätte Methoden nach § 1 Abs. 2 Z 1 mit dem Samen des Ehegatten oder Lebensgefährten anzuwenden, dem
  Landeshauptmann zu melden. Über die Meldung ist auf Antrag eine Bestätigung zu erteilen.“
* **§ 5 Abs 2 FMedG:** „Der ärztliche Leiter einer Krankenanstalt, in der die Durchführung anderer medizinisch unterstützter
  Fortpflanzungen beabsichtigt ist, hat beim Landeshauptmann die Zulassung hiefür zu beantragen. Die Zulassung ist zu
  erteilen, wenn auf Grund der personellen und sachlichen Ausstattung und des Vorliegens der rechtlichen Befugnisse eine dem
  Stand der medizinischen Wissenschaft und Erfahrung entsprechende Durchführung der medizinisch unterstützten
  Fortpflanzungen gewährleistet ist. Weiters muß die Möglichkeit zu einer ausreichenden psychologischen Beratung und einer
  psychotherapeutischen Betreuung gegeben sein.“
* **§ 5 Abs 3 FMedG:** „Der Landeshauptmann hat die Zulassung zu widerrufen, wenn deren Voraussetzungen nicht mehr gegeben
  sind. Er hat ferner die Zulassung zu widerrufen bzw. die Anwendung der Methode nach § 1 Abs. 2 Z 1 mit dem Samen des
  Ehegatten oder Lebensgefährten zu untersagen, wenn die Bestimmungen dieses Bundesgesetzes schwerwiegend oder trotz
  Ermahnung wiederholt verletzt worden sind.“
* **§ 9 FMedG:** „(1) Entwicklungsfähige Zellen dürfen – soweit in § 2a nichts anderes geregelt ist – nicht für andere
  Zwecke als für medizinisch unterstützte Fortpflanzungen verwendet werden. (2) Entwicklungsfähige Zellen dürfen nur insoweit
  untersucht und behandelt werden, als dies nach dem Stand der medizinischen Wissenschaft und Erfahrung zur Herbeiführung
  einer Schwangerschaft oder zur Durchführung einer Präimplantationsdiagnostik nach § 2a erforderlich ist. Das Gleiche gilt
  für Samen und Eizellen, die für medizinisch unterstützte Fortpflanzungen verwendet werden sollen. (3) Eingriffe in die
  Keimzellbahn sind unzulässig. Dies gilt, außer in den in § 2a geregelten Fällen, auch für genetische Untersuchungen der
  entwicklungsfähigen Zellen vor deren Einbringen in den Körper einer Frau.“
* **§ 14 Abs 3 FMedG:** „Samen verschiedener Männer und Eizellen verschiedener Frauen dürfen für eine medizinisch
  unterstützte Fortpflanzung nicht verwendet werden.“

## Geltungsbeginn

§ 5 gilt in dieser Fassung seit 20. 3. 2008 (Nummer `NOR40096658`), §§ 9 und 14 seit 24. 2. 2015; § 26 Abs 4 wendet sie
auch auf vorher begonnene Aufbewahrungen, Verwendungen, Untersuchungen und Behandlungen an. `verwendung` nimmt den Tag der Handlung und gibt davor
`nichtModelliert`; die Funktionen zu § 5 haben keinen Tag und rechnen die Fassung seit 20. 3. 2008.

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026): `ris.py judikatur "FMedG §5"` (Justiz, VwGH): kein Treffer. Zu §§ 9 und 14 Abs 3 wurde keine
Entscheidung gefunden (Abfragen `"FMedG §9"` und `"FMedG §14"`, Justiz und VwGH).

## Befunde

* **Meldung genau dort, wo die Ordination genügt** (`meldung_gdw_ordination`): Die Methode, für die eine Meldung reicht (§ 5
  Abs 1), ist dieselbe, die auch in einer Ordination durchgeführt werden darf (`Zulaessigkeit.ort`, § 4 Abs 2). Für jede
  andere braucht es die Zulassung einer Krankenanstalt.
* **Die Beratungsmöglichkeit ist zwingend** (`ohne_beratung_keine_zulassung`): Fehlt die psychologische oder
  psychotherapeutische Möglichkeit, ist die Zulassung zu versagen, wie die Ausstattung beurteilt wird.
* **Untersagung der Insemination nur bei Verletzungen** (`untersagung_gdw`, `untersagung_nur_bei_verletzung`): Der erste Satz des § 5 Abs 3
  (Wegfall der Voraussetzungen) betrifft nur die Zulassung; gemeldete Ordinationen kann der Landeshauptmann nur wegen
  Verletzungen untersagen.

## Nicht modelliert

* § 5 Abs 1 Satz 2 (Bestätigung der Meldung), die Ausstattung im Einzelnen und die Fristen des Verfahrens.
* § 10 (nur die notwendigen Eizellen befruchten und einbringen): ärztliche Wertung.
* Ob die in § 2a geregelten Ausnahmen der §§ 9 Abs 1 und 3 vorliegen (Zulassung der Einrichtung und so weiter): Eingabe
  `pidNach2a`.
* Die Strafen: `FMedG/Strafen.lean`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 9, 14 Abs 3 FMedG (Meldung oder Zulassung, Widerruf, Verwendung der Zellen) | `meldung_gdw_ordination`, `ohne_beratung_keine_zulassung`, `keimbahn_nie`

namespace AustrianLawLean.FMedG.Einrichtung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FMedG.Zulaessigkeit (Methode Herkunft Ort ort)

/-! ## Meldung oder Zulassung (§ 5) -/

/-- Welches Verfahren vor dem Landeshauptmann nötig ist. -/
inductive Weg where
  | meldung
  | zulassung
  deriving DecidableEq, Repr

/-- § 5 Abs 1 und 2: Meldung nur für die Insemination mit dem Samen des Partners, sonst Zulassung. § 5 Abs 1 nennt den
    Samen „des Ehegatten oder Lebensgefährten“; für den eingetragenen Partner wie in `Zulaessigkeit.ort` **Analogie**. -/
def erforderlich (m : Methode) (h : Herkunft) : Weg :=
  if m == .samenEinbringen && h == .desPaares then .meldung else .zulassung

/-- **Satz (alle Methoden und Herkünfte):** Die Meldung reicht genau dort, wo auch die Ordination zulässig ist. -/
theorem meldung_gdw_ordination (m : Methode) (h : Herkunft) :
    erforderlich m h = .meldung ↔ ort m h = .auchOrdination := by
  cases m <;> cases h <;> decide

/-- Ergebnis eines Zulassungsantrags. -/
inductive Zulassung where
  | erteilen
  | versagen
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 2 Satz 2 und 3: Ausstattung und Befugnisse und die Möglichkeit zu „ausreichender“ psychologischer Beratung und
    psychotherapeutischer Betreuung, beides Wertungen. Ein feststehendes Fehlen versagt auch bei offener anderer Wertung. -/
def zulassungEntscheidung (ausstattung beratung : Wertung) : Zulassung :=
  match Wertung.und ausstattung beratung with
  | .ja => .erteilen
  | .nein => .versagen
  | .offen => .offen

/-- **Satz:** Fehlt die ausreichende Beratung oder Betreuung, gibt es keine Zulassung. -/
theorem ohne_beratung_keine_zulassung (a : Wertung) : zulassungEntscheidung a .nein = .versagen := by
  cases a <;> rfl

/-- Nicht-Leerheit: alle Ausgänge. -/
theorem fmedg_zulassung_beispiele :
    zulassungEntscheidung .ja .ja = .erteilen ∧ zulassungEntscheidung .nein .offen = .versagen ∧
    zulassungEntscheidung .offen .ja = .offen ∧ zulassungEntscheidung .ja .offen = .offen := by
  decide

/-- Was der Landeshauptmann bei einer bestehenden Zulassung oder Meldung zu tun hat. -/
inductive Einschreiten where
  | widerrufen
  | untersagen
  | keinGrund
  | offen
  deriving DecidableEq, Repr

/-- § 5 Abs 3: Der Wegfall der Voraussetzungen (nur bei Zulassungen) und schwerwiegende oder trotz Ermahnung wiederholte
    Verletzungen. -/
def einschreiten (w : Weg) (voraussetzungenWeggefallen schwerwiegendVerletzt : Wertung) (wiederholt ermahnt : Bool) :
    Einschreiten :=
  let verletzt := Wertung.oder schwerwiegendVerletzt (Wertung.ofBool (wiederholt && ermahnt))
  match w with
  | .zulassung =>
    match Wertung.oder voraussetzungenWeggefallen verletzt with
    | .ja => .widerrufen
    | .nein => .keinGrund
    | .offen => .offen
  | .meldung =>
    match verletzt with
    | .ja => .untersagen
    | .nein => .keinGrund
    | .offen => .offen

/-- **Satz (nur Zulassung):** Bei einer Meldung ändert der Wegfall der Voraussetzungen nichts. -/
theorem untersagung_nur_bei_verletzung (a b s : Wertung) (w e : Bool) :
    einschreiten .meldung a s w e = einschreiten .meldung b s w e := rfl

/-- **Satz (genau dann):** Eine gemeldete Ordination wird genau bei schwerwiegender oder trotz Ermahnung wiederholter
    Verletzung untersagt. -/
theorem untersagung_gdw (a s : Wertung) (w e : Bool) :
    einschreiten .meldung a s w e = .untersagen ↔ s = .ja ∨ (w = true ∧ e = true) := by
  cases s <;> cases w <;> cases e <;> simp [einschreiten, Wertung.oder, Wertung.ofBool]

/-- **Satz (Wiederholung ohne Ermahnung reicht nicht):** Ohne schwere Verletzung und ohne Ermahnung gibt es bei einer
    Meldung keinen Grund. -/
theorem wiederholt_ohne_ermahnung (a : Wertung) (w : Bool) : einschreiten .meldung a .nein w false = .keinGrund := by
  cases w <;> rfl

/-- Nicht-Leerheit: alle Ausgänge. -/
theorem fmedg_einschreiten_beispiele :
    einschreiten .zulassung .ja .nein false false = .widerrufen ∧ einschreiten .meldung .ja .nein false false = .keinGrund ∧
    einschreiten .meldung .nein .nein true true = .untersagen ∧ einschreiten .meldung .nein .ja false false = .untersagen ∧
    einschreiten .zulassung .offen .nein false false = .offen ∧ einschreiten .meldung .nein .offen false false = .offen := by
  decide

/-! ## Verwendung der Zellen (§§ 9 und 14 Abs 3) -/

/-- Was mit entwicklungsfähigen Zellen, Samen oder Eizellen getan wird. -/
inductive Handlung where
  /-- Verwendung entwicklungsfähiger Zellen für einen Zweck; `fuerFortpflanzung` oder `pidNach2a`. -/
  | verwenden (fuerFortpflanzung pidNach2a : Bool)
  /-- Untersuchung oder Behandlung. `entwicklungsfaehig`: entwicklungsfähige Zellen (sonst Samen oder Eizellen);
      `fuerFortpflanzungBestimmt`: Samen oder Eizellen, die für eine Fortpflanzung verwendet werden sollen (§ 9 Abs 2 Satz 2). -/
  | untersuchen (entwicklungsfaehig fuerFortpflanzungBestimmt : Bool) (erforderlich : Wertung)
  /-- Eingriff in die Keimzellbahn. -/
  | keimbahneingriff
  /-- Genetische Untersuchung der entwicklungsfähigen Zellen vor dem Einbringen; `nach2a`: ein in § 2a geregelter Fall. -/
  | genetischeUntersuchung (nach2a : Bool)
  /-- Verwendung von Samen mehrerer Männer oder Eizellen mehrerer Frauen. -/
  | mischen
  deriving DecidableEq, Repr

/-- Ergebnis nach §§ 9 und 14 Abs 3. -/
inductive Verwendung where
  | verboten
  /-- Diese Bestimmungen verbieten die Handlung nicht; andere sind nicht geprüft. -/
  | nichtVerboten
  | offen
  /-- Vor dem 24. 2. 2015. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- §§ 9 und 14 Abs 3 am Tag der Handlung (§ 26 Abs 4). -/
def verwendung (h : Handlung) (stichtag : Datum) : Verwendung :=
  if !Datum.le ⟨2015, 2, 24⟩ stichtag then .nichtModelliert
  else
    match h with
    | .verwenden fort pid => if fort || pid then .nichtVerboten else .verboten
    | .untersuchen entw best e =>
      if !entw && !best then .nichtVerboten
      else
      match e with
      | .ja => .nichtVerboten
      | .nein => .verboten
      | .offen => .offen
    | .keimbahneingriff => .verboten
    | .genetischeUntersuchung n => if n then .nichtVerboten else .verboten
    | .mischen => .verboten

/-- **Satz (alle Tage ab 24. 2. 2015):** Ein Eingriff in die Keimzellbahn und das Mischen sind immer verboten. -/
theorem keimbahn_nie (d : Datum) (h : Datum.le ⟨2015, 2, 24⟩ d = true) :
    verwendung .keimbahneingriff d = .verboten ∧ verwendung .mischen d = .verboten := by
  simp [verwendung, h]

/-- Nicht-Leerheit und Grenze: am 23. 2. 2015 nicht modelliert, am 24. 2. 2015 alle Ausgänge. -/
theorem fmedg_verwendung_beispiele :
    verwendung .keimbahneingriff ⟨2015, 2, 23⟩ = .nichtModelliert ∧
    verwendung (.verwenden false false) ⟨2015, 2, 24⟩ = .verboten ∧
    verwendung (.verwenden false true) ⟨2015, 2, 24⟩ = .nichtVerboten ∧
    verwendung (.verwenden true false) ⟨2026, 1, 1⟩ = .nichtVerboten ∧
    verwendung (.untersuchen true false .ja) ⟨2026, 1, 1⟩ = .nichtVerboten ∧ verwendung (.untersuchen false true .nein) ⟨2026, 1, 1⟩ = .verboten ∧
    verwendung (.untersuchen true false .offen) ⟨2026, 1, 1⟩ = .offen ∧
    verwendung (.genetischeUntersuchung false) ⟨2026, 1, 1⟩ = .verboten ∧
    verwendung (.genetischeUntersuchung true) ⟨2026, 1, 1⟩ = .nichtVerboten ∧
    verwendung (.untersuchen false false .nein) ⟨2026, 1, 1⟩ = .nichtVerboten := by
  decide

end AustrianLawLean.FMedG.Einrichtung
