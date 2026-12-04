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

Abgefragt: `ris.py judikatur "ABGB §231"` und `"ABGB §94"`, Gericht `Justiz`.
* **OGH RS0057284** (ECLI:AT:OGH0002:1995:RS0057284, ABGB § 231), im Wortlaut: „Es soll zwar nicht ein
  mathematisch exakter Prozentsatz der Unterhaltsbemessungsgrundlage als Unterhalt errechnet werden, die
  Prozentsätze dienen - als maßgebende Orientierungshilfe für die Leistungsfähigkeit des
  Unterhaltspflichtigen - jedoch ungeachtet der Pauschalierung dazu, vergleichbare Fälle annähernd gleich
  zu behandeln.“
* **OGH RS0047424** (ECLI:AT:OGH0002:1994:RS0047424), im Wortlaut: „Soll einem Kind weniger oder mehr
  zugesprochen werden, als sich nach der Prozentsatzmethode ergibt, bedarf es einer besonderen
  Rechtfertigung der Abweichung.“ Ebenda: „es wird aber auch die Praxis gebilligt, den Unterhalt eines
  Kindes mit dem Zweieinhalbfachen des Regelbedarfes zu limitieren.“

**Lehre/Praxis (nicht im Wortlaut dieser Rechtssätze):** Die Prozentsätze selbst (je nach Alter des
Kindes), der Abzug für weitere Sorgepflichten und der Prozentsatz für den Ehegattenunterhalt sind im Modul
als **Parameter** geführt (`Prozente`); die Rechtssätze oben bestätigen nur, dass es die Methode gibt und
dass Abweichungen einer Rechtfertigung bedürfen. Die in den Beispielen benutzten Zahlen sind
Rechenbeispiele, keine Rechtsauskunft über die aktuellen Sätze der Gerichte.

## Befunde

* **Mehr verdienen, nie weniger Unterhalt (`kindesunterhalt_monoton`):** Bei gleichen Prozenten und gleichem
  Bedarf schuldet ein Elternteil mit höherer Bemessungsgrundlage nie weniger Kindesunterhalt (Deckel
  durch das Zweieinhalbfache des Regelbedarfs eingeschlossen).
* **Eigene Einkünfte des Kindes mindern (`eigene_einkuenfte_mindern`):** Hat das Kind eigene Einkünfte,
  sinkt der Anspruch nach § 231 Abs 3 (nie unter null).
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
    Sorgepflicht in Zehntelprozent. -/
structure Prozente where
  bis5 : Nat
  bis9 : Nat
  bis14 : Nat
  ab15 : Nat
  /-- Abzug je weiterem Kind, für das der Verpflichtete sorgepflichtig ist, in Zehntelprozent. -/
  abzugProKind : Nat
  deriving DecidableEq, Repr

/-- Ein Beispielsatz für Rechenbeispiele (Praxis der Gerichte, hier nicht als Rechtssatz zitiert). -/
def beispielProzente : Prozente where
  bis5 := 160
  bis9 := 180
  bis14 := 200
  ab15 := 220
  abzugProKind := 10

/-- Prozentsatz in Zehntelprozent nach Alter des Kindes in Jahren (ohne Abzüge). -/
def prozent (p : Prozente) (alter : Nat) : Nat :=
  if alter < 6 then p.bis5 else if alter < 10 then p.bis9 else if alter < 15 then p.bis14 else p.ab15

/-- Prozentsatz nach Abzug für weitere Sorgepflichten, nie unter null. -/
def prozentNetto (p : Prozente) (alter weitereKinder : Nat) : Nat :=
  prozent p alter - p.abzugProKind * weitereKinder

/-- § 231 Abs 1 ABGB nach der Prozentsatzmethode: Bedarf des Kindes in Cent monatlich
    (`bemessungsgrundlageCent` mal Prozentsatz), begrenzt mit dem Zweieinhalbfachen des Regelbedarfs
    (`regelbedarfCent`, Praxis nach RS0047424). -/
def kindesunterhaltCent (p : Prozente) (bemessungsgrundlageCent regelbedarfCent alter weitereKinder : Nat) :
    Nat :=
  min (bemessungsgrundlageCent * prozentNetto p alter weitereKinder / 1000) (regelbedarfCent * 5 / 2)

/-- § 231 Abs 3 ABGB: Der Anspruch mindert sich um die eigenen Einkünfte des Kindes, nie unter null. -/
def anspruchNachEigenemEinkommen (unterhaltCent eigeneEinkuenfteCent : Nat) : Nat :=
  unterhaltCent - eigeneEinkuenfteCent

/-- Befund: Mit höherer Bemessungsgrundlage sinkt der Kindesunterhalt (auch nach dem Deckel) nie. -/
theorem kindesunterhalt_monoton (p : Prozente) (b1 b2 r a w : Nat) (h : b1 ≤ b2) :
    kindesunterhaltCent p b1 r a w ≤ kindesunterhaltCent p b2 r a w := by
  unfold kindesunterhaltCent
  have : b1 * prozentNetto p a w / 1000 ≤ b2 * prozentNetto p a w / 1000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ h)
  omega

/-- Befund (§ 231 Abs 3): Höhere eigene Einkünfte des Kindes lassen den Anspruch nie steigen. -/
theorem eigene_einkuenfte_mindern (u e1 e2 : Nat) (h : e1 ≤ e2) :
    anspruchNachEigenemEinkommen u e2 ≤ anspruchNachEigenemEinkommen u e1 := by
  unfold anspruchNachEigenemEinkommen
  omega

/-- Beispiel: Ein 8-jähriges Kind, Bemessungsgrundlage 3 000 €, ein weiteres Kind: (18 % − 1 %) =
    17 %, also 510 €; Deckel bei Regelbedarf 400 € ist 1 000 €, greift nicht; bei Regelbedarf 150 €
    wäre der Deckel 375 €. -/
example :
    kindesunterhaltCent beispielProzente 300000 40000 8 1 = 51000 ∧
    kindesunterhaltCent beispielProzente 300000 15000 8 1 = 37500 := by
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

/-- Beispiel: Verdient der Verpflichtete 3 000 € und der haushaltsführende Ehegatte nichts, sind bei
    Anteil 40 % 1 200 € monatlich der Rechenwert; verdient der andere 1 000 € selbst, sind es
    (40 % von 4 000 € = 1 600 €) minus 1 000 € = 600 €. -/
example :
    ehegattenunterhaltCent 40 300000 0 = 120000 ∧
    ehegattenunterhaltCent 40 300000 100000 = 60000 ∧
    ehegattenunterhaltCent 40 100000 300000 = 0 := by
  decide

end AustrianLawLean.ABGB.Unterhalt
