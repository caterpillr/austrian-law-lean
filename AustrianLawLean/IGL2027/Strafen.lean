import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# IG-L 2027: Verwaltungsstrafen (§ 45)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. Immissionsschutzgesetz – Luft 2027 (IG-L 2027, BGBl. I Nr. 125/2026, Gesetzesnummer `20013372`): § 45 (`NOR40283389`). Verwaltungsstrafgesetz 1991 (Gesetzesnummer `10005770`): § 22 (`NOR40147707`). Beträge in Cent. In Kraft seit 29. Dezember 2026.

Zitate:
* **§ 45 Abs 1 Z 1:** „mit Geldstrafe bis zu 41 200 Euro, wer“ a) „eine Anlage gemäß § 34 Abs. 1 oder eine Anlage nach einer Verordnung gemäß § 33 ohne Genehmigung errichtet oder eine wesentliche Änderung vornimmt oder“ b) „einem Bescheid gemäß § 38 Abs. 1 zuwiderhandelt;“
* **§ 45 Abs 1 Z 2:** „mit Geldstrafe bis zu 8 400 Euro, wer“ a) „einer Anordnung in einer Verordnung gemäß § 25, ausgenommen Anordnungen gemäß § 27, zuwiderhandelt,“ b) „einer Anordnung in einer Verordnung gemäß § 26 Abs. 5 zuwiderhandelt,“ c) „einer Anordnung in einer Verordnung gemäß § 38 Abs. 1 zuwiderhandelt oder“ d) „zur Erlangung einer Ausnahmegenehmigung gemäß § 27 Abs. 2 Z 4 falsche Angaben macht oder eine Kennzeichnung gemäß § 27 Abs. 6 oder § 28 Abs. 4 missbräuchlich verwendet;“
* **§ 45 Abs 1 Z 3:** „mit Geldstrafe bis zu 3 630 Euro, wer“ a) „die Erteilung von Auskünften gemäß § 15 Abs. 1 oder 4 verweigert oder die Auskünfte nicht fristgerecht erteilt,“ b) „die Organe der zuständigen Behörden an der Ausübung der in § 35 vorgesehenen Kontrollbefugnisse hindert,“ c) „einer Aufzeichnungs- oder Meldepflicht gemäß § 34 Abs. 4 nicht nachkommt oder“ d) „einer Genehmigungsvoraussetzung gemäß § 33 Abs. 2 zuwiderhandelt;“
* **§ 45 Abs 1 Z 4:** „mit Geldstrafe bis zu 2 180 Euro, wer einer gemäß § 27 erlassenen und entsprechend kundgemachten Anordnung in einer Verordnung gemäß § 25 zuwiderhandelt, wovon insbesondere die fehlende, falsche oder fehlerhafte Kennzeichnung gemäß einer aufgrund von § 28 Abs. 4 erlassenen Verordnung umfasst ist.“
* **§ 45 Abs 2:** „Bei einer Verwaltungsübertretung im Sinne des Abs. 1 Z 4 kann im Fall von Überschreitungen einer Geschwindigkeitsbeschränkung, sofern die Überschreitung nicht mehr als 30 km/h beträgt, sowie im Fall von Übertretungen von zeitlichen und räumlichen Beschränkungen eine Organstrafverfügung (§ 50 Verwaltungsstrafgesetz 1991 (VStG), BGBl. Nr. 52/1991) in Höhe von bis zu 90 Euro verhängt werden.“
* **§ 45 Abs 4:** „Beim begründeten Verdacht einer Übertretung der Vorschriften dieses Bundesgesetzes oder der aufgrund dieses Bundesgesetzes erlassenen Verordnungen, insbesondere des § 27, kann von Organen des öffentlichen Sicherheitsdienstes und der Straßenaufsicht als vorläufige Sicherheit gemäß § 37a VStG ein Betrag bis zu 1 500 Euro festgesetzt werden.“
* **§ 22 Abs 1 VStG:** „Soweit die Verwaltungsvorschriften nicht anderes bestimmen, ist eine Tat als Verwaltungsübertretung nur dann strafbar, wenn sie nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 30. Dezember 2026 (`tools/ris.py judikatur`, Norm und Suchworte ‚IG-L 2027‘): VwGH und VfGH, nur Rechtssätze, je 0 Treffer; LVwG Norm 0, Suchworte 4 Treffer, alle vor dem Inkrafttreten entschieden und nicht ausgewertet; OGH nicht abgefragt.

