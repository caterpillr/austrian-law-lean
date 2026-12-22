import AustrianLawLean.GBG.Eintragung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Folgen der Rechtfertigung und Löschung mit Afterpfand (GBG §§ 46 bis 51)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 46 (`NOR12025561`), § 47 (`NOR12025562`), § 48 (`NOR12025563`), § 49 (`NOR12025564`), § 50 (`NOR12025565`), § 51 (`NOR12025566`).

Zitate:
* **§ 46 Abs 1 GBG:** „Wird die Vormerkung für gerechtfertigt erkannt, so ist auf Ansuchen des Beteiligten die Rechtfertigung nach Maßgabe des rechtskräftigen Erkenntnisses im Grundbuch einzutragen.“
* **§ 46 Abs 2 GBG:** „Wird dagegen die Vormerkung nicht für gerechtfertigt erkannt, so ist sie auf Ansuchen des Beteiligten auf Grund des rechtskräftigen Erkenntnisses zu löschen.“
* **§ 47 GBG:** „Ist die Vormerkung deshalb gelöscht worden, weil dem Kläger das vorgemerkte Recht endgültig aberkannt oder die Vormerkung nicht für gerechtfertigt erklärt worden ist oder weil der, der sie erwirkt hat, unbedingt darauf verzichtet hat, so ist jede in der Folge auf Grund der nämlichen Urkunde abermals angesuchte Vormerkung desselben Rechtes entweder von Amts wegen abzuweisen oder, wenn dies unterblieben und abermals eine Vormerkung vorgenommen worden ist, diese Vormerkung wieder zu löschen, sobald der Gegner anzeigt, daß sie schon einmal gelöscht worden ist.“
* **§ 48 Abs 1 GBG:** „Ist dagegen die Vormerkung nur aus dem Grunde gelöscht worden, weil die Rechtfertigungsklage nicht in gehöriger Zeit angebracht worden ist, so kann zwar abermals eine Vormerkung angesucht werden; diese äußert jedoch ihre rechtliche Wirksamkeit erst von dem Zeitpunkte der Überreichung des neuen Gesuches.“
* **§ 48 Abs 2 GBG:** „Auch steht dem Eigentümer der Liegenschaft oder des bücherlichen Rechtes frei, auf Feststellung des Nichtbestehens des vorgemerkt gewesenen Rechtes zu klagen und im Fall eines günstigen Erkenntnisses durch dessen Anmerkung im Grundbuch einer wiederholten Bewilligung der Vormerkung vorzubeugen.“
* **§ 49 Abs 1 GBG:** „Wenn gegen den, der als Eigentümer einer Liegenschaft einverleibt ist, die Vormerkung des Eigentumsrechtes bewirkt worden ist, können sowohl gegen den einverleibten als gegen den vorgemerkten Eigentümer weitere Eintragungen zwar bewilligt werden, doch hängt deren rechtlicher Bestand davon ab, ob die Vormerkung des Eigentumsrechtes gerechtfertigt wird oder nicht.“
* **§ 49 Abs 2 GBG:** „Wird die Vormerkung gerechtfertigt, so sind bei Eintragung der Rechtfertigung zugleich alle Eintragungen von Amts wegen zu löschen, die gegen den einverleibten Eigentümer nach dem Einlangen desjenigen Einschreitens erwirkt worden sind, auf das das Eigentumsrecht vorgemerkt worden ist.“
* **§ 49 Abs 3 GBG:** „Wird dagegen die Vormerkung des Eigentumsrechtes gelöscht, so sind zugleich alle in bezug auf diese Vormerkung vorgenommenen Eintragungen von Amts wegen zu löschen.“
* **§ 49 Abs 4 GBG:** „Diese Bestimmungen sind auch auf den Fall anzuwenden, daß gegen den Besitzer einer pfandrechtlich sichergestellten Forderung eine Vormerkung ihrer Übertragung auf eine andere Person bewirkt worden ist.“
* **§ 50 Abs 1 GBG:** „Ist die Löschung eines Rechtes nur vorgemerkt worden, so können in Hinsicht desselben zwar weitere Eintragungen, zum Beispiel von Afterpfandrechten oder Zessionen, bewilligt werden; doch hängt der rechtliche Bestand davon ab, ob die Vormerkung der Löschung gerechtfertigt wird oder nicht.“
* **§ 50 Abs 2 GBG:** „Wird die Vormerkung gerechtfertigt, so sind bei der Eintragung der Rechtfertigung zugleich alle Eintragungen von Amts wegen zu löschen, die hinsichtlich des nunmehr gelöschten Rechtes mittlerweile bewilligt worden sind.“
* **§ 51 Abs 1 GBG:** „Wenn auf einer Hypothekarforderung zur Zeit, als ihre Löschung begehrt wird, noch Afterpfandrechte haften, darf die Löschung der Forderung nur mit dem Beisatz bewilligt werden, daß ihre Rechtswirkung in Ansehung der Afterpfandrechte erst mit deren Löschung einzutreten hat.“
* **§ 51 Abs 2 GBG:** „Weitere Eintragungen auf diese Hypothekarforderung dürfen, wenn die Löschung einverleibt worden ist, nicht mehr bewilligt werden; ist die Löschung bloß vorgemerkt worden, so können diese nur mit der Rechtswirkung des § 50 erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, Abfrage „GBG § n“, höchstens zehn Treffer je Paragraph; mehr Treffer wurden nicht gelesen). Die Rechtssätze sind zum Teil zu früheren Fassungen ergangen.

