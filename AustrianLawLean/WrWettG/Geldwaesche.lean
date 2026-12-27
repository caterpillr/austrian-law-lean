import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Wettengesetz: Verdachtsmeldung, Organisation und Aufbewahrung (§§ 21 bis 21c)

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000511): § 21 (`LWI40013601`), § 21a
(`LWI40013607`), § 21b (`LWI40014286`), § 21c (`LWI40014287`). Verwiesene Fassungen des FM-GwG (§ 28 Z 6: in der Fassung BGBl. I
Nr. 62/2019): § 16 (`NOR40216675`), § 21 (`NOR40216676`).

Kernzitate (wörtlich):

* **§ 21 Abs 3:** „Die Wettunternehmerin oder der Wettunternehmer hat die durchgeführten Ermittlungs- und Bewertungsschritte und
  deren Ergebnis nachvollziehbar aufzuzeichnen, die Aufzeichnung auf aktuellem Stand zu halten und der Behörde auf Anfrage in einem
  allgemein gebräuchlichen elektronischen Format zur Verfügung zu stellen.“
* **§ 21b Abs 2 Satz 1 und 2:** „Die Annahme von Wetteinsätzen sowie die Auszahlung von Gewinnen, von denen die Wettunternehmerin
  oder der Wettunternehmer vermutet, dass sie mit Erträgen aus kriminellen Tätigkeiten oder Terrorismusfinanzierung in Verbindung
  stehen, sind erst durchzuführen, wenn der Verdacht nicht mehr besteht. Dies gilt nicht, wenn die Gefahr besteht, dass die
  Verzögerung des Wettvorganges die Ermittlung des Sachverhalts erschwert oder verhindert.“
* **§ 21b Abs 5 Satz 2:** „Alle verdächtigen Transaktionen einschließlich versuchter Transaktionen müssen gemeldet werden.“
* **§ 21b Abs 7:** „Weder die Wettkundin oder der Wettkunde noch eine sonstige dritte Person darf über eine Meldung an die
  Geldwäschemeldestelle in Kenntnis gesetzt werden“.

Aus dem FM-GwG: **§ 21 Abs 1 Z 1:** Kopien und Informationen „für die Dauer von zehn Jahren nach Beendigung der Geschäftsbeziehung
mit dem Kunden oder nach dem Zeitpunkt einer gelegentlichen Transaktion“; **§ 21 Abs 2 Satz 1:** „nach Ablauf der
Aufbewahrungsfristen nach Abs. 1 zu löschen, es sei denn, Vorschriften anderer Bundesgesetze erfordern oder berechtigen zu einer
längeren Aufbewahrungsfrist“; **Satz 2:** „Keine Löschung der Daten darf bis zur rechtskräftigen Beendigung eines anhängigen
Ermittlungs-, Haupt- oder Rechtsmittelverfahrens wegen § 165, § 278a, § 278b, § 278c, § 278d oder § 278e StGB erfolgen, wenn der
Verpflichtete davon nachweislich Kenntnis erlangt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 21a bis 21c stehen seit dem 7. August 2019 im Gesetz; § 21 wurde an diesem Tag neu gefasst. Die Fassung vom 1. September 2020
ergänzte in §§ 21b und 21c Sätze (Leitungsorgane, Ersuchen aus anderen Mitgliedsstaaten, anhängige Verfahren von 2015); die hier
gerechneten Regeln sind gleich geblieben. Vor dem 7. August 2019 geben die Funktionen mit Stichtag `none`.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WettenG Wr §21" --gericht Vwgh` (0 Treffer). Keine Rechtsprechung zu diesen Bestimmungen.

## Befunde

* **Zurückhalten ist nicht die Regel ohne Ausnahme** (§ 21b Abs 2): Vermutet die Wettunternehmerin eine Verbindung mit Straftaten,
  wartet sie mit Einsatz und Gewinn, außer wenn gerade die Verzögerung die Ermittlung erschweren würde.
* **Die Kundin erfährt von der Meldung nichts** (§ 21b Abs 7), unabhängig davon, wie der Vorgang ausgeht (`meldung_nie_offenlegen`).
* **Ein Verdacht reicht zur Meldung**, eine Kenntnis ist nicht nötig, und auch versuchte Vorgänge sind erfasst
  (§ 21b Abs 1 und 5 mit § 16 Abs 1 FM-GwG).
