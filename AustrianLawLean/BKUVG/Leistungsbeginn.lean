import AustrianLawLean.ASVG.Verwirkung88
import AustrianLawLean.ASVG.Ruhen89
import AustrianLawLean.ASVG.Entziehung99

/-!
# Beamten-Kranken- und Unfallversicherung: Entstehen, Anfall, Verschollenheit und Wirksamkeit (§§ 31 bis 33, 36, 37, 42 B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 31 (`NOR12095501`), § 32 (`NOR40050213`), § 33 (`NOR12095503`), § 36 (`NOR12095506`), § 37 (`NOR12095507`), § 42 (`NOR12095512`).
Eine spätere Fassung dieser Paragraphen ist nicht kundgemacht (Liste zum 1. Jänner 2030 abgefragt).

Zitate:
* **§ 31:** „Die Ansprüche auf die Leistungen nach diesem Bundesgesetz entstehen in dem Zeitpunkt, in dem die hiefür vorgesehenen Voraussetzungen erfüllt werden.“
* **§ 32 Abs 2:** „Nach dem Tode des Empfängers einer Versehrtenrente fallen Hinterbliebenenrenten mit dem Tag an, der auf den Tod des Rentenempfängers folgt.“
* **§ 32 Abs 3 Satz 1:** „mit dem Tag der späteren Antragstellung bzw. mit dem Tag der Einleitung des Verfahrens an, das zur Feststellung des Anspruches führt.“
* **§ 33 Abs 1 Satz 1:** „Die Verschollenheit ist bei der Anwendung der Bestimmungen dieses Bundesgesetzes dem Tode gleichzuhalten.“
* **§ 36 Satz 1:** „Das Ruhen von Leistungsansprüchen in der Kranken- und Unfallversicherung wird mit dem Tag des Eintritts des Ruhensgrundes wirksam.“
* **§ 37 Abs 2 Satz 1:** „längstens jedoch bis zu drei Monaten vor der Anmeldung zu gewähren.“
* **§ 42:** „infolge eines wesentlichen Irrtums über den Sachverhalt oder eines offenkundigen Versehens zu Unrecht abgelehnt, entzogen, eingestellt, zu niedrig bemessen oder zum Ruhen gebracht wurde“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt. Die Module der gleichlautenden ASVG-Bestimmungen (`ASVG.Verwirkung88`, `ASVG.Ruhen89`, `ASVG.Entziehung99`) tragen die Rechtssätze zum ASVG; ob sie für das B-KUVG gelten, ist nicht geprüft.

## Befunde

* **Dieselben Regeln wie im ASVG:** Anfall, Verschollenheit, Ruhensbeginn, Wirksamkeit von Rentenänderungen und Herstellung des gesetzlichen Zustands stimmen im Wortlaut mit §§ 86, 87, 96, 97 und 101 ASVG weitgehend überein und werden importiert.
* **Eine Unfallmeldung wirkt nur mit fortbestehendem Rentenanspruch (`bkuvg_unfallmeldung_nur_mit_anspruch`).**

## Annahmen

* Ob die Voraussetzungen eines Anspruchs erfüllt sind und seit wann, ist Eingabe (§ 31).
* Bei der Erhöhung nach § 37 Abs 2 ist der Tag drei Monate vor der Anmeldung eine Eingabe.

## Nicht modelliert

* Welche Voraussetzungen die einzelnen Leistungen haben (§§ 51 ff und 87 ff).
* Ob eine Leistung Abs 1 des § 32 durch eine andere Bestimmung verdrängt wird, ist Eingabe.

## Mutationsprüfung

10 gültige Mutanten, 9 getötet. Der eine Überlebende vertauscht die Glieder eines Oder in `herzustellen` und ist gleichbedeutend. Ohne
Mutanten bleiben Funktionen, die nur weiterreichen oder Daten addieren; ihre Werte stehen in den Beispielen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31 bis 33, 36, 37, 42 B-KUVG (Entstehen, Anfall, Verschollenheit, Wirksamkeit, Herstellung) | `bkuvg_unfallmeldung_nur_mit_anspruch`, `bkuvg_erhoehung_drei_monate`

