import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Wohnunterstützungsgesetz (StWUG): Haushaltseinkommen und Höhe der Förderung (§ 4)

Fassung: RIS, Landesrecht Steiermark, StWUG (Gesetzesnummer `20001325`), Fassung vom 28. Dezember 2026 (letzte Änderung
LGBl. Nr. 26/2026). Stammfassung LGBl. Nr. 106/2016. Dokumentnummern der zitierten Fassungen (RIS, Fassung vom 28. Dezember 2026): § 4 `LST40035859`
(ab 1. April 2026), § 5 `LST40022836` (ab 10. Juli 2018), § 10 `LST40035862` (ab 21. März 2026), § 4 Abs 6 bis 8 in der Fassung
ab 1. Mai 2024 (§ 10 Abs 10, LGBl. Nr. 44/2024).

Zitate (wörtlich, RIS, CC BY 4.0):

* **§ 4 Abs 3:** „Als Haushaltseinkommen gilt die Summe der Einkommen der Förderungswerber und der mit ihm im gemeinsamen Haushalt
  lebenden Angehörigen gemäß § 36a AVG.“ (Auszug; für Studierende gilt eine eigene Regel, nicht modelliert.)
* **§ 4 Abs 4:** „Der Bemessung ist das Haushaltseinkommen gemäß Abs. 3 geteilt durch die Summe folgender Werte zu Grunde zu
  legen: 1. Haushalt: 0,5; 2. je volljähriger Person: 0,5; 3. je minderjähriger Person: 0,3; 4. je Person a) für die erhöhte
  Familienbeihilfe bezogen wird: 0,8 b) die einen Behindertenpass gemäß § 45 Bundesbehindertengesetz (BBG) oder die
  Voraussetzungen gemäß § 40 BBG durch die Nachweise gemäß § 41 BBG vorweisen kann: 0,8.“
* **§ 4 Abs 6:** „Der Höchstbetrag der Förderung beträgt 1. für eine Person 188,25 Euro; […] 8. ab acht Personen 310,60 Euro.“
* **§ 4 Abs 7:** „Der Höchstbetrag der Förderung kann nur gewährt werden, wenn das Haushaltseinkommen gemäß Abs. 4 1.217,96 Euro
  nicht übersteigt (Untergrenze).“ (Fassung des Gesetzes; die Verordnung passt den Betrag nach Abs 10 Z 2 an.)
* **§ 4 Abs 8:** „Eine Förderung kann nur gewährt werden, wenn das Haushaltseinkommen gemäß Abs. 4 1.414,00 Euro nicht übersteigt
  (Obergrenze).“ (ebenso; Anpassung nach Abs 10 Z 3.)
* **§ 4 Abs 9:** „Die Förderung ist mit den Wohnungskosten, das sind die tatsächlich aufgewendeten Kosten für Miete, Strom,
  Betriebskosten einschließlich Heizung, begrenzt.“
* **§ 5 Abs 2 Satz 2:** „Eine Förderung ist jedenfalls nicht zu gewähren, wenn die Bemessung ergibt, dass sie 10 Euro monatlich
  nicht übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Beträge in zwei Fassungen

Untergrenze und Obergrenze sind nach § 4 Abs 10 Z 2 und 3 StWUG durch die Landesregierung anzupassen; die Verordnung tut das
(StWUG-DVO, § 4 Abs 1 und 2, seit 1. Jänner 2026). Für die Grenzen gelten deshalb die Beträge der Verordnung. Der Höchstbetrag
(§ 4 Abs 6 StWUG gegen § 5 StWUG-DVO) ist nicht Gegenstand der Anpassungsermächtigung; welcher Betrag gilt, bleibt offen, und die
Modelle nehmen beide Fassungen als Parameter (`Grenzen`). Beträge in Cent.

## Geltungsbeginn

Die Fassung vom 28. Dezember 2026 gilt für Förderungen ab dem 1. April 2026 (§ 4 in der Fassung LST40035859). Die Beträge des
§ 4 Abs 6 bis 8 gelten in der Fassung ab 1. Mai 2024 (§ 10 Abs 10, LGBl. Nr. 44/2024); für frühere Jahre ist nichts modelliert.
`gesetzAb2024 stichtag` liefert deshalb `none` vor dem 1. Mai 2024. Die Werte `gesetz.untergrenze` und `gesetz.obergrenze`
sind die im Gesetz stehenden; angewendet werden seit 2025 die nach § 4 Abs 10 Z 2 und 3 jährlich geänderten Beträge der
Verordnung (`StWUGDVO/Verordnung.lean`).
Übergangsbestimmungen (§ 8a, § 8b) sind nicht modelliert; anhängige Verfahren laufen nach der alten Fassung weiter.

