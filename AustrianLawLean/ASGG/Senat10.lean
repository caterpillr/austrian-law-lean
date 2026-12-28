import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.JN.Abstimmung

/-!
# Wer entscheidet am Arbeits- und Sozialgericht: Senate, Vorsitzender, Abstimmung (§§ 10 bis 14 ASGG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 10 (`NOR12011270`), § 11 (`NOR12015023`), § 11a (`NOR40030100`), § 11b (`NOR40030101`), § 12 (`NOR40124903`), § 13 (`NOR40243578`), § 14 (`NOR12011274`). § 11a in dieser Fassung gilt für Verfahren mit Klage nach dem 31. Dezember 2002 (Art XI Abs 2 BGBl. I Nr. 76/2002, am BGBl gelesen); für ältere Klagen gibt `zulaessig` keine Antwort. § 11b Abs 1 in dieser Fassung steht seit 1. Jänner 2003 in Kraft (Art XI Abs 1, dieser Teil ist nicht in Abs 2 genannt); für frühere Tagsatzungen gibt `ohneLaienrichter` keine Antwort. Die Teile `zustimmungWirksam` und `befugtAllein` haben keinen Stichtag und gelten nur in diesem Rahmen. Ältere Fassungen sind nicht gelesen.

**Befund** (`asgg_drei_richter_und_zwei_laien`): Ein Urteil erster Instanz fällt ein Senat aus einem Richter und zwei fachkundigen Laienrichtern.

**Befund** (`asgg_allein_nur_mit_zustimmung`): Ohne einen fehlenden Laienrichter verhandelt der Vorsitzende nur allein, wenn beide Parteien ausdrücklich zustimmen, und er fällt dabei kein Urteil.

Zitate:
* § 10 Abs 1 ASGG: „Soweit nichts anderes angeordnet ist, wird die Arbeits- und Sozialgerichtsbarkeit in Senaten ausgeübt.“
* § 10 Abs 2 ASGG: „Die Senate sind aus Richtern und fachkundigen Laienrichtern zusammenzusetzen; ein Richter hat den Vorsitz zu führen.“
* § 11 Abs 1 ASGG: „Die Senate der Landesgerichte haben sich aus einem Richter und zwei fachkundigen Laienrichtern, die Senate der Oberlandesgerichte und die einfachen Senate des Obersten Gerichtshofs (§ 6 des Bundesgesetzes über den Obersten Gerichtshof, BGBl. Nr. 328/1968) aus drei Richtern und zwei fachkundigen Laienrichtern zusammenzusetzen.“
* § 11 Abs 2 ASGG: „Der Dreiersenat des Obersten Gerichtshofs hat sich ausschließlich aus drei Richtern, der verstärkte Senat aus sieben Richtern und vier fachkundigen Laienrichtern (§§ 7 und 8 des Bundesgesetzes über den Obersten Gerichtshof) zusammenzusetzen.“
* § 11 Abs 3 ASGG: „Der § 7a Abs. 1 und 2 JN, RGBl. Nr. 111/1895, ist nicht anzuwenden; die sonstigen Bestimmungen über die Aufgaben des Vorsitzenden bleiben unberührt.“
* § 11 Abs 4 ASGG: „Über die Ablehnung eines Richters oder fachkundigen Laienrichters haben die Landesgerichte, die Oberlandesgerichte und der Oberste Gerichtshof durch Senate zu entscheiden, die sich aus drei Richtern zusammensetzen.“
* § 11a Abs 1 ASGG: „In Verfahren erster Instanz ist der Vorsitzende auch befugt,“
  * Z 1: „über die Bewilligung gerichtlicher Aufkündigungen sowie über Anträge auf Erlassung von Übergabs- und Übernahmsaufträgen (§§ 560 bis 570 ZPO) zu entscheiden;“
  * Z 2: „eine gütliche Beilegung eines Rechtsstreits oder die Herbeiführung eines gerichtlichen Vergleichs über einzelne Streitpunkte zu versuchen; kommt ein Vergleich zustande, so kann er dessen Inhalt auf Antrag in ein gerichtliches Protokoll aufnehmen; dies auch wenn es an der nach § 11b erforderlichen qualifizierten Vertretung mangelt;“
  * Z 3: „in und außerhalb der mündlichen Verhandlung Beschlüsse, ausgenommen Endbeschlüsse, zu fassen und einstweilige Verfügungen zu erlassen.“
* § 11a Abs 2 ASGG: „Die Oberlandesgerichte haben durch Senate, die sich nur aus drei Richtern zusammensetzen (Dreiersenate der Oberlandesgerichte), zu entscheiden über“
  * Z 1: „Angelegenheiten nach dem Abs. 1 Z 2 und 3,“
  * Z 2: „Rekurse, die gegen Beschlüsse, ausgenommen Endbeschlüsse, erhoben werden, sowie“
  * Z 3: „eine Mitteilung an den Berufungsgegner nach § 473a ZPO, wenn darüber in nicht öffentlicher Sitzung befunden wird.“
* § 11a Abs 3 ASGG: „Der Oberste Gerichtshof hat durch einen Dreiersenat (§ 7 des Bundesgesetzes über den Obersten Gerichtshof) zu entscheiden über“
  * Z 1: „Angelegenheiten nach dem Abs. 1 Z 3 sowie“
  * Z 2: „Rechtsmittel gegen die nach Abs. 2 Z 1 und 2 gefaßten“
