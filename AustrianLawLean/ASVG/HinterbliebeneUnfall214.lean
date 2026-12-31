import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.ASVG.Bemessung181a
import AustrianLawLean.Grundlagen.Vollendung

/-!
# Witwen- und Witwerleistungen und Bestattungskosten der Unfallversicherung (§§ 213, 214, 215, 215a, 216, 217 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 213 (`NOR40114492`), § 214 (`NOR40121026`), § 215 (`NOR40154301`), § 215a (`NOR12093711`), § 216 (`NOR40264350`), § 217 (`NOR40264351`).

Zitate:
* **§ 213 ASVG:**
  * § 213 Abs 1: „Hat die Witwe (der Witwer) oder die hinterbliebene eingetragene Partnerin (der hinterbliebene eingetragene Partner) eines (einer) Schwerversehrten keinen Anspruch auf Witwen(Witwer)rente, weil der Tod des (der) Versehrten nicht Folge eines Arbeitsunfalles oder einer Berufskrankheit war, so erhält sie (er) als einmalige Witwen(Witwer)beihilfe 40 vH der Bemessungsgrundlage.“
  * § 213 Abs 2: „Die Witwen(Witwer)beihilfe wird, wenn der (die) Verstorbene zur Zeit seines (ihres) Todes mehrere Versehrtenrenten bezogen hat, von dem Unfallversicherungsträger ohne Anspruch auf Ersatz gegen die anderen Unfallversicherungsträger gewährt, der die Rente nach der höchsten Bemessungsgrundlage zu leisten hatte.“
  * § 213 Abs 3: „§ 217 ist entsprechend anzuwenden.“
* **§ 214 ASVG:**
  * § 214 Abs 1: „Wurde durch einen Arbeitsunfall oder eine Berufskrankheit der Tod des Versehrten verursacht, gebührt ein Teilersatz der Bestattungskosten aus der Unfallversicherung.“
  * § 214 Abs 2: „Der Teilersatz der Bestattungskosten gebührt im Ausmaß des fünfzehnten Teiles der Bemessungsgrundlage, mindestens im Ausmaß des Eineinhalbfachen des jeweiligen Richtsatzes für alleinstehende Pensionsberechtigte aus eigener Pensionsversicherung (§ 293 Abs. 1 lit. a bb).“
  * § 214 Abs 3 Satz 1: „Der Betrag nach Abs. 2 wird an den gezahlt, der die Kosten der Bestattung getragen hat.“
  * § 214 Abs 3 Satz 2: „Bleibt ein Überschuß, so sind die in Abs. 4 genannten Personen in der dort angeführten Reihenfolge unter den dort bezeichneten Voraussetzungen bezugsberechtigt.“
  * § 214 Abs 3 Satz 3: „Fehlen solche Berechtigte, so verbleibt der Überschuß dem Träger der Unfallversicherung.“
  * § 214 Abs 4: „Wurden die Bestattungskosten auf Grund gesetzlicher, satzungsmäßiger oder vertraglicher Verpflichtungen von anderen Personen als dem Ehegatten/der Ehegattin oder dem eingetragenen Partner/der eingetragenen Partnerin, den leiblichen Kindern, den Wahlkindern, den Stiefkindern, den Eltern, den Geschwistern bestritten, so gebührt der Teilersatz der Bestattungskosten zur Gänze diesen Personen in der angeführten Reihenfolge, wenn sie mit dem Verstorbenen zur Zeit seines Todes in häuslicher Gemeinschaft gelebt haben.“
  * § 214 Abs 5: „In den Fällen des Abs. 1 kann der Versicherungsträger unter Bedachtnahme auf die Familienverhältnisse des Verstorbenen und die wirtschaftliche Lage der Hinterbliebenen einen Zuschuß zu den Kosten der Überführung des Leichnams an den Ort des Wohnsitzes des Verstorbenen gewähren oder die Überführungskosten in voller Höhe übernehmen.“
