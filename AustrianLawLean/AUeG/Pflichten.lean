/-!
# Fürsorge, Arbeitnehmerschutz und Mitteilungspflichten (§§ 6, 12 AÜG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitskräfteüberlassungsgesetz (AÜG)
§ 6 (`NOR40029988`), § 12 (`NOR40142951`).

Zitate:
* **§ 6 Abs 1 AÜG:** „Für die Dauer der Beschäftigung im Betrieb des Beschäftigers gilt der
  Beschäftiger als Arbeitgeber im Sinne der Arbeitnehmerschutzvorschriften.“
* **§ 6 Abs 2 AÜG:** „Der Überlasser hat den Beschäftiger auf alle für die Einhaltung des
  persönlichen Arbeitsschutzes, insbesondere des Arbeitszeitschutzes und des besonderen
  Personenschutzes maßgeblichen Umstände hinzuweisen.“
* **§ 6 Abs 3 AÜG:** „Für die Dauer der Beschäftigung im Betrieb des Beschäftigers obliegen die
  Fürsorgepflichten des Arbeitgebers auch dem Beschäftiger.“
* **§ 6 Abs 4 AÜG:** „Der Überlasser ist verpflichtet, die Überlassung unverzüglich zu beenden, sobald
  er weiß oder wissen muß, daß der Beschäftiger trotz Aufforderung die Arbeitnehmerschutz- oder die
  Fürsorgepflichten nicht einhält.“
* **§ 12 Abs 1 Satz 1 AÜG:** „Der Überlasser ist verpflichtet, der Arbeitskraft vor jeder
  Beschäftigung in einem anderen Betrieb die für die Überlassung wesentlichen Umstände mitzuteilen
  und ehestmöglich schriftlich zu bestätigen, insbesondere 1. den Beschäftiger, 2. den für
  vergleichbare Arbeitnehmer für vergleichbare Tätigkeiten im Beschäftigerbetrieb anzuwendenden
  Kollektivvertrag und die Einstufung in denselben, 3. die Normalarbeitszeit und deren voraussichtliche
  Lage im Betrieb des Beschäftigers, 4. das für die Dauer der Überlassung gebührende Entgelt und
  Aufwandsentschädigungen, wobei Grundgehalt oder -lohn, Zulagen, Zuschläge und Sonderzahlungen
  jeweils getrennt auszuweisen sind, 5. die Art der zu verrichtenden Arbeit, 6. die voraussichtliche
  Dauer der Überlassung, 7. den genauen Zeitpunkt des Arbeitsantritts, 8. den genauen Ort der
  Arbeitsaufnahme, 9. gegebenenfalls die Tatsache, dass auch Arbeiten außerhalb der Betriebsstätte zu
  verrichten sind.“
* **§ 12 Abs 3 AÜG:** „Der Beschäftiger von grenzüberschreitend überlassenen Arbeitskräften ist
  verpflichtet, in Wahrnehmung der ihm obliegenden Fürsorgepflichten die überlassenen Arbeitskräfte
  jeweils über die maßgeblichen, insbesondere die im Abs. 1 Z 1 bis 9 angeführten, Umstände der
  Beschäftigung nachweislich zu informieren.“
* **§ 12 Abs 4 Satz 1 und 2 AÜG:** „Der Beschäftiger hat die überlassene Arbeitskraft über offene
  Stellen in seinem Betrieb, die besetzt werden sollen, zu informieren. Die Information hat durch
  allgemeine Bekanntgabe an geeigneter, der überlassenen Arbeitskraft zugänglicher, Stelle im
  Beschäftigerbetrieb zu erfolgen.“
