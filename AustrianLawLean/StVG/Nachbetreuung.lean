import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Geltung

/-!
# Kosten der Therapie und Betreuung nach der bedingten Entlassung (§ 179a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 179a (`NOR40281245`). Frühere Fassungen: `NOR40214677` (2020 bis 31. Oktober 2026), `NOR40105168` (ab 1. Juni 2009 bis 2018).

Zitate:
* **§ 179a StVG:**
  * § 179a Abs 1 Satz 1: „Einem Rechtsbrecher, der bedingt entlassen wird, kann die Weisung, sich weiterhin einer Entwöhnungsbehandlung, einer psychotherapeutischen oder einer medizinischen Behandlung zu unterziehen (§ 51 Abs. 3 StGB) oder in einer sozialtherapeutischen Wohneinrichtung Aufenthalt zu nehmen (§ 51 Abs. 2 StGB), auch mit der Maßgabe erteilt werden, dass die Behandlung oder die sozialtherapeutische Betreuung für den Verurteilten unentgeltlich durch eine Forensische Ambulanz, durch eine sozialtherapeutische Wohneinrichtung, durch einen Psychotherapeuten oder durch einen Arzt durchgeführt wird, die oder der sich zur Durchführung solcher Behandlungen und Betreuungen dem Bundesministerium für Justiz gegenüber verpflichtet hat.“
  * § 179a Abs 1 Satz 2: „Die Durchführung einer solchen Behandlung oder Betreuung schließt erforderlichenfalls unbeschadet des § 3 des Ärztegesetzes 1998, BGBl. Nr. 169 … , ihre Unterstützung durch andere hiefür geeignete Personen ein, die sich hiezu in gleicher Weise verpflichtet haben.“
  * § 179a Abs 2 Satz 1: „Ist einem bedingt Entlassenen sonst die Weisung erteilt worden, sich einer Entwöhnungsbehandlung, einer psychotherapeutischen oder einer medizinischen Behandlung zu unterziehen oder in einer sozialtherapeutischen Wohneinrichtung Aufenthalt zu nehmen, hat der Verurteilte nicht Anspruch auf entsprechende Leistungen aus einer Krankenversicherung und würde durch die Verpflichtung zur Zahlung der Behandlungskosten sein Fortkommen erschwert, so hat die Kosten der Behandlung oder des Aufenthaltes ganz oder teilweise der Bund zu übernehmen.“
  * § 179a Abs 2 Satz 2: „Der Höhe nach übernimmt der Bund die Kosten jedoch grundsätzlich nur bis zu dem Ausmaß, in dem die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau für die Kosten aufkommen könnte, wenn der Entlassene in der Krankenversicherung öffentlich Bediensteter versichert wäre; einen Behandlungsbeitrag (§ 63 Abs. 4 des Beamten-Kranken- und Unfallversicherungsgesetzes, BGBl. Nr. 200/1967) hat der Rechtsbrecher nicht zu erbringen.“
  * § 179a Abs 2 Satz 3: „Die Entscheidung über die Übernahme der Kosten steht dem für die Erteilung der Weisung zuständigen Gericht zu und soll nach Möglichkeit zumindest dem Grunde nach bereits bei der Entscheidung über die bedingte Entlassung in geeigneter Form berücksichtigt werden.“
  * § 179a Abs 3 Satz 1: „Der Bundesminister für Justiz kann mit gemeinnützigen therapeutischen Einrichtungen oder Vereinigungen über die Höhe der nach Abs. 2 vom Bund zu übernehmenden Kosten Verträge nach bürgerlichem Recht abschließen.“
  * § 179a Abs 3 Satz 2: „Die Vereinbarung von verbindlichen Pauschalbeträgen ist zulässig.“
  * § 179a Abs 3 Satz 3: „Der Bundesminister für Justiz kann die Grundsätze der Pauschalierung mit Verordnung festlegen.“
  * § 179a Abs 3 Satz 4: „Dabei ist insbesondere das Betreuungsangebot der gemeinnützigen therapeutischen Einrichtung oder Vereinigung zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS): Justiz 11 Treffer, VwGH 7, VfGH 3.
