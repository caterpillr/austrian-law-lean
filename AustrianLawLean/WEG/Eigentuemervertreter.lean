import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WEG.Eigentuemergemeinschaft
import AustrianLawLean.WEG.Verwaltervertrag
import AustrianLawLean.WEG.Verwaltung

/-!
# Eigentümervertreter, vorläufiger Verwalter, Gemeinschaftsordnung (§§ 22, 23, 26 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 22 (`NOR40240613`), § 23 (`NOR40029908`), § 26 (`NOR40029911`).

Zitate:
* **§ 22 WEG 2002:**
  * § 22 Abs 1 Satz 1: „Die Eigentümergemeinschaft kann aus dem Kreis der Wohnungseigentümer eine natürliche Person mit deren Zustimmung zum Eigentümervertreter bestellen.“
  * § 22 Abs 1 Satz 2: „Der Eigentümervertreter vertritt die Eigentümergemeinschaft gegenüber dem bestellten Verwalter, soweit dieser die Belange der Gemeinschaft wegen widerstreitender eigener Interessen - wie etwa im Fall einer gerichtlichen oder außergerichtlichen Auseinandersetzung zwischen ihm und der Gemeinschaft - nicht ausreichend wahrnehmen kann, sowie in dem von der Interessenkollision betroffenen Geschäftsbereich auch gegenüber Dritten.“
  * § 22 Abs 1 Satz 3: „Die Funktion des Eigentümervertreters endet spätestens zwei Jahre nach seiner Bestellung; eine Wiederbestellung ist jedoch zulässig.“
  * § 22 Abs 2 Satz 1: „Der Eigentümervertreter hat Weisungen der Mehrheit der Wohnungseigentümer (§ 24 Abs. 4) zu befolgen, soweit diese nicht gesetzwidrig sind.“
  * § 22 Abs 2 Satz 2: „Im Rahmen der Vertretung der Eigentümergemeinschaft ist er auch zur Bestellung eines berufsmäßigen Parteienvertreters befugt.“
  * § 22 Abs 2 Satz 3: „Für die Ersichtlichmachung des Eigentümervertreters im Grundbuch und deren Löschung gelten § 19 zweiter Satz und § 21 Abs. 4 entsprechend.“
* **§ 23 WEG 2002:**
  * § 23 Satz 1: „Ist kein Verwalter bestellt, so kann sowohl ein Wohnungseigentümer als auch ein Dritter, der ein berechtigtes Interesse an einer wirksamen Vertretung der Eigentümergemeinschaft hat, die gerichtliche Bestellung eines vorläufigen Verwalters beantragen.“
  * § 23 Satz 2: „Bis zu dieser Entscheidung gilt der im Grundbuch erstgenannte Wohnungseigentümer als Zustellbevollmächtigter.“
  * § 23 Satz 3: „Die Vertretungsbefugnis des vorläufigen Verwalters endet mit der Bestellung eines Verwalters durch die Gemeinschaft.“
* **§ 26 WEG 2002:**
  * § 26 Abs 1 Satz 1: „Sämtliche Wohnungseigentümer können eine Vereinbarung über die Einrichtung bestimmter Funktionen innerhalb der Eigentümergemeinschaft oder über die Willensbildung treffen.“
  * § 26 Abs 1 Satz 2: „Eine solche Vereinbarung ist rechtswirksam, wenn sie schriftlich geschlossen wird und soweit sie nicht zwingenden Grundsätzen dieses Bundesgesetzes widerspricht.“
  * § 26 Abs 1 Satz 3: „Die mit einer solchen Funktion betrauten Wohnungseigentümer können nicht mit Vertretungsbefugnis ausgestattet werden.“
  * § 26 Abs 2 Satz 1: „Die Gemeinschaftsordnung wird durch den Wechsel eines Wohnungseigentümers nicht berührt.“
  * § 26 Abs 2 Satz 2: „Sie ist, sofern die Unterschrift auch nur eines Wohnungseigentümers öffentlich beglaubigt ist, auf Antrag dieses oder eines anderen Wohnungseigentümers im Grundbuch ersichtlich zu machen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 22 (1), § 23 (6), § 26 (1). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* § 23, OGH **RS0134139** (`ECLI:AT:OGH0002:2022:RS0134139`, 5Ob84/22x; 2022-09-19): »Ein Verwalter einer Liegenschaft, der vom Gericht zum vorläufigen Verwalter gemäß § 23 WEG bestellt wurde und in dieser Funktion für die Eigentümergemeinschaft tätig war, kann jedenfalls bei – wie hier – dargelegten wichtigen Gründen seine Enthebung aus dieser Position durch das Gericht beantragen.« (Antrag auf Enthebung).
