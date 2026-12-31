import AustrianLawLean.MarkSchG.Strafen
import AustrianLawLean.MarkSchG.Durchsetzung

/-!
# Geografische Angaben und Ursprungsbezeichnungen: Ansprüche und Strafen (§§ 68f bis 68j MSchG 1970)

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 68f (`NOR40152738`), § 68g (`NOR40078579`), § 68h (`NOR40252865`), § 68i (`NOR40152739`), § 68j (`NOR40152740`).

EU (CELLAR, gelesen am 31. Dezember 2026): Verordnung (EU) 2024/1143 Art 26, 27, 36, 37, 94, 95 und Anhang IV.

Zitate:
* **§ 68f Abs 2 MSchG:** „Wird eine der im Abs. 1 genannten Handlungen schuldhaft vorgenommen, so stehen dem zur Verwendung der geschützten geographischen Angabe oder Ursprungsbezeichnung Berechtigten Ansprüche in Geld in sinngemäßer Anwendung des § 53 Abs. 2, 4 und 5 zu.“
* **§ 68g Abs 1 Satz 1 MSchG:** „Mit Beziehung auf Ansprüche auf Unterlassung, Beseitigung, Schadenersatz und Herausgabe des Gewinns nach diesem Gesetz können einstweilige Verfügungen sowohl zur Sicherung des Anspruchs selbst als auch zur Sicherung von Beweismitteln erlassen werden.“
* **§ 68h Abs 1 MSchG:** „Wer im geschäftlichen Verkehr ohne Rechtfertigung durch das Vorliegen einer gemeinschaftsrechtlich anerkannten Ausnahmebestimmung für die Führung einer geschützten geographischen Angabe oder Ursprungsbezeichnung eine solche Angabe oder Bezeichnung“ …, Z 2: „sich widerrechtlich aneignet, nachahmt oder auf die geschützte Bezeichnung anspielt, selbst wenn der wahre Ursprung des Erzeugnisses angegeben ist oder wenn die geschützte Bezeichnung in Übersetzung oder zusammen mit Ausdrücken wie „Art“, „Typ“, „Verfahren“, „Fasson“, „Nachahmung“ oder dergleichen verwendet wird“ …
* **Art 26 Abs 1 lit b der Verordnung (EU) 2024/1143** nennt ebenfalls Anspielungen „selbst wenn der tatsächliche Ursprung … angegeben ist“ und Zusätze wie ‚Typ‘ oder ‚wie‘.

Quelle aller Zitate: RIS und CELLAR, CC BY 4.0.

## Geltung

§ 68h Abs 1 Z 3 und Abs 2 gelten in dieser Fassung seit dem 20. Mai 2023 (§ 81c Abs 2). Die §§ 68j, 56a und 60a Abs 2 gelten für Klagen und Privatanklagen nach dem 31. Dezember 2013 (§ 77c Abs 3). Der Tatzeitpunkt ist keine Eingabe: Die Funktionen rechnen die heutige Fassung.

## Unionsrecht

§ 68f Abs 1 verweist auf Art 12 Abs 1 und Art 13 der Verordnung (EU) Nr. 1151/2012. Diese ist seit dem 13. Mai 2024 aufgehoben; nach Art 95 und Anhang IV der Verordnung (EU) 2024/1143 entsprechen Art 12 Abs 1 dem Art 36 und Art 13 dem Art 26. Ob eine Handlung dagegen verstößt, ist Eingabe (`verstoss`); der Inhalt dieser Artikel ist nicht gerechnet. Zu § 68h siehe Spannungen.

## Rechtsprechung

Abfragen `ris.py judikatur "MSchG §N"` mit `--gericht Justiz` (31. Dezember 2026) für §§ 68f bis 68j: je keiner unter der Norm.

## Spannungen

### Strafrechtlicher Schutz und die neue Verordnung

