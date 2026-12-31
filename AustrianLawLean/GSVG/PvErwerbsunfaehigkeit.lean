import AustrianLawLean.ASVG.Invaliditaet255
import AustrianLawLean.ASVG.Invaliditaetspension254
import AustrianLawLean.ASVG.Witwenpension258
import AustrianLawLean.Grundlagen.WegfallFrist

/-!
# GSVG: Erwerbsunfähigkeit, Erwerbsunfähigkeitspension und berufliche Rehabilitation (§§ 131 bis 133b)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 131 (`NOR40125187`),
§ 132 (`NOR40275047`), § 133 (`NOR40178469`), § 133a (`NOR12098627`), § 133b (`NOR12098628`). BGBl. I Nr. 147/2026
ändert diese Paragraphen nicht. Die Beträge des § 132 Abs 6 für 2027 stehen in BGBl. II Nr. 386/2026.

Das Modell rechnet für Stichtage ab 1. Jänner 2016. Frühere Stichtage sind `offen`.

Zitate:
* **§ 132 Abs 1 Z 2 GSVG:** „die Erwerbsunfähigkeit (§ 133) voraussichtlich sechs Monate andauert oder andauern würde“.
* **§ 133 Abs 1 GSVG:** „außerstande ist, einem regelmäßigen Erwerb nachzugehen“.
* **§ 133 Abs 2 GSVG:** „deren persönliche Arbeitsleistung zur Aufrechterhaltung des Betriebes notwendig war“,
  „zuletzt durch mindestens 60 Kalendermonate ausgeübt hat“, „in zumindest 90 Pflichtversicherungsmonaten“, „jeweils 30
  Kalendertage zu einem Kalendermonat zusammenzufassen“.
* **§ 133 Abs 3 GSVG:** „in den letzten 180 Kalendermonaten vor dem Stichtag mindestens 120 Kalendermonate hindurch
  ausgeübt hat“, „die Möglichkeit einer zumutbaren Änderung der sachlichen und personellen Ausstattung“.
* **§ 133b Abs 1 GSVG:** „längstens für die Dauer von 24 Monaten ab dem Stichtag.“

Ergänzend gelesen: § 255 Abs 2 und 2a ASVG (nach § 133 Abs 2 GSVG anzuwenden).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (Justiz): `GSVG §133` 68 Treffer, die ersten 20 gelesen; `GSVG §132` 8 Treffer, nur die Liste
gesehen. Zu §§ 131, 133a und 133b nicht abgefragt, VwGH, VfGH und BVwG nicht abgefragt.

* **OGH RS0086458** (`ECLI:AT:OGH0002:1988:RS0086458`): »Die Verweisbarkeit erstreckt sich auf den gesamten Arbeitsmarkt,
  auf alle selbständigen und unselbständigen Erwerbstätigkeiten.« (zu Abs 1; Eingabe `ausserStandeRegelmaessig`)
* **OGH RS0084720** (`ECLI:AT:OGH0002:1987:RS0084720`): »Die Möglichkeit, einen konkreten Arbeitsplatz zu erlangen, gehört
  nicht zu den Tatbestandsmerkmalen der dauernden Erwerbsunfähigkeit.«
* **OGH RS0106510** (`ECLI:AT:OGH0002:1996:RS0106510`): »Ob dem Versicherten die Umorganisation des Betriebes durch
  Beschäftigung eines weiteren Mitarbeiters, der die Arbeiten des Versicherten zu übernehmen hätte, wirtschaftlich
  zumutbar ist, ist an Hand eines Vergleiches« der Betriebserfolge zu beurteilen. Das Modell führt die Umorganisation
  beim 50-Jährigen als eigene Eingabe.
* **OGH RS0086452** (`ECLI:AT:OGH0002:1993:RS0086452`): »können nur volle Monate einer die Pflichtversicherung
  begründenden selbständigen Erwerbstätigkeit berücksichtigt werden.« (frühere Fassung; siehe Spannungen)

## Spannungen

### § 133 Abs 2: Resttage

**Art:** Novelle

**Wortlaut:** „Soweit nicht ganze Kalendermonate einer Erwerbstätigkeit nach der Z 3 vorliegen, sind jeweils 30
Kalendertage zu einem Kalendermonat zusammenzufassen.“

**Rechtsprechung:** RS0086452 (10ObS40/93, 1993) zählt nur volle Monate; er ist zu einer früheren Fassung ergangen.

**Modell:** rechnet den geltenden Wortlaut.

**Reine Wortlautfragen**
* § 133b Abs 1 befristet die Pension nach § 132 Abs 1. Die Pension nach § 132 Abs 3 nennt er nicht; für sie sagt das
  Modell nichts.
* § 133 Abs 3 Satz 2 verlangt, die Änderung der Ausstattung zu berücksichtigen; Abs 2 sagt dazu nichts, die
  Umorganisation kommt dort aus der Rechtsprechung.

