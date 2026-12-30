import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ElWG.Eigenerzeugung

/-!
# Herkunftsnachweise und Eigenversorgung (§§ 5, 82, 83 EAG)

Fassung: RIS, Stand 30. Dezember 2026, CC BY 4.0. Erneuerbaren-Ausbau-Gesetz (EAG, BGBl. I Nr. 150/2021, Gesetzesnummer 20011619): § 5 (`NOR40283079`, seit 24. Dezember 2026;
ab 1. Jänner 2027 `NOR40283084`), § 82 (`NOR40249534`, bis 31. Dezember 2026; ab 1. Jänner 2027 `NOR40283140`), § 83 (`NOR40236737`, bis 31. Dezember 2026; ab 1. Jänner 2027
`NOR40283141`). Die Änderungen 2027 (Verweis auf das ElWG, Verwendung unabhängig vom Kalenderjahr, Angaben nach § 83 Abs 3 Z 4 und Norm CEN EN 16325 in Abs 3a) ändern keine
Rechnung dieses Moduls.

Zitate:
* **§ 5 Abs 1 Z 12 EAG:** „„Eigenversorgungsanteil“ den Anteil an erzeugter Energie aus erneuerbaren Quellen, der für die Deckung des
  eigenen Bedarfes verwendet und nicht in das öffentliche Netz eingespeist wird;“
* **§ 5 Abs 1 Z 30 EAG:** „„Herkunftsnachweis“ ein elektronisches Dokument, das ausschließlich als Nachweis gegenüber einem Endkunden
  dafür dient, dass ein bestimmter Anteil oder eine bestimmte Menge an Energie aus erneuerbaren Quellen produziert wird;“
* **§ 82 Abs 1 EAG:** „Betreiber von Anlagen zur Erzeugung von Energie aus erneuerbaren Quellen, die Energie für die Eigenversorgung
  erzeugen oder die erzeugte Energie nicht oder nur teilweise in das öffentliche Netz einspeisen, haben ihre Anlagen in der
  Herkunftsnachweisdatenbank der Regulierungsbehörde gemäß § 81 Abs. 1 zu registrieren. Hinsichtlich der Registrierung gelten die
  Bestimmungen des § 81 Abs. 2 sinngemäß.“
* **§ 82 Abs 2 EAG:** „Der Eigenversorgungsanteil ist bei Anlagen zur Erzeugung von Strom aus erneuerbaren Quellen mit einer
  Engpassleistung von mehr als 100 kW mit einem intelligenten Messgerät gemäß § 7 Abs. 1 Z 31 ElWOG 2010 zu messen. Anlagen zur Erzeugung
  von Strom aus erneuerbaren Quellen, deren Engpassleistung in Summe weniger als 0,8 kW pro Anlage eines Netzbenutzers beträgt
  (Kleinsterzeugungsanlagen), und Notstromaggregate sind von der Registrierungspflicht nach Abs. 1 nicht erfasst.“
* **§ 82 Abs 2 EAG** (ab 1. Jänner 2027): Der erste Satz verweist statt auf das ElWOG auf „§ 6 Abs. 1 Z 73 ElWG“.
* **§ 83 Abs 1 EAG:** „Für jede Einheit erzeugte Energie darf nur ein Herkunftsnachweis ausgestellt werden. Ein Herkunftsnachweis gilt
  standardmäßig für 1 MWh, wobei eine Untergliederung bis zur dritten Nachkommastelle zulässig ist.“
* **§ 83 Abs 2 EAG:** „Herkunftsnachweise gelten zwölf Monate ab der Erzeugung der betreffenden Energieeinheit. Ein Herkunftsnachweis
  ist nach seiner Verwendung zu entwerten. Herkunftsnachweise, die nicht entwertet wurden, werden spätestens 18 Monate nach der Erzeugung
  der entsprechenden Energieeinheit in der Nachweisdatenbank mit dem Status „verfallen“ versehen.“
