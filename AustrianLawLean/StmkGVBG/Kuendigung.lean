import AustrianLawLean.GVBG.Kuendigungsfrist
import AustrianLawLean.GVBG.Befristung

/-!
# Steiermärkisches Gemeinde-Vertragsbedienstetengesetz 1962: Probe, Befristung, Kündigung (§§ 8, 35, 36)

Fassung: RIS (Landesrecht Steiermark, Gesetzesnummer 20001642, Gemeinde-Vertragsbedienstetengesetz 1962),
geltende Fassung am 16. Dezember 2026. Quellen: § 8 Abs 4 (`LST40030905`), § 35 Abs 1 (`LST40027538`), § 36 Abs 1
(`LST40027539`, die Tabelle steht im Modul `GVBG.Kuendigungsfrist`). Alle Zitate stammen aus dem Abruf vom 16. 12. 2026,
CC BY 4.0.

Zitate:
* **§ 8 Abs 4 Satz 2 (Befristung):** „Ein Dienstverhältnis, das auf bestimmte Zeit eingegangen worden ist,
  kann auf bestimmte Zeit zweimal verlängert werden; diese Verlängerungen dürfen insgesamt zwei Jahre nicht überschreiten.“
* **§ 8 Abs 4 Satz 4 (Probe):** „Ein Dienstverhältnis auf Probe kann nur für die Höchstdauer von drei Monaten eingegangen werden.“
* **§ 35 Abs 1:** „Der Dienstgeber kann ein Dienstverhältnis, das ununterbrochen 1 Jahr gedauert hat, nur schriftlich und
  mit Angabe des Grundes kündigen. An Stelle des einjährigen Zeitraumes tritt ein solcher von 2 Jahren, wenn das Ausmaß der
  Wochenarbeitszeit weniger als die Hälfte der für einen vollbeschäftigten Vertragsbediensteten vorgeschriebenen Arbeitszeit
  beträgt.“

## Lesarten

* **Dauer in vollen Monaten.** Das Gesetz spricht von der Dauer des Dienstverhältnisses, nicht davon, wie sie zu zählen ist. Das
  Modell rechnet in vollen Monaten; ein angefangener Monat zählt nicht mit. Ein Tag mehr oder weniger kann eine Stufe verschieben.
* **Verlängerungen.** „Diese Verlängerungen dürfen insgesamt zwei Jahre nicht überschreiten“ wird als Summe der Dauer der
  Verlängerungen gelesen (höchstens 24 Monate), nicht als Gesamtdauer des Vertrags.
* **Angabe des Grundes.** Nach der Schwelle braucht die Kündigung einen Grund im Sinn des § 35 Abs 2. Lesart: Der Grund
  muss bestehen, nicht nur angegeben werden (wie in Salzburg).
* **Teilzeit.** Ob das Ausmaß „weniger als die Hälfte“ beträgt, ist eine Tatsache. Sie kommt als Eingabe (`halbzeitUnter`)
  und wird nicht geschätzt.

## Rechtsprechung

Abfrage im RIS am 16. 12. 2026 zu den Gemeinde-Vertragsbedienstetengesetzen: Justiz ((Stichwort Kündigung), „Gemeinde-Vertragsbedienste“), Vwgh und Lvwg („Vertragsbedienstetengesetz“): keine Treffer. Das Modell setzt nur den Wortlaut um.

## Befunde

(Probe und Befristung: `GVBG.Befristung.probe_hoechstens_drei_monate`, `GVBG.Befristung.verlaengerung_zwei_jahre`.)

* **`kuendigungsfrist_monoton` (Modul `GVBG.Kuendigungsfrist`):** Die Frist wächst mit der Dienstzeit nie zurück.
* **`kuendigung_grund_ab_zwoelf_monaten`:** Ab zwölf Monaten Dienstzeit ist eine Kündigung nur mit Grund zulässig (Vollzeit).
  Das Modell prüft nur die Schwelle; die Schriftform und das Bestehen des Grundes (§ 35 Abs 2) sind nicht modelliert. Bei weniger als der halben Wochenarbeitszeit verschiebt sich die Schwelle auf 24 Monate.

## Nicht modelliert

* § 35 Abs 2 (Kündigungsgründe; die Wertungen „gröbliche Verletzung“, „abträglich“ usw.) und dessen lit f (keine
  Kündigung wegen Organisationsänderung nach zehn Jahren Dienstzeit und Alter 50), lit g und h (Pensionsalter, Ruhegenuss).
* § 35 Abs 3 (Kündigungsbeschränkungen bei Frauen vor und nach der Niederkunft): verweist auf die allgemeinen Vorschriften.
* § 8 Abs 6 (Fortsetzung über die Befristung hinaus gilt als unbefristet) und § 8 Abs 4 Satz 5 bis 7 (Probezeit im
  Verhältnis zur erwarteten Dauer, Karenzvertretung). Probe und Befristung stehen im Modul `GVBG.Befristung`.
* § 37 (vorzeitige Auflösung, Entlassung) und die übrigen Abschnitte.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkGVBG.Kuendigung

open AustrianLawLean.GVBG.Kuendigungsfrist (Frist kuendigungsfrist)

/-- § 35 Abs 1: Schutzfrist für die Kündigung nur schriftlich und mit Grund (ein Jahr, bei weniger als halber
Wochenarbeitszeit zwei Jahre). `halbzeitUnter` ist eine Tatsache der Eingabe. -/
def schutzfristMonate (halbzeitUnter : Bool) : Nat :=
  if halbzeitUnter then 24 else 12

/-- § 35 Abs 1: Der Dienstgeber kann nur schriftlich und mit Angabe des Grundes kündigen, wenn die Schutzfrist
erreicht ist. -/
def kuendigungNurMitGrund (monate : Nat) (halbzeitUnter : Bool) : Bool :=
  decide (schutzfristMonate halbzeitUnter ≤ monate)

/-- Grenzen des Kündigungsschutzes: Vollzeit ab 12, Teilzeit ab 24 Monaten. -/
theorem kuendigung_grund_ab_zwoelf_monaten :
    kuendigungNurMitGrund 11 false = false ∧ kuendigungNurMitGrund 12 false = true ∧
    kuendigungNurMitGrund 23 true = false ∧ kuendigungNurMitGrund 24 true = true := by
  decide

/-- Beispiel: Ein Vollzeit-Vertragsbediensteter mit 24 Monaten Dienstzeit braucht für die Kündigung einen Grund, und
die Kündigungsfrist beträgt zwei Monate. Bei Teilzeit mit 24 Monaten ist die Schutzfrist gerade erreicht. -/
example : kuendigungNurMitGrund 24 false = true ∧ kuendigungsfrist 24 = .monate 2
    ∧ kuendigungNurMitGrund 24 true = true := by
  decide

end AustrianLawLean.StmkGVBG.Kuendigung