namespace AustrianLawLean.BKUVG.Leistungsbeginn

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 31: Ist der Anspruch am Tag `tag` entstanden? `voraussetzungenSeit`: Tag, an dem alle Voraussetzungen erfüllt waren, `none`, wenn er nicht feststeht.
    @key p31/t1 -/
def entstandenAm (voraussetzungenSeit : Option Datum) (tag : Datum) : Wertung :=
  match voraussetzungenSeit with
  | some d => ofBool (d.le tag)
  | none => offen

/-- § 32 Abs 1: Anfall mit dem Entstehen, soweit nichts anderes bestimmt ist (wie § 86 Abs 1 ASVG).
    @key p32/abs1 -/
def anfall (entstanden : Datum) (andereBestimmung : Option Datum) : Datum := ASVG.Verwirkung88.anfallAllgemein entstanden andereBestimmung

/-- § 32 Abs 2: Hinterbliebenenrenten nach dem Tod eines Versehrtenrentners fallen am folgenden Tag an.
    @key p32/abs2 -/
def hinterbliebenenAnfallNachRentner (tod : Datum) : Datum := ASVG.Verwirkung88.hinterbliebenenNachRentner tod

/-- § 32 Abs 3 Satz 1 und 2: Anfall einer Unfallversicherungsleistung. Wurde binnen zwei Jahren nach dem Versicherungsfall weder festgestellt noch beantragt, fällt sie
    erst mit der späteren Antragstellung oder Verfahrenseinleitung an; eine Unfallmeldung innerhalb der zwei Jahre gilt als Einleitung, wenn dann noch ein
    Rentenanspruch besteht. `einleitung` ist der Antrag oder die Einleitung; ein früherer Anspruchstag ist `entstanden`. `none`: offen.
    @key p32/abs3/satz1
    @key p32/abs3/satz2 -/
def unfallLeistungAnfall (versicherungsfall entstanden einleitung : Datum) (unfallmeldung : Option Datum) (nochRentenanspruch : Wertung) : Option Datum :=
  ASVG.Verwirkung88.unfallAnfall versicherungsfall entstanden einleitung unfallmeldung nochRentenanspruch

/-- § 32 Abs 3 Satz 3: Der Antrag eines doppelt verwaisten Kindes auf Waisenrente nach einem Elternteil wirkt für beide Elternteile und für alle Träger.
    @key p32/abs3/satz3 -/
def waisenAntragFuerBeide (doppeltVerwaist antragNachEinemElternteil : Wertung) : Wertung := und doppeltVerwaist antragNachEinemElternteil

/-- § 33 Abs 1: Verschollen ist, wessen Aufenthalt länger als ein Jahr unbekannt ist, ohne Nachricht und mit ernstlichen Zweifeln am Fortleben; nicht, wenn der Tod
    nicht zweifelhaft ist.
    @key p33/abs1/satz2
    @key p33/abs1/satz3 -/
def verschollen (letzteNachricht tag : Datum) (ernstlicheZweifel todUnzweifelhaft : Wertung) : Wertung :=
  ASVG.Verwirkung88.verschollen letzteNachricht tag ernstlicheZweifel todUnzweifelhaft

/-- § 33 Abs 1 Satz 1: Verschollene stehen Toten gleich.
    @key p33/abs1/satz1 -/
def alsTotZuBehandeln (gestorben : Bool) (verschollenheit : Wertung) : Wertung := ASVG.Verwirkung88.alsTotZuBehandeln gestorben verschollenheit

/-- § 33 Abs 2 und 3: Der Todestag: der wahrscheinlich nicht überlebte Tag, spätestens der erste Tag nach dem Jahr ohne Nachricht; ein früher gerichtlich festgestellter geht vor.
    @key p33/abs2
    @key p33/abs3 -/
def todestag (wahrscheinlich : Option Datum) (letzteNachricht : Datum) (gerichtlich : Option Datum) : Option Datum :=
  ASVG.Verwirkung88.todestag wahrscheinlich letzteNachricht gerichtlich

/-- § 36: Ruht der Anspruch am `tag`? Ab dem Eintritt des Ruhensgrunds, nicht mehr ab dem Tag seines Wegfalls. Gilt für Kranken- und Unfallversicherung.
    @key p36/t1/satz1
    @key p36/t1/satz2 -/
