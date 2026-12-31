import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Marke: Verbandsmarken und Gewährleistungsmarken (§§ 62 bis 67 MSchG 1970)

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 62 (`NOR40194832`), § 63 (`NOR40194833`), § 63a (`NOR40194838`), § 64 (`NOR40209588`), § 65 (`NOR40194835`), § 66 (`NOR40194836`), § 66a (`NOR40194839`), § 67 (`NOR40194837`).

Ergänzend gelesen (RIS, geltende Fassung vom 31. Dezember 2026): Patentgesetz 1970 (Gesetzesnummer `10002181`): § 117. MSchG §§ 30 (`NOR40209574`) und 33 (`NOR40209578`). EU (CELLAR, gelesen am 31. Dezember 2026): Richtlinie (EU) 2015/2436 Art 25 bis 36.

Zitate:
* **§ 62 Abs 1 MSchG:** „Verbände mit Rechtspersönlichkeit können Marken anmelden, die zur Kennzeichnung der Waren oder Dienstleistungen ihrer Mitglieder dienen sollen und zur Unterscheidung dieser Waren oder Dienstleistungen von denen anderer Unternehmen geeignet sind (Verbandsmarken).“
* **§ 63a Abs 2 MSchG:** „Eine Gewährleistungsmarke kann nur anmelden, wer keine gewerbliche Tätigkeit ausübt, die die Lieferung von Waren oder Dienstleistungen, für die eine Gewährleistung besteht, umfasst.“
* **§ 66 Abs 2 Satz 2 MSchG:** „Jedoch wird die Verbandsmarke nicht gelöscht, wenn der Löschungsantrag auf die Satzung gestützt ist und der Verband die Satzung so ändert, dass der Löschungsgrund nicht mehr besteht.“
* **§ 67 Abs 1 MSchG:** „Soweit in der Satzung nach § 63 nichts anderes bestimmt ist, kann ein zur Benutzung der Verbandsmarke berechtigtes Mitglied Klage wegen Verletzung der Verbandsmarke nur mit Zustimmung des Verbandes erheben.“
* **§ 117 PatG (sinngemäß, Inhalt):** Erlischt das Patent während des Verfahrens vor der Nichtigkeitsabteilung, ist das Verfahren mit Beschluss einzustellen, außer der Antragsteller beharrt unter Glaubhaftmachung eines rechtlichen Interesses auf der Durchführung.

Quelle aller Zitate: RIS, CC BY 4.0.

## Geltung

§§ 63, 63a und 65 bis 67 gelten in dieser Fassung seit 1. September 2017 (§ 81b Abs 3), § 64 seit 14. Jänner 2019 (§ 81c Abs 1). Gewährleistungsmarken gibt es seit dieser Novelle. Auf Löschungsanträge nach § 66, die vorher eingereicht wurden, ist die alte Fassung anzuwenden (§ 77e Abs 2): `kollektivLoeschung` antwortet dort offen. Welche Fassung für Anträge nach §§ 30 bis 34, 34a, 39 und 66 gilt, rechnet `MarkSchG.Uebergang.loeschungsFassung`. Die übrigen Funktionen haben keinen Tag und rechnen die heutige Fassung.

## Gebühren

Anmeldung und Erneuerung einer Verbands- oder Gewährleistungsmarke nach §§ 22 und 24 PAG: `MarkSchG.Schutzdauer.anmeldegebuehrCent` und `erneuerungsgebuehrCent` (450 Euro Anmeldung bis drei Klassen, 1 300 Euro Erneuerung).

## Rechtsprechung

Abfragen `ris.py judikatur "MSchG §N"` mit `--gericht Justiz`, je 31. Dezember 2026: § 62 drei Rechtssätze, § 67 einer, §§ 63 bis 66a je keiner unter der Norm. Volltextsuche ‚Verbandsmarke‘ (Justiz, Entscheidungstexte): 21 Treffer; VwGH ‚Verbandsmarke‘: keiner.

* RS0035067 (OGH 4 Ob 321/77, 1977): »Das Recht des Inhabers einer Markenlizenz, Markeneingriffe zu verfolgen ist jedenfalls dann zu bejahen, wenn der Inhaber der Linzenz vom Verband, dem das Recht an der Verbrandsmarke zusteht (§§ 62 ff MSchG 1970), ausdrücklich oder doch schlüssig zur Verfolgung des Markeneingriffes und der sich daraus ergebenden Ansprüche ermächtigt wurde.« Schreibfehler im Original. Der Lizenznehmer ist nicht das Mitglied nach § 67 und hier nicht gerechnet.
* RS0067047 (OGH 4 Ob 321/77, 1977): »Der dem Mitglied entstandene Schaden ist (auch) als Schaden des Verbandes zu behandeln, den er selbst geltend machen kann, dessen Verfolgung er aber auch einem anderen, insbesondere dem betroffenen Mitglied, überlassen kann.« Passt zu § 67 Abs 2.
* OGH 4 Ob 237/17g (2018), Punkt 3.4: Eine als Individualmarke registrierte Marke, die nur die Einhaltung einer Produktspezifikation
  kontrolliert, erfüllt allenfalls die Voraussetzungen einer Verbandsmarke (§ 62 Abs 4), eine Umschreibung komme allerdings nicht in Betracht: Die Individualmarke kann nicht in eine Verbandsmarke umgeschrieben werden. Ältere Fassung. § 65 regelt die
  Übertragung einer Verbandsmarke, nicht diese Umwandlung.