* **RS0115745** (`ECLI:AT:OGH0002:2001:RS0115745`): nicht modelliert: Anmerkung der Rangordnung durch den vorgemerkten Eigentümer (§ 53, Paket 2).
* **RS0112058** (`ECLI:AT:OGH0002:1999:RS0112058`): Lesart zu § 49 Abs 2 (`loeschung49`): Zwischeneintragungen, die auch bei früherer Einverleibung gegolten hätten, sind nicht zu löschen. »Die dem vorgemerkten Eigentümer in § 49 Abs 2 GBG eingeräumte Möglichkeit, nach Rechtfertigung der Vormerkung die gegen den Voreigentümer erwirkten Zwischeneintragungen löschen zu lassen, dient gleich der Löschungsmöglichkeit nach § 57 Abs 1 GBG der Umsetzung des Rangprinzips. Zwischeneintragungen, die der mit dem Rang der Vormerkung oder Rangordnungsanmerkung einverleibte Eigentümer auch dann gegen sich gelten lassen müsste, wäre sein Eigentum schon im Zeitpunkt der Vormerkung oder Anmerkung einverleibt gewesen, sind daher nicht zu löschen. Das gilt insbesondere für Eintragungen, die der Durchsetzung eines schon vor der Vormerkung oder Rangordnungsanmerkung begründeten bücherlichen Rechts dienen, etwa für die Anmerkung der Hypothekarklage eines Gläubigers mit besserem Pfandrang (GlU 12.296), für die Streitanmerkung zu einem bücherlich eingetragenen Recht (NZ 1968, 172), für die Anmerkung der Teilungsklage (SZ 39/106), für die Anmerkung der Einleitung des Versteigerungsverfahrens zur Hereinbringung einer vorrangig gesicherten Hypothekarforderung (Hofmeister in NZ 1985, 196) oder für die Anmerkung der Vollstreckbarkeit eines vorrangigen Pfandrechts nach § 89 Abs 1 EO (Hoyer in NZ 1996, 286 zu 5 Ob 104/94).«
* **RS0025107** (`ECLI:AT:OGH0002:1994:RS0025107`): Zu § 49 Abs 1, nur zitiert: »Dass das Eigentumsrecht der Käuferin im Grundbuch schon vorgemerkt war (§ 35 ff GBG), hindert Verfügungen der Verkäuferin nicht. Das ergibt sich gerade aus § 49 GBG. Die grundbücherlichen Eintragungen stehen allerdings - ebenso wie jene des Vorgemerkten - unter der auflösenden Bedingung der späteren Rechtfertigung (bzw der Löschung) der Vormerkung.«
* **RS0060752** (`ECLI:AT:OGH0002:1990:RS0060752`): nicht modelliert: Vormerkung in der angemerkten Rangordnung (§ 57).
* **RS0001570** (`ECLI:AT:OGH0002:2005:RS0001570`): nicht modelliert: § 137 EO.
* **RS0111341** (`ECLI:AT:OGH0002:1998:RS0111341`): nicht modelliert: Zwangsversteigerung nach der Vormerkung.
* **RS0119209** (`ECLI:AT:OGH0002:2004:RS0119209`): nicht modelliert: gleiche Aussage wie RS0112058 (§ 49 Abs 2).
* **RS0114465** (`ECLI:AT:OGH0002:2000:RS0114465`): nicht modelliert: Klagsanmerkung nach WEG.
* **RS0112060** (`ECLI:AT:OGH0002:1999:RS0112060`): nicht modelliert: Pfandrecht mit Vollstreckbarkeit bei § 49 Abs 2.
* **RS0011467** (`ECLI:AT:OGH0002:1988:RS0011467`): Lesart zu § 51 Abs 1 (`loeschungNurMitBeisatz`): »Eine Hypothek kann, solange das Afterpfandrecht bücherlich aushaftet, nur mit Zustimmung des Afterhypothekars oder mit Vorbehalt seiner Rechte oder auf Grund gerichtlicher Hinterlegung der Schuldsumme gelöscht werden; auf die Tilgung der Schuld allein kommt es nicht an.«
* **RS0109610** (`ECLI:AT:OGH0002:1998:RS0109610`): Zu § 51, nur zitiert: nicht nur Hypotheken. »§ 51 GBG ist nicht nur auf Hypotheken, sondern auch auf andere belastete bücherliche Rechte anwendbar, so auch auf ein verpfändetes Fruchtgenussrecht, weil § 51 GBG dem Grundsatz Rechnung trägt, dass Rechte Dritter durch einen Verzicht nicht beeinträchtigt werden dürfen. Bei der Löschung eines verpfändeten bücherlichen Rechts aufgrund einer Verzichtserklärung des Pfandbestellers ist gemäß § 51 GBG in einem Beisatz zur Löschungseintragung auf deren Unwirksamkeit in Ansehung des (Afterpfandrechtes)Pfandrechtes hinzuweisen.«
* **RS0011838** (`ECLI:AT:OGH0002:1991:RS0011838`): nicht modelliert: Verzicht auf den Fruchtgenuss (§ 51).
* **RS0008480** (`ECLI:AT:OGH0002:1989:RS0008480`): nicht modelliert: Aufteilungsverfahren (§ 51).
* **RS0121701** (`ECLI:AT:OGH0002:2007:RS0121701`): nicht modelliert: Verzicht auf eine Servitut (§ 51).

