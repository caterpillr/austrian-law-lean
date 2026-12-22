import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.Umfinanzierung

/-!
# Herstellungskosten als Berechnungsgrundlage des Entgelts (§ 13 Abs 2 bis 3, 7 und 8 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 13 (`NOR40268883`).

Zitierte Absätze des § 39 WGG: Dokument `NOR40268886`, nur einzeln zitiert, nicht als Ganzes modelliert.

Zitate:
* **§ 13 WGG:**
  * § 13 Abs 2 Satz 1 WGG: „Der Berechnung des Entgelts (Preis) gemäß Abs. 1 sind die gesamten Herstellungskosten zugrunde zu legen; das sind“
  * § 13 Abs 2 Z 1 WGG: „die für die widmungsgemäße Benützung der Baulichkeit aufgewendeten Baukosten einschließlich notwendiger Rückstellungen,“
  * § 13 Abs 2 Z 2 WGG: „die Grundkosten und die Aufschließungskosten und“
  * § 13 Abs 2 Z 3 WGG: „die sonstigen Kosten, soweit sie für die Errichtung und Bewohnbarmachung der Baulichkeit erforderlich sind, wie Bauverwaltungs- und Finanzierungskosten.“
  * § 13 Abs 2 Schlussteil Satz 1 WGG: „Die Grundkosten sind ausgehend vom Verkehrswert im Zeitpunkt des Grunderwerbs entweder unter Bedachtnahme auf die in der Zwischenzeit eingetretene Änderung des Geldwertes (§ 17 Abs. 4 zweiter Satz) oder mit einer angemessenen Verzinsung, und zwar bei Fremdfinanzierung unter Anwendung von § 14 Abs. 1 Z 2 und bei Finanzierung aus Eigenmitteln unter Anwendung von § 14 Abs. 1 Z 3, zuzüglich einer Abgeltung für notwendige und nützliche Aufwendungen, höchstens jedoch mit dem Verkehrswert zu dem nachfolgend als maßgebend bestimmten Zeitpunkt zu berücksichtigen.“
  * § 13 Abs 2 Schlussteil Satz 2 WGG: „Maßgebend sind die Verhältnisse zum Zeitpunkt der ersten Überlassung des Gebrauchs, der Übertragung des Eigentums (Miteigentum) oder Einräumung des Wohnungseigentums.“
  * § 13 Abs 2a WGG: „Die Erfordernisse gemäß Abs. 1 und 2 können auch über einen von der Bauvereinigung bestimmbaren Zeitraum von mindestens fünf, höchstens aber zwanzig Jahren erreicht werden, wobei bei der Berechnung des Entgelts hinsichtlich der Entgeltsbestandteile nach § 14 Abs. 1 Z 1 bis 3 und 8 die in der Zwischenzeit eingetretene Änderung des Geldwertes berücksichtigt werden kann.“
  * § 13 Abs 2b Satz 1 WGG: „Eigenmittel der Bauvereinigung können zur Finanzierung der Herstellungskosten (wie beispielsweise für Einmalzahlungen der Bauvereinigung als Baurechtsnehmerin bei der Baurechtsbegründung), ausgenommen der Grundkosten, nicht nur auf Abnützungsdauer sondern auch befristet für einen Zeitraum von mindestens fünf Jahren eingesetzt werden.“
  * § 13 Abs 2b Satz 2 WGG: „Ist im Falle eines befristeten Eigenmitteleinsatzes überdies eine (Teil-)Rückzahlung der Eigenmittel vereinbart, können anstelle des entsprechenden Betrages gemäß § 14 Abs. 1 Z 1 (Absetzung für Abnützung beim Einsatz von Eigenmitteln zur Finanzierung von Baukosten) die Tilgungsraten bei der Berechnung des Entgelts angerechnet werden.“
  * § 13 Abs 2c WGG: „Abweichend von Abs. 2 ist anstelle des Verkehrswertes im Zeitpunkt des Grunderwerbs ein niedrigerer Betrag, mindestens aber in Höhe der tatsächlichen Kosten des Grunderwerbs, der Berechnung zugrunde zu legen, wenn dies der Veräußerer zur Senkung des Entgelts (Preis) vertraglich ausbedungen hat.“
  * § 13 Abs 2d WGG: „Die Grundsätze des Abs. 2c können auch bei der Veräußerung (Tausch) von Liegenschaften an andere gemeinnützige Bauvereinigungen angewendet werden.“
  * § 13 Abs 3 Satz 1 WGG: „Der Bundesminister für wirtschaftliche Angelegenheiten kann durch Verordnung Richtlinien erlassen, welche auf der Grundlage der vorstehenden Absätze und unter Beachtung der §§ 14, 15 und 15a nähere Bestimmungen für die Berechnung des Entgelts (Preis), die auch Pauschalbeträge vorsehen können, zu enthalten haben.“
  * § 13 Abs 3 Satz 2 WGG: „Dabei ist auch von durchschnittlichen Betriebsverhältnissen gemeinnütziger Bauvereinigungen auszugehen.“
  * § 13 Abs 3 Satz 3 WGG: „Eine Regelung des Betrages gemäß § 14 Abs. 1 Z 6 kann mit rückwirkender Kraft ausgestattet werden.“
  * § 13 Abs 3 Satz 4 WGG: „Vor Erlassung der Verordnung ist auch jeder Revisionsverband im Sinne des § 5 Abs. 1 anzuhören.“
  * § 13 Abs 7 Satz 1 WGG: „Werden in einer Baulichkeit oder in Baulichkeiten, die hinsichtlich der Berechnung des Entgelts eine wirtschaftliche Einheit bilden, nach Abrechnung der gesamten Herstellungskosten gemäß Abs. 2 weitere Miet- oder sonstige Nutzungsgegenstände errichtet, sind diese hinsichtlich ihrer Herstellungskosten als eigene wirtschaftliche Einheit zu behandeln.“
  * § 13 Abs 7 Satz 2 WGG: „Abweichend von den Abs. 1 und 2 gelten die an die bestehenden Mieter oder sonstigen Nutzungsberechtigten für die Abgeltung der Duldung der Baumaßnahmen und den Verzicht auf Rechte zur Benützung von allgemeinen Teilen der Liegenschaft geleisteten Beträge zuzüglich der zusätzlich erforderlichen Aufschließungskosten sowie der – höchstens jedoch für eine Dauer von 18 Monaten – angemessenen Kosten für baubedingte Leerstände als Grundkosten; die Kosten der Baumaßnahmen, vermindert um die Kosten der jeweils erkennbaren und in absehbarer Zeit notwendig werdenden Erhaltungsarbeiten sowie von nützlichen Verbesserungsarbeiten, die durch diese Baumaßnahmen ersetzt werden, gelten nach Maßgabe des § 14 Abs. 3a als Baukosten.“
  * § 13 Abs 7 Satz 3 WGG: „Die als Grundkosten geleisteten Einmalbeträge werden bei den Berechnungen gemäß § 15c lit. a nicht herangezogen.“
  * § 13 Abs 8 Satz 1 WGG: „Nach Maßgabe des Abs. 2 gelten bei Baulichkeiten, die zum Zweck der Sanierung größeren Umfanges gemäß § 2 Z 1 erworben worden sind:“
  * § 13 Abs 8 lit a WGG: „die Kosten des Erwerbs, soweit sie die Kosten der erhaltungswürdigen Bausubstanz betreffen, als Baukosten (Abs. 2 Z 1), im übrigen als Grundkosten (Abs. 2 Z 2),“
  * § 13 Abs 8 lit b WGG: „die gesamten Kosten der Sanierung größeren Umfanges (Abs. 7, §§ 14a und 14b) als Baukosten (Abs. 2 Z 1),“
  * § 13 Abs 8 lit c WGG: „die Kosten zur Durchführung von Sanierungskonzepten, insbesondere auf Grund förderungsvertraglicher Verpflichtung, als sonstige Kosten (Abs. 2 Z 3).“
