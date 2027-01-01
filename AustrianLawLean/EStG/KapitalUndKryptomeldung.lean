import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KryptowaehrungsVO.Anschaffungskosten

/-! # Kapitalerträge und Kryptomeldungen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, KryptowährungsVO § 2 (NOR40248954), SteuerreportingVO §§ 1, 2 und 5 (NOR40264557, NOR40264558, NOR40264561), Krypto-MPfG §§ 4, 6, 16 bis 20, 39 und 46 (NOR40282539, NOR40273805, NOR40273815, NOR40273816, NOR40282544, NOR40273818, NOR40273819, NOR40273838, NOR40282547), Krypto-MPfG-VO §§ 1 und 2 (NOR40274859, NOR40274860) und BAO § 108 (NOR12043881).

BGBl. I Nr. 129/2026 Art 15 (gelesen am 1. Jänner 2027): § 4 Abs 1 nur die Zitierweise der MiCA-Verordnung, § 18 Abs 1
Satz 1 „dem Finanzamt für Großbetriebe“ statt des zuständigen Finanzamts, Abs 4 nur die Gliederung, § 46 Abs 2 das Inkrafttreten
am Tag nach der Kundmachung. § 14 Abs 1 (teilnehmender Staat) ist neu gefasst; ob ein Staat teilnimmt, ist hier Eingabe. Gerechnet
ändert sich nichts.

§ 2 Abs 3 (Auszug): „Bei Veräußerung von auf derselben Kryptowährungsadresse bzw. Kryptowährungswallet befindlichen Kryptowährungen gelten im Zweifel Kryptowährungen nach Abs. 2 als zuerst veräußert.“

Das Modul hat vier Teile in eigenen Namensräumen: die Aufteilung der Veräußerung zwischen pauschaler Menge und Durchschnittspool (`KryptoKosten`), den Anspruch auf ein Steuerreporting und den Korrekturvermerk (`Kapitalbericht`), die Meldung der Anbieter von Krypto-Dienstleistungen mit Aggregation, Befreiung nach § 16 Abs 1 und den Fristen (`Kryptowertmeldung`) und den Marktwertbericht für Tausch, Massenzahlungen und Übertragungen (`EStG.KapitalUndKryptomeldung`). Der Abzug der Kapitalertragsteuer nach § 93 Abs 4a und § 95 Abs 2 EStG ist Vorbedingung des Steuerreportings und nicht Gegenstand. Jede Abweisung hat einen eigenen Ausgang; es gibt kein `none` mit mehreren Bedeutungen.

Die Fristen rechnen über `BAO.Fristen.fristEnde` (§ 108 Abs 3 BAO) mit einem Kalender als Parameter, nicht nach dem AVG.

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 20012106/p2/abs1/satz1, 20012106/p2/abs1/satz2, 20012106/p2/abs2: Die Poolbildung und Einstufung der pauschalen Menge erfolgen vor der Aufteilung.
@nicht-modelliert 20012661/p2: Inhalt und Aufteilung des Steuerreportings (welche Einkünfte aufzunehmen sind, gesonderte Reportings je Depot, Hinweise) sind eine Zuordnung von Einkünften und keine Rechenfolge.
@nicht-modelliert 20013064/p4/abs1, 20013064/p4/abs4, 20013064/p4/abs5, 20013064/p4/abs7: Die Begriffe Kryptowert, FIAT-Währung, Zentralbank und Distributed-Ledger-Adresse werden als Eingabe vorausgesetzt.
@nicht-modelliert 20013064/p16/abs2, 20013064/p16/abs3, 20013064/p16/abs4, 20013064/p16/abs5, 20013064/p16/abs6: Nur der Fall des Abs 1 (Rechtsträger, der in einem anderen Staat steuerlich ansässig ist) ist gerechnet.
@nicht-modelliert 20013064/p17/abs4: Die Verordnungsermächtigung ist ohne Rechenfolge.
@nicht-modelliert 20013064/p18/abs1/satz1, 20013064/p18/abs1/z1, 20013064/p18/abs1/z2, 20013064/p18/abs1/z3/satz1, 20013064/p18/abs1/z3/lita: Die Angaben zur Person und zum Anbieter und der Name des Kryptowerts sind Teil der Gruppe und werden vorab festgestellt.
@nicht-modelliert 20013064/p18/abs2/satz1, 20013064/p18/abs3, 20013064/p18/abs4: Die Nennung der Währung und die Bewertungsmethoden für den Marktwert erfolgen vor der Aggregation.
@nicht-modelliert 20013064/p19/abs2/satz2, 20013064/p19/abs2/satz3, 20013064/p19/abs2/satz4: Die elektronische Übermittlung, die Verordnungsermächtigung und die Wirkung als Abgabenerklärung sind keine Rechenfolge.
@nicht-modelliert 20013064/p20/abs1, 20013064/p20/abs2, 20013064/p20/abs3: Die Datenerfassung und Informationspflichten gegenüber dem Nutzer sind keine Rechenfolge.
@nicht-modelliert 20013076/p1: Die Information des Finanzamts für Großbetriebe über die Befreiung ist ein Verwaltungsakt ohne Rechenfolge.
@nicht-modelliert 20013076/p2/abs1, 20013076/p2/abs2/satz2, 20013076/p2/abs2/satz3, 20013076/p2/abs2/satz4, 20013076/p2/abs2/z1, 20013076/p2/abs2/z2, 20013076/p2/abs3, 20013076/p2/abs4: Inhalt, Sprache und Beilagen der Mitteilung sind keine Rechenfolge; der Nachweis der Auslandsmeldung ist Eingabe.
@nicht-modelliert 10003940/p108/abs1, 10003940/p108/abs2, 10003940/p108/abs4: Die Fristen dieses Moduls sind Kalenderdaten; die Berechnung nach Tagen, Wochen oder Monaten und der Postenlauf kommen nicht vor.

## Befunde

