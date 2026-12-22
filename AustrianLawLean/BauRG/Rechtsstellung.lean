import AustrianLawLean.BauRG.Erloeschen
import AustrianLawLean.EO.Lasten200
import AustrianLawLean.WEG.SchlussUebergang

/-!
# Baurechtsgesetz: Entstehung, Rang, Rechtsstellung, Baurechtswohnungseigentum, Löschung und Exekution (§§ 5, 6, 6a, 8 bis 12)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, BauRG (Gesetzesnummer `10001732`): § 5 (`NOR12035384`), § 6 (`NOR12035385`), § 6a (`NOR12035381`), § 8 (`NOR12023179`), § 9 (`NOR12035386`), § 10 (`NOR12023181`), § 11 (`NOR12023182`), § 12 (`NOR12023183`).

Zitate:
* **§ 5 BauRG:** „(1) Das Baurecht entsteht durch die bücherliche Eintragung als Last des Grundstückes.“ „(2) Ein Baurecht kann nicht an einem Teile eines Grundbuchskörpers begründet werden. Pfand- und andere Belastungsrechte, die auf Geldzahlung gerichtet sind oder dem Zwecke des Baurechtes entgegenstehen, dürfen dem Baurecht im Range nicht vorgehen. Für das eingetragene Baurecht ist gleichzeitig eine besondere Grundbuchseinlage zu eröffen. Alle Eintragungen gegen den Bauberechtigten sind in dieser Einlage zu vollziehen.“
* **§ 6 BauRG:** „(1) Das Baurecht gilt als unbewegliche Sache, das auf Grund des Baurechtes erworbene oder hergestellte Bauwerk als Zugehör des Baurechtes.“ „(2) Dem Bauberechtigten stehen am Bauwerk die Rechte des Eigentümers und an dem Grundstücke, soweit im Baurechtsvertrag nichts anderes bestimmt ist, die Rechte des Nutznießers zu.“ „(3) Die für Gebäude geltenden Vorschriften finden auf das Baurecht entsprechende Anwendung.“
* **§ 6a BauRG:** „Einem Bauberechtigten kann von den anderen Bauberechtigten Wohnungseigentum eingeräumt werden (Baurechtswohnungseigentum). Das Wohnungseigentumsgesetz 1975, BGBl. Nr. 417, in der jeweils geltenden Fassung gilt für das Baurechtswohnungseigentum sinngemäß.“
* **§ 56 Abs 14 WEG 2002** (`NOR40080404`): „Soweit in anderen Rechtsvorschriften auf Bestimmungen des Wohnungseigentumsgesetzes 1975 verwiesen wird, treten an deren Stelle die entsprechenden Bestimmungen dieses Bundesgesetzes.“
* **§ 8 BauRG:** „Die Löschung des Baurechtes kann vor Ablauf der Zeit, für die es bestellt ist, ohne Zustimmung der darauf eingetragenen Pfandgläubiger und anderer dinglich Berechtigten nur mit der Beschränkung bewilligt werden, daß die Rechtswirkung in Ansehung der Pfand- und anderen dinglichen Rechte erst mit deren Löschung einzutreten hat.“
* **§ 9 Abs 1 BauRG:** „Bei Erlöschen des Baurechtes fällt das Bauwerk an den Grundeigentümer. Gesetzliche Pfand- und Vorzugsrechte, die auf dem Baurecht haften, gehen auf das Grundstück über, sobald das Baurecht erlischt.“
* **§ 10 BauRG:** „Wenn dem Bauberechtigten bei Erlöschung des Baurechtes nach Gesetz oder Vertrag eine Entschädigung für das Bauwerk gebührt, erstrecken sich Pfand- und andere dingliche Rechte an dem Baurecht auf die Entschädigung.“
* **§ 11 BauRG:** „Bei der Exekution auf ein mit Baurecht belastetes Grundstück sind die Vorschriften über die Exekution auf ein mit einer Dienstbarkeit belastetes Grundstück sinngemäß anzuwenden; Bauzinsforderungen sind als Einkünfte der Liegenschaft zu behandeln. Sofern zugunsten öffentlicher Abgaben, die nach den bestehenden Vorschriften ein gesetzliches Pfand- oder Vorzugsrecht am Grundstücke genießen, Zwangsversteigerung stattfindet, muß das Baurecht vom Ersteher ohne Anrechnung auf das Meistbot übernommen werden.“
* **§ 12 BauRG:** „Die bestehenden Vorschriften über die Benützung der Unter- und Oberfläche eines Grundstückes bleiben unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wortgleichheit der Fassungen vor dem 1. Juli 1990 (im RIS
mit Fassungsdatum gelesen): §§ 5, 6 und 9 haben denselben Wortlaut ohne Absatzbezeichnungen (`NOR12023176`, `NOR12023177`,
`NOR12023180`); §§ 8, 10, 11 und 12 sind dieselben Dokumente wie heute (seit 15. Juni 1912 unverändert); § 6a ist mit der Novelle
1990 neu.