## Modell

Ein Haushalt besteht aus Erwachsenen (Förderungswerber mitgezählt, Lesart), Minderjährigen und Personen mit dem Merkmal des
§ 4 Abs 4 Z 4 (jede Person einmal, auch wenn sie beide Merkmale hat; Lesart). Als „Personen“ des Höchstbetrags (§ 4 Abs 6)
zählen Volljährige und Minderjährige zusammen (Lesart). Die Teiler sind in Zehntel gerechnet (`0,5` ist 5),
damit alle Rechnungen in ganzen Zahlen bleiben.

Die Freibeträge für minderjährige Personen (DVO § 2 Abs 2a) werden vom Haushaltseinkommen abgezogen, bevor es geteilt wird
(Lesart: die Verordnung nennt den Abzug vor der Bemessung; die Reihenfolge ist nicht ausdrücklich geregelt).
Rundung: Die Entscheidung über die 10-Euro-Grenze wird exakt getroffen (`einkommenNichtEntgegen`). Eine Rundung der Höhe auf Cent ist nicht
geregelt; `foerderungFloor` rundet nur zur Anzeige ab.

## Rechtsprechung

* VfGH 28. 9. 2017, G31/2017 (ECLI:AT:VFGH:2017:G31.2017), zur Stammfassung: Der Antrag auf Aufhebung von Teilen des § 4 wurde
  abgewiesen bzw. zurückgewiesen. Zur Rechtsnatur: ECLI:AT:VFGH:2017:G31.2017 »Als Selbstbindungsgesetz räumt das StWUG den Förderungswerberinnen/Förderungswerbern keine subjektiven Rechte ein und entfaltet folglich keine Außenwirkung.«
  Damals standen die Beträge noch in der Verordnung; heute nennt § 4 Abs 6 bis 8 sie selbst. Wie sich das auf den Höchstbetrag
  der Verordnung auswirkt, sagt die Entscheidung nicht.

Abfragen (RIS, 28. Dezember 2026): Suchworte „Wohnunterstützung“ in den Entscheidungstexten: VwGH 0 Treffer, VfGH 5 (darunter
G31/2017), LVwG 16 (nach den angeführten Normen keine zum StWUG).

## Befunde

* Die Beträge des Gesetzes in § 4 Abs 6 bis 8 stehen in der Fassung ab dem 1. Mai 2024 (LGBl. Nr. 44/2024, § 10 Abs 10).
  Nach § 10 Abs 12 StWUG (LGBl. Nr. 116/2025) trat § 4 Abs 10 Z 2 (Änderung der Untergrenze durch Verordnung) am 1. Jänner 2026
  in Kraft; die Verordnung setzt die Grenzen seit demselben Tag fest (DVO § 8 Abs 13).
* Das Gesetz und die Verordnung unterscheiden sich beim Höchstbetrag (§ 4 Abs 6 gegen DVO § 5); siehe die Verordnung.
* Ein Anspruch besteht nicht (§ 1 Abs 2); das Modell sagt nur, ob Einkommen, 10-Euro-Grenze und Wohnungskosten der Förderung
  entgegenstehen, nie dass sie gewährt wird.

## Nicht modelliert

* § 2 (Förderungswerber, Hauptwohnsitz, Staatsangehörigkeit, Aufenthaltstitel, Deutschkenntnisse): Tatsachen außerhalb der
  Einkommensrechnung. Eingabe.
* § 3 (Nutzung als Hauptwohnsitz, Mietvertrag mit Gebührenvermerk oder schriftlich, Dienstwohnung): Eingabe.
* § 4 Abs 2 (was als Einkommen gilt: Pflegegeld, erhöhte Familienbeihilfe, endbesteuerte Kapitalerträge und Ähnliches) und
  § 4 Abs 3 Satz 2 (Studierende): Eingabe, bereits als Einkommen in Cent.
