import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Seehandel: Schiffsgläubiger, ihre Forderungen, Pfandrecht, Fracht und Klage (§§ 754 bis 763 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 754 (`NOR12022291`), § 755 (`NOR12022292`), § 756 (`NOR12022293`), § 757 (`NOR12022294`), § 758 (`NOR12022295`), § 759 (`NOR12022296`), § 760 (`NOR12022297`), § 761 (`NOR12022298`), § 762 (`NOR12022299`), § 763 (`NOR12022300`). Zum Verweis in §§ 759, 754 Z 8 und 9 und zur Bodmerei: § 906 Abs 14, früherer § 679 (`NOR12022216`) und § 680 (`NOR12022217`), Fassung bis 31. Dezember 2006; § 486 (`NOR12022017`).

Fünftes Buch ‚Seehandel‘, Neunter Abschnitt ‚Schiffsgläubiger‘. § 754 steht laut RIS in dieser Fassung seit 15. April 1981 (vor diesem Tag keine Antwort zu den Nummern), die §§ 755 bis 763 sind seit 1. März 1939 gespeichert. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen). Wo der Text schweigt, ist das Ergebnis `offen` oder ‚nicht geregelt‘, nie ‚nein‘.

**Verweise auf die Bodmerei.** § 759 verweist auf §§ 679 und 680, die mit Ablauf des 31. Dezember 2006 außer Kraft traten (§ 906 Abs 14); für frühere Sachverhalte gilt das alte Recht weiter. § 754 Z 8 und 9 verweisen auf § 486 Abs 1 Nr 1 bis 3, den es unverändert gibt (Modul zu Reeder und Reederei).

Zitate:
* **§ 754 UGB:**
  * § 754 Satz 1: „Die nachbenannten Forderungen gewähren die Rechte eines Schiffsgläubigers:“
  * § 754 Z 1: „die zu den Kosten der Zwangsvollstreckung nicht gehörenden Kosten der Bewachung und Verwahrung des Schiffes und seines Zubehörs seit der Einbringung des Schiffes in den letzten Hafen, falls das Schiff im Wege der Zwangsvollstreckung verkauft wird;“
  * § 754 Z 2: „die öffentlichen Schiffs-, Schiffahrts- und Hafenabgaben, insbesondere die Tonnen-, Leuchtfeuer-, Quarantäne- und Hafengelder;“
  * § 754 Z 3: „die aus den Dienst- und Heuerverträgen herrührenden Forderungen der Schiffsbesatzung;“
  * § 754 Z 4: „die Lotsengelder sowie die Bergungs-, Hilfs-, Loskaufs- und Reklamekosten;“
  * § 754 Z 5: „die Beiträge des Schiffes zur großen Haverei;“
  * § 754 Z 6: „die Forderungen der Bodmereigläubiger, welchen das Schiff verbodmet ist, sowie die Forderungen aus sonstigen Kreditgeschäften, die der Schiffer als solcher während des Aufenthalts des Schiffes außerhalb des Heimatshafens in Notfällen abgeschlossen hat (§§ 528, 541), auch wenn er Miteigentümer oder Alleineigentümer des Schiffes ist; den Forderungen aus solchen Kreditgeschäften stehen die Forderungen wegen Lieferungen oder Leistungen gleich, die ohne Gewährung eines Kredits dem Schiffer als solchem während des Aufenthalts des Schiffes außerhalb des Heimathafens in Notfällen zur Erhaltung des Schiffes oder zur Ausführung der Reise gemacht sind, soweit diese Lieferungen oder Leistungen zur Befriedigung des Bedürfnisses erforderlich waren;“
  * § 754 Z 7: „die Forderungen wegen Nichtablieferung oder Beschädigung der Ladungsgüter und des im § 673 Abs. 2 erwähnten Reisegutes, auch wenn der Verfrachter nicht zugleich der Reeder ist;“
  * § 754 Z 8: „die nicht unter eine der vorigen Nummern fallenden Forderungen aus Rechtsgeschäften, die der Schiffer als solcher kraft seiner gesetzlichen Befugnisse und nicht mit Bezug auf eine besondere Vollmacht geschlossen hat (§ 486, Abs. 1, Nr. 1), sowie die nicht unter eine der vorigen Nummern fallenden Forderungen wegen Nichterfüllung oder wegen unvollständiger oder mangelhafter Erfüllung eines von dem Reeder abgeschlossenen Vertrags, insofern die Ausführung des letzteren zu den Dienstobliegenheiten des Schiffers gehört hat (§ 486, Abs. 1, Nr. 2);“
  * § 754 Z 9: „die Forderungen aus dem Verschulden einer Person der Schiffsbesatzung (§ 485, § 486, Abs. 1, Nr. 3), auch wenn diese Person zugleich Miteigentümer oder Alleineigentümer des Schiffes ist;“
  * § 754 Z 10: „die Beiträge zur Sozialversicherung der Schiffsbesatzung.“