def ruhtAm (eintritt : Datum) (wegfall : Option Datum) (tag : Datum) : Bool := ASVG.Ruhen89.ruhtAm eintritt wegfall tag

/-- Welche Rente § 37 Abs 1 und 2 betrifft. -/
inductive Aenderung where
  /-- Wiederzuerkannte oder neu festgestellte Versehrtenrente (Abs 1). -/
  | versehrtenrenteNeu
  /-- Erhöhung der Witwen- oder Witwerrente wegen Krankheit oder Gebrechen (Abs 2 Satz 1). -/
  | witwenrenteKrankheit
  /-- Erhöhung oder Weitergewährung einer Waisenrente (Abs 2 Satz 2). -/
  | waisenrente
  /-- Kinderzuschuss (Zuerkennung oder Weitergewährung, Abs 2 Satz 2). -/
  | kinderzuschuss
  deriving DecidableEq, Repr

private def art : Aenderung → ASVG.Entziehung99.Erhoehung
  | .versehrtenrenteNeu => .versehrtenrenteNeu
  | .witwenrenteKrankheit => .witwenUvKrankheit
  | .waisenrente => .waisen
  | .kinderzuschuss => .kinderzuschuss

/-- § 37 Abs 1 und 2: Wirksamkeitsbeginn. Versehrtenrente: ab Anmeldung oder Verfahrenseinleitung (`anmeldung`); sonst auch rückwirkend ab `grundSeit`, längstens `dreiMonateDavor`.
    @key p37/abs1
    @key p37/abs2/satz1
    @key p37/abs2/satz2 -/
def erhoehungWirkt (a : Aenderung) (grundSeit anmeldung dreiMonateDavor : Datum) : Datum :=
  ASVG.Entziehung99.erhoehungWirkt (art a) grundSeit anmeldung dreiMonateDavor

/-- § 37 Abs 3: Letzter Tag der alten Rentenhöhe. Bei Besserung des Zustands (des Rentners oder seines Kindes nach § 105 Abs 3 Z 2) Ende des Monats nach dem Monat der
    Zustellung des Bescheids, sonst Ende des Monats des Herabsetzungsgrunds.
    @key p37/abs3 -/
def herabsetzungWirkt (besserung : Bool) (zustellung eintritt : Datum) : Datum := ASVG.Entziehung99.herabsetzungWirkt besserung zustellung eintritt

/-- § 42: Ist der gesetzliche Zustand rückwirkend herzustellen? Geldleistung, bescheidmäßig zu Unrecht abgelehnt, entzogen, eingestellt, zu niedrig bemessen oder
    zum Ruhen gebracht, wegen wesentlichen Irrtums über den Sachverhalt oder offenkundigen Versehens.
    @key p42/t1 -/
def herzustellen (geldleistung durchBescheid : Bool) (zuUnrecht irrtumSachverhalt offenkundigesVersehen : Wertung) : Wertung :=
  ASVG.Entziehung99.herzustellen geldleistung durchBescheid zuUnrecht irrtumSachverhalt offenkundigesVersehen

/-! ## Sätze und Beispiele -/

/-- Eine Unfallmeldung innerhalb von zwei Jahren hilft nur, wenn noch ein Rentenanspruch besteht; sonst zählt der spätere Antrag. -/
theorem bkuvg_unfallmeldung_nur_mit_anspruch :
    unfallLeistungAnfall ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2029, 6, 1⟩ (some ⟨2027, 4, 1⟩) ja = some ⟨2027, 4, 1⟩ ∧
    unfallLeistungAnfall ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2029, 6, 1⟩ (some ⟨2027, 4, 1⟩) nein = some ⟨2029, 6, 1⟩ ∧
    unfallLeistungAnfall ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2029, 6, 1⟩ (some ⟨2027, 4, 1⟩) offen = none ∧
    unfallLeistungAnfall ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ none nein = some ⟨2027, 3, 1⟩ ∧
    unfallLeistungAnfall ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ none nein = some ⟨2029, 3, 2⟩ := by decide +kernel

