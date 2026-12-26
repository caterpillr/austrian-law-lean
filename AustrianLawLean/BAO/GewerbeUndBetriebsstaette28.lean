import AustrianLawLean.BAO.WohnsitzUndSitz26

/-!
# Gewerbebetrieb, Betriebsstätte, wirtschaftlicher Geschäftsbetrieb und Vermögensverwaltung (§§ 28 bis 33 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 28 (`NOR12043799`),
§ 29 (`NOR12052917`), § 30 (`NOR40178360`), § 31 (`NOR12043802`), § 32 (`NOR12043803`), § 33 (`NOR12043804`).

Zitate:
* **§ 28 BAO:** „Eine selbständige, nachhaltige Betätigung, die mit Gewinnabsicht unternommen wird und sich als
  Beteiligung am allgemeinen wirtschaftlichen Verkehr darstellt, ist Gewerbebetrieb im Sinn der Abgabenvorschriften, wenn
  die Betätigung weder als Ausübung der Land- und Forstwirtschaft noch als Ausübung eines freien Berufes noch als eine
  andere selbständige Arbeit im Sinn des Einkommensteuerrechtes anzusehen ist.“ „Ein Gewerbebetrieb liegt, wenn seine
  Voraussetzungen im übrigen gegeben sind, auch dann vor, wenn das Streben nach Gewinn (die Gewinnabsicht) nur ein
  Nebenzweck ist.“
* **§ 29 BAO:** „Betriebsstätte im Sinn der Abgabenvorschriften ist jede feste örtliche Anlage oder Einrichtung, die der
  Ausübung eines Betriebes oder wirtschaftlichen Geschäftsbetriebes (§ 31) dient.“ „Als Betriebsstätten gelten
  insbesondere“ „die Stätte, an der sich die Geschäftsleitung befindet;“ „Zweigniederlassungen, Fabrikationsstätten,
  Warenlager, Ein- und Verkaufsstellen, Landungsbrücken (Anlegestellen von Schiffahrtsgesellschaften), Geschäftsstellen
  und sonstige Geschäftseinrichtungen, die dem Unternehmer oder seinem ständigen Vertreter zur Ausübung des Betriebes
  dienen;“ „Bauausführungen, deren Dauer sechs Monate überstiegen hat oder voraussichtlich übersteigen wird.“
* **§ 30 BAO:** „Ein Eisenbahnunternehmen hat eine Betriebsstätte nur in den Gemeinden, in denen sich der Sitz der
  Verwaltung, eine Station oder eine für sich bestehende Werkstätte oder eine sonstige gewerbliche Anlage befindet, ein
  Bergbauunternehmen nur in den Gemeinden, in denen sich oberirdische Anlagen befinden, in denen eine gewerbliche
  Tätigkeit entfaltet wird.“ „Ein Unternehmen, das der Versorgung mit Wasser, Gas, Elektrizität, Wärme, Kälte, Erdöl
  oder dessen Derivaten dient, hat keine Betriebsstätte in den Gemeinden, durch die nur eine Leitung geführt wird, in
  denen aber Wasser, Gas, Elektrizität, Wärme, Kälte, Erdöl oder dessen Derivate nicht abgegeben werden.“
* **§ 31 BAO:** „Eine selbständige, nachhaltige Betätigung, die ohne Gewinnabsicht unternommen wird, ist
  wirtschaftlicher Geschäftsbetrieb im Sinn der Abgabenvorschriften, wenn durch die Betätigung Einnahmen oder andere
  wirtschaftliche Vorteile erzielt werden und die Betätigung über den Rahmen einer Vermögensverwaltung (§ 32)
  hinausgeht.“
* **§ 32 BAO:** „Vermögensverwaltung im Sinn der Abgabenvorschriften liegt insbesondere vor, wenn Vermögen genutzt
  (Kapitalvermögen verzinslich angelegt oder unbewegliches Vermögen vermietet oder verpachtet) wird.“ „Die Nutzung des
  Vermögens kann sich aber auch als Gewerbebetrieb oder als land- und forstwirtschaftlicher Betrieb darstellen, wenn die
  gesetzlichen Merkmale solcher Betriebe gegeben sind.“
