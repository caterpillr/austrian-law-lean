import AustrianLawLean.Grundlagen.Wertung

/-!
# Besonderes Verhandlungsgremium: Antrag, Sitze, Entsendung, Konstituierung (§§ 177 bis 182 ArbVG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, ArbVG (Gesetzesnummer `10008329`): § 177 (`NOR12112292`), § 178 (`NOR40123114`), § 179 (`NOR12112294`), § 180 (`NOR40123115`), § 181 (`NOR40123116`), § 182 (`NOR40123132`).

Zitate:
* **§ 177 ArbVG:**
  * § 177 Abs 1 Satz 1: „Das besondere Verhandlungsgremium ist auf Grund eines schriftlichen Antrages von mindestens 100 Arbeitnehmern oder ihrer Vertreter aus mindestens zwei Betrieben oder Unternehmen in mindestens zwei verschiedenen Mitgliedstaaten oder auf Grund eines an die in den Betrieben des Unternehmens bzw. Unternehmen der Unternehmensgruppe bestehenden Organe der Arbeitnehmerschaft gerichteten Vorschlages der zentralen Leitung zu errichten.“
  * § 177 Abs 1 Satz 2: „Wird der Antrag von mindestens 100 Arbeitnehmern gestellt, so gilt der Erstunterzeichnete als Sprecher, sofern nicht ausdrücklich ein Sprecher bezeichnet wird.“
  * § 177 Abs 2 Satz 1: „Der Antrag gemäß Abs. 1 kann bei der zentralen Leitung oder der örtlichen Unternehmensleitung (Leitung eines Betriebes oder Unternehmens in einem Mitgliedstaat) eingebracht werden.“
  * § 177 Abs 2 Satz 2: „Die örtliche Unternehmensleitung hat den Antrag unverzüglich an die zentrale Leitung weiterzuleiten.“
  * § 177 Abs 3 Satz 1: „Die gemäß Abs. 1 zur Antragstellung Berechtigten haben das Recht, im Zusammenhang mit der Prüfung, ob ein solcher Antrag überhaupt gestellt werden kann (§ 171 Abs. 1), von der zentralen Leitung oder der örtlichen Unternehmensleitung die Bekanntgabe der Zahl der in den Betrieben bzw. Unternehmen Beschäftigten zu verlangen.“
  * § 177 Abs 3 Satz 2: „Sie haben weiters das Recht, von der zentralen Leitung oder der örtlichen Unternehmensleitung Auskunft darüber zu verlangen, ob bereits ein Antrag auf Errichtung eines besonderen Verhandlungsgremiums vorliegt.“
  * § 177 Abs 3 Satz 3: „Die örtliche Unternehmensleitung ist verpflichtet, die erforderlichen Informationen und Unterlagen bei der zentralen Leitung einzuholen.“
* **§ 178 ArbVG:**
  * § 178 Abs 1: „Für jeden Anteil an in einem Mitgliedstaat beschäftigten Arbeitnehmern, der 10% der Gesamtzahl der in allen Mitgliedstaaten beschäftigten Arbeitnehmer des Unternehmens bzw. der Unternehmensgruppe oder einen Bruchteil davon beträgt, ist ein Mitglied aus diesem Mitgliedstaat in das besondere Verhandlungsgremium zu entsenden.“
  * § 178 Abs 2: „Zusätzlich können den Verhandlungen Arbeitnehmervertreter aus Nichtmitgliedstaaten beigezogen werden, sofern zentrale Leitung und besonderes Verhandlungsgremium dies vereinbaren.“
* **§ 179 ArbVG:**
  * § 179 Abs 1 Satz 1: „Die in das besondere Verhandlungsgremium zu entsendenden österreichischen Mitglieder werden durch Beschluß des gemäß § 180 zur Entsendung berechtigten Organs der Arbeitnehmerschaft aus dem Kreis der Betriebsratsmitglieder ernannt.“
  * § 179 Abs 1 Satz 2: „Anstelle eines Betriebsratsmitgliedes kann auch ein Funktionär oder Arbeitnehmer der zuständigen freiwilligen Berufsvereinigung oder gesetzlichen Interessenvertretung der Arbeitnehmer ernannt werden.“
  * § 179 Abs 2 Satz 1: „Zur Beschlußfassung ist die Anwesenheit von mindestens der Hälfte der Mitglieder erforderlich.“
  * § 179 Abs 2 Satz 2: „Die Beschlüsse werden mit einfacher Mehrheit gefaßt.“
  * § 179 Abs 3: „Auf eine angemessene Vertretung der Gruppen der Arbeiter und der Angestellten, der einzelnen Betriebe und Unternehmen sowie der Arbeitnehmerinnen und der Arbeitnehmer soll Bedacht genommen werden.“