## Annahmen und Lesarten

* Das vollendete 50. (60.) Lebensjahr wird am Stichtag geprüft; gehen die zwei Zählweisen auseinander, ist es `offen`.
* Die Monate nach § 133 Abs 2 sind im Rahmenzeitraum gezählt (`rahmenMonate`), die nach Abs 3 im Rahmenzeitraum
  `rahmen4`.
* Das Schutzalter der Übergangsjahre 2013 bis 2016 (58 und 59 Jahre) rechnet `ASVG.Invaliditaet255.schutzalter`.
* Die 24 Monate nach § 133b Abs 1 beginnen mit dem Stichtagsmonat (Stichtag ist ein Monatserster nach § 113 Abs 2).
* Die Frist zur Weitergewährung rechnet `Grundlagen.WegfallFrist`; ob sie sich an freien Tagen verschiebt und bis wann
  sie bei einem Ende am Monatsletzten läuft, bleibt in diesen Tagen `offen`.

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die verbliebenen überlebenden Mutanten sind gleichwertig:

* `rehaErforderlich`: Bei 15 Kalenderjahren geben beide Zweige 36 (≤ 14 und < 15 ändern nichts).
* `rehaMassnahme` und `geringstesProfil`: Vertauschte Bedingungen derselben Verknüpfung; der Haltungswechsel wirkt nach Abs 2b
  Satz 2 gerade nicht.
* `taetigkeitsschutz`: Der Zweig ohne Schutzalter ist ab 2016 unerreichbar.

## Nicht modelliert

* @nicht-modelliert p131/abs5: Das Qualifikationsniveau richtet sich nach Ausbildung und Fachkompetenz; das Ergebnis steckt in der Eingabe `wesentlichUnterschritten`.
* @nicht-modelliert p131/abs6: Die §§ 163 bis 168 regeln Gewährung und Leistungen der Rehabilitation außerhalb dieses Pakets.
* @nicht-modelliert p132/abs3/s1: Der Eintritt des Versicherungsfalls folgt § 113 Abs 1 Z 2 entsprechend; er ist nicht Eingabe des Anspruchs nach Abs 3.
* @nicht-modelliert p132/abs7/z3/satz2: Anmerkung des RIS zu den Beträgen; sie stehen in `ASVG.Invaliditaetspension254.grenzen`.
-/

-- Modultabelle: §§ 131 bis 133b GSVG (Erwerbsunfähigkeit, Rehabilitation, Befristung), OGH RS0086458, RS0106510 | `gsvg_betriebsschutz_grenze`, `gsvg_taetigkeitsschutz_grenze`, `gsvg_befristung_24_monate`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvErwerbsunfaehigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Vollendung
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Stichtag rechnet das Modell. -/
def fassungAb : Datum := ⟨2016, 1, 1⟩

/-! ## § 131: berufliche Rehabilitation -/

/-- § 131 Abs 1 Z 2 und Schlussteil Satz 2: erforderliche Pflichtversicherungsmonate. `kalenderjahre`: vom Ende der Ausbildung
    bis zur Antragstellung; mehr als 15 erhöhen ab dem 16. Jahr um je drei bis höchstens 60.
    @key p131/abs1/s1/satz2 -/
def rehaErforderlich (kalenderjahre : Nat) : Nat := if kalenderjahre ≤ 15 then 36 else min 60 (36 + 3 * (kalenderjahre - 15))

/-- Die Monate mit Erwerbstätigkeit nach § 133 Abs 2 Z 3, § 255 Abs 1 ASVG oder als Angestellte/r. -/
structure RehaMonate where
  /-- in den letzten 36 Kalendermonaten vor dem Stichtag. -/
  in36 : Nat
  /-- Versicherungsmonate nach § 3 Abs 3 Z 1 und 2 in diesen 36 Monaten. -/
  nach3Z12 : Nat
  gesamt : Nat
  /-- Versicherungsmonate nach § 3 Abs 3 Z 4. -/
  nach3Z4 : Nat

/-- § 131 Abs 1 Z 1 oder Z 2: mindestens zwölf Monate in den letzten 36 oder die erforderlichen Monate insgesamt (§ 3 Abs 3
    Z 4 höchstens zwölf).
    @key p131/abs1/z1
    @key p131/abs1/z2
    @key p131/abs1/s1/satz1 -/
def rehaErsatzweg (m : RehaMonate) (kalenderjahre : Nat) : Bool :=
  decide (12 ≤ m.in36 + m.nach3Z12) || decide (rehaErforderlich kalenderjahre ≤ m.gesamt + min 12 m.nach3Z4)