* **§ 755 UGB:**
  * § 755 Abs 1: „Den Schiffsgläubigern, welchen das Schiff nicht schon durch Verbodmung verpfändet ist, steht ein gesetzliches Pfandrecht an dem Schiffe und dem Zubehöre des Schiffes zu.“
  * § 755 Abs 2: „Das Pfandrecht ist gegen jeden dritten Besitzer des Schiffes verfolgbar.“
* **§ 756 UGB:**
  * § 756: „Das gesetzliche Pfandrecht eines jeden dieser Schiffsgläubiger erstreckt sich außerdem auf die Bruttofracht derjenigen Reise, aus welcher seine Forderung entstanden ist.“
* **§ 757 UGB:**
  * § 757: „Als eine Reise im Sinne dieses Abschnitts wird diejenige angesehen, zu welcher das Schiff von neuem ausgerüstet oder welche entweder auf Grund eines neuen Frachtvertrags oder nach vollständiger Löschung der Ladung angetreten wird.“
* **§ 758 UGB:**
  * § 758: „Den im § 754 unter Nr. 3 aufgeführten Schiffsgläubigern steht wegen der aus einer späteren Reise entstandenen Forderungen zugleich ein gesetzliches Pfandrecht an der Fracht der früheren Reisen zu, sofern die verschiedenen Reisen unter denselben Dienst- und Heuervertrag fallen.“
* **§ 759 UGB:**
  * § 759 Abs 1: „Auf das dem Bodmereigläubiger nach § 679 zustehende Pfandrecht finden dieselben Vorschriften Anwendung, welche für das gesetzliche Pfandrecht der übrigen Schiffsgläubiger gelten.“
  * § 759 Abs 2: „Der Umfang des Pfandrechts des Bodmereigläubigers bestimmt sich jedoch nach dem Inhalte des Bodmereivertrags (§ 680).“
* **§ 760 UGB:**
  * § 760: „Das einem Schiffsgläubiger zustehende Pfandrecht gilt in gleichem Maße für Kapital, Zinsen, Bodmereiprämie und Kosten.“
* **§ 761 UGB:**
  * § 761 Abs 1: „Die Befriedigung des Schiffsgläubigers aus dem Schiffe und der Fracht erfolgt nach den für die Zwangsvollstreckung geltenden Vorschriften.“
  * § 761 Abs 2: „Die Klage kann sowohl gegen den Reeder als gegen den Schiffer gerichtet werden, gegen den letzteren auch dann, wenn sich das Schiff im Heimatshafen (§ 480) befindet; das gegen den Schiffer ergangene Urteil ist auch gegenüber dem Reeder wirksam.“
* **§ 762 UGB:**
  * § 762 Abs 1: „Auf die Rechte eines Schiffsgläubigers hat es keinen Einfluß, daß der Reeder für die Forderung bei deren Entstehung oder später zugleich persönlich verpflichtet wird.“
  * § 762 Abs 2: „Diese Vorschrift findet insbesondere auf die Forderungen der Schiffsbesatzung aus den Dienst- und Heuerverträgen Anwendung.“