* **§ 180 ArbVG:**
  * § 180 Abs 1 Satz 1: „In Betrieben erfolgt die Entsendung durch Beschluß des Betriebsausschusses.“
  * § 180 Abs 1 Satz 2: „Besteht kein Betriebsausschuß, so nimmt diese Aufgabe der Betriebsrat wahr.“
  * § 180 Abs 1 Satz 3: „Bestehen mehrere Betriebsausschüsse (Betriebsräte), die nicht zum selben Unternehmen im Inland gehören, so ist vom Vorsitzenden des Betriebsausschusses (Betriebsrates) des nach der Zahl der wahlberechtigten Arbeitnehmer größten inländischen Betriebes eine Versammlung der Mitglieder der in den Betrieben bestellten Betriebsausschüsse (Betriebsräte) einzuberufen, der die Beschlußfassung über die Entsendung obliegt.“
  * § 180 Abs 2 Satz 1: „In Unternehmen sind die in das besondere Verhandlungsgremium zu entsendenden Mitglieder durch Beschluß des Zentralbetriebsrates zu benennen.“
  * § 180 Abs 2 Satz 2: „Ist in einem Unternehmen ein Zentralbetriebsrat nicht errichtet, so ist Abs. 1 sinngemäß anzuwenden.“
  * § 180 Abs 2 Satz 3: „Bestehen mehrere Zentralbetriebsräte, so ist vom Vorsitzenden des Zentralbetriebsrates des nach der Zahl der wahlberechtigten Arbeitnehmer größten inländischen Unternehmens eine Versammlung der Mitglieder der in den Unternehmen bestellten Zentralbetriebsräte einzuberufen, der die Beschlußfassung über die Entsendung obliegt.“
  * § 180 Abs 2 Satz 4: „Besteht neben einem oder mehreren Zentralbetriebsräten noch mindestens ein in keinem Zentralbetriebsrat vertretener Betriebsausschuß (Betriebsrat), sind die Betriebsratsvorsitzenden und ihre Stellvertreter zu dieser Sitzung einzuladen; sie gelten insoweit als Zentralbetriebsratsmitglieder.“
  * § 180 Abs 3 Satz 1: „In Unternehmensgruppen sind die in das besondere Verhandlungsgremium zu entsendenden Mitglieder durch Beschluß der Konzernvertretung zu ernennen.“
  * § 180 Abs 3 Satz 2: „Ist eine Konzernvertretung nicht errichtet, so ist Abs. 2 anzuwenden.“
  * § 180 Abs 3 Satz 3: „Ist auch kein Zentralbetriebsrat zu errichten, so ist Abs. 1 anzuwenden.“
  * § 180 Abs 3 Satz 4: „Besteht neben der Konzernvertretung noch ein von ihr nicht vertretener Zentralbetriebsrat (Betriebsausschuß, Betriebsrat), sind die Zentralbetriebsrats(Betriebsrats)vorsitzenden und ihre Stellvertreter zu dieser Sitzung einzuladen; diese gelten insoweit als Mitglieder der Konzernvertretung.“
  * § 180 Abs 3a: „Wenn in keinem österreichischen Betrieb des Unternehmens bzw. der Unternehmensgruppe ein Betriebsrat errichtet ist, erfolgt die Entsendung durch die zuständige gesetzliche Interessenvertretung der Arbeitnehmer.“
  * § 180 Abs 4: „Die Bekanntgabe der benannten Mitglieder des besonderen Verhandlungsgremiums an die zentrale Leitung und die örtlichen Unternehmensleitungen hat unverzüglich zu erfolgen.“
* **§ 181 ArbVG:**
  * § 181 Abs 1: „Die zentrale Leitung hat unverzüglich nach der Bekanntgabe der benannten Mitglieder des besonderen Verhandlungsgremiums zu dessen konstituierender Sitzung einzuladen.“
  * § 181 Abs 2 Satz 1: „Die Mitglieder des besonderen Verhandlungsgremiums können aus ihrer Mitte einen Vorsitzenden und einen oder mehrere Stellvertreter wählen.“
  * § 181 Abs 2 Satz 2: „Das besondere Verhandlungsgremium gibt sich eine Geschäftsordnung.“
  * § 181 Abs 3: „Das besondere Verhandlungsgremium hat die zentrale Leitung sowie die örtlichen Unternehmensleitungen unverzüglich über das Ende der konstituierenden Sitzung sowie das Ergebnis der Wahl gemäß Abs. 2 zu unterrichten.“
  * § 181 Abs 4 Satz 1: „Unverzüglich nach der Mitteilung gemäß Abs. 3 hat die zentrale Leitung eine Sitzung mit dem besonderen Verhandlungsgremium einzuberufen, um eine Vereinbarung nach § 187 abzuschließen.“
  * § 181 Abs 4 Satz 2: „Sie hat die örtlichen Unternehmensleitungen hievon in Kenntnis zu setzen.“
  * § 181 Abs 5: „Die zentrale Leitung hat die Zusammensetzung des besonderen Verhandlungsgremiums und den Beginn der Verhandlungen den zuständigen europäischen Arbeitnehmer- und Arbeitgeberverbänden sowie der zuständigen österreichischen gesetzlichen Interessenvertretung der Arbeitnehmer unverzüglich nach der Einberufung der Sitzung mit dem besonderen Verhandlungsgremium gemäß Abs. 4 mitzuteilen.“
