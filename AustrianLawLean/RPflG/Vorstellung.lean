import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.ZPO.Bevollmaechtigte34

/-!
# Vorstellung an den Richter gegen Entscheidungen des Rechtspflegers (§ 12 RPflG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 30. Dezember 2026. Rechtspflegergesetz (Gesetzesnummer `10002703`), § 12 (`NOR12033905`). Die Fassung
gilt seit 1. Jänner 1986; das RIS führt keine frühere Fassung dieser Bestimmung.

Zitate:
* **§ 12 Abs 1:** „Gegen eine nach sonstigen Verfahrensvorschriften wegen des Streitwertes nicht oder nur beschränkt anfechtbare Entscheidung des Rechtspflegers kann Vorstellung an den Richter erhoben werden.“
* **§ 12 Abs 2:** „Die Vorstellung ist binnen vierzehn Tagen beim erkennenden Gericht mündlich zu Protokoll zu erklären oder schriftlich einzubringen. Die Frist beginnt mit der Zustellung der schriftlichen Ausfertigung der Entscheidung; sie kann nicht verlängert werden.“

## Geltungsbeginn

Das Rechtspflegergesetz tritt am 1. Jänner 1986 in Kraft (§ 45 Abs 1). Die Übergangsbestimmungen des § 45 Abs 2 bis 22 nennen § 12 nicht.
Für Zustellungen vor diesem Tag gibt das Modell `offen` aus (`vorstellungZulaessig`; der Stichtag ist der Tag der Zustellung); beispiel_vor_1986 zeigt die Grenze.

Gegenstand: Die Frist des Abs 2 (vierzehn Tage ab Zustellung), ihr Ende und die Frage, ob die Vorstellung rechtzeitig und statthaft ist.

Lesarten (nicht im Gesetz geregelt):
* **Zählweise.** Der Tag der Zustellung zählt nicht mit (Annahme nach dem Muster des § 125 Abs 1 ZPO; der Text sagt dazu nichts).
* **Verschiebung.** Fällt das Fristende auf einen Samstag, Sonntag oder Feiertag, ob es dann auf den nächsten Werktag rückt (§ 126 Abs 2
  ZPO entsprechend), sagt der Text nicht. Das Modell führt beide Enden und gibt dazwischen `offen` aus. Der Satz „sie kann nicht verlängert
  werden“ schließt die Verschiebung nicht aus: sie ist keine Verlängerung der Frist, und keine Lesart kürzt die Frist.
* **Unmittelbare Geltung der ZPO-Regeln.** Gelten §§ 125, 126 ZPO unmittelbar (über Verweise der Verfahrensgesetze; nicht geprüft), wäre das Ende fest. Das Modell hält beide Lesarten offen.
* **Eingang.** Maßgeblich ist das Einlangen. Ob bei Postaufgabe der Aufgabetag zählt (GOG § 89; nicht am Text geprüft), ist offen und nicht modelliert.
* **Frühjahr 2020.** Ist die Frist in die Zeit vom 22. März bis 30. April 2020 gefallen, gilt der Neubeginn am 1. Mai 2020 nach
  § 1 1. COVID-19-JuBG (Baustein `Grundlagen.GerichtsfristFruehjahr2020`); dies ist eine Anwendung auf ein Verfahren vor Gericht,
  die der Text der Vorstellung nicht selbst nennt.

Umgesetzte Stellen: § 12 Abs 1 (Statthaftigkeit als Eingabe) und Abs 2 (Frist). Eine frühere Fassung gibt es nicht.

## Rechtsprechung

Suche im RIS (Justiz, Vwgh, Lvwg, Rechtssätze und Entscheidungstexte) nach `RpflG 1985 § 12` und nach `§ 12 RpflG` mit den Worten „Vorstellung“
und „Rechtspfleger“: keine Treffer (Stand 29. Dezember 2026). Weil keine Entscheidung die Zählweise oder die Verschiebung bei dieser
Frist entscheidet, bleiben beide Punkte Lesarten.

## Befunde

