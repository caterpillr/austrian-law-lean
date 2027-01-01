import AustrianLawLean.AZG.Teilzeit19d
import AustrianLawLean.AZG.Zeitguthaben19e
import AustrianLawLean.LAG.Arbeitsvertrag

/-!
# Landarbeitsgesetz 2021: Lage der Arbeitszeit, Teilzeit, Mehrarbeit, Zeitguthaben (§§ 29 bis 33 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 29 (`NOR40232648`), § 30 (`NOR40259175`),
§ 31 (`NOR40232650`), § 32 (`NOR40232651`), § 33 (`NOR40232652`). Seit 1. Juli 2021; § 30 Abs 16 und 17 seit dem Tag nach der Kundmachung von BGBl. I Nr. 189/2023
(§ 430 Abs 10, RIS: 1. Jänner 2024). Dienstleistungen und Zuschläge für Arbeitszeit selbst (§§ 153 ff) sind in `LAG.Arbeitszeit` und `LAG.Ueberstundenentgelt`.

Zitate:
* **§ 30 Abs 4:** „Teilzeitbeschäftigte Arbeitnehmerinnen und Arbeitnehmer sind zur Arbeitsleistung über das vereinbarte Ausmaß (Mehrarbeit) nur insoweit verpflichtet, als 1. gesetzliche Regelungen, Normen der kollektiven Rechtsgestaltung oder der Arbeitsvertrag dies vorsehen, 2. ein erhöhter Arbeitsbedarf vorliegt und 3. berücksichtigungswürdige Interessen der Arbeitnehmerin bzw. des Arbeitnehmers nicht entgegenstehen.“
* **§ 31 Abs 2:** „Für Guthaben an Normalarbeitszeit gebührt ein Zuschlag von 50%, für Teilzeitbeschäftigte von 25%. Dies gilt nicht, wenn die Arbeitnehmerin bzw. der Arbeitnehmer ohne wichtigen Grund vorzeitig austritt.“

## Rechtsprechung

Die Rechtsprechung zum AZG (etwa OGH RS0110659 zum Änderungsvorbehalt) ist auf die §§ 29 bis 32 übertragbar, soweit der Wortlaut gleich ist; ob sie hier gilt, ist nicht entschieden. OGH-Rechtssätze im RIS (Justiz) je Paragraph unter „LAG §…“ am 2027-01-01 abgefragt, VwGH und VfGH nicht. Die Treffer zu §§ 29 bis 33 betreffen die alte Zählung und andere Gegenstände.

## Spannungen

* **Art:** Analogie. **Wortlaut:** § 29 Abs 2 nennt vier Voraussetzungen und keinen Änderungsvorbehalt. **Rechtsprechung:** zum wortgleichen § 19c AZG verlangt sie einen Vorbehalt (RS0110659, Modul `AZG.Dienstplan19b`).
  **Modell:** Sind alle vier erfüllt, aber kein Vorbehalt festgestellt, `offen`; fehlt eine, `nein`.
* **Art:** Ergänzung. **Wortlaut:** § 30 Abs 3 zählt für die Teilzeitlage vier eigene Voraussetzungen und verweist (anders als § 19d Abs 2 AZG) nicht auf die Notfallregel des Abs 3 der Lage-Vorschrift (§ 29 Abs 3). **Modell:** keine Notfallausnahme.
* **Art:** Ergänzung. **Wortlaut:** § 30 Abs 15 nimmt die Teilzeit nach §§ 44, 45, 51 und 57 von Abs 2 bis 4 und 11 aus, nicht aber von Abs 5, der den Zuschlag „gemäß Abs. 4“ gibt. **Modell:** Pflicht und Zuschlag `offen` (wie `AZG.Teilzeit19d`).
* **Art:** Ergänzung. **Wortlaut:** § 30 Abs 1 setzt „unterschreitet“ mit „oder“ zwischen gesetzlicher, kollektiver und betriebsüblicher Normalarbeitszeit. **Modell:** wie beim AZG die kürzeste (Lesart).

## Vergleich mit anderen Gesetzen

