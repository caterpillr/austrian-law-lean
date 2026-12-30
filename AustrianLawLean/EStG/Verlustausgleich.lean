import AustrianLawLean.EStG.Wertpapiere
import AustrianLawLean.EStG.KryptoAbzug

/-!
# Verlustausgleich bei Wertpapieren (§ 27 Abs 8, § 93 Abs 6, § 97 Abs 2 EStG 1988)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. EStG 1988 § 27 (`NOR40282696`), § 93
(`NOR40282706`), § 97 (`NOR40254919`).
Zitate ohne Änderungsvermerk wurden am 5. Dezember 2026 gelesen, damals: § 27 `NOR40278425`, § 93 `NOR40254915`.

Zitate:
* **§ 27 Abs 8 EStG:** „Der Verlustausgleich ist nur nach Maßgabe der folgenden Vorschriften zulässig:
  1. Verluste aus Einkünften nach Abs. 3, 4 und 4a können nicht mit Zinserträgen aus Geldeinlagen und
  sonstigen Geldforderungen bei Kreditinstituten im Sinne des § 27a Abs. 1 Z 1 sowie mit Zuwendungen
  gemäß Abs. 5 Z 7 ausgeglichen werden. 2. Verlustanteile aus der Beteiligung an einem Unternehmen als
  stiller Gesellschafter sowie aus der Beteiligung nach Art eines stillen Gesellschafters dürfen nicht
  mit anderen Einkünften ausgeglichen werden. Sie sind in Folgejahren mit Gewinnanteilen aus derselben
  Beteiligung zu verrechnen. 3. Einkünfte aus Kapitalvermögen, auf die ein besonderer Steuersatz gemäß
  § 27a Abs. 1 anwendbar ist, können nicht mit Einkünften aus Kapitalvermögen ausgeglichen werden, für
  die diese besonderen Steuersätze gemäß § 27a Abs. 2 nicht gelten. 4. Nicht ausgeglichene Verluste aus
  Kapitalvermögen dürfen nicht mit Einkünften aus anderen Einkunftsarten ausgeglichen werden. Die
  vorstehenden Regelungen über den Verlustausgleich gelten auch im Falle der Regelbesteuerung gemäß §
  27a Abs. 5.“
* **§ 93 Abs 6 EStG:** „Die depotführende Stelle gemäß § 95 Abs. 2 Z 2 lit. a hat den Verlustausgleich
  gemäß § 27 Abs. 8 für sämtliche Depots des Steuerpflichtigen nach Maßgabe der folgenden Bestimmungen
  durchzuführen: 1. Werden zunächst negative und zeitgleich oder später positive Einkünfte erzielt, sind
  die negativen Einkünfte mit den zeitgleich oder später erzielten positiven Einkünften auszugleichen.
  2. Werden zunächst positive und später negative Einkünfte erzielt, ist die für die positiven Einkünfte
  einbehaltene Kapitalertragsteuer gutzuschreiben, wobei die Gutschrift höchstens 27,5% der negativen
  Einkünfte betragen darf. 3. Negative Einkünfte dürfen nur einmalig ausgeglichen werden (Z 1) oder zu
  einer Gutschrift führen (Z 2). 4. Folgende Einkünfte sind vom Verlustausgleich ausgeschlossen: a)
  Einkünfte aus Depots, die gemäß den Angaben des Depotinhabers betrieblichen Zwecken dienen; diesfalls
  gilt Abs. 5 erster Teilstrich nicht für Zwecke des Verlustausgleichs; b) Einkünfte aus Depots, die
  gemäß den Angaben des Depotinhabers treuhändig gehalten werden; c) Einkünfte, bei denen dem
  Kapitalertragsteuerabzug gemäß Abs. 4 ermittelte Werte zu Grunde liegen; d) Einkünfte aus Depots mit
  mehreren Depotinhabern.“
