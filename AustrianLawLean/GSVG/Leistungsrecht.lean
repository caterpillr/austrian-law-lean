import AustrianLawLean.ASVG.Verwirkung88
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# GSVG: Anfall, Ruhen, Entziehung, Aufrechnung, Rückforderung, Tod und Versicherungsfälle (§§ 55 bis 81)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 55 (`NOR40261461`),
§ 56 (`NOR12098532`), § 57 (`NOR12098533`), § 58 (`NOR40281491`), § 59 (`NOR40125178`), § 60 (`NOR40130038`),
§ 61 (`NOR40275044`), § 61a (`NOR40275045`), § 62 (`NOR12113563`), § 63 (`NOR12098540`), § 64 (`NOR40178457`),
§ 65 (`NOR12098542`), § 66 (`NOR12098543`), § 67 (`NOR12098544`), § 68 (`NOR40216129`), § 69 (`NOR12098546`),
§ 70 (`NOR12098547`), § 71 (`NOR40049999`), § 72 (`NOR40114577`), § 73 (`NOR40216130`), § 75 (`NOR40204937`),
§ 76 (`NOR40120889`), § 77 (`NOR40114547`), § 78 (`NOR40150968`), § 79 (`NOR40178458`), § 80 (`NOR40241505`),
§ 80a (`NOR40178459`), § 81 (`NOR12098558`). Einen § 74 gibt es nicht.

**BGBl. I Nr. 147/2026** fügt dem *§ 76 Abs 1* einen Satz an (Rückforderung des Zuschusses nach *§ 102c*), in Kraft mit
1. Jänner 2027, anwendbar auf Versicherungsfälle der Mutterschaft ab 1. Mai 2027 (§ 430 GSVG).

Zitate:
* **§ 57 Abs 1 Z 1 GSVG:** „Versicherten, die den Versicherungsfall durch Selbstbeschädigung vorsätzlich herbeigeführt haben“.
* **§ 70 Abs 2 GSVG:** „binnen 42 Monaten nach Inanspruchnahme der Leistung geltend zu machen“.
* **§ 71 Abs 2 GSVG:** „nur bis zur Hälfte der zu erbringenden Geldleistung zulässig“.
* **§ 76 Abs 2 lit b GSVG:** „verjährt binnen drei Jahren nach dem Zeitpunkt, in dem dem Versicherungsträger bekannt geworden
  ist“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (VwGH, Rechtssätze): `GSVG § 71` 10 Treffer, gelesen; `§ 75` 1, `§ 76` 1, gelesen; `§ 55`, `§ 70`
je 0. Die übrigen Paragrafen, Justiz, VfGH und BVwG nicht abgefragt.

* VwGH 11. 7. 2012, 2009/08/0102 (`ECLI:AT:VWGH:2012:2009080102.X02`): »Aufrechnungsbestimmungen der Sozialversicherungsgesetze
  (hier § 71 GSVG) sind als dem (gerichtlichen) Exekutionsrecht vorrangige spezielle Normen zu betrachten«.
* VwGH 18. 12. 1986, 85/08/0164 (`ECLI:AT:VWGH:1986:1985080164.X01`): Aufrechnung ist »jedenfalls auch dann zulässig …, wenn
  die Forderung und die Gegenforderung dem Beitragsrecht angehören«.
* VwGH 21. 9. 1993, 93/08/0035 (`ECLI:AT:VWGH:1993:1993080035.X01`): Ein Streit über die Modalitäten der Auszahlung ist nicht
  mit Bescheid zu entscheiden.
* VwGH 4. 7. 1995, 94/08/0051 (`ECLI:AT:VWGH:1995:1994080051.X02`): Aus § 76 folgt kein Rückerstattungsanspruch des Versicherten
  bei rückwirkender Feststellung einer anderen Krankenversicherung.

## Spannungen

### Aufrechnung nur bei festgestellter Beitragsschuld

**Art:** Analogie
**Wortlaut:** § 71 Abs 1 Z 1 verlangt fällige Beiträge, deren Einforderung nicht verjährt ist.
**Rechtsprechung:** OGH RS0118869 (`ECLI:AT:OGH0002:2004:RS0118869`): »Über die Aufrechnung von geschuldeten Beiträgen auf die
vom Versicherungsträger zu erbringenden Leistungen kann nur dann entschieden werden, wenn die Beitragsschuld entweder
unbestritten ist oder rechtskräftig festgestellt wurde.« Als Normen nennt er § 103 ASVG und § 67 BSVG, nicht § 71 GSVG.
**Modell:** `aufrechnungsbetrag` führt das als eigene Eingabe; bei einer weder unbestrittenen noch festgestellten Schuld ist der
Betrag offen (Übertragung auf das GSVG).

**§ 71 Abs 2 und Exekutionsordnung:** Art: Konkurrenz zweier Regelungen. Wortlaut: § 71 Abs 2 begrenzt die Aufrechnung mit der
Hälfte und 90 Prozent des Richtsatzes. Rechtsprechung: 2009/08/0102 (X02) stellt § 71 über das Exekutionsrecht, eine Aufrechnung
in den pfändungsfreien Teil ist zulässig. Modell: `aufrechnungsbetrag` rechnet nur die Grenzen des § 71, nicht die der EO.

**Lesart zu § 57 Abs 4:** Kann kein Strafurteil gefällt werden, entfällt nur das Urteil, nicht die Schwelle „mehr als
einjährig“: Vorsatz, Veranlassung und die Frage, ob die Strafe ein Jahr überstiegen hätte, sind dann selbst zu beurteilen
(`ASVG.Verwirkung88.Urteil.unmoeglich`). Dass eine im Zustand der Zurechnungsunfähigkeit begangene Tat nicht verwirkt, ist zum
wortgleichen § 88 Abs 1 Z 2 ASVG entschieden (OGH RS0134528); für das GSVG ist das eine Übertragung.

**Lesart zu § 68 Abs 1 lit b:** Ob der Tag des Wegfalls zu den Tagen „bis zum Eintritt des Wegfallgrundes“ zählt, sagt der
Wortlaut nicht; die Tage sind eine Eingabe.

## Befunde

* **Leistungen der Krankenversicherung muss man binnen zwei Jahren geltend machen, Kostenersatz binnen 42 Monaten
  (`gsvg_verfall_beispiele`).**
* **Eine Pensionsrate, die man ein Jahr nicht holt, verfällt (`gsvg_verfall_beispiele`).**
* **Zurückfordern kann die Versicherung bei bewusst falschen Angaben oder wenn man den Irrtum erkennen musste, drei Jahre ab
  Kenntnis (`gsvg_rueckforderung_beispiele`).**
* **Gegenrechnen darf sie höchstens die Hälfte, und 90 Prozent des Richtsatzes müssen bleiben (`gsvg_aufrechnung_beispiele`).**

**Annahmen:** (1) Geldbeträge in Cent, Bruchteile abgerundet. (2) Fristenden an freien Tagen sind offen
(`Grundlagen.MaterielleFrist.inFristVerschiebungOffen`). (3) „länger als ein Jahr“ und „länger als einen Monat“ zählen
kalendarisch.

## Nicht modelliert

