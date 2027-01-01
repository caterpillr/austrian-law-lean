import AustrianLawLean.KOVG.Pflegezulage
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Zusatzrente, Einkommen, Diätzuschuss und Familienzulage (§§ 12, 13, 14, 16, 17 KOVG 1957)

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl.
Nr. 152/1957, Gesetzesnummer `10008166`: § 12 (`NOR40170121`, seit 1. 7. 2015), § 13 (`NOR40019695`), § 14
(`NOR40019696`), § 16 (`NOR40170122`, seit 1. 7. 2015), § 17 (`NOR12109876`), § 41 (`NOR12113138`), § 111 Abs 2
(`NOR40170123`). Quelle aller
Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 12 und 16 in dieser Fassung seit 1. 7. 2015 (§ 115 Abs 16 Z 1). Seit 1. 2. 2017 keine Neubemessung der
einkommensabhängigen Renten (§ 113j Abs 1 Z 3) und für Beschädigte mit schon geltend gemachten Ansprüchen kein neuer
Antrag auf Zusatzrente oder Familienzulage (Z 5); auf Antrag gelten die Bestimmungen daher für Erstanträge (Z 6) und für
den Diätzuschuss (Z 5). Ob eine Entscheidung von Amts wegen nach § 12 Abs 3 noch ergeht, ist offen und nicht modelliert.
Die Funktion `zusatzrenteCent` gibt für einen Antrag, den § 113j ausschließt, `none`. Beträge nur 2025
bis 2027 (Anmerkungen des RIS zu §§ 12 und 14; 2027 die Verordnung BGBl. II Nr. 409/2026 (kundgemacht am 30. Dezember 2026, in Kraft seit 1. Jänner 2027),
die in die konsolidierten Paragraphen noch nicht eingearbeitet ist).

Zitate:
* **§ 12 Abs 1 KOVG:** „Schwerbeschädigte, die das 18. Lebensjahr vollendet haben, erhalten zur Sicherung ihrer
  Lebenshaltung zur Grundrente eine Zusatzrente, wenn sie kein Einkommen haben, das nach Abs. 2 die Gewährung einer
  Zusatzrente ausschließt.“
* **§ 12 Abs 2 KOVG:** „Die Zusatzrente ist – abgesehen von der in Abs. 3 enthaltenen Regelung – auf Antrag insoweit zu
  leisten, als das monatliche Einkommen (§ 13) des Schwerbeschädigten ohne Berücksichtigung der Grundrente und einer
  allfälligen Schwerstbeschädigtenzulage die Höhe des jeweiligen Richtsatzes für Pensionsberechtigte auf
  Witwen/Witwerpension gemäß § 293 Abs. 1 erster Satz lit. b des Allgemeinen Sozialversicherungsgesetzes, BGBl.
  Nr. 189/1955, nicht erreicht. Diese Grenze erhöht sich, falls Familienzulagen (§§ 16, 17) gebühren, um je € 42,30 (Anm. 1).
  Die Beträge sind in sinngemäßer Anwendung des § 63 Abs. 3 zu runden.“
* **§ 13 Abs 2 KOVG:** „Zum Einkommen im Sinne der Abs. 1, 5 und 6 zählen bei Verheirateten 30 v. H. des Einkommens des im
  gemeinsamen Haushalt lebenden Ehegatten.“
* **§ 13 Abs 3 KOVG:** „Bei schwankendem Einkommen gilt ein Zwölftel des innerhalb eines Kalenderjahres erzielten
  Einkommens (Abs. 1) als monatliches Einkommen.“
* **§ 14 Abs 1 KOVG:** „Schwerbeschädigten ist wegen der ihnen erwachsenden außergewöhnlichen Ausgaben für eine ihnen
  verordnete Diätverpflegung ein Zuschuß zu gewähren“. „Der Zuschuß gebührt auf Antrag zur Zusatzrente gemäß § 12“.
* **§ 14 Abs 2 KOVG:** „Treffen mehrere Ansprüche auf einen Zuschuß auf Grund verschiedener Versorgungsleistungen
  zusammen, so gebührt der Zuschuß nur zu einer Versorgungsleistung.“
