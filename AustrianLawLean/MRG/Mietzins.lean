import AustrianLawLean.MRG.Anwendungsbereich
import AustrianLawLean.MRG.Wertsicherung
import AustrianLawLean.RichtWG.Richtwert
import AustrianLawLean.Grundlagen.MaterielleFrist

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
* **OGH RS0134476** (`ECLI:AT:OGH0002:2023:RS0134476`, 5 Ob 211/22y vom 29. 8. 2023, Randzahl 41): »Die in § 16 Abs 8 S 3 MRG
  normierte Verlängerung der Frist zur Geltendmachung der Unwirksamkeit der Mietzinsvereinbarung gilt auch dann, wenn die
  Befristungsvereinbarung mangels eines der Gültigkeitserfordernisse gemäß § 29 Abs 1 Z 3 MRG nicht durchsetzbar ist.« Der
  Parameter `befristet` der Frist fragt deshalb nur, ob eine Befristung vereinbart ist. **Grenze:** Ohne bestimmten oder bestimmbaren Endtermin
  liegt keine Befristung vor, und 5 Ob 211/22y greift nicht (5 Ob 55/26p vom 1. 10. 2026, Randzahlen 11 und 12: Wohnen, bis ein geeigneter Mieter
  gefunden wird); `befristet` ist dann `some false`. Die ältere Linie (zuletzt 5 Ob 150/21a,
  Randzahl 21) ließ die Verlängerung in diesem Fall nicht gelten.
* **OGH RS0112326** (5 Ob 187/99g): Die Frist beginnt mit der Mietzinsvereinbarung. Für Vereinbarungen vor dem 1. März 1994
  beginnt sie mit diesem Tag (5 Ob 94/98d, 5 Ob 137/98b, 5 Ob 134/98m).
* **OGH 5 Ob 232/02g** (5. 11. 2002) und **5 Ob 79/02g** (11. 6. 2002, RS0116904): § 1497 ABGB gilt analog auch für die
  Präklusivfrist des § 16 Abs 8 MRG. Darum ist die Frist nach einer behaupteten Hemmung oder Unterbrechung nicht abgelaufen,
  sondern `offen`.
* **OGH RS0119647** (5 Ob 102/04t): Bei aneinandergereihten zulässigen Befristungen läuft die Frist nicht ab, solange nicht sechs
  Monate nach der zusammengerechneten Befristungszeit vergangen sind; als Ende ist dann das Ende der letzten Befristung einzugeben.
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
  Verjährung beträgt dann zehn Jahre (`geltendmachung_befristet_nie_kuerzer`, `verjaehrung_befristet`). Gerechnet wird
  in Kalendertagen (`geltendmachung_unbefristet`, `geltendmachung_befristet`); ist das Ende des Mietverhältnisses nicht
  bekannt, ist die Frist nach den drei Jahren `offen` (`ohne_bekanntes_ende_nie_abgelaufen`).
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

## Übergangsrecht zu Abs 8

