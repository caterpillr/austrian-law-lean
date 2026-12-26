import AustrianLawLean.FSVG.Einkauf
import AustrianLawLean.FSVG.Pflichtversicherung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Einbeziehung in die Versicherung und Übergangsrecht (§§ 4, 12, 17, 18, 25, 27, 33 FSVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Freiberuflichen-Sozialversicherungsgesetz,
BGBl. Nr. 624/1978, Gesetzesnummer 10008423: § 4 (`NOR12112663`), § 12 (`NOR40021899`), § 17 (`NOR40210493`), § 18
(`NOR12098454`), § 25 (`NOR40146610`), § 27 (`NOR40146612`), § 33 (`NOR40146625`).

Zitate:
* **§ 4 Abs 1 FSVG:** „Bezieher einer Pension aus der Pensionsversicherung nach § 2 unterliegen der Pflichtversicherung in
  der Krankenversicherung nur,“; „wenn der Pensionsbezug im wesentlichen auf eine Erwerbstätigkeit“.
* **§ 12 Abs 1 FSVG:** „bei Männern der Betrag von 977,45 Euro, bei Frauen der Betrag von 684,21 Euro heranzuziehen.“
* **§ 12 Abs 2 FSVG:** „gilt als der für die Ermittlung der Bemessungsgrundlage heranzuziehende Betrag nur jener Teil des
  Betrages nach Abs. 1, der dem Ausmaß des herabgesetzten Beitrages verhältnismäßig entspricht.“
* **§ 17 Abs 1 FSVG:** „haben sich innerhalb von sechs Monaten nach ihrer Einbeziehung bei der Sozialversicherungsanstalt
  der Selbständigen anzumelden und den für die Feststellung der Beitragsgrundlage maßgebenden rechtskräftigen
  Einkommensteuerbescheid vorzulegen.“
* **§ 17 Abs 2 FSVG:** „haben innerhalb von zwei Monaten nach Einbeziehung in die Pflichtversicherung dem zuständigen
  Versicherungsträger Verzeichnisse aller ihrer Mitglieder“.
* **§ 18 Abs 1 FSVG:** „können den Versicherungsvertrag innerhalb von sechs Monaten nach dem Eintritt der
  Pflichtversicherung zum Ablauf des auf die Aufkündigung folgenden Kalendermonates aufkündigen. Für den Zeitraum nach
  dem Erlöschen des Versicherungsvertrages bereits entrichtete Versicherungsbeiträge (Prämien) sind vom
  Versicherungsunternehmen nicht zu erstatten.“
* **§ 18 Abs 2 FSVG:** „Diese Rücklage ist in den folgenden Geschäftsjahren mit einem Teilbetrag von 20 v. H.
  gewinnerhöhend (verlustmindernd) aufzulösen.“
* **§ 25 Abs 2 FSVG:** „bleiben als Pensionisten in der Krankenversicherung pflichtversichert.“
* **§ 25 Abs 3 FSVG:** „vor dem 1. August 1996 das 50. Lebensjahr vollendet haben“; „Der Antrag muß bis längstens
  1. August 1997 bei der Sozialversicherungsanstalt der gewerblichen Wirtschaft gestellt werden.“
* **§ 27 Abs 3 FSVG:** „ist auf Personen, die am 31.Dezember 1997 auf Grund dieser Bestimmung von der Pflichtversicherung
  in der Pensionsversicherung ausgenommen waren, weiterhin anzuwenden.“
* **§ 16 FSVG in der Fassung BGBl. Nr. 114/1986** (`NOR12098452`, gelesen in der Fassung vom 1. Juni 1997): „in den Fällen
  der Z. 2 für die Dauer der bestehenden Weiterversicherung“.
* **§ 33 Abs 4 FSVG:** „jene ZiviltechnikerInnen ausgenommen, die am 1. Jänner 2013 bereits Anspruch auf eine Eigenpension
  nach dem Statut der Wohlfahrtseinrichtungen haben.“
* **§ 33 Abs 5 FSVG:** „Ein solcher Antrag muss bis zum Ablauf des jeweiligen Beitragsjahres, spätestens aber bis zum
  Stichtag (§ 113 Abs. 2 GSVG), gestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 4 in der geltenden Fassung seit 1. Jänner 1998 (§ 26); vorher nannte Abs 1 Z 1 „§ 2 Abs. 1 Z. 1 bis 3“
(`NOR12098438`, gelesen in der Fassung vom 1. Juni 1997; eine frühere Fassung führt das RIS nicht). § 12 in der
geltenden Fassung seit 1. Jänner 2002 (§ 28; vorher Schillingbeträge 13 450 und 9 415). § 17 Abs 1 lautet seit 1980
gleich (`NOR40259172`, `NOR12098453`, `NOR40210493`, abgesehen vom Namen der Anstalt); § 18 ist seit 1979
unverändert. § 25 gilt seit 1. August 1996, § 27 seit 1. Jänner 1998 bzw. 2000, § 33 seit 1. Jänner 2013.

## Rechtsprechung

VwGH, Justiz und VfGH, Abfragen `ris.py judikatur` zu `"FSVG §4"`, `"FSVG §12"`, `"FSVG §18"`, `"FSVG §25"`,
`"FSVG §27"`, `"FSVG §33"` (26. Dezember 2026): keine Rechtssätze.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 18 Abs 1 Satz 2 sagt, im Voraus bezahlte Prämien für die Zeit nach dem Erlöschen „sind vom Versicherungsunternehmen
  nicht zu erstatten“. Das Modell folgt dem Wortlaut; ob daneben Bereicherungsrecht greift, sagt es nicht.
* § 17 Abs 1 nennt keine Regel, ob sich das Ende der sechs Monate an einem arbeitsfreien Tag verschiebt. Das Modell
  rechnet beide Enden (Lesart).

## Befunde

* **Prämien verfallen (`praemien_nie_erstattet`):** Wer nach § 18 kündigt, bekommt im Voraus bezahlte Prämien für die
  Zeit nach dem Erlöschen nach dem Wortlaut nicht zurück, gleich wie viel.
* **Ziviltechniker mit Eigenpension 2013 bleiben ausgenommen (`eigenpension2013_schlaegt_offen`):** § 33 Abs 4 nimmt sie von
  der Pensionsversicherung aus, auch wenn die übrigen Voraussetzungen offen sind; an `FSVG.Pflichtversicherung.pv` allein
  ist das nicht abzulesen.
* **Der alte § 16 wirkt fort (`alt16_z2_endet_mit_weiterversicherung`):** Wer 1997 wegen Weiterversicherung nach dem ASVG
  befreit war, bleibt es nur, solange diese Weiterversicherung besteht; die Befreiung wegen des Alters bleibt.

**Annahmen:** (1) Beträge in Cent, Rundung nicht geregelt: abgerundet (Lesart). (2) Der Aufwertungsfaktor nach § 47 GSVG
ist eine Eingabe in Tausendstel. (3) Ob das 50. Lebensjahr vor dem 1. August 1996 vollendet war, ist eine Eingabe.
(4) Kalender und Verschiebungsregel der Fristen sind Parameter; die Tageszählung beginnt 2000, für frühere
Ereignisse geben die Fristfunktionen keine Antwort (`none` bzw. `offen`).

## Nicht modelliert

* § 4 Abs 2 und 3 (Aufwand und Einbehalt nach § 29 GSVG).
* § 11 (Ersatzzeiten), § 19 (Beitragsgrundlage zu Beginn) und § 33 Abs 6 (§ 25 Abs 6a GSVG): Verweise auf GSVG-Regeln.
* Die Höhe der vorläufigen Beitragsgrundlage nach § 33 Abs 5 (§ 25a GSVG).
* @nicht-modelliert 10008423/p4/abs2: Ermittlung des Aufwandes nach § 29 Abs 1 GSVG.
* @nicht-modelliert 10008423/p4/abs3: Einbehalt nach § 29 Abs 2 GSVG.
* @nicht-modelliert 10008423/p25/abs1: Inkrafttreten.
* @nicht-modelliert 10008423/p27/abs1: Inkrafttreten.
* @nicht-modelliert 10008423/p27/abs2: Außerkrafttreten des § 16.
* @nicht-modelliert 10008423/p33/abs6: Anwendung des § 25 Abs 6a GSVG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 12, 17, 18, 25, 27, 33 FSVG | `praemien_nie_erstattet`, `eigenpension2013_schlaegt_offen`, `bemessungHerabgesetzt_hoechstens_voll`

namespace AustrianLawLean.FSVG.Einbeziehung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Fristfunktion Regel Ende kalender2026)
open AustrianLawLean.FSVG.Einkauf (Geschlecht)