* **Sieben gegen zehn Jahre:** § 19 Abs 3 verlangt für die Identitätsdaten der Wettkundschaft sieben Jahre; die Aufbewahrung nach
  § 21c mit § 21 Abs 1 FM-GwG läuft zehn Jahre nach Ende der Geschäftsbeziehung oder nach der gelegentlichen Transaktion. Wo die
  Sorgfaltspflichten griffen, gilt also die längere Frist (`zehn_jahre`; siehe `Betrieb.aufbewahrungOhneBeginn` für die sieben Jahre).

## Nicht modelliert

* § 21 Abs 1 und 2 (Risikoanalyse als Tätigkeit; Inhalt nach § 4 Abs 1 FM-GwG), § 21a Abs 1, 2 und 4 (Strategien, Schulung,
  Gruppen: ohne Maß); nur der Meldekanal des Abs 3 als Pflicht in `Pflichtpunkt`.
* § 21b Abs 1 letzte Sätze, Abs 4, Abs 6 (Verweise auf §§ 16 f FM-GwG, Auskünfte), Abs 3 im Einzelnen (Schutzmaßnahmen); nur die
  Beschwerde an die Behörde.
* § 21c Abs 1 (Fernidentifizierung), Abs 2 im Übrigen (Datenschutzpflichten nach § 21 Abs 4 bis 6 FM-GwG).
* Ob die Aufbewahrung nach anderen Bundesgesetzen länger erlaubt ist: Eingabe `laengerNachBundesrecht`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21 bis 21c Wiener Wettengesetz, §§ 16 und 21 FM-GwG | `meldung_nie_offenlegen`, `zehn_jahre`

namespace AustrianLawLean.WrWettG.Geldwaesche

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Seit diesem Tag gelten die Funktionen dieses Moduls. -/
def geltungAb : Datum := ⟨2019, 8, 7⟩

/-! ## §§ 21 und 21a: Pflichten im Betrieb -/

/-- Die Pflichten aus § 21 Abs 1 und 3 und § 21a Abs 3, die sich abhaken lassen. -/
inductive Pflichtpunkt where
  /-- § 21 Abs 1: Risiken ermittelt und bewertet, Strategien, Kontrollen und Verfahren vorgesehen. -/
  | risikoanalyse
  /-- § 21 Abs 3: Schritte und Ergebnis nachvollziehbar aufgezeichnet. -/
  | aufzeichnung
  /-- § 21 Abs 3: Aufzeichnung aktuell. -/
  | aktuell
  /-- § 21a Abs 3: anonymer, unabhängiger interner Meldekanal. -/
  | meldekanal
  deriving DecidableEq, Repr

/-- Alle vier Punkte. -/
def pflichtpunkte : List Pflichtpunkt := [.risikoanalyse, .aufzeichnung, .aktuell, .meldekanal]

/-- §§ 21 und 21a Abs 3: Fehlt einer der vier Punkte? `false` heißt nur, dass diese vier erfüllt sind, nicht dass alle
    Organisationspflichten erfüllt sind. `none` vor dem 7. August 2019. -/
def punktFehlt (stichtag : Datum) (erfuellt : List Pflichtpunkt) : Option Bool :=
  if Datum.lt stichtag geltungAb then none else some (!(pflichtpunkte.all erfuellt.contains))

example : punktFehlt ⟨2026, 3, 1⟩ pflichtpunkte = some false ∧
    punktFehlt ⟨2026, 3, 1⟩ [.risikoanalyse, .aufzeichnung, .aktuell] = some true ∧
    punktFehlt ⟨2019, 1, 1⟩ [] = none := by decide

/-! ## § 21b: Verdachtsmeldung -/

