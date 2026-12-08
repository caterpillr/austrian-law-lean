import AustrianLawLean.WerbeAbgG.Abgabe

/-!
# Digitalsteuer: Onlinewerbeleister, Steuergegenstand, Bemessung und Satz (§§ 1 bis 5 DiStG 2020)

Fassung: RIS, geltende Fassung vom 8. Dezember 2026 (Stichtag des Pakets 7. Dezember 2026), CC BY 4.0.
Digitalsteuergesetz 2020 § 1 (`NOR40218640`), § 2 (`NOR40218641`), § 3 (`NOR40218642`), § 4 (`NOR40218643`),
§ 5 (`NOR40224234`); Verordnung zur näheren Regelung der Umsetzung des DiStG 2020 (BGBl. II Nr. 378/2019) § 6
(`NOR40219536`); Werbeabgabegesetz 2000 (siehe `WerbeAbgG.Abgabe`). Eine künftige Fassung ist nicht kundgemacht: Die
Abfragen mit `--datum` 2027-01-01, 2027-07-01, 2028-01-01 und 2029-01-01 liefern für §§ 1, 2, 3 und 5 dieselben Dokumente.

Zitate:
* **§ 1 Abs 1 DiStG 2020:** „Der Digitalsteuer unterliegen Onlinewerbeleistungen, soweit sie von Onlinewerbeleistern im
  Inland gegen Entgelt erbracht werden. Eine Onlinewerbeleistung gilt als im Inland erbracht, wenn sie auf dem Gerät eines
  Nutzers mit inländischer IP-Adresse empfangen wird und sich ihrem Inhalt und ihrer Gestaltung nach (auch) an
  inländische Nutzer richtet.“
* **§ 1 Abs 2 DiStG 2020:** „Als Onlinewerbeleistung gelten Werbeeinschaltungen auf einer digitalen Schnittstelle,
  insbesondere in Form von Bannerwerbung, Suchmaschinenwerbung und vergleichbaren Werbeleistungen. Nicht als
  Onlinewerbeleistung gelten Werbeleistungen, die der Werbeabgabe nach dem Werbeabgabegesetz 2000, BGBl. I Nr. 29,
  unterliegen.“
* **§ 2 Abs 1 DiStG 2020:** „„Onlinewerbeleister“ sind Unternehmen, 1. die Onlinewerbeleistungen gegen Entgelt erbringen
  oder dazu beitragen und 2. innerhalb eines Wirtschaftsjahres a) einen weltweiten Umsatz von zumindest 750 Mio. Euro und
  b) im Inland einen Umsatz von zumindest 25 Mio. Euro aus der Durchführung von Onlinewerbeleistungen erzielen. Ausgaben
  für Vorleistungen nach § 3 Abs. 1 zweiter Satz sind in Umsätze nach lit. b nicht einzurechnen.“ „Maßgeblich ist der
  letzte veröffentlichte Jahresabschluss bzw. Konzernabschluss. Umsätze aufgrund gesetzlicher Verpflichtungen zählen dabei
  nicht zu diesen Umsätzen.“
* **§ 3 DiStG 2020:** „(1) Bemessungsgrundlage der Digitalsteuer ist das Entgelt, das der Onlinewerbeleister von einem
  Auftraggeber erhält. Diese vermindert sich um Ausgaben für Vorleistungen anderer Onlinewerbeleister, die nicht Teil
  seiner multinationalen Unternehmensgruppe sind. (2) Die Steuer beträgt 5% der Bemessungsgrundlage.“
* **§ 4 Abs 1 und 2 DiStG 2020:** „Steuerschuldner ist der Onlinewerbeleister, der Anspruch auf ein Entgelt für die
  Durchführung einer Onlinewerbeleistung im Sinne des § 1 hat. Dies gilt auch, wenn der Onlinewerbeleister nicht Eigentümer
  der digitalen Schnittstelle ist.“ „Der Steueranspruch entsteht mit Ablauf des Monats, in dem die steuerpflichtige
  Leistung erbracht wird.“