* **§ 182 ArbVG:**
  * § 182 Abs 1: „Das besondere Verhandlungsgremium hat das Recht, vor und nach jeder Verhandlung mit der zentralen Leitung zu einer Sitzung zusammenzutreten.“
  * § 182 Abs 2 Satz 1: „Das besondere Verhandlungsgremium kann sich bei den Verhandlungen mit der zentralen Leitung durch Sachverständige seiner Wahl unterstützen lassen.“
  * § 182 Abs 2 Satz 2: „Die Sachverständigen haben das Recht, auf Wunsch des besonderen Verhandlungsgremiums mit beratender Funktion an den Verhandlungen mit der zentralen Leitung teilzunehmen.“
  * § 182 Abs 3: „Unter Sachverständigen im Sinn des Abs. 2 sind insbesondere auch Vertreter der zuständigen europäischen Arbeitnehmerverbände zu verstehen.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Mitgliedstaaten und die Zahlen der Arbeitnehmer je Staat sind Eingaben. Welche Staaten Mitgliedstaaten
sind (etwa nach dem Austritt des Vereinigten Königreichs), prüft das Modell nicht.

## Rechtsprechung

Abfragen des RIS (Justiz, je Norm ‚ArbVG §177‘ bis ‚ArbVG §182‘) vom 26. Dezember 2026: Treffer nur zu § 177
(2) und § 182 (3). VwGH und VfGH nicht je Norm abgefragt. Volltext Justiz ‚besonderes Verhandlungsgremium‘
(Entscheidungstexte) 0 Treffer.

* **RS0121875** (`ECLI:AT:OGH0002:2007:RS0121875`; 8ObA107/06b; 2007-01-31): »Ausgehend davon weist die eingeschränkte Regelung des § 177 Abs 3 ArbVG entgegen der Absicht des Gesetzgebers insoweit eine Lücke auf.« Sie sei durch analoge Anwendung der Informationspflichten aus § 91 Abs. 1 zu schließen. (§ 177 Abs. 3; zur Fassung vor der Novelle BGBl. I Nr. 101/2010 ergangen. Die Auskunft über Struktur und Vertretungsorgane steht heute in § 174 Abs. 2.)
* **RS0121874** (`ECLI:AT:OGH0002:2007:RS0121874`; 8ObA107/06b; 2007-01-31): Richtlinienkonforme Auslegung kann verlangen, auch die Umsetzungsgesetze der anderen Mitgliedstaaten zu beachten. (Auslegungsmethode; keine eigene Regel.)
* **RS0134580** (`ECLI:AT:OGH0002:2023:RS0134580`; 8ObA28/23k; 2023-08-29): »Weder aus den Grundsätzen einer ordnungsgemäßen Geschäftsführung noch aus der nach den „subsidiären“ Vorschriften nach Art 7 in Anhang I der Richtlinie 2009/38/EG normierten Beachtung der jeweiligen Rechte und gegenseitigen Verpflichtungen lässt sich ableiten, dass der Europäische Betriebsrat bei Beiziehung eines Sachverständigen nur die Gratisinformation durch Interessensvertretungen eines bestimmten Mitgliedstaats in Anspruch nehmen dürfte.« (§ 182 Abs. 2 über § 194 Abs. 4; zum Europäischen Betriebsrat.)

## Spannungen

### Ohne Betriebsrat entsendet die Interessenvertretung, nicht die Belegschaft

**Art:** Unionsrecht

**Wortlaut:** § 180 Abs. 3a: „Wenn in keinem österreichischen Betrieb des Unternehmens bzw. der Unternehmensgruppe
ein Betriebsrat errichtet ist, erfolgt die Entsendung durch die zuständige gesetzliche Interessenvertretung der
Arbeitnehmer.“

**Richtlinie:** Art. 5 Abs. 2 lit. a der Richtlinie 2009/38/EG: ‚Die Mitgliedstaaten sehen vor, dass die
Arbeitnehmer der Unternehmen und/oder Betriebe, in denen unabhängig vom Willen der Arbeitnehmer keine
Arbeitnehmervertreter vorhanden sind, selbst Mitglieder für das besondere Verhandlungsgremium wählen oder benennen
dürfen.‘

**Modell:** `ArbVG.Verhandlungsgremium177.arbvgEntsendeorgan` folgt dem Gesetz.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 178 Abs. 1 gibt je Mitgliedstaat einen Sitz je Anteil von 10 % „oder einen Bruchteil davon“. Die Zahl der
  Gremiumsmitglieder kann dadurch zehn übersteigen; eine Obergrenze nennt das Gesetz nicht.
