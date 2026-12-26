import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NRWO.Mandatsverteilung

/-!
# Arbeitnehmervertreter im Aufsichtsrat (§ 110 ArbVG)

Fassung: RIS. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 110 (`NOR40277166`, gilt für Entsendungen nach dem
31. Dezember 2026) und die Vorfassung bis 29. Juni 2026: § 110 (`NOR40194129`) (historisch, gilt nach § 272 Abs 42 ArbVG
noch für Entsendungen bis 31. Dezember 2026). Nach § 272 Abs 42 ArbVG (Übergangsbestimmungen) sind § 110 Abs 2a bis 2e, 6 und 6b in der Fassung BGBl. I Nr. 25/2026 seit 30. Juni 2026 in Kraft und auf Entsendungen nach dem 31. Dezember 2026 anzuwenden. Abruf 26. Dezember 2026.

Zitate:
* **§ 110 Abs 1 Satz 1 ArbVG:** „In Unternehmen, die in der Rechtsform einer Aktiengesellschaft geführt werden, entsendet der Zentralbetriebsrat oder, sofern nur ein Betrieb besteht, der Betriebsrat aus dem Kreise der Betriebsratsmitglieder, denen das aktive Wahlrecht zum Betriebsrat zusteht, für je zwei nach dem Aktiengesetz 1965, BGBl. Nr. 98/1965, oder der Satzung zu bestellende Aufsichtsratsmitglieder einen Arbeitnehmervertreter in den Aufsichtsrat.“
* **§ 110 Abs 1 Satz 2 ArbVG:** „Ist die Zahl der nach dem Aktiengesetz 1965 oder der Satzung zu bestellenden Aufsichtsratsmitglieder eine ungerade, ist ein weiterer Arbeitnehmervertreter zu entsenden.“
* **§ 110 Abs 2 Satz 1 ArbVG:** „Die Mitglieder des Zentralbetriebsrates (Betriebsrates), die auf dem Vorschlag einer wahlwerbenden Gruppe gewählt wurden, haben das Recht, durch Mehrheitsbeschluß Arbeitnehmervertreter für die Entsendung in den Aufsichtsrat zu nominieren, sowie ihre Abberufung zu verlangen.“
* **§ 110 Abs 2 Satz 2 ArbVG:** „Dieses Recht steht für so viele Arbeitnehmervertreter zu, wie es dem Verhältnis der Zahl der vorschlagsberechtigten Personen zur Gesamtzahl der Mitglieder des Zentralbetriebsrates (Betriebsrates) entspricht.“
* **§ 110 Abs 2 Satz 6 ArbVG:** „Soweit vom Vorschlagsrecht nicht innerhalb von drei Monaten Gebrauch gemacht wird, entsendet der Zentralbetriebsrat (Betriebsrat) die restlichen Arbeitnehmervertreter durch Mehrheitsbeschluß in den Aufsichtsrat.“
* **§ 110 Abs 2a Satz 1 ArbVG:** „In börsennotierten Unternehmen gilt Abs. 1 mit der Maßgabe, dass mindestens 40 Prozent der in den Aufsichtsrat zu entsendenden Arbeitnehmervertreter Arbeitnehmerinnen bzw. Arbeitnehmer sein müssen.“
* **§ 110 Abs 2a Satz 2 ArbVG:** „Die genaue Anzahl der Aufsichtsratsmitglieder, bei der diese Zielvorgabe als erfüllt gilt, entspricht der Anzahl, die dem Anteil von 40 Prozent am nächsten kommt, 49 Prozent aber nicht überschreitet.“
* **§ 110 Abs 2a Satz 3 ArbVG:** „Die Entsendung der Arbeitnehmervertreter hat aus dem Kreis der Betriebsratsmitglieder zu erfolgen. Abs. 2b In börsenotierten Unternehmen sowie in Unternehmen, in denen dauernd mehr als 1 000 Arbeitnehmer beschäftigt sind, gilt Abs. 1 mit der Maßgabe, dass unter den in den Aufsichtsrat entsandten Arbeitnehmervertretern jedes der beiden Geschlechter im Ausmaß von mindestens 30 Prozent vertreten sein muss, sofern mindestens drei Arbeitnehmervertreter in den Aufsichtsrat zu entsenden sind und die Belegschaft zu mindestens 20 Prozent aus Arbeitnehmerinnen bzw. Arbeitnehmern besteht.“
* **§ 110 Abs 2a Satz 5 ArbVG:** „Wenn die wahlwerbenden Gruppen von ihrem Vorschlagsrecht nicht in dieser Weise Gebrauch machen, bleiben jene Sitze, die zunächst zu besetzen sind und aus denen die Nichterreichung des Mindestanteils von 30 Prozent Arbeitnehmerinnen bzw. Arbeitnehmern im Aufsichtsrat folgt, bis zur Erstattung eines gesetzmäßigen Vorschlages unbesetzt; es sei denn, der Mindestanteil ist gemäß § 86 Abs. 9 AktG erfüllt (Gesamtbetrachtung).“
* **§ 110 Abs 3 Satz 4 ArbVG:** „Ein Beschluß des Aufsichtsrates über die Bestellung und Abberufung von Mitgliedern des Vorstandes bedarf, abgesehen von den allgemeinen Beschlußerfordernissen des Aktiengesetzes, zu seiner Wirksamkeit der Zustimmung der Mehrheit der nach dem Aktiengesetz 1965 oder der Satzung bestellten Mitglieder.“
* **§ 110 Abs 3 Satz 5 ArbVG:** „Das gleiche gilt für die Wahl des Aufsichtsratsvorsitzenden und seines ersten Stellvertreters.“
* **§ 110 Abs 3 Satz 7 ArbVG:** „Ihre Mitgliedschaft endet mit der Mitgliedschaft zum Betriebsrat oder mit der Abberufung durch die entsendende Stelle.“
* **§ 110 Abs 4 Satz 1 ArbVG:** „Die Arbeitnehmervertreter im Aufsichtsrat haben das Recht, für Ausschüsse des Aufsichtsrates Mitglieder mit Sitz und Stimme nach dem in Abs. 1 festgelegten Verhältnis namhaft zu machen.“
* **§ 110 Abs 4 Satz 2 ArbVG:** „Dies gilt nicht für Ausschüsse, die die Beziehungen zwischen der Gesellschaft und Mitgliedern des Vorstandes behandeln.“
* **§ 110 Abs 5 Z 4 ArbVG:** „Genossenschaften, die dauernd mindestens 40 Arbeitnehmer beschäftigen, sowie“
* **§ 110 Abs 6 Schlussteil Satz 1 ArbVG:** „einheitlich leitet (§ 15 Abs. 1 Aktiengesetz 1965) oder auf Grund einer unmittelbaren Beteiligung von mehr als 50 Prozent beherrscht, nehmen der Zentralbetriebsrat (Betriebsrat) des herrschenden Unternehmens und die Gesamtheit der Mitglieder aller in den beherrschten Unternehmen (Z 1 bis 4) bestellten Betriebsräte teil, sofern das herrschende Unternehmen höchstens halb so viele Arbeitnehmer beschäftigt als alle beherrschten Unternehmen zusammen.“
* **§ 110 Abs 6 Schlussteil Satz 2 ArbVG:** „Der Zentralbetriebsrat (Betriebsrat) des herrschenden Unternehmens entsendet unter sinngemäßer Anwendung der Abs. 2a bis 2e so viele Arbeitnehmervertreter, als dem Verhältnis der Zahl der im herrschenden Unternehmen beschäftigten Arbeitnehmer zur Zahl der in den beherrschten Unternehmen beschäftigten Arbeitnehmer entspricht, mindestens jedoch einen Arbeitnehmervertreter.“
* **§ 110 Abs 6 Schlussteil Satz 3 ArbVG:** „Dieses Recht des Zentralbetriebsrates (Betriebsrates) des herrschenden Unternehmens, unabhängig vom Verhältnis der Zahl der im herrschenden Unternehmen beschäftigten Arbeitnehmer zur Zahl der in den beherrschten Unternehmen beschäftigten Arbeitnehmer einen Arbeitnehmervertreter zu entsenden, entfällt, wenn sich die Tätigkeit des herrschenden Unternehmens auf die Verwaltung von Unternehmensanteilen der beherrschten Unternehmen beschränkt.“
* **§ 110 Abs 6 Schlussteil Satz 5 ArbVG:** „Dieser Absatz gilt nicht für Banken (§ 1 Bankwesengesetz, BGBl. Nr. 532/1993) und Versicherungsunternehmungen.“
* **§ 110 Abs 6a Satz 1 ArbVG:** „Abs. 6 gilt auch für herrschende Unternehmen, in denen kein Betriebsrat zu errichten ist, wenn deren Tätigkeit sich nicht nur auf die Verwaltung von Unternehmensanteilen der beherrschten Unternehmen beschränkt.“
* **§ 110 Abs 6b Satz 1 ArbVG:** „Ist in einem Konzern im Sinne der Abs. 6 und 6a eine Konzernvertretung (§ 88a) errichtet, so hat diese die Arbeitnehmervertreter in den Aufsichtsrat des herrschenden Unternehmens zu entsenden.“
* **§ 110 Abs 6b Satz 2 ArbVG:** „Die aus dem Zentralbetriebsrat (Betriebsrat) des herrschenden Unternehmens stammenden Konzernvertretungsmitglieder haben das Recht, so viele Arbeitnehmervertreter vorzuschlagen, wie dem Verhältnis der Zahl der im herrschenden Unternehmen beschäftigten Arbeitnehmer zur Zahl der in den beherrschten Unternehmen beschäftigten Arbeitnehmer entspricht, mindestens jedoch einen Arbeitnehmervertreter. Abs. 6 dritter Satz ist sinngemäß anzuwenden.“
* **§ 110 Abs 2a ArbVG, Fassung bis 29. Juni 2026:** „In börsenotierten Unternehmen sowie in Unternehmen, in denen dauernd mehr als 1 000 Arbeitnehmer beschäftigt sind, gilt Abs. 1 mit der Maßgabe, dass unter den in den Aufsichtsrat entsandten Arbeitnehmervertretern jedes der beiden Geschlechter im Ausmaß von mindestens 30 Prozent vertreten sein muss, sofern mindestens drei Arbeitnehmervertreter in den Aufsichtsrat zu entsenden sind und die Belegschaft zu mindestens 20 Prozent aus Arbeitnehmerinnen bzw. Arbeitnehmern besteht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (Justiz, Abfrage `ArbVG §110`); Rechtssätze zu anderen Sachverhalten (Abschlussprüfer, Fonds) nicht
übernommen.

