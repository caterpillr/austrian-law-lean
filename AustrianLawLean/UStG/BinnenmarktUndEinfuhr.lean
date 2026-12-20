import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UStG.Veranlagung

/-! # EU-Erwerb, Lieferung und Einfuhrumsatzsteuer

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 Art 19 (NOR40044041).

Art 19 Abs 2 Z 1 (Auszug): „für den innergemeinschaftlichen Erwerb im Sinne des Art. 1 Abs. 1 bis 6 mit Ausstellung der Rechnung, spätestens jedoch am 15. Tag des dem Erwerb folgenden Kalendermonates;“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* UStG 1994 Art 1 (NOR40254357)
* UStG 1994 Art 3 (NOR40273706)
* UStG 1994 Art 6 (NOR40263812)
* UStG 1994 Art 7 (NOR40219087)
* UStG 1994 Art 12 (NOR40263813)
* UStG 1994 Art 21 (NOR40278432)
* UStG 1994 § 12 (NOR40263528)
* UStG 1994 § 20 (NOR40218715)
* UStG 1994 § 26 (NOR40254355)
* UStG 1994 § 28 (NOR40279898)
* BAO § 108 (NOR12043881)
* BAO § 210 (NOR40013957)
* NachweisVO ig Lieferung § 2 (NOR12055211)
* NachweisVO ig Lieferung § 5 (NOR12055214)
* NachweisVO ig Lieferung § 6 (NOR12055215)
* NachweisVO ig Lieferung § 9 (NOR40118649)

## Rechtsprechung

§ 28 Abs. 70 UStG ist doppelt vergeben. Hier gilt der Verweis auf BGBl. I Nr. 62/2026, Art. 31. ErläutRV 523 BlgNR XXVIII. GP klären den Übergang zwischen Einfuhr und Schuldentstehung nicht. Keine abschließende Entscheidung belegt.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004929/art19/abs1/satz1: Nur die Zeitregel für bereits qualifizierte Erwerbe. Steuerschuldner und andere Vorgänge sind getrennt zu prüfen.
@nicht-modelliert 10004929/art19/abs1/z1: Nur die Zeitregel für bereits qualifizierte Erwerbe. Steuerschuldner und andere Vorgänge sind getrennt zu prüfen.
@nicht-modelliert 10004929/art19/abs1/z2: Nur die Zeitregel für bereits qualifizierte Erwerbe. Steuerschuldner und andere Vorgänge sind getrennt zu prüfen.
@nicht-modelliert 10004929/art19/abs2/satz1: Nur die Zeitregel für bereits qualifizierte Erwerbe. Steuerschuldner und andere Vorgänge sind getrennt zu prüfen.
@nicht-modelliert 10004929/art19/abs2/z2: Nur die Zeitregel für bereits qualifizierte Erwerbe. Steuerschuldner und andere Vorgänge sind getrennt zu prüfen.
@nicht-modelliert 10004929/art19/abs2/z3: Nur die Zeitregel für bereits qualifizierte Erwerbe. Steuerschuldner und andere Vorgänge sind getrennt zu prüfen.

## Befunde

* **Annahme** (`berichtigung`) — Art. 21 Binnenmarkt und BAO § 108. Nur Monatsmeldungen. Bei Kenntnis am 6. Dezember 2027 verschiebt der dynamische Feiertagskalender das Fristende auf 7. Jänner 2028.
* **Modellgrenze** (`nominellKonto`) — Die Quartalsbeispiele betreffen EUSt. Die nominelle Berechnung ist auch in konto enthalten. Ein allgemeiner Gleichheitsbeweis zwischen beiden fehlt.
* **Modellgrenze** (`steuertag`) — Art. 19 Binnenmarkt. Ein Beleg vor dem Erwerb liefert keinen festgelegten Steuertag. Die weitere Einordnung des Belegs bleibt offen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wortlautfrage** (`konto`) — UStG § 26 Abs. 3 und § 28 Abs. 70. Bei Einfuhr am 20. Dezember 2026 und Schuldentstehung am 10. Jänner 2027 mit einschlägigem Sperrbescheid ist der maßgebliche Übergangsstichtag zu klären. Die beiden Anknüpfungen werden als offener Übergang ausgewiesen.