* § 180 Abs. 2 Satz 2 wendet ohne Zentralbetriebsrat Abs. 1 nur „sinngemäß“ an. Abs. 1 regelt mehrere Organe nur
  für Betriebe verschiedener Unternehmen; wer bei mehreren Organen desselben Unternehmens beschließt, ist offen.

## Befunde

* **Ein kleiner Anteil gibt schon einen Sitz (`arbvg_sitze_grenzen`).** Auch 0,1 % der Arbeitnehmer in einem
  Mitgliedstaat bringen diesem Staat einen Sitz (§ 178 Abs. 1). Vertreter aus Nichtmitgliedstaaten werden nur
  beigezogen und zählen nicht als Mitglieder (Abs. 2).
* **Gewerkschafter ohne Mandat: ins Gremium ja (`arbvg_entsendungsbeschluss`).** Ins Verhandlungsgremium können
  auch Funktionäre der Gewerkschaft oder gesetzlichen Interessenvertretung ernannt werden (§ 179 Abs. 1). Für den
  Europäischen Betriebsrat kraft Gesetzes gilt Strengeres (§ 193, siehe `ArbVG.EuropaVereinbarung189`).

## Annahmen

* „Anteil ... oder einen Bruchteil davon“ wird als aufgerundeter Quotient je Staat gerechnet; ein Staat ohne
  Arbeitnehmer erhält keinen Sitz.
* „Arbeitnehmern oder ihrer Vertreter“: die eingegebene Zahl ist die Zahl der Arbeitnehmer, die hinter dem Antrag
  stehen.
* Einfache Mehrheit (§ 179 Abs. 2): mehr Ja- als Nein-Stimmen.

## Nicht modelliert

* @nicht-modelliert p181/abs2/satz1: Befugnis, einen Vorsitz zu wählen; keine Pflicht und keine Rechtsfolge.
* @nicht-modelliert p181/abs4/satz2: Verständigung der örtlichen Leitungen ohne weitere Voraussetzung.
* @nicht-modelliert p179/abs3: Soll-Vorschrift zur Zusammensetzung ohne Rechtsfolge.
* @nicht-modelliert p180/abs4: unverzügliche Bekanntgabe; der Beginn der Mitgliedschaft ist bei § 185 erfasst.
* @nicht-modelliert p182/abs1: Sitzungsrecht vor und nach jeder Verhandlung ohne weitere Voraussetzung.
* @nicht-modelliert p182/abs3: Klarstellung zum Kreis der Sachverständigen („insbesondere“), keine Einschränkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 177 bis 182 ArbVG, OGH RS0121875 | `arbvg_sitze_grenzen`, `arbvg_sitze_mindestens_zehn`, `arbvg_entsendeorgan_kaskade`

namespace AustrianLawLean.ArbVG.Verhandlungsgremium177

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 177: Errichtung -/

/-- Ein Antrag auf Errichtung des Gremiums. -/
structure Antrag where
  schriftlich : Bool
  arbeitnehmer : Nat
  betriebe : Nat
  staaten : Nat
  deriving DecidableEq, Repr

/-- Ist der Antrag wirksam? Schriftlich, mindestens 100 Arbeitnehmer oder ihre Vertreter, aus mindestens zwei
Betrieben oder Unternehmen in mindestens zwei Mitgliedstaaten.
@key p177/abs1/satz1 -/
def arbvgAntragWirksam (a : Antrag) : Bool :=
  a.schriftlich && decide (100 ≤ a.arbeitnehmer) && decide (2 ≤ a.betriebe) && decide (2 ≤ a.staaten)

/-- Ist das Gremium zu errichten? Auf wirksamen Antrag oder auf Vorschlag der zentralen Leitung an die bestehenden
Organe der Arbeitnehmerschaft.
@key p177/abs1/satz1 -/
def arbvgGremiumZuErrichten (antrag : Option Antrag) (vorschlagDerLeitung : Bool) : Bool :=
  (antrag.map arbvgAntragWirksam).getD false || vorschlagDerLeitung

/-- Wer ist Sprecher? Nur beim Antrag von Arbeitnehmern: der ausdrücklich Bezeichnete, sonst der
Erstunterzeichnete.
@key p177/abs1/satz2 -/
def arbvgSprecher (antragVonArbeitnehmern : Bool) (bezeichnet : Option String) (erstunterzeichnet : String) :
    Option String :=
  if antragVonArbeitnehmern then some (bezeichnet.getD erstunterzeichnet) else none

/-- Stellen, bei denen ein Antrag landen kann. -/
inductive Stelle where
  | zentraleLeitung | oertlicheLeitung | andere
  deriving DecidableEq, Repr

/-- Kann der Antrag dort eingebracht werden?
@key p177/abs2/satz1 -/
def arbvgEinbringung : Stelle → Bool
  | .zentraleLeitung => true
  | .oertlicheLeitung => true
  | .andere => false

