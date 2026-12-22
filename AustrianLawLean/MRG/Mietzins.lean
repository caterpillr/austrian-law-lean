import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Wertsicherung
import AustrianLawLean.RichtWG.Richtwert

/-!
# Hauptmietzins: Richtwert, Kategorie, Befristungsabschlag (§§ 15a, 16 MRG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. MRG § 16 (`NOR40273694`, geltend seit 1. Jänner
2026, 5. MILG, BGBl. I Nr. 114/2025), § 15a (`NOR40268862`, geltend seit 19. März 2025). Gesetzesnummer
10002531. Die Richtwerte stehen im Modul `RichtWG.Richtwert`.

Zitate:
* **§ 16 Abs 1 MRG (Auszug):** „Vereinbarungen zwischen dem Vermieter und dem Mieter über die Höhe des
  Hauptmietzinses für einen in Hauptmiete gemieteten Mietgegenstand sind ohne die Beschränkungen der Abs.
  2 bis 5 bis zu dem für den Mietgegenstand im Zeitpunkt des Abschlusses des Mietvertrages nach Größe,
  Art, Beschaffenheit, Lage, Ausstattungs- und Erhaltungszustand angemessenen Betrag zulässig, wenn 1.
  der Mietgegenstand nicht zu Wohnzwecken dient; […] 2. der Mietgegenstand in einem Gebäude gelegen ist,
  das auf Grund einer nach dem 8. Mai 1945 erteilten Baubewilligung neu errichtet worden ist, oder der
  Mietgegenstand auf Grund einer nach dem 8. Mai 1945 erteilten Baubewilligung durch Um-, Auf-, Ein- oder
  Zubau neu geschaffen worden ist; 3. der Mietgegenstand in einem Gebäude gelegen ist, an dessen
  Erhaltung aus Gründen des Denkmalschutzes öffentliches Interesse besteht, sofern der Vermieter
  unbeschadet der Gewährung öffentlicher Mittel zu dessen Erhaltung nach dem 8. Mai 1945 erhebliche
  Eigenmittel aufgewendet hat; 4. der Mietgegenstand eine Wohnung der Ausstattungskategorie A oder B ist
  und seine Nutzfläche 130 m 2 übersteigt, sofern der Vermieter eine solche Wohnung innerhalb von sechs
  Monaten nach der Räumung durch den früheren Mieter oder Inhaber an einen nicht zum Eintritt in die
  Mietrechte des früheren Mieters Berechtigten vermietet; […] 5. ein unbefristetes Mietverhältnis
  vorliegt, seit Übergabe des Mietgegenstandes mehr als ein Jahr verstrichen ist und die Vereinbarung
  über die Höhe des Hauptmietzinses in Schriftform getroffen wird.“
* **§ 16 Abs 2 Satz 1 MRG:** „Liegen die Voraussetzungen des Abs. 1 nicht vor, so darf der zwischen dem
  Vermieter und dem Mieter für eine gemietete Wohnung der Ausstattungskategorien A, B oder C vereinbarte
  Hauptmietzins je Quadratmeter der Nutzfläche und Monat den angemessenen Betrag nicht übersteigen, der
  ausgehend vom Richtwert (§ 1 RichtWG) unter Berücksichtigung allfälliger Zuschläge und Abstriche zu
  berechnen ist.“
* **§ 16 Abs 3 MRG:** „Für werterhöhende oder wertvermindernde Abweichungen gemäß Abs. 2 Z 3 sind je
  Quadratmeter der Nutzfläche und Monat Zuschläge oder Abstriche bis zur Höhe von 0,33 vH der Differenz
  zwischen dem der Richtwertermittlung zugrunde gelegten Grundkostenanteil (§ 3 Abs. 2 und 5 und § 6
  RichtWG) und den der Lage des Hauses entsprechenden Grundkostenanteilen je Quadratmeter der Nutzfläche
  zulässig, die unter Berücksichtigung der nach der Bauordnung zulässigen Bebaubarkeit für die
  Anschaffung von bebauten Liegenschaften, die überwiegend Wohnzwecken dienen, in dieser Lage
  (Wohnumgebung) üblicherweise aufgewendet werden.“
* **§ 16 Abs 4 MRG:** „Ein Zuschlag nach Abs. 3 ist nur dann zulässig, wenn die Liegenschaft, auf der
  sich die Wohnung befindet, eine Lage aufweist, die besser ist als die durchschnittliche Lage (§ 2 Abs.
  3 RichtWG), und wenn die für den Lagezuschlag maßgebenden Umstände dem Mieter in Schriftform bis
  spätestens bei Zustandekommen des Mietvertrages ausdrücklich bekanntgegeben worden sind.“
* **§ 16 Abs 5 Satz 1 MRG:** „Liegen die Voraussetzungen des Abs. 1 nicht vor, so darf der für eine
  Wohnung der Ausstattungskategorie D vereinbarte Hauptmietzins je Quadratmeter der Nutzfläche und Monat
  0,66 Euro (Anm. 1) nicht übersteigen; befindet sich diese Wohnung jedoch in brauchbarem Zustand, so darf
  ein Hauptmietzins bis zu einem Betrag von 1,32 Euro (Anm. 2) je Quadratmeter der Nutzfläche und Monat
  vereinbart werden.“
* **§ 16 Abs 7 MRG:** „Der nach Abs. 1 bis 6 höchstzulässige Hauptmietzins vermindert sich im Fall eines
  befristeten Hauptmietvertrags (§ 29 Abs. 1 Z 3) um 25 vH. Wird der befristete Hauptmietvertrag in einen
  Mietvertrag auf unbestimmte Zeit umgewandelt, so gilt die Verminderung des nach Abs. 1 bis 6
  höchstzulässigen Hauptmietzinses ab dem Zeitpunkt der Umwandlung nicht mehr, sofern sie im
  Hauptmietvertrag ziffernmäßig durch Gegenüberstellung des für ein unbefristetes Mietverhältnis
  zulässigen und des tatsächlich vereinbarten Hauptmietzinses schriftlich ausgewiesen wurde.“
