import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.UStG.Kleinunternehmer
import AustrianLawLean.UStG.Vorsteuer
import AustrianLawLean.UStG.Handelsfaelle

/-!
# Entscheidungsbaum ‚Kleinunternehmer: Muss ich Umsatzsteuer verrechnen?‘

Fünf Bilder: (1) Befreiung nach § 6 Abs 1 Z 27 (Grenze 55 000 Euro, Toleranz), (2) Umsatzsteuer auf einer eigenen Rechnung (§ 11 Abs 12), (3) Leistungen aus dem Ausland und Bauleistungen (§ 19),
(4) Waren aus anderen Mitgliedstaaten (Art 1 Abs 4 bis 6), (5) Verzicht und Widerruf (§ 6 Abs 3). Fassung: RIS, Stand 30. Dezember 2026: § 6 (`NOR40273856`), § 11 (`NOR40273699`), § 19 (`NOR40273700`),
§ 21 (`NOR40265464`), Art 1 (`NOR40254357`). Am 1. Jänner 2027 sind §§ 6, 11 und 19 sowie Art 1 unverändert; § 21 ändert sich (`NOR40273701`) nur bei Zustellungen im Erstattungsverfahren.

## Befunde

* **Befund:** Befreit heißt nicht frei von jeder Umsatzsteuer: Für Dienstleistungen aus dem Ausland an ein Unternehmen und bei bestimmten Bauleistungen und Waren aus der EU schuldet man sie selbst (`bezug_wie_modell`, `waren_wie_modell`).
* **Befund:** Die 10 % Toleranz gilt nur im laufenden Jahr; im nächsten Jahr ist die Befreiung weg (`befreit_wie_modell`).

## Zweifel

* **Rechnung an Private mit Umsatzsteuer:** § 11 Abs 12 spricht von Leistungen an Unternehmer. Ob bei Privatkunden trotzdem etwas geschuldet wird, sagt der Wortlaut nicht; das Bild endet bei ‚Offen‘.
* **Verzicht:** Ob er sich lohnt, hängt von Kundschaft und Einkäufen ab und bleibt offen.
* **Steuer selbst schulden:** Ob eine einzelne Leistung eine sonstige Leistung, Werklieferung oder Bauleistung ist, ist Eingabe.

## Nicht modelliert

* Unternehmen in anderen Mitgliedstaaten, Einkommensteuer, Buchführung, Aufzeichnungspflichten, Voranmeldung (Verordnung), Vorsteuerberichtigung beim Wechsel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Kleinunternehmerbefreiung als Entscheidungsbaum | `befreit_wie_modell`, `bezug_wie_modell`, `waren_wie_modell`, `verzicht_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.UStG.DiagrammKleinunternehmer

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum

def linkK (n : Lean.Name) : String := docs `AustrianLawLean.UStG.Kleinunternehmer (`AustrianLawLean.UStG.Kleinunternehmer ++ n)
def linkR (n : Lean.Name) : String := docs `AustrianLawLean.UStG.Rechnung (`AustrianLawLean.UStG.Rechnung ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.UStG.Vorsteuer (`AustrianLawLean.UStG.Vorsteuer ++ n)
def linkH (n : Lean.Name) : String := docs `AustrianLawLean.UStG.Handelsfaelle (`AustrianLawLean.UStG.Handelsfaelle ++ n)

inductive Blatt where
  | kein
  | offen
  | befreit
  | befreitBisEnde
  | steuer
  | steuerAbJetzt
  /- Bild 2 -/
  | rechnungOk
  | schuldetRechnung
  | privatOffen
  /- Bild 3 -/
  | bezugKein
  | bezugSelbst
  /- Bild 4 -/
  | warenKein
  | warenSelbst
  | warenSonder
  /- Bild 5 -/
  | gebunden
  | widerruf
  | zuSpaet
  | verzichtMoeglich
  deriving DecidableEq, Repr

/-! ## Bild 1: Muss ich Umsatzsteuer verrechnen? -/

structure Lage1 where
  unternehmer : Wertung
  inland : Wertung
  verzicht : Wertung
  vorjahrUeber : Wertung
  bis55 : Wertung
  bis605 : Wertung