* § 4 Abs 5 (Verwertung von Vermögen) und DVO § 3 (Freibetrag 10.000 Euro): nicht modelliert.
* § 2 Abs 8 (kein Förderungswerber, wer die Voraussetzungen für eine Mietzinsbeihilfe nach § 20 StBHG oder für Sozialunterstützung
  nach dem StSUG erfüllt): nicht geprüft; Eingabe.
* Einkommen für § 4 Abs 3 und 4 (Monatsbetrag): DVO § 2 Abs 2 rechnet das Jahresnettoeinkommen samt Sonderzahlungen durch zwölf;
  das Modell nimmt die Monatsbeträge als Eingabe.
* § 6 (Beginn und Dauer; Antrag bis zum 15. eines Monats, Werktag; Ermessen bei sechs Monaten rückwirkend): nicht modelliert,
  die Frist ist eine offene Frage zum Werktag.
* § 5 Abs 2 Satz 1 (Entscheidung binnen drei Monaten), § 6 Abs 1 und 3 (höchstens ein Jahr; Erlöschen), § 2 Abs 1 und 2
  (Alter, mehr als fünf Jahre Hauptwohnsitz).
* § 7 (Meldepflichten binnen zwei Wochen, Rückzahlung über 10 Euro), § 8 (Datenverarbeitung), § 8a und § 8b (Übergangsbestimmungen zu
  LGBl. 13/2017 und 44/2024): nicht modelliert. § 8c (Rückwirkung von Verordnungen) und § 8d (personenbezogene Bezeichnungen)
  haben keine Rechtsfolge für die Berechnung.
* Rundung (keine Regel im Gesetz) und die Beträge vor dem 1. Jänner 2025: nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 4 Abs 3 bis 9 StWUG, § 5 Abs 2 StWUG | `lage_nicht_zurueck`, Beispiele zur Untergrenze und Obergrenze

namespace AustrianLawLean.StWUG.Wohnunterstuetzung

open AustrianLawLean.Grundlagen (Datum)

/-- Tatsachen eines Haushalts für § 4 Abs 4 (Pflichtfelder, keine Voreinstellungen). -/
structure Haushalt where
  /-- volljährige Personen im Haushalt, Förderungswerber eingeschlossen (§ 4 Abs 4 Z 2); nur Angehörige nach § 36a AVG zählen
  nach § 4 Abs 3, Nicht-Angehörige sind nicht erfasst (Eingabe, nicht geprüft) -/
  erwachsene : Nat
  /-- minderjährige Personen im Haushalt (§ 4 Abs 4 Z 3, DVO § 2 Abs 2a) -/
  minderjaehrige : Nat
  /-- Personen mit erhöhter Familienbeihilfe oder Behindertenpass (§ 4 Abs 4 Z 4), je Person einmal -/
  besonders : Nat

/-- Teiler des § 4 Abs 4 in Zehntel: 0,5 für den Haushalt, 0,5 je volljähriger Person, 0,3 je minderjähriger
Person, 0,8 je Person mit dem Merkmal der Z 4. -/
def teiler (h : Haushalt) : Nat :=
  5 + 5 * h.erwachsene + 3 * h.minderjaehrige + 8 * h.besonders

/-- Einkommensfreibeträge je Monat für minderjährige Personen in Cent (DVO § 2 Abs 2a: 130,00 / 175,00 / 220,00 Euro). -/
def freibetragMinderjaehrige : Nat → Nat
  | 0 => 0
  | 1 => 13000
  | 2 => 30500
  | n + 3 => 30500 + 22000 * (n + 1)

/-- Das für die Bemessung maßgebliche Haushaltseinkommen (in Cent), nach Abzug der Freibeträge. Ein Abzug, der das Einkommen
übersteigt, ergibt 0 (Nat-Abzug, keine negativen Einkommen). -/
def bemessbaresEinkommen (h : Haushalt) (einkommen : Nat) : Nat :=
  einkommen - freibetragMinderjaehrige h.minderjaehrige

/-- Grenzen und Höchstbeträge einer Fassung in Cent. `hoechstbetrag n` gilt für n Personen im Haushalt (Erwachsene und
Minderjährige); ab acht Personen der Wert für 8. -/
structure Grenzen where
  untergrenze : Nat
  obergrenze : Nat
  hoechstbetrag : Nat → Nat

