import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.Entgelt
import AustrianLawLean.WGG.ErhaltungVerbesserung

/-!
# Erhöhung des Erhaltungs- und Verbesserungsbeitrags (§ 14 Abs 2 bis 5 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 14 (`NOR40268884`).

Zitierte Absätze des § 39 WGG: Dokument `NOR40268886`, nur einzeln zitiert, nicht als Ganzes modelliert.

Zitate:
* **§ 14 WGG:**
  * § 14 Abs 2 Satz 1 WGG: „Reichen die nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge und die künftig im gesetzlichen Höchstausmaß einzuhebenden Erhaltungs- und Verbesserungsbeiträge auch unter Einrechnung der den nicht verbrauchten Erhaltungs- und Verbesserungsbeiträgen zuzuführenden sonstigen Einnahmen und Mehrerträge sowie unter Einrechnung der Einnahmen aus der Vermietung oder Überlassung von Dach- und Fassadenflächen zu Werbezwecken zur ordnungsmäßigen Erhaltung der Baulichkeit oder von Baulichkeiten, sofern diese hinsichtlich der Berechnung des Entgelts eine wirtschaftliche Einheit bilden, nicht aus, so kann die Bauvereinigung bei Gericht (bei der Gemeinde, § 39 MRG) zur Deckung des Fehlbetrages eine Erhöhung des Betrages nach Abs. 1 Z 5 begehren.“
  * § 14 Abs 2 Satz 2 WGG: „Bei der Festsetzung des erhöhten Erhaltungs- und Verbesserungsbeitrages ist auch ein gemäß § 273 ZPO nach freier Überzeugung festzusetzender Pauschalbetrag zur Deckung von laufend wiederkehrenden Erhaltungsarbeiten einzubeziehen, zuzüglich eines allfälligen Betrages, der von der Bauvereinigung schon zur laufenden Tilgung und Verzinsung von Erhaltungsarbeiten gemäß § 14a je Kalendermonat aufgebracht werden muss.“
  * § 14 Abs 2 Satz 3 WGG: „Das Gericht (die Gemeinde, § 39 MRG) hat darüber zu entscheiden, von wann an und in welchem Umfang dieser Betrag erhöht wird und, unter Bedachtnahme auf die wirtschaftliche Lage der Mieter und sonstigen Nutzungsberechtigten, auf welche Zeit der erhöhte Betrag zu entrichten ist; der Zeitraum beträgt grundsätzlich 20 Jahre, ausgenommen die beantragten Arbeiten weisen in einer Gesamtschau eine erheblich kürzere oder längere Bestanddauer auf.“
  * § 14 Abs 2 Satz 4 WGG: „Ist das der Fall, dann ist diese Bestanddauer als Verteilungszeitraum festzusetzen.“
  * § 14 Abs 2 Satz 5 WGG: „Der erhöhte Betrag ist für alle Mieter oder sonstigen Nutzungsberechtigten im gleichen Verhältnis zum bisher Geleisteten festzusetzen.“
  * § 14 Abs 2 Satz 6 WGG: „Wurde zur Deckung des Fehlbetrages eigenes oder fremdes Kapital verwendet, so sind Verzinsung, Tilgung und Geldbeschaffungskosten anzurechnen.“
  * § 14 Abs 2 Satz 7 WGG: „Schriftliche Vereinbarungen mit allen Mietern oder sonstigen Nutzungsberechtigten über die Erhöhung des Betrages nach Abs. 1 Z 5 sind zulässig.“
  * § 14 Abs 2a Satz 1 WGG: „Reichen die nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge und die künftig im gesetzlichen Höchstausmaß einzuhebenden Erhaltungs- und Verbesserungsbeiträge bei Vermietung von im Wohnungseigentum der Bauvereinigung stehenden Wohnungseigentumsobjekten auch unter Einrechnung der den nicht verbrauchten Erhaltungs- und Verbesserungsbeiträgen zuzuführenden sonstigen Einnahmen und Mehrerträge zur Deckung der Kosten gemäß § 14d Abs. 1a sowie von Kosten gemäß § 14a für Maßnahmen im Inneren der Wohnungseigentumsobjekte und Aufwendungen für den Ersatz von Mieterinvestitionen gemäß § 20 Abs. 5 nicht aus, so kann die Bauvereinigung bei Gericht (bei der Gemeinde, § 39 MRG) zur Deckung des Fehlbetrages eine Erhöhung des Betrages nach Abs. 1 Z 5 begehren.“
  * § 14 Abs 2a Satz 2 WGG: „Absatz 2 ist sinngemäß anzuwenden.“
  * § 14 Abs 2b Satz 1 WGG: „An schriftliche Vereinbarungen über eine angemessene Erhöhung des Betrages nach Abs. 1 Z 5 zur anteiligen Deckung der öffentlich geförderten Kosten“
  * § 14 Abs 2b Z 1 WGG: „von Gemeinschaftseinrichtungen zur Erzeugung und Versorgung mit erneuerbarer Energie,“
  * § 14 Abs 2b Z 2 WGG: „von Gemeinschaftseinrichtungen für Ladepunkte für Elektrofahrzeuge,“
  * § 14 Abs 2b Z 3 WGG: „energetischen Sanierungsmaßnahmen oder“
  * § 14 Abs 2b Z 4 WGG: „behinderten-, kinder- oder altengerechten Maßnahmen“
  * § 14 Abs 2b Schlussteil Satz 1 WGG: „an allgemeinen Teilen der Baulichkeit sind alle Mieter oder sonstigen Nutzungsberechtigten dann gebunden, wenn – nach Vorlage einer Stellungnahme eines Sachverständigen, etwa der Förderstelle über die Angemessenheit der Kosten der Maßnahmen – mindestens drei Viertel der Mieter oder sonstigen Nutzungsberechtigten, berechnet nach der Zahl der im Zeitpunkt der Vereinbarung vermieteten Miet- oder sonstigen Nutzungsgegenstände, zustimmen.“
  * § 14 Abs 2b Schlussteil Satz 2 WGG: „Die Kosten der Arbeiten, Höhe und Ausmaß der Förderung, die vorhandenen Erhaltungs- und Verbesserungsbeiträge und die diesen gewidmeten Beträge, die Dauer der Erhöhung (Beginn und Ende) sowie das genaue Ausmaß der Erhöhung sind anzuführen.“
  * § 14 Abs 2b Schlussteil Satz 3 WGG: „Für Zwecke der Wohnbeihilfengewährung gemäß den Wohnbauförderungsbestimmungen der Länder gilt eine solche Vereinbarung als gerichtliche Entscheidung im Sinne des Abs. 2.“
  * § 14 Abs 2c Satz 1 WGG: „Eine Erhöhung gemäß Abs. 2b darf, unter Berücksichtigung der nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge und der diesen gewidmeten Beträge, das zur Deckung der Kosten notwendige Ausmaß nicht übersteigen.“
  * § 14 Abs 2c Satz 2 WGG: „Auf Antrag eines Mieters hat das Gericht (die Gemeinde, § 39 MRG) zu entscheiden, ob die Erhöhung den Voraussetzungen gemäß Abs. 2b entspricht.“
  * § 14 Abs 3 WGG: „Wird vor Durchführung einer Erhaltungsarbeit eine Erhöhung des Betrages nach Abs. 1 Z 5 begehrt, so hat das Gericht auf Antrag zunächst dem Grunde nach zu entscheiden, ob und inwieweit die bestimmt bezeichnete Erhaltungsarbeit die Erhöhung des Betrages nach Abs. 1 Z 5 rechtfertigt und innerhalb welches Zeitraumes, die dafür erforderlichen Kosten durch die erhöhten Erhaltungs- und Verbesserungsbeiträge zu decken sind.“
  * § 14 Abs 3a Satz 1 WGG: „Werden Baumaßnahmen nach § 13 Abs. 7 durchgeführt, so hat das Gericht auf Antrag der Bauvereinigung über die Höhe der Kosten zu entscheiden, die aus den nicht verbrauchten Erhaltungs- und Verbesserungsbeiträgen zu decken sind.“
  * § 14 Abs 3a Satz 2 WGG: „Reichen die somit verbleibenden Erhaltungs- und Verbesserungsbeiträge zur Deckung der Kosten für die jeweils erkennbaren und in absehbarer Zeit notwendig werdenden Erhaltungsarbeiten sowie nützlichen Verbesserungsarbeiten nicht aus, so sind die Fehlbeträge aus den künftigen Erhaltungs- und Verbesserungsbeiträgen zu decken.“
  * § 14 Abs 3a Satz 3 WGG: „Dabei darf unabhängig vom Baualter der gesetzliche Höchstbetrag gemäß § 14d Abs. 2 ausgeschöpft werden.“
  * § 14 Abs 3b WGG: „Das Gericht hat über Antrag der Bauvereinigung über die Höhe der Kosten zu entscheiden, die aus den nicht verbrauchten und zukünftigen Erhaltungs- und Verbesserungsbeiträgen zu decken wären, um eine Sanierung der Baulichkeit und der bestehenden Miet- oder sonstigen Nutzungsgegenstände gemäß § 2 Z 2 durchzuführen.“
  * § 14 Abs 4 Satz 1 WGG: „Verpflichtet sich die Bauvereinigung, die in der Grundsatzentscheidung (Abs. 3) genannten Erhaltungsarbeiten innerhalb einer angemessenen Frist in Angriff zu nehmen und durchzuführen, so kann das Gericht auf Antrag aussprechen, daß eine vorläufige Erhöhung des Betrages nach Abs. 1 Z 5 zulässig ist.“
  * § 14 Abs 4 Satz 2 WGG: „Beginn und Ausmaß dieser vorläufigen Erhöhung sind unter Berücksichtigung der bereits vorliegenden Verfahrensergebnisse so festzusetzen, daß sie das sich in der endgültigen Erhöhung voraussichtlich ergebende Ausmaß nicht übersteigen.“
  * § 14 Abs 4 Satz 3 WGG: „Hält die Bauvereinigung ihre Pflicht zur Durchführung der Arbeiten nicht ein, so hat sie – unbeschadet der Bestimmungen des § 14c – die aus der vorläufigen Erhöhung des Betrages nach Abs. 1 Z 5 sich ergebenden Mehrbeträge samt einer angemessenen Verzinsung zurückzuerstatten.“
  * § 14 Abs 5 Satz 1 WGG: „Werden an einer Baulichkeit Sanierungsmaßnahmen vorgenommen, für die eine Förderung aus öffentlichen Mitteln gewährt worden ist, und ist außerdem zur Finanzierung der Sanierungsmaßnahmen (Deckung des Fehlbetrages) eine Erhöhung des Erhaltungs- und Verbesserungsbeitrages notwendig, so gelten Sanierungsmaßnahmen in den Verfahren zur Erhöhung dieses Betrages als Erhaltungsarbeiten.“
  * § 14 Abs 5 Satz 2 WGG: „Die Erhöhung des Erhaltungs- und Verbesserungsbeitrages darf jedoch nicht das Ausmaß übersteigen, das sich bei bloßer Durchführung von Erhaltungsarbeiten (§ 14a) ohne Gewährung von öffentlichen Förderungsmitteln ergeben würde.“
