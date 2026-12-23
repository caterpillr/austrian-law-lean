import AustrianLawLean.GrEStG.Uebergang
import AustrianLawLean.GrEStG.Betriebsfreibetrag
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer: Wohnstätte unter Ehegatten und eingetragenen Partnern (GrEStG § 3 Abs 1 Z 7 und 7a)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0, Grunderwerbsteuergesetz 1987 (Gesetzesnummer `10004531`): § 3 (`NOR40269927`), § 18
(`NOR40273550`). Ältere Fassungen des § 3: 2014 (`NOR40162263`), 1. Jänner 2016 bis 14. August 2018 (`NOR40178349`, ohne die Schenkung auf den
Todesfall in Z 7a), 15. August 2018 bis 31. Dezember 2019 (`NOR40205217`, erstmals mit ihr).

Zitate:
* **§ 3 Abs 1 Z 7 GrEStG:** „Erwerbe eines Grundstückes unter Lebenden durch den Ehegatten oder eingetragenen Partner unmittelbar zum Zwecke der
  gleichteiligen Anschaffung oder Errichtung einer Wohnstätte zur Befriedigung des dringenden Wohnbedürfnisses der Ehegatten oder eingetragenen
  Partner, soweit die Wohnnutzfläche 150 m² nicht übersteigt. Die Steuerbefreiung tritt außer Kraft, wenn diese Wohnstätte nicht unter Aufgabe der
  Rechte an der bisherigen Ehewohnung oder der gemeinsamen Wohnung der eingetragenen Partner innerhalb von drei Monaten ab Übergabe zur
  Befriedigung des dringenden Wohnbedürfnisses bezogen und ohne Änderung der Eigentumsverhältnisse weitere fünf Jahre benützt wird; wird die
  Wohnstätte erst errichtet, muss die Benutzung zur Befriedigung des dringenden Wohnbedürfnisses innerhalb von drei Monaten ab Fertigstellung,
  längstens jedoch innerhalb von acht Jahren nach vertraglicher Begründung des Miteigentums – bei schon bestehendem, nicht nach dieser Bestimmung
  steuerfrei erworbenem Miteigentum ab Einreichung des Ansuchens um Erteilung der Baubewilligung – erfolgen; Umstände, die zur Nacherhebung der
  Steuer führen, sind innerhalb eines Monats nach ihrem Eintritt dem Finanzamt Österreich anzuzeigen,“
* **§ 3 Abs 1 Z 7 GrEStG, Fassung 2014 und 2015** (gekürzt): „[…] unmittelbar zum Zwecke der gleichteiligen Anschaffung oder Errichtung einer
  Wohnstätte mit höchstens 150 m² Wohnnutzfläche zur Befriedigung des dringenden Wohnbedürfnisses der Ehegatten oder eingetragenen Partner, wenn
  die Steuer nach § 4 Abs. 2 Z 1 lit. a zu berechnen ist.“
* **§ 3 Abs 1 Z 7a GrEStG:** „der Erwerb einer Wohnstätte oder eines Anteiles an dieser – durch Erbanfall, – durch Vermächtnis, – durch Erfüllung
  eines Pflichtteilsanspruchs, wenn die Leistung an Erfüllung Statt vor Beendigung des Verlassenschaftsverfahrens vereinbart wird, – durch Schenkung
  auf den Todesfall oder – gemäß § 14 Abs. 1 Z 1 WEG durch den Ehegatten oder eingetragenen Partner, wenn das Grundstück dem Erwerber im Zeitpunkt
  des Todes als Hauptwohnsitz gedient hat und soweit die Wohnnutzfläche 150 m² nicht übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: »GrEStG 1987 §3 Abs1 Z7« und »Z7a« (je 0 Treffer in den VwGH-Rechtssätzen), die 49 VwGH- und 3 VfGH-Rechtssätze
zu § 3 sowie die Volltextsuchen »'§ 3 Abs. 1 Z 7a' UND GrEStG« (0 Treffer) und »'§ 3 Abs. 1 Z 7' UND GrEStG« (2 Treffer). Zur Aufteilung bei mehr
als 150 m² nach geltendem Recht wurde keine Entscheidung gefunden; die Aufteilung nach dem Flächenverhältnis ist eine Lesart (Annahmen).