* **§ 39 Abs 10 Satz 1 WGG:** „Erfolgte der Erwerb des Grundstückes vor dem 1. Juli 1979, ist § 13 Abs. 2 hinsichtlich der Bestimmung für die Berechnung der Grundkosten nicht anzuwenden“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026: ‚WGG §13‘ (RIS Justiz, 30 Treffer, erste 10 gelesen). VwGH und VfGH nicht abgefragt. Zu Abs 2 bis 2d, 3, 7 und 8 liegt darunter kein
Rechtssatz mit eigener Aussage zur Rechenregel.

* OGH **RS0083326** (`ECLI:AT:OGH0002:1991:RS0083326`, 5Ob92/91): »Insbesondere darf eine bestimmte Leistung nur einmal, nicht aber mehrmals, zB einmal als Bestandteil eines Pauschalbetrages (Bauverwaltung und Bauüberwachung), das andere Mal unter dem Titel örtliche Bauaufsicht oder Planung verrechnet werden.« (zu § 13 Abs 1; hier nicht gerechnet).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 2 Schlussteil Satz 1 verlangt den Verkehrswert zum maßgebenden Zeitpunkt nach Satz 2 und nennt dort drei Ereignisse (Überlassung, Eigentumsübertragung, Wohnungseigentum); welches bei mehreren zählt, sagt der Text nicht. Der Verkehrswert zu diesem Zeitpunkt ist Eingabe.
* Abs 2c sagt ‚ein niedrigerer Betrag, mindestens aber in Höhe der tatsächlichen Kosten‘; ob der Betrag auch dem Verkehrswert gleich sein darf, sagt der Satz nicht (dann ist er kein niedrigerer Betrag).
* Abs 2a gewährt eine Befugnis (‚kann … berücksichtigt werden‘) für Z 1 bis 3 und 8; zu den übrigen Ziffern sagt der Satz nichts.
* Abs 7 Satz 2 begrenzt die Kosten für baubedingte Leerstände auf eine Dauer von 18 Monaten; ob angebrochene Monate zählen, sagt der Text nicht (gerechnet werden ganze Monate).

