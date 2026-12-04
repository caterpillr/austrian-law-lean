/-!
# Unterhalt: Ehegatten und Kinder (§§ 94, 231 ABGB)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. ABGB § 94 (`NOR40146694`), § 231 (`NOR40146845`).

Zitate:
* **§ 94 Abs 1 ABGB:** „Die Ehegatten haben nach ihren Kräften und gemäß der Gestaltung ihrer
  ehelichen Lebensgemeinschaft zur Deckung der ihren Lebensverhältnissen angemessenen Bedürfnisse
  gemeinsam beizutragen.“
* **§ 94 Abs 2 ABGB:** „Der Ehegatte, der den gemeinsamen Haushalt führt, leistet dadurch seinen Beitrag
  im Sinn des Abs. 1; er hat an den anderen einen Anspruch auf Unterhalt, wobei eigene Einkünfte
  angemessen zu berücksichtigen sind. Dies gilt nach der Aufhebung des gemeinsamen Haushalts zugunsten
  des bisher Unterhaltsberechtigten weiter, sofern nicht die Geltendmachung des Unterhaltsanspruchs,
  besonders wegen der Gründe, die zur Aufhebung des gemeinsamen Haushalts geführt haben, ein Mißbrauch
  des Rechtes wäre.“
* **§ 231 Abs 1 ABGB:** „Die Eltern haben zur Deckung der ihren Lebensverhältnissen angemessenen
  Bedürfnisse des Kindes unter Berücksichtigung seiner Anlagen, Fähigkeiten, Neigungen und
  Entwicklungsmöglichkeiten nach ihren Kräften anteilig beizutragen.“
* **§ 231 Abs 2 ABGB:** „Der Elternteil, der den Haushalt führt, in dem er das Kind betreut, leistet
  dadurch seinen Beitrag. Darüber hinaus hat er zum Unterhalt des Kindes beizutragen, soweit der andere
  Elternteil zur vollen Deckung der Bedürfnisse des Kindes nicht imstande ist oder mehr leisten müsste,
  als es seinen eigenen Lebensverhältnissen angemessen wäre.“
* **§ 231 Abs 3 ABGB:** „Der Anspruch auf Unterhalt mindert sich insoweit, als das Kind eigene Einkünfte
  hat oder unter Berücksichtigung seiner Lebensverhältnisse selbsterhaltungsfähig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §231"` und `"ABGB §94"`, Gericht `Justiz`, dazu die Rechtssätze
RS0047447, RS0047548, RS0047565 einzeln.
* **OGH RS0057284** (ECLI:AT:OGH0002:1995:RS0057284, ABGB § 231), im Wortlaut: „Es soll zwar nicht ein
  mathematisch exakter Prozentsatz der Unterhaltsbemessungsgrundlage als Unterhalt errechnet werden, die
  Prozentsätze dienen - als maßgebende Orientierungshilfe für die Leistungsfähigkeit des
  Unterhaltspflichtigen - jedoch ungeachtet der Pauschalierung dazu, vergleichbare Fälle annähernd gleich
  zu behandeln.“
* **OGH RS0047424** (ECLI:AT:OGH0002:1994:RS0047424), im Wortlaut: „Soll einem Kind weniger oder mehr
  zugesprochen werden, als sich nach der Prozentsatzmethode ergibt, bedarf es einer besonderen
  Rechtfertigung der Abweichung.“ Ebenda: „es wird aber auch die Praxis gebilligt, den Unterhalt eines
  Kindes mit dem Zweieinhalbfachen des Regelbedarfes zu limitieren.“

* **OGH RS0047447** (ECLI:AT:OGH0002:1990:RS0047447, ABGB aF § 140, § 231), im Wortlaut: „Hohes Einkommen
  des Unterhaltspflichtigen darf nicht dazu führen, den Unterhaltsberechtigten über die
  Angemessenheitsgrenze des § 140 ABGB hinaus zu alimentieren.“ Eine Staffelung nach dem Alter des Kindes
  (zweifacher Regelbedarf unter zehn, zweieinhalbfacher ab zehn Jahren) steht **nicht** in diesem
  Rechtssatz und auch nicht in RS0047424; sie gilt hier nur als Parameter (siehe unten).