* **§ 97 Abs 2 Satz 1 und 2 EStG:** „Auf Antrag sind die der Kapitalertragsteuer unterliegenden
  Einkünfte aus Kapitalvermögen mit einem besonderen Steuersatz gemäß § 27a Abs. 1 zu veranlagen
  (Verlustausgleichsoption). Dabei ist die Kapitalertragsteuer auf Antrag auf die zu erhebende
  Einkommensteuer anzurechnen und mit dem übersteigenden Betrag zu erstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §27 Abs3" --gericht Vwgh` (siehe `EStG/Wertpapiere`); zu
§ 27 Abs 8 und § 93 Abs 6 keine eigene Abfrage in diesem Paket.

## Anschluss an `EStG/Krypto` und `EStG/KryptoAbzug`

Die Regel des § 27 Abs 8 Z 1 gilt gleich für Verluste aus Abs 3, 4 und 4a. `Krypto.Quelle.realisierung`
steht deshalb für alle drei (Wertpapiere, Derivate, Kryptowährungen), und dieses Modul **verwendet
`Krypto.ausgleichbar .realisierung` für Verluste aus Wertpapieren** (`ausgleichbar_wie_krypto`), statt eine
zweite Funktion zu schreiben, ebenso `Krypto.ausgleich` für den Jahresausgleich. Die Gutschrift
(`KryptoAbzug.gutschrift`) ist dieselbe Funktion für § 93 Abs 6 Z 2 und Abs 7.

## Befunde

* **Ein Verlust aus Aktien oder Fonds gleicht Dividenden aus, aber keine Sparzinsen
  (`aktienverlust_gegen_dividende`, `aktienverlust_nicht_gegen_sparzinsen`)** und keine Einkünfte, die
  dem Tarif unterliegen (`aktienverlust_nicht_gegen_tarifeinkuenfte`, Z 3).
* **Ein Verlust, den man nicht ausgleichen konnte, verfällt für den Ausgleich mit anderen
  Einkunftsarten (`verlustrest_nie_andere_einkunftsart`)**, und ein Vortrag steht im Wortlaut von
  Z 1, 3 und 4 nicht (nur für stille Beteiligungen in Z 2): Jedes Jahr wird für sich ausgeglichen
  (`jahr_unabhaengig`).
* **Die Bank gleicht über alle Depots bei ihr aus, in der Reihenfolge der Geschäfte**: Kommt der Verlust
  zuerst, wird er mit den späteren Gewinnen verrechnet, kommt der Gewinn zuerst, schreibt die Bank
  die einbehaltene Steuer gut, höchstens 27,5 % des Verlusts (`verlust_zuerst_dann_gewinn`,
  `beispiel_beide_reihenfolgen`, `schritt_gutschrift_hoechstens`). Im Beispiel kommt in beiden
  Reihenfolgen dieselbe Steuer heraus (nur Beispiel, kein Satz für alle Beträge: Rundung auf Cent).
* **Betriebliche, treuhändige und gemeinschaftliche Depots sind nicht dabei
  (`depot_ausgeschlossen`)**; ebenso Einkünfte mit pauschal ermittelten Anschaffungskosten (Abs 4).
* **Wer bei mehreren Banken Depots hat, bekommt den Ausgleich nur mit der Verlustausgleichsoption
  (§ 97 Abs 2)**: Sie veranlagt alle Einkünfte mit 27,5 % und rechnet die Kapitalertragsteuer an
  (`option_nie_mehr_steuer`, `beispiel_option_zwei_banken`).

**Verwaltungspraxis (Erlass, bindet keine Gerichte):** EStR 2000 Rz 7751 (Erlass BMF-AV Nr. 66/2025,
GZ 2025-0.171.410, 8. Mai 2025, „Einkommensteuerrichtlinien 2000 - Wartungserlass 2025“, Findok), Beispiel D:
Gewinn 100 im Jänner, Verlust 200 im Juli, Gewinn 150 im September, alles im „Jahr X3“. Die Kapitalertragsteuer aus
dem Jänner „kann dem Anleger aufgrund des Verlustes bei der Anleihenveräußerung wieder zur Gänze gutgeschrieben
werden“, und: „Bei der Veräußerung der Aktien im September ist jener Teil der Verluste, der zu keiner
KESt-Gutschrift geführt hat (100), gegen den Veräußerungsgewinn auszugleichen.“ Der durch die Gutschrift
nicht verbrauchte Verlustteil bleibt also offen und wird mit späteren Gewinnen verrechnet; das ist das Modell
(`beispiel_estr_d`). Über das Jahresende sagt der Erlass nichts.

