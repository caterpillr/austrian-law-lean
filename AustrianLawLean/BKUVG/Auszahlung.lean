import AustrianLawLean.ASVG.Auszahlung104

/-!
# Beamten-Kranken- und Unfallversicherung: Aufrechnung, Auszahlung, Sonderzahlungen, Rückforderung und Bezugsberechtigung (§§ 44 bis 50 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 44 (`NOR40242804`), § 45 (`NOR40114674`), § 46 (`NOR12095516`), § 48 (`NOR40206262`), § 49 (`NOR40228050`), § 50 (`NOR40114675`). Einen § 47 führt die Paragrafenliste des RIS nicht.

Zitate:
* **§ 44 Abs 2 Satz 1:** „Die Aufrechnung nach Abs. 1 Z 1 und 2 ist nur bis zur Hälfte der zu erbringenden Geldleistung zulässig, wobei jedoch der anspruchsberechtigten Person ein Gesamteinkommen in der Höhe von 90% des jeweils in Betracht kommenden Richtsatzes nach § 293 ASVG verbleiben muss.“
* **§ 45 Abs 1 Satz 1:** „Die Renten aus der Unfallversicherung werden monatlich im nachhinein am Ersten des Folgemonats ausgezahlt.“
* **§ 45 Abs 2 Satz 1:** „Einmalige Geldleistungen sind binnen zwei Wochen nach der Feststellung der Anspruchsberechtigung auszuzahlen.“
* **§ 46 Abs 1:** „Zu Renten aus der Unfallversicherung, die in den Monaten April bzw. September bezogen werden, gebührt je eine Sonderzahlung.“
* **§ 49 Abs 1 Satz 1:** „Zu Unrecht erbrachte Geldleistungen sowie der Aufwand für zu Unrecht erbrachte Sachleistungen sind von der Versicherungsanstalt zurückzufordern“
* **§ 49 Abs 2 lit b:** „verjährt binnen drei Jahren nach dem Zeitpunkt, in dem der Versicherungsanstalt bekannt geworden ist, daß die Leistung zu Unrecht erbracht worden ist.“
* **§ 50 Abs 1 Satz 1:** „alle diese Personen jedoch nur, wenn sie mit dem Anspruchsberechtigten zur Zeit seines Todes in häuslicher Gemeinschaft gelebt haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KUVG §44"` (OGH 6 Rechtssätze, VwGH 0), `"B-KUVG §49"` (OGH 2, VwGH 0); §§ 45, 46, 48, 50 nicht abgefragt.
* **OGH RS0110621 (ECLI:AT:OGH0002:1998:RS0110621):** »Eine Aufrechnung in den pfändungsfreien Teil ist rechtlich zulässig; es bleibt dem alleinigen Ermessen des Sozialversicherungsträgers überlassen, die Höhe der Abzugsrate auf relativ niedrigem Niveau festzulegen (SSV-NF 7/100 = SZ 66/134).« Zu § 103 ASVG, zitiert auch § 44 B-KUVG.
* **OGH RS0110623 (ECLI:AT:OGH0002:1998:RS0110623):** »Die in § 103 Abs 2 ASVG gewählte Wendung "der zu erbringenden Geldleistung" ist im Sinne des Nettopensionsbetrages zu verstehen, bis zu dessen Hälfte die Aufrechnung zulässig sein soll.« Deshalb ist die Leistung in `aufrechenbar` der Nettobetrag.
* **OGH RS0115709 (ECLI:AT:OGH0002:2001:RS0115709):** »Seit dem Inkrafttreten des Steuerreformgesetzes 2000 ist eine Aufrechnung auch "trägerübergreifend" (also nicht nur zum Beispiel Pensionsversicherungsträger und Krankenversicherungsträger, sondern auch Versicherungsträger nach dem ASVG und dem GSVG, BSVG usw) zulässig.« Das entspricht dem Wortlaut des § 44 Abs 1 Z 1 bis 3.
* **OGH RS0114485 (ECLI:AT:OGH0002:2000:RS0114485):** »Hat ein Zahlungsempfänger einen im Gesetz vorgesehenen Rückforderungstatbestand verwirklicht, kann er sich nicht mehr auf Gutgläubigkeit berufen (so schon 10 ObS 278/99a).«
* **OGH RS0104943 (ECLI:AT:OGH0002:1996:RS0104943):** »Gemäß § 1501 ABGB ist hierauf "ohne Einwendung der Parteien von Amts wegen kein Bedacht zu nehmen".« Deshalb hat `rueckforderungImProzess` die Einwendung als eigene Eingabe.

