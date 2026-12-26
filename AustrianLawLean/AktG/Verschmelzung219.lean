import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.GmbHG.Verschmelzung96
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AktG.AblaufStimmrecht

/-!
# Aktiengesellschaft: Verschmelzung, Vertrag, Bericht und Prüfung (§§ 219 bis 220c AktG)

Bei einer **Verschmelzung** geht das Vermögen (samt Schulden) einer oder mehrerer Aktiengesellschaften auf eine andere über, ohne dass sie abgewickelt werden; ihre Aktionäre bekommen dafür Aktien
der übernehmenden oder neu gegründeten Gesellschaft. Dieses Modul rechnet den Vertrag und seinen Mindestinhalt, die Schlussbilanz mit der Frist von neun Monaten, den Bericht des Vorstands, den
Prüfer und die Prüfung durch den Aufsichtsrat. Die Beschlüsse der Hauptversammlung stehen in `HauptversammlungVerschmelzung221`, die Anmeldung und die Wirkungen in `VerschmelzungEintragung223`.
Jede Funktion bekommt den Tag, für den sie antworten soll; vor dem Beginn der gelesenen Fassung ist die Antwort `none`.

Die Verschmelzung von Gesellschaften mit beschränkter Haftung verweist auf diese Vorschriften (`GmbHG.Verschmelzung96`); deren Frist der Schlussbilanz (`schlussbilanzFrist96`) und deren Arten
(`art96`) werden hier verwendet. Die gleiche Frist steht in `UmgrStG.Gesellschaftsrecht`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 219 (`NOR12038721`), seit 1. Juli 1996, § 220 (`NOR40070163`), seit 1. Jänner 2007, § 220a (`NOR40109363`), § 220b (`NOR40109364`), beide seit 1. August 2009, § 220c (`NOR40130154`), seit 1. August 2011.
Die Vorfassungen werden nicht gerechnet.

Übergang (§ 262 Abs 16 AktG): Auf Hauptversammlungen, die vor dem 1. August 2009 einberufen wurden, sind §§ 220a, 220b Abs 5 und 220c in der alten Fassung anzuwenden. Die Funktionen fragen
nur nach dem Tag; wann einberufen wurde, ist nicht Eingabe.

Zitate:
* **§ 219 AktG:**
  * § 219 Satz 1 AktG: „Aktiengesellschaften können unter Ausschluß der Abwicklung verschmolzen werden.“
  * § 219 Satz 2 AktG: „Die Verschmelzung kann erfolgen“
  * § 219 Z 1 AktG: „durch Übertragung des Vermögens einer Gesellschaft oder mehrerer Gesellschaften (übertragende Gesellschaften) im Weg der Gesamtrechtsnachfolge auf eine andere bestehende Gesellschaft (übernehmende Gesellschaft) gegen Gewährung von Aktien dieser Gesellschaft (Verschmelzung durch Aufnahme), oder“
  * § 219 Z 2 AktG: „durch Übertragung der Vermögen zweier oder mehrerer Gesellschaften (übertragende Gesellschaften) im Weg der Gesamtrechtsnachfolge auf eine von ihnen dadurch gegründete neue Gesellschaft gegen Gewährung von Aktien dieser Gesellschaft (Verschmelzung durch Neugründung).“
* **§ 220 AktG:**
  * § 220 Abs 1 AktG: „Die Vorstände der an der Verschmelzung beteiligten Gesellschaften haben einen Verschmelzungsvertrag abzuschließen oder einen schriftlichen Entwurf aufzustellen.“
  * § 220 Abs 2 Satz 1 AktG: „Der Vertrag oder dessen Entwurf muß mindestens folgenden Inhalt haben:“
  * § 220 Abs 2 Z 1 AktG: „die Firma und den Sitz der an der Verschmelzung beteiligten Gesellschaften;“
  * § 220 Abs 2 Z 2 AktG: „die Vereinbarung über die Übertragung des Vermögens jeder übertragenden Gesellschaft im Weg der Gesamtrechtsnachfolge;“
  * § 220 Abs 2 Z 3 AktG: „das Umtauschverhältnis der Aktien, gegebenenfalls die Höhe der baren Zuzahlungen und weiters die Einzelheiten für die Gewährung von Aktien der übernehmenden Gesellschaft; werden keine Aktien gewährt (§ 224), sind die Gründe hiefür anzugeben;“
  * § 220 Abs 2 Z 4 AktG: „den Zeitpunkt, von dem an diese Aktien einen Anspruch auf einen Anteil am Bilanzgewinn gewähren, sowie alle Besonderheiten in bezug auf diesen Anspruch;“
  * § 220 Abs 2 Z 5 AktG: „den Stichtag, von dem an die Handlungen der übertragenden Gesellschaften als für Rechnung der übernehmenden Gesellschaft vorgenommen gelten (Verschmelzungsstichtag);“
  * § 220 Abs 2 Z 6 AktG: „die Rechte, welche die übernehmende Gesellschaft einzelnen Aktionären sowie den Inhabern von Vorzugsaktien, Schuldverschreibungen und Genußrechten gewährt, oder die für diese Personen vorgesehenen Maßnahmen;“
  * § 220 Abs 2 Z 7 AktG: „jeden besonderen Vorteil, der einem Mitglied des Vorstands oder des Aufsichtsrats, einem Abschlußprüfer der an der Verschmelzung beteiligten Gesellschaften oder einem Verschmelzungsprüfer gewährt wird.“
  * § 220 Abs 3 Satz 1 AktG: „Jede übertragende Gesellschaft hat auf den Verschmelzungsstichtag eine Schlußbilanz aufzustellen.“
  * § 220 Abs 3 Satz 2 AktG: „Für sie gelten die Vorschriften des UGB über den Jahresabschluß und dessen Prüfung sinngemäß; sie braucht nicht veröffentlicht zu werden.“
  * § 220 Abs 3 Satz 3 AktG: „Die Schlußbilanzen müssen auf einen höchstens neun Monate vor der Anmeldung der Verschmelzung liegenden Stichtag aufgestellt werden.“