* **RS0121278** (`ECLI:AT:OGH0002:2006:RS0121278`, 9ObA130/05s; 2006-09-27): »Wird für eine GmbH ohne gesetzliche Verpflichtung ein Aufsichtsrat bestellt, sind dennoch die zwingenden gesetzlichen Bestimmungen zu beachten, zu denen auch § 110 ArbVG über die Entsendung von Arbeitnehmervertretern zählt.« Trägt `rechtsformErfasst` (die GmbH mit Aufsichtsrat gleich welchen Grundes).
* **RS0102111** (`ECLI:AT:OGH0002:1996:RS0102111`, 2Ob556/95; 1996-05-30): »Ein in der Satzung - und gleichlautend in der Geschäftsordnung des Aufsichtsrates - vorgesehenes Dirimierungsrecht "bei Stimmengleichheit entscheidet die Stimme des Leiters der Sitzung" bewirkt auch bei der Feststellung des Zustimmungsgrades der Aktionärsvertreter im Sinne des § 110 Abs 3 Satz 4 ArbVG die Mehrheit« Trägt den Fall mit Stichentscheid in `kapitalMehrheit`.

## Spannungen

### Zwei Geschlechterquoten für börsennotierte Unternehmen
**Art:** Widerspruch zwischen Absätzen
§ 110 Abs 2a verlangt für börsennotierte Unternehmen 40 Prozent, der folgende Abs 2b nennt weiterhin börsennotierte Unternehmen
und solche mit dauernd mehr als 1 000 Arbeitnehmern mit 30 Prozent. Der RIS-Vermerk sagt, die vorgesehene Änderung des Abs 2b
auf nicht börsennotierte Unternehmen konnte nicht durchgeführt werden. Gerechnet werden beide Schwellen nebeneinander (die
strengere gilt, Lesart `quoteMindest`).