## Nicht modelliert

* Quartals-ZM, Sonderfälle neuer Fahrzeuge, automatische Bewertung von Vorabbelegen und abschließende Feiertagsprüfung der Einfuhrabgaben.
-/
-- Modultabelle: EU-Erwerb, Lieferung und Einfuhrumsatzsteuer | `erwerb`, `steuertag`, `pruefe`

/- Anhang zum UStG, RIS 10004929 Art. 1 Abs. 1–2, Art. 3 Abs. 8 Satz 1, Art. 6 Abs. 2, Art. 12 Abs. 1 Z 1 und Abs. 4,
   Art. 19 Abs. 2 Z 1. Regelbesteuerte unternehmerische Erwerber ohne
   Schwellen- oder Sonderfall. Keine Fahrzeugeinzelbesteuerung.
   Satz 2 (abweichender UID-Staat) bei Warenende außerhalb Österreichs
   bleibt offen. § 12 Abs. 2 Z 1 einschließlich 10-%-Grenze vorab prüfen. -/
namespace AustrianLawLean.UStG.ErwerbEU
open AustrianLawLean.Grundlagen

structure Kauf where
  ausAnderemMitgliedstaatNachAT : Bool
  tatsaechlichFuerUnternehmen : Bool
  unternehmerLieferungEntgeltlich : Bool
  liefererKleinunternehmerBefreit : Bool
  deriving DecidableEq, Repr

def erwerb (k : Kauf) : Bool :=
  k.ausAnderemMitgliedstaatNachAT && k.tatsaechlichFuerUnternehmen &&
    k.unternehmerLieferungEntgeltlich && !k.liefererKleinunternehmerBefreit

/-- Nur bestätigter Erwerb. none als Eingabe bedeutet keine maßgebliche
    Rechnung. Bei Vorabbeleg oder ungültigem Datum bleibt der Tag offen.

    Modellgrenze — Art. 19 Binnenmarkt. Ein Beleg vor dem Erwerb liefert keinen festgelegten
    Steuertag. Die weitere Einordnung des Belegs bleibt offen.
    @key 10004929/art19/abs2/z1 -/
def steuertag (d : Datum) (rechnung : Option Datum) : Option Datum :=
  if !d.gueltig then none else
    let ende := ({ d with tag := 15 } : Datum).plusMonate 1
    match rechnung with
    | none => some ende
    | some r => if r.gueltig && d.le r then some (if r.le ende then r else ende) else none

/-- Ausschluss gemäß § 12 Abs. 2 Z 2 UStG hindert nicht die Erwerbsbesteuerung.
    Weitere Ausschlüsse und die nach § 12 Abs. 4–5 ermittelte Quote sind
    vorgelagert zu prüfen. Exakte Bruchteile statt Rundungsannahme. -/
structure Abzug where
  ausschlussZ2 : Bool
  sonstGesperrt : Bool
  quoteBasispunkte : Option Nat
  deriving DecidableEq, Repr

inductive Ergebnis where
  | ungueltig | erwerbsortOffen | vorabbeleg | keinErwerb | befreiungOffen | steuerfrei
  | steuerpflichtig (tag : Datum) (steuerCent : Nat) (abzugZehntausendstelCent : Option Nat)
  deriving DecidableEq, Repr

def pruefe (k : Kauf) (d : Datum) (r : Option Datum) (befreitArt6 : Option Bool)
    (steuerCent : Nat) (a : Abzug) : Ergebnis :=
  if !d.gueltig || r.any (fun t => !t.gueltig) then .ungueltig
  else if a.quoteBasispunkte.any (fun q => 10000 < q) then .ungueltig
  else if !k.ausAnderemMitgliedstaatNachAT then .erwerbsortOffen
  else if !erwerb k then .keinErwerb
  else if befreitArt6.isNone then .befreiungOffen
  else if befreitArt6 == some true then .steuerfrei
  else match steuertag d r with
    | none => .vorabbeleg
    | some t =>
      if a.ausschlussZ2 || a.sonstGesperrt then .steuerpflichtig t steuerCent (some 0)
      else match a.quoteBasispunkte with
        | none => .steuerpflichtig t steuerCent none
        | some q => .steuerpflichtig t steuerCent (some (steuerCent * q))