* **§ 215 ASVG:**
  * § 215 Abs 1: „Wurde der Tod des (der) Versicherten durch einen Arbeitsunfall oder eine Berufskrankheit verursacht, so gebührt der Witwe (dem Witwer) bis zu ihrem (seinem) Tod oder ihrer (seiner) Wiederverheiratung eine Witwen(Witwer)rente von jährlich 20 vH der Bemessungsgrundlage.“
  * § 215 Abs 2 Satz 1: „Solange die im Abs. 1 genannte anspruchsberechtigte Person durch Krankheit oder andere Gebrechen wenigstens die Hälfte ihrer Erwerbsfähigkeit verloren oder wenn die Witwe das 60., der Witwer das 65. Lebensjahr vollendet hat, beträgt die Witwen(Witwer)rente jährlich 40 vH der Bemessungsgrundlage.“
  * § 215 Abs 2 Satz 2: „Die Erhöhung der Witwen(Witwer)rente wegen Minderung der Erwerbsfähigkeit wird nur gewährt, wenn diese länger als drei Monate bestanden hat.“
  * § 215 Abs 3 Satz 1: „Die Rente nach Abs. 1 gebührt auch“
  * § 215 Abs 3 Z 1: „der Frau,“
  * § 215 Abs 3 Z 2 Satz 1: „dem Mann,“
  * § 215 Abs 3 Schlussteil: „deren (dessen) Ehe mit dem (der) Versicherten für nichtig erklärt, aufgehoben oder geschieden worden ist, wenn ihr (ihm) der (die) Versicherte zur Zeit seines (ihres) Todes Unterhalt (einen Unterhaltsbeitrag) zu leisten hatte bzw. Unterhalt geleistet hat, und zwar“
  * § 215 Abs 3 Z 2 lit a: „auf Grund eines gerichtlichen Urteiles,“
  * § 215 Abs 3 Z 2 lit b: „auf Grund eines gerichtlichen Vergleiches,“
  * § 215 Abs 3 Z 2 lit c: „auf Grund einer vor Auflösung (Nichtigerklärung) der Ehe eingegangenen vertraglichen Verpflichtung,“
  * § 215 Abs 3 Z 2 lit d: „regelmäßig zur Deckung des Unterhaltsbedarfs ab einem Zeitpunkt nach der Rechtskraft der Scheidung bis zu seinem (ihrem) Tod, mindestens während der Dauer des letzten Jahres vor seinem (ihrem) Tod, wenn die Ehe mindestens zehn Jahre gedauert hat,“
  * § 215 Abs 3 Schlussteil Satz 1: „sofern und solange die Frau (der Mann) nicht eine neue Ehe geschlossen hat.“
  * § 215 Abs 3 Schlussteil Satz 2: „Die Witwen(Witwer)rente nach lit. a bis c wird mit dem Betrag gewährt, der dem gegen den Versicherten (die Versicherte) zur Zeit seines (ihres) Todes bestehenden Anspruch auf Unterhalt (Unterhaltsbeitrag) entspricht; die Witwen(Witwer)rente nach lit. d wird mit dem Betrag gewährt, der dem vom Versicherten bzw. von der Versicherten in dem dort genannten Zeitraum, längstens jedoch während der letzten drei Jahre vor seinem (ihrem) Tod geleisteten durchschnittlichen monatlichen Unterhalt entspricht; die Witwen(Witwer)rente darf 20 vH der Bemessungsgrundlage des (der) Versicherten nicht übersteigen.“
  * § 215 Abs 3 Schlussteil Satz 3: „In den Fällen der lit. a bis c bleibt eine vertraglich oder durch gerichtlichen Vergleich übernommene Erhöhung des Unterhaltes (Unterhaltsbeitrages) außer Betracht, wenn seit dem Abschluß des Vertrages (Vergleiches) bis zum Tod nicht mindestens ein Jahr vergangen ist, in den Fällen der lit. d bleibt eine Erhöhung des Unterhaltes außer Betracht, wenn seit dem Zeitpunkt der Erhöhung bis zum Tod nicht mindestens ein Jahr vergangen ist.“
  * § 215 Abs 4 Satz 1: „Abs. 3 vorletzter und letzter Satz sind nicht anzuwenden, wenn“
  * § 215 Abs 4 lit a: „das auf Scheidung lautende Urteil den Ausspruch nach § 61 Abs. 3 des Ehegesetzes enthält,“
  * § 215 Abs 4 lit b: „die Ehe mindestens fünfzehn Jahre gedauert hat,“
  * § 215 Abs 4 lit c: „die Frau (der Mann) im Zeitpunkt des Eintrittes der Rechtskraft des Scheidungsurteiles das 40. Lebensjahr vollendet hat und“
  * § 215 Abs 4 lit d Satz 1: „der Arbeitsunfall (die Berufskrankheit), durch den (die) der Tod des (der) Versicherten verursacht wurde, im Zeitpunkt der Rechtskraft des Scheidungsurteiles bereits eingetreten war.“
  * § 215 Abs 4 Schlussteil: „Die unter lit. c genannte Voraussetzung entfällt, wenn“
  * § 215 Abs 4 lit d lit aa: „die Frau (der Mann) seit dem Zeitpunkt des Eintrittes der Rechtskraft des Scheidungsurteiles erwerbsunfähig ist oder“
  * § 215 Abs 4 lit d lit bb Satz 1: „nach dem Tod des Mannes (der Frau) eine Waisenrente für ein Kind im Sinne des § 252 Abs. 1 Z 1 und Abs. 2 anfällt, sofern dieses Kind aus der geschiedenen Ehe stammt oder von den Ehegatten gemeinsam oder als Stiefkind an Kindes Statt angenommen worden ist und das Kind in allen diesen Fällen im Zeitpunkt des Todes des in Betracht kommenden Elternteiles ständig in Hausgemeinschaft (§ 252 Abs. 1 letzter Satz) mit dem anderen Elternteil lebt.“
  * § 215 Abs 4 lit d lit bb Satz 2: „Das Erfordernis der ständigen Hausgemeinschaft entfällt bei nachgeborenen Kindern.“
* **§ 215a ASVG:**
  * § 215a Abs 1: „Der Bezieherin (Dem Bezieher) einer Witwen(Witwer)rente (§ 215), die (der) sich wiederverehelicht hat, gebührt eine Abfertigung in der Höhe des 35-fachen Monatsbetrages einer nach § 215 Abs. 1 zu bemessenden Witwen(Witwer)rente, in den Fällen des § 215 Abs. 3 in der Höhe des 35-fachen Monatsbetrages der nach § 215 Abs. 3 gebührenden Witwen(Witwer)rente.“
  * § 215a Abs 2 Satz 1: „Wird die neue Ehe durch den Tod des Ehegatten, durch Scheidung oder durch Aufhebung aufgelöst oder wird die neue Ehe für nichtig erklärt, so lebt der Anspruch auf die Witwen(Witwer)rente (Abs. 1) auf Antrag wieder auf, wenn“
  * § 215a Abs 2 lit a: „die Ehe nicht aus dem alleinigen oder überwiegenden Verschulden der im Abs. 1 bezeichneten Person aufgelöst worden ist oder“
  * § 215a Abs 2 lit b: „bei Nichtigerklärung der Ehe diese Person als schuldlos anzusehen ist.“
  * § 215a Abs 3: „Der Anspruch lebt in der unter Bedachtnahme auf § 108g sich ergebenden Höhe mit dem der Antragstellung folgenden Monatsersten, frühestens jedoch mit dem Monatsersten wieder auf, der dem Ablauf von zweieinhalb Jahren nach dem seinerzeitigen Erlöschen des Anspruches folgt.“
  * § 215a Abs 4 Satz 1: „Auf die wiederaufgelebte Witwen(Witwer)rente sind laufende Unterhaltsleistungen und die im § 2 des Einkommensteuergesetzes 1988 angeführten Einkünfte anzurechnen, die der Witwe (dem Witwer) auf Grund aufgelöster oder für nichtig erklärter, vor dem Wiederaufleben der Witwen(Witwer)rente geschlossener Ehen gebühren oder darüber hinaus zufließen, soweit sie eine wiederaufgelebte Witwen(Witwer)pension aus der Pensionsversicherung nach diesem oder einem anderen Bundesgesetz übersteigen.“
  * § 215a Abs 4 Satz 2: „Eine Anrechnung laufender Unterhaltsleistungen erfolgt nur in der Höhe eines Vierzehntels der jährlich tatsächlich zufließenden Unterhaltsleistung.“
  * § 215a Abs 4 Satz 3: „Hinsichtlich der Ermittlung des Erwerbseinkommens aus einem land(forst)wirtschaftlichen Betrieb ist § 292 Abs. 5 und 7 entsprechend anzuwenden.“
  * § 215a Abs 4 Satz 4: „Erhält die Witwe (der Witwer) statt laufender Unterhaltsleistungen eine Kapitalabfindung, so ist auf die Rente ein Vierzehntel des Betrages anzurechnen, der sich bei der Annahme eines jährlichen Ertrages von 4 vH des Abfindungskapitals ergeben würde.“
  * § 215a Abs 4 Satz 5: „Geht das Abfindungskapital ohne vorsätzliches Verschulden der Witwe (des Witwers) unter, so entfällt die Anrechnung.“
  * § 215a Abs 5: „Werden laufende Unterhaltsleistungen bzw. Einkünfte im Sinne des Abs. 4 bereits im Zeitpunkt des Wiederauflebens der Witwen(Witwer)rente bezogen, wird die Anrechnung ab diesem Zeitpunkt wirksam; in allen anderen Fällen mit dem Beginn des Kalendermonates, der auf den Eintritt des Anrechnungsgrundes folgt.“