* **§ 39 Abs 36 Satz 3 WGG:** „§ 14 Abs. 2 und § 14d Abs. 5, jeweils idF BGBl. I Nr. 85/2019, sind auf alle ab deren Inkrafttreten bereits anhängig gemachten Verfahren anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026: ‚WGG §14‘ (RIS Justiz, 86 Treffer) und ‚WGG §14d‘ (13 Treffer), je erste 10 gelesen. VwGH und VfGH nicht abgefragt. Beide Rechtssätze unten ergingen zu § 14 Abs 2 in früherer Fassung (‚§ 14 Abs 2 WGG aF‘ bzw. ohne Fassungsangabe) und sind hier nicht gerechnet.

* OGH **RS0133222** (`ECLI:AT:OGH0002:2020:RS0133222`, 5Ob115/20b): »Die GBV hat allerdings zu beweisen, dass sie den EVB im Sinn des § 14d Abs 7 WGG widmungsgemäß für Erhaltungsarbeiten verwendet hat.«
* OGH **RS0133223** (`ECLI:AT:OGH0002:2020:RS0133223`, 5Ob115/20b): »Bei der Berechnung eines allfälligen EVB‑Passivums hat sich die GBV, die verpflichtet ist, EVB vorzuschreiben, einen rechtskräftig bewilligten Erhöhungsbetrag des EVB für die Zwecke der Ermittlung eines Deckungsfehlbetrags im Verfahren nach § 14 Abs 2 WGG soweit anrechnen zu lassen, als sie diesen Erhöhungsbetrag tatsächlich zur Finanzierung von dem Erhöhungsverfahren zugrunde liegenden Erhaltungsarbeiten verwenden hätte können.«

