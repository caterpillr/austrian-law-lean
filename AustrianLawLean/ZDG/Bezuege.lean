import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.HGG.Verjaehrung
import AustrianLawLean.ZDG.Verlaengerung

/-!
# Zivildienst: Bezüge und Leistungen (§§ 25 bis 28a, 31 bis 32a, 34, 34b, 76b Abs 8 ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`. ZDG § 25 (`NOR40122091`),
§ 25a (`NOR40282463`), § 26 (`NOR40021220`), § 27 (`NOR40122092`), § 28 (`NOR40282464`), § 28a (`NOR40249163`),
§ 31 (`NOR40249164`), § 32 (`NOR40263256`), § 32a (`NOR40068178`), § 34 (`NOR40263257`), § 34b (`NOR40249167`),
§ 76b (`NOR40211695`).

Zitate:
* **§ 25 Abs 4 ZDG:** „Keine Ansprüche bestehen für Zeiten, die in den Zivildienst nicht eingerechnet werden (§ 15).“
* **§ 25a Abs 2 ZDG:** „1. für die Grundvergütung bei ordentlichem oder außerordentlichem Zivildienst 17,76 vH, ab Inkrafttreten der
  Verlängerung des Zivildienstes gemäß § 1 Abs. 5 Z 1 22,71 vH und 2. für den Zuschlag zur Grundvergütung bei Einsätzen a) nach § 8a Abs. 6 59,60 vH und b) nach § 21 Abs. 1 55,19 vH dieses Referenzbetrages“
* **§ 25a Abs 3 ZDG:** „Das gilt jedoch nicht, wenn der Zivildienst bis längstens zum 5. des Monats angetreten wird, für die zwischen dem
  ersten und dem fünften liegenden Tage.“
* **§ 26 Abs 2 ZDG:** „Sofern bei der Berechnung nach Abs. 1 ein Betrag nicht auf einen vollen 10-Cent-Betrag lautet, sind Bruchteile dieses
  Betrages auf den nächsten vollen 10-Cent-Betrag aufzurunden.“
* **§ 27 Abs 1 Z 1 ZDG:** „mehr als zwei Stunden beträgt“; **Abs 2:** „Dauern die täglichen Fahrten des Zivildienstleistenden nach Abs. 1
  Z 1 nicht mehr als zwei Stunden, so hat der Zivildienstleistende die eigene Wohnung zu benützen.“
* **§ 28 Abs 3 ZDG:** „Als solche Beherrschung gilt nicht, wenn der Rechtsträger die Dienstleistung – ohne sonst an die
  Gebietskörperschaft gebunden zu sein – für diese auf Grund eines Vertrages erbringt.“
* **§ 28 Abs 4 ZDG:** „1. im Rettungswesen und in der Katastrophenhilfe 740 Euro, ab Inkrafttreten der Verlängerung des Zivildienstes gemäß
  § 1 Abs. 5 Z 1 950 Euro, 2. in der Sozial- und Behindertenhilfe, in der Altenbetreuung, in der Krankenbetreuung, in der Betreuung von
  Drogenabhängigen, Vertriebenen, Asylwerbern, Flüchtlingen oder von Menschen in Schubhaft 550 Euro, ab Inkrafttreten der Verlängerung des
  Zivildienstes gemäß § 1 Abs. 5 Z 1 760 Euro und 3. ab Inkrafttreten der Verlängerung des Zivildienstes gemäß § 1 Abs. 5 Z 1 bei den
  weiteren in § 3 Abs. 2 genannten Dienstleistungsgebieten 210 Euro.“
* **§ 31 Abs 1 Z 4 ZDG:** „vier Fahrten im Monat während des ordentlichen Zivildienstes in beliebiger Richtung auf der in Z 1 genannten
  Strecke, soweit im selben Monat nicht Z 2 oder Z 3 anzuwenden ist“
* **§ 31 Abs 1 ZDG, letzter Satz davor:** „Der Ersatz gilt mit der Zurverfügungstellung einer bundesweit gültigen Netzkarte des öffentlichen
  Personenverkehrs (wie insbesondere des KlimaTicket Ö Zivildienst) als abgegolten.“
* **§ 31 Abs 4 ZDG:** „Ist der Zivildienstleistende länger als einen Monat vom Dienst abwesend, hat die Zivildienstserviceagentur die nach
  Abs. 1 Z 6 und 7 gebührenden Vergütungen von dem auf den Ablauf dieser Frist folgenden Monatsersten bis zum letzten Tag des Monats, in dem
  der Zivildienstleistende den Dienst wieder antritt, einzustellen.“
* **§ 31 Abs 5 ZDG:** „sind die notwendigen Fahrtkosten in den Fällen des Abs. 1 Z 1, 3, 4 und 5 innerhalb von drei Tagen nach Beendigung
  der Reise bei der Einrichtung (Dienstverrichtungsstelle) nachzuweisen. Wird der Nachweis innerhalb der genannten Frist unterlassen, so
  erlischt der Anspruch auf Reisekostenvergütung.“
* **§ 32 Abs 2 ZDG:** „Die Pauschalvergütung (Grundvergütung und Zuschläge) ist bis zum Monatsersten jeden Folgenmonats auszuzahlen.“
* **§ 32 Abs 5 ZDG:** „Der Zivildienstpflichtige hat zu Unrecht empfangene Bezüge der auszahlenden Stelle zu ersetzen.“
* **§ 76b Abs 8 ZDG:** „Vermögensrechtliche Ansprüche auf Grund des § 28 Abs. 1 verjähren, wenn diese nicht bis sechs Monate nach dem Ende
  der Ableistung des ordentlichen Zivildienstes geltend gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 25a Abs 2 (Prozentsätze) und § 28 Abs 3 bis 5 seit 1. Jänner 2023 (BGBl. I Nr. 208/2022, § 76a Abs 5), mit den höheren Sätzen „ab
Inkrafttreten der Verlängerung“ seit 29. Dezember 2026 (BGBl. I Nr. 126/2026, siehe `ZDG.Verlaengerung`); die Verlängerung tritt erst mit
einer Verordnung in Kraft, die noch nicht ergangen ist (Eingabe `verlaengerungAb`); § 32 Abs 2
(Auszahlung bis zum Monatsersten) seit 19. Juli 2024 (davor bis zum 15., `NOR40155173`); § 27 Abs 1 und 2 seit 1. November 2010
(die Fassung davor, `NOR40014282`, lautet dort gleich, ihr Quartiergeld ist nicht modelliert). §§ 31 und 34b in dieser Fassung seit 1. Jänner 2023, § 34
seit 19. Juli 2024, § 76b Abs 8 (Funktion ab Dienstende 2011). Die Funktionen mit Stichtag geben für frühere Zeitpunkte `none` oder
`offen`; die reinen Rechenschritte (Dreißigstel, Runden, Kostenträger) haben keinen Stichtag. Die Beträge der Pauschalvergütung stammen aus der Anmerkung zu § 25a mit den Verordnungen BGBl. II
Nr. 513/2022, 436/2023, 418/2024 und 112/2026 (ab 1. Juli 2026). Für 2027 gibt es keine neue Verordnung zu § 25a (Stand RIS
1. Jänner 2027); der Referenzbetrag bleibt bis 31. Juli 2027 bei 3 522,35 Euro (BGBl. II Nr. 402/2026), und § 25a nennt für 2027
weiter 17,76 vH. Das Modell führt die Beträge der Verordnung BGBl. II Nr. 112/2026 deshalb bis 31. Juli 2027 fort (Lesart:
sie ist unbefristet). Ab 1. August 2027 (neuer Referenzbetrag 3 564,79 Euro) gibt es `none`. Für die 22,71 vH nach einer Verlängerung gibt es noch keine Beträge.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 (Rechtssätze im RIS): VwGH und OGH zu ZDG §§ 25a, 27, 28, 31, 32 und 34.

* **OGH 7 Ob 279/01g** (RS0115981, ECLI:AT:OGH0002:2001:RS0115981, zu §§ 25, 25a, 28): Ein zivildienstleistendes Kind gilt bei
  durchschnittlichen Lebensverhältnissen wegen der Geld- und Sachleistungen als selbsterhaltungsfähig, und der Verpflegungsanspruch wird
  auch angerechnet, wenn er nur theoretisch zusteht. Unterhaltsrecht, hier nicht modelliert.
