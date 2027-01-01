import AustrianLawLean.GSVG.PvHinterbliebenenAusmass

/-!
# BSVG: Hinterbliebenenpensionen: Höhe und Abfindung (§§ 136, 138, 139a)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 136 (`NOR40154189`), § 138 (`NOR40006188`), § 139a (`NOR40114623`). BGBl. I Nr. 146/2026 ändert keinen dieser
Paragraphen. Beträge 2027 aus BGBl. II Nr. 386/2026 (§ 136 Abs 6: 2 705,67 €).

Ergänzend gelesen: § 419 Abs 3 und 4 BSVG (§ 134 außer Kraft seit 1. Jänner 2027, für Erwerbstätigkeit davor weiter
anzuwenden), § 7 APG.

**Personenkreis:** Hinterbliebene nach Versicherten, für die das BSVG zuständig ist; Bemessung für Todesfälle ab 2020,
Betrag des Abs 6 für die Jahre, die `ASVG.Witwenpensionsausmass264.schutzbetrag` kennt. Hatte die verstorbene Person noch
keine Pension und ist ab 1955 geboren, ändert § 7 APG die Berechnung (Pensionskonto, Abfindung mit Vierzehnteln).

**Verhältnis zum GSVG:** §§ 136, 138 und 139a entsprechen den §§ 145, 147 und 148a GSVG und werden mit
`GSVG.PvHinterbliebenenAusmass` gerechnet. Abweichung: Ein Abs 5b (Beitragsgrundlagen nach § 44 Abs 1 Z 10 ASVG) fehlt
im BSVG.

Zitate:
* **§ 136 Abs 2 BSVG:** „Bei einem Anteil von 100% beträgt der Hundertsatz 40.“
* **§ 138 BSVG:** „für jedes einfach verwaiste Kind 40 vH, für jedes doppelt verwaiste Kind 60 vH“.
* **§ 139a Abs 2 BSVG:** „das Sechsfache der Bemessungsgrundlage (§ 113)“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. 1. 2027 (Justiz): `BSVG §136`, `§138`, `§139a` 0 Treffer. Daraus folgt nur, dass unter diesen Normzitaten nichts
verzeichnet ist; zu den gleichlautenden §§ 145, 147, 148a GSVG und 264, 266, 269 ASVG gibt es Rechtsprechung, die hier über
die verwendeten Module einfließt. VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

### § 136 Abs 1 Z 5: Verweis auf § 134, der außer Kraft ist

**Art:** Novelle.
**Wortlaut:** „die unter Anwendung des § 134 zum Zeitpunkt des Todes zu ermittelnde Pension“.
**Rechtsprechung:** nicht abgefragt. § 134 ist mit Ablauf des 31. Dezember 2026 außer Kraft getreten (§ 419 Abs 3), nach
Abs 4 für Erwerbstätigkeit vor 2027 aber weiter anzuwenden. Wie Zeiten nach 2026 zählen, sagt der Wortlaut nicht.
**Modell:** `bemessungsPension` nennt weiter diese Pension; ihre Höhe bei Zeiten ab 2027 rechnet das Modell nicht.

## Befunde

* Die Waisenpension beträgt 40 % (einfach) oder 60 % (doppelt verwaist) der mit 60 % bemessenen Witwenpension
  (`bsvg_waisen_40_60`).

## Annahmen

(1) Beträge in Cent. (2) Die Grundlagen der Abs 3 und 4 sind Summen der Einkommen des Zeitraums.

## Mutationsprüfung

Die Überlebenden vertauschen die Argumente von Maximum und Minimum (erhoehungZuerstBei, verminderungZuerstBei) oder zwei Glieder einer Oder-Verknüpfung (deckelEntfaellt): gleichwertig.

## Nicht modelliert

* @nicht-modelliert p136/abs1/z4/satz1: Welche Erwerbsunfähigkeitspension und um welchen Steigerungsbetrag erhöht, ist in der
  Eingabe pension enthalten.
