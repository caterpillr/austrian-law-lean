import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberg, Feuerpolizeiordnung II. Hauptstück: Personenkreis der Dienstpflicht (Männer von 18 bis 60)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über das Feuerpolizeiwesen im Lande Vorarlberg (Feuerpolizeiordnung; Gesetzesnummer 20000264;
Gesetz selbst, nicht ein ‚Feuerwehrgesetz‘). Gesamtfassung abgerufen am 15. Dezember 2026, letzte Änderung LGBl. Nr. 43/2022.
§ 15 Abs 1 `LVB40003639` (gültig ab 1. Jänner 2014). Zitiert, nicht modelliert: § 30 Abs 1 `LVB40003642`, § 36 Abs 3 `LVB40003646` (beide Fassung LGBl.Nr. 44/2013). § 15 steht im II. Hauptstück („Brandbekämpfung“), die Feuerwehr
selbst im III. Hauptstück.

**§ 15 Abs 1 Feuerpolizeiordnung (Wortlaut):** „Alle in der Gemeinde ständig wohnhaften Männer im Alter von 18 bis
60 Jahren sind auch außerhalb des Brandfalles zur Dienstleistung in der Feuerwehr nach Maßgabe des bestehenden Bedarfes
und der nachfolgenden Bestimmungen verpflichtet.“

Modelliert werden nur die Merkmale des Personenkreises nach § 15 Abs 1 (Mann, ständig in der Gemeinde wohnhaft, Alter).
Der ständige Wohnsitz in der Gemeinde ist eine Tatsache (Parameter `staendigWohnhaft`). Ob eine Person tatsächlich
dienstpflichtig ist, hängt zusätzlich von den Befreiungen des § 16 Abs 1 ab, die das Modell nicht prüft; `vbgPersonenkreis`
sagt deshalb nur, ob jemand zum Personenkreis des § 15 Abs 1 gehört.

## Lesarten

* **„Im Alter von 18 bis 60 Jahren“ (offen an der Grenze 60):** Das Alter 18 ist erfasst. Ob das Alter 60 erfasst ist,
  entscheidet das Modell nicht: „im Alter von 18 bis 60 Jahren“ legt nahe, dass ein Sechzigjähriger noch erfasst ist,
  § 36 Abs 3 (nicht modelliert) umschreibt den Kreis der Männer für die Ortsfeuerwehr aber
  „vom vollendeten 18. bis zum vollendeten 60. Lebensjahr“, was mit dem 60. Geburtstag enden kann (zwei Stellen desselben
  Gesetzes: § 15 Abs 1 und § 36 Abs 3; mit § 30 Abs 1 sind es drei). Für das Alter 60 liefert `vbgPersonenkreis` daher `.offen`.
* **Männer (Wortlaut):** Die Verpflichtung nach § 15 Abs 1 trifft nach dem Wortlaut nur Männer (Umkehrschluss: Frauen sind nach dieser Stelle nicht verpflichtet; andere Normen sind nicht geprüft). Ob diese Unterscheidung mit dem
  Gleichheitsgebot vereinbar ist, ist eine Rechtsfrage, die das Modell nicht entscheidet; das Modell bildet den
  geltenden Wortlaut ab.

## Nicht modelliert

* Die freiwillige Meldung (§ 30 Abs 1), die Befreiungen (§ 16 Abs 1), die Hilfspflicht (§ 14), die Heranziehung und der
  Kommandant (§§ 36, 37) stehen in `VbgFwG.Mitglieder`. Ein `.ja` von `vbgPersonenkreis` heißt deshalb noch nicht, dass
  die Person dienstpflichtig ist.
* Die Verordnung zur Feuerwehrmedaille und die Durchführungsverordnung: nicht gelesen.

## Rechtsprechung

Keine gefundene Entscheidung des VwGH oder LVwG Vbg zu § 15 Abs 1 (Suche im RIS am 15. Dezember 2026). Das Modell
folgt dem Wortlaut.

## Befunde

* **Personenkreis nur Männer (`vbgPersonenkreis`):** Frauen gehören nach dem Wortlaut des § 15 Abs 1 nicht zum
  Personenkreis der Dienstpflicht, unabhängig vom Alter (`vbg_frau_nicht_verpflichtet`). Das heißt nicht, dass Frauen nicht in die
  Feuerwehr dürfen: § 30 Abs 1 lässt sie von 16 bis 60 Jahren auf freiwillige Meldung zu (nicht modelliert).
* **Grenzen beidseitig (`vbg_grenzen`):** Das Alter 17 und 61 sind nicht erfasst, 18 und 59 erfasst, 60 offen.
-/

-- Modultabelle: § 15 Abs 1 Feuerpolizeiordnung Vorarlberg (Personenkreis der Dienstpflicht: Männer 18 bis 60) | `vbg_grenzen`, `vbg_frau_nicht_verpflichtet`

namespace AustrianLawLean.VbgFwG.Dienstpflicht

open AustrianLawLean.Grundlagen.Wertung

/-- § 15 Abs 1 Feuerpolizeiordnung, Alter „von 18 bis 60 Jahren“ (ganze Jahre): unter 18 `.nein`, 18 bis 59 `.ja`,
60 `.offen` (siehe Dateikopf, § 36 Abs 3), ab 61 `.nein`. -/
def vbgAlter (alter : Nat) : Wertung :=
  if alter < 18 then .nein
  else if alter < 60 then .ja
  else if alter = 60 then .offen
  else .nein

/-- § 15 Abs 1 Feuerpolizeiordnung: gehört die Person zum Personenkreis der Dienstpflicht (Mann, ständig in der Gemeinde
wohnhaft, Alter nach `vbgAlter`)? Die Befreiungen des § 16 Abs 1 sind nicht geprüft; `.ja` heißt nur, dass die Person
zum Personenkreis des § 15 Abs 1 gehört, nicht, dass sie dienstpflichtig ist. -/
def vbgPersonenkreis (maennlich staendigWohnhaft : Bool) (alter : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool (maennlich && staendigWohnhaft)) (vbgAlter alter)

/-- Grenzen beidseitig für einen ständig in der Gemeinde wohnhaften Mann: 17 nein, 18 und 59 ja, 60 offen, 61 nein. -/
theorem vbg_grenzen :
    vbgPersonenkreis true true 17 = .nein ∧ vbgPersonenkreis true true 18 = .ja ∧
    vbgPersonenkreis true true 59 = .ja ∧ vbgPersonenkreis true true 60 = .offen ∧
    vbgPersonenkreis true true 61 = .nein := by
  decide

/-- Für jedes Alter, auch das offene Alter 60: ohne das Merkmal „Mann“ nicht im Personenkreis des § 15 Abs 1 (das
fehlende Merkmal steht fest und geht der offenen Altersgrenze vor). -/
theorem vbg_frau_nicht_verpflichtet (wohnhaft : Bool) (alter : Nat) :
    vbgPersonenkreis false wohnhaft alter = .nein := by
  unfold vbgPersonenkreis
  cases vbgAlter alter <;> rfl

example : vbgPersonenkreis true true 40 = .ja := by decide

end AustrianLawLean.VbgFwG.Dienstpflicht
