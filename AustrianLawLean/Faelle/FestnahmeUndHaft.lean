import AustrianLawLean.PersFrBVG.Katalog
import AustrianLawLean.PersFrBVG.Festnahme
import AustrianLawLean.PersFrBVG.Genugtuung
import AustrianLawLean.GRBG.Beschwerde
import AustrianLawLean.StPO.Haft
import AustrianLawLean.StPO.Rechte

/-!
# Fall 6.22: Festnahme und Haft (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keinen Beschluss dazu. Er zeigt nur, wie `PersFrBVG.Katalog` (Art 1 und 2 PersFrBVG), `PersFrBVG.Festnahme` (Art 4), `PersFrBVG.Genugtuung` (Art 7),
`GRBG.Beschwerde`, `StPO.Haft` (§§ 170, 173, 174 StPO) und `StPO.Rechte` (§ 59 StPO) an einem Sachverhalt zusammenspielen.

## Sachverhalt

Am Freitag, 11. Dezember 2026, um 22:15 Uhr trifft eine Polizeistreife die Person A beim Aufbrechen eines Lagerraums (Einbruchsdiebstahl, Strafdrohung bis zu drei Jahren Freiheitsstrafe) auf frischer Tat. Die Beamten nehmen A fest, um den Angriff zu beenden und den Sachverhalt
sofort festzustellen (Art 2 Abs 1 Z 2 lit a PersFrBVG); einen richterlichen Befehl haben sie nicht. A hat keinen Wohnsitz im Inland und Reisedokumente eines anderen Staates. A bittet darum, dass ihre Schwester und ein Rechtsanwalt verständigt werden, und wird über die Gründe der Festnahme in einer Sprache unterrichtet,
die sie versteht. Am Sonntag, 13. Dezember 2026, um 20:00 Uhr (Variante B: am Montag, 14. Dezember, um 0:30 Uhr) wird A in die Justizanstalt eingeliefert und dem Gericht übergeben. Die Staatsanwaltschaft beantragt Untersuchungshaft, das Gericht vernimmt A, nimmt dringenden Tatverdacht und Fluchtgefahr an und verhängt
die Untersuchungshaft; der Beschluss ergeht 40 Stunden nach der Einlieferung, und der Verteidiger erhält ihn am Dienstag, 15. Dezember 2026, zugestellt (A hat am Montag davon erfahren).

War die Festnahme zulässig, wurde sie rechtzeitig dem Gericht übergeben, ist die Untersuchungshaft zulässig, und wie lange kann A Grundrechtsbeschwerde erheben? Was gilt, wenn die Übergabe zu spät war?

## Was der Fall zeigt

* **Die Festnahme (`festnahme_katalog`, `festnahme_stpo`, `befehl_nicht_noetig`):** Mit Grund Z 2 lit a und den angenommenen Wertungen (Verdacht im engen zeitlichen Zusammenhang, gesetzliche Weise, Verhältnismäßigkeit: **Annahmen des Falls**, alle `ja`) ist die Festnahme nach dem Katalog `zulaessig`;
  die StPO kommt zu `zulaessig` (§ 170 Abs 1 Z 1, frische Tat). Einen Befehl braucht Z 2 lit a nie (Art 4 Abs 2). Hätten die Beamten stattdessen mit Entziehungsgefahr begründet (Z 2 lit b) und wäre Gefahr im Verzug feststehend nicht gegeben, wäre die Festnahme ohne richterlichen Befehl unzulässig (`ohne_befehl_unzulaessig`).
* **Die Übergabe (`uebergabe_rechtzeitig`, `uebergabe_verspaetet`, `grenze_48`):** Von der Festnahme (Fr 22:15 Uhr) bis zur Übergabe (So 20:00 Uhr) vergehen 45 Stunden 45 Minuten: Art 4 Abs 2 („vor Ablauf von 48 Stunden“) ist gewahrt. Bei Übergabe am Montag um 0:30 Uhr (50 Stunden 15 Minuten) ist die Höchstfrist überschritten,
  der Mangel steht fest, auch wenn die Wertung „ohne unnötigen Aufschub“ offen ist. Genau 48 Stunden (So 22:15 Uhr) sind zu spät, 47 Stunden 59 Minuten noch rechtzeitig. Die Übergabe nach Abs 2 ist **zusätzlich** zur Frist von 48 Stunden nach der Einlieferung (§ 174 StPO) zu sehen: Zusammen liegen
  zwischen Festnahme und Entscheidung weniger als 96 Stunden (`entscheidung_unter_96`).
