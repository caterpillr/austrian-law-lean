import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.WGG.PflichtenPruefung

/-!
# Aufsicht und Regierungskommissär (§§ 29, 30 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 29 (`NOR12154549`), § 30 (`NOR40216899`).

Zitate:
* **§ 29 WGG:**
  * § 29 Abs 1 Satz 1: „Die gesamte Geschäftsführung gemeinnütziger Bauvereinigungen unterliegt der behördlichen Überwachung.“
  * § 29 Abs 1 Satz 2: „Die Landesregierung ist berechtigt, in alle Geschäftsunterlagen Einsicht zu nehmen, die Geschäftsgebarung und die Rechnungsabschlüsse zu überprüfen, die Abstellung von Mängeln anzuordnen und zu einzelnen Geschäftsfällen Berichte einzuholen.“
  * § 29 Abs 2 Satz 1: „In Ausübung ihres Aufsichtsrechtes (Abs. 1) ist die Landesregierung berechtigt, Prüfungen vorzunehmen.“
  * § 29 Abs 2 Satz 2: „Sie kann sich hiebei des Revisionsverbandes bedienen oder private Sachverständige beauftragen.“
  * § 29 Abs 3 Satz 1: „Die Landesregierung hat der Bauvereinigung, sofern diese der Anordnung zur Abstellung von Mängeln nicht nachgekommen ist, die Behebung der festgestellten Mängel innerhalb angemessener Frist mit Bescheid aufzutragen.“
  * § 29 Abs 3 Satz 2: „Wenn die Bauvereinigung den behördlichen Auftrag nicht erfüllt hat, so ist, falls andere Zwangsmittel im Zuge des Verwaltungsvollstreckungsverfahrens nicht zum Ziele geführt haben, gemäß § 35 vorzugehen.“
  * § 29 Abs 4: „Das Prüfungsrecht der Abgabenbehörde auf Grund besonderer Vorschriften bleibt unberührt.“
  * § 29 Abs 5: „Die Länder haben über ihre Tätigkeit auf Grund der Bestimmungen dieses Bundesgesetzes für jedes Jahr längstens bis 31. März des folgenden Jahres dem Bundesminister für wirtschaftliche Angelegenheiten einen Bericht unter Anführung der getroffenen Maßnahmen zu erstatten.“
  * § 29 Abs 6: „In die Auszüge gemäß § 28 Abs. 8 ist während der gewöhnlichen Dienststunden des Amtes der Landesregierung jedermann auf Verlangen die Einsichtnahme und auf seine Kosten die Herstellung von Abschriften zu gestatten; das gleiche gilt für eine allfällige Stellungnahme der Bauvereinigung zu einer Einschränkung oder Versagung des Bestätigungs- bzw. Prüfungsvermerkes oder des Gebarungsvermerkes.“
