import AustrianLawLean.GSVG.Leistungsrecht
import AustrianLawLean.ASVG.Auszahlung104

/-!
# BSVG: Auszahlung, Sonderzahlungen, Pensionsteilung, Rückforderung und Bezug nach dem Tod (§§ 68 bis 73)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008431`. BSVG § 68 (`NOR40114662`), § 69
(`NOR40216142`), § 71 (`NOR40204964`), § 72 (`NOR40120838`), § 73 (`NOR40114618`). Einen § 70 gibt es nicht.

Zitate:
* **§ 68 Abs 2 BSVG:** „werden monatlich im nachhinein am Ersten des Folgemonats ausgezahlt.“
* **§ 71 Abs 4 BSVG:** „ist die Hälfte dem Ehegatten/der Ehegattin oder dem/der eingetragenen PartnerIn des
  Pensionsberechtigten auszuzahlen“; „in der Mindestdauer von 120 Kalendermonaten“.
* **§ 72 Abs 2 lit b BSVG:** „verjährt binnen drei Jahren nach dem Zeitpunkt, in dem dem Versicherungsträger bekannt geworden
  ist, daß die Leistung zu Unrecht erbracht worden ist.“
* **§ 73 Abs 1 BSVG:** „nacheinander der Ehegatte/die Ehegattin oder der/die eingetragene PartnerIn, die leiblichen Kinder,
  die Wahlkinder, die Stiefkinder, die Schwiegerkinder, die Eltern, die Geschwister bezugsberechtigt“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 68 und § 69 folgen §§ 104 und 105 ASVG, §§ 71 Abs 1 und 2, 72 und 73 den §§ 106, 107 und 107a ASVG (`ASVG.Auszahlung104`).
**Abweichungen:** Die Pensionsteilung (§ 71 Abs 4 bis 9) hat das ASVG nicht; § 73 nennt auch die Schwiegerkinder; § 72 nennt
von den Sachleistungen nur Heilbehelfe und Anstaltspflege (§ 76 GSVG alle).

## Rechtsprechung

* **OGH RS0113292** (`ECLI:AT:OGH0002:2000:RS0113292`): »Als hauptberufliche Mitarbeit ist nur jene Tätigkeit anzusehen,
  durch die die Arbeitskraft derart in Anspruch genommen wird, dass die Ausübung einer anderen Erwerbstätigkeit praktisch
  ausgeschlossen ist.« Nach demselben Rechtssatz kann Gegenstand der Teilung nur die Nettopension sein (§ 71 Abs 4).
* **OGH RS0112681** (`ECLI:AT:OGH0002:1999:RS0112681`): »Zeiten, in denen ein Ehegatte hauptberuflich im elterlichen Betrieb
  mitarbeitete, können keine Berücksichtigung finden.« (§ 71 Abs 4)
* **OGH RS0113294** (`ECLI:AT:OGH0002:2000:RS0113294`): Gegen die Pensionsteilung »bestehen keine verfassungsrechtlichen
  Bedenken.«
* **OGH RS0104944** (`ECLI:AT:OGH0002:1996:RS0104944`): Auf Angaben zur erstmaligen Festsetzung ist § 18 BSVG nicht
  anwendbar; dann reicht nach § 72 nicht leichte Fahrlässigkeit, nur bewusst unwahre Angaben oder bewusste Verschweigung. Die
  Eingabe `meldevorschriftVerletzt` ist in diesem Fall nein.
* **OGH RS0104943** (`ECLI:AT:OGH0002:1996:RS0104943`): Bei der Verjährung nach § 72 Abs 2 lit b ist auch auf das ABGB
  zurückzugreifen; nach § 1501 ABGB ist sie nicht von Amts wegen zu beachten. Nicht gerechnet: ob sie eingewendet wurde.
* **OGH RS0109546** (`ECLI:AT:OGH0002:1998:RS0109546`): Ein Sozialhilfeträger, auf den die Ansprüche übergegangen sind, »gilt
  auch als Zahlungsempfänger im Sinne der §§ 71 und 72 BSVG.«
* **OGH RS0109543** (`ECLI:AT:OGH0002:1998:RS0109543`): Zurückgefordert werden kann auch von anderen Zahlungsempfängern nach
  § 71 Abs 1.
* **OGH RS0083651** (`ECLI:AT:OGH0002:1990:RS0083651`): Eine Aliquotierung der Sonderzahlungen »ist im Bereich des ASVG nicht
  vorgesehen.« (1990, vor § 69 Abs 3a; als Norm auch § 69 BSVG geführt)

