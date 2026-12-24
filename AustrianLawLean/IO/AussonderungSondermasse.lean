import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.IO.Absonderung

/-!
# Fremde Sachen und Pfandrechte in der Insolvenz (§§ 44, 45, 48, 49 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 44 (`NOR40236916`), § 45 (`NOR40236917`), § 48 (`NOR40236919`), § 49 (`NOR40236920`).

* **§ 44 Abs 1:** Gehören Sachen in der Masse „dem Schuldner ganz oder zum Teile nicht“, so ist das Recht auf Aussonderung „nach den allgemeinen Rechtsgrundsätzen zu beurteilen“.
* **§ 44 Abs 2:** Wurde die Sache „nach der Eröffnung des Insolvenzverfahrens veräußert“, kann der Berechtigte „die Aussonderung des bereits geleisteten Entgeltes aus der Masse“ verlangen, sonst „die Abtretung des Rechtes auf das ausstehende Entgelt“.
* **§ 44 Abs 3:** Auslagen „für die zurückzustellende Sache oder zur Erzielung des Entgeltes“ sind „Zug um Zug zu ersetzen“.
* **§ 45:** Der Verkäufer oder Einkaufskommissionär kann Waren, die „von einem anderen Ort an den Schuldner abgesendet und von diesem noch nicht vollständig bezahlt worden sind, zurückfordern“, außer sie sind „schon vor der Eröffnung des Insolvenzverfahrens am Ablieferungsorte angekommen und in die Gewahrsame des Schuldners“ gelangt.
* **§ 48 Abs 1:** Absonderungsgläubiger „schließen, soweit ihre Forderungen reichen, die Insolvenzgläubiger von der Zahlung aus diesen Sachen (Sondermassen) aus“. Zinsen können „bis zum Ablauf von sechs Monaten ab der Verfahrenseröffnung nur in der für die vertragsgemäße Zahlung vereinbarten Höhe geltend gemacht werden“; ohne Vereinbarung „sind die gesetzlichen Zinsen maßgebend“. „Die Beschränkung entfällt, wenn das Insolvenzverfahren nach § 123a aufgehoben wird.“
* **§ 48 Abs 2 und 3:** Der Rest „fließt in die gemeinschaftliche Insolvenzmasse“. Wer auch „ein persönlicher Anspruch gegen den Schuldner“ hat, kann die Forderung „gleichzeitig als Insolvenzgläubiger geltend machen“.
* **§ 48 Abs 4:** Das Pfandrecht des Vermieters nach § 1101 ABGB gilt nicht „für eine frühere Zeit als das letzte Jahr vor der Eröffnung des Insolvenzverfahrens“, außer bei landwirtschaftlicher Pacht.
* **§ 49 Abs 1:** Aus Nutzungen und Erlös „sind vor den Absonderungsgläubigern die Kosten der besonderen Verwaltung, Verwertung und Verteilung der Sondermasse zu berichtigen“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 44 1/81, § 45 0/1, § 48 0/33, § 49 1/26; VwGH § 48 0/0; VfGH § 48 2/0 (Steuerrecht, ohne Bezug); je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet.