* **§ 83 Abs 2 Satz 2 EAG** (ab 1. Jänner 2027): „Die Verwendung des Herkunftsnachweises ist, unabhängig vom Kalenderjahr, für die Dauer der Gültigkeit möglich.“
* **§ 83 Abs 7 EAG:** „Die Betreiber von Anlagen zur Erzeugung von Energie aus erneuerbaren Quellen, die eine Förderung nach dem 2. oder
  3. Teil dieses Bundesgesetzes in Anspruch nehmen, haben die für die erneuerbare Energie generierten Herkunftsnachweise ausschließlich
  für die Belieferung von Kunden im Inland zu verwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EAG §83"` und `"EAG §82"` (Justiz, Verwaltungsgerichtshof): kein Treffer. Keine Rechtsprechung zu den
Herkunftsnachweisen; alles folgt dem Wortlaut.

## Befunde

* **Ein Herkunftsnachweis gilt zwölf Monate und kann bis zu sechs Monate länger „unverfallen“ stehen (`status_beispiel`,
  `gueltigkeit_endet_nicht_wieder`):** Nach zwölf Monaten gilt der Nachweis nicht mehr, ist aber nicht zwingend schon als „verfallen“
  vermerkt: Spätestens 18 Monate nach der Erzeugung muss die Nachweisdatenbank den Status „verfallen“ setzen. Dazwischen (zwischen dem 12.
  und dem 18. Monat) heißt der Zustand im Modell `abgelaufen`. Ist ein Nachweis einmal nicht mehr gültig, wird er nicht wieder gültig
  (`gueltigkeit_endet_nicht_wieder`).
* **Ein Nachweis lässt sich bis auf die Kilowattstunde teilen (`stueckelung_summe`):** Standard ist 1 MWh; mit einer Untergliederung bis zur
  dritten Nachkommastelle (Megawattstunde) sind es 0,001 MWh gleich 1 kWh. Eine erzeugte Menge ergibt ganze Standardnachweise plus einen
  untergliederten Rest unter 1 000 kWh.
* **Die Grenze der Kleinsterzeugung weicht im EAG und im ElWG ab (`grenze_kleinsterzeugung_800w`):** § 82 Abs 2 EAG nimmt Anlagen mit
  einer Engpassleistung von „weniger als 0,8 kW“ von der Registrierung aus; § 6 Abs 1 Z 78 ElWG nennt als Kleinsterzeugungsanlage eine
  Anlage „höchstens 0,8 kW“. Eine Anlage mit genau 800 W ist nach dem ElWG eine Kleinsterzeugungsanlage, nach dem Wortlaut des § 82 Abs 2 EAG
  aber nicht von der Registrierung ausgenommen. Der Wortlaut des EAG verweist nicht auf das ElWG, sondern erklärt den Begriff selbst
  („Kleinsterzeugungsanlagen“ in Klammern).
* **Ab mehr als 100 kW ist ein intelligentes Messgerät Pflicht (`messgeraet_100kw`):** Der Eigenversorgungsanteil einer Stromerzeugungsanlage
  mit mehr als 100 kW Engpassleistung ist mit einem intelligenten Messgerät zu messen; bei genau 100 kW nicht.
* **Förderung bindet die Verwendung der Nachweise an das Inland (`verwendung_gefoerdert`):** Wer eine Förderung nach dem 2. oder 3. Teil
  in Anspruch nimmt, darf die Nachweise nur für die Belieferung von Kunden im Inland verwenden.