/-- § 131 Abs 1 Satz 1 und 2: Anspruch auf berufliche Rehabilitation. `voraussetzungen`: die Voraussetzungen der
    Erwerbsunfähigkeitspension nach § 132 Abs 1 sind erfüllt, wahrscheinlich erfüllt oder in absehbarer Zeit erfüllt.
    `ohneAbs2Monate`: dasselbe, wenn nur die Pflichtversicherungsmonate nach § 133 Abs 2 fehlen.
    @key p131/abs1/satz1
    @key p131/abs1/satz2 -/
def rehaAnspruch (stichtag : Datum) (voraussetzungen ohneAbs2Monate : Wertung) (m : RehaMonate) (kalenderjahre : Nat) : Wertung :=
  if stichtag.lt fassungAb then offen
  else oder voraussetzungen (und ohneAbs2Monate (ofBool (rehaErsatzweg m kalenderjahre)))

theorem gsvg_reha_monate :
    rehaErforderlich 15 = 36 ∧ rehaErforderlich 16 = 39 ∧ rehaErforderlich 22 = 57 ∧ rehaErforderlich 23 = 60 ∧
    rehaErforderlich 30 = 60 ∧ rehaErsatzweg ⟨11, 0, 0, 0⟩ 10 = false ∧ rehaErsatzweg ⟨11, 1, 0, 0⟩ 10 = true ∧
    rehaErsatzweg ⟨0, 0, 36, 0⟩ 15 = true ∧ rehaErsatzweg ⟨0, 0, 35, 0⟩ 15 = false ∧ rehaErsatzweg ⟨0, 0, 38, 0⟩ 16 = false ∧
    rehaErsatzweg ⟨0, 0, 24, 20⟩ 15 = true ∧ rehaErsatzweg ⟨0, 0, 23, 20⟩ 15 = false ∧
    rehaAnspruch ⟨2026, 3, 1⟩ nein ja ⟨12, 0, 0, 0⟩ 5 = ja ∧ rehaAnspruch ⟨2026, 3, 1⟩ nein ja ⟨11, 0, 0, 0⟩ 5 = nein ∧
    rehaAnspruch ⟨2026, 3, 1⟩ ja nein ⟨0, 0, 0, 0⟩ 5 = ja ∧ rehaAnspruch ⟨2026, 3, 1⟩ offen nein ⟨0, 0, 0, 0⟩ 5 = offen ∧
    rehaAnspruch ⟨2015, 12, 1⟩ ja ja ⟨12, 0, 0, 0⟩ 5 = offen := by decide

/-- § 131 Abs 2 und 3: Kommt die Maßnahme in Betracht? Wie `ASVG.Invaliditaetspension254.geeigneteMassnahme`: die Merkmale
    sind notwendig, das Ergebnis ist `nein` oder `offen`.
    @key p131/abs2
    @key p131/abs3/satz1
    @key p131/abs3/satz2 -/
def rehaMassnahme (erwerbsunfaehigkeitVermieden wiedereingliederung ausreichendZweckmaessig ueberDasNotwendige zumutbar : Wertung) :
    Wertung :=
  ASVG.Invaliditaetspension254.geeigneteMassnahme erwerbsunfaehigkeitVermieden wiedereingliederung ausreichendZweckmaessig
    ueberDasNotwendige zumutbar

/-- § 131 Abs 4: Zumutbarkeit. Wie `ASVG.Invaliditaetspension254.zumutbar`: nie `ja`.
    @key p131/abs4/satz1
    @key p131/abs4/satz2
    @key p131/abs4/satz3 -/
def rehaZumutbar (beruecksichtigt qualifiziertBisher gleichwertigeAusbildung : Bool) (wesentlichUnterschritten : Wertung)
    (zustimmung : Bool) : Wertung :=
  ASVG.Invaliditaetspension254.zumutbar beruecksichtigt qualifiziertBisher gleichwertigeAusbildung wesentlichUnterschritten zustimmung

theorem gsvg_reha_grenzen :
    rehaMassnahme ja ja ja nein ja = offen ∧ rehaMassnahme ja ja ja ja ja = nein ∧ rehaZumutbar true true false nein true = nein ∧
    rehaZumutbar true false false ja false = nein ∧ rehaZumutbar true false false ja true = offen ∧
    rehaZumutbar false false false nein true = nein := by decide

/-! ## § 133: Erwerbsunfähigkeit -/

/-- § 133 Abs 2 Schlussteil Satz 3: nicht ganze Monate je 30 Kalendertage zu einem Monat.
    @key p133/abs2/s1/satz3 -/
def monateAusTagen (ganzeMonate resttage : Nat) : Nat := ganzeMonate + resttage / 30

/-- § 133 Abs 2 Schlussteil Satz 2 (§ 255 Abs 2 Satz 3 und 4 ASVG): Länge des Rahmenzeitraums in Monaten.
    @key p133/abs2/s1/satz2 -/
