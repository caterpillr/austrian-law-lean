import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Verkehrsflächenbezeichnung: Namen, Verordnungen, Straßentafeln

Keine Rechtsauskunft. Siehe README.

Gesetz: Gesetz über die Bezeichnung von Verkehrsflächen und die Nummerierung von Gebäuden in Tirol (Gesetzesnummer 20000171,
RIS, Landesrecht Tirol), Fassung in Kraft am 1. Jänner 2027 (Zwischenspeicher, Abruf 31. Dezember 2026). Dokumentnummern:
Fassung: § 1 (`LTI40004879`), § 2 (`LTI40004880`), § 3 (`LTI40004881`). § 3 Abs 2 hat in der Fassung vom 1. Juni 2018 denselben Wortlaut wie heute; ältere Fassungen sind nicht gelesen.

Zitate (wörtlich, gekürzt):
* **§ 1 Abs 2:** „Namen lebender Personen dürfen nur mit deren Zustimmung zur Bezeichnung von Verkehrsflächen verwendet werden.“
* **§ 1 Abs 3:** „Verordnungen über die Bezeichnung von Verkehrsflächen dürfen nur geändert werden, wenn wichtige Gründe hiefür vorliegen.“
* **§ 3 Abs 2:** „mindestens vier Wochen vorher anzuzeigen“ (Anzeige des Arbeitsbeginns durch den Straßenverwalter).

Annahmen (Lesarten, im Modell ausdrücklich):
* **§ 1 Abs 2 (Zustimmung):** Die Tatsache, ob der Name einer lebenden Person entnommen ist, ist eine Eingabe. Ist der Name keiner
  lebenden Person entnommen, steht diese Vorschrift der Verwendung nicht entgegen; das Ergebnis `ja` heißt dann nur ‚nicht ausgeschlossen durch § 1 Abs 2‘.
* **§ 1 Abs 3 (wichtige Gründe):** Die Wertung ‚wichtige Gründe liegen vor‘ ist eine Eingabe. Fehlen sie, ist die Änderung `nein`. Liegen sie
  vor, ist die Änderung nicht schon zulässig, denn die Vorschrift nennt keine weitere Voraussetzung: `offen`.
* **§ 3 Abs 2 (Vorlauf):** „mindestens vier Wochen“ sind hier 28 Tage (Lesart: der Tag der Anzeige zählt nicht mit, der Arbeitsbeginn
  zählt als Tag der Frist). Der Vorlauf ist eine Mindestfrist und kein Fristende, daher keine Verschiebung.
* **§ 3 Abs 2 (Folgen):** Der Text nennt keine Folge einer verspäteten Anzeige. Das Modell sagt deshalb nur, ob die Frist gewahrt ist. Das Entfernungsrecht des Straßenverwalters, wenn die Gemeinde nicht rechtzeitig zustimmt, ist nicht modelliert; auch die Anzeige selbst (Inhalt, Zahl der Tafeln) wird nicht geprüft.

## Rechtsprechung

Keine Treffer in den RIS-Suchen vom 1. Jänner 2027 (Lvwg, Vwgh, Vfgh; Titel und Stichworte). Es ist kein Rechtssatz zugeschrieben.

## Nicht modelliert

* § 1 Abs 1 (Verordnung der Gemeinde über die Namen): Ermessen der Gemeinde („können“), zugleich eine Pflicht zur Benennung, soweit ‚erforderlich‘ ist;
  der Text enthält beides nebeneinander, das Modell lässt die Entscheidung der Gemeinde offen.
* § 2 (Anbringung und Gestaltung von Straßentafeln, Verordnung nach Abs 4): Gestaltung, Ermessen und die Duldungspflicht ohne Entschädigung.
* § 3 Abs 1 und 3 (Austausch und Wiederanbringung): Schadenersatz und Verweis auf § 2 Abs 3.
* § 6 (Erneuerung und Entfernung von Nummernschildern; Abs 3 gibt dem Eigentümer ein Entfernungsrecht mit unverzüglicher Anzeigepflicht, nicht modelliert) und § 7 (Verständigungspflicht): Pflichten ohne Frist, keine Rechnung.
* § 8 (eigener Wirkungsbereich) und § 11 (Datenschutz): keine Rechnung.

