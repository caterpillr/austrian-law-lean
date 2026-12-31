import AustrianLawLean.Grundlagen.Wertung

/-!
# Marke: Vertreter vor dem Patentamt und Winkelschreiberei (§§ 61, 61a, 71 MSchG 1970)

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 61 (`NOR40209587`), § 61a (`NOR12041103`), § 71 (`NOR40024995`).

Zitate:
* **§ 61 Abs 1 MSchG:** „Wer als Vertreter vor dem Patentamt einschreitet, muss seinen Wohnsitz oder Niederlassung im EWR oder in der Schweizerischen Eidgenossenschaft haben; für Rechtsanwälte, Patentanwälte oder Notare gelten allerdings die berufsrechtlichen Vorschriften.“
* **§ 61 Abs 3 MSchG:** „Schreitet ein Vertreter ohne Vollmacht ein oder, im Fall des Abs. 2, ohne sich auf die ihm erteilte Bevollmächtigung zu berufen, so ist die von ihm vorgenommene Verfahrenshandlung nur unter der Bedingung wirksam, daß er innerhalb der ihm gesetzten angemessenen Frist eine ordnungsgemäße Vollmacht vorlegt oder sich auf die ihm erteilte Bevollmächtigung beruft.“
* **§ 61 Abs 4 MSchG:** „Wer im EWR oder in der Schweizerischen Eidgenossenschaft weder Wohnsitz noch Niederlassung hat, kann Rechte aus diesem Bundesgesetz vor dem Patentamt nur geltend machen, wenn er einen Vertreter hat, der die Erfordernisse des Abs. 1 erfüllt.“ „Vor der Nichtigkeitsabteilung des Patentamtes kann er diese Rechte nur geltend machen, wenn er durch einen Rechtsanwalt, Patentanwalt oder Notar vertreten ist.“
* **§ 61 Abs 7 MSchG:** „Soll ein Vertreter, der nicht Rechtsanwalt, Patentantwalt oder Notar ist, auch ermächtigt sein, auf eine Marke ganz oder zum Teil zu verzichten, so muß er hiezu ausdrücklich bevollmächtigt sein.“

* **§ 71 Abs 1 MSchG (Auszug):** „Wer auf dem Gebiet des Markenschutzes, ohne im Inland zur berufsmäßigen Parteienvertretung in solchen Angelegenheiten befugt zu sein, gewerbsmäßig“ Anbringen oder Urkunden verfasst, Auskünfte erteilt, vor inländischen Behörden vertritt oder sich dazu anbietet, „macht sich der Winkelschreiberei schuldig und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 4 360 € zu bestrafen.“
* **§ 71 Abs 2 Satz 1 MSchG:** „Die Vertretung einer juristischen Person durch Angestellte einer anderen, mit ihr wirtschaftlich verbundenen juristischen Person gilt nicht als Winkelschreiberei.“

Quelle aller Zitate: RIS, CC BY 4.0.

## Geltung

Die heutige Fassung von § 61 Abs 1 Satz 1 und Abs 4 (Sitz im EWR oder in der Schweiz) gilt seit 14. Jänner 2019 (§ 81c Abs 1); die Fassung zum 1. Juni 2018 verlangte Wohnsitz oder Niederlassung „im Inland“. Die Funktionen rechnen die heutige Fassung und haben keinen Tag.

## Rechtsprechung

Abfragen `ris.py judikatur "MSchG §61"`, `"MSchG §61a"` und `"MSchG §71"` mit `--gericht Justiz`: je 0 Treffer unter der Norm. Volltextsuche ‚Winkelschreiberei UND Markenschutzgesetz‘ (Justiz): 0 Treffer; VwGH ‚Winkelschreiberei‘: 14 Rechtssätze, zu Art III EGVG und § 10 AVG, nicht zu § 71 MSchG und in keiner Funktion verwendet. Den Begriff ‚gewerbsmäßig‘ bestimmt VwGH 2010/06/0207 (31. Mai 2012) dort nach § 1 Abs 2 GewO 1994.