* **§ 763 UGB:**
  * § 763: „Gehört das Schiff einer Reederei, so haften das Schiff und die Fracht den Schiffsgläubigern in gleicher Weise, als wenn das Schiff nur einem Reeder gehörte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für §§ 744 bis 778: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Hilfslohn‘ ohne Treffer; die übrigen Treffer stehen unten. ‚Schiffsgläubiger‘: nur 2Ob230/12f und 8Ob16/85, beide zur Binnenschifffahrt (Donau), nicht auf das Seerecht übertragen; ‚Schiffspfandrecht‘: eine Entscheidung zur Überleitung eines Gesetzes über Schiffspfandrechte in ausländischer Währung (VfGH G63/79) und eine zu einer Klausel eines Darlehensvertrags (1Ob21/18x), beide ohne Bezug zu §§ 754 ff.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 754 Z 6 nennt Forderungen der Bodmereigläubiger; ein neues gesetzliches Bodmereigeschäft gibt es nach Wegfall des § 679 nicht mehr.
* § 755 Abs 1 nimmt Gläubiger aus, denen das Schiff schon durch Verbodmung verpfändet ist.
* § 761 Abs 2 nennt Reeder und Schiffer; über andere Beklagte sagt er nichts.
* § 762 Abs 2 ist ein Beispiel (‚insbesondere‘) zu Abs 1.

## Befunde

* **Welche Forderungen ein Pfandrecht am Schiff geben (`nummern_und_merkmale`, `art_beispiele`, `nummer_beispiele`):** Zehn Arten, von den Bewachungskosten bis zu den Sozialversicherungsbeiträgen; jede hat eigene Merkmale.
* **Das Pfandrecht folgt dem Schiff (`schiffsglaeubiger_pfandrecht_beispiele`, `pfandrecht_unabhaengig`):** Es ist gegen jeden Besitzer verfolgbar, auch wenn der Reeder zugleich persönlich haftet oder das Schiff einer Reederei gehört.
* **Fracht (`schiffsglaeubiger_fracht_beispiele`):** Haftet nur für die eigene Reise; die Besatzung greift unter demselben Vertrag auch auf frühere Reisen zu.
* **Zinsen und Kosten sind mitgesichert (`bodmerei_umfang_beispiele`); geklagt werden kann gegen Reeder oder Schiffer (`schiffsglaeubiger_klage_beispiele`).**

**Annahmen:** Die Einordnung einer Forderung ist Eingabe je Art; Reisen sind fortlaufend gezählt.

## Nicht modelliert

* @nicht-modelliert p761/abs1: Die Befriedigung folgt den Vorschriften über die Zwangsvollstreckung (bloßer Verweis); die Exekutionsordnung ist hier nicht modelliert.
* Die Verteilung selbst (Modul zur Rangordnung).

* @nicht-modelliert 10001702/p679: aufgehoben mit Ablauf des 31. Dezember 2006; hier nur zur Erklärung des Verweises zitiert.
* @nicht-modelliert 10001702/p680: aufgehoben mit Ablauf des 31. Dezember 2006; hier nur zur Erklärung des Verweises zitiert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 754 bis 763 UGB (Forderungsarten, Pfandrecht am Schiff und an der Fracht, Reise, Bodmerei, Umfang, Klage) | `art_beispiele`, `schiffsglaeubiger_pfandrecht_beispiele`, `pfandrecht_unabhaengig`, `schiffsglaeubiger_fracht_beispiele`, `bodmerei_umfang_beispiele`, `schiffsglaeubiger_klage_beispiele`

namespace AustrianLawLean.UGB.SchiffsglaeubigerForderungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 754: Welche Forderungen Schiffsgläubigerrechte geben -/