* **Annahme** (`aggregat`) — Krypto-MPfG § 18 Abs 2. Der Betrag einer Zahlung oder Veräußerung wird in der Währung mitgeteilt, in der er gezahlt wurde (Satz 2); nur bei mehreren Währungen ist in eine einzige umzurechnen (Satz 3). Daher wird eine einheitliche Zahlungswährung, die vom Ziel abweicht, abgewiesen (`zielNichtZahlungswaehrung`). Fiat- und Marktwertgruppen haben getrennte Schlüssel. Leere Namen oder reine Leerzeichen werden abgewiesen. Die Identität des Kryptowerts muss vorher feststehen.
* **Modellgrenze** (`internerMarktbericht`) — Krypto-MPfG §§ 18–20. Interne Ermittlung und Weitergabe haben unterschiedliche Voraussetzungen. Massenzahlungen aus lit. f sind vor der Zuordnung zu lit. h auszuscheiden; die Schwelle von 50 000 US-Dollar steht in § 6 Abs 4.
* **Annahme** (`anfrage`) — SteuerreportingVO §§ 1 und 5. Der 31. März des Folgejahres ist der nominelle Regeltermin als Datum. Der Anspruch besteht für die vergangenen fünf Kalenderjahre (§ 1 Abs 3 Satz 2).
* **Annahme** (`loeschfristEnde`) — Krypto-MPfG § 20 Abs 4 und § 39. Die Frist von zehn Jahren nach Ablauf des Meldezeitraums (Kalenderjahr) endet am 31. Dezember des zehnten Folgejahres; ab dem folgenden Tag ist zu löschen. Kollidierende Pflichten sind separat zu klären; es gibt keine automatische Löschung.
* **Annahme** (`mitteilungsfrist`, `meldefrist`) — Krypto-MPfG § 17 Abs 2 und § 19 Abs 2. Das Datum (1. Oktober beziehungsweise 31. Juli des Folgejahres) rückt nach § 108 Abs 3 BAO auf den nächsten Werktag, wenn es auf einen freien Tag fällt. Ob die BAO-Regel für diese Fristen gilt, ist vorab zu klären; der Kalender ist Parameter.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026, dieses Modul): 254 Mutanten, 186 gültig, 170 getötet, 16 überlebt, 68 ungültig (Fehler in einer Definition). Alle 16 Überlebenden ändern nur Kennungen, Monat oder Jahr in den Testwerten `g`, `a`, `b`, `gruppe`, `zeile` und `probe`; keine Rechen- oder Prüfregel ist betroffen. Satz ohne brechenden Mutanten: `verspaetet_nie_befreit` (Folgerung aus der Fallunterscheidung der Befreiung). Definitionen ohne Killer: keine. Nicht mutiert: `beispielKalender`.

## Nicht modelliert

* Kursbeschaffung, automatische Transaktionsklassifikation, Registrierung und tatsächliche Übermittlung oder Löschung; die Befreiungsfälle nach § 16 Abs 2 bis 6; der Inhalt des Steuerreportings.
-/
-- Modultabelle: Kapitalerträge und Kryptomeldungen | `pauschal_vor_pool`, `mengenbilanz`, `anspruch_nur_wenn`, `vermerk_nur_in_drei_berichten`, `befreit_nur_wenn`, `verspaetet_nie_befreit`, `meldefrist_nicht_vor_31_juli`, `massenzahlung_nur_ueber_grenze`, `meldung_nur_im_teilnehmerstaat`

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

/-- Ausgang der Aufteilung. Jeder Grund für „keine Aufteilung“ ist ein eigener Fall. -/
inductive Zweifel where
  /-- Menge null oder ein Pool mit Kosten ohne Menge. -/
  | eingabeUngueltig
  /-- Es wird mehr veräußert, als pauschale Menge und Pool zusammen enthalten. -/
  | poolReichtNicht
  | aufteilung (a : Aufteilung)
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Im Zweifel gelten die pauschal angesetzten Einheiten zuerst als veräußert, der Rest kommt aus dem Durchschnittspool.
    @key 20012106/p2/abs3 -/
def imZweifel (pool : Bestand) (pauschal menge : Nat) : Zweifel :=
  if menge = 0 ∨ (pool.menge = 0 ∧ pool.kosten ≠ 0) then .eingabeUngueltig else
    let zuerst := min pauschal menge
    if zuerst = menge then .aufteilung ⟨zuerst,pauschal - zuerst,0,pool⟩ else
      match verkauf pool (menge - zuerst) with
      | none => .poolReichtNicht
      | some (kosten,rest) => .aufteilung ⟨zuerst,pauschal - zuerst,kosten,rest⟩

/-- Die pauschale Menge wird zuerst verbraucht, und solange sie für die Veräußerung reicht, bleibt der Durchschnittspool unberührt. -/
theorem pauschal_vor_pool (pool : Bestand) (pauschal menge : Nat) (a : Aufteilung)
    (h : imZweifel pool pauschal menge = .aufteilung a) :
    a.pauschalAbgang = min pauschal menge ∧ a.pauschalRest = pauschal - min pauschal menge ∧
      (menge ≤ pauschal → a.poolKostenAbgang = 0 ∧ a.poolRest = pool) := by
  unfold imZweifel at h
  by_cases c1 : (menge = 0 ∨ (pool.menge = 0 ∧ pool.kosten ≠ 0))
  · simp [c1] at h
  · by_cases c2 : min pauschal menge = menge
    · simp [c1, c2] at h
      subst h
      refine ⟨by simp [c2], by simp [c2], fun _ => ⟨rfl, rfl⟩⟩
    · simp only [c1, c2] at h
      cases hv : verkauf pool (menge - min pauschal menge) with
      | none => simp [hv] at h
      | some p =>
        simp [hv] at h
        subst h
        refine ⟨rfl, rfl, fun hm => absurd (by omega) c2⟩

