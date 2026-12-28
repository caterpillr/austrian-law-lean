import AustrianLawLean.ASGG.Sozialklage67
import AustrianLawLean.ASGG.Sozialverfahren75
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Sozialrechtssachen: Leistung nach dem Berufungsurteil, Kosten der Verfahren (§§ 91, 93 ASGG)

Gibt das Berufungsgericht in bestimmten Sozialrechtssachen (Leistungen der Sozialversicherung und Pflegegeld, Sonderunterstützung,
Sonderruhegeld, Kinderbetreuungsgeld und Familienzeitbonus) Ihrer Klage statt, muss die Versicherung schon zahlen, auch wenn sie noch
weiter streitet. Zurückzahlen müssen Sie das Erhaltene nach § 91 Abs 2 nur, wenn Sie es erschlichen haben.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 91 (`NOR12015057`), § 93
(`NOR40214645`).

§ 91 wird ab 1. Jänner 1995 gerechnet; die frühere Fassung (Fassung vom 31. Dezember 1994: auch Z 4, zwei statt drei Jahre) ist
`offen`.

Frühjahr 2020: Für Fristen, die den Zeitraum vom 22. März bis 30. April 2020 berühren, ist offen, ob die Hemmung (§ 2 1. COVID-19-JuBG,
oder die der Verwaltungsgesetze) auf diese Verjährung wirkt; bis zum so verlängerten Ende sagt das Modell `offen`.

Verweise, zum Stand 28. Dezember 2026 gelesen: § 354 Z 2 ASVG (Rückersatz zu Unrecht empfangener Leistungen), § 234 Abs 1 Z 2
und 5 ASVG, § 121 Z 6 GSVG, § 112 Z 4 BSVG (neutrale Zeiten); sie passen.