* § 23, OGH **RS0119531** (`ECLI:AT:OGH0002:2004:RS0119531`, 5Ob69/04i; 5Ob277/05d; 5Ob65/09h; 5Ob204/17m; 2018-03-13): »Während eines Beschlussanfechtungsverfahrens im Hinblick auf die ordentliche Kündigung eines Verwalters kann kein vorläufiger Verwalter gemäß § 23 WEG 2002 bestellt werden.« (keine Bestellung während der Anfechtung der Kündigung).
* § 23 Satz 2, OGH **RS0118609** (`ECLI:AT:OGH0002:2004:RS0118609`, 5Ob282/03m; 5Ob259/04f; 2004-12-07): »Der im Grundbuch erstgenannte Miteigentümer und Wohnungseigentümer ist zur Empfangnahme eines Gerichtsbriefs, nicht aber zu sonstigen Vertretungshandlungen bevollmächtigt.« (nur Empfang).
* § 26 Abs 1, OGH **RS0131554** (`ECLI:AT:OGH0002:2017:RS0131554`, 5Ob19/17f; 2017-06-27): »Aus der normierten Bindung der Rechtsnachfolger, der Möglichkeit der Ersichtlichmachung im Grundbuch und auch aus den verschärften Form- und Mehrheitserfordernissen lässt sich schließen, dass die Beschlussfassung über eine einzelne konkrete Maßnahme nicht der Gegenstand einer Gemeinschaftsordnung sein kann. Deren Regelungsgehalt muss vielmehr genereller Natur sein, also über den Willensbildungsvorgang in einer einzelnen Angelegenheit hinaus gehen und das Verfahren zur Willensbildung als solches zum Gegenstand haben.« (Einzelmaßnahme kein Gegenstand).