## Rechtsprechung

Abfragen im RIS (Justiz) am 22. 12. 2026 je Paragraph, dazu „BauRG“ (VwGH, 33 Treffer); nur Rechtssätze mit ihrer Normenliste.

* **RS0125005** (OGH, 5 Ob 94/09y; ECLI:AT:OGH0002:2009:RS0125005), zu §§ 5 und 6: »Die Liegenschaft und das Baurecht stellen zwei als Rechtsobjekte verschiedene unbewegliche Sachen dar. Der Grundeigentümer kann die Liegenschaft weiterhin frei veräußern, belasten und vererben, allerdings nur soweit der Baurechtsvertrag keine Einschränkungen vorsieht. Der Baurechtsberechtigte ist auf Dauer des Baurechts Eigentümer des Bauwerks, er kann über das Baurecht frei verfügen und es auch unabhängig vom Grundstück belasten. Am Grund stehen ihm nach § 6 Abs 2 BauRG die Rechte eines Nutznießers zu. Diese Nutzungsberechtigung ist dem Fruchtgenussrecht derart ähnlich, dass darauf im Zweifel die bestehenden Regeln zum Fruchtgenuss analog anwendbar sind.«
* **RS0128491** (OGH, 5 Ob 122/12w; ECLI:AT:OGH0002:2012:RS0128491), zu § 6 Abs 1: »Selbst vertragswidrig errichtete Bauwerke auf der Baurechtsliegenschaft werden nur dann keine Baurechtsbauwerke, wenn im Grundbuch eine Begrenzung der Rechtsausübung in Analogie zu § 12 Abs 2 GBG (wie bei Dienstbarkeiten) erfolgte.« Trägt `bauwerkIstZugehoer`.
* **RS0115311** (OGH, 5 Ob 31/01x; ECLI:AT:OGH0002:2001:RS0115311), zu § 5 Abs 2 Satz 1: siehe `BauRG/Bestellung.lean`; die räumlich begrenzte Nutzungsbefugnis steht neben dem Baurecht an der ganzen Liegenschaft.
* **RS0103289** (OGH, 5 Ob 135/95; ECLI:AT:OGH0002:1996:RS0103289), zu § 5 Abs 2 Satz 2: »Dies hat zur Folge, daß auch bezüglich dieses neuen Baurechtes darauf zu achten ist, daß ihm gemäß § 5 Abs 2 Satz 2 BauRG Pfandrechte und andere Belastungsrechte, die auf Geldzahlung gerichtet sind oder dem Zweck des Baurechtes entgegenstehen, im Rang nicht vorgehen dürfen.« Die Rangschranke gilt auch für ein erweitertes Baurecht.
* **RS0103290** (OGH, 5 Ob 135/95; ECLI:AT:OGH0002:1996:RS0103290): Eine Verlängerung braucht »die Zustimmung der dinglich Berechtigten im Sinne des § 5 Abs 2 Satz 2 BauRG«. Nicht gerechnet.
* **RS0062114** (OGH, 5 Ob 142/94; ECLI:AT:OGH0002:1995:RS0062114), zu § 8: »Die Bestimmung des § 8 BauRG regelt die mit der Belastung des Baurechtes verbundenen Rechtsfolgen für den Fall des vorzeitigen Erlöschens des Baurechtes. Dabei handelt es sich um kraft Gesetzes mit dem Baurecht verbundene Folgen, deren allfälliger Eintritt nicht von der Zustimmung des Eigentümers der Stammliegenschaft zur Begründung der entsprechenden Belastungen abhängt.«
* **RS0108047** (OGH, 3 Ob 2032/96m; ECLI:AT:OGH0002:1997:RS0108047), zu § 8: »Das Baurecht kann zwar in bestimmten Quoten von mehreren Personen erworben werden, die Baurechtseinlage selbst kann aber nur als Ganzes und nicht bloß für eine bestimmte Quote gelöscht werden.« Nicht modelliert (Quoten sind keine Eingabe).
* **RS0108048** (OGH, 3 Ob 2032/96m; ECLI:AT:OGH0002:1997:RS0108048): »Durch Vereinigung von Baurecht und Eigentum in einer Hand entsteht ein Eigentümer-Baurecht.« und **RS0078990** (OGH, 5 Ob 145/95; ECLI:AT:OGH0002:1995:RS0078990): »Die Begründung eines - auch nur anteiligen - Eigentümerbaurechts durch den Alleineigentümer der Liegenschaft ist unzulässig.« Nicht modelliert.
* **RS0110787** (OGH, 5 Ob 205/98b; ECLI:AT:OGH0002:1998:RS0110787), zu § 6a: »Die Veräußerung von ideellen Anteilen des Baurechts ist möglich, und zwar nach Maßgabe des § 6a BauRG auch zur Begründung von Baurechtswohnungseigentum.«
* **RS0120874** (OGH, 6 Ob 121/06x; ECLI:AT:OGH0002:2006:RS0120874), zu § 6: »Mit der bücherlichen Eintragung des Baurechts tritt der Baurechtsnehmer in bestehende Bestandverträge gemäß § 1120 ABGB ein.« Nicht modelliert.
* **RS0033337** (OGH, 1 Ob 35/89; ECLI:AT:OGH0002:1990:RS0033337): »Keine Passivlegitimation des Eigentümers eines mit einem Baurecht belasteten Grundstückes, wenn der Bauberechtigte Nachbareigentum stört oder dem mit dem Baurecht belasteten Grundstück Emissionen ausgehen.« Nicht modelliert.
* **RS0120287** (OGH, 5 Ob 204/05v; ECLI:AT:OGH0002:2005:RS0120287): »Die Begründung eines Baurechtes an einem Baurecht (Unterbaurecht) ist im Baurechtsgesetz nicht vorgesehen.« **RS0110786** (OGH, 5 Ob 205/98b; ECLI:AT:OGH0002:1998:RS0110786): »Ein drittwirksamer Schutz des Baurechtsgebers vor spekulativen Veräußerungen des Baurechts durch den Baurechtsnehmer läßt sich nach der geltenden Rechtslage nur durch ein verbüchertes Vorkaufsrecht des Baurechtsgebers erreichen.« Beide nicht modelliert.
* **RS0133603** (OGH, 6 Ob 43/21y; ECLI:AT:OGH0002:2021:RS0133603): »Rein schuldrechtliche Rechte und Pflichten aus dem Baurechtsvertrag gehen lediglich nach schuldrechtlichen Grundsätzen auf den Rechtsnachfolger im Liegenschaftseigentum über.« Nicht modelliert.
* **RS0124369** (OGH, 1 Ob 79/08m; ECLI:AT:OGH0002:2008:RS0124369): »Legen die Parteien eines Baurechtsvertrags die Pflicht zur Bauzinszahlung als Reallast fest, gelten die allgemeinen Regeln der Reallast und besteht daher keine Haftung des (früheren) Bauberechtigten für nach Veräußerung seines Baurechts fällig werdende Bauzinsforderungen.« Nicht modelliert.
* **RS0103695** (OGH, 1 Ob 2133/96z; ECLI:AT:OGH0002:1996:RS0103695): »Auch der Bauzins hat in seiner rechtlichen Konstruktion als Reallast keine Rechtsähnlichkeit mit einer hypothekarisch sichergestellten Forderung.« **RS0103692** (ebenda; ECLI:AT:OGH0002:1996:RS0103692): »Eine Streitanmerkung der Bauzinsklage ist mangels einer dafür bestehenden Rechtsgrundlage nicht möglich.« Nicht modelliert.
* **RSP0000036** (LG, 7 R 205/04h; ECLI:AT:LG00199:2005:RSP0000036, Gericht zweiter Instanz): »Der Bauberechtigte kann die Baurechtseinlage auch mit Grunddienstbarkeiten belasten.« Nicht modelliert.
* **RS0115597** (OGH, 3 Ob 284/99g; ECLI:AT:OGH0002:2001:RS0115597), BauRG allgemein: »Wird durch eine Vereinbarung über die
  Errichtung eines Gebäudes, die mit dem Grundstückseigentümer gesondert vom Baurechtsvertrag getroffen wurde, in die Rechte von
  Bauberechtigten eingegriffen, so hat dies nur zur Folge, dass sie die Entfernung des Gebäudes verlangen können.« Nicht modelliert.