## Befunde

* **Die Grundkosten sind gedeckelt (`grundkosten_nie_ueber_verkehrswert`):** Anpassung und Abgeltung erhöhen sie nie über den Verkehrswert zum maßgebenden Zeitpunkt.
* **Altgrund (`altgrund_grenzen`):** Für Grundstücke, die vor dem 1. Juli 1979 erworben wurden, rechnet das Modell die Grundkostenregel nicht (§ 39 Abs 10).
* **Sonstige Kosten nur, soweit erforderlich (`sonstige_nur_soweit`):** Die Herstellungskosten sind nie höher als die Summe der angesetzten Posten.

**Annahmen:** Geld in Cent. Die Erforderlichkeit und die Angemessenheit sind Eingaben. Abs 2 bis 8 rechnet das Modell für Sachverhalte ab dem 1. Jänner 2016
(Inkrafttreten der Novelle 2015 nach Art. 4 Abs 1q, siehe `WGG.AnwendungSchlussbestimmung`); ältere Fassungen nicht. § 39 Abs 8 Z 4 (frühere Berechnungen, die das Entgelt senken,
bleiben unberührt) ist nicht gerechnet. Der befristete Eigenmitteleinsatz (Abs 2b) ist in `WGG.Umfinanzierung` gerechnet und hier nur gebunden.

## Mutationstest

`tools/mutiere.py -j 1`, 22. Dezember 2026, nur die nach dem Review geänderten Definitionen (`grundwertNach2c`, `zuordnung8`): 9 gültig, 9 getötet, 0 überlebt.

## Nicht modelliert

* Die Verteilung der Kosten (§ 16) und die Entgeltrichtlinienverordnung.

@nicht-modelliert p13/abs3/satz1: Verordnungsermächtigung an den Bundesminister ohne prüfbare Voraussetzung; die Verordnung selbst ist nicht Gegenstand.
@nicht-modelliert p13/abs3/satz2: Vorgabe für den Inhalt der Verordnung (durchschnittliche Betriebsverhältnisse) ohne Rechenregel.
@nicht-modelliert p13/abs3/satz4: Anhörung der Revisionsverbände im Verordnungsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Abs 2 bis 3, 7, 8 WGG (Herstellungskosten), OGH RS0083326 | `grundkosten_nie_ueber_verkehrswert`, `altgrund_grenzen`, `sonstige_nur_soweit`, `verbesserungen7_beispiele`

