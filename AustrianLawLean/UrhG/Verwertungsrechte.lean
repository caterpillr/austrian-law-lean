import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: Verwertungsrechte, Vervielfältigung, Verbreitung, Vermieten und Verleihen (§§ 14 bis 16a UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 14 (`NOR12024415`), § 15 (`NOR40041608`),
§ 16 (`NOR40041609`), § 16a (`NOR12036603`).

Zitate:
* **§ 14 Abs 2 UrhG:** „Der Urheber einer Übersetzung oder anderen Bearbeitung darf diese auf die ihm vorbehaltenen Arten nur verwerten, soweit ihm der Urheber
  des bearbeiteten Werkes das ausschließliche Recht oder die Bewilligung dazu (Bearbeitungs- oder Übersetzungsrecht) erteilt.“
* **§ 14 Abs 3 UrhG:** „Die öffentliche Mitteilung des Inhaltes eines Werkes der Literatur oder der Filmkunst ist dem Urheber vorbehalten, solange weder das Werk
  noch dessen wesentlicher Inhalt mit Einwilligung des Urhebers veröffentlicht ist.“
* **§ 15 Abs 1 UrhG:** „Der Urheber hat das ausschließliche Recht, das Werk - gleichviel in welchem Verfahren, in welcher Menge und ob vorübergehend oder
  dauerhaft - zu vervielfältigen.“
* **§ 16 Abs 1 UrhG:** „Der Urheber hat das ausschließliche Recht, Werkstücke zu verbreiten. Kraft dieses Rechtes dürfen Werkstücke ohne seine Einwilligung weder
  feilgehalten noch auf eine Art, die das Werk der Öffentlichkeit zugänglich macht, in Verkehr gebracht werden.“
* **§ 16 Abs 3 UrhG:** „Dem Verbreitungsrecht unterliegen - vorbehaltlich des § 16a - Werkstücke nicht, die mit Einwilligung des Berechtigten durch Übertragung
  des Eigentums in einem Mitgliedstaat der Europäischen Gemeinschaft oder in einem Vertragsstaat des Europäischen Wirtschaftsraums in Verkehr gebracht worden sind.“
* **§ 16a Abs 1 UrhG:** „§ 16 Abs. 3 gilt nicht für das Vermieten (Abs. 3) von Werkstücken.“
* **§ 16a Abs 2 UrhG:** „§ 16 Abs. 3 gilt für das Verleihen (Abs. 3) von Werkstücken mit der Maßgabe, daß der Urheber einen Anspruch auf angemessene Vergütung
  hat. Solche Ansprüche können nur von Verwertungsgesellschaften geltend gemacht werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Ergänzend gelesen: Urteil des EuGH C-263/18 (Tom Kabinet), Tenor (CELLAR, deutsch).

## Rechtsprechung

`ris.py judikatur "UrhG §14" --gericht Justiz` (19 Rechtssätze, zehn geladen), § 15 (32), § 16 (30), § 16a (2). 4 Ob 61/16y und 4 Ob 115/09d im Volltext
gelesen, dazu 4 Ob 319/99m (Volltext) und Art 1 bis 3 der Richtlinie 2006/115/EG; die übrigen als Rechtssatz.

* **4 Ob 61/16y** (**RS0130680**): Verbreiten setzt, im Einklang mit dem Unionsrecht, einen Eigentumsübergang voraus; die ältere weite Auslegung (Verleihen,
  Vermieten als Inverkehrbringen, RS0076899) ist nicht aufrechtzuerhalten. § 16a ist kein eigenes Verwertungsrecht, sondern regelt die Erschöpfung.
* **RS0113877** (4 Ob 30/00s): Erschöpfung tritt europaweit ein.
* **RS0105340** (4 Ob 2093/96i): Öffentlichkeit ist die Allgemeinheit oder ein breites Publikum.
* **RS0111447**, **RS0111448** (4 Ob 345/98h): Das Speichern auf einer Festplatte und das Digitalisieren sind Vervielfältigungen. **RS0125770**: Die verwertete
  Form muss den sinnlichen Eindruck der wesentlichen schöpferischen Züge vermitteln (Annahme: `geschuetzt` betrifft den übernommenen Teil).
* **RS0125380** (4 Ob 115/09d): Original und Bearbeitung dürfen nur mit Zustimmung des jeweils anderen verwertet werden; jeder verfolgt Verletzungen selbst.
* **RS0117412** (4 Ob 235/02s): § 16a gilt auch für Werkstücke, deren Verbreitungsrecht vor dem 1. Jänner 1994 erschöpft war.
* **EuGH C-263/18** (Tom Kabinet): Das Überlassen eines E-Books zur dauerhaften Nutzung durch Herunterladen an die Öffentlichkeit ist öffentliche Wiedergabe,
  kein Verbreiten; Erschöpfung tritt nicht ein. Über Software sagt das Urteil nichts (Computerprogramme: § 40d, anderes Paket); andere Dateien sind hier offen.
* **EuGH C-174/15** (Vereniging Openbare Bibliotheken): „Verleihen“ der Richtlinie erfasst auch die Leihe einer digitalen Kopie eines Buches (eine Kopie je Nutzer,
  befristet). Ob § 16a Abs 2 in Österreich auch für E-Books gilt, sagt keine gelesene österreichische Quelle: `erschoepft .eBookDownload` verneint die Erschöpfung
  beim dauerhaften Herunterladen; für die befristete Leihe einer digitalen Kopie ist hier nichts gerechnet.

## Spannungen

### Was beim Vermieten schützt
**Art:** Höchstgericht.
**Wortlaut:** § 16a Abs 1 nimmt das Vermieten von der Erschöpfung aus und setzt damit voraus, dass das Vermieten unter das Verbreitungsrecht fallen kann.
**Rechtsprechung:** 4 Ob 61/16y verlangt für das Verbreiten eine Eigentumsübertragung und sagt (Punkt 1.11, zu nachgebauten Möbeln der angewandten Kunst, als
zweiten Grund neben deren Ausnahme in § 16a Abs 4), § 16a regle kein eigenständiges Verwertungsrecht. 4 Ob 319/99m (bei der Ausstellungsvergütung, also nebenbei)
nennt § 16a dagegen ‚ein Ausschließungsrecht für das Vermieten von Werkstücken‘. Art 1 und 3 der Richtlinie 2006/115/EG verlangen ein ausschließliches
Vermietrecht des Urhebers; Art 3 Abs 2 nimmt Bauwerke und Werke der angewandten Kunst aus.
**Modell:** `verbreitungVorbehalten` verneint nur die bloße Benützung an Ort und Stelle; für das Vermieten ist es `offen`, `weitergabe` sagt nur, dass die
Erschöpfung nicht hilft.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1), der Schutz läuft (§§ 60 ff) und keine freie Werknutzung (§§ 41 ff) und keine
  Einwilligung greift.
