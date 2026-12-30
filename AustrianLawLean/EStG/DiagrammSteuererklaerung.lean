import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.EStG.Veranlagung
/-!
# Entscheidungsbaum ‚Muss ich eine Steuererklärung machen, oder lohnt sich der Antrag?‘

Fünf Bäume: (1) Aufforderung, Ansässigkeit, Bilanz und (2) übrige Fälle der Erklärungspflicht (§ 42 Abs 1 und 2 EStG), (3) Pflichtveranlagung bei Lohn oder
Pension (§ 41 Abs 1), (4) Antragsfrist (§ 41 Abs 2, § 40) und (5) der Bescheid ist schon da (§ 41 Abs 2a, § 39 Abs 4 EStG). Fassung: RIS, Abfragen zum 30. Dezember 2026 und zum 1. Jänner 2027: § 39 (`NOR40263365`), § 40
(`NOR40124309`), § 41 (`NOR40274881`, ab 2027 `NOR40282688`), § 42 (`NOR40274892`, ab 2027 `NOR40282701`), § 134 BAO (`NOR40263545`). Die Grenzen
2026 und 2027 kommen aus `EStG.Veranlagung.grenzen2026` und `grenzen2027`. Ab 2027 entfällt § 41 Abs 1 Z 12 lit f (Telearbeitspauschale) und lit m
(Aktivitätsfreibetrag) kommt dazu (§ 124b Z 497 und 500). Ob sich ein Antrag lohnt, ist offen.

## Befunde

* **Befund:** Wo der Baum ‚freiwillig‘ oder ‚keine Erklärung nötig‘ sagt, verneint auch das Modell die Pflicht (`erklaerung_freiwillig_nur_ohne_pflicht`).

## Zweifel

* Ob ein Antrag auf Antragsveranlagung nach Rechtskraft noch zurückgezogen werden kann, hängt am Verfahrensrecht (§ 39 Abs 4 EStG); der Kasten nennt nur den
  sicheren Weg (Beschwerde binnen einem Monat).
* Die Frist des § 134 BAO gilt auch für Arbeitnehmer mit Pflichtveranlagung; eine Aufforderung kann eine eigene Frist setzen.

## Nicht modelliert

* Die Voraussetzungen einzelner Ziffern (§ 3 Abs 1 Z 32, 38, 42, § 69), Feststellungserklärungen für Gesellschaften (§ 43), Umsatzsteuer und andere Erklärungen,
  Vorauszahlungen (§ 45), die Frage, ob sich ein Antrag rechnerisch lohnt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41, 42 EStG als Entscheidungsbaum | `erklaerung_freiwillig_nur_ohne_pflicht`, `erklaerung_frist_wie_modell`, `erklaerung_unklar_nie_frei`

set_option autoImplicit false

namespace AustrianLawLean.EStG.DiagrammSteuererklaerung

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open Veranlagung (Tatbestaende Erklaerung pflichtveranlagung erklaerungspflicht antragRechtzeitig grenzen2026)

inductive Blatt where
  | aufgefordert | jaAbgeben | nichtAnsaessigKeine | weiterEinkuenfte | kapital | grund | zumLohn | ohneLohnKeine | offen
  | selbstErklaeren | veranlagt | nurVeranlagt | freiwillig
  | fristLaufend | frist2021 | fristVorbei | antragslos | zurueckziehen | nichtsZuTun | nachfrage
  deriving DecidableEq, Repr

/-- Was man weiß; alles darf unbekannt sein (`offen`). -/
structure Lage where
  aufgefordert : Wertung
  /-- Wohnsitz oder gewöhnlicher Aufenthalt in Österreich. -/
  ansaessig : Wertung
  /-- Nicht ansässig: veranlagbare inländische Einkünfte über 2 463 Euro (2027: 2 519). -/
  inlandUeber : Wertung
  bilanz : Wertung
  kapital : Wertung
  grund : Wertung
  lohn : Wertung
  /-- Ohne Lohn: Einkommen über 13 539 Euro (2027: 13 846). -/
  einkommenUeber : Wertung
  andere730 : Wertung
  zweiBezuege : Wertung
  zuUnrecht : Wertung
  ersatzbezug : Wertung
  freibetragOderDirekt : Wertung
  /-- Mit Lohn: Einkommen über 14 769 Euro (2027: 15 104). -/
  einkommenUeberLohn : Wertung
  /-- Der Bescheid ist antragslos ergangen. -/
  antragslos : Wertung
  /-- ja: 2022 oder später; nein: 2020 oder früher; offen: 2021. -/
  jahr : Wertung
  nachzahlungOhnePflicht : Wertung

