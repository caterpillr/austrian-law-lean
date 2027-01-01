import AustrianLawLean.ASVG.Heilbehelfe137
import AustrianLawLean.ASVG.Beitraege31c73
import AustrianLawLean.GSVG.KvAnspruch
import AustrianLawLean.GSVG.KvBehandlung
import AustrianLawLean.GSVG.KvBehelfe
import AustrianLawLean.GSVG.KvGeld

/-!
# BSVG: Kostenanteil, Rezeptgebühr, Heilbehelfe und Wahlarzt (§§ 80, 86 bis 88)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 80 (`NOR40264416`),
§ 86 (`NOR40269478`), § 87 (`NOR40242781`), § 88 (`NOR40196070`).

Ergänzend gelesen: SVS-Satzung 2027 (AVSV Nr. 83/2026) §§ 8, 11, 37 bis 39a und BGBl. II Nr. 386/2026 § 6 (Beträge 2027:
Behandlungsbeitrag 13,97 €, Rezeptgebühr 7,90 €).

Zitate:
* **§ 80 Abs 2 BSVG:** „hat der Versicherte, soweit in diesem Bundesgesetz nichts anderes bestimmt wird, 20 vH der dem
  Versicherungsträger erwachsenden Kosten als Kostenanteil zu ersetzen.“
* **§ 80 Abs 3 lit h BSVG:** „mit Ausnahme von nicht unter § 95a fallenden Kieferregulierungen“.
* **§ 86 Abs 2 BSVG:** „Ein Kostenanteil der/des Versicherten (§ 80 Abs. 2) ist nicht einzuheben.“
* **§ 87 Abs 2 BSVG:** „10 % der Kosten, gerundet auf Cent, mindestens jedoch 20 % der Höchstbeitragsgrundlage“.
* **§ 88 Abs 1 BSVG:** „in der Höhe des Betrages, der bei Inanspruchnahme der entsprechenden Vertragspartner
  aufzuwenden gewesen wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Abweichungen vom GSVG

Der Kostenanteil ist gesetzlich (20 vH, nicht durch die Satzung gestaffelt), bei niedergelassenen Ärzten und für
chirurgisch konservierende Zahnbehandlung stattdessen ein Behandlungsbeitrag je Behandlungsfall und Quartal; keine
Ermäßigung auf 10 oder 5 Prozent, keine Obergrenze nach dem Einkommen. Bei Heilbehelfen 10 statt 20 Prozent. Eine
Befreiung der Organspende steht in § 80 Abs 3 nicht. Der Kinderausnahme fehlt bei Zahnersatz das Wort.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: Justiz `BSVG §80` 10 Treffer, `§88` 3, `§87` 1, `§86` nicht abgefragt, `§74` 6; VwGH `BSVG
§80` 0 Treffer in den Rechtssätzen. Alle angezeigten gelesen.

* OGH RS0085799 (`ECLI:AT:OGH0002:1991:RS0085799`): Die Ausnahmen des § 80 Abs 3 sollen die Selbstbeteiligung »nicht nur
  bei Sachleistungen sondern auch bei Geldleistungen ausschließen«. Die Befreiung gilt darum auch für Erstattungen.
* OGH RS0111541 (`ECLI:AT:OGH0002:1999:RS0111541`): »Es besteht kein durchsetzbarer Rechtsanspruch auf Gewährung von
  Sachleistungen in der Krankenversicherung.«
* OGH RS0106772 (`ECLI:AT:OGH0002:1996:RS0106772`): Solange der Träger im Inland eine zweckmäßige und ausreichende
  Behandlung bereitstellt, besteht »kein Anspruch auf Ersatz der tatsächlichen Kosten« einer gleichwertigen Therapie.
* OGH RS0119105 (`ECLI:AT:OGH0002:2004:RS0119105`): Kostenzuschuss und Kostenerstattung bei fehlenden Verträgen »sind
  ausschließlich Angelegenheit der Satzung«.
* OGH RS0083786 (`ECLI:AT:OGH0002:1990:RS0083786`): Bei einer Lenox-Hill-Orthese »handelt es sich um einen Heilbehelf«.

## Spannungen

**Heilbehelfe mitversicherter Kinder ab 15.** § 80 Abs 3 lit h nimmt den Kostenanteil für die Krankenbehandlung aus,
§ 87 Abs 2a Satz 2 verlangt auch von Angehörigen mindestens 20 Prozent der Höchstbeitragsgrundlage. Das Modell gibt
`none`, soweit die Kosten über der Schwelle liegen.

**Lesart zu § 88 Abs 1 Satz 1:** Ob vom Betrag der Kostenanteil abzuziehen ist, sagt der Satz nicht; das Modell gibt
beide Grenzen.

## Befunde

* Für Arzt und Zahnarzt fällt 2027 je Behandlungsfall und Quartal 13,97 Euro an (`bsvg_behandlungsbeitrag`).
* Bei Heilbehelfen zahlt man 10 Prozent, mindestens ein Fünftel des täglichen Höchstbetrags
  (`bsvg_heilbehelf_zehn_prozent`).
* Kinder zahlen für Krankenbehandlung nichts, für Zahnersatz ist das offen (`bsvg_befreiung`).