/-! ## § 12: Beitragsgrundlage für eingekaufte Zeiten -/

/-- § 12 Abs 1: der Betrag (Cent) für Beitragszeiten nach § 20, vor der Aufwertung. `none` für Zeiten vor dem
    1. Jänner 2002 (dort Schillingbeträge, nicht gerechnet).
    @key 10008423/p12/abs1 -/
def bemessungsbetrag (g : Geschlecht) (tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨2002, 1, 1⟩ then none
  else some (match g with | .mann => 97745 | .frau => 68421)

/-- § 12 Abs 1, beide Seiten der Grenze und beide Beträge. -/
theorem bemessungsbetrag_beispiele :
    bemessungsbetrag .mann ⟨2002, 1, 1⟩ = some 97745 ∧ bemessungsbetrag .frau ⟨2026, 12, 26⟩ = some 68421 ∧
    bemessungsbetrag .mann ⟨2001, 12, 31⟩ = none := by decide

/-- § 12 Abs 1 Satz 2: Aufwertung mit dem für 1979 festgestellten Aufwertungsfaktor (§ 47 GSVG), als Eingabe in
    Tausendstel; Cent abgerundet (Lesart).
    @key 10008423/p12/abs1 -/
def aufgewertet (betragCent faktorTausendstel : Nat) : Nat := betragCent * faktorTausendstel / 1000

/-- § 12 Abs 1 Satz 2, Beispiele: Faktor 1,000 ändert nichts, Faktor 1,500 ergibt das Anderthalbfache. -/
theorem aufgewertet_beispiele : aufgewertet 97745 1000 = 97745 ∧ aufgewertet 97745 1500 = 146617 := by decide

/-- § 12 Abs 2: Wurden die Beiträge nach § 20 Abs 9 herabgesetzt, gilt nur der Teil des Betrags nach Abs 1, der dem
    Ausmaß des herabgesetzten Beitrags verhältnismäßig entspricht (Verhältnis zum vollen Monatsbetrag des § 20 Abs 5,
    Lesart). `none`, wenn der Beitrag nicht im Rahmen des § 20 Abs 9 liegt (`Einkauf.haerteZulaessig`).
    @key 10008423/p12/abs2 -/
def bemessungHerabgesetzt (g : Geschlecht) (abs1Cent beitragCent : Nat) : Option Nat :=
  if Einkauf.haerteZulaessig g beitragCent then some (abs1Cent * beitragCent / Einkauf.monatsbetrag g) else none

/-- § 12 Abs 2, Beispiele: voller Beitrag ergibt den vollen Betrag, halber Beitrag die Hälfte (abgerundet), außerhalb
    des Rahmens keine Antwort. -/
theorem bemessungHerabgesetzt_beispiele :
    bemessungHerabgesetzt .mann 97745 8554 = some 97745 ∧ bemessungHerabgesetzt .mann 97745 4277 = some 48872 ∧
    bemessungHerabgesetzt .mann 97745 8555 = none ∧ bemessungHerabgesetzt .frau 68421 100 = none := by decide

/-- § 12 Abs 2: Der herabgesetzte Betrag ist nie höher als der Betrag nach Abs 1 (für jeden Betrag und jeden Beitrag im
    Rahmen). -/
theorem bemessungHerabgesetzt_hoechstens_voll (g : Geschlecht) (a b r : Nat)
    (h : bemessungHerabgesetzt g a b = some r) : r ≤ a := by
  unfold bemessungHerabgesetzt at h
  split at h
  · rename_i hz
    simp only [Option.some.injEq] at h
    have hb : b ≤ Einkauf.monatsbetrag g := by
      simp only [Einkauf.haerteZulaessig, decide_eq_true_eq] at hz
      exact hz.2
    subst h
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm (Einkauf.monatsbetrag g)]; exact Nat.mul_le_mul_left a hb)
  · contradiction