* **§ 16 Abs 1 KOVG:** „Schwerbeschädigten gebührt auf Antrag zur Zusatzrente für jeden Familienangehörigen monatlich
  eine Familienzulage in doppelter Höhe des gemäß § 12 Abs. 2 zweiter Satz jeweils festgesetzten Betrages.“
* **§ 17 Abs 1 KOVG:** „Für Kinder gebührt die Familienzulage bis zum vollendeten 18. Lebensjahr. Die Bestimmungen des
  § 41 haben sinngemäß Anwendung zu finden.“
* **§ 41 Abs 1 Z 1 KOVG:** „wegen wissenschaftlicher oder sonstiger regelmäßiger Schul- oder Berufsausbildung sich noch
  nicht selbst erhalten kann, bis zur ordnungsmäßigen Beendigung der Ausbildung, längstens jedoch bis zur Vollendung des
  27. Lebensjahres.“
* **§ 111 Abs 2 KOVG:** die für Ehegatten maßgebenden Bestimmungen, darunter §§ 13 und 16, gelten sinngemäß für
  eingetragene Partner (`Angehoeriger.ehegatte` und `einkommenMonatCent` schließen sie ein).

## Rechtsprechung

VwGH, Abfragen `KOVG §12` (102 Treffer), `KOVG §13` (461 Treffer), `KOVG §14` (6 Treffer), 25. 12. 2026: Die
Rechtssätze betreffen die Berechnung des Einkommens im Einzelfall und die Fassungen vor 2015. Keine Entscheidung zur
heutigen Höhe der Zusatzrente.

## Befunde

* **Mehr Einkommen gibt nie mehr Zusatzrente (`zusatzrente_faellt`; Differenz zur Grenze, Beispiele in
  `zusatzrente_differenz`):** Seit 2015 gibt es nur eine Zusatzrente;
  je Euro Einkommen sinkt sie um einen Euro, bis sie beim Richtsatz (plus Erhöhung je Familienzulage) null ist
  (ErläutRV 527 BlgNR XXV. GP, Zu §§ 12 Abs 2 und 3).
* **Jede Familienzulage hebt die Grenze um 62,00 € und gibt 124,00 € (`familienzulage_2026`):** 2026.
* **Kinder bis 18, mit Ausbildung oder Gebrechen länger (`kind_alter`).**

**Annahmen:** (1) Der Richtsatz nach § 293 Abs 1 lit b ASVG ist Eingabe. (2) `familienzulagen` ist die Zahl der
gebührenden Familienzulagen. (3) „insoweit zu leisten, als“ wird als Differenz Grenze minus Einkommen gelesen.
(4) Die Voraussetzungen des § 41 „sinngemäß“: Ausbildung bis zum Ende der Ausbildung, längstens bis zum vollendeten 27.
Lebensjahr, nur solange sich das Kind deswegen nicht selbst erhalten kann und, an einer Einrichtung nach § 3 StudFG, bei
ernsthaftem und zielstrebigem Studium (alles in der Eingabe `ausbildung`); dauernde Unfähigkeit, sich selbst zu erhalten, wenn sie vor 18 oder während der Ausbildung eingetreten ist.
(5) Ob das Erlöschen mit der Verehelichung (§ 41 Abs 2) „sinngemäß“ auch für die Familienzulage gilt, ist offen
(`Wertung`).

## Nicht modelliert

* § 13 Abs 1 (Begriff des Einkommens, Sonderzahlungen), Abs 4 bis 6 (Land- und Forstwirtschaft, Sachbezüge, Umrechnung).
* § 12 Abs 3 (Entscheidung von Amts wegen ab 50 vH), § 17 Abs 2 (Zahlung an einen anderen).
* Die Übergangsregeln bis 2015 (zwei Zusatzrenten), § 113a Abs 2 und § 113i.
* § 64a Abs 1 Satz 2: Beim Zusammentreffen mit einer Witwen(Witwer)rente zählt deren Zusatzrente als Einkommen der
  Beschädigtenzusatzrente, wenn das günstiger ist; das Ruhen nach § 61.
* § 29 Abs 2: Diätzuschuss und Zusatzrente während einer stationären Behandlung.

