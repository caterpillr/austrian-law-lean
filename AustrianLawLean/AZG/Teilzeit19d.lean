import AustrianLawLean.AZG.Arbeitszeit
import AustrianLawLean.AZG.Dienstplan19b

/-!
# Teilzeit (§ 19d AZG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, AZG (Gesetzesnummer `10008238`): § 19d (`NOR40259173`).
Diese Fassung gilt ab 1. Jänner 2024. Die Information nach Abs 2a bei ‚frei werdenden‘ Arbeitsplätzen gibt es seit 1. Jänner 2016 (BGBl. I Nr. 152/2015,
§ 34 Abs 30; die Fassung davor, `NOR40090341`, hat keinen Abs 2a). Die Information über ‚neue‘ Arbeitsplätze und der Schadenersatz nach Abs 2b kommen
aus BGBl. I Nr. 189/2023 (§ 34 Abs 39). Für frühere Tage geben diese Funktionen dazu keine Antwort.

**Eingangsprüfung:** Alle Funktionen, die ein Ergebnis für ein Arbeitsverhältnis feststellen, fragen zuerst `AZG.Dienstplan19b.gilt` (§ 19b) und
geben ohne ein `ja` kein Ja und kein Nein. Die reinen Rechenfunktionen (Zuschlag in Cent, Gleitzeit, Zeitausgleich, Abgeltungsart, KV-Satz-Minuten,
Ausgleich im Dreimonatszeitraum, Mehrarbeits- und Überstundenminuten) setzen voraus, dass § 19b erfüllt ist.

Zitate:
* **§ 19d AZG:**
  * § 19d Abs 1 Satz 1: „Teilzeitarbeit liegt vor, wenn die vereinbarte Wochenarbeitszeit die gesetzliche Normalarbeitszeit oder eine durch Normen der kollektiven Rechtsgestaltung festgelegte kürzere Normalarbeitszeit im Durchschnitt unterschreitet.“
  * § 19d Abs 1 Satz 2: „Einer Norm der kollektiven Rechtsgestaltung ist gleichzuhalten, wenn eine durch Betriebsvereinbarung festgesetzte kürzere Normalarbeitszeit mit anderen Arbeitnehmern, für die kein Betriebsrat errichtet ist, einzelvertraglich vereinbart wird.“
  * § 19d Abs 2 Satz 1: „Ausmaß und Lage der Arbeitszeit und ihre Änderung sind zu vereinbaren, sofern sie nicht durch Normen der kollektiven Rechtsgestaltung festgesetzt werden.“
  * § 19d Abs 2 Satz 2: „Die Änderung des Ausmaßes der regelmäßigen Arbeitszeit bedarf der Schriftform.“
  * § 19d Abs 2 Satz 3: „§ 19c Abs. 2 und 3 sind anzuwenden.“
  * § 19d Abs 2 Satz 4: „Eine ungleichmäßige Verteilung der Arbeitszeit auf einzelne Tage und Wochen kann im Vorhinein vereinbart werden.“
  * § 19d Abs 2a Satz 1: „Die Arbeitgeberin/der Arbeitgeber hat teilzeitbeschäftigte Arbeitnehmerinnen/Arbeitnehmer bei Ausschreibung von im Betrieb freiwerdenden oder neuen Arbeitsplätzen, die zu einem höheren Arbeitszeitausmaß führen können, zu informieren.“
  * § 19d Abs 2a Satz 2: „Die Information kann auch durch allgemeine Bekanntgabe an einer geeigneten, für die Teilzeitbeschäftigten leicht zugänglichen Stelle im Betrieb, durch geeignete elektronische Datenverarbeitung oder durch geeignete Telekommunikationsmittel erfolgen.“
  * § 19d Abs 2b Satz 1: „Werden teilzeitbeschäftigte Arbeitnehmerinnen und Arbeitnehmer nicht von freiwerdenden oder neuen Arbeitsplätzen im Sinne von Abs. 2a informiert, haben sie Anspruch auf Schadenersatz in der Höhe von 100 Euro.“
  * § 19d Abs 2b Satz 2: „Schadenersatzansprüche nach anderen Rechtsvorschriften bleiben unberührt.“
  * § 19d Abs 2b Satz 3: „Der Kollektivvertrag kann Abweichendes regeln.“
  * § 19d Abs 3 Satz 1: „Teilzeitbeschäftigte Arbeitnehmer sind zur Arbeitsleistung über das vereinbarte Arbeitszeitausmaß (Mehrarbeit) nur insoweit verpflichtet, als“
  * § 19d Abs 3 Z 1: „gesetzliche Bestimmungen, Normen der kollektiven Rechtsgestaltung oder der Arbeitsvertrag dies vorsehen,“
  * § 19d Abs 3 Z 2: „ein erhöhter Arbeitsbedarf vorliegt oder die Mehrarbeit zur Vornahme von Vor- und Abschlußarbeiten (§ 8) erforderlich ist, und“
  * § 19d Abs 3 Z 3: „berücksichtigungswürdige Interessen des Arbeitnehmers der Mehrarbeit nicht entgegenstehen.“
  * § 19d Abs 3a Satz 1: „Für Mehrarbeitsstunden gemäß Abs. 3 gebührt ein Zuschlag von 25%.“
  * § 19d Abs 3a Satz 2: „§ 10 Abs. 3 ist anzuwenden.“
  * § 19d Abs 3b Satz 1: „Mehrarbeitsstunden sind nicht zuschlagspflichtig, wenn“
  * § 19d Abs 3b Z 1: „sie innerhalb des Kalendervierteljahres oder eines anderen festgelegten Zeitraumes von drei Monaten, in dem sie angefallen sind, durch Zeitausgleich im Verhältnis 1:1 ausgeglichen werden;“
  * § 19d Abs 3b Z 2 Satz 1: „bei gleitender Arbeitszeit die vereinbarte Arbeitszeit innerhalb der Gleitzeitperiode im Durchschnitt nicht überschritten wird.“
  * § 19d Abs 3b Z 2 Satz 2: „§ 6 Abs. 1a ist sinngemäß anzuwenden.“
  * § 19d Abs 3c: „Sieht der Kollektivvertrag für Vollzeitbeschäftigte eine kürzere wöchentliche Normalarbeitszeit als 40 Stunden vor und wird für die Differenz zwischen kollektivvertraglicher und gesetzlicher Normalarbeitszeit kein Zuschlag oder ein geringerer Zuschlag als nach Abs. 3a festgesetzt, sind Mehrarbeitsstunden von Teilzeitbeschäftigten im selben Ausmaß zuschlagsfrei bzw. mit dem geringeren Zuschlag abzugelten.“
  * § 19d Abs 3d: „Sind neben dem Zuschlag nach Abs. 3a auch andere gesetzliche oder kollektivvertragliche Zuschläge für diese zeitliche Mehrleistung vorgesehen, gebührt nur der höchste Zuschlag.“
  * § 19d Abs 3e Satz 1: „Abweichend von Abs. 3a kann eine Abgeltung von Mehrarbeitsstunden durch Zeitausgleich vereinbart werden.“
  * § 19d Abs 3e Satz 2: „Der Mehrarbeitszuschlag ist bei der Bemessung des Zeitausgleiches zu berücksichtigen oder gesondert auszuzahlen.“
  * § 19d Abs 3e Satz 3: „Die Abs. 3b bis 3d sind auch auf die Abgeltung durch Zeitausgleich anzuwenden.“
  * § 19d Abs 3e Satz 4: „§ 10 Abs. 2 ist anzuwenden.“
  * § 19d Abs 3f: „Der Kollektivvertrag kann Abweichungen von Abs. 3a bis 3e zulassen.“
  * § 19d Abs 4 Satz 1: „Sofern in Normen der kollektiven Rechtsgestaltung oder Arbeitsverträgen Ansprüche nach dem Ausmaß der Arbeitszeit bemessen werden, ist bei Teilzeitbeschäftigten die regelmäßig geleistete Mehrarbeit zu berücksichtigen, dies insbesondere bei der Bemessung der Sonderzahlungen.“
  * § 19d Abs 6 Satz 1: „Teilzeitbeschäftigte Arbeitnehmer dürfen wegen der Teilzeitarbeit gegenüber vollzeitbeschäftigten Arbeitnehmern nicht benachteiligt werden, es sei denn, sachliche Gründe rechtfertigen eine unterschiedliche Behandlung.“
  * § 19d Abs 6 Satz 2: „Freiwillige Sozialleistungen sind zumindest in jenem Verhältnis zu gewähren, das dem Verhältnis der regelmäßig geleisteten Arbeitszeit zur gesetzlichen oder kollektivvertraglichen Normalarbeitszeit entspricht.“
  * § 19d Abs 6 Satz 3: „Im Streitfall hat der Arbeitgeber zu beweisen, daß eine Benachteiligung nicht wegen der Teilzeitarbeit erfolgt.“
  * § 19d Abs 7: „Durch Kollektivvertrag kann festgelegt werden, welcher Zeitraum für die Berechnung der regelmäßig geleisteten Mehrarbeit (Abs. 4) und für die Berechnung der Sozialleistungen (Abs. 6) heranzuziehen ist.“
  * § 19d Abs 8: „Die Abs. 2 und 3 gelten nicht für Teilzeitbeschäftigungen gemäß Mutterschutzgesetz 1979, BGBl. Nr. 221, Väter-Karenzgesetz, BGBl. Nr. 651/1989, § 13a AVRAG oder vergleichbarer österreichischer Rechtsvorschriften.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. Justiz: ‚AZG §19d‘ 16 Treffer, ‚Arbeitszeitgesetz §19d‘ 0; VwGH: ‚§19d‘ 4; VfGH: 0.