* **§ 16 Abs 8 MRG:** „Mietzinsvereinbarungen sind insoweit unwirksam, als der vereinbarte
  Hauptmietzins den nach Abs. 1 bis 7 zulässigen Höchstbetrag überschreitet. Die Unwirksamkeit ist binnen
  drei Jahren gerichtlich (bei der Gemeinde, § 39) geltend zu machen. Bei befristeten Hauptmietverhältnissen
  (§ 29 Abs. 1 Z 3) endet diese Frist frühestens sechs Monate nach Auflösung des Mietverhältnisses oder
  nach seiner Umwandlung in ein unbefristetes Mietverhältnis; die Verjährungsfrist beträgt in diesem Fall
  zehn Jahre.“
* **§ 16 Abs 10 MRG:** „Die Beschränkungen der Abs. 2 bis 7 gelten nicht für Vereinbarungen über die
  zeitlich begrenzte Erhöhung des Hauptmietzinses zur Deckung der Kosten der Erhaltung und von nützlichen
  Verbesserungen im Sinn der §§ 3 und 4 sowie zur Deckung der Kosten von geförderten Sanierungsmaßnahmen.
  Solche Vereinbarungen sind nur in Schriftform und frühestens ein halbes Jahr nach Abschluß des
  Mietvertrags zulässig; das Ausmaß der Erhöhung und der Erhöhungszeitraum sind ausdrücklich zu
  vereinbaren. Bei befristeten Mietverträgen sind solche Vereinbarungen überdies nur zulässig, sofern der
  Erhöhungszeitraum vor dem Ablauf des Mietverhältnisses endet.“
* **§ 15a Abs 1 MRG:** „Eine Wohnung hat die Ausstattungskategorie 1. A, wenn sie in brauchbarem Zustand
  ist, ihre Nutzfläche mindestens 30 m 2 beträgt, die Wohnung zumindest aus Zimmer, Küche (Kochnische),
  Vorraum, Klosett und einer dem zeitgemäßen Standard entsprechenden Badegelegenheit (Baderaum oder
  Badenische) besteht und über eine gemeinsame Wärmeversorgungsanlage oder eine Etagenheizung oder eine
  gleichwertige stationäre Heizung und über eine Warmwasseraufbereitung verfügt; 2. B, wenn sie in
  brauchbarem Zustand ist, zumindest aus Zimmer, Küche (Kochnische), Vorraum, Klosett und einer dem
  zeitgemäßen Standard entsprechenden Badegelegenheit (Baderaum oder Badenische) besteht; 3. C, wenn sie
  in brauchbarem Zustand ist und zumindest über eine Wasserentnahmestelle und ein Klosett im Inneren
  verfügt; 4. D, wenn sie entweder über keine Wasserentnahmestelle oder über kein Klosett im Inneren
  verfügt oder wenn bei ihr eine dieser beiden Einrichtungen nicht brauchbar ist.“

## Rechtsprechung

Abgefragt: `ris.py judikatur "MRG §16"` und `"MRG §16 Abs8"` (Justiz).
* **OGH RS0117881** (`ECLI:AT:OGH0002:2003:RS0117881`): »Mit der in § 16 Abs 2 MRG geforderten
  Orientierung an der allgemeinen Verkehrsauffassung und Erfahrung des täglichen Lebens ist es
  unvereinbar, alle (auch die winzigsten) Ausstattungsdetails gesondert zu bewerten und die so
  gewonnenen Zuschläge einfach zusammenzuzählen.« Geboten ist eine Gesamtschau; die Auflistung ist
  Kontrollinstrument. Das Modell addiert die Zu- und Abschläge, die ihm als Parameter übergeben werden;
  welche Beträge das Gericht im Einzelfall ansetzt, ist Ermessen.
* **OGH RS0083814** (`ECLI:AT:OGH0002:1996:RS0083814`): Die Anordnung, dass die Unwirksamkeit einer
  Mietzinsvereinbarung binnen drei Jahren geltend zu machen ist, ist nichts anderes als eine Sanierung
  teilnichtiger, das erlaubte Zinsausmaß überschreitender Mietzinsvereinbarungen durch Fristablauf.
* **OGH RS0112180** (`ECLI:AT:OGH0002:1999:RS0112180`): Auf die Geltung der Frist des § 16 Abs 8 MRG kann
  nicht im voraus verzichtet werden.
* **OGH RS0134477** (`ECLI:AT:OGH0002:2023:RS0134477`): Bei einem unwirksam befristeten Mietverhältnis
  (§ 29 Abs 3 lit a MRG) genügt der Zugang einer einseitigen Erklärung des Vermieters, ein unbefristetes
  Mietverhältnis anzuerkennen, um die Fristen des § 16 Abs 8 Satz 2 und 3 MRG auszulösen.
