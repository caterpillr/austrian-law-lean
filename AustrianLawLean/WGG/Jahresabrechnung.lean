import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WEG.ErtraegnisseAbrechnung
import AustrianLawLean.MRG.AbrechnungUntermietzins

/-!
# Jahresabrechnung der verwaltenden Bauvereinigung (§ 19 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 19 (`NOR40216885`).

Zitate:
* **§ 19 WGG:**
  * § 19 Abs 1 Satz 1: „Eine die Baulichkeit verwaltende Bauvereinigung hat die Interessen aller Mieter oder sonstigen Nutzungsberechtigten zu wahren sowie spätestens zum 30. Juni eines jeden Jahres jedem Mieter oder sonstigen Nutzungsberechtigten je eine Abrechnung über die Erhaltungs- und Verbesserungsbeiträge nach § 14 Abs. 1 Z 5 einschließlich der Einnahmen aus der Vermietung oder Überlassung von Dach- und Fassadenflächen zu Werbezwecken sowie über die Betriebskosten, die Kosten von Gemeinschaftsanlagen und die öffentlichen Abgaben nach § 14 Abs. 1 Z 7 für das vorausgegangene Kalenderjahr zu legen und in geeigneter Weise Einsicht in die Belege – bei Belegen auf Datenträgern Einsicht in Ausdrucke der Belege – zu gewähren.“
  * § 19 Abs 1 Satz 2: „Jeder Mieter oder sonstige Nutzungsberechtigte kann verlangen, dass die Übersendung der Abrechnungen an ihn nicht im Postweg, sondern durch elektronische Übermittlung geschieht.“
  * § 19 Abs 1 Satz 3: „Ebenso sind die nach § 14 Abs. 7 Z 2a und 3 sowie Abs. 8 Z 1 und 3 verwendeten und die nach § 14 Abs. 5a erster und zweiter Satz ermittelten Beträge in der jeweiligen Abrechnung auszuweisen.“
  * § 19 Abs 1 Satz 4: „Auf Verlangen der Mieter oder sonstigen Nutzungsberechtigten sind von den eingesehenen Belegen auf ihre Kosten Abschriften (Ablichtungen, weitere Ausdrucke) anfertigen zu lassen.“
  * § 19 Abs 1 Satz 5: „Je ein Exemplar der Abrechnung ist an einer geeigneten Stelle zur Einsicht aufzulegen.“
  * § 19 Abs 1 Satz 6: „Soweit gegen die gelegten Abrechnungen über die Betriebskosten, die Kosten von Gemeinschaftsanlagen und die öffentlichen Abgaben nach § 14 Abs. 1 Z 7 nicht binnen sechs Monaten ab Auflage begründete Einwendungen erhoben werden, gelten sie als endgültig geprüft und anerkannt.“
  * § 19 Abs 2 Satz 1: „Kommt die Bauvereinigung der im Abs. 1 ausgesprochenen Verpflichtung zur Abrechnung und Einsichtsgewährung nicht nach, so ist sie auf Antrag eines Mieters oder sonstigen Nutzungsberechtigten vom Gericht dazu zu verhalten.“
  * § 19 Abs 2 Satz 2: „§ 20 Abs. 4 des Mietrechtsgesetzes gilt sinngemäß.“
  * § 19 Abs 3: „Der Bundesminister für wirtschaftliche Angelegenheiten kann durch Verordnung ÖNORMEN bezeichnen, die in besonderem Maß geeignet sind, das Vorliegen der Voraussetzungen für eine ordnungsgemäße Abrechnung nach Abs. 1 festzustellen.“

## Übergangsrecht (§ 39, `NOR40268886`)

* **§ 39 Abs 31 WGG** (vor dem 1. Jänner 2007 begründetes Wohnungseigentum):
  * § 39 Abs 31 lit a: „ist für den Zeitraum bis 31. Dezember 2006 eine Schlussabrechnung gemäß § 19b spätestens bis zum 30. Juni 2007 zu legen; die § 14 Abs. 2b, § 14d Abs. 1a, §§ 14e, 14f, 19a, 19c und 19d sind ab 1. Jänner 2007 anzuwenden;“
  * § 39 Abs 31 lit b: „ist im Rahmen dieser Schlussabrechnung § 19b dergestalt anzuwenden, dass bei Abrechnung der Erhaltungs- und Verbesserungsbeiträge auch die bisher im Sinne des § 14d Abs. 1a geleisteten Beiträge zur Rücklage zu berücksichtigen sind; für Einwendungen gegen diese Abrechnung wird die Frist des § 19 Abs. 1 letzter Satz um weitere sechs Monate verlängert.“