example : ∀ r, bemessungHerabgesetzt .mann 97745 4277 = some r → r ≤ 97745 :=
  fun _ h => bemessungHerabgesetzt_hoechstens_voll .mann 97745 4277 _ h

/-! ## § 17: erstmalige Meldungen -/

/-- Hilfsfunktion: Ende einer Meldefrist von `monate` Monaten. Das Gesetz sagt nichts über eine Verschiebung an einem
    arbeitsfreien Tag: Das Ergebnis reicht vom rechnerischen Ende bis zum nach der gewählten Regel verschobenen
    (Lesart). `none` für Einbeziehungen vor dem 1. Jänner 2000 (Tageszählung). -/
def meldeEnde (k : Fristkalender) (r : Regel) (monate : Nat) (einbeziehung : Datum) : Option Ende :=
  if Datum.lt einbeziehung ⟨2000, 1, 1⟩ then none
  else
    let t := (einbeziehung.plusMonate monate).toTag
    some (Ende.aus t ((Fristfunktion.ende (.handlung r) k t).spaet))

/-- § 17 Abs 1: Ende der sechs Monate für die Anmeldung samt Vorlage des Einkommensteuerbescheids.
    @key 10008423/p17/abs1 -/
def anmeldeEnde (k : Fristkalender) (r : Regel) (einbeziehung : Datum) : Option Ende := meldeEnde k r 6 einbeziehung