* **OGH RS0047565** (ECLI:AT:OGH0002:1992:RS0047565, ABGB aF § 140 Abs 3, § 231), im Wortlaut: „Bei
  einfachen Lebensverhältnissen ist das Eigeneinkommen des Minderjährigen auf die Leistungen des
  geldunterhaltspflichtigen und des betreuenden Elternteiles im Verhältnis zwischen dem Durchschnittsbedarf
  der Altersgruppe, der der Minderjährige angehört, und dessen Differenz zur Mindestpensionshöhe
  anzurechnen.“ Das Eigeneinkommen wird also anteilig angerechnet, nicht voll auf den Geldunterhalt.
  Welcher Wert des Rechtssatzes dem Geldunterhaltspflichtigen zugeordnet wird (hier der Durchschnittsbedarf)
  ist **Anwendung** der Reihenfolge im Satz. Gilt nur bei einfachen Lebensverhältnissen.
* **OGH RS0047548** (ECLI:AT:OGH0002:1992:RS0047548, ABGB aF § 140 Bc): betrifft nach dem Wortlaut die
  Obliegenheit eines selbständig Erwerbstätigen zur angemessenen Nutzung seiner Kräfte, nicht das
  Eigeneinkommen des Kindes; er wird hier nicht für die Anrechnung verwendet.

**Lehre/Praxis (nicht im Wortlaut dieser Rechtssätze):** Die Prozentsätze selbst (je nach Alter des
Kindes), der Abzug für weitere Sorgepflichten, die Obergrenze als Vielfaches des Regelbedarfs (auch
nach Alter gestaffelt) und der Prozentsatz für den Ehegattenunterhalt sind im Modul als **Parameter**
geführt (`Prozente`); die Rechtssätze oben bestätigen nur, dass es die Methode gibt und
dass Abweichungen einer Rechtfertigung bedürfen. Die in den Beispielen benutzten Zahlen sind
Rechenbeispiele, keine Rechtsauskunft über die aktuellen Sätze der Gerichte.

## Befunde

* **Mehr verdienen, nie weniger Unterhalt (`kindesunterhalt_monoton`):** Bei gleichen Prozenten und gleichem
  Bedarf schuldet ein Elternteil mit höherer Bemessungsgrundlage nie weniger Kindesunterhalt (Deckel als
  Vielfaches des Regelbedarfs eingeschlossen; Parameter, Praxis nach RS0047424: das Zweieinhalbfache).
* **Eigene Einkünfte des Kindes mindern (`eigene_einkuenfte_mindern`,
  `anrechnung_hoechstens_eigeneinkommen`):** Hat das Kind eigene Einkünfte, sinkt der Anspruch nach
  § 231 Abs 3 (nie unter null). Die Anrechnung ist **anteilig** (RS0047565: bei einfachen
  Lebensverhältnissen im Verhältnis Durchschnittsbedarf zu Mindestpension): Der Geldunterhalt sinkt um
  höchstens das Eigeneinkommen, bei einem Geldanteil unter 100 % um weniger (`lehrling_nicht_null`).
* **Betreuung ist ein Beitrag (`betreuender_zahlt_nicht_regelmaessig`):** Wer das Kind im eigenen Haushalt
  betreut, schuldet nach § 231 Abs 2 Geldunterhalt nur zusätzlich, wenn der andere nicht voll
  decken kann oder dazu unangemessen viel leisten müsste.
* **Ehegattenunterhalt nach dem Anteil (`ehegattenunterhalt_nie_negativ`):** Mit einem Anteil `p` am
  gemeinsamen Einkommen als Parameter ergibt sich ein Unterhaltsanspruch, der nie negativ ist und
  mit steigendem eigenem Einkommen des Berechtigten nicht steigt
  (`ehegattenunterhalt_sinkt_mit_eigenem_einkommen`).

## Nicht modelliert

* Die Höhe der Prozentsätze (Parameter), Sonderbedarf, Betreuungsaufwand und Naturalunterhalt im
  Einzelnen, Anspruch bei Doppelresidenz, Geschwister und Reihenfolge mehrerer Unterhaltspflichtiger,
  Großeltern (§ 232), Eltern (§ 234), der Unterhaltsvorschuss (UVG).