* **RS0033332** (OGH, 5 Ob 521/76; ECLI:AT:OGH0002:1976:RS0033332), zu § 1: Die vorsätzliche Mitwirkung an einem deliktischen
  Verhalten verpflichtet, den vorigen Zustand wiederherzustellen (hier durch Verzicht auf erschlichene Baurechte);
  Schadenersatzfrage, nicht modelliert.
* **RS0033344** (OGH, 3 Ob 617/54; ECLI:AT:OGH0002:1954:RS0033344): nur »Zur Auslegung eines Baurechtsvertrages.« Nicht modelliert.
* **VwGH Ro 2019/07/0013** (2. 2. 2022) und **99/07/0187** (16. 12. 1999), zu § 6 Abs 2: Der Bauberechtigte ist nicht
  Grundeigentümer (wasserrechtliche Parteistellung), übt aber für die Dauer des Baurechts die Nutzungsbefugnisse am Grundstück an
  dessen Stelle aus. Trägt `rechtsgrundlage` (Rechte des Nutznießers); die Folgen im Wasserrecht sind nicht modelliert.
* **VwGH 2002/16/0083** (19. 3. 2003) und **Ro 2019/16/0006** (13. 12. 2022), zu § 9 bzw. §§ 6 und 9: die vorzeitige Aufhebung mit
  Heimfall des Gebäudes unterliegt der Grunderwerbsteuer; das Gebäude fällt nach Erlöschen an den Grundeigentümer. Abgaben sind
  nicht modelliert.