**Art:** Unionsrecht. **Wortlaut:** Die Abschnittsüberschrift nennt die aufgehobene Verordnung (EU) Nr. 1151/2012; diese erfasste Agrarerzeugnisse und Lebensmittel, die neue Verordnung (EU) 2024/1143 auch Wein und Spirituosen. **Rechtsprechung:** keine gefunden. **Modell:** Für Agrarerzeugnisse und Lebensmittel gerechnet (die eingetragenen Namen sind nach Art 93 übernommen); für Wein, Spirituosen und andere Erzeugnisse antwortet `herkunftStrafbar` offen.

### Privatgeschäft eines Bediensteten

**Art:** Analogie. **Wortlaut:** § 68f Abs 3 nennt keine Ausnahme. **Rechtsprechung:** 17 Ob 9/09m zu § 54 (siehe `MarkSchG.Ansprueche`). **Modell:** Bei einem Privatgeschäft ohne Billigung offen.

## Annahmen

* Strafbar ist nur Vorsatz (§ 7 Abs 1 StGB); Gewerbsmäßigkeit (§ 70 StGB) ist Wertung.
* § 68h Abs 2 nennt den geschäftlichen Verkehr nicht; handelt jemand privat, bleibt offen, ob Abs 2 greift.

## Nicht modelliert

* @nicht-modelliert 10002180/p68f/abs1/satz2: sinngemäße Anwendung von § 52 Abs 2 bis 6; die Funktionen zur Beseitigung stehen in `MarkSchG.Ansprueche`
* @nicht-modelliert 10002180/p68g/abs2: sinngemäße Anwendung von § 55a sowie §§ 119 Abs 2, 149, 151 und 154 PatG; die Funktionen stehen in `MarkSchG.Ansprueche` und `MarkSchG.Durchsetzung`
* @nicht-modelliert 10002180/p68i/abs2/satz1: Verweisung auf das 17. Hauptstück der StPO für die Geldansprüche, Verfahrensrecht
* @nicht-modelliert 10002180/p68i/abs2/satz2: Berufung beider Teile gegen den Zuspruch, für jede Partei gleich
* @nicht-modelliert 10002180/p68i/abs3: sinngemäße Anwendung der Beseitigung und der §§ 119 Abs 2 und 149 PatG im Strafverfahren
* Die Haftung nach § 1330 ABGB, das UWG und die Ausnahmen des Unionsrechts im Einzelnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68f, 68g, 68h, 68i, 68j MSchG 1970 | `marke_herkunft_ansprueche_beispiele`, `marke_herkunft_strafbarkeit_beispiele`, `marke_herkunft_geld_nur_mit_verschulden`

namespace AustrianLawLean.MarkSchG.Herkunftsschutz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn)
open AustrianLawLean.MarkSchG.Verletzung (Verschulden schuldhaft)

/-! ## Zivilrecht (§ 68f) -/

/-- Wer klagt. -/
inductive Klaeger where
  /-- Zur Verwendung der geschützten Angabe Berechtigte. -/
  | berechtigt
  /-- Vereinigung zur Förderung wirtschaftlicher Interessen von Unternehmern, deren Interessen die Handlung berührt. -/
  | foerderverein (interessenBeruehrt : Wertung)
  /-- Bundesarbeitskammer, Wirtschaftskammer Österreich, Präsidentenkonferenz der Landwirtschaftskammern, ÖGB. -/
  | kammerOderGewerkschaftsbund
  | anderer
  deriving DecidableEq, Repr

/-- Darf die Person nach § 68f Abs 1 klagen? -/
def Klaeger.befugt : Klaeger → Wertung
  | .berechtigt | .kammerOderGewerkschaftsbund => .ja
  | .foerderverein w => w
  | .anderer => .nein

/-- § 68f Abs 1 Satz 1: Unterlassung bei einem Verstoß im geschäftlichen Verkehr (`verstoss`: gegen Art 26 oder Art 36 der Verordnung
    (EU) 2024/1143, früher Art 13 oder Art 12 Abs 1 der Verordnung 1151/2012).
    @key 10002180/p68f/abs1/satz1 -/
