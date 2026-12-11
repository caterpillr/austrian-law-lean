import AustrianLawLean.StGB.Verkehrsunfall
import AustrianLawLean.StPO.Hinterbliebene
import AustrianLawLean.EKHG.Haftung

/-!
# Fall 6.17: Nach der Weihnachtsfeier

## Sachverhalt

Gerhard (42) feiert mit seinem Betrieb Weihnachten und fährt gegen 23 Uhr mit seinem Pkw nach Hause,
obwohl er viel getrunken hat. Der Alkotest nach dem Unfall zeigt 0,65 mg/l Atemluft (rund 1,3 Promille).
Auf einem Schutzweg erfasst er den Fußgänger Anton (70), der bei Grün quert. Anton stirbt noch an der
Unfallstelle. Anton war verheiratet mit Berta; sein Sohn Simon (40) lebt mit seiner Lebensgefährtin
Lena zusammen. Gerhards Kfz-Haftpflichtversicherer hat Gerhard wegen früherer Alkoholfahrten (Verletzung
vor dem Versicherungsfall, Kündigung binnen eines Monats) die Leistungsfreiheit angedroht.

Welche Strafdrohung gilt für Gerhard, und was ändert sich ohne Alkohol, bei grober Fahrlässigkeit oder bei
mehreren Toten? Bekommt er daneben eine Verwaltungsstrafe? Wie lange wird ihm die Lenkberechtigung
entzogen? Kommt Diversion in Betracht? Wer ist Opfer, wer kann sich als Privatbeteiligter anschließen?
Wie viel kann der Versicherer von Gerhard zurückfordern, und haftet Gerhard auch ohne Verschulden?

## Was der Fall zeigt

Der Fall verbindet `StGB.FahrlaessigeToetung`, `StGB.Verkehrsunfall`, `StPO.Hinterbliebene`,
`EKHG.Haftung` und `KHVG.Obliegenheit`.

* **Der Alkohol hebt den Strafrahmen:** Mit 0,65 mg/l (Stufe 1a des § 99 StVO, über 0,4 mg/l, der Grenze des § 5 Abs 1) liegt der
  Rauschzustand des § 81 Abs 2 StGB vor: bis 3 Jahre statt bis 1 Jahr nach § 80 Abs 1; ob die Tat grob
  fahrlässig war, spielt keine Rolle (`gerhard_strafrahmen`). Der Rauschzustand ist im Modell nach § 5
  Abs 1 und 1a StVO bestimmt (`rauschNachStVO`).
* **Mehrere Tote:** Sterben eine größere Zahl von Menschen, gilt § 81 Abs 3, 6 Monate bis 5 Jahre; die
  „größere Zahl“ ist ein Parameter (`variante_mehrere_tote`).
* **Keine Verwaltungsstrafe:** Weil die Tat gerichtlich strafbar ist, liegt nach § 99 Abs 6 lit c StVO keine
  Verwaltungsübertretung vor (`gerhard_verwaltungsstrafe`).
* **Entziehung bleibt:** § 26 Abs 2 FSG knüpft an ein „Delikt gemäß § 99 Abs. 1“ und sagt nichts darüber, ob
  das auch bei gerichtlicher Strafbarkeit gilt; der VwGH (Ra 2019/11/0061) präzisiert: Die Mindestdauer gilt
  auch ohne Verwaltungsübertretung: mindestens vier
  Monate bei Stufe 1a mit verschuldetem Unfall (`gerhard_entziehung`). Die bestimmte Tatsache liegt nach
  § 7 Abs 3 Z 2 FSG vor, mindestens drei Monate nach § 25 Abs 3 FSG.
* **Diversion bei Tod:** Auch wenn die Strafdrohung (bis 3 Jahre) unter fünf Jahren liegt, sperrt die Todesfolge
  die Diversion (§ 198 Abs 2 Z 3 StPO); nur bei einem fahrlässig getöteten Angehörigen des Beschuldigten kann
  es anders sein (`gerhard_diversion`).