* **§ 216 ASVG:**
  * § 216 Satz 1: „Die Bestimmungen über die Witwen(Witwer)rente nach den §§ 215, 215a, 217 und 220 sind auf hinterbliebene eingetragene Partner/Partnerinnen und eingetragene Partnerschaften nach dem EPG sinngemäß anzuwenden.“
  * § 216 Satz 2: „Für den Anspruch auf Witwen(Witwer)rente sind Zeiten der eingetragenen Partnerschaft nach dem EPG und Zeiten der Ehe mit ein und derselben Person zusammenzurechnen.“
* **§ 217 ASVG:**
  * § 217 Abs 1 Satz 1: „Die Witwe (der Witwer) hat keinen Anspruch auf Rente, wenn die Ehe erst nach dem Eintritt des Versicherungsfalles geschlossen worden und der Tod innerhalb des ersten Jahres der Ehe eingetreten ist, es sei denn,“
  * § 217 Abs 1 Z 1: „daß in dieser Ehe ein Kind oder vor der Eheschließung ein gemeinsames Kind geboren wurde oder“
  * § 217 Abs 1 Z 2: „daß die Witwe sich im Zeitpunkt des Todes des Versicherten erwiesenermaßen im Zustand der Schwangerschaft befunden hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 29. Dezember 2026, Justiz (§ 213: 1 Treffer, § 214: 1, § 215: 1, § 215a: 1, §§ 216, 217: 0). VwGH und VfGH nicht abgefragt. 0 Treffer heißt nur: Unter dieser Norm ist im RIS nichts verzeichnet.

* **OGH RS0119505** (`ECLI:AT:OGH0002:2004:RS0119505`): »Der Begriff der Erwerbsfähigkeit des § 215 Abs 2 ASVG ist so wie in § 203 ASVG zu verstehen und die dazu in ständiger Rechtsprechung entwickelten Grundsätze sind auf ihn anzuwenden.«
* **OGH RS0031625** (`ECLI:AT:OGH0002:1972:RS0031625`): Übersiedlung, Totenmahl und Trauerkleidung sind keine Bestattungskosten.
* **OGH RS0031902** (`ECLI:AT:OGH0002:1975:RS0031902`): Zum Ersatzanspruch nach der Wiederverheiratung (Legalzession); nicht modelliert.
* **OGH RS0053948** (`ECLI:AT:OGH0002:1994:RS0053948`): Unter § 213 verzeichnet, betrifft aber die Integritätsabgeltung; nicht einschlägig.

## Befunde

* Die Witwen- und Witwerrente steigt mit 60 (Frau) bzw. 65 (Mann) Jahren oder bei dauernd halbierter Erwerbsfähigkeit von 20 auf 40 vom Hundert (`asvg_215_hoehe`).
* Bei Wiederverheiratung gibt es eine Abfertigung aus der Rente nach Abs 1, also nicht aus der erhöhten Rente (`asvg_215a_abfertigung`).
* Eine Heirat nach dem Unfall schadet nur, wenn der Tod im ersten Ehejahr eintritt und kein Kind da ist (`asvg_217_ausschluss`).

## Spannungen

* **Höhe bei Geschiedenen nach Abs 4.** Abs 4 nimmt den Deckel und die Bindung an den Unterhalt weg; welcher Satz dann gilt (20 oder nach Abs 2 40 vom Hundert), sagt der Text nicht ausdrücklich. Gerechnet sind 20 vom Hundert nur, wenn die Voraussetzungen des Abs 2 ausscheiden, sonst ist die Höhe offen.
* **Bemessungsgrundlage der Beihilfe bei mehreren Renten.** Abs 2 nennt nur den zahlenden Träger (nach der höchsten Grundlage), nicht die Grundlage der Beihilfe; sie ist Eingabe.

## Annahmen

* Die höhere Rente nennt § 215 Abs 2 so: „wenn die Witwe das 60., der Witwer das 65. Lebensjahr vollendet hat“. Das BVG über unterschiedliche Altersgrenzen (BGBl. Nr. 832/1992) lässt unterschiedliche Altersgrenzen für Versicherte zu (§ 1) und hebt nur die Grenzen für die Alterspensionen schrittweise an (§§ 2, 3); diese Grenzen erfasst die Anhebung nicht.
* Die Altersgrenzen sind am Tag vor dem Geburtstag offen (`Grundlagen.Vollendung`).
* Unterhalt ist als Jahresbetrag einzugeben; wie er aus Monatszahlungen gebildet wird, sagt der Text nicht.
* Gerechnet ab 1. August 2013 (§ 215 idF BGBl. I Nr. 139/2013), § 213 ab 1. Jänner 2010, § 214 ab 1. Jänner 2010, § 215a ab 1. August 1996, § 217 samt § 216 ab 20. Juli 2024.

## Nicht modelliert

* Die Anrechnung eines land- oder forstwirtschaftlichen Einkommens (§ 292 Abs 5 und 7), die übrigen Einkünfte nach § 2 EStG als Summe (Eingabe), die Aufwertung nach § 108g und die Versicherungsträger bei mehreren Renten.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p213/abs2: Zahlender Träger bei mehreren Versehrtenrenten ohne Ersatzanspruch (Verrechnung zwischen Trägern, nur Rahmen).
* @nicht-modelliert 10008147/p215a/abs4/satz3: Ermittlung des land- und forstwirtschaftlichen Erwerbseinkommens nach § 292 Abs 5 und 7 (Verweis auf die Ausgleichszulage).
-/

-- Modultabelle: §§ 213 bis 217 ASVG, OGH RS0119505 | `asvg_215_hoehe`, `asvg_215a_abfertigung`, `asvg_217_ausschluss`, `asvg_214_teilersatz`

