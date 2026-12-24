import AustrianLawLean.EMRK.Ausweisung
import AustrianLawLean.EMRK.Absolut
import AustrianLawLean.EMRK.Freiheit
import AustrianLawLean.FPG.Schubhaft
import AustrianLawLean.FPG.SchubhaftDauer
import AustrianLawLean.FPG.Abschiebung
import AustrianLawLean.BFAVG.Schubhaftkontrolle

/-!
# Fall 6.23: Schubhaft und Folterverbot (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Staaten und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keinen Bescheid dazu. Er zeigt nur, wie `EMRK.Absolut` (Art 3 EMRK), `EMRK.Ausweisung` (Abschiebungsverbot, Anschluss an § 50 FPG), `EMRK.Freiheit` (Art 5 Abs 1 lit f EMRK), `FPG.Schubhaft` (§ 76 FPG), `FPG.SchubhaftDauer` (§§ 80, 81 FPG) und `BFAVG.Schubhaftkontrolle` (§ 22a BFA-VG) an einem Sachverhalt zusammenspielen.

## Sachverhalt

Am Montag, 2. November 2026, nimmt die Polizei die volljährige Person A fest; das Bundesamt für Fremdenwesen und Asyl ordnet die Schubhaft an, um die Abschiebung nach „Staat X“ zu sichern (Z 2 des § 76 Abs 2 FPG; die Rückkehrentscheidung ist durchsetzbar, A ist zuvor untergetaucht). A bringt am Montag, 7. Dezember 2026, Beschwerde gegen die Anhaltung in Schubhaft ein. A sagt, im Staat X drohe ihr Folter.

Die Fälle (Varianten):

* **Variante A:** Das Gericht stellt fest, dass A im Staat X mit realer Gefahr der Folter rechnen muss (angenommene, feststehende Wertung `ja`).
* **Variante B:** Ob die Gefahr besteht, ist offen (die Ermittlungen laufen).
* **Variante C:** Die Gefahr ist verneint (alle drei Gefahren `nein`), und ein anderer Sperrgrund besteht nicht.

War die Schubhaft nach dem FPG zulässig, kommt die Abschiebung in Frage, ist die Anhaltung nach Art 5 Abs 1 lit f EMRK gerechtfertigt, und bis wann ist über die Beschwerde zu entscheiden?

## Was der Fall zeigt

* **Die Schubhaft allein (`fpg_schubhaft`):** Nach der Bool-Prüfung des § 76 FPG (`FPG.Schubhaft.ergebnis`) steht die Schubhaft mit den **Annahmen des Falls** (Fluchtgefahr, Verhältnismäßigkeit, gelindere Mittel reichen nicht) auf `schubhaft`. Diese Prüfung kennt die Gefahr im Zielstaat nicht.
* **Art 3 als unabwägbares Recht (`variante_a_verboten`, `variante_b_offen`, `variante_c_kein_hindernis`):** Die Prüfung der Gefahr (`EMRK.Ausweisung.pruefeGefahr`) kennt kein Ziel und keine Abwägung: feststehende Gefahr `verboten`, alle Gefahren feststehend `nein` `keinHindernis` (nicht: zulässig), sonst `offen`.
* **Die Brücke zu § 50 FPG (`variante_a_unzulaessig`, `variante_b_nicht_zulaessig`, `variante_c_nicht_unzulaessig`):** `unzulaessig50` ist in Variante A `ja` (die Abschiebung ist unzulässig), in Variante B `offen` und **nie** `nein` (`offen_gefahr_nie_zulaessig`), und nur in Variante C `nein`.
* **Art 5 Abs 1 lit f EMRK (`art5_variante_a`, `art5_variante_b`, `art5_variante_c`):** Die Anhaltung gilt als gerechtfertigt nur, wenn das Ausweisungsverfahren tatsächlich verfolgt wird; das Modell macht daraus die Wertung `Wertung.nicht (unzulaessig50 …)` (**Lesart**, im Anschluss an VwGH Ra 2023/21/0101; die Rechtsprechung des EGMR zu lit f ist im Modell nicht gelesen). Variante A: verletzt (`keinLegitimesZiel`); Variante B: `offen` an der Stufe `ziel`, nie gerechtfertigt; Variante C: gerechtfertigt (mit den Annahmen des Falls).
* **Beide Maßstäbe zusammen (`gesamt_variante_a`, `gesamt_variante_b`, `gesamt_variante_c`):** Das FPG sagt `schubhaft`, Art 5 EMRK nur in C `ja`: insgesamt `nein` in A (ein feststehender Mangel schlägt alles), `offen` in B (nie „zulässig“), `ja` in C.
* **Die Aufhebung (`variante_a_aufhebung`):** In Variante A kommt die Abschiebung nicht in Frage: Die Schubhaft ist nach der Rechtsprechung (VwGH Ra 2023/21/0101) aufzuheben (`FPG.SchubhaftDauer.Aufhebung.nichtRealisierbar`). In Variante B steht der Aufhebungsgrund **nicht** fest, aber auch nichts, das die Schubhaft trägt (`variante_b_weder_noch`).
* **Die Fristen (`hoechstdauer`, `entscheidungsfrist`, `ueberpruefung_21_tage`, `termine`):** Höchstdauer sechs Monate ab 2. November 2026; die Entscheidung über die Beschwerde vom 7. Dezember ist bis Montag, 14. Dezember 2026 zu treffen; die Freilassung ist spätestens am 28. Dezember 2026 fällig (21 Tage; am 29. Dezember ist der Grund da, am 28. noch nicht); die Termine der Überprüfung von Amts wegen beginnen am 3. März 2027, danach alle vier Wochen; die Akten sind spätestens eine Woche vorher vorzulegen. Alle Grenzen sind beidseitig geprüft.
* **Haftbedingungen (`haftbedingungen_offen`):** Ob die Haftbedingungen selbst die Mindestschwere des Art 3 erreichen, ist ebenfalls eine Wertung; ohne Annahme dazu bleibt das Ergebnis `offen`.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Der volle Wortlaut samt Rechtsprechung steht in den Modulen `EMRK/Absolut.lean`, `EMRK/Ausweisung.lean` (Art 3 EMRK, `NOR12016934`), `EMRK/Freiheit.lean` (Art 5, `NOR12016936`), `FPG/Schubhaft.lean` (§ 76), `FPG/SchubhaftDauer.lean` (§§ 77, 80, 81, `NOR40278255`, `NOR40278258`, `NOR40278259`), `FPG/Abschiebung.lean` (§ 50) und `BFAVG/Schubhaftkontrolle.lean` (§ 22a).

