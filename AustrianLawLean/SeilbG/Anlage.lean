import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Seilbahnarten, Öffentlichkeit und zuständige Behörde (SeilbG 2003)

Fassung: RIS, Gesamtfassung des Seilbahngesetzes 2003 (Gesetzesnummer 20002994), Stand 22. Dezember 2026.
Dokumentnummern: § 2 `NOR40209201`, § 3 `NOR40209202`, § 5 `NOR40046133`, § 6 `NOR40209203`, § 13 `NOR40209209`,
§ 14 `NOR40209210`, § 16 `NOR40209212`.
CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 5:** „Öffentliche Seilbahnen sind Seilbahnen mit Personenbeförderung, die nach Maßgabe der in der Konzession ausgewiesenen Zeiträume zur Führung eines allgemeinen Personenverkehrs verpflichtet sind.“
* **§ 6 Abs 1:** „Nicht öffentliche Seilbahnen sind Schlepplifte sowie Seilbahnen mit Personenbeförderung, die ein Unternehmen lediglich für eigene Zwecke betreibt (Seilbahnen mit Werksverkehr oder beschränkt öffentlichem Verkehr). Nicht öffentliche Seilbahnen unterliegen nicht der Konzessionspflicht gemäß § 16 und der sich daraus ergebenden Rechtsfolgen; es besteht keine Betriebspflicht.“
* **§ 16 Abs 1:** „Zum Bau und Betrieb öffentlicher Seilbahnen ist eine Konzession gemäß § 21, zum Bau und Betrieb nicht öffentlicher Seilbahnen eine Genehmigung gemäß § 110 erforderlich.“
* **§ 16 Abs 2:** „ausgenommen Schlepplifte, ist erforderlich, wenn durch einen Umbau das Seilbahnsystem in der Einteilung gemäß § 2 Abs. 2 oder der Trassenverlauf mehr als nur geringfügig oder zumindest ein Stationsstandort mehr als nur geringfügig geändert wird.“
* **§ 3 Abs 1 Z 3:** „Anlagen mit Werksverkehr oder beschränkt öffentlichem Verkehr, sofern diese Bestandteil eines gewerblichen Betriebes sind und vor dem 21. April 2018 in Betrieb genommen worden sind.“

## Geltungsbeginn

Modelliert ist der Text ab dem 1. Dezember 2018 (BGBl. I Nr. 79/2018; § 5 ist seit 2003 unverändert). Die früheren Fassungen
der §§ 3, 6, 13, 14 und 16 sind nicht gelesen: Die Funktionen für einen Stichtag (Namen mit der Endung ‚Zum‘)
geben für frühere Tage `none`.

## Rechtsprechung

Zu den §§ 2, 3, 5, 6, 13, 14 und 16 wurde nicht nach Rechtsprechung gesucht (Stand 28. Dezember 2026).

## Befunde

* **Sesselbahn, Neubau und Umbau (`behoerde_sesselbahn`):** Die Baugenehmigung für eine neue Sesselbahn erteilt der Bundesminister
  (§ 14 Abs 1 Z 2), ihre Betriebsbewilligung der Landeshauptmann (§ 13 Abs 1 Z 3); bei Zu- und Umbauten ist für beides der
  Landeshauptmann zuständig (§ 13 Abs 1 Z 6).
* **Nicht öffentliche Seilschwebebahnen (`behoerde`):** § 14 Abs 1 nennt für Pendel-, Kabinen-, Kombi- und Standseilbahnen den
  Bundesminister, § 13 Abs 1 für nicht öffentliche Seilbahnen den Landeshauptmann. § 13 Abs 1 gilt aber nur, ‚sofern sich aus diesem
  Bundesgesetz nichts anderes ergibt‘, was für § 14 sprechen könnte. Das Modell liest trotzdem § 13 als die speziellere Regel für
  nicht öffentliche Anlagen (Lesart).

## Nicht modelliert

* Die Ausnahmen nach § 3 Abs 1 Z 1 (Anlagen nach der Verordnung (EU) 2016/424 Art. 2 Abs. 2) sind nur als Eingabe geführt; die
  Unionsverordnung ist nicht gelesen.