* **RS0016305** (OGH, 5 Ob 55/94; ECLI:AT:OGH0002:1994:RS0016305) und **RS0107070** (OGH, 7 Ob 373/57; ECLI:AT:OGH0002:1957:RS0107070): in der Abfrage zu §§ 1 und 6 verzeichnet, betreffen Fruchtgenuss und Löschungsklage, nicht das BauRG-Recht dieses Moduls.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 11 verweist auf die Vorschriften für Dienstbarkeiten; in der heutigen EO ist das § 200 (früher § 150, vor der Neugliederung durch BGBl. I Nr. 86/2021). Das Modell wendet sie an, ohne die Übergangsfrage der Verweisung zu entscheiden.
* § 6a verweist auf das WEG 1975 ‚in der jeweils geltenden Fassung‘; nach § 56 Abs 14 WEG 2002 treten an die Stelle von Verweisungen auf Bestimmungen des WEG 1975 die entsprechenden Bestimmungen des WEG 2002. Ob auch der Gesamtverweis des § 6a erfasst ist, liest das Modell so (*Lesart*); welche Bestimmungen ‚entsprechen‘, sagt keines der beiden Gesetze.

## Befunde

* **Ohne Eintragung kein Baurecht (`entstanden_beispiele`):** Der Vertrag allein genügt nicht.
* **Das Bauwerk fällt mit dem Ende der Dauer an den Grundeigentümer (`bauwerk_beispiele`):** Vorher ist der Bauberechtigte Eigentümer (RS0125005), am Endtag selbst lässt das Modell beides offen (`Bestellung.erloschenDurchZeit`).
* **Pfandrechte bleiben nicht am Haus hängen (`uebergang_beispiele`, `pfand_auf_entschaedigung`):** Gesetzliche Pfand- und Vorzugsrechte gehen auf das Grundstück über, die dinglichen Rechte erstrecken sich auf die Entschädigung, soweit eine gebührt.
* **Vorzeitige Löschung mit Pfandgläubigern (`loeschung_beispiele`, `loeschung_wirkung_beispiele`):** Ohne ihre Zustimmung nur mit der Beschränkung; ihnen gegenüber wirkt sie erst mit der Löschung ihres Rechts.
* **Exekution (`uebernahme_beispiele`):** Bei Versteigerung zugunsten bevorrechteter Abgaben übernimmt der Ersteher das Baurecht ohne Anrechnung, sonst nach den Regeln für Dienstbarkeiten (`EO.Lasten200.ohneAnrechnung200`).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026. Die geänderten Definitionen (`wohnungseigentumsgesetz`, `loeschungWirktGegenueber`): 16 Mutanten, 14 gültig, 14 getötet, 2 ungültig. Die übrigen (Stand des Pakets): ein Überlebender, `darfNichtVorgehen` mit vertauschten Argumenten von `Wertung.oder` (gleichwertig).

## Nicht modelliert

* @nicht-modelliert p6/abs3: ‚Die für Gebäude geltenden Vorschriften‘ sind ein offener Verweis auf alle Gebäudevorschriften ohne Ziel und eigene Rechenregel.
* @nicht-modelliert p12/t1: Vorbehalt zugunsten anderer Vorschriften ohne eigene Rechtsfolge.
* @nicht-modelliert p5/abs2/satz3: Ordnungsvorschrift an das Grundbuchsgericht (Einlage gleichzeitig eröffnen) ohne eigene Rechtsfolge.
* § 11 Satz 1: dass Bauzinsforderungen als Einkünfte der Liegenschaft zu behandeln sind: Anordnung ohne eigene Rechnung.
* Die Bewilligung durch das Grundbuchsgericht, Grundbuchsverfahren (GBG) und Urkundenerfordernisse im Einzelnen; Fruchtgenussregeln (§§ 509 ff ABGB), die nach RS0125005 im Zweifel analog gelten; Verlängerung (RS0103290).

