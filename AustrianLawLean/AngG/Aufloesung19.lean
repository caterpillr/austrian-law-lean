import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.DienstvertragAufloesung

/-!
# Befristung, Rücktritt, Entschädigung und Fristen bei der Auflösung (§§ 19, 21, 24, 28–32, 34 AngG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AngG (Gesetzesnummer `10008069`): § 19, Art. 1 § 21 (`NOR12092390`), Art. 1 § 24 (`NOR12092393`), Art. 1 § 28 (`NOR12092397`), Art. 1 § 29 (`NOR12092398`), Art. 1 § 30 (`NOR40119877`), Art. 1 § 31 (`NOR40119878`), Art. 1 § 32 (`NOR12092401`), Art. 1 § 34 (`NOR12092403`).

Zitate:
* **§ 19 Abs 2 AngG** (`NOR12092388`): „Ein Dienstverhältnis auf Probe kann nur für die Höchstdauer eines Monats vereinbart und während dieser Zeit von jedem Vertragsteil jederzeit gelöst werden.“
* **§ 21 AngG:** „kann von dem Angestellten nach Ablauf von fünf Jahren unter Einhaltung einer Kündigungsfrist von sechs Monaten gekündigt werden.“
* **§ 24 Abs 1 AngG:** „binnen einem Monat, sonst binnen vierzehn Tagen nach dessen Tode zu räumen.“
* **§ 29 Abs 1 AngG:** „unter Einrechnung dessen, was er infolge des Unterbleibens der Dienstleistung erspart oder durch anderweitige Verwendung erworben oder zu erwerben absichtlich versäumt hat.“
* **§ 29 Abs 2 AngG:** „Soweit der im Absatz 1 genannte Zeitraum drei Monate nicht übersteigt, kann der Angestellte das ganze für diese Zeit gebührende Entgelt ohne Abzug sofort, den Rest zur vereinbarten oder gesetzlichen (§ 15) Zeit fordern.“
* **§ 30 Abs 2 AngG:** „oder wenn sich infolge eines unabwendbaren Hindernisses der Dienstantritt um mehr als vierzehn Tage verzögert.“
* **§ 34 Abs 1 AngG:** „müssen bei sonstigem Ausschlusse binnen sechs Monaten gerichtlich geltend gemacht werden.“
* **§ 34 Abs 2 AngG:** „mit dem Ablaufe des Tages, an dem der Austritt oder die Entlassung stattfand“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Parallelregeln für andere Dienstnehmer stehen in §§ 1162a bis 1162d ABGB (Modul `ABGB.DienstvertragAufloesung`); Teilentgelt, Anrechnung und Mitverschulden werden von dort übernommen. Für die Dienstwohnung nach § 24 nimmt § 1 Abs 2 MRG Wohnungen, die auf Grund eines Dienstverhältnisses überlassen werden, unter Voraussetzungen vom MRG aus.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, Justiz, je die ersten zehn Treffer der Normsuche, gelesen sind die Rechtssätze dieser Seite: `AngG §29` (113 Treffer), `§34` (34), `§28` (8), `§30` (4), `§31` (6), `§32` (25), `§24` (2), `§21` (0). Suchworte ‚Kündigungsentschädigung Anrechnung drei Monate‘ (4 Treffer).