* **§ 39 Abs 8 Z 2 WGG** (vor Inkrafttreten des WGG bezogene Baulichkeiten): „§ 19 Abs. 1 zweiter Satz findet keine Anwendung; bei der nach dem Inkrafttreten dieses Bundesgesetzes erstmaligen Vorlage der jährlichen Abrechnungen im Sinne des § 19 ist der Saldo zum 31. Dezember 1978 auszuweisen und gilt als endgültig anerkannt;“ (nicht gerechnet: Anerkennung des Saldos 1978 ohne Frist; welchen Satz die Verweisung auf den zweiten Satz heute meint, ist nicht geklärt).

Die verlängerte Frist des Abs 31 lit b ist in den Ereignissen (`schlussabrechnungNach39Abs31`) gerechnet.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §19“ (11 Treffer, erste 10 gelesen). VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0083541** (`ECLI:AT:OGH0002:1992:RS0083541`, 5Ob112/92; 2025-08-05): »Vorlage der Abrechnung und Gewährung der Einsicht in die Belege stellen eine Einheit dar« (Lesart zum Fristbeginn, `Jahresabrechnung.beginn`.)
* OGH **RS0083579** (`ECLI:AT:OGH0002:1992:RS0083579`, 5Ob112/92; 1992-11-24): »doch könnte der Beginn des Fristenlaufes durch ein solches Begehren nur dann bis zu dem Zeitpunkt, in dem die gemeinnützige Bauvereinigung dem Begehren entspricht, hinausgeschoben werden« (Lesart zum Fristbeginn bei verlangter Kopie.)
* OGH **RS0124548** (`ECLI:AT:OGH0002:2009:RS0124548`, 5Ob285/08k; 2009-02-10): »Eine gemeinnützige Bauvereinigung erfüllt ihre Rechnungslegungspflicht über die Verwendung der eingehobenen Erhaltungs- und Verbesserungsbeiträge« (`Jahresabrechnung.ordnungsgemaess`.)
* OGH **RS0083599** (`ECLI:AT:OGH0002:1992:RS0083599`, 5Ob112/92; 1992-11-24): »Die Einsicht in die Belege ist gemäß § 19 Abs 1 Satz 1 WGG in geeigneter Weise zu gewähren.« (Eignung bleibt Wertung in `Jahresabrechnung.einsicht`.)
* OGH **RS0083381** (`ECLI:AT:OGH0002:1990:RS0083381`, 5Ob77/90; 1990-08-28): »Die §§ 14 Abs 1 Satz 2, 19 WGG gelten nicht, wenn die Nutzungsberechtigten mit einem Fernwäremelieferanten« (`Jahresabrechnung.abschnittAnwendbar`.)

Nicht übernommen:
* OGH **RS0069685**: getrennte Abrechnungsdokumente bei gewahrtem Zweck; ein reines Gesamturteil ohne Rechenregel.
* OGH **RS0107478**: Rücklage und Rückforderung nach § 14d, nicht § 19.
* OGH **RS0083524**: Vertragsfreiheit der Baukostenaufteilung.
* OGH **RS0083593**: Übergang nach § 39 Abs 8 Z 2.
* OGH **RS0083591**: Verfahrensfragen des formalisierten Antrags nach § 22.

## Spannungen

**Wortlautfragen:**
* Satz 6 lässt die sechs Monate ab Auflage laufen; RS0083541 und RS0083579 knüpfen an Einsicht bzw. Kopie an. Die Lesarten sind Eingabe (`beginn_lesarten_abrechnung`).
* Satz 6 nennt Betriebskosten, Gemeinschaftsanlagen und Abgaben; über Erhaltungs- und Verbesserungsbeiträge sagt er nichts.

## Befunde

* **Anerkennung (`anerkennung_abrechnung`):** Erst nach Fristablauf, nur ohne fristgerechte begründete Einwendung.