**Annahmen:** Das Kontomodell (`Konto`, `schritt`) bildet § 93 Abs 6 Z 1 bis 3 in Grundzügen nach:
Es verarbeitet die Einkünfte **eines Kalenderjahres** in der Reihenfolge ihres Anfalls (`lauf`). Der Rest
eines nur teilweise durch einbehaltene Steuer gedeckten Verlusts bleibt für spätere Gewinne offen (Rz 7751,
Beispiel D, siehe oben; Z 3: nur einmal). **Das Kalenderjahr als Grenze ist eine Lesart:** Der Wortlaut des
§ 93 Abs 6 nennt kein Jahr. Dafür spricht, dass die Steuerreportingverordnung das Steuerreporting „für
abgeschlossene Kalenderjahre“ verlangt (§ 1 Abs 1 SteuerreportingVO, BGBl. II Nr. 213/2024) und § 96 Abs 5
EStG die „für den Verlustausgleich im Rahmen der Veranlagung zur Verfügung stehenden Verluste“ eines
Kalenderjahres ausweisen lässt; ein Verlustabzug früherer Jahre ist nur für ordnungsmäßig ermittelte Verluste
vorgesehen (§ 18 Abs 6 EStG). Eine Regel, die ausdrücklich sagt, dass der offene Rest am 31. Dezember für den
Ausgleich der Bank verfällt oder ins Folgejahr geht, fand sich weder im Gesetz noch im Erlass. Die
Informationsseite des BMF „Verluste aus der Veräußerung von Kapitalvermögen und Derivaten (§ 27 Abs 8 EStG,
EStR 2000 Rz 6231 ff)“ (https://www.bmf.gv.at/themen/steuern/sparen-veranlagen/verluste-aus-veraeusserung-von-kapitalvermoegen-und-derivaten.html,
 gelesen am 6. Dezember 2026, am 7. Dezember 2026 wörtlich bestätigt; Verwaltungsinformation, kein Erlass, bindet kein
Gericht) sagt allgemein: „Verluste aus der Veräußerung von Kapitalanlagen können nur mit gleichartig
besteuerten Überschüssen aus Kapitalvermögen im selben Jahr verrechnet werden.“ Das stützt das Kalenderjahr
als Grenze des Verlustausgleichs bei der Veranlagung (§ 27 Abs 8 EStG); für den automatischen Verlustausgleich der Bank
(§ 93 Abs 6) ist das nur eine Übertragung, die Seite sagt aber nichts zum offenen Rest bei der Bank am 31. Dezember (die Seite
spricht nur bei stillen Beteiligungen von einer Verrechnung „in den Folgejahren“, so auch § 27 Abs 8 Z 2
EStG). Jedes Jahr beginnt
daher im Modell mit leerem Konto (`lauf` je Jahr aufrufen, `neues_jahr_leeres_konto`); ein am Jahresende offener
Verlust bleibt nur für die Veranlagung (§ 97 Abs 2) übrig. „Zeitgleich“ ist als „vor dem nächsten Geschäft“
behandelt. Alle Beträge in Cent.