@nicht-modelliert 10008166/p12/abs3: Entscheidung von Amts wegen ab 50 vH; Verfahren, Verhältnis zu § 113j offen.
@nicht-modelliert 10008166/p13/abs1: Begriff des Einkommens (dauernde Ertragsquellen, Familienleistungen, Sonderzahlungen); Eingabe.
@nicht-modelliert 10008166/p13/abs4: Einkommen aus Land- und Forstwirtschaft nach § 292 ASVG.
@nicht-modelliert 10008166/p13/abs5: Bewertung von Sachbezügen.
@nicht-modelliert 10008166/p13/abs6: Umrechnung fremder Währungen.
@nicht-modelliert 10008166/p17/abs2: Zahlung an einen anderen Empfänger bei zweckwidriger Verwendung.
@nicht-modelliert 10008166/p41/abs1: Waisenrente; nur die Altersregeln sinngemäß in `familienzulageKind`.
@nicht-modelliert 10008166/p41/abs2: Erlöschen der Waisenrente; für die Familienzulage offen (`familienzulageKind`).
@nicht-modelliert 10008166/p111/abs1: Verweise auf andere Bundesgesetze gelten in der jeweiligen Fassung; keine eigene Rechnung.
@nicht-modelliert 10008166/p111/abs2: eingetragene Partner; keine eigene Rechnung. Wer sie als `Angehoeriger.ehegatte` eingibt, wendet die
Gleichstellung für §§ 13 und 16 selbst an; die übrigen genannten Paragraphen sind hier nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13, 14, 16, 17 KOVG | `zusatzrente_differenz`, `familienzulage_2026`, `kind_alter`

namespace AustrianLawLean.KOVG.Zusatzrente

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KOVG.Leistungsbetrag
open AustrianLawLean.KOVG.Pflegezulage

/-- § 12 Abs 2 Satz 2 KOVG mit den Anmerkungen des RIS: Erhöhung der Einkommensgrenze je Familienzulage in Cent. -/
def erhoehungJeZulageCent (stichtag : Datum) : Option Nat :=
  if stichtag.jahr = 2025 then some 6040 else if stichtag.jahr = 2026 then some 6200
  else if stichtag.jahr = 2027 then some 6410 else none

/-- § 13 Abs 2 und 3 KOVG: monatliches Einkommen in Cent. `eigenesJahr` ist das Jahreseinkommen ohne Grundrente und
Schwerstbeschädigtenzulage, `ehegatte` das monatliche Einkommen des im gemeinsamen Haushalt lebenden Ehegatten ohne
dessen Grundrente und Schwerstbeschädigtenzulage nach dem KOVG (0 ohne solchen Ehegatten). Schwankendes Einkommen: ein
Zwölftel. Bei nicht durch 12 oder 10 teilbaren Beträgen rechnet das Modell in ganzen Cent nach unten (Lesart).
@key 10008166/p13/abs2
@key 10008166/p13/abs3 -/
def einkommenMonatCent (eigenesJahr ehegatte : Nat) : Nat := eigenesJahr / 12 + ehegatte * 30 / 100

/-- § 13 Abs 2 und 3: 12 000 € im Jahr und ein Ehegatte mit 1 000 € geben 1 300 € im Monat. -/
theorem zusatzrente_einkommen_beispiel : einkommenMonatCent 1200000 100000 = 130000 ∧ einkommenMonatCent 1200000 0 = 100000 := by
  decide

/-- § 12 Abs 2 KOVG: die Einkommensgrenze in Cent: Richtsatz plus je gebührende Familienzulage die Erhöhung.
@key 10008166/p12/abs2 -/
def grenzeCent (stichtag : Datum) (richtsatz familienzulagen : Nat) : Option Nat :=
  (erhoehungJeZulageCent stichtag).map fun e => richtsatz + familienzulagen * e

