import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.ArbVG.Kuendigungsverfahren
import AustrianLawLean.ArbVG.Kuendigungsanfechtung
import AustrianLawLean.ArbVG.Betriebsratsschutz

/-!
# Fall 2.19: Die Lenzbauer Bürotechnik GmbH wächst, und der Betriebsrat fehlt (fiktiver Fall)

**Dieser Fall ist erfunden.** Namen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und kein Urteil dazu. Er zeigt nur, wie die Module `ArbVG.Betriebsrat`,
`ArbVG.Kuendigungsverfahren`, `ArbVG.Kuendigungsanfechtung` und `ArbVG.Betriebsratsschutz` an einem Sachverhalt zusammenspielen.

## Sachverhalt

Die Lenzbauer Bürotechnik GmbH hat zu Beginn des Jahres 2026 vier Arbeitnehmer, alle über 16 und dauernd beschäftigt, alle Arbeiter. Im Laufe des Jahres kommen weitere dazu:
zuerst eine fünfte Arbeiterin, später weitere Arbeiter und Arbeiterinnen; im Frühjahr sind es zwölf Beschäftigte, darunter eine Heimarbeiterin. Eine der zwölf, Frau Berger, ist seit
sechs Jahren (72 Monaten) dabei. Am Montag, 2. März 2026, kündigt die Geschäftsführung Frau Berger. Ein Betriebsrat ist nicht gewählt worden.

**Annahmen des Falls** (sie stehen so in den Beispielen unten): Alle Beschäftigten außer der Heimarbeiterin sind Arbeiter und Arbeitnehmer im Sinn des § 36 ArbVG, über 16 Jahre alt und dauernd beschäftigt;
Gruppen und Gruppenversammlungen spielen keine Rolle (nur eine Arbeitnehmergruppe, Teil 1 bis 3). Der Zugang der Kündigung ist in Teil 1 bis 3 der 2. März 2026.
Frau Berger ficht, wenn sie anficht, am letzten Tag der Frist an.

**Abwandlung in Teil 4 (nicht der Sachverhalt oben):** Es bestünde ein Betriebsrat, der am 2. März 2026 verständigt wird und nicht Stellung nimmt; die Geschäftsführung spräche die Kündigung frühestens am
10. März 2026 aus, sie ginge Frau Berger am selben Tag zu, und die Anfechtungsfrist liefe bis 24. März 2026.

**Abwandlung in Teil 5 (eigenes Szenario):** Herr Pichler ist Mitglied eines Betriebsrats, dessen Wahl am 10. Jänner 2026 angenommen wurde (Annahme der Wahl), und an der Mitgliedschaft ändert sich nichts.
Das passt nicht zum Sachverhalt oben (am 10. Jänner 2026 hatte die GmbH vier Arbeitnehmer, einen Betriebsrat gibt es nicht); Teil 5 zeigt nur den Schutz eines Betriebsratsmitglieds. Bei der Kündigung des Herrn
Pichler nehmen wir an, dass kein Kündigungsgrund nach § 121 ArbVG erfüllt ist.

Brauchte die GmbH einen Betriebsrat, und wie groß wäre er? Konnte Frau Berger die Kündigung anfechten, und wie lange? Wie wäre es mit einem Betriebsrat gewesen? Was gilt, wenn ein
Betriebsratsmitglied gekündigt werden soll?

## Was der Fall zeigt

* **Die Schwelle (`teil1_schwelle`):** Mit vier gewöhnlichen Arbeitnehmern sind keine Organe zu bilden, mit fünf schon (§ 40 Abs 1 ArbVG); der Betriebsrat besteht dann aus einem Mitglied (§ 50 Abs 1). Ob die
  Pflicht, ihn zu bilden, die GmbH trifft, sagt das Modell nicht: Sie trifft die Arbeitnehmerschaft (OGH RS0051100).