* **Die Rechte (`rechte_gewahrt`, `rechte_verletzt`):** Unterrichtung, Vernehmung ohne Verzug und Verständigung auf Verlangen sind **angenommen** gewahrt; unterbleibt die verlangte Verständigung feststehend, ist `rechtePruefung` `nein`, gleich wie die anderen Rechte ausfallen. Der Verteidiger ist nach § 59 StPO beizuziehen (`verteidiger_zu_ermoeglichen`).
* **Die Untersuchungshaft (`uhaft_zulaessig`, `uhaft_katalog`, `bruecke_gelindere_mittel`):** Antrag, dringender Tatverdacht, Vernehmung und Verhältnismäßigkeit sind **angenommen** erfüllt; Fluchtgefahr ist wegen fehlenden Wohnsitzes im Inland annehmbar (`StPO.Haft.fluchtgefahrAnnehmbar`). Die Haft ist nach § 173 StPO und, mit Grund
  Z 2 lit b und allen Stufen `ja`, nach dem Katalog zulässig. **Die Brücke:** Reichen gelindere Mittel aus, sagen beide Prüfungen dasselbe: nach dem Katalog `unzulaessig` an der Stufe der gelinderen Mittel (Art 5 Abs 2), nach der StPO `unzulaessig .gelindereMittel` (§ 173 Abs 5). Dass `StPO.Haft` die Wertung als `Bool` führt, der Katalog als
  `Wertung`, ändert das Ergebnis bei entschiedenen Werten nicht.
* **Die Entscheidungsfrist (`entscheidung_rechtzeitig`):** Der Beschluss 40 Stunden nach der Einlieferung ist innerhalb der 48 Stunden des § 174 StPO (`entscheidungRechtzeitig`).
* **Die Grundrechtsbeschwerde (`beschwerde_frist`):** A hat am Montag, 14. Dezember, von der Entscheidung erfahren, der Verteidiger erhält sie am Dienstag, 15. Dezember, zugestellt: Die Frist (14 Tage ab Zustellung, nicht vor Ablauf von 14 Tagen ab der Zustellung) endet am Dienstag, 29. Dezember 2026; wäre sie nur ab Kenntnis gerechnet
  (Montag), endete sie am 28. Dezember. Die Zustellung an den Verteidiger zählt (OGH RS0110492).
* **Die Folgen der verspäteten Übergabe (`verspaetet_genugtuung`):** Bei Variante B steht die Rechtswidrigkeit der Anhaltung wegen der Fristüberschreitung fest (`rechtswidrigAusFrist`): Der Anspruch auf Genugtuung nach Art 7 PersFrBVG besteht (verschuldensunabhängig, siehe `PersFrBVG.Genugtuung`), im Umfang
  „volle Genugtuung einschließlich des Ersatzes nicht vermögensrechtlichen Schadens“; die Höhe rechnet das Modell nicht.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Der volle Wortlaut samt Rechtsprechung steht in den Modulen `PersFrBVG/Katalog.lean` (Art 1 und 2, `NOR12012284`, `NOR12012285`), `PersFrBVG/Festnahme.lean` (Art 4, `NOR12012287`), `PersFrBVG/Genugtuung.lean` (Art 7, `NOR12012292`),
`GRBG/Beschwerde.lean` (§ 4, `NOR12013742`), `StPO/Haft.lean` (§§ 170, 173, 174) und `StPO/Rechte.lean` (§ 59).