### Wortlaut der 40-Prozent-Vorgabe
**Art:** unklarer Wortlaut
Abs 2a Satz 1 verlangt, dass mindestens 40 Prozent der Arbeitnehmervertreter ‚Arbeitnehmerinnen bzw. Arbeitnehmer‘ sein müssen; das
trifft wörtlich auf alle zu. Das Modell liest ‚jedes der beiden Geschlechter zumindest 40 Prozent‘ (wie Abs 2b es ausdrückt).

## Befunde

* **Zahl der Vertreter (`arbvg_entsendung_zahl`):** Je zwei Kapitalvertreter ein Arbeitnehmervertreter, bei ungerader Zahl einer mehr.
* **Konzernschwelle (`arbvg_konzern_teilnahme_grenzen`):** Die Teilnahme am Konzernaufsichtsrat setzt voraus, dass das herrschende
  Unternehmen höchstens halb so viele Beschäftigte hat wie die beherrschten zusammen.

**Annahmen:** Das Verhältnis, nach dem Nominierungsrechte und Sitze auf Gruppen verteilt werden, nennt § 110 nicht als
Rundungsverfahren; hier nach d’Hondt (Lesart). Die Verteilung zwischen herrschendem Unternehmen und beherrschten nach Abs 6 wird
als d’Hondt-Verteilung der Arbeitnehmerzahlen mit dem Mindestsitz gerechnet (Lesart; das Verhältnis ‚zur Zahl‘ ließe sich auch als
Anteil h zu c lesen). ‚Dauernd‘ ist Eingabe.