Satz 3 lautete früher anders: Vom 1. März 1994 an verlängerte sich die Frist nur bei einer Befristung nach § 29 Abs 1 Z 3 lit c um
sechs Monate (`NOR12037213`); vom 1. März 1997 an endete sie nur bei dieser Befristung frühestens sechs Monate nach der Auflösung
(`NOR12039909`), auch bei der Miete einer Eigentumswohnung in einem Gebäude, das auf Grund einer vor dem 8. Mai 1945 erteilten
Baubewilligung errichtet wurde (letzter Satz; Gegenstand von 5 Ob 19/00f). Für alle Befristungen gilt das seit dem 1. Juli 2000 (`NOR40008316`; § 49c Abs 1 MRG, `NOR40008336`). Nach § 49c Abs 9
ist die Novelle „ab dem 1. Juli 2000 auch auf Mietverträge anzuwenden, die vor ihrem Inkrafttreten geschlossen worden sind.“
Zur gleichlautenden Generalklausel der Novelle 1997 (§ 49b Abs 13, `NOR40048042`) hat der OGH entschieden: Die verlängerte Frist gilt
auch für frühere Verträge, wenn das befristete Mietverhältnis über das Inkrafttreten hinaus andauert und die Dreijahresfrist da
noch nicht abgelaufen ist (5 Ob 19/00f vom 15. 2. 2000, `JJT_20000215_OGH0002_0050OB00019_00F0000_000`). Für die Novelle 2000 ist das eine **Folgerung**: Endet die
Dreijahresfrist am 1. Juli 2000 oder später und dauert das Mietverhältnis über den 30. Juni 2000 hinaus an, gilt Satz 3 in der heutigen
Fassung. Die Verlängerung um sechs Monate nach der Fassung 1994 kommt danach nur in Betracht, wenn das Mietverhältnis vor dem 1. März 1997
endete (`satz3Fassung1994`): Die Dreijahresfrist endet nie vor diesem Tag, für alle länger dauernden Mietverhältnisse gilt also schon die
Fassung 1997 (`geltendmachung_fassung_1994`). In den übrigen Fällen hängt die Verlängerung davon ab, welche Art der Befristung vorlag, was das Modell nicht abfragt; das Ergebnis
ist dann `offen`, wenn die Fassungen zu verschiedenen Ergebnissen führen (`geltendmachung_uebergang_2000`).

**Annahme (freier Endtag):** Fällt das Ende auf einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag, am Karfreitag ist das
`offen` (`Grundlagen.MaterielleFrist`). Das ist eine Folgerung aus der Regel für materielle Fristen (1 Ob 55/13i, 7 Ob 157/07z); zu
§ 16 Abs 8 fand sich dazu keine Entscheidung (Suche 22. 12. 2026). 5 Ob 147/98y wendet auf die drei Jahre nur Art 3 und 4 EuFrÜb an.

## Nicht modelliert

* Die Höhe der Zu- und Abschläge im Einzelfall (Abs 2 Z 1 bis 5: Gesamtschau, Ermessen, Parameter) und
  die Grundkostendifferenz des Abs 3 (Parameter). Die Rundung von 0,33 vH und der Fläche mal Betrag auf
  ganze Cent (Abrundung) ist Annahme des Modells.
* „Angemessener Betrag“ im Fall des Abs 1 (unbestimmt, deshalb `Obergrenze.angemessenerBetrag` ohne
  Zahl) und die Voraussetzungen der Z 1 bis 5 im Einzelnen (Parameter).
* Zu Abs 8: ob das Verfahren nach einem rechtzeitigen Antrag gehörig fortgesetzt wurde (§ 1497 ABGB, analog; `ja` setzt es
  voraus), der spätere Fristbeginn bei Pauschalmietzins (RS0117160), die Verjährung des Rückforderungsanspruchs im Einzelnen
  und die gesetzlichen Zinsen (§ 27 Abs 3 MRG).
* Die Aufwiegungsregel und die Anzeigepflicht bei Unbrauchbarkeit (§ 15a Abs 2), Kategoriebeträge nach
  § 15a Abs 3 nach dem 31. März 2027 (Valorisierung durch Statistik Österreich; im RIS stehen die
  Beträge bis 1. Juli 2023, `kategoriebetragAb2026` folgt der Verlautbarung).
* Bestandverträge vor 1994 (Übergangsrecht), Kategorie A–C im Vollanwendungsbereich vor dem 1. März
  1994 und die Erhöhungen nach §§ 18 ff MRG.
* Der Fall unwirksam befristeter Verträge (§ 29 Abs 3 lit a MRG, `MRG.Mietvertrag`): Dann gilt der Vertrag
  als unbefristet; der Abschlag nach Abs 7 ist im Modell Parameter `befristet`. Für die Frist nach Abs 8 zählt auch eine
  nicht durchsetzbare Befristung (RS0134476), nicht aber eine Vereinbarung ohne bestimmbaren Endtermin (5 Ob 55/26p).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15a, 16 MRG (Richtwert, Kategorie, Lagezuschlag, Befristungsabschlag, Frist), OGH RS0117881, RS0083814, RS0134476 | `befristung_75_prozent`, `befristeter_hoechstzins_nie_hoeher`, `hoechstzins_monoton_im_richtwert`, `lagezuschlag_nie_ueber_grenze`, `geltendmachung_befristet_nie_kuerzer`, `beispiel_nicht_einstufbar`

