import AustrianLawLean.GSVG.PvErwerbsunfaehigkeit

/-!
# BSVG: Rehabilitation, Erwerbsunfähigkeitspension, Begriff der Erwerbsunfähigkeit (§§ 122 bis 124b)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 122 (`NOR40125273`), § 123 (`NOR40275091`), § 124 (`NOR40178522`), § 124a (`NOR40066241`), § 124b (`NOR40006172`).
BGBl. I Nr. 146/2026 ändert keinen dieser Paragraphen (nur § 24 Abs 6).

**Personenkreis:** in der Pensionsversicherung nach dem BSVG zuständige Versicherte, Stichtage ab 1. Jänner 2016, beim
Tätigkeitsschutz ab 1. Jänner 2017, bei der Anteilspension die Jahre 2026 und 2027. Die Höhe der Pension steht in § 130
(`BSVG.PvAlterspension`), für ab 1955 Geborene im APG (hier nicht gerechnet).

**Verhältnis zum GSVG:** §§ 122 Abs 2 bis 4, 123 Abs 1, 5 bis 7, 124a und 124b entsprechen den §§ 131 bis 133b GSVG und
werden mit `GSVG.PvErwerbsunfaehigkeit` gerechnet. Abweichungen am BSVG-Text:
* § 122 Abs 1 verlangt keine Pflichtversicherungsmonate (§ 131 Abs 1 GSVG: 12 in 36 Monaten oder 36 bis 60).
* § 124 hat keinen Betriebsschutz ab 50 (§ 133 Abs 2 GSVG) und keine Zumutbarkeit der Umschulung (§ 133 Abs 5 GSVG).
* Der Härtefall des § 124 Abs 1a verlangt nicht, dass die Person zwölf Monate arbeitslos gemeldet war (anders als
  § 133 Abs 2a GSVG und § 255 Abs 3a ASVG).

Zitate:
* **§ 122 Abs 1 BSVG:** „wenn sie infolge ihres Gesundheitszustandes die Voraussetzungen für Erwerbsunfähigkeitspension
  (§ 123 Abs. 1) erfüllen, wahrscheinlich erfüllen oder in absehbarer Zeit erfüllen werden.“
* **§ 124 Abs 1 BSVG:** „außerstande ist, einem regelmäßigen Erwerb nachzugehen.“
* **§ 124 Abs 2 BSVG:** „die er (sie) in den letzten 180 Kalendermonaten vor dem Stichtag mindestens 120 Kalendermonate
  hindurch ausgeübt hat, nachzugehen.“
* **§ 124a BSVG:** „vor Stellung eines Antrages auf die Pension einen Antrag auf Feststellung der Erwerbsunfähigkeit“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz, je die ersten zehn Treffer): `BSVG §122` 8, `§123` 4, `§124` 30, `§124a` 3,
`§124b` 0 Treffer. VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0086458** (`ECLI:AT:OGH0002:1988:RS0086458`): »Die Verweisbarkeit erstreckt sich auf den gesamten Arbeitsmarkt,
  auf alle selbständigen und unselbständigen Erwerbstätigkeiten.« Zu § 124 Abs 1; ob das zutrifft, ist Eingabe.
* **OGH RS0085894** (`ECLI:AT:OGH0002:1992:RS0085894`): Erwerbsunfähigkeit nach § 124 Abs 1 verlangt mehr als
  Invalidität nach dem ASVG.
* **OGH RS0084898** (`ECLI:AT:OGH0002:1989:RS0084898`): »Voraussichtliche Krankenstände von acht Wochen im Jahr nehmen die
  Fähigkeit sowohl zu einer unselbständigen wie auch zu einer selbständigen Erwerbstätigkeit.« In die Eingabe einzubeziehen.
* **OGH RS0085925** (`ECLI:AT:OGH0002:1991:RS0085925`): »Das rechtliche Interesse an der Feststellung nach § 124 a BSVG
  fehlt, wenn die Klägerin seit Jahren nicht mehr der Pflichtversicherung nach dem BSVG unterlag«.

## Spannungen

### § 124a: Feststellungsantrag ohne aufrechte Pflichtversicherung