## Materialien

ErläutRV 190 BlgNR 26. GP, Zu Art 6 Z 2 (zur Fassung ab 15. August 2018): Bei Schenkungen auf den Todesfall zwischen Ehepartnern oder eingetragenen
Partnern ‚kann derzeit weder die Befreiung des § 3 Abs. 1 Z 7 GrEStG 1987 noch jene des § 3 Abs. 1 Z 7a GrEStG 1987 […] beansprucht werden‘; die
Novelle schließt diese ‚offensichtliche Gesetzeslücke‘.

## Spannungen

**Wortlautfragen:**
* Ist die Wohnung schon die Ehewohnung, gibt es keine „bisherige Ehewohnung“, deren Rechte aufzugeben wären. Ob die Übertragung der Hälfte an den
  Ehegatten eine „Anschaffung“ ist, entscheidet das Modell nicht; es ist eine Wertung.

## Befunde

* **Über 150 m² bleibt ein Teil befreit (`ueber_150_anteilig`):** Seit 2016 („soweit“), davor nichts (`vor_2016_alles_oder_nichts`).
* **Nur Ehegatten und eingetragene Partner (`lebensgefaehrten_nicht`).**
* **Die Befreiung kann wegfallen (`einzug_und_fuenf_jahre`).**

**Annahmen:** Beträge in Cent, Flächen in Quadratmetern. Über 150 m² wird der befreite Wert im Verhältnis 150 zur Wohnnutzfläche angesetzt
(abgerundet). Wann das dringende Wohnbedürfnis vorliegt, ist eine Wertung. Die Schenkung auf den Todesfall steht erst seit dem 15. August 2018 in
Z 7a; bei Tod davor ist sie nicht befreit: Die Aufzählung der Fassung 2016 ist abschließend, § 18 Abs 2p Satz 2 setzt genau diese in Kraft, und die
Materialien sagen, die Befreiung könne nicht beansprucht werden. Eine Analogie zum Vermächtnis ist nicht gerechnet. Beim Tod entsteht die
Steuerschuld der Schenkung auf den Todesfall (§ 8 Abs 3), darum zählt für die Änderung 2018 der Todestag. Die fünf Jahre enden wie bei Z 2
(`Betriebsfreibetrag.innerhalbFuenfJahren`, § 108 Abs 3 BAO offen). Die Aufgabe der Rechte ist erst mit Ablauf der Dreimonatsfrist geschuldet; bis
dahin ist ein fehlender Verzicht offen.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026: siehe Paketbericht `reviews/2026-12-23-grestg-paket-2.md`.

## Nicht modelliert

* Z 7 nach den Fassungen vor dem 1. Juni 2014.
* Was die Ehescheidung oder der Tod eines Partners innerhalb der fünf Jahre bedeutet; der Gesetzestext nennt nur die Eigentumsverhältnisse und die
  Benützung.
* Die Höhe der nachzuerhebenden Steuer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 Abs 1 Z 7 und 7a GrEStG (Wohnstätte unter Ehegatten und eingetragenen Partnern, 150 m²), § 18 Abs 2p | `ueber_150_anteilig`, `vor_2016_alles_oder_nichts`, `lebensgefaehrten_nicht`, `einzug_und_fuenf_jahre`

namespace AustrianLawLean.GrEStG.Ehewohnung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)
open AustrianLawLean.GrEStG.Uebergang (neu)

/-- Verhältnis zum Übergeber oder Erblasser. -/
inductive Partner where
  | ehegatte
  | eingetragenerPartner
  | andere
  deriving DecidableEq, Repr

/-- Ergebnis: der befreite Teil des Werts (Cent). -/
inductive Befreiung where
  | nichtGerechnet
  | keine
  | offen
  | befreit (cent : Nat)
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 7 und 7a: „soweit die Wohnnutzfläche 150 m² nicht übersteigt“: der befreite Teil des Werts. -/
def bisZur150 (wert flaeche : Nat) : Nat := if flaeche ≤ 150 then wert else wert * 150 / flaeche