@nicht-modelliert p55/abs2/satz1: Einleitungssatz der Aufzählung
@nicht-modelliert p55/abs2/z1/satz6: Antrag für Doppelwaisen wirkt für beide Elternteile und alle Träger; Folge ist, dass kein zweiter Antrag nötig ist
@nicht-modelliert p58/abs7/satz1: Mitteilungspflicht der Vollzugsbehörde an den Dachverband, kein Anspruch
@nicht-modelliert p58/abs7/satz2: Einleitungssatz der Mitteilungspflicht
@nicht-modelliert p58/abs7/z1: Mitteilung über elektronisch überwachten Hausarrest
@nicht-modelliert p58/abs7/z2: Mitteilung über Unterbringung nach § 21 Abs 1 StGB
@nicht-modelliert p57/abs1/satz1: Anmerkung des RIS zur Aufhebung
@nicht-modelliert p57/abs3/satz2: Die Hinterbliebenenansprüche nach dem Ableben bleiben offen; hat keine eigene Rechtsfolge
@nicht-modelliert p58/abs2a/satz2: Anmerkung des RIS zur Aufhebung
@nicht-modelliert p60/abs1/z2/satz2: Teil der Anmerkung des RIS
@nicht-modelliert p67/abs4: Nach dem Anfallsalter für die Alterspension ist keine Entziehung der Erwerbsunfähigkeitspension mehr zulässig; Folge ist, dass die Pension trotz weggefallener Voraussetzungen bleibt
@nicht-modelliert p66/t1: Verweis auf die Exekutionsordnung (§§ 290a ff EO); Folge ist, dass die Pfändbarkeit dort gerechnet wird
@nicht-modelliert p71/abs3/satz2: Anmerkung des RIS zur Aufhebung
@nicht-modelliert p72/abs2/satz2: Anweisung so, dass die Leistung am Werktag vor einem freien Tag verfügbar ist; Folge ist, dass die Zahlung früher eingeht
@nicht-modelliert p72/abs2/satz3: Der Träger darf den Auszahlungstag bei barer Überweisung vorverlegen
@nicht-modelliert p72/abs2/satz4: Anmerkung des RIS zur Aufhebung
@nicht-modelliert p72/abs6: Freiwillige Vereinbarung zur Auszahlung von Länderleistungen
@nicht-modelliert p73/abs4: Zeitpunkt der Auszahlung der Sonderzahlung; keine Höhe
@nicht-modelliert p73/abs5: Bescheid nur bei Ablehnung auf Begehren; Verfahrensregel
@nicht-modelliert p76/abs4: Einbringung im Verwaltungsweg, Verfahrensregel
@nicht-modelliert p78/abs1/satz1: Aufgabenkatalog der Krankenversicherung, Einleitung
@nicht-modelliert p78/abs1/z1: Aufgabenkatalog ohne eigenen Anspruch
@nicht-modelliert p78/abs1/z2: Aufgabenkatalog ohne eigenen Anspruch
@nicht-modelliert p78/abs1/z3: Aufgabenkatalog ohne eigenen Anspruch
@nicht-modelliert p78/abs1/z4: Aufgabenkatalog ohne eigenen Anspruch
@nicht-modelliert p78/abs1/z5: Aufgabenkatalog ohne eigenen Anspruch
@nicht-modelliert p78/abs2/satz1: Ermächtigung zu Maßnahmen nach §§ 100 und 101
@nicht-modelliert p78/abs2/z1: Ermächtigung ohne Rechtsanspruch
@nicht-modelliert p78/abs2/z2: Ermächtigung ohne Rechtsanspruch
@nicht-modelliert p78/abs2/s1: Schlussteil der Ermächtigung
@nicht-modelliert p78/abs3: Verwendung von Mitteln für gemeinnützige Einrichtungen und Vertragsärzte
@nicht-modelliert p78/abs4: Verwendung von Mitteln für Forschung
@nicht-modelliert p79/abs1/satz1: Einleitung des Leistungskatalogs; die Ansprüche stehen in §§ 88 bis 104a
@nicht-modelliert p79/abs1/z1: Verweis auf §§ 88 und 89
@nicht-modelliert p79/abs1/z2: Verweis auf §§ 90 bis 99
@nicht-modelliert p79/abs1/z3: Verweis auf § 104a
@nicht-modelliert p79/abs1/z3a: Verweis auf §§ 102 und 102a
@nicht-modelliert p79/abs1/z4: Verweis auf §§ 94 und 94a
@nicht-modelliert p79/abs1/s1: Reise- und Transportkosten, gerechnet in GSVG.KvGeld zu § 103
@nicht-modelliert p79/abs2: Verweis auf §§ 105 bis 107 bei Zusatzversicherung
@nicht-modelliert p79/abs3: Die Krankenversicherung leistet auch bei Folgen eines Arbeitsunfalls oder einer Berufskrankheit; Folge ist, dass die Ursache den Anspruch nicht ausschließt
@nicht-modelliert p80/z3/satz2: Bei Gefährdung laut Zeugnis gilt der Fall für den bezeugten Zeitraum als eingetreten; der Zeitraum ist eine Eingabe
@nicht-modelliert p81/abs2/satz1: Begriff der Pflichtleistung (Rechtsanspruch); ohne eigene Rechtsfolge
@nicht-modelliert p81/abs3/satz1: Begriff der freiwilligen Leistung (kein Rechtsanspruch); ohne eigene Rechtsfolge
@nicht-modelliert p80/t1/satz1: Einleitungssatz
@nicht-modelliert p80/z1: Begriff der Krankheit, medizinische Wertung; der Zeitpunkt ist eine Eingabe
@nicht-modelliert p80/z2: Beginn der Arbeitsunfähigkeit, Eingabe
@nicht-modelliert p80a/abs1/satz2: Zeitpunkt der ersten ärztlichen Maßnahme, Eingabe
@nicht-modelliert p80a/abs1/satz3: Nachkontrolle nach dem OTPG gehört zum Versicherungsfall; Folge ist Leistung auch für sie
@nicht-modelliert p80a/abs2: Sachleistungen an ausländische Spender ohne Erstattung; Folge ist, dass der Träger der Empfängerin zahlt
@nicht-modelliert p81/abs1/satz1: Einleitung der Aufzählung
@nicht-modelliert p81/abs1/z1: Art der Leistung
@nicht-modelliert p81/abs1/z2: Art der Leistung
@nicht-modelliert p81/abs2/satz2: Die Satzung kann eine Bewilligungspflicht bestimmen; welche Leistungen, steht in der Satzung und ist nicht gelesen

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Siehe Bericht.
-/

