import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.TilgG.Auskunft
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit

/-!
# Geschworene und Schöffen: persönliche Voraussetzungen, Ausschluss und Befreiung (§§ 1 bis 4, 15 Abs 2 GSchG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026 (gelesen auf der RIS-Webseite; die Fassung vom 1. Jänner 2028 hat
denselben Text, eine künftige Fassung ist nicht kundgemacht), CC BY 4.0. Geschworenen- und Schöffengesetz 1990 – GSchG,
BGBl. Nr. 256/1990, zuletzt geändert durch BGBl. I Nr. 121/2016 (Gesetzesnummer `10002954`): § 1 (`NOR12035404`), § 2
(`NOR40189482`), § 3 (`NOR12037616`), § 4 (`NOR40164067`), § 5 (`NOR12037617`), § 15 (`NOR12035418`). Strafprozeßordnung 1975
§ 48 (`NOR40250146`). ABGB § 21 (`NOR40192976`, zitiert nach `ABGB/Geschaeftsfaehigkeit.lean`).

Zitate:
* **§ 1 GSchG:** „(1) Das Amt eines Geschworenen oder Schöffen ist ein Ehrenamt; seine Ausübung ist Mitwirkung des Volkes an der
  Rechtsprechung und in der demokratischen Republik Österreich allgemeine Bürgerpflicht. (2) Zum Amt eines Geschworenen oder
  Schöffen sind österreichische Staatsbürger zu berufen, die zu Beginn des ersten Jahres, in dem sie tätig sein sollen, das 25.,
  nicht aber das 65. Lebensjahr vollendet haben.“
* **§ 2 GSchG:** „Vom Amt eines Geschworenen oder Schöffen sind Personen ausgeschlossen, 1. die infolge ihres körperlichen oder
  geistigen Zustandes die Pflichten des Amtes nicht erfüllen können, 2. die der Gerichtssprache nicht so weit mächtig sind, daß
  sie dem Gang einer Verhandlung verläßlich zu folgen vermögen, 3. die gerichtliche Verurteilungen aufweisen, die nicht der
  beschränkten Auskunft aus dem Strafregister unterliegen, oder 4. gegen die ein Strafverfahren als Beschuldigte (§ 48 Abs. 1 Z 2
  StPO) oder Angeklagte (§ 48 Abs. 1 Z 3 StPO) wegen des Verdachtes einer gerichtlich strafbaren Handlung anhängig ist, die von
  Amts wegen zu verfolgen und mit mehr als sechs Monaten Freiheitsstrafe bedroht ist.“
* **§ 3 GSchG:** „Als Geschworene oder Schöffen sind nicht zu berufen: 1. der Bundespräsident, 2. die Mitglieder der
  Bundesregierung, die Staatssekretäre, die Mitglieder einer Landesregierung sowie der gesetzgebenden Körperschaften des Bundes und
  der Länder, 3. der Präsident und der Vizepräsident des Rechnungshofes sowie die Volksanwälte, 4. Geistliche und Ordenspersonen
  der gesetzlich anerkannten Kirchen und Religionsgesellschaften, 5. Richter, Staatsanwälte, Notare, Rechtsanwälte, die Anwärter
  dieser Berufe, andere in die Verteidigerliste eingetragene Personen und hauptamtlich tätige Bewährungshelfer, 6. Bedienstete der
  Bundesministerien für Inneres und für Justiz sowie deren nachgeordneter Bundesdienststellen und Angehörige eines
  Gemeindewachkörpers, 7. Personen, die keinen Hauptwohnsitz im Inland haben.“
* **§ 4 GSchG:** „Vom Amt eines Geschworenen oder Schöffen sind auf Antrag für einen Zeitraum von höchstens zwei Jahren
  (Geltungsdauer der Jahreslisten nach § 12) zu befreien: 1. Personen, die während der Geltungsdauer der vorangegangenen
  Jahreslisten ihrer Berufung als Geschworene oder Schöffen nachgekommen sind; 2. Personen, bei denen die Erfüllung ihrer Pflicht
  als Geschworene oder Schöffen mit einer unverhältnismäßigen persönlichen oder wirtschaftlichen Belastung für sie selbst oder
  Dritte oder mit einer schwerwiegenden und nicht anders abwendbaren Gefährdung öffentlicher Interessen verbunden wäre.“
* **§ 5 Abs 1 Satz 4 GSchG:** „Personen, die die Voraussetzungen des § 1 Abs. 2 nicht erfüllen oder keinen Hauptwohnsitz im
  Inland haben (§ 3 Z 7), sind nicht zu berücksichtigen.“
* **§ 15 Abs 2 GSchG:** „Bis zum Beginn der Vernehmung des Angeklagten über den Inhalt der Anklage können der Angeklagte und der
  Staatsanwalt die Amtsenthebung eines Geschworenen oder Schöffen beantragen, wenn sie Umstände darlegen, die geeignet sind, eine
  persönliche Voraussetzung der Berufung des Geschworenen oder Schöffen in Zweifel zu ziehen. Über diesen Antrag entscheidet der
  Vorsitzende mit Beschluß.“
* **§ 48 Abs 1 Z 1 bis 3 StPO:** „„Verdächtiger“ jede Person, gegen die auf Grund eines Anfangsverdachts (§ 1 Abs. 3) ermittelt
  wird,“ „„Beschuldigter“ jeder Verdächtige, sobald er auf Grund bestimmter Tatsachen konkret verdächtig ist, eine strafbare
  Handlung begangen zu haben und zur Aufklärung dieses konkreten Verdachts nach dem 8. oder 9. Hauptstück dieses Bundesgesetzes
  Beweise aufgenommen oder Ermittlungsmaßnahmen angeordnet oder durchgeführt werden,“ „„Angeklagter“ jeder Beschuldigte, gegen den
  Anklage eingebracht worden ist,“
* **§ 21 Abs 2 ABGB:** „Minderjährige sind Personen, die das achtzehnte Lebensjahr noch nicht vollendet haben; haben sie das
  vierzehnte Lebensjahr noch nicht vollendet, so sind sie unmündig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Materialien

* **ErläutRV 1193 BlgNR XVII. GP** zu § 4, wiedergegeben im Erkenntnis VwGH 2000/19/0154 (das Erkenntnis schreibt „1193 BlgNR
  18. GP“; nach der Angabe zur Stammfassung im RIS, „NR: GP XVII RV 1193“, und nach VwGH 99/10/0048 („1193 BlgNR XVII. GP“) ist es die
  XVII. GP; die Materialien selbst sind hier
  nicht gelesen): „Auf diese Bestimmung werden sich künftig etwa Bedienstete des privaten und öffentlichen Bereiches, auf deren
  Mitarbeit auch für den Fall bloß kurzfristiger Abwesenheit auf Grund besonders gelagerter Umstände nicht verzichtet werden kann,
  aber auch allein erziehende Elternteile berufen können, die unmündige Kinder zu betreuen haben, ohne auf ausreichende
  Unterstützung von dritter Seite zurückgreifen zu können.“ „Über diese allgemeine Befreiungsmöglichkeit hinaus besteht keine
  Veranlassung, für einzelne Berufsgruppen (Ärzte, Apotheker, Dentisten, Gemeindebedienstete) weiterhin Sonderregelungen
  vorzusehen.“

## Rechtsprechung

Abgefragt am 11. Dezember 2026 auf der RIS-Webseite: Justiz mit der Norm „GSchG“ (vier Rechtssätze: RS0119077, RS0114836,
RS0122934, RS0059283), „GSchG §2“ und „GSchG §3“ (keine Treffer); VwGH mit der Norm „GSchG“ (drei Erkenntnisse: 99/10/0048,
2000/19/0154, 92/01/0049); VfGH mit der Norm „GSchG“ (keine Treffer). Die Volltexte der hier zitierten Entscheidungen sind
gelesen.

* **VwGH 31. 5. 1999, 99/10/0048** (ECLI:AT:VWGH:1999:1999100048.X01 bis X03; Befreiungsantrag eines Mannes mit Hauptwohnsitz in
  Österreich, der sich oft im Ausland aufhält): X01, nach den Materialien: „Auf § 4 Z 2 GSchG können sich etwa Bedienstete
  des privaten und öffentlichen Bereiches, auf deren Mitarbeit auch für den Fall bloß kurzfristiger Abwesenheit auf Grund besonders
  gelagerter Umstände nicht verzichtet werden kann, aber auch allein erziehende Elternteile berufen, die unmündige Kinder zu
  betreuen haben, ohne auf ausreichende Unterstützung von dritter Seite zurückgreifen zu können.“ X03: Das Vorbringen, „einen
  wesentlichen, nicht bestimmbaren Teil des Jahres aus privaten Gründen im Ausland zu verbringen, wobei eine Rückreise nach
  Österreich jedenfalls mit einer unverhältnismäßigen wirtschaftlichen Belastung verbunden sei“, ist „keine geeignete Grundlage für
  eine generelle Befreiung iSd § 4 Z 2 GSchG“. X02: „§ 3 Z 7 GSchG stellt nach dem Willen des Gesetzgebers auf Auslandsösterreicher
  ab, die gar keinen Wohnsitz in Österreich haben.“ **Rechtsprechungssätze** `vwgh_99_10_0048_alleinerziehend` (Anwendung: dass
  sich allein Erziehende ohne Unterstützung darauf „berufen“ können, liest das Modell als Bejahung der Belastung; Unmündigkeit
  nach § 21 Abs 2 ABGB) und `vwgh_99_10_0048_ausland`.
