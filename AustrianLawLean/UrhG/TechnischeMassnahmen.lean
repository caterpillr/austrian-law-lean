import AustrianLawLean.MarkSchG.Ansprueche
import AustrianLawLean.Grundlagen.Wertung

/-!
# Urheberrecht: Schutz von Computerprogrammen, technischen Maßnahmen und Kennzeichnungen (§§ 90b bis 90d UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 90b (`NOR40041653`), § 90c (`NOR40241422`),
§ 90d (`NOR40041655`).

Zitate:
* **§ 90b Satz 1 UrhG:** „Der Inhaber eines auf dieses Gesetz gegründeten Ausschließungsrechts an einem Computerprogramm, der sich technischer Mechanismen zum Schutz
  dieses Programms bedient, kann auf Unterlassung und Beseitigung des dem Gesetz widerstreitenden Zustands klagen, wenn Mittel in Verkehr gebracht oder zu
  Erwerbszwecken besessen werden, die allein dazu bestimmt sind, die unerlaubte Beseitigung oder Umgehung dieser technischen Mechanismen zu erleichtern.“
* **§ 90c Abs 5 UrhG:** „Die Abs. 1 bis 4 gelten nicht mit Beziehung auf Rechte an Computerprogrammen.“
* **§ 90c Abs 6 Schlussteil UrhG:** „Vereinbarungen zum Ausschluss dieser Verpflichtung sind unwirksam.“
* **§ 90d Abs 2 UrhG:** „Der Anspruch nach Abs. 1 besteht nur gegen Personen, die die angeführten Handlungen unbefugt und wissentlich vornehmen, wobei ihnen bekannt
  ist oder den Umständen nach bekannt sein muss, dass sie dadurch die Verletzung eines auf dieses Gesetz gegründeten Ausschließungsrechtes veranlassen, ermöglichen,
  erleichtern oder verschleiern.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§§ 90b und 90d seit 1. Juli 2003, § 90c in dieser Fassung seit 1. Jänner 2022 (Abs 6 bis 8 in der Fassung 2018 seit 12. Oktober 2018, § 116 Abs 12). Für die
entsprechende Anwendung der §§ 81, 82, 85, 87, 87a, 88, 89 und 90 gelten die Module zu diesen Bestimmungen; welche Ansprüche
die Verweisungen nennen, sagt `verweisungNennt`.

## Rechtsprechung

`ris.py judikatur "UrhG §90b" --gericht Justiz` (ebenso §§ 90c, 90d): keine Rechtssätze verzeichnet. Das heißt nur, dass unter dieser Norm nichts verzeichnet ist.

## Spannungen

**Wortlaut**
* § 90c Abs 1 Z 2 nennt Umgehungsmittel, die „hergestellt, eingeführt, verbreitet, verkauft, vermietet und zu kommerziellen Zwecken besessen werden“. Ob jede dieser
  Handlungen für sich genügt, ist nach dem Wortlaut („und“) nicht sicher. Lesart: Jede einzelne genügt; beim Besitz nur zu kommerziellen Zwecken.

**Annahmen:** Ob eine Maßnahme wirksam ist, Mittel allein der Umgehung dienen, jemand die Zielrichtung kennen musste oder eine Begünstigung unverzüglich gewährt
wird, sind Wertungen.

## Nicht modelliert