private def standard : Kauf := ⟨true,true,true,false⟩
private def test (a : Abzug) := pruefe standard ⟨2026,12,31⟩ none (some false) 2000 a

example : test ⟨true,false,some 10001⟩ = .ungueltig ∧
    pruefe standard ⟨2026,2,1⟩ (some ⟨2026,1,1⟩) (some false) 0 ⟨false,true,some 10001⟩ = .ungueltig ∧
    pruefe { standard with ausAnderemMitgliedstaatNachAT := false } ⟨2026,2,1⟩ none
      none 0 ⟨false,false,none⟩ = .erwerbsortOffen := by decide

example : test ⟨true,false,some 10000⟩ = .steuerpflichtig ⟨2027,1,15⟩ 2000 (some 0) ∧
    test ⟨false,false,some 5000⟩ = .steuerpflichtig ⟨2027,1,15⟩ 2000 (some 10000000) ∧
    test ⟨false,false,some 10001⟩ = .ungueltig ∧
    pruefe standard ⟨2026,1,1⟩ none (some true) 0 ⟨false,false,none⟩ = .steuerfrei := by decide

theorem liefererBefreit (k : Kauf) (h : k.liefererKleinunternehmerBefreit = true) :
    erwerb k = false := by simp [erwerb, h]

example : steuertag ⟨2026,8,31⟩ (some ⟨2026,10,5⟩) = some ⟨2026,9,15⟩ ∧
    steuertag ⟨2026,12,31⟩ none = some ⟨2027,1,15⟩ ∧
    steuertag ⟨2026,9,10⟩ (some ⟨2026,8,25⟩) = none ∧
    test ⟨false,false,none⟩ = .steuerpflichtig ⟨2027,1,15⟩ 2000 none := by decide
end AustrianLawLean.UStG.ErwerbEU

/- RIS 10004929 Art. 6 Abs. 1, Art. 7 Abs. 1 und 3, Art. 21 Abs. 3, 7, 8, 11.
   BAO § 108 und VO BGBl. Nr. 401/1996 §§ 2, 5–6, 9.
   Nur gewöhnliche B2B-Lieferungen ohne Verbringen, Bearbeitung, Gutglaubens-
   oder Neufahrzeugsonderfall. Getrennte Prüfung der Belege gemäß RIS 10005042. -/
namespace AustrianLawLean.UStG.LieferungEU
open AustrianLawLean.Grundlagen

inductive Meldung where
  | erstattet | begruendungAkzeptiert | unbegruendetVersaeumt
  deriving DecidableEq

structure Vorgang where
  befoerderungInsUebrigeEuGebiet : Bool
  erwerbFuerUnternehmen : Bool
  erwerbAndernortsSteuerbar : Bool
  uidAndererMitgliedstaatMitgeteilt : Bool
  zm : Meldung
  wussteOderMussteWissenFinanzvergehen : Bool

def materiellePruefung (v : Vorgang) : Bool :=
  v.befoerderungInsUebrigeEuGebiet && v.erwerbFuerUnternehmen &&
    v.erwerbAndernortsSteuerbar && v.uidAndererMitgliedstaatMitgeteilt &&
    v.zm != .unbegruendetVersaeumt && !v.wussteOderMussteWissenFinanzvergehen

/-- Nur Standardbelegsatz für Beförderung nach § 2 der VO. Andere Nachweise,
    Buchnachweis und Versendung werden hier nicht entschieden. -/
def belege (kopie zielbeleg empfang abholung erklaerung : Bool) : Bool :=
  kopie && zielbeleg && (empfang || (abholung && erklaerung))