Abgefragt am 31. Dezember 2026 (OGH, Rechtssätze): „BSVG §71“ 7, „§72“ 14 (die ersten zehn gesehen, die hier genannten
gelesen), „§73“ 1, „§69“ 1, „§68“ 0 Treffer. §§ 71 Abs 2 ff nicht einzeln, VwGH, VfGH und BVwG nicht abgefragt.

## Spannungen

### Frühester Beginn der Pensionsteilung

**Art:** Ergänzung
**Wortlaut:** § 71 Abs 8 Satz 1 lässt den Anspruch frühestens mit dem Ersten des Monats entstehen, der dem Anfall der Pension
„des Ehegatten“ folgt. Der Berechtigte ist aber der Ehegatte, die geteilte Pension die des Pensionsberechtigten, und Abs 7 Z 1
schließt den Ehegatten mit eigener Pensionsleistung aus.
**Rechtsprechung:** keine gefunden.
**Modell:** `teilungAbMonat` nimmt beide Anfallsmonate als Eingaben; führen die zwei Lesarten zu verschiedenen Monaten, ist
das Ergebnis offen (`none`).

### Sonderzahlung und erste Anteiligkeit

**Art:** Novelle
**Wortlaut:** § 69 Abs 3a kürzt die erstmalige Sonderzahlung um ein Sechstel je Monat ohne Pensionsbezug.
**Rechtsprechung:** RS0083651 (1990) verneint eine Aliquotierung.
**Modell:** Der Satz stammt aus der Zeit vor Abs 3a; gerechnet wird der geltende Wortlaut.

## Annahmen und Lesarten

* Monate sind fortlaufende Zahlen; der Anspruch beginnt mit dem Ersten des genannten Monats.
* § 68 Abs 2 Satz 2: Der vorhergehende Werktag wird wie in `ASVG.Auszahlung104.verfuegbarAm` bestimmt.
* § 72 Abs 1: Für andere Sachleistungen ordnet § 72 keine Rückforderung an; das Ergebnis ist offen.
* § 71 Abs 7: Mindestens ein Grund schließt aus; Monate sind nicht eingeteilt.

Mutationstest: 125 Mutanten, 115 gültig, 110 getötet. Die fünf Überlebenden vertauschen Glieder einer Oder-, Und- oder
Minimum-Verknüpfung und sind gleichwertig.

## Nicht modelliert

@nicht-modelliert p68/abs2/satz3: Der Träger darf den Auszahlungstag bei barer Überweisung vorverlegen
@nicht-modelliert p68/abs3/satz1: Ermessen, ein einmaliges Versehrtengeld im Voraus zu zahlen
@nicht-modelliert p68/abs3/satz2: Anmerkung zum aufgehobenen Abs 4
@nicht-modelliert p68/abs6/satz2: Gebühren der Unfall- und Pensionsversicherung trägt der Träger; kein Betrag für die Person
@nicht-modelliert p68/abs6/satz3: Ebenso in der Krankenversicherung
@nicht-modelliert p68/abs7: Vereinbarung über die Mitauszahlung von Länderleistungen
@nicht-modelliert p71/abs2/satz2: Beobachtungspflicht des Trägers bei Versehrtengeld an andere Personen
@nicht-modelliert p71/abs5/satz1: Einleitungssatz der Verkürzung, gerechnet in `mindestMonate`
@nicht-modelliert p71/abs7/satz1: Einleitungssatz der Ausschlussgründe
@nicht-modelliert p71/abs8/satz2: Einleitungssatz des Endes
@nicht-modelliert p72/abs2/satz1: Einleitungssatz
@nicht-modelliert p72/abs4: Einbringung im Verwaltungsweg, Vollstreckung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68 bis 73 BSVG (Auszahlung, Sonderzahlungen, Pensionsteilung mit dem Ehegatten, Rückforderung, Bezug nach dem Tod), OGH RS0113292, RS0112681, RS0104944 | `bsvg_pensionsteilung_beispiele`, `bsvg_rueckforderung_beispiele`, `bsvg_bezugsrang_schwiegerkinder`

set_option autoImplicit false

namespace AustrianLawLean.BSVG.Auszahlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## §§ 68 und 69: Auszahlung und Sonderzahlungen -/