**Annahmen:** (1) Die Erzeugung einer Energieeinheit hat einen Tag (Erzeugungstag); „zwölf Monate ab der Erzeugung“ endet mit dem Tag, der
dem Jahrestag vorangeht: Der Nachweis gilt noch am Tag vor dem Tag, der dem Erzeugungstag zwölf Monate später entspricht (Monatsrechnung
mit Klemmregel, `Grundlagen.Datum.plusMonate`; Modellannahme, das Gesetz sagt nur „zwölf Monate ab der Erzeugung“). **Lesart, Gegenlesart:**
Nach § 902 Abs 2 ABGB (NOR12018626) endet eine nach Monaten oder Jahren bestimmte Frist an dem Tag, der nach seiner Zahl dem Tag des Ereignisses
entspricht, mit dem der Lauf beginnt; der Nachweis würde dann noch am Tag der zwölf Monate später gelten (so rechnet `Ausschreibung.fristende`
für § 34 EAG und `EAVG.Vorlage` für die zehn Jahre des Energieausweises). Das Modell lässt den Nachweis einen Tag früher enden, weil er „ab der
Erzeugung“ gilt und der Erzeugungstag mitzählt (Dauer, nicht Ereignisfrist); die Rechnung weicht also um einen Tag von der Gegenlesart ab. Für „18 Monate nach
der Erzeugung“ gilt dieselbe Rechnung (`verfallSpaetestens`: Der Status ist am Tag 18 Monate später spätestens zu setzen; das ist in beiden Lesarten derselbe Tag). (2) Ob ein entwerteter Nachweis nach Ablauf der zwölf Monate noch
entwertet bleibt, ist nicht geregelt; das Modell lässt `entwertet` vorgehen. (3) Eine Anlage zur Erzeugung von Strom hat die
Engpassleistung in Watt, kleiner als 800 Watt für „weniger als 0,8 kW“ (§ 82 Abs 2 Satz 2 und § 6 Abs 1 Z 78 ElWG sprechen von der Leistung „in Summe
… pro Anlage eines Netzbenutzers“; bei mehreren Stromerzeugungseinheiten gibt der Aufrufer die Summe an). (4) Die Registrierungspflicht gilt, wenn die Anlage Energie für
die Eigenversorgung erzeugt oder die Energie nicht oder nur teilweise einspeist; wer alles einspeist und nichts selbst verbraucht, ist in
§ 82 Abs 1 nicht genannt (`nichtVonParagraph82Erfasst`). Das Modell sagt damit nicht, dass er sich nicht registrieren muss: § 81 Abs 2 EAG verlangt
die Registrierung aller ans öffentliche Netz angeschlossenen Anlagen („bis zur Inbetriebnahme“), und § 98 Abs 3 Z 2 EAG straft die
Unterlassung der Registrierung „gemäß § 81 und § 82“ (nicht modelliert; § 82 Abs 1 Satz 2 erklärt § 81 Abs 2 für sinngemäß anwendbar).

## Nicht modelliert

* Die Ausstellung, die Übertragung und die Anerkennung von Herkunftsnachweisen und die Herkunftsnachweisdatenbank (§ 81 EAG, § 83 Abs 3 bis 6,
  § 84 EAG), die Inhalte des Nachweises (Abs 3), das Clearing (Abs 5) und die Weitergabe der Nachweise (Abs 4); keine Zahl daraus.
* Die Messung der Gaserzeugung (Abs 3), die Nachrüstung bestehender Anlagen (Abs 4: sechs Monate ab Inkrafttreten, lange verstrichen) und die jährliche Meldung
  des Zählerstands (Abs 4 Satz 2; Strafe: `Strafen.hoechststrafeCent`).
* Die Frage, ob die Messung der Eigenversorgung einer Anlage bis 100 kW ohne intelligentes Messgerät zulässig ist (Abs 2 nennt nur „mehr als 100
  kW“).
* Der Anwendungsbereich auf erneuerbares Gas (§ 82 Abs 3).
* Die Verweise auf das ElWOG 2010 (§ 82 Abs 2: „mit einem intelligenten Messgerät gemäß § 7 Abs. 1 Z 31 ElWOG 2010“): Das ElWOG 2010 ist nach dem RIS
  nur noch für wenige Bestimmungen bis 30. Dezember 2026 gültig; das EAG verweist weiter darauf, und § 189 Abs 11 ElWG ordnet solche Verweise der entsprechenden neuen Bestimmung zu (hier „intelligentes Messgerät“: § 6 Abs 1 Z 73 ElWG; Wortlaut im Modul Foerdermittel).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 82, 83 EAG (Stückelung, Gültigkeit zwölf Monate, Registrierung, Kleinsterzeugung) | `stueckelung_summe`, `gueltigkeit_endet_nicht_wieder`, `verfallen_nie_gueltig`, `grenze_kleinsterzeugung_800w`, `messgeraet_100kw`