**Annahmen:** ‚Ablauf der Zeit, für die es bestellt ist‘ ist der vereinbarte Endtag; die Tage sind gültige Kalendertage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 6a, 8, 9 Abs 1, 10, 11 BauRG, § 56 Abs 14 WEG 2002, OGH RS0125005, RS0128491, RS0062114 | `entstanden_beispiele`, `rang_beispiele`, `loeschung_beispiele`, `loeschung_wirkung_beispiele`, `bauwerk_beispiele`, `uebernahme_beispiele`

namespace AustrianLawLean.BauRG.Rechtsstellung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.EO.Lasten200 (ohneAnrechnung200 Erklaerung200)
open AustrianLawLean.BauRG.Bestellung (erloschenDurchZeit)

/-! ## § 5: Entstehung, Rang und Einlage -/

/-- § 5 Abs 1: Ist das Baurecht am Tag `tag` entstanden? Es entsteht durch die Eintragung (`eintragung`: Tag, `none`: nicht
    eingetragen); ein Vertrag allein genügt nicht. Das Erlöschen prüft `Bestellung.erloschenDurchZeit`.
    @key 10001732/p5/abs1 -/
def entstanden (eintragung : Option Datum) (tag : Datum) : Bool :=
  match eintragung with
  | none => false
  | some e => Datum.le e tag

/-- § 5 Abs 2 Satz 2: Darf ein Pfand- oder anderes Belastungsrecht dem Baurecht im Range nicht vorgehen? Ja, wenn es auf
    Geldzahlung gerichtet ist oder dem Zweck des Baurechts entgegensteht (Wertung).
    @key 10001732/p5/abs2/satz2 -/
def darfNichtVorgehen (aufGeldzahlung : Bool) (zweckwidrig : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool aufGeldzahlung) zweckwidrig

/-- Gegen wen sich eine Eintragung richtet. -/
inductive Gegen where
  | bauberechtigter
  | grundeigentuemer
  deriving DecidableEq, Repr

/-- Ort einer Eintragung. -/
inductive Einlage where
  | baurechtseinlage
  deriving DecidableEq, Repr

/-- § 5 Abs 2 Satz 4: Eintragungen gegen den Bauberechtigten sind in der Baurechtseinlage zu vollziehen; über andere sagt der
    Satz nichts (`none`).
    @key 10001732/p5/abs2/satz4 -/
def eintragungsOrt : Gegen → Option Einlage
  | .bauberechtigter => some .baurechtseinlage
  | .grundeigentuemer => none

/-! ## § 6: Das Baurecht und das Bauwerk -/

/-- § 6 Abs 1: Ist das Bauwerk Zugehör des Baurechts? Auf Grund des Baurechts erworben oder hergestellt: ja. Vertragswidrig
    errichtet und im Grundbuch nach Art des § 12 Abs 2 GBG begrenzt: offen (RS0128491 nennt nur, wann es ein Baurechtsbauwerk
    bleibt). Sonst, also nicht auf Grund des Baurechts, sagt § 6 nichts (`offen`).
    @key 10001732/p6/abs1 -/
def bauwerkIstZugehoer (aufGrundDesBaurechts vertragswidrig grundbuchlichBegrenzt : Bool) : Wertung :=
  if aufGrundDesBaurechts && !(vertragswidrig && grundbuchlichBegrenzt) then .ja else .offen

/-- Gegenstand, an dem der Bauberechtigte Rechte hat. -/
inductive Gegenstand where
  | bauwerk
  | grundstueck
  deriving DecidableEq, Repr

/-- Woraus sich die Rechte ergeben. -/
inductive Rechtsgrundlage where
  | wieEigentuemer
  | wieNutzniesser
  | baurechtsvertrag
  deriving DecidableEq, Repr

/-- § 6 Abs 2: am Bauwerk die Rechte des Eigentümers; am Grundstück die des Nutznießers, ‚soweit im Baurechtsvertrag nichts
    anderes bestimmt ist‘ (`vertragRegelt`: der Vertrag regelt die betreffende Befugnis anders).
    @key 10001732/p6/abs2 -/
def rechtsgrundlage (g : Gegenstand) (vertragRegelt : Bool) : Rechtsgrundlage :=
  match g with
  | .bauwerk => .wieEigentuemer
  | .grundstueck => if vertragRegelt then .baurechtsvertrag else .wieNutzniesser

/-! ## § 6a: Baurechtswohnungseigentum -/

/-- § 6a Satz 1: Einem Bauberechtigten kann von den anderen Bauberechtigten Wohnungseigentum eingeräumt werden. Gibt es andere:
    ja; gibt es keine, sagt der Satz nichts (`offen`).
    @key 10001732/p6a/t1/satz1 -/
