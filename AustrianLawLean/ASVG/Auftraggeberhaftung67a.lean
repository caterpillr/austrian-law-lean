import AustrianLawLean.ASVG.Faelligkeit58
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# ASVG: Haftung des Auftraggebers für Bauleistungen, HFU-Liste (§§ 67a bis 67e ASVG)

Fassung: RIS, geltende Fassung vom 28. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 67a (`NOR40275036`), § 67b
(`NOR40211046`), § 67c (`NOR40211047`), § 67e (`NOR40154294`).

Zitate:
* **§ 67a Abs 1 ASVG:** „bis zum Höchstausmaß von 20 % des geleisteten Werklohnes, erfolgt die Leistungserbringung in Form
  einer Arbeitskräfteüberlassung bis zum Ausmaß von 32 %, wenn kein Befreiungsgrund nach Abs. 3 vorliegt.“
* **§ 67a Abs 2 Satz 3:** „Die Haftung kann geltend gemacht werden, wenn zur Hereinbringung der in Abs. 1 genannten Beiträge
  und Umlagen erfolglos Exekution geführt wurde oder bezüglich des beauftragten Unternehmens ein Insolvenztatbestand nach § 1
  IESG vorliegt.“
* **§ 67a Abs 10:** „und das Auftrag gebende Unternehmen dies wusste oder auf Grund offensichtlicher Hinweise ernsthaft für
  möglich halten musste und sich damit abfand.“
* **§ 67e Schlussteil:** „Außer Betracht bleiben dabei jeweils Beitragsrückstände bis zu 500 €.“

**Geltung:** Die 32 % bei Arbeitskräfteüberlassung (§ 67a Abs 1 und Abs 3 Z 2, BGBl. I Nr. 107/2025) gelten seit 1. Jänner
2026 (§ 821 ASVG). Die Abs 1 bis 3 lauten in allen Fassungen vom 1. September 2009 bis zum 31. Dezember 2025 gleich (nur
ein Gedankenstrich geändert) und nennen 20 %: Vorfassungen, historisch, `NOR40099732`, `NOR40118687`, `NOR40120588`,
`NOR40154290`, `NOR40154291`, `NOR40174075`, `NOR40174074`, `NOR40211045`, `NOR40218979`. Vor dem 1. September 2009 antwortet
das Modell nicht.

## Rechtsprechung

* OGH 31. 7. 2013, 9 Ob 59/12k (RS0128979, `ECLI:AT:OGH0002:2013:RS0128979`): »Die Haftung gemäß § 67a Abs 2 Satz 3 ASVG ist vom Gesetzgeber als Ausfallhaftung konzipiert.« Die Zahlung an das Dienstleistungszentrum ist eine Obliegenheit, keine Pflicht. Umgesetzt: `haftungGeltendMachbar` und `haftungEntfaellt`.
* OGH 30. 10. 2018, 2 Ob 143/17v (RS0132338, `ECLI:AT:OGH0002:2018:RS0132338`): »§ 68 ASVG ist nur im verwaltungsbehördlichen Verfahren über die Beitragsschuld anzuwenden.« Die Verjährung der Haftung nach § 67a richtet sich nach dem ABGB (nicht modelliert).

Abgefragt: `ASVG §67a`, OGH, 5 Treffer, alle geladen; zwei ausgewertet.

## Spannungen

**Wortlaut:**
* § 821 nennt nur das Inkrafttreten; an welchem Ereignis (Auftrag, Leistung, Zahlung) der neue Satz für Überlassungen anknüpft,
  sagt er nicht. Das Modell nimmt den Tag als Eingabe (Lesart: Zahlung des Werklohnes, an den Abs 2 die Haftung knüpft).
* Überweist das Auftrag gebende Unternehmen weniger als den Haftungsbetrag, entfällt die Haftung nach Abs 3 Z 2 nicht; ob sie
  sich um den überwiesenen Betrag mindert, sagt der Text nicht.
* Abs 6 spricht vom ‚Letzten des Kalendermonats nach dem Einlangen des Antrages‘: Das Modell liest den letzten Tag des auf das
  Einlangen folgenden Monats.

## Befunde

* **Die Liste befreit oder die Zahlung an das Zentrum:** Wer auf der HFU-Gesamtliste steht, befreit den Auftraggeber; sonst nur
  die gleichzeitige Überweisung des vollen Haftungsbetrags (`asvg_befreiung67a`).

## Annahmen

Der Werklohn ist in Cent; bei 20 % bzw. 32 % wird für den Höchstbetrag auf den Cent abgerundet. Ob die tagesgleiche Erteilung
des Zahlungsauftrags unmöglich oder unzumutbar war, ist eine Wertung.

