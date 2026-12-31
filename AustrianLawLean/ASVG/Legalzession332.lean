import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.ABGB.VerjaehrungSchadenersatz
import AustrianLawLean.ASVG.Dienstgeberhaftung
import AustrianLawLean.ASVG.Sozialhilfeersatz324
import AustrianLawLean.VersVG.Regress

/-!
# Übergang von Schadenersatzansprüchen auf die Versicherungsträger (§§ 332, 336, 337 Abs 2 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`):
§ 332 (`NOR40167636`), § 336 (`NOR12093874`), § 337 (`NOR12093875`). Eine Abfrage zum 1. Juli 2027 liefert für §§ 332 und 337
dieselben Dokumentnummern.

Wer verletzt wird und von einem Dritten Ersatz verlangen kann, verliert diesen Anspruch insoweit an die Sozialversicherung, als sie
leisten muss. Schmerzengeld bleibt. Arbeitskollegen und Mitschüler sind begrenzt regresspflichtig (Abs 5 und 6); reicht die
Haftpflichtversicherung nicht, teilen die Versicherungsträger im Verhältnis (§ 336). § 337 Abs 1 (Regress gegen den Dienstgeber)
steht bei `ASVG.DienstgeberRegress334`.

Zitate:
* **§ 332 Abs 1 ASVG:** „geht der Anspruch auf den Versicherungsträger insoweit über, als dieser Leistungen zu erbringen hat.“
  „Ansprüche auf Schmerzengeld gehen auf den Versicherungsträger nicht über.“
* **§ 332 Abs 3 ASVG:** „Ein Schadenersatzanspruch nach § 333 geht auf den Versicherungsträger nicht über.“
* **§ 332 Abs 5 ASVG:** „nur geltend machen, wenn a) der Dienstnehmer den Versicherungsfall vorsätzlich oder grob fahrlässig
  verursacht hat oder b) der Versicherungsfall durch ein Verkehrsmittel verursacht wurde, für dessen Betrieb auf Grund gesetzlicher
  Vorschrift eine erhöhte Haftpflicht besteht.“
* **§ 336 ASVG:** „Ein gerichtlich festgestellter Schmerzengeldanspruch geht hiebei den Ersatzansprüchen der Versicherungsträger im
  Range vor.“
* **§ 337 Abs 2 ASVG:** „Im übrigen gelten für die Verjährung der Ersatzansprüche die Bestimmungen des § 1489 des Allgemeinen
  Bürgerlichen Gesetzbuches.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. 12. 2026, Justiz: § 332 (282 Treffer, die ersten 10 gelesen, dazu eine Suche »Vergleich UND Legalzession«, 3
Treffer), § 336 (10 Treffer), § 337 (4). VwGH und VfGH nicht abgefragt, die übrigen Treffer nicht gelesen.
* RS0045190: »Der Forderungsübergang erfolgt sowohl nach § 1542 RVO (deutscher Rechtsbereich) als nach österreichischem Recht
  sofort mit der Entstehung des Schadenersatzanspruches.« RS0085413: »Da in den Fällen der Legalzession der Forderungsübergang
  schon im Zeitpunkt des schädigenden Ereignisses eintritt, führt eine Legalzession im Ergebnis zu einer Versagung der
  Vorteilsausgleichung«. Zum Zeitpunkt wird nichts gerechnet.
* RS0030708 (OGH): Übergang nur bei kongruenter und zeitlicher Deckung. Modell: Die Leistung ist je Schadensposten Eingabe.
* RS0027370 (OGH, Quotenvorrecht): »Bei der Ermittlung des Betrages, auf den der Geschädigte dem Schädiger gegenüber Anspruch hat,
  ist der Schaden zunächst ohne Bedachtnahme auf die Leistungen des Legalzessionars zu ermitteln und um die Mitverschuldensquote
  zu kürzen. Von dem so errechneten Betrag sind die Leistungen des Legalzessionars in voller Höhe abzuziehen« Modell: `uebergang`.
* RS0026975 (zu § 1542 RVO): dieselbe Deckungsfondsrechnung; RS0031009: Übergangsgeld deckt Verdienstentgang.
* RS0084961 (OGH, § 332 Abs 2): »Der Ersatzpflichtige kann sich auf eine an den Verletzten geleistete Zahlung oder auf einen mit
  diesem abgeschlossenen Vergleich gegenüber dem Sozialversicherer als Legalzessionar nicht berufen, wenn er bei Zahlung oder
  Vergleichsabschluß vom Anspruchsübergang gewußt hat, wozu genügt, daß er gewußt hat, daß der Verletzte der Sozialversicherung
  unterliegt.« Modell: `vergleichWirktGegenVersicherung`.