private def anwenden (w : Wertung) (betrag : Nat) : Befreiung :=
  match w with
  | .ja => .befreit betrag
  | .nein => .keine
  | .offen => .offen

/-! ## Z 7: unter Lebenden -/

/-- Ein Erwerb unter Lebenden. -/
structure Erwerb where
  partner : Partner
  /-- Unmittelbar zum Zweck der gleichteiligen Anschaffung oder Errichtung einer Wohnstätte? -/
  unmittelbarGleichteilig : Wertung
  /-- Dient sie zur Befriedigung des dringenden Wohnbedürfnisses beider? -/
  dringendesWohnbeduerfnis : Wertung
  /-- Wohnnutzfläche in m². -/
  flaeche : Nat
  /-- Wert des erworbenen Anteils (Cent). -/
  wert : Nat
  /-- Nur für die Fassung 2014 und 2015: ist die Steuer nach § 4 Abs 2 Z 1 lit a zu berechnen? -/
  alteBemessungZ1a : Wertung
  verwirklicht : Datum
  steuerschuld : Datum
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 7: die Befreiung. Ab 2016 (§ 18 Abs 2p) „soweit“, davor (ab 1. Juni 2014, § 18 Abs 2m) nur bis 150 m² und nur, wenn die Steuer nach
    § 4 Abs 2 Z 1 lit a zu berechnen ist.
    @key 10004531/p3/abs1/z7/satz1 -/
def z7 (e : Erwerb) : Befreiung :=
  if e.partner = .andere then .keine
  else
    let zweck := Wertung.und e.unmittelbarGleichteilig e.dringendesWohnbeduerfnis
    if neu .reform2016 ⟨some e.verwirklicht, none, none, none, none⟩ = some true then anwenden zweck (bisZur150 e.wert e.flaeche)
    else if neu .reform2014 ⟨some e.verwirklicht, some e.steuerschuld, none, none, none⟩ = some true then
      anwenden (Wertung.und zweck (Wertung.und (.ofBool (decide (e.flaeche ≤ 150))) e.alteBemessungZ1a)) e.wert
    else .nichtGerechnet

/-! ## Wegfall (Z 7 Satz 2) -/

/-- Anschaffung oder Errichtung. -/
inductive Erwerbsart where
  /-- Fertige Wohnstätte; die Angabe: Tag der Übergabe. -/
  | anschaffung (uebergabe : Datum)
  /-- Erst zu errichten: Tag der Fertigstellung und Beginn der acht Jahre (vertragliche Begründung des Miteigentums, bei schon bestehendem nicht
      steuerfrei erworbenem Miteigentum die Einreichung des Bauansuchens). -/
  | errichtung (fertigstellung achtJahreAb : Datum)
  deriving DecidableEq, Repr

/-- Der letzte Tag, an dem die Benutzung beginnen kann: drei Monate ab Übergabe bzw. Fertigstellung, bei Errichtung höchstens acht Jahre (§ 108 BAO).
    @key 10004531/p3/abs1/z7/satz2 -/
def einzugsFristEnde (k : Kalender) : Erwerbsart → Tag
  | .anschaffung u => BAO.Fristen.fristEnde k (.monate 3) u
  | .errichtung f a => min (BAO.Fristen.fristEnde k (.monate 3) f) (BAO.Fristen.fristEnde k (.jahre 8) a)

/-- Wurde die Frist zum Bezug versäumt? `bezug`: Tag, ab dem die Wohnstätte benützt wird, `none`: noch nicht. `heute`: Prüfungstag. Solange die Frist
    läuft und noch nicht bezogen wurde, ist es offen. -/
def bezugVersaeumt (k : Kalender) (art : Erwerbsart) (bezug : Option Datum) (heute : Datum) : Wertung :=
  match bezug with
  | some b => .ofBool (decide (einzugsFristEnde k art < b.toTag))
  | none => if einzugsFristEnde k art < heute.toTag then .ja else .offen

