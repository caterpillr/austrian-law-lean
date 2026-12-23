import AustrianLawLean.KSVFG.Anspruch

/-!
# Künstler-Sozialversicherungsfonds: Höhe, Ruhen und Rückzahlung des Beitragszuschusses (§§ 18, 22a, 23 KSVFG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Künstler-Sozialversicherungsfondsgesetz (K-SVFG), BGBl. I
Nr. 131/2000. Dokumentnummern: § 18 `NOR40255002` (ab 1. 1. 2024), § 21 `NOR40220747`, § 22a `NOR40220749` (ab 1. 1. 2020), § 23
`NOR40168065` (ab 14. 1. 2015). Verordnung über die Anpassung des Beitragszuschusses, BGBl. II Nr. 446/2012 (Gesetzesnummer
20008136), § 1 `NOR40199562`, § 2 `NOR40199563`.

Zitate:
* **§ 18 Abs 1 K-SVFG:** „Der Beitragszuschuss beträgt 1 722 Euro jährlich.“
* **§ 18 Abs 2 K-SVFG:** „Die Bundesministerin bzw. der Bundesminister für Kunst, Kultur, öffentlichen Dienst und Sport
  hat durch Verordnung den Betrag gemäß Abs. 1 mit Wirksamkeit des jeweils nächstfolgenden Kalenderjahres anzupassen, soweit dies
  für eine ausgeglichene Bilanzierung des Fonds erforderlich oder möglich ist.“
* **§ 18 Abs 3 K-SVFG:** „Besteht ein Anspruch auf Beitragszuschuss nicht während eines vollen Kalenderjahres, so gebührt der
  Betrag gemäß Abs. 1 und 2 nur in aliquoter Höhe.“
* **§ 18 Abs 4 K-SVFG:** „Der Beitragszuschuss gebührt unter Beachtung der Bestimmungen gemäß Abs. 1 bis 3 maximal nur in der
  Höhe, in der die Künstlerin/der Künstler wie folgt Beiträge zur Pflichtversicherung zu leisten hat: 1. zur
  Pensionsversicherung, 2. zur Krankenversicherung, soweit der Zuschuss für Beiträge gemäß Z 1 nicht ausgeschöpft wurde und
  3. zur Unfallversicherung, soweit der Zuschuss für Beiträge gemäß Z 1 und 2 nicht ausgeschöpft wurde.“
* **§ 1 der Verordnung BGBl. II Nr. 446/2012:** „Der Beitragszuschuss gemäß § 18 Abs. 1 Künstler-Sozialversicherungsfondsgesetz
  beträgt € 1.896“ (weiter im Text: ‚,-- jährlich.‘). **§ 2:** „(1) Diese Verordnung tritt mit 1. Jänner 2013 in Kraft. (2) § 1 in der Fassung der
  Verordnung BGBl. II Nr. 372/2017 tritt mit 1. Jänner 2018 in Kraft.“
* **§ 22a Abs 6 K-SVFG:** „Für volle Kalendermonate des Ruhens der selbständigen künstlerischen Erwerbstätigkeit besteht kein
  Anspruch auf Beitragszuschuss.“