## Annahmen

* Beträge in Cent; Bruchteile werden abgerundet. Die Höchstbeitragsgrundlage je Tag kommt aus `ASVG.Heilbehelfe137`.
* Die Satzung kann den Behandlungsbeitrag höher festsetzen (§ 80 Abs 2 Satz 6); in der gelesenen Satzung 2027 wurde
  keine solche Festsetzung gefunden.

## Nicht modelliert

@nicht-modelliert p80/abs2/satz6: Ermächtigung der Satzung, den Behandlungsbeitrag zu erhöhen; Folge ist ein höherer Betrag, eine Festsetzung wurde in der Satzung 2027 nicht gefunden
@nicht-modelliert p80/abs2/satz8: Ermächtigung der Satzung für höhere Zuzahlungen; die Zuzahlungen der Satzung rechnet `zuzahlungProzent`
@nicht-modelliert p80/abs3/lita: Aufzählung der Leistungen; die Folge rechnet `befreitNachAbs3`
@nicht-modelliert p80/abs5/satz4: Verweis auf die Einhebungsregeln der §§ 33 Abs 2 und 36 bis 40, Teilzahlungen vorrangig auf Rückstände an Kostenanteilen; die Eintreibung rechnet `BSVG.Eintreibung`
@nicht-modelliert p80/abs6: Einbringung im Verwaltungsweg, Verfahrensregel
@nicht-modelliert p80/abs8/satz1: Kostenzuschuss für Protonen- und Kohlenstoffionenbestrahlung, Höhe durch Satzung; Folge ist ein Zuschuss
@nicht-modelliert p80/abs8/satz2: Orientierung der Höhe am Durchschnitt ausländischer Träger; keine Zahl im Gesetz
@nicht-modelliert p80/abs8/satz3: Anmerkung der Fassung mit den Beträgen; `behandlungsbeitrag` rechnet sie
@nicht-modelliert p86/abs2/satz1: Abrechnung mit Apotheken, keine Folge für Versicherte
@nicht-modelliert p86/abs2/satz3: Meldung der Apotheke an den Dachverband, keine Folge für Versicherte
@nicht-modelliert p86/abs2/z1: Inhalt der Datenmeldung für die Obergrenze
@nicht-modelliert p86/abs2/z2: Inhalt der Datenmeldung für die Versorgungsforschung
@nicht-modelliert p86/abs3/satz4: Ermächtigung zur verminderten Rezeptgebühr; in der gelesenen Satzung nicht gefunden, Folge wäre ein niedrigerer Betrag
@nicht-modelliert p86/abs3/satz5: Zahlungsweg an die abgebende Stelle
@nicht-modelliert p86/abs3/satz6: Vermerk auf dem Rezept
@nicht-modelliert p86/abs6/satz2: Anmerkung der Fassung mit den Beträgen
@nicht-modelliert p87/abs9: Fahrt- und Transportkosten bei Anpassung wie § 85 Abs 4 und 5 (`BSVG.KvLeistungen`)
@nicht-modelliert p88/abs3/satz3: Ermächtigung zur Übernahme von Reisekosten nach der Satzung
@nicht-modelliert p88/abs3/satz4: Weiterbehandlung durch Vertragspartner, Obliegenheit ohne ausgesprochene Folge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 80, 86 bis 88 BSVG, SVS-Satzung §§ 8, 11, 37 bis 39a, OGH RS0085799, RS0111541, RS0119105 | `bsvg_behandlungsbeitrag`, `bsvg_heilbehelf_zehn_prozent`, `bsvg_befreiung`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.KvKostenanteil

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Heilbehelfe137 (Aufteilung)

private def alle (ws : List Wertung) : Wertung := ws.foldl und ja

/-! ## § 80: Kostenanteil -/

/-- § 80 Abs 1: Art der Leistungserbringung. -/
inductive Erbringung where
  | sachleistung
  | kostenerstattung
  | kostenzuschuss
  deriving DecidableEq, Repr

/-- § 80 Abs 1: als Sachleistung, als Geldleistung durch Kostenerstattung oder durch Kostenzuschüsse.
    @key p80/abs1 -/
def erbringungsarten : List Erbringung := [.sachleistung, .kostenerstattung, .kostenzuschuss]

/-- § 80 Abs 2 Satz 3 und 5: Behandlungsbeitrag für ärztliche Hilfe und chirurgisch konservierende Zahnbehandlung durch
    niedergelassene Ärzte, Zahnärzte, Dentisten, Primärversorgungseinheiten und Gruppenpraxen (Cent; je Behandlungsfall und
    Quartal); 7,14 € im Gesetz, jährlich vervielfacht und auf Cent gerundet. `none` ohne kundgemachten Betrag.
    @key p80/abs2/satz3
    @key p80/abs2/satz5 -/
def behandlungsbeitrag : Nat → Option Nat
  | 2024 => some 1171
  | 2025 => some 1245
  | 2026 => some 1336
  | 2027 => some 1397
  | _ => none

/-- § 80 Abs 2 Satz 4: Mehrmalige Inanspruchnahme im Quartal ist ein Behandlungsfall, der Beitrag fällt einmal an.
    @key p80/abs2/satz4 -/