* @nicht-modelliert p136/abs1/z4/satz2: Die Verminderung der Zurechnungsmonate ist in der Eingabe pension enthalten.
* @nicht-modelliert p136/abs7a/satz3: Amtswegige Wahrnehmung, Verfahren.
* @nicht-modelliert p136/abs10/z3/litb/satz3: RIS-Anmerkung mit Beträgen früherer Jahre, kein Normtext.
* @nicht-modelliert p136/abs10/z3/s1: Fortsetzung dieser Anmerkung, kein Normtext.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 136, 138, 139a BSVG | `bsvg_waisen_40_60`, `bsvg_witwenpension_beispiele`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.PvHinterbliebenenAusmass

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Witwenpensionsausmass264 (Stand Basis ApgLage Einkunft)
open AustrianLawLean.ASVG.HinterbliebeneAbfindung266 (Verwaisung Fall Angehoeriger)

/-- § 136 Abs 1 Z 1 bis 5: welche Pension ist die Bemessungspension? `alterVollendet`: das 65. (Frauen: 60.) Lebensjahr beim
    Tod, nur ohne Pension erheblich. Eine Teilpension nennt § 136 nicht (`none`).
    @key p136/abs1/satz1
    @key p136/abs1/satz2
    @key p136/abs1/z1
    @key p136/abs1/z2
    @key p136/abs1/z3
    @key p136/abs1/z5 -/
def bemessungsPension (tod : Datum) (stand : Stand) (alterVollendet : Bool) : Option Basis :=
  GSVG.PvHinterbliebenenAusmass.bemessungsPension tod stand alterVollendet

/-- § 136 Abs 1 Z 4 Satz 3: der um die weiteren Zeiten erhöhte Steigerungsbetrag höchstens 80 vH der höchsten
    Bemessungsgrundlage.
    @key p136/abs1/z4/satz3 -/
def steigerungsbetragMitWeiteren (bisher zusaetzlich hoechsteBemessungsgrundlage : Nat) : Nat :=
  GSVG.PvHinterbliebenenAusmass.steigerungsbetragMitWeiteren bisher zusaetzlich hoechsteBemessungsgrundlage

/-- § 136 Abs 2: Hundertsatz aus den Berechnungsgrundlagen (40 bei gleichem Einkommen, je Prozentpunkt 0,3, zwischen 0 und 60),
    `none` ohne Grundlage der verstorbenen Person.
    @key p136/abs2/satz1
    @key p136/abs2/satz2
    @key p136/abs2/satz3
    @key p136/abs2/satz4 -/
def hundertsatz (witwe verstorben : Rat) : Option Rat := GSVG.PvHinterbliebenenAusmass.hundertsatz witwe verstorben

/-- § 136 Abs 3: Grundlage der Witwe aus den Einkommen der letzten zwei Kalenderjahre (geteilt durch 24).
    @key p136/abs3 -/
def grundlageWitwe (zweiJahre : Nat) : Rat := GSVG.PvHinterbliebenenAusmass.grundlageWitwe zweiJahre

/-- § 136 Abs 4: Grundlage der verstorbenen Person (zwei, oder günstiger bei Krankheit, Arbeitslosigkeit oder Einschränkung
    vier Jahre); `none`, wenn der Grund offen ist und er sich auswirkt.
    @key p136/abs4 -/
def grundlageVerstorben (zweiJahre vierJahre : Nat) (grund : Wertung) : Option Rat :=
  GSVG.PvHinterbliebenenAusmass.grundlageVerstorben zweiJahre vierJahre grund

/-- § 136 Abs 5: Zählt die Einkunft?
    @key p136/abs5/satz1
    @key p136/abs5/z1
    @key p136/abs5/z2/satz1
    @key p136/abs5/z2/lita
    @key p136/abs5/z2/litb
    @key p136/abs5/z3/satz1
    @key p136/abs5/z3/lita
    @key p136/abs5/z3/litb
    @key p136/abs5/z3/litc
    @key p136/abs5/z3/litd
    @key p136/abs5/z3/lite
    @key p136/abs5/z3/litf
    @key p136/abs5/z3/litg
    @key p136/abs5/z3/lith
    @key p136/abs5/z3/liti
    @key p136/abs5/z3/litj/satz1
    @key p136/abs5/z3/litj/strich1
    @key p136/abs5/z3/litj/strich2
    @key p136/abs5/z3/litk
    @key p136/abs5/z3/litl
    @key p136/abs5/z4
    @key p136/abs5/z5 -/