namespace AustrianLawLean.EAG.Herkunftsnachweis

open AustrianLawLean.Grundlagen

/-! ## Stückelung (§ 83 Abs 1) -/

/-- Die Stückelung einer erzeugten Menge: ganze Herkunftsnachweise zu je 1 MWh (1 000 kWh) und ein untergliederter Rest. -/
structure Stueckelung where
  /-- Zahl der Standardnachweise zu je 1 MWh. -/
  ganze : Nat
  /-- Rest in kWh, ein untergliederter Nachweis (0,001 MWh = 1 kWh ist die kleinste Einheit). -/
  restKWh : Nat
  deriving DecidableEq, Repr

/-- § 83 Abs 1: Ein Nachweis gilt standardmäßig für 1 MWh; die Untergliederung geht bis 0,001 MWh gleich 1 kWh. -/
def stueckelung (kWh : Nat) : Stueckelung := ⟨kWh / 1000, kWh % 1000⟩

/-- Die Stückelung deckt genau die erzeugte Menge, der Rest ist kleiner als ein Standardnachweis. -/
theorem stueckelung_summe (kWh : Nat) :
    1000 * (stueckelung kWh).ganze + (stueckelung kWh).restKWh = kWh ∧ (stueckelung kWh).restKWh < 1000 := by
  simp only [stueckelung]
  omega

/-! ## Gültigkeit (§ 83 Abs 2) -/

/-- Erster Tag, an dem der Nachweis nicht mehr gilt: zwölf Monate nach dem Erzeugungstag (Modellannahme, siehe Dateikopf). -/
def endeGueltigkeit (erzeugt : Datum) : Datum := erzeugt.plusMonate 12

/-- Erster Tag, an dem der Status „verfallen“ spätestens gesetzt sein muss: 18 Monate nach dem Erzeugungstag. -/
def verfallSpaetestens (erzeugt : Datum) : Datum := erzeugt.plusMonate 18

/-- Gilt der Nachweis an diesem Tag noch (zwölf Monate ab der Erzeugung)? -/
def gueltigAm (erzeugt heute : Datum) : Bool := Datum.lt heute (endeGueltigkeit erzeugt)

/-- Der Zustand eines Herkunftsnachweises. -/
inductive Status where
  /-- Nach seiner Verwendung entwertet. -/
  | entwertet
  /-- Gilt noch (innerhalb von zwölf Monaten ab der Erzeugung). -/
  | gueltig
  /-- Gilt nicht mehr, der Status „verfallen“ muss aber noch nicht gesetzt sein (zwischen dem 12. und dem 18. Monat). -/
  | abgelaufen
  /-- Der Status „verfallen“ ist spätestens jetzt zu setzen (18 Monate nach der Erzeugung). -/
  | verfallen
  deriving DecidableEq, Repr

/-- § 83 Abs 2: Zustand am Tag `heute`. -/
def status (erzeugt heute : Datum) (entwertet : Bool) : Status :=
  if entwertet then .entwertet
  else if gueltigAm erzeugt heute then .gueltig
  else if Datum.lt heute (verfallSpaetestens erzeugt) then .abgelaufen
  else .verfallen

/-- Ein „verfallener“ Nachweis gilt nie (ausgewiesen: entfaltet die Definition). -/
theorem verfallen_nie_gueltig (e h : Datum) (b : Bool) (hs : status e h b = .verfallen) : gueltigAm e h = false := by
  unfold status at hs
  split at hs <;> try simp at hs
  split at hs <;> simp_all

