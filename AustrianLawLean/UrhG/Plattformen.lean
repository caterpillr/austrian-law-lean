import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: große Online-Plattformen (§§ 89a bis 89c UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 89a (`NOR40241427`), § 89b (`NOR40241431`),
§ 89c (`NOR40241429`).

Ergänzend gelesen: § 116 Abs 13 (Inkrafttreten).

Zitate:
* **§ 89a Abs 1 Satz 2 UrhG:** „Wenn er unbefugt ein Werk oder einen sonstigen Schutzgegenstand auf eine in § 18c beschriebene Weise sendet oder zur Verfügung stellt,
  haftet er einem dadurch Geschädigten aus Verschulden, sofern er nicht nachweist, dass er unter Berücksichtigung des Grundsatzes der Verhältnismäßigkeit“.
* **§ 89b Abs 1 Satz 2 UrhG:** „Diensteanbieter sind nicht zu einer allgemeinen Überwachung verpflichtet.“
* **§ 89b Abs 3 Satz 1 UrhG:** „Maßnahmen nach § 89a Abs. 1 Z 2 dürfen nicht bewirken, dass der Zugang zu einem kleinen Ausschnitt eines Werks oder sonstigen
  Schutzgegenstands automationsunterstützt gesperrt oder ein solcher Ausschnitt automationsunterstützt entfernt wird.“
* **§ 89b Abs 6 Satz 3 UrhG:** „Nimmt der Beschwerdegegner nicht unverzüglich oder offenbar unzureichend Stellung, so ist das Werk oder der sonstige
  Schutzgegenstand unbeschadet des Rechtes des Rechteinhabers, gegen den Nutzer gerichtlich vorzugehen, zugänglich zu machen.“
* **§ 89c Abs 4 UrhG:** „Die Aufsichtsbehörde hat nach Maßgabe des Abs. 2 über einen Anbieter je nach Schwere des Verstoßes eine Geldstrafe in der Höhe von bis zu
  einer Million Euro zu verhängen, wenn dieser“.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 89a und § 89b Abs 1 bis 6 gelten seit 1. Jänner 2022 bzw. dem Tag nach der Kundmachung (§ 116 Abs 13); bestehende Anbieter hatten § 89b bis 1. April 2022, neue
binnen drei Monaten umzusetzen; § 89b Abs 7 bis 9 und § 89c seit 1. März 2022. Die Umsetzungsfrist ist nicht gerechnet. Wer Anbieter einer großen Online-Plattform
ist (§ 18c), ist Eingabe.

## Rechtsprechung

`ris.py judikatur "UrhG §89a" --gericht Justiz` (ebenso §§ 89b, 89c): keine Rechtssätze verzeichnet. Das heißt nur, dass unter dieser Norm nichts verzeichnet ist.
EU-Recht (Art 17 Richtlinie (EU) 2019/790) ist nicht gelesen.

## Spannungen

### § 89c Abs 2 Z 4 lit b: Geldstrafe für andere Verstöße als in Abs 4
**Art:** Wortlaut.
**Wortlaut:** Abs 2 Z 4 lit b ordnet bei wiederholtem Nichtentsprechen eine Geldstrafe an, Abs 4 nennt als Strafgründe nur systematische Sperren und das
Beschwerdeverfahren (Abs 4 Z 1 und 2).
**Rechtsprechung:** keine verzeichnet.
**Modell:** `geldstrafeHoechst` rechnet nur die Gründe des Abs 4; für Informationen (Abs 2 Z 3) und Online-Formular (Z 4) antwortet sie offen.

**Annahmen:** Ob eine Nutzung unbefugt ist, alle Anstrengungen unternommen wurden, ein Vorbringen sofort als missbräuchlich zu erkennen ist, die Gefahr dargelegt
und Vorsorge getroffen ist und eine Stellungnahme offenbar unzureichend ist, sind Wertungen. ‚250 Kilobyte‘ ist in Bytes mit offenem Zwischenraum gerechnet.

## Nicht modelliert

* @nicht-modelliert 10001848/p89a/abs2: Maßstäbe der Verhältnismäßigkeit (Art, Publikum, Umfang, Werkart, Mittel, Kosten, Anliegen der Nutzer); sie stecken in den Wertungen.
* @nicht-modelliert 10001848/p89a/abs4/satz1: Verweisung, dass § 16 ECG nicht gilt; das Providerprivileg ist hier nicht gerechnet.
* @nicht-modelliert 10001848/p89a/abs4/satz2: Vorbehalt zugunsten des § 16 ECG ohne eigene Rechtsfolge.
* @nicht-modelliert 10001848/p89a/abs5: Vorbehalt der Haftung nach § 87 ohne eigene Rechtsfolge.
* @nicht-modelliert 10001848/p89b/abs1/satz2: Verbot einer allgemeinen Überwachungspflicht ohne rechenbare Voraussetzung.
* @nicht-modelliert 10001848/p89b/abs2: Informationspflicht über die Maßnahmen; Verletzung rechnet `aufsichtsverfahren`.
* @nicht-modelliert 10001848/p89b/abs4/satz2: Gestaltung des Online-Formulars.
* @nicht-modelliert 10001848/p89b/abs4/satz3: Inhalt des Online-Formulars.
* @nicht-modelliert 10001848/p89b/abs5/satz1: Pflicht zur Einrichtung des Beschwerdeverfahrens; Verletzung rechnen `aufsichtsverfahren` und `geldstrafeHoechst`.
* @nicht-modelliert 10001848/p89b/abs5/satz2: Begriffsbestimmung, deren Merkmale die Z 1 bis 5 sind.
* @nicht-modelliert 10001848/p89b/abs5/z1: Gestaltung der Einbringungsfunktion.
* @nicht-modelliert 10001848/p89b/abs5/z2: Unverzügliche Bearbeitung, ohne rechenbare Dauer.
* @nicht-modelliert 10001848/p89b/abs5/z3: Unverzügliches Einholen der Stellungnahmen; die Folge rechnet `zugaenglichNachBeschwerde`.
* @nicht-modelliert 10001848/p89b/abs5/z4: Überprüfung durch Menschen.
* @nicht-modelliert 10001848/p89b/abs6/satz1: Aufforderung zur Stellungnahme; die Folge rechnet `zugaenglichNachBeschwerde`.
* @nicht-modelliert 10001848/p89b/abs6/satz2: Begründungsform der Stellungnahme; als Eingabe `Stellungnahme`.
* @nicht-modelliert 10001848/p89b/abs7/satz4: Aufgabe der Beschwerdestelle (Vorschlag oder Mitteilung).
* @nicht-modelliert 10001848/p89b/abs8/satz1: Richtlinien der Beschwerdestelle.
* @nicht-modelliert 10001848/p89b/abs8/satz2: Inhalt der Richtlinien.
* @nicht-modelliert 10001848/p89b/abs9/satz1: Jahresbericht.
* @nicht-modelliert 10001848/p89b/abs9/satz2: Monatliche Zusammenfassung.
* @nicht-modelliert 10001848/p89c/abs1/satz1: Bezeichnung der Behörde (KommAustria).
* @nicht-modelliert 10001848/p89c/abs1/satz2: Aufsichtsaufgaben ohne eigene Rechtsfolge; das Verfahren rechnet `aufsichtsverfahren`.
* @nicht-modelliert 10001848/p89c/abs1/satz3: Organisation der RTR-GmbH.
* @nicht-modelliert 10001848/p89c/abs3: Verhältnismäßigkeit der Aufträge als Ermessensmaßstab.
* @nicht-modelliert 10001848/p89c/abs5/satz1: Bemessung der Geldstrafe, Ermessen.
* @nicht-modelliert 10001848/p89c/abs5/z1: Bemessungsumstand Finanzkraft.
* @nicht-modelliert 10001848/p89c/abs5/z2: Bemessungsumstand Nutzerzahl.
* @nicht-modelliert 10001848/p89c/abs5/z3: Bemessungsumstand frühere Verstöße.
* @nicht-modelliert 10001848/p89c/abs5/z4: Bemessungsumstand Nachlässigkeit.
* @nicht-modelliert 10001848/p89c/abs5/z5: Bemessungsumstand Beitrag zur Wahrheitsfindung.
* @nicht-modelliert 10001848/p89c/abs5/z6: Bemessungsumstand Vorkehrungen.
* @nicht-modelliert 10001848/p89c/abs7: Verwendung der Strafgelder.
* @nicht-modelliert 10001848/p89c/abs8/satz1: Evaluierungspflicht der Behörde.
* @nicht-modelliert 10001848/p89c/abs8/satz2: Inhalt der Evaluierung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 89a, 89b, 89c UrhG | `haftung_beispiele`, `ausschnitt_beispiele`, `beschwerde_beispiele`, `aufsicht_beispiele`

namespace AustrianLawLean.UrhG.Plattformen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-- § 89a Abs 1 Satz 1: Der Anbieter hat die Erlaubnis einzuholen.
    @key 10001848/p89a/abs1/satz1 -/
def erlaubnisEinzuholen (grossePlattform nutzungNach18c : Wertung) : Anspruchsfolge := folgtWenn (und grossePlattform nutzungNach18c)

/-- Welcher Maßstab für die Entlastung gilt. -/
inductive Massstab where
  /-- § 89a Abs 1 Z 1 bis 3. -/
  | voll
  /-- Abs 3 Satz 1: junger, kleiner Anbieter. -/
  | klein
  /-- Abs 3 Satz 2: junger, kleiner Anbieter mit mehr als fünf Millionen monatlichen Besuchern. -/
  | kleinMitVerhindern
  deriving DecidableEq, Repr

/-- § 89a Abs 3: Dienste, die der Öffentlichkeit im EWR seit weniger als drei Jahren zur Verfügung stehen, mit höchstens 10 Millionen Euro Jahresumsatz; darunter, wenn
    die durchschnittlichen monatlichen Besucher (Vorjahr) fünf Millionen übersteigen. `monate`: seit wie vielen vollen Monaten, `umsatzCent`, `besucher`.
    @key 10001848/p89a/abs3/satz1
    @key 10001848/p89a/abs3/satz2 -/
def massstab (monate umsatzCent besucher : Nat) : Massstab :=
  if monate < 36 ∧ umsatzCent ≤ 1000000000 then (if 5000000 < besucher then .kleinMitVerhindern else .klein) else .voll

/-- Die Nachweise des Anbieters. -/
structure Nachweise where
  /-- Z 1: alle Anstrengungen um die Erlaubnis. -/
  erlaubnisBemueht : Wertung
  /-- Z 2: alle Anstrengungen, dass Werke mit einschlägigen Informationen nicht verfügbar sind (hohe Branchenstandards). -/
  werkeNichtVerfuegbar : Wertung
  /-- Z 3 erster Teil: nach Hinweis unverzüglich gesperrt oder entfernt. -/
  unverzueglichGesperrt : Wertung
  /-- Z 3 zweiter Teil und Abs 3 Satz 2: alle Anstrengungen, künftiges Hochladen zu verhindern. -/
  kuenftigVerhindert : Wertung
  deriving DecidableEq, Repr

/-- Hat der Anbieter nachgewiesen, was sein Maßstab verlangt?
    @key 10001848/p89a/abs1/z1
    @key 10001848/p89a/abs1/z2
    @key 10001848/p89a/abs1/z3 -/
def entlastet (m : Massstab) (n : Nachweise) : Wertung :=
  match m with
  | .voll => und n.erlaubnisBemueht (und n.werkeNichtVerfuegbar (und n.unverzueglichGesperrt n.kuenftigVerhindert))
  | .klein => und n.erlaubnisBemueht n.unverzueglichGesperrt
  | .kleinMitVerhindern => und n.erlaubnisBemueht (und n.unverzueglichGesperrt n.kuenftigVerhindert)

/-- § 89a Abs 1 Satz 2: Haftet der Anbieter einem Geschädigten? Bei unbefugter Sendung oder Zurverfügungstellung und Verschulden, sofern er sich nicht entlastet.
    @key 10001848/p89a/abs1/satz2 -/
def haftung (unbefugt geschaedigt verschuldet : Wertung) (m : Massstab) (n : Nachweise) : Anspruchsfolge :=
  match und unbefugt (und geschaedigt verschuldet) with
  | .nein => .nichtAusDieser
  | g => match entlastet m n with
    | .ja => .ausgeschlossen
    | .nein => folgtWenn g
    | .offen => .offen

/-- § 89b Abs 1 Satz 1: Maßnahmen dürfen nicht bewirken, dass ein von Nutzern hochgeladener Gegenstand, bei dem kein Verstoß vorliegt (auch: Ausnahme oder Beschränkung),
    nicht verfügbar ist. `ja`: Die Wirkung ist verboten. `nein` sagt nur, dass dieser Halbsatz sie nicht verbietet.
    @key 10001848/p89b/abs1/satz1 -/
def sperreUnzulaessig (vonNutzernHochgeladen keinVerstoss durchMassnahmeNichtVerfuegbar : Wertung) : Wertung :=
  und vonNutzernHochgeladen (und keinVerstoss durchMassnahmeNichtVerfuegbar)

/-- Art und Umfang eines Ausschnitts (§ 89b Abs 3 Satz 4). -/
inductive Ausschnitt where
  /-- Film oder Laufbild, Sekunden. -/
  | film (sekunden : Nat)
  /-- Tonspur, Sekunden. -/
  | tonspur (sekunden : Nat)
  /-- Text, Zeichen. -/
  | text (zeichen : Nat)
  /-- Lichtbild oder Grafik, Datenvolumen in Byte. -/
  | bild (byte : Nat)
  deriving DecidableEq, Repr

/-- § 89b Abs 3 Satz 4: Überschreitet der Ausschnitt die Grenze? Bei Bildern zählt 250 Kilobyte als 250 000 oder 256 000 Byte; dazwischen offen. -/
def innerhalbDerGrenze : Ausschnitt → Wertung
  | .film s | .tonspur s => ofBool (decide (s ≤ 15))
  | .text z => ofBool (decide (z ≤ 160))
  | .bild b => if b ≤ 250000 then ja else if 256000 < b then nein else offen

/-- § 89b Abs 3 Satz 4: Ist ein kleiner Ausschnitt gegeben? Die Teile Dritter sind mit eigenen Inhalten zu weniger als der Hälfte verbunden und halten die Grenze ein.
    @key 10001848/p89b/abs3/satz4 -/
def kleinerAusschnitt (drittanteilUnterHaelfte : Wertung) (a : Ausschnitt) : Wertung := und drittanteilUnterHaelfte (innerhalbDerGrenze a)

/-- § 89b Abs 3 Satz 1 und 3: Darf gegen den kleinen Ausschnitt automationsunterstützt gesperrt werden? Nur ausnahmsweise, wenn der Rechteinhaber für einen Zeitraum die
    Gefahr für die Verwertung ausreichend darlegt und anders vorgesorgt ist. Bei größeren Ausschnitten sagt Abs 3 nichts.
    @key 10001848/p89b/abs3/satz1
    @key 10001848/p89b/abs3/satz3 -/
def automatischeSperreZulaessig (klein gefahrDargelegt vorsorgeGetroffen : Wertung) : Anspruchsfolge :=
  match klein with
  | .nein => .nichtAusDieser
  | .offen => .offen
  | .ja => match und gefahrDargelegt vorsorgeGetroffen with
    | .ja => .nichtAusDieser
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- § 89b Abs 3 Satz 2: Verlangt der Rechteinhaber mit den nötigen Informationen Maßnahmen gegen die Nutzung eines kleinen Ausschnitts, hat die Plattform die
    Nutzungen zu identifizieren und ihn zu informieren.
    @key 10001848/p89b/abs3/satz2 -/
def ausschnittMelden (klein begehrt informationBereitgestellt : Wertung) : Anspruchsfolge := folgtWenn (und klein (und begehrt informationBereitgestellt))

/-- § 89b Abs 4 Satz 1: Bringt der Nutzer vor oder beim Hochladen vor, die Nutzung sei erlaubt, ist der Inhalt zugänglich zu machen, sofern das Vorbringen nicht sofort
    als missbräuchlich erkennbar ist.
    @key 10001848/p89b/abs4/satz1 -/
def zugaenglichNachVorbringen (vorgebracht offenkundigMissbraeuchlich : Wertung) : Anspruchsfolge := folgtWenn (und vorgebracht (nicht offenkundigMissbraeuchlich))

/-- Beschwerdegegner-Reaktion (Abs 6). -/
inductive Stellungnahme where
  /-- Nicht unverzüglich. -/
  | verspaetetOderKeine
  | offenbarUnzureichend
  | angemessenBegruendet
  | nochNichtFaellig
  deriving DecidableEq, Repr

/-- § 89b Abs 6 Satz 3: Ist der Upload zugänglich zu machen? Nach begründetem Vorbringen, wenn der Beschwerdegegner nicht unverzüglich oder offenbar unzureichend
    Stellung nimmt. Gegen den Nutzer kann er gerichtlich vorgehen.
    @key 10001848/p89b/abs6/satz3 -/
def zugaenglichNachBeschwerde (begruendetVorgebracht : Wertung) (s : Stellungnahme) : Anspruchsfolge :=
  match s with
  | .verspaetetOderKeine | .offenbarUnzureichend => folgtWenn begruendetVorgebracht
  | .angemessenBegruendet => .nichtAusDieser
  | .nochNichtFaellig => .offen

/-- § 89b Abs 5 Z 5: Das Verfahren soll in der Regel binnen zwei Wochen ab Einbringung abgeschlossen werden können. Bis dahin `ja`; später `offen`, weil die Regel
    Ausnahmen zulässt.
    @key 10001848/p89b/abs5/z5 -/
def beschwerdeInRegelfrist (einbringung abschluss : Datum) : Wertung :=
  if abschluss.toTag ≤ (einbringung.plusTage 14).toTag then ja else offen

/-- § 89b Abs 7 Satz 3: Die Beschwerdestelle kann erst angerufen werden, wenn man sich an den Anbieter gewandt und keine Antwort erhalten hat oder die Beilegung
    scheiterte.
    @key 10001848/p89b/abs7/satz1
    @key 10001848/p89b/abs7/satz2
    @key 10001848/p89b/abs7/satz3 -/
def beschwerdestelleAnrufbar (anAnbieterGewandt keineAntwortOderKeineBeilegung : Wertung) : Anspruchsfolge :=
  folgtWenn (und anAnbieterGewandt keineAntwortOderKeineBeilegung)

/-- Verstoß nach § 89c Abs 2 Z 1 bis 4. -/
inductive Verstoss where
  /-- Z 1: systematische, beträchtliche Nichtverfügbarkeit erlaubter Inhalte. -/
  | systematischeSperren
  /-- Z 2: Beschwerdeverfahren fehlt oder ist nicht wirksam und zügig. -/
  | beschwerdeverfahren
  /-- Z 3: Informationen nach § 89b Abs 2 fehlen. -/
  | informationen
  /-- Z 4: Online-Formular fehlt oder ist nicht wie vorgeschrieben. -/
  | onlineFormular
  deriving DecidableEq, Repr

/-- Folge nach § 89c Abs 2 Z 4 lit a und b. -/
inductive Aufsichtsfolge where
  /-- Aufsichtsverfahren mit Bescheid auf Herstellung des rechtmäßigen Zustands. -/
  | bescheidAuftrag
  /-- Verfahren zur Verhängung einer Geldstrafe. -/
  | geldstrafenverfahren
  | nichtAusDieser
  | offen
  deriving DecidableEq, Repr

/-- § 89c Abs 2: Bei vorläufiger Einschätzung eines Verstoßes (Z 1 bis 4) Aufsichtsverfahren. Gegen einen Anbieter, gegen den schon mehr als einmal ein Bescheid nach lit a
    erging und der einem solchen nicht entspricht, Geldstrafenverfahren (lit b), sonst Bescheidauftrag (lit a).
    @key 10001848/p89c/abs2/satz1
    @key 10001848/p89c/abs2/z1
    @key 10001848/p89c/abs2/z2
    @key 10001848/p89c/abs2/z3
    @key 10001848/p89c/abs2/z4/satz1
    @key 10001848/p89c/abs2/s1
    @key 10001848/p89c/abs2/z4/lita
    @key 10001848/p89c/abs2/z4/litb -/
def aufsichtsverfahren (auffassungEinesVerstosses : Wertung) (bisherigeBescheide : Nat) (bescheidNichtEntsprochen : Wertung) : Aufsichtsfolge :=
  match auffassungEinesVerstosses with
  | .nein => .nichtAusDieser
  | .offen => .offen
  | .ja =>
    if 2 ≤ bisherigeBescheide then
      match bescheidNichtEntsprochen with
      | .ja => .geldstrafenverfahren
      | .nein => .bescheidAuftrag
      | .offen => .offen
    else .bescheidAuftrag

/-- § 89c Abs 2 lit a: Die Behörde setzt eine Frist von längstens vier Wochen. Ist die gesetzte Frist zulässig (Tage)?
    @key 10001848/p89c/abs2/z4/lita -/
def bescheidfristZulaessig (tage : Nat) : Bool := tage ≤ 28

/-- § 89c Abs 4: Höchstbetrag der Geldstrafe in Cent. Nur für die Verstöße des Abs 4 Z 1 und 2; bei den anderen ist die Grundlage offen.
    @key 10001848/p89c/abs4/satz1
    @key 10001848/p89c/abs4/z1
    @key 10001848/p89c/abs4/z2 -/
def geldstrafeHoechst : Verstoss → Option Nat
  | .systematischeSperren | .beschwerdeverfahren => some 100000000
  | .informationen | .onlineFormular => none

/-- § 89c Abs 6: Beschwerden gegen Geldstrafen und Bescheidaufträge haben keine aufschiebende Wirkung; das Bundesverwaltungsgericht kann sie zuerkennen, wenn nach
    Abwägung ein schwerer, nicht wiedergutzumachender Schaden entstünde.
    @key 10001848/p89c/abs6/satz1
    @key 10001848/p89c/abs6/satz2 -/
def aufschiebendeWirkungZuerkennbar (antrag schwererSchadenNachAbwaegung : Wertung) : Anspruchsfolge := folgtWenn (und antrag schwererSchadenNachAbwaegung)

/-! ## Sätze -/

/-- Alle Nachweise erbracht. -/
def alle : Nachweise := ⟨ja, ja, ja, ja⟩

theorem massstab_beispiele :
    massstab 35 1000000000 5000000 = .klein ∧ massstab 35 1000000000 5000001 = .kleinMitVerhindern ∧ massstab 36 1000000000 0 = .voll ∧
    massstab 35 1000000001 0 = .voll := by decide

theorem haftung_beispiele :
    erlaubnisEinzuholen ja ja = .besteht ∧ erlaubnisEinzuholen nein ja = .nichtAusDieser ∧ erlaubnisEinzuholen ja nein = .nichtAusDieser ∧
    haftung ja ja ja .voll alle = .ausgeschlossen ∧ haftung ja ja ja .voll { alle with erlaubnisBemueht := nein } = .besteht ∧
    haftung ja ja ja .voll { alle with werkeNichtVerfuegbar := nein } = .besteht ∧
    haftung ja ja ja .voll { alle with unverzueglichGesperrt := nein } = .besteht ∧ haftung ja ja ja .voll { alle with kuenftigVerhindert := nein } = .besteht ∧
    haftung ja ja ja .klein { alle with werkeNichtVerfuegbar := nein, kuenftigVerhindert := nein } = .ausgeschlossen ∧
    haftung ja ja ja .kleinMitVerhindern { alle with werkeNichtVerfuegbar := nein } = .ausgeschlossen ∧
    haftung ja ja ja .kleinMitVerhindern { alle with kuenftigVerhindert := nein } = .besteht ∧
    haftung ja ja ja .klein { alle with unverzueglichGesperrt := nein } = .besteht ∧ haftung ja ja ja .klein { alle with erlaubnisBemueht := offen } = .offen ∧
    haftung nein ja ja .voll alle = .nichtAusDieser ∧ haftung ja nein ja .voll alle = .nichtAusDieser ∧ haftung ja ja nein .voll alle = .nichtAusDieser := by decide

theorem ausschnitt_beispiele :
    innerhalbDerGrenze (.film 15) = ja ∧ innerhalbDerGrenze (.film 16) = nein ∧ innerhalbDerGrenze (.tonspur 15) = ja ∧ innerhalbDerGrenze (.tonspur 16) = nein ∧
    innerhalbDerGrenze (.text 160) = ja ∧ innerhalbDerGrenze (.text 161) = nein ∧ innerhalbDerGrenze (.bild 250000) = ja ∧
    innerhalbDerGrenze (.bild 250001) = offen ∧ innerhalbDerGrenze (.bild 256000) = offen ∧ innerhalbDerGrenze (.bild 256001) = nein ∧
    kleinerAusschnitt ja (.film 10) = ja ∧ kleinerAusschnitt nein (.film 10) = nein ∧ sperreUnzulaessig ja ja ja = ja ∧ sperreUnzulaessig nein ja ja = nein ∧ sperreUnzulaessig ja nein ja = nein ∧ sperreUnzulaessig ja ja nein = nein ∧
    automatischeSperreZulaessig ja ja ja = .nichtAusDieser ∧ automatischeSperreZulaessig ja ja nein = .ausgeschlossen ∧
    automatischeSperreZulaessig ja nein ja = .ausgeschlossen ∧ automatischeSperreZulaessig nein nein nein = .nichtAusDieser ∧
    automatischeSperreZulaessig offen ja ja = .offen ∧ automatischeSperreZulaessig ja offen ja = .offen ∧
    ausschnittMelden ja ja ja = .besteht ∧ ausschnittMelden ja ja nein = .nichtAusDieser ∧ ausschnittMelden nein ja ja = .nichtAusDieser := by decide

theorem beschwerde_beispiele :
    zugaenglichNachVorbringen ja nein = .besteht ∧ zugaenglichNachVorbringen ja ja = .nichtAusDieser ∧ zugaenglichNachVorbringen nein nein = .nichtAusDieser ∧
    zugaenglichNachBeschwerde ja .verspaetetOderKeine = .besteht ∧ zugaenglichNachBeschwerde ja .offenbarUnzureichend = .besteht ∧
    zugaenglichNachBeschwerde ja .angemessenBegruendet = .nichtAusDieser ∧ zugaenglichNachBeschwerde ja .nochNichtFaellig = .offen ∧
    zugaenglichNachBeschwerde nein .verspaetetOderKeine = .nichtAusDieser ∧ beschwerdestelleAnrufbar ja ja = .besteht ∧
    beschwerdestelleAnrufbar nein ja = .nichtAusDieser ∧ beschwerdestelleAnrufbar ja nein = .nichtAusDieser := by decide

theorem beschwerde_regelfrist :
    beschwerdeInRegelfrist ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = ja ∧ beschwerdeInRegelfrist ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = offen := by decide +kernel

theorem aufsicht_beispiele :
    aufsichtsverfahren ja 0 ja = .bescheidAuftrag ∧ aufsichtsverfahren ja 1 ja = .bescheidAuftrag ∧ aufsichtsverfahren ja 2 ja = .geldstrafenverfahren ∧
    aufsichtsverfahren ja 2 nein = .bescheidAuftrag ∧ aufsichtsverfahren ja 2 offen = .offen ∧ aufsichtsverfahren nein 2 ja = .nichtAusDieser ∧
    aufsichtsverfahren offen 0 ja = .offen ∧ bescheidfristZulaessig 28 = true ∧ bescheidfristZulaessig 29 = false ∧
    geldstrafeHoechst .systematischeSperren = some 100000000 ∧ geldstrafeHoechst .beschwerdeverfahren = some 100000000 ∧
    geldstrafeHoechst .informationen = none ∧ geldstrafeHoechst .onlineFormular = none ∧ aufschiebendeWirkungZuerkennbar ja ja = .besteht ∧
    aufschiebendeWirkungZuerkennbar ja nein = .nichtAusDieser ∧ aufschiebendeWirkungZuerkennbar nein ja = .nichtAusDieser := by decide

end AustrianLawLean.UrhG.Plattformen