Nicht übernommen: **RS0133478** betrifft die Vereinbarung nach § 28 TWFG (Tirol), nicht § 14 Abs 2b.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 2b bindet ‚dann …, wenn‘ drei Viertel zustimmen und die Angaben vorliegen; fehlt etwas, sagt der Satz zur Bindung nichts (nicht Gegenschluss).
* Abs 2 Satz 1 erlaubt das Begehren, wenn die Mittel nicht ausreichen; für ausreichende Mittel sagt er nichts.
* Abs 4 Satz 3 lässt die Rückzahlungspflicht nur beim Nichteinhalten eintreten.

## Befunde

* **Fehlbetrag (`fehlbetrag_grenzen`):** Gerechnet wird wie in `WGG.ErhaltungVerbesserung.ungedeckteKosten`; die künftigen Beiträge im Höchstausmaß und die Einnahmen aus Dach- und Fassadenflächen zählen mit.
* **Verteilungszeitraum (`verteilungsjahre_faelle`):** Grundsätzlich 20 Jahre; erheblich kürzere oder längere Bestanddauer der Arbeiten ersetzt sie.
* **Höchstbetrag bei Baumaßnahmen (`hoechstbetrag_ohne_baualter`, `obergrenze`):** Abs 3a Satz 3 erlaubt den gesetzlichen Höchstbetrag unabhängig vom Baualter.
* **Förderungsdeckel (`erhoehung5_grenze`):** Trotz Förderung nie mehr als bei bloßer Erhaltung ohne Förderung.

