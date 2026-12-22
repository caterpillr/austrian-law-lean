import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.WEG.KlageEinverleibung
import AustrianLawLean.WGG.Entgelt

/-!
# Unwirksame Vereinbarungen und Einverleibung (§ 21 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 21 (`NOR40030014`).

Zitate:
* **§ 21 WGG:**
  * § 21 Abs 1 Satz 1: „Vereinbarungen einer Bauvereinigung mit einem Mieter, sonstigen Nutzungsberechtigten oder Erwerber einer Liegenschaft (Liegenschaftsanteiles) sind insoweit rechtsunwirksam, als sie“
  * § 21 Abs 1 Z 1: „zum Nachteil des Vertragspartners der Bauvereinigung von den Bestimmungen der §§ 13 bis 15, 15b bis 20 und 22 abweichen,“
  * § 21 Abs 1 Z 2: „die dem Erwerber eines Siedlungshauses nach den §§ 918 bis 921, 932 und 934 ABGB zustehenden Rechte beschränken,“
  * § 21 Abs 1 Z 3: „anläßlich der Übertragung eines Siedlungshauses die Unkündbarkeit von Verwaltungsverträgen für eine fünf Jahre übersteigende Frist vorsehen oder“
  * § 21 Abs 1 Z 4: „Vereinbarungen vorsehen, die geeignet sind, die dem Eigentümer eines Siedlungshauses zustehenden Nutzungs- und Verfügungsrechte aufzuheben oder zu beschränken, wie insbesondere Vereinbarungen über Vor- und Wiederkaufsrechte.“
  * § 21 Abs 2: „Die Bauvereinigung ist verpflichtet, im Falle der Übertragung des Eigentums an einem Siedlungshaus ohne Verzug, längstens jedoch innerhalb eines Jahres nach Erteilung der Benützungsbewilligung, bei allfälligem früheren Beziehen nach diesem Zeitpunkt, die zur Einverleibung des Eigentumsrechtes erforderlichen Anträge zu stellen und die hiefür notwendigen Urkunden zu errichten, sofern nicht sonstige gesetzliche Vorschriften entgegenstehen.“
  * § 21 Abs 3 Satz 1: „Ist die Bauvereinigung mit der Stellung der Anträge oder Errichtung der Urkunden nach Abs. 2 säumig, so kann der Erwerber eines Siedlungshauses die Bauvereinigung auf die Einwilligung in die Einverleibung seines Eigentumsrechtes bei dem Bezirksgericht klagen, in dessen Sprengel das Siedlungshaus gelegen ist.“
  * § 21 Abs 3 Satz 2: „Auf dieses Verfahren finden die Bestimmungen der Jurisdiktionsnorm, RGBl. Nr. 111/1895, insbesondere deren § 60 Abs. 2, und die Zivilprozeßordnung, RGBl. Nr. 113/1895, mit der Maßgabe Anwendung, daß § 43 Abs. 2 und 3 WEG 2002 sinngemäß gilt.“
  * § 21 Abs 4: „Vereinbarungen einer Bauvereinigung, die im Zusammenhang mit der Finanzierung ihrer Baulichkeiten eingegangen werden, sind insoweit rechtsunwirksam, als sie die gemeinnützige Bauvereinigung verpflichten, von den Vorschriften zur Erfüllung ihres gesetzlichen Auftrages – insbesondere von den §§ 13 bis 20 und 23 – abzuweichen.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §21“ (22 Treffer, erste 10 gelesen). VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0083301** (`ECLI:AT:OGH0002:1995:RS0083301`, 5Ob18/95; 5Ob248/01h; 5Ob111/02p; 7Ob298/02b; 5Ob270/02w; 8Ob59/10z; 5Ob64/14v; 5Ob217/16x; 2017-07-20): »Preisvereinbarungen, die im Anwendungsbereich des WGG vom Kostendeckungsprinzip des § 13 WGG abweichen, sind nur relativ, dh insoweit nichtig, als sie den Vertragspartner der gemeinnützigen Bauvereinigung benachteiligen. (Hier: nicht von vornherein als rechtsunwirksam angesehen werden kann eine Preisvereinbarung, wonach die Wohnungseigentumsbewerber die vom Amt der oö Landesregierung bei Überprüfung der Endabrechnung endgültig festgesetzte Baukostensumme, höchstens aber die nach dem Kostendeckungsprinzip des § 13 WGG gerechtfertigten Baukosten aufzubringen haben; insoweit bestehen auch keine Bedenken gegen die Verabredung eines vom Träger der Wohnbauförderung im Rahmen der Privatwirtschaftsverwaltung festzusetzenden oder zu errechnenden Preises, da dem Vertragspartner der gemeinnützigen Bauvereinigung alle aus dem Günstigkeitsprinzip des § 21 Abs 1 Z 1 WGG ableitbaren Einwendungen erhalten bleiben.)« (Teilunwirksamkeit zum Nachteil: `Vereinbarungsschranken.unwirksamerBetrag`, `unwirksam21`.)