Judikatur: VwGH Ra 2023/21/0101 (Schubhaft zur Sicherung der Abschiebung nur bei tatsächlich in Frage kommender Abschiebung), im Modul `FPG/SchubhaftDauer.lean` wörtlich; zum Abschiebungsverbot VfGH E300/2022 im Modul `EMRK/Ausweisung.lean`.

## Nicht modelliert

* Ob die Gefahr in Wahrheit besteht (Beweiswürdigung, Länderinformation, Prognose); der Fall nimmt die Wertungen an.
* Das Verfahren auf internationalen Schutz, die Rückkehrentscheidung, die Zustellung und die Rechtsmittel gegen den Bescheid selbst.
* Die Rechtsprechung des EGMR zu Art 3 und Art 5 Abs 1 lit f (nicht gelesen).
* Eine Schubhaftentschädigung (Art 5 Abs 5 EMRK, Art 7 PersFrBVG) bei Variante A.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.23: Schubhaft zur Sicherung der Abschiebung bei möglicher Folter im Zielstaat, drei Varianten (Gefahr feststehend, offen, verneint); Art 3 und Art 5 EMRK mit FPG, BFA-VG (fiktiver Fall) | `fpg_schubhaft`, `variante_a_unzulaessig`, `variante_b_nicht_zulaessig`, `art5_variante_a`, `art5_variante_b`, `gesamt_variante_a`, `gesamt_variante_b`, `gesamt_variante_c`, `variante_a_aufhebung`, `hoechstdauer`, `entscheidungsfrist`, `ueberpruefung_21_tage`, `termine`

namespace AustrianLawLean.Faelle.SchubhaftUndFolterverbot

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.EMRK
open AustrianLawLean.FPG

/-- Der Sperrgrund-Rest des § 50 FPG: nichts außer der Gefahr (Annahme des Falls). -/
def zielstaat : Abschiebung.Zielstaat :=
  { verletzungArt2Art3 := false, verfolgung := false, internSchutzalternative := false,
    egmrMassnahme := false, tatsaechlichUnmoeglich := false, identitaetVerschleiert := false,
    ladungNichtBefolgt := false, nichtMitgewirkt := false }

/-- Variante A: reale Gefahr der Folter steht fest. -/
def gefahrA : Ausweisung.Gefahr := { folter := .ja }

/-- Variante B: die Gefahr ist offen (Voreinstellung). -/
def gefahrB : Ausweisung.Gefahr := {}

/-- Variante C: alle drei Gefahren sind verneint. -/
def gefahrC : Ausweisung.Gefahr := { folter := .nein, leben := .nein, todesstrafe := .nein }

