import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BgldCampG.Verfahren

/-!
# Burgenländisches Camping- und Mobilheimplatzgesetz ab 1. Jänner 2027: Wohnmobilstell- und Mikrocampingplätze, Verweildauer, Anzeige (§ 1 Abs 2 bis 4, §§ 2 bis 4, § 20 Abs 4, § 31 Abs 4)

Fassung: RIS, Landesrecht Burgenland, künftige Fassung vom 1. Jänner 2027 (LGBl. Nr. 91/2026), CC BY 4.0. Gesetzesnummer `10000156`. Dokumentnummern: § 1 `LBG40029880`, § 2 `LBG40029881`, § 3 `LBG40029882`, § 4 `LBG40029883`, § 20 `LBG40029898`, § 31 `LBG40029903`.

Zitate (wörtlich):
* **§ 1 Abs 2:** „Auf einem Campingplatz ist zur Unterbringung von ständig wechselnden Gästen für eine maximale Verweildauer von vier Wochen auf höchstens 35% seiner Standplatzfläche die Aufstellung von Zelten, Wohnwagen, Wohnmobilen im Sinne des § 2 Z 28a KFG 1967 oder von Mobilheimen im Sinne des § 20 Abs. 2 in Verbindung mit §§ 23 bis 26 durch den Inhaber zulässig.“
* **§ 1 Abs 4:** „… für höchstens fünf Standplätze oder zehn Personen für einen Zeitraum von mehr als einer Woche pro Jahr entgeltlich oder unentgeltlich für ständig wechselnde Gäste für eine maximale Verweildauer von einer Woche bereitgestellt wird.“
* **§ 2 Abs 3:** „… im Umkreis von bis zu 100 m der Gebäudefront in Z 1 bis 3 genannten Einrichtungen von deren Inhaber - in jeder Widmungskategorie - errichtet werden.“
* **§ 3 Abs 2:** „Der Betrieb eines Wohnmobilstellplatzes darf erst aufgenommen werden, wenn innerhalb von sechs Wochen keine Untersagung durch die Bezirksverwaltungsbehörde erfolgt.“
* **§ 4 Abs 2:** „Der Betrieb eines Mikrocampingplatzes darf erst aufgenommen werden, wenn innerhalb von vier Wochen keine Untersagung durch die Behörde erfolgt.“
* **§ 20 Abs 4:** „Auf einem Mobilheimplatz ist zur Unterbringung von ständig wechselnden Gästen mit einer maximalen Verweildauer von vier Wochen die Errichtung von Mobilheimen durch den Inhaber des Mobilheimplatzes zulässig.“
* **§ 31 Abs 4:** „Die Anzeigepflicht gemäß § 3 Abs. 1 und § 4 Abs. 1 gilt auch für bereits im Zeitpunkt des Inkrafttretens des Gesetzes LGBl. Nr. 91/2026 bestehende Mikrocamping- oder Wohnmobilstellplätze im Sinne des § 1 Abs. 3 und 4.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtage

Alle Regeln gelten seit 1. Jänner 2027 (§ 32 Abs 5). Vorher antworten die Funktionen mit `none` bzw. `offen`; ein Mikrocampingplatz oder Wohnmobilstellplatz als eigener Begriff besteht vorher nicht.

## Rechtsprechung

Zu diesen Bestimmungen gibt es noch keine Entscheidung (sie gelten erst ab 1. Jänner 2027); Abfragen wie in `BgldCampG.Verfahren`.

## Befunde

* **Fünf Standplätze „oder“ zehn Personen (`mikro_oder_offen`):** Wer beide Grenzen einhält, ist im Rahmen, wer beide überschreitet, nicht; wer genau eine überschreitet (sechs Standplätze mit zehn Personen), ist offen. Daneben können die Merkmale des Campingplatzes (§ 1 Abs 1) erfüllt sein; das Verhältnis regelt der Text nicht.
* **Sechs Wochen Wohnmobil, vier Wochen Mikrocamping (`wartefrist_beispiel`):** Vor dem Ablauf darf nicht betrieben werden; endet die Frist an einem freien Tag, ist der Zeitraum bis zum nächsten Werktag offen.
* **Ein zweiter Platz in 500 m Nähe wird untersagt (`untersagung_nachbarschaft`):** Beim Wohnmobilstellplatz zählt ein Wohnmobilstellplatz oder Mikrocampingplatz, den der Inhaber, seine Angehörigen oder eine Einflussperson im Umkreis von 500 m betreiben; beim Mikrocampingplatz nur ein Wohnmobilstellplatz dort oder ein zweiter Mikrocampingplatz im Verbund mit demselben Betrieb in der Standortgemeinde.
* **Bestehende Plätze müssen angezeigt werden (nicht gerechnet, die Regel hat keinen Tatbestand außer dem Bestand):** § 31 Abs 4 erstreckt die Anzeigepflicht auf schon bestehende Wohnmobilstell- und Mikrocampingplätze; rechtmäßig bestehende und betriebene Objekte nach § 1 Abs 2 und § 20 Abs 4 gelten als bewilligt (nicht gerechnet). Ob ein bestehender Platz während der Wartefrist weiter betrieben werden darf, sagt der Text nicht: `wartefristErfuellt` gibt dafür `offen`.