/-- Die Mengenbilanz: pauschale Einheiten und die dem Pool entnommenen Einheiten ergeben die veräußerte Menge. -/
theorem mengenbilanz (pool : Bestand) (pauschal menge : Nat) (a : Aufteilung)
    (h : imZweifel pool pauschal menge = .aufteilung a) :
    a.pauschalAbgang + (pool.menge - a.poolRest.menge) = menge := by
  unfold imZweifel at h
  by_cases c1 : (menge = 0 ∨ (pool.menge = 0 ∧ pool.kosten ≠ 0))
  · simp [c1] at h
  · by_cases c2 : min pauschal menge = menge
    · simp [c1, c2] at h
      subst h
      simp
    · simp only [c1, c2] at h
      cases hv : verkauf pool (menge - min pauschal menge) with
      | none => simp [hv] at h
      | some p =>
        simp [hv] at h
        subst h
        unfold verkauf at hv
        split at hv
        · rename_i hle
          cases hv
          simp
          omega
        · cases hv

example : imZweifel ⟨3,135000⟩ 2 3 = .aufteilung ⟨2,0,45000,⟨2,90000⟩⟩ ∧
  imZweifel ⟨3,135000⟩ 2 1 = .aufteilung ⟨1,1,0,⟨3,135000⟩⟩ ∧
  imZweifel ⟨3,135000⟩ 2 0 = .eingabeUngueltig ∧
  imZweifel ⟨0,5⟩ 2 3 = .eingabeUngueltig ∧
  imZweifel ⟨0,0⟩ 2 3 = .poolReichtNicht ∧
  imZweifel ⟨3,135000⟩ 2 6 = .poolReichtNicht := by decide
end AustrianLawLean.KryptoKosten

namespace AustrianLawLean.Kapitalbericht

/- SteuerreportingVO 20012661 §§ 1, 2 Abs. 1, 5.
   Abzugsverpflichteter nach § 95 Abs. 2 vorausgesetzt. Nur nomineller
   Regeltermin, keine Rückdatierung der Leistungspflicht bei späterer Anforderung. -/

/-- Grund, aus dem kein Anspruch auf ein Steuerreporting besteht. Bei mehreren Gründen gilt der erste in dieser Reihenfolge. -/
inductive Grund where
  | nichtVerlangt | jahrNichtAbgeschlossen | ausserhalbFuenfJahre | schuldnerAusgenommen | keineNatuerlichePerson
  deriving DecidableEq, Repr

inductive Antwort where
  /-- Das Kalenderjahr liegt vor dem Beginn der Verordnung (Kalenderjahr 2025). -/
  | ausserhalb
  | keinAnspruch (grund : Grund)
  | ausstellen (regeltermin : AustrianLawLean.Grundlagen.Datum)
  deriving DecidableEq, Repr

/-- Anspruch auf ein Steuerreporting für das `jahr`, `heute` ist das Kalenderjahr der Anfrage. Der Anspruch besteht auf Verlangen, für abgeschlossene
    Kalenderjahre (Abs 1 Satz 1) und für die vergangenen fünf Kalenderjahre (Abs 3 Satz 2), nicht für Schuldner von Einkünften nach § 27 Abs 2 Z 1
    (Abs 1 Satz 2) und nur für unbeschränkt steuerpflichtige natürliche Personen (Abs 2); es ist bis zum 31. März des Folgejahres bereitzustellen (Abs 3 Satz 1).

    Annahme — SteuerreportingVO §§ 1 und 5. Der 31. März des Folgejahres ist der nominelle Regeltermin als Datum.
    @key 20012661/p1/abs1/satz1, 20012661/p1/abs1/satz2, 20012661/p1/abs2, 20012661/p1/abs3/satz1, 20012661/p1/abs3/satz2, 20012661/p5/t1 -/
def anfrage (jahr heute : Nat) (verlangt natuerlichUnbeschraenkt schuldnerNachParagraph27Abs2Z1 : Bool) : Antwort :=
  if jahr < 2025 then .ausserhalb
  else if !verlangt then .keinAnspruch .nichtVerlangt
  else if heute ≤ jahr then .keinAnspruch .jahrNichtAbgeschlossen
  else if jahr + 5 < heute then .keinAnspruch .ausserhalbFuenfJahre
  else if schuldnerNachParagraph27Abs2Z1 then .keinAnspruch .schuldnerAusgenommen
  else if !natuerlichUnbeschraenkt then .keinAnspruch .keineNatuerlichePerson
  else .ausstellen ⟨jahr+1,3,31⟩

/-- Ein Steuerreporting wird nur ausgestellt, wenn es verlangt wird, das Jahr abgeschlossen und höchstens fünf Jahre vergangen sind, der Empfänger eine unbeschränkt
    steuerpflichtige natürliche Person und der Schuldner nicht nach § 27 Abs 2 Z 1 ausgenommen ist. -/
theorem anspruch_nur_wenn (jahr heute : Nat) (v n s : Bool) (t : AustrianLawLean.Grundlagen.Datum)
    (h : anfrage jahr heute v n s = .ausstellen t) :
    2025 ≤ jahr ∧ v = true ∧ jahr < heute ∧ heute ≤ jahr + 5 ∧ s = false ∧ n = true := by
  unfold anfrage at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · cases h
        · split at h
          · cases h
          · split at h
            · cases h
            · rename_i h1 h2 h3 h4 h5 h6
              simp at h1 h2 h3 h4 h5 h6
              refine ⟨by omega, h2, by omega, by omega, h5, h6⟩

/-- Ausgang des Korrekturvermerks. -/
inductive Vermerk where
  /-- Ursprung, Folgebericht oder Bericht vor 2025 oder der erste Folgebericht nicht nach dem Ursprung. -/
  | ausserhalbModell
  | vermerken
  | keinVermerk
  deriving DecidableEq, Repr

/-- Nachträgliche Korrekturen sind auf den Steuerreportings der folgenden drei Kalenderjahre zu vermerken. Das erste betroffene, noch auszustellende Folge-Reporting ist
    vorab festzulegen. Keine Rückwirkung auf bereits erstellte Berichte.
    @key 20012661/p1/abs3/satz3 -/