* OGH **RS0112613** (`ECLI:AT:OGH0002:1999:RS0112613`, 5Ob288/99k; 5Ob248/01h; 5Ob150/04a; 5Ob145/09y; 5Ob205/15f; 2015-10-30): »Das Günstigkeitsprinzip des § 21 Abs 1 Z 1 WGG 1979 ist - bezogen auf den Fall einer Preisvereinbarung nach § 15 WGG 1979 - so zu verstehen, dass die Vereinbarung nur dann und insoweit rechtsunwirksam ist, als der Gesamtpreis für die Einräumung von Wohnungseigentum den am Kostendeckungsprinzip orientierten Preisbildungsvorschriften des WGG 1979 widerspricht.« (Überschuss über den zulässigen Gesamtpreis: `unwirksamerBetrag`.)
* OGH **RS0083424** (`ECLI:AT:OGH0002:1995:RS0083424`, 5Ob78/95; 5Ob80/95; 5Ob217/16x; 2017-07-20): »Gemäß § 14 Abs 1 Z 6 WGG darf die gemeinnützige Bauvereinigung zur Deckung der ihr entstehenden Verwaltungskosten - dazu gehören ganz eindeutig auch die mit der Beendigung des Mietvertrages oder Nutzungsvertrages im Zusammenhang stehenden, teils schon vorher, teils unmittelbar im Zusammenhang mit der Beendigung des Vertragsverhältnisses zu erbringenden administrativen Tätigkeiten - von den Mietern oder Nutzungsberechtigten nur den im Sinne der Grundsätze des § 23 WGG (Sparsamkeit, Wirtschaftlichkeit und Zweckmäßigkeit) gerechtfertigten Betrag begehren. Jede darüber hinausgehende Vereinbarung ist nach § 21 Abs 1 Z 1 WGG unwirksam.« (Überschuss über die gerechtfertigten Verwaltungskosten: `unwirksamerBetrag`.)
* OGH **RS0052450** (`ECLI:AT:OGH0002:1994:RS0052450`, 5Ob6/94 (5Ob7/94); 5Ob72/14w; 5Ob162/14f; 5Ob156/14y; 5Ob187/14g; 5Ob169/14k; 5Ob223/14a; 5Ob97/15y; 5Ob81/16x; 5Ob195/18i; 2018-12-13): »Mit dem in § 14 Abs 1 Z 4 WGG erwähnten Entgeltbestandteil "Bauzins" ist der gesetzlich zulässige Bauzins gemeint; eine Vereinbarung, die sich zum Nachteil der Nutzungsberechtigten über § 3 Abs 2 BauRG hinwegsetzt, ist gemäß § 21 Abs 1 Z 1 WGG rechtsunwirksam und unter diesem Aspekt vom Außerstreitrichter überprüfbar.« (Bauzins: `unwirksamerBetrag`; der gesetzlich zulässige Bauzins ist Eingabe.)
* OGH **RS0116816** (`ECLI:AT:OGH0002:2002:RS0116816`, 5Ob111/02p; 2002-05-14): »Ergibt sich durch eine (verzögerte) Bauendabrechnung, dass die im Zeitpunkt des Erstbezugs einer Wohnung für die Entgeltsberechnung zugrunde gelegten ("vorläufigen") Baukosten höher angesetzt wurden als die allein maßgeblichen tatsächlichen Baukosten im Sinn des § 13 Abs 2 Z 1 WGG, so ergibt sich daraus zwangsläufig zufolge § 21 Abs 1 Z 1 WGG eine Teilnichtigkeit der Entgeltsvereinbarung.« (Endabrechnung: `unwirksamerBetrag`.)
* OGH **RS0116818** (`ECLI:AT:OGH0002:2002:RS0116818`, 5Ob111/02p; 2002-05-14): »Aus der Anordnung des § 21 Abs 1 Z 1 WGG ergibt sich, dass die relative Nichtigkeit einer Entgeltsvereinbarung von demjenigen Mieter oder Nutzungsberechtigten geltend gemacht werden kann, dessen Vereinbarung mit der Bauvereinigung von der Nichtigkeitssanktion erfasst ist. Eine analoge Anwendung entsprechender Bestimmungen oder der Rechtsprechung zu § 21 MRG ist nicht zulässig.« (`geltendmachenKann`.)
* OGH **RS0116914** (`ECLI:AT:OGH0002:2002:RS0116914`, 5Ob149/02a; 5Ob201/02y; 5Ob27/03m; 2003-02-25): »Aus dem einseitig zwingenden Charakter der §§ 13 bis 15, 15b bis 20 und 22 WGG 1979 folgt, dass eine gemeinnützige Bauvereinigung auch im Fall eines Verkaufs nicht von den zwingenden Vorgaben des § 15b Abs 3 bis 7 WGG 1979 idF vor der WRN 2002 abgehen darf. Dass eine gemeinnützige Bauvereinigung keinem Verkaufszwang ausgesetzt ist, bedeutet, dass sie in der Entscheidung frei ist, ob sie das Kaufanbot eines Mieters annimmt oder ob sie ihren Mietern selbst ein verbindliches Verkaufsanbot stellt; tut sie dies aber, hat sich ihre Vertragserklärung an die zwingenden Vorgaben des § 15b Abs 3 bis 7 WGG 1979 idF vor der WRN 2002 zu halten. Es ist hat daher nicht nur eine Einladung iSd § 15c Abs 1 WGG 1979 idF vor der WRN 2002, sondern auch ein verbindliches Verkaufsanbot der gemeinnützigen Bauvereinigung diesen zwingenden Normen zu entsprechen.« (einseitig zwingend: `unwirksam21` erfasst nur Abweichungen zum Nachteil; die Vorfassung des § 15b ist nicht gerechnet.)