/-- Wurde die weitere fünfjährige Benützung ohne Änderung der Eigentumsverhältnisse verkürzt? `ende`: Tag, an dem die Benützung oder das
    Eigentumsverhältnis endet; `none`: beides dauert an. Vom rechnerischen letzten Tag bis zum nächsten nicht freien Tag bleibt es offen (wie
    bei Z 2, § 108 Abs 3 BAO). -/
def fuenfJahreVerkuerzt (k : Kalender) (bezug : Datum) (ende : Option Datum) : Wertung :=
  match ende with
  | none => .nein
  | some e =>
      if Datum.lt e (Datum.plusJahre bezug 5) then .ja
      else match Betriebsfreibetrag.innerhalbFuenfJahren k bezug e with
        | .nein => .nein
        | _ => .offen

/-- § 3 Abs 1 Z 7 Satz 2: Fällt die Befreiung weg? Wegen versäumten Bezugs, fehlender Aufgabe der Rechte an der bisherigen Ehewohnung (bis zum
    Prüfungstag bzw. bis zum Fristende aufgegeben?) oder verkürzter Benützung. Solange die Dreimonatsfrist läuft, führt die noch fehlende Aufgabe nur zu
    offen. Letzter Tag der Anzeige: `Betriebsfreibetrag.anzeigeFristEnde`. -/
def wegfall (k : Kalender) (art : Erwerbsart) (bezug ende : Option Datum) (aufgabeBisherigerRechte : Wertung) (heute : Datum) : Wertung :=
  let fehlendeAufgabe :=
    if heute.toTag ≤ einzugsFristEnde k art then Wertung.und (Wertung.nicht aufgabeBisherigerRechte) .offen
    else Wertung.nicht aufgabeBisherigerRechte
  Wertung.oder (bezugVersaeumt k art bezug heute)
    (Wertung.oder fehlendeAufgabe
      (match bezug with
       | some b => fuenfJahreVerkuerzt k b ende
       | none => .nein))

/-! ## Z 7a: beim Tod -/

/-- Der Weg, auf dem der überlebende Partner erwirbt. -/
inductive Todeserwerb where
  | erbanfall
  | vermaechtnis
  /-- Erfüllung eines Pflichtteilsanspruchs; die Angabe: Leistung an Erfüllung Statt vor Beendigung des Verlassenschaftsverfahrens vereinbart. -/
  | pflichtteil (vorBeendigungVereinbart : Bool)
  | schenkungAufDenTodesfall
  /-- § 14 Abs 1 Z 1 WEG (Anwachsung an den überlebenden Partner der Eigentümerpartnerschaft). -/
  | weg14
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 7a: Die Schenkung auf den Todesfall steht seit dem 15. August 2018 in der Aufzählung (§ 18 Abs 2r); bei Tod davor nicht.
    @key 10004531/p3/abs1/z7a/strich1, 10004531/p3/abs1/z7a/strich2, 10004531/p3/abs1/z7a/strich3, 10004531/p3/abs1/z7a/strich4,
    @key 10004531/p3/abs1/z7a/strich5 -/
def erwerbswegUmfasst (w : Todeserwerb) (tod : Datum) : Wertung :=
  match w with
  | .erbanfall => .ja
  | .vermaechtnis => .ja
  | .pflichtteil v => .ofBool v
  | .schenkungAufDenTodesfall => .ofBool (neu .jahressteuergesetz2018 ⟨none, some tod, none, none, none⟩ == some true)
  | .weg14 => .ja

/-- § 3 Abs 1 Z 7a: Erwerb durch den Ehegatten oder eingetragenen Partner, wenn das Grundstück ihm im Zeitpunkt des Todes als Hauptwohnsitz gedient
    hat, soweit die Wohnnutzfläche 150 m² nicht übersteigt. Vor 2016 nicht gerechnet (§ 18 Abs 2p Satz 2).
    @key 10004531/p3/abs1/z7a/satz1, 10004531/p3/abs1/z7a/s1 -/