/-- Die Forderungsarten des § 754 mit den Merkmalen, die der Text verlangt. -/
inductive Forderungsart where
  /-- Z 1: Kosten der Bewachung und Verwahrung. -/
  | bewachungUndVerwahrung (zuDenKostenDerZwangsvollstreckung seitEinbringungInDenLetztenHafen verkaufImWegeDerZwangsvollstreckung : Wertung)
  /-- Z 2: öffentliche Schiffs-, Schifffahrts- und Hafenabgaben. -/
  | oeffentlicheAbgabe (oeffentlicheSchiffsSchifffahrtsOderHafenabgabe : Wertung)
  /-- Z 3: Forderungen der Besatzung aus Dienst- und Heuerverträgen. -/
  | besatzungAusDienstUndHeuer (forderungDerSchiffsbesatzung ausDienstOderHeuervertrag : Wertung)
  /-- Z 4: Lotsengelder, Bergungs-, Hilfs-, Loskaufs- und Reklamekosten. -/
  | lotsenBergungHilfsLoskaufReklame (gehoertDazu : Wertung)
  /-- Z 5: Beiträge des Schiffes zur großen Haverei. -/
  | beitragDesSchiffesZurGrossenHaverei (beitragDesSchiffes : Wertung)
  /-- Z 6 erster Fall: Forderung des Bodmereigläubigers, dem das Schiff verbodmet ist. -/
  | bodmerei (schiffVerbodmet : Wertung)
  /-- Z 6 zweiter Fall: Kreditgeschäft des Schiffers als solchen außerhalb des Heimathafens in einem Notfall. -/
  | notkreditDesSchiffers (alsSchiffer ausserhalbDesHeimathafens imNotfall : Wertung)
  /-- Z 6 dritter Fall: Lieferungen oder Leistungen ohne Kredit, die den Kreditforderungen gleichstehen. -/
  | lieferungOderLeistung (alsSchiffer ausserhalbDesHeimathafens imNotfall zurErhaltungOderAusfuehrungDerReise zurBefriedigungErforderlich : Wertung)
  /-- Z 7: Nichtablieferung oder Beschädigung von Ladungsgütern und Reisegut (§ 673 Abs 2). -/
  | ladungOderReisegut (nichtablieferungOderBeschaedigung : Wertung)
  /-- Z 8 erster Fall: Rechtsgeschäft des Schiffers kraft gesetzlicher Befugnis (§ 486 Abs 1 Nr 1). -/
  | rechtsgeschaeftDesSchiffers (kraftGesetzlicherBefugnis ohneBezugAufVollmacht unterVorigeNummer : Wertung)
  /-- Z 8 zweiter Fall: Nichterfüllung eines Vertrags des Reeders, dessen Ausführung zu den Obliegenheiten des Schiffers gehörte (§ 486 Abs 1 Nr 2). -/
  | nichterfuellungEinesReedervertrags (nichterfuellungOderSchlechtleistung ausfuehrungZuDenObliegenheitenDesSchiffers unterVorigeNummer : Wertung)
  /-- Z 9: Verschulden einer Person der Schiffsbesatzung. -/
  | verschuldenDerBesatzung (verschulden : Wertung)
  /-- Z 10: Beiträge zur Sozialversicherung der Schiffsbesatzung. -/
  | sozialversicherungsbeitrag (beitragFuerDieBesatzung : Wertung)

/-- Die Nummer des § 754. -/
def Forderungsart.nummer : Forderungsart → Nat
  | .bewachungUndVerwahrung .. => 1
  | .oeffentlicheAbgabe .. => 2
  | .besatzungAusDienstUndHeuer .. => 3
  | .lotsenBergungHilfsLoskaufReklame .. => 4
  | .beitragDesSchiffesZurGrossenHaverei .. => 5
  | .bodmerei .. | .notkreditDesSchiffers .. | .lieferungOderLeistung .. => 6
  | .ladungOderReisegut .. => 7
  | .rechtsgeschaeftDesSchiffers .. | .nichterfuellungEinesReedervertrags .. => 8
  | .verschuldenDerBesatzung .. => 9
  | .sozialversicherungsbeitrag .. => 10

/-- § 754: Sind die Voraussetzungen der Art erfüllt? Die Zugehörigkeit zum Kredit oder Verschulden eines Miteigentümers ist unerheblich und daher keine Eingabe.
    @key 10001702/p754/t1/satz1, 10001702/p754/z1, 10001702/p754/z2, 10001702/p754/z3, 10001702/p754/z4, 10001702/p754/z5, 10001702/p754/z6, 10001702/p754/z7, 10001702/p754/z8, 10001702/p754/z9, 10001702/p754/z10 -/