## Nicht modelliert

* @nicht-modelliert p110/abs2/satz3: Listenkoppelung ist zulässig; Erlaubnis.
* @nicht-modelliert p110/abs2/satz4: angemessene Vertretung der Arbeiter und Angestellten ‚soll‘ bedacht werden; Ordnungsgebot.
* @nicht-modelliert p110/abs2/satz5: Bindung an die Nominierungsvorschläge; in `nominierungsRecht` mitgedacht, ohne Rechenfolge.
* @nicht-modelliert p110/abs2a/satz6: Nachnominierung jederzeit, Rundung und einvernehmliches Verfahren; die Rundung rechnet `quoteAlt`, die Nachnominierung ist Erlaubnis, das Verfahren des Abs 2e Organisation.
* @nicht-modelliert p110/abs3/satz1: Ehrenamt und Barauslagenersatz; keine Rechenregel.
* @nicht-modelliert p110/abs3/satz2: Ausschluss von Bestimmungen des Aktiengesetzes für die Arbeitnehmervertreter; Verweisung.
* @nicht-modelliert p110/abs3/satz3: Berichtsverlangen zweier Arbeitnehmervertreter; Minderheitsrecht ohne Voraussetzung.
* @nicht-modelliert p110/abs3/satz6: gleiche Rechte und Pflichten; Gleichstellung ohne Rechenfolge.
* @nicht-modelliert p110/abs3/satz8: Abberufung und Neuentsendung bei Änderung der Mitgliederzahl; die Zahl rechnet `anzahlVertreter`.
* @nicht-modelliert p110/abs5/satz1: Einleitungssatz zur Aufzählung der Rechtsformen.
* @nicht-modelliert p110/abs5/z1: GmbH; in `rechtsformErfasst`.
* @nicht-modelliert p110/abs5/z2: Versicherungsverein auf Gegenseitigkeit; in `rechtsformErfasst`.
* @nicht-modelliert p110/abs5/z3: Österreichische Postsparkasse; in `rechtsformErfasst` (Institution nicht mehr unter diesem Namen, Rechtsstand des Wortlauts).
* @nicht-modelliert p110/abs5/z5: Sparkassen; in `rechtsformErfasst`.
* @nicht-modelliert p110/abs6/satz1: Einleitung zur Konzernentsendung; die Voraussetzungen rechnet `konzernTeilnahme`.
* @nicht-modelliert p110/abs6/z1: Aktiengesellschaften als Beteiligte; in der Eingabe `beherrschtErfasst`.
* @nicht-modelliert p110/abs6/z2: aufsichtsratspflichtige GmbH; in `beherrschtErfasst`.
* @nicht-modelliert p110/abs6/z3: GmbH nach § 29 Abs 2 Z 1 GmbHG; in `beherrschtErfasst`.
* @nicht-modelliert p110/abs6/z4: aufsichtsratspflichtige Genossenschaften; in `beherrschtErfasst`.
* @nicht-modelliert p110/abs6/z5: Europäische Gesellschaften; in `beherrschtErfasst`.
* @nicht-modelliert p110/abs6/z6: Europäische Genossenschaften; in `beherrschtErfasst`.
* @nicht-modelliert p110/abs6/s1/satz4: Wahlverfahren der übrigen Vertreter durch die Betriebsräte der Töchter (Verweise auf das Wahlrecht).
* @nicht-modelliert p110/abs6a/satz2: Wahl durch die Betriebsräte der Töchter nach Abs 6; Verweisung.
* @nicht-modelliert p110/abs6b/satz3: Vorschlag der übrigen Vertreter durch die Konzernvertretungsmitglieder der Töchter.
* @nicht-modelliert p110/abs6b/satz4: Abs 2 bis 2e gelten sinngemäß innerhalb der Gruppen; Verweisung.
* @nicht-modelliert p110/abs7/satz1: GmbH & Co KG: Wahl durch alle Betriebsräte beider Gesellschaften; Wahlverfahren.
* @nicht-modelliert p110/abs7/satz2: Verweis auf Wahlvorschriften.
* @nicht-modelliert p110/abs8/satz1: ORF-Stiftungsrat richtet sich nach dem ORF-Gesetz.
* @nicht-modelliert p110/abs8/satz2: RIS-Vermerk zur nicht durchgeführten Änderung; siehe Spannungen.
* @nicht-modelliert p110/abs8/satz3: RIS-Vermerk, Fortsetzung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 110 ArbVG, OGH RS0121278, RS0102111 | `arbvg_entsendung_zahl`, `arbvg_quote_neu_beispiele`, `arbvg_konzern_teilnahme_grenzen`, `arbvg_vorstand_doppelte_mehrheit`