* **Opfer und Privatbeteiligung:** Berta ist als Ehegattin Opfer und mit Erklärung Privatbeteiligte; Lena, die
  Lebensgefährtin des Sohnes, hat keine in § 65 Z 1 lit b genannte Beziehung zu Anton (`hinterbliebene`).
* **Regress:** Der Versicherer kann wegen Alkohols höchstens 11 000 Euro zurückfordern (`gerhard_regress`).
* **EKHG:** Der Halter haftet für den Personenschaden unabhängig vom Verschulden; die Entlastung scheitert,
  weil Gerhard nicht jede gebotene Sorgfalt beachtet hat (`gerhard_ekhg`).
* **Vertrauensgrundsatz:** Ein nüchterner Lenker darf auf das rechtmäßige Verhalten anderer vertrauen
  (§ 3 Abs 1 StVO); bei rechtzeitig erkennbarem Fehlverhalten nicht (`variante_nuechtern`).

## Verwendete Normen

RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
§§ 80, 81, 6, 88 StGB, §§ 3, 5, 99 StVO, §§ 7, 25, 26 FSG, §§ 65, 67, 198 StPO, §§ 1, 2, 9 EKHG, §§ 5, 7 KHVG.

## Nicht modelliert

* Ob Gerhard sorgfaltswidrig und schuldfähig war, ob der Rauschzustand die Zurechnungsfähigkeit ausschloss
  (§ 287 StGB), Strafzumessung, Gemeingefährdung (§ 177 StGB), Mitverschulden Antons (§ 7 EKHG).
* Die Höhe des Anspruchs der Hinterbliebenen (Unterhaltsersatz, Begräbniskosten), das Direktanspruchsrecht
  gegen den Versicherer und die Einzelheiten des Regresses (Kündigung, Zeitpunkt).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Weihnachtsfeier

open StGB.FahrlaessigeToetung StGB.Verkehrsunfall StPO.Hinterbliebene StVO.Alkohol

/-- Die Messung: 0,65 mg/l Atemluft (Hundertstel mg/l: 65). -/
def messung : Messung := .atemluft 65

/-- Der Sachverhalt: Ein Mensch stirbt, Gerhard fährt im Rauschzustand nach § 5 Abs 1 StVO mit absehbarer
    Autofahrt. Angenommen (Wertungen, ausdrücklich `ja`): das Verhalten war objektiv sorgfaltswidrig
    (`sorgfaltswidrig`), der Erfolg objektiv vorhersehbar (`vorhersehbar`) und zurechenbar (`zurechenbar`),
    Gerhard war befähigt, und die Sorgfalt war ihm zuzumuten (`befaehigtUndZumutbar`), und die bevorstehende
    gefährliche Tätigkeit (Heimfahrt mit dem Pkw) war vorhersehbar (`taetigkeitVorhersehbar`); bleibt eine
    der ersten vier Wertungen `offen`, wäre das Ergebnis `fahrlaessigkeitOffen`, bei offenem
    `taetigkeitVorhersehbar` `rauschQualifikationOffen .n80Abs1`. Das Verhalten ist nicht „ungewöhnlich und auffallend
    sorgfaltswidrig“ im Sinn des § 6 Abs 3 (`auffallendSorgfaltswidrig := nein`, Annahme des Falls). -/
def gerhard : Sachverhalt :=
  { sorgfaltswidrig := .ja, vorhersehbar := .ja, zurechenbar := .ja, befaehigtUndZumutbar := .ja,
    auffallendSorgfaltswidrig := .nein, rausch := rauschNachStVO {} messung, taetigkeitVorhersehbar := .ja }

/-- Teil 1: § 81 Abs 2 StGB, bis 3 Jahre. Bleibt `taetigkeitVorhersehbar` offen, bleibt die
    Rauschqualifikation offen (`rauschQualifikationOffen .n80Abs1`). Ohne Alkohol (0,30 mg/l) bliebe es bei
    § 80 Abs 1, bis 1 Jahr. Bei grober Fahrlässigkeit ohne Alkohol gilt § 81 Abs 1 mit demselben Rahmen
    (unter denselben Fahrlässigkeitsannahmen wie bei `gerhard`). -/