def behandlungsbeitragImQuartal (jahr : Nat) (schonImQuartalImFall : Bool) : Option Nat :=
  if schonImQuartalImFall then some 0 else behandlungsbeitrag jahr

theorem bsvg_behandlungsbeitrag :
    behandlungsbeitrag 2027 = some 1397 ∧ behandlungsbeitragImQuartal 2027 true = some 0 ∧
    behandlungsbeitragImQuartal 2027 false = some 1397 ∧ behandlungsbeitrag 2028 = none ∧
    behandlungsbeitrag 2024 = some 1171 ∧ behandlungsbeitrag 2025 = some 1245 ∧ behandlungsbeitrag 2023 = none := by decide

/-- 13,36 € mit der Aufwertungszahl 2027 (1,046) und kaufmännischer Rundung ergeben 13,97 €. -/
theorem bsvg_behandlungsbeitrag_aufwertung : (1336 * 1046 + 500) / 1000 = 1397 := by decide

/-- § 80 Abs 2 Satz 1 und 2 und Abs 7: Kostenanteil 20 Prozent der Kosten des Trägers (bei ambulanten Leistungen, die die
    Landesgesundheitsfonds abgelten, von der Pauschale der Satzung), abzüglich anderweitig gezahlter Beträge (nicht unter
    null).
    @key p80/abs2/satz1
    @key p80/abs2/satz2
    @key p80/abs7 -/
def kostenanteil (kostenOderPauschale anderweitigGezahlt : Nat) : Nat :=
  GSVG.KvAnspruch.betrag kostenOderPauschale 20 anderweitigGezahlt

/-- § 80 Abs 2 Satz 2 mit Satzung § 11: Pauschalbetrag je Quartal, Krankenhaus und Person in der Ambulanz (gleiche Satzung
    wie für das GSVG). -/
def ambulanzPauschale (jahr : Nat) : Option Nat := GSVG.KvAnspruch.ambulanzPauschale jahr

theorem bsvg_kostenanteil_zwanzig :
    kostenanteil 10000 0 = 2000 ∧ kostenanteil 10000 500 = 1500 ∧ kostenanteil 10000 3000 = 0 ∧
    ambulanzPauschale 2027 = some 14159 ∧ kostenanteil 14159 0 = 2831 ∧ erbringungsarten.length = 3 := by decide

/-- § 80 Abs 2 Satz 7 mit § 447f Abs 7 ASVG: Anstaltspflege hat keinen Kostenanteil, sondern einen Kostenbeitrag je Tag. Den
    Tagessatz setzt das Land, er ist Eingabe. Nach dem BSVG versicherte Personen und ihre Angehörigen zahlen, außer ambulant,
    bei Mutterschaft, Organspende und in den Fällen des § 80 Abs 3 lit b, d und g, unter 18 und über 28 Tage je Jahr.
    @key p80/abs2/satz7 -/
def anstaltspflegeBeitrag (ambulant mutterschaft organspendeOderAbs3Fall : Bool) (alter schonTage tage tagessatz : Nat) : Nat :=
  ASVG.Beitraege31c73.spitalsbeitrag ⟨true, ambulant, mutterschaft, organspendeOderAbs3Fall, alter⟩ schonTage tage tagessatz

theorem bsvg_spitalsbeitrag :
    anstaltspflegeBeitrag false false false 40 0 5 1000 = 5000 ∧ anstaltspflegeBeitrag false false false 17 0 5 1000 = 0 ∧
    anstaltspflegeBeitrag false true false 40 0 5 1000 = 0 ∧ anstaltspflegeBeitrag false false false 40 28 5 1000 = 0 ∧
    anstaltspflegeBeitrag false false false 40 26 5 1000 = 2000 ∧ anstaltspflegeBeitrag true false false 40 0 5 1000 = 0 ∧
    anstaltspflegeBeitrag false false true 40 0 5 1000 = 0 := by decide

/-- Art der Zuzahlung nach § 39 der SVS-Satzung. -/
inductive Zuzahlung where
  | metallgeruestProthese
  | kroneAnKlammerzahn
  | kieferorthopaedieAbnehmbar
  | reparaturKieferorthopaedie
  deriving DecidableEq, Repr

/-- § 80 Abs 2 Satz 8 mit Satzung § 39: Zuzahlung statt des Kostenanteils (Prozent der Vertragstarife). Wie im GSVG.
    @key p80/abs2/satz8 -/
def zuzahlungProzent : Zuzahlung → Nat
  | .metallgeruestProthese => 25
  | .kroneAnKlammerzahn => 25
  | .kieferorthopaedieAbnehmbar => 30
  | .reparaturKieferorthopaedie => 30

theorem bsvg_zuzahlung_wie_gsvg :
    some (zuzahlungProzent .metallgeruestProthese) = GSVG.KvAnspruch.prozent .zahnprothese false false ∧
    some (zuzahlungProzent .kieferorthopaedieAbnehmbar) = GSVG.KvAnspruch.prozent .kieferorthopaedieAbnehmbar false false ∧
    zuzahlungProzent .kroneAnKlammerzahn = 25 ∧ zuzahlungProzent .reparaturKieferorthopaedie = 30 := by decide