namespace AustrianLawLean.ArbVG.Aufsichtsratsentsendung110

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.NRWO.Mandatsverteilung (dhondtListe)

/-- Rechtsformen, um die es geht. -/
inductive Rechtsform where
  /-- Aktiengesellschaft. -/
  | ag
  /-- Gesellschaft mit beschränkter Haftung. -/
  | gmbh
  /-- Versicherungsverein auf Gegenseitigkeit. -/
  | vvag
  /-- Österreichische Postsparkasse. -/
  | postsparkasse
  /-- Genossenschaft mit dieser Zahl dauernd Beschäftigter. -/
  | genossenschaft (dauerndBeschaeftigte : Nat)
  /-- Sparkasse nach dem Sparkassengesetz. -/
  | sparkasse
  /-- Sonstige. -/
  | sonstige

/-- **§ 110 Abs 1 und 5:** Gilt die Vertretung im Aufsichtsrat? AG, GmbH (auch mit freiwilligem Aufsichtsrat, RS0121278),
    VVaG, Postsparkasse, Genossenschaften mit mindestens 40 dauernd Beschäftigten und Sparkassen.
    @key 10008329/p110/abs5/z4 -/
def rechtsformErfasst : Rechtsform → Bool
  | .ag | .gmbh | .vvag | .postsparkasse | .sparkasse => true
  | .genossenschaft n => 40 ≤ n
  | .sonstige => false

/-- Wer entsendet (§ 110 Abs 1 Satz 1). -/
inductive Entsender where
  /-- Zentralbetriebsrat. -/
  | zentralbetriebsrat
  /-- Betriebsrat, wenn nur ein Betrieb besteht. -/
  | betriebsrat

/-- **§ 110 Abs 1 Satz 1:** entsendendes Organ.
    @key 10008329/p110/abs1/satz1 -/
def entsendendesOrgan (nurEinBetrieb : Bool) : Entsender := if nurEinBetrieb then .betriebsrat else .zentralbetriebsrat

/-- **§ 110 Abs 1:** Zahl der Arbeitnehmervertreter: je zwei Kapitalvertreter einer, bei ungerader Zahl ein weiterer.
    @key 10008329/p110/abs1/satz2 -/
def anzahlVertreter (kapitalvertreter : Nat) : Nat := kapitalvertreter / 2 + kapitalvertreter % 2

/-- **§ 110 Abs 2:** Nominierungsrecht der wahlwerbenden Gruppen im Verhältnis ihrer Mitgliederzahl im entsendenden Organ
    (`mitglieder i`) nach d’Hondt (Lesart).
    @key 10008329/p110/abs2/satz1
    @key 10008329/p110/abs2/satz2 -/
def nominierungsRecht (gruppen vertreter : Nat) (mitglieder : Nat → Nat) : List Nat :=
  dhondtListe gruppen vertreter mitglieder

/-- **§ 110 Abs 2 Satz 6:** Nach drei Monaten ohne Vorschlag entsendet das Organ selbst durch Mehrheitsbeschluss.
    @key 10008329/p110/abs2/satz6 -/
def organEntsendetSelbst (vorschlagErstattet fristAbgelaufen : Bool) : Bool := !vorschlagErstattet && fristAbgelaufen

/-! ## Geschlechterquote -/

/-- Lage des Unternehmens für die Quote. -/
structure Unternehmen where
  /-- Börsennotiert. -/
  boersennotiert : Bool
  /-- Dauernd beschäftigte Arbeitnehmer. -/
  beschaeftigte : Nat
  /-- Kleinerer Anteil der Geschlechter an der Belegschaft in Prozent. -/
  minderheitProzent : Nat

/-- Frauen und Männer: Rundung auf volle Personen, ab Dezimalstelle fünf aufwärts (30 Prozent von `n`). -/
def gerundet30 (n : Nat) : Nat := (3 * n + 5) / 10

/-- Lage nach Abs 2b: börsennotiert oder mehr als 1 000 Beschäftigte, mindestens drei Vertreter und 20 Prozent Minderheit.
    @key 10008329/p110/abs2a/satz3 -/
def quote30Anwendbar (u : Unternehmen) (vertreter : Nat) : Bool :=
  (u.boersennotiert || 1000 < u.beschaeftigte) && 3 ≤ vertreter && 20 ≤ u.minderheitProzent

/-- **Abs 2a Satz 2:** Anzahl je Geschlecht, die 40 Prozent am nächsten kommt und 49 Prozent nicht überschreitet.
    @key 10008329/p110/abs2a/satz1
    @key 10008329/p110/abs2a/satz2 -/