Zitate:
* **§ 91 Abs 1 ASGG** (`NOR12015057`): „hat ihm der Versicherungsträger diese Leistung bis zur rechtskräftigen Beendigung der Rechtsstreitigkeit zu gewähren“.
* **§ 91 Abs 1 ASGG** (`NOR12015057`): „ergeht im Verfahren ein neuerliches Berufungsurteil, so richtet sich die vom Versicherungsträger an den Versicherten weiter zu gewährende Leistung nach diesem Berufungsurteil.“
* **§ 91 Abs 2 ASGG** (`NOR12015057`): „Hat der Versicherte die vom Berufungsgericht zugesprochene Leistung erschlichen, so hat er sie rückzuerstatten.“
* **§ 91 Abs 4 ASGG** (`NOR12015057`): „verjährt binnen drei Jahren ab dem Zeitpunkt, in dem die zugesprochene Leistung dem Versicherten rechtskräftig aberkannt worden ist.“
* **§ 93 Abs 1 ASGG** (`NOR40214645`): „sind von den Trägern der Sozialversicherung zu tragen“.
* **§ 93 Abs 2 ASGG** (`NOR40214645`): „jährlich am 1. April die Hälfte der Vorjahreszahlung und am 1. Oktober die Hälfte der Vorjahreszahlung unter Berücksichtigung der Differenz zwischen der Vorjahreszahlung und den tatsächlichen gemäß Abs. 1 angefallenen Kosten des Vorjahres.“
* **§ 93 Abs 3 ASGG** (`NOR40214645`): „Im Einvernehmen mit allen Trägern der Sozialversicherung kann vom Hauptverband (Anm. 1) auch ein anderer Aufteilungsschlüssel angewandt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur "ASGG §91"`, Justiz, 4 Treffer, alle gelesen; `"ASGG §93"`, 2 Treffer; Volltextsuche
„erschlichen § 91 ASGG“, 10 Treffer, 10ObS36/06a gelesen); VwGH und VfGH nicht abgefragt.

* § 91 Abs 1, OGH **RS0085812** (`ECLI:AT:OGH0002:1990:RS0085812`, 10ObS150/89): »§ 91 Abs 1 Satz 1 ASGG bezieht sich nur auf Fälle, in denen dem Leistungsbegehren dem Grund und der Höhe nach stattgegeben wird und nicht auf Fälle des § 89 Abs 2 ASGG.« Gerechnet in `leistungNachBerufungsurteil`.
* § 91 Abs 1 Satz 2, OGH **RS0085814** (`ECLI:AT:OGH0002:1990:RS0085814`, 10ObS150/89): »§ 91 Abs 1 Satz 2 Halbsatz 2 ASGG ist unverständlich und ohne Regelungsinhalt.«
* § 91 Abs 2, OGH **RS0120722** (`ECLI:AT:OGH0002:2006:RS0120722`, 10ObS36/06a): »Der Kläger, dem vom Gericht eine zu hohe vorläufige Zahlung gemäß § 89 Abs 2 ASGG zugesprochen wurde, ist gemäß § 89 Abs 2 letzter Satz ASGG iVm § 91 Abs 2 bis Abs 5 ASGG nur im Falle des Erschleichens dieser Leistung zur Rückzahlung des Überbezuges verpflichtet (teilweises Abgehen von der Begründung in 10 ObS 69/99s = SSV-NF 13/39).« Er betrifft den Überbezug aus der vorläufigen Zahlung; für § 91 selbst wird das „nur“ als Lesart übernommen.
* § 91 Abs 2 bis 5, OGH **RS0111713** (`ECLI:AT:OGH0002:1999:RS0111713`, 10ObS69/99s): »Wurde der beklagte Versicherungsträger von den Vorinstanzen zur Leistung eines Vorschusses verpflichtet und ihm in diesem Rahmen vom Berufungsgericht die Leistung einer vorläufigen Zahlung auferlegt, so stehen die Bestimmungen des § 89 Abs 1 letzter Satz iVm § 91 Abs 2 bis 5 ASGG der Rückersatzpflicht des Klägers nicht entgegen, wenn sich später ergibt, dass die bevorschußte Leistung nicht zusteht; die Verpflichtung zum Rückersatz richtet sich in diesem Fall nach den für Vorschüsse getroffenen Regelungen.« Bei einem Vorschuss entscheidet daher anderes Recht (`rueckforderung91` gibt `none`). RS0120722 ändert daran nichts: Er betrifft nur den Überbezug aus der vorläufigen Zahlung selbst. 10ObS36/06a geht dabei ‚teilweise‘ von der Begründung der Entscheidung 10 ObS 69/99s ab, der Rechtssatz zum Vorschuss steht weiter.
* § 93, OLG Wien **RW0000383** (`ECLI:AT:OLG0009:2007:RW0000383`, 8Rs51/07i): »Entscheidungsträger gemäß § 66 ASGG (Versicherungsträger im weiteren Sinn, hier Personalamt der Österreichischen Post AG) können zum Ersatz der Verfahrenskosten an den Bund verpflichtet werden.« Nicht gerechnet (die Regel nennt Träger der Sozialversicherung).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ob eine Leistung erschlichen ist, sagt das Gesetz nicht näher; das Modell führt es als Wertung.
* § 91 Abs 4 spricht von Verjährung, nicht davon, ob das Ende an einem freien Tag auf den nächsten Werktag rückt; das Modell rechnet beide Enden.
* § 91 Abs 4 sagt nicht, was die Verjährung unterbricht oder wahrt. Lesart: Wird der Anspruch vor dem Fristende geltend gemacht, ist er gewahrt; ob das Verfahren gehörig fortgesetzt wird, ist nicht gerechnet.

## Befunde

* **Schon das Berufungsurteil verpflichtet zur Zahlung (`asgg_leistung_nach_berufung`).** Bei den Klagen auf Leistung, Pflichten- und Kinderbetreuungsgeld-Sachen; nicht bei anderen.
* **Zurück nur bei Erschleichen (`asgg_rueckforderung_nur_erschlichen`).**
* **Befund:** Die Versicherung kann erschlichene Leistungen nur drei Jahre ab der rechtskräftigen Aberkennung zurückfordern; wer rechtzeitig geltend gemacht hat, ist auch danach nicht verjährt (`asgg_verjaehrung91_beispiele`).

## Annahmen

* Beträge des § 93 in Cent; die Hälfte eines ungeraden Betrags bleibt ein Bruch.
* „Vorjahreszahlung“ ist die Summe dessen, was im Vorjahr gezahlt wurde.
* Vor einer Verjährungsfrist, die vor dem 1. Jänner 1995 begonnen hat, gibt das Modell keine Antwort (Art 10 § 2 Z 16 aus `BGBl. Nr. 624/1994`).

## Nicht modelliert

* Die Höhe der Leistung und die Zahlung selbst; die Zeiten nach Abs 6 als Versicherungszeiten (§ 234 ASVG) werden nur genannt.
* @nicht-modelliert 10000813/p91/abs3: Verzicht, Stundung und Raten richten sich nach anderen Gesetzen.
* @nicht-modelliert 10000813/p91/abs5: Verweis auf die Verfahrensvorschriften für Leistungssachen (§ 354 Z 2 ASVG).
* @nicht-modelliert 10000813/p91/abs6: Wirkung der Bezugszeiten als neutrale Zeiten (§ 234 ASVG, § 121 GSVG, § 112 BSVG): Versicherungsrecht.
* @nicht-modelliert 10000813/p93/abs2/satz2: Das Gerichtliche Einbringungsgesetz ist nicht anzuwenden: Nichtanwendung eines anderen Gesetzes ohne Rechenregel.
* @nicht-modelliert 10000813/p93/abs3/satz3: Anmerkung des RIS zur Umbenennung des Hauptverbands (§ 720 ASVG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91, 93 ASGG (Leistung nach dem Berufungsurteil, Verjährung der Rückforderung, Kosten der Träger), OGH RS0085812, RS0120722 | `asgg_leistung_nach_berufung`, `asgg_rueckforderung_nur_erschlichen`, `asgg_verjaehrung91_beispiele`, `asgg_verjaehrung91_fruehjahr2020`

namespace AustrianLawLean.ASGG.Berufungsurteil91

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ASGG.Sozialklage67 (Gegenstand)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.ASGG.Sozialverfahren75 (inZiffern)

/-! ## § 91: Leistung nach dem Berufungsurteil -/

/-- § 91 wird ab diesem Tag des Berufungsurteils gerechnet; die Fassung davor nannte auch Z 4. -/
def fassung91Ab : Datum := ⟨1995, 1, 1⟩

/-- § 91 Abs 1 Satz 1: Muss der Träger die Leistung nach dem Berufungsurteil gewähren? In Sachen nach § 65 Abs 1 Z 1, 6 oder 8, wenn
    das Urteil dem Begehren dem Grund und der Höhe nach stattgibt (RS0085812), bis zur rechtskräftigen Beendigung. Sonst sagt
    § 91 nichts. `urteilTag` ist der Tag des Berufungsurteils; vor 1995 `offen`.
    * @key 10000813/p91/abs1/satz1 -/
def leistungNachBerufungsurteil (urteilTag : Datum) (g : Gegenstand) (berufungsurteil stattgegebenNachGrundUndHoehe streitBeendet : Bool) : Ausgang :=
  if Datum.lt urteilTag fassung91Ab then .offen
  else if inZiffern g [1, 6, 8] && berufungsurteil && stattgegebenNachGrundUndHoehe && !streitBeendet then .besteht
  else .nichtGeregelt

/-- § 91 Abs 1 Satz 1 zweiter Halbsatz: Nach welchem Berufungsurteil richtet sich die weiter zu gewährende Leistung? Nach dem letzten.
    Die Liste nennt je Berufungsurteil den zugesprochenen Monatsbetrag in Cent, in zeitlicher Folge.
    * @key 10000813/p91/abs1/satz1 -/
def massgeblicherBetrag (berufungsurteile : List Nat) : Option Nat := berufungsurteile.getLast?

/-- § 91 Abs 1 Satz 2: Wird die Leistungspflicht dem Träger im Berufungsurteil auferlegt? Ja, mit jedem Berufungsurteil, das
    die Pflicht nach Satz 1 auslöst. Den Halbsatz über § 89 Abs 2 hält der OGH für ohne Regelungsinhalt (RS0085814).
    * @key 10000813/p91/abs1/satz2 -/
def imUrteilAufzuerlegen (urteilTag : Datum) (g : Gegenstand) (berufungsurteil stattgegebenNachGrundUndHoehe : Bool) : Ausgang :=
  leistungNachBerufungsurteil urteilTag g berufungsurteil stattgegebenNachGrundUndHoehe false

/-- § 91 Abs 2: Muss die versicherte Person die Leistung zurückzahlen? Nur bei Erschleichen (Lesart wie RS0120722 zur vorläufigen
    Zahlung). Bei einem Vorschuss gelten die Regeln für Vorschüsse (RS0111713): `none`, hier nicht geregelt.
    * @key 10000813/p91/abs2 -/
def rueckforderung91 (vorschuss : Bool) (erschlichen : Wertung) : Option Wertung :=
  if vorschuss then none else some erschlichen

/-- Der Tag, ab dem Abs 4 in der geltenden Fassung eine Frist rechnet: Fristen, die nach dem 31. Dezember 1994 begonnen haben
    (Art 10 § 2 Z 16). -/
def verjaehrungAb : Datum := ⟨1995, 1, 1⟩

/-- § 91 Abs 4: Das rechnerische Ende: drei Jahre nach der rechtskräftigen Aberkennung. `none` für Fristen vor 1995.
    * @key 10000813/p91/abs4 -/
def verjaehrungRechnerisch (aberkennung : Datum) : Option Datum :=
  if Datum.lt aberkennung verjaehrungAb then none else some (Datum.plusJahre aberkennung 3)

/-- Ob und wann der Versicherungsträger den Rückforderungsanspruch geltend gemacht hat. -/
inductive Geltendmachung where
  | unbekannt
  | nicht
  | am (tag : Datum)
  deriving DecidableEq, Repr

/-- Ist ein Anspruch, der am `tag` geltend gemacht wird, vor dem Ende `r` der Frist? Bis zum rechnerischen Tag ja; nach dem nächsten
    Werktag nein, dazwischen offen. Berührt die Frist das Frühjahr 2020 und wäre es sonst nicht sicher ja, ist es bis zum verlängerten
    Ende offen.
    * Keine Stelle des Gesetzes; Hilfsfunktion zu § 91 Abs 4. -/
def vorFristende (aberkennung r tag : Datum) : Wertung :=
  if Datum.le tag r then .ja
  else if AustrianLawLean.Grundlagen.GrundverkehrFrist.beruehrt2020 aberkennung r then
    match AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung
        (AustrianLawLean.Grundlagen.GrundverkehrFrist.verlaengertAntrag aberkennung r) tag with
    | .nein => .nein
    | _ => .offen
  else AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung r tag

/-- § 91 Abs 4: Ist das Recht am Tag `tag` noch nicht verjährt? Eine Geltendmachung bis zum `tag` wahrt es, wenn sie vor dem Ende der
    Frist lag (Lesart); ist unbekannt, ob geltend gemacht wurde, ist es nach dem Fristende offen. `none` für Fristen vor 1995.
    * @key 10000813/p91/abs4 -/
def nichtVerjaehrt (aberkennung tag : Datum) (geltend : Geltendmachung) : Option Wertung :=
  (verjaehrungRechnerisch aberkennung).map fun r =>
    match geltend with
    | .am g => vorFristende aberkennung r (if Datum.le g tag then g else tag)
    | .nicht => vorFristende aberkennung r tag
    | .unbekannt => if vorFristende aberkennung r tag = .ja then .ja else .offen

/-! ## § 93: Kosten der Verfahren in Sozialrechtssachen -/

/-- Die Kostenarten, die § 93 nennt, und zwei, die er ausnimmt oder nicht nennt. -/
inductive Kostenart where
  | zeugengebuehr | sachverstaendigengebuehr | parteiengebuehr | laienrichterEntschaedigung
  | personal | infrastruktur
  deriving DecidableEq, Repr

/-- § 93 Abs 1: Trägt die Sozialversicherung diese Kosten des Gerichts? Bei Verfahren in Sozialrechtssachen mit einem Träger der
    Sozialversicherung als Partei die Gebühren und Entschädigungen der Aufzählung (§ 32). Personal und Infrastruktur nennt Abs 1 nicht.
    * @key 10000813/p93/abs1 -/
def traegtSozialversicherung (sozialrechtssache traegerPartei : Bool) : Kostenart → Ausgang
  | .personal | .infrastruktur => .nichtGeregelt
  | _ => if sozialrechtssache && traegerPartei then .besteht else .nichtGeregelt

/-- § 93 Abs 2: Ist die Kostenart vom Ersatz an den Bund ausgenommen? Personal und Infrastruktur ja.
    * @key 10000813/p93/abs2/satz1 -/
def vomErsatzAusgenommen : Kostenart → Bool
  | .personal | .infrastruktur => true
  | _ => false

/-- § 93 Abs 2 Satz 1: Die Zahlung am 1. April: die Hälfte der Vorjahreszahlung (in Cent).
    * @key 10000813/p93/abs2/satz1 -/
def zahlungApril (jahr : Nat) (vorjahreszahlung : Nat) : Option Rat :=
  if jahr < 2013 then none
  else if jahr = 2013 then some 2650000000
  else some ((vorjahreszahlung : Rat) / 2)

/-- § 93 Abs 2 Satz 1: Die Zahlung am 1. Oktober: die Hälfte der Vorjahreszahlung, mehr oder weniger um die Differenz zwischen
    den tatsächlichen Kosten des Vorjahres und der Vorjahreszahlung. Ergibt das einen negativen Betrag, sagt der Text nichts:
    `none`. Für Jahre vor 2013 gilt die frühere Fassung (§ 98 Abs 26): `none`.
    * @key 10000813/p93/abs2/satz1 -/
def zahlungOktober (jahr vorjahreszahlung vorjahreskosten : Nat) : Option Rat :=
  if jahr < 2013 then none
  else
    let b : Rat := (vorjahreszahlung : Rat) / 2 + ((vorjahreskosten : Rat) - (vorjahreszahlung : Rat))
    if 0 ≤ b then some b else none

/-- § 93 Abs 3: Der Anteil eines Trägers an den Beträgen: im Verhältnis seiner Verfahren nach § 65 Abs 1 Z 1 bis 5 zu allen
    solchen Verfahren des Vorjahres. Ohne Verfahren oder bei mehr eigenen als allen: `none`.
    * @key 10000813/p93/abs3/satz1 -/
def anteilTraeger (betrag : Rat) (eigeneVerfahren alleVerfahren : Nat) : Option Rat :=
  if alleVerfahren = 0 || alleVerfahren < eigeneVerfahren then none
  else some (betrag * (eigeneVerfahren : Rat) / (alleVerfahren : Rat))

/-- § 93 Abs 3 Satz 2: Mit Einvernehmen aller Träger kann ein anderer Schlüssel angewandt werden; `anderer` ist dessen Anteil,
    falls er angewandt wird. Ohne Einvernehmen bleibt es beim Verhältnis der Verfahren.
    * @key 10000813/p93/abs3/satz2 -/
def aufteilung (einvernehmenAller : Bool) (anderer : Option Rat) (betrag : Rat) (eigene alle : Nat) : Option Rat :=
  match anderer with
  | some a => if einvernehmenAller then some a else anteilTraeger betrag eigene alle
  | none => anteilTraeger betrag eigene alle

/-! ## Sätze und Beispiele -/

/-- **Satz (Berufungsurteil):** Nur in den Sachen Z 1, 6 und 8, nur bei Stattgabe nach Grund und Höhe, bis zur Beendigung. -/
theorem asgg_leistung_nach_berufung :
    Sozialklage67.musterAlleGegenstaende.map (leistungNachBerufungsurteil ⟨2027, 1, 1⟩ · true true false) =
      [.besteht, .besteht, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .besteht,
        .nichtGeregelt, .besteht, .besteht, .besteht, .besteht, .nichtGeregelt, .nichtGeregelt] ∧
    leistungNachBerufungsurteil ⟨2027, 1, 1⟩ .leistungsanspruch false true false = .nichtGeregelt ∧
    leistungNachBerufungsurteil ⟨2027, 1, 1⟩ .leistungsanspruch true false false = .nichtGeregelt ∧
    leistungNachBerufungsurteil ⟨2027, 1, 1⟩ .leistungsanspruch true true true = .nichtGeregelt ∧
    leistungNachBerufungsurteil ⟨1994, 12, 31⟩ .leistungsanspruch true true false = .offen ∧
    leistungNachBerufungsurteil ⟨1995, 1, 1⟩ .leistungsanspruch true true false = .besteht ∧
    imUrteilAufzuerlegen ⟨2027, 1, 1⟩ .leistungsanspruch true true = .besteht ∧
    imUrteilAufzuerlegen ⟨2027, 1, 1⟩ .insolvenzEntgelt true true = .nichtGeregelt := by
  decide +kernel

/-- **Satz (letztes Urteil):** Nach einem neuerlichen Berufungsurteil richtet sich die Leistung nach diesem. -/
theorem asgg_neues_berufungsurteil :
    massgeblicherBetrag [90000, 70000] = some 70000 ∧ massgeblicherBetrag [90000] = some 90000 ∧
    massgeblicherBetrag [] = none := by decide

/-- **Satz (Erschleichen):** Ohne Erschleichen keine Rückzahlung nach § 91; bei Vorschüssen gelten andere Regeln. -/
theorem asgg_rueckforderung_nur_erschlichen :
    rueckforderung91 false .nein = some .nein ∧ rueckforderung91 false .ja = some .ja ∧
    rueckforderung91 false .offen = some .offen ∧ rueckforderung91 true .nein = none := by decide

/-- **Satz (Verjährung):** Aberkennung am 10. März 2027: bis 10. März 2030 nicht verjährt (ein Sonntag: am 11. März offen). Wer vorher
    geltend gemacht hat, ist auch 2031 nicht verjährt, wer nicht, ist es. -/
theorem asgg_verjaehrung91_beispiele :
    verjaehrungRechnerisch ⟨2027, 3, 10⟩ = some ⟨2030, 3, 10⟩ ∧
    nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2030, 3, 10⟩ .nicht = some .ja ∧ nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2030, 3, 11⟩ .nicht = some .offen ∧
    nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2030, 3, 12⟩ .nicht = some .nein ∧
    nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2031, 1, 1⟩ (.am ⟨2030, 1, 15⟩) = some .ja ∧
    nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2031, 1, 1⟩ (.am ⟨2030, 3, 11⟩) = some .offen ∧
    nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2031, 1, 1⟩ (.am ⟨2030, 3, 12⟩) = some .nein ∧
    nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2031, 1, 1⟩ (.am ⟨2031, 6, 1⟩) = some .nein ∧
    nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2029, 1, 1⟩ .unbekannt = some .ja ∧
    nichtVerjaehrt ⟨2027, 3, 10⟩ ⟨2031, 1, 1⟩ .unbekannt = some .offen ∧
    verjaehrungRechnerisch ⟨1995, 1, 1⟩ = some ⟨1998, 1, 1⟩ ∧ verjaehrungRechnerisch ⟨1994, 12, 31⟩ = none ∧
    nichtVerjaehrt ⟨1994, 12, 31⟩ ⟨1996, 1, 1⟩ .nicht = none := by
  decide +kernel

/-- **Befund (Frühjahr 2020, `asgg_verjaehrung91_fruehjahr2020`):** Eine Frist, die am 10. April 2020 geendet hätte, ist am 10. Mai
    2020 nicht sicher abgelaufen (offen), am 10. Juni 2020 schon. -/
theorem asgg_verjaehrung91_fruehjahr2020 :
    nichtVerjaehrt ⟨2017, 4, 10⟩ ⟨2020, 4, 10⟩ .nicht = some .ja ∧
    nichtVerjaehrt ⟨2017, 4, 10⟩ ⟨2020, 5, 10⟩ .nicht = some .offen ∧
    nichtVerjaehrt ⟨2017, 4, 10⟩ ⟨2020, 6, 10⟩ .nicht = some .nein ∧
    nichtVerjaehrt ⟨2017, 3, 10⟩ ⟨2020, 3, 11⟩ .nicht = some .nein := by
  decide +kernel

/-- **Satz (Kostenarten):** Zeugen, Sachverständige, Parteien und Laienrichter trägt die Versicherung, wenn sie Partei ist;
    Personal und Infrastruktur sind vom Ersatz ausgenommen. -/
theorem asgg_kostenarten93 :
    [Kostenart.zeugengebuehr, .sachverstaendigengebuehr, .parteiengebuehr, .laienrichterEntschaedigung, .personal, .infrastruktur].map
      (traegtSozialversicherung true true) = [.besteht, .besteht, .besteht, .besteht, .nichtGeregelt, .nichtGeregelt] ∧
    traegtSozialversicherung false true .zeugengebuehr = .nichtGeregelt ∧
    traegtSozialversicherung true false .zeugengebuehr = .nichtGeregelt ∧
    [Kostenart.zeugengebuehr, .laienrichterEntschaedigung, .personal, .infrastruktur].map vomErsatzAusgenommen =
      [false, false, true, true] := by decide

/-- **Satz (Zahlungstage):** 2013 zahlt der Dachverband am 1. April 26,5 Millionen Euro; später die Hälfte des Vorjahres und im
    Oktober die Hälfte samt Differenz. -/
theorem asgg_zahlungen93 :
    zahlungApril 2013 0 = some 2650000000 ∧ zahlungApril 2012 100 = none ∧ zahlungApril 2014 101 = some (101 / 2) ∧
    zahlungOktober 2014 1000 1200 = some 700 ∧ zahlungOktober 2014 1000 800 = some 300 ∧
    zahlungOktober 2014 1000 400 = none ∧ zahlungOktober 2014 1000 500 = some 0 ∧ zahlungOktober 2012 1000 1000 = none ∧
    zahlungOktober 2013 1000 1000 = some 500 := by
  decide +kernel

/-- **Satz (Aufteilung):** Ein Viertel der Verfahren, ein Viertel der Kosten; mit Einvernehmen ein anderer Schlüssel. -/
theorem asgg_aufteilung93 :
    anteilTraeger 1000 25 100 = some 250 ∧ anteilTraeger 1000 0 100 = some 0 ∧ anteilTraeger 1000 100 100 = some 1000 ∧
    anteilTraeger 1000 101 100 = none ∧ anteilTraeger 1000 0 0 = none ∧
    aufteilung true (some 7) 1000 25 100 = some 7 ∧ aufteilung false (some 7) 1000 25 100 = some 250 ∧
    aufteilung true none 1000 25 100 = some 250 := by
  decide +kernel

end AustrianLawLean.ASGG.Berufungsurteil91
