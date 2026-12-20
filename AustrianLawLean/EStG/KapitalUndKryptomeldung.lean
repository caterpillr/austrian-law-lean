import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KryptowaehrungsVO.Anschaffungskosten

/-! # Kapitalerträge und Kryptomeldungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, KryptowährungsVO § 2 (NOR40248954).

§ 2 Abs 3 (Auszug): „Bei Veräußerung von auf derselben Kryptowährungsadresse bzw. Kryptowährungswallet befindlichen Kryptowährungen gelten im Zweifel Kryptowährungen nach Abs. 2 als zuerst veräußert.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* EStG 1988 § 93 (NOR40254915)
* EStG 1988 § 95 (NOR40274900)
* SteuerreportingVO § 1 (NOR40264557)
* SteuerreportingVO § 2 (NOR40264558)
* SteuerreportingVO § 5 (NOR40264561)
* Krypto-MPfG § 4 (NOR40273803)
* Krypto-MPfG § 6 (NOR40273805)
* Krypto-MPfG § 16 (NOR40273815)
* Krypto-MPfG § 17 (NOR40273816)
* Krypto-MPfG § 18 (NOR40273817)
* Krypto-MPfG § 19 (NOR40273818)
* Krypto-MPfG § 20 (NOR40273819)
* Krypto-MPfG § 39 (NOR40273838)
* Krypto-MPfG § 46 (NOR40273845)
* Krypto-MPfG-VO § 1 (NOR40274859)
* Krypto-MPfG-VO § 2 (NOR40274860)
* BAO § 108 (NOR12043881)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 20012106/p2/abs1/satz1: Die Poolbildung und Einstufung der pauschalen Menge erfolgen vor der Aufteilung.
@nicht-modelliert 20012106/p2/abs1/satz2: Die Poolbildung und Einstufung der pauschalen Menge erfolgen vor der Aufteilung.
@nicht-modelliert 20012106/p2/abs2: Die Poolbildung und Einstufung der pauschalen Menge erfolgen vor der Aufteilung.

## Befunde

* **Annahme** (`aggregat`) — Krypto-MPfG § 18. Fiat- und Marktwertgruppen haben getrennte Schlüssel. Leere Namen oder reine Leerzeichen werden abgewiesen. Die Identität des Kryptowerts muss vorher feststehen.
* **Modellgrenze** (`intern`) — Krypto-MPfG §§ 18–20. Interne Ermittlung und Weitergabe haben unterschiedliche Voraussetzungen. Massenzahlungen aus lit. f sind vor der Zuordnung zu lit. h auszuscheiden.
* **Annahme** (`anfrage`) — SteuerreportingVO §§ 1 und 5. Der 31. März des Folgejahres ist der nominelle Regeltermin als Datum.

## Nicht modelliert

* Kursbeschaffung, automatische Transaktionsklassifikation, Registrierung und tatsächliche Übermittlung oder Löschung.
-/
-- Modultabelle: Kapitalerträge und Kryptomeldungen | `imZweifel`, `mengen`, `anfrage`

/-- BAO §§ 108 und 210. Die Anwendbarkeit der Verschiebung ist vorab zu prüfen.
    Dieselben freien Tage wie bei § 33 Abs. 2 AVG, dynamischer ARG-Kalender. -/
private def fristAT (d : AustrianLawLean.Grundlagen.Datum) :=
  if d.gueltig && d.jahr ≥ 2000 then some (AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 d)
  else none

namespace AustrianLawLean.KryptoKosten

open AustrianLawLean.KryptowaehrungsVO.Anschaffungskosten
/- 20012106 § 2 Abs. 1–3. Nur Neubestand derselben Währung und Bezugsgröße.
   Zweifelsregel. Pauschale Menge (§ 93 Abs. 4a Z 2) getrennt ausweisen,
   ihre Kosten werden nicht aus dem Durchschnittspool abgeleitet. -/
structure Aufteilung where
  pauschalAbgang : Nat
  pauschalRest : Nat
  poolKostenAbgang : Nat
  poolRest : Bestand
  deriving DecidableEq, Repr

/-- § 2 Abs 3.
    @key 20012106/p2/abs3 -/