def korrekturVermerk (ursprung ersterFolgebericht bericht : Nat) : Vermerk :=
  if ursprung < 2025 || ersterFolgebericht ≤ ursprung || bericht < 2025 then .ausserhalbModell
  else if ersterFolgebericht ≤ bericht && bericht < ersterFolgebericht + 3 then .vermerken else .keinVermerk

/-- Ein Vermerk gehört nur auf einen der drei Berichte ab dem ersten Folgebericht. -/
theorem vermerk_nur_in_drei_berichten (u e b : Nat) (h : korrekturVermerk u e b = .vermerken) :
    e ≤ b ∧ b < e + 3 := by
  unfold korrekturVermerk at h
  split at h
  · cases h
  · split at h
    · rename_i h1 h2
      simpa using h2
    · cases h

example : anfrage 2025 2030 true true false = .ausstellen ⟨2026,3,31⟩ ∧
  anfrage 2025 2031 true true false = .keinAnspruch .ausserhalbFuenfJahre ∧
  anfrage 2025 2025 true true false = .keinAnspruch .jahrNichtAbgeschlossen ∧
  anfrage 2025 2026 false true false = .keinAnspruch .nichtVerlangt ∧
  anfrage 2025 2026 true true true = .keinAnspruch .schuldnerAusgenommen ∧
  anfrage 2025 2026 true false false = .keinAnspruch .keineNatuerlichePerson ∧
  anfrage 2024 2026 true true false = .ausserhalb ∧
  korrekturVermerk 2022 2023 2024 = .ausserhalbModell ∧
  korrekturVermerk 2025 2028 2026 = .keinVermerk ∧
  korrekturVermerk 2025 2028 2030 = .vermerken ∧ korrekturVermerk 2025 2028 2031 = .keinVermerk ∧
  korrekturVermerk 2024 2026 2026 = .ausserhalbModell ∧ korrekturVermerk 2025 2026 2024 = .ausserhalbModell ∧
  korrekturVermerk 2025 2026 2025 = .keinVermerk ∧ korrekturVermerk 2026 2026 2030 = .ausserhalbModell ∧
  korrekturVermerk 2026 2026 2026 = .ausserhalbModell ∧ korrekturVermerk 2025 2026 2026 = .vermerken := by decide
end AustrianLawLean.Kapitalbericht

namespace AustrianLawLean.Kryptowertmeldung
open AustrianLawLean AustrianLawLean.Grundlagen
open AustrianLawLean.AVG.Fristen (Kalender)
/- Krypto-MPfG 20013064 §§ 4,16–20,39,46, VO 20013076 §§ 1–2.
   Bereits geprüfte Anbieter- und Nutzerzuordnung. Keine Übermittlung.
   Für Fiat-Geschäfte alle Transaktionen einer Richtung vor Währungsaufteilung
   gemeinsam einreichen. Einheiten je Asset und Währung einheitlich skaliert.
   Angaben zur Umrechnung beziehen sich auf den jeweiligen Transaktionszeitpunkt. -/

/-- Der Gruppenschlüssel, den die Fiat- und die Marktwertmeldung gemeinsam haben: Anbieter, Nutzer, Meldejahr, vollständiger Name des Kryptowerts und seine Art.
    Die Art folgt § 4 Abs 2 (Kryptowerte ohne digitale Zentralbankwährung, elektronisches Geld und nicht zahlungsfähige Werte).
    @key 20013064/p4/abs2, 20013064/p4/abs3, 20013064/p4/abs6 -/
inductive Assetart where | meldepflichtig | zentralbank | eGeld | ungeeignet | offen
  deriving DecidableEq, Repr

structure Schluessel where
  anbieter : Nat
  nutzer : Nat
  jahr : Nat
  vollerName : String
  assetart : Assetart
  deriving DecidableEq, Repr

inductive Richtung where | kauf | verkauf deriving DecidableEq, Repr

/-- Gruppe der Fiat-Geschäfte (§ 18 Abs 1 Z 3 lit b für Erwerbe und lit c für Veräußerungen gegen eine FIAT-Währung).
    @key 20013064/p18/abs1/z3/litb, 20013064/p18/abs1/z3/litc -/
structure Gruppe extends Schluessel where
  art : Richtung
  deriving DecidableEq, Repr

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

/-- Grund, aus dem eine Aggregation abgewiesen wird. Bei mehreren Gründen gilt der erste in der Reihenfolge der Prüfung. -/
inductive Abweisung where
  | keineZeilen | unvollstaendig | keinTeilnehmerstaat | vorInkrafttreten | nameLeer | assetNichtMeldepflichtig
  | zielLeer | zeileUngueltig | idDoppelt | zielNichtZahlungswaehrung | umrechnungFehlt
  deriving DecidableEq, Repr

inductive Aggregat where
  | abgewiesen (grund : Abweisung)
  | summe (s : Summe)
  deriving DecidableEq, Repr

/-- Betrag einer Zeile in der Zielwährung: der Bruttobetrag, wenn die Zeile schon in der Zielwährung lautet, sonst der vorab umgerechnete Wert. -/
private def betrag (ziel : String) (x : Zeile) : Option Nat :=
  if x.fiat == ziel then some x.brutto else
    match x.umgerechnet with
    | some (waehrung, wert) => if waehrung == ziel && wert > 0 then some wert else none
    | none => none

/-- Aggregation der Fiat-Geschäfte einer Gruppe. Lautet alles auf eine Währung, wird in ihr gemeldet (Abs 2 Satz 2); bei mehreren Währungen wird in die Zielwährung
    umgerechnet (Satz 3). Die Meldung betrifft nur teilnehmende Staaten (§ 19 Abs 3) und erste Meldezeiträume ab 2026 (§ 46 Abs 1).

    Annahme — Krypto-MPfG § 18. Fiat- und Marktwertgruppen haben getrennte Schlüssel. Leere Namen oder reine Leerzeichen werden abgewiesen. Die Identität des Kryptowerts muss vorher feststehen.
    @key 20013064/p18/abs2/satz2, 20013064/p18/abs2/satz3, 20013064/p18/abs2/satz4, 20013064/p19/abs1, 20013064/p19/abs3, 20013064/p46/abs1, 20013064/p46/abs2 -/