**Annahmen (Lesarten):** (1) „maximale Verweildauer von einer Woche“ sind 7 Tage, „vier Wochen“ 28 Tage. (2) „höchstens 35%“ wird auf die Standplatzfläche gerechnet. (3) Alle Abstandsgrenzen (100 m, 250 m, 500 m) schließen die Grenze ein. (4) Die Wartefrist läuft ab dem Tag der Anzeige in ganzen Wochen; die Verschiebung eines Endes auf einen Werktag ist offen. (5) Die Zählung ‚im Umkreis von 500 m vom Inhaber‘ nimmt die Entfernung als Eingabe.

## Geltungsbeginn

1. Jänner 2027 (§ 32 Abs 5). Die Übergangsregel des § 31 Abs 4 gilt für Plätze, die an diesem Tag bestehen.

## Nicht modelliert

Die KFG-Begriffe ‚Wohnmobil‘ (§ 2 Z 28a KFG 1967) als Eingabe, das Verfahren der Anzeige, die Gestaltungsverordnung nach § 2 Abs 5, die Kennzeichnung im Einzelnen, die Verständigungsfristen nach § 3 Abs 4 und § 4 Abs 4 und die sinngemäße Anwendung der §§ 11 bis 17 (§ 3 Abs 5) und der §§ 12, 14 bis 17 (§ 4 Abs 5) sind nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 2 bis 4, §§ 2 bis 4, § 20 Abs 4, § 31 Abs 4 BgldCampG (ab 2027): Wohnmobilstell- und Mikrocampingplätze, Anzeige | `mikro_oder_offen`, `wartefrist_beispiel`, `untersagung_nachbarschaft`, `mikro_ohne_wasser_untersagt`, `verweildauer_grenze`

namespace AustrianLawLean.BgldCampG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.BgldCampG.Verfahren (ab2027)

/-- Die beiden anzeigepflichtigen Platzarten. -/
inductive Platz where
  | wohnmobilstellplatz
  | mikrocampingplatz
  deriving DecidableEq

/-! ## Begriffe (§ 1 Abs 3 und 4) -/

/-- § 1 Abs 3: Wohnmobilstellplatz für Wohnmobile mit Abwasser- und Fäkaltanks bzw. Kassettentoiletten, höchstens 20 Standplätze, mehr als eine Woche pro Jahr, ständig wechselnde Gäste, höchstens eine Woche Verweildauer. -/
def istWohnmobilstellplatz (stichtag : Datum) (standplaetze tageProJahr verweilTageMax : Nat)
    (nurWohnmobileMitTanks staendigWechselndeGaeste : Bool) : Option Bool :=
  if !ab2027 stichtag then none
  else some (nurWohnmobileMitTanks && staendigWechselndeGaeste && decide (standplaetze ≤ 20) &&
    decide (7 < tageProJahr) && decide (verweilTageMax ≤ 7))

theorem wohnmobil_grenze :
    istWohnmobilstellplatz ⟨2027, 1, 1⟩ 20 8 7 true true = some true ∧
      istWohnmobilstellplatz ⟨2027, 1, 1⟩ 21 8 7 true true = some false ∧
      istWohnmobilstellplatz ⟨2027, 1, 1⟩ 20 7 7 true true = some false ∧
      istWohnmobilstellplatz ⟨2027, 1, 1⟩ 20 8 8 true true = some false ∧
      istWohnmobilstellplatz ⟨2027, 1, 1⟩ 20 8 7 false true = some false ∧
      istWohnmobilstellplatz ⟨2026, 12, 31⟩ 20 8 7 true true = none := by
  decide