* **§ 5 Abs 1 DiStG 2020:** „Der Steuerschuldner hat die Steuer selbst zu berechnen und bis zum 15. des zweitfolgenden
  Monats nach Entstehen des Steueranspruches zu entrichten.“
* **§ 6 Abs 1 der Verordnung BGBl. II Nr. 378/2019:** „Onlinewerbeleister, die weder im Inland noch in einem Mitgliedstaat
  der Europäischen Union oder einem sonstigen Vertragsstaat des Abkommens über den Europäischen Wirtschaftsraum Sitz,
  Geschäftsleitung oder Betriebsstätte haben, sind verpflichtet, zeitgerecht vor der Abgabe der ersten Jahressteuererklärung,
  einen Fiskalvertreter nach Abs. 4 zu beauftragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "DiStG 2020 §1"`, `"DigitalsteuerG 2020 §1"` und `"DigitalsteuerG 2020 §2"` bei VwGH und
VfGH sowie die Suchworte „Digitalsteuer“ bei VwGH, VfGH und BVwG: Es gibt keine Rechtssätze und keine Entscheidung des VwGH oder
des VfGH zur Digitalsteuer (ein Beschluss des BVwG betrifft eine Auskunftsfrage nach dem Auskunftspflichtgesetz). Die
Auslegungsfragen unten sind daher ungeklärt und als Lesart oder Annahme gekennzeichnet.

## Befunde

* **Beide Schwellen müssen erreicht sein (`schwellen_beide`):** Ein Unternehmen ist nur Onlinewerbeleister, wenn
  der weltweite Umsatz mindestens 750 Mio. Euro und der inländische Onlinewerbeumsatz mindestens 25 Mio. Euro
  beträgt; ein Konzern mit 100 Mrd. Euro weltweit, aber 24,99 Mio. Euro im Inland zahlt keine Digitalsteuer, auch nicht
  für den einzelnen Auftrag (`unter_schwelle_keine_steuer`).
* **Nie Werbeabgabe und Digitalsteuer für dieselbe Leistung (`nie_beide`):** Was der Werbeabgabe unterliegt, ist nach § 1
  Abs 2 Satz 2 keine Onlinewerbeleistung; `WerbeAbgG.Abgabe.steuerbar` und `onlinewerbeleistung` schließen einander aus.
* **Vorleistungen anderer mindern die Steuer, nicht unter null (`vorleistung_senkt_steuer`):** Die Bemessungsgrundlage ist
  das Entgelt abzüglich der Vorleistungen anderer Onlinewerbeleister, die nicht zur Gruppe gehören; die Steuer wird
  nie höher, wenn die Vorleistungen steigen.
* **Lesart zur Schwelle von 25 Mio. Euro (`schwelle_netto`, `schwelle_brutto_anders`):** Das Gesetz sagt, Ausgaben für
  Vorleistungen „sind in Umsätze nach lit. b nicht einzurechnen“. Das Modell zieht die Vorleistungen vom inländischen
  Onlinewerbeumsatz ab, bevor es die Schwelle prüft. Mit Abzug ist die Schwelle nie leichter zu erreichen als ohne
  (`schwelle_netto`); wer sie nicht abzieht (Gegenlesart: die Ausgaben mindern den Umsatz nicht), kommt in manchen Fällen zu einem
  anderen Ergebnis (`schwelle_brutto_anders`: 26 Mio. Euro Inlandsumsatz, 2 Mio. Euro Vorleistungen). Rechtsprechung dazu gibt es nicht.

**Annahmen:** Beträge in Cent. Weltumsatz und inländischer Umsatz sind die schon um Umsätze aus gesetzlichen
Verpflichtungen bereinigten Werte; der Jahresabschluss des Vorjahres (der „letzte veröffentlichte“) ist der der Eingabe. Die
Steuer wird je Auftrag auf volle Cent kaufmännisch gerundet (§ 204 Abs 2 BAO analog, wie `WerbeAbgG.Abgabe.rundeKaufm`).
Ein negativer Wert nach Abzug der Vorleistungen (Vorleistungen höher als Entgelt) wird als null angesetzt (Annahme; das
Gesetz regelt es nicht).

## Nicht modelliert

* Die Zusammenfassung zu einer „multinationalen Unternehmensgruppe“ (§ 2 Verrechnungspreisdokumentationsgesetz), die
  Ermittlung des Umsatzes der Gruppe, „zumindest 750 Mio. Euro“ im Wirtschaftsjahr, das nicht Kalenderjahr sein muss,
  der Begriff „dazu beitragen“ (§ 2 Abs 1 Z 1), die Geolokalisierung (§ 2 Abs 4, § 6), die Verordnungsermächtigung
  für vergleichbare Leistungen (§ 1 Abs 3), das Entstehen und die Fälligkeit (§ 4 Abs 2, § 5 Abs 1), die Berichtigung bei
  nachträglicher Entgeltänderung (§ 4 Abs 3), die Jahressteuererklärung (§ 5 Abs 3), das Finanzamt für Großbetriebe (§ 5 Abs 4),
  die Pflichten nach der Umsetzungsverordnung (FinanzOnline, Onlineverfahren, Fiskalvertreter nach § 6 der Verordnung).
* Was eine „digitale Schnittstelle“ und eine „Werbeeinschaltung“ ist, sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.DigiStG.Steuer

open AustrianLawLean.WerbeAbgG.Abgabe

/-- § 204 Abs 2 BAO analog: Die Rundung der Steuer auf volle Cent ist `WerbeAbgG.Abgabe.rundeKaufm` (kaufmännisch). -/
def rundeSteuer (z n : Nat) : Nat := WerbeAbgG.Abgabe.rundeKaufm z n

/-- § 2 Abs 1 Z 2 lit a: 750 Mio. Euro, in Cent. -/
def schwelleWelt : Nat := 75000000000

/-- § 2 Abs 1 Z 2 lit b: 25 Mio. Euro, in Cent. -/
def schwelleInland : Nat := 2500000000

/-- Die Angaben eines Unternehmens für § 2 Abs 1 (alles Eingaben, keine Voreinstellungen). -/
structure Unternehmen where
  /-- § 2 Abs 1 Z 1: Das Unternehmen erbringt Onlinewerbeleistungen gegen Entgelt oder trägt dazu bei. -/
  erbringtOnlinewerbung : Bool
  /-- § 2 Abs 1 Z 2 lit a: weltweiter Umsatz (bei Konzernzugehörigkeit der Gruppe) in Cent, bereinigt um Umsätze aus
      gesetzlichen Verpflichtungen. -/
  weltumsatz : Nat
  /-- § 2 Abs 1 Z 2 lit b: Umsatz im Inland aus der Durchführung von Onlinewerbeleistungen in Cent, bereinigt um
      Umsätze aus gesetzlichen Verpflichtungen, vor Abzug der Vorleistungen. -/
  inlandsumsatz : Nat
  /-- § 2 Abs 1 letzter Satz zu lit b mit § 3 Abs 1 Satz 2: Ausgaben für Vorleistungen anderer Onlinewerbeleister
      außerhalb der Gruppe, in Cent. -/
  vorleistungen : Nat
  deriving DecidableEq, Repr

/-- § 2 Abs 1 Z 2 lit b in der **Lesart des Abzugs**: der Inlandsumsatz nach Abzug der Vorleistungen. -/
def inlandsumsatzNetto (u : Unternehmen) : Nat := u.inlandsumsatz - u.vorleistungen

/-- § 2 Abs 1: Onlinewerbeleister ist, wer Onlinewerbeleistungen erbringt und beide Schwellen („zumindest“, also `≤`)
    erreicht: weltweit 750 Mio. Euro und im Inland (nach Abzug der Vorleistungen) 25 Mio. Euro. -/
def onlinewerbeleister (u : Unternehmen) : Bool :=
  u.erbringtOnlinewerbung && decide (schwelleWelt ≤ u.weltumsatz) && decide (schwelleInland ≤ inlandsumsatzNetto u)

/-- Der gegenteilige Ansatz: Die Vorleistungen werden bei der Schwelle nicht abgezogen (Gegenlesart, siehe Dateikopf). -/
def onlinewerbeleisterBrutto (u : Unternehmen) : Bool :=
  u.erbringtOnlinewerbung && decide (schwelleWelt ≤ u.weltumsatz) && decide (schwelleInland ≤ u.inlandsumsatz)

/-- Die Angaben zu einem einzelnen Auftrag (§ 1, § 3). -/
structure Auftrag where
  /-- § 1 Abs 2 Satz 1: Werbeeinschaltung auf einer digitalen Schnittstelle (Banner, Suchmaschine, vergleichbar). -/
  digitaleSchnittstelle : Bool
  /-- § 1 Abs 2 Satz 2: die Leistung als Werbeleistung nach dem Werbeabgabegesetz geprüft (`none`: nicht in Betracht). -/
  alsWerbeleistung : Option WerbeAbgG.Abgabe.Leistung
  /-- § 1 Abs 1: gegen Entgelt erbracht. -/
  entgeltlich : Bool
  /-- § 1 Abs 1 Satz 2: Empfang auf einem Gerät mit inländischer IP-Adresse (oder gleichgestellte Geolokalisierung, § 2 Abs 4). -/
  ipInland : Bool
  /-- § 1 Abs 1 Satz 2: Die Werbung richtet sich nach Inhalt und Gestaltung (auch) an inländische Nutzer. -/
  richtetSichAnInland : Bool
  /-- § 3 Abs 1 Satz 1: das vom Auftraggeber erhaltene Entgelt, in Cent. -/
  entgelt : Nat
  /-- § 3 Abs 1 Satz 2: Ausgaben für Vorleistungen anderer Onlinewerbeleister außerhalb der Gruppe, in Cent. -/
  vorleistungen : Nat
  deriving DecidableEq, Repr

/-- § 1 Abs 2 Satz 2: Der Auftrag unterliegt der Werbeabgabe (nach `WerbeAbgG.Abgabe.steuerbar`). -/
def unterliegtWerbeabgabe (a : Auftrag) : Bool :=
  match a.alsWerbeleistung with
  | some l => WerbeAbgG.Abgabe.steuerbar l
  | none => false

/-- § 1 Abs 2: Der Auftrag ist eine Onlinewerbeleistung (digitale Schnittstelle, nicht der Werbeabgabe unterliegend). -/
def onlinewerbeleistung (a : Auftrag) : Bool := a.digitaleSchnittstelle && !unterliegtWerbeabgabe a

/-- § 1 Abs 1 Satz 2: gilt als im Inland erbracht (inländische IP-Adresse und auch an inländische Nutzer gerichtet). -/
def imInland (a : Auftrag) : Bool := a.ipInland && a.richtetSichAnInland

/-- Warum ein Auftrag nicht der Digitalsteuer unterliegt. -/
inductive NichtSteuerbar where
  /-- Keine Onlinewerbeleistung (keine digitale Schnittstelle). -/
  | keineOnlinewerbeleistung
  /-- § 1 Abs 2 Satz 2: unterliegt der Werbeabgabe. -/
  | werbeabgabe
  /-- § 1 Abs 1: nicht gegen Entgelt. -/
  | unentgeltlich
  /-- § 1 Abs 1 Satz 2: nicht im Inland erbracht. -/
  | nichtImInland
  /-- § 2 Abs 1: Das Unternehmen ist kein Onlinewerbeleister (Schwellen nicht erreicht oder keine Onlinewerbung). -/
  | keinOnlinewerbeleister
  deriving DecidableEq, Repr

/-- Ausgang: Die Steuer in Cent oder der Grund der Nichtsteuerbarkeit. Null Euro Steuer (etwa bei Vorleistungen
    in Höhe des Entgelts) ist `steuer 0`, nicht „nicht steuerbar“. -/
inductive Ergebnis where
  | steuer (cent : Nat)
  | nichtSteuerbar (grund : NichtSteuerbar)
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Bemessungsgrundlage: Entgelt abzüglich der Vorleistungen (nicht unter null, Annahme). -/
def bemessungsgrundlage (a : Auftrag) : Nat := a.entgelt - a.vorleistungen

/-- § 3 Abs 2: 5 % der Bemessungsgrundlage, auf volle Cent kaufmännisch gerundet. -/
def steuerBetrag (grundlage : Nat) : Nat := rundeSteuer (5 * grundlage) 100

/-- § 1, § 2 Abs 1, § 3: die Digitalsteuer eines Auftrags eines Unternehmens. Zuerst der Steuergegenstand (§ 1), dann
    ob das Unternehmen Onlinewerbeleister ist (§ 2), dann die Steuer (§ 3). -/
def ergebnis (u : Unternehmen) (a : Auftrag) : Ergebnis :=
  if !a.digitaleSchnittstelle then .nichtSteuerbar .keineOnlinewerbeleistung
  else if unterliegtWerbeabgabe a then .nichtSteuerbar .werbeabgabe
  else if !a.entgeltlich then .nichtSteuerbar .unentgeltlich
  else if !imInland a then .nichtSteuerbar .nichtImInland
  else if !onlinewerbeleister u then .nichtSteuerbar .keinOnlinewerbeleister
  else .steuer (steuerBetrag (bemessungsgrundlage a))

/-! ## Beispiele -/

/-- Ein Konzern (erfundene Zahlen): 12 Mrd. Euro weltweit, 40 Mio. Euro Onlinewerbeumsatz im Inland, davon 5 Mio. Euro
    Vorleistungen anderer. -/
def konzern : Unternehmen := ⟨true, 1200000000000, 4000000000, 500000000⟩

/-- Ein Auftrag mit 2 000 000 Euro Entgelt und 300 000 Euro Vorleistungen anderer. -/
def banner : Auftrag := ⟨true, none, true, true, true, 200000000, 30000000⟩

/-- Steuer: 5 % von 1 700 000 Euro = 85 000 Euro. -/
example : ergebnis konzern banner = .steuer 8500000 := by decide

/-- Jeder Ausgang: keine digitale Schnittstelle, Werbeabgabe, unentgeltlich, nicht im Inland, nicht Onlinewerbeleister. -/
example :
    ergebnis konzern { banner with digitaleSchnittstelle := false } = .nichtSteuerbar .keineOnlinewerbeleistung ∧
    ergebnis konzern { banner with alsWerbeleistung := some ⟨.druckwerk, true, true, false, false, false, false⟩ }
      = .nichtSteuerbar .werbeabgabe ∧
    ergebnis konzern { banner with entgeltlich := false } = .nichtSteuerbar .unentgeltlich ∧
    ergebnis konzern { banner with ipInland := false } = .nichtSteuerbar .nichtImInland ∧
    ergebnis konzern { banner with richtetSichAnInland := false } = .nichtSteuerbar .nichtImInland ∧
    ergebnis { konzern with weltumsatz := 74999999999 } banner = .nichtSteuerbar .keinOnlinewerbeleister := by
  decide

/-- Schwelle im Inland: 25 Mio. Euro nach Abzug (genau 25 Mio. Euro reichen, „zumindest“); 24 999 999,99 Euro nicht. -/
example :
    onlinewerbeleister { konzern with inlandsumsatz := 3000000000, vorleistungen := 500000000 } = true ∧
    onlinewerbeleister { konzern with inlandsumsatz := 2999999999, vorleistungen := 500000000 } = false := by
  decide

/-! ## Sätze -/

/-- Befund: Onlinewerbeleister ist nur, wer beide Schwellen erreicht: weltweit mindestens 750 Mio. Euro und im
    Inland (nach Abzug der Vorleistungen) mindestens 25 Mio. Euro Onlinewerbeumsatz. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem schwellen_beide (u : Unternehmen) (h : onlinewerbeleister u = true) :
    schwelleWelt ≤ u.weltumsatz ∧ schwelleInland ≤ inlandsumsatzNetto u := by
  unfold onlinewerbeleister at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.2, h.2⟩

/-- Befund: Wer Digitalsteuer zahlt, ist Onlinewerbeleister: Unter einer der beiden Schwellen ergibt kein Auftrag eine Steuer,
    wie hoch Entgelt und Vorleistungen auch sind. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem unter_schwelle_keine_steuer (u : Unternehmen) (a : Auftrag) (cent : Nat)
    (h : ergebnis u a = .steuer cent) : onlinewerbeleister u = true := by
  by_cases c5 : onlinewerbeleister u = true
  · exact c5
  · exfalso
    unfold ergebnis at h
    by_cases c1 : a.digitaleSchnittstelle = true <;> by_cases c2 : unterliegtWerbeabgabe a = true <;>
    by_cases c3 : a.entgeltlich = true <;> by_cases c4 : imInland a = true <;> simp [c1, c2, c3, c4, c5] at h

/-- Befund: Nie Werbeabgabe und Digitalsteuer für dieselbe Leistung. Unterliegt der Auftrag der Werbeabgabe, ist er keine
    Onlinewerbeleistung und die Digitalsteuer beträgt nichts, weil er nicht steuerbar ist. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem nie_beide (u : Unternehmen) (a : Auftrag) (h : unterliegtWerbeabgabe a = true) :
    onlinewerbeleistung a = false ∧ ∀ cent, ergebnis u a ≠ .steuer cent := by
  refine ⟨by simp [onlinewerbeleistung, h], ?_⟩
  intro cent hc
  unfold ergebnis at hc
  by_cases c1 : a.digitaleSchnittstelle = true <;> simp [c1, h] at hc

/-- Befund: Steigen die Vorleistungen anderer Onlinewerbeleister, wird die Digitalsteuer des Auftrags nie höher
    (und nie negativ, sie bleibt eine natürliche Zahl). -/
theorem vorleistung_senkt_steuer (a : Auftrag) {v1 v2 : Nat} (h : v1 ≤ v2) :
    steuerBetrag (bemessungsgrundlage { a with vorleistungen := v2 })
      ≤ steuerBetrag (bemessungsgrundlage { a with vorleistungen := v1 }) := by
  unfold steuerBetrag rundeSteuer WerbeAbgG.Abgabe.rundeKaufm bemessungsgrundlage
  exact Nat.div_le_div_right (by simp only; omega)

/-- Befund: Je höher das Entgelt, desto höher oder gleich die Digitalsteuer des Auftrags. -/
theorem steuer_monoton_entgelt (a : Auftrag) {e1 e2 : Nat} (h : e1 ≤ e2) :
    steuerBetrag (bemessungsgrundlage { a with entgelt := e1 })
      ≤ steuerBetrag (bemessungsgrundlage { a with entgelt := e2 }) := by
  unfold steuerBetrag rundeSteuer WerbeAbgG.Abgabe.rundeKaufm bemessungsgrundlage
  exact Nat.div_le_div_right (by simp only; omega)

/-- Befund (Lesart): Zieht man die Vorleistungen nicht ab, kann ein Unternehmen Onlinewerbeleister sein, das es mit
    Abzug nicht ist: 26 Mio. Euro Inlandsumsatz, davon 2 Mio. Euro Vorleistungen anderer, sind im Abzug 24 Mio. Euro,
    also unter der Schwelle. -/
theorem schwelle_brutto_anders :
    onlinewerbeleisterBrutto ⟨true, 1200000000000, 2600000000, 200000000⟩ = true ∧
    onlinewerbeleister ⟨true, 1200000000000, 2600000000, 200000000⟩ = false := by
  decide

/-- Befund: Mit Abzug ist die Schwelle nie leichter zu erreichen als ohne: Wer mit Abzug Onlinewerbeleister ist, ist es
    auch ohne. -/
theorem schwelle_netto (u : Unternehmen) (h : onlinewerbeleister u = true) : onlinewerbeleisterBrutto u = true := by
  unfold onlinewerbeleister onlinewerbeleisterBrutto inlandsumsatzNetto at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨⟨h.1.1, h.1.2⟩, by omega⟩

end AustrianLawLean.DigiStG.Steuer
