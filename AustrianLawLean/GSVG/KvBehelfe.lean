import AustrianLawLean.ASVG.Heilbehelfe137
import AustrianLawLean.ASVG.Krankenbehandlung133
import AustrianLawLean.ASVG.Zahn153
import AustrianLawLean.GSVG.KvAnspruch

/-!
# GSVG: Heilbehelfe, Hilfsmittel, Zahnbehandlung, Zahnersatz und Spange (§§ 93 bis 94a)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 93 (`NOR40061370`),
§ 94 (`NOR40242786`), § 94a (`NOR40161662`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht. Dazu die SVS-Satzung
2027 (AVSV Nr. 83/2026), §§ 8, 14, 15 und 28 bis 29.

Zitate:
* **§ 93 Abs 2 GSVG:** „Der vom Versicherten zu tragende Kostenanteil (§ 86) hat mindestens 20% dieser
  Höchstbeitragsgrundlage zu betragen.“
* **§ 93 Abs 2a GSVG:** „Die Kosten für Dreistärkengläser (Gleitsicht- und Trifokalgläser) werden nicht übernommen.“
* **§ 93 Abs 5 GSVG:** „höchstens mit dem 25fachen, ansonsten höchstens mit dem 10fachen der Höchstbeitragsgrundlage“.
* **§ 94a Abs 1 GSVG:** „bis zur Vollendung des 18. Lebensjahres“.

Das Höchstbeitragsgrundlage-Tageseinkommen, die Befreiung der Kinder unter 15, der Höchstbeitrag-Faktor und die Regel zur
Spange sind aus `ASVG.Heilbehelfe137` und `ASVG.Zahn153` importiert. Der Kostenanteil ist anders als im ASVG (10 vH):
nach Satzung § 28 Abs 1 sind es 20 Prozent (die Ermäßigung auf 10 oder 5 Prozent nach § 28 Abs 3 gilt nur für ärztliche
Hilfe und Zahn), mindestens aber der Anteil der Höchstbeitragsgrundlage nach Abs 2 oder 2a.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (RIS Justiz): `GSVG §93` 1, `§94` 1, `§94a` 0 Treffer, alle gelesen. VwGH, VfGH, BVwG nicht
abgefragt.

* OGH RS0083786 (`ECLI:AT:OGH0002:1990:RS0083786`): Bei einer Lenox-Hill-Orthese »handelt es sich um einen Heilbehelf«.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

**Reine Wortlautfragen:**
* § 86 Abs 5 lit e GSVG (ebenso Satzung § 29 Abs 3 Z 2) befreit Leistungen für mitversicherte Kinder vom Kostenanteil, § 93
  Abs 2 und 2a verlangt aber einen Mindestanteil, Abs 2a nennt dabei gerade diese Angehörigen. Für Kinder ab 15 (ohne
  erhöhte Familienbeihilfe und ohne besondere Schutzbedürftigkeit) lässt das Modell den Anteil daher offen (`heilbehelf`).
  Dieselbe Frage stellt sich bei den Befreiungen auf Antrag nach Satzung § 29 Abs 2 (etwa Behindertenpass ab 50 Prozent).
* § 94 Abs 1 Z 1: Ob die Einschränkung ‚soweit sie … notwendig sind‘ nur die Kieferregulierungen oder auch die
  chirurgische und konservierende Behandlung betrifft, ist offen (`zahnPflichtleistung`).

**Unionsrecht:** Die VO (EG) 883/2004 wurde nicht gelesen.

## Befunde

* **Selbstbehalt 20 Prozent, mindestens 46,20 Euro 2026 und 49,40 Euro 2027, bei Brillen mindestens 138,60 und 148,20 Euro
  (`gsvg_heilbehelf_mindestanteil`).**
* **Gleitsichtgläser werden nie übernommen (`gsvg_gleitsicht_nie`).**
* **Festsitzender Zahnersatz nur, wenn abnehmbarer aus medizinischen Gründen nicht geht (`gsvg_festsitzend_nur_ausnahme`).**

**Annahmen:** (1) Beträge in Cent; Prozentbeträge werden abgerundet. (2) Die Höchstbeitragsgrundlage ist die tägliche des
Jahres (§ 108 Abs 3 ASVG); belegt nur für 2026 und 2027. (3) Die Satzungsbeträge gelten für die Fassung 2027; die
2024er Satzung in der Fassung 2025 und 2026 enthält den 25fachen Höchstbetrag ebenfalls.

## Nicht modelliert

@nicht-modelliert p93/abs1: Aufzählung und Maßstab (‚in einfacher und zweckentsprechender Ausführung‘); die Beträge rechnen die Funktionen zu Abs 2 bis 8
@nicht-modelliert p93/abs9/satz1: Ermächtigung der Satzung, eine Gebrauchsdauer festzusetzen; die einzige Grenze rechnet `gebrauchsdauerZulaessig`
@nicht-modelliert p93/abs10: Leistung nach Verträgen oder Vergütungstarif; Höhe im Einzelfall aus Vertrag, nicht belegt
@nicht-modelliert p94/abs1/satz1: Einleitung der Aufzählung; die Folgen rechnet `zahnPflichtleistung`
@nicht-modelliert p94/abs1/z2/satz2: Ermächtigung der Krankenordnung zu einer Gebrauchsdauer; Krankenordnung nicht gelesen
@nicht-modelliert p94/abs2/satz1: Erbringer und Bedingungen nach der Satzung; Ort der Leistung
@nicht-modelliert p94/abs3: Nachweis der Anspruchsberechtigung bei Sachleistung; eine Folge bei Fehlen nennt der Text nicht
@nicht-modelliert p94a/abs2: Die Behandlungsbedürftigkeit und Qualität regelt die Satzung (§ 15, IOTN); für die Hauptbehandlung gerechnet in `spangeHauptbehandlung` ohne Schlüssel
@nicht-modelliert p94a/abs3/satz2: Wegfall des Gesamtvertrags: § 85 Abs 4 zweiter Satz nicht anzuwenden; Folge ist eine Ausnahme für vorher Sachleistungsberechtigte, gerechnet nicht
@nicht-modelliert p94a/abs4: Kostenersatz ohne flächendeckende Versorgung nach der Satzung (§ 17); Höhe in Teilbeträgen nach Abschluss der Behandlung

Keine Rechtsauskunft. Siehe README.

## Mutationstest

`tools/mutiere.py`: Die Überlebenden sind gleichwertig: der nie erreichte Ersatzwert in `prozentBehelf` und vertauschte
Argumente symmetrischer Verknüpfungen (`befreitVonAbs2`, `kassenteil`, `istHilfsmittel`). `spange` ist eine Weiterleitung
ohne gültigen Mutanten.
-/

-- Modultabelle: §§ 93 bis 94a GSVG, SVS-Satzung §§ 8, 14, 15, 28, 29, OGH RS0083786 | `gsvg_heilbehelf_mindestanteil`, `gsvg_gleitsicht_nie`, `gsvg_festsitzend_nur_ausnahme`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.KvBehelfe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Heilbehelfe137 (Aufteilung anteil hoechstfaktor)

/-! ## § 93: Heilbehelfe und Hilfsmittel -/

/-- Kostenanteil in Prozent nach Satzung § 28 Abs 1. -/
def prozentBehelf : Nat := (KvAnspruch.prozent .allgemein false false).getD 0

/-- Eigenanteil bei Heilbehelfen (Cent): Ist `kosten` nicht höher als `mindestProzent` der Höchstbeitragsgrundlage, trägt
    man alles; darüber 20 Prozent der Kosten, mindestens diesen Betrag. `befreitAbs4`: der Träger übernimmt alles.
    `satzungBefreit` (vom Kostenanteil des § 86 befreit, etwa mitversichertes Kind nach § 86 Abs 5 lit e oder Satzung § 29)
    ohne Befreiung nach Abs 4: offen (`none`), soweit die Kosten über der Schwelle liegen. `kosten` sind die nach Vertrag
    oder Tarif anerkannten Kosten (Abs 10), nicht der Ladenpreis. -/
def mitSchwelle (mindestProzent jahr kosten : Nat) (befreitAbs4 satzungBefreit : Bool) : Option Aufteilung :=
  if befreitAbs4 then some ⟨kosten, 0⟩
  else (anteil mindestProzent jahr).bind (fun m =>
    if kosten ≤ m then some ⟨0, kosten⟩
    else if satzungBefreit then none
    else
      let v := Nat.min kosten (Nat.max (kosten * prozentBehelf / 100) m)
      some ⟨kosten - v, v⟩)

/-- § 93 Abs 2: Heilbehelfe und Hilfsmittel (Schwelle und Mindestanteil 20 Prozent der Höchstbeitragsgrundlage).
    @key p93/abs2/satz1
    @key p93/abs2/satz2 -/
def heilbehelf (jahr kosten : Nat) (befreitAbs4 satzungBefreit : Bool) : Option Aufteilung :=
  mitSchwelle 20 jahr kosten befreitAbs4 satzungBefreit

/-- § 93 Abs 2a Satz 1 und 2: Brillen und Kontaktlinsen: 60 Prozent der Höchstbeitragsgrundlage, bei Angehörigen nach
    § 83 Abs 2 Z 2 bis 6 und Abs 4 (`kindAngehoerig`) wie Abs 2.
    @key p93/abs2a/satz1
    @key p93/abs2a/satz2 -/
def brille (kindAngehoerig : Bool) (jahr kosten : Nat) (befreitAbs4 satzungBefreit : Bool) : Option Aufteilung :=
  mitSchwelle (if kindAngehoerig then 20 else 60) jahr kosten befreitAbs4 satzungBefreit

/-- § 93 Abs 2a Satz 3: Dreistärkengläser werden nicht übernommen, auch nicht bei Befreiung; andere Gläser folgen
    `brille`.
    @key p93/abs2a/satz3 -/
def glaeser (dreistaerken kindAngehoerig : Bool) (jahr kosten : Nat) (befreitAbs4 satzungBefreit : Bool) :
    Option Aufteilung :=
  if dreistaerken then some ⟨0, kosten⟩ else brille kindAngehoerig jahr kosten befreitAbs4 satzungBefreit

theorem gsvg_gleitsicht_nie (k b s : Bool) (j c : Nat) : glaeser true k j c b s = some ⟨0, c⟩ := rfl

/-- Die Mindestanteile 2026 und 2027 und die 20 Prozent darüber. -/
theorem gsvg_heilbehelf_mindestanteil :
    heilbehelf 2026 4620 false false = some ⟨0, 4620⟩ ∧ heilbehelf 2026 4621 false false = some ⟨1, 4620⟩ ∧
    heilbehelf 2027 4940 false false = some ⟨0, 4940⟩ ∧ heilbehelf 2027 100000 false false = some ⟨80000, 20000⟩ ∧
    brille false 2026 13860 false false = some ⟨0, 13860⟩ ∧ brille false 2026 13861 false false = some ⟨1, 13860⟩ ∧
    brille false 2027 14820 false false = some ⟨0, 14820⟩ ∧ brille false 2027 100000 false false = some ⟨80000, 20000⟩ ∧
    brille true 2027 14820 false false = some ⟨9880, 4940⟩ ∧ brille false 2027 14820 true false = some ⟨14820, 0⟩ ∧
    heilbehelf 2027 100000 false true = none ∧ heilbehelf 2027 4940 false true = some ⟨0, 4940⟩ ∧
    glaeser false false 2027 30000 false false = some ⟨15180, 14820⟩ ∧
    glaeser true false 2027 30000 true false = some ⟨0, 30000⟩ ∧
    glaeser false false 2027 30000 true false = some ⟨30000, 0⟩ ∧ glaeser false false 2027 30000 false true = none ∧ heilbehelf 2025 100000 false false = none := by decide

/-- § 93 Abs 3: Ständig benötigte, nur einmal oder kurzfristig verwendbare Behelfe: Abs 2 (Schwelle und Mindestanteil)
    gilt nicht; es bleibt der Kostenanteil von 20 Prozent, außer bei Befreiung nach § 86 Abs 5 oder Satzung § 29
    (`befreitNach86`, etwa mitversicherte Kinder).
    @key p93/abs3 -/
def dauerbedarf (kosten : Nat) (befreitNach86 : Bool) : Aufteilung :=
  if befreitNach86 then ⟨kosten, 0⟩
  else ⟨kosten - kosten * prozentBehelf / 100, kosten * prozentBehelf / 100⟩

theorem gsvg_dauerbedarf_ohne_mindestanteil :
    dauerbedarf 1000 false = ⟨800, 200⟩ ∧ dauerbedarf 100000 false = ⟨80000, 20000⟩ ∧
    dauerbedarf 1000 true = ⟨1000, 0⟩ := by decide

/-- § 93 Abs 4: Befreit sind Personen unter 15, mit Anspruch auf erhöhte Familienbeihilfe und besonders sozial
    Schutzbedürftige.
    @key p93/abs4/satz1
    @key p93/abs4/lita
    @key p93/abs4/litb -/
def befreitVonAbs2 (geburtstag tag : Datum) (erhoehteFamilienbeihilfe sozialSchutzbeduerftig : Bool) : Bool :=
  ASVG.Heilbehelfe137.befreit geburtstag tag erhoehteFamilienbeihilfe sozialSchutzbeduerftig

theorem gsvg_befreit_bis_zum_15_geburtstag :
    befreitVonAbs2 ⟨2012, 3, 4⟩ ⟨2027, 3, 3⟩ false false = true ∧
    befreitVonAbs2 ⟨2012, 3, 4⟩ ⟨2027, 3, 4⟩ false false = false ∧
    befreitVonAbs2 ⟨1970, 1, 1⟩ ⟨2027, 1, 1⟩ true false = true ∧
    befreitVonAbs2 ⟨1970, 1, 1⟩ ⟨2027, 1, 1⟩ false true = true := by decide

/-- § 93 Abs 5 mit Satzung § 8 Abs 1: Höchstbetrag der Kostenübernahme: das 25fache der Höchstbeitragsgrundlage bei
    Körperersatzstücken und Krankenfahrstühlen, sonst das 10fache (Cent).
    @key p93/abs5/satz1
    @key p93/abs5/satz2 -/
def hoechstbetrag (jahr : Nat) (koerperersatzstueck krankenfahrstuhl : Bool) : Option Nat :=
  anteil (100 * hoechstfaktor koerperersatzstueck krankenfahrstuhl) jahr

/-- Was die SVS höchstens übernimmt: der Kassenteil bis zum Höchstbetrag (beim Dauerbedarf für den Monatsbedarf). -/
def kassenteil (jahr : Nat) (koerperersatzstueck krankenfahrstuhl : Bool) (a : Aufteilung) : Option Nat :=
  (hoechstbetrag jahr koerperersatzstueck krankenfahrstuhl).map (fun h => Nat.min a.kasse h)

theorem gsvg_hoechstbetraege :
    hoechstbetrag 2026 false false = some 231000 ∧ hoechstbetrag 2026 true false = some 577500 ∧
    hoechstbetrag 2027 false false = some 247000 ∧ hoechstbetrag 2027 false true = some 617500 ∧
    hoechstbetrag 2025 false false = none ∧
    kassenteil 2027 false false ⟨300000, 0⟩ = some 247000 ∧ kassenteil 2027 false false ⟨100000, 0⟩ = some 100000 := by
  decide

/-- Satzung § 8 Abs 4: Kontaktlinsen nur bei bestimmten Indikationen (etwa hoher Kurz- oder Weitsichtigkeit, Keratokonus);
    mit Indikation folgt allein noch kein Anspruch. -/
def kontaktlinsen (indikationNachSatzung : Wertung) : Wertung := if indikationNachSatzung = nein then nein else offen

theorem gsvg_kontaktlinsen_nur_mit_indikation :
    kontaktlinsen nein = nein ∧ kontaktlinsen ja = offen ∧ kontaktlinsen offen = offen := by decide

/-- § 93 Abs 6 Satz 1: Hilfsmittel nicht, soweit ein Anspruch aus der Unfallversicherung, aus der medizinischen
    Rehabilitation oder nach einem der genannten Versorgungsgesetze besteht.
    @key p93/abs6/satz1 -/
def hilfsmittelAusgeschlossen (ausUnfallversicherung ausRehabilitation ausVersorgungsgesetz : Wertung) : Wertung :=
  oder ausUnfallversicherung (oder ausRehabilitation ausVersorgungsgesetz)

/-- § 93 Abs 6 Satz 2 und lit a und b: Hilfsmittel ersetzen fehlende oder unzulängliche Körperteile oder mildern die
    Beeinträchtigung.
    @key p93/abs6/satz2
    @key p93/abs6/lita
    @key p93/abs6/litb -/
def istHilfsmittel (ersetztKoerperteil mildertBeeintraechtigung : Wertung) : Wertung :=
  ASVG.Heilbehelfe137.istHilfsmittel ersetztKoerperteil mildertBeeintraechtigung

/-- § 93 Abs 6 Schlussteil: Freiwillig (‚kann‘) Krankenbehandlung und Anstaltspflege dazu, wenn notwendig und zweckmäßig
    und nicht schon ein Anspruch aus der Krankheit besteht.
    @key p93/abs6/s1 -/
def freiwilligeZusatzbehandlung (notwendigUndZweckmaessig anspruchAusKrankheit : Wertung) : Wertung :=
  if anspruchAusKrankheit = ja ∨ notwendigUndZweckmaessig = nein then nein else offen

theorem gsvg_hilfsmittel :
    hilfsmittelAusgeschlossen nein nein nein = nein ∧ hilfsmittelAusgeschlossen nein nein ja = ja ∧
    hilfsmittelAusgeschlossen ja nein nein = ja ∧ hilfsmittelAusgeschlossen nein ja nein = ja ∧
    istHilfsmittel ja nein = ja ∧ istHilfsmittel nein ja = ja ∧ istHilfsmittel nein nein = nein ∧
    freiwilligeZusatzbehandlung ja nein = offen ∧ freiwilligeZusatzbehandlung ja ja = nein ∧
    freiwilligeZusatzbehandlung nein nein = nein := by decide

/-- § 93 Abs 7 mit Satzung § 8 Abs 5: Sind Vertragsstellen für die Leihe nicht verfügbar, werden die Leihgebühren abzüglich
    eines allfälligen Kostenanteils von 20 Prozent vergütet (keiner bei `befreitNach86`); Abs 2 gilt nicht. Sonst läuft die
    Leihe über Vertragsstellen (`none`).
    @key p93/abs7 -/
def leihgebuehrErsatz (vertragsstelleVerfuegbar befreitNach86 : Bool) (leihgebuehr : Nat) : Option Nat :=
  if vertragsstelleVerfuegbar then none else some (dauerbedarf leihgebuehr befreitNach86).kasse

theorem gsvg_leihe :
    leihgebuehrErsatz false false 10000 = some 8000 ∧ leihgebuehrErsatz true false 10000 = none ∧
    leihgebuehrErsatz false true 10000 = some 10000 := by decide

/-- § 93 Abs 8 mit Satzung § 8 Abs 3: Die SVS übernimmt Instandsetzungskosten höchstens bis zu zwei Dritteln dessen, was ihr
    die Neuanschaffung kosten würde, und nur, wenn die Instandsetzung zweckentsprechend ist. Der Betrag ist eine Obergrenze.
    @key p93/abs8 -/
def instandsetzungHoechstens (zweckentsprechend : Wertung) (reparatur neuanschaffungDerSvs : Nat) : Option Nat :=
  match zweckentsprechend with
  | ja => some (Nat.min reparatur (neuanschaffungDerSvs * 2 / 3))
  | nein => some 0
  | offen => none

theorem gsvg_reparatur_zwei_drittel :
    instandsetzungHoechstens ja 100000 90000 = some 60000 ∧ instandsetzungHoechstens ja 1000 90000 = some 1000 ∧
    instandsetzungHoechstens nein 1000 90000 = some 0 ∧ instandsetzungHoechstens offen 1000 90000 = none := by decide

/-- § 93 Abs 9 Satz 2: Die Gebrauchsdauer für Brillen darf drei Jahre nicht unterschreiten.
    @key p93/abs9/satz2 -/
def gebrauchsdauerZulaessig (brille : Bool) (monate : Nat) : Bool :=
  ASVG.Heilbehelfe137.gebrauchsdauerZulaessig brille monate

theorem gsvg_brille_drei_jahre :
    gebrauchsdauerZulaessig true 35 = false ∧ gebrauchsdauerZulaessig true 36 = true ∧
    gebrauchsdauerZulaessig false 12 = true := by decide

/-! ## § 94: Zahnbehandlung und Zahnersatz -/

/-- Art der Leistung nach § 94 Abs 1. -/
inductive Zahn where
  | chirurgischOderKonservierend
  | kieferregulierung
  | zahnersatz
  deriving DecidableEq, Repr

/-- § 94 Abs 1 Z 1 und 2: Pflichtleistungen. Kieferregulierungen, soweit sie Gesundheitsschädigungen verhüten oder
    berufsstörende Verunstaltungen beseitigen; Zahnersatz, soweit er eine Gesundheitsstörung oder wesentliche Störung der
    Berufsfähigkeit hintanhält. Bei chirurgischer und konservierender Behandlung ohne diese Voraussetzung: offen.
    @key p94/abs1/z1
    @key p94/abs1/z2/satz1 -/
def zahnPflichtleistung (art : Zahn) (notwendig : Wertung) : Wertung :=
  match art with
  | .chirurgischOderKonservierend => if notwendig = ja then ja else offen
  | .kieferregulierung | .zahnersatz => notwendig

/-- § 94 Abs 2 Satz 2: ausreichend, zweckmäßig, nicht über das Notwendige hinaus (§ 90 Abs 2 entsprechend).
    @key p94/abs2/satz2 -/
def zahnMassstab (ausreichend zweckmaessig ueberschreitetNotwendiges : Wertung) : Wertung :=
  ASVG.Krankenbehandlung133.geschuldet ausreichend zweckmaessig ueberschreitetNotwendiges

/-- Satzung § 14 Abs 1: Gründe, aus denen ein abnehmbarer Zahnersatz medizinisch nicht möglich ist (abschließend). -/
inductive Festsitzgrund where
  | lippenKieferGaumenspalte
  | tumor
  | kieferfraktur
  | extremeKieferrelation
  | aplasie
  | keiner
  deriving DecidableEq, Repr

/-- Satzung § 14 Abs 1: Festsitzender Zahnersatz (Krone, Brücke, Implantat) nur, wenn abnehmbarer aus medizinischen Gründen
    nicht möglich ist; sonst übernimmt die SVS keine Kosten (außer Zuschüssen nach Anlage 4). -/
def festsitzendAlsSachleistung (grund : Festsitzgrund) (notwendig : Wertung) : Wertung :=
  if grund = .keiner then nein else notwendig

theorem gsvg_festsitzend_nur_ausnahme (w : Wertung) :
    festsitzendAlsSachleistung .keiner w = nein ∧ festsitzendAlsSachleistung .aplasie w = w ∧
    festsitzendAlsSachleistung .tumor w = w := by cases w <;> decide

theorem gsvg_zahn_leistung :
    zahnPflichtleistung .chirurgischOderKonservierend ja = ja ∧ zahnPflichtleistung .chirurgischOderKonservierend nein = offen ∧
    zahnPflichtleistung .kieferregulierung nein = nein ∧ zahnPflichtleistung .zahnersatz ja = ja ∧
    zahnPflichtleistung .zahnersatz nein = nein ∧ zahnMassstab ja ja nein = ja ∧ zahnMassstab ja ja ja = nein ∧
    festsitzendAlsSachleistung .lippenKieferGaumenspalte ja = ja ∧ festsitzendAlsSachleistung .kieferfraktur nein = nein ∧
    festsitzendAlsSachleistung .extremeKieferrelation offen = offen := by decide

/-! ## § 94a: Kieferregulierung für Kinder und Jugendliche -/

/-- § 94a Abs 1: Kieferregulierung als Sachleistung bis zum 18. Geburtstag bei erheblicher Zahn- oder Kieferfehlstellung.
    Regeln wie in § 153a ASVG, ohne Kostenanteil (§ 86 Abs 5 lit a).
    @key p94a/abs1/satz1
    @key p94a/abs1/satz2 -/
def spange (geburtstag beginn tag : Datum) (erheblicheFehlstellung : Wertung) : Wertung :=
  ASVG.Zahn153.spange geburtstag beginn tag erheblicheFehlstellung

/-- Satzung § 15 Abs 5 Z 1 und 2: Die Hauptbehandlung verlangt den Behandlungsbeginn vor dem 18. Geburtstag und eine
    Fehlstellung nach IOTN Grad 4 oder 5; `uebrige` fasst die weiteren Voraussetzungen (Z 3 bis 5). -/
def spangeHauptbehandlung (geburtstag beginn : Datum) (iotnGrad : Nat) (uebrige : Wertung) : Wertung :=
  if beginn.lt (geburtstag.plusJahre 18) ∧ 4 ≤ iotnGrad ∧ iotnGrad ≤ 5 then uebrige else nein

/-- § 94a Abs 3 Satz 1: Kostenerstattung nach § 85 Abs 4 nur, solange der Gesamtvertrag eine flächendeckende
    Sachleistungsversorgung sicherstellt; der Anspruch nach § 85 Abs 2 bleibt unberührt.
    @key p94a/abs3/satz1 -/
def erstattungNach85Abs4 (gesamtvertragSichert : Wertung) : Wertung :=
  if gesamtvertragSichert = nein then nein else offen

theorem gsvg_spange :
    spange ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ ⟨2028, 5, 4⟩ ja = ja ∧ spange ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ ⟨2028, 5, 5⟩ ja = offen ∧
    spange ⟨2010, 5, 5⟩ ⟨2028, 5, 5⟩ ⟨2028, 5, 6⟩ ja = nein ∧ spange ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ nein = nein ∧
    spangeHauptbehandlung ⟨2010, 5, 5⟩ ⟨2028, 5, 4⟩ 4 ja = ja ∧ spangeHauptbehandlung ⟨2010, 5, 5⟩ ⟨2028, 5, 5⟩ 4 ja = nein ∧
    spangeHauptbehandlung ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ 3 ja = nein ∧ spangeHauptbehandlung ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ 5 ja = ja ∧
    spangeHauptbehandlung ⟨2010, 5, 5⟩ ⟨2025, 1, 1⟩ 6 ja = nein ∧ erstattungNach85Abs4 nein = nein ∧
    erstattungNach85Abs4 ja = offen := by decide +kernel

end AustrianLawLean.GSVG.KvBehelfe