/-- § 80 Abs 2 Satz 9: Kostenerstattung sind 80 Prozent der Kosten nach den Vertragstarifen (Cent, abgerundet).
    @key p80/abs2/satz9 -/
def kostenerstattung (kostenNachTarif : Nat) : Nat := kostenNachTarif * 80 / 100

/-- § 80 Abs 2 Satz 10 und 11: Ein Kostenzuschuss (bei Fehlen vertraglicher Regelungen) übersteigt den zuletzt vertraglich zu
    zahlenden Betrag nicht; erhöht die Satzung ihn, sind 80 Prozent der tatsächlichen Kosten die Grenze.
    @key p80/abs2/satz10
    @key p80/abs2/satz11 -/
def kostenzuschussZulaessig (erhoehtDurchSatzung : Bool) (zuschuss letzterVertragsbetrag tatsaechlicheKosten : Nat) : Bool :=
  if erhoehtDurchSatzung then decide (zuschuss * 100 ≤ tatsaechlicheKosten * 80)
  else decide (zuschuss ≤ letzterVertragsbetrag)

theorem bsvg_erstattung_grenzen :
    kostenerstattung 10000 = 8000 ∧ kostenzuschussZulaessig false 500 500 10000 = true ∧
    kostenzuschussZulaessig false 501 500 10000 = false ∧ kostenzuschussZulaessig true 8000 500 10000 = true ∧
    kostenzuschussZulaessig true 8001 500 10000 = false := by decide

/-- Wer den Kostenanteil trägt (§ 80 Abs 2 Satz 12). -/
inductive Schuldner where
  | versicherter
  | ehegatteMitPensionsteilung
  deriving DecidableEq, Repr

/-- § 80 Abs 2 Satz 12: Bei Auszahlung der Pension an den Ehegatten oder Partner nach § 71 Abs 4 tritt diese Person an die
    Stelle, sofern eine oder einer der beiden es beantragt.
    @key p80/abs2/satz12 -/
def anteilSchuldner (pensionNach71Abs4 beantragt : Bool) : Schuldner :=
  if pensionNach71Abs4 && beantragt then .ehegatteMitPensionsteilung else .versicherter

/-- Leistung, für die die Kinderausnahme des § 80 Abs 3 lit h geprüft wird. -/
inductive KindLeistung where
  | krankenbehandlung
  | zahnbehandlung
  /-- Kieferregulierung nach § 95a. -/
  | kieferNach95a
  /-- Andere Kieferregulierung. -/
  | kieferSonst
  | krankentransport
  /-- Zahnersatz (§ 74 Abs 1 Z 3 nennt ihn neben der Zahnbehandlung). -/
  | zahnersatz
  | sonstige
  deriving DecidableEq, Repr

/-- § 80 Abs 3 lit a bis h: Die Befreiungsgründe als Merkmale. -/
structure Befreiungsgruende where
  /-- lit a: Leistungen nach §§ 81, 82, 82a, 97, 101 und § 96a ohne die Zuzahlung nach § 96a Abs 7. -/
  vorsorgeMutterschaftOderReha : Wertung
  /-- lit b: anzeigepflichtige übertragbare Krankheit. -/
  anzeigepflichtig : Wertung
  /-- lit d: Dialyse infolge Nierenerkrankung. -/
  dialyse : Wertung
  /-- lit g: Anstaltspflege, nicht ambulant, bei Arbeitsunfall oder Berufskrankheit. -/
  anstaltspflegeUnfall : Wertung
  /-- lit h: angehöriges Kind (§ 78 Abs 2 Z 2 bis 6 und Abs 4). -/
  angehoerigesKind : Wertung

/-- § 80 Abs 3: Ist kein Kostenanteil zu bezahlen? (Auch bei Geldleistungen, OGH RS0085799.) lit h gilt für Krankenbehandlung,
    Zahnbehandlung (ausgenommen Kieferregulierungen, die nicht unter § 95a fallen) und Krankentransporte; beim Zahnersatz
    eines Kindes sagt lit h nichts (`offen`).
    @key p80/abs3/satz1
    @key p80/abs3/litb
    @key p80/abs3/litd
    @key p80/abs3/litg
    @key p80/abs3/lith -/
def befreitNachAbs3 (l : KindLeistung) (g : Befreiungsgruende) : Wertung :=
  let kind : Wertung := match l with
    | .krankenbehandlung | .zahnbehandlung | .kieferNach95a | .krankentransport => g.angehoerigesKind
    | .zahnersatz => und g.angehoerigesKind offen
    | .kieferSonst | .sonstige => nein
  oder g.vorsorgeMutterschaftOderReha (oder g.anzeigepflichtig (oder g.dialyse (oder g.anstaltspflegeUnfall kind)))

