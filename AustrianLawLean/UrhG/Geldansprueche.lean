import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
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

§ 86 in dieser Fassung seit 1. Jänner 2022 (Z 7, die Presseveröffentlichung, ist neu; § 76f erfasst nur Nutzungen nach Inkrafttreten, § 116 Abs 18: `entgeltGeschuldet`
rechnet den Nutzungstag), § 87 seit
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
* **RS0019890** trägt auch `verwendungsanspruchNach1041`.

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
* § 87 Abs 4 Satz 3 nennt nur das Zurverfügungstellungsrecht „(§ 18a)“. Lesart: Es gilt auch dort, wo das Gesetz § 18a für entsprechend anwendbar erklärt (ausübende
  Künstler § 68 Abs 4, Lichtbilder § 74 Abs 7, Schallträger § 76 Abs 6, Rundfunksendungen § 76a Abs 5, Presseveröffentlichungen § 76f Abs 5). Für die Datenbank (§ 76d Abs 5
  nennt § 18a nicht), den Veranstalter (nur mittelbar über § 72 Abs 5) sowie Bildnis, Brief und Titel ist es offen.
* § 87 Abs 5 nennt Entgelt „oder“ Gewinnherausgabe; ob beide nebeneinander zustehen, ist nicht geregelt und nicht gerechnet.

**Annahmen:** Ob eine Nutzung unbefugt ist, ob sie schuldhaft war, ob Nachteile ohne Vermögensschaden über den Ärger hinausgehen und ob jemand den Eingriff kannte oder
kennen musste, sind Wertungen.

## Nicht modelliert