* OGH 4 Ob 181/17x und 4 Ob 42/06i (im Volltext gelesen) sowie 4 Ob 168/20i (in Teilen) betreffen Verbands- oder Gütemarken, aber keine
  Frage der §§ 62 bis 67; nicht verwendet.
* OGH 4 Ob 119/01f (2001): auf Verbandsmarken sind die Vorschriften des MSchG entsprechend anzuwenden (§ 62 Abs 3); nur in dieser Fundstelle gelesen.

## Spannungen

### Heilung bei den Gründen des § 66 Abs 1

**Art:** Unionsrecht. **Wortlaut:** § 66 Abs 2 Satz 2 („Jedoch“) schließt an den Antrag auf die Satzung an (Satz 1); § 66a gleich. **Rechtsprechung:** keine gefunden. **Modell:** Art 35 lit c und Art 36 der Richtlinie (EU) 2015/2436 erlauben die Heilung bei der unzulässigen Satzungsänderung und beim satzungswidrig eingetragenen Zeichen, Art 35 lit a und b (keine Maßnahmen, Irreführung) nicht. Die Heilung steht in `satzungsLoeschungNach33`; bei Z 1 heilt nichts, bei Z 2 und 3 ist eine behobene, auf die Satzung gestützte Lage offen.

### Klagebeitritt des Berechtigten

**Art:** Unionsrecht. **Wortlaut:** § 67 sagt nichts dazu. **Rechtsprechung:** keine gefunden. **Modell:** Art 34 Abs 1 mit Art 25 Abs 4 der Richtlinie (EU) 2015/2436 lässt jeden zur Benutzung Berechtigten einer Klage des Verbands beitreten, um eigenen Schaden zu ersetzen zu verlangen; nicht gerechnet.

### § 66 ohne „über Antrag“

**Art:** Ergänzung. **Wortlaut:** „ist eine Verbandsmarke zu löschen“ (§ 66), dagegen „über Antrag zu löschen“ (§ 66a). **Rechtsprechung:** keine gefunden. **Modell:** § 77e Abs 2 spricht von Anträgen auf Löschung nach § 66; ohne Antrag antwortet `kollektivLoeschung` für die Verbandsmarke offen, für die Gewährleistungsmarke ausgeschlossen.

## Annahmen

* § 63 Abs 5 nennt „Unbeschadet § 62 und § 63 Abs. 1 und 2“: fehlt eine Angabe der Satzung oder die Eigenschaft des Anmelders, ist das ein eigener Abweisungsgrund. Ob das Patentamt zuvor zur Verbesserung auffordert (§ 20), ist nicht gerechnet.
* Die Satzungsänderung wirkt ab dem Tag der Eintragung des Hinweises (Lesart: dieser Tag selbst gehört dazu).

## Nicht modelliert

* @nicht-modelliert 10002180/p62/abs3/satz1: allgemeine sinngemäße Anwendung des Gesetzes; die einzelnen Regeln stehen in den anderen Modulen
* @nicht-modelliert 10002180/p62/abs3/satz2: verweist auf die Rechtswirkungen von § 4 Abs 2 und § 31 MSchG und § 9 Abs 3 UWG, die bei diesen Bestimmungen gerechnet werden
* @nicht-modelliert 10002180/p63/abs3/satz1: Vorlagepflicht ohne eigene Folge; die Wirkung regelt Satz 2
* @nicht-modelliert 10002180/p63/abs4: Einsicht steht jedermann frei, keine Voraussetzung
* @nicht-modelliert 10002180/p63a/abs4/satz1: Vorlagepflicht ohne eigene Folge; die Wirkung regelt Satz 2
* @nicht-modelliert 10002180/p63a/abs5: Einsicht steht jedermann frei, keine Voraussetzung
* @nicht-modelliert 10002180/p63a/abs6/satz1: allgemeine sinngemäße Anwendung des Gesetzes
* @nicht-modelliert 10002180/p64/abs1/satz1: Inhalt des Registers und der Bestätigung, Verwaltungsvorgang des Patentamts
* @nicht-modelliert 10002180/p64/abs1/z1: Vermerk im Register, Verwaltungsvorgang
* @nicht-modelliert 10002180/p64/abs1/z2: Vermerk im Register, Verwaltungsvorgang; Abs 2 für Gewährleistungsmarken sinngemäß
* Beschreibung, was die Satzung nach § 63a Abs 3 Z 1 bis 8 inhaltlich leisten muss: nur, ob jede Angabe vorhanden ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62 bis 67 MSchG 1970, § 117 PatG, RL (EU) 2015/2436 Art 34 bis 36, OGH RS0067047 | `marke_verband_anmeldung_beispiele`, `marke_kollektiv_loeschung_beispiele`, `marke_kollektiv_klage_beispiele`

