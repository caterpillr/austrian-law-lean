import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Mindestsicherung: Anspruch und persönliche Voraussetzungen (§§ 2, 3 MSG Tir)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. Mindestsicherungsgesetz, Tiroler (Gesetzesnummer 20000455).
Dokumentnummern: § 3 `LTI40054542` (Fassung ab 1. Juli 2026), § 2 `LTI40054541` (ab 1. Juli 2026), § 1 `LTI40054540`
(ab 1. Juli 2026).

Zitate (wörtlich, Auszüge):
* **§ 3 Abs 1 Satz 1:** „Anspruch auf Leistungen der Mindestsicherung haben unbeschadet zwingender völkerrechtlicher
  oder unionsrechtlicher Verpflichtungen ausschließlich österreichische Staatsbürger und Asylberechtigte, im Übrigen
  nur dauerhaft niedergelassene Fremde, die sich seit mindestens fünf Jahren dauerhaft tatsächlich und rechtmäßig im
  Bundesgebiet aufhalten.“
* **§ 3 Abs 1 Satz 2:** „Vor Ablauf der Frist sind zudem aufenthaltsberechtigte Unionsbürger, Staatsangehörige des
  EWR-Abkommens und der Schweiz und Drittstaatsangehörige österreichischen Staatsbürgern nur insoweit gleichgestellt,
  als eine Gewährung von Mindestsicherung aufgrund völkerrechtlicher oder unionsrechtlicher Vorschriften zwingend
  geboten ist und dies im Einzelfall nach Anhörung der zuständigen Fremdenbehörde festgestellt wurde.“
* **§ 3 Abs 2:** „Mindestsicherung kann nur Personen gewährt werden, die in Tirol ihren Hauptwohnsitz, oder in
  Ermangelung eines solchen, ihren Aufenthalt haben.“
* **§ 3 Abs 4:** „Keinen Anspruch auf Mindestsicherung haben jedenfalls: a) Personen ohne tatsächlichen Aufenthalt in
  Tirol, b) Fremde, auf die das Tiroler Grundversorgungsgesetz anzuwenden ist, c) ausreisepflichtige Fremde, d)
  Personen, die wegen einer oder mehrerer mit Vorsatz begangener gerichtlich strafbarer Handlungen zu einer
  unbedingten Freiheitsstrafe von zumindest sechs Monaten verurteilt wurden, für den Zeitraum der Verbüßung ihrer
  Strafhaft in einer Anstalt, […]“
* **§ 2 Abs 1:** „In einer Notlage befindet sich, wer a) seinen Lebensunterhalt, seinen Wohnbedarf oder den bei
  Krankheit, Schwangerschaft und Entbindung sowie für ein einfaches Begräbnis auftretenden Bedarf
  (Grundbedürfnisse) nicht oder nicht in ausreichendem Ausmaß aus eigenen Kräften und Mitteln oder mit Hilfe Dritter
  decken kann oder b) […]“ (Die Notlage ist im Modell nicht geprüft.)

Die Fünfjahresfrist ist im Modell als 60 volle Monate gefasst (Lesart: „seit mindestens fünf Jahren“ ohne genaue
Tageszählung; ein Satz zeigt den Unterschied zur Tageszählung nicht, die Monate sind die kleinste Einheit des Modells). Die Ausschlüsse
des § 3 Abs 4 lit a bis f sind Tatsachen und stehen fest, sobald die Eingabe sie angibt. ‚Zwingend geboten und nach Anhörung
festgestellt‘ (§ 3 Abs 1 Satz 1 „unbeschadet“ und Satz 2) ist eine Wertung (`zwingendGeboten`), die der Aufrufer entscheidet.
Sie fasst zwei Fragen in einer Eingabe zusammen (Rechtsfrage ‚zwingend geboten‘, Verfahrensfrage ‚festgestellt nach Anhörung‘; Sammelwertung,
Vereinfachung): `.ja` heißt, beides liegt vor, `.nein`, die Voraussetzung fehlt, `.offen`, es ist nicht entschieden (`zwingend_geboten_sammelwertung`).

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Mindestsicherung Fünfjahresfrist" --gericht Lvwg` (44 Treffer, die ersten
zehn gelesen; ein Entscheid des LVwG Tirol vom 6. November 2026 betrifft § 3 MSG Tir, LVwG-2025/21/3070-118,
ECLI:AT:LVWGTI:2026:LVwG.2025.21.3070.118). Nur der Verfahrensgang ist gelesen, nicht die Begründung: Der angefochtene Bescheid vom
10. 11. 2025 stützt sich auf ‚§ 3 Abs 4 lit d‘ im Sinn des Arbeitnehmer- und Daueraufenthaltsrechts, in der hier modellierten Fassung ab
1. 7. 2026 ist lit d aber die Strafhaft; die Entscheidung erging also zu einer früheren Fassung des § 3. Sie ist nur als Quelle genannt und
begründet keinen Satz. Beim Gerichtshof (VwGH) gab es zu `MSG Tir §3`
keinen Treffer. Ein Rechtssatz, der über den Wortlaut hinausgeht, ist nicht zitiert.