* § 11a Abs 4 ASGG: „Eine Nichtigkeit (§ 477 Abs. 1 Z 2 ZPO) liegt auch dann nicht vor, wenn an Stelle des Vorsitzenden im Verfahren erster Instanz oder der Dreiersenate im Rechtsmittelverfahren (Abs. 2 und 3) Senate nach § 11 Abs. 1 entschieden haben.“
* § 11b Abs 1 Satz 1 ASGG: „Ist auch nur einer der geladenen fachkundigen Laienrichter zu einer Tagsatzung zur mündlichen Streitverhandlung nicht erschienen und ist innerhalb kurzer Zeit auch kein anderer zur Stelle, so kann der Vorsitzende diese Tagsatzung zur mündlichen Streitverhandlung allein durchführen, wenn beide Parteien dem ausdrücklich zustimmen.“
* § 11b Abs 1 Satz 2 ASGG: „Die Zustimmung der nicht qualifiziert vertretenen Partei (§ 40 Abs. 1) ist nur dann wirksam, wenn sie vorher durch den Vorsitzenden über die Möglichkeit, ihre Zustimmung zu verweigern, und die Rechtsfolgen ihrer Erklärung belehrt und diese Belehrung im Verhandlungsprotokoll beurkundet worden ist.“
* § 11b Abs 1 Satz 3 ASGG: „Vorbehaltlich des Abs. 2 hat der Vorsitzende in diesem Fall alle Befugnisse des Senats.“
* § 11b Abs 2 ASGG: „Der Vorsitzende kann auch die Verhandlung für geschlossen erklären; er darf jedoch kein Urteil und keinen Endbeschluß fällen; seine Beweisaufnahmen sind solchen eines beauftragten Richters gleichzuhalten.“
* § 11b Abs 3 ASGG: „Die Abs. 1 und 2 sind im Verfahren vor dem Berufungsgericht mit der Maßgabe sinngemäß anzuwenden, daß die drei Richter die Tagsatzung durchführen können.“
* § 12 Abs 1 ASGG: „Die für die jeweilige Rechtsstreitigkeit zuzuziehenden fachkundigen Laienrichter werden durch ihre Ladung vom Vorsitzenden bestimmt; vorbehaltlich des Abs. 3 zweiter Halbsatz haben sie je zur Hälfte dem Kreis der Arbeitgeber und dem der Arbeitnehmer anzugehören.“
* § 12 Abs 3 ASGG: „In Sozialrechtssachen sollen die fachkundigen Laienrichter den Berufsgruppen der Versicherten und ihrer Arbeitgeber angehören, wenn im Einzelfall besondere Kenntnisse bezüglich der Berufsausübung der Versicherten von Bedeutung sein können; in Streitsachen nach dem Gewerblichen Sozialversicherungsgesetz, BGBl. Nr. 560/1978, dem Bauern-Sozialversicherungsgesetz, BGBl. Nr. 559/1978, dem Bundesgesetz über die Sozialversicherung freiberuflich selbständig Erwerbstätiger, BGBl. Nr. 624/1978, dem Bundesgesetz über die Gewährung der Leistung der Betriebshilfe (des Wochengeldes) an Mütter, die in der gewerblichen Wirtschaft oder in der Land- und Forstwirtschaft selbständig erwerbstätig sind, BGBl. Nr. 359/1982, und – wenn der Kläger ein Notar ist – nach dem Notarversicherungsgesetz 1972, BGBl. Nr. 66, haben alle fachkundigen Laienrichter dem Kreis der Arbeitgeber anzugehören.“
* § 13 Abs 1 ASGG: „Im Verfahren erster Instanz haben zuerst die fachkundigen Laienrichter ihre Stimme abzugeben, und zwar der an Lebensjahren ältere vor dem an Lebensjahren jüngeren.“
* § 13 Abs 2 Satz 1 ASGG: „Im Rechtsmittelverfahren gilt der Abs. 1 mit der Maßgabe, daß vor den fachkundigen Laienrichtern der Berichterstatter seine Stimme abzugeben hat.“
* § 14 ASGG: „Arbeits- und Sozialrechtssachen sind bei den Gerichtshöfen erster und zweiter Instanz jeweils zwei Vorsitzenden (Senaten) zuzuweisen, einer größeren Anzahl von Vorsitzenden (Senaten) nur dann, wenn zwei Vorsitzende (Senate) bereits ausgelastet sind; die zusätzliche Anzahl an Vorsitzenden (Senaten) soll so gering wie möglich sein.“ „Den einzelnen Vorsitzenden (Senaten) sind Arbeits- und Sozialrechtssachen in gleichem Verhältnis zueinander zuzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH-Rechtssätze, abgefragt am 28. Dezember 2026 (`ASGG §10` 4 Treffer, `§11` 18, `§11a` 22, `§11b` 5, `§12` 12, `§13` 1, `§14` 0; je höchstens zehn gelesen). VwGH und VfGH nicht abgefragt.
* § 10, OGH **RS0085489** (`ECLI:AT:OGH0002:1992:RS0085489`, 9ObA1/92; 4Ob84/22i; 2022-10-18): Ein Verstoß gegen die Besetzung wird nach § 37 ASGG behandelt (`ASGG.Zustaendigkeitsmangel37`).
* § 11, OGH **RS0085500** (`ECLI:AT:OGH0002:1988:RS0085500`, 9ObA198/88; 9ObA132/07p; 2007-11-28): »Eine unrichtige Gerichtsbesetzung liegt im Falle eines Verstoßes gegen § 11 ASGG immer dann vor, wenn die Senatsbesetzung der in dieser Bestimmung vorgesehenen Regelung nicht entspricht, gleichgültig ob die Zahl der Richter oder fachkundigen Laienrichter überschritten oder unterschritten wird, oder ob nur (ein) Richter oder nur fachkundige Laienrichter dem Senat angehört haben.«
* § 11, OGH **RS0064122** (`ECLI:AT:OGH0002:1995:RS0064122`, 8ObA294/95; 9ObA116/98v; 1998-06-10): »Über die Einrede der mangelnden inländischen Gerichtsbarkeit hat das Arbeitsgericht und Sozialgericht stets in der in den §§ 10 und 11 Abs 1 ASGG vorgesehenen Besetzung, also unter Beiziehung der fachkundigen Laienrichter zu entscheiden.«
* § 11, OGH **RS0036611** (`ECLI:AT:OGH0002:1989:RS0036611`, 10ObS23/89; 9ObA132/07p; 2007-11-28): Beim Antrag auf Wiedereinsetzung gegen die Versäumung einer Rechtsmittelfrist sind in erster Instanz zwei Laienrichter beizuziehen.
* § 11, OGH **RS0045892** (`ECLI:AT:OGH0002:1987:RS0045892`, 9ObA107/87; 504Präs31/26g; 2026-07-20): »Die bloße Zugehörigkeit eines fachkundigen Laienrichters zu einer politischen Partei ist kein Ablehnungsgrund.« Ablehnungsgründe sind nicht modelliert.
* § 11a Abs 1, OGH **RS0089161** (`ECLI:AT:OGH0002:1995:RS0089161`, 10ObS136/95; 10ObS40/01g; 2001-03-06): »Die Erstgerichte können in den im § 11a Abs 1 ASGG aufgezählten Fällen Beschlüsse entweder durch den Vorsitzenden allein oder durch den gemäß § 11 Abs 1 ASGG zusammengesetzten Senat fassen.«
* § 11a Abs 1 Z 3, OGH **RS0108754** (`ECLI:AT:OGH0002:1997:RS0108754`, 9ObA201/97t; 10ObS141/06t; 2006-09-12): Auch die Berichtigung von Urteilen und Beschlüssen gehört dazu.
* § 11a Abs 2 und 4, OGH **RS0134732** (`ECLI:AT:OGH0002:2023:RS0134732`, 10ObS122/23y; 2023-11-21): Entscheidet statt des Dreiersenats ein Senat mit zwei Laienrichtern, ist das nach § 11a Abs 4 keine Nichtigkeit.
* § 11a Abs 3 Z 1, OGH **RS0102028** (`ECLI:AT:OGH0002:1996:RS0102028`, 10ObS25/96; 4Ob98/25b; 2025-06-24): Weist der OGH einen unzulässigen Rekurs gegen einen Aufhebungsbeschluss zurück, ist das »ein Fall des § 11a Abs 3 Z 1 ASGG für die Entscheidung des Obersten Gerichtshofes bloß durch einen Dreiersenat ohne Laienrichterbeteiligung«.
* § 11a Abs 3 Z 1, OGH **RS0123565** (`ECLI:AT:OGH0002:2008:RS0123565`, 8ObA71/07k; 10ObS29/11d; 2011-03-29): Der deklarative Beschluss über die Wirkungslosigkeit der Entscheidungen der Vorinstanzen nach Klagsrückziehung im Revisionsverfahren ergeht im Dreiersenat.
* § 11a, OGH **RS0122493** (`ECLI:AT:OGH0002:2007:RS0122493`, 10ObS120/07f; 10ObS122/23y; 2023-11-21): »Anders als noch nach der Rechtslage vor der ZVN 2002 kann nunmehr in höherer Instanz auch dann ohne Beiziehung fachkundiger Laienrichter entschieden werden, wenn von den Vorinstanzen fachkundige Laienrichter beigezogen wurden, obwohl dies nicht vorgeschrieben gewesen wäre.«
* § 11a, OGH **RS0089164** (`ECLI:AT:OGH0002:1995:RS0089164`, 10ObS136/95; 10ObS122/23y; 2023-11-21): Er stellt für das Rekursgericht auf die Besetzung des Erstgerichts ab, mit Bezug auf einen ‚Abs 2 Z 2 lit a‘, also auf die frühere Fassung; nicht übernommen.
* § 11b, OLG Graz **RG0000193** (`ECLI:AT:OLG0639:2021:RG0000193`, 6Rs6/21f; 2021-03-23): »Die Urteilsfällung ohne Beziehung fachkundiger Laienrichter begründet eine von Amts wegen aufzugreifende Nichtigkeit. Diese ist einer Heilung nicht zugänglich.«
* § 11b, OLG Graz **RG0000195** (`ECLI:AT:OLG0639:2021:RG0000195`, 6Rs27/21v; 2021-07-15): Schließt der Vorsitzende die allein abgehaltene Verhandlung, sind die Beweise den Laienrichtern in nichtöffentlicher Sitzung darzulegen und zu beraten.
* § 11b, OLG Wien **RW0000755** (`ECLI:AT:OLG0009:2013:RW0000755`, 7Rs76/13t; 2013-06-27): Die Durchführung nach § 11b setzt die Zustimmung voraus und »verlangt, dass der Vorsitzende alleine verhandelt, auch wenn einer der beiden fachkundigen Laienrichter anwesend ist«. Das Modell rechnet das als `some ⟨1, 0⟩` in erster Instanz.
* § 12 Abs 3, OGH **RS0085526** (`ECLI:AT:OGH0002:1987:RS0085526`, 9ObS25/87; 10ObS149/22t; 2023-02-21): »Unter den Begriff "Streitsachen nach dem GSVG" fallen auch die Angelegenheiten der Unfallversicherung der gewerblich selbständig tätigen Personen, sodass in diesen Rechtsstreitigkeiten die Senate mit zwei fachkundigen Laienrichtern aus dem Kreis der Arbeitgeber zusammenzusetzen sind.«
* § 12 Abs 3, OGH **RS0042176** (`ECLI:AT:OGH0002:1987:RS0042176`, 10ObS19/87; 10ObS63/26a; 2026-07-14): Ein Laienrichter aus dem Kreis der Arbeitnehmer in einer Streitsache nach dem GSVG ist eine unrichtige Besetzung.
* § 12 Abs 3, OGH **RS0110593** (`ECLI:AT:OGH0002:1998:RS0110593`, 10ObS283/98k; 10ObS80/22w; 2022-09-13): Pflegegeld gegen die Unfallversicherung einer gewerblich Selbständigen ist eine Streitsache nach dem GSVG.
* § 12 Abs 2, OGH **RS0133522** (`ECLI:AT:OGH0002:2020:RS0133522`, 8ObA69/20k; 2020-12-18): Gemeint sind die Berufsgruppen nach der Anlage 1; ein Verstoß gegen die Sollvorschrift ist nicht geltend zu machen.