namespace AustrianLawLean.MRG.Mietzins

open RichtWG.Richtwert MRG.Wertsicherung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist neinWirdOffen)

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

/-- Wann ein befristetes Hauptmietverhältnis geendet hat (§ 16 Abs 8 Satz 3 MRG: Auflösung oder Umwandlung in ein unbefristetes
    Mietverhältnis; bei nicht durchsetzbarer Befristung auch die Erklärung des Vermieters, das Mietverhältnis sei unbefristet,
    RS0134477). -/
inductive Mietende where
  /-- Das Mietverhältnis ist weder aufgelöst noch umgewandelt. -/
  | laeuft
  /-- Aufgelöst oder umgewandelt an diesem Tag. -/
  | am (tag : Datum)
  /-- Nicht bekannt. -/
  | unbekannt
  deriving DecidableEq, Repr

/-- Beginn der Frist des § 16 Abs 8 MRG: die Mietzinsvereinbarung (RS0112326), bei einer Vereinbarung vor dem 1. März 1994 dieser
    Tag (5 Ob 94/98d). -/
def fristbeginnAbs8 (vereinbarung : Datum) : Datum :=
  if Datum.lt vereinbarung ⟨1994, 3, 1⟩ then ⟨1994, 3, 1⟩ else vereinbarung

/-- Grenztage zum Beginn: Vereinbarung am 28. Februar 1994: Beginn am 1. März 1994; Vereinbarung am 1. und am 2. März 1994: Beginn an
    diesem Tag. -/
theorem fristbeginn_abs8_grenze :
    fristbeginnAbs8 ⟨1994, 2, 28⟩ = ⟨1994, 3, 1⟩ ∧ fristbeginnAbs8 ⟨1994, 3, 1⟩ = ⟨1994, 3, 1⟩ ∧
    fristbeginnAbs8 ⟨1994, 3, 2⟩ = ⟨1994, 3, 2⟩ := by decide

/-- § 16 Abs 8 Satz 3 MRG: Liegt der Antrag vor dem Ablauf von sechs Monaten nach Auflösung oder Umwandlung? Solange das
    Mietverhältnis läuft `ja`, ohne bekanntes Ende `offen`. -/
def sechsMonateNachEnde (k : Fristkalender) (ende : Mietende) (antrag : Datum) : Wertung :=
  match ende with
  | .laeuft => .ja
  | .am tag => inFrist k (Datum.plusMonate tag 6) antrag
  | .unbekannt => .offen

/-- Gilt § 16 Abs 8 Satz 3 MRG in der heutigen Fassung (seit 1. Juli 2000)? Ja, wenn die Dreijahresfrist (`dreiJahre`: ihr letzter Tag) da noch
    lief und das Mietverhältnis über den 30. Juni 2000 hinaus andauert (§ 49c Abs 9 MRG; Folgerung aus 5 Ob 19/00f, siehe Kopf). -/
def satz3Heutig (dreiJahre : Datum) (ende : Mietende) : Bool :=
  Datum.le ⟨2000, 7, 1⟩ dreiJahre &&
    (match ende with
      | .am tag => Datum.le ⟨2000, 7, 1⟩ tag
      | _ => true)

/-- Kann die Verlängerung um sechs Monate nach der Fassung vom 1. März 1994 (`NOR12037213`) gelten? Nur, wenn das Mietverhältnis vor dem 1. März
    1997 endete; sonst gilt schon die Fassung 1997 (§ 49b Abs 13 MRG, 5 Ob 19/00f, siehe Kopf). Dauert das Mietverhältnis an oder ist das
    Ende nicht bekannt, ist die Frist bei Befristung ohnehin nicht abgelaufen (`sechsMonateNachEnde`). -/
def satz3Fassung1994 (ende : Mietende) : Bool :=
  match ende with
  | .am tag => Datum.lt tag ⟨1997, 3, 1⟩
  | _ => false