* Verzicht (§ 94 Abs 3 Satz 2), Geldunterhalt bei aufrechter Haushaltsgemeinschaft (Abs 3 Satz 1),
  Missbrauch des Rechts (§ 94 Abs 2 Satz 2) und Unterhalt nach Scheidung (§§ 66 ff EheG).
* Selbsterhaltungsfähigkeit als Begriff; hier nur als Eingabe der Eigeneinkünfte.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Unterhalt

/-- Die Parameter der Prozentsatzmethode (Lehre und Praxis der Rechtsprechung): Prozente der
    Bemessungsgrundlage je Altersgruppe in Zehntelprozent (160 = 16,0 %), der Abzug je weiterer
    Sorgepflicht in Zehntelprozent, und die Obergrenze (Luxusgrenze) als Vielfaches des Regelbedarfs in
    Prozent (250 = das Zweieinhalbfache), getrennt für Kinder unter zehn und ab zehn Jahren. -/
structure Prozente where
  bis5 : Nat
  bis9 : Nat
  bis14 : Nat
  ab15 : Nat
  /-- Abzug je weiterem Kind, für das der Verpflichtete sorgepflichtig ist, in Zehntelprozent. -/
  abzugProKind : Nat
  /-- Obergrenze für Kinder unter zehn Jahren in Prozent des Regelbedarfs. -/
  deckelUnter10Prozent : Nat
  /-- Obergrenze für Kinder ab zehn Jahren in Prozent des Regelbedarfs. -/
  deckelAb10Prozent : Nat
  deriving DecidableEq, Repr

/-- Ein Beispielsatz für Rechenbeispiele (Praxis der Gerichte, hier nicht als Rechtssatz zitiert). -/
def beispielProzente : Prozente where
  bis5 := 160
  bis9 := 180
  bis14 := 200
  ab15 := 220
  abzugProKind := 10
  deckelUnter10Prozent := 250
  deckelAb10Prozent := 250

/-- Obergrenze in Prozent des Regelbedarfs nach dem Alter des Kindes in Jahren (Parameter: ob die
    Praxis zwischen unter und ab zehn Jahren staffelt, sagt kein hier zitierter Rechtssatz). -/
def deckelProzent (p : Prozente) (alter : Nat) : Nat :=
  if alter < 10 then p.deckelUnter10Prozent else p.deckelAb10Prozent

/-- Prozentsatz in Zehntelprozent nach Alter des Kindes in Jahren (ohne Abzüge). -/
def prozent (p : Prozente) (alter : Nat) : Nat :=
  if alter < 6 then p.bis5 else if alter < 10 then p.bis9 else if alter < 15 then p.bis14 else p.ab15

/-- Prozentsatz nach Abzug für weitere Sorgepflichten, nie unter null. -/
def prozentNetto (p : Prozente) (alter weitereKinder : Nat) : Nat :=
  prozent p alter - p.abzugProKind * weitereKinder

/-- § 231 Abs 1 ABGB nach der Prozentsatzmethode: Bedarf des Kindes in Cent monatlich
    (`bemessungsgrundlageCent` mal Prozentsatz), begrenzt mit der Obergrenze als Vielfaches des
    Regelbedarfs (`regelbedarfCent`, `deckelProzent`; Praxis nach RS0047424: das Zweieinhalbfache,
    hier Parameter). -/
def kindesunterhaltCent (p : Prozente) (bemessungsgrundlageCent regelbedarfCent alter weitereKinder : Nat) :
    Nat :=
  min (bemessungsgrundlageCent * prozentNetto p alter weitereKinder / 1000)
    (regelbedarfCent * deckelProzent p alter / 100)

/-- Anteil des Eigeneinkommens, der auf den Geldunterhaltspflichtigen angerechnet wird, in Promille
    (RS0047565, einfache Lebensverhältnisse): Durchschnittsbedarf der Altersgruppe im Verhältnis zur
    Mindestpensionshöhe (die Differenz entfällt auf den betreuenden Elternteil). `none` bei Mindestpension
    null; höchstens 1000. **Anwendung** der Reihenfolge im Rechtssatz. -/