* **§ 179a, OGH RS0132825 (13Os77/19a):** Die Kosten einer Weisung trägt grundsätzlich der Rechtsbrecher selbst.
* **§ 179a Abs 2, OGH RS0132826:** Beim erschwerten Fortkommen zählt auch das Vermögen; das Verbot des Pflegeregresses (§ 330a ASVG) gilt hier nicht. Ebenso OLG Graz RG0000168.
* **§ 179a Abs 2, OGH RS0128233 (11Os96/12w):** Der Ausspruch über die Kosten gilt unter dem Vorbehalt wesentlicher Änderungen; die Kosten eines Aufenthalts in einer sozialtherapeutischen Wohneinrichtung übernimmt der Bund unabhängig davon, ob die Versicherungsanstalt sie tragen müsste. Die Grenze nach Satz 2 ist dafür offen.
* **§ 179a Abs 2, OGH RS0087064:** Zur Begrenzung zählen die Tarife der Versicherungsanstalt öffentlich Bediensteter (erging zum Suchtgiftgesetz).
* **§ 179a Abs 1, OLG Linz RL0000126 (2012):** Nach dem Ende der Vereinbarungen mit den Einrichtungen (30. Juni 2012) ist Abs 1 für spätere Leistungen nicht mehr anwendbar. Ausgenommen ist eine frühere Weisung, die ausdrücklich unentgeltliche Behandlung angeordnet hat; sonst sind die Kosten grundsätzlich nach Abs 2 zu prüfen (nicht gerechnet).
* **Beschwerde der Einrichtung:** OLG Graz RG0000094 (keine Beschwerde Dritter), RI0100012 (Beschwerderecht bei nicht oder nur teilweise stattgegebenem Ersatz), RG0000202 (‚gegenteilig‘ zu RG0000094, bei ausgesprochener Übernahme), RG0000209 (keine Beschwerde bei Ablehnung dem Grunde nach). Nicht gerechnet.
* **§ 179a, OLG Graz RG0000092:** Das Vollzugsgericht setzt den Ersatzanspruch nach § 324 Abs 4 ASVG nicht durch (nicht gerechnet).
* **VwGH** 2012/10/0188 (nur der angeordnete Umfang, keine Lebenshaltungskosten), 2008/10/0157 (keine Pflicht bei bloßem Wohnen ohne Behandlungsweisung, zur Fassung 2002); nur auszugsweise gelesen.

## Spannungen

Keine.

## Befunde

* **Pflicht des Bundes (`stvgKostenBundPflicht`):** nach Abs 2 nur bei Weisung außerhalb von Abs 1, ohne Anspruch aus der Krankenversicherung und wenn das Zahlen das Fortkommen erschwert.
* **Grenze (`stvgKostenGrenze`):** Der Bund übernimmt grundsätzlich nur bis zum Satz der Versicherungsanstalt; ein Behandlungsbeitrag wird nicht abgezogen.

**Annahmen:** Anspruch aus der Krankenversicherung und erschwertes Fortkommen sind Wertungen. § 51 Abs 5 StGB erklärt § 179a für die bedingte Nachsicht der Entwöhnungsanstalt für sinngemäß anwendbar; das Modell rechnet dort gleich (Eingabe ‚bedingt entlassen oder nachgesehen‘).

## Nicht modelliert

* @nicht-modelliert p179a/abs2/satz3: Zuständigkeit des Weisungsgerichts und Sollvorschrift zur Berücksichtigung bei der Entlassung, ohne eigene Voraussetzung
* @nicht-modelliert p179a/abs3/satz1: Befugnis zum Vertragsschluss
* @nicht-modelliert p179a/abs3/satz2: Zulässigkeit von Pauschalbeträgen
* @nicht-modelliert p179a/abs3/satz3: Verordnungsermächtigung
* @nicht-modelliert p179a/abs3/satz4: Maßstab für die Verordnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 179a StVG (unentgeltliche Therapie und Kostenübernahme durch den Bund nach bedingter Entlassung), OGH RS0132826, RS0128233 | `stvgKostenBundPflicht`, `stvgKostenGrenze`

namespace AustrianLawLean.StVG.Nachbetreuung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)

/-- Frühester gelesener Stand des § 179a. -/
def standP179a : Datum := ⟨2009, 6, 1⟩

/-- Wer behandelt oder betreut. -/
inductive Anbieter where
  | forensischeAmbulanz
  | sozialtherapeutischeWohneinrichtung
  | psychotherapeut
  | arzt
  | anderer
  deriving DecidableEq, Repr

/-- § 179a Abs 1 Satz 1: Kann die Weisung mit der Maßgabe erteilt werden, dass die Behandlung oder Betreuung unentgeltlich ist? `verpflichtet`: gegenüber dem Justizministerium verpflichtet.
@key p179a/abs1/satz1 -/
def unentgeltlicheWeisung (tag : Datum) (bedingtEntlassenOderNachgesehen : Bool) (a : Anbieter) (verpflichtet : Bool) : Option Folge :=
  if !seit standP179a tag then none
  else some (match a with
    | .anderer => .nichtGeregelt
    | _ => Folge.angeordnet (Wertung.ofBool (bedingtEntlassenOderNachgesehen && verpflichtet)))

/-- § 179a Abs 1 Satz 2: Erforderlichenfalls gehört die Unterstützung durch andere geeignete, verpflichtete Personen dazu.
@key p179a/abs1/satz2 -/
def unterstuetzung (tag : Datum) (erforderlich : Wertung) (verpflichtet : Bool) : Option Folge :=
  if !seit standP179a tag then none
  else some (Folge.angeordnet (Wertung.und erforderlich (Wertung.ofBool verpflichtet)))

/-- § 179a Abs 2 Satz 1: Hat der Bund die Kosten ganz oder teilweise zu übernehmen? `sonstWeisung`: die Weisung wurde außerhalb von Abs 1 erteilt; `anspruchAusKrankenversicherung`; `fortkommenErschwert` durch die Zahlungspflicht.
    Ist Abs 2 nicht anwendbar (nicht bedingt entlassen oder nachgesehen, oder Weisung nach Abs 1), regelt der Satz nichts; der Bund kann dann nach anderen Bestimmungen zahlen (Abs 1, § 46 JGG, § 41 SMG).
