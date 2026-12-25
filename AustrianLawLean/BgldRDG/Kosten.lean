import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.BgldRDG.Strafen

/-!
# Kostenersatz im Burgenländischen Rettungsgesetz 2024 (§ 13 Bgld. RettungsG 2024)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Burgenländisches Rettungsgesetz 2024, LGBl. Nr. 18/2024). Dokumentnummer
§ 13 (`LBG40026282`).

Zitat:
* **§ 13 Bgld. RettungsG 2024 (Kostenersatz):** „Die Verpflichtung zur Hilfeleistung durch die anerkannten Rettungsorganisationen
  berührt nicht deren Recht, den Ersatz der Kosten für den Transport oder für sonstige Leistungen zu verlangen. Wenn nicht besondere
  gesetzliche Bestimmungen oder Vereinbarungen über den Ersatz der Kosten einer Leistung des öffentlichen Rettungsdienstes bestehen,
  hat die Kosten für die Aufwendungen des Rettungseinsatzes derjenige zu tragen, zu dessen Gunsten der Rettungseinsatz erfolgt ist.“

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2024 (§ 21 Abs 1; gelesen am 25. Dezember 2026). Für Einsätze davor gibt `ergebnisAm` das Ergebnis
`nichtGeregelt` aus. Die Vorgängerregelung (Burgenländisches Rettungsgesetz 1995, § 21 Abs 2) ist nicht geprüft. Der Stichtag ist ein
Datum des Einsatzes (Tatsache).

Annahme: Es geht um einen Rettungseinsatz des öffentlichen Rettungsdienstes (§ 13 Satz 2). Ob die Regel auch einen bloßen
Krankentransport oder den besonderen Rettungsdienst (§ 9) erfasst, ist eine Wortlautfrage, die das Modell nicht entscheidet.

Lesart: ‚zu dessen Gunsten der Rettungseinsatz erfolgt ist‘ ist eine Wertung über den Begünstigten. Das Modell nimmt die Wertung als
Eingabe; es entscheidet nicht, ob ein Einsatz einem Einzelnen oder der Allgemeinheit dient. Ist das offen, bleibt das Ergebnis offen.

## Rechtsprechung

Abfrage am 25. 12. 2026 (`ris_gate.py tools/ris.py judikatur`): Suchworte „Rettungsgesetz“, bei VwGH und LVwG, in den Rechtssätzen
und in den Entscheidungstexten. Keine Entscheidung zu § 13 Bgld. RettungsG 2024; die Treffer betreffen andere Länder oder Gesetze
(siehe `BgldRDG/Strafen`).

## Befunde

* **Schweigen ist nicht ‚nein‘:** Ist die Person nicht begünstigt, legt § 13 ihr keine Kosten auf; das Modell sagt
  ‚nicht geregelt‘, nie ‚kostenfrei‘.
* **Eine besondere Regelung geht vor:** Besteht eine besondere gesetzliche Bestimmung oder eine
  Vereinbarung, greift § 13 nicht; die Ersatzpflicht richtet sich nach ihr.
* **Keine Ausnahme vom Ersatz** (Befund, nicht als Satz): Anders als in Salzburg (§ 4a Abs 2) und Vorarlberg (§ 8 Abs 4) sieht § 13
  kein Absehen aus Billigkeit und keinen Ausschluss bei fehlendem Verschulden vor. Das Modell führt daher keine solche Wertung.
* **Keine Zahlungsfrist und kein Bescheid im Gesetz**: die Vorschreibung ist nicht geregelt (Befund).

## Nicht modelliert

* **Das Recht der Organisationen auf Ersatz** (§ 13 Satz 1, „berührt nicht deren Recht … zu verlangen“): Das Gesetz gibt der
  Organisation das Recht, Kosten zu verlangen; das Modell sagt nur, wer nach Satz 2 zu tragen hat, nicht, ob und in welcher Höhe
  die Organisation fordert.
* **Entschädigung und Frist nach § 16 Abs 3 bis 5**: Für beigestellte Sachen, das Betreten von Grund und Baulichkeiten verlangt das
  Gesetz eine angemessene Entschädigung; der Anspruch gegenüber der Gemeinde ist bei sonstigem Verlust binnen vier Wochen schriftlich
  geltend zu machen. Das ist keine Kostenregel im Sinn des § 13 und ist nicht modelliert.
* Die Bereitstellung bei Veranstaltungen ‚auf Kosten des Veranstalters‘ (§ 3 Abs 1 Z 3); wo sie greift, ist sie als besondere
  Regelung einzugeben (`besondereRegelung`).