* **RS0028296** (`ECLI:AT:OGH0002:1979:RS0028296`): Eine Einrechnung kommt nach dem Wortlaut erst ab dem Beginn des vierten Monats in Betracht (`kuendigungsentschaedigung`).
* **RS0028317** (`ECLI:AT:OGH0002:1991:RS0028317`): Zweck der für die ersten drei Monate ausgeschlossenen Anrechnung nach § 1162b ABGB und § 29 AngG ist, eine Bereicherung zu verhindern.
* **RS0028223** (`ECLI:AT:OGH0002:1974:RS0028223`): Bei zeitwidriger Kündigung treten die Rechtsfolgen des § 29 ein.
* **RS0028739** (`ECLI:AT:OGH0002:1966:RS0028739`): Bei Ansprüchen nach § 29 beginnt die Frist des § 34 erst mit der Fälligkeit (siehe Spannungen).
* **RS0029690** (`ECLI:AT:OGH0002:1934:RS0029690`): Bei Ansprüchen, die erst nach der Auflösung fällig werden, beginnt die Frist erst mit der Fälligkeit.
* **RS0029680** (`ECLI:AT:OGH0002:1982:RS0029680`): § 34 gilt für die Kündigungsentschädigung, nicht für Abfertigung, Wohnungsbeihilfe und Urlaubsentgelt.
* **RS0029697** (`ECLI:AT:OGH0002:1954:RS0029697`): Die Fristen des § 34 AngG und des § 1162d ABGB sind Ausschlussfristen, auf die das Fristengesetz Anwendung findet.
* **RS0029716** (`ECLI:AT:OGH0002:1976:RS0029716`): Für Ausschlussfristen gilt § 1497 ABGB (Unterbrechung) analog.
* **RS0028191** (`ECLI:AT:OGH0002:1987:RS0028191`): Die ernstliche Weigerung, zum vereinbarten Termin anzutreten, berechtigt zum Rücktritt; spätere Bereitschaft ist unbeachtlich.
* **RS0028184** (`ECLI:AT:OGH0002:1955:RS0028184`): Ein Verzug unter einem Tag berechtigt nicht zum fristlosen Rücktritt.
* **RS0121034** (`ECLI:AT:OGH0002:2006:RS0121034`): Die Ersatzansprüche des § 31 Abs 1 werden mit dem Rücktritt zur Gänze fällig.
* **RS0110350** (`ECLI:AT:OGH0002:1998:RS0110350`): Der schuldhaft Entlassene haftet nur für den Zeitraum bis zum ordentlichen Ende.
* **RS0116864** (`ECLI:AT:OGH0002:2002:RS0116864`): § 32 ist grundsätzlich nur bei berechtigter Auflösung anzuwenden (siehe `ABGB.DienstvertragAufloesung.anwendbar1162cRspr`); RS0028246 (1983) sieht den zweiten Fall bei ungerechtfertigter Auflösung mit zusammenwirkendem Verschulden.

## Spannungen

### Beginn der Ausschlussfrist: Tag der Entlassung oder Fälligkeit

**Art:** Höchstgericht

§ 34 Abs 2 lässt die Frist mit Ablauf des Tages beginnen, an dem Austritt oder Entlassung stattfanden. Nach der Rechtsprechung (RS0028739, RS0029690) beginnt sie bei Ansprüchen nach § 29 und allgemein bei später fällig werdenden Ansprüchen erst mit der Fälligkeit. `angg_frist_lesarten` rechnet beides.

## Befunde

* **Befund:** Die ersten drei Monate der Kündigungsentschädigung sind sofort und ohne Abzug zu zahlen; nur auf den Rest wird Erspartes und anderweitig Verdientes angerechnet (`angg_entschaedigung_beispiel`).
* **Befund:** Die sechs Monate des § 34 sind eine Ausschlussfrist, die eine Klage verlangt (`angg_frist_34`).

**Annahmen:** Die Daten liegen ab dem Jahr 2000. Die Räumungsfrist des § 24 wird ohne Verschiebung auf den nächsten Werktag angegeben. Ein Zeitraum von n Monaten ab dem ersten Tag endet am Tag vor dem Tag gleicher Benennung, bei fehlendem Tag am Monatsletzten (`monateLetzterTag`). Bei § 29 Abs 2 gilt die Lesart B des Moduls zum ABGB, weil der Wortlaut des AngG den Rest ausdrücklich ausnimmt.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008069/art1p24/abs3: Sofortige Räumung eines Teiles, soweit erforderlich: Wertung ohne eigene Rechnung (`teilraeumungSofort` reicht sie nur durch).
* @nicht-modelliert 10008069/art1p31/abs1/satz3: Weitere Schadenersatzansprüche bleiben unberührt: Verweis auf das allgemeine Schadenersatzrecht.
-/

-- Modultabelle: §§ 19, 21, 24, 28–32, 34 AngG: Ende durch Zeitablauf, Rücktritt vor Dienstantritt, Kündigungsentschädigung, Ausschlussfrist | `angg_entschaedigung_beispiel`, `angg_frist_34`, `angg_ruecktritt`, `angg_raeumung`

namespace AustrianLawLean.AngG.Aufloesung19

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.DienstvertragAufloesung