Nicht übernommen:
* OGH **RS0127062**: nennt Abs 4 eine organisationsrechtliche Schutzbestimmung; keine eigene Rechenregel.
* OGH **RS0127063**, **RS0127064**: sagen, worauf sich Abs 4 bezieht und dass er den Schutz der Vertragspartner nicht erweitert; das Modell leitet aus Abs 4 keinen Anspruch eines Vertragspartners ab.

## Spannungen

**Wortlautfragen:**
* ‚§§ 13 bis 15, 15b bis 20 und 22‘: § 15a ist nicht genannt, § 20a liegt nach § 20 und wird nicht mitgelesen.
* Abs 2: ‚bei allfälligem früheren Beziehen nach diesem Zeitpunkt‘ wird als Beginn der Jahresfrist mit dem Beziehen gelesen.
* Abs 3 Satz 2 verweist sinngemäß auf § 43 Abs 2 und 3 WEG 2002; die Jurisdiktionsnorm (§ 60 Abs 2) und die Zivilprozessordnung sind nicht gerechnet.

## Befunde

* **Relative Nichtigkeit (`z1_nachteil`, `betrag_insoweit`):** nur soweit nachteilig bzw. über dem Zulässigen.
* **Lücke in der Liste (`listeZ1_grenzen`):** § 15a fehlt in Z 1, in Abs 4 dagegen nicht.

**Annahmen:** Beträge in Cent; Fristenden nach Verfahrens- oder Zivilrechtsregel (offen bei Divergenz). ‚Ohne Verzug‘ und die Säumnis sind Wertungen. Antrags- und Urkundendaten, die Übertragung des Eigentums an einem Siedlungshaus und der Stichtag sind Eingaben: Solange die Frist am Stichtag läuft, ist ein fehlender Antrag offen.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026 (nach der Behebung der Review-Befunde): 97 Mutanten, 95 gültig, 93 getötet, 2 überlebt, 2 ungültig. Überlebt sind gleichwertige Mutationen: `lt`/`le` bei gleichem Tag in `fristbeginn21` und die Vertauschung von Anträgen und Urkunden in `antragRechtzeitig21`.