* **§ 23 Abs 1 K-SVFG (Satz 1 und 3):** „Beitragszuschüsse, die über die Anspruchsberechtigung hinaus oder für Zeiträume nach
  Wegfall des Anspruchs vom Fonds an die Sozialversicherungsanstalt geleistet wurden, sind vom Betroffenen dem Fonds innerhalb
  eines Monats nach Aufforderung rückzuzahlen. […] Ist der Anspruch auf Beitragszuschuss erloschen, da die Obergrenze der
  Einkünfte (§ 17 Abs. 1 Z 4 in Verbindung mit Abs. 6) überschritten oder die Untergrenze der Einkünfte oder Einnahmen (§ 17 Abs. 1
  Z 2 in Verbindung mit Abs. 5, 7 und 9) unterschritten wurde, so besteht die Rückzahlungsverpflichtung nur in der Höhe des
  Betrages, in dem die Obergrenze überschritten oder die Untergrenze unterschritten wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Wie in `KSVFG.Anspruch`: Die Abfragen im RIS am 13. 12. 2026 (VwGH, Justiz, BVwG, VfGH; Norm KSVFG und der volle Gesetzestitel) ergaben 0 Treffer; das heißt „nicht gefunden“. Alles unten ist Wortlaut oder Lesart.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **Der Zuschuss beträgt im Gesetz 1 722, nach der Verordnung 1 896 Euro (`grundbetrag`, `jahresbetrag`):** Das Gesetz nennt den
  Grundbetrag; die Verordnung BGBl. II Nr. 446/2012 in der Fassung BGBl. II Nr. 372/2017 setzt seit 1. Jänner 2018 den Betrag
  1 896 Euro. Von 2014 bis 2017 galten 1 722 Euro (Verordnung in der Stammfassung, `NOR40145285`). Eine spätere Verordnung steht im RIS nicht (die Abfrage der Gesetzesnummer 20008136 liefert nur diese);
  das Modell nimmt 1 896 Euro als geltenden Wert 2026 (Lesart: keine neuere Verordnung gefunden).
* **Der Zuschuss ist nie höher als die Beiträge, und die Pensionsversicherung geht vor (`summe_verteilung`, `pv_vorrang`, ausgewiesen):**
  Die ersten Euro des Zuschusses decken die Pensionsversicherung, der Rest die Krankenversicherung und zuletzt die
  Unfallversicherung; zusammen höchstens so viel wie der Zuschussbetrag und so viel wie alle Beiträge. Beispiel: 1 896 Euro
  Zuschuss bei 1 500 Euro Pensionsversicherung und 600 Euro Krankenversicherung: 1 500 plus 396 Euro (`verteilung_beispiel_ksvfg`).
* **Aliquote Kürzung je Monat (`aliquot_monate`):** Für ein halbes Jahr gebühren 948 Euro; für volle Monate des Ruhens gebührt
  nichts (§ 22a Abs 6): zwölf Monate Anspruch, drei Monate Ruhen ergeben 1 422 Euro (`ruhen_beispiel`).
* **Rückzahlung höchstens in Höhe der Überschreitung (`rueckzahlung_obergrenze_le`, ausgewiesen):** Wer die Obergrenze um 500 Euro
  überschreitet, zahlt 500 Euro zurück, nicht den ganzen Zuschuss; bei genau der Obergrenze ist nichts zurückzuzahlen
  (`rueckzahlung_obergrenze_genau`).

**Annahmen:** (1) Beträge in Cent. (2) Lesart zu Abs 3: „aliquot“ heißt je volles Kalendermonat ein Zwölftel, ohne Rundung
(1 896 Euro durch zwölf ergibt 158 Euro, es bleibt kein Rest, `monatsbetrag`). (3) Lesart zu § 23 Abs 1 Satz 3: Die Rückzahlung
ist die Überschreitung der Obergrenze oder die Unterschreitung der Untergrenze, begrenzt durch den geleisteten Zuschuss (der
Zuschuss selbst ist die Höchstgrenze, weil Satz 1 nur Zuschüsse erfasst, die „über die Anspruchsberechtigung hinaus“ geleistet
wurden). (4) Die Beiträge zur Pflichtversicherung (Pensionsversicherung, Krankenversicherung, Unfallversicherung) sind
Eingabe; ihre Berechnung steht in `GSVG.Beitrag` und `ASVG.Unfallversicherungsbeitrag`.

## Nicht modelliert

* Die Berechnung des Zuschusses nach Tagen (das Gesetz sagt nur „aliquot“), Stundung, Ratenzahlung, Verzicht und Einstellung der
  Einziehung (§ 23 Abs 3 bis 5, Ermessen), die Fälligkeit „innerhalb eines Monats nach Aufforderung“, Aufrechnung (§ 23 Abs 6).
