import AustrianLawLean.GSVG.KvBehelfe
import AustrianLawLean.GSVG.KvAnstalt
import AustrianLawLean.GSVG.KvVorsorge
import AustrianLawLean.GSVG.KvGeld
import AustrianLawLean.BSVG.KvKostenanteil

/-!
# BSVG: Zahnbehandlung, Zahnersatz, Hilfsmittel, Rehabilitation, Festigung und Verhütung (§§ 95 bis 96b, 100 bis 101a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 95 (`NOR40146697`),
§ 95a (`NOR40161702`), § 96 (`NOR40022070`), § 96a (`NOR40211474`), § 96b (`NOR40150975`), § 100 (`NOR40264420`), § 101
(`NOR40150976`), § 101a (`NOR40061347`).

Ergänzend gelesen: SVS-Satzung 2027 (AVSV Nr. 83/2026) §§ 8, 10 und Anlage 2 (vertragsloser Zustand), BGBl. II Nr. 386/2026
(Zuzahlung Rehabilitation 11,57, 19,83 und 28,11 €).

Zitate:
* **§ 95 Abs 1 BSVG:** „sind chirurgische Zahnbehandlung, konservierende Zahnbehandlung und Kieferregulierungen zu
  gewähren.“
* **§ 95a Abs 1 BSVG:** „bis zur Vollendung des 18. Lebensjahres“.
* **§ 96 Abs 1 BSVG:** „höchstens das 25fache der Höchstbeitragsgrundlage“.
* **§ 96a Abs 7 BSVG:** „darf für jede versicherte (pensionsbeziehende, angehörige) Person für höchstens 28 Tage pro
  Kalenderjahr eingehoben werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Abweichungen vom GSVG

Die Zahnbehandlung steht ohne die GSVG-Bedingung der Verhütung einer Gesundheitsschädigung oder Verunstaltung bei
Kieferregulierungen. Der Zahnersatz ist nur als unentbehrlicher genannt. § 80 Abs 3 lit h nennt ihn bei Kindern nicht.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: Justiz `BSVG §95` 5 Treffer, alle gelesen; `§95a` 0 Treffer. §§ 96 bis 101a nicht abgefragt.

* OGH RS0085831 (`ECLI:AT:OGH0002:1993:RS0085831`): Die Anbringung eines Zahnersatzes ist »nur dann zweckmäßig«, wenn sie
  erfolgreich oder zumindest erfolgversprechend war.
* OGH RS0119105 (`ECLI:AT:OGH0002:2004:RS0119105`): Ohne Vertragspartner gilt § 88 Abs 1 bis 3 entsprechend; Zuschüsse
  bei fehlenden Verträgen »sind ausschließlich Angelegenheit der Satzung«.

## Spannungen

**Verfassungsrechtliche Zweifel am § 95 Abs 3.** Der OGH hat die Gebrauchsdauer des Zahnersatzes dem VfGH vorgelegt
(RS0053723); der Ausgang ist nicht gelesen. **Modell:** Die Gebrauchsdauer wird nicht gerechnet.

## Befunde

* Eine Spange für erheblich fehlgestellte Zähne ist bis 18 Sachleistung (`bsvg_spange`).
* In einer Reha-Einrichtung zahlt man je Tag höchstens 28 Tage im Jahr zu (`bsvg_reha_zuzahlung_2027`).

## Annahmen

* Die Zuzahlung zur Rehabilitation richtet sich nach Richtsätzen, die für BSVG und ASVG gleich hoch sind; gerechnet wie
  `GSVG.KvAnstalt.zuzahlungRehaGesamt`.
* Beträge in Cent.

## Nicht modelliert

