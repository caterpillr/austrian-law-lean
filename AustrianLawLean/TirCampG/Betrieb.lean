import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Campinggesetz 2001: Anlagen auf Standplätzen, Aufsicht, Mängel, Nachfolge (§§ 6 Abs 1 lit c und Abs 3, 7 Abs 1, 2 und 4, 8 und 11)

Fassung: RIS, Landesrecht Tirol, Fassung vom 28. Dezember 2026, CC BY 4.0. Tiroler Campinggesetz 2001 (Gesetzesnummer `20000099`): § 5 (`LTI40002805`, seit 1. Juni 2001), § 6 (`LTI40051521`, ab 16. November 2024; § 6 Abs 1 lit c und Abs 3 gleichlautend seit 26. März 2021), § 7 (`LTI40002807`, seit 1. Juni 2001), § 8 (`LTI40002808`, seit 1. Juni 2001), § 11 (`LTI40035632`, ab 1. Jänner 2014).

Zitate:
* **§ 6 Abs 1 lit c Z 3 Tiroler Campinggesetz 2001:** „die dem Erholungszweck dienen oder aus Gründen der Standsicherheit erforderlich sind, sofern sie keine dauerhaften Fundamente aufweisen;“
* **§ 7 Abs 2 Tiroler Campinggesetz 2001:** „Bei Gefahr im Verzug ist der Zutritt auch außerhalb der Betriebszeiten zulässig.“
* **§ 8 Abs 1 Tiroler Campinggesetz 2001:** „die Einfluss auf die Erfordernisse nach § 5 Abs. 2 haben können, unverzüglich zu beheben oder beheben zu lassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit 1. Juni 2001 (§ 18 Abs 1); Übergangsbestimmungen in § 17. § 6 Abs 1 lit c und Abs 3 werden seit 26. März 2021 gerechnet, § 11 seit 1. Jänner 2014; diese Funktionen nehmen einen Stichtag und geben davor `none`. §§ 7 und 8 haben nur eine Fassung; ihre Funktionen sind auf Sachverhalte ab 1. Juni 2001 anzuwenden.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026. VwGH 18. November 2025, Ra 2025/06/0226: Der Begriff Campingplatz (§ 2 lit b) setzt keine Widmung voraus; die Ausweisung als Sonderfläche ist Voraussetzung dafür, dass das Vorhaben nicht nach § 4 Abs 4 lit c untersagt wird. LVwG Tirol, Suche „Tiroler Campinggesetz“: 54 Treffer, gelesen nur LVwG-2026/22/0820-3 (zu § 3); zu § 6 nicht gesondert gesucht.

## Befunde

* **Ein festes Fundament schließt den Anbau aus, auch wenn er der Erholung dient (`fundament_schliesst_aus`).**
* **Außerhalb der Betriebszeiten dürfen Organe nur bei Gefahr im Verzug auf den Platz (`ausserhalb_nur_bei_gefahr`).**

## Nicht modelliert