def bild1 : Baum Lage1 Blatt :=
  .fragen2 "unternehmer" "Verkaufen Sie selbstständig\nund immer wieder etwas\ngegen Geld?" Lage1.unternehmer "NOR40273856" (linkK `lage) .offen
    (.fragen2 "inland" "Betreiben Sie Ihr\nUnternehmen in Österreich?" Lage1.inland "NOR40273856" (linkK `lage) .offen
      (.fragen2 "verzicht" "Haben Sie auf die\nBefreiung verzichtet?" Lage1.verzicht "NOR40273856" (linkK `gebunden) .offen
        (.blatt .steuer)
        (.fragen2 "vorjahr" "Voriges Jahr mehr als\n55 000 Euro Umsatz?\n(Neu gegründet: nein)" Lage1.vorjahrUeber "NOR40273856" (linkK `lage) .offen
          (.blatt .steuer)
          (.fragen2 "bis55" "Heuer, samt diesem Auftrag,\nhöchstens 55 000 Euro?" Lage1.bis55 "NOR40273856" (linkK `lage) .offen
            (.blatt .befreit)
            (.fragen2 "bis605" "Höchstens 60 500 Euro\n(10 % darüber)?" Lage1.bis605 "NOR40273856" (linkK `lage) .offen
              (.blatt .befreitBisEnde) (.blatt .steuerAbJetzt)))))
      (.blatt .offen))
    (.blatt .kein)

/-! ## Bild 2: Steht Umsatzsteuer auf Ihrer Rechnung? -/

structure Lage2 where
  ausgewiesen : Wertung
  anUnternehmen : Wertung

def bild2 : Baum Lage2 Blatt :=
  .fragen3 "ausgewiesen" "Steht auf Ihrer Rechnung\neine Umsatzsteuer, obwohl\nSie befreit sind?" Lage2.ausgewiesen "NOR40273699" (linkR `schuldetAufGrundRechnung)
    (.fragen2 "anU" "Ging die Rechnung an ein\nUnternehmen?" Lage2.anUnternehmen "NOR40273699" (linkR `schuldetAufGrundRechnung) .offen
      (.blatt .schuldetRechnung) (.blatt .privatOffen))
    (.blatt .rechnungOk) (.blatt .offen)

/-! ## Bild 3: Leistungen aus dem Ausland, Bauleistungen -/

structure Lage3 where
  /-- Dienstleistung oder Werklieferung eines Unternehmens ohne Sitz und Betriebsstätte in Österreich. -/
  ausAusland : Wertung
  /-- Bauleistung bezogen, die man selbst üblicherweise erbringt oder mit der man beauftragt ist. -/
  bau : Wertung

def bild3 : Baum Lage3 Blatt :=
  .fragen3 "ausland" "Dienstleistung von einer\nFirma ohne Sitz hier\n(Werbung, Software, Cloud)?" Lage3.ausAusland "NOR40273700" (linkV `steuerschuldner)
    (.blatt .bezugSelbst)
    (.fragen2 "bau" "Bauleistung bezogen, und\nbauen Sie selbst (oder sind\nmit dem Bau beauftragt)?" Lage3.bau "NOR40273700" (linkV `steuerschuldner) .offen
      (.blatt .bezugSelbst) (.blatt .bezugKein)) (.blatt .offen)

/-! ## Bild 4: Waren aus anderen EU-Staaten -/

structure Lage4 where
  /-- Neues Fahrzeug oder verbrauchsteuerpflichtige Ware (Alkohol, Tabak, Energie). -/
  sonderware : Wertung
  /-- Auf die Erwerbsschwelle verzichtet (auch durch Verwendung der UID). -/
  verzichtet : Wertung
  ueber11000 : Wertung