/-- Die Schubhaft nach § 76 FPG: volljährig, Z 2, Fluchtgefahr, verhältnismäßig, gelindere Mittel reichen nicht (Annahmen des Falls). -/
def schubhaft : Schubhaft.Sachverhalt := Schubhaft.leer

/-- Die Lage nach Art 5 Abs 1 lit f EMRK: gesetzliche Grundlage und Verhältnismäßigkeit sind angenommen `ja`; ob das Ziel (Ausweisungsverfahren) verfolgt wird, folgt aus der Gefahr im Zielstaat (Lesart). -/
def lageArt5 (g : Ausweisung.Gefahr) : Eingriff.Sachverhalt Freiheit.EmrkGrund :=
  { schutzbereich := .ja, eingriff := .ja, gesetzlicheGrundlage := .ja, ziel := some .ausweisungOderAuslieferung,
    zielVerfolgt := Wertung.nicht (Ausweisung.unzulaessig50 g zielstaat), verhaeltnismaessig := .ja }

/-- Beide Maßstäbe: die Bool-Prüfung des FPG als `ja`/`nein`, dazu das Ergebnis nach Art 5 EMRK (Kleene-„und“). -/
def gesamt (g : Ausweisung.Gefahr) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (Schubhaft.ergebnis schubhaft = .schubhaft)))
    (Freiheit.emrkWertung (Eingriff.pruefe Freiheit.art5 (lageArt5 g)))

/-- Die Schubhaft beginnt am Montag, 2. November 2026; Höchstdauer sechs Monate. -/
def dauerFall : SchubhaftDauer.Fall := SchubhaftDauer.gewoehnlich ⟨2026, 11, 2⟩

/-- **Satz (nach dem FPG allein):** Mit den Annahmen des Falls steht die Schubhaft auf `schubhaft` (die Gefahr im Zielstaat kommt in dieser Prüfung nicht vor). -/
theorem fpg_schubhaft : Schubhaft.ergebnis schubhaft = .schubhaft := by decide

/-- **Satz (Variante A):** Die feststehende Gefahr der Folter ist `verboten`, ohne Abwägung. -/
theorem variante_a_verboten : Ausweisung.pruefeGefahr gefahrA = .verboten := by decide

/-- **Satz (Variante B):** Die offene Gefahr ist `offen`. -/
theorem variante_b_offen : Ausweisung.pruefeGefahr gefahrB = .offen := by decide

/-- **Satz (Variante C):** Alle Gefahren verneint: `keinHindernis` (nicht: die Abschiebung ist zulässig, siehe `variante_c_nicht_unzulaessig`). -/
theorem variante_c_kein_hindernis : Ausweisung.pruefeGefahr gefahrC = .keinHindernis := by decide

/-- **Satz (Brücke, Variante A):** Die Abschiebung ist nach § 50 FPG unzulässig. -/
theorem variante_a_unzulaessig : Ausweisung.unzulaessig50 gefahrA zielstaat = .ja := by decide

/-- **Satz (Brücke, Variante B):** Die offene Gefahr ergibt `offen`, nie `nein`: Die Abschiebung ist weder als unzulässig noch als zulässig festgestellt. -/
theorem variante_b_nicht_zulaessig :
    Ausweisung.unzulaessig50 gefahrB zielstaat = .offen ∧ Ausweisung.unzulaessig50 gefahrB zielstaat ≠ .nein := by decide

/-- **Satz (Brücke, Variante C):** Nur hier ist kein Sperrgrund feststehend: `nein`. -/
theorem variante_c_nicht_unzulaessig : Ausweisung.unzulaessig50 gefahrC zielstaat = .nein := by decide

/-- **Satz (Art 5 EMRK, Variante A):** Wird die Abschiebung nicht verfolgbar, ist die Anhaltung nach lit f nicht gerechtfertigt: verletzt (Mangel `keinLegitimesZiel`). -/
theorem art5_variante_a :
    Eingriff.pruefe Freiheit.art5 (lageArt5 gefahrA) = .verletzt .keinLegitimesZiel := by decide

/-- **Satz (Art 5 EMRK, Variante B):** Offen an der Stufe `ziel`; nie `gerechtfertigt`. -/
theorem art5_variante_b :
    Eingriff.pruefe Freiheit.art5 (lageArt5 gefahrB) = .offen .ziel := by decide

/-- **Satz (Art 5 EMRK, Variante C):** Mit allen Annahmen `ja` gerechtfertigt. -/
theorem art5_variante_c :
    Eingriff.pruefe Freiheit.art5 (lageArt5 gefahrC) = .gerechtfertigt := by decide

/-- **Satz (beide Maßstäbe, Variante A):** Insgesamt `nein`: Der feststehende Mangel nach Art 5 EMRK schlägt das `schubhaft` des FPG. -/
theorem gesamt_variante_a : gesamt gefahrA = .nein := by decide