namespace AustrianLawLean.ASVG.HinterbliebeneUnfall214

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Die hinterbliebene Person: Witwe oder Witwer (auch eingetragene Partnerin bzw. eingetragener Partner). -/
inductive Person where
  | frau
  | mann
  deriving DecidableEq, Repr

/-- Altersgrenze der erhöhten Rente (§ 215 Abs 2). -/
def altersgrenze : Person → Nat
  | .frau => 60
  | .mann => 65

/-- § 216 Satz 2: Zeiten der eingetragenen Partnerschaft und der Ehe mit derselben Person werden zusammengerechnet (Monate).
    @key 10008147/p216/t1/satz2 -/
def gemeinsameMonate (eheMonate partnerschaftMonate : Nat) : Nat := eheMonate + partnerschaftMonate

/-- § 217 Abs 1: Ist der Anspruch ausgeschlossen, weil die Ehe erst nach dem Versicherungsfall geschlossen wurde und der Tod
    im ersten Ehejahr eintrat? `kind`: in der Ehe oder davor wurde ein gemeinsames Kind geboren; `schwanger`: die Witwe war
    beim Tod erwiesen schwanger. `ja` = ausgeschlossen.
    @key 10008147/p217/abs1/satz1
    @key 10008147/p217/abs1/z1
    @key 10008147/p217/abs1/z2 -/
def ausgeschlossen217 (tag versFall eheschliessung tod : Datum) (p : Person) (kind schwanger : Bool) : Wertung :=
  if Datum.lt tag ⟨2024, 7, 20⟩ then .offen
  else if kind || (schwanger && decide (p = .frau)) then .nein
  else if Datum.lt eheschliessung versFall then .nein
  else if Datum.lt (Datum.plusJahre eheschliessung 1) tod then .nein
  else if eheschliessung = versFall || tod = Datum.plusJahre eheschliessung 1 then .offen
  else .ja

/-! ## § 215 Abs 1 und 2: Höhe der Witwen(Witwer)rente -/

/-- Die Lage der hinterbliebenen Person. -/
structure Hinterblieben where
  person : Person
  geburt : Datum
  /-- Sie hat durch Krankheit oder Gebrechen wenigstens die Hälfte ihrer Erwerbsfähigkeit verloren (RS0119505). -/
  halbeErwerbsfaehigkeit : Wertung
  /-- Beginn dieser Minderung. -/
  seit : Datum

/-- § 215 Abs 2: Die Minderung zählt erst, wenn sie länger als drei Monate bestanden hat. -/
def minderungZaehlt (tag : Datum) (h : Hinterblieben) : Wertung :=
  Wertung.und h.halbeErwerbsfaehigkeit (Wertung.ofBool (Datum.lt (Versehrtenrente.dreiMonateNach h.seit) tag))

/-- § 215 Abs 2 Satz 1 und 2: Der Hundertsatz der Rente, `40` oder `20`; `none`, wenn Alter oder Minderung offen sind.
    Für eingetragene Partner gelten die Grenzen sinngemäß (§ 216 Satz 1).
    @key 10008147/p215/abs2/satz1
    @key 10008147/p215/abs2/satz2
    @key 10008147/p216/t1/satz1 -/
def hundertsatz (tag : Datum) (h : Hinterblieben) : Option Nat :=
  if Datum.lt tag ⟨2013, 8, 1⟩ then none
  else
    let alt := Vollendung.einig (fun l => Datum.le (Vollendung.tag l h.geburt (altersgrenze h.person)) tag)
    match Wertung.oder alt (minderungZaehlt tag h) with
    | .ja => some 40
    | .nein => some 20
    | .offen => none

/-- Ergebnis einer Rente. -/
inductive Rente where
  | jahresbetrag (cent : Nat)
  | keinAnspruch
  | offen
  deriving DecidableEq, Repr

/-- § 215 Abs 1: die Witwen(Witwer)rente in Cent je Jahr (abgerundet). `todDurchVersicherungsfall`: Der Tod ist Folge
    eines Arbeitsunfalls oder einer Berufskrankheit; `wiederverheiratet`: Sie endet mit der Wiederverheiratung.
    @key 10008147/p215/abs1 -/
def rente (tag : Datum) (todDurchVersicherungsfall ausschluss : Wertung) (wiederverheiratet : Bool) (bgl : Nat)
    (h : Hinterblieben) : Rente :=
  if wiederverheiratet then .keinAnspruch
  else match Wertung.und todDurchVersicherungsfall (Wertung.nicht ausschluss) with
    | .nein => .keinAnspruch
    | .offen => .offen
    | .ja => match hundertsatz tag h with
      | some p => .jahresbetrag (bgl * p / 100)
      | none => .offen

/-! ## § 215 Abs 3 und 4: Geschiedene -/

/-- Worauf der Unterhalt beruhte. -/
inductive Unterhalt where
  | urteil
  | vergleich
  | vertragVorAufloesung
  /-- Regelmäßige Leistung nach Rechtskraft der Scheidung (lit d); `mindestensEinJahr`: während des letzten Jahres vor dem Tod. -/
  | geleistet (mindestensEinJahr : Bool)
  | keiner
  deriving DecidableEq, Repr

/-- § 215 Abs 4 lit a bis d mit dem Wegfall von lit c: Gelten Deckel und Erhöhungsregel nicht?
    `ausspruch61`: Das Scheidungsurteil enthält den Ausspruch nach § 61 Abs 3 EheG; `vierzig`: bei Rechtskraft 40 Jahre
    vollendet; `unfallVorRechtskraft`: der tödliche Versicherungsfall war schon eingetreten;
    `erwerbsunfaehig`: seit Rechtskraft erwerbsunfähig; `waisenrenteKind`: nach dem Tod fällt eine Waisenrente für ein Kind
    aus der Ehe (oder gemeinsam bzw. als Stiefkind angenommen) an, das beim Tod mit der hinterbliebenen Person in
    ständiger Hausgemeinschaft lebt oder nachgeboren ist.
    @key 10008147/p215/abs4/satz1
    @key 10008147/p215/abs4/lita
    @key 10008147/p215/abs4/litb
    @key 10008147/p215/abs4/litc
    @key 10008147/p215/abs4/litd/satz1
    @key 10008147/p215/abs4/s1
    @key 10008147/p215/abs4/litd/litaa
    @key 10008147/p215/abs4/litd/litbb/satz1
    @key 10008147/p215/abs4/litd/litbb/satz2 -/