§ 29 gleicht § 19c AZG (`AZG.Dienstplan19b`); § 30 weicht von § 19d AZG ab (Z 3 des Abs 1; Betriebsvereinbarung statt kollektive Norm in Abs 2; keine Notfallausnahme in Abs 3; Abs 4 Z 2 ohne Vor- und Abschlussarbeiten;
Abs 5 verweist auf § 166 Abs 2; Abs 11 auf § 159 Abs 3); § 30 Abs 16 und 17 und Abs 6 gleichen § 19d Abs 2a, 2b und 3b; § 31 weicht ab (25 % für Teilzeit); § 32 gleicht § 19f AZG (`AZG.Zeitguthaben19e`, mit § 154 statt § 4 AZG).

## Nicht modelliert

* `@nicht-modelliert 20011524/p30/abs2/satz3: ungleichmäßige Verteilung kann im Vorhinein vereinbart werden, ohne Rechengröße`
* `@nicht-modelliert 20011524/p30/abs10: Kollektivvertrag kann abweichen (Inhalt des Kollektivvertrags)`
* `@nicht-modelliert 20011524/p30/abs14: Kollektivvertrag kann bei wetterabhängigen Erfordernissen von Abs 2 und 3 Z 2 abweichen (Inhalt des Kollektivvertrags)`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29 bis 33 LAG (Lage der Arbeitszeit, Teilzeit, Mehrarbeitszuschlag, Zeitguthaben) | `lag_teilzeit_ohne_notfall`, `lag_mehrarbeit_zuschlag`, `lag_zuschlag_teilzeit_halb`, `lag_mehrarbeit_voraussetzungen`

namespace AustrianLawLean.LAG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AZG.Dienstplan19b (Aenderung muster)
open AZG.Zeitguthaben19e (Beendigung Durchrechnung Herkunft)

/-- Der Tag, ab dem die Regeln dieses Moduls gelten. -/
def inKraft : Datum := ⟨2021, 7, 1⟩

/-! ## § 29: Lage der Normalarbeitszeit -/

/-- § 29 Abs 1 bis 3: Darf die Arbeitgeberseite die Lage der Normalarbeitszeit einseitig ändern? Vier Voraussetzungen und Notfallregel wie § 19c AZG. Bei kollektiv festgesetzter Lage, vor dem 1. Juli 2021 oder ohne festgestellten Änderungsvorbehalt bei erfülltem Wortlaut `offen`.
    @key 20011524/p29/abs1
    @key 20011524/p29/abs2
    @key 20011524/p29/abs3 -/
def lageAenderung (tag : Datum) (a : Aenderung) : Wertung :=
  if Datum.lt tag inKraft || a.festlegung == .kollektiveNorm then .offen
  else match AZG.Dienstplan19b.wortlautLesart a with
    | .nein => .nein
    | w => if a.vorbehalt == .ja then w else .offen

/-! ## § 30: Teilzeit -/

/-- § 30 Abs 1: Teilzeit ist, wer im Durchschnitt weniger vereinbart als die gesetzliche (40 Stunden, § 153), eine kürzere kollektive oder eine kürzere betriebsübliche Normalarbeitszeit (Z 1 bis 3; Lesart: die kürzeste).
    @key 20011524/p30/abs1 -/
def istTeilzeit (kollektiv betriebsueblich : Option Nat) (vereinbartMinuten : Nat) : Bool :=
  decide (vereinbartMinuten < min 2400 (min (kollektiv.getD 2400) (betriebsueblich.getD 2400)))

/-- § 30 Abs 2 Satz 1 und 2 und Abs 15: Änderung des Ausmaßes: Vereinbarung (außer durch Betriebsvereinbarung festgesetzt) und Schriftform; ohne Schriftform `offen`. Bei Elternteilzeit nach §§ 44, 45, 51, 57 `offen` (Abs 15).
    @key 20011524/p30/abs2/satz1
    @key 20011524/p30/abs2/satz2
    @key 20011524/p30/abs15 -/
