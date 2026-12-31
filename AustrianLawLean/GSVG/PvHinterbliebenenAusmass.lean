import AustrianLawLean.ASVG.HinterbliebeneAbfindung266

/-!
# GSVG: Ausmaß der Witwen- und Waisenpension, Abfindung (§§ 145, 147 und 148a)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. GSVG § 145 (`NOR40178470`),
§ 147 (`NOR12098643`), § 148a (`NOR40114552`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht. Der Schutzbetrag des
§ 145 Abs 6 für 2027 (2 705,67 €) steht in BGBl. II Nr. 386/2026. § 7 APG ändert die §§ 145, 147 und 148a
(`ASVG.Witwenpensionsausmass264.apgOffen`).

Die Berechnung entspricht den §§ 264, 266 und 269 ASVG; abweichend nennt § 145 Abs 1 keine Teilpension (§ 264 Abs 1 Z 6
ASVG). Die Module `ASVG.Witwenpensionsausmass264` und `ASVG.HinterbliebeneAbfindung266` rechnen sie.

Zitate:
* **§ 145 Abs 1 GSVG:** „Das Ausmaß der Witwen(Witwer)pension ergibt sich aus einem Hundertsatz der Pension des (der)
  Versicherten.“
* **§ 145 Abs 2 GSVG:** „Bei einem Anteil von 100% beträgt der Hundertsatz 40.“ „nach unten hin mit Null und nach oben hin mit 60
  begrenzt.“
* **§ 145 Abs 6 GSVG:** „den Betrag von 1 671,20 €“.
* **§ 147 GSVG:** „für jedes einfach verwaiste Kind 40 vH, für jedes doppelt verwaiste Kind 60 vH“.
* **§ 148a Abs 2 GSVG:** „das Sechsfache der Bemessungsgrundlage (§ 122)“, „das Dreifache der Bemessungsgrundlage (§ 122).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (Justiz): `GSVG §145` 9 Treffer, alle gelesen. Zu §§ 147 und 148a nicht abgefragt, VwGH, VfGH und
BVwG nicht abgefragt.

* **OGH RS0128792** (`ECLI:AT:OGH0002:2013:RS0128792`): »Die Höhe der Witwen‑(Witwer‑)Pension beträgt seit dem Stichtag 1. 10.
  2000 zwischen 0 % und 60 % der (fiktiven) Pension des/der Verstorbenen.«
* **OGH RS0127081** (`ECLI:AT:OGH0002:2011:RS0127081`): »Beim Veräußerungsgewinn (§ 24 EStG) handelt es sich um keine Einkünfte
  aus einer Erwerbstätigkeit (§ 60 GSVG), welche bei der Berechnung der Witwenpension zu berücksichtigen wären.«
* **OGH RS0122163** (`ECLI:AT:OGH0002:2007:RS0122163`): »Betreffend das Abstellen auf „Kalenderjahre" ist der Gesetzeswortlaut
  eindeutig.« (die Eingaben sind Einkommen je Kalenderjahr)
* **OGH RS0131334** (`ECLI:AT:OGH0002:2017:RS0131334`): Als Pension nach § 145 Abs 1 Z 3 gilt »der monatlich zustehende
  Pensionsbetrag; anteilige Sonderzahlungen, die der verstorbene Versicherte erhalten hat (§ 105 ASVG, § 73 GSVG), sind nicht
  einzubeziehen.« (Eingabe `pension` ohne Sonderzahlungen)

## Spannungen

**Reine Wortlautfragen**
* § 147 sagt nichts darüber, ob ein nicht festgestellter Vater als verstorben zählt; die Verwaisung ist deshalb Eingabe.

## Annahmen und Lesarten

* Die Pension, die als Bemessung dient, ist Eingabe (`pension` in Cent je Monat, ohne Kinderzuschüsse, besonderen
  Steigerungsbetrag und Sonderzahlungen). Die weiteren Beitragszeiten und die Kürzung der Zurechnungsmonate (§ 145 Abs 1 Z 4
  Satz 1 und 2) sind darin enthalten; der Höchstbetrag nach Satz 3 ist gerechnet.
* Für ab 1955 Geborene ohne Pensionsanspruch ist die Pension nach §§ 5 und 6 APG zu berechnen (§ 7 Z 1 APG).
* Die 40-jährigen Grenzen (Alter bei Rechtskraft, Ehedauer) nach Abs 10 sind vollendete Jahre.

Keine Rechtsauskunft. Siehe README.

## Mutationstest

Geprüft am 31. Dezember 2026 mit tools/mutiere.py. Die verbliebenen überlebenden Mutanten sind gleichwertig:

* `mitAbs5b`, `erhoehungZuerstBei`, `verminderungZuerstBei`: Höchst- und Kleinstwert sind von der Reihenfolge unabhängig.
* `deckelEntfaellt`: Vertauschte Glieder eines Oder.

## Nicht modelliert

* @nicht-modelliert p145/abs1/z4/satz2: Kürzung der Zurechnungsmonate um die weiteren Zeiten; sie steckt in der eingegebenen Pension.
* @nicht-modelliert p145/abs7a/satz3: Pflicht des Trägers zur amtswegigen Wahrnehmung; die Höhe folgt aus den eingegebenen Werten.
* @nicht-modelliert p145/abs10/z3/litb/satz3: Anmerkung des RIS zu den Beträgen des Abs 6; sie stehen in `ASVG.Witwenpensionsausmass264.schutzbetrag`.
* @nicht-modelliert p145/abs10/z3/s1: Fortsetzung der Anmerkung des RIS zu den Beträgen.
-/

-- Modultabelle: §§ 145, 147, 148a GSVG (Hundertsatz 0 bis 60, Waisenpension, Abfindung), OGH RS0128792, RS0127081 | `gsvg_witwenpension_beispiele`, `gsvg_waisen_40_60`, `gsvg_abfindung_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.PvHinterbliebenenAusmass

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Witwenpensionsausmass264 (Stand Basis ApgLage Einkunft)
open AustrianLawLean.ASVG.HinterbliebeneAbfindung266 (Verwaisung Fall Angehoeriger)

/-! ## § 145 Abs 1: welche Pension zählt -/

/-- § 145 Abs 1 Z 1 bis 5 wie § 264 Abs 1 Z 1 bis 5 ASVG; die Teilpension nennt § 145 nicht (`none`). `alterVollendet`: das 65.
    (Frauen: 60.) Lebensjahr beim Tod, nur ohne Pension erheblich.
    @key p145/abs1/satz1
    @key p145/abs1/satz2
    @key p145/abs1/z1
    @key p145/abs1/z2
    @key p145/abs1/z3
    @key p145/abs1/z4/satz1
    @key p145/abs1/z5 -/
def bemessungsPension (tod : Datum) (stand : Stand) (alterVollendet : Bool) : Option Basis :=
  if stand = .teilpensionApg then none else ASVG.Witwenpensionsausmass264.bemessungsPension tod stand alterVollendet

/-- § 145 Abs 1 Z 4 Satz 3: der um die weiteren Zeiten erhöhte Steigerungsbetrag höchstens 80 vH der höchsten
    Bemessungsgrundlage.
    @key p145/abs1/z4/satz3 -/
def steigerungsbetragMitWeiteren (bisher zusaetzlich hoechsteBemessungsgrundlage : Nat) : Nat :=
  ASVG.Witwenpensionsausmass264.steigerungsbetragMitWeiteren bisher zusaetzlich hoechsteBemessungsgrundlage

theorem gsvg_bemessungspension :
    bemessungsPension ⟨2026, 5, 1⟩ .ohnePension false = some .fiktivePension ∧
    bemessungsPension ⟨2026, 5, 1⟩ .ohnePension true = some .fiktiveAlterspension ∧
    bemessungsPension ⟨2026, 5, 1⟩ .teilpensionApg true = none ∧
    steigerungsbetragMitWeiteren 150000 20000 200000 = 160000 := by decide

/-! ## § 145 Abs 2 bis 5b: Hundertsatz und Einkommen -/

/-- § 145 Abs 2: Hundertsatz aus den Berechnungsgrundlagen, `none` ohne Grundlage der verstorbenen Person.
    @key p145/abs2/satz1
    @key p145/abs2/satz2
    @key p145/abs2/satz3
    @key p145/abs2/satz4 -/
def hundertsatz (witwe verstorben : Rat) : Option Rat := ASVG.Witwenpensionsausmass264.hundertsatz witwe verstorben

/-- § 145 Abs 3: Grundlage der Witwe aus den Einkommen der letzten zwei Kalenderjahre.
    @key p145/abs3 -/
def grundlageWitwe (zweiJahre : Nat) : Rat := ASVG.Witwenpensionsausmass264.grundlageWitwe zweiJahre

/-- § 145 Abs 4: Grundlage der verstorbenen Person (zwei oder, günstiger bei Krankheit, Arbeitslosigkeit oder Einschränkung, vier
    Jahre); `none`, wenn der Grund offen ist und er sich auswirkt.
    @key p145/abs4 -/
def grundlageVerstorben (zweiJahre vierJahre : Nat) (grund : Wertung) : Option Rat :=
  ASVG.Witwenpensionsausmass264.grundlageVerstorben zweiJahre vierJahre grund

/-- § 145 Abs 5: Zählt die Einkunft? Wie § 264 Abs 5 ASVG; ein Veräußerungsgewinn zählt nach RS0127081 nicht.
    @key p145/abs5/satz1
    @key p145/abs5/z1
    @key p145/abs5/z2/satz1
    @key p145/abs5/z2/lita
    @key p145/abs5/z2/litb
    @key p145/abs5/z3/satz1
    @key p145/abs5/z3/lita
    @key p145/abs5/z3/litb
    @key p145/abs5/z3/litc
    @key p145/abs5/z3/litd
    @key p145/abs5/z3/lite
    @key p145/abs5/z3/litf
    @key p145/abs5/z3/litg
    @key p145/abs5/z3/lith
    @key p145/abs5/z3/liti
    @key p145/abs5/z3/litj/satz1
    @key p145/abs5/z3/litj/strich1
    @key p145/abs5/z3/litj/strich2
    @key p145/abs5/z3/litk
    @key p145/abs5/z3/litl
    @key p145/abs5/z4
    @key p145/abs5/z5 -/
def zaehltAlsEinkommen (art : Einkunft) (veraeusserungsgewinn : Bool) : Wertung :=
  if veraeusserungsgewinn then nein else ASVG.Witwenpensionsausmass264.zaehltAlsEinkommen art

/-- § 145 Abs 5a: die Beitragsgrundlagen einer seit mindestens einem Jahr bestehenden Selbst- oder Weiterversicherung, wenn sie
    höher sind als das Einkommen der verstorbenen Person.
    @key p145/abs5a -/
def mitAbs5a (einkommen beitragsgrundlagen : Nat) (seitEinemJahr : Bool) : Nat :=
  ASVG.Witwenpensionsausmass264.mitAbs5a einkommen beitragsgrundlagen seitEinemJahr

/-- § 145 Abs 5b: die Beitragsgrundlagen nach § 44 Abs 1 Z 10 ASVG, wenn sie höher sind.
    @key p145/abs5b -/
def mitAbs5b (einkommen beitragsgrundlagen44 : Nat) : Nat := ASVG.Witwenpensionsausmass264.mitAbs5b einkommen beitragsgrundlagen44

theorem gsvg_grundlagen :
    grundlageWitwe 4800000 = 200000 ∧ grundlageVerstorben 4800000 9600000 ja = some 200000 ∧
    grundlageVerstorben 2400000 9600000 ja = some 200000 ∧ grundlageVerstorben 2400000 9600000 nein = some 100000 ∧
    zaehltAlsEinkommen .erwerbseinkommen false = ja ∧ zaehltAlsEinkommen .erwerbseinkommen true = nein ∧
    zaehltAlsEinkommen .kinderzuschuss false = nein ∧ zaehltAlsEinkommen .sonstige false = offen ∧
    mitAbs5a 100 200 true = 200 ∧ mitAbs5a 100 200 false = 100 ∧ mitAbs5b 100 200 = 200 := by decide +kernel

/-! ## § 145 Abs 6 bis 7b: Schutz und Obergrenze -/

/-- § 145 Abs 6 Satz 4 (2026: 2 616,70 €, 2027: 2 705,67 €): der Betrag in Cent, `none` ohne Kundmachung.
    @key p145/abs6/satz4 -/
def schutzbetrag (jahr : Nat) : Option Nat := ASVG.Witwenpensionsausmass264.schutzbetrag jahr

/-- § 145 Abs 6 und 6a: Hundertsatz nach Erhöhung bis zum Schutzbetrag (höchstens 60) und Verminderung bis zur Obergrenze (das
    60fache der Höchstbeitragsgrundlage nach § 45 ASVG für 2012, nicht unter 0).
    @key p145/abs6/satz1
    @key p145/abs6/satz2
    @key p145/abs6/satz3
    @key p145/abs6a/satz1
    @key p145/abs6a/z1
    @key p145/abs6a/z2
    @key p145/abs6a/s1/satz1
    @key p145/abs6a/s1/satz2 -/
def satzNachAbs6 (pension eigenes betrag obergrenze satz : Rat) : Rat :=
  ASVG.Witwenpensionsausmass264.satzNachAbs6 pension eigenes betrag obergrenze satz

/-- § 145 Abs 1 bis 6a: Witwenpension je Monat (Cent): Hundertsatz der Pension, 60 vH des besonderen Steigerungsbetrages dazu.
    `geburt`: der verstorbenen Person. `none` vor 2020, ohne belegten Schutzbetrag, ohne Grundlage oder bei Abwandlung durch § 7
    APG.
    @key p145/abs1/s1/satz1
    @key p145/abs1/s1/satz2 -/
def witwenpension (tod geburt : Datum) (lage : ApgLage) (jahr : Nat) (pension besonderer eigenes obergrenze : Rat)
    (grundlageW grundlageV : Rat) : Option Rat :=
  ASVG.Witwenpensionsausmass264.witwenpension tod geburt lage jahr pension besonderer eigenes obergrenze grundlageW grundlageV

theorem gsvg_witwenpension_beispiele :
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 0 300000 846000 300000 300000 = some 80000 ∧
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 1000 300000 846000 300000 300000 = some 80600 ∧
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 0 0 846000 0 300000 = some 120000 ∧
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 0 160000 846000 160000 200000 = some 110567 ∧
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2028 200000 0 0 846000 0 300000 = none ∧
    hundertsatz 2000 2000 = some 40 ∧ hundertsatz 0 2000 = some 60 ∧ hundertsatz 6000 2000 = some 0 ∧ hundertsatz 1 0 = none ∧
    schutzbetrag 2027 = some 270567 ∧ satzNachAbs6 200000 181700 261670 846000 40 = 40 := by decide +kernel

/-- § 145 Abs 7 Satz 2, 4 bis 7: Zeitraum der Erhöhung: ab dem Ersten des Monats, in dem die Voraussetzungen erfüllt sind, bis
    zum Ende des Wegfallmonats, längstens bis vor die nächste Anpassung.
    @key p145/abs7/satz2
    @key p145/abs7/satz4
    @key p145/abs7/satz5
    @key p145/abs7/satz6
    @key p145/abs7/satz7 -/
def erhoehungsZeitraum (erfuellt weggefallen : Datum) (anpassungImJahr : Nat) : Datum × Datum :=
  let ende := ASVG.Witwenpensionsausmass264.endeMit weggefallen
  let laengstens := ASVG.Witwenpensionsausmass264.laengstensBis anpassungImJahr
  (ASVG.Witwenpensionsausmass264.beginn erfuellt, if ende.lt laengstens then ende else laengstens)

/-- § 145 Abs 7a Satz 1 und 4: Zeitraum der Verminderung.
    @key p145/abs7a/satz1
    @key p145/abs7a/satz4 -/
def verminderungsZeitraum (erfuellt weggefallen : Datum) : Datum × Datum :=
  (ASVG.Witwenpensionsausmass264.beginn erfuellt, ASVG.Witwenpensionsausmass264.endeMit weggefallen)

/-- § 145 Abs 7 Satz 1 und 3 und Abs 7a Satz 2: erste Feststellung auf den Pensionsantrag, spätere Erhöhung auf besonderen
    Antrag.
    @key p145/abs7/satz1
    @key p145/abs7/satz3
    @key p145/abs7a/satz2 -/
def antragsart (spaeter : Bool) : ASVG.Witwenpensionsausmass264.Antragsart :=
  ASVG.Witwenpensionsausmass264.antragFuerFeststellung spaeter

/-- § 145 Abs 7b Satz 1: Neben einem Versorgungsgenuss gebührt die Erhöhung zuerst zur höheren Leistung.
    @key p145/abs7b/satz1 -/
def erhoehungZuerstBei (witwenpension versorgungsgenuss : Nat) : Nat :=
  ASVG.Witwenpensionsausmass264.erhoehungZuerstBei witwenpension versorgungsgenuss

/-- § 145 Abs 7b Satz 2: Bei mehreren Witwenpensionen wird zuerst bei der niedrigeren vermindert.
    @key p145/abs7b/satz2 -/
def verminderungZuerstBei (a b : Nat) : Nat := ASVG.Witwenpensionsausmass264.verminderungZuerstBei a b

theorem gsvg_zeitraeume :
    erhoehungsZeitraum ⟨2026, 3, 17⟩ ⟨2026, 5, 2⟩ 2027 = (⟨2026, 3, 1⟩, ⟨2026, 5, 31⟩) ∧
    erhoehungsZeitraum ⟨2026, 3, 17⟩ ⟨2027, 5, 2⟩ 2027 = (⟨2026, 3, 1⟩, ⟨2026, 12, 31⟩) ∧
    verminderungsZeitraum ⟨2026, 3, 17⟩ ⟨2027, 5, 2⟩ = (⟨2026, 3, 1⟩, ⟨2027, 5, 31⟩) ∧
    antragsart false = .pensionsantrag ∧ antragsart true = .besondererAntrag ∧ erhoehungZuerstBei 1000 2000 = 2000 ∧
    verminderungZuerstBei 3000 2000 = 2000 := by decide

/-! ## § 145 Abs 8 bis 10: Deckel für Geschiedene -/

/-- § 145 Abs 8 und 9: höchstens der Unterhalt, vermindert um die Witwenrente nach § 215 Abs 3 ASVG. Lit a bis c: aufgewerteter
    Anspruch, lit d: durchschnittlich geleisteter Unterhalt; eine Erhöhung im letzten Jahr bleibt außer Betracht.
    @key p145/abs8/satz1
    @key p145/abs8/satz2
    @key p145/abs9/satz1
    @key p145/abs9/satz2 -/
def geschiedenenPension (pension unterhalt witwenrente : Nat) (deckelWeg : Bool) : Nat :=
  ASVG.Witwenpensionsausmass264.geschiedenenPension pension unterhalt witwenrente deckelWeg

/-- § 145 Abs 10: Der Deckel entfällt.
    @key p145/abs10/satz1
    @key p145/abs10/z1
    @key p145/abs10/z2
    @key p145/abs10/z3/satz1
    @key p145/abs10/z3/satz2
    @key p145/abs10/z3/lita
    @key p145/abs10/z3/litb/satz1
    @key p145/abs10/z3/litb/satz2 -/
def deckelEntfaellt (ausspruch61 : Bool) (ehejahre : Nat) (vierzigBeiRechtskraft erwerbsunfaehigSeitRechtskraft waisenKind
    hausgemeinschaft nachgeboren : Bool) : Bool :=
  ASVG.Witwenpensionsausmass264.deckelEntfaellt ausspruch61 ehejahre vierzigBeiRechtskraft erwerbsunfaehigSeitRechtskraft
    waisenKind hausgemeinschaft nachgeboren

theorem gsvg_geschiedene_deckel :
    geschiedenenPension 100000 60000 5000 false = 55000 ∧ geschiedenenPension 100000 60000 0 true = 100000 ∧
    deckelEntfaellt true 15 true false false false false = true ∧ deckelEntfaellt true 14 true false false false false = false := by
  decide

/-! ## § 147: Waisenpension -/

/-- § 147: 40 vH (einfach) oder 60 vH (doppelt verwaist) der mit 60 bemessenen Witwenpension; `geburt`: der verstorbenen Person;
    `none` bei Abwandlung durch § 7 APG.
    @key p147/t1 -/
def waisenpension (geburt : Datum) (lage : ApgLage) (pension besonderer : Rat) (v : Verwaisung) : Option Rat :=
  ASVG.HinterbliebeneAbfindung266.waisenpension geburt lage pension besonderer v

theorem gsvg_waisen_40_60 :
    waisenpension ⟨1960, 1, 1⟩ .ohneBesonderheit 200000 0 .einfach = some 48000 ∧
    waisenpension ⟨1960, 1, 1⟩ .ohneBesonderheit 200000 0 .doppelt = some 72000 ∧
    waisenpension ⟨1960, 1, 1⟩ .ohneBesonderheit 200000 10000 .einfach = some 50400 ∧
    waisenpension ⟨1960, 1, 1⟩ .weitereMonateNachInvaliditaetspension 200000 0 .einfach = none := by decide +kernel

/-! ## § 148a: Abfindung -/

/-- § 148a Abs 1 Z 1 und 2: Welcher Fall? `unterjaehrigUebernommen`: ein Vertragsstaat übernimmt die österreichischen Zeiten
    (Analogie zur Rechtsprechung zum ASVG, siehe `ASVG.HinterbliebeneAbfindung266`).
    @key p148a/abs1/satz1
    @key p148a/abs1/z1
    @key p148a/abs1/z2/satz1 -/
def abfindungFall (nurWartezeitFehlt wartezeitErfuellt anspruchsberechtigteVorhanden : Bool) (beitragsmonate : Nat)
    (unterjaehrigUebernommen : Bool) : Option Fall :=
  ASVG.HinterbliebeneAbfindung266.fall nurWartezeitFehlt wartezeitErfuellt anspruchsberechtigteVorhanden beitragsmonate
    unterjaehrigUebernommen

/-- § 148a Abs 1 Z 2 Satz 2: ständige Hausgemeinschaft (unschädliche Unterbrechung), unversorgt, überwiegend erhalten.
    @key p148a/abs1/z2/satz2 -/
def erfuelltZ2 (hausgemeinschaft unterbrechungUnschaedlich unversorgt ueberwiegendErhalten : Bool) : Bool :=
  ASVG.HinterbliebeneAbfindung266.erfuelltZ2 hausgemeinschaft unterbrechungUnschaedlich unversorgt ueberwiegendErhalten

/-- § 148a Abs 1 Z 2 Satz 1 und 3: Reihenfolge Kinder, Mutter, Vater, Geschwister; Kinder und Geschwister teilen zu gleichen
    Teilen (`ASVG.HinterbliebeneAbfindung266.anteil`).
    @key p148a/abs1/z2/satz3 -/
def reihenfolge (kinder mutter vater geschwister : Bool) : Option Angehoeriger :=
  ASVG.HinterbliebeneAbfindung266.reihenfolge kinder mutter vater geschwister

/-- § 148a Abs 2: das Sechsfache der Bemessungsgrundlage (unter sechs Versicherungsmonaten die Summe der Beitragsgrundlagen)
    oder das Dreifache; für ab 1955 Geborene nach § 7 Z 4 APG sechs oder drei Vierzehntel der Unfallbemessungsgrundlage.
    @key p148a/abs2/satz1
    @key p148a/abs2/satz2 -/
def abfindungHoehe (geburt : Datum) (f : Fall) (bemessungsgrundlage unfallGrundlage versicherungsmonate summeGrundlagen : Nat) : Rat :=
  ASVG.HinterbliebeneAbfindung266.abfindungHoehe geburt f bemessungsgrundlage unfallGrundlage versicherungsmonate summeGrundlagen

/-- § 148a Abs 3: kein Anspruch der Witwe, wenn eine frühere Witwenpension nach § 146 Abs 2 wieder auflebt.
    @key p148a/abs3 -/
def ehegatteBerechtigt (f : Option Fall) (fruehererAnspruchLebtWiederAuf : Bool) : Bool :=
  ASVG.HinterbliebeneAbfindung266.ehegatteBerechtigt f fruehererAnspruchLebtWiederAuf

theorem gsvg_abfindung_beispiele :
    abfindungFall true false true 1 false = some .ohneWartezeit ∧ abfindungFall true false true 0 false = none ∧
    abfindungFall true true false 5 false = some .ohneHinterbliebene ∧ abfindungFall true false true 1 true = none ∧
    abfindungHoehe ⟨1954, 1, 1⟩ .ohneWartezeit 200000 2800000 6 999 = 1200000 ∧
    abfindungHoehe ⟨1954, 1, 1⟩ .ohneWartezeit 200000 2800000 5 999 = 999 ∧
    abfindungHoehe ⟨1954, 1, 1⟩ .ohneHinterbliebene 200000 2800000 5 999 = 600000 ∧
    abfindungHoehe ⟨1960, 1, 1⟩ .ohneWartezeit 200000 1400000 6 999 = 600000 ∧ erfuelltZ2 false true true true = true ∧
    erfuelltZ2 true false false true = false ∧ reihenfolge false true true true = some .mutter ∧
    ehegatteBerechtigt (some .ohneWartezeit) false = true ∧ ehegatteBerechtigt (some .ohneWartezeit) true = false ∧
    ehegatteBerechtigt (some .ohneHinterbliebene) false = false := by decide +kernel

/-- § 145 Abs 10, § 148a Abs 1: jedes Merkmal für sich. -/
theorem gsvg_deckel_und_hinterbliebene :
    deckelEntfaellt true 15 false true false false false = true ∧ deckelEntfaellt true 15 false false true true false = true ∧
    deckelEntfaellt true 15 false false true false true = true ∧ deckelEntfaellt true 15 false false true false false = false ∧
    deckelEntfaellt true 15 false false false true true = false ∧ deckelEntfaellt false 15 true false false false false = false ∧
    erfuelltZ2 true false true true = true ∧ erfuelltZ2 false false true true = false ∧
    reihenfolge false false true true = some .vater ∧ reihenfolge false false false true = some .geschwister ∧
    reihenfolge false false false false = none := by decide

end AustrianLawLean.GSVG.PvHinterbliebenenAusmass