def rahmenMonate (seitAusbildungsende sonstigeMonate rehaOderUmschulungsgeld : Nat) : Nat :=
  ASVG.Invaliditaet255.rahmenMonate seitAusbildungsende sonstigeMonate rehaOderUmschulungsgeld

/-- Eingaben zum Betriebsschutz nach § 133 Abs 2. -/
structure Abs2Fall where
  geburtstag : Datum
  /-- persönliche Arbeitsleistung war zur Aufrechterhaltung des Betriebes notwendig. -/
  betriebsnotwendig : Wertung
  /-- Kalendermonate der zuletzt ausgeübten Erwerbstätigkeit. -/
  letzteTaetigkeitMonate : Nat
  /-- Kalendermonate vom Ende der Ausbildung bis zum Stichtag. -/
  seitAusbildungsende : Nat
  /-- ganze Pflichtversicherungsmonate im Rahmenzeitraum (selbständig nach Z 3, Angestellte oder § 255 Abs 1 ASVG). -/
  ganzeMonate : Nat
  resttage : Nat
  /-- außerstande, einer ähnlichen selbständigen Erwerbstätigkeit nachzugehen. -/
  ausserStandeAehnlich : Wertung
  /-- auch mit zumutbarer Umorganisation des Betriebes (RS0106510). -/
  auchMitUmorganisation : Wertung
  /-- kann eine Tätigkeit ausüben, zu der berufliche Rehabilitation erfolgreich ausgebildet hat (Abs 5). -/
  kannUmschulungsberuf : Wertung

/-- § 133 Abs 2 und 5: erwerbsunfähig nach dem 50. Lebensjahr beim notwendigen Mitarbeiten im Betrieb.
    @key p133/abs2/satz1
    @key p133/abs2/z1
    @key p133/abs2/z2
    @key p133/abs2/z3
    @key p133/abs2/s1/satz1
    @key p133/abs5 -/
def abBetrieb50 (stichtag : Datum) (f : Abs2Fall) : Wertung :=
  if stichtag.lt fassungAb then offen
  else und (einig (fun l => (tag l f.geburtstag 50).le stichtag))
    (und f.betriebsnotwendig
      (und (ofBool (decide (60 ≤ f.letzteTaetigkeitMonate) &&
          decide (ASVG.Invaliditaet255.gefordert f.seitAusbildungsende ≤ monateAusTagen f.ganzeMonate f.resttage)))
        (und f.ausserStandeAehnlich (und f.auchMitUmorganisation (nicht f.kannUmschulungsberuf)))))

/-- Muster: 55-jährige Person, Ausbildung lange zurück. -/
def musterBetrieb : Abs2Fall := ⟨⟨1970, 5, 10⟩, ja, 60, 300, 90, 0, ja, ja, nein⟩

theorem gsvg_betriebsschutz_grenze :
    abBetrieb50 ⟨2026, 3, 1⟩ musterBetrieb = ja ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with letzteTaetigkeitMonate := 59 } = nein ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with ganzeMonate := 89 } = nein ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with ganzeMonate := 89, resttage := 29 } = nein ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with ganzeMonate := 89, resttage := 30 } = ja ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with seitAusbildungsende := 100, ganzeMonate := 50 } = ja ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with seitAusbildungsende := 100, ganzeMonate := 49 } = nein ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with betriebsnotwendig := offen } = offen ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with auchMitUmorganisation := nein } = nein ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with kannUmschulungsberuf := ja } = nein ∧
    abBetrieb50 ⟨2015, 12, 1⟩ musterBetrieb = offen := by decide +kernel

theorem gsvg_betriebsschutz_alter :
    abBetrieb50 ⟨2020, 5, 1⟩ musterBetrieb = nein ∧ abBetrieb50 ⟨2020, 6, 1⟩ musterBetrieb = ja ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with geburtstag := ⟨1976, 3, 2⟩ } = offen ∧
    abBetrieb50 ⟨2026, 3, 1⟩ { musterBetrieb with geburtstag := ⟨1976, 3, 4⟩ } = nein ∧
    monateAusTagen 5 59 = 6 ∧ monateAusTagen 5 60 = 7 ∧ rahmenMonate 180 10 100 = 180 ∧ rahmenMonate 181 10 100 = 250 := by
  decide +kernel

/-- § 133 Abs 2a (wie § 255 Abs 3a ASVG, ohne Berufsschutzbedingung): `ASVG.Invaliditaet255.haertefall`.
    @key p133/abs2a/satz1
    @key p133/abs2a/z1
    @key p133/abs2a/z2
    @key p133/abs2a/z3
    @key p133/abs2a/z4 -/
def haertefall (stichtag : Datum) (h : ASVG.Invaliditaet255.Haertefall) : Wertung :=
  if stichtag.lt fassungAb then offen else ASVG.Invaliditaet255.haertefall stichtag h