* **Zwölf Beschäftigte, davon eine Heimarbeiterin (`teil2_zwoelf`):** Die Heimarbeiterin zählt für die Schwelle nicht mit (§ 40 Abs 1 zweiter Satz); die elf übrigen genügen. Der Betriebsrat hätte zwei Mitglieder
  (zehn bis neunzehn Arbeitnehmer, § 50 Abs 1); ob die Heimarbeiterin bei § 50 mitzählt, sagt der Wortlaut nicht ausdrücklich, das Ergebnis ist mit elf oder zwölf dasselbe. Ist bei einer Person offen, ob sie dauernd beschäftigt ist, bleibt
  die Frage nach der Schwelle trotzdem entschieden, solange mindestens fünf sicher zählen; wären es nur vier sichere und eine offene, wäre sie `offen` (`teil2_offen`).
* **Die Kündigung ohne Betriebsrat (`teil3_ohne_betriebsrat`):** Besteht kein Betriebsrat, obwohl einer zu errichten wäre (hier ja), gibt es kein Vorverfahren nach § 105 (RS0051100); die Arbeitnehmerin kann binnen zwei
  Wochen nach Zugang anfechten (§ 107 ArbVG): bis einschließlich 16. März 2026. Am 17. März wäre es nach dem Fristende (Fristen nach §§ 32, 33 AVG, § 169 ArbVG; der 16. März 2026 ist ein Montag, eine Verschiebung findet nicht statt). Ob die Anfechtung
  Erfolg hat, ist Sache von Sozialwidrigkeit oder Motiv (`ArbVG.Kuendigungsanfechtung`); wegen der Wartezeit von sechs Monaten (Frau Berger: 72 Monate) wäre sie dort nicht ausgeschlossen. Nimmt man an, dass ihre wesentlichen Interessen beeinträchtigt sind und der Betriebsinhaber keine Gründe
  nachweist (Annahme, nicht Sachverhalt), ergibt das Modell „sozialwidrig“ (`teil3_sozial`); ob diese Annahmen zutreffen, entscheidet das Gericht.
* **Mit Betriebsrat (`teil4_mit_betriebsrat`):** Hätte der Betriebsrat bestanden und wäre er am 2. März verständigt worden, wäre eine Kündigung bis einschließlich 9. März rechtsunwirksam, ab dem 10. März nicht wegen des
  Vorverfahrens; hat er nicht Stellung genommen, hat die Arbeitnehmerin zwei Wochen ab Zugang (§ 105 Abs 4): bei Kündigung und Zugang am 10. März bis einschließlich 24. März 2026. Wurde er überhaupt nicht verständigt, ist die Kündigung im Modell rechtsunwirksam
  (**Lesart**, siehe `ArbVG.Kuendigungsverfahren`).
* **Betriebsratsmitglied (Abwandlung, `teil5_betriebsratsmitglied`):** Herr Pichler darf bei sonstiger Rechtsunwirksamkeit nur nach vorheriger Zustimmung des Gerichts gekündigt werden (§ 120 Abs 1 ArbVG); ohne
  Grund nach § 121 darf das Gericht nicht zustimmen. Der Schutz hat am 10. Jänner 2026 begonnen und besteht noch (`teil5_schutz`).

## Verwendete Normen

RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: ArbVG §§ 40, 50 (`NOR40091855`, `NOR40123089`, siehe `ArbVG/Betriebsrat`), §§ 105, 107 (`NOR40245727`, `NOR40123098`,
siehe `ArbVG/Kuendigungsverfahren` und `ArbVG/Kuendigungsanfechtung`), §§ 120, 121 (`NOR12097095`, `NOR12097096`, siehe `ArbVG/Betriebsratsschutz`).

## Nicht modelliert