def ausmassAenderungWirksam (tag : Datum) (elternteilzeit bvFestgesetzt : Bool) (vereinbart : Wertung) (form : AZG.Teilzeit19d.Form) : Wertung :=
  if Datum.lt tag inKraft then .offen
  else AZG.Teilzeit19d.ausmassAenderungWirksam tag muster elternteilzeit bvFestgesetzt vereinbart form

/-- § 30 Abs 3: Einseitige Änderung der Lage bei Teilzeit: sachlich gerechtfertigt, mindestens zwei Wochen vorher (außer eine kollektive Norm bestimmt anderes: `kvEingehalten`), keine entgegenstehenden Interessen oder Vereinbarung. Keine Notfallausnahme.
    Ohne festgestellten Änderungsvorbehalt (`vorbehalt`) bei erfülltem Wortlaut `offen`, wie zu § 29 (Z 4 ist gleich). Bei durch Betriebsvereinbarung festgesetzter Arbeitszeit oder Elternteilzeit `offen`.
    @key 20011524/p30/abs3 -/
def teilzeitLageAenderung (tag : Datum) (elternteilzeit bvFestgesetzt : Bool) (sachlich : Wertung) (mitgeteilt wochenbeginn : Datum)
    (kvEingehalten : Option Wertung) (interessenEntgegen vereinbarungEntgegen vorbehalt : Wertung) : Wertung :=
  if Datum.lt tag inKraft || elternteilzeit || bvFestgesetzt then .offen
  else
    let frist : Wertung := match kvEingehalten with
      | some w => w
      | none => .ofBool (AZG.Dienstplan19b.rechtzeitigMitgeteilt mitgeteilt wochenbeginn)
    match Wertung.und sachlich (.und frist (.und (.nicht interessenEntgegen) (.nicht vereinbarungEntgegen))) with
    | .nein => .nein
    | w => if vorbehalt == .ja then w else .offen

/-- Ergebnis zur Mehrarbeit. -/
inductive Mehrarbeit where
  /-- Alle Voraussetzungen erfüllt; verpflichtet, soweit auch die übrigen Grenzen (Höchstgrenzen der Arbeitszeit) eingehalten sind. -/
  | verpflichtetImRahmen
  | nichtVerpflichtet
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 4 und 11: Mehrarbeit bei Teilzeit: vorgesehene Grundlage, erhöhter Arbeitsbedarf, keine berücksichtigungswürdigen Interessen. Bei außergewöhnlichen Umständen nach § 159 Abs 3 Satz 2 (`notstand`: Wetterschläge, Gefahr für das Vieh, verderbende Produkte, Waldbestand) zählt Z 3 nicht.
    Bei Teilzeit nach §§ 44, 45, 51 und 57 gelten Abs 4 und 11 nicht (Abs 15): `offen`.
    @key 20011524/p30/abs4
    @key 20011524/p30/abs11 -/
def mehrarbeitPflicht (tag : Datum) (elternteilzeit : Bool) (grundlageVorgesehen erhoehterBedarf interessenEntgegen notstand : Wertung) : Mehrarbeit :=
  if Datum.lt tag inKraft || elternteilzeit then .offen
  else
    let z3 : Wertung := .oder notstand (.nicht interessenEntgegen)
    match Wertung.und grundlageVorgesehen (.und erhoehterBedarf z3) with
    | .ja => .verpflichtetImRahmen
    | .nein => .nichtVerpflichtet
    | .offen => .offen

/-- § 30 Abs 6 Z 1: Bleibt die Mehrarbeit zuschlagsfrei, weil sie im Vierteljahr (oder festgelegten Dreimonatszeitraum) 1:1 ausgeglichen wird? Wortgleich mit § 19d Abs 3b Z 1 AZG.
    @key 20011524/p30/abs6/z1 -/
def ausgeglichenImQuartal (angefallen ausgeglichen : Datum) (einsZuEins : Bool) (beginn : Option Datum) : Wertung :=
  AZG.Teilzeit19d.ausgleichImDreimonatszeitraum angefallen ausgeglichen einsZuEins beginn