/-- Höchstbetrag nach der Tabelle; die Zahl der Personen wird ab 8 gedeckelt. -/
def tabelle (werte : Nat → Nat) (n : Nat) : Nat :=
  if n ≤ 1 then werte 1 else if n ≥ 8 then werte 8 else werte n

/-- Gesetzliche Fassung (§ 4 Abs 6 bis 8 StWUG), in Cent. -/
def gesetz : Grenzen where
  untergrenze := 121796
  obergrenze := 141400
  hoechstbetrag := tabelle fun
    | 1 => 18825
    | 2 => 23531
    | 3 => 25413
    | 4 => 27296
    | 5 => 28237
    | 6 => 29178
    | 7 => 30119
    | _ => 31060

/-- Lage des bemessbaren Einkommens gegenüber den Grenzen (§ 4 Abs 7 und 8). `ueberObergrenze` heißt: keine Förderung;
`volleFoerderung` heißt: bis zur Untergrenze gilt der volle Höchstbetrag; `anteilig` heißt: dazwischen. -/
inductive Lage where
  | ueberObergrenze
  | volleFoerderung
  | anteilig
  deriving DecidableEq, Repr

/-- Lage des Haushalts (Lesart: die Grenzen übergibt der Aufrufer, `verordnung` für 2026). Vergleich in Kreuzmultiplikation: Einkommen (Cent) mal 10 gegen Grenze (Cent) mal Teiler (Zehntel). -/
def lage (g : Grenzen) (h : Haushalt) (einkommen : Nat) : Lage :=
  let e := bemessbaresEinkommen h einkommen
  if e * 10 > g.obergrenze * teiler h then .ueberObergrenze
  else if e * 10 ≤ g.untergrenze * teiler h then .volleFoerderung
  else .anteilig

/-- Förderung in Cent vor Begrenzung durch die Wohnungskosten, nach der Formel des DVO § 6 (abgerundet, nur zur Anzeige:
die Entscheidung über die 10-Euro-Grenze trifft `einkommenNichtEntgegen` exakt; der abgerundete Wert kann 10,00 Euro zeigen, obwohl der exakte
Wert darüber liegt, zum Beispiel bei 1.661,12 Euro nach der Verordnung).
Im Bereich `anteilig` gilt: Höchstbetrag mal (Obergrenze − Bemessungseinkommen) durch (Obergrenze − Untergrenze). -/
def foerderungFloor (g : Grenzen) (h : Haushalt) (einkommen : Nat) : Nat :=
  let e := bemessbaresEinkommen h einkommen
  let hb := g.hoechstbetrag (h.erwachsene + h.minderjaehrige)
  match lage g h einkommen with
  | .ueberObergrenze => 0
  | .volleFoerderung => hb
  | .anteilig => hb * (g.obergrenze * teiler h - e * 10) / (teiler h * (g.obergrenze - g.untergrenze))

/-- Förderung nach § 5 Abs 2 und § 4 Abs 9: Die Förderung ist nur zu gewähren, wenn sie 10 Euro monatlich übersteigt, und
höchstens in Höhe der Wohnungskosten. `true` heißt nur: Einkommen, 10-Euro-Grenze und Wohnungskosten stehen nicht entgegen
(die übrigen Voraussetzungen sind nicht geprüft, ein Rechtsanspruch besteht nach § 1 Abs 2 nicht). Die Prüfung `> 1000` gilt für den exakten Wert (Kreuzmultiplikation), nicht für den
abgerundeten. -/
def einkommenNichtEntgegen (g : Grenzen) (h : Haushalt) (einkommen wohnkosten : Nat) : Bool :=
  let e := bemessbaresEinkommen h einkommen
  let hb := g.hoechstbetrag (h.erwachsene + h.minderjaehrige)
  let exakt : Bool :=
    match lage g h einkommen with
    | .ueberObergrenze => false
    | .volleFoerderung => hb > 1000
    | .anteilig => hb * (g.obergrenze * teiler h - e * 10) > 1000 * (teiler h * (g.obergrenze - g.untergrenze))
  exakt && wohnkosten > 1000

/-- Gesetzliche Beträge am Stichtag (Tag der Förderung): ab dem 1. Mai 2024 die Fassung nach § 10 Abs 10; davor `none`
(nicht modelliert). -/
def gesetzAb2024 (stichtag : Datum) : Option Grenzen :=
  if Datum.le ⟨2024, 5, 1⟩ stichtag then some gesetz else none