**Annahmen:** Geld in Cent. Entscheidungen des Gerichts (Pauschalbetrag nach § 273 ZPO, Beginn, Umfang, Dauer) sind Eingaben. Die Regeln gelten ab dem 1. Jänner 2016 (Art. 4 Abs 1q: § 14 Abs 1, 2 bis 3a, 5 und 8 idF 157/2015, siehe `WGG.AnwendungSchlussbestimmung`); § 14 Abs 2 idF BGBl. I Nr. 85/2019 auch auf schon anhängige Verfahren (§ 39 Abs 36 Satz 3). Für bis 31. Dezember 1993 angerechnete Beträge und die nach § 39 Abs 19 fortgeschriebenen gilt § 39 Abs 19 (`WGG.EvbPflicht`, `WGG.Entgelt`). § 14 Abs 2b gilt bei vor 2007 begründetem Wohnungseigentum erst ab 1. Jänner 2007 (§ 39 Abs 31 lit a; Annahme bei `gebunden2b`).

## Mutationstest

`tools/mutiere.py -j 1`, 22. Dezember 2026, nur die nach dem Review geänderten Definitionen (Abs 2a, `gebunden2b`, `Angaben2b.vollstaendig`, `obergrenze`, `vorlaeufigAussprechbar`): 55 gültig, 54 getötet, 1 überlebt (gleichwertig: vertauschte Summanden in `begehrenZulaessig2a`).

## Nicht modelliert

