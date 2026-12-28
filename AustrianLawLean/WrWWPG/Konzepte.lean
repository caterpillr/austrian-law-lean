import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WrWWPG.Strafen

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Betriebsbeschreibung, Heimordnung, Konzepte (§§ 7, 8, 9 Abs 2 bis 4, 11 Abs 2 und 3, 13 Abs 2 bis 4 WWPG)

Fassung: RIS, Landesrecht Wien, Gesamte Rechtsvorschrift für Wiener Wohn- und Pflegeheimgesetz (CC BY 4.0),
Gesetzesnummer `20000277`, StF LGBl Nr 15/2005. Dokumentnummern: §§ 7, 8, 9, 11, 13 `LWI40005160`, `LWI40005161`,
`LWI40005162`, `LWI40005164`, `LWI40005166`; § 22 `LWI40005175`, § 31 `LWI40005184`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 7 Abs 3 WWPG:** „Die Betriebs- und Leistungsbeschreibung ist den Bewohnern im Zuge ihrer Aufnahme zur Kenntnis zu bringen und im Heim gut sichtbar und lesbar anzuschlagen oder als Broschüre aufzulegen.“
* **§ 7 Abs 5 WWPG:** „Der Heimträger hat die Betriebs- und Leistungsbeschreibung und jede wesentliche Änderung derselben zum Zweck der öffentlichen Einsichtnahme auf seiner Homepage zu veröffentlichen, sofern er über eine solche verfügt.“
* **§ 8 Abs 3 WWPG:** „Die Heimordnung ist den Bewohnern bei ihrer Aufnahme zur Kenntnis zu bringen und im Heim gut sichtbar und lesbar anzuschlagen oder als Broschüre aufzulegen.“
* **§ 11 Abs 3 WWPG:** „Das pflegerische Konzept ist den Bewohnern bei der Aufnahme zur Kenntnis zu bringen und im Heim gut sichtbar und lesbar anzuschlagen oder als Broschüre aufzulegen.“
* **§ 13 Abs 4 WWPG:** „Das medizinische und therapeutische Konzept ist den Bewohnern bei der Aufnahme zur Kenntnis zu bringen und im Heim gut sichtbar und lesbar anzuschlagen oder als Broschüre aufzulegen.“
* **§ 9 Abs 4 WWPG:** „Bei wesentlichen Änderungen ist das Personalkonzept anzupassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Pflichtangaben sind nach den Ziffern des Gesetzes nummeriert (`fehlend`); ob eine Angabe inhaltlich genügt, ist nicht
    geprüft.
(2) Bei § 13 Abs 2 Z 4 und Abs 3 Z 4 (Listen der im Heim tätigen Ärzte bzw. Therapeuten) gilt die Pflicht nur, „sofern im Heim
    Ärzte“ bzw. „Therapeuten tätig sind“. Die Z 5 des medizinischen Konzepts (Notfallprogramm) steht in `WrWWPG.Personal`.