* **§ 12 Abs 6 AÜG:** „Der Überlasser ist verpflichtet, der überlassenen Arbeitskraft das Ende der
  Überlassung an den Beschäftiger mindestens vierzehn Tage vor deren Ende mitzuteilen, wenn die
  Überlassung an den Beschäftiger zumindest drei Monate dauert und das Ende der Überlassung nicht auf
  objektiv unvorhersehbare Ereignisse zurückzuführen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "AÜG §12" --gericht Justiz` am 4. Dezember 2026 (3 Treffer).
* **RS0012675** (OGH, `ECLI:AT:OGH0002:2002:RS0012675`): Die Mitteilung nach § 12 Abs 1 stelle „für sich
  allein regelmäßig keine vertragliche Vereinbarung über die Lage der Arbeitszeit“ dar, sondern
  informiere den Arbeitnehmer „nur deklarativ darüber“. Das Modell macht keine Aussage über die
  Lage der Arbeitszeit.
Abfrage `ris.py judikatur "AÜG §6" --gericht Justiz` am 4. Dezember 2026 (6 Treffer).
* **RS0050631** (OGH, `ECLI:AT:OGH0002:1993:RS0050631`): „Unter den Arbeitnehmerschutzvorschriften ist der
  technische Arbeitsschutz (auch Gefahrenschutz und Betriebsschutz) zu verstehen.“ Das Modell wertet
  den Inhalt der Schutzvorschriften nicht aus.
* **RS0119354** (OGH, `ECLI:AT:OGH0002:2004:RS0119354`): Die Fürsorgepflicht erstrecke sich „zumindest in
  gewisser Weise auch auf den, in dessen Betrieb der Arbeitnehmer in abhängiger Weise eingegliedert
  ist“. Das deckt sich mit Abs 3 (Fürsorge obliegt „auch“ dem Beschäftiger, `arbeitgeberImSinneDes`).
* **RS0119676** (OGH, `ECLI:AT:OGH0002:2004:RS0119676`): Der Arbeitnehmer sei wegen eines vertrags- oder
  gesetzwidrigen Verhaltens des Beschäftigers nur dann zum Austritt berechtigt, wenn der Überlasser
  davon Kenntnis hat und trotz Aufforderung durch den Arbeitnehmer nicht für geeignete Abhilfe sorgt.
  Der Austritt ist nicht modelliert.

## Befunde

* **Wer ist „Arbeitgeber“ im Betrieb (`arbeitgeberImSinneDes`):** Für die Dauer des Einsatzes gilt der
  Beschäftiger für Arbeitnehmerschutz und Fürsorge als Arbeitgeber (Abs 1 und 3), der Überlasser
  bleibt Arbeitgeber im Übrigen (Entgelt, Kündigung).
* **Beendigungspflicht (`ueberlasser_beendet_nur_bei_wissen_und_aufforderung`):** Der Überlasser muss
  die Überlassung nur beenden, wenn er weiß oder wissen muss, dass der Beschäftiger trotz Aufforderung
  die Pflichten nicht einhält; ohne Aufforderung oder bei Einhaltung besteht diese Pflicht nicht.
* **14 Tage und drei Monate (`ende_mitteilung_nur_ab_drei_monaten`):** Die Mitteilung vom Ende der Überlassung
  ist bei Überlassungen unter drei Monaten und bei unvorhersehbarem Ende nie vorgeschrieben; sie ist
  rechtzeitig, wenn sie mindestens 14 Tage vor dem Ende erfolgt (`endeMitteilungRechtzeitig`). Modell:
  die Dauer in ganzen Monaten, die Frist in Tagen.
* **Neun Mitteilungen (`z9_nur_bei_auswaertsarbeit`):** Die Mitteilung nach Z 9 (Arbeiten außerhalb der
  Betriebsstätte) fehlt nie, wenn es keine solchen Arbeiten gibt; die übrigen acht sind immer
  mitzuteilen.

## Nicht modelliert

* Inhalt der Arbeitnehmerschutz- und Fürsorgepflichten, Übertragung auf den Überlasser (§ 6a),
  Absatz 2 (Hinweis auf Umstände) nur als Pflicht, Abs 1 Z 1 bis 9 nur als Zählung (keine
  Prüfung des Inhalts), Abs 2 und 5 (Gewerbeendigung, Förderung der Weiterbildung), das Verhältnis
  von § 12 zu § 11 (Dienstzettel).
* Verwaltungsstrafen bei Verletzung der Pflichten (§ 22 AÜG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AUeG.Pflichten

/-- Wer in welcher Rolle Arbeitgeber ist. -/
inductive Rolle where
  | ueberlasser
  | beschaeftiger
  deriving DecidableEq, Repr

/-- Gegenstände, bei denen sich die Frage stellt, wer „Arbeitgeber“ ist. -/
inductive Frage where
  /-- Arbeitnehmerschutzvorschriften (§ 6 Abs 1). -/
  | arbeitnehmerschutz
  /-- Fürsorgepflichten des Arbeitgebers (§ 6 Abs 3); sie obliegen auch dem Beschäftiger. -/
  | fuersorge
  /-- Entgelt und Beendigung des Vertrags (Vertragspartner ist der Überlasser). -/
  | entgeltUndKuendigung
  deriving DecidableEq, Repr

/-- Die Rollen, die für den Gegenstand während des Einsatzes im Betrieb des Beschäftigers als
    Arbeitgeber gelten (§ 6 Abs 1 und 3 AÜG). Die Fürsorge obliegt „auch“ dem Beschäftiger, also
    beiden. -/
def arbeitgeberImSinneDes : Frage → List Rolle
  | .arbeitnehmerschutz => [.beschaeftiger]
  | .fuersorge => [.ueberlasser, .beschaeftiger]
  | .entgeltUndKuendigung => [.ueberlasser]

/-- § 6 Abs 4 AÜG: Der Überlasser muss die Überlassung unverzüglich beenden, wenn er weiß oder wissen
    muss, dass der Beschäftiger trotz Aufforderung die Arbeitnehmerschutz- oder Fürsorgepflichten
    nicht einhält. -/
def ueberlassungZuBeenden (weissOderMussWissen aufgefordert beschaeftigerHaeltEin : Bool) : Bool :=
  weissOderMussWissen && aufgefordert && !beschaeftigerHaeltEin

/-- Satz zu § 6 Abs 4: Ohne Aufforderung, ohne Wissen(müssen) oder bei Einhaltung besteht die
    Beendigungspflicht nicht. -/
theorem ueberlasser_beendet_nur_bei_wissen_und_aufforderung (w a h : Bool)
    (hb : ueberlassungZuBeenden w a h = true) : w = true ∧ a = true ∧ h = false := by
  cases w <;> cases a <;> cases h <;> simp_all [ueberlassungZuBeenden]

/-- Nicht-Leerheit: Beide Ausgänge. -/
example :
    ueberlassungZuBeenden true true false = true ∧
    ueberlassungZuBeenden true false false = false ∧
    ueberlassungZuBeenden true true true = false := by decide

/-- § 12 Abs 1 AÜG: Wie viele der neun Mitteilungen (Ziffern 1 bis 9) vor dem Einsatz fehlen. Z 9
    (Arbeiten außerhalb der Betriebsstätte) ist nur „gegebenenfalls“ mitzuteilen
    (`auswaertsArbeit`). -/
def fehlendeMitteilungen (auswaertsArbeit : Bool) (mitgeteilt : Nat → Bool) : List Nat :=
  (List.range' 1 9).filter fun z => (z != 9 || auswaertsArbeit) && !mitgeteilt z

/-- Satz: Ohne Auswärtsarbeit fehlt Z 9 nie. -/
theorem z9_nur_bei_auswaertsarbeit (m : Nat → Bool) : 9 ∉ fehlendeMitteilungen false m := by
  simp [fehlendeMitteilungen, List.range']

/-- Nicht-Leerheit: Fehlt Z 4 (Entgelt), ist es gemeldet; ohne Auswärtsarbeit fehlt Z 9 nicht. -/
example :
    fehlendeMitteilungen false (fun z => z != 4) = [4] ∧
    fehlendeMitteilungen true (fun z => z != 9) = [9] ∧
    fehlendeMitteilungen false (fun _ => false) = [1, 2, 3, 4, 5, 6, 7, 8] ∧
    fehlendeMitteilungen false (fun _ => true) = [] := by decide

/-- § 12 Abs 6 AÜG: Das Ende der Überlassung ist mitteilungspflichtig, wenn die Überlassung zumindest
    drei Monate dauert und das Ende nicht auf objektiv unvorhersehbare Ereignisse zurückgeht. -/
def endeMitteilungspflichtig (dauerMonate : Nat) (unvorhersehbar : Bool) : Bool :=
  decide (3 ≤ dauerMonate) && !unvorhersehbar

/-- § 12 Abs 6 AÜG: Die Mitteilung kam mindestens vierzehn Tage vor dem Ende der Überlassung. -/
def endeMitteilungRechtzeitig (tageVorEnde : Nat) : Bool := decide (14 ≤ tageVorEnde)

/-- Satz: Unter drei Monaten oder bei unvorhersehbarem Ereignis keine Mitteilungspflicht. -/
theorem ende_mitteilung_nur_ab_drei_monaten (m : Nat) (u : Bool) :
    (m < 3 → endeMitteilungspflichtig m u = false) ∧
    endeMitteilungspflichtig m true = false := by
  refine ⟨fun h => ?_, by simp [endeMitteilungspflichtig]⟩
  have : ¬ (3 ≤ m) := by omega
  simp [endeMitteilungspflichtig, this]

/-- Nicht-Leerheit: Vier Monate Überlassung, vorhersehbares Ende: mitteilungspflichtig; 10 Tage vorher
    ist zu spät, 14 Tage genügen; zwei Monate nicht. -/
example :
    endeMitteilungspflichtig 4 false = true ∧ endeMitteilungspflichtig 2 false = false ∧
    endeMitteilungRechtzeitig 10 = false ∧ endeMitteilungRechtzeitig 14 = true := by decide

end AustrianLawLean.AUeG.Pflichten