/-- § 12 Abs 1 und 2 KOVG mit § 113j Abs 1 Z 5 und 6: die monatliche Zusatzrente in Cent auf einen Antrag am `tag`.
`none`: die Person hat keinen Anspruch dem Grunde nach (nicht schwerbeschädigt oder noch keine 18), der Antrag ist nach
§ 113j ausgeschlossen, oder das Jahr ist nicht erfasst. `some 0`: Einkommen erreicht die Grenze.
@key 10008166/p12/abs1 -/
def zusatzrenteCent (schwer volljaehrig schonGeltendGemacht : Bool) (stichtag : Datum)
    (richtsatz familienzulagen einkommen : Nat) : Option Nat :=
  if !(schwer && volljaehrig && antragMoeglich .zusatzrente schonGeltendGemacht stichtag) then none
  else (grenzeCent stichtag richtsatz familienzulagen).map fun g => g - einkommen

/-- § 12 Abs 2: Im Erstantrag am 25. 12. 2026 mit angenommenem Richtsatz 1 300 €, einer Familienzulage und 1 000 €
Einkommen sind 362 € zu leisten; wer schon Ansprüche geltend gemacht hat, bekommt nichts Neues. -/
theorem zusatzrente_differenz :
    zusatzrenteCent true true false ⟨2026, 12, 25⟩ 130000 1 100000 = some 36200 ∧
    zusatzrenteCent true true false ⟨2026, 12, 25⟩ 130000 0 130000 = some 0 ∧
    zusatzrenteCent true true false ⟨2026, 12, 25⟩ 130000 0 129999 = some 1 ∧
    zusatzrenteCent true true true ⟨2026, 12, 25⟩ 130000 1 100000 = none ∧
    zusatzrenteCent false true false ⟨2026, 12, 25⟩ 130000 0 0 = none ∧
    zusatzrenteCent true false false ⟨2026, 12, 25⟩ 130000 0 0 = none := by decide

/-- Ausgewiesen (folgt aus der Definition als Differenz). § 12 Abs 2: Mehr Einkommen gibt nie mehr Zusatzrente. -/
theorem zusatzrente_faellt (s v g : Bool) (tag : Datum) (r f a b : Nat) (h : a ≤ b) (x y : Nat)
    (hx : zusatzrenteCent s v g tag r f a = some x) (hy : zusatzrenteCent s v g tag r f b = some y) : y ≤ x := by
  unfold zusatzrenteCent at hx hy
  split at hx
  · cases hx
  · split at hy
    · cases hy
    cases hg : grenzeCent tag r f with
    | none => simp [hg] at hx
    | some w =>
      simp [hg] at hx hy; omega

/-- Zu `zusatzrente_faellt`. -/
example : (26200 : Nat) ≤ 36200 :=
  zusatzrente_faellt true true false ⟨2026, 12, 25⟩ 130000 1 100000 110000 (by decide) _ _ (by decide) (by decide)

/-! ## Familienzulage (§§ 16, 17) -/

/-- § 16 Abs 1 KOVG: Familienzulage je Familienangehörigen und Monat in Cent.
@key 10008166/p16/abs1 -/
def familienzulageCent (stichtag : Datum) : Option Nat := (erhoehungJeZulageCent stichtag).map (2 * ·)

/-- § 16 Abs 1: 124,00 € im Jahr 2026, 120,80 € 2025; 2024 unbekannt (2027: `kovg_familienzulage_2027`). -/
theorem familienzulage_2026 :
    familienzulageCent ⟨2026, 1, 1⟩ = some 12400 ∧ familienzulageCent ⟨2025, 1, 1⟩ = some 12080 ∧
    familienzulageCent ⟨2024, 1, 1⟩ = none := by
  decide

/-- § 16 Abs 2 KOVG: die Familienangehörigen. -/
inductive Angehoeriger where
  | ehegatte
  /-- Geschiedener Ehegatte; `unterhalt`: Anspruch auf Unterhalt aus Urteil, Vergleich oder vorher eingegangenem Vertrag. -/
  | geschiedenerEhegatte (unterhalt : Bool)
  /-- Eheliche, uneheliche und Wahlkinder. -/
  | kind
  /-- Pflege- und Stiefkinder; `ueberwiegendErhalten`. -/
  | pflegeOderStiefkind (ueberwiegendErhalten : Bool)
  deriving DecidableEq, Repr