def imZweifel (pool : Bestand) (pauschal menge : Nat) : Option Aufteilung := do
  if menge = 0 ∨ (pool.menge = 0 ∧ pool.kosten ≠ 0) then none else
    let zuerst := min pauschal menge
    if zuerst = menge then some ⟨zuerst,pauschal - zuerst,0,pool⟩ else
      let (kosten,rest) ← verkauf pool (menge - zuerst)
      some ⟨zuerst,pauschal - zuerst,kosten,rest⟩

theorem mengen (p m : Nat) : min p m + (m - min p m) = m := by omega
example : imZweifel ⟨3,135000⟩ 2 3 = some ⟨2,0,45000,⟨2,90000⟩⟩ ∧
  imZweifel ⟨3,135000⟩ 2 1 = some ⟨1,1,0,⟨3,135000⟩⟩ ∧
  imZweifel ⟨3,135000⟩ 2 6 = none := by decide
end AustrianLawLean.KryptoKosten

namespace AustrianLawLean.Kapitalbericht

/- SteuerreportingVO 20012661 §§ 1, 2 Abs. 1, 5.
   Abzugsverpflichteter nach § 95 Abs. 2 vorausgesetzt. Nur nomineller
   Regeltermin, keine Rückdatierung der Leistungspflicht bei späterer Anforderung. -/
inductive Antwort where | ausserhalb | keinAnspruch | ausstellen (regeltermin : AustrianLawLean.Grundlagen.Datum)
  deriving DecidableEq, Repr

/-- Annahme — SteuerreportingVO §§ 1 und 5. Der 31. März des Folgejahres ist der nominelle Regeltermin als Datum. -/
def anfrage (jahr heute : Nat) (verlangt natuerlichUnbeschraenkt schuldnerNachParagraph27Abs2Z1 : Bool) : Antwort :=
  if jahr < 2025 then .ausserhalb
  else if verlangt && natuerlichUnbeschraenkt && !schuldnerNachParagraph27Abs2Z1 &&
    jahr < heute && heute ≤ jahr + 5 then .ausstellen ⟨jahr+1,3,31⟩ else .keinAnspruch

def aufnehmen (kestDemGrundeNach derivatFreiwilligEinbehaltenUndAbgefuehrt : Bool) :=
  kestDemGrundeNach || derivatFreiwilligEinbehaltenUndAbgefuehrt

/-- Das erste betroffene, noch auszustellende Folge-Reporting ist
    vorab festzulegen. Keine Rückwirkung auf bereits erstellte Berichte. -/
def korrekturVermerk (ursprung ersterFolgebericht bericht : Nat) : Option Bool :=
  if ursprung < 2025 || ersterFolgebericht ≤ ursprung || bericht < 2025 then none
  else some (ersterFolgebericht ≤ bericht && bericht < ersterFolgebericht + 3)

theorem keinLaufendesJahr (j : Nat) (h : 2025 ≤ j) :
    anfrage j j true true false = .keinAnspruch := by simp [anfrage, Nat.not_lt.mpr h]
example : anfrage 2025 2030 true true false = .ausstellen ⟨2026,3,31⟩ ∧
  anfrage 2025 2031 true true false = .keinAnspruch ∧
  anfrage 2024 2026 true true false = .ausserhalb ∧
  korrekturVermerk 2022 2023 2024 = none ∧
  korrekturVermerk 2025 2028 2026 = some false ∧
  korrekturVermerk 2025 2028 2030 = some true ∧ korrekturVermerk 2025 2028 2031 = some false := by decide
end AustrianLawLean.Kapitalbericht

namespace AustrianLawLean.Kryptowertmeldung
open AustrianLawLean AustrianLawLean.Grundlagen
/- Krypto-MPfG 20013064 §§ 4,16–20,39,46, VO 20013076 §§ 1–2.
   Bereits geprüfte Anbieter- und Nutzerzuordnung. Keine Übermittlung.
   Für Fiat-Geschäfte alle Transaktionen einer Richtung vor Währungsaufteilung
   gemeinsam einreichen. Einheiten je Asset und Währung einheitlich skaliert.
   Angaben zur Umrechnung beziehen sich auf den jeweiligen Transaktionszeitpunkt. -/
inductive Richtung where | kauf | verkauf deriving DecidableEq, Repr
inductive Assetart where | meldepflichtig | zentralbank | eGeld | ungeeignet | offen
  deriving DecidableEq, Repr
structure Gruppe where
  anbieter : Nat
  nutzer : Nat
  jahr : Nat
  vollerName : String
  assetart : Assetart
  art : Richtung
  deriving DecidableEq, BEq, Repr