theorem keineErklaerungStattEmpfangBeiEigenfahrt (a b e : Bool) :
    belege a b false false e = false := by simp [belege]

/-- Buchnachweis §§ 5–6 VO, ohne Verarbeitung. Bei Istbesteuerung
    umfasst das Entgeltfeld auch den Tag der Vereinnahmung. -/
structure Nachweis where
  rechnungskopie : Bool
  zielbeleg : Bool
  empfang : Bool
  abholung : Bool
  erklaerung : Bool
  abnehmerNameAnschriftUid : Bool
  beauftragterFallsEingesetztErfasst : Bool
  bezeichnungMenge : Bool
  liefertag : Bool
  entgeltDaten : Bool
  transportErfasst : Bool
  bestimmungsortErfasst : Bool
  fahrzeugNachNoVAG : Bool
  datenbankSperre : Bool
  deriving DecidableEq, Repr

/-- Nur der bezeichnete Standardweg. false ist keine abschließende
    Versagung der Steuerbefreiung. § 9 umfasst auch gebrauchte Fahrzeuge. -/
def standardweg (v : Vorgang) (n : Nachweis) : Bool :=
  materiellePruefung v &&
  belege n.rechnungskopie n.zielbeleg n.empfang n.abholung n.erklaerung &&
  n.abnehmerNameAnschriftUid && (!n.abholung || n.beauftragterFallsEingesetztErfasst) &&
  n.bezeichnungMenge && n.liefertag && n.entgeltDaten && n.transportErfasst &&
  n.bestimmungsortErfasst && (!n.fahrzeugNachNoVAG || n.datenbankSperre)

theorem ohneSperre (v : Vorgang) (n : Nachweis) (h : n.fahrzeugNachNoVAG = true)
    (hs : n.datenbankSperre = false) : standardweg v n = false := by simp [standardweg, h, hs]

/-- Art. 21 Abs. 7 und 11 für Monatsmelder. Fehlende Rechnung bis zur Grenze
    wird dem Folgemonat zugeordnet. Vorabrechnungen gesondert beurteilen. -/
def meldemonat (d : Datum) (rechnung : Option Datum) : Option (Nat × Nat) :=
  if !d.gueltig then none else
    let folge := d.plusMonate 1
    let monat := fun t : Datum => (t.jahr, t.monat)
    match rechnung with
    | none => some (monat folge)
    | some r => if r.gueltig && d.le r then some (monat (if r.le folge then r else folge)) else none

/-- Bereits abgegebene Monats-ZM, keine nachträgliche Entgeltänderung.
    Abgabe vor Kenntnis vorausgesetzt. Dynamische Feiertage ab 2000.

    Annahme — Art. 21 Binnenmarkt und BAO § 108. Nur Monatsmeldungen. Bei Kenntnis am 6. Dezember 2027 verschiebt der dynamische Feiertagskalender das Fristende auf 7. Jänner 2028. -/
def berichtigung (jahr monat : Nat) (kenntnis : Datum) :
    Option ((Nat × Nat) × Datum) :=
  let anfang : Datum := ⟨jahr,monat,1⟩
  if jahr ≥ 2000 && anfang.gueltig && kenntnis.gueltig && (anfang.plusMonate 1).le kenntnis then
    some ((jahr,monat), Fristende.fristendeAvg33 (kenntnis.plusMonate 1))
  else none

example : berichtigung 2027 11 ⟨2027,12,6⟩ = some ((2027,11),⟨2028,1,7⟩) ∧
  berichtigung 2028 3 ⟨2028,4,1⟩ = some ((2028,3),⟨2028,5,2⟩) := by decide +kernel

example : berichtigung 2025 12 ⟨2026,1,31⟩ =
      some ((2025,12), ⟨2026,3,2⟩) ∧
    berichtigung 2026 1 ⟨2026,1,31⟩ = none ∧
    berichtigung 2026 1 ⟨2026,2,1⟩ = some ((2026,1), ⟨2026,3,2⟩) ∧
    berichtigung 2026 2 ⟨2026,1,31⟩ = none ∧
    berichtigung 2025 13 ⟨2026,1,31⟩ = none := by decide +kernel