* § 5 Abs 1 (Betrieb nur auf Sonderfläche) und § 7 Abs 3 (die Behörde kann bei unmittelbarer Gefahr räumen): je allein an eine Voraussetzung geknüpft, eine Definition wäre die Eingabe selbst.
* § 5 Abs 2 (Stand der Technik, Hygiene, Gefährdung, Belästigung): Wertungen; im Modell geht ‚Einfluss auf diese Erfordernisse‘ als Wertung ein.
* § 6 Abs 1 lit a, b und Z 4 (Kurzzeitstandplatz, Freihaltung, Mobilheim-Grenze) und die Flächen stehen in `TirCampG.Bewilligung`; § 6 Abs 2 lit a in `TirCampG.Verfahren`.
* § 7 Abs 4 lit a und Abs 5 (Duldung, Zwangsgewalt), § 8 Abs 3 Sätze 2 bis 4 (Durchführung durch die Behörde), § 11 Sätze 2 und 3 (Auskünfte und Unterlagen an den Nachfolger, Anzeige des Rechtsübergangs).
* § 9 (Untersagung, Aufhebung, Schließung) steht in `TirCampG.Verfahren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 Abs 1 lit c und Abs 3, 7 Abs 1, 2 und 4, 8, 11 Tiroler Campinggesetz 2001 | `fundament_schliesst_aus`, `ausserhalb_nur_bei_gefahr`, `maengel_auftrag`

namespace AustrianLawLean.TirCampG.Betrieb

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- LGBl. Nr. 48/2021 (§ 6 Abs 1 lit c Z 4, Mobilheime): seit 26. März 2021. Vorher ist die Fassung der Liste nicht modelliert. -/
def seit2021 : Datum := ⟨2021, 3, 26⟩

/-! ## Was auf Standplätzen errichtet werden darf (§ 6 Abs 1 lit c) -/

/-- Art dessen, was auf einem Standplatz errichtet werden soll. -/
inductive Errichtet where
  | infrastruktur
  | handelsueblicherBestandteil
  | festerAnbau
  | mobilheim
  | anderes
  deriving DecidableEq, Repr

/-- § 6 Abs 1 lit c: Darf es errichtet werden? Infrastruktur (Z 1); handelsübliche Bestandteile nur jederzeit ortsveränderlich (Z 2); feste An- und Unterbauten, Balkone, Terrassen nur ohne dauerhaftes Fundament und wenn sie der Erholung dienen oder der Standsicherheit nötig sind (Z 3); Mobilheime (Z 4) sind hier `offen`, weil Flächenanteil, Größe und Altbestand in `TirCampG.Bewilligung` geprüft werden. Für Bestandteile und Anbauten gelten zusätzlich die Flächengrenzen des Schlussteils: `flaecheGewahrt` ist das Ergebnis von `TirCampG.Bewilligung.mobilheimGroesseOk` für die mobile Unterkunft mit allem, was dazukommt (`none`, wenn nicht geprüft, dann höchstens `offen`). `none` vor dem 26. März 2021. -/
def errichtungZulaessig (stichtag : Datum) (e : Errichtet) (ortsveraenderlich dauerhaftesFundament : Bool) (zweck : Wertung) (flaecheGewahrt : Option Bool) : Option Wertung :=
  if Datum.lt stichtag seit2021 then none
  else
    let flaeche : Wertung := match flaecheGewahrt with | some true => .ja | some false => .nein | none => .offen
    some (match e with
    | .infrastruktur => .ja
    | .mobilheim => .offen
    | .handelsueblicherBestandteil => if ortsveraenderlich then flaeche else .nein
    | .festerAnbau => if dauerhaftesFundament then .nein else zweck.und flaeche
    | .anderes => .nein)

/-- **Satz:** Ein fester Anbau mit dauerhaftem Fundament ist unzulässig, auch bei Erholungszweck; ohne Fundament entscheidet der Zweck. -/
theorem fundament_schliesst_aus :
    errichtungZulaessig ⟨2026, 9, 1⟩ .festerAnbau false true .ja (some true) = some .nein ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .festerAnbau false false .ja (some true) = some .ja ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .festerAnbau false false .ja (some false) = some .nein ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .festerAnbau false false .ja none = some .offen ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .festerAnbau false false .nein (some true) = some .nein ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .handelsueblicherBestandteil false false .nein (some true) = some .nein ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .handelsueblicherBestandteil true false .nein (some true) = some .ja ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .handelsueblicherBestandteil true false .nein (some false) = some .nein ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .anderes true false .ja (some true) = some .nein ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .mobilheim true false .ja (some true) = some .offen ∧
      errichtungZulaessig ⟨2026, 9, 1⟩ .infrastruktur false true .nein none = some .ja ∧
      errichtungZulaessig ⟨2021, 3, 26⟩ .anderes true false .ja none = some .nein ∧
      errichtungZulaessig ⟨2021, 3, 25⟩ .anderes true false .ja none = none := by
  decide

/-! ## Behördliche Befugnisse (§ 7) -/

/-- § 7 Abs 1 und 2: Dürfen die Organe den Platz betreten? Während der Betriebszeiten im erforderlichen Ausmaß zur Kontrolle von § 5 Abs 2 und § 6; außerhalb nur bei Gefahr im Verzug. -/
def zutrittZulaessig (inBetriebszeit : Bool) (zurKontrolle : Bool) (erforderlich gefahrImVerzug : Wertung) : Wertung :=
  Wertung.oder (if inBetriebszeit && zurKontrolle then erforderlich else .nein) gefahrImVerzug

theorem ausserhalb_nur_bei_gefahr :
    zutrittZulaessig false true .ja .nein = .nein ∧ zutrittZulaessig false true .ja .ja = .ja ∧ zutrittZulaessig true true .ja .nein = .ja ∧
      zutrittZulaessig true false .ja .nein = .nein ∧ zutrittZulaessig false true .ja .offen = .offen ∧ zutrittZulaessig true true .offen .nein = .offen := by
  decide

/-! ## Mängel (§ 8) -/

/-- Was die Behörde bei einem Mangel tut. -/
inductive Massnahme where
  | keine
  | inhaberMussBeheben
  | behoerdeTraegtMitFristAuf
  | sofortOhneVerfahren
  deriving DecidableEq, Repr

/-- § 8 Abs 1 bis 3: Bei unmittelbarer Gefahr trägt die Behörde die sofort nötigen Maßnahmen ohne weiteres Verfahren auf (Abs 3; das knüpft nur an die Gefahr). Sonst hat der Inhaber einen Mangel mit möglichem Einfluss auf § 5 Abs 2 unverzüglich zu beheben (Abs 1); erst wenn er dem nicht nachkommt (`saeumig`), trägt die Behörde die Maßnahmen mit Frist auf (Abs 2). -/
def massnahme (einflussMoeglich behoben saeumig unmittelbareGefahr : Bool) : Massnahme :=
  if unmittelbareGefahr then .sofortOhneVerfahren
  else if behoben then .keine
  else if !einflussMoeglich then .keine
  else if saeumig then .behoerdeTraegtMitFristAuf
  else .inhaberMussBeheben

theorem maengel_auftrag :
    massnahme true false false false = .inhaberMussBeheben ∧ massnahme true false true false = .behoerdeTraegtMitFristAuf ∧
      massnahme true false false true = .sofortOhneVerfahren ∧ massnahme false false false true = .sofortOhneVerfahren ∧
      massnahme true true true true = .sofortOhneVerfahren ∧ massnahme true true true false = .keine ∧ massnahme false false true false = .keine := by
  decide

/-! ## Pflichten und Auskünfte (§§ 6 Abs 3, 7 Abs 4) -/

/-- § 6 Abs 3: Hat die Behörde die Herstellung des gesetzmäßigen Zustandes aufzutragen? Ja, wenn der Inhaber den Pflichten nach § 6 Abs 1 oder Abs 2 lit b nicht nachkommt. -/
def herstellungAufzutragen (stichtag : Datum) (abs1Erfuellt platzordnungErfuellt : Wertung) : Option Wertung :=
  if Datum.lt stichtag seit2021 then none
  else some (match Wertung.und abs1Erfuellt platzordnungErfuellt with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen)

theorem herstellung_faelle_tircamp :
    let t : Datum := ⟨2026, 9, 1⟩
    herstellungAufzutragen t .ja .ja = some .nein ∧ herstellungAufzutragen t .nein .ja = some .ja ∧
      herstellungAufzutragen t .ja .nein = some .ja ∧ herstellungAufzutragen t .ja .offen = some .offen ∧
      herstellungAufzutragen ⟨2021, 3, 25⟩ .nein .ja = none := by
  decide

/-- § 7 Abs 4 lit b: Muss der Inhaber Auskunft erteilen? Nicht, soweit er sich oder eine in § 38 VStG genannte Person der Gefahr einer Strafverfolgung aussetzen würde und das glaubhaft macht. Die Einsicht in Unterlagen ist davon nicht berührt. -/
def auskunftspflicht (gefahrStrafverfolgung glaubhaftGemacht : Bool) : Bool := !(gefahrStrafverfolgung && glaubhaftGemacht)

theorem auskunft_verweigern :
    auskunftspflicht true true = false ∧ auskunftspflicht true false = true ∧ auskunftspflicht false true = true := by
  decide

/-! ## Nachfolge (§ 11) -/

/-- § 11: Bestehen Rechte und Pflichten aus einer Entscheidung nach einem Inhaberwechsel weiter? Für anlagenbezogene Entscheidungen ja; zu anderen schweigt § 11 (`offen`). Ohne Wechsel stellt sich die Frage nicht (`ja`). -/
def pflichtenBleiben (stichtag : Datum) (anlagenbezogen inhaberWechsel : Bool) : Option Wertung :=
  if Datum.lt stichtag ⟨2014, 1, 1⟩ then none
  else some (if anlagenbezogen || !inhaberWechsel then .ja else .offen)

theorem anlagenbezogen_bleibt :
    pflichtenBleiben ⟨2026, 9, 1⟩ true true = some .ja ∧ pflichtenBleiben ⟨2026, 9, 1⟩ false true = some .offen ∧
      pflichtenBleiben ⟨2014, 1, 1⟩ false false = some .ja ∧ pflichtenBleiben ⟨2013, 12, 31⟩ true true = none := by
  decide

end AustrianLawLean.TirCampG.Betrieb