## Befunde

* **Die Fünfjahresregel trennt Staatsbürger und Asylberechtigte von den Fremden (`fremd_nach_60_monaten`):** Eine Fremde mit
  dauerhafter Niederlassung hat mit 60 Monaten Aufenthalt Anspruch (Lesart der Frist, siehe oben); mit 59 Monaten hängt der Anspruch an
  der Gleichstellung (‚unbeschadet zwingender völker- oder unionsrechtlicher Verpflichtungen‘, Satz 2): `nein` nur, wenn sie nicht geboten ist,
  `ja`, wenn sie geboten und festgestellt ist, sonst `offen`. Das Modell setzt kein festes ‚nein‘ vor Fristablauf.
* **Feststehende Ausschlüsse gehen vor der offenen Gleichstellung (`strafhaft_schlaegt_offen`):** Wer in Strafhaft ist,
  hat keinen Anspruch, auch wenn die Gleichstellung nach Satz 2 offen ist (Wortlaut: „jedenfalls“ in Abs 4).
* **Gleichstellung vor Ablauf der Frist ist nur eine Wertung (`gleichstellung_nur_vor_frist`):** Ohne Entscheidung darüber bleibt der
  Anspruch offen; mit der Frist nach 60 Monaten entfällt die Wertung.
* **Jeder Ausschluss des Abs 4 wirkt einzeln (`ausschluss_je_grund`):** Fehlender Aufenthalt, Grundversorgung, Ausreisepflicht, Strafhaft,
  Tourist und Studierende ohne Erwerb führen je für sich zu `nein`, auch bei Staatsbürgern.

## Nicht modelliert

* Die Notlage (§ 2 Abs 1) und die Bereitschaft, sich um die Abwendung zu bemühen (§ 1 Abs 2): Tatsachenfragen ohne Modell.
* Die Ausnahmeregelung für Grundleistungen nach dem Grundversorgungsgesetz (§ 3 Abs 4 lit b) wird als Tatsache übergeben, nicht
  aus dem Grundversorgungsgesetz hergeleitet.
* Die Leistung nach § 3 Abs 3 (Grundleistungen auf Grundlage des Privatrechts für rechtmäßig Aufhältige ohne Anspruch,
  zur Vermeidung besonderer Härten): Sie ist kein Anspruch und hier nicht modelliert; `anspruch` gibt dafür `nein` aus.
* Subsidiär Schutzberechtigte: Der Wortlaut nennt sie nicht; sie fallen als Fremde unter Satz 1 (fünf Jahre) und gegebenenfalls unter
  § 3 Abs 4 lit b (Grundversorgung); das Modell unterscheidet sie nicht von anderen Fremden. Ein anderes Land (Kärnten) schließt sie ausdrücklich aus.
* Die Wartefrist im Einzelnen (genaue Tage, Unterbrechungen, Zählung bei Wechsel des Bundeslandes).
* Die Höhe der Grundleistungen (§§ 5 bis 5e), siehe `TMSG/Bemessung.lean`; Wohnung und Zusatzleistungen (§§ 6, 14), siehe
  `TMSG/Leistungen.lean`; eigene Mittel (§§ 15, 18), Kürzung und Ruhen (§§ 16, 16a, 19, 19a) und Ersatz (§§ 20, 22, 23, 25, 26), siehe
  `TMSG/Mittel.lean`, `TMSG/Kuerzung.lean` und `TMSG/Ersatz.lean`. Nicht modelliert bleiben die übrigen Leistungsarten
  (§§ 4, 7 bis 13, 14a) sowie §§ 17, 21 und 24.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3 MSG Tir (Tiroler Mindestsicherung, Anspruch) | `fremd_nach_60_monaten`, `strafhaft_schlaegt_offen`, `gleichstellung_nur_vor_frist`

namespace AustrianLawLean.TMSG.Anspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gruppen, die § 3 Abs 1 unterscheidet. -/
inductive Status where
  /-- Österreichische Staatsbürger: Anspruch ohne Wartefrist (§ 3 Abs 1 Satz 1). -/
  | staatsbuerger
  /-- Asylberechtigte: Anspruch ohne Wartefrist (§ 3 Abs 1 Satz 1). -/
  | asylberechtigt
  /-- Fremde: aufenthaltsberechtigte Unionsbürger, EWR- und Schweizer Staatsangehörige, Drittstaatsangehörige und sonstige. Anspruch
      nach fünf Jahren dauerhafter Niederlassung (§ 3 Abs 1 Satz 1); davor nur, wenn die Gleichstellung zwingend geboten und festgestellt
      ist (Satz 1 ‚unbeschadet‘, Satz 2; `zwingendGeboten`). -/
  | fremd
  deriving DecidableEq, Repr