structure Zeile where
  id : Nat
  gruppe : Gruppe
  fiat : String
  brutto : Nat
  menge : Nat
  -- Vorab nach einheitlicher Methode in die Zielwährung umgerechnet.
  umgerechnet : Option (String × Nat)

structure Summe where
  gruppe : Gruppe
  fiat : String
  brutto : Nat
  menge : Nat
  anzahl : Nat
  deriving DecidableEq, Repr

private def betrag (ziel : String) (mehrere : Bool) (x : Zeile) : Option Nat := do
  if x.fiat == ziel then some x.brutto else
    if !mehrere then none else
      let (waehrung,wert) ← x.umgerechnet
      if waehrung == ziel && wert > 0 then some wert else none

/-- Annahme — Krypto-MPfG § 18. Fiat- und Marktwertgruppen haben getrennte Schlüssel. Leere Namen oder reine Leerzeichen werden abgewiesen. Die Identität des Kryptowerts muss vorher feststehen. -/
def aggregat (g : Gruppe) (ziel : String) (xs : List Zeile)
    (vollstaendig teilnehmerstaat : Bool) : Option Summe := do
  let erste ← xs.head?
  if !vollstaendig || !teilnehmerstaat || g.jahr < 2026 || g.vollerName.toList.all Char.isWhitespace ||
    g.assetart != .meldepflichtig || ziel.toList.all Char.isWhitespace ||
    xs.any (fun x => x.gruppe != g || x.menge == 0 || x.brutto == 0 || x.fiat.toList.all Char.isWhitespace) then none
  else if (xs.map Zeile.id).Nodup then
    let werte ← xs.mapM (betrag ziel (xs.any fun x => x.fiat != erste.fiat))
    some ⟨g,ziel,werte.sum,(xs.map Zeile.menge).sum,xs.length⟩
  else none

/-- Nur § 16 Abs. 1. Ansässigkeit, Rang und Erfüllung im anderen Staat
    vorab geprüft. Mitteilung via FinanzOnline-Webservice, Nachweis und
    Frist bis 1. Oktober des Folgejahres gesondert bestätigt. -/
def befreiungAbs1 (ansaessigkeitUndRang auslandErfuellt webserviceMitPflichtangaben
    fristgerecht nachweisAuslandFristgerecht : Bool) :=
  ansaessigkeitUndRang && auslandErfuellt && webserviceMitPflichtangaben &&
    fristgerecht && nachweisAuslandFristgerecht

def termin (jahr : Nat) : Option Datum :=
  if jahr < 2026 then none else fristAT ⟨jahr+1,7,31⟩

/-- §§ 20 Abs. 4 und 39 nur für Meldedaten bzw. Verfahrensdokumentation.
    Kollidierende Pflichten separat klären. Keine automatische Löschung. -/
def loeschpruefungAb (jahr : Nat) : Option Nat :=
  if jahr < 2026 then none else some (jahr+11)

private def g : Gruppe := ⟨1,2,2026,"Bitcoin",.meldepflichtig,.verkauf⟩
private def a : Zeile := ⟨1,g,"EUR",60000,1,none⟩
private def b : Zeile := ⟨2,g,"USD",120000,2,some ("EUR",110000)⟩
example : aggregat g "EUR" [a,b] true true = some ⟨g,"EUR",170000,3,2⟩ ∧
  aggregat g "EUR" [a,b] true true = aggregat g "EUR" [b,a] true true ∧
  aggregat g "EUR" [a,{b with umgerechnet := none}] true true = none ∧
  aggregat g "EUR" [a,a] true true = none ∧ aggregat g "EUR" [a] true false = none ∧
  aggregat g "EUR" [{a with brutto := 0}] true true = none ∧
  aggregat g "EUR" [b] true true = none ∧ loeschpruefungAb 2026 = some 2037 := by decide
example : termin 2025 = none ∧ termin 2026 = some ⟨2027,8,2⟩ := by decide +kernel
end AustrianLawLean.Kryptowertmeldung