/-- § 16 Abs 8 Satz 2 und 3 MRG: Ist die Unwirksamkeit am Tag `antrag` noch rechtzeitig geltend gemacht (bei Gericht oder, wo es sie
    gibt, bei der Schlichtungsstelle)? Die Frist beträgt drei Jahre ab `vereinbarung` (`fristbeginnAbs8`; bei einer Anhebung nach
    §§ 12a, 45, 46, 46a ab dem Anhebungsbegehren). Ist eine Befristung vereinbart (`befristet`; auch eine nicht durchsetzbare,
    RS0134476; `none`: nicht bekannt), endet sie frühestens sechs Monate nach Auflösung oder Umwandlung (`ende`).
    `offen` ist das Ergebnis, wenn die Befristung nicht bekannt ist und es darauf ankommt; wenn es auf eine Fassung vor dem 1. Juli 2000
    ankommt (`satz3Heutig`, siehe Kopf); und wenn eine Hemmung oder Unterbrechung behauptet
    ist (`hemmungBehauptet`, § 1497 ABGB analog, 5 Ob 232/02g) und die Frist sonst abgelaufen wäre. -/
def geltendmachungRechtzeitig (k : Fristkalender) (befristet : Option Bool) (vereinbarung : Datum) (ende : Mietende)
    (antrag : Datum) (hemmungBehauptet : Bool) : Wertung :=
  let dreiJahre := Datum.plusJahre (fristbeginnAbs8 vereinbarung) 3
  let kurz := inFrist k dreiJahre antrag
  let lang := Wertung.oder kurz (sechsMonateNachEnde k ende antrag)
  let heutig := satz3Heutig dreiJahre ende
  let laengste := if satz3Fassung1994 ende then Wertung.oder lang (inFrist k (Datum.plusMonate dreiJahre 6) antrag) else lang
  let ergebnis :=
    if befristet = some false then kurz
    else if befristet = some true && heutig then lang
    else if kurz = laengste then kurz
    else .offen
  neinWirdOffen ergebnis hemmungBehauptet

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

/-- § 16 Abs 8 Satz 3 MRG: Bei Befristung ist die Frist nie kürzer als beim unbefristeten Vertrag, für jede Vereinbarung und
    jedes Ende. -/
theorem geltendmachung_befristet_nie_kuerzer (k : Fristkalender) (b : Option Bool) (v : Datum) (e : Mietende) (a : Datum) (m : Bool)
    (h : geltendmachungRechtzeitig k (some false) v e a m = .ja) :
    geltendmachungRechtzeitig k b v e a m = .ja := by
  have hk : inFrist k (Datum.plusJahre (fristbeginnAbs8 v) 3) a = .ja := by
    cases hw : inFrist k (Datum.plusJahre (fristbeginnAbs8 v) 3) a <;> cases m <;>
      simp [geltendmachungRechtzeitig, neinWirdOffen, hw] at h ⊢
  have hj : ∀ w : Wertung, Wertung.oder .ja w = .ja := by intro w; cases w <;> rfl
  cases hl : satz3Heutig (Datum.plusJahre (fristbeginnAbs8 v) 3) e <;> cases h4 : satz3Fassung1994 e <;>
    simp [geltendmachungRechtzeitig, neinWirdOffen, hk, hj, hl, h4]

/-- § 16 Abs 8 Satz 3 MRG: Ist eine Befristung vereinbart oder die Befristung nicht bekannt und steht kein Ende des Mietverhältnisses
    fest, ist die Frist im Modell nie abgelaufen. -/
theorem ohne_bekanntes_ende_nie_abgelaufen (k : Fristkalender) (b : Option Bool) (v : Datum) (e : Mietende) (a : Datum) (m : Bool)
    (hb : b ≠ some false) (he : ∀ d, e ≠ .am d) : geltendmachungRechtzeitig k b v e a m ≠ .nein := by
  cases e with
  | am d => exact absurd rfl (he d)
  | laeuft =>
      cases hw : inFrist k (Datum.plusJahre (fristbeginnAbs8 v) 3) a <;>
        cases hl : satz3Heutig (Datum.plusJahre (fristbeginnAbs8 v) 3) .laeuft <;> cases m <;> by_cases ht : b = some true <;>
        simp [geltendmachungRechtzeitig, satz3Fassung1994, sechsMonateNachEnde, neinWirdOffen, Wertung.oder, hw, hl, hb, ht]
  | unbekannt =>
      cases hw : inFrist k (Datum.plusJahre (fristbeginnAbs8 v) 3) a <;>
        cases hl : satz3Heutig (Datum.plusJahre (fristbeginnAbs8 v) 3) .unbekannt <;> cases m <;> by_cases ht : b = some true <;>
        simp [geltendmachungRechtzeitig, satz3Fassung1994, sechsMonateNachEnde, neinWirdOffen, Wertung.oder, hw, hl, hb, ht]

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