def Forderungsart.tatbestand : Forderungsart → Wertung
  | .bewachungUndVerwahrung zk seit verkauf => Wertung.und (Wertung.und (Wertung.nicht zk) seit) verkauf
  | .oeffentlicheAbgabe a => a
  | .besatzungAusDienstUndHeuer b v => Wertung.und b v
  | .lotsenBergungHilfsLoskaufReklame a => a
  | .beitragDesSchiffesZurGrossenHaverei a => a
  | .bodmerei a => a
  | .notkreditDesSchiffers a b c => Wertung.und (Wertung.und a b) c
  | .lieferungOderLeistung a b c d e => Wertung.und (Wertung.und (Wertung.und a b) c) (Wertung.und d e)
  | .ladungOderReisegut a => a
  | .rechtsgeschaeftDesSchiffers a b c => Wertung.und (Wertung.und a b) (Wertung.nicht c)
  | .nichterfuellungEinesReedervertrags a b c => Wertung.und (Wertung.und a b) (Wertung.nicht c)
  | .verschuldenDerBesatzung a => a
  | .sozialversicherungsbeitrag a => a

/-- Der erste Tag der gelesenen Fassung des § 754. -/
def fassungAb : Datum := ⟨1981, 4, 15⟩

/-- § 754: Die Nummer, unter der die Forderung Schiffsgläubigerrechte gibt, mit dem Feststellungsgrad; vor dem 15. April 1981 keine Antwort. -/
def schiffsglaeubigerForderung (tag : Datum) (a : Forderungsart) : Option (Nat × Wertung) :=
  if Datum.lt tag fassungAb then none else some (a.nummer, a.tatbestand)

/-- § 754 Z 6: Lieferungen und Leistungen stehen den Kreditforderungen nur gleich, ‚soweit‘ sie zur Befriedigung des Bedürfnisses erforderlich waren.
    @key 10001702/p754/z6 -/
def gesicherterLieferungsbetragCent (forderungCent erforderlichCent : Nat) : Nat := min forderungCent erforderlichCent

/-! ## §§ 755, 762, 763: Das Pfandrecht am Schiff -/

/-- Woraus ein Pfandrecht am Schiff stammt. -/
inductive Schiffspfandrecht where
  | gesetzlich
  /-- Das Schiff ist dem Gläubiger durch Verbodmung verpfändet; § 755 Abs 1 gibt dann kein weiteres Pfandrecht. -/
  | ausVerbodmung
  | keines
  | offen
  deriving DecidableEq, Repr

/-- § 755 Abs 1: Schiffsgläubigern, denen das Schiff nicht schon durch Verbodmung verpfändet ist, steht ein gesetzliches Pfandrecht an Schiff und Zubehör zu. Ob der Reeder zugleich persönlich haftet (§ 762, insbesondere bei Forderungen der Besatzung) oder das Schiff einer Reederei gehört (§ 763), ändert daran nichts (`pfandrecht_unabhaengig`).
    @key 10001702/p755/abs1, 10001702/p762/abs1, 10001702/p762/abs2, 10001702/p763/t1 -/
def pfandrechtSchiff (schiffsglaeubiger durchVerbodmungVerpfaendet : Wertung) (_reederHaftetAuchPersoenlich _schiffGehoertReederei : Bool) :
    Schiffspfandrecht :=
  match schiffsglaeubiger with
  | .nein => .keines
  | .offen => .offen
  | .ja =>
    match durchVerbodmungVerpfaendet with
    | .ja => .ausVerbodmung
    | .nein => .gesetzlich
    | .offen => .offen

/-- § 755 Abs 2 mit § 759 Abs 1: Das Pfandrecht ist gegen jeden dritten Besitzer des Schiffes verfolgbar; für das Pfandrecht des Bodmereigläubigers (Altfälle) gelten dieselben Vorschriften.
    @key 10001702/p755/abs2 -/
def verfolgbarGegenDritten (p : Schiffspfandrecht) : Wertung :=
  match p with
  | .gesetzlich | .ausVerbodmung => .ja
  | .keines => .nein
  | .offen => .offen