def anzahl40 (vertreter : Nat) : Nat :=
  (List.range (vertreter + 1)).foldl (fun best k =>
    if 100 * k ≤ 49 * vertreter && ((100 * k : Int) - 40 * vertreter).natAbs < ((100 * best : Int) - 40 * vertreter).natAbs
    then k else best) 0

/-- Entsendungen ab diesem Tag unterliegen der neuen Fassung (§ 272 Abs 42). -/
def neueFassung (entsendung : Datum) : Bool := Datum.lt ⟨2026, 12, 31⟩ entsendung

/-- **§ 110 Abs 2a ff:** Mindestzahl je Geschlecht. Alte Fassung: 30 Prozent (gerundet) unter den Voraussetzungen; neue Fassung: die
    strengere von 40 Prozent (börsennotiert) und 30 Prozent (Abs 2b).
    @key 10008329/p110/abs2a/satz4
    @key 10008329/p110/abs2a/satz5 -/
def quoteMindest (entsendung : Datum) (u : Unternehmen) (vertreter : Nat) : Nat :=
  let dreissig := if quote30Anwendbar u vertreter then gerundet30 vertreter else 0
  if neueFassung entsendung then
    Nat.max dreissig (if u.boersennotiert then anzahl40 vertreter else 0)
  else dreissig

/-- **§ 110 Abs 2c:** Ein Sitz, dessen Besetzung die Quote verfehlen ließe, bleibt unbesetzt, außer die Gesamtbetrachtung nach
    § 86 Abs 9 AktG ist erfüllt.
    @key 10008329/p110/abs2a/satz5 -/
def sitzBleibtFrei (wahrtQuote gesamtbetrachtungErfuellt : Bool) : Bool := !wahrtQuote && !gesamtbetrachtungErfuellt

/-! ## Mehrheiten, Ende, Ausschüsse -/

/-- **§ 110 Abs 3 Satz 4 und 5 mit RS0102111:** Mehrheit der bestellten Kapitalvertreter; bei Stimmengleichheit mit Dirimierungsrecht
    des Vorsitzenden aus dem Kreis der Kapitalvertreter.
    @key 10008329/p110/abs3/satz4 -/
def kapitalMehrheit (ja kapitalvertreter : Nat) (vorsitzDirimiertDafuer : Bool) : Bool :=
  kapitalvertreter < 2 * ja || (2 * ja == kapitalvertreter && vorsitzDirimiertDafuer)

/-- **§ 110 Abs 3 Satz 4, 5:** Bestellung und Abberufung des Vorstandes, Wahl des Vorsitzenden und ersten Stellvertreters: doppelte
    Mehrheit.
    @key 10008329/p110/abs3/satz5 -/
def beschlussWirksam (allgemeineMehrheit : Bool) (ja kapitalvertreter : Nat) (dirimiert : Bool) : Bool :=
  allgemeineMehrheit && kapitalMehrheit ja kapitalvertreter dirimiert

/-- **§ 110 Abs 3 Satz 7:** Ende der Mitgliedschaft.
    @key 10008329/p110/abs3/satz7 -/
def mandatEndet (brMitgliedschaftEndet abberufen : Bool) : Bool := brMitgliedschaftEndet || abberufen

/-- **§ 110 Abs 4:** Ausschusssitze nach dem Verhältnis des Abs 1, außer in Ausschüssen über die Beziehungen zu Vorstandsmitgliedern.
    @key 10008329/p110/abs4/satz1
    @key 10008329/p110/abs4/satz2 -/
def ausschussVertreter (kapitalImAusschuss : Nat) (vorstandsbeziehungen : Bool) : Nat :=
  if vorstandsbeziehungen then 0 else anzahlVertreter kapitalImAusschuss

/-! ## Konzern -/

/-- Verhältnis des herrschenden zu den beherrschten Unternehmen. -/
structure Konzernlage where
  /-- Einheitliche Leitung nach § 15 Abs 1 AktG. -/
  einheitlicheLeitung : Wertung := offen
  /-- Unmittelbare Beteiligung in Prozent mehr als 50. -/
  unmittelbarMehrheit : Bool
  /-- Beschäftigte im herrschenden Unternehmen. -/
  herrschend : Nat
  /-- Beschäftigte in allen beherrschten Unternehmen zusammen. -/
  beherrschte : Nat
  /-- Bank oder Versicherung. -/
  bankOderVersicherung : Bool
  /-- Die beherrschten Unternehmen sind von der Art der Z 1 bis 4. -/
  beherrschtErfasst : Bool