/-- Frist beim unbefristeten Vertrag: Vereinbarung am 1. März 2023, Ende am Sonntag, 1. März 2026: am Montag, 2. März, rechtzeitig, am 3.
    nicht, mit behaupteter Hemmung `offen`. Vereinbarung am 10. Juni 2024, Ende am Donnerstag, 10. Juni 2027: am 10. rechtzeitig, am
    11. nicht. Vereinbarung am 26. März 2024, Ende am Karfreitag, 26. März 2027: am Dienstag nach Ostern `offen`. Vereinbarung
    am 1. Februar 1990: Die Frist läuft ab 1. März 1994, der Antrag am 1. März 1997 ist rechtzeitig, am 6. März 1997 nicht. -/
theorem geltendmachung_unbefristet :
    geltendmachungRechtzeitig (argKalender .offen) (some false) ⟨2023, 3, 1⟩ .laeuft ⟨2026, 3, 2⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some false) ⟨2023, 3, 1⟩ .laeuft ⟨2026, 3, 3⟩ false = .nein ∧
    geltendmachungRechtzeitig (argKalender .offen) (some false) ⟨2023, 3, 1⟩ .laeuft ⟨2026, 3, 3⟩ true = .offen ∧
    geltendmachungRechtzeitig (argKalender .offen) (some false) ⟨2024, 6, 10⟩ .laeuft ⟨2027, 6, 10⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some false) ⟨2024, 6, 10⟩ .laeuft ⟨2027, 6, 11⟩ false = .nein ∧
    geltendmachungRechtzeitig (argKalender .offen) (some false) ⟨2024, 3, 26⟩ .laeuft ⟨2027, 3, 30⟩ false = .offen ∧
    geltendmachungRechtzeitig (argKalender .offen) (some false) ⟨1990, 2, 1⟩ .laeuft ⟨1997, 3, 1⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some false) ⟨1990, 2, 1⟩ .laeuft ⟨1997, 3, 6⟩ false = .nein := by
  decide +kernel

/-- Frist bei Befristung: Vereinbarung am 10. Juni 2024. Solange das Mietverhältnis läuft, ist der Antrag auch 2030 rechtzeitig. Endet es
    am 31. Mai 2029, endet die Frist am Freitag, 30. November 2029: am 30. rechtzeitig, am 1. Dezember nicht. Endet es schon am
    31. Juli 2025, bleibt es bei den drei Jahren (10. Juni 2027). Ohne bekanntes Ende oder ohne bekannte Befristung ist es nach den drei
    Jahren `offen`; nach dem 30. November 2029 kommt es auf die Befristung nicht mehr an (`nein`). -/
theorem geltendmachung_befristet :
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨2024, 6, 10⟩ .laeuft ⟨2030, 1, 15⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨2024, 6, 10⟩ (.am ⟨2029, 5, 31⟩) ⟨2029, 11, 30⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨2024, 6, 10⟩ (.am ⟨2029, 5, 31⟩) ⟨2029, 12, 1⟩ false = .nein ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨2024, 6, 10⟩ (.am ⟨2025, 7, 31⟩) ⟨2027, 6, 10⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨2024, 6, 10⟩ (.am ⟨2025, 7, 31⟩) ⟨2027, 6, 11⟩ false = .nein ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨2024, 6, 10⟩ .unbekannt ⟨2027, 6, 11⟩ false = .offen ∧
    geltendmachungRechtzeitig (argKalender .offen) none ⟨2024, 6, 10⟩ .laeuft ⟨2027, 6, 10⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) none ⟨2024, 6, 10⟩ .laeuft ⟨2027, 6, 11⟩ false = .offen ∧
    geltendmachungRechtzeitig (argKalender .offen) none ⟨2024, 6, 10⟩ (.am ⟨2029, 5, 31⟩) ⟨2029, 12, 1⟩ false = .nein := by
  decide +kernel