namespace AustrianLawLean.WGG.Herstellungskosten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 13 Abs 2: Herstellungskosten -/

/-- § 13 Abs 2 Z 3: Von den sonstigen Kosten (etwa Bauverwaltung und Finanzierung) zählt nur, „soweit“ sie für Errichtung und
    Bewohnbarmachung erforderlich sind: der erforderliche Teil, nie mehr als die Kosten.

    @key p13/abs2/z3 -/
def sonstigeAnrechenbar (sonstigeCent erforderlichCent : Nat) : Nat := min sonstigeCent erforderlichCent

/-- Die Posten der Herstellungskosten, in Cent. Baukosten einschließlich notwendiger Rückstellungen (Z 1), Grund- und
    Aufschließungskosten (Z 2). -/
structure Posten where
  baukostenCent : Nat
  grundkostenCent : Nat
  aufschliessungCent : Nat
  sonstigeCent : Nat
  sonstigeErforderlichCent : Nat
  deriving DecidableEq, Repr

/-- § 13 Abs 2 Satz 1 mit Z 1 bis 3: die gesamten Herstellungskosten.

    @key p13/abs2/satz1 p13/abs2/z1 p13/abs2/z2 -/
def herstellungskosten (p : Posten) : Nat :=
  p.baukostenCent + p.grundkostenCent + p.aufschliessungCent + sonstigeAnrechenbar p.sonstigeCent p.sonstigeErforderlichCent

/-- Nur der erforderliche Teil der sonstigen Kosten geht ein; die Herstellungskosten sind nie höher als die Summe aller Posten. -/
theorem sonstige_nur_soweit (p : Posten) :
    herstellungskosten p ≤ p.baukostenCent + p.grundkostenCent + p.aufschliessungCent + p.sonstigeCent ∧
    herstellungskosten p ≤ p.baukostenCent + p.grundkostenCent + p.aufschliessungCent + p.sonstigeErforderlichCent := by
  unfold herstellungskosten sonstigeAnrechenbar; omega

/-! ## § 13 Abs 2 Schlussteil und § 39 Abs 10: Grundkosten -/

/-- § 13 Abs 2 Schlussteil: Grundkosten in Cent: Verkehrswert beim Grunderwerb, dazu die Anpassung (Geldwert nach § 17 Abs 4 oder
    angemessene Verzinsung, Fremdfinanzierung nach § 14 Abs 1 Z 2, Eigenmittel nach Z 3) und die Abgeltung notwendiger und
    nützlicher Aufwendungen, höchstens der Verkehrswert zum maßgebenden Zeitpunkt (Satz 2). Für vor dem 1. Juli 1979 erworbene
    Grundstücke gilt die Regel nicht (§ 39 Abs 10; `none`, das frühere Recht ist nicht gerechnet).

    @key p13/abs2/s1/satz1 p13/abs2/s1/satz2 p39/abs10 -/
def grundkosten (erwerb : Datum) (wertErwerbCent anpassungCent abgeltungCent wertMassgebendCent : Nat) : Option Nat :=
  if Datum.lt erwerb ⟨1979, 7, 1⟩ then none
  else some (min (wertErwerbCent + anpassungCent + abgeltungCent) wertMassgebendCent)

/-- Die Grundkosten übersteigen nie den Verkehrswert zum maßgebenden Zeitpunkt. -/
theorem grundkosten_nie_ueber_verkehrswert (d : Datum) (a b c m g : Nat) (h : grundkosten d a b c m = some g) : g ≤ m := by
  unfold grundkosten at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h; omega

/-- Grenztag des § 39 Abs 10, beidseitig. -/
theorem altgrund_grenzen :
    grundkosten ⟨1979, 6, 30⟩ 100 0 0 200 = none ∧ grundkosten ⟨1979, 7, 1⟩ 100 0 0 200 = some 100 ∧
    grundkosten ⟨2000, 1, 1⟩ 100 30 20 120 = some 120 ∧ grundkosten ⟨2000, 1, 1⟩ 100 30 20 200 = some 150 := by decide