* RS0032484 (OGH): Wer sich ohne Rücksicht auf den Übergang vergleicht, kann gegen den Versicherer nur noch mit dem nicht erfassten
  Direktanspruch aufrechnen (nicht gerechnet).
* RS0031162: Nur das rechtskräftig festgestellte Schmerzengeld hat den Vorrang nach § 336.
* RS0084952, RS0084955, RS0084964 (§ 328 im Regress): Die Pauschale nach § 328 gilt auch gegen den Schädiger; er kann den
  tatsächlichen Aufwand einwenden (nicht gerechnet).

## Spannungen

### § 336: Rang der übrigen Ansprüche des Geschädigten

**Art:** Gerichte. **Wortlaut:** § 336 Satz 1 regelt nur die Ansprüche verschiedener Versicherungsträger; Satz 2 stellt das
Schmerzengeld voran. **Rechtsprechung:** RS0080822 (1966, bis 2017): Die Ansprüche der Versicherungsträger gehen der Ersatzforderung
des Verletzten in allen anderen Belangen vor. RS0031499 (1977, bis 2017): Außer dem Schmerzengeld sind Geschädigter und
Versicherungsträger gleich zu behandeln und verhältnismäßig zu befriedigen. **Modell:** Die übrigen Ansprüche des Geschädigten sind
nicht gerechnet; die Verteilung hier betrifft Schmerzengeld und Versicherungsträger.

* **Verzicht.** § 332 nennt keinen Verzicht des Geschädigten. RS0083656 (7Ob16/95): »Ein vor dem schädigenden Ereignis gegenüber
  dem Schädiger abgegebener Verzicht des Sozialversicherten auf alle seine Schadenersatzansprüche ist gegenüber dem
  Sozialversicherer nicht wirksam.« Modell: `verzichtWirktGegenVersicherung`; für einen Verzicht nach dem Ereignis offen.

## Befunde

* **Bei Mitschuld zuerst die Kasse (`quotenvorrecht_statt_differenz`):** Die Kasse nimmt ihre Leistung zuerst aus dem gekürzten
  Schaden; bei der privaten Schadensversicherung (`VersVG.Regress`) wird zuerst der Verletzte befriedigt.

## Annahmen

1. Die Leistung des Versicherungsträgers ist je Schadensposten als kongruenter und zeitlich gedeckter Betrag Eingabe (RS0030708).
2. Die Mitverschuldensquote ist in Zähler und Nenner gegeben; abgerundet auf Cent.
3. § 332 Abs 5: Welche Höhe die Haftpflichtversicherung zur Verfügung stellt, ist Eingabe; Abs 6 verlangt dieselbe Schule.

Überlebende Mutanten (`tools/mutiere.py`), ohne Unterschied: in `anteil336` ist `min` symmetrisch, und bei Gleichheit
von Rest und Forderungen ergeben beide Zweige dieselbe Zahl. `verjaehrung337Abs2` ist die Weiterreichung an § 1489 ABGB.

## Nicht modelliert

* Der Zeitpunkt des Übergangs (RS0045190, RS0085413: mit der Entstehung des Anspruchs): Er ist keine Eingabe; wer vorher
  zahlt oder verzichtet, ist nur in `verzichtWirktGegenVersicherung` unterschieden.
* § 332 Abs 2 Satz 1: ob und wie weit der Träger anrechnet, ist Ermessen (Eingabe `angerechnet`).
* § 332 Abs 1 Satz 3: welcher Teil der Einnahmen nicht durch die Sozialversicherung gedeckt ist, ist Eingabe.
* § 336 Satz 1: die weitere Haftung des Ersatzpflichtigen über die Versicherungssumme hinaus bleibt unberührt.
* § 337 Abs 1: bei `ASVG.DienstgeberRegress334`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 332, 336, 337 Abs 2 ASVG, OGH RS0027370, RS0084961, RS0031162 | `schmerzengeld_bleibt`, `quotenvorrecht_statt_differenz`, `kollege_nur_bei_grob_oder_verkehr`

namespace AustrianLawLean.ASVG.Legalzession332

open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.AVG.Fristen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Der Übergang (§ 332 Abs 1, 1a, 3, 4) -/

/-- Art des Schadens. -/
inductive Posten where
  | heilungskosten
  | verdienstentgang
  | vermehrteBeduerfnisse
  | bestattung
  | unterhaltsentgang
  | sachschaden
  | schmerzengeld
  deriving DecidableEq, Repr