## Spannungen

### Aufrechnung von Beiträgen (§ 44 Abs 1 Z 1)
**Art** Analogie. **Wortlaut** verlangt fällige, nicht verjährte Beiträge. **Rechtsprechung** zu § 103 ASVG: nur unbestrittene oder rechtskräftig festgestellte Beitragsschulden (RS0118869, im ASVG-Modul zitiert). **Modell** fehlt diese Voraussetzung, ist die Antwort offen, nicht nein.

## Annahmen

* Fällt die Aufrechnung nach Abs 1 Z 1 oder 2 unter die Grenze, rechnet `aufrechenbar` wie `ASVG.Auszahlung104.aufrechenbar`; der Richtsatz nach § 293 ASVG ist Eingabe.
* § 49 Abs 1: Der „Aufwand für zu Unrecht erbrachte Sachleistungen“ erfasst jede Sachleistung, nicht nur Heilbehelfe und Anstaltspflege wie § 107 ASVG.
* Die Verjährung rechnet wie § 107 ASVG mit und ohne Verschiebung an einem freien Tag; dazwischen offen.

## Nicht modelliert

* Die Eintreibung im Verwaltungsweg (§ 49 Abs 4) und die Vorverlegung der Auszahlung (§ 45 Abs 1 Satz 3, Ermessen).
* Ob ein Bescheid über die Aufrechnung ergeht.

## Mutationsprüfung

61 gültige Mutanten, 54 getötet. Vier Überlebende vertauschen die Argumente gleichbedeutender Und-, Oder- und Minimum-Regeln; drei ändern nur die
Beispieleingabe `g0`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 44 bis 50 B-KUVG (Aufrechnung, Auszahlung, Sonderzahlungen, Rückforderung, Bezugsberechtigung), OGH RS0110621, RS0110623, RS0115709, RS0114485, RS0104943 | `bkuvg_rueckforderung_verjaehrt_drei_jahre`, `bkuvg_aufrechnung_haelfte`

namespace AustrianLawLean.BKUVG.Auszahlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Auszahlung104 (Forderung Empfaenger Gruende Rang)

/-! ## Aufrechnung (§ 44) -/

/-- § 44 Abs 1: Darf die Anstalt auf ihre Geldleistungen aufrechnen? Beiträge: fällig und nicht verjährt (ist die Schuld nicht unbestritten oder rechtskräftig festgestellt, offen, Analogie RS0118869);
    zurückzuzahlende Leistungen: nicht verjährt; Vorschüsse, Unterschiedsbeträge nach § 92 ASVG und für denselben Zeitraum zu Unrecht Gezahltes ohne weitere Voraussetzung. Dürfen, nicht müssen.
    @key p44/abs1/satz1
    @key p44/abs1/z1
    @key p44/abs1/z2
    @key p44/abs1/z3
    @key p44/abs1/z4
    @key p44/abs1/z5 -/
def aufrechnungZulaessig (f : Forderung) (faellig verjaehrt unbestrittenOderFestgestellt : Bool) : Wertung :=
  if f = .beitraege && faellig && !verjaehrt && !unbestrittenOderFestgestellt then offen
  else ofBool (ASVG.Auszahlung104.aufrechnungZulaessig f faellig verjaehrt unbestrittenOderFestgestellt)

/-- § 44 Abs 2 und 3: Höchstbetrag der Aufrechnung (Cent): bei Beiträgen und Rückforderungen die Hälfte der Nettoleistung, und Gesamteinkommen nicht unter 90 % des Richtsatzes; nach dem Tod
    unbegrenzt für noch nicht Ausgezahltes.
    @key p44/abs2/satz1
    @key p44/abs2/satz2
    @key p44/abs3 -/