def link (m n : Lean.Name) : String := docs m (m ++ n)
def urlPflicht : String := link `AustrianLawLean.EStG.Veranlagung `erklaerungspflicht
def urlVeranlagung : String := link `AustrianLawLean.EStG.Veranlagung `pflichtveranlagung
def urlAntrag : String := link `AustrianLawLean.EStG.Veranlagung `antragRechtzeitig
def urlGrenzen : String := link `AustrianLawLean.EStG.Veranlagung `grenzen2026
def urlAntragslos : String := link `AustrianLawLean.EStG.Veranlagung `antragsloseVeranlagung

def nor41 : String := "NOR40274881"
def nor42 : String := "NOR40274892"
def nor39 : String := "NOR40263365"
def nor134 : String := "NOR40263545"

def weiche (id text : String) (ja nein offen : String) (wert : Lage → Wertung) (nor url : String) (a b c : Baum Lage Blatt) : Baum Lage Blatt :=
  .frage { id, text, nor, url, zahl := 3, antwort := fun i => if i = 0 then ja else if i = 1 then nein else offen, wert := fun l => stelle (wert l) } (drei a b c)

def jn (id text : String) (wert : Lage → Wertung) (nor url : String) (ja nein offen : Baum Lage Blatt) : Baum Lage Blatt :=
  weiche id text "ja" "nein" "unklar" wert nor url ja nein offen

/-- Bild 1: Aufforderung, Ansässigkeit, Bilanz. -/
def pflichtBaum : Baum Lage Blatt :=
  jn "aufgefordert" "Hat das Finanzamt\nSie zur Erklärung\naufgefordert?" Lage.aufgefordert nor42 urlPflicht (.blatt .aufgefordert)
    (jn "ansaessig" "Wohnsitz in Österreich\noder meist hier?" Lage.ansaessig nor42 urlPflicht
      (jn "bilanz" "Betrieb, für den eine\nBilanz (doppelte\nBuchführung) nötig ist\noder gemacht wird?" Lage.bilanz nor42 urlPflicht
        (.blatt .jaAbgeben) (.blatt .weiterEinkuenfte) (.blatt .offen))
      (jn "inland" "Österreichische\nEinkünfte zur\nVeranlagung über\n2 463 Euro\n(2027: 2 519)?" Lage.inlandUeber nor42 urlPflicht
        (.blatt .jaAbgeben) (.blatt .nichtAnsaessigKeine) (.blatt .offen))
      (.blatt .offen))
    (.blatt .offen)

/-- Bild 2: Kapital, Grundstück, Lohn, Einkommen. -/
def weitereBaum : Baum Lage Blatt :=
  jn "kapital" "Zinsen, Dividenden,\nKursgewinne oder\nKrypto ohne\nKapitalertragsteuer?" Lage.kapital nor42 urlPflicht (.blatt .kapital)
    (jn "grund" "Grund oder Wohnung\nsteuerpflichtig\nverkauft, Steuer nicht\nvom Notar abgegolten?" Lage.grund nor42 urlPflicht (.blatt .grund)
      (jn "lohn" "Lohn oder Pension\nmit Lohnsteuer?" Lage.lohn nor41 urlVeranlagung (.blatt .zumLohn)
        (jn "einkommen" "Einkommen über\n13 539 Euro\n(2027: 13 846)?" Lage.einkommenUeber nor42 urlGrenzen
          (.blatt .jaAbgeben) (.blatt .ohneLohnKeine) (.blatt .offen))
        (.blatt .offen))
      (.blatt .offen))
    (.blatt .offen)

def schwelle : Baum Lage Blatt :=
  jn "schwelle" "Einkommen über\n14 769 Euro\n(2027: 15 104)?" Lage.einkommenUeberLohn nor42 urlGrenzen
    (.blatt .selbstErklaeren) (.blatt .veranlagt) (.blatt .selbstErklaeren)