/-- § 17 Abs 2: Ende der zwei Monate für die Verzeichnisse der Kammern.
    @key 10008423/p17/abs2 -/
def verzeichnisEnde (k : Fristkalender) (r : Regel) (einbeziehung : Datum) : Option Ende := meldeEnde k r 2 einbeziehung

/-- § 17 Abs 1: Ist die Anmeldung am Tag `tag` rechtzeitig? `offen` auch für Einbeziehungen vor 2000. -/
def anmeldungRechtzeitig (k : Fristkalender) (r : Regel) (einbeziehung tag : Datum) : Wertung :=
  match anmeldeEnde k r einbeziehung with
  | some e => if Datum.lt tag ⟨2000, 1, 1⟩ then .offen else e.rechtzeitig tag.toTag
  | none => .offen

/-- § 17 Abs 2: Ist das Verzeichnis am Tag `tag` rechtzeitig übergeben? -/
def verzeichnisRechtzeitig (k : Fristkalender) (r : Regel) (einbeziehung tag : Datum) : Wertung :=
  match verzeichnisEnde k r einbeziehung with
  | some e => if Datum.lt tag ⟨2000, 1, 1⟩ then .offen else e.rechtzeitig tag.toTag
  | none => .offen

/-- § 17 Abs 1, Grenzfall mit Feiertag: Einbeziehung am 15. Februar 2026, sechs Monate später ist der 15. August 2026
    (Samstag, Mariä Himmelfahrt). Bis dahin rechtzeitig, am 17. August (Montag) offen, am 18. August verspätet. -/
theorem anmeldung_feiertag_grenze :
    anmeldungRechtzeitig kalender2026 .avg33 ⟨2026, 2, 15⟩ ⟨2026, 8, 15⟩ = .ja ∧
    anmeldungRechtzeitig kalender2026 .avg33 ⟨2026, 2, 15⟩ ⟨2026, 8, 17⟩ = .offen ∧
    anmeldungRechtzeitig kalender2026 .avg33 ⟨2026, 2, 15⟩ ⟨2026, 8, 18⟩ = .nein := by decide +kernel

/-- § 17 Abs 2: Grenzfall an einem Werktag: Einbeziehung am 1. April 2026, die Verzeichnisse sind bis 1. Juni 2026
    (Montag) rechtzeitig. Für eine Einbeziehung vor 2000 antwortet das Modell `offen`. -/
theorem verzeichnis_beispiel :
    verzeichnisRechtzeitig kalender2026 .avg33 ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = .ja ∧
    verzeichnisRechtzeitig kalender2026 .avg33 ⟨2026, 4, 1⟩ ⟨2026, 6, 2⟩ = .nein ∧
    verzeichnisRechtzeitig kalender2026 .avg33 ⟨1999, 4, 1⟩ ⟨1999, 6, 1⟩ = .offen ∧
    anmeldungRechtzeitig kalender2026 .avg33 ⟨1999, 4, 1⟩ ⟨1999, 6, 1⟩ = .offen := by
  decide +kernel

/-! ## § 18: Kündigung privater Versicherungsverträge -/

