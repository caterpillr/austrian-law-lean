import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.ASVG.PensionRehabilitation300
import AustrianLawLean.ASVG.Invaliditaetspension254
import AustrianLawLean.ASGG.Sozialklage67

/-!
# Entscheidungsbaum ‚Reha und Kur: Wer zahlt, habe ich einen Anspruch?‘

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 154a (`NOR40264346`), § 155 (`NOR40264347`), § 189
(`NOR40061177`), §§ 195 und 199 (Unfallversicherung, über `tools/saetze.py` gelesen), § 253e (`NOR40191772`), § 253f (`NOR40147040`), § 270b (`NOR40147042`), § 302 (`NOR40211783`), § 306 (`NOR40229981`), § 307d (`NOR40264358`).

Drei Bilder: (1) wer zahlt, gibt es einen Anspruch, (2) die Zuzahlung (§ 154a Abs 7, §§ 155 Abs 3, 302 Abs 4, 307d Abs 6 ASVG), (3) Übergangsgeld (§ 306 ASVG). Die Weichen
kommen aus `ASVG.RehaKur154a`, `ASVG.PensionRehabilitation300` und `ASVG.Invaliditaetspension254`.

## Befunde

* **Befund:** Die Kur ist nie ein Anspruch; die Zuzahlung je Verpflegstag beträgt 2027 11,57, 19,83 oder 28,11 Euro (`reha_anspruch_wie_modell`, `reha_zuzahlung_wie_modell`).

## Spannungen

Die 28-Tage-Grenze bei der Kur, siehe `ASVG.RehaKur154a`.

## Annahmen

* Gefragt ist eine Versicherung nach dem ASVG; Angehörige und Pensionsbezieher sind nur im Text der Seite berücksichtigt.

## Nicht modelliert

Die Richtlinien zur Befreiung von der Zuzahlung, Satzungen, Reisekosten, Rehabilitationsgeld und Umschulungsgeld im Einzelnen, Höhe des Übergangsgelds, Zuschüsse nach § 201.

