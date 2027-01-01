import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gebrauchsinformation (§§ 16, 16a, 16c AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 16 (`NOR40256865`), § 16a (`NOR40256807`), § 16c (`NOR40071227`).

* **Wann Pflicht:** „Arzneispezialitäten, die gemäß § 7 der Zulassung oder gemäß § 11a der Registrierung unterliegen, dürfen nur in Verkehr gebracht werden, wenn die Handelspackung eine in Übereinstimmung mit der Zusammenfassung der Produkteigenschaften erstellte Gebrauchsinformation in deutscher Sprache enthält.“ (§ 16 Abs 1).
* **Homöopathische:** „Arzneispezialitäten, die gemäß § 11 registriert werden, dürfen nur in Verkehr gebracht werden, wenn die Handelspackung eine Gebrauchsinformation in deutscher Sprache enthält.“ (§ 16a Abs 1).
* **Sehbehinderte:** Der Inhaber „muss dafür sorgen, dass die Gebrauchsinformation auf Ersuchen von Patientenorganisationen in Formaten verfügbar ist, die für blinde und sehbehinderte Personen geeignet sind“ (§ 16c Abs 1).
* **Seit wann:** § 16 und § 16a in der Fassung seit 1. Jänner 2024 (§ 95 Abs 22). § 16c gilt für ältere Zulassungen und Registrierungen nur eingeschränkt (§ 94c Abs 4): Formate spätestens ab 1. Jänner 2011, Abs 2 gar nicht.

## Rechtsprechung

Nur die Rechtssätze gelesen (RIS, 1. Jänner 2027, Justiz und VwGH, `AMG §N` und `AMG 1983 §N`).

* **OGH 4 Ob 19/24h, 22. 10. 2024** (RS0135247, zu §§ 9, 16, 19, 24): »Die arzneimittelrechtliche Zulassung einer Humanarzneispezialität und ihrer Gebrauchsinformation stehen einer Haftung nach dem PHG nicht entgegen.« Die Haftung rechnet das Modul nicht; die Erfüllung des § 16 sagt nichts über sie.
* **VwGH 2002/10/0096, 21. 11. 2005** (zu §§ 15 bis 18 in der damaligen Fassung): unvollständige Unterlagen tragen für sich die Abweisung (siehe `AMG.Bescheid`).

## Spannungen

### Traditionelle pflanzliche Arzneispezialität in § 16 Abs 1

* **Art:** Wortlaut.
* **Wortlaut:** § 16 Abs 1 nennt nur die Zulassung nach § 7 und die Registrierung nach § 11a; § 16 Abs 3 verlangt aber zusätzliche Angaben „für traditionelle pflanzliche Arzneispezialitäten“, die nach § 12 registriert sind.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Die Pflicht nach § 16 Abs 1 ist für solche Arzneispezialitäten `offen`.

## Annahmen

* **Fristen:** Die 45 Tage des § 16 Abs 6 sind eine Frist der Behörde nach § 32 Abs 1 AVG; ein freies Ende wird nach § 33 Abs 2 AVG verschoben.
* **„zudem“ (§ 16 Abs 6 Satz 2):** Ob die Befreiung von der deutschen Sprache dieselben Voraussetzungen hat wie Satz 1, sagt der Text nicht.

## Nicht modelliert

* @nicht-modelliert p16/abs2/satz1: Aufzählung der Angaben im Beipackzettel in fester Reihenfolge; Inhalt einer Beilage, kein Rechtsergebnis je Punkt.
* @nicht-modelliert p16/abs2/z1-7: einzelne Angaben der Beilage.
* @nicht-modelliert p16/abs2/z8/satz1: Anweisungen zur Verwendung, Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z8/lita: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z8/litb: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z8/litc: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z8/litd: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z8/lite: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z8/litf: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z8/litg: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z8/lith: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z9: Beschreibung der Nebenwirkungen, Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z10/satz1: Verweis auf das Verfalldatum, Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z10/lita: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z10/litb: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z10/litc: Inhalt der Beilage.
* @nicht-modelliert p16/abs2/z11-20: weitere Angaben der Beilage (Zusammensetzung, Namen, Anschriften, Datum, Packungsgrößen, Nummer, zusätzliche Überwachung, Meldehinweis).
* @nicht-modelliert p16/abs2/s1: Erlaubt weitere Angaben, die der Fachinformation nicht widersprechen; Inhalt der Beilage.
* @nicht-modelliert p16/abs3: Zusätzlicher Hinweistext bei traditionellen pflanzlichen Arzneispezialitäten; Inhalt der Beilage.
* @nicht-modelliert p16/abs4/satz1: Einleitung der zusätzlichen Angaben.
* @nicht-modelliert p16/abs4/z1: Zusätzliche Angaben bei radioaktiven Arzneispezialitäten; Inhalt der Beilage.
* @nicht-modelliert p16/abs5: Verordnungsermächtigung.
* @nicht-modelliert p16/abs6/satz3: Beilagen zum Antrag.
* @nicht-modelliert p16a/abs2/satz1: Einleitung der Angaben.
* @nicht-modelliert p16a/abs2/z1-13: Angaben der Beilage registrierter homöopathischer Arzneispezialitäten; Inhalt der Beilage.
* @nicht-modelliert p16a/abs4: Verordnungsermächtigung.
* @nicht-modelliert p16c/abs2/satz2: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 16, 16a, 16c AMG: Pflicht zur Gebrauchsinformation, Befreiung, Dopinghinweis, barrierefreie Formate | `amg_ohne_beilage_nicht_verkehrsfaehig`, `amg_formate_auf_ersuchen`

namespace AustrianLawLean.AMG.Gebrauchsinformation

open AustrianLawLean.AVG.Fristen (Tag Kalender verschiebe maxVerschiebung tagNr kalender2026)
open AustrianLawLean.Grundlagen (Datum)
open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## Für welche Arzneispezialitäten -/

/-- Die Art der Arzneispezialität nach dem Weg auf den Markt. -/
inductive Art where
  /-- Zulassung nach § 7. -/
  | zugelassen
  /-- Registrierte apothekeneigene Arzneispezialität (§ 11a). -/
  | apothekeneigen
  /-- Registrierte homöopathische Arzneispezialität (§ 11). -/
  | homoeopathisch
  /-- Registrierte traditionelle pflanzliche Arzneispezialität (§ 12). -/
  | traditionellPflanzlich
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und § 16a Abs 1: Ist eine Gebrauchsinformation in deutscher Sprache in der Handelspackung Voraussetzung für das Inverkehrbringen? `traditionellPflanzlich` ist `offen` (Spannung im Kopf).
    * @key p16/abs1
    * @key p16a/abs1 -/
def beilagePflicht : Art → Wertung
  | .zugelassen => .ja
  | .apothekeneigen => .ja
  | .homoeopathisch => .ja
  | .traditionellPflanzlich => .offen

/-- Eine dem Inhaber erteilte Befreiung (Ermessen, das das Modell nicht prüft). -/
inductive Befreiung where
  | keine
  /-- § 16 Abs 6 Satz 2: Das Bundesamt hat von der deutschen Sprache abgesehen. -/
  | sprache16
  /-- § 16a Abs 3 oder Verordnung nach Abs 4: Ausnahme von der deutschen Sprache der Beilage einer homöopathischen Arzneispezialität. -/
  | sprache16a
  /-- § 16a Abs 3 oder Verordnung nach Abs 4: Ausnahme von der Beilage selbst (ein Erfordernis nach Abs 1). -/
  | beilage16a
  deriving DecidableEq, Repr

/-- Ist von der deutschen Sprache abgesehen? § 16 Abs 6 gilt für die Beilage nach § 16, § 16a Abs 3 und 4 für jene nach § 16a. -/
def spracheErlassen (art : Art) (b : Befreiung) : Bool := if art = .homoeopathisch then b = .sprache16a else b = .sprache16

/-- Ist die Beilage selbst erlassen? Nur bei homöopathischen: § 16a Abs 3 und 4 erfassen jedes Erfordernis nach Abs 1 und 2, § 16 Abs 6 nur bestimmte Angaben und die Sprache. -/
def beilageErlassen (art : Art) (b : Befreiung) : Bool := art = .homoeopathisch && b = .beilage16a

/-- Ob eine Handelspackung nach §§ 16, 16a in Verkehr gebracht werden darf: `nein` heißt, sie darf es wegen der Beilage nicht, `offen` heißt, die Beilage steht nicht entgegen oder die Lage ist nicht geregelt; andere Voraussetzungen prüft dieses Modul nicht.
    `beilage`: Es liegt eine Beilage nach dem Stand der Zusammenfassung der Produkteigenschaften bei; `deutsch`: sie ist deutsch; `b`: eine erteilte Befreiung.
    * @key p16/abs6/satz2 -/
def verkehrNachBeilage (art : Art) (beilage deutsch : Bool) (b : Befreiung) : Wertung :=
  if beilagePflicht art = .ja && !(beilage || beilageErlassen art b) then .nein
  else if beilagePflicht art = .ja && beilage && !(deutsch || spracheErlassen art b) then .nein
  else .offen

/-- § 16a Abs 3: Kann das Bundesamt auf Antrag eine Ausnahme von einem Erfordernis nach Abs 1 und 2 (Beilage, deutsche Sprache, einzelne Angaben) gewähren? ‚kann‘: höchstens `offen`.
    * @key p16a/abs3 -/
def ausnahmeHomoeopathisch (zweckmaessig vereinbar : Wertung) (antrag : Bool) : Wertung :=
  if antrag then (if und zweckmaessig vereinbar == .nein then .nein else .offen) else .nein

/-! ## § 16 Abs 6: Befreiung -/

/-- § 16 Abs 6 Satz 1: Kann das Bundesamt davon absehen, dass bestimmte Angaben enthalten sind? Auf Antrag des Inhabers, wenn das Arzneimittel nicht direkt an Patienten abgegeben wird oder gravierende Verfügbarkeitsprobleme bestehen. Das Ermessen bleibt `offen`. Gleichlautend § 17 Abs 10 Satz 1 für die Kennzeichnung.
    * @key p16/abs6/satz1 -/
def absehenMoeglich (antragInhaber : Bool) (nichtDirektAnPatienten verfuegbarkeitsprobleme : Wertung) : Wertung :=
  if !antragInhaber then .nein
  else if oder nichtDirektAnPatienten verfuegbarkeitsprobleme == .nein then .nein else .offen


/-- § 16 Abs 6 Satz 4: Letzter Tag der Entscheidung des Bundesamts: 45 Tage nach Einlangen des Antrags, bei freiem Ende der nächste Werktag (§§ 32, 33 AVG).
    * @key p16/abs6/satz4 -/
def absehenEntscheidungBis (k : Kalender) (einlangen : Datum) : Tag := verschiebe k maxVerschiebung (einlangen.toTag + 45)

/-! ## § 16 Abs 4 Z 2: Dopinghinweis -/

/-- § 16 Abs 4 Z 2 Satz 1 und 3: Muss die Beilage den Dopinghinweis tragen? Enthält die Arzneispezialität verbotene Wirkstoffe nach § 1 Abs 2 Anti-Doping-Bundesgesetz und ist sie keine nach § 9b?
    * @key p16/abs4/z2/satz1
    * @key p16/abs4/z2/satz3 -/
def dopingHinweis (verboteneWirkstoffe nachParagraph9b : Bool) : Wertung := ofBool (verboteneWirkstoffe && !nachParagraph9b)

/-- § 16 Abs 4 Z 2 Satz 2 und 3: Muss auch die Gefährdung durch Fehlgebrauch zu Dopingzwecken angegeben werden?
    * @key p16/abs4/z2/satz2 -/
def dopingGefaehrdung (verboteneWirkstoffe nachParagraph9b : Bool) (gefaehrdungMoeglich : Wertung) : Wertung :=
  und (dopingHinweis verboteneWirkstoffe nachParagraph9b) gefaehrdungMoeglich

/-! ## § 16c: Formate und Zielgruppen -/

/-- Wer um ein geeignetes Format ersucht. -/
inductive Ersuchender where
  | patientenorganisation
  | einzelperson
  deriving DecidableEq, Repr

/-- § 16c Abs 1 mit § 94c Abs 4: Muss der Zulassungs- oder Registrierungsinhaber die Beilage in Formaten für Blinde und Sehbehinderte verfügbar haben? Der Text knüpft an das Ersuchen einer Patientenorganisation; für eine Einzelperson sagt er nichts. Bei Zulassungen vor dem 2. Jänner 2006 erst ab 1. Jänner 2011, davor `offen`.
    * @key p16c/abs1 -/
def formatPflicht (wer : Ersuchender) (zugelassenAm heute : Datum) : Wertung :=
  if Datum.lt zugelassenAm ⟨2006, 1, 2⟩ && Datum.lt heute ⟨2011, 1, 1⟩ then .offen
  else match wer with
    | .patientenorganisation => .ja
    | .einzelperson => .offen

/-- § 16c Abs 2 Satz 1 mit § 94c Abs 4 Satz 2: Muss die Beilage die Ergebnisse der Zusammenarbeit mit Patienten-Zielgruppen widerspiegeln? Nicht für vor dem 2. Jänner 2006 Zugelassenes oder Registriertes.
    * @key p16c/abs2/satz1 -/
def zielgruppenPflicht (zugelassenAm : Datum) : Wertung := if Datum.lt zugelassenAm ⟨2006, 1, 2⟩ then .nein else .ja

/-! ## Sätze -/

/-- **Ohne Beilage nicht in Verkehr:** Zugelassene, apothekeneigene und homöopathische Arzneispezialitäten dürfen ohne deutsche Beilage nicht in Verkehr gebracht werden; für traditionelle pflanzliche ist es offen. -/
theorem amg_ohne_beilage_nicht_verkehrsfaehig :
    verkehrNachBeilage .zugelassen false false .keine = .nein ∧ verkehrNachBeilage .apothekeneigen true false .keine = .nein ∧
    verkehrNachBeilage .homoeopathisch true false .keine = .nein ∧ verkehrNachBeilage .zugelassen true false .sprache16 = .offen ∧
    verkehrNachBeilage .apothekeneigen true true .keine = .offen ∧ verkehrNachBeilage .homoeopathisch true true .keine = .offen ∧
    verkehrNachBeilage .traditionellPflanzlich false false .keine = .offen ∧ verkehrNachBeilage .traditionellPflanzlich true false .keine = .offen ∧
    verkehrNachBeilage .zugelassen false false .sprache16 = .nein ∧
    ausnahmeHomoeopathisch .ja .ja true = .offen ∧ ausnahmeHomoeopathisch .nein .ja true = .nein ∧ ausnahmeHomoeopathisch .ja .ja false = .nein ∧
    absehenMoeglich true .nein .nein = .nein ∧ absehenMoeglich true .ja .nein = .offen ∧ absehenMoeglich true .nein .ja = .offen ∧
    absehenMoeglich false .ja .ja = .nein := by
  decide

/-- **Homöopathische Arzneispezialitäten:** Das Bundesamt kann auch die Beilage selbst oder die deutsche Sprache erlassen (§ 16a Abs 3); die Befreiung des § 16 Abs 6 gilt dort nicht, und umgekehrt. -/
theorem amg_homoeopathisch_beilage_erlassbar :
    verkehrNachBeilage .homoeopathisch false false .beilage16a = .offen ∧ verkehrNachBeilage .homoeopathisch false false .keine = .nein ∧
    verkehrNachBeilage .homoeopathisch true false .sprache16a = .offen ∧ verkehrNachBeilage .homoeopathisch true false .sprache16 = .nein ∧
    verkehrNachBeilage .homoeopathisch false false .sprache16a = .nein ∧
    verkehrNachBeilage .zugelassen false false .beilage16a = .nein ∧ verkehrNachBeilage .zugelassen true false .sprache16a = .nein := by
  decide

/-- **Formate:** Auf Ersuchen einer Patientenorganisation muss die Beilage in geeigneten Formaten vorliegen; alte Zulassungen hatten dafür bis 1. Jänner 2011 Zeit. -/
theorem amg_formate_auf_ersuchen :
    formatPflicht .patientenorganisation ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧ formatPflicht .einzelperson ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = .offen ∧
    formatPflicht .patientenorganisation ⟨2006, 1, 1⟩ ⟨2010, 12, 31⟩ = .offen ∧ formatPflicht .patientenorganisation ⟨2006, 1, 1⟩ ⟨2011, 1, 1⟩ = .ja ∧
    formatPflicht .patientenorganisation ⟨2006, 1, 2⟩ ⟨2010, 12, 31⟩ = .ja ∧
    zielgruppenPflicht ⟨2006, 1, 1⟩ = .nein ∧ zielgruppenPflicht ⟨2006, 1, 2⟩ = .ja := by
  decide

/-- Dopinghinweis und Entscheidungsfrist: 45 Tage nach dem 2. Dezember 2026 ist Samstag, der 16. Jänner 2027, also Montag. -/
theorem amg_dopinghinweis_und_frist :
    dopingHinweis true false = .ja ∧ dopingHinweis true true = .nein ∧ dopingHinweis false false = .nein ∧
    dopingGefaehrdung true false .ja = .ja ∧ dopingGefaehrdung true false .nein = .nein ∧ dopingGefaehrdung true true .ja = .nein ∧
    absehenEntscheidungBis kalender2026 ⟨2026, 12, 2⟩ = tagNr 2027 1 18 ∧ absehenEntscheidungBis kalender2026 ⟨2026, 3, 2⟩ = tagNr 2026 4 16 := by
  decide

end AustrianLawLean.AMG.Gebrauchsinformation