def bild4 : Baum Lage4 Blatt :=
  .fragen3 "sonder" "Neues Fahrzeug, Alkohol,\nTabak oder Energie aus\neinem EU-Staat?" Lage4.sonderware "NOR40254357" (linkH `unterErwerbsschwelle)
    (.blatt .warenSonder)
    (.fragen2 "uid" "Mit UID-Nummer gekauft\noder auf die Schwelle\nverzichtet?" Lage4.verzichtet "NOR40254357" (linkH `unterErwerbsschwelle) .offen
      (.blatt .warenSelbst)
      (.fragen2 "elf" "EU-Einkäufe voriges Jahr\noder heuer (samt diesem)\nüber 11 000 Euro?" Lage4.ueber11000 "NOR40254357" (linkH `unterErwerbsschwelle) .offen
        (.blatt .warenSelbst) (.blatt .warenKein))) (.blatt .offen)

/-! ## Bild 5: Verzichten oder widerrufen -/

structure Lage5 where
  schonVerzichtet : Wertung
  fuenfJahreUm : Wertung
  bescheidRechtskraeftig : Wertung

def bild5 : Baum Lage5 Blatt :=
  .fragen3 "schon" "Haben Sie schon auf die\nBefreiung verzichtet?" Lage5.schonVerzichtet "NOR40273856" (linkK `gebunden)
    (.fragen2 "um" "Sind schon fünf volle\nKalenderjahre vergangen?" Lage5.fuenfJahreUm "NOR40273856" (linkK `widerrufMoeglich) .offen
      (.blatt .widerruf) (.blatt .gebunden))
    (.fragen2 "rk" "Ist der Umsatzsteuerbescheid\nfür das Jahr schon\nrechtskräftig?" Lage5.bescheidRechtskraeftig "NOR40273856" (linkK `gebunden) .offen
      (.blatt .zuSpaet) (.blatt .verzichtMoeglich)) (.blatt .offen)

def Blatt.kasten : Blatt → Kasten
  | .kein => ⟨"kein", "Keine Umsatzsteuer als\nUnternehmer. Auf Rechnungen\nnie eine Umsatzsteuer\nausweisen.", .ende, "NOR40273699", linkR `schuldetAufGrundRechnung⟩
  | .offen => ⟨"offen", "Offen: Beim Finanzamt oder\nder Steuerberatung fragen,\nbevor Sie abrechnen.", .ende, "NOR40273856", linkK `lage⟩
  | .befreit => ⟨"befreit", "Keine Umsatzsteuer\nverrechnen und keine\nVorsteuer abziehen.\nWeiter mit Bild 3 und 4.", .ende, "NOR40273856", linkK `befreit⟩
  | .befreitBisEnde => ⟨"befreit-ende", "Heuer noch befreit, ab\ndem 1. Jänner nicht mehr.\nUmstellung vorbereiten.", .ende, "NOR40273856", linkK `lage⟩
  | .steuer => ⟨"steuer", "Umsatzsteuer verrechnen.\nVorsteuer ist möglich.", .ende, "NOR40273856", linkK `vorsteuerabzug⟩
  | .steuerAbJetzt => ⟨"ab-jetzt", "Ab diesem Auftrag\nUmsatzsteuer verrechnen.\nFrühere bleiben befreit.", .ende, "NOR40273856", linkK `lage⟩
  | .rechnungOk => ⟨"rechnung-ok", "Passt. Auf der Rechnung auf\ndie Befreiung für Klein-\nunternehmer hinweisen.", .ende, "NOR40273699", linkR `schuldetAufGrundRechnung⟩
  | .schuldetRechnung => ⟨"schuldet", "Sie schulden den Betrag.\nRechnung beim Kunden\nberichtigen.", .ende, "NOR40273699", linkR `schuldetAufGrundRechnung⟩
  | .privatOffen => ⟨"privat", "Offen: Rechnung berichtigen\nund beim Finanzamt fragen.", .ende, "NOR40273699", linkR `schuldetAufGrundRechnung⟩
  | .bezugKein => ⟨"bezug-kein", "Dafür schulden Sie keine\nSteuer selbst.", .ende, "NOR40273700", linkV `steuerschuldner⟩
  | .bezugSelbst => ⟨"bezug-selbst", "Für diese Leistung schulden\nSie die Umsatzsteuer selbst,\nauch als Kleinunternehmer.\nDem Finanzamt melden.", .ende, "NOR40273700", linkV `steuerschuldner⟩
  | .warenKein => ⟨"waren-kein", "Keine Erwerbsteuer für\ndiese Ware.", .ende, "NOR40254357", linkH `unterErwerbsschwelle⟩
  | .warenSelbst => ⟨"waren-selbst", "Erwerbsteuer in Österreich\nzahlen und dem Finanzamt\nmelden.", .ende, "NOR40254357", linkH `unterErwerbsschwelle⟩
  | .warenSonder => ⟨"waren-sonder", "Offen: Sonderregeln,\nmeist Steuer in Österreich.\nBeim Finanzamt fragen.", .ende, "NOR40254357", linkH `unterErwerbsschwelle⟩
  | .gebunden => ⟨"gebunden", "Noch gebunden: Umsatzsteuer\nverrechnen.", .ende, "NOR40273856", linkK `gebunden⟩
  | .widerruf => ⟨"widerruf", "Widerruf möglich: ab einem\n1. Jänner, erklärt bis\n31. Jänner dieses Jahres.", .ende, "NOR40273856", linkK `widerrufMoeglich⟩
  | .zuSpaet => ⟨"zu-spaet", "Für dieses Jahr zu spät.\nVerzicht für ein späteres\nJahr möglich.", .ende, "NOR40273856", linkK `gebunden⟩
  | .verzichtMoeglich => ⟨"verzicht", "Verzicht schriftlich ans\nFinanzamt. Gilt ab 1. Jänner\ndes Jahres, bindet 5 Jahre.\nVorher rechnen.", .ende, "NOR40273856", linkK `gebunden⟩

def diagramm1 : Diagramm :=
  zeichnen "Umsatzsteuer verrechnen? (Bild 1 von 5)\nUnsicher? Vor der Rechnung fragen." Blatt.kasten bild1

def diagramm2 : Diagramm :=
  zeichnen "Steuer auf der Rechnung? (Bild 2 von 5)\nUnsicher? Beim Finanzamt fragen." Blatt.kasten bild2

def diagramm3 : Diagramm :=
  zeichnen "Leistungen bezogen (Bild 3 von 5)\nJede Leistung einzeln prüfen." Blatt.kasten bild3

def diagramm4 : Diagramm :=
  zeichnen "Waren aus der EU (Bild 4 von 5)\nJeden Einkauf einzeln prüfen." Blatt.kasten bild4

def diagramm5 : Diagramm :=
  zeichnen "Verzichten oder widerrufen (Bild 5 von 5)\nUnsicher? Nicht erklären, fragen." Blatt.kasten bild5

/-! ## Vergleich mit dem Modell -/

def lage1 (verzicht vorjahr bis55 bis605 : Bool) : Lage1 :=
  ⟨.ja, .ja, .ofBool verzicht, .ofBool vorjahr, .ofBool bis55, .ofBool bis605⟩

/-- Der Vorjahresumsatz in Cent zum Ja oder Nein. -/
def vorjahrZu (ueber : Bool) : Nat := if ueber then 5500001 else 5500000

/-- Der laufende Umsatz in Cent an den Grenzen. -/
def laufendZu (bis55 bis605 : Bool) : Nat := if bis55 then 5500000 else if bis605 then 6050000 else 6050001

def modell1 (verzicht vorjahr bis55 bis605 : Bool) : Kleinunternehmer.Lage :=
  Kleinunternehmer.lage true verzicht (vorjahrZu vorjahr) (laufendZu bis55 bis605)

/-- Welches Ergebnis des Modells zu welchem Kasten gehört. -/
def passt1 (b : Blatt) (l : Kleinunternehmer.Lage) : Bool :=
  match b, l with
  | .befreit, .befreit => true
  | .befreitBisEnde, .befreitBisJahresende => true
  | .steuer, .steuerpflichtigWegenVorjahr => true
  | .steuer, .steuerpflichtigWegenVerzicht => true
  -- Nach dem Verzicht fragt das Bild die Grenzen nicht mehr; auch über ihnen ist Umsatzsteuer zu verrechnen.
  | .steuer, .steuerpflichtigAbUeberschreiten => true
  | .steuerAbJetzt, .steuerpflichtigAbUeberschreiten => true
  | _, _ => false

/-- **Satz:** Bild 1 führt für jede Kombination der Antworten zum Ergebnis, das § 6 Abs 1 Z 27 und Abs 3 im Modell an den Grenzen geben. -/
theorem befreit_wie_modell : ∀ verzicht vorjahr bis55 bis605 : Bool,
    passt1 (auswerten (lage1 verzicht vorjahr bis55 bis605) bild1) (modell1 verzicht vorjahr bis55 bis605) = true := by
  decide +kernel

/-- **Satz:** Wer die Befreiung zeigt, hat nach dem Modell auch keinen Vorsteuerabzug. -/
theorem befreit_ohne_vorsteuer : ∀ verzicht vorjahr bis55 bis605 : Bool,
    (auswerten (lage1 verzicht vorjahr bis55 bis605) bild1 = .befreit ∨ auswerten (lage1 verzicht vorjahr bis55 bis605) bild1 = .befreitBisEnde) →
      Kleinunternehmer.vorsteuerabzug (modell1 verzicht vorjahr bis55 bis605) = some false := by
  decide +kernel

/-- **Satz:** Wer auf der Rechnung Steuer ausweist, die er nicht schuldet, schuldet nach dem Modell den Betrag, bis er berichtigt; an ein Unternehmen sagt das Bild genau das. -/
theorem rechnung_wie_modell :
    auswerten ⟨.ja, .ja⟩ bild2 = .schuldetRechnung ∧ Rechnung.schuldetAufGrundRechnung 2000 0 false = 2000 ∧
    Rechnung.schuldetAufGrundRechnung 2000 0 true = 0 ∧
    auswerten ⟨.ja, .nein⟩ bild2 = .privatOffen ∧ auswerten ⟨.nein, .ja⟩ bild2 = .rechnungOk := by
  decide +kernel

def lage3 (ausland bau : Bool) : Lage3 := ⟨.ofBool ausland, .ofBool bau⟩

def leistungZu (ausland bau : Bool) : Vorsteuer.Leistungsart :=
  { sonstigeOderWerk := ausland, leistenderAusland := ausland, empfaengerUnternehmer := true, bauleistung := bau, empfaengerUeblichBau := bau }

/-- **Satz:** Bild 3 sagt ‚selbst schulden‘ genau dann, wenn der Leistungsempfänger nach § 19 Abs 1 und 1a im Modell die Steuer schuldet. -/
theorem bezug_wie_modell : ∀ ausland bau : Bool,
    auswerten (lage3 ausland bau) bild3 = .bezugSelbst ↔ Vorsteuer.steuerschuldner (leistungZu ausland bau) = .empfaenger := by
  decide +kernel

def lage4 (sonder verzicht ueber : Bool) : Lage4 := ⟨.ofBool sonder, .ofBool verzicht, .ofBool ueber⟩

/-- **Satz:** Bild 4 sagt ‚keine Erwerbsteuer‘ genau dann, wenn der Erwerb nach dem Modell unter der Erwerbsschwelle liegt (Schwellenwerber: Kleinunternehmer mit nur befreiten Umsätzen). -/
theorem waren_wie_modell : ∀ sonder verzicht ueber : Bool,
    auswerten (lage4 sonder verzicht ueber) bild4 = .warenKein ↔
      Handelsfaelle.unterErwerbsschwelle true verzicht sonder 0 0 (if ueber then 1100001 else 1100000) = true := by
  decide +kernel

def lage5 (schon um rk : Bool) : Lage5 := ⟨.ofBool schon, .ofBool um, .ofBool rk⟩

/-- **Satz:** Bild 5 folgt der Bindefrist: Verzicht ab 2027, im Jahr 2031 noch gebunden, ab 2032 widerrufbar. -/
theorem verzicht_wie_modell : ∀ rk : Bool,
    auswerten (lage5 true false rk) bild5 = .gebunden ∧ Kleinunternehmer.gebunden 2027 2031 = true ∧ Kleinunternehmer.widerrufMoeglich 2027 2031 = false ∧
    auswerten (lage5 true true rk) bild5 = .widerruf ∧ Kleinunternehmer.gebunden 2027 2032 = false ∧ Kleinunternehmer.widerrufMoeglich 2027 2032 = true := by
  decide +kernel

/-! ## Alle Ergebnisse, Form -/

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem klein_jedes_blatt :
    [⟨.nein, .ja, .nein, .nein, .ja, .nein⟩, ⟨.offen, .ja, .nein, .nein, .ja, .nein⟩, lage1 false false true false, lage1 false false false true,
      lage1 true false true false, lage1 false false false false].map (auswerten · bild1) = [.kein, .offen, .befreit, .befreitBisEnde, .steuer, .steuerAbJetzt] ∧
    [(⟨.nein, .ja⟩ : Lage2), ⟨.ja, .ja⟩, ⟨.ja, .nein⟩].map (auswerten · bild2) = [.rechnungOk, .schuldetRechnung, .privatOffen] ∧
    [lage3 false false, lage3 true false].map (auswerten · bild3) = [.bezugKein, .bezugSelbst] ∧
    [lage4 false false false, lage4 false true false, lage4 true false false].map (auswerten · bild4) = [.warenKein, .warenSelbst, .warenSonder] ∧
    [lage5 true false false, lage5 true true false, lage5 false false true, lage5 false false false].map (auswerten · bild5) =
      [.gebunden, .widerruf, .zuSpaet, .verzichtMoeglich] := by
  decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem klein_offen_sichtbar : offeneGezeichnet Blatt.kasten [bild1] = true ∧ offeneGezeichnet Blatt.kasten [bild2] = true ∧ offeneGezeichnet Blatt.kasten [bild3] = true ∧
    offeneGezeichnet Blatt.kasten [bild4] = true ∧ offeneGezeichnet Blatt.kasten [bild5] = true := by
  decide +kernel

/-- **Satz:** Die Bilder beginnen bei der ersten Frage. -/
theorem klein_anfang :
    [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["unternehmer"], ["ausgewiesen"], ["ausland"], ["sonder"], ["schon"]] := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem klein_verlinkt : [diagramm1, diagramm2, diagramm3, diagramm4, diagramm5].all alleKnotenVerlinkt = true := by
  decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem klein_wohlgeformt : diagramm1.Wohlgeformt ∧ diagramm2.Wohlgeformt ∧ diagramm3.Wohlgeformt ∧ diagramm4.Wohlgeformt ∧ diagramm5.Wohlgeformt := by decide +kernel

end AustrianLawLean.UStG.DiagrammKleinunternehmer