def geldAnteilPromille (durchschnittsbedarfCent mindestpensionCent : Nat) : Option Nat :=
  if mindestpensionCent = 0 then none
  else some (min 1000 (durchschnittsbedarfCent * 1000 / mindestpensionCent))

/-- § 231 Abs 3 ABGB: Der Anspruch mindert sich insoweit, als das Kind eigene Einkünfte hat. Die
    Anrechnung ist anteilig: Vom Eigeneinkommen wird nur der Anteil `geldAnteil` (Promille, siehe
    `geldAnteilPromille`) auf den Geldunterhalt angerechnet; 1000 wäre die volle (1:1) Anrechnung. Nie
    unter null. -/
def anspruchNachEigenemEinkommen (unterhaltCent eigeneEinkuenfteCent geldAnteil : Nat) : Nat :=
  unterhaltCent - eigeneEinkuenfteCent * geldAnteil / 1000

/-- Befund: Mit höherer Bemessungsgrundlage sinkt der Kindesunterhalt (auch nach dem Deckel) nie. -/
theorem kindesunterhalt_monoton (p : Prozente) (b1 b2 r a w : Nat) (h : b1 ≤ b2) :
    kindesunterhaltCent p b1 r a w ≤ kindesunterhaltCent p b2 r a w := by
  unfold kindesunterhaltCent
  have : b1 * prozentNetto p a w / 1000 ≤ b2 * prozentNetto p a w / 1000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Befund (§ 231 Abs 3): Höhere eigene Einkünfte des Kindes lassen den Anspruch nie steigen. -/
theorem eigene_einkuenfte_mindern (u e1 e2 a : Nat) (h : e1 ≤ e2) :
    anspruchNachEigenemEinkommen u e2 a ≤ anspruchNachEigenemEinkommen u e1 a := by
  unfold anspruchNachEigenemEinkommen
  have : e1 * a / 1000 ≤ e2 * a / 1000 := Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Befund (RS0047565): Die anteilige Anrechnung kürzt den Geldunterhalt nie stärker als die volle
    (1:1) Anrechnung: Bei einem Geldanteil von höchstens 1000 Promille ist der Anspruch mindestens
    `Unterhalt minus Eigeneinkommen`. -/
theorem anrechnung_hoechstens_eigeneinkommen (u e a : Nat) (h : a ≤ 1000) :
    u - e ≤ anspruchNachEigenemEinkommen u e a := by
  unfold anspruchNachEigenemEinkommen
  have : e * a / 1000 ≤ e := Nat.div_le_of_le_mul (by
    have := Nat.mul_le_mul_left e h
    omega)
  omega

/-- Befund: Ein Lehrling mit 500 Euro Lehrlingsentschädigung und 500 Euro Geldunterhaltsanspruch: Bei
    voller (1:1) Anrechnung wäre der Anspruch null, bei einem Geldanteil von 40 % (Rechenbeispiel:
    Durchschnittsbedarf 440 Euro bei einer Mindestpension von 1 100 Euro) bleiben 300 Euro. -/
theorem lehrling_nicht_null :
    anspruchNachEigenemEinkommen 50000 50000 1000 = 0 ∧
    geldAnteilPromille 44000 110000 = some 400 ∧
    anspruchNachEigenemEinkommen 50000 50000 400 = 30000 := by
  decide

/-- Beispiel: Ein 8-jähriges Kind, Bemessungsgrundlage 3 000 €, ein weiteres Kind: (18 % − 1 %) =
    17 %, also 510 €; Deckel (hier 250 %) bei Regelbedarf 400 € ist 1 000 €, greift nicht; bei
    Regelbedarf 150 € wäre der Deckel 375 €. Mit dem Parameter 200 % für Kinder unter zehn Jahren (Lehre,
    nicht aus einem zitierten Rechtssatz) wäre der Deckel 300 €; für ein 10-jähriges Kind bliebe es bei
    375 €. -/
example :
    kindesunterhaltCent beispielProzente 300000 40000 8 1 = 51000 ∧
    kindesunterhaltCent beispielProzente 300000 15000 8 1 = 37500 ∧
    kindesunterhaltCent { beispielProzente with deckelUnter10Prozent := 200 } 300000 15000 8 1 = 30000 ∧
    kindesunterhaltCent { beispielProzente with deckelUnter10Prozent := 200 } 300000 15000 10 1 = 37500 := by
  decide