@nicht-modelliert p95/abs2/satz2: Ermächtigung der Satzung zur Kostenerstattung statt Sachleistung
@nicht-modelliert p95/abs2/satz3: Wahlfreiheit nach § 85 Abs 2 gilt entsprechend
@nicht-modelliert p95/abs3: Gebrauchsdauer für Zahnersatz in der Krankenordnung, nicht gelesen
@nicht-modelliert p95/abs4/satz1: Gleiche Höhe der Erstattungen bei Einrichtungen und Vertragspartnern
@nicht-modelliert p95/abs4/satz3: Kostendeckende Festsetzung und Veröffentlichung der Ambulatoriumsbeiträge
@nicht-modelliert p95/abs7: Fahrtkosten wie § 85 Abs 4 und 5 (`BSVG.KvLeistungen`)
@nicht-modelliert p95a/abs1/satz2: Ausschluss der Ambulatoriumsbeiträge für die Sachleistung
@nicht-modelliert p95a/abs2: Einheitliche Regeln in der Satzung zu Behandlungsbedürftigkeit und Qualität
@nicht-modelliert p95a/abs4: Kostenersatz ohne flächendeckende Versorgung nach der Satzung
@nicht-modelliert p96/abs1/satz3: Gebrauchsdauer für Hilfsmittel in der Krankenordnung
@nicht-modelliert p96/abs1/satz4: Begriffseinleitung; die lit rechnet `istHilfsmittel`
@nicht-modelliert p96/abs2: Dauerbedarf sinngemäß nach § 87 Abs 3, Maßstab für die Zuschusshöhe
@nicht-modelliert p96/abs3: Leihe nach § 87 Abs 8 sinngemäß
@nicht-modelliert p96/abs4: Fahrtkosten bei Anpassung wie § 85 Abs 4 und 5
@nicht-modelliert p96a/abs2/satz1: Einleitung der Maßnahmenliste
@nicht-modelliert p96a/abs2/z3/satz2: Aufhebungsanmerkung
@nicht-modelliert p96a/abs4/satz1: Übertragung an einen Pensionsversicherungsträger, Organisation
@nicht-modelliert p96a/abs4/satz2: Kostenersatz zwischen Trägern
@nicht-modelliert p96a/abs4/satz3: Pauschalbeträge zwischen Trägern
@nicht-modelliert p96a/abs5: Koordinierung der Träger
@nicht-modelliert p96a/abs7/s1/satz4: Anmerkung der Fassung mit den Beträgen
@nicht-modelliert p96a/abs7/z3/s1: Anmerkung der Fassung mit den Beträgen
@nicht-modelliert p96b/abs1/satz1: Aufgabe des Trägers zu Aufklärung und Beratung ohne Anspruch Einzelner
@nicht-modelliert p96b/abs1/satz2: Programme für Gruppen von Anspruchsberechtigten
@nicht-modelliert p96b/abs2: Vereinbarungen mit anderen Einrichtungen
@nicht-modelliert p96b/abs3: Beteiligung an Einrichtungen
@nicht-modelliert p100/abs2/satz1: Einleitung der Liste, die Ziffern sind Beispiele
@nicht-modelliert p100/abs2/z2/satz1: Einleitung der Ziele der Kuranstalt; die lit sind Eingabe
@nicht-modelliert p100/abs2/z2/lita: Ziel der Kuranstalt, unmittelbar drohende Krankheit; steckt in der Eingabe der Festigung
@nicht-modelliert p100/abs2/z2/litb: Ziel der Kuranstalt, Verschlimmerung; steckt in der Eingabe der Festigung
@nicht-modelliert p100/abs3/satz2: Zahlung bei Antritt im Voraus
@nicht-modelliert p100/abs4: Zuschüsse nach Richtlinien des Dachverbands, keine Höhe im Gesetz
@nicht-modelliert p101/abs2: Vereinbarungen mit anderen Einrichtungen
@nicht-modelliert p101/abs3: Beteiligung an Einrichtungen
@nicht-modelliert p101a/t1/satz2: Maßstab für die Satzung beim Service-Entgelt
@nicht-modelliert p101a/t1/satz3: Einhebung durch den Versicherungsträger

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 95 bis 96b, 100 bis 101a BSVG, SVS-Satzung §§ 8, 10, OGH RS0085831, RS0119105 | `bsvg_spange`, `bsvg_reha_zuzahlung_2027`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.KvZahnReha

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 95, 95a: Zahnbehandlung und Zahnersatz -/

/-- Art der Leistung nach § 95. -/
inductive Zahn where
  | chirurgisch
  | konservierend
  | kieferregulierung
  | zahnersatz
  deriving DecidableEq, Repr