theorem bsvg_befreiung :
    befreitNachAbs3 .krankenbehandlung ⟨nein, nein, nein, nein, ja⟩ = ja ∧
    befreitNachAbs3 .zahnbehandlung ⟨nein, nein, nein, nein, ja⟩ = ja ∧
    befreitNachAbs3 .kieferNach95a ⟨nein, nein, nein, nein, ja⟩ = ja ∧
    befreitNachAbs3 .krankentransport ⟨nein, nein, nein, nein, ja⟩ = ja ∧
    befreitNachAbs3 .kieferSonst ⟨nein, nein, nein, nein, ja⟩ = nein ∧
    befreitNachAbs3 .zahnersatz ⟨nein, nein, nein, nein, ja⟩ = offen ∧
    befreitNachAbs3 .zahnersatz ⟨nein, nein, nein, nein, nein⟩ = nein ∧
    befreitNachAbs3 .sonstige ⟨nein, nein, nein, nein, ja⟩ = nein ∧
    befreitNachAbs3 .sonstige ⟨ja, nein, nein, nein, nein⟩ = ja ∧
    befreitNachAbs3 .sonstige ⟨nein, ja, nein, nein, nein⟩ = ja ∧
    befreitNachAbs3 .sonstige ⟨nein, nein, ja, nein, nein⟩ = ja ∧
    befreitNachAbs3 .sonstige ⟨nein, nein, nein, ja, nein⟩ = ja ∧
    befreitNachAbs3 .krankenbehandlung ⟨nein, nein, nein, nein, nein⟩ = nein := by decide

/-- § 80 Abs 4 lit a bis c: Der Träger kann absehen: a) Anteil höchstens 1,09 € und unverhältnismäßige Kosten, b)
    Pauschbeträge, c) rückwirkende Erhöhung (für den erhöhten Teil). Ermessen, darum höchstens `ja` = erlaubt.
    @key p80/abs4/satz1
    @key p80/abs4/lita
    @key p80/abs4/litb
    @key p80/abs4/litc -/
def absehenErlaubt (anteilCent : Nat) (unverhaeltnismaessigeKosten pauschalverguetung rueckwirkendeErhoehung : Wertung) :
    Wertung :=
  oder (und (ofBool (decide (anteilCent ≤ 109))) unverhaeltnismaessigeKosten) (oder pauschalverguetung rueckwirkendeErhoehung)

/-- § 80 Abs 4 lit d mit Satzung § 39a: Während einer Chemo- oder Strahlentherapie wird auf Antrag kein Kostenanteil
    festgesetzt, außer die Zuzahlungen nach § 39 und der Mindestkostenanteil nach § 87; bei Angehörigen nur für deren
    Leistungen.
    @key p80/abs4/litd -/
def chemoBefreit (therapie antrag : Wertung) (zuzahlungOderMindestanteil : Bool) : Wertung :=
  if zuzahlungOderMindestanteil then nein else und therapie antrag

theorem bsvg_absehen :
    absehenErlaubt 109 ja nein nein = ja ∧ absehenErlaubt 110 ja nein nein = nein ∧ absehenErlaubt 5000 nein ja nein = ja ∧
    absehenErlaubt 5000 nein nein ja = ja ∧ chemoBefreit ja ja false = ja ∧ chemoBefreit ja nein false = nein ∧
    chemoBefreit ja ja true = nein ∧ anteilSchuldner true true = .ehegatteMitPensionsteilung ∧
    anteilSchuldner true false = .versicherter ∧ anteilSchuldner false true = .versicherter := by decide

/-- § 80 Abs 5 Satz 1: Eingehoben wird bei Vereinbarung von den Vertragspartnern, sonst nachträglich vom Träger.
    @key p80/abs5/satz1 -/
def einheber (vereinbarung : Bool) : GSVG.KvAnspruch.Einheber := GSVG.KvAnspruch.einheber vereinbarung

/-- § 80 Abs 5 Satz 2: längstens binnen eines Monats nach der Vorschreibung. Ob das Ende an einem freien Tag rückt, ist offen.
    @key p80/abs5/satz2 -/
def zahlungRechtzeitig (vorschreibung zahlungstag : Datum) : Wertung :=
  GSVG.KvAnspruch.zahlungRechtzeitig vorschreibung zahlungstag

/-- § 80 Abs 5 Satz 3: Wird mit den Beiträgen vorgeschrieben, wird der Anteil mit ihnen fällig (statt Satz 2).
    @key p80/abs5/satz3 -/
def faelligMitBeitraegen (mitBeitraegenVorgeschrieben : Bool) (beitragsFaelligkeit vorschreibungPlusMonat : Datum) : Datum :=
  if mitBeitraegenVorgeschrieben then beitragsFaelligkeit else vorschreibungPlusMonat

theorem bsvg_einhebung :
    zahlungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = ja ∧ zahlungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ = nein ∧
    einheber true = .vertragspartner ∧ einheber false = .traeger ∧
    faelligMitBeitraegen true ⟨2027, 5, 31⟩ ⟨2027, 4, 1⟩ = ⟨2027, 5, 31⟩ ∧
    faelligMitBeitraegen false ⟨2027, 5, 31⟩ ⟨2027, 4, 1⟩ = ⟨2027, 4, 1⟩ := by decide +kernel

/-! ## § 86: Heilmittel und Rezeptgebühr -/