namespace AustrianLawLean.EStG.KapitalUndKryptomeldung
open AustrianLawLean AustrianLawLean.Grundlagen
/- Krypto-MPfG §§ 18 Abs. 1 Z 3 lit. d–i, 19 Abs. 3, 20 Abs. 1.
   Die Bewertung nach § 18 Abs. 2–4 einschließlich der subsidiären Methoden
   und ihrer Dokumentation erfolgt vorab. Für lit. d–i dieselbe Fiatwährung
   und Skalierung verwenden, jeweils zum Transaktionszeitpunkt. Pro Kategorie, Asset, Jahr,
   Nutzer und Anbieter getrennt. lit. i ist eine zusätzliche Auswertung. -/
inductive Kategorie where
  | tauschErwerb | tauschVerkauf | massenzahlung
  | eingang (art : Option String) | ausgang (art : Option String) | adresseUnbekannt
  deriving DecidableEq, BEq, Repr

structure Gruppe where
  anbieter : Nat
  nutzer : Nat
  jahr : Nat
  asset : String -- vollständiger Name
  assetart : AustrianLawLean.Kryptowertmeldung.Assetart
  fiat : String
  art : Kategorie
  deriving DecidableEq, BEq, Repr

structure Posten where
  id : Nat
  gruppe : Gruppe
  marktwert : Nat
  einheiten : Nat
  -- Nur für lit. f (§ 6 Abs. 4) ausgewertet. Diese Zahlungen sind vorab
  -- aus lit. h auszunehmen. Andere Kategorien ignorieren dieses Feld.
  warenOderDienstleistungswertUSCent : Option Nat

structure Marktbericht where
  gruppe : Gruppe
  wert : Nat
  menge : Nat
  anzahl : Option Nat
  deriving DecidableEq, Repr

private def passend (x : Posten) : Bool :=
  match x.gruppe.art with
  | .massenzahlung => x.marktwert > 0 && x.warenOderDienstleistungswertUSCent.getD 0 > 5000000
  | .eingang (some art) | .ausgang (some art) => art.toList.any (fun c => !c.isWhitespace)
  | _ => true

/-- Interne Auswertung auch für nicht meldepflichtige Kunden. Die Rohdaten
    aller Kunden bleiben gesondert erhalten, auch bei ungültiger Gruppe.

    Modellgrenze — Krypto-MPfG §§ 18–20. Interne Ermittlung und Weitergabe haben unterschiedliche
    Voraussetzungen. Massenzahlungen aus lit. f sind vor der Zuordnung zu lit. h auszuscheiden. -/
def intern (g : Gruppe) (xs : List Posten) (vollstaendig : Bool) :
    Option Marktbericht :=
  if !vollstaendig || g.assetart != .meldepflichtig || xs.isEmpty || g.jahr < 2026 ||
    g.asset.toList.all Char.isWhitespace || g.fiat.toList.all Char.isWhitespace || xs.any (fun x => !passend x || x.gruppe != g || x.einheiten == 0)
  then none
  else if (xs.map Posten.id).Nodup then
    some ⟨g,(xs.map Posten.marktwert).sum,(xs.map Posten.einheiten).sum,
      if g.art == .adresseUnbekannt then none else some xs.length⟩
  else none

def markt (g : Gruppe) (xs : List Posten) (vollstaendig meldepflichtigTeilnehmerstaat : Bool) :
    Option Marktbericht :=
  if meldepflichtigTeilnehmerstaat then intern g xs vollstaendig else none

private def gruppe : Gruppe := ⟨1,2,2026,"Bitcoin",.meldepflichtig,"EUR",.adresseUnbekannt⟩
private def zeile : Posten := ⟨7,gruppe,60000,1,none⟩
example : markt gruppe [zeile] true true = some ⟨gruppe,60000,1,none⟩ ∧
  markt gruppe [zeile,zeile] true true = none ∧
  markt gruppe [zeile] true false = none ∧
  markt {gruppe with art := .ausgang none} [zeile] true true = none := by decide +kernel

private def probe (art : Kategorie) (usd wert : Nat) :=
  let g := {gruppe with art}
  intern g [⟨1,g,wert,1,some usd⟩] true

example : intern gruppe [zeile] true = some ⟨gruppe,60000,1,none⟩ ∧
  probe (.eingang (some "")) 0 1 = none ∧ probe (.ausgang (some " ")) 0 1 = none ∧
  probe .massenzahlung 5000000 1 = none ∧ probe .massenzahlung 5000001 0 = none ∧
  (probe .massenzahlung 5000001 5000001).isSome = true := by decide +kernel
end AustrianLawLean.EStG.KapitalUndKryptomeldung