## Geltungsbeginn

Die Regeln gelten für die Fassung in Kraft am 1. Jänner 2027; § 1 Abs 3 und § 3 Abs 2 sind seit 1992 unverändert.
Bezeichnungen und Nummern, die am 1. Februar 1992 bestanden, gelten nach § 10 als nach diesem Gesetz vorgenommen.

Keine Rechtsauskunft. Siehe README.

## Stellen

* @nicht-modelliert 20000171/p1/abs1/satz1: Benennung durch Verordnung der Gemeinde: Ermessen bzw. Erforderlichkeit; das Modell entscheidet nicht, ob ein Name zu vergeben ist.
* @nicht-modelliert 20000171/p1/abs1/satz2: Benennung durch Verordnung der Gemeinde: Ermessen bzw. Erforderlichkeit; das Modell entscheidet nicht, ob ein Name zu vergeben ist.
* @key 20000171/p1/abs2
* @key 20000171/p1/abs3
* @nicht-modelliert 20000171/p3/abs1/satz1: Verweis auf § 2 Abs 3: Mitteilung und Duldung ohne Frist.
* @nicht-modelliert 20000171/p3/abs1/satz2: Schadenersatz und ordentliche Gerichte: nicht gerechnet; Folge: zu Ansprüchen sagt das Modell nichts.
* @nicht-modelliert 20000171/p3/abs1/satz3: Schadenersatz und ordentliche Gerichte: nicht gerechnet; Folge: zu Ansprüchen sagt das Modell nichts.
* @key 20000171/p3/abs2/satz1
* @nicht-modelliert 20000171/p3/abs2/satz2: Entfernung oder Zustimmung durch die Gemeinde und Recht des Straßenverwalters: nicht gerechnet.
* @nicht-modelliert 20000171/p3/abs2/satz3: Entfernung oder Zustimmung durch die Gemeinde und Recht des Straßenverwalters: nicht gerechnet.
* @nicht-modelliert 20000171/p3/abs2/satz4: Sinngemäße Geltung für Gebäude und Anlagen und Bescheid im Streit: nicht gerechnet.
* @nicht-modelliert 20000171/p3/abs2/satz5: Sinngemäße Geltung für Gebäude und Anlagen und Bescheid im Streit: nicht gerechnet.
* @nicht-modelliert 20000171/p3/abs2/satz6: Sinngemäße Geltung für Gebäude und Anlagen und Bescheid im Streit: nicht gerechnet.
* @nicht-modelliert 20000171/p3/abs3: Wiederanbringung: Verweis auf § 2 Abs 3, ohne Frist.
-/

namespace AustrianLawLean.TirolStrassenNum

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 1 Abs 2: Der Name einer lebenden Person darf nur mit ihrer Zustimmung verwendet werden. `lebendeNamensgeber` ist die Tatsache,
    ob der Name einer lebenden Person entnommen ist; ist das nicht der Fall, steht § 1 Abs 2 nicht entgegen (`ja`). -/
def namensverwendungNichtAusgeschlossen (lebendeNamensgeber : Bool) (zustimmung : Wertung) : Wertung :=
  if lebendeNamensgeber then zustimmung else .ja

/-- § 1 Abs 3: Eine Verordnung nach § 1 darf nur geändert werden, wenn wichtige Gründe vorliegen. Notwendige Bedingung:
    fehlen die Gründe (`nein`), ist die Änderung nicht zulässig (`nein`); liegen sie vor (`ja`) oder sind sie offen, ist die Änderung nicht schon
    zulässig, weil der Text keine weitere Voraussetzung nennt: `offen`. -/
def aenderungZulaessig (wichtigeGruende : Wertung) : Wertung :=
  match wichtigeGruende with
  | .nein => .nein
  | _ => .offen

/-- Der Vorlauf des § 3 Abs 2 (`mindestens vier Wochen vorher`), in Tagen. -/
def vorlaufTage : Nat := 28