/-- § 95 Abs 1 und Abs 2 Satz 1: chirurgische und konservierende Behandlung und Kieferregulierungen sind zu gewähren,
    soweit sie zweckmäßig und notwendig sind (§ 83 Abs 2). Zahnersatz wird nur als unentbehrlicher gewährt (OGH RS0085831:
    zweckmäßig); ist er nicht unentbehrlich, sagt § 95 nichts (`offen`).
    @key p95/abs1
    @key p95/abs2/satz1 -/
def zahnleistung (art : Zahn) (zweckmaessigUndNotwendig unentbehrlich : Wertung) : Wertung :=
  match art with
  | .zahnersatz =>
    if unentbehrlich = ja then zweckmaessigUndNotwendig
    else if zweckmaessigUndNotwendig = nein then nein else offen
  | .chirurgisch | .konservierend | .kieferregulierung => zweckmaessigUndNotwendig

/-- § 95 Abs 4 Satz 2: Kostenbeiträge im Zahnambulatorium für Leistungen außerhalb von Gesamtvertrag und Satzung und für
    Vorbeugung.
    @key p95/abs4/satz2 -/
def ambulatoriumKostenbeitrag (inGesamtvertragOderSatzung vorbeugung : Bool) : Bool := !inGesamtvertragOderSatzung || vorbeugung

/-- § 95 Abs 4a: keine kosmetischen Luxusleistungen und keine großen Risikokonstruktionen im Ambulatorium.
    @key p95/abs4a -/
def ambulatoriumDarf (festsitzend kosmetischerLuxus grossesRisiko : Bool) : Bool :=
  ASVG.Zahn153.ambulatoriumDarf festsitzend kosmetischerLuxus grossesRisiko

/-- § 95 Abs 5: bei Vertragszahnärzten und eigenen Einrichtungen die e-card vorlegen.
    @key p95/abs5 -/
def chipkarteVorzulegen (vertragspartner eigeneEinrichtung : Bool) : Bool := vertragspartner || eigeneEinrichtung

/-- § 95 Abs 6: ohne Vertragspartner gilt § 88 Abs 1 bis 3 entsprechend.
    @key p95/abs6 -/
def zahnZuschuss (satzungstarif : Option Nat) (vertragsbetrag kostenbeteiligung : Nat) : Nat × Nat :=
  KvKostenanteil.wahlarztZuschuss satzungstarif vertragsbetrag kostenbeteiligung

/-- Satzung Anlage 2: Ohne vertragliche Regelung 60 Prozent der nachgewiesenen Kosten, höchstens 350 € je Person und Tag
    (Cent). -/
def zahnOhneVertragAusSatzung (kosten : Nat) : Nat := Nat.min (kosten * 60 / 100) 35000

theorem bsvg_zahn :
    zahnleistung .konservierend ja nein = ja ∧ zahnleistung .chirurgisch nein ja = nein ∧
    zahnleistung .kieferregulierung offen ja = offen ∧ zahnleistung .zahnersatz ja ja = ja ∧ zahnleistung .zahnersatz nein ja = nein ∧
    zahnleistung .zahnersatz ja nein = offen ∧ zahnleistung .zahnersatz nein nein = nein ∧
    ambulatoriumKostenbeitrag true false = false ∧ ambulatoriumKostenbeitrag false false = true ∧
    ambulatoriumKostenbeitrag true true = true ∧ ambulatoriumDarf true true false = false ∧
    ambulatoriumDarf false true true = true ∧ chipkarteVorzulegen true false = true ∧ chipkarteVorzulegen false true = true ∧ chipkarteVorzulegen false false = false ∧ zahnZuschuss (some 1000) 0 0 = (800, 800) ∧
    zahnOhneVertragAusSatzung 10000 = 6000 ∧ zahnOhneVertragAusSatzung 100000 = 35000 := by decide

/-- § 95a Abs 1 Satz 1 und 3: Kieferregulierung als Sachleistung für behandlungsbedürftige Kinder und Jugendliche (erhebliche
    Zahn- oder Kieferfehlstellung) bis zum 18. Geburtstag. Wie § 94a GSVG.
    @key p95a/abs1/satz1
    @key p95a/abs1/satz3 -/
def spange (geburtstag beginn tag : Datum) (erheblicheFehlstellung : Wertung) : Wertung :=
  GSVG.KvBehelfe.spange geburtstag beginn tag erheblicheFehlstellung