/-- § 133 Abs 2b: Tätigkeit mit geringstem Anforderungsprofil; ein Haltungswechsel schadet nicht.
    @key p133/abs2b/satz1
    @key p133/abs2b/satz2 -/
def geringstesProfil (leicht durchschnittlicherZeitdruck vorwiegendSitzend wechseltZwischendurch : Bool) : Bool :=
  ASVG.Invaliditaet255.geringstesProfil leicht durchschnittlicherZeitdruck vorwiegendSitzend wechseltZwischendurch

theorem gsvg_haertefall :
    haertefall ⟨2026, 3, 1⟩ ASVG.Invaliditaet255.musterHaertefall = ja ∧
    haertefall ⟨2015, 12, 1⟩ ASVG.Invaliditaet255.musterHaertefall = offen ∧
    geringstesProfil true true true true = true ∧ geringstesProfil true true false true = false := by decide +kernel

/-- Eingaben zum Tätigkeitsschutz nach § 133 Abs 3 und 3a. -/
structure Abs3Fall where
  geburtstag : Datum
  /-- Monate der selbständigen Erwerbstätigkeit im Rahmenzeitraum (`ASVG.Invaliditaet255.rahmen4`). -/
  selbstaendigMonate : Nat
  /-- Monate einer gleichartigen unselbständigen Tätigkeit im Rahmenzeitraum (Abs 3a). -/
  gleichartigUnselbstaendigMonate : Nat
  ausserStande : Wertung
  /-- auch mit zumutbarer Änderung der sachlichen und personellen Ausstattung des Betriebes. -/
  auchMitAenderung : Wertung

/-- § 133 Abs 3 Satz 1 und 2 und Abs 3a: erwerbsunfähig ab 60 (58, 59 in den Übergangsjahren) in der ausgeübten Tätigkeit.
    @key p133/abs3/satz1
    @key p133/abs3/satz2
    @key p133/abs3a -/
def taetigkeitsschutz (stichtag : Datum) (f : Abs3Fall) : Wertung :=
  if stichtag.lt fassungAb then offen
  else match ASVG.Invaliditaet255.schutzalter stichtag.jahr with
    | none => offen
    | some a =>
        und (einig (fun l => (tag l f.geburtstag a).le stichtag))
          (und (ofBool (decide (120 ≤ f.selbstaendigMonate + min 60 f.gleichartigUnselbstaendigMonate)))
            (und f.ausserStande f.auchMitAenderung))

/-- § 133 Abs 3 Satz 3: Länge des Rahmenzeitraums (180 Monate) mit den neutralen Monaten nach § 121 Z 6 lit a, Übergangsgeld
    und höchstens 60 Monaten Rehabilitations- oder Umschulungsgeld.
    @key p133/abs3/satz3
    @key p133/abs3/z1
    @key p133/abs3/z2 -/
def rahmen3 (neutralOderUebergangsgeld rehaOderUmschulungsgeld : Nat) : Nat :=
  ASVG.Invaliditaet255.rahmen4 neutralOderUebergangsgeld rehaOderUmschulungsgeld

def musterTaetigkeit : Abs3Fall := ⟨⟨1965, 2, 2⟩, 120, 0, ja, ja⟩

theorem gsvg_taetigkeitsschutz_grenze :
    taetigkeitsschutz ⟨2026, 3, 1⟩ musterTaetigkeit = ja ∧
    taetigkeitsschutz ⟨2025, 1, 1⟩ musterTaetigkeit = nein ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with selbstaendigMonate := 119 } = nein ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with selbstaendigMonate := 60, gleichartigUnselbstaendigMonate := 60 } = ja ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with selbstaendigMonate := 59, gleichartigUnselbstaendigMonate := 90 } = nein ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with auchMitAenderung := nein } = nein ∧
    taetigkeitsschutz ⟨2016, 3, 1⟩ { musterTaetigkeit with geburtstag := ⟨1957, 2, 2⟩ } = ja ∧
    taetigkeitsschutz ⟨2017, 1, 1⟩ { musterTaetigkeit with geburtstag := ⟨1957, 2, 2⟩ } = nein ∧
    taetigkeitsschutz ⟨2015, 3, 1⟩ musterTaetigkeit = offen ∧ rahmen3 0 60 = 240 ∧ rahmen3 0 61 = 240 ∧ rahmen3 5 0 = 185 := by
  decide +kernel

/-- § 133 Abs 4: nach gewährter Rehabilitation, mit erreichtem Ziel (§ 157 Abs 3), 36 Kalendermonaten in der neuen Tätigkeit
    (`neueTaetigkeitMonate`: Resttage nach Abs 2 letzter Satz mit `monateAusTagen` umgerechnet).
    @key p133/abs4 -/