def aggregat (g : Gruppe) (ziel : String) (xs : List Zeile)
    (vollstaendig teilnehmerstaat : Bool) : Aggregat :=
  match xs.head? with
  | none => .abgewiesen .keineZeilen
  | some erste =>
    if !vollstaendig then .abgewiesen .unvollstaendig
    else if !teilnehmerstaat then .abgewiesen .keinTeilnehmerstaat
    else if g.jahr < 2026 then .abgewiesen .vorInkrafttreten
    else if g.vollerName.toList.all Char.isWhitespace then .abgewiesen .nameLeer
    else if g.assetart != .meldepflichtig then .abgewiesen .assetNichtMeldepflichtig
    else if ziel.toList.all Char.isWhitespace then .abgewiesen .zielLeer
    else if xs.any (fun x => x.gruppe != g || x.menge == 0 || x.brutto == 0 || x.fiat.toList.all Char.isWhitespace)
      then .abgewiesen .zeileUngueltig
    else if !(xs.map Zeile.id).Nodup then .abgewiesen .idDoppelt
    else if !(xs.any fun x => x.fiat != erste.fiat) && erste.fiat != ziel then .abgewiesen .zielNichtZahlungswaehrung
    else match xs.mapM (betrag ziel) with
      | none => .abgewiesen .umrechnungFehlt
      | some werte => .summe ⟨g,ziel,werte.sum,(xs.map Zeile.menge).sum,xs.length⟩

/-- Hindernis für die Befreiung von der Meldepflicht im Inland. -/
inductive Hindernis where
  | ansaessigkeitOderRang | auslandNichtErfuellt | webserviceOderPflichtangaben | nachweisAuslandFehlt | mitteilungVerspaetet
  deriving DecidableEq, Repr

inductive Befreiung where
  /-- Meldezeitraum vor 2026. -/
  | ausserhalbZeitraum
  /-- Das Datum der Mitteilung ist ungültig oder vor 2000. -/
  | eingabeUngueltig
  | befreit
  | nichtBefreit (gruende : List Hindernis)
  deriving DecidableEq, Repr

/-- Das Ende der Frist für die Mitteilung: der 1. Oktober des Folgejahres des Meldezeitraums, nach § 108 Abs 3 BAO auf den nächsten Werktag verschoben, wenn er auf einen freien Tag fällt.
    @key 20013064/p17/abs2, 10003940/p108/abs3 -/
def mitteilungsfrist (k : Kalender) (jahr : Nat) : Nat :=
  BAO.Fristen.fristEnde k (.tage 0) ⟨jahr+1,10,1⟩

/-- Nur § 16 Abs. 1. Ansässigkeit, Rang und Erfüllung im anderen Staat
    vorab geprüft. Mitteilung via FinanzOnline-Webservice, Nachweis über die fristgerechte
    Auslandsmeldung gesondert bestätigt. Die Frist der Mitteilung wird gerechnet: Der Tag der Mitteilung darf nicht nach `mitteilungsfrist` liegen.
    @key 20013064/p16/abs1, 20013064/p17/abs1, 20013064/p17/abs3, 20013076/p2/abs2/satz1 -/
def befreiungAbs1 (k : Kalender) (jahr : Nat) (mitteilung : Datum)
    (ansaessigkeitUndRang auslandErfuellt webserviceMitPflichtangaben nachweisAuslandFristgerecht : Bool) : Befreiung :=
  if jahr < 2026 then .ausserhalbZeitraum
  else if !mitteilung.gueltig || mitteilung.jahr < 2000 then .eingabeUngueltig
  else
    let gruende : List Hindernis :=
      (if ansaessigkeitUndRang then [] else [.ansaessigkeitOderRang]) ++
      (if auslandErfuellt then [] else [.auslandNichtErfuellt]) ++
      (if webserviceMitPflichtangaben then [] else [.webserviceOderPflichtangaben]) ++
      (if nachweisAuslandFristgerecht then [] else [.nachweisAuslandFehlt]) ++
      (if mitteilung.toTag ≤ mitteilungsfrist k jahr then [] else [.mitteilungVerspaetet])
    if gruende.isEmpty then .befreit else .nichtBefreit gruende

/-- Befreit ist nur, wer ansässig ist und den Vorrang hat, im anderen Staat erfüllt, per Webservice mit Pflichtangaben mitteilt, den Nachweis erbringt und die Mitteilung
    bis zum Fristende einreicht. -/
theorem befreit_nur_wenn (k : Kalender) (jahr : Nat) (m : Datum) (a b c d : Bool)
    (h : befreiungAbs1 k jahr m a b c d = .befreit) :
    2026 ≤ jahr ∧ a = true ∧ b = true ∧ c = true ∧ d = true ∧ m.toTag ≤ mitteilungsfrist k jahr := by
  unfold befreiungAbs1 at h
  by_cases h1 : jahr < 2026
  · simp [h1] at h
  · by_cases h2 : (!m.gueltig || decide (m.jahr < 2000)) = true
    · simp [h1, h2] at h
    · by_cases h3 : m.toTag ≤ mitteilungsfrist k jahr
      · cases a <;> cases b <;> cases c <;> cases d <;> simp [h1, h2, h3] at h ⊢ <;> omega
      · cases a <;> cases b <;> cases c <;> cases d <;> simp [h1, h2, h3] at h