* **VwGH 17. 11. 2009, 2007/11/0126** (ECLI:AT:VWGH:2009:2007110126.X01): »Dienstort« der Verpflegungsverordnung ist die Ortsgemeinde der
  Dienststelle; dasselbe sagt § 27 Abs 3 ZDG.
* **VwGH 26. 1. 1993, 91/11/0168** (ECLI:AT:VWGH:1993:1991110168.X01): Bei § 31 Abs 1 Z 4 kommt es auf die Wohnung vor Antritt des
  Zivildienstes an; eine weitere Wohnung ändert daran nichts. Die Strecke ist daher im Modell keine Eingabe der Fahrtenzahl.
* **VwGH 26. 11. 2025, Ra 2025/12/0083** (ECLI:AT:VWGH:2025:RA2025120083.L02, zu § 13a GehG, **Analogie** für den Ersatz nach
  § 32 Abs 5 mit § 55 HGG 2001): »Demnach ist die Gutgläubigkeit beim Empfang von Übergenüssen schon dann nicht anzunehmen, wenn
  der Leistungsempfänger - nicht nach seinem subjektiven Wissen, sondern objektiv beurteilt - bei Anwendung eines
  durchschnittlichen Maßes an Sorgfalt an der Rechtmäßigkeit der ihm ausbezahlten Leistungen auch nur hätte Zweifel haben müssen.«
  Nach demselben Rechtssatz ist ein Irrtum bei der Auslegung einer Norm nur dann erkennbar, wenn die Anwendung offensichtlich
  falsch ist oder andere Umstände darauf hinweisen.
* **VwGH 7. 10. 1997, 96/11/0136** (ECLI:AT:VWGH:1997:1996110136.X02, zu § 32 Abs 5 mit § 50 HGG 1992): Der gute Glaube ist auch beim
  Ersatz nach § 32 Abs 5 zu prüfen; der heutige § 55 Abs 1 HGG 2001 nimmt Beträge in gutem Glauben selbst aus.

## Befunde

* **Die Beträge passen zu einem gemeinsamen Referenzbetrag (`tabelle_konsistent`):** Für jede der vier Kundmachungen gibt es einen
  Referenzbetrag, aus dem sich mit den Prozentsätzen des § 25a Abs 2 und dem Aufrunden des § 26 Abs 2 alle drei Beträge ergeben.
* **Die Rückreise am Ende fehlt in der Nachweisfrist (`rueckreise_ohne_nachweisfrist`):** § 31 Abs 5 nennt für das Erlöschen nur die
  Fahrten nach Z 1, 3, 4 und 5, nicht die Rückreise nach Z 2. Anders kann es in schlecht angebundenen Gebieten sein, wo § 31 Abs 7 für die
  Geltendmachung auf Abs 5 verweist (dort `offen`).
* **Zwei Stunden sind noch zumutbar (`zwei_stunden`):** Bei genau 120 Minuten Fahrzeit gilt die eigene Wohnung, erst ab 121 Minuten hat
  die Einrichtung für die Unterbringung zu sorgen (ohne besondere Erfordernisse der Dienstleistung).

## Nicht modelliert

* **§ 25 Abs 1, 1a und 2** (Katalog der Ansprüche und Naturalleistungen) und **Abs 3** (Minderung, soweit für die Leistung gesorgt wird),
  **Abs 5** (Pfändung).
* **§ 26 Abs 1** (Feststellung durch Verordnung): Die festgestellten Beträge sind Daten; die Bindung an das Gehalt selbst wird nicht
  nachgerechnet.
* **§ 27 Abs 3** (Begriff des Dienstortes), die Fahrzeit selbst und die Wahl des Bahnhofs (§ 27 Abs 1 Z 1): Die Fahrzeit ist Eingabe.
* **§ 28 Abs 1** (Verpflegung, Ausbildung, Bekleidung: Pflicht ohne Höhe; Verpflegungsgeld nach Verordnung), § 28a Abs 1, 1a und 3.
* **§ 31 Abs 2 und 3** (günstigstes Massenbeförderungsmittel, Pauschalsätze durch Verordnung), Abs 5 Satz 1, die Höhe des Ersatzes nach
  Abs 7 und 8 (schlecht angebundene Gebiete, Vertrauensperson).
* **§ 32 Abs 8** (abweichende Auszahlung im Einsatz nach § 21 Abs 1: `auszahlungSpaetestens` gibt dort `none`).
* **§ 32 Abs 4** (Bescheid auf Antrag; VwGH 82/01/0228, ECLI:AT:VWGH:1984:1982010228.X01, verlangt, dass der Antrag die Abweichung
  nennt), Abs 6 bis 8, die Abzüge bei neuer Zuweisung, § 32a, § 34 Abs 2 und 3 (Verweise auf das HGG 2001; Berechnung in den
  HGG-Modulen), § 34 Abs 5 (finanzieller Ausgleich ohne Rechtsanspruch).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 25a, 26, 27, 28, 28a, 31, 32, 34, 34b, 76b Abs 8 ZDG | `tabelle_konsistent`, `rueckreise_ohne_nachweisfrist`

namespace AustrianLawLean.ZDG.Bezuege

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-! ## § 25a und § 26: Pauschalvergütung -/

/-- Welcher Dienst geleistet wird. -/
inductive Dienst where
  | ordentlich
  /-- Außerordentlicher Zivildienst nach § 8a Abs 6 (im Anschluss an den ordentlichen). -/
  | einsatz8a
  /-- Außerordentlicher Zivildienst nach § 21 Abs 1. -/
  | einsatz21
  deriving DecidableEq, Repr

/-- § 25a Abs 2 Z 1: Grundvergütung 17,76 vH, in Zehntausendsteln.
    @nicht-modelliert 10005603/p25/abs1: Aufzählung der Ansprüche mit Verweisen auf die Einzelbestimmungen.
    @nicht-modelliert 10005603/p25/abs1a: Anspruch auf Verpflegung; Näheres in § 28 Abs 1.
    @nicht-modelliert 10005603/p25/abs2: Aufzählung der Naturalleistungen ohne Beträge oder Fristen.
    @nicht-modelliert 10005603/p25/abs3: Verweis auf die Minderungen der §§ 27 bis 31, die nicht als eigener Abzug gerechnet werden.
    @nicht-modelliert 10005603/p25/abs5: Verweis auf die Exekutionsordnung zur Pfändbarkeit; nicht geprüft. -/
def anteilGrund : Nat := 1776

/-- § 25a Abs 2 Z 1 am Tag `am`: 22,71 vH, sobald die Verlängerung in Kraft ist (`verlaengerungAb`), sonst 17,76 vH.
    @key 10005603/p25a/abs2 -/
def anteilGrundAm (verlaengerungAb : Option Datum) (am : Datum) : Nat :=
  if Verlaengerung.verlaengert verlaengerungAb am then 2271 else anteilGrund

/-- § 25a Abs 2 Z 2: Zuschlag in Zehntausendsteln; ordentlicher Dienst ohne Zuschlag. -/
def anteilZuschlag : Dienst → Nat
  | .ordentlich => 0
  | .einsatz8a => 5960
  | .einsatz21 => 5519

/-- § 26 Abs 2: auf volle 10 Cent aufrunden.
    @key 10005603/p26/abs2 -/
def aufrunden10 (cent : Nat) : Nat := (cent + 9) / 10 * 10

/-- § 25a Abs 2 und § 26 Abs 2: Betrag aus dem Referenzbetrag (in Cent) und dem Anteil in Zehntausendsteln. Der Bruchteil eines Cents
    wird zunächst aufgerundet; § 26 Abs 2 rundet auf volle 10 Cent auf (**Lesart**: auch Bruchteile eines Cents zählen als Bruchteile
    des Betrags).
    @key 10005603/p25a/abs2 -/
def betragAus (referenzCent anteil : Nat) : Nat := aufrunden10 ((referenzCent * anteil + 9999) / 10000)