/-- **Übergang am 1. Juli 2000, bei Befristung:** Das Mietverhältnis endet am 30. Juni 2005. Bei einer Vereinbarung am 1. Juli 1997 lief die
    Dreijahresfrist am 1. Juli 2000 noch, der Antrag am 15. Dezember 2005 ist rechtzeitig, am 2. Jänner 2006 nicht. Bei einer Vereinbarung
    am 30. Juni 1997 war sie schon abgelaufen, das Ergebnis ist `offen`. Vereinbarung am 1. September 1997, Antrag am 1. Dezember 2000:
    rechtzeitig, wenn das Mietverhältnis am 1. Juli 2000 endete, `offen`, wenn es am 30. Juni 2000 endete. Vereinbarung am 15. Mai 1997 und
    Ende 1998: Nach jeder Fassung ist die Frist am 15. Mai 2000 abgelaufen, der Antrag am 16. Mai ist verspätet, auch wenn die Befristung
    nicht bekannt ist. -/
theorem geltendmachung_uebergang_2000 :
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1997, 7, 1⟩ (.am ⟨2005, 6, 30⟩) ⟨2005, 12, 15⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1997, 7, 1⟩ (.am ⟨2005, 6, 30⟩) ⟨2006, 1, 2⟩ false = .nein ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1997, 6, 30⟩ (.am ⟨2005, 6, 30⟩) ⟨2005, 12, 15⟩ false = .offen ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1997, 9, 1⟩ (.am ⟨2000, 7, 1⟩) ⟨2000, 12, 1⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1997, 9, 1⟩ (.am ⟨2000, 6, 30⟩) ⟨2000, 12, 1⟩ false = .offen ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1997, 5, 15⟩ (.am ⟨1998, 6, 30⟩) ⟨2000, 5, 15⟩ false = .ja ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1997, 5, 15⟩ (.am ⟨1998, 6, 30⟩) ⟨2000, 5, 16⟩ false = .nein ∧
    geltendmachungRechtzeitig (argKalender .offen) none ⟨1997, 5, 15⟩ (.am ⟨1998, 6, 30⟩) ⟨2000, 5, 16⟩ false = .nein := by
  decide +kernel

/-- **Fassung 1994, bei Befristung:** Vereinbarung am 10. Juni 1994, die drei Jahre enden am 10. Juni 1997. Endete das Mietverhältnis am 28. Februar
    1997, kommt die Verlängerung bis zum 10. Dezember 1997 in Betracht: Der Antrag am 10. November ist `offen`, auch wenn die Befristung nicht
    bekannt ist, am 15. Dezember verspätet. Endete es am 1. März 1997, gilt die Fassung 1997, die Frist ist am 10. November abgelaufen. -/
theorem geltendmachung_fassung_1994 :
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1994, 6, 10⟩ (.am ⟨1997, 2, 28⟩) ⟨1997, 11, 10⟩ false = .offen ∧
    geltendmachungRechtzeitig (argKalender .offen) none ⟨1994, 6, 10⟩ (.am ⟨1997, 2, 28⟩) ⟨1997, 11, 10⟩ false = .offen ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1994, 6, 10⟩ (.am ⟨1997, 2, 28⟩) ⟨1997, 12, 15⟩ false = .nein ∧
    geltendmachungRechtzeitig (argKalender .offen) (some true) ⟨1994, 6, 10⟩ (.am ⟨1997, 3, 1⟩) ⟨1997, 11, 10⟩ false = .nein ∧
    geltendmachungRechtzeitig (argKalender .offen) none ⟨1994, 6, 10⟩ (.am ⟨1997, 3, 1⟩) ⟨1997, 11, 10⟩ false = .nein := by
  decide +kernel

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