/-! ## § 13 Abs 2a: Deckungszeitraum -/

/-- § 13 Abs 2a: Die Erfordernisse der Abs 1 und 2 können über einen Zeitraum von fünf bis zwanzig Jahren erreicht werden (beide
    Grenzen eingeschlossen).

    @key p13/abs2a -/
def deckungszeitraumZulaessig (jahre : Nat) : Bool := decide (5 ≤ jahre) && decide (jahre ≤ 20)

/-- § 13 Abs 2a: Darf beim Entgeltsbestandteil der Ziffer des § 14 Abs 1 die Änderung des Geldwertes berücksichtigt werden? Genannt
    sind Z 1 bis 3 und 8; zu anderen sagt der Satz nichts.

    @key p13/abs2a -/
def geldwertBeiZeitraum (ziffer : Nat) : Wertung := if ziffer == 1 || ziffer == 2 || ziffer == 3 || ziffer == 8 then .ja else .offen

theorem zeitraum_grenzen :
    deckungszeitraumZulaessig 4 = false ∧ deckungszeitraumZulaessig 5 = true ∧ deckungszeitraumZulaessig 20 = true ∧
    deckungszeitraumZulaessig 21 = false ∧ geldwertBeiZeitraum 3 = .ja ∧ geldwertBeiZeitraum 8 = .ja ∧ geldwertBeiZeitraum 4 = .offen := by decide

/-! ## § 13 Abs 2b: befristeter Eigenmitteleinsatz -/

/-- § 13 Abs 2b: Die Regel steht in `WGG.Umfinanzierung` (dort für § 17b Abs 1 Satz 2): befristet mindestens fünf Jahre, nicht für
    Grundkosten; bei vereinbarter Rückzahlung können Tilgungsraten statt der Abnützung angerechnet werden. Der Satz hält diese Grenzen
    für jede Dauer fest.

    @key p13/abs2b/satz1 p13/abs2b/satz2 -/
theorem eigenmittel13Abs2b_grenze (jahre : Nat) (befristet vereinbart : Bool) :
    (WGG.Umfinanzierung.befristeterEigenmitteleinsatz jahre false = .ja ↔ 5 ≤ jahre) ∧
    WGG.Umfinanzierung.befristeterEigenmitteleinsatz jahre true = .nein ∧
    (WGG.Umfinanzierung.tilgungsratenAnrechenbar befristet vereinbart = .ja ↔ befristet = true ∧ vereinbart = true) := by
  refine ⟨?_, rfl, ?_⟩
  · unfold WGG.Umfinanzierung.befristeterEigenmitteleinsatz
    by_cases h : 5 ≤ jahre <;> simp [h, Wertung.ofBool]
  · cases befristet <;> cases vereinbart <;> decide

/-! ## § 13 Abs 2c und 2d: vom Veräußerer ausbedungener Grundbetrag -/

/-- § 13 Abs 2c: Statt des Verkehrswertes beim Grunderwerb ist ein niedrigerer Betrag anzusetzen, wenn der Veräußerer ihn zur Senkung
    des Entgelts ausbedungen hat, mindestens in Höhe der tatsächlichen Grunderwerbskosten; sonst bleibt es beim Verkehrswert.
    Liegt der ausbedungene Betrag unter den tatsächlichen Kosten, gelten diese (‚mindestens‘). Liegen die tatsächlichen Kosten über
    dem Verkehrswert, gibt es keinen niedrigeren Betrag, der sie erreicht; dazu sagt der Satz nichts (`none`).

    @key p13/abs2c -/
def grundwertNach2c (verkehrswertCent : Nat) (ausbedungenCent : Option Nat) (tatsaechlichCent : Nat) : Option Nat :=
  match ausbedungenCent with
  | some a =>
    if a < verkehrswertCent then (if tatsaechlichCent ≤ verkehrswertCent then some (max a tatsaechlichCent) else none)
    else some verkehrswertCent
  | none => some verkehrswertCent

