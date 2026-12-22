import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GBG.Eintragung

/-!
# Pfandrecht im Grundbuch: Gegenstand, Höchstbetrag, Simultanhypothek (GBG §§ 13, 14, 15)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, Allgemeines Grundbuchsgesetz 1955 (GBG 1955, BGBl. Nr. 39/1955, Gesetzesnummer `10001941`): § 13 (`NOR12025529`), § 14 (`NOR12025530`), § 15 (`NOR12025531`).

Zitate:
* **§ 13 Abs 1 GBG:** „Das Pfandrecht kann entweder auf einen ganzen Grundbuchskörper oder bei Miteigentum auf den Anteil eines jeden Miteigentümers, dagegen nicht auf einzelne Bestandteile eines Grundbuchskörpers oder auf einen Teil des einem Miteigentümer im Grundbuche zugeschriebenen Anteiles eingetragen werden.“
* **§ 13 Abs 2 GBG:** „Die Übertragung einer Hypothekarforderung und die Erwerbung des Afterpfandrechtes ist zulässig an der ganzen Forderung sowie an einem verhältnismäßig oder ziffermäßig bestimmten Teile.“
* **§ 14 Abs 1 Satz 1 GBG:** „Das Pfandrecht kann nur für eine ziffermäßig bestimmte Geldsumme eingetragen werden.“
* **§ 14 Abs 1 Satz 2 GBG:** „Bei einer verzinslichen Forderung muß auch die Höhe der Zinsen eingetragen werden.“
* **§ 14 Abs 2 GBG:** „Sollen Forderungen, die aus einem gegebenen Kredite, aus einer übernommenen Geschäftsführung oder aus dem Titel der Gewährleistung oder des Schadenersatzes entstehen können, pfandrechtlich sichergestellt werden, so ist in der Urkunde, auf Grund derer die Eintragung vorgenommen werden soll, ein Höchstbetrag anzugeben, bis zu dem der Kredit oder die Haftung reichen soll.“
* **§ 14 Abs 3 GBG:** „Fehlt die Angabe dieses Betrages in der Urkunde, so muß er in dem Ansuchen ausgedrückt werden.“
* **§ 14 Abs 4 Satz 1 GBG:** „Hält sich im letzteren Falle der, gegen den die Eintragung erwirkt wird, dadurch beschwert, daß ein zu großer Betrag zur Eintragung angegeben wurde, so kann er innerhalb der ihm zustehenden Rekursfrist seine Verminderung verlangen.“
* **§ 14 Abs 4 Satz 2 GBG:** „Das Gericht, von dem die Eintragung bewilligt worden ist, hat darüber nach Einvernehmung der Parteien zu erkennen und den Betrag nach billigem Ermessen festzusetzen.“
* **§ 15 Abs 1 GBG:** „Das Pfandrecht kann für dieselbe Forderung ungeteilt auf zwei oder mehrere Grundbuchskörper oder Hypothekarforderungen eingetragen werden (Simultanhypothek).“
* **§ 15 Abs 2 GBG:** „Der Gläubiger ist in solchen Fällen berechtigt, die Bezahlung der ganzen Forderung aus jeder einzelnen Pfandsache zu verlangen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, Abfrage „GBG § n“, höchstens zehn Treffer je Paragraph; mehr Treffer wurden nicht gelesen). Die Rechtssätze sind zum Teil zu früheren Fassungen ergangen.