Abgefragt (Issue #85, Stand 10. 12. 2026): § 93 Abs 6 EStG schließt mit „Der Bundesminister für Finanzen wird
ermächtigt, eine Verordnung zur Durchführung dieser Bestimmung sowie zur Durchführung des § 96 Abs. 4 Z 2 zu
erlassen.“ (RIS, geltende Fassung). Im RIS (Bundesrecht, konsolidiert; Titel- und Volltextsuche nach
Verlustausgleich und Steuerreporting) fand sich keine Verordnung dazu; die einzige einschlägige Verordnung ist die
Steuerreportingverordnung (NOR40264557 bis NOR40264560), die nicht auf die Ermächtigung in § 93 Abs 6, sondern auf
§ 96 Abs 5 und § 27 Abs 8 EStG gestützt ist (BGBl. II Nr. 213/2024, Eingang der Verordnung); ihre §§ 1 bis 4 enthalten keine Regel
zum 31. Dezember für den Verlustausgleich der Bank (§ 3 Abs 3 und § 4 behandeln Quellensteuer und Fonds). VwGH (Norm
„EStG 1988 §93 Abs6“): nur Ro 2016/13/0024 (13. 9. 2017, Rechtssatz 1), eine Entscheidung zur älteren Fassung des
Abs 6 über den Steuerabzug bei Betriebseinnahmen, nicht zum Verlustausgleich; Volltextsuche (Verlustausgleich,
depotführende Stelle, Gutschrift, ab 2012) in Vwgh, Bvwg und Justiz ohne Treffer. Die Lesart Kalenderjahr bleibt
unentschieden (`jahresgrenze_beide_seiten` zeigt beide Seiten).

## Nicht modelliert

* Verluste gegen Zuwendungen von Privatstiftungen (Abs 8 Z 1, zweiter Halbsatz) und Verlustanteile
  stiller Gesellschafter (Z 2, bleibt in `Krypto.ausgleichbar` ausgeschlossen).
* Steuerabgeltung (§ 97 Abs 1), Regelbesteuerungsoption, Gutschrift zum Jahresende und Bescheinigung
  (§ 96 Abs 4 Z 2), Anrechnung ausländischer Steuer bei der Verlustausgleichsoption, Verordnung zu § 93 Abs 6.
* Derivate und Fonds im Kontomodell sind einfach Einkünfte in Cent.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 27 Abs 8, § 93 Abs 6, § 97 Abs 2 EStG | `ausgleichbar_wie_krypto`, `verlust_zuerst_dann_gewinn`, `schritt_gutschrift_hoechstens`, `option_nie_mehr_steuer`

namespace AustrianLawLean.EStG.Verlustausgleich

open Kapitalertraege Krypto KryptoAbzug

/-! ## § 27 Abs 8: Wer darf mit wem ausgleichen? -/

/-- § 27 Abs 8 Z 1, 3 und 4: Darf ein Verlust aus der Veräußerung von Wertpapieren (§ 27 Abs 3 und 4)
    mit Einkünften aus `gewinn` ausgeglichen werden? Dieselbe Regel wie für Kryptowährungen
    (Abs 4a), `Krypto.ausgleichbar` mit dem Konstruktor `Quelle.realisierung`. -/
def ausgleichbar (gewinn : Quelle) : Bool := Krypto.ausgleichbar .realisierung gewinn

/-- § 27 Abs 8 Z 4: Steuerpflichtiger Gewinnrest und Verlustrest (Cent), der nicht mit anderen
    Einkunftsarten ausgeglichen werden darf (`Krypto.ausgleich`). -/
def jahresausgleich (verlust gewinn : Nat) : Nat × Nat := Krypto.ausgleich verlust gewinn

/-- Steuer (Cent) eines Kalenderjahres: 27,5 % vom Gewinnrest; der Verlustrest bringt nichts mit. -/
def steuerJahr (verlust gewinn : Nat) : Nat := Krypto.steuer ((jahresausgleich verlust gewinn).1 : Int)

/-! ## § 93 Abs 6: Verlustausgleich durch die depotführende Stelle -/

/-- Stand der Bank beim Verlustausgleich über alle Depots eines Kunden (Cent). -/
structure Konto where
  /-- Verlust, der noch mit später erzielten Gewinnen auszugleichen ist (Z 1). -/
  verlustOffen : Nat := 0
  /-- Einbehaltene Kapitalertragsteuer, die noch nicht gutgeschrieben wurde (Z 2). -/
  kest : Nat := 0
  /-- Bisher gutgeschriebene Steuer. -/
  gutschrift : Nat := 0
  deriving DecidableEq, Repr

/-- Ein Geschäft mit Einkünften `e` (Cent, negativ ist ein Verlust). Gewinn: Z 1, Ausgleich mit dem
    offenen Verlust, auf den Rest 27,5 % Steuer. Verlust: Z 2, Gutschrift von höchstens 27,5 % des
    Verlusts aus der einbehaltenen Steuer; der durch die Gutschrift nicht verbrauchte Teil bleibt offen
    (Annahme des Modells). Z 3: ein Verlust wird nur einmal verbraucht. -/
def schritt (k : Konto) (e : Int) : Konto :=
  if 0 ≤ e then
    let g := e.toNat
    let a := min k.verlustOffen g
    { verlustOffen := k.verlustOffen - a, kest := k.kest + (g - a) * 275 / 1000,
      gutschrift := k.gutschrift }
  else
    let v := (-e).toNat
    let gs := gutschrift k.kest v
    let verbraucht :=
      if v * 275 / 1000 ≤ k.kest ∧ 0 < k.kest then v else min v ((gs * 1000 + 274) / 275)
    { verlustOffen := k.verlustOffen + (v - verbraucht), kest := k.kest - gs,
      gutschrift := k.gutschrift + gs }

/-- Alle Geschäfte in der Reihenfolge ihres Anfalls. -/
def lauf (es : List Int) : Konto := es.foldl schritt {}

/-- Z 4 lit a bis d: Ein Depot nimmt am Verlustausgleich der Bank teil, wenn es nicht betrieblich,
    nicht treuhändig, nicht mit mehreren Inhabern geführt wird und nicht pauschal ermittelte
    Anschaffungskosten (§ 93 Abs 4) zu Grunde liegen. -/
def imDepotAusgleich (betrieblich treuhaend pauschalAbs4 mehrereInhaber : Bool) : Bool :=
  !(betrieblich || treuhaend || pauschalAbs4 || mehrereInhaber)

/-! ## § 97 Abs 2: Verlustausgleichsoption -/

/-- Steuer (Cent) bei Veranlagung mit der Verlustausgleichsoption: 27,5 % vom Saldo aller Einkünfte
    aus Kapitalvermögen mit besonderem Satz, nicht unter null. -/
def steuerMitOption (saldo : Int) : Nat := Krypto.steuer saldo

/-- Erstattung der einbehaltenen Kapitalertragsteuer (Cent, `Int`: negativ wäre Nachzahlung)
    bei der Verlustausgleichsoption: einbehaltene Steuer minus Steuer aus der Veranlagung. -/
def erstattung (einbehalten : Nat) (saldo : Int) : Int := (einbehalten : Int) - steuerMitOption saldo

/-! ## Sätze -/

/-- Ein Verlust aus Aktien gleicht Dividenden aus. -/
theorem aktienverlust_gegen_dividende : ausgleichbar (.ertrag .dividende) = true := by decide

/-- Ein Verlust aus Aktien gleicht keine Sparzinsen aus (§ 27 Abs 8 Z 1). -/
theorem aktienverlust_nicht_gegen_sparzinsen :
    ausgleichbar (.ertrag .geldeinlageKreditinstitut) = false := by decide

/-- Ein Verlust aus Aktien gleicht keine Einkünfte aus, auf die der besondere Satz nicht gilt
    (Z 3), etwa Zinsen aus einem Privatdarlehen. -/
theorem aktienverlust_nicht_gegen_tarifeinkuenfte :
    ausgleichbar (.ertrag .privatdarlehen) = false := by decide

/-- Wertpapierverluste verhalten sich im Ausgleich wie Krypto-Verluste (gleiche Regel in Abs 8 Z 1). -/
theorem ausgleichbar_wie_krypto (g : Quelle) : ausgleichbar g = Krypto.ausgleichbar .realisierung g := rfl

/-- Nie gegen andere Einkunftsarten (Z 4). -/
theorem verlustrest_nie_andere_einkunftsart : ausgleichbar .andereEinkunftsart = false := by decide

/-- Der Jahresausgleich verliert nichts, und es bleibt Gewinn oder Verlust, nie beides. -/
theorem jahresausgleich_vollstaendig (v g : Nat) :
    (jahresausgleich v g).1 + v = (jahresausgleich v g).2 + g ∧
      ((jahresausgleich v g).1 = 0 ∨ (jahresausgleich v g).2 = 0) :=
  ⟨Krypto.ausgleich_summe_bleibt v g, Krypto.ausgleich_eines_null v g⟩

/-- Kein Vortrag: Ein großer Verlust im ersten Jahr (Verlustrest 1 000 Euro) senkt die Steuer des
    zweiten Jahres (Gewinn 1 000 Euro, Steuer 275 Euro) nicht. -/
theorem jahr_unabhaengig :
    (jahresausgleich 100000 0).2 = 100000 ∧ steuerJahr 0 100000 = 27500 ∧ steuerJahr 100000 100000 = 0 := by
  decide

/-- Die Gutschrift eines Verlusts beträgt höchstens 27,5 % des Verlusts, und die gutgeschriebene
    Steuer war vorher einbehalten. -/
theorem schritt_gutschrift_hoechstens (k : Konto) (e : Int) (h : e < 0) :
    (schritt k e).gutschrift - k.gutschrift ≤ (-e).toNat * 275 / 1000 ∧
      (schritt k e).gutschrift - k.gutschrift ≤ k.kest := by
  have := gutschrift_hoechstens_27_5 k.kest (-e).toNat
  have h' : ¬ 0 ≤ e := by omega
  simp only [schritt, h', ↓reduceIte]
  omega

/-- Ein Gewinn erhöht die einbehaltene Steuer nie um mehr als 27,5 % des Gewinns. -/
theorem schritt_gewinn_kest (k : Konto) (e : Int) (h : 0 ≤ e) :
    (schritt k e).kest ≤ k.kest + e.toNat * 275 / 1000 := by
  simp only [schritt, h, ↓reduceIte]
  have : (e.toNat - min k.verlustOffen e.toNat) * 275 / 1000 ≤ e.toNat * 275 / 1000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.sub_le _ _))
  omega