/-- Ein Nachweis, der an einem Tag nicht mehr gilt, gilt an keinem späteren Tag mehr (für gültige Daten). -/
theorem gueltigkeit_endet_nicht_wieder (e h1 h2 : Datum) (he : e.gueltig = true) (g1 : h1.gueltig = true)
    (g2 : h2.gueltig = true) (hle : Datum.le h1 h2 = true) (hnot : gueltigAm e h1 = false) : gueltigAm e h2 = false := by
  have hE : (endeGueltigkeit e).gueltig = true := (Datum.plusMonate_klemmt e 12 he).1
  unfold gueltigAm at *
  have a := Datum.lt_iff_schluessel h1 (endeGueltigkeit e) g1 hE
  have b := Datum.lt_iff_schluessel h2 (endeGueltigkeit e) g2 hE
  have c := (Datum.le_iff_schluessel h1 h2 g1 g2).mp hle
  cases hl2 : Datum.lt h2 (endeGueltigkeit e)
  · rfl
  · have := b.mp hl2
    have : Datum.lt h1 (endeGueltigkeit e) = true := a.mpr (by omega)
    simp_all

/-! ## Registrierung und Messung (§ 82) -/

/-- Das Ergebnis der Prüfung der Registrierungspflicht (§ 82 Abs 1 und 2). -/
inductive Registrierung where
  /-- Die Anlage ist in der Herkunftsnachweisdatenbank zu registrieren. -/
  | pflichtig
  /-- Die Anlage erzeugt keine Energie für die Eigenversorgung und speist alles ein: § 82 Abs 1 nennt sie nicht. Das heißt nicht, dass
      sie nicht zu registrieren wäre: für ans öffentliche Netz angeschlossene Anlagen gilt § 81 Abs 2 EAG (nicht modelliert). -/
  | nichtVonParagraph82Erfasst
  /-- Kleinsterzeugungsanlage nach Abs 2 Satz 2 (Strom, Engpassleistung unter 0,8 kW). -/
  | ausgenommenKleinsterzeugung
  /-- Notstromaggregat (Abs 2 Satz 2). -/
  | ausgenommenNotstrom
  deriving DecidableEq, Repr

/-- § 82 Abs 1 und 2: Registrierungspflicht einer Anlage zur Erzeugung von Energie aus erneuerbaren Quellen (nur der Teil nach § 82; die
    allgemeine Registrierung ans Netz angeschlossener Anlagen nach § 81 Abs 2 ist nicht modelliert). `eigenversorgung`: erzeugt
    Energie für die Eigenversorgung; `vollEingespeist`: die erzeugte Energie wird vollständig in das öffentliche Netz eingespeist.
    `istStrom`: Anlage zur Erzeugung von Strom (die Ausnahme für Kleinsterzeugungsanlagen gilt nur für Strom). -/
def registrierung (eigenversorgung vollEingespeist istStrom : Bool) (engpassW : Nat) (notstrom : Bool) : Registrierung :=
  if !(eigenversorgung || !vollEingespeist) then .nichtVonParagraph82Erfasst
  else if notstrom then .ausgenommenNotstrom
  else if istStrom && decide (engpassW < 800) then .ausgenommenKleinsterzeugung
  else .pflichtig

/-- § 82 Abs 2 Satz 1: Bei einer Stromerzeugungsanlage mit mehr als 100 kW (100 000 W) Engpassleistung ist der Eigenversorgungsanteil mit
    einem intelligenten Messgerät zu messen. -/
def intelligentesMessgeraetPflicht (engpassW : Nat) : Bool := decide (100000 < engpassW)

/-- Genau 100 kW lösen die Pflicht noch nicht aus, 100,001 kW schon. -/
theorem messgeraet_100kw : intelligentesMessgeraetPflicht 100000 = false ∧ intelligentesMessgeraetPflicht 100001 = true := by
  decide

/-- Die Grenze der Kleinsterzeugungsanlage ist im EAG „weniger als 0,8 kW“ und im ElWG „höchstens 0,8 kW“: Bei 800 W ist die Anlage nach dem
    ElWG eine Kleinsterzeugungsanlage, nach § 82 Abs 2 EAG nicht von der Registrierung ausgenommen. -/