* **§ 220a AktG:**
  * § 220a Satz 1 AktG: „Die Vorstände jeder der an der Verschmelzung beteiligten Gesellschaften haben einen ausführlichen schriftlichen Bericht zu erstatten, in dem die voraussichtlichen Folgen der Verschmelzung, der Verschmelzungsvertrag oder dessen Entwurf und insbesondere das Umtauschverhältnis der Aktien, gegebenenfalls die Höhe der baren Zuzahlungen sowie die Maßnahmen gemäß § 226 Abs. 3 rechtlich und wirtschaftlich erläutert und begründet werden.“
  * § 220a Satz 2 AktG: „Auf besondere Schwierigkeiten bei der Bewertung der Unternehmen ist hinzuweisen.“
  * § 220a Satz 3 AktG: „§ 118 Abs. 3 ist sinngemäß anzuwenden.“
* **§ 220b AktG:**
  * § 220b Abs 1 AktG: „Der Verschmelzungsvertrag oder dessen Entwurf ist für jede der an der Verschmelzung beteiligten Gesellschaften durch einen Verschmelzungsprüfer zu prüfen.“
  * § 220b Abs 2 Satz 1 AktG: „Der Verschmelzungsprüfer wird für jede der beteiligten Gesellschaften vom Aufsichtsrat bestellt.“
  * § 220b Abs 2 Satz 2 AktG: „Die Prüfung durch einen gemeinsamen Prüfer für alle beteiligten Gesellschaften ist zulässig, wenn dieser Prüfer auf gemeinsamen Antrag der Aufsichtsräte durch das Gericht, in dessen Sprengel die übernehmende Gesellschaft ihren Sitz hat, bestellt wird.“
  * § 220b Abs 2 Satz 3 AktG: „In diesem Fall gilt § 270 Abs. 5 UGB sinngemäß.“
  * § 220b Abs 3 Satz 1 AktG: „Für die Auswahl, das Auskunftsrecht und die Verantwortlichkeit des Verschmelzungsprüfers gelten die §§ 268 Abs. 4, 271, 271a, 272 und 275 UGB sinngemäß.“
  * § 220b Abs 3 Satz 2 AktG: „Das Auskunftsrecht besteht gegenüber allen an der Verschmelzung beteiligten Gesellschaften.“
  * § 220b Abs 3 Satz 3 AktG: „Die Haftung besteht gegenüber den an der Verschmelzung beteiligten Gesellschaften und deren Aktionären.“
  * § 220b Abs 4 Satz 1 AktG: „Der Verschmelzungsprüfer hat über das Ergebnis der Prüfung schriftlich zu berichten.“
  * § 220b Abs 4 Satz 2 AktG: „Der Prüfungsbericht kann auch gemeinsam für die beteiligten Gesellschaften erstattet werden.“
  * § 220b Abs 4 Satz 3 AktG: „Er ist mit einer Erklärung darüber abzuschließen, ob das vorgeschlagene Umtauschverhältnis der Aktien und gegebenenfalls die Höhe der baren Zuzahlungen angemessen ist.“
  * § 220b Abs 4 Satz 4 AktG: „Dabei ist insbesondere anzugeben,“
  * § 220b Abs 4 Z 1 AktG: „nach welchen Methoden das vorgeschlagene Umtauschverhältnis ermittelt worden ist;“
  * § 220b Abs 4 Z 2 AktG: „aus welchen Gründen die Anwendung dieser Methoden angemessen ist;“
  * § 220b Abs 4 Z 3 AktG: „welches Umtauschverhältnis sich bei der Anwendung verschiedener Methoden, sofern mehrere angewendet worden sind, jeweils ergeben würde; zugleich ist dazu Stellung zu nehmen, welche Gewichtung diesen Methoden bei der Bestimmung des Umtauschverhältnisses beigemessen wurde, und darauf hinzuweisen, ob und welche besonderen Schwierigkeiten bei der Bewertung aufgetreten sind.“
  * § 220b Abs 4 Schlussteil AktG: „Die Verschmelzungsprüfer haben ihren Prüfungsbericht den Vorständen und den Mitgliedern der Aufsichtsräte der beteiligten Gesellschaften vorzulegen.“
  * § 220b Abs 5 AktG: „Besteht in sinngemäßer Anwendung von § 133 Abs. 3 zweiter Satz ein Geheimhaltungsinteresse, so hat der Verschmelzungsprüfer auch eine darauf Bedacht nehmende Fassung vorzulegen, die zur Einsicht der Aktionäre bestimmt ist (§ 221a Abs. 2 Z 5).“
* **§ 220c AktG:**
  * § 220c Satz 1 AktG: „Die Aufsichtsräte der an der Verschmelzung beteiligten Gesellschaften haben die beabsichtigte Verschmelzung auf der Grundlage des Verschmelzungsberichts und des Prüfungsberichts zu prüfen und darüber einen schriftlichen Bericht zu erstatten; § 118 Abs. 3 ist sinngemäß anzuwenden.“
  * § 220c Satz 2 AktG: „Die Prüfung durch den Aufsichtsrat der übernehmenden Gesellschaft kann entfallen, wenn für den Erwerb von Unternehmen gemäß § 95 Abs. 5 Z 1 eine Betragsgrenze festgesetzt wurde und der Buchwert der übertragenden Gesellschaft diese Betragsgrenze nicht überschreitet.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze: ‚AktG §219‘ achtzehn Treffer (Normzeilen gesehen, Volltexte nicht gelesen), ‚AktG §220‘ vier (gelesen), ‚AktG §220a‘, ‚§220b‘ und ‚§220c‘ keine. Entscheidungstexte: zur Frist der Schlussbilanz drei, davon 6Ob253/16y in Auszügen gelesen.

* **OGH RS0117286** (6Ob111/02w, `ECLI:AT:OGH0002:2003:RS0117286`): »Für die Fristwahrung ist nicht unbedingt die vollständige Anmeldung notwendig, wenn fehlende Unterlagen nachgereicht werden können. Nur bei schwerwiegenden Mängeln (wie beim Fehlen des Verschmelzungsvertrages oder des Umwandlungsplanes überhaupt), die einen Verbesserungsauftrag des Firmenbuchgerichtes im Sinn des § 17 FBG ausschließen, kann die neunmonatige Frist des § 220 Abs 3 AktG nicht gewahrt werden.«
  Gerechnet über `schlussbilanzFrist96`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Keine Aktien (§ 220 Abs 2 Z 3):** Werden keine Aktien gewährt, sind die Gründe anzugeben; `erforderlich220` liest, dass dann Umtauschverhältnis, Zuzahlungen und Einzelheiten der Gewährung (und der Gewinnanspruch nach Z 4) wegfallen.
