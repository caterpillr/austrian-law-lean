/-!
# Haftung des Beschäftigers als Bürge (§ 14 AÜG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Arbeitskräfteüberlassungsgesetz (AÜG)
§ 14 (`NOR40142954`).

Zitate:
* **§ 14 Abs 1 AÜG:** „Der Beschäftiger haftet für die gesamten der überlassenen Arbeitskraft für die
  Beschäftigung in seinem Betrieb zustehenden Entgeltansprüche und die entsprechenden Dienstgeber-
  und Dienstnehmerbeiträge zur Sozialversicherung sowie für die Lohnzuschläge nach dem BUAG als Bürge
  (§ 1355 des ABGB). Die Haftung reduziert sich anteilig um Dienstgeber- und Dienstnehmerbeiträge zur
  Sozialversicherung, die der Beschäftiger bereits gemäß § 67a Abs. 3 Z 2 ASVG an das
  Dienstleistungszentrum überwiesen hat, insoweit der Beschäftiger die Tätigkeit der überlassenen
  Arbeitskraft im Rahmen des jeweiligen Auftrages sowie die Höhe der auf die überlassene Arbeitskraft
  während dieser Tätigkeit entfallenden Beitragsleistung nachweist.“
* **§ 14 Abs 2 AÜG:** „Hat der Beschäftiger seine Verpflichtungen aus der Überlassung bereits dem
  Überlasser nachweislich erfüllt, haftet er nur als Ausfallsbürge (§ 1356 des ABGB).“