/-- Anspruch nach Kürzung um das Mitverschulden: `schaden * quote / nenner` (§ 1304 ABGB; RS0027370). -/
def anspruchNachQuote (schaden quote nenner : Nat) : Nat := schaden * quote / nenner

/-- § 332 Abs 1 Sätze 1 und 4, Abs 3: Der auf den Versicherungsträger übergehende Teil eines Anspruchs `anspruch` (nach
    Mitverschulden, Cent) bei kongruenter Leistung `leistung`: Schmerzengeld und ein Anspruch nach § 333 gehen nicht über; sonst
    insoweit, als der Träger zu leisten hat, ohne Kürzung der Leistung um das Mitverschulden (Quotenvorrecht).
    @key 10008147/p332/abs1/satz1
    @key 10008147/p332/abs1/satz4
    @key 10008147/p332/abs3 -/
def uebergang (art : Posten) (anspruchNach333 : Bool) (anspruch leistung : Nat) : Nat :=
  if art = .schmerzengeld ∨ anspruchNach333 then 0 else min anspruch leistung

/-- Was dem Geschädigten nach dem Übergang bleibt. -/
def bleibt (art : Posten) (anspruchNach333 : Bool) (anspruch leistung : Nat) : Nat :=
  anspruch - uebergang art anspruchNach333 anspruch leistung

/-- § 332 Abs 1 Satz 2: Die Leistung umfasst auch die nach § 148 Z 2 verrechneten Aufwendungen des Landesgesundheitsfonds.
    @key 10008147/p332/abs1/satz2 -/
def leistungMitFonds (traeger fonds : Nat) : Nat := traeger + fonds

/-- § 332 Abs 1 Satz 3: Von den Regresseinnahmen geht der nicht durch die Sozialversicherung gedeckte Teil abzüglich des
    anteiligen Verwaltungskostenersatzes an den Fonds.
    @key 10008147/p332/abs1/satz3 -/
def ueberweisungAnFonds (ungedeckt verwaltungskostenAnteil : Nat) : Nat := ungedeckt - verwaltungskostenAnteil

/-- Träger der Sozialversicherung. -/
inductive Traeger where
  | pensionsversicherung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 332 Abs 1a: Bei Rehabilitationsgeld gilt der zuständige Pensionsversicherungsträger als leistungserbringend.
    @key 10008147/p332/abs1a -/
def leistungserbringer (rehabilitationsgeld : Bool) (sonst : Traeger) : Traeger :=
  if rehabilitationsgeld then .pensionsversicherung else sonst

/-- § 332 Abs 4: § 328 gilt entsprechend (`ASVG.Sozialhilfeersatz324.abgeltung328`): halbes Krankengeld je Tag der Behandlung mit
    Arbeitsunfähigkeit.
    @key 10008147/p332/abs4 -/
def pauschaleBehandlung (arbeitsunfaehig : Bool) (tage krankengeld : Nat) : Option Rat :=
  Sozialhilfeersatz324.abgeltung328 arbeitsunfaehig tage krankengeld

/-! ## Zahlung und Vergleich (§ 332 Abs 2) -/

/-- § 332 Abs 2 Satz 2: Soweit der Träger Zahlungen des Ersatzpflichtigen anrechnet, die dieser in Unkenntnis des Übergangs
    geleistet hat, erlischt der übergegangene Anspruch (`angerechnet` ist die Wahl des Trägers, höchstens das Gezahlte).
    @key 10008147/p332/abs2/satz1
    @key 10008147/p332/abs2/satz2 -/
def anspruchNachAnrechnung (uebergegangen gezahlt angerechnet : Nat) (inUnkenntnis : Bool) : Nat :=
  if inUnkenntnis then uebergegangen - min angerechnet gezahlt else uebergegangen

/-- RS0084961: Zahlung oder Vergleich mit dem Verletzten wirken nicht gegen den Versicherungsträger, wenn der Schädiger dabei vom
    Übergang wusste (es genügt: dass der Verletzte versichert ist). Wusste er nichts, sagt § 332 nur, dass der Träger anrechnen
    kann: offen. -/
def vergleichWirktGegenVersicherung (schaedigerWusste : Bool) : Wertung := if schaedigerWusste then nein else offen

/-- RS0083656: Ein vor dem schädigenden Ereignis abgegebener Verzicht des Versicherten auf alle Ansprüche wirkt nicht gegen den
    Versicherungsträger. Für einen späteren Verzicht sagt der Rechtssatz nichts: offen. -/