/-! ## §§ 756 bis 758: Fracht und Reise -/

/-- Ergebnis für das Pfandrecht an der Bruttofracht. -/
inductive Frachtpfand where
  | derSelbenReise
  | einerFrueherenReise
  | nichtNach756und758
  deriving DecidableEq, Repr

/-- §§ 756 und 758: Das Pfandrecht erstreckt sich auf die Bruttofracht der Reise, aus der die Forderung entstanden ist; die Besatzung (§ 754 Nr 3) hat es für Forderungen aus einer späteren Reise auch an der Fracht früherer Reisen, wenn die Reisen unter denselben Dienst- und Heuervertrag fallen.
    @key 10001702/p756/t1, 10001702/p758/t1 -/
def frachtpfandrecht (nummer reiseDerForderung reiseDerFracht : Nat) (selberDienstvertrag : Bool) : Frachtpfand :=
  if reiseDerForderung = reiseDerFracht then .derSelbenReise
  else if reiseDerFracht < reiseDerForderung ∧ nummer = 3 ∧ selberDienstvertrag then .einerFrueherenReise
  else .nichtNach756und758

/-- § 757: Als eine Reise gilt die, zu der das Schiff von neuem ausgerüstet oder die auf Grund eines neuen Frachtvertrags oder nach vollständiger Löschung angetreten wird.
    @key 10001702/p757/t1 -/
def neueReise (neuAusgeruestet neuerFrachtvertrag nachVollstaendigerLoeschung : Wertung) : Wertung :=
  Wertung.oder neuAusgeruestet (Wertung.oder neuerFrachtvertrag nachVollstaendigerLoeschung)

/-! ## §§ 759, 760: Bodmereipfandrecht und Umfang -/

/-- Die Regel für das Pfandrecht des Bodmereigläubigers. -/
inductive Bodmereiregel where
  /-- Die Regeln für die übrigen Schiffsgläubiger gelten (§ 759 Abs 1), der Umfang folgt dem Vertrag (Abs 2); § 679 gilt für diesen Sachverhalt noch. -/
  | wieSchiffsglaeubigerUmfangNachVertrag
  /-- § 679 ist aufgehoben (Sachverhalte ab 2007); ein gesetzliches Bodmereipfandrecht entsteht nach dem UGB nicht mehr. -/
  | bodmereiAufgehoben
  deriving DecidableEq, Repr

/-- § 759 mit § 906 Abs 14: §§ 679 und 680 sind mit Ablauf des 31. Dezember 2006 außer Kraft getreten; frühere Sachverhalte folgen dem alten Recht.
    @key 10001702/p759/abs1, 10001702/p759/abs2 -/
def bodmereiregel759 (sachverhalt : Datum) : Bodmereiregel :=
  if Datum.lt sachverhalt ⟨2007, 1, 1⟩ then .wieSchiffsglaeubigerUmfangNachVertrag else .bodmereiAufgehoben

/-- § 760: Das Pfandrecht gilt in gleichem Maße für Kapital, Zinsen, Bodmereiprämie und Kosten: Gesichert ist die Summe.
    @key 10001702/p760/t1 -/
def gesicherterBetragCent (kapital zinsen bodmereipraemie kosten : Nat) : Nat := kapital + zinsen + bodmereipraemie + kosten

/-! ## § 761: Klage -/

/-- Wen die Klage trifft. -/
inductive Beklagter where
  | reeder
  | schiffer
  | dritter
  deriving DecidableEq, Repr

/-- § 761 Abs 2: Die Klage kann gegen den Reeder und gegen den Schiffer gerichtet werden, gegen diesen auch dann, wenn das Schiff im Heimathafen ist (deshalb keine Eingabe). Über Dritte sagt Abs 2 nichts.
    @key 10001702/p761/abs2 -/
def klageNach761 (b : Beklagter) : Wertung :=
  match b with
  | .reeder | .schiffer => .ja
  | .dritter => .offen