* **RS0112473** (`ECLI:AT:OGH0002:1999:RS0112473`): nicht modelliert: Zwangspfandrecht nur auf einem von mehreren Anteilen des Schuldners (§ 13 Abs 1), Einzelfall wegen eines Belastungsverbots.
* **RS0003415** (`ECLI:AT:OGH0002:1991:RS0003415`): nicht modelliert: Übertragung des Pfandrechts auf eine neue Forderung (§ 13 Abs 2).
* **RS0011276** (`ECLI:AT:OGH0002:1975:RS0011276`): nicht modelliert: Übergang der Hypothek auf den Einlöser (ABGB §§ 1358, 1422).
* **RS0004373** (`ECLI:AT:OGH0002:1989:RS0004373`): nicht modelliert: Belastungsverbot auf einzelnen Grundstücken (§ 364c ABGB).
* **RS0011317** (`ECLI:AT:OGH0002:1990:RS0011317`): nicht modelliert: Anteile von Ehegatten am Mindestanteil (WEG).
* **RS0015164** (`ECLI:AT:OGH0002:1934:RS0015164`): nicht modelliert: Abtretung einer Hypothekarforderung nur durch bücherliche Übertragung.
* **RS0015158** (`ECLI:AT:OGH0002:1953:RS0015158`): nicht modelliert: Übergang der Nebenrechte bei Zession.
* **RS0005036** (`ECLI:AT:OGH0002:1957:RS0005036`): nicht modelliert: gerichtliches Verbot auf einem Liegenschaftsteil.
* **RS0010404** (`ECLI:AT:OGH0002:1938:RS0010404`): nicht modelliert: Kredithypothek für einen Anleihetreuhänder (§ 14).
* **RS0003367** (`ECLI:AT:OGH0002:1991:RS0003367`): nicht modelliert: Übertragung einer getilgten Pfandstelle (ABGB § 469).
* **RS0033415** (`ECLI:AT:OGH0002:1985:RS0033415`): nicht modelliert: Haftung am Kreditrahmen (§ 14 Abs 2).
* **RS0012178** (`ECLI:AT:OGH0002:1970:RS0012178`): nicht modelliert: Wesen der Reallast.
* **RS0003420** (`ECLI:AT:OGH0002:1937:RS0003420`): Lesart zu § 14 Abs 1 (`pfandbetragGenuegt`): Bei der Kredit- oder
  Kautionshypothek ist ein besonderes Zinsenpfandrecht unzulässig (Wortlaut in `GBG.Nebenrang`).
