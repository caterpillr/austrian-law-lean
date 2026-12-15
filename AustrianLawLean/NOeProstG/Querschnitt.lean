/-!
# NÖ Prostitutionsgesetz (Querschnitt: Alter, Orte, Umkreis, Anzeige, Strafrahmen)

Fassung: RIS, NÖ Prostitutionsgesetz, LGBl. 4005-3, zuletzt geändert durch LGBl. Nr. 27/2021 (in Kraft seit
14. April 2021), abgefragt am 15. Dezember 2026. Gesetzesnummer 20000520, Dokumentnummern
der zitierten Bestimmungen: § 3 LNO40055595, § 4 LNO40055596, § 6 LNO40055598.

§ 3 Abs 1 NÖ ProstG: „Personen – die das 18. Lebensjahr noch nicht vollendet haben, – bei denen dagegen
pflegschaftsbehördliche Bedenken bestehen, dürfen die Prostitution weder anbahnen noch ausüben.“

§ 3 Abs 2 Z 2 NÖ ProstG (Auszug): „Die Prostitution darf weder angebahnt noch ausgeübt werden […] 2. in –
Gebäuden, die religiösen Zwecken gewidmet sind, – Amtsgebäuden, – Schulen, […] – einem Umkreis von 250 m
Luftlinie zu all diesen Einrichtungen“.

§ 3 Abs 2 Z 3 NÖ ProstG: „in unmittelbarer Nähe zu sonstigen Haltestellen öffentlicher Verkehrsmittel“.

§ 3 Abs 2 Z 4 NÖ ProstG (Auszug): „in Gebäuden mit Wohnungen, die nicht zur Ausübung der Prostitution benützt
werden, oder die mit solchen Gebäuden einen gemeinsamen Zugang haben. Von diesem Verbot ausgenommen sind die
Wohnungen jener Personen, die die Dienste von Prostituierten ausschließlich für sich in Anspruch nehmen
(Hausbesuche)“.

§ 4 NÖ ProstG: Verfügungsberechtigte müssen die Prostitution „vorher der Gemeinde schriftlich anzeigen“.

§ 6 Abs 1 NÖ ProstG (Auszug): „mit einer Geldstrafe bis € 3.600,– und im Fall der Uneinbringlichkeit mit einer
Ersatzfreiheitsstrafe bis zu 3 Wochen, im Falle der Wiederholung mit einer Geldstrafe bis € 7.200,– und im Fall
der Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu 6 Wochen“.

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Abgefragt: `ris.py judikatur` mit den Suchworten „Prostitution“ (VfGH, VwGH, LVwG) und „Bordellbewilligung“
  (VwGH, LVwG). Die Ergebnisse zu Niederösterreich betreffen Gewerbe- und Güterbeförderungsrecht; kein
  Rechtssatz zu § 3, § 4 oder § 6 NÖ ProstG.

## Befunde

* **Die Altersgrenze ist im Wortlaut das 18. Lebensjahr (§ 3 Abs 1)** wie in der Steiermark; das Modell zählt
  vollendete Lebensjahre und prüft die Grenze an 17 und 18 (`verbot_grenze_18`).
* **Der Umkreis ist 250 Meter Luftlinie** (§ 3 Abs 2 Z 2) und damit kürzer als die 300 Meter in Kärnten.
  Die Listen unterscheiden sich: NÖ nennt Bahnhöfe, Kuranstalten und Jugendtreffs, Kärnten Kindergärten,
  Sanatorien sowie Alten- und Erholungsheime. Wohnungsprostitution ist in Niederösterreich über Z 4 geregelt.
  Das Modell erfasst nur die Entfernung, nicht die Liste (`umkreis_grenze`).
* **Die Anzeige ist „vorher“ zu erstatten (§ 4), ohne Frist in Tagen.** Eine Ausnahme wie in Wien (eine Woche)
  oder in Kärnten (ein Tag) gibt es nicht; das Modell rechnet deshalb keine Anzeigefrist.
* **Der Wiederholungszuschlag verdoppelt die Höchststrafe genau (3.600 auf 7.200 Euro)**, wie bei der
  Wiener Meldepflicht des § 17 Abs 4 (`strafe_verdoppelt`).

## Nicht modelliert

* § 3 Abs 2 Z 1 (aufdringliche Weise, aufdringliche Kennzeichnung) und Z 6 (Orte und Zeiten nach einer
  Verordnung der Gemeinde nach § 5 Abs 1): als Tatsachen im Modell, ohne Wertung der Aufdringlichkeit.
* § 3 Abs 2 Z 5 (Wohnungen mit Kindern oder Jugendlichen) ist als Tatsache erfasst; die Frage, wer als
  Jugendlicher gilt, ist nicht gelöst.
* § 5 (Verordnungen der Gemeinde, Zuständigkeit), § 7 (Mitwirkung der Sicherheitsorgane), § 8 (Datenverwendung)
  und § 9 (Überwachung, Zutritt, Auskunft, Beweismittel) außer den Strafen.