* Die Rechtslage vor 2014 (`KSVFG.Anspruch.regime`; 2014 bis 2017 gilt 1 722 Euro nach der Verordnung in ihrer Stammfassung), Vorläufigkeit der Beiträge nach § 25a GSVG.
* Die Auszahlung (§ 21: unmittelbar an die Sozialversicherungsanstalt der Selbständigen, Vorschreibung der um den Zuschuss
  verringerten Beiträge), das Abtretungs- und Verpfändungsverbot (§ 21 Abs 4).
* Die Meldung des Ruhens im Einzelnen (§ 22a Abs 1 bis 5: Wirksamkeit mit Ablauf des Kalendermonats, keine Rückwirkung,
  Wiederaufnahme); das Modell nimmt die Zahl der vollen Ruhensmonate als Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 22a Abs 6 und 23 K-SVFG mit Verordnung BGBl. II Nr. 446/2012 | `summe_verteilung`, `spaetere_nur_rest`, `rueckzahlung_obergrenze_le`

namespace AustrianLawLean.KSVFG.Zuschuss

/-- § 18 Abs 1: Der Beitragszuschuss beträgt 1 722 Euro jährlich (Grundbetrag des Gesetzes, in Cent). -/
def grundbetrag : Nat := 172200

/-- § 18 Abs 2 mit § 1 der Verordnung BGBl. II Nr. 446/2012 in der Fassung BGBl. II Nr. 372/2017, in Kraft seit 1. Jänner 2018:
    der geltende Jahresbetrag 1 896 Euro in Cent (Lesart: keine spätere Verordnung gefunden). Welcher Betrag für ein Jahr gilt, sagt `jahresbetragIm`. -/
def jahresbetrag : Nat := 189600

/-- Der Jahresbetrag, der für das Kalenderjahr gilt (`KSVFG.Anspruch.regime`): 1 722 Euro 2014 bis 2017, 1 896 Euro ab 2018; `none` vor 2014. -/
def jahresbetragIm (jahr : Nat) : Option Nat := (Anspruch.regimeJahr jahr).map (·.jahresbetrag)

/-- Grenzen: 2013 keine Antwort, 2017 noch 1 722 Euro, 2018 1 896 Euro. -/
theorem jahresbetrag_grenzen :
    jahresbetragIm 2013 = none ∧ jahresbetragIm 2014 = some 172200 ∧ jahresbetragIm 2017 = some 172200 ∧
    jahresbetragIm 2018 = some jahresbetrag := by
  decide

/-- § 18 Abs 3 (Lesart): der anteilige Betrag für `monate` volle Kalendermonate mit Anspruch, ein Zwölftel je Monat. -/
def aliquot (betrag monate : Nat) : Nat := betrag * monate / 12

/-- § 18 Abs 3 mit § 22a Abs 6: Monate, für die der Zuschuss gebührt, sind die Monate mit Anspruch ohne die vollen Kalendermonate
    des Ruhens der künstlerischen Erwerbstätigkeit. -/
def zuschussMonate (monateAnspruch monateRuhen : Nat) : Nat := monateAnspruch - monateRuhen

/-- § 18 Abs 1 bis 3 mit § 22a Abs 6: der Zuschussbetrag für das Kalenderjahr `jahr` vor der Deckelung nach Abs 4 (aliquot, ohne Monate des Ruhens);
    `none` vor 2014 und bei mehr als zwölf Anspruchsmonaten. -/
def betrag (jahr monateAnspruch monateRuhen : Nat) : Option Nat :=
  if 12 < monateAnspruch then none
  else (jahresbetragIm jahr).map fun b => aliquot b (zuschussMonate monateAnspruch monateRuhen)