/-- § 95a Abs 3: Kostenerstattung oder Zuschuss nach § 80 Abs 2 nur, solange der Gesamtvertrag die flächendeckende
    Sachleistung sichert.
    @key p95a/abs3 -/
def erstattungStattSachleistung (gesamtvertragSichert : Wertung) : Wertung :=
  GSVG.KvBehelfe.erstattungNach85Abs4 gesamtvertragSichert

theorem bsvg_spange :
    spange ⟨2012, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ja = ja ∧ spange ⟨2009, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ja = nein ∧
    spange ⟨2012, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ nein = nein ∧ erstattungStattSachleistung nein = nein ∧
    erstattungStattSachleistung ja = offen := by decide +kernel

/-! ## § 96: Hilfe bei körperlichen Gebrechen -/

/-- § 96 Abs 1 Satz 1: Zuschüsse ‚kann‘ die Satzung vorsehen, wenn das Gebrechen Gesundheit, Arbeitsfähigkeit oder
    Selbstsorge wesentlich beeinträchtigt, aber nicht, soweit ein Anspruch aus Unfallversicherung, Rehabilitation oder
    Versorgungsgesetz besteht.
    @key p96/abs1/satz1 -/
def zuschussMoeglich (wesentlichBeeintraechtigt : Wertung) (satzungSiehtVor : Bool)
    (ausUnfallversicherung ausRehabilitation ausVersorgungsgesetz : Wertung) : Wertung :=
  match GSVG.KvBehelfe.hilfsmittelAusgeschlossen ausUnfallversicherung ausRehabilitation ausVersorgungsgesetz with
  | .ja => nein
  | .nein => ASVG.Heilbehelfe137.zuschussMoeglich wesentlichBeeintraechtigt satzungSiehtVor false
  | .offen => if ASVG.Heilbehelfe137.zuschussMoeglich wesentlichBeeintraechtigt satzungSiehtVor false = nein then nein else offen

/-- § 96 Abs 1 Satz 4 lit a und b: Hilfsmittel ersetzen Körperteile oder mildern die Beeinträchtigung.
    @key p96/abs1/lita
    @key p96/abs1/litb -/
def istHilfsmittel (ersetztKoerperteil mildertBeeintraechtigung : Wertung) : Wertung :=
  GSVG.KvBehelfe.istHilfsmittel ersetztKoerperteil mildertBeeintraechtigung

/-- § 96 Abs 1 Satz 2: Höchstbetrag des Zuschusses: 25faches der Höchstbeitragsgrundlage für Körperersatzstücke und
    Krankenfahrstühle, sonst wie § 87 Abs 5 das Zehnfache.
    @key p96/abs1/satz2 -/
def hoechstbetrag (jahr : Nat) (koerperersatzstueck krankenfahrstuhl : Bool) : Option Nat :=
  GSVG.KvBehelfe.hoechstbetrag jahr koerperersatzstueck krankenfahrstuhl

/-- § 96 Abs 1 Schlussteil: freiwillig Krankenbehandlung und Anstaltspflege dazu, wenn notwendig und zweckmäßig und kein
    Anspruch aus der Krankheit.
    @key p96/abs1/s1 -/
def freiwilligeZusatzbehandlung (notwendigUndZweckmaessig anspruchAusKrankheit : Wertung) : Wertung :=
  GSVG.KvBehelfe.freiwilligeZusatzbehandlung notwendigUndZweckmaessig anspruchAusKrankheit

theorem bsvg_hilfsmittel :
    zuschussMoeglich ja true nein nein nein = offen ∧ zuschussMoeglich nein true nein nein nein = nein ∧
    zuschussMoeglich ja false nein nein nein = nein ∧ zuschussMoeglich ja true ja nein nein = nein ∧
    zuschussMoeglich ja true nein ja nein = nein ∧ zuschussMoeglich ja true nein nein ja = nein ∧
    istHilfsmittel ja nein = ja ∧ istHilfsmittel nein nein = nein ∧ hoechstbetrag 2027 true false = some 617500 ∧
    hoechstbetrag 2027 false true = some 617500 ∧ hoechstbetrag 2027 false false = some 247000 ∧
    freiwilligeZusatzbehandlung ja nein = offen ∧ freiwilligeZusatzbehandlung ja ja = nein := by decide