/-- Die kundgemachten Monatsbeträge in Cent. -/
structure Tabelle where
  grund : Nat
  zuschlag8a : Nat
  zuschlag21 : Nat
  deriving DecidableEq, Repr

/-- Beträge der Anmerkung zu § 25a (BGBl. II Nr. 513/2022, 436/2023, 418/2024, 112/2026, dieser bis 31. Juli 2027 fortgeführt). Vor 2023 und ab dem 1. August 2027 `none`.
    @key 10005603/p26/abs1 -/
def tabelle (am : Datum) : Option Tabelle :=
  if Datum.lt am ⟨2023, 1, 1⟩ then none
  else if Datum.lt am ⟨2024, 1, 1⟩ then some ⟨53610, 179890, 166580⟩
  else if Datum.lt am ⟨2025, 1, 1⟩ then some ⟨58510, 196350, 181830⟩
  else if Datum.lt am ⟨2026, 7, 1⟩ then some ⟨60560, 203230, 188190⟩
  else if Datum.lt am ⟨2027, 8, 1⟩ then some ⟨62560, 209940, 194400⟩
  else none

/-- § 25a Abs 1 und 2: monatliche Pauschalvergütung (Grundvergütung und Zuschlag) in Cent.
    @key 10005603/p25a/abs1 -/
def pauschalverguetung (d : Dienst) (am : Datum) : Option Nat :=
  (tabelle am).map fun t => t.grund + match d with
    | .ordentlich => 0
    | .einsatz8a => t.zuschlag8a
    | .einsatz21 => t.zuschlag21

/-- Gibt es einen Kalendermonat mit dieser Länge und darin diesen Tag? -/
def tagImMonatGueltig (tag monatsLaenge : Nat) : Bool :=
  decide (28 ≤ monatsLaenge ∧ monatsLaenge ≤ 31 ∧ 1 ≤ tag ∧ tag ≤ monatsLaenge)

/-- § 25a Abs 3 im Antrittsmonat: Tage (in Dreißigsteln), für die Anspruch besteht. Antritt bis zum 5.: voller Monat (30). Sonst die
    Kalendertage ab dem Antritt bis Monatsende, je ein Dreißigstel. `none`, wenn es den Tag in einem solchen Monat nicht gibt.
    @key 10005603/p25a/abs3 -/
def dreissigstelAntritt (antrittsTag monatsLaenge : Nat) : Option Nat :=
  if tagImMonatGueltig antrittsTag monatsLaenge then some (if antrittsTag ≤ 5 then 30 else monatsLaenge - antrittsTag + 1) else none

/-- § 25a Abs 3 im Austrittsmonat: bis zum letzten Tag des Monats der volle Monat, sonst je Kalendertag ein Dreißigstel. `none`,
    wenn es den Tag in einem solchen Monat nicht gibt.
    @key 10005603/p25a/abs3 -/
def dreissigstelEnde (endTag monatsLaenge : Nat) : Option Nat :=
  if tagImMonatGueltig endTag monatsLaenge then some (if monatsLaenge ≤ endTag then 30 else endTag) else none

/-- § 25a Abs 3: Betrag zu `dreissigstel` Dreißigsteln, ungerundet. -/
def anteilsBetrag (monatsCent dreissigstel : Nat) : Rat := (monatsCent * dreissigstel : Nat) / 30

/-- § 54 Abs 3 HGG 2001 (über § 32 Abs 2 ZDG): der ausgezahlte Betrag, kaufmännisch auf ganze Cent gerundet. -/
def auszahlungsBetrag (monatsCent dreissigstel : Nat) : Nat := (2 * monatsCent * dreissigstel + 30) / 60

/-- § 25 Abs 4: Tage, die in den Zivildienst nicht eingerechnet werden (§ 15), bringen keinen Anspruch. `none`, wenn mehr Tage
    nicht eingerechnet sein sollen, als geleistet wurden.
    @key 10005603/p25/abs4 -/
def anspruchTage (tage nichtEingerechnet : Nat) : Option Nat :=
  if tage < nichtEingerechnet then none else some (tage - nichtEingerechnet)

/-! ## § 27: Unterbringung -/

/-- § 27 Abs 1 und 2 in dieser Fassung: seit 1. November 2010. -/
def seitUnterbringung2010 : Datum := ⟨2010, 11, 1⟩

/-- §§ 31 und 34b in dieser Fassung: seit 1. Jänner 2023. -/
def seitFahrten2023 : Datum := ⟨2023, 1, 1⟩

/-- § 34 in dieser Fassung: seit 19. Juli 2024. -/
def seitFamilienunterhalt2024 : Datum := ⟨2024, 7, 19⟩

/-- § 27 Abs 1: Die Einrichtung hat für die Unterbringung zu sorgen, wenn die tägliche Hin- und Rückfahrt zusammen mehr als zwei Stunden
    beträgt (Z 1) oder die Art der Dienstleistung oder des Einsatzes es erfordert (Z 2).
    @key 10005603/p27/abs1
    @nicht-modelliert 10005603/p27/abs3: Begriff des Dienstortes; das Modell nimmt die Fahrzeit zum Dienstort als Eingabe. -/
def unterbringungPflicht (am : Datum) (fahrzeitMinuten : Nat) (artErfordert : Wertung) : Wertung :=
  if Datum.lt am seitUnterbringung2010 then .offen
  else Wertung.oder (Wertung.ofBool (decide (120 < fahrzeitMinuten))) artErfordert

/-- § 27 Abs 2: Bei höchstens zwei Stunden hat der Zivildienstleistende die eigene Wohnung zu benützen und erhält die Fahrtkostenvergütung
    nach § 31 Abs 1 Z 7. Erfordert die Art des Dienstes die Unterbringung (Abs 1 Z 2), sagt Abs 2 nichts dazu: `offen`.
    @key 10005603/p27/abs2
    @key 10005603/p31/abs1/z7 -/
def fahrtkostenZ7 (am : Datum) (fahrzeitMinuten : Nat) (artErfordert : Wertung) : Wertung :=
  if Datum.lt am seitUnterbringung2010 then .offen
  else if 120 < fahrzeitMinuten then .nein
  else match artErfordert with
    | .nein => .ja
    | _ => .offen

/-! ## § 28: Zivildienstgeld an die Rechtsträger -/

/-- § 28 Abs 3: Aufgabengebiet der Einrichtung. -/
inductive Gebiet where
  /-- Rettungswesen oder Katastrophenhilfe (Abs 4 Z 1). -/
  | rettungKatastrophe
  /-- Sozial- und Behindertenhilfe, Alten- oder Krankenbetreuung, Betreuung von Drogenabhängigen, Vertriebenen, Asylwerbern,
      Flüchtlingen oder Menschen in Schubhaft (Abs 4 Z 2). -/
  | sozial
  | sonstiges
  deriving DecidableEq, Repr

/-- § 28 Abs 3 Satz 1 und 2: Ist der Rechtsträger von einer Gebietskörperschaft beherrscht? Eine bloß vertragliche Leistung ohne sonstige
    Bindung gilt nicht als Beherrschung.
    @key 10005603/p28/abs3 -/
def beherrschtIm (beherrscht nurVertraglich : Wertung) : Wertung := Wertung.und beherrscht (Wertung.nicht nurVertraglich)

/-- § 28 Abs 3 und 4: Zivildienstgeld je Zivildienstleistendem und Monat in Cent; `none`, wenn offen oder vor dem 1. 1. 2023. `verlaengerungAb`: erster Tag, ab dem die
    Verlängerung nach § 1 Abs 5 Z 1 in Kraft ist (`none`: keine Verordnung).
    Gebietskörperschaften und von ihnen beherrschte Rechtsträger erhalten nichts (`some 0`).
    @key 10005603/p28/abs4
    @nicht-modelliert 10005603/p28/abs1: Pflichten der Rechtsträger (Verpflegung, Ausbildung, Bekleidung, Beiträge), nicht gerechnet.
    @nicht-modelliert 10005603/p28a/abs1: Feststellungsbescheid des Landeshauptmanns über das Gebiet; Zuständigkeit und Verfahren.
    @nicht-modelliert 10005603/p28a/abs1a: Abänderung und Aufhebung des Bescheids durch den Bundesminister; Aufsichtsverfahren.
    @nicht-modelliert 10005603/p28a/abs3: Verweis auf die Härteklausel des § 56 HGG 2001 und Zuständigkeit für die Auszahlung. -/