(3) § 8 Abs 2 Z 6 (‚weitere … erforderliche Bestimmungen‘) zählt als Angabe, ihr Inhalt ist offen.
(4) Die Zuordnung zu den Strafen folgt § 31 Abs 2 Z 1 bis 3 und Z 5: Erstellen und Ändern der Betriebsbeschreibung (§ 7 Abs 1, 2,
    4), der Heimordnung (§ 8 Abs 1, 2, 4) und des Personalkonzepts (§ 9 Abs 2, 3, 4) stehen in Z 1 bis 3; die anderen Pflichten
    (Bekanntmachung, Veröffentlichung, Bereithalten, die Konzepte nach §§ 11 und 13) in Z 5. Der Höchstbetrag ist in beiden
    derselbe (`strafrahmen_gleich`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Das pflegerische Konzept erstellt nach § 11 Abs 2 die Pflegedienstleitung, die ein reines Wohnheim nicht bestellen muss;
  § 22 Abs 2 Z 9 verlangt es bei der Aufnahme ohne Einschränkung. Das Modell folgt für die Unterlagen dem Wortlaut des § 22
  (`WrWWPG.Aufsicht.fehlendeUnterlagen`) und entscheidet nicht, ob ein Wohnheim eines erstellen muss.

## Geltungsbeginn

Die RIS-Dokumente dieser Bestimmungen führen als Inkrafttreten den 1. Jänner 2014. Seither wurde das Gesetz durch LGBl Nr
30/2015 (nur § 21), 49/2018 (§§ 17, 25 und 26, sprachlich und im Datenschutzverweis) und 30/2020 (§ 2) geändert. Die Funktionen
mit `stichtag` geben für frühere Tage `none`; die Fassungen vor 2014 sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026: Rechtssätze von VwGH und VfGH zu ‚WWPG‘ keine Treffer (aus früherer Abfrage
der Entscheidungstexte: VwGH Ra 2015/10/0118 zu §§ 4 und 31, siehe `WrWWPG.Strafen`); VwGH-Rechtssätze zu ‚Wiener Wohn- und Pflegeheimgesetz‘ ein
Treffer (2011/04/0184, betrifft das Steiermärkische Pflegeheimgesetz); LVwG Wien zu ‚WWPG‘ zwei Treffer (VGW-111/077/13686/2024,
Baurecht; VGW-123/074/10317/2022, Vergaberecht). Keine der gelesenen Entscheidungen legt die hier gerechneten Bestimmungen aus.
Nicht abgefragt: die Suche nach dem Gesetzestitel bei LVwG und VfGH.

## Befunde

* **Homepage nur für Betriebsbeschreibung und Heimordnung (`homepage_nur_zwei`):** Personalkonzept und die pflegerischen und
  medizinischen Konzepte muss das Gesetz nicht veröffentlichen.
* **Das Personalkonzept wird Bewohnern nicht mitgeteilt (`personalkonzept_nicht_bekanntzugeben`).**

## Nicht modelliert

Der Inhalt der Angaben, die Anpassung bei wesentlichen Änderungen und das Bereithalten zur Einsicht (Pflichten ohne Bedingung
und Zahl), die Qualitätsarbeit (§ 18: Maßnahmen ohne Zahl, Unterlagen zur Einsicht) und die Zahl des Personals.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9 Abs 2 bis 4, 11 Abs 2 und 3, 13 Abs 2 bis 4 WWPG (Landesrecht Wien): Pflichtangaben, Bekanntgabe, Strafnorm | `homepage_nur_zwei`, `heimordnung_ohne_fehlende`

namespace AustrianLawLean.WrWWPG.Konzepte

/-- Der erste Tag, für den das Modell antwortet (siehe „Geltungsbeginn“). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2014, 1, 1⟩

/-- Die Schriftstücke, die der Heimträger zu erstellen hat. -/
inductive Schrift where
  /-- § 7: Betriebs- und Leistungsbeschreibung. -/
  | betriebsbeschreibung
  /-- § 8: Heimordnung. -/
  | heimordnung
  /-- § 9 Abs 2: Personalkonzept. -/
  | personalkonzept
  /-- § 11 Abs 2: pflegerisches Konzept. -/
  | pflegekonzept
  /-- § 13 Abs 2: medizinisches Konzept. -/
  | medizinischesKonzept
  /-- § 13 Abs 3: therapeutisches Konzept. -/
  | therapeutischesKonzept
  deriving DecidableEq, Repr

/-- Die Ziffern, deren Angaben das Gesetz verlangt. `taetige`: Im Heim sind Ärzte (beim medizinischen) bzw. Therapeuten (beim
    therapeutischen Konzept) tätig (Annahme 2). Beim medizinischen Konzept ist Z 5 das Notfallprogramm. -/
def pflichtZiffern (s : Schrift) (taetige : Bool) : List Nat :=
  match s with
  | .betriebsbeschreibung => [1, 2, 3, 4, 5, 6, 7, 8, 9]
  | .heimordnung => [1, 2, 3, 4, 5, 6]
  | .personalkonzept => [1, 2, 3, 4, 5, 6]
  | .pflegekonzept => [1, 2, 3, 4, 5]
  | .medizinischesKonzept => if taetige then [1, 2, 3, 4, 5] else [1, 2, 3, 5]
  | .therapeutischesKonzept => if taetige then [1, 2, 3, 4] else [1, 2, 3]

/-- Die verlangten Ziffern, die nicht angegeben sind. -/
def fehlend (s : Schrift) (taetige : Bool) (angegeben : List Nat) : List Nat :=
  (pflichtZiffern s taetige).filter (fun z => !angegeben.contains z)

/-- **Alles angegeben, nichts fehlt** (für jede Schrift). -/
theorem vollstaendig_nichts_fehlt (s : Schrift) (t : Bool) : fehlend s t (pflichtZiffern s t) = [] := by
  cases s <;> cases t <;> decide

/-- **Ärzte- und Therapeutenliste nur, wenn welche im Heim tätig sind.** -/
theorem liste_nur_wenn_taetig :
    fehlend .medizinischesKonzept false [1, 2, 3, 5] = [] ∧ fehlend .medizinischesKonzept true [1, 2, 3, 5] = [4] ∧
      fehlend .therapeutischesKonzept false [1, 2, 3] = [] ∧ fehlend .therapeutischesKonzept true [1, 2, 3] = [4] := by decide

/-- **Die Heimordnung mit allen sechs Ziffern** ist vollständig; ohne Aufnahme und Beendigung (Z 1) fehlt genau diese
    (ausgewiesen: rechnet nur die Liste nach). -/
theorem heimordnung_ohne_fehlende :
    fehlend .heimordnung false [1, 2, 3, 4, 5, 6] = [] ∧ fehlend .heimordnung false [2, 3, 4, 5, 6] = [1] := by decide

example : fehlend .betriebsbeschreibung false [1, 2, 3, 4, 5, 6, 7, 9] = [8] ∧
    fehlend .personalkonzept false [1, 2, 3, 4, 5] = [6] ∧ fehlend .pflegekonzept false [1, 3, 4, 5] = [2] := by decide

/-! ## Bekanntgabe und Bereithalten -/

/-- § 7 Abs 3, § 8 Abs 3, § 11 Abs 3, § 13 Abs 4: Ist die Schrift den Bewohnern bei der Aufnahme zur Kenntnis zu bringen und im Heim
    anzuschlagen oder als Broschüre aufzulegen? Beim Personalkonzept sagt das Gesetz das nicht. -/
def bewohnernBekanntzugeben : Schrift → Bool
  | .personalkonzept => false
  | _ => true

/-- § 7 Abs 5, § 8 Abs 5: Auf der Homepage zu veröffentlichen? Nur Betriebsbeschreibung und Heimordnung, „sofern er über eine solche
    verfügt“; die Einsicht für die Allgemeinheit muss er jedenfalls ermöglichen (`allgemeinheitEinsicht`). -/
def homepagePflicht (s : Schrift) (hatHomepage : Bool) : Bool :=
  match s with
  | .betriebsbeschreibung | .heimordnung => hatHomepage
  | _ => false

/-- § 7 Abs 5 Satz 2, § 8 Abs 5 Satz 2. -/
def allgemeinheitEinsicht : Schrift → Bool
  | .betriebsbeschreibung | .heimordnung => true
  | _ => false

/-- **Nur zwei Schriften gehören auf die Homepage**, und auch nur, wenn es eine gibt (ausgewiesen: entfaltet nur die Definition). -/
theorem homepage_nur_zwei (s : Schrift) (h : Bool) :
    homepagePflicht s h = true ↔ h = true ∧ (s = .betriebsbeschreibung ∨ s = .heimordnung) := by
  cases s <;> cases h <;> simp [homepagePflicht]

/-- **Das Personalkonzept** wird Bewohnern nicht zur Kenntnis gebracht, alle anderen Schriften schon. -/
theorem personalkonzept_nicht_bekanntzugeben (s : Schrift) : bewohnernBekanntzugeben s = false ↔ s = .personalkonzept := by
  cases s <;> simp [bewohnernBekanntzugeben]

example : allgemeinheitEinsicht .heimordnung = true ∧
    allgemeinheitEinsicht .pflegekonzept = false := by decide

/-! ## Strafnorm -/

/-- Welche Pflicht verletzt ist. -/
inductive Pflicht where
  /-- Erstellen mit den Pflichtangaben oder Anpassen. -/
  | erstellenOderAendern
  /-- Bekanntgeben, Anschlagen, Veröffentlichen, Bereithalten. -/
  | bekanntgebenOderBereithalten
  deriving DecidableEq, Repr

/-- Der Tatbestand des § 31 Abs 2 bei Verletzung (Annahme 4). -/
def tatbestand : Schrift → Pflicht → Strafen.Tat
  | .betriebsbeschreibung, .erstellenOderAendern | .heimordnung, .erstellenOderAendern
  | .personalkonzept, .erstellenOderAendern => .unterlagenFehlen
  | _, _ => .sonstigePflicht

/-- **Der Höchstbetrag ist überall derselbe:** 10 000 Euro, gleich ob Z 1 bis 3 oder Z 5. -/
theorem strafrahmen_gleich (s : Schrift) (p : Pflicht) : Strafen.hoechstEuro (tatbestand s p) = 10000 := by
  cases s <;> cases p <;> decide

example : tatbestand .heimordnung .erstellenOderAendern = .unterlagenFehlen ∧
    tatbestand .pflegekonzept .erstellenOderAendern = .sonstigePflicht ∧
    tatbestand .heimordnung .bekanntgebenOderBereithalten = .sonstigePflicht := by decide

/-! ## Mit Stichtag -/

/-- Die am `stichtag` fehlenden Pflichtangaben; `none` vor `giltAb`. -/
def fehlendAm (stichtag : AustrianLawLean.Grundlagen.Datum) (s : Schrift) (taetige : Bool) (angegeben : List Nat) : Option (List Nat) :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag giltAb then none else some (fehlend s taetige angegeben)

example : fehlendAm ⟨2013, 12, 31⟩ .heimordnung false [] = none ∧
    fehlendAm ⟨2014, 1, 1⟩ .heimordnung false [2, 3, 4, 5, 6] = some [1] := by decide

end AustrianLawLean.WrWWPG.Konzepte