/-- Bild 3: Lohn oder Pension, Pflichtveranlagung? -/
def lohnBaum : Baum Lage Blatt :=
  jn "andere" "Andere Einkünfte\nohne Lohnsteuer\n(Miete, Werkvertrag …)\nüber 730 Euro?" Lage.andere730 nor41 urlVeranlagung schwelle
    (jn "zwei" "Zwei Gehälter oder\nPensionen zugleich,\nje eigene Lohnsteuer\n(auch nur kurz)?" Lage.zweiBezuege nor41 urlVeranlagung schwelle
      (jn "zuunrecht" "Hat der Arbeitgeber\netwas zu Unrecht\nberücksichtigt? Etwa\nPendlerpauschale,\nFamilienbonus,\nAbsetzbeträge, Öffi-\nTicket, Telearbeit (bis\n2026), Aktivitäts-\nfreibetrag (ab 2027),\nZuschüsse, Start-up" Lage.zuUnrecht nor41 urlVeranlagung schwelle
        (jn "ersatz" "Krankengeld, Reha,\nBundesheer, Insolvenz-\ngeld, Dienstleistungs-\nscheck, Bauarbeiter-\nkasse, SV-Rückzahlung,\nEU-Abgeordnete?" Lage.ersatzbezug nor41 urlVeranlagung (.blatt .nurVeranlagt)
          (jn "freibetrag" "Freibetragsbescheid,\nZuzugsfreibetrag oder\nLohnsteuer direkt von\nIhnen verlangt?" Lage.freibetragOderDirekt nor41 urlVeranlagung (.blatt .nurVeranlagt)
            (.blatt .freiwillig) (.blatt .offen))
          (.blatt .offen))
        (.blatt .offen))
      (.blatt .offen))
    (.blatt .offen)

/-- Bild 4: Antragsfrist. -/
def antragBaum : Baum Lage Blatt :=
  weiche "jahr" "Um welches Jahr\ngeht es?" "2022 oder\nspäter" "2020 oder\nfrüher" "2021" Lage.jahr nor41 urlAntrag
    (.blatt .fristLaufend) (.blatt .fristVorbei) (.blatt .frist2021)

/-- Bild 5: Der Bescheid ist schon da. -/
def bescheidBaum : Baum Lage Blatt :=
  jn "antragslos" "Ist der Bescheid\nantragslos ergangen\n(steht im Bescheid)?" Lage.antragslos nor41 urlAntragslos
    (.blatt .antragslos)
    (jn "nachzahlung" "Verlangt er Geld,\nobwohl keine Pflicht\nbesteht (Bild 1 bis 3)?" Lage.nachzahlungOhnePflicht nor39 urlAntrag
      (.blatt .zurueckziehen) (.blatt .nichtsZuTun) (.blatt .nachfrage))
    (.blatt .nachfrage)