example : belege true true false true true = true ∧
    meldemonat ⟨2026,12,31⟩ (some ⟨2027,2,2⟩) = some (2027,1) ∧
    meldemonat ⟨2026,12,31⟩ none = some (2027,1) := by decide
end AustrianLawLean.UStG.LieferungEU

/- UStG §§ 12 Abs. 1 Z 2, 20 Abs. 2 Z 2, 26 Abs. 3 und Abs. 5 lit. a,
   § 28 Abs. 70 (BGBl. I 62/2026). Nur dem Grunde nach abzugsfähige EUSt.
   Keine Entscheidung über Wochenendverschiebung für Eingangsabgaben.
   Ab 2026. VA nach Schuldentstehung, nur monatlich oder Kalenderquartal. -/
namespace AustrianLawLean.UStG.EUStZeitraum
open AustrianLawLean.Einfuhr.Einfuhrumsatzsteuer
open AustrianLawLean.UStG.Veranlagung
open AustrianLawLean.Grundlagen

theorem umrechnung (j m : Nat) (h : 1 ≤ m) :
    mz j m = monatsnummer j m + 1 := by unfold mz monatsnummer; omega

inductive Ergebnis where
  | uebergangOffen | ungueltig | entrichtungOffen | verbuchungOffen
  | entrichtet (monat : Nat × Nat)
  | nominell (termin : Datum)
  | wirksam (abzugsmonat : Nat × Nat) (tag : Datum)
  deriving DecidableEq, Repr

structure Einfuhrfall where
  einfuhr : Datum
  schuld : Datum
  quartal : Bool
  voraussetzungen : Voraussetzungen
  /-- Nur tatsächlich erlassener, für diese Einfuhr einschlägiger Bescheid. -/
  bescheid : Option Bescheid
  verbuchung : Option Datum
  entrichtung : Option Datum
  /-- Tatsächliche Fälligkeit von außen bestätigt, keine Zahlungsfrist. -/
  bestaetigt : Option Datum

/-- Wortlautfrage — UStG § 26 Abs. 3 und § 28 Abs. 70. Bei Einfuhr am 20. Dezember 2026 und
    Schuldentstehung am 10. Jänner 2027 mit einschlägigem Sperrbescheid ist der maßgebliche
    Übergangsstichtag zu klären. Bei abweichender Zuständigkeit bleibt der Übergang offen (BGBl. I Nr. 62/2026). -/
def konto (e : Einfuhrfall) : Ergebnis :=
  let d := e.schuld
  let f := if e.einfuhr.jahr < 2027 then Fassung.bis2026 else Fassung.ab2027
  let b := e.bescheid.getD ⟨false,0,0⟩
  if !d.gueltig || !e.einfuhr.gueltig || !e.einfuhr.le d || e.einfuhr.jahr < 2026 then .ungueltig
  else if [e.verbuchung, e.entrichtung, e.bestaetigt].any
      (fun t => t.any (fun x => !x.gueltig || !d.le x)) then .ungueltig
  else if e.einfuhr.jahr < 2027 && d.jahr ≥ 2027 &&
      zustaendig .bis2026 e.voraussetzungen b != zustaendig .ab2027 e.voraussetzungen b then .uebergangOffen
  else if zustaendig f e.voraussetzungen b = .zollamt then
    match e.entrichtung with
    | none => .entrichtungOffen
    | some t => if t.gueltig && d.le t then .entrichtet (t.jahr,t.monat) else .ungueltig
  else match e.verbuchung with
    | none => .verbuchungOffen
    | some v =>
      if !v.gueltig || !d.le v then .ungueltig else
      let ende := if e.quartal then ((d.monat + 2) / 3) * 3 else d.monat
      let m := ausMonatsnummer (faelligMonat (mz d.jahr ende) (mz v.jahr v.monat) - 1)
      let termin : Datum := ⟨m.1,m.2,15⟩
      match e.bestaetigt with
      | none => .nominell termin
      | some t =>
        if t.gueltig && termin.le t && (t.jahr,t.monat) == m then
          .wirksam (einfuhrumsatzsteuerMonat true (v.jahr,v.monat) m) t
        else .ungueltig