/-- § 13 Abs 2d: Die Grundsätze des Abs 2c können auch bei Veräußerung (Tausch) an andere gemeinnützige Bauvereinigungen angewendet
    werden; bei anderen Erwerbern sagt der Satz nichts.

    @key p13/abs2d -/
def grundsaetze2cBeiVeraeusserung (erwerberGemeinnuetzig : Bool) : Wertung := if erwerberGemeinnuetzig then .ja else .offen

/-- Ein gerechneter Grundwert liegt nie über dem Verkehrswert und, wenn niedriger ausbedungen, nie unter den tatsächlichen Kosten. -/
theorem grundwert2c_grenzen (v a t g : Nat) (h : grundwertNach2c v (some a) t = some g) : g ≤ v ∧ (a < v → t ≤ g) := by
  unfold grundwertNach2c at h
  by_cases ha : a < v
  · by_cases ht : t ≤ v
    · simp [ha, ht] at h; omega
    · simp [ha, ht] at h
  · simp [ha] at h; omega

theorem grundwert2c_beispiele :
    grundwertNach2c 1000 (some 700) 600 = some 700 ∧ grundwertNach2c 1000 (some 500) 600 = some 600 ∧
    grundwertNach2c 1000 (some 1000) 600 = some 1000 ∧ grundwertNach2c 1000 none 600 = some 1000 ∧
    grundwertNach2c 1000 (some 700) 1000 = some 1000 ∧ grundwertNach2c 1000 (some 700) 1200 = none ∧
    grundwertNach2c 1000 (some 1100) 1200 = some 1000 ∧ grundsaetze2cBeiVeraeusserung true = .ja ∧
    grundsaetze2cBeiVeraeusserung false = .offen := by decide

/-! ## § 13 Abs 3 Satz 3: rückwirkende Regelung -/

/-- § 13 Abs 3 Satz 3: Mit Rückwirkung kann nur die Regelung des Verwaltungskostenbetrags (§ 14 Abs 1 Z 6) ausgestattet werden; für
    andere Regelungen sagt der Satz nichts.

    @key p13/abs3/satz3 -/
def rueckwirkungGenannt (ziffer : Nat) : Wertung := if ziffer == 6 then .ja else .offen

/-! ## § 13 Abs 7: weitere Gegenstände und Baumaßnahmen -/

/-- § 13 Abs 7 Satz 1: Werden nach Abrechnung der gesamten Herstellungskosten weitere Gegenstände errichtet, sind diese als eigene
    wirtschaftliche Einheit zu behandeln; vorher sagt der Satz nichts.

    @key p13/abs7/satz1 -/
def eigeneEinheit (nachAbrechnungErrichtet : Bool) : Wertung := if nachAbrechnungErrichtet then .ja else .offen

/-- § 13 Abs 7 Satz 2: Grundkosten bei Baumaßnahmen: Abgeltungen an die bestehenden Nutzer (Duldung, Verzicht), zusätzliche
    Aufschließungskosten und die angemessenen Kosten baubedingter Leerstände für höchstens 18 Monate.

    @key p13/abs7/satz2 -/
def grundkosten7 (abgeltungCent aufschliessungCent leerstandCentJeMonat leerstandMonate : Nat) : Nat :=
  abgeltungCent + aufschliessungCent + leerstandCentJeMonat * min leerstandMonate 18

/-- § 13 Abs 7 Satz 2: Baukosten sind die Kosten der Baumaßnahmen, vermindert um die Kosten der erkennbaren und absehbaren
    Erhaltungs- und nützlichen Verbesserungsarbeiten, die durch sie ersetzt werden (Maßgabe des § 14 Abs 3a in
    `WGG.EvbErhoehung`). Übersteigen diese die Maßnahmenkosten, bleibt nichts. -/
def baukosten7 (massnahmenCent ersetzteCent : Nat) : Nat := massnahmenCent - ersetzteCent

/-- § 13 Abs 7 Satz 3: Als Grundkosten geleistete Einmalbeträge werden bei den Berechnungen nach § 15c lit a nicht herangezogen; für
    andere Einmalbeträge sagt der Satz nichts.

    @key p13/abs7/satz3 -/
def herangezogenBei15cA (alsGrundkostenGeleistet : Bool) : Wertung := if alsGrundkostenGeleistet then .nein else .offen