* **§ 33 BAO:** „Von den Grundsätzen der §§ 28 bis 32 abweichende Bestimmungen der Abgabenvorschriften, insbesondere die
  im Bewertungsgesetz 1955, BGBl. Nr. 148, enthaltenen Anordnungen über die Zusammenfassung von Wirtschaftsgütern zu
  wirtschaftlichen Einheiten, bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen: `ris.py judikatur "BAO §28" --gericht Vwgh --text` (333 Treffer, die ersten zehn gelesen); `ris.py judikatur
"BAO §29 Abs2" --gericht Vwgh --text` (26 Treffer, die ersten zehn gelesen). Zu §§ 30 bis 32 nicht gesucht; Entscheidungstexte und OGH nicht abgefragt.
* **VwGH Ra 2024/15/0027** (ECLI:AT:VWGH:2025:RA2024150027.L01): »Eine solche Beteiligung am allgemeinen
  wirtschaftlichen Verkehr ist gegeben, wenn jemand nach außen hin erkennbar am Wirtschaftsleben in Form des Güter-
  oder Leistungsaustausches teilnimmt« Eingabe `verkehr`.
* **VwGH Ra 2019/13/0124** (ECLI:AT:VWGH:2021:RA2019130124.L06): »Eine Tätigkeit, die selbständig, nachhaltig, mit
  Gewinnerzielungsabsicht und Beteiligung am allgemeinen wirtschaftlichen Verkehr unternommen wird, ist erst dann
  gewerblich, wenn sie den Rahmen der Vermögensverwaltung überschreitet.« (`bao_gewerbebetrieb`:
  `ueberVermoegensverwaltung`).
* **VwGH Ra 2023/13/0059** (ECLI:AT:VWGH:2023:RA2023130059.L02): »Gebäudevermietung ist grundsätzlich
  Vermögensverwaltung und wird zur gewerblichen Tätigkeit erst dann, wenn die laufende Verwaltungsarbeit (deutlich)
  jenes Maß überschreitet, das üblicherweise mit der Verwaltung eigenen Liegenschaftsvermögens verbunden ist.«
  Eingabe.
* **VwGH 2009/16/0075** (ECLI:AT:VWGH:2012:2009160075.X04): »In die maßgebliche Sechsmonatsfrist für das Vorliegen
  einer Betriebsstätte sind auch Unterbrechungen einzurechnen« Der Rechtssatz steht zur Kommunalsteuer; `beginn` und
  `letzterTag` rechnen Unterbrechungen mit.

## Befunde

* **Gewinnabsicht als Nebenzweck genügt (`bao_gewerbe_beispiele`).**
* **Bauausführungen zählen nach der Dauer, auch nach der erwarteten (`bao_bau_beispiele`).**

**Annahmen:** Zeiten sind Tage; die Sechs-Monats-Grenze rechnet `BAO.WohnsitzUndSitz26` (genau sechs Monate später bleibt
offen). Ob eine Anlage fest ist und dem Betrieb dient, ist Eingabe.
Unterbrechungen zählen zwischen erstem und letztem Tag mit.

## Nicht modelliert

* Abweichende Bestimmungen nach § 33, die Betriebsstätten nach Abkommen und nach § 4 KommStG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 28 bis 33 BAO (Gewerbebetrieb, Betriebsstätte, wirtschaftlicher Geschäftsbetrieb, Vermögensverwaltung) | `bao_gewerbe_beispiele`, `bao_bau_beispiele`, `bao_versorger_beispiele`, `bao_vermoegen_beispiele`

namespace AustrianLawLean.BAO.GewerbeUndBetriebsstaette28

open AustrianLawLean.AVG.Fristen (Tag Datum tagNr)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BAO.WohnsitzUndSitz26 (bao_laengerAlsSechsMonate)

