import AustrianLawLean.ZPO.Fristberechnung125

/-!
# Notfristen in Arbeits- und Sozialrechtssachen: keine Hemmung nach § 222 ZPO (§ 39 Abs 4 ASGG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASGG (Gesetzesnummer `10000813`): § 39 (`NOR40124905`).

Zitate:
* **§ 39 Abs 4 ASGG** (`NOR40124905`): „§ 222 ZPO ist nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: `ris.py judikatur "ASGG §39" --gericht Justiz` (20 Treffer). Keine Entscheidung ist hier zitiert oder
ausgewertet.

## Befunde

* **Der Sommer verlängert vor den Arbeits- und Sozialgerichten nichts (`asg_sommer_keine_hemmung`):** Eine Notfrist von vier Wochen ab
  dem 1. Juli 2026 endet am 29. Juli 2026. Eine Berufungsfrist in einem gewöhnlichen Zivilverfahren läuft wegen der Hemmung bis
  1. September 2026 (`ZPO.Fristberechnung125.notfristEndeTag`).

## Nicht modelliert

* Die Länge der einzelnen Fristen, ihr Beginn (Zustellung) und die übrigen Besonderheiten des § 39 (Vertretung, Anleitung, Zustellung).
* Ob eine Frist eine Notfrist ist, prüft das Modul nicht; es rechnet nur das Ende ohne Hemmung.
* @nicht-modelliert 10000813/p39/abs1: Beschleunigungsgebot, Ladungen und § 439 ZPO: Verfahrensführung ohne Fristberechnung.
* @nicht-modelliert 10000813/p39/abs2: Anleitung, Protokollanbringen und Ladung für unvertretene Parteien: Pflichten des Gerichts.
* @nicht-modelliert 10000813/p39/abs3: Vertretung vor den Gerichten erster Instanz: kein Gegenstand der Fristberechnung.
* @nicht-modelliert 10000813/p39/abs5: Verfahrenshilfe: Entscheidung und Zustellung ohne Aufschub; kein Fristende.
* @nicht-modelliert 10000813/p39/abs6: Ausfertigung von Befund und Gutachten an die Parteien.
* @nicht-modelliert 10000813/p39/abs7: Belehrung in der Entscheidung über Rechtsmittel und Kosten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 39 Abs 4 ASGG | `asg_sommer_keine_hemmung`, `asg_wochenende`, `asg_nie_spaeter_als_mit_hemmung`

namespace AustrianLawLean.ASGG.Fristen

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Fristberechnung125 (notfristEndeTag Notfristlage)

/-- § 39 Abs 4 ASGG: Der letzte Tag einer Notfrist von `tage` Tagen ab dem Beginntag `b` in einer Arbeits- und Sozialrechtssache.
    § 222 ZPO gilt nicht, es gibt also keine Hemmung im Sommer und zu Weihnachten; § 126 Abs 2 ZPO und die Unterbrechung im Frühjahr
    2020 wirken wie sonst (`ZPO.Fristberechnung125.notfristEndeTag`).
    * @key 10000813/p39/abs4 -/
def notfristEndeArbeitsUndSozialsache (k : Fristkalender) (b tage : Tag) : Tag :=
  notfristEndeTag k .anderes Notfristlage.gewoehnlich b tage

/-- **Satz (Sommer):** Zustellung am 1. Juli 2026, vier Wochen: Ende am 29. Juli 2026. Die Berufungsfrist eines gewöhnlichen
    Zivilverfahrens endet wegen der Hemmung erst am 1. September 2026. -/
theorem asg_sommer_keine_hemmung :
    notfristEndeArbeitsUndSozialsache kalender2026 (tagNr 2026 7 1) 28 = tagNr 2026 7 29 ∧
    notfristEndeTag kalender2026 .berufung Notfristlage.gewoehnlich (tagNr 2026 7 1) 28 = tagNr 2026 9 1 := by
  decide +kernel

/-- **Satz (Wochenende):** Vier Wochen ab dem 31. Oktober 2026 enden rechnerisch am Samstag, dem 28. November; letzter Tag ist Montag,
    der 30. November (§ 126 Abs 2 ZPO). -/
theorem asg_wochenende :
    notfristEndeArbeitsUndSozialsache kalender2026 (tagNr 2026 10 31) 28 = tagNr 2026 11 30 := by
  decide +kernel

/-- **Satz (Beispiel Weihnachten):** Zustellung am 10. Dezember 2026, vier Wochen: ohne Hemmung Ende am 7. Jänner 2027, mit Hemmung in
    einem gewöhnlichen Berufungsverfahren später. -/
theorem asg_nie_spaeter_als_mit_hemmung :
    notfristEndeArbeitsUndSozialsache kalender2026 (tagNr 2026 12 10) 28 = tagNr 2027 1 7 ∧
    notfristEndeArbeitsUndSozialsache kalender2026 (tagNr 2026 12 10) 28 <
      notfristEndeTag kalender2026 .berufung Notfristlage.gewoehnlich (tagNr 2026 12 10) 28 := by
  decide +kernel

end AustrianLawLean.ASGG.Fristen