/-- § 30 Abs 6 Z 2: Gleitzeit: zuschlagspflichtig ist nur, was über der vereinbarten Arbeitszeit der Gleitzeitperiode liegt und nicht übertragbar ist (§ 159 Abs 2 sinngemäß).
    @key 20011524/p30/abs6/z2 -/
def gleitzeitZuschlagsMinuten (geleistet vereinbartInDerPeriode uebertragbar : Nat) : Nat :=
  AZG.Teilzeit19d.gleitzeitZuschlagspflichtig geleistet vereinbartInDerPeriode uebertragbar

/-- § 30 Abs 5, 6, 7 und 8: Zuschlag in Prozent je Mehrarbeitsstunde: 25 %; keiner, wenn nach Abs 6 ausgenommen (`ausgenommen`); bei kollektivvertraglicher Vollzeit unter 40 Stunden für die Differenzstunden der dafür festgesetzte geringere oder kein Zuschlag (`kvProzent`, Abs 7; ein höherer Satz für Vollzeit hebt die 25 % nicht an); mehrere Zuschläge: nur der höchste.
    Der Abs 6 befreit nur vom Zuschlag nach Abs 5 (andere Zuschläge bleiben). `none` bei Teilzeit nach §§ 44, 45, 51 und 57: Abs 5 knüpft an Mehrarbeit „gemäß Abs. 4“ an, Abs 15 nimmt sie von Abs 4 aus.
    @key 20011524/p30/abs5/satz1
    @key 20011524/p30/abs6/satz1
    @key 20011524/p30/abs7
    @key 20011524/p30/abs8 -/
def zuschlagProzent (elternteilzeit ausgenommen : Bool) (kvProzent : Option Nat) (andererZuschlagProzent : Nat) : Option Nat :=
  if elternteilzeit then none
  else some (max (if ausgenommen then 0 else min 25 (kvProzent.getD 25)) andererZuschlagProzent)

/-- § 30 Abs 5 Satz 2 mit § 166 Abs 2: Vergütung in Cent: Stundenlohn aus Geld und Naturalbezügen (zum Bewertungssatz) mit Zuschlag, aufgerundet.
    @key 20011524/p30/abs5/satz2 -/
def mehrarbeitEntgeltCent (stundenlohnGeldCent stundenlohnNaturalCent minuten prozent : Nat) : Nat :=
  ((stundenlohnGeldCent + stundenlohnNaturalCent) * minuten * (100 + prozent) + 5999) / 6000

/-- § 30 Abs 9: Zeitausgleich statt Geld ist vereinbar; der Zuschlag wird in Zeit berücksichtigt oder gesondert ausgezahlt. Ergebnis: Ausgleichsminuten.
    @key 20011524/p30/abs9 -/
def zeitausgleichMinuten (minuten prozent : Nat) (zuschlagGesondertAusgezahlt : Bool) : Nat :=
  if zuschlagGesondertAusgezahlt then minuten else minuten * (100 + prozent) / 100

/-- § 30 Abs 12: Keine Benachteiligung wegen Teilzeit ohne sachlichen Grund (wie § 9 Abs 1).
    @key 20011524/p30/abs12 -/
def benachteiligungTeilzeit (schlechterBehandelt sachlicherGrund : Wertung) : Wertung :=
  LAG.Arbeitsvertrag.benachteiligungUnzulaessig schlechterBehandelt sachlicherGrund

/-- § 30 Abs 13: Bemessen Normen oder Vertrag Ansprüche nach dem Arbeitszeitausmaß, zählt bei Teilzeit die regelmäßig geleistete Mehrarbeit mit.
    @key 20011524/p30/abs13 -/
def bemessungsMinuten (vereinbartMinuten regelmaessigeMehrarbeit : Nat) : Nat := vereinbartMinuten + regelmaessigeMehrarbeit

/-- § 30 Abs 16: Information über freie Stellen mit höherem Arbeitszeitausmaß, wie § 19d Abs 2a AZG.
    @key 20011524/p30/abs16 -/
def informiert (i : AZG.Teilzeit19d.Information) : Bool := AZG.Teilzeit19d.informiert i