* Fällt das rechnerische Ende der Vorstellungsfrist auf einen gewöhnlichen Werktag, steht es fest (`beispiel_montag`). Fällt es auf einen Samstag,
  Sonntag, Feiertag oder Karfreitag, ist das Ende zwischen dem rechnerischen Tag und dem nächsten Werktag offen (`beispiel_sonntag`).
* Eine Vorstellung, die nach dem spätesten möglichen Ende eingeht, ist verspätet (`Ende.rechtzeitig`). Sie bleibt auch dann verspätet,
  wenn die Statthaftigkeit offen ist (`beispiel_verspaetet_feststehend`).
* Die Vorstellung ist nur statthaft, wenn die Entscheidung wegen des Streitwertes nicht oder nur beschränkt anfechtbar ist. Ist das
  nicht geklärt, bleibt die Vorstellung offen; ein `nein` bei der Statthaftigkeit steht fest.

## Nicht modelliert

* Form und Ort der Vorstellung (mündlich zu Protokoll oder schriftlich beim erkennenden Gericht) und die Wiedereinsetzung (keine Verlängerung).

* § 12 Abs 3: Die aufschiebende Wirkung und die Sicherungsmaßnahmen des Richters (eine Ermessensentscheidung, kein Fristrecht).
* § 12 Abs 4 und 5: Die Entscheidung des Richters in der Sache und die Vorrangregel bei gleichzeitigem Rechtsmittel.
* Die Zustellung selbst (Ausfertigung, Zustellfiktion) ist Eingabe: `zustellung` ist der Tag, an dem die Frist beginnt.
* Der Feiertagskalender ist der Kalender des Modells (`Grundlagen.Fristende.kalender2026`); die Beispiele liegen in Tagen ohne Feiertag. Dieser Kalender kennt die Feiertage
  erst ab 2026; für frühere Zustellungen übergibt der Aufrufer einen passenden Kalender.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 RPflG (Vorstellung an den Richter, vierzehn Tage ab Zustellung; Statthaftigkeit nach dem Streitwert) | `beispiel_montag`, `beispiel_sonntag`, `beispiel_verspaetet_feststehend`, `beispiel_2020`

namespace AustrianLawLean.RPflG.Vorstellung

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde tagesfristRechnerisch)
open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

/-- Die Frist des § 12 Abs 2 in Tagen: „binnen vierzehn Tagen“. -/
def fristTage : Nat := 14

/-- Der Tag, ab dem § 12 in der heutigen Fassung gilt (1. Jänner 1986, § 45 Abs 1 RPflG). -/
def fassungBeginn : Tag := tagNr 1986 1 1

/-- Das Ende der Vorstellungsfrist (§ 12 Abs 2) ab dem Tag `zustellung` der schriftlichen Ausfertigung, mit beiden Lesarten:
die rechnerische Frist (Zählweise nach § 125 Abs 1 ZPO entsprechend) und die Verschiebung auf den nächsten Werktag (§ 126 Abs 2
ZPO entsprechend, Lesart). Fällt die Frist in die Unterbrechung des Frühjahrs 2020, läuft sie ab dem 1. Mai 2020 neu
(`Grundlagen.GerichtsfristFruehjahr2020.letzterTag`); beide Lesarten gehen davon aus. Stimmen die Lesarten überein, steht das
Ende fest, sonst ist es ein `offen`-Ende zwischen den beiden Tagen.

@key 10002703/p12/abs2 -/
def vorstellungEnde (k : Fristkalender) (zustellung : Tag) : Ende :=
  Ende.aus (letzterTag (fun a => tagesfristRechnerisch a fristTage) zustellung)
    (letzterTag (fun a => tagesfristEnde k a fristTage) zustellung)

/-- Ist die Vorstellung rechtzeitig, wenn sie am Tag `eingang` eingeht (§ 12 Abs 2)? -/
def vorstellungRechtzeitig (k : Fristkalender) (zustellung eingang : Tag) : Wertung :=
  (vorstellungEnde k zustellung).rechtzeitig eingang