def zivildienstgeld (verlaengerungAb : Option Datum) (am : Datum) (g : Gebiet) (gebietskoerperschaft : Bool)
    (beherrscht nurVertraglich : Wertung) : Option Nat :=
  if Datum.lt am ⟨2023, 1, 1⟩ then none
  else
    let satz :=
      if Verlaengerung.verlaengert verlaengerungAb am then
        match g with | .rettungKatastrophe => 95000 | .sozial => 76000 | .sonstiges => 21000
      else match g with | .rettungKatastrophe => 74000 | .sozial => 55000 | .sonstiges => 0
    if satz = 0 ∨ gebietskoerperschaft then some 0
    else match beherrschtIm beherrscht nurVertraglich with
      | .ja => some 0
      | .nein => some satz
      | .offen => none

/-- § 28 Abs 5: Der volle Monat bringt den Monatsbetrag; bei Bruchteilen eines Monats für jeden Kalendertag ein Dreißigstel, höchstens
    der Monatsbetrag; für nicht eingerechnete Zeiten nichts. `none` bei unmöglichen Tagen (Monat ohne 28 bis 31 Tage, mehr Tage
    als der Monat hat, mehr nicht eingerechnete als geleistete Tage).
    @key 10005603/p28/abs5 -/
def zivildienstgeldAnteil (monatsCent monatsLaenge tage nichtEingerechnet : Nat) : Option Rat :=
  if monatsLaenge < 28 ∨ 31 < monatsLaenge ∨ monatsLaenge < tage then none
  else (anspruchTage tage nichtEingerechnet).map fun t =>
    if monatsLaenge ≤ t then (monatsCent : Rat) else anteilsBetrag monatsCent (min 30 t)

/-- § 28a Abs 2: Bei festgestelltem Verstoß (§ 55 Abs 5) darf der Bund eine Aushilfe bis zur Höhe der monatlichen Leistungen gewähren.
    Eine Ermächtigung, kein Anspruch: `offen` statt `ja`, wenn die Höhe passt. `offen` auch vor 2023.
    @key 10005603/p28a/abs2 -/
def aushilfeMoeglich (am : Datum) (verstossFestgestellt : Bool) (aushilfeCent monatsCent : Nat) : Wertung :=
  if Datum.lt am seitFahrten2023 then .offen
  else if !verstossFestgestellt ∨ monatsCent < aushilfeCent then .nein else .offen

/-! ## § 31: Fahrtkosten -/

/-- Die Reisen des § 31 Abs 1; die Ziffern werden in den Funktionen unten angewandt.
    @nicht-modelliert 10005603/p31/abs1/satz1: Einleitungssatz zum Ersatz der notwendigen Fahrtkosten; die Höhe wird nicht gerechnet.
    @nicht-modelliert 10005603/p31/abs1/z6a: Reisen für eine Überwachungsbehörde; keine eigene Regel außer dem Kostenträger. -/
inductive Reise where
  | antritt | rueckkehrEnde | freistellung | monatsfahrt | versetzung | taeglichImDienstort | ueberwachung
  | taeglichAusWohnung | auftrag
  /-- Reise der Vertrauensperson (§ 31 Abs 8). -/
  | vertrauensperson
  deriving DecidableEq, Repr

/-- Wer die Reise bezahlt. -/
inductive Traeger where
  | bund | rechtstraeger
  deriving DecidableEq, Repr

/-- § 32 Abs 1 und 3: Z 1 bis 7 und die Reisen der Vertrauensperson trägt der Bund, Reisen im Auftrag der Einrichtung (Z 8) der
    Rechtsträger.
    @key 10005603/p31/abs1/z8
    @key 10005603/p32/abs1
    @key 10005603/p32/abs3 -/
def kostentraeger : Reise → Traeger
  | .auftrag => .rechtstraeger
  | _ => .bund

/-- § 31 Abs 1 Z 4: vier Fahrten im Monat im ordentlichen Zivildienst, außer im selben Monat gilt Z 2 oder Z 3, und nur soweit die
    Erfordernisse des Dienstes es zulassen (Wertung). Ergebnis: höchstens so viele Fahrten; `none`, wenn die Wertung offen ist.
    @key 10005603/p31/abs1/z4 -/
def monatsfahrten (am : Datum) (ordentlich endeOderFreistellungImMonat : Bool) (erfordernisseLassenZu : Wertung) : Option Nat :=
  if Datum.lt am seitFahrten2023 then none
  else if !ordentlich ∨ endeOderFreistellungImMonat then some 0
  else match erfordernisseLassenZu with
    | .ja => some 4
    | .nein => some 0
    | .offen => none

/-- § 31 Abs 1 letzter Satz: Mit einer bundesweit gültigen Netzkarte gilt der Ersatz als abgegolten, außer in schlecht angebundenen
    Gebieten für die Reisen nach Z 1 bis 4 (Abs 7 bleibt unberührt; letzter Satz des Abs 1). Für die Reise der Vertrauensperson (Abs 8)
    sagt Abs 1 nichts: `none`.
    @key 10005603/p31/abs1/z1
    @key 10005603/p31/abs1/z2
    @key 10005603/p31/abs1/z3
    @key 10005603/p31/abs1/s1 -/
def ersatzAbgegolten (am : Datum) (netzkarte unterversorgt : Bool) (r : Reise) : Option Bool :=
  if Datum.lt am seitFahrten2023 ∨ r = .vertrauensperson then none
  else some (netzkarte && !(unterversorgt && (r == .antritt || r == .rueckkehrEnde || r == .freistellung || r == .monatsfahrt)))

/-- § 31 Abs 5 Satz 2: Nachweis binnen drei Tagen nur für die Fahrten nach Z 1, 3, 4 und 5.
    @key 10005603/p31/abs1/z5
    @key 10005603/p31/abs5/satz2 -/
def nachweisPflicht : Reise → Bool
  | .antritt | .freistellung | .monatsfahrt | .versetzung => true
  | _ => false

/-- § 31 Abs 5: Der Anspruch ist erloschen, wenn ein Nachweis verlangt ist und bis zum Ende der Frist von drei Tagen nach der Reise nicht
    erbracht wurde. Regel und Kalender der Fristverschiebung sind Parameter (**Lesart**: es wird gehandelt, also verschiebt sich das Ende).
    Offen ist es für die Rückreise in schlecht angebundenen Gebieten (Abs 7 verweist auf Abs 5) und für die Vertrauensperson (Abs 8,
    „sinngemäß“). Mit Fahrschein oder ohne Nachweispflicht `nein`; die Netzkarte steht in `ersatzAbgegolten`.
    @key 10005603/p31/abs5/satz3
    @nicht-modelliert 10005603/p31/abs5/satz1: Ersatz in bestimmten Fällen auf Verlangen der Einfachheit und Zweckmäßigkeit wegen; Verwaltungsentscheidung.
    @nicht-modelliert 10005603/p31/abs2: Höhe nach dem günstigsten Massenbeförderungsmittel und der Reisegebührenvorschrift; Tarife sind nicht Teil des Gesetzes.
    @nicht-modelliert 10005603/p31/abs3: Ermächtigung zu Pauschalsätzen durch Verordnung.
    @nicht-modelliert 10005603/p31/abs7: Höhe des Ersatzes in schlecht angebundenen Gebieten; die Folge für die Nachweisfrist steht in `erloschen` als `offen`.
    @nicht-modelliert 10005603/p31/abs8: Höhe der Vergütung der Vertrauensperson; die sinngemäße Frist steht in `erloschen` als `offen`. -/