## Nicht modelliert

* Die §§ 918 bis 934 ABGB selbst; die Verfahrensregeln der Jurisdiktionsnorm und der Zivilprozessordnung.
* Ob Vereinbarungen über Vor- und Wiederkaufsrechte im Einzelfall geeignet sind (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 21 WGG, OGH RS0083301, RS0112613, RS0083424, RS0052450, RS0116816, RS0116818, RS0116914 | `listeZ1_grenzen`, `z1_nachteil`, `z2_rechte`, `z3_z4_grenzen`, `betrag_insoweit`, `antrag21_grenzen`, `klage21_und_weg43`, `vorbehalt21_wie_weg43`, `abs4_merkmale`

namespace AustrianLawLean.WGG.Vereinbarungsschranken

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)

/-! ## § 21 Abs 1: relative Unwirksamkeit -/

/-- Eine Bestimmung des WGG mit Zusatzbuchstaben (etwa 15a: Nummer 15, Zusatz a). -/
structure Paragraf21 where
  nr : Nat
  zusatz : String := ""
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Z 1: ‚§§ 13 bis 15, 15b bis 20 und 22‘; § 15a und § 20a sind nicht genannt.

    @key p21/abs1/z1 -/
def inListeZ1 (p : Paragraf21) : Bool :=
  match p.nr with
  | 13 | 14 | 16 | 17 | 18 | 19 => true
  | 15 => p.zusatz != "a"
  | 20 | 22 => p.zusatz == ""
  | _ => false

/-- § 21 Abs 4: ‚insbesondere von den §§ 13 bis 20 und 23‘ (§ 20a ist nicht genannt). -/
def inListeAbs4 (p : Paragraf21) : Bool :=
  match p.nr with
  | 13 | 14 | 15 | 16 | 17 | 18 | 19 => true
  | 20 | 23 => p.zusatz == ""
  | _ => false

/-- Die in § 21 Abs 1 Z 2 genannten Normen des ABGB. -/
def abgbRechte21 (nr : Nat) : Bool := nr == 918 || nr == 919 || nr == 920 || nr == 921 || nr == 932 || nr == 934

/-- Eine Klausel zwischen Bauvereinigung und Mieter, Nutzungsberechtigtem oder Erwerber. -/
inductive Klausel21 where
  /-- Z 1: Abweichung von einer Bestimmung; ob zum Nachteil des Vertragspartners, ist Wertung. -/
  | abweichung (p : Paragraf21) (zumNachteil : Wertung)
  /-- Z 2: Beschränkung eines Rechts aus dem ABGB gegenüber dem Erwerber eines Siedlungshauses. -/
  | rechtebeschraenkung (erwerberSiedlungshaus : Bool) (abgbParagraf : Nat) (beschraenkt : Bool)
  /-- Z 3: Unkündbarkeit eines Verwaltungsvertrages anläßlich der Übertragung eines Siedlungshauses (Frist in Monaten). -/
  | verwaltungsvertrag (anlaesslichUebertragungSiedlungshaus : Bool) (unkuendbarMonate : Nat)
  /-- Z 4: geeignet, Nutzungs- und Verfügungsrechte des Eigentümers eines Siedlungshauses aufzuheben oder zu beschränken (Wertung);
      Vor- und Wiederkaufsrechte sind genannte Beispiele. -/
  | nutzungsrechte (eigentuemerSiedlungshaus : Bool) (geeignet : Wertung)
  | sonstige
  deriving Repr

/-- § 21 Abs 1: ja: insoweit rechtsunwirksam; offen: nicht geregelt oder offen. Die Unwirksamkeit ist nur eine Folge der genannten Ziffern.

    @key p21/abs1/satz1 p21/abs1/z2 p21/abs1/z3 p21/abs1/z4 -/
def unwirksam21 : Klausel21 → Wertung
  | .abweichung p n => if inListeZ1 p then match n with | .ja => .ja | _ => .offen else .offen
  | .rechtebeschraenkung erw nr besch => if erw && abgbRechte21 nr && besch then .ja else .offen
  | .verwaltungsvertrag uebertragung monate => if uebertragung && decide (60 < monate) then .ja else .offen
  | .nutzungsrechte eig geeignet => if eig then match geeignet with | .ja => .ja | _ => .offen else .offen
  | .sonstige => .offen