namespace AustrianLawLean.MarkSchG.Kollektivmarken

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-- Seit diesem Tag gelten §§ 63 bis 67 in der heutigen Fassung (§ 81b Abs 3). -/
def fassung2017 : Datum := ⟨2017, 9, 1⟩

/-- Verbands- oder Gewährleistungsmarke. -/
inductive Art where
  | verband
  | gewaehrleistung
  deriving DecidableEq, Repr

/-! ## Anmeldung (§§ 62, 63, 63a) -/

/-- Wer eine Verbandsmarke anmelden will. -/
structure Verbandsanmelder where
  /-- Ein Verband mit Rechtspersönlichkeit, etwa ein eingetragener Verein. -/
  verbandMitRechtspersoenlichkeit : Wertung
  juristischePersonOeffentlichenRechts : Wertung
  /-- Die Marke soll Waren oder Dienstleistungen der Mitglieder kennzeichnen. -/
  fuerMitglieder : Wertung
  /-- Sie ist zur Unterscheidung von denen anderer Unternehmen geeignet. -/
  unterscheidungsgeeignet : Wertung
  deriving DecidableEq, Repr

/-- § 62 Abs 1 und 2: Kann diese Stelle die Marke als Verbandsmarke anmelden? Ausschlussgründe der §§ 4 und 7 und die Satzung sind
    dabei nicht geprüft.
    @key 10002180/p62/abs1
    @key 10002180/p62/abs2 -/
def verbandsanmeldungMoeglich (a : Verbandsanmelder) : Wertung :=
  und (oder a.verbandMitRechtspersoenlichkeit a.juristischePersonOeffentlichenRechts) (und a.fuerMitglieder a.unterscheidungsgeeignet)

/-- § 62 Abs 4 Satz 1: Hindert es die Marke, dass sie nur aus Angaben zur geografischen Herkunft besteht? Als Verbandsmarke nicht
    (Ausnahme von § 4 Abs 1 Z 4); sonst offen, weil § 4 Abs 2 (Verkehrsgeltung) offen bleibt.
    @key 10002180/p62/abs4/satz1 -/
def herkunftsangabeHindert (verbandsmarke : Bool) (nurHerkunftsangabe : Wertung) : Wertung :=
  if verbandsmarke then .nein
  else match nurHerkunftsangabe with
    | .nein => .nein
    | _ => .offen

/-- § 62 Abs 4 Satz 2: Kann der Inhaber der geografischen Verbandsmarke (oder ein klagsberechtigtes Mitglied) einem Dritten die
    Benutzung untersagen? Nicht, wenn sie den anständigen Gepflogenheiten entspricht oder der Dritte zur Benutzung der geografischen
    Bezeichnung berechtigt ist.
    @key 10002180/p62/abs4/satz2 -/
def herkunftsmarkeUntersagen (anstaendigeGepflogenheiten drittenBerechtigt : Wertung) : Anspruchsfolge :=
  ausgeschlossenWenn (oder anstaendigeGepflogenheiten drittenBerechtigt)

/-- Die Angaben der Verbandssatzung (§ 63 Abs 1 und 2). -/
structure Verbandssatzung where
  nameUndSitz : Wertung
  zweckUndVertretung : Wertung
  kreisDerBerechtigten : Wertung
  bedingungenMitSanktionen : Wertung
  rechteUndPflichtenBeiVerletzung : Wertung
  /-- Geografische Verbandsmarke (§ 62 Abs 4). -/
  herkunftsmarke : Bool
  /-- Jeder aus dem Gebiet, der die Bedingungen erfüllt, kann Mitglied werden (§ 63 Abs 2). -/
  beitrittOffen : Wertung
  deriving DecidableEq, Repr

/-- § 63 Abs 1 und 2: Enthält die Satzung alles Verlangte? Bei einer geografischen Marke zusätzlich der offene Beitritt.
    @key 10002180/p63/abs1/satz1
    @key 10002180/p63/abs1/z1
    @key 10002180/p63/abs1/z2
    @key 10002180/p63/abs1/z3
    @key 10002180/p63/abs1/z4
    @key 10002180/p63/abs1/z5
    @key 10002180/p63/abs2 -/
