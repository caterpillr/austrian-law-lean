import AustrianLawLean.ASVG.Anstaltspflege144
import AustrianLawLean.ASVG.RehaKur154a

/-!
# GSVG: Anstaltspflege, Pflegekostenzuschuss, Hauskrankenpflege und Rehabilitation (§§ 95 bis 99a)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 95 (`NOR40178464`),
§ 96 (`NOR40034694`), § 96a (`NOR12098575`), § 97 (`NOR40061380`), § 98 (`NOR40174394`), § 98a (`NOR40015883`),
§ 99 (`NOR12116034`), § 99a (`NOR40210903`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht. Dazu die SVS-Satzung
(2024 in der Fassung 2026, AVSV Nr. 67/2025 und 22/2026, und 2027, AVSV Nr. 83/2026), §§ 11, 12, 21, 31, 32.

Zitate:
* **§ 95 Abs 3 GSVG:** „nicht durch die Notwendigkeit ärztlicher Behandlung bedingt, so wird sie nicht gewährt“.
* **§ 96 Abs 1 GSVG:** „Anstaltspflege ist in der allgemeinen Gebührenklasse einer Krankenanstalt zu gewähren.“
* **§ 99 Abs 5 GSVG:** „für die Dauer von längstens vier Wochen gewährt“.
* **§ 99a Abs 7 GSVG:** „höchstens 28 Tage pro Kalenderjahr“.

Die wortgleichen Regeln des ASVG sind importiert (`ASVG.Anstaltspflege144`, `ASVG.RehaKur154a`). Die Zuzahlungsstufen
hängen am Richtsatz des § 150 Abs 1 lit a sublit bb GSVG, der 2026 und 2027 dem des ASVG gleich ist.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (RIS Justiz): `GSVG §95` 7, `§96` 4, `§97` 1, `§98` 1 Treffer, alle gelesen; `§96a`, `§98a`,
`§99`, `§99a` je 0. VwGH, VfGH, BVwG nicht abgefragt.

* OGH RS0109903 (`ECLI:AT:OGH0002:1998:RS0109903`): Eine Krankenanstalt für chronisch Kranke schließt nach § 95 Abs 2
  GSVG »von vornherein einen Anspruch auf Anstaltspflege aus«.
* OGH RS0109901 (`ECLI:AT:OGH0002:1998:RS0109901`): Beim Haus der Barmherzigkeit in Wien handelt es sich um eine
  Pflegeanstalt im Sinne des § 95 Abs 2 GSVG.
* OGH RS0109902 (`ECLI:AT:OGH0002:1998:RS0109902`): Anstaltspflege als Sachleistung in öffentlichen Anstalten, eigenen
  und Vertragsanstalten (§§ 97, 98 GSVG).

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Unionsrecht:** Die VO (EG) 883/2004 wurde nicht gelesen.

## Befunde

* **Spitalspflege nur, wenn ärztliche Behandlung nötig ist (`gsvg_pflegefall_nein`).**
* **Hauskrankenpflege zunächst vier Wochen, danach nur mit Bewilligung (`gsvg_hkp_vier_wochen`).**

**Annahmen:** (1) Beträge in Cent, Alter in vollendeten Jahren. (2) Die Satzungsbeträge sind nur für 2026 und 2027 belegt.

## Nicht modelliert

@nicht-modelliert p96/abs2/satz2: Der Vergütungstarif kann Pauschalsätze festlegen; die Höhe steht in der Satzung Anlage 1 Abschnitt 3, nicht gelesen
@nicht-modelliert p96a/t1/satz2: Zahlung an den, der die Kosten getragen hat; Empfänger, keine Höhe
@nicht-modelliert p97/t1: Grundsatzbestimmung: § 148 ASVG ist auf die Beziehungen zu fondsfinanzierten Anstalten anzuwenden; Folge regeln die Landesgesetze
@nicht-modelliert p98/abs1/satz2: Pflege in Vertragsanstalten steht der in fondsfinanzierten gleich; die Folge liegt in den anderen Funktionen dieses Moduls, die nicht nach der Anstalt unterscheiden
@nicht-modelliert p98/abs1/satz3: Verweis auf § 149 Abs 3, 3a, 3b, 4 und 6 ASVG (Fonds für private Anstalten); Zahlungsregeln zwischen Fonds und Anstalt
@nicht-modelliert p98/abs2/satz1: Grundsatzbestimmung zum Inhalt der Verträge; keine Folge für die versicherte Person
@nicht-modelliert p98/abs2/satz3: Pflicht der Anstalten, die e-card zu verwenden; Verwaltungspflicht
@nicht-modelliert p98a/t1/satz2: Bei Anstalten nach § 149 Abs 3 ASVG zahlt der Fonds den Betrag nach § 149 Abs 3 vorletzter Satz ASVG; Höhe nicht belegt
@nicht-modelliert p99/abs2: Erbringer (Pflegepersonal, Vertragspartner, Vertragseinrichtungen); Ort der Leistung
@nicht-modelliert p99a/abs2/satz1: Einleitung der Aufzählung der Maßnahmen
@nicht-modelliert p99a/abs2/z1: Unterbringung in Rehabilitationsanstalten; die Zuzahlung dazu rechnet `zuzahlungRehaGesamt`
@nicht-modelliert p99a/abs2/z2: Körperersatzstücke, orthopädische Behelfe und Hilfsmittel samt Instandsetzung; Höhe aus Verträgen
@nicht-modelliert p99a/abs2/z3/satz1: Ärztliche Hilfe, Heilmittel und Heilbehelfe im Anschluss an Maßnahmen der Z 1 und 2
@nicht-modelliert p99a/abs2/z3/satz2: Anmerkung des RIS zur Aufhebung der Z 4, kein Normtext
@nicht-modelliert p99a/abs3: Antrag beim Pensions- oder Unfallversicherungsträger und Weiterleitung; Zuständigkeit, keine Folge für den Anspruch
@nicht-modelliert p99a/abs4/satz1: Übertragung an den Pensionsversicherungsträger
@nicht-modelliert p99a/abs4/satz2: Kostenersatz zwischen Trägern
@nicht-modelliert p99a/abs4/satz3: Pauschalbeträge zwischen Trägern
@nicht-modelliert p99a/abs5: Koordinierungspflicht des Trägers
@nicht-modelliert p99a/abs6: Maßnahmen zur Festigung der Gesundheit und Gesundheitsvorsorge zählen nicht zur Rehabilitation; ihre Zuzahlung regelt `KvVorsorge`
@nicht-modelliert p99a/abs7/s1/satz4: Anmerkung 1 des RIS zu den kundgemachten Beträgen, kein Normtext
@nicht-modelliert p99a/abs7/z3/s1: Fortsetzung der RIS-Anmerkungen mit kundgemachten Beträgen, kein Normtext

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py`: Die zwei Überlebenden vertauschen Argumente symmetrischer Verknüpfungen in `anstaltspflege`.
`registrierung`, `gehoertDazu` und `reha` sind Weiterleitungen ohne gültigen Mutanten.
-/

-- Modultabelle: §§ 95 bis 99a GSVG, SVS-Satzung §§ 12, 21, 31, 32, OGH RS0109901, RS0109902, RS0109903 | `gsvg_pflegefall_nein`, `gsvg_hkp_vier_wochen`, `gsvg_zuschuss_unvertraglich`, `gsvg_reha_zuzahlung_2027`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.KvAnstalt

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 95: Anstaltspflege -/

/-- § 95 Abs 1 Satz 1, Abs 2 und 3: Pflichtleistung ohne zeitliche Grenze, wenn die Krankheit sie erfordert und ärztliche
    Behandlung nötig ist; die Unterbringung in einer Pflegeanstalt für chronisch Kranke oder einer Rehabilitations-
    Sonderkrankenanstalt ist keine Anstaltspflege.
    @key p95/abs1/satz1
    @key p95/abs2
    @key p95/abs3 -/
def anstaltspflege (behandlungNoetig artErfordert : Wertung) (pflegeanstaltChronisch rehaSonderkrankenanstalt : Bool) :
    Wertung :=
  if ASVG.Anstaltspflege144.giltAlsAnstaltspflege pflegeanstaltChronisch rehaSonderkrankenanstalt then
    ASVG.Anstaltspflege144.aerztlichBedingt behandlungNoetig artErfordert
  else nein

theorem gsvg_pflegefall_nein (p : Wertung) (a b : Bool) : anstaltspflege nein p a b = nein := by
  cases p <;> cases a <;> cases b <;> decide

theorem gsvg_anstaltspflege_beispiele :
    anstaltspflege ja ja false false = ja ∧ anstaltspflege ja nein false false = nein ∧
    anstaltspflege ja offen false false = offen ∧ anstaltspflege ja ja true false = nein ∧
    anstaltspflege ja ja false true = nein := by decide

/-- § 95 Abs 1 Satz 2 und 3: Lässt die Art der Krankheit es zu, medizinische Hauskrankenpflege statt Anstaltspflege; ist sie
    nicht möglich, ‚kann‘ Anstaltspflege gewährt werden.
    @key p95/abs1/satz2
    @key p95/abs1/satz3 -/
def form (hauskrankenpflegeZulaessig hauskrankenpflegeMoeglich : Bool) : ASVG.Anstaltspflege144.Form :=
  ASVG.Anstaltspflege144.form hauskrankenpflegeZulaessig hauskrankenpflegeMoeglich

theorem gsvg_hkp_vor_spital :
    form true true = .hauskrankenpflege ∧ form true false = .anstaltspflegeKann ∧ form false true = .anstaltspflege := by
  decide

/-! ## § 96: Gebührenklasse -/

/-- § 96 Abs 1 und Abs 2 Satz 1 und 3 mit Satzung §§ 31, 32: Kostenersatz für Sondergebühren in der Sonderklasse (Cent).
    Für Versicherte, die ärztliche Hilfe nur als Geldleistung nach § 85 Abs 2 lit c erhalten, und für jene, die diese
    Leistung nach § 85a gewählt oder beibehalten haben (`option85a`; die Wartezeit des Satzes 4 rechnet
    `sonderklasseNachOption`, vor ihrem Ablauf ist die Eingabe `nein`). Nach dem Vergütungstarif, höchstens 80 Prozent der
    Rechnung. Sonst ist die allgemeine Gebührenklasse die Sachleistung.
    @key p96/abs1
    @key p96/abs2/satz1
    @key p96/abs2/satz3 -/
def sonderklasseErsatz (nurGeldleistungBeiAerztlicherHilfe option85a : Wertung) (tarifbetrag rechnung : Nat) :
    Option Nat :=
  match oder nurGeldleistungBeiAerztlicherHilfe option85a with
  | ja => some (Nat.min tarifbetrag (rechnung * 80 / 100))
  | nein => some 0
  | offen => none

theorem gsvg_sonderklasse :
    sonderklasseErsatz ja nein 100000 100000 = some 80000 ∧ sonderklasseErsatz ja nein 50000 100000 = some 50000 ∧
    sonderklasseErsatz nein ja 100000 100000 = some 80000 ∧ sonderklasseErsatz nein nein 50000 100000 = some 0 ∧
    sonderklasseErsatz offen nein 50000 100000 = none ∧ sonderklasseErsatz nein offen 50000 100000 = none := by decide

/-- § 96 Abs 2 Satz 4: Bei einer Option auf Geldleistungen (§ 85a Abs 1 Z 1 oder 2) entsteht der Anspruch erst nach sechs
    Monaten; die Frist verkürzt sich um einen unmittelbar davor bestandenen Anspruch auf Geldleistungen. Die Regeln des
    § 105 Abs 2 erster und dritter Satz sind nicht berücksichtigt.
    @key p96/abs2/satz4 -/
def sonderklasseNachOption (monateSeitBeginn monateGeldleistungVorher : Nat) : Bool :=
  decide (6 ≤ monateSeitBeginn + monateGeldleistungVorher)

theorem gsvg_sonderklasse_wartezeit :
    sonderklasseNachOption 5 0 = false ∧ sonderklasseNachOption 6 0 = true ∧ sonderklasseNachOption 2 4 = true ∧
    sonderklasseNachOption 2 3 = false := by decide

/-! ## § 96a: Organtransplantation -/

/-- § 96a Satz 1 und 3: Notwendige Anmelde- und Registrierungskosten übernimmt die SVS; die Satzung (§ 21) sieht keine
    Obergrenze vor. `obergrenze` ist die der Satzung, sofern sie eine setzt.
    @key p96a/t1/satz1
    @key p96a/t1/satz3 -/
def registrierung (notwendig : Wertung) (kosten : Nat) (obergrenze : Option Nat) : Option Nat :=
  ASVG.Anstaltspflege144.registrierungsErsatz notwendig kosten obergrenze

theorem gsvg_registrierung :
    registrierung ja 120000 none = some 120000 ∧ registrierung nein 120000 none = some 0 ∧
    registrierung offen 120000 none = none := by decide

/-! ## §§ 98 und 98a: andere Anstalten, Pflegekostenzuschuss -/

/-- § 98 Abs 1 Satz 1: Aufnahme in eine andere Anstalt nur, wenn ein Vertragsverhältnis besteht (‚kann‘).
    @key p98/abs1/satz1 -/
def andereAnstalt (vertragsverhaeltnis : Bool) : Wertung := if vertragsverhaeltnis then offen else nein

theorem gsvg_andere_anstalt : andereAnstalt true = offen ∧ andereAnstalt false = nein := by decide

/-- § 98 Abs 2 Satz 2: Identität bis zum vollendeten 14. Lebensjahr nur im Zweifelsfall prüfen; `alter` in vollendeten Jahren.
    @key p98/abs2/satz2 -/
def identitaetPruefen (alter : Nat) (zweifelsfall : Bool) : Bool := decide (14 ≤ alter) || zweifelsfall

theorem gsvg_identitaet :
    identitaetPruefen 13 false = false ∧ identitaetPruefen 14 false = true ∧ identitaetPruefen 13 true = true := by decide

/-- § 98a Satz 1: Pflegekostenzuschuss, wenn ein Anspruch auf Anstaltspflege als Sachleistung besteht, sie aber nicht in
    Anspruch genommen wird.
    @key p98a/t1/satz1 -/
def pflegekostenzuschuss (anspruchAlsSachleistung sachleistungGenutzt : Wertung) : Wertung :=
  und anspruchAlsSachleistung (nicht sachleistungGenutzt)

theorem gsvg_zuschuss_nur_ohne_sachleistung :
    pflegekostenzuschuss ja nein = ja ∧ pflegekostenzuschuss ja ja = nein ∧ pflegekostenzuschuss nein nein = nein ∧
    pflegekostenzuschuss ja offen = offen := by decide

/-- § 98a Satz 3 mit Satzung § 12 Abs 1: Pauschalbetrag je Tag in Cent in einer Anstalt ohne Vertrag und ohne Fonds; 2026
    435,81 Euro, 2027 458,73 Euro. -/
def pauschaleJeTag : Nat → Option Nat
  | 2026 => some 43581
  | 2027 => some 45873
  | _ => none

/-- § 98a Satz 3 mit Satzung § 12: Zuschuss für `tage` Tage, höchstens die tatsächlichen Kosten; bei tages- oder
    nachtklinischer Leistung 80 Prozent des Pauschalbetrags je Tag.
    @key p98a/t1/satz3 -/
def zuschussUnvertraglich (jahr tage kosten : Nat) (tagesklinisch : Bool) : Option Nat :=
  (pauschaleJeTag jahr).map (fun p => Nat.min kosten ((if tagesklinisch then p * 80 / 100 else p) * tage))

theorem gsvg_zuschuss_unvertraglich :
    zuschussUnvertraglich 2026 3 500000 false = some 130743 ∧ zuschussUnvertraglich 2027 3 500000 false = some 137619 ∧
    zuschussUnvertraglich 2027 3 100000 false = some 100000 ∧ zuschussUnvertraglich 2027 1 100000 true = some 36698 ∧
    zuschussUnvertraglich 2028 1 100000 false = none := by decide

/-! ## § 99: Medizinische Hauskrankenpflege -/

/-- § 99 Abs 1, Abs 3 Satz 1, Abs 5 und 6: Sachleistung am Tag: Art der Krankheit erfordert sie und ärztliche Behandlung ist
    nötig (§ 95 Abs 3), auf ärztliche Anordnung, nicht in einer Einrichtung nach § 95 Abs 2, Leistungsart gehört dazu;
    bis zum 28. Tag desselben Versicherungsfalls, danach mit Bewilligung.
    @key p99/abs1
    @key p99/abs3/satz1
    @key p99/abs5/satz1
    @key p99/abs5/satz2
    @key p99/abs6 -/
def hauskrankenpflege (artErfordert behandlungNoetig : Wertung) (aerztlicheAnordnung inEinrichtungNach95Abs2 : Bool)
    (leistung : ASVG.Anstaltspflege144.Leistung) (tageGewaehrt : Nat) (bewilligung : Bool) : Wertung :=
  ASVG.Anstaltspflege144.hauskrankenpflege artErfordert behandlungNoetig aerztlicheAnordnung inEinrichtungNach95Abs2
    leistung tageGewaehrt bewilligung

/-- § 99 Abs 3 Satz 2 und 3: medizinische und qualifizierte Pflege, nicht Grundpflege und Haushalt.
    @key p99/abs3/satz2
    @key p99/abs3/satz3 -/
def gehoertDazu (l : ASVG.Anstaltspflege144.Leistung) : Bool := ASVG.Anstaltspflege144.gehoertDazu l

/-- § 99 Abs 4: Kostenersatz nach § 85 Abs 2 lit b, wenn weder Vertragspartner noch eigene Einrichtungen in Anspruch
    genommen wurden.
    @key p99/abs4 -/
def hkpKostenersatz (vertragspartnerOderEigene : Bool) (anspruch : Wertung) : Wertung :=
  ASVG.Anstaltspflege144.kostenersatz vertragspartnerOderEigene anspruch

theorem gsvg_hkp_vier_wochen :
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 28 false = ja ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 false = nein ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 true = ja ∧
    hauskrankenpflege ja ja false false .medizinischOderQualifiziert 1 false = nein ∧
    hauskrankenpflege ja ja true true .medizinischOderQualifiziert 1 false = nein ∧
    hauskrankenpflege ja nein true false .medizinischOderQualifiziert 1 false = nein ∧
    gehoertDazu .grundpflege = false ∧ gehoertDazu .haushalt = false ∧
    gehoertDazu .medizinischOderQualifiziert = true ∧ hkpKostenersatz false ja = ja ∧ hkpKostenersatz true ja = nein := by
  decide

/-! ## § 99a: Rehabilitation -/

/-- § 99a Abs 1: medizinische Rehabilitation im Anschluss an die Krankenbehandlung nach pflichtgemäßem Ermessen; nie ein
    individueller Anspruch (wie § 154a ASVG).
    @key p99a/abs1 -/
def reha (imAnschlussAnKrankenbehandlung : Wertung) : Wertung := ASVG.RehaKur154a.reha imAnschlussAnKrankenbehandlung

/-- § 99a Abs 2 Schlussteil: Reise- und Transportkosten ‚können‘ nach der Satzung unter Bedachtnahme auf die
    wirtschaftlichen Verhältnisse übernommen werden.
    @key p99a/abs2/s1 -/
def rehaReisekosten (beiZ1bis3OderAnpassung : Bool) : Wertung := if beiZ1bis3OderAnpassung then offen else nein

theorem gsvg_reha_nie_ja (w : Wertung) (b : Bool) : reha w ≠ ja ∧ rehaReisekosten b ≠ ja := by
  cases w <;> cases b <;> decide

theorem gsvg_reha_beispiele :
    reha nein = nein ∧ reha ja = offen ∧ rehaReisekosten true = offen ∧ rehaReisekosten false = nein := by decide

/-- § 99a Abs 7: Zuzahlung für den Aufenthalt in einer Rehabilitationsanstalt auf Rechnung der SVS (Cent), höchstens für 28
    Tage je Kalenderjahr und Person; `einkommenMonat` ist Erwerbseinkommen oder Pension. Bei besonderer sozialer
    Schutzbedürftigkeit nach Richtlinien weniger oder keine (`none`).
    @key p99a/abs7/satz1
    @key p99a/abs7/satz2
    @key p99a/abs7/z1
    @key p99a/abs7/z2
    @key p99a/abs7/z3/satz1
    @key p99a/abs7/s1/satz1
    @key p99a/abs7/s1/satz2
    @key p99a/abs7/s1/satz3 -/
def zuzahlungRehaGesamt (jahr einkommenMonat bisherImJahr neu : Nat) (aufKassenrechnung sozialSchutzbeduerftig : Bool) :
    Option Nat :=
  (ASVG.RehaKur154a.zuzahlung jahr einkommenMonat aufKassenrechnung sozialSchutzbeduerftig).map
    (· * ASVG.RehaKur154a.zuzahlungspflichtigeTage bisherImJahr neu)

theorem gsvg_reha_zuzahlung_2027 :
    zuzahlungRehaGesamt 2027 193295 0 1 true false = some 1157 ∧ zuzahlungRehaGesamt 2027 193296 0 1 true false = some 1983 ∧
    zuzahlungRehaGesamt 2027 251434 0 1 true false = some 1983 ∧ zuzahlungRehaGesamt 2027 251435 0 1 true false = some 2811 ∧
    zuzahlungRehaGesamt 2027 300000 0 35 true false = some 78708 ∧ zuzahlungRehaGesamt 2027 300000 21 14 true false = some 19677 ∧
    zuzahlungRehaGesamt 2027 300000 28 14 true false = some 0 ∧ zuzahlungRehaGesamt 2027 300000 0 14 false false = some 0 ∧
    zuzahlungRehaGesamt 2027 300000 0 14 true true = none := by decide

end AustrianLawLean.GSVG.KvAnstalt