def herkunftUnterlassung (k : Klaeger) (imGeschaeftlichenVerkehr verstoss : Wertung) : Anspruchsfolge :=
  folgtWenn (und k.befugt (und imGeschaeftlichenVerkehr verstoss))

/-- § 68f Abs 1 Satz 1: Beseitigung zusätzlich nur, soweit dem Beklagten die Verfügung über den Zustand zusteht.
    @key 10002180/p68f/abs1/satz1 -/
def herkunftBeseitigung (k : Klaeger) (imGeschaeftlichenVerkehr verstoss beklagterKannVerfuegen : Wertung) : Anspruchsfolge :=
  folgtWenn (und beklagterKannVerfuegen (und k.befugt (und imGeschaeftlichenVerkehr verstoss)))

/-- Die Geldansprüche nach § 68f Abs 2. Ein angemessenes oder doppeltes Entgelt (§ 53 Abs 1 und 3) gibt es hier nicht: § 68f verweist nur
    auf § 53 Abs 2, 4 und 5. -/
structure Geldansprueche where
  schadenersatzOderGewinn : Anspruchsfolge
  immaterielleEntschaedigung : Anspruchsfolge
  deriving DecidableEq, Repr

/-- § 68f Abs 2: Nur der zur Verwendung Berechtigte, nur bei schuldhaftem Verstoß. Die immaterielle Entschädigung (§ 53 Abs 4) verlangt
    zusätzlich Nachteile ohne Vermögensschaden und besondere Umstände. § 53 Abs 5 (mehrere Schuldner):
    `MarkSchG.Ansprueche.vonEinemVerlangbar`.
    @key 10002180/p68f/abs2 -/
def herkunftGeld (klaegerBerechtigt verstoss : Wertung) (v : Verschulden) (nachteilOhneVermoegensschaden besondereUmstaende : Wertung) :
    Geldansprueche :=
  let grund := und klaegerBerechtigt (und verstoss (ofBool (schuldhaft v)))
  ⟨folgtWenn grund, folgtWenn (und grund (und nachteilOhneVermoegensschaden besondereUmstaende))⟩

/-- § 68f Abs 3 Satz 1: Unterlassung gegen den Inhaber für Handlungen Bediensteter oder Beauftragter im Betrieb, auch wenn sie nur
    drohen. Bei einem Privatgeschäft ohne Billigung offen (Kopf).
    @key 10002180/p68f/abs3/satz1 -/
def herkunftInhaberUnterlassung (imBetrieb hilfsperson privatgeschaeft begangenOderDroht : Wertung) : Anspruchsfolge :=
  match und imBetrieb (und hilfsperson begangenOderDroht) with
  | .ja => if privatgeschaeft = .nein then .besteht else .offen
  | .nein => .nichtAusDieser
  | .offen => .offen

/-- § 68f Abs 3 Satz 2: Beseitigung durch den Inhaber, wenn er Eigentümer der Gegenstände oder Mittel ist.
    @key 10002180/p68f/abs3/satz2 -/
def herkunftInhaberBeseitigung (imBetrieb hilfsperson privatgeschaeft begangenOderDroht eigentuemer : Wertung) : Anspruchsfolge :=
  match eigentuemer with
  | .ja => herkunftInhaberUnterlassung imBetrieb hilfsperson privatgeschaeft begangenOderDroht
  | .nein => .nichtAusDieser
  | .offen => .offen

/-- § 68f Abs 4: Schadenersatz (§ 53 Abs 2 und 4) und Rechnungslegung gegen den Inhaber für eine Handlung im Betrieb, wenn ihm die
    Verletzung bekannt war oder bekannt sein musste. Die Haftung der handelnden Person bleibt. Die übrigen Voraussetzungen kommen dazu.
    @key 10002180/p68f/abs4 -/