def aufrechenbar (f : Forderung) (leistung uebrigesEinkommen richtsatz offeneForderung : Nat) (nachTodNichtAusgezahlt : Bool) : Nat :=
  ASVG.Auszahlung104.aufrechenbar f leistung uebrigesEinkommen richtsatz offeneForderung nachTodNichtAusgezahlt

/-! ## Auszahlung (§ 45) -/

/-- § 45 Abs 1 Satz 1 und 2: Der Tag, an dem die Unfallrente für den Monat von `monat` verfügbar sein muss: der Erste des Folgemonats, fällt er auf Samstag, Sonntag oder Feiertag, der vorhergehende Werktag.
    @key p45/abs1/satz1
    @key p45/abs1/satz2
    @nicht-modelliert p45/abs1/satz3: Befugnis, die Barzahlung auf einen anderen Tag vorzuverlegen, Ermessen ohne Anspruch -/
def rentenAuszahlung (monat : Datum) : Datum := ASVG.Auszahlung104.verfuegbarAm ((⟨monat.jahr, monat.monat, 1⟩ : Datum).plusMonate 1)

/-- § 45 Abs 1 Satz 4 und 5: Höchster Zeitraum in Wochen, für den Versehrtengeld nachträglich gezahlt wird: eine Woche, mit Satzung längstens zwei.
    @key p45/abs1/satz4
    @key p45/abs1/satz5 -/
def versehrtengeldHoechstWochen (satzungStreckt : Bool) : Nat := if satzungStreckt then 2 else 1

/-- § 45 Abs 2 Satz 1: Letzter Tag, an dem eine einmalige Geldleistung nach der Feststellung auszuzahlen ist (zwei Wochen).
    @key p45/abs2/satz1 -/
def einmaligBis (feststellung : Datum) : Datum := ASVG.Auszahlung104.einmaligBis feststellung

/-- § 45 Abs 4: Dürfen Renten zurückgehalten werden? Solange verlangte Lebens-, Witwen- oder Hinterbliebenenbestätigungen fehlen.
    @key p45/abs4/satz1
    @key p45/abs4/satz2 -/
def zurueckhaltenZulaessig (verlangt beigebracht : Bool) : Bool := ASVG.Auszahlung104.zurueckhaltenZulaessig verlangt beigebracht

/-- § 45 Abs 5 Satz 1: Bargeldlos zu zahlen, solange nicht ausdrücklich Barzahlung verlangt wird.
    @key p45/abs5/satz1
    @nicht-modelliert p45/abs2/satz2: Vermerk über die Aufhebung des Abs 3 ohne Regel
    @nicht-modelliert p45/abs5/satz2: Zustellgebühren trägt die Anstalt; Folge ist keine Kürzung der Leistung, ohne Bedingung
    @nicht-modelliert p45/abs5/satz3: Dasselbe für die Geldleistungen der Krankenversicherung -/
def bargeldlos (barzahlungVerlangt : Bool) : Bool := !barzahlungVerlangt

/-! ## Sonderzahlungen (§ 46) -/

/-- § 46 Abs 1: Gebührt eine Sonderzahlung? Zu Unfallrenten, die im April oder September bezogen werden.
    @key p46/abs1 -/
def sonderzahlungGebuehrt (monat : Nat) (renteBezogen : Bool) : Bool := renteBezogen && ASVG.Auszahlung104.sonderzahlungsmonat .unfallrente monat

/-- § 46 Abs 3: Höhe (Cent): die ausgezahlte Rente des Monats einschließlich der Zuschüsse.
    @key p46/abs3 -/
def sonderzahlungHoehe (rente zuschuesse : Nat) : Nat := rente + zuschuesse

/-- § 46 Abs 2: An andere Stellen überwiesene Renten: Sonderzahlungen nur, wenn sie den Berechtigten ungeschmälert zukommen.
    @key p46/abs2 -/
def sonderzahlungAnDritte (betrag : Nat) (ungeschmaelertAnBerechtigte : Bool) : Nat :=
  ASVG.Auszahlung104.sonderzahlungAnDritte betrag ungeschmaelertAnBerechtigte

/-- § 46 Abs 4: Flüssig im April oder September, sonst mit der Aufnahme der laufenden Zahlung.
    @key p46/abs4 -/