* **Richtung der neun Monate (§ 220 Abs 3 Satz 3):** ‚einen höchstens neun Monate vor der Anmeldung … liegenden Stichtag‘ lässt sich vom Stichtag vorwärts (so gerechnet, `schlussbilanzFrist96`) oder
  von der Anmeldung zurück lesen; die beiden Richtungen können an Monatsenden und freien Tagen abweichen. OGH 5Ob137/01k liest die ähnlich gebaute Frist des § 221a Abs 2 Z 3 als Rückrechnung.
* **Schutzklausel im Bericht (§ 220a Satz 3, § 220c Satz 1):** § 118 Abs 3 ‚sinngemäß‘: gelesen, dass eine Angabe im Bericht wegbleiben darf, soweit die Auskunft verweigert werden dürfte (`angabeBericht220`, ab 20. Juli 2015).
* **Frist an einem freien Tag:** Endet das Neunmonatsende an einem Samstag, Sonntag oder Feiertag, ist offen, ob es sich verschiebt (siehe `UmgrStG.Gesellschaftsrecht`).

## Befunde

* **Verschmolzen werden kann durch Aufnahme oder durch Neugründung, ohne Abwicklung (`verschmelzung219_beispiele`).**
* **Der Vertrag braucht sieben Punkte; fehlende werden aufgezählt (`vertragsinhalt220_beispiele`).** Was bei einem fehlenden Punkt folgt, sagt § 220 nicht. Gibt es nur für einen Teil Aktien, braucht er das Umtauschverhältnis und die Gründe für den Rest.
* **Was der Gesellschaft erheblich schadet oder strafbar wäre, darf im Bericht wegbleiben (`angabeBericht220_beispiele`).**
* **Die Schlussbilanz darf bei der Anmeldung höchstens neun Monate alt sein (`schlussbilanz220_beispiele`).** Ein Stichtag 31. Dezember verlangt die Anmeldung bis 30. September.
* **Der gemeinsame Verschmelzungsprüfer wird nur vom Gericht bestellt (`pruefer220b_beispiele`).**
* **Der Aufsichtsrat der übernehmenden Gesellschaft muss nur dann nicht prüfen, wenn eine Betragsgrenze festgesetzt ist und der Buchwert sie nicht überschreitet (`aufsichtsrat220c_beispiele`).**

**Annahmen:** (1) Kodierung: `besteht` = Pflicht, Recht oder Folge besteht, `ausgeschlossen` = sie ist ausgeschlossen oder entfällt, `nichtGeregelt` = der Text sagt nichts, `offen` = Wertung oder Lesart fehlt. (2) Bloße Aufzählungen sind Listen. (3) ‚Ausführlich‘ und ‚rechtlich und wirtschaftlich erläutert‘ sind Wertungen.

## Nicht modelliert

* Der Inhalt der verwiesenen UGB-Vorschriften (§§ 268 Abs 4, 270 Abs 5, 271, 271a, 272 und 275 UGB) und der Rechnungslegung für die Schlussbilanz; der Verzicht nach § 232 (Paket 7b).
* @nicht-modelliert 10002070/p220b/abs2/satz3: Verweis auf § 270 Abs 5 UGB.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 219 bis 220c AktG, OGH RS0117286 | `verschmelzung219_beispiele`, `vertragsinhalt220_beispiele`, `schlussbilanz220_beispiele`, `pruefer220b_beispiele`, `aufsichtsrat220c_beispiele`

namespace AustrianLawLean.AktG.Verschmelzung219

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.GmbHG.Verschmelzung96 (Ziel96 Art96 art96 schlussbilanzFrist96)

/-- Erster Tag der gelesenen Fassung des § 219. -/
def ab219 : Datum := ⟨1996, 7, 1⟩
/-- Erster Tag der gelesenen Fassung des § 220. -/
def ab220 : Datum := ⟨2007, 1, 1⟩
/-- Erster Tag der gelesenen Fassungen der §§ 220a und 220b. -/
def ab220a : Datum := ⟨2009, 8, 1⟩
/-- Erster Tag der gelesenen Fassung des § 220c. -/
def ab220c : Datum := ⟨2011, 8, 1⟩

/-! ## Begriff (§ 219) -/

/-- **§ 219:** Kann diese Verschmelzung von Aktiengesellschaften erfolgen? `besteht`, wenn alle beteiligten Gesellschaften Aktiengesellschaften sind und eine der beiden Arten vorliegt (Aufnahme: mindestens
    eine übertragende; Neugründung: mindestens zwei), sonst sagt § 219 nichts. Ohne übertragende Gesellschaft `none`.
    * @key 10002070/p219/t1/satz1
    * @key 10002070/p219/t1/satz2
    * @key 10002070/p219/z1
    * @key 10002070/p219/z2 -/
def verschmelzbar219 (tag : Datum) (alleAktiengesellschaften : Bool) (ziel : Ziel96) (uebertragende : Nat) : Option Ausgang :=
  (art96 ziel uebertragende).bind fun a => giltAb ab219 tag (if alleAktiengesellschaften && a != .keineDerArten then .besteht else .nichtGeregelt)

/-- **§ 219 Satz 1:** ‚unter Ausschluß der Abwicklung‘: Ist die Verschmelzung möglich, werden die übertragenden Gesellschaften nicht abgewickelt.
    * @key 10002070/p219/t1/satz1 -/
def abwicklungAusgeschlossen219 (tag : Datum) (alleAktiengesellschaften : Bool) (ziel : Ziel96) (uebertragende : Nat) : Option Ausgang :=
  (verschmelzbar219 tag alleAktiengesellschaften ziel uebertragende).map fun v => match v with
    | .besteht => .ausgeschlossen
    | _ => .nichtGeregelt

/-! ## Vertrag und Schlussbilanz (§ 220) -/

/-- **§ 220 Abs 1:** Ist die Pflicht der Vorstände erfüllt? Ein abgeschlossener Verschmelzungsvertrag oder ein schriftlicher Entwurf.
    * @key 10002070/p220/abs1 -/
