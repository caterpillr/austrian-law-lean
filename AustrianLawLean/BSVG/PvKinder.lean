import AustrianLawLean.ASVG.Kindeseigenschaft

/-!
# BSVG: Wer in der Pensionsversicherung als Kind gilt (§ 119)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 119 (`NOR40264422`). BGBl. I Nr. 146/2026 ändert den Paragraphen nicht (§ 424 betrifft nur § 24 Abs 6).

**Personenkreis:** Kinder Versicherter, für Leistungen der Pensionsversicherung (etwa Kinderzuschuss und Waisenpension).
Für die Waisenpension nennt § 129 nur die Z 1 bis 4 des Abs 1 (keine Enkel); § 129 ist hier nicht gerechnet.

**Verhältnis zu § 128 GSVG und § 252 ASVG:** Abs 2 (über 18) ist im Wortlaut gleich wie § 252 Abs 2 ASVG und wird mit
`ASVG.Kindeseigenschaft.kindeseigenschaft` gerechnet. Abs 1 Z 4 nennt die Stiefkinder mit dem Verweis auf § 78 Abs 3.

Zitate:
* **§ 119 Abs 1 BSVG:** „Die in Z. 4 und 5 genannten Personen gelten nur dann als Kinder, wenn sie mit dem Versicherten ständig
  in Hausgemeinschaft leben“.
* **§ 119 Abs 3 BSVG:** „lebt mit Beendigung dieser Erwerbstätigkeit wieder auf, wenn Erwerbsunfähigkeit infolge Krankheit oder
  Gebrechens weiterhin vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz, `BSVG §119`): 2 Treffer, beide gelesen. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0085536** (`ECLI:AT:OGH0002:1993:RS0085536`): erwerbsunfähig »ist, wer infolge Krankheit oder Gebrechen nicht imstande
  ist, auf dem allgemeinen Arbeitsmarkt einen nennenswerten Verdienst zu erzielen« (gekürzt). Ob das zutrifft, ist Eingabe.
* **OGH RS0111128** (`ECLI:AT:OGH0002:1998:RS0111128`): »Die Kindeseigenschaft des Sohnes bleibt während des Zivildienstes nicht
  aufrecht«. Der Satz stimmt zu Abs 2 Z 2, der den Zivildienst nicht nennt.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Annahmen:** (1) Das Alter ist die Zahl der vollendeten Lebensjahre. (2) Ob die Ausbildung die Arbeitskraft überwiegend
beansprucht, ist Eingabe.

## Nicht modelliert

Nichts: Alle Stellen sind zugeordnet.

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Mutationslauf (`tools/mutiere.py`, ein Prozess): alle gültigen Mutanten getötet.
-/

-- Modultabelle: § 119 BSVG, OGH RS0111128 | `enkel_braucht_alle_drei`, `kind_ueber_27_nur_erwerbsunfaehig`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvKinder

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Kindeseigenschaft (Kind kindeseigenschaft ohneGrund lernend)

/-- § 119 Abs 1: Wie das Kind mit der versicherten Person verbunden ist. -/
inductive Verhaeltnis where
  /-- Z 1: Kind oder Wahlkind. -/
  | eigenesOderWahlkind
  /-- Z 4: Stiefkind. -/
  | stiefkind
  /-- Z 5: Enkel. -/
  | enkel

/-- § 119 Abs 1 Schlussteil Satz 2: Besteht eine schon bestandene ständige Hausgemeinschaft trotz Abwesenheit weiter, oder lebt
das Kind im Haushalt? `obsorgeDurchDritte`: auf Veranlassung der versicherten Person und überwiegend auf deren Kosten, oder auf
Anordnung der Jugendfürsorge oder des Pflegschaftsgerichtes.
    @key p119/abs1/s1/satz2 -/
def hausgemeinschaft (lebtImHaushalt bestandSchon vorruebergehendAbwesend ausbildungAuswaerts heilbehandlungZeitweilig
    obsorgeAufVeranlassung ueberwiegendAufKosten obsorgeAngeordnet : Bool) : Bool :=
  lebtImHaushalt || (bestandSchon && (vorruebergehendAbwesend || ausbildungAuswaerts || heilbehandlungZeitweilig ||
    (obsorgeAufVeranlassung && ueberwiegendAufKosten) || obsorgeAngeordnet))

/-- § 119 Abs 1 Z 1, 4 und 5 und Schlussteil Satz 1: Gehört die Person zum Kreis? Stiefkinder nur in Hausgemeinschaft, Enkel
zudem nur unterhaltsberechtigt nach § 232 ABGB und mit Wohnsitz beider im Inland.
    @key p119/abs1/z1
    @key p119/abs1/z4
    @key p119/abs1/z5
    @key p119/abs1/s1/satz1 -/