* **OGH 9ObA57/22f** (`ECLI:AT:OGH0002:2022:009OBA00057.22F.0714.000`, außerordentliche Revision zurückgewiesen): Ein Vorbehalt, das
  Ausmaß einseitig zu ändern, war unwirksam. Ob die Schriftform des Abs 2 Gültigkeitsvoraussetzung ist oder nur dem Beweis dient,
  ließ der OGH offen.
* **OLG Innsbruck 13Ra17/25k** (`ECLI:AT:OLG0819:2026:0130RA00017.25K.0218.001`, aufgehoben und zurückverwiesen): Eine Verkürzung ohne
  Schriftform ist nicht wirksam; der Arbeitnehmer kann sich für die Zukunft darauf berufen und seine Leistungsbereitschaft erklären.
* **RS0118331** (`ECLI:AT:OGH0002:2003:RS0118331`): Arbeit ‚nach beiderseitigem Bedarf‘ ist »insoweit unwirksam, als die Vereinbarung
  Ausmaß und Lage der Arbeitszeit von einem völlig der Willkür des Arbeitgebers überlassenen Anbot abhängig macht.«
* **RS0119668** (`ECLI:AT:OGH0002:2004:RS0119668`, 8ObA116/04y): Bei Arbeit nach Bedarf ist »das den Umständen angemessene Ausmaß der
  Arbeitszeit in jenem Umfang anzunehmen ist, der dem normalen Arbeitsbedarf im Zeitpunkt des Vertragsabschlusses entspricht.«
* **RS0116256** (`ECLI:AT:OGH0002:2002:RS0116256`): Die Vereinbarung »kann auch konkludent getroffen werden«.
* **RS0128955** (`ECLI:AT:OGH0002:2013:RS0128955`, 9ObA18/13g): Ohne Gleitzeit ist eine Durchrechnung »über mehr als drei Monate ohne
  kollektivvertragliche Rechtsgestaltung ist nicht geeignet, den Mehrarbeitszuschlag zu vermeiden.«
* **RS0130178** (`ECLI:AT:OGH0002:2015:RS0130178`): Eine Überstundenpauschale ruht in der Elternteilzeit; »Leisten Dienstnehmer während
  der Elternteilzeit jedoch Mehr- und Überstunden, haben sie dafür auch das entsprechende Entgelt zu erhalten.«