/-- **§ 110 Abs 6:** Konzernentsendung: Leitung oder unmittelbare Mehrheit, herrschende höchstens halb so groß, keine Bank oder
    Versicherung.
    @key 10008329/p110/abs6/s1/satz1
    @key 10008329/p110/abs6/s1/satz5 -/
def konzernTeilnahme (l : Konzernlage) : Wertung :=
  und (ofBool (2 * l.herrschend ≤ l.beherrschte && !l.bankOderVersicherung && l.beherrschtErfasst))
    (oder l.einheitlicheLeitung (ofBool l.unmittelbarMehrheit))

/-- **§ 110 Abs 6 Satz 2, 3 und 6a:** Vertreter des herrschenden Unternehmens: Anteil nach d’Hondt (Lesart), mindestens einer;
    bei reiner Beteiligungsverwaltung keine Mindestzahl, sondern nur der Anteil.
    @key 10008329/p110/abs6/s1/satz2
    @key 10008329/p110/abs6/s1/satz3
    @key 10008329/p110/abs6a/satz1 -/
def vertreterHerrschend (l : Konzernlage) (vertreter : Nat) (nurBeteiligungsverwaltung : Bool) : Nat :=
  let anteil := (dhondtListe 2 vertreter (fun i => if i = 0 then l.herrschend else l.beherrschte)).headD 0
  if nurBeteiligungsverwaltung then anteil else Nat.max 1 anteil

/-- Wer im Konzern entsendet. -/
inductive KonzernEntsender where
  /-- Zentralbetriebsrat der Mutter und Betriebsräte der Töchter. -/
  | zbrUndToechter
  /-- Konzernvertretung (§ 88a). -/
  | konzernvertretung
  deriving DecidableEq

/-- **§ 110 Abs 6b:** Ist eine Konzernvertretung errichtet, entsendet diese.
    @key 10008329/p110/abs6b/satz1
    @key 10008329/p110/abs6b/satz2 -/
def konzernEntsender (konzernvertretungErrichtet : Bool) : KonzernEntsender :=
  if konzernvertretungErrichtet then .konzernvertretung else .zbrUndToechter

/-! ## Grenzfälle -/

/-- **Satz (§ 110 Abs 1):** Vier Kapitalvertreter zwei, fünf drei, eins einer, null keiner. -/
theorem arbvg_entsendung_zahl :
    anzahlVertreter 0 = 0 ∧ anzahlVertreter 1 = 1 ∧ anzahlVertreter 4 = 2 ∧ anzahlVertreter 5 = 3 ∧ anzahlVertreter 6 = 3 ∧
    entsendendesOrgan true = .betriebsrat ∧ entsendendesOrgan false = .zentralbetriebsrat ∧
    rechtsformErfasst (.genossenschaft 39) = false ∧ rechtsformErfasst (.genossenschaft 40) = true ∧
    rechtsformErfasst .sonstige = false := by exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **Satz (§ 110 Abs 2):** Bei 3 Vertretern und 6 gegen 3 Mitgliedern zwei gegen einen; nach Fristablauf entsendet das Organ. -/
theorem arbvg_nominierung_beispiel :
    nominierungsRecht 2 3 (fun i => if i = 0 then 6 else 3) = [2, 1] ∧ organEntsendetSelbst false true = true ∧
    organEntsendetSelbst true true = false := by decide +kernel

/-- **Satz (§ 110 Abs 2a Satz 2):** 40-Prozent-Zahl je Geschlecht für 2 bis 7 Vertreter. -/
theorem arbvg_quote_neu_beispiele :
    anzahl40 2 = 0 ∧ anzahl40 3 = 1 ∧ anzahl40 4 = 1 ∧ anzahl40 5 = 2 ∧ anzahl40 6 = 2 ∧ anzahl40 7 = 3 := by decide +kernel

/-- **Satz (§ 110 Abs 2a alt und neu, Übergang):** Am 31. Dezember 2026 gelten noch 30 Prozent, am 1. Jänner 2027 40 Prozent bei
    Börsennotierung; 30 Prozent nur ab drei Vertretern, 1 001 Beschäftigten oder Börsennotierung und 20 Prozent Minderheit. -/
theorem arbvg_quote_uebergang :
    neueFassung ⟨2026, 12, 31⟩ = false ∧ neueFassung ⟨2027, 1, 1⟩ = true ∧
    quoteMindest ⟨2026, 12, 31⟩ ⟨true, 500, 30⟩ 5 = 2 ∧ quoteMindest ⟨2027, 1, 1⟩ ⟨true, 500, 30⟩ 5 = 2 ∧
    quoteMindest ⟨2026, 12, 31⟩ ⟨true, 500, 30⟩ 7 = 2 ∧ quoteMindest ⟨2027, 1, 1⟩ ⟨true, 500, 30⟩ 7 = 3 ∧
    quoteMindest ⟨2027, 1, 1⟩ ⟨false, 1000, 30⟩ 5 = 0 ∧ quoteMindest ⟨2027, 1, 1⟩ ⟨false, 1001, 30⟩ 5 = 2 ∧
    quoteMindest ⟨2027, 1, 1⟩ ⟨false, 1001, 19⟩ 5 = 0 ∧ quote30Anwendbar ⟨false, 1001, 30⟩ 2 = false := by decide +kernel