/-- Die Aufteilung des Zuschusses auf die Versicherungszweige nach § 18 Abs 4 Z 1 bis 3. -/
structure Verteilung where
  /-- Anteil für die Pensionsversicherung (Z 1). -/
  pv : Nat
  /-- Anteil für die Krankenversicherung (Z 2). -/
  kv : Nat
  /-- Anteil für die Unfallversicherung (Z 3). -/
  uv : Nat
  deriving DecidableEq, Repr

/-- Die Summe der Anteile: der tatsächlich gebührende Zuschuss. -/
def Verteilung.summe (v : Verteilung) : Nat := v.pv + v.kv + v.uv

/-- § 18 Abs 4: Der Zuschuss gebührt nur in der Höhe der Beiträge, zuerst zur Pensionsversicherung, dann zur
    Krankenversicherung, soweit er nicht ausgeschöpft ist, zuletzt zur Unfallversicherung. -/
def verteile (zuschuss pv kv uv : Nat) : Verteilung :=
  let p := min zuschuss pv
  let k := min (zuschuss - p) kv
  let u := min (zuschuss - p - k) uv
  ⟨p, k, u⟩

/-- Der Monatsbetrag: 1 896 Euro durch zwölf ergibt ohne Rest 158 Euro (Annahme 2); ausgewiesen. -/
theorem monatsbetrag : jahresbetrag = 12 * 15800 := by decide

/-- § 18 Abs 4: Die Summe der Anteile ist das Kleinere aus dem Zuschuss und allen Beiträgen: nie mehr als der Zuschussbetrag und
    nie mehr als die Beiträge zu allen drei Versicherungen. -/
theorem summe_verteilung (zuschuss pv kv uv : Nat) :
    (verteile zuschuss pv kv uv).summe = min zuschuss (pv + kv + uv) := by
  unfold verteile Verteilung.summe
  simp only []
  omega

/-- § 18 Abs 4 Z 1: Die Pensionsversicherung geht vor: Ihr Anteil ist das Kleinere aus dem Zuschuss und den Beiträgen zur
    Pensionsversicherung, gleich wie hoch die übrigen Beiträge sind. Ausgewiesen: folgt aus der Definition von `verteile`. -/
theorem pv_vorrang (zuschuss pv kv uv : Nat) : (verteile zuschuss pv kv uv).pv = min zuschuss pv := by
  rfl

/-- § 18 Abs 4: Kein Anteil übersteigt die Beiträge des jeweiligen Zweigs. -/
theorem anteile_le (zuschuss pv kv uv : Nat) :
    (verteile zuschuss pv kv uv).pv ≤ pv ∧ (verteile zuschuss pv kv uv).kv ≤ kv ∧
      (verteile zuschuss pv kv uv).uv ≤ uv := by
  unfold verteile
  simp only []
  omega

/-- § 18 Abs 4 Z 2 und 3: Ein späterer Zweig erhält nur, was bei den früheren nicht ausgeschöpft wurde: Deckt der Zuschuss die
    Pensionsversicherung nicht, bleibt für die Kranken- und die Unfallversicherung nichts. -/
theorem spaetere_nur_rest (zuschuss pv kv uv : Nat) (h : zuschuss ≤ pv) :
    (verteile zuschuss pv kv uv).kv = 0 ∧ (verteile zuschuss pv kv uv).uv = 0 := by
  unfold verteile
  simp only []
  omega

/-- 1 896 Euro Zuschuss bei 1 500 Euro Pensionsversicherung und 600 Euro Krankenversicherung ohne Unfallversicherung: 1 500
    Euro Pensionsversicherung, 396 Euro Krankenversicherung, nichts Unfallversicherung (Summe 1 896 Euro). Bei nur 1 500 Euro
    Beiträgen insgesamt gebührt nur 1 500 Euro, bei 1 000 Euro Pensionsversicherung (ohne weitere Beiträge) 1 000 Euro. -/
theorem verteilung_beispiel_ksvfg :
    verteile jahresbetrag 150000 60000 0 = ⟨150000, 39600, 0⟩ ∧
    (verteile jahresbetrag 150000 0 0).summe = 150000 ∧
    (verteile jahresbetrag 100000 0 0).summe = 100000 := by
  decide