## Nicht modelliert

Die Aufteilung der Beträge zwischen den Trägern, die Organisation von Dienstleistungszentrum und Haftungsausschuss, der
Überweisungsdatensatz, Auskunfts- und Einsichtsrechte ohne eigene Rechtsfolge, der Zivilrechtsweg und die Ermessensgesichtspunkte
des § 67b Abs 4.

## Stellen

@nicht-modelliert p67a/abs2/satz4: Vorbehalt zugunsten § 13a IESG ohne eigene Voraussetzung
@nicht-modelliert p67a/abs4/satz2: Form des Überweisungsdatensatzes ohne genannte Rechtsfolge
@nicht-modelliert p67a/abs4/z1: Inhalt des Überweisungsdatensatzes ohne genannte Rechtsfolge
@nicht-modelliert p67a/abs4/z2/lita: Inhalt des Überweisungsdatensatzes ohne genannte Rechtsfolge
@nicht-modelliert p67a/abs4/z2/litb: Inhalt des Überweisungsdatensatzes ohne genannte Rechtsfolge
@nicht-modelliert p67a/abs4/z2/s1: Inhalt des Überweisungsdatensatzes ohne genannte Rechtsfolge
@nicht-modelliert p67a/abs4/z3: Inhalt des Überweisungsdatensatzes ohne genannte Rechtsfolge
@nicht-modelliert p67a/abs5/satz1: Weiterleitung und Aufteilung zwischen den Trägern (Katalog-Regel)
@nicht-modelliert p67a/abs5/satz2: Weiterleitung und Aufteilung zwischen den Trägern (Katalog-Regel)
@nicht-modelliert p67a/abs5/satz3: Weiterleitung und Aufteilung zwischen den Trägern (Katalog-Regel)
@nicht-modelliert p67a/abs5a: Weiterleitung zwischen Zentrum und Trägern (Katalog-Regel)
@nicht-modelliert p67a/abs7: Einsichtsrecht in das Beitragskonto ohne Voraussetzung
@nicht-modelliert p67a/abs8/satz1: Auskunftspflicht; der Beginn der 14 Tage ist nicht bestimmt, die Folge rechnet `giltAlsAuftraggeber`
@nicht-modelliert p67a/abs8a/satz1: Auskunfts- und Vorlagepflicht, Verwaltungsstrafe in § 112a
@nicht-modelliert p67a/abs8a/satz2: Befugnis, Originalurkunden zu verlangen
@nicht-modelliert p67a/abs9: Einsichtsgewährung ohne eigene Rechtsfolge in § 67a
@nicht-modelliert p67a/abs12/satz1: Amtshilfe der Behörden
@nicht-modelliert p67a/abs12/satz2: Aufzeichnungspflicht der Baustellenkoordinatoren ohne Rechtsfolge
@nicht-modelliert p67a/abs13: Rechtsweg zu den Handelsgerichten ohne Rechenregel
@nicht-modelliert p67b/abs1/satz3: Verständigung und Bescheid auf Verlangen, Verfahrensvorschrift
@nicht-modelliert p67b/abs2/satz1: Streichung bei Wegfall der Voraussetzungen, Verweis auf `hfuAufnahme`
@nicht-modelliert p67b/abs2/satz2: Verfahrensvorschrift ohne Rechenregel
@nicht-modelliert p67b/abs2/satz4: Verfahrensvorschrift ohne Rechenregel
@nicht-modelliert p67b/abs3/satz2: Verfahrensvorschrift ohne Rechenregel
@nicht-modelliert p67b/abs4/satz1: Ermessen, in `hfuAufnahme` als versagungsgrundAbs4 berücksichtigt; die Streichung ist nicht gerechnet
@nicht-modelliert p67b/abs4/satz2: Einleitung der Ermessensgesichtspunkte
@nicht-modelliert p67b/abs4/z2: Ermessensgesichtspunkt (Aufzählung, Katalog-Regel)
@nicht-modelliert p67b/abs4/z3: Ermessensgesichtspunkt (Aufzählung, Katalog-Regel)
@nicht-modelliert p67b/abs4/z4: Ermessensgesichtspunkt (Aufzählung, Katalog-Regel)
@nicht-modelliert p67b/abs4/z5: Ermessensgesichtspunkt (Aufzählung, Katalog-Regel)
@nicht-modelliert p67b/abs4/s1/satz1: Ermessensgesichtspunkt (Aufzählung, Katalog-Regel)
@nicht-modelliert p67b/abs4/s1/satz2: Ermessensgesichtspunkt (Aufzählung, Katalog-Regel)
@nicht-modelliert p67b/abs5/satz1: Organisation des Haftungsausschusses (Rahmen)
@nicht-modelliert p67b/abs5/satz2: Organisation des Haftungsausschusses (Rahmen)
@nicht-modelliert p67b/abs5/satz3: Organisation des Haftungsausschusses (Rahmen)
@nicht-modelliert p67b/abs5/satz4: Organisation des Haftungsausschusses (Rahmen)
@nicht-modelliert p67b/abs6/satz1: Führung der HFU-Gesamtliste (Rahmen)
@nicht-modelliert p67b/abs6/satz2: Führung der HFU-Gesamtliste (Rahmen)
@nicht-modelliert p67b/abs6/satz3: Führung der HFU-Gesamtliste (Rahmen)
@nicht-modelliert p67c/abs1/satz1: Einrichtung des Dienstleistungszentrums (Rahmen)
@nicht-modelliert p67c/abs1/z1: Aufgabe des Dienstleistungszentrums (Organisation)
@nicht-modelliert p67c/abs1/z2: Aufgabe des Dienstleistungszentrums (Organisation)
@nicht-modelliert p67c/abs1/z3: Aufgabe des Dienstleistungszentrums (Organisation)
@nicht-modelliert p67c/abs1/z4: Aufgabe des Dienstleistungszentrums (Organisation)
@nicht-modelliert p67c/abs1/z5: Aufgabe des Dienstleistungszentrums (Organisation)
@nicht-modelliert p67c/abs1/z6: Aufgabe des Dienstleistungszentrums (Organisation)
@nicht-modelliert p67c/abs1/s1/satz1: Datenübermittlung, Kostentragung und Geltendmachung zwischen Trägern (Rahmen)
@nicht-modelliert p67c/abs1/s1/satz2: Datenübermittlung, Kostentragung und Geltendmachung zwischen Trägern (Rahmen)
@nicht-modelliert p67c/abs1/s1/satz3: Datenübermittlung, Kostentragung und Geltendmachung zwischen Trägern (Rahmen)
@nicht-modelliert p67c/abs2: Datenübermittlung des Finanzministeriums (Rahmen)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67a bis 67e ASVG (Auftraggeberhaftung bei Bauleistungen) | `asvg_haftungshoechstbetrag67a`, `asvg_befreiung67a`