/-- § 1 Abs 4: Mikrocampingplatz. Die Grenzen „höchstens fünf Standplätze oder zehn Personen“ sind durch „oder“ verbunden: beide eingehalten ja, beide überschritten nein, sonst offen. Geprüft ist nur Abs 4: Bei zehn Personen oder sechs Standplätzen für mehr als eine Woche pro Jahr sind auch die Merkmale des Campingplatzes (Abs 1) erfüllt, und das Gesetz sagt nicht, was vorgeht (`Begriff.campingplatzAb2027`). -/
def istMikrocampingplatz (stichtag : Datum) (standplaetze personen tageProJahr verweilTageMax : Nat)
    (staendigWechselndeGaeste : Bool) : Wertung :=
  if !ab2027 stichtag then .offen
  else if !(staendigWechselndeGaeste && decide (7 < tageProJahr) && decide (verweilTageMax ≤ 7)) then .nein
  else if standplaetze ≤ 5 then (if personen ≤ 10 then .ja else .offen)
  else (if personen ≤ 10 then .offen else .nein)

theorem mikro_oder_offen :
    istMikrocampingplatz ⟨2027, 1, 1⟩ 5 10 8 7 true = .ja ∧
      istMikrocampingplatz ⟨2027, 1, 1⟩ 6 10 8 7 true = .offen ∧
      istMikrocampingplatz ⟨2027, 1, 1⟩ 5 11 8 7 true = .offen ∧
      istMikrocampingplatz ⟨2027, 1, 1⟩ 6 11 8 7 true = .nein ∧
      istMikrocampingplatz ⟨2027, 1, 1⟩ 5 10 7 7 true = .nein ∧
      istMikrocampingplatz ⟨2027, 1, 1⟩ 5 10 8 8 true = .nein ∧
      istMikrocampingplatz ⟨2027, 1, 1⟩ 5 10 8 7 false = .nein := by
  decide

/-! ## Verweildauer und Flächenanteil (§ 1 Abs 2, § 20 Abs 4) -/

/-- Bereitstellung, für die das Gesetz eine Höchstverweildauer nennt. -/
inductive Bereitstellung where
  | campingplatzWechselnde
  | wohnmobilstellplatz
  | mikrocampingplatz
  | mobilheimplatzWechselnde
  deriving DecidableEq

/-- Höchste Verweildauer in Tagen (§ 1 Abs 2 bis 4, § 20 Abs 4). -/
def hoechstverweildauerTage : Bereitstellung → Nat
  | .campingplatzWechselnde => 28
  | .wohnmobilstellplatz => 7
  | .mikrocampingplatz => 7
  | .mobilheimplatzWechselnde => 28

/-- Überschreitet ein Aufenthalt die Höchstdauer? -/
def verweildauerUeberschritten (stichtag : Datum) (b : Bereitstellung) (tage : Nat) : Option Bool :=
  if !ab2027 stichtag then none else some (decide (hoechstverweildauerTage b < tage))

theorem verweildauer_grenze :
    verweildauerUeberschritten ⟨2027, 1, 1⟩ .campingplatzWechselnde 28 = some false ∧
      verweildauerUeberschritten ⟨2027, 1, 1⟩ .campingplatzWechselnde 29 = some true ∧
      verweildauerUeberschritten ⟨2027, 1, 1⟩ .mikrocampingplatz 8 = some true ∧
      verweildauerUeberschritten ⟨2027, 1, 1⟩ .wohnmobilstellplatz 7 = some false ∧
      verweildauerUeberschritten ⟨2027, 1, 1⟩ .mobilheimplatzWechselnde 29 = some true ∧
      verweildauerUeberschritten ⟨2026, 6, 1⟩ .mikrocampingplatz 8 = none := by
  decide

/-- § 1 Abs 2: Aufstellung für wechselnde Gäste durch den Inhaber auf höchstens 35 % der Standplatzfläche, bei höchstens 28 Tagen Verweildauer. Über die eigenen Zelte und Fahrzeuge der Gäste sagt Abs 2 nichts (`ortDurchInhaber = false` ergibt `none`), ebenso nichts über Dauergäste (`staendigWechselndeGaeste = false` ergibt `none`). Die für Mobilheime verlangten §§ 23 bis 26 sind hier nicht geprüft. `flaecheWechselnde` und `flaecheGesamt` in m². -/
def wechselndeAufstellungZulaessig (stichtag : Datum) (flaecheWechselnde flaecheGesamt verweilTage : Nat)
    (ortDurchInhaber staendigWechselndeGaeste : Bool) : Option Bool :=
  if !ab2027 stichtag then none
  else if !ortDurchInhaber || !staendigWechselndeGaeste then none
  else some (decide (100 * flaecheWechselnde ≤ 35 * flaecheGesamt) && decide (verweilTage ≤ 28))

