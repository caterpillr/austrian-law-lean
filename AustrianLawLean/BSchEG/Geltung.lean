import AustrianLawLean.BSchEG.Anspruch

/-!
# Bauarbeiter-Schlechtwetterentschädigung: Eigenregie, Überlassung, Metalltechnik und Fassaden (§ 1 Abs 3, 5, 6, 7 BSchEG 1957)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026 (abgefragt am 24. 12. 2026), CC BY 4.0.
Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (BSchEG 1957), BGBl. Nr. 129/1957, Gesetzesnummer `10008167`:
§ 1 (`NOR40279684`, Fassung ab 30. 7. 2026). Zum Vergleich gelesen: § 1 in den Fassungen `NOR40263565` (Stand 29. 7. 2026) und
`NOR40232212` (Stand 31. 10. 2024).

Zitate:
* **§ 1 Abs 3 BSchEG:** „Der Geltungsbereich dieses Bundesgesetzes erstreckt sich auch auf Arbeiten, die von öffentlich-rechtlichen
  Körperschaften sowie den von diesen verwalteten Anstalten, Stiftungen und Fonds in Eigenregie durchgeführt werden, soweit diese
  Arbeiten ihrer Art nach in die Gewerbeberechtigung eines der im Abs. 1 angeführten Betriebe fallen würden. Güterwegebauten, die von
  öffentlich-rechtlichen Körperschaften mit eigenen land- und fortwirtschaftlichen Arbeitskräften in Eigenregie durchgeführt werden,
  fallen jedoch nicht unter den Geltungsbereich dieses Bundesgesetz.“
* **§ 1 Abs 5 BSchEG:** „Arbeitskräfteüberlassungsbetriebe fallen bezüglich jener Arbeitnehmer in den Geltungsbereich dieses
  Bundesgesetzes, die an Betriebe gemäß Abs. 1 überlassen werden.“
* **§ 1 Abs 6 Satz 1 und 3 BSchEG:** „Die Bestimmungen dieses Bundesgesetzes finden keine Anwendung auf Betriebe, die über eine
  unbeschränkte oder eingeschränkte Gewerbeberechtigung Metalltechnik im Sinne der Gewerbeordnung 1994 – GewO 1994, BGBl.
  Nr. 194/1994, verfügen.“ „Ferner finden die Bestimmungen dieses Bundesgesetzes im Rahmen von auftragsbezogenen Ergänzungsarbeiten
  bei vorgehängten hinterlüfteten Fassaden keine Anwendung, auch wenn es sich um Tätigkeiten der in Abs. 1, 1a, 2, 2a und 3 des
  Bauarbeiter-Urlaubs- und Abfertigungsgesetzes – BUAG, BGBl. Nr. 414/1972, aufgezählten Betriebsarten handelt.“
* **§ 1 Abs 7 BSchEG:** „Die Bestimmungen dieses Bundesgesetzes finden Anwendung auf Metalltechnikbetriebe, die vorgehängte
  hinterlüftete Fassaden errichten, sofern die Fassadenelemente bei Naturstein, Kunststein oder Beton eine Materialstärke von 2 cm
  überschreiten, bei Faserzement eine Materialstärke bis zu 0,7 cm aufweisen oder eine maximale Flächengröße von 0,25 m² aufweisen
  (Wandschindel), die Fassadenelemente aus Holz montieren, die auftragsbezogen ausschließlich von einem anderen Betrieb hergestellte
  Sandwichpaneele montieren, die auftragsbezogen ausschließlich kleinformatige Metallplatten, die üblicherweise auf dem Dach
  verwendet werden und eine maximale Flächengröße von 0,25 m² aufweisen, auch auf der Fassade montieren, sofern diese nicht Teil
  einer vorgehängten hinterlüfteten Fassade sind.“

## Geltungsbeginn

