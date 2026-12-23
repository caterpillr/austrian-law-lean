import AustrianLawLean.StEG.Anspruch
import AustrianLawLean.StEG.Hoehe
import AustrianLawLean.StEG.Verfahren
import AustrianLawLean.PersFrBVG.Genugtuung

/-!
# Fall 6.25: Haftentschädigung nach Freispruch (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keinen Beschluss dazu. Er zeigt nur, wie `StEG.Anspruch` (§§ 2, 3, 4 StEG), `StEG.Hoehe` (§ 5 Abs 2 StEG) und `StEG.Verfahren` (§§ 8, 9 StEG) an einem Sachverhalt zusammenspielen, und wie sich der Anspruch aus dem StEG von dem aus Art 7 PersFrBVG (`PersFrBVG.Genugtuung`) unterscheidet.

## Sachverhalt

Die Person A wird am 2. März 2026 wegen des Verdachts eines Einbruchsdiebstahls festgenommen und ist 120 Tage in Untersuchungshaft (bis 29. Juni 2026). Die Haft ordnet das zuständige inländische Strafgericht an; über ihre Rechtmäßigkeit streitet niemand, eine Entscheidung, die die Haft für rechtswidrig erklärt, gibt es nicht. Am 15. September 2026 wird A rechtskräftig freigesprochen, und zwar nach § 259 Z 3 StPO. Ein anderes inländisches Strafgericht hat in einem anderen Verfahren eine Strafe verhängt; auf sie werden 20 Tage der Untersuchungshaft angerechnet. A fordert den Bund am 1. Oktober 2026 schriftlich auf (Finanzprokuratur), binnen drei Monaten zu erklären, ob er anerkennt; der Bund erklärt am 10. November 2026 eindeutig, den Anspruch dem Grunde nach anzuerkennen (die Antwort wird A am selben Tag zugestellt).

Hat A einen Anspruch aus dem StEG? Wie viel kann das Gericht für die Beeinträchtigung zusprechen? Bis wann kann A klagen? Was ändert sich, wenn A die Tat im Zustand der Zurechnungsunfähigkeit begangen hätte?

## Was der Fall zeigt

* **Der Grund (`anspruch_ungerechtfertigt`, `gesetzwidrig_bleibt_offen`):** Mit Freispruch nach Untersuchungshaft wegen Verdachts besteht ein Anspruch wegen **ungerechtfertigter Haft** (§ 2 Abs 1 Z 2), ohne dass die Haft rechtswidrig gewesen sein müsste. Ob die Haft zugleich „gesetzwidrig“ war (Z 1), ist offen und für den Anspruch gleichgültig: Der Anspruch steht fest (`anspruchFestgestellt`), Z 1 bleibt `offen`. Der Anspruch nach Art 7 PersFrBVG dagegen setzt die Rechtswidrigkeit voraus und ist hier `offen` (`art7_offen`).
* **Die Gründe des Gerichts (`ermessen_ohne_verdachtslage`):** Wegen des Freispruchs nach § 259 Z 3 StPO darf das Gericht die Verdachtslage nicht berücksichtigen (§ 3 Abs 2 Satz 2); ein Mitverschulden (§ 4 Abs 1) bleibt prüfbar. Wie viel es mindert, rechnet das Modell nicht.
* **Die Höhe (`rahmen_fall`, `betrag_grenzen`):** 120 Tage abzüglich 20 angerechneter Tage ergeben 100 Tage: mindestens 2 000,00 Euro, höchstens 5 000,00 Euro für die Beeinträchtigung (§ 5 Abs 2). Ohne Minderung liegen 1 999,99 Euro unter diesem Rahmen, 2 000,00 und 5 000,00 Euro darin, 5 000,01 Euro darüber; ob eine Minderung unter den Mindestbetrag führen darf, bleibt offen. Der Ersatz des Vermögensschadens (etwa Verdienstentgang) kommt nach dem ABGB dazu und ist nicht berechnet.
* **Die Verjährung (`verjaehrung_fall`):** Der Anspruch verjährt drei Jahre nach Ablauf des Tages der Kenntnis (hier: 15. September 2026; Rechtskraft am selben Tag, das Mindestjahr nach Rechtskraft ändert nichts), rechnerisch also mit dem 15. September 2029. Die Aufforderung am 1. Oktober 2026 hemmt bis zur Zustellung der eindeutigen Antwort am 10. November 2026, 40 Tage lang; die Frist endet damit jedenfalls am Donnerstag, 25. Oktober 2029. Zählt der Tag des Zugangs mit (41 Tage), endet sie rechnerisch am 26. Oktober, dem Nationalfeiertag, und rückt auf Montag, den 29. Oktober: dazwischen ist die Verjährung offen, ab 30. Oktober 2029 ist der Anspruch verjährt. Ohne Aufforderung fiele das Ende auf den Samstag, 15. September 2029, und rückte auf Montag, den 17. September.
* **Die Variante (`zurechnungsunfaehig_ausgeschlossen`):** Wurde A nur deshalb nicht verfolgt, weil sie die Tat im Zustand der Zurechnungsunfähigkeit begangen hat, ist die Haftung nach § 3 Abs 1 Z 3 ausgeschlossen. Der Ausschluss ist nur bei ungerechtfertigter Haft vorgesehen (nicht bei der Wiederaufnahme, bei der § 3 Abs 1 Z 4 und 5 gelten): Die gesetzwidrige Haft nennt Z 3 nicht.
* **Der Kostenersatz (Variante `kein_kostenersatz`):** Hat A deutlich aufgefordert, nach Ablauf der drei Monate geklagt und den Anspruch nicht erst im Streit geltend gemacht, steht dem Bund kein Kostenersatz nach § 9 Abs 2 zu, auch wenn er anerkennt.