def Verbandssatzung.vollstaendig (s : Verbandssatzung) : Wertung :=
  und s.nameUndSitz (und s.zweckUndVertretung (und s.kreisDerBerechtigten (und s.bedingungenMitSanktionen
    (und s.rechteUndPflichtenBeiVerletzung (if s.herkunftsmarke then s.beitrittOffen else .ja)))))

/-- Die Markensatzung der Gewährleistungsmarke (§ 63a Abs 3). -/
structure Gewaehrsatzung where
  nameUndSitz : Wertung
  erklaerungNachAbs2 : Wertung
  wiedergabe : Wertung
  bereich : Wertung
  eigenschaften : Wertung
  bedingungenMitSanktionen : Wertung
  berechtigtePersonen : Wertung
  pruefungUndUeberwachung : Wertung
  deriving DecidableEq, Repr

/-- § 63a Abs 3: Enthält die Markensatzung alle acht Angaben?
    @key 10002180/p63a/abs3/satz1
    @key 10002180/p63a/abs3/z1
    @key 10002180/p63a/abs3/z2
    @key 10002180/p63a/abs3/z3
    @key 10002180/p63a/abs3/z4
    @key 10002180/p63a/abs3/z5
    @key 10002180/p63a/abs3/z6
    @key 10002180/p63a/abs3/z7
    @key 10002180/p63a/abs3/z8 -/
def Gewaehrsatzung.vollstaendig (s : Gewaehrsatzung) : Wertung :=
  und s.nameUndSitz (und s.erklaerungNachAbs2 (und s.wiedergabe (und s.bereich (und s.eigenschaften
    (und s.bedingungenMitSanktionen (und s.berechtigtePersonen s.pruefungUndUeberwachung))))))

/-- Was die Gewährleistungsmarke ist (§ 63a Abs 1 und 2). -/
structure Gewaehrzeichen where
  beiAnmeldungBezeichnet : Bool
  /-- Geeignet, Waren mit gewährleisteten Eigenschaften (Material, Herstellung, Qualität, Genauigkeit) zu unterscheiden. -/
  unterscheidetNachGewaehr : Wertung
  /-- Gewährleistet (auch) die geografische Herkunft. -/
  gewaehrleistetHerkunft : Wertung
  /-- Der Anmelder liefert selbst gewerblich Waren oder Dienstleistungen der gewährleisteten Art. -/
  anmelderLiefertSelbst : Wertung
  deriving DecidableEq, Repr

/-- § 63a Abs 1 und 2: Kann so eine Gewährleistungsmarke angemeldet werden? Die geografische Herkunft ist als Eigenschaft
    ausgenommen. Ausschlussgründe der §§ 4 und 7 und die Satzung sind nicht geprüft.
    @key 10002180/p63a/abs1
    @key 10002180/p63a/abs2 -/
def gewaehrleistungAnmeldungMoeglich (z : Gewaehrzeichen) : Wertung :=
  und (ofBool z.beiAnmeldungBezeichnet)
    (und z.unterscheidetNachGewaehr (und (nicht z.gewaehrleistetHerkunft) (nicht z.anmelderLiefertSelbst)))

/-- § 63 Abs 3 Satz 2 und § 63a Abs 4 Satz 2: Wirkt die Satzungsänderung am Tag `am`? Erst, wenn der Hinweis auf die Änderung im
    Markenregister eingetragen ist (`hinweisEingetragen`).
    @key 10002180/p63/abs3/satz2
    @key 10002180/p63a/abs4/satz2 -/
def satzungsaenderungWirksam (hinweisEingetragen : Option Datum) (am : Datum) : Wertung :=
  match hinweisEingetragen with
  | none => .nein
  | some e => ofBool (Datum.le e am)

/-- § 63 Abs 5 und § 63a Abs 7: Liegt ein Abweisungsgrund für die Anmeldung oder die Satzungsänderung vor? Bei unvollständiger
    Satzung oder unzulässigem Anmelder (`anmelderUndSatzungOk` nein), Verstoß gegen öffentliche Ordnung oder gute Sitten oder
    Irreführungsgefahr über Charakter oder Bedeutung der Marke. Die Gründe des § 4 kommen hinzu.
    @key 10002180/p63/abs5/satz1
    @key 10002180/p63/abs5/z1
    @key 10002180/p63/abs5/z2
    @key 10002180/p63a/abs7/satz1
    @key 10002180/p63a/abs7/z1
    @key 10002180/p63a/abs7/z2 -/
def satzungsAbweisung (anmelderUndSatzungOk sittenwidrig irrefuehrend : Wertung) : Anspruchsfolge :=
  folgtWenn (oder (nicht anmelderUndSatzungOk) (oder sittenwidrig irrefuehrend))

/-! ## Benutzung und Übertragung (§§ 63a Abs 6, 65, 66 Abs 3) -/