theorem grenze_kleinsterzeugung_800w :
    ElWG.Eigenerzeugung.istKleinsterzeugung 800 = true ∧
    registrierung true false true 800 false = .pflichtig ∧
    registrierung true false true 799 false = .ausgenommenKleinsterzeugung := by
  decide

/-! ## Verwendung der Nachweise (§ 83 Abs 7) -/

/-- § 83 Abs 7: Wer eine Förderung nach dem 2. oder 3. Teil in Anspruch nimmt, darf die Nachweise nur für Kunden im Inland verwenden. -/
def verwendungZulaessig (gefoerdert kundeImInland : Bool) : Bool := !gefoerdert || kundeImInland

/-- Gefördert und Kunde im Ausland: nicht zulässig; ohne Förderung ist die Verwendung im Ausland von § 83 Abs 7 nicht erfasst. (ausgewiesen: entfaltet die Definition) -/
theorem verwendung_gefoerdert (k : Bool) : verwendungZulaessig true k = k ∧ verwendungZulaessig false k = true := by
  cases k <;> decide

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Stückelung: 12 345 kWh ergeben zwölf Standardnachweise und einen Rest von 345 kWh; 999 kWh nur den Rest; 1 000 kWh genau einen. -/
theorem stueckelung_beispiel :
    stueckelung 12345 = ⟨12, 345⟩ ∧ stueckelung 999 = ⟨0, 999⟩ ∧ stueckelung 1000 = ⟨1, 0⟩ := by
  decide

/-- Zustand eines Nachweises für Energie, die am 15. März 2026 erzeugt wurde: bis 14. März 2027 gültig; am 15. März 2027 abgelaufen; bis
    14. September 2027 abgelaufen; ab 15. September 2027 spätestens „verfallen“; entwertet nach Verwendung. -/
theorem status_beispiel :
    status ⟨2026, 3, 15⟩ ⟨2027, 3, 14⟩ false = .gueltig ∧ status ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ false = .abgelaufen ∧
    status ⟨2026, 3, 15⟩ ⟨2027, 9, 14⟩ false = .abgelaufen ∧ status ⟨2026, 3, 15⟩ ⟨2027, 9, 15⟩ false = .verfallen ∧
    status ⟨2026, 3, 15⟩ ⟨2026, 12, 9⟩ true = .entwertet := by
  decide

/-- Ein Beispiel, das die Annahmen von `gueltigkeit_endet_nicht_wieder` erfüllt: Der Nachweis gilt am 15. März 2027 nicht mehr und am
    1. Jänner 2028 nicht mehr. -/
example : gueltigAm ⟨2026, 3, 15⟩ ⟨2027, 3, 15⟩ = false ∧ gueltigAm ⟨2026, 3, 15⟩ ⟨2028, 1, 1⟩ = false := by decide

/-- Der 29. Februar: Energie vom 29. Februar 2028 gilt bis 27. Februar 2029 (Klemmregel: zwölf Monate später der 28. Februar 2029). -/
example : endeGueltigkeit ⟨2028, 2, 29⟩ = ⟨2029, 2, 28⟩ ∧ gueltigAm ⟨2028, 2, 29⟩ ⟨2029, 2, 27⟩ = true ∧
    gueltigAm ⟨2028, 2, 29⟩ ⟨2029, 2, 28⟩ = false := by decide

/-- Registrierung: jeder Ausgang. -/
example : registrierung true false true 5000 false = .pflichtig ∧
    registrierung false true true 5000 false = .nichtVonParagraph82Erfasst ∧
    registrierung false false true 5000 false = .pflichtig ∧
    registrierung true false true 700 false = .ausgenommenKleinsterzeugung ∧
    registrierung true false false 700 false = .pflichtig ∧
    registrierung true false true 20000 true = .ausgenommenNotstrom := by decide

end AustrianLawLean.EAG.Herkunftsnachweis
