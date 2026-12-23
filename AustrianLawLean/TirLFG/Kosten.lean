import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Landes-Feuerwehrgesetz 2001: Hilfeleistungspflicht, Kostenersatz und Verdienstentgang

Fassung: RIS, Tiroler Landesrecht, geltende Fassung am 13. Dezember 2026 (Gesetzesnummer 20000132, Landes-Feuerwehrgesetz 2001, LFG 2001,
zuletzt geändert durch LGBl. Nr. 85/2023). Dokumentnummern je Bestimmung in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 23 Abs 1** (`LTI40048041`): „Die Feuerwehren haben bis zu einer Entfernung von 20 Straßenkilometern von der Grenze des eigenen Gemeindegebietes
  unentgeltlich Hilfe zu leisten, sofern der Brandschutz der eigenen Gemeinde durch die Entsendung von Feuerwehrkräften nicht gefährdet ist.“
* **§ 23 Abs 2** (`LTI40048041`, gekürzt): „Unter der gleichen Voraussetzung ist bei größerer Ausdehnung oder Gefährlichkeit von Bränden auf Ersuchen der
  vom Brand betroffenen Gemeinde oder der zuständigen Verwaltungsbehörde auch auf größere Entfernung Hilfe zu leisten. Sämtliche durch diese
  Hilfeleistung entstandenen Kosten sind von der anfordernden Gemeinde der hilfeleistenden Gemeinde zu ersetzen.“
* **§ 23 Abs 3** (`LTI40048041`): „Sofern die örtlichen Verhältnisse es erfordern, kann die Landesregierung für einzelne Feuerwehren eine Vergrößerung der im
  Abs. 1 angegebenen Entfernung bis zu 30 Straßenkilometern von der Grenze des eigenen Gemeindegebietes anordnen.“
* **§ 26 Abs 3 und 4** (`LTI40048044`): „(3) Soweit gesetzlich nichts anderes bestimmt ist, hat jeder, der die Feuerwehr in seinem Interesse in Anspruch nimmt, die
  dadurch entstehenden Kosten zu ersetzen, es sei denn, die Inanspruchnahme erfolgt bei Bränden, zur Abwendung von Brandgefahr, bei Elementarereignissen sowie zur
  Rettung von Menschen und Tieren. (4) Wer vorsätzlich oder grob fahrlässig einen Umstand herbeiführt, der den Einsatz einer Feuerwehr bedingt, oder wer ohne
  hinreichenden Grund das Ausrücken der Feuerwehr veranlasst, hat die Kosten des Einsatzes und die dabei der Feuerwehr entstandenen Schäden unter Bedachtnahme auf
  § 1304 ABGB zu ersetzen.“
* **§ 28** (`LTI40048045`): „Den Mitglieder der Freiwilligen Feuerwehr und der Pflichtfeuerwehr ist im Fall des Einsatzes zur Brand- und Katastrophenbekämpfung auf ihren
  Antrag durch die Gemeinde, in welcher der Einsatz erfolgte, der nachgewiesene Lohnausfall (Verdienstausfall) zu ersetzen. Dies gilt auch für die Mitglieder der
  Betriebsfeuerwehr, wenn sie außerhalb ihres Betriebes eingesetzt wird. In Streitfällen entscheidet der Bürgermeister.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. Dezember 2026: `ris.py judikatur "LFG 2001 §26" --gericht Vwgh` und `--gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehrgesetz Kostenersatz Elementarereignis" --gericht Vwgh` (0 Treffer). Ein Rechtssatz zu §§ 23, 26 oder 28 LFG 2001 wurde nicht gefunden. Dieses Modul trifft keine Rechtsprechungsaussage. Am 22. Dezember 2026 zusätzlich beim OGH (Rechtssätze) mit den Suchworten ‚Feuerwehr Kostenersatz‘ und ‚Feuerwehreinsatz Kosten‘ gesucht: keine Treffer.

## Befunde

* **Die Reichweite der unentgeltlichen Hilfe liegt zwischen 20 und 30 Kilometern:** Die Landesregierung kann die Entfernung für einzelne Feuerwehren bis
  30 Straßenkilometer vergrößern; die Grundentfernung 20 sinkt nie.
* **Kosten trägt, wer die Feuerwehr in seinem Interesse in Anspruch nimmt:** Bei Bränden, Brandgefahr, Elementarereignissen und Rettung von Menschen
  und Tieren nicht; in jedem anderen Fall (hier `sonstigesInteresse`) schon. Das ist eine **Lesart** der Ausnahmeliste als abschließend.
* **Das Ausrücken ohne hinreichenden Grund kostet auch dort:** Weil Abs 4 nicht an den Anlass anknüpft, trägt auch bei einem Brandalarm (kostenfrei nach Abs 3) die Kosten, wer ohne hinreichenden
  Grund das Ausrücken veranlasst oder den Einsatz vorsätzlich oder grob fahrlässig verursacht (Abs 4); eine Wertung, die ja oder offen sein kann.