* **RS0060520** (`ECLI:AT:OGH0002:1971:RS0060520`): Lesart zu § 14 Abs 2 (`hoechstbetragZulaessig`): Die Aufzählung ist erschöpfend. »Eine Höchstbetragshypothek kann nur zur Sicherung einer Geldforderung bestellt werden. Die Aufzählung der zur Sicherstellung nach § 14 Abs 2 GBG geeigneten Rechtsgründe ist nach der herrschenden Lehre und Rechtsprechung erschöpfend. Voraussetzung der Einverleibung einer Höchstbetragshypothek ist, daß die zu sichernde Forderung aus dem angegebenen Grundverhältnis überhaupt entstehen kann. Der Gläubiger kann sich zur Dartuung seiner Forderung nicht auf die Eintragung als solche berufen, sondern muß - zufolge der streng akzessorischen Natur der Höchstbetragshypothek - ihr Entstehen nachweisen; Erlöschungsgrund ist nur die Abwicklung des Grundverhältnisses.«
* **RS0107689** (`ECLI:AT:OGH0002:1997:RS0107689`): nicht modelliert: Kredithypothek bei Konkurseröffnung.
* **RS0060495** (`ECLI:AT:OGH0002:1984:RS0060495`): nicht modelliert: Höchstbetragshypothek für bestehende Forderungen aus Kredit.
* **RS0011348** (`ECLI:AT:OGH0002:1982:RS0011348`): nicht modelliert: Erlöschen der Höchstbetragshypothek.
* **RS0011289** (`ECLI:AT:OGH0002:1985:RS0011289`): nicht modelliert: Spezialität bei der Höchstbetragshypothek.
* **RS0003455** (`ECLI:AT:OGH0002:1986:RS0003455`): Lesart zu § 15 Abs 2 (`ausEinerPfandsacheVerlangbar`): »Wenn dem Gläubiger für dieselbe Forderung mehrere Sicherheiten zustehen, haftet grundsätzlich jede Sicherheit für die ganze Forderung und der Gläubiger kann frei entscheiden, welche Sicherheit er zunächst in Anspruch nimmt oder ob er etwa mehrere Sicherheiten gleichzeitig durchsetzen will.«
* **RS0142786** (`ECLI:AT:OGH0002:2026:RS0142786`): Lesart zu § 15 Abs 1 (`simultanhypothekMoeglich`, `superaedifikatDabei`): »Ein Pfandrecht für dieselbe Forderung kann nicht ungeteilt – als Simultanhypothek iSd § 15 Abs 1 GBG – (auch) an Superädifikaten als (weitere) Pfandobjekte eingetragen werden.«
* **RS0003469** (`ECLI:AT:OGH0002:1988:RS0003469`): nicht modelliert: Verhältnis zum Nachhypothekar.
* **RS0134338** (`ECLI:AT:OGH0002:2023:RS0134338`): nicht modelliert: Aufteilung einer Simultanhypothek.
* **RS0003457** (`ECLI:AT:OGH0002:1969:RS0003457`): nicht modelliert: Verzicht des Simultanpfandgläubigers.
* **RS0003647** (`ECLI:AT:OGH0002:1979:RS0003647`): nicht modelliert: Rückgriff bei überproportionaler Heranziehung.
* **RS0087235** (`ECLI:AT:OGH0002:1995:RS0087235`): nicht modelliert: Eingriff in die Haftung Mitverpflichteter.
* **RS0003559** (`ECLI:AT:OGH0002:1979:RS0003559`): nicht modelliert: Rückgriff unter Eigentümern simultan haftender Sachen.
* **RS0026771** (`ECLI:AT:OGH0002:1978:RS0026771`): nicht modelliert: Rechtsmittelbegriff.
* **RS0085133** (`ECLI:AT:OGH0002:1995:RS0085133`): nicht modelliert: Verzicht oder Geltendmachung bei mehreren Liegenschaften.
* **RS0003169** (`ECLI:AT:OGH0002:1977:RS0003169`): Zu § 14 Abs 1 (veränderlicher Zinsfuß; nicht modelliert): »Die bücherliche Eintragung eines beweglichen Zinsfusses ist unzulässig. Wurde aber in der Eintragung zugrundeliegenden Urkunde ein bestimmter Zinsfuß vereinbart und gleichzeitig dessen materiellrechtlich wirksame Abänderung vorgesehen, so handelt es sich um einen "veränderlichen" Zinsfuß mit Eintragung eines Höchstbetrages, dessen Eintragung als zulässig anzusehen ist.«

**VwGH und VfGH** (Rechtssätze, „GBG § n“, abgefragt am 22. Dezember 2026):

* VwGH (`ECLI:AT:VWGH:1988:1987150104.X03`): Zu § 14, nur zitiert: Für Inhalt und Umfang auch der Höchstbetragshypothek ist die Eintragung samt Urkunde maßgebend.
* VwGH (`ECLI:AT:VWGH:2008:2007160228.X02`): Lesart zu § 15 Abs 1 (`simultanhypothekMoeglich`): Verschiedene Miteigentumsanteile derselben Liegenschaft ergeben keine Simultanhypothek.
* Nicht modelliert (Gebühren-, Agrar-, Bau-, Wasser-, Straßen-, Verfahrensrecht oder ohne Aussage zu den gerechneten Fragen): VwGH `ECLI:AT:VWGH:2024:RA2023160115.L03`, VwGH `ECLI:AT:VWGH:2015:2013160177.X02`, VwGH `ECLI:AT:VWGH:2008:2007160228.X01`, VwGH `ECLI:AT:VWGH:2005:2004160140.X03`, VwGH `ECLI:AT:VWGH:2004:2003160469.X01`, VwGH `ECLI:AT:VWGH:1993:1990160204.X01`, VwGH `ECLI:AT:VWGH:1993:1990160204.X02`, VwGH `ECLI:AT:VWGH:1993:1990160204.X03`, VwGH `ECLI:AT:VWGH:1991:1990130232.X02`, VwGH `ECLI:AT:VWGH:1991:1990160186.X01`, VwGH `ECLI:AT:VWGH:2004:2003160469.X02`, VwGH `ECLI:AT:VWGH:2000:2000160352.X01`, VwGH `ECLI:AT:VWGH:2000:2000160352.X02`, VwGH `ECLI:AT:VWGH:2000:2000160352.X03`, VwGH `ECLI:AT:VWGH:2000:2000160636.X01`, VwGH `ECLI:AT:VWGH:2000:2000160636.X02`, VwGH `ECLI:AT:VWGH:2000:1997160288.X03`.

