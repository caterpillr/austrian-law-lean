import AustrianLawLean.StudHG.Ausnahmen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Studentenheim: Benützungsentgelt, Kaution und Beherbergungsbetrieb (§§ 10, 13, 14 Abs 2 und 3 StudHG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Studentenheimgesetz (StudHG, BGBl. Nr. 291/1986,
Gesetzesnummer `10009618`, zuletzt geändert durch BGBl. I Nr. 15/2019): § 10 (`NOR40212081`), § 13 (`NOR40212084`),
§ 14 (`NOR40212085`), alle ab 1. 9. 2019. § 16b Abs 1 bis 3 MRG (`NOR40118719`).

Zitate:
* **§ 10 Abs 1 StudHG:** „Ein Studentenheim kann während der lehrveranstaltungsfreien Zeit auch ganz oder teilweise als
  Beherbergungsbetrieb geführt werden. Allfällige andere Rechtsvorschriften für Beherbergungsbetriebe werden hiervon nicht berührt.“
* **§ 10 Abs 2 StudHG:** „In Studentenheimen mit Beherbergungsbetrieb während der lehrveranstaltungsfreien Zeit kann im
  Benützungsvertrag für die Monate, in denen das Studentenheim als Beherbergungsbetrieb geführt wird, das Ruhen der vertraglichen
  Hauptpflichten vereinbart werden.“
* **§ 10 Abs 3 Satz 1 und 2 StudHG:** „In gemeinnützigen Studentenheimen sind Betriebsüberschüsse aus einem solchen
  Beherbergungsbetrieb ausschließlich für Zwecke des Studentenheimes zu verwenden. Betreibt ein Studentenheimbetreiber mehrere
  Studentenheime, so kann der Betriebsüberschuss aus dem Beherbergungsbetrieb für alle Heime verwendet werden.“
* **§ 10 Abs 4 StudHG:** „Wird bei gemeinnützigen Studentenheimen der Beherbergungsbetrieb während der lehrveranstaltungsfreien
  Zeit nicht unmittelbar vom Studentenheim selbst, sondern von einem Dritten geführt, so ist vom Studentenheimbetreiber ein
  angemessenes Entgelt neben den unter Abs. 3 angeführten Aufwandsanteilen in Rechnung zu stellen.“
* **§ 10 Abs 5 StudHG:** „Der Studentenheimbetreiber ist verpflichtet, Heimbewohnern, die nachweislich auf Grund ihres Studiums
  während der lehrveranstaltungsfreien Zeit am Studienort verbleiben müssen, einen Heimplatz zur Verfügung zu stellen.“
* **§ 13 Abs 1 Satz 2 und 3 StudHG:** „Im Benützungsvertrag ist anzugeben, welche Leistungen vom Benützungsentgelt umfasst sind.
  Werden darüber hinaus vom Studentenheimbetreiber Leistungen gegen Entgelt angeboten, so hat er dies ausdrücklich unter Angabe
  der Preise in geeigneter Form mitzuteilen.“
* **§ 13 Abs 2 Satz 1 und 2 StudHG:** „In gemeinnützigen Studentenheimen ist das Benützungsentgelt durch den
  Studentenheimbetreiber nach Anhörung der Heimvertretung unter Bedachtnahme auf den Grundsatz der Kostendeckung festzulegen.
  Werden Betriebs-, Verwaltungs- und Erhaltungskosten sowie die Anschaffung oder Herstellung eines beweglichen oder unbeweglichen
  Wirtschaftsgutes durch öffentliche Mittel gefördert, so sind diese Förderungsbeträge nach betriebswirtschaftlichen Grundsätzen
  bei der Berechnung des Benützungsentgeltes einzurechnen.“
* **§ 13 Abs 2 Satz 3 und 4 StudHG:** „Dies gilt auch für Zuwendungen, die Private dem gemeinnützigen Studentenheimbetreiber zur
  Verfügung stellen, sofern sie dem Heimbetrieb gewidmet sind. Gemeinnützige Studentenheimbetreiber sind berechtigt, Rücklagen
  für Sanierungen und Investitionen zu bilden, welche als zweckgebunden auszuweisen sind und ausschließlich zu diesen Zwecken
  verwendet werden dürfen.“
* **§ 13 Abs 3 StudHG:** „Im Benützungsvertrag ist das für das jeweilige Studienjahr gültige Entgelt festzulegen. Eine Erhöhung
  während dieses Zeitraumes darf nur zur Abgeltung zwischenzeitlicher Erhöhungen bei Tarifen, Steuern und Gebühren vereinbart
  werden. Für die daran anschließende Vertragsdauer kann festgelegt werden, dass der Studentenheimbetreiber ein nach den
  Grundsätzen der Abs. 1 und 2 bestimmtes angemessenes Benützungsentgelt verlangen kann.“
* **§ 14 Abs 2 StudHG:** „Für die Veranlagung und die Rückgabe der Kaution gelten die Bestimmungen des § 16b Abs. 1 bis 3 des
  Mietrechtsgesetzes (MRG), BGBl. I Nr. 520/1981, in der jeweils geltenden Fassung. Abweichend davon kann in Studentenheimen, in
  denen eine Heimvertretung eingerichtet ist, im Heimstatut vorgesehen werden, dass die jährlich anfallenden Kautionszinsen der
  Heimvertretung zur ausschließlichen Verwendung im Interesse der Gemeinschaft der Heimbewohner übergeben werden.“
* **§ 14 Abs 3 StudHG:** „Vereinbarungen, mit denen von den §§ 1109, 1096 und 1111 des Allgemeinen bürgerlichen Gesetzbuches
  (ABGB), JGS Nr. 946/1811, in der jeweils geltenden Fassung, zum Nachteil des Heimbewohners abgewichen wird, sind unwirksam.“
* **§ 16b Abs 2 MRG:** „Nach Ende des Mietvertrags hat der Vermieter dem Mieter die Kaution samt den aus ihrer Veranlagung
  erzielten Zinsen unverzüglich zurückzustellen, soweit sie nicht zur Tilgung von berechtigten Forderungen des Vermieters aus dem
  Mietverhältnis herangezogen wird.“

## Geltungsbeginn

§ 21 Abs 4 StudHG setzt die Fassung der BGBl. I Nr. 15/2019 mit dem 1. September 2019 in Kraft und enthält für sie keine
Übergangsbestimmung (die Übergangsregel des § 21 Abs 3 Satz 2 betrifft die Novelle 1999). Die Funktionen mit `…Am` geben für
frühere Stichtage `none` bzw. `offen`: § 13 lautete bis 31. 8. 2019 (`NOR12121598`) anders (Heimträger statt
Studentenheimbetreiber, kein eigener Absatz für gemeinnützige Heime und keine Rücklagen), und den heutigen § 14 gab es so nicht
(§ 14 alt, `NOR12121599`, regelte das Heimstatut). Der Stichtag ist der Tag der jeweiligen Handlung oder Vereinbarung. Ob die
heutige Fassung auf davor geschlossene Verträge für spätere Handlungen anzuwenden ist, sagt das Gesetz nicht; das Modell
beurteilt nach dem Tag der Handlung (Lesart).

Funktionen ohne `…Am` setzen voraus, dass die beurteilte Handlung ab dem 1. September 2019 liegt.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "StudHG"` (Justiz 1 Treffer, RS0133964 zu § 12; VwGH, VfGH, LVwG je 0);
Entscheidungstexte (Justiz) nach ‚Studentenheim UND Benützungsentgelt‘ (3: 4 Ob 191/21y, 6 Ob 75/12s, 6 Ob 135/04b) und
‚Studentenheim UND Kaution‘ (3: OLG Linz 2 R 156/25m, 4 Ob 191/21y, 2 Ob 560/95). Keine dieser Entscheidungen legt §§ 10, 13
oder 14 Abs 2 und 3 StudHG aus; 4 Ob 191/21y (§ 1117 ABGB, § 12) erwähnt nur eine von der Kaution abgezogene
Endreinigungspauschale und entscheidet über § 14 nichts.

## Lesarten

* **Kirchliche Betreiber (§ 20):** Die Funktionen zu §§ 9 bis 11 setzen voraus, dass § 20 nicht eingreift.
* **Kostendeckung (§ 13 Abs 2):** Ob ein Entgelt dem Grundsatz entspricht, ist eine Wertung; eine Formel nennt das Gesetz nicht.
* **Zuwendungen ohne Widmung (Abs 2 Satz 3):** Das Gesetz ordnet das Einrechnen nur für gewidmete an; für ungewidmete sagt es
  nichts, das Ergebnis ist `offen`.
* **Erhöhung im laufenden Studienjahr (Abs 3 Satz 2):** „nur zur Abgeltung … vereinbart“ wird so gelesen, dass eine Erhöhung
  (a) einer Vereinbarung bedarf und (b) höchstens die auf den Heimplatz entfallende Mehrbelastung ausgleichen darf. Wie die
  Mehrbelastung auf den Heimplatz verteilt wird, ist Eingabe.
* **Nach dem Studienjahr (Abs 3 Satz 3):** Ohne Klausel sagt das Gesetz nicht, was gilt (`offen`).
* **Ungewidmete Verwendung des Überschusses:** Für nicht gemeinnützige Heime ordnet § 10 Abs 3 nichts an (`offen`).
* **Kautionszinsen ohne Heimvertretung:** Die Abweichung des Abs 2 Satz 2 gilt nur „in Studentenheimen, in denen eine
  Heimvertretung eingerichtet ist“; fehlt sie, bleibt es bei der Rückgabe mit Zinsen, gleich was das Heimstatut sagt.
* **Forderungen über die Kaution:** Gerechnet wird in Nat; übersteigen die Forderungen den Betrag, ist der Rückzahlungsbetrag 0.
  Ob eine Forderung „berechtigt“ ist, ist Eingabe (nur berechtigte zählen).

## Befunde

* Was zurückzuzahlen ist und was zur Tilgung dient, ergibt zusammen Kaution und zustehende Zinsen (`rueckzahlung_erhaltung`, ausgewiesen).
* Eine Heimstatut-Klausel bindet die Zinsen nur mit Heimvertretung (`zinsen_ohne_heimvertretung`, ausgewiesen); Mehrforderungen machen die
  Rückzahlung nie negativ.
* Eine Erhöhung aus anderem Grund als Tarif, Steuer oder Gebühr ist im laufenden Studienjahr nie vereinbar, auch wenn sie
  klein ist (`erhoehung_anderer_grund`, ausgewiesen).

## Nicht modelliert

* § 13 Abs 1 Satz 1 (Befugnis, ein Entgelt zu verlangen) als eigene Entscheidung; Angemessenheit und Kostendeckung sind
  Wertungen. Die weiteren Regelungen für Rücklagen in anderen Rechtsvorschriften (Abs 2 letzter Satz).
* Der Entgeltanspruch gegen die Heimbewohner während des Ruhens der Hauptpflichten über die Frage, ob das Ruhen wirkt, hinaus.
* Was „andere Rechtsvorschriften für Beherbergungsbetriebe“ verlangen (§ 10 Abs 1 Satz 2); § 10 Abs 3 Satz 3 (Ermittlung der
  Kosten nach betriebswirtschaftlichen Grundsätzen).
* § 16b Abs 1 bis 3 MRG über das hier Abgebildete hinaus (Insolvenz des Betreibers, Absonderung; Abs 3); § 16b Abs 4 MRG gilt
  nach § 14 Abs 2 nicht.
* Was die §§ 1109, 1096 und 1111 ABGB selbst anordnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 13, 14 Abs 2 und 3 StudHG, § 16b MRG | `rueckzahlung_erhaltung` (ausgewiesen), `zinsen_ohne_heimvertretung` (ausgewiesen), `erhoehung_anderer_grund` (ausgewiesen)

namespace AustrianLawLean.StudHG.Entgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StudHG.Ausnahmen (inFassung)

/-! ## Angaben zum Entgelt (§ 13 Abs 1) -/

/-- § 13 Abs 1 Satz 2 und 3: Die Informationspflichten sind erfüllt, wenn der Vertrag die umfassten Leistungen nennt und, falls
    Zusatzleistungen gegen Entgelt angeboten werden, diese ausdrücklich mit Preisen mitgeteilt sind. -/
def angabenErfuellt (leistungenImVertrag zusatzAngeboten zusatzMitPreisenMitgeteilt : Bool) : Bool :=
  leistungenImVertrag && (!zusatzAngeboten || zusatzMitPreisenMitgeteilt)

/-- Ausgewiesen: Ohne Zusatzangebot kommt es auf die Preismitteilung nicht an. -/
theorem angaben_ohne_zusatz (a b : Bool) : angabenErfuellt a false b = a := by
  cases a <;> cases b <;> rfl

/-- Beide Seiten: Zusatzleistungen ohne Preise verletzen die Pflicht, mit Preisen nicht. -/
theorem angaben_beispiele_studhg :
    angabenErfuellt true true true = true ∧ angabenErfuellt true true false = false ∧
    angabenErfuellt false false false = false := by decide

/-! ## Festsetzung in gemeinnützigen Heimen (§ 13 Abs 2) -/

/-- Woher eine Förderung oder Zuwendung stammt. -/
inductive Herkunft where
  /-- Öffentliche Mittel für Betriebs-, Verwaltungs- oder Erhaltungskosten oder für ein Wirtschaftsgut. -/
  | oeffentlich
  /-- Zuwendung Privater, dem Heimbetrieb gewidmet. -/
  | privatGewidmet
  /-- Zuwendung Privater ohne Widmung für den Heimbetrieb. -/
  | privatUngewidmet
  deriving DecidableEq, Repr

/-- § 13 Abs 2 Satz 2 und 3: Ist der Betrag bei der Berechnung des Benützungsentgelts einzurechnen? Nur für gemeinnützige Heime
    angeordnet (Lesart: Satz 2 folgt auf den Satz über gemeinnützige Heime); für nicht gemeinnützige und für ungewidmete
    Zuwendungen ergibt das Modell `offen`. -/
def einzurechnen (gemeinnuetzig : Bool) (h : Herkunft) : Wertung :=
  if !gemeinnuetzig then .offen
  else match h with
    | .oeffentlich => .ja
    | .privatGewidmet => .ja
    | .privatUngewidmet => .offen

/-- Die Fälle: öffentliche und gewidmete private Mittel werden eingerechnet, die ungewidmeten lässt der Text offen. -/
theorem einzurechnen_beispiele :
    einzurechnen true .oeffentlich = .ja ∧ einzurechnen true .privatGewidmet = .ja ∧
    einzurechnen true .privatUngewidmet = .offen ∧ einzurechnen false .oeffentlich = .offen := by decide

/-- § 13 Abs 2 Satz 1: Braucht die Festsetzung in einem gemeinnützigen Heim die Anhörung der Heimvertretung, und liegt sie vor?
    `mitwirkungEntbehrlich` ist § 8 Abs 2 (keine Heimvertretung nach Ablauf der Frist, § 7 Abs 2 oder Gefahr). Ergebnis `ja`: die
    Anhörung steht der Festsetzung nicht entgegen. Für nicht gemeinnützige Heime ordnet Abs 2 sie nicht an (`ja`). -/
def festsetzungAnhoerung (gemeinnuetzig angehoert : Bool) (mitwirkungEntbehrlich : Wertung) : Wertung :=
  if !gemeinnuetzig then .ja
  else Wertung.oder (Wertung.ofBool angehoert) mitwirkungEntbehrlich

/-- Ausgewiesen: Die Anhörung genügt immer. -/
theorem festsetzung_angehoert (g : Bool) (m : Wertung) : festsetzungAnhoerung g true m = .ja := by
  cases g <;> cases m <;> rfl

/-- Ohne Anhörung und ohne Entbehrlichkeit fehlt sie nur im gemeinnützigen Heim. -/
theorem festsetzung_ohne_anhoerung :
    festsetzungAnhoerung true false .nein = .nein ∧ festsetzungAnhoerung false false .nein = .ja ∧
    festsetzungAnhoerung true false .offen = .offen ∧ festsetzungAnhoerung true false .ja = .ja := by decide

/-! ## Rücklagen (§ 13 Abs 2 Satz 4) -/

/-- Zweck, für den Rücklagenmittel verwendet werden. -/
inductive Ruecklagenzweck where
  | sanierung
  | investition
  | anderer
  deriving DecidableEq, Repr

/-- § 13 Abs 2 Satz 4: Darf die zweckgebundene Rücklage eines gemeinnützigen Betreibers so verwendet werden? Für nicht
    gemeinnützige Betreiber regelt Abs 2 keine Rücklage (`none`). -/
def ruecklageVerwendbar (gemeinnuetzig : Bool) (z : Ruecklagenzweck) : Option Bool :=
  if gemeinnuetzig then some (z == .sanierung || z == .investition) else none

/-- **Satz (Zweckbindung):** Jeder andere Zweck als Sanierung oder Investition scheidet aus; für nicht gemeinnützige Betreiber
    sagt Abs 2 nichts. -/
theorem ruecklage_zweck :
    ruecklageVerwendbar true .sanierung = some true ∧ ruecklageVerwendbar true .investition = some true ∧
    ruecklageVerwendbar true .anderer = some false ∧ ruecklageVerwendbar false .anderer = none := by decide

/-! ## Erhöhung des Entgelts (§ 13 Abs 3) -/

/-- Grund einer Erhöhung. -/
inductive Erhoehungsgrund where
  | tarife
  | steuern
  | gebuehren
  | anderer
  deriving DecidableEq, Repr

/-- § 13 Abs 3 Satz 2: Wirkt eine Erhöhung des Entgelts während des Studienjahres, weil sie vereinbart ist und so vereinbart
    werden darf? `mehrbelastung` ist die
    zwischenzeitliche Erhöhung bei dem genannten Posten, soweit sie auf den Heimplatz entfällt (Cent je Zahlungszeitraum). Lesart:
    „zur Abgeltung“ begrenzt den Betrag. `true` heißt nur: § 13 Abs 3 steht nicht entgegen; § 13 Abs 2 und das Konsumentenschutzrecht sind nicht geprüft. -/
def erhoehungVereinbar (vereinbart : Bool) (grund : Erhoehungsgrund) (erhoehung mehrbelastung : Nat) : Bool :=
  vereinbart && decide (grund ≠ .anderer) && decide (erhoehung ≤ mehrbelastung)

/-- **Satz (§ 13 Abs 3 Satz 2):** Aus einem anderen Grund ist im laufenden Studienjahr keine Erhöhung vereinbar, gleich wie
    klein. Ausgewiesen. -/
theorem erhoehung_anderer_grund (v : Bool) (e m : Nat) : erhoehungVereinbar v .anderer e m = false := by
  cases v <;> simp [erhoehungVereinbar]

/-- **Satz:** Ohne Vereinbarung wirkt keine Erhöhung. -/
theorem erhoehung_ohne_vereinbarung (g : Erhoehungsgrund) (e m : Nat) : erhoehungVereinbar false g e m = false := by
  rfl

/-- Grenze: Eine Steuererhöhung von 12,00 € darf genau abgegolten werden, 12,01 € nicht. -/
theorem erhoehung_grenze :
    erhoehungVereinbar true .steuern 1200 1200 = true ∧ erhoehungVereinbar true .steuern 1201 1200 = false := by decide

/-- § 13 Abs 3 Satz 3: Darf für die auf das Studienjahr folgende Vertragsdauer ein angemessenes Entgelt nach Abs 1 und 2 verlangt
    werden? Mit Klausel entscheidet die Angemessenheit; ohne Klausel regelt das Gesetz den Fall nicht (`offen`). -/
def folgeEntgeltVerlangbar (klausel : Bool) (angemessen : Wertung) : Wertung :=
  if klausel then angemessen else .offen

/-- Die drei Fälle. -/
theorem folgeEntgelt_beispiele :
    folgeEntgeltVerlangbar true .ja = .ja ∧ folgeEntgeltVerlangbar true .nein = .nein ∧
    folgeEntgeltVerlangbar false .ja = .offen := by decide

/-! ## Kaution: Veranlagung und Rückgabe (§ 14 Abs 2) -/

/-- Wie die als Geld übergebene Kaution veranlagt ist (§ 16b Abs 1 MRG). -/
structure Veranlagung where
  /-- Auf einem Sparbuch veranlagt. -/
  sparbuch : Bool
  /-- Andere Anlage mit gleich guter Verzinsung, gleich hoher Sicherheit und Abgrenzung vom Vermögen samt Absonderung bei
      Insolvenz. -/
  gleichwertig : Bool
  deriving DecidableEq, Repr

/-- § 16b Abs 1 MRG (über § 14 Abs 2 StudHG): Die Geldkaution ist fruchtbringend auf einem Sparbuch oder gleichwertig zu
    veranlagen. Als Sparbuch übergeben, entfällt die Veranlagungspflicht. -/
def veranlagungOk (alsSparbuchUebergeben : Bool) (v : Veranlagung) : Bool :=
  alsSparbuchUebergeben || v.sparbuch || v.gleichwertig

/-- Beispiel: Geld auf dem Girokonto ohne Gleichwertigkeit genügt nicht. -/
theorem veranlagung_beispiele :
    veranlagungOk false ⟨false, false⟩ = false ∧ veranlagungOk false ⟨false, true⟩ = true ∧
    veranlagungOk true ⟨false, false⟩ = true := by decide

/-- Zinsen eines Jahres und die Lage, in der sie angefallen sind. -/
structure Zinsjahr where
  /-- Kautionszinsen des Jahres in Cent. -/
  zinsen : Nat
  /-- Heimvertretung im Studentenheim eingerichtet. -/
  heimvertretung : Bool
  /-- Das Heimstatut sieht die Übergabe der Zinsen an die Heimvertretung vor. -/
  statutUebergabe : Bool
  deriving Repr

/-- § 14 Abs 2 Satz 2: Die Zinsen eines Jahres gehen an die Heimvertretung nur, wenn eine eingerichtet ist und das Heimstatut es
    vorsieht. -/
def zinsenAnHeimvertretung (j : Zinsjahr) : Bool := j.heimvertretung && j.statutUebergabe

/-- Die Zinsen, die dem Heimbewohner zustehen (§ 14 Abs 2 iVm § 16b Abs 2 MRG). -/
def zustehendeZinsen (jahre : List Zinsjahr) : Nat :=
  (jahre.map (fun j => if zinsenAnHeimvertretung j then 0 else j.zinsen)).sum

/-- § 16b Abs 2 MRG: Rückzuzahlender Betrag (Cent): Kaution und zustehende Zinsen, soweit nicht berechtigte Forderungen daraus
    getilgt werden. -/
def rueckzahlung (kaution : Nat) (jahre : List Zinsjahr) (berechtigteForderungen : Nat) : Nat :=
  kaution + zustehendeZinsen jahre - berechtigteForderungen

/-- **Satz:** Rückzahlung und getilgter Teil ergeben zusammen Kaution und zustehende Zinsen. Ausgewiesen. -/
theorem rueckzahlung_erhaltung (k f : Nat) (js : List Zinsjahr) :
    rueckzahlung k js f + min f (k + zustehendeZinsen js) = k + zustehendeZinsen js := by
  unfold rueckzahlung; omega

/-- **Satz:** Ohne Heimvertretung bleiben die Zinsen beim Heimbewohner, gleich was das Heimstatut sagt. Ausgewiesen. -/
theorem zinsen_ohne_heimvertretung (z : Nat) (s : Bool) :
    zustehendeZinsen [⟨z, false, s⟩] = z := by
  cases s <;> simp [zustehendeZinsen, zinsenAnHeimvertretung]

/-- Beispiel: Kaution 700 €, Zinsen 2025 (mit Klausel und Heimvertretung) 14 € und 2026 (ohne Klausel) 12 €, berechtigte
    Forderung 100 €: zurück gehen 612 €. -/
theorem rueckzahlung_beispiel_studhg :
    rueckzahlung 70000 [⟨1400, true, true⟩, ⟨1200, true, false⟩] 10000 = 61200 := by decide

/-- § 14 Abs 2 gilt in der heutigen Form erst ab dem 1. 9. 2019; davor `none`. -/
def rueckzahlungAm (stichtag : Datum) (kaution : Nat) (jahre : List Zinsjahr) (forderungen : Nat) : Option Nat :=
  if inFassung stichtag then some (rueckzahlung kaution jahre forderungen) else none

/-- Beide Seiten des Stichtags. -/
theorem rueckzahlung_stichtag :
    rueckzahlungAm ⟨2019, 8, 31⟩ 70000 [] 0 = none ∧ rueckzahlungAm ⟨2019, 9, 1⟩ 70000 [] 0 = some 70000 := by decide

/-! ## Unwirksame Klauseln (§ 14 Abs 3) -/

/-- § 14 Abs 3: Ist die Vereinbarung nach Abs 3 unwirksam? Nur wenn sie von §§ 1109, 1096 oder 1111 ABGB zum Nachteil des
    Heimbewohners abweicht. `nein` heißt nur, dass Abs 3 sie nicht erfasst. -/
def klauselUnwirksam (betrifftVorschrift : Bool) (nachteilig : Wertung) : Wertung :=
  if betrifftVorschrift then nachteilig else .nein

/-- Ausgewiesen: Eine nachteilige Abweichung ist unwirksam, eine nicht einschlägige Klausel erfasst Abs 3 nicht. -/
theorem klausel_beispiele_studhg :
    klauselUnwirksam true .ja = .ja ∧ klauselUnwirksam true .nein = .nein ∧ klauselUnwirksam true .offen = .offen ∧
    klauselUnwirksam false .ja = .nein := by decide

/-- § 14 Abs 3 in der heutigen Form ab 1. 9. 2019; davor `offen`. -/
def klauselUnwirksamAm (stichtag : Datum) (betrifft : Bool) (nachteilig : Wertung) : Wertung :=
  if inFassung stichtag then klauselUnwirksam betrifft nachteilig else .offen

/-- Grenztag. -/
theorem klausel_stichtag :
    klauselUnwirksamAm ⟨2019, 8, 31⟩ true .ja = .offen ∧ klauselUnwirksamAm ⟨2019, 9, 1⟩ true .ja = .ja := by decide

/-! ## Beherbergungsbetrieb (§ 10) -/

/-- § 10 Abs 1: Die Führung als Beherbergungsbetrieb erlaubt Abs 1 für die lehrveranstaltungsfreie Zeit (`ja`). Während der Zeit
    mit Lehrveranstaltungen gibt Abs 1 keine Befugnis (`offen`; für stark geförderte Heime siehe § 9 Abs 1). -/
def beherbergungErlaubtNachAbs1 (lehrveranstaltungsfrei : Bool) : Wertung :=
  if lehrveranstaltungsfrei then .ja else .offen

/-- § 10 Abs 2: Ruhen der Hauptpflichten in einem Monat wirkt nur, wenn es im Vertrag vereinbart ist und das Heim in diesem Monat
    als Beherbergungsbetrieb geführt wird. `beherbergungImMonat` setzt die lehrveranstaltungsfreie Zeit (Abs 1) voraus. -/
def ruhenDerHauptpflichten (vereinbart beherbergungImMonat : Bool) : Bool := vereinbart && beherbergungImMonat

/-- Ausgewiesen: Ohne Beherbergungsbetrieb ruht nichts. -/
theorem ohne_beherbergung_kein_ruhen (v : Bool) : ruhenDerHauptpflichten v false = false := by
  cases v <;> rfl

/-- § 10 Abs 3 Satz 1 und 2: Darf der Betriebsüberschuss eines gemeinnützigen Betreibers so verwendet werden? `zweck`: Zweck eines
    Studentenheims; `eigenesHeim`: das Heim, aus dem er stammt. Für nicht gemeinnützige Betreiber regelt Abs 3 nichts
    (`none`). -/
def ueberschussVerwendbar (gemeinnuetzig zweckStudentenheim eigenesHeim mehrereHeime : Bool) : Option Bool :=
  if gemeinnuetzig then some (zweckStudentenheim && (eigenesHeim || mehrereHeime)) else none

/-- Beide Seiten: ein anderes Heim nur bei mehreren Heimen desselben Betreibers. -/
theorem ueberschuss_beispiele_studhg :
    ueberschussVerwendbar true true true false = some true ∧ ueberschussVerwendbar true true false false = some false ∧
    ueberschussVerwendbar true true false true = some true ∧ ueberschussVerwendbar true false true true = some false ∧
    ueberschussVerwendbar false false false false = none := by decide

/-- § 10 Abs 4: Ein angemessenes Entgelt neben den Aufwandsanteilen ist zu verrechnen, wenn bei einem gemeinnützigen Heim ein
    Dritter den Beherbergungsbetrieb führt. -/
def entgeltFuerDrittbetrieb (gemeinnuetzig dritterFuehrt : Bool) : Bool := gemeinnuetzig && dritterFuehrt

/-- § 10 Abs 5: Pflicht, in der lehrveranstaltungsfreien Zeit einen Heimplatz zur Verfügung zu stellen: für Heimbewohner, die
    nachweislich auf Grund ihres Studiums am Studienort bleiben müssen. Die lehrveranstaltungsfreie Zeit ist vorausgesetzt. -/
def platzPflicht (heimbewohner : Bool) (nachweislichStudiumsbedingt : Bool) : Bool := heimbewohner && nachweislichStudiumsbedingt

/-- Beide Seiten der beiden Pflichten. -/
theorem drittbetrieb_und_platz_beispiele :
    entgeltFuerDrittbetrieb true true = true ∧ entgeltFuerDrittbetrieb false true = false ∧
    platzPflicht true true = true ∧ platzPflicht true false = false ∧ platzPflicht false true = false := by decide

/-- § 10 in der heutigen Fassung ab 1. 9. 2019; davor (§ 10 alt: Sommerferien) `none`. -/
def ruhenAm (stichtag : Datum) (vereinbart beherbergungImMonat : Bool) : Option Bool :=
  if inFassung stichtag then some (ruhenDerHauptpflichten vereinbart beherbergungImMonat) else none

/-- Grenztag. -/
theorem ruhen_stichtag :
    ruhenAm ⟨2019, 8, 31⟩ true true = none ∧ ruhenAm ⟨2019, 9, 1⟩ true true = some true := by decide

end AustrianLawLean.StudHG.Entgelt