def z7a (partner : Partner) (weg : Todeserwerb) (hauptwohnsitzBeimTod : Bool) (flaeche wert : Nat) (tod : Datum) : Befreiung :=
  if neu .befreiungZ7a2016 ⟨none, none, none, some tod, none⟩ ≠ some true then .nichtGerechnet
  else if partner = .andere || !hauptwohnsitzBeimTod then .keine
  else anwenden (erwerbswegUmfasst weg tod) (bisZur150 wert flaeche)

/-! ## Sätze -/

private def schenkung (p : Partner) (fl : Nat) (verwirklicht : Datum) : Erwerb :=
  ⟨p, .ja, .ja, fl, 30000000, .ja, verwirklicht, verwirklicht⟩

/-- Befund (seit 2016): Bei 200 m² sind drei Viertel des Werts befreit; bis 150 m² alles. -/
theorem ueber_150_anteilig :
    z7 (schenkung .ehegatte 200 ⟨2026, 3, 1⟩) = .befreit 22500000 ∧ z7 (schenkung .ehegatte 150 ⟨2026, 3, 1⟩) = .befreit 30000000 ∧
    z7 (schenkung .eingetragenerPartner 151 ⟨2026, 3, 1⟩) = .befreit 29801324 := by
  decide

/-- Befund (Fassung 2014 und 2015): 151 m² sind gar nicht befreit, und es kommt auf die alte Bemessung an; vor dem 1. Juni 2014 nicht gerechnet. -/
theorem vor_2016_alles_oder_nichts :
    z7 (schenkung .ehegatte 151 ⟨2015, 12, 31⟩) = .keine ∧ z7 (schenkung .ehegatte 150 ⟨2015, 12, 31⟩) = .befreit 30000000 ∧
    z7 { schenkung .ehegatte 150 ⟨2015, 12, 31⟩ with alteBemessungZ1a := .nein } = .keine ∧
    z7 (schenkung .ehegatte 150 ⟨2014, 5, 31⟩) = .nichtGerechnet ∧
    z7 (schenkung .ehegatte 151 ⟨2016, 1, 1⟩) = .befreit 29801324 := by
  decide

/-- Befund: Lebensgefährten sind weder von Z 7 noch von Z 7a erfasst. -/
theorem lebensgefaehrten_nicht :
    z7 (schenkung .andere 100 ⟨2026, 3, 1⟩) = .keine ∧
    z7a .andere .erbanfall true 100 1000 ⟨2026, 3, 1⟩ = .keine := by
  decide

/-- Befund (Z 7a): Hauptwohnsitz beim Tod ist nötig; Pflichtteil nur vor Beendigung des Verfahrens; Schenkung auf den Todesfall erst ab 15. August 2018. -/
theorem z7a_bedingungen :
    z7a .ehegatte .erbanfall true 150 1000 ⟨2026, 3, 1⟩ = .befreit 1000 ∧
    z7a .ehegatte .erbanfall false 150 1000 ⟨2026, 3, 1⟩ = .keine ∧
    z7a .ehegatte (.pflichtteil false) true 150 1000 ⟨2026, 3, 1⟩ = .keine ∧
    z7a .eingetragenerPartner (.pflichtteil true) true 300 1000 ⟨2026, 3, 1⟩ = .befreit 500 ∧
    z7a .ehegatte .schenkungAufDenTodesfall true 100 1000 ⟨2018, 8, 14⟩ = .keine ∧
    z7a .ehegatte .schenkungAufDenTodesfall true 100 1000 ⟨2018, 8, 15⟩ = .befreit 1000 ∧
    z7a .ehegatte .vermaechtnis true 100 1000 ⟨2015, 12, 31⟩ = .nichtGerechnet ∧
    z7a .ehegatte .weg14 true 100 1000 ⟨2016, 1, 1⟩ = .befreit 1000 := by
  decide

/-- Befund (Wegfall): Übergabe am 2. März 2026, Bezug bis zum 2. Juni 2026; bei Errichtung zählen drei Monate ab Fertigstellung, höchstens acht Jahre.
    Nutzung oder Eigentum vor Ablauf der fünf Jahre beendet: die Befreiung fällt weg. -/