**Art:** Einschränkung.
**Wortlaut:** „Der Versicherte ist berechtigt, vor Stellung eines Antrages auf die Pension einen Antrag auf Feststellung
der Erwerbsunfähigkeit zu stellen“.
**Rechtsprechung:** RS0085925 verneint das Interesse an der Feststellung, wenn die Person seit Jahren nicht mehr
pflichtversichert ist.
**Modell:** `feststellungVorher` antwortet dann offen.

## Befunde

* Eine Bäuerin oder ein Bauer zwischen 50 und 59, der oder die die Arbeit am eigenen Hof nicht mehr schafft, ist nach
  § 124 deshalb nicht erwerbsunfähig; anders im GSVG (`bsvg_kein_betriebsschutz_ab_50`).

## Annahmen

(1) Das Alter ist nach dem Stichtag zu beurteilen, in beiden Zählweisen der Vollendung. (2) Ob die Person einem
Erwerb nachgehen kann, ob die Arbeit geringstes Anforderungsprofil hat und ob ein Arbeitsplatz zu erlangen ist, sind
Wertungen.

## Mutationsprüfung

Die Überlebenden vertauschen Glieder einer Und-Verknüpfung (rehaMassnahme, nachRehabilitation) oder verneinen den Haltungswechsel, der nichts ändert (geringstesProfil): gleichwertig.

## Nicht modelliert