def herkunftInhaberHaftet (imBetrieb hilfsperson bekannt mussteBekanntSein : Wertung) : Anspruchsfolge :=
  Ansprueche.inhaberHaftetNach53 (und imBetrieb hilfsperson) bekannt mussteBekanntSein

/-! ## Einstweilige Verfügung (§ 68g) -/

/-- § 68g Abs 1: Nur die **Gefahrenvoraussetzung** der Verfügung nach § 56 Abs 2 und 3. Ansprüche auf Unterlassung, Beseitigung,
    Schadenersatz und Gewinn; das Entgelt ist nicht genannt (`nichtAusDieser`). § 56 Abs 4: `MarkSchG.Durchsetzung.ohneAnhoerung`. Der
    Anspruch selbst ist glaubhaft zu machen; die Sicherung von Beweisen ist nicht gerechnet.
    @key 10002180/p68g/abs1/satz1
    @key 10002180/p68g/abs1/satz2 -/
def herkunftGefahrenvoraussetzung (a : Durchsetzung.Gesichert) (gewerbsmaessig gefaehrdungWahrscheinlich : Wertung) : Anspruchsfolge :=
  if a = .entgelt then .nichtAusDieser else Durchsetzung.gefahrenvoraussetzungNach56 a gewerbsmaessig gefaehrdungWahrscheinlich

/-! ## Strafen (§§ 68h, 68i) -/

/-- Das Erzeugnis, für das die Angabe geschützt ist. -/
inductive Erzeugnisart where
  /-- Agrarerzeugnisse und Lebensmittel, der Bereich der früheren Verordnung 1151/2012. -/
  | agrarOderLebensmittel
  /-- Wein, Spirituosen oder anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Die Handlung. -/
inductive Handlung where
  /-- Abs 1 Z 1: für andere, vergleichbare Erzeugnisse als die der Spezifikation. -/
  | vergleichbaresErzeugnis (verwendet : Wertung)
  /-- Abs 1 Z 2: aneignen, nachahmen, anspielen, auch mit ‚Art‘, ‚Typ‘, ‚Verfahren‘ oder in Übersetzung. -/
  | aneignenNachahmenAnspielen (liegtVor : Wertung)
  /-- Abs 1 Z 3: Ansehen ausnützen, schwächen oder verwässern. -/
  | ansehen (liegtVor : Wertung)
  /-- Abs 1 Z 4: sonst irreführend bei Vertrieb oder Unternehmenskennzeichnung. -/
  | irrefuehrend (liegtVor : Wertung)
  /-- Abs 2 Z 1: nach Abs 1 gekennzeichnete Erzeugnisse als Zutat verwenden. -/
  | alsZutat (nachAbs1Gekennzeichnet : Wertung)
  /-- Abs 2 Z 2: solche Erzeugnisse feilhalten, in Verkehr bringen, einführen, ausführen, zu diesen Zwecken besitzen. -/
  | vertreiben (nachAbs1Gekennzeichnet : Wertung)
  deriving DecidableEq, Repr

/-- Liegt die Handlung vor? -/
def Handlung.liegtVor : Handlung → Wertung
  | .vergleichbaresErzeugnis w | .aneignenNachahmenAnspielen w | .ansehen w | .irrefuehrend w | .alsZutat w | .vertreiben w => w

/-- Handlung nach Abs 2? -/
def Handlung.nachAbs2 : Handlung → Bool
  | .alsZutat _ | .vertreiben _ => true
  | _ => false

structure Tat68h where
  erzeugnis : Erzeugnisart
  /-- Die Angabe ist geschützt (eingetragen im Unionsregister). -/
  angabeGeschuetzt : Wertung
  /-- Eine gemeinschaftsrechtlich anerkannte Ausnahme rechtfertigt die Führung. -/
  ausnahme : Wertung
  handlung : Handlung
  imGeschaeftlichenVerkehr : Wertung
  vorsaetzlich : Wertung
  gewerbsmaessig : Wertung
  /-- § 68h Abs 5: im Auftrag gehandelt. -/
  imAuftrag : Wertung
  /-- § 68h Abs 5: Ablehnen wegen wirtschaftlicher Abhängigkeit unzumutbar. -/
  ablehnungUnzumutbar : Wertung
  deriving DecidableEq, Repr