**VwGH und VfGH** (Rechtssätze, „GBG § n“, abgefragt am 22. Dezember 2026):

* Nicht modelliert (Gebühren-, Agrar-, Bau-, Wasser-, Straßen-, Verfahrensrecht oder ohne Aussage zu den gerechneten Fragen): VwGH `ECLI:AT:VWGH:2006:2005050027.X02`.

## Spannungen

### § 49 Abs 2: Löschung aller Zwischeneintragungen
**Art:** Einschränkung

§ 49 Abs 2 löscht ‚alle Eintragungen‘, die gegen den einverleibten Eigentümer
nach dem Einlangen des Vormerkungsansuchens erwirkt wurden; nach OGH RS0112058 bleiben jene, die der Eigentümer auch
bei früherer Einverleibung hätte gegen sich gelten lassen müssen (`loeschung49`, Wertung).

## Befunde

* **Nach Versäumung neuer Rang (`versaeumung_neuer_rang`):** Wer nur die Frist versäumt hat, kann neu ansuchen, der
  Rang zählt erst ab dem neuen Gesuch.
* **Aberkennung sperrt (`aberkannt_sperrt_dieselbe_urkunde`).**

## Annahmen

* ‚Dieselbe Urkunde‘ und ‚dasselbe Recht‘ sind Tatsachen.
* Zustimmung mit Vorbehalt der Rechte zählt als Zustimmung (RS0011467).

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`erneuteVormerkungAbweisen`, `loeschung49`, `loeschungNurMitBeisatz`): 21 Mutanten, alle gültig und getötet.

## Nicht modelliert