/-- Eine Person mit den Tatsachen, auf die § 3 es ankommen lässt. Jedes Feld ist Pflicht (keine stille Voreinstellung). -/
structure Person where
  /-- Gruppe nach § 3 Abs 1. -/
  status : Status
  /-- Dauer des tatsächlichen und rechtmäßigen Aufenthalts im Bundesgebiet in vollen Monaten (§ 3 Abs 1 Satz 1; ‚dauerhaft‘ steht im Text
      bei der Niederlassung, siehe `dauerhaftNiedergelassen`). -/
  monateAufenthalt : Nat
  /-- Dauerhaft niedergelassen (§ 3 Abs 1 Satz 1, Tatsache). -/
  dauerhaftNiedergelassen : Bool
  /-- Hauptwohnsitz in Tirol oder, ohne einen solchen, Aufenthalt in Tirol (§ 3 Abs 2, Tatsache). -/
  wohnsitzOderAufenthaltTirol : Bool
  /-- Tatsächlicher Aufenthalt in Tirol (§ 3 Abs 4 lit a). -/
  tatsaechlichInTirol : Bool
  /-- Das Tiroler Grundversorgungsgesetz ist auf die Person anzuwenden (§ 3 Abs 4 lit b). -/
  grundversorgung : Bool
  /-- Ausreisepflichtig (§ 3 Abs 4 lit c). -/
  ausreisepflichtig : Bool
  /-- Einreise visumsfrei oder mit Visum als Tourist (§ 3 Abs 4 lit e). -/
  tourist : Bool
  /-- Volljährige Studierende ohne sozialversicherungspflichtige Erwerbstätigkeit und ohne Arbeitslosengeld oder
      Notstandshilfe (§ 3 Abs 4 lit f, Tatsache). -/
  studierendOhneErwerb : Bool
  /-- In Strafhaft nach einer unbedingten Freiheitsstrafe von mindestens sechs Monaten (§ 3 Abs 4 lit d, für die Dauer der Haft). -/
  strafhaft : Bool
  /-- Die Gleichstellung ist zwingend geboten und nach Anhörung der Fremdenbehörde festgestellt (§ 3 Abs 1 Satz 1 ‚unbeschadet‘ und Satz 2).
      Wertung (Sammelwertung für zwei Fragen, siehe Kopf), keine Voreinstellung: der Aufrufer entscheidet sie ausdrücklich. -/
  zwingendGeboten : Wertung

/-- § 3 Abs 4 lit a bis f: die Ausschlüsse, die feststehen, sobald die Tatsachen gegeben sind. -/
def ausgeschlossen (p : Person) : Bool :=
  !p.tatsaechlichInTirol || p.grundversorgung || p.ausreisepflichtig || p.strafhaft
    || p.tourist || p.studierendOhneErwerb

/-- § 3 Abs 1 Satz 1 („seit mindestens fünf Jahren dauerhaft“), Lesart: 60 volle Monate. -/
def fuenfJahre (p : Person) : Bool :=
  p.dauerhaftNiedergelassen && decide (60 ≤ p.monateAufenthalt)

/-- § 3 Abs 1 bis 4: der Anspruch auf Mindestsicherung, soweit er am persönlichen Kreis hängt (`ja` heißt: Personenkreis und Ausschlüsse
    stehen der Hilfe nicht entgegen; die Notlage nach § 2 Abs 1 ist nicht geprüft, siehe „Nicht modelliert“). Feststehende Ausschlüsse und fehlender Wohnsitz ergeben `nein` vor jeder Wertung
    (feststehend schlägt offen); nur die Gleichstellung nach Satz 2 kann `offen` bleiben. -/
def anspruch (p : Person) : Wertung :=
  if ausgeschlossen p || !p.wohnsitzOderAufenthaltTirol then nein
  else match p.status with
    | .staatsbuerger => ja
    | .asylberechtigt => ja
    | .fremd => if fuenfJahre p then ja else p.zwingendGeboten

/-- Muster: eine dauerhaft niedergelassene Fremde in Tirol mit `m` Monaten Aufenthalt, ohne Ausschluss, Gleichstellung nicht entschieden. -/
def musterFremd (m : Nat) : Person :=
  { status := .fremd, monateAufenthalt := m, dauerhaftNiedergelassen := true, wohnsitzOderAufenthaltTirol := true,
    tatsaechlichInTirol := true, grundversorgung := false, ausreisepflichtig := false, strafhaft := false,
    tourist := false, studierendOhneErwerb := false, zwingendGeboten := offen }