§ 1 Abs 3 wird ab 1. 11. 2024 gerechnet (`eigenregieErfasst`), weil er auf die Aufzählung des Abs 1 verweist, die erst seit der
Fassung BGBl. I Nr. 120/2024 die Spenglerbetriebe nennt (§ 19 Abs 18). § 1 Abs 6 und 7 treten nach § 19 Abs 19 mit dem der Kundmachung des BGBl. I Nr. 66/2026 folgenden Tag in Kraft (Fassung ab
30. 7. 2026); die Fassung `NOR40263565` kennt beide Absätze nicht. Für frühere Tage gibt `arbeitErfasst` `none`. § 1 Abs 5 lautete
in `NOR40232212` anders (Arbeitnehmer, die nach § 2 Abs 1 lit. h BUAG in den Sachbereich der Urlaubsregelung einbezogen sind); die
geltende Fassung gilt nach § 19 Abs 18 ab 1. 11. 2024. Vor dem 1. 4. 2021 wurden keine Fassungen gelesen (`ueberlassungErfasst`
gibt `none`).

## Rechtsprechung

Abfrage `ris.py judikatur "BArbSchlwEntschG" --gericht Vwgh` (62 Rechtssätze, 24. 12. 2026).
* **VwGH 17. 10. 1995, 95/08/0071** und **VwGH 18. 9. 2012, 2012/11/0101** (ECLI:AT:VWGH:2012:2012110101.X03): Die Aufzählung des § 1
  Abs 1 ist taxativ (im Modell: `Anspruch.imKatalog`).
* **VwGH 22. 10. 1987, 86/09/0152** (ECLI:AT:VWGH:1987:1986090152.X01) und 90/09/0067 sagen, die bloße Personalbereitstellung falle
  nicht unter § 1 Abs 1. Sie ergingen vor § 1 Abs 5 (in Kraft seit 1. 8. 1998, § 19 Abs 2) und sind durch ihn überholt; das Modell
  folgt dem geltenden Abs 5.

## Befunde

* **Ein Metalltechnikbetrieb ist nicht einfach draußen** (`holz_erfasst`, `stein_grenze`, `faserzement_grenze`,
  `metallplatten_grenze`): Abs 6 Satz 1 nimmt Betriebe mit Gewerbeberechtigung Metalltechnik aus, Abs 7 holt bestimmte Montagen
  zurück: Stein oder Beton über 2 cm, Faserzement bis 0,7 cm oder bis 0,25 m², Holz, fremd hergestellte Sandwichpaneele und kleine
  Metallplatten außerhalb einer hinterlüfteten Fassade.
* **Ohne Metalltechnik fällt die Ergänzungsarbeit immer heraus** (`ergaenzungsarbeit_nein`): auch bei einem Betrieb aus dem
  Katalog. Bei einem Metalltechnikbetrieb mit einer Montage, die Abs 7 nennt oder offen lässt, bleibt es offen.

## Lesarten

* **Aufbau des Abs 7:** Die Relativsätze („die … errichten“, „die … montieren“, dreimal) werden als Aufzählung von Fällen gelesen,
  von denen einer genügt. Die Maßangaben gehören nur zum ersten Fall.
* **Faserzement:** „oder eine maximale Flächengröße von 0,25 m² aufweisen“ wird auf Faserzement bezogen. Ob ein kleines Element aus
  einem anderen Werkstoff als „Wandschindel“ genügt, bleibt `offen` (`anderer_werkstoff_klein_offen`).
* **Je Arbeit:** Abs 7 spricht von ‚Metalltechnikbetrieben‘. `arbeitErfasst` beurteilt die einzelne Montage; ob Abs 7 nur sie oder
  den ganzen Betrieb zurückholt, sagt der Text nicht (beim Beitrag deshalb `offen`, `BSchEG.Beitragspflicht.beitragspflichtig`).
* **Ergänzungsarbeit ohne Metalltechnik:** Satz 3 wird auf alle Betriebe bezogen (‚Ferner‘, mit den Betriebsarten des BUAG). Gegenlesart:
  Er knüpft an die Metalltechnikbetriebe des Satzes 1 an.
* **Ergänzungsarbeit und Abs 7 zugleich:** Trifft beides zu, bleibt das Ergebnis `offen`; welcher Satz vorgeht, sagt der Text nicht.

## Nicht modelliert

* § 1 Abs 4 (Einbeziehung durch Verordnung) und Abs 6 Satz 2 (Abgrenzung des Gewerbeumfangs nach Ausbildungs- und
  Meisterprüfungsordnung): Ob eine Gewerbeberechtigung Metalltechnik vorliegt, ist Eingabe.