def wohnungseigentumEinraeumbar (andereBauberechtigte : Nat) : Wertung :=
  if 0 < andereBauberechtigte then .ja else .offen

/-- Welches Wohnungseigentumsgesetz gilt. -/
inductive Wohnungseigentumsgesetz where
  | weg1975
  | weg2002
  deriving DecidableEq, Repr

/-- § 6a Satz 2 mit § 56 Abs 14 WEG 2002: Sinngemäß gilt seit dem 1. Juli 2002 (`WEG.SchlussUebergang.neuesRecht`) das WEG 2002,
    davor das WEG 1975 (*Lesart*, siehe Spannungen). Vor dem 1. Juli 1990 (`Regime.inkraft1990`) gibt es § 6a nicht: `none`.
    @key 10001732/p6a/t1/satz2 -/
def wohnungseigentumsgesetz (tag : Datum) : Option Wohnungseigentumsgesetz :=
  if Datum.lt tag Regime.inkraft1990 then none
  else some (if WEG.SchlussUebergang.neuesRecht tag then .weg2002 else .weg1975)

/-! ## § 8: Löschung vor Ablauf der Zeit -/

/-- § 8: Darf die Löschung bewilligt werden, soweit § 8 sie beschränkt? `vorzeitig`: vor Ablauf der Zeit, für die das Baurecht
    bestellt ist; `alleZugestimmt`: alle eingetragenen Pfandgläubiger und anderen dinglich Berechtigten haben zugestimmt;
    `mitBeschraenkung`: die Rechtswirkung tritt in Ansehung dieser Rechte erst mit ihrer Löschung ein. Ohne Zustimmung vorzeitig
    nur mit Beschränkung (sonst `ausgeschlossen`); sonst sagt § 8 nichts (`nichtGeregelt`).
    @key 10001732/p8/t1 -/
def loeschung8 (vorzeitig alleZugestimmt mitBeschraenkung : Bool) : Ausgang :=
  if vorzeitig && !alleZugestimmt && !mitBeschraenkung then .ausgeschlossen else .nichtGeregelt

/-- § 8, die Beschränkung selbst: Wirkt die vorzeitige Löschung des Baurechts am Tag `tag` gegenüber einem bestimmten Pfand- oder
    anderen dinglichen Recht? `zugestimmt`: dessen Berechtigter hat der Löschung zugestimmt; `loeschung`: Tag der Löschung des
    Baurechts; `rechtGeloescht`: Tag der Löschung dieses Rechts (`none`: nicht gelöscht). Ohne Zustimmung tritt die Wirkung erst
    mit der Löschung des Rechts ein; ohne deren Tag also gar nicht. Mit Zustimmung oder ohne Vorzeitigkeit sagt § 8 nichts
    (`offen`).
    @key 10001732/p8/t1 -/
def loeschungWirktGegenueber (vorzeitig zugestimmt : Bool) (loeschung : Datum) (rechtGeloescht : Option Datum)
    (tag : Datum) : Wertung :=
  if vorzeitig && !zugestimmt then
    Wertung.ofBool (Datum.le loeschung tag && rechtGeloescht.any (fun d => Datum.le d tag))
  else .offen

/-! ## § 9 Abs 1: Heimfall -/

/-- Eigentümer des Bauwerks. -/
inductive Eigentuemer where
  | bauberechtigter
  | grundeigentuemer
  deriving DecidableEq, Repr

/-- § 9 Abs 1 Satz 1: Bei Erlöschen fällt das Bauwerk an den Grundeigentümer; solange das Baurecht besteht, ist der
    Bauberechtigte Eigentümer (§ 6 Abs 2, RS0125005). Ist das Erlöschen offen, ist es `none`.
    @key 10001732/p9/abs1/satz1 -/
def bauwerkEigentuemer (erloschen : Wertung) : Option Eigentuemer :=
  match erloschen with
  | .ja => some .grundeigentuemer
  | .nein => some .bauberechtigter
  | .offen => none

/-- § 9 Abs 1 Satz 2: Gehen die auf dem Baurecht haftenden gesetzlichen Pfand- und Vorzugsrechte auf das Grundstück über? Sobald
    es erlischt, ja (gesetzlich); für vertragliche Rechte sagt der Satz nichts (`offen`; dafür § 10).
    @key 10001732/p9/abs1/satz2 -/
def gehtAufGrundstueck (gesetzlich : Bool) (erloschen : Wertung) : Wertung :=
  if gesetzlich then erloschen else .offen

/-! ## § 10: Entschädigung und dingliche Rechte -/