def zaehltAlsEinkommen (art : Einkunft) (veraeusserungsgewinn : Bool) : Wertung :=
  GSVG.PvHinterbliebenenAusmass.zaehltAlsEinkommen art veraeusserungsgewinn

/-- § 136 Abs 5a: die Beitragsgrundlagen einer seit mindestens einem Jahr bestehenden Selbst- oder Weiterversicherung, wenn sie
    höher sind als das Einkommen der verstorbenen Person.
    @key p136/abs5a -/
def mitAbs5a (einkommen beitragsgrundlagen : Nat) (seitEinemJahr : Bool) : Nat :=
  GSVG.PvHinterbliebenenAusmass.mitAbs5a einkommen beitragsgrundlagen seitEinemJahr

/-- § 136 Abs 6 Satz 4: der Schutzbetrag in Cent (2026: 2 616,70 €, 2027: 2 705,67 €), `none` ohne Kundmachung.
    @key p136/abs6/satz4 -/
def schutzbetrag (jahr : Nat) : Option Nat := GSVG.PvHinterbliebenenAusmass.schutzbetrag jahr

/-- § 136 Abs 6 und 6a: Hundertsatz nach Erhöhung bis zum Schutzbetrag (höchstens 60) und Verminderung bis zur Obergrenze (das
    60fache der Höchstbeitragsgrundlage nach § 45 ASVG für 2012, nicht unter 0).
    @key p136/abs6/satz1
    @key p136/abs6/satz2
    @key p136/abs6/satz3
    @key p136/abs6a/satz1
    @key p136/abs6a/z1
    @key p136/abs6a/z2
    @key p136/abs6a/s1/satz1
    @key p136/abs6a/s1/satz2 -/
def satzNachAbs6 (pension eigenes betrag obergrenze satz : Rat) : Rat :=
  GSVG.PvHinterbliebenenAusmass.satzNachAbs6 pension eigenes betrag obergrenze satz

/-- § 136 Abs 1 bis 6a: Witwenpension je Monat (Cent): Hundertsatz der Pension, dazu 60 vH des besonderen
    Steigerungsbetrages. `geburt`: der verstorbenen Person. `none` vor 2020, ohne belegten Schutzbetrag, ohne Grundlage oder bei
    Abwandlung durch § 7 APG.
    @key p136/abs1/s1/satz1
    @key p136/abs1/s1/satz2 -/
def witwenpension (tod geburt : Datum) (lage : ApgLage) (jahr : Nat) (pension besonderer eigenes obergrenze : Rat)
    (grundlageW grundlageV : Rat) : Option Rat :=
  GSVG.PvHinterbliebenenAusmass.witwenpension tod geburt lage jahr pension besonderer eigenes obergrenze grundlageW grundlageV

/-- § 136 Abs 7: Zeitraum der Erhöhung: ab dem Ersten des Monats, in dem die Voraussetzungen erfüllt sind, bis zum Ende des
    Wegfallmonats, längstens bis vor die nächste Anpassung.
    @key p136/abs7/satz2
    @key p136/abs7/satz4
    @key p136/abs7/satz5
    @key p136/abs7/satz6
    @key p136/abs7/satz7 -/
def erhoehungsZeitraum (erfuellt weggefallen : Datum) (anpassungImJahr : Nat) : Datum × Datum :=
  GSVG.PvHinterbliebenenAusmass.erhoehungsZeitraum erfuellt weggefallen anpassungImJahr

/-- § 136 Abs 7a Satz 1 und 4: Zeitraum der Verminderung.
    @key p136/abs7a/satz1
    @key p136/abs7a/satz4 -/