Weil die Haft 2026 begonnen hat, gilt die Fassung des Budgetbegleitgesetzes 2011 (§ 14 Abs 3, `anspruch_ungerechtfertigt`).

## Verwendete Normen

RIS, 13. Dezember 2026, CC BY 4.0. Der volle Wortlaut samt Rechtsprechung steht in den Modulen `StEG/Anspruch.lean` (§§ 1 bis 4, 10; `NOR40057724`, `NOR40124551`, `NOR40124552`, `NOR40057727`, `NOR40057733`), `StEG/Hoehe.lean` (§§ 3, 5, 6; `NOR40124553`, `NOR40057729`) und `StEG/Verfahren.lean` (§§ 7, 8, 9, 11, 12; `NOR40057730`, `NOR40057731`, `NOR40057732`, `NOR40057734`, `NOR40057735`) sowie in `PersFrBVG/Genugtuung.lean` (Art 7).

Judikatur: OGH RS0126070 (Antwort beendet die Hemmung nur, wenn eindeutig), RS0124097 (frühere Haft mindert den Betrag nicht ohne weitere Umstände). Das Verbot, die Verdachtslage zu berücksichtigen, folgt hier unmittelbar aus § 3 Abs 2 Satz 2; die Rechtssätze zur Ausdehnung (RS0131058, RS0123973) stehen in `StEG/Anspruch.lean`. Zitate samt Geschäftszahlen in den Modulen.

## Nicht modelliert

* Die Rechtswidrigkeit der Haft (Annahme: offen), der Rechtswidrigkeitszusammenhang, der Ersatz des Vermögensschadens, die Höhe innerhalb des Rahmens (Ermessen des Gerichts), die Minderung wegen Mitverschuldens, die Tageszählung bei angefangenen Tagen, Zinsen und Verfahrenskosten.
* Ob die Anrechnung der 20 Tage auf eine Strafe in einem anderen Verfahren unter § 3 Abs 1 Z 1 fällt (Annahme des Falls) und ob die Ersatzansprüche der Höhe nach das Anerkenntnis decken.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 6.25: Haftentschädigung nach Freispruch, Anrechnung, Verjährung (fiktiver Fall; StEG, PersFrBVG) | `anspruch_ungerechtfertigt`, `verjaehrung_fall`

namespace AustrianLawLean.Faelle.Haftentschaedigung

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StEG

/-- Der Sachverhalt: Haft von einer inländischen Stelle wegen Verdachts, Freispruch durch ein inländisches Strafgericht (§ 259 Z 3 StPO: Verdachtslage nicht berücksichtigbar), kein Ausschluss;
    die Rechtswidrigkeit ist nicht entschieden (Wertung `offen`), keine bindende Entscheidung. -/
def lageA : Anspruch.Lage where
  inlaendischeStelle := true
  freiheitsentzug := true
  bindend := false
  verdacht := true
  inlaendischeEntscheidung := true
  ausgang := .freispruchOhneVerdachtslage
  neuentscheidung := .keine
  ermaechtigungZurueck := false
  zurechnungsunfaehig := false
  gesetzesaenderung := false
  haftzeit := .untersuchungshaft

/-- Die Verjährung: Kenntnis und Rechtskraft am 15. September 2026, Festnahme am 2. März 2026, Aufforderung am 1. Oktober 2026, Antwort am 10. November 2026. -/
def verjaehrungA : Verfahren.Verjaehrung where
  kenntnis := some ⟨2026, 9, 15⟩
  festnahme := ⟨2026, 3, 2⟩
  strafbar := .nein
  rechtskraft := some ⟨2026, 9, 15⟩
  aufforderung := some ⟨2026, 10, 1⟩
  antwort := some ⟨tagNr 2026 11 10, .ja⟩
  wiederaufnahmeTage := 0

/-- **Satz (Anspruch aus ungerechtfertigter Haft):** Mit Freispruch nach Untersuchungshaft besteht der Anspruch dem Grunde nach; die Verdachtslage ist nicht berücksichtigbar, das Mitverschulden prüfbar. -/
theorem anspruch_ungerechtfertigt :
    Anspruch.pruefeAb ⟨2026, 3, 2⟩ lageA .ungerechtfertigt = some (.anspruch ⟨true, .nein, .ja⟩) := by decide