namespace AustrianLawLean.ASVG.Auftraggeberhaftung67a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-- Seit diesem Tag gilt für Arbeitskräfteüberlassung 32 %. -/
def stichtag2026 : Datum := ⟨2026, 1, 1⟩

/-- Inkrafttreten der Auftraggeberhaftung (§ 635 Abs 1 ASVG, Verordnung BGBl. II Nr. 216/2009). -/
def aeltesterStand : Datum := ⟨2009, 9, 1⟩

/-- § 67a Abs 1: Prozentsatz der Haftung am Tag tag; `none` vor dem 1. September 2009. -/
def haftungssatzProzent (tag : Datum) (ueberlassung : Bool) : Option Nat :=
  if tag.lt aeltesterStand then none
  else if ueberlassung && !tag.lt stichtag2026 then some 32
  else some 20

/-- § 67a Abs 1: Höchstbetrag der Haftung in Cent aus dem geleisteten Werklohn. Ob überhaupt gehaftet wird, entscheiden Abs 2 und 3.

    @key p67a/abs1 -/
def haftungshoechstbetrag (tag : Datum) (ueberlassung : Bool) (werklohnGeleistet : Nat) : Option Nat :=
  (haftungssatzProzent tag ueberlassung).map (fun s => werklohnGeleistet * s / 100)

/-- § 67a Abs 2 Satz 1: Von der Haftung umfasst sind Beiträge, die bis zum Ende des Kalendermonats der Werklohnleistung fällig werden.

    @key p67a/abs2/satz1 -/
def beitragErfasst (faelligkeit zahlung : Datum) : Bool :=
  faelligkeit.le ⟨zahlung.jahr, zahlung.monat, Datum.tageImMonat zahlung.jahr zahlung.monat⟩

/-- Form der Leistung des Werklohns (§ 67a Abs 2 Satz 2). -/
inductive Leistungsform where
  | vollzahlung
  | teilleistung
  | aufrechnungAuftraggeber
  | aufrechnungBeauftragter
  | andere
  deriving DecidableEq, Repr

/-- § 67a Abs 2 Satz 2: Gilt die Form als Leistung des Werklohns? Die Aufzählung ist nur ‚insbesondere‘, andere Formen `offen`.

    @key p67a/abs2/satz2 -/