* Die Verwertungsrechte gelten „mit den vom Gesetz bestimmten Beschränkungen“: Ein Ergebnis `ja` heißt, dass die Handlung unter das Recht fällt; freie
  Werknutzungen (§§ 41 ff) und Einwilligungen sind nicht Teil der Funktion.

## Nicht modelliert

* @nicht-modelliert 10001848/p14/abs1: Rahmensatz über die Verwertungsrechte; die Rechte sind je eigene Funktionen.
* @nicht-modelliert 10001848/p16/abs5: Begriffsbestimmung „ein Werk verbreiten“, ohne eigene Rechtsfolge.
* @nicht-modelliert 10001848/p16a/abs4/satz1: Einleitungssatz zu den Ausnahmen; die Nummern sind Eingaben von `weitergabe`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14–16a UrhG, OGH RS0130680, RS0113877, 4 Ob 319/99m, EuGH C-263/18, C-174/15 | `urhg_gebrauchtes_buch_darf_weiterverkauft`, `urhg_ebook_keine_erschoepfung`, `urhg_vermieten_nicht_erschoepft`, `urhg_vervielfaeltigung_drei_formen_gleich`

namespace AustrianLawLean.UrhG.Verwertungsrechte

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-! ## § 14: Bearbeiter, Inhaltsmitteilung -/