theorem gerhard_strafrahmen :
    beurteile .ab2016 gerhard = .norm .n81Abs2 ∧
    (beurteile .ab2016 gerhard).strafdrohung = some (.freiheitsstrafeMonate 0 36) ∧
    beurteile .ab2016 { gerhard with taetigkeitVorhersehbar := .offen }
      = .rauschQualifikationOffen .n80Abs1 ∧
    beurteile .ab2016 { gerhard with rausch := rauschNachStVO {} (.atemluft 30) } = .norm .n80Abs1 ∧
    (beurteile .ab2016 { gerhard with rausch := rauschNachStVO {} (.atemluft 30) }).strafdrohung
      = some (.freiheitsstrafeMonate 0 12) ∧
    beurteile .ab2016 { gerhard with rausch := .keiner, auffallendSorgfaltswidrig := .ja,
                                     geradezuWahrscheinlich := true }
      = .norm .n81Abs1 := by
  decide

/-- Variante: Eine größere Zahl von Menschen stirbt (Parameter): § 81 Abs 3, 6 Monate bis 5 Jahre. -/
theorem variante_mehrere_tote :
    beurteile .ab2016 { gerhard with tote := 5, groessereZahl := true } = .norm .n81Abs3 ∧
    (beurteile .ab2016 { gerhard with tote := 5, groessereZahl := true }).strafdrohung
      = some (.freiheitsstrafeMonate 6 60) := by
  decide

/-- Teil 2: Keine Verwaltungsübertretung neben der gerichtlichen Tat (§ 99 Abs 6 lit c StVO); ohne
    gerichtliche Strafbarkeit gälte die Geldstrafe der Stufe. -/
theorem gerhard_verwaltungsstrafe :
    verwaltungsstrafe {} messung true = .entfaelltNach99Abs6litc ∧
    verwaltungsstrafe {} messung false = .sanktion (sanktion {} messung) := by
  decide

/-- Teil 3: Entziehung. Stufe 1a, Unfall verschuldet: mindestens vier Monate nach der Rechtsprechung des
    VwGH; ohne diese Präzisierung läge bei gerichtlicher Strafbarkeit keine in § 26 geregelte Dauer vor.
    Bestimmte Tatsache nach § 7 Abs 3 Z 2 FSG: mindestens drei Monate nach § 25 Abs 3. -/
theorem gerhard_entziehung :
    stufe {} messung = .stvo99Abs1a ∧
    entziehungNachGerichtsdelikt (stufe {} messung) {} { unfallVerschuldet := true } = .mindestens 4 ∧
    entziehungWortlaut (stufe {} messung) {} { unfallVerschuldet := true } true = .nichtIn26Geregelt ∧
    bestimmteTatsacheZ2 true true = true ∧
    entziehungMonate (bestimmteTatsacheZ2 true true) 1 = some 3 := by
  decide

/-- Teil 4: Diversion. § 81 Abs 2 (bis 3 Jahre) läge unter der Fünfjahresgrenze, doch die Todesfolge sperrt
    (§ 198 Abs 2 Z 3 StPO). Wäre Gerhard der Bruder gewesen, hätte er einen Angehörigen fahrlässig getötet;
    mit dieser Ausnahme und ohne schwere Schuld wäre Diversion geboten. Bei schwerer Schuld nicht. -/
theorem gerhard_diversion :
    diversionsErgebnis (beurteile .ab2016 gerhard) false false = some .unzulaessig ∧
    diversionsErgebnis (beurteile .ab2016 gerhard) false true = some .diversionGeboten ∧
    diversionsErgebnis (beurteile .ab2016 gerhard) true true = some .unzulaessig := by
  decide

/-- Teil 5: Opfer. Berta (Ehegattin) ist Opfer und mit Erklärung Privatbeteiligte; Lena (Lebensgefährtin
    des Sohnes) hat keine genannte Beziehung zu Anton, ist also kein Opfer nach lit b. Simon (Sohn, Verwandter
    in gerader Linie) ist Opfer. -/