theorem bkuvg_anfall_beispiele :
    entstandenAm (some ⟨2027, 1, 4⟩) ⟨2027, 1, 3⟩ = nein ∧ entstandenAm (some ⟨2027, 1, 4⟩) ⟨2027, 1, 4⟩ = ja ∧ entstandenAm none ⟨2027, 1, 4⟩ = offen ∧
    anfall ⟨2027, 2, 1⟩ none = ⟨2027, 2, 1⟩ ∧ anfall ⟨2027, 2, 1⟩ (some ⟨2027, 3, 1⟩) = ⟨2027, 3, 1⟩ ∧
    hinterbliebenenAnfallNachRentner ⟨2027, 12, 31⟩ = ⟨2028, 1, 1⟩ ∧
    waisenAntragFuerBeide ja ja = ja ∧ waisenAntragFuerBeide nein ja = nein ∧ waisenAntragFuerBeide ja nein = nein ∧ waisenAntragFuerBeide offen ja = offen := by decide +kernel

theorem bkuvg_verschollen_beispiele :
    verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 1⟩ ja nein = nein ∧ verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ ja nein = ja ∧
    verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ ja ja = nein ∧ verschollen ⟨2025, 6, 1⟩ ⟨2026, 6, 2⟩ offen nein = offen ∧
    alsTotZuBehandeln false ja = ja ∧ alsTotZuBehandeln false nein = nein ∧ alsTotZuBehandeln true nein = ja ∧
    todestag (some ⟨2027, 1, 1⟩) ⟨2025, 6, 1⟩ none = some ⟨2026, 6, 2⟩ ∧
    todestag (some ⟨2025, 8, 1⟩) ⟨2025, 6, 1⟩ (some ⟨2025, 7, 1⟩) = some ⟨2025, 7, 1⟩ ∧ todestag none ⟨2025, 6, 1⟩ none = none := by decide +kernel

theorem bkuvg_ruhen_beispiele :
    ruhtAm ⟨2027, 3, 5⟩ (some ⟨2027, 4, 5⟩) ⟨2027, 3, 4⟩ = false ∧ ruhtAm ⟨2027, 3, 5⟩ (some ⟨2027, 4, 5⟩) ⟨2027, 3, 5⟩ = true ∧
    ruhtAm ⟨2027, 3, 5⟩ (some ⟨2027, 4, 5⟩) ⟨2027, 4, 4⟩ = true ∧ ruhtAm ⟨2027, 3, 5⟩ (some ⟨2027, 4, 5⟩) ⟨2027, 4, 5⟩ = false := by decide +kernel

/-- Die Erhöhung wirkt für Waisenrenten höchstens drei Monate zurück, für Versehrtenrenten erst ab der Anmeldung; die Herabsetzung wegen Besserung wirkt erst mit Ende des Folgemonats der Zustellung. -/
theorem bkuvg_erhoehung_drei_monate :
    erhoehungWirkt .versehrtenrenteNeu ⟨2027, 1, 1⟩ ⟨2027, 8, 1⟩ ⟨2027, 5, 1⟩ = ⟨2027, 8, 1⟩ ∧
    erhoehungWirkt .waisenrente ⟨2027, 1, 1⟩ ⟨2027, 8, 1⟩ ⟨2027, 5, 1⟩ = ⟨2027, 5, 1⟩ ∧
    erhoehungWirkt .witwenrenteKrankheit ⟨2027, 6, 1⟩ ⟨2027, 8, 1⟩ ⟨2027, 5, 1⟩ = ⟨2027, 6, 1⟩ ∧
    erhoehungWirkt .kinderzuschuss ⟨2027, 5, 1⟩ ⟨2027, 8, 1⟩ ⟨2027, 5, 1⟩ = ⟨2027, 5, 1⟩ ∧
    herabsetzungWirkt true ⟨2027, 1, 10⟩ ⟨2026, 12, 3⟩ = ⟨2027, 2, 28⟩ ∧ herabsetzungWirkt false ⟨2027, 1, 10⟩ ⟨2027, 4, 3⟩ = ⟨2027, 4, 30⟩ := by decide +kernel

theorem bkuvg_herstellung_beispiele :
    herzustellen true true ja ja nein = ja ∧ herzustellen true true ja nein ja = ja ∧ herzustellen true true ja nein nein = nein ∧
    herzustellen false true ja ja ja = nein ∧ herzustellen true false ja ja ja = nein ∧ herzustellen true true offen ja nein = offen := by decide

end AustrianLawLean.BKUVG.Leistungsbeginn
