/-!
# Grenzüberschreitende Überlassung (§§ 15, 16, 16a AÜG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitskräfteüberlassungsgesetz (AÜG)
§ 15 (`NOR40142955`), § 16 (`NOR12103821`), § 16a (`NOR12117647`).

Zitate:
* **§ 16a AÜG:** „Auf Überlassungen innerhalb des Europäischen Wirtschaftsraumes (EWR) ist § 16 nicht
  anzuwenden.“
* **§ 16 Abs 1 AÜG:** „Die Überlassung von Arbeitskräften von Österreich in das Ausland ist nur
  zulässig, wenn eine Verordnung gemäß § 15 Abs. 1 Z 3 besteht oder ausnahmsweise eine Bewilligung
  gemäß Abs. 2 erteilt wurde.“
* **§ 16 Abs 2 AÜG:** „Die Bewilligung der Überlassung von Arbeitskräften von Österreich in das
  Ausland kann auf Antrag des Überlassers erteilt werden, wenn keine arbeitsmarktlichen oder
  volkswirtschaftlichen Gründe dagegen sprechen und der Schutz der Arbeitskräfte nicht gefährdet ist.“
* **§ 16 Abs 3 AÜG:** „Die Überlassung von Arbeitskräften vom Ausland nach Österreich ist nur zulässig,
  wenn ausnahmsweise eine Bewilligung gemäß Abs. 4 erteilt wurde.“
* **§ 16 Abs 4 AÜG:** „Die Bewilligung der Überlassung von Arbeitskräften vom Ausland nach Österreich
  kann auf Antrag des Beschäftigers erteilt werden, wenn 1. die Beschäftigung besonders qualifizierter
  Fachkräfte aus arbeitsmarktlichen und volkswirtschaftlichen Gründen unumgänglich notwendig ist, 2.
  diese Arbeitskräfte ausschließlich im Wege der Überlassung aus dem Ausland verfügbar sind und 3.
  deren Beschäftigung keine Gefährdung der Lohn- und Arbeitsbedingungen inländischer Arbeitnehmer
  bewirkt.“
* **§ 16 Abs 5 AÜG:** „Die Bewilligung nach Abs. 4 darf nicht erteilt werden, wenn der Beschäftiger 1.
  gegen die Vorschriften des Arbeitskräfteüberlassungsgesetzes verstoßen hat oder 2. unzulässige
  Arbeitsvermittlung betrieben hat oder 3. Verpflichtungen eines Arbeitgebers, die sich aus dem
  Arbeitsrecht einschließlich des Arbeitnehmerschutzes oder dem Sozialversicherungsrecht ergeben,
  erheblich verletzt hat.“