* **RS0111976** (`ECLI:AT:OGH0002:1999:RS0111976`): »§ 19d Abs 4 AZG schafft keinen selbständigen Anspruch auf Sonderzahlungen, sondern
  setzt einen solchen Anspruch voraus.«
* **RS0134167** (`ECLI:AT:OGH0002:2022:RS0134167`): »§19d Abs 4 AZG ist zwingendes Recht.«
* **RS0134166** (`ECLI:AT:OGH0002:2022:RS0134166`): Beim Betriebspensionsanspruch ist die Beschränkung auf das Grundgehalt trotz
  regelmäßiger Mehrstunden »eine unzulässige Diskriminierung von Teilzeitbeschäftigten«.
* **RS0129112** (`ECLI:AT:OGH0002:2013:RS0129112`): »Das Arbeitszeitgesetz verbietet die unterschiedliche Behandlung „wegen der
  Teilzeitarbeit“. Differenzierungen aus anderen Gründen sind erlaubt.«
* **RS0129111** (`ECLI:AT:OGH0002:2013:RS0129111`): »Von § 19d Abs 6 AZG sind grundsätzlich die gesamten Entgelt‑ und Arbeitsbedingungen
  erfasst.«
* **RS0127988** (`ECLI:AT:OGH0002:2012:RS0127988`): Teilzeitbeschäftigte dürfen »für die idente Anzahl von Stunden kein geringeres
  Entgelt bekommen dürfen als Vollzeitbeschäftigte.«
* **RS0109526** (`ECLI:AT:OGH0002:1998:RS0109526`): »Der Urlaubsanspruch steht einem Teilzeitarbeiter im Verhältnis zur jährlich zu
  leistenden Arbeit zu.«

Zum VwGH: Ra 2020/08/0042 (17. 11. 2021, Altersteilzeitgeld) und Ro 2021/03/0010 (13. 12. 2021, Kurzarbeit und anwaltliche Ausbildungszeit)
nennen § 19d nach den gelesenen Rechtssätzen nur am Rande (Begriff der Normalarbeitszeit und der Teilzeit); zum Anspruch nach § 19d
ergibt sich daraus nichts.

RS0109525 (Urlaubsausmaß) und RS0128171, RS0116790 (Vorlagen an den EuGH) sind hier nicht modelliert.

## Spannungen

### Mehrarbeitszuschlag erst jenseits der Vollzeitgrenze und das Unionsrecht
**Art:** Unionsrecht

**Wortlaut:** § 19d Abs 3a AZG: „Für Mehrarbeitsstunden gemäß Abs. 3 gebührt ein Zuschlag von 25%.“ Die Überstunde beginnt erst an den
Grenzen der §§ 3 bis 5a, mit einem Zuschlag von 50 %.

**Rechtsprechung:** EuGH 19. Oktober 2023, C-660/20 (Lufthansa CityLine), und 29. Juli 2024, C-184/22 und C-185/22 (KfH Kuratorium für
Dialyse): Gleiche Stundenschwellen für Zusatzvergütungen an Teil- und Vollzeitbeschäftigte sind eine ‚schlechtere‘ Behandlung nach der
Richtlinie 97/81/EG, im zweiten Fall auch mittelbare Geschlechterdiskriminierung möglich. Beide Urteile betreffen deutsches Recht. OGH
dazu: Volltextsuchen nach den Aktenzahlen und nach ‚Mehrarbeitszuschlag Teilzeit‘ 0 Treffer.

**Modell:** Rechnet die österreichischen Sätze. Ob die Stufung 25 % / 50 % und die Ausnahmen der Abs 3b und 3c dem Unionsrecht
genügen, entscheidet das Modell nicht. C-660/20 sagt im zweiten Leitsatz, dass § 4 Nr. 1 und 2 der Rahmenvereinbarung einer solchen
einheitlichen Schwelle für eine Zusatzvergütung »entgegensteht«, die eine besondere Belastung ausgleichen soll. Für den österreichischen Zuschlag
kann das im Einzelfall mehr Anspruch bedeuten, als das Modell rechnet.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 2 Satz 2 sagt nicht, was bei fehlender Schriftform gilt: `offen` (9ObA57/22f offen gelassen).
* Abs 2b sagt nicht, ob der Betrag je übergangener Stelle oder einmal gebührt: bei mehreren `offen`.
* Abs 3a gilt für Mehrarbeit ‚gemäß Abs. 3‘, Abs 8 nimmt die Elternteilzeit von Abs 3 aus. Ob dort ein Zuschlag gebührt: `offen`.
* Abs 3b Z 1 nennt neben dem Kalendervierteljahr einen ‚anderen festgelegten Zeitraum‘. Ist einer festgelegt, zählt er; liegt der
  Ausgleich nur im Kalendervierteljahr, ist es `offen`.
* Abs 3c sagt ‚im selben Ausmaß‘, aber nicht, welche Mehrarbeitsstunden den KV-Satz haben. `minutenMitKvSatz` zählt nur die Zahl (höchstens die
  Differenz zu 40 Stunden); dass es die zuerst geleisteten sind, ist eine Lesart.

## Befunde

* **Befund:** Der Mehrarbeitszuschlag beträgt 25 %, fällt aber bei Ausgleich im Vierteljahr weg (`azg_ausgleich_im_vierteljahr`).
* **Befund:** Ohne Schriftform ist eine vereinbarte Stundenänderung nicht sicher wirksam (`azg_stundenaenderung`).
* **Befund:** Auch im Notfall besteht keine Pflicht zur Mehrarbeit, wenn berücksichtigungswürdige Interessen entgegenstehen
  (`azg_mehrarbeit_pflicht`).

**Annahmen:** Zeiten in Minuten, Entgelt in Cent (abgerundet). Wertungen (Arbeitsbedarf, Interessen, sachliche Gründe) sind Eingaben.
Die Überstunden werden je Woche ohne Durchrechnung und Gleitzeit aus den Tagesminuten gerechnet.

## Nicht modelliert