theorem anteil_grenze :
    wechselndeAufstellungZulaessig ⟨2027, 1, 1⟩ 350 1000 28 true true = some true ∧
      wechselndeAufstellungZulaessig ⟨2027, 1, 1⟩ 351 1000 28 true true = some false ∧
      wechselndeAufstellungZulaessig ⟨2027, 1, 1⟩ 350 1000 29 true true = some false ∧
      wechselndeAufstellungZulaessig ⟨2027, 1, 1⟩ 350 1000 28 false true = none ∧
      wechselndeAufstellungZulaessig ⟨2027, 1, 1⟩ 350 1000 28 true false = none := by
  decide

/-! ## Lage und Ausstattung (§ 2 Abs 2 und 3) -/

/-- Widmungen, die § 2 Abs 2 für Wohnmobilstellplätze nennt, und alle anderen. -/
inductive WidmungWohnmobil where
  | gruenflaecheCampingplatz
  | dorfgebiet
  | industriegebiet
  | betriebsgebiet
  | erholungTourismus
  | gemischtesBaugebiet
  | sonstige
  deriving DecidableEq

/-- § 2 Abs 2 Satz 1: Zulässige Widmung für einen Wohnmobilstellplatz. -/
def wohnmobilWidmungPasst (stichtag : Datum) (w : WidmungWohnmobil) : Option Bool :=
  if !ab2027 stichtag then none else some (w != .sonstige)

theorem wohnmobil_widmung_beispiel :
    wohnmobilWidmungPasst ⟨2027, 1, 1⟩ .industriegebiet = some true ∧
      wohnmobilWidmungPasst ⟨2027, 1, 1⟩ .sonstige = some false := by
  decide

/-- § 2 Abs 3: Angaben zu einem Mikrocampingplatz (Meter von der Gebäudefront, Weg zu Trinkwasser und Entleerung). -/
structure MikroAngaben where
  beiVerkostungErzeugungOderGastgewerbe : Bool
  vomInhaberDerEinrichtung : Bool
  abstandZurGebaeudefrontM : Nat
  bestehendeGeeigneteFlaeche : Bool
  wegTrinkwasserEntleerungAbfallM : Nat
  zeltErmoeglicht : Bool
  toiletteUndWaschgelegenheit : Bool
  gekennzeichnet : Bool

/-- § 2 Abs 3: Erfüllt der Mikrocampingplatz die Voraussetzungen? Die Widmung spielt keine Rolle. -/
def mikroAusstattung (stichtag : Datum) (a : MikroAngaben) : Option Bool :=
  if !ab2027 stichtag then none
  else some (a.beiVerkostungErzeugungOderGastgewerbe && a.vomInhaberDerEinrichtung &&
    decide (a.abstandZurGebaeudefrontM ≤ 100) && a.bestehendeGeeigneteFlaeche &&
    decide (a.wegTrinkwasserEntleerungAbfallM ≤ 250) && (!a.zeltErmoeglicht || a.toiletteUndWaschgelegenheit) &&
    a.gekennzeichnet)

/-- Ein Mikrocampingplatz an einem Heurigen, ohne Zelte. -/
def beispielMikro : MikroAngaben := ⟨true, true, 100, true, 250, false, false, true⟩

theorem mikro_ausstattung_grenzen :
    mikroAusstattung ⟨2027, 1, 1⟩ beispielMikro = some true ∧
      mikroAusstattung ⟨2027, 1, 1⟩ { beispielMikro with abstandZurGebaeudefrontM := 101 } = some false ∧
      mikroAusstattung ⟨2027, 1, 1⟩ { beispielMikro with wegTrinkwasserEntleerungAbfallM := 251 } = some false ∧
      mikroAusstattung ⟨2027, 1, 1⟩ { beispielMikro with zeltErmoeglicht := true } = some false ∧
      mikroAusstattung ⟨2027, 1, 1⟩ { beispielMikro with zeltErmoeglicht := true, toiletteUndWaschgelegenheit := true }
        = some true ∧
      mikroAusstattung ⟨2027, 1, 1⟩ { beispielMikro with gekennzeichnet := false } = some false := by
  decide

/-! ## Anzeige: Wartefrist und Untersagung (§§ 3 und 4) -/