* **VwGH 19. 12. 2000, 2000/19/0154** (ECLI:AT:VWGH:2000:2000190154.X01 bis X07; Befreiungsantrag der Ordinationsmanagerin in der
  Zahnarztordination ihres Ehegatten, Mutter zweier minderjähriger Kinder, nicht allein erziehend): X01: Das Amt soll
  „grundsätzlich von den Angehörigen aller Berufsgruppen ausgeübt werden“; die Befreiungsvoraussetzungen des § 4 stellen „nicht auf
  die Zugehörigkeit zu einer bestimmten Berufsgruppe“ ab. X03: „Das GSchG unterscheidet hinsichtlich der Befreiung vom Amt des
  Geschworenen oder Schöffen nicht zwischen Personen, die unselbstständige, und solchen, die selbstständige Tätigkeit ausüben.“
  X04: „grundsätzlich auch einem Arzt selbst“ ist die Ausübung des Amtes „zuzumuten“. X05: „Angesichts des relativ geringen
  Umfanges der Inanspruchnahme von Schöffen und Geschworenen in zeitlicher Hinsicht handelt es sich bei allenfalls anfallenden
  Betreuungskosten (für Kinder) nicht um eine unverhältnismäßige wirtschaftliche Belastung.“ X06: Eine Befreiung ist „nicht etwa
  schon deswegen vorzunehmen, weil es andere Staatsbürger gibt, bei denen eine Belastung in persönlicher und wirtschaftlicher
  Hinsicht nur in geringerem Ausmaß zu befürchten wäre.“ X07: Es gibt keinen Grund anzunehmen, dass sich ein Staatsbürger der Bürgerpflicht
  „allein dadurch entziehen könnte, dass er im vorangehenden Verwaltungsverfahren seine mangelnde Motivation für den Fall der
  Heranziehung als Geschworener oder Schöffe herausstreicht.“ Im Volltext: „Da sie nicht allein erziehend ist, kann sie sich auf die wiedergegebenen Gesetzesmaterialien
  jedenfalls nicht berufen“. **Rechtsprechungssätze** `verworfen_keine_belastung` (die fünf verworfenen Vorbringen) und
  `vwgh_2000_19_0154`.
* **OGH RS0119077** (15 Os 45/04, 27. 5. 2004; 13 Os 61/09h; 11 Os 151/16i; ECLI:AT:OGH0002:2004:RS0119077): „Zwar räumt § 15
  Abs 2 GSchG dem Angeklagten und dem Staatsanwalt das Recht ein, bis zum Beginn der Vernehmung über den Inhalt der Anklage bei
  substantiierten Zweifeln an der Befähigung eines Laienrichters erfolgreich dessen Enthebung durch den Vorsitzenden zu beantragen.
  Nichtigkeitsrelevanz aus Z 1 ergibt sich allerdings daraus nicht, weil für diesen Nichtigkeitsgrund bloße Zweifel nicht genügen.“
  (Z 1 ist § 345 Abs 1 Z 1 StPO; im Fall rügte der Angeklagte „Voreingenommenheit und des mangelnden Niveaus“ der Geschworenen.)
  Beisatz T1 (13 Os 61/09h): „Der konkreten Bestellung (§ 14 Abs 1 erster Satz GSchG) ist die Dienstliste - gegebenenfalls in der
  nach den hiefür vorgesehenen Verfahrensbestimmungen von den dazu berufenen Entscheidungsträgern geänderter Form - zu Grunde zu
  legen, womit eine Rüge nach § 345 Abs 1 Z 1 StPO nicht auf die Behauptung gegründet werden kann, ein in Entsprechung der
  Dienstliste herangezogener Geschworener sei, zu Unrecht in diese aufgenommen worden.“ Im Volltext von 13 Os 61/09h: „Insoweit sieht das
  Gesetz ein besonderes Verfahren vor, in dem mangelnde persönliche Voraussetzungen (§§ 1 bis 3 GSchG) und Befreiungsgründe (§ 4
  GSchG) geltend zu machen sind (§§ 5 bis 9, 12 f, 15 GSchG), wobei diesbezügliche Anträge nur bis zum Beginn der Vernehmung des Angeklagten über den Inhalt der Anklage zulässig sind“; weicht das
  Gericht von der Dienstliste „willkürlich, also in sachlich unvertretbarer Weise ab, bewirkt dies - soweit der Rügeobliegenheit
  (§ 345 Abs 2 StPO) entsprochen worden ist - Nichtigkeit aus Z 1“. **Rechtsprechungssatz** `rs0119077_ruege` (ausgewiesen, mit
  `enthebungsantrag_frist`).
* **OGH 23. 7. 2009, 13 Os 61/09h**, zu § 3 Z 6: „Der Vollständigkeit halber sei festgehalten, dass es sich bei der
  angesprochenen Bezirkshauptmannschaft keineswegs um eine nachgeordnete Bundesdienststelle der Bundesministerien für Inneres oder
  für Justiz iSd § 3 Z 6 GSchG, sondern um eine erstinstanzliche Landesbehörde, die auch Angelegenheiten der Bundesverwaltung
  besorgt“ handelt (Nachweis im Docstring von `Stellung.innenOderJustiz`; der Rechtssatz ist im RIS nur zu § 15 Abs 2
  verschlagwortet, daher ergab die Abfrage „GSchG §3“ keinen Treffer).

## Befunde

* **Die Altersgrenzen gelten nur am 1. Jänner des ersten Jahres (`alter_grenzen`, `alter_waehrend_der_dienstzeit`,
  `alter_grenzen_scharf`):** Wer am 1. Jänner 2002 geboren ist, kann ab 2027 Laienrichter sein, wer am 2. Jänner 2002 geboren ist,
  nicht. Während der zwei Jahre der Jahreslisten ist jede berufbare Person mindestens 25 und höchstens 66 Jahre alt; beide Grenzen
  werden erreicht.
* **Die Lesart zählt nur für Neujahrskinder (`lesart_nur_fuer_neujahr`, `lesart_beispiel`):** Ob das Lebensjahr mit dem Anfang
  oder dem Ablauf des Geburtstags vollendet ist, ändert die Prüfung „zu Beginn des ersten Jahres“ nur für Personen, die am
  1. Jänner geboren sind.
* **Feststehend schlägt offen (`feststehend_schlaegt_offen`, `berufbar_iff`, `bewerte_monoton_exakt`):** Steht ein Hindernis aus
  den Tatsachen fest, ist die Person nicht berufbar, gleich wie die Wertungen des § 2 Z 1 und 2 ausgehen; sonst entscheiden die
  Wertungen, monoton und exakt.
* **Die Auslosung ist nur eine Vorprüfung (`berufbar_dann_in_auslosung`, `auslosung_nicht_hinreichend`):** Wer berufbar ist, kommt
  in die Auslosung; aber eine Richterin wird ausgelost und ist doch nicht zu berufen.
* **Kurze Strafen schließen nicht aus (`kurze_strafe_schliesst_nicht_aus`, `bedingte_strafe_grenze`):** Eine einzige Verurteilung
  bis zu drei Monaten (nicht lebenslang) schließt ab der Rechtskraft nie aus (§ 2 Z 3 mit § 6 Abs 2 Z 1 TilgG); vier Monate bedingt schließen drei
  Jahre lang aus.
* **Verdächtige sind nach § 2 Z 4 nie ausgeschlossen (`strafverfahren_grenzen`, `verdaechtiger_nie_ausgeschlossen`):** § 2 Z 4
  erfasst nur Beschuldigte und Angeklagte, nur Offizialdelikte und nur Strafdrohungen über sechs Monate.
* **Beruf, Betreuungskosten, Ausland und fehlende Lust befreien nicht (`verworfen_keine_belastung`, `vwgh_2000_19_0154`,
  `vwgh_99_10_0048_ausland`), allein Erziehen mit einem unmündigen Kind ohne Hilfe schon (`vwgh_99_10_0048_alleinerziehend`):**
  Die Grenze liegt am 14. Geburtstag des Kindes. Die Sätze nehmen an, dass keine Gefährdung öffentlicher Interessen vorliegt und
  die Person in den vorangegangenen Jahreslisten nicht gedient hat (sonst Befreiung nach § 4 Z 1 oder Z 2 zweiter Fall).
* **Zweifel tragen den Enthebungsantrag, nicht die Nichtigkeit (`rs0119077_ruege`, `enthebungsantrag_frist`):** Auch wenn eine
  persönliche Voraussetzung feststehend fehlt, trägt die Rüge, der Laienrichter sei zu Unrecht in der Dienstliste gestanden, den
  Nichtigkeitsgrund nicht; das Fehlen ist bis zum Beginn der Vernehmung des Angeklagten geltend zu machen.