example : (gesetzAb2024 ⟨2024, 4, 30⟩).isNone = true := by decide
example : (gesetzAb2024 ⟨2024, 5, 1⟩).isSome = true := by decide

/-! ## Beispiele und Grenzen (auf beiden Seiten jeder Grenze) -/

/-- Ein Erwachsener allein: Teiler 1,0 (Haushalt 0,5 und eine volljährige Person 0,5). -/
example : teiler { erwachsene := 1, minderjaehrige := 0, besonders := 0 } = 10 := by decide

/-- Zwei Erwachsene und zwei Minderjährige: 0,5 + 2 · 0,5 + 2 · 0,3 = 2,1. -/
example : teiler { erwachsene := 2, minderjaehrige := 2, besonders := 0 } = 21 := by decide

/-- Der erste minderjährige Mensch mindert das Einkommen um 130,00 Euro. -/
example : freibetragMinderjaehrige 1 = 13000 := by decide

/-- Bis zur Untergrenze (1.217,96 Euro) gilt der volle Höchstbetrag, für eine Person 188,25 Euro (Gesetz). -/
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 121796 = .volleFoerderung := by decide

/-- Ein Cent über der Untergrenze beginnt der anteilige Bereich. -/
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 121797 = .anteilig := by decide

/-- Genau an der Obergrenze (1.414,00 Euro) gibt es noch eine Förderung, ein Cent darüber nicht mehr. -/
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 141400 = .anteilig := by decide
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 141401 = .ueberObergrenze := by decide

/-- Nicht-Leerheit: Eine Person mit 1.300 Euro Einkommen liegt im anteiligen Bereich und erhält eine Förderung über 10 Euro. -/
example : einkommenNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 130000 50000 = true := by decide

/-- Nicht-Leerheit der Gegenseite: Über der Obergrenze keine Förderung. -/
example : einkommenNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 150000 50000 = false := by decide

/-- § 5 Abs 2 und § 4 Abs 9: Die Förderung muss 10 Euro übersteigen und ist durch die Wohnungskosten begrenzt. Bei
Wohnungskosten von genau 10,00 Euro wird nichts gewährt, bei 10,01 Euro schon (volle Förderung, Einkommen unter der
Untergrenze). -/
example : einkommenNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 0 1000 = false := by decide
example : einkommenNichtEntgegen gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 0 1001 = true := by decide

/-! ## Sätze -/

/-- Ist die Lage bei einem Einkommen anteilig, ist sie bei einem höheren Einkommen nicht die volle Lage (Einkommen vergleichen
bei gleichem Haushalt). Nur diese Richtung ist bewiesen; dass ein höheres Einkommen eine schlechtere Lage ergibt, ist hier
nicht gesagt. -/
theorem lage_nicht_zurueck (g : Grenzen) (h : Haushalt) (a b : Nat) (hab : a ≤ b)
    (ha : lage g h a = .anteilig) : lage g h b ≠ .volleFoerderung := by
  have hm : bemessbaresEinkommen h a * 10 ≤ bemessbaresEinkommen h b * 10 :=
    Nat.mul_le_mul_right 10 (Nat.sub_le_sub_right hab _)
  simp only [lage] at ha ⊢
  split at ha
  · simp at ha
  · split at ha
    · simp at ha
    · split
      · simp
      · split
        · exfalso
          omega
        · simp

/-- Ein Nicht-Leerheits-Beispiel für `lage_nicht_zurueck` (mit den Grenzen des Gesetzes, die Lage 1.217,96 / 1.217,97 Euro):
ein Cent mehr schiebt den Haushalt aus dem vollen in den anteiligen Bereich. -/
example : lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 121796 = .volleFoerderung ∧
    lage gesetz { erwachsene := 1, minderjaehrige := 0, besonders := 0 } 121797 = .anteilig := by decide

/-- Der Höchstbetrag des Gesetzes für eine Person (18.825 Cent) ist kleiner als der der Verordnung ab 2025
(19.691 Cent); der Unterschied ist offen (siehe `StWUGDVO/Verordnung.lean`). -/
example : gesetz.hoechstbetrag 1 = 18825 := by decide