/-- § 68 Abs 1: Geldleistungen der Krankenversicherung und einmalige Geldleistungen der Unfall- und Pensionsversicherung binnen
    zwei Wochen nach der Feststellung der Anspruchsberechtigung.
    @key p68/abs1 -/
def auszahlungRechtzeitig (feststellung zahlung : Datum) : Wertung :=
  GSVG.Leistungsrecht.auszahlungRechtzeitig feststellung zahlung

/-- § 68 Abs 2 Satz 1: Renten, Pensionen, Übergangsgeld und Versehrtengeld monatlich im Nachhinein am Ersten des Folgemonats.
    @key p68/abs2/satz1 -/
def pensionAuszahlung (jahr monat : Nat) : Datum := GSVG.Leistungsrecht.pensionAuszahlung jahr monat

/-- § 68 Abs 2 Satz 2: Fällt der Monatserste auf Samstag, Sonntag oder Feiertag, muss das Geld am vorhergehenden Werktag
    verfügbar sein.
    @key p68/abs2/satz2 -/
def verfuegbarAm (erster : Datum) : Datum := ASVG.Auszahlung104.verfuegbarAm erster

/-- § 68 Abs 5: Sind verlangte Lebens- oder Hinterbliebenenbestätigungen nicht beigebracht, können Renten zurückgehalten werden.
    @key p68/abs5/satz1
    @key p68/abs5/satz2 -/
def zurueckhaltenZulaessig (verlangt beigebracht : Bool) : Bool := ASVG.Auszahlung104.zurueckhaltenZulaessig verlangt beigebracht

/-- § 68 Abs 6 Satz 1 und 4: Bargeldlos, solange nicht ausdrücklich bar verlangt; bei Ausgleichszulage während des Verfahrens nach
    § 140 Abs 13 kann bar gezahlt werden.
    @key p68/abs6/satz1
    @key p68/abs6/satz4 -/
def barZulaessig (barzahlungVerlangt ausgleichszulageVerfahren : Bool) : Bool :=
  ASVG.Auszahlung104.barZulaessig barzahlungVerlangt ausgleichszulageVerfahren

/-- § 69 Abs 1, 3 und 3a: Sonderzahlung (Cent): im April und Oktober (Pension) bzw. April und September (Unfallrente) die für den
    Monat ausgezahlte Leistung samt Zuschüssen; ein Ruhen wegen Krankengelds bleibt außer Betracht (`ruhtWegenKrankengeld` zählt
    dazu); die erstmalige Sonderzahlung einer Pension um ein Sechstel je Monat ohne Bezug im Sonderzahlungsmonat und den fünf davor.
    @key p69/abs1
    @key p69/abs3/satz1
    @key p69/abs3/satz2
    @key p69/abs3a/satz1 -/
def sonderzahlung (art : ASVG.Auszahlung104.PensionOderRente) (monat ausgezahlt ruhtWegenKrankengeld : Nat) (erstmalig : Bool)
    (monateMitBezug : Nat) : Rat :=
  if ASVG.Auszahlung104.sonderzahlungsmonat art monat then
    ASVG.Auszahlung104.sonderzahlung art ausgezahlt ruhtWegenKrankengeld erstmalig monateMitBezug
  else 0

/-- § 69 Abs 3a Satz 2: Bei abgeleiteten Hinterbliebenenpensionen zählen auch Monate der Vorpension als Bezugsmonate.
    @key p69/abs3a/satz2 -/
def monateMitPensionsbezug (abgeleitet : Bool) (monate : List (Bool × Bool)) : Nat :=
  ASVG.Auszahlung104.monateMitPensionsbezug abgeleitet monate

/-- § 69 Abs 2: Bei Anspruchsübergang werden Sonderzahlungen nur geleistet, wenn sie dem Berechtigten ungeschmälert zukommen.
    @key p69/abs2 -/
def sonderzahlungAnDritte (betrag : Nat) (ungeschmaelertAnBerechtigte : Bool) : Nat :=
  ASVG.Auszahlung104.sonderzahlungAnDritte betrag ungeschmaelertAnBerechtigte

/-- § 69 Abs 4: Flüssig im Sonderzahlungsmonat, wenn die Leistung dann läuft, sonst mit der Aufnahme der Zahlung.
    @key p69/abs4 -/
def fluessigIm (sonderzahlungsMonat : Nat) (laeuftDamals : Bool) (aufnahme : Nat) : Nat :=
  ASVG.Auszahlung104.fluessigIm sonderzahlungsMonat laeuftDamals aufnahme