def vertragsgrundlage220 (tag : Datum) (vertragAbgeschlossen schriftlicherEntwurf : Bool) : Option Bool :=
  giltAb ab220 tag (vertragAbgeschlossen || schriftlicherEntwurf)

/-- Ein Punkt des Mindestinhalts (§ 220 Abs 2). -/
inductive Inhalt220 where
  | firmaUndSitz
  | uebertragungsvereinbarung
  | umtauschverhaeltnis
  | barzuzahlungHoehe
  | gewaehrungsEinzelheiten
  | gruendeKeineAktien
  | gewinnanspruch
  | verschmelzungsstichtag
  | rechteEinzelner
  | besondereVorteile
  deriving DecidableEq, Repr

/-- **§ 220 Abs 2:** Welche Punkte muss Vertrag oder Entwurf mindestens enthalten? `aktienGewaehrt`: ob Aktien der übernehmenden Gesellschaft gewährt werden; `fuerEinenTeilKeine`: ob für einen Teil
    keine gewährt werden (§ 224), dann zusätzlich die Gründe (ohne jede Gewährung ohne Bedeutung: nur die Gründe). `barzuzahlung`, `rechte` (Z 6: die für einzelne Aktionäre oder Inhaber von
    Vorzugsaktien, Schuldverschreibungen oder Genussrechten gewährten Rechte oder die für sie vorgesehenen Maßnahmen), `vorteil` (Z 7) nur, soweit es solche gibt.
    * @key 10002070/p220/abs2/satz1
    * @key 10002070/p220/abs2/z1
    * @key 10002070/p220/abs2/z2
    * @key 10002070/p220/abs2/z3
    * @key 10002070/p220/abs2/z4
    * @key 10002070/p220/abs2/z5
    * @key 10002070/p220/abs2/z6
    * @key 10002070/p220/abs2/z7 -/
def erforderlich220 (tag : Datum) (aktienGewaehrt fuerEinenTeilKeine barzuzahlung rechte vorteil : Bool) : Option (List Inhalt220) :=
  giltAb ab220 tag ([.firmaUndSitz, .uebertragungsvereinbarung] ++
    (if aktienGewaehrt then [.umtauschverhaeltnis] ++ (if barzuzahlung then [.barzuzahlungHoehe] else []) ++ [.gewaehrungsEinzelheiten, .gewinnanspruch] ++
      (if fuerEinenTeilKeine then [.gruendeKeineAktien] else []) else [.gruendeKeineAktien]) ++
    [.verschmelzungsstichtag] ++ (if rechte then [.rechteEinzelner] else []) ++ (if vorteil then [.besondereVorteile] else []))

/-- **§ 220 Abs 2:** Welche erforderlichen Punkte fehlen im Vertrag (`enthalten`)? Leere Liste: keiner. Die Folge eines fehlenden Punktes nennt der Absatz nicht.
    * @key 10002070/p220/abs2/satz1 -/
def fehlend220 (tag : Datum) (aktienGewaehrt fuerEinenTeilKeine barzuzahlung rechte vorteil : Bool) (enthalten : List Inhalt220) : Option (List Inhalt220) :=
  (erforderlich220 tag aktienGewaehrt fuerEinenTeilKeine barzuzahlung rechte vorteil).map fun l => l.filter fun i => !enthalten.contains i

/-- **§ 220 Abs 3 Satz 1:** Muss diese Gesellschaft eine Schlussbilanz auf den Verschmelzungsstichtag aufstellen? Jede übertragende ja; über die übernehmende sagt der Satz nichts.
    * @key 10002070/p220/abs3/satz1 -/
def schlussbilanzPflichtig220 (tag : Datum) (uebertragend : Bool) : Option Ausgang :=
  giltAb ab220 tag (folgeWenn (Wertung.ofBool uebertragend))

/-- Was für die Schlussbilanz gelten soll. -/
inductive Bilanzregel220 where
  /-- Die Vorschriften des UGB über den Jahresabschluss und dessen Prüfung. -/
  | ugbJahresabschlussUndPruefung
  /-- Die Veröffentlichung. -/
  | veroeffentlichung
  deriving DecidableEq, Repr

/-- **§ 220 Abs 3 Satz 2:** Die UGB-Vorschriften gelten sinngemäß; veröffentlicht werden muss sie nicht (Pflicht `ausgeschlossen`).
    * @key 10002070/p220/abs3/satz2 -/
def schlussbilanzRegel220 (tag : Datum) (r : Bilanzregel220) : Option Ausgang :=
  giltAb ab220 tag (match r with
    | .ugbJahresabschlussUndPruefung => .besteht
    | .veroeffentlichung => .ausgeschlossen)

/-- **§ 220 Abs 3 Satz 3:** Wahrt die Anmeldung vom Tag `anmeldung` die neun Monate ab dem Stichtag der Schlussbilanz (OGH RS0117286: ein schwerwiegender Mangel schadet)? `besteht` als notwendige
    Bedingung heißt hier ‚nicht geregelt‘ (erfüllt), `ausgeschlossen` nicht gewahrt, `offen` das strittige Ende an einem freien Tag und die zusätzlichen Tage im Frühjahr 2020. Rechnet wie `schlussbilanzFrist96`; Anmeldung vor dem Stichtag: `none`.
    * @key 10002070/p220/abs3/satz3 -/
def schlussbilanzFrist220 (k : Fristkalender) (stichtag anmeldung : KalenderTag) (schwerwiegenderMangel : Bool) : Option Ausgang :=
  (schlussbilanzFrist96 k stichtag anmeldung schwerwiegenderMangel).bind fun a => giltAb ab220 anmeldung.val a

/-! ## Bericht des Vorstands (§ 220a) -/

/-- Was der Verschmelzungsbericht erläutert und begründet. -/
inductive Berichtspunkt220a where
  | folgen
  | vertrag
  | umtauschverhaeltnis
  | barzuzahlungen
  | massnahmenNach226Abs3
  | bewertungsschwierigkeiten
  deriving DecidableEq, Repr

/-- **§ 220a Satz 1 und 2:** Was muss der Bericht erläutern (und worauf hinweisen)? Zuzahlungen und Maßnahmen nach § 226 Abs 3 nur, soweit es sie gibt; auf besondere Schwierigkeiten ist hinzuweisen, wenn es sie gibt.
    * @key 10002070/p220a/t1/satz1
    * @key 10002070/p220a/t1/satz2 -/