def fluessigIm (sonderzahlungsMonat : Nat) (laeuftDamals : Bool) (aufnahme : Nat) : Nat := ASVG.Auszahlung104.fluessigIm sonderzahlungsMonat laeuftDamals aufnahme

/-- § 46 Abs 5: Schriftlicher Bescheid nur bei Ablehnung und auf Begehren.
    @key p46/abs5 -/
def bescheidZuErteilen (abgelehnt begehrt : Bool) : Bool := ASVG.Auszahlung104.bescheidZuErteilen abgelehnt begehrt

/-! ## Zahlungsempfänger (§ 48) -/

/-- § 48 Abs 1: An wen ausgezahlt wird: an die Person; bei Minderjährigen an den gesetzlichen Vertreter, ab 14 bei eigener Versicherung selbst; bei nicht geschäftsfähigen Volljährigen an die
    Vertretung, wenn deren Aufgaben den Empfang umfassen.
    @key p48/abs1/satz1
    @key p48/abs1/satz2
    @key p48/abs1/satz3
    @key p48/abs1/satz4 -/
def zahlungsempfaenger (alter : Nat) (eigeneVersicherung geschaeftsfaehig vertretungUmfasstEmpfang : Bool) : Empfaenger :=
  ASVG.Auszahlung104.zahlungsempfaenger false alter eigeneVersicherung geschaeftsfaehig vertretungUmfasstEmpfang

/-- § 48 Abs 2: Anderer Zahlungsempfänger für Waisenrenten und Kinderzuschüsse, wenn sie nicht zugunsten des Kindes verwendet werden, mit Zustimmung des Gerichts.
    @key p48/abs2 -/
def andererEmpfaengerZulaessig (nichtZugunstenDesKindes zustimmungGericht : Bool) : Bool :=
  ASVG.Auszahlung104.andererEmpfaengerZulaessig nichtZugunstenDesKindes zustimmungGericht

/-! ## Rückforderung (§ 49) -/

/-- Was zu Unrecht erbracht wurde. -/
inductive Art where
  | geld
  | sach
  deriving DecidableEq, Repr

private def erbracht : Art → ASVG.Auszahlung104.Erbracht
  | .geld => .geldleistung
  | .sach => .heilbehelfOderAnstaltspflege

/-- § 49 Abs 1: Liegt ein Rückforderungstatbestand vor? Unwahre Angaben, Verschweigen, Verletzung der Meldevorschriften (§ 15), Erkennenmüssen; bei Geldleistungen auch der nachträglich
    festgestellte Anspruch auf Weiterleistung der Geld- und Sachbezüge.
    @key p49/abs1/satz1
    @key p49/abs1/satz2 -/
def tatbestand (a : Art) (g : Gruende) (weiterbezugNachtraeglichFestgestellt : Wertung) : Wertung :=
  ASVG.Auszahlung104.tatbestand (erbracht a) g weiterbezugNachtraeglichFestgestellt

/-- § 49 Abs 2: Besteht das Recht auf Rückforderung? Nicht, wenn die Anstalt die nötigen Feststellungsmaßnahmen unterlassen hat, und nicht nach drei Jahren ab Kenntnis.
    @key p49/abs2/satz1
    @key p49/abs2/lita
    @key p49/abs2/litb -/
def rueckforderung (a : Art) (g : Gruende) (weiterbezug massnahmenUnterlassen : Wertung) (bekannt tag : Datum) : Wertung :=
  ASVG.Auszahlung104.rueckforderung (erbracht a) g weiterbezug massnahmenUnterlassen bekannt tag

/-- § 49 Abs 2 lit b mit § 1501 ABGB (RS0104943): Im Streit wird die Verjährung nur auf Einwendung beachtet; ohne Einwendung entscheiden Tatbestand und lit a. -/
def rueckforderungImProzess (eingewendet : Bool) (a : Art) (g : Gruende) (weiterbezug massnahmenUnterlassen : Wertung) (bekannt tag : Datum) : Wertung :=
  if eingewendet then rueckforderung a g weiterbezug massnahmenUnterlassen bekannt tag
  else und (tatbestand a g weiterbezug) (nicht massnahmenUnterlassen)