/-- § 69 Abs 5: Schriftlicher Bescheid nur bei Ablehnung und auf Begehren.
    @key p69/abs5 -/
def bescheidZuErteilen (abgelehnt begehrt : Bool) : Bool := ASVG.Auszahlung104.bescheidZuErteilen abgelehnt begehrt

theorem bsvg_auszahlung_beispiele :
    pensionAuszahlung 2026 12 = ⟨2027, 1, 1⟩ ∧ verfuegbarAm ⟨2027, 5, 1⟩ = ⟨2027, 4, 30⟩ ∧ verfuegbarAm ⟨2027, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧
    zurueckhaltenZulaessig true false = true ∧ zurueckhaltenZulaessig true true = false ∧
    barZulaessig false false = false ∧ barZulaessig true false = true ∧ barZulaessig false true = true ∧
    auszahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = ja ∧ auszahlungRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = nein ∧
    sonderzahlung .pension 4 120000 0 false 6 = 120000 ∧ sonderzahlung .pension 10 120000 0 false 6 = 120000 ∧
    sonderzahlung .pension 9 120000 0 false 6 = 0 ∧ sonderzahlung .unfallrente 9 120000 0 false 6 = 120000 ∧
    sonderzahlung .unfallrente 10 120000 0 false 6 = 0 ∧ sonderzahlung .pension 4 120000 0 true 4 = 80000 ∧
    sonderzahlung .pension 4 100000 20000 false 6 = 120000 ∧ monateMitPensionsbezug true [(true, false), (false, true), (false, false)] = 2 ∧
    monateMitPensionsbezug false [(true, false), (false, true)] = 1 ∧ sonderzahlungAnDritte 100 true = 100 ∧
    sonderzahlungAnDritte 100 false = 0 ∧ fluessigIm 4 true 6 = 4 ∧ fluessigIm 4 false 6 = 6 ∧
    bescheidZuErteilen true true = true ∧ bescheidZuErteilen true false = false := by decide +kernel

/-! ## § 71: Zahlungsempfänger und Pensionsteilung -/

/-- § 71 Abs 1: Minderjährige über ihren gesetzlichen Vertreter, mündige (ab 14) für Leistungen aus eigener Versicherung selbst;
    nicht Geschäftsfähige über die Vertretung mit entsprechenden Aufgaben; in Fällen des § 361 Abs 2 dritter Satz ASVG der
    Antragsteller.
    @key p71/abs1/satz1
    @key p71/abs1/satz2
    @key p71/abs1/satz3
    @key p71/abs1/satz4
    @key p71/abs1/satz5 -/
def zahlungsempfaenger (antragsteller361 : Bool) (alter : Nat) (eigeneVersicherung geschaeftsfaehig vertretungUmfasstEmpfang : Bool) :
    ASVG.Auszahlung104.Empfaenger :=
  ASVG.Auszahlung104.zahlungsempfaenger antragsteller361 alter eigeneVersicherung geschaeftsfaehig vertretungUmfasstEmpfang

/-- § 71 Abs 2 Satz 1: Anderer Empfänger für Waisenrenten, Kinderzuschüsse oder Versehrtengeld bei zweckwidriger Verwendung, mit
    Zustimmung des Pflegschaftsgerichts.
    @key p71/abs2/satz1 -/
def andererEmpfaengerZulaessig (nichtZugunstenDesKindes zustimmungPflegschaftsgericht : Bool) : Bool :=
  ASVG.Auszahlung104.andererEmpfaengerZulaessig nichtZugunstenDesKindes zustimmungPflegschaftsgericht

/-- § 71 Abs 3: Kostenzuschüsse (§ 80) für nach § 2 Abs 1 Z 2 Versicherte und Kostenersätze für Ersatzarbeitskräfte nach Unfällen
    von nach § 3 Abs 1 Z 2 Versicherten können auch an den Beitragsschuldner (§ 30 Abs 2) gezahlt werden.
    @key p71/abs3 -/
def anBeitragsschuldnerZulaessig (kostenzuschussNach2Z2 ersatzarbeitskraftNach3Z2 : Bool) : Bool :=
  kostenzuschussNach2Z2 || ersatzarbeitskraftNach3Z2