/-- § 30 Abs 17: 100 Euro bei einer übergangenen Stelle (bei mehreren `offen`), wortgleich mit § 19d Abs 2b AZG; ab 1. Jänner 2024.
    @key 20011524/p30/abs17 -/
def informationsSchadenersatz (tag : Datum) (uebergangeneStellen : Nat) (kvRegeltAnderes : Bool) : AZG.Teilzeit19d.Ersatz :=
  AZG.Teilzeit19d.schadenersatz tag muster uebergangeneStellen kvRegeltAnderes

/-! ## § 31: Abgeltung von Zeitguthaben -/

/-- § 31 Abs 1: Abzugeltende Minuten beim Ende (auch einer Überlassung), wortgleich mit § 19e Abs 1 AZG. `none`: vor dem 1. Juli 2021.
    @key 20011524/p31/abs1 -/
def abzugeltendeMinuten (tag : Datum) (guthaben : Nat) (kvVerlaengertKuendigungsfrist : Bool) (darinVerbraucht : Nat) : Option Nat :=
  if Datum.lt tag inKraft then none
  else AZG.Zeitguthaben19e.abzugeltendeMinuten tag muster guthaben kvVerlaengertKuendigungsfrist darinVerbraucht

/-- § 31 Abs 2: Zuschlag für Guthaben an Normalarbeitszeit: 50 %, bei Teilzeit 25 %; keiner beim Austritt ohne wichtigen Grund; der Kollektivvertrag kann anderes regeln. `none`: vor dem 1. Juli 2021 oder Grund ungeklärt.
    @key 20011524/p31/abs2 -/
def zuschlagGuthaben (tag : Datum) (teilzeit : Bool) (ende : Beendigung) (kvProzent : Option Nat) : Option Nat :=
  if Datum.lt tag inKraft then none
  else match kvProzent with
    | some p => some p
    | none => match ende with
      | .sonstige => some (if teilzeit then 25 else 50)
      | .vorzeitigerAustritt .ja => some (if teilzeit then 25 else 50)
      | .vorzeitigerAustritt .nein => some 0
      | .vorzeitigerAustritt .offen => none

/-! ## § 32: Abbau von Zeitguthaben -/

/-- § 32 Abs 1 Satz 1: Bei Durchrechnung von mehr als 26 Wochen ohne festgelegten Ausgleich: Wahlrecht erst nach 13 Wochen ohne Festlegung binnen vier Wochen und ohne Ausgleich (wie § 19f Abs 1 AZG).
    @key 20011524/p32/abs1 -/
def wahlrechtDurchrechnung (tag : Datum) (d : Durchrechnung) (heute : Datum) : Wertung :=
  if Datum.lt tag inKraft then .offen else AZG.Zeitguthaben19e.wahlrechtAbs1 tag muster d heute

/-- § 32 Abs 1 Satz 2, Abs 3: Selbst bestimmter Ausgleich mit vier Wochen Vorankündigung, sofern keine zwingenden betrieblichen Erfordernisse entgegenstehen.
    @key 20011524/p32/abs1/s1/satz2 -/
def zeitpunktWirksam (tag : Datum) (angekuendigtAm beginnAusgleich : Datum) (zwingendeErfordernisse : Wertung) : Wertung :=
  if Datum.lt tag inKraft then .offen
  else AZG.Zeitguthaben19e.zeitpunktWirksam tag muster angekuendigtAm beginnAusgleich zwingendeErfordernisse

/-- § 32 Abs 2 und 3: Wahlrecht, wenn der Zeitausgleich für Überstunden nicht binnen sechs Monaten gewährt wurde (wie § 19f Abs 2 und 3 AZG).
    @key 20011524/p32/abs2
    @key 20011524/p32/abs3 -/
def wahlrechtUeberstunden (tag : Datum) (h : Herkunft) (zeitausgleichGebuehrt : Wertung) (vorabVereinbart kvAbweichend : Bool) (gewaehrt : Option Datum) (heute : Datum) : Wertung :=
  if Datum.lt tag inKraft then .offen
  else AZG.Zeitguthaben19e.wahlrechtAbs3 tag muster h zeitausgleichGebuehrt vorabVereinbart kvAbweichend gewaehrt heute