/-- § 761 Abs 2: Das gegen den Schiffer ergangene Urteil ist auch gegenüber dem Reeder wirksam. Für ein Urteil gegen andere sagt Abs 2 nichts.
    @key 10001702/p761/abs2 -/
def urteilWirktGegenReeder (beklagt : Beklagter) : Wertung :=
  match beklagt with
  | .schiffer => .ja
  | _ => .offen

/-! ## Sätze -/

/-- **Befund (§ 754):** Jede Art führt zu ihrer Nummer; die Kosten der Zwangsvollstreckung und die unter eine frühere Nummer fallenden Forderungen scheiden aus. -/
theorem art_beispiele :
    (Forderungsart.bewachungUndVerwahrung .nein .ja .ja).tatbestand = .ja ∧
    (Forderungsart.bewachungUndVerwahrung .ja .ja .ja).tatbestand = .nein ∧
    (Forderungsart.bewachungUndVerwahrung .nein .ja .nein).tatbestand = .nein ∧
    (Forderungsart.bewachungUndVerwahrung .nein .nein .ja).tatbestand = .nein ∧
    (Forderungsart.besatzungAusDienstUndHeuer .ja .ja).tatbestand = .ja ∧
    (Forderungsart.besatzungAusDienstUndHeuer .ja .nein).tatbestand = .nein ∧
    (Forderungsart.notkreditDesSchiffers .ja .ja .nein).tatbestand = .nein ∧
    (Forderungsart.notkreditDesSchiffers .ja .nein .ja).tatbestand = .nein ∧
    (Forderungsart.lieferungOderLeistung .ja .ja .ja .ja .ja).tatbestand = .ja ∧
    (Forderungsart.lieferungOderLeistung .ja .ja .ja .ja .nein).tatbestand = .nein ∧
    (Forderungsart.lieferungOderLeistung .ja .ja .ja .nein .ja).tatbestand = .nein ∧
    (Forderungsart.rechtsgeschaeftDesSchiffers .ja .ja .nein).tatbestand = .ja ∧
    (Forderungsart.rechtsgeschaeftDesSchiffers .ja .ja .ja).tatbestand = .nein ∧
    (Forderungsart.rechtsgeschaeftDesSchiffers .ja .nein .nein).tatbestand = .nein ∧
    (Forderungsart.nichterfuellungEinesReedervertrags .ja .ja .nein).tatbestand = .ja ∧
    (Forderungsart.nichterfuellungEinesReedervertrags .ja .nein .nein).tatbestand = .nein := by decide

theorem nummer_beispiele :
    schiffsglaeubigerForderung ⟨2026, 1, 1⟩ (.sozialversicherungsbeitrag .ja) = some (10, .ja) ∧
    schiffsglaeubigerForderung ⟨2026, 1, 1⟩ (.ladungOderReisegut .offen) = some (7, .offen) ∧
    schiffsglaeubigerForderung ⟨1981, 4, 15⟩ (.verschuldenDerBesatzung .ja) = some (9, .ja) ∧
    schiffsglaeubigerForderung ⟨1981, 4, 14⟩ (.verschuldenDerBesatzung .ja) = none ∧
    (Forderungsart.bodmerei .ja).nummer = 6 ∧ (Forderungsart.notkreditDesSchiffers .ja .ja .ja).nummer = 6 ∧
    (Forderungsart.oeffentlicheAbgabe .ja).nummer = 2 ∧ (Forderungsart.beitragDesSchiffesZurGrossenHaverei .ja).nummer = 5 ∧
    (Forderungsart.lotsenBergungHilfsLoskaufReklame .ja).nummer = 4 ∧
    (Forderungsart.nichterfuellungEinesReedervertrags .ja .ja .nein).nummer = 8 ∧
    gesicherterLieferungsbetragCent 1000 600 = 600 ∧ gesicherterLieferungsbetragCent 500 600 = 500 := by decide