/-! ## Gewerbebetrieb (§ 28) -/

/-- Die Gewinnabsicht. -/
inductive Gewinnabsicht where
  /-- Keine. -/
  | keine
  /-- Nur ein Nebenzweck. -/
  | nebenzweck
  /-- Hauptzweck. -/
  | hauptzweck
  deriving DecidableEq, Repr

/-- Wie die Betätigung einkommensteuerrechtlich anzusehen ist. -/
inductive Einordnung where
  /-- Land- und Forstwirtschaft. -/
  | landUndForstwirtschaft
  /-- Freier Beruf. -/
  | freierBeruf
  /-- Andere selbständige Arbeit. -/
  | andereSelbststaendigeArbeit
  /-- Nichts davon. -/
  | keine
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Eine Betätigung. -/
structure Betaetigung where
  /-- Selbständig. -/
  selbstaendig : Wertung
  /-- Nachhaltig. -/
  nachhaltig : Wertung
  /-- Gewinnabsicht. -/
  gewinn : Gewinnabsicht
  /-- Beteiligung am allgemeinen wirtschaftlichen Verkehr. -/
  verkehr : Wertung
  /-- Einkommensteuerrechtliche Einordnung. -/
  einordnung : Einordnung
  /-- Geht die Tätigkeit nach Art und Umfang über die Verwaltung eigenen Vermögens hinaus? (§ 32, VwGH) -/
  ueberVermoegensverwaltung : Wertung
  deriving DecidableEq, Repr

/-- § 28: Gewerbebetrieb. Auch wenn die Gewinnabsicht nur Nebenzweck ist. Nach dem VwGH ist die Tätigkeit erst gewerblich,
    wenn sie den Rahmen der Vermögensverwaltung überschreitet (Ra 2019/13/0124).
    @key p28/t1/satz1
    @key p28/t1/satz2 -/
def bao_gewerbebetrieb (b : Betaetigung) : Wertung :=
  let nichtAndere : Wertung := match b.einordnung with
    | .keine => .ja
    | .offen => .offen
    | _ => .nein
  let gewinn : Wertung := match b.gewinn with
    | .keine => .nein
    | _ => .ja
  Wertung.und b.selbstaendig (Wertung.und b.nachhaltig (Wertung.und gewinn
    (Wertung.und b.verkehr (Wertung.und nichtAndere b.ueberVermoegensverwaltung))))

/-- Musterfall: eine gewöhnliche Handelstätigkeit. -/
def musterBetaetigung : Betaetigung := ⟨.ja, .ja, .hauptzweck, .ja, .keine, .ja⟩

/-- Jede Voraussetzung einzeln; der Nebenzweck genügt. -/
theorem bao_gewerbe_beispiele :
    bao_gewerbebetrieb musterBetaetigung = .ja ∧
    bao_gewerbebetrieb { musterBetaetigung with gewinn := .nebenzweck } = .ja ∧
    bao_gewerbebetrieb { musterBetaetigung with gewinn := .keine } = .nein ∧
    bao_gewerbebetrieb { musterBetaetigung with selbstaendig := .nein } = .nein ∧
    bao_gewerbebetrieb { musterBetaetigung with nachhaltig := .offen } = .offen ∧
    bao_gewerbebetrieb { musterBetaetigung with verkehr := .nein } = .nein ∧
    bao_gewerbebetrieb { musterBetaetigung with einordnung := .freierBeruf } = .nein ∧
    bao_gewerbebetrieb { musterBetaetigung with einordnung := .landUndForstwirtschaft } = .nein ∧
    bao_gewerbebetrieb { musterBetaetigung with einordnung := .andereSelbststaendigeArbeit } = .nein ∧
    bao_gewerbebetrieb { musterBetaetigung with einordnung := .offen } = .offen ∧
    bao_gewerbebetrieb { musterBetaetigung with ueberVermoegensverwaltung := .nein } = .nein ∧
    bao_gewerbebetrieb { musterBetaetigung with ueberVermoegensverwaltung := .offen } = .offen := by decide