def verminderungsZeitraum (erfuellt weggefallen : Datum) : Datum × Datum :=
  GSVG.PvHinterbliebenenAusmass.verminderungsZeitraum erfuellt weggefallen

/-- § 136 Abs 7 Satz 1 und 3 und Abs 7a Satz 2: erste Feststellung auf den Pensionsantrag, spätere Erhöhung auf besonderen
    Antrag.
    @key p136/abs7/satz1
    @key p136/abs7/satz3
    @key p136/abs7a/satz2 -/
def antragsart (spaeter : Bool) : ASVG.Witwenpensionsausmass264.Antragsart :=
  GSVG.PvHinterbliebenenAusmass.antragsart spaeter

/-- § 136 Abs 7b Satz 1: Neben einem Versorgungsgenuss gebührt die Erhöhung zuerst zur höheren Leistung.
    @key p136/abs7b/satz1 -/
def erhoehungZuerstBei (witwenpension versorgungsgenuss : Nat) : Nat :=
  GSVG.PvHinterbliebenenAusmass.erhoehungZuerstBei witwenpension versorgungsgenuss

/-- § 136 Abs 7b Satz 2: Bei mehreren Witwenpensionen wird zuerst bei der niedrigeren vermindert.
    @key p136/abs7b/satz2 -/
def verminderungZuerstBei (a b : Nat) : Nat := GSVG.PvHinterbliebenenAusmass.verminderungZuerstBei a b

/-- § 136 Abs 8 und 9: höchstens der Unterhalt, vermindert um die Witwenrente nach § 215 Abs 3 ASVG.
    @key p136/abs8/satz1
    @key p136/abs8/satz2
    @key p136/abs9/satz1
    @key p136/abs9/satz2 -/
def geschiedenenPension (pension unterhalt witwenrente : Nat) (deckelWeg : Bool) : Nat :=
  GSVG.PvHinterbliebenenAusmass.geschiedenenPension pension unterhalt witwenrente deckelWeg

/-- § 136 Abs 10: Der Deckel entfällt.
    @key p136/abs10/satz1
    @key p136/abs10/z1
    @key p136/abs10/z2
    @key p136/abs10/z3/satz1
    @key p136/abs10/z3/satz2
    @key p136/abs10/z3/lita
    @key p136/abs10/z3/litb/satz1
    @key p136/abs10/z3/litb/satz2 -/
def deckelEntfaellt (ausspruch61 : Bool) (ehejahre : Nat) (vierzigBeiRechtskraft erwerbsunfaehigSeitRechtskraft waisenKind
    hausgemeinschaft nachgeboren : Bool) : Bool :=
  GSVG.PvHinterbliebenenAusmass.deckelEntfaellt ausspruch61 ehejahre vierzigBeiRechtskraft erwerbsunfaehigSeitRechtskraft
    waisenKind hausgemeinschaft nachgeboren

/-- § 138: 40 vH (einfach) oder 60 vH (doppelt verwaist) der mit 60 bemessenen Witwenpension; `geburt`: der verstorbenen Person;
    `none` bei Abwandlung durch § 7 APG.
    @key p138/t1 -/
def waisenpension (geburt : Datum) (lage : ApgLage) (pension besonderer : Rat) (v : Verwaisung) : Option Rat :=
  GSVG.PvHinterbliebenenAusmass.waisenpension geburt lage pension besonderer v

/-- § 139a Abs 1: Abfindung, wenn die Hinterbliebenenpension nur an der Wartezeit scheitert (mindestens ein Beitragsmonat)
    oder keine Anspruchsberechtigten da sind. `unterjaehrigUebernommen`: ein Vertragsstaat übernimmt die österreichischen Zeiten
    (Rechtsprechung zum ASVG, siehe `ASVG.HinterbliebeneAbfindung266`; `none`).
    @key p139a/abs1/satz1
    @key p139a/abs1/z1
    @key p139a/abs1/z2/satz1 -/
def abfindungFall (nurWartezeitFehlt wartezeitErfuellt anspruchsberechtigteVorhanden : Bool) (beitragsmonate : Nat)
    (unterjaehrigUebernommen : Bool) : Option Fall :=
  GSVG.PvHinterbliebenenAusmass.abfindungFall nurWartezeitFehlt wartezeitErfuellt anspruchsberechtigteVorhanden beitragsmonate
    unterjaehrigUebernommen