/-- § 16 Abs 2 KOVG: Ist die Person Familienangehörige?
@key 10008166/p16/abs2 -/
def istAngehoeriger : Angehoeriger → Bool
  | .ehegatte => true
  | .geschiedenerEhegatte u => u
  | .kind => true
  | .pflegeOderStiefkind e => e

/-- § 16 Abs 2: die vier Ziffern. -/
theorem kovg_familienangehoerige :
    istAngehoeriger .ehegatte = true ∧ istAngehoeriger (.geschiedenerEhegatte true) = true ∧
    istAngehoeriger (.geschiedenerEhegatte false) = false ∧ istAngehoeriger .kind = true ∧
    istAngehoeriger (.pflegeOderStiefkind true) = true ∧ istAngehoeriger (.pflegeOderStiefkind false) = false := by
  decide

/-- § 16 Abs 1 mit § 17 Abs 1 und § 41 KOVG: Gebührt die Familienzulage für ein Kind am Stichtag? § 16 Abs 1 verlangt, dass
die Person schwerbeschädigt ist (`schwer`), die Zulage zur Zusatzrente gebührt (`zurZusatzrente`) und beantragt ist
(`beantragt`); fehlt eines, `.nein`. Ob der Antrag nach § 113j noch gestellt werden kann, sagt
`Leistungsbetrag.antragMoeglich`. Die Vollendung der Lebensjahre nach `Datum.vollendetAmAnfang` (Lesart wie in
`KOVG/Rente.lean`; Beginn und Ende der Zahlung nach Monaten sind nicht modelliert). `ausbildung`: die Voraussetzungen des § 41
Abs 1 Z 1 (Annahme 4). `gebrechenFrueh`: dauernd außerstande, sich selbst zu erhalten, mit Eintritt vor 18 oder während der
Ausbildung. `verheiratet`: mit Unterhaltsanspruch gegen den Ehegatten (§ 41 Abs 2; ob sinngemäß, offen). `none` vor dem
1. 7. 2015 (Fassung des § 16).
@key 10008166/p17/abs1 -/
def familienzulageKind (geburt stichtag : Datum) (schwer zurZusatzrente beantragt ausbildung gebrechenFrueh verheiratet : Bool) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2015, 7, 1⟩ then none
  else some (
    if !(schwer && zurZusatzrente && beantragt) then .nein
    else if !Datum.vollendetAmAnfang geburt stichtag 18 ||
        (ausbildung && !Datum.vollendetAmAnfang geburt stichtag 27) || gebrechenFrueh
    then (if verheiratet then .offen else .ja)
    else .nein)

/-- Ausgewiesen (Beispiele). § 17 Abs 1: beide Seiten der Grenzen 18 und 27 (Geburt am 15. 5.; das Lebensjahr ist mit Ablauf des 14. 5. vollendet). -/
theorem kind_alter :
    familienzulageKind ⟨2008, 5, 15⟩ ⟨2026, 5, 14⟩ true true true false false false = some .ja ∧
    familienzulageKind ⟨2008, 5, 15⟩ ⟨2026, 5, 15⟩ true true true false false false = some .nein ∧
    familienzulageKind ⟨2008, 5, 15⟩ ⟨2026, 5, 15⟩ true true true true false false = some .ja ∧
    familienzulageKind ⟨1999, 5, 15⟩ ⟨2026, 5, 14⟩ true true true true false false = some .ja ∧
    familienzulageKind ⟨1999, 5, 15⟩ ⟨2026, 5, 15⟩ true true true true false false = some .nein ∧
    familienzulageKind ⟨1980, 1, 1⟩ ⟨2026, 1, 1⟩ true true true false true false = some .ja ∧
    familienzulageKind ⟨2010, 1, 1⟩ ⟨2026, 1, 1⟩ true true true false false true = some .offen ∧
    familienzulageKind ⟨2010, 1, 1⟩ ⟨2015, 6, 30⟩ true true true false false false = none ∧
    familienzulageKind ⟨2010, 1, 1⟩ ⟨2015, 7, 1⟩ true true true false false false = some .ja := by decide