* @nicht-modelliert p19d/abs2/satz4: erlaubt nur eine Vereinbarung im Voraus; dazu ist nichts zu rechnen
* @nicht-modelliert p19d/abs2b/satz2: andere Ansprüche bleiben unberührt
* @nicht-modelliert p19d/abs4/satz2: Anmerkung zur Aufhebung des Abs 5
* @nicht-modelliert p19d/abs7: der Zeitraum ergibt sich aus dem Kollektivvertrag; die regelmäßige Mehrarbeit ist Eingabe
* Die Elternteilzeit (§ 15h ff MSchG, VKG, § 13a AVRAG) selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19d AZG, OGH RS0128955, RS0130178, RS0129112, OGH 9ObA57/22f | `azg_stundenaenderung`, `azg_mehrarbeit_pflicht`, `azg_ausgleich_im_vierteljahr`, `azg_teilzeit_benachteiligung`

set_option autoImplicit false

namespace AustrianLawLean.AZG.Teilzeit19d

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Dienstplan19b (Verhaeltnis gilt)

/-! ## Abs 1: Wer ist teilzeitbeschäftigt? -/

/-- Die Normalarbeitszeit, mit der verglichen wird, in Minuten je Woche. -/
structure Vergleichszeit where
  /-- Kürzere Normalarbeitszeit nach Kollektivvertrag oder anderer kollektiver Norm. -/
  kollektiv : Option Nat
  /-- Kürzere Normalarbeitszeit aus einer Betriebsvereinbarung, mit Beschäftigten ohne Betriebsrat einzeln vereinbart. -/
  betriebsvereinbarungEinzeln : Option Nat
  deriving Repr

/-- § 19d Abs 1: Die maßgebliche Normalarbeitszeit (gesetzlich 40 Stunden, sonst die kürzere).
    @key p19d/abs1/satz2 -/
def vergleichsMinuten (v : Vergleichszeit) : Nat :=
  min 2400 (min (v.kollektiv.getD 2400) (v.betriebsvereinbarungEinzeln.getD 2400))

/-- § 19d Abs 1: Teilzeit ist, wer im Durchschnitt weniger vereinbart hat.
    @key p19d/abs1/satz1 -/
def istTeilzeit (v : Vergleichszeit) (vereinbartMinutenImDurchschnitt : Nat) : Bool :=
  decide (vereinbartMinutenImDurchschnitt < vergleichsMinuten v)

/-! ## Abs 2: Vereinbarung und Schriftform -/

/-- Wie eine Änderung des Ausmaßes zustande gekommen ist. -/
inductive Form where
  /-- Von beiden unterschrieben (oder gleichwertig). -/
  | unterschrieben
  | ohneUnterschrift
  | muendlich
  | stillschweigend
  deriving DecidableEq, Repr

/-- § 19d Abs 8: Gelten Abs 2 und 3? Nicht für Teilzeit nach MSchG, VKG, § 13a AVRAG oder vergleichbaren Vorschriften.
    @key p19d/abs8 -/
def abs2und3Gelten (elternteilzeitOderGleichgestellt : Bool) : Bool := !elternteilzeitOderGleichgestellt

/-- § 19d Abs 2: Ist eine Änderung des Ausmaßes wirksam? Ohne Vereinbarung nein; ohne Schriftform `offen` (OGH offen gelassen,
    OLG Innsbruck verneint die Wirksamkeit). Bei Festsetzung durch kollektive Norm und bei Elternteilzeit `offen`.
    @key p19d/abs2/satz1
    @key p19d/abs2/satz2 -/
def ausmassAenderungWirksam (tag : Datum) (v : Verhaeltnis) (elternteilzeit kollektivFestgesetzt : Bool) (vereinbart : Wertung)
    (form : Form) : Wertung :=
  if gilt tag v .p19d != .ja || !abs2und3Gelten elternteilzeit || kollektivFestgesetzt then .offen
  else .und vereinbart (match form with | .unterschrieben => .ja | _ => .offen)

/-- § 19d Abs 2 Satz 3: Für die Änderung der Lage gilt § 19c Abs 2 und 3.
    @key p19d/abs2/satz3 -/
def lageAenderung (tag : Datum) (v : Verhaeltnis) (elternteilzeit : Bool) (a : Dienstplan19b.Aenderung) : Dienstplan19b.Ergebnis :=
  Dienstplan19b.einseitigeAenderung tag v (!abs2und3Gelten elternteilzeit) a

/-! ## Abs 2a und 2b: Information über freie Stellen -/

/-- Wie informiert wurde. -/
inductive Information where
  | einzeln
  | allgemeinImBetrieb (geeigneteStelle leichtZugaenglich : Bool)
  | elektronisch (geeignet : Bool)
  | telekommunikation (geeignet : Bool)
  | keine
  deriving DecidableEq, Repr

/-- § 19d Abs 2a: Genügt die Information?
    @key p19d/abs2a/satz2 -/
def informiert : Information → Bool
  | .einzeln => true
  | .allgemeinImBetrieb s z => s && z
  | .elektronisch g | .telekommunikation g => g
  | .keine => false

/-- Eine ausgeschriebene Stelle im Betrieb. -/
structure Stelle where
  freiWerdend : Bool
  neu : Bool
  /-- Die Stelle ist ausgeschrieben; Abs 2a knüpft die Information an die Ausschreibung. -/
  ausgeschrieben : Bool
  /-- Kann zu einem höheren Arbeitszeitausmaß führen. -/
  hoeheresAusmass : Wertung
  information : Information
  deriving Repr

def neuFassungTag : Datum := ⟨2024, 1, 1⟩

/-- § 19d Abs 2a: Ist die Pflicht zur Information verletzt? Ohne Ausschreibung (die Norm sagt dazu nichts) `offen`, bei bloß neuen Stellen
    vor 1. Jänner 2024 `offen` (die Information bei frei werdenden gibt es schon seit 1. Jänner 2016), ebenso, wenn Abschnitt 6a
    nicht gilt (also auch vor 1. September 2018).
    @key p19d/abs2a/satz1 -/