* **§ 30 WGG:**
  * § 30 Abs 1 Satz 1: „Bei Bestehen einer erheblichen Gefahr für die Einhaltung der Bestimmungen dieses Gesetzes sowie zur Sicherung der Vermögensbindung (§ 1 Abs. 2 und 3), kann die Landesregierung“
  * § 30 Abs 1 Z 1: „befristet auf höchstens ein Jahr, wobei Wiederbestellungen bis zu insgesamt drei Jahren zulässig sind,“
  * § 30 Abs 1 Z 2: „in einem Verfahren nach § 35 längstens bis zum Abschluss des Verfahrens nach § 36,“
  * § 30 Abs 1 Z 3: „in einem Verfahren nach § 35a längstens bis zur Übernahme der Eigentumsrechte“
  * § 30 Abs 1 Schlussteil Satz 1: „mit Bescheid einen fachkundigen und gem. § 24 Abs. 1 zuverlässigen Regierungskommissär bestellen, der dem Berufsstand der Rechtsanwälte oder der Wirtschaftstreuhänder angehört oder als Revisor gemäß § 17a Abs. 1 GenRevG, BGBl. I Nr. 127/1997, zugelassen ist.“
  * § 30 Abs 1 Schlussteil Satz 2: „Die Landesregierung kann den Regierungskommissär bescheidmäßig abberufen.“
  * § 30 Abs 1 Schlussteil Satz 3: „Ein allfälliges Rechtsmittel gegen diese Bescheide hat keine aufschiebende Wirkung.“
  * § 30 Abs 2 Satz 1: „Der Regierungskommissär, dem alle Aufsichtsrechte gemäß § 29 Abs. 1 und 2 zustehen, hat vor Vertragsabschluss bei sonstiger Rechtsunwirksamkeit:“
  * § 30 Abs 2 Z 1: „Rechtsgeschäften gemäß § 7 Abs. 1a und Abs. 3 Z 6,“
  * § 30 Abs 2 Z 2: „Rechtsgeschäften gemäß § 9a Abs. 2 und 2a sowie“
  * § 30 Abs 2 Z 3 Satz 1: „Rechtsgeschäften, die aufgrund anderer Gesetze oder gemäß der Satzung (§ 4) oder durch den Aufsichtsrat zustimmungspflichtig sind, zuzustimmen, sofern sie nicht geeignet sind, die Gefahr gemäß Abs. 1 zu vergrößern.“
  * § 30 Abs 2 Z 3 Satz 2: „Er nimmt an allen General- und Hauptversammlungen, an Geschäftsführungs-, Vorstands- und Aufsichtsratssitzungen mit Rederecht teil.“
  * § 30 Abs 3: „Auf die Vergütung des Regierungskommissärs, die in einem angemessenen Verhältnis zu der mit der Aufsicht verbundenen Arbeit und den Aufwendungen hierfür zu stehen hat, ist § 28 Abs. 9 von der Landesregierung sinngemäß anzuwenden.“
  * § 30 Abs 4: „Die Landesregierung hat die Einleitung eines Verfahrens sowie die Eintragung der Bestellung nach Abs. 1 und deren Löschung bei Änderungen der Tatsachen im Firmenbuch auf Kosten der Bauvereinigung zu veranlassen.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §29“, „WGG §30“ (je 0 Treffer). 0 Treffer heißt nicht, dass es keine Rechtsprechung gibt. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen:**
* § 30 Abs 1: ‚Gefahr für die Einhaltung … sowie zur Sicherung der Vermögensbindung‘ kann zwei Voraussetzungen oder zwei Anlässe meinen.
* § 29 Abs 3 Satz 2 verlangt, dass ‚andere Zwangsmittel‘ nicht zum Ziel geführt haben; welche das sind, regelt das Verwaltungsvollstreckungsrecht.
* § 30 Abs 1 Z 2 und 3 nennen ‚längstens‘ das Ende eines Verfahrens nach §§ 35, 36 bzw. 35a; am Tag des Ereignisses ist die Antwort offen.
* § 39 Abs 18 Z 9 wendet § 29 Abs 3 nur ‚sinngemäß‘ an; das Modell liest die Auftragspflicht wörtlich an den Verstoß geknüpft, ohne vorangehende Anordnung (`abstellungsauftrag39Abs18Z9`).

## Befunde

* **Zustimmung nur vorher (`zustimmung30_grenzen`):** eine nachträgliche Zustimmung heilt nicht.
* **Kein Aufschub (`kommissaer30_person`):** Rechtsmittel gegen Bestellung und Abberufung haben keine aufschiebende Wirkung.

**Annahmen:** Gefahr, Fachkunde, Zuverlässigkeit und Angemessenheit sind Wertungen; Bestellung, Anordnung, Bescheidauftrag, Verfahren nach § 35 oder § 35a, Bescheide und Ereignistage sind Eingaben. Die §§ 35 und 35a rechnet `EntziehungAnerkennung` (`folge35`), die §§ 36 bis 36b `EntziehungFolgen`; `vorgehenNach35` sagt nur, dass nach § 35 vorzugehen ist, nicht, ob ein Grund nach § 35 Abs 2 vorliegt.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026 (nach der Behebung der Review-Befunde): 108 Mutanten, 106 gültig, 104 getötet, 2 überlebt, 2 ungültig. Überlebt sind gleichwertige Vertauschungen in Und-Verknüpfungen.

## Nicht modelliert