/-- **Satz (beide Maßstäbe, Variante B):** Insgesamt `offen`, nie `ja`. -/
theorem gesamt_variante_b : gesamt gefahrB = .offen := by decide

/-- **Satz (beide Maßstäbe, Variante C):** Insgesamt `ja` (mit den Annahmen des Falls). -/
theorem gesamt_variante_c : gesamt gefahrC = .ja := by decide

/-- **Satz (Aufhebung, Variante A):** Kommt die Abschiebung nicht in Frage (`abschiebungRealisierbar := false`), ist `nichtRealisierbar` ein Aufhebungsgrund; die Brücke liefert dazu `unzulaessig50 gefahrA zielstaat = ja`. -/
theorem variante_a_aufhebung :
    Ausweisung.unzulaessig50 gefahrA zielstaat = .ja ∧
    SchubhaftDauer.Aufhebung.nichtRealisierbar ∈
      SchubhaftDauer.aufhebungsgruende dauerFall (tagNr 2026 12 8) false none false false := by decide

/-- **Satz (Variante B, weder noch):** Der Aufhebungsgrund steht nicht fest (`unzulaessig50` ist nicht `ja`), aber auch nichts, das die Abschiebung als möglich ausweist (nicht `nein`). -/
theorem variante_b_weder_noch :
    Ausweisung.unzulaessig50 gefahrB zielstaat ≠ .ja ∧ Ausweisung.unzulaessig50 gefahrB zielstaat ≠ .nein := by decide

/-- **Satz (Höchstdauer):** Sechs Monate ab 2. November 2026: letzter Tag der 2. Mai 2027; der Tag davor ist noch zulässig, der Tag danach nicht. -/
theorem hoechstdauer :
    SchubhaftDauer.hoechstEnde dauerFall = tagNr 2027 5 2 ∧
    SchubhaftDauer.zulaessigBis dauerFall (tagNr 2027 5 2) = true ∧
    SchubhaftDauer.zulaessigBis dauerFall (tagNr 2027 5 3) = false := by decide

/-- **Satz (Entscheidungsfrist, § 22a BFA-VG):** Beschwerde am Montag, 7. Dezember 2026: Entscheidung spätestens am Montag, 14. Dezember 2026. -/
theorem entscheidungsfrist :
    BFAVG.Schubhaftkontrolle.entscheidungSpaetestens (tagNr 2026 12 7) 0 = .am (tagNr 2026 12 14) := by decide

/-- **Satz (Überprüfung in 21 Tagen, § 81 Abs 1 Z 3 FPG):** Am 28. Dezember 2026 (21 Tage nach dem 7. Dezember) gibt es den Aufhebungsgrund noch nicht, am 29. Dezember ist er da (ohne abgeschlossene Überprüfung, sonst Realisierbarkeit angenommen). -/
theorem ueberpruefung_21_tage :
    SchubhaftDauer.aufhebungsgruende dauerFall (tagNr 2026 12 28) false (some (tagNr 2026 12 7)) false true = [] ∧
    SchubhaftDauer.aufhebungsgruende dauerFall (tagNr 2026 12 29) false (some (tagNr 2026 12 7)) false true =
      [SchubhaftDauer.Aufhebung.ueberpruefungNichtInEinundzwanzigTagen] := by decide

/-- **Satz (Termine, § 22a Abs 4 BFA-VG):** Der erste Termin der Überprüfung von Amts wegen ist der 3. März 2027 (der 2. März ist das Ende des vierten Monats), der zweite vier Wochen später (31. März 2027); die Akten sind spätestens am 24. Februar 2027 vorzulegen. -/
theorem termine :
    BFAVG.Schubhaftkontrolle.ersterTermin ⟨2026, 11, 2⟩ = tagNr 2027 3 3 ∧
    BFAVG.Schubhaftkontrolle.termin ⟨2026, 11, 2⟩ 1 = tagNr 2027 3 31 ∧
    BFAVG.Schubhaftkontrolle.aktenvorlageSpaetestens (BFAVG.Schubhaftkontrolle.ersterTermin ⟨2026, 11, 2⟩) = tagNr 2027 2 24 := by decide

/-- **Satz (Haftbedingungen, Art 3):** Ist die Zurechenbarkeit gegeben, aber die Mindestschwere offen, bleibt Art 3 `offen`: kein „erlaubt“. -/
theorem haftbedingungen_offen :
    Absolut.pruefe { zurechenbar := .ja, mindestschwere := .offen } = .offen := by decide

end AustrianLawLean.Faelle.SchubhaftUndFolterverbot