* **OGH RS0123755** (zur KO, zuletzt 2019): Die Aussonderung »kann sich auf Sachen und Rechte im weiteren Sinne beziehen«.
* **OGH RS0064764** (zur KO): Es kann »nur der konkrete, in der Masse noch vorhandene und individualisierbare Leistungsgegenstand ausgesondert werden, nicht aber ein Geldbetrag schlechthin«.
* **OGH RS0112870** (zur KO, zuletzt 2017): Der Vorbehaltsverkäufer hat »bei Rücktritt des Masseverwalters zwar ein Aussonderungsrecht auf die Vorbehaltssache, muss aber den bereits bezahlten Kaufpreis herausgeben«.
* **OGH RS0107635** (zur KO): Der Treugeber kann aussondern, was der Treuhänder für ihn angeschafft hat und hält.
* **OGH RS0010499** (zur KO): Zur Sicherung gegebenes Treugut kann er aussondern, »sofern der Sicherungszweck nicht oder nicht mehr besteht«.
* **OGH RS0012642** (zur KO): Der Legatar, »der nur einen Verschaffungsanspruch hat«, ist nicht aussonderungsberechtigt, wenn dem Erben der Nachlass schon eingeantwortet ist.
* **OGH RS0125600** (zur KO): Auch ein »schuldrechtlicher Anspruch auf Übertragung« des Rückkaufpreises gab kein Aussonderungsrecht.
* **OGH RS0121634** (zur KO, zuletzt 2021): Aussonderungsansprüche können nicht angemeldet werden; einen Prüfungsprozess darüber gibt es nicht.
* **OGH RS0039222** (zur KO, zuletzt 2015): Der Erlös kann nur ausgesondert werden, wenn er in der Masse »noch vorhanden« und mit dem anderen Geld »noch nicht vermengt« ist; »andernfalls besteht nur eine Masseforderung« unter den Voraussetzungen des § 46. Verkauft der Schuldner selbst, muss der Erlös »in die Istmasse gelangt« sein.
* **OGH RS0112867** (zur KO): Hat der Verwalter die fremde Sache verkauft und ist der Preis nicht mehr ausscheidbar gesondert vorhanden, »liegt Bereicherung der Masse vor«; Aufwand nach § 44 Abs 3 mindert den Anspruch.
* **OGH RS0051779** (von 1963, zur KO): Das Verfolgungsrecht gilt »nur für das Versendungsgeschäft«.
* **OGH RS0064818** (zur KO, zuletzt 2025): Die Forderung des Absonderungsgläubigers wird »in der Höhe des vollen Forderungsbetrages« festgestellt, nicht nur mit dem Ausfall.
* **OGH RS0064204** (zur KO, zuletzt 2025): Er »nimmt aber endgültig nur mit dem Ausfall als Konkursgläubiger an der Befriedigung teil«.
* **OGH RS0114696** (zur KO, zuletzt 2013): Sondermassekosten müssen eine Masseforderung nach § 46 sein und sich auf die Sondermasse beziehen.
* **OGH RS0114697** (zur KO): Nötig ist »ein enger sachlicher Zusammenhang zwischen den Massekosten und dem Absonderungsgut«.
* **OGH RS0128918** (zuletzt 2019): Die Immobilienertragsteuer aus dem Verkauf einer belasteten Liegenschaft »gehört nicht zu den Sondermassekosten«.
* **OGH RS0064795** (zur KO, zuletzt 1995): Die Umsatzsteuer aus der »Versilberung einer Sondermasse« gehört dazu.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 48: Den Absonderungsgläubigern sollen ‚zwar weiterhin vereinbarte Zinsen gebühren, aber für die Dauer des Insolvenzverfahrens – längstens aber für sechs Monate – nur in der für die vertragsgemäße Zahlung vereinbarten Höhe. Verzugszinsen sollen nicht verlangt werden können.‘ Bei Aufhebung nach § 123a entfällt das ‚(rückwirkend)‘.

## Befunde

* **Wer nur einen Anspruch auf Lieferung hat, bekommt die Sache in der Regel nicht heraus** (`io_aussonderung_faelle`); auch das Eigentum genügt nicht, solange der Schuldner sie behalten darf.
* **Ist der Erlös vermischt, hilft nur noch eine Masseforderung** (`io_ersatzaussonderung_faelle`). Es kommt darauf an, dass das Geld getrennt gehalten wird.
* **Der Pfandgläubiger meldet alles an, bekommt die Quote aber nur für den Ausfall** (`io_doppelstellung_beispiel`).

## Auslegung