/-! ## § 33: Unabdingbarkeit -/

/-- § 33: Rechte aus den §§ 29 bis 32 können durch Arbeitsvertrag weder aufgehoben noch beschränkt werden. Eine Klausel, die verschlechtert, ist unwirksam; sonst sagt § 33 nichts.
    @key 20011524/p33 -/
def klauselUnwirksam (verschlechtert : Bool) : Wertung := if verschlechtert then .ja else .offen

/-! ## Sätze -/

/-- Eine Lageänderung mit allen Voraussetzungen außer der Zwei-Wochen-Frist, aber im Notfall: die Frist fehlt nur 7 statt 14 Tage. -/
def notfall : Aenderung :=
  ⟨.vereinbarung, .ja, .ja, ⟨2027, 3, 1⟩, ⟨2027, 3, 8⟩, .nein, .nein, ⟨.ja, .ja, .ja⟩, ⟨.nein, .nein⟩⟩

/-- Befund (§ 29 Abs 3 gegen § 30 Abs 3): Im Notfall genügen bei Vollzeit sieben Tage Vorlauf; für Teilzeit nennt § 30 Abs 3 keine Notfallausnahme, dieselbe Mitteilung reicht nicht. -/
theorem lag_teilzeit_ohne_notfall :
    lageAenderung ⟨2027, 3, 1⟩ notfall = .ja ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ none .nein .nein .ja = .nein ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none .nein .nein .ja = .ja ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ none .nein .nein .ja = .nein ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ (some .ja) .nein .nein .ja = .ja := by decide +kernel

/-- Befund (§ 29): ohne Vorbehalt offen, ohne sachlichen Grund nein, kollektiv festgesetzt offen, vor dem 1. Juli 2021 offen. -/
theorem lag_lage_ausgaenge :
    lageAenderung ⟨2027, 3, 1⟩ { notfall with vorbehalt := .nein } = .offen ∧
    lageAenderung ⟨2027, 3, 1⟩ { notfall with sachlich := .nein } = .nein ∧
    lageAenderung ⟨2027, 3, 1⟩ { notfall with vorbehalt := .nein, sachlich := .nein } = .nein ∧
    lageAenderung ⟨2027, 3, 1⟩ { notfall with festlegung := .kollektiveNorm } = .offen ∧
    lageAenderung ⟨2021, 6, 30⟩ notfall = .offen ∧ lageAenderung ⟨2021, 7, 1⟩ notfall = .ja := by decide +kernel

/-- Befund (§ 30 Abs 1, 2, 15): Teilzeit gemessen an der kürzesten Normalarbeitszeit; Schriftform fehlt: offen. -/
theorem lag_teilzeit_begriff :
    istTeilzeit none none 2399 = true ∧ istTeilzeit none none 2400 = false ∧ istTeilzeit (some 2310) none 2310 = false ∧
    istTeilzeit none (some 2280) 2279 = true ∧ istTeilzeit none (some 2280) 2280 = false ∧
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ false false .ja .unterschrieben = .ja ∧ ausmassAenderungWirksam ⟨2027, 1, 1⟩ false false .ja .muendlich = .offen ∧
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ false false .nein .unterschrieben = .nein ∧ ausmassAenderungWirksam ⟨2027, 1, 1⟩ true false .ja .unterschrieben = .offen ∧
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ false true .ja .unterschrieben = .offen ∧ ausmassAenderungWirksam ⟨2021, 6, 30⟩ false false .ja .unterschrieben = .offen := by decide +kernel

/-- Befund (§ 30 Abs 4, 11): Fehlt eine Voraussetzung, keine Pflicht; im Notstand zählen entgegenstehende Interessen nicht, Bedarf und Grundlage bleiben nötig. -/
theorem lag_mehrarbeit_voraussetzungen :
    mehrarbeitPflicht ⟨2027, 1, 1⟩ false .ja .ja .nein .nein = .verpflichtetImRahmen ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ false .ja .ja .ja .nein = .nichtVerpflichtet ∧ mehrarbeitPflicht ⟨2027, 1, 1⟩ false .ja .ja .ja .ja = .verpflichtetImRahmen ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ false .ja .nein .nein .ja = .nichtVerpflichtet ∧ mehrarbeitPflicht ⟨2027, 1, 1⟩ false .nein .ja .nein .ja = .nichtVerpflichtet ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ false .ja .ja .offen .nein = .offen ∧ mehrarbeitPflicht ⟨2021, 6, 30⟩ false .ja .ja .nein .nein = .offen ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ true .ja .ja .nein .nein = .offen := by decide +kernel