* **OGH RS0124342** (`ECLI:AT:OGH0002:2008:RS0124342`, 7Ob181/08f; zuletzt 5Ob106/26p vom 22. 10. 2026,
  `ECLI:AT:OGH0002:2026:0050OB00106.26P.1022.000`, zu Abs 1 Z 5): »Zur Erfüllung des Formerfordernisses der
  Schriftlichkeit (das wohl in erster Linie dem Übereilungsschutz des Mieters, aber auch der Beweissicherung
  dient) ist die Unterschrift beider Vertragsteile auf der Vertragsurkunde (oder die Unterfertigung der
  Vertragsurkunde nur durch eine Partei mit schriftlicher Zustimmungserklärung der anderen) notwendig. Eine
  bloß konkludente Zustimmung des anderen Vertragspartners zu einer nur von einer Partei (hier: vom Mieter)
  unterfertigten Mietzinserhöhungsvereinbarung genügt daher nicht.« Dazu 5Ob106/26p (Rz 13 und 17): „Eine –
  entgegen § 16 Abs 1 Z 5 MRG – bloß mündlich und nicht schriftlich abgeschlossene Mietzinsvereinbarung ist
  unwirksam“, und „Schon der Schutzzweck der Formvorschrift verlangt, dass die Höhe des Hauptmietzines aus
  dem Wortlaut der Urkunde selbst hervorgeht und nicht erst durch Zuhilfenahme der Auslegungsregeln der
  §§ 914 f ABGB oder der Vorschrift des § 863 ABGB erforscht werden muss“. Das Modell kennt die Schriftform
  der Z 5 nur als Parameter `spaetereSchriftlicheVereinbarung`; er ist nur dann `true`, wenn beide
  Vertragsteile die Urkunde unterfertigt haben (oder eine Partei sie unterfertigt hat und die andere
  schriftlich zugestimmt hat, so der Rechtssatz) und der Hauptmietzins aus ihr selbst hervorgeht
  (**Anwendung** der beiden Zitate auf den Parameter; eine einfache E-Mail genügt nach dem Beisatz T10 zu
  RS0068994 nicht).

## Befunde

* **Befristung senkt den Höchstzins um ein Viertel:** Der höchstzulässige Hauptmietzins eines befristeten
  Vertrags beträgt 75 vH (`befristung_75_prozent`) und ist nie höher als der des unbefristeten
  (`befristeter_hoechstzins_nie_hoeher`). Nach Umwandlung in einen unbefristeten Vertrag entfällt der
  Abschlag nur, wenn der Vertrag ihn ziffernmäßig ausgewiesen hat (`abschlag_entfaellt_nur_bei_ausweisung`).
* **Die Frist, einen zu hohen Mietzins geltend zu machen, ist bei Befristung länger:** Beim unbefristeten
  Vertrag drei Jahre, beim befristeten mindestens bis sechs Monate nach Ende (oder Umwandlung); die
  Verjährung beträgt dann zehn Jahre (`ueberpruefung_befristet_nie_kuerzer`, `verjaehrung_befristet`).
* **Ein Lagezuschlag braucht die Schriftform:** Ohne schriftliche Bekanntgabe der maßgebenden Umstände
  bis zum Vertragsabschluss und ohne bessere als durchschnittliche Lage ist er null, und auch mit ihr nie
  höher als 0,33 vH der Grundkostendifferenz (`lagezuschlag_ohne_voraussetzung_null`,
  `lagezuschlag_nie_ueber_grenze`).
* **Ein höherer Richtwert ergibt nie einen niedrigeren Höchstzins:** bei gleichen Zu- und Abschlägen,
  gleicher Fläche und gleicher Befristung (`hoechstzins_monoton_im_richtwert`).
* **Fehlt Wasser oder Klosett im Inneren, ist es Kategorie D, nicht A oder B (`beispiel_kategorien`):**
  Eine Wohnung ohne brauchbare Wasserentnahmestelle oder Klosett im Inneren (etwa Gang-WC) hat nie die
  Kategorie A, B oder C. Eine nicht brauchbare Wohnung, die kein Fall der Z 4 ist, hat keine Kategorie und
  die Obergrenze `nichtEinstufbar`, nicht „angemessen“ (`beispiel_nicht_einstufbar`).
* **Jede Mehrzahlung ist zurückzufordern, aber nur der Teil über dem Höchstzins:**
  `mehrzahlung_gdw_ueber_hoechstzins`.

## Nicht modelliert

* Die Höhe der Zu- und Abschläge im Einzelfall (Abs 2 Z 1 bis 5: Gesamtschau, Ermessen, Parameter) und
  die Grundkostendifferenz des Abs 3 (Parameter). Die Rundung von 0,33 vH und der Fläche mal Betrag auf
  ganze Cent (Abrundung) ist Annahme des Modells.
* „Angemessener Betrag“ im Fall des Abs 1 (unbestimmt, deshalb `Obergrenze.angemessenerBetrag` ohne
  Zahl) und die Voraussetzungen der Z 1 bis 5 im Einzelnen (Parameter).
* Der Beginn der Dreijahresfrist des Abs 8 (im Wortlaut nicht geregelt; Parameter
  `monateSeitVereinbarung`), die Verjährung des Rückforderungsanspruchs im Einzelnen und die
  gesetzlichen Zinsen (§ 27 Abs 3 MRG).
* Die Aufwiegungsregel und die Anzeigepflicht bei Unbrauchbarkeit (§ 15a Abs 2), Kategoriebeträge nach
  § 15a Abs 3 nach dem 31. März 2027 (Valorisierung durch Statistik Österreich; im RIS stehen die
  Beträge bis 1. Juli 2023, `kategoriebetragAb2026` folgt der Verlautbarung).
* Bestandverträge vor 1994 (Übergangsrecht), Kategorie A–C im Vollanwendungsbereich vor dem 1. März
  1994 und die Erhöhungen nach §§ 18 ff MRG.
* Der Fall unwirksam befristeter Verträge (§ 29 Abs 3 lit a MRG, `MRG.Mietvertrag`): Dann gilt der Vertrag
  als unbefristet; der Abschlag nach Abs 7 ist im Modell Parameter `befristet`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15a, 16 MRG (Richtwert, Kategorie, Lagezuschlag, Befristungsabschlag, Frist), OGH RS0117881, RS0083814 | `befristung_75_prozent`, `befristeter_hoechstzins_nie_hoeher`, `hoechstzins_monoton_im_richtwert`, `lagezuschlag_nie_ueber_grenze`, `ueberpruefung_befristet_nie_kuerzer`, `beispiel_nicht_einstufbar`

namespace AustrianLawLean.MRG.Mietzins

open RichtWG.Richtwert MRG.Wertsicherung

/-- Ausstattungskategorie einer Wohnung (§ 15a Abs 1 MRG). -/
inductive Kategorie
  | a | b | c | d
  deriving DecidableEq, Repr