Zum neuen Gesetz ist keine Entscheidung ausgewertet. Die folgende Aussage zum alten IG-L betrifft die gleich gebliebene Wendung ‚erlassenen und entsprechend kundgemachten Anordnung‘ (**Analogie**, alte Fassung): VwGH 2007/07/0076, 24. 4. 2008, Rechtssatz `X01`: »Nach § 30 Abs 1 Z 4 IG-L 1997 begeht eine Verwaltungsübertretung, wer einer gemäß § 14 und § 16 Abs 1 Z 4 erlassenen und entsprechend kundgemachten Anordnung des Maßnahmenkatalogs gemäß § 10 zuwider handelt.«

## Spannungen

**Offene Wortlautfragen:**
* § 45 Abs 1 Z 4 bestraft Verstöße gegen Verordnungen nach § 25. Ob eine vor dem 29. Dezember 2026 auf Grund des alten IG-L erlassene Verordnung des Landeshauptmanns (etwa ein Tempolimit), die nach § 55 Abs 2 weiter gilt, darunter fällt, sagt der Text nicht; § 50 Abs 2 erfasst nur Verweisungen in anderen Bundesgesetzen. Das Modell gibt `offen`.
* § 45 Abs 2 nennt für die Organstrafverfügung die Geschwindigkeit und die zeitlichen und räumlichen Beschränkungen. Ob die fehlende Kennzeichnung eine solche Übertretung ist, obwohl Z 4 sie ausdrücklich einschließt, ist offen.

## Befunde

* **Die Höchststrafen für Anlagen ohne Genehmigung und Verordnungsverstöße sind höher als im alten IG-L (`igl27_hoechststrafen`):** 41 200 € statt 36 340 € und 8 400 € statt 7 270 €; Z 3 (3 630 €) und Z 4 (2 180 €) sind gleich geblieben.
* **Fahrverbote und Tempolimits sind nur strafbar, wenn sie entsprechend kundgemacht sind (`igl27_kundmachung`).**
* **Organmandat bis 90 € bei höchstens 30 km/h zu schnell (`igl27_organstrafe`).**

**Annahmen:** (1) Die Zuordnung des Verhaltens zu einem Tatbestand, die Kundmachung und die gerichtliche Strafbarkeit sind Eingaben. (2) Die Höchststrafe gilt einschließlich des Betrags; eine Mindeststrafe nennt § 45 nicht. (3) Die Organstrafverfügung setzt zusätzlich die Voraussetzungen des § 50 VStG voraus (`VStG.Strafverfahren.organstrafverfuegungMoeglich`).

## Mutationstest

Geprüft am 30. Dezember 2026 mit `tools/mutiere.py`: 47 gültige Mutanten, alle getötet.

## Nicht modelliert

* Die Verteilung der Geldstrafen (Abs 3), die Umstände der Strafbemessung (Abs 5: Aufzählung mit ‚insbesondere‘, Ermessen), Ersatzfreiheitsstrafe, Verjährung (`VStG.Verjaehrung`), Verantwortlichkeit nach § 9 VStG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 45 IG-L 2027, § 22 VStG, VwGH 2007/07/0076 | `igl27_hoechststrafen`, `igl27_kundmachung`, `igl27_organstrafe`, `igl27_vorlaeufige_sicherheit`

namespace AustrianLawLean.IGL2027.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tatbestände des § 45 Abs 1. -/
inductive Tat where
  | ohneGenehmigung
  | gegenBescheid38
  | gegenAnordnung25OhneVerkehr
  | gegenAnordnung26Abs5
  | gegenVerordnung38
  | falscheAngabenOderMissbrauch
  | auskunftVerweigert
  | kontrolleBehindert
  | aufzeichnungOderMeldung
  | gegenGenehmigungsvoraussetzung33
  | gegenVerkehrsanordnung
  deriving DecidableEq, Repr