Nicht übernommen:
* RS0125004 (§ 22, Barauslagen eines Haussprechers, vor dem WEG 2002 bestellt): betrifft Aufwendungen der Verwaltung und Weisungen an den Verwalter, nicht den Eigentümervertreter.
* RS0105715 (§ 23, § 26 Abs 2 Z 2 WEG 1975, Gehör vor der Bestellung): Verfahren des früheren Rechts.
* RS0118614 (§ 23, § 17 Abs 5 WEG 1975, Vorgehen bei Mangel der Vertretung nach § 6 ZPO): Verfahren des früheren Rechts.
* RS0122296 (Beauftragung Dritter durch die Mehrheit): bei § 18 gerechnet (`Eigentuemergemeinschaft.beauftragungNichtAusgeschlossen`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 26 Abs 1 Satz 3 verbietet, betraute Wohnungseigentümer mit Vertretungsbefugnis auszustatten; RS0122296 lässt eine eng begrenzte Beauftragung durch die Mehrheit zu (zu § 18). Ob sich beides überschneidet, entscheidet das Modell nicht.
* § 26 Abs 1 Satz 2 nennt die Schriftform als Voraussetzung in einem ‚wenn‘-Satz; der Fall ohne Schriftform ist hier ‚offen‘.
* § 22 Abs 1 Satz 1: Ob andere als die genannten Personen bestellt werden können, sagt der Satz nicht.

## Befunde

* **Bestellung und Ende (`bestellbar22_beispiele`, `Eigentuemervertreter.funktion_beispiele`):** natürliche Person aus dem Kreis der Wohnungseigentümer mit Zustimmung; die Funktion endet spätestens zwei Jahre nach der Bestellung.
* **Kollision (`vertritt22_beispiele`, `vertritt22_dritter_nur_vertreter`).**
* **Gesetzwidrige Teile einer Weisung (`weisungsteile_beispiele`).**
* **Ersichtlichmachung und Löschung (`ersichtlichmachung22_beispiele`, `loeschung22_beispiele`).**
* **Vorläufiger Verwalter (`Eigentuemervertreter.antrag23_beispiele`, `zustellung23_beispiele`).**
* **Gemeinschaftsordnung (`Eigentuemervertreter.ordnung_beispiele`).**

**Annahmen:** Am Jahrestag der Bestellung besteht die Funktion noch (§ 902 ABGB, Ende mit Ablauf des Tages); die Höchstfrist ist Zeitablauf und wird nicht verschoben. Beim Verweis in § 22 Abs 2 Satz 3 tritt der Eigentümervertreter an die Stelle des Verwalters.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 76 Mutanten, 73 gültig, 73 getötet, 0 überlebt, 3 ungültig. Ohne brechenden Mutanten: die Sätze über unerhebliche Umstände, die Löschung der Unterschrift und `ersichtlichmachung22_beispiele`; die vom Werkzeug nicht erreichten Definitionen (`Eigentuemervertreter.ersichtlichmachung22`, `ordnungGilt`) fallen mit von Hand gesetzten Mutanten. Vertauschte Felder, die beide verlangt sind, sind gleichwertig.

## Nicht modelliert

* Die Zweckmäßigkeit der Bestellung und das Verfahren des Gerichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 23, 26 WEG 2002, OGH RS0134139, RS0119531, RS0118609, RS0131554 | `bestellbar22_beispiele`, `Eigentuemervertreter.funktion_beispiele`, `vertritt22_dritter_nur_vertreter`, `weisungsteile_beispiele`, `Eigentuemervertreter.antrag23_beispiele`, `zustellung23_beispiele`, `Eigentuemervertreter.ordnung_beispiele`

namespace AustrianLawLean.WEG.Eigentuemervertreter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 22: Eigentümervertreter -/

/-- Wer zum Eigentümervertreter bestellt werden soll. -/
structure Kandidat22 where
  natuerlich : Bool
  wohnungseigentuemer : Bool
  zustimmung : Bool
  /-- Schon früher einmal bestellt. -/
  frueherBestellt : Bool

/-- § 22 Abs 1 Satz 1 und 3 zweiter Halbsatz: Natürliche Person aus dem Kreis der Wohnungseigentümer mit Zustimmung; ein früheres Mal hindert nicht
    (Wiederbestellung zulässig). Fehlt eine Voraussetzung, sagt der Satz nichts (`offen`).

    @key p22/abs1/satz1 -/
def bestellbar22 (k : Kandidat22) : Wertung :=
  if k.natuerlich && k.wohnungseigentuemer && k.zustimmung then .ja else .offen

/-- Wiederbestellung ist zulässig: die frühere Bestellung ändert nichts. -/
theorem bestellbar22_wiederbestellung (k : Kandidat22) :
    bestellbar22 { k with frueherBestellt := true } = bestellbar22 { k with frueherBestellt := false } := rfl

/-- Alle drei Voraussetzungen; jede fehlende lässt offen. -/
theorem bestellbar22_beispiele :
    bestellbar22 ⟨true, true, true, false⟩ = .ja ∧ bestellbar22 ⟨true, true, true, true⟩ = .ja ∧
    bestellbar22 ⟨false, true, true, false⟩ = .offen ∧ bestellbar22 ⟨true, false, true, false⟩ = .offen ∧
    bestellbar22 ⟨true, true, false, false⟩ = .offen := by decide

/-- § 22 Abs 1 Satz 3 erster Halbsatz: Der letzte Tag, an dem die Funktion noch besteht: zwei Jahre nach der Bestellung. -/
def funktionEndeSpaetestens (bestellung : Datum) : Datum := Datum.plusJahre bestellung 2

/-- § 22 Abs 1 Satz 3: Besteht die Funktion am Tag `heute` noch? Nach dem spätesten Ende nicht; ein früheres Ende (anderer Grund) ist Eingabe.

    @key p22/abs1/satz3 -/
def funktionBesteht (bestellung heute : Datum) (vorherBeendet : Bool) : Bool :=
  !vorherBeendet && Datum.le heute (funktionEndeSpaetestens bestellung)

/-- Am Jahrestag noch, am nächsten Tag nicht mehr; 29. Februar wird zum 28. -/
theorem funktion_beispiele :
    funktionBesteht ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ false = true ∧ funktionBesteht ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ false = false ∧
    funktionBesteht ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ true = false ∧ funktionEndeSpaetestens ⟨2028, 2, 29⟩ = ⟨2030, 2, 28⟩ := by decide

/-- Gegenüber wem vertreten wird. -/
inductive Gegenueber22 where
  | verwalter
  | dritter
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Satz 2: Gegenüber dem Verwalter, soweit dieser die Belange wegen widerstreitender Interessen nicht ausreichend wahrnehmen kann (`kollision`);
    in dem davon betroffenen Geschäftsbereich (`betroffen`) auch gegenüber Dritten. Außerhalb sagt der Satz nichts (`offen`). Unterschied zu
    `Eigentuemergemeinschaft.vertreter`: Dort bündelt `imKollisionsbereich` auch im Verhältnis zum Verwalter das ‚soweit‘; wer dort das Verhältnis zum
    Verwalter mit bejahter Kollision rechnet, muss den Parameter `true` setzen, während `betroffen` hier nur Dritte betrifft.

    @key p22/abs1/satz2 -/
def vertritt22 (g : Gegenueber22) (kollision : Wertung) (betroffen : Bool) : Wertung :=
  match g with
  | .verwalter => if kollision = .ja then .ja else .offen
  | .dritter => if kollision = .ja ∧ betroffen = true then .ja else .offen

/-- Ohne bejahte Kollision offen; gegenüber Dritten nur im betroffenen Bereich. -/
theorem vertritt22_beispiele :
    vertritt22 .verwalter .ja false = .ja ∧ vertritt22 .verwalter .nein true = .offen ∧ vertritt22 .verwalter .offen true = .offen ∧
    vertritt22 .dritter .ja true = .ja ∧ vertritt22 .dritter .ja false = .offen ∧ vertritt22 .dritter .nein true = .offen := by decide

/-- Vertritt er Dritten gegenüber, so vertritt die Gemeinschaft dort „nur“ der Eigentümervertreter (§ 18 Abs 3 Z 1 lit c,
    `Eigentuemergemeinschaft.vertreter`), wenn ein Verwalter bestellt ist. -/
theorem vertritt22_dritter_nur_vertreter (k : Wertung) (b verh vv : Bool) (h : vertritt22 .dritter k b = .ja) :
    Eigentuemergemeinschaft.vertreter ⟨true, verh, true, b, vv⟩ = .eigentuemervertreter := by
  have hb : b = true := by
    unfold vertritt22 at h
    cases b <;> simp_all
  subst hb
  rfl

/-- Ein Teil einer Weisung. -/
structure Weisungsteil where
  nummer : Nat
  gesetzwidrig : Bool
  deriving DecidableEq, Repr

/-- § 22 Abs 2 Satz 1: Welche Teile einer Weisung der Mehrheit nach § 24 Abs 4 hat der Eigentümervertreter zu befolgen? „Soweit diese nicht gesetzwidrig sind“:
    jeder Teil für sich, mit der Mehrheitsrechnung des Verwalters (`Verwaltung.mussWeisungBefolgen`).

    @key p22/abs2/satz1 -/
def zuBefolgendeTeile (gesamt ja nein : Nat) (teile : List Weisungsteil) : List Nat :=
  (teile.filter (fun t => Verwaltung.mussWeisungBefolgen gesamt ja nein t.gesetzwidrig)).map (·.nummer)

/-- Der gesetzwidrige Teil fällt weg; ohne Mehrheit nichts. -/
theorem weisungsteile_beispiele :
    zuBefolgendeTeile 100 60 40 [⟨1, false⟩, ⟨2, true⟩, ⟨3, false⟩] = [1, 3] ∧
    zuBefolgendeTeile 100 40 60 [⟨1, false⟩] = [] := by decide

/-- § 22 Abs 2 Satz 2: Im Rahmen der Vertretung ist er auch befugt, einen berufsmäßigen Parteienvertreter zu bestellen (Befugnis, daneben keine Aussage).

    @key p22/abs2/satz2 -/
def darfParteienvertreterBestellen (imRahmenDerVertretung : Wertung) : Wertung :=
  if imRahmenDerVertretung = .ja then .ja else .offen

/-- Nur im Rahmen der Vertretung bejaht. -/
theorem parteienvertreter_beispiele :
    darfParteienvertreterBestellen .ja = .ja ∧ darfParteienvertreterBestellen .nein = .offen ∧
    darfParteienvertreterBestellen .offen = .offen := by decide

/-- Die Urkunde über die Bestellung des Eigentümervertreters. -/
structure Ersichtlichmachung22 where
  durchGericht : Bool
  urkunde : Bool
  unterschriftEigentuemerBeglaubigt : Bool
  unterschriftVertreterBeglaubigt : Bool
  artUndZeitpunktDargestellt : Bool
  offenkundigRechtswidrig : Bool

/-- § 22 Abs 2 Satz 3 mit § 19 Satz 2 („gelten … entsprechend“): Die Ersichtlichmachung läuft wie beim Verwalter (`Verwaltervertrag.ersichtlichmachung`),
    mit dem Eigentümervertreter an seiner Stelle. Die Löschung rechnet `loeschung22`.

    @key p22/abs2/satz3 -/
def ersichtlichmachung22 (e : Ersichtlichmachung22) : Verwaltervertrag.Grundbuchweg19 :=
  Verwaltervertrag.ersichtlichmachung
    { durchGericht := e.durchGericht, urkunde := e.urkunde, unterschriftEigentuemerBeglaubigt := e.unterschriftEigentuemerBeglaubigt,
      unterschriftVerwalterBeglaubigt := e.unterschriftVertreterBeglaubigt, artUndZeitpunktDargestellt := e.artUndZeitpunktDargestellt,
      offenkundigRechtswidrig := e.offenkundigRechtswidrig }

/-- § 22 Abs 2 Satz 3 mit § 21 Abs 4 („gelten … entsprechend“): Die Löschung läuft wie beim Verwalter (`Verwaltervertrag.loeschung`), mit dem
    Eigentümervertreter an seiner Stelle.

    @key p22/abs2/satz3 -/
def loeschung22 (e : Verwaltervertrag.Ende21) (urkunde unterschriftVertreter unterschriftEigentuemer : Bool) : Verwaltervertrag.Loeschung :=
  Verwaltervertrag.loeschung e urkunde unterschriftVertreter unterschriftEigentuemer

/-- Die richtige Unterschrift je nach Art des Endes. -/
theorem loeschung22_beispiele :
    loeschung22 .gerichtlich false false false = .vonAmtsWegen ∧ loeschung22 .durchVerwalter true true false = .aufAntrag ∧
    loeschung22 .durchVerwalter true false true = .nicht ∧ loeschung22 .sonstWie true false true = .aufAntrag ∧
    loeschung22 .sonstWie true true false = .nicht ∧ loeschung22 .durchVerwalter false true true = .nicht := by decide

/-- Ohne die Unterschrift des Eigentümervertreters kein Antrag. -/
theorem ersichtlichmachung22_ohne_vertreter (e : Ersichtlichmachung22) (hg : e.durchGericht = false)
    (hv : e.unterschriftVertreterBeglaubigt = false) : ersichtlichmachung22 e = .nicht := by
  simp [ersichtlichmachung22, Verwaltervertrag.ersichtlichmachung, hg, hv]

/-- Vollständige Urkunde: auf Antrag; durch das Gericht: von Amts wegen. -/
theorem ersichtlichmachung22_beispiele :
    ersichtlichmachung22 ⟨false, true, true, true, true, false⟩ = .aufAntrag ∧
    ersichtlichmachung22 ⟨true, false, false, false, false, false⟩ = .vonAmtsWegen ∧
    ersichtlichmachung22 ⟨false, true, false, true, true, false⟩ = .nicht ∧
    ersichtlichmachung22 ⟨false, false, true, true, true, false⟩ = .nicht ∧
    ersichtlichmachung22 ⟨false, true, true, false, true, false⟩ = .nicht ∧
    ersichtlichmachung22 ⟨false, true, true, true, false, false⟩ = .nicht ∧
    ersichtlichmachung22 ⟨false, true, true, true, true, true⟩ = .nicht := by decide

/-! ## § 23: Vorläufiger Verwalter -/

/-- Wer den Antrag stellt. -/
inductive Antragsteller23 where
  | wohnungseigentuemer
  | dritter
  deriving DecidableEq, Repr

/-- § 23 Satz 1 mit RS0119531: Ist kein Verwalter bestellt, kann ein Wohnungseigentümer oder ein Dritter mit berechtigtem Interesse die Bestellung beantragen.
    Während der Anfechtung der Kündigung eines Verwalters kann keiner bestellt werden. Sonst (Verwalter bestellt, Interesse nicht bejaht) sagt der Satz nichts.

    @key p23/t1/satz1 -/
def antragsberechtigt23 (wer : Antragsteller23) (verwalterBestellt kuendigungAngefochten : Bool) (berechtigtesInteresse : Wertung) : Wertung :=
  if kuendigungAngefochten then .nein
  else if verwalterBestellt then .offen
  else match wer with
    | .wohnungseigentuemer => .ja
    | .dritter => if berechtigtesInteresse = .ja then .ja else .offen

/-- Eigentümer ohne Interesse, Dritter nur mit; die Anfechtung sperrt jeden. -/
theorem antrag23_beispiele :
    antragsberechtigt23 .wohnungseigentuemer false false .nein = .ja ∧ antragsberechtigt23 .dritter false false .ja = .ja ∧
    antragsberechtigt23 .dritter false false .offen = .offen ∧ antragsberechtigt23 .wohnungseigentuemer true false .ja = .offen ∧
    antragsberechtigt23 .wohnungseigentuemer false true .ja = .nein := by decide

/-- Die Handlung gegenüber dem Erstgenannten. -/
inductive Handlung23 where
  | empfangGerichtsbrief
  | sonstige
  deriving DecidableEq, Repr

/-- § 23 Satz 2 mit RS0118609: Bis zur Entscheidung über den Antrag gilt der im Grundbuch erstgenannte Wohnungseigentümer als Zustellbevollmächtigter:
    für den Empfang eines Gerichtsbriefs ja, für sonstige Vertretungshandlungen nein. Ohne anhängigen Antrag oder für andere Eigentümer sagt der Satz nichts.

    @key p23/t1/satz2 -/
def zustellbevollmaechtigt (antragAnhaengig entschieden erstgenannt : Bool) (h : Handlung23) : Wertung :=
  if antragAnhaengig && !entschieden && erstgenannt then
    match h with
    | .empfangGerichtsbrief => .ja
    | .sonstige => .nein
  else .offen

/-- Nur bis zur Entscheidung, nur der Erstgenannte, nur der Empfang. -/
theorem zustellung23_beispiele :
    zustellbevollmaechtigt true false true .empfangGerichtsbrief = .ja ∧ zustellbevollmaechtigt true false true .sonstige = .nein ∧
    zustellbevollmaechtigt true true true .empfangGerichtsbrief = .offen ∧
    zustellbevollmaechtigt true false false .empfangGerichtsbrief = .offen ∧
    zustellbevollmaechtigt false false true .empfangGerichtsbrief = .offen := by decide

/-- § 23 Satz 3: Die Vertretungsbefugnis endet mit der Bestellung eines Verwalters durch die Gemeinschaft; vorher besteht sie, solange das Gericht ihn nicht
    enthoben hat.

    @key p23/t1/satz3 -/
def vorlaeufigeBefugnis (enthoben gemeinschaftHatBestellt : Bool) : Bool := !enthoben && !gemeinschaftHatBestellt

/-- Beide Ereignisse beenden. -/
theorem befugnis23_beispiele :
    vorlaeufigeBefugnis false false = true ∧ vorlaeufigeBefugnis false true = false ∧ vorlaeufigeBefugnis true false = false := by decide

/-- RS0134139: Der gerichtlich bestellte vorläufige Verwalter kann bei dargelegten wichtigen Gründen seine Enthebung beantragen („jedenfalls“; ohne sie sagt der Satz nichts). -/
def enthebungBeantragbar (wichtigeGruende : Wertung) : Wertung := if wichtigeGruende = .ja then .ja else .offen

/-- Nur mit wichtigen Gründen bejaht. -/
theorem enthebung_beispiele :
    enthebungBeantragbar .ja = .ja ∧ enthebungBeantragbar .nein = .offen ∧ enthebungBeantragbar .offen = .offen := by decide

/-! ## § 26: Gemeinschaftsordnung -/

/-- Was geregelt werden soll. -/
inductive Gegenstand26 where
  /-- Einrichtung bestimmter Funktionen in der Gemeinschaft. -/
  | funktion
  /-- Die Willensbildung. -/
  | willensbildung
  /-- Eine einzelne konkrete Maßnahme (RS0131554). -/
  | einzelmassnahme
  | sonstiges
  deriving DecidableEq, Repr

/-- § 26 Abs 1 Satz 1 und 2 mit RS0131554, je Klausel: Eine Vereinbarung sämtlicher Wohnungseigentümer über Funktionen oder Willensbildung ist wirksam, wenn sie
    schriftlich geschlossen ist und soweit die Klausel nicht zwingenden Grundsätzen widerspricht (Wertung). Die Einzelmaßnahme ist nicht Gegenstand
    (`nein`). Ohne Schriftform oder ohne alle sagt der Satz nichts.

    @key p26/abs1/satz1
    @key p26/abs1/satz2 -/
def klauselWirksam (g : Gegenstand26) (alle schriftlich : Bool) (widersprichtZwingend : Wertung) : Wertung :=
  match g with
  | .einzelmassnahme => .nein
  | .sonstiges => .offen
  | _ => match widersprichtZwingend with
    | .ja => .nein
    | .nein => if alle && schriftlich then .ja else .offen
    | .offen => .offen

/-- Die Ordnung nach einem Wechsel. -/
structure Ordnungslage26 where
  wirksam : Wertung
  /-- Ein Wohnungseigentümer hat gewechselt. -/
  eigentuemerGewechselt : Bool

/-- § 26 Abs 2 Satz 1: Der Wechsel eines Wohnungseigentümers berührt die Ordnung nicht.

    @key p26/abs2/satz1 -/
def ordnungGilt (l : Ordnungslage26) : Wertung := l.wirksam

/-- Der Wechsel ändert nichts. -/
theorem ordnung_wechsel (w : Wertung) : ordnungGilt ⟨w, true⟩ = ordnungGilt ⟨w, false⟩ := rfl

/-- § 26 Abs 1 Satz 3: Die mit einer solchen Funktion betrauten Wohnungseigentümer können nicht mit Vertretungsbefugnis ausgestattet werden.

    @key p26/abs1/satz3 -/
def vertretungDurchOrdnung (betraut : Bool) : Wertung := if betraut then .nein else .offen

/-- § 26 Abs 2 Satz 2: Ist die Unterschrift auch nur eines Wohnungseigentümers öffentlich beglaubigt, ist auf Antrag dieses oder eines anderen
    Wohnungseigentümers ersichtlich zu machen; sonst sagt der Satz nichts.

    @key p26/abs2/satz2 -/
def ordnungErsichtlich (einerBeglaubigt antragEinesEigentuemers : Bool) : Wertung :=
  if einerBeglaubigt && antragEinesEigentuemers then .ja else .offen

/-- Schriftlich und mit allen; Widerspruch gegen Zwingendes nimmt die Klausel aus; Einzelmaßnahmen nie. -/
theorem ordnung_beispiele :
    klauselWirksam .funktion true true .nein = .ja ∧ klauselWirksam .willensbildung true true .nein = .ja ∧
    klauselWirksam .willensbildung true true .ja = .nein ∧ klauselWirksam .funktion true true .offen = .offen ∧
    klauselWirksam .funktion false true .nein = .offen ∧ klauselWirksam .funktion true false .nein = .offen ∧
    klauselWirksam .einzelmassnahme true true .nein = .nein ∧ klauselWirksam .sonstiges true true .nein = .offen ∧
    ordnungGilt ⟨.ja, true⟩ = .ja ∧ vertretungDurchOrdnung true = .nein ∧ vertretungDurchOrdnung false = .offen ∧
    ordnungErsichtlich true true = .ja ∧ ordnungErsichtlich false true = .offen ∧ ordnungErsichtlich true false = .offen := by decide

end AustrianLawLean.WEG.Eigentuemervertreter