/-- Lage einer einbezogenen Person mit privatem Versicherungsvertrag. -/
structure Vertragslage where
  /-- Die Person wird in die Kranken- oder Unfallversicherung nach dem FSVG einbezogen. -/
  einbezogenKvUv : Bool
  /-- Beim Eintritt der Pflichtversicherung bestand der Vertrag: Kranken- oder Unfallversicherung unter Einschluss der
      Arbeitsunfälle. -/
  vertragKvOderUvMitArbeitsunfall : Bool

/-- § 18 Abs 1 Satz 1: Besteht das Kündigungsrecht?
    @key 10008423/p18/abs1/satz1 -/
def kuendigungsrecht (l : Vertragslage) : Bool := l.einbezogenKvUv && l.vertragKvOderUvMitArbeitsunfall

/-- § 18 Abs 1 Satz 1: Wann erlischt der Vertrag? Zum Ablauf des auf die Aufkündigung folgenden Kalendermonats.
    @key 10008423/p18/abs1/satz1 -/
def vertragsende (kuendigung : Datum) : Datum :=
  FSVG.Beitrag.monatsletzter (FSVG.Beitrag.folgemonatserster kuendigung)

/-- § 18 Abs 1 Satz 1, Beispiele: Kündigung am 31. Jänner 2026 wirkt zum 28. Februar 2026, am 1. Dezember 2026 zum
    31. Jänner 2027. -/
theorem vertragsende_beispiele :
    vertragsende ⟨2026, 1, 31⟩ = ⟨2026, 2, 28⟩ ∧ vertragsende ⟨2026, 12, 1⟩ = ⟨2027, 1, 31⟩ := by decide +kernel

/-- § 18 Abs 1 Satz 1: Ist die Kündigung innerhalb von sechs Monaten nach dem Eintritt der Pflichtversicherung erklärt?
    Eine Erklärungsfrist des Vertragsrechts; die Regel ist die des Zivilrechts (Parameter `r`, etwa `Regel.zivilrecht`).
    `offen` für einen Eintritt vor dem 1. Jänner 2000 (Tageszählung).
    @key 10008423/p18/abs1/satz1 -/
def kuendigungRechtzeitig (k : Fristkalender) (r : Regel) (eintritt kuendigung : Datum) : Wertung :=
  if Datum.lt eintritt ⟨2000, 1, 1⟩ || Datum.lt kuendigung ⟨2000, 1, 1⟩ then .offen
  else (Fristfunktion.ende (.handlung r) k (eintritt.plusMonate 6).toTag).rechtzeitig kuendigung.toTag

/-- § 18 Abs 1: Sechs Monate nach dem 15. Februar 2026 ist der 15. August 2026 (Samstag, Feiertag); nach der Regel des
    Zivilrechts ist die Kündigung am 17. August noch rechtzeitig, am 18. nicht. -/
theorem kuendigung_feiertag_grenze :
    kuendigungRechtzeitig kalender2026 Regel.zivilrecht ⟨2026, 2, 15⟩ ⟨2026, 8, 17⟩ = .ja ∧
    kuendigungRechtzeitig kalender2026 Regel.zivilrecht ⟨2026, 2, 15⟩ ⟨2026, 8, 18⟩ = .nein ∧
    kuendigungRechtzeitig kalender2026 Regel.zivilrecht ⟨1999, 2, 15⟩ ⟨1999, 3, 1⟩ = .offen := by
  decide +kernel

/-- § 18 Abs 1 Satz 2: im Voraus bezahlte Prämien für die Zeit nach dem Erlöschen, die erstattet werden (Cent).
    @key 10008423/p18/abs1/satz2 -/
def praemienErstattung (_bezahltFuerDanachCent : Nat) : Nat := 0

/-- § 18 Abs 1 Satz 2: Gleich wie viel im Voraus bezahlt wurde, erstattet wird nichts; eine Million Cent und null Cent
    ergeben dasselbe.
    @key 10008423/p18/abs1/satz2 -/
theorem praemien_nie_erstattet (a b : Nat) : praemienErstattung a = praemienErstattung b ∧ praemienErstattung a = 0 :=
  ⟨rfl, rfl⟩

example : praemienErstattung 1000000 = 0 := (praemien_nie_erstattet 1000000 0).2

/-- § 18 Abs 1 Satz 3: Verlangt das Versicherungsunternehmen den Nachweis, ist der Bestand der Pflichtversicherung
    nachzuweisen.
    @key 10008423/p18/abs1/satz3 -/