## Geltung zu § 71

§ 71 gilt in dieser Fassung seit 1. Jänner 2002 (§ 81 Abs 5).

## Nicht modelliert

* @nicht-modelliert 10002180/p61/abs1/satz3: „Sind mehrere Personen bevollmächtigt, so ist auch jeder einzelne allein zur Vertretung befugt“ ergibt für jede bevollmächtigte Person dasselbe; eine Funktion gäbe nur ihre Eingabe zurück
* @nicht-modelliert 10002180/p71/abs3: die besonderen Vorschriften über Winkelschreiber bei den ordentlichen Gerichten bleiben unberührt, Vorbehaltsklausel
* Zu § 71: das Verschulden nach § 5 VStG und die Verjährung nach VStG.
* Berufsrecht der Rechtsanwälte, Patentanwälte und Notare (Abs 1 verweist darauf); Gerichtszuständigkeit nach § 83c JN, die § 61a ergänzt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 61, 61a, 71 MSchG 1970 | `marke_winkelschreiberei_beispiele`, `marke_vertreter_beispiele`, `marke_vertreterpflicht_beispiele`, `marke_vollmacht_beispiele`, `marke_gerichtsort_beispiele`

namespace AustrianLawLean.MarkSchG.Vertreter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Wer vertritt. -/
inductive Beruf where
  | rechtsanwalt
  | patentanwalt
  | notar
  | andere
  deriving DecidableEq, Repr

/-- Rechtsanwalt, Patentanwalt oder Notar. -/
def Beruf.freierBeruf : Beruf → Bool
  | .andere => false
  | _ => true

/-- § 61 Abs 1 Satz 1: Darf die Person vertreten, was den Sitz angeht? Für die drei Berufe gilt ihr Berufsrecht (offen).
    @key 10002180/p61/abs1/satz1 -/
def sitzGenuegt (b : Beruf) (sitzImEwrOderSchweiz : Bool) : Wertung :=
  if b.freierBeruf then .offen else ofBool sitzImEwrOderSchweiz

/-- Wie die Vollmacht belegt wird. -/
inductive Nachweis where
  /-- Schriftliche Vollmacht in Urschrift oder beglaubigter Abschrift. -/
  | schriftlich
  /-- Bloße Berufung auf die erteilte Vollmacht. -/
  | berufung
  /-- Keiner. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 61 Abs 1 Satz 2 und Abs 2: Genügt der Nachweis?
    @key 10002180/p61/abs1/satz2
    @key 10002180/p61/abs2 -/
def nachweisGenuegt (b : Beruf) : Nachweis → Bool
  | .schriftlich => true
  | .berufung => b.freierBeruf
  | .keiner => false

/-- Wirksamkeit einer Verfahrenshandlung. -/
inductive Wirksamkeit where
  | wirksam
  /-- Wirksam nur, wenn der Nachweis in der gesetzten Frist nachgereicht wird. -/
  | schwebend
  | unwirksam
  deriving DecidableEq, Repr

/-- Was zum fehlenden Nachweis geschah. -/
inductive Nachreichung where
  /-- Die angemessene Frist läuft noch. -/
  | fristLaeuft
  | inFristNachgereicht
  | fristVersaeumt
  deriving DecidableEq, Repr

/-- § 61 Abs 3: Ohne genügenden Nachweis ist die Handlung nur unter der Bedingung wirksam, dass der Nachweis in der Frist kommt.
    @key 10002180/p61/abs3 -/
def handlungWirksamkeit (nachweisDa : Bool) (n : Nachreichung) : Wirksamkeit :=
  if nachweisDa then .wirksam
  else match n with
  | .fristLaeuft => .schwebend
  | .inFristNachgereicht => .wirksam
  | .fristVersaeumt => .unwirksam

/-- Wo Rechte geltend gemacht werden. -/
inductive Stelle where
  | patentamt
  | nichtigkeitsabteilung
  /-- Service- und Informationsleistungen. -/
  | serviceleistung
  deriving DecidableEq, Repr