/-- Die Ausstattung zum Zeitpunkt des Vertragsabschlusses (§ 15a Abs 1 und 2 MRG). Unbrauchbarkeit zählt
    nur nach Anzeige und unterbliebener Behebung (§ 15a Abs 2 Satz 3, hier schon eingerechnet). -/
structure Ausstattung where
  /-- In brauchbarem Zustand. -/
  brauchbar : Bool := true
  /-- Nutzfläche in ganzen Quadratmetern. -/
  nutzflaecheM2 : Nat
  /-- Zimmer, Küche (Kochnische), Vorraum, Klosett und zeitgemäße Badegelegenheit. -/
  standardRaeume : Bool := true
  /-- Gemeinsame Wärmeversorgung, Etagenheizung oder gleichwertige stationäre Heizung. -/
  heizung : Bool := true
  /-- Warmwasseraufbereitung. -/
  warmwasser : Bool := true
  /-- Wasserentnahmestelle im Inneren. -/
  wasserImInneren : Bool := true
  /-- Klosett im Inneren. -/
  wcImInneren : Bool := true
  /-- Wasserentnahmestelle und Klosett im Inneren sind brauchbar. -/
  wasserWcBrauchbar : Bool := true
  deriving DecidableEq, Repr

/-- § 15a Abs 1 MRG: Ausstattungskategorie, `none` wenn kein Fall der Z 1 bis 4 zutrifft (etwa
    nicht brauchbar, aber Wasser und Klosett vorhanden und brauchbar; der Wortlaut regelt es nicht).
    Fehlt die Wasserentnahmestelle oder das Klosett im Inneren oder ist eine der beiden Einrichtungen
    nicht brauchbar, ist es Kategorie D (Z 4) und nicht A, B oder C: Alle drei setzen Klosett (A, B)
    beziehungsweise Wasser und Klosett im Inneren (C) voraus. Die Aufwiegungsregel des Abs 2 Satz 2
    (ein fehlendes Merkmal wird durch Merkmale einer höheren Kategorie aufgewogen) ist nicht modelliert. -/
def kategorie (a : Ausstattung) : Option Kategorie :=
  if !a.wasserImInneren || !a.wcImInneren || !a.wasserWcBrauchbar then some .d
  else if a.brauchbar && 30 ≤ a.nutzflaecheM2 && a.standardRaeume && a.heizung && a.warmwasser then some .a
  else if a.brauchbar && a.standardRaeume then some .b
  else if a.brauchbar then some .c
  else none

/-- § 15a Abs 3 MRG, Anmerkungen 1 bis 4: Kategoriebeträge in Cent je Quadratmeter Nutzfläche und Monat
    ab 1. Juli 2023 (A 4,47 Euro, B 3,35 Euro, C 2,23 Euro, D 1,12 Euro). Früherer Stand, bis 31. März 2026;
    seither `kategoriebetragAb2026`. -/
def kategoriebetragAb2023 : Kategorie → Nat
  | .a => 447
  | .b => 335
  | .c => 223
  | .d => 112

/-- § 15a Abs 3 MRG: Kategoriebeträge ab 1. April 2026 (A 4,51 Euro, B 3,38 Euro, C 2,25 Euro, D 1,13 Euro) nach der
    Verlautbarung der Statistik Austria ‚Valorisierung nach dem Richtwertgesetz und dem Mietrechtsgesetz‘,
    https://www.statistik.at/fileadmin/pages/2114/VOe_Richtwerte_Kategoriemieten_20260401.pdf, abgerufen am 22. Dezember 2026. Nächste Änderung frühestens am 1. April 2027 (§ 16 Abs 6). -/
def kategoriebetragAb2026 : Kategorie → Nat
  | .a => 451
  | .b => 338
  | .c => 225
  | .d => 113

/-- Jeder Kategoriebetrag ab 1. April 2026 ist der von 2023, um ein Prozent erhöht und auf ganze Cent gerundet. -/
theorem kategoriebetrag_ab2026_valorisiert (k : Kategorie) :
    kategoriebetragAb2026 k = Wertsicherung.valorisiere (kategoriebetragAb2023 k) 100 := by
  cases k <;> decide

/-- Die Fälle des § 16 Abs 1, in denen die Mietzinsbildung frei bis zum angemessenen Betrag ist. -/
structure Abs1Lage where
  /-- Z 1: Der Mietgegenstand dient nicht zu Wohnzwecken. -/
  nichtWohnzweck : Bool := false
  /-- Z 2: Neubau oder neu geschaffen aufgrund einer Baubewilligung nach dem 8. Mai 1945. -/
  neubauNach1945 : Bool := false
  /-- Z 3: Denkmalschutz mit erheblichen Eigenmitteln nach dem 8. Mai 1945. -/
  denkmalMitEigenmitteln : Bool := false
  /-- Z 4: Nach der Räumung innerhalb von sechs Monaten an einen nicht Eintrittsberechtigten vermietet. -/
  neuvermietet6Monate : Bool := false
  /-- Z 5: Unbefristet, seit Übergabe über ein Jahr, Mietzinsvereinbarung in Schriftform. Schriftform heißt
      nach OGH RS0124342 und 5Ob106/26p: Unterschrift beider Vertragsteile auf der Urkunde (oder einer Partei
      mit schriftlicher Zustimmung der anderen), aus der die Höhe des Hauptmietzinses selbst hervorgeht (siehe
      Kopf, Rechtsprechung). Fehlt sie, greift Z 5 nicht; ob die Vereinbarung dann ganz unwirksam ist, sagt
      5Ob106/26p für die bloß mündliche (Rz 13), dann gelten die Grenzen der Abs 2 bis 5. -/
  spaetereSchriftlicheVereinbarung : Bool := false
  deriving DecidableEq, Repr

/-- § 16 Abs 1 MRG: Liegt einer der Fälle Z 1 bis 5 vor? Z 4 verlangt eine Wohnung der Kategorie A oder B
    mit mehr als 130 m² Nutzfläche. -/