def nachRehabilitation (massnahmenGewaehrt : Bool) (zielErreicht betriebsnotwendig ausserStandeNeueTaetigkeit : Wertung)
    (neueTaetigkeitMonate : Nat) : Wertung :=
  und (ofBool (massnahmenGewaehrt && decide (36 ≤ neueTaetigkeitMonate)))
    (und zielErreicht (und betriebsnotwendig ausserStandeNeueTaetigkeit))

/-- § 133 Abs 6 (wie § 255 Abs 7 ASVG): schon vor der ersten Erwerbstätigkeit außerstande und 120 Beitragsmonate erworben.
    @key p133/abs6 -/
def schonBeiEintritt (vorEintrittAusserStande : Wertung) (beitragsmonate : Nat) : Wertung :=
  ASVG.Invaliditaet255.schonBeiEintritt vorEintrittAusserStande beitragsmonate

theorem gsvg_erwerbsunfaehig_wege :
    nachRehabilitation true ja ja ja 36 = ja ∧ nachRehabilitation true ja ja ja 35 = nein ∧
    nachRehabilitation false ja ja ja 40 = nein ∧ nachRehabilitation true offen ja ja 36 = offen ∧
    schonBeiEintritt ja 120 = ja ∧ schonBeiEintritt ja 119 = nein := by decide

/-- Alle Wege des § 133. `ausserStandeRegelmaessig`: außerstande, einem regelmäßigen Erwerb nachzugehen (Abs 1, gesamter
    Arbeitsmarkt, RS0086458). -/
structure Fall133 where
  ausserStandeRegelmaessig : Wertung
  betrieb : Abs2Fall
  haerte : ASVG.Invaliditaet255.Haertefall
  taetigkeit : Abs3Fall
  nachReha : Wertung
  eintritt : Wertung

/-- § 133 Abs 1 bis 6: erwerbsunfähig auf irgendeinem Weg; die Wege sind alternativ.
    @key p133/abs1 -/
def erwerbsunfaehig (stichtag : Datum) (f : Fall133) : Wertung :=
  if stichtag.lt fassungAb then offen
  else oder f.ausserStandeRegelmaessig (oder (abBetrieb50 stichtag f.betrieb)
    (oder (haertefall stichtag f.haerte) (oder (taetigkeitsschutz stichtag f.taetigkeit) (oder f.nachReha f.eintritt))))

/-- Muster: keiner der Wege. -/
def musterKeinWeg : Fall133 :=
  ⟨nein, { musterBetrieb with ausserStandeAehnlich := nein },
    { ASVG.Invaliditaet255.musterHaertefall with keinArbeitsplatzInEinemJahr := nein },
    { musterTaetigkeit with ausserStande := nein }, nein, nein⟩

theorem gsvg_erwerbsunfaehig_alternativ :
    erwerbsunfaehig ⟨2026, 3, 1⟩ musterKeinWeg = nein ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with ausserStandeRegelmaessig := ja } = ja ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with betrieb := musterBetrieb } = ja ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with haerte := ASVG.Invaliditaet255.musterHaertefall } = ja ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with taetigkeit := musterTaetigkeit } = ja ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with nachReha := offen } = offen ∧
    erwerbsunfaehig ⟨2026, 3, 1⟩ { musterKeinWeg with eintritt := ja } = ja ∧
    erwerbsunfaehig ⟨2015, 3, 1⟩ { musterKeinWeg with ausserStandeRegelmaessig := ja } = offen := by decide +kernel

/-! ## §§ 133a und 133b -/

/-- § 133a: Antrag auf Feststellung der Erwerbsunfähigkeit, bevor die Pension beantragt ist (ohne Beschränkung auf die
    Rehabilitation, anders als § 255a ASVG). Nachher sagt der Text nichts.
    @key p133a/t1 -/
def feststellungVorher (vorPensionsantrag : Bool) : Wertung := if vorPensionsantrag then ja else offen

theorem gsvg_feststellung : feststellungVorher true = ja ∧ feststellungVorher false = offen := by decide

/-- § 133b Abs 1 Satz 1: letzter Tag der längstens befristeten Pension (24 Monate ab dem Stichtag); bei dauernd anzunehmender
    Erwerbsunfähigkeit ohne Befristung (Abs 2). `offen` bleibt offen.
    @key p133b/abs1/satz1
    @key p133b/abs2 -/
def befristetBis (stichtag : Datum) (dauerndAnzunehmen : Wertung) : Option (Option Datum) :=
  match dauerndAnzunehmen with
  | ja => some none
  | nein => some (some (ASVG.Witwenpension258.monatsletzter stichtag 23))
  | offen => none

/-- § 133b Abs 1 Satz 2: Weiterzuerkennung für je längstens 24 Monate, wenn die Erwerbsunfähigkeit weiter besteht und der
    Antrag innerhalb von drei Monaten nach dem Wegfall gestellt ist.
    @key p133b/abs1/satz2 -/