/-- § 21 Abs 1 Z 3 (‚insoweit‘): die Monate der Unkündbarkeit über fünf Jahre hinaus. -/
def unwirksameBindungsMonate (unkuendbarMonate : Nat) : Nat := unkuendbarMonate - 60

/-- § 21 Abs 1 mit den Rechtssätzen zur Teilunwirksamkeit: der das Zulässige übersteigende Teil eines vereinbarten Betrages in Cent
    (`WGG.Entgelt.unwirksamerTeil`); ohne bekannten zulässigen Betrag keine Zahl. -/
def unwirksamerBetrag (vereinbart : Nat) (zulaessig : Option Nat) : Option Nat :=
  zulaessig.map (fun z => AustrianLawLean.WGG.Entgelt.unwirksamerTeil vereinbart z)

/-- § 21 Abs 1 Z 1 mit RS0116818: Die relative Nichtigkeit einer Entgeltsvereinbarung macht geltend, wessen eigene Vereinbarung davon erfasst
    ist; für andere sagt der Rechtssatz nichts. -/
def geltendmachenKann (eigeneVereinbarungErfasst : Bool) : Wertung := if eigeneVereinbarungErfasst then .ja else .offen

/-! ## § 21 Abs 2: Einverleibung des Eigentumsrechts -/

/-- § 21 Abs 2: Beginn der Jahresfrist: Erteilung der Benützungsbewilligung, bei früherem Beziehen dieses. -/
def fristbeginn21 (bewilligung : Datum) (bezug : Option Datum) : Datum :=
  match bezug with
  | some b => if Datum.lt b bewilligung then b else bewilligung
  | none => bewilligung

/-- § 21 Abs 2: letzter Tag der Jahresfrist; Verfahrens- oder Zivilrechtsregel bleibt offen. -/
def antragsEnde21 (k : Fristkalender) (bewilligung : Datum) (bezug : Option Datum) : Ende :=
  endeZpoOderZivil k (Datum.plusJahre (fristbeginn21 bewilligung bezug) 1)

/-- § 21 Abs 2: Stand einer der beiden Handlungen: vorgenommen (rechtzeitig oder nicht), sonst bis zum Fristende offen, danach nein. -/
def handlungRechtzeitig21 (ende : Ende) (vorgenommen : Option Datum) (stichtag : Datum) : Wertung :=
  match vorgenommen with
  | some t => ende.rechtzeitig (Datum.toTag t)
  | none => if ende.rechtzeitig (Datum.toTag stichtag) = .nein then .nein else .offen

/-- § 21 Abs 2: ja: die Anträge sind gestellt und die Urkunden errichtet, ohne Verzug und binnen eines Jahres; nein: nicht; offen: unklar, die
    Frist läuft am Stichtag noch, es wurde kein Eigentum an einem Siedlungshaus übertragen, oder sonstige gesetzliche Vorschriften stehen
    entgegen (dann trifft die Pflicht insoweit nicht). ‚Ohne Verzug‘ ist Wertung; die Frist ist Obergrenze.

    @key p21/abs2 -/
def antragRechtzeitig21 (k : Fristkalender) (uebertragungSiedlungshaus : Bool) (bewilligung : Datum)
    (bezug antraege urkunden : Option Datum) (ohneVerzug : Wertung) (gesetzSteht : Bool) (stichtag : Datum) : Wertung :=
  if !uebertragungSiedlungshaus || gesetzSteht then .offen
  else
    let ende := antragsEnde21 k bewilligung bezug
    Wertung.und ohneVerzug (Wertung.und (handlungRechtzeitig21 ende antraege stichtag) (handlungRechtzeitig21 ende urkunden stichtag))

/-! ## § 21 Abs 3: Klage auf Einwilligung in die Einverleibung -/

/-- § 21 Abs 3 Satz 1: Ist die Bauvereinigung säumig (Wertung), kann der Erwerber eines Siedlungshauses beim Bezirksgericht des Sprengels
    klagen. Sonst sagt der Satz nichts.

    @key p21/abs3/satz1 -/
def klageEinwilligung21 (saeumig : Wertung) : Wertung := match saeumig with | .ja => .ja | _ => .offen