/-- **Satz (gesetzwidrige Haft bleibt offen, der Anspruch steht trotzdem fest):** Die Wertung „gesetzwidrig“ ist offen; der Anspruch aus Z 2 steht fest. -/
theorem gesetzwidrig_bleibt_offen :
    Anspruch.pruefeArt lageA .gesetzwidrig = .offen ∧ Anspruch.anspruchFestgestellt lageA = true := by decide

/-- **Satz (Abgrenzung zu Art 7 PersFrBVG):** Der Anspruch aus Art 7 hängt an der Rechtswidrigkeit und ist hier offen, solange sie nicht feststeht. -/
theorem art7_offen :
    PersFrBVG.Genugtuung.pruefe (.rechtswidrigkeit lageA.gesetzwidrig) = .offen := by decide

/-- **Satz (Ermessen ohne Verdachtslage):** Das Gericht darf die Verdachtslage nicht berücksichtigen, ein Mitverschulden schon. -/
theorem ermessen_ohne_verdachtslage :
    (Anspruch.minderung lageA .ungerechtfertigt).verdachtslageBeachtlich = .nein ∧
    (Anspruch.minderung lageA .ungerechtfertigt).mitverschuldenBeachtlich = .ja := by decide

/-- **Satz (Rahmen):** 120 Tage Freiheitsentzug, 20 angerechnet: 100 Tage, 2 000,00 bis 5 000,00 Euro. -/
theorem rahmen_fall : Hoehe.rahmen ⟨2026, 3, 2⟩ 120 20 = some (200000, 500000) := by decide

/-- **Satz (Grenzen des Rahmens vor Minderung, beidseitig):** 1 999,99 Euro darunter, 2 000,00 und 5 000,00 Euro darin, 5 000,01 Euro darüber. -/
theorem betrag_grenzen :
    Hoehe.imRahmenVorMinderung 199999 ⟨2026, 3, 2⟩ 120 20 = some false ∧ Hoehe.imRahmenVorMinderung 200000 ⟨2026, 3, 2⟩ 120 20 = some true ∧
    Hoehe.imRahmenVorMinderung 500000 ⟨2026, 3, 2⟩ 120 20 = some true ∧ Hoehe.imRahmenVorMinderung 500001 ⟨2026, 3, 2⟩ 120 20 = some false := by decide

/-- **Satz (Verjährung, beidseitig):** Mit der Hemmung von 40 oder, mit dem Tag des Zugangs, 41 Tagen endet die Klagefrist am 25. oder 29. Oktober 2029 (der 26. ist Feiertag); dazwischen `offen`,
    am 30. Oktober 2029 ist der Anspruch verjährt. Ohne Aufforderung endete sie erst am Montag, 17. September 2029 (der 15. ist ein Samstag). -/
theorem verjaehrung_fall :
    Verfahren.klagefrist verjaehrungA .art5 (argKalender .offen) = some (.offen (tagNr 2029 10 25) (tagNr 2029 10 29)) ∧
    Verfahren.beispielVerjaehrt verjaehrungA (tagNr 2029 10 25) = some .nein ∧
    Verfahren.beispielVerjaehrt verjaehrungA (tagNr 2029 10 29) = some .offen ∧
    Verfahren.beispielVerjaehrt verjaehrungA (tagNr 2029 10 30) = some .ja ∧
    Verfahren.beispielVerjaehrt { verjaehrungA with aufforderung := none, antwort := none } (tagNr 2029 9 17) = some .nein ∧
    Verfahren.beispielVerjaehrt { verjaehrungA with aufforderung := none, antwort := none } (tagNr 2029 9 18) = some .ja := by decide +kernel

/-- **Satz (Variante: Zurechnungsunfähigkeit):** Wurde A nur deshalb nicht verfolgt, weil sie zurechnungsunfähig war, ist die Haftung für die ungerechtfertigte Haft nach § 3 Abs 1 Z 3 ausgeschlossen. -/
theorem zurechnungsunfaehig_ausgeschlossen :
    Anspruch.pruefeArt { lageA with ausgang := .ausserVerfolgung, zurechnungsunfaehig := true } .ungerechtfertigt = .ausgeschlossen .zurechnungsunfaehig := by decide

/-- **Variante (Kostenersatz, § 9 Abs 2):** Hätte A nach einer deutlichen Aufforderung erst nach Ablauf der drei Monate geklagt und den Anspruch nicht erst im Streit geltend gemacht,
    stünde dem Bund auch bei Anerkenntnis kein Kostenersatz zu. -/
theorem kein_kostenersatz :
    Verfahren.kostenersatz ⟨true, .ja, false, false, true⟩ = .keinKostenersatz := by decide

end AustrianLawLean.Faelle.Haftentschaedigung