/-- Die Ziffer und ihr Höchstbetrag in Cent.

@key 20013372/p45/abs1/z1/satz1
@key 20013372/p45/abs1/z1/lita
@key 20013372/p45/abs1/z1/litb
@key 20013372/p45/abs1/z2/satz1
@key 20013372/p45/abs1/z2/lita
@key 20013372/p45/abs1/z2/litb
@key 20013372/p45/abs1/z2/litc
@key 20013372/p45/abs1/z2/litd
@key 20013372/p45/abs1/z3/satz1
@key 20013372/p45/abs1/z3/lita
@key 20013372/p45/abs1/z3/litb
@key 20013372/p45/abs1/z3/litc
@key 20013372/p45/abs1/z3/litd -/
def Tat.hoechststrafe : Tat → Nat
  | .ohneGenehmigung => 4120000
  | .gegenBescheid38 => 4120000
  | .gegenAnordnung25OhneVerkehr => 840000
  | .gegenAnordnung26Abs5 => 840000
  | .gegenVerordnung38 => 840000
  | .falscheAngabenOderMissbrauch => 840000
  | .auskunftVerweigert => 363000
  | .kontrolleBehindert => 363000
  | .aufzeichnungOderMeldung => 363000
  | .gegenGenehmigungsvoraussetzung33 => 363000
  | .gegenVerkehrsanordnung => 218000

/-- Auf welcher Grundlage die verletzte Verkehrsanordnung beruht. -/
inductive Grundlage where
  /-- Verordnung nach § 25 des IG-L 2027. -/
  | verordnung25
  /-- Verordnung des Landeshauptmanns auf Grund des alten IG-L. -/
  | altverordnung
  deriving DecidableEq, Repr

/-- Ergebnis der Beurteilung. -/
inductive Beurteilung where
  | geldstrafeBis (cent : Nat)
  /-- Die Tat bildet eine gerichtlich strafbare Handlung (§ 22 Abs 1 VStG). -/
  | nachrangig
  /-- Die Verkehrsanordnung ist nicht entsprechend kundgemacht. -/
  | nichtStrafbar
  /-- Ob § 45 eine Anordnung einer alten Verordnung erfasst, ist offen; § 45 ist dann der Rahmen, den das Modell nicht bestätigt. -/
  | offen
  /-- Tag der Tat vor dem 29. Dezember 2026: altes Recht (`IGL.Strafen`). -/
  | altesRecht
  deriving DecidableEq, Repr

/-- § 45 Abs 1. `kundgemacht` und `grundlage` zählen nur für die Verkehrsanordnung (Z 4).

@key 20013372/p45/abs1/satz1
@key 20013372/p45/abs1/z4 -/
def beurteile (tatTag : Datum) (t : Tat) (grundlage : Grundlage) (kundgemacht gerichtlichStrafbar : Bool) : Beurteilung :=
  if Datum.lt tatTag ⟨2026, 12, 29⟩ then .altesRecht
  else if gerichtlichStrafbar then .nachrangig
  else if t = .gegenVerkehrsanordnung then
    if !kundgemacht then .nichtStrafbar
    else if grundlage = .altverordnung then .offen
    else .geldstrafeBis t.hoechststrafe
  else .geldstrafeBis t.hoechststrafe

/-- Die Art des Verstoßes gegen eine Verkehrsanordnung. -/
inductive Verstoss where
  | geschwindigkeit (kmhZuSchnell : Nat)
  | zeitlichRaeumlich
  | kennzeichnung
  deriving DecidableEq, Repr

/-- § 45 Abs 2: Darf eine Organstrafverfügung in diesem Betrag (Cent) verhängt werden? Bei der Kennzeichnung offen.

@key 20013372/p45/abs2 -/
def organstrafverfuegung (v : Verstoss) (betragCent : Nat) : Wertung :=
  if 9000 < betragCent then .nein
  else match v with
    | .geschwindigkeit k => Wertung.ofBool (decide (k ≤ 30))
    | .zeitlichRaeumlich => .ja
    | .kennzeichnung => .offen