* Was eine ‚auftragsbezogene Ergänzungsarbeit‘ ist: Eingabe.
* Spenglerbetriebe, die unter § 40 Abs 52 BUAG fallen: `arbeitErfasst` wendet auf sie nur § 1 Abs 6 und 7 an. Ob das Gesetz für sie
  bis zum Ende der Einbeziehung in das BUAG weiter gilt (§ 19 Abs 19 Satz 4 und 5), ist offen; beim Beitrag führt
  `BSchEG.Beitragspflicht.beitragspflichtig` das als `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 3, 5, 6, 7 BSchEG 1957 | `stein_grenze`, `faserzement_grenze`, `ergaenzungsarbeit_nein`, `holz_erfasst`

namespace AustrianLawLean.BSchEG.Geltung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open AustrianLawLean.BSchEG.Anspruch (Betriebsart imKatalog)

/-! ## Eigenregie (§ 1 Abs 3) -/

/-- § 1 Abs 3 in der geltenden Aufzählung des Abs 1: Fällt eine Arbeit, die eine öffentlich-rechtliche Körperschaft (oder eine von ihr
    verwaltete Anstalt, Stiftung oder ein Fonds) in Eigenregie durchführt, unter diesen Absatz? `art` ist der Betrieb aus Abs 1, in
    dessen Gewerbeberechtigung die Arbeit ihrer Art nach fiele; `gueterwegMitEigenenKraeften`: Güterwegebau mit eigenen land- und
    forstwirtschaftlichen Arbeitskräften. Ohne Datum; für einen Tag siehe `eigenregieErfasst`. -/
def eigenregieNachKatalog (art : Betriebsart) (gueterwegMitEigenenKraeften : Bool) : Bool :=
  !gueterwegMitEigenenKraeften && imKatalog art

/-- § 1 Abs 3 am Tag `stichtag`. `none` vor dem 1. 11. 2024: Bis dahin nannte Abs 1 die Spenglerbetriebe nicht. -/
def eigenregieErfasst (stichtag : Datum) (art : Betriebsart) (gueterwegMitEigenenKraeften : Bool) : Option Bool :=
  if stichtag.lt ⟨2024, 11, 1⟩ then none else some (eigenregieNachKatalog art gueterwegMitEigenenKraeften)

/-- **Satz (Güterwege, Abs 3 Satz 2):** Ein Güterwegebau mit eigenen land- und forstwirtschaftlichen Arbeitskräften fällt nie darunter,
    auch wenn er seiner Art nach Straßenbau ist (ausgewiesen: entfaltet nur die Definition). -/
theorem eigenregie_gueterweg (art : Betriebsart) : eigenregieNachKatalog art true = false := rfl

example : eigenregieErfasst ⟨2024, 10, 31⟩ .spengler false = none ∧
    eigenregieErfasst ⟨2024, 11, 1⟩ .spengler false = some true ∧
    eigenregieErfasst ⟨2026, 12, 9⟩ .strassenbau false = some true ∧
    eigenregieErfasst ⟨2026, 12, 9⟩ .strassenbau true = some false ∧
    eigenregieErfasst ⟨2026, 12, 9⟩ .stahlbrueckenbau false = some false := by decide

example : eigenregieNachKatalog .strassenbau true = false := eigenregie_gueterweg .strassenbau

/-! ## Arbeitskräfteüberlassung (§ 1 Abs 5) -/

/-- § 1 Abs 5: Ist der Überlassungsbetrieb bezüglich dieses Arbeitnehmers erfasst? `anKatalogbetrieb`: Überlassung an einen Betrieb
    nach Abs 1; `buagUrlaub`: Der Arbeitnehmer ist nach § 2 Abs 1 lit. h BUAG in die Urlaubsregelung einbezogen (nur für die Fassung
    bis 31. 10. 2024). `none` vor dem 1. 4. 2021. -/
def ueberlassungErfasst (stichtag : Datum) (anKatalogbetrieb buagUrlaub : Bool) : Option Bool :=
  if stichtag.lt ⟨2021, 4, 1⟩ then none
  else if stichtag.lt ⟨2024, 11, 1⟩ then some buagUrlaub
  else some anKatalogbetrieb

/-- Grenzen der Fassungen: bis 31. 10. 2024 zählt die Einbeziehung nach dem BUAG, ab 1. 11. 2024 die Überlassung an einen Betrieb
    nach Abs 1. -/
theorem ueberlassung_grenze :
    ueberlassungErfasst ⟨2021, 3, 31⟩ true true = none ∧
    ueberlassungErfasst ⟨2021, 4, 1⟩ true false = some false ∧
    ueberlassungErfasst ⟨2024, 10, 31⟩ true false = some false ∧
    ueberlassungErfasst ⟨2024, 11, 1⟩ true false = some true ∧
    ueberlassungErfasst ⟨2026, 12, 1⟩ false true = some false := by decide

/-! ## Metalltechnik und Fassaden (§ 1 Abs 6 und 7) -/

/-- Was ein Metalltechnikbetrieb montiert. Stärken in Zehntelmillimetern (2 cm = 200, 0,7 cm = 70), Flächen in Quadratzentimetern
    (0,25 m² = 2500). -/
inductive Montage where
  /-- Vorgehängte hinterlüftete Fassade mit Elementen aus Naturstein, Kunststein oder Beton. -/
  | fassadeStein (staerke flaeche : Nat)
  /-- Vorgehängte hinterlüftete Fassade mit Elementen aus Faserzement. -/
  | fassadeFaserzement (staerke flaeche : Nat)
  /-- Vorgehängte hinterlüftete Fassade mit Elementen aus einem anderen Werkstoff (nicht Holz). -/
  | fassadeAnderes (flaeche : Nat)
  /-- Fassadenelemente aus Holz. -/
  | holzelemente
  /-- Sandwichpaneele; `vonAnderemHergestellt`: auftragsbezogen ausschließlich von einem anderen Betrieb hergestellt. -/
  | sandwichpaneele (vonAnderemHergestellt : Bool)
  /-- Kleinformatige Metallplatten; `dachueblich`: üblicherweise auf dem Dach verwendet; `nurDiese`: auftragsbezogen ausschließlich
      diese; `teilDerFassade`: Teil einer vorgehängten hinterlüfteten Fassade. -/
  | metallplatten (dachueblich nurDiese teilDerFassade : Bool) (flaeche : Nat)
  /-- Eine andere Tätigkeit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 1 Abs 7: Holt der Absatz diese Montage eines Metalltechnikbetriebs in den Geltungsbereich zurück? `nein`: Es bleibt bei der
    Ausnahme des Abs 6 Satz 1. -/
def abs7 : Montage → Wertung
  | .fassadeStein s f => if 200 < s then .ja else if f ≤ 2500 then .offen else .nein
  | .fassadeFaserzement s f => Wertung.ofBool (decide (s ≤ 70) || decide (f ≤ 2500))
  | .fassadeAnderes f => if f ≤ 2500 then .offen else .nein
  | .holzelemente => .ja
  | .sandwichpaneele v => Wertung.ofBool v
  | .metallplatten dach nur teil f => Wertung.ofBool (dach && nur && !teil && decide (f ≤ 2500))
  | .sonstige => .nein

/-- § 1 Abs 6 und 7: Ist die Arbeit erfasst? `metalltechnik`: Der Betrieb hat eine Gewerbeberechtigung Metalltechnik;
    `ergaenzungsarbeit`: auftragsbezogene Ergänzungsarbeit bei einer vorgehängten hinterlüfteten Fassade; `art` und `montage` die
    Betriebsart und, bei Metalltechnik, die Montage. `none` vor dem 30. 7. 2026. Ohne Metalltechnik gilt der Katalog des Abs 1; ein
    Betrieb außerhalb bleibt `offen` (Abs 4: Verordnung). -/
def arbeitErfasst (stichtag : Datum) (metalltechnik ergaenzungsarbeit : Bool) (art : Betriebsart) (montage : Montage) : Option Wertung :=
  if stichtag.lt ⟨2026, 7, 30⟩ then none
  else
    let sonst : Wertung := if metalltechnik then abs7 montage else if imKatalog art then .ja else .offen
    if ergaenzungsarbeit then
      some (if metalltechnik && abs7 montage != .nein then .offen else .nein)
    else some sonst

/-- § 1 Abs 6 und 7 gelten ab 30. 7. 2026. -/
theorem geltungsbeginn :
    arbeitErfasst ⟨2026, 7, 29⟩ true false .sonstige .holzelemente = none ∧
    arbeitErfasst ⟨2026, 7, 30⟩ true false .sonstige .holzelemente = some .ja := by decide

/-- **Satz (Ergänzungsarbeit, Abs 6 Satz 3):** Bei einem Betrieb ohne Gewerbeberechtigung Metalltechnik fällt die Ergänzungsarbeit
    heraus, welche Betriebsart auch immer. -/
theorem ergaenzungsarbeit_nein (tag : Datum) (h : tag.lt ⟨2026, 7, 30⟩ = false) (art : Betriebsart) (m : Montage) :
    arbeitErfasst tag false true art m = some .nein := by
  simp [arbeitErfasst, h]

example : arbeitErfasst ⟨2026, 12, 9⟩ false true .dachdecker .sonstige = some .nein :=
  ergaenzungsarbeit_nein _ (by decide) .dachdecker .sonstige

/-- Ergänzungsarbeit eines Metalltechnikbetriebs: `nein`, wenn Abs 7 die Montage nicht nennt, sonst `offen`. -/
theorem ergaenzungsarbeit_metalltechnik :
    arbeitErfasst ⟨2026, 12, 9⟩ true true .sonstige (.fassadeAnderes 100) = some .offen ∧
    arbeitErfasst ⟨2026, 12, 9⟩ true true .sonstige .sonstige = some .nein ∧
    arbeitErfasst ⟨2026, 12, 9⟩ true true .sonstige .holzelemente = some .offen := by decide

/-- Holzelemente, fremd hergestellte Sandwichpaneele: erfasst; eigene Paneele und andere Arbeiten: nicht. -/
theorem holz_erfasst :
    arbeitErfasst ⟨2026, 12, 9⟩ true false .sonstige .holzelemente = some .ja ∧
    abs7 (.sandwichpaneele true) = .ja ∧ abs7 (.sandwichpaneele false) = .nein ∧ abs7 .sonstige = .nein := by decide

/-- Stein und Beton: genau 2 cm genügt nicht („überschreiten“); ein kleines dünnes Element bleibt offen (Lesart „Wandschindel“). -/
theorem stein_grenze :
    abs7 (.fassadeStein 200 2501) = .nein ∧ abs7 (.fassadeStein 200 2500) = .offen ∧ abs7 (.fassadeStein 201 9000) = .ja := by decide

/-- Faserzement: bis 0,7 cm oder bis 0,25 m²; erst wenn beides überschritten ist, nicht. -/
theorem faserzement_grenze :
    abs7 (.fassadeFaserzement 70 9000) = .ja ∧ abs7 (.fassadeFaserzement 71 2500) = .ja ∧
    abs7 (.fassadeFaserzement 71 2501) = .nein := by decide

/-- Ein kleines Element aus einem anderen Werkstoff bleibt offen (Lesart zur „Wandschindel“), ein großes nicht erfasst. -/
theorem anderer_werkstoff_klein_offen : abs7 (.fassadeAnderes 2500) = .offen ∧ abs7 (.fassadeAnderes 2501) = .nein := by decide

/-- Metallplatten: alle vier Voraussetzungen zusammen. -/
theorem metallplatten_grenze :
    abs7 (.metallplatten true true false 2500) = .ja ∧ abs7 (.metallplatten true true false 2501) = .nein ∧
    abs7 (.metallplatten false true false 2500) = .nein ∧ abs7 (.metallplatten true false false 2500) = .nein ∧
    abs7 (.metallplatten true true true 2500) = .nein := by decide

/-- Ohne Metalltechnik entscheidet der Katalog; außerhalb bleibt es offen. -/
theorem ohne_metalltechnik :
    arbeitErfasst ⟨2026, 12, 9⟩ false false .zimmerei .sonstige = some .ja ∧
    arbeitErfasst ⟨2026, 12, 9⟩ false false .sonstige .holzelemente = some .offen ∧
    arbeitErfasst ⟨2026, 12, 9⟩ true false .zimmerei .sonstige = some .nein := by decide

end AustrianLawLean.BSchEG.Geltung