@key p179a/abs2/satz1 -/
def bundUebernimmt (tag : Datum) (bedingtEntlassenOderNachgesehen sonstWeisung : Bool) (anspruchAusKrankenversicherung fortkommenErschwert : Wertung) : Option Folge :=
  if !seit standP179a tag then none
  else if !(bedingtEntlassenOderNachgesehen && sonstWeisung) then some .nichtGeregelt
  else some (Folge.wenn (Wertung.und (Wertung.nicht anspruchAusKrankenversicherung) fortkommenErschwert))

/-- Die Höhe der Übernahme. -/
inductive Uebernahme where
  /-- Die vollen Kosten in Cent. -/
  | voll (cent : Nat)
  /-- Grundsätzlich nur bis zum Satz (Ausnahmen möglich). -/
  | grundsaetzlichBegrenzt (cent : Nat)
  /-- Aufenthalt in einer Wohneinrichtung über dem Satz: offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 179a Abs 2 Satz 2: Bis zum Satz, den die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau tragen könnte; ein Behandlungsbeitrag wird nicht abgezogen. `aufenthalt`: Aufenthalt in einer sozialtherapeutischen Wohneinrichtung (RS0128233: offen).
@key p179a/abs2/satz2 -/
def hoehe (tag : Datum) (aufenthalt : Bool) (kostenCent satzCent : Nat) : Option Uebernahme :=
  if !seit standP179a tag then none
  else some (if kostenCent ≤ satzCent then .voll kostenCent
    else if aufenthalt then .offen else .grundsaetzlichBegrenzt satzCent)

/-! ## Grenzfälle -/

/-- § 179a Abs 1. -/
theorem stvgUnentgeltlicheWeisung :
    unentgeltlicheWeisung ⟨2026, 12, 1⟩ true .forensischeAmbulanz true = some .besteht
      ∧ unentgeltlicheWeisung ⟨2026, 12, 1⟩ true .psychotherapeut false = some .nichtGeregelt
      ∧ unentgeltlicheWeisung ⟨2026, 12, 1⟩ false .arzt true = some .nichtGeregelt
      ∧ unentgeltlicheWeisung ⟨2026, 12, 1⟩ true .anderer true = some .nichtGeregelt
      ∧ unentgeltlicheWeisung ⟨2009, 5, 31⟩ true .arzt true = none
      ∧ unterstuetzung ⟨2026, 12, 1⟩ .ja true = some .besteht ∧ unterstuetzung ⟨2026, 12, 1⟩ .nein true = some .nichtGeregelt
      ∧ unterstuetzung ⟨2026, 12, 1⟩ .ja false = some .nichtGeregelt ∧ unterstuetzung ⟨2009, 5, 31⟩ .ja true = none := by decide

/-- § 179a Abs 2 Satz 1. -/
theorem stvgKostenBundPflicht :
    bundUebernimmt ⟨2026, 12, 1⟩ true true .nein .ja = some .besteht ∧ bundUebernimmt ⟨2026, 12, 1⟩ true true .ja .ja = some .ausgeschlossen
      ∧ bundUebernimmt ⟨2026, 12, 1⟩ true true .nein .nein = some .ausgeschlossen ∧ bundUebernimmt ⟨2026, 12, 1⟩ true false .nein .ja = some .nichtGeregelt
      ∧ bundUebernimmt ⟨2026, 12, 1⟩ false true .nein .ja = some .nichtGeregelt ∧ bundUebernimmt ⟨2026, 12, 1⟩ true false .ja .nein = some .nichtGeregelt ∧ bundUebernimmt ⟨2026, 12, 1⟩ true true .offen .ja = some .offen
      ∧ bundUebernimmt ⟨2009, 5, 31⟩ true true .nein .ja = none := by decide

/-- § 179a Abs 2 Satz 2: Kosten 100 Euro bei einem Satz von 80 Euro. -/
theorem stvgKostenGrenze :
    hoehe ⟨2026, 12, 1⟩ false 10000 8000 = some (.grundsaetzlichBegrenzt 8000) ∧ hoehe ⟨2026, 12, 1⟩ false 8000 8000 = some (.voll 8000)
      ∧ hoehe ⟨2026, 12, 1⟩ false 8001 8000 = some (.grundsaetzlichBegrenzt 8000) ∧ hoehe ⟨2026, 12, 1⟩ true 10000 8000 = some .offen
      ∧ hoehe ⟨2026, 12, 1⟩ true 7000 8000 = some (.voll 7000) ∧ hoehe ⟨2009, 5, 31⟩ false 1 1 = none := by decide

/-- Am ersten Tag des ältesten gelesenen Stands gibt es eine Antwort. -/
theorem stvgNachbetreuungStand :
    unterstuetzung ⟨2009, 6, 1⟩ .ja true = some .besteht := by decide

end AustrianLawLean.StVG.Nachbetreuung