/-- § 86 Abs 1: die notwendigen Arzneien und sonstigen Mittel zur Beseitigung oder Linderung der Krankheit oder Sicherung des
    Heilerfolgs.
    @key p86/abs1/satz1
    @key p86/abs1/lita
    @key p86/abs1/litb -/
def heilmittel (notwendigeArznei sonstigesMittelZumHeilzweck : Wertung) : Wertung :=
  GSVG.KvBehandlung.heilmittel notwendigeArznei sonstigesMittelZumHeilzweck

/-- § 86 Abs 2 Satz 2 und Abs 3 Satz 1 bis 3, Abs 4 bis 6: Was man für ein verordnetes Heilmittel zahlt (Cent): die
    Rezeptgebühr (2026 7,55 €, 2027 7,90 €), nie ein Kostenanteil; keine Gebühr bei anzeigepflichtiger übertragbarer
    Krankheit, sozialer Schutzbedürftigkeit oder erreichter Obergrenze, und wenn der Kassenverkaufspreis niedriger ist.
    @key p86/abs2/satz2
    @key p86/abs3/satz1
    @key p86/abs3/satz2
    @key p86/abs3/satz3
    @key p86/abs4
    @key p86/abs5
    @key p86/abs6/satz1 -/
def zuZahlen (jahr kassenverkaufspreis : Nat) (aufRezept kasseUebernimmt : Bool) (b : ASVG.Rezeptgebuehr.Befreiung) :
    Option Nat :=
  GSVG.KvBehandlung.zuZahlen jahr kassenverkaufspreis aufRezept kasseUebernimmt b

theorem bsvg_rezeptgebuehr :
    zuZahlen 2027 3000 true true {} = some 790 ∧ zuZahlen 2027 500 true true {} = some 0 ∧
    zuZahlen 2027 3000 true true { uebertragbareKrankheit := true } = some 0 ∧ zuZahlen 2028 3000 true true {} = none ∧
    heilmittel ja nein = ja ∧ heilmittel nein nein = nein := by decide

/-! ## § 87: Heilbehelfe -/

/-- § 87 Abs 1: Brillen, Einlagen, Bruchbänder und sonstige notwendige Heilbehelfe in einfacher und zweckentsprechender
    Ausführung.
    @key p87/abs1 -/
def gewaehrung (notwendig einfachUndZweckentsprechend : Wertung) : Wertung :=
  ASVG.Heilbehelfe137.gewaehrung notwendig einfachUndZweckentsprechend

/-- § 87 Abs 4 lit a und b: unter 15, mit erhöhter Familienbeihilfe oder sozial besonders schutzbedürftig trägt die Kasse
    auch den Eigenanteil.
    @key p87/abs4/satz1
    @key p87/abs4/lita
    @key p87/abs4/litb -/
def befreitVonAbs2 (geburtstag tag : Datum) (erhoehteFamilienbeihilfe sozialSchutzbeduerftig : Bool) : Bool :=
  ASVG.Heilbehelfe137.befreit geburtstag tag erhoehteFamilienbeihilfe sozialSchutzbeduerftig

/-- § 87 Abs 2 und 4 (Abs 5 Höchstbetrag eigens): Eigenanteil bei Heilbehelfen: Kosten bis 20 Prozent der
    Höchstbeitragsgrundlage (Tagesbetrag) trägt man selbst, darüber 10 Prozent, mindestens diesen Betrag. Befreite zahlen
    nichts; mitversicherte Kinder ohne Befreiung nach Abs 4 sind über der Schwelle `none` (Spannung).
    @key p87/abs2/satz1
    @key p87/abs2/satz2 -/
def heilbehelf (jahr kosten : Nat) (befreitAbs4 angehoerigesKind : Bool) : Option Aufteilung :=
  if befreitAbs4 then some ⟨kosten, 0⟩
  else (ASVG.Heilbehelfe137.anteil 20 jahr).bind (fun m =>
    if kosten ≤ m then some ⟨0, kosten⟩
    else if angehoerigesKind then none else some (ASVG.Heilbehelfe137.mitSchwelle m m kosten))

/-- § 87 Abs 2a Satz 1 und 2: Brillen und Kontaktlinsen: Schwelle und Mindestanteil 60 Prozent der
    Höchstbeitragsgrundlage, bei Angehörigen nach § 78 Abs 2 Z 2 bis 6 und Abs 4 nur 20 Prozent.
    @key p87/abs2a/satz1
    @key p87/abs2a/satz2 -/
def brille (jahr kosten : Nat) (befreitAbs4 angehoerigesKind : Bool) : Option Aufteilung :=
  if angehoerigesKind then heilbehelf jahr kosten befreitAbs4 angehoerigesKind
  else if befreitAbs4 then some ⟨kosten, 0⟩
  else ASVG.Heilbehelfe137.brille false jahr kosten

/-- § 87 Abs 2a Satz 3: Dreistärkengläser (Gleitsicht- und Trifokalgläser) werden nicht übernommen.
    @key p87/abs2a/satz3 -/
def glaeser (dreistaerken : Bool) (jahr kosten : Nat) (befreitAbs4 angehoerigesKind : Bool) : Option Aufteilung :=
  if dreistaerken then some ⟨0, kosten⟩ else brille jahr kosten befreitAbs4 angehoerigesKind