* Die Kündigungsfrist und der Kündigungstermin, andere Gründe für die Unwirksamkeit der Kündigung (etwa Diskriminierung, Mutterschutz), die Interessenabwägung des Gerichts, Beweislast und Kosten, die
  Entscheidung des Gerichts über die Zustimmung nach § 120, und die Wahl des Betriebsrats selbst.
* Ob die GmbH einen Betriebsrat „hätte haben müssen“ im Sinn einer Pflicht des Betriebsinhabers (nach RS0051100 trifft die Bildung die Arbeitnehmerschaft; § 107 knüpft nur an die Errichtungspflicht).
* Ein Praxisfall mit echter Entscheidung wird hier nicht gezeigt: Die gelesenen Rechtssätze nennen keine Zahlen, die sich an einem entschiedenen Fall nachrechnen ließen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.KuendigungOhneBetriebsrat

open AustrianLawLean.ArbVG.Betriebsrat AustrianLawLean.ArbVG.Kuendigungsverfahren AustrianLawLean.AVG.Fristen AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Kuendigungsanfechtung (sozial)

/-- Vier und fünf gewöhnliche Arbeiter: Mit vier sind keine Organe zu bilden, mit fünf schon, der Betriebsrat hat dann ein Mitglied. -/
theorem teil1_schwelle :
    organeZuBilden (List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = nein ∧ organeZuBilden (List.replicate 5 (gewoehnlicherArbeitnehmer .arbeiter)) = ja ∧
    mitgliederzahl 5 = 1 := by
  decide

/-- Die zwölf Beschäftigten: elf gewöhnliche und eine Heimarbeiterin (Annahme: alle Arbeitnehmer und dauernd beschäftigt, nur eine Gruppe). -/
def zwoelf : List BrPerson :=
  ({ gewoehnlicherArbeitnehmer .arbeiter with heimarbeiter := true } : BrPerson) :: List.replicate 11 (gewoehnlicherArbeitnehmer .arbeiter)

/-- Teil 2: Die Heimarbeiterin zählt nicht mit, aber elf genügen: Organe sind zu bilden; der Betriebsrat hätte zwei Mitglieder (zehn bis neunzehn Arbeitnehmer). Ist bei einer Person offen, ob sie dauernd beschäftigt ist
und sind es sonst nur vier gewöhnliche, bleibt die Frage nach der Schwelle offen. -/
theorem teil2_zwoelf :
    organeZuBilden zwoelf = ja ∧ mitgliederzahl 11 = 2 ∧ mitgliederzahl 12 = 2 ∧ mitgliederzahl 9 = 1 ∧ mitgliederzahl 10 = 2 := by
  decide

/-- Teil 2, Abwandlung: Eine offene Person (dauernde Beschäftigung ungeklärt) und vier sichere Arbeiter: Die Frage nach der Schwelle bleibt offen. -/
theorem teil2_offen :
    organeZuBilden (({ gewoehnlicherArbeitnehmer .arbeiter with dauernd := offen } : BrPerson) ::
      List.replicate 4 (gewoehnlicherArbeitnehmer .arbeiter)) = offen := by
  decide

/-- Teil 3: Kein Betriebsrat, aber einer zu errichten (die Lage folgt aus der Belegschaft): kein Vorverfahren, Anfechtung bis 16. März 2026; am 17. März nach dem Fristende (ohne Verschiebung); der Betriebsrat hat kein
Anfechtungsrecht. -/
theorem teil3_ohne_betriebsrat :
    brLage false (organeZuBilden zwoelf) = .keinBetriebsratAberZuErrichten ∧
    pflichtenBeiKuendigung (brLage false (organeZuBilden zwoelf)) = { verstaendigung := nein, wartefristTage := none } ∧
    anfechtungsfrist kalender2026 (brLage false (organeZuBilden zwoelf)) .arbeitnehmer .keineStellungnahme false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .bis ⟨2026, 3, 16⟩ ∧
    rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 16⟩ = .innerhalbDerFrist ∧
    rechtzeitigAm (.bis ⟨2026, 3, 16⟩) ⟨2026, 3, 17⟩ = .nachFristende ∧
    anfechtungsfrist kalender2026 (brLage false (organeZuBilden zwoelf)) .betriebsrat .keineStellungnahme false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ = .keinAnfechtungsrecht := by
  decide +kernel

/-- Teil 3, Sozialwidrigkeit: Frau Berger ist seit 72 Monaten im Betrieb; die Wartezeit von sechs Monaten steht der Anfechtung nicht entgegen, und der Betriebsrat hat nicht zugestimmt. Ob wesentliche Interessen
beeinträchtigt sind und ob der Betriebsinhaber Gründe nachweist, entscheidet das Gericht; hier angenommen: beeinträchtigt, kein Nachweis durch Person oder Betrieb (`personRechtfertigt` und `betriebRechtfertigt` `nein`; Annahme dieser Beispielrechnung). -/
theorem teil3_sozial :
    sozial { monateImBetrieb := 72, brStellung := .keineStellungnahme, wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := .nein, betriebRechtfertigt := .nein } = .sozialwidrig := by
  decide

/-- Teil 4 (Abwandlung mit Betriebsrat): am 2. März 2026 verständigt (Lage: Betriebsrat besteht): Kündigung am 9. März zu früh, am 10. März nicht wegen des Vorverfahrens; ohne Verständigung rechtsunwirksam (Lesart);
Anfechtungsfrist der Arbeitnehmerin bei Zugang am 10. März zwei Wochen, also bis 24. März. -/
theorem teil4_mit_betriebsrat :
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 9⟩ = .unwirksamVorAblaufDerFrist ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht (.am ⟨2026, 3, 2⟩) false ⟨2026, 3, 10⟩ = .ohneMangelDesVorverfahrens ∧
    kuendigungAusgesprochen kalender2026 .betriebsratBesteht .keine false ⟨2026, 3, 10⟩ = .unwirksamOhneVerstaendigung ∧
    anfechtungsfrist kalender2026 .betriebsratBesteht .arbeitnehmer .keineStellungnahme false ⟨2026, 3, 10⟩ ⟨2026, 3, 10⟩ = .bis ⟨2026, 3, 24⟩ := by
  decide +kernel

/-- Teil 5 (eigenes Szenario): Herr Pichler, Betriebsratsmitglied seit 10. Jänner 2026: geschützt am 2. März 2026; die Kündigung ohne vorherige Zustimmung des Gerichts ist rechtsunwirksam; ohne Grund nach § 121 darf das Gericht nicht zustimmen. -/
theorem teil5_betriebsratsmitglied :
    AustrianLawLean.ArbVG.Betriebsratsschutz.kuendigungWirkung120 true .keine = .rechtsunwirksam ∧
    AustrianLawLean.ArbVG.Betriebsratsschutz.kuendigungWirkung120 true .vorher = .nichtWegenSchutzUnwirksam ∧
    AustrianLawLean.ArbVG.Betriebsratsschutz.voraussetzung121 AustrianLawLean.ArbVG.Betriebsratsschutz.ohneGrund = .nichtErfuellt := by
  decide

/-- Teil 5 (eigenes Szenario): Der Schutz des Herrn Pichler besteht am 2. März 2026 (Wahl angenommen am 10. Jänner 2026, Tätigkeitsdauer bis 9. Jänner 2031, nicht erloschen). -/
theorem teil5_schutz :
    AustrianLawLean.ArbVG.Betriebsratsschutz.brSchutzAm kalender2026
      { annahmeDerWahl := ⟨2026, 1, 10⟩, erloschenAm := none, betriebDauerndEingestellt := false, ablaufTaetigkeitsdauer := ⟨2031, 1, 9⟩ } ⟨2026, 3, 2⟩ = true := by
  decide +kernel

end AustrianLawLean.Faelle.KuendigungOhneBetriebsrat
