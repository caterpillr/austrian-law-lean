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
Tageszählung). Die Ausschlüsse des § 3 Abs 4 lit a bis d sind Tatsachen und stehen fest, sobald die Eingabe sie
angibt. Die Gleichstellung nach § 3 Abs 1 Satz 2 ist eine Wertung (`zwingendGeboten`), die der Aufrufer entscheidet.

## Rechtsprechung

Abgefragt: `ris.py judikatur --suchworte "Mindestsicherung Fünfjahresfrist" --gericht Lvwg` (44 Treffer, die ersten
zehn gelesen; ein Entscheid des LVwG Tirol vom 6. November 2026 betrifft § 3 MSG Tir, LVwG-2025/21/3070-118,
ECLI:AT:LVWGTI:2026:LVwG.2025.21.3070.118). Die Entscheidung wendet den Wortlaut an und stellt keinen Rechtssatz
auf, der über ihn hinausgeht; sie ist hier nur als Quelle genannt. Beim Gerichtshof (VwGH) gab es zu `MSG Tir §3`
keinen Treffer. Ein Rechtssatz, der über den Wortlaut hinausgeht, ist nicht zitiert.

## Befunde

* **Die Fünfjahresregel trennt Staatsbürger und Asylberechtigte von allen anderen (`fremd_erst_nach_60_monaten`):**
  Eine dauerhaft niedergelassene Fremde ohne Gleichstellung nach Satz 2 hat mit 59 Monaten Aufenthalt keinen Anspruch, mit
  60 Monaten schon (Lesart der Frist, siehe oben).
* **Feststehende Ausschlüsse gehen vor der offenen Gleichstellung (`strafhaft_schlaegt_offen`):** Wer in Strafhaft ist,
  hat keinen Anspruch, auch wenn die Gleichstellung nach Satz 2 offen ist (Wortlaut: „jedenfalls“ in Abs 4).
* **Gleichstellung vor Ablauf der Frist ist nur eine Wertung (`gleichstellung_nur_vor_frist`):** Ohne Feststellung nach
  Anhörung der Fremdenbehörde bleibt der Anspruch offen; mit der Frist nach 60 Monaten entfällt die Wertung.

## Nicht modelliert

* Die Notlage (§ 2 Abs 1) und die Bereitschaft, sich um die Abwendung zu bemühen (§ 1 Abs 2): Tatsachenfragen ohne Modell.
* Die Ausnahmeregelung für Grundleistungen nach dem Grundversorgungsgesetz (§ 3 Abs 4 lit b) wird als Tatsache übergeben, nicht
  aus dem Grundversorgungsgesetz hergeleitet.
* Die Leistung nach § 3 Abs 3 (Grundleistungen auf Grundlage des Privatrechts für rechtmäßig Aufhältige ohne Anspruch,
  zur Vermeidung besonderer Härten): Sie ist kein Anspruch und hier nicht modelliert; `anspruch` gibt dafür `nein` aus.
* Subsidiär Schutzberechtigte: Der Wortlaut nennt sie nicht ausdrücklich. Sie fallen unter „Fremde“ und brauchen die Fünfjahresfrist,
  außer das Grundversorgungsgesetz ist auf sie anzuwenden (§ 3 Abs 4 lit b). Ein anderes Land (Kärnten) schließt sie ausdrücklich aus.
