import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MarkSchG.Verletzung

/-!
# Marke: Beseitigung, Geldansprüche, Haftung des Unternehmers, Auskunft (§§ 51 Abs 2, 52, 53 Abs 4 und 5, 54, 55, 55a MSchG 1970)

Unterlassung und angemessenes Entgelt, Schadenersatz und Gewinnherausgabe (§§ 51 Abs 1, 53 Abs 1 bis 3) stehen in `MarkSchG.Verletzung`.

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 51 (`NOR40209584`), § 52 (`NOR12041091`), § 53 (`NOR12041092`), § 54 (`NOR40059564`), § 55 (`NOR12041094`), § 55a (`NOR40078576`).

Ergänzend gelesen (RIS, geltende Fassung vom 31. Dezember 2026): Patentgesetz 1970 (Gesetzesnummer `10002181`): § 119 (`NOR40152626`), § 149 (`NOR12028803`), § 151 (`NOR12028805`).

Zitate:
* **§ 51 Abs 2 MSchG:** „Abs. 1 gilt sinngemäß für einen Anspruchsberechtigten nach § 30a.“
* **§ 52 Abs 2 MSchG:** „Der Verletzte kann insbesondere verlangen, daß auf Kosten des Verletzers die markenverletzenden Gegenstände sowie etwa vorhandene Vorräte von nachgemachten Marken (Eingriffgegenstände) vernichtet und die ausschließlich oder vorzugsweise zur Herstellung markenverletzender Gegenstände dienlichen Werkzeuge, Vorrichtungen und anderen Hilfsmittel (Eingriffsmittel) für diesen Zweck unbrauchbar gemacht werden, soweit dadurch nicht in dingliche Rechte Dritter eingegriffen wird.“
* **§ 52 Abs 5 MSchG:** „Kann der gesetzwidrige Zustand auf eine andere als die im Abs. 2 bezeichnete, mit keiner oder mit einer geringeren Wertvernichtung verbundene Art, beseitigt werden, so kann der Verletzte nur Maßnahmen dieser Art begehren.“ „Das bloße Entfernen der Marke von der Ware genügt allerdings nur, wenn eine andere Vorgehensweise zu unverhältnismäßigen Härten für den Verletzer führen würde.“
* **§ 53 Abs 4 MSchG:** „Der Verletzte hat auch Anspruch auf eine angemessene Entschädigung für die in keinem Vermögensschaden bestehenden Nachteile, die er durch die schuldhafte Markenverletzung erlitten hat, soweit dies in den besonderen Umständen des Falles begründet ist.“
* **§ 54 Abs 1 MSchG:** „Der Inhaber eines Unternehmens kann auf Unterlassung (§ 51) geklagt werden, wenn eine Markenverletzung im Betrieb seines Unternehmens von einem Bediensteten oder Beauftragten begangen wird oder droht.“
* **§ 54 Abs 2 MSchG:** „Wird die einen Anspruch auf angemessenes Entgelt begründende Markenverletzung im Betrieb eines Unternehmens von einem Bediensteten oder Beauftragten begangen, so trifft die Pflicht zur Zahlung des Entgelts (§ 53 Abs. 1), zur Rechnungslegung (§ 55) und zur Auskunft (§ 55a) nur den Inhaber des Unternehmens, es sei denn, dass dieser von der Markenverletzung weder wusste noch daraus einen Vorteil erlangt hat.“
* **§ 54 Abs 3 MSchG:** „Wird eine Markenverletzung im Betrieb eines Unternehmens von einem Bediensteten oder Beauftragten begangen, so haftet, unbeschadet der Haftung dieser Personen, der Inhaber des Unternehmens nach § 53 Abs. 2 bis 4, wenn ihm die Markenverletzung bekannt war oder bekannt sein musste.“
* **§ 55 MSchG:** „Im übrigen gilt § 119 Abs. 2 (Ausschluß der Öffentlichkeit), § 149 (Urteilsveröffentlichung), § 151 (Rechnungslegung) und § 154 (Verjährung) des Patentgesetzes 1970, BGBl. Nr. 259, sinngemäß.“
* **§ 149 Abs 1 PatG:** „Wird auf Unterlassung oder Beseitigung geklagt, so hat das Gericht der obsiegenden Partei, wenn diese daran ein berechtigtes Interesse hat, auf Antrag die Befugnis zuzusprechen, das Urteil in einer nach § 409 Abs. 2 ZPO zu bestimmenden Frist auf Kosten des Gegners zu veröffentlichen.“
* **§ 149 Abs 2 PatG:** „Dieser Antrag ist spätestens vier Wochen nach Rechtskraft des Urteils zu stellen.“
* **§ 151 PatG:** „Wenn sich dabei ein höherer Betrag als aus der Rechnungslegung ergibt, sind die Kosten der Prüfung vom Verletzer zu tragen.“
* **§ 55a Abs 1 MSchG:** „Wer in einer der ihm aus einer Marke zustehenden Befugnisse verletzt worden ist, kann Auskunft über den Ursprung und die Vertriebswege der rechtsverletzenden Waren und Dienstleistungen verlangen, sofern dies nicht unverhältnismäßig im Vergleich zur Schwere der Verletzung wäre und nicht gegen gesetzliche Verschwiegenheitspflichten verstoßen würde“.

Quelle aller Zitate: RIS, CC BY 4.0.

## Geltung