/-- § 21 Abs 3 Satz 2 mit § 43 Abs 2 WEG 2002 (sinngemäß): Kann sich der Kläger die Angabe des Mindestanteils vorbehalten
    (`WEG.KlageEinverleibung.angabeVorbehaltbar`)? Nur im Verfahren der Klage nach Satz 1.

    @key p21/abs3/satz2 -/
def vorbehalt21 (saeumig : Wertung) (nutzwerteErmittelt festsetzungBescheinigt : Bool) : Wertung :=
  Wertung.und (klageEinwilligung21 saeumig)
    (AustrianLawLean.WEG.KlageEinverleibung.angabeVorbehaltbar nutzwerteErmittelt festsetzungBescheinigt)

/-- § 21 Abs 3 Satz 2 mit § 43 Abs 3 WEG 2002 (sinngemäß): Wirkt das Urteil gegen den Erwerber bücherlicher Rechte
    (`WEG.KlageEinverleibung.urteilWirktGegen`)? -/
def urteilGegenErwerber21 (saeumig : Wertung) (klageAngemerkt : Bool) (einlangenGesuch erwerbEingelangt : Nat) : Wertung :=
  Wertung.und (klageEinwilligung21 saeumig)
    (AustrianLawLean.WEG.KlageEinverleibung.urteilWirktGegen klageAngemerkt einlangenGesuch erwerbEingelangt)

/-! ## § 21 Abs 4: Finanzierungsvereinbarungen -/

/-- § 21 Abs 4: ja: insoweit rechtsunwirksam, weil die Vereinbarung im Zusammenhang mit der Finanzierung die Bauvereinigung verpflichtet, von
    Vorschriften zur Erfüllung ihres gesetzlichen Auftrages abzuweichen. ‚Insbesondere‘ die §§ 13 bis 20 und 23; bei anderen Vorschriften ist der
    Auftragsbezug Wertung. Sonst offen.

    @key p21/abs4 -/
def finanzierungsklausel21 (imFinanzierungszusammenhang verpflichtetAbzuweichen : Bool) (p : Paragraf21) (dientAuftrag : Wertung) : Wertung :=
  if imFinanzierungszusammenhang && verpflichtetAbzuweichen then
    match (if inListeAbs4 p then .ja else dientAuftrag) with
    | .ja => .ja
    | _ => .offen
  else .offen

/-! ## Sätze -/

/-- Die Verweisliste der Z 1: § 15a, § 20a, § 12 und § 23 fehlen, § 15b und § 22 sind genannt. -/
theorem listeZ1_grenzen :
    inListeZ1 ⟨13, ""⟩ = true ∧ inListeZ1 ⟨14, "a"⟩ = true ∧ inListeZ1 ⟨15, ""⟩ = true ∧ inListeZ1 ⟨15, "a"⟩ = false ∧
    inListeZ1 ⟨15, "b"⟩ = true ∧ inListeZ1 ⟨16, "b"⟩ = true ∧ inListeZ1 ⟨17, "c"⟩ = true ∧ inListeZ1 ⟨18, ""⟩ = true ∧
    inListeZ1 ⟨19, "d"⟩ = true ∧ inListeZ1 ⟨20, ""⟩ = true ∧ inListeZ1 ⟨20, "a"⟩ = false ∧ inListeZ1 ⟨22, ""⟩ = true ∧
    inListeZ1 ⟨22, "a"⟩ = false ∧ inListeZ1 ⟨21, ""⟩ = false ∧ inListeZ1 ⟨12, ""⟩ = false ∧ inListeZ1 ⟨23, ""⟩ = false := by decide

/-- § 21 Abs 4 nennt § 15a mit (er liegt zwischen 13 und 20) und § 23, § 22 nicht. -/
theorem listeAbs4_grenzen :
    inListeAbs4 ⟨13, ""⟩ = true ∧ inListeAbs4 ⟨15, "a"⟩ = true ∧ inListeAbs4 ⟨19, ""⟩ = true ∧ inListeAbs4 ⟨20, ""⟩ = true ∧
    inListeAbs4 ⟨20, "a"⟩ = false ∧ inListeAbs4 ⟨23, ""⟩ = true ∧ inListeAbs4 ⟨23, "a"⟩ = false ∧ inListeAbs4 ⟨22, ""⟩ = false ∧
    inListeAbs4 ⟨12, ""⟩ = false := by decide

