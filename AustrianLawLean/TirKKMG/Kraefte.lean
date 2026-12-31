import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Krisen- und Katastrophenmanagementgesetz 2025: Lawinenkommission, Mitglieder, Hilfeleistung und allgemeine Pflichten (§§ 4 bis 6, 15, 17, 19 und 24)

Fassung: RIS, Tiroler Landesrecht, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 20001011), alle genannten Bestimmungen in der
Fassung seit 1. Mai 2025 (§ 4 `LTI40052117`, § 5 `LTI40052118`, § 6 `LTI40052119`, § 15 `LTI40052128`, § 17 `LTI40052130`,
§ 19 `LTI40052132`, § 24 `LTI40052137`). Dokumentnummern in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 4 Abs 4** (`LTI40052117`): „Angehörige der Bundespolizei oder Personen, die bereits einer behördlichen Einsatzleitung angehören,
  dürfen nicht zu Mitgliedern einer weiteren behördlichen Einsatzleitung bestellt werden.“
* **§ 5 Abs 1** (`LTI40052118`): „Besteht im Gebiet der Gemeinde die Gefahr von Lawinenkatastrophen, so hat der Bürgermeister, sofern kein
  Vertrag nach Abs. 9 vorliegt, eine Lawinenkommission einzurichten, deren Zuständigkeit sich auf das gesamte Gemeindegebiet erstreckt.“
* **§ 5 Abs 4 und 6** (`LTI40052118`): „Die Lawinenkommission hat jedenfalls aus dem Vorsitzenden, einem Stellvertreter und mindestens
  einem weiteren Mitglied zu bestehen.“ „Angehörige der Bundespolizei dürfen nur mit Zustimmung ihrer Dienstbehörde zu Mitgliedern der
  Lawinenkommission bestellt werden.“
* **§ 5 Abs 9** (`LTI40052118`, gekürzt): „Durch schriftlichen Vertrag zwischen Gemeinden können die Aufgaben der Lawinenkommission nach
  Abs. 2 lit. b und Abs. 3 zur Gänze oder in bestimmt zu bezeichnenden Bereichen der Lawinenkommission einer anderen Gemeinde übertragen
  werden. Ein solcher Vertrag bedarf zu seiner Wirksamkeit der Genehmigung der Landesregierung.“
* **§ 6 Abs 2 und 3** (`LTI40052119`, gekürzt): „Sie bleiben auch nach dem Ablauf der Funktionsdauer bis zur Neubestellung der Mitglieder
  im Amt.“ „Die Bestellung zum Mitglied einer Einsatzleitung oder einer Lawinenkommission ist zu widerrufen, wenn eine ihrer
  Voraussetzungen nachträglich weggefallen ist.“
* **§ 17 Abs 3** (`LTI40052130`, gekürzt): „Soweit der Einsatz der Feuerwehren, der Organisationen nach Abs. 1 lit. b und der
  freiwilligen Helfer (Spontanhelfer) zur Vorbereitung und zur Durchführung der Abwehr und der Bekämpfung von Katastrophen nicht
  ausreicht, ist die Behörde […] berechtigt, mit Bescheid oder bei Gefahr im Verzug durch Ausübung unmittelbarer Befehlsgewalt
  entsprechend geeignete Personen, die sich im Einsatzgebiet aufhalten, mit Ausnahme von Angehörigen der Bundespolizei, im notwendigen
  Umfang und für die notwendige Dauer zur unentgeltlichen Hilfeleistung zu verpflichten.“
* **§ 19 Abs 4** (`LTI40052132`): „Die Befugnis zur Beschlagnahme erstreckt sich nicht auf Gegenstände, die der Bund der Erfüllung von
  Hoheitsaufgaben des Bundes gewidmet hat, wie insbesondere Gegenstände der Bundespolizei und des Bundesheeres, sowie auf Gegenstände des
  den Universaldienst besorgenden Post- oder Telekommunikationsunternehmens und der Österreichischen Bundesbahnen.“