/-- § 14 Abs 2: Der Bearbeiter darf seine Bearbeitung nur verwerten, soweit ihm der Urheber des Originals das Recht erteilt. `ausgeschlossen`: ohne Erteilung darf
    er nicht.
    @key 10001848/p14/abs2 -/
def bearbeiterGesperrt (bearbeitungsrechtErteilt : Wertung) : Anspruchsfolge := ausgeschlossenWenn (nicht bearbeitungsrechtErteilt)

/-- RS0125380: Wer die Bearbeitung verwerten will, braucht die Erlaubnis beider Urheber. -/
def nutzungDerBearbeitungErlaubt (erlaubnisUrheberOriginal erlaubnisBearbeiter : Wertung) : Wertung := und erlaubnisUrheberOriginal erlaubnisBearbeiter

theorem urhg_bearbeitung_beispiele :
    bearbeiterGesperrt nein = .ausgeschlossen ∧ bearbeiterGesperrt ja = .nichtAusDieser ∧ bearbeiterGesperrt offen = .offen ∧
    nutzungDerBearbeitungErlaubt ja ja = ja ∧ nutzungDerBearbeitungErlaubt nein ja = nein ∧ nutzungDerBearbeitungErlaubt ja nein = nein := by decide

/-- § 14 Abs 3: Ist die öffentliche Mitteilung des Inhalts dem Urheber vorbehalten? Nur für Literatur und Film, solange weder Werk noch wesentlicher Inhalt mit
    Einwilligung veröffentlicht ist.
    @key 10001848/p14/abs3 -/
def inhaltsmitteilungVorbehalten (literaturOderFilm : Bool) (werkVeroeffentlicht wesentlicherInhaltVeroeffentlicht : Wertung) : Wertung :=
  if literaturOderFilm then und (nicht werkVeroeffentlicht) (nicht wesentlicherInhaltVeroeffentlicht) else nein

theorem urhg_inhalt_beispiele :
    inhaltsmitteilungVorbehalten true nein nein = ja ∧ inhaltsmitteilungVorbehalten true ja nein = nein ∧ inhaltsmitteilungVorbehalten true nein ja = nein ∧
    inhaltsmitteilungVorbehalten false nein nein = nein ∧ inhaltsmitteilungVorbehalten true offen nein = offen := by decide

/-! ## § 15: Vervielfältigung -/

/-- In welcher Form vervielfältigt wird. -/
inductive Festlegung where
  /-- Vervielfältigungsstück, auch digitale Speicherung (RS0111447). -/
  | kopie
  /-- Abs 2: Festhalten eines Vortrags oder einer Aufführung auf Bild- oder Schallträgern. -/
  | festhaltenDarbietung
  /-- Abs 3: Träger ohne Schallaufnahme (Lochen, Stanzen, Stifte; Drehorgel, Spieldose). -/
  | mechanischerTontraeger
  /-- Abs 4: Ausführen eines Plans oder Entwurfs zu einem Werk der bildenden Künste. -/
  | ausfuehrungNachPlan
  deriving DecidableEq, Repr

/-- § 15: Fällt die Handlung unter das Vervielfältigungsrecht? `geschuetzt`: geschütztes Werk (bzw. geschützter Teil), `schutzLaeuft`; `planBildendeKunst` zählt nur
    bei `ausfuehrungNachPlan`.
    @key 10001848/p15/abs1
    @key 10001848/p15/abs2
    @key 10001848/p15/abs3
    @key 10001848/p15/abs4 -/