/-- Befund (§ 30 Abs 5 bis 8): 25 %, ausgenommene Stunden ohne Zuschlag, geringerer Kollektivzuschlag, höchster Zuschlag allein. -/
theorem lag_mehrarbeit_zuschlag :
    zuschlagProzent false false none 0 = some 25 ∧ zuschlagProzent false true none 0 = some 0 ∧ zuschlagProzent false false (some 0) 0 = some 0 ∧ zuschlagProzent false false (some 10) 0 = some 10 ∧
    zuschlagProzent false false none 100 = some 100 ∧ zuschlagProzent false false none 20 = some 25 ∧ zuschlagProzent false true none 50 = some 50 ∧
    zuschlagProzent false false (some 50) 0 = some 25 ∧ zuschlagProzent true false none 0 = none ∧
    mehrarbeitEntgeltCent 1500 300 60 25 = 2250 ∧ mehrarbeitEntgeltCent 1000 0 1 25 = 21 ∧
    zeitausgleichMinuten 120 25 false = 150 ∧ zeitausgleichMinuten 120 25 true = 120 ∧ bemessungsMinuten 1200 60 = 1260 ∧
    ausgeglichenImQuartal ⟨2027, 1, 15⟩ ⟨2027, 3, 31⟩ true none = .ja ∧ ausgeglichenImQuartal ⟨2027, 1, 15⟩ ⟨2027, 4, 1⟩ true none = .nein ∧
    gleitzeitZuschlagsMinuten 5000 4800 100 = 100 := by decide +kernel

/-- Befund (§ 31 Abs 2 gegen § 19e Abs 2 AZG): Teilzeit 25 statt 50 %; beim grundlosen Austritt 0; das AZG-Modell gibt ohne diese Unterscheidung 50. -/
theorem lag_zuschlag_teilzeit_halb :
    zuschlagGuthaben ⟨2027, 1, 1⟩ true .sonstige none = some 25 ∧ zuschlagGuthaben ⟨2027, 1, 1⟩ false .sonstige none = some 50 ∧
    AZG.Zeitguthaben19e.zuschlagNormal ⟨2027, 1, 1⟩ AZG.Zeitguthaben19e.muster .sonstige none = some 50 ∧
    zuschlagGuthaben ⟨2027, 1, 1⟩ true (.vorzeitigerAustritt .nein) none = some 0 ∧
    zuschlagGuthaben ⟨2027, 1, 1⟩ true (.vorzeitigerAustritt .ja) none = some 25 ∧
    zuschlagGuthaben ⟨2027, 1, 1⟩ false (.vorzeitigerAustritt .ja) none = some 50 ∧
    zuschlagGuthaben ⟨2027, 1, 1⟩ false (.vorzeitigerAustritt .offen) none = none ∧
    zuschlagGuthaben ⟨2027, 1, 1⟩ true .sonstige (some 10) = some 10 ∧ zuschlagGuthaben ⟨2021, 6, 30⟩ true .sonstige none = none ∧
    abzugeltendeMinuten ⟨2027, 1, 1⟩ 600 true 200 = some 400 ∧ abzugeltendeMinuten ⟨2021, 6, 30⟩ 600 false 0 = none := by decide +kernel