def abs4Gilt (ausspruch61 : Bool) (eheMonate : Nat) (vierzig unfallVorRechtskraft erwerbsunfaehig waisenrenteKind : Bool) :
    Bool :=
  ausspruch61 && decide (180 ≤ eheMonate) && (vierzig || erwerbsunfaehig || waisenrenteKind) && unfallVorRechtskraft

/-- § 215 Abs 3: die Rente an die geschiedene Person in Cent je Jahr. `unterhaltJahr`: der Anspruch beim Tod (lit a bis c)
    bzw. der durchschnittlich geleistete Unterhalt der letzten höchstens drei Jahre (lit d), als Jahresbetrag;
    `erhoehungJuenger`: der darin enthaltene Teil einer Erhöhung, die weniger als ein Jahr zurückliegt (bei lit a bis c nur
    eine vertraglich oder durch Vergleich übernommene); `abs4`: `abs4Gilt`; `eheMonate` samt Partnerschaft. Gilt Abs 4, sind
    Deckel und Bindung an den Unterhalt weg; ob dann die Rente nach Abs 1 (20 v. H.) oder die erhöhte nach Abs 2 gebührt,
    sagt der Text nicht. Sicher sind 20 v. H. nur, wenn Alter und Minderung nach Abs 2 ausscheiden (`h`), sonst `offen`.
    @key 10008147/p215/abs3/satz1
    @key 10008147/p215/abs3/z1
    @key 10008147/p215/abs3/z2/satz1
    @key 10008147/p215/abs3/s1
    @key 10008147/p215/abs3/z2/lita
    @key 10008147/p215/abs3/z2/litb
    @key 10008147/p215/abs3/z2/litc
    @key 10008147/p215/abs3/z2/litd
    @key 10008147/p215/abs3/s2/satz1
    @key 10008147/p215/abs3/s2/satz2
    @key 10008147/p215/abs3/s2/satz3 -/
def geschiedenenRente (tag : Datum) (todDurchVersicherungsfall : Wertung) (grund : Unterhalt)
    (unterhaltZuLeisten : Bool) (neueEhe abs4 : Bool) (eheMonate bgl unterhaltJahr erhoehungJuenger : Nat)
    (h : Hinterblieben) : Rente :=
  if Datum.lt tag ⟨2013, 8, 1⟩ then .offen
  else
    let grundTraegt := match grund with
      | .urteil | .vergleich | .vertragVorAufloesung => unterhaltZuLeisten
      | .geleistet jahr => jahr && decide (120 ≤ eheMonate)
      | .keiner => false
    if neueEhe || !grundTraegt then .keinAnspruch
    else match todDurchVersicherungsfall with
      | .nein => .keinAnspruch
      | .offen => .offen
      | .ja =>
        if abs4 then
          if hundertsatz tag h = some 20 then .jahresbetrag (bgl * 20 / 100) else .offen
        else .jahresbetrag (min (unterhaltJahr - erhoehungJuenger) (bgl * 20 / 100))

/-! ## § 215a: Abfertigung und Wiederaufleben -/

/-- § 215a Abs 1: die Abfertigung bei Wiederverheiratung in Cent, das 35fache des Monatsbetrags (§ 182a: ein Vierzehntel)
    der Rente nach § 215 Abs 1 (`rentenJahr` = 20 v. H. der Grundlage) bzw. der Rente nach Abs 3; untere und obere Schranke.
    @key 10008147/p215a/abs1 -/
def abfertigung (tag : Datum) (rentenJahr : Nat) : Option (Nat × Nat) :=
  (Bemessung181a.monatsrente tag rentenJahr).map (fun m => (35 * m.1, 35 * m.2))

/-- Wie die neue Ehe endete. -/
inductive Aufloesung where
  | tod
  /-- Scheidung oder Aufhebung; `schuld`: allein oder überwiegend verschuldet von der früher hinterbliebenen Person. -/
  | scheidung (schuld : Wertung)
  /-- Nichtigerklärung; `schuldlos`: die Person ist als schuldlos anzusehen. -/
  | nichtig (schuldlos : Wertung)
  deriving DecidableEq, Repr

/-- § 215a Abs 2: Lebt der Anspruch auf Antrag wieder auf?
    @key 10008147/p215a/abs2/satz1
    @key 10008147/p215a/abs2/lita
    @key 10008147/p215a/abs2/litb -/
def wiederaufleben (tag : Datum) (antrag : Bool) : Aufloesung → Wertung
  | a =>
    if Datum.lt tag ⟨1996, 8, 1⟩ then .offen
    else if !antrag then .nein
    else match a with
      | .tod => .ja
      | .scheidung s => Wertung.nicht s
      | .nichtig s => s

/-- Der Erste des auf `d` folgenden Monats. -/
def naechsterErster (d : Datum) : Datum := Datum.plusMonate ⟨d.jahr, d.monat, 1⟩ 1

/-- § 215a Abs 3: Beginn der wiederaufgelebten Rente: der Monatserste nach dem Antrag, frühestens der Monatserste nach
    Ablauf von zweieinhalb Jahren (30 Monaten) seit dem Erlöschen.
    @key 10008147/p215a/abs3 -/
def beginn (erloschen antrag : Datum) : Datum :=
  let a := naechsterErster antrag
  let b := naechsterErster (Datum.plusMonate erloschen 30)
  if Datum.lt a b then b else a

/-- § 215a Abs 4 Satz 1 und 2: die Anrechnung je Monat in Cent: ein Vierzehntel der jährlichen Unterhaltsleistungen samt den
    angerechneten Einkünften je Monat, soweit sie eine wiederaufgelebte Witwenpension der Pensionsversicherung
    (`pvPension`, je Monat) übersteigen (abgerundet).
    @key 10008147/p215a/abs4/satz1
    @key 10008147/p215a/abs4/satz2 -/
def anrechnung (unterhaltJahr einkuenfteMonat pvPension : Nat) : Nat := unterhaltJahr / 14 + einkuenfteMonat - pvPension

/-- § 215a Abs 4 Satz 4 und 5: statt laufender Unterhaltsleistungen eine Kapitalabfindung: ein Vierzehntel des Jahresertrags
    von 4 v. H. des Kapitals; ist es ohne Vorsatz der hinterbliebenen Person untergegangen, entfällt die Anrechnung.
    @key 10008147/p215a/abs4/satz4
    @key 10008147/p215a/abs4/satz5 -/