* Die Pflicht der Rettungsorganisationen selbst und die Hilfeleistungspflicht (§§ 15, 16 Abs 1 und 2).
* Der Rettungsbeitrag nach § 12 (jährlicher Beitrag von Gemeinden und Land an die Rettungsorganisationen, Höhe durch Verordnung der
  Landesregierung). Er ist kein Einzelkostenersatz, sondern eine Finanzierung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Bgld. RettungsG 2024 (Kostenersatz beim Begünstigten, besondere Regelungen gehen vor, Geltungsbeginn 1. 7. 2024) | `kein_nutzen_nicht_nein`, `besondere_regel_vorrang` (beide liest die Definition ab)

namespace AustrianLawLean.BgldRDG.Kosten

open AustrianLawLean.Grundlagen.Wertung

/-- Ein Sachverhalt. `besondereRegelung` ist eine Tatsache; `zuGunsten` ist die Wertung, wer begünstigt ist, ohne Voreinstellung. -/
structure Lage where
  /-- Eine besondere gesetzliche Bestimmung oder Vereinbarung über den Ersatz dieser Leistung besteht (Tatsache). -/
  besondereRegelung : Bool
  /-- Der Einsatz ist zu dessen Gunsten erfolgt, der nach § 13 zahlen soll (Wertung). -/
  zuGunsten : Wertung
  deriving Repr

/-- Das Ergebnis nach § 13. `offen` heißt: die Wertung ist nicht entschieden. -/
inductive Ergebnis
  /-- Der Begünstigte trägt die Kosten. -/
  | kostenpflichtig
  /-- Eine besondere Regelung gilt; § 13 greift nicht. -/
  | besondereRegelung
  /-- Das Gesetz sagt zu diesem Fall nichts („nicht geregelt“, nie „kostenfrei“ und nie „nein“). -/
  | nichtGeregelt
  /-- Die Wertung, wer begünstigt ist, ist nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 13 Bgld. RettungsG 2024: Vorrang der besonderen Regelung, sonst der Begünstigte. Feststehend schlägt offen: ist die
    besondere Regelung vorhanden, ist das Ergebnis diese, auch wenn die Begünstigung offen ist. -/
def Lage.ergebnis (l : Lage) : Ergebnis :=
  if l.besondereRegelung then
    .besondereRegelung
  else
    match l.zuGunsten with
    | .ja => .kostenpflichtig
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Gibt es eine besondere Regelung, greift § 13 nicht, unabhängig vom Begünstigten (ausgewiesen: liest die Definition ab). -/
theorem besondere_regel_vorrang (l : Lage) (h : l.besondereRegelung = true) :
    l.ergebnis = .besondereRegelung := by
  unfold Lage.ergebnis
  simp [h]

/-- Ohne besondere Regelung legt § 13 einer nicht begünstigten Person keine Kosten auf; das Modell sagt ‚nicht geregelt‘
(ausgewiesen: liest die Definition ab). -/
theorem kein_nutzen_nicht_nein (l : Lage) (h1 : l.besondereRegelung = false) (h2 : l.zuGunsten = .nein) :
    l.ergebnis = .nichtGeregelt := by
  unfold Lage.ergebnis
  simp [h1, h2]

/-- Der Stichtag des Einsatzes (§ 21 Abs 1): vor dem 1. Juli 2024 gibt das Modell „nicht geregelt“ aus, nicht eine Kostenpflicht. -/
def ergebnisAm (stichtag : AustrianLawLean.Grundlagen.Datum) (l : Lage) : Ergebnis :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag AustrianLawLean.BgldRDG.Strafen.inkrafttreten then
    .nichtGeregelt
  else
    l.ergebnis

/-- Grenze: Ein Einsatz am 30. Juni 2024 ist nicht nach diesem Gesetz zu beurteilen, auch bei Begünstigtem. -/
example : ergebnisAm ⟨2024, 6, 30⟩ (Lage.mk false .ja) = .nichtGeregelt := rfl

/-- Grenze: Ein Einsatz am 1. Juli 2024 wird nach § 13 beurteilt. -/
example : ergebnisAm ⟨2024, 7, 1⟩ (Lage.mk false .ja) = .kostenpflichtig := rfl

/-- Beispiel: Begünstigter ohne besondere Regelung: kostenpflichtig. -/
example : (Lage.mk false .ja).ergebnis = .kostenpflichtig := rfl

/-- Beispiel: besondere Regelung, auch wenn ein Begünstigter da ist: keine Anwendung von § 13. -/
example : (Lage.mk true .ja).ergebnis = .besondereRegelung := rfl

/-- Beispiel: weder besondere Regelung noch Begünstigter: nicht geregelt. -/
example : (Lage.mk false .nein).ergebnis = .nichtGeregelt := rfl

/-- Beispiel: Gemeinwohl oder Einzelnutzen nicht entschieden: offen. -/
example : (Lage.mk false .offen).ergebnis = .offen := rfl

end AustrianLawLean.BgldRDG.Kosten