/-- § 10: Betrag (Cent), auf den sich Pfand- und andere dingliche Rechte erstrecken: die nach § 9 Abs 2 oder Vertrag gebührende
    Entschädigung. Gebührt keine (Betrag null), sagt § 10 nichts (`none`).
    @key 10001732/p10/t1 -/
def pfandErstreckung (vereinbart : Option Nat) (bauwert : Nat) : Option Nat :=
  if 0 < Erloeschen.entschaedigung vereinbart bauwert then some (Erloeschen.entschaedigung vereinbart bauwert) else none

/-! ## § 11: Exekution auf das belastete Grundstück -/

/-- § 11: Muss der Ersteher das Baurecht ohne Anrechnung auf das Meistbot übernehmen? Bei Zwangsversteigerung zugunsten
    öffentlicher Abgaben mit gesetzlichem Pfand- oder Vorzugsrecht am Grundstück (`fuerBevorrechteteAbgaben`): ja (Satz 2). Sonst
    wie eine Dienstbarkeit (Satz 1) nach § 200 Abs 1 EO (`EO.Lasten200.ohneAnrechnung200`, keine Energie-Dienstbarkeit) mit dem
    Rang des Baurechts und den Rängen der betreibenden Gläubiger und Pfandrechte.
    @key 10001732/p11/t1/satz1
    @key 10001732/p11/t1/satz2 -/
def uebernahme (fuerBevorrechteteAbgaben : Bool) (k : Fristkalender) (rang : Nat) (betreibende pfandrechte : List Nat)
    (e : Erklaerung200) (keineBenachteiligung : Wertung) : Option Ausgang :=
  if fuerBevorrechteteAbgaben then some .besteht
  else ohneAnrechnung200 .liegenschaft k (.dienstbarkeit false) rang betreibende pfandrechte e keineBenachteiligung

/-! ## Sätze -/