/-- § 16 Abs 1: Ohne Schwerbeschädigung, ohne Zusatzrente oder ohne Antrag gibt es die Zulage für das Kind nicht. -/
theorem kind_nur_mit_voraussetzungen (s z a : Bool) (h : (s && z && a) = false) (geburt : Datum) (au g v : Bool) :
    familienzulageKind geburt ⟨2026, 1, 1⟩ s z a au g v = some .nein := by
  have hd : Datum.lt ⟨2026, 1, 1⟩ ⟨2015, 7, 1⟩ = false := by decide
  simp [familienzulageKind, hd, h]

/-- Zu `kind_nur_mit_voraussetzungen`: ein Kind von 10 ohne Zusatzrente. -/
example : familienzulageKind ⟨2016, 1, 1⟩ ⟨2026, 1, 1⟩ true false true false false false = some .nein :=
  kind_nur_mit_voraussetzungen _ _ _ (by decide) _ _ _ _

/-- § 17 Abs 3 KOVG: Für ein Kind wird die Familienzulage nur einmal geleistet: Unter mehreren Anspruchsberechtigten steht
sie dem zu, der ausschließlich oder überwiegend sorgt. `sorgt` je Anspruch. Sorgt keiner oder mehr als einer, `none`.
@key 10008166/p17/abs3 -/
def empfaenger (ansprueche : List (Nat × Bool)) : Option Nat :=
  match ansprueche with
  | [(p, _)] => some p
  | _ => match ansprueche.filter (·.2) with
    | [(p, _)] => some p
    | _ => none

/-- § 17 Abs 3: der überwiegend Sorgende; ein einziger Anspruch braucht diese Frage nicht. -/
theorem familienzulage_nur_einmal :
    empfaenger [(1, false), (2, true)] = some 2 ∧ empfaenger [(1, false)] = some 1 ∧
    empfaenger [(1, false), (2, false)] = none ∧ empfaenger [(1, true), (2, true)] = none ∧ empfaenger [] = none := by
  decide

/-! ## Diätzuschuss (§ 14) -/

/-- § 14 Abs 1 KOVG: die Erkrankung, wegen der eine Diätverpflegung verordnet ist. Die Minderung der Erwerbsfähigkeit
(`mde`, nach §§ 7 und 9 Abs 1) betrifft die jeweilige Erkrankung. -/
inductive Erkrankung where
  | zuckerkrankheit (mde : Nat)
  /-- Chronische Erkrankungen des Magens, Darmes, der Gallenblase, Leber und Nieren, mit `mde` insgesamt. -/
  | magenDarmLeberNieren (mde : Nat)
  | nierenMitDialyse
  deriving DecidableEq, Repr

/-- § 14 Abs 1 KOVG: die drei Betragsgruppen (Anm. 1, 2, 3 des RIS) in Cent. -/
def diaetBetragCent (stichtag : Datum) (gruppe : Nat) : Option Nat :=
  if stichtag.jahr = 2025 then
    if gruppe = 1 then some 4770 else if gruppe = 2 then some 9550 else if gruppe = 3 then some 14320 else none
  else if stichtag.jahr = 2026 then
    if gruppe = 1 then some 4900 else if gruppe = 2 then some 9810 else if gruppe = 3 then some 14710 else none
  else if stichtag.jahr = 2027 then
    if gruppe = 1 then some 5070 else if gruppe = 2 then some 10140 else if gruppe = 3 then some 15210 else none
  else none

/-- § 14 Abs 1 KOVG: die Betragsgruppe der Erkrankung; `none`, wenn § 14 dafür keinen Betrag nennt. Die Minderung bei der
Zuckerkrankheit: ab 70 vH Gruppe 3, „50/60 vH“ Gruppe 2 (Lesart: 45 bis 64 über § 9 Abs 1, ab 65 Gruppe 3), darunter Gruppe 1. -/
def diaetGruppe : Erkrankung → Option Nat
  | .zuckerkrankheit m => some (if 65 ≤ m then 3 else if 45 ≤ m then 2 else 1)
  | .magenDarmLeberNieren m => if 45 ≤ m then some 1 else none
  | .nierenMitDialyse => some 3