* @nicht-modelliert p122/abs5: Das Qualifikationsniveau steckt in der Eingabe zur Zumutbarkeit.
* @nicht-modelliert p122/abs6: Die §§ 155 bis 160 zur Durchführung der Rehabilitation sind hier nicht gelesen.
* @nicht-modelliert p123/abs3/s1: Wann der Versicherungsfall eintritt (§ 104 Abs 1 Z 2), ist nicht Eingabe.
* @nicht-modelliert p123/abs7/z3/satz2: RIS-Anmerkung mit den Beträgen des Vorjahres, kein Normtext.
* @nicht-modelliert p124/abs2/satz2: Die Änderung des Betriebes steckt in der Eingabe auchMitAenderung.
* @nicht-modelliert p124/abs3/satz2: Die Umrechnung von 30 Tagen zu einem Monat ist `GSVG.PvErwerbsunfaehigkeit.monateAusTagen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 122 bis 124b BSVG, OGH RS0086458, RS0085925 | `bsvg_kein_betriebsschutz_ab_50`, `bsvg_haertefall_ohne_arbeitslosigkeit`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvErwerbsunfaehigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Vollendung
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Stichtag rechnet das Modell die §§ 122 bis 124b. -/
def fassungAb : Datum := ⟨2016, 1, 1⟩

/-! ## § 122: berufliche Rehabilitation -/

/-- § 122 Abs 1: Anspruch auf berufliche Rehabilitation. `voraussetzungen`: infolge des Gesundheitszustandes sind die
    Voraussetzungen der Erwerbsunfähigkeitspension erfüllt, wahrscheinlich erfüllt oder in absehbarer Zeit erfüllt. Keine
    Pflichtversicherungsmonate. Für nicht Versicherte sagt der Absatz nichts (`offen`).
    @key p122/abs1 -/
def rehaAnspruch (stichtag : Datum) (versichert : Bool) (voraussetzungen : Wertung) : Wertung :=
  if stichtag.lt fassungAb || !versichert then offen else voraussetzungen

/-- § 122 Abs 2 und 3: Kommt die Maßnahme in Betracht? Wie § 131 Abs 2 und 3 GSVG: notwendige Merkmale, nie `ja`.
    @key p122/abs2
    @key p122/abs3/satz1
    @key p122/abs3/satz2 -/
def rehaMassnahme (erwerbsunfaehigkeitVermieden wiedereingliederung ausreichendZweckmaessig ueberDasNotwendige zumutbar : Wertung) :
    Wertung :=
  GSVG.PvErwerbsunfaehigkeit.rehaMassnahme erwerbsunfaehigkeitVermieden wiedereingliederung ausreichendZweckmaessig
    ueberDasNotwendige zumutbar

/-- § 122 Abs 4: Zumutbarkeit; wie § 131 Abs 4 GSVG, nie `ja`.
    @key p122/abs4/satz1
    @key p122/abs4/satz2
    @key p122/abs4/satz3 -/
def rehaZumutbar (beruecksichtigt qualifiziertBisher gleichwertigeAusbildung : Bool) (wesentlichUnterschritten : Wertung)
    (zustimmung : Bool) : Wertung :=
  GSVG.PvErwerbsunfaehigkeit.rehaZumutbar beruecksichtigt qualifiziertBisher gleichwertigeAusbildung wesentlichUnterschritten zustimmung

theorem bsvg_reha :
    rehaAnspruch ⟨2026, 3, 1⟩ true ja = ja ∧ rehaAnspruch ⟨2026, 3, 1⟩ true nein = nein ∧
    rehaAnspruch ⟨2026, 3, 1⟩ false ja = offen ∧ rehaAnspruch ⟨2015, 12, 31⟩ true ja = offen ∧
    rehaAnspruch ⟨2016, 1, 1⟩ true ja = ja ∧ rehaMassnahme ja ja ja nein ja = offen ∧ rehaMassnahme ja ja ja ja ja = nein ∧
    rehaZumutbar true true false nein true = nein ∧ rehaZumutbar true false false ja true = offen := by decide

/-! ## § 124: Begriff der Erwerbsunfähigkeit -/

/-- Eingaben zum Härtefall des § 124 Abs 1a: ohne die Arbeitslosigkeit, die ASVG und GSVG verlangen. -/
structure Haertefall where
  geburtstag : Datum
  versicherungsmonate : Nat
  beitragsmonateErwerb : Nat
  nurGeringstesProfil : Wertung
  keinArbeitsplatzInEinemJahr : Wertung

/-- § 124 Abs 1a: erwerbsunfähig ab 50 mit 360 Versicherungsmonaten, davon 240 Beitragsmonaten aus Erwerbstätigkeit, wenn
    nur Tätigkeiten mit geringstem Anforderungsprofil möglich sind und kein Arbeitsplatz in einem Jahr zu erlangen ist.
    @key p124/abs1a/satz1
    @key p124/abs1a/z1
    @key p124/abs1a/z2
    @key p124/abs1a/z3 -/
def haertefall (stichtag : Datum) (h : Haertefall) : Wertung :=
  if stichtag.lt fassungAb then offen
  else und (einig (fun l => (tag l h.geburtstag 50).le stichtag))
    (und (ofBool (decide (360 ≤ h.versicherungsmonate) && decide (240 ≤ h.beitragsmonateErwerb)))
      (und h.nurGeringstesProfil h.keinArbeitsplatzInEinemJahr))

/-- § 124 Abs 1b: Tätigkeit mit geringstem Anforderungsprofil; ein Haltungswechsel schadet nicht.
    @key p124/abs1b/satz1
    @key p124/abs1b/satz2 -/
def geringstesProfil (leicht durchschnittlicherZeitdruck vorwiegendSitzend wechseltZwischendurch : Bool) : Bool :=
  GSVG.PvErwerbsunfaehigkeit.geringstesProfil leicht durchschnittlicherZeitdruck vorwiegendSitzend wechseltZwischendurch

def musterHaertefall : Haertefall := ⟨⟨1971, 3, 10⟩, 360, 240, ja, ja⟩

theorem bsvg_haertefall_schwellen :
    haertefall ⟨2026, 5, 1⟩ musterHaertefall = ja ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with versicherungsmonate := 359 } = nein ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with beitragsmonateErwerb := 239 } = nein ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with nurGeringstesProfil := nein } = nein ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with keinArbeitsplatzInEinemJahr := offen } = offen ∧
    haertefall ⟨2021, 3, 1⟩ musterHaertefall = nein ∧ haertefall ⟨2021, 4, 1⟩ musterHaertefall = ja ∧
    haertefall ⟨2015, 12, 31⟩ musterHaertefall = offen ∧ haertefall ⟨2016, 1, 1⟩ { musterHaertefall with geburtstag := ⟨1960, 1, 1⟩ } = ja ∧
    geringstesProfil true true true true = true ∧ geringstesProfil true true false true = false := by decide +kernel

/-- Anders als im ASVG schadet fehlende Arbeitslosigkeit nicht: Der BSVG-Härtefall entspricht dem ASVG-Härtefall, als wäre
    die Person zwölf Monate arbeitslos gewesen; mit elf Monaten Arbeitslosigkeit sagt das ASVG `nein`. -/
theorem bsvg_haertefall_ohne_arbeitslosigkeit :
    (∀ (s : Datum) (h : Haertefall), s.lt fassungAb = false →
      haertefall s h = ASVG.Invaliditaet255.haertefall s
        ⟨h.geburtstag, 12, h.versicherungsmonate, h.beitragsmonateErwerb, h.nurGeringstesProfil, h.keinArbeitsplatzInEinemJahr⟩) ∧
    ASVG.Invaliditaet255.haertefall ⟨2026, 5, 1⟩ ⟨⟨1971, 3, 10⟩, 11, 360, 240, ja, ja⟩ = nein ∧
    haertefall ⟨2026, 5, 1⟩ musterHaertefall = ja := by
  refine ⟨fun s h hs => ?_, by decide +kernel, by decide +kernel⟩
  simp [haertefall, ASVG.Invaliditaet255.haertefall, hs]

/-- § 124 Abs 2 und 2a: erwerbsunfähig ab 60 in der ausgeübten selbständigen Tätigkeit (120 von 180 Monaten, davon höchstens
    60 gleichartig unselbständig), auch mit zumutbarer Änderung der Ausstattung. Wie § 133 Abs 3 und 3a GSVG; vor 2017
    `offen`, weil Übergangsalter hier nicht gelesen sind.
    @key p124/abs2/satz1
    @key p124/abs2a -/
def taetigkeitsschutz (stichtag : Datum) (f : GSVG.PvErwerbsunfaehigkeit.Abs3Fall) : Wertung :=
  if stichtag.lt ⟨2017, 1, 1⟩ then offen else GSVG.PvErwerbsunfaehigkeit.taetigkeitsschutz stichtag f

/-- § 124 Abs 2 Satz 3: Länge des Rahmenzeitraums (180 Monate) mit neutralen Monaten nach § 112 Z 4 lit a, Übergangsgeld
    nach § 156 und höchstens 60 Monaten Rehabilitations- oder Umschulungsgeld.
    @key p124/abs2/satz3
    @key p124/abs2/z1
    @key p124/abs2/z2 -/
def rahmen180 (neutralOderUebergangsgeld rehaOderUmschulungsgeld : Nat) : Nat :=
  GSVG.PvErwerbsunfaehigkeit.rahmen3 neutralOderUebergangsgeld rehaOderUmschulungsgeld

theorem bsvg_taetigkeitsschutz :
    taetigkeitsschutz ⟨2026, 3, 1⟩ GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit = ja ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit with selbstaendigMonate := 119 } = nein ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit with selbstaendigMonate := 60, gleichartigUnselbstaendigMonate := 60 } = ja ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit with selbstaendigMonate := 59, gleichartigUnselbstaendigMonate := 90 } = nein ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit with auchMitAenderung := nein } = nein ∧
    taetigkeitsschutz ⟨2017, 1, 1⟩ { GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit with geburtstag := ⟨1956, 2, 2⟩ } = ja ∧
    taetigkeitsschutz ⟨2016, 12, 31⟩ { GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit with geburtstag := ⟨1950, 2, 2⟩ } = offen ∧
    rahmen180 0 60 = 240 ∧ rahmen180 0 61 = 240 ∧ rahmen180 5 0 = 185 := by decide +kernel

/-- § 124 Abs 3: nach gewährter Rehabilitation (Ziel des § 150 Abs 3 erreicht), 36 Kalendermonate in der neuen Tätigkeit,
    Mitarbeit für den Betrieb notwendig und außerstande dazu. Wie § 133 Abs 4 GSVG.
    @key p124/abs3/satz1 -/
def nachRehabilitation (massnahmenGewaehrt : Bool) (zielErreicht betriebsnotwendig ausserStandeNeueTaetigkeit : Wertung)
    (neueTaetigkeitMonate : Nat) : Wertung :=
  GSVG.PvErwerbsunfaehigkeit.nachRehabilitation massnahmenGewaehrt zielErreicht betriebsnotwendig ausserStandeNeueTaetigkeit
    neueTaetigkeitMonate

/-- § 124 Abs 4: schon vor der ersten Erwerbstätigkeit außerstande und 120 Beitragsmonate erworben.
    @key p124/abs4 -/
def schonBeiEintritt (vorEintrittAusserStande : Wertung) (beitragsmonate : Nat) : Wertung :=
  GSVG.PvErwerbsunfaehigkeit.schonBeiEintritt vorEintrittAusserStande beitragsmonate

/-- Alle Wege des § 124. `ausserStandeRegelmaessig`: außerstande, einem regelmäßigen Erwerb nachzugehen (Abs 1, gesamter
    Arbeitsmarkt, RS0086458). -/
structure Fall124 where
  ausserStandeRegelmaessig : Wertung
  haerte : Haertefall
  taetigkeit : GSVG.PvErwerbsunfaehigkeit.Abs3Fall
  nachReha : Wertung
  eintritt : Wertung

/-- § 124: erwerbsunfähig auf irgendeinem Weg; die Wege sind alternativ. Einen Betriebsschutz ab 50 gibt es nicht.
    @key p124/abs1 -/
def erwerbsunfaehig (stichtag : Datum) (f : Fall124) : Wertung :=
  if stichtag.lt fassungAb then offen
  else oder f.ausserStandeRegelmaessig (oder (haertefall stichtag f.haerte)
    (oder (taetigkeitsschutz stichtag f.taetigkeit) (oder f.nachReha f.eintritt)))

/-- Muster: keiner der Wege. -/
def musterKeinWeg : Fall124 :=
  ⟨nein, { musterHaertefall with keinArbeitsplatzInEinemJahr := nein },
    { GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit with ausserStande := nein }, nein, nein⟩

theorem bsvg_erwerbsunfaehig_alternativ :
    erwerbsunfaehig ⟨2026, 3, 1⟩ musterKeinWeg = nein ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with ausserStandeRegelmaessig := ja } = ja ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with haerte := musterHaertefall } = ja ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with taetigkeit := GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit } = ja ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with nachReha := offen } = offen ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with eintritt := ja } = ja ∧
    erwerbsunfaehig ⟨2015, 12, 31⟩ { musterKeinWeg with ausserStandeRegelmaessig := ja } = offen ∧
    nachRehabilitation true ja ja ja 36 = ja ∧ nachRehabilitation true ja ja ja 35 = nein ∧
    nachRehabilitation false ja ja ja 40 = nein ∧ nachRehabilitation true offen ja ja 36 = offen ∧
    nachRehabilitation true ja nein ja 36 = nein ∧ schonBeiEintritt ja 120 = ja ∧ schonBeiEintritt ja 119 = nein := by decide +kernel

/-- Der Betriebsschutz ab 50 des GSVG hat im BSVG keine Entsprechung: Wer nur die Arbeit am Hof nicht mehr schafft, ist bei 55
    Jahren nach § 124 nicht erwerbsunfähig, ein gewerblicher Fall mit denselben Merkmalen schon. -/
theorem bsvg_kein_betriebsschutz_ab_50 :
    GSVG.PvErwerbsunfaehigkeit.abBetrieb50 ⟨2026, 3, 1⟩ GSVG.PvErwerbsunfaehigkeit.musterBetrieb = ja ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ musterKeinWeg = nein := by decide +kernel

/-! ## § 124a und § 124b -/

/-- § 124a: Antrag auf Feststellung der Erwerbsunfähigkeit vor dem Pensionsantrag. Nachher sagt der Text nichts; bei jahrelang
    fehlender Pflichtversicherung verneint RS0085925 das Interesse (`offen`).
    @key p124a/t1 -/
def feststellungVorher (vorPensionsantrag jahrelangNichtPflichtversichert : Bool) : Wertung :=
  if jahrelangNichtPflichtversichert then offen else GSVG.PvErwerbsunfaehigkeit.feststellungVorher vorPensionsantrag

/-- § 124b Abs 1 Satz 1 und Abs 2: letzter Tag der längstens befristeten Pension, `some none` bei dauernd anzunehmender
    Erwerbsunfähigkeit, `none` solange das offen ist.
    @key p124b/abs1/satz1
    @key p124b/abs2 -/
def befristetBis (stichtag : Datum) (dauerndAnzunehmen : Wertung) : Option (Option Datum) :=
  GSVG.PvErwerbsunfaehigkeit.befristetBis stichtag dauerndAnzunehmen

/-- § 124b Abs 1 Satz 2: Weiterzuerkennung, wenn die Erwerbsunfähigkeit weiter besteht und der Antrag binnen drei Monaten
    nach dem Wegfall gestellt ist.
    @key p124b/abs1/satz2 -/
def weitergewaehrung (ende antrag : Datum) (weiterErwerbsunfaehig : Wertung) : Wertung :=
  GSVG.PvErwerbsunfaehigkeit.weitergewaehrung ende antrag weiterErwerbsunfaehig

/-- § 124b Abs 3: Gegen den Ausspruch der Befristung keine Klage; zu anderen Teilen des Bescheides sagt der Absatz nichts.
    @key p124b/abs3 -/
def klageGegen (nurBefristung : Bool) : Wertung := GSVG.PvErwerbsunfaehigkeit.klageGegen nurBefristung

theorem bsvg_befristung_24_monate :
    befristetBis ⟨2026, 3, 1⟩ nein = some (some ⟨2028, 2, 29⟩) ∧ befristetBis ⟨2027, 1, 1⟩ nein = some (some ⟨2028, 12, 31⟩) ∧
    befristetBis ⟨2026, 3, 1⟩ ja = some none ∧ befristetBis ⟨2026, 3, 1⟩ offen = none ∧
    weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 5, 29⟩ ja = ja ∧ weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 6, 1⟩ ja = nein ∧
    weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 5, 2⟩ nein = nein ∧ klageGegen true = nein ∧ klageGegen false = offen ∧
    feststellungVorher true false = ja ∧ feststellungVorher false false = offen ∧ feststellungVorher true true = offen := by
  decide +kernel

/-! ## § 123: Anspruch auf Erwerbsunfähigkeitspension -/

/-- § 123 Abs 2: frühere Leistungen, nach deren Anfall kein Anspruch mehr entstehen kann. -/
inductive FruehereLeistung where
  | keine
  /-- Alterspension nach BSVG, ASVG (ohne Knappschaftssold) oder GSVG. -/
  | alterspension
  | knappschaftssold
  /-- Pension aus geminderter Arbeitsfähigkeit nach dem ASVG. -/
  | geminderteArbeitsfaehigkeitAsvg
  /-- Erwerbsunfähigkeitspension nach dem GSVG. -/
  | erwerbsunfaehigkeitGsvg
  deriving DecidableEq, Repr

private def FruehereLeistung.alsGsvg : FruehereLeistung → GSVG.PvErwerbsunfaehigkeit.FruehereLeistung
  | .keine => .keine
  | .alterspension => .alterspension
  | .knappschaftssold => .knappschaftssold
  | .geminderteArbeitsfaehigkeitAsvg => .geminderteArbeitsfaehigkeitAsvg
  | .erwerbsunfaehigkeitGsvg => .erwerbsunfaehigkeitBsvg

/-- Eingaben zu § 123 Abs 1. `alterspensionErfuellt`: am Stichtag Voraussetzungen einer Alterspension außer der
    Korridorpension nach § 4 Abs 2 APG erfüllt. -/
structure EuFall where
  stichtag : Datum
  rehaAnspruch : Wertung
  massnahmenZweckmaessig : Wertung
  massnahmenZumutbar : Wertung
  erwerbsunfaehig : Wertung
  sechsMonate : Wertung
  wartezeit : Wertung
  alterspensionErfuellt : Bool
  frueher : FruehereLeistung

/-- § 123 Abs 1 und 2: Anspruch auf Erwerbsunfähigkeitspension. Kein Anspruch auf Rehabilitation oder Maßnahmen nicht
    zweckmäßig oder nicht zumutbar, Erwerbsunfähigkeit voraussichtlich sechs Monate, Wartezeit, noch keine Alterspension.
    @key p123/abs1/satz1
    @key p123/abs1/z1
    @key p123/abs1/z2
    @key p123/abs1/z3
    @key p123/abs1/z4
    @key p123/abs2 -/
def anspruch (f : EuFall) : Wertung :=
  GSVG.PvErwerbsunfaehigkeit.anspruch ⟨f.stichtag, f.rehaAnspruch, f.massnahmenZweckmaessig, f.massnahmenZumutbar,
    f.erwerbsunfaehig, f.sechsMonate, f.wartezeit, f.alterspensionErfuellt, f.frueher.alsGsvg⟩

def musterEu : EuFall := ⟨⟨2026, 3, 1⟩, nein, ja, ja, ja, ja, ja, false, .keine⟩

theorem bsvg_eu_anspruch :
    anspruch musterEu = ja ∧ anspruch { musterEu with rehaAnspruch := ja } = nein ∧
    anspruch { musterEu with rehaAnspruch := ja, massnahmenZumutbar := nein } = ja ∧
    anspruch { musterEu with rehaAnspruch := ja, massnahmenZweckmaessig := nein } = ja ∧
    anspruch { musterEu with erwerbsunfaehig := nein } = nein ∧ anspruch { musterEu with sechsMonate := nein } = nein ∧
    anspruch { musterEu with wartezeit := offen } = offen ∧ anspruch { musterEu with alterspensionErfuellt := true } = nein ∧
    anspruch { musterEu with frueher := .alterspension } = nein ∧
    anspruch { musterEu with frueher := .geminderteArbeitsfaehigkeitAsvg } = nein ∧
    anspruch { musterEu with frueher := .erwerbsunfaehigkeitGsvg } = nein ∧
    anspruch { musterEu with frueher := .knappschaftssold } = ja ∧
    anspruch { musterEu with stichtag := ⟨2015, 12, 31⟩ } = offen := by decide +kernel

/-- § 123 Abs 3: Pensionsbeziehern nach gewährter Rehabilitation; alle vier Voraussetzungen (Ziel erreicht, erwerbsunfähig nach
    § 124 Abs 3, 36 Beitragsmonate aus selbständiger Tätigkeit während der Pension, befähigt durch Rehabilitation in der
    Unfallversicherung oder in der Pensionsversicherung nach dem BSVG).
    @key p123/abs3/satz1
    @key p123/abs3/z1
    @key p123/abs3/z2
    @key p123/abs3/z3
    @key p123/abs3/z4 -/
def anspruchNachReha (massnahmenGewaehrt : Bool) (zielErreicht erwerbsunfaehig124Abs3 : Wertung) (beitragsmonate : Nat)
    (befaehigtDurchRehaUvOderPvBsvg : Bool) : Wertung :=
  GSVG.PvErwerbsunfaehigkeit.anspruchNachReha massnahmenGewaehrt zielErreicht erwerbsunfaehig124Abs3 beitragsmonate
    befaehigtDurchRehaUvOderPvBsvg

/-- § 123 Abs 5 und 6: Pension des Kalendermonats in Hundertstelcent; Erwerbseinkommen über der Geringfügigkeitsgrenze macht
    sie zur Anteilspension. `pension`: nach § 130 ohne besonderen Steigerungsbetrag. Beträge nur 2026 und 2027
    (BGBl. II Nr. 386/2026 nennt für § 123 Abs 6 dieselben Werte wie für das ASVG).
    @key p123/abs5
    @key p123/abs6/satz1
    @key p123/abs6/z1
    @key p123/abs6/z2
    @key p123/abs6/z3/satz1
    @key p123/abs6/z3/lita
    @key p123/abs6/z3/litb
    @key p123/abs6/z3/litc
    @key p123/abs6/z3/s1
    @key p123/abs6/z4
    @key p123/abs6/s1 -/
def anteilspension (jahr pension einkommen : Nat) : Option Nat :=
  if jahr < 2026 then none else ASVG.Invaliditaetspension254.anteilspension jahr pension einkommen

/-- § 123 Abs 7: Anlässe der Neufeststellung des Prozentsatzes.
    @key p123/abs7/satz1
    @key p123/abs7/satz2
    @key p123/abs7/z1
    @key p123/abs7/z2
    @key p123/abs7/z3/satz1 -/
def neufeststellung (a : ASVG.Invaliditaetspension254.Anlass) : Wertung := GSVG.PvErwerbsunfaehigkeit.neufeststellung a

theorem bsvg_eu_nach_reha_und_anteil :
    anspruchNachReha true ja ja 36 true = ja ∧ anspruchNachReha true ja ja 35 true = nein ∧
    anspruchNachReha false ja ja 36 true = nein ∧ anspruchNachReha true ja ja 36 false = nein ∧
    anspruchNachReha true offen ja 36 true = offen ∧ anspruchNachReha true ja nein 36 true = nein ∧
    anteilspension 2027 400000 (ASVG.Pflichtversicherung.grenze2027) = some 40000000 ∧
    anteilspension 2026 400000 100000 = some 30000000 ∧ anteilspension 2025 400000 100000 = none ∧
    anteilspension 2028 400000 100000 = none ∧
    neufeststellung .pensionsanpassung = ja ∧ neufeststellung .anderer = offen := by decide

end AustrianLawLean.BSVG.PvErwerbsunfaehigkeit