* **§ 15 Abs 1 Z 3 AÜG:** Der Bundesminister kann durch Verordnung festlegen, dass „3. die Überlassung
  von Arbeitskräften von Österreich in bestimmte Staaten zulässig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "AÜG §16" --gericht Justiz` am 4. Dezember 2026 (1 Treffer).
* **RS0114999** (OGH, `ECLI:AT:OGH0002:2001:RS0114999`, zu § 16 Abs 3 und 4 AÜG und § 29 AuslBG): Eine
  analoge Anwendung des § 29 AuslBG auf Dienstverschaffungsverträge zwischen ausländischem Überlasser
  und inländischem Beschäftiger, die sowohl gegen § 16 Abs 3 AÜG als auch § 4 AuslBG verstoßen,
  scheide aus; dem ausländischen Überlasser stehe bei Nichtigkeit des Vertrags auch kein
  bereicherungsrechtlicher Anspruch zu. Die Rechtsfolgen einer Überlassung ohne Bewilligung sind im
  Modell nicht abgebildet.

## Befunde

* **Innerhalb des EWR gilt § 16 nicht (`ewr_keine_bewilligung`):** Überlassungen innerhalb des EWR
  brauchen keine Verordnung und keine Bewilligung nach § 16 (§ 16a). Das heißt nicht, dass sonst nichts
  gilt: Entgelt, Dienstzettel (§ 11 Abs 6) und Information (§ 12 Abs 3) bleiben.
* **Hinein nur mit Bewilligung (`ins_inland_nur_mit_bewilligung`):** Außerhalb des EWR ist die
  Überlassung nach Österreich ohne Bewilligung nach Abs 4 nie zulässig.
* **Bewilligung ausgeschlossen (`bewilligung_ausgeschlossen_bei_verstoss`):** Hat der Beschäftiger gegen
  das AÜG verstoßen, unzulässig vermittelt oder Arbeitgeberpflichten erheblich verletzt, darf nicht
  bewilligt werden (Abs 5), auch wenn die Voraussetzungen des Abs 4 vorliegen. Liegen diese vor und
  gibt es keinen Ausschlussgrund, ist die Bewilligung nur **möglich**: „kann erteilt werden“ ist
  Ermessen (Ergebnistyp `Bewilligung.erteilbar`, nicht „erteilt“).

## Nicht modelliert

* Welche Staaten Verordnungen nach § 15 Abs 1 Z 3 erfassen (Parameter), die Verordnungsermächtigungen
  nach § 15 Abs 1 Z 1 und 2 (Höchstanteile, Höchstdauer) samt der Grenze von einem Zehntel (§ 15
  Abs 2), Befristung und Widerruf der Bewilligung (Abs 6 und 7), Entsendung und Verwaltungsstrafen
  (§ 22), das Verfahren, und was im Einzelfall „arbeitsmarktliche Gründe“ oder „Gefährdung“ sind
  (Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AUeG.Grenzueberschreitend

/-- Richtung der Überlassung über die Grenze. -/
inductive Richtung where
  /-- Von Österreich in das Ausland (§ 16 Abs 1 und 2). -/
  | insAusland
  /-- Vom Ausland nach Österreich (§ 16 Abs 3 bis 5). -/
  | insInland
  deriving DecidableEq, Repr

/-- Die für § 16 AÜG maßgebenden Tatsachen. -/
structure Lage where
  richtung : Richtung
  /-- § 16a: Die Überlassung geschieht innerhalb des Europäischen Wirtschaftsraumes. -/
  innerhalbEwr : Bool := false
  /-- § 16 Abs 1: Für den Zielstaat besteht eine Verordnung nach § 15 Abs 1 Z 3. -/
  verordnungFuerZielstaat : Bool := false
  /-- Eine Bewilligung wurde erteilt (Abs 2 bzw. Abs 4). -/
  bewilligungErteilt : Bool := false
  deriving DecidableEq, Repr

/-- § 16 und § 16a AÜG: Ist die Überlassung unter dem Gesichtspunkt dieser Bestimmungen zulässig?
    Innerhalb des EWR ist § 16 nicht anzuwenden (dann bleibt die Zulässigkeit hier nicht geprüft und
    ist `true`: keine Beschränkung nach § 16). Ins Ausland: Verordnung oder Bewilligung. Ins Inland:
    nur mit Bewilligung. -/
def zulaessig (l : Lage) : Bool :=
  l.innerhalbEwr ||
  match l.richtung with
  | .insAusland => l.verordnungFuerZielstaat || l.bewilligungErteilt
  | .insInland => l.bewilligungErteilt

/-- Satz zu § 16a: Innerhalb des EWR gibt es keine Beschränkung nach § 16. -/
theorem ewr_keine_bewilligung (l : Lage) (h : l.innerhalbEwr = true) : zulaessig l = true := by
  simp [zulaessig, h]

/-- Satz zu § 16 Abs 3: Außerhalb des EWR ist die Überlassung nach Österreich ohne Bewilligung nie
    zulässig (auch nicht mit einer Verordnung nach § 15 Abs 1 Z 3, die nur Überlassungen von Österreich
    ins Ausland betrifft). -/
theorem ins_inland_nur_mit_bewilligung (v : Bool) :
    zulaessig { richtung := .insInland, innerhalbEwr := false, verordnungFuerZielstaat := v,
                bewilligungErteilt := false } = false := by
  cases v <;> decide

/-- Nicht-Leerheit: Alle Ausgänge. Ins Ausland außerhalb des EWR mit Verordnung zulässig, ohne
    Verordnung und Bewilligung nicht, mit Bewilligung ja; ins Inland nur mit Bewilligung; im EWR
    immer. -/
example :
    zulaessig { richtung := .insAusland, verordnungFuerZielstaat := true } = true ∧
    zulaessig { richtung := .insAusland } = false ∧
    zulaessig { richtung := .insAusland, bewilligungErteilt := true } = true ∧
    zulaessig { richtung := .insInland, bewilligungErteilt := true } = true ∧
    zulaessig { richtung := .insInland } = false ∧
    zulaessig { richtung := .insInland, innerhalbEwr := true } = true := by decide

/-- Ergebnis der Prüfung, ob eine Bewilligung nach § 16 Abs 4 und 5 AÜG in Frage kommt. -/
inductive Bewilligung where
  /-- Ein Ausschlussgrund nach Abs 5 liegt vor: darf nicht erteilt werden. -/
  | ausgeschlossen
  /-- Eine Voraussetzung nach Abs 4 fehlt: kann nicht erteilt werden. -/
  | voraussetzungFehlt
  /-- Voraussetzungen erfüllt, kein Ausschlussgrund: Die Behörde „kann“ erteilen (Ermessen). -/
  | erteilbar
  deriving DecidableEq, Repr

/-- Antrag des Beschäftigers auf Bewilligung der Überlassung vom Ausland nach Österreich. -/
structure Antrag where
  /-- Abs 4 Z 1: besonders qualifizierte Fachkräfte unumgänglich notwendig. -/
  qualifizierteFachkraefteNotwendig : Bool
  /-- Abs 4 Z 2: nur im Wege der Überlassung aus dem Ausland verfügbar. -/
  nurDurchUeberlassungVerfuegbar : Bool
  /-- Abs 4 Z 3: keine Gefährdung der Lohn- und Arbeitsbedingungen inländischer Arbeitnehmer. -/
  keineGefaehrdungInlaendischer : Bool
  /-- Abs 5 Z 1: Verstoß des Beschäftigers gegen das AÜG. -/
  verstossGegenAueG : Bool := false
  /-- Abs 5 Z 2: unzulässige Arbeitsvermittlung. -/
  unzulaessigeVermittlung : Bool := false
  /-- Abs 5 Z 3: erhebliche Verletzung von Arbeitgeberpflichten (Arbeitsrecht, Arbeitnehmerschutz,
      Sozialversicherungsrecht). -/
  erheblicheVerletzung : Bool := false
  deriving DecidableEq, Repr

/-- § 16 Abs 4 und 5 AÜG. Ein Ausschlussgrund nach Abs 5 geht vor. -/
def pruefeBewilligung (a : Antrag) : Bewilligung :=
  if a.verstossGegenAueG || a.unzulaessigeVermittlung || a.erheblicheVerletzung then .ausgeschlossen
  else if a.qualifizierteFachkraefteNotwendig && a.nurDurchUeberlassungVerfuegbar &&
      a.keineGefaehrdungInlaendischer then .erteilbar
  else .voraussetzungFehlt

/-- Satz zu Abs 5: Mit einem Ausschlussgrund ist die Bewilligung ausgeschlossen, selbst wenn die
    Voraussetzungen des Abs 4 vorliegen. -/
theorem bewilligung_ausgeschlossen_bei_verstoss (a : Antrag)
    (h : a.verstossGegenAueG = true ∨ a.unzulaessigeVermittlung = true ∨
         a.erheblicheVerletzung = true) :
    pruefeBewilligung a = .ausgeschlossen := by
  rcases h with h | h | h <;> simp [pruefeBewilligung, h]

/-- Satz zu Abs 4: Fehlt eine der drei Voraussetzungen und liegt kein Ausschlussgrund vor, ist
    die Bewilligung nicht erteilbar. -/
theorem erteilbar_braucht_alle_drei (a : Antrag) (h : pruefeBewilligung a = .erteilbar) :
    a.qualifizierteFachkraefteNotwendig = true ∧ a.nurDurchUeberlassungVerfuegbar = true ∧
    a.keineGefaehrdungInlaendischer = true := by
  obtain ⟨x, y, z, p, q, r⟩ := a
  cases x <;> cases y <;> cases z <;> cases p <;> cases q <;> cases r <;>
    simp_all [pruefeBewilligung]

/-- Nicht-Leerheit: Alle drei Ausgänge werden erreicht (und der Satz gilt für einen echten Antrag). -/
example :
    pruefeBewilligung ⟨true, true, true, false, false, false⟩ = .erteilbar ∧
    pruefeBewilligung ⟨true, true, true, true, false, false⟩ = .ausgeschlossen ∧
    pruefeBewilligung ⟨true, false, true, false, false, false⟩ = .voraussetzungFehlt := by decide

end AustrianLawLean.AUeG.Grenzueberschreitend