def freiVereinbart (a : Ausstattung) (l : Abs1Lage) : Bool :=
  l.nichtWohnzweck || l.neubauNach1945 || l.denkmalMitEigenmitteln ||
    (l.neuvermietet6Monate && 130 < a.nutzflaecheM2 && (kategorie a == some .a || kategorie a == some .b)) ||
    l.spaetereSchriftlicheVereinbarung

/-- Die Zu- und Abschläge (alles in Cent je Quadratmeter und Monat) und die Angaben zur Lage. -/
structure Zuschlaege where
  /-- Zuschläge nach Abs 2 Z 1, 2 und 4 (Ausstattung, Anlagen, Erhaltungszustand), Parameter. -/
  sonstigeZuschlaege : Nat := 0
  /-- Abstriche nach Abs 2 Z 1, 4 und 5 (auch Kategorie B und C), Parameter. -/
  sonstigeAbschlaege : Nat := 0
  /-- Begehrter Lagezuschlag nach Abs 2 Z 3, Abs 3. -/
  lagezuschlagBegehrt : Nat := 0
  /-- Begehrter Lageabstrich nach Abs 2 Z 3, Abs 3. -/
  lageabstrich : Nat := 0
  /-- Abs 4: Die Lage ist besser als die durchschnittliche Lage. -/
  lageBesserAlsDurchschnitt : Bool := false
  /-- Abs 4: Die Umstände wurden dem Mieter in Schriftform bis zum Vertragsabschluss bekanntgegeben. -/
  lageSchriftlichBekanntgegeben : Bool := false
  /-- Abs 3: Differenz der Grundkostenanteile in Cent je Quadratmeter Nutzfläche (Parameter). -/
  grundkostenDifferenz : Nat := 0
  deriving DecidableEq, Repr

/-- § 16 Abs 3 MRG: Obergrenze für einen Lagezuschlag oder Lageabstrich, 0,33 vH der Differenz der
    Grundkostenanteile (abgerundet auf ganze Cent). -/
def lageGrenze (differenz : Nat) : Nat := differenz * 33 / 10000

/-- § 16 Abs 3 und 4 MRG: Der wirksame Lagezuschlag. Er setzt eine bessere als durchschnittliche Lage und
    die rechtzeitige schriftliche Bekanntgabe voraus und ist durch die Grenze des Abs 3 gedeckelt. -/
def lagezuschlag (z : Zuschlaege) : Nat :=
  if z.lageBesserAlsDurchschnitt && z.lageSchriftlichBekanntgegeben then
    min z.lagezuschlagBegehrt (lageGrenze z.grundkostenDifferenz)
  else 0

/-- § 16 Abs 3 MRG: Der wirksame Lageabstrich (durch dieselbe Grenze gedeckelt, ohne Schriftform). -/
def lageabstrichWirksam (z : Zuschlaege) : Nat :=
  min z.lageabstrich (lageGrenze z.grundkostenDifferenz)

/-- § 16 Abs 2 MRG: Angemessener Hauptmietzins je Quadratmeter und Monat in Cent, ausgehend vom Richtwert
    mit Zuschlägen und Abstrichen. Die Rechnung klemmt bei null. -/
def richtwertzinsJeQm (richtwert : Nat) (z : Zuschlaege) : Nat :=
  (richtwert + z.sonstigeZuschlaege + lagezuschlag z) - (z.sonstigeAbschlaege + lageabstrichWirksam z)

/-- Die beiden Höchstbeträge der Kategorie D nach § 16 Abs 5 in Cent je Quadratmeter und Monat:
    unbrauchbar und brauchbar. Die Voreinstellung sind die Werte ab 1. April 2026 (1,13 Euro und 2,25 Euro,
    Verlautbarung der Statistik Austria, abgerufen am 22. Dezember 2026); für frühere Tage `kategorieDAb2023`. -/
structure KategorieD where
  grundbetrag : Nat := 113
  brauchbarBetrag : Nat := 225
  deriving DecidableEq, Repr

/-- Die Höchstbeträge der Kategorie D vom 1. Juli 2023 bis 31. März 2026 (1,12 Euro und 2,23 Euro). -/
def kategorieDAb2023 : KategorieD := ⟨112, 223⟩

/-- § 16 Abs 5 MRG: Höchstbetrag je Quadratmeter für Kategorie D. -/
def kategorieDJeQm (brauchbar : Bool) (d : KategorieD) : Nat :=
  if brauchbar then d.brauchbarBetrag else d.grundbetrag

/-- Monatsbetrag in Cent aus einem Betrag je Quadratmeter und der Nutzfläche in Hundertstel
    Quadratmetern (abgerundet auf ganze Cent). -/
def monatsbetrag (jeQm flaecheHundertstel : Nat) : Nat := jeQm * flaecheHundertstel / 100

/-- § 16 Abs 7 Satz 1 MRG: Verminderung um 25 vH bei befristetem Hauptmietvertrag (75 vH bleiben,
    abgerundet auf ganze Cent). -/
def befristungsabschlag (betrag : Nat) : Nat := betrag * 75 / 100

/-- § 16 Abs 2, 5 und 7 MRG: Der höchstzulässige monatliche Hauptmietzins in Cent einer Wohnung der
    Kategorien A bis D, wenn Abs 1 nicht anwendbar ist. `flaecheHundertstel` ist die Nutzfläche in
    Hundertstel Quadratmetern (6000 = 60 m²), `befristetMitAbschlag` ist wahr, wenn der Abschlag des
    Abs 7 gilt. -/
def hoechstzins (k : Kategorie) (brauchbar : Bool) (flaecheHundertstel richtwert : Nat)
    (z : Zuschlaege) (d : KategorieD) (befristetMitAbschlag : Bool) : Nat :=
  let jeQm := match k with
    | .d => kategorieDJeQm brauchbar d
    | _ => richtwertzinsJeQm richtwert z
  let basis := monatsbetrag jeQm flaecheHundertstel
  if befristetMitAbschlag then befristungsabschlag basis else basis