* @nicht-modelliert p29@NOR12154549/abs4: Unberührtheit des Prüfungsrechts der Abgabenbehörde, ohne eigene Voraussetzung.
* Die Folgen des Vorgehens nach § 35 (`EntziehungAnerkennung.folge35`, `EntziehungFolgen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 29, 30 WGG | `befugnisse29`, `stufen29`, `laenderbericht29_grenzen`, `einsicht29_faelle`, `dauer30_grenzen`, `zustimmung30_grenzen`, `kommissaer30_folgen`, `kommissaer30_person`

namespace AustrianLawLean.WGG.AufsichtRegierungskommissaer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)
open AustrianLawLean.WGG.PflichtenPruefung (kostenTraegtBauvereinigung28)

/-! ## § 29: behördliche Überwachung -/

/-- Die Befugnisse der Landesregierung nach § 29 Abs 1 und 2. -/
inductive Befugnis29 where
  | einsichtGeschaeftsunterlagen
  | geschaeftsgebarungUeberpruefen
  | rechnungsabschluesseUeberpruefen
  | maengelAbstellungAnordnen
  | berichteZuEinzelfaellen
  | pruefungenVornehmen
  deriving DecidableEq, Repr

/-- § 29 Abs 1 und Abs 2 Satz 1: Die gesamte Geschäftsführung unterliegt der Überwachung; die genannten Befugnisse hat die Landesregierung; für
    anderes sagt der Text nichts.

    @key p29@NOR12154549/abs1/satz1 p29@NOR12154549/abs1/satz2 p29@NOR12154549/abs2/satz1 -/
def befugtNach29 : Option Befugnis29 → Wertung
  | some _ => .ja
  | none => .offen

/-- Wer eine Prüfung nach § 29 Abs 2 durchführt. -/
inductive Pruefer29 where
  | landesregierung
  | revisionsverband
  | privateSachverstaendige
  | andere
  deriving DecidableEq, Repr

/-- § 29 Abs 2 Satz 2: Die Landesregierung kann sich des Revisionsverbandes bedienen oder private Sachverständige beauftragen.

    @key p29@NOR12154549/abs2/satz2 -/
def pruefungDurch29 : Pruefer29 → Wertung
  | .landesregierung | .revisionsverband | .privateSachverstaendige => .ja
  | .andere => .offen

/-- § 29 Abs 3 Satz 1: Hat die Bauvereinigung die Anordnung zur Mängelabstellung nicht befolgt, hat die Landesregierung die Behebung innerhalb
    angemessener Frist mit Bescheid aufzutragen. Ohne erlassene Anordnung sagt der Satz nichts.

    @key p29@NOR12154549/abs3/satz1 -/
def behebungsbescheidGeboten29 (anordnungErlassen anordnungBefolgt : Bool) : Wertung :=
  if anordnungErlassen && !anordnungBefolgt then .ja else .offen

/-- § 39 Abs 18 Z 9: Bei einem Verstoß gegen die Verpflichtung nach Z 5 erster Satz (begünstigter Personenkreis) hat die Landesregierung die
    Abstellung mit Bescheid aufzutragen, unter sinngemäßer Anwendung des § 29 Abs 3 (dessen Folgestufen nicht gerechnet). -/
def abstellungsauftrag39Abs18Z9 (verpflichtungBesteht verstoss : Bool) : Wertung :=
  if verpflichtungBesteht && verstoss then .ja else .offen

/-- § 29 Abs 3 Satz 2: Wurde der Auftrag nicht erfüllt und haben andere Zwangsmittel im Verwaltungsvollstreckungsverfahren nicht zum Ziel
    geführt, ist nach § 35 vorzugehen; sonst, auch ohne erteilten Bescheidauftrag, sagt der Satz nichts.

    @key p29@NOR12154549/abs3/satz2 -/
def vorgehenNach35 (auftragErteilt auftragErfuellt : Bool) (andereZwangsmittelErfolglos : Wertung) : Wertung :=
  if auftragErteilt && !auftragErfuellt then (match andereZwangsmittelErfolglos with | .ja => .ja | _ => .offen) else .offen

/-- § 29 Abs 5: Die Länder haben für jedes Jahr längstens bis 31. März des folgenden Jahres zu berichten; Verfahrens- oder Zivilrechtsregel
    bleibt offen.

    @key p29@NOR12154549/abs5 -/
def laenderberichtRechtzeitig29 (k : Fristkalender) (jahr : Nat) (erstattet : Datum) : Wertung :=
  (endeZpoOderZivil k ⟨jahr + 1, 3, 31⟩).rechtzeitig (Datum.toTag erstattet)

/-- Die nach Abs 6 einsehbaren Unterlagen. -/
inductive Einsichtsgegenstand29 where
  | auszugNach28Abs8
  | stellungnahmeZurEinschraenkung
  | sonstiges
  deriving DecidableEq, Repr

/-- § 29 Abs 6: Jedermann auf Verlangen während der Dienststunden: Einsicht in die Auszüge (und die Stellungnahme zu Einschränkung oder
    Versagung des Vermerks) und auf seine Kosten Abschriften.

    @key p29@NOR12154549/abs6 -/
def einsichtZuGestatten29 (g : Einsichtsgegenstand29) (verlangt waehrendDienststunden : Bool) : Wertung :=
  if g != .sonstiges && verlangt && waehrendDienststunden then .ja else .offen

/-! ## § 30: Regierungskommissär -/

/-- § 30 Abs 1 Einleitungssatz: erhebliche Gefahr für die Einhaltung des Gesetzes ‚sowie‘ zur Sicherung der Vermögensbindung (beides
    Wertungen): beides ja genügt jedenfalls; wie es bei nur einem steht, ist offen (Lesart des ‚sowie‘).

    @key p30/abs1/satz1 -/
def bestellungVoraussetzung30 (gefahrEinhaltung sicherungVermoegensbindung : Wertung) : Wertung :=
  match Wertung.und gefahrEinhaltung sicherungVermoegensbindung with
  | .ja => .ja
  | _ => .offen

/-- § 30 Abs 1 Z 1: befristet höchstens ein Jahr je Bestellung, mit Wiederbestellungen höchstens drei Jahre (Monate).

    @key p30/abs1/z1 -/
def befristungZulaessig30 (bisherMonate neueMonate : Nat) : Bool := decide (neueMonate ≤ 12) && decide (bisherMonate + neueMonate ≤ 36)

/-- § 30 Abs 1 Z 2 und Z 3: im Verfahren nach § 35 längstens bis zum Abschluss des Verfahrens nach § 36, nach § 35a längstens bis zur
    Übernahme der Eigentumsrechte. Ist das Ereignis noch nicht eingetreten, läuft die Bestellung; am Tag des Ereignisses offen. Ohne ein
    Verfahren nach § 35 oder § 35a sagen Z 2 und 3 nichts.

    @key p30/abs1/z2 p30/abs1/z3 -/
def nochZulaessig30 (verfahrenNach35Oder35a : Bool) (tag : Datum) (ereignis : Option Datum) : Wertung :=
  if !verfahrenNach35Oder35a then .offen
  else match ereignis with
    | none => .ja
    | some e => if Datum.lt tag e then .ja else if Datum.lt e tag then .nein else .offen

/-- Der Berufsstand des Regierungskommissärs. -/
inductive Berufsstand30 where
  | rechtsanwalt
  | wirtschaftstreuhaender
  | revisorNach17aGenRevG
  | sonstiger
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Schlussteil Satz 1: mit Bescheid ein fachkundiger und nach § 24 Abs 1 zuverlässiger Kommissär aus den genannten Berufsständen.

    @key p30/abs1/s1/satz1 -/
def bestellbarAlsKommissaer30 (b : Berufsstand30) (fachkundig zuverlaessig : Wertung) : Wertung :=
  Wertung.und fachkundig (Wertung.und zuverlaessig (Wertung.ofBool (b != .sonstiger)))

/-- § 30 Abs 1 Schlussteil Satz 2: Abberufung bescheidmäßig (Ermessen).

    @key p30/abs1/s1/satz2 -/
def abberufungPerBescheid30 (mitBescheid : Bool) : Wertung := if mitBescheid then .ja else .offen

/-- Die Bescheide nach Abs 1. -/
inductive Bescheid30 where
  | bestellung
  | abberufung
  | anderer
  deriving DecidableEq, Repr

/-- § 30 Abs 1 Schlussteil Satz 3: Rechtsmittel gegen diese Bescheide haben keine aufschiebende Wirkung.

    @key p30/abs1/s1/satz3 -/
def aufschiebendeWirkung30 : Bescheid30 → Wertung
  | .bestellung | .abberufung => .nein
  | .anderer => .offen

/-- § 30 Abs 2 Satz 1: Der Kommissär hat die Aufsichtsrechte nach § 29 Abs 1 und 2.

    @key p30/abs2/satz1 -/
def kommissaerBefugt30 (bestellt : Bool) (b : Option Befugnis29) : Wertung := if bestellt then befugtNach29 b else .offen

/-- Die nach § 30 Abs 2 zustimmungsbedürftigen Geschäfte. -/
inductive Geschaeft30 where
  | nach7Abs1a
  | nach7Abs3Z6
  | nach9aAbs2
  | nach9aAbs2a
  | zustimmungspflichtigNachGesetz
  | zustimmungspflichtigNachSatzung
  | zustimmungspflichtigDurchAufsichtsrat
  | sonstiges
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Z 1 bis 3: die genannten Geschäfte.

    @key p30/abs2/z1 p30/abs2/z2 -/
def zustimmungsbeduerftig30 (g : Geschaeft30) : Bool := g != .sonstiges

/-- § 30 Abs 2 Satz 1: Ohne Zustimmung vor Vertragsabschluss ist das Geschäft rechtsunwirksam (ja); die Zustimmung danach heilt nicht; am selben
    Tag ist die Reihenfolge offen; für andere Geschäfte, und ohne bestellten Regierungskommissär, sagt der Absatz nichts.

    @key p30/abs2/z3/satz1 -/
def unwirksamNach30 (bestellt : Bool) (g : Geschaeft30) (zustimmung : Option Datum) (vertragsabschluss : Datum) : Wertung :=
  if !bestellt || !zustimmungsbeduerftig30 g then .offen
  else match zustimmung with
    | none => .ja
    | some z => if Datum.lt z vertragsabschluss then .nein else if Datum.lt vertragsabschluss z then .ja else .offen

/-- § 30 Abs 2 Z 3: Pflicht des bestellten Kommissärs zur Zustimmung, sofern das Geschäft nicht geeignet ist, die Gefahr zu vergrößern
    (Wertung). -/
def zustimmungGeboten30 (bestellt : Bool) (g : Geschaeft30) (geeignetGefahrZuVergroessern : Wertung) : Wertung :=
  if bestellt && zustimmungsbeduerftig30 g then Wertung.nicht geeignetGefahrZuVergroessern else .offen

/-- Die Sitzungen nach § 30 Abs 2 letzter Satz. -/
inductive Sitzung30 where
  | generalversammlung
  | hauptversammlung
  | geschaeftsfuehrungssitzung
  | vorstandssitzung
  | aufsichtsratssitzung
  | sonstige
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Z 3 Satz 2: Der Kommissär nimmt an diesen Sitzungen mit Rederecht teil.

    @key p30/abs2/z3/satz2 -/
def rederecht30 (bestellt : Bool) (s : Sitzung30) : Wertung := if bestellt && s != .sonstige then .ja else .offen

/-- § 30 Abs 3: Die Vergütung steht in angemessenem Verhältnis zur Arbeit und zu den Aufwendungen (Wertung). -/
def verguetungAngemessen30 (verhaeltnisZurArbeit verhaeltnisZuAufwendungen : Wertung) : Wertung :=
  Wertung.und verhaeltnisZurArbeit verhaeltnisZuAufwendungen

/-- § 30 Abs 3 mit § 28 Abs 9 (sinngemäß): Die Landesregierung lässt die Kosten die Bauvereinigung tragen
    (`WGG.PflichtenPruefung.kostenTraegtBauvereinigung28`).

    @key p30/abs3 -/
def verguetungTraegtBauvereinigung30 (bestellt : Bool) : Wertung :=
  if bestellt then kostenTraegtBauvereinigung28 .durchRevisionsverband else .offen

/-- Die Anlässe für die Firmenbucheintragung. -/
inductive Anlass30 where
  | einleitungVerfahren
  | eintragungBestellung
  | loeschungBeiAenderung
  | sonstiger
  deriving DecidableEq, Repr

/-- § 30 Abs 4: Die Landesregierung veranlasst diese Eintragungen auf Kosten der Bauvereinigung.

    @key p30/abs4 -/
def firmenbuchVeranlassen30 : Anlass30 → Wertung
  | .sonstiger => .offen
  | _ => .ja

/-! ## Sätze -/

/-- Befugnisse und Prüfer. -/
theorem befugnisse29 :
    befugtNach29 (some .pruefungenVornehmen) = .ja ∧ befugtNach29 none = .offen ∧ pruefungDurch29 .landesregierung = .ja ∧
    pruefungDurch29 .revisionsverband = .ja ∧ pruefungDurch29 .privateSachverstaendige = .ja ∧ pruefungDurch29 .andere = .offen := by
  decide

/-- Stufenplan: Bescheid bei Nichtbefolgung, § 35 erst bei Nichterfüllung und erfolglosen Zwangsmitteln. -/
theorem stufen29 :
    behebungsbescheidGeboten29 true false = .ja ∧ behebungsbescheidGeboten29 true true = .offen ∧
    behebungsbescheidGeboten29 false false = .offen ∧ vorgehenNach35 true false .ja = .ja ∧ vorgehenNach35 true false .nein = .offen ∧
    vorgehenNach35 true false .offen = .offen ∧ vorgehenNach35 true true .ja = .offen ∧ vorgehenNach35 false false .ja = .offen ∧
    abstellungsauftrag39Abs18Z9 true true = .ja ∧ abstellungsauftrag39Abs18Z9 true false = .offen ∧
    abstellungsauftrag39Abs18Z9 false true = .offen := by decide

/-- Ohne Anordnung kein Bescheid, ohne Bescheidauftrag kein § 35: nie ja und nie nein. -/
theorem stufen29_ohne_voraussetzung (b e : Bool) (w : Wertung) :
    behebungsbescheidGeboten29 false b = .offen ∧ vorgehenNach35 false e w = .offen := ⟨rfl, rfl⟩

/-- Länderbericht: 31. März 2024 war Ostersonntag, das Ende rückt auf den 2. April. -/
theorem laenderbericht29_grenzen :
    laenderberichtRechtzeitig29 (argKalender .offen) 2023 ⟨2024, 4, 2⟩ = .ja ∧
    laenderberichtRechtzeitig29 (argKalender .offen) 2023 ⟨2024, 4, 3⟩ = .nein ∧
    laenderberichtRechtzeitig29 (argKalender .offen) 2025 ⟨2026, 3, 31⟩ = .ja ∧
    laenderberichtRechtzeitig29 (argKalender .offen) 2025 ⟨2026, 4, 1⟩ = .nein := by decide +kernel

/-- Einsicht: beide Unterlagen, Verlangen und Dienststunden. -/
theorem einsicht29_faelle :
    einsichtZuGestatten29 .auszugNach28Abs8 true true = .ja ∧ einsichtZuGestatten29 .stellungnahmeZurEinschraenkung true true = .ja ∧
    einsichtZuGestatten29 .sonstiges true true = .offen ∧ einsichtZuGestatten29 .auszugNach28Abs8 false true = .offen ∧
    einsichtZuGestatten29 .auszugNach28Abs8 true false = .offen := by decide

/-- Voraussetzung und Dauer: ein Jahr je Bestellung, drei Jahre insgesamt; bis zum Ereignis, am Ereignistag offen. -/
theorem dauer30_grenzen :
    bestellungVoraussetzung30 .ja .ja = .ja ∧ bestellungVoraussetzung30 .ja .nein = .offen ∧ bestellungVoraussetzung30 .nein .nein = .offen ∧
    bestellungVoraussetzung30 .ja .offen = .offen ∧ befristungZulaessig30 0 12 = true ∧ befristungZulaessig30 0 13 = false ∧
    befristungZulaessig30 24 12 = true ∧ befristungZulaessig30 25 12 = false ∧ nochZulaessig30 true ⟨2026, 1, 1⟩ none = .ja ∧
    nochZulaessig30 true ⟨2026, 1, 1⟩ (some ⟨2026, 1, 2⟩) = .ja ∧ nochZulaessig30 true ⟨2026, 1, 2⟩ (some ⟨2026, 1, 2⟩) = .offen ∧
    nochZulaessig30 true ⟨2026, 1, 3⟩ (some ⟨2026, 1, 2⟩) = .nein ∧ nochZulaessig30 false ⟨2026, 1, 1⟩ none = .offen := by decide

/-- Ohne Verfahren nach § 35 oder § 35a und ohne bestellten Kommissär nie ja und nie nein. -/
theorem kommissaer30_ohne_voraussetzung (t v : Datum) (e z : Option Datum) (g : Geschaeft30) (w : Wertung) (s : Sitzung30) :
    nochZulaessig30 false t e = .offen ∧ unwirksamNach30 false g z v = .offen ∧ zustimmungGeboten30 false g w = .offen ∧
    rederecht30 false s = .offen := ⟨rfl, rfl, rfl, rfl⟩

/-- Person, Form und Wirkung der Bescheide. -/
theorem kommissaer30_person :
    bestellbarAlsKommissaer30 .rechtsanwalt .ja .ja = .ja ∧ bestellbarAlsKommissaer30 .wirtschaftstreuhaender .ja .ja = .ja ∧
    bestellbarAlsKommissaer30 .revisorNach17aGenRevG .ja .ja = .ja ∧ bestellbarAlsKommissaer30 .sonstiger .ja .ja = .nein ∧
    bestellbarAlsKommissaer30 .rechtsanwalt .nein .ja = .nein ∧ bestellbarAlsKommissaer30 .rechtsanwalt .ja .nein = .nein ∧
    bestellbarAlsKommissaer30 .rechtsanwalt .offen .ja = .offen ∧ abberufungPerBescheid30 true = .ja ∧
    abberufungPerBescheid30 false = .offen ∧ aufschiebendeWirkung30 .bestellung = .nein ∧ aufschiebendeWirkung30 .abberufung = .nein ∧
    aufschiebendeWirkung30 .anderer = .offen := by decide

/-- Geschäfte: jede genannte Art, Zustimmung vorher; Pflicht nur ohne Vergrößerung der Gefahr. -/
theorem zustimmung30_grenzen :
    zustimmungsbeduerftig30 .nach7Abs1a = true ∧ zustimmungsbeduerftig30 .nach7Abs3Z6 = true ∧ zustimmungsbeduerftig30 .nach9aAbs2 = true ∧
    zustimmungsbeduerftig30 .nach9aAbs2a = true ∧ zustimmungsbeduerftig30 .zustimmungspflichtigNachGesetz = true ∧
    zustimmungsbeduerftig30 .zustimmungspflichtigNachSatzung = true ∧
    zustimmungsbeduerftig30 .zustimmungspflichtigDurchAufsichtsrat = true ∧ zustimmungsbeduerftig30 .sonstiges = false ∧
    unwirksamNach30 true .nach7Abs1a none ⟨2026, 1, 2⟩ = .ja ∧ unwirksamNach30 true .nach7Abs1a (some ⟨2026, 1, 1⟩) ⟨2026, 1, 2⟩ = .nein ∧
    unwirksamNach30 true .nach7Abs1a (some ⟨2026, 1, 3⟩) ⟨2026, 1, 2⟩ = .ja ∧
    unwirksamNach30 true .nach7Abs1a (some ⟨2026, 1, 2⟩) ⟨2026, 1, 2⟩ = .offen ∧ unwirksamNach30 true .sonstiges none ⟨2026, 1, 2⟩ = .offen ∧
    zustimmungGeboten30 true .nach9aAbs2 .nein = .ja ∧ zustimmungGeboten30 true .nach9aAbs2 .ja = .nein ∧
    zustimmungGeboten30 true .nach9aAbs2 .offen = .offen ∧ zustimmungGeboten30 true .sonstiges .nein = .offen := by decide

/-- Kommissär: Befugnisse, Rederecht, Vergütung mit Kosten wie § 28 Abs 9, Firmenbuch. -/
theorem kommissaer30_folgen :
    kommissaerBefugt30 true (some .maengelAbstellungAnordnen) = .ja ∧ kommissaerBefugt30 false (some .maengelAbstellungAnordnen) = .offen ∧
    rederecht30 true .generalversammlung = .ja ∧ rederecht30 true .aufsichtsratssitzung = .ja ∧ rederecht30 true .sonstige = .offen ∧ rederecht30 false .generalversammlung = .offen ∧
    verguetungAngemessen30 .ja .ja = .ja ∧ verguetungAngemessen30 .nein .ja = .nein ∧ verguetungAngemessen30 .ja .nein = .nein ∧
    verguetungTraegtBauvereinigung30 true = .ja ∧ verguetungTraegtBauvereinigung30 false = .offen ∧
    firmenbuchVeranlassen30 .einleitungVerfahren = .ja ∧ firmenbuchVeranlassen30 .eintragungBestellung = .ja ∧
    firmenbuchVeranlassen30 .loeschungBeiAenderung = .ja ∧ firmenbuchVeranlassen30 .sonstiger = .offen := by decide

end AustrianLawLean.WGG.AufsichtRegierungskommissaer