§ 51 Abs 2 gilt seit 14. Jänner 2019 (§ 81c Abs 1); auf früher eingebrachte Klagen ist der III. Abschnitt in der alten Fassung anzuwenden (§ 77f Abs 4): `unterlassungNach30a` antwortet dort offen. Die übrigen Funktionen haben keinen Klagstag und rechnen nur die heutige Fassung. §§ 52 und 53 gehen auf die Novelle 1999 zurück; § 54 Abs 2 und 3 und § 55a wurden später neu gefasst (§§ 81 Abs 6, 81a Abs 2). Für ältere Fälle sind die Funktionen nicht zu verwenden.

## Rechtsprechung

Abfrage `ris.py judikatur "MSchG §N" --gericht Justiz` für §§ 52 bis 55a (erste zehn Treffer je Paragraph). Entscheidungen im Volltext gelesen: 4Ob210/03s (§ 52), 17Ob9/09m (§ 54), 4Ob170/15a (§ 55a).
* **RS0118283 (OGH 4Ob210/03s):** »Der Vernichtungsanspruch kann nur verneint werden, wenn eine andere Beseitigungsmöglichkeit besteht und die anderen Maßnahmen dem Markeninhaber auch zumutbar sind.« Im Modell ein milderes Mittel und seine Zumutbarkeit (`vernichtung`).
* **RS0125255 (OGH 17Ob9/09m):** »Die Haftung des Unternehmers nach § 54 Abs 1 MSchG findet ihre Grenze dort, wo dem Unternehmer das Handeln seiner Hilfspersonen in keiner Weise zugute kommen und er daraus überhaupt keinen Vorteil ziehen kann.« Im Modell ein Privatgeschäft ohne Vorteil und Billigung (`Tat54.privatgeschaeft`).
* **RS0120905 (OGH):** »Inhaber des Unternehmens ist die natürliche oder juristische Person, die das Unternehmen kraft eigenen Rechts und im eigenen Namen betreibt.«
* **RS0130521 (OGH 4Ob170/15a):** »Ist keine Erschöpfung des Markenrechts eingetreten, besteht der Auskunftsanspruch nach § 55a MSchG grundsätzlich auch beim Vertrieb von Originalware.« Der Anspruch kann bei einmaligem Verstoß ohne schwere wirtschaftliche Folgen und Gefahr der Marktabschottung unverhältnismäßig sein; das ist die Eingabe `unverhaeltnismaessig`.
* **RS0067054 (OGH):** »Der Rechnungslegungsanspruch besteht grundsätzlich unabhängig von einem Verschulden des Verletzers.«
* **RS0124707 (OGH 17Ob40/08v, als Rechtssatz):** »Wird eine Markenrechtsverletzung im Betrieb eines Unternehmens begangen, so ist ein Mitarbeiter oder Beauftragter dieses Unternehmens, der nach § 53 Abs 2 MSchG in Anspruch genommen wird, nur dann zur Rechnungslegung nach § 55 MSchG iVm § 151 PatentG verpflichtet, wenn ihn ein Verschulden an der Markenrechtsverletzung trifft und der Verletzte schlüssig behauptet, dass ein Schadenersatzanspruch von einer Rechnungslegung abhängt und/oder dass der Beklagte selbst einen Gewinn aus der Markenrechtsverletzung gezogen hat.« Gerechnet in `rechnungslegung`; im zweiten Fall beschränkt auf den eigenen Gewinn (nicht gerechnet).
* Auskunft des Mitarbeiters: § 54 Abs 2 geht § 55a Abs 1 vor (`auskunft`, Eingabe `nach54`). Trifft die Pflicht den Inhaber nicht (weder Wissen noch Vorteil), bleibt der Mitarbeiter als Verletzer verpflichtet.

## Spannungen