/-- Muss die Stelle den Antrag an die zentrale Leitung weiterleiten?
@key p177/abs2/satz2 -/
def arbvgWeiterleitung : Stelle → Bool
  | .oertlicheLeitung => true
  | _ => false

/-- Gegenstände, über die § 177 Abs. 3 Auskunft gibt. -/
inductive Auskunftsgegenstand where
  | zahlBeschaeftigte | antragLiegtVor | sonstiges
  deriving DecidableEq, Repr

/-- Besteht das Auskunftsrecht nach § 177 Abs. 3? Nur für Antragsberechtigte; über die Zahl der Beschäftigten
und über einen bereits vorliegenden Antrag. Sonstiges regelt Abs. 3 nicht (`offen`; siehe § 174 Abs. 2 und
RS0121875).
@key p177/abs3/satz1 @key p177/abs3/satz2 -/
def arbvgAuskunftsrecht (antragsberechtigt : Bool) : Auskunftsgegenstand → Wertung
  | .zahlBeschaeftigte => ofBool antragsberechtigt
  | .antragLiegtVor => ofBool antragsberechtigt
  | .sonstiges => offen

/-- Muss die Stelle die Informationen und Unterlagen bei der zentralen Leitung einholen? Die örtliche Leitung, wenn
sie verlangt werden; der Satz macht es nicht davon abhängig, ob sie ihr schon vorliegen.
@key p177/abs3/satz3 -/
def arbvgEinholen (stelle : Stelle) (verlangt : Bool) : Bool := stelle == .oertlicheLeitung && verlangt

/-! ## § 178: Sitze -/

/-- Aufgerundete Zahl der angefangenen Anteile von 10 %. -/
def arbvgSitzZahl (imStaat gesamt : Nat) : Nat := if gesamt = 0 then 0 else (imStaat * 10 + gesamt - 1) / gesamt

/-- Zahl der Sitze eines Mitgliedstaates: ein Mitglied je Anteil von 10 % der Gesamtzahl oder Bruchteil davon.
`none`: unmögliche Zahlen (mehr im Staat als insgesamt).
@key p178/abs1 -/
def arbvgSitze (imStaat gesamt : Nat) : Option Nat :=
  if gesamt < imStaat then none else some (arbvgSitzZahl imStaat gesamt)

/-- Die Sitze aller Mitgliedstaaten, aus den Arbeitnehmerzahlen je Staat.
@key p178/abs1 -/
def arbvgSitzeAlle (jeStaat : List Nat) : Nat := (jeStaat.map (fun n => arbvgSitzZahl n jeStaat.sum)).sum

/-- Größe des Gremiums: die Sitze nach Abs. 1. Vertreter aus Nichtmitgliedstaaten sind nicht Mitglieder.
@key p178/abs1 -/
def arbvgGremiumGroesse (jeStaat : List Nat) : Nat := arbvgSitzeAlle jeStaat

/-- Zahl der zusätzlich beigezogenen Vertreter aus Nichtmitgliedstaaten: nur bei Vereinbarung von zentraler
Leitung und Gremium.
@key p178/abs2 -/
def arbvgBeigezogen (vereinbart : Bool) (nichtmitgliedVertreter : Nat) : Nat :=
  if vereinbart then nichtmitgliedVertreter else 0

/-! ## §§ 179 und 180: Entsendung -/