def istLeistung : Leistungsform → Wertung
  | .vollzahlung => .ja
  | .teilleistung => .ja
  | .aufrechnungAuftraggeber => .ja
  | .aufrechnungBeauftragter => .ja
  | .andere => .offen

/-- § 67a Abs 2 Satz 3: Die Haftung kann erst geltend gemacht werden, wenn die Exekution erfolglos war oder ein
    Insolvenztatbestand nach § 1 IESG vorliegt.

    @key p67a/abs2/satz3 -/
def haftungGeltendMachbar (exekutionErfolglos insolvenztatbestand : Bool) : Bool := exekutionErfolglos || insolvenztatbestand

/-- Umstände der Befreiung nach § 67a Abs 3. -/
structure Zahlung where
  /-- auf der HFU-Gesamtliste zum Leistungszeitpunkt -/
  inHfuGesamtliste : Bool
  /-- an das Dienstleistungszentrum überwiesen, in Cent -/
  ueberwiesen : Nat
  /-- zu leistender Werklohn, in Cent -/
  werklohn : Nat
  gleichzeitigMitWerklohn : Bool
  ueberlassung : Bool

/-- § 67a Abs 3: Entfällt die Haftung? Auf der HFU-Gesamtliste, oder 20 % (Überlassung 32 %) des zu leistenden Werklohnes
    gleichzeitig mit der Leistung an das Dienstleistungszentrum. `none` vor dem 1. September 2009.

    @key p67a/abs3/satz1
    @key p67a/abs3/z1
    @key p67a/abs3/z2 -/
def haftungEntfaellt (tag : Datum) (z : Zahlung) : Option Bool :=
  (haftungssatzProzent tag z.ueberlassung).map (fun s =>
    z.inHfuGesamtliste || (z.gleichzeitigMitWerklohn && decide (z.werklohn * s ≤ z.ueberwiesen * 100)))

/-- § 67a Abs 3 Schlussteil: Maßgeblicher Tag für die Liste: der Tag der entscheidenden Rechtshandlung; der Vortag, wenn an diesem
    Einsicht genommen wurde und der tagesgleiche Zahlungsauftrag unmöglich oder unzumutbar war. Bei offener Wertung `none`.

    @key p67a/abs3/s1/satz1
    @key p67a/abs3/s1/satz2 -/
def massgeblicherListentag (rechtshandlung : Datum) (einsichtAmVortag : Bool) (tagesgleichUnmoeglich : Wertung) : Option Datum :=
  if !einsichtAmVortag then some rechtshandlung
  else match tagesgleichUnmoeglich with
    | .ja => some rechtshandlung.vortag
    | .nein => some rechtshandlung
    | .offen => none

/-- § 67a Abs 4 Satz 1: Die Überweisung befreit den Auftraggeber gegenüber dem Beauftragten: verbleibende Schuld in Cent.

    @key p67a/abs4/satz1 -/
def restschuldGegenueberUnternehmen (werklohnSchuld ueberwiesen : Nat) : Nat := werklohnSchuld - ueberwiesen

/-- Gründe, aus denen ein Guthaben nicht ausgezahlt wird (§ 67a Abs 6). -/
structure Ablehnungsgruende where
  beitragskontenNichtAusgeglichen : Bool
  grundlagenmeldungFehlt : Bool
  meldungenWidersprechen : Bool
  werklohnWiderspricht : Bool
  /-- Nachweis nach Z 4 lit a: nur die entsprechende Zahl von Dienstnehmern nötig -/
  nachweisZahlNoetig : Bool
  /-- Nachweis nach Z 4 lit b: weiteres Unternehmen mit Befreiungsgrund -/
  nachweisWeiteresUnternehmenBefreit : Bool
  buagZuschlaegeOffen : Bool
  bundesabgabenOffen : Bool

/-- § 67a Abs 6 Z 1 bis 6: Liegt ein genannter Ablehnungsgrund vor? Z 4 entfällt bei einem der zwei Nachweise.

    @key p67a/abs6/satz2
    @key p67a/abs6/z1
    @key p67a/abs6/z2
    @key p67a/abs6/z3
    @key p67a/abs6/z4/satz1
    @key p67a/abs6/z4/lita
    @key p67a/abs6/z4/litb
    @key p67a/abs6/z5
    @key p67a/abs6/z6 -/
def ablehnungsgrundLiegtVor (g : Ablehnungsgruende) : Bool :=
  g.beitragskontenNichtAusgeglichen || g.grundlagenmeldungFehlt || g.meldungenWidersprechen ||
  (g.werklohnWiderspricht && !(g.nachweisZahlNoetig || g.nachweisWeiteresUnternehmenBefreit)) ||
  g.buagZuschlaegeOffen || g.bundesabgabenOffen