/-- § 63a Abs 6 Satz 2 und § 66 Abs 3: Zählt die Benutzung durch eine Person, die nach der Satzung berechtigt ist, als Benutzung im
    Sinn des § 33a? Ja, wenn sie ernsthaft ist; sonst sagt die Vorschrift nichts.
    @key 10002180/p63a/abs6/satz2
    @key 10002180/p66/abs3 -/
def benutzungDurchBerechtigte (nachSatzungBerechtigt ernsthaft : Wertung) : Anspruchsfolge :=
  folgtWenn (und nachSatzungBerechtigt ernsthaft)

/-- § 65: Steht der Umschreibung etwas entgegen? Verbandsmarken gehen nur an Verbände im Sinn des § 62 Abs 1 oder 2,
    Gewährleistungsmarken nur an Rechtsträger nach § 63a Abs 2 (`erwerberTauglich`); die Satzung muss beiliegen (`satzungBeigefuegt`: eine
    Satzung gemäß § 63 bzw. § 63a, eine unvollständige genügt nicht); bei der
    Gewährleistungsmarke darf kein Abweisungsgrund nach § 63a Abs 7 bestehen. `nichtAusDieser`: § 65 steht nicht entgegen, die
    allgemeinen Voraussetzungen (§§ 11, 28) sind nicht geprüft.
    @key 10002180/p65/abs1/satz1
    @key 10002180/p65/abs1/satz2
    @key 10002180/p65/abs2/satz1
    @key 10002180/p65/abs2/satz2 -/
def umschreibungSperre (art : Art) (erwerberTauglich : Wertung) (satzungBeigefuegt : Bool) (abweisungsgrund : Wertung) :
    Anspruchsfolge :=
  let grund := match art with
    | .verband => Wertung.nein
    | .gewaehrleistung => abweisungsgrund
  ausgeschlossenWenn (oder (nicht erwerberTauglich) (oder (ofBool (!satzungBeigefuegt)) grund))

/-! ## Löschung (§§ 66, 66a) -/

/-- Die besonderen Löschungsgründe. -/
inductive Grund where
  /-- § 66 Abs 1 Z 1: Der Verband besteht nicht mehr. § 66a Abs 1 Z 1: Der Inhaber erfüllt § 63a Abs 2 nicht mehr. -/
  | inhaberUngeeignet (feststeht : Wertung)
  /-- Z 2: keine angemessenen Maßnahmen gegen satzungswidrige Benutzung. -/
  | keineMassnahmen (feststeht : Wertung)
  /-- Z 3: Benutzung durch Berechtigte, die eine Irreführungsgefahr begründet. -/
  | irrefuehrendeBenutzung (feststeht : Wertung)
  /-- Keiner der drei Gründe. -/
  | keiner
  deriving DecidableEq, Repr

/-- Liegt der Grund vor? -/
def Grund.wertung : Grund → Wertung
  | .inhaberUngeeignet w | .keineMassnahmen w | .irrefuehrendeBenutzung w => w
  | .keiner => .nein

/-- §§ 66, 66a Abs 1: Ist die Marke wegen eines der drei Gründe zu löschen? Die sonstigen Löschungsgründe (§§ 30 bis 34) bleiben
    daneben. Heilung (Abs 2 Satz 2 „Jedoch“) schließt an den Antrag auf die Satzung an (Abs 2 Satz 1, `satzungsLoeschungNach33`); bei
    den Gründen des Abs 1: Z 1 (Inhaber besteht nicht mehr oder erfüllt § 63a Abs 2 nicht) heilt eine Satzungsänderung nie; bei Z 2
    (keine Maßnahmen) und Z 3 (irreführende Benutzung) ist es offen, wenn der Antrag auf die Satzung gestützt und der Grund durch die
    Änderung behoben ist (Art 35 lit a und b Richtlinie (EU) 2015/2436 kennen keine Heilung, der Wortlaut des § 66 Abs 2 schließt sie
    nicht ausdrücklich aus). Ohne Antrag: bei der Gewährleistungsmarke ausgeschlossen („über Antrag“), bei der Verbandsmarke offen
    (Kopf). Anträge vor dem 1. September 2017: offen (§ 77e Abs 2). Das Erlöschen während des Verfahrens rechnet `verfahrenEinstellen`.
    @key 10002180/p66/abs1/satz1
    @key 10002180/p66/abs1/z1
    @key 10002180/p66/abs1/z2
    @key 10002180/p66/abs1/z3
    @key 10002180/p66a/abs1/satz1
    @key 10002180/p66a/abs1/z1
    @key 10002180/p66a/abs1/z2
    @key 10002180/p66a/abs1/z3
    @key 10002180/p77e/abs2 -/