/-- § 71 Abs 4 bis 6 Vorstufe: Die Mindestdauer der gemeinsamen Betriebsführung oder hauptberuflichen Mitarbeit: 120 Monate; bei
    entfallener Wartezeit (§ 111 Abs 2) 24, bei einer für die Erwerbsunfähigkeit erfüllten Wartezeit 60.
    @key p71/abs5/z1
    @key p71/abs5/z2
    @key p71/abs5/s1 -/
def mindestMonate (wartezeitEntfallen wartezeitErwerbsunfaehigkeit : Bool) : Nat :=
  if wartezeitEntfallen then 24 else if wartezeitErwerbsunfaehigkeit then 60 else 120

/-- Die Ausschlussgründe des § 71 Abs 7 Z 1 bis 6. -/
structure Ausschlussgruende where
  /-- Z 1: pflichtversichert in einer Pensionsversicherung oder Leistung aus Alter oder Erwerbsunfähigkeit daraus. -/
  pensionsversichertOderPension : Bool
  /-- Z 2: öffentlich-rechtliches oder unkündbares Dienstverhältnis mit Ruhegenussanwartschaft oder Ruhegenuss. -/
  beamtenaehnlich : Bool
  /-- Z 3: Geldleistung nach AlVG, KGG, KBGG, SUG oder Überbrückungshilfe, krankenversichert, oder Anspruch auf Kranken- oder
      Wochengeld (auch ruhend). -/
  geldleistungOderKrankenWochengeld : Bool
  /-- Z 4: Präsenz- oder Zivildienst im Anschluss an Versicherung, Kranken- oder Wochengeld oder Anstaltspflege. -/
  praesenzOderZivildienst : Bool
  /-- Z 5: nach § 221 von der Pensionsversicherung befreit. -/
  befreit221 : Bool
  /-- Z 6: Berufsgruppe nach § 5 GSVG ausgenommen. -/
  ausgenommen5Gsvg : Bool

/-- § 71 Abs 7: Liegt ein Ausschlussgrund vor?
    @key p71/abs7/z1
    @key p71/abs7/z2
    @key p71/abs7/z3
    @key p71/abs7/z4
    @key p71/abs7/z5
    @key p71/abs7/z6 -/
def ausgeschlossen (a : Ausschlussgruende) : Bool :=
  a.pensionsversichertOderPension || a.beamtenaehnlich || a.geldleistungOderKrankenWochengeld || a.praesenzOderZivildienst ||
    a.befreit221 || a.ausgenommen5Gsvg

/-- § 71 Abs 4 und 7: Gebührt dem Ehegatten oder eingetragenen Partner die Hälfte der Pension? Antrag auf getrennte Auszahlung
    (`antragGestellt`, Abs 8), Alters- oder Erwerbsunfähigkeitspension nach dem BSVG, gemeinsame Betriebsführung auf Rechnung und Gefahr oder hauptberufliche Mitarbeit im Betrieb während
    mindestens der Zeit nach Abs 4 bis 5 (`monateGefuehrtOderMitgearbeitet`), kein Ausschlussgrund und kein wirksamer Verzicht (Abs 9).
    @key p71/abs4 -/
def teilungGebuehrt (antragGestellt verzichtet alterOderErwerbsunfaehigkeit : Bool) (monateGefuehrtOderMitgearbeitet : Nat) (wartezeitEntfallen
    wartezeitErwerbsunfaehigkeit : Bool) (a : Ausschlussgruende) : Bool :=
  antragGestellt && !verzichtet && alterOderErwerbsunfaehigkeit && decide (mindestMonate wartezeitEntfallen wartezeitErwerbsunfaehigkeit ≤
    monateGefuehrtOderMitgearbeitet) && !ausgeschlossen a

/-- § 71 Abs 6 und Abs 4: Die Hälfte der Pension (Steigerungsbetrag, Kinderzuschüsse, Erhöhung nach § 134a, Ausgleichszulage)
    nach Abzug der gesetzlichen Abzüge; in Cent, abgerundet.
    @key p71/abs6 -/
def auszuzahlendeHaelfte (steigerungsbetrag kinderzuschuss erhoehung134a ausgleichszulage abzuege : Nat) : Nat :=
  (steigerungsbetrag + kinderzuschuss + erhoehung134a + ausgleichszulage - abzuege) / 2

/-- § 71 Abs 8 Satz 1: Der Anspruch entsteht mit dem Ersten des zweitfolgenden Monats nach dem Einlangen des Antrags,
    frühestens mit dem Ersten des Monats nach dem Anfall der Pension. Welche Pension gemeint ist, ist unklar (Spannungen): `none`,
    wenn die zwei Lesarten auseinanderfallen. `anfallEhegatte` ist der Anfallsmonat einer eigenen Pension des Ehegatten.
    @key p71/abs8/satz1 -/