* § 6 Abs 1 Z 1 bis 7 im Einzelnen: Die Höchststrafe ist für alle Tatbestände gleich; der Tatbestand selbst wird
  nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeProstG

/-- § 3 Abs 1 NÖ ProstG: das 18. Lebensjahr noch nicht vollendet (vollendete Lebensjahre als Eingabe). -/
def unter18 (vollendeteJahre : Nat) : Bool := decide (vollendeteJahre < 18)

/-- § 3 Abs 1 NÖ ProstG: Anbahnung und Ausübung verboten bei unter 18 oder pflegschaftsbehördlichen Bedenken
(Tatsache ohne Voreinstellung). -/
def verboten (vollendeteJahre : Nat) (pflegschaftsBedenken : Bool) : Bool :=
  unter18 vollendeteJahre || pflegschaftsBedenken

theorem verbot_grenze_18 :
    verboten 17 false = true ∧ verboten 18 false = false := by decide

/-- Nicht-Leerheit: pflegschaftsbehördliche Bedenken genügen auch bei Volljährigen. -/
example : verboten 25 true = true := by decide

/-- § 3 Abs 2 Z 2 NÖ ProstG: im Umkreis von 250 m Luftlinie zu den genannten Einrichtungen. Eingabe: Luftlinie in
Metern zur nächsten genannten Einrichtung. Die Einrichtung liegt im Umkreis, wenn sie höchstens 250 m entfernt
ist (Lesart des Wortes „Umkreis“). `true` heißt: der Abstand reicht. -/
def umkreisAusreichend (meterLuftlinie : Nat) : Bool := decide (250 < meterLuftlinie)

theorem umkreis_grenze :
    umkreisAusreichend 250 = false ∧ umkreisAusreichend 251 = true := by decide

/-- Ort der Ausübung oder Anbahnung nach § 3 Abs 2 NÖ ProstG, soweit modelliert. Alle Felder sind Tatsachen. -/
structure Ort where
  /-- Z 1: aufdringliche Weise oder Kennzeichnung. -/
  aufdringlich : Bool
  /-- Z 2: Luftlinie in Metern zur nächsten genannten Einrichtung. -/
  meterZurEinrichtung : Nat
  /-- Z 3: unmittelbare Nähe zu einer Haltestelle öffentlicher Verkehrsmittel. -/
  haltestelleNah : Bool
  /-- Z 4: Gebäude mit Wohnungen, die nicht zur Prostitution genutzt werden, oder gemeinsamer Zugang. -/
  fremdeWohnungenImGebaeude : Bool
  /-- Z 4 Ausnahme: Wohnung jener Person, die die Dienste ausschließlich für sich in Anspruch nimmt (Hausbesuch). -/
  hausbesuch : Bool
  /-- Z 5: Wohnung, die auch von Kindern oder Jugendlichen bewohnt wird. -/
  kinderImWohnbereich : Bool
  /-- Z 6: Ort oder Zeit, für die die Gemeinde ein Verbot erlassen hat (§ 5 Abs 1). -/
  verordnungsVerbot : Bool

/-- § 3 Abs 2 NÖ ProstG, soweit modelliert: `true`, wenn kein Verbot greift. Die Ausnahme für Hausbesuche in
Z 4 ist berücksichtigt. -/
def Ort.zulaessig (o : Ort) : Bool :=
  !(o.aufdringlich || decide (o.meterZurEinrichtung ≤ 250) || o.haltestelleNah ||
    (o.fremdeWohnungenImGebaeude && !o.hausbesuch) || o.kinderImWohnbereich || o.verordnungsVerbot)

/-- Nicht-Leerheit: ein Ort ohne Verbot in 500 m Abstand ist zulässig. -/
example : (Ort.mk false 500 false false false false false).zulaessig = true := by decide

/-- Nicht-Leerheit: ein Hausbesuch in einem Gebäude mit fremden Wohnungen ist zulässig, ohne Hausbesuch nicht. -/
example : (Ort.mk false 500 false true true false false).zulaessig = true := by decide
example : (Ort.mk false 500 false true false false false).zulaessig = false := by decide

/-- § 6 Abs 1 NÖ ProstG: Höchststrafe in Euro für alle Verstöße des Absatzes (nicht nach Tatbeständen). -/
def hoechststrafe (wiederholt : Bool) : Nat := if wiederholt then 7200 else 3600

/-- Ersatzfreiheitsstrafe in Wochen (§ 6 Abs 1): 3 Wochen im Regelfall, 6 Wochen im Wiederholungsfall. -/
def ersatzfreiheitWochen (wiederholt : Bool) : Nat := if wiederholt then 6 else 3

/-- Befund: die Wiederholung verdoppelt die Höchststrafe genau. -/
theorem strafe_verdoppelt : hoechststrafe true = 2 * hoechststrafe false := by decide

/-- Nicht-Leerheit: Ersatzfreiheitsstrafe bei Wiederholung sechs Wochen, sonst drei. -/
example : ersatzfreiheitWochen true = 6 ∧ ersatzfreiheitWochen false = 3 := by decide

end AustrianLawLean.NOeProstG