theorem bsvg_heilbehelf_zehn_prozent :
    ASVG.Heilbehelfe137.anteil 20 2027 = some 4940 ∧ heilbehelf 2027 4940 false false = some ⟨0, 4940⟩ ∧
    heilbehelf 2027 4941 false false = some ⟨1, 4940⟩ ∧ heilbehelf 2027 100000 false false = some ⟨90000, 10000⟩ ∧
    heilbehelf 2027 100000 true false = some ⟨100000, 0⟩ ∧ heilbehelf 2027 100000 false true = none ∧
    heilbehelf 2027 4000 false true = some ⟨0, 4000⟩ ∧ heilbehelf 2028 4000 false false = none ∧
    brille 2027 14820 false false = some ⟨0, 14820⟩ ∧ brille 2027 30000 false false = some ⟨15180, 14820⟩ ∧
    brille 2027 30000 false true = none ∧ brille 2027 30000 true false = some ⟨30000, 0⟩ ∧
    glaeser true 2027 30000 true false = some ⟨0, 30000⟩ ∧ glaeser false 2027 30000 false false = some ⟨15180, 14820⟩ := by
  decide

/-- § 87 Abs 3: Ständig benötigte, nur einmal oder kurzfristig verwendbare Behelfe: 10 Prozent ohne Schwelle; Befreite
    zahlen nichts, mitversicherte Kinder sind von Kostenanteilen der Krankenbehandlung befreit (§ 80 Abs 3 lit h).
    @key p87/abs3/satz1
    @key p87/abs3/satz2 -/
def dauerbedarf (kosten : Nat) (befreit : Bool) : Aufteilung :=
  if befreit then ⟨kosten, 0⟩ else ASVG.Heilbehelfe137.dauerbedarf kosten

/-- § 87 Abs 5: Was die Kasse höchstens übernimmt: die Satzung setzt einen Höchstbetrag, höchstens das Zehnfache der
    Höchstbeitragsgrundlage (Satzung § 8 Abs 1: genau dieses); beim Dauerbedarf für den Monatsbedarf.
    @key p87/abs5/satz1
    @key p87/abs5/satz2 -/
def kassenHoechstbetrag (jahr : Nat) : Option Nat := GSVG.KvBehelfe.hoechstbetrag jahr false false

/-- § 87 Abs 6 Satz 1 und 2: Gebrauchsdauer für Brillen mindestens drei Jahre.
    @key p87/abs6/satz1
    @key p87/abs6/satz2 -/
def gebrauchsdauerZulaessig (brille : Bool) (monate : Nat) : Bool := ASVG.Heilbehelfe137.gebrauchsdauerZulaessig brille monate

/-- § 87 Abs 7: Instandsetzung, wenn zweckentsprechend, mit den Eigenanteilen wie beim Neuen.
    @key p87/abs7/satz1
    @key p87/abs7/satz2 -/
def instandsetzung (zweckentsprechend : Wertung) (jahr kosten : Nat) : Option Aufteilung :=
  ASVG.Heilbehelfe137.instandsetzung zweckentsprechend jahr kosten

/-- § 87 Abs 8: Leihweise Behelfe: Ersatz selbst beschaffter Leihgebühren höchstens bis zum Vertragstarif; die
    Mindestbeteiligung nach Abs 2 gilt nicht.
    @key p87/abs8/satz1
    @key p87/abs8/satz2
    @key p87/abs8/satz3 -/
def leihersatzHoechstens (leihgebuehr vertragstarif : Nat) : Nat :=
  ASVG.Heilbehelfe137.leihersatzHoechstens leihgebuehr vertragstarif

/-- Satzung § 8 Abs 6: Eigenanteil von 58,14 € je Paar orthopädischer Schuhe für den nichtorthopädischen Teil, außer unter
    15 oder mit erhöhter Familienbeihilfe (Cent). -/
def schuhEigenanteil (befreitNachAbs4LitA : Bool) : Nat := if befreitNachAbs4LitA then 0 else 5814

theorem bsvg_behelfe_uebrige :
    gewaehrung ja ja = ja ∧ gewaehrung ja nein = nein ∧ befreitVonAbs2 ⟨2012, 1, 1⟩ ⟨2026, 12, 31⟩ false false = true ∧
    befreitVonAbs2 ⟨2012, 1, 1⟩ ⟨2027, 1, 1⟩ false false = false ∧ dauerbedarf 1000 false = ⟨900, 100⟩ ∧
    dauerbedarf 1000 true = ⟨1000, 0⟩ ∧ kassenHoechstbetrag 2027 = some 247000 ∧ gebrauchsdauerZulaessig true 35 = false ∧
    gebrauchsdauerZulaessig true 36 = true ∧ instandsetzung nein 2027 100 = some ⟨0, 100⟩ ∧ leihersatzHoechstens 900 700 = 700 ∧
    schuhEigenanteil false = 5814 ∧ schuhEigenanteil true = 0 := by decide

/-! ## § 88: Wahlarzt und Nothilfe -/