def berichtspunkte220a (tag : Datum) (barzuzahlung massnahmen besondereSchwierigkeiten : Bool) : Option (List Berichtspunkt220a) :=
  giltAb ab220a tag ([.folgen, .vertrag, .umtauschverhaeltnis] ++ (if barzuzahlung then [.barzuzahlungen] else []) ++
    (if massnahmen then [.massnahmenNach226Abs3] else []) ++ (if besondereSchwierigkeiten then [.bewertungsschwierigkeiten] else []))

/-- **§ 220a Satz 1:** Genügt der Bericht? Er muss schriftlich, ausführlich und rechtlich wie wirtschaftlich erläuternd sein (notwendige Bedingung; die beiden letzten sind Wertungen).
    * @key 10002070/p220a/t1/satz1 -/
def bericht220a (tag : Datum) (schriftlich : Bool) (ausfuehrlich rechtlichUndWirtschaftlich : Wertung) : Option Ausgang :=
  giltAb ab220a tag (notwendigeBedingung (Wertung.und (Wertung.ofBool schriftlich) (Wertung.und ausfuehrlich rechtlichUndWirtschaftlich)))

/-- **§ 220a Satz 3 und § 220c Satz 1 zweiter Halbsatz:** Gehört eine Angabe in den Bericht, oder darf sie wegbleiben? § 118 Abs 3 sinngemäß: erheblicher Nachteil oder Strafbarkeit (Wertungen) erlauben das
    Weglassen (`ausgeschlossen`), sonst `besteht`; fehlt eine Wertung `offen`. Rechnet wie `AktG.AblaufStimmrecht.auskunft118` (ab 20. Juli 2015).
    * @key 10002070/p220a/t1/satz3
    * @key 10002070/p220c/t1/satz1 -/
def angabeBericht220 (tag : Datum) (erheblicherNachteil strafbar : Wertung) : Option Ausgang :=
  AustrianLawLean.AktG.AblaufStimmrecht.auskunft118 tag .angelegenheitDerGesellschaft false .ja erheblicherNachteil strafbar none false 0

/-! ## Verschmelzungsprüfer (§ 220b) -/

/-- **§ 220b Abs 1:** Ist der Vertrag oder Entwurf für jede Gesellschaft zu prüfen? Ja. (Der Verzicht nach § 232 liegt in Paket 7b.)
    * @key 10002070/p220b/abs1 -/
def pruefung220b (tag : Datum) : Option Ausgang := giltAb ab220a tag .besteht

/-- Wie der Prüfer bestellt wird. -/
inductive Bestellweg220b where
  /-- Je Gesellschaft durch ihren Aufsichtsrat. -/
  | aufsichtsratJeGesellschaft
  /-- Ein gemeinsamer Prüfer, bestellt durch das Gericht. `antragGemeinsam`: auf gemeinsamen Antrag der Aufsichtsräte; `gerichtUebernehmendeSprengel`: das Gericht am Sitz der übernehmenden Gesellschaft. -/
  | gemeinsamDurchGericht (antragGemeinsam gerichtUebernehmendeSprengel : Bool)
  deriving DecidableEq, Repr

/-- **§ 220b Abs 2:** Ist die Bestellung zulässig? Durch den Aufsichtsrat jeder Gesellschaft, oder ein gemeinsamer Prüfer nur mit gemeinsamem Antrag beim Gericht des Sitzes der übernehmenden.
    * @key 10002070/p220b/abs2/satz1
    * @key 10002070/p220b/abs2/satz2 -/
def bestellungZulaessig220b (tag : Datum) (w : Bestellweg220b) : Option Ausgang :=
  giltAb ab220a tag (match w with
    | .aufsichtsratJeGesellschaft => folgeWenn .ja
    | .gemeinsamDurchGericht a g => notwendigeBedingung (Wertung.ofBool (a && g)))

/-- Wem gegenüber das Auskunftsrecht oder die Haftung besteht. -/
inductive Gegenueber220b where
  | beteiligteGesellschaft
  | aktionaer
  | andere
  deriving DecidableEq, Repr

/-- **§ 220b Abs 3:** Besteht das Auskunftsrecht des Prüfers bzw seine Haftung gegenüber dieser Person? Auskunft gegenüber allen beteiligten Gesellschaften; Haftung gegenüber ihnen und ihren Aktionären.
    Über andere sagt der Absatz nichts.
    * @key 10002070/p220b/abs3/satz2
    * @key 10002070/p220b/abs3/satz3 -/
def verhaeltnis220b (tag : Datum) (haftung : Bool) (g : Gegenueber220b) : Option Ausgang :=
  giltAb ab220a tag (match g with
    | .beteiligteGesellschaft => .besteht
    | .aktionaer => if haftung then .besteht else .nichtGeregelt
    | .andere => .nichtGeregelt)

/-- Eine Vorschrift des UGB, nach deren Geltung für den Prüfer gefragt wird. -/
inductive Vorschrift220b where
  | p268abs4 | p271 | p271a | p272 | p275
  /-- Eine andere. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 220b Abs 3 Satz 1:** Gilt die Vorschrift für Auswahl, Auskunftsrecht und Verantwortlichkeit sinngemäß? Die aufgezählten ja.
    * @key 10002070/p220b/abs3/satz1 -/
def verweis220b (tag : Datum) (v : Vorschrift220b) : Option Ausgang :=
  giltAb ab220a tag (if v = .andere then .nichtGeregelt else .besteht)

/-- Angaben im Prüfungsbericht. -/
inductive Angabe220b where
  | methoden
  | gruendeDerAngemessenheit
  | ergebnisJeMethode
  | gewichtung
  | bewertungsschwierigkeiten
  | angemessenheitserklaerung
  deriving DecidableEq, Repr

/-- **§ 220b Abs 4 Satz 3, 4 und Z 1 bis 3:** Was gehört in den Bericht? Immer die Erklärung zur Angemessenheit, die Methoden und warum sie angemessen sind; bei mehreren Methoden die Ergebnisse je Methode und die
    Gewichtung; auf besondere Schwierigkeiten ist hinzuweisen (Text: ‚ob und welche‘, also immer eine Aussage).
    * @key 10002070/p220b/abs4/satz3
    * @key 10002070/p220b/abs4/satz4
    * @key 10002070/p220b/abs4/z1
    * @key 10002070/p220b/abs4/z2
    * @key 10002070/p220b/abs4/z3 -/