/-- Alle drei Zweige werden erreicht: Der Zuschuss deckt Pensions-, Kranken- und teilweise Unfallversicherung
    (1 896 Euro bei 1 000, 500 und 1 000 Euro Beiträgen: 1 000, 500 und 396 Euro). -/
theorem verteilung_drei_zweige :
    verteile jahresbetrag 100000 50000 100000 = ⟨100000, 50000, 39600⟩ := by
  decide

/-- § 18 Abs 3: Ein volles Jahr ergibt 1 896 Euro, ein halbes Jahr 948 Euro, ein Monat 158 Euro. -/
theorem aliquot_monate :
    aliquot jahresbetrag 12 = 189600 ∧ aliquot jahresbetrag 6 = 94800 ∧ aliquot jahresbetrag 1 = 15800 := by
  decide

/-- § 18 Abs 3 und § 22a Abs 6: Zwölf Monate Anspruch, drei Monate Ruhen: 2026 1 422 Euro (neun Zwölftel), 2017 1 291,50 Euro; mehr als zwölf Monate
    und 2013 ergeben keine Antwort. -/
theorem ruhen_beispiel :
    betrag 2026 12 3 = some 142200 ∧ betrag 2017 12 3 = some 129150 ∧ betrag 2026 13 0 = none ∧ betrag 2013 12 0 = none := by
  decide

/-- Mehr Monate des Ruhens erhöhen den Zuschuss nie (Monotonie in den Ruhensmonaten, `Nat`-Subtraktion: ab mehr Ruhensmonaten
    als Anspruchsmonaten gebührt nichts). -/
theorem betrag_ruhen_mono (jahr m r r' x y : Nat) (h : r ≤ r') (hx : betrag jahr m r' = some x) (hy : betrag jahr m r = some y) : x ≤ y := by
  unfold betrag at hx hy
  split at hx
  · cases hx
  · next hm =>
      rw [ite_eq_right hm] at hy
      cases hj : jahresbetragIm jahr with
      | none => rw [hj] at hx; cases hx
      | some b =>
        rw [hj] at hx hy
        simp only [Option.map_some, Option.some.injEq] at hx hy
        subst hx; subst hy
        unfold aliquot zuschussMonate
        exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))

/-- Der aliquote Zuschuss übersteigt nie den Jahresbetrag, solange höchstens zwölf Monate eingegeben werden (`m ≤ 12`); die
    Definition `aliquot` begrenzt die Monate nicht selbst (mit 13 Monaten ergäbe sie mehr als den Jahresbetrag), `betrag` gibt dafür nichts zurück. -/
theorem aliquot_le_jahresbetrag (m : Nat) (h : m ≤ 12) : aliquot jahresbetrag m ≤ jahresbetrag := by
  unfold aliquot jahresbetrag
  omega

/-! ## Rückzahlung (§ 23 Abs 1 Satz 3) -/

/-- § 23 Abs 1 Satz 3 (Lesart, Annahme 3): Bei überschrittener Obergrenze besteht die Rückzahlungsverpflichtung nur in der Höhe des
    Betrags, in dem die Obergrenze überschritten wurde, höchstens in Höhe des geleisteten Zuschusses. `gesamt` und
    `obergrenze` in Cent; `jahr` ist das Kalenderjahr, für das der Zuschuss geleistet wurde (`none` vor 2014). -/
def rueckzahlungObergrenze (jahr zuschuss : Nat) (gesamt : Int) (obergrenze : Nat) : Option Nat :=
  (Anspruch.regimeJahr jahr).map fun _ => min zuschuss (gesamt - obergrenze).toNat