/-- § 49 Abs 3: Verzicht oder Teilzahlung bei berücksichtigungswürdigen Umständen (Ermessen der Anstalt; `urteil`: Tag eines gerichtlichen Urteils).
    @key p49/abs3/satz1
    @key p49/abs3/z1
    @key p49/abs3/z2 -/
def verzichtOderRatenErlaubt (beruecksichtigungswuerdig : Wertung) (urteil : Option Datum) : Wertung :=
  ASVG.Auszahlung104.verzichtOderRatenErlaubt beruecksichtigungswuerdig urteil

/-- § 49 Abs 5: Nach dem Tod: gegen Personen, die zum Bezug der noch nicht erbrachten Leistungen berechtigt sind, soweit sie eine Leistung nach § 50 Abs 1 bezogen haben (Cent).
    @key p49/abs5
    @nicht-modelliert p49/abs4: Einbringung der Bescheidforderungen im Verwaltungsweg nach § 3 Abs 3 VVG; Folge ist Exekution ohne Gerichtsurteil -/
def nachTodRueckforderbar (berechtigt : Bool) (rueckforderung bezogen : Nat) : Nat :=
  if berechtigt then ASVG.Auszahlung104.nachTodRueckforderbar rueckforderung bezogen else 0

/-! ## Bezugsberechtigung nach dem Tod (§ 50) -/

/-- § 50 Abs 1 Satz 1 und 3: Wer bezugsberechtigt ist, wenn die Leistung beim Tod noch nicht ausgezahlt war: der erste Rang mit Personen in häuslicher Gemeinschaft; `none`: Verlassenschaft oder Erben.
    @key p50/abs1/satz1
    @key p50/abs1/satz3 -/
def bezugsrang (imHaushalt : Rang → Nat) : Option Rang := ASVG.Auszahlung104.bezugsrang imHaushalt

/-- § 50 Abs 1 Satz 2: Mehrere Kinder, Eltern oder Geschwister zu gleichen Teilen.
    @key p50/abs1/satz2 -/
def anteilJePerson (betrag anzahl : Nat) : Rat := ASVG.Auszahlung104.anteilJePerson betrag anzahl

/-- § 50 Abs 2: Kostenersatz nach § 59 Abs 1 und 3, § 69 Abs 6 und Pflegekostenzuschüsse nach § 68a: die Personen des Abs 1 oder wer die Kosten getragen hat.
    @key p50/abs2 -/
def kostenersatzBerechtigt (stehtInAbs1 kostenGetragen : Bool) : Bool := ASVG.Auszahlung104.kostenersatzBerechtigt stehtInAbs1 kostenGetragen

/-! ## Sätze und Beispiele -/

/-- Aufgerechnet werden Beiträge nur, wenn sie fällig, nicht verjährt und unbestritten oder festgestellt sind; Vorschüsse immer. -/
theorem bkuvg_aufrechnung_haelfte :
    aufrechnungZulaessig .beitraege true false true = ja ∧ aufrechnungZulaessig .beitraege true false false = offen ∧
    aufrechnungZulaessig .beitraege false false true = nein ∧ aufrechnungZulaessig .beitraege true true false = nein ∧
    aufrechnungZulaessig .rueckzuerstattendeLeistung false false false = ja ∧ aufrechnungZulaessig .rueckzuerstattendeLeistung true true true = nein ∧
    aufrechnungZulaessig .vorschuss false true false = ja ∧
    aufrechenbar .beitraege 100000 0 10000 900000 false = 50000 ∧ aufrechenbar .beitraege 100000 0 100000 900000 false = 10000 ∧
    aufrechenbar .vorschuss 100000 0 100000 900000 false = 100000 ∧ aufrechenbar .beitraege 100000 0 100000 900000 true = 100000 := by decide +kernel

theorem bkuvg_auszahlung_beispiele :
    rentenAuszahlung ⟨2027, 4, 20⟩ = ⟨2027, 4, 30⟩ ∧ rentenAuszahlung ⟨2027, 1, 20⟩ = ⟨2027, 2, 1⟩ ∧
    versehrtengeldHoechstWochen false = 1 ∧ versehrtengeldHoechstWochen true = 2 ∧ einmaligBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧
    zurueckhaltenZulaessig true false = true ∧ zurueckhaltenZulaessig true true = false ∧ zurueckhaltenZulaessig false false = false ∧
    bargeldlos false = true ∧ bargeldlos true = false := by decide +kernel