* Der Bundesminister kann bei innovativen Projekten das Verfahren an sich ziehen (§ 14 Abs 2) und den Landeshauptmann
  ermächtigen (§ 14 Abs 4); der Landeshauptmann kann bei Schleppliften die Bezirksverwaltungsbehörde ermächtigen (§ 13 Abs 3).
  Die Funktion `behoerde` gibt die gesetzliche Zuständigkeit ohne solche Übertragungen.
* Die Abtragung (§ 13 Abs 2: für alle Anlagen der Landeshauptmann) ist keine `Sache` dieses Moduls.
* Vorfragen (§ 15), Begriffsbestimmungen §§ 4 bis 4b, 8 bis 12c (keine eigene Rechenregel).
* Die zum Zeitpunkt des Inkrafttretens bestehenden Anlagen (§ 120 Abs 2 und 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 5, 6, 13, 14, 16 SeilbG | `behoerde_sesselbahn`, `oeffentlich_gdw`, `neueGenehmigung_schlepplift`

namespace AustrianLawLean.SeilbG.Anlage

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- § 2 Abs 2: die Seilbahnsysteme. -/
inductive Art where
  /-- § 2 Abs 2 Z 1. -/
  | standseilbahn
  /-- § 2 Abs 2 Z 2 lit a. -/
  | pendelbahn
  /-- § 2 Abs 2 Z 2 lit b sublit aa. -/
  | kabinenbahn
  /-- § 2 Abs 2 Z 2 lit b sublit bb. -/
  | kombibahn
  /-- § 2 Abs 2 Z 2 lit b sublit cc: Sessel betrieblich lösbar. -/
  | sesselbahn
  /-- § 2 Abs 2 Z 2 lit b sublit dd: Sessel nicht lösbar. -/
  | sessellift
  /-- § 2 Abs 2 Z 3. -/
  | schlepplift
  /-- § 2 Abs 2 Z 4: wahlweise als Schlepplift betreibbar. -/
  | kombilift
  deriving DecidableEq, Repr

/-- Wofür eine Anlage befördert (§§ 5, 6). -/
inductive Verkehr where
  /-- Allgemeiner Personenverkehr mit Betriebspflicht. -/
  | allgemein
  /-- § 6 Abs 2: nur eigene Leute und zum Unternehmen Gerufene, unentgeltlich. -/
  | werksverkehr
  /-- § 6 Abs 3: über den Werksverkehr hinaus, ohne Beförderungspflicht, abgrenzbar. -/
  | beschraenktOeffentlich
  deriving DecidableEq, Repr

/-- § 6 Abs 1: nicht öffentlich sind alle Schlepplifte und jede Anlage, die ein Unternehmen nur für eigene Zwecke betreibt. -/
def nichtOeffentlich (a : Art) (v : Verkehr) : Bool :=
  match a, v with
  | .schlepplift, _ => true
  | _, .werksverkehr => true
  | _, .beschraenktOeffentlich => true
  | _, .allgemein => false

/-- § 5 und § 6 Abs 1: eine Anlage ist genau dann öffentlich, wenn sie kein Schlepplift ist und dem allgemeinen Verkehr dient. -/
theorem oeffentlich_gdw (a : Art) (v : Verkehr) :
    nichtOeffentlich a v = false ↔ a ≠ .schlepplift ∧ v = .allgemein := by
  cases a <;> cases v <;> decide

/-- Was nach § 16 Abs 1 für Bau und Betrieb nötig ist. -/
inductive Zulassung where
  /-- § 21. -/
  | konzession
  /-- § 110. -/
  | genehmigung
  deriving DecidableEq, Repr

/-- § 16 Abs 1. -/
def zulassung (a : Art) (v : Verkehr) : Zulassung :=
  if nichtOeffentlich a v then .genehmigung else .konzession

/-- § 3 Abs 1: Die Anlage fällt aus dem Gesetz. `euAusnahme` steht für Z 1. Z 3 nennt den 21. April 2018 (Inbetriebnahme davor). -/
def ausgenommen (euAusnahme nurMaterial gewerblicherBetrieb : Bool) (v : Verkehr) (inbetriebnahme : Datum) : Bool :=
  euAusnahme || nurMaterial ||
    (v != .allgemein && gewerblicherBetrieb && Datum.lt inbetriebnahme ⟨2018, 4, 21⟩)

/-- § 3 Abs 1 Z 3: der Stichtag ist ausschließend; am 21. April 2018 in Betrieb genommen ist nicht ausgenommen. -/
theorem ausgenommen_stichtag :
    ausgenommen false false true .werksverkehr ⟨2018, 4, 20⟩ = true ∧
    ausgenommen false false true .werksverkehr ⟨2018, 4, 21⟩ = false ∧
    ausgenommen false false false .werksverkehr ⟨2018, 4, 20⟩ = false ∧
    ausgenommen false false true .allgemein ⟨2000, 1, 1⟩ = false := by decide +kernel

/-- § 16 Abs 2: Braucht ein Umbau eine neue Konzession oder Genehmigung? Die Merkmale ‚mehr als nur geringfügig‘ sind Wertungen.
`systemGeaendert`: Wechsel in der Einteilung nach § 2 Abs 2. Schlepplifte nimmt Abs 2 aus. Wird aber
aus einem Schlepplift ein anderes System, stellt sich die Frage nach § 16 Abs 1 (Konzession oder Genehmigung für die neue Bahn);
das entscheidet Abs 2 nicht: `offen`. -/
def neueZulassungNoetig (a : Art) (systemGeaendert : Bool) (trasse station : Wertung) : Wertung :=
  if a = .schlepplift then (if systemGeaendert then .offen else .nein)
  else Wertung.oder (if systemGeaendert then .ja else .nein) (Wertung.oder trasse station)

/-- § 16 Abs 2: Bleibt der Schlepplift ein Schlepplift, braucht er nach Abs 2 auch bei geänderter Trasse oder Station keine neue
Genehmigung; beim Wechsel des Systems bleibt die Frage offen. -/
theorem neueGenehmigung_schlepplift (t st : Wertung) :
    neueZulassungNoetig .schlepplift false t st = .nein ∧ neueZulassungNoetig .schlepplift true t st = .offen := by
  simp [neueZulassungNoetig]

/-- § 16 Abs 2: eine der drei Änderungen genügt; ohne jede bleibt die alte Zulassung. -/
theorem neueZulassung_grenzen :
    neueZulassungNoetig .pendelbahn true .nein .nein = .ja ∧
    neueZulassungNoetig .pendelbahn false .ja .nein = .ja ∧
    neueZulassungNoetig .pendelbahn false .nein .ja = .ja ∧
    neueZulassungNoetig .pendelbahn false .nein .nein = .nein ∧
    neueZulassungNoetig .pendelbahn false .offen .nein = .offen := by decide

/-- Die Sache, für die die Behörde gefragt ist. -/
inductive Sache where
  | konzession
  | baugenehmigung
  | betriebsbewilligung
  /-- Baugenehmigung oder Betriebsbewilligung für Zu- und Umbauten und Änderungen der Nutzung. -/
  | umbau
  /-- §§ 54 und 56: Bewilligungen im Bauverbots- und Gefährdungsbereich. -/
  | anrainer
  deriving DecidableEq, Repr

/-- Die zuständige Behörde. -/
inductive Behoerde where
  | bundesminister
  | landeshauptmann
  /-- § 16 Abs 1: nicht öffentliche Anlagen brauchen keine Konzession. -/
  | keineKonzession
  deriving DecidableEq, Repr

/-- §§ 13 Abs 1 und 14 Abs 1: wer entscheidet. Nicht öffentliche Anlagen: Landeshauptmann (Lesart, Kopf). -/
def behoerde (a : Art) (v : Verkehr) (s : Sache) : Behoerde :=
  if nichtOeffentlich a v then
    match s with
    | .konzession => .keineKonzession
    | _ => .landeshauptmann
  else
    match a with
    | .sessellift | .kombilift => .landeshauptmann
    | .sesselbahn =>
      match s with
      | .konzession | .baugenehmigung => .bundesminister
      | _ => .landeshauptmann
    | _ => .bundesminister

/-- §§ 13 Abs 1 Z 3 und 6, 14 Abs 1 Z 1 und 2: die Sesselbahn hat zwei Behörden. -/
theorem behoerde_sesselbahn :
    behoerde .sesselbahn .allgemein .konzession = .bundesminister ∧
    behoerde .sesselbahn .allgemein .baugenehmigung = .bundesminister ∧
    behoerde .sesselbahn .allgemein .betriebsbewilligung = .landeshauptmann ∧
    behoerde .sesselbahn .allgemein .umbau = .landeshauptmann ∧
    behoerde .sesselbahn .allgemein .anrainer = .landeshauptmann := by decide

/-- §§ 13, 14: Für die fünf Sachen dieses Moduls ist bei Standseil-, Pendel-, Kabinen- und Kombibahnen mit allgemeinem Verkehr
der Bundesminister zuständig, bei Sessel- und Kombiliften der Landeshauptmann. -/
theorem behoerde_uebrige (s : Sache) :
    behoerde .standseilbahn .allgemein s = .bundesminister ∧ behoerde .pendelbahn .allgemein s = .bundesminister ∧
    behoerde .kabinenbahn .allgemein s = .bundesminister ∧ behoerde .kombibahn .allgemein s = .bundesminister ∧
    behoerde .sessellift .allgemein s = .landeshauptmann ∧ behoerde .kombilift .allgemein s = .landeshauptmann := by
  cases s <;> decide

example : behoerde .schlepplift .allgemein .betriebsbewilligung = .landeshauptmann ∧
    behoerde .pendelbahn .werksverkehr .baugenehmigung = .landeshauptmann ∧
    zulassung .schlepplift .allgemein = .genehmigung ∧ zulassung .pendelbahn .allgemein = .konzession := by decide

/-! ## Geltungsbeginn -/

/-- Die hier modellierte Fassung gilt ab dem 1. Dezember 2018 (BGBl. I Nr. 79/2018). -/
def geltend (stichtag : Datum) : Bool := Datum.le ⟨2018, 12, 1⟩ stichtag

/-- § 3 Abs 1 am Stichtag. -/
def ausgenommenZum (stichtag : Datum) (euAusnahme nurMaterial gewerblicherBetrieb : Bool) (v : Verkehr)
    (inbetriebnahme : Datum) : Option Bool :=
  if geltend stichtag then some (ausgenommen euAusnahme nurMaterial gewerblicherBetrieb v inbetriebnahme) else none

/-- § 16 Abs 1 am Stichtag. -/
def zulassungZum (stichtag : Datum) (a : Art) (v : Verkehr) : Option Zulassung :=
  if geltend stichtag then some (zulassung a v) else none

/-- § 16 Abs 2 am Stichtag. -/
def neueZulassungZum (stichtag : Datum) (a : Art) (systemGeaendert : Bool) (trasse station : Wertung) : Option Wertung :=
  if geltend stichtag then some (neueZulassungNoetig a systemGeaendert trasse station) else none

/-- §§ 13, 14 am Stichtag. -/
def behoerdeZum (stichtag : Datum) (a : Art) (v : Verkehr) (s : Sache) : Option Behoerde :=
  if geltend stichtag then some (behoerde a v s) else none

/-- Der 1. Dezember 2018 ist der erste Tag der modellierten Fassung. -/
theorem geltung_grenzen :
    zulassungZum ⟨2018, 12, 1⟩ .schlepplift .allgemein = some .genehmigung ∧
    zulassungZum ⟨2018, 11, 30⟩ .schlepplift .allgemein = none ∧
    behoerdeZum ⟨2018, 11, 30⟩ .sesselbahn .allgemein .konzession = none ∧
    behoerdeZum ⟨2030, 1, 1⟩ .sesselbahn .allgemein .konzession = some .bundesminister ∧
    ausgenommenZum ⟨2018, 11, 30⟩ false true false .allgemein ⟨2000, 1, 1⟩ = none ∧
    neueZulassungZum ⟨2030, 1, 1⟩ .pendelbahn true .nein .nein = some .ja := by decide +kernel

end AustrianLawLean.SeilbG.Anlage