-- Modultabelle: §§ 55 bis 81 GSVG, VwGH 2009/08/0102, 85/08/0164, 93/08/0035, 94/08/0051 | `gsvg_verfall_beispiele`, `gsvg_rueckforderung_beispiele`, `gsvg_aufrechnung_beispiele`, `gsvg_anfall_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.Leistungsrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

private def alle (ws : List Wertung) : Wertung := ws.foldl und ja
private def spaeter (a b : Datum) : Datum := if a.lt b then b else a

/-! ## § 55: Anfall -/

/-- § 55 Abs 1: Leistungen fallen mit dem Entstehen des Anspruchs an, wenn nichts anderes bestimmt ist.
    @key p55/abs1 -/
def anfallAllgemein (entstanden : Datum) (andere : Option Datum) : Datum := andere.getD entstanden

/-- § 55 Abs 2 Z 1: Hinterbliebenenpensionen fallen am Tag nach dem Versicherungsfall an, wenn der Antrag rechtzeitig ist
    (sechs Monate, bei Minderjährigen oder eingeschränkt Geschäftsfähigen sechs Monate nach Volljährigkeit oder Wiedererlangen,
    Waisen plus Dauer des Vaterschaftsverfahrens, bei nachträglich festgestelltem Tod ab der Feststellung), sonst am Tag des
    Antrags. `volljaehrigAb` ist der Tag, an dem die Person volljährig oder wieder geschäftsfähig wurde, falls sie es bei
    Ablauf der sechs Monate nicht war; `verfahrenTage` die Dauer des Vaterschaftsverfahrens. `none`, wenn die Frist wegen eines
    freien Tages offen ist.
    @key p55/abs2/z1/satz1
    @key p55/abs2/z1/satz2
    @key p55/abs2/z1/satz3
    @key p55/abs2/z1/satz4
    @key p55/abs2/z1/satz5 -/
def anfallHinterbliebene (versicherungsfall antrag : Datum) (volljaehrigAb todFestgestellt : Option Datum) (verfahrenTage : Nat) :
    Option Datum :=
  let beginn := todFestgestellt.getD versicherungsfall
  let ende := match volljaehrigAb with
    | some v => if (beginn.plusMonate 6).lt v then v.plusMonate 6 else beginn.plusMonate 6
    | none => beginn.plusMonate 6
  match inFristVerschiebungOffen (argKalender .offen) (ende.plusTage verfahrenTage) antrag with
  | .ja => some versicherungsfall.folgetag
  | .nein => some antrag
  | .offen => none

/-- Der Monatserste nach `d` oder `d` selbst, wenn es ein Monatserster ist. -/
def monatsersterAb (d : Datum) : Datum :=
  if d.tag = 1 then d else (⟨d.jahr, d.monat, 1⟩ : Datum).plusMonate 1

/-- § 55 Abs 2 Z 2 Satz 1 und 2: Übrige Pensionen fallen am Erfüllungstag an (Monatserster), sonst am folgenden Monatsersten,
    wenn der Antrag binnen eines Monats nach Erfüllung gestellt wird; danach mit dem Stichtag.
    @key p55/abs2/z2/satz1
    @key p55/abs2/z2/satz2 -/
def anfallPension (erfuellt antrag stichtag : Datum) : Option Datum :=
  match inFristVerschiebungOffen (argKalender .offen) (erfuellt.plusMonate 1) antrag with
  | .ja => some (monatsersterAb erfuellt)
  | .nein => some stichtag
  | .offen => none

/-- § 55 Abs 2 Z 2 Satz 3 und Schlussteil: Für die Erwerbsunfähigkeitspension muss die die Pflichtversicherung begründende
    Tätigkeit aufgegeben werden (bei § 133 Abs 1 jede, bei Abs 2 und 3 die maßgebliche), außer Pflegegeld ab Stufe 3; wird eine
    zumutbare Rehabilitation gewährt, fällt die Pension erst an, wenn sie die Wiedereingliederung nicht bewirken kann.
    @key p55/abs2/z2/satz3
    @key p55/abs2/z2/lita
    @key p55/abs2/z2/litb
    @key p55/abs2/z2/s1/satz1
    @key p55/abs2/z2/s1/satz2 -/
def erwerbsunfaehigkeitFaelltAn (aufgegeben pflegegeldAbStufe3 rehaZumutbarGewaehrt rehaGescheitert : Wertung) : Wertung :=
  und (oder aufgegeben pflegegeldAbStufe3) (oder (nicht rehaZumutbarGewaehrt) rehaGescheitert)

/-- § 55 Abs 4: Entfällt die Wartezeit nach § 120 Abs 2 lit c, fällt die Leistung frühestens mit der Entlassung aus dem Präsenz-
    oder Ausbildungsdienst an.
    @key p55/abs4 -/
def anfallNachWehrdienst (wartezeitEntfaellt : Bool) (regulaer entlassung : Datum) : Datum :=
  if wartezeitEntfaellt then spaeter regulaer entlassung else regulaer

/-- § 55 Abs 5: Bei Entziehung des Rehabilitationsgeldes (§ 99 Abs 3 Z 1 lit b sublit dd ASVG) fällt die Leistung ohne Antrag
    mit dem Stichtag an, dem Tag nach der Wirksamkeit der Entziehung; die Wartezeit gilt als erfüllt; die Aufgabe der Tätigkeit
    ist wie in Abs 2 Z 2 zu verlangen.
    @key p55/abs5 -/
def anfallNachEntziehung (entziehungWirksam : Datum) (aufgegeben pflegegeldAbStufe3 rehaZumutbar rehaGescheitert : Wertung) :
    Option Datum :=
  match erwerbsunfaehigkeitFaelltAn aufgegeben pflegegeldAbStufe3 rehaZumutbar rehaGescheitert with
  | .ja => some entziehungWirksam.folgetag
  | _ => none

theorem gsvg_anfall_beispiele :
    anfallAllgemein ⟨2026, 3, 1⟩ none = ⟨2026, 3, 1⟩ ∧ anfallAllgemein ⟨2026, 3, 1⟩ (some ⟨2026, 4, 1⟩) = ⟨2026, 4, 1⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ none none 0 = some ⟨2026, 1, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ none none 0 = some ⟨2026, 7, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2027, 9, 1⟩ (some ⟨2027, 3, 1⟩) none 0 = some ⟨2026, 1, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2027, 9, 2⟩ (some ⟨2027, 3, 1⟩) none 0 = some ⟨2027, 9, 2⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 8, 4⟩ none none 20 = some ⟨2026, 1, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 9, 1⟩ none (some ⟨2026, 3, 1⟩) 0 = some ⟨2026, 1, 16⟩ ∧
    monatsersterAb ⟨2026, 3, 1⟩ = ⟨2026, 3, 1⟩ ∧ monatsersterAb ⟨2026, 12, 15⟩ = ⟨2027, 1, 1⟩ ∧
    anfallPension ⟨2026, 3, 16⟩ ⟨2026, 4, 16⟩ ⟨2026, 5, 1⟩ = some ⟨2026, 4, 1⟩ ∧
    anfallPension ⟨2026, 3, 16⟩ ⟨2026, 4, 17⟩ ⟨2026, 5, 1⟩ = some ⟨2026, 5, 1⟩ ∧
    erwerbsunfaehigkeitFaelltAn ja nein nein nein = ja ∧ erwerbsunfaehigkeitFaelltAn nein nein nein nein = nein ∧
    erwerbsunfaehigkeitFaelltAn nein ja nein nein = ja ∧ erwerbsunfaehigkeitFaelltAn ja nein ja nein = nein ∧
    erwerbsunfaehigkeitFaelltAn ja nein ja ja = ja ∧
    anfallNachWehrdienst true ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 6, 1⟩ ∧
    anfallNachWehrdienst true ⟨2026, 7, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 7, 1⟩ ∧
    anfallNachWehrdienst false ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 1, 1⟩ ∧
    anfallNachEntziehung ⟨2026, 6, 30⟩ ja nein nein nein = some ⟨2026, 7, 1⟩ ∧
    anfallNachEntziehung ⟨2026, 6, 30⟩ nein nein nein nein = none := by decide +kernel

/-- Grenzen der verlängerten Antragsfrist und der zumutbaren Rehabilitation. -/
theorem anfall_grenzen :
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ (some ⟨2026, 7, 1⟩) none 0 = some ⟨2026, 1, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ (some ⟨2026, 7, 1⟩) none 0 = some ⟨2026, 7, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ (some ⟨2026, 7, 15⟩) none 0 = some ⟨2026, 7, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 1, 15⟩ ⟨2027, 2, 1⟩ (some ⟨2026, 8, 1⟩) none 0 = some ⟨2026, 1, 16⟩ ∧
    anfallNachEntziehung ⟨2026, 6, 30⟩ ja nein ja nein = none ∧
    anfallNachEntziehung ⟨2026, 6, 30⟩ ja nein ja ja = some ⟨2026, 7, 1⟩ := by decide +kernel

/-! ## § 56: Verschollenheit -/

/-- § 56 Abs 1: Verschollen ist, wessen Aufenthalt länger als ein Jahr unbekannt ist, ohne Nachricht, wenn ernstliche Zweifel am
    Fortleben bestehen; nicht, wenn der Tod nicht zweifelhaft ist. Verschollene sind wie Tote zu behandeln.
    @key p56/abs1/satz1
    @key p56/abs1/satz2
    @key p56/abs1/satz3 -/
def verschollen (letzteNachricht tag : Datum) (ernstlicheZweifel todUnzweifelhaft : Wertung) : Wertung :=
  alle [ofBool (decide ((letzteNachricht.plusJahre 1).lt tag)), ernstlicheZweifel, nicht todUnzweifelhaft]

/-- § 56 Abs 2 und 3: Als Todestag gilt der wahrscheinlich nicht überlebte Tag, spätestens der erste Tag nach dem Jahr ohne
    Nachricht; ein früher gerichtlich festgestellter Zeitpunkt geht vor.
    @key p56/abs2
    @key p56/abs3 -/
def todestag (letzteNachricht wahrscheinlich : Datum) (gerichtlich : Option Datum) : Datum :=
  let spaetestens := (letzteNachricht.plusJahre 1).folgetag
  let angenommen := if wahrscheinlich.lt spaetestens then wahrscheinlich else spaetestens
  match gerichtlich with
  | some g => if g.lt angenommen then g else angenommen
  | none => angenommen

theorem verschollen_beispiele :
    verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ ja nein = ja ∧ verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩ ja nein = nein ∧
    verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ nein nein = nein ∧ verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ ja ja = nein ∧
    verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ offen nein = offen ∧
    todestag ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ none = ⟨2025, 8, 1⟩ ∧ todestag ⟨2025, 6, 1⟩ ⟨2027, 1, 1⟩ none = ⟨2026, 6, 2⟩ ∧
    todestag ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ (some ⟨2025, 7, 1⟩) = ⟨2025, 7, 1⟩ ∧
    todestag ⟨2025, 6, 1⟩ ⟨2025, 8, 1⟩ (some ⟨2025, 9, 1⟩) = ⟨2025, 8, 1⟩ := by decide +kernel

/-! ## § 57: Verwirkung -/

/-- § 57 Abs 1 und 4: Kein Anspruch auf die Geldleistungen nach § 85 Abs 2 lit a und aus der Pensionsversicherung für diesen
    Versicherungsfall bei vorsätzlicher Selbstbeschädigung (nur Versicherte) oder wenn eine vorsätzliche gerichtlich strafbare
    Handlung den Versicherungsfall veranlasst hat und zu mehr als einem Jahr Freiheitsstrafe rechtskräftig verurteilt wurde. Ist
    kein Urteil möglich (Tod, Abwesenheit, anderer Grund in der Person), entfällt nur das Urteil: `.unmoeglich` sagt, ob die
    Strafe ein Jahr überstiegen hätte. Zurechnungsunfähigkeit schließt die Verwirkung aus (Übertragung von RS0134528).
    @key p57/abs1/satz1
    @key p57/abs1/z1
    @key p57/abs1/z2
    @key p57/abs4 -/
def verwirkt (versicherter selbstbeschaedigungVorsaetzlich vorsatzTat veranlasst zurechnungsunfaehig : Wertung)
    (urteil : ASVG.Verwirkung88.Urteil) : Wertung :=
  oder (und versicherter selbstbeschaedigungVorsaetzlich)
    (ASVG.Verwirkung88.straftatVerwirkt vorsatzTat veranlasst zurechnungsunfaehig urteil)

/-- § 57 Abs 3 Satz 1: Trotz Verwirkung bekommen bedürftige, im Inland wohnende Angehörige, deren Unterhalt vorwiegend vom
    Versicherten bestritten wurde und deren Beteiligung nicht festgestellt ist, die Hinterbliebenenpensionen, wenn auch die
    übrigen Voraussetzungen vorliegen.
    @key p57/abs3/satz1 -/
def hinterbliebenenPensionTrotzVerwirkung (inland beduerftig vorwiegendVomVersicherten beteiligungFestgestellt
    uebrigeVoraussetzungen : Wertung) : Wertung :=
  alle [inland, beduerftig, vorwiegendVomVersicherten, nicht beteiligungFestgestellt, uebrigeVoraussetzungen]

theorem verwirkung_beispiele :
    verwirkt ja ja nein nein nein .keines = ja ∧ verwirkt nein ja nein nein nein .keines = nein ∧
    verwirkt ja nein nein nein nein .keines = nein ∧
    verwirkt nein nein ja ja nein (.rechtskraeftig 13) = ja ∧ verwirkt nein nein ja ja nein (.rechtskraeftig 12) = nein ∧
    verwirkt nein nein nein ja nein (.rechtskraeftig 13) = nein ∧ verwirkt nein nein ja nein nein (.rechtskraeftig 13) = nein ∧
    verwirkt nein nein ja ja ja (.rechtskraeftig 13) = nein ∧ verwirkt nein nein ja ja offen (.rechtskraeftig 13) = offen ∧
    verwirkt nein nein ja ja nein (.unmoeglich ja) = ja ∧ verwirkt nein nein ja ja nein (.unmoeglich nein) = nein ∧
    verwirkt nein nein ja ja nein (.unmoeglich offen) = offen ∧ verwirkt nein nein ja ja nein .keines = nein ∧
    hinterbliebenenPensionTrotzVerwirkung ja ja ja nein ja = ja ∧
    hinterbliebenenPensionTrotzVerwirkung ja ja ja ja ja = nein ∧ hinterbliebenenPensionTrotzVerwirkung nein ja ja nein ja = nein ∧
    hinterbliebenenPensionTrotzVerwirkung ja ja offen nein ja = offen := by decide

/-! ## § 58 und § 59: Ruhen bei Haft, Ausland und Präsenzdienst -/

/-- Versicherungszweig. -/
inductive Zweig where
  | kranken
  | pension
  deriving DecidableEq, Repr

/-- Art der Anhaltung. -/
inductive Haft where
  /-- Freiheitsstrafe oder Unterbringung nach §§ 21 Abs 2, 22 oder 23 StGB. -/
  | strafhaft
  | untersuchungshaft
  deriving DecidableEq, Repr

/-- § 58 Abs 1, 2 und 2a: Ruht der Anspruch? Strafhaft oder Unterbringung: beide Zweige, Untersuchungshaft: nur
    Krankenversicherung; Pensionen nicht bei einer Dauer bis zu einem Monat; nicht beim elektronisch überwachten Hausarrest
    oder Hausarrest nach § 173a StPO.
    @key p58/abs1/satz1
    @key p58/abs1/z1
    @key p58/abs1/z2/satz1
    @key p58/abs1/z2/satz2
    @key p58/abs2
    @key p58/abs2a/satz1 -/
def ruhtBeiHaft (zweig : Zweig) (art : Haft) (beginn ende : Datum) (hausarrest : Bool) : Bool :=
  !hausarrest && match zweig, art with
    | .kranken, _ => true
    | .pension, .strafhaft => decide ((beginn.plusMonate 1).lt ende)
    | .pension, .untersuchungshaft => false

/-- § 58 Abs 4 und 6: Ruht der Anspruch des Versicherten, bleiben die Leistungen für inländische mitversicherte Familienangehörige
    und Angehörige, außer deren Beteiligung an der Straftat ist rechtskräftig festgestellt.
    @key p58/abs4
    @key p58/abs6/satz1
    @key p58/abs6/satz2 -/
def angehoerigenLeistungTrotzRuhen (inland beteiligungFestgestellt : Wertung) : Wertung :=
  und inland (nicht beteiligungFestgestellt)

/-- § 58 Abs 5 Satz 1 und 2: Ruht die Pension, gebührt den inländischen Angehörigen, die Anspruch auf Hinterbliebenenpension
    hätten, eine Pension in der halben Höhe ohne Kinderzuschüsse, dazu die Kinderzuschüsse voll. `pensionOhneKinderzuschuss` ist
    die ruhende Pension ohne Kinderzuschüsse.
    @key p58/abs5/satz1
    @key p58/abs5/satz2 -/
def angehoerigenPension (pensionOhneKinderzuschuss kinderzuschuss : Nat) : Nat := pensionOhneKinderzuschuss / 2 + kinderzuschuss

/-- § 58 Abs 5 Satz 3: Ehegatte und eingetragener Partner gehen den Kindern vor.
    @key p58/abs5/satz3 -/
def angehoerigenEmpfaenger (ehegatteOderPartner kinder : Bool) : Option Bool :=
  if ehegatteOderPartner then some true else if kinder then some false else none

/-- § 59: Während Präsenz- oder Ausbildungsdienst ruht die Krankenversicherung für die eigene Person, nicht für nach § 8 Abs 1
    Z 1 lit e ASVG Teilversicherte.
    @key p59/t1/satz1
    @key p59/t1/satz2 -/
def ruhtImDienst (praesenzOderAusbildungsdienst eigenePerson teilversichert : Bool) : Bool :=
  praesenzOderAusbildungsdienst && eigenePerson && !teilversichert

theorem gsvg_ruhen_beispiele :
    ruhtBeiHaft .pension .strafhaft ⟨2026, 1, 10⟩ ⟨2026, 2, 10⟩ false = false ∧
    ruhtBeiHaft .pension .strafhaft ⟨2026, 1, 10⟩ ⟨2026, 2, 11⟩ false = true ∧
    ruhtBeiHaft .pension .untersuchungshaft ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ false = false ∧
    ruhtBeiHaft .kranken .untersuchungshaft ⟨2026, 1, 10⟩ ⟨2026, 1, 11⟩ false = true ∧
    ruhtBeiHaft .kranken .strafhaft ⟨2026, 1, 10⟩ ⟨2026, 9, 1⟩ true = false ∧
    angehoerigenLeistungTrotzRuhen ja nein = ja ∧ angehoerigenLeistungTrotzRuhen ja ja = nein ∧
    angehoerigenLeistungTrotzRuhen nein nein = nein ∧ angehoerigenPension 100000 8000 = 58000 ∧
    angehoerigenEmpfaenger true true = some true ∧ angehoerigenEmpfaenger false true = some false ∧
    angehoerigenEmpfaenger false false = none ∧ ruhtImDienst true true false = true ∧ ruhtImDienst true true true = false ∧
    ruhtImDienst true false false = false ∧ ruhtImDienst false true false = false := by decide +kernel

/-! ## §§ 60 bis 64: Erwerbseinkommen, Zusammentreffen, Wirksamkeit -/

/-- § 60 Abs 1: Monatliches Erwerbseinkommen: bei Unselbständigen das Entgelt, bei Selbständigen der auf den Kalendermonat
    entfallende Teil der nachgewiesenen Jahreseinkünfte.
    @key p60/abs1/satz1
    @key p60/abs1/z1
    @key p60/abs1/z2/satz1 -/
def erwerbseinkommen (selbstaendig : Bool) (entgelt jahreseinkuenfte monate : Nat) : Nat :=
  if selbstaendig then jahreseinkuenfte / monate else entgelt

/-- § 60 Abs 1a: Bezüge öffentlicher Funktionäre zählen nur, wenn sie 49 Prozent des Ausgangsbetrags übersteigen.
    @key p60/abs1a/satz1
    @key p60/abs1a/z1
    @key p60/abs1a/z2
    @key p60/abs1a/z3
    @key p60/abs1a/z4 -/
def funktionaersbezugZaehlt (bezug ausgangsbetrag : Nat) : Bool := decide (ausgangsbetrag * 49 < bezug * 100)

/-- § 60 Abs 2: Bei § 132 Abs 5 bis 7 gilt Krankengeld im Anschluss an Entgelt in Höhe des früheren Entgelts als Einkommen;
    Sonderzahlungen zählen nicht.
    @key p60/abs2 -/
def einkommenNebenPension (monatsbezug frueheresEntgelt : Nat) (krankengeldImAnschluss : Bool) : Nat :=
  if krankengeldImAnschluss then frueheresEntgelt else monatsbezug

/-- § 61 Abs 1: Bei unterschiedlich hohem Erwerbseinkommen in Monaten mit Anteilspension ist die Höhe neu zu ermitteln; gerechnet
    wird mit dem Durchschnitt dieser Monate.
    @key p61/abs1/satz1
    @key p61/abs1/satz2 -/
def durchschnittsEinkommen (monate : List Nat) : Option Nat :=
  if monate.length = 0 then none else some (monate.sum / monate.length)

/-- § 61 Abs 2: Ist die neue Anteilspension höher als die gezahlte, ist der Unterschied zu erstatten, sonst aufzurechnen
    (Vorzeichen: positiv = Nachzahlung, negativ = Aufrechnung).
    @key p61/abs2 -/
def jahresausgleich (neu ausgezahlt : Nat) : Int := (neu : Int) - (ausgezahlt : Int)

/-- § 61a Satz 1 und § 62 Abs 1 und 2: Treffen eine eigene Pension (nicht Anteils- oder Alterspension) und Krankengeld zusammen,
    ruht die Pension in Höhe des Krankengelds: ohne Höherversicherung und Kinderzuschüsse, Krankengeld nur, soweit es eine nach
    § 90a ASVG ruhende Unfallrente übersteigt.
    @key p61a/t1/satz1
    @key p62/abs1
    @key p62/abs2/satz1
    @key p62/abs2/satz2 -/
def ruhtWegenKrankengeld (anteilsOderAlterspension : Bool) (pension hoeherversicherung kinderzuschuss krankengeld
    ruhendeUnfallrente : Nat) : Nat :=
  if anteilsOderAlterspension then 0
  else Nat.min (pension - hoeherversicherung - kinderzuschuss) (krankengeld - ruhendeUnfallrente)

/-- § 61a Satz 2: Bei verwirktem oder versagtem Krankengeld gilt das Ruhen nur, wenn die Pension während dieser Zeit anfällt
    oder wieder auflebt; dann wie bei bezogenem Krankengeld. Eine schon laufende Pension ruht deswegen nicht.
    @key p61a/t1/satz2 -/
def krankengeldGiltAlsBezogen (bezogen verwirktOderVersagt faelltDabeiAnOderLebtAuf : Bool) : Bool :=
  bezogen || (verwirktOderVersagt && faelltDabeiAnOderLebtAuf)

/-- § 63: Das Ruhen wirkt ab dem Tag des Ruhensgrunds; mit dem Tag des Wegfalls ist die Pension wieder zu gewähren.
    @key p63/t1/satz1
    @key p63/t1/satz2 -/
def ruhtAm (eintritt : Datum) (wegfall : Option Datum) (tag : Datum) : Bool :=
  decide (eintritt.le tag) && (match wegfall with | some w => decide (tag.lt w) | none => true)

/-- § 64 Abs 1: Eine Erhöhung gebührt ab der Anmeldung; Waisenpensionen und Kinderzuschüsse über 18 samt Erhöhungen rückwirkend,
    längstens drei Monate vor der Anmeldung.
    @key p64/abs1/satz1
    @key p64/abs1/satz2 -/
def erhoehungAb (waiseOderKinderzuschuss : Bool) (voraussetzungenSeit anmeldung : Datum) : Datum :=
  if waiseOderKinderzuschuss then
    let m := anmeldung.jahr * 12 + (anmeldung.monat - 1) - 3
    let grenze : Datum := ⟨m / 12, m % 12 + 1, Nat.min anmeldung.tag (Datum.tageImMonat (m / 12) (m % 12 + 1))⟩
    spaeter voraussetzungenSeit grenze
  else anmeldung

/-- § 64 Abs 2: Herabsetzung wegen Besserung wirkt mit Ablauf des Monats nach Zustellung des Bescheids, sonst mit Ende des Monats
    des Herabsetzungsgrunds. Ergebnis: letzter Tag der alten Höhe.
    @key p64/abs2 -/
def herabsetzungBis (wegenBesserung : Bool) (zustellung grund : Datum) : Datum :=
  let d := if wegenBesserung then (⟨zustellung.jahr, zustellung.monat, 1⟩ : Datum).plusMonate 1
    else (⟨grund.jahr, grund.monat, 1⟩ : Datum)
  ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

theorem gsvg_zusammentreffen_beispiele :
    erwerbseinkommen false 200000 0 12 = 200000 ∧ erwerbseinkommen true 0 2400000 12 = 200000 ∧
    funktionaersbezugZaehlt 4901 10000 = true ∧ funktionaersbezugZaehlt 4900 10000 = false ∧
    einkommenNebenPension 100 900 true = 900 ∧ einkommenNebenPension 100 900 false = 100 ∧
    durchschnittsEinkommen [100, 200, 300] = some 200 ∧ durchschnittsEinkommen [] = none ∧
    jahresausgleich 500 300 = 200 ∧ jahresausgleich 300 500 = -200 ∧
    ruhtWegenKrankengeld true 100 0 0 50 0 = 0 ∧ ruhtWegenKrankengeld false 1000 100 200 900 0 = 700 ∧
    ruhtWegenKrankengeld false 1000 100 200 500 0 = 500 ∧ ruhtWegenKrankengeld false 1000 0 0 500 200 = 300 ∧
    ruhtWegenKrankengeld false 1000 0 0 100 200 = 0 ∧ krankengeldGiltAlsBezogen false true true = true ∧
    krankengeldGiltAlsBezogen false true false = false ∧ krankengeldGiltAlsBezogen false false true = false ∧
    krankengeldGiltAlsBezogen true false false = true ∧
    ruhtAm ⟨2026, 3, 5⟩ (some ⟨2026, 4, 5⟩) ⟨2026, 3, 5⟩ = true ∧ ruhtAm ⟨2026, 3, 5⟩ (some ⟨2026, 4, 5⟩) ⟨2026, 4, 5⟩ = false ∧
    ruhtAm ⟨2026, 3, 5⟩ (some ⟨2026, 4, 5⟩) ⟨2026, 3, 4⟩ = false ∧ ruhtAm ⟨2026, 3, 5⟩ none ⟨2030, 1, 1⟩ = true ∧
    erhoehungAb false ⟨2026, 1, 1⟩ ⟨2026, 8, 1⟩ = ⟨2026, 8, 1⟩ ∧ erhoehungAb true ⟨2026, 1, 1⟩ ⟨2026, 8, 1⟩ = ⟨2026, 5, 1⟩ ∧
    erhoehungAb true ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ = ⟨2026, 7, 1⟩ ∧
    herabsetzungBis true ⟨2026, 1, 10⟩ ⟨2026, 1, 1⟩ = ⟨2026, 2, 28⟩ ∧ herabsetzungBis false ⟨2026, 1, 10⟩ ⟨2026, 4, 3⟩ = ⟨2026, 4, 30⟩ := by
  decide +kernel

/-- Die drei Monate rückwirkend, auch im Schaltjahr und über den Jahreswechsel. -/
theorem gsvg_erhoehung_grenzen :
    erhoehungAb true ⟨2000, 1, 1⟩ ⟨2032, 5, 31⟩ = ⟨2032, 2, 29⟩ ∧ erhoehungAb true ⟨2000, 1, 1⟩ ⟨2036, 5, 31⟩ = ⟨2036, 2, 29⟩ ∧
    erhoehungAb true ⟨2000, 1, 1⟩ ⟨2027, 1, 15⟩ = ⟨2026, 10, 15⟩ ∧ erhoehungAb true ⟨2000, 1, 1⟩ ⟨2026, 8, 31⟩ = ⟨2026, 5, 31⟩ ∧ erhoehungAb true ⟨2000, 1, 1⟩ ⟨2026, 5, 31⟩ = ⟨2026, 2, 28⟩ ∧ erhoehungAb true ⟨2000, 1, 1⟩ ⟨2026, 3, 31⟩ = ⟨2025, 12, 31⟩ := by
  decide +kernel

/-! ## §§ 65, 67 und 68: Übertragung, Entziehung, Erlöschen -/

/-- § 65: Geldleistungsansprüche kann man übertragen oder verpfänden zur Deckung von Vorschüssen oder gesetzlichem Unterhalt
    (Unterhalt in den Grenzen des § 291b EO, hier nicht gerechnet). Sonst kann man sie mit Zustimmung des Trägers, der sie nur im
    Interesse des Berechtigten oder seiner nahen Angehörigen geben darf, nur übertragen, nicht verpfänden. Andere Ansprüche und
    Anwartschaften gar nicht.
    @key p65/abs1/satz1
    @key p65/abs1/z1
    @key p65/abs1/z2
    @key p65/abs2
    @key p65/abs3 -/
def uebertragbar (geldleistung deckungVorschussOderUnterhalt zustimmung imInteresse : Wertung) (verpfaendung : Bool) : Wertung :=
  und geldleistung (oder deckungVorschussOderUnterhalt (und (ofBool (!verpfaendung)) (und zustimmung imInteresse)))

/-- § 67 Abs 1 und 2: Eine laufende Leistung ist zu entziehen, wenn die Voraussetzungen fehlen und sie nicht ohnehin erlischt
    (§ 68); auf Zeit kann sie entzogen werden, wenn sich der Berechtigte nach Hinweis einer Nachuntersuchung entzieht.
    @key p67/abs1
    @key p67/abs2 -/
def entziehen (voraussetzungenWeg erlischtOhnehin : Bool) : Bool := voraussetzungenWeg && !erlischtOhnehin

/-- § 67 Abs 2: Entziehung auf Zeit (Ermessen: `.offen`), sonst nicht.
    @key p67/abs2 -/
def entziehungAufZeit (entzogenNachHinweis : Wertung) : Wertung := und entzogenNachHinweis offen

/-- § 67 Abs 3: Wirksamkeit der Entziehung: bei Besserung mit Ablauf des Monats nach Zustellung, sonst mit Ende des Monats des
    Grundes (wie § 64 Abs 2).
    @key p67/abs3/satz1
    @key p67/abs3/z1
    @key p67/abs3/z2 -/
def entziehungBis (wegenBesserung : Bool) (zustellung grund : Datum) : Datum := herabsetzungBis wegenBesserung zustellung grund

/-- § 68 Abs 1 lit a und b: Verhältnismäßiger Anteil im Monat des Wegfalls bei einheitlich 30 Tagen; `tage` sind die Tage bis
    zum Eintritt des Wegfallgrundes.
    @key p68/abs1/satz1
    @key p68/abs1/lita
    @key p68/abs1/litb -/
def anteilImWegfallmonat (betrag tage : Nat) : Nat := betrag * Nat.min tage 30 / 30

/-- § 68 Abs 1 lit c: In den Fällen des § 174 gebührt die Pension noch für den Monat, der dem Einlangen des Antrags folgt.
    Ergebnis: letzter Tag.
    @key p68/abs1/litc -/
def pensionBisNachAntrag (einlangen : Datum) : Datum :=
  let d := (⟨einlangen.jahr, einlangen.monat, 1⟩ : Datum).plusMonate 1
  ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- § 68 Abs 2: Mit dem Anfall einer anderen eigenen Pension erlischt der alte Anspruch; danach Gezahltes wird vom neuen Anspruch
    einbehalten. Ergebnis: auszuzahlender Rest des neuen Betrags für denselben Zeitraum.
    @key p68/abs2/satz1
    @key p68/abs2/satz2 -/
def neuerBetragNachEinbehalt (neu alteNachErloeschen : Nat) : Nat := neu - alteNachErloeschen

/-- § 69: Rückwirkend herzustellen ist der gesetzliche Zustand, wenn eine Geldleistung bescheidmäßig wegen wesentlichen Irrtums
    über den Sachverhalt oder offenkundigen Versehens zu Unrecht abgelehnt, entzogen, eingestellt, zu niedrig bemessen oder zum
    Ruhen gebracht wurde.
    @key p69/t1 -/
def herstellen (geldleistungBescheid irrtumOderVersehen zumNachteil : Wertung) : Wertung :=
  alle [geldleistungBescheid, irrtumOderVersehen, zumNachteil]

theorem gsvg_entziehung_beispiele :
    uebertragbar ja ja nein nein false = ja ∧ uebertragbar ja ja nein nein true = ja ∧ uebertragbar ja nein ja ja false = ja ∧
    uebertragbar ja nein ja ja true = nein ∧ uebertragbar ja nein ja nein false = nein ∧ uebertragbar ja nein nein ja false = nein ∧
    uebertragbar nein ja ja ja false = nein ∧ entziehen true false = true ∧ entziehen true true = false ∧ entziehen false false = false ∧
    entziehungAufZeit ja = offen ∧ entziehungAufZeit nein = nein ∧
    entziehungBis true ⟨2026, 1, 10⟩ ⟨2026, 1, 1⟩ = ⟨2026, 2, 28⟩ ∧ entziehungBis false ⟨2026, 1, 10⟩ ⟨2026, 4, 3⟩ = ⟨2026, 4, 30⟩ ∧
    anteilImWegfallmonat 3000 15 = 1500 ∧ anteilImWegfallmonat 3000 31 = 3000 ∧
    pensionBisNachAntrag ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ ∧ neuerBetragNachEinbehalt 100 30 = 70 ∧
    neuerBetragNachEinbehalt 100 130 = 0 ∧ herstellen ja ja ja = ja ∧ herstellen ja nein ja = nein ∧ herstellen nein ja ja = nein := by
  decide +kernel

theorem herstellen_nur_zum_nachteil : herstellen ja ja nein = nein := by decide

/-! ## § 70: Verfall -/

/-- § 70 Abs 1: Leistungen der Krankenversicherung (ohne Kostenersatz und -zuschuss) binnen zwei Jahren nach dem Entstehen,
    bei nachträglicher Feststellung der Versicherung binnen zwei Jahren nach deren Rechtskraft.
    @key p70/abs1 -/
def geltendKv (entstehen : Datum) (festgestelltRechtskraft : Option Datum) (antrag : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) ((festgestelltRechtskraft.getD entstehen).plusJahre 2) antrag

/-- § 70 Abs 2: Kostenersatz oder -zuschuss binnen 42 Monaten nach der Inanspruchnahme, bei nachträglicher Feststellung
    frühestens zwei Jahre nach deren Rechtskraft.
    @key p70/abs2/satz1
    @key p70/abs2/satz2 -/
def geltendKostenersatz (inanspruchnahme : Datum) (festgestelltRechtskraft : Option Datum) (antrag : Datum) : Wertung :=
  let ende := inanspruchnahme.plusMonate 42
  let ende := match festgestelltRechtskraft with
    | some f => spaeter ende (f.plusJahre 2)
    | none => ende
  inFristVerschiebungOffen (argKalender .offen) ende antrag

/-- § 70 Abs 3: Fällige Pensionsraten verfallen nach einem Jahr, gehemmt solange ein unabwendbares Hindernis besteht (`gehemmt`
    Tage).
    @key p70/abs3/satz1
    @key p70/abs3/satz2 -/
def pensionsrateVerfallen (faellig : Datum) (gehemmtTage : Nat) (tag : Datum) : Bool :=
  decide (((faellig.plusJahre 1).plusTage gehemmtTage).lt tag)

theorem gsvg_verfall_beispiele :
    geltendKv ⟨2024, 6, 3⟩ none ⟨2026, 6, 3⟩ = ja ∧ geltendKv ⟨2024, 6, 3⟩ none ⟨2026, 6, 4⟩ = nein ∧
    geltendKv ⟨2023, 1, 9⟩ (some ⟨2025, 6, 4⟩) ⟨2027, 6, 4⟩ = ja ∧ geltendKv ⟨2023, 1, 9⟩ (some ⟨2025, 6, 4⟩) ⟨2027, 6, 8⟩ = nein ∧
    geltendKostenersatz ⟨2023, 1, 9⟩ none ⟨2026, 7, 9⟩ = ja ∧ geltendKostenersatz ⟨2023, 1, 9⟩ none ⟨2026, 7, 10⟩ = nein ∧
    geltendKostenersatz ⟨2023, 1, 9⟩ (some ⟨2025, 6, 4⟩) ⟨2027, 6, 4⟩ = ja ∧
    geltendKostenersatz ⟨2023, 1, 9⟩ (some ⟨2024, 1, 3⟩) ⟨2026, 7, 9⟩ = ja ∧
    pensionsrateVerfallen ⟨2025, 3, 1⟩ 0 ⟨2026, 3, 1⟩ = false ∧ pensionsrateVerfallen ⟨2025, 3, 1⟩ 0 ⟨2026, 3, 2⟩ = true ∧
    pensionsrateVerfallen ⟨2025, 3, 1⟩ 10 ⟨2026, 3, 11⟩ = false ∧ pensionsrateVerfallen ⟨2025, 3, 1⟩ 10 ⟨2026, 3, 12⟩ = true := by
  decide +kernel

theorem verfall_nachtraegliche_feststellung :
    geltendKostenersatz ⟨2023, 1, 9⟩ (some ⟨2025, 7, 1⟩) ⟨2027, 7, 1⟩ = ja ∧
    geltendKostenersatz ⟨2023, 1, 9⟩ (some ⟨2025, 7, 1⟩) ⟨2027, 7, 5⟩ = nein ∧
    hinterbliebenenPensionTrotzVerwirkung ja ja ja nein nein = nein := by decide +kernel

/-! ## § 71: Aufrechnung -/

/-- Womit aufgerechnet werden darf (§ 71 Abs 1). -/
inductive Gegenforderung where
  /-- Fällige, nicht verjährte Beiträge samt Nebengebühren (Z 1). -/
  | beitraege
  /-- Zu Unrecht erbrachte, rückzuerstattende Leistungen, nicht verjährt (Z 2). -/
  | unrechtsleistung
  /-- Vorschüsse (Z 3). -/
  | vorschuss
  /-- Kostenanteile nach § 86 (Z 4). -/
  | kostenanteil
  /-- Unterschiedsbeträge nach § 61 (Z 5). -/
  | unterschiedsbetrag
  deriving DecidableEq, Repr

/-- § 71 Abs 2: Ob die Grenze der Hälfte und der 90 Prozent gilt: für Z 1, 2 und 4.
    @key p71/abs1/satz1
    @key p71/abs1/z1
    @key p71/abs1/z2
    @key p71/abs1/z3
    @key p71/abs1/z4
    @key p71/abs1/z5 -/
def begrenzt : Gegenforderung → Bool
  | .beitraege | .unrechtsleistung | .kostenanteil => true
  | .vorschuss | .unterschiedsbetrag => false

/-- § 71 Abs 1 bis 3: Der aufrechenbare Betrag aus der Geldleistung. Beiträge (Z 1) nur, wenn sie fällig sind und das Recht auf
    Einforderung nicht verjährt ist; Rückforderungen (Z 2) nur, wenn das Recht auf Rückforderung nicht verjährt ist (`faellig` und
    `verjaehrt` zählen bei den anderen Arten nicht). Ist die Beitragsschuld weder unbestritten noch rechtskräftig festgestellt
    (`unbestrittenOderFestgestellt`, Analogie zu OGH RS0118869), bleibt der Betrag offen (`none`). Sonst: die Forderung, höchstens die Leistung; bei Z 1, 2 und 4 höchstens die
    Hälfte und nur so viel, dass das Gesamteinkommen (Leistung plus übriges Netto und Beträge nach § 151) 90 Prozent des
    Richtsatzes behält. Ist beim Tod des Berechtigten eine fällige Pensionsleistung nicht ausgezahlt, fallen diese Grenzen weg
    (Z 3 und 5 hatten nie welche).
    @key p71/abs2/satz1
    @key p71/abs2/satz2
    @key p71/abs3/satz1 -/
def aufrechnungsbetrag (art : Gegenforderung) (faellig verjaehrt unbestrittenOderFestgestellt : Bool)
    (forderung leistung uebriges richtsatz : Nat) (nachTodPension : Bool) : Option Nat :=
  if (art == .beitraege && (!faellig || verjaehrt)) || (art == .unrechtsleistung && verjaehrt) then some 0
  else if art == .beitraege && !unbestrittenOderFestgestellt then none
  else if nachTodPension || !begrenzt art then some (Nat.min forderung leistung)
  else some (Nat.min (Nat.min forderung (leistung / 2)) (leistung + uebriges - richtsatz * 90 / 100))

theorem gsvg_aufrechnung_beispiele :
    aufrechnungsbetrag .beitraege true false true 1000 200000 0 100000 false = some 1000 ∧
    aufrechnungsbetrag .beitraege false false true 1000 200000 0 100000 false = some 0 ∧
    aufrechnungsbetrag .beitraege true true true 1000 200000 0 100000 false = some 0 ∧
    aufrechnungsbetrag .unrechtsleistung false false true 1000 200000 0 100000 false = some 1000 ∧
    aufrechnungsbetrag .unrechtsleistung true true true 1000 200000 0 100000 false = some 0 ∧
    aufrechnungsbetrag .vorschuss false true true 1000 200000 0 100000 false = some 1000 ∧
    aufrechnungsbetrag .kostenanteil false true true 1000 200000 0 100000 false = some 1000 ∧
    aufrechnungsbetrag .beitraege true false true 999999 200000 0 100000 false = some 100000 ∧
    aufrechnungsbetrag .beitraege true false true 999999 100000 0 100000 false = some 10000 ∧
    aufrechnungsbetrag .beitraege true false true 999999 80000 0 100000 false = some 0 ∧
    aufrechnungsbetrag .beitraege true false true 999999 100000 50000 100000 false = some 50000 ∧
    aufrechnungsbetrag .vorschuss true false true 999999 80000 0 100000 false = some 80000 ∧
    aufrechnungsbetrag .unterschiedsbetrag true false true 5 80000 0 100000 false = some 5 ∧
    aufrechnungsbetrag .kostenanteil true false true 999999 80000 0 100000 false = some 0 ∧
    aufrechnungsbetrag .unrechtsleistung true false true 999999 80000 0 100000 false = some 0 ∧
    aufrechnungsbetrag .beitraege true false true 999999 80000 0 100000 true = some 80000 ∧
    aufrechnungsbetrag .beitraege true true true 999999 80000 0 100000 true = some 0 ∧
    aufrechnungsbetrag .beitraege true false false 1000 200000 0 100000 false = none ∧
    aufrechnungsbetrag .beitraege false false false 1000 200000 0 100000 false = some 0 ∧
    aufrechnungsbetrag .unrechtsleistung true false false 1000 200000 0 100000 false = some 1000 := by decide

/-! ## §§ 72, 73 und 75: Auszahlung -/

/-- § 72 Abs 1: Geldleistungen der Krankenversicherung und einmalige Pensionsleistungen binnen zwei Wochen nach der Feststellung.
    @key p72/abs1 -/
def auszahlungRechtzeitig (feststellung zahlung : Datum) : Wertung :=
  inFristVerschiebungOffen (argKalender .offen) (feststellung.plusTage 14) zahlung

/-- § 72 Abs 2 Satz 1: Pensionen und Übergangsgeld monatlich im Nachhinein am Ersten des Folgemonats.
    @key p72/abs2/satz1 -/
def pensionAuszahlung (jahr monat : Nat) : Datum := (⟨jahr, monat, 1⟩ : Datum).plusMonate 1

/-- § 72 Abs 4: Fehlen verlangte Lebens- oder Hinterbliebenenbestätigungen, können Pensionen zurückgehalten werden.
    @key p72/abs4/satz1
    @key p72/abs4/satz2 -/
def zurueckhalten (verlangt beigebracht : Bool) : Wertung := if verlangt && !beigebracht then .offen else .nein

/-- § 72 Abs 5: Bargeldlos, solange nicht ausdrücklich bar verlangt; Ausgleichszulage während des Verfahrens nach § 149 Abs 13
    auch bar; Gebühren trägt der Träger.
    @key p72/abs5/satz1
    @key p72/abs5/satz2
    @key p72/abs5/satz3
    @key p72/abs5/satz4 -/
def barZahlung (ausdruecklichVerlangt ausgleichszulageVerfahren : Bool) : Wertung :=
  if ausdruecklichVerlangt then .ja else if ausgleichszulageVerfahren then .offen else .nein

/-- § 73 Abs 1 und 3 Satz 1: Sonderzahlung zu den Pensionen der Monate April und Oktober in Höhe der für diesen Monat
    ausgezahlten Pension samt Zuschüssen, Bonus und Ausgleichszulage; die Ruhensbestimmung des § 61a bleibt außer Betracht
    (`ohneRuhen` ist die Pension ohne dieses Ruhen).
    @key p73/abs1
    @key p73/abs3/satz1
    @key p73/abs3/satz2 -/
def sonderzahlung (monat : Nat) (pensionOhneRuhen : Nat) (monateOhneBezug : Nat) (erstmalig : Bool) : Nat :=
  if monat = 4 || monat = 10 then
    if erstmalig then pensionOhneRuhen * (6 - Nat.min monateOhneBezug 6) / 6 else pensionOhneRuhen
  else 0

/-- § 73 Abs 3a: Die erstmalige Sonderzahlung ist um ein Sechstel je Monat ohne Bezug im Sonderzahlungsmonat und den fünf davor
    verringert (bei abgeleiteten Hinterbliebenenpensionen zählen Monate der Vorpension als Bezug).
    @key p73/abs3a/satz1
    @key p73/abs3a/satz2 -/
def monateOhneBezug (monateMitEigenem monateMitVorpension : Nat) : Nat := 6 - Nat.min (monateMitEigenem + monateMitVorpension) 6

/-- § 73 Abs 2: Bei Anspruchsübergang gibt es die Sonderzahlung nur, wenn sie dem Berechtigten ungeschmälert zukommt.
    @key p73/abs2 -/
def sonderzahlungAnAndere (betrag : Nat) (ungeschmaelertAnBerechtigte : Bool) : Nat :=
  if ungeschmaelertAnBerechtigte then betrag else 0

/-- Wer die Leistung empfängt. -/
inductive Zahlungsempfaenger where
  | berechtigte
  | gesetzlicheVertretung
  | antragsteller
  deriving DecidableEq, Repr

/-- § 75 Abs 1: An den Berechtigten; bei Minderjährigen an den gesetzlichen Vertreter, außer mündige Minderjährige aus eigener
    Versicherung; bei Fällen des § 361 Abs 2 dritter Satz ASVG an den Antragsteller; bei nicht geschäftsfähigen Volljährigen an
    die Vertretung, wenn deren Aufgabe den Empfang umfasst.
    @key p75/abs1/satz1
    @key p75/abs1/satz2
    @key p75/abs1/satz3
    @key p75/abs1/satz4
    @key p75/abs1/satz5 -/
def zahlungsempfaenger (antragstellerFall minderjaehrig muendig eigeneVersicherung nichtGeschaeftsfaehig
    vertretungUmfasstEmpfang : Bool) : Zahlungsempfaenger :=
  if antragstellerFall then .antragsteller
  else if minderjaehrig then
    if muendig && eigeneVersicherung then .berechtigte else .gesetzlicheVertretung
  else if nichtGeschaeftsfaehig && vertretungUmfasstEmpfang then .gesetzlicheVertretung
  else .berechtigte

/-- § 75 Abs 2: Werden Waisenpensionen oder Kinderzuschüsse nicht für das Kind verwendet, kann der Träger mit Zustimmung des
    Pflegschaftsgerichts einen anderen Empfänger bestellen.
    @key p75/abs2 -/
def andererEmpfaengerZulaessig (nichtFuerKind zustimmungGericht : Wertung) : Wertung :=
  und (und nichtFuerKind zustimmungGericht) offen

theorem gsvg_auszahlung_beispiele :
    auszahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ja ∧ auszahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = nein ∧
    pensionAuszahlung 2026 12 = ⟨2027, 1, 1⟩ ∧ zurueckhalten true false = offen ∧ zurueckhalten true true = nein ∧
    zurueckhalten false false = nein ∧ barZahlung true false = ja ∧ barZahlung false true = offen ∧
    barZahlung false false = nein ∧ sonderzahlung 4 1200 0 false = 1200 ∧ sonderzahlung 10 1200 0 false = 1200 ∧
    sonderzahlung 5 1200 0 false = 0 ∧ sonderzahlung 4 1200 2 true = 800 ∧ sonderzahlung 4 1200 2 false = 1200 ∧
    sonderzahlung 4 1200 9 true = 0 ∧ monateOhneBezug 2 1 = 3 ∧ monateOhneBezug 6 3 = 0 ∧ sonderzahlungAnAndere 100 true = 100 ∧
    sonderzahlungAnAndere 100 false = 0 ∧
    zahlungsempfaenger true true true true false false = .antragsteller ∧
    zahlungsempfaenger false true true true false false = .berechtigte ∧
    zahlungsempfaenger false true true false false false = .gesetzlicheVertretung ∧
    zahlungsempfaenger false true false true false false = .gesetzlicheVertretung ∧
    zahlungsempfaenger false false true false true true = .gesetzlicheVertretung ∧
    zahlungsempfaenger false false true false true false = .berechtigte ∧
    zahlungsempfaenger false false true false false true = .berechtigte ∧
    andererEmpfaengerZulaessig ja ja = offen ∧ andererEmpfaengerZulaessig nein ja = nein ∧
    andererEmpfaengerZulaessig ja nein = nein := by decide +kernel

/-! ## § 76: Rückforderung zu Unrecht erbrachter Leistungen -/

/-- § 76 Abs 1: Zu Unrecht Erbrachtes ist zurückzufordern, wenn der Bezug durch bewusst unwahre Angaben, bewusste Verschweigung
    oder Verletzung der Melde- und Auskunftspflichten herbeigeführt wurde oder der Empfänger erkennen musste, dass es nicht oder
    nicht so hoch gebührt, oder (nur Geld) sich ein Anspruch auf Weiterleistung der Geld- und Sachbezüge nachträglich
    herausstellt.
    @key p76/abs1/satz1
    @key p76/abs1/satz2 -/
def rueckforderungGrund (unwahrOderVerschwiegen meldeverletzung erkennenMusste geldleistung weiterbezugFestgestellt : Wertung) :
    Wertung :=
  oder (oder unwahrOderVerschwiegen (oder meldeverletzung erkennenMusste)) (und geldleistung weiterbezugFestgestellt)

/-- § 76 Abs 2: Kein Recht, wenn der Träger nach Kenntnismöglichkeit die nötigen Maßnahmen nicht in angemessener Frist gesetzt
    hat; sonst verjährt es drei Jahre nach Kenntnis.
    @key p76/abs2/satz1
    @key p76/abs2/lita
    @key p76/abs2/litb -/
def rueckforderungDurchsetzbar (massnahmenUnterlassen : Wertung) (bekanntGeworden tag : Datum) : Wertung :=
  und (nicht massnahmenUnterlassen) (inFristVerschiebungOffen (argKalender .offen) (bekanntGeworden.plusJahre 3) tag)

/-- § 76 Abs 3: Verzicht oder Raten sind bei berücksichtigungswürdigen Umständen im Ermessen.
    @key p76/abs3/satz1
    @key p76/abs3/z1
    @key p76/abs3/z2 -/
def verzichtOderRaten (beruecksichtigungswuerdig : Wertung) : Wertung := und beruecksichtigungswuerdig offen

/-- § 76 Abs 5: Beim Tod besteht die Forderung gegen die zum Bezug noch nicht erbrachter Leistungen Berechtigten, soweit sie eine
    Leistung nach § 77 Abs 1 bezogen haben.
    @key p76/abs5 -/
def forderungGegenErben (bezugsberechtigt leistungNach77Bezogen : Wertung) : Wertung :=
  und bezugsberechtigt leistungNach77Bezogen

/-- *§ 76 Abs 1 Satz 3* (BGBl. I Nr. 147/2026): Der Zuschuss nach *§ 102c* kann ohne Rücksicht auf die Wirksamkeit der Anzeige
    für das Ende der Versicherung zurückgefordert werden, wenn für den Zeitraum rückwirkend ein Ruhen nach § 4 Abs 1 Z 1
    angezeigt wird; für Versicherungsfälle der Mutterschaft ab 1. Mai 2027.
    @key p76/abs1/satz3 -/
def zuschussRueckforderbar (mutterschaftsfall : Datum) (rueckwirkendesRuhen : Wertung) : Wertung :=
  und (ofBool (decide ((⟨2027, 5, 1⟩ : Datum).le mutterschaftsfall))) rueckwirkendesRuhen

theorem gsvg_rueckforderung_beispiele :
    rueckforderungGrund ja nein nein ja nein = ja ∧ rueckforderungGrund nein ja nein nein nein = ja ∧
    rueckforderungGrund nein nein ja ja nein = ja ∧ rueckforderungGrund nein nein nein ja ja = ja ∧
    rueckforderungGrund nein nein nein nein ja = nein ∧ rueckforderungGrund nein nein nein ja nein = nein ∧
    rueckforderungDurchsetzbar nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = ja ∧ rueckforderungDurchsetzbar nein ⟨2023, 3, 6⟩ ⟨2026, 3, 9⟩ = nein ∧
    rueckforderungDurchsetzbar ja ⟨2023, 3, 6⟩ ⟨2024, 1, 2⟩ = nein ∧ verzichtOderRaten ja = offen ∧ verzichtOderRaten nein = nein ∧
    forderungGegenErben ja ja = ja ∧ forderungGegenErben ja nein = nein ∧ forderungGegenErben nein ja = nein ∧
    zuschussRueckforderbar ⟨2027, 5, 1⟩ ja = ja ∧ zuschussRueckforderbar ⟨2027, 4, 30⟩ ja = nein ∧
    zuschussRueckforderbar ⟨2027, 5, 1⟩ nein = nein := by decide +kernel

/-! ## § 77: Bezugsberechtigung nach dem Tod -/

/-- Personen nach § 77 Abs 1 in ihrer Reihenfolge; am Ende die Verlassenschaft. -/
inductive Nachfolger where
  | ehegatteOderPartner
  | leiblicheKinder
  | wahlkinder
  | stiefkinder
  | eltern
  | geschwister
  | verlassenschaft
  deriving DecidableEq, Repr

/-- § 77 Abs 1 Satz 1 und 3: Die erste Gruppe, die mit dem Verstorbenen in häuslicher Gemeinschaft gelebt hat, sonst die
    Verlassenschaft. `inGemeinschaft` sind die Gruppen, für die das zutrifft.
    @key p77/abs1/satz1
    @key p77/abs1/satz3 -/
def bezugsberechtigt (inGemeinschaft : List Nachfolger) : Nachfolger :=
  ([.ehegatteOderPartner, .leiblicheKinder, .wahlkinder, .stiefkinder, .eltern, .geschwister].find? inGemeinschaft.contains).getD
    .verlassenschaft

/-- § 77 Abs 1 Satz 2: Mehrere Kinder, Eltern oder Geschwister teilen zu gleichen Teilen.
    @key p77/abs1/satz2 -/
def anteil (betrag personen : Nat) : Nat := betrag / personen

/-- § 77 Abs 2: Kostenersatz nach § 85 Abs 2 lit b und c und Pflegekostenzuschuss stehen den Personen des Abs 1 oder denen zu,
    die die Kosten getragen haben.
    @key p77/abs2 -/
def kostenersatzNachTod (gehoertZuAbs1 kostenGetragen : Wertung) : Wertung := oder gehoertZuAbs1 kostenGetragen

theorem gsvg_tod_beispiele :
    bezugsberechtigt [.leiblicheKinder, .ehegatteOderPartner] = .ehegatteOderPartner ∧
    bezugsberechtigt [.eltern, .stiefkinder] = .stiefkinder ∧ bezugsberechtigt [.geschwister] = .geschwister ∧
    bezugsberechtigt [.wahlkinder, .eltern] = .wahlkinder ∧ bezugsberechtigt [.eltern] = .eltern ∧
    bezugsberechtigt [.leiblicheKinder] = .leiblicheKinder ∧ bezugsberechtigt [] = .verlassenschaft ∧ anteil 900 3 = 300 ∧
    kostenersatzNachTod nein ja = ja ∧ kostenersatzNachTod ja nein = ja ∧ kostenersatzNachTod nein nein = nein := by decide

/-! ## §§ 78 bis 81: Aufgaben, Versicherungsfall, Organspende, Leistungsarten -/

/-- § 78 Abs 5: Beim Tod eines Versicherten oder Angehörigen kann die Satzung einen Zuschuss zu den Bestattungskosten
    gewähren, bis 436,04 €. Ergebnis: höchstens zulässiger Betrag in Cent.
    @key p78/abs5/satz1
    @key p78/abs5/satz2 -/
def bestattungsZuschussMax (kostenCent : Nat) : Nat := Nat.min kostenCent 43604

/-- § 80 Z 3 Satz 1: Der Versicherungsfall der Mutterschaft beginnt acht Wochen vor der voraussichtlichen Entbindung, bei
    früherer Entbindung mit dieser, ohne festgestellten Termin acht Wochen vor der Entbindung.
    @key p80/z3/satz1 -/
def mutterschaftBeginn (voraussichtlich : Option Datum) (entbindung : Datum) : Datum :=
  match voraussichtlich with
  | some v =>
      let beginn := Datum.ofTag (v.toTag - 56)
      if entbindung.lt beginn then entbindung else beginn
  | none => Datum.ofTag (entbindung.toTag - 56)

/-- § 80a Abs 1 Satz 1: Eine Organspende ohne Gewinnabsicht gilt wie eine Krankheit.
    @key p80a/abs1/satz1 -/
def organspendeAlsKrankheit (spendet gewinnabsicht : Wertung) : Wertung := und spendet (nicht gewinnabsicht)

/-- § 81 Abs 3 Satz 2: Für freiwillige Leistungen darf die Satzung eine Wartezeit von höchstens zwölf Monaten verlangen.
    @key p81/abs3/satz2 -/
def wartezeitZulaessig (monate : Nat) : Bool := decide (monate ≤ 12)

theorem gsvg_leistungen_beispiele :
    bestattungsZuschussMax 500000 = 43604 ∧ bestattungsZuschussMax 10000 = 10000 ∧ mutterschaftBeginn (some ⟨2026, 6, 26⟩) ⟨2026, 6, 26⟩ = ⟨2026, 5, 1⟩ ∧
    mutterschaftBeginn (some ⟨2026, 6, 26⟩) ⟨2026, 4, 30⟩ = ⟨2026, 4, 30⟩ ∧
    mutterschaftBeginn none ⟨2026, 6, 26⟩ = ⟨2026, 5, 1⟩ ∧
    organspendeAlsKrankheit ja nein = ja ∧ organspendeAlsKrankheit ja ja = nein ∧ organspendeAlsKrankheit nein nein = nein ∧
    wartezeitZulaessig 12 = true ∧ wartezeitZulaessig 13 = false := by
  decide +kernel

end AustrianLawLean.GSVG.Leistungsrecht