**Annahmen:** Beträge in Cent. Die Handlungsfristen rücken nach der Zivilrechtsregel. Ob eine Einwendung begründet ist, ist Wertung. Die elektronische Übermittlung bei Verlangen ist angeordnet; ohne Verlangen sagt der Satz nichts.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 64 Mutanten, 58 gültig, 56 getötet, 2 überlebt, 6 ungültig. Überlebt sind gleichwertige Mutationen (Reihenfolge von Und; Vergleich bei gleichem Datum). Die Sätze über `WEG.ErtraegnisseAbrechnung` und der Ausweissatz brechen nicht an Mutanten dieses Moduls; die zwei Definitionen ohne gültigen Mutanten mit eigenen Mutanten geprüft (getötet).

## Nicht modelliert

* @nicht-modelliert p19/abs3: Verordnungsermächtigung zur Bezeichnung von ÖNORMEN ohne prüfbare Voraussetzung.
* Das Verfahren nach § 22 im Einzelnen und § 20 Abs 4 MRG über die hier gerechneten Teile hinaus.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 19 WGG, OGH RS0083541, RS0083579, RS0124548, RS0083599, RS0083381 | `abrechnungsfrist_19`, `posten_merkmale`, `ausweis_merkmale`, `ausweisposten_sechs`, `anerkennung_abrechnung`, `schlussabrechnung_frist`, `durchsetzung_19`

namespace AustrianLawLean.WGG.Jahresabrechnung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender Regel argKalender)
open AustrianLawLean.WEG.ErtraegnisseAbrechnung (einsichtErfuellt kopienPflicht)
open AustrianLawLean.MRG.AbrechnungUntermietzins (auftragUnterStrafandrohung ordnungsstrafeZulaessig auftragsfrist14
  ordnungsstrafeZuVerhaengen)

/-! ## § 19 Abs 1: Frist und Inhalt -/

/-- § 19 Abs 1 Satz 1: letzter Tag der Abrechnung für das Kalenderjahr jahr: der 30. Juni des Folgejahres; die Handlung rückt nach der
    Zivilrechtsregel, wenn er auf einen freien Tag fällt.

    @key p19/abs1/satz1 -/
def abrechnungsEnde (k : Fristkalender) (jahr : Nat) : Ende := Regel.zivilrecht.ende k (Datum.toTag ⟨jahr + 1, 6, 30⟩)

/-- Ist die Abrechnung am Tag tag rechtzeitig gelegt? -/
def abrechnungRechtzeitig (k : Fristkalender) (jahr : Nat) (tag : Datum) : Wertung :=
  (abrechnungsEnde k jahr).rechtzeitig (Datum.toTag tag)

/-- § 19 Abs 1 Satz 1: die abzurechnenden Posten. -/
structure Posten where
  erhaltungsVerbesserungsbeitraege : Bool
  werbeflaecheneinnahmen : Bool
  betriebskosten : Bool
  gemeinschaftsanlagen : Bool
  oeffentlicheAbgaben : Bool
  deriving Repr

/-- Sind alle Posten abgerechnet? Die Werbeflächeneinnahmen nur, wenn es welche gibt. -/
def postenVollstaendig (werbungEingenommen : Bool) (p : Posten) : Bool :=
  p.erhaltungsVerbesserungsbeitraege && (!werbungEingenommen || p.werbeflaecheneinnahmen) && p.betriebskosten
    && p.gemeinschaftsanlagen && p.oeffentlicheAbgaben

/-- RS0124548 (zu den Erhaltungs- und Verbesserungsbeiträgen): Ordnungsgemäß ist eine schlüssige, plausible und vollständige Rechnung; ob
    sie das ist, ist Wertung. Die Einsicht reicht nur so weit, wie die Ausgaben kontrolliert werden. -/
def ordnungsgemaess (schluessig plausibel vollstaendig : Wertung) : Wertung :=
  Wertung.und schluessig (Wertung.und plausibel vollstaendig)

