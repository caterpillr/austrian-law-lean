import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: angemessenes Entgelt, Schadenersatz, Gewinn, Haftung des Unternehmers und mehrerer (§§ 86 bis 89 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 86 (`NOR40241420`), § 87 (`NOR40173338`),
§ 88 (`NOR12024496`), § 89 (`NOR12024497`).

Zitate:
* **§ 86 Abs 1 Schlussteil UrhG:** „hat, auch wenn ihn kein Verschulden trifft, dem Verletzten, dessen Einwilligung einzuholen gewesen wäre, ein angemessenes Entgelt zu
  zahlen.“
* **§ 87 Abs 1 UrhG:** „Wer durch eine Zuwiderhandlung gegen dieses Gesetz einen anderen schuldhaft schädigt, hat dem Verletzten ohne Rücksicht auf den Grad des
  Verschuldens auch den entgangenen Gewinn zu ersetzen.“
* **§ 87 Abs 3 UrhG:** „Der Verletzte, dessen Einwilligung einzuholen gewesen wäre, kann als Ersatz des ihm schuldhaft zugefügten Vermögensschadens (Abs. 1), wenn kein
  höherer Schaden nachgewiesen wird, das Doppelte des ihm nach § 86 gebührenden Entgelts begehren.“
* **§ 87 Abs 5 UrhG:** „Neben einem angemessenen Entgelt (§ 86) oder der Herausgabe des Gewinnes (Absatz 4) kann ein Ersatz des Vermögensschadens nur begehrt werden,
  soweit er das Entgelt oder den herauszugebenden Gewinn übersteigt.“
* **§ 88 Abs 1 UrhG:** „Wird der einen Anspruch auf angemessenes Entgelt (§ 86) begründende Eingriff im Betrieb eines Unternehmens von einem Bediensteten oder
  Beauftragten begangen, so trifft die Pflicht zur Zahlung des Entgeltes den Inhaber des Unternehmens.“
* **§ 89 UrhG:** „Soweit derselbe Anspruch auf ein angemessenes Entgelt (§ 86), auf Schadenersatz (§ 87, Absatz 1 bis 3) oder auf Herausgabe des Gewinnes
  (§ 87, Absatz 4) gegen mehrere Personen begründet ist, haften sie zur ungeteilten Hand.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 86 in dieser Fassung seit 1. Jänner 2022 (Z 7, die Presseveröffentlichung, ist neu; § 76f erfasst nur Nutzungen nach Inkrafttreten, § 116 Abs 18), § 87 seit
1. Oktober 2015, §§ 88 und 89 seit 1936. Die Funktionen rechnen die heutige Fassung; ältere Fassungen sind nicht geprüft. Ob das Schutzrecht noch läuft, rechnen die
Module zu den Schutzfristen; hier ist es Eingabe. Die Höhe des angemessenen Entgelts, des Schadens und des Gewinns sind Eingaben.

## Rechtsprechung

Abfragen `ris.py judikatur "UrhG §86" --gericht Justiz` (23 Rechtssätze) und `"UrhG §87"` (60), alle geholt; §§ 88 und 89 (10 und 1).
* **RS0019890 (OGH 4Ob406/81 u. a.):** »Kein Anspruch auf "angemessenes Entgelt" bei Verletzung des Rechts am eigenen Bild, jedoch Ansprüche nach § 1041 ABGB,
  wenn der geldwerte Bekanntheitsgrad einer Persönlichkeit ausgenützt wird, da die Verletzung dieses Rechtsguts nicht ausschließlich dem - abschließend
  geregelten - Bereich des UrhG angehört.« Diesen Verwendungsanspruch rechnet das Modul nicht.
* **RS0077086 (OGH 4Ob76/88 u. a.):** »Nur die Verletzung der dem Lichtbildhersteller gemäß § 74 Abs 1 UrhG zustehenden Verwertungsrechte kann überhaupt einen
  Bereicherungsanspruch nach § 86 UrhG in der Form einer angemessenen Lizenzgebühr für den unbefugten Gebrauch des geschützten Immaterialgutes auslösen.«
* **RS0078177 (OGH 4Ob52/94 u. a.):** Die empfindliche Kränkung des § 87 Abs 2 kann auch aus einer Verletzung des Bildnisschutzes folgen.
* **RS0077369 (OGH 3Ob175/56 u. a.):** »Grundsätzlich gebührt eine Entschädigung nach § 87 Abs 2 UrhG nur bei einer ernsten Beeinträchtigung des Verletzten, die den
  mit jeder Zuwiderhandlung verbundenen natürlichen Ärger überschreitet (vgl 3 Ob 178/53 = ÖBl 1953,66).«
* **RS0111242 (OGH 4Ob292/98i u. a.):** »Um die Schadenspauschalierung nach § 87 Abs 3 UrhG in Anspruch nehmen zu können, muss der Kläger nur behaupten und
  beweisen, dass der Verletzer das Werk auf eine dem Urheber vorbehaltene Art verwertet hat und dass dafür ein bestimmtes Entgelt angemessen ist; einen konkreten
  Vermögensschaden muss er weder behaupten noch beweisen.«
* **RS0077383 (OGH 4Ob76/88, 6ObA1/20w):** § 87 Abs 3 kommt nur bei schuldhaften Eingriffen in Verwertungs- oder Werknutzungsrechte in Betracht.
* **RS0110105 (OGH 4Ob63/98p u. a.):** Das Doppelte enthält das Entgelt nach § 86; es gebührt nicht zusätzlich (zusammen das Doppelte, nicht das Dreifache).
* **RS0133246 (OGH 4Ob86/20f, 4Ob129/21f):** »Wer einen fremden urheberrechtlich geschützten Gegenstand nutzen will, muss sich über den Bestand des Schutzes wie
  auch über den Umfang seiner Nutzungsberechtigung Gewissheit verschaffen.« Anhalt für das Verschulden (Eingabe).
* **RS0125548 (OGH 4Ob163/09p u. a.):** »Der Anspruch nach § 86 Abs 1 UrhG besteht wegen seines bereicherungsrechtlichen Charakters nur gegen jene Person, die aus
  dem Eingriff in Rechte des Urhebers einen Nutzen zieht, nicht jedoch gegen Anstifter und Gehilfen.«
* **RS0135393 (OGH):** »§ 89 UrhG normiert entgegen § 1302 ABGB selbst bei fahrlässiger Nebentäterschaft und abgrenzbaren Kausalbeiträgen eine Solidarhaftung der
  (mehreren) Täter.«
* **RS0077345 (OGH):** Der Unternehmer haftet für das Entgelt nach § 86 ohne eigenes Verschulden.
* **RS0077434 (OGH):** Der herauszugebende Gewinn ist nicht der Umsatz; seine Höhe ist Eingabe.

## Spannungen

### § 87 Abs 3: Nachweis eines Schadens
**Art:** Höchstgericht.
**Wortlaut:** Das Doppelte kann begehrt werden, „wenn kein höherer Schaden nachgewiesen wird“.
**Rechtsprechung:** RS0077374 verlangte den Nachweis, dass überhaupt ein Vermögensschaden entstanden ist; RS0111242 (4Ob63/98p und folgende) geht davon ausdrücklich ab.
**Modell:** `vermoegensforderung` folgt der neueren Linie.

### § 87 Abs 2: Schwelle
**Art:** Einschränkung.
**Wortlaut:** Verlangt werden kann eine angemessene Entschädigung für die Nachteile ohne Vermögensschaden.
**Rechtsprechung:** RS0077369 verlangt eine Beeinträchtigung, die den mit jeder Zuwiderhandlung verbundenen Ärger übersteigt.
**Modell:** `immaterielleEntschaedigung` nimmt diese Schwelle als Eingabe.

**Wortlaut**
* § 87 Abs 4 Satz 3 nennt nur das Zurverfügungstellungsrecht „(§ 18a)“, das Recht des Urhebers. Ob er für andere Schutzgegenstände gilt, ist offen.
* § 87 Abs 5 nennt Entgelt „oder“ Gewinnherausgabe; ob beide nebeneinander zustehen, ist nicht geregelt und nicht gerechnet.

**Annahmen:** Ob eine Nutzung unbefugt ist, ob sie schuldhaft war, ob Nachteile ohne Vermögensschaden über den Ärger hinausgehen und ob jemand den Eingriff kannte oder
kennen musste, sind Wertungen.

## Nicht modelliert

* Höhe des angemessenen Entgelts (RS0077349: gleichartige, im Voraus eingeholte Bewilligungen), des Schadens und des Gewinns.
* Der Verwendungsanspruch nach § 1041 ABGB.
* Abmahnkosten und Prozesskosten.
* Rechnungslegung und Auskunft: `UrhG.Auskunft`; Verjährung: `UrhG.Durchsetzung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86, 87, 88, 89 UrhG, OGH RS0019890, RS0077086, RS0077369, RS0111242, RS0110105, RS0135393 | `entgelt_beispiele`, `vermoegensforderung_beispiele`, `gewinn_beispiele`, `unternehmerhaftung_beispiele`

namespace AustrianLawLean.UrhG.Geldansprueche

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-- Worin der Eingriff besteht. Die ersten sieben sind die Ziffern des § 86 Abs 1. -/
inductive Eingriff where
  | werk
  | darbietungKuenstler
  | darbietungVeranstalter
  /-- Lichtbild oder Schallträger, Verwertungsrecht des Herstellers (§§ 74, 76). -/
  | lichtbildOderSchalltraeger
  | rundfunksendung
  | datenbank
  | presseveroeffentlichung
  /-- Bildnisschutz (§ 78), Briefschutz (§ 77), Titel (§ 80), Nennung und andere geistige Interessen: nicht in § 86 Abs 1. -/
  | persoenlichkeitOderTitel
  deriving DecidableEq, Repr

/-- Gehört der Eingriff zu den Ziffern des § 86 Abs 1? -/
def Eingriff.inParagraf86 : Eingriff → Bool
  | .persoenlichkeitOderTitel => false
  | _ => true

/-- Wie bei § 86 Abs 2 benutzt wurde. -/
inductive Handlung86 where
  /-- Rundfunksendung, öffentliche Wiedergabe oder öffentliche Zurverfügungstellung. -/
  | sendungWiedergabeZurVerfuegung
  | andere
  deriving DecidableEq, Repr

/-- § 86 Abs 2: Entfällt das Entgelt, weil die Nutzung nur wegen unzulässiger Träger verboten war und der Benutzer das ohne Verschulden nicht wusste?
    @key 10001848/p86/abs2 -/
def entfaelltNach86Abs2 (h : Handlung86) (nurWegenUnzulaessigerTraeger unbekanntOhneVerschulden : Wertung) : Wertung :=
  match h with
  | .andere => nein
  | .sendungWiedergabeZurVerfuegung => und nurWegenUnzulaessigerTraeger unbekanntOhneVerschulden

/-- § 86 Abs 1 und 2: Schuldet der Benutzer ein angemessenes Entgelt? Ohne Verschulden; nur der Benutzer, nicht Anstifter oder Gehilfen (RS0125548). Das Recht muss
    noch laufen.
    @key 10001848/p86/abs1/satz1
    @key 10001848/p86/abs1/z1
    @key 10001848/p86/abs1/z2
    @key 10001848/p86/abs1/z3
    @key 10001848/p86/abs1/z4
    @key 10001848/p86/abs1/z5
    @key 10001848/p86/abs1/z6
    @key 10001848/p86/abs1/z7
    @key 10001848/p86/abs1/s1 -/
def entgeltGeschuldet (e : Eingriff) (unbefugtBenutzt schutzLaeuft : Wertung) (h : Handlung86) (nurWegenUnzulaessigerTraeger unbekanntOhneVerschulden : Wertung) :
    Anspruchsfolge :=
  if !e.inParagraf86 then .nichtAusDieser else
  match und unbefugtBenutzt schutzLaeuft with
  | .nein => .nichtAusDieser
  | g => match entfaelltNach86Abs2 h nurWegenUnzulaessigerTraeger unbekanntOhneVerschulden with
    | .ja => .ausgeschlossen
    | .offen => .offen
    | .nein => folgtWenn g

/-- § 86 Abs 3: Wer einen Pressebericht dem § 79 zuwider benutzt, schuldet dem Nachrichtensammler ein angemessenes Entgelt, auch ohne Verschulden.
    @key 10001848/p86/abs3 -/
def entgeltNachrichtensammler (dem79Zuwider : Wertung) : Anspruchsfolge := folgtWenn dem79Zuwider

/-- § 87 Abs 1: Ersatz des Vermögensschadens einschließlich des entgangenen Gewinns, bei jedem Grad des Verschuldens.
    @key 10001848/p87/abs1 -/
def schadenersatz (zuwiderhandlung schaedigt schuldhaft : Wertung) : Anspruchsfolge := folgtWenn (und zuwiderhandlung (und schaedigt schuldhaft))

/-- § 87 Abs 2: Entschädigung für Nachteile ohne Vermögensschaden, nur bei schuldhafter Zuwiderhandlung und (RS0077369) wenn die Beeinträchtigung den üblichen Ärger
    übersteigt.
    @key 10001848/p87/abs2 -/
def immaterielleEntschaedigung (zuwiderhandlung schuldhaft ueberAergerHinaus : Wertung) : Anspruchsfolge :=
  folgtWenn (und zuwiderhandlung (und schuldhaft ueberAergerHinaus))

/-- § 87 Abs 3: Steht das Doppelte des Entgelts offen? Nur für die Eingriffe des § 86 (RS0077383, RS0077086) und nur bei Verschulden.
    @key 10001848/p87/abs3 -/
def doppeltesEntgelt (e : Eingriff) (zuwiderhandlung schuldhaft : Wertung) : Anspruchsfolge :=
  if !e.inParagraf86 then .nichtAusDieser else folgtWenn (und zuwiderhandlung schuldhaft)

/-- § 87 Abs 3 und 5 mit § 86: Was kann für den Vermögensschaden zusammen mit dem Entgelt verlangt werden (in Cent)? Ohne Verschulden nur das Entgelt. Bei Verschulden
    mindestens das Doppelte (RS0110105: das Entgelt ist darin enthalten); ein höherer nachgewiesener Schaden geht vor. `nachgewiesen`: der nachgewiesene
    Vermögensschaden insgesamt. Immaterieller Schaden (Abs 2) kommt eigens dazu.
    @key 10001848/p87/abs3 -/
def vermoegensforderung (e : Eingriff) (schuldhaft : Wertung) (entgeltCent nachgewiesenCent : Nat) : Option Nat :=
  if !e.inParagraf86 then none else
  match schuldhaft with
  | .ja => some (max (2 * entgeltCent) nachgewiesenCent)
  | .nein => some entgeltCent
  | .offen => none

/-- § 87 Abs 5: Wie viel Vermögensschaden kann neben dem Entgelt oder dem herauszugebenden Gewinn verlangt werden? Nur der Überschuss.
    @key 10001848/p87/abs5 -/
def schadenNeben (schadenCent entgeltOderGewinnCent : Nat) : Nat := schadenCent - entgeltOderGewinnCent

/-- Was für § 87 Abs 4 verwertet wird. -/
inductive Gegenstand4 where
  | werk
  | darbietung
  | rundfunksendung
  | lichtbild
  | schalltraeger
  | anderes
  deriving DecidableEq, Repr

/-- Die Verwertungshandlung für § 87 Abs 4. -/
inductive Verwertung4 where
  | vervielfaeltigen
  | verbreiten
  /-- Eine Darbietung oder Sendung auf einem Bild- oder Schallträger verwerten. -/
  | aufTraegerVerwerten
  /-- Das Zurverfügungstellungsrecht (§ 18a) verletzen. -/
  | zurVerfuegungStellen
  | sonstige
  deriving DecidableEq, Repr

/-- Ist die Handlung eine, für die § 87 Abs 4 den Gewinn gibt? Bei anderen Gegenständen als dem Werk ist Satz 3 offen. -/
def gewinnfall : Gegenstand4 → Verwertung4 → Wertung
  | .werk, .vervielfaeltigen | .werk, .verbreiten | .werk, .zurVerfuegungStellen => ja
  | .darbietung, .aufTraegerVerwerten | .rundfunksendung, .aufTraegerVerwerten => ja
  | .lichtbild, .vervielfaeltigen | .lichtbild, .verbreiten | .schalltraeger, .vervielfaeltigen | .schalltraeger, .verbreiten => ja
  | .darbietung, .zurVerfuegungStellen | .rundfunksendung, .zurVerfuegungStellen | .lichtbild, .zurVerfuegungStellen
  | .schalltraeger, .zurVerfuegungStellen => offen
  | _, _ => nein

/-- § 87 Abs 4: Herausgabe des Gewinns bei unbefugtem, schuldhaftem Eingriff.
    @key 10001848/p87/abs4/satz1
    @key 10001848/p87/abs4/satz2
    @key 10001848/p87/abs4/satz3 -/
def gewinnherausgabe (g : Gegenstand4) (v : Verwertung4) (unbefugt schuldhaft : Wertung) : Anspruchsfolge :=
  folgtWenn (und (gewinnfall g v) (und unbefugt schuldhaft))

/-- § 88 Abs 1: Bei Eingriffen eines Bediensteten oder Beauftragten im Betrieb trifft das Entgelt den Inhaber, ohne eigenes Verschulden.
    @key 10001848/p88/abs1 -/
def inhaberSchuldetEntgelt (entgeltBegruendet imBetrieb vonHilfsperson : Wertung) : Anspruchsfolge :=
  folgtWenn (und entgeltBegruendet (und imBetrieb vonHilfsperson))

/-- § 88 Abs 2: Der Inhaber haftet für den Schaden (§ 87 Abs 1 bis 3) und auf Herausgabe des Gewinns (Abs 4), wenn er die Zuwiderhandlung kannte oder kennen musste.
    Die Bediensteten haften daneben.
    @key 10001848/p88/abs2/satz1
    @key 10001848/p88/abs2/satz2 -/
def inhaberHaftetNach87 (zuwiderhandlungImBetrieb vonHilfsperson bekannt mussteBekanntSein : Wertung) : Anspruchsfolge :=
  folgtWenn (und (und zuwiderhandlungImBetrieb vonHilfsperson) (oder bekannt mussteBekanntSein))

/-- § 89: Besteht derselbe Anspruch auf Entgelt, Schadenersatz oder Gewinn gegen mehrere, haftet jeder für das Ganze, der Gläubiger bekommt es nur einmal; wie viel kann
    er von einem noch verlangen? `none`: § 89 sagt nichts.
    @key 10001848/p89/t1 -/
def vonEinemVerlangbar (selberAnspruchGegenMehrere : Bool) (forderungCent vonAnderenGezahltCent : Nat) : Option Nat :=
  AustrianLawLean.MarkSchG.Ansprueche.vonEinemVerlangbar selberAnspruchGegenMehrere forderungCent vonAnderenGezahltCent

/-! ## Sätze -/

theorem entgelt_beispiele :
    entgeltGeschuldet .lichtbildOderSchalltraeger ja ja .andere ja ja = .besteht ∧ entgeltGeschuldet .werk ja ja .andere nein nein = .besteht ∧
    entgeltGeschuldet .darbietungKuenstler ja ja .andere nein nein = .besteht ∧ entgeltGeschuldet .darbietungVeranstalter ja ja .andere nein nein = .besteht ∧
    entgeltGeschuldet .rundfunksendung ja ja .andere nein nein = .besteht ∧ entgeltGeschuldet .datenbank ja ja .andere nein nein = .besteht ∧
    entgeltGeschuldet .presseveroeffentlichung ja ja .andere nein nein = .besteht ∧ entgeltGeschuldet .persoenlichkeitOderTitel ja ja .andere nein nein = .nichtAusDieser ∧
    entgeltGeschuldet .werk nein ja .andere nein nein = .nichtAusDieser ∧ entgeltGeschuldet .werk ja nein .andere nein nein = .nichtAusDieser ∧
    entgeltGeschuldet .werk offen ja .andere nein nein = .offen ∧
    entgeltGeschuldet .werk ja ja .sendungWiedergabeZurVerfuegung ja ja = .ausgeschlossen ∧ entgeltGeschuldet .werk ja ja .sendungWiedergabeZurVerfuegung ja nein = .besteht ∧
    entgeltGeschuldet .werk ja ja .sendungWiedergabeZurVerfuegung nein ja = .besteht ∧ entgeltGeschuldet .werk ja ja .sendungWiedergabeZurVerfuegung offen ja = .offen ∧
    entgeltNachrichtensammler ja = .besteht ∧ entgeltNachrichtensammler nein = .nichtAusDieser := by decide

theorem schaden_beispiele :
    schadenersatz ja ja ja = .besteht ∧ schadenersatz ja ja nein = .nichtAusDieser ∧ schadenersatz ja nein ja = .nichtAusDieser ∧ schadenersatz nein ja ja = .nichtAusDieser ∧
    immaterielleEntschaedigung ja ja ja = .besteht ∧ immaterielleEntschaedigung ja ja nein = .nichtAusDieser ∧ immaterielleEntschaedigung ja nein ja = .nichtAusDieser ∧
    immaterielleEntschaedigung nein ja ja = .nichtAusDieser ∧ immaterielleEntschaedigung ja ja offen = .offen ∧
    doppeltesEntgelt .werk ja ja = .besteht ∧ doppeltesEntgelt .persoenlichkeitOderTitel ja ja = .nichtAusDieser ∧ doppeltesEntgelt .werk ja nein = .nichtAusDieser ∧
    doppeltesEntgelt .werk nein ja = .nichtAusDieser := by decide

theorem vermoegensforderung_beispiele :
    vermoegensforderung .lichtbildOderSchalltraeger ja 10000 0 = some 20000 ∧ vermoegensforderung .lichtbildOderSchalltraeger ja 10000 15000 = some 20000 ∧
    vermoegensforderung .lichtbildOderSchalltraeger ja 10000 35000 = some 35000 ∧ vermoegensforderung .lichtbildOderSchalltraeger nein 10000 35000 = some 10000 ∧
    vermoegensforderung .lichtbildOderSchalltraeger offen 10000 0 = none ∧ vermoegensforderung .persoenlichkeitOderTitel ja 10000 0 = none ∧
    schadenNeben 15000 10000 = 5000 ∧ schadenNeben 9000 10000 = 0 := by decide

theorem gewinn_beispiele :
    gewinnherausgabe .werk .vervielfaeltigen ja ja = .besteht ∧ gewinnherausgabe .werk .verbreiten ja ja = .besteht ∧
    gewinnherausgabe .werk .zurVerfuegungStellen ja ja = .besteht ∧ gewinnherausgabe .werk .sonstige ja ja = .nichtAusDieser ∧
    gewinnherausgabe .werk .aufTraegerVerwerten ja ja = .nichtAusDieser ∧ gewinnherausgabe .darbietung .aufTraegerVerwerten ja ja = .besteht ∧
    gewinnherausgabe .rundfunksendung .aufTraegerVerwerten ja ja = .besteht ∧ gewinnherausgabe .darbietung .vervielfaeltigen ja ja = .nichtAusDieser ∧
    gewinnherausgabe .lichtbild .vervielfaeltigen ja ja = .besteht ∧ gewinnherausgabe .lichtbild .verbreiten ja ja = .besteht ∧
    gewinnherausgabe .schalltraeger .vervielfaeltigen ja ja = .besteht ∧ gewinnherausgabe .schalltraeger .verbreiten ja ja = .besteht ∧
    gewinnherausgabe .lichtbild .zurVerfuegungStellen ja ja = .offen ∧ gewinnherausgabe .darbietung .zurVerfuegungStellen ja ja = .offen ∧
    gewinnherausgabe .rundfunksendung .zurVerfuegungStellen ja ja = .offen ∧ gewinnherausgabe .schalltraeger .zurVerfuegungStellen ja ja = .offen ∧
    gewinnherausgabe .anderes .vervielfaeltigen ja ja = .nichtAusDieser ∧ gewinnherausgabe .werk .vervielfaeltigen ja nein = .nichtAusDieser ∧
    gewinnherausgabe .werk .vervielfaeltigen nein ja = .nichtAusDieser := by decide

theorem unternehmerhaftung_beispiele :
    inhaberSchuldetEntgelt ja ja ja = .besteht ∧ inhaberSchuldetEntgelt ja nein ja = .nichtAusDieser ∧ inhaberSchuldetEntgelt ja ja nein = .nichtAusDieser ∧
    inhaberSchuldetEntgelt nein ja ja = .nichtAusDieser ∧ inhaberHaftetNach87 ja ja ja nein = .besteht ∧ inhaberHaftetNach87 ja ja nein ja = .besteht ∧
    inhaberHaftetNach87 ja ja nein nein = .nichtAusDieser ∧ inhaberHaftetNach87 ja nein ja nein = .nichtAusDieser ∧ inhaberHaftetNach87 nein ja ja nein = .nichtAusDieser ∧
    inhaberHaftetNach87 ja ja offen nein = .offen ∧ vonEinemVerlangbar true 10000 4000 = some 6000 ∧ vonEinemVerlangbar false 10000 4000 = none := by decide

end AustrianLawLean.UrhG.Geldansprueche