def weitergewaehrung (ende antrag : Datum) (weiterErwerbsunfaehig : Wertung) : Wertung :=
  und weiterErwerbsunfaehig (AustrianLawLean.Grundlagen.WegfallFrist.rechtzeitigNachWegfall ende antrag)

/-- § 133b Abs 3: Gegen den Ausspruch der Befristung ist keine Klage zulässig; zu anderen Teilen des Bescheides sagt der Absatz
    nichts.
    @key p133b/abs3 -/
def klageGegen (nurBefristung : Bool) : Wertung := if nurBefristung then nein else offen

theorem gsvg_befristung_24_monate :
    befristetBis ⟨2026, 3, 1⟩ nein = some (some ⟨2028, 2, 29⟩) ∧ befristetBis ⟨2027, 1, 1⟩ nein = some (some ⟨2028, 12, 31⟩) ∧
    befristetBis ⟨2026, 3, 1⟩ ja = some none ∧ befristetBis ⟨2026, 3, 1⟩ offen = none ∧
    weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 5, 29⟩ ja = ja ∧ weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 6, 1⟩ ja = nein ∧
    weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 5, 2⟩ nein = nein ∧ klageGegen true = nein ∧ klageGegen false = offen := by
  decide +kernel

/-! ## § 132: Anspruch auf Erwerbsunfähigkeitspension -/

/-- § 132 Abs 2: frühere Leistungen, nach deren Anfall kein Anspruch mehr entstehen kann. -/
inductive FruehereLeistung where
  | keine
  /-- Alterspension nach GSVG, ASVG (ohne Knappschaftssold) oder BSVG. -/
  | alterspension
  | knappschaftssold
  /-- Pension aus geminderter Arbeitsfähigkeit nach dem ASVG. -/
  | geminderteArbeitsfaehigkeitAsvg
  /-- Erwerbsunfähigkeitspension nach dem BSVG. -/
  | erwerbsunfaehigkeitBsvg
  deriving DecidableEq, Repr

/-- § 132 Abs 2.
    @key p132/abs2 -/
def gesperrt : FruehereLeistung → Bool
  | .alterspension | .geminderteArbeitsfaehigkeitAsvg | .erwerbsunfaehigkeitBsvg => true
  | .keine | .knappschaftssold => false

theorem gsvg_sperre :
    gesperrt .keine = false ∧ gesperrt .alterspension = true ∧ gesperrt .knappschaftssold = false ∧
    gesperrt .geminderteArbeitsfaehigkeitAsvg = true ∧ gesperrt .erwerbsunfaehigkeitBsvg = true := by decide

/-- Eingaben zu § 132 Abs 1. `rehaAnspruch`: Anspruch nach § 131 Abs 1 und 2 (etwa `rehaAnspruch`); `zweckmaessig` und
    `zumutbar`: die Maßnahmen nach § 131 Abs 3 und 4. `alterspensionErfuellt`: am Stichtag Voraussetzungen einer
    Alterspension außer der Korridorpension erfüllt. -/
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

/-- § 132 Abs 1 und 2: Anspruch auf Erwerbsunfähigkeitspension.
    @key p132/abs1/satz1
    @key p132/abs1/z1
    @key p132/abs1/z2
    @key p132/abs1/z3
    @key p132/abs1/z4 -/
def anspruch (f : EuFall) : Wertung :=
  if f.stichtag.lt fassungAb then offen
  else und (ofBool (!f.alterspensionErfuellt && !gesperrt f.frueher))
    (und (oder (nicht f.rehaAnspruch) (oder (nicht f.massnahmenZweckmaessig) (nicht f.massnahmenZumutbar)))
      (und f.erwerbsunfaehig (und f.sechsMonate f.wartezeit)))

def musterEu : EuFall := ⟨⟨2026, 3, 1⟩, nein, ja, ja, ja, ja, ja, false, .keine⟩

theorem gsvg_eu_anspruch :
    anspruch musterEu = ja ∧ anspruch { musterEu with rehaAnspruch := ja } = nein ∧
    anspruch { musterEu with rehaAnspruch := ja, massnahmenZumutbar := nein } = ja ∧
    anspruch { musterEu with rehaAnspruch := ja, massnahmenZweckmaessig := nein } = ja ∧
    anspruch { musterEu with erwerbsunfaehig := nein } = nein ∧ anspruch { musterEu with sechsMonate := nein } = nein ∧
    anspruch { musterEu with wartezeit := offen } = offen ∧ anspruch { musterEu with alterspensionErfuellt := true } = nein ∧
    anspruch { musterEu with frueher := .alterspension } = nein ∧ anspruch { musterEu with stichtag := ⟨2015, 3, 1⟩ } = offen := by
  decide +kernel