theorem einzug_und_fuenf_jahre :
    einzugsFristEnde kalender2026 (.anschaffung ⟨2026, 3, 2⟩) = tagNr 2026 6 2 ∧
    bezugVersaeumt kalender2026 (.anschaffung ⟨2026, 3, 2⟩) (some ⟨2026, 6, 2⟩) ⟨2026, 7, 1⟩ = .nein ∧
    bezugVersaeumt kalender2026 (.anschaffung ⟨2026, 3, 2⟩) (some ⟨2026, 6, 3⟩) ⟨2026, 7, 1⟩ = .ja ∧
    bezugVersaeumt kalender2026 (.anschaffung ⟨2026, 3, 2⟩) none ⟨2026, 4, 1⟩ = .offen ∧
    bezugVersaeumt kalender2026 (.anschaffung ⟨2026, 3, 2⟩) none ⟨2026, 6, 3⟩ = .ja ∧
    einzugsFristEnde kalender2026 (.errichtung ⟨2026, 8, 3⟩ ⟨2018, 8, 3⟩) = tagNr 2026 8 3 ∧
    fuenfJahreVerkuerzt kalender2026 ⟨2026, 4, 1⟩ (some ⟨2031, 3, 31⟩) = .ja ∧ fuenfJahreVerkuerzt kalender2026 ⟨2026, 4, 1⟩ (some ⟨2031, 4, 1⟩) = .offen ∧
    fuenfJahreVerkuerzt kalender2026 ⟨2026, 4, 1⟩ (some ⟨2031, 4, 2⟩) = .nein ∧ fuenfJahreVerkuerzt kalender2026 ⟨2026, 4, 1⟩ none = .nein ∧
    wegfall kalender2026 (.anschaffung ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) none .ja ⟨2026, 7, 1⟩ = .nein ∧
    wegfall kalender2026 (.anschaffung ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) none .nein ⟨2026, 7, 1⟩ = .ja ∧
    wegfall kalender2026 (.anschaffung ⟨2026, 3, 2⟩) none none .nein ⟨2026, 6, 2⟩ = .offen ∧
    wegfall kalender2026 (.anschaffung ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) none .nein ⟨2026, 6, 2⟩ = .offen ∧
    wegfall kalender2026 (.anschaffung ⟨2026, 3, 2⟩) none none .ja ⟨2026, 6, 3⟩ = .ja ∧
    wegfall kalender2026 (.anschaffung ⟨2026, 3, 2⟩) (some ⟨2026, 4, 1⟩) none .nein ⟨2026, 6, 3⟩ = .ja ∧
    fuenfJahreVerkuerzt kalender2026 ⟨2026, 3, 1⟩ (some ⟨2031, 3, 3⟩) = .offen ∧
    fuenfJahreVerkuerzt kalender2026 ⟨2026, 3, 1⟩ (some ⟨2031, 3, 4⟩) = .nein := by
  decide

/-- Grenzfälle: Ohne dringendes Wohnbedürfnis oder ohne den Zweck nichts; wurde vor Juni 2014 verwirklicht und entsteht die Schuld danach, gilt die
    Fassung 2014; die drei Monate ab Fertigstellung binden vor den acht Jahren; am letzten Tag ist der Bezug noch offen; das Vermächtnis zählt. -/
theorem grestg_ehewohnung_grenzen :
    z7 { schenkung .ehegatte 100 ⟨2026, 3, 1⟩ with dringendesWohnbeduerfnis := .nein } = .keine ∧
    z7 { schenkung .ehegatte 100 ⟨2014, 5, 31⟩ with steuerschuld := ⟨2014, 6, 1⟩ } = .befreit 30000000 ∧
    einzugsFristEnde kalender2026 (.errichtung ⟨2026, 3, 2⟩ ⟨2025, 3, 3⟩) = tagNr 2026 6 2 ∧
    bezugVersaeumt kalender2026 (.anschaffung ⟨2026, 3, 2⟩) none ⟨2026, 6, 2⟩ = .offen ∧
    z7a .ehegatte .vermaechtnis true 100 1000 ⟨2026, 3, 1⟩ = .befreit 1000 := by
  decide

end AustrianLawLean.GrEStG.Ehewohnung