Mutation (30. Dezember 2026, `-j 1`, nach der Nacharbeit): 116 gültige Mutanten, 85 getötet, 31 überlebt. Die Überlebenden sind vertauschte Verweisziele, Kastentexte (kein Satz hält sie fest)
und Testdaten der Proben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Reha und Kur als Entscheidungsbaum (§§ 154a, 155, 253e, 253f, 302, 306, 307d ASVG) | `reha_anspruch_wie_modell`, `reha_zuzahlung_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.DiagrammRehaKur

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open ASVG.RehaKur154a (zuzahlung zuzahlungTag kur reha zuzahlungspflichtigeTage)
open ASVG.PensionRehabilitation300 (uebergangsgeldDemGrunde abWoche27 zuzahlungProTag)
open ASVG.Invaliditaetspension254 (medizinischeRehabilitation beruflicheRehabilitation)
open ASGG.Sozialklage67 (klagefrist)

def lR (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.RehaKur154a (`AustrianLawLean.ASVG.RehaKur154a ++ n)
def lP (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.PensionRehabilitation300 (`AustrianLawLean.ASVG.PensionRehabilitation300 ++ n)
def lI (n : Lean.Name) : String := docs `AustrianLawLean.ASVG.Invaliditaetspension254 (`AustrianLawLean.ASVG.Invaliditaetspension254 ++ n)

/-! ## Erstes Bild: Wer zahlt, Anspruch? -/

structure LageA where
  /-- Geht es um eine Kur zur Erholung oder Gesundheitsvorsorge? -/
  kur : Wertung
  /-- Folge eines Arbeitsunfalls oder einer Berufskrankheit? -/
  unfall : Wertung
  /-- Bescheid über vorübergehende Invalidität oder Berufsunfähigkeit (mindestens sechs Monate)? -/
  bescheid : Wertung
  /-- Droht Invalidität oder Berufsunfähigkeit, sodass eine Umschulung nötig ist? -/
  droht : Wertung

inductive BlattA where
  | kur
  | unfall
  | medizinisch
  | beruflich
  | ermessen
  | offen
  deriving DecidableEq, Repr

def anspruchBaum : Baum LageA BlattA :=
  .fragen3 "kur" "Geht es um eine Kur zur Erholung oder\nVorsorge, nicht um Reha nach Krankheit?" LageA.kur "NOR40264347" (lR `kur)
    (.blatt .kur)
    (.fragen3 "unfall" "Folge eines Arbeitsunfalls oder einer\nBerufskrankheit?" LageA.unfall "NOR40061177" (lR `reha)
      (.blatt .unfall)
      (.fragen3 "besch" "Haben Sie einen Bescheid, dass Sie\nvorübergehend (mind. 6 Monate) invalid\noder berufsunfähig sind?" LageA.bescheid "NOR40147040" (lI `medizinischeRehabilitation)
        (.blatt .medizinisch)
        (.fragen3 "droht" "Brauchen Sie eine Umschulung, weil sonst\ndie Invaliditäts- oder Berufsunfähigkeits-\npension droht?" LageA.droht "NOR40191772" (lI `beruflicheRehabilitation)
          (.blatt .beruflich) (.blatt .ermessen) (.blatt .offen))
        (.blatt .offen))
      (.blatt .offen))
    (.blatt .offen)

def BlattA.kasten : BlattA → Kasten
  | .kur => ⟨"w-kur", "Kein Anspruch: Kasse oder PVA\nentscheiden nach Ermessen. Antrag\nmit ärztlicher Begründung; bei\nAblehnung neu begründet beantragen.", .ende, "NOR40264347", lR `kur⟩
  | .unfall => ⟨"w-unfall", "Die Unfallversicherung (AUVA) zahlt\nUnfallheilbehandlung und Reha. Dort\nbeantragen; Ablehnung: Bescheid\nverlangen, Klage binnen 4 Wochen\nab Zustellung.", .ende, "NOR40061177", lR `reha⟩
  | .medizinisch => ⟨"w-med", "Anspruch auf medizinische Reha der\nPVA, wenn sie notwendig und zweckmäßig\nist. Rehabilitationsgeld: siehe den\nBaum ‚Reha oder Pension?‘.", .ende, "NOR40147040", lI `medizinischeRehabilitation⟩
  | .beruflich => ⟨"w-ber", "Anspruch auf berufliche Reha, wenn die\nVoraussetzungen erfüllt sind. Antrag\nbei der PVA; Ablehnung: Klage binnen\n3 Monaten ab Zustellung des Bescheids.", .ende, "NOR40191772", lI `beruflicheRehabilitation⟩
  | .ermessen => ⟨"w-erm", "Kein Anspruch: Ermessen (Kasse nach\nBehandlung, PVA bei gesunkener\nArbeitskraft). Antrag mit ärztlicher\nBegründung; bei Ablehnung neu stellen.", .ende, "NOR40264346", lR `reha⟩
  | .offen => ⟨"w-offen", "Offen: Stellen Sie den Antrag bei\nder Pensions- oder Unfallversicherung\n(sie leitet ihn weiter).", .ende, "NOR40264346", lR `reha⟩

/-! ## Zweites Bild: Zuzahlung -/

inductive Einkommen where
  | stufe1
  | stufe2
  | stufe3
  deriving DecidableEq, Repr

def Einkommen.stelle : Einkommen → Fin 3
  | .stufe1 => 0
  | .stufe2 => 1
  | .stufe3 => 2

structure LageZ where
  /-- Gibt es nur einen Zuschuss, keine Unterbringung auf Rechnung des Trägers? -/
  zuschuss : Wertung
  /-- Besondere soziale Schutzbedürftigkeit? -/
  schutz : Wertung
  einkommen : Einkommen

inductive BlattZ where
  | keine
  | befreit
  | s1
  | s2
  | s3
  | offen
  deriving DecidableEq, Repr

abbrev einkommenFrage : Frage LageZ :=
  { id := "ein", text := "Wie viel verdienen Sie im Monat, oder wie\nhoch ist Ihre Pension? (2027 in Klammern)", zahl := 3,
    antwort := fun i => if i = 0 then "bis 1.889,77 €\n(1.932,95)" else if i = 1 then "bis 2.471,16 €\n(2.514,34)" else "darüber",
    wert := fun l => l.einkommen.stelle, nor := "NOR40264346", url := lR `zuzahlung }

def zuzahlungBaum : Baum LageZ BlattZ :=
  .fragen3 "zus" "Zahlt der Träger nur einen Zuschuss (Sie\nsuchen die Unterkunft selbst)?" LageZ.zuschuss "NOR40264347" (lR `zuzahlung)
    (.blatt .keine)
    (.fragen3 "schutz" "Sind Sie sozial besonders schutzbedürftig\n(geringes Einkommen)?" LageZ.schutz "NOR40264346" (lR `zuzahlung)
      (.blatt .befreit)
      (.frage einkommenFrage fun (i : Fin 3) => if i = 0 then .blatt .s1 else if i = 1 then .blatt .s2 else .blatt .s3)
      (.blatt .offen))
    (.blatt .offen)

def BlattZ.kasten : BlattZ → Kasten
  | .keine => ⟨"z-keine", "Keine Zuzahlung. Den Rest der Kosten\ntragen Sie selbst. Höhe des Zuschusses\nbeim Träger fragen.", .ende, "NOR40264347", lR `zuzahlung⟩
  | .befreit => ⟨"z-befreit", "Der Träger muss absehen oder\nherabsetzen (nach Richtlinien).\nVor Antritt schriftlich beantragen\nund Einkommen belegen.", .ende, "NOR40264346", lR `zuzahlung⟩
  | .s1 => ⟨"z-s1", "11,06 € je Tag (2027: 11,57 €), im\nVoraus. Höchstens 28 Tage je Jahr\n(bei Kur offen).", .ende, "NOR40264346", lR `zuzahlungTag⟩
  | .s2 => ⟨"z-s2", "18,96 € je Tag (2027: 19,83 €), im\nVoraus. Höchstens 28 Tage je Jahr\n(bei Kur offen).", .ende, "NOR40264346", lR `zuzahlungTag⟩
  | .s3 => ⟨"z-s3", "26,87 € je Tag (2027: 28,11 €), im\nVoraus. Höchstens 28 Tage je Jahr\n(bei Kur offen).", .ende, "NOR40264346", lR `zuzahlungTag⟩
  | .offen => ⟨"z-offen", "Offen: Fragen Sie vor Antritt den\nTräger nach Höhe und Befreiung.", .ende, "NOR40264346", lR `zuzahlung⟩

/-! ## Drittes Bild: Geld während der Reha -/

structure LageU where
  /-- Reha nach Arbeitsunfall oder Berufskrankheit (Unfallversicherung)? -/
  unfall : Wertung
  /-- Rehabilitationsgeld oder Umschulungsgeld? -/
  anderesGeld : Wertung
  /-- Eigenpension? -/
  pension : Wertung
  /-- Berufliche Ausbildung (Umschulung) der PVA? -/
  ausbildung : Wertung
  /-- Medizinische Maßnahme der PVA, ab der 27. Woche nach dem Beginn der Arbeitsunfähigkeit? -/
  woche27 : Wertung

inductive BlattU where
  | auva
  | anderes
  | pension
  | ausbildung
  | uebergang
  | vorher
  | offen
  deriving DecidableEq, Repr

def geldBaum : Baum LageU BlattU :=
  .fragen3 "unfall" "Reha nach Arbeitsunfall oder\nBerufskrankheit (AUVA)?" LageU.unfall "NOR40061177" (lR `reha)
    (.blatt .auva)
  (.fragen3 "anderes" "Bekommen Sie Rehabilitationsgeld oder\nUmschulungsgeld?" LageU.anderesGeld "NOR40229981" (lP `uebergangsgeldDemGrunde)
    (.blatt .anderes)
    (.fragen3 "pens" "Beziehen Sie schon eine Pension?" LageU.pension "NOR40229981" (lP `uebergangsgeldDemGrunde)
      (.blatt .pension)
      (.fragen3 "ausb" "Ist es eine berufliche Ausbildung der\nPensionsversicherung?" LageU.ausbildung "NOR40229981" (lP `uebergangsgeldDemGrunde)
        (.blatt .ausbildung)
        (.fragen3 "w27" "Medizinische Reha der PVA, und hat die\nArbeitsunfähigkeit vor mehr als\n26 Wochen begonnen?" LageU.woche27 "NOR40229981" (lP `abWoche27)
          (.blatt .uebergang) (.blatt .vorher) (.blatt .offen))
        (.blatt .offen))
      (.blatt .offen))
    (.blatt .offen))
    (.blatt .offen)

def BlattU.kasten : BlattU → Kasten
  | .auva => ⟨"u-auva", "AUVA: bei beruflicher Ausbildung\nÜbergangsgeld (§ 199, eine Pension wird\nangerechnet). Bei Anstalts- oder Kurpflege\nFamilien- oder Taggeld, mit Bedingungen\n(§ 195). Fragen Sie die AUVA.", .ende, "NOR40061177", lR `reha⟩
  | .anderes => ⟨"u-anderes", "Kein Übergangsgeld. Ihr Geld läuft\nweiter; melden Sie die Reha.", .ende, "NOR40229981", lP `uebergangsgeldDemGrunde⟩
  | .pension => ⟨"u-pension", "Kein Übergangsgeld für Pensionisten.", .ende, "NOR40229981", lP `uebergangsgeldDemGrunde⟩
  | .ausbildung => ⟨"u-ausb", "Übergangsgeld während der Ausbildung,\nmindestens in Höhe des Richtsatzes.\nAngerechnet: Erwerbseinkommen,\nWiedereingliederungsgeld, AlVG-Geld,\nAMS-Beihilfe.", .ende, "NOR40229981", lP `uebergangsgeldDemGrunde⟩
  | .uebergang => ⟨"u-ueber", "Übergangsgeld ab der 27. Woche,\nmindestens in Höhe des Richtsatzes.\nAngerechnet: Erwerbseinkommen,\nWiedereingliederungsgeld, AlVG-Geld,\nAMS-Beihilfe.", .ende, "NOR40229981", lP `abWoche27⟩
  | .vorher => ⟨"u-vorher", "Noch nicht oder gar nicht: nur bei\nReha der PVA, medizinisch erst ab der\n27. Woche. Sonst Lohnfortzahlung oder\nKrankengeld: Arbeitgeber, Kasse.", .ende, "NOR40229981", lP `abWoche27⟩
  | .offen => ⟨"u-offen", "Offen: Fragen Sie die Versicherung,\ndie die Reha bewilligt hat.", .ende, "NOR40229981", lP `uebergangsgeldDemGrunde⟩

def anspruchDiagramm : Diagramm :=
  zeichnen "Reha und Kur: Wer zahlt, habe ich einen Anspruch?\nFür Versicherte nach dem ASVG." BlattA.kasten anspruchBaum

def zuzahlungDiagramm : Diagramm :=
  zeichnen "Reha und Kur: Was zahle ich selbst?\nUnterbringung auf Rechnung der Kranken-\noder Pensionsversicherung. Unfallversicherung\n(AUVA): keine Zuzahlung nach diesen Regeln." BlattZ.kasten zuzahlungBaum

def geldDiagramm : Diagramm :=
  zeichnen "Reha: Welches Geld bekomme ich?" BlattU.kasten geldBaum

/-! ## Vergleich mit dem Modell -/

/-- **Satz:** Kur und medizinische Reha der Krankenkasse sind nie ein Anspruch; mit Bescheid über vorübergehende Invalidität von sechs Monaten besteht er. -/
theorem reha_anspruch_wie_modell :
    kur .ja = .offen ∧ kur .nein = .nein ∧ reha .ja = .offen ∧
    medizinischeRehabilitation ⟨2027, 1, 4⟩ true 6 .ja .ja = .ja ∧ medizinischeRehabilitation ⟨2027, 1, 4⟩ false 6 .ja .ja = .nein ∧
    beruflicheRehabilitation ⟨1980, 1, 1⟩ .ja .nein false = .ja ∧
    auswerten ⟨.ja, .nein, .nein, .nein⟩ anspruchBaum = .kur ∧ auswerten ⟨.nein, .ja, .nein, .nein⟩ anspruchBaum = .unfall ∧
    auswerten ⟨.nein, .nein, .ja, .nein⟩ anspruchBaum = .medizinisch ∧ auswerten ⟨.nein, .nein, .nein, .ja⟩ anspruchBaum = .beruflich ∧
    auswerten ⟨.nein, .nein, .nein, .nein⟩ anspruchBaum = .ermessen := by
  decide +kernel

/-- **Satz:** Die Stufen und Beträge 2026 und 2027 stimmen mit dem Modell; ohne Unterbringung auf Rechnung keine Zuzahlung; bei Schutzbedürftigkeit rechnet das Modell nicht. -/
theorem reha_zuzahlung_wie_modell :
    zuzahlung 2026 188977 true false = some 1106 ∧ zuzahlung 2026 188978 true false = some 1896 ∧ zuzahlung 2026 247116 true false = some 1896 ∧
    zuzahlung 2026 247117 true false = some 2687 ∧ zuzahlung 2027 193295 true false = some 1157 ∧ zuzahlung 2027 193296 true false = some 1983 ∧
    zuzahlung 2027 251434 true false = some 1983 ∧ zuzahlung 2027 251435 true false = some 2811 ∧ zuzahlung 2027 193295 false false = some 0 ∧
    zuzahlung 2027 193295 true true = none ∧ zuzahlungspflichtigeTage 0 35 = 28 ∧ zuzahlungProTag 2027 150000 false = some 1157 ∧
    auswerten ⟨.ja, .nein, .stufe1⟩ zuzahlungBaum = .keine ∧ auswerten ⟨.nein, .ja, .stufe1⟩ zuzahlungBaum = .befreit ∧
    auswerten ⟨.nein, .nein, .stufe1⟩ zuzahlungBaum = .s1 ∧ auswerten ⟨.nein, .nein, .stufe2⟩ zuzahlungBaum = .s2 ∧
    auswerten ⟨.nein, .nein, .stufe3⟩ zuzahlungBaum = .s3 := by
  decide +kernel

/-- **Satz:** Die Klagefrist in den Kästen zur Unfallversicherung (4 Wochen) und zur beruflichen Reha der PVA (3 Monate) ist die des Modells. -/
theorem reha_klagefrist_wie_modell : klagefrist .sonstige = .wochen 4 ∧ klagefrist .pension = .monate 3 := by decide +kernel

/-- **Satz:** Kein Übergangsgeld mit Rehabilitations- oder Umschulungsgeld oder als Pensionist; bei medizinischer Reha erst ab der 27. Woche. -/
theorem reha_geld_wie_modell :
    uebergangsgeldDemGrunde .medizinisch true false false = .nein ∧ uebergangsgeldDemGrunde .ausbildung false true false = .nein ∧
    uebergangsgeldDemGrunde .medizinisch false false true = .nein ∧ uebergangsgeldDemGrunde .ausbildung false false false = .ja ∧
    abWoche27 ⟨2027, 1, 4⟩ ⟨2027, 7, 4⟩ = .nein ∧ abWoche27 ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = .ja ∧
    auswerten ⟨.ja, .nein, .ja, .nein, .nein⟩ geldBaum = .auva ∧ auswerten ⟨.nein, .ja, .nein, .nein, .nein⟩ geldBaum = .anderes ∧
    auswerten ⟨.nein, .nein, .ja, .nein, .nein⟩ geldBaum = .pension ∧ auswerten ⟨.nein, .nein, .nein, .ja, .nein⟩ geldBaum = .ausbildung ∧
    auswerten ⟨.nein, .nein, .nein, .nein, .ja⟩ geldBaum = .uebergang ∧ auswerten ⟨.nein, .nein, .nein, .nein, .nein⟩ geldBaum = .vorher := by
  decide +kernel

theorem rehakur_offen_sichtbar : offeneGezeichnet BlattA.kasten [anspruchBaum] = true ∧ offeneGezeichnet BlattZ.kasten [zuzahlungBaum] = true ∧ offeneGezeichnet BlattU.kasten [geldBaum] = true := by decide +kernel

theorem rehakur_verlinkt : alleKnotenVerlinkt anspruchDiagramm = true ∧ alleKnotenVerlinkt zuzahlungDiagramm = true ∧ alleKnotenVerlinkt geldDiagramm = true := by decide +kernel

theorem rehakur_wohlgeformt : anspruchDiagramm.Wohlgeformt ∧ zuzahlungDiagramm.Wohlgeformt ∧ geldDiagramm.Wohlgeformt := by decide +kernel

/-- **Satz:** Von jedem Kasten führt zu jeder Antwort höchstens ein Pfeil. -/
theorem rehakur_pfeile_eindeutig :
    (anspruchDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (zuzahlungDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup ∧ (geldDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung).Nodup := by
  decide +kernel

/-! ## Festgehaltene Pfade -/

def werte : List Wertung := [.ja, .nein, .offen]

def probenA : List LageA := werte.flatMap fun w =>
  [⟨w, .nein, .nein, .nein⟩, ⟨.nein, w, .nein, .nein⟩, ⟨.nein, .nein, w, .nein⟩, ⟨.nein, .nein, .nein, w⟩]

def probenZ : List LageZ := werte.flatMap (fun w => [⟨w, .nein, .stufe1⟩, ⟨.nein, w, .stufe2⟩]) ++
  [⟨.nein, .nein, .stufe1⟩, ⟨.nein, .nein, .stufe2⟩, ⟨.nein, .nein, .stufe3⟩]

def probenU : List LageU := werte.flatMap fun w =>
  [⟨w, .nein, .nein, .nein, .nein⟩, ⟨.nein, w, .nein, .nein, .nein⟩, ⟨.nein, .nein, w, .nein, .nein⟩, ⟨.nein, .nein, .nein, w, .nein⟩, ⟨.nein, .nein, .nein, .nein, w⟩]

/-- **Satz:** Jede Probe endet in dem hier genannten Kasten. -/
theorem rehakur_proben :
    (probenA.map fun l => auswerten l anspruchBaum) = [.kur, .unfall, .medizinisch, .beruflich, .ermessen, .ermessen, .ermessen, .ermessen, .offen, .offen, .offen, .offen] ∧
    (probenZ.map fun l => auswerten l zuzahlungBaum) = [.keine, .befreit, .s1, .s2, .offen, .offen, .s1, .s2, .s3] ∧
    (probenU.map fun l => auswerten l geldBaum) = [.auva, .anderes, .pension, .ausbildung, .uebergang, .vorher, .vorher, .vorher, .vorher, .vorher, .offen, .offen, .offen, .offen, .offen] := by
  decide +kernel

/-- **Satz:** Die Pfeile der Bilder, je Ausgang, Antwort und Ziel. -/
theorem rehakur_kanten :
    (anspruchDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["kur|ja|w-kur", "kur|nein|unfall", "unfall|ja|w-unfall", "unfall|nein|besch", "besch|ja|w-med", "besch|nein|droht", "droht|ja|w-ber", "droht|nein|w-erm", "droht|unklar|w-offen", "besch|unklar|w-offen", "unfall|unklar|w-offen", "kur|unklar|w-offen"] ∧
    (zuzahlungDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["zus|ja|z-keine", "zus|nein|schutz", "schutz|ja|z-befreit", "schutz|nein|ein", "ein|bis 1.889,77 €\n(1.932,95)|z-s1", "ein|bis 2.471,16 €\n(2.514,34)|z-s2", "ein|darüber|z-s3", "schutz|unklar|z-offen", "zus|unklar|z-offen"] ∧
    (geldDiagramm.kanten.map fun k => k.von ++ "|" ++ k.beschriftung ++ "|" ++ k.nach) = ["unfall|ja|u-auva", "unfall|nein|anderes", "anderes|ja|u-anderes", "anderes|nein|pens", "pens|ja|u-pension", "pens|nein|ausb", "ausb|ja|u-ausb", "ausb|nein|w27", "w27|ja|u-ueber", "w27|nein|u-vorher", "w27|unklar|u-offen", "ausb|unklar|u-offen", "pens|unklar|u-offen", "anderes|unklar|u-offen", "unfall|unklar|u-offen"] := by
  decide +kernel

end AustrianLawLean.ASVG.DiagrammRehaKur