/-! ## §§ 96a, 96b: Rehabilitation -/

/-- § 96a Abs 1: medizinische Rehabilitation im Anschluss an die Krankenbehandlung nach pflichtgemäßem Ermessen.
    @key p96a/abs1 -/
def reha (imAnschlussAnKrankenbehandlung : Wertung) : Wertung := GSVG.KvAnstalt.reha imAnschlussAnKrankenbehandlung

/-- Maßnahmen nach § 96a Abs 2. -/
inductive Massnahme where
  | rehaAnstalt
  | koerperersatzUndHilfsmittel
  | aerztlicheHilfeImZusammenhang
  deriving DecidableEq, Repr

/-- § 96a Abs 2 Z 1 bis 3.
    @key p96a/abs2/z1
    @key p96a/abs2/z2
    @key p96a/abs2/z3/satz1 -/
def massnahmen : List Massnahme := [.rehaAnstalt, .koerperersatzUndHilfsmittel, .aerztlicheHilfeImZusammenhang]

/-- § 96a Abs 2 Schlussteil: Reise- und Transportkosten können bei diesen Maßnahmen und der Anpassung übernommen werden.
    @key p96a/abs2/s1 -/
def rehaReisekosten (beiZ1bis3OderAnpassung : Bool) : Wertung := GSVG.KvAnstalt.rehaReisekosten beiZ1bis3OderAnpassung

/-- Wo die Maßnahmen beantragt werden. -/
inductive Antragsstelle where
  | pensionsversicherung
  | unfallversicherung
  deriving DecidableEq, Repr

/-- § 96a Abs 3: Die Maßnahmen sind beim Pensions- oder Unfallversicherungsträger zu beantragen, der an die Krankenversicherung
    weiterleitet, soweit er nicht selbst gewährt.
    @key p96a/abs3 -/
def antragsstellen : List Antragsstelle := [.pensionsversicherung, .unfallversicherung]

/-- § 96a Abs 6: Festigung der Gesundheit und Gesundheitsvorsorge sind keine Rehabilitation.
    @key p96a/abs6 -/
def zaehltAlsReha (festigungOderGesundheitsvorsorge : Bool) : Wertung := if festigungOderGesundheitsvorsorge then nein else offen

/-- § 96a Abs 7: Zuzahlung je Verpflegstag nach Einkommen (2027 11,57, 19,83 oder 28,11 €), höchstens 28 Tage je Jahr, bei
    besonderer sozialer Schutzbedürftigkeit herabgesetzt oder keine (`none`).
    @key p96a/abs7/satz1
    @key p96a/abs7/satz2
    @key p96a/abs7/z1
    @key p96a/abs7/z2
    @key p96a/abs7/z3/satz1
    @key p96a/abs7/s1/satz1
    @key p96a/abs7/s1/satz2
    @key p96a/abs7/s1/satz3 -/
def zuzahlungReha (jahr einkommenMonat bisherImJahr neu : Nat) (aufKassenrechnung sozialSchutzbeduerftig : Bool) :
    Option Nat :=
  GSVG.KvAnstalt.zuzahlungRehaGesamt jahr einkommenMonat bisherImJahr neu aufKassenrechnung sozialSchutzbeduerftig

theorem bsvg_reha_zuzahlung_2027 :
    zuzahlungReha 2027 100000 0 1 true false = some 1157 ∧ zuzahlungReha 2027 100000 0 28 true false = some 32396 ∧
    zuzahlungReha 2027 100000 27 2 true false = some 1157 ∧ zuzahlungReha 2027 100000 28 5 true false = some 0 ∧
    zuzahlungReha 2027 100000 0 1 false false = some 0 ∧ zuzahlungReha 2027 100000 0 1 true true = none ∧
    zuzahlungReha 2027 300000 0 1 true false = some 2811 := by decide

theorem bsvg_reha_uebrige :
    reha ja ≠ ja ∧ massnahmen.length = 3 ∧ rehaReisekosten false = nein ∧ rehaReisekosten true = offen ∧
    antragsstellen = [.pensionsversicherung, .unfallversicherung] ∧ zaehltAlsReha true = nein ∧
    zaehltAlsReha false = offen := by decide