/-- Die Obergrenze des Hauptmietzinses: ein Betrag oder (Abs 1) nur „angemessen“. -/
inductive Obergrenze
  /-- Höchstens dieser Betrag in Cent je Monat. -/
  | hoechstens (cent : Nat)
  /-- § 16 Abs 1: bis zum angemessenen Betrag, den das Modell nicht berechnet. -/
  | angemessenerBetrag
  /-- Keine Ausstattungskategorie nach § 15a Abs 1 (etwa eine nicht brauchbare Wohnung mit
      vorhandenem, brauchbarem Wasser und Klosett): Das Gesetz regelt die Obergrenze dafür nicht, das
      Modell nennt keine. Es ist nicht der Fall des Abs 1. -/
  | nichtEinstufbar
  deriving DecidableEq, Repr

/-- § 16 MRG: Die Obergrenze für eine Wohnung im Vollanwendungsbereich. -/
def obergrenze (a : Ausstattung) (l : Abs1Lage) (richtwert : Nat) (z : Zuschlaege) (d : KategorieD)
    (befristetMitAbschlag : Bool) : Obergrenze :=
  if freiVereinbart a l then .angemessenerBetrag
  else match kategorie a with
    | some k =>
        .hoechstens (hoechstzins k a.brauchbar (a.nutzflaecheM2 * 100) richtwert z d befristetMitAbschlag)
    | none => .nichtEinstufbar

/-- § 16 Abs 8 Satz 1 MRG: Überschreitet der vereinbarte Zins die Obergrenze? `none`: nicht berechenbar
    (Abs 1, „angemessen“, oder keine Kategorie). -/
def ueberschreitet (o : Obergrenze) (vereinbart : Nat) : Option Bool :=
  match o with
  | .hoechstens h => some (decide (h < vereinbart))
  | .angemessenerBetrag => none
  | .nichtEinstufbar => none

/-- § 16 Abs 8 Satz 1 MRG: Der unwirksame Teil der monatlichen Miete in Cent. -/
def mehrzahlungMonat (vereinbart hoechst : Nat) : Nat := vereinbart - hoechst

/-- § 27 Abs 3 Satz 1 MRG: Rückforderbarer Betrag in Cent ohne gesetzliche Zinsen bei `monate` Zahlungen
    des unwirksamen Teils. -/
def rueckforderung (vereinbart hoechst monate : Nat) : Nat :=
  mehrzahlungMonat vereinbart hoechst * monate

/-- § 16 Abs 8 Satz 2 und 3 MRG: Kann die Unwirksamkeit noch rechtzeitig geltend gemacht werden?
    `monateSeitVereinbarung` sind die Monate seit Beginn der Frist (Annahme: Mietzinsvereinbarung),
    `monateSeitEnde` die Monate seit Auflösung oder Umwandlung (`none`: noch nicht aufgelöst oder
    umgewandelt). Bei Befristung endet die Frist frühestens sechs Monate danach. -/
def ueberpruefungRechtzeitig (befristet : Bool) (monateSeitVereinbarung : Nat)
    (monateSeitEnde : Option Nat) : Bool :=
  monateSeitVereinbarung ≤ 36 ||
    (befristet && (match monateSeitEnde with
      | none => true
      | some m => m ≤ 6))

/-- § 16 Abs 8 Satz 3 MRG: Verjährungsfrist des Rückforderungsanspruchs in Jahren (zehn bei Befristung,
    sonst drei nach § 27 Abs 3 Satz 3 MRG für Leistungen entgegen den §§ 15 bis 26). -/
def verjaehrungJahre (befristet : Bool) : Nat :=
  if befristet then 10 else 3

/-- § 16 Abs 7 Satz 2 MRG: Gilt der Abschlag von 25 vH (noch)? Bei Umwandlung in einen unbefristeten
    Vertrag entfällt er nur, wenn er ziffernmäßig ausgewiesen wurde. -/
def abschlagGilt (befristet umgewandelt ziffernmaessigAusgewiesen : Bool) : Bool :=
  befristet && !(umgewandelt && ziffernmaessigAusgewiesen)

/-- § 16 Abs 10 MRG: Ist eine zeitlich begrenzte Erhöhung für Erhaltung oder Verbesserung ohne die
    Grenzen der Abs 2 bis 7 vereinbar? Schriftform, frühestens ein halbes Jahr (sechs Monate) nach
    Vertragsabschluss, Ausmaß und Zeitraum ausdrücklich vereinbart, bei Befristung Ende des
    Erhöhungszeitraums vor Ablauf des Mietverhältnisses. -/
def befristeteErhoehungZulaessig (schriftlich : Bool) (monateNachAbschluss : Nat)
    (ausmassUndZeitraumVereinbart befristet endetVorAblauf : Bool) : Bool :=
  schriftlich && 6 ≤ monateNachAbschluss && ausmassUndZeitraumVereinbart &&
    (!befristet || endetVorAblauf)

/-! ## Sätze -/

/-- § 16 Abs 7 Satz 1 MRG: Der Abschlag beträgt 25 vH. Der Rest ist 75 vH, nach unten auf den ganzen
    Cent gerundet, also höchstens drei Viertel und weniger als einen Cent darunter. -/
theorem befristung_75_prozent (x : Nat) :
    4 * befristungsabschlag x ≤ 3 * x ∧ 3 * x < 4 * befristungsabschlag x + 4 := by
  unfold befristungsabschlag; omega

/-- Der höchstzulässige Hauptmietzins eines befristeten Vertrags ist nie höher als der des unbefristeten. -/
theorem befristeter_hoechstzins_nie_hoeher (k : Kategorie) (b : Bool) (f rw : Nat) (z : Zuschlaege)
    (d : KategorieD) :
    hoechstzins k b f rw z d true ≤ hoechstzins k b f rw z d false := by
  unfold hoechstzins befristungsabschlag; simp; omega