* Höhe des angemessenen Entgelts (RS0077349: gleichartige, im Voraus eingeholte Bewilligungen), des Schadens und des Gewinns.
* Höhe des Verwendungsanspruchs nach § 1041 ABGB.
* Abmahnkosten und Prozesskosten.
* Rechnungslegung und Auskunft: `UrhG.Auskunft`; Verjährung: `UrhG.Durchsetzung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 86, 87, 88, 89 UrhG, OGH RS0019890, RS0077086, RS0077369, RS0111242, RS0110105, RS0135393 | `entgelt_beispiele`, `vermoegensforderung_beispiele`, `gewinn_beispiele`, `unternehmerhaftung_beispiele`

namespace AustrianLawLean.UrhG.Geldansprueche

open AustrianLawLean.Grundlagen (Datum)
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
    noch laufen. Bei einer Presseveröffentlichung nur für Nutzungen ab dem 1. Jänner 2022 (§ 116 Abs 13 und 18); `schutzLaeuft` umfasst dort auch, dass sie nach dem
    5. Juni 2019 hergestellt wurde.
    @key 10001848/p86/abs1/satz1
    @key 10001848/p86/abs1/z1
    @key 10001848/p86/abs1/z2
    @key 10001848/p86/abs1/z3
    @key 10001848/p86/abs1/z4
    @key 10001848/p86/abs1/z5
    @key 10001848/p86/abs1/z6
    @key 10001848/p86/abs1/z7
    @key 10001848/p86/abs1/s1 -/
def entgeltGeschuldet (e : Eingriff) (nutzung : Datum) (unbefugtBenutzt schutzLaeuft : Wertung) (h : Handlung86)
    (nurWegenUnzulaessigerTraeger unbekanntOhneVerschulden : Wertung) : Anspruchsfolge :=
  if !e.inParagraf86 || (e == .presseveroeffentlichung && Datum.lt nutzung ⟨2022, 1, 1⟩) then .nichtAusDieser else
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

/-- § 87 Abs 3: Steht das Doppelte des Entgelts offen? Nur, wenn das Entgelt nach § 86 geschuldet ist (`entgelt`: Ergebnis von `entgeltGeschuldet`; RS0077383,
    RS0077086) und bei Verschulden. Ein Schaden muss nicht nachgewiesen werden (RS0111242).
    @key 10001848/p87/abs3 -/
def doppeltesEntgelt (entgelt : Anspruchsfolge) (zuwiderhandlung schuldhaft : Wertung) : Anspruchsfolge :=
  match und zuwiderhandlung schuldhaft, entgelt with
  | .nein, _ => .nichtAusDieser
  | _, .nichtAusDieser => .nichtAusDieser
  | _, .ausgeschlossen => .ausgeschlossen
  | .ja, .besteht => .besteht
  | _, _ => .offen

/-- Ein Betrag oder sein Fehlen. `nichtAusDieser` heißt: Aus dieser Bestimmung gibt es nichts; `offen`: Auch der Rahmen steht nicht fest. -/
inductive Betrag where
  | betrag (cent : Nat)
  /-- Je nach dem offenen Umstand zwischen `vonCent` und `bisCent`. -/
  | spanne (vonCent bisCent : Nat)
  | nichtAusDieser
  | offen
  deriving DecidableEq, Repr

/-- § 86 mit § 87 Abs 1, 3 und 5: Was kann für Entgelt und Vermögensschaden zusammen verlangt werden (in Cent)? `entgelt`: Ergebnis von `entgeltGeschuldet` (oder
    `entgeltNachrichtensammler`). Ohne Verschulden nur das Entgelt. Bei Verschulden mit Entgelt mindestens das Doppelte (RS0110105: das Entgelt ist darin enthalten),
    ein höherer nachgewiesener Schaden geht vor. Ohne Entgelt (Bildnis, Brief, Titel, Nennung) nur der nachgewiesene Schaden nach Abs 1, nichts verdoppelt.
    Ist das Verschulden offen, ein Rahmen. `nachgewiesen`: der nachgewiesene Vermögensschaden insgesamt. Immaterieller Schaden (Abs 2) kommt eigens dazu; die
    Gewinnherausgabe (Abs 4) ist nicht enthalten.
    @key 10001848/p87/abs3 -/
def vermoegensforderung (entgelt : Anspruchsfolge) (zuwiderhandlung schuldhaft : Wertung) (entgeltCent nachgewiesenCent : Nat) : Betrag :=
  match entgelt with
  | .offen => .offen
  | .besteht =>
    match und zuwiderhandlung schuldhaft with
    | .ja => .betrag (max (2 * entgeltCent) nachgewiesenCent)
    | .nein => .betrag entgeltCent
    | .offen => .spanne entgeltCent (max (2 * entgeltCent) nachgewiesenCent)
  | _ =>
    match und zuwiderhandlung schuldhaft with
    | .ja => .betrag nachgewiesenCent
    | .nein => .nichtAusDieser
    | .offen => .offen

/-- § 87 Abs 5: Wie viel Vermögensschaden kann neben dem Entgelt oder dem herauszugebenden Gewinn verlangt werden? Nur der Überschuss.
    @key 10001848/p87/abs5 -/
def schadenNeben (schadenCent entgeltOderGewinnCent : Nat) : Nat := schadenCent - entgeltOderGewinnCent

/-- Was für § 87 Abs 4 verwertet wird. -/
inductive Gegenstand4 where
  /-- Werk der Literatur oder Kunst. -/
  | werk
  /-- Darbietung eines ausübenden Künstlers (§ 68). -/
  | darbietung
  /-- Darbietung, Recht des Veranstalters (§ 72). -/
  | veranstalter
  | rundfunksendung
  | lichtbild
  | schalltraeger
  | presseveroeffentlichung
  | datenbank
  /-- Bildnis, Brief oder Titel. -/
  | bildnisBriefTitel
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

/-- Ist die Handlung eine, für die § 87 Abs 4 den Gewinn gibt? Satz 1: Vervielfältigen und Verbreiten eines Werks; Satz 2: Darbietung (§ 68 Abs 1) und Rundfunksendung
    (§ 76a) auf Bild- oder Schallträgern verwerten, auch durch Vervielfältigen und Verbreiten der Träger, sowie Vervielfältigen und Verbreiten von Lichtbild und
    Schallträger; Satz 3: Zurverfügungstellen, wo das Gesetz § 18a für anwendbar erklärt (Lesart), sonst offen. -/
def gewinnfall : Gegenstand4 → Verwertung4 → Wertung
  | .werk, .vervielfaeltigen | .werk, .verbreiten => ja
  | .darbietung, .vervielfaeltigen | .darbietung, .verbreiten | .darbietung, .aufTraegerVerwerten => ja
  | .rundfunksendung, .vervielfaeltigen | .rundfunksendung, .verbreiten | .rundfunksendung, .aufTraegerVerwerten => ja
  | .lichtbild, .vervielfaeltigen | .lichtbild, .verbreiten | .schalltraeger, .vervielfaeltigen | .schalltraeger, .verbreiten => ja
  | .werk, .zurVerfuegungStellen | .darbietung, .zurVerfuegungStellen | .rundfunksendung, .zurVerfuegungStellen => ja
  | .lichtbild, .zurVerfuegungStellen | .schalltraeger, .zurVerfuegungStellen | .presseveroeffentlichung, .zurVerfuegungStellen => ja
  | .veranstalter, .zurVerfuegungStellen | .datenbank, .zurVerfuegungStellen | .bildnisBriefTitel, .zurVerfuegungStellen => offen
  | _, _ => nein

/-- § 87 Abs 4: Herausgabe des Gewinns bei unbefugtem, schuldhaftem Eingriff.
    @key 10001848/p87/abs4/satz1
    @key 10001848/p87/abs4/satz2
    @key 10001848/p87/abs4/satz3 -/
def gewinnherausgabe (g : Gegenstand4) (v : Verwertung4) (unbefugt schuldhaft : Wertung) : Anspruchsfolge :=
  folgtWenn (und (gewinnfall g v) (und unbefugt schuldhaft))

/-- RS0019890: Wer den geldwerten Bekanntheitsgrad einer Person durch unbefugte Verwendung ihres Bildnisses ausnützt, schuldet nach § 1041 ABGB Verwendungsentgelt; das
    UrhG regelt diesen Fall nicht abschließend. Ohne Ausnützung sagt der Rechtssatz nichts. -/
def verwendungsanspruchNach1041 (bildnisUnbefugt bekanntheitAusgenuetzt : Wertung) : Anspruchsfolge := folgtWenn (und bildnisUnbefugt bekanntheitAusgenuetzt)

/-- § 88 Abs 1: Bei Eingriffen eines Bediensteten oder Beauftragten im Betrieb trifft das Entgelt den Inhaber, ohne eigenes Verschulden.
    @key 10001848/p88/abs1 -/
def inhaberSchuldetEntgelt (entgeltBegruendet imBetrieb vonHilfsperson : Wertung) : Anspruchsfolge :=
  folgtWenn (und entgeltBegruendet (und imBetrieb vonHilfsperson))

/-- § 88 Abs 2 Satz 1: Der Inhaber haftet für den durch die Zuwiderhandlung eines Bediensteten oder Beauftragten im Betrieb verursachten Schaden (§ 87 Abs 1 bis 3),
    wenn er sie kannte oder kennen musste. Die Bediensteten haften daneben, falls sie ersatzpflichtig sind.
    @key 10001848/p88/abs2/satz1 -/
def inhaberHaftetSchaden (zuwiderhandlungImBetrieb vonHilfsperson schadenVerursacht bekannt mussteBekanntSein : Wertung) : Anspruchsfolge :=
  folgtWenn (und (und zuwiderhandlungImBetrieb (und vonHilfsperson schadenVerursacht)) (oder bekannt mussteBekanntSein))

/-- § 88 Abs 2 Satz 2: „In einem solchen Falle“ trifft den Inhaber auch die Gewinnherausgabe nach § 87 Abs 4; `gewinnfall`: ist die Zuwiderhandlung eine, für die
    Abs 4 den Gewinn gibt (`gewinnfall`)? `eingriffSchuldhaft`: Abs 4 gibt den Gewinn aus dem schuldhaften Eingriff.
    @key 10001848/p88/abs2/satz2 -/
def inhaberSchuldetGewinn (zuwiderhandlungImBetrieb vonHilfsperson gewinnfall eingriffSchuldhaft bekannt mussteBekanntSein : Wertung) : Anspruchsfolge :=
  folgtWenn (und (und zuwiderhandlungImBetrieb (und vonHilfsperson (und gewinnfall eingriffSchuldhaft))) (oder bekannt mussteBekanntSein))

/-- § 89: Besteht derselbe Anspruch auf Entgelt, Schadenersatz oder Gewinn gegen mehrere, haftet jeder für das Ganze, der Gläubiger bekommt es nur einmal; wie viel kann
    er von einem noch verlangen? `none`: § 89 sagt nichts.
    @key 10001848/p89/t1 -/
def vonEinemVerlangbar (selberAnspruchGegenMehrere : Bool) (forderungCent vonAnderenGezahltCent : Nat) : Option Nat :=
  AustrianLawLean.MarkSchG.Ansprueche.vonEinemVerlangbar selberAnspruchGegenMehrere forderungCent vonAnderenGezahltCent

/-! ## Sätze -/

/-- Ein Tag, an dem alle Rechte gelten. -/
def heute : Datum := ⟨2027, 1, 1⟩

theorem entgelt_beispiele :
    entgeltGeschuldet .lichtbildOderSchalltraeger heute ja ja .andere ja ja = .besteht ∧ entgeltGeschuldet .werk heute ja ja .andere nein nein = .besteht ∧
    entgeltGeschuldet .darbietungKuenstler heute ja ja .andere nein nein = .besteht ∧ entgeltGeschuldet .darbietungVeranstalter heute ja ja .andere nein nein = .besteht ∧
    entgeltGeschuldet .rundfunksendung heute ja ja .andere nein nein = .besteht ∧ entgeltGeschuldet .datenbank heute ja ja .andere nein nein = .besteht ∧
    entgeltGeschuldet .presseveroeffentlichung ⟨2022, 1, 1⟩ ja ja .andere nein nein = .besteht ∧
    entgeltGeschuldet .presseveroeffentlichung ⟨2021, 12, 31⟩ ja ja .andere nein nein = .nichtAusDieser ∧
    entgeltGeschuldet .werk ⟨2021, 12, 31⟩ ja ja .andere nein nein = .besteht ∧
    entgeltGeschuldet .persoenlichkeitOderTitel heute ja ja .andere nein nein = .nichtAusDieser ∧
    entgeltGeschuldet .werk heute nein ja .andere nein nein = .nichtAusDieser ∧ entgeltGeschuldet .werk heute ja nein .andere nein nein = .nichtAusDieser ∧
    entgeltGeschuldet .werk heute offen ja .andere nein nein = .offen ∧
    entgeltGeschuldet .werk heute ja ja .sendungWiedergabeZurVerfuegung ja ja = .ausgeschlossen ∧
    entgeltGeschuldet .werk heute ja ja .sendungWiedergabeZurVerfuegung ja nein = .besteht ∧
    entgeltGeschuldet .werk heute ja ja .sendungWiedergabeZurVerfuegung nein ja = .besteht ∧
    entgeltGeschuldet .werk heute ja ja .sendungWiedergabeZurVerfuegung offen ja = .offen ∧
    entgeltNachrichtensammler ja = .besteht ∧ entgeltNachrichtensammler nein = .nichtAusDieser := by decide +kernel

theorem schaden_beispiele :
    schadenersatz ja ja ja = .besteht ∧ schadenersatz ja ja nein = .nichtAusDieser ∧ schadenersatz ja nein ja = .nichtAusDieser ∧ schadenersatz nein ja ja = .nichtAusDieser ∧
    immaterielleEntschaedigung ja ja ja = .besteht ∧ immaterielleEntschaedigung ja ja nein = .nichtAusDieser ∧ immaterielleEntschaedigung ja nein ja = .nichtAusDieser ∧
    immaterielleEntschaedigung nein ja ja = .nichtAusDieser ∧ immaterielleEntschaedigung ja ja offen = .offen ∧
    doppeltesEntgelt .besteht ja ja = .besteht ∧ doppeltesEntgelt .nichtAusDieser ja ja = .nichtAusDieser ∧ doppeltesEntgelt .ausgeschlossen ja ja = .ausgeschlossen ∧
    doppeltesEntgelt .besteht ja nein = .nichtAusDieser ∧ doppeltesEntgelt .besteht nein ja = .nichtAusDieser ∧ doppeltesEntgelt .offen ja ja = .offen ∧
    doppeltesEntgelt .besteht ja offen = .offen := by decide

theorem vermoegensforderung_beispiele :
    vermoegensforderung .besteht ja ja 10000 0 = .betrag 20000 ∧ vermoegensforderung .besteht ja ja 10000 15000 = .betrag 20000 ∧
    vermoegensforderung .besteht ja ja 10000 35000 = .betrag 35000 ∧ vermoegensforderung .besteht ja nein 10000 35000 = .betrag 10000 ∧
    vermoegensforderung .besteht ja offen 10000 0 = .spanne 10000 20000 ∧ vermoegensforderung .besteht ja offen 10000 35000 = .spanne 10000 35000 ∧
    vermoegensforderung .offen ja ja 10000 0 = .offen ∧
    vermoegensforderung .nichtAusDieser ja ja 10000 35000 = .betrag 35000 ∧ vermoegensforderung .nichtAusDieser ja nein 10000 35000 = .nichtAusDieser ∧
    vermoegensforderung .nichtAusDieser ja offen 10000 35000 = .offen ∧ vermoegensforderung .ausgeschlossen nein ja 10000 35000 = .nichtAusDieser ∧
    schadenNeben 15000 10000 = 5000 ∧ schadenNeben 9000 10000 = 0 := by decide

theorem gewinn_beispiele :
    gewinnherausgabe .werk .vervielfaeltigen ja ja = .besteht ∧ gewinnherausgabe .werk .verbreiten ja ja = .besteht ∧
    gewinnherausgabe .werk .zurVerfuegungStellen ja ja = .besteht ∧ gewinnherausgabe .werk .sonstige ja ja = .nichtAusDieser ∧
    gewinnherausgabe .werk .aufTraegerVerwerten ja ja = .nichtAusDieser ∧
    gewinnherausgabe .darbietung .aufTraegerVerwerten ja ja = .besteht ∧ gewinnherausgabe .darbietung .vervielfaeltigen ja ja = .besteht ∧
    gewinnherausgabe .darbietung .verbreiten ja ja = .besteht ∧ gewinnherausgabe .darbietung .zurVerfuegungStellen ja ja = .besteht ∧
    gewinnherausgabe .rundfunksendung .aufTraegerVerwerten ja ja = .besteht ∧ gewinnherausgabe .rundfunksendung .vervielfaeltigen ja ja = .besteht ∧
    gewinnherausgabe .rundfunksendung .verbreiten ja ja = .besteht ∧ gewinnherausgabe .rundfunksendung .zurVerfuegungStellen ja ja = .besteht ∧
    gewinnherausgabe .lichtbild .vervielfaeltigen ja ja = .besteht ∧ gewinnherausgabe .lichtbild .verbreiten ja ja = .besteht ∧
    gewinnherausgabe .lichtbild .zurVerfuegungStellen ja ja = .besteht ∧ gewinnherausgabe .lichtbild .aufTraegerVerwerten ja ja = .nichtAusDieser ∧
    gewinnherausgabe .schalltraeger .vervielfaeltigen ja ja = .besteht ∧ gewinnherausgabe .schalltraeger .verbreiten ja ja = .besteht ∧
    gewinnherausgabe .schalltraeger .zurVerfuegungStellen ja ja = .besteht ∧
    gewinnherausgabe .presseveroeffentlichung .zurVerfuegungStellen ja ja = .besteht ∧
    gewinnherausgabe .presseveroeffentlichung .vervielfaeltigen ja ja = .nichtAusDieser ∧
    gewinnherausgabe .veranstalter .zurVerfuegungStellen ja ja = .offen ∧ gewinnherausgabe .datenbank .zurVerfuegungStellen ja ja = .offen ∧
    gewinnherausgabe .bildnisBriefTitel .zurVerfuegungStellen ja ja = .offen ∧ gewinnherausgabe .datenbank .vervielfaeltigen ja ja = .nichtAusDieser ∧
    gewinnherausgabe .werk .vervielfaeltigen ja nein = .nichtAusDieser ∧ gewinnherausgabe .werk .vervielfaeltigen nein ja = .nichtAusDieser ∧
    verwendungsanspruchNach1041 ja ja = .besteht ∧ verwendungsanspruchNach1041 ja nein = .nichtAusDieser ∧
    verwendungsanspruchNach1041 nein ja = .nichtAusDieser := by decide

theorem unternehmerhaftung_beispiele :
    inhaberSchuldetEntgelt ja ja ja = .besteht ∧ inhaberSchuldetEntgelt ja nein ja = .nichtAusDieser ∧ inhaberSchuldetEntgelt ja ja nein = .nichtAusDieser ∧
    inhaberSchuldetEntgelt nein ja ja = .nichtAusDieser ∧ inhaberHaftetSchaden ja ja ja ja nein = .besteht ∧ inhaberHaftetSchaden ja ja ja nein ja = .besteht ∧
    inhaberHaftetSchaden ja ja ja nein nein = .nichtAusDieser ∧ inhaberHaftetSchaden ja nein ja ja nein = .nichtAusDieser ∧
    inhaberHaftetSchaden nein ja ja ja nein = .nichtAusDieser ∧ inhaberHaftetSchaden ja ja nein ja nein = .nichtAusDieser ∧
    inhaberHaftetSchaden ja ja ja offen nein = .offen ∧ inhaberSchuldetGewinn ja ja ja ja ja nein = .besteht ∧ inhaberSchuldetGewinn ja ja nein ja ja nein = .nichtAusDieser ∧
    inhaberSchuldetGewinn nein ja ja ja ja nein = .nichtAusDieser ∧ inhaberSchuldetGewinn ja nein ja ja ja nein = .nichtAusDieser ∧
    inhaberSchuldetGewinn ja ja ja nein ja nein = .nichtAusDieser ∧
    inhaberSchuldetGewinn ja ja ja ja nein nein = .nichtAusDieser ∧ inhaberSchuldetGewinn ja ja ja ja nein ja = .besteht ∧
    vonEinemVerlangbar true 10000 4000 = some 6000 ∧ vonEinemVerlangbar false 10000 4000 = none := by decide

end AustrianLawLean.UrhG.Geldansprueche
