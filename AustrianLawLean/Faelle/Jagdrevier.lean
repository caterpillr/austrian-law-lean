import AustrianLawLean.Jagd
import AustrianLawLean.WaffG.Waffenverbot
import AustrianLawLean.WaffG.Dokumente
import AustrianLawLean.ABGB.HaftungDritte

/-!
# Fall 4.8: Das Jagdrevier, der Neffe aus Bayern und der Maisacker

## Sachverhalt

Franz ist Jagdpächter in Niederösterreich und hat dort seit Jahren die Jagdkarte. In seinem Revier liegt der Maisacker von
Anton. Franz hatte gegen Wildschäden einen Schutzzaun aufgestellt; Anton hat ihn im Frühjahr entfernt, um mit dem Traktor
besser zu wenden. Im Sommer haben Rehe den Mais kahl gefressen, und Anton verlangt Ersatz. Franz lädt seinen Neffen Max ein, der in
München wohnt und eine bayerische Jagdkarte hat; Franz will ihm am 1. August eine Jagdgastkarte geben und fragt, wie lange die gilt.
Max würde gern auch in Franz' zweitem Pachtrevier in Oberösterreich jagen. Franz' Sohn Lukas ist am 1. März 2009 geboren, also am
5. Dezember 2026 17 Jahre alt, hat die Jagdprüfung bestanden und möchte die Jagdkarte, in Niederösterreich wie in
Oberösterreich, und auch ein eigenes Jagdgewehr der Kategorie B. Schließlich hat Franz nach einer Rauferei mit schwerer
Körperverletzung (eine vorsätzliche Gewalttat, die mit mehr als drei Jahren Freiheitsstrafe bedroht ist) ein Waffenverbot
bekommen. Er fragt, ob er trotzdem Jäger bleiben darf, und ob er für Schäden zahlt, die sein Gast Max bei der Jagd auf Antons
Nachbaracker anrichtet.

## Was der Fall zeigt

Die Jagd ist Landesrecht; der Fall legt zwei Länder nebeneinander (Modul `Jagd`) und schließt an Waffenrecht, Fischerei und
Haftungsrecht an.

* **Zaun entfernt, Anspruch weg:** Anton verliert nach § 101 Abs 3 NÖ Jagdgesetz 1974 den Anspruch auf Ersatz des Wildschadens, weil
  er die rechtmäßig getroffene Schutzmaßnahme unwirksam gemacht hat. Hätte er den Zaun belassen, ersetzte Franz den Wildschaden ohne
  Rücksicht auf sein Verschulden (`anton_wildschaden`). In Oberösterreich verliert der Geschädigte den Anspruch auch, wenn er zumutbare, wirksame
  Schutzmaßnahmen ohne nachvollziehbaren Grund ablehnt, und es gibt keinen Ersatz für Schäden durch ganzjährig geschontes Wild
  (§ 63 Abs 5 und 6 Oö. Jagdgesetz 2024). Nicht modelliert ist § 99 Abs 2 NÖ JG: Franz muss beweisen, dass sein Zaun durch
  Antons Verschulden vereitelt wurde (Satz 2); das Entfernen des Zauns durch Anton selbst spricht dafür.
* **Gast aus Bayern:** Max bekommt in Niederösterreich eine Jagdgastkarte (EU-Staatsangehöriger mit Wohnsitz ausschließlich im Ausland
  und gültiger Jagdkarte, § 59 Abs 1), die höchstens 14 Tage gilt; in Oberösterreich gilt die Gastkarte vier Wochen (28 Tage), und er darf
  dort ohne Begleitung jagen (§ 31 Abs 2 Oö. Jagdgesetz 2024 verlangt Begleitung nur für Gäste nach Abs 1 Z 3), wenn er den Jagderlaubnisschein
  hat (`max_gastkarte`).
* **Lukas: 16 reicht, 18 zählt:** In Niederösterreich bekommt Lukas die Jagdkarte mit Zustimmung seines gesetzlichen Vertreters (§ 61 Abs 1
  Z 4), in Oberösterreich auch, aber er darf dort bis 18 nur mit Begleitperson jagen (§ 30 Abs 5). Ein Jagdgewehr der Kategorie B darf er
  noch nicht besitzen: Der Besitz ist unter 18 Jahren verboten, die Ausnahme nach § 11 Abs 2 WaffG gibt es nur für Kategorie C
  (`lukas_jagdkarte`).