/-- Die Vorstellung ist zulässig, wenn sie statthaft (§ 12 Abs 1, Eingabe `unanfechtbarWegenStreitwert`: `ja`, wenn die Entscheidung
wegen des Streitwertes nicht oder nur beschränkt anfechtbar ist) und rechtzeitig (§ 12 Abs 2) ist. Kleene-„und“: ein `nein` entscheidet
auch dann, wenn die andere Frage offen ist.

@key 10002703/p12/abs1
@nicht-modelliert 10002703/p12/abs3: Aufschub und Sicherungsmaßnahmen sind eine Ermessensentscheidung des Richters, keine Frist
@nicht-modelliert 10002703/p12/abs4: die Entscheidung des Richters in der Sache, eine Verfahrenshandlung nach der Vorstellung
@nicht-modelliert 10002703/p12/abs5: Vorrang der Vorstellung bei gleichzeitigem Rechtsmittel, keine Frage des Fristendes -/
def vorstellungZulaessig (k : Fristkalender) (unanfechtbarWegenStreitwert : Wertung) (stichtag eingang : Tag) :
    Wertung :=
  if stichtag < fassungBeginn then .offen
  else Wertung.und unanfechtbarWegenStreitwert (vorstellungRechtzeitig k stichtag eingang)

/-! ## Beispiele -/

/-- Zustellung am Montag, 2. März 2026: die Frist endet am Montag, 16. März 2026 (keine Verschiebung nötig). -/
theorem beispiel_montag :
    vorstellungEnde kalender2026 (tagNr 2026 3 2) = .am (tagNr 2026 3 16) := by
  decide

/-- Zustellung am Sonntag, 1. März 2026: die rechnerische Frist endet am Sonntag, 15. März; die Verschiebung auf Montag, 16. März,
ist eine Lesart. Bis zum 15. März ist rechtzeitig; am 16. März ist es offen; ab dem 17. März nicht. -/
theorem beispiel_sonntag_frist :
    vorstellungEnde kalender2026 (tagNr 2026 3 1) = .offen (tagNr 2026 3 15) (tagNr 2026 3 16) ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 1) (tagNr 2026 3 15) = .ja ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 1) (tagNr 2026 3 16) = .offen ∧
    vorstellungRechtzeitig kalender2026 (tagNr 2026 3 1) (tagNr 2026 3 17) = .nein := by
  decide

/-- Eine Vorstellung, die am 17. März 2026 eingeht, ist verspätet; das steht fest, auch wenn die Statthaftigkeit offen ist.
Ist die Entscheidung nicht anfechtbar, ist die Vorstellung statthaft, sonst nicht (`nein` steht fest). -/
theorem beispiel_verspaetet_feststehend :
    vorstellungZulaessig kalender2026 .offen (tagNr 2026 3 2) (tagNr 2026 3 17) = .nein ∧
    vorstellungZulaessig kalender2026 .ja (tagNr 2026 3 2) (tagNr 2026 3 16) = .ja ∧
    vorstellungZulaessig kalender2026 .nein (tagNr 2026 3 2) (tagNr 2026 3 16) = .nein ∧
    vorstellungZulaessig kalender2026 .offen (tagNr 2026 3 2) (tagNr 2026 3 16) = .offen := by
  decide

/-- Für eine Zustellung vor dem 1. Jänner 1986 gibt das Modell kein Ergebnis aus (`offen`). -/
theorem beispiel_vor_1986 :
    vorstellungZulaessig kalender2026 .ja (tagNr 1985 12 20) (tagNr 1985 12 31) = .offen := by
  decide

/-- Zustellung am 10. April 2020 (Freitag, in der Unterbrechung): die Frist läuft ab dem 1. Mai 2020 neu und endet am Freitag,
15. Mai 2020. Die rechnerische Frist endete am 24. April 2020; das Ende steht fest, weil beide Lesarten übereinstimmen. -/
theorem beispiel_2020 :
    vorstellungEnde kalender2026 (tagNr 2020 4 10) = .am (tagNr 2020 5 15) := by
  decide

end AustrianLawLean.RPflG.Vorstellung