private def q3 : Einfuhrfall :=
  { einfuhr := ⟨2026,7,2⟩, schuld := ⟨2026,7,2⟩, quartal := true, voraussetzungen := ⟨true,true,true⟩,
    verbuchung := some ⟨2026,7,3⟩, bescheid := none, entrichtung := none, bestaetigt := none }

private def wechsel : Einfuhrfall :=
  {q3 with schuld := ⟨2027,1,10⟩, verbuchung := none, bescheid := some ⟨true,24,1⟩}

example : konto {wechsel with verbuchung := some ⟨2027,1,9⟩} = .ungueltig ∧
    konto {wechsel with entrichtung := some ⟨2027,2,29⟩} = .ungueltig ∧
    konto {wechsel with bestaetigt := some ⟨2027,0,1⟩} = .ungueltig ∧
    konto wechsel = .uebergangOffen := by decide

example : konto {q3 with schuld := ⟨2027,1,10⟩, verbuchung := none, bescheid := some ⟨true,24,1⟩} = .uebergangOffen := by decide
example : konto {q3 with schuld := ⟨2026,10,1⟩, verbuchung := some ⟨2026,10,2⟩} = .nominell ⟨2027,2,15⟩ ∧
    konto {q3 with schuld := ⟨2026,7,1⟩} = .ungueltig ∧
    konto q3 = .nominell ⟨2026,11,15⟩ ∧
    konto { q3 with bestaetigt := some ⟨2026,11,16⟩ } = .wirksam (2026,9) ⟨2026,11,16⟩ ∧
    konto { q3 with verbuchung := some ⟨2026,6,30⟩ } = .ungueltig ∧
    konto { q3 with bescheid := some ⟨true,24,1⟩ } = .nominell ⟨2026,11,15⟩ ∧
    konto { q3 with einfuhr := ⟨2027,1,1⟩, schuld := ⟨2027,1,1⟩, verbuchung := none, bescheid := some ⟨true,24,1⟩, entrichtung := some ⟨2027,2,2⟩ } = .entrichtet (2027,2) := by decide
end AustrianLawLean.UStG.EUStZeitraum

namespace AustrianLawLean.UStG.BinnenmarktUndEinfuhr
open AustrianLawLean AustrianLawLean.Grundlagen
/- § 26 Abs. 5 lit. a UStG. Getrennte Daten für Einfuhr und
   Schuldentstehung. Ab 2026. Nur bereits bestätigtes Abgabenkonto, kein Zollamtsfall.
   Die Fassung der Zugangsvoraussetzungen bleibt an der Einfuhr zu prüfen. -/
/-- Modellgrenze — Die Quartalsbeispiele betreffen EUSt. Die nominelle Berechnung ist auch in konto
    enthalten. Ein allgemeiner Gleichheitsbeweis zwischen beiden fehlt. -/
def nominellKonto (einfuhr schuld verbucht : Datum) (quartal : Bool) : Option Datum :=
  if !(einfuhr.gueltig && schuld.gueltig && verbucht.gueltig &&
    einfuhr.le schuld && schuld.le verbucht) || einfuhr.jahr < 2026 then none
  else
    let ende := if quartal then (schuld.monat+2)/3*3 else schuld.monat
    let a := Datum.plusMonate ⟨verbucht.jahr,verbucht.monat,15⟩ 1
    let b := Datum.plusMonate ⟨schuld.jahr,ende,15⟩ 2
    some (if a.le b then b else a)

example : nominellKonto ⟨2026,1,1⟩ ⟨2026,4,1⟩ ⟨2026,4,2⟩ true = some ⟨2026,8,15⟩ ∧
  nominellKonto ⟨2026,1,1⟩ ⟨2026,4,1⟩ ⟨2026,3,31⟩ false = none := by decide
end AustrianLawLean.UStG.BinnenmarktUndEinfuhr