def nachweisPflicht (verlangt : Bool) : Bool := verlangt

/-- § 18 Abs 2: Auflösung der Sonderrücklage des Versicherers im `jahr`-ten folgenden Geschäftsjahr, jeweils 20 v. H.
    (Cent abgerundet, Lesart); nach dem fünften Jahr nichts mehr.
    @key 10008423/p18/abs2 -/
def aufloesung (ruecklageCent jahr : Nat) : Nat :=
  if 1 ≤ jahr ∧ jahr ≤ 5 then ruecklageCent * 20 / 100 else 0

/-- § 18 Abs 2: Beispiele: je 200,00 Euro aus 1 000,00 Euro in den Jahren 1 bis 5, im Jahr 6 nichts. -/
theorem aufloesung_beispiele :
    aufloesung 100000 1 = 20000 ∧ aufloesung 100000 5 = 20000 ∧ aufloesung 100000 6 = 0 ∧ aufloesung 100000 0 = 0 := by
  decide

/-- § 18 Abs 2: In den fünf Jahren wird zusammen nie mehr aufgelöst als die Rücklage. -/
theorem aufloesung_hoechstens_ruecklage (r : Nat) :
    aufloesung r 1 + aufloesung r 2 + aufloesung r 3 + aufloesung r 4 + aufloesung r 5 ≤ r := by
  simp [aufloesung]
  omega

example : aufloesung 99999 1 + aufloesung 99999 2 + aufloesung 99999 3 + aufloesung 99999 4 + aufloesung 99999 5
    ≤ 99999 := aufloesung_hoechstens_ruecklage 99999

/-! ## § 4 und § 25 Abs 2: Krankenversicherung der Pensionisten -/

/-- § 4 Abs 1 Z 1: die höchste Ziffer des § 2 Abs 1 GSVG, die an dem Tag zählt: ab 1. Jänner 1998 „Z 1 bis 4“, in
    der Fassung davor „Z 1 bis 3“ (ab 1. August 1996 gelesen); davor `none`. -/
def gsvgZifferMax (tag : Datum) : Option Nat :=
  if Datum.lt tag ⟨1996, 8, 1⟩ then none
  else if Datum.lt tag ⟨1998, 1, 1⟩ then some 3 else some 4

/-- § 4 Abs 1 Z 1: die Grenzen der beiden Fassungen. -/
theorem gsvgZiffer_grenzen :
    gsvgZifferMax ⟨1996, 7, 31⟩ = none ∧ gsvgZifferMax ⟨1996, 8, 1⟩ = some 3 ∧
    gsvgZifferMax ⟨1997, 12, 31⟩ = some 3 ∧ gsvgZifferMax ⟨1998, 1, 1⟩ = some 4 := by decide

/-- Lage eines Beziehers einer Pension aus der Pensionsversicherung nach § 2. -/
structure Pensionist where
  /-- Die Ziffer des § 2 Abs 1 GSVG, auf deren Erwerbstätigkeit der Pensionsbezug im Wesentlichen zurückgeht
      (`none`: keine davon). -/
  gsvgZiffer : Option Nat
  /-- „im wesentlichen“: ob der Bezug auf diese Erwerbstätigkeit zurückgeht. -/
  imWesentlichen : Wertung := .offen
  /-- § 4 Abs 1 Z 2: Für die Personengruppe ist die Krankenversicherung durch Verordnung begründet worden oder wäre es
      bei früherem Wirksamkeitsbeginn. -/
  verordnung : Wertung := .offen
  /-- § 25 Abs 2: am 31. Juli 1996 nach den damaligen Vorschriften als Pensionist krankenversichert. -/
  versichert1996 : Bool

/-- § 4 Abs 1 und § 25 Abs 2: Unterliegt die Person als Pensionist der Krankenversicherung? Die Weitergeltung 1996 geht
    vor; sonst genügt Z 1 oder Z 2.
    @key 10008423/p4/abs1
    @key 10008423/p25/abs2 -/
def kvPensionist (p : Pensionist) (tag : Datum) : Option Wertung :=
  if p.versichert1996 then some .ja
  else (gsvgZifferMax tag).map (fun m =>
    let z1 : Wertung := match p.gsvgZiffer with
      | some z => Wertung.und (Wertung.ofBool (decide (1 ≤ z ∧ z ≤ m))) p.imWesentlichen
      | none => .nein
    Wertung.oder z1 p.verordnung)