/-- Eine verspätete Mitteilung befreit nie. -/
theorem verspaetet_nie_befreit (k : Kalender) (jahr : Nat) (m : Datum) (a b c d : Bool)
    (hv : mitteilungsfrist k jahr < m.toTag) : befreiungAbs1 k jahr m a b c d ≠ .befreit := by
  intro h
  have := (befreit_nur_wenn k jahr m a b c d h).2.2.2.2.2
  omega

/-- Ausgang der Terminrechnung. -/
inductive Termin where
  | vorInkrafttreten
  | am (d : Datum)
  deriving DecidableEq, Repr

/-- Das Ende der Frist für die Meldung: der 31. Juli des Folgejahres des Meldezeitraums, nach § 108 Abs 3 BAO auf den nächsten Werktag verschoben, wenn er auf einen freien Tag fällt.
    @key 20013064/p19/abs2/satz1 -/
def meldefrist (k : Kalender) (jahr : Nat) : Nat :=
  BAO.Fristen.fristEnde k (.tage 0) ⟨jahr+1,7,31⟩

/-- Die Verschiebung nach § 108 Abs 3 BAO rückt den Meldetermin nie vor den 31. Juli. -/
theorem meldefrist_nicht_vor_31_juli (k : Kalender) (jahr : Nat) :
    (Datum.toTag ⟨jahr+1,7,31⟩) ≤ meldefrist k jahr := by
  simpa [meldefrist, BAO.Fristen.rohEnde] using BAO.Fristen.fristEnde_ge_rohEnde k (.tage 0) ⟨jahr+1,7,31⟩

/-- Der Meldetermin als Datum (ab dem Meldezeitraum 2026). -/
def termin (k : Kalender) (jahr : Nat) : Termin :=
  if jahr < 2026 then .vorInkrafttreten else .am (Datum.ofTag (meldefrist k jahr))

/-- Ausgang der Löschfrist. -/
inductive Loeschung where
  | vorInkrafttreten
  /-- Ende der Frist von zehn Jahren; ab dem Folgetag ist zu löschen. -/
  | frist (ende : Datum)
  deriving DecidableEq, Repr

/-- §§ 20 Abs. 4 und 39 nur für Meldedaten bzw. Verfahrensdokumentation. Der Meldezeitraum endet am 31. Dezember des `jahr`; zehn Jahre danach endet die Frist am 31. Dezember des zehnten Folgejahres.
    Kollidierende Pflichten separat klären. Keine automatische Löschung.
    @key 20013064/p20/abs4, 20013064/p39/t1 -/
def loeschfristEnde (jahr : Nat) : Loeschung :=
  if jahr < 2026 then .vorInkrafttreten else .frist ⟨jahr+10,12,31⟩

private def g : Gruppe := ⟨⟨1,2,2026,"Bitcoin",.meldepflichtig⟩,.verkauf⟩
private def a : Zeile := ⟨1,g,"EUR",60000,1,none⟩
private def b : Zeile := ⟨2,g,"USD",120000,2,some ("EUR",110000)⟩
private def beispielKalender : Kalender := {}
example : aggregat g "EUR" [a,b] true true = .summe ⟨g,"EUR",170000,3,2⟩ ∧
  aggregat g "EUR" [a,b] true true = aggregat g "EUR" [b,a] true true ∧
  aggregat g "EUR" [a,{b with umgerechnet := none}] true true = .abgewiesen .umrechnungFehlt ∧
  aggregat g "EUR" [a,a] true true = .abgewiesen .idDoppelt ∧
  aggregat g "EUR" [a] true false = .abgewiesen .keinTeilnehmerstaat ∧
  aggregat g "EUR" [a] false true = .abgewiesen .unvollstaendig ∧
  aggregat g "EUR" [] true true = .abgewiesen .keineZeilen ∧
  aggregat g "EUR" [{a with brutto := 0}] true true = .abgewiesen .zeileUngueltig ∧
  aggregat ⟨⟨1,2,2025,"Bitcoin",.meldepflichtig⟩,.verkauf⟩ "EUR" [a] true true = .abgewiesen .vorInkrafttreten ∧
  aggregat ⟨⟨1,2,2026," ",.meldepflichtig⟩,.verkauf⟩ "EUR" [a] true true = .abgewiesen .nameLeer ∧
  aggregat ⟨⟨1,2,2026,"Bitcoin",.eGeld⟩,.verkauf⟩ "EUR" [a] true true = .abgewiesen .assetNichtMeldepflichtig ∧
  aggregat g " " [a] true true = .abgewiesen .zielLeer ∧
  aggregat g "EUR" [b] true true = .abgewiesen .zielNichtZahlungswaehrung ∧
  aggregat g "USD" [b] true true = .summe ⟨g,"USD",120000,2,1⟩ ∧
  aggregat g "EUR" [a,{b with umgerechnet := some ("EUR",1)}] true true = .summe ⟨g,"EUR",60001,3,2⟩ ∧
  aggregat g "EUR" [a,{b with umgerechnet := some ("EUR",0)}] true true = .abgewiesen .umrechnungFehlt ∧
  aggregat g "EUR" [a,{b with umgerechnet := some ("USD",110000)}] true true = .abgewiesen .umrechnungFehlt ∧
  aggregat g "EUR" [{a with gruppe := ⟨⟨1,2,2027,"Bitcoin",.meldepflichtig⟩,.verkauf⟩}] true true = .abgewiesen .zeileUngueltig ∧
  aggregat g "EUR" [{a with menge := 0}] true true = .abgewiesen .zeileUngueltig := by decide

example : befreiungAbs1 beispielKalender 2026 ⟨2027,10,1⟩ true true true true = .befreit ∧
  befreiungAbs1 beispielKalender 2026 ⟨2027,10,2⟩ true true true true = .nichtBefreit [.mitteilungVerspaetet] ∧
  befreiungAbs1 beispielKalender 2026 ⟨2027,10,1⟩ false true true false =
    .nichtBefreit [.ansaessigkeitOderRang, .nachweisAuslandFehlt] ∧
  befreiungAbs1 beispielKalender 2025 ⟨2026,10,1⟩ true true true true = .ausserhalbZeitraum ∧
  befreiungAbs1 beispielKalender 2026 ⟨2027,2,30⟩ true true true true = .eingabeUngueltig ∧
  befreiungAbs1 beispielKalender 2026 ⟨1999,10,1⟩ true true true true = .eingabeUngueltig := by decide +kernel