/-- § 19 Abs 1 Satz 1: Einsicht in die Belege in geeigneter Weise, bei Datenträgern in Ausdrucke
    (`WEG.ErtraegnisseAbrechnung.einsichtErfuellt`; gleicher Wortlaut in § 34 WEG). Ob die Weise geeignet ist, bleibt Wertung; Geschäftsräume
    der Bauvereinigung sind nicht von vornherein ungeeignet (RS0083599).

    @key p19/abs1/satz1 -/
theorem einsicht_bei_datentraegern (g : Wertung) :
    einsichtErfuellt true false g = .nein ∧ einsichtErfuellt true true g = g ∧ einsichtErfuellt false false g = g := by
  cases g <;> decide

/-- RS0083381: Bezahlen die Nutzer Wärme und Warmwasser nach Einzelverträgen selbst beim Lieferanten, gelten §§ 14 Abs 1 Satz 2 und 19
    insoweit nicht. -/
def abschnittAnwendbar (waermeEinzelvertraege : Bool) : Wertung := if waermeEinzelvertraege then .nein else .offen

/-- § 19 Abs 1 Satz 2: Auf Verlangen wird die Abrechnung elektronisch statt im Postweg übermittelt.

    @key p19/abs1/satz2 -/
def elektronischZuUebermitteln (verlangt : Bool) : Wertung := if verlangt then .ja else .offen

/-- § 19 Abs 1 Satz 3: die auszuweisenden Beträge. -/
inductive Ausweisposten where
  | nach14Abs7Z2a
  | nach14Abs7Z3
  | nach14Abs8Z1
  | nach14Abs8Z3
  | nach14Abs5aSatz1
  | nach14Abs5aSatz2
  deriving DecidableEq, Repr

/-- Alle auszuweisenden Posten. -/
def Ausweisposten.alle : List Ausweisposten :=
  [.nach14Abs7Z2a, .nach14Abs7Z3, .nach14Abs8Z1, .nach14Abs8Z3, .nach14Abs5aSatz1, .nach14Abs5aSatz2]

/-- § 19 Abs 1 Satz 3: Sind die verwendeten bzw. ermittelten Beträge ausgewiesen? verwendet sind die Posten, für die es Beträge gibt.

    @key p19/abs1/satz3 -/
def ausweisVollstaendig (verwendet ausgewiesen : List Ausweisposten) : Bool :=
  verwendet.all fun p => ausgewiesen.contains p

/-- § 19 Abs 1 Satz 4: Abschriften der eingesehenen Belege auf Verlangen auf Kosten des Verlangenden
    (`WEG.ErtraegnisseAbrechnung.kopienPflicht`); ohne Verlangen oder Kostenübernahme sagt der Satz nichts.

    @key p19/abs1/satz4 -/
theorem abschriften_nur_auf_verlangen (v k : Bool) : kopienPflicht v k = .ja ↔ v = true ∧ k = true := by
  cases v <;> cases k <;> decide

/-- § 19 Abs 1 Satz 5: Je ein Exemplar ist an geeigneter Stelle aufzulegen.

    @key p19/abs1/satz5 -/
def auflageErfuellt (exemplareJeAbrechnung : Nat) (stelleGeeignet : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (1 ≤ exemplareJeAbrechnung))) stelleGeeignet

/-! ## § 19 Abs 1 Satz 6: Anerkennung mangels Einwendungen -/

/-- Die Abrechnungsarten. -/
inductive Abrechnungsart where
  | betriebskosten
  | gemeinschaftsanlagen
  | oeffentlicheAbgaben
  | erhaltungsVerbesserungsbeitraege
  deriving DecidableEq, Repr

/-- Ab wann die sechs Monate laufen. -/
inductive Fristbeginn where
  /-- Der Wortlaut: ab Auflage. -/
  | abAuflage
  /-- RS0083541: Vorlage und Belegeinsicht sind eine Einheit; ab dem späteren Tag. -/
  | abAuflageUndEinsicht
  /-- RS0083579: Wird bei der Einsicht eine Kopie verlangt, ab deren Erfüllung. -/
  | abKopie
  deriving DecidableEq, Repr

/-- Die Ereignisse. -/
structure Ereignisse where
  auflage : Datum
  einsicht : Datum
  /-- Tag, an dem die bei der Einsicht verlangte Kopie geliefert wurde (none: nicht verlangt). -/
  kopieGeliefert : Option Datum
  /-- Schlussabrechnung nach § 39 Abs 31 lit a (vor 2007 begründetes Wohnungseigentum): Frist um sechs Monate länger (lit b). -/
  schlussabrechnungNach39Abs31 : Bool
  deriving Repr