/-- Z 1: nur eine nachteilige Abweichung von einer genannten Bestimmung; zum Vorteil oder von § 15a sagt Z 1 nichts (RS0083301: relativ). -/
theorem z1_nachteil :
    unwirksam21 (.abweichung ⟨14, ""⟩ .ja) = .ja ∧ unwirksam21 (.abweichung ⟨14, ""⟩ .nein) = .offen ∧
    unwirksam21 (.abweichung ⟨14, ""⟩ .offen) = .offen ∧ unwirksam21 (.abweichung ⟨15, "a"⟩ .ja) = .offen := by decide

/-- Z 2: jede der sechs Normen, keine andere; Erwerber eines Siedlungshauses und Beschränkung nötig. -/
theorem z2_rechte :
    unwirksam21 (.rechtebeschraenkung true 918 true) = .ja ∧ unwirksam21 (.rechtebeschraenkung true 919 true) = .ja ∧
    unwirksam21 (.rechtebeschraenkung true 920 true) = .ja ∧ unwirksam21 (.rechtebeschraenkung true 921 true) = .ja ∧
    unwirksam21 (.rechtebeschraenkung true 932 true) = .ja ∧ unwirksam21 (.rechtebeschraenkung true 934 true) = .ja ∧
    unwirksam21 (.rechtebeschraenkung true 922 true) = .offen ∧ unwirksam21 (.rechtebeschraenkung true 933 true) = .offen ∧
    unwirksam21 (.rechtebeschraenkung false 932 true) = .offen ∧ unwirksam21 (.rechtebeschraenkung true 932 false) = .offen := by decide

/-- Z 3: fünf Jahre sind zulässig, der 61. Monat ist zu viel und nur soweit unwirksam. Z 4: geeignet und Siedlungshaus. -/
theorem z3_z4_grenzen :
    unwirksam21 (.verwaltungsvertrag true 60) = .offen ∧ unwirksam21 (.verwaltungsvertrag true 61) = .ja ∧
    unwirksam21 (.verwaltungsvertrag false 120) = .offen ∧ unwirksameBindungsMonate 60 = 0 ∧ unwirksameBindungsMonate 72 = 12 ∧
    unwirksam21 (.nutzungsrechte true .ja) = .ja ∧ unwirksam21 (.nutzungsrechte true .nein) = .offen ∧
    unwirksam21 (.nutzungsrechte true .offen) = .offen ∧ unwirksam21 (.nutzungsrechte false .ja) = .offen ∧
    unwirksam21 .sonstige = .offen := by decide

/-- Teilunwirksamkeit: nur der Überschuss (Preisbildung, Bauzins, Verwaltungskosten, Endabrechnung); ein Preis zugunsten des Vertragspartners
    ist nicht unwirksam; ohne Maßstab keine Zahl. -/
theorem betrag_insoweit :
    unwirksamerBetrag 120000 (some 100000) = some 20000 ∧ unwirksamerBetrag 90000 (some 100000) = some 0 ∧
    unwirksamerBetrag 100000 (some 100000) = some 0 ∧ unwirksamerBetrag 100000 none = none := by decide

/-- RS0116818: der Betroffene kann geltend machen; für andere sagt er nichts. -/
theorem geltendmachen_beispiele : geltendmachenKann true = .ja ∧ geltendmachenKann false = .offen := by decide

/-- Fristbeginn: der frühere von Bewilligung und Bezug. -/
theorem fristbeginn21_faelle :
    fristbeginn21 ⟨2025, 3, 1⟩ (some ⟨2025, 2, 27⟩) = ⟨2025, 2, 27⟩ ∧ fristbeginn21 ⟨2025, 3, 1⟩ (some ⟨2025, 3, 2⟩) = ⟨2025, 3, 1⟩ ∧
    fristbeginn21 ⟨2025, 3, 1⟩ none = ⟨2025, 3, 1⟩ := by decide +kernel

/-- Jahresfrist: Ende am Sonntag, 1. März 2026, rückt auf Montag, den 2.; früher Bezug verkürzt; Anträge und Urkunden beide nötig; vor
    Fristende offen, danach nein; ‚ohne Verzug‘, Hindernis und fehlende Übertragung wirken mit. -/