def teilungAbMonat (antragMonat anfallPensionsberechtigter : Nat) (anfallEhegatte : Option Nat) : Option Nat :=
  let vomPensionsberechtigten := max (antragMonat + 2) (anfallPensionsberechtigter + 1)
  let vomEhegatten := match anfallEhegatte with
    | none => antragMonat + 2
    | some m => max (antragMonat + 2) (m + 1)
  if vomPensionsberechtigten = vomEhegatten then some vomPensionsberechtigten else none

/-- Ereignis, mit dem der Anspruch nach § 71 Abs 4 endet. -/
inductive Ende where
  /-- Ein Ausschlussgrund nach Abs 7, der Tod des Ehegatten oder die rechtskräftige Scheidung oder Auflösung (Z 1). -/
  | ausschlussTodEhegatteOderScheidung (monat : Nat)
  /-- Tod des Pensionsberechtigten (Z 2): mit dem Erlöschen des Pensionsanspruchs. -/
  | todPensionsberechtigter (erloeschenMonat : Nat)
  deriving DecidableEq, Repr

/-- § 71 Abs 8 Z 1 und 2: Letzter Monat der Teilung: der Monat nach dem Ereignis (Z 1) bzw. der Monat des Erlöschens (Z 2).
    @key p71/abs8/z1
    @key p71/abs8/z2 -/
def teilungLetzterMonat : Ende → Nat
  | .ausschlussTodEhegatteOderScheidung m => m + 1
  | .todPensionsberechtigter m => m

/-- § 71 Abs 9: Verzicht und Widerruf brauchen die Schriftform; der Verzicht wirkt mit dem Letzten, der Widerruf mit dem Ersten
    des zweitfolgenden Monats nach dem Einlangen. Ergebnis: Monat der Wirkung; `none` ohne Schriftform.
    @key p71/abs9/satz1
    @key p71/abs9/satz2 -/
def verzichtOderWiderrufWirkt (schriftlich : Bool) (einlangenMonat : Nat) : Option Nat :=
  if schriftlich then some (einlangenMonat + 2) else none

def keinAusschluss : Ausschlussgruende := ⟨false, false, false, false, false, false⟩

theorem bsvg_pensionsteilung_beispiele :
    teilungGebuehrt true false true 120 false false keinAusschluss = true ∧ teilungGebuehrt true false true 119 false false keinAusschluss = false ∧
    teilungGebuehrt true false true 24 true false keinAusschluss = true ∧ teilungGebuehrt true false true 23 true false keinAusschluss = false ∧
    teilungGebuehrt true false true 60 false true keinAusschluss = true ∧ teilungGebuehrt true false true 59 false true keinAusschluss = false ∧
    teilungGebuehrt true false false 200 false false keinAusschluss = false ∧
    teilungGebuehrt true false true 200 false false ⟨true, false, false, false, false, false⟩ = false ∧
    teilungGebuehrt true false true 200 false false ⟨false, true, false, false, false, false⟩ = false ∧
    teilungGebuehrt true false true 200 false false ⟨false, false, true, false, false, false⟩ = false ∧
    teilungGebuehrt true false true 200 false false ⟨false, false, false, true, false, false⟩ = false ∧
    teilungGebuehrt true false true 200 false false ⟨false, false, false, false, true, false⟩ = false ∧
    teilungGebuehrt true false true 200 false false ⟨false, false, false, false, false, true⟩ = false ∧
    teilungGebuehrt false false true 200 false false keinAusschluss = false ∧
    teilungGebuehrt true true true 200 false false keinAusschluss = false ∧
    auszuzahlendeHaelfte 100000 8000 1000 20000 9001 = 59999 ∧ teilungAbMonat 10 8 none = some 12 ∧
    teilungAbMonat 10 12 none = none ∧ teilungAbMonat 10 12 (some 12) = some 13 ∧ teilungAbMonat 10 8 (some 9) = some 12 ∧
    teilungLetzterMonat (.ausschlussTodEhegatteOderScheidung 7) = 8 ∧ teilungLetzterMonat (.todPensionsberechtigter 7) = 7 ∧
    verzichtOderWiderrufWirkt true 3 = some 5 ∧ verzichtOderWiderrufWirkt false 3 = none ∧
    zahlungsempfaenger false 16 true false false = .person ∧ zahlungsempfaenger false 13 true true false = .gesetzlicherVertreter ∧
    zahlungsempfaenger true 40 true true false = .antragsteller361 ∧ zahlungsempfaenger false 40 true false true = .gesetzlicherVertreter ∧
    andererEmpfaengerZulaessig true true = true ∧ andererEmpfaengerZulaessig true false = false ∧
    anBeitragsschuldnerZulaessig true false = true ∧ anBeitragsschuldnerZulaessig false true = true ∧
    anBeitragsschuldnerZulaessig false false = false := by decide +kernel