/-! ## Betriebsstätte (§§ 29, 30) -/

/-- Welche Anlage in Frage steht. -/
inductive Anlage where
  /-- Die Stätte der Geschäftsleitung. -/
  | geschaeftsleitung
  /-- Zweigniederlassung, Fabrik, Lager, Verkaufsstelle, Geschäftsstelle und dergleichen; `dient`: sie dient dem
      Unternehmer oder ständigen Vertreter zur Ausübung des Betriebs. -/
  | geschaeftseinrichtung (dient : Bool)
  /-- Bauausführung: erster und letzter Tag, und ob sie voraussichtlich länger dauern wird. -/
  | bauausfuehrung (beginn : Datum) (letzterTag : Tag) (voraussichtlich : Wertung)
  /-- Andere Anlage: fest und dem Betrieb (auch wirtschaftlichen Geschäftsbetrieb) dienend. -/
  | sonstige (fest : Bool) (dient : Bool)
  deriving Repr

/-- § 29 Abs 1 und 2: Ist die Anlage eine Betriebsstätte? Bei „insbesondere“ genannten Beispielen ja; eine Bauausführung,
    die weder überstieg noch übersteigen wird, ist nicht schon deshalb keine (`offen`).
    @key p29/abs1
    @key p29/abs2/satz1
    @key p29/abs2/lita
    @key p29/abs2/litb
    @key p29/abs2/litc -/
def bao_betriebsstaette : Anlage → Wertung
  | .geschaeftsleitung => .ja
  | .geschaeftseinrichtung d => if d then .ja else .offen
  | .bauausfuehrung b t v =>
      if Wertung.oder (bao_laengerAlsSechsMonate b t) v = .ja then .ja else .offen
  | .sonstige f d => if f && d then .ja else .nein

/-- Die Fälle: Geschäftsleitung, Einrichtung, feste Anlage. -/
theorem bao_betriebsstaette_beispiele :
    bao_betriebsstaette .geschaeftsleitung = .ja ∧ bao_betriebsstaette (.geschaeftseinrichtung true) = .ja ∧
    bao_betriebsstaette (.geschaeftseinrichtung false) = .offen ∧ bao_betriebsstaette (.sonstige true true) = .ja ∧
    bao_betriebsstaette (.sonstige false true) = .nein ∧ bao_betriebsstaette (.sonstige true false) = .nein := by decide

/-- Bauausführung ab 1. März 2026: länger als sechs Monate, erwartet länger oder kurz. -/
theorem bao_bau_beispiele :
    bao_betriebsstaette (.bauausfuehrung ⟨2026, 3, 1⟩ (tagNr 2026 9 2) .nein) = .ja ∧
    bao_betriebsstaette (.bauausfuehrung ⟨2026, 3, 1⟩ (tagNr 2026 9 1) .nein) = .offen ∧
    bao_betriebsstaette (.bauausfuehrung ⟨2026, 3, 1⟩ (tagNr 2026 4 1) .ja) = .ja ∧
    bao_betriebsstaette (.bauausfuehrung ⟨2026, 3, 1⟩ (tagNr 2026 4 1) .nein) = .offen := by decide

/-- § 30 Abs 1: Eisenbahn- und Bergbauunternehmen haben nur in Gemeinden mit den genannten Anlagen eine Betriebsstätte; ob
    es dort eine ist, folgt aus § 29.
    @key p30/abs1 -/
def bao_bahnOderBergbau (bahn : Bool) (sitzStationWerkstaetteOderGewerbeanlage oberirdischeGewerblicheAnlage : Bool) :
    Wertung :=
  if (bahn && sitzStationWerkstaetteOderGewerbeanlage) || (!bahn && oberirdischeGewerblicheAnlage) then .offen else .nein