/-- Wer entsendet werden soll. `istMitglied`: ist der Vertreter des Verbandes selbst Betriebsratsmitglied? § 53
Abs. 4 kennt das nur für Vorstandsmitglieder und Angestellte der freiwilligen Berufsvereinigung. -/
inductive Person where
  | betriebsratsmitglied
  | berufsvereinigung (istMitglied : Bool)
  | interessenvertretung (istMitglied : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- Kann die Person in das Verhandlungsgremium ernannt werden? Betriebsratsmitglieder, anstelle eines solchen
auch Funktionäre oder Arbeitnehmer der Berufsvereinigung oder Interessenvertretung.
@key p179/abs1/satz1 @key p179/abs1/satz2 -/
def arbvgEntsendbar179 : Person → Bool
  | .betriebsratsmitglied => true
  | .berufsvereinigung _ => true
  | .interessenvertretung _ => true
  | .sonstige => false

/-- Ist ein Entsendungsbeschluss gefasst? Mindestens die Hälfte der Mitglieder anwesend, mehr Ja als Nein. `none`:
unmögliche Zahlen.
@key p179/abs2/satz1 @key p179/abs2/satz2 -/
def arbvgEntsendungsbeschluss (mitglieder anwesend ja nein : Nat) : Option Bool :=
  if mitglieder = 0 ∨ mitglieder < anwesend ∨ anwesend < ja + nein then none
  else some (decide (mitglieder ≤ 2 * anwesend) && decide (nein < ja))

/-- Organe, die entsenden können. -/
inductive Organ where
  | betriebsausschuss | betriebsrat | versammlungBetriebe
  | zentralbetriebsrat | versammlungZentral
  | konzernvertretung | interessenvertretung
  /-- Mehrere Organe desselben Unternehmens: wer beschließt, sagt der Text nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Vertretungslage in Österreich. `mehrereUnternehmen`: Es gibt mehrere Betriebsausschüsse (Betriebsräte),
die nicht zum selben Unternehmen gehören. -/
structure Lage where
  keinBetriebsrat : Bool
  unternehmensgruppe : Bool
  unternehmen : Bool
  konzernvertretung : Bool
  zentralbetriebsraete : Nat
  ausschuss : Bool
  mehrereUnternehmen : Bool
  /-- Mehrere Betriebsausschüsse oder Betriebsräte, die zum selben Unternehmen gehören. -/
  mehrereDesselben : Bool
  deriving DecidableEq, Repr

/-- Entsendung auf Betriebsebene: bei Organen verschiedener Unternehmen die Versammlung, bei mehreren Organen
desselben Unternehmens ist nichts geregelt, sonst Betriebsausschuss, sonst Betriebsrat.
@key p180/abs1/satz1 @key p180/abs1/satz2 @key p180/abs1/satz3 -/
def arbvgOrganBetrieb (l : Lage) : Organ :=
  if l.mehrereUnternehmen then .versammlungBetriebe
  else if l.mehrereDesselben then .nichtGeregelt
  else if l.ausschuss then .betriebsausschuss
  else .betriebsrat

/-- Entsendung auf Unternehmensebene: ein Zentralbetriebsrat, mehrere in Versammlung, ohne Zentralbetriebsrat
die Regel der Betriebsebene.
@key p180/abs2/satz1 @key p180/abs2/satz2 @key p180/abs2/satz3 -/
def arbvgOrganUnternehmen (l : Lage) : Organ :=
  if l.zentralbetriebsraete = 0 then arbvgOrganBetrieb l
  else if l.zentralbetriebsraete = 1 then .zentralbetriebsrat
  else .versammlungZentral

/-- Welches Organ entsendet? Ohne jeden Betriebsrat die gesetzliche Interessenvertretung; in der Gruppe die
Konzernvertretung, sonst die Unternehmensregel; im Unternehmen die Unternehmensregel; sonst die Betriebsregel.
@key p180/abs3/satz1 @key p180/abs3/satz2 @key p180/abs3/satz3 @key p180/abs3a -/
def arbvgEntsendeorgan (l : Lage) : Organ :=
  if l.keinBetriebsrat then .interessenvertretung
  else if l.unternehmensgruppe then (if l.konzernvertretung then .konzernvertretung else arbvgOrganUnternehmen l)
  else if l.unternehmen then arbvgOrganUnternehmen l
  else arbvgOrganBetrieb l

/-- Sind Vorsitzende und Stellvertreter nicht vertretener Körperschaften einzuladen? Wenn ein Zentralbetriebsrat
oder die Konzernvertretung entsendet und mindestens eine Körperschaft darin nicht vertreten ist; sie gelten
insoweit als Mitglieder.
@key p180/abs2/satz4 @key p180/abs3/satz4 -/
def arbvgEinzuladen (organ : Organ) (nichtVertretene : Nat) : Bool :=
  (organ == .zentralbetriebsrat || organ == .versammlungZentral || organ == .konzernvertretung)
    && decide (1 ≤ nichtVertretene)

/-! ## § 181: Konstituierung und § 182: Sachverständige -/

/-- Die Schritte bis zum Beginn der Verhandlungen. -/
inductive Schritt where
  | einladung | wahlUndGeschaeftsordnung | mitteilungAnLeitung | einberufung | verbandsinformation
  | verhandlungssitzung
  deriving DecidableEq, Repr

/-- Welcher Schritt steht als Nächster an? `none`: keiner mehr. Die Verbände sind unverzüglich nach der
Einberufung zu informieren (Abs. 5), noch vor der Sitzung. Eine Vorsitzwahl ist nach Abs. 2 möglich, die
Geschäftsordnung Pflicht.
@key p181/abs1 @key p181/abs2/satz2 @key p181/abs3 @key p181/abs4/satz1 @key p181/abs5 -/
def arbvgNaechsterSchritt (eingeladen geschaeftsordnung mitgeteilt einberufen verbaendeInformiert sitzung : Bool) :
    Option Schritt :=
  if !eingeladen then some .einladung
  else if !geschaeftsordnung then some .wahlUndGeschaeftsordnung
  else if !mitgeteilt then some .mitteilungAnLeitung
  else if !einberufen then some .einberufung
  else if !verbaendeInformiert then some .verbandsinformation
  else if !sitzung then some .verhandlungssitzung
  else none

/-- Darf ein Sachverständiger beratend an den Verhandlungen teilnehmen? Wenn das Gremium ihn gewählt hat und es
wünscht.
@key p182/abs2/satz1 @key p182/abs2/satz2 -/
def arbvgSachverstaendigerTeilnahme (gewaehlt gewuenscht : Bool) : Bool := gewaehlt && gewuenscht

/-! ## Sätze -/

/-- 100 Arbeitnehmer aus zwei Betrieben in zwei Staaten schriftlich genügen; jede Voraussetzung ist nötig, und der
Vorschlag der Leitung ersetzt den Antrag. -/
theorem arbvg_antrag_grenzen :
    arbvgAntragWirksam ⟨true, 100, 2, 2⟩ = true ∧ arbvgAntragWirksam ⟨true, 99, 2, 2⟩ = false ∧
    arbvgAntragWirksam ⟨false, 100, 2, 2⟩ = false ∧ arbvgAntragWirksam ⟨true, 100, 1, 2⟩ = false ∧
    arbvgAntragWirksam ⟨true, 100, 2, 1⟩ = false ∧
    arbvgGremiumZuErrichten none true = true ∧ arbvgGremiumZuErrichten (some ⟨true, 99, 2, 2⟩) false = false ∧
    arbvgGremiumZuErrichten (some ⟨true, 100, 2, 2⟩) false = true ∧ arbvgGremiumZuErrichten none false = false := by
  decide

/-- Sprecher, Einbringungsstellen, Weiterleitung, Auskunft und Einholen. -/
theorem arbvg_antrag_verfahren :
    arbvgSprecher true none "A" = some "A" ∧ arbvgSprecher true (some "B") "A" = some "B" ∧
    arbvgSprecher false none "A" = none ∧
    arbvgEinbringung .zentraleLeitung = true ∧ arbvgEinbringung .oertlicheLeitung = true ∧
    arbvgEinbringung .andere = false ∧
    arbvgWeiterleitung .oertlicheLeitung = true ∧ arbvgWeiterleitung .zentraleLeitung = false ∧
    arbvgAuskunftsrecht true .zahlBeschaeftigte = ja ∧ arbvgAuskunftsrecht false .zahlBeschaeftigte = nein ∧
    arbvgAuskunftsrecht true .antragLiegtVor = ja ∧ arbvgAuskunftsrecht false .antragLiegtVor = nein ∧
    arbvgAuskunftsrecht true .sonstiges = offen ∧
    arbvgEinholen .oertlicheLeitung true = true ∧ arbvgEinholen .oertlicheLeitung false = false ∧
    arbvgEinholen .zentraleLeitung true = false ∧ arbvgEinholen .andere true = false := by
  decide

/-- Genau 10 % geben einen Sitz, etwas mehr zwei, 0,1 % einen, kein Arbeitnehmer keinen; mehr Arbeitnehmer im
Staat als insgesamt ist kein Ergebnis. Beigezogene aus Nichtmitgliedstaaten ändern die Größe nicht. -/
theorem arbvg_sitze_grenzen :
    arbvgSitze 100 1000 = some 1 ∧ arbvgSitze 101 1000 = some 2 ∧ arbvgSitze 1 1000 = some 1 ∧
    arbvgSitze 0 1000 = some 0 ∧ arbvgSitze 1000 1000 = some 10 ∧ arbvgSitze 0 0 = some 0 ∧
    arbvgSitze 5 0 = none ∧ arbvgSitze 11 10 = none ∧
    arbvgSitzeAlle [1000, 1000, 1000] = 12 ∧ arbvgSitzeAlle [999, 1] = 11 ∧
    arbvgGremiumGroesse [500, 500] = 10 ∧ arbvgBeigezogen true 3 = 3 ∧ arbvgBeigezogen false 3 = 0 := by decide

/-- Ein Staat mit Arbeitnehmern bekommt mindestens seinen 10-%-Anteil: zehnmal die Zahl übersteigt nie das
Produkt aus Sitzen und Gesamtzahl. -/
theorem arbvg_sitze_anteil (n g : Nat) (hg : 0 < g) : n * 10 ≤ g * arbvgSitzZahl n g := by
  have h0 : g ≠ 0 := by omega
  unfold arbvgSitzZahl
  simp only [h0, ↓reduceIte]
  have h1 := Nat.div_add_mod (n * 10 + g - 1) g
  have h2 := Nat.mod_lt (n * 10 + g - 1) hg
  omega

private theorem arbvg_summe_anteile (l : List Nat) (g : Nat) (hg : 0 < g) :
    l.sum * 10 ≤ g * (l.map (fun n => arbvgSitzZahl n g)).sum := by
  induction l with
  | nil => simp
  | cons n l ih =>
    have h := arbvg_sitze_anteil n g hg
    simp only [List.sum_cons, List.map_cons, Nat.mul_add, Nat.add_mul]
    omega

/-- Sobald irgendwo Arbeitnehmer beschäftigt sind, hat das Gremium mindestens zehn Sitze. -/
theorem arbvg_sitze_mindestens_zehn (l : List Nat) (h : 0 < l.sum) : 10 ≤ arbvgSitzeAlle l := by
  have := arbvg_summe_anteile l l.sum h
  exact Nat.le_of_mul_le_mul_left this h

/-- Die Entsendung im Gremium verlangt die Hälfte als Anwesende und mehr Ja als Nein; unmögliche Zahlen geben kein
Ergebnis. -/
theorem arbvg_entsendungsbeschluss :
    arbvgEntsendungsbeschluss 10 5 3 2 = some true ∧ arbvgEntsendungsbeschluss 10 4 4 0 = some false ∧
    arbvgEntsendungsbeschluss 10 10 5 5 = some false ∧ arbvgEntsendungsbeschluss 10 5 9 0 = none ∧
    arbvgEntsendungsbeschluss 10 11 6 5 = none ∧ arbvgEntsendungsbeschluss 0 0 0 0 = none ∧
    arbvgEntsendungsbeschluss 10 5 4 3 = none ∧
    arbvgEntsendbar179 .betriebsratsmitglied = true ∧ arbvgEntsendbar179 (.berufsvereinigung false) = true ∧
    arbvgEntsendbar179 (.interessenvertretung false) = true ∧ arbvgEntsendbar179 .sonstige = false := by decide

/-- Die Kaskade: ohne Betriebsrat die Interessenvertretung; in der Gruppe die Konzernvertretung; im Unternehmen
der Zentralbetriebsrat oder die Versammlung; sonst Ausschuss, Betriebsrat oder Versammlung. Mehrere Organe
desselben Unternehmens ohne Zentralbetriebsrat: nicht geregelt. -/
theorem arbvg_entsendeorgan_kaskade :
    arbvgEntsendeorgan ⟨true, true, false, true, 1, true, false, false⟩ = .interessenvertretung ∧
    arbvgEntsendeorgan ⟨false, true, false, true, 1, true, false, false⟩ = .konzernvertretung ∧
    arbvgEntsendeorgan ⟨false, true, false, false, 1, true, false, false⟩ = .zentralbetriebsrat ∧
    arbvgEntsendeorgan ⟨false, true, false, false, 2, true, false, false⟩ = .versammlungZentral ∧
    arbvgEntsendeorgan ⟨false, true, false, false, 0, true, false, false⟩ = .betriebsausschuss ∧
    arbvgEntsendeorgan ⟨false, false, true, false, 1, false, false, false⟩ = .zentralbetriebsrat ∧
    arbvgEntsendeorgan ⟨false, false, false, false, 1, false, false, false⟩ = .betriebsrat ∧
    arbvgEntsendeorgan ⟨false, false, false, false, 0, true, true, false⟩ = .versammlungBetriebe ∧
    arbvgEntsendeorgan ⟨false, false, false, false, 0, false, false, true⟩ = .nichtGeregelt ∧
    arbvgEntsendeorgan ⟨false, false, true, false, 0, true, false, true⟩ = .nichtGeregelt ∧
    arbvgEntsendeorgan ⟨false, false, true, false, 1, false, false, true⟩ = .zentralbetriebsrat := by decide

/-- Eingeladen wird nur zu Zentralbetriebsrat, Zentralversammlung oder Konzernvertretung und nur bei nicht
vertretenen Körperschaften. -/
theorem arbvg_einladung :
    arbvgEinzuladen .zentralbetriebsrat 1 = true ∧ arbvgEinzuladen .versammlungZentral 1 = true ∧
    arbvgEinzuladen .konzernvertretung 2 = true ∧ arbvgEinzuladen .konzernvertretung 0 = false ∧
    arbvgEinzuladen .betriebsrat 3 = false := by decide

/-- Die Schritte folgen in der Reihenfolge des § 181: nach der Einberufung die Verbände, dann die Sitzung. -/
theorem arbvg_konstituierung_schritte :
    arbvgNaechsterSchritt false false false false false false = some .einladung ∧
    arbvgNaechsterSchritt true false false false false false = some .wahlUndGeschaeftsordnung ∧
    arbvgNaechsterSchritt true true false false false false = some .mitteilungAnLeitung ∧
    arbvgNaechsterSchritt true true true false false false = some .einberufung ∧
    arbvgNaechsterSchritt true true true true false false = some .verbandsinformation ∧
    arbvgNaechsterSchritt true true true true true false = some .verhandlungssitzung ∧
    arbvgNaechsterSchritt true true true true true true = none ∧
    arbvgSachverstaendigerTeilnahme true true = true ∧ arbvgSachverstaendigerTeilnahme true false = false ∧
    arbvgSachverstaendigerTeilnahme false true = false := by decide

end AustrianLawLean.ArbVG.Verhandlungsgremium177