def Blatt.text : Blatt → String
  | .aufgefordert => "Ja, abgeben. Frist\nlaut Schreiben, sonst\nEnde Juni (online)\noder April (Papier)."
  | .jaAbgeben => "Ja, abgeben: Ende\nJuni (online) oder\nApril (Papier) des\nFolgejahres."
  | .nichtAnsaessigKeine => "Keine Pflicht zur\nEinkommensteuer-\nerklärung."
  | .weiterEinkuenfte => "Weiter mit Bild 2."
  | .kapital => "Ja, abgeben. Außer\nauch der normale\nTarif ergäbe keine\nSteuer."
  | .grund => "Ja, abgeben. Ende\nJuni (online) oder\nApril (Papier)."
  | .zumLohn => "Weiter mit Bild 3\n(Lohn oder Pension)."
  | .ohneLohnKeine => "Keine Erklärung nötig.\nOhne Einkommen, mit\nAlleinverdiener- oder\nAlleinerzieher-\nabsetzbetrag: Auszahlung\nbeantragen (5 Jahre).\nUmsatzsteuer prüfen."
  | .offen => "Offen: In FinanzOnline\noder beim Finanzamt\nfragen. Im Zweifel bis\nEnde Juni abgeben\n(Papier: April)."
  | .selbstErklaeren => "Selbst abgeben (auch\nwenn das Einkommen\nunklar ist): Ende Juni\n(online) oder April\n(Papier). Zuschlag bei\nVerspätung bis 10 %."
  | .veranlagt => "Pflichtveranlagung:\nDas Finanzamt\nveranlagt. Abgeben\nerst auf Aufforderung,\nselbst ist ratsam."
  | .nurVeranlagt => "Pflichtveranlagung:\nDas Finanzamt\nveranlagt auch ohne\nAntrag. Abgeben erst\nauf Aufforderung."
  | .freiwillig => "Freiwillig. Ob es sich\nlohnt, ist offen: oft\nbei Jobwechsel,\nWerbungskosten,\nFamilienbonus, Pendeln\noder kleinem Lohn.\nFünf Jahre Zeit\n(Bild 4)."
  | .fristLaufend => "Antrag bis 31. Dezember\ndes fünften Jahres\ndanach (für 2022\nbis Ende 2027)."
  | .frist2021 => "Nur noch bis\n31. Dezember 2026:\nAntrag jetzt stellen!"
  | .fristVorbei => "Antragsfrist vorbei.\nPflichterklärungen\ntrotzdem nachholen\n(Bild 1 bis 3)."
  | .antragslos => "Passt er nicht: binnen\nfünf Jahren selbst\nerklären, oder binnen\neinem Monat Beschwerde\nohne Begründung."
  | .zurueckziehen => "Binnen einem Monat ab\nZustellung Beschwerde\nund Antrag zurück-\nziehen. Später nur in\nSonderfällen."
  | .nichtsZuTun => "Passt etwas nicht:\nBeschwerde binnen\neinem Monat."
  | .nachfrage => "Offen: Binnen einem\nMonat ab Zustellung\nBeschwerde, dann\nklären (Bild 1 bis 3)."

def Blatt.kennung : Blatt → String
  | .aufgefordert => "p-auf" | .jaAbgeben => "p-ja" | .nichtAnsaessigKeine => "p-nak" | .weiterEinkuenfte => "p-weiter" | .kapital => "p-kap"
  | .grund => "p-grund" | .zumLohn => "p-lohn" | .ohneLohnKeine => "p-keine" | .offen => "p-offen"
  | .selbstErklaeren => "l-selbst" | .veranlagt => "l-veranl" | .nurVeranlagt => "l-nur" | .freiwillig => "l-frei"
  | .fristLaufend => "a-frist" | .frist2021 => "a-2021" | .fristVorbei => "a-vorbei" | .antragslos => "a-los" | .zurueckziehen => "a-zurueck"
  | .nichtsZuTun => "a-nichts" | .nachfrage => "a-offen"

def Blatt.norm : Blatt → String
  | .aufgefordert | .jaAbgeben | .nichtAnsaessigKeine | .weiterEinkuenfte | .kapital | .grund | .ohneLohnKeine | .offen => nor42
  | .zumLohn | .selbstErklaeren | .veranlagt | .nurVeranlagt | .freiwillig | .fristLaufend | .frist2021 | .fristVorbei | .antragslos | .nichtsZuTun => nor41
  | .zurueckziehen | .nachfrage => nor39

def Blatt.url : Blatt → String
  | .zumLohn | .veranlagt | .nurVeranlagt | .selbstErklaeren | .freiwillig => urlVeranlagung
  | .fristLaufend | .frist2021 | .fristVorbei | .zurueckziehen | .nichtsZuTun | .nachfrage => urlAntrag
  | .antragslos => urlAntragslos
  | _ => urlPflicht

def Blatt.kasten (b : Blatt) : Kasten := ⟨b.kennung, b.text, .ende, b.norm, b.url⟩

def pflichtDiagramm : Diagramm := zeichnen "Muss ich eine Steuererklärung abgeben?" Blatt.kasten pflichtBaum
def weitereDiagramm : Diagramm := zeichnen "Abgeben: die weiteren Fälle" Blatt.kasten weitereBaum
def lohnDiagramm : Diagramm := zeichnen "Mit Lohn oder Pension" Blatt.kasten lohnBaum
def antragDiagramm : Diagramm := zeichnen "Freiwilliger Antrag: bis wann?" Blatt.kasten antragBaum
def bescheidDiagramm : Diagramm := zeichnen "Der Bescheid ist schon da" Blatt.kasten bescheidBaum