/-! ## § 72: Rückforderung -/

/-- Art der zu Unrecht erbrachten Leistung. -/
inductive Erbracht where
  | geldleistung
  | heilbehelfOderAnstaltspflege
  | sonstigeSachleistung
  deriving DecidableEq, Repr

/-- § 72 Abs 1, 2: Besteht das Rückforderungsrecht? Satz 1: bei bewusst unwahren Angaben, bewusster Verschweigung, Verletzung der
    Meldevorschriften (§§ 16 bis 18 und 20) oder wenn man erkennen musste, dass nicht oder nicht so hoch gebührt; Satz 2: nur
    Geldleistungen, bei nachträglich festgestelltem Weiterbezug. Nicht, wenn der Träger nach dem Erkennenmüssen nicht in
    angemessener Frist gehandelt hat (lit a), und nicht nach drei Jahren ab Bekanntwerden (lit b). Für andere Sachleistungen
    ordnet § 72 nichts an: offen.
    @key p72/abs1/satz1
    @key p72/abs1/satz2
    @key p72/abs2/lita
    @key p72/abs2/litb -/
def rueckforderung (art : Erbracht) (g : ASVG.Auszahlung104.Gruende) (weiterbezug massnahmenUnterlassen : Wertung)
    (bekanntBeimTraeger tag : Datum) : Wertung :=
  match art with
  | .geldleistung => ASVG.Auszahlung104.rueckforderung .geldleistung g weiterbezug massnahmenUnterlassen bekanntBeimTraeger tag
  | .heilbehelfOderAnstaltspflege =>
    ASVG.Auszahlung104.rueckforderung .heilbehelfOderAnstaltspflege g weiterbezug massnahmenUnterlassen bekanntBeimTraeger tag
  | .sonstigeSachleistung => offen

/-- § 72 Abs 3: Bei berücksichtigungswürdigen Umständen kann verzichtet oder Ratenzahlung zugelassen werden (Ermessen; vor Gericht
    § 89 Abs 4 ASGG, `urteil`).
    @key p72/abs3/satz1
    @key p72/abs3/z1
    @key p72/abs3/z2 -/
def verzichtOderRatenErlaubt (beruecksichtigungswuerdig : Wertung) (urteil : Option Datum) : Wertung :=
  ASVG.Auszahlung104.verzichtOderRatenErlaubt beruecksichtigungswuerdig urteil

/-- § 72 Abs 5: Nach dem Tod gegen die zum Bezug offener Leistungen Berechtigten (`bezugsberechtigt`), soweit sie eine Leistung nach
    § 73 Abs 1 bezogen haben (Cent). Gegen andere Personen gibt Abs 5 kein Recht.
    @key p72/abs5 -/
def nachTodRueckforderbar (bezugsberechtigt : Bool) (rueckforderungsbetrag bezogen : Nat) : Nat :=
  if bezugsberechtigt then ASVG.Auszahlung104.nachTodRueckforderbar rueckforderungsbetrag bezogen else 0