def verzichtWirktGegenVersicherung (vorDemEreignis : Bool) : Wertung := if vorDemEreignis then nein else offen

/-! ## Regress gegen Arbeitskollegen und Mitschüler (§ 332 Abs 5 und 6) -/

/-- Wie weit der Träger gegen den Schädiger vorgehen kann. -/
inductive Regress where
  | ausgeschlossen
  | bisVersicherungssumme (cent : Nat)
  /-- § 332 Abs 5 beschränkt nicht; ob und bis zu welcher Höhe nach den allgemeinen Regeln Ersatz besteht, ist nicht gesagt. -/
  | keineBeschraenkungNachAbs5
  deriving DecidableEq, Repr

/-- § 332 Abs 5 und 6: Gegen einen Dienstnehmer im selben Betrieb (oder, nach Abs 6, einen Mitschüler derselben Schule) nur bei
    Vorsatz oder grober Fahrlässigkeit (dann ohne Beschränkung nach Abs 5) oder bei einem Verkehrsmittel mit erhöhter Haftpflicht (dann nur bis zur
    Haftpflichtsumme). Sonst gelten die allgemeinen Regeln.
    @key 10008147/p332/abs5/satz1
    @key 10008147/p332/abs5/lita
    @key 10008147/p332/abs5/litb
    @key 10008147/p332/abs5/s1
    @key 10008147/p332/abs6 -/
def regressKollege (selberBetriebOderSchule : Bool) (verschulden : Verschuldensgrad) (verkehrsmittel : Bool) (summe : Nat) : Regress :=
  if !selberBetriebOderSchule then .keineBeschraenkungNachAbs5
  else if verschulden = .vorsatz ∨ verschulden = .grob then .keineBeschraenkungNachAbs5
  else if verkehrsmittel then .bisVersicherungssumme summe
  else .ausgeschlossen

/-! ## Zusammentreffen (§ 336) -/

/-- § 336 Satz 2: Aus der Versicherungssumme zuerst das gerichtlich festgestellte Schmerzengeld. -/
def schmerzengeldVorweg (summe festgestellt : Nat) : Nat := min summe festgestellt

/-- § 336 Satz 1: Übersteigen die Ersatzforderungen der Versicherungsträger den Rest, werden sie verhältnismäßig befriedigt.
    `forderung` eines Trägers, `alleForderungen` die Summe (Cent).
    @key 10008147/p336/t1/satz1
    @key 10008147/p336/t1/satz2 -/
def anteil336 (summe festgestelltesSchmerzengeld forderung alleForderungen : Nat) : Nat :=
  let rest := summe - schmerzengeldVorweg summe festgestelltesSchmerzengeld
  if rest < alleForderungen then forderung * rest / alleForderungen else forderung

/-! ## Verjährung (§ 337 Abs 2) -/

/-- § 337 Abs 2: Für die übrigen Ersatzansprüche gilt § 1489 ABGB (`ABGB.VerjaehrungSchadenersatz`); wessen Kenntnis zählt, sagt
    § 337 nicht und ist mit dem `Fall` vorzugeben.
    @key 10008147/p337/abs2 -/
def verjaehrung337Abs2 (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : AustrianLawLean.AVG.Fristen.Tag) : Wertung :=
  ABGB.VerjaehrungSchadenersatz.rechtzeitig f klage

/-! ## Sätze -/

/-- § 332 Abs 1 Satz 4: Schmerzengeld bleibt dem Geschädigten ganz, bei jeder Leistung. -/
theorem schmerzengeld_bleibt (n : Bool) (a l : Nat) :
    uebergang .schmerzengeld n a l = 0 ∧ bleibt .schmerzengeld n a l = a := by
  simp [uebergang, bleibt]

/-- § 332 Abs 3 und § 333 Abs 1: Ohne Vorsatz des Dienstgebers gibt es beim Arbeitsunfall keinen Anspruch, mit Vorsatz geht der
    Anspruch nach § 333 nicht über. -/
theorem dienstgeberanspruch_geht_nicht_ueber (art : Posten) (a l : Nat) : uebergang art true a l = 0 := by
  simp [uebergang]

/-- Nie mehr als der Anspruch und nie mehr als die Leistung. -/
theorem uebergang_gedeckelt (art : Posten) (n : Bool) (a l : Nat) : uebergang art n a l ≤ a ∧ uebergang art n a l ≤ l := by
  unfold uebergang
  split
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩
  · omega