/-- § 139a Abs 1 Z 2 Satz 2: ständige Hausgemeinschaft (unschädliche Unterbrechung), unversorgt, überwiegend erhalten.
    @key p139a/abs1/z2/satz2 -/
def erfuelltZ2 (hausgemeinschaft unterbrechungUnschaedlich unversorgt ueberwiegendErhalten : Bool) : Bool :=
  GSVG.PvHinterbliebenenAusmass.erfuelltZ2 hausgemeinschaft unterbrechungUnschaedlich unversorgt ueberwiegendErhalten

/-- § 139a Abs 1 Z 2 Satz 1 und 3: Reihenfolge Kinder, Mutter, Vater, Geschwister; Kinder und Geschwister teilen zu gleichen
    Teilen.
    @key p139a/abs1/z2/satz3 -/
def reihenfolge (kinder mutter vater geschwister : Bool) : Option Angehoeriger :=
  GSVG.PvHinterbliebenenAusmass.reihenfolge kinder mutter vater geschwister

/-- § 139a Abs 2: das Sechsfache der Bemessungsgrundlage (unter sechs Versicherungsmonaten die Summe der Beitragsgrundlagen)
    oder das Dreifache; für ab 1955 Geborene nach § 7 Z 4 APG sechs oder drei Vierzehntel der Unfallbemessungsgrundlage.
    @key p139a/abs2/satz1
    @key p139a/abs2/satz2 -/
def abfindungHoehe (geburt : Datum) (f : Fall) (bemessungsgrundlage unfallGrundlage versicherungsmonate summeGrundlagen : Nat) : Rat :=
  GSVG.PvHinterbliebenenAusmass.abfindungHoehe geburt f bemessungsgrundlage unfallGrundlage versicherungsmonate summeGrundlagen

/-- § 139a Abs 3: kein Anspruch der Witwe, wenn eine frühere Witwenpension nach § 137 Abs 2 wieder auflebt.
    @key p139a/abs3 -/
def ehegatteBerechtigt (f : Option Fall) (fruehererAnspruchLebtWiederAuf : Bool) : Bool :=
  GSVG.PvHinterbliebenenAusmass.ehegatteBerechtigt f fruehererAnspruchLebtWiederAuf

theorem bsvg_bemessungspension :
    bemessungsPension ⟨2027, 5, 1⟩ .ohnePension false = some .fiktivePension ∧
    bemessungsPension ⟨2027, 5, 1⟩ .ohnePension true = some .fiktiveAlterspension ∧
    bemessungsPension ⟨2027, 5, 1⟩ .teilpensionApg true = none ∧
    steigerungsbetragMitWeiteren 150000 20000 200000 = 160000 ∧
    grundlageWitwe 4800000 = 200000 ∧ grundlageVerstorben 2400000 9600000 ja = some 200000 ∧
    grundlageVerstorben 2400000 9600000 nein = some 100000 ∧
    zaehltAlsEinkommen .erwerbseinkommen false = ja ∧ zaehltAlsEinkommen .erwerbseinkommen true = nein ∧
    zaehltAlsEinkommen .kinderzuschuss false = nein ∧ mitAbs5a 100 200 true = 200 ∧ mitAbs5a 100 200 false = 100 := by
  decide +kernel

theorem bsvg_witwenpension_beispiele :
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 0 300000 846000 300000 300000 = some 80000 ∧
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 1000 300000 846000 300000 300000 = some 80600 ∧
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 0 0 846000 0 300000 = some 120000 ∧
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2027 200000 0 160000 846000 160000 200000 = some 110567 ∧
    witwenpension ⟨2027, 3, 1⟩ ⟨1960, 1, 1⟩ .ohneBesonderheit 2028 200000 0 0 846000 0 300000 = none ∧
    hundertsatz 2000 2000 = some 40 ∧ hundertsatz 0 2000 = some 60 ∧ hundertsatz 6000 2000 = some 0 ∧ hundertsatz 1 0 = none ∧
    schutzbetrag 2027 = some 270567 ∧ schutzbetrag 2026 = some 261670 ∧
    satzNachAbs6 200000 181700 261670 846000 40 = 40 := by decide +kernel