/-- § 67a Abs 6 Satz 2: Stichtag für die Gründe: letzter Tag des auf das Einlangen folgenden Kalendermonats. -/
def pruefstichtag (einlangen : Datum) : Datum :=
  let m := Datum.plusMonate ⟨einlangen.jahr, einlangen.monat, 1⟩ 1
  ⟨m.jahr, m.monat, Datum.tageImMonat m.jahr m.monat⟩

/-- § 67a Abs 6 Satz 1 und 2: Wird das Guthaben ausgezahlt? Antrag innerhalb von fünf Jahren ab Einlangen der Zahlung; bei einem
    genannten Grund `nein`; sonst nach der Frist, weil die Liste der Gründe nicht abschließend ist, `offen`.

    @key p67a/abs6/satz1 -/
def guthabenAuszahlung (k : Fristkalender) (zahlungEingelangt antrag : Datum) (g : Ablehnungsgruende) : Wertung :=
  if ablehnungsgrundLiegtVor g then .nein
  else Wertung.und (inFristVerschiebungOffen k (zahlungEingelangt.plusJahre 5) antrag) .offen

/-- § 67a Abs 6 Schlussteil: Verrechnung eines nicht ausgezahlten Guthabens in der Reihenfolge Beitragsschulden, Haftung nach Abs 1,
    Zuschläge, Bundesabgaben (Beträge in Cent).

    @key p67a/abs6/s1 -/
def verrechnung (guthaben beitrag haftung zuschlag abgaben : Nat) : Nat × Nat × Nat × Nat :=
  let a := min guthaben beitrag
  let b := min (guthaben - a) haftung
  let c := min (guthaben - a - b) zuschlag
  let d := min (guthaben - a - b - c) abgaben
  (a, b, c, d)

/-- § 67a Abs 6a: Auszahlung an ein Unternehmen ohne Dienstgebernummer (nicht § 67e): auf rechtzeitigen Antrag, außer ein Träger
    oder die BUAK fordert binnen 14 Tagen an; während einer Prüfung der Versicherungs- oder Lohnsteuerpflicht darf verweigert
    werden (`offen`).

    @key p67a/abs6a/satz1
    @key p67a/abs6a/satz2 -/
def auszahlungOhneDienstgebernummer (k : Fristkalender) (zahlungEingelangt antrag : Datum)
    (angefordert pruefungLaeuft : Bool) : Wertung :=
  if angefordert then .nein
  else
    let w := inFristVerschiebungOffen k (zahlungEingelangt.plusJahre 5) antrag
    if pruefungLaeuft then Wertung.und w .offen else w

/-- § 67a Abs 8 Satz 2: Gilt ein Unternehmen, das keine Auskunft erteilt, als Auftraggeber der nachfolgend Beauftragten? Nur bei
    erfolgloser Exekution oder Insolvenztatbestand bei diesen und ohne nachgewiesenen Befreiungsgrund.

    @key p67a/abs8/satz2 -/
def giltAlsAuftraggeber (auskunftErteilt exekutionErfolglos insolvenztatbestand befreiungNachgewiesen : Bool) : Bool :=
  !auskunftErteilt && (exekutionErfolglos || insolvenztatbestand) && !befreiungNachgewiesen

/-- § 67a Abs 10: Erstreckt sich die Haftung auf weitere Unternehmen (Umgehungsgeschäft)?

    @key p67a/abs10 -/
def umgehungErstreckt (zieltAufUmgehung wusste offensichtlichUndAbgefunden : Wertung) : Wertung :=
  Wertung.und zieltAufUmgehung (Wertung.oder wusste offensichtlichUndAbgefunden)

/-- § 67a Abs 11: Muss der Auftraggeber binnen 14 Tagen über die weitergegebenen Leistungen Auskunft geben?

    @key p67a/abs11 -/
def auskunftspflichtBeiVerdacht (gruendeFuerUmgehung anfrage beauftragterAntwortetIn14Tagen : Bool) : Bool :=
  gruendeFuerUmgehung && anfrage && !beauftragterAntwortetIn14Tagen

/-- § 67b Abs 1: Aufnahme in die HFU-Liste. rueckstandCent sind die Rückstände für Zeiträume bis zum zweitvorangegangenen Monat
    ohne vereinbarte Stundungen und Raten; bis 10 % der im Vormonat abzuführenden Beiträge zählen sie nicht. Liegt ein Grund nach
    Abs 4 vor (Ermessen), ist das Ergebnis `offen`.

    @key p67b/abs1/satz1
    @key p67b/abs1/satz2 -/