/-- § 4 Abs 1: Beispiele für jeden Ausgang (Lage heute). -/
theorem kvPensionist_beispiele :
    kvPensionist ⟨some 4, .ja, .nein, false⟩ ⟨2026, 12, 26⟩ = some .ja ∧
    kvPensionist ⟨some 4, .ja, .nein, false⟩ ⟨1997, 6, 1⟩ = some .nein ∧
    kvPensionist ⟨some 3, .ja, .nein, false⟩ ⟨1997, 6, 1⟩ = some .ja ∧
    kvPensionist ⟨none, .ja, .ja, false⟩ ⟨2026, 12, 26⟩ = some .ja ∧
    kvPensionist ⟨none, .ja, .offen, false⟩ ⟨2026, 12, 26⟩ = some .offen ∧
    kvPensionist ⟨none, .ja, .nein, true⟩ ⟨2026, 12, 26⟩ = some .ja ∧
    kvPensionist ⟨some 4, .ja, .ja, false⟩ ⟨1990, 1, 1⟩ = none := by decide

/-! ## § 25 Abs 3: Befreiung von Hinterbliebenen -/

/-- § 25 Abs 3: Hinterbliebene mit Versorgungsgenuss aus einer Beschäftigung nach § 5 Z 2, für die die Ausnahme 1996
    wegfiel, sind auf Antrag zu befreien, wenn sie vor dem 1. August 1996 das 50. Lebensjahr vollendet haben oder nach
    dem ASVG weiterversichert sind. Der Antrag muss bis längstens 1. August 1997 gestellt sein; ohne Antrag
    (`none`) keine Befreiung.
    @key 10008423/p25/abs3 -/
def befreiung25 (versorgungsgenuss vor50 weiterversichert : Bool) (antrag : Option Datum) : Bool :=
  versorgungsgenuss && (vor50 || weiterversichert) &&
    (match antrag with
     | some a => Datum.le a ⟨1997, 8, 1⟩
     | none => false)

/-- § 25 Abs 3, beide Seiten der Antragsfrist (1. August 1997, ein Freitag). -/
theorem befreiung25_grenze :
    befreiung25 true true false (some ⟨1997, 8, 1⟩) = true ∧ befreiung25 true true false (some ⟨1997, 8, 2⟩) = false ∧
    befreiung25 true false true (some ⟨1997, 1, 1⟩) = true ∧ befreiung25 true false false (some ⟨1997, 1, 1⟩) = false ∧
    befreiung25 false true true (some ⟨1997, 1, 1⟩) = false ∧ befreiung25 true true true none = false := by decide

/-! ## § 27 Abs 3 und § 33 Abs 4: fortwirkende Ausnahmen von der Pensionsversicherung -/

/-- Grund der Befreiung nach § 16 FSVG in der Fassung BGBl. Nr. 114/1986 am 31. Dezember 1997. -/
inductive Befreiung16 where
  /-- Am 31. Dezember 1997 nicht befreit. -/
  | keine
  /-- Z 1: wegen Vollendung des 50. Lebensjahres. -/
  | alter
  /-- Z 2: wegen Weiterversicherung nach dem ASVG; `besteht`: ob diese heute noch besteht. -/
  | weiterversicherung (besteht : Bool)
  deriving DecidableEq, Repr

/-- § 27 Abs 3: Wirkt die alte Befreiung fort? In den Fällen der Z 2 nur für die Dauer der bestehenden
    Weiterversicherung.
    @key 10008423/p27/abs3 -/
def befreit16 : Befreiung16 → Bool
  | .keine => false
  | .alter => true
  | .weiterversicherung b => b

/-- § 33 Abs 4 und § 27 Abs 3 zusammen mit § 2 und § 5: Pflicht zur Pensionsversicherung. Die Ausnahme des § 33 Abs 4
    gilt nur für Ziviltechniker mit Anspruch auf eine Eigenpension am 1. Jänner 2013. Feststehende Ausschlüsse gehen der
    offenen Wertung des § 2 vor.
    @key 10008423/p33/abs4
    @key 10008423/p27/abs3 -/