/-- Befund (§ 32, § 33): Ausgleichsfristen und Klauseln. -/
theorem lag_abbau_beispiele :
    zeitpunktWirksam ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ .nein = .ja ∧ zeitpunktWirksam ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ .nein = .nein ∧
    zeitpunktWirksam ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ .ja = .nein ∧ zeitpunktWirksam ⟨2021, 6, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ .nein = .offen ∧
    wahlrechtUeberstunden ⟨2027, 1, 1⟩ (.kalendermonat 2027 1) .ja false false none ⟨2027, 8, 10⟩ = .ja ∧
    wahlrechtUeberstunden ⟨2027, 1, 1⟩ (.kalendermonat 2027 1) .ja false false none ⟨2027, 6, 1⟩ = .nein ∧
    wahlrechtUeberstunden ⟨2027, 1, 1⟩ (.kalendermonat 2027 1) .ja true false none ⟨2027, 8, 10⟩ = .nein ∧
    wahlrechtUeberstunden ⟨2021, 6, 30⟩ (.kalendermonat 2027 1) .ja false false none ⟨2027, 8, 10⟩ = .offen ∧
    wahlrechtDurchrechnung ⟨2027, 1, 1⟩ ⟨⟨2027, 1, 1⟩, 52, false, true, none, none, false⟩ ⟨2027, 12, 1⟩ = .ja ∧
    wahlrechtDurchrechnung ⟨2027, 1, 1⟩ ⟨⟨2027, 1, 1⟩, 26, false, true, none, none, false⟩ ⟨2027, 12, 1⟩ = .nein ∧
    wahlrechtDurchrechnung ⟨2021, 6, 30⟩ ⟨⟨2027, 1, 1⟩, 52, false, true, none, none, false⟩ ⟨2027, 12, 1⟩ = .offen ∧
    klauselUnwirksam true = .ja ∧ klauselUnwirksam false = .offen ∧
    informationsSchadenersatz ⟨2027, 1, 1⟩ 1 false = .cent 10000 ∧ informationsSchadenersatz ⟨2027, 1, 1⟩ 2 false = .offen ∧ informationsSchadenersatz ⟨2023, 12, 31⟩ 2 false = .offen ∧
    informiert .einzeln = true ∧ informiert .keine = false ∧
    benachteiligungTeilzeit .ja .nein = .ja ∧ benachteiligungTeilzeit .ja .ja = .nein := by decide +kernel

/-- Befund (§§ 29 bis 32, Ränder): Ab dem 1. Juli 2021 selbst rechnen die Regeln; 40 Stunden sind auch bei längerer kollektiver oder betriebsüblicher Zeit die Grenze; Elternteilzeit oder Betriebsvereinbarung allein genügen für `offen`; Interessen oder Vereinbarung allein stehen entgegen. -/
theorem lag_teilzeit_raender :
    istTeilzeit (some 2500) (some 2500) 2400 = false ∧
    ausmassAenderungWirksam ⟨2021, 7, 1⟩ false false .ja .unterschrieben = .ja ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none .nein .nein .nein = .offen ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false false .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none .nein .nein .nein = .nein ∧
    teilzeitLageAenderung ⟨2021, 7, 1⟩ false false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none .nein .nein .ja = .ja ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ true false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none .nein .nein .ja = .offen ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false true .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none .nein .nein .ja = .offen ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none .ja .nein .ja = .nein ∧
    teilzeitLageAenderung ⟨2027, 3, 1⟩ false false .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none .nein .ja .ja = .nein ∧
    mehrarbeitPflicht ⟨2021, 7, 1⟩ false .ja .ja .nein .nein = .verpflichtetImRahmen ∧
    mehrarbeitEntgeltCent 17 0 1 253 = 2 ∧
    abzugeltendeMinuten ⟨2021, 7, 1⟩ 600 true 200 = some 400 ∧ zuschlagGuthaben ⟨2021, 7, 1⟩ true .sonstige none = some 25 ∧
    zeitpunktWirksam ⟨2021, 7, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ .nein = .ja ∧
    wahlrechtUeberstunden ⟨2021, 7, 1⟩ (.kalendermonat 2027 1) .ja false false none ⟨2027, 8, 10⟩ = .ja ∧
    wahlrechtDurchrechnung ⟨2021, 7, 1⟩ ⟨⟨2027, 1, 1⟩, 52, false, true, none, none, false⟩ ⟨2027, 12, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.LAG.Teilzeit