def erloschen (r : Reise) (fahrschein unterversorgt : Bool) (regel : Regel) (k : Fristkalender) (reiseEnde nachweis : Datum) : Wertung :=
  if Datum.lt reiseEnde seitFahrten2023 ∨ nachweis.jahr < 2000 then .offen
  else if fahrschein then .nein
  else if (r == .rueckkehrEnde && unterversorgt) || r == .vertrauensperson then .offen
  else if !nachweisPflicht r then .nein
  else Wertung.nicht ((regel.ende k (reiseEnde.toTag + 3)).rechtzeitig nachweis.toTag)

/-- § 31 Abs 6: Auszahlung binnen zwei Monaten nach Beendigung der Reise (Z 1 bis 5, ohne Fahrschein). Ob sich das Ende an einem
    freien Tag verschiebt, ordnet der Text nicht an: Das Ergebnis nennt den rechnerischen und den nach `regel` verschobenen Tag
    (Tageszahlen). `none` für Reisen vor 2023 und vor dem Jahr 2000.
    @key 10005603/p31/abs6 -/
def auszahlungBis (regel : Regel) (k : Fristkalender) (reiseEnde : Datum) : Option (Nat × Nat) :=
  if Datum.lt reiseEnde seitFahrten2023 then none
  else
    let t := (reiseEnde.plusMonate 2).toTag
    some (t, (regel.ende k t).spaet)

/-- Zeitraum, in dem die Vergütung nach Z 6 und 7 eingestellt ist. -/
structure Einstellung where
  von : Datum
  bis : Datum
  deriving DecidableEq, Repr

/-- Ergebnis zu § 31 Abs 4 Satz 2. -/
inductive Einstellungsfolge where
  | keine
  | ein (zeitraum : Einstellung)
  | offen
  deriving DecidableEq, Repr

/-- Die Einstellung, wenn der Monat am Tag `ablauf` endet. -/
def einstellungNach (ablauf rueckkehr : Datum) : Einstellungsfolge :=
  if Datum.le rueckkehr ablauf then .keine
  else
    let naechster : Datum := if ablauf.monat = 12 then ⟨ablauf.jahr + 1, 1, 1⟩ else ⟨ablauf.jahr, ablauf.monat + 1, 1⟩
    let letzter : Datum := ⟨rueckkehr.jahr, rueckkehr.monat, Datum.tageImMonat rueckkehr.jahr rueckkehr.monat⟩
    if Datum.lt letzter naechster then .keine else .ein ⟨naechster, letzter⟩

/-- § 31 Abs 4 Satz 2: Dauert die Abwesenheit ab `beginn` länger als einen Monat (Rückkehr `rueckkehr`), ist von dem auf den Ablauf
    dieser Frist folgenden Monatsersten bis zum letzten Tag des Rückkehrmonats einzustellen. Ob der erste Abwesenheitstag mitzählt, sagt
    der Text nicht: Der Monat endet am gleichbezeichneten Tag oder am Tag davor; weichen die Ergebnisse ab, `offen`. Am Wochenende wird
    nicht verschoben (**Lesart**: am Ablauf hängt keine Handlung). Fällt die Abwesenheit auf Krankheit oder Dienstfreistellung
    (`krankOderFrei`), steht Satz 1 (Anspruch unberührt) neben Satz 2: eine Einstellung ist dann `offen`.
    @key 10005603/p31/abs1/z6
    @key 10005603/p31/abs4/satz1
    @key 10005603/p31/abs4/satz2 -/
def einstellung (beginn rueckkehr : Datum) (krankOderFrei : Bool) : Einstellungsfolge :=
  if Datum.lt beginn seitFahrten2023 then .offen else
  let a := einstellungNach (beginn.plusMonate 1) rueckkehr
  let b := einstellungNach (beginn.plusMonate 1).vortag rueckkehr
  if a ≠ b then .offen
  else if krankOderFrei && a ≠ .keine then .offen
  else a

/-- Beginn am Monatsende: Der Monat ab 31. Jänner endet Ende Februar; ein Beginn am 1. März lässt den April frei. -/
example : einstellung ⟨2026, 1, 31⟩ ⟨2026, 2, 27⟩ false = .keine ∧ einstellung ⟨2026, 1, 31⟩ ⟨2026, 4, 2⟩ false = .ein ⟨⟨2026, 3, 1⟩, ⟨2026, 4, 30⟩⟩ ∧
    einstellung ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ false = .keine ∧ einstellung ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ false = .offen := by decide +kernel

/-! ## § 32: Auszahlung und Übergenuss -/

/-- § 32 Abs 2 und 8: Die Pauschalvergütung für den Monat ist bis zum Ersten des folgenden Monats auszuzahlen (**Lesart**: »jeden
    Folgenmonats« ist der Monat nach dem Bezugsmonat). Nach § 54 Abs 1 HGG 2001 (`NOR40262484`, über § 32 Abs 2 Satz 2) wird ein Auszahlungstag, der auf
    Samstag, Sonntag oder gesetzlichen Feiertag fällt, auf den vorangehenden Werktag vorgezogen. Ob der Satz „Dies gilt nicht für Beträge,
    die unbar ausgezahlt werden“ auch diese Regel oder nur die für Dienstfreistellungen ausnimmt, ist offen: Das Ergebnis nennt den
    vorgezogenen und den unverschobenen Tag. Für Bezugsmonate bis Juli 2024 `none` (damals bis zum 15.), ebenso im Einsatz nach § 21 Abs 1
    (Abs 8 erlaubt dort Abweichungen).
    @key 10005603/p32/abs2
    @nicht-modelliert 10005603/p32/abs4: Bescheid auf Antrag; Verfahren.
    @nicht-modelliert 10005603/p32/abs7: Zuständigkeit des Bundesverwaltungsgerichts.
    @nicht-modelliert 10005603/p32/abs8: Abweichende Auszahlung im Einsatz; `auszahlungSpaetestens` gibt dort `none`.
    @key 10005603/p32a/abs2
    @nicht-modelliert 10005603/p32a/abs1: Befugnis zur Überweisung auf ein Bezugskonto. -/
def auszahlungSpaetestens (d : Dienst) (k : Fristkalender) (jahr monat : Nat) : Option (Datum × Datum) :=
  if d = .einsatz21 then none
  else if Datum.lt ⟨jahr, monat, 1⟩ ⟨2024, 8, 1⟩ then none
  else
    let erster : Datum := if monat = 12 then ⟨jahr + 1, 1, 1⟩ else ⟨jahr, monat + 1, 1⟩
    some (Datum.ofTag (rueckVerschiebeP (Regel.art5.frei k false) AustrianLawLean.AVG.Fristen.maxVerschiebung erster.toTag), erster)

/-- § 32 Abs 5 und Abs 6 (Widerruf der Zivildiensterklärung) mit § 55 Abs 1 HGG 2001: zu Unrecht empfangene Bezüge sind zu ersetzen, soweit sie nicht in gutem Glauben empfangen
    wurden. `guterGlaube` ist objektiv zu beurteilen: nicht, was die Person selbst für richtig hielt, sondern ob sie bei
    durchschnittlicher Sorgfalt an der Rechtmäßigkeit hätte zweifeln müssen (VwGH zu § 13a GehG, siehe Rechtsprechung; die
    Übertragung auf § 55 HGG 2001 ist eine **Analogie**).
    @key 10005603/p32/abs5
    @key 10005603/p32/abs6 -/
def uebergenussErsatz (zuUnrecht : Bool) (guterGlaube : Wertung) : Wertung :=
  HGG.Verjaehrung.ersatzpflichtig zuUnrecht guterGlaube

/-! ## § 34 und § 34b: Familienunterhalt und Entschädigung -/

/-- § 34 Abs 1: Familienunterhalt, Partnerunterhalt und Wohnkostenbeihilfe im ordentlichen Zivildienst und im Einsatz nach § 8a Abs 6,
    der an ihn anschließt, „wie er einem Wehrpflichtigen nach § 23 HGG 2001 zusteht“: Die Dienstart ist notwendig (`nein` sonst), die
    Voraussetzungen des HGG 2001 sind nicht geprüft (`offen`).
    @key 10005603/p34/abs1
    @nicht-modelliert 10005603/p34/abs2: Gleichstellungen für die sinngemäße Anwendung des HGG 2001.
    @nicht-modelliert 10005603/p34/abs3: Zuständigkeit, Antragstellung und Auszahlung im Verfahren.
    @nicht-modelliert 10005603/p34/abs4: Zuständigkeit des Bundesverwaltungsgerichts.
    @nicht-modelliert 10005603/p34/abs5: Ausgleich in Härtefällen ohne Rechtsanspruch; Ermessen.
    @nicht-modelliert 10005603/p34b/abs2: Zuständigkeit und Verweise auf das HGG 2001 für die Bemessung. -/