def vervielfaeltigungVorbehalten (geschuetzt schutzLaeuft : Wertung) (f : Festlegung) (planBildendeKunst : Wertung) : Wertung :=
  match f with
  | .kopie | .festhaltenDarbietung | .mechanischerTontraeger => und geschuetzt schutzLaeuft
  | .ausfuehrungNachPlan => und geschuetzt (und schutzLaeuft planBildendeKunst)

/-- Kopie, Festhalten und mechanischer Tonträger ergeben dasselbe; der Plan zählt nur beim Ausführen. -/
theorem urhg_vervielfaeltigung_drei_formen_gleich (g s p q : Wertung) :
    vervielfaeltigungVorbehalten g s .kopie p = vervielfaeltigungVorbehalten g s .festhaltenDarbietung q ∧
    vervielfaeltigungVorbehalten g s .kopie p = vervielfaeltigungVorbehalten g s .mechanischerTontraeger q := ⟨rfl, rfl⟩

theorem urhg_vervielfaeltigung_beispiele :
    vervielfaeltigungVorbehalten ja ja .kopie nein = ja ∧ vervielfaeltigungVorbehalten nein ja .kopie ja = nein ∧ vervielfaeltigungVorbehalten ja nein .kopie ja = nein ∧
    vervielfaeltigungVorbehalten ja ja .ausfuehrungNachPlan ja = ja ∧ vervielfaeltigungVorbehalten ja ja .ausfuehrungNachPlan nein = nein ∧
    vervielfaeltigungVorbehalten ja ja .ausfuehrungNachPlan offen = offen ∧ vervielfaeltigungVorbehalten offen ja .kopie ja = offen := by decide

/-! ## § 16: Verbreitung und Erschöpfung -/

/-- Wie ein Werkstück weitergegeben wird. -/
inductive Weg where
  | feilhalten
  | eigentumsuebertragung
  /-- Bloße Benützung an Ort und Stelle (etwa aufgestellte Möbel in einer Lobby). -/
  | benuetzungAnOrtUndStelle
  /-- Zeitlich begrenzte Gebrauchsüberlassung zu Erwerbszwecken (§ 16a Abs 3). -/
  | vermieten
  /-- Private Leihe ohne Erwerbszweck und ohne öffentliche Einrichtung. -/
  | privateLeihe
  deriving DecidableEq, Repr

/-- § 16 Abs 1, 3 und 4: Fällt die Weitergabe eines Werkstücks unter das Verbreitungsrecht? `oeffentlich`: zur Allgemeinheit (RS0105340). `erschoepftesStueck`:
    Ergebnis von `erschoepft` (gilt nicht für das Vermieten, § 16a Abs 1); `zugehoer`: Ergebnis von `zubehoerAusgenommen`. Benützung an Ort und Stelle und private
    Leihe sind kein Verbreiten (4 Ob 61/16y). Für das Vermieten ist die Grundlage ungeklärt (Spannungen): `offen`;
    die Ausnahmen des § 16a Abs 4 rechnet `weitergabe`.
    @key 10001848/p16/abs1/satz1
    @key 10001848/p16/abs1/satz2 -/
def verbreitungVorbehalten (geschuetzt schutzLaeuft oeffentlich erschoepftesStueck zugehoer : Wertung) (w : Weg) : Wertung :=
  match w with
  | .feilhalten | .eigentumsuebertragung => und geschuetzt (und schutzLaeuft (und oeffentlich (und (nicht erschoepftesStueck) (nicht zugehoer))))
  | .benuetzungAnOrtUndStelle | .privateLeihe => nein
  | .vermieten => und geschuetzt (und schutzLaeuft (und (nicht zugehoer) offen))