/-- § 21b Abs 1 mit § 16 Abs 1 Z 1 bis 4 FM-GwG: die vier Gegenstände eines Verdachts. -/
inductive Anlass where
  /-- Z 1: Transaktion im Zusammenhang mit Vermögen aus einer in § 165 StGB genannten Straftat. -/
  | transaktionAusStraftat
  /-- Z 2: Vermögensbestandteil aus einer solchen Straftat. -/
  | vermoegenAusStraftat
  /-- Z 3: Verstoß gegen die Offenlegung von Treuhandbeziehungen. -/
  | treuhandVerschwiegen
  /-- Z 4: kriminelle Organisation, terroristische Vereinigung oder Straftat, Terrorismusfinanzierung. -/
  | organisationOderTerror
  deriving DecidableEq, Repr

/-- § 21b Abs 1 mit § 16 Abs 1 FM-GwG: Ist unverzüglich zu melden? „wenn sie Kenntnis davon erhalten, den Verdacht oder berechtigten
    Grund zu der Annahme haben“: `kenntnisOderVerdacht` fasst das als Tatsache, `anlass` ist `none`, wenn keiner der vier Fälle
    in Rede steht. -/
def meldepflicht (stichtag : Datum) (anlass : Option Anlass) (kenntnisOderVerdacht : Bool) : Option Bool :=
  if Datum.lt stichtag geltungAb then none else some (anlass.isSome && kenntnisOderVerdacht)

example : meldepflicht ⟨2026, 3, 1⟩ (some .treuhandVerschwiegen) true = some true ∧
    meldepflicht ⟨2026, 3, 1⟩ (some .vermoegenAusStraftat) false = some false ∧
    meldepflicht ⟨2026, 3, 1⟩ none true = some false ∧ meldepflicht ⟨2019, 1, 1⟩ (some .organisationOderTerror) true = none := by
  decide

/-- Was mit Einsatz oder Gewinn geschieht. -/
inductive Ausfuehrung where
  /-- § 21b Abs 2 Satz 1: erst, wenn der Verdacht nicht mehr besteht. -/
  | zurueckhalten
  | durchfuehren
  /-- Die Wertung zur Gefahr ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21b Abs 2 Satz 1 und 2: `vermutet` gilt nur für diesen Einsatz oder Gewinn; `gefahrDerErschwerung` ist die Wertung, ob die
    Verzögerung die Ermittlung erschwert oder verhindert. Ohne Vermutung greift Abs 2 nicht (`durchfuehren`); andere Sperren
    (etwa `Sorgfalt.treuhand`) bleiben unberührt. `none` vor dem 7. August 2019. -/
def ausfuehrung (stichtag : Datum) (vermutet : Bool) (gefahrDerErschwerung : Wertung) : Option Ausfuehrung :=
  if Datum.lt stichtag geltungAb then none
  else some (if !vermutet then .durchfuehren
    else match gefahrDerErschwerung with
      | .ja => .durchfuehren
      | .nein => .zurueckhalten
      | .offen => .offen)

example : ausfuehrung ⟨2026, 3, 1⟩ true .nein = some .zurueckhalten ∧ ausfuehrung ⟨2026, 3, 1⟩ true .ja = some .durchfuehren ∧
    ausfuehrung ⟨2026, 3, 1⟩ true .offen = some .offen ∧ ausfuehrung ⟨2026, 3, 1⟩ false .nein = some .durchfuehren ∧
    ausfuehrung ⟨2019, 1, 1⟩ true .nein = none := by decide

/-- § 21b Abs 7: Darf die Wettunternehmerin die Kundin oder sonst wen über eine Meldung informieren? Nie. (Die Ausnahmen des § 20
    Abs 3 FM-GwG zwischen Instituten sind nicht Gegenstand.) `none` vor dem 7. August 2019. -/