* **§ 14 Abs 3 AÜG:** „Bei Insolvenz des Überlassers entfällt die Haftung des Beschäftigers als
  Bürge, wenn die überlassene Arbeitskraft Anspruch auf Insolvenz-Entgelt nach dem
  Insolvenz-Entgeltsicherungsgesetz, BGBl. Nr. 324/1977, hat, soweit dadurch die Befriedigung der in
  Abs. 1 erwähnten Ansprüche tatsächlich gewährleistet ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "AÜG §14" --gericht Justiz` am 4. Dezember 2026 (7 Treffer).
* **RS0120833** (OGH, `ECLI:AT:OGH0002:2006:RS0120833`): § 14 normiere „die Haftung des Beschäftigers
  für die gesamten der überlassenen Arbeitskraft für die Beschäftigung in seinem Betrieb zustehenden
  Entgeltansprüche und die entsprechenden Dienstgeber- und Dienstnehmerbeiträge zur Sozialversicherung
  als Bürge. Zweck dieser Regelung ist einmal die Sicherung der finanziellen Ansprüche der überlassenen
  Arbeitskräfte. Darüber hinaus soll sie auch den Beschäftiger zu einer sorgfältigen Auswahl des
  Überlassers anregen.“
* **RS0051731** (OGH, `ECLI:AT:OGH0002:1991:RS0051731`): Die Bestimmung gebe dem Beschäftiger „kein Recht,
  die Erfüllung seiner vertraglichen Verpflichtungen gegenüber dem Überlasser vom Nachweis der
  Bezahlung des Entgeltes an die überlassenen Arbeitskräfte oder der Sozialversicherungsbeiträge für
  diese abhängig zu machen.“ Das Modell enthält kein solches Zurückbehaltungsrecht.

## Befunde

* **Haftung höchstens in Höhe der Hauptschuld (`haftung_hoechstens_hauptschuld`):** Der Betrag, für den
  der Beschäftiger einzustehen hat, übersteigt nie Entgelt plus Sozialversicherungsbeiträge für die
  Beschäftigung in seinem Betrieb.
* **Bürge oder Ausfallsbürge (`artDerHaftung`):** Hat der Beschäftiger dem Überlasser nachweislich
  bezahlt, haftet er nur als Ausfallsbürge (zahlt erst, wenn beim Überlasser nichts zu holen ist); bei
  Insolvenz des Überlassers entfällt die Haftung, soweit das Insolvenz-Entgelt die Ansprüche tatsächlich
  deckt (`haftung_entfaellt_bei_voller_iesg_deckung`).
* **Nachweis ist Bedingung (`ohne_nachweis_keine_kuerzung`):** Die Kürzung um Beiträge, die nach § 67a
  Abs 3 Z 2 ASVG an das Dienstleistungszentrum überwiesen wurden, gibt es nur mit Nachweis.

**Annahmen:** Beträge in Cent; die „anteilige“ Reduktion wird als Abzug der nachweislich überwiesenen
Beiträge von den Sozialversicherungsbeiträgen gerechnet (höchstens bis null); das Insolvenz-Entgelt
(`iesgGedeckt`) wird als Betrag angesetzt, um den die Ansprüche tatsächlich befriedigt sind.

## Nicht modelliert

* Lohnzuschläge nach dem BUAG, die Rückgriffsansprüche des Bürgen (§ 1358 ABGB), die Einrede der
  Vorausklage im Einzelnen (§ 1355 und § 1356 ABGB), Subüberlassung (RS0123951), Verjährung und
  Verfall der Ansprüche, die Höhe des Insolvenz-Entgelts selbst (IESG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AUeG.Haftung

/-- Die Beträge (in Cent), um die es geht. -/
structure Forderungen where
  /-- Entgeltansprüche für die Beschäftigung im Betrieb des Beschäftigers. -/
  entgelt : Nat
  /-- Entsprechende Dienstgeber- und Dienstnehmerbeiträge zur Sozialversicherung. -/
  sozialversicherung : Nat
  deriving DecidableEq, Repr

/-- § 14 Abs 1 AÜG: Die Hauptschuld, für die der Beschäftiger bürgt: Entgelt plus Beiträge. -/
def hauptschuld (f : Forderungen) : Nat := f.entgelt + f.sozialversicherung

/-- § 14 Abs 1 Satz 2 AÜG: Die Beiträge, für die der Beschäftiger noch haftet. Bereits nach § 67a
    Abs 3 Z 2 ASVG an das Dienstleistungszentrum überwiesene Beiträge (`ueberwiesen`) mindern die
    Haftung, aber nur, wenn der Beschäftiger Tätigkeit und Beitragshöhe nachweist. -/
def beitraegeNachKuerzung (f : Forderungen) (ueberwiesen : Nat) (nachgewiesen : Bool) : Nat :=
  if nachgewiesen then f.sozialversicherung - ueberwiesen else f.sozialversicherung

/-- Art der Haftung des Beschäftigers. -/
inductive Art where
  /-- Bürge (§ 14 Abs 1 AÜG, § 1355 ABGB). -/
  | buerge
  /-- Nur Ausfallsbürge, weil er den Überlasser nachweislich bezahlt hat (Abs 2, § 1356 ABGB). -/
  | ausfallsbuerge
  deriving DecidableEq, Repr

/-- § 14 Abs 1 und 2 AÜG: Bürge, es sei denn, der Beschäftiger hat seine Verpflichtungen aus der
    Überlassung dem Überlasser nachweislich bereits erfüllt. -/
def artDerHaftung (nachweislichBezahlt : Bool) : Art :=
  if nachweislichBezahlt then .ausfallsbuerge else .buerge

/-- § 14 Abs 1 bis 3 AÜG: Der Betrag, für den der Beschäftiger haftet. Entgelt und Beiträge nach der
    Kürzung (Abs 1), abzüglich dessen, was das Insolvenz-Entgelt bei Insolvenz des Überlassers
    tatsächlich deckt (Abs 3); `iesgGedeckt` ist 0, wenn der Überlasser nicht insolvent ist oder kein
    Anspruch auf Insolvenz-Entgelt besteht. -/
def haftungsbetrag (f : Forderungen) (ueberwiesen : Nat) (nachgewiesen : Bool) (iesgGedeckt : Nat) : Nat :=
  (f.entgelt + beitraegeNachKuerzung f ueberwiesen nachgewiesen) - iesgGedeckt

/-- Satz: Die Haftung übersteigt nie die Hauptschuld. -/
theorem haftung_hoechstens_hauptschuld (f : Forderungen) (u : Nat) (n : Bool) (i : Nat) :
    haftungsbetrag f u n i ≤ hauptschuld f := by
  unfold haftungsbetrag beitraegeNachKuerzung hauptschuld
  split <;> omega

/-- Satz zu Abs 1 Satz 2: Ohne Nachweis gibt es keine Kürzung um die überwiesenen Beiträge. -/
theorem ohne_nachweis_keine_kuerzung (f : Forderungen) (u : Nat) :
    beitraegeNachKuerzung f u false = f.sozialversicherung := rfl

/-- Satz zu Abs 3: Deckt das Insolvenz-Entgelt alle Ansprüche, entfällt die Haftung. -/
theorem haftung_entfaellt_bei_voller_iesg_deckung (f : Forderungen) (u : Nat) (n : Bool) (i : Nat)
    (h : hauptschuld f ≤ i) : haftungsbetrag f u n i = 0 := by
  unfold haftungsbetrag beitraegeNachKuerzung
  unfold hauptschuld at h
  split <;> omega

/-- Eine höhere Deckung durch Insolvenz-Entgelt macht die Haftung nie größer. -/
theorem haftung_sinkt_mit_iesg (f : Forderungen) (u : Nat) (n : Bool) (i i' : Nat) (h : i ≤ i') :
    haftungsbetrag f u n i' ≤ haftungsbetrag f u n i := by
  unfold haftungsbetrag; omega

/-- Nicht-Leerheit: Entgelt 2000 Euro und Beiträge 800 Euro (zusammen 2800 Euro). Ohne Kürzung haftet
    der Beschäftiger für 2800; hat er 300 Euro Beiträge überwiesen und nachgewiesen, für 2500; ohne
    Nachweis weiter für 2800; deckt das Insolvenz-Entgelt 2800 Euro, für 0. Ist er nachweislich
    bezahlt, bleibt er Ausfallsbürge, sonst Bürge. -/
example :
    haftungsbetrag ⟨200000, 80000⟩ 0 false 0 = 280000 ∧
    haftungsbetrag ⟨200000, 80000⟩ 30000 true 0 = 250000 ∧
    haftungsbetrag ⟨200000, 80000⟩ 30000 false 0 = 280000 ∧
    haftungsbetrag ⟨200000, 80000⟩ 0 false 280000 = 0 ∧
    artDerHaftung true = .ausfallsbuerge ∧ artDerHaftung false = .buerge := by decide

end AustrianLawLean.AUeG.Haftung