theorem urhg_verbreitung_beispiele :
    verbreitungVorbehalten ja ja ja nein nein .feilhalten = ja ∧ verbreitungVorbehalten ja ja ja nein nein .eigentumsuebertragung = ja ∧
    verbreitungVorbehalten ja ja ja ja nein .eigentumsuebertragung = nein ∧ verbreitungVorbehalten ja ja ja nein ja .feilhalten = nein ∧
    verbreitungVorbehalten ja ja ja offen nein .feilhalten = offen ∧ verbreitungVorbehalten ja ja ja nein nein .benuetzungAnOrtUndStelle = nein ∧
    verbreitungVorbehalten ja ja ja nein nein .privateLeihe = nein ∧ verbreitungVorbehalten ja ja ja nein nein .vermieten = offen ∧
    verbreitungVorbehalten ja ja ja ja nein .vermieten = offen ∧ verbreitungVorbehalten ja ja ja nein ja .vermieten = nein ∧
    verbreitungVorbehalten nein ja ja nein nein .vermieten = nein ∧ verbreitungVorbehalten ja nein ja nein nein .vermieten = nein ∧
    verbreitungVorbehalten ja ja nein nein nein .feilhalten = nein ∧ verbreitungVorbehalten ja nein ja nein nein .feilhalten = nein ∧
    verbreitungVorbehalten nein ja ja nein nein .feilhalten = nein ∧ verbreitungVorbehalten ja offen ja nein nein .feilhalten = offen := by decide

/-- § 16 Abs 2: Solange das Werk nicht veröffentlicht ist, umfasst das Verbreitungsrecht auch, es durch öffentliches Anschlagen, Auflegen, Aushängen, Ausstellen
    oder eine ähnliche Verwendung von Werkstücken (`ausstellungshandlung`) der Öffentlichkeit zugänglich zu machen (`oeffentlich`). Ob nach der Veröffentlichung
    etwas anderes gilt, sagt diese Regel nicht: `nein` heißt nur, dass Abs 2 nicht greift.
    @key 10001848/p16/abs2 -/
def ausstellenVorbehalten (geschuetzt schutzLaeuft veroeffentlicht ausstellungshandlung oeffentlich : Wertung) : Wertung :=
  und geschuetzt (und schutzLaeuft (und (nicht veroeffentlicht) (und ausstellungshandlung oeffentlich)))

theorem urhg_ausstellen_beispiele :
    ausstellenVorbehalten ja ja nein ja ja = ja ∧ ausstellenVorbehalten ja ja ja ja ja = nein ∧ ausstellenVorbehalten ja ja offen ja ja = offen ∧
    ausstellenVorbehalten ja nein nein ja ja = nein ∧ ausstellenVorbehalten nein ja nein ja ja = nein ∧ ausstellenVorbehalten ja ja nein nein ja = nein ∧
    ausstellenVorbehalten ja ja nein ja nein = nein := by decide

/-- Wo die Eigentumsübertragung geschehen ist. -/
inductive Ort where
  | ewr
  | drittstaat
  | unbekannt
  deriving DecidableEq, Repr

/-- Was weitergegeben wird. -/
inductive Traeger where
  | werkstueck
  /-- Zur dauerhaften Nutzung heruntergeladenes E-Book. -/
  | eBookDownload
  /-- Anderer Download (Musik, Film). -/
  | andererDownload
  deriving DecidableEq, Repr

/-- § 16 Abs 3: Ist das Verbreitungsrecht an diesem Stück erschöpft? Mit Einwilligung, durch Eigentumsübertragung, im EWR. Das E-Book wird nach dem EuGH nicht
    verbreitet (C-263/18), also tritt nichts ein; für andere Downloads ist nichts entschieden.
    @key 10001848/p16/abs3 -/
def erschoepft (t : Traeger) (mitEinwilligung eigentumUebertragen : Wertung) (o : Ort) : Wertung :=
  match t with
  | .eBookDownload => nein
  | .andererDownload => offen
  | .werkstueck =>
    und mitEinwilligung (und eigentumUebertragen (match o with | .ewr => ja | .drittstaat => nein | .unbekannt => offen))

theorem urhg_ebook_keine_erschoepfung (e u : Wertung) (o : Ort) : erschoepft .eBookDownload e u o = nein := rfl

theorem urhg_gebrauchtes_buch_darf_weiterverkauft : erschoepft .werkstueck ja ja .ewr = ja := rfl