/-! ## §§ 100 bis 101a: Festigung, Verhütung, Chipkarte -/

/-- § 100 Abs 1 und Abs 2 Z 1 und 2: Maßnahmen zur Festigung ‚kann‘ der Träger gewähren.
    @key p100/abs1
    @key p100/abs2/z1 -/
def festigung (art : GSVG.KvVorsorge.Festigung) (finanziellVertretbar : Wertung) : Wertung :=
  match art with
  | .betriebshelfer => ASVG.RehaKur154a.kur finanziellVertretbar
  | _ => GSVG.KvVorsorge.festigung art finanziellVertretbar offen

/-- § 100 Abs 2 Z 3: Reisekosten in den Fällen der Z 1 und 2, nach Satzung und wirtschaftlichen Verhältnissen.
    @key p100/abs2/z3 -/
def reisekostenFestigung (art : GSVG.KvVorsorge.Festigung) : Wertung := GSVG.KvVorsorge.reisekostenFestigung art

/-- § 100 Abs 2 Z 4: Kosten für Betriebshelfer und Haushaltshelferinnen kommen in Betracht.
    @key p100/abs2/z4 -/
def betriebshelferKosten (finanziellVertretbar : Wertung) : Wertung := festigung .betriebshelfer finanziellVertretbar

/-- § 100 Abs 3 Satz 1: Zuzahlung wie nach § 96a Abs 7 (Höhe, Anpassung, Schutzbedürftigkeit), nicht bei bloßem Zuschuss;
    ohne die 28-Tage-Grenze ist der Betrag über 28 Tagen `none`.
    @key p100/abs3/satz1 -/
def festigungZuzahlung (jahr einkommenMonat bisherImJahr neu : Nat) (nurZuschuss schutzbeduerftig : Bool) : Option Nat :=
  GSVG.KvVorsorge.kurZuzahlung jahr einkommenMonat bisherImJahr neu nurZuschuss schutzbeduerftig

/-- § 101 Abs 1 Z 1 bis 4: Krankheitsverhütung als freiwillige Leistung (‚insbesondere‘), Reisekosten nur zu Z 1 bis 3.
    @key p101/abs1/satz1
    @key p101/abs1/z1
    @key p101/abs1/z2
    @key p101/abs1/z3
    @key p101/abs1/z4 -/
def verhuetung (v : GSVG.KvVorsorge.Verhuetung) : Wertung := GSVG.KvVorsorge.freiwilligeLeistung v

/-- § 101a Satz 1: Service-Entgelt nach § 31c ASVG von den Personen, die die Satzung bestimmt.
    @key p101a/t1/satz1 -/
def serviceEntgelt (nachSatzungEinzuheben : Bool) (jahr : Nat) : Option Nat :=
  GSVG.KvGeld.serviceEntgelt nachSatzungEinzuheben jahr

theorem bsvg_festigung :
    festigung .kuranstalt nein = nein ∧ festigung .kuranstalt ja = offen ∧ betriebshelferKosten nein = nein ∧
    betriebshelferKosten ja = offen ∧ reisekostenFestigung .betriebshelfer = nein ∧ reisekostenFestigung .kuranstalt = offen ∧
    festigungZuzahlung 2027 100000 0 10 false false = some 11570 ∧ festigungZuzahlung 2027 100000 0 10 true false = some 0 ∧
    festigungZuzahlung 2027 100000 20 9 false false = none ∧ verhuetung .massnahme = offen ∧
    verhuetung (.reisekosten false) = nein ∧ serviceEntgelt true 2027 = some 2810 ∧ serviceEntgelt false 2027 = none := by decide

theorem bsvg_hilfsmittel_offen_und_massnahmen :
    ambulatoriumDarf true false false = true ∧ ambulatoriumDarf true false true = false ∧
    zahnZuschuss none 5000 1000 = (4000, 5000) ∧ zuschussMoeglich ja true offen nein nein = offen ∧
    zuschussMoeglich nein true offen nein nein = nein ∧ zuschussMoeglich ja false offen nein nein = nein ∧
    massnahmen = [.rehaAnstalt, .koerperersatzUndHilfsmittel, .aerztlicheHilfeImZusammenhang] := by decide

end AustrianLawLean.BSVG.KvZahnReha