def imKreis (v : Verhaeltnis) (staendigeHausgemeinschaft unterhaltsberechtigt beideWohnsitzImInland : Wertung) : Wertung :=
  match v with
  | .eigenesOderWahlkind => ja
  | .stiefkind => staendigeHausgemeinschaft
  | .enkel => und staendigeHausgemeinschaft (und unterhaltsberechtigt beideWohnsitzImInland)

/-- § 119 Abs 1 und 2: Ist die Person Kind im Sinne der Pensionsversicherung? Bis 18 genügt der Kreis, danach braucht es
Ausbildung bis 27, Freiwilligendienst bis 27 oder Erwerbsunfähigkeit.
    @key p119/abs1/satz1
    @key p119/abs2/satz1
    @key p119/abs2/z1/satz1
    @key p119/abs2/z1/lita
    @key p119/abs2/z1/litb
    @key p119/abs2/z2
    @key p119/abs2/z3 -/
def istKind (v : Verhaeltnis) (staendigeHausgemeinschaft unterhaltsberechtigt beideWohnsitzImInland : Wertung) (k : Kind)
    (freiwilligendienst : Wertung) : Wertung :=
  und (imKreis v staendigeHausgemeinschaft unterhaltsberechtigt beideWohnsitzImInland) (kindeseigenschaft k freiwilligendienst)

/-- § 119 Abs 3: Lebt die wegen einer pflichtversicherten Erwerbstätigkeit weggefallene Kindeseigenschaft nach Abs 2 Z 3 wieder
auf? `weggefallenWegenErwerbstaetigkeit` sonst regelt der Absatz nichts (`offen`).
    @key p119/abs3 -/
def lebtWiederAuf (weggefallenWegenErwerbstaetigkeit erwerbstaetigkeitBeendet : Bool) (weiterErwerbsunfaehig : Wertung) : Wertung :=
  if !weggefallenWegenErwerbstaetigkeit then offen
  else und (ofBool erwerbstaetigkeitBeendet) weiterErwerbsunfaehig

/-! ## Sätze -/

/-- Ein Enkel braucht Hausgemeinschaft, Unterhaltsberechtigung und Inlandswohnsitz; ein eigenes Kind keines davon. -/
theorem enkel_braucht_alle_drei :
    istKind .enkel ja ja ja (ohneGrund 10) nein = ja ∧ istKind .enkel nein ja ja (ohneGrund 10) nein = nein ∧
    istKind .enkel ja nein ja (ohneGrund 10) nein = nein ∧ istKind .enkel ja ja nein (ohneGrund 10) nein = nein ∧
    istKind .stiefkind ja nein nein (ohneGrund 10) nein = ja ∧ istKind .stiefkind nein nein nein (ohneGrund 10) nein = nein ∧
    istKind .eigenesOderWahlkind nein nein nein (ohneGrund 10) nein = ja := by decide

theorem kind_ueber_27_nur_erwerbsunfaehig :
    istKind .eigenesOderWahlkind nein nein nein (lernend 26) nein = ja ∧
    istKind .eigenesOderWahlkind nein nein nein (lernend 27) nein = nein ∧
    istKind .eigenesOderWahlkind nein nein nein (ohneGrund 18) nein = nein ∧
    istKind .eigenesOderWahlkind nein nein nein (ohneGrund 26) ja = ja ∧
    istKind .eigenesOderWahlkind nein nein nein (ohneGrund 27) ja = nein ∧
    istKind .eigenesOderWahlkind nein nein nein { ohneGrund 40 with erwerbsunfaehig := ja } nein = ja := by decide +kernel

theorem hausgemeinschaft_beispiele :
    hausgemeinschaft true false false false false false false false = true ∧
    hausgemeinschaft false true true false false false false false = true ∧
    hausgemeinschaft false true false true false false false false = true ∧
    hausgemeinschaft false true false false true false false false = true ∧
    hausgemeinschaft false true false false false true true false = true ∧
    hausgemeinschaft false true false false false true false false = false ∧
    hausgemeinschaft false true false false false false true false = false ∧
    hausgemeinschaft false true false false false false false true = true ∧
    hausgemeinschaft false false true true true true true true = false := by decide

theorem wiederaufleben :
    lebtWiederAuf true true ja = ja ∧ lebtWiederAuf true false ja = nein ∧ lebtWiederAuf true true nein = nein ∧
    lebtWiederAuf true true offen = offen ∧ lebtWiederAuf false true ja = offen := by decide

end AustrianLawLean.BSVG.PvKinder