/-- § 14 Abs 1 KOVG: monatlicher Zuschuss in Cent. Er gebührt Schwerbeschädigten auf Antrag zur Zusatzrente. `none`: kein
Anspruch nach diesen Voraussetzungen oder Jahr nicht erfasst.
@key 10008166/p14/abs1 -/
def diaetCent (stichtag : Datum) (schwer beziehtZusatzrente : Bool) (e : Erkrankung) : Option Nat :=
  if !(schwer && beziehtZusatzrente) then none else (diaetGruppe e).bind (diaetBetragCent stichtag)

/-- § 14 Abs 1: die Gruppen an den Grenzen. -/
theorem diaet_stufen :
    diaetCent ⟨2026, 1, 1⟩ true true (.zuckerkrankheit 40) = some 4900 ∧
    diaetCent ⟨2026, 1, 1⟩ true true (.zuckerkrankheit 45) = some 9810 ∧
    diaetCent ⟨2026, 1, 1⟩ true true (.zuckerkrankheit 60) = some 9810 ∧
    diaetCent ⟨2026, 1, 1⟩ true true (.zuckerkrankheit 64) = some 9810 ∧
    diaetCent ⟨2026, 1, 1⟩ true true (.zuckerkrankheit 65) = some 14710 ∧
    diaetCent ⟨2026, 1, 1⟩ true true (.zuckerkrankheit 70) = some 14710 ∧
    diaetCent ⟨2026, 1, 1⟩ true true (.magenDarmLeberNieren 40) = none ∧
    diaetCent ⟨2026, 1, 1⟩ true true (.magenDarmLeberNieren 50) = some 4900 ∧
    diaetCent ⟨2026, 1, 1⟩ true true .nierenMitDialyse = some 14710 ∧
    diaetCent ⟨2026, 1, 1⟩ true false .nierenMitDialyse = none ∧ diaetCent ⟨2026, 1, 1⟩ false true .nierenMitDialyse = none := by decide

/-- § 14 Abs 1 und § 16 Abs 1 nach der Verordnung BGBl. II Nr. 409/2026: Diätzuschuss und Erhöhung je Familienzulage am
Jahreswechsel; 2028 nicht bekannt. -/
theorem kovg_zusatzbetraege_2027 :
    diaetCent ⟨2026, 12, 31⟩ true true .nierenMitDialyse = some 14710 ∧
    diaetCent ⟨2027, 1, 1⟩ true true .nierenMitDialyse = some 15210 ∧
    diaetCent ⟨2027, 1, 1⟩ true true (.zuckerkrankheit 40) = some 5070 ∧
    diaetCent ⟨2027, 12, 31⟩ true true (.zuckerkrankheit 45) = some 10140 ∧
    diaetCent ⟨2028, 1, 1⟩ true true .nierenMitDialyse = none ∧
    erhoehungJeZulageCent ⟨2026, 12, 31⟩ = some 6200 ∧ erhoehungJeZulageCent ⟨2027, 1, 1⟩ = some 6410 ∧
    erhoehungJeZulageCent ⟨2028, 1, 1⟩ = none := by decide

/-- § 16 Abs 1 im Jahr 2027: 128,20 €. -/
theorem kovg_familienzulage_2027 :
    familienzulageCent ⟨2027, 1, 1⟩ = some 12820 ∧ familienzulageCent ⟨2028, 1, 1⟩ = none := by decide

/-- § 14 Abs 2 KOVG: Bei Ansprüchen aus mehreren Versorgungsleistungen gebührt der Zuschuss nur zu einer: nicht die Summe.
Welche, sagt das Gesetz nicht; das Modell gibt die Zahl der Auszahlungen.
@key 10008166/p14/abs2 -/
def diaetAuszahlungen (ansprueche : Nat) : Nat := min ansprueche 1

/-- § 14 Abs 2: zwei Ansprüche, eine Auszahlung. -/
theorem diaet_nur_einmal : diaetAuszahlungen 2 = 1 ∧ diaetAuszahlungen 0 = 0 := by decide

/-- § 14 Abs 1: die drei Gruppen 2025 (BGBl. II Nr. 364/2024). -/
theorem kovg_diaet_2025 :
    [1, 2, 3, 4].map (diaetBetragCent ⟨2025, 12, 31⟩) = [some 4770, some 9550, some 14320, none] := by decide

end AustrianLawLean.KOVG.Zusatzrente