theorem verbesserungen7_beispiele :
    grundkosten7 100 50 10 18 = 330 ∧ grundkosten7 100 50 10 19 = 330 ∧ grundkosten7 100 50 10 17 = 320 ∧
    baukosten7 1000 300 = 700 ∧ baukosten7 100 300 = 0 ∧ eigeneEinheit true = .ja ∧ eigeneEinheit false = .offen ∧
    herangezogenBei15cA true = .nein ∧ herangezogenBei15cA false = .offen ∧ rueckwirkungGenannt 6 = .ja ∧ rueckwirkungGenannt 5 = .offen := by
  decide

/-! ## § 13 Abs 8: Erwerb zur Sanierung größeren Umfanges -/

/-- § 13 Abs 8 lit a: Die Erwerbskosten sind Baukosten, soweit sie die erhaltungswürdige Bausubstanz betreffen, sonst Grundkosten:
    (Baukosten, Grundkosten). Die Regel gilt nach dem Einleitungssatz für zur Sanierung erworbene Baulichkeiten (sonst `none`).

    @key p13/abs8/satz1 p13/abs8/lita -/
def erwerbAufteilung (zurSanierungErworben : Bool) (erwerbCent bausubstanzCent : Nat) : Option (Nat × Nat) :=
  if zurSanierungErworben then some (min erwerbCent bausubstanzCent, erwerbCent - min erwerbCent bausubstanzCent) else none

/-- Kostenarten einer Sanierung nach § 13 Abs 8 lit b und c. -/
inductive Sanierungsposten where
  /-- Lit b: Kosten der Sanierung größeren Umfanges (Abs 7, §§ 14a und 14b). -/
  | sanierung
  /-- Lit c: Kosten zur Durchführung von Sanierungskonzepten, etwa aus förderungsvertraglicher Verpflichtung. -/
  | sanierungskonzept
  deriving DecidableEq, Repr

/-- Ziffer des § 13 Abs 2, der die Kosten zugeordnet werden. -/
inductive Kostenart where
  /-- Z 1: Baukosten. -/
  | bau
  /-- Z 3: sonstige Kosten. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 13 Abs 8 lit b und c: Bei zur Sanierung größeren Umfanges erworbenen Baulichkeiten sind Sanierungskosten Baukosten, Kosten
    der Sanierungskonzepte sonstige Kosten; sonst sagt der Absatz nichts (`none`).

    @key p13/abs8/litb p13/abs8/litc -/
def zuordnung8 (zurSanierungErworben : Bool) (posten : Sanierungsposten) : Option Kostenart :=
  if zurSanierungErworben then
    some (match posten with
      | .sanierung => .bau
      | .sanierungskonzept => .sonstige)
  else none

theorem erwerb_vollstaendig (e b : Nat) : erwerbAufteilung true e b = some (min e b, e - min e b) ∧ min e b + (e - min e b) = e := by
  exact ⟨rfl, by omega⟩

theorem sanierung_beispiele :
    erwerbAufteilung true 1000 400 = some (400, 600) ∧ erwerbAufteilung true 1000 2000 = some (1000, 0) ∧
    erwerbAufteilung false 1000 400 = none ∧ zuordnung8 true .sanierung = some .bau ∧
    zuordnung8 true .sanierungskonzept = some .sonstige ∧ zuordnung8 false .sanierung = none := by decide

/-! ## Beispiel -/

example : herstellungskosten ⟨500000, 100000, 20000, 30000, 25000⟩ = 645000 := by decide

/-- Die Geldwertanpassung ist für die Ziffern 1, 2, 3 und 8 genannt, für die übrigen nicht. -/
theorem geldwert_ziffern :
    geldwertBeiZeitraum 0 = .offen ∧ geldwertBeiZeitraum 1 = .ja ∧ geldwertBeiZeitraum 2 = .ja ∧ geldwertBeiZeitraum 3 = .ja ∧
    geldwertBeiZeitraum 4 = .offen ∧ geldwertBeiZeitraum 8 = .ja := by decide

end AustrianLawLean.WGG.Herstellungskosten