def informationVerletzt (tag : Datum) (v : Verhaeltnis) (s : Stelle) : Wertung :=
  if gilt tag v .p19d != .ja then .offen
  else if !s.freiWerdend && s.neu && Datum.lt tag neuFassungTag then .offen
  else .und (.ofBool (s.freiWerdend || s.neu))
      (.und s.hoeheresAusmass (.und (.ofBool (!informiert s.information)) (if s.ausgeschrieben then .ja else .offen)))

/-- Der Schadenersatz nach Abs 2b. -/
inductive Ersatz where
  | cent (betrag : Nat)
  | offen
  deriving DecidableEq, Repr

/-- § 19d Abs 2b: 100 Euro. Wenn Abschnitt 6a nicht gilt, bei mehreren übergangenen Stellen, abweichendem Kollektivvertrag und vor dem
    1. Jänner 2024 `offen`. Andere Ansprüche bleiben daneben möglich.
    @key p19d/abs2b/satz1
    @key p19d/abs2b/satz3 -/
def schadenersatz (tag : Datum) (v : Verhaeltnis) (uebergangeneStellen : Nat) (kvRegeltAnderes : Bool) : Ersatz :=
  if gilt tag v .p19d != .ja || Datum.lt tag neuFassungTag || kvRegeltAnderes then .offen
  else match uebergangeneStellen with
    | 0 => .cent 0
    | 1 => .cent 10000
    | _ => .offen

/-! ## Abs 3: Muss Mehrarbeit geleistet werden? -/

/-- Die Lage bei einer verlangten Mehrarbeit. -/
structure Verlangen where
  /-- Z 1: Gesetz, kollektive Norm oder Arbeitsvertrag sehen Mehrarbeit vor. -/
  vorgesehen : Wertung
  erhoehterBedarf : Wertung
  /-- Vor- und Abschlussarbeiten (§ 8). -/
  vorUndAbschlussarbeiten : Wertung
  /-- Z 3: Berücksichtigungswürdige Interessen stehen entgegen. -/
  interessenEntgegen : Wertung
  notfall : Ueberstunden7.Notfall
  deriving Repr

/-- § 19d Abs 3: Verpflichtung nur, soweit Z 1 und Z 2 und Z 3; im Fall des § 20 Abs 1 fallen nur Z 1 und 2 weg. `nein` heißt: nicht
    aus § 19d. Elternteilzeit und Verhältnisse außerhalb des Abschnitts: `offen`.
    @key p19d/abs3/satz1
    @key p19d/abs3/z1
    @key p19d/abs3/z2
    @key p19d/abs3/z3 -/
def mehrarbeitPflicht (tag : Datum) (v : Verhaeltnis) (elternteilzeit : Bool) (w : Verlangen) : Wertung :=
  if gilt tag v .p19d != .ja || !abs2und3Gelten elternteilzeit then .offen
  else .und (.oder (Ueberstunden7.paragraf20 w.notfall) (.und w.vorgesehen (.oder w.erhoehterBedarf w.vorUndAbschlussarbeiten)))
    (.nicht w.interessenEntgegen)

/-! ## Mehrarbeit oder Überstunde -/

def summe (l : List Nat) : Nat := l.foldl (· + ·) 0

/-- Überstundenminuten einer Woche ohne Durchrechnung: was über die Tagesgrenze geht, und vom Rest, was über 40 Stunden geht. -/
def ueberstundenMinuten (tagesgrenze : Nat) (tage : List Nat) : Nat :=
  let taeglich := summe (tage.map (· - tagesgrenze))
  taeglich + (summe tage - taeglich - 2400)

/-- Mehrarbeit einer Woche: über das Vereinbarte hinaus, soweit keine Überstunde. -/
def mehrarbeitMinuten (tagesgrenze vereinbart : Nat) (tage : List Nat) : Nat :=
  summe tage - ueberstundenMinuten tagesgrenze tage - vereinbart

/-! ## Abs 3a bis 3f: Zuschlag -/

/-- Entfällt der Zuschlag, weil die Stunden 1:1 ausgeglichen werden? Kalendervierteljahr. -/
def selbesVierteljahr (a b : Datum) : Bool := a.jahr == b.jahr && (a.monat - 1) / 3 == (b.monat - 1) / 3

/-- § 19d Abs 3b Z 1: Ausgleich 1:1 im Kalendervierteljahr des Anfallens oder in einem anderen festgelegten Zeitraum von drei Monaten
    (`beginn` = Beginn dieses Zeitraums). Ein Ausgleich vor dem Anfallen ist `offen`. Setzt voraus, dass Abschnitt 6a gilt.
    @key p19d/abs3b/z1 -/
def ausgleichImDreimonatszeitraum (angefallen ausgeglichen : Datum) (einsZuEins : Bool) (beginn : Option Datum) : Wertung :=
  if !einsZuEins then .nein
  else if Datum.lt ausgeglichen angefallen then .offen
  else match beginn with
    | none => .ofBool (selbesVierteljahr angefallen ausgeglichen)
    | some b =>
      let ende := Datum.plusMonate b 3
      if Datum.le b angefallen && Datum.lt angefallen ende && Datum.le b ausgeglichen && Datum.lt ausgeglichen ende then .ja
      else if selbesVierteljahr angefallen ausgeglichen then .offen
      else .nein

/-- § 19d Abs 3b Z 2: Bei Gleitzeit zuschlagspflichtig ist nur, was die vereinbarte Zeit der Periode übersteigt und nicht nach der
    Gleitzeitvereinbarung übertragen werden darf (§ 6 Abs 1a). Reine Rechnung; setzt voraus, dass Abschnitt 6a gilt.
    @key p19d/abs3b/z2/satz1
    @key p19d/abs3b/z2/satz2 -/
def gleitzeitZuschlagspflichtig (geleistet vereinbartInDerPeriode uebertragbar : Nat) : Nat :=
  geleistet - vereinbartInDerPeriode - uebertragbar

/-- § 19d Abs 3c: Wie viele Mehrarbeitsminuten einer Woche den geringeren Satz des Kollektivvertrags haben (bei kürzerer KV-Zeit und
    Satz unter 25 %). `kvProzent` 0 heißt zuschlagsfrei. Reine Rechnung; setzt voraus, dass Abschnitt 6a gilt. Dass es die zuerst
    geleisteten Stunden sind, ist eine Lesart (siehe Dateikopf).
    @key p19d/abs3c -/