theorem bsvg_zeitraeume_und_geschiedene :
    erhoehungsZeitraum ⟨2026, 3, 17⟩ ⟨2026, 5, 2⟩ 2027 = (⟨2026, 3, 1⟩, ⟨2026, 5, 31⟩) ∧
    erhoehungsZeitraum ⟨2026, 3, 17⟩ ⟨2027, 5, 2⟩ 2027 = (⟨2026, 3, 1⟩, ⟨2026, 12, 31⟩) ∧
    verminderungsZeitraum ⟨2026, 3, 17⟩ ⟨2027, 5, 2⟩ = (⟨2026, 3, 1⟩, ⟨2027, 5, 31⟩) ∧
    antragsart false = .pensionsantrag ∧ antragsart true = .besondererAntrag ∧ erhoehungZuerstBei 1000 2000 = 2000 ∧
    verminderungZuerstBei 3000 2000 = 2000 ∧
    geschiedenenPension 100000 60000 5000 false = 55000 ∧ geschiedenenPension 100000 60000 0 true = 100000 ∧
    deckelEntfaellt true 15 true false false false false = true ∧ deckelEntfaellt true 14 true false false false false = false ∧
    deckelEntfaellt true 15 false true false false false = true ∧ deckelEntfaellt true 15 false false true true false = true ∧
    deckelEntfaellt true 15 false false true false true = true ∧ deckelEntfaellt true 15 false false true false false = false ∧
    deckelEntfaellt true 15 false false false true true = false ∧ deckelEntfaellt false 15 true false false false false = false := by
  decide

theorem bsvg_waisen_40_60 :
    waisenpension ⟨1954, 1, 1⟩ .ohneBesonderheit 200000 0 .einfach = some 48000 ∧
    waisenpension ⟨1960, 1, 1⟩ .ohneBesonderheit 200000 0 .doppelt = some 72000 ∧
    waisenpension ⟨1960, 1, 1⟩ .ohneBesonderheit 200000 10000 .einfach = some 50400 ∧
    waisenpension ⟨1960, 1, 1⟩ .weitereMonateNachInvaliditaetspension 200000 0 .einfach = none := by decide +kernel

theorem bsvg_abfindung_beispiele :
    abfindungFall true false true 1 false = some .ohneWartezeit ∧ abfindungFall true false true 0 false = none ∧
    abfindungFall true true false 5 false = some .ohneHinterbliebene ∧ abfindungFall true false true 1 true = none ∧
    abfindungHoehe ⟨1954, 1, 1⟩ .ohneWartezeit 200000 2800000 6 999 = 1200000 ∧
    abfindungHoehe ⟨1954, 1, 1⟩ .ohneWartezeit 200000 2800000 5 999 = 999 ∧
    abfindungHoehe ⟨1954, 1, 1⟩ .ohneHinterbliebene 200000 2800000 5 999 = 600000 ∧
    abfindungHoehe ⟨1960, 1, 1⟩ .ohneWartezeit 200000 1400000 6 999 = 600000 ∧ erfuelltZ2 false true true true = true ∧
    erfuelltZ2 true false false true = false ∧ erfuelltZ2 true false true true = true ∧ erfuelltZ2 false false true true = false ∧
    reihenfolge false true true true = some .mutter ∧ reihenfolge false false true true = some .vater ∧
    reihenfolge false false false true = some .geschwister ∧ reihenfolge false false false false = none ∧
    ehegatteBerechtigt (some .ohneWartezeit) false = true ∧ ehegatteBerechtigt (some .ohneWartezeit) true = false ∧
    ehegatteBerechtigt (some .ohneHinterbliebene) false = false := by decide +kernel

end AustrianLawLean.BSVG.PvHinterbliebenenAusmass