theorem bsvg_rueckforderung_beispiele :
    rueckforderung .geldleistung ⟨ja, nein, nein, nein⟩ nein nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = ja ∧
    rueckforderung .geldleistung ⟨nein, ja, nein, nein⟩ nein nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = ja ∧
    rueckforderung .geldleistung ⟨nein, nein, ja, nein⟩ nein nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = ja ∧
    rueckforderung .geldleistung ⟨nein, nein, nein, ja⟩ nein nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = ja ∧
    rueckforderung .geldleistung ⟨nein, nein, nein, nein⟩ ja nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = ja ∧
    rueckforderung .heilbehelfOderAnstaltspflege ⟨nein, nein, nein, nein⟩ ja nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = nein ∧
    rueckforderung .heilbehelfOderAnstaltspflege ⟨nein, nein, nein, ja⟩ nein nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = ja ∧
    rueckforderung .geldleistung ⟨ja, nein, nein, nein⟩ nein nein ⟨2023, 3, 6⟩ ⟨2026, 3, 9⟩ = nein ∧
    rueckforderung .geldleistung ⟨ja, nein, nein, nein⟩ nein ja ⟨2023, 3, 6⟩ ⟨2024, 1, 2⟩ = nein ∧
    rueckforderung .sonstigeSachleistung ⟨ja, nein, nein, nein⟩ nein nein ⟨2023, 3, 6⟩ ⟨2024, 1, 2⟩ = offen ∧
    verzichtOderRatenErlaubt ja none = ja ∧ verzichtOderRatenErlaubt nein none = nein ∧
    nachTodRueckforderbar true 500 300 = 300 ∧ nachTodRueckforderbar true 200 300 = 200 ∧
    nachTodRueckforderbar false 500 300 = 0 ∧
    rueckforderung .heilbehelfOderAnstaltspflege ⟨nein, nein, nein, ja⟩ nein nein ⟨2023, 3, 6⟩ ⟨2026, 3, 9⟩ = nein := by decide +kernel

/-! ## § 73: Bezugsberechtigung nach dem Tod -/

/-- Rang der Personen, alle nur bei häuslicher Gemeinschaft zur Zeit des Todes. -/
inductive Rang where
  | ehegatteOderPartner
  | leiblicheKinder
  | wahlkinder
  | stiefkinder
  | schwiegerkinder
  | eltern
  | geschwister
  deriving DecidableEq, Repr

/-- § 73 Abs 1 Satz 1 und 3: Wer bekommt eine fällige, noch nicht ausgezahlte Geldleistung? Der erste Rang mit jemandem im
    gemeinsamen Haushalt, sonst (`none`) Verlassenschaft oder Erben.
    @key p73/abs1/satz1
    @key p73/abs1/satz3 -/
def bezugsrang (imHaushalt : Rang → Nat) : Option Rang :=
  [Rang.ehegatteOderPartner, .leiblicheKinder, .wahlkinder, .stiefkinder, .schwiegerkinder, .eltern, .geschwister].find?
    (fun r => 0 < imHaushalt r)

/-- § 73 Abs 1 Satz 2: Mehrere Kinder, Eltern oder Geschwister zu gleichen Teilen.
    @key p73/abs1/satz2 -/
def anteilJePerson (betrag anzahl : Nat) : Rat := ASVG.Auszahlung104.anteilJePerson betrag anzahl

/-- § 73 Abs 2: Kostenersatz (§ 80 Abs 2), Pflegekostenzuschuss (§ 93) und Kostenersätze für Ersatzarbeitskräfte (§§ 148u, 148y)
    stehen den Personen des Abs 1 oder denen zu, die die Kosten getragen haben.
    @key p73/abs2 -/
def kostenersatzBerechtigt (stehtInAbs1 kostenGetragen : Bool) : Bool :=
  ASVG.Auszahlung104.kostenersatzBerechtigt stehtInAbs1 kostenGetragen

theorem bsvg_bezugsrang_schwiegerkinder :
    bezugsrang (fun r => if r = .schwiegerkinder then 1 else 0) = some .schwiegerkinder ∧
    bezugsrang (fun r => if r = .eltern || r = .schwiegerkinder then 1 else 0) = some .schwiegerkinder ∧
    bezugsrang (fun r => if r = .stiefkinder || r = .schwiegerkinder then 1 else 0) = some .stiefkinder ∧
    bezugsrang (fun r => if r = .ehegatteOderPartner || r = .leiblicheKinder then 1 else 0) = some .ehegatteOderPartner ∧
    bezugsrang (fun r => if r = .wahlkinder then 2 else 0) = some .wahlkinder ∧
    bezugsrang (fun r => if r = .eltern then 1 else 0) = some .eltern ∧
    bezugsrang (fun r => if r = .geschwister then 1 else 0) = some .geschwister ∧
    bezugsrang (fun r => if r = .leiblicheKinder then 1 else 0) = some .leiblicheKinder ∧
    bezugsrang (fun _ => 0) = none ∧ anteilJePerson 900 3 = 300 ∧ kostenersatzBerechtigt false true = true ∧
    kostenersatzBerechtigt false false = false := by decide +kernel

end AustrianLawLean.BSVG.Auszahlung