/-- Der Beginn nach der Lesart. -/
def beginn (l : Fristbeginn) (e : Ereignisse) : Datum :=
  match l with
  | .abAuflage => e.auflage
  | .abAuflageUndEinsicht => if Datum.le e.auflage e.einsicht then e.einsicht else e.auflage
  | .abKopie => e.kopieGeliefert.getD e.auflage

/-- § 19 Abs 1 Satz 6 mit § 39 Abs 31 lit b: die Zahl der Monate: sechs, bei der Schlussabrechnung nach Abs 31 lit a zwölf.

    @key p39/abs31/litb -/
def einwendungsMonate (e : Ereignisse) : Nat := if e.schlussabrechnungNach39Abs31 then 12 else 6

/-- § 19 Abs 1 Satz 6: Ende der Einwendungsfrist (`einwendungsMonate`; Handlung: Einwendung). -/
def einwendungsEnde (k : Fristkalender) (l : Fristbeginn) (e : Ereignisse) : Ende :=
  Regel.zivilrecht.ende k (Datum.toTag (Datum.plusMonate (beginn l e) (einwendungsMonate e)))

/-- § 19 Abs 1 Satz 6: Die Abrechnung über Betriebskosten, Gemeinschaftsanlagen und Abgaben gilt als endgültig geprüft und anerkannt,
    soweit nicht binnen der Frist (`einwendungsMonate`: sechs, nach § 39 Abs 31 lit b zwölf Monate) begründete Einwendungen erhoben werden. einwendung ist der Tag der Einwendung (none: keine),
    begruendet die Wertung. Für Erhaltungs- und Verbesserungsbeiträge sagt der Satz nichts (offen). Vor Fristablauf ohne Einwendung
    ist noch nichts anerkannt.

    @key p19/abs1/satz6 -/
def anerkannt (k : Fristkalender) (art : Abrechnungsart) (l : Fristbeginn) (e : Ereignisse) (einwendung : Option Datum)
    (begruendet : Wertung) (heute : Datum) : Wertung :=
  match art with
  | .erhaltungsVerbesserungsbeitraege => .offen
  | _ =>
    let ende := einwendungsEnde k l e
    let abgelaufen := Wertung.nicht (ende.rechtzeitig (Datum.toTag heute))
    match einwendung with
    | none => abgelaufen
    | some t => Wertung.und abgelaufen (Wertung.nicht (Wertung.und (ende.rechtzeitig (Datum.toTag t)) begruendet))

/-! ## § 19 Abs 2: Durchsetzung -/

/-- § 19 Abs 2 Satz 1: Kommt die Bauvereinigung nicht nach, ist sie auf Antrag eines Mieters oder sonstigen Nutzungsberechtigten vom Gericht
    zu verhalten. Ohne Antrag oder bei Erfüllung sagt der Satz nichts.

    @key p19/abs2/satz1 -/
def gerichtlichZuVerhalten (nachgekommen antrag : Bool) : Wertung := if !nachgekommen && antrag then .ja else .offen

/-- § 19 Abs 2 Satz 2 mit § 20 Abs 4 MRG (sinngemäß): Auftrag unter Strafandrohung, Höchststrafe und Frist (`MRG.AbrechnungUntermietzins`).

    @key p19/abs2/satz2 -/
def strafandrohung (weigert erscheintNicht antragNutzer : Bool) : Bool := auftragUnterStrafandrohung weigert erscheintNicht antragNutzer

/-- § 19 Abs 2 Satz 2: Ordnungsstrafe bis zu 2000 Euro, Auftragsfrist höchstens 14 Tage und angemessen. -/
def strafrahmen (cent tage : Nat) (angemessen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (ordnungsstrafeZulaessig cent)) (auftragsfrist14 tage angemessen)

/-- § 19 Abs 2 Satz 2: Verhängung bei ungerechtfertigtem Nichtentsprechen. -/
def strafeZuVerhaengen (entsprochen : Bool) (gerechtfertigt : Wertung) : Wertung :=
  ordnungsstrafeZuVerhaengen entsprochen gerechtfertigt