theorem schiffsglaeubiger_pfandrecht_beispiele :
    pfandrechtSchiff .ja .nein false false = .gesetzlich ∧ pfandrechtSchiff .ja .ja false false = .ausVerbodmung ∧
    pfandrechtSchiff .nein .nein false false = .keines ∧ pfandrechtSchiff .offen .nein false false = .offen ∧
    pfandrechtSchiff .ja .offen false false = .offen ∧ verfolgbarGegenDritten .gesetzlich = .ja ∧
    verfolgbarGegenDritten .ausVerbodmung = .ja ∧ verfolgbarGegenDritten .keines = .nein ∧
    verfolgbarGegenDritten .offen = .offen := by decide

/-- **Befund (§§ 762, 763):** Persönliche Haftung des Reeders und Eigentum einer Reederei ändern das Pfandrecht nicht. -/
theorem pfandrecht_unabhaengig (s v : Wertung) (p r : Bool) : pfandrechtSchiff s v p r = pfandrechtSchiff s v false false := rfl

/-- **Befund (§ 754):** Jede Ziffer trägt ihre Nummer, und jedes Merkmal einer Ziffer ist nötig. -/
theorem nummern_und_merkmale :
    (Forderungsart.bewachungUndVerwahrung .nein .ja .ja).nummer = 1 ∧ (Forderungsart.besatzungAusDienstUndHeuer .ja .ja).nummer = 3 ∧
    (Forderungsart.ladungOderReisegut .ja).nummer = 7 ∧ (Forderungsart.rechtsgeschaeftDesSchiffers .ja .ja .nein).nummer = 8 ∧
    (Forderungsart.verschuldenDerBesatzung .ja).nummer = 9 ∧ (Forderungsart.sozialversicherungsbeitrag .ja).nummer = 10 ∧
    (Forderungsart.lieferungOderLeistung .ja .ja .ja .ja .ja).tatbestand = .ja ∧
    (Forderungsart.lieferungOderLeistung .nein .ja .ja .ja .ja).tatbestand = .nein ∧
    (Forderungsart.lieferungOderLeistung .ja .nein .ja .ja .ja).tatbestand = .nein ∧
    (Forderungsart.lieferungOderLeistung .ja .ja .nein .ja .ja).tatbestand = .nein ∧
    (Forderungsart.lieferungOderLeistung .ja .ja .ja .nein .ja).tatbestand = .nein ∧
    (Forderungsart.lieferungOderLeistung .ja .ja .ja .ja .nein).tatbestand = .nein := by decide

/-- **Befund (§§ 756 bis 758):** Die Fracht derselben Reise haftet immer, die einer früheren nur der Besatzung desselben Vertrags, die einer späteren nie. -/
theorem schiffsglaeubiger_fracht_beispiele :
    frachtpfandrecht 7 2 2 false = .derSelbenReise ∧ frachtpfandrecht 3 2 1 true = .einerFrueherenReise ∧
    frachtpfandrecht 3 2 1 false = .nichtNach756und758 ∧ frachtpfandrecht 7 2 1 true = .nichtNach756und758 ∧
    frachtpfandrecht 3 1 2 true = .nichtNach756und758 ∧ neueReise .ja .nein .nein = .ja ∧ neueReise .nein .ja .nein = .ja ∧
    neueReise .nein .nein .ja = .ja ∧ neueReise .nein .nein .nein = .nein ∧ neueReise .nein .offen .nein = .offen := by decide

theorem bodmerei_umfang_beispiele :
    bodmereiregel759 ⟨2006, 12, 31⟩ = .wieSchiffsglaeubigerUmfangNachVertrag ∧ bodmereiregel759 ⟨2007, 1, 1⟩ = .bodmereiAufgehoben ∧
    gesicherterBetragCent 100 20 5 7 = 132 := by decide

/-- **Befund (§ 761 Abs 2):** Reeder und Schiffer können geklagt werden; das Urteil gegen den Schiffer wirkt gegen den Reeder. -/
theorem schiffsglaeubiger_klage_beispiele :
    klageNach761 .reeder = .ja ∧ klageNach761 .schiffer = .ja ∧ klageNach761 .dritter = .offen ∧
    urteilWirktGegenReeder .schiffer = .ja ∧ urteilWirktGegenReeder .reeder = .offen := by decide

end AustrianLawLean.UGB.SchiffsglaeubigerForderungen