## Spannungen

Keine dokumentierte Abweichung zwischen Wortlaut und Rechtsprechung in den gerechneten Fragen.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 13 Abs 2 nennt, woran eine Übertragung zulässig ist, sagt aber nicht ‚nur‘; andere Teile sind als nicht geregelt
  geführt.

## Befunde

* **Kein Pfandrecht auf einem Bestandteil (`pfandrecht_nicht_auf_bestandteil`):** Auch nicht auf einem Teil eines
  Miteigentumsanteils.
* **Höchstbetrag nur in den vier Fällen (`hoechstbetrag_nur_fuer_vier_faelle`).**
* **Höchstbetrag aus der Urkunde geht vor (`urkunde_vor_ansuchen`):** Das Ansuchen zählt erst, wenn die Urkunde
  keinen nennt (§ 14 Abs 3).

## Annahmen

* Beträge sind in Cent.
* ‚Zwei oder mehrere‘ (§ 15 Abs 1): gezählt werden Grundbuchskörper oder Hypothekarforderungen, nicht Miteigentumsanteile
  derselben Liegenschaft (VwGH, siehe oben); mit nur einer Pfandsache keine Simultanhypothek.

## Mutationstest

Nach den Review-Befunden mit `tools/mutiere.py -j 1`, nur die geänderten Definitionen (`pfandbetragGenuegt`): 7 Mutanten, alle gültig und getötet.

## Nicht modelliert