/-! ## Sätze -/

/-- Abrechnung 2028 ist bis 30. 6. 2029 zu legen (Samstag, also 2. 7. 2029); 2026 bis 30. 6. 2027 (Mittwoch). -/
theorem abrechnungsfrist_19 :
    abrechnungsEnde (argKalender .offen) 2028 = .am (Datum.toTag ⟨2029, 7, 2⟩) ∧
    abrechnungsEnde (argKalender .offen) 2026 = .am (Datum.toTag ⟨2027, 6, 30⟩) ∧
    abrechnungRechtzeitig (argKalender .offen) 2028 ⟨2029, 7, 2⟩ = .ja ∧
    abrechnungRechtzeitig (argKalender .offen) 2028 ⟨2029, 7, 3⟩ = .nein := by decide +kernel

/-- Die Posten: jeder ist einzeln nötig, die Werbeeinnahmen nur wenn es sie gibt. -/
theorem posten_merkmale :
    postenVollstaendig true ⟨true, true, true, true, true⟩ = true ∧ postenVollstaendig true ⟨false, true, true, true, true⟩ = false ∧
    postenVollstaendig true ⟨true, false, true, true, true⟩ = false ∧ postenVollstaendig false ⟨true, false, true, true, true⟩ = true ∧
    postenVollstaendig true ⟨true, true, false, true, true⟩ = false ∧ postenVollstaendig true ⟨true, true, true, false, true⟩ = false ∧
    postenVollstaendig true ⟨true, true, true, true, false⟩ = false := by decide

/-- Ausweis: alle Beträge; je ein Beispiel, bei dem nur einer fehlt. -/
theorem ausweis_merkmale :
    ausweisVollstaendig Ausweisposten.alle Ausweisposten.alle = true ∧
    (∀ p ∈ Ausweisposten.alle, ausweisVollstaendig Ausweisposten.alle (Ausweisposten.alle.filter (· != p)) = false) ∧
    ausweisVollstaendig [.nach14Abs7Z3] [.nach14Abs7Z3] = true ∧ ausweisVollstaendig [] [] = true := by decide

/-- Die Aufzählung des Satzes 3 enthält jeden der sechs Posten genau einmal. -/
theorem ausweisposten_sechs : (∀ p : Ausweisposten, p ∈ Ausweisposten.alle) ∧ Ausweisposten.alle.length = 6 := by
  refine ⟨fun p => ?_, by decide⟩
  cases p <;> decide

/-- Auflage, Übermittlung, Anwendbarkeit und ordnungsgemäße Rechnung. -/
theorem einsicht_und_auflage :
    auflageErfuellt 1 .ja = .ja ∧ auflageErfuellt 0 .ja = .nein ∧
    elektronischZuUebermitteln true = .ja ∧ elektronischZuUebermitteln false = .offen ∧ abschnittAnwendbar true = .nein ∧
    abschnittAnwendbar false = .offen ∧
    ordnungsgemaess .ja .ja .ja = .ja ∧ ordnungsgemaess .nein .ja .ja = .nein ∧ ordnungsgemaess .ja .nein .ja = .nein ∧
    ordnungsgemaess .ja .ja .nein = .nein ∧ ordnungsgemaess .ja .offen .ja = .offen := by decide

/-- Auflage am 8. 5. 2026: Ende 9. 11. 2026. Nach dem Ablauf ohne Einwendung anerkannt, am letzten Tag noch nicht; begründete
    fristgerechte Einwendung hindert, verspätete nicht; offene Begründung bleibt offen; Erhaltungsbeiträge offen. -/