* **Verdienstentgang (`verdienstentgang_beispiele`):** § 28 nennt Freiwillige und Pflichtfeuerwehr und „auch“ die Betriebsfeuerwehr außerhalb des Betriebes. Zur Berufsfeuerwehr, zu anderen Einsätzen und zur Betriebsfeuerwehr im eigenen Betrieb
  schweigt er; das Modell antwortet dort nicht.

## Nicht modelliert

* § 23 Abs 1 Satz 2 (Betriebsfeuerwehren nur als Hilfsorgane nach § 11 Abs 1), § 23 Abs 2 (größere Entfernung auf Ersuchen gegen Kostenersatz, mit Streitfällen) und die Frage, ob die Gefährdung des Brandschutzes der eigenen Gemeinde vorliegt (Wertung, hier Parameter); § 26 Abs 1, 2 und 5 bis 7, § 27, § 29.
* Die Gesamtfassung des LFG 2001 (Stand 13. Dezember 2026) enthält keine Übergangsbestimmungen.
* Der Betrag: „Kosten des Einsatzes“ und der „nachgewiesene Lohnausfall“ (Beweis und Höhe); die Anwendung des § 1304 ABGB (Mitverschulden).

**Geltung:** §§ 23, 26 und 28 gelten in dieser Fassung seit 20. August 2022; für frühere Sachverhalte ist keine Aussage gemeint (die Funktionen hier nehmen kein Datum).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 23, 26, 28 LFG 2001 | `pflicht_beispiele`, `verdienstentgang_beispiele`

namespace AustrianLawLean.TirLFG.Kosten

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 23: Hilfeleistungspflicht -/

/-- § 23 Abs 1 und 3: Reichweite der Pflicht zur unentgeltlichen Hilfe in Straßenkilometern von der Gemeindegrenze: 20, bei Anordnung der Landesregierung bis zu 30. `angeordnetKm` ist `none`, wenn keine
    Entfernung angeordnet ist. Eine Anordnung außerhalb von 20 bis 30 Kilometern lässt § 23 Abs 3 nicht zu; was dann gilt, sagt das Gesetz nicht (`none`). -/
def reichweiteKm : Option Nat → Option Nat
  | none => some 20
  | some a => if 20 ≤ a ∧ a ≤ 30 then some a else none

/-- § 23 Abs 1: Besteht die Pflicht zur unentgeltlichen Hilfe? Entfernung höchstens die Reichweite und der Brandschutz der eigenen Gemeinde ist „nicht gefährdet“
    (Wertung `eigenerBrandschutzGefaehrdet`). Ist die angeordnete Entfernung unzulässig, gilt die Pflicht bis 20 Kilometer jedenfalls, über 30 nicht; dazwischen `offen`. -/
def unentgeltlichePflicht (entfernungKm : Nat) (angeordnetKm : Option Nat) (eigenerBrandschutzGefaehrdet : Wertung) : Wertung :=
  let inReichweite : Wertung := match reichweiteKm angeordnetKm with
    | some r => .ofBool (decide (entfernungKm ≤ r))
    | none => if entfernungKm ≤ 20 then .ja else if 30 < entfernungKm then .nein else .offen
  Wertung.und inReichweite (Wertung.nicht eigenerBrandschutzGefaehrdet)

/-- Eine zulässige Reichweite ist mindestens 20 und höchstens 30 Kilometer. -/
theorem reichweite_zwischen (a : Option Nat) (r : Nat) (h : reichweiteKm a = some r) : 20 ≤ r ∧ r ≤ 30 := by
  cases a with
  | none => simp only [reichweiteKm, Option.some.injEq] at h; omega
  | some a =>
    simp only [reichweiteKm] at h
    split at h
    · simp only [Option.some.injEq] at h; omega
    · cases h

example := reichweite_zwischen (some 25) 25 (by decide)

/-- Beispiel (beide Seiten der Grenzen): 20 Kilometer sind ohne Anordnung noch Pflicht, 21 nicht; mit Anordnung von 30 Kilometern 30 noch, 31 nicht; ist der eigene Brandschutz gefährdet, ist
    keine Pflicht (`nein`); offene Gefährdung macht das Ergebnis `offen`. -/
theorem pflicht_beispiele :
    unentgeltlichePflicht 20 none .nein = .ja ∧ unentgeltlichePflicht 21 none .nein = .nein ∧
    unentgeltlichePflicht 30 (some 30) .nein = .ja ∧ unentgeltlichePflicht 31 (some 30) .nein = .nein ∧
    unentgeltlichePflicht 20 none .ja = .nein ∧ unentgeltlichePflicht 20 none .offen = .offen ∧
    reichweiteKm (some 40) = none ∧ reichweiteKm (some 19) = none ∧ unentgeltlichePflicht 20 (some 40) .nein = .ja ∧
    unentgeltlichePflicht 21 (some 40) .nein = .offen ∧ unentgeltlichePflicht 30 (some 40) .nein = .offen ∧ unentgeltlichePflicht 31 (some 40) .nein = .nein := by
  decide

/-! ## § 26 Abs 3 und 4: Kostenersatz -/