/-- Der Monatsbetrag wächst mit dem Betrag je Quadratmeter (Hilfssatz). -/
private theorem monatsbetrag_mono {a b : Nat} (h : a ≤ b) (f : Nat) :
    monatsbetrag a f ≤ monatsbetrag b f := by
  unfold monatsbetrag
  exact Nat.div_le_div_right (Nat.mul_le_mul_right f h)

/-- Bei gleichen Zu- und Abschlägen, gleicher Fläche und gleichem Abschlag ergibt ein höherer Richtwert nie
    einen niedrigeren Höchstzins. -/
theorem hoechstzins_monoton_im_richtwert (k : Kategorie) (b : Bool) (f rw1 rw2 : Nat) (z : Zuschlaege)
    (d : KategorieD) (bef : Bool) (h : rw1 ≤ rw2) :
    hoechstzins k b f rw1 z d bef ≤ hoechstzins k b f rw2 z d bef := by
  unfold hoechstzins
  have key : (match k with
      | .d => kategorieDJeQm b d
      | _ => richtwertzinsJeQm rw1 z) ≤
      (match k with
      | .d => kategorieDJeQm b d
      | _ => richtwertzinsJeQm rw2 z) := by
    cases k <;> simp [richtwertzinsJeQm] <;> omega
  have h2 := monatsbetrag_mono key f
  cases bef <;> simp [befristungsabschlag] <;> omega

/-- § 16 Abs 4 MRG: Ohne bessere als durchschnittliche Lage oder ohne schriftliche Bekanntgabe ist der
    Lagezuschlag null. -/
theorem lagezuschlag_ohne_voraussetzung_null (z : Zuschlaege)
    (h : z.lageBesserAlsDurchschnitt = false ∨ z.lageSchriftlichBekanntgegeben = false) :
    lagezuschlag z = 0 := by
  unfold lagezuschlag
  rcases h with h | h <;> simp [h]

/-- § 16 Abs 3 MRG: Ein Lagezuschlag übersteigt nie 0,33 vH der Grundkostendifferenz. -/
theorem lagezuschlag_nie_ueber_grenze (z : Zuschlaege) :
    lagezuschlag z ≤ lageGrenze z.grundkostenDifferenz := by
  unfold lagezuschlag; split <;> omega

/-- § 16 Abs 8 Satz 1 MRG: Es gibt genau dann einen unwirksamen Teil, wenn der vereinbarte Mietzins
    über dem Höchstzins liegt. -/
theorem mehrzahlung_gdw_ueber_hoechstzins (v h : Nat) :
    0 < mehrzahlungMonat v h ↔ h < v := by
  unfold mehrzahlungMonat; omega

/-- § 16 Abs 8 Satz 3 MRG: Bei Befristung ist die Frist nie kürzer als beim unbefristeten Vertrag. -/
theorem ueberpruefung_befristet_nie_kuerzer (m : Nat) (e : Option Nat)
    (h : ueberpruefungRechtzeitig false m e = true) :
    ueberpruefungRechtzeitig true m e = true := by
  unfold ueberpruefungRechtzeitig at *
  simp_all

/-- Bei Befristung beträgt die Verjährung zehn Jahre (§ 16 Abs 8 Satz 3 MRG), sonst drei Jahre
    (§ 27 Abs 3 Satz 3 MRG für Leistungen entgegen den §§ 15 bis 26). -/
theorem verjaehrung_befristet :
    verjaehrungJahre true = 10 ∧ verjaehrungJahre false = 3 := by
  decide

/-- § 16 Abs 7 Satz 2 MRG: Nach Umwandlung entfällt der Abschlag nur bei ziffernmäßiger Ausweisung. -/
theorem abschlag_entfaellt_nur_bei_ausweisung (b u a : Bool) :
    (abschlagGilt b u a = false ∧ b = true) → (u = true ∧ a = true) := by
  cases b <;> cases u <;> cases a <;> simp [abschlagGilt]

/-! ## Beispiele (Nicht-Leerheit, jeder Ausgang der Entscheidungsfunktionen) -/

/-- Kategorien A bis D und der Fall ohne Zuordnung (`none`). -/
theorem beispiel_kategorien :
    kategorie { nutzflaecheM2 := 60 } = some .a ∧
    kategorie { nutzflaecheM2 := 29 } = some .b ∧
    kategorie { nutzflaecheM2 := 60, heizung := false } = some .b ∧
    kategorie { nutzflaecheM2 := 40, standardRaeume := false } = some .c ∧
    kategorie { nutzflaecheM2 := 40, standardRaeume := false, wcImInneren := false } = some .d ∧
    kategorie { nutzflaecheM2 := 40, standardRaeume := false, brauchbar := false } = none ∧
    kategorie { nutzflaecheM2 := 40, wcImInneren := false } = some .d ∧
    kategorie { nutzflaecheM2 := 40, standardRaeume := false, wasserWcBrauchbar := false } = some .d ∧
    kategorie { nutzflaecheM2 := 40, wasserImInneren := false, brauchbar := false } = some .d := by
  decide

/-- Eine nicht brauchbare Wohnung ohne Kategorie bekommt keine Obergrenze und wird nicht als frei
    vereinbar behandelt; eine Gang-WC-Wohnung ist Kategorie D mit Betrag je Quadratmeter. -/
theorem beispiel_nicht_einstufbar :
    obergrenze { nutzflaecheM2 := 40, standardRaeume := false, brauchbar := false } {} 667 {} {} false
      = .nichtEinstufbar ∧
    ueberschreitet .nichtEinstufbar 65000 = none ∧
    obergrenze { nutzflaecheM2 := 40, wcImInneren := false } {} 667 {} {} false
      = .hoechstens (hoechstzins .d true 4000 667 {} {} false) := by
  decide