/-- § 68h Abs 1, 2 und 5: Ist die Tat strafbar? Für Wein, Spirituosen und anderes offen (Kopf, Spannungen).
    @key 10002180/p68h/abs1/satz1
    @key 10002180/p68h/abs1/z1
    @key 10002180/p68h/abs1/z2
    @key 10002180/p68h/abs1/z3
    @key 10002180/p68h/abs1/z4
    @key 10002180/p68h/abs2/satz1
    @key 10002180/p68h/abs2/z1
    @key 10002180/p68h/abs2/z2
    @key 10002180/p68h/abs5 -/
def herkunftStrafbar (t : Tat68h) : Wertung :=
  let verkehr : Wertung :=
    if t.handlung.nachAbs2 then (match t.imGeschaeftlichenVerkehr with | .ja => .ja | _ => .offen) else t.imGeschaeftlichenVerkehr
  let grund := und t.angabeGeschuetzt (und (nicht t.ausnahme) (und t.handlung.liegtVor
    (und verkehr (und t.vorsaetzlich (nicht (und t.imAuftrag t.ablehnungUnzumutbar))))))
  match t.erzeugnis with
  | .agrarOderLebensmittel => grund
  | .anderes => if grund = .nein then .nein else .offen

/-- § 68h Abs 1 Schlussteil: Geldstrafe bis 360 Tagessätze, gewerbsmäßig Freiheitsstrafe bis zwei Jahre.
    @key 10002180/p68h/abs1/s1/satz1
    @key 10002180/p68h/abs1/s1/satz2 -/
def herkunftHoechststrafe (t : Tat68h) : Strafen.Hoechststrafe :=
  match herkunftStrafbar t, t.gewerbsmaessig with
  | .nein, _ => .keine
  | .ja, .nein => .geldstrafe 360
  | .ja, .ja => .freiheitsstrafe 24
  | _, _ => .offen

/-- § 68h Abs 3 und 4: Inhaber oder Leiter, bei juristischen Personen die Organe, wie nach § 60 Abs 3 und 4.
    @key 10002180/p68h/abs3
    @key 10002180/p68h/abs4 -/
def herkunftLeiterStrafbar (inhaberNichtNatuerlich istOrgan : Bool) (verletzungImBetrieb nichtVerhindert vorsaetzlich : Wertung) :
    Wertung × Anspruchsfolge :=
  (Strafen.leiterStrafbar verletzungImBetrieb nichtVerhindert vorsaetzlich,
    Strafen.organStrafbar inhaberNichtNatuerlich istOrgan verletzungImBetrieb nichtVerhindert vorsaetzlich)

/-- § 68i Abs 1: Verfolgt wird nur auf Verlangen eines zur Verwendung Berechtigten; Verzicht und Verzeihung schließen die Anklage aus
    (§ 71 Abs 4 StPO).
    @key 10002180/p68i/abs1 -/
def herkunftVerfolgungAusgeschlossen (verlangt verlangenderBerechtigt verzichtet verziehen : Bool) : Anspruchsfolge :=
  Strafen.verfolgungAusgeschlossen (verlangt && verlangenderBerechtigt) verzichtet verziehen

/-! ## Gericht (§ 68j) -/

/-- Zivilsache oder Strafsache. -/
inductive Sache where
  | klageOderVerfuegung
  | strafsache
  deriving DecidableEq, Repr

inductive Gericht where
  | handelsgerichtWien
  | landesgerichtFuerStrafsachenWien
  | offen
  deriving DecidableEq, Repr