## Lesarten

* **Dreiersenat und Abs 4:** § 11a Abs 2 und 3 schreiben den Dreiersenat vor. Abs 4 nimmt nur die eine Abweichung von der Nichtigkeit aus: ein Senat anstelle des Vorsitzenden oder des Dreiersenats. Was bei anderen Abweichungen gilt, sagt er nicht.
* **Rekurs beim OGH:** Die Zurückweisung eines unzulässigen Rechtsmittels ist ein Beschluss nach Abs 1 Z 3 (Dreiersenat, RS0102028 zum Rekurs gegen einen Aufhebungsbeschluss). Wie der OGH einen Rekurs in der Sache entscheidet, der sich nicht gegen einen Beschluss des Dreiersenats richtet, sagt der Text nicht eindeutig (Abs 3 nennt Rekurse anders als Abs 2 Z 2 nicht): `zulaessig` gibt dort keine Antwort.

## Nicht modelliert

Die Ablehnungsgründe; die Heilung eines Besetzungsmangels (§ 37 ASGG) rechnet `ASGG.Zustaendigkeitsmangel37`. Die Reihenfolge der übrigen Richter richtet sich nach § 10 JN (`JN.Abstimmung.reihenfolge`).

* @nicht-modelliert p11/abs3: Verweis: § 7a Abs 1 und 2 JN (Einzelrichter beim Gerichtshof) gilt nicht; eine eigene Rechtsfolge steht nicht da.
* @nicht-modelliert p12/abs2: Sollvorschrift über die Berufsgruppen, keine Pflicht mit Rechtsfolge (RS0133522).
* @nicht-modelliert p12/abs4: Sollvorschrift über die abwechselnde Heranziehung.
* @nicht-modelliert p12/abs5: Sollvorschrift über artverwandte Berufsgruppen.
* @nicht-modelliert p12/abs6: Sollvorschrift, Änderungen der Senatszusammensetzung zu vermeiden (§ 412 ZPO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 14 ASGG: Senate, alleinige Befugnisse des Vorsitzenden, Tagsatzung ohne Laienrichter, Abstimmung; OGH RS0085500, RS0089161 | `asgg_drei_richter_und_zwei_laien`, `asgg_allein_nur_mit_zustimmung`, `asgg_selbstaendige_nur_arbeitgeber`, `asgg_laien_zuerst`

namespace AustrianLawLean.ASGG.Senat10

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

inductive Instanz where
  | landesgericht
  | oberlandesgericht
  | ogh
  deriving DecidableEq, Repr

/-- Berufsrichter und fachkundige Laienrichter. -/
structure Besetzung where
  richter : Nat
  laien : Nat
  deriving DecidableEq, Repr

/-- § 11 Abs 1: der Senat beim Landesgericht, beim Oberlandesgericht und der einfache Senat des OGH.
    @key 10000813/p11/abs1
    @key 10000813/p10/abs1
    @key 10000813/p10/abs2 -/
def senat : Instanz → Besetzung
  | .landesgericht => ⟨1, 2⟩
  | .oberlandesgericht => ⟨3, 2⟩
  | .ogh => ⟨3, 2⟩

/-- § 11 Abs 2: der Dreiersenat (nur Richter).
    @key 10000813/p11/abs2 -/
def dreiersenat : Besetzung := ⟨3, 0⟩

/-- § 11 Abs 2: der verstärkte Senat.
    @key 10000813/p11/abs2 -/
def verstaerkterSenat : Besetzung := ⟨7, 4⟩

/-- § 11 Abs 4: über die Ablehnung entscheidet in jeder Instanz ein Senat aus drei Richtern.
    @key 10000813/p11/abs4 -/
def ablehnungssenat (_ : Instanz) : Besetzung := dreiersenat

/-- § 11 Abs 4 gilt für jede Instanz gleich. -/
theorem asgg_ablehnung (i : Instanz) : ablehnungssenat i = ⟨3, 0⟩ := rfl

/-- Jeder Senat hat einen Richter, der den Vorsitz führen kann; die Größen der §§ 10 und 11. -/
theorem asgg_drei_richter_und_zwei_laien :
    senat .landesgericht = ⟨1, 2⟩ ∧ senat .oberlandesgericht = ⟨3, 2⟩ ∧ senat .ogh = ⟨3, 2⟩ ∧
    dreiersenat = ⟨3, 0⟩ ∧ verstaerkterSenat = ⟨7, 4⟩ ∧ 1 ≤ (senat .landesgericht).richter := by
  decide

/-- Worum es geht. -/
inductive Angelegenheit where
  /-- Bewilligung gerichtlicher Aufkündigungen, Übergabs- und Übernahmsaufträge -/
  | aufkuendigung
  /-- Vergleichsversuch -/
  | vergleich
  /-- Beschluss, der kein Endbeschluss ist, oder einstweilige Verfügung -/
  | beschlussOderVerfuegung
  /-- Rekurs gegen einen Beschluss, der kein Endbeschluss ist -/
  | rekursGegenBeschluss
  /-- Beschluss, mit dem ein unzulässiges Rechtsmittel zurückgewiesen wird -/
  | zurueckweisungRechtsmittel
  /-- Mitteilung an den Berufungsgegner nach § 473a ZPO, nicht öffentlich -/
  | mitteilung473a
  /-- Rechtsmittel beim OGH gegen Beschlüsse, die der Dreiersenat des Oberlandesgerichts nach Abs 2 Z 1 oder 2 gefasst hat -/
  | rechtsmittelGegenDreiersenat
  /-- Urteil oder Endbeschluss und alles andere -/
  | sachentscheidung
  deriving DecidableEq, Repr

/-- Ab diesem Klagetag gilt § 11a in dieser Fassung. -/
def klageAb11a : Datum := ⟨2003, 1, 1⟩

/-- Die Besetzungen der geltenden Fassung des § 11a Abs 1 bis 3; `none`: der Text entscheidet nicht (Rekurs beim OGH in der
    Sache). -/
def besetzungen11a : Instanz → Angelegenheit → Option (List Besetzung)
  | .landesgericht, .aufkuendigung => some [⟨1, 0⟩, senat .landesgericht]
  | .landesgericht, .vergleich => some [⟨1, 0⟩, senat .landesgericht]
  | .landesgericht, .beschlussOderVerfuegung => some [⟨1, 0⟩, senat .landesgericht]
  | .landesgericht, .zurueckweisungRechtsmittel => some [⟨1, 0⟩, senat .landesgericht]
  | .oberlandesgericht, .vergleich => some [dreiersenat]
  | .oberlandesgericht, .beschlussOderVerfuegung => some [dreiersenat]
  | .oberlandesgericht, .rekursGegenBeschluss => some [dreiersenat]
  | .oberlandesgericht, .zurueckweisungRechtsmittel => some [dreiersenat]
  | .oberlandesgericht, .mitteilung473a => some [dreiersenat]
  | .ogh, .beschlussOderVerfuegung => some [dreiersenat]
  | .ogh, .rechtsmittelGegenDreiersenat => some [dreiersenat]
  | .ogh, .zurueckweisungRechtsmittel => some [dreiersenat]
  | .ogh, .rekursGegenBeschluss => none
  | i, _ => some [senat i]

/-- § 11a Abs 1 bis 3: die Besetzungen, die die Norm für diese Angelegenheit in dieser Instanz nennt: in erster Instanz darf auch der
    Vorsitzende allein, in höherer Instanz hat der Dreiersenat zu entscheiden. Sonst der Senat. `none`: die Klage ist vor 2003
    eingebracht oder der Text entscheidet nicht.
    @key 10000813/p11a/abs1
    @key 10000813/p11a/abs2
    @key 10000813/p11a/abs3 -/
def zulaessig (klage : Datum) (i : Instanz) (a : Angelegenheit) : Option (List Besetzung) :=
  (abStichtag klageAb11a klage (besetzungen11a i a)).join

/-- **Wer darf:** in erster Instanz der Vorsitzende allein in den Fällen der Z 1 bis 3, sonst nur der Senat; höhere Instanz
    Dreiersenat. -/
theorem asgg_zulaessige_besetzungen :
    let k : Datum := ⟨2026, 12, 28⟩
    zulaessig k .landesgericht .aufkuendigung = some [⟨1, 0⟩, ⟨1, 2⟩] ∧
    zulaessig k .landesgericht .vergleich = some [⟨1, 0⟩, ⟨1, 2⟩] ∧
    zulaessig k .landesgericht .beschlussOderVerfuegung = some [⟨1, 0⟩, ⟨1, 2⟩] ∧
    zulaessig k .landesgericht .zurueckweisungRechtsmittel = some [⟨1, 0⟩, ⟨1, 2⟩] ∧
    zulaessig k .landesgericht .sachentscheidung = some [⟨1, 2⟩] ∧
    zulaessig k .oberlandesgericht .rekursGegenBeschluss = some [⟨3, 0⟩] ∧
    zulaessig k .oberlandesgericht .zurueckweisungRechtsmittel = some [⟨3, 0⟩] ∧
    zulaessig k .oberlandesgericht .mitteilung473a = some [⟨3, 0⟩] ∧
    zulaessig k .oberlandesgericht .aufkuendigung = some [⟨3, 2⟩] ∧
    zulaessig k .oberlandesgericht .sachentscheidung = some [⟨3, 2⟩] ∧
    zulaessig k .oberlandesgericht .vergleich = some [⟨3, 0⟩] ∧
    zulaessig k .oberlandesgericht .beschlussOderVerfuegung = some [⟨3, 0⟩] ∧
    zulaessig k .ogh .beschlussOderVerfuegung = some [⟨3, 0⟩] ∧
    zulaessig k .ogh .rechtsmittelGegenDreiersenat = some [⟨3, 0⟩] ∧
    zulaessig k .ogh .vergleich = some [⟨3, 2⟩] ∧
    zulaessig k .ogh .sachentscheidung = some [⟨3, 2⟩] := by
  decide

/-- **OGH und Rekurs:** Die Zurückweisung eines unzulässigen Rekurses trifft der Dreiersenat (RS0102028); die Entscheidung in der
    Sache ist offen. -/
theorem asgg_ogh_rekurs_zurueckweisung :
    zulaessig ⟨2026, 12, 28⟩ .ogh .zurueckweisungRechtsmittel = some [⟨3, 0⟩] ∧
    zulaessig ⟨2026, 12, 28⟩ .ogh .rekursGegenBeschluss = none := by
  decide

/-- Vor dem 1. Jänner 2003 eingebrachte Klagen: keine Antwort. -/
theorem asgg_klage_vor_2003_offen :
    zulaessig ⟨2002, 12, 31⟩ .landesgericht .vergleich = none ∧
    zulaessig ⟨2003, 1, 1⟩ .landesgericht .vergleich = some [⟨1, 0⟩, ⟨1, 2⟩] := by
  decide

/-- § 11a Abs 4: ob Abs 4 die Nichtigkeit ausschließt: ein Senat nach § 11 Abs 1 anstelle des Vorsitzenden in erster Instanz oder des
    Dreiersenats im Rechtsmittelverfahren. `some false` heißt nur: nicht von Abs 4 gedeckt; `none` wie bei `zulaessig`.
    @key 10000813/p11a/abs4 -/
def keineNichtigkeitNachAbs4 (klage : Datum) (i : Instanz) (a : Angelegenheit) (entschieden : Besetzung) : Option Bool :=
  (zulaessig klage i a).map fun l => l.any (fun b => b == ⟨1, 0⟩ || b == dreiersenat) && entschieden == senat i

/-- **Nur in diese Richtung:** Senat statt Vorsitzender oder Dreiersenat ist keine Nichtigkeit; ein Einzelrichter oder ein Dreiersenat
    statt des Senats ist von Abs 4 nicht gedeckt. -/
theorem asgg_senat_statt_vorsitzender :
    let k : Datum := ⟨2026, 12, 28⟩
    keineNichtigkeitNachAbs4 k .landesgericht .vergleich ⟨1, 2⟩ = some true ∧
    keineNichtigkeitNachAbs4 k .oberlandesgericht .rekursGegenBeschluss ⟨3, 2⟩ = some true ∧
    keineNichtigkeitNachAbs4 k .ogh .beschlussOderVerfuegung ⟨3, 2⟩ = some true ∧
    keineNichtigkeitNachAbs4 k .landesgericht .sachentscheidung ⟨1, 0⟩ = some false ∧
    keineNichtigkeitNachAbs4 k .oberlandesgericht .sachentscheidung ⟨3, 0⟩ = some false ∧
    keineNichtigkeitNachAbs4 k .landesgericht .vergleich ⟨1, 0⟩ = some false ∧
    keineNichtigkeitNachAbs4 k .landesgericht .sachentscheidung ⟨1, 2⟩ = some false ∧
    keineNichtigkeitNachAbs4 ⟨2002, 12, 31⟩ .landesgericht .vergleich ⟨1, 2⟩ = none ∧
    keineNichtigkeitNachAbs4 k .ogh .rekursGegenBeschluss ⟨3, 2⟩ = none := by
  decide

/-- Wie eine Partei in der Tagsatzung zustimmt. -/
structure Partei where
  stimmtAusdruecklichZu : Bool
  /-- durch eine qualifizierte Person vertreten (§ 40 Abs 1) -/
  qualifiziertVertreten : Bool
  /-- vorher belehrt und die Belehrung im Protokoll beurkundet -/
  belehrtUndBeurkundet : Bool
  deriving DecidableEq, Repr

/-- § 11b Abs 1 Satz 2: die Zustimmung der nicht qualifiziert vertretenen Partei ist nur mit Belehrung wirksam.
    @key 10000813/p11b/abs1/satz2 -/
def zustimmungWirksam (p : Partei) : Bool :=
  p.stimmtAusdruecklichZu && (p.qualifiziertVertreten || p.belehrtUndBeurkundet)

/-- Die Lage der Tagsatzung. -/
structure Tagsatzung where
  muendlicheStreitverhandlung : Bool
  geladenerLaienrichterFehlt : Bool
  andererInKurzerZeitDa : Bool
  klaeger : Partei
  beklagter : Partei

/-- Ab diesem Tag der Tagsatzung steht § 11b Abs 1 in dieser Fassung in Kraft. -/
def tagsatzungAb11b : Datum := ⟨2003, 1, 1⟩

/-- § 11b Abs 1 und 3: wer die Tagsatzung ohne Laienrichter durchführen darf: in erster Instanz der Vorsitzende, vor dem
    Berufungsgericht die drei Richter. `some none`: nach § 11b nicht erlaubt (oder die Instanz ist der OGH, den § 11b nicht nennt);
    `none`: Tagsatzung vor 2003, ältere Fassung nicht gelesen.
    @key 10000813/p11b/abs1/satz1
    @key 10000813/p11b/abs3 -/
def ohneLaienrichter (tag : Datum) (i : Instanz) (t : Tagsatzung) : Option (Option Besetzung) :=
  abStichtag tagsatzungAb11b tag <|
  if t.muendlicheStreitverhandlung && t.geladenerLaienrichterFehlt && !t.andererInKurzerZeitDa &&
      zustimmungWirksam t.klaeger && zustimmungWirksam t.beklagter then
    match i with
    | .landesgericht => some ⟨1, 0⟩
    | .oberlandesgericht => some dreiersenat
    | .ogh => none
  else none

def musterPartei : Partei := ⟨true, true, false⟩
def musterTagsatzung : Tagsatzung := ⟨true, true, false, musterPartei, musterPartei⟩

/-- **Nur mit Zustimmung beider:** jede Voraussetzung fehlt einzeln; die unvertretene Partei braucht die Belehrung. -/
theorem asgg_allein_nur_mit_zustimmung :
    let k : Datum := ⟨2026, 12, 28⟩
    ohneLaienrichter k .landesgericht musterTagsatzung = some (some ⟨1, 0⟩) ∧
    ohneLaienrichter k .oberlandesgericht musterTagsatzung = some (some ⟨3, 0⟩) ∧
    ohneLaienrichter k .ogh musterTagsatzung = some none ∧
    ohneLaienrichter k .landesgericht { musterTagsatzung with muendlicheStreitverhandlung := false } = some none ∧
    ohneLaienrichter k .landesgericht { musterTagsatzung with geladenerLaienrichterFehlt := false } = some none ∧
    ohneLaienrichter k .landesgericht { musterTagsatzung with andererInKurzerZeitDa := true } = some none ∧
    ohneLaienrichter k .landesgericht { musterTagsatzung with klaeger := ⟨false, true, true⟩ } = some none ∧
    ohneLaienrichter k .landesgericht { musterTagsatzung with beklagter := ⟨true, false, false⟩ } = some none ∧
    ohneLaienrichter k .landesgericht { musterTagsatzung with beklagter := ⟨true, false, true⟩ } = some (some ⟨1, 0⟩) ∧
    ohneLaienrichter ⟨2002, 12, 31⟩ .landesgericht musterTagsatzung = none ∧
    ohneLaienrichter ⟨2003, 1, 1⟩ .landesgericht musterTagsatzung = some (some ⟨1, 0⟩) := by
  decide

/-- Was der allein verhandelnde Vorsitzende tun will. -/
inductive Handlung where
  | verhandlungSchliessen
  | beweisAufnehmen
  | urteil
  | endbeschluss
  | sonstigeBefugnisDesSenats
  deriving DecidableEq, Repr

/-- § 11b Abs 1 Satz 3 und Abs 2: alle Befugnisse des Senats außer Urteil und Endbeschluss. Die Beweisaufnahmen gelten als solche
    eines beauftragten Richters.
    @key 10000813/p11b/abs1/satz3
    @key 10000813/p11b/abs2 -/
def befugtAllein : Handlung → Bool
  | .urteil | .endbeschluss => false
  | _ => true

/-- **Kein Urteil allein:** Urteil und Endbeschluss bleiben dem Senat, das Übrige darf der Vorsitzende. -/
theorem asgg_allein_kein_urteil :
    befugtAllein .urteil = false ∧ befugtAllein .endbeschluss = false ∧ befugtAllein .verhandlungSchliessen = true ∧
    befugtAllein .beweisAufnehmen = true ∧ befugtAllein .sonstigeBefugnisDesSenats = true := by
  decide

/-- Die Gesetze des § 12 Abs 3 zweiter Halbsatz (Selbständige). -/
inductive Sozialgesetz where
  | gsvg
  | bsvg
  | freiberufliche
  | betriebshilfe
  | notarversicherung
  | anderes
  deriving DecidableEq, Repr

/-- § 12 Abs 3 zweiter Halbsatz: in diesen Streitsachen gehören alle Laienrichter dem Kreis der Arbeitgeber an, nach der
    Notarversicherung nur, wenn der Kläger ein Notar ist.
    @key 10000813/p12/abs3 -/
def nurArbeitgeber : Sozialgesetz → Bool → Bool
  | .gsvg, _ | .bsvg, _ | .freiberufliche, _ | .betriebshilfe, _ => true
  | .notarversicherung, klaegerIstNotar => klaegerIstNotar
  | .anderes, _ => false

/-- § 12 Abs 1: die Laienrichter je zur Hälfte aus dem Kreis der Arbeitgeber und der Arbeitnehmer, außer in den Fällen des Abs 3
    zweiter Halbsatz. Ergebnis: (Arbeitgeber, Arbeitnehmer). Bei ungerader Zahl gibt es keine Hälfte (`none`).
    @key 10000813/p12/abs1 -/
def verteilung (laien : Nat) (gesetz : Sozialgesetz) (klaegerIstNotar : Bool) : Option (Nat × Nat) :=
  if nurArbeitgeber gesetz klaegerIstNotar then some (laien, 0)
  else if laien % 2 = 0 then some (laien / 2, laien / 2) else none

/-- **Selbständige:** nur Arbeitgeber; sonst je zur Hälfte, ein Notar als Kläger in der Notarversicherung ausgenommen. -/
theorem asgg_selbstaendige_nur_arbeitgeber :
    verteilung 2 .gsvg false = some (2, 0) ∧ verteilung 2 .bsvg false = some (2, 0) ∧
    verteilung 2 .freiberufliche false = some (2, 0) ∧ verteilung 2 .betriebshilfe false = some (2, 0) ∧
    verteilung 2 .notarversicherung true = some (2, 0) ∧ verteilung 2 .notarversicherung false = some (1, 1) ∧
    verteilung 4 .anderes false = some (2, 2) ∧ verteilung 3 .anderes false = none := by
  decide

/-- Geburtstag als Tageszahl (kleiner heißt älter). -/
abbrev Geburtstag := Nat

/-- Wer im Senat stimmt: der Berichterstatter (nur im Rechtsmittelverfahren vor den Laienrichtern), die Laienrichter in Folge. -/
inductive Stimme where
  | berichterstatter
  | laienrichter (geburt : Geburtstag)
  | uebrigeRichter
  deriving DecidableEq, Repr

def einfuegenNachAlter (g : Geburtstag) : List Geburtstag → List Geburtstag
  | [] => [g]
  | x :: l => if g ≤ x then g :: x :: l else x :: einfuegenNachAlter g l

def nachAlter : List Geburtstag → List Geburtstag
  | [] => []
  | g :: l => einfuegenNachAlter g (nachAlter l)

/-- § 13 Abs 1 und 2: die Laienrichter zuerst, der ältere vor dem jüngeren; im Rechtsmittelverfahren vor ihnen der Berichterstatter.
    Die übrigen Richter folgen nach § 10 JN. Bei gleichem Geburtstag sagt der Text nichts.
    @key 10000813/p13/abs1
    @key 10000813/p13/abs2 -/
def abstimmungsfolge (rechtsmittelverfahren : Bool) (laien : List Geburtstag) : List Stimme :=
  (if rechtsmittelverfahren then [Stimme.berichterstatter] else []) ++ (nachAlter laien).map Stimme.laienrichter ++ [.uebrigeRichter]

/-- **Laienrichter zuerst, der ältere vor dem jüngeren;** im Rechtsmittelverfahren davor der Berichterstatter. -/
theorem asgg_laien_zuerst :
    abstimmungsfolge false [200, 100] = [.laienrichter 100, .laienrichter 200, .uebrigeRichter] ∧
    abstimmungsfolge true [100, 200] = [.berichterstatter, .laienrichter 100, .laienrichter 200, .uebrigeRichter] ∧
    nachAlter [3, 1, 2, 1] = [1, 1, 2, 3] := by
  decide

/-- **Verhältnis zu § 10 JN:** Auch dort stimmt der Berichterstatter vor dem Laienrichter. -/
theorem asgg_berichterstatter_wie_jn :
    AustrianLawLean.JN.Abstimmung.platz .berichterstatter < AustrianLawLean.JN.Abstimmung.platz .fachkundigerLaienrichter := by
  decide

/-- § 14 Satz 1: mehr als zwei Vorsitzende (Senate) nur, wenn zwei ausgelastet sind. `false`: widerspricht dem Satz; `true` sagt nur,
    dass er nicht entgegensteht (die zusätzliche Zahl soll gering sein).
    @key 10000813/p14/t1/satz1 -/
def vorsitzendeZahlZulaessig (zweiAusgelastet : Bool) (vorsitzende : Nat) : Bool :=
  vorsitzende == 2 || (decide (2 < vorsitzende) && zweiAusgelastet)

/-- § 14 Satz 2: den Vorsitzenden sind Arbeits- und Sozialrechtssachen im gleichen Verhältnis zuzuweisen; Vergleich der Verhältnisse
    ohne Division.
    @key 10000813/p14/t1/satz2 -/
def gleichesVerhaeltnis (arbeit1 sozial1 arbeit2 sozial2 : Nat) : Bool :=
  arbeit1 * sozial2 == arbeit2 * sozial1

/-- Zwei Vorsitzende; ein dritter nur bei Auslastung; die Verhältnisse je Vorsitzendem. -/
theorem asgg_zwei_vorsitzende :
    vorsitzendeZahlZulaessig false 2 = true ∧ vorsitzendeZahlZulaessig false 3 = false ∧ vorsitzendeZahlZulaessig true 3 = true ∧
    vorsitzendeZahlZulaessig true 1 = false ∧ gleichesVerhaeltnis 10 20 5 10 = true ∧ gleichesVerhaeltnis 10 20 10 10 = false := by
  decide

end AustrianLawLean.ASGG.Senat10