def kollektivLoeschung (art : Art) (antrag : Option Datum) (g : Grund) (aufSatzungGestuetzt : Bool) (durchAenderungBehoben : Wertung) :
    Anspruchsfolge :=
  let heilbar : Bool := match g with
    | .keineMassnahmen _ | .irrefuehrendeBenutzung _ => aufSatzungGestuetzt && durchAenderungBehoben != .nein
    | _ => false
  let ergebnis : Anspruchsfolge := match g.wertung with
    | .ja => if heilbar then .offen else .besteht
    | .offen => .offen
    | .nein => .nichtAusDieser
  match antrag with
  | some t => if Datum.lt t fassung2017 then .offen else ergebnis
  | none => match art with
    | .gewaehrleistung => .ausgeschlossen
    | .verband => .offen

/-- Seit diesem Tag sind Anträge auf Grund der Novelle 2018 nur auf §§ 1 oder 4 in Verbindung mit § 33 zu stützen, soweit die Marke
    vorher registriert war (§ 77f Abs 2). -/
def fassung2019 : Datum := ⟨2019, 1, 14⟩

/-- § 66 Abs 2 Satz 1 und 2 und § 66a Abs 2 Satz 1 und 2: Löschung wegen eines Amtsgrundes in der Satzung nach § 33 (Antrag von
    jedermann). Ändert der Inhaber die Satzung so, dass der Grund nicht mehr besteht, wird nicht gelöscht. Anträge vor dem
    1. September 2017: offen. Ab dem 14. Jänner 2019 gegen eine früher registrierte Marke: offen, weil § 77f Abs 2 Anträge nach § 33
    gegen solche Marken auf §§ 1 oder 4 beschränkt und das Verhältnis zur Satzung nicht geklärt ist.
    @key 10002180/p66/abs2/satz1
    @key 10002180/p66/abs2/satz2
    @key 10002180/p66a/abs2/satz1
    @key 10002180/p66a/abs2/satz2 -/
def satzungsLoeschungNach33 (antrag registriert : Datum) (amtsgrundInDerSatzung durchAenderungBehoben : Wertung) : Anspruchsfolge :=
  if Datum.lt antrag fassung2017 then .offen
  else match und amtsgrundInDerSatzung (nicht durchAenderungBehoben) with
    | .nein => if amtsgrundInDerSatzung = .nein then .nichtAusDieser else .ausgeschlossen
    | w => if Datum.le fassung2019 antrag && Datum.lt registriert fassung2019 then .offen
      else if w = .ja then .besteht else .offen

/-- § 66 Abs 2 Satz 3 und § 66a Abs 2 Satz 3 mit § 117 PatG: Ist das Verfahren mit Beschluss einzustellen, weil die Marke während des
    Verfahrens erloschen ist? Nicht, wenn der Antragsteller ein rechtliches Interesse glaubhaft macht und auf der Durchführung beharrt.
    @key 10002180/p66/abs2/satz3
    @key 10002180/p66a/abs2/satz3 -/
def verfahrenEinstellen (markeErloschen : Bool) (interesseGlaubhaft : Wertung) (beharrt : Bool) : Wertung :=
  und (ofBool markeErloschen) (nicht (und (ofBool beharrt) interesseGlaubhaft))

/-! ## Klage (§ 67) -/

/-- § 67 Abs 1 und 3: Kann ein zur Benutzung berechtigtes Mitglied selbst wegen Verletzung klagen? Mit Zustimmung des Verbandes
    steht § 67 nicht entgegen; ohne Zustimmung nur, wenn die Satzung etwas anderes bestimmt (`satzungErlaubt`).
    @key 10002180/p67/abs1
    @key 10002180/p67/abs3 -/
def mitgliedsKlageSperre (zustimmung satzungErlaubt : Wertung) : Anspruchsfolge :=
  ausgeschlossenWenn (und (nicht zustimmung) (nicht satzungErlaubt))

/-- § 67 Abs 2: Kann der Verband im Namen der berechtigten Mitglieder Entschädigung verlangen? Für einen den Mitgliedern entstandenen
    Schaden aus unbefugter Benutzung. Die Höhe richtet sich nach § 53, der hier nicht gerechnet ist.
    @key 10002180/p67/abs2 -/
def verbandVerlangtEntschaedigung (unbefugteBenutzung schadenDerMitglieder : Wertung) : Anspruchsfolge :=
  folgtWenn (und unbefugteBenutzung schadenDerMitglieder)

/-! ## Sätze -/

/-- Ein rechtsfähiger Verein, dessen Marke den Mitgliedern dienen und unterscheiden kann, kann anmelden; ohne Rechtspersönlichkeit nur
    als Körperschaft öffentlichen Rechts. -/
def verein : Verbandsanmelder := ⟨.ja, .nein, .ja, .ja⟩

def satzung : Verbandssatzung := ⟨.ja, .ja, .ja, .ja, .ja, false, .nein⟩