Judikatur: OGH RS0110492 (14-Tage-Frist ab Zustellung an den Verteidiger), RS0037896 und RS0050017 (verschuldensunabhängiger Anspruch nach Art 5 Abs 5 EMRK); VfGH B260/96 (24 Stunden bei Z 3, hier nicht einschlägig). Zitate samt Geschäftszahlen in den Modulen.

## Nicht modelliert

* Ob die Untersuchungshaft nach § 173 StPO im Einzelnen vorliegt (Haftgründe, dringender Tatverdacht als Wertung; hier angenommen), die Haftverhandlung (§ 174 Abs 3, § 176), der Hausarrest (§ 173a), die Haftfristen, die Höhe der Genugtuung, der Anspruch nach dem StEG und die Strafe (Diebstahl, §§ 127 ff StGB).
* Die Reihenfolge der Befugnisse der Kriminalpolizei, der Staatsanwaltschaft und des Gerichts nach §§ 170 bis 172 StPO.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.FestnahmeUndHaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.PersFrBVG
open AustrianLawLean.PersFrBVG.Festnahme (Zeitpunkt uebergabeGericht pruefeFrist FristErgebnis)
open AustrianLawLean.AVG.Fristen (tagNr)

/-- Die Strafdrohung: Freiheitsstrafe von null bis zu 36 Monaten (Einbruchsdiebstahl, Annahme). -/
def drohung : StGB.AllgemeinerTeil.Strafdrohung := .freiheitsstrafeMonate 0 36

/-- Die Lage nach dem Katalog des PersFrBVG für die Festnahme (Z 2 lit a), mit den Annahmen des Falls (alle Wertungen `ja`, keine gelinderen Mittel, keine Schuldhaft). -/
def festnahmeKatalog : Katalog.Entzugslage :=
  { zuordnung := .grund .beendigungDesAngriffs, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
    gelindereMittelReichen := .nein, alleinWegenVertragsschuld := .nein }

/-- Die Lage nach dem Katalog für die Untersuchungshaft (Z 2 lit b, Entziehen vom Verfahren). -/
def uhaftKatalog : Katalog.Entzugslage :=
  { zuordnung := .grund .verfahrensentziehung, voraussetzungen := .ja, gesetzlicheWeise := .ja, verhaeltnismaessig := .ja,
    gelindereMittelReichen := .nein, alleinWegenVertragsschuld := .nein }

/-- Die Lage nach § 170 StPO: auf frischer Tat betreten, verhältnismäßig (Annahme). -/
def festnahmeStPO : StPO.Haft.Festnahmelage := { drohung := drohung, frischeTat := true, verhaeltnismaessig := .ja }

/-- Die Lage nach § 173 StPO für die Untersuchungshaft: Antrag, dringender Tatverdacht, Vernehmung, Verhältnismäßigkeit (Annahmen), Fluchtgefahr (kein Wohnsitz im Inland). -/
def uhaftStPO : StPO.Haft.Haftlage :=
  { drohung := drohung, antrag := .ja, dringenderTatverdacht := .ja, vernommen := .ja, fluchtgefahr := true, verhaeltnismaessig := .ja }

/-- Die Festnahme: Freitag, 11. Dezember 2026, 22:15 Uhr. -/
def festnahmeZeit : Zeitpunkt := Zeitpunkt.um ⟨2026, 12, 11⟩ 22 15

/-- Variante A: Übergabe am Sonntag, 13. Dezember 2026, 20:00 Uhr (45 Stunden 45 Minuten). -/
def uebergabeA : Zeitpunkt := Zeitpunkt.um ⟨2026, 12, 13⟩ 20 0

/-- Variante B: Übergabe am Montag, 14. Dezember 2026, 0:30 Uhr (50 Stunden 15 Minuten). -/
def uebergabeB : Zeitpunkt := Zeitpunkt.um ⟨2026, 12, 14⟩ 0 30

/-- **Satz (Festnahme nach dem Katalog):** Mit den Annahmen des Falls ist die Festnahme nach Art 1 und 2 PersFrBVG zulässig. -/
theorem festnahme_katalog : Katalog.pruefeEntzug festnahmeKatalog = .zulaessig := by decide