* **Recht des Schuldners zum Besitz:** § 44 Abs 1 verweist auf die allgemeinen Rechtsgrundsätze. Wer dem Schuldner die Sache vermietet oder geliehen hat, bekommt sie erst heraus, wenn dieses Recht endet (zu Miete und Pacht §§ 23, 24, `IO.BestandArbeitsvertrag`). Ob es noch besteht, ist Eingabe; bis dahin `ausgeschlossen`, ungeklärt `offen`.
* **Bloßer Anspruch auf Übertragung:** RS0012642 (Legatar gegen den Erben) und RS0125600 (Rückkaufpreis) betreffen einzelne Fälle. Das Modell verallgemeinert sie zu `nurUebertragungsanspruch`.
* **Verkauf vor der Eröffnung:** § 44 Abs 2 erfasst nur den Verkauf danach. Ob der Eigentümer nach allgemeinen Regeln auf den Erlös greifen kann (etwa bei Verkaufskommission), sagt § 44 nicht: `nichtGeregelt`.
* **Vermengter Erlös bei Verkauf durch den Schuldner:** RS0039222 verlangt für beide Fälle die Voraussetzungen des § 46; das Modell nennt die Masseforderung nur, wenn der Erlös in die Masse gelangt ist.
* **Vorbehaltskauf:** Solange der Verwalter nicht zurückgetreten ist, hängt die Aussonderung vom Vertrag ab (§ 21, `IO.Vertragserfuellung`): `offen`.
* **Sechs Monate und letztes Jahr:** gezählt vom Tag der Bekanntmachung und vom Beginn der Wirkung wie in `IO.Absonderung`; bei Abweichung `none` oder `offen`.
* **Zinsen „nur in der … vereinbarten Höhe“:** gelesen als Obergrenze. Stünde ohne die Beschränkung weniger zu, bleibt es dabei.

## Zeitlicher Bereich

* Die Zinsbeschränkung (§ 48 Abs 1 Satz 2 bis 4) gilt für Verfahren ab 1. Juli 2010 (§ 273 Abs 1, `NOR40118062`); die Fassung davor (`NOR12023289`) kannte sie nicht. `zinssatz` gibt für frühere Verfahren `none`.
* Alle übrigen Regeln standen in der Konkursordnung inhaltlich gleich; die Neukundmachung 2021 hat nur die Überschriften geändert.

## Nicht modelliert

* Sperre der Aussonderung für sechs Monate bei Fortführung (§ 11 Abs 2): `IO.Absonderung.gesperrt`. Gebrauchsüberlassung durch Gesellschafter: `IO.Vertragserfuellung`.
* Rang mehrerer Pfandrechte nach der Exekutionsordnung (§ 49 Abs 2): Die Funktion `verteilung` bekommt die Forderungen schon in dieser Reihenfolge.
* Entstehen und Umfang des Vermieterpfandrechts (§ 1101 ABGB), kridamäßige Versteigerung (§§ 119, 120).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44, 45, 48, 49 IO (Aussonderung, Ersatzaussonderung, Verfolgungsrecht, Absonderung, Sondermasse), OGH RS0039222, RS0064204, RS0114696 | `io_aussonderung_faelle`, `io_ersatzaussonderung_faelle`, `io_auslagen_zug_um_zug`, `io_verfolgungsrecht_faelle`, `io_sondermasse_verteilung`, `io_derReihe_summe`, `io_sondermasse_geht_auf`, `io_doppelstellung_beispiel`, `io_pfandzinsen_sechs_monate`, `io_vermieterpfand_letztes_jahr`