Die Festsetzung des Betrags durch das Gericht nach billigem Ermessen (§ 14 Abs 4 Satz 2), der veränderliche Zinsfuß
(RS0003169, siehe unten), die Haupt- und Nebeneinlagen der Simultanhypothek (§§ 105 ff, Paket 3), die Verteilung
bei der Zwangsversteigerung (`EO`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14, 15 GBG, OGH RS0060520, RS0003455, RS0142786 | `pfandrecht_nicht_auf_bestandteil`, `hoechstbetrag_nur_fuer_vier_faelle`, `urkunde_vor_ansuchen`

namespace AustrianLawLean.GBG.Hypothek

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Woran ein Pfandrecht eingetragen werden soll (§ 13 Abs 1). -/
inductive Pfandgegenstand where
  /-- Ein ganzer Grundbuchskörper. -/
  | ganzerKoerper
  /-- Der Anteil eines Miteigentümers. -/
  | miteigentumsanteil
  /-- Ein einzelner Bestandteil eines Grundbuchskörpers. -/
  | bestandteil
  /-- Ein Teil des einem Miteigentümer zugeschriebenen Anteils. -/
  | teilEinesAnteils
  deriving DecidableEq, Repr

/-- § 13 Abs 1: Lässt das Gesetz das Pfandrecht an diesem Gegenstand zu? Zur Ausnahme beim Zwangspfandrecht siehe die Rechtsprechung oben (nicht modelliert).
    @key 10001941/p13/abs1 -/
def pfandGegenstandZulaessig : Pfandgegenstand → Bool
  | .ganzerKoerper | .miteigentumsanteil => true
  | .bestandteil | .teilEinesAnteils => false

/-- Wie ein Teil einer Forderung bestimmt ist (§ 13 Abs 2). -/
inductive Teilbestimmung where
  | ganzeForderung
  | verhaeltnismaessig
  | ziffermaessig
  /-- Nicht bestimmt. -/
  | unbestimmt
  deriving DecidableEq, Repr

/-- § 13 Abs 2: Ist Übertragung oder Afterpfandrecht an diesem Teil zulässig? An der ganzen Forderung und einem verhältnismäßig oder ziffermäßig bestimmten Teil: ja; über andere sagt Abs 2 nichts.
    @key 10001941/p13/abs2 -/
def teilUebertragbar : Teilbestimmung → Wertung
  | .ganzeForderung | .verhaeltnismaessig | .ziffermaessig => .ja
  | .unbestimmt => .offen

/-- § 14 Abs 1: Genügen die Angaben zum Pfandbetrag? Eine ziffermäßig bestimmte Summe, bei verzinslicher Forderung auch die
    Höhe der Zinsen; bei der Höchstbetragshypothek (§ 14 Abs 2) ohne eigenes Zinsenpfandrecht, die Zinsen liegen im
    Höchstbetrag (OGH RS0003420).
    @key 10001941/p14/abs1/satz1
    @key 10001941/p14/abs1/satz2 -/
def pfandbetragGenuegt (summeZiffermaessig verzinslich zinsenEingetragen hoechstbetrag : Bool) : Bool :=
  summeZiffermaessig && (!verzinslich || zinsenEingetragen || hoechstbetrag)

/-- Woraus die zu sichernde Forderung entstehen kann (§ 14 Abs 2). -/
inductive Grundverhaeltnis where
  | kredit
  | geschaeftsfuehrung
  | gewaehrleistung
  | schadenersatz
  | andere
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Ist für dieses Verhältnis eine Höchstbetragshypothek vorgesehen? Die Aufzählung ist erschöpfend (OGH RS0060520).
    @key 10001941/p14/abs2 -/
def hoechstbetragZulaessig : Grundverhaeltnis → Bool
  | .andere => false
  | _ => true

/-- § 14 Abs 2 und 3: Welcher Höchstbetrag (Cent) wird eingetragen? Der in der Urkunde angegebene; fehlt er dort, der im Ansuchen. `none`: für dieses Verhältnis keine Höchstbetragshypothek oder kein Betrag angegeben.
    @key 10001941/p14/abs2
    @key 10001941/p14/abs3 -/
def hoechstbetragEintragung (g : Grundverhaeltnis) (inUrkunde imAnsuchen : Option Nat) : Option Nat :=
  if hoechstbetragZulaessig g then inUrkunde <|> imAnsuchen else none

/-- § 14 Abs 4 Satz 1: Kann die Verminderung verlangt werden? Nur beim im Ansuchen angegebenen Betrag: wer sich durch einen zu großen Betrag beschwert hält, innerhalb der Rekursfrist. Wurde der Betrag in der Urkunde angegeben, sagt Abs 4 nichts.
    @key 10001941/p14/abs4/satz1
    @nicht-modelliert 10001941/p14/abs4/satz2: Festsetzung des Betrags durch das Gericht nach billigem Ermessen. -/
def verminderungVerlangbar (betragAusAnsuchen haeltSichBeschwert innerhalbRekursfrist : Bool) : Wertung :=
  if betragAusAnsuchen then Wertung.ofBool (haeltSichBeschwert && innerhalbRekursfrist) else .offen

/-- § 15 Abs 1: Kann dieselbe Forderung ungeteilt auf den Pfandsachen eingetragen werden? Mindestens zwei Grundbuchskörper oder Hypothekarforderungen (Anteile derselben Liegenschaft zählen nicht, VwGH 2007/16/0228); an Superädifikaten nicht (OGH RS0142786).
    @key 10001941/p15/abs1 -/
def simultanhypothekMoeglich (anzahlPfandsachen : Nat) (superaedifikatDabei : Bool) : Bool :=
  decide (2 ≤ anzahlPfandsachen) && !superaedifikatDabei

/-- § 15 Abs 2: Darf der Gläubiger diesen Betrag (Cent) aus einer einzelnen Pfandsache verlangen? Bis zur Höhe der ganzen offenen Forderung, ohne Aufteilung auf die Pfandsachen.
    @key 10001941/p15/abs2 -/
def ausEinerPfandsacheVerlangbar (offeneForderung verlangt : Nat) : Bool :=
  decide (verlangt ≤ offeneForderung)

/-- § 13 Abs 1: Bestandteile und Teile eines Anteils sind ausgeschlossen. -/
theorem pfandrecht_nicht_auf_bestandteil :
    pfandGegenstandZulaessig .bestandteil = false ∧ pfandGegenstandZulaessig .teilEinesAnteils = false ∧
      pfandGegenstandZulaessig .ganzerKoerper = true ∧ pfandGegenstandZulaessig .miteigentumsanteil = true := by decide

/-- § 13 Abs 2: Ganze Forderung und bestimmter Teil. -/
theorem teil_uebertragung_beispiele :
    teilUebertragbar .ganzeForderung = .ja ∧ teilUebertragbar .verhaeltnismaessig = .ja ∧
      teilUebertragbar .ziffermaessig = .ja ∧ teilUebertragbar .unbestimmt = .offen := by decide

/-- § 14 Abs 1: Ohne Summe nie; bei Zinsen nur mit eingetragener Höhe, außer beim Höchstbetrag. -/
theorem pfandbetrag_beispiele :
    pfandbetragGenuegt false false false false = false ∧ pfandbetragGenuegt true false false false = true ∧
      pfandbetragGenuegt true true false false = false ∧ pfandbetragGenuegt true true true false = true ∧
      pfandbetragGenuegt true true false true = true ∧ pfandbetragGenuegt false true false true = false := by decide

/-- § 14 Abs 2: Die vier Fälle und sonst keiner. -/
theorem hoechstbetrag_nur_fuer_vier_faelle :
    hoechstbetragZulaessig .kredit = true ∧ hoechstbetragZulaessig .geschaeftsfuehrung = true ∧
      hoechstbetragZulaessig .gewaehrleistung = true ∧ hoechstbetragZulaessig .schadenersatz = true ∧
      hoechstbetragZulaessig .andere = false ∧ hoechstbetragEintragung .andere (some 1) (some 2) = none := by decide

/-- § 14 Abs 3: Der Betrag der Urkunde geht vor, sonst der des Ansuchens. -/
theorem urkunde_vor_ansuchen :
    hoechstbetragEintragung .kredit (some 10000000) (some 20000000) = some 10000000 ∧
      hoechstbetragEintragung .kredit none (some 20000000) = some 20000000 ∧
      hoechstbetragEintragung .kredit none none = none := by decide

/-- § 14 Abs 4: Verminderung nur beim Betrag des Ansuchens und innerhalb der Frist. -/
theorem verminderung_beispiele :
    verminderungVerlangbar true true true = .ja ∧ verminderungVerlangbar true true false = .nein ∧
      verminderungVerlangbar true false true = .nein ∧ verminderungVerlangbar false true true = .offen := by decide

/-- § 15 Abs 1: Ab zwei Pfandsachen, nicht mit Superädifikat. -/
theorem simultanhypothek_beispiele :
    simultanhypothekMoeglich 1 false = false ∧ simultanhypothekMoeglich 2 false = true ∧
      simultanhypothekMoeglich 3 true = false := by decide

/-- § 15 Abs 2 an der Grenze: die ganze offene Forderung, kein Cent mehr. -/
theorem ganze_forderung_aus_jeder_sache :
    ausEinerPfandsacheVerlangbar 100000 100000 = true ∧ ausEinerPfandsacheVerlangbar 100000 100001 = false := by decide

end AustrianLawLean.GBG.Hypothek