/-- Muster: österreichische Staatsbürgerin in Tirol, ohne Ausschluss. -/
def musterStaatsbuerger : Person :=
  { musterFremd 0 with status := .staatsbuerger }

/-- Bei Anspruchsvoraussetzungen, die nicht feststehen: `fuenfJahre` ist monoton in der Aufenthaltsdauer. -/
theorem fuenfJahre_mono (p : Person) (h : fuenfJahre p = true) :
    fuenfJahre { p with monateAufenthalt := p.monateAufenthalt + 1 } = true := by
  unfold fuenfJahre at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, Nat.le_succ_of_le h.2⟩

/-- Grenze der Fünfjahresfrist: Mit 59 Monaten und nicht entschiedener Gleichstellung ist der Anspruch `offen`, mit verneinter `nein`, mit 60
    Monaten `ja` (auch bei verneinter Gleichstellung). -/
theorem fremd_nach_60_monaten :
    anspruch (musterFremd 59) = offen ∧ anspruch { musterFremd 59 with zwingendGeboten := nein } = nein ∧
    anspruch { musterFremd 60 with zwingendGeboten := nein } = ja ∧ anspruch (musterFremd 60) = ja := by
  decide

/-- Staatsbürger und Asylberechtigte brauchen keine Wartefrist. -/
theorem staatsbuerger_ohne_wartefrist :
    anspruch musterStaatsbuerger = ja ∧
    anspruch { musterStaatsbuerger with status := .asylberechtigt } = ja := by
  decide

/-- Feststehender Ausschluss (Strafhaft) schlägt die offene Gleichstellung. -/
theorem strafhaft_schlaegt_offen :
    anspruch { musterFremd 12 with strafhaft := true, zwingendGeboten := offen } = nein := by
  decide

/-- Vor Ablauf der Frist entscheidet allein die Wertung über die Gleichstellung (Satz 2); mit fünf Jahren braucht es sie nicht. -/
theorem gleichstellung_nur_vor_frist :
    anspruch { musterFremd 12 with zwingendGeboten := offen } = offen ∧
    anspruch { musterFremd 12 with zwingendGeboten := ja } = ja ∧
    anspruch { musterFremd 12 with zwingendGeboten := nein } = nein ∧
    anspruch { musterFremd 60 with zwingendGeboten := nein } = ja := by
  decide

/-- Kein Hauptwohnsitz und kein Aufenthalt in Tirol: kein Anspruch, auch für Staatsbürger (§ 3 Abs 2). -/
theorem ohne_tirol_kein_anspruch :
    anspruch { musterStaatsbuerger with wohnsitzOderAufenthaltTirol := false } = nein := by
  decide

/-- Die Wertung `zwingendGeboten` fasst zwei Fragen zusammen (Rechtsfrage und Verfahren): Ob die Gleichstellung ‚geboten, aber nicht
    festgestellt‘ als `.nein` oder `.offen` einzugeben ist, entscheidet der Aufrufer; das Modell unterscheidet es nicht. Beide Eingaben
    führen vor Fristablauf zu verschiedenen Antworten (`nein` gegen `offen`), nach Fristablauf zu keiner. -/
theorem zwingend_geboten_sammelwertung :
    anspruch { musterFremd 12 with zwingendGeboten := nein } ≠ anspruch { musterFremd 12 with zwingendGeboten := offen } ∧
    anspruch { musterFremd 60 with zwingendGeboten := nein } = anspruch { musterFremd 60 with zwingendGeboten := offen } := by
  decide

/-- Jeder Ausschluss des Abs 4 (lit a, b, c, d, e, f) wirkt einzeln: Eine Staatsbürgerin, bei der genau er vorliegt, hat keinen Anspruch;
    ohne ihn hat sie ihn. -/
theorem ausschluss_je_grund :
    anspruch { musterStaatsbuerger with tatsaechlichInTirol := false } = nein ∧
    anspruch { musterStaatsbuerger with grundversorgung := true } = nein ∧
    anspruch { musterStaatsbuerger with ausreisepflichtig := true } = nein ∧
    anspruch { musterStaatsbuerger with strafhaft := true } = nein ∧
    anspruch { musterStaatsbuerger with tourist := true } = nein ∧
    anspruch { musterStaatsbuerger with studierendOhneErwerb := true } = nein ∧
    anspruch musterStaatsbuerger = ja := by
  decide

/-- Monotonie nur für das Muster `musterFremd m` (nicht für jede `Person`): ab 60 Monaten Anspruch, bei jeder längeren Dauer. -/
theorem anspruch_fremd_bleibt_nach_frist (m : Nat) (h : 60 ≤ m) :
    anspruch (musterFremd m) = ja := by
  unfold anspruch musterFremd fuenfJahre ausgeschlossen
  simp only [decide_eq_true_eq, Bool.and_eq_true] at *
  simp [h]

end AustrianLawLean.TMSG.Anspruch