* @nicht-modelliert 10001848/p90c/abs6/s1: Ein vertraglicher Ausschluss der Pflicht ist unwirksam; `mittelBereitzustellen` hat dafür keine Eingabe.
* @nicht-modelliert 10001848/p90c/abs8: Zur Erfüllung angewandte Maßnahmen sind selbst geschützt; dafür gilt `massnahmenschutz`.
* Die Rechtsfolge des Verstoßes gegen § 91 für diese Fälle: `UrhG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 90b, 90c, 90d UrhG | `programmschutz_beispiele`, `massnahmen_beispiele`, `kennzeichnung_beispiele`, `verweisung_beispiele`

namespace AustrianLawLean.UrhG.TechnischeMassnahmen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-- § 90b Satz 1: Unterlassung und Beseitigung wegen Umgehungsmitteln für ein Computerprogramm.
    @key 10001848/p90b/t1/satz1 -/
def programmschutz (inhaberEinesAusschliessungsrechts technischerMechanismus inVerkehrOderZuErwerbszweckenBesessen alleinZurUmgehungBestimmt : Wertung) :
    Anspruchsfolge :=
  folgtWenn (und inhaberEinesAusschliessungsrechts (und technischerMechanismus (und inVerkehrOderZuErwerbszweckenBesessen alleinZurUmgehungBestimmt)))

/-- Wodurch die Kontrolle erfolgt (§ 90c Abs 2 Satz 2). -/
inductive Kontrolle where
  | zugangskontrolle
  | schutzmechanismus
  | vervielfaeltigungskontrolle
  | keine
  deriving DecidableEq, Repr

/-- § 90c Abs 2: Ist es eine wirksame technische Maßnahme? Bestimmt, die Rechtsverletzung im normalen Betrieb zu verhindern oder einzuschränken, das Schutzziel
    sicherstellend, und durch Zugangskontrolle, Schutzmechanismus oder Vervielfältigungskontrolle.
    @key 10001848/p90c/abs2/satz1
    @key 10001848/p90c/abs2/satz2
    @key 10001848/p90c/abs2/z1
    @key 10001848/p90c/abs2/z2
    @key 10001848/p90c/abs2/z3 -/
def wirksameMassnahme (bestimmtZurVerhinderung stelltSchutzzielSicher : Wertung) (k : Kontrolle) : Wertung :=
  und bestimmtZurVerhinderung (und stelltSchutzzielSicher (ofBool (k != .keine)))

/-- § 90c Abs 3: Umgehungsmittel oder Umgehungsdienstleistung: beworben mit dem Ziel der Umgehung, oder sonst nur begrenzter Nutzen, oder hauptsächlich dafür entworfen.
    @key 10001848/p90c/abs3/satz1
    @key 10001848/p90c/abs3/z1
    @key 10001848/p90c/abs3/z2
    @key 10001848/p90c/abs3/z3 -/
def umgehungsmittel (beworbenZurUmgehung nurBegrenzterZweckDaneben hauptsaechlichZurUmgehung : Wertung) : Wertung :=
  oder beworbenZurUmgehung (oder nurBegrenzterZweckDaneben hauptsaechlichZurUmgehung)

/-- Die Handlungen des § 90c Abs 1 Z 2. -/
inductive HandlungZ2 where
  | herstellen
  | einfuehren
  | verbreiten
  | verkaufen
  | vermieten
  | besitzen (zuKommerziellenZwecken : Wertung)
  | andere
  deriving DecidableEq, Repr

def HandlungZ2.erfuellt : HandlungZ2 → Wertung
  | .besitzen k => k
  | .andere => nein
  | _ => ja

/-- Wie gegen die Maßnahme vorgegangen wird (§ 90c Abs 1). -/
inductive Handlung90c where
  /-- Z 1: Umgehung durch eine Person, die weiß oder wissen muss, dass sie dieses Ziel verfolgt. -/
  | umgehen (bekanntOderBekanntSeinMuss : Wertung)
  /-- Z 2: Umgehungsmittel herstellen, einführen, verbreiten, verkaufen, vermieten oder zu kommerziellen Zwecken besitzen. -/
  | mittelHandel (umgehungsmittel : Wertung) (h : HandlungZ2)
  /-- Z 3: Werben für Verkauf oder Vermietung von Umgehungsmitteln. -/
  | werben (umgehungsmittel : Wertung)
  /-- Z 4: Umgehungsdienstleistungen erbringen. -/
  | dienstleistung (umgehungsdienstleistung : Wertung)
  deriving DecidableEq, Repr

/-- Liegt der Tatbestand einer Ziffer vor? -/
def Handlung90c.erfuellt : Handlung90c → Wertung
  | .umgehen k => k
  | .mittelHandel m h => und m h.erfuellt
  | .werben m => m
  | .dienstleistung d => d

/-- § 90c Abs 1 und 5: Unterlassung und Beseitigung; nicht für Rechte an Computerprogrammen.
    @key 10001848/p90c/abs1/satz1
    @key 10001848/p90c/abs1/z1
    @key 10001848/p90c/abs1/z2
    @key 10001848/p90c/abs1/z3
    @key 10001848/p90c/abs1/z4
    @key 10001848/p90c/abs5 -/
def massnahmenschutz (inhaberEinesAusschliessungsrechts wirksameMassnahmeVerwendet computerprogramm : Wertung) (h : Handlung90c) : Anspruchsfolge :=
  match computerprogramm with
  | .ja => .ausgeschlossen
  | cp => match und inhaberEinesAusschliessungsrechts (und wirksameMassnahmeVerwendet h.erfuellt), cp with
    | .ja, .nein => .besteht
    | .nein, _ => .nichtAusDieser
    | _, _ => .offen

/-- Die begünstigten Nutzungen des § 90c Abs 6. -/
inductive Beguenstigung where
  /-- § 42 Abs 7 (Kulturerbe, Sammlungen). -/
  | kulturerbeSammlungen
  /-- § 42d (Menschen mit Behinderungen). -/
  | behinderte
  /-- § 42g (digitale Nutzungen im Unterricht). -/
  | unterricht
  /-- § 42h (Text- und Data-Mining). -/
  | textUndDataMining
  /-- Andere freie Nutzungen, etwa die Privatkopie. -/
  | andere
  deriving DecidableEq, Repr

/-- § 90c Abs 6: Muss der Rechtsinhaber, der eine technische Maßnahme verwendet, die Mittel zur Verfügung stellen? Wenn die Begünstigung eine der vier ist und der
    Begünstigte rechtmäßig Zugang hat. Für andere
    Nutzungen, etwa die Privatkopie, nennt Abs 6 nichts.
    @key 10001848/p90c/abs6/satz1
    @key 10001848/p90c/abs6/z1
    @key 10001848/p90c/abs6/z2
    @key 10001848/p90c/abs6/z3
    @key 10001848/p90c/abs6/z4 -/
def mittelBereitzustellen (b : Beguenstigung) (inhaberEinesAusschliessungsrechts verwendetMassnahme rechtmaessigerZugang nutzungErfuelltSchranke : Wertung) :
    Anspruchsfolge :=
  match b with
  | .andere => .nichtAusDieser
  | _ => folgtWenn (und (und inhaberEinesAusschliessungsrechts verwendetMassnahme) (und rechtmaessigerZugang nutzungErfuelltSchranke))

/-- § 90c Abs 7: Der Begünstigte kann die Mittel verlangen, wenn gegen Abs 6 verstoßen wird.
    @key 10001848/p90c/abs7 -/
def begehrenDesBeguenstigten (pflicht : Anspruchsfolge) (verstossen : Wertung) : Anspruchsfolge :=
  match pflicht with
  | .besteht => folgtWenn verstossen
  | a => a

/-- § 90d Abs 3: Ist es eine Kennzeichnung? Elektronisch, mit dem Stück verbunden oder mit der Wiedergabe gesendet, und mit Bezeichnung (alle vom Rechtsinhaber) oder
    Nutzungsbedingungen.
    @key 10001848/p90d/abs3/satz1
    @key 10001848/p90d/abs3/z1
    @key 10001848/p90d/abs3/z2
    @key 10001848/p90d/abs3/z3/satz1
    @key 10001848/p90d/abs3/z3/lita
    @key 10001848/p90d/abs3/z3/litb -/
def kennzeichnung (elektronisch verbundenOderMitWiedergabe bezeichnungAlleVomRechtsinhaber nutzungsbedingungen : Wertung) : Wertung :=
  und elektronisch (und verbundenOderMitWiedergabe (oder bezeichnungAlleVomRechtsinhaber nutzungsbedingungen))

/-- § 90d Abs 1 und 2: Unterlassung und Beseitigung, nur gegen Personen, die unbefugt und wissentlich handeln und wissen oder wissen müssen, dass sie eine
    Rechtsverletzung fördern.
    @key 10001848/p90d/abs1/satz1
    @key 10001848/p90d/abs1/z1
    @key 10001848/p90d/abs1/z2
    @key 10001848/p90d/abs2 -/
def kennzeichnungsschutz (inhaberEinesAusschliessungsrechts kennzeichnungVerwendet entferntGeaendertOderVerwertet unbefugt wissentlich
    verletzungBekanntOderBekanntSeinMuss : Wertung) : Anspruchsfolge :=
  folgtWenn (und (und inhaberEinesAusschliessungsrechts kennzeichnungVerwendet)
    (und entferntGeaendertOderVerwertet (und unbefugt (und wissentlich verletzungBekanntOderBekanntSeinMuss))))

/-- Ansprüche, nach denen bei den §§ 90b bis 90d gefragt werden kann. -/
inductive Rechtsbehelf where
  | unterlassung
  | beseitigung
  | urteilsveroeffentlichung
  | schadenersatz
  | immaterielleEntschaedigung
  | doppeltesEntgelt
  | angemessenesEntgelt
  | gewinnherausgabe
  | rechnungslegung
  | auskunftUeberVertriebswege
  | einstweiligeVerfuegung
  deriving DecidableEq, Repr

/-- §§ 90b Satz 2, 90c Abs 4, 90d Abs 4: Nennt die Verweisung diesen Anspruch? Genannt sind §§ 81, 82 Abs 2 bis 6, 85, 87 Abs 1 und 2, 87a Abs 1, 88 Abs 2, 89 und 90;
    Unterlassung und Beseitigung geben schon die §§ 90b bis 90d selbst. Nicht genannt: § 86, § 87 Abs 3 bis 5, § 87b und § 87c.
    @key 10001848/p90b/t1/satz2
    @key 10001848/p90c/abs4
    @key 10001848/p90d/abs4 -/
def verweisungNennt : Rechtsbehelf → Bool
  | .unterlassung | .beseitigung | .urteilsveroeffentlichung | .schadenersatz | .immaterielleEntschaedigung | .rechnungslegung => true
  | .doppeltesEntgelt | .angemessenesEntgelt | .gewinnherausgabe | .auskunftUeberVertriebswege | .einstweiligeVerfuegung => false

/-! ## Sätze -/

theorem programmschutz_beispiele :
    programmschutz ja ja ja ja = .besteht ∧ programmschutz ja ja ja nein = .nichtAusDieser ∧ programmschutz ja ja nein ja = .nichtAusDieser ∧
    programmschutz ja nein ja ja = .nichtAusDieser ∧ programmschutz nein ja ja ja = .nichtAusDieser := by decide

theorem massnahmen_beispiele :
    wirksameMassnahme ja ja .zugangskontrolle = ja ∧ wirksameMassnahme ja ja .schutzmechanismus = ja ∧ wirksameMassnahme ja ja .vervielfaeltigungskontrolle = ja ∧
    wirksameMassnahme ja ja .keine = nein ∧ wirksameMassnahme nein ja .zugangskontrolle = nein ∧ wirksameMassnahme ja nein .zugangskontrolle = nein ∧
    umgehungsmittel ja nein nein = ja ∧ umgehungsmittel nein ja nein = ja ∧ umgehungsmittel nein nein ja = ja ∧ umgehungsmittel nein nein nein = nein ∧
    massnahmenschutz ja ja nein (.umgehen ja) = .besteht ∧ massnahmenschutz ja ja nein (.umgehen nein) = .nichtAusDieser ∧
    massnahmenschutz ja ja nein (.mittelHandel ja .herstellen) = .besteht ∧ massnahmenschutz ja ja nein (.mittelHandel ja .andere) = .nichtAusDieser ∧
    massnahmenschutz ja ja nein (.mittelHandel nein .verkaufen) = .nichtAusDieser ∧ massnahmenschutz ja ja nein (.mittelHandel ja (.besitzen ja)) = .besteht ∧
    massnahmenschutz ja ja nein (.mittelHandel ja (.besitzen nein)) = .nichtAusDieser ∧ massnahmenschutz ja ja nein (.mittelHandel ja .einfuehren) = .besteht ∧
    massnahmenschutz ja ja nein (.mittelHandel ja .verbreiten) = .besteht ∧ massnahmenschutz ja ja nein (.mittelHandel ja .vermieten) = .besteht ∧ massnahmenschutz ja ja nein (.werben ja) = .besteht ∧
    massnahmenschutz ja ja nein (.dienstleistung ja) = .besteht ∧ massnahmenschutz nein ja nein (.werben ja) = .nichtAusDieser ∧
    massnahmenschutz ja nein nein (.werben ja) = .nichtAusDieser ∧ massnahmenschutz ja ja ja (.werben ja) = .ausgeschlossen ∧
    massnahmenschutz ja ja offen (.werben ja) = .offen ∧ massnahmenschutz ja ja nein (.werben offen) = .offen ∧
    mittelBereitzustellen .behinderte ja ja ja ja = .besteht ∧ mittelBereitzustellen .kulturerbeSammlungen ja ja ja ja = .besteht ∧
    mittelBereitzustellen .unterricht ja ja ja ja = .besteht ∧ mittelBereitzustellen .textUndDataMining ja ja ja ja = .besteht ∧
    mittelBereitzustellen .andere ja ja ja ja = .nichtAusDieser ∧ mittelBereitzustellen .behinderte nein ja ja ja = .nichtAusDieser ∧
    mittelBereitzustellen .behinderte ja nein ja ja = .nichtAusDieser ∧ mittelBereitzustellen .behinderte ja ja nein ja = .nichtAusDieser ∧
    mittelBereitzustellen .behinderte ja ja ja nein = .nichtAusDieser ∧
    begehrenDesBeguenstigten .besteht ja = .besteht ∧ begehrenDesBeguenstigten .besteht nein = .nichtAusDieser ∧
    begehrenDesBeguenstigten .nichtAusDieser ja = .nichtAusDieser := by decide

theorem kennzeichnung_beispiele :
    kennzeichnung ja ja ja nein = ja ∧ kennzeichnung ja ja nein ja = ja ∧ kennzeichnung ja ja nein nein = nein ∧ kennzeichnung nein ja ja ja = nein ∧
    kennzeichnung ja nein ja ja = nein ∧ kennzeichnungsschutz ja ja ja ja ja ja = .besteht ∧ kennzeichnungsschutz nein ja ja ja ja ja = .nichtAusDieser ∧ kennzeichnungsschutz ja ja ja ja nein ja = .nichtAusDieser ∧
    kennzeichnungsschutz ja ja ja nein ja ja = .nichtAusDieser ∧ kennzeichnungsschutz ja ja ja ja ja nein = .nichtAusDieser ∧
    kennzeichnungsschutz ja ja nein ja ja ja = .nichtAusDieser ∧ kennzeichnungsschutz ja nein ja ja ja ja = .nichtAusDieser := by decide

theorem verweisung_beispiele :
    verweisungNennt .unterlassung = true ∧ verweisungNennt .beseitigung = true ∧ verweisungNennt .urteilsveroeffentlichung = true ∧
    verweisungNennt .schadenersatz = true ∧ verweisungNennt .immaterielleEntschaedigung = true ∧ verweisungNennt .rechnungslegung = true ∧
    verweisungNennt .doppeltesEntgelt = false ∧ verweisungNennt .angemessenesEntgelt = false ∧ verweisungNennt .gewinnherausgabe = false ∧
    verweisungNennt .auskunftUeberVertriebswege = false ∧ verweisungNennt .einstweiligeVerfuegung = false := by decide

end AustrianLawLean.UrhG.TechnischeMassnahmen