/-- § 132 Abs 3: Anspruch eines Pensionsbeziehers nach gewährter Rehabilitation; `massnahmenGewaehrt`: die Person bezieht eine
    Pension und ihr wurden Maßnahmen nach § 157 Abs 1 gewährt; `beitragsmonate`: während des Pensionsanspruchs durch selbständige
    Erwerbstätigkeit erworben; `alsErwerbsunfaehig133Abs4`: gilt als
    erwerbsunfähig nach § 133 Abs 4. Alle vier Voraussetzungen.
    @key p132/abs3/satz1
    @key p132/abs3/z1
    @key p132/abs3/z2
    @key p132/abs3/z3
    @key p132/abs3/z4 -/
def anspruchNachReha (massnahmenGewaehrt : Bool) (zielErreicht alsErwerbsunfaehig133Abs4 : Wertung) (beitragsmonate : Nat)
    (befaehigtDurchRehaUvAsvgOderPvGsvg : Bool) : Wertung :=
  und (ofBool (massnahmenGewaehrt && decide (36 ≤ beitragsmonate) && befaehigtDurchRehaUvAsvgOderPvGsvg))
    (und zielErreicht alsErwerbsunfaehig133Abs4)

theorem gsvg_eu_nach_reha :
    anspruchNachReha true ja ja 36 true = ja ∧ anspruchNachReha true ja ja 35 true = nein ∧
    anspruchNachReha false ja ja 36 true = nein ∧ anspruchNachReha true ja ja 36 false = nein ∧
    anspruchNachReha true offen ja 36 true = offen ∧ anspruchNachReha true ja nein 36 true = nein := by decide

/-- § 132 Abs 5 bis 6: die Pension im Kalendermonat in Hundertstelcent (Grenzen 2025 bis 2027); Erwerbseinkommen (§ 60) über der
    Geringfügigkeitsgrenze (§ 5 Abs 2 ASVG) macht sie zur Anteilspension. `pension`: nach § 139 ohne besonderen
    Steigerungsbetrag. Wie § 254 Abs 6 und 7 ASVG (`ASVG.Invaliditaetspension254.anteilspension`).
    @key p132/abs5
    @key p132/abs6/satz1
    @key p132/abs6/z1
    @key p132/abs6/z2
    @key p132/abs6/z3/satz1
    @key p132/abs6/z3/lita
    @key p132/abs6/z3/litb
    @key p132/abs6/z3/litc
    @key p132/abs6/z3/s1
    @key p132/abs6/z4
    @key p132/abs6/s1 -/
def anteilspension (jahr pension einkommen : Nat) : Option Nat :=
  ASVG.Invaliditaetspension254.anteilspension jahr pension einkommen

/-- § 132 Abs 7: Anlässe der Neufeststellung des Prozentsatzes.
    @key p132/abs7/satz1
    @key p132/abs7/z1
    @key p132/abs7/z2
    @key p132/abs7/z3/satz1 -/
def neufeststellung (a : ASVG.Invaliditaetspension254.Anlass) : Wertung := ASVG.Invaliditaetspension254.neufeststellung a

/-- Die GSVG-Beträge 2027 (BGBl. II Nr. 386/2026: 1 654,39 €, 2 481,69 €, 3 308,79 €) sind die der Anteilspension. -/
theorem gsvg_anteilspension_beispiele :
    anteilspension 2027 400000 (ASVG.Pflichtversicherung.grenze2027) = some 40000000 ∧
    (ASVG.Invaliditaetspension254.grenzen 2027).map (fun g => (g.erste, g.zweite, g.dritte)) = some (165439, 248169, 330879) ∧
    (ASVG.Invaliditaetspension254.grenzen 2026).map (fun g => (g.erste, g.zweite, g.dritte)) = some (159999, 240009, 319999) ∧
    anteilspension 2028 400000 100000 = none ∧ anteilspension 2026 400000 100000 = some 30000000 ∧
    neufeststellung .pensionsanpassung = ja ∧ neufeststellung .anderer = offen := by decide

/-- Grenzen der Fassung und der Merkmale: 1. Jänner 2016, Haltungswechsel, Tag des 60. Geburtstags, Betriebsnotwendigkeit. -/
theorem gsvg_eu_randfaelle :
    rehaAnspruch ⟨2015, 12, 31⟩ ja ja ⟨12, 0, 0, 0⟩ 5 = offen ∧ rehaAnspruch ⟨2016, 1, 1⟩ ja ja ⟨12, 0, 0, 0⟩ 5 = ja ∧
    rehaMassnahme nein ja ja nein ja = nein ∧ rehaMassnahme ja ja ja nein nein = nein ∧
    geringstesProfil false true true true = false ∧ geringstesProfil true false true true = false ∧
    geringstesProfil true true false false = false ∧ geringstesProfil true true true false = true ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with geburtstag := ⟨1966, 3, 1⟩ } = ja ∧
    nachRehabilitation true ja nein ja 36 = nein := by decide +kernel

end AustrianLawLean.GSVG.PvErwerbsunfaehigkeit
