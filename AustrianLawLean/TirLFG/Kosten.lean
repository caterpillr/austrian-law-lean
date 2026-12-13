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

Abgefragt am 13. Dezember 2026: `ris.py judikatur "LFG 2001 §26" --gericht Vwgh` und `--gericht Justiz` (je 0 Treffer) und `ris.py judikatur --suchworte "Feuerwehrgesetz Kostenersatz Elementarereignis" --gericht Vwgh` (0 Treffer). Ein Rechtssatz zu §§ 23, 26 oder 28 LFG 2001 wurde nicht gefunden. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Die Reichweite der unentgeltlichen Hilfe liegt zwischen 20 und 30 Kilometern (`reichweite_zwischen`):** Die Landesregierung kann die Entfernung für einzelne Feuerwehren bis
  30 Straßenkilometer vergrößern; die Grundentfernung 20 sinkt nie.
* **Kosten trägt, wer die Feuerwehr in seinem Interesse ruft (`kostenersatz_nur_sonstiges_interesse`):** Bei Bränden, Brandgefahr, Elementarereignissen und Rettung von Menschen
  und Tieren nicht; in jedem anderen Fall (hier `sonstigesInteresse`) schon. Das ist eine **Lesart** der Ausnahmeliste als abschließend.
* **Das Ausrücken ohne hinreichenden Grund kostet auch dort (`ausruecken_ohne_grund`):** Auch bei einem Brandalarm (kostenfrei nach Abs 3) trägt die Kosten, wer ohne hinreichenden
  Grund das Ausrücken veranlasst oder den Einsatz vorsätzlich oder grob fahrlässig verursacht (Abs 4); eine Wertung, die ja oder offen sein kann.
* **Verdienstentgang (`verdienstentgang_berufsfeuerwehr_nicht`):** § 28 nennt Freiwillige und Pflichtfeuerwehr, die Betriebsfeuerwehr nur außerhalb des Betriebes; die Berufsfeuerwehr nennt
  er nicht, ein Anspruch aus dieser Bestimmung besteht für sie also nicht (ein Anspruch aus anderen Vorschriften ist damit nicht verneint).

## Nicht modelliert

* § 23 Abs 2 Satz 3 (Streitfälle) und die Frage, ob die Gefährdung des Brandschutzes der eigenen Gemeinde vorliegt (Wertung, hier Parameter); § 26 Abs 1, 2 und 5 bis 7, § 27, § 29.
* Der Betrag: „Kosten des Einsatzes“ und der „nachgewiesene Lohnausfall“ (Beweis und Höhe); die Anwendung des § 1304 ABGB (Mitverschulden).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TirLFG.Kosten

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 23: Hilfeleistungspflicht -/

/-- § 23 Abs 1 und 3: Reichweite der Pflicht zur unentgeltlichen Hilfe in Straßenkilometern von der Gemeindegrenze: 20, bei Anordnung der Landesregierung bis zu 30. Die
    Anordnung `angeordnetKm` ist die von der Landesregierung angeordnete Entfernung (0, wenn keine angeordnet ist). -/
def reichweiteKm (angeordnetKm : Nat) : Nat := max 20 (min 30 angeordnetKm)

/-- § 23 Abs 1: Besteht die Pflicht zur unentgeltlichen Hilfe? Entfernung höchstens die Reichweite und der Brandschutz der eigenen Gemeinde ist „nicht gefährdet“
    (Wertung `eigenerBrandschutzGefaehrdet`). -/
def unentgeltlichePflicht (entfernungKm angeordnetKm : Nat) (eigenerBrandschutzGefaehrdet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (entfernungKm ≤ reichweiteKm angeordnetKm))) (Wertung.nicht eigenerBrandschutzGefaehrdet)

/-- Befund: Die Reichweite ist mindestens 20 und höchstens 30 Kilometer. -/
theorem reichweite_zwischen (a : Nat) : 20 ≤ reichweiteKm a ∧ reichweiteKm a ≤ 30 := by
  unfold reichweiteKm
  omega

/-- Beispiel (beide Seiten der Grenzen): 20 Kilometer sind ohne Anordnung noch Pflicht, 21 nicht; mit Anordnung von 30 Kilometern 30 noch, 31 nicht; ist der eigene Brandschutz gefährdet, ist
    keine Pflicht (`nein`); offene Gefährdung macht das Ergebnis `offen`. -/
theorem pflicht_beispiele :
    unentgeltlichePflicht 20 0 .nein = .ja ∧ unentgeltlichePflicht 21 0 .nein = .nein ∧
    unentgeltlichePflicht 30 30 .nein = .ja ∧ unentgeltlichePflicht 31 30 .nein = .nein ∧
    unentgeltlichePflicht 20 0 .ja = .nein ∧ unentgeltlichePflicht 20 0 .offen = .offen := by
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

/-- Befund: Nur das sonstige Interesse löst den Kostenersatz nach Abs 3 aus. -/
theorem kostenersatz_nur_sonstiges_interesse (a : Anlass) : a.kostenersatz = true ↔ a = .sonstigesInteresse := by
  cases a <;> decide

/-- Befund: Ein Brandalarm ist nach Abs 3 kostenfrei; wer ihn ohne hinreichenden Grund auslöst, ersetzt trotzdem (Abs 4). -/
theorem ausruecken_ohne_grund (w : Wertung) :
    Anlass.brand.kostenersatz = false ∧ verursacherErsatz w .ja = .ja := by
  refine ⟨rfl, ?_⟩
  cases w <;> rfl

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

/-- § 28: Gewährt die Bestimmung den Anspruch auf Ersatz des Lohnausfalls? Freiwillige und Pflichtfeuerwehr: im Fall des Einsatzes zur Brand- und Katastrophenbekämpfung auf Antrag; Betriebsfeuerwehr
    nur außerhalb des Betriebes; die Berufsfeuerwehr nennt § 28 nicht. -/
def verdienstentgangAnspruch (art : Feuerwehrart) (brandOderKatastrophe ausserhalbBetrieb antrag : Bool) : Bool :=
  brandOderKatastrophe && antrag &&
    (match art with
     | .freiwillig => true
     | .pflicht => true
     | .betrieb => ausserhalbBetrieb
     | .beruf => false)

/-- Befund: Ein Mitglied der Berufsfeuerwehr hat nach § 28 nie einen Anspruch. -/
theorem verdienstentgang_berufsfeuerwehr_nicht (b a c : Bool) : verdienstentgangAnspruch .beruf b a c = false := by
  simp [verdienstentgangAnspruch]

/-- Beispiel (alle Ausgänge): Freiwillige mit Antrag im Brand haben den Anspruch, ohne Antrag nicht; Betriebsfeuerwehr nur außerhalb des Betriebes; nicht bei einem Einsatz, der weder Brand noch
    Katastrophe ist. -/
theorem verdienstentgang_beispiele :
    verdienstentgangAnspruch .freiwillig true false true = true ∧ verdienstentgangAnspruch .freiwillig true false false = false ∧
    verdienstentgangAnspruch .betrieb true false true = false ∧ verdienstentgangAnspruch .betrieb true true true = true ∧
    verdienstentgangAnspruch .pflicht false false true = false := by
  decide

end AustrianLawLean.TirLFG.Kosten