/-! ## Vergleich mit den Modellen -/

/-- Die Tatbestände des Modells aus den Antworten des Baums: Die fünfte Frage fasst Z 3 und Z 10 zusammen, die letzte Z 8 und Z 11. -/
def tatbestaende (andere zwei unrecht ersatz freibetrag : Bool) : Tatbestaende :=
  { andereEinkuenfteCent := if andere then 73001 else 73000, gleichzeitigGesondert := zwei, z12 := unrecht, z10 := ersatz, z8 := freibetrag }

/-- Eine Lage, in der nur die angegebenen Antworten zählen. -/
def lageAus (andere zwei unrecht ersatz freibetrag einkommen : Bool) : Lage :=
  { aufgefordert := .nein, ansaessig := .ja, inlandUeber := .nein, bilanz := .nein, kapital := .nein, grund := .nein, lohn := .ja,
    einkommenUeber := .nein, andere730 := .ofBool andere, zweiBezuege := .ofBool zwei, zuUnrecht := .ofBool unrecht, ersatzbezug := .ofBool ersatz,
    freibetragOderDirekt := .ofBool freibetrag, einkommenUeberLohn := .ofBool einkommen, antragslos := .nein, jahr := .ja, nachzahlungOhnePflicht := .nein }

/-- **Satz (§ 41 Abs 1, § 42 Abs 1 Z 3):** Für alle Antworten sagt Bild 2 genau dann ‚freiwillig‘, wenn das Modell keine Pflichtveranlagung findet, und
    ‚selbst abgeben‘ genau dann, wenn auch die Erklärungspflicht nach dem Modell besteht (Einkommen 20 000 oder 10 000 Euro). -/
theorem erklaerung_freiwillig_nur_ohne_pflicht (a z u e f k : Bool) :
    (auswerten (lageAus a z u e f k) lohnBaum = .freiwillig ↔ pflichtveranlagung (tatbestaende a z u e f) = false) ∧
    (auswerten (lageAus a z u e f k) lohnBaum = .selbstErklaeren ↔
      erklaerungspflicht grenzen2026
        { einkommenCent := if k then 2000000 else 1000000
          hatLohnsteuerpflichtige := true
          z41Voraussetzung := Veranlagung.z41Voraussetzung (tatbestaende a z u e f) } = true) := by
  cases a <;> cases z <;> cases u <;> cases e <;> cases f <;> cases k <;> decide

/-- Der Weg durch die Bilder 1 und 2 bei Ansässigen. -/
def ohneLohn (l : Lage) : Blatt :=
  match auswerten l pflichtBaum with
  | .weiterEinkuenfte => auswerten l weitereBaum
  | b => b

/-- **Satz (§ 42 Abs 1):** Ohne Lohn folgt ‚keine Erklärung‘ genau dann, wenn das Modell die Pflicht verneint. -/
theorem erklaerung_ohne_lohn_wie_modell (auf bil kap grund ueber : Bool) :
    ohneLohn { lageAus false false false false false false with
        aufgefordert := .ofBool auf, bilanz := .ofBool bil, kapital := .ofBool kap, grund := .ofBool grund, lohn := .nein,
        einkommenUeber := .ofBool ueber } = .ohneLohnKeine ↔
      erklaerungspflicht grenzen2026
        { aufgefordert := auf
          bilanzierend := bil
          kapitalOhneKESt := kap
          grundstueckOhneImmoESt := grund
          einkommenCent := if ueber then 1353901 else 1353900
          hatLohnsteuerpflichtige := false } = false := by
  cases auf <;> cases bil <;> cases kap <;> cases grund <;> cases ueber <;> decide

/-- **Satz (§ 41 Abs 2):** 2021 ist am 30. Dezember 2026 gerade noch offen, 2020 nicht; 2022 bis 2027. -/
theorem erklaerung_frist_wie_modell :
    antragRechtzeitig 2021 2026 = true ∧ antragRechtzeitig 2020 2026 = false ∧ antragRechtzeitig 2022 2027 = true ∧ antragRechtzeitig 2022 2028 = false ∧
    auswerten { lageAus false false false false false false with jahr := .offen } antragBaum = .frist2021 ∧
    auswerten { lageAus false false false false false false with jahr := .nein } antragBaum = .fristVorbei ∧
    auswerten { lageAus false false false false false false with jahr := .ja } antragBaum = .fristLaufend := by
  decide