/-- **Satz (Festnahme nach der StPO):** Auf frischer Tat betreten: zulässig nach § 170 Abs 1 Z 1 StPO. -/
theorem festnahme_stpo : StPO.Haft.festnahme festnahmeStPO = .zulaessig := by decide

/-- **Satz (kein Befehl bei Z 2 lit a, Art 4 Abs 2):** Die Festnahme zum Beenden des Angriffs braucht keinen richterlichen Befehl. -/
theorem befehl_nicht_noetig : Festnahme.pruefeBefehl { grund := .beendigungDesAngriffs } = .ohneBefehlZulaessig := by decide

/-- **Satz (ohne Befehl unzulässig):** Hätten die Beamten mit Entziehungsgefahr (Z 2 lit b) begründet, ohne Befehl und ohne Gefahr im Verzug, wäre die Festnahme unzulässig. -/
theorem ohne_befehl_unzulaessig :
    Festnahme.pruefeBefehl { grund := .verfahrensentziehung, gefahrImVerzug := .nein } = .fehlt := by decide

/-- **Satz (Variante A, rechtzeitig):** Die Übergabe 45 Stunden 45 Minuten nach der Festnahme wahrt Art 4 Abs 2; ist „ohne unnötigen Aufschub“ verneint, ist sie rechtzeitig. -/
theorem uebergabe_rechtzeitig : pruefeFrist uebergabeGericht festnahmeZeit uebergabeA .nein = .rechtzeitig := by decide

/-- **Satz (Variante B, verspätet):** 50 Stunden 15 Minuten: Die Höchstfrist ist überschritten, gleich wie die Wertung „ohne unnötigen Aufschub“ ausfällt (auch bei `offen`). -/
theorem uebergabe_verspaetet :
    pruefeFrist uebergabeGericht festnahmeZeit uebergabeB .nein = .hoechstfristUeberschritten ∧
    pruefeFrist uebergabeGericht festnahmeZeit uebergabeB .offen = .hoechstfristUeberschritten := by decide

/-- **Satz (Grenze 48 Stunden):** Um 22:14 Uhr am Sonntag (47 Stunden 59 Minuten) noch rechtzeitig, um 22:15 Uhr (48 Stunden) nicht mehr. -/
theorem grenze_48 :
    uebergabeGericht.haelt festnahmeZeit (Zeitpunkt.um ⟨2026, 12, 13⟩ 22 14) = true ∧
    uebergabeGericht.haelt festnahmeZeit (Zeitpunkt.um ⟨2026, 12, 13⟩ 22 15) = false := by decide

/-- **Satz (Entscheidungsfrist, § 174 StPO):** Der Beschluss 40 Stunden nach der Einlieferung ist innerhalb der 48 Stunden. -/
theorem entscheidung_rechtzeitig : StPO.Haft.entscheidungRechtzeitig 40 = true ∧ StPO.Haft.entscheidungRechtzeitig 49 = false := by decide

/-- **Satz (Anschluss der Fristen):** Übergabe nach Art 4 Abs 2 (Variante A) und Entscheidung 40 Stunden nach der Einlieferung (§ 174 StPO, höchstens 48): zwischen Festnahme und Entscheidung liegen weniger als 96 Stunden (`Festnahme.anhaltung_hoechstens_96`). -/
theorem entscheidung_unter_96 :
    uebergabeA.minuten + 40 * 60 < festnahmeZeit.minuten + 96 * 60 :=
  Festnahme.anhaltung_hoechstens_96 festnahmeZeit.minuten uebergabeA.minuten (uebergabeA.minuten + 40 * 60)
    (by decide) (by simp [StPO.Haft.entscheidungsfristStunden])

/-- **Satz (Rechte gewahrt, Annahme):** Unterrichtung, Vernehmung ohne Verzug und die verlangte Verständigung sind gewahrt. -/
theorem rechte_gewahrt :
    Festnahme.rechtePruefung { unterrichtet := .ja, vernommenOhneVerzug := .ja, verstaendigungVerlangt := true, verstaendigtOhneAufschub := .ja } = .ja := by decide

