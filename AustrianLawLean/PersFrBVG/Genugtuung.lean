import AustrianLawLean.PersFrBVG.Katalog
import AustrianLawLean.PersFrBVG.Festnahme
import AustrianLawLean.AHG.Haftung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Genugtuung bei rechtswidriger Festnahme oder Anhaltung (Art 7 PersFrBVG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Art 7 PersFrBVG (BGBl. Nr. 684/1988, Gesetzesnummer 10000950, `NOR12012292`). Keine kundgemachte künftige Fassung. **Rang:** Verfassungsrang.

Zitat:
* **Art 7:** „Jedermann, der rechtswidrig festgenommen oder angehalten wurde, hat Anspruch auf volle Genugtuung einschließlich des Ersatzes nicht vermögensrechtlichen Schadens.“

## Rechtsprechung

Zu Art 7 PersFrBVG selbst gibt es im Justiz-RIS keine eigene Entscheidung (Abfrage der Schreibweisen „PersFrSchG Art7“, „PersFrschG Art7“: 0 Treffer). Die Zivilgerichte entscheiden über den gleichen Gedanken auf Grund
des Art 5 Abs 5 EMRK. **Das Modell überträgt diese Rechtsprechung auf Art 7 (Spannung unten).**
* **OGH RS0037896** (ECLI:AT:OGH0002:1975:RS0037896, Rechtssatz im RIS gelesen): »Art 5 Abs 5 MRK gewährt jedermann, dem seine Freiheit durch Festnahme oder Haft durch einen Träger öffentlicher Gewalt entzogen wurde, selbständige, unmittelbare, in
  Österreich ohne weiteres Ausführungsgesetz unter Anwendung der Bestimmungen des Amtshaftungsgesetzes gegen den Rechtsträger, dessen Organe Art 5 MRK in Vollziehung der Gesetze verletzen, geltend zu machende, vom Verschulden der Organe unabhängige
  Schadenersatzansprüche. Zu ersetzen sind nicht nur materielle Schäden, sondern auch der durch die Verletzung des Rechtsgutes der Freiheit entstandene immaterielle Schaden.«
* **OGH RS0050017** (ECLI:AT:OGH0002:1992:RS0050017): »Art 5 Abs 5 MRK gewährt demjenigen, der entgegen den Bestimmungen des Art 5 Abs 1 bis 4 MRK von Festnahme oder Haft betroffen worden ist, einen auch immateriellen Schaden umfassenden,
  vom Verschulden des Organes unabhängigen Schadenersatzanspruch, der im Amtshaftungsverfahren geltend zu machen ist.«
* **OGH RS0022442** (ECLI:AT:OGH0002:1975:RS0022442): »Bei der Ermittlung des Ausmaßes des eine Genugtuungsfunktion besitzenden Ersatzanspruchs für immateriellen Schaden bilden Dauer und Intensität des erlittenen Ungemachs einen bestimmenden Faktor.«
  Die Höhe ist daher keine Rechenregel des Modells (`Umfang.nichtVermoegen` sagt nur, dass er zu ersetzen ist).
* **OGH RS0027498** (ECLI:AT:OGH0002:1981:RS0027498): Bei einem Anspruch nach Art 5 Abs 5 MRK auf Grund einer vom Verfassungsgerichtshof bindend festgestellten Verletzung des Rechts auf persönliche Freiheit bleibt pflichtgemäßes Alternativverhalten außer Betracht (der Einwand, ein Richter hätte die Haft auch verhängt, ist »zumindest dann, wenn nicht ein Fall des § 180 Abs 7 StPO vorliegt, unbeachtlich«). Im Modell nicht abgebildet (`Nicht modelliert`).
* **VfGH G235/2015** (ECLI:AT:VFGH:2016:G235.2015, 2. 7. 2016, Rechtssatz im RIS gelesen): »Weder aus Art5 Abs5 EMRK noch aus Art7 BVG über den Schutz der persönlichen Freiheit (PersFrSchG 1988) ergibt sich ein Anspruch darauf, nach einem Freispruch oder einer sonstigen
  Außerverfolgungssetzung Entschädigung für die Zeit der vorausgegangenen Untersuchungshaft, also eines zunächst gesetzmäßigen, nachträglich als ungerechtfertigt erkannten Freiheitsentzuges, zu erlangen.« Das Modell macht daraus `KeinAnspruchGrund.nurNachtraeglichUngerechtfertigt`.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Rechtswidrigkeit** ist eine Wertung (Voreinstellung `offen`). Sie kann aus den Prüfungen der Module `Katalog` (`rechtswidrigAusKatalog`) und `Festnahme` (`rechtswidrigAusFrist`) kommen: Ein feststehender Mangel dort ergibt `ja`; ein
  `zulaessig`-Ergebnis dort ergibt nie `nein` (`katalog_zulaessig_nie_nein`), weil der Katalog allein die Rechtmäßigkeit nicht trägt (Befehl, Fristen, Rechte stehen daneben).
* Ein feststehendes `nein` bei der Rechtswidrigkeit ergibt „kein Anspruch“; ein `offen` ergibt `offen`, nie „Anspruch“ (`offen_nie_anspruch`).
  Der Ausgang ist monoton und exakt (`pruefe_monoton_exakt`): Er ist genau dann offen, wenn die Rechtswidrigkeit offen ist.
* **Die Art des Mangels ist ein Summentyp (Paket H3, 13. 12. 2026, #619):** Bis dahin hatte die `Lage` zwei Felder, `rechtswidrig` und das Flag `nurNachtraeglichUngerechtfertigt`
  (`Bool := false`), und `pruefe` prüfte das Flag zuerst: `rechtswidrig = ja` mit gesetztem Flag ergab still »kein Anspruch«, obwohl die Haft nach dem Flag zunächst gesetzmäßig
  und nach `rechtswidrig` rechtswidrig sein sollte (ein Widerspruch). Jetzt ist die `Lage` entweder die Beurteilung der Rechtswidrigkeit (`Lage.rechtswidrigkeit`, Wertung) oder die zunächst
  gesetzmäßige, nur nachträglich ungerechtfertigte Haft (`Lage.nurNachtraeglichUngerechtfertigt`); die Kombination aus beidem ist nicht mehr ausdrückbar. Die zweite Art ist nach
  VfGH G235/2015 eine zunächst gesetzmäßige Haft und damit für ihre Dauer im Sinn des Art 7 nicht rechtswidrig; wurde die Haft erst später rechtswidrig, ist es die erste Art. Wer nur weiß, dass die Haft nachträglich als ungerechtfertigt erkannt wurde, aber nicht,
  ob sie bei ihrer Anordnung und Dauer gesetzmäßig war, nimmt `Lage.rechtswidrigkeit .offen` (Ergebnis `offen`): Das Modell nimmt nicht still das Flag an.

## Befunde

* **Der Anspruch ist verschuldensunabhängig (`art7_ohne_verschulden`):** Ein Organ, das einen Grund des Katalogs verfehlt hat, ohne zu verschulden, begründet den Anspruch, während `AHG.Haftung.pruefe` bei `keines` „kein Verschulden“ ergibt. Die zwei Ansprüche sind nicht dasselbe (Spannung unten).
* **Der Umfang umfasst Vermögens- und Nichtvermögensschaden (`anspruch_umfasst_nichtvermoegen`):** „Volle Genugtuung einschließlich des Ersatzes nicht vermögensrechtlichen Schadens.“ Die Höhe rechnet das Modell nicht.
* **Eine zunächst gesetzmäßige Haft, die nachträglich als ungerechtfertigt erkannt wird, gibt keinen Anspruch aus Art 7 (`nachtraeglich_kein_anspruch`):** Das ist die Rechtsprechung des VfGH (G235/2015); ein Anspruch nach dem StEG bleibt unberührt.

## Nicht modelliert

* Die Höhe der Genugtuung (Dauer und Intensität, RS0022442), das pflichtgemäße Alternativverhalten (RS0027498), das Verfahren (Amtshaftungsverfahren, Aufforderung, Verjährung: `AHG.Haftung`) und der Anspruch nach dem StEG (`StEG.Anspruch`, `StEG.Hoehe`, `StEG.Verfahren`; hier nicht mitgerechnet).
* Die Frage, wer „Rechtsträger“ ist, und der Rückersatz (Regress) gegen das Organ.

## Spannungen

* **Art: Ergänzung.** Art 7 PersFrBVG nennt weder Verschulden noch das Amtshaftungsverfahren. Das Modell nimmt wie der OGH zu Art 5 Abs 5 EMRK (RS0037896, RS0050017) einen verschuldensunabhängigen Anspruch an, der „im Amtshaftungsverfahren geltend zu machen ist“.
  § 1 Abs 1 AHG verlangt dagegen schuldhafte Rechtsverletzung. Der Anspruch aus Art 5 Abs 5 EMRK und Art 7 ergänzt ihn also. Dass der OGH Art 7 PersFrBVG selbst ebenso liest, ist nicht belegt (keine Entscheidung gefunden).
* **Art: Analogie.** Die Gleichstellung von Art 7 und Art 5 Abs 5 EMRK ist eine Übertragung: Die Entscheidungen betreffen Art 5 Abs 5 EMRK.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 7 PersFrBVG (Anspruch auf volle Genugtuung einschließlich nicht vermögensrechtlichen Schadens, ohne Verschulden; Offen-Ausgang), VfGH G235/2015, OGH RS0037896 (Analogie) | `anspruch_umfasst_nichtvermoegen`, `anspruch_iff`, `offen_nie_anspruch`, `nachtraeglich_kein_anspruch`, `kein_grund_gibt_anspruch`, `frist_ueberschritten_gibt_anspruch`, `art7_ohne_verschulden`, `pruefe_monoton_exakt`, `beispiel_lagen`

namespace AustrianLawLean.PersFrBVG.Genugtuung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)

/-- Die Lage für Art 7: Entweder wird die Rechtswidrigkeit der Festnahme oder Anhaltung beurteilt, oder es ist eine zunächst gesetzmäßige Haft, die nur nachträglich
    (Freispruch, Einstellung) als ungerechtfertigt erkannt wurde. Beides zugleich gibt es nicht: Für denselben Zeitraum ist eine Haft nicht zugleich gesetzmäßig und rechtswidrig. Eine Haft, die erst später rechtswidrig wurde (etwa nach Wegfall des Haftgrundes), ist `rechtswidrigkeit`. -/
inductive Lage where
  /-- Art 7: „rechtswidrig festgenommen oder angehalten“: Die Rechtswidrigkeit ist eine Wertung (`offen`: nicht entschieden). -/
  | rechtswidrigkeit (w : Wertung)
  /-- Die Haft war zunächst gesetzmäßig und wurde nur nachträglich (Freispruch, Einstellung) als ungerechtfertigt erkannt (VfGH G235/2015). -/
  | nurNachtraeglichUngerechtfertigt
  deriving DecidableEq, Repr

/-- Was der Anspruch umfasst: „volle Genugtuung einschließlich des Ersatzes nicht vermögensrechtlichen Schadens“. -/
structure Umfang where
  /-- Ersatz des Vermögensschadens. -/
  vermoegen : Bool
  /-- Ersatz des nicht vermögensrechtlichen (immateriellen) Schadens. -/
  nichtVermoegen : Bool
  deriving DecidableEq, Repr

/-- Warum kein Anspruch besteht. -/
inductive KeinAnspruchGrund where
  /-- Die Festnahme oder Anhaltung war nicht rechtswidrig. -/
  | nichtRechtswidrig
  /-- Zunächst gesetzmäßige Haft, nur nachträglich als ungerechtfertigt erkannt (VfGH G235/2015). -/
  | nurNachtraeglichUngerechtfertigt
  deriving DecidableEq, Repr

/-- Ergebnis. `offen` ist weder Anspruch noch kein Anspruch. -/
inductive Ergebnis where
  /-- Anspruch auf volle Genugtuung im genannten Umfang. -/
  | anspruch (umfang : Umfang)
  /-- Kein Anspruch aus Art 7. -/
  | keinAnspruch (grund : KeinAnspruchGrund)
  /-- Nicht entschieden: Die Rechtswidrigkeit ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Umfang des Anspruchs nach Art 7. -/
def vollerUmfang : Umfang := ⟨true, true⟩

/-- Art 7 mit VfGH G235/2015: Eine zunächst gesetzmäßige, nachträglich ungerechtfertigte Haft gibt keinen Anspruch; sonst entscheidet die Rechtswidrigkeit. Das Verschulden spielt keine Rolle (kein Parameter). -/
def pruefe : Lage → Ergebnis
  | .nurNachtraeglichUngerechtfertigt => .keinAnspruch .nurNachtraeglichUngerechtfertigt
  | .rechtswidrigkeit .ja => .anspruch vollerUmfang
  | .rechtswidrigkeit .nein => .keinAnspruch .nichtRechtswidrig
  | .rechtswidrigkeit .offen => .offen

/-- **Satz (Umfang):** Besteht der Anspruch, umfasst er den Vermögens- und den Nichtvermögensschaden. -/
theorem anspruch_umfasst_nichtvermoegen (l : Lage) (u : Umfang) (h : pruefe l = .anspruch u) : u.vermoegen = true ∧ u.nichtVermoegen = true := by
  cases l with
  | nurNachtraeglichUngerechtfertigt => simp [pruefe] at h
  | rechtswidrigkeit w =>
    cases w <;> simp [pruefe] at h
    subst h; exact ⟨rfl, rfl⟩

/-- **Satz (Anspruch nur bei feststehender Rechtswidrigkeit):** Ein Anspruch besteht genau dann, wenn die Rechtswidrigkeit `ja` ist (die zunächst gesetzmäßige Haft gibt keinen). -/
theorem anspruch_iff (l : Lage) :
    (∃ u, pruefe l = .anspruch u) ↔ l = .rechtswidrigkeit .ja := by
  cases l with
  | nurNachtraeglichUngerechtfertigt => simp [pruefe]
  | rechtswidrigkeit w => cases w <;> simp [pruefe]

/-- **Satz (offen ist nicht Anspruch):** Ist die Rechtswidrigkeit offen, ist das Ergebnis `offen`, nie Anspruch und nie kein Anspruch; und `offen` kommt nur so zustande. -/
theorem offen_nie_anspruch (l : Lage) : pruefe l = .offen ↔ l = .rechtswidrigkeit .offen := by
  cases l with
  | nurNachtraeglichUngerechtfertigt => simp [pruefe]
  | rechtswidrigkeit w => cases w <;> simp [pruefe]

/-- **Satz (nachträglich ungerechtfertigt, G235/2015):** Eine zunächst gesetzmäßige Haft gibt keinen Anspruch aus Art 7. -/
theorem nachtraeglich_kein_anspruch :
    pruefe .nurNachtraeglichUngerechtfertigt = .keinAnspruch .nurNachtraeglichUngerechtfertigt := rfl

/-- Rechtswidrigkeit aus dem Katalog (`PersFrBVG.Katalog`): Ein feststehender Mangel ergibt `ja`; sonst `offen`, nie `nein`, weil der Katalog allein die Rechtmäßigkeit nicht trägt. -/
def rechtswidrigAusKatalog : Katalog.EntzugsErgebnis → Wertung
  | .unzulaessig _ => .ja
  | _ => .offen

/-- **Satz (Katalog allein trägt keine Rechtmäßigkeit):** Aus dem Katalog allein folgt nie `nein` bei der Rechtswidrigkeit, auch wenn der Entzug dort `zulaessig` ist. -/
theorem katalog_zulaessig_nie_nein (e : Katalog.EntzugsErgebnis) : rechtswidrigAusKatalog e ≠ .nein := by
  cases e <;> simp [rechtswidrigAusKatalog]

/-- **Satz (kein Grund begründet den Anspruch):** Fällt der Entzug unter keinen Grund des Art 2 Abs 1 PersFrBVG, ist die Rechtswidrigkeit aus dem Katalog `ja` und der Anspruch besteht. -/
theorem kein_grund_gibt_anspruch (l : Katalog.Entzugslage) (h : l.zuordnung = .keinGrund) :
    pruefe (.rechtswidrigkeit (rechtswidrigAusKatalog (Katalog.pruefeEntzug l))) = .anspruch vollerUmfang := by
  simp [pruefe, rechtswidrigAusKatalog, Katalog.kein_grund_verboten l h]

/-- Rechtswidrigkeit aus der Frist (`PersFrBVG.Festnahme`): Eine Überschreitung der Höchstfrist oder ein unnötiger Aufschub ergibt `ja`; sonst `offen`, nie `nein`. -/
def rechtswidrigAusFrist : Festnahme.FristErgebnis → Wertung
  | .hoechstfristUeberschritten => .ja
  | .unnoetigerAufschub => .ja
  | _ => .offen

/-- **Satz (Fristüberschreitung begründet den Anspruch):** Hat die Behörde die Höchstfrist des Art 4 überschritten, besteht der Anspruch auf Genugtuung. -/
theorem frist_ueberschritten_gibt_anspruch :
    pruefe (.rechtswidrigkeit (rechtswidrigAusFrist .hoechstfristUeberschritten)) = .anspruch vollerUmfang := by
  decide

/-- **Satz (kein Verschulden nötig, Abgrenzung zu `AHG.Haftung`):** Es gibt einen Sachverhalt, bei dem Art 7 den Anspruch gibt (die Haft ist rechtswidrig) und `AHG.Haftung.pruefe` „kein Verschulden“ ergibt (das Organ handelte unverschuldet). -/
theorem art7_ohne_verschulden :
    pruefe (.rechtswidrigkeit .ja) = .anspruch vollerUmfang ∧
    AHG.Haftung.pruefe { vollziehung := true, rechtswidrig := true, verschulden := Verschuldensgrad.keines, schadenCent := 100000, abwendbarCent := 0,
                         rechtsmittelErgriffen := true } = AHG.Haftung.Ergebnis.keinVerschulden := by
  decide

open AustrianLawLean.Grundlagen.WertungSchnittstelle in
/-- **Satz (Monotonie und Exaktheit, Schnittstelle):** Entscheidet man die Rechtswidrigkeit, verfeinert sich das Ergebnis (`offen` darf sich entscheiden, Entschiedenes bleibt), und
    es ist genau dann offen, wenn die Rechtswidrigkeit `ja` und `nein` zuließe, die zu verschiedenen Ausgängen führen. Mit der flachen Ordnung des Ergebnistyps (`Verfeinerbar.flach`,
    Offen-Ausgang `Ergebnis.offen`); aus `flach_monoton_exakt`. -/
theorem pruefe_monoton_exakt :
    letI := Verfeinerbar.flach Ergebnis.offen
    Monoton (fun w : Wertung => pruefe (.rechtswidrigkeit w)) ∧ Exakt (fun w : Wertung => pruefe (.rechtswidrigkeit w)) :=
  flach_monoton_exakt Ergebnis.offen (fun w : Wertung => w) (fun _ => .anspruch vollerUmfang) (fun _ => .keinAnspruch .nichtRechtswidrig)
    (fun w => by cases w <;> rfl) (fun _ _ h => h) exakt_wertung (fun _ _ _ => rfl) (fun _ _ _ => rfl)
    (fun _ => by simp) (fun _ => by simp) (fun _ _ => by simp)

/-- **Beispiele (alle Lagen):** Die zunächst gesetzmäßige Haft gibt keinen Anspruch; wer die Rechtswidrigkeit nicht kennt, bekommt `offen`; ein feststehendes `nein` und `ja` geben
    »kein Anspruch« und »Anspruch«. Den Widerspruch »zunächst gesetzmäßig und rechtswidrig« gibt es als Lage nicht. -/
theorem beispiel_lagen :
    pruefe .nurNachtraeglichUngerechtfertigt = .keinAnspruch .nurNachtraeglichUngerechtfertigt ∧
    pruefe (.rechtswidrigkeit .nein) = .keinAnspruch .nichtRechtswidrig ∧
    pruefe (.rechtswidrigkeit .offen) = .offen ∧
    pruefe (.rechtswidrigkeit .ja) = .anspruch vollerUmfang := by
  decide

end AustrianLawLean.PersFrBVG.Genugtuung