theorem urhg_erschoepfung_beispiele :
    erschoepft .werkstueck ja ja .drittstaat = nein ∧ erschoepft .werkstueck ja ja .unbekannt = offen ∧ erschoepft .werkstueck nein ja .ewr = nein ∧
    erschoepft .werkstueck ja nein .ewr = nein ∧ erschoepft .andererDownload ja ja .ewr = offen := by decide

/-- § 16 Abs 4: Werkstücke eines Werks der bildenden Künste, die Zugehör einer unbeweglichen Sache sind, unterliegen dem Verbreitungsrecht nicht.
    @key 10001848/p16/abs4 -/
def zubehoerAusgenommen (werkDerBildendenKunst zubehoerUnbeweglicheSache : Wertung) : Wertung := und werkDerBildendenKunst zubehoerUnbeweglicheSache

theorem urhg_zubehoer_beispiele : zubehoerAusgenommen ja ja = ja ∧ zubehoerAusgenommen nein ja = nein ∧ zubehoerAusgenommen ja nein = nein := by decide

/-! ## § 16a: Vermieten und Verleihen -/

/-- Art der Überlassung (§ 16a Abs 3). -/
inductive Ueberlassung where
  | vermieten
  | verleihen
  /-- Befristet, ohne Erwerbszweck und ohne öffentliche Einrichtung: private Leihe. -/
  | privateLeihe
  /-- Nicht zeitlich begrenzt (etwa Verkauf oder Schenkung). -/
  | dauerhaft
  deriving DecidableEq, Repr

/-- § 16a Abs 3: Vermieten dient Erwerbszwecken, Verleihen nicht und geschieht durch eine der Öffentlichkeit zugängliche Einrichtung; beides zeitlich begrenzt.
    @key 10001848/p16a/abs3 -/
def ueberlassungsart (zeitlichBegrenzt erwerbszwecke oeffentlicheEinrichtung : Bool) : Ueberlassung :=
  if !zeitlichBegrenzt then .dauerhaft else if erwerbszwecke then .vermieten else if oeffentlicheEinrichtung then .verleihen else .privateLeihe

theorem urhg_ueberlassungsart_beispiele :
    ueberlassungsart true true true = .vermieten ∧ ueberlassungsart true true false = .vermieten ∧ ueberlassungsart true false true = .verleihen ∧
    ueberlassungsart true false false = .privateLeihe ∧ ueberlassungsart false true true = .dauerhaft := by decide

/-- Wozu oder was überlassen wird (§ 16a Abs 4). -/
inductive Ausnahme where
  | keine
  /-- Z 1: zum Zweck der Rundfunksendung, des öffentlichen Vortrags, der Aufführung oder Vorführung. -/
  | sendungOderVortrag
  /-- Z 2: Werke der angewandten Kunst. -/
  | angewandteKunst
  deriving DecidableEq, Repr

/-- Was § 16a für die Weitergabe eines Werkstücks ergibt. -/
inductive Weitergabe where
  /-- Die Erschöpfung gilt: ohne Erlaubnis und ohne Vergütung nach diesen Bestimmungen. -/
  | durchErschoepfungFrei
  /-- Verleihen: erlaubnisfrei, aber mit angemessener Vergütung. -/
  | freiGegenVerguetung
  /-- Die Erschöpfung hilft nicht. -/
  | erschoepfungHilftNicht
  /-- Private Leihe: kein Verbreiten (4 Ob 61/16y), das Verbreitungsrecht ist nicht berührt. -/
  | keinVerbreiten
  | offen
  deriving DecidableEq, Repr

/-- § 16a Abs 1, 2, 4: Überlassen eines Werkstücks; `erschoepfungDesStuecks`: Ergebnis von `erschoepft`.
    @key 10001848/p16a/abs1
    @key 10001848/p16a/abs2/satz1
    @key 10001848/p16a/abs4/z1
    @key 10001848/p16a/abs4/z2 -/