theorem antrag21_grenzen :
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 2⟩) .ja false ⟨2027, 1, 1⟩ = .ja ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none (some ⟨2026, 3, 3⟩) (some ⟨2026, 3, 2⟩) .ja false ⟨2027, 1, 1⟩ = .nein ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none (some ⟨2026, 3, 2⟩) (some ⟨2026, 3, 3⟩) .ja false ⟨2027, 1, 1⟩ = .nein ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ (some ⟨2025, 2, 3⟩) (some ⟨2026, 2, 3⟩) (some ⟨2026, 2, 3⟩) .ja false ⟨2027, 1, 1⟩ = .ja ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ (some ⟨2025, 2, 3⟩) (some ⟨2026, 2, 4⟩) (some ⟨2026, 2, 3⟩) .ja false ⟨2027, 1, 1⟩ = .nein ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none (some ⟨2025, 4, 1⟩) (some ⟨2025, 4, 1⟩) .offen false ⟨2027, 1, 1⟩ = .offen ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none (some ⟨2025, 4, 1⟩) (some ⟨2025, 4, 1⟩) .nein false ⟨2027, 1, 1⟩ = .nein ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none none none .ja false ⟨2026, 3, 2⟩ = .offen ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none none none .ja false ⟨2026, 3, 3⟩ = .nein ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none (some ⟨2025, 4, 1⟩) none .ja false ⟨2026, 3, 2⟩ = .offen ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none (some ⟨2025, 4, 1⟩) none .ja false ⟨2026, 3, 3⟩ = .nein ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none none (some ⟨2025, 4, 1⟩) .ja false ⟨2026, 3, 3⟩ = .nein ∧
    antragRechtzeitig21 (argKalender .offen) true ⟨2025, 3, 1⟩ none none none .ja true ⟨2027, 1, 1⟩ = .offen ∧
    antragRechtzeitig21 (argKalender .offen) false ⟨2025, 3, 1⟩ none none none .ja false ⟨2027, 1, 1⟩ = .offen := by decide +kernel

/-- Ohne Übertragung des Eigentums an einem Siedlungshaus nie ja und nie nein. -/
theorem antrag21_ohne_uebertragung (k : Fristkalender) (bw : Datum) (b a u : Option Datum) (w : Wertung) (g : Bool) (s : Datum) :
    antragRechtzeitig21 k false bw b a u w g s = .offen := rfl

/-- Die Klage braucht die Säumnis; im Verfahren gelten Vorbehalt und Wirkung nach § 43 WEG, sonst nichts. -/
theorem klage21_und_weg43 :
    klageEinwilligung21 .ja = .ja ∧ klageEinwilligung21 .nein = .offen ∧ klageEinwilligung21 .offen = .offen ∧
    vorbehalt21 .ja false false = .ja ∧ vorbehalt21 .ja true false = .offen ∧ vorbehalt21 .nein false false = .offen ∧
    urteilGegenErwerber21 .ja true 10 11 = .ja ∧ urteilGegenErwerber21 .ja false 10 11 = .offen ∧
    urteilGegenErwerber21 .nein true 10 11 = .offen := by decide

/-- Für jede Säumnis mit ja gilt im Verfahren dieselbe Antwort wie in § 43 Abs 2 WEG. -/
theorem vorbehalt21_wie_weg43 (n b : Bool) :
    vorbehalt21 .ja n b = AustrianLawLean.WEG.KlageEinverleibung.angabeVorbehaltbar n b := by
  cases n <;> cases b <;> rfl

/-- § 21 Abs 4: Zusammenhang und Abweichungspflicht nötig; die genannten Vorschriften ohne Wertung, andere nach dem Auftragsbezug. -/
theorem abs4_merkmale :
    finanzierungsklausel21 true true ⟨13, ""⟩ .offen = .ja ∧ finanzierungsklausel21 true true ⟨23, ""⟩ .nein = .ja ∧
    finanzierungsklausel21 false true ⟨13, ""⟩ .offen = .offen ∧ finanzierungsklausel21 true false ⟨13, ""⟩ .offen = .offen ∧
    finanzierungsklausel21 true true ⟨7, ""⟩ .ja = .ja ∧ finanzierungsklausel21 true true ⟨7, ""⟩ .nein = .offen ∧
    finanzierungsklausel21 true true ⟨7, ""⟩ .offen = .offen := by decide

end AustrianLawLean.WGG.Vereinbarungsschranken