namespace AustrianLawLean.IO.AussonderungSondermasse

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht)
open AustrianLawLean.IO.Absonderung (erfasst sperrende)
open AustrianLawLean.IO.WirkungEroeffnung (wirkungsbeginn nachEroeffnung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Aussonderung (§ 44 Abs 1) -/

/-- Worauf jemand die Herausgabe einer Sache stützt, die sich beim Schuldner befindet. -/
inductive Grund where
  /-- Die Sache gehört ihm ganz oder zum Teil; ob der Schuldner kein Recht (mehr) hat, sie zu behalten, etwa aus einem laufenden Mietvertrag. -/
  | eigentum (ohneBesitzrecht : Wertung)
  /-- Er hat sie unter Eigentumsvorbehalt verkauft; ob der Verwalter vom Kauf zurückgetreten ist. -/
  | eigentumsvorbehalt (verwalterZurueckgetreten : Bool)
  /-- Der Schuldner hält sie treuhändig für ihn (RS0107635). -/
  | treuhand
  /-- Er hat sie dem Schuldner zur Sicherung übertragen; ob der Sicherungszweck weggefallen ist (RS0010499). -/
  | sicherungsgeber (zweckWeggefallen : Wertung)
  /-- Der Schuldner muss sie ihm erst übertragen, etwa nach einem Kauf oder Vermächtnis (RS0012642, RS0125600). -/
  | nurUebertragungsanspruch
  /-- Ein anderes Recht; ob es nach allgemeinen Grundsätzen zur Herausgabe berechtigt. -/
  | anderes (berechtigt : Wertung)
  deriving DecidableEq, Repr

/-- § 44 Abs 1: Kann er die Sache aus der Masse verlangen? `vorhanden`: Sie ist in der Masse noch da und bestimmbar (RS0064764).
    * @key p44/abs1 -/
def aussonderung (vorhanden : Bool) (g : Grund) : Ausgang :=
  if !vorhanden then .ausgeschlossen
  else match g with
    | .treuhand | .eigentumsvorbehalt true => .besteht
    | .eigentum w => match w with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen
    | .eigentumsvorbehalt false => .offen
    | .sicherungsgeber w => folgeWenn w
    | .nurUebertragungsanspruch => .ausgeschlossen
    | .anderes w => folgeWenn w

/-- Alle Gründe; ist die Sache nicht mehr da, bleibt nur Abs 2. -/
theorem io_aussonderung_faelle :
    aussonderung true (.eigentum .ja) = .besteht ∧ aussonderung true (.eigentum .nein) = .ausgeschlossen ∧ aussonderung true (.eigentum .offen) = .offen ∧ aussonderung true .treuhand = .besteht ∧ aussonderung true (.eigentumsvorbehalt true) = .besteht ∧ aussonderung true (.eigentumsvorbehalt false) = .offen ∧
    aussonderung true (.sicherungsgeber .ja) = .besteht ∧ aussonderung true (.sicherungsgeber .nein) = .nichtGeregelt ∧ aussonderung true .nurUebertragungsanspruch = .ausgeschlossen ∧ aussonderung true (.anderes .ja) = .besteht ∧ aussonderung true (.anderes .offen) = .offen ∧ aussonderung false (.eigentum .ja) = .ausgeschlossen := by
  decide

/-! ## Die Sache ist verkauft (§ 44 Abs 2 und 3) -/

/-- Wo der Erlös für die fremde Sache ist. -/
inductive Erloes where
  /-- Der Käufer hat noch nicht gezahlt. -/
  | ausstehend
  /-- In der Masse, vom anderen Geld noch getrennt. -/
  | getrennt
  /-- In die Masse gelangt, aber vermischt oder nicht mehr vorhanden. -/
  | vermengt
  /-- Der Schuldner hat verkauft, das Geld ist nie in die Masse gelangt. -/
  | nieInDerMasse
  deriving DecidableEq, Repr

/-- Was der Berechtigte statt der Sache bekommt. -/
inductive Ersatz where
  /-- Er sondert das Entgelt aus. -/
  | entgelt
  /-- Die Masse tritt ihm die Forderung gegen den Käufer ab. -/
  | abtretung
  /-- Nur eine Masseforderung nach § 46 (RS0039222, RS0112867). -/
  | masseforderung
  /-- § 44 Abs 2 gibt keinen Anspruch. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 44 Abs 2: Was an die Stelle der Sache tritt, wenn sie an `verkauft` veräußert wurde. Weitergehende Ersatzansprüche bleiben.
    * @key p44/abs2 -/
def ersatzaussonderung (bekanntmachung verkauft : Datum) (e : Erloes) : Ersatz :=
  if nachEroeffnung bekanntmachung verkauft then
    match e with | .ausstehend => .abtretung | .getrennt => .entgelt | .vermengt => .masseforderung | .nieInDerMasse => .nichtGeregelt
  else .nichtGeregelt

/-- Eröffnung mit Bekanntmachung am 12. November 2026: Verkauf am selben Tag und danach. -/
theorem io_ersatzaussonderung_faelle :
    let e := ersatzaussonderung ⟨2026, 11, 12⟩
    e ⟨2026, 11, 13⟩ .ausstehend = .abtretung ∧ e ⟨2026, 11, 13⟩ .getrennt = .entgelt ∧ e ⟨2026, 11, 13⟩ .vermengt = .masseforderung ∧ e ⟨2026, 11, 13⟩ .nieInDerMasse = .nichtGeregelt ∧ e ⟨2026, 11, 12⟩ .getrennt = .nichtGeregelt := by
  decide

/-- Wofür der Schuldner oder der Verwalter Geld ausgegeben hat. -/
inductive Auslage where
  /-- Für die Sache selbst, etwa Reparatur oder Lagerung. -/
  | fuerSache
  /-- Um den Erlös zu erzielen, etwa ein Vermittler. -/
  | zurErzielung
  /-- Für etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- § 44 Abs 3: Betrag in Cent, den der Berechtigte Zug um Zug gegen die Sache oder den Erlös ersetzt. Die Liste enthält nur Auslagen, die nach allgemeinen Regeln zu vergüten sind.
    * @key p44/abs3 -/
def auslagenCent (l : List (Auslage × Nat)) : Nat := ((l.filter fun a => a.1 != .andere).map (·.2)).sum

/-- Lagerkosten 300 Euro, Vermittler 200 Euro, allgemeine Bürokosten zählen nicht. -/
theorem io_auslagen_zug_um_zug : auslagenCent [(.fuerSache, 30000), (.zurErzielung, 20000), (.andere, 9000)] = 50000 ∧ auslagenCent [] = 0 := by
  decide

/-! ## Verfolgungsrecht (§ 45) -/

/-- Ein Versendungskauf an den späteren Schuldner. -/
structure Sendung where
  /-- Wer zurückfordert, ist Verkäufer oder Einkaufskommissionär. -/
  verkaeuferOderKommissionaer : Bool
  /-- Die Ware wurde von einem anderen Ort an den Schuldner abgesendet. -/
  vonAnderemOrt : Bool
  /-- Der Schuldner hat schon alles bezahlt. -/
  vollBezahlt : Bool
  /-- Tag der Ankunft am Ablieferungsort, `none` solange unterwegs. -/
  angekommen : Option Datum
  /-- Tag, an dem der Schuldner oder jemand für ihn die Ware in Gewahrsam nahm. -/
  gewahrsam : Option Datum
  deriving DecidableEq, Repr

/-- § 45: Kann er die Ware zurückfordern? Nur wenn Ankunft und Gewahrsam beide vor der Eröffnung liegen, ist es zu spät.
    * @key p45/t1 -/
def verfolgungsrecht (bekanntmachung : Datum) (s : Sendung) : Ausgang :=
  let vorher := fun (d : Option Datum) => match d with | none => false | some t => !nachEroeffnung bekanntmachung t
  if s.verkaeuferOderKommissionaer && s.vonAnderemOrt && !s.vollBezahlt then
    if vorher s.angekommen && vorher s.gewahrsam then .ausgeschlossen else .besteht
  else .nichtGeregelt

/-- Eröffnung mit Bekanntmachung am 12. November 2026. Die Ware liegt schon am Bahnhof, ist aber nicht abgeholt: Rückforderung möglich. -/
theorem io_verfolgungsrecht_faelle :
    let v := fun a g => verfolgungsrecht ⟨2026, 11, 12⟩ ⟨true, true, false, a, g⟩
    v none none = .besteht ∧ v (some ⟨2026, 11, 10⟩) none = .besteht ∧ v (some ⟨2026, 11, 10⟩) (some ⟨2026, 11, 13⟩) = .besteht ∧ v (some ⟨2026, 11, 10⟩) (some ⟨2026, 11, 12⟩) = .ausgeschlossen ∧ v (some ⟨2026, 11, 13⟩) (some ⟨2026, 11, 12⟩) = .besteht ∧
    verfolgungsrecht ⟨2026, 11, 12⟩ ⟨true, true, true, none, none⟩ = .nichtGeregelt ∧ verfolgungsrecht ⟨2026, 11, 12⟩ ⟨true, false, false, none, none⟩ = .nichtGeregelt ∧ verfolgungsrecht ⟨2026, 11, 12⟩ ⟨false, true, false, none, none⟩ = .nichtGeregelt := by
  decide

/-! ## Verteilung einer Sondermasse (§ 48 Abs 1 bis 3, § 49 Abs 1) -/

/-- § 49 Abs 1: Geht eine Ausgabe den Pfandgläubigern vor? Sie muss Masseforderung sein und eng mit der Sondermasse zusammenhängen (RS0114696, RS0114697).
    * @key p49/abs1 -/
def sondermassekosten (masseforderung engerZusammenhang : Wertung) : Ausgang := folgeWenn (masseforderung.und engerZusammenhang)

/-- Der Reihe nach zahlen, bis das Geld aus ist: Zahlungen und Rest. -/
def derReihe : Nat → List Nat → List Nat × Nat
  | m, [] => ([], m)
  | m, f :: l => let r := derReihe (m - min m f) l; (min m f :: r.1, r.2)

/-- Ergebnis der Verteilung in Cent. -/
structure Verteilung where
  /-- Aus der Sondermasse bezahlte Kosten. -/
  kosten : Nat
  /-- Zahlungen an die Absonderungsgläubiger in ihrer Reihenfolge. -/
  glaeubiger : List Nat
  /-- Was in die gemeinschaftliche Masse fließt. -/
  gemeinschaftlich : Nat
  deriving DecidableEq, Repr

/-- § 48 Abs 1 Satz 1, Abs 2 und § 49 Abs 1: Zuerst die Sondermassekosten, dann die Absonderungsgläubiger nach ihrem Rang, der Rest für alle.
    * @key p48/abs1/satz1
    * @key p48/abs2
    * @key p49/abs1
    * @nicht-modelliert p49/abs2: Der Rang folgt der Exekutionsordnung; die Liste ist schon danach geordnet. -/
def verteilung (erloes kosten : Nat) (forderungen : List Nat) : Verteilung :=
  let k := min erloes kosten
  let r := derReihe (erloes - k) forderungen
  ⟨k, r.1, r.2⟩

/-- Eine Wohnung bringt 200.000 Euro, der Verkauf kostet 10.000 Euro. Die Bank hat 150.000 Euro zu bekommen, ein zweiter Pfandgläubiger 60.000 Euro. -/
theorem io_sondermasse_verteilung :
    verteilung 20000000 1000000 [15000000, 6000000] = ⟨1000000, [15000000, 4000000], 0⟩ ∧ verteilung 20000000 1000000 [15000000] = ⟨1000000, [15000000], 4000000⟩ ∧ verteilung 500000 1000000 [15000000] = ⟨500000, [0], 0⟩ ∧
    sondermassekosten .ja .ja = .besteht ∧ sondermassekosten .ja .nein = .nichtGeregelt ∧ sondermassekosten .nein .ja = .nichtGeregelt ∧ sondermassekosten .offen .ja = .offen := by
  decide

/-- Hilfssatz: Zahlungen und Rest ergeben zusammen den verteilten Betrag. -/
theorem io_derReihe_summe (l : List Nat) : ∀ m, (derReihe m l).1.sum + (derReihe m l).2 = m := by
  induction l with
  | nil => intro m; simp [derReihe]
  | cons f l ih => intro m; have := ih (m - min m f); simp only [derReihe, List.sum_cons]; omega

/-- Kein Cent geht verloren: Kosten, Zahlungen an die Pfandgläubiger und Rest ergeben den Erlös. -/
theorem io_sondermasse_geht_auf (e k : Nat) (l : List Nat) :
    (verteilung e k l).kosten + (verteilung e k l).glaeubiger.sum + (verteilung e k l).gemeinschaftlich = e := by
  have := io_derReihe_summe l (e - min e k)
  simp only [verteilung]; omega

/-- § 48 Abs 3: Was der Pfandgläubiger als Insolvenzgläubiger anmelden kann und mit welchem Betrag er am Ende an der Quote teilnimmt (Ausfall, RS0064204), in Cent. `persoenlich`: Der Schuldner haftet ihm auch persönlich, nicht nur mit der Sache.
    * @key p48/abs3 -/
def anmeldungUndAusfall (persoenlich : Bool) (forderung ausPfand : Nat) : Nat × Nat := if persoenlich then (forderung, forderung - ausPfand) else (0, 0)

/-- Forderung 60.000 Euro, das Pfand bringt 40.000 Euro. -/
theorem io_doppelstellung_beispiel : anmeldungUndAusfall true 6000000 4000000 = (6000000, 2000000) ∧ anmeldungUndAusfall false 6000000 4000000 = (0, 0) ∧ anmeldungUndAusfall true 6000000 6000000 = (6000000, 0) := by
  decide

/-! ## Zinsen des Pfandgläubigers (§ 48 Abs 1 Satz 2 bis 4) -/

/-- § 48 Abs 1: Zinssatz in Hundertstelprozent für den Tag `tag` im laufenden Verfahren. `ohneSperre`: Satz, der sonst zustünde, etwa Verzugszinsen; `vertragszins`: für pünktliche Zahlung vereinbart. `nach123a`: Das Verfahren wurde mangels Vermögens aufgehoben. `none`: Der Tag liegt vor der Wirkung der Eröffnung, das Verfahren wurde vor dem 1. Juli 2010 eröffnet, oder das Ende der sechs Monate ist an diesem Tag unklar.
    * @key p48/abs1/satz2
    * @key p48/abs1/satz3
    * @key p48/abs1/satz4 -/
def zinssatz (bekanntmachung tag : Datum) (ohneSperre : Nat) (vertragszins : Option Nat) (gesetzlich : Nat) (nach123a : Bool) : Option Nat :=
  let beschraenkt := min ohneSperre (vertragszins.getD gesetzlich)
  if !erfasst bekanntmachung || !nachEroeffnung bekanntmachung tag then none
  else if nach123a then some ohneSperre
  else match (sperrende bekanntmachung).rechtzeitig tag.toTag with
    | .ja => some beschraenkt
    | .nein => some ohneSperre
    | .offen => if beschraenkt = ohneSperre then some ohneSperre else none

/-- Kredit mit 4 % Zinsen und 9 % bei Verzug, Bekanntmachung am 12. November 2026: 4 % bis 12. Mai 2027, ab 14. Mai wieder 9 %. -/
theorem io_pfandzinsen_sechs_monate :
    let z := fun t v => zinssatz ⟨2026, 11, 12⟩ t 900 v 400
    z ⟨2026, 11, 12⟩ (some 400) false = none ∧ z ⟨2026, 11, 13⟩ (some 400) false = some 400 ∧ z ⟨2027, 5, 12⟩ (some 300) false = some 300 ∧ z ⟨2027, 5, 13⟩ (some 400) false = none ∧ z ⟨2027, 5, 14⟩ (some 400) false = some 900 ∧
    z ⟨2027, 1, 4⟩ none false = some 400 ∧ z ⟨2027, 1, 4⟩ (some 400) true = some 900 ∧ z ⟨2027, 5, 13⟩ (some 900) false = some 900 ∧ zinssatz ⟨2026, 11, 12⟩ ⟨2027, 1, 4⟩ 200 (some 400) 400 false = some 200 ∧
    zinssatz ⟨2010, 6, 30⟩ ⟨2010, 8, 2⟩ 900 (some 400) 400 false = none ∧ zinssatz ⟨2010, 7, 1⟩ ⟨2010, 8, 2⟩ 900 (some 400) 400 false = some 400 := by
  decide +kernel

/-! ## Pfandrecht des Vermieters (§ 48 Abs 4) -/

/-- § 48 Abs 4: Ist das gesetzliche Pfandrecht des Vermieters oder Verpächters für den Zins, der auf diesen Tag entfällt, ausgeschlossen? `landwirtschaft`: Verpachtung einer landwirtschaftlichen Liegenschaft.
    * @key p48/abs4/satz1
    * @key p48/abs4/satz2 -/
def altzinsOhnePfand (bekanntmachung tag : Datum) (landwirtschaft : Bool) : Wertung :=
  if landwirtschaft || Datum.le (monateZurueck (wirkungsbeginn bekanntmachung) 12) tag then .nein
  else if Datum.le (monateZurueck bekanntmachung 12) tag then .offen else .ja

/-- Bekanntmachung am 12. November 2026: Mieten für die Zeit ab 13. November 2025 sind gedeckt, frühere nicht. -/
theorem io_vermieterpfand_letztes_jahr :
    let p := altzinsOhnePfand ⟨2026, 11, 12⟩
    p ⟨2025, 11, 13⟩ false = .nein ∧ p ⟨2025, 11, 12⟩ false = .offen ∧ p ⟨2025, 11, 11⟩ false = .ja ∧ p ⟨2024, 1, 1⟩ true = .nein := by
  decide

end AustrianLawLean.IO.AussonderungSondermasse
