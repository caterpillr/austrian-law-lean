import AustrianLawLean.FSVG.Beitrag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Nachträglicher Einkauf von Versicherungszeiten (§ 20 FSVG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Freiberuflichen-Sozialversicherungsgesetz, Gesetzesnummer
10008423: § 20 (`NOR40210494`).

Zitate:
* **§ 20 Abs 1 Satz 1 und 4 bis 7 FSVG:** „Personen, die im Zeitpunkt des Inkrafttretens einer Verordnung nach § 2 Abs. 2 die
  Voraussetzungen für den Eintritt der Pflichtversicherung in der Pensionsversicherung erfüllen, können auf Antrag nach Maßgabe
  der Bestimmungen der Abs. 2 bis 13 für die nach dem 31. Dezember 1957 und vor dem Zeitpunkt ihrer Einbeziehung gelegenen Zeiten
  durch Entrichtung von Beiträgen für den eigenen Versicherungsverlauf wirksame Versicherungszeiten einkaufen.“ […] „Ausgeschlossen
  sind Personen, die im Zeitpunkt der Antragstellung 1. einen bescheidmäßig zuerkannten Anspruch auf eine monatlich wiederkehrende
  Geldleistung aus einer gesetzlichen Pensionsversicherung aus den Versicherungsfällen des Alters oder der geminderten
  Arbeitsfähigkeit oder der Erwerbsunfähigkeit mit Ausnahme der Ansprüche auf Knappschaftspension und Knappschaftssold oder nach
  einem Landessozialhilfegesetz haben oder 2. in einem öffentlich-rechtlichen oder privatrechtlichen Dienstverhältnis zu einer
  öffentlich-rechtlichen Körperschaft […] stehen, wenn ihnen aus ihrem Dienstverhältnis die Anwartschaft auf Ruhe- und
  Versorgungsgenüsse (Pensionen) zusteht, oder 3. in einem Dienstverhältnis zu einer internationalen Organisation mit Amtssitz in
  Österreich stehen, wenn ihnen aus diesem Dienstverhältnis die Anwartschaft auf regelmäßig wiederkehrende Ruhestands- bzw.
  Versorgungsleistungen zusteht […].“
* **§ 20 Abs 2 FSVG:** „Die Entrichtung von Beiträgen ist nur für die Gesamtzahl der vollen Kalendermonate solcher nach Abs. 1 in
  Betracht kommenden Zeiten zulässig, die nicht schon als Versicherungsmonate aus einer gesetzlichen Pensionsversicherung gelten
  und nach dem Kalenderjahr liegen, in dem der Antragsteller das 15. Lebensjahr vollendet hat.“
* **§ 20 Abs 3 FSVG:** „Der Antrag ist längstens innerhalb von zwei Jahren nach dem Zeitpunkt der Einbeziehung bei der
  Sozialversicherungsanstalt der Selbständigen einzubringen, die auch zur Durchführung des Einkaufes zuständig ist.“
* **§ 20 Abs 5 FSVG:** „Für jeden einzukaufenden Versicherungsmonat ist für Männer ein Betrag von 85,54 Euro, für Frauen ein
  Betrag von 59,88 Euro zu entrichten.“
* **§ 20 Abs 6 FSVG:** „Die Entrichtung hat in einem Betrag innerhalb von sechs Monaten ab der Rechtskraft des Bescheides über
  die Bewilligung des Einkaufes von Versicherungszeiten zu erfolgen. Wenn dem Antragsteller die Zahlung in einem Betrag nach
  seiner wirtschaftlichen Lage nicht zugemutet werden kann, hat der Versicherungsträger Teilzahlungen, und zwar höchstens 60
  aufeinanderfolgende Monatsraten, beginnend mit dem Kalendermonat, das der Zustellung des die Ratenzahlung bewilligenden
  Bescheides folgt, zuzulassen. Die Teilzahlungen sind jeweils am 20. des betreffenden Kalendermonates fällig.“
* **§ 20 Abs 7 Satz 1 und 2 FSVG:** „Die Versicherungszeiten gelten erst in dem Zeitpunkt als erworben, in dem der zu entrichtende
  Beitrag (der letzte Teilzahlungsbetrag) beim Versicherungsträger eingelangt ist. Der Versicherungsträger hat einen in diesem
  Zeitpunkt bereits bestehenden Leistungsanspruch unter Berücksichtigung der durch den Einkauf erworbenen Versicherungszeiten mit
  Wirksamkeit ab dem dem Einlangen des Beitrages (des letzten Teilzahlungsbetrages) folgenden Monatsersten neu festzustellen.“
* **§ 20 Abs 9 Satz 1 FSVG:** „In Fällen besonderer Härte kann der Bundesminister für soziale Verwaltung die monatlichen Beiträge
  nach Abs. 5 herabsetzen, jedoch nicht unter den Betrag eines Viertels dieser Monatsbeiträge.“
* **§ 20 Abs 10 Satz 1 und 2 FSVG:** „Bleibt der Versicherte, dem der Einkauf von Versicherungszeiten unter Einräumung von
  Teilzahlungen bewilligt worden ist, mit mehr als zwei aufeinanderfolgenden Monatsraten im Verzug, so erlischt die Bewilligung
  zum Einkauf. Die bereits entrichteten Monatsraten sind dem Versicherten vom Versicherungsträger zurückzuerstatten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "FSVG §20" --gericht Vwgh`: ein Rechtssatz (VwGH 12. 1. 1983, 81/13/0206, ECLI:AT:VWGH:1983:1981130206.X01) zu
EStG 1972 und FSVG § 20 Abs 1, nur als Normverweis gesehen, der Inhalt betrifft die Abzugsfähigkeit im Einkommensteuerrecht und
nicht das Modell. Keine Entscheidung zu den Fristen, Beträgen oder Raten.

## Spannungen

Keine aus Rechtsprechung oder Materialien belegt.

## Befunde

* **Die Einkaufssumme ist Monate mal Monatsbetrag, für Männer und Frauen verschieden (`einkaufssumme_beispiel`,
  `frauen_billiger`):** 120 Monate kosten einen Mann 10 264,80 Euro, eine Frau 7 185,60 Euro (Betrag nach Abs 5, ohne die Erhöhung
  nach Abs 8).
* **Härtefall (`haerte_zulaessig_gdw`):** Der herabgesetzte Monatsbetrag ist genau dann zulässig, wenn er höchstens der Betrag nach
  Abs 5 und mindestens ein Viertel davon ist (Lesart: ein Viertel wird aufgerundet).
* **Teilzahlung (`zahlungsweise_ja`, `zahlungsweise_nein`, `zahlungsweise_offen`):** Ist die Zahlung in einem Betrag zumutbar,
  gibt es keine Raten; ist sie es nicht, bis zu 60 Monatsraten; steht die wirtschaftliche Lage nicht fest, ist das Ergebnis offen.
* **Raten und Verzug (`rate_grenze`, `verzug_grenze`):** Mit 60 Raten ist die Grenze erreicht, mit 61 nicht mehr; zwei
  aufeinanderfolgende Raten im Verzug lassen die Bewilligung bestehen, drei lassen sie erlöschen.
* **Fälligkeit (`rate_faellig_beispiele`):** Die erste Rate ist am 20. des auf die Zustellung folgenden Kalendermonats fällig,
  jede weitere am 20. des folgenden Monats.

**Annahmen:** (1) Beträge in Cent. (2) Die Erhöhung der Beiträge um 8,5 % je Kalenderjahr nach dem 31. Dezember 1979 (Abs 8) ist
nicht modelliert (ob die Erhöhung zusammengesetzt oder einfach zu rechnen ist, sagt der Normtext nicht); die Beträge sind die des
Abs 5. (3) Die Antragsfrist nach Abs 3 ist mit `Datum.plusJahre` gerechnet, der Tag der Einbeziehung ist der Ausgangstag (Lesart:
Fristende am gleichnamigen Tag des zweiten Folgejahres; der Normtext nennt den Fristbeginn nicht). (4) Die Wertung, ob die Zahlung
in einem Betrag „nach seiner wirtschaftlichen Lage“ zumutbar ist, hat die Voreinstellung `.offen`.

## Nicht modelliert

* Ob § 20 heute noch auf neue Einbeziehungen anwendbar ist: Abs 1 knüpft an das Inkrafttreten „einer Verordnung nach § 2 Abs. 2“; § 2
  Abs 2 enthält in der geltenden Fassung keine Verordnungsermächtigung (nicht geprüft, welche Fälle die Bestimmung heute erfasst).
* Die Berechnung der einkaufbaren Monate aus den Lebensdaten (Abs 2), die Erhöhung der Beiträge (Abs 8), die Herabsetzung als
  Ermessen des Ministers (Abs 9, modelliert ist nur die Grenze), der Anfall der Alterspension frühestens nach Ablauf von 24 Monaten
  nach dem Einlangen des Antrags (Abs 11), Verfahren bei Tod des Antragstellers (Abs 4 und 12).
* Die Zahl der Raten innerhalb von 60 und die Höhe jeder Rate (der Normtext bestimmt sie nicht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FSVG.Einkauf

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Das Geschlecht für den Betrag nach Abs 5. -/
inductive Geschlecht where
  /-- Mann. -/
  | mann
  /-- Frau. -/
  | frau
  deriving DecidableEq, Repr

/-- § 20 Abs 5: Betrag je einzukaufendem Versicherungsmonat in Cent: Männer 85,54 Euro, Frauen 59,88 Euro. -/
def monatsbetrag : Geschlecht → Nat
  | .mann => 8554
  | .frau => 5988

/-- § 20 Abs 5 (ohne Abs 8): Einkaufssumme in Cent für `monate` Versicherungsmonate. -/
def einkaufssumme (g : Geschlecht) (monate : Nat) : Nat := monate * monatsbetrag g

/-- Befund: 120 Monate kosten einen Mann 10 264,80 Euro, eine Frau 7 185,60 Euro. -/
theorem einkaufssumme_beispiel :
    einkaufssumme .mann 120 = 1026480 ∧ einkaufssumme .frau 120 = 718560 := by decide

/-- Befund: Für jede Monatszahl kostet der Einkauf eine Frau höchstens so viel wie einen Mann (Beträge nach Abs 5). -/
theorem frauen_billiger (monate : Nat) : einkaufssumme .frau monate ≤ einkaufssumme .mann monate := by
  simp only [einkaufssumme, monatsbetrag]
  exact Nat.mul_le_mul_left _ (by decide)

/-- § 20 Abs 9: Ein Viertel des Monatsbetrags, aufgerundet auf einen Cent (Lesart: „nicht unter den Betrag eines Viertels“). -/
def viertel (g : Geschlecht) : Nat := (monatsbetrag g + 3) / 4

/-- § 20 Abs 9: Ein herabgesetzter Monatsbetrag `b` (Cent) ist zulässig, wenn er den Betrag nach Abs 5 nicht übersteigt und
    nicht unter einem Viertel davon liegt. Ob die Herabsetzung bewilligt wird, ist Ermessen und nicht modelliert. -/
def haerteZulaessig (g : Geschlecht) (b : Nat) : Bool := decide (viertel g ≤ b ∧ b ≤ monatsbetrag g)

/-- Beide Seiten der Grenze (Männer: ein Viertel von 85,54 Euro sind 21,385 Euro, aufgerundet 21,39 Euro): 21,38 Euro sind
    zu wenig, 21,39 Euro genügen, 85,54 Euro sind der volle Betrag, 85,55 Euro übersteigen ihn. -/
theorem haerte_grenze :
    haerteZulaessig .mann 2138 = false ∧ haerteZulaessig .mann 2139 = true ∧
    haerteZulaessig .mann 8554 = true ∧ haerteZulaessig .mann 8555 = false ∧
    haerteZulaessig .frau 1496 = false ∧ haerteZulaessig .frau 1497 = true ∧
    haerteZulaessig .frau 5988 = true ∧ haerteZulaessig .frau 5989 = false := by decide

/-- Befund (ausgewiesen: Entfaltung von `haerteZulaessig`): Die Härteregel lässt genau die Beträge von einem Viertel bis zum vollen Betrag zu (für jeden Betrag). -/
theorem haerte_zulaessig_gdw (g : Geschlecht) (b : Nat) :
    haerteZulaessig g b = true ↔ viertel g ≤ b ∧ b ≤ monatsbetrag g := by
  simp [haerteZulaessig]

/-- Die Zahlungsweise nach Abs 6. -/
inductive Zahlungsweise where
  /-- Zahlung in einem Betrag binnen sechs Monaten ab Rechtskraft des Bewilligungsbescheids (Satz 1). -/
  | einBetrag
  /-- Teilzahlungen in höchstens 60 aufeinanderfolgenden Monatsraten (Satz 2). -/
  | raten
  /-- Offen: die wirtschaftliche Lage steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- § 20 Abs 6: Ist dem Antragsteller die Zahlung in einem Betrag nach seiner wirtschaftlichen Lage zumutbar (`ja`), gibt es
    keine Raten; ist sie nicht zumutbar (`nein`), sind Teilzahlungen zuzulassen; sonst offen. -/
def zahlungsweise (zumutbar : Wertung := .offen) : Zahlungsweise :=
  match zumutbar with
  | .ja => .einBetrag
  | .nein => .raten
  | .offen => .offen

/-- Ausgewiesen (Entfaltung von `zahlungsweise`): zumutbar ergibt Einmalzahlung. -/
theorem zahlungsweise_ja : zahlungsweise .ja = .einBetrag := rfl
/-- Ausgewiesen (Entfaltung von `zahlungsweise`): nicht zumutbar ergibt Teilzahlungen. -/
theorem zahlungsweise_nein : zahlungsweise .nein = .raten := rfl
/-- Ausgewiesen (Entfaltung von `zahlungsweise`): ohne Angabe bleibt das Ergebnis offen. -/
theorem zahlungsweise_offen : zahlungsweise = .offen := rfl

/-- § 20 Abs 6 Satz 2: Die Zahl der Monatsraten ist zulässig, wenn sie zwischen 1 und 60 liegt. -/
def ratenZahlZulaessig (n : Nat) : Bool := decide (1 ≤ n ∧ n ≤ 60)

/-- Beide Seiten der Grenze: 60 Raten sind zulässig, 61 nicht; null Raten sind keine Teilzahlung. -/
theorem rate_grenze :
    ratenZahlZulaessig 60 = true ∧ ratenZahlZulaessig 61 = false ∧
    ratenZahlZulaessig 1 = true ∧ ratenZahlZulaessig 0 = false := by decide

/-- § 20 Abs 6 Satz 2 und 3: Fälligkeit der `k`-ten Rate (`k` ab 0): am 20. des Kalendermonats, der auf die Zustellung des
    Ratenbescheids folgt, plus `k` Monate. -/
def rateFaellig (zustellung : Datum) (k : Nat) : Datum :=
  let e := FSVG.Beitrag.folgemonatserster zustellung
  Datum.plusMonate ⟨e.jahr, e.monat, 20⟩ k

/-- Beispiele: Zustellung am 31. Oktober 2026: erste Rate am 20. November 2026, dritte am 20. Jänner 2027; Zustellung am
    1. Dezember 2026: erste Rate am 20. Jänner 2027. -/
theorem rate_faellig_beispiele :
    rateFaellig ⟨2026, 10, 31⟩ 0 = ⟨2026, 11, 20⟩ ∧ rateFaellig ⟨2026, 10, 31⟩ 2 = ⟨2027, 1, 20⟩ ∧
    rateFaellig ⟨2026, 12, 1⟩ 0 = ⟨2027, 1, 20⟩ := by decide

/-- § 20 Abs 10: Die Bewilligung erlischt, wenn der Versicherte mit mehr als zwei aufeinanderfolgenden Monatsraten im Verzug
    ist. -/
def bewilligungErloschen (verzugRaten : Nat) : Bool := decide (2 < verzugRaten)

/-- Beide Seiten der Grenze: bei zwei Raten im Verzug besteht die Bewilligung, bei drei erlischt sie. -/
theorem verzug_grenze : bewilligungErloschen 2 = false ∧ bewilligungErloschen 3 = true := by decide

/-- § 20 Abs 7 Satz 2: Leistungsanspruch neu festzustellen mit Wirksamkeit ab dem dem Einlangen folgenden Monatsersten; auch bei
    Einlangen an einem Monatsersten ist es der nächste. -/
def neufeststellungAb (einlangen : Datum) : Datum := FSVG.Beitrag.folgemonatserster einlangen

theorem neufeststellung_beispiele :
    neufeststellungAb ⟨2027, 3, 1⟩ = ⟨2027, 4, 1⟩ ∧ neufeststellungAb ⟨2027, 3, 31⟩ = ⟨2027, 4, 1⟩ ∧
    neufeststellungAb ⟨2027, 12, 15⟩ = ⟨2028, 1, 1⟩ := by decide

/-- § 20 Abs 3: Der Antrag ist nicht verspätet, wenn er spätestens am gleichnamigen Tag des zweiten Folgejahres der Einbeziehung
    gestellt wird (Lesart, Annahme 3). Geprüft wird nur diese Obergrenze („längstens innerhalb von zwei Jahren“); was für einen Antrag
    vor der Einbeziehung gilt, regelt der Wortlaut nicht, `true` heißt hier nur „nicht verspätet“. -/
def antragNichtVerspaetet (einbeziehung antrag : Datum) : Bool :=
  Datum.le antrag (Datum.plusJahre einbeziehung 2)

/-- Beide Seiten der Grenze: Einbeziehung am 1. Jänner 2027: Antrag am 1. Jänner 2029 nicht verspätet, am 2. Jänner 2029 verspätet. -/
theorem antrag_grenze :
    antragNichtVerspaetet ⟨2027, 1, 1⟩ ⟨2029, 1, 1⟩ = true ∧ antragNichtVerspaetet ⟨2027, 1, 1⟩ ⟨2029, 1, 2⟩ = false := by decide

/-- § 20 Abs 1 Z 1 bis 3: Ausgeschlossen ist, wer im Zeitpunkt der Antragstellung hat: Z 1 (`pension`) einen bescheidmäßig
    zuerkannten Anspruch auf eine monatlich wiederkehrende Geldleistung aus einer gesetzlichen Pensionsversicherung (Alter, geminderte
    Arbeitsfähigkeit, Erwerbsunfähigkeit, ohne Knappschaftspension und Knappschaftssold) oder nach einem Landessozialhilfegesetz;
    Z 2 (`oeffDienst`) ein Dienstverhältnis zu einer öffentlich-rechtlichen Körperschaft (und so weiter) mit Anwartschaft auf Ruhe- und
    Versorgungsgenüsse; Z 3 (`intOrg`) ein Dienstverhältnis zu einer internationalen Organisation mit Amtssitz in Österreich mit
    Anwartschaft auf wiederkehrende Ruhestands- oder Versorgungsleistungen oder mit Bezug solcher Leistungen. Alle Felder sind
    Tatsachen. -/
def ausgeschlossen (pension oeffDienst intOrg : Bool) : Bool := pension || oeffDienst || intOrg

example : ausgeschlossen false false false = false ∧ ausgeschlossen true false false = true ∧
    ausgeschlossen false true false = true ∧ ausgeschlossen false false true = true := by decide

end AustrianLawLean.FSVG.Einkauf