def pvMitUebergang (l : Pflichtversicherung.Lage) (eigenpension2013 : Bool) (alt : Befreiung16) :
    Pflichtversicherung.Pflicht :=
  if (l.gruppe == .ziviltechniker && eigenpension2013) || befreit16 alt then .nichtVersichert
  else Pflichtversicherung.pv l

/-- § 33 Abs 4: Für Ziviltechniker mit Eigenpension 2013 ist das Ergebnis „nicht versichert“, gleich was die übrigen
    Angaben sind (auch bei offener Freiberuflichkeit). -/
theorem eigenpension2013_schlaegt_offen (l : Pflichtversicherung.Lage) (h : l.gruppe = .ziviltechniker)
    (alt : Befreiung16) : pvMitUebergang l true alt = .nichtVersichert := by
  simp [pvMitUebergang, h]

/-- § 33 Abs 4: Bei Ärzten, Apothekern und Patentanwälten ändert die Eigenpension nichts. -/
theorem eigenpension_nur_ziviltechniker (l : Pflichtversicherung.Lage) (h : l.gruppe ≠ .ziviltechniker) (e : Bool) :
    pvMitUebergang l e .keine = Pflichtversicherung.pv l := by
  have h' : (l.gruppe == .ziviltechniker) = false := by simp [h]
  simp [pvMitUebergang, h', befreit16]

/-- § 27 Abs 3 mit § 16 Z 2 alt: Besteht die Weiterversicherung nicht mehr, gilt wieder § 2 mit § 5. -/
theorem alt16_z2_endet_mit_weiterversicherung (l : Pflichtversicherung.Lage) :
    pvMitUebergang l false (.weiterversicherung false) = Pflichtversicherung.pv l ∧
    pvMitUebergang l false (.weiterversicherung true) = .nichtVersichert ∧
    pvMitUebergang l false .alter = .nichtVersichert := by
  simp [pvMitUebergang, befreit16]

example : pvMitUebergang { Pflichtversicherung.musterApotheker with gruppe := .ziviltechniker } true .keine =
    .nichtVersichert := eigenpension2013_schlaegt_offen _ rfl _
example : pvMitUebergang Pflichtversicherung.musterApotheker true .keine = .pflichtversichert := by decide
example : pvMitUebergang { Pflichtversicherung.musterApotheker with gruppe := .ziviltechniker } false .keine =
    .pflichtversichert := by decide

/-! ## § 33 Abs 5: vorläufige Beitragsgrundlage 2013 bis 2015 -/

/-- § 33 Abs 5 Satz 3: Ist der Antrag, die vorläufige Beitragsgrundlage aus den Einkünften 2010 bis 2012 zu ermitteln,
    rechtzeitig? Bis zum Ablauf des Beitragsjahres, spätestens aber bis zum Stichtag (§ 113 Abs 2 GSVG): das frühere der
    beiden (Lesart); `none` für andere Jahre als 2013 bis 2015. Der 31. Dezember war in diesen Jahren ein Werktag.
    @key 10008423/p33/abs5 -/
def antragVorlaeufigRechtzeitig (beitragsjahr : Nat) (antrag : Datum) (stichtag : Option Datum) : Option Bool :=
  if 2013 ≤ beitragsjahr ∧ beitragsjahr ≤ 2015 then
    let jahresende : Datum := ⟨beitragsjahr, 12, 31⟩
    let ende := match stichtag with
      | some s => if Datum.lt s jahresende then s else jahresende
      | none => jahresende
    some (Datum.le antrag ende)
  else none

/-- § 33 Abs 5, Grenzen: Jahresende, früherer Stichtag, anderes Jahr. -/
theorem antrag_vorlaeufig_grenzen :
    antragVorlaeufigRechtzeitig 2013 ⟨2013, 12, 31⟩ none = some true ∧
    antragVorlaeufigRechtzeitig 2013 ⟨2014, 1, 1⟩ none = some false ∧
    antragVorlaeufigRechtzeitig 2015 ⟨2015, 7, 1⟩ (some ⟨2015, 6, 1⟩) = some false ∧
    antragVorlaeufigRechtzeitig 2015 ⟨2015, 6, 1⟩ (some ⟨2015, 6, 1⟩) = some true ∧
    antragVorlaeufigRechtzeitig 2016 ⟨2016, 1, 1⟩ none = none := by decide

end AustrianLawLean.FSVG.Einbeziehung