### § 52 Abs 5: Zumutbarkeit des milderen Mittels
**Art:** Einschränkung.
**Wortlaut:** Kann der Zustand auf eine schonendere Art beseitigt werden, kann der Verletzte „nur Maßnahmen dieser Art begehren“.
**Rechtsprechung:** RS0118283 verlangt zusätzlich, dass die andere Maßnahme dem Markeninhaber zumutbar ist.
**Modell:** `vernichtung` folgt der Rechtsprechung; `vernichtung_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Annahmen:** Ob ein Mittel milder und zumutbar ist, ob Nachteile ohne Vermögensschaden eingetreten sind und Umstände eine Entschädigung begründen, ob die Auskunft unverhältnismäßig wäre und ob ein berechtigtes Interesse an der Veröffentlichung besteht, sind Wertungen. `privatgeschaeft` heißt Privatgeschäft ohne Vorteil und Billigung des Inhabers.

## Nicht modelliert

* Zollbeschlagnahme (Verordnung (EU) Nr. 608/2013, Art 23 und 26 gelesen): Waren im Verdacht einer Verletzung können ohne Urteil vernichtet werden; Schweigen gegenüber den Zollbehörden kann als Zustimmung gelten (§ 3 Produktpirateriegesetz 2020, `ProdPiratG2020.Kosten.vernichtungFiktion`; Fristen nach `ProdPiratG2020.Kosten.widerspruchsfristArbeitstage`). Antrag, Rechteinhaber-Erklärung und Klage nach Art 23 sind hier nicht gerechnet. Die Ansprüche dieses Moduls sind damit nicht abschließend.
* Abmahnkosten: im MSchG nicht geregelt.
* @nicht-modelliert 10002180/p52/abs1: Grundsatz; die Maßnahmen rechnen `vernichtung` und `markeEntfernenGenuegt`
* Rechnungslegung im Fall des Gewinns eines Mitarbeiters: Sie ist dann auf den eigenen Gewinn beschränkt (RS0124707); die Art und der Umfang der Rechnungslegung.
* @nicht-modelliert 10002180/p55/t1: Verweisung; § 149 und § 151 PatG rechnen `urteilsveroeffentlichung`, `rechnungslegung` und `pruefkostenTraegtVerletzer`, § 154 `MarkSchG.Durchsetzung`, § 119 Abs 2 `oeffentlichkeitAusschluss`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 52, 53, 54, 55, 55a MSchG 1970, § 151 PatG, OGH RS0118283, RS0125255, RS0124707 | `marke_vernichtung_beispiele`, `vernichtung_wortlaut_und_rechtsprechung`, `marke_unternehmerhaftung_beispiele`, `marke_auskunft_beispiele`

namespace AustrianLawLean.MarkSchG.Ansprueche

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Ergebnis einer Anspruchsfrage. -/
inductive Anspruchsfolge where
  /-- Die Voraussetzungen der Vorschrift sind erfüllt. -/
  | besteht
  /-- Die Vorschrift schließt den Anspruch aus. -/
  | ausgeschlossen
  /-- Diese Vorschrift trägt den Anspruch nicht; über andere Grundlagen ist nichts gesagt. -/
  | nichtAusDieser
  | offen
  deriving DecidableEq, Repr

/-- Eine Folge, die eintritt, wenn die Voraussetzung erfüllt ist (kein Umkehrschluss). -/
def folgtWenn : Wertung → Anspruchsfolge
  | .ja => .besteht
  | .nein => .nichtAusDieser
  | .offen => .offen

/-- Ein Ausschluss: `ausgeschlossen`, wenn die Voraussetzung erfüllt ist. -/
def ausgeschlossenWenn : Wertung → Anspruchsfolge
  | .ja => .ausgeschlossen
  | .nein => .nichtAusDieser
  | .offen => .offen

/-- § 51 Abs 2: Unterlassung für den Anspruchsberechtigten nach § 30a (etwa den Inhaber, dessen Agent die Marke auf sich registriert
    hat). Ohne Verletzung und ohne Besorgnis einer solchen gibt es nichts (Abs 1); Klagen vor dem 14. Jänner 2019 sind offen.
    @key 10002180/p51/abs2 -/
def unterlassungNach30a (klage : Datum) (berechtigtNach30a : Wertung) (verletzt zuBesorgen : Bool) : Anspruchsfolge :=
  if Datum.lt klage ⟨2019, 1, 14⟩ then .offen
  else if Verletzung.unterlassungsklage verletzt zuBesorgen then folgtWenn berechtigtNach30a else .nichtAusDieser

/-! ## § 52: Beseitigung -/

/-- Was beseitigt werden soll. -/
inductive Gegenstand where
  /-- Markenverletzende Ware oder Vorrat an nachgemachten Marken (Eingriffsgegenstand). -/
  | eingriffsgegenstand
  /-- Werkzeug oder Vorrichtung; `dientNurOderVorzugsweise`: ausschließlich oder vorzugsweise zur Herstellung verletzender Gegenstände. -/
  | eingriffsmittel (dientNurOderVorzugsweise : Wertung)
  deriving DecidableEq, Repr

/-- Fällt die Sache unter Abs 2? -/
def Gegenstand.erfasst : Gegenstand → Wertung
  | .eingriffsgegenstand => .ja
  | .eingriffsmittel d => d

/-- § 52 Abs 2 und 5 Satz 1: Kann der Verletzte Vernichtung (Gegenstände) oder Unbrauchbarmachung (Mittel) verlangen? Das Ergebnis gilt nur
    „soweit“: `dritteBetroffen` und das mildere Mittel beurteilt man je Sache oder Teil. `eingriffsgegenstand` meint markenverletzende
    Ware oder Vorräte. `dritteBetroffen`:
    Die Maßnahme griffe in dingliche Rechte Dritter ein. `milderesMittel`: Der Zustand lässt sich schonender beseitigen; `zumutbar`:
    diese andere Maßnahme ist dem Markeninhaber zumutbar (RS0118283).
    @key 10002180/p52/abs2
    @key 10002180/p52/abs5/satz1 -/
def vernichtung (g : Gegenstand) (dritteBetroffen milderesMittel zumutbar : Wertung) : Anspruchsfolge :=
  match und g.erfasst (und (nicht dritteBetroffen) (nicht (und milderesMittel zumutbar))) with
  | .ja => .besteht
  | .offen => .offen
  | .nein => if g.erfasst = .nein then .nichtAusDieser else .ausgeschlossen

/-- § 52 Abs 5 Satz 2: Genügt das bloße Entfernen der Marke? „nur, wenn“ eine andere Vorgehensweise den Verletzer unverhältnismäßig
    träfe; ohne das nein, sonst ist damit allein noch nicht gesagt, dass es genügt.
    @key 10002180/p52/abs5/satz2 -/
def markeEntfernenGenuegt (andereWaereUnverhaeltnismaessigeHaerte : Wertung) : Wertung :=
  und andereWaereUnverhaeltnismaessigeHaerte .offen

/-- § 52 Abs 3 Satz 1: Muss das Gericht die nicht verletzenden Teile im Urteil bezeichnen? Ja, wenn die Sache solche Teile enthält und das
    Urteil die Vernichtung oder Unbrauchbarmachung ausspricht; unabhängig von den Kosten.
    @key 10002180/p52/abs3/satz1 -/
def teileImUrteilBezeichnen (teileUnverletzend : Wertung) (urteilVernichtungOderUnbrauchbarmachung : Bool) : Anspruchsfolge :=
  folgtWenn (und teileUnverletzend (ofBool urteilVernichtungOderUnbrauchbarmachung))

/-- § 52 Abs 3 Satz 2: Sind diese Teile bei der Vollstreckung auszunehmen? Ja, soweit möglich und wenn der Verpflichtete die Kosten im Voraus
    zahlt.
    @key 10002180/p52/abs3/satz2 -/
def teileAusnehmen (teileUnverletzend trennungMoeglich : Wertung) (kostenImVorausBezahlt : Bool) : Anspruchsfolge :=
  folgtWenn (und teileUnverletzend (und trennungMoeglich (ofBool kostenImVorausBezahlt)))

/-- § 52 Abs 4: Ordnet das Exekutionsgericht statt der Unbrauchbarmachung die Vernichtung an? Wenn die Unbrauchbarmachung teurer wäre und
    der Verpflichtete die Kosten nicht im Voraus zahlt.
    @key 10002180/p52/abs4 -/
def vernichtungStattUnbrauchbarmachung (unbrauchbarTeurer : Wertung) (kostenImVorausBezahlt : Bool) : Anspruchsfolge :=
  folgtWenn (und unbrauchbarTeurer (ofBool (!kostenImVorausBezahlt)))

/-- § 52 Abs 6: Entschädigung bei Überlassung statt Vernichtung: angemessen und nicht über den Herstellungskosten (in Cent). -/
def entschaedigungZulaessig (betrag herstellungskosten : Nat) (angemessen : Wertung) : Wertung :=
  und angemessen (ofBool (decide (betrag ≤ herstellungskosten)))

/-- § 52 Abs 6: Kann der Verletzte „statt der Vernichtung“ vom Eigentümer die Überlassung verlangen? Wenn er Vernichtung oder
    Unbrauchbarmachung verlangen könnte (`vernichtung`) und er eine zulässige Entschädigung anbietet. Ohne diesen Anspruch trägt Abs 6 nichts.
    @key 10002180/p52/abs6 -/
def ueberlassungVerlangbar (vernichtungsanspruch : Anspruchsfolge) (betrag herstellungskosten : Nat) (angemessen : Wertung) :
    Anspruchsfolge :=
  match vernichtungsanspruch with
  | .besteht => folgtWenn (entschaedigungZulaessig betrag herstellungskosten angemessen)
  | .offen => .offen
  | _ => .nichtAusDieser

/-! ## § 53 Abs 4 und 5 -/

/-- § 53 Abs 4: Entschädigung für Nachteile ohne Vermögensschaden. Nur bei unbefugter, schuldhafter Verletzung, wenn der Verletzte solche
    Nachteile erlitten hat (`nachteilOhneVermoegensschaden`) und soweit die besonderen Umstände sie begründen. Die Höhe ist nicht gerechnet.
    @key 10002180/p53/abs4 -/
def immaterielleEntschaedigung (unbefugt : Bool) (v : Verletzung.Verschulden) (nachteilOhneVermoegensschaden besondereUmstaende : Wertung) :
    Anspruchsfolge :=
  if unbefugt && Verletzung.schuldhaft v then folgtWenn (und nachteilOhneVermoegensschaden besondereUmstaende) else .nichtAusDieser

/-- § 53 Abs 5: Wie viel kann der Verletzte von einem Schuldner noch verlangen? Schulden mehrere dasselbe, haftet jeder für das Ganze, der
    Gläubiger erhält es aber nur einmal. Sonst (kein gemeinsamer Anspruch) sagt Abs 5 nichts.
    @key 10002180/p53/abs5 -/
def vonEinemVerlangbar (selberAnspruchGegenMehrere : Bool) (forderungCent vonAnderenGezahltCent : Nat) : Option Nat :=
  if selberAnspruchGegenMehrere then some (forderungCent - vonAnderenGezahltCent) else none

/-! ## § 54: Haftung des Unternehmers -/

/-- Umstände einer Verletzung im Betrieb. -/
structure Tat54 where
  /-- Im Betrieb des Unternehmens begangen. -/
  imBetrieb : Wertung
  /-- Von einem Bediensteten oder Beauftragten. -/
  hilfsperson : Wertung
  /-- Privatgeschäft ohne Billigung, aus dem der Inhaber keinen Vorteil ziehen kann (17Ob9/09m). -/
  privatgeschaeft : Wertung
  deriving DecidableEq, Repr

/-- § 54 Abs 1 Satz 1: Kann der Inhaber auf Unterlassung geklagt werden (auch, wenn die Verletzung nur droht)?
    @key 10002180/p54/abs1/satz1 -/
def Tat54.unterlassung (t : Tat54) (begangenOderDroht : Bool) : Anspruchsfolge :=
  folgtWenn (und (ofBool begangenOderDroht) (und t.imBetrieb (und t.hilfsperson (nicht t.privatgeschaeft))))

/-- § 54 Abs 1 Satz 2: Ist der Inhaber zur Beseitigung verpflichtet? Zusätzlich muss er Eigentümer der Gegenstände oder Mittel sein.
    @key 10002180/p54/abs1/satz2 -/
def Tat54.beseitigung (t : Tat54) (begangenOderDroht eigentuemerDerEingriffssachen : Bool) : Anspruchsfolge :=
  folgtWenn (und (ofBool eigentuemerDerEingriffssachen)
    (und (ofBool begangenOderDroht) (und t.imBetrieb (und t.hilfsperson (nicht t.privatgeschaeft)))))

/-- Wer in Anspruch genommen wird. -/
inductive Schuldner where
  | unternehmensinhaber
  | mitarbeiterOderBeauftragter
  deriving DecidableEq, Repr

/-- § 54 Abs 2: Entgelt, Rechnungslegung und Auskunft bei einer Verletzung im Betrieb, die einen Anspruch auf angemessenes Entgelt begründet
    (`entgeltBegruendend`, § 53 Abs 1): nur der Inhaber, außer er wusste weder davon noch zog er einen Vorteil. Ob der Mitarbeiter dann zahlt,
    sagt Abs 2 nicht.
    @key 10002180/p54/abs2 -/
def Schuldner.pflichtenNach54 (s : Schuldner) (entgeltBegruendend verletzungImBetriebDurchHilfsperson inhaberWusste inhaberVorteil : Wertung) :
    Anspruchsfolge :=
  let trifftInhaber := und entgeltBegruendend (und verletzungImBetriebDurchHilfsperson (oder inhaberWusste inhaberVorteil))
  match s with
  | .unternehmensinhaber => folgtWenn trifftInhaber
  | .mitarbeiterOderBeauftragter => ausgeschlossenWenn trifftInhaber

/-- § 54 Abs 3: Haftet der Inhaber auf Schadenersatz, Gewinnherausgabe, doppeltes Entgelt und Entschädigung (§ 53 Abs 2 bis 4)? Nur bei
    Kenntnis oder Kennenmüssen. Die Haftung der handelnden Personen bleibt. Die übrigen Voraussetzungen des § 53 kommen dazu.
    @key 10002180/p54/abs3 -/
def inhaberHaftetNach53 (verletzungImBetriebDurchHilfsperson bekannt mussteBekanntSein : Wertung) : Anspruchsfolge :=
  folgtWenn (und verletzungImBetriebDurchHilfsperson (oder bekannt mussteBekanntSein))

/-! ## § 55 mit dem Patentgesetz und § 55a -/

/-- Wer zur Rechnungslegung in Anspruch genommen wird. -/
inductive Rechnungspflichtiger where
  /-- Wer selbst verletzt hat und nicht als Hilfsperson im Betrieb eines anderen. -/
  | verletzer
  /-- Der Inhaber des Unternehmens, für die Tat einer Hilfsperson. -/
  | unternehmensinhaber (wusste vorteil : Wertung)
  /-- Der Mitarbeiter oder Beauftragte; `nach53Abs2`: er wird auf Schadenersatz oder Gewinn in Anspruch genommen (§ 53 Abs 2);
      `anspruchHaengtAb`: der Verletzte behauptet schlüssig, dass ein Schadenersatzanspruch von der Rechnungslegung abhängt oder dass
      die Person selbst Gewinn gezogen hat (RS0124707). -/
  | hilfsperson (wusste vorteil : Wertung) (nach53Abs2 : Bool) (verschulden : Bool) (anspruchHaengtAb : Wertung)
  deriving DecidableEq, Repr

/-- § 55 mit § 151 Satz 1 PatG: Schuldet die Person Rechnungslegung? Ein Verschulden braucht es beim Verletzer nicht (RS0067054). Im Betrieb
    trifft die Pflicht nur den Inhaber (§ 54 Abs 2), außer er wusste weder davon noch zog er einen Vorteil. Greift das nicht, haftet der
    Mitarbeiter, der nach § 53 Abs 2 in Anspruch genommen wird, nur bei Verschulden und schlüssiger Behauptung (RS0124707); wird er anders in
    Anspruch genommen, ist es offen. `verletzung`: die Marke wurde unbefugt benutzt (§ 53 Abs 1).
    @key 10002180/p55/t1 -/
def rechnungslegung (verletzung : Wertung) : Rechnungspflichtiger → Anspruchsfolge
  | .verletzer => folgtWenn verletzung
  | .unternehmensinhaber w v => Schuldner.unternehmensinhaber.pflichtenNach54 verletzung .ja w v
  | .hilfsperson w v nach53 schuld haengt =>
      match Schuldner.mitarbeiterOderBeauftragter.pflichtenNach54 verletzung .ja w v with
      | .ausgeschlossen => .ausgeschlossen
      | .offen => .offen
      | _ =>
        if verletzung = .nein then .nichtAusDieser
        else if !nach53 then .offen
        else if !schuld then .ausgeschlossen
        else match und verletzung haengt with
          | .ja => .besteht
          | .nein => .ausgeschlossen
          | .offen => .offen

/-- § 55 mit § 151 PatG: Zahlt der Verletzer die Kosten der Sachverständigenprüfung? Wenn sie einen höheren Betrag ergibt als die
    Rechnungslegung (in Cent).
    @key 10002180/p55/t1 -/
def pruefkostenTraegtVerletzer (gelegtCent geprueftCent : Nat) : Anspruchsfolge :=
  folgtWenn (ofBool (decide (gelegtCent < geprueftCent)))

/-- § 55 mit § 119 Abs 2 PatG: Kann die Öffentlichkeit ausgeschlossen werden? Auf Antrag bei Gefahr für ein Betriebs- oder
    Geschäftsgeheimnis oder ein wichtiges Interesse des Bundes; ohne diese Gründe bleiben die der ZPO (§ 172) offen.
    @key 10002180/p55/t1 -/
def oeffentlichkeitAusschluss (antrag : Bool) (geheimnisOderBundesinteresseGefaehrdet : Wertung) : Wertung :=
  match und (ofBool antrag) geheimnisOderBundesinteresseGefaehrdet with
  | .ja => .ja
  | _ => .offen

/-- § 55 mit § 149 Abs 1 PatG: Befugnis zur Urteilsveröffentlichung auf Kosten des Gegners. Nur in einer Klage auf Unterlassung oder
    Beseitigung, für die obsiegende Partei (auch den Beklagten), mit berechtigtem Interesse und auf Antrag.
    @key 10002180/p55/t1 -/
def urteilsveroeffentlichung (klageAufUnterlassungOderBeseitigung obsiegt antrag : Bool) (berechtigtesInteresse : Wertung) :
    Anspruchsfolge :=
  folgtWenn (und (ofBool (klageAufUnterlassungOderBeseitigung && obsiegt && antrag)) berechtigtesInteresse)

/-- § 55 mit § 149 Abs 2 PatG: Ist der Antrag auf einen abweichenden oder ergänzenden Inhalt der Veröffentlichung rechtzeitig? Bis vier
    Wochen nach Rechtskraft (§ 125 Abs 2 ZPO, am freien Tag der nächste Werktag, § 126 ZPO).
    @key 10002180/p55/t1 -/
def inhaltsantragRechtzeitig (rechtskraft antrag : Datum) : Wertung :=
  (Regel.zpo126.ende (argKalender .offen) (rechtskraft.plusTage 28).toTag).rechtzeitig antrag.toTag

/-- Wer nach § 55a Abs 1 zur Auskunft verpflichtet sein kann. -/
inductive Auskunftsperson where
  | verletzer
  /-- Z 1: hatte rechtsverletzende Waren in Besitz. -/
  | besitzer (gewerbsmaessig : Wertung)
  /-- Z 2: hat rechtsverletzende Dienstleistungen in Anspruch genommen. -/
  | nutzer (gewerbsmaessig : Wertung)
  /-- Z 3: hat für Rechtsverletzungen genutzte Dienstleistungen erbracht. -/
  | anbieter (gewerbsmaessig : Wertung)
  /-- Keine der genannten. -/
  | andere
  deriving DecidableEq, Repr

/-- § 55a Abs 1: Gehört die Person zum Kreis der Verpflichteten? -/
def Auskunftsperson.verpflichtet : Auskunftsperson → Wertung
  | .verletzer => .ja
  | .besitzer g | .nutzer g | .anbieter g => g
  | .andere => .nein

/-- § 55a Abs 1: Auskunft über Ursprung und Vertriebswege. Der Verletzte; nicht, wenn die Auskunft unverhältnismäßig zur Schwere der
    Verletzung wäre oder gegen Verschwiegenheitspflichten verstieße. `nach54`: Ergebnis von `Schuldner.pflichtenNach54` für die in
    Anspruch genommene Person (bei Personen außerhalb eines solchen Betriebsfalls `.nichtAusDieser`); schließt es sie aus, geht das vor.
    @key 10002180/p55a/abs1/satz1
    @key 10002180/p55a/abs1/z1
    @key 10002180/p55a/abs1/z2
    @key 10002180/p55a/abs1/z3 -/
def auskunft (verletztWorden : Wertung) (p : Auskunftsperson) (unverhaeltnismaessig verschwiegenheitVerletzt : Wertung)
    (nach54 : Anspruchsfolge) : Anspruchsfolge :=
  let nach55a : Anspruchsfolge :=
    match und verletztWorden (und p.verpflichtet (und (nicht unverhaeltnismaessig) (nicht verschwiegenheitVerletzt))) with
    | .ja => .besteht
    | .offen => .offen
    | .nein => if oder unverhaeltnismaessig verschwiegenheitVerletzt = .ja then .ausgeschlossen else .nichtAusDieser
  match nach54 with
  | .ausgeschlossen => .ausgeschlossen
  | .offen => if nach55a = .besteht then .offen else nach55a
  | _ => nach55a

/-- Was nach § 55a Abs 2 dazugehört. -/
inductive Angabe where
  /-- Z 1: Namen und Anschriften der Hersteller, Vertreiber, Lieferanten, Vorbesitzer, gewerblichen Abnehmer und Verkaufsstellen. -/
  | namenUndAnschriften
  /-- Z 2: Mengen und Preise. -/
  | mengenUndPreise
  /-- Anderes: Abs 2 nennt es nicht. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 55a Abs 2: Umfasst die geschuldete Auskunft die Angabe? „soweit angebracht“.
    @key 10002180/p55a/abs2/satz1
    @key 10002180/p55a/abs2/z1
    @key 10002180/p55a/abs2/z2 -/
def auskunftUmfasst (anspruch : Anspruchsfolge) (a : Angabe) (angebracht : Wertung) : Anspruchsfolge :=
  match anspruch, a with
  | .besteht, .sonstiges => .nichtAusDieser
  | .besteht, _ => folgtWenn angebracht
  | f, _ => f

/-! ## Sätze -/

/-- § 51 Abs 2: Der Berechtigte nach § 30a kann klagen, auch wenn die Verletzung nur droht; ein Tag vor dem 14. Jänner 2019 ist offen. -/
theorem marke_unterlassung_30a_beispiele :
    unterlassungNach30a ⟨2019, 1, 14⟩ .ja false true = .besteht ∧ unterlassungNach30a ⟨2019, 1, 13⟩ .ja true false = .offen ∧
    unterlassungNach30a ⟨2027, 1, 4⟩ .ja false false = .nichtAusDieser ∧ unterlassungNach30a ⟨2027, 1, 4⟩ .offen true false = .offen ∧
    unterlassungNach30a ⟨2027, 1, 4⟩ .nein true false = .nichtAusDieser := by decide +kernel

/-- Ware wird vernichtet, wenn nichts Milderes da ist; ein zumutbares milderes Mittel, Rechte Dritter oder ein Werkzeug, das nicht
    überwiegend der Fälschung dient, ändern das. -/
theorem marke_vernichtung_beispiele :
    vernichtung .eingriffsgegenstand .nein .nein .offen = .besteht ∧ vernichtung .eingriffsgegenstand .nein .ja .ja = .ausgeschlossen ∧
    vernichtung .eingriffsgegenstand .nein .ja .offen = .offen ∧ vernichtung .eingriffsgegenstand .nein .offen .ja = .offen ∧
    vernichtung .eingriffsgegenstand .ja .nein .ja = .ausgeschlossen ∧ vernichtung .eingriffsgegenstand .offen .nein .ja = .offen ∧
    vernichtung (.eingriffsmittel .ja) .nein .nein .nein = .besteht ∧ vernichtung (.eingriffsmittel .nein) .nein .nein .nein = .nichtAusDieser ∧
    vernichtung (.eingriffsmittel .offen) .nein .nein .nein = .offen := by decide

/-- Nach dem Wortlaut reicht das bloße Bestehen eines milderen Mittels; die Rechtsprechung verlangt zusätzlich die Zumutbarkeit. -/
theorem vernichtung_wortlaut_und_rechtsprechung :
    vernichtung .eingriffsgegenstand .nein .ja .nein = .besteht := by decide

theorem marke_beseitigung_nebenfragen :
    markeEntfernenGenuegt .nein = .nein ∧ markeEntfernenGenuegt .ja = .offen ∧ markeEntfernenGenuegt .offen = .offen ∧
    teileAusnehmen .ja .ja true = .besteht ∧ teileAusnehmen .ja .ja false = .nichtAusDieser ∧ teileAusnehmen .nein .ja true = .nichtAusDieser ∧
    teileAusnehmen .ja .nein true = .nichtAusDieser ∧ teileAusnehmen .offen .ja true = .offen ∧
    vernichtungStattUnbrauchbarmachung .ja false = .besteht ∧ vernichtungStattUnbrauchbarmachung .ja true = .nichtAusDieser ∧
    vernichtungStattUnbrauchbarmachung .nein false = .nichtAusDieser ∧
    teileImUrteilBezeichnen .ja true = .besteht ∧ teileImUrteilBezeichnen .ja false = .nichtAusDieser ∧
    teileImUrteilBezeichnen .nein true = .nichtAusDieser ∧ teileImUrteilBezeichnen .offen true = .offen ∧
    ueberlassungVerlangbar .besteht 500 500 .ja = .besteht ∧ ueberlassungVerlangbar .besteht 501 500 .ja = .nichtAusDieser ∧
    ueberlassungVerlangbar .besteht 500 500 .offen = .offen ∧ ueberlassungVerlangbar .offen 500 500 .ja = .offen ∧
    ueberlassungVerlangbar .ausgeschlossen 500 500 .ja = .nichtAusDieser ∧
    entschaedigungZulaessig 500 500 .ja = .ja ∧ entschaedigungZulaessig 501 500 .ja = .nein ∧ entschaedigungZulaessig 400 500 .offen = .offen := by
  decide

theorem marke_immaterielle_entschaedigung_beispiele :
    immaterielleEntschaedigung true .leicht .ja .ja = .besteht ∧ immaterielleEntschaedigung true .keines .ja .ja = .nichtAusDieser ∧
    immaterielleEntschaedigung false .vorsatz .ja .ja = .nichtAusDieser ∧ immaterielleEntschaedigung true .vorsatz .ja .offen = .offen ∧
    immaterielleEntschaedigung true .vorsatz .ja .nein = .nichtAusDieser ∧ immaterielleEntschaedigung true .vorsatz .nein .ja = .nichtAusDieser ∧
    immaterielleEntschaedigung true .vorsatz .offen .ja = .offen ∧
    vonEinemVerlangbar true 100000 40000 = some 60000 ∧ vonEinemVerlangbar false 100000 40000 = none := by decide

/-- Der Betrieb muss für Mitarbeiter einstehen: Unterlassung ohne Verschulden, Entgelt außer bei Unwissen ohne Vorteil, Schadenersatz nur
    bei Kenntnis oder Kennenmüssen. -/
theorem marke_unternehmerhaftung_beispiele :
    let t : Tat54 := ⟨.ja, .ja, .nein⟩
    t.unterlassung true = .besteht ∧ t.unterlassung false = .nichtAusDieser ∧ ({ t with privatgeschaeft := .ja } : Tat54).unterlassung true = .nichtAusDieser ∧
    ({ t with imBetrieb := .nein } : Tat54).unterlassung true = .nichtAusDieser ∧ ({ t with hilfsperson := .offen } : Tat54).unterlassung true = .offen ∧
    t.beseitigung true true = .besteht ∧ t.beseitigung true false = .nichtAusDieser ∧ t.beseitigung false true = .nichtAusDieser ∧
    Schuldner.unternehmensinhaber.pflichtenNach54 .ja .ja .nein .nein = .nichtAusDieser ∧
    Schuldner.unternehmensinhaber.pflichtenNach54 .ja .ja .nein .ja = .besteht ∧
    Schuldner.unternehmensinhaber.pflichtenNach54 .ja .ja .ja .nein = .besteht ∧
    Schuldner.mitarbeiterOderBeauftragter.pflichtenNach54 .ja .ja .ja .nein = .ausgeschlossen ∧
    Schuldner.mitarbeiterOderBeauftragter.pflichtenNach54 .ja .ja .nein .nein = .nichtAusDieser ∧
    Schuldner.mitarbeiterOderBeauftragter.pflichtenNach54 .ja .ja .offen .nein = .offen ∧
    Schuldner.unternehmensinhaber.pflichtenNach54 .nein .ja .ja .ja = .nichtAusDieser ∧
    Schuldner.mitarbeiterOderBeauftragter.pflichtenNach54 .nein .ja .ja .ja = .nichtAusDieser ∧
    rechnungslegung .ja .verletzer = .besteht ∧ rechnungslegung .nein .verletzer = .nichtAusDieser ∧ rechnungslegung .offen .verletzer = .offen ∧
    rechnungslegung .ja (.unternehmensinhaber .ja .nein) = .besteht ∧ rechnungslegung .ja (.unternehmensinhaber .nein .ja) = .besteht ∧
    rechnungslegung .ja (.unternehmensinhaber .nein .nein) = .nichtAusDieser ∧
    rechnungslegung .ja (.hilfsperson .ja .nein true true .ja) = .ausgeschlossen ∧
    rechnungslegung .ja (.hilfsperson .offen .nein true true .ja) = .offen ∧
    rechnungslegung .ja (.hilfsperson .nein .nein true true .ja) = .besteht ∧
    rechnungslegung .ja (.hilfsperson .nein .nein true false .ja) = .ausgeschlossen ∧
    rechnungslegung .ja (.hilfsperson .nein .nein true true .nein) = .ausgeschlossen ∧
    rechnungslegung .ja (.hilfsperson .nein .nein true true .offen) = .offen ∧
    rechnungslegung .ja (.hilfsperson .nein .nein false true .ja) = .offen ∧
    rechnungslegung .nein (.hilfsperson .nein .nein true true .ja) = .nichtAusDieser ∧
    rechnungslegung .offen (.hilfsperson .nein .nein true true .ja) = .offen ∧
    inhaberHaftetNach53 .ja .nein .ja = .besteht ∧ inhaberHaftetNach53 .ja .ja .nein = .besteht ∧ inhaberHaftetNach53 .ja .nein .nein = .nichtAusDieser ∧
    inhaberHaftetNach53 .nein .ja .ja = .nichtAusDieser := by decide

theorem marke_urteil_und_pruefung_beispiele :
    pruefkostenTraegtVerletzer 1000 1001 = .besteht ∧ pruefkostenTraegtVerletzer 1000 1000 = .nichtAusDieser ∧
    oeffentlichkeitAusschluss true .ja = .ja ∧ oeffentlichkeitAusschluss false .ja = .offen ∧ oeffentlichkeitAusschluss true .nein = .offen ∧
    urteilsveroeffentlichung true true true .ja = .besteht ∧ urteilsveroeffentlichung false true true .ja = .nichtAusDieser ∧
    urteilsveroeffentlichung true false true .ja = .nichtAusDieser ∧ urteilsveroeffentlichung true true false .ja = .nichtAusDieser ∧
    urteilsveroeffentlichung true true true .offen = .offen ∧
    inhaltsantragRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 31⟩ = .ja ∧ inhaltsantragRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 4, 1⟩ = .nein ∧
    inhaltsantragRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 5⟩ = .ja ∧ inhaltsantragRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 4, 6⟩ = .nein := by
  decide +kernel

/-- Auskunft schuldet der Verletzer und der gewerbsmäßig Beteiligte, aber nicht, wenn sie unverhältnismäßig oder verboten wäre. -/
theorem marke_auskunft_beispiele :
    auskunft .ja .verletzer .nein .nein .nichtAusDieser = .besteht ∧ auskunft .ja (.besitzer .ja) .nein .nein .nichtAusDieser = .besteht ∧
    auskunft .ja (.besitzer .nein) .nein .nein .nichtAusDieser = .nichtAusDieser ∧ auskunft .ja (.nutzer .offen) .nein .nein .nichtAusDieser = .offen ∧
    auskunft .ja (.anbieter .ja) .nein .nein .nichtAusDieser = .besteht ∧ auskunft .ja .andere .nein .nein .nichtAusDieser = .nichtAusDieser ∧
    auskunft .nein .verletzer .nein .nein .nichtAusDieser = .nichtAusDieser ∧ auskunft .ja .verletzer .ja .nein .nichtAusDieser = .ausgeschlossen ∧
    auskunft .ja .verletzer .nein .ja .nichtAusDieser = .ausgeschlossen ∧ auskunft .ja .verletzer .offen .nein .nichtAusDieser = .offen ∧
    auskunftUmfasst .besteht .namenUndAnschriften .ja = .besteht ∧ auskunftUmfasst .besteht .mengenUndPreise .nein = .nichtAusDieser ∧
    auskunftUmfasst .besteht .sonstiges .ja = .nichtAusDieser ∧ auskunftUmfasst .ausgeschlossen .mengenUndPreise .ja = .ausgeschlossen ∧
    auskunft .ja .verletzer .nein .nein (Schuldner.mitarbeiterOderBeauftragter.pflichtenNach54 .ja .ja .ja .nein) = .ausgeschlossen ∧
    auskunft .ja .verletzer .nein .nein (Schuldner.mitarbeiterOderBeauftragter.pflichtenNach54 .ja .ja .nein .nein) = .besteht ∧
    auskunft .ja .verletzer .nein .nein (Schuldner.mitarbeiterOderBeauftragter.pflichtenNach54 .ja .ja .offen .nein) = .offen ∧
    auskunft .ja .andere .nein .nein .offen = .nichtAusDieser ∧ auskunft .ja .verletzer .ja .nein .offen = .ausgeschlossen := by
  decide

/-- Beseitigung trifft den Inhaber nur bei einer Tat im Betrieb durch eine Hilfsperson; eine Vierwochenfrist, die am Karfreitag endet,
    läuft bis zum Dienstag nach Ostern (§ 126 ZPO). -/
theorem marke_beseitigung_und_fristende :
    ({ imBetrieb := .nein, hilfsperson := .ja, privatgeschaeft := .nein } : Tat54).beseitigung true true = .nichtAusDieser ∧
    ({ imBetrieb := .ja, hilfsperson := .nein, privatgeschaeft := .nein } : Tat54).beseitigung true true = .nichtAusDieser ∧
    inhaltsantragRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = .ja ∧
    inhaltsantragRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel

end AustrianLawLean.MarkSchG.Ansprueche