/-- Ein Altbau (60 m², Kategorie A, Wien, Richtwert 6,67 Euro): Zuschläge 1,50 Euro, Abschläge 0,60 Euro,
    Lagezuschlag 3,00 Euro bei einer Grundkostendifferenz von 1000 Euro je m² (Grenze 3,30 Euro): je
    Quadratmeter 10,57 Euro, für 60 m² 634,20 Euro, befristet 475,65 Euro. -/
theorem beispiel_hoechstzins_altbau :
    let z : Zuschlaege :=
      { sonstigeZuschlaege := 150, sonstigeAbschlaege := 60, lagezuschlagBegehrt := 300
        lageBesserAlsDurchschnitt := true, lageSchriftlichBekanntgegeben := true
        grundkostenDifferenz := 100000 }
    lageGrenze 100000 = 330 ∧ lagezuschlag z = 300 ∧ richtwertzinsJeQm 667 z = 1057 ∧
    hoechstzins .a true 6000 667 z {} false = 63420 ∧
    hoechstzins .a true 6000 667 z {} true = 47565 ∧
    obergrenze { nutzflaecheM2 := 60 } {} 667 z {} true = .hoechstens 47565 := by
  decide

/-- Fehlt die schriftliche Bekanntgabe, entfällt der Lagezuschlag; ein Lagezuschlag über der Grenze wird
    gekappt (400 begehrt, Grenze 330). -/
theorem beispiel_lagezuschlag :
    let z : Zuschlaege :=
      { lagezuschlagBegehrt := 400, lageBesserAlsDurchschnitt := true
        lageSchriftlichBekanntgegeben := false, grundkostenDifferenz := 100000 }
    lagezuschlag z = 0 ∧
    lagezuschlag { z with lageSchriftlichBekanntgegeben := true } = 330 := by
  decide

/-- Kategorie D: ab 1. April 2026 1,13 Euro je Quadratmeter, bei brauchbarem Zustand 2,25 Euro; 50 m² geben 56,50 Euro
    bzw. 112,50 Euro. Mit den Beträgen von 2023 waren es 56,00 und 111,50 Euro. -/
theorem beispiel_kategorie_d :
    hoechstzins .d false 5000 667 {} {} false = 5650 ∧
    hoechstzins .d true 5000 667 {} {} false = 11250 ∧
    hoechstzins .d false 5000 667 {} kategorieDAb2023 false = 5600 ∧
    hoechstzins .d true 5000 667 {} kategorieDAb2023 false = 11150 := by
  decide

/-- Abs 1: Neubau nach 1945 (freie Vereinbarung), Geschäftsräumlichkeit, Wohnung über 130 m² der
    Kategorie A nach Neuvermietung, aber auch: dieselbe Wohnung mit 130 m² ist nicht frei. -/
theorem beispiel_freie_vereinbarung :
    freiVereinbart { nutzflaecheM2 := 60 } { neubauNach1945 := true } = true ∧
    freiVereinbart { nutzflaecheM2 := 60 } { nichtWohnzweck := true } = true ∧
    freiVereinbart { nutzflaecheM2 := 131 } { neuvermietet6Monate := true } = true ∧
    freiVereinbart { nutzflaecheM2 := 130 } { neuvermietet6Monate := true } = false ∧
    freiVereinbart { nutzflaecheM2 := 60 } {} = false ∧
    obergrenze { nutzflaecheM2 := 60 } { neubauNach1945 := true } 667 {} {} false = .angemessenerBetrag := by
  decide

/-- Überschreitung: 650 Euro gegen 475,65 Euro ist zu viel (174,35 Euro im Monat), 450 Euro nicht;
    im Fall „angemessen“ weiß das Modell es nicht. -/
theorem beispiel_ueberschreitung :
    ueberschreitet (.hoechstens 47565) 65000 = some true ∧
    ueberschreitet (.hoechstens 47565) 45000 = some false ∧
    ueberschreitet .angemessenerBetrag 65000 = none ∧
    mehrzahlungMonat 65000 47565 = 17435 ∧ mehrzahlungMonat 45000 47565 = 0 ∧
    rueckforderung 65000 47565 44 = 767140 := by
  decide

/-- Frist: Beim unbefristeten Vertrag nach 37 Monaten zu spät, bei Befristung noch rechtzeitig, solange
    das Mietverhältnis läuft oder höchstens sechs Monate nach Auflösung; nach sieben Monaten nicht mehr. -/
theorem beispiel_frist :
    ueberpruefungRechtzeitig false 36 none = true ∧ ueberpruefungRechtzeitig false 37 none = false ∧
    ueberpruefungRechtzeitig true 43 none = true ∧ ueberpruefungRechtzeitig true 43 (some 6) = true ∧
    ueberpruefungRechtzeitig true 60 (some 7) = false := by
  decide

/-- Abschlag nach Umwandlung: bleibt ohne Ausweisung, entfällt mit Ausweisung; Befristung ohne
    Umwandlung hat ihn immer; unbefristet nie. -/
theorem beispiel_abschlag_umwandlung :
    abschlagGilt true true false = true ∧ abschlagGilt true true true = false ∧
    abschlagGilt true false false = true ∧ abschlagGilt false false false = false := by
  decide

/-- Befristete Erhöhung (Abs 10): Schriftform, sieben Monate nach Abschluss, ausdrücklich, Zeitraum endet
    vor Vertragsende: zulässig; nach fünf Monaten oder ohne Schriftform oder bei Ende nach Vertragsende
    (befristet) nicht. -/
theorem beispiel_befristete_erhoehung :
    befristeteErhoehungZulaessig true 7 true true true = true ∧
    befristeteErhoehungZulaessig true 5 true true true = false ∧
    befristeteErhoehungZulaessig false 7 true true true = false ∧
    befristeteErhoehungZulaessig true 7 true true false = false ∧
    befristeteErhoehungZulaessig true 7 true false false = true := by
  decide

end AustrianLawLean.MRG.Mietzins