/-- **Satz (§ 110 Abs 2c):** Sitz bleibt frei, außer die Gesamtbetrachtung deckt die Quote. -/
theorem arbvg_quote_sitz :
    sitzBleibtFrei false false = true ∧ sitzBleibtFrei false true = false ∧ sitzBleibtFrei true false = false := by decide

/-- **Satz (§ 110 Abs 3):** Drei von sechs Kapitalvertretern genügen nur mit Stichentscheid; ohne allgemeine Mehrheit nichts. -/
theorem arbvg_vorstand_doppelte_mehrheit :
    beschlussWirksam true 4 6 false = true ∧ beschlussWirksam true 3 6 false = false ∧ beschlussWirksam true 3 6 true = true ∧
    beschlussWirksam false 6 6 false = false ∧ mandatEndet false true = true := by decide

/-- **Satz (§ 110 Abs 4):** Ausschüsse nach demselben Verhältnis, Vorstandsbeziehungen ausgenommen. -/
theorem arbvg_ausschuss_faelle : ausschussVertreter 3 false = 2 ∧ ausschussVertreter 3 true = 0 := by decide

/-- **Satz (§ 110 Abs 6):** Genau halb so viele genügt, einer mehr nicht; Banken nie; offene Leitung ohne Mehrheit offen. -/
theorem arbvg_konzern_teilnahme_grenzen :
    konzernTeilnahme ⟨offen, true, 100, 200, false, true⟩ = ja ∧ konzernTeilnahme ⟨offen, true, 101, 200, false, true⟩ = nein ∧
    konzernTeilnahme ⟨offen, false, 100, 200, false, true⟩ = offen ∧ konzernTeilnahme ⟨ja, false, 100, 200, false, true⟩ = ja ∧
    konzernTeilnahme ⟨offen, true, 100, 200, true, true⟩ = nein := by decide

/-- **Satz (§ 110 Abs 6, 6b):** Kleine Mutter erhält mindestens einen Sitz, außer bei reiner Beteiligungsverwaltung; mit
    Konzernvertretung entsendet diese. -/
theorem arbvg_konzern_sitze :
    vertreterHerrschend ⟨ja, true, 10, 1000, false, true⟩ 4 false = 1 ∧
    vertreterHerrschend ⟨ja, true, 10, 1000, false, true⟩ 4 true = 0 ∧
    vertreterHerrschend ⟨ja, true, 100, 200, false, true⟩ 6 false = 2 ∧
    konzernEntsender true = .konzernvertretung ∧ konzernEntsender false = .zbrUndToechter := by decide +kernel

/-- **Satz (§ 110 Abs 1, 5):** Alle genannten Rechtsformen sind erfasst. -/
theorem arbvg_rechtsformen :
    [Rechtsform.ag, .gmbh, .vvag, .postsparkasse, .sparkasse].all rechtsformErfasst = true := by decide

/-- **Satz (§ 110 Abs 2a ff):** Rundung (0,9 auf eins, 2,4 auf zwei), Grenzen von drei Vertretern und 20 Prozent, 40-Prozent-Zahl bei
    größeren Räten. -/
theorem arbvg_quote_grenzen :
    gerundet30 3 = 1 ∧ gerundet30 8 = 2 ∧ gerundet30 5 = 2 ∧ quote30Anwendbar ⟨true, 500, 30⟩ 3 = true ∧
    quote30Anwendbar ⟨true, 500, 30⟩ 2 = false ∧ quote30Anwendbar ⟨true, 500, 20⟩ 3 = true ∧
    quote30Anwendbar ⟨true, 500, 19⟩ 3 = false ∧ anzahl40 10 = 4 ∧ anzahl40 99 = 40 ∧ anzahl40 100 = 40 ∧
    anzahl40 101 = 40 := by decide +kernel

/-- **Satz (§ 110 Abs 3 Satz 7):** Jeder Grund beendet für sich, ohne Grund nichts. -/
theorem arbvg_mandatEnde_einzeln :
    mandatEndet true false = true ∧ mandatEndet false false = false := by decide


end AustrianLawLean.ArbVG.Aufsichtsratsentsendung110