def hfuAufnahme (monateBauleistung : Nat) (beschaeftigtDienstnehmer : Bool) (rueckstandCent abzufuehrenVormonat : Nat)
    (meldungenVollstaendig : Bool) (versagungsgrundAbs4 : Wertung) : Wertung :=
  if monateBauleistung < 36 || !beschaeftigtDienstnehmer || !meldungenVollstaendig ||
      decide (abzufuehrenVormonat < 10 * rueckstandCent) then .nein
  else match versagungsgrundAbs4 with
    | .nein => .ja
    | _ => .offen

/-- § 67b Abs 2 Satz 3: Frühester Tag der Streichung, fünf Werktage nach dem Versand des Mahnschreibens. Ob der Samstag
    Werktag ist, ist Eingabe.

    @key p67b/abs2/satz3 -/
def fruehesteStreichung (samstagZaehlt : Bool) (versandTag : Nat) : Nat :=
  (List.range 5).foldl (fun t _ => AustrianLawLean.ASVG.Faelligkeit58.naechsterWerktag samstagZaehlt t) versandTag

/-- § 67b Abs 3 Satz 1: Entscheidung über den Antrag innerhalb von acht Wochen.

    @key p67b/abs3/satz1 -/
def entscheidungsfristEnde (antrag : Datum) : Datum := antrag.plusTage 56

/-- § 67b Abs 4 Z 1: Dienstnehmerzuwachs um mehr als 200 % gegenüber dem Vorjahresschnitt und mindestens 20 Personen.

    @key p67b/abs4/z1 -/
def zuwachsAuffaellig (schnittVorjahr jetzt : Nat) : Bool := decide (3 * schnittVorjahr < jetzt ∧ 20 ≤ jetzt - schnittVorjahr)

/-- § 67e Z 1: Aufnahme eines Einzelunternehmers ohne Dienstnehmer: GSVG-Pflicht, nur wegen fehlender Dienstnehmer nicht
    aufgenommen, offene fällige Beiträge höchstens 500 € (Cent).

    @key p67e/t1/satz1
    @key p67e/z1
    @key p67e/s1 -/
def hfuAufnahmeEinzel (gsvgPflicht nurMangelsDienstnehmer : Bool) (offeneBeitraege : Nat) : Bool :=
  gsvgPflicht && nurMangelsDienstnehmer && decide (offeneBeitraege ≤ 50000)

/-- § 67e Z 2: Streichung des aufgenommenen Einzelunternehmers, wenn fällige GSVG-Beiträge über 500 € nicht gezahlt sind.

    @key p67e/z2 -/
def hfuStreichungEinzel (offeneBeitraege : Nat) : Bool := decide (50000 < offeneBeitraege)

/-- Höchstbetrag: ab 2026 bei Überlassung 32 %, davor und bei Bauleistungen 20 %; vor September 2009 keine Antwort. -/
theorem asvg_haftungshoechstbetrag67a :
    haftungshoechstbetrag ⟨2026, 1, 1⟩ false 100000 = some 20000 ∧
    haftungshoechstbetrag ⟨2026, 1, 1⟩ true 100000 = some 32000 ∧
    haftungshoechstbetrag ⟨2025, 12, 31⟩ true 100000 = some 20000 ∧
    haftungshoechstbetrag ⟨2009, 9, 1⟩ false 100000 = some 20000 ∧
    haftungshoechstbetrag ⟨2009, 8, 31⟩ false 100000 = none := by decide +kernel

/-- Fällig bis zum Monatsende der Zahlung. -/
theorem asvg_beitragErfasst67a :
    beitragErfasst ⟨2026, 2, 28⟩ ⟨2026, 2, 1⟩ = true ∧ beitragErfasst ⟨2026, 3, 1⟩ ⟨2026, 2, 1⟩ = false ∧
    beitragErfasst ⟨2025, 1, 15⟩ ⟨2026, 2, 1⟩ = true := by decide +kernel

/-- Vier Formen gelten als Leistung, weitere sind offen. -/
theorem asvg_leistungsform67a :
    istLeistung .vollzahlung = .ja ∧ istLeistung .teilleistung = .ja ∧ istLeistung .aufrechnungAuftraggeber = .ja ∧
    istLeistung .aufrechnungBeauftragter = .ja ∧ istLeistung .andere = .offen := by decide