/-- **Satz:** ‚Unklar‘ führt nie zu ‚keine Erklärung‘ und nie zu ‚freiwillig‘: Diese Ergebnisse setzen die Antworten voraus. -/
theorem erklaerung_unklar_nie_frei (v : Lage) :
    (ohneLohn v = .ohneLohnKeine → v.aufgefordert = .nein ∧ v.ansaessig = .ja ∧ v.bilanz = .nein ∧ v.kapital = .nein ∧ v.grund = .nein ∧
      v.lohn = .nein ∧ v.einkommenUeber = .nein) ∧
    (auswerten v pflichtBaum = .nichtAnsaessigKeine → v.aufgefordert = .nein ∧ v.ansaessig = .nein ∧ v.inlandUeber = .nein) ∧
    (auswerten v lohnBaum = .freiwillig → v.andere730 = .nein ∧ v.zweiBezuege = .nein ∧ v.zuUnrecht = .nein ∧ v.ersatzbezug = .nein ∧
      v.freibetragOderDirekt = .nein) := by
  have h : ∀ (u : Lage) (id text ja nein offen : String) (wert : Lage → Wertung) (nor url : String) (a b c : Baum Lage Blatt),
      auswerten u (weiche id text ja nein offen wert nor url a b c) =
        (match wert u with | .ja => auswerten u a | .nein => auswerten u b | .offen => auswerten u c) := by
    intro u id text ja nein offen wert nor url a b c
    simp only [weiche, auswerten]
    cases wert u <;> rfl
  obtain ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17⟩ := v
  refine ⟨?_, ?_, ?_⟩
  · simp only [ohneLohn, pflichtBaum, weitereBaum, jn, h, auswerten]
    cases a1 <;> cases a2 <;> (try simp) <;> cases a3 <;> cases a4 <;> (try simp) <;> cases a5 <;> (try simp) <;> cases a6 <;> (try simp) <;>
      cases a7 <;> (try simp) <;> cases a8 <;> (try simp)
  · simp only [pflichtBaum, jn, h, auswerten]
    cases a1 <;> cases a2 <;> (try simp) <;> cases a3 <;> (try simp) <;> cases a4 <;> (try simp)
  · simp only [lohnBaum, schwelle, jn, h, auswerten]
    cases a9 <;> cases a10 <;> cases a11 <;> (try simp) <;> cases a12 <;> cases a13 <;> cases a14 <;> (try simp)

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem erklaerung_jedes_blatt :
    [Blatt.aufgefordert, .jaAbgeben, .nichtAnsaessigKeine, .weiterEinkuenfte, .offen].all (pflichtBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.kapital, .grund, .zumLohn, .jaAbgeben, .ohneLohnKeine, .offen].all (weitereBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.selbstErklaeren, .veranlagt, .nurVeranlagt, .freiwillig, .offen].all (lohnBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.fristLaufend, .frist2021, .fristVorbei].all (antragBaum.alleBlaetter.contains ·) = true ∧
    [Blatt.antragslos, .zurueckziehen, .nichtsZuTun, .nachfrage].all (bescheidBaum.alleBlaetter.contains ·) = true := by
  decide +kernel

theorem erklaerung_offen_sichtbar : offeneGezeichnet Blatt.kasten [pflichtBaum, weitereBaum, lohnBaum, antragBaum, bescheidBaum] = true := by decide +kernel

theorem erklaerung_anfang :
    [pflichtDiagramm, weitereDiagramm, lohnDiagramm, antragDiagramm, bescheidDiagramm].map
      (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["aufgefordert"], ["kapital"], ["andere"], ["jahr"], ["antragslos"]] := by decide +kernel

theorem erklaerung_verlinkt :
    [pflichtDiagramm, weitereDiagramm, lohnDiagramm, antragDiagramm, bescheidDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem erklaerung_wohlgeformt : pflichtDiagramm.Wohlgeformt ∧ weitereDiagramm.Wohlgeformt ∧ lohnDiagramm.Wohlgeformt ∧
    antragDiagramm.Wohlgeformt ∧ bescheidDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.EStG.DiagrammSteuererklaerung