def pruefungsberichtAngaben220b (tag : Datum) (mehrereMethoden : Bool) : Option (List Angabe220b) :=
  giltAb ab220a tag ([.angemessenheitserklaerung, .methoden, .gruendeDerAngemessenheit] ++
    (if mehrereMethoden then [.ergebnisJeMethode, .gewichtung] else []) ++ [.bewertungsschwierigkeiten])

/-- **§ 220b Abs 4 Satz 1:** Genügt die Form des Prüfungsberichts? Er muss schriftlich sein.
    * @key 10002070/p220b/abs4/satz1 -/
def pruefungsberichtForm220b (tag : Datum) (schriftlich : Bool) : Option Ausgang :=
  giltAb ab220a tag (notwendigeBedingung (Wertung.ofBool schriftlich))

/-- **§ 220b Abs 4 Satz 2:** Darf der Bericht gemeinsam für die beteiligten Gesellschaften erstattet werden? Ja.
    * @key 10002070/p220b/abs4/satz2 -/
def gemeinsamerBericht220b (tag : Datum) : Option Ausgang := giltAb ab220a tag .besteht

/-- Wem der Prüfungsbericht vorgelegt werden soll. -/
inductive Empfaenger220b where
  | vorstaendeDerBeteiligten
  | aufsichtsratsmitgliederDerBeteiligten
  | andere
  deriving DecidableEq, Repr

/-- **§ 220b Abs 4 Schlussteil:** Ist der Bericht diesem Kreis vorzulegen? Den Vorständen und den Mitgliedern der Aufsichtsräte.
    * @key 10002070/p220b/abs4/s1 -/
def vorlage220b (tag : Datum) (e : Empfaenger220b) : Option Ausgang :=
  giltAb ab220a tag (folgeWenn (Wertung.ofBool (e != .andere)))

/-- **§ 220b Abs 5:** Muss der Prüfer auch eine Fassung mit Bedacht auf die Geheimhaltung vorlegen (zur Einsicht der Aktionäre)? Bei einem Geheimhaltungsinteresse (§ 133 Abs 3 Satz 2 sinngemäß, Wertung).
    * @key 10002070/p220b/abs5 -/
def aktionaersfassung220b (tag : Datum) (geheimhaltungsinteresse : Wertung) : Option Ausgang :=
  giltAb ab220a tag (folgeWenn geheimhaltungsinteresse)

/-! ## Prüfung durch den Aufsichtsrat (§ 220c) -/

/-- **§ 220c Satz 1 und 2:** Muss der Aufsichtsrat dieser Gesellschaft prüfen und berichten? Ja, für jede beteiligte. Entfallen kann die Prüfung beim Aufsichtsrat der übernehmenden, wenn für den Erwerb von
    Unternehmen eine Betragsgrenze nach § 95 Abs 5 Z 1 festgesetzt ist und der Buchwert der übertragenden Gesellschaft (Cent) sie nicht überschreitet: dann `ausgeschlossen` (keine Pflicht), sonst `besteht`.
    * @key 10002070/p220c/t1/satz1
    * @key 10002070/p220c/t1/satz2 -/
def aufsichtsratPrueft220c (tag : Datum) (uebernehmende : Bool) (betragsgrenze : Option Nat) (buchwertUebertragende : Nat) : Option Ausgang :=
  giltAb ab220c tag (
    if uebernehmende && (match betragsgrenze with | some g => decide (buchwertUebertragende ≤ g) | none => false) then .ausgeschlossen
    else .besteht)

/-! ## Sätze -/

/-- **§ 219:** Aufnahme mit einer, Neugründung mit zwei übertragenden; nur eine bei Neugründung ist keine Verschmelzung nach § 219. -/
theorem verschmelzung219_beispiele :
    verschmelzbar219 ⟨2026, 12, 24⟩ true .bestehendeGesellschaft 1 = some .besteht ∧ verschmelzbar219 ⟨2026, 12, 24⟩ true .neueGesellschaft 2 = some .besteht ∧
    verschmelzbar219 ⟨2026, 12, 24⟩ true .neueGesellschaft 1 = some .nichtGeregelt ∧ verschmelzbar219 ⟨2026, 12, 24⟩ false .bestehendeGesellschaft 1 = some .nichtGeregelt ∧
    verschmelzbar219 ⟨2026, 12, 24⟩ true .bestehendeGesellschaft 0 = none ∧ verschmelzbar219 ⟨1996, 6, 30⟩ true .bestehendeGesellschaft 1 = none ∧
    abwicklungAusgeschlossen219 ⟨2026, 12, 24⟩ true .bestehendeGesellschaft 1 = some .ausgeschlossen ∧
    abwicklungAusgeschlossen219 ⟨2026, 12, 24⟩ true .neueGesellschaft 1 = some .nichtGeregelt := by decide

/-- **§ 220 Abs 1 und 2:** Vertrag oder Entwurf; ohne Aktien Gründe statt Umtauschverhältnis; fehlende Punkte. -/
theorem vertragsinhalt220_beispiele :
    vertragsgrundlage220 ⟨2026, 12, 24⟩ false true = some true ∧ vertragsgrundlage220 ⟨2026, 12, 24⟩ true false = some true ∧ vertragsgrundlage220 ⟨2026, 12, 24⟩ false false = some false ∧
    erforderlich220 ⟨2026, 12, 24⟩ true false true true true = some [.firmaUndSitz, .uebertragungsvereinbarung, .umtauschverhaeltnis, .barzuzahlungHoehe, .gewaehrungsEinzelheiten, .gewinnanspruch,
      .verschmelzungsstichtag, .rechteEinzelner, .besondereVorteile] ∧
    erforderlich220 ⟨2026, 12, 24⟩ false false true false false = some [.firmaUndSitz, .uebertragungsvereinbarung, .gruendeKeineAktien, .verschmelzungsstichtag] ∧
    fehlend220 ⟨2026, 12, 24⟩ true false false false false [.firmaUndSitz, .uebertragungsvereinbarung, .umtauschverhaeltnis, .gewaehrungsEinzelheiten, .gewinnanspruch] = some [.verschmelzungsstichtag] ∧
    fehlend220 ⟨2026, 12, 24⟩ false false false false false [.firmaUndSitz, .uebertragungsvereinbarung, .gruendeKeineAktien, .verschmelzungsstichtag] = some [] ∧
    erforderlich220 ⟨2006, 12, 31⟩ true false false false false = none := by decide