def meldungOffenlegen (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag geltungAb then none else some false

/-- Befund (ausgewiesen): Ab dem 7. August 2019 darf nie offengelegt werden. -/
theorem meldung_nie_offenlegen (s : Datum) (hs : Datum.lt s geltungAb = false) : meldungOffenlegen s = some false := by
  simp [meldungOffenlegen, hs]

example : meldungOffenlegen ⟨2026, 3, 1⟩ = some false := meldung_nie_offenlegen _ (by decide)

/-- § 21b Abs 3 Satz 2: Kann eine Einzelperson bei der Behörde Beschwerde erheben? Wenn sie Bedrohung, Vergeltung oder Benachteiligung
    erfährt, **weil** sie intern oder an die Geldwäschemeldestelle einen Verdacht gemeldet hat. -/
def beschwerdeMoeglich (stichtag : Datum) (gemeldet nachteil : Bool) (wegenDerMeldung : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungAb then none
  else some (Wertung.und (Wertung.ofBool (gemeldet && nachteil)) wegenDerMeldung)

example : beschwerdeMoeglich ⟨2026, 3, 1⟩ true true .ja = some .ja ∧ beschwerdeMoeglich ⟨2026, 3, 1⟩ true false .ja = some .nein ∧
    beschwerdeMoeglich ⟨2026, 3, 1⟩ false true .ja = some .nein ∧ beschwerdeMoeglich ⟨2026, 3, 1⟩ true true .offen = some .offen ∧
    beschwerdeMoeglich ⟨2019, 1, 1⟩ true true .ja = none := by decide

/-! ## § 21c mit § 21 Abs 1 und 2 FM-GwG: Aufbewahrung und Löschung -/

/-- Was mit den Unterlagen am Tag `tag` geschieht. -/
inductive Aufbewahrung where
  | aufbewahren
  /-- § 21 Abs 2 FM-GwG: zu löschen. -/
  | loeschen
  /-- Nach anderen Bundesgesetzen dürfte länger aufbewahrt werden; ob das geschieht, sagt dieses Modul nicht. -/
  | laengerNachBundesrecht
  deriving DecidableEq, Repr

/-- § 21c Abs 1 mit § 21 Abs 1 und 2 FM-GwG: `ende` ist das Ende der Geschäftsbeziehung oder der Tag der gelegentlichen
    Transaktion. `verfahrenBekannt`: ein Verfahren wegen §§ 165, 278a bis 278e StGB ist anhängig und die Wettunternehmerin weiß
    davon nachweislich. **Lesart:** Der zehnte Jahrestag zählt noch zur Frist. `none`, wenn `tag` vor `ende` oder vor dem
    7. August 2019 liegt (§ 21c steht erst seitdem im Gesetz). -/
def unterlagen (ende tag : Datum) (verfahrenBekannt laengerNachBundesrecht : Bool) : Option Aufbewahrung :=
  if Datum.lt tag geltungAb || Datum.lt tag ende then none
  else some (if Datum.le tag (Datum.plusJahre ende 10) || verfahrenBekannt then .aufbewahren
    else if laengerNachBundesrecht then .laengerNachBundesrecht else .loeschen)

/-- Befund: Vor Ablauf von zehn Jahren nach dem Ende wird nie gelöscht, auch wenn kein Verfahren läuft. -/
theorem zehn_jahre (e t : Datum) (v l : Bool) (hg : Datum.lt t geltungAb = false) (he : Datum.lt t e = false)
    (h : Datum.le t (Datum.plusJahre e 10) = true) : unterlagen e t v l = some .aufbewahren := by
  simp [unterlagen, hg, he, h]

example : unterlagen ⟨2020, 5, 4⟩ ⟨2028, 5, 4⟩ false false = some .aufbewahren :=
  zehn_jahre _ _ _ _ (by decide) (by decide) (by decide)

/-- Beispiele (Grenzen): am zehnten Jahrestag noch aufbewahren, am Tag danach löschen; mit anhängigem, bekanntem Verfahren weiter. -/
example : unterlagen ⟨2020, 5, 4⟩ ⟨2030, 5, 4⟩ false false = some .aufbewahren ∧
    unterlagen ⟨2020, 5, 4⟩ ⟨2030, 5, 5⟩ false false = some .loeschen ∧
    unterlagen ⟨2020, 5, 4⟩ ⟨2030, 5, 5⟩ true false = some .aufbewahren ∧
    unterlagen ⟨2020, 5, 4⟩ ⟨2030, 5, 5⟩ false true = some .laengerNachBundesrecht ∧
    unterlagen ⟨2020, 5, 4⟩ ⟨2020, 5, 3⟩ false false = none ∧ unterlagen ⟨2018, 1, 1⟩ ⟨2019, 8, 6⟩ false false = none := by
  decide

end AustrianLawLean.WrWettG.Geldwaesche