/-- § 3 Abs 2 Satz 1: Die Anzeige ist rechtzeitig (`ja`), wenn der angegebene Arbeitsbeginn mindestens 28 Tage nach dem Tag der Anzeige liegt,
    sonst `nein`. `stichtag` ist der Tag, an dem die Regel gelten soll: vor dem 1. Februar 1992 gilt das Gesetz nicht, dort ist das Ergebnis
    `offen`.
    Überschneidet der Zeitraum von der Anzeige bis zum Arbeitsbeginn den Zeitraum 22. März bis 30. April 2020, kann der Vorlauf nach den
    COVID-19-Regeln gehemmt sein (nicht geprüft): `offen`. -/
def anzeigeFrist (stichtag anzeige arbeitsbeginn : Datum) : Wertung :=
  if Datum.lt stichtag ⟨1992, 2, 1⟩ then .offen
  else if Datum.le anzeige ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ arbeitsbeginn then .offen
  else if anzeige.toTag + vorlaufTage ≤ arbeitsbeginn.toTag then .ja
  else .nein

/-- Eine namensgebende Person ohne Zustimmung: `nein`; für eine nicht lebende Person steht § 1 Abs 2 nicht entgegen (`ja`). -/
example : namensverwendungNichtAusgeschlossen true .nein = .nein := rfl

example : namensverwendungNichtAusgeschlossen false .nein = .ja := rfl

/-- Mit `aenderungZulaessig` ist eine Änderung ohne wichtige Gründe nicht zulässig. -/
example : aenderungZulaessig .nein = .nein := rfl

/-- Vorhandene wichtige Gründe machen die Änderung nicht schon zulässig: das Ergebnis ist offen. -/
example : aenderungZulaessig .ja = .offen := rfl

/-- Eine Änderung ist nie schon `ja`: die Vorschrift ist nur eine notwendige Bedingung. -/
theorem aenderung_nie_sicher (w : Wertung) : aenderungZulaessig w ≠ .ja := by
  cases w <;> simp [aenderungZulaessig]

/-- Die Anzeige am 1. März 2027 für einen Arbeitsbeginn am 29. März 2027 (28 Tage später) ist rechtzeitig. -/
example : anzeigeFrist ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja := by decide

/-- Einen Tag weniger reicht nicht: am 28. März 2027 liegen nur 27 Tage zwischen Anzeige und Arbeitsbeginn. -/
example : anzeigeFrist ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ = .nein := by decide

/-- Ein Zeitraum, der die COVID-19-Regeln von 2020 berührt, ist `offen`, auch wenn die Tage sonst reichen. -/
example : anzeigeFrist ⟨2020, 1, 1⟩ ⟨2020, 4, 1⟩ ⟨2020, 5, 20⟩ = .offen := by decide

/-- Vor 1992 ist nichts gelesen: `offen`, nicht `nein`. -/
example : anzeigeFrist ⟨1990, 1, 1⟩ ⟨1990, 3, 1⟩ ⟨1990, 3, 29⟩ = .offen := by decide

/-! ## Grenzfälle (Mutationsprüfung)

Gleichwertige Überlebende: keine bekannt.
-/

/-- Beginn des Gesetzes und Grenzen des Zeitraums der COVID-19-Regeln. -/
example : anzeigeFrist ⟨1992, 1, 31⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .offen ∧
    anzeigeFrist ⟨1992, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧
    anzeigeFrist ⟨2027, 1, 1⟩ ⟨2020, 4, 30⟩ ⟨2020, 6, 30⟩ = .offen ∧
    anzeigeFrist ⟨2027, 1, 1⟩ ⟨2020, 5, 1⟩ ⟨2020, 6, 30⟩ = .ja ∧
    anzeigeFrist ⟨2027, 1, 1⟩ ⟨2020, 2, 1⟩ ⟨2020, 3, 22⟩ = .offen ∧
    anzeigeFrist ⟨2027, 1, 1⟩ ⟨2020, 2, 1⟩ ⟨2020, 3, 21⟩ = .ja := by
  decide +kernel

end AustrianLawLean.TirolStrassenNum