/-- **§ 220 Abs 2 Z 3:** Bekommt nur ein Teil Aktien, stehen Umtauschverhältnis und Gründe nebeneinander. -/
theorem teilweiseKeine220_beispiele :
    erforderlich220 ⟨2026, 12, 24⟩ true true false false false = some [.firmaUndSitz, .uebertragungsvereinbarung, .umtauschverhaeltnis, .gewaehrungsEinzelheiten, .gewinnanspruch,
      .gruendeKeineAktien, .verschmelzungsstichtag] ∧
    fehlend220 ⟨2026, 12, 24⟩ true true false false false [.firmaUndSitz, .uebertragungsvereinbarung, .umtauschverhaeltnis, .gewaehrungsEinzelheiten, .gewinnanspruch, .verschmelzungsstichtag]
      = some [.gruendeKeineAktien] := by decide

/-- **§ 220a Satz 3 und § 220c Satz 1:** Nur erheblicher Nachteil oder Strafbarkeit erlauben das Weglassen. -/
theorem angabeBericht220_beispiele :
    angabeBericht220 ⟨2026, 12, 24⟩ .nein .nein = some .besteht ∧ angabeBericht220 ⟨2026, 12, 24⟩ .ja .nein = some .ausgeschlossen ∧
    angabeBericht220 ⟨2026, 12, 24⟩ .nein .ja = some .ausgeschlossen ∧ angabeBericht220 ⟨2026, 12, 24⟩ .offen .nein = some .offen ∧
    angabeBericht220 ⟨2015, 7, 19⟩ .nein .nein = none := by decide

/-- **§ 220 Abs 3:** Stichtag 31. Dezember 2025: Anmeldung am 30. September 2026 wahrt, am 1. Oktober nicht. Stichtag 28. Februar 2026: Ende Samstag 28. November, Montag 30. November offen.
    Ein schwerwiegender Mangel wahrt nicht. -/
theorem schlussbilanz220_beispiele :
    schlussbilanzFrist220 argKalender (kt 2025 12 31) (kt 2026 9 30) false = some .nichtGeregelt ∧
    schlussbilanzFrist220 argKalender (kt 2025 12 31) (kt 2026 10 1) false = some .ausgeschlossen ∧
    schlussbilanzFrist220 argKalender (kt 2026 2 28) (kt 2026 11 30) false = some .offen ∧
    schlussbilanzFrist220 argKalender (kt 2025 12 31) (kt 2026 9 30) true = some .ausgeschlossen ∧
    schlussbilanzFrist220 argKalender (kt 2025 12 31) (kt 2025 12 30) false = none ∧
    schlussbilanzPflichtig220 ⟨2026, 12, 24⟩ true = some .besteht ∧ schlussbilanzPflichtig220 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    schlussbilanzRegel220 ⟨2026, 12, 24⟩ .ugbJahresabschlussUndPruefung = some .besteht ∧ schlussbilanzRegel220 ⟨2026, 12, 24⟩ .veroeffentlichung = some .ausgeschlossen := by decide +kernel

/-- **§ 220a:** Punkte des Berichts; schriftlich und ausführlich. -/
theorem bericht220a_beispiele :
    berichtspunkte220a ⟨2026, 12, 24⟩ false false false = some [.folgen, .vertrag, .umtauschverhaeltnis] ∧
    berichtspunkte220a ⟨2026, 12, 24⟩ true true true = some [.folgen, .vertrag, .umtauschverhaeltnis, .barzuzahlungen, .massnahmenNach226Abs3, .bewertungsschwierigkeiten] ∧
    bericht220a ⟨2026, 12, 24⟩ true .ja .ja = some .nichtGeregelt ∧ bericht220a ⟨2026, 12, 24⟩ false .ja .ja = some .ausgeschlossen ∧
    bericht220a ⟨2026, 12, 24⟩ true .offen .ja = some .offen ∧ bericht220a ⟨2009, 7, 31⟩ true .ja .ja = none := by decide

/-- **§ 220b:** Ein gemeinsamer Prüfer nur durch das Gericht der übernehmenden Gesellschaft auf gemeinsamen Antrag; die Haftung reicht zu den Aktionären, die Auskunft nicht. -/
theorem pruefer220b_beispiele :
    pruefung220b ⟨2026, 12, 24⟩ = some .besteht ∧
    bestellungZulaessig220b ⟨2026, 12, 24⟩ .aufsichtsratJeGesellschaft = some .besteht ∧
    bestellungZulaessig220b ⟨2026, 12, 24⟩ (.gemeinsamDurchGericht true true) = some .nichtGeregelt ∧
    bestellungZulaessig220b ⟨2026, 12, 24⟩ (.gemeinsamDurchGericht false true) = some .ausgeschlossen ∧
    bestellungZulaessig220b ⟨2026, 12, 24⟩ (.gemeinsamDurchGericht true false) = some .ausgeschlossen ∧
    verhaeltnis220b ⟨2026, 12, 24⟩ false .beteiligteGesellschaft = some .besteht ∧ verhaeltnis220b ⟨2026, 12, 24⟩ false .aktionaer = some .nichtGeregelt ∧
    verhaeltnis220b ⟨2026, 12, 24⟩ true .aktionaer = some .besteht ∧ verhaeltnis220b ⟨2026, 12, 24⟩ true .andere = some .nichtGeregelt ∧
    verweis220b ⟨2026, 12, 24⟩ .p275 = some .besteht ∧ verweis220b ⟨2026, 12, 24⟩ .andere = some .nichtGeregelt ∧
    pruefungsberichtAngaben220b ⟨2026, 12, 24⟩ false = some [.angemessenheitserklaerung, .methoden, .gruendeDerAngemessenheit, .bewertungsschwierigkeiten] ∧
    pruefungsberichtAngaben220b ⟨2026, 12, 24⟩ true = some [.angemessenheitserklaerung, .methoden, .gruendeDerAngemessenheit, .ergebnisJeMethode, .gewichtung, .bewertungsschwierigkeiten] ∧
    pruefungsberichtForm220b ⟨2026, 12, 24⟩ true = some .nichtGeregelt ∧ pruefungsberichtForm220b ⟨2026, 12, 24⟩ false = some .ausgeschlossen ∧
    gemeinsamerBericht220b ⟨2026, 12, 24⟩ = some .besteht ∧
    vorlage220b ⟨2026, 12, 24⟩ .vorstaendeDerBeteiligten = some .besteht ∧ vorlage220b ⟨2026, 12, 24⟩ .andere = some .nichtGeregelt ∧
    aktionaersfassung220b ⟨2026, 12, 24⟩ .ja = some .besteht ∧ aktionaersfassung220b ⟨2026, 12, 24⟩ .nein = some .nichtGeregelt := by decide