**Annahmen (Lesarten):** (1) „zu Beginn des ersten Jahres“ ist der Anfang des 1. Jänner; ein Lebensjahr ist dann vollendet, wenn
der Geburtstag spätestens auf diesen Tag fällt (§ 903 Satz 1 ABGB, `Datum.vollendetAmAnfang`). (2) Die Strafdrohung des § 2 Z 4
wird in Monaten angegeben; „mehr als sechs Monate“ ist eine strenge Grenze. (3) § 2 Z 3 rechnet mit dem Modell `TilgG.Auskunft`
(Zeit in Monaten, beschränkte Auskunft nach § 6 TilgG samt Abs 6); in der `Person` ist es eine Tatsache. (4) Die Vorbringen zu
§ 4 Z 2 sind nach der Rechtsprechung eingeteilt: zwei tragen die Belastung (allein erziehend mit unmündigem Kind ohne
Unterstützung, unverzichtbar aus besonders gelagerten Umständen), fünf nicht; alles andere ist eine `Wertung`. Mit einem Kind ab
14 Jahren oder mit (oder offener) Unterstützung sagt die Rechtsprechung nichts (`offen`, kein Umkehrschluss). Der Stichtag für die Unmündigkeit ist ein Parameter (in den Beispielen der
1. Jänner des ersten Jahres). (5) § 15 Abs 2: Ob die dargelegten Umstände geeignet sind, eine
Voraussetzung in Zweifel zu ziehen, ist eine eigene `Wertung` des Antrags (`Enthebungsantrag.umstaendeGeeignet`), nicht das
Ergebnis der Prüfung der Person.

## Nicht modelliert

* Was § 2 Z 1 und 2 inhaltlich verlangen (Wertungen `zustandHindert`, `spracheHindert`), welche Körperschaften § 3 Z 2 meint und
  wer Bediensteter nach § 3 Z 6 ist (der Aufrufer gibt die `Stellung` an).
* Die Gefährdung öffentlicher Interessen nach § 4 Z 2 zweiter Fall (nur als `Wertung`), die Bescheinigung der Befreiungsgründe und
  das Verfahren über Einsprüche und Befreiungsanträge (§§ 5 Abs 4 bis 6, 7 bis 9, 13 Abs 2 und 3, 15 Abs 1, 3 und 4).
* Die Sonderbestimmungen für Jugendstrafsachen (§ 18: Laienrichter „sollen“ im Lehrberuf, als Erzieher oder in der Jugendwohlfahrt
  tätig sein), die Ablehnung und Ausschließung nach der StPO (§§ 43, 44, 46 StPO) und § 345 Abs 1 Z 1 StPO selbst.
* Wann eine Person in der Liste des ersten oder des zweiten Jahres tätig ist; § 1 Abs 2 prüft das Alter nur zu Beginn des
  ersten Jahres, und das Modell nimmt dieses Jahr als Parameter.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GSchG.Berufung

open Grundlagen
open Grundlagen.Wertung (Wertung)

/-! ## § 1 Abs 2: Staatsbürgerschaft und Alter zu Beginn des ersten Jahres -/

/-- § 1 Abs 2: der Beginn des ersten Jahres, in dem jemand als Geschworener oder Schöffe tätig sein soll, als Tag (der
    1. Jänner dieses Jahres). -/
def jahresbeginn (jahr : Nat) : Datum := ⟨jahr, 1, 1⟩

/-- § 1 Abs 2: Das 25. Lebensjahr ist „zu Beginn des ersten Jahres“ vollendet. Lesart: am Anfang des 1. Jänner nach § 903
    Satz 1 ABGB (`Datum.vollendetAmAnfang`, wie VwGH 95/08/0240: das Lebensjahr ist mit Ablauf des Vortags des Geburtstags
    vollendet). -/
def mindestalterErreicht (geb : Datum) (jahr : Nat) : Bool :=
  Datum.vollendetAmAnfang geb (jahresbeginn jahr) 25

/-- § 1 Abs 2: Das 65. Lebensjahr ist zu Beginn des ersten Jahres vollendet; dann ist die Person nicht zu berufen
    („nicht aber das 65. Lebensjahr vollendet“). Dieselbe Lesart wie `mindestalterErreicht`. -/
def hoechstalterErreicht (geb : Datum) (jahr : Nat) : Bool :=
  Datum.vollendetAmAnfang geb (jahresbeginn jahr) 65

/-- § 1 Abs 2: Die Altersgrenzen sind erfüllt (25. Lebensjahr vollendet, 65. nicht). -/
def alterPasst (geb : Datum) (jahr : Nat) : Bool :=
  mindestalterErreicht geb jahr && !hoechstalterErreicht geb jahr

/-! ## § 2: Ausschluss -/

/-- Stellung im Strafverfahren nach § 48 Abs 1 StPO, soweit § 2 Z 4 GSchG an sie anknüpft. -/
inductive Rolle where
  /-- § 48 Abs 1 Z 1 StPO: Verdächtiger. § 2 Z 4 GSchG nennt ihn nicht. -/
  | verdaechtiger
  /-- § 48 Abs 1 Z 2 StPO: Beschuldigter. -/
  | beschuldigter
  /-- § 48 Abs 1 Z 3 StPO: Angeklagter. -/
  | angeklagter
  deriving DecidableEq, Repr

/-- Ein anhängiges Strafverfahren gegen die Person (§ 2 Z 4). Alle Felder sind Tatsachen, keine hat eine Voreinstellung. -/
structure Strafverfahren where
  /-- Stellung der Person im Verfahren. -/
  rolle : Rolle
  /-- Die Tat ist „von Amts wegen zu verfolgen“ (kein Privatanklagedelikt). -/
  vonAmtsWegen : Bool
  /-- Obergrenze der angedrohten Freiheitsstrafe in Monaten (lebenslang: eine beliebige Zahl über 6). -/
  strafdrohungMonate : Nat
  deriving DecidableEq, Repr

/-- § 2 Z 4: Das Verfahren schließt aus, wenn die Person Beschuldigte oder Angeklagte ist, die Tat von Amts wegen zu verfolgen
    und „mit mehr als sechs Monaten Freiheitsstrafe bedroht“ ist (strenge Grenze: sechs Monate schließen nicht aus). -/
def Strafverfahren.schliesstAus (v : Strafverfahren) : Bool :=
  v.rolle != .verdaechtiger && v.vonAmtsWegen && decide (6 < v.strafdrohungMonate)

/-- § 2 Z 3 mit § 6 TilgG: Ausgeschlossen sind Personen, „die gerichtliche Verurteilungen aufweisen, die nicht der
    beschränkten Auskunft aus dem Strafregister unterliegen“. Im Modell: Im Monat `jetzt` gibt es eine noch nicht getilgte Verurteilung, über die die Auskunft nach
    § 6 TilgG (samt Abs 6 bei mehreren Verurteilungen) nicht beschränkt ist. Rechnet mit dem Modell `TilgG.Auskunft`. -/
def verurteilungSchliesstAus (jetzt : Nat) (vs : List TilgG.Tilgungsfrist.Verurteilung) : Bool :=
  (TilgG.Auskunft.imRegister jetzt vs).any (fun v => !TilgG.Auskunft.beschraenktImRegister jetzt vs v)

/-! ## § 3: nicht zu berufen -/

/-- Ämter und Berufe, deren Träger nach § 3 Z 1 bis 6 nicht zu berufen sind. -/
inductive Stellung where
  /-- Z 1: der Bundespräsident. -/
  | bundespraesident
  /-- Z 2: Mitglieder der Bundesregierung, Staatssekretäre, Mitglieder einer Landesregierung sowie der gesetzgebenden
      Körperschaften des Bundes und der Länder. -/
  | regierungOderGesetzgebung
  /-- Z 3: Präsident und Vizepräsident des Rechnungshofes, Volksanwälte. -/
  | rechnungshofOderVolksanwalt
  /-- Z 4: Geistliche und Ordenspersonen der gesetzlich anerkannten Kirchen und Religionsgesellschaften. -/
  | geistlich
  /-- Z 5: Richter, Staatsanwälte, Notare, Rechtsanwälte, die Anwärter dieser Berufe, andere in die Verteidigerliste
      eingetragene Personen und hauptamtlich tätige Bewährungshelfer. -/
  | rechtspflege
  /-- Z 6: Bedienstete der Bundesministerien für Inneres und für Justiz sowie deren nachgeordneter Bundesdienststellen und
      Angehörige eines Gemeindewachkörpers. Eine Bezirkshauptmannschaft ist keine solche Dienststelle (OGH 13 Os 61/09h, siehe
      Dateikopf); ihre Bediensteten fallen nicht unter Z 6. -/
  | innenOderJustiz
  deriving DecidableEq, Repr

/-! ## Die Person und das Ergebnis -/

/-- Was über eine ausgeloste Person feststeht und was zu werten ist. Tatsachen sind Pflichtfelder; die beiden Wertungen des
    § 2 Z 1 und 2 haben die sichtbare Voreinstellung `.offen`. -/