/-- § 23 Abs 1 Satz 3 (Lesart, Annahme 3): Bei unterschrittener Untergrenze besteht die Rückzahlungsverpflichtung nur in der Höhe
    des Betrags, um den die Untergrenze unterschritten wurde, höchstens in Höhe des geleisteten Zuschusses. Ist der Anspruch trotzdem nicht erloschen,
    weil die Voraussetzung durch Durchrechnung oder Entfall erfüllt ist (§ 17 Abs 7, 8; `entfaellt`), ist nichts zurückzuzahlen. `none` vor 2014. -/
def rueckzahlungUntergrenze (jahr zuschuss untergrenze anrechenbar : Nat) (entfaellt : Bool) : Option Nat :=
  (Anspruch.regimeJahr jahr).map fun _ => if entfaellt then 0 else min zuschuss (untergrenze - anrechenbar)

/-- Die Rückzahlung bei überschrittener Obergrenze ist höchstens der Zuschuss und, wenn die Obergrenze überschritten ist,
    höchstens die Überschreitung. -/
theorem rueckzahlung_obergrenze_le (jahr zuschuss : Nat) (gesamt : Int) (obergrenze r : Nat)
    (h : rueckzahlungObergrenze jahr zuschuss gesamt obergrenze = some r) :
    r ≤ zuschuss ∧ ((obergrenze : Int) < gesamt → (r : Int) ≤ gesamt - obergrenze) := by
  unfold rueckzahlungObergrenze at h
  cases hr : Anspruch.regimeJahr jahr with
  | none => rw [hr] at h; cases h
  | some _ =>
    rw [hr] at h
    simp only [Option.map_some, Option.some.injEq] at h
    omega

/-- Genau an der Obergrenze ist nichts zurückzuzahlen, ein Cent darüber ist ein Cent zurückzuzahlen (bei einem Zuschuss von
    mindestens einem Cent): beide Seiten der Grenze, 2026 ohne Kind (35 821,50 Euro). -/
theorem rueckzahlung_obergrenze_genau :
    rueckzahlungObergrenze 2026 jahresbetrag 3582150 (Anspruch.obergrenze Anspruch.geringfuegigkeit2026 0) = some 0 ∧
    rueckzahlungObergrenze 2026 jahresbetrag 3582151 (Anspruch.obergrenze Anspruch.geringfuegigkeit2026 0) = some 1 ∧
    rueckzahlungObergrenze 2013 jahresbetrag 3582151 (Anspruch.obergrenze Anspruch.geringfuegigkeit2026 0) = none := by
  decide

/-- Überschreitung um 500 Euro: 500 Euro Rückzahlung, nicht der ganze Zuschuss; bei Überschreitung um 3 000 Euro (mehr als der
    Zuschuss) der ganze Zuschuss von 1 896 Euro. -/
theorem rueckzahlung_beispiel :
    rueckzahlungObergrenze 2026 jahresbetrag 3632150 (Anspruch.obergrenze Anspruch.geringfuegigkeit2026 0) = some 50000 ∧
    rueckzahlungObergrenze 2026 jahresbetrag 3882150 (Anspruch.obergrenze Anspruch.geringfuegigkeit2026 0) = some 189600 := by
  decide

/-- Untergrenze beidseitig: Wer 6 613,20 Euro erreicht, zahlt nichts zurück; fehlen 100 Euro, sind 100 Euro zurückzuzahlen; fehlen
    mehr als der Zuschuss, ist der ganze Zuschuss zurückzuzahlen. -/
theorem rueckzahlung_untergrenze_beispiel :
    rueckzahlungUntergrenze 2026 jahresbetrag 661320 661320 false = some 0 ∧
    rueckzahlungUntergrenze 2026 jahresbetrag 661320 651320 false = some 10000 ∧
    rueckzahlungUntergrenze 2026 jahresbetrag 661320 0 false = some 189600 ∧
    rueckzahlungUntergrenze 2026 jahresbetrag 661320 0 true = some 0 ∧
    rueckzahlungUntergrenze 2013 jahresbetrag 661320 0 false = none := by
  decide

end AustrianLawLean.KSVFG.Zuschuss