def familienunterhaltAnspruch (am : Datum) (d : Dienst) (anschliessend : Bool) : Option Wertung :=
  if Datum.lt am seitFamilienunterhalt2024 then none
  else some <| match d with
    | .ordentlich => .offen
    | .einsatz8a => if anschliessend then .offen else .nein
    | .einsatz21 => .nein

/-- § 34b Abs 1: Entschädigung oder Fortzahlung der Dienstbezüge nur im außerordentlichen Zivildienst nach § 21 Abs 1, „wie er einem
    Wehrpflichtigen zusteht“: Die Dienstart ist notwendig (`nein` sonst), die Voraussetzungen des HGG 2001 sind nicht geprüft (`offen`).
    @key 10005603/p34b/abs1 -/
def entschaedigungAnspruch (am : Datum) (d : Dienst) : Option Wertung :=
  if Datum.lt am seitFahrten2023 then none else some (if d = .einsatz21 then .offen else .nein)

/-! ## § 76b Abs 8: Verjährung -/

/-- § 76b Abs 8: Vermögensrechtliche Ansprüche auf Grund des § 28 Abs 1 (Verpflegung, Ausbildung, Bekleidung, Versicherungsbeiträge,
    Pauschalvergütung) sind rechtzeitig geltend gemacht bis sechs Monate nach dem Ende des ordentlichen Zivildienstes. Ob sich das Ende
    an einem freien Tag verschiebt, ordnet der Text nicht an: rechnerisches und nach `regel` verschobenes Ende, dazwischen `offen`. Berührt
    die Frist das Frühjahr 2020 (welches COVID-19-Gesetz den Anspruch erfasst, ist offen), bleibt sie bis zum verlängerten Ende `offen`.
    `offen` auch vor 2011.
    @key 10005603/p76b/abs8
    @nicht-modelliert 10005603/p76b/abs1: Übergang für vor dem 1. März 1997 angetretene Dienste.
    @nicht-modelliert 10005603/p76b/abs2: Übergang für Zivildiensterklärungen vor 1997.
    @nicht-modelliert 10005603/p76b/abs3: Ausgelaufene Anerkennung von Trägern nach § 12b (1997).
    @nicht-modelliert 10005603/p76b/abs4: Ausgelaufene Verträge mit Rechtsträgern (1998).
    @nicht-modelliert 10005603/p76b/abs5: Ausgelaufene Verträge mit Rechtsträgern (2000).
    @nicht-modelliert 10005603/p76b/abs6: Ausgelaufene Verträge mit Rechtsträgern (2000).
    @nicht-modelliert 10005603/p76b/abs7: Ermächtigung zum Kostenersatz für Dienste vor 2001.
    @nicht-modelliert 10005603/p76b/abs9: Verzicht ist jederzeit möglich; keine Voraussetzung oder Frist.
    @nicht-modelliert 10005603/p76b/abs14: Übergang zur Dienstfreistellung für vor 2019 angetretene Dienste.
    @nicht-modelliert 10005603/p76b/abs10: Übergang für vor dem 1. Juni 2011 eingeleitete Verfahren nach § 34.
    @nicht-modelliert 10005603/p76b/abs11: Übergang anhängiger Verfahren an den Beirat (2014).
    @nicht-modelliert 10005603/p76b/abs12: Löschpflicht für Daten (2018).
    @nicht-modelliert 10005603/p76b/abs13: Übergang zum Nachweis eines Moduls durch Einrichtungen (bis 2020). -/
def anspruchRechtzeitig (regel : Regel) (k : Fristkalender) (dienstEnde geltend : Datum) : Wertung :=
  if Datum.lt dienstEnde ⟨2011, 1, 1⟩ ∨ geltend.jahr < 2000 then .offen
  else
    let t := (dienstEnde.plusMonate 6).toTag
    GrundverkehrFrist.offenBis ((Ende.aus t (regel.ende k t).spaet).rechtzeitig geltend.toTag)
      (GrundverkehrFrist.beruehrt2020 dienstEnde (GrundverkehrFrist.spaetestesEnde (dienstEnde.plusMonate 6)))
      (GrundverkehrFrist.endeAvgOderArt5 (GrundverkehrFrist.verlaengertAntrag dienstEnde (dienstEnde.plusMonate 6))) geltend

/-! ## Sätze -/

/-- Aufrunden nach § 26 Abs 2: nie weniger, weniger als 10 Cent mehr, immer ein volles Zehnfaches. -/
theorem zdg_aufrunden_grenzen (c : Nat) : c ≤ aufrunden10 c ∧ aufrunden10 c < c + 10 ∧ aufrunden10 c % 10 = 0 := by
  unfold aufrunden10; omega

example : aufrunden10 62558 = 62560 ∧ aufrunden10 62560 = 62560 := by decide

/-- Befund: Zu jeder der vier Kundmachungen gibt es einen Referenzbetrag, aus dem alle drei Beträge nach § 25a Abs 2 und § 26 Abs 2
    folgen. -/
theorem tabelle_konsistent :
    ∀ e ∈ [(301820, (⟨53610, 179890, 166580⟩ : Tabelle)), (329445, ⟨58510, 196350, 181830⟩), (340980, ⟨60560, 203230, 188190⟩),
      (352234, ⟨62560, 209940, 194400⟩)],
      betragAus e.1 anteilGrund = e.2.grund ∧ betragAus e.1 (anteilZuschlag .einsatz8a) = e.2.zuschlag8a ∧
        betragAus e.1 (anteilZuschlag .einsatz21) = e.2.zuschlag21 := by
  decide

/-- Vor dem 1. Juli 2026 605,60 Euro Grundvergütung, ab dann 625,60 Euro bis Ende Juli 2027; davor und danach unbekannt. -/
theorem grundverguetung_stichtage :
    pauschalverguetung .ordentlich ⟨2026, 6, 30⟩ = some 60560 ∧ pauschalverguetung .ordentlich ⟨2026, 7, 1⟩ = some 62560 ∧
      pauschalverguetung .ordentlich ⟨2022, 12, 31⟩ = none ∧ pauschalverguetung .ordentlich ⟨2027, 1, 1⟩ = some 62560 ∧
      pauschalverguetung .ordentlich ⟨2027, 7, 31⟩ = some 62560 ∧ pauschalverguetung .ordentlich ⟨2027, 8, 1⟩ = none ∧
      pauschalverguetung .einsatz21 ⟨2026, 7, 1⟩ = some 256960 := by
  decide

/-- Der Einsatz nach § 8a Abs 6 bringt nie weniger als jener nach § 21 Abs 1, und beide mehr als der ordentliche Dienst. -/
theorem zuschlag_rang (t : Datum) (a b c : Nat) (ha : pauschalverguetung .ordentlich t = some a)
    (hb : pauschalverguetung .einsatz8a t = some b) (hc : pauschalverguetung .einsatz21 t = some c) : a < c ∧ c < b := by
  have h : ∀ x, tabelle t = some x → 0 < x.zuschlag21 ∧ x.zuschlag21 < x.zuschlag8a := by
    intro x hx
    unfold tabelle at hx
    repeat' split at hx
    all_goals cases hx
    all_goals decide
  cases ht : tabelle t with
  | none => simp [pauschalverguetung, ht] at ha
  | some x =>
    have := h x ht
    simp [pauschalverguetung, ht] at ha hb hc
    omega

example : ∃ a b c, pauschalverguetung .ordentlich ⟨2026, 7, 1⟩ = some a ∧ pauschalverguetung .einsatz8a ⟨2026, 7, 1⟩ = some b ∧
    pauschalverguetung .einsatz21 ⟨2026, 7, 1⟩ = some c := ⟨62560, 272500, 256960, by decide, by decide, by decide⟩