/-- Wochen, die nach der Anzeige ohne Untersagung vergehen müssen. -/
def wartefristWochen : Platz → Nat
  | .wohnmobilstellplatz => 6
  | .mikrocampingplatz => 4

/-- § 3 Abs 2, § 4 Abs 2: Steht der Aufnahme des Betriebs am Tag `heute` die Wartefrist nicht (mehr) entgegen? `ja` heißt nicht, dass
    betrieben werden darf: Die Wartefrist ist nur eine notwendige Bedingung („darf erst aufgenommen werden, wenn“), die übrigen
    Anforderungen (§ 2) sind nicht geprüft. `untersagt`: eine Untersagung ist erfolgt. `bestandBeimInkrafttreten`: der Platz bestand am 1. Jänner 2027 (§ 31 Abs 4 ordnet nur die Anzeige an, keine Wartefrist): `offen`. Eine Anzeige vor 2027: `offen`. `.ja` nur, wenn die Frist sicher verstrichen ist. -/
def wartefristErfuellt (p : Platz) (anzeige heute : Datum) (untersagt bestandBeimInkrafttreten : Bool) : Wertung :=
  if !ab2027 heute then .offen
  else if untersagt then .nein
  else if bestandBeimInkrafttreten || !ab2027 anzeige then .offen
  else
    let ende := Datum.plusTage anzeige (7 * wartefristWochen p)
    if Datum.lt (fristendeAvg33 ende) heute then .ja else if Datum.le heute ende then .nein else .offen

/-- Anzeige am 4. Jänner 2027: Die sechs Wochen enden am 15. Februar 2027, einem Montag; die vier Wochen am 1. Februar 2027. Anzeige am 6. Februar 2027 (Samstag): vier Wochen enden am Samstag, 6. März; bis Montag, 8. März, ist es offen. -/
theorem wartefrist_beispiel :
    wartefristErfuellt .wohnmobilstellplatz ⟨2027, 1, 4⟩ ⟨2027, 2, 15⟩ false false = .nein ∧
      wartefristErfuellt .wohnmobilstellplatz ⟨2027, 1, 4⟩ ⟨2027, 2, 16⟩ false false = .ja ∧
      wartefristErfuellt .mikrocampingplatz ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ false false = .ja ∧
      wartefristErfuellt .mikrocampingplatz ⟨2027, 2, 6⟩ ⟨2027, 3, 6⟩ false false = .nein ∧
      wartefristErfuellt .mikrocampingplatz ⟨2027, 2, 6⟩ ⟨2027, 3, 8⟩ false false = .offen ∧
      wartefristErfuellt .mikrocampingplatz ⟨2027, 2, 6⟩ ⟨2027, 3, 9⟩ false false = .ja ∧
      wartefristErfuellt .mikrocampingplatz ⟨2027, 1, 4⟩ ⟨2027, 2, 2⟩ true false = .nein ∧
      wartefristErfuellt .wohnmobilstellplatz ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ false true = .offen ∧
      wartefristErfuellt .wohnmobilstellplatz ⟨2026, 12, 1⟩ ⟨2027, 3, 1⟩ false false = .offen ∧
      wartefristErfuellt .wohnmobilstellplatz ⟨2026, 11, 2⟩ ⟨2026, 12, 31⟩ false false = .offen := by
  decide +kernel

/-- Tatsachen und Wertungen zur Untersagung. Die Felder `…Im500m`: Im Umkreis von 500 m betreiben Inhaber, Angehörige (§ 36a AVG) oder eine Einflussperson einen Platz dieser Art; der Mikrocampingplatz im Umkreis zählt nur beim Wohnmobilstellplatz (§ 3 Abs 3 Z 4), der im Verbund mit demselben Betrieb nur beim Mikrocampingplatz (§ 4 Abs 3 Z 4). -/
structure Anzeigefall where
  platzartVoraussetzungen : Wertung
  anlageVoraussetzungen : Wertung
  interessenStehenEntgegen : Wertung
  wohnmobilstellplatzIm500m : Bool
  mikrocampingplatzIm500m : Bool
  mikrocampingplatzImVerbundMitBetriebInGemeinde : Bool