/-- § 68j: Handelsgericht Wien (Klagen und Verfügungen) und Landesgericht für Strafsachen Wien. Für Klagen und Privatanklagen bis
    31. Dezember 2013 offen (§ 77c Abs 3).
    @key 10002180/p68j/abs1/satz1
    @key 10002180/p68j/abs1/satz2
    @key 10002180/p68j/abs2
    @key 10002180/p77c/abs3 -/
def herkunftGericht (s : Sache) (eingebracht : Datum) : Gericht :=
  match s with
  | .klageOderVerfuegung => if Durchsetzung.handelsgerichtWien eingebracht = .ja then .handelsgerichtWien else .offen
  | .strafsache => if Strafen.straflandesgerichtWien eingebracht = .ja then .landesgerichtFuerStrafsachenWien else .offen

/-! ## Sätze -/

/-- Ohne Verschulden gibt es kein Geld, bei der Marke dagegen schon das angemessene Entgelt: der Unterschied zu § 53 Abs 1. -/
theorem marke_herkunft_geld_nur_mit_verschulden (b w n u : Wertung) :
    (herkunftGeld b w .keines n u).schadenersatzOderGewinn ≠ .besteht ∧
    (herkunftGeld b w .keines n u).immaterielleEntschaedigung ≠ .besteht ∧
    (Verletzung.ansprueche true .keines).angemessenesEntgelt = true := by
  cases b <;> cases w <;> cases n <;> cases u <;> decide

theorem marke_herkunft_ansprueche_beispiele :
    herkunftUnterlassung .berechtigt .ja .ja = .besteht ∧ herkunftUnterlassung .kammerOderGewerkschaftsbund .ja .ja = .besteht ∧
    herkunftUnterlassung (.foerderverein .ja) .ja .ja = .besteht ∧ herkunftUnterlassung (.foerderverein .nein) .ja .ja = .nichtAusDieser ∧
    herkunftUnterlassung .anderer .ja .ja = .nichtAusDieser ∧ herkunftUnterlassung .berechtigt .nein .ja = .nichtAusDieser ∧
    herkunftUnterlassung .berechtigt .ja .offen = .offen ∧
    herkunftBeseitigung .berechtigt .ja .ja .ja = .besteht ∧ herkunftBeseitigung .anderer .ja .ja .ja = .nichtAusDieser ∧
    herkunftBeseitigung .berechtigt .nein .ja .ja = .nichtAusDieser ∧ herkunftBeseitigung .berechtigt .ja .ja .nein = .nichtAusDieser ∧
    (herkunftGeld .ja .ja .leicht .nein .nein).schadenersatzOderGewinn = .besteht ∧
    (herkunftGeld .ja .ja .leicht .ja .ja).immaterielleEntschaedigung = .besteht ∧
    (herkunftGeld .ja .ja .leicht .nein .ja).immaterielleEntschaedigung = .nichtAusDieser ∧
    (herkunftGeld .nein .ja .vorsatz .ja .ja).schadenersatzOderGewinn = .nichtAusDieser ∧
    (herkunftGeld .ja .nein .vorsatz .ja .ja).schadenersatzOderGewinn = .nichtAusDieser ∧
    herkunftInhaberUnterlassung .ja .ja .nein .ja = .besteht ∧ herkunftInhaberUnterlassung .ja .ja .ja .ja = .offen ∧
    herkunftInhaberUnterlassung .ja .nein .nein .ja = .nichtAusDieser ∧ herkunftInhaberUnterlassung .ja .ja .nein .offen = .offen ∧
    herkunftInhaberBeseitigung .ja .ja .nein .ja .ja = .besteht ∧ herkunftInhaberBeseitigung .ja .ja .nein .ja .nein = .nichtAusDieser ∧
    herkunftInhaberBeseitigung .ja .ja .nein .ja .offen = .offen ∧
    herkunftInhaberHaftet .ja .ja .nein .ja = .besteht ∧ herkunftInhaberHaftet .ja .ja .nein .nein = .nichtAusDieser ∧
    herkunftInhaberHaftet .nein .ja .ja .ja = .nichtAusDieser := by decide