/-- § 88 Abs 1 und Satzung § 37: Wer nicht Vertragspartner oder eigene Einrichtungen in Anspruch nimmt, erhält als
    Zuschuss den Betrag, den der Vertragspartner gekostet hätte; hat die Satzung Einzelleistungstarife, 80 Prozent davon.
    Ob vom Vertragsbetrag die eigene Kostenbeteiligung abgeht, sagt Satz 1 nicht: untere und obere Grenze (Cent).
    Ohne Verträge bestimmt nur die Satzung (RS0119105).
    @key p88/abs1/satz1
    @key p88/abs1/satz2
    @key p88/abs1/satz3 -/
def wahlarztZuschuss (satzungstarif : Option Nat) (vertragsbetrag kostenbeteiligung : Nat) : Nat × Nat :=
  match satzungstarif with
  | some t => (t * 80 / 100, t * 80 / 100)
  | none => (vertragsbetrag - kostenbeteiligung, vertragsbetrag)

/-- § 88 Abs 1 Satz 4: Zahlt der Träger den Vertragspartner nicht nach Einzelleistungen, hat die Satzung Pauschbeträge für
    die Zuschüsse festzusetzen.
    @key p88/abs1/satz4 -/
def pauschbetragPflicht (vertragNachEinzelleistungen : Bool) : Bool := !vertragNachEinzelleistungen

/-- § 88 Abs 2: Die Krankenordnung kann den Zuschuss ausschließen, wenn im selben Versicherungsfall ein Vertragspartner oder
    eine eigene Einrichtung in Anspruch genommen wird.
    @key p88/abs2 -/
def ausschlussMoeglich (gleicherFallBeiVertragspartner : Bool) : Wertung := if gleicherFallBeiVertragspartner then offen else nein

/-- § 88 Abs 3 Satz 1: Nothilfe: im Inland bei Unfall, plötzlicher Erkrankung oder ähnlichem Ereignis darf man die nächste
    Ärztin, den nächsten Arzt oder die nächste Krankenanstalt nehmen, wenn ein Vertragspartner nicht rechtzeitig helfen kann.
    @key p88/abs3/satz1 -/
def nothilfe (inland unfallOderPloetzlich vertragNichtRechtzeitig : Wertung) : Wertung :=
  alle [inland, unfallOderPloetzlich, vertragNichtRechtzeitig]

/-- § 88 Abs 3 Satz 2 mit Satzung § 38 Abs 1: Zuschuss bei Nothilfe durch eine Nichtvertragsärztin oder einen
    Nichtvertragsarzt: das Doppelte des Wahlarztbetrags, höchstens 80 Prozent der tatsächlichen Kosten; bei anderen
    Nichtvertragspartnern der Vertragstarif, ebenfalls höchstens 80 Prozent.
    @key p88/abs3/satz2 -/
def nothilfeZuschuss (arzt : Bool) (wahlarztOderTarifbetrag tatsaechlicheKosten : Nat) : Nat :=
  Nat.min (if arzt then 2 * wahlarztOderTarifbetrag else wahlarztOderTarifbetrag) (tatsaechlicheKosten * 80 / 100)

/-- § 88 Abs 4: Bergung und Beförderung ins Tal bei Sport- und Touristikunfällen ohne Zuschuss.
    @key p88/abs4 -/
def bergungZuschuss (unfallBeiSportOderTouristik : Wertung) : Wertung := GSVG.KvGeld.bergungErsetzt unfallBeiSportOderTouristik

/-- § 88 Abs 5: Kein Zuschuss für approbierte Ärzte ohne das Recht nach Art 29 der Richtlinie 2005/36/EG.
    @key p88/abs5 -/
def approbierterArztZuschuss (approbiert rechtNachArt29 : Bool) : Wertung := if approbiert && !rechtNachArt29 then nein else offen

theorem bsvg_wahlarzt :
    wahlarztZuschuss (some 5000) 9999 100 = (4000, 4000) ∧ wahlarztZuschuss none 5000 1000 = (4000, 5000) ∧
    pauschbetragPflicht false = true ∧ pauschbetragPflicht true = false ∧ ausschlussMoeglich true = offen ∧
    ausschlussMoeglich false = nein ∧ nothilfe ja ja ja = ja ∧ nothilfe ja ja nein = nein ∧ nothilfe nein ja ja = nein ∧
    nothilfeZuschuss true 3000 10000 = 6000 ∧ nothilfeZuschuss true 5000 10000 = 8000 ∧
    nothilfeZuschuss false 5000 10000 = 5000 ∧ nothilfeZuschuss false 9000 10000 = 8000 ∧ bergungZuschuss ja = nein ∧
    bergungZuschuss nein = offen ∧ approbierterArztZuschuss true false = nein ∧ approbierterArztZuschuss true true = offen ∧
    approbierterArztZuschuss false false = offen := by decide

theorem bsvg_kostenanteil_listen_und_glaeser :
    erbringungsarten = [.sachleistung, .kostenerstattung, .kostenzuschuss] ∧ behandlungsbeitrag 2026 = some 1336 ∧
    glaeser false 2027 30000 false true = none ∧ glaeser false 2027 30000 true false = some ⟨30000, 0⟩ := by decide

end AustrianLawLean.BSVG.KvKostenanteil