theorem bkuvg_sonderzahlung_beispiele :
    sonderzahlungGebuehrt 4 true = true ∧ sonderzahlungGebuehrt 9 true = true ∧ sonderzahlungGebuehrt 10 true = false ∧ sonderzahlungGebuehrt 4 false = false ∧
    sonderzahlungHoehe 80000 7631 = 87631 ∧ sonderzahlungAnDritte 500 true = 500 ∧ sonderzahlungAnDritte 500 false = 0 ∧
    fluessigIm 4 true 6 = 4 ∧ fluessigIm 4 false 6 = 6 ∧ bescheidZuErteilen true true = true ∧ bescheidZuErteilen true false = false ∧ bescheidZuErteilen false true = false := by decide

theorem bkuvg_empfaenger_beispiele :
    zahlungsempfaenger 14 true false false = .person ∧ zahlungsempfaenger 13 true false false = .gesetzlicherVertreter ∧
    zahlungsempfaenger 14 false false false = .gesetzlicherVertreter ∧ zahlungsempfaenger 18 false true false = .person ∧
    zahlungsempfaenger 40 false false true = .gesetzlicherVertreter ∧ zahlungsempfaenger 40 false false false = .nichtGeregelt ∧
    andererEmpfaengerZulaessig true true = true ∧ andererEmpfaengerZulaessig true false = false ∧ andererEmpfaengerZulaessig false true = false := by decide

private def g0 : Gruende := { bewusstUnwahr := nein, bewusstVerschwiegen := nein, meldevorschriftVerletzt := ja, musstErkennen := nein }
private def gk : Gruende := { bewusstUnwahr := nein, bewusstVerschwiegen := nein, meldevorschriftVerletzt := nein, musstErkennen := nein }

/-- Die Rückforderung verjährt drei Jahre ab Kenntnis der Anstalt; ohne Einwendung im Streit wirkt die Verjährung nicht. -/
theorem bkuvg_rueckforderung_verjaehrt_drei_jahre :
    rueckforderung .geld g0 nein nein ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = ja ∧ rueckforderung .geld g0 nein nein ⟨2027, 3, 1⟩ ⟨2030, 3, 5⟩ = nein ∧
    rueckforderungImProzess true .geld g0 nein nein ⟨2027, 3, 1⟩ ⟨2030, 3, 5⟩ = nein ∧
    rueckforderungImProzess false .geld g0 nein nein ⟨2027, 3, 1⟩ ⟨2030, 3, 5⟩ = ja ∧
    rueckforderungImProzess false .geld gk nein nein ⟨2027, 3, 1⟩ ⟨2030, 3, 5⟩ = nein ∧
    rueckforderung .geld gk ja nein ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = ja ∧ rueckforderung .sach gk ja nein ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = nein ∧
    rueckforderung .sach g0 nein nein ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = ja ∧ rueckforderung .geld g0 nein ja ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = nein := by decide +kernel

theorem bkuvg_verzicht_nachTod_beispiele :
    verzichtOderRatenErlaubt ja none = ja ∧ verzichtOderRatenErlaubt nein none = nein ∧
    nachTodRueckforderbar true 5000 3000 = 3000 ∧ nachTodRueckforderbar true 2000 3000 = 2000 ∧ nachTodRueckforderbar false 5000 3000 = 0 ∧
    bezugsrang (fun r => if r = .eltern || r = .stiefkinder then 1 else 0) = some .stiefkinder ∧ bezugsrang (fun _ => 0) = none ∧
    kostenersatzBerechtigt false true = true ∧ kostenersatzBerechtigt true false = true ∧ kostenersatzBerechtigt false false = false := by decide +kernel

theorem bkuvg_anteil_je_person : anteilJePerson 90000 2 = 45000 ∧ anteilJePerson 90000 3 = 30000 := by
  refine ⟨?_, ?_⟩ <;> decide +kernel

end AustrianLawLean.BKUVG.Auszahlung