def anrechnungKapital (kapital : Nat) (ohneVorsatzUntergegangen : Bool) : Nat :=
  if ohneVorsatzUntergegangen then 0 else kapital * 4 / 100 / 14

/-- § 215a Abs 5: Ab wann wird angerechnet? `bezogenBeiAufleben`: Die Leistungen werden schon beim Wiederaufleben
    bezogen; sonst ab dem Monatsbeginn nach dem Eintritt des Anrechnungsgrundes.
    @key 10008147/p215a/abs5 -/
def anrechnungAb (aufleben grundEintritt : Datum) (bezogenBeiAufleben : Bool) : Datum :=
  if bezogenBeiAufleben then aufleben else naechsterErster grundEintritt

/-! ## § 213: Witwen(Witwer)beihilfe -/

/-- § 213 Abs 1 und 3: einmalige Beihilfe von 40 v. H. der Grundlage, wenn die verstorbene Person Schwerversehrt war und der
    Tod nicht Folge eines Arbeitsunfalls oder einer Berufskrankheit war; § 217 gilt entsprechend (`ausschluss`).
    @key 10008147/p213/abs1
    @key 10008147/p213/abs3 -/
def beihilfe (tag : Datum) (schwerversehrt : Bool) (todDurchVersicherungsfall ausschluss : Wertung) (bgl : Nat) : Rente :=
  if Datum.lt tag ⟨2010, 1, 1⟩ then .offen
  else if !schwerversehrt then .keinAnspruch
  else match Wertung.und (Wertung.nicht todDurchVersicherungsfall) (Wertung.nicht ausschluss) with
    | .ja => .jahresbetrag (bgl * 40 / 100)
    | .nein => .keinAnspruch
    | .offen => .offen

/-! ## § 214: Teilersatz der Bestattungskosten -/

/-- § 214 Abs 1 und 2: der Teilersatz in Cent (untere und obere Rundung): ein Fünfzehntel der Grundlage, mindestens das
    Eineinhalbfache des Richtsatzes für Alleinstehende (§ 293 Abs 1 lit a sublit bb). `none` ohne tödlichen Versicherungsfall.
    @key 10008147/p214/abs1
    @key 10008147/p214/abs2 -/
def teilersatz (tag : Datum) (todDurchVersicherungsfall : Bool) (bgl richtsatz : Nat) : Option (Nat × Nat) :=
  if Datum.lt tag ⟨2010, 1, 1⟩ then none
  else if !todDurchVersicherungsfall then none
  else some (max (bgl / 15) (richtsatz * 3 / 2), max ((bgl + 14) / 15) ((richtsatz * 3 + 1) / 2))

/-- Die Angehörigen des § 214 Abs 4 in der Reihenfolge des Textes. -/
inductive Angehoeriger where
  | partner | leiblichesKind | wahlkind | stiefkind | elternteil | geschwister
  deriving DecidableEq, Repr

/-- Der erste nach der Reihenfolge, der mit der verstorbenen Person in häuslicher Gemeinschaft lebte. -/
def ersterImHaushalt (haushalt : List Angehoeriger) : Option Angehoeriger :=
  [.partner, .leiblichesKind, .wahlkind, .stiefkind, .elternteil, .geschwister].find? (fun a => a ∈ haushalt)

/-- Wer den Teilersatz bekommt. -/
inductive Empfaenger where
  | zahler
  | angehoeriger (a : Angehoeriger)
  | traeger
  deriving DecidableEq, Repr

/-- § 214 Abs 3 Satz 1 und Abs 4: Wer den Betrag bekommt. `fremderVerpflichtet`: Die Kosten hat auf Grund gesetzlicher,
    satzungsmäßiger oder vertraglicher Pflicht jemand bezahlt, der nicht zu den Angehörigen zählt; dann geht der Teilersatz
    zur Gänze an die Angehörigen im Haushalt. Lebte keiner von ihnen mit der verstorbenen Person in häuslicher Gemeinschaft,
    greift Abs 4 nicht; es bleibt die Grundregel des Abs 3 Satz 1: an den, der die Kosten getragen hat.
    @key 10008147/p214/abs3/satz1
    @key 10008147/p214/abs4 -/
def empfaenger (fremderVerpflichtet : Bool) (haushalt : List Angehoeriger) : Empfaenger :=
  if fremderVerpflichtet then
    match ersterImHaushalt haushalt with
    | some a => .angehoeriger a
    | none => .zahler
  else .zahler

/-- § 214 Abs 3 Satz 2 und 3: an den Zahler höchstens die getragenen Kosten; der Überschuss geht an die Angehörigen im
    Haushalt in der Reihenfolge, sonst an den Träger.
    @key 10008147/p214/abs3/satz2
    @key 10008147/p214/abs3/satz3 -/
def ueberschuss (betrag kosten : Nat) (haushalt : List Angehoeriger) : Nat × Nat × Empfaenger :=
  let zahler := min betrag kosten
  (zahler, betrag - zahler,
    match ersterImHaushalt haushalt with
    | some a => .angehoeriger a
    | none => .traeger)

/-- Ergebnis einer Befugnis. -/
inductive Befugnis where
  | kann
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 214 Abs 5: Beim Tod durch Arbeitsunfall oder Berufskrankheit kann der Träger einen Zuschuss zur Überführung oder die
    vollen Kosten übernehmen (Ermessen).
    @key 10008147/p214/abs5 -/
def ueberfuehrung (todDurchVersicherungsfall : Wertung) : Befugnis :=
  match todDurchVersicherungsfall with
  | .ja => .kann
  | .nein => .ausgeschlossen
  | .offen => .offen

/-! ## Sätze -/

/-- Eine Witwe, geboren am 1. Juni 1970, erwerbsfähig (Beispiel). -/
def witwe : Hinterblieben := ⟨.frau, ⟨1970, 6, 1⟩, .nein, ⟨2020, 1, 1⟩⟩

/-- § 215 Abs 2: 20 v. H. vor dem 60. Geburtstag, offen am Vortag, 40 ab dem Geburtstag; Mann erst ab 65; Minderung erst nach
    drei Monaten. -/