def minutenMitKvSatz (kvNormalzeit kvProzent mehrarbeit : Nat) : Nat :=
  if kvNormalzeit < 2400 && kvProzent < 25 then min mehrarbeit (2400 - kvNormalzeit) else 0

/-- § 19d Abs 3a, 3b, 3d, 3f: Der Satz in Prozent. `frei`: eine Ausnahme des Abs 3b trifft zu; `kvNach3f`: der Kollektivvertrag weicht
    ab; `andere`: weitere gesetzliche oder kollektivvertragliche Zuschläge für dieselbe Stunde. Nur der höchste gebührt (auch neben dem
    abweichenden KV-Satz; ein anderer Zuschlag ab 25 % steht auch bei offener Ausnahme fest). `none` = `offen`, auch wenn Abschnitt 6a
    nicht gilt.
    @key p19d/abs3a/satz1
    @key p19d/abs3b/satz1
    @key p19d/abs3d
    @key p19d/abs3f -/
def zuschlagProzent (tag : Datum) (v : Verhaeltnis) (elternteilzeit : Bool) (frei : Wertung) (kvNach3f : Option Nat)
    (andere : List Nat) : Option Nat :=
  if gilt tag v .p19d != .ja || elternteilzeit then none
  else match kvNach3f with
    | some p => some (andere.foldl max p)
    | none =>
      match frei with
      | .ja => some (andere.foldl max 0)
      | .nein => some (andere.foldl max 25)
      | .offen => if 25 ≤ andere.foldl max 0 then some (andere.foldl max 0) else none

/-- § 19d Abs 3a Satz 2 mit § 10 Abs 3: Zuschlag vom Normallohn je Stunde, in Cent (abgerundet). Reine Rechnung; setzt voraus, dass
    Abschnitt 6a gilt.
    @key p19d/abs3a/satz2 -/
def zuschlagCent (normallohnJeStundeCent minuten prozent : Nat) : Nat := normallohnJeStundeCent * minuten * prozent / 6000

/-- § 19d Abs 3e: Geld oder Zeitausgleich, nach § 10 Abs 2 AZG. Setzt voraus, dass Abschnitt 6a gilt.
    @key p19d/abs3e/satz1
    @key p19d/abs3e/satz4 -/
def abgeltungsart (vereinbarung kv bv : Option AZG.Arbeitszeit.Abgeltung) : AZG.Arbeitszeit.Abgeltung := AZG.Arbeitszeit.abgeltungOhneWahl vereinbarung kv bv

/-- § 19d Abs 3e Satz 2 und 3: Zeitausgleich in Minuten und gesondert zu zahlende Cent. Der Satz `prozent` kommt aus Abs 3b bis 3d. Reine Rechnung;
    setzt voraus, dass Abschnitt 6a gilt.
    @key p19d/abs3e/satz2
    @key p19d/abs3e/satz3 -/
def zeitausgleich (zuschlagInZeit : Bool) (normallohnJeStundeCent minuten prozent : Nat) : Nat × Nat :=
  if zuschlagInZeit then (minuten + minuten * prozent / 100, 0) else (minuten, zuschlagCent normallohnJeStundeCent minuten prozent)

/-! ## Abs 4 und 6: Sonderzahlungen und Gleichbehandlung -/

/-- § 19d Abs 4: Die Stunden, nach denen ein bestehender Anspruch (etwa auf Sonderzahlungen) bemessen wird. `none`: es gibt keinen
    Anspruch, der nach dem Ausmaß bemessen wird (Abs 4 schafft keinen, RS0111976), oder Abschnitt 6a gilt nicht.
    @key p19d/abs4/satz1 -/
def bemessungsMinuten (tag : Datum) (v : Verhaeltnis) (anspruchNachArbeitszeit : Bool) (vereinbart regelmaessigeMehrarbeit : Nat) :
    Option Nat :=
  if gilt tag v .p19d != .ja then none
  else if anspruchNachArbeitszeit then some (vereinbart + regelmaessigeMehrarbeit) else none

/-- § 19d Abs 6 Satz 1 und 3: Verbotene Benachteiligung. `arbeitgeberBeweistAnderenGrund`: die Behandlung erfolgt nicht wegen der
    Teilzeit (Beweislast beim Arbeitgeber).
    @key p19d/abs6/satz1
    @key p19d/abs6/satz3 -/
def verboteneBenachteiligung (tag : Datum) (v : Verhaeltnis) (schlechter sachlicheGruende : Wertung)
    (arbeitgeberBeweistAnderenGrund : Bool) : Wertung :=
  if gilt tag v .p19d != .ja then .offen
  else .und schlechter (.und (.nicht sachlicheGruende) (.ofBool (!arbeitgeberBeweistAnderenGrund)))

/-- § 19d Abs 6 Satz 2: Freiwillige Sozialleistungen mindestens im Verhältnis der regelmäßig geleisteten zur Normalarbeitszeit,
    auf volle Cent aufgerundet. `none`: Abschnitt 6a gilt nicht oder keine Normalarbeitszeit angegeben.
    @key p19d/abs6/satz2 -/
def sozialleistungMindestCent (tag : Datum) (v : Verhaeltnis) (vollCent regelmaessig normal : Nat) : Option Nat :=
  if gilt tag v .p19d != .ja || normal == 0 then none
  else some ((vollCent * regelmaessig + (normal - 1)) / normal)

/-! ## Sätze -/

def kvVergleich : Vergleichszeit := ⟨some 2310, none⟩

/-- **Satz:** Teilzeit gemessen an der KV-Zeit von 38,5 Stunden, sonst an 40. -/
theorem azg_teilzeit_grenze :
    istTeilzeit kvVergleich 2309 = true ∧ istTeilzeit kvVergleich 2310 = false ∧ istTeilzeit ⟨none, none⟩ 2399 = true ∧
    istTeilzeit ⟨none, none⟩ 2400 = false ∧ istTeilzeit ⟨none, some 2280⟩ 2290 = false := by
  decide