/-- Antritt bis zum 5. bringt den vollen Monat, ab dem 6. nur die Tage; Ende vor dem letzten Tag anteilig. -/
theorem verguetung_antritt_grenzen :
    dreissigstelAntritt 5 31 = some 30 ∧ dreissigstelAntritt 6 31 = some 26 ∧ dreissigstelAntritt 6 28 = some 23 ∧
      dreissigstelEnde 28 28 = some 30 ∧ dreissigstelEnde 27 28 = some 27 ∧ dreissigstelEnde 30 31 = some 30 := by
  decide

/-- Unmögliche Tage und Monatslängen ergeben keine Antwort: Tag 0, Tag nach dem Monatsende, Monate mit 27 oder 32 Tagen. -/
theorem verguetung_tage_unmoeglich :
    dreissigstelAntritt 0 31 = none ∧ dreissigstelAntritt 32 31 = none ∧ dreissigstelAntritt 31 31 = some 1 ∧
      dreissigstelAntritt 1 28 = some 30 ∧ dreissigstelAntritt 1 27 = none ∧ dreissigstelEnde 1 32 = none ∧
      dreissigstelEnde 0 30 = none ∧ dreissigstelEnde 31 30 = none := by
  decide

/-- Ein späterer Antritt im selben Monat bringt nie mehr. -/
theorem verguetung_antritt_monoton (t l a b : Nat) (ha : dreissigstelAntritt t l = some a) (hb : dreissigstelAntritt (t + 1) l = some b) :
    b ≤ a := by
  unfold dreissigstelAntritt tagImMonatGueltig at ha hb
  split at ha <;> split at hb
  · rename_i h1 h2
    simp only [decide_eq_true_eq] at h1 h2
    simp only [Option.some.injEq] at ha hb
    subst ha hb
    split <;> split <;> omega
  all_goals simp at ha hb

example : (23 : Nat) ≤ 30 := verguetung_antritt_monoton 5 28 30 23 (by decide) (by decide)

example : anteilsBetrag 62560 ((dreissigstelAntritt 6 31).getD 0) = 162656 / 3 ∧
    auszahlungsBetrag 62560 ((dreissigstelAntritt 6 31).getD 0) = 54219 := by
  decide +kernel

/-- Genau zwei Stunden: eigene Wohnung und Fahrtkosten; eine Minute mehr: Unterbringung. -/
theorem zwei_stunden :
    unterbringungPflicht ⟨2026, 1, 1⟩ 120 .nein = .nein ∧ fahrtkostenZ7 ⟨2026, 1, 1⟩ 120 .nein = .ja ∧ unterbringungPflicht ⟨2026, 1, 1⟩ 121 .nein = .ja ∧
      fahrtkostenZ7 ⟨2026, 1, 1⟩ 121 .nein = .nein ∧ unterbringungPflicht ⟨2026, 1, 1⟩ 60 .ja = .ja ∧ fahrtkostenZ7 ⟨2026, 1, 1⟩ 60 .ja = .offen := by
  decide

/-- Nie beides zugleich: Wo die Einrichtung unterzubringen hat, gibt es keine Fahrtkosten nach Z 7. -/
theorem unterbringung_oder_fahrtkosten (am : Datum) (m : Nat) (w : Wertung) (h : unterbringungPflicht am m w = .ja) :
    fahrtkostenZ7 am m w ≠ .ja := by
  unfold unterbringungPflicht at h
  unfold fahrtkostenZ7
  by_cases h0 : Datum.lt am seitUnterbringung2010
  · rw [ite_eq_left h0]; decide
  rw [ite_eq_right h0] at h
  rw [ite_eq_right h0]
  by_cases h1 : 120 < m
  · simp [h1]
  · rw [decide_eq_false h1] at h
    simp only [h1, ite_false]
    cases w with
    | ja => decide
    | nein => cases h
    | offen => cases h

example : unterbringungPflicht ⟨2026, 1, 1⟩ 200 .offen = .ja := by decide

/-- Gebietskörperschaft, Beherrschung und sonstige Gebiete bringen nichts; reine Vertragsbindung ist keine Beherrschung. -/
theorem zivildienstgeld_faelle :
    zivildienstgeld none ⟨2026, 1, 1⟩ .rettungKatastrophe false .nein .nein = some 74000 ∧
      zivildienstgeld none ⟨2026, 1, 1⟩ .sozial false .ja .ja = some 55000 ∧
      zivildienstgeld none ⟨2026, 1, 1⟩ .sozial false .ja .nein = some 0 ∧
      zivildienstgeld none ⟨2026, 1, 1⟩ .sozial false .offen .nein = none ∧
      zivildienstgeld none ⟨2026, 1, 1⟩ .sozial true .nein .nein = some 0 ∧
      zivildienstgeld none ⟨2026, 1, 1⟩ .sonstiges false .nein .nein = some 0 ∧
      zivildienstgeld none ⟨2022, 12, 31⟩ .sozial false .nein .nein = none ∧
      zivildienstgeld (some ⟨2030, 1, 1⟩) ⟨2029, 12, 31⟩ .sozial false .nein .nein = some 55000 ∧
      zivildienstgeld (some ⟨2030, 1, 1⟩) ⟨2030, 1, 1⟩ .sozial false .nein .nein = some 76000 ∧
      zivildienstgeld (some ⟨2030, 1, 1⟩) ⟨2030, 1, 1⟩ .rettungKatastrophe false .nein .nein = some 95000 ∧
      zivildienstgeld (some ⟨2030, 1, 1⟩) ⟨2030, 1, 1⟩ .sonstiges false .nein .nein = some 21000 ∧
      anteilGrundAm (some ⟨2030, 1, 1⟩) ⟨2030, 1, 1⟩ = 2271 ∧ anteilGrundAm (some ⟨2030, 1, 1⟩) ⟨2029, 12, 31⟩ = 1776 := by
  decide

/-- Wer 15 von 30 Tagen leistet, bringt dem Rechtsträger die halbe Rettungsgeld-Höhe. -/
theorem zivildienstgeld_anteil_beispiele :
    zivildienstgeldAnteil 74000 30 15 0 = some 37000 ∧ zivildienstgeldAnteil 74000 30 30 15 = some 37000 ∧
    zivildienstgeldAnteil 74000 28 28 0 = some 74000 ∧ zivildienstgeldAnteil 74000 31 31 0 = some 74000 ∧
    zivildienstgeldAnteil 74000 32 1 0 = none ∧ zivildienstgeldAnteil 74000 27 1 0 = none ∧
    zivildienstgeldAnteil 74000 30 31 0 = none ∧ zivildienstgeldAnteil 74000 30 15 16 = none ∧
    zivildienstgeldAnteil 74000 30 15 15 = some 0 ∧ zivildienstgeldAnteil 74000 31 30 0 = some 74000 := by decide +kernel

example : aushilfeMoeglich ⟨2026, 1, 1⟩ true 60000 62560 = .offen ∧ aushilfeMoeglich ⟨2026, 1, 1⟩ true 70000 62560 = .nein ∧
    aushilfeMoeglich ⟨2026, 1, 1⟩ false 1 62560 = .nein ∧ aushilfeMoeglich ⟨2022, 12, 31⟩ false 1 62560 = .offen := by decide

/-- Vier Monatsfahrten nur im ordentlichen Dienst ohne Ende oder Freistellung im Monat. -/
theorem monatsfahrten_faelle :
    monatsfahrten ⟨2026, 1, 1⟩ true false .ja = some 4 ∧ monatsfahrten ⟨2026, 1, 1⟩ true true .ja = some 0 ∧ monatsfahrten ⟨2026, 1, 1⟩ false false .ja = some 0 ∧
      monatsfahrten ⟨2026, 1, 1⟩ true false .offen = none := by
  decide

/-- Befund: Die Rückreise am Ende (Z 2) steht nicht in der Nachweisfrist und kann außerhalb schlecht angebundener Gebiete daran nicht
    scheitern. -/