example : mitteilungsfrist beispielKalender 2027 = Datum.toTag ⟨2028,10,2⟩ ∧
  mitteilungsfrist beispielKalender 2026 = Datum.toTag ⟨2027,10,1⟩ := by decide +kernel

example : termin beispielKalender 2025 = .vorInkrafttreten ∧ termin beispielKalender 2026 = .am ⟨2027,8,2⟩ ∧
  termin beispielKalender 2027 = .am ⟨2028,7,31⟩ ∧
  loeschfristEnde 2026 = .frist ⟨2036,12,31⟩ ∧ loeschfristEnde 2025 = .vorInkrafttreten := by decide +kernel
end AustrianLawLean.Kryptowertmeldung

namespace AustrianLawLean.EStG.KapitalUndKryptomeldung
open AustrianLawLean AustrianLawLean.Grundlagen
/- Krypto-MPfG §§ 18 Abs. 1 Z 3 lit. d–i, 19 Abs. 3, 20 Abs. 1.
   Die Bewertung nach § 18 Abs. 2–4 einschließlich der subsidiären Methoden
   und ihrer Dokumentation erfolgt vorab. Für lit. d–i dieselbe Fiatwährung
   und Skalierung verwenden, jeweils zum Transaktionszeitpunkt. Pro Kategorie, Asset, Jahr,
   Nutzer und Anbieter getrennt. lit. i ist eine zusätzliche Auswertung. -/

/-- Die Kategorie der Marktwertmeldung: Tausch (Erwerb) lit d, Tausch (Veräußerung) lit e, Massenzahlung lit f, Eingang lit g, Ausgang lit h, unbekannte Adresse lit i. Die Begriffe
    Tauschgeschäft, Übertragung und Massenzahlungstransaktion stehen in § 6 Abs 1 bis 4.
    @key 20013064/p18/abs1/z3/litd, 20013064/p18/abs1/z3/lite, 20013064/p18/abs1/z3/litf, 20013064/p18/abs1/z3/litg, 20013064/p18/abs1/z3/lith, 20013064/p18/abs1/z3/liti, 20013064/p6/abs1, 20013064/p6/abs2, 20013064/p6/abs3 -/
inductive Kategorie where
  | tauschErwerb | tauschVerkauf | massenzahlung
  | eingang (art : Option String) | ausgang (art : Option String) | adresseUnbekannt
  deriving DecidableEq, Repr

structure Gruppe extends Kryptowertmeldung.Schluessel where
  fiat : String
  art : Kategorie
  deriving DecidableEq, Repr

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

/-- Schwelle der Massenzahlungstransaktion in US-Cent: mehr als 50 000 US-Dollar.
    @key 20013064/p6/abs4 -/
def massenzahlungGrenzeUSCent : Nat := 5000000

/-- Ein Posten passt in seine Kategorie: Eine Massenzahlung hat einen Marktwert und einen Waren- oder Dienstleistungswert über der Schwelle, Eingang und Ausgang
    mit Übertragungsart brauchen eine nichtleere Art. -/
def passend (x : Posten) : Bool :=
  match x.gruppe.art with
  | .massenzahlung => x.marktwert > 0 && x.warenOderDienstleistungswertUSCent.getD 0 > massenzahlungGrenzeUSCent
  | .eingang (some art) | .ausgang (some art) => art.toList.any (fun c => !c.isWhitespace)
  | _ => true

/-- Grund, aus dem ein Marktbericht abgewiesen wird. Bei mehreren Gründen gilt der erste in der Reihenfolge der Prüfung. -/
inductive Ablehnung where
  | unvollstaendig | assetNichtMeldepflichtig | keinePosten | vorInkrafttreten | nameLeer | fiatLeer
  | postenFremdeGruppe | postenOhneEinheiten | postenNichtPassend | idDoppelt | keinTeilnehmerstaat
  deriving DecidableEq, Repr

inductive Marktergebnis where
  | abgewiesen (grund : Ablehnung)
  | bericht (b : Marktbericht)
  deriving DecidableEq, Repr

/-- Interne Auswertung auch für nicht meldepflichtige Kunden. Die Rohdaten
    aller Kunden bleiben gesondert erhalten, auch bei ungültiger Gruppe.

    Modellgrenze — Krypto-MPfG §§ 18–20. Interne Ermittlung und Weitergabe haben unterschiedliche
    Voraussetzungen. Massenzahlungen aus lit. f sind vor der Zuordnung zu lit. h auszuscheiden.
    @key 20013064/p20/abs1 -/
def internerMarktbericht (g : Gruppe) (xs : List Posten) (vollstaendig : Bool) : Marktergebnis :=
  if !vollstaendig then .abgewiesen .unvollstaendig
  else if g.assetart != .meldepflichtig then .abgewiesen .assetNichtMeldepflichtig
  else if xs.isEmpty then .abgewiesen .keinePosten
  else if g.jahr < 2026 then .abgewiesen .vorInkrafttreten
  else if g.vollerName.toList.all Char.isWhitespace then .abgewiesen .nameLeer
  else if g.fiat.toList.all Char.isWhitespace then .abgewiesen .fiatLeer
  else if xs.any (fun x => x.gruppe != g) then .abgewiesen .postenFremdeGruppe
  else if xs.any (fun x => x.einheiten == 0) then .abgewiesen .postenOhneEinheiten
  else if xs.any (fun x => !passend x) then .abgewiesen .postenNichtPassend
  else if (xs.map Posten.id).Nodup then
    .bericht ⟨g,(xs.map Posten.marktwert).sum,(xs.map Posten.einheiten).sum,
      if g.art == .adresseUnbekannt then none else some xs.length⟩
  else .abgewiesen .idDoppelt