/-! ## Befristung, Probe und lange Bindung (§§ 19, 21) -/

/-- Letzter Tag eines Zeitraums von `n` Monaten, der am `beginn` (mitgezählt) anfängt: der Tag vor dem Tag gleicher Benennung; fehlt dieser Tag im
    Zielmonat (31. Jänner plus ein Monat), der letzte Tag des Monats (§ 902 Abs 2 ABGB, Lesart: der erste Tag zählt mit). -/
def monateLetzterTag (beginn : Datum) (n : Nat) : Datum :=
  let k := beginn.plusMonate n
  if k.tag < beginn.tag then k else Datum.vortag k

/-- Ränder: Monatsenden, Schaltjahr 2028. -/
theorem angg_monate_letzter_tag :
    monateLetzterTag ⟨2027, 1, 28⟩ 1 = ⟨2027, 2, 27⟩ ∧ monateLetzterTag ⟨2027, 1, 29⟩ 1 = ⟨2027, 2, 28⟩ ∧
    monateLetzterTag ⟨2027, 1, 30⟩ 1 = ⟨2027, 2, 28⟩ ∧ monateLetzterTag ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 28⟩ ∧
    monateLetzterTag ⟨2028, 1, 29⟩ 1 = ⟨2028, 2, 28⟩ ∧ monateLetzterTag ⟨2028, 1, 30⟩ 1 = ⟨2028, 2, 29⟩ ∧
    monateLetzterTag ⟨2027, 3, 31⟩ 1 = ⟨2027, 4, 30⟩ ∧ monateLetzterTag ⟨2027, 3, 1⟩ 1 = ⟨2027, 3, 31⟩ ∧
    monateLetzterTag ⟨2027, 1, 1⟩ 3 = ⟨2027, 3, 31⟩ := by decide +kernel

/-- § 19 Abs 1: Ein befristetes Dienstverhältnis endet mit Ablauf der Zeit; ein unbefristetes (`none`) nicht durch Zeitablauf.
    @key art1p19/abs1 -/
def endetDurchZeitablauf (befristetBis : Option Datum) (tag : Datum) : Bool :=
  match befristetBis with
  | some e => Datum.lt e tag
  | none => false

/-- § 19 Abs 2: Ein Probedienstverhältnis darf höchstens einen Monat dauern; in dieser Zeit kann jeder Teil jederzeit lösen.
    `loesbarOhneFrist`: liegt der Tag in der Probezeit (höchstens ein Monat)?
    @key art1p19/abs2 -/
def probeLoesbar (beginn probeEnde tag : Datum) : Bool :=
  let hoechstens := monateLetzterTag beginn 1
  let ende := if Datum.lt probeEnde hoechstens then probeEnde else hoechstens
  Datum.le beginn tag && Datum.le tag ende

/-- Ein Probemonat ab dem 31. Jänner reicht bis zum 28. Februar. -/
theorem angg_probe_monatsende :
    probeLoesbar ⟨2027, 1, 31⟩ ⟨2027, 3, 31⟩ ⟨2027, 2, 28⟩ = true ∧ probeLoesbar ⟨2027, 1, 31⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ = false := by
  decide +kernel