/-- Quotenvorrecht gegen Differenztheorie: Schaden 1 000, Ersatz zur Hälfte, Leistung 400: Die Sozialversicherung bekommt 400, der
    Verletzte 100; bei einer privaten Schadensversicherung (`VersVG.Regress.uebergang`) ginge nichts über, weil der Geschädigte
    zuerst voll gedeckt wird. -/
theorem quotenvorrecht_statt_differenz :
    anspruchNachQuote 1000 1 2 = 500 ∧ anspruchNachQuote 1000 3 4 = 750 ∧
    uebergang .heilungskosten false (anspruchNachQuote 1000 1 2) 400 = 400 ∧
    bleibt .heilungskosten false (anspruchNachQuote 1000 1 2) 400 = 100 ∧
    VersVG.Regress.uebergang 1000 400 (anspruchNachQuote 1000 1 2) = 0 := by decide

/-- § 332 Abs 5: Gegen den Kollegen ohne Verkehrsmittel und ohne grobes Verschulden kein Regress. -/
theorem kollege_nur_bei_grob_oder_verkehr (s : Nat) :
    regressKollege true .leicht false s = .ausgeschlossen ∧ regressKollege true .keines false s = .ausgeschlossen ∧
    regressKollege true .grob false s = .keineBeschraenkungNachAbs5 ∧ regressKollege true .leicht true s = .bisVersicherungssumme s := by
  simp [regressKollege]

/-! ## Beispiele -/

/-- Posten und Reste; § 148 Z 2; Fonds; Reha-Geld; Behandlungspauschale. -/
example : uebergang .verdienstentgang false 1000 600 = 600 ∧ bleibt .verdienstentgang false 1000 600 = 400 ∧
    uebergang .sachschaden false 1000 0 = 0 ∧ leistungMitFonds 100 40 = 140 ∧ ueberweisungAnFonds 100 10 = 90 ∧
    leistungserbringer true .sonstiger = .pensionsversicherung ∧ leistungserbringer false .sonstiger = .sonstiger ∧
    pauschaleBehandlung true 3 4000 = some 6000 ∧ pauschaleBehandlung false 3 4000 = none := by decide +kernel

/-- Verzicht vor dem Ereignis wirkt nicht; danach offen. -/
example : verzichtWirktGegenVersicherung true = nein ∧ verzichtWirktGegenVersicherung false = offen := by decide

/-- Anrechnung nur bei Unkenntnis; Vergleich ohne und mit Kenntnis. -/
example : anspruchNachAnrechnung 500 300 1000 true = 200 ∧ anspruchNachAnrechnung 500 300 100 true = 400 ∧
    anspruchNachAnrechnung 500 300 300 false = 500 ∧ vergleichWirktGegenVersicherung true = nein ∧
    vergleichWirktGegenVersicherung false = offen := by decide

/-- Mitschüler derselben Schule wie Kollege; anderer Betrieb: allgemeine Regeln. -/
example : regressKollege false .keines false 0 = .keineBeschraenkungNachAbs5 ∧ regressKollege true .vorsatz true 5 = .keineBeschraenkungNachAbs5 ∧
    regressKollege true .keines true 5 = .bisVersicherungssumme 5 := by decide

/-- § 336: Summe 1 000, festgestelltes Schmerzengeld 400, zwei Träger mit 600 und 300: Sie teilen den Rest von 600 im
    Verhältnis 2 : 1; reicht der Rest, gibt es volle Befriedigung. -/
example : schmerzengeldVorweg 1000 400 = 400 ∧ anteil336 1000 400 600 900 = 400 ∧ anteil336 1000 400 300 900 = 200 ∧
    anteil336 1000 100 600 900 = 600 := by decide

/-- § 337 Abs 2: dieselbe Antwort wie § 1489 ABGB; Beispiel mit Kenntnis am 1. März 2023: am 2. März 2026 (Montag) zu spät. -/
example :
    let w : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2023, 3, 1⟩ }
    let f : ABGB.VerjaehrungSchadenersatz.Fall :=
      { handlung := ⟨2023, 3, 1⟩, schadenseintritt := ⟨2023, 3, 1⟩, schaden := w, schaediger := w, ursache := w,
        geburt := .volljaehrig, hindernis := .keines }
    verjaehrung337Abs2 f (Datum.toTag ⟨2026, 3, 1⟩) = ja ∧ verjaehrung337Abs2 f (Datum.toTag ⟨2026, 3, 3⟩) = nein := by
  decide +kernel

end AustrianLawLean.ASVG.Legalzession332