theorem marke_verband_anmeldung_beispiele :
    verbandsanmeldungMoeglich verein = .ja ∧ verbandsanmeldungMoeglich { verein with verbandMitRechtspersoenlichkeit := .nein } = .nein ∧
    verbandsanmeldungMoeglich { verein with verbandMitRechtspersoenlichkeit := .nein, juristischePersonOeffentlichenRechts := .ja } = .ja ∧
    verbandsanmeldungMoeglich { verein with fuerMitglieder := .nein } = .nein ∧
    verbandsanmeldungMoeglich { verein with unterscheidungsgeeignet := .offen } = .offen ∧
    satzung.vollstaendig = .ja ∧ ({ satzung with herkunftsmarke := true } : Verbandssatzung).vollstaendig = .nein ∧
    ({ satzung with herkunftsmarke := true, beitrittOffen := .ja } : Verbandssatzung).vollstaendig = .ja ∧
    ({ satzung with nameUndSitz := .nein } : Verbandssatzung).vollstaendig = .nein ∧
    ({ satzung with zweckUndVertretung := .nein } : Verbandssatzung).vollstaendig = .nein ∧
    ({ satzung with kreisDerBerechtigten := .nein } : Verbandssatzung).vollstaendig = .nein ∧
    ({ satzung with bedingungenMitSanktionen := .nein } : Verbandssatzung).vollstaendig = .nein ∧
    ({ satzung with rechteUndPflichtenBeiVerletzung := .nein } : Verbandssatzung).vollstaendig = .nein ∧
    herkunftsangabeHindert true .ja = .nein ∧ herkunftsangabeHindert false .ja = .offen ∧
    herkunftsangabeHindert false .nein = .nein ∧ herkunftsmarkeUntersagen .ja .nein = .ausgeschlossen ∧
    herkunftsmarkeUntersagen .nein .ja = .ausgeschlossen ∧ herkunftsmarkeUntersagen .nein .nein = .nichtAusDieser := by decide

def guetezeichen : Gewaehrzeichen := ⟨true, .ja, .nein, .nein⟩

def gewaehrSatzung : Gewaehrsatzung := ⟨.ja, .ja, .ja, .ja, .ja, .ja, .ja, .ja⟩

theorem marke_gewaehrleistung_anmeldung_beispiele :
    gewaehrleistungAnmeldungMoeglich guetezeichen = .ja ∧
    gewaehrleistungAnmeldungMoeglich { guetezeichen with beiAnmeldungBezeichnet := false } = .nein ∧
    gewaehrleistungAnmeldungMoeglich { guetezeichen with unterscheidetNachGewaehr := .nein } = .nein ∧
    gewaehrleistungAnmeldungMoeglich { guetezeichen with gewaehrleistetHerkunft := .ja } = .nein ∧
    gewaehrleistungAnmeldungMoeglich { guetezeichen with anmelderLiefertSelbst := .ja } = .nein ∧
    gewaehrSatzung.vollstaendig = .ja ∧ ({ gewaehrSatzung with nameUndSitz := .nein } : Gewaehrsatzung).vollstaendig = .nein ∧
    ({ gewaehrSatzung with erklaerungNachAbs2 := .nein } : Gewaehrsatzung).vollstaendig = .nein ∧
    ({ gewaehrSatzung with wiedergabe := .nein } : Gewaehrsatzung).vollstaendig = .nein ∧
    ({ gewaehrSatzung with bereich := .nein } : Gewaehrsatzung).vollstaendig = .nein ∧
    ({ gewaehrSatzung with eigenschaften := .nein } : Gewaehrsatzung).vollstaendig = .nein ∧
    ({ gewaehrSatzung with bedingungenMitSanktionen := .nein } : Gewaehrsatzung).vollstaendig = .nein ∧
    ({ gewaehrSatzung with berechtigtePersonen := .nein } : Gewaehrsatzung).vollstaendig = .nein ∧
    ({ gewaehrSatzung with pruefungUndUeberwachung := .nein } : Gewaehrsatzung).vollstaendig = .nein := by decide