structure Person where
  /-- Geburtstag. -/
  geburt : Datum
  /-- § 1 Abs 2: österreichische Staatsbürgerschaft. -/
  staatsbuerger : Bool
  /-- § 3 Z 7: Hauptwohnsitz im Inland. -/
  hauptwohnsitzInland : Bool
  /-- § 3 Z 1 bis 6: Ämter und Berufe der Person (leer, wenn keines). -/
  stellungen : List Stellung
  /-- § 2 Z 3: Es gibt eine Verurteilung, die nicht der beschränkten Auskunft unterliegt (aus dem Strafregister; rechnen
      lässt sie sich mit `verurteilungSchliesstAus`). -/
  unbeschraenkteVerurteilung : Bool
  /-- § 2 Z 4: anhängige Strafverfahren (leer, wenn keines). -/
  strafverfahren : List Strafverfahren
  /-- § 2 Z 1: Die Person kann „infolge ihres körperlichen oder geistigen Zustandes die Pflichten des Amtes nicht
      erfüllen“ (Wertung; `ja` schließt aus). -/
  zustandHindert : Wertung := .offen
  /-- § 2 Z 2: Die Person ist der Gerichtssprache „nicht so weit mächtig“, dass sie „dem Gang einer Verhandlung verläßlich
      zu folgen“ vermag (Wertung; `ja` schließt aus). -/
  spracheHindert : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ein Grund, der nach §§ 1 bis 3 aus den Tatsachen feststeht. -/
inductive Hindernis where
  /-- § 1 Abs 2: keine österreichische Staatsbürgerschaft. -/
  | keinStaatsbuerger
  /-- § 1 Abs 2: das 25. Lebensjahr ist zu Beginn des ersten Jahres nicht vollendet. -/
  | zuJung
  /-- § 1 Abs 2: das 65. Lebensjahr ist zu Beginn des ersten Jahres vollendet. -/
  | zuAlt
  /-- § 2 Z 3: Verurteilung, die nicht der beschränkten Auskunft unterliegt. -/
  | verurteilung
  /-- § 2 Z 4: anhängiges Strafverfahren. -/
  | strafverfahren
  /-- § 3 Z 1 bis 6: Amt oder Beruf. -/
  | stellung (s : Stellung)
  /-- § 3 Z 7: kein Hauptwohnsitz im Inland. -/
  | keinHauptwohnsitz
  deriving DecidableEq, Repr

/-- Die aus den Tatsachen feststehenden Hindernisse (§ 1 Abs 2, § 2 Z 3 und 4, § 3), für das erste Jahr `jahr`. -/
def hindernisse (p : Person) (jahr : Nat) : List Hindernis :=
  (if p.staatsbuerger then [] else [.keinStaatsbuerger]) ++
  (if mindestalterErreicht p.geburt jahr then [] else [.zuJung]) ++
  (if hoechstalterErreicht p.geburt jahr then [.zuAlt] else []) ++
  (if p.unbeschraenkteVerurteilung then [.verurteilung] else []) ++
  (if p.strafverfahren.any Strafverfahren.schliesstAus then [.strafverfahren] else []) ++
  p.stellungen.map .stellung ++
  (if p.hauptwohnsitzInland then [] else [.keinHauptwohnsitz])

/-- Ergebnis der Prüfung der persönlichen Voraussetzungen (§§ 1 bis 3). -/
inductive Ergebnis where
  /-- Alle persönlichen Voraussetzungen liegen vor; die Person ist zu berufen (Befreiung nach § 4 nur auf Antrag). -/
  | berufbar
  /-- Eine persönliche Voraussetzung fehlt (feststehend oder durch eine Wertung `ja` nach § 2 Z 1 oder 2). -/
  | nichtBerufbar
  /-- Aus den Tatsachen fehlt nichts, aber eine Wertung nach § 2 Z 1 oder 2 ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Auswertung: Ein feststehender Mangel entscheidet vor den Wertungen („feststehend schlägt offen“); sonst schließt jede
    Wertung `ja` aus, und nur wenn beide `nein` sind, ist die Person berufbar. -/
def bewerte (mangel : Bool) (zustand sprache : Wertung) : Ergebnis :=
  if mangel then .nichtBerufbar
  else
    match zustand, sprache with
    | .ja, _ => .nichtBerufbar
    | _, .ja => .nichtBerufbar
    | .nein, .nein => .berufbar
    | _, _ => .offen

/-- §§ 1 bis 3: Prüfung der persönlichen Voraussetzungen der Berufung für das erste Jahr `jahr`. -/
def ergebnis (p : Person) (jahr : Nat) : Ergebnis :=
  bewerte (!(hindernisse p jahr).isEmpty) p.zustandHindert p.spracheHindert

/-- § 5 Abs 1 Satz 4: Bei der Auslosung „nicht zu berücksichtigen“ sind Personen, die § 1 Abs 2 nicht erfüllen oder keinen
    Hauptwohnsitz im Inland haben. Diese Funktion sagt, ob die Person in die Auslosung kommt. -/
def inAuslosung (p : Person) (jahr : Nat) : Bool :=
  p.staatsbuerger && alterPasst p.geburt jahr && p.hauptwohnsitzInland

/-! ## § 4: Befreiung auf Antrag -/

/-- Lage für die Befreiung nach § 4. Tatsachen ohne Voreinstellung, Wertungen mit `.offen`. -/
structure Befreiungslage where
  /-- § 4 Einleitung: Die Person hat die Befreiung beantragt („auf Antrag“). -/
  antrag : Bool
  /-- § 4 Z 1: Die Person ist während der Geltungsdauer der vorangegangenen Jahreslisten ihrer Berufung nachgekommen. -/
  vorigeListenGedient : Bool
  /-- § 4 Z 2 erster Fall: unverhältnismäßige persönliche oder wirtschaftliche Belastung für sie selbst oder Dritte. -/
  belastung : Wertung := .offen
  /-- § 4 Z 2 zweiter Fall: schwerwiegende und nicht anders abwendbare Gefährdung öffentlicher Interessen. -/
  gefaehrdung : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach § 4. -/
inductive Befreiung where
  /-- Ohne Antrag wird nicht befreit (§ 4: „auf Antrag“). -/
  | keinAntrag
  /-- Die Person ist zu befreien (höchstens für die Geltungsdauer der Jahreslisten, zwei Jahre). -/
  | befreit
  /-- Kein Befreiungsgrund liegt vor. -/
  | nichtBefreit
  /-- Der Befreiungsgrund nach Z 2 hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4: Befreiung. Z 1 steht aus den Tatsachen fest und wird vor den Wertungen der Z 2 geprüft; die beiden Fälle der Z 2
    sind mit Kleene-„oder“ verbunden. -/
def befreiung (b : Befreiungslage) : Befreiung :=
  if !b.antrag then .keinAntrag
  else if b.vorigeListenGedient then .befreit
  else
    match Wertung.oder b.belastung b.gefaehrdung with
    | .ja => .befreit
    | .nein => .nichtBefreit
    | .offen => .offen

/-- § 4 Einleitung: Die Befreiung gilt „für einen Zeitraum von höchstens zwei Jahren“. Zeitraum in Monaten (Lesart:
    zwei Jahre sind 24 Monate). -/
def befreiungsdauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 24)

/-- Was eine Person für die Befreiung nach § 4 Z 2 als Belastung vorbringt, eingeteilt nach der Rechtsprechung des VwGH (siehe
    Dateikopf). -/
inductive Vorbringen where
  /-- Allein erziehender Elternteil eines Kindes (Geburtstag `kind`); `unterstuetzung` ist die Wertung, ob ausreichende
      Unterstützung von dritter Seite zur Verfügung steht (VwGH 99/10/0048 X01, nach den Materialien). -/
  | alleinerziehend (kind : Datum) (unterstuetzung : Wertung)
  /-- Bedienstete, auf deren Mitarbeit „auch für den Fall bloß kurzfristiger Abwesenheit auf Grund besonders gelagerter
      Umstände nicht verzichtet werden kann“; `besondereUmstaende` ist die Wertung, ob solche Umstände vorliegen (ebenda). -/
  | unverzichtbar (besondereUmstaende : Wertung)
  /-- Kosten einer Kinderbetreuung während der Verhandlungstage, ohne allein erziehend zu sein (VwGH 2000/19/0154 X05). -/
  | betreuungskosten
  /-- Die bloße Zugehörigkeit zu einer Berufsgruppe, etwa Arzt, und die gewöhnlichen Einbußen, die jede Abwesenheit mit sich
      bringt, auch für den Dienstgeber (VwGH 2000/19/0154 X01, X03, X04: „grundsätzlich“ zumutbar). Besonders gelagerte Umstände,
      die eine Befreiung im Einzelfall tragen können, sind `unverzichtbar`. -/
  | beruf
  /-- Ein privater Aufenthalt im Ausland während eines wesentlichen, „nicht bestimmbaren Teil des Jahres“ (VwGH 99/10/0048
      X03). -/
  | auslandsaufenthalt
  /-- Andere Staatsbürger wären weniger belastet (VwGH 2000/19/0154 X06). -/
  | andereWenigerBelastet
  /-- Mangelnde Motivation für das Amt (VwGH 2000/19/0154 X07). -/
  | mangelndeMotivation
  /-- Ein anderes Vorbringen mit der Wertung, ob es eine unverhältnismäßige Belastung ist. -/
  | sonstiges (w : Wertung)
  deriving DecidableEq, Repr