/-- Hilfssatz: Ein erster Verlust `v > 0` bei leerem Konto bleibt ganz offen. -/
theorem schritt_erster_verlust (v : Nat) (hv : 0 < v) :
    schritt {} (-(v : Int)) = { verlustOffen := v, kest := 0, gutschrift := 0 } := by
  have h2 : (-(-(v : Int))).toNat = v := by omega
  simp [schritt, gutschrift]
  omega

/-- Kommt zuerst ein Verlust `v` (mit `0 < v`) und dann ein Gewinn `g ≥ v`, wird ausgeglichen:
    Steuer nur auf den Rest `g - v`, keine Gutschrift. -/
theorem verlust_zuerst_dann_gewinn (v g : Nat) (hv : 0 < v) (hg : v ≤ g) :
    lauf [-(v : Int), g] = { verlustOffen := 0, kest := (g - v) * 275 / 1000, gutschrift := 0 } := by
  have e : lauf [-(v : Int), g] = schritt (schritt {} (-(v : Int))) g := rfl
  rw [e, schritt_erster_verlust v hv]
  have h0 : (0 : Int) ≤ g := by omega
  simp [schritt, h0, Nat.min_eq_left hg]

/-- Beispiel: 1 000 Euro Gewinn und 700 Euro Verlust: in beiden Reihenfolgen 82,50 Euro Steuer
    (Gewinn zuerst: 275 Euro einbehalten, 192,50 Euro gutgeschrieben; Verlust zuerst: 27,5 % von
    300 Euro). Alle Werte in Cent. -/