theorem rueckreise_ohne_nachweisfrist (f : Bool) (r : Regel) (k : Fristkalender) (a b : Datum)
    (ha : ¬ Datum.lt a seitFahrten2023) (hb : ¬ b.jahr < 2000) : erloschen .rueckkehrEnde f false r k a b = .nein := by
  unfold erloschen
  rw [ite_eq_right (not_or.mpr ⟨ha, hb⟩)]
  cases f <;> rfl

/-- Vor dem Stichtag der jeweiligen Fassung: keine Antwort bzw. `offen`. -/
theorem vor_geltungsbeginn :
    unterbringungPflicht ⟨2010, 10, 31⟩ 121 .nein = .offen ∧ unterbringungPflicht ⟨2010, 11, 1⟩ 121 .nein = .ja ∧
      fahrtkostenZ7 ⟨2010, 10, 31⟩ 60 .nein = .offen ∧ monatsfahrten ⟨2022, 12, 31⟩ true false .ja = none ∧
      ersatzAbgegolten ⟨2022, 12, 31⟩ true false .antritt = none ∧
      erloschen .antritt false false .art5 kalender2026 ⟨2022, 12, 31⟩ ⟨2023, 3, 1⟩ = .offen ∧
      einstellung ⟨2022, 12, 31⟩ ⟨2023, 6, 1⟩ false = .offen ∧ familienunterhaltAnspruch ⟨2024, 7, 18⟩ .ordentlich false = none ∧
      entschaedigungAnspruch ⟨2022, 12, 31⟩ .einsatz21 = none := by
  decide +kernel

/-- Nachweis nach drei Tagen (Reise bis Montag, 1. Juni 2026, Nachweis bis Donnerstag, 4. Juni 2026, Fronleichnam, verschoben auf
    Freitag): am 5. Juni noch rechtzeitig, am 8. nicht mehr. -/
theorem fahrtnachweis_grenze :
    erloschen .antritt false false .art5 kalender2026 ⟨2026, 6, 1⟩ ⟨2026, 6, 5⟩ = .nein ∧
      erloschen .antritt false false .art5 kalender2026 ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = .ja ∧
      erloschen .antritt true false .art5 kalender2026 ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = .nein ∧
      erloschen .rueckkehrEnde false true .art5 kalender2026 ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = .offen := by
  decide +kernel

example : ersatzAbgegolten ⟨2026, 1, 1⟩ true false .antritt = some true ∧ ersatzAbgegolten ⟨2026, 1, 1⟩ true true .antritt = some false ∧
    ersatzAbgegolten ⟨2026, 1, 1⟩ true true .taeglichAusWohnung = some true ∧ ersatzAbgegolten ⟨2026, 1, 1⟩ false false .antritt = some false ∧
    ersatzAbgegolten ⟨2026, 1, 1⟩ true false .vertrauensperson = none := by decide

/-- Reise bis 31. Dezember 2026: rechnerisch bis Sonntag, 28. Februar 2027, verschoben bis Montag, 1. März. -/
example : auszahlungBis .art5 kalender2026 ⟨2026, 12, 31⟩ = some ((⟨2027, 2, 28⟩ : Datum).toTag, (⟨2027, 3, 1⟩ : Datum).toTag) ∧
    auszahlungBis .art5 kalender2026 ⟨2026, 6, 15⟩ = some ((⟨2026, 8, 15⟩ : Datum).toTag, (⟨2026, 8, 17⟩ : Datum).toTag) ∧
    auszahlungBis .art5 kalender2026 ⟨2022, 12, 31⟩ = none ∧
    auszahlungBis .art5 kalender2026 ⟨2023, 1, 1⟩ ≠ none ∧ auszahlungBis .art5 kalender2026 ⟨2024, 7, 18⟩ ≠ none := by decide +kernel

/-- Abwesenheit ab 10. Jänner 2026: bis 10. Februar ist es ein Monat, bei Rückkehr im Februar ist nichts einzustellen, bei Rückkehr am
    2. März der März; bei Krankheit `offen`. Beginn am 1. Jänner und Rückkehr am 15. Februar: offen, ob der Februar einzustellen ist. -/
theorem verguetung_einstellung_grenzen :
    einstellung ⟨2026, 1, 10⟩ ⟨2026, 2, 10⟩ false = .keine ∧ einstellung ⟨2026, 1, 10⟩ ⟨2026, 2, 20⟩ false = .keine ∧
      einstellung ⟨2026, 1, 10⟩ ⟨2026, 3, 2⟩ false = .ein ⟨⟨2026, 3, 1⟩, ⟨2026, 3, 31⟩⟩ ∧
      einstellung ⟨2026, 1, 10⟩ ⟨2026, 3, 2⟩ true = .offen ∧ einstellung ⟨2026, 1, 1⟩ ⟨2026, 2, 15⟩ false = .offen := by
  decide +kernel

/-- Fällt der Monatserste auf Neujahr oder ein Wochenende, liegt der vorgezogene Tag davor. -/
example : auszahlungSpaetestens .ordentlich kalender2026 2026 12 = some (⟨2026, 12, 31⟩, ⟨2027, 1, 1⟩) ∧
    auszahlungSpaetestens .ordentlich kalender2026 2024 7 = none ∧
    auszahlungSpaetestens .ordentlich kalender2026 2024 8 = some (⟨2024, 8, 30⟩, ⟨2024, 9, 1⟩) ∧
    auszahlungSpaetestens .ordentlich kalender2026 2026 10 = some (⟨2026, 10, 30⟩, ⟨2026, 11, 1⟩) ∧
    auszahlungSpaetestens .einsatz21 kalender2026 2026 1 = none := by decide +kernel

example : uebergenussErsatz true .nein = .ja ∧ uebergenussErsatz true .ja = .nein ∧ uebergenussErsatz true .offen = .offen ∧
    uebergenussErsatz false .nein = .nein := by decide

/-- Die Entschädigung ist nur im Einsatz nach § 21 Abs 1 möglich, der Familienunterhalt dort ausgeschlossen; im ordentlichen Dienst umgekehrt. -/
theorem entschaedigung_statt_familienunterhalt :
    entschaedigungAnspruch ⟨2026, 1, 1⟩ .einsatz21 = some .offen ∧ familienunterhaltAnspruch ⟨2026, 1, 1⟩ .einsatz21 true = some .nein ∧
      entschaedigungAnspruch ⟨2026, 1, 1⟩ .ordentlich = some .nein ∧ familienunterhaltAnspruch ⟨2026, 1, 1⟩ .ordentlich false = some .offen ∧
      familienunterhaltAnspruch ⟨2026, 1, 1⟩ .einsatz8a false = some .nein := by
  decide

/-- Sechs Monate nach Dienstende am 31. März 2026 ist der 30. September 2026 (Mittwoch). -/
theorem zdg_verjaehrung_grenze :
    anspruchRechtzeitig .art5 kalender2026 ⟨2026, 3, 31⟩ ⟨2026, 9, 30⟩ = .ja ∧
      anspruchRechtzeitig .art5 kalender2026 ⟨2026, 3, 31⟩ ⟨2026, 10, 1⟩ = .nein ∧
      anspruchRechtzeitig .art5 kalender2026 ⟨2026, 4, 4⟩ ⟨2026, 10, 5⟩ = .offen ∧
      anspruchRechtzeitig .art5 kalender2026 ⟨2010, 3, 31⟩ ⟨2010, 4, 1⟩ = .offen ∧
      anspruchRechtzeitig .art5 kalender2026 ⟨2019, 9, 30⟩ ⟨2020, 4, 15⟩ = .offen ∧
      anspruchRechtzeitig .art5 kalender2026 ⟨2019, 9, 30⟩ ⟨2020, 6, 1⟩ = .nein ∧
      anspruchRechtzeitig .art5 kalender2026 ⟨2019, 9, 21⟩ ⟨2020, 4, 15⟩ = .offen := by
  decide +kernel

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : zivildienstgeld none ⟨2022, 12, 31⟩ .sonstiges false .nein .nein = none ∧
    zivildienstgeld none ⟨2023, 1, 1⟩ .sonstiges false .nein .nein ≠ none := by decide +kernel

end AustrianLawLean.ZDG.Bezuege
