import AustrianLawLean.ArbVG.Wahlverfahren51
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verwaltungsstellen, Versicherungsvertreter und Zusammensetzung der Verwaltungskörper (§§ 418 bis 429, 431 ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 418 (`NOR40211143`), § 419 (`NOR40211144`), § 420 (`NOR40248147`), § 421 (`NOR40248148`), § 422 (`NOR40211147`), § 423 (`NOR40248149`), § 424 (`NOR40276449`), § 425 (`NOR40211150`), § 426 (`NOR40228014`), § 427 (`NOR40211152`), § 428 (`NOR40211153`), § 429 (`NOR40211154`), § 431 (`NOR40264366`).

Zitate:
* **§ 420 Abs 6 Z 1 ASVG:** „Mitglieder des Europäischen Parlaments, des Nationalrates, des Bundesrates, der Landtage, der Bundesregierung und der Landesregierungen;“
* **§ 421 Abs 6 Satz 2 ASVG:** „Verstreicht diese Frist ungenützt, so hat die Aufsichtsbehörde selbst die Versicherungsvertreter/innen zu bestellen.“
* **§ 425 Satz 3 ASVG:** „Die Zeit der Weiterführung der Geschäfte durch den alten Verwaltungskörper zählt auf die fünfjährige Amtsdauer des neuen Verwaltungskörpers.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 420 Abs 7 und 8 sind laut den Anmerkungen im RIS vom VfGH aufgehoben (BGBl. I Nr. 3/2020 und BGBl. I Nr. 5/2020) und nicht gerechnet.

## Rechtsprechung

Abgefragt am 29. Dezember 2026 (Justiz; § 418: 5 Treffer, § 419: 1, § 420: 1; §§ 421 bis 429, 431: 0 unter der Norm; VwGH nicht abgefragt). VfGH zu § 420, nur Rechtssatz gelesen: G 78/2019 ua (13. 12. 2019, `ECLI:AT:VFGH:2019:G78.2019`) hebt in § 420 Abs 6 Z 5 die Wortfolge über den Eignungstest samt Abs 7 und 8 auf; der Besuch der Informationsveranstaltung bleibt.
* OGH RS0083753 (`ECLI:AT:OGH0002:1993:RS0083753`): Partei vor dem Arbeits- und Sozialgericht ist der Versicherungsträger, nicht seine Haupt- oder Landesstelle. Nicht modelliert (Verfahrensrecht der Gerichte).
* OGH RS0085619 (`ECLI:AT:OGH0002:1991:RS0085619`): Die Landesstellen der damaligen Pensionsversicherungsanstalt der Arbeiter haben keine Rechtspersönlichkeit. Frühere Organisation, nicht angewendet.
* OGH RS0033726 (`ECLI:AT:OGH0002:1983:RS0033726`): Funktion und Entschädigung der Versicherungsvertreter sind öffentlich-rechtlich. Deckt sich mit § 420 Abs 5 Satz 1.
* RS0055052, RS0035377 und RS0085623 betreffen Außenstellen und Landesstellen einer früheren Organisation und werden nicht angewendet.

## Befunde

* **Die Zahl der Hauptversammlung ergibt sich aus der Zusammensetzung (`asvg_vk_hauptversammlung_zahl`):** Zwölf Dienstnehmer- und zwölf Dienstgebervertreter und die Vorsitzenden samt Stellvertretern der Landesstellenausschüsse ergeben bei Gesundheitskasse und Pensionsversicherungsanstalt 42 und bei der Unfallversicherungsanstalt 32, wie § 428 sagt; Senioren- und Behindertenvertreter zählen nicht mit.

## Annahmen und Lesarten

* Die Zahl der Landesstellen folgt § 418 Abs 3 (neun bei Gesundheitskasse und Pensionsversicherungsanstalt, vier bei der Unfallversicherungsanstalt).
* ‚Vollendung des 18. Lebensjahres‘ und ‚sechs Monate‘ sind Eingaben in Jahren und Monaten.
* Die Zwei-Wochen-Frist des § 423 Abs 4 richtet sich nach § 33 Abs 2 AVG (Aufsichtsbehörde).
* Als „dauernd ausgeschieden“ (§ 421 Abs 8) ist die Enthebung eingeschlossen.

## Geltung

Laut RIS gelten §§ 418, 419, 422, 425, 427 bis 429 seit 1. Jänner 2020, §§ 420, 421 und 423 seit 1. Jänner 2023, § 426 seit 29. Jänner 2021, § 424 seit 1. April 2026, § 431 seit 20. Juli 2024. Frühere Fassungen sind nicht gelesen. § 424 Abs 2 gilt für Geldstrafen, die nach dem 1. Jänner 2026 rechtskräftig verhängt wurden; davor antwortet `strafeTraegtDerTraeger` offen.

## Mutation

Vertauschungen der Konjunktionsglieder sind gleichwertig. Gleichwertig ist auch die obere Grenze 3 der zweiten Gruppe in `anhoerung`, weil die Z 4 bis 6 vorher abgefangen werden. `asvg_vk_entsendung_dhondt` hat keinen Mutanten, weil `entsendungVerteilung` die d’Hondt-Funktion des ArbVG ohne eigene Zahl aufruft; das Ergebnis mit 5 zu 1 und Los ist am Beispiel gerechnet.

## Nicht modelliert

* @nicht-modelliert 10008147/p418/abs2/satz2: allgemeine Aufgabenzuweisung an die Hauptstelle, keine eigene Rechtsfolge.
* @nicht-modelliert 10008147/p418/abs4/satz1: Aufgabenbeschreibung der Landesstellen; die Aufgaben stehen in § 434.
* @nicht-modelliert 10008147/p418/abs4/satz2: datenschutzrechtliche Zuordnung des Verantwortlichen.
* @nicht-modelliert 10008147/p418/abs5: Ermessen, Außenstellen einzurichten.
* @nicht-modelliert 10008147/p420/abs5/satz1: Rechtsnatur der Tätigkeit, keine Rechnung.
* @nicht-modelliert 10008147/p420/abs5/z2/satz2: Verordnungsermächtigung (die Grenze von 40 % ist gerechnet).
* @nicht-modelliert 10008147/p420/abs5/s1: Verweis auf die Eintreibung im Verwaltungsweg (§ 107 Abs 4), kein eigener Tatbestand.
* @nicht-modelliert 10008147/p421/abs1/satz1: Zuständigkeit und Auswahlgesichtspunkte der entsendenden Stellen.
* @nicht-modelliert 10008147/p421/abs1/satz2: Bedachtnahme auf Geschlechterparität ohne Quote und ohne Rechtsfolge.
* @nicht-modelliert 10008147/p421/abs2/satz2: Besonderheit der Nominierung bei den Wirtschaftskammern, keine Rechnung.
* @nicht-modelliert 10008147/p421/abs2/satz3: Berücksichtigung der Landesergebnisse, keine eigene Rechnung.
* @nicht-modelliert 10008147/p421/abs2/satz4: Vorschlagsrecht auf Landesebene.
* @nicht-modelliert 10008147/p421/abs3/satz1: Entsendung durch Gewerkschaften mangels Interessenvertretung.
* @nicht-modelliert 10008147/p421/abs3/satz2: Entsendung durch die Ministerin mangels Interessenvertretung.
* @nicht-modelliert 10008147/p421/abs5/satz1: Aufgabe der Aufsichtsbehörde; die Verteilung selbst ist gerechnet.
* @nicht-modelliert 10008147/p421/abs5/s1/satz2: Anhörung vor der Aufteilung.
* @nicht-modelliert 10008147/p421/abs7/satz3: Einvernehmen der Interessenvertretungen.
* @nicht-modelliert 10008147/p424/abs1/satz1: allgemeine Pflicht zur Rechtstreue.
* @nicht-modelliert 10008147/p424/abs1/satz2: Geheimhaltung nach dem IFG und unparteiische Amtsführung; das Maß steht im IFG.
* @nicht-modelliert 10008147/p424/abs2/satz2: Ersatzanspruch nach dem Organhaftpflichtgesetz.
* @nicht-modelliert 10008147/p424/abs4: Vorrang vor abweichenden Bundesgesetzen, Kollisionsregel ohne Fallprüfung.
* @nicht-modelliert 10008147/p431/abs1: die Hinweispflicht beim Angeloben; wer angelobt, ist gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 418 bis 429, 431 ASVG | `asvg_vk_hauptversammlung_zahl`, `asvg_vk_nie_bei_ausschluss`, `asvg_vk_entsendung_dhondt`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Verwaltungskoerper420

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## §§ 418, 419: Verwaltungsstellen und Verwaltungskörper -/

/-- Die drei Versicherungsträger mit Verwaltungskörpern nach den §§ 426 bis 429, dazu jeder andere. -/
inductive Traeger where
  | oegk
  | auva
  | pva
  | anderer
  deriving DecidableEq, Repr

/-- § 418 Abs 3: Zahl der Landesstellen; `none`: das Gesetz nennt für andere Träger keine.
    @key 10008147/p418/abs3/satz1
    @key 10008147/p418/abs3/satz2 -/
def landesstellen : Traeger → Option Nat
  | .oegk | .pva => some 9
  | .auva => some 4
  | .anderer => none

/-- Die Länder. -/
inductive Land where
  | wien | noe | bgld | ooe | sbg | tirol | vbg | stmk | ktn
  deriving DecidableEq, Repr

/-- § 418 Abs 3 Satz 2: Sitz der Landesstelle der Unfallversicherungsanstalt für das Land.
    @key 10008147/p418/abs3/satz2 -/
def auvaLandesstelle : Land → String
  | .wien | .noe | .bgld => "Wien"
  | .ooe => "Linz"
  | .sbg | .tirol | .vbg => "Salzburg"
  | .stmk | .ktn => "Graz"

/-- § 418 Abs 1 und 2 Satz 1: Womit wird die Verwaltung geführt? Außenstellen nur, wenn eingerichtet.
    @key 10008147/p418/abs1
    @key 10008147/p418/abs2/satz1 -/
def verwaltungsstellen (aussenstelle : Bool) : List String :=
  ["Hauptstelle am Sitz", "Landesstellen"] ++ (if aussenstelle then ["Außenstellen"] else [])

/-- § 419: die Verwaltungskörper der Versicherungsträger.
    @key 10008147/p419/t1/satz1
    @key 10008147/p419/z1
    @key 10008147/p419/z2
    @key 10008147/p419/z3 -/
def arten : List String := ["Verwaltungsrat", "Hauptversammlung", "Landesstellenausschüsse"]

/-! ## § 420: Versicherungsvertreter -/

/-- Womit jemand die zweite Voraussetzung des § 420 Abs 2 erfüllt. -/
inductive Zugehoerigkeit where
  /-- Seit mindestens sechs Monaten als Dienstnehmer oder Unternehmer in Österreich tätig. -/
  | taetig (monate : Nat)
  /-- Z 1: Bevollmächtigter von Dienstgebern. -/
  | bevollmaechtigterDg
  /-- Z 2: Vorstandsmitglied oder Bediensteter einer Interessenvertretung oder Organisation. -/
  | interessenvertretung
  /-- Z 3: Bediensteter einer Gebietskörperschaft. -/
  | gebietskoerperschaft
  deriving DecidableEq, Repr

/-- Die Merkmale einer Person, die entsendet werden soll. -/
structure Person where
  wahlrechtAusgeschlossen : Bool
  alterBeiBerufung : Nat
  imSprengel : Bool
  zugehoerigkeit : Zugehoerigkeit
  angehoertTraegerAlsVersicherter : Bool
  abgeordneterOderRegierung : Bool
  bediensteterDesTraegersOderDachverbands : Bool
  geschaeftsbeziehung : Bool
  insolvenzEroeffnet : Bool

/-- § 420 Abs 6 Z 1 bis 4: von der Entsendung ausgeschlossen.
    @key 10008147/p420/abs6/satz1
    @key 10008147/p420/abs6/z1
    @key 10008147/p420/abs6/z2
    @key 10008147/p420/abs6/z3
    @key 10008147/p420/abs6/z4 -/
def ausgeschlossen (p : Person) : Bool :=
  p.abgeordneterOderRegierung || p.bediensteterDesTraegersOderDachverbands || p.geschaeftsbeziehung || p.insolvenzEroeffnet

/-- § 420 Abs 2 Z 1 bis 3: in einem der Personenkreise.
    @key 10008147/p420/abs2/z1
    @key 10008147/p420/abs2/z2
    @key 10008147/p420/abs2/z3 -/
def funktionaerKreis : Zugehoerigkeit → Bool
  | .bevollmaechtigterDg | .interessenvertretung | .gebietskoerperschaft => true
  | .taetig _ => false

/-- § 420 Abs 2 Satz 2: tätig seit sechs Monaten oder einer der Kreise der Z 1 bis 3.
    @key 10008147/p420/abs2/satz2
    @key 10008147/p420/abs2/s1 -/
def zugehoerig : Zugehoerigkeit → Bool
  | .taetig m => decide (6 ≤ m)
  | z => funktionaerKreis z

/-- § 420 Abs 3: Muss die Person dem Träger als Versicherte angehören? Ausgenommen sind nur die Kreise der Z 2 und 3, nicht die Bevollmächtigten.
    @key 10008147/p420/abs3 -/
def traegerZugehoerigkeitNoetig : Zugehoerigkeit → Bool
  | .interessenvertretung | .gebietskoerperschaft => false
  | .taetig _ | .bevollmaechtigterDg => true

/-- § 420 Abs 2, 3 und 6: Darf die Person entsendet werden? Alle Voraussetzungen zusammen; der Wohnort im Sprengel ist für Bedienstete von
    Gebietskörperschaften nicht verlangt.
    @key 10008147/p420/abs1
    @key 10008147/p420/abs2/satz1
    @key 10008147/p420/abs3 -/
def bestellbar (p : Person) : Bool :=
  !p.wahlrechtAusgeschlossen && decide (18 ≤ p.alterBeiBerufung) &&
    (p.imSprengel || p.zugehoerigkeit == .gebietskoerperschaft) && zugehoerig p.zugehoerigkeit &&
    (p.angehoertTraegerAlsVersicherter || !traegerZugehoerigkeitNoetig p.zugehoerigkeit) && !ausgeschlossen p

/-- Wer ausgeschlossen ist, darf nie entsendet werden. -/
theorem asvg_vk_nie_bei_ausschluss (p : Person) (h : ausgeschlossen p = true) : bestellbar p = false := by
  simp [bestellbar, h]

/-- § 420 Abs 4: Stimmen eines Mitglieds: eine, mit schriftlicher Betrauung durch ein anderes Mitglied für eine einzelne Sitzung zwei.
    @key 10008147/p420/abs4/satz1
    @key 10008147/p420/abs4/satz2 -/
def stimmen (schriftlicheBetrauungFuerDieSitzung : Bool) : Nat := if schriftlicheBetrauungFuerDieSitzung then 2 else 1

/-- § 420 Abs 4 Satz 3: Das Recht, den Vorsitz zu führen, ist nicht übertragbar.
    @key 10008147/p420/abs4/satz3 -/
def vorsitzUebertragbar : Wertung := nein

/-- § 420 Abs 4 Satz 4: Zahl der für die Beschlussfähigkeit zählenden Anwesenden: das vertretene Mitglied zählt nicht mit.
    @key 10008147/p420/abs4/satz4 -/
def zaehlendeAnwesende (anwesend vertretenAnwesendGezaehlt : Nat) : Nat := anwesend - vertretenAnwesendGezaehlt

/-- § 420 Abs 5 Z 1 bis 3: Welche Vergütung neben dem Ersatz der Reise- und Aufenthaltskosten?
    @key 10008147/p420/abs5/satz2
    @key 10008147/p420/abs5/z1
    @key 10008147/p420/abs5/z2/satz1
    @key 10008147/p420/abs5/z3 -/
def verguetung (obmannOderVorsitzOderStellvertreter : Bool) : List String :=
  ["Reise- und Aufenthaltskosten", if obmannOderVorsitzOderStellvertreter then "Funktionsgebühr" else "Sitzungsgeld"]

/-- § 420 Abs 5 Z 2 Satz 2: Die für ein Jahr zustehende Funktionsgebühr darf 40 % des Jahresbezugs eines Nationalratsmitglieds nicht übersteigen (Beträge in Cent).
    @key 10008147/p420/abs5/z2/satz2 -/
def funktionsgebuehrImRahmen (gebuehrJahr nationalratsBezugJahr : Nat) : Bool := decide (100 * gebuehrJahr ≤ 40 * nationalratsBezugJahr)

/-! ## § 421: Bestellung -/

/-- § 421 Abs 5 und Abs 6 Satz 3 (auch Abs 2 Satz 1, sinngemäß Abs 5 Z 1 und 2): Verteilung der `sitze` auf die Stellen nach dem System d’Hondt,
    mit ungerundeter Wahlzahl; bei gleichem Anspruch entscheidet das Los. `zahlen`: versicherte Dienstnehmer (oder Mandate) je Stelle.
    @key 10008147/p421/abs2/satz1
    @key 10008147/p421/abs5/satz3
    @key 10008147/p421/abs5/z1
    @key 10008147/p421/abs5/z2
    @key 10008147/p421/abs6/satz3 -/
def entsendungVerteilung (zahlen : List Nat) (sitze : Nat) : ArbVG.Wahlverfahren51.Verteilung :=
  ArbVG.Wahlverfahren51.arbvgVerteilung zahlen (List.replicate zahlen.length sitze) sitze

/-- Beispiel: 300 und 100 Versicherte teilen sechs Sitze 5 zu 1; sind die Zahlen gleich und die Sitze ungerade, entscheidet das Los. -/
theorem asvg_vk_entsendung_dhondt :
    entsendungVerteilung [300, 100] 6 = .eindeutig [5, 1] ∧ entsendungVerteilung [100, 100] 3 = .los [1, 1] [0, 1] 1 := by decide +kernel

/-- § 421 Abs 5 Satz 2: Stichtag der Zählung ist der 1. Juli des Jahres, das der Neubestellung zweitvorangeht.
    @key 10008147/p421/abs5/satz2 -/
def stichtagErhebung (jahrNeubestellung : Nat) : Datum := ⟨jahrNeubestellung - 2, 7, 1⟩

/-- § 421 Abs 5 Schlussteil Satz 1: Die Aufteilung gilt für die Amtsdauer, für die sie festgesetzt wurde.
    @key 10008147/p421/abs5/s1/satz1 -/
def aufteilungGilt (amtsdauerDerFestsetzung amtsdauer : Nat) : Bool := decide (amtsdauer = amtsdauerDerFestsetzung)

/-- § 421 Abs 4: Darf dieselbe Person gleichzeitig entsendet werden? -/
inductive Mandat where
  | verwaltungsrat (traeger : Traeger)
  | landesstellenausschuss (traeger : Traeger)
  /-- Weiterer Versicherungsvertreter in der Hauptversammlung nach § 426 Abs 2 Z 1. -/
  | hauptversammlungWeiterer (traeger : Traeger)
  deriving DecidableEq, Repr

/-- Der Träger eines Mandats. -/
def Mandat.traeger : Mandat → Traeger
  | .verwaltungsrat t | .landesstellenausschuss t | .hauptversammlungWeiterer t => t

/-- § 421 Abs 4 Z 1 bis 3: Die gleichzeitige Entsendung ist unzulässig in Verwaltungsrat und Landesstellenausschuss oder Landesstellenausschuss und
    Hauptversammlung desselben Trägers und in die Verwaltungskörper mehrerer Träger; sonst sagt der Absatz nichts (offen).
    @key 10008147/p421/abs4/satz1
    @key 10008147/p421/abs4/z1
    @key 10008147/p421/abs4/z2
    @key 10008147/p421/abs4/z3 -/
def doppelEntsendung (a b : Mandat) : Wertung :=
  if a.traeger ≠ b.traeger then nein else
  match a, b with
  | .verwaltungsrat _, .landesstellenausschuss _ | .landesstellenausschuss _, .verwaltungsrat _
  | .landesstellenausschuss _, .hauptversammlungWeiterer _ | .hauptversammlungWeiterer _, .landesstellenausschuss _ => nein
  | _, _ => offen

/-- § 421 Abs 6 Satz 1: Die Frist zur Entsendung muss angemessen und mindestens ein Monat sein.
    @key 10008147/p421/abs6/satz1 -/
def entsendefristGenuegt (angemessen : Wertung) (monate : Nat) : Wertung := if monate < 1 then nein else angemessen

/-- § 421 Abs 6 Satz 2: Bestellt die Aufsichtsbehörde selbst? Wenn die Frist ungenützt verstrichen ist.
    @key 10008147/p421/abs6/satz2 -/
def aufsichtBestellt (fristAbgelaufen entsendet : Bool) : Bool := fristAbgelaufen && !entsendet

/-- § 421 Abs 7 Satz 1 und 2: Welche Zahl und welche Vertretung? Ohne bundesweite Vertretung und bei nur ein Land umfassender Wirkung zählt die
    Gesamtzahl im Bundesgebiet, und die Vertretung mit den meisten Dienstnehmern entsendet (Index in `zahlen`). Gilt in den Fällen der Abs 5 und 6 für
    die Dienstnehmergruppe; `none`: eine Voraussetzung fehlt, Abs 7 ändert dann nichts.
    @key 10008147/p421/abs7/satz1
    @key 10008147/p421/abs7/satz2 -/
def abs7Entsendung (nurEinLand bundesweiteVertretung : Bool) (zahlen : List Nat) : Option (Nat × Option Nat) :=
  if nurEinLand && !bundesweiteVertretung then some (zahlen.sum, zahlen.max?.bind (fun m => zahlen.findIdx? (· == m))) else none

/-- § 421 Abs 8 Satz 1: Bei dauerndem Ausscheiden bestellt die Stelle, die bestellt hatte, für den Rest der Amtsdauer.
    @key 10008147/p421/abs8/satz1 -/
def nachbestellung (dauerndAusgeschieden : Bool) (bestellendeStelle : String) : Option String :=
  if dauerndAusgeschieden then some bestellendeStelle else none

/-- § 421 Abs 8 Satz 2: Tritt die Enthebung nachträglich außer Kraft, erlischt die darauf gestützte Neubestellung.
    @key 10008147/p421/abs8/satz2 -/
def neubestellungErlischt (wegenEnthebung enthebungAusserKraft : Bool) : Bool := wegenEnthebung && enthebungAusserKraft

/-! ## § 422: Ablehnung und Amtsausübung -/

/-- § 422 Abs 1: Darf das Amt abgelehnt werden? Aus wichtigem Grund, oder eine Wiederbestellung nach mindestens zwei Jahren Amtsführung.
    @key 10008147/p422/abs1/satz1
    @key 10008147/p422/abs1/satz2 -/
def ablehnungZulaessig (wichtigerGrund : Wertung) (wiederbestellung : Bool) (monateAmtsfuehrung : Nat) : Wertung :=
  if wiederbestellung && decide (24 ≤ monateAmtsfuehrung) then ja else wichtigerGrund

/-- § 422 Abs 2: Zur Amtsausübung berechtigt ab dem Einlangen der Mitteilung beim Träger, frühestens ab dem Zeitpunkt der Bestellung.
    @key 10008147/p422/abs2 -/
def ausuebungAb (einlangen bestelltAb : Datum) : Datum := if einlangen.lt bestelltAb then bestelltAb else einlangen

/-! ## § 423: Enthebung -/

/-- Die Umstände eines Versicherungsvertreters bei der Enthebung. -/
structure Lage where
  tatsachenDieBestellungAusschliessen : Bool
  pflichtverletzung : Wertung
  dienstnehmerVertreter : Bool
  monateNichtMehrZugehoerig : Nat
  funktionaerKreis : Bool
  wichtigerPersoenlicherGrund : Wertung
  enthebungBeantragt : Bool
  nachtraeglicherAusschluss : Bool
  monateSeitEntsendung : Nat
  informationsveranstaltungInZwoelfMonatenNachgewiesen : Bool

/-- § 423 Abs 1 Z 3: Seit mehr als drei Monaten nicht mehr versicherte Dienstnehmerin (lit a) oder nicht mehr Dienstgeber (lit b), außer bei den
    Kreisen des § 420 Abs 2 Z 1 bis 3. Die Entsendungsseite ändert die Frist nicht.
    @key 10008147/p423/abs1/z3/lita
    @key 10008147/p423/abs1/z3/litb
    @key 10008147/p423/abs1/z3/s1 -/
def zugehoerigkeitVerloren (l : Lage) : Bool := decide (3 < l.monateNichtMehrZugehoerig) && !l.funktionaerKreis

/-- § 423 Abs 1: Muss enthoben werden? Jeder Grund für sich; offene Wertungen lassen die Antwort offen, wenn kein fester Grund vorliegt.
    @key 10008147/p423/abs1/satz1
    @key 10008147/p423/abs1/z1
    @key 10008147/p423/abs1/z2
    @key 10008147/p423/abs1/z4
    @key 10008147/p423/abs1/z5
    @key 10008147/p423/abs1/z6 -/
def enthebungPflicht (l : Lage) : Wertung :=
  oder (ofBool (l.tatsachenDieBestellungAusschliessen || zugehoerigkeitVerloren l || l.nachtraeglicherAusschluss ||
      (decide (12 < l.monateSeitEntsendung) && !l.informationsveranstaltungInZwoelfMonatenNachgewiesen)))
    (oder l.pflichtverletzung (und l.wichtigerPersoenlicherGrund (ofBool l.enthebungBeantragt)))

/-- § 423 Abs 1 Schlussteil und Abs 4 Satz 1, Abs 5 Satz 2: Wer wird vor der Enthebung gehört? Bei Z 4 bis 6 die entsendende Stelle; bei Z 1 bis 3
    und nach Abs 2 und 3 die betroffene Person (Äußerung) und die entsendende Stelle (Verständigung); beim Antrag nach einer Neuwahl (Abs 5) keine Anhörung der Person.
    @key 10008147/p423/abs1/s1
    @key 10008147/p423/abs4/satz1
    @key 10008147/p423/abs5/satz2 -/
def anhoerung : Nat ⊕ Bool → List String
  | .inl z => if decide (4 ≤ z) && decide (z ≤ 6) then ["entsendende Stelle anhören"]
              else if decide (1 ≤ z) && decide (z ≤ 3) then ["Gelegenheit zur Äußerung", "entsendende Stelle verständigen"] else []
  | .inr neuwahlAntrag => if neuwahlAntrag then [] else ["Gelegenheit zur Äußerung", "entsendende Stelle verständigen"]

/-- § 423 Abs 2: Wer enthebt? Obmann, Stellvertreter und Vorsitzende der Landesstellenausschüsse und deren Stellvertreter: die Aufsichtsbehörde; die
    übrigen: der Obmann oder die Vorsitzende des Landesstellenausschusses.
    @key 10008147/p423/abs2 -/
def enthebendeStelle (obmannOderLandesstellenVorsitzOderStellvertreter : Bool) : String :=
  if obmannOderLandesstellenVorsitzOderStellvertreter then "Aufsichtsbehörde" else "Obmann oder Vorsitz des Landesstellenausschusses"

/-- § 423 Abs 3 und Abs 5 Satz 1: Enthebung auf Antrag der entsendenden Stelle. Nach ihrer Neuwahl binnen sechs Monaten muss die Aufsichtsbehörde
    entsprechen; sonst kann sie bei begründetem Antrag.
    @key 10008147/p423/abs3
    @key 10008147/p423/abs5/satz1 -/
inductive AntragFolge where
  | muss
  | kann
  | nicht
  deriving DecidableEq, Repr

/-- Die Folge eines Antrags; `monateNachNeuwahl`: `none`, wenn der Antrag nicht wegen einer Neuwahl gestellt wird. -/
def antragDerStelle (begruendet : Bool) (monateNachNeuwahl : Option Nat) : AntragFolge :=
  match monateNachNeuwahl with
  | some m => if m ≤ 6 then .muss else if begruendet then .kann else .nicht
  | none => if begruendet then .kann else .nicht

/-- § 423 Abs 4 Satz 2 und 3: Beschwerderecht nur gegen die Enthebung durch den Obmann oder den Vorsitz des Landesstellenausschusses, binnen zwei Wochen
    ab Zustellung bei der Aufsichtsbehörde (`none`: kein Beschwerderecht nach diesem Satz).
    @key 10008147/p423/abs4/satz2
    @key 10008147/p423/abs4/satz3 -/
def beschwerdeBis (durchObmannOderVorsitz : Bool) (zustellung : Datum) : Option Datum :=
  if durchObmannOderVorsitz then some (fristendeAvg33 (zustellung.plusTage 14)) else none

/-- § 423 Abs 6: Die Enthebung erstreckt sich auf weitere Ämter in Verwaltungskörpern desselben Trägers.
    @key 10008147/p423/abs6 -/
def erstrecktSich (a b : Mandat) : Bool := decide (a.traeger = b.traeger)

/-- § 423 Abs 7: Was folgt auf eine Enthebung? Die Aufsichtsbehörde wird in Kenntnis gesetzt und fordert zur Neuentsendung auf.
    @key 10008147/p423/abs7 -/
def nachEnthebung : List String := ["Aufsichtsbehörde in Kenntnis setzen", "Aufforderung zur Entsendung eines neuen Vertreters"]

/-- § 423 Abs 8: Keine aufschiebende Wirkung der Beschwerde; die Aufhebung der Enthebung wirkt nicht zurück, die Wirksamkeit bleibt bis dahin.
    @key 10008147/p423/abs8/satz1
    @key 10008147/p423/abs8/satz2 -/
def enthobenAm (enthebung : Datum) (aufhebung : Option Datum) (tag : Datum) : Bool :=
  enthebung.le tag && (match aufhebung with | some a => tag.lt a | none => true)

/-! ## § 424: Pflichten und Haftung -/

/-- § 424 Abs 1 Satz 3: Haftet das Mitglied für den Schaden des Trägers? Er muss aus der Vernachlässigung der Pflichten erwachsen sein.
    @key 10008147/p424/abs1/satz3 -/
def haftet (pflichtVernachlaessigt schadenDesTraegers ursaechlich : Bool) : Bool :=
  pflichtVernachlaessigt && schadenDesTraegers && ursaechlich

/-- § 424 Abs 1 Satz 4: Verzicht nur mit Genehmigung der Aufsichtsbehörde.
    @key 10008147/p424/abs1/satz4 -/
def verzichtWirksam (genehmigt : Bool) : Wertung := if genehmigt then offen else nein

/-- § 424 Abs 1 Satz 5: Darf die Aufsichtsbehörde die Haftung anstelle und auf Kosten des Trägers geltend machen? Wenn der Träger sie ohne Genehmigung
    (zum Verzicht) nicht geltend macht.
    @key 10008147/p424/abs1/satz5 -/
def aufsichtDarfGeltendMachen (traegerMachtGeltend verzichtGenehmigt : Bool) : Bool := !traegerMachtGeltend && !verzichtGenehmigt

/-- § 424 Abs 2 Satz 1: Trägt der Träger die Verwaltungsstrafe? Für Strafen in Ausübung des Amtes, rechtskräftig verhängt nach dem 1. Jänner 2026;
    für frühere offen.
    @key 10008147/p424/abs2/satz1 -/
def strafeTraegtDerTraeger (inAusuebungDesAmtes : Bool) (rechtskraft : Datum) : Wertung :=
  if rechtskraft.le ⟨2026, 1, 1⟩ then offen else ofBool inAusuebungDesAmtes

/-- § 424 Abs 3: Wie weit zählt eine Verwaltungsübertretung, die ausschließlich in Ausübung der Funktion begangen wurde, bei der beruflichen
    Zuverlässigkeit nach Bundesgesetzen auf Grund der Art 10 oder 11 B-VG (`bundesgesetzlich`)? Nur soweit sie Rückschlüsse auf die berufliche Tätigkeit
    zulässt; für andere Übertretungen oder Prüfungen regelt der Absatz nichts.
    @key 10008147/p424/abs3 -/
def uebertretungBeiZuverlaessigkeit (bundesgesetzlich ausschliesslichAlsVertreter : Bool) (rueckschluss : Wertung) : Wertung :=
  if bundesgesetzlich && ausschliesslichAlsVertreter then rueckschluss else offen

/-! ## § 425: Amtsdauer -/

/-- § 425 Satz 1 und 3: Ende der Amtsdauer des neuen Verwaltungskörpers: fünf Jahre ab dem Ende der alten, auch wenn er später zusammentritt.
    @key 10008147/p425/t1/satz1
    @key 10008147/p425/t1/satz3 -/
def amtsdauerEndeNeu (endeAlt : Datum) : Datum := endeAlt.plusJahre 5

/-- § 425 Satz 2: Führt der alte Verwaltungskörper die Geschäfte? Ab dem Ablauf seiner Amtsdauer (`tag` nach dem letzten Tag), bis der neue zusammentritt.
    @key 10008147/p425/t1/satz2 -/
def alterFuehrtWeiter (endeAlt : Datum) (neuerZusammengetreten : Option Datum) (tag : Datum) : Bool :=
  endeAlt.lt tag && (match neuerZusammengetreten with | some z => tag.lt z | none => true)

/-! ## §§ 426 bis 429: Zusammensetzung -/

/-- § 427: Zahl der Versicherungsvertreter im Verwaltungsrat (je zur Hälfte, § 426 Abs 1); `none`: nicht geregelt.
    @key 10008147/p427/t1
    @key 10008147/p426/abs1 -/
def verwaltungsratZahl : Traeger → Option Nat
  | .anderer => none
  | _ => some 12

/-- § 428: Zahl der Versicherungsvertreter in der Hauptversammlung.
    @key 10008147/p428/t1 -/
def hauptversammlungZahl : Traeger → Option Nat
  | .oegk | .pva => some 42
  | .auva => some 32
  | .anderer => none

/-- § 429: Zahl der Versicherungsvertreter in jedem Landesstellenausschuss.
    @key 10008147/p429/t1 -/
def landesstellenausschussZahl : Traeger → Option Nat
  | .oegk => some 10
  | .auva | .pva => some 6
  | .anderer => none

/-- § 426 Abs 1: Dienstnehmer- und Dienstgebervertreter im Verwaltungsrat oder Landesstellenausschuss je zur Hälfte.
    @key 10008147/p426/abs1 -/
def jeGruppe (zahl : Nat) : Nat × Nat := (zahl / 2, zahl / 2)

/-- § 426 Abs 2 Z 1 und 2: stimmberechtigte Versicherungsvertreter der Hauptversammlung: 12 und 12 (davon je sechs aus dem Verwaltungsrat) und die
    Vorsitzenden der Landesstellenausschüsse samt Stellvertretern.
    @key 10008147/p426/abs2/satz1
    @key 10008147/p426/abs2/z1
    @key 10008147/p426/abs2/z2
    @key 10008147/p426/abs2/s1 -/
def hauptversammlungNachAbs2 (t : Traeger) : Option Nat := (landesstellen t).map (fun n => 12 + 12 + 2 * n)

/-- § 426 Abs 2 Z 3 und 4: je drei Senioren- und Behindertenvertreter, die in der Hauptversammlung beratend mitwirken (§ 435 Abs 4).
    @key 10008147/p426/abs2/z3
    @key 10008147/p426/abs2/z4 -/
def beratendeInHauptversammlung : Nat × Nat := (3, 3)

/-- **Die Zahl des § 428 ist die Summe nach § 426 Abs 2 Z 1 und 2:** ohne die beratenden Senioren- und Behindertenvertreter. -/
theorem asvg_vk_hauptversammlung_zahl (t : Traeger) : hauptversammlungZahl t = hauptversammlungNachAbs2 t := by cases t <;> decide

/-! ## § 431: Angelobung -/

/-- Wer angelobt werden muss. -/
inductive Angelobte where
  | obmannVorsitzOderStellvertreter
  | imVerwaltungsrat
  | inHauptversammlung
  | imLandesstellenausschuss
  deriving DecidableEq, Repr

/-- § 431 Abs 1 und 2: Wer gelobt an? Bei Bestehen eines vorläufigen Verwalters dieser.
    @key 10008147/p431/abs1
    @key 10008147/p431/abs2/satz1
    @key 10008147/p431/abs2/z1
    @key 10008147/p431/abs2/z2
    @key 10008147/p431/abs2/z3
    @key 10008147/p431/abs2/s1 -/
def angelobendeStelle (a : Angelobte) (vorlaeufigerVerwalter : Bool) : String :=
  match a with
  | .obmannVorsitzOderStellvertreter => "Aufsichtsbehörde"
  | _ =>
    if vorlaeufigerVerwalter then "vorläufiger Verwalter" else
    match a with
    | .imVerwaltungsrat => "Obmann"
    | .inHauptversammlung => "Vorsitz der Hauptversammlung"
    | _ => "Vorsitz des Landesstellenausschusses"

/-! ## Beispiele -/

theorem asvg_vk_stellen_beispiele :
    landesstellen .oegk = some 9 ∧ landesstellen .pva = some 9 ∧ landesstellen .auva = some 4 ∧ landesstellen .anderer = none ∧
    auvaLandesstelle .bgld = "Wien" ∧ auvaLandesstelle .noe = "Wien" ∧ auvaLandesstelle .wien = "Wien" ∧ auvaLandesstelle .ooe = "Linz" ∧
    auvaLandesstelle .vbg = "Salzburg" ∧ auvaLandesstelle .sbg = "Salzburg" ∧ auvaLandesstelle .tirol = "Salzburg" ∧
    auvaLandesstelle .ktn = "Graz" ∧ auvaLandesstelle .stmk = "Graz" ∧
    verwaltungsstellen false = ["Hauptstelle am Sitz", "Landesstellen"] ∧
    verwaltungsstellen true = ["Hauptstelle am Sitz", "Landesstellen", "Außenstellen"] ∧ arten.length = 3 := by decide

private def musterPerson : Person :=
  { wahlrechtAusgeschlossen := false, alterBeiBerufung := 18, imSprengel := true, zugehoerigkeit := .taetig 6,
    angehoertTraegerAlsVersicherter := true, abgeordneterOderRegierung := false, bediensteterDesTraegersOderDachverbands := false,
    geschaeftsbeziehung := false, insolvenzEroeffnet := false }

theorem asvg_vk_bestellbar_beispiele :
    bestellbar musterPerson = true ∧ bestellbar { musterPerson with alterBeiBerufung := 17 } = false ∧
    bestellbar { musterPerson with zugehoerigkeit := .taetig 5 } = false ∧ bestellbar { musterPerson with wahlrechtAusgeschlossen := true } = false ∧
    bestellbar { musterPerson with imSprengel := false } = false ∧
    bestellbar { musterPerson with imSprengel := false, zugehoerigkeit := .gebietskoerperschaft } = true ∧
    bestellbar { musterPerson with imSprengel := false, zugehoerigkeit := .interessenvertretung } = false ∧
    bestellbar { musterPerson with angehoertTraegerAlsVersicherter := false } = false ∧
    bestellbar { musterPerson with angehoertTraegerAlsVersicherter := false, zugehoerigkeit := .bevollmaechtigterDg } = false ∧
    bestellbar { musterPerson with angehoertTraegerAlsVersicherter := false, zugehoerigkeit := .interessenvertretung } = true ∧
    bestellbar { musterPerson with zugehoerigkeit := .bevollmaechtigterDg } = true ∧
    bestellbar { musterPerson with abgeordneterOderRegierung := true } = false ∧
    bestellbar { musterPerson with bediensteterDesTraegersOderDachverbands := true } = false ∧
    bestellbar { musterPerson with geschaeftsbeziehung := true } = false ∧ bestellbar { musterPerson with insolvenzEroeffnet := true } = false := by
  decide

theorem asvg_vk_stimmen_beispiele :
    stimmen false = 1 ∧ stimmen true = 2 ∧ vorsitzUebertragbar = .nein ∧ zaehlendeAnwesende 7 2 = 5 ∧
    verguetung true = ["Reise- und Aufenthaltskosten", "Funktionsgebühr"] ∧ verguetung false = ["Reise- und Aufenthaltskosten", "Sitzungsgeld"] ∧
    funktionsgebuehrImRahmen 40 100 = true ∧ funktionsgebuehrImRahmen 41 100 = false ∧
    funktionsgebuehrImRahmen 4001 10000 = false ∧ funktionaerKreis (.taetig 6) = false := by decide

theorem asvg_vk_bestellung_beispiele :
    stichtagErhebung 2030 = ⟨2028, 7, 1⟩ ∧ aufteilungGilt 3 3 = true ∧ aufteilungGilt 3 4 = false ∧
    doppelEntsendung (.verwaltungsrat .oegk) (.landesstellenausschuss .oegk) = .nein ∧
    doppelEntsendung (.landesstellenausschuss .pva) (.verwaltungsrat .pva) = .nein ∧
    doppelEntsendung (.landesstellenausschuss .pva) (.hauptversammlungWeiterer .pva) = .nein ∧
    doppelEntsendung (.hauptversammlungWeiterer .pva) (.landesstellenausschuss .pva) = .nein ∧
    doppelEntsendung (.verwaltungsrat .oegk) (.verwaltungsrat .pva) = .nein ∧
    doppelEntsendung (.verwaltungsrat .oegk) (.hauptversammlungWeiterer .oegk) = .offen ∧
    entsendefristGenuegt .ja 0 = .nein ∧ entsendefristGenuegt .ja 1 = .ja ∧ entsendefristGenuegt .offen 2 = .offen ∧
    aufsichtBestellt true false = true ∧ aufsichtBestellt true true = false ∧ aufsichtBestellt false false = false ∧
    abs7Entsendung true false [3, 9, 5] = some (17, some 1) ∧ abs7Entsendung true false [] = some (0, none) ∧
    abs7Entsendung false false [3] = none ∧ abs7Entsendung true true [3] = none ∧
    nachbestellung true "AK" = some "AK" ∧ nachbestellung false "AK" = none ∧
    neubestellungErlischt true true = true ∧ neubestellungErlischt true false = false ∧ neubestellungErlischt false true = false ∧
    ablehnungZulaessig .nein true 24 = .ja ∧ ablehnungZulaessig .nein true 23 = .nein ∧ ablehnungZulaessig .nein false 24 = .nein ∧
    ablehnungZulaessig .offen false 0 = .offen ∧
    ausuebungAb ⟨2027, 1, 5⟩ ⟨2027, 1, 10⟩ = ⟨2027, 1, 10⟩ ∧ ausuebungAb ⟨2027, 2, 5⟩ ⟨2027, 1, 10⟩ = ⟨2027, 2, 5⟩ := by decide +kernel

private def musterLage : Lage :=
  { tatsachenDieBestellungAusschliessen := false, pflichtverletzung := .nein, dienstnehmerVertreter := true, monateNichtMehrZugehoerig := 3,
    funktionaerKreis := false, wichtigerPersoenlicherGrund := .nein, enthebungBeantragt := false, nachtraeglicherAusschluss := false,
    monateSeitEntsendung := 12, informationsveranstaltungInZwoelfMonatenNachgewiesen := false }

theorem asvg_vk_enthebung_beispiele :
    enthebungPflicht musterLage = .nein ∧
    enthebungPflicht { musterLage with monateNichtMehrZugehoerig := 4 } = .ja ∧
    enthebungPflicht { musterLage with monateNichtMehrZugehoerig := 4, funktionaerKreis := true } = .nein ∧
    enthebungPflicht { musterLage with monateSeitEntsendung := 13 } = .ja ∧
    enthebungPflicht { musterLage with monateSeitEntsendung := 13, informationsveranstaltungInZwoelfMonatenNachgewiesen := true } = .nein ∧
    enthebungPflicht { musterLage with tatsachenDieBestellungAusschliessen := true } = .ja ∧
    enthebungPflicht { musterLage with nachtraeglicherAusschluss := true } = .ja ∧
    enthebungPflicht { musterLage with pflichtverletzung := .offen } = .offen ∧
    enthebungPflicht { musterLage with wichtigerPersoenlicherGrund := .ja } = .nein ∧
    enthebungPflicht { musterLage with wichtigerPersoenlicherGrund := .ja, enthebungBeantragt := true } = .ja := by decide

theorem asvg_vk_enthebung_verfahren_beispiele :
    anhoerung (.inl 1) = ["Gelegenheit zur Äußerung", "entsendende Stelle verständigen"] ∧
    anhoerung (.inl 3) = ["Gelegenheit zur Äußerung", "entsendende Stelle verständigen"] ∧
    anhoerung (.inl 4) = ["entsendende Stelle anhören"] ∧ anhoerung (.inl 6) = ["entsendende Stelle anhören"] ∧
    anhoerung (.inl 0) = [] ∧ anhoerung (.inl 7) = [] ∧ anhoerung (.inr true) = [] ∧
    anhoerung (.inr false) = ["Gelegenheit zur Äußerung", "entsendende Stelle verständigen"] ∧
    enthebendeStelle true = "Aufsichtsbehörde" ∧ enthebendeStelle false = "Obmann oder Vorsitz des Landesstellenausschusses" ∧
    antragDerStelle false (some 6) = .muss ∧ antragDerStelle true (some 7) = .kann ∧ antragDerStelle false (some 7) = .nicht ∧
    antragDerStelle true none = .kann ∧ antragDerStelle false none = .nicht ∧
    beschwerdeBis true ⟨2027, 3, 5⟩ = some ⟨2027, 3, 19⟩ ∧ beschwerdeBis true ⟨2027, 3, 6⟩ = some ⟨2027, 3, 22⟩ ∧
    beschwerdeBis false ⟨2027, 3, 5⟩ = none ∧
    erstrecktSich (.verwaltungsrat .oegk) (.landesstellenausschuss .oegk) = true ∧
    erstrecktSich (.verwaltungsrat .oegk) (.verwaltungsrat .pva) = false ∧ nachEnthebung.length = 2 ∧
    enthobenAm ⟨2027, 1, 1⟩ none ⟨2027, 1, 1⟩ = true ∧ enthobenAm ⟨2027, 1, 1⟩ none ⟨2026, 12, 31⟩ = false ∧
    enthobenAm ⟨2027, 1, 1⟩ (some ⟨2027, 2, 1⟩) ⟨2027, 1, 31⟩ = true ∧ enthobenAm ⟨2027, 1, 1⟩ (some ⟨2027, 2, 1⟩) ⟨2027, 2, 1⟩ = false := by
  decide +kernel

theorem asvg_vk_haftung_beispiele :
    haftet true true true = true ∧ haftet false true true = false ∧ haftet true false true = false ∧ haftet true true false = false ∧
    verzichtWirksam false = .nein ∧ verzichtWirksam true = .offen ∧
    aufsichtDarfGeltendMachen false false = true ∧ aufsichtDarfGeltendMachen true false = false ∧ aufsichtDarfGeltendMachen false true = false ∧
    strafeTraegtDerTraeger true ⟨2026, 1, 2⟩ = .ja ∧ strafeTraegtDerTraeger true ⟨2026, 1, 1⟩ = .offen ∧
    strafeTraegtDerTraeger false ⟨2026, 1, 2⟩ = .nein ∧
    uebertretungBeiZuverlaessigkeit true true .nein = .nein ∧ uebertretungBeiZuverlaessigkeit true false .nein = .offen ∧
    uebertretungBeiZuverlaessigkeit false true .nein = .offen := by decide +kernel

theorem asvg_vk_amtsdauer_beispiele :
    amtsdauerEndeNeu ⟨2029, 12, 31⟩ = ⟨2034, 12, 31⟩ ∧ alterFuehrtWeiter ⟨2029, 12, 31⟩ none ⟨2029, 12, 31⟩ = false ∧
    alterFuehrtWeiter ⟨2029, 12, 31⟩ none ⟨2030, 1, 1⟩ = true ∧ alterFuehrtWeiter ⟨2029, 12, 31⟩ (some ⟨2030, 3, 1⟩) ⟨2030, 2, 28⟩ = true ∧
    alterFuehrtWeiter ⟨2029, 12, 31⟩ (some ⟨2030, 3, 1⟩) ⟨2030, 3, 1⟩ = false := by decide +kernel

theorem asvg_vk_zahlen_beispiele :
    verwaltungsratZahl .oegk = some 12 ∧ verwaltungsratZahl .anderer = none ∧ hauptversammlungZahl .oegk = some 42 ∧
    hauptversammlungZahl .auva = some 32 ∧ landesstellenausschussZahl .oegk = some 10 ∧ landesstellenausschussZahl .auva = some 6 ∧
    landesstellenausschussZahl .pva = some 6 ∧ landesstellenausschussZahl .anderer = none ∧ jeGruppe 12 = (6, 6) ∧
    hauptversammlungNachAbs2 .anderer = none ∧ beratendeInHauptversammlung = (3, 3) := by decide

theorem asvg_vk_angelobung_beispiele :
    angelobendeStelle .obmannVorsitzOderStellvertreter true = "Aufsichtsbehörde" ∧
    angelobendeStelle .imVerwaltungsrat false = "Obmann" ∧ angelobendeStelle .inHauptversammlung false = "Vorsitz der Hauptversammlung" ∧
    angelobendeStelle .imLandesstellenausschuss false = "Vorsitz des Landesstellenausschusses" ∧
    angelobendeStelle .imVerwaltungsrat true = "vorläufiger Verwalter" := by decide

end AustrianLawLean.ASVG.Verwaltungskoerper420