/-- Der Marktbericht für die Meldung: Meldepflichtig sind nur Informationen betreffend teilnehmende Staaten (§ 19 Abs 3).
    @key 20013064/p19/abs3 -/
def marktbericht (g : Gruppe) (xs : List Posten) (vollstaendig meldepflichtigTeilnehmerstaat : Bool) : Marktergebnis :=
  if meldepflichtigTeilnehmerstaat then internerMarktbericht g xs vollstaendig else .abgewiesen .keinTeilnehmerstaat

/-- Ein Marktbericht für die Meldung entsteht nur für teilnehmende Staaten. -/
theorem meldung_nur_im_teilnehmerstaat (g : Gruppe) (xs : List Posten) (v t : Bool) (b : Marktbericht)
    (h : marktbericht g xs v t = .bericht b) : t = true := by
  cases t
  · simp [marktbericht] at h
  · rfl

/-- Ein Bericht entsteht nur, wenn alle Posten zur Gruppe gehören und in ihre Kategorie passen. -/
theorem bericht_bedingungen (g : Gruppe) (xs : List Posten) (v : Bool) (b : Marktbericht)
    (h : internerMarktbericht g xs v = .bericht b) :
    xs.any (fun x => x.gruppe != g) = false ∧ xs.any (fun x => !passend x) = false := by
  unfold internerMarktbericht at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h
      · split at h
        · cases h
        · split at h
          · cases h
          · split at h
            · cases h
            · split at h
              · cases h
              · rename_i hA
                split at h
                · cases h
                · split at h
                  · cases h
                  · rename_i hC
                    exact ⟨by simpa using hA, by simpa using hC⟩

/-- Eine Massenzahlung erscheint nur, wenn jeder Posten einen Waren- oder Dienstleistungswert über 50 000 US-Dollar hat. -/
theorem massenzahlung_nur_ueber_grenze (g : Gruppe) (xs : List Posten) (v : Bool) (b : Marktbericht)
    (hg : g.art = .massenzahlung) (h : internerMarktbericht g xs v = .bericht b) :
    ∀ x ∈ xs, massenzahlungGrenzeUSCent < x.warenOderDienstleistungswertUSCent.getD 0 := by
  intro x hx
  obtain ⟨hA, hC⟩ := bericht_bedingungen g xs v b h
  have hp : passend x = true := by
    by_cases c : passend x = true
    · exact c
    · exfalso
      have c' : passend x = false := by simpa using c
      have hany : (xs.any (fun x => !passend x)) = true :=
        List.any_eq_true.mpr ⟨x, hx, by simp [c']⟩
      rw [hany] at hC
      cases hC
  have hgx : x.gruppe = g := by
    by_cases c : x.gruppe = g
    · exact c
    · exfalso
      have hany : (xs.any (fun x => x.gruppe != g)) = true :=
        List.any_eq_true.mpr ⟨x, hx, by simpa using c⟩
      rw [hany] at hA
      cases hA
  unfold passend at hp
  rw [hgx, hg] at hp
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hp
  exact hp.2

private def gruppe : Gruppe := ⟨⟨1,2,2026,"Bitcoin",.meldepflichtig⟩,"EUR",.adresseUnbekannt⟩
private def zeile : Posten := ⟨7,gruppe,60000,1,none⟩
example : marktbericht gruppe [zeile] true true = .bericht ⟨gruppe,60000,1,none⟩ ∧
  marktbericht gruppe [zeile,zeile] true true = .abgewiesen .idDoppelt ∧
  marktbericht gruppe [zeile] true false = .abgewiesen .keinTeilnehmerstaat ∧
  marktbericht {gruppe with art := .ausgang none} [zeile] true true = .abgewiesen .postenFremdeGruppe := by decide +kernel

private def probe (art : Kategorie) (usd wert : Nat) :=
  let g := {gruppe with art}
  internerMarktbericht g [⟨1,g,wert,1,some usd⟩] true

example : internerMarktbericht gruppe [zeile] true = .bericht ⟨gruppe,60000,1,none⟩ ∧
  probe (.eingang (some "")) 0 1 = .abgewiesen .postenNichtPassend ∧
  probe (.ausgang (some " ")) 0 1 = .abgewiesen .postenNichtPassend ∧
  probe .massenzahlung 5000000 1 = .abgewiesen .postenNichtPassend ∧
  probe .massenzahlung 5000001 0 = .abgewiesen .postenNichtPassend ∧
  (match probe .massenzahlung 5000001 5000001 with | .bericht _ => true | .abgewiesen _ => false) = true ∧
  internerMarktbericht gruppe [zeile] false = .abgewiesen .unvollstaendig ∧
  internerMarktbericht gruppe [] true = .abgewiesen .keinePosten ∧
  internerMarktbericht gruppe [{zeile with einheiten := 0}] true = .abgewiesen .postenOhneEinheiten ∧
  internerMarktbericht {gruppe with fiat := " "} [{zeile with gruppe := {gruppe with fiat := " "}}] true = .abgewiesen .fiatLeer ∧
  (match probe .massenzahlung 5000001 1 with | .bericht _ => true | .abgewiesen _ => false) = true ∧
  internerMarktbericht ⟨⟨1,2,2025,"Bitcoin",.meldepflichtig⟩,"EUR",.adresseUnbekannt⟩
    [{zeile with gruppe := ⟨⟨1,2,2025,"Bitcoin",.meldepflichtig⟩,"EUR",.adresseUnbekannt⟩}] true = .abgewiesen .vorInkrafttreten ∧
  internerMarktbericht {gruppe with art := .ausgang none} [{zeile with gruppe := {gruppe with art := .ausgang none}}] true =
    .bericht ⟨{gruppe with art := .ausgang none},60000,1,some 1⟩ := by decide +kernel
end AustrianLawLean.EStG.KapitalUndKryptomeldung