Die Anmerkung des Feststellungsurteils
selbst (§ 48 Abs 2 ist Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46, 47, 48, 49, 50, 51 GBG, OGH RS0112058, RS0025107 | `aberkannt_sperrt_dieselbe_urkunde`, `versaeumung_neuer_rang`, `loeschung49_nur_nach_dem_gesuch`

namespace AustrianLawLean.GBG.Vormerkungsfolgen

open AustrianLawLean.GBG.Eintragung (Eintragungsart)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Was nach dem rechtskräftigen Erkenntnis ins Grundbuch kommt (§ 46). -/
inductive Folge46 where
  | rechtfertigungEintragen
  | vormerkungLoeschen
  deriving DecidableEq, Repr

/-- § 46 Abs 1 und 2: Was wird eingetragen? Nach rechtskräftigem Erkenntnis und auf Ansuchen des Beteiligten: gerechtfertigt die Rechtfertigung, sonst die Löschung. Ohne beides `none`.
    @key 10001941/p46/abs1
    @key 10001941/p46/abs2 -/
def folgeNachErkenntnis (rechtskraeftig aufAnsuchen gerechtfertigt : Bool) : Option Folge46 :=
  if rechtskraeftig && aufAnsuchen then
    some (if gerechtfertigt then .rechtfertigungEintragen else .vormerkungLoeschen)
  else none

/-- Warum die Vormerkung gelöscht wurde. -/
inductive Loeschungsgrund where
  | rechtAberkannt
  | nichtGerechtfertigtErklaert
  | unbedingterVerzicht
  /-- Die Rechtfertigungsklage wurde nicht in gehöriger Zeit angebracht. -/
  | fristVersaeumt
  | andererGrund
  deriving DecidableEq, Repr

/-- § 47 und § 48: Ist eine erneute Vormerkung abzuweisen? Ist das Nichtbestehen desselben Rechtes festgestellt und angemerkt
    (§ 48 Abs 2), ja, auch auf Grund einer anderen Urkunde. Sonst, auf Grund derselben Urkunde und desselben Rechtes: nach
    Aberkennung, Nichtrechtfertigung oder unbedingtem Verzicht ja, nach Fristversäumnis nein; sonst sagt das Gesetz nichts.
    @key 10001941/p47/t1
    @key 10001941/p48/abs1
    @key 10001941/p48/abs2 -/
def erneuteVormerkungAbweisen (grund : Loeschungsgrund) (dieselbeUrkunde dasselbeRecht nichtbestehenAngemerkt : Bool) : Wertung :=
  if nichtbestehenAngemerkt && dasselbeRecht then .ja
  else if !(dieselbeUrkunde && dasselbeRecht) then .offen
  else match grund with
    | .rechtAberkannt | .nichtGerechtfertigtErklaert | .unbedingterVerzicht => .ja
    | .fristVersaeumt => .nein
    | .andererGrund => .offen

/-- § 48 Abs 1: Ab welchem Tag wirkt die neue Vormerkung nach Fristversäumnis? Ab der Überreichung des neuen Gesuches; für andere Gründe `none` (nicht geregelt).
    @key 10001941/p48/abs1 -/
def wirkungsbeginnNeueVormerkung (grund : Loeschungsgrund) (neuesGesuch : Datum) : Option Datum :=
  if grund = .fristVersaeumt then some neuesGesuch else none

/-- Stand der Vormerkung des Eigentumsrechtes (§ 49). -/
inductive Vormerkungsstand where
  /-- Noch weder gerechtfertigt noch gelöscht. -/
  | schwebend
  | gerechtfertigt
  | geloescht
  deriving DecidableEq, Repr

/-- § 49 Abs 1 bis 4: Ist eine spätere Eintragung bei Vormerkung des Eigentumsrechtes (nach Abs 4 ebenso der Übertragung
    einer pfandrechtlich sichergestellten Forderung, dann statt Eigentümer der Besitzer der Forderung) von Amts wegen zu
    löschen? Bei Rechtfertigung die gegen den einverleibten Eigentümer nach dem Einlangen des Vormerkungsansuchens,
    ausgenommen was er auch bei früherer Einverleibung gelten lassen müsste (Wertung, OGH RS0112058); bei Löschung der
    Vormerkung die auf sie bezogenen (gegen den vorgemerkten Eigentümer); solange sie schwebt, keine.
    @key 10001941/p49/abs1
    @key 10001941/p49/abs2
    @key 10001941/p49/abs3
    @key 10001941/p49/abs4 -/
def loeschung49 (stand : Vormerkungsstand) (gegenVorgemerktenEigentuemer nachEinlangenDesVormerkungsansuchens : Bool)
    (auchBeiEinverleibungGeltend : Wertung) : Wertung :=
  match stand with
  | .schwebend => .nein
  | .gerechtfertigt =>
    Wertung.und (Wertung.ofBool (!gegenVorgemerktenEigentuemer && nachEinlangenDesVormerkungsansuchens))
      (Wertung.nicht auchBeiEinverleibungGeltend)
  | .geloescht => Wertung.ofBool gegenVorgemerktenEigentuemer

/-- § 50: Sind bei Rechtfertigung der vorgemerkten Löschung die inzwischen bewilligten Eintragungen zu löschen? Ja.
    @key 10001941/p50/abs1
    @key 10001941/p50/abs2 -/
def loeschung50 (gerechtfertigt inzwischenBewilligt : Bool) : Bool := gerechtfertigt && inzwischenBewilligt

/-- § 51 Abs 1: Darf die Löschung der Hypothekarforderung nur mit dem Beisatz bewilligt werden, dass sie gegenüber den
    Afterpfandrechten erst mit deren Löschung wirkt? Ja, wenn solche haften; nicht, wenn der Afterpfandgläubiger zustimmt
    oder die Schuldsumme gerichtlich hinterlegt ist (OGH RS0011467).
    @key 10001941/p51/abs1 -/
def loeschungNurMitBeisatz (afterpfandrechteHaften zustimmungOderHinterlegung : Bool) : Bool :=
  afterpfandrechteHaften && !zustimmungOderHinterlegung

/-- § 51 Abs 2: Darf auf die Forderung noch eingetragen werden, nachdem ihre Löschung einverleibt oder vorgemerkt ist? Einverleibt: nein; vorgemerkt: ja, mit der Wirkung des § 50; eine bloße Anmerkung: offen.
    @key 10001941/p51/abs2 -/
def weitereEintragungNachLoeschung : Eintragungsart → Wertung
  | .einverleibung => .nein
  | .vormerkung => .ja
  | .anmerkung => .offen

/-- § 46: Alle drei Ausgänge. -/
theorem rechtfertigung_oder_loeschung :
    folgeNachErkenntnis true true true = some .rechtfertigungEintragen ∧ folgeNachErkenntnis true true false = some .vormerkungLoeschen ∧
      folgeNachErkenntnis false true true = none ∧ folgeNachErkenntnis true false true = none := by decide

/-- § 47: Nach Aberkennung sperrt dieselbe Urkunde dasselbe Recht; die Feststellungsanmerkung nach § 48 Abs 2 sperrt dasselbe
    Recht auch mit anderer Urkunde, nicht ein anderes Recht. -/
theorem aberkannt_sperrt_dieselbe_urkunde :
    erneuteVormerkungAbweisen .rechtAberkannt true true false = .ja ∧
      erneuteVormerkungAbweisen .nichtGerechtfertigtErklaert true true false = .ja ∧
      erneuteVormerkungAbweisen .unbedingterVerzicht true true false = .ja ∧
      erneuteVormerkungAbweisen .rechtAberkannt false true false = .offen ∧
      erneuteVormerkungAbweisen .rechtAberkannt true false false = .offen ∧
      erneuteVormerkungAbweisen .andererGrund true true false = .offen ∧
      erneuteVormerkungAbweisen .fristVersaeumt false true true = .ja ∧
      erneuteVormerkungAbweisen .fristVersaeumt true false true = .offen := by decide

/-- § 48 Abs 1: Neue Vormerkung erlaubt, Rang ab dem neuen Gesuch. -/
theorem versaeumung_neuer_rang :
    erneuteVormerkungAbweisen .fristVersaeumt true true false = .nein ∧
      wirkungsbeginnNeueVormerkung .fristVersaeumt ⟨2027, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧
      wirkungsbeginnNeueVormerkung .rechtAberkannt ⟨2027, 3, 1⟩ = none := by decide

/-- § 49: Alle drei Stände der Vormerkung. -/
theorem loeschung49_nur_nach_dem_gesuch :
    loeschung49 .gerechtfertigt false true .nein = .ja ∧ loeschung49 .gerechtfertigt false false .nein = .nein ∧
      loeschung49 .gerechtfertigt true true .nein = .nein ∧ loeschung49 .gerechtfertigt false true .ja = .nein ∧
      loeschung49 .gerechtfertigt false true .offen = .offen ∧ loeschung49 .geloescht true true .offen = .ja ∧
      loeschung49 .geloescht false true .nein = .nein ∧ loeschung49 .schwebend true true .nein = .nein ∧
      loeschung49 .schwebend false true .nein = .nein := by decide

/-- § 50: Nur bei Rechtfertigung. -/
theorem loeschung50_beispiele :
    loeschung50 true true = true ∧ loeschung50 false true = false ∧ loeschung50 true false = false := by decide

/-- § 51: Mit Afterpfand Beisatz; nach einverleibter Löschung nichts mehr. -/
theorem loeschung_mit_afterpfand :
    loeschungNurMitBeisatz true false = true ∧ loeschungNurMitBeisatz false false = false ∧
      loeschungNurMitBeisatz true true = false ∧
      weitereEintragungNachLoeschung .einverleibung = .nein ∧ weitereEintragungNachLoeschung .vormerkung = .ja ∧
      weitereEintragungNachLoeschung .anmerkung = .offen := by decide

end AustrianLawLean.GBG.Vormerkungsfolgen