* Die Zuständigkeit der Gemeinde nach § 39 MRG und das Verfahren nach § 22 WGG (`WGG.BezirksgerichtsVerfahren22`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 Abs 2 bis 5 WGG (Erhöhung des Erhaltungs- und Verbesserungsbeitrags), OGH RS0133222, RS0133223 | `fehlbetrag_grenzen`, `verteilungsjahre_faelle`, `dreiViertel_grenze`, `hoechstbetrag_ohne_baualter`, `erhoehung5_grenze`

namespace AustrianLawLean.WGG.EvbErhoehung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.ErhaltungVerbesserung (ungedeckteKosten)

/-! ## § 14 Abs 2: Fehlbetrag und Erhöhungsbegehren -/

/-- Die Mittel nach § 14 Abs 2 Satz 1 in Cent: nicht verbrauchte Beiträge, künftig im Höchstausmaß einzuhebende, sonstige Einnahmen
    und Mehrerträge und Einnahmen aus der Vermietung von Dach- und Fassadenflächen zu Werbezwecken. -/
structure Mittel where
  nichtVerbraucht : Nat
  kuenftigHoechst : Nat
  sonstigeEinnahmen : Nat
  dachUndFassade : Nat
  deriving DecidableEq, Repr

/-- Die Kosten, die die Mittel nicht decken.

    @key p14/abs2/satz1 -/
def fehlbetrag (kosten : Nat) (m : Mittel) : Nat :=
  ungedeckteKosten kosten (m.nichtVerbraucht + m.kuenftigHoechst) (m.sonstigeEinnahmen + m.dachUndFassade)

/-- § 14 Abs 2 Satz 1: Reichen die Mittel nicht aus, kann die Bauvereinigung die Erhöhung begehren; sonst sagt der Satz nichts.

    @key p14/abs2/satz1 -/
def begehrenZulaessig (kosten : Nat) (m : Mittel) : Wertung := if 0 < fehlbetrag kosten m then .ja else .offen

theorem fehlbetrag_grenzen :
    fehlbetrag 1000 ⟨300, 400, 200, 100⟩ = 0 ∧ fehlbetrag 1001 ⟨300, 400, 200, 100⟩ = 1 ∧ fehlbetrag 1000 ⟨300, 400, 200, 0⟩ = 100 ∧
    begehrenZulaessig 1001 ⟨300, 400, 200, 100⟩ = .ja ∧ begehrenZulaessig 1000 ⟨300, 400, 200, 100⟩ = .offen := by decide

/-- § 14 Abs 2 Satz 2 und 6: In den erhöhten Beitrag gehen der Pauschalbetrag für laufende Erhaltungsarbeiten (§ 273 ZPO), der
    Monatsbetrag der schon laufenden Tilgung und Verzinsung nach § 14a und, wenn für den Fehlbetrag Kapital verwendet wurde,
    Verzinsung, Tilgung und Geldbeschaffungskosten ein. `bedarfCent` ist die aus dem Fehlbetrag folgende Monatsquote.

    @key p14/abs2/satz2 p14/abs2/satz6 -/
def festsetzung (bedarfCent pauschalCent laufendCent : Nat) (kapitalVerwendet : Bool) (zinsCent tilgungCent beschaffungCent : Nat) : Nat :=
  bedarfCent + pauschalCent + laufendCent + if kapitalVerwendet then zinsCent + tilgungCent + beschaffungCent else 0

/-- Ohne verwendetes Kapital gehen Zins, Tilgung und Beschaffungskosten nicht ein. -/
theorem festsetzung_ohne_kapital (a b c z t g : Nat) : festsetzung a b c false z t g = a + b + c := by simp [festsetzung]

theorem festsetzung_beispiel : festsetzung 100 20 5 true 7 8 9 = 149 := by decide

/-- § 14 Abs 2 Satz 3 und 4: Verteilungszeitraum in Jahren. Grundsätzlich 20; weisen die Arbeiten in einer Gesamtschau eine erheblich
    kürzere oder längere Bestanddauer auf, ist diese der Zeitraum. `none`: offen, ob die Abweichung erheblich ist.

    @key p14/abs2/satz3 p14/abs2/satz4 -/
def verteilungsjahre (erheblichAbweichendeDauer : Wertung) (bestanddauerJahre : Nat) : Option Nat :=
  match erheblichAbweichendeDauer with
  | .ja => some bestanddauerJahre
  | .nein => some 20
  | .offen => none

theorem verteilungsjahre_faelle :
    verteilungsjahre .nein 8 = some 20 ∧ verteilungsjahre .ja 8 = some 8 ∧ verteilungsjahre .ja 40 = some 40 ∧
    verteilungsjahre .offen 8 = none := by decide

/-- § 14 Abs 2 Satz 5: Der erhöhte Betrag ist für alle im gleichen Verhältnis zum bisher Geleisteten festzusetzen: bisher mal
    `neu`/`alt` (abgerundet; `none` ohne Ausgangswert).

    @key p14/abs2/satz5 -/
def erhoehterBeitrag (bisherCent neuGesamt altGesamt : Nat) : Option Nat :=
  if altGesamt = 0 then none else some (bisherCent * neuGesamt / altGesamt)

/-- Wer doppelt so viel geleistet hat, zahlt auch nach der Erhöhung doppelt so viel (ohne Rundungsrest). -/
theorem gleiches_verhaeltnis : erhoehterBeitrag 200 300 200 = some 300 ∧ erhoehterBeitrag 400 300 200 = some 600 ∧
    erhoehterBeitrag 200 300 0 = none := by decide

/-- § 14 Abs 2 Satz 7: Schriftliche Vereinbarungen mit allen Mietern und Nutzungsberechtigten über die Erhöhung sind zulässig; für
    andere sagt der Satz nichts.

    @key p14/abs2/satz7 -/
def vereinbarungZulaessig (schriftlich mitAllen : Bool) : Wertung := if schriftlich && mitAllen then .ja else .offen

/-! ## § 14 Abs 2a: Vermietung im Wohnungseigentum der Bauvereinigung -/

/-- § 14 Abs 2a: die zusätzlich zu deckenden Kosten: Kosten nach § 14d Abs 1a, nach § 14a für Maßnahmen im Inneren der
    Wohnungseigentumsobjekte und Ersatz von Mieterinvestitionen nach § 20 Abs 5.

    @key p14/abs2a/satz1 -/
def fehlbetrag2a (vermietungImWohnungseigentum : Bool) (kosten14dAbs1a innen14a ersatz20 : Nat) (vorhandenKuenftig sonstige : Nat) :
    Option Nat :=
  if vermietungImWohnungseigentum then some (ungedeckteKosten (kosten14dAbs1a + innen14a + ersatz20) vorhandenKuenftig sonstige)
  else none

/-- § 14 Abs 2a Satz 1: Bei einem Fehlbetrag kann die Bauvereinigung die Erhöhung begehren; sonst sagt der Satz nichts.

    @key p14/abs2a/satz1 -/
def begehrenZulaessig2a (vermietungImWohnungseigentum : Bool) (kosten14dAbs1a innen14a ersatz20 vorhandenKuenftig sonstige : Nat) :
    Wertung :=
  match fehlbetrag2a vermietungImWohnungseigentum kosten14dAbs1a innen14a ersatz20 vorhandenKuenftig sonstige with
  | some f => if 0 < f then .ja else .offen
  | none => .offen

/-- § 14 Abs 2a Satz 2: Abs 2 ist sinngemäß anzuwenden, hier der Verteilungszeitraum (Satz 3 und 4) des Abs 2 für das Begehren
    nach Abs 2a; ohne Vermietung im Wohnungseigentum der Bauvereinigung sagt der Absatz nichts (`none`).

    @key p14/abs2a/satz2 -/
def verteilungsjahre2a (vermietungImWohnungseigentum : Bool) (erheblichAbweichendeDauer : Wertung) (bestanddauerJahre : Nat) :
    Option Nat :=
  if vermietungImWohnungseigentum then verteilungsjahre erheblichAbweichendeDauer bestanddauerJahre else none

theorem abs2a_beispiele :
    fehlbetrag2a true 100 200 300 500 100 = some 0 ∧ fehlbetrag2a true 100 200 301 500 100 = some 1 ∧
    fehlbetrag2a false 100 200 301 500 100 = none ∧ begehrenZulaessig2a true 100 200 301 500 100 = .ja ∧
    begehrenZulaessig2a true 100 200 300 500 100 = .offen ∧ begehrenZulaessig2a false 100 200 301 500 100 = .offen ∧
    verteilungsjahre2a true .nein 8 = some 20 ∧ verteilungsjahre2a true .ja 8 = some 8 ∧ verteilungsjahre2a false .nein 8 = none := by
  decide

/-! ## § 14 Abs 2b und 2c: Vereinbarung über Gemeinschaftseinrichtungen und Sanierung -/

/-- § 14 Abs 2b Z 1 bis 4: die förderbaren Maßnahmen. -/
inductive Massnahme2b where
  /-- Z 1: Gemeinschaftseinrichtungen zur Erzeugung und Versorgung mit erneuerbarer Energie. -/
  | erneuerbareEnergie
  /-- Z 2: Ladepunkte für Elektrofahrzeuge. -/
  | ladepunkte
  /-- Z 3: thermisch-energetische Sanierung. -/
  | thermischeSanierung
  /-- Z 4: behinderten-, kinder- oder altengerechte Maßnahmen. -/
  | barrierefreiKinderAlt
  | andere
  deriving DecidableEq, Repr

/-- § 14 Abs 2b Schlussteil Satz 2: Angaben der Vereinbarung. -/
structure Angaben2b where
  kosten : Bool
  foerderungHoeheAusmass : Bool
  vorhandeneBeitraege : Bool
  gewidmeteBetraege : Bool
  dauerBeginnEnde : Bool
  ausmass : Bool
  deriving DecidableEq, Repr

/-- Sind alle Angaben angeführt?

    @key p14/abs2b/s1/satz2 -/
def Angaben2b.vollstaendig (a : Angaben2b) : Bool :=
  a.kosten && a.foerderungHoeheAusmass && a.vorhandeneBeitraege && a.gewidmeteBetraege && a.dauerBeginnEnde && a.ausmass

/-- § 14 Abs 2b mit Schlussteil Satz 1: Sind alle Mieter und Nutzungsberechtigten an die schriftliche Vereinbarung gebunden? Ja, wenn
    die Maßnahme genannt ist, an allgemeinen Teilen ansetzt, öffentlich gefördert ist, die Erhöhung angemessen ist (Wertung), eine
    Sachverständigenstellungnahme (etwa der Förderstelle) zur Angemessenheit der Kosten vorliegt, die Angaben vollständig sind und
    mindestens drei Viertel nach der Zahl der vermieteten Gegenstände zustimmen. Sonst sagt der Satz nichts. Annahme: Bei
    Wohnungseigentum, das vor dem 1. Jänner 2007 begründet wurde, gilt Abs 2b erst ab diesem Tag (§ 39 Abs 31 lit a).

    @key p14/abs2b/satz1 p14/abs2b/z1 p14/abs2b/z2 p14/abs2b/z3 p14/abs2b/z4 p14/abs2b/s1/satz1 -/
def gebunden2b (m : Massnahme2b) (schriftlich allgemeineTeile gefoerdert : Bool) (erhoehungAngemessen : Wertung) (stellungnahme : Bool)
    (angaben : Angaben2b) (zustimmende vermietete : Nat) : Wertung :=
  if m != .andere && schriftlich && allgemeineTeile && gefoerdert && erhoehungAngemessen == .ja && stellungnahme &&
      angaben.vollstaendig &&
      decide (0 < vermietete) && decide (3 * vermietete ≤ 4 * zustimmende) then .ja
  else .offen

/-- Alle Angaben. -/
def alleAngaben : Angaben2b := ⟨true, true, true, true, true, true⟩

/-- Grenze von drei Vierteln, beidseitig, und jede Voraussetzung einzeln. -/
theorem dreiViertel_grenze :
    gebunden2b .ladepunkte true true true .ja true alleAngaben 9 12 = .ja ∧
    gebunden2b .ladepunkte true true true .ja true alleAngaben 8 12 = .offen ∧
    gebunden2b .andere true true true .ja true alleAngaben 12 12 = .offen ∧
    gebunden2b .erneuerbareEnergie false true true .ja true alleAngaben 12 12 = .offen ∧
    gebunden2b .thermischeSanierung true false true .ja true alleAngaben 12 12 = .offen ∧
    gebunden2b .barrierefreiKinderAlt true true false .ja true alleAngaben 12 12 = .offen ∧
    gebunden2b .ladepunkte true true true .nein true alleAngaben 12 12 = .offen ∧
    gebunden2b .ladepunkte true true true .offen true alleAngaben 12 12 = .offen ∧
    gebunden2b .ladepunkte true true true .ja false alleAngaben 12 12 = .offen ∧
    gebunden2b .ladepunkte true true true .ja true alleAngaben 0 0 = .offen ∧
    gebunden2b .ladepunkte true true true .ja true alleAngaben 1 1 = .ja := by decide

/-- § 14 Abs 2b Schlussteil Satz 2: Fehlt auch nur eine der sechs Angaben, ist die Liste unvollständig. -/
theorem jede_angabe_noetig :
    alleAngaben.vollstaendig = true ∧ { alleAngaben with kosten := false }.vollstaendig = false ∧
    { alleAngaben with foerderungHoeheAusmass := false }.vollstaendig = false ∧
    { alleAngaben with vorhandeneBeitraege := false }.vollstaendig = false ∧
    { alleAngaben with gewidmeteBetraege := false }.vollstaendig = false ∧
    { alleAngaben with dauerBeginnEnde := false }.vollstaendig = false ∧
    { alleAngaben with ausmass := false }.vollstaendig = false := by decide

/-- § 14 Abs 2b Schlussteil Satz 3: Für die Wohnbeihilfe gilt eine solche Vereinbarung als gerichtliche Entscheidung im Sinne des
    Abs 2; für andere Zwecke sagt der Satz nichts.

    @key p14/abs2b/s1/satz3 -/
def giltAlsEntscheidung (zweckWohnbeihilfe wirksamNach2b : Bool) : Wertung := if zweckWohnbeihilfe && wirksamNach2b then .ja else .offen

/-- § 14 Abs 2c Satz 1: Die Erhöhung nach Abs 2b darf das zur Deckung notwendige Ausmaß nicht übersteigen, die nicht verbrauchten
    und gewidmeten Beträge sind zu berücksichtigen.

    @key p14/abs2c/satz1 -/
def erhoehung2bZulaessig (erhoehungGesamtCent kostenCent vorhandenCent : Nat) : Bool :=
  decide (erhoehungGesamtCent ≤ kostenCent - vorhandenCent)

/-- § 14 Abs 2c Satz 2: Auf Antrag eines Mieters entscheidet das Gericht (die Gemeinde), ob die Erhöhung Abs 2b entspricht.

    @key p14/abs2c/satz2 -/
def ueberpruefungAufAntrag (antragEinesMieters : Bool) : Wertung := if antragEinesMieters then .ja else .offen

theorem abs2c_grenzen :
    erhoehung2bZulaessig 700 1000 300 = true ∧ erhoehung2bZulaessig 701 1000 300 = false ∧ erhoehung2bZulaessig 0 100 300 = true ∧
    giltAlsEntscheidung true true = .ja ∧ giltAlsEntscheidung false true = .offen ∧ giltAlsEntscheidung true false = .offen ∧
    ueberpruefungAufAntrag true = .ja ∧ ueberpruefungAufAntrag false = .offen ∧ vereinbarungZulaessig true true = .ja ∧
    vereinbarungZulaessig false true = .offen ∧ vereinbarungZulaessig true false = .offen := by decide

/-! ## § 14 Abs 3 bis 3b: Entscheidungen dem Grunde nach -/

/-- § 14 Abs 3: Wird vor Durchführung eine Erhöhung begehrt, entscheidet das Gericht auf Antrag zunächst dem Grunde nach (ob, inwieweit
    und in welchem Zeitraum); sonst sagt der Absatz nichts.

    @key p14/abs3 -/
def grundsatzentscheidung (vorDurchfuehrungBegehrt antrag : Bool) : Wertung := if vorDurchfuehrungBegehrt && antrag then .ja else .offen

/-- § 14 Abs 3a Satz 1: Bei Baumaßnahmen nach § 13 Abs 7 entscheidet das Gericht auf Antrag der Bauvereinigung über die aus nicht
    verbrauchten Beiträgen zu deckenden Kosten.

    @key p14/abs3a/satz1 -/
def entscheidung3a (baumassnahme13Abs7 antragBauvereinigung : Bool) : Wertung :=
  if baumassnahme13Abs7 && antragBauvereinigung then .ja else .offen

/-- § 14 Abs 3a Satz 2: Was die nicht verbrauchten Beiträge nicht decken, ist aus den künftigen zu decken.

    @key p14/abs3a/satz2 -/
def ausKuenftigenBeitraegen (kostenCent nichtVerbrauchtCent : Nat) : Nat := kostenCent - nichtVerbrauchtCent

/-- § 14 Abs 3a Satz 3: Obergrenze des Beitrags je Quadratmeter und Monat: Bei Baumaßnahmen nach § 13 Abs 7 darf der gesetzliche
    Höchstbetrag des § 14d Abs 2 unabhängig vom Baualter ausgeschöpft werden, sonst gilt der Satz nach dem Baualter (`jahre`).

    @key p14/abs3a/satz3 -/
def obergrenze (g : WGG.Entgelt.EvbGrenzen) (baumassnahme13Abs7 : Bool) (jahre : Nat) : Nat :=
  if baumassnahme13Abs7 then g.hoechstCent else WGG.Entgelt.evbSatz g jahre

/-- § 14 Abs 3b: Auf Antrag der Bauvereinigung entscheidet das Gericht über die aus Beiträgen zu deckenden Kosten einer Sanierung
    nach § 2 Z 2.

    @key p14/abs3b -/
def entscheidung3b (sanierungNachPar2Z2 antragBauvereinigung : Bool) : Wertung :=
  if sanierungNachPar2Z2 && antragBauvereinigung then .ja else .offen

/-- Bei Baumaßnahmen hängt die Obergrenze nicht am Baualter, und sie ist nie niedriger als der Satz nach dem Baualter. -/
theorem hoechstbetrag_ohne_baualter (g : WGG.Entgelt.EvbGrenzen) (j k : Nat) :
    obergrenze g true j = obergrenze g true k ∧ obergrenze g false j ≤ obergrenze g true j :=
  ⟨rfl, WGG.Entgelt.evbSatz_le_hoechst g j⟩

theorem abs3_beispiele :
    grundsatzentscheidung true true = .ja ∧ grundsatzentscheidung true false = .offen ∧ grundsatzentscheidung false true = .offen ∧
    entscheidung3a true true = .ja ∧ entscheidung3a false true = .offen ∧ entscheidung3b true true = .ja ∧ entscheidung3b true false = .offen ∧
    ausKuenftigenBeitraegen 100 30 = 70 ∧ ausKuenftigenBeitraegen 30 100 = 0 ∧ obergrenze {} true 0 = 200 ∧
    obergrenze {} false 0 = 50 := by decide

/-! ## § 14 Abs 4: vorläufige Erhöhung -/

/-- § 14 Abs 4 Satz 1: Verpflichtet sich die Bauvereinigung, die in der Grundsatzentscheidung nach Abs 3 genannten Arbeiten
    fristgerecht durchzuführen, kann das Gericht auf Antrag die vorläufige Erhöhung für zulässig erklären.

    @key p14/abs4/satz1 -/
def vorlaeufigAussprechbar (grundsatzentscheidungNachAbs3 verpflichtet antrag : Bool) : Wertung :=
  if grundsatzentscheidungNachAbs3 && verpflichtet && antrag then .ja else .offen

/-- § 14 Abs 4 Satz 2: Beginn und Ausmaß dürfen das in der endgültigen Erhöhung voraussichtlich sich ergebende Ausmaß nicht
    übersteigen (hier nur das Ausmaß).

    @key p14/abs4/satz2 -/
def vorlaeufigZulaessig (vorlaeufigCent voraussichtlichCent : Nat) : Bool := decide (vorlaeufigCent ≤ voraussichtlichCent)

/-- § 14 Abs 4 Satz 3: Hält die Bauvereinigung die Pflicht nicht ein, hat sie die Mehrbeträge samt angemessener Verzinsung
    zurückzuerstatten (unbeschadet § 14c); für die Einhaltung sagt der Satz nichts (`none`).

    @key p14/abs4/satz3 -/
def rueckzahlung4 (pflichtEingehalten : Wertung) (mehrbetraegeCent zinsenCent : Nat) : Option Nat :=
  match pflichtEingehalten with
  | .nein => some (mehrbetraegeCent + zinsenCent)
  | .ja | .offen => none

/-! ## § 14 Abs 5: geförderte Sanierung -/

/-- § 14 Abs 5 Satz 1: Bei geförderten Sanierungsmaßnahmen, zu deren Finanzierung eine Erhöhung notwendig ist, gelten die Maßnahmen
    als Erhaltungsarbeiten; sonst sagt der Satz nichts.

    @key p14/abs5/satz1 -/
def giltAlsErhaltung (oeffentlichGefoerdert erhoehungNotwendig : Bool) : Wertung :=
  if oeffentlichGefoerdert && erhoehungNotwendig then .ja else .offen

/-- § 14 Abs 5 Satz 2: Die Erhöhung darf das Ausmaß bei bloßer Erhaltung ohne Förderung nicht übersteigen.

    @key p14/abs5/satz2 -/
def erhoehung5Zulaessig (erhoehungCent ohneFoerderungCent : Nat) : Bool := decide (erhoehungCent ≤ ohneFoerderungCent)

theorem erhoehung5_grenze : erhoehung5Zulaessig 500 500 = true ∧ erhoehung5Zulaessig 501 500 = false ∧
    giltAlsErhaltung true true = .ja ∧ giltAlsErhaltung false true = .offen ∧ giltAlsErhaltung true false = .offen := by decide

theorem abs4_beispiele :
    vorlaeufigAussprechbar true true true = .ja ∧ vorlaeufigAussprechbar false true true = .offen ∧
    vorlaeufigAussprechbar true false true = .offen ∧ vorlaeufigAussprechbar true true false = .offen ∧
    vorlaeufigZulaessig 100 100 = true ∧ vorlaeufigZulaessig 101 100 = false ∧ rueckzahlung4 .nein 100 7 = some 107 ∧
    rueckzahlung4 .ja 100 7 = none ∧ rueckzahlung4 .offen 100 7 = none := by decide

end AustrianLawLean.WGG.EvbErhoehung