theorem beispiel_beide_reihenfolgen :
    (lauf [100000, -70000]).kest = 8250 ∧ (lauf [100000, -70000]).gutschrift = 19250 ∧
    (lauf [-70000, 100000]).kest = 8250 ∧ (lauf [-70000, 100000]).gutschrift = 0 := by decide

/-- Kein Vortrag im Kontomodell: Der Verlust eines Jahres (700 Euro, offen am Jahresende) wird im Folgejahr
    nicht verrechnet, weil `lauf` für das Folgejahr mit leerem Konto beginnt: 1 000 Euro Gewinn im Folgejahr
    bringen 275 Euro Steuer. -/
theorem neues_jahr_leeres_konto :
    (lauf [-70000]).verlustOffen = 70000 ∧ (lauf [100000]).kest = 27500 := by decide

/-- Die Jahresgrenze an beiden Seiten (Lesart, Issue #85): Verlust 700 Euro im Dezember und Gewinn 1 000 Euro im
    Jänner: mit Jahresgrenze 275 Euro Steuer im Folgejahr, ohne Grenze (ein durchgehender Lauf) 82,50 Euro.
    Gewinn 1 000 Euro im Dezember und Verlust 700 Euro im Jänner: mit Jahresgrenze keine Gutschrift (275 Euro
    bleiben), ohne Grenze 192,50 Euro Gutschrift. -/
theorem jahresgrenze_beide_seiten :
    (lauf [-70000]).verlustOffen = 70000 ∧ (lauf [100000]).kest = 27500 ∧
    (lauf [-70000, 100000]).kest = 8250 ∧
    (lauf [100000]).gutschrift = 0 ∧ (lauf [-70000]).gutschrift = 0 ∧
    (lauf [100000, -70000]).gutschrift = 19250 := by decide

/-- Beispiel Verlust übersteigt Gewinn: 300 Euro Gewinn, dann 2 000 Euro Verlust: Gutschrift 82,50 Euro
    (die ganze Steuer), der Rest des Verlusts bleibt offen für spätere Gewinne. -/
theorem beispiel_verlust_groesser :
    (lauf [30000, -200000]).gutschrift = 8250 ∧ (lauf [30000, -200000]).kest = 0 ∧
    0 < (lauf [30000, -200000]).verlustOffen := by decide

/-- Beispiel D aus EStR 2000 Rz 7751 (Erlass BMF-AV Nr. 66/2025), Beträge in Cent: Gewinn 100 Euro, Verlust 200 Euro,
    Gewinn 150 Euro. Die einbehaltene Steuer von 27,50 Euro wird ganz gutgeschrieben, der Verlustrest von
    100 Euro wird mit dem späteren Gewinn ausgeglichen, es bleiben 13,75 Euro Steuer. -/
theorem beispiel_estr_d :
    (lauf [10000, -20000]).gutschrift = 2750 ∧ (lauf [10000, -20000]).verlustOffen = 10000 ∧
    (lauf [10000, -20000, 15000]).kest = 1375 ∧ (lauf [10000, -20000, 15000]).verlustOffen = 0 := by decide

/-- Jedes der vier Merkmale schließt aus (Z 4 lit a bis d); sonst nimmt das Depot teil. -/
theorem depot_ausgeschlossen (b t p m : Bool) (h : b = true ∨ t = true ∨ p = true ∨ m = true) :
    imDepotAusgleich b t p m = false := by
  rcases h with h | h | h | h <;> subst h <;> simp [imDepotAusgleich]

/-- Ein gewöhnliches Depot nimmt teil. -/
theorem normales_depot_nimmt_teil : imDepotAusgleich false false false false = true := by decide

/-- Die Verlustausgleichsoption lässt nie mehr Steuer entstehen als die Besteuerung der Gewinne
    ohne Verlustabzug: Ein Verlust `v` bei einer anderen Stelle senkt den Saldo. -/
theorem option_nie_mehr_steuer (gewinn v : Nat) :
    steuerMitOption ((gewinn : Int) - v) ≤ steuerMitOption gewinn := by
  unfold steuerMitOption Krypto.steuer
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  omega

/-- Beispiel: Bank A hat 1 000 Euro Gewinn (275 Euro Kapitalertragsteuer einbehalten), Bank B einen
    Verlust von 700 Euro (keine Gutschrift, die Banken wissen nichts voneinander). Mit der Option sind
    es 82,50 Euro Steuer, 192,50 Euro werden erstattet. Ohne Option bleiben die 275 Euro. -/
theorem beispiel_option_zwei_banken :
    steuerMitOption (100000 - 70000) = 8250 ∧ erstattung 27500 (100000 - 70000) = 19250 := by decide

end AustrianLawLean.EStG.Verlustausgleich