/-- **Satz:** Ohne Vereinbarung keine Änderung, ohne Schriftform offen. -/
theorem azg_stundenaenderung :
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ Dienstplan19b.muster false false .ja .unterschrieben = .ja ∧
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ Dienstplan19b.muster false false .nein .unterschrieben = .nein ∧
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ Dienstplan19b.muster false false .ja .muendlich = .offen ∧
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ Dienstplan19b.muster false false .ja .ohneUnterschrift = .offen ∧
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ Dienstplan19b.muster false false .nein .stillschweigend = .nein ∧
    ausmassAenderungWirksam ⟨2027, 1, 1⟩ Dienstplan19b.muster true false .ja .unterschrieben = .offen := by
  decide +kernel

/-- **Satz:** Mehrarbeit nur bei Z 1, Z 2 und Z 3; im Notfall fallen nur Z 1 und 2 weg. -/
theorem azg_mehrarbeit_pflicht :
    let kein : Ueberstunden7.Notfall := ⟨.nein, .nein, .nein, .nein, .nein, .nein, .nein⟩
    let not' : Ueberstunden7.Notfall := ⟨.ja, .ja, .ja, .ja, .nein, .nein, .nein⟩
    let w : Verlangen := ⟨.ja, .ja, .nein, .nein, kein⟩
    mehrarbeitPflicht ⟨2027, 1, 1⟩ Dienstplan19b.muster false w = .ja ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ Dienstplan19b.muster false { w with vorgesehen := .nein } = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ Dienstplan19b.muster false { w with erhoehterBedarf := .nein } = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ Dienstplan19b.muster false
      { w with erhoehterBedarf := .nein, vorUndAbschlussarbeiten := .ja } = .ja ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ Dienstplan19b.muster false { w with interessenEntgegen := .ja } = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ Dienstplan19b.muster false { w with vorgesehen := .nein, notfall := not' } = .ja ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ Dienstplan19b.muster false
      { w with interessenEntgegen := .ja, notfall := not' } = .nein ∧
    mehrarbeitPflicht ⟨2027, 1, 1⟩ Dienstplan19b.muster true w = .offen := by
  decide +kernel

/-- **Satz:** Über 8 Stunden am Tag oder 40 in der Woche ist Überstunde, nicht Mehrarbeit. -/
theorem azg_mehrarbeit_oder_ueberstunde :
    mehrarbeitMinuten 480 1200 [360, 360, 360, 360] = 240 ∧ ueberstundenMinuten 480 [360, 360, 360, 360] = 0 ∧
    ueberstundenMinuten 480 [600, 240, 240] = 120 ∧ mehrarbeitMinuten 480 900 [600, 240, 240] = 60 ∧
    ueberstundenMinuten 480 [480, 480, 480, 480, 480, 120] = 120 ∧
    mehrarbeitMinuten 480 1200 [480, 480, 480, 480, 480, 120] = 1200 := by
  decide

/-- **Satz:** Ausgleich im selben Vierteljahr lässt den Zuschlag entfallen, im nächsten nicht. -/
theorem azg_ausgleich_im_vierteljahr :
    ausgleichImDreimonatszeitraum ⟨2027, 1, 1⟩ ⟨2027, 3, 31⟩ true none = .ja ∧
    ausgleichImDreimonatszeitraum ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ true none = .nein ∧
    ausgleichImDreimonatszeitraum ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ false none = .nein ∧
    ausgleichImDreimonatszeitraum ⟨2027, 2, 15⟩ ⟨2027, 5, 14⟩ true (some ⟨2027, 2, 15⟩) = .ja ∧
    ausgleichImDreimonatszeitraum ⟨2027, 2, 15⟩ ⟨2027, 5, 15⟩ true (some ⟨2027, 2, 15⟩) = .nein ∧
    ausgleichImDreimonatszeitraum ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ true (some ⟨2027, 2, 1⟩) = .offen ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .ja none [] = some 0 ∧ zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .nein none [] = some 25 ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .nein none [100] = some 100 ∧ zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .ja none [50] = some 50 ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .nein (some 0) [] = some 0 ∧ zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster true .nein none [] = none ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .offen none [] = none ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .nein (some 50) [100] = some 100 ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .offen none [100] = some 100 ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .offen none [24] = none ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .offen none [20] = none ∧
    zuschlagProzent ⟨2027, 1, 1⟩ Dienstplan19b.muster false .offen none [25] = some 25 ∧
    zuschlagProzent ⟨2027, 1, 1⟩ ⟨.landGemeindeOderVerband, [], []⟩ false .nein none [] = none ∧
    ausgleichImDreimonatszeitraum ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ true none = .offen := by
  decide +kernel

/-- **Satz:** KV-Zeit 38,5 Stunden: die ersten 90 Minuten bekommen den KV-Satz. Zuschlag und Zeitausgleich rechnen. -/
theorem azg_kv_differenz :
    minutenMitKvSatz 2310 0 240 = 90 ∧ minutenMitKvSatz 2310 0 60 = 60 ∧ minutenMitKvSatz 2310 25 240 = 0 ∧
    minutenMitKvSatz 2400 0 240 = 0 ∧ zuschlagCent 1600 120 25 = 800 ∧
    zeitausgleich true 1600 240 25 = (300, 0) ∧ zeitausgleich false 1600 240 25 = (240, 1600) ∧
    gleitzeitZuschlagspflichtig 4900 4800 120 = 0 ∧ gleitzeitZuschlagspflichtig 4950 4800 120 = 30 ∧
    abgeltungsart none none none = .geld ∧ abgeltungsart (some .zeitausgleich) none none = .zeitausgleich := by
  decide

/-- **Satz:** 100 Euro erst ab 2024, bei mehreren Stellen offen. -/
theorem azg_stellen_information :
    let m := Dienstplan19b.muster
    let gemeinde : Verhaeltnis := ⟨.landGemeindeOderVerband, [], []⟩
    schadenersatz ⟨2024, 1, 1⟩ m 1 false = .cent 10000 ∧ schadenersatz ⟨2023, 12, 31⟩ m 1 false = .offen ∧
    schadenersatz ⟨2027, 1, 1⟩ m 2 false = .offen ∧ schadenersatz ⟨2027, 1, 1⟩ m 1 true = .offen ∧
    schadenersatz ⟨2027, 1, 1⟩ gemeinde 1 false = .offen ∧
    informationVerletzt ⟨2027, 1, 1⟩ m ⟨false, true, true, .ja, .keine⟩ = .ja ∧
    informationVerletzt ⟨2027, 1, 1⟩ m ⟨false, true, true, .ja, .allgemeinImBetrieb true true⟩ = .nein ∧
    informationVerletzt ⟨2027, 1, 1⟩ m ⟨true, false, true, .ja, .allgemeinImBetrieb true false⟩ = .ja ∧
    informationVerletzt ⟨2027, 1, 1⟩ m ⟨true, false, true, .nein, .keine⟩ = .nein ∧
    informationVerletzt ⟨2027, 1, 1⟩ m ⟨true, false, false, .ja, .keine⟩ = .offen ∧
    informationVerletzt ⟨2027, 1, 1⟩ gemeinde ⟨true, false, true, .ja, .keine⟩ = .offen ∧
    informationVerletzt ⟨2023, 6, 1⟩ m ⟨false, true, true, .ja, .keine⟩ = .offen ∧
    informationVerletzt ⟨2018, 9, 1⟩ m ⟨true, false, true, .ja, .keine⟩ = .ja ∧
    informationVerletzt ⟨2018, 8, 31⟩ m ⟨true, false, true, .ja, .keine⟩ = .offen ∧
    informationVerletzt ⟨2023, 12, 31⟩ m ⟨true, true, true, .ja, .keine⟩ = .ja ∧
    informationVerletzt ⟨2023, 6, 1⟩ m ⟨false, false, true, .ja, .keine⟩ = .nein := by
  decide +kernel

/-- **Satz:** Schlechter ohne sachlichen Grund ist verboten, außer der Arbeitgeber beweist einen anderen Grund. -/
theorem azg_teilzeit_benachteiligung :
    let t : Datum := ⟨2027, 1, 1⟩
    let m := Dienstplan19b.muster
    let gemeinde : Verhaeltnis := ⟨.landGemeindeOderVerband, [], []⟩
    verboteneBenachteiligung t m .ja .nein false = .ja ∧ verboteneBenachteiligung t m .ja .ja false = .nein ∧
    verboteneBenachteiligung t m .ja .nein true = .nein ∧ verboteneBenachteiligung t m .nein .nein false = .nein ∧
    verboteneBenachteiligung t m .ja .offen false = .offen ∧ verboteneBenachteiligung t gemeinde .ja .nein false = .offen ∧
    sozialleistungMindestCent t m 10000 1200 2400 = some 5000 ∧ sozialleistungMindestCent t m 10000 1000 2400 = some 4167 ∧
    sozialleistungMindestCent t m 10000 1000 0 = none ∧ sozialleistungMindestCent t gemeinde 10000 1200 2400 = none ∧
    bemessungsMinuten t m true 1200 120 = some 1320 ∧ bemessungsMinuten t m false 1200 120 = none ∧
    bemessungsMinuten t gemeinde true 1200 120 = none := by
  decide +kernel

/-- **Satz:** Grenzfälle der Vergleichszeit, der Lage, der Information, der Mehrarbeit und des Zuschlags. -/
theorem azg_teilzeit_grenzfaelle :
    vergleichsMinuten ⟨none, none⟩ = 2400 ∧ vergleichsMinuten ⟨some 2500, none⟩ = 2400 ∧
    vergleichsMinuten ⟨none, some 2500⟩ = 2400 ∧ vergleichsMinuten ⟨some 2500, some 2500⟩ = 2400 ∧
    lageAenderung ⟨2027, 3, 1⟩ Dienstplan19b.muster false Dienstplan19b.musterAenderung = .zulaessig ∧
    lageAenderung ⟨2027, 3, 1⟩ Dienstplan19b.muster true Dienstplan19b.musterAenderung = .offen ∧
    informiert .einzeln = true ∧
    informationVerletzt neuFassungTag Dienstplan19b.muster ⟨false, true, true, .ja, .keine⟩ = .ja ∧
    schadenersatz ⟨2027, 1, 1⟩ Dienstplan19b.muster 0 false = .cent 0 ∧ ueberstundenMinuten 480 [600, 600, 600, 600, 60] = 480 ∧
    selbesVierteljahr ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = true ∧ selbesVierteljahr ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = false ∧
    selbesVierteljahr ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = true ∧ selbesVierteljahr ⟨2027, 4, 1⟩ ⟨2027, 5, 1⟩ = true ∧
    selbesVierteljahr ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = false ∧
    ausgleichImDreimonatszeitraum ⟨2027, 5, 1⟩ ⟨2027, 3, 1⟩ true (some ⟨2027, 2, 1⟩) = .offen ∧
    ausgleichImDreimonatszeitraum ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ true (some ⟨2027, 2, 1⟩) = .ja ∧
    ausgleichImDreimonatszeitraum ⟨2027, 4, 30⟩ ⟨2027, 5, 1⟩ true (some ⟨2027, 2, 1⟩) = .offen ∧
    minutenMitKvSatz 2399 24 100 = 1 ∧ minutenMitKvSatz 2400 24 100 = 0 ∧ minutenMitKvSatz 2398 24 100 = 2 ∧
    zuschlagCent 6000 1000 100 = 100000 ∧ zeitausgleich true 1600 1000 100 = (2000, 0) ∧
    abgeltungsart none (some .zeitausgleich) (some .geld) = .zeitausgleich ∧
    abgeltungsart none none (some .zeitausgleich) = .zeitausgleich ∧
    sozialleistungMindestCent ⟨2027, 1, 1⟩ Dienstplan19b.muster 2400 1 2400 = some 1 ∧
    sozialleistungMindestCent ⟨2027, 1, 1⟩ Dienstplan19b.muster 2401 1 2400 = some 2 := by
  decide +kernel

end AustrianLawLean.AZG.Teilzeit19d