theorem hinterbliebene :
    StPO.Rechte.istOpfer (betroffener .ehegatte false) = true ∧
    StPO.Rechte.istPrivatbeteiligter (betroffener .ehegatte true) = true ∧
    StPO.Rechte.istOpfer (betroffener .verwandterGeraderLinie false) = true ∧
    StPO.Rechte.istOpfer (betroffener .sonstige true) = false ∧
    StPO.Rechte.istPrivatbeteiligter (betroffener .sonstige true) = false := by
  decide

/-- Teil 6: Regress. Der Versicherer kann wegen Alkohols höchstens 11 000 Euro (1 100 000 Cent) zurückfordern,
    auch bei einer Entschädigung von 50 000 Euro; ohne rechtskräftige Feststellung der Alkoholisierung
    (§ 5 Abs 4 KHVG) gar nichts. -/
theorem gerhard_regress :
    regressWegenAlkohol true KHVG.Obliegenheit.verletzungGekuendigt 5000000 = .leistungsfreiBis 1100000 ∧
    regressWegenAlkohol false KHVG.Obliegenheit.verletzungGekuendigt 5000000 = .keineLeistungsfreiheit := by
  decide

/-- Teil 7: EKHG. Pkw, Unfall beim Betrieb, Tod: Das Gesetz ist anwendbar; Gerhard haftet, weil er nicht
    jede gebotene Sorgfalt beachtet hat. Hätte ein nüchterner Lenker alle Sorgfalt beachtet und wäre Anton
    plötzlich auf die Fahrbahn gesprungen, wäre die Haftung ausgeschlossen. -/
theorem gerhard_ekhg :
    let u : EKHG.Haftung.Unfall :=
      { art := .kraftfahrzeug, beimBetrieb := true, schaden := .tod, bauartHoechstgeschwindigkeit := 180 }
    EKHG.Haftung.pruefe u
      { sonstUnabwendbar := false, verhaltenGeschaedigterDritterOderTier := true,
        gebotenSorgfaltBeachtet := false, ausserordentlicheBetriebsgefahr := false,
        fehlerOderVersagen := false } = .haftet ∧
    EKHG.Haftung.pruefe u
      { sonstUnabwendbar := false, verhaltenGeschaedigterDritterOderTier := true,
        gebotenSorgfaltBeachtet := true, ausserordentlicheBetriebsgefahr := false,
        fehlerOderVersagen := false } = .ausgeschlossen := by
  decide

/-- Variante: Gerhard ist nüchtern. Anton quert bei Rot, das Fehlverhalten ist nicht erkennbar und
    Gerhard bleibt im erlaubten Risiko: Er darf vertrauen, § 80 ist nicht erfüllt (auch wenn Vorhersehbarkeit,
    Zurechenbarkeit und Befähigung offen bleiben). Hätte er das Fehlverhalten rechtzeitig erkennen können,
    wäre er leicht fahrlässig: § 80 Abs 1. Angenommen (Wertungen, mit `.ja` entschieden): der Erfolg war
    objektiv vorhersehbar (`vorhersehbar`) und zurechenbar (`zurechenbar`), und Gerhard war befähigt, und die
    Sorgfalt war ihm zuzumuten (`befaehigtUndZumutbar`); ohne diese Annahmen wäre die zweite Aussage
    `fahrlaessigkeitOffen` statt § 80 Abs 1. -/
theorem variante_nuechtern :
    beurteile .ab2016 (zuSachverhalt {} .offen .offen .offen) = .fahrlaessigkeitFehlt ∧
    beurteile .ab2016 (zuSachverhalt { erkennbar := true } .ja .ja .ja) = .norm .n80Abs1 ∧
    beurteile .ab2016 (zuSachverhalt { erkennbar := true } .offen .offen .offen) = .fahrlaessigkeitOffen := by
  decide

end AustrianLawLean.Faelle.Weihnachtsfeier