theorem asvg_215_hoehe :
    hundertsatz ⟨2030, 5, 30⟩ witwe = some 20 ∧ hundertsatz ⟨2030, 5, 31⟩ witwe = none ∧
    hundertsatz ⟨2030, 6, 1⟩ witwe = some 40 ∧
    hundertsatz ⟨2030, 6, 1⟩ { witwe with person := .mann } = some 20 ∧
    hundertsatz ⟨2035, 6, 1⟩ { witwe with person := .mann } = some 40 ∧
    hundertsatz ⟨2026, 4, 1⟩ { witwe with halbeErwerbsfaehigkeit := .ja, seit := ⟨2026, 1, 1⟩ } = some 20 ∧
    hundertsatz ⟨2026, 4, 2⟩ { witwe with halbeErwerbsfaehigkeit := .ja, seit := ⟨2026, 1, 1⟩ } = some 40 ∧
    hundertsatz ⟨2026, 4, 2⟩ { witwe with halbeErwerbsfaehigkeit := .offen, seit := ⟨2026, 1, 1⟩ } = none ∧
    hundertsatz ⟨2013, 7, 31⟩ witwe = none := by decide

/-- § 215 Abs 1: Rente, keine mit Wiederverheiratung oder wenn der Tod nicht Unfallfolge ist oder § 217 ausschließt. -/
theorem asvg_215_rente :
    rente ⟨2026, 1, 1⟩ .ja .nein false 3600000 witwe = .jahresbetrag 720000 ∧
    rente ⟨2031, 1, 1⟩ .ja .nein false 3600000 witwe = .jahresbetrag 1440000 ∧
    rente ⟨2026, 1, 1⟩ .ja .nein true 3600000 witwe = .keinAnspruch ∧
    rente ⟨2026, 1, 1⟩ .nein .nein false 3600000 witwe = .keinAnspruch ∧
    rente ⟨2026, 1, 1⟩ .ja .ja false 3600000 witwe = .keinAnspruch ∧
    rente ⟨2026, 1, 1⟩ .ja .offen false 3600000 witwe = .offen ∧
    rente ⟨2030, 5, 31⟩ .ja .nein false 3600000 witwe = .offen := by decide

/-- § 217: Heirat nach dem Unfall und Tod im ersten Ehejahr schließt aus, außer bei Kind oder Schwangerschaft der Witwe. -/
theorem asvg_217_ausschluss :
    let v : Datum := ⟨2025, 1, 1⟩
    let e : Datum := ⟨2025, 6, 1⟩
    let s : Datum := ⟨2026, 9, 1⟩
    ausgeschlossen217 s v e ⟨2026, 5, 31⟩ .frau false false = .ja ∧
    ausgeschlossen217 s v e ⟨2026, 6, 1⟩ .frau false false = .offen ∧
    ausgeschlossen217 s v e ⟨2026, 6, 2⟩ .frau false false = .nein ∧
    ausgeschlossen217 s v e ⟨2025, 7, 1⟩ .frau true false = .nein ∧
    ausgeschlossen217 s v e ⟨2025, 7, 1⟩ .frau false true = .nein ∧
    ausgeschlossen217 s v e ⟨2025, 7, 1⟩ .mann false true = .ja ∧
    ausgeschlossen217 s v ⟨2024, 12, 31⟩ ⟨2025, 7, 1⟩ .frau false false = .nein ∧
    ausgeschlossen217 s v v ⟨2025, 7, 1⟩ .frau false false = .offen ∧
    ausgeschlossen217 ⟨2024, 7, 19⟩ v e ⟨2025, 7, 1⟩ .frau false false = .offen := by decide

/-- § 215 Abs 3: Unterhalt laut Urteil, gedeckelt mit 20 v. H.; lit d braucht zehn Jahre Ehe und ein Jahr Leistung; neue Ehe
    schließt aus; nach Abs 4 ohne Deckel die Rente nach Abs 1. -/
theorem asvg_215_geschieden :
    let t : Datum := ⟨2026, 1, 1⟩
    geschiedenenRente t .ja .urteil true false false 96 3600000 500000 0 witwe = .jahresbetrag 500000 ∧
    geschiedenenRente t .ja .urteil true false false 96 3600000 900000 0 witwe = .jahresbetrag 720000 ∧
    geschiedenenRente t .ja .vergleich true false false 96 3600000 500000 100000 witwe = .jahresbetrag 400000 ∧
    geschiedenenRente t .ja .urteil false false false 96 3600000 500000 0 witwe = .keinAnspruch ∧
    geschiedenenRente t .ja .vertragVorAufloesung true true false 96 3600000 500000 0 witwe = .keinAnspruch ∧
    geschiedenenRente t .ja (.geleistet true) false false false 120 3600000 500000 0 witwe = .jahresbetrag 500000 ∧
    geschiedenenRente t .ja (.geleistet true) false false false 119 3600000 500000 0 witwe = .keinAnspruch ∧
    geschiedenenRente t .ja (.geleistet false) false false false 200 3600000 500000 0 witwe = .keinAnspruch ∧
    geschiedenenRente t .ja .keiner true false false 200 3600000 500000 0 witwe = .keinAnspruch ∧
    geschiedenenRente t .ja .urteil true false true 200 3600000 100 0 witwe = .jahresbetrag 720000 ∧
    geschiedenenRente t .nein .urteil true false false 96 3600000 500000 0 witwe = .keinAnspruch ∧
    geschiedenenRente t .offen .urteil true false false 96 3600000 500000 0 witwe = .offen ∧
    geschiedenenRente ⟨2013, 7, 31⟩ .ja .urteil true false false 96 3600000 500000 0 witwe = .offen ∧
    geschiedenenRente ⟨2031, 1, 1⟩ .ja .urteil true false true 200 3600000 100 0 witwe = .offen ∧
    geschiedenenRente t .ja .urteil true false true 200 3600000 100 0 { witwe with halbeErwerbsfaehigkeit := .offen } = .offen ∧
    geschiedenenRente t .ja .urteil true false true 200 3600000 100 0 { witwe with halbeErwerbsfaehigkeit := .ja } = .offen ∧
    geschiedenenRente ⟨2031, 1, 1⟩ .ja .urteil true false false 200 3600000 500000 0 witwe = .jahresbetrag 500000 ∧
    gemeinsameMonate 100 20 = 120 := by decide

/-- § 215 Abs 4: Ausspruch, 15 Jahre, 40 Jahre (ersetzbar durch Erwerbsunfähigkeit oder Waisenkind) und der schon
    eingetretene Unfall müssen zusammentreffen. -/
theorem asvg_215_abs4 :
    abs4Gilt true 180 true true false false = true ∧ abs4Gilt false 180 true true false false = false ∧
    abs4Gilt true 179 true true false false = false ∧ abs4Gilt true 180 false true false false = false ∧
    abs4Gilt true 180 false true true false = true ∧ abs4Gilt true 180 false true false true = true ∧
    abs4Gilt true 180 true false true true = false := by decide