/-- Welchen Vertreter jemand braucht. -/
inductive Erfordernis where
  | keiner
  /-- Ein Vertreter nach Abs 1. -/
  | vertreter
  /-- Rechtsanwalt, Patentanwalt oder Notar. -/
  | freierBeruf
  deriving DecidableEq, Repr

/-- § 61 Abs 4: Welchen Vertreter braucht, wer im EWR oder in der Schweiz weder Wohnsitz noch Niederlassung hat? Mit Sitz dort verlangt
    Abs 4 keinen.
    @key 10002180/p61/abs4/satz1
    @key 10002180/p61/abs4/satz2
    @key 10002180/p61/abs4/satz3 -/
def vertreterNoetig (sitzImEwrOderSchweiz : Bool) : Stelle → Erfordernis
  | .serviceleistung => .keiner
  | s => if sitzImEwrOderSchweiz then .keiner else match s with
    | .nichtigkeitsabteilung => .freierBeruf
    | _ => .vertreter

/-- Ein Vorgang, zu dem die gesetzliche Vollmacht nach Abs 5 ermächtigt. -/
inductive Vorgang where
  | anmelden
  | zurueckziehen
  | verzichten
  | rechtsmittel
  | vergleich
  | zustellungUndKosten
  | stellvertreterBestellen
  deriving DecidableEq, Repr

/-- § 61 Abs 5 und 7: Darf der Vertreter das? Rechtsanwalt, Patentanwalt, Notar kraft Gesetzes, soweit die Vollmacht nicht beschränkt ist
    (Abs 6). Bei Rechtsmitteln gilt das vor den Rechtsmittelinstanzen nur, „soweit er gesetzlich dazu befugt ist“
    (`vorInstanzBefugt`). Andere Vertreter dürfen auf eine Marke nur mit ausdrücklicher Vollmacht verzichten, sonst ist der Umfang ihrer
    Vollmacht offen.
    @key 10002180/p61/abs5
    @key 10002180/p61/abs6/satz1
    @key 10002180/p61/abs7 -/
def befugt (b : Beruf) (v : Vorgang) (vollmachtBeschraenktDavon verzichtAusdruecklich : Bool) (vorInstanzBefugt : Wertung) : Wertung :=
  if vollmachtBeschraenktDavon then .nein
  else if b.freierBeruf then (if v = .rechtsmittel then vorInstanzBefugt else .ja)
  else match v with
  | .verzichten => if verzichtAusdruecklich then .ja else .nein
  | _ => .offen

/-- Was beim Vollmachtgeber geschieht. -/
inductive Ereignis where
  | tod
  | handlungsfaehigkeitAendert
  | andere
  deriving DecidableEq, Repr

/-- § 61 Abs 6 Satz 2: Hebt das Ereignis die Vollmacht auf? Die Vollmacht nach Abs 5 (Rechtsanwalt, Patentanwalt, Notar) nicht durch Tod
    oder Änderung der Handlungsfähigkeit. Für andere Vertreter sagt das MSchG dazu nichts (offen), ebenso bei anderen Ereignissen.
    @key 10002180/p61/abs6/satz2 -/
def vollmachtAufgehoben (b : Beruf) : Ereignis → Wertung
  | .tod | .handlungsfaehigkeitAendert => if b.freierBeruf then .nein else .offen
  | .andere => .offen

/-- Wo ein Markeninhaber ohne Wohnsitz und Niederlassung im Inland für Markenangelegenheiten als ansässig gilt. -/
inductive Ort where
  | sitzDesVertreters
  | wohnsitzDesZustellungsbevollmaechtigten
  | sitzDesPatentamts
  deriving DecidableEq, Repr

/-- § 61a: ergänzend zu § 83c JN. Z 1 und 2 stehen mit „oder“ nebeneinander; das Patentamt nur, wenn beides fehlt. Liste der möglichen
    Orte, leer für Inhaber mit inländischem Sitz.
    @key 10002180/p61a/t1/satz1
    @key 10002180/p61a/z1
    @key 10002180/p61a/z2
    @key 10002180/p61a/z3
    @key 10002180/p61a/s1 -/