/-- **Satz (Rechte verletzt):** Unterbleibt die verlangte Verständigung feststehend, ist das Ergebnis `nein`, auch wenn die anderen Rechte offen sind. -/
theorem rechte_verletzt :
    Festnahme.rechtePruefung { verstaendigungVerlangt := true, verstaendigtOhneAufschub := .nein } = .nein := by decide

/-- **Satz (Verteidiger, § 59 StPO):** A hat noch keinen Verteidiger; sie ist festgenommen: Der Verteidiger ist zu ermöglichen, auch nach der Einlieferung. -/
theorem verteidiger_zu_ermoeglichen :
    StPO.Rechte.verteidigerZuErmoeglichen {} = true ∧ StPO.Rechte.verteidigerZuErmoeglichen { eingeliefert := true } = true := by decide

/-- **Satz (Untersuchungshaft nach der StPO):** Mit den Annahmen des Falls zulässig (§ 173 StPO). -/
theorem uhaft_zulaessig : StPO.Haft.pruefeUhaft uhaftStPO = .zulaessig := by decide

/-- **Satz (Untersuchungshaft nach dem Katalog):** Mit Z 2 lit b und allen Stufen `ja` zulässig. -/
theorem uhaft_katalog : Katalog.pruefeEntzug uhaftKatalog = .zulaessig := by decide

/-- **Satz (die Brücke):** Reichen gelindere Mittel aus (Annahme: `ja`), sind beide Prüfungen unzulässig: Katalog an der Stufe der gelinderen Mittel, StPO mit dem Hindernis `gelindereMittel`. -/
theorem bruecke_gelindere_mittel :
    Katalog.pruefeEntzug { uhaftKatalog with gelindereMittelReichen := .ja } = .unzulaessig .gelindereMittel ∧
    StPO.Haft.pruefeUhaft { uhaftStPO with gelindereMittelGenuegen := true } = .unzulaessig .gelindereMittel := by decide

/-- **Satz (Grundrechtsbeschwerde, Frist):** Kenntnis am Montag, 14. Dezember 2026, Zustellung an den Verteidiger am Dienstag, 15. Dezember: Ende Dienstag, 29. Dezember 2026; nur ab Kenntnis gerechnet wäre es der 28. Dezember. Am 29. Dezember eingebracht: rechtzeitig, am 30. nicht. -/
theorem beschwerde_frist :
    GRBG.Beschwerde.fristEnde (tagNr 2026 12 14) (some (tagNr 2026 12 15)) = tagNr 2026 12 29 ∧
    GRBG.Beschwerde.fristEnde (tagNr 2026 12 14) none = tagNr 2026 12 28 ∧
    GRBG.Beschwerde.fristGewahrt (tagNr 2026 12 14) (some (tagNr 2026 12 15)) (tagNr 2026 12 29) = true ∧
    GRBG.Beschwerde.fristGewahrt (tagNr 2026 12 14) (some (tagNr 2026 12 15)) (tagNr 2026 12 30) = false := by decide

/-- **Satz (verspätete Übergabe, Genugtuung):** Bei Variante B steht die Rechtswidrigkeit fest, der Anspruch auf volle Genugtuung besteht; bei Variante A bleibt die Rechtswidrigkeit aus der Frist offen (kein Anspruch aus diesem Grund). -/
theorem verspaetet_genugtuung :
    Genugtuung.pruefe { rechtswidrig := Genugtuung.rechtswidrigAusFrist (pruefeFrist uebergabeGericht festnahmeZeit uebergabeB .nein) } =
      .anspruch Genugtuung.vollerUmfang ∧
    Genugtuung.pruefe { rechtswidrig := Genugtuung.rechtswidrigAusFrist (pruefeFrist uebergabeGericht festnahmeZeit uebergabeA .nein) } = .offen := by
  decide

end AustrianLawLean.Faelle.FestnahmeUndHaft