/-- § 45 Abs 4: Vorläufige Sicherheit bis 1 500 €.

@key 20013372/p45/abs4 -/
def vorlaeufigeSicherheit (betragCent : Nat) : Bool := decide (betragCent ≤ 150000)

/-! ## Sätze -/

/-- Die Höchstbeträge je Tatbestand. -/
theorem igl27_hoechststrafen :
    Tat.ohneGenehmigung.hoechststrafe = 4120000 ∧ Tat.gegenBescheid38.hoechststrafe = 4120000 ∧
    Tat.gegenAnordnung25OhneVerkehr.hoechststrafe = 840000 ∧ Tat.gegenAnordnung26Abs5.hoechststrafe = 840000 ∧
    Tat.gegenVerordnung38.hoechststrafe = 840000 ∧ Tat.falscheAngabenOderMissbrauch.hoechststrafe = 840000 ∧
    Tat.auskunftVerweigert.hoechststrafe = 363000 ∧ Tat.kontrolleBehindert.hoechststrafe = 363000 ∧
    Tat.aufzeichnungOderMeldung.hoechststrafe = 363000 ∧ Tat.gegenGenehmigungsvoraussetzung33.hoechststrafe = 363000 ∧
    Tat.gegenVerkehrsanordnung.hoechststrafe = 218000 := by decide

/-- Kundmachung, alte Verordnung, gerichtliche Strafbarkeit und Geltungsbeginn. -/
theorem igl27_kundmachung :
    beurteile ⟨2027, 1, 5⟩ .gegenVerkehrsanordnung .verordnung25 true false = .geldstrafeBis 218000 ∧
    beurteile ⟨2027, 1, 5⟩ .gegenVerkehrsanordnung .verordnung25 false false = .nichtStrafbar ∧
    beurteile ⟨2027, 1, 5⟩ .gegenVerkehrsanordnung .altverordnung true false = .offen ∧
    beurteile ⟨2027, 1, 5⟩ .gegenVerkehrsanordnung .altverordnung false false = .nichtStrafbar ∧
    beurteile ⟨2027, 1, 5⟩ .gegenVerkehrsanordnung .verordnung25 true true = .nachrangig ∧
    beurteile ⟨2026, 12, 29⟩ .ohneGenehmigung .verordnung25 false false = .geldstrafeBis 4120000 ∧
    beurteile ⟨2026, 12, 28⟩ .ohneGenehmigung .verordnung25 true false = .altesRecht := by decide

/-- Organstrafverfügung: bis 30 km/h und bis 90 €, sonst nicht; Kennzeichnung offen. -/
theorem igl27_organstrafe :
    organstrafverfuegung (.geschwindigkeit 30) 9000 = .ja ∧ organstrafverfuegung (.geschwindigkeit 31) 9000 = .nein ∧
    organstrafverfuegung (.geschwindigkeit 30) 9001 = .nein ∧ organstrafverfuegung .zeitlichRaeumlich 9000 = .ja ∧
    organstrafverfuegung .zeitlichRaeumlich 9001 = .nein ∧ organstrafverfuegung .kennzeichnung 1000 = .offen := by decide

/-- Vorläufige Sicherheit und der Höchstbetrag der Z 4; das Organmandat passt zur Grenze des § 50 VStG. -/
theorem igl27_vorlaeufige_sicherheit :
    vorlaeufigeSicherheit 150000 = true ∧ vorlaeufigeSicherheit 150001 = false ∧ 150000 < Tat.gegenVerkehrsanordnung.hoechststrafe ∧
    VStG.Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 90 = true ∧
    VStG.Strafverfahren.organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true 91 = false := by decide

/-! ## Stellen ohne Rechenregel

@nicht-modelliert 20013372/p45/abs3: Widmung der Strafgelder; ändert die Strafe nicht
@nicht-modelliert 20013372/p45/abs5: Strafbemessung, ‚insbesondere‘: Ermessen
-/

end AustrianLawLean.IGL2027.Strafen