* **§ 24 Abs 2** (`LTI40052137`): „Eigentümer oder Verfügungsberechtigte von Nachrichtenübermittlungsanlagen sind zur Weiterleitung von
  Katastrophenmeldungen verpflichtet. Dies gilt nicht für Nachrichtenübermittlungsanlagen, die zur Erfüllung militärischer Aufgaben
  dienen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche am 30. 12. 2026 in den Rechtssätzen des RIS (VwGH, VfGH, Justiz, Landesverwaltungsgerichte) nach den Worten ‚Krisen- und
Katastrophenmanagementgesetz‘ und ‚Tiroler Katastrophenmanagementgesetz‘ (Vorgängergesetz): Treffer nur bei Entscheidungstexten des LVwG
Tirol, deren angeführte Normen andere Gesetze sind; eine (LVwG-2024/35/1422-6) nennt daneben ‚TKKMG §2 Abs2‘ aus der Zeit vor diesem Gesetz
(Entscheidungstext nicht gelesen). Entscheidungstexte des VwGH nicht durchsucht. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Ein Vertrag nimmt nicht alle Aufgaben (`kommission_einrichten`, Lesart)**: § 5 Abs 1 entfällt, ‚sofern kein Vertrag nach Abs. 9
  vorliegt‘; Abs 9 lässt aber nur die Aufgaben nach Abs 2 lit b und Abs 3 übertragen, nicht die Beratung der Gemeinde-Einsatzleitung
  (Abs 2 lit a). Das Modell entfällt die Pflicht nur bei Übertragung zur Gänze mit Genehmigung und lässt Teilübertragung offen.
* **Haushalte haben Vorräte zu halten, aber es folgt keine Strafe (`haushalt_vorrat_ohne_strafe`, siehe `TirKKMG.Strafen`)**.

* **§ 4 Abs 4 hat zwei Lesarten** (`polizei_einsatzleitung_nie_sicher`): Das Verbot gilt Angehörigen der Bundespolizei „oder“ Personen
  mit einer Einsatzleitung und spricht von einer „weiteren“ Einsatzleitung. Ob es die erste Bestellung von Polizistinnen und Polizisten
  erfasst, bleibt offen.

## Geltungsbeginn

Alle Bestimmungen gelten seit 1. Mai 2025 (§ 33 Abs 1). Bestellungen aus der Zeit davor (§ 30 Abs 1: Mitglieder der Lawinenkommissionen
bleiben bis zum Ablauf ihrer Funktionsdauer im Amt) beurteilt das Modell nicht.

## Nicht modelliert

* § 4 Abs 1, 2, 3, 5 bis 7 (Einrichtung, Zusammensetzung, Geschäftsordnung, Kennzeichnung), § 5 Abs 2 und 3 (Aufgabenkatalog, angemessenes
  Entgelt), Abs 7 (Teilkommissionen) und Abs 8, § 6 Abs 1 (Form: schriftlicher Bescheid).