/-- Was ein Vorbringen am `stichtag` zur Wertung der unverhältnismäßigen Belastung (§ 4 Z 2) beiträgt. Allein erziehend mit
    einem unmündigen Kind (§ 21 Abs 2 ABGB: unter 14 Jahren, nach `Datum.lebensalter`) und ohne ausreichende Unterstützung
    (`unterstuetzung = .nein`): `ja`. In allen anderen Lagen des allein Erziehenden (mit Unterstützung, Unterstützung offen,
    Kind ab 14) sagt die Rechtsprechung nichts: `offen` (kein Umkehrschluss). Die fünf Vorbringen, die der VwGH verworfen hat,
    tragen `nein` bei. Dass die Materialien und der VwGH mit „berufen“ die Belastung bejahen, ist eine Anwendung. -/
def Vorbringen.beitrag (stichtag : Datum) : Vorbringen → Wertung
  | .alleinerziehend kind u =>
    if ABGB.Geschaeftsfaehigkeit.unmuendig (Datum.lebensalter kind stichtag) then
      (match u with
       | .nein => .ja
       | _ => .offen)
    else .offen
  | .unverzichtbar w => w
  | .betreuungskosten => .nein
  | .beruf => .nein
  | .auslandsaufenthalt => .nein
  | .andereWenigerBelastet => .nein
  | .mangelndeMotivation => .nein
  | .sonstiges w => w

/-- Ein Vorbringen, das nach der Rechtsprechung des VwGH für sich allein keine unverhältnismäßige Belastung ist. -/
def Vorbringen.verworfen : Vorbringen → Bool
  | .betreuungskosten | .beruf | .auslandsaufenthalt | .andereWenigerBelastet | .mangelndeMotivation => true
  | _ => false

/-- § 4 Z 2 erster Fall: die Wertung der Belastung aus allen Vorbringen, mit Kleene-„oder“ verbunden (ein Vorbringen, das die
    Belastung trägt, genügt). Ohne Vorbringen: `nein`. -/
def belastung (stichtag : Datum) (vs : List Vorbringen) : Wertung :=
  vs.foldr (fun v acc => Wertung.oder (v.beitrag stichtag) acc) .nein

/-! ## § 15 Abs 2 und OGH RS0119077: Enthebungsantrag und Besetzungsrüge -/

/-- Ein Antrag auf Amtsenthebung nach § 15 Abs 2. -/
structure Enthebungsantrag where
  /-- Der Antrag ist vor dem Beginn der Vernehmung des Angeklagten über den Inhalt der Anklage gestellt (Tatsache). -/
  vorBeginnDerVernehmung : Bool
  /-- Wertung: Die dargelegten Umstände sind geeignet, eine persönliche Voraussetzung der Berufung in Zweifel zu ziehen
      (nach RS0119077 „substantiierte“ Zweifel). -/
  umstaendeGeeignet : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 15 Abs 2: Der Antrag ist begründet, wenn er rechtzeitig ist und die dargelegten Umstände geeignet sind. Die Frist steht
    als Tatsache fest und wird vor der Wertung geprüft. Ob dem Antrag stattzugeben ist, entscheidet der Vorsitzende; das
    Ergebnis `ja` heißt hier nur, dass die Voraussetzungen des Antrags vorliegen. -/
def enthebungsantrag (a : Enthebungsantrag) : Wertung :=
  if a.vorBeginnDerVernehmung then a.umstaendeGeeignet else .nein

/-- Worauf eine Besetzungsrüge nach § 345 Abs 1 Z 1 StPO gestützt wird, soweit die Rechtsprechung zum GSchG es entscheidet. -/
inductive Ruege where
  /-- Bloße Zweifel an der Befähigung eines Laienrichters (OGH RS0119077). -/
  | zweifel
  /-- Ein nach der Dienstliste herangezogener Laienrichter sei zu Unrecht in die Liste aufgenommen worden, etwa weil eine
      persönliche Voraussetzung fehlt (OGH 13 Os 61/09h, RS0119077 Beisatz T1). -/
  | zuUnrechtInDerListe
  /-- Das Gericht ist von der Dienstliste abgewichen; `willkuerlich` ist die Wertung, ob „in sachlich unvertretbarer Weise“
      (OGH 13 Os 61/09h, unter der Voraussetzung, dass der Rügeobliegenheit nach § 345 Abs 2 StPO entsprochen wurde). -/
  | abweichung (willkuerlich : Wertung)
  deriving DecidableEq, Repr

/-- Trägt die Rüge den Nichtigkeitsgrund des § 345 Abs 1 Z 1 StPO? Nach der Rechtsprechung: bloße Zweifel nein, die
    unrichtige Aufnahme in die Dienstliste nein, eine willkürliche Abweichung von der Dienstliste ja. -/
def ruegeTraegt : Ruege → Wertung
  | .zweifel => .nein
  | .zuUnrechtInDerListe => .nein
  | .abweichung w => w

/-! ## Sätze: Alter -/

/-- **Grenzen beidseitig (§ 1 Abs 2), für das erste Jahr 2027:** Wer am 1. 1. 2002 geboren ist, hat das 25. Lebensjahr zu
    Beginn des Jahres 2027 vollendet, wer am 2. 1. 2002 geboren ist, nicht. Wer am 1. 1. 1962 geboren ist, hat das 65.
    Lebensjahr zu Beginn des Jahres 2027 vollendet und ist nicht zu berufen, wer am 2. 1. 1962 geboren ist, nicht. -/
theorem alter_grenzen :
    mindestalterErreicht ⟨2002, 1, 1⟩ 2027 = true ∧ mindestalterErreicht ⟨2002, 1, 2⟩ 2027 = false ∧
    hoechstalterErreicht ⟨1962, 1, 1⟩ 2027 = true ∧ hoechstalterErreicht ⟨1962, 1, 2⟩ 2027 = false ∧
    alterPasst ⟨2002, 1, 1⟩ 2027 = true ∧ alterPasst ⟨1962, 1, 1⟩ 2027 = false ∧ alterPasst ⟨1962, 1, 2⟩ 2027 = true := by
  decide

/-- **Satz (die Lesart zählt nur für Neujahrskinder):** Rechnet man die Vollendung des Lebensjahres statt am Anfang des
    Geburtstags erst mit seinem Ablauf (`Datum.vollendetNachAblauf`, die Regel des OGH zum JGG, RS0103987), ändert sich die
    Prüfung zu Beginn eines Jahres nur für Personen, die an einem 1. Jänner geboren sind. -/
theorem lesart_nur_fuer_neujahr (geb : Datum) (jahr n : Nat) (hg : geb.gueltig = true)
    (h : Datum.vollendetAmAnfang geb (jahresbeginn jahr) n ≠ Datum.vollendetNachAblauf geb (jahresbeginn jahr) n) :
    geb.monat = 1 ∧ geb.tag = 1 := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have hm : geb.monat = 1 := by
    apply Classical.byContradiction
    intro hm
    apply h
    simp only [Datum.vollendetAmAnfang, Datum.vollendetNachAblauf, Datum.geburtstag, jahresbeginn, Datum.le, Datum.lt]
    have hb : (geb.monat == 1) = false := by simp; omega
    simp [hb]
  refine ⟨hm, ?_⟩
  apply Classical.byContradiction
  intro ht
  apply h
  have ht2 : 1 < geb.tag := by omega
  have hmin : 1 < min geb.tag (Datum.tageImMonat (geb.jahr + n) geb.monat) := by
    rw [hm]; simp [Datum.tageImMonat]; omega
  simp only [Datum.vollendetAmAnfang, Datum.vollendetNachAblauf, Datum.geburtstag, jahresbeginn, Datum.le, Datum.lt]
  simp only [hm]
  have h1 : ¬ (min geb.tag (Datum.tageImMonat (geb.jahr + n) 1) ≤ 1) := by rw [hm] at hmin; omega
  have h2 : ¬ (min geb.tag (Datum.tageImMonat (geb.jahr + n) 1) < 1) := by omega
  simp [h1, h2]

/-- Beispiel zu `lesart_nur_fuer_neujahr`: Für eine am 1. 1. 2002 Geborene ist das 25. Lebensjahr zu Beginn des Jahres 2027
    nach § 903 Satz 1 ABGB vollendet, nach der Ablaufregel noch nicht; für den 2. 1. 2002 gehen beide Regeln gleich aus. -/