theorem marke_satzung_und_uebertragung_beispiele :
    satzungsaenderungWirksam none ⟨2030, 1, 1⟩ = .nein ∧ satzungsaenderungWirksam (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ = .ja ∧
    satzungsaenderungWirksam (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ = .nein ∧
    satzungsAbweisung .nein .nein .nein = .besteht ∧ satzungsAbweisung .ja .ja .nein = .besteht ∧
    satzungsAbweisung .ja .nein .ja = .besteht ∧ satzungsAbweisung .ja .nein .nein = .nichtAusDieser ∧
    satzungsAbweisung .offen .nein .nein = .offen ∧
    benutzungDurchBerechtigte .ja .ja = .besteht ∧ benutzungDurchBerechtigte .nein .ja = .nichtAusDieser ∧
    benutzungDurchBerechtigte .ja .nein = .nichtAusDieser ∧
    umschreibungSperre .verband .ja true .ja = .nichtAusDieser ∧ umschreibungSperre .verband .nein true .nein = .ausgeschlossen ∧
    umschreibungSperre .verband .ja false .nein = .ausgeschlossen ∧ umschreibungSperre .gewaehrleistung .ja true .ja = .ausgeschlossen ∧
    umschreibungSperre .gewaehrleistung .ja true .nein = .nichtAusDieser := by decide

theorem marke_kollektiv_loeschung_beispiele :
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) (.inhaberUngeeignet .ja) false .nein = .besteht ∧
    kollektivLoeschung .gewaehrleistung (some ⟨2026, 3, 2⟩) (.keineMassnahmen .ja) false .nein = .besteht ∧
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) (.irrefuehrendeBenutzung .offen) false .nein = .offen ∧
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) .keiner false .nein = .nichtAusDieser ∧
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) (.keineMassnahmen .ja) true .ja = .offen ∧
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) (.keineMassnahmen .ja) false .ja = .besteht ∧
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) (.keineMassnahmen .ja) true .nein = .besteht ∧
    kollektivLoeschung .verband none (.inhaberUngeeignet .ja) false .nein = .offen ∧
    kollektivLoeschung .gewaehrleistung none (.inhaberUngeeignet .ja) false .nein = .ausgeschlossen ∧
    kollektivLoeschung .verband (some ⟨2017, 8, 31⟩) (.inhaberUngeeignet .ja) false .nein = .offen ∧
    kollektivLoeschung .verband (some ⟨2017, 9, 1⟩) (.inhaberUngeeignet .ja) false .nein = .besteht ∧
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) (.inhaberUngeeignet .ja) true .ja = .besteht ∧
    kollektivLoeschung .gewaehrleistung (some ⟨2026, 3, 2⟩) (.irrefuehrendeBenutzung .ja) true .ja = .offen ∧
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) (.keineMassnahmen .ja) true .offen = .offen ∧
    kollektivLoeschung .verband (some ⟨2026, 3, 2⟩) (.irrefuehrendeBenutzung .ja) false .ja = .besteht ∧
    satzungsLoeschungNach33 ⟨2018, 3, 2⟩ ⟨2018, 1, 2⟩ .ja .nein = .besteht ∧ satzungsLoeschungNach33 ⟨2018, 3, 2⟩ ⟨2018, 1, 2⟩ .ja .ja = .ausgeschlossen ∧
    satzungsLoeschungNach33 ⟨2018, 3, 2⟩ ⟨2018, 1, 2⟩ .ja .offen = .offen ∧ satzungsLoeschungNach33 ⟨2018, 3, 2⟩ ⟨2018, 1, 2⟩ .nein .nein = .nichtAusDieser ∧
    satzungsLoeschungNach33 ⟨2018, 3, 2⟩ ⟨2018, 1, 2⟩ .offen .nein = .offen ∧ satzungsLoeschungNach33 ⟨2017, 8, 31⟩ ⟨2010, 1, 2⟩ .ja .nein = .offen ∧
    satzungsLoeschungNach33 ⟨2017, 9, 1⟩ ⟨2010, 1, 2⟩ .ja .nein = .besteht ∧ satzungsLoeschungNach33 ⟨2019, 1, 13⟩ ⟨2018, 1, 2⟩ .ja .nein = .besteht ∧
    satzungsLoeschungNach33 ⟨2019, 1, 14⟩ ⟨2019, 1, 13⟩ .ja .nein = .offen ∧ satzungsLoeschungNach33 ⟨2019, 1, 14⟩ ⟨2019, 1, 14⟩ .ja .nein = .besteht ∧
    satzungsLoeschungNach33 ⟨2026, 3, 2⟩ ⟨2018, 1, 2⟩ .ja .ja = .ausgeschlossen ∧
    verfahrenEinstellen true .ja true = .nein ∧ verfahrenEinstellen true .ja false = .ja ∧ verfahrenEinstellen true .nein true = .ja ∧
    verfahrenEinstellen false .nein false = .nein := by decide

theorem marke_kollektiv_klage_beispiele :
    mitgliedsKlageSperre .ja .nein = .nichtAusDieser ∧ mitgliedsKlageSperre .nein .ja = .nichtAusDieser ∧
    mitgliedsKlageSperre .nein .nein = .ausgeschlossen ∧ mitgliedsKlageSperre .nein .offen = .offen ∧
    verbandVerlangtEntschaedigung .ja .ja = .besteht ∧ verbandVerlangtEntschaedigung .ja .nein = .nichtAusDieser ∧
    verbandVerlangtEntschaedigung .nein .ja = .nichtAusDieser := by decide

end AustrianLawLean.MarkSchG.Kollektivmarken