* § 15 (Schulungsangebot, Teilnahmepflicht, Übungen), § 17 Abs 1, 2, 4 und 5, § 19 Abs 1 bis 3 (Zutritt, Verhältnismäßigkeit).
* § 24 Abs 1 Kreis der Meldestellen (Katalog), Abs 3 (Auskunftspflicht), Abs 4 und 5 (nur ihre Strafbarkeit steht in `TirKKMG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 4 bis 6, 17, 19 und 24 Tiroler Krisen- und Katastrophenmanagementgesetz 2025 | `kommission_einrichten`, `polizei_einsatzleitung_nie_sicher`

namespace AustrianLawLean.TirKKMG.Kraefte

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 5: Lawinenkommission -/

/-- Wie weit ein Vertrag nach § 5 Abs 9 die übertragbaren Aufgaben erfasst. -/
inductive Uebertragung where
  | keine
  /-- Nur in bestimmt bezeichneten Bereichen. -/
  | teilweise
  /-- Zur Gänze (Abs 2 lit b und Abs 3). -/
  | gaenzlich
  deriving DecidableEq, Repr

/-- Der Vertrag zwischen Gemeinden. -/
structure Vertrag where
  umfang : Uebertragung
  schriftlich : Bool
  /-- Genehmigung der Landesregierung; ohne sie ist der Vertrag nicht wirksam. -/
  genehmigt : Bool

def Vertrag.wirksam (v : Vertrag) : Bool := v.schriftlich && v.genehmigt

/-- § 5 Abs 1 und 9: Muss der Bürgermeister eine Lawinenkommission einrichten? `gefahr` ist die Gefahr von Lawinenkatastrophen. -/
def kommissionPflicht (gefahr : Wertung) (v : Vertrag) : Wertung :=
  if !v.wirksam then gefahr
  else match v.umfang with
    | .keine => gefahr
    | .teilweise => match gefahr with | .nein => .nein | _ => .offen
    | .gaenzlich => .nein

/-- § 5 Abs 1 und 9: Ohne wirksamen Vertrag (nicht schriftlich oder nicht genehmigt) zählt nur die Gefahr; eine genehmigte Übertragung zur
    Gänze entfällt die Pflicht, eine teilweise lässt sie offen. -/
theorem kommission_einrichten :
    kommissionPflicht .ja ⟨.keine, true, true⟩ = .ja ∧ kommissionPflicht .nein ⟨.keine, true, true⟩ = .nein ∧
    kommissionPflicht .ja ⟨.gaenzlich, true, true⟩ = .nein ∧ kommissionPflicht .ja ⟨.gaenzlich, false, true⟩ = .ja ∧
    kommissionPflicht .ja ⟨.gaenzlich, true, false⟩ = .ja ∧ kommissionPflicht .ja ⟨.teilweise, true, true⟩ = .offen ∧
    kommissionPflicht .nein ⟨.teilweise, true, true⟩ = .nein := by decide

/-- Die Besetzung einer Lawinenkommission. -/
structure Besetzung where
  vorsitzender : Bool
  stellvertreter : Bool
  weitere : Nat

/-- § 5 Abs 4: Vorsitzender, Stellvertreter und mindestens ein weiteres Mitglied. -/
def Besetzung.genuegt (b : Besetzung) : Bool := b.vorsitzender && b.stellvertreter && decide (1 ≤ b.weitere)

/-- § 5 Abs 4: Zwei Personen reichen nicht, drei schon. -/
example : (Besetzung.mk true true 0).genuegt = false ∧ (Besetzung.mk true true 1).genuegt = true ∧ (Besetzung.mk true false 5).genuegt = false := by
  decide

/-! ## §§ 4 bis 6: Mitgliedschaft -/

/-- Wozu bestellt wird. -/
inductive Gremium where
  | einsatzleitung
  | lawinenkommission
  deriving DecidableEq, Repr

structure Person where
  /-- Besondere Eignung (§ 4 Abs 3 lit a, § 5 Abs 5 lit a). -/
  geeignet : Wertung
  /-- Aufgaben nach den persönlichen Verhältnissen möglich und zumutbar (§ 4 Abs 3 lit b, § 5 Abs 5 lit b). -/
  zumutbar : Wertung
  bundespolizei : Bool
  /-- Zustimmung der Dienstbehörde (nur für die Lawinenkommission erheblich). -/
  zustimmungDienstbehoerde : Bool
  /-- Gehört bereits einer anderen behördlichen Einsatzleitung an (§ 4 Abs 4: keine Bestellung zu einer weiteren). -/
  andereEinsatzleitung : Bool

/-- §§ 4 Abs 3 und 4, 5 Abs 5 und 6: Darf die Person bestellt werden? Die Ausschlüsse der Tatsachen gehen den Wertungen vor. § 4 Abs 4
    lässt zwei Lesarten zu: Das Verbot der Bestellung „zu Mitgliedern einer weiteren behördlichen Einsatzleitung“ kann für die
    Bundespolizei schon die erste Bestellung erfassen oder, wie für die anderen Genannten, erst eine weitere. Deshalb ist die erste
    Bestellung einer Person der Bundespolizei `offen` (außer es fehlt ohnehin eine Voraussetzung); wer schon einer anderen
    Einsatzleitung angehört, ist ausgeschlossen. -/
def bestellbar (g : Gremium) (p : Person) : Wertung :=
  match g with
  | .einsatzleitung =>
    if p.andereEinsatzleitung then .nein
    else if p.bundespolizei then (p.geeignet.und p.zumutbar).und .offen
    else p.geeignet.und p.zumutbar
  | .lawinenkommission =>
    if p.bundespolizei && !p.zustimmungDienstbehoerde then .nein else p.geeignet.und p.zumutbar

/-- § 4 Abs 4: Wer der Bundespolizei angehört, ist nach dem Wortlaut nie sicher in eine Einsatzleitung bestellbar; die Zustimmung der
    Dienstbehörde ändert daran nichts. -/
theorem polizei_einsatzleitung_nie_sicher (e z : Wertung) (d s : Bool) :
    bestellbar .einsatzleitung ⟨e, z, true, d, s⟩ ≠ .ja := by
  cases e <;> cases z <;> cases d <;> cases s <;> decide

/-- § 4 Abs 4 und § 5 Abs 6: Die Dienstbehörde kann die Lawinenkommission öffnen; bei der ersten Bestellung in eine Einsatzleitung
    bleibt es offen, eine weitere ist ausgeschlossen. -/
example : bestellbar .lawinenkommission ⟨.ja, .ja, true, true, false⟩ = .ja ∧ bestellbar .lawinenkommission ⟨.ja, .ja, true, false, false⟩ = .nein ∧
    bestellbar .einsatzleitung ⟨.ja, .ja, true, true, false⟩ = .offen ∧ bestellbar .einsatzleitung ⟨.nein, .ja, true, true, false⟩ = .nein ∧
    bestellbar .einsatzleitung ⟨.ja, .nein, true, true, false⟩ = .nein ∧ bestellbar .einsatzleitung ⟨.ja, .ja, true, true, true⟩ = .nein ∧
    bestellbar .einsatzleitung ⟨.ja, .ja, false, false, false⟩ = .ja ∧ bestellbar .einsatzleitung ⟨.ja, .ja, false, false, true⟩ = .nein := by decide

/-- § 6 Abs 2: Ein Mitglied ist im Amt, solange nicht neu bestellt wurde, auch nach Ablauf der Funktionsdauer. -/
def imAmt (neubestellt : Bool) (widerrufen : Bool) : Bool := !neubestellt && !widerrufen

/-- § 6 Abs 2: Ohne Neubestellung und Widerruf bleibt das Mitglied im Amt. -/
example : imAmt false false = true ∧ imAmt true false = false ∧ imAmt false true = false := by decide

/-- § 6 Abs 3: Die Bestellung ist zu widerrufen, wenn eine Voraussetzung nachträglich weggefallen ist. Gehört ein Mitglied der
    Einsatzleitung auch einer anderen an, sagt der Text nicht, welche Bestellung zu widerrufen ist (§ 4 Abs 4 verbietet nur die
    weitere); tritt ein Mitglied in die Bundespolizei ein, ist wegen der zwei Lesarten des § 4 Abs 4 offen, ob eine Voraussetzung
    weggefallen ist: in beiden Fällen `offen`, außer eine andere Voraussetzung fehlt. -/
def widerrufPflicht (g : Gremium) (p : Person) : Wertung :=
  match g with
  | .einsatzleitung =>
    if p.bundespolizei || p.andereEinsatzleitung then (p.geeignet.und p.zumutbar).nicht.oder .offen
    else (p.geeignet.und p.zumutbar).nicht
  | .lawinenkommission => (bestellbar g p).nicht

/-- § 6 Abs 3 und § 4 Abs 4: Bei zwei Einsatzleitungen bleibt offen, welche Bestellung fällt. -/
example : widerrufPflicht .einsatzleitung ⟨.ja, .ja, false, false, true⟩ = .offen ∧
    widerrufPflicht .einsatzleitung ⟨.nein, .ja, false, false, true⟩ = .ja := by decide

/-- § 6 Abs 3: Tritt ein Mitglied in die Bundespolizei ein, bleibt der Widerruf bei der Einsatzleitung offen; ohne diesen Eintritt ist
    nichts zu widerrufen, und bei fehlender Eignung jedenfalls. -/
example : widerrufPflicht .einsatzleitung ⟨.ja, .ja, true, false, false⟩ = .offen ∧
    widerrufPflicht .einsatzleitung ⟨.nein, .ja, true, false, false⟩ = .ja ∧
    widerrufPflicht .einsatzleitung ⟨.ja, .ja, false, false, false⟩ = .nein := by
  decide

/-- § 4 Abs 3 und § 5 Abs 5: Eignung und Zumutbarkeit müssen beide vorliegen; fehlt eine nachträglich, ist zu widerrufen. -/
example : bestellbar .einsatzleitung ⟨.ja, .nein, false, false, false⟩ = .nein ∧ bestellbar .einsatzleitung ⟨.nein, .ja, false, false, false⟩ = .nein ∧
    bestellbar .lawinenkommission ⟨.ja, .nein, false, false, false⟩ = .nein ∧ bestellbar .lawinenkommission ⟨.nein, .ja, false, false, false⟩ = .nein ∧
    widerrufPflicht .einsatzleitung ⟨.ja, .nein, false, false, false⟩ = .ja := by decide

/-! ## § 17 Abs 3: Verpflichtung zur unentgeltlichen Hilfeleistung -/

structure Heranziehung where
  /-- Feuerwehren, Organisationen und Spontanhelfer reichen nicht aus. -/
  kraefteReichenNicht : Wertung
  geeignet : Wertung
  imEinsatzgebiet : Bool
  bundespolizei : Bool
  /-- Bescheid erlassen. -/
  bescheid : Bool
  /-- Gefahr im Verzug. -/
  gefahrImVerzug : Wertung
  /-- Ausübung unmittelbarer Befehlsgewalt. -/
  befehlsgewalt : Bool

/-- § 17 Abs 3: Darf die Behörde die Person auf diesem Weg verpflichten? Notwendiger Umfang und Dauer sind weitere Grenzen, die hier nicht
    geprüft werden: `ja` heißt, dass die Voraussetzungen des Satzes vorliegen. -/
def Heranziehung.zulaessig (h : Heranziehung) : Wertung :=
  if !h.imEinsatzgebiet || h.bundespolizei then .nein
  else (h.kraefteReichenNicht.und h.geeignet).und ((Wertung.ofBool h.bescheid).oder (h.gefahrImVerzug.und (Wertung.ofBool h.befehlsgewalt)))

/-- § 17 Abs 3: Ohne Bescheid nur bei Gefahr im Verzug mit unmittelbarer Befehlsgewalt; wer nicht im Einsatzgebiet ist, nie. -/
example : (Heranziehung.mk .ja .ja true false true .nein false).zulaessig = .ja ∧
    (Heranziehung.mk .ja .ja true false false .ja true).zulaessig = .ja ∧
    (Heranziehung.mk .ja .ja true false false .nein true).zulaessig = .nein ∧
    (Heranziehung.mk .ja .ja false false true .ja true).zulaessig = .nein ∧
    (Heranziehung.mk .ja .ja true true true .ja true).zulaessig = .nein ∧
    (Heranziehung.mk .nein .ja true false true .ja true).zulaessig = .nein := by decide

/-! ## § 19 Abs 4: Beschlagnahme -/

/-- Wem ein Gegenstand gewidmet ist. -/
inductive Widmung where
  /-- Vom Bund der Erfüllung von Hoheitsaufgaben gewidmet (Bundespolizei, Bundesheer). -/
  | bundeshoheit
  /-- Post- oder Telekommunikationsunternehmen, das den Universaldienst besorgt. -/
  | postUniversaldienst
  | oebb
  | sonstige
  deriving DecidableEq, Repr

/-- § 19 Abs 4: `false` heißt, die Befugnis zur Beschlagnahme erstreckt sich nicht auf den Gegenstand; `true` nur, dass Abs 4 nicht
    entgegensteht (weitere Grenzen nach § 19 Abs 3). -/
def nichtAusgenommen : Widmung → Bool
  | .sonstige => true
  | _ => false

/-- § 19 Abs 4: Die drei Ausnahmen; alles andere steht Abs 4 nicht entgegen. -/
theorem beschlagnahme_ausnahmen (w : Widmung) : nichtAusgenommen w = false ↔ w = .bundeshoheit ∨ w = .postUniversaldienst ∨ w = .oebb := by
  cases w <;> simp [nichtAusgenommen]

example : nichtAusgenommen .oebb = false ∧ nichtAusgenommen .sonstige = true := by decide

/-! ## § 24 Abs 1 und 2: allgemeine Pflichten -/

/-- § 24 Abs 1: Wer die Gefahr oder den Eintritt einer Katastrophe wahrnimmt, bevor sie allgemein bekannt ist, muss unverzüglich
    verständigen. -/
def meldepflichtWahrnehmung (allgemeinBekannt : Wertung) : Wertung := allgemeinBekannt.nicht

/-- § 24 Abs 2: Weiterleitung durch Eigentümer oder Verfügungsberechtigte von Nachrichtenübermittlungsanlagen, außer militärischen. -/
def weiterleitungPflicht (militaerisch : Bool) : Bool := !militaerisch

/-- § 24 Abs 1 und 2: Beide Seiten. -/
example : meldepflichtWahrnehmung .nein = .ja ∧ meldepflichtWahrnehmung .ja = .nein ∧ weiterleitungPflicht false = true ∧
    weiterleitungPflicht true = false := by decide

/-! ## Geltungsbeginn -/

/-- Inkrafttreten (§ 33 Abs 1). -/
def stichtag : AustrianLawLean.Grundlagen.Datum := ⟨2025, 5, 1⟩

/-- § 5 am Tag `tag`: vor dem 1. Mai 2025 offen (altes Recht, Gesetz über die Lawinenkommissionen). -/
def kommissionPflichtAm (tag : AustrianLawLean.Grundlagen.Datum) (gefahr : Wertung) (v : Vertrag) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt tag stichtag then .offen else kommissionPflicht gefahr v

/-- §§ 4 bis 6 am Tag `tag`: vor dem 1. Mai 2025 offen. -/
def bestellbarAm (tag : AustrianLawLean.Grundlagen.Datum) (g : Gremium) (p : Person) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.lt tag stichtag then .offen else bestellbar g p

/-- § 33 Abs 1: beide Seiten des Geltungsbeginns. -/
example : kommissionPflichtAm ⟨2025, 4, 30⟩ .ja ⟨.keine, true, true⟩ = .offen ∧ kommissionPflichtAm ⟨2025, 5, 1⟩ .ja ⟨.keine, true, true⟩ = .ja ∧
    bestellbarAm ⟨2025, 5, 1⟩ .einsatzleitung ⟨.ja, .ja, false, false, false⟩ = .ja ∧
    bestellbarAm ⟨2025, 4, 30⟩ .einsatzleitung ⟨.ja, .ja, false, false, false⟩ = .offen := by decide

end AustrianLawLean.TirKKMG.Kraefte