def fiktiveOrte (inhaberHatInlandssitz vertreterMitInlandssitz zustellbevollmaechtigterMitInlandssitz : Bool) : List Ort :=
  if inhaberHatInlandssitz then []
  else
    (if vertreterMitInlandssitz then [.sitzDesVertreters] else []) ++
    (if zustellbevollmaechtigterMitInlandssitz then [.wohnsitzDesZustellungsbevollmaechtigten] else []) ++
    (if !vertreterMitInlandssitz && !zustellbevollmaechtigterMitInlandssitz then [.sitzDesPatentamts] else [])

/-! ## Winkelschreiberei (§ 71) -/

/-- Eine Tätigkeit nach § 71 Abs 1 auf dem Gebiet des Markenschutzes. -/
inductive Taetigkeit where
  /-- Z 1: Anbringen oder Urkunden für Verfahren vor inländischen oder ausländischen Behörden verfassen. -/
  | schriftstueckVerfassen
  /-- Z 2: Auskünfte erteilen. -/
  | auskuenfte
  /-- Z 3: vor inländischen Behörden vertreten. -/
  | vertretenImInland
  /-- Z 4: eine dieser Tätigkeiten anbieten. -/
  | anbieten
  /-- Sonst, etwa Vertretung vor ausländischen Behörden. -/
  | andere
  deriving DecidableEq, Repr

/-- § 71 Abs 1 Z 1 bis 4: Ist die Tätigkeit genannt? -/
def Taetigkeit.genannt : Taetigkeit → Bool
  | .andere => false
  | _ => true

/-- § 71 Abs 1 und 2: Ist der Tatbestand der Winkelschreiberei erfüllt? Ohne Befugnis im Inland, gewerbsmäßig und eine der Tätigkeiten.
    Die Vertretung einer juristischen Person durch Angestellte einer anderen, wirtschaftlich verbundenen juristischen Person gilt nicht
    als Winkelschreiberei (Abs 2): Die Ausnahme nennt nur die **Vertretung**. Bei `vertretenImInland` schließt sie den Tatbestand aus;
    bei Schriftstücken, Auskünften und Anbieten ist das Ergebnis dann offen (der Text nimmt sie nicht aus, wer vertreten darf, muss
    aber auch Schriftsätze verfassen). Das Verschulden (§ 5 VStG) ist nicht gerechnet.
    @key 10002180/p71/abs1/satz1
    @key 10002180/p71/abs1/z1
    @key 10002180/p71/abs1/z2
    @key 10002180/p71/abs1/z3
    @key 10002180/p71/abs1/z4
    @key 10002180/p71/abs2/satz1
    @key 10002180/p71/abs2/satz2 -/
def winkelschreiberei (befugt gewerbsmaessig : Wertung) (t : Taetigkeit) (verbundenerAngestellter : Wertung) : Wertung :=
  let ausnahme : Wertung := match t with
    | .vertretenImInland => verbundenerAngestellter
    | _ => if verbundenerAngestellter = .nein then .nein else .offen
  und (nicht befugt) (und gewerbsmaessig (und (ofBool t.genannt) (nicht ausnahme)))

/-- § 71 Abs 1 Schlussteil: Höchste Geldstrafe in Cent (4 360 €), Bezirksverwaltungsbehörde. `none`, wenn der Tatbestand nicht erfüllt
    ist; bei offenem Tatbestand keine Zahl.
    @key 10002180/p71/abs1/s1 -/
def winkelschreibereiHoechstStrafeCent (tatbestand : Wertung) : Option Nat :=
  match tatbestand with
  | .ja => some 436000
  | _ => none

/-! ## Sätze -/