* Die Wartefrist im Einzelnen (genaue Tage, Unterbrechungen, Zählung bei Wechsel des Bundeslandes).
* Die Leistungsarten und ihre Höhe (§§ 4 bis 14), siehe `TMSG/Leistungen.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TMSG.Anspruch

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Gruppen, die § 3 Abs 1 unterscheidet. -/
inductive Status where
  /-- Österreichische Staatsbürger: Anspruch ohne Wartefrist (§ 3 Abs 1 Satz 1). -/
  | staatsbuerger
  /-- Asylberechtigte: Anspruch ohne Wartefrist (§ 3 Abs 1 Satz 1). -/
  | asylberechtigt
  /-- Aufenthaltsberechtigte Unionsbürger, EWR- und Schweizer Staatsangehörige, Drittstaatsangehörige: vor Ablauf der Frist nur
      nach Wertung (§ 3 Abs 1 Satz 2). -/
  | gleichstellbar
  /-- Sonstige Fremde: Anspruch nur nach fünf Jahren dauerhafter Niederlassung (§ 3 Abs 1 Satz 1). -/
  | fremd
  deriving DecidableEq, Repr

/-- Eine Person mit den Tatsachen, auf die § 3 es ankommen lässt. Jedes Feld ist Pflicht (keine stille Voreinstellung). -/
structure Person where
  /-- Gruppe nach § 3 Abs 1. -/
  status : Status
  /-- Dauer des dauerhaften, tatsächlichen und rechtmäßigen Aufenthalts im Bundesgebiet in Monaten (§ 3 Abs 1 Satz 1). -/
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
  /-- Die Gleichstellung ist zwingend geboten und nach Anhörung der Fremdenbehörde festgestellt (§ 3 Abs 1 Satz 2). Wertung, keine
      Voreinstellung: der Aufrufer entscheidet sie ausdrücklich. -/
  zwingendGeboten : Wertung

/-- § 3 Abs 4 lit a bis d: die Ausschlüsse, die feststehen, sobald die Tatsachen gegeben sind. -/
def ausgeschlossen (p : Person) : Bool :=
  !p.tatsaechlichInTirol || p.grundversorgung || p.ausreisepflichtig || p.strafhaft
    || p.tourist || p.studierendOhneErwerb

/-- § 3 Abs 1 Satz 1 („seit mindestens fünf Jahren dauerhaft“), Lesart: 60 volle Monate. -/
def fuenfJahre (p : Person) : Bool :=
  p.dauerhaftNiedergelassen && decide (60 ≤ p.monateAufenthalt)

/-- § 3 Abs 1 bis 4: der Anspruch auf Mindestsicherung. Feststehende Ausschlüsse und fehlender Wohnsitz ergeben `nein` vor jeder Wertung
    (feststehend schlägt offen); nur die Gleichstellung nach Satz 2 kann `offen` bleiben. -/
def anspruch (p : Person) : Wertung :=
  if ausgeschlossen p || !p.wohnsitzOderAufenthaltTirol then nein
  else match p.status with
    | .staatsbuerger => ja
    | .asylberechtigt => ja
    | .fremd => if fuenfJahre p then ja else nein
    | .gleichstellbar => if fuenfJahre p then ja else p.zwingendGeboten

/-- Muster: eine dauerhaft niedergelassene Drittstaatsangehörige in Tirol mit `m` Monaten Aufenthalt, ohne Ausschluss. Die
    Gleichstellung ist offen, weil nur der Fall „fremd“ hier gebraucht wird. -/
def musterFremd (m : Nat) : Person :=
  { status := .fremd, monateAufenthalt := m, dauerhaftNiedergelassen := true, wohnsitzOderAufenthaltTirol := true,
    tatsaechlichInTirol := true, grundversorgung := false, ausreisepflichtig := false, strafhaft := false,
    tourist := false, studierendOhneErwerb := false, zwingendGeboten := offen }

/-- Muster: Gleichstellbare Person mit `m` Monaten Aufenthalt, sonst wie `musterFremd`. -/
def musterGleichstellbar (m : Nat) : Person :=
  { musterFremd m with status := .gleichstellbar }

/-- Muster: österreichische Staatsbürgerin in Tirol, ohne Ausschluss. -/
def musterStaatsbuerger : Person :=
  { musterFremd 0 with status := .staatsbuerger }

/-- Bei Anspruchsvoraussetzungen, die nicht feststehen: `fuenfJahre` ist monoton in der Aufenthaltsdauer. -/
theorem fuenfJahre_mono (p : Person) (h : fuenfJahre p = true) :
    fuenfJahre { p with monateAufenthalt := p.monateAufenthalt + 1 } = true := by
  unfold fuenfJahre at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  exact ⟨h.1, Nat.le_succ_of_le h.2⟩

/-- Grenze der Fünfjahresfrist: 59 Monate reichen nicht, 60 Monate reichen. -/
theorem fremd_erst_nach_60_monaten :
    anspruch (musterFremd 59) = nein ∧ anspruch (musterFremd 60) = ja := by
  decide

/-- Staatsbürger und Asylberechtigte brauchen keine Wartefrist. -/
theorem staatsbuerger_ohne_wartefrist :
    anspruch musterStaatsbuerger = ja ∧
    anspruch { musterStaatsbuerger with status := .asylberechtigt } = ja := by
  decide

/-- Feststehender Ausschluss (Strafhaft) schlägt die offene Gleichstellung. -/
theorem strafhaft_schlaegt_offen :
    anspruch { musterGleichstellbar 12 with strafhaft := true, zwingendGeboten := offen } = nein := by
  decide

/-- Vor Ablauf der Frist entscheidet allein die Wertung über die Gleichstellung (Satz 2); mit fünf Jahren braucht es sie nicht. -/
theorem gleichstellung_nur_vor_frist :
    anspruch { musterGleichstellbar 12 with zwingendGeboten := offen } = offen ∧
    anspruch { musterGleichstellbar 12 with zwingendGeboten := ja } = ja ∧
    anspruch { musterGleichstellbar 12 with zwingendGeboten := nein } = nein ∧
    anspruch { musterGleichstellbar 60 with zwingendGeboten := nein } = ja := by
  decide

/-- Kein Hauptwohnsitz und kein Aufenthalt in Tirol: kein Anspruch, auch für Staatsbürger (§ 3 Abs 2). -/
theorem ohne_tirol_kein_anspruch :
    anspruch { musterStaatsbuerger with wohnsitzOderAufenthaltTirol := false } = nein := by
  decide

/-- Monotonie: wer nach 60 Monaten Anspruch hat, behält ihn bei jeder längeren Aufenthaltsdauer (über die Fünfjahresfrist). -/
theorem anspruch_fremd_bleibt_nach_frist (m : Nat) (h : 60 ≤ m) :
    anspruch (musterFremd m) = ja := by
  unfold anspruch musterFremd fuenfJahre ausgeschlossen
  simp only [decide_eq_true_eq, Bool.and_eq_true] at *
  simp [h]

end AustrianLawLean.TMSG.Anspruch