* **Waffenverbot nimmt die Jagdkarte:** Die Rauferei mit Gewalttat ist jedenfalls eine bestimmte Tatsache für das Waffenverbot (§ 12 Abs 1a
  Z 1 WaffG); die Jagdkarte ist in Niederösterreich für die Dauer des Verbots zu entziehen, ohne zusätzliche Verlässlichkeitsprüfung (VwGH
  Ra 2016/03/0022). In Oberösterreich wäre sie ebenso zu verweigern bzw. zu entziehen (`franz_waffenverbot`).
* **Jagdschaden durch den Gast:** Verursacht Max bei der Jagd einen Schaden an Grund und Boden, ersetzt ihn der Jagdausübungsberechtigte
  Franz nach § 101 Abs 1 Z 1 NÖ JG, auch wenn Max weder untüchtig noch wissentlich gefährlich war; die Haftung für Besorgungsgehilfen
  (§ 1315 ABGB) griffe dann nicht (`jagdschaden_durch_gast`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: NÖ Jagdgesetz 1974 §§ 58
(`LNO40085768`), 59 (`LNO40085769`), 61 (`LNO40035284`), 62 (`LNO40003921`), 73 (`LNO40003934`), 101 (`LNO40003969`), 102
(`LNO40003970`); Oö. Jagdgesetz 2024 §§ 30 (`LOO40024754`), 31 (`LOO40024755`), 32 (`LOO40024756`), 33 (`LOO40024757`), 35
(`LOO40024759`), 42 (`LOO40024766`), 63 (`LOO40024787`), 64 (`LOO40024788`); WaffG 1996 § 11, § 12 (Module `WaffG.Dokumente`,
`WaffG.Waffenverbot`); ABGB § 1315, § 1320 (Modul `ABGB.HaftungDritte`).

## Nicht modelliert

* Die Schusszeiten (Verordnung), ob die Rehe ganzjährig geschont waren, Höhe des Wildschadens, Schlichtungsverfahren (§§ 106 bis 124 NÖ JG),
  ob Antons Zaunentfernung die Schutzmaßnahme „unwirksam“ gemacht hat (hier angenommen: ja).
* Jagdprüfung und Eignung (angenommen: erbracht), Verlässlichkeit, ob Franz in Niederösterreich nach Z 11 anders behandelt würde, die
  Strafen (Jagd- und Waffenrecht), Zustimmung des Jagdausübungsberechtigten in Oberösterreich und Jagdgesellschaften.
* Nicht geklärt: ob Lukas' Jagdkarte in Oberösterreich auch ohne Zustimmung der Eltern ausgestellt würde; der Wortlaut des § 33 kennt
  keine solche Voraussetzung (im Modell: ja).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Jagdrevier

open Jagd

/-- Stichtag: 5. Dezember 2026. -/
def stichtag : Grundlagen.Datum := ⟨2026, 12, 5⟩

/-- Teil 1: Antons Wildschaden. Mit entferntem Schutzzaun kein Ersatz (NÖ § 101 Abs 3); ohne Entfernen ersetzt Franz. In
    Oberösterreich ersetzt die Jagdausübungsberechtigte nicht, wenn das Wild ganzjährig geschont war. -/
theorem anton_wildschaden :
    NOeJagdG.Wild.ersatz { art := .wildschaden, schutzmassnahmeUnwirksam := true }
      = .keinErsatz .schutzmassnahmeUnwirksam ∧
    NOeJagdG.Wild.ersatz { art := .wildschaden } = .jagdausuebungsberechtigter ∧
    OoeJagdG.Wild.ersatz { art := .wildschaden, massnahmeUnwirksam := true } = .keinErsatz .massnahmeVereitelt ∧
    OoeJagdG.Wild.ersatz { art := .wildschaden, ganzjaehrigGeschont := true } = .keinErsatz .ganzjaehrigGeschont ∧
    wildschadenErsetzt .niederoesterreich true = some true ∧ wildschadenErsetzt .oberoesterreich true = some false := by
  decide

/-- Teil 2: Max, EU-Staatsangehöriger mit Wohnsitz in München und bayerischer Karte: Jagdgastkarte in Niederösterreich ja;
    die längste Karte gilt 14 Tage (am 14. August, 13 Tage nach dem 1. August, noch, am 15. nicht). In Oberösterreich gilt die
    Karte 28 Tage, und als Gast nach § 31 Abs 1 Z 2 braucht er keine Begleitung. Mit Jagderlaubnisschein darf er
    in Oberösterreich dort jagen, ohne ihn nicht. -/
theorem max_gastkarte :
    NOeJagdG.Jagdkarte.gastkarteZulaessig { staat := .euEwrCh, wohnsitzNurAusland := true, jagdkarteEuEwrCh := true } = true ∧
    NOeJagdG.Jagdkarte.gastkarteGueltig .vierzehnTage 13 = true ∧
    NOeJagdG.Jagdkarte.gastkarteGueltig .vierzehnTage 14 = false ∧
    laengsteGastkarteTage .oberoesterreich = some 28 ∧
    OoeJagdG.Jagdkarte.begleitungErforderlich .euEwrCh false = false ∧
    OoeJagdG.Jagdkarte.darfJagen { legitimation := true, erlaubnisschein := true } = true ∧
    OoeJagdG.Jagdkarte.darfJagen { legitimation := true } = false := by
  decide

/-- Teil 3: Lukas, 17. Niederösterreich: Jagdkarte mit Zustimmung des gesetzlichen Vertreters ja, ohne Zustimmung nein.
    Oberösterreich: Jagdkarte ja, aber allein jagen nicht; mit Begleitperson ja. Jagdgewehr der Kategorie B: Besitz verboten;
    Kategorie C mit Bewilligung nach § 11 Abs 2 WaffG nicht. -/
theorem lukas_jagdkarte :
    NOeJagdG.Jagdkarte.ausstellbarW { geb := ⟨2009, 3, 1⟩, zustimmungVertreter := true } stichtag = .ja ∧
    NOeJagdG.Jagdkarte.ausstellbarW { geb := ⟨2009, 3, 1⟩ } stichtag = .nein ∧
    OoeJagdG.Jagdkarte.ausstellbar { geb := ⟨2009, 3, 1⟩ } stichtag = true ∧
    OoeJagdG.Jagdkarte.darfJagen { legitimation := true, erlaubnisschein := true, volljaehrig := false } = false ∧
    OoeJagdG.Jagdkarte.darfJagen
      { legitimation := true, erlaubnisschein := true, volljaehrig := false, begleitpersonMitKarte := true } = true ∧
    WaffG.Dokumente.besitzVerboten 17 .b true false = true ∧
    WaffG.Dokumente.besitzVerboten 17 .c true false = false := by
  decide

/-- Teil 4: Franz' Verurteilung wegen einer Gewalttat (§ 12 Abs 1a Z 1 WaffG) ist jedenfalls eine bestimmte Tatsache: Das
    Waffenverbot ist zu verhängen. Dann ist die Jagdkarte in Niederösterreich zu entziehen und in Oberösterreich nicht auszustellen,
    gleich wie die übrigen Tatsachen liegen. Wäre es nur eine sonstige Straftat ohne schlechte Prognose, gäbe es kein Waffenverbot
    aus diesem Grund und die Jagdkarte bliebe (soweit nichts anderes vorliegt). **Annahme:** Z 11 NÖ JG (Verurteilung, Erforderlichkeit der
    Verweigerung, eine Wertung) wird nicht geprüft (`rechtskraeftigVerurteilt` bleibt `false`); mit rechtskräftiger Verurteilung und der
    Voreinstellung `offen` wäre der letzte Fall `offen` statt `nein`, der Waffenverbotsfall bliebe `ja`. -/
theorem franz_waffenverbot :
    WaffG.Waffenverbot.mussVerbieten false [{ kategorie := .z1GewaltOderGemeingefahr }] = true ∧
    NOeJagdG.Jagdkarte.entziehenW { geb := ⟨1975, 4, 12⟩, waffenverbot := true } stichtag = .ja ∧
    OoeJagdG.Jagdkarte.zuEntziehen { geb := ⟨1975, 4, 12⟩, waffenverbot := true } stichtag = true ∧
    WaffG.Waffenverbot.mussVerbieten false [{ kategorie := .sonstiges }] = false ∧
    NOeJagdG.Jagdkarte.entziehenW { geb := ⟨1975, 4, 12⟩ } stichtag = .nein := by
  decide

/-- Teil 5: Der Jagdschaden, den Max anrichtet: Franz ersetzt ihn nach § 101 Abs 1 Z 1 NÖ JG. Die Haftung für Besorgungsgehilfen
    nach § 1315 ABGB ist ohne Untüchtigkeit oder wissentliche Gefährlichkeit nicht erfüllt. -/
theorem jagdschaden_durch_gast :
    NOeJagdG.Wild.ersatz { art := .jagdschaden } = .jagdausuebungsberechtigter ∧
    ABGB.HaftungDritte.haftungBesorgungsgehilfe false false true = .keinTatbestand := by
  decide

end AustrianLawLean.Faelle.Jagdrevier