/-- § 231 Abs 2 ABGB: Schuldet der Elternteil Geldunterhalt? Ein Elternteil, der das Kind im eigenen
    Haushalt betreut, leistet damit seinen Beitrag; Geldunterhalt schuldet er darüber hinaus nur, wenn
    der andere Elternteil nicht zur vollen Deckung imstande ist oder mehr leisten müsste, als seinen
    Lebensverhältnissen angemessen ist. -/
def schuldetGeldunterhalt (betreutImEigenenHaushalt andererKannAngemessenVollDecken : Bool) : Bool :=
  !betreutImEigenenHaushalt || !andererKannAngemessenVollDecken

/-- Befund (§ 231 Abs 2): Betreut ein Elternteil im eigenen Haushalt und kann der andere angemessen voll
    decken, schuldet der betreuende Elternteil keinen Geldunterhalt. -/
theorem betreuender_zahlt_nicht_regelmaessig :
    schuldetGeldunterhalt true true = false ∧ schuldetGeldunterhalt true false = true ∧
    schuldetGeldunterhalt false true = true := by
  decide

/-- § 94 Abs 2 ABGB, Lehre: Unterhaltsanspruch eines Ehegatten bei Haushaltsführung als Anteil
    `anteilProzent` des gemeinsamen Einkommens abzüglich der eigenen Einkünfte (Parameter, kein
    Gesetzesinhalt), in Cent monatlich, nie unter null. -/
def ehegattenunterhaltCent (anteilProzent : Nat) (einkommenVerpflichteter eigenesEinkommen : Nat) : Nat :=
  (anteilProzent * (einkommenVerpflichteter + eigenesEinkommen)) / 100 - eigenesEinkommen

/-- Befund (schwach, aber wahr): Der Ehegattenunterhalt im Modell ist nie negativ; bei höheren eigenen
    Einkünften als dem Anteil ergibt sich null statt eines Anspruchs des anderen Ehegatten. -/
theorem ehegattenunterhalt_nie_negativ (p v e : Nat) : 0 ≤ ehegattenunterhaltCent p v e := Nat.zero_le _

/-- Befund: Mit steigendem eigenem Einkommen des Berechtigten steigt der Anspruch nie, wenn der Anteil
    höchstens 100 % beträgt und das Einkommen des Verpflichteten gleich bleibt. -/
theorem ehegattenunterhalt_sinkt_mit_eigenem_einkommen (p v e1 e2 : Nat) (hp : p ≤ 100) (h : e1 ≤ e2) :
    ehegattenunterhaltCent p v e2 ≤ ehegattenunterhaltCent p v e1 := by
  unfold ehegattenunterhaltCent
  have h1 : p * (v + e2) / 100 ≤ p * (v + e1) / 100 + (e2 - e1) := by
    have : p * (v + e2) ≤ p * (v + e1) + 100 * (e2 - e1) := by
      have : p * (v + e2) = p * (v + e1) + p * (e2 - e1) := by
        rw [← Nat.mul_add]; congr 1; omega
      have h2 : p * (e2 - e1) ≤ 100 * (e2 - e1) := Nat.mul_le_mul_right _ hp
      omega
    omega
  omega

/-- Beispiel (der Anteil ist Parameter; welche Prozentsätze die Gerichte für Alleinverdiener und
    Doppelverdiener anlegen, ist Praxis und hier nicht als Rechtssatz zitiert): Verdient der Verpflichtete
    3 000 € und der haushaltsführende Ehegatte nichts, sind bei Anteil 40 % 1 200 € monatlich der
    Rechenwert (bei einem niedrigeren Anteil weniger); verdient der andere 1 000 € selbst, sind es (40 %
    von 4 000 € = 1 600 €) minus 1 000 € = 600 €. -/
example :
    ehegattenunterhaltCent 40 300000 0 = 120000 ∧
    ehegattenunterhaltCent 40 300000 100000 = 60000 ∧
    ehegattenunterhaltCent 40 100000 300000 = 0 := by
  decide

end AustrianLawLean.ABGB.Unterhalt
