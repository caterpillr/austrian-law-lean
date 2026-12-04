/-!
# Stillhaltefrist und Zuschlagserteilung (§ 144 BVergG 2018)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. BVergG 2018 § 144 (`NOR40276077`). Das Gesetz heißt
im RIS „BVergG 2018“ (Gesetzesnummer 20010295).

Zitate:
* **§ 144 Abs 1 BVergG 2018:** „Der öffentliche Auftraggeber darf den Zuschlag bei sonstiger absoluter
  Nichtigkeit nicht vor Ablauf der Stillhaltefrist erteilen. Die Stillhaltefrist beginnt mit der
  Übermittlung bzw. Bereitstellung der Mitteilung der Zuschlagsentscheidung. Sie beträgt bei einer
  Übermittlung bzw. Bereitstellung auf elektronischem Weg 10 Tage, bei einer Übermittlung über den
  Postweg oder einen anderen geeigneten Weg 15 Tage. Keine Stillhaltefrist besteht, wenn eine Leistung
  aufgrund einer Rahmenvereinbarung oder eines dynamischen Beschaffungssystems vergeben werden soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "BVergG 2018 §144" --gericht Vwgh` (3 Treffer, alle Ro 2023/04/0039, 3.7.2025).
Nur was im Wortlaut steht:
* **Ro 2023/04/0039 (VwGH, Rechtssatz J01):** „§ 144 Abs. 1 BVergG 2018 knüpft wörtlich die Sanktion der
  absoluten Nichtigkeit an die Nichteinhaltung der Stillhaltefrist, nicht jedoch an die Unterlassung der
  Mitteilung der Zuschlagsentscheidung. Wurde hingegen die Mitteilung der Zuschlagsentscheidung
  rechtswidrig unterlassen - und damit eine Stillhaltefrist gar nicht ausgelöst -, steht dies nach dem
  Gesetzeswortlaut der Gültigkeit eines dennoch abgeschlossenen Vertrages per se nicht entgegen.“
  Das Modell unterscheidet deshalb beide Fälle (`Ergebnis.nichtPerSeNichtig`).

## Befunde

* **Postweg dauert fünf Tage länger (`post_laenger_als_elektronisch`):** 10 Tage elektronisch, 15 Tage
  sonst; bei Rahmenvereinbarung und dynamischem Beschaffungssystem keine Stillhaltefrist.
* **Zu früh ist absolut nichtig (`zu_frueh_absolut_nichtig`):** Ein Zuschlag, der vor Ablauf der Frist
  erteilt wird, ist im Modell absolut nichtig; ein späterer Zuschlag nicht (aus diesem Grund).
* **Unterlassene Mitteilung ist nicht „absolut nichtig“ (`ohne_mitteilung_nicht_per_se_nichtig`):**
  Wurde die Mitteilung der Zuschlagsentscheidung nicht übermittelt, läuft keine Stillhaltefrist; der
  Vertrag ist nach dem VwGH nicht per se ungültig, kann aber im Nachprüfungsverfahren (§ 334 Abs 3
  Z 4) festgestellt und für nichtig erklärt werden (nicht modelliert).

**Annahmen:** Die Fristberechnung ist vereinfacht: Der Tag der Übermittlung zählt nicht mit, die Frist
von `n` Tagen endet mit Ablauf des Tages `Beginn + n`; ein Zuschlag ist am Tag `t` zulässig, wenn
`Beginn + n < t`. Die genauen Regeln der Fristberechnung (Wochenenden, Feiertage, Tagesende) sind nicht
modelliert.

## Nicht modelliert

* Die Mitteilung der Zuschlagsentscheidung selbst (Inhalt, Adressaten), § 144 Abs 2 (Mitteilung an die
  verbliebenen Bieter), die Zuschlagsfrist und der Vertragsabschluss (§ 145), die Nachprüfung (§ 334).
* Der Tag der „Übermittlung bzw. Bereitstellung“ (Zugang) ist der Parameter `beginn`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVergG.Zuschlag

/-- Wie die Mitteilung der Zuschlagsentscheidung übermittelt wurde (§ 144 Abs 1 Satz 3 und 4). -/
inductive Weg where
  /-- Elektronisch übermittelt oder bereitgestellt: 10 Tage. -/
  | elektronisch
  /-- Über den Postweg oder einen anderen geeigneten Weg: 15 Tage. -/
  | postOderAnderer
  /-- Leistung aufgrund einer Rahmenvereinbarung oder eines dynamischen Beschaffungssystems: keine
      Stillhaltefrist. -/
  | rahmenvereinbarungOderDBS
  deriving DecidableEq, Repr

/-- § 144 Abs 1: Dauer der Stillhaltefrist in Tagen. -/
def dauer : Weg → Nat
  | .elektronisch => 10
  | .postOderAnderer => 15
  | .rahmenvereinbarungOderDBS => 0

/-- Beurteilung eines Zuschlags. -/
inductive Ergebnis where
  /-- Der Zuschlag ist (aus diesem Grund) nicht zu beanstanden. -/
  | zulaessig
  /-- Vor Ablauf der Stillhaltefrist: absolut nichtig (§ 144 Abs 1 Satz 1). -/
  | absolutNichtig
  /-- Mitteilung der Zuschlagsentscheidung wurde unterlassen: keine Stillhaltefrist ausgelöst; nach dem
      VwGH nicht per se ungültig, aber im Nachprüfungsverfahren angreifbar (nicht modelliert). -/
  | nichtPerSeNichtig
  deriving DecidableEq, Repr

/-- § 144 Abs 1: Beurteilung eines Zuschlags am Tag `tag`, wenn die Mitteilung am Tag `beginn` auf dem
    Weg `weg` übermittelt wurde (`mitteilungUnterlassen`: keine Mitteilung). Ohne Stillhaltefrist
    (Rahmenvereinbarung, dynamisches Beschaffungssystem) ist der Zuschlag aus diesem Grund immer
    zulässig. -/
def zuschlag (mitteilungUnterlassen : Bool) (weg : Weg) (beginn tag : Nat) : Ergebnis :=
  if weg == .rahmenvereinbarungOderDBS then .zulaessig
  else if mitteilungUnterlassen then .nichtPerSeNichtig
  else if beginn + dauer weg < tag then .zulaessig
  else .absolutNichtig

/-- Befund: Der Postweg verlängert die Stillhaltefrist um fünf Tage; bei Rahmenvereinbarung gibt es
    keine. -/
theorem post_laenger_als_elektronisch :
    dauer .postOderAnderer = dauer .elektronisch + 5 ∧ dauer .rahmenvereinbarungOderDBS = 0 := by
  decide

/-- Befund: Zu früh erteilt ist absolut nichtig, rechtzeitig erteilt zulässig, an den Grenztagen:
    Mitteilung am Tag 0 elektronisch: Zuschlag am Tag 10 zu früh, am Tag 11 zulässig. -/
theorem zu_frueh_absolut_nichtig :
    zuschlag false .elektronisch 0 10 = .absolutNichtig ∧
    zuschlag false .elektronisch 0 11 = .zulaessig ∧
    zuschlag false .postOderAnderer 0 11 = .absolutNichtig ∧
    zuschlag false .postOderAnderer 0 16 = .zulaessig := by
  decide

/-- Befund: Ohne Mitteilung läuft keine Stillhaltefrist; der Zuschlag ist dann nach dem VwGH nicht per
    se nichtig (Ro 2023/04/0039). -/
theorem ohne_mitteilung_nicht_per_se_nichtig :
    zuschlag true .elektronisch 0 5 = .nichtPerSeNichtig ∧
    zuschlag true .postOderAnderer 0 100 = .nichtPerSeNichtig := by
  decide

/-- Befund: Bei Rahmenvereinbarung oder dynamischem Beschaffungssystem ist der Zuschlag aus diesem
    Grund nie nichtig. -/
theorem rahmenvereinbarung_keine_stillhaltefrist (m : Bool) (b t : Nat) :
    zuschlag m .rahmenvereinbarungOderDBS b t = .zulaessig := by
  simp [zuschlag]

/-- Befund: Die elektronische Mitteilung verzögert den Zuschlag nie länger als der Postweg: ist der
    Zuschlag auf dem Postweg am Tag `t` zulässig, dann auch bei elektronischer Mitteilung am selben
    Tag (die kürzere Frist). -/
theorem elektronisch_nie_spaeter (b t : Nat)
    (h : zuschlag false .postOderAnderer b t = .zulaessig) :
    zuschlag false .elektronisch b t = .zulaessig := by
  have hb : b + 15 < t := by
    by_cases hc : b + 15 < t
    · exact hc
    · simp [zuschlag, dauer, hc] at h
  have hb' : b + 10 < t := by omega
  simp [zuschlag, dauer, hb']

/-- Beispiele für jeden Ausgang (Nicht-Leerheit). -/
example :
    zuschlag false .elektronisch 0 11 = .zulaessig ∧
    zuschlag false .elektronisch 0 5 = .absolutNichtig ∧
    zuschlag true .elektronisch 0 5 = .nichtPerSeNichtig := by
  decide

end AustrianLawLean.BVergG.Zuschlag