/-- Geltendmachung nur nach Exekution oder bei Insolvenz. -/
theorem asvg_geltendmachung67a :
    haftungGeltendMachbar false false = false ∧ haftungGeltendMachbar true false = true ∧
    haftungGeltendMachbar false true = true := by decide

/-- Liste befreit; ohne Liste braucht es den ganzen Betrag gleichzeitig. -/
theorem asvg_befreiung67a :
    haftungEntfaellt ⟨2026, 2, 1⟩ ⟨true, 0, 100000, false, false⟩ = some true ∧
    haftungEntfaellt ⟨2026, 2, 1⟩ ⟨false, 20000, 100000, true, false⟩ = some true ∧
    haftungEntfaellt ⟨2026, 2, 1⟩ ⟨false, 19999, 100000, true, false⟩ = some false ∧
    haftungEntfaellt ⟨2026, 2, 1⟩ ⟨false, 20000, 100000, false, false⟩ = some false ∧
    haftungEntfaellt ⟨2026, 2, 1⟩ ⟨false, 20000, 100000, true, true⟩ = some false ∧
    haftungEntfaellt ⟨2026, 2, 1⟩ ⟨false, 32000, 100000, true, true⟩ = some true ∧
    haftungEntfaellt ⟨2025, 1, 1⟩ ⟨true, 0, 1, true, false⟩ = some true ∧
    haftungEntfaellt ⟨2009, 8, 31⟩ ⟨true, 0, 1, true, false⟩ = none := by decide +kernel

/-- Der Vortag zählt nur bei Einsicht und Unmöglichkeit. -/
theorem asvg_listentag67a :
    massgeblicherListentag ⟨2026, 3, 10⟩ false .ja = some ⟨2026, 3, 10⟩ ∧
    massgeblicherListentag ⟨2026, 3, 10⟩ true .ja = some ⟨2026, 3, 9⟩ ∧
    massgeblicherListentag ⟨2026, 3, 10⟩ true .nein = some ⟨2026, 3, 10⟩ ∧
    massgeblicherListentag ⟨2026, 3, 10⟩ true .offen = none := by decide +kernel

/-- Die Überweisung wird auf den Werklohn angerechnet. -/
theorem asvg_schuldbefreiung67a :
    restschuldGegenueberUnternehmen 100000 20000 = 80000 ∧ restschuldGegenueberUnternehmen 100 200 = 0 := by decide

/-- Jeder Grund sperrt; Z 4 wird durch jeden der zwei Nachweise entkräftet. -/
theorem asvg_ablehnung67a :
    ablehnungsgrundLiegtVor ⟨false, false, false, false, false, false, false, false⟩ = false ∧
    ablehnungsgrundLiegtVor ⟨true, false, false, false, false, false, false, false⟩ = true ∧
    ablehnungsgrundLiegtVor ⟨false, true, false, false, false, false, false, false⟩ = true ∧
    ablehnungsgrundLiegtVor ⟨false, false, true, false, false, false, false, false⟩ = true ∧
    ablehnungsgrundLiegtVor ⟨false, false, false, true, false, false, false, false⟩ = true ∧
    ablehnungsgrundLiegtVor ⟨false, false, false, true, true, false, false, false⟩ = false ∧
    ablehnungsgrundLiegtVor ⟨false, false, false, true, false, true, false, false⟩ = false ∧
    ablehnungsgrundLiegtVor ⟨false, false, false, false, false, false, true, false⟩ = true ∧
    ablehnungsgrundLiegtVor ⟨false, false, false, false, false, false, false, true⟩ = true := by decide

/-- Stichtag der Prüfung: Antrag am 10. Jänner 2026, maßgeblich der 28. Februar. -/
theorem asvg_pruefstichtag67a :
    pruefstichtag ⟨2026, 1, 10⟩ = ⟨2026, 2, 28⟩ ∧ pruefstichtag ⟨2026, 12, 31⟩ = ⟨2027, 1, 31⟩ := by decide +kernel