/-- Anlass der Inanspruchnahme der Feuerwehr (§ 26 Abs 3). -/
inductive Anlass where
  /-- Brand. -/
  | brand
  /-- Abwendung von Brandgefahr. -/
  | brandgefahr
  /-- Elementarereignis. -/
  | elementarereignis
  /-- Rettung von Menschen und Tieren. -/
  | rettung
  /-- Jede andere Inanspruchnahme im eigenen Interesse (etwa eine Türöffnung ohne Gefahr). -/
  | sonstigesInteresse
  deriving DecidableEq, Repr

/-- § 26 Abs 3: Muss die Anspruchstellerin oder der Anspruchsteller die Kosten ersetzen? Nur bei dem sonstigen Interesse; **Lesart:** die Ausnahmen („es sei denn“) sind abschließend. -/
def Anlass.kostenersatz : Anlass → Bool
  | .sonstigesInteresse => true
  | _ => false

/-- § 26 Abs 4: Kostenersatz des Verursachers: „vorsätzlich oder grob fahrlässig“ herbeigeführt (Wertung) oder ohne hinreichenden Grund ausgerückt (Wertung); beide Wertungen
    sind durch „oder“ verbunden. Ein `ja` heißt: Die Kosten des Einsatzes und die Schäden sind zu ersetzen (Mitverschulden nach § 1304 ABGB nicht modelliert). -/
def verursacherErsatz (vorsatzOderGrobeFahrlaessigkeit ohneHinreichendenGrund : Wertung) : Wertung :=
  Wertung.oder vorsatzOderGrobeFahrlaessigkeit ohneHinreichendenGrund

/-- Ausgewiesen (entfaltet die Definition): Nur das sonstige Interesse löst den Kostenersatz nach Abs 3 aus. -/
theorem kostenersatz_nur_sonstiges_interesse (a : Anlass) : a.kostenersatz = true ↔ a = .sonstigesInteresse := by
  cases a <;> decide

example := kostenersatz_nur_sonstiges_interesse .brand

/-- Ausgewiesen (entfaltet die Definition): Ist das grundlose Ausrücken bejaht, ist zu ersetzen. -/
theorem ausruecken_ohne_grund (w : Wertung) : verursacherErsatz w .ja = .ja := by
  cases w <;> rfl

example := ausruecken_ohne_grund .offen

/-- Beispiel (alle Ausgänge): beide Wertungen verneint `nein`, eine offen `offen`, eine bejaht `ja`. -/
theorem verursacher_beispiele :
    verursacherErsatz .nein .nein = .nein ∧ verursacherErsatz .nein .offen = .offen ∧ verursacherErsatz .ja .nein = .ja := by
  decide

/-! ## § 28: Entschädigung für Verdienstentgang -/

/-- Art der Feuerwehr, der das Mitglied angehört. -/
inductive Feuerwehrart where
  /-- Freiwillige Feuerwehr. -/
  | freiwillig
  /-- Pflichtfeuerwehr. -/
  | pflicht
  /-- Betriebsfeuerwehr. -/
  | betrieb
  /-- Berufsfeuerwehr. -/
  | beruf
  deriving DecidableEq, Repr

/-- § 28: Ersatz des Lohnausfalls nach dieser Bestimmung. `some true`: Freiwillige und Pflichtfeuerwehr im Fall des Einsatzes zur Brand- und Katastrophenbekämpfung auf Antrag, „auch“ die Betriebsfeuerwehr außerhalb ihres Betriebes. `some false`: ohne Antrag („auf ihren Antrag“).
    `none`: § 28 schweigt (Berufsfeuerwehr, andere Einsätze, Betriebsfeuerwehr im eigenen Betrieb); das Modell schließt daraus keinen fehlenden Anspruch. -/
def verdienstentgangAnspruch (art : Feuerwehrart) (brandOderKatastrophe ausserhalbBetrieb antrag : Bool) : Option Bool :=
  match art, brandOderKatastrophe, ausserhalbBetrieb with
  | .beruf, _, _ => none
  | _, false, _ => none
  | .betrieb, true, false => none
  | _, true, _ => some antrag

/-- Beispiel (alle Ausgänge): Freiwillige mit Antrag im Brand haben den Anspruch, ohne Antrag nicht; die Betriebsfeuerwehr außerhalb des Betriebes; für die Berufsfeuerwehr, für andere Einsätze und im eigenen Betrieb sagt § 28 nichts. -/
theorem verdienstentgang_beispiele :
    verdienstentgangAnspruch .freiwillig true false true = some true ∧ verdienstentgangAnspruch .freiwillig true false false = some false ∧
    verdienstentgangAnspruch .betrieb true false true = none ∧ verdienstentgangAnspruch .betrieb true true true = some true ∧
    verdienstentgangAnspruch .pflicht false false true = none ∧ verdienstentgangAnspruch .beruf true true true = none := by
  decide

/-- 20 und 30 Kilometer selbst sind zulässige Anordnungen. -/
theorem reichweite_grenzen :
    reichweiteKm (some 20) = some 20 ∧
    reichweiteKm (some 30) = some 30 := by
  refine ⟨?_, ?_⟩ <;> decide

end AustrianLawLean.TirLFG.Kosten