theorem angg_befristung_probe :
    endetDurchZeitablauf (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = false ∧ endetDurchZeitablauf (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = true ∧
    endetDurchZeitablauf none ⟨2030, 1, 1⟩ = false ∧
    probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ = true ∧ probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 4, 1⟩ = false ∧
    probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 3, 16⟩ = false ∧
    probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ = true := by decide +kernel

/-- § 21: Lebenszeit oder mehr als fünf Jahre vereinbart: Der Angestellte (nicht der Dienstgeber) kann nach fünf Jahren mit sechs Monaten
    Frist kündigen; Ergebnis ist der frühestmögliche Beendigungstag. `none`: § 21 gibt das Recht nicht.
    @key art1p21 -/
def fruehestesEnde21 (vomAngestellten lebenszeit : Bool) (vereinbarteMonate : Nat) (beginn kuendigung : Datum) : Option Datum :=
  if vomAngestellten && (lebenszeit || 60 < vereinbarteMonate) && Datum.le (beginn.plusJahre 5) kuendigung
  then some (kuendigung.plusMonate 6) else none

theorem angg_bindung :
    fruehestesEnde21 true false 120 ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ = some ⟨2027, 7, 1⟩ ∧
    fruehestesEnde21 true false 120 ⟨2022, 1, 1⟩ ⟨2026, 12, 31⟩ = none ∧
    fruehestesEnde21 true true 0 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = some ⟨2027, 7, 1⟩ ∧
    fruehestesEnde21 true false 60 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = none ∧
    fruehestesEnde21 false true 120 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = none ∧
    fruehestesEnde21 true false 61 ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = some ⟨2027, 7, 1⟩ := by decide +kernel

/-! ## Dienstwohnung nach dem Tod (§ 24) -/

/-- § 24 Abs 1: Die überlassene Wohnung ist bei eigenem Haushalt binnen einem Monat, sonst binnen vierzehn Tagen nach dem Tod zu räumen.
    @key art1p24/abs1 -/
def raeumungsfrist (eigenerHaushalt : Bool) (tod : Datum) : Datum :=
  if eigenerHaushalt then tod.plusMonate 1 else tod.plusTage 14

/-- § 24 Abs 2: höchstens zulässige Verlängerung in Monaten: bei Obdachlosigkeitsgefahr der Angehörigen im Haushalt bis zwei, unter besonders
    berücksichtigungswerten Umständen noch ein Monat. Ob und wie weit verlängert wird, entscheidet das Bezirksgericht. `none`: die Obergrenze steht nicht fest.
    @key art1p24/abs2/satz1
    @key art1p24/abs2/satz2 -/
def hoechsteVerlaengerung (gefahr besonders : Wertung) : Option Nat :=
  match gefahr, besonders with
  | .nein, _ => some 0
  | .ja, .ja => some 3
  | .ja, .nein => some 2
  | _, _ => none

/-- § 24 Abs 3: sofortige Räumung eines Teiles, soweit für den Nachfolger erforderlich. `none`: keine überlassene Wohnung. -/
def teilraeumungSofort (ueberlassen : Bool) (erforderlich : Wertung) : Option Wertung :=
  if ueberlassen then some erforderlich else none

theorem angg_raeumung :
    raeumungsfrist true ⟨2027, 1, 31⟩ = ⟨2027, 2, 28⟩ ∧ raeumungsfrist false ⟨2027, 1, 31⟩ = ⟨2027, 2, 14⟩ ∧
    hoechsteVerlaengerung .ja .ja = some 3 ∧ hoechsteVerlaengerung .ja .nein = some 2 ∧ hoechsteVerlaengerung .nein .ja = some 0 ∧
    hoechsteVerlaengerung .ja .offen = none ∧ hoechsteVerlaengerung .offen .offen = none ∧ hoechsteVerlaengerung .offen .nein = none ∧
    teilraeumungSofort true .ja = some .ja ∧ teilraeumungSofort true .nein = some .nein ∧ teilraeumungSofort false .ja = none := by decide +kernel

/-! ## Ohne wichtigen Grund gegangen oder mit Verschulden entlassen (§ 28) -/

/-- § 28 Abs 1: Der Dienstgeber kann Ersatz des Schadens verlangen, wenn der Angestellte ohne wichtigen Grund austritt oder an der Entlassung
    schuld ist.
    @key art1p28/abs1 -/
def dienstgeberErsatz (austrittOhneGrund entlassungVerschuldet : Wertung) : Wertung := Wertung.oder austrittOhneGrund entlassungVerschuldet

/-- § 28 Abs 2: Teilentgelt für bewirkte, noch nicht fällige Leistungen, wie § 1162a Satz 3 ABGB.
    @key art1p28/abs2 -/
def teilentgelt28 (anteilCent : Nat) (wertEingebuesst : Wertung) : Teilentgelt := teilentgelt1162a anteilCent wertEingebuesst

theorem angg_dienstgeber_ersatz :
    dienstgeberErsatz .ja .nein = .ja ∧ dienstgeberErsatz .nein .ja = .ja ∧ dienstgeberErsatz .nein .nein = .nein ∧
    teilentgelt28 50000 .nein = .betrag 50000 ∧ teilentgelt28 50000 .ja = .entfaellt ∧ teilentgelt28 50000 .offen = .offen := by decide

/-! ## Kündigungsentschädigung (§ 29) -/

/-- § 29 Abs 1 und 2: bei ungerechtfertigter Entlassung oder vom Dienstgeber verschuldetem Austritt (`grund`) das Entgelt bis zum ordentlichen Ende
    oder Befristungsende: die ersten drei Monate ohne Abzug sofort, der Rest abzüglich Erspartem, Verdientem und absichtlich Versäumtem.
    `none`: § 29 gibt nichts. Beträge in Cent.
    @key art1p29/abs1
    @key art1p29/abs2/satz1 -/
def kuendigungsentschaedigung (grund : Wertung) (ersteDreiMonateCent restCent anrechnungCent : Nat) : Option (Wertung × Entschaedigung) :=
  if grund = .nein then none else some (grund, entschaedigungB ersteDreiMonateCent restCent anrechnungCent)

/-- § 29 Abs 2 Satz 2: Die Abfertigung kommt ungekürzt dazu.
    @key art1p29/abs2/satz2 -/
def gesamt29 (e : Entschaedigung) (abfertigungCent : Nat) : Nat := e.sofortOhneAbzugCent + e.nachAnrechnungCent + abfertigungCent

/-- Beispiel: 3 000 € Monatsentgelt, ordentliche Kündigung hätte fünf Monate später gewirkt, in den letzten zwei Monaten 2 500 € anderweitig verdient:
    9 000 € sofort, 3 500 € zur vereinbarten Zeit; eine Abfertigung bleibt ungekürzt. -/
theorem angg_entschaedigung_beispiel :
    kuendigungsentschaedigung .ja 900000 600000 250000 = some (.ja, ⟨900000, 350000⟩) ∧
    gesamt29 ⟨900000, 350000⟩ 600000 = 1850000 ∧
    kuendigungsentschaedigung .nein 900000 600000 250000 = none ∧
    kuendigungsentschaedigung .offen 900000 0 0 = some (.offen, ⟨900000, 0⟩) := by decide

/-! ## Rücktritt vor Dienstantritt (§§ 30, 31) -/

/-- § 30 Abs 1 und 2: Kann der Dienstgeber vor Dienstantritt zurücktreten? `nein`: § 30 gibt kein Recht dazu. Nach dem Dienstantritt (`angetreten`) gibt es
    keinen Rücktritt mehr. Vor dem vereinbarten Tag (`tagGekommen = false`) liegt das Nichtantreten noch nicht vor; die ernstliche Weigerung berechtigt schon
    (RS0028191). Ob eine vorhersehbare Verzögerung von mehr als vierzehn Tagen vor dem Tag genügt, sagt der Text nicht (`offen`).
    @key art1p30/abs1
    @key art1p30/abs2/satz1
    @key art1p30/abs2/satz2 -/
def ruecktrittDienstgeber (fixtag angetreten tagGekommen : Bool) (ernstlicheWeigerung unabwendbar : Wertung) (verzoegerungTage : Nat)
    (entlassungsgrund : Wertung) : Wertung :=
  if angetreten then .nein
  else
    let nichtAntritt : Wertung :=
      if !tagGekommen then
        Wertung.oder ernstlicheWeigerung (if unabwendbar != .nein && 14 < verzoegerungTage then .offen else .nein)
      else if fixtag then .ja
      else match unabwendbar with
        | .nein => .ja
        | .ja => Wertung.ofBool (14 < verzoegerungTage)
        | .offen => if 14 < verzoegerungTage then .ja else .offen
    Wertung.oder nichtAntritt entlassungsgrund

/-- § 30 Abs 3 Satz 1 und 2: Kann der Angestellte vor Dienstantritt zurücktreten?
    @key art1p30/abs3/satz1
    @key art1p30/abs3/satz2 -/
def ruecktrittAngestellter (austrittsgrund : Wertung) (verschuldenOderZufallDg : Wertung) (verzoegerungTage : Nat) : Wertung :=
  Wertung.oder austrittsgrund (Wertung.und verschuldenOderZufallDg (Wertung.ofBool (14 < verzoegerungTage)))

/-- § 30 Abs 3 Satz 2 und 3: Verzögert sich der Antritt durch Verschulden oder Zufall des Dienstgebers um mehr als vierzehn Tage und tritt er trotzdem an,
    gebührt das Entgelt ab dem vorgesehenen Tag. `none`: § 30 sagt dazu nichts.
    @key art1p30/abs3/satz3 -/
def entgeltAb (verzoegerungDurchDg : Bool) (verzoegerungTage : Nat) (vorgesehen : Datum) : Option Datum :=
  if verzoegerungDurchDg && 14 < verzoegerungTage then some vorgesehen else none

/-- § 30 Abs 4: Wird vor Antritt das Insolvenzverfahren über den Dienstgeber eröffnet, können beide Seiten zurücktreten.
    @key art1p30/abs4 -/
def ruecktrittInsolvenz (eroeffnetVorAntritt : Bool) : List String :=
  if eroeffnetVorAntritt then ["Masseverwalter oder Dienstgeber mit Zustimmung des Sanierungsverwalters", "Angestellter"] else []

theorem angg_ruecktritt :
    ruecktrittDienstgeber true false true .nein .ja 0 .nein = .ja ∧ ruecktrittDienstgeber true true true .nein .nein 0 .nein = .nein ∧
    ruecktrittDienstgeber false false true .nein .nein 0 .nein = .ja ∧ ruecktrittDienstgeber false false true .nein .ja 14 .nein = .nein ∧
    ruecktrittDienstgeber false false true .nein .ja 15 .nein = .ja ∧ ruecktrittDienstgeber false false true .nein .offen 14 .nein = .offen ∧
    ruecktrittDienstgeber false false true .nein .offen 15 .nein = .ja ∧
    ruecktrittDienstgeber false false true .nein .nein 0 .ja = .ja ∧ ruecktrittDienstgeber false true true .nein .nein 0 .ja = .nein ∧
    ruecktrittDienstgeber true false false .nein .nein 0 .nein = .nein ∧ ruecktrittDienstgeber false false false .nein .nein 0 .nein = .nein ∧
    ruecktrittDienstgeber false false false .ja .nein 0 .nein = .ja ∧ ruecktrittDienstgeber false false false .offen .nein 0 .nein = .offen ∧
    ruecktrittDienstgeber false false false .nein .ja 15 .nein = .offen ∧ ruecktrittDienstgeber false false false .nein .ja 14 .nein = .nein ∧
    ruecktrittDienstgeber false false false .nein .nein 15 .nein = .nein ∧ ruecktrittDienstgeber false false false .nein .nein 0 .ja = .ja ∧
    ruecktrittAngestellter .ja .nein 0 = .ja ∧ ruecktrittAngestellter .nein .ja 14 = .nein ∧ ruecktrittAngestellter .nein .ja 15 = .ja ∧
    ruecktrittAngestellter .nein .nein 30 = .nein ∧
    entgeltAb true 15 ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧ entgeltAb true 14 ⟨2027, 3, 1⟩ = none ∧ entgeltAb false 30 ⟨2027, 3, 1⟩ = none ∧
    (ruecktrittInsolvenz true).length = 2 ∧ ruecktrittInsolvenz false = [] := by decide

/-- § 31 Abs 1 Satz 1 und 2, Abs 2: Entgeltersatz an den Angestellten nach ungerechtfertigtem (oder vom Masseverwalter erklärtem) Rücktritt oder
    begründetem Anlass zu seinem Rücktritt; bei Befristung bis drei Monate (erster und letzter Tag mitgezählt) das ganze Entgelt, sonst das von drei Monaten;
    unbefristet das Entgelt bis zum ordentlichen Ende. `ersatzausloesend` ist die Wertung, ob der Rücktritt ohne wichtigen Grund war oder schuldhaft Anlass gab.
    Beträge in Cent. `none`: kein solcher Rücktritt.
    @key art1p31/abs1/satz1
    @key art1p31/abs1/satz2
    @key art1p31/abs2 -/
def ersatz31 (ersatzausloesend : Wertung) (befristet : Option (Datum × Datum)) (gesamtCent dreiMonateCent ordentlichCent : Nat) :
    Option (Wertung × Nat) :=
  if ersatzausloesend = .nein then none
  else some (ersatzausloesend, match befristet with
    | some (b, e) => if Datum.lt (monateLetzterTag b 3) e then dreiMonateCent else gesamtCent
    | none => ordentlichCent)

/-- § 31 Abs 3: Der Dienstgeber kann Schadenersatz verlangen, wenn der Angestellte ohne wichtigen Grund zurücktrat oder schuldhaft Anlass zum Rücktritt gab.
    @key art1p31/abs3 -/
def dienstgeberErsatz31 (ruecktrittOhneGrund anlassSchuldhaft : Wertung) : Wertung := Wertung.oder ruecktrittOhneGrund anlassSchuldhaft

theorem angg_ruecktritt_ersatz :
    ersatz31 .ja (some (⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩)) 800000 600000 0 = some (.ja, 800000) ∧
    ersatz31 .ja (some (⟨2027, 1, 1⟩, ⟨2027, 4, 1⟩)) 800000 600000 0 = some (.ja, 600000) ∧
    ersatz31 .ja (some (⟨2027, 1, 31⟩, ⟨2027, 4, 30⟩)) 800000 600000 0 = some (.ja, 800000) ∧
    ersatz31 .offen none 0 0 300000 = some (.offen, 300000) ∧ ersatz31 .nein none 0 0 300000 = none ∧
    dienstgeberErsatz31 .ja .nein = .ja ∧ dienstgeberErsatz31 .nein .nein = .nein := by decide +kernel

/-! ## Mitverschulden (§ 32) -/

/-- § 32: Trifft beide ein Verschulden, entscheidet der Richter nach Ermessen (Wortlaut, wie § 1162c ABGB; zur engeren Rechtsprechung bei ungerechtfertigter
    Auflösung siehe `anwendbar1162cRspr`).
    @key art1p32 -/
def richterErmessen (verschuldenDg verschuldenDn : Wertung) : Wertung := anwendbar1162c verschuldenDg verschuldenDn

theorem angg_mitverschulden :
    richterErmessen .ja .ja = .ja ∧ richterErmessen .ja .nein = .nein ∧ richterErmessen .offen .ja = .offen := by decide

/-! ## Ausschlussfrist (§ 34) -/

/-- § 34: Klage am `klage` rechtzeitig, wenn die Frist von sechs Monaten am Tag `ereignis` (Austritt, Entlassung, vorgesehener Dienstantritt, nach der
    Rechtsprechung auch die Fälligkeit) begonnen hat? Gerechnet wie in `ABGB.DienstvertragAufloesung.rechtzeitig1162d` (RS0029697 nennt beide Fristen):
    Fällt der letzte Tag auf einen freien Tag, gilt der nächste Werktag; Hemmung im Frühjahr 2020 nach beiden Zählweisen. `none`: Daten vor 2000.
    @key art1p34/abs1
    @key art1p34/abs2 -/
def rechtzeitig34 (ereignis klage : Datum) : Option Wertung := rechtzeitig1162d ereignis klage

theorem angg_frist_34 :
    rechtzeitig34 ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = some .ja ∧ rechtzeitig34 ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = some .nein ∧
    rechtzeitig34 ⟨2027, 3, 4⟩ ⟨2027, 9, 6⟩ = some .ja ∧ rechtzeitig34 ⟨2027, 3, 4⟩ ⟨2027, 9, 7⟩ = some .nein ∧
    rechtzeitig34 ⟨1999, 3, 15⟩ ⟨1999, 9, 15⟩ = none ∧
    rechtzeitig34 ⟨2000, 1, 3⟩ ⟨2000, 7, 3⟩ = some .ja ∧
    rechtzeitig34 ⟨2026, 9, 26⟩ ⟨2027, 3, 30⟩ = some .offen := by decide +kernel

/-- Wortlaut und Rechtsprechung zum Fristbeginn: bei einem erst am 30. Juni fälligen Anspruch nach Entlassung am 1. März ist die Klage am 15. Oktober
    nach dem Wortlaut verspätet, nach der Fälligkeit rechtzeitig. -/
theorem angg_frist_lesarten :
    rechtzeitig34 ⟨2027, 3, 1⟩ ⟨2027, 10, 15⟩ = some .nein ∧ rechtzeitig34 ⟨2027, 6, 30⟩ ⟨2027, 10, 15⟩ = some .ja := by decide +kernel

end AustrianLawLean.AngG.Aufloesung19