theorem anerkennung_abrechnung :
    anerkannt (argKalender .offen) .betriebskosten .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, false⟩ none .ja ⟨2026, 11, 9⟩ = .nein ∧
    anerkannt (argKalender .offen) .betriebskosten .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, false⟩ none .ja ⟨2026, 11, 10⟩ = .ja ∧
    anerkannt (argKalender .offen) .gemeinschaftsanlagen .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, false⟩ (some ⟨2026, 11, 9⟩) .ja
      ⟨2027, 1, 1⟩ = .nein ∧
    anerkannt (argKalender .offen) .oeffentlicheAbgaben .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, false⟩ (some ⟨2026, 11, 10⟩) .ja
      ⟨2027, 1, 1⟩ = .ja ∧
    anerkannt (argKalender .offen) .betriebskosten .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, false⟩ (some ⟨2026, 9, 1⟩) .nein
      ⟨2027, 1, 1⟩ = .ja ∧
    anerkannt (argKalender .offen) .betriebskosten .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, false⟩ (some ⟨2026, 9, 1⟩) .offen
      ⟨2027, 1, 1⟩ = .offen ∧
    anerkannt (argKalender .offen) .erhaltungsVerbesserungsbeitraege .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, false⟩ none .ja
      ⟨2030, 1, 1⟩ = .offen := by decide +kernel

/-- § 39 Abs 31 lit b: Bei der Schlussabrechnung sind es zwölf Monate; am 9. 11. 2026 und noch am 10. 5. 2027 ist nichts anerkannt, die
    Einwendung vom 10. 11. 2026 hindert. -/
theorem schlussabrechnung_frist :
    einwendungsMonate ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, true⟩ = 12 ∧ einwendungsMonate ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, false⟩ = 6 ∧
    anerkannt (argKalender .offen) .betriebskosten .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, true⟩ none .ja ⟨2026, 11, 10⟩ = .nein ∧
    anerkannt (argKalender .offen) .betriebskosten .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, true⟩ none .ja ⟨2027, 5, 11⟩ = .ja ∧
    anerkannt (argKalender .offen) .betriebskosten .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 5, 8⟩, none, true⟩ (some ⟨2026, 11, 10⟩) .ja
      ⟨2028, 1, 1⟩ = .nein := by decide +kernel

/-- Die Lesarten zum Beginn unterscheiden sich: Einsicht am 1. 7. 2026 oder Kopie am 1. 8. 2026 verschieben das Ende. -/
theorem beginn_lesarten_abrechnung :
    beginn .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 7, 1⟩, some ⟨2026, 8, 1⟩, false⟩ = ⟨2026, 5, 8⟩ ∧
    beginn .abAuflageUndEinsicht ⟨⟨2026, 5, 8⟩, ⟨2026, 7, 1⟩, none, false⟩ = ⟨2026, 7, 1⟩ ∧
    beginn .abAuflageUndEinsicht ⟨⟨2026, 5, 8⟩, ⟨2026, 3, 1⟩, none, false⟩ = ⟨2026, 5, 8⟩ ∧
    beginn .abKopie ⟨⟨2026, 5, 8⟩, ⟨2026, 7, 1⟩, some ⟨2026, 8, 1⟩, false⟩ = ⟨2026, 8, 1⟩ ∧
    beginn .abKopie ⟨⟨2026, 5, 8⟩, ⟨2026, 7, 1⟩, none, false⟩ = ⟨2026, 5, 8⟩ ∧
    einwendungsEnde (argKalender .offen) .abAuflage ⟨⟨2026, 5, 8⟩, ⟨2026, 7, 1⟩, none, false⟩ ≠
      einwendungsEnde (argKalender .offen) .abAuflageUndEinsicht ⟨⟨2026, 5, 8⟩, ⟨2026, 7, 1⟩, none, false⟩ := by decide +kernel

/-- Durchsetzung: nur bei Nichterfüllung mit Antrag; Strafrahmen und Verhängung wie nach § 20 Abs 4 MRG. -/
theorem durchsetzung_19 :
    gerichtlichZuVerhalten false true = .ja ∧ gerichtlichZuVerhalten true true = .offen ∧ gerichtlichZuVerhalten false false = .offen ∧
    strafandrohung true false true = true ∧ strafandrohung false false true = false ∧ strafandrohung true true false = false ∧
    strafrahmen 200000 14 .ja = .ja ∧ strafrahmen 200001 14 .ja = .nein ∧ strafrahmen 200000 15 .ja = .nein ∧
    strafeZuVerhaengen false .nein = .ja ∧ strafeZuVerhaengen false .ja = .nein ∧ strafeZuVerhaengen true .nein = .nein := by decide

end AustrianLawLean.WGG.Jahresabrechnung