/-- Ohne die Anlage in der Gemeinde keine Betriebsstätte. -/
theorem bao_bahn_beispiele :
    bao_bahnOderBergbau true false true = .nein ∧ bao_bahnOderBergbau true true false = .offen ∧
    bao_bahnOderBergbau false true false = .nein ∧ bao_bahnOderBergbau false false true = .offen := by decide

/-- § 30 Abs 2: Versorgungsunternehmen (Wasser, Gas, Strom, Wärme, Kälte, Erdöl): keine Betriebsstätte in Gemeinden, durch die
    nur eine Leitung geht und wo nichts abgegeben wird.
    @key p30/abs2 -/
def bao_versorger (nurLeitung abgabeInGemeinde : Bool) : Wertung :=
  if nurLeitung && !abgabeInGemeinde then .nein else .offen

/-- Die Ausnahme greift nur, wenn beides zutrifft. -/
theorem bao_versorger_beispiele :
    bao_versorger true false = .nein ∧ bao_versorger true true = .offen ∧ bao_versorger false false = .offen := by decide

/-! ## Wirtschaftlicher Geschäftsbetrieb und Vermögensverwaltung (§§ 31, 32) -/

/-- § 32: Ist die Vermögensnutzung Vermögensverwaltung? Haben die Merkmale eines Gewerbebetriebs oder eines land- und
    forstwirtschaftlichen Betriebs Platz, nein; sonst bei Nutzung ja; ohne Nutzung offen („insbesondere“).
    @key p32/t1/satz1
    @key p32/t1/satz2 -/
def bao_vermoegensverwaltung (vermoegenGenutzt : Bool) (betriebsmerkmale : Wertung) : Wertung :=
  match betriebsmerkmale with
  | .ja => .nein
  | .offen => .offen
  | .nein => if vermoegenGenutzt then .ja else .offen

/-- Vermietung ist Verwaltung, außer sie hat die Merkmale eines Betriebs. -/
theorem bao_vermoegen_beispiele :
    bao_vermoegensverwaltung true .nein = .ja ∧ bao_vermoegensverwaltung true .ja = .nein ∧
    bao_vermoegensverwaltung true .offen = .offen ∧ bao_vermoegensverwaltung false .nein = .offen := by decide

/-- § 31: wirtschaftlicher Geschäftsbetrieb: selbständig, nachhaltig, ohne Gewinnabsicht, mit Einnahmen oder Vorteilen und
    über Vermögensverwaltung hinaus.
    @key p31/t1 -/
def bao_geschaeftsbetrieb (selbstaendig nachhaltig : Wertung) (gewinn : Gewinnabsicht) (einnahmenOderVorteile : Bool)
    (vermoegensverwaltung : Wertung) : Wertung :=
  if gewinn ≠ .keine || !einnahmenOderVorteile then .nein
  else Wertung.und selbstaendig (Wertung.und nachhaltig (Wertung.nicht vermoegensverwaltung))

/-- Mit Gewinnabsicht kein wirtschaftlicher Geschäftsbetrieb (dann allenfalls Gewerbebetrieb), ebenso bei bloßer
    Vermögensverwaltung. -/
theorem bao_geschaeftsbetrieb_beispiele :
    bao_geschaeftsbetrieb .ja .ja .keine true .nein = .ja ∧ bao_geschaeftsbetrieb .ja .ja .nebenzweck true .nein = .nein ∧
    bao_geschaeftsbetrieb .ja .ja .keine false .nein = .nein ∧ bao_geschaeftsbetrieb .ja .ja .keine true .ja = .nein ∧
    bao_geschaeftsbetrieb .ja .offen .keine true .nein = .offen := by decide

/-! ## Abweichende Vorschriften (§ 33)

@nicht-modelliert p33/t1: Öffnungsklausel für abweichende Abgabenvorschriften (Bewertungsgesetz), ohne eigene Rechtsfolge. -/

end AustrianLawLean.BAO.GewerbeUndBetriebsstaette28