/-- § 3 Abs 3, § 4 Abs 3: Ist der Betrieb mit Bescheid zu untersagen? `platzartVoraussetzungen`: **alle** Voraussetzungen der jeweiligen
    Platzart, beim Wohnmobilstellplatz § 2 Abs 2 (Widmung, Abstellfläche, Verbindung zur Straße, Strom, Fäkalien, Kennzeichnung), beim
    Mikrocampingplatz § 2 Abs 3 (Zusammenhang mit Betrieb, Abstand, Fläche, Trinkwasser und Entleerung, gegebenenfalls Toilette und
    Waschgelegenheit, Kennzeichnung); `anlageVoraussetzungen`: § 2 Abs 4. -/
def zuUntersagen (stichtag : Datum) (p : Platz) (f : Anzeigefall) : Wertung :=
  if !ab2027 stichtag then .offen
  else
    let nachbar := match p with
      | .wohnmobilstellplatz => f.wohnmobilstellplatzIm500m || f.mikrocampingplatzIm500m
      | .mikrocampingplatz => f.wohnmobilstellplatzIm500m || f.mikrocampingplatzImVerbundMitBetriebInGemeinde
    Wertung.oder (Wertung.oder (Wertung.oder (Wertung.nicht f.platzartVoraussetzungen) (Wertung.ofBool nachbar))
      (Wertung.nicht f.anlageVoraussetzungen)) f.interessenStehenEntgegen

/-- Ein Platz ohne Mängel und ohne Konkurrenz. -/
def beispielFall : Anzeigefall := ⟨.ja, .ja, .nein, false, false, false⟩

theorem untersagung_nachbarschaft :
    zuUntersagen ⟨2026, 12, 31⟩ .wohnmobilstellplatz beispielFall = .offen ∧
      zuUntersagen ⟨2027, 1, 1⟩ .wohnmobilstellplatz beispielFall = .nein ∧
      zuUntersagen ⟨2027, 1, 1⟩ .wohnmobilstellplatz { beispielFall with mikrocampingplatzIm500m := true } = .ja ∧
      zuUntersagen ⟨2027, 1, 1⟩ .mikrocampingplatz { beispielFall with mikrocampingplatzIm500m := true } = .nein ∧
      zuUntersagen ⟨2027, 1, 1⟩ .mikrocampingplatz
        { beispielFall with mikrocampingplatzImVerbundMitBetriebInGemeinde := true } = .ja ∧
      zuUntersagen ⟨2027, 1, 1⟩ .mikrocampingplatz { beispielFall with wohnmobilstellplatzIm500m := true } = .ja ∧
      zuUntersagen ⟨2027, 1, 1⟩ .wohnmobilstellplatz { beispielFall with anlageVoraussetzungen := .nein } = .ja ∧
      zuUntersagen ⟨2027, 1, 1⟩ .wohnmobilstellplatz { beispielFall with interessenStehenEntgegen := .offen }
        = .offen := by
  decide

/-- Ein Mikrocampingplatz ohne gesicherte Trinkwasserversorgung erfüllt § 2 Abs 3 nicht (`mikroAusstattung`: Weg zum Trinkwasser über
    250 m) und wird untersagt (§ 4 Abs 3 Z 1). -/
theorem mikro_ohne_wasser_untersagt :
    mikroAusstattung ⟨2027, 1, 1⟩ { beispielMikro with wegTrinkwasserEntleerungAbfallM := 500 } = some false ∧
      zuUntersagen ⟨2027, 1, 1⟩ .mikrocampingplatz { beispielFall with platzartVoraussetzungen := .nein } = .ja := by
  decide

/-- Behörde, bei der anzuzeigen ist (§ 3 Abs 1, § 4 Abs 1). -/
def anzeigeBei : Platz → Verfahren.Behoerde
  | .wohnmobilstellplatz => .bezirksverwaltungsbehoerde
  | .mikrocampingplatz => .gemeinde

/-- Unterlagen der Mikrocampingplatz-Anzeige (§ 4 Abs 1 Z 1 bis 4). Beim Wohnmobilstellplatz sind es die vier Unterlagen des § 6 Abs 1. -/
def unterlagenMikroVollstaendig (eigentumsnachweisOderZustimmung lageplanMitStellplaetzen
    eignungsnachweis trinkwasserUndEntleerungsnachweis : Bool) : Bool :=
  eigentumsnachweisOderZustimmung && lageplanMitStellplaetzen && eignungsnachweis && trinkwasserUndEntleerungsnachweis

theorem unterlagen_beispiel :
    unterlagenMikroVollstaendig true true true true = true ∧
      unterlagenMikroVollstaendig true true true false = false ∧
      anzeigeBei .mikrocampingplatz = .gemeinde := by
  decide

end AustrianLawLean.BgldCampG.Anzeige