/-- **§ 5 Abs 1, beide Seiten:** Ohne Eintragung nie entstanden; am Eintragungstag entstanden, am Vortag nicht. -/
theorem entstanden_beispiele :
    entstanden none ⟨2027, 3, 1⟩ = false ∧ entstanden (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = true ∧
    entstanden (some ⟨2027, 3, 1⟩) ⟨2027, 2, 28⟩ = false ∧ entstanden (some ⟨2027, 3, 1⟩) ⟨2028, 1, 1⟩ = true := by decide

/-- **§ 5 Abs 2 Sätze 2 und 4:** Ein Pfandrecht darf nie vorgehen, ein zweckwidriges Recht auch nicht; bei offener Zweckwidrigkeit
    ohne Geldzahlung offen; Eintragungen gegen den Bauberechtigten in der Baurechtseinlage. -/
theorem rang_beispiele :
    darfNichtVorgehen true .nein = .ja ∧ darfNichtVorgehen false .ja = .ja ∧ darfNichtVorgehen false .offen = .offen ∧
    darfNichtVorgehen false .nein = .nein ∧ eintragungsOrt .bauberechtigter = some .baurechtseinlage ∧
    eintragungsOrt .grundeigentuemer = none := by decide

/-- **§ 6:** Zugehör, Rechte am Bauwerk und am Grundstück. -/
theorem rechte_beispiele :
    bauwerkIstZugehoer true false false = .ja ∧ bauwerkIstZugehoer true true false = .ja ∧
    bauwerkIstZugehoer true true true = .offen ∧ bauwerkIstZugehoer true false true = .ja ∧
    bauwerkIstZugehoer false false false = .offen ∧ rechtsgrundlage .bauwerk true = .wieEigentuemer ∧
    rechtsgrundlage .grundstueck false = .wieNutzniesser ∧ rechtsgrundlage .grundstueck true = .baurechtsvertrag := by decide

/-- **§ 6a, Grenztage:** ohne weitere Bauberechtigte offen; vor dem 1. Juli 1990 kein § 6a; bis 30. Juni 2002 WEG 1975, ab
    1. Juli 2002 WEG 2002. -/
theorem wohnungseigentum_beispiele :
    wohnungseigentumEinraeumbar 1 = .ja ∧ wohnungseigentumEinraeumbar 0 = .offen ∧
    wohnungseigentumsgesetz ⟨1990, 6, 30⟩ = none ∧ wohnungseigentumsgesetz ⟨1990, 7, 1⟩ = some .weg1975 ∧
    wohnungseigentumsgesetz ⟨2002, 6, 30⟩ = some .weg1975 ∧ wohnungseigentumsgesetz ⟨2002, 7, 1⟩ = some .weg2002 ∧
    wohnungseigentumsgesetz ⟨2026, 12, 22⟩ = some .weg2002 := by decide

/-- **§ 8:** Nur die vorzeitige Löschung ohne Zustimmung und ohne Beschränkung ist ausgeschlossen. -/
theorem loeschung_beispiele :
    loeschung8 true false false = .ausgeschlossen ∧ loeschung8 true false true = .nichtGeregelt ∧
    loeschung8 true true false = .nichtGeregelt ∧ loeschung8 false false false = .nichtGeregelt := by decide

/-- **§ 8, Wirkung gegenüber einem dinglich Berechtigten:** Löschung des Baurechts am 1. März 2030: ohne Löschungstag seines
    Rechts keine Wirkung; mit Löschung am 1. Mai 2030 ab diesem Tag (am 30. April nicht); ein früher gelöschtes Recht wirkt
    erst ab der Löschung des Baurechts; mit Zustimmung oder ohne Vorzeitigkeit sagt § 8 nichts. -/
theorem loeschung_wirkung_beispiele :
    loeschungWirktGegenueber true false ⟨2030, 3, 1⟩ none ⟨2040, 1, 1⟩ = .nein ∧
    loeschungWirktGegenueber true false ⟨2030, 3, 1⟩ (some ⟨2030, 5, 1⟩) ⟨2030, 4, 30⟩ = .nein ∧
    loeschungWirktGegenueber true false ⟨2030, 3, 1⟩ (some ⟨2030, 5, 1⟩) ⟨2030, 5, 1⟩ = .ja ∧
    loeschungWirktGegenueber true false ⟨2030, 3, 1⟩ (some ⟨2029, 1, 1⟩) ⟨2030, 2, 28⟩ = .nein ∧
    loeschungWirktGegenueber true false ⟨2030, 3, 1⟩ (some ⟨2029, 1, 1⟩) ⟨2030, 3, 1⟩ = .ja ∧
    loeschungWirktGegenueber true true ⟨2030, 3, 1⟩ none ⟨2040, 1, 1⟩ = .offen ∧
    loeschungWirktGegenueber false false ⟨2030, 3, 1⟩ none ⟨2040, 1, 1⟩ = .offen := by decide

/-- **§ 9 Abs 1, beide Seiten des Endtags:** Am 28. Februar 2037 gehört das Haus der Bauberechtigten, am 2. März dem
    Grundeigentümer, am Endtag selbst offen. -/
theorem bauwerk_beispiele :
    bauwerkEigentuemer (erloschenDurchZeit ⟨2037, 3, 1⟩ ⟨2037, 2, 28⟩) = some .bauberechtigter ∧
    bauwerkEigentuemer (erloschenDurchZeit ⟨2037, 3, 1⟩ ⟨2037, 3, 2⟩) = some .grundeigentuemer ∧
    bauwerkEigentuemer (erloschenDurchZeit ⟨2037, 3, 1⟩ ⟨2037, 3, 1⟩) = none := by decide

/-- **§ 9 Abs 1 Satz 2:** nur gesetzliche Rechte, sobald erloschen. -/
theorem uebergang_beispiele :
    gehtAufGrundstueck true .ja = .ja ∧ gehtAufGrundstueck true .nein = .nein ∧ gehtAufGrundstueck true .offen = .offen ∧
    gehtAufGrundstueck false .ja = .offen := by decide

/-- **§ 10 mit § 9 Abs 2:** Mangels Vereinbarung erstrecken sich die Rechte auf das Viertel; ohne Entschädigung sagt § 10
    nichts. -/
theorem pfand_auf_entschaedigung :
    pfandErstreckung none 24000000 = some 6000000 ∧ pfandErstreckung (some 1) 24000000 = some 1 ∧
    pfandErstreckung (some 0) 24000000 = none ∧ pfandErstreckung none 3 = none := by decide

/-- **§ 11:** Zugunsten bevorrechteter Abgaben ohne Anrechnung, auch bei schlechtem Rang; sonst wie eine Dienstbarkeit: mit
    Rang vor allen übernommen, mit Rang dahinter nicht. -/
theorem uebernahme_beispiele :
    uebernahme true kalender2026 9 [5] [2] (EO.Lasten200.erklaerungBsp200 none) .nein = some .besteht ∧
    uebernahme false kalender2026 1 [5] [2] (EO.Lasten200.erklaerungBsp200 none) .nein = some .besteht ∧
    uebernahme false kalender2026 9 [5] [2] (EO.Lasten200.erklaerungBsp200 none) .ja = some .ausgeschlossen ∧
    uebernahme false kalender2026 9 [5] [2] (EO.Lasten200.erklaerungBsp200 (some (ZPO.UebergangRegel.kt 2026 10 15))) .nein = some .ausgeschlossen := by decide

end AustrianLawLean.BauRG.Rechtsstellung