theorem marke_herkunft_verfuegung_beispiele :
    herkunftGefahrenvoraussetzung .unterlassung .nein .nein = .besteht ∧
    herkunftGefahrenvoraussetzung .schadenersatz .nein .ja = .nichtAusDieser ∧
    herkunftGefahrenvoraussetzung .schadenersatz .ja .ja = .besteht ∧
    herkunftGefahrenvoraussetzung .gewinn .ja .offen = .offen ∧
    herkunftGefahrenvoraussetzung .entgelt .ja .ja = .nichtAusDieser := by decide

def kaese : Tat68h := ⟨.agrarOderLebensmittel, .ja, .nein, .aneignenNachahmenAnspielen .ja, .ja, .ja, .nein, .nein, .nein⟩

theorem marke_herkunft_strafbarkeit_beispiele :
    herkunftStrafbar kaese = .ja ∧ herkunftStrafbar { kaese with vorsaetzlich := .nein } = .nein ∧
    herkunftStrafbar { kaese with angabeGeschuetzt := .nein } = .nein ∧ herkunftStrafbar { kaese with ausnahme := .ja } = .nein ∧
    herkunftStrafbar { kaese with imGeschaeftlichenVerkehr := .nein } = .nein ∧
    herkunftStrafbar { kaese with handlung := .vergleichbaresErzeugnis .nein } = .nein ∧
    herkunftStrafbar { kaese with handlung := .ansehen .ja } = .ja ∧ herkunftStrafbar { kaese with handlung := .irrefuehrend .offen } = .offen ∧
    herkunftStrafbar { kaese with handlung := .vertreiben .ja, imGeschaeftlichenVerkehr := .nein } = .offen ∧
    herkunftStrafbar { kaese with handlung := .alsZutat .ja } = .ja ∧
    herkunftStrafbar { kaese with erzeugnis := .anderes } = .offen ∧
    herkunftStrafbar { kaese with erzeugnis := .anderes, vorsaetzlich := .nein } = .nein ∧
    herkunftStrafbar { kaese with imAuftrag := .ja, ablehnungUnzumutbar := .ja } = .nein ∧
    herkunftStrafbar { kaese with imAuftrag := .ja } = .ja ∧
    herkunftHoechststrafe kaese = .geldstrafe 360 ∧ herkunftHoechststrafe { kaese with gewerbsmaessig := .ja } = .freiheitsstrafe 24 ∧
    herkunftHoechststrafe { kaese with gewerbsmaessig := .offen } = .offen ∧
    herkunftHoechststrafe { kaese with vorsaetzlich := .nein } = .keine ∧
    herkunftLeiterStrafbar true true .ja .ja .ja = (.ja, .besteht) ∧ herkunftLeiterStrafbar false true .ja .ja .nein = (.nein, .nichtAusDieser) ∧
    herkunftVerfolgungAusgeschlossen true true false false = .nichtAusDieser ∧
    herkunftVerfolgungAusgeschlossen true false false false = .ausgeschlossen ∧
    herkunftVerfolgungAusgeschlossen false true false false = .ausgeschlossen ∧
    herkunftVerfolgungAusgeschlossen true true true false = .ausgeschlossen ∧
    herkunftVerfolgungAusgeschlossen true true false true = .ausgeschlossen := by decide

theorem marke_herkunft_gericht_beispiele :
    herkunftGericht .klageOderVerfuegung ⟨2014, 1, 1⟩ = .handelsgerichtWien ∧
    herkunftGericht .klageOderVerfuegung ⟨2013, 12, 31⟩ = .offen ∧
    herkunftGericht .strafsache ⟨2014, 1, 1⟩ = .landesgerichtFuerStrafsachenWien ∧
    herkunftGericht .strafsache ⟨2013, 12, 31⟩ = .offen := by decide +kernel

end AustrianLawLean.MarkSchG.Herkunftsschutz