/-- § 215a Abs 1: 35 Monatsbeträge aus der Rente nach Abs 1. -/
theorem asvg_215a_abfertigung :
    abfertigung ⟨2026, 1, 1⟩ 720000 = some (1799980, 1800015) ∧
    abfertigung ⟨2026, 1, 1⟩ 1400000 = some (3500000, 3500000) ∧ abfertigung ⟨1981, 5, 31⟩ 100 = none := by decide

/-- § 215a Abs 2 bis 5: Wiederaufleben, Beginn (frühestens nach 30 Monaten), Anrechnung. -/
theorem asvg_215a_wiederaufleben :
    wiederaufleben ⟨2026, 1, 1⟩ true .tod = .ja ∧ wiederaufleben ⟨2026, 1, 1⟩ false .tod = .nein ∧
    wiederaufleben ⟨2026, 1, 1⟩ true (.scheidung .nein) = .ja ∧ wiederaufleben ⟨2026, 1, 1⟩ true (.scheidung .ja) = .nein ∧
    wiederaufleben ⟨2026, 1, 1⟩ true (.scheidung .offen) = .offen ∧
    wiederaufleben ⟨2026, 1, 1⟩ true (.nichtig .ja) = .ja ∧ wiederaufleben ⟨2026, 1, 1⟩ true (.nichtig .nein) = .nein ∧
    wiederaufleben ⟨1996, 7, 31⟩ true .tod = .offen ∧
    beginn ⟨2024, 1, 10⟩ ⟨2025, 3, 5⟩ = ⟨2026, 8, 1⟩ ∧ beginn ⟨2020, 1, 10⟩ ⟨2026, 3, 5⟩ = ⟨2026, 4, 1⟩ ∧
    anrechnung 1400000 20000 50000 = 70000 ∧ anrechnung 1400000 0 200000 = 0 ∧
    anrechnungKapital 35000000 false = 100000 ∧ anrechnungKapital 35000000 true = 0 ∧
    anrechnungAb ⟨2026, 4, 1⟩ ⟨2026, 7, 15⟩ true = ⟨2026, 4, 1⟩ ∧
    anrechnungAb ⟨2026, 4, 1⟩ ⟨2026, 7, 15⟩ false = ⟨2026, 8, 1⟩ := by decide

/-- § 213: 40 v. H. nur für Hinterbliebene Schwerversehrter, deren Tod nicht Unfallfolge war. -/
theorem asvg_213_beihilfe :
    beihilfe ⟨2026, 1, 1⟩ true .nein .nein 3600000 = .jahresbetrag 1440000 ∧
    beihilfe ⟨2026, 1, 1⟩ false .nein .nein 3600000 = .keinAnspruch ∧
    beihilfe ⟨2026, 1, 1⟩ true .ja .nein 3600000 = .keinAnspruch ∧
    beihilfe ⟨2026, 1, 1⟩ true .nein .ja 3600000 = .keinAnspruch ∧
    beihilfe ⟨2026, 1, 1⟩ true .offen .nein 3600000 = .offen ∧
    beihilfe ⟨2009, 12, 31⟩ true .nein .nein 3600000 = .offen := by decide

/-- § 214 Abs 2: Ein Fünfzehntel, mindestens das Eineinhalbfache des Richtsatzes (2026: 1 308,39 Euro, also gerundet 1 962,58 oder
    1 962,59 Euro). -/
theorem asvg_214_teilersatz :
    teilersatz ⟨2026, 1, 1⟩ true 1500000 130839 = some (196258, 196259) ∧
    teilersatz ⟨2026, 1, 1⟩ true 4500000 130839 = some (300000, 300000) ∧
    teilersatz ⟨2026, 1, 1⟩ false 4500000 130839 = none ∧ teilersatz ⟨2009, 12, 31⟩ true 4500000 130839 = none := by
  decide

/-- § 214 Abs 3 bis 5: Wer das Geld bekommt und wohin der Überschuss geht. -/
theorem asvg_214_empfaenger :
    empfaenger false [.partner] = .zahler ∧ empfaenger true [.geschwister, .stiefkind] = .angehoeriger .stiefkind ∧
    empfaenger true [.geschwister, .partner] = .angehoeriger .partner ∧ empfaenger true [] = .zahler ∧
    ueberschuss 300000 250000 [.elternteil] = (250000, 50000, .angehoeriger .elternteil) ∧
    ueberschuss 300000 400000 [] = (300000, 0, .traeger) ∧
    ueberfuehrung .ja = .kann ∧ ueberfuehrung .nein = .ausgeschlossen ∧ ueberfuehrung .offen = .offen := by decide

/-- Die ersten gerechneten Tage der §§ 213 bis 217. -/
theorem asvg_214_stichtage :
    ausgeschlossen217 ⟨2024, 7, 20⟩ ⟨2020, 1, 1⟩ ⟨2021, 1, 1⟩ ⟨2021, 6, 1⟩ .frau false false = .ja ∧
    hundertsatz ⟨2013, 8, 1⟩ witwe = some 20 ∧
    geschiedenenRente ⟨2013, 8, 1⟩ .ja .urteil true false false 0 3000000 100000 0 witwe = .jahresbetrag 100000 ∧
    wiederaufleben ⟨1996, 8, 1⟩ true .tod = .ja ∧
    beihilfe ⟨2010, 1, 1⟩ true .nein .nein 3000000 = .jahresbetrag 1200000 ∧
    teilersatz ⟨2010, 1, 1⟩ true 3000000 130839 = some (200000, 200000) := by decide

/-- § 214 Abs 2: Rundung auf Cent nach unten und oben; die Geschwister stehen als Letzte in der Reihenfolge; vor dem 65.
    Geburtstag bleibt der Witwer bei 20 v. H. -/
theorem asvg_214_rundung :
    teilersatz ⟨2026, 1, 1⟩ true 3000001 100000 = some (200000, 200001) ∧
    teilersatz ⟨2026, 1, 1⟩ true 0 130840 = some (196260, 196260) ∧
    ersterImHaushalt [.geschwister] = some .geschwister ∧
    hundertsatz ⟨2034, 8, 1⟩ { witwe with person := .mann } = some 20 := by decide

end AustrianLawLean.ASVG.HinterbliebeneUnfall214