theorem marke_winkelschreiberei_beispiele :
    winkelschreiberei .nein .ja .schriftstueckVerfassen .nein = .ja ∧ winkelschreiberei .nein .ja .auskuenfte .nein = .ja ∧
    winkelschreiberei .nein .ja .vertretenImInland .nein = .ja ∧ winkelschreiberei .nein .ja .anbieten .nein = .ja ∧
    winkelschreiberei .nein .ja .andere .nein = .nein ∧ winkelschreiberei .ja .ja .anbieten .nein = .nein ∧
    winkelschreiberei .nein .nein .anbieten .nein = .nein ∧ winkelschreiberei .nein .ja .vertretenImInland .ja = .nein ∧
    winkelschreiberei .nein .ja .anbieten .ja = .offen ∧ winkelschreiberei .nein .ja .schriftstueckVerfassen .ja = .offen ∧
    winkelschreiberei .nein .ja .auskuenfte .offen = .offen ∧ winkelschreiberei .nein .ja .vertretenImInland .offen = .offen ∧
    winkelschreiberei .offen .ja .anbieten .nein = .offen ∧
    winkelschreibereiHoechstStrafeCent .ja = some 436000 ∧ winkelschreibereiHoechstStrafeCent .nein = none ∧
    winkelschreibereiHoechstStrafeCent .offen = none := by decide


theorem marke_vertreter_beispiele :
    sitzGenuegt .andere true = .ja ∧ sitzGenuegt .andere false = .nein ∧ sitzGenuegt .rechtsanwalt false = .offen ∧
    nachweisGenuegt .andere .schriftlich = true ∧ nachweisGenuegt .andere .berufung = false ∧ nachweisGenuegt .notar .berufung = true ∧
    nachweisGenuegt .patentanwalt .keiner = false ∧
    handlungWirksamkeit true .fristVersaeumt = .wirksam ∧ handlungWirksamkeit false .fristLaeuft = .schwebend ∧
    handlungWirksamkeit false .inFristNachgereicht = .wirksam ∧ handlungWirksamkeit false .fristVersaeumt = .unwirksam := by decide

/-- Wer außerhalb von EWR und Schweiz sitzt, braucht einen Vertreter, vor der Nichtigkeitsabteilung einen Anwalt oder Notar. -/
theorem marke_vertreterpflicht_beispiele :
    vertreterNoetig false .patentamt = .vertreter ∧ vertreterNoetig false .nichtigkeitsabteilung = .freierBeruf ∧
    vertreterNoetig false .serviceleistung = .keiner ∧ vertreterNoetig true .patentamt = .keiner ∧
    vertreterNoetig true .nichtigkeitsabteilung = .keiner := by decide

theorem marke_vollmacht_beispiele :
    befugt .patentanwalt .verzichten false false .offen = .ja ∧ befugt .andere .verzichten false false .ja = .nein ∧
    befugt .andere .verzichten false true .nein = .ja ∧ befugt .andere .anmelden false false .ja = .offen ∧
    befugt .rechtsanwalt .anmelden true false .ja = .nein ∧ befugt .patentanwalt .rechtsmittel false false .nein = .nein ∧
    befugt .patentanwalt .rechtsmittel false false .offen = .offen ∧ befugt .rechtsanwalt .rechtsmittel false false .ja = .ja ∧
    befugt .andere .rechtsmittel false false .ja = .offen ∧
    vollmachtAufgehoben .notar .tod = .nein ∧ vollmachtAufgehoben .rechtsanwalt .handlungsfaehigkeitAendert = .nein ∧
    vollmachtAufgehoben .andere .tod = .offen ∧ vollmachtAufgehoben .andere .handlungsfaehigkeitAendert = .offen ∧
    vollmachtAufgehoben .notar .andere = .offen := by decide

theorem marke_gerichtsort_beispiele :
    fiktiveOrte true true true = [] ∧ fiktiveOrte false true false = [.sitzDesVertreters] ∧
    fiktiveOrte false false true = [.wohnsitzDesZustellungsbevollmaechtigten] ∧ fiktiveOrte false false false = [.sitzDesPatentamts] ∧
    fiktiveOrte false true true = [.sitzDesVertreters, .wohnsitzDesZustellungsbevollmaechtigten] := by decide

end AustrianLawLean.MarkSchG.Vertreter
