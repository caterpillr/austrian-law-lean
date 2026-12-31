import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.SicherWerktag

set_option maxRecDepth 4000

/-!
# Kärntner Katastrophenhilfegesetz (K-KHG): Anmeldung von Entschädigungsforderungen (§ 8 Abs 5)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 10000076). § 8 ist in der Gesamtfassung ohne
frühere Fassung ausgewiesen (seit 27. 9. 1980, `LKT12000682`).

Zitat (wörtlich, gekürzt mit […]):
* **§ 8 Abs 5** (`LKT12000682`): „Forderungen nach Abs. 1 bis 4 sind binnen acht Wochen nach Eintritt des Schadens beim Land geltend zu
  machen. Nach Ablauf der Frist von acht Wochen kann der Schaden nur mehr dann geltend gemacht werden, wenn der Berechtigte nicht in der
  Lage war, seinen Anspruch anzumelden. […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 8 gilt in dieser Fassung seit dem 27. 9. 1980 (`fassungInkraft`); Schäden davor sind `offen`. Die Änderungen des K-KHG 2009 bis 2015 betreffen
§ 8 nicht. Die Anl. 1 enthält keine Fristregel für § 8.

## Rechtsprechung

Keine Entscheidung im Modell; die Abfrage ist ausstehend (Prüfblatt Abschnitt 3).

## Befunde

* **Acht Wochen sind 56 Tage (`anmeldefristEnde`)**: Der rechnerische Tag ist der Schadenstag plus 56 Tage. Die Frist beginnt mit dem Eintritt des
  Schadens, nicht mit seiner Entdeckung (Wortlaut).
* **Nach dem Fristende hängt alles an „nicht in der Lage“ (`anmeldungRechtzeitig`)**: Die späte Anmeldung ist nur zulässig, wenn der Berechtigte
  nicht in der Lage war. Diese Frage ist eine Wertung und steht als Eingabe. `ja` heißt rechtzeitig; `nein` heißt nicht zulässig, aber nur, wenn das
  Fristende sicher ein Werktag ist (Montag bis Freitag, kein Feiertag, `SicherWerktag.sicherWerktag`). Fällt das Ende auf einen Samstag, Sonntag
  oder Feiertag, bleibt es `offen`, weil die Verschiebung nicht geregelt ist (Lesart).
* **Frühjahr 2020 (COVID-19-VwBG §§ 1, 2)**: Ob die Frist des § 8 Abs 5 im Zeitraum 22. 3. bis 30. 4. 2020 gehemmt war, ist nicht geprüft. Ob der
  Anspruch gegen das Land eine Frist im Sinn dieser Regeln ist, ist eine Lesart. Eine Hemmung würde das Fristende verschieben; das Modell
  antwortet dann nicht „nein“, sondern „offen“, soweit die Frist ohne Verschiebung schon verstrichen wäre.

## Nicht modelliert

* § 8 Abs 1: angemessene Entschädigung für Zwangsrechte nach § 5 Abs 1 und 2, Minderung durch das Land, Ausschluss des entgangenen Gewinns.
  Die Höhe ist eine Wertung (Angemessenheit) und wird nicht berechnet.
* § 8 Abs 2 (Freiwillige Feuerwehren; § 47 des Kärntner Feuerwehrgesetzes) und Abs 4 (Heilungskosten, Invaliditätsrente, Bestattung, Hinterbliebene).
* § 8 Abs 3 (Ausschluss, soweit andere Ansprüche bestehen): Tatsachen aus anderen Verfahren.
* § 8 Abs 5 letzter Satz (Verfahren außer Streitsachen beim Bezirksgericht): Zuständigkeit, keine Frist.
-/

namespace AustrianLawLean.KtnKHG.Entschaedigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Gesamtfassung des § 8 gilt seit diesem Tag (Gesetz vom 27. 9. 1980, `LKT12000682`). -/
def fassungInkraft : Datum := ⟨1980, 9, 27⟩

/-- § 8 Abs 5: der rechnerische Tag, bis zu dem die Forderung „binnen acht Wochen nach Eintritt des Schadens“ angemeldet sein muss. -/
def anmeldefristEnde (schaden : Datum) : Datum := schaden.plusTage 56

/-- Ist die Forderung rechtzeitig angemeldet? Bis zum Ende `ja`. Danach `ja` bei „nicht in der Lage“, `nein` bei „nicht in der Lage“ verneint,
sofern das Ende sicher ein Werktag ist; sonst `offen`. Vor 27. 9. 1980 `offen`. -/
def anmeldungRechtzeitig (schaden anmeldung : Datum) (nichtInDerLage : Wertung) : Wertung :=
  if Datum.lt schaden fassungInkraft then .offen
  else if Datum.le anmeldung (anmeldefristEnde schaden) then .ja
  else if nichtInDerLage = .ja then .ja
  else if nichtInDerLage = .nein ∧ SicherWerktag.sicherWerktag (anmeldefristEnde schaden) = true then .nein
  else .offen

-- Ausgewiesen: 1. 1. 2026 plus 56 Tage ist Donnerstag, 26. 2. 2026; Frist sicher ein Werktag.
example : anmeldefristEnde ⟨2026, 1, 1⟩ = ⟨2026, 2, 26⟩ := by decide +kernel

example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 26⟩ .offen = .ja := by decide +kernel

-- Am Tag danach: ohne Auskunft `offen`, mit „nicht in der Lage“ rechtzeitig, mit verneinter Ausnahme `nein`.
example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ .offen = .offen := by decide +kernel

example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ .ja = .ja := by decide +kernel

example : anmeldungRechtzeitig ⟨2026, 1, 1⟩ ⟨2026, 2, 27⟩ .nein = .nein := by decide +kernel

-- Schaden am Sonntag 1. 2. 2026: das Ende 29. 3. 2026 ist auch ein Sonntag, also `offen` statt `nein`.
example : anmeldungRechtzeitig ⟨2026, 2, 1⟩ ⟨2026, 3, 30⟩ .nein = .offen := by decide +kernel

end AustrianLawLean.KtnKHG.Entschaedigung