theorem lesart_beispiel :
    Datum.vollendetAmAnfang ⟨2002, 1, 1⟩ (jahresbeginn 2027) 25 = true ∧
    Datum.vollendetNachAblauf ⟨2002, 1, 1⟩ (jahresbeginn 2027) 25 = false ∧
    Datum.vollendetAmAnfang ⟨2002, 1, 2⟩ (jahresbeginn 2027) 25 =
      Datum.vollendetNachAblauf ⟨2002, 1, 2⟩ (jahresbeginn 2027) 25 := by
  decide

/-- **Satz (Alter während der zwei Jahre):** Wer die Altersgrenzen des § 1 Abs 2 für das erste Jahr `jahr` erfüllt, ist an
    jedem Tag dieses und des folgenden Jahres (der Geltungsdauer der Jahreslisten nach § 12) mindestens 25 und höchstens 66
    Jahre alt (vollendete Lebensjahre nach `Datum.lebensalter`). Die Grenze 65 gilt nur zu Beginn des ersten Jahres. -/
theorem alter_waehrend_der_dienstzeit (geb d : Datum) (jahr : Nat) (hg : geb.gueltig = true) (hd : d.gueltig = true)
    (hab : Datum.le (jahresbeginn jahr) d = true) (hbis : d.jahr ≤ jahr + 1) (h : alterPasst geb jahr = true) :
    25 ≤ Datum.lebensalter geb d ∧ Datum.lebensalter geb d ≤ 66 := by
  simp only [alterPasst, mindestalterErreicht, hoechstalterErreicht, Bool.and_eq_true, Bool.not_eq_true'] at h
  obtain ⟨h25, h65⟩ := h
  have hjb : (jahresbeginn jahr).gueltig = true := by simp [jahresbeginn, Datum.gueltig, Datum.tageImMonat]
  have hgb := Datum.geburtstag_gueltig geb 25 hg
  have h25d : Datum.vollendetAmAnfang geb d 25 = true := by
    simp only [Datum.vollendetAmAnfang] at h25 ⊢
    rw [Datum.le_iff_schluessel _ _ hgb hjb] at h25
    rw [Datum.le_iff_schluessel _ _ hjb hd] at hab
    rw [Datum.le_iff_schluessel _ _ hgb hd]
    omega
  have hj25 : geb.jahr + 25 ≤ jahr := by
    have h' := h25
    unfold Datum.vollendetAmAnfang Datum.geburtstag jahresbeginn at h'
    dsimp only at h'
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h'
    omega
  have hjd : jahr ≤ d.jahr := by
    have h' := hab
    unfold jahresbeginn at h'
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h'
    omega
  have hgd : Datum.le geb d = true := by
    simp only [Datum.le, Bool.or_eq_true, decide_eq_true_eq]
    exact Or.inl (by omega)
  refine ⟨(Datum.lebensalter_charakterisierung geb d 25 hg hgd).mp h25d, ?_⟩
  have hj65 : jahr ≤ geb.jahr + 65 := by
    have h' := h65
    unfold Datum.vollendetAmAnfang Datum.geburtstag jahresbeginn at h'
    dsimp only at h'
    simp only [Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne] at h'
    omega
  have hle : Datum.lebensalter geb d ≤ d.jahr - geb.jahr := by
    unfold Datum.lebensalter
    split
    · omega
    · dsimp only
      split <;> omega
  omega

/-- Die Grenzen 25 und 66 in `alter_waehrend_der_dienstzeit` werden erreicht: Eine am 1. 1. 2002 Geborene ist am 1. 1. 2027
    25 Jahre alt, ein am 2. 1. 1962 Geborener erfüllt § 1 Abs 2 für 2027 und ist am 31. 12. 2028 66 Jahre alt. -/
theorem alter_grenzen_scharf :
    alterPasst ⟨2002, 1, 1⟩ 2027 = true ∧ Datum.lebensalter ⟨2002, 1, 1⟩ ⟨2027, 1, 1⟩ = 25 ∧
    alterPasst ⟨1962, 1, 2⟩ 2027 = true ∧ Datum.lebensalter ⟨1962, 1, 2⟩ ⟨2028, 12, 31⟩ = 66 := by
  decide

/-! ## Sätze: Ausschluss und Ergebnis -/

/-- **Grenzen beidseitig (§ 2 Z 4):** Sechs Monate Strafdrohung schließen nicht aus, sieben schon; als Verdächtiger
    (§ 48 Abs 1 Z 1 StPO) ist man nie ausgeschlossen, als Beschuldigter wohl; ein Privatanklagedelikt schließt nicht aus. -/
theorem strafverfahren_grenzen :
    Strafverfahren.schliesstAus ⟨.beschuldigter, true, 6⟩ = false ∧
    Strafverfahren.schliesstAus ⟨.beschuldigter, true, 7⟩ = true ∧
    Strafverfahren.schliesstAus ⟨.angeklagter, true, 12⟩ = true ∧
    Strafverfahren.schliesstAus ⟨.verdaechtiger, true, 120⟩ = false ∧
    Strafverfahren.schliesstAus ⟨.angeklagter, false, 12⟩ = false := by
  decide

/-- **Satz (Verdächtige sind nie ausgeschlossen):** Wer im Verfahren nur Verdächtiger ist, ist nach § 2 Z 4 nicht
    ausgeschlossen, gleich wie schwer die Tat bedroht ist (ausgewiesen: folgt aus der Definition). -/
theorem verdaechtiger_nie_ausgeschlossen (a : Bool) (m : Nat) :
    Strafverfahren.schliesstAus ⟨.verdaechtiger, a, m⟩ = false := by
  simp [Strafverfahren.schliesstAus]

/-- **Satz (feststehend schlägt offen):** Steht aus den Tatsachen ein Hindernis fest, ist die Person nicht berufbar, gleich
    wie die Wertungen des § 2 Z 1 und 2 ausgehen. -/
theorem feststehend_schlaegt_offen (p : Person) (jahr : Nat) (h : hindernisse p jahr ≠ []) :
    ergebnis p jahr = .nichtBerufbar := by
  have : (hindernisse p jahr).isEmpty = false := by
    cases hh : hindernisse p jahr with
    | nil => exact absurd hh h
    | cons _ _ => rfl
  simp [ergebnis, bewerte, this]

/-- **Satz:** Berufbar ist eine Person genau dann, wenn kein Hindernis feststeht und beide Wertungen `nein` sind. -/
theorem berufbar_iff (p : Person) (jahr : Nat) :
    ergebnis p jahr = .berufbar ↔
      hindernisse p jahr = [] ∧ p.zustandHindert = .nein ∧ p.spracheHindert = .nein := by
  unfold ergebnis bewerte
  cases hh : hindernisse p jahr with
  | cons _ _ => simp
  | nil =>
    cases hz : p.zustandHindert <;> cases hs : p.spracheHindert <;> simp

/-- **Satz (die Auslosung ist nur eine Vorprüfung):** Wer berufbar ist, war bei der Auslosung zu berücksichtigen (§ 5 Abs 1
    Satz 4). Die Umkehrung gilt nicht (`auslosung_nicht_hinreichend`). -/
theorem berufbar_dann_in_auslosung (p : Person) (jahr : Nat) (h : ergebnis p jahr = .berufbar) :
    inAuslosung p jahr = true := by
  have hh := ((berufbar_iff p jahr).mp h).1
  simp only [hindernisse, List.append_eq_nil_iff] at hh
  obtain ⟨⟨⟨⟨⟨⟨h1, h2⟩, h3⟩, _⟩, _⟩, _⟩, h7⟩ := hh
  simp only [inAuslosung, alterPasst, Bool.and_eq_true, Bool.not_eq_true']
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · cases hs : p.staatsbuerger <;> simp_all
  · cases hs : mindestalterErreicht p.geburt jahr <;> simp_all
  · cases hs : hoechstalterErreicht p.geburt jahr <;> simp_all
  · cases hs : p.hauptwohnsitzInland <;> simp_all

/-- Eine Richterin, 40 Jahre alt, Staatsbürgerin mit Hauptwohnsitz in Österreich, ohne Verurteilung und Verfahren. -/
def richterin : Person :=
  { geburt := ⟨1986, 5, 10⟩, staatsbuerger := true, hauptwohnsitzInland := true, stellungen := [.rechtspflege],
    unbeschraenkteVerurteilung := false, strafverfahren := [], zustandHindert := .nein, spracheHindert := .nein }

/-- **Gegenbeispiel:** Die Richterin wird ausgelost (§ 5 Abs 1 prüft nur § 1 Abs 2 und den Hauptwohnsitz), ist aber nach
    § 3 Z 5 nicht zu berufen. -/
theorem auslosung_nicht_hinreichend :
    inAuslosung richterin 2027 = true ∧ ergebnis richterin 2027 = .nichtBerufbar ∧
    hindernisse richterin 2027 = [.stellung .rechtspflege] := by
  decide

/-- Eine Musterperson ohne Hindernis (für Beispiele), mit offenen Wertungen. -/
def muster : Person :=
  { geburt := ⟨1980, 3, 15⟩, staatsbuerger := true, hauptwohnsitzInland := true, stellungen := [],
    unbeschraenkteVerurteilung := false, strafverfahren := [] }

/-- **Jeder Ausgang wird erreicht:** offen (beide Wertungen offen), berufbar (beide `nein`), nicht berufbar wegen einer
    Wertung (`ja` zu § 2 Z 2) und wegen Tatsachen (kein Hauptwohnsitz, ein Strafverfahren als Angeklagte wegen einer mit
    einem Jahr bedrohten Tat). -/
theorem ergebnis_beispiele :
    ergebnis muster 2027 = .offen ∧
    ergebnis { muster with zustandHindert := .nein, spracheHindert := .nein } 2027 = .berufbar ∧
    ergebnis { muster with zustandHindert := .nein, spracheHindert := .ja } 2027 = .nichtBerufbar ∧
    hindernisse { muster with hauptwohnsitzInland := false } 2027 = [.keinHauptwohnsitz] ∧
    hindernisse { muster with strafverfahren := [⟨.angeklagter, true, 12⟩] } 2027 = [.strafverfahren] := by
  decide

/-- Verfeinerungsordnung des Ergebnisses: flach mit dem einen offenen Ausgang `Ergebnis.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- **Satz (Monotonie und Exaktheit):** Bei festen Tatsachen ist die Auswertung in den beiden Wertungen des § 2 Z 1 und 2
    monoton (entscheidet man eine offene Wertung, wird ein entschiedenes Ergebnis nicht umgestoßen) und exakt (ist das
    Ergebnis offen, gehen zwei Entscheidungen der offenen Wertungen verschieden aus). -/
theorem bewerte_monoton_exakt (mangel : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung × Wertung => bewerte mangel w.1 w.2) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun w : Wertung × Wertung => bewerte mangel w.1 w.2) := by
  constructor
  · rintro ⟨a1, a2⟩ ⟨b1, b2⟩ ⟨h1, h2⟩
    show bewerte mangel a1 a2 = .offen ∨ bewerte mangel a1 a2 = bewerte mangel b1 b2
    change Wertung.Verfeinert a1 b1 at h1
    change Wertung.Verfeinert a2 b2 at h2
    simp only [Wertung.Verfeinert] at h1 h2
    revert h1 h2
    cases mangel <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide
  · rintro ⟨a1, a2⟩ ho
    have ho' : bewerte mangel a1 a2 = .offen := Classical.byContradiction ho
    cases mangel
    · cases a1 <;> cases a2 <;> simp [bewerte] at ho'
      · exact ⟨(.nein, .nein), (.nein, .ja), ⟨Or.inr rfl, Or.inl rfl⟩, ⟨Or.inr rfl, Or.inl rfl⟩,
          (show bewerte false .nein .nein ≠ _ by decide), (show bewerte false .nein .ja ≠ _ by decide),
        (show ¬ (bewerte false .nein .nein = _ ∨ bewerte false .nein .nein = bewerte false .nein .ja) by decide)⟩
      · exact ⟨(.nein, .nein), (.ja, .nein), ⟨Or.inl rfl, Or.inr rfl⟩, ⟨Or.inl rfl, Or.inr rfl⟩,
          (show bewerte false .nein .nein ≠ _ by decide), (show bewerte false .ja .nein ≠ _ by decide),
        (show ¬ (bewerte false .nein .nein = _ ∨ bewerte false .nein .nein = bewerte false .ja .nein) by decide)⟩
      · exact ⟨(.nein, .nein), (.ja, .ja), ⟨Or.inl rfl, Or.inl rfl⟩, ⟨Or.inl rfl, Or.inl rfl⟩,
          (show bewerte false .nein .nein ≠ _ by decide), (show bewerte false .ja .ja ≠ _ by decide),
        (show ¬ (bewerte false .nein .nein = _ ∨ bewerte false .nein .nein = bewerte false .ja .ja) by decide)⟩
    · simp [bewerte] at ho'

/-! ## Sätze: Verurteilung (§ 2 Z 3 mit § 6 TilgG) -/

/-- **Satz:** Eine einzige Verurteilung zu höchstens drei Monaten (90 Tagen) Freiheits- und Ersatzfreiheitsstrafe schließt ab
    ihrer Rechtskraft nie nach § 2 Z 3 aus: Die Auskunft über sie ist nach § 6 Abs 2 Z 1 TilgG sofort beschränkt. Die Annahme
    `v.lebenslang = false` ist nötig, weil `TilgG.Tilgungsfrist.Verurteilung` die lebenslange Strafe als eigenes Feld führt und
    `TilgG.Auskunft.abs2` sie nicht abfängt: Ohne die Annahme ergäbe das Modell auch bei lebenslanger Strafe: nicht
    ausgeschlossen (ein offener Punkt des TilgG-Moduls). Die Annahme beschränkt den Satz auf das, was rechtlich zutrifft; der
    Beweis braucht sie nicht. -/
theorem kurze_strafe_schliesst_nicht_aus (v : TilgG.Tilgungsfrist.Verurteilung) (jetzt : Nat)
    (h : TilgG.Tilgungsfrist.freiheitUndErsatz v ≤ 90) (_hl : v.lebenslang = false) (hj : v.rechtskraft ≤ jetzt) :
    verurteilungSchliesstAus jetzt [v] = false := by
  have hb := TilgG.Auskunft.kleine_strafe_sofort_beschraenkt v jetzt h hj
  have hr : TilgG.Auskunft.beschraenktImRegister jetzt [v] v = true := by
    have hlen : ((TilgG.Auskunft.imRegister jetzt [v]).filter (fun w => !w.unterbringung)).length ≤ 1 :=
      Nat.le_trans (List.length_filter_le _ _) (Nat.le_trans (List.length_filter_le _ _) (by simp))
    unfold TilgG.Auskunft.beschraenktImRegister
    cases hu : v.unterbringung
    · simp only [Bool.false_eq_true, ite_false]
      rw [ite_eq_left_of_eq_true _ _ (eq_true hlen)]
      exact hb
    · simp [hb]
  unfold verurteilungSchliesstAus
  simp only [List.any_eq_false, Bool.not_eq_true', Bool.not_eq_false]
  intro x hx
  have hxv : x = v := List.mem_singleton.mp (List.mem_filter.mp hx).1
  subst hxv
  simp [hr]

/-- **Grenze beidseitig (§ 2 Z 3 mit § 6 Abs 3 Z 1 TilgG):** Vier Monate (120 Tage) Freiheitsstrafe, bedingt nachgesehen
    ab Monat 0 (`TilgG.Auskunft.a1`), schließen bis zum Monat 35 aus; ab Monat 36 ist die Auskunft beschränkt und die Person
    nicht mehr ausgeschlossen. -/
theorem bedingte_strafe_grenze :
    verurteilungSchliesstAus 35 [TilgG.Auskunft.a1] = true ∧
    verurteilungSchliesstAus 36 [TilgG.Auskunft.a1] = false := by
  decide

/-! ## Sätze: Befreiung -/

/-- **Jeder Ausgang des § 4:** ohne Antrag keine Befreiung; mit Antrag befreit nach Z 1; nach Z 2 befreit, nicht befreit
    oder offen je nach den Wertungen. -/
theorem befreiung_beispiele :
    befreiung ⟨false, true, .ja, .ja⟩ = .keinAntrag ∧
    befreiung ⟨true, true, .nein, .nein⟩ = .befreit ∧
    befreiung ⟨true, false, .nein, .ja⟩ = .befreit ∧
    befreiung ⟨true, false, .nein, .nein⟩ = .nichtBefreit ∧
    befreiung ⟨true, false, .offen, .nein⟩ = .offen := by
  decide

/-- **Satz (Z 1 vor Z 2):** Wer die Befreiung beantragt und in der vorangegangenen Geltungsdauer seiner Berufung
    nachgekommen ist, ist zu befreien, gleich wie die Wertungen der Z 2 ausgehen (feststehend schlägt offen). -/
theorem gedient_befreit (b : Befreiungslage) (ha : b.antrag = true) (hg : b.vorigeListenGedient = true) :
    befreiung b = .befreit := by
  simp [befreiung, ha, hg]

/-- Grenze beidseitig (§ 4 Einleitung): 24 Monate sind zulässig, 25 nicht. -/
theorem befreiungsdauer_grenze : befreiungsdauerZulaessig 24 = true ∧ befreiungsdauerZulaessig 25 = false := by decide

/-- Befreiungslage aus Vorbringen: Antrag gestellt, in der vorangegangenen Geltungsdauer nicht gedient, keine Gefährdung
    öffentlicher Interessen; die Belastung aus den Vorbringen am Stichtag 1. 1. 2027. -/
def lageAus (vs : List Vorbringen) : Befreiungslage :=
  { antrag := true, vorigeListenGedient := false, belastung := belastung ⟨2027, 1, 1⟩ vs, gefaehrdung := .nein }

/-- **Rechtsprechungssatz (VwGH 2000/19/0154 X01, X03 bis X07, 99/10/0048 X03; ausgewiesen: die `nein` stehen in
    `Vorbringen.beitrag`, der Satz verallgemeinert sie auf Listen):** Besteht das Vorbringen nur aus Gründen, die der VwGH
    verworfen hat (Betreuungskosten, Beruf, Auslandsaufenthalt, andere wären weniger belastet, mangelnde Motivation), ist die
    Belastung `nein`, gleich wie viele es sind. -/
theorem verworfen_keine_belastung (stichtag : Datum) (vs : List Vorbringen) (h : ∀ v ∈ vs, v.verworfen = true) :
    belastung stichtag vs = .nein := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    have hv := h v (List.Mem.head _)
    have hrest := ih (fun w hw => h w (List.Mem.tail _ hw))
    simp only [belastung, List.foldr_cons] at hrest ⊢
    rw [hrest]
    cases v <;> simp_all [Vorbringen.verworfen, Vorbringen.beitrag, Wertung.oder]

/-- **Rechtsprechungssatz (VwGH 19. 12. 2000, 2000/19/0154):** Die Ordinationsmanagerin eines Zahnarztes (Einbußen des
    Dienstgebers: Beruf) mit zwei Kindern, die nicht allein erziehend ist (Betreuungskosten), ist nicht zu befreien. Annahmen
    aus `lageAus`: Antrag gestellt, in den vorangegangenen Jahreslisten nicht gedient, keine Gefährdung öffentlicher Interessen
    (der VwGH: dieser Fall „kann hier außer Betracht bleiben“). -/
theorem vwgh_2000_19_0154 : befreiung (lageAus [.beruf, .betreuungskosten]) = .nichtBefreit := by decide

/-- **Rechtsprechungssatz (VwGH 31. 5. 1999, 99/10/0048 X03):** Wer einen nicht bestimmbaren Teil des Jahres privat im
    Ausland verbringt, ist deshalb nicht zu befreien. Annahmen aus `lageAus`: Antrag gestellt, vorher nicht gedient, keine
    Gefährdung öffentlicher Interessen. -/
theorem vwgh_99_10_0048_ausland : befreiung (lageAus [.auslandsaufenthalt]) = .nichtBefreit := by decide

/-- **Rechtsprechungssatz (VwGH 99/10/0048 X01 nach den Materialien, Anwendung):** Eine allein erziehende Mutter einer
    Neunjährigen ohne ausreichende Unterstützung ist auf Antrag zu befreien. Grenze beidseitig an der Unmündigkeit (§ 21 Abs 2
    ABGB): Ein am 2. 1. 2013 geborenes Kind ist am 1. 1. 2027 noch unmündig (befreit); ein am 1. 1. 2013 geborenes hat das 14.
    Lebensjahr vollendet, dann trägt der Rechtssatz nicht, und die Belastung bleibt offen. Steht ausreichende Unterstützung zur
    Verfügung oder ist das offen, trägt er ebenfalls nicht, und die Befreiung bleibt offen (kein Umkehrschluss). Kommt ein
    verworfener Grund hinzu, ändert das nichts. Annahmen aus `lageAus`: Antrag gestellt, vorher nicht gedient, keine Gefährdung
    öffentlicher Interessen, Stichtag 1. 1. 2027. -/
theorem vwgh_99_10_0048_alleinerziehend :
    befreiung (lageAus [.alleinerziehend ⟨2017, 6, 1⟩ .nein]) = .befreit ∧
    befreiung (lageAus [.alleinerziehend ⟨2013, 1, 2⟩ .nein]) = .befreit ∧
    befreiung (lageAus [.alleinerziehend ⟨2013, 1, 1⟩ .nein]) = .offen ∧
    befreiung (lageAus [.alleinerziehend ⟨2017, 6, 1⟩ .ja]) = .offen ∧
    befreiung (lageAus [.alleinerziehend ⟨2017, 6, 1⟩ .offen]) = .offen ∧
    befreiung (lageAus [.mangelndeMotivation, .alleinerziehend ⟨2017, 6, 1⟩ .nein]) = .befreit := by
  decide

/-- Verfeinerungsordnung der Befreiung: flach mit dem offenen Ausgang `Befreiung.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Befreiung :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Befreiung.offen

/-- **Satz (Monotonie und Exaktheit der Befreiung):** Bei festem Antrag und fester Z 1 ist die Befreiung in den beiden
    Wertungen der Z 2 monoton und exakt. -/
theorem befreiung_monoton_exakt (antrag gedient : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung × Wertung => befreiung ⟨antrag, gedient, w.1, w.2⟩) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun w : Wertung × Wertung => befreiung ⟨antrag, gedient, w.1, w.2⟩) := by
  constructor
  · rintro ⟨a1, a2⟩ ⟨b1, b2⟩ ⟨h1, h2⟩
    show befreiung ⟨antrag, gedient, a1, a2⟩ = .offen ∨ befreiung ⟨antrag, gedient, a1, a2⟩ = befreiung ⟨antrag, gedient, b1, b2⟩
    change Wertung.Verfeinert a1 b1 at h1
    change Wertung.Verfeinert a2 b2 at h2
    simp only [Wertung.Verfeinert] at h1 h2
    revert h1 h2
    cases antrag <;> cases gedient <;> cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide
  · rintro ⟨a1, a2⟩ ho
    have ho' : befreiung ⟨antrag, gedient, a1, a2⟩ = .offen := Classical.byContradiction ho
    cases antrag <;> cases gedient <;> cases a1 <;> cases a2 <;> simp [befreiung, Wertung.oder] at ho'
    · exact ⟨(.nein, .nein), (.nein, .ja), ⟨Or.inr rfl, Or.inl rfl⟩, ⟨Or.inr rfl, Or.inl rfl⟩,
        (show befreiung ⟨true, false, .nein, .nein⟩ ≠ _ by decide), (show befreiung ⟨true, false, .nein, .ja⟩ ≠ _ by decide),
        (show ¬ (befreiung ⟨true, false, .nein, .nein⟩ = _ ∨ befreiung ⟨true, false, .nein, .nein⟩ = befreiung ⟨true, false, .nein, .ja⟩) by decide)⟩
    · exact ⟨(.nein, .nein), (.ja, .nein), ⟨Or.inl rfl, Or.inr rfl⟩, ⟨Or.inl rfl, Or.inr rfl⟩,
        (show befreiung ⟨true, false, .nein, .nein⟩ ≠ _ by decide), (show befreiung ⟨true, false, .ja, .nein⟩ ≠ _ by decide),
        (show ¬ (befreiung ⟨true, false, .nein, .nein⟩ = _ ∨ befreiung ⟨true, false, .nein, .nein⟩ = befreiung ⟨true, false, .ja, .nein⟩) by decide)⟩
    · exact ⟨(.nein, .nein), (.ja, .nein), ⟨Or.inl rfl, Or.inl rfl⟩, ⟨Or.inl rfl, Or.inl rfl⟩,
        (show befreiung ⟨true, false, .nein, .nein⟩ ≠ _ by decide), (show befreiung ⟨true, false, .ja, .nein⟩ ≠ _ by decide),
        (show ¬ (befreiung ⟨true, false, .nein, .nein⟩ = _ ∨ befreiung ⟨true, false, .nein, .nein⟩ = befreiung ⟨true, false, .ja, .nein⟩) by decide)⟩

/-! ## Sätze: Enthebungsantrag und Besetzungsrüge (§ 15 Abs 2, OGH RS0119077) -/

/-- **Grenze (§ 15 Abs 2):** Ein Antrag nach Beginn der Vernehmung des Angeklagten ist nie begründet, gleich wie gewichtig die
    Umstände sind (feststehend schlägt offen); davor entscheidet die Wertung. -/
theorem enthebungsantrag_frist (w : Wertung) :
    enthebungsantrag ⟨false, w⟩ = .nein ∧ enthebungsantrag ⟨true, w⟩ = w := by
  cases w <;> decide

/-- **Rechtsprechungssatz (OGH RS0119077, 15 Os 45/04; Beisatz T1, 13 Os 61/09h; ausgewiesen: die Lean-Aussage entfaltet die
    Definition `ruegeTraegt`, der Inhalt ist die Rechtsprechung):** Zweifel an der Befähigung können einen Enthebungsantrag
    tragen, wenn er rechtzeitig ist, aber nicht den Nichtigkeitsgrund des § 345 Abs 1 Z 1 StPO. Auch das feststehende Fehlen
    einer persönlichen Voraussetzung trägt ihn nicht, wenn der Laienrichter nach der Dienstliste herangezogen wurde: Die
    Richterin ist nach § 3 Z 5 nicht zu berufen, aber eine Rüge, sie sei zu Unrecht in der Liste gestanden, trägt den
    Nichtigkeitsgrund nicht; das Fehlen ist im Verfahren nach §§ 5 bis 9, 12 f und 15 geltend zu machen. -/
theorem rs0119077_ruege :
    enthebungsantrag ⟨true, .ja⟩ = .ja ∧ ruegeTraegt .zweifel = .nein ∧
    ergebnis richterin 2027 = .nichtBerufbar ∧ ruegeTraegt .zuUnrechtInDerListe = .nein ∧
    ruegeTraegt (.abweichung .ja) = .ja := by
  decide

end AustrianLawLean.GSchG.Berufung