def weitergabe (a : Ueberlassung) (x : Ausnahme) (erschoepfungDesStuecks : Wertung) : Weitergabe :=
  match a with
  | .privateLeihe => .keinVerbreiten
  | _ =>
    match erschoepfungDesStuecks with
    | .nein => .erschoepfungHilftNicht
    | e =>
      match a, x with
      | .vermieten, .keine => .erschoepfungHilftNicht
      | .verleihen, .keine => if e = ja then .freiGegenVerguetung else .offen
      | _, _ => if e = ja then .durchErschoepfungFrei else .offen

theorem urhg_vermieten_nicht_erschoepft (e : Wertung) : weitergabe .vermieten .keine e = .erschoepfungHilftNicht := by
  cases e <;> rfl

theorem urhg_private_leihe_kein_verbreiten (x : Ausnahme) (e : Wertung) : weitergabe .privateLeihe x e = .keinVerbreiten := rfl

theorem urhg_weitergabe_beispiele :
    weitergabe .verleihen .keine ja = .freiGegenVerguetung ∧ weitergabe .dauerhaft .keine ja = .durchErschoepfungFrei ∧
    weitergabe .vermieten .sendungOderVortrag ja = .durchErschoepfungFrei ∧ weitergabe .verleihen .angewandteKunst ja = .durchErschoepfungFrei ∧
    weitergabe .verleihen .keine offen = .offen ∧ weitergabe .dauerhaft .keine offen = .offen ∧ weitergabe .verleihen .keine nein = .erschoepfungHilftNicht ∧
    weitergabe .dauerhaft .keine nein = .erschoepfungHilftNicht ∧ weitergabe .vermieten .angewandteKunst nein = .erschoepfungHilftNicht := by decide

/-- § 16a Abs 2 Satz 2: Wer kann den Verleihvergütungsanspruch geltend machen? -/
inductive Geltendmacher where
  | verwertungsgesellschaft
  | urheber
  deriving DecidableEq, Repr

/-- @key 10001848/p16a/abs2/satz2 -/
def verleihanspruchGeltendmachbar : Geltendmacher → Bool
  | .verwertungsgesellschaft => true
  | .urheber => false

theorem urhg_nur_ueber_verwertungsgesellschaft :
    verleihanspruchGeltendmachbar .verwertungsgesellschaft = true ∧ verleihanspruchGeltendmachbar .urheber = false := by decide

/-- Wer anderen das Vermieten oder Verleihen gegen Entgelt gestattet. -/
inductive Gestattender where
  | werknutzungsberechtigter
  /-- Filmhersteller nach § 38 Abs 1. -/
  | filmhersteller
  | andere
  deriving DecidableEq, Repr

/-- § 16a Abs 5 Satz 1: unverzichtbarer Anspruch auf angemessenen Anteil am Entgelt.
    @key 10001848/p16a/abs5/satz1 -/
def anteilAmEntgelt (g : Gestattender) (gegenEntgelt : Wertung) : Anspruchsfolge :=
  match g with
  | .andere => .nichtAusDieser
  | _ => folgtWenn gegenEntgelt

/-- § 16a Abs 5 Satz 2: Steht die Verleihvergütung einem anderen zu, hat der Urheber einen unverzichtbaren Anspruch auf Anteil daran.
    @key 10001848/p16a/abs5/satz2 -/
def anteilAmVerleih (vergütungStehtAnderemZu : Wertung) : Anspruchsfolge := folgtWenn vergütungStehtAnderemZu

theorem urhg_anteil_beispiele :
    anteilAmEntgelt .werknutzungsberechtigter ja = .besteht ∧ anteilAmEntgelt .filmhersteller ja = .besteht ∧ anteilAmEntgelt .andere ja = .nichtAusDieser ∧
    anteilAmEntgelt .filmhersteller nein = .nichtAusDieser ∧ anteilAmVerleih ja = .besteht ∧ anteilAmVerleih nein = .nichtAusDieser := by decide

end AustrianLawLean.UrhG.Verwertungsrechte