/-- **§ 220c:** Die übernehmende Gesellschaft mit Grenze 1 000 000 Cent: Buchwert an der Grenze entfällt, darüber nicht; die übertragende prüft immer. -/
theorem aufsichtsrat220c_beispiele :
    aufsichtsratPrueft220c ⟨2026, 12, 24⟩ true (some 1000000) 1000000 = some .ausgeschlossen ∧
    aufsichtsratPrueft220c ⟨2026, 12, 24⟩ true (some 1000000) 1000001 = some .besteht ∧
    aufsichtsratPrueft220c ⟨2026, 12, 24⟩ true none 0 = some .besteht ∧
    aufsichtsratPrueft220c ⟨2026, 12, 24⟩ false (some 1000000) 500 = some .besteht ∧
    aufsichtsratPrueft220c ⟨2011, 7, 31⟩ true none 0 = none := by decide

/-- **Fassungsgrenzen (§§ 219 bis 220c):** Am Tag vor dem Beginn der Fassung keine Antwort, am ersten Tag eine. -/
theorem fassung219_grenzen :
    verschmelzbar219 ⟨1996, 7, 1⟩ true .bestehendeGesellschaft 1 = some .besteht ∧
    abwicklungAusgeschlossen219 ⟨1996, 6, 30⟩ true .bestehendeGesellschaft 1 = none ∧
    vertragsgrundlage220 ⟨2006, 12, 31⟩ true true = none ∧ vertragsgrundlage220 ⟨2007, 1, 1⟩ true true = some true ∧
    erforderlich220 ⟨2007, 1, 1⟩ true false false false false ≠ none ∧
    schlussbilanzPflichtig220 ⟨2006, 12, 31⟩ true = none ∧ schlussbilanzPflichtig220 ⟨2007, 1, 1⟩ true = some .besteht ∧
    schlussbilanzRegel220 ⟨2006, 12, 31⟩ .veroeffentlichung = none ∧ schlussbilanzRegel220 ⟨2007, 1, 1⟩ .veroeffentlichung = some .ausgeschlossen ∧
    schlussbilanzFrist220 argKalender (kt 2006 1 31) (kt 2006 12 31) false = none ∧ (schlussbilanzFrist220 argKalender (kt 2006 6 30) (kt 2007 1 1) false).isSome ∧
    berichtspunkte220a ⟨2009, 7, 31⟩ false false false = none ∧ berichtspunkte220a ⟨2009, 8, 1⟩ false false false ≠ none ∧
    bericht220a ⟨2009, 8, 1⟩ true .ja .ja = some .nichtGeregelt ∧
    pruefung220b ⟨2009, 7, 31⟩ = none ∧ pruefung220b ⟨2009, 8, 1⟩ = some .besteht ∧
    bestellungZulaessig220b ⟨2009, 7, 31⟩ .aufsichtsratJeGesellschaft = none ∧ bestellungZulaessig220b ⟨2009, 8, 1⟩ .aufsichtsratJeGesellschaft = some .besteht ∧
    verhaeltnis220b ⟨2009, 7, 31⟩ true .aktionaer = none ∧ verhaeltnis220b ⟨2009, 8, 1⟩ true .aktionaer = some .besteht ∧
    verweis220b ⟨2009, 7, 31⟩ .p275 = none ∧ verweis220b ⟨2009, 8, 1⟩ .p275 = some .besteht ∧
    pruefungsberichtAngaben220b ⟨2009, 7, 31⟩ true = none ∧ pruefungsberichtAngaben220b ⟨2009, 8, 1⟩ true ≠ none ∧
    pruefungsberichtForm220b ⟨2009, 7, 31⟩ true = none ∧ pruefungsberichtForm220b ⟨2009, 8, 1⟩ true = some .nichtGeregelt ∧
    gemeinsamerBericht220b ⟨2009, 7, 31⟩ = none ∧ gemeinsamerBericht220b ⟨2009, 8, 1⟩ = some .besteht ∧
    vorlage220b ⟨2009, 7, 31⟩ .andere = none ∧ vorlage220b ⟨2009, 8, 1⟩ .andere = some .nichtGeregelt ∧
    aktionaersfassung220b ⟨2009, 7, 31⟩ .ja = none ∧ aktionaersfassung220b ⟨2009, 8, 1⟩ .ja = some .besteht ∧
    aufsichtsratPrueft220c ⟨2011, 8, 1⟩ true none 0 = some .besteht := by decide +kernel

/-- **§ 220b Abs 3 und 4:** Jede genannte Vorschrift und beide Empfängerkreise. -/
theorem verweis220b_beispiele :
    [Vorschrift220b.p268abs4, .p271, .p271a, .p272, .p275].all (fun p => verweis220b ⟨2026, 12, 25⟩ p == some .besteht) = true ∧
    verweis220b ⟨2026, 12, 25⟩ .p268abs4 = some .besteht ∧ verweis220b ⟨2026, 12, 25⟩ .p271a = some .besteht ∧
    verweis220b ⟨2026, 12, 25⟩ .p272 = some .besteht ∧ verweis220b ⟨2026, 12, 25⟩ .p271 = some .besteht ∧
    vorlage220b ⟨2026, 12, 25⟩ .aufsichtsratsmitgliederDerBeteiligten = some .besteht := by decide

end AustrianLawLean.AktG.Verschmelzung219