/-- Guthaben: nach der Frist oder mit Grund `nein`, sonst offen. -/
theorem asvg_guthaben67a :
    guthabenAuszahlung (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2031, 3, 1⟩ ⟨false, false, false, false, false, false, false, false⟩ = .offen ∧
    guthabenAuszahlung (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2031, 4, 1⟩ ⟨false, false, false, false, false, false, false, false⟩ = .nein ∧
    guthabenAuszahlung (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ ⟨true, false, false, false, false, false, false, false⟩ = .nein := by
  decide +kernel

/-- Reihenfolge der Verrechnung. -/
theorem asvg_verrechnung67a :
    verrechnung 100 30 50 40 5 = (30, 50, 20, 0) ∧ verrechnung 10 30 50 40 5 = (10, 0, 0, 0) ∧
    verrechnung 200 30 50 40 5 = (30, 50, 40, 5) := by decide

/-- Ohne Dienstgebernummer: Anforderung sperrt, Prüfung macht offen. -/
theorem asvg_auszahlung67a :
    auszahlungOhneDienstgebernummer (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2027, 3, 1⟩ false false = .ja ∧
    auszahlungOhneDienstgebernummer (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2027, 3, 1⟩ false true = .offen ∧
    auszahlungOhneDienstgebernummer (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2027, 3, 1⟩ true false = .nein ∧
    auszahlungOhneDienstgebernummer (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2031, 4, 1⟩ false true = .nein := by
  decide +kernel

/-- Fiktion nur ohne Auskunft, mit Ausfall und ohne Befreiung. -/
theorem asvg_fiktion67a :
    giltAlsAuftraggeber false true false false = true ∧ giltAlsAuftraggeber false false true false = true ∧
    giltAlsAuftraggeber true true true false = false ∧ giltAlsAuftraggeber false false false false = false ∧
    giltAlsAuftraggeber false true true true = false := by decide

/-- Umgehung: Zweck und Wissen oder Abfinden. -/
theorem asvg_umgehung67a :
    umgehungErstreckt .ja .ja .nein = .ja ∧ umgehungErstreckt .ja .nein .ja = .ja ∧
    umgehungErstreckt .ja .nein .nein = .nein ∧ umgehungErstreckt .nein .ja .ja = .nein ∧
    umgehungErstreckt .ja .offen .nein = .offen := by decide

/-- Auskunft nur bei Verdacht und Anfrage, wenn der Beauftragte nicht antwortet. -/
theorem asvg_auskunft67a :
    auskunftspflichtBeiVerdacht true true false = true ∧ auskunftspflichtBeiVerdacht true true true = false ∧
    auskunftspflichtBeiVerdacht false true false = false ∧ auskunftspflichtBeiVerdacht true false false = false := by decide

/-- Aufnahme: drei Jahre, Dienstnehmer, Meldungen, Rückstand bis 10 %; Versagungsgründe lassen offen. -/
theorem asvg_hfuAufnahme67b :
    hfuAufnahme 36 true 1000 10000 true .nein = .ja ∧ hfuAufnahme 35 true 0 10000 true .nein = .nein ∧
    hfuAufnahme 36 false 0 10000 true .nein = .nein ∧ hfuAufnahme 36 true 1001 10000 true .nein = .nein ∧
    hfuAufnahme 36 true 0 10000 false .nein = .nein ∧ hfuAufnahme 36 true 0 10000 true .ja = .offen ∧
    hfuAufnahme 36 true 0 10000 true .offen = .offen := by decide

/-- Fünf Werktage, mit und ohne Samstag, vom Montag, 1. März 2027. -/
theorem asvg_streichung67b :
    fruehesteStreichung false (Datum.toTag ⟨2027, 3, 1⟩) = Datum.toTag ⟨2027, 3, 8⟩ ∧
    fruehesteStreichung true (Datum.toTag ⟨2027, 3, 1⟩) = Datum.toTag ⟨2027, 3, 6⟩ := by decide +kernel

/-- Acht Wochen. -/
theorem asvg_entscheidungsfrist67b : entscheidungsfristEnde ⟨2026, 1, 1⟩ = ⟨2026, 2, 26⟩ := by decide +kernel

/-- Mehr als 200 % und mindestens 20 Personen. -/
theorem asvg_zuwachs67b :
    zuwachsAuffaellig 10 31 = true ∧ zuwachsAuffaellig 10 30 = false ∧ zuwachsAuffaellig 5 24 = false ∧
    zuwachsAuffaellig 5 25 = true := by decide

/-- Einzelunternehmer: Grenze 500 € beidseitig. -/
theorem asvg_einzel67e :
    hfuAufnahmeEinzel true true 50000 = true ∧ hfuAufnahmeEinzel true true 50001 = false ∧
    hfuAufnahmeEinzel false true 0 = false ∧ hfuAufnahmeEinzel true false 0 = false ∧
    hfuStreichungEinzel 50000 = false ∧ hfuStreichungEinzel 50001 = true := by decide

/-- Auch im fünften Jahr noch rechtzeitig. -/
theorem asvg_fuenftesJahr67a :
    auszahlungOhneDienstgebernummer (argKalender .offen) ⟨2026, 3, 2⟩ ⟨2030, 6, 3⟩ false false = .ja := by decide +kernel

end AustrianLawLean.ASVG.Auftraggeberhaftung67a
