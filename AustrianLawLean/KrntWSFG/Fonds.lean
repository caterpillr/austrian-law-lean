import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Wildschadensfondsgesetz: Unterstützung aus dem Kärntner Wildschadensfonds

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000327, geltende Fassung am 31. Dezember 2026. Die Abschnitte § 1 und § 4 in
der Fassung seit 18. März 2025 (`LKT40020223` für § 1, `LKT40020225` für § 4; frühere Fassung `LKT40012363` und `LKT40012366`,
1. Jänner 2019 bis 17. März 2025, nicht gelesen). § 8 (`LKT40012370`), § 13 (`LKT40012375`) und § 19 (`LKT40012381`) in der
Fassung seit 1. Jänner 2019.

Zitate (wörtlich, gekürzt):
* **§ 1:** „Ziel dieses Gesetzes ist es, im Land Kärnten zur Abdeckung von Schäden, die durch Bär, Luchs, Wolf, Biber oder
  Fischotter insbesondere in der Landwirtschaft, Forstwirtschaft, Almwirtschaft oder Fischereiwirtschaft verursacht wurden,
  Unterstützungsleistungen zu erbringen.“
* **§ 4 Abs 2 Einleitung:** „Unterstützungsleistungen dürfen nur erbracht werden, wenn die in den Richtlinien (§ 5) festgesetzten
  Kriterien erfüllt sind und den nachstehenden Grundsätzen entsprochen wird:“
* **§ 4 Abs 2 Z 1:** „eine Unterstützungsleistung darf nur aufgrund eines schriftlichen, beim Fonds einzubringenden Antrages erbracht werden;“
* **§ 4 Abs 2 Z 2:** „die Antragstellung hat innerhalb eines in den Richtlinien festgelegten Zeitraumes, nachdem der Geschädigte von dem
  Schaden Kenntnis erlangt hat und innerhalb dessen eine taugliche Feststellung gemäß Z 3 möglich ist, zu erfolgen;“
* **§ 4 Abs 2 Z 4:** „die Finanzierung der Unterstützungsleistung muss aus den nach § 12 aufgebrachten Mitteln des Fonds gesichert sein;“
* **§ 4 Abs 2 Z 5:** „eine Unterstützungsleistung ist ausgeschlossen, wenn der Geschädigte den Schaden vorsätzlich oder grob fahrlässig
  herbeigeführt hat;“
* **§ 4 Abs 2 Z 6:** „jede Geld- oder Sachentschädigung, die bereits von dritter Seite geleistet wurde, ist vom ermittelten
  Schadensbetrag abzuziehen.“
* **§ 4 Abs 3:** „Abweichend von Abs. 1 und 2 dürfen die Richtlinien vorsehen, dass in besonders berücksichtigungswürdigen Fällen nach
  Maßgabe verfügbarer Mittel Unterstützungsleistungen auch für Wildschäden, die durch andere ganzjährig geschonte Wildarten als jene
  gemäß § 1 verursacht worden sind, erbracht werden.“
* **§ 4 Abs 4:** „Auf die Erbringung einer Unterstützungsleistung aus Fondsmitteln aufgrund dieses Gesetzes besteht kein Rechtsanspruch.“
* **§ 8 Abs 1 (Auszug):** „[…] hat der Vorsitzende das Kuratorium so rechtzeitig zu einer Sitzung einzuberufen, dass diese längstens
  binnen drei Wochen nach dem Einlangen des gestellten Verlangens beim Vorsitzenden stattfinden kann.“
* **§ 8 Abs 5:** „Das Kuratorium ist beschlussfähig, wenn der Vorsitzende oder sein Stellvertreter sowie mindestens zwei weitere
  stimmberechtigte Mitglieder anwesend sind. […] Stimmenthaltung gilt als Ablehnung. […] Bei Stimmengleichheit gibt die Stimme des
  Vorsitzenden den Ausschlag.“

Annahmen (Lesarten, im Modell ausdrücklich):
* **Fassungsstichtag (`fassungStichtag`):** Für einen Schaden vor dem 18. März 2025 ist das Ergebnis `offen`, weil § 1 und § 4
  in der früheren Fassung nicht gelesen sind.
* **Antragsfrist (§ 4 Abs 2 Z 2):** Die Frist steht in den Richtlinien, nicht im Gesetz. Ohne Richtlinien-Frist (`none`) ist die
  Antragstellung `offen`. Lesart: der Tag der Kenntnis zählt nicht mit; das Fristende ist der Tag `n` nach der Kenntnis
  (`Datum.plusTage`). Ob die Frist an einem Samstag, Sonntag oder Feiertag endet, sagt das Gesetz nicht; das Modell rechnet
  das nicht.
* **Schadensberechnung:** Der Schadensbetrag in Cent ist eine Eingabe. § 4 Abs 1 verweist auf die Grundsätze des § 75 Abs 1 bis 4
  des Kärntner Jagdgesetzes 2000 („sinngemäß anzuwenden“); diese Grundsätze sind hier nicht modelliert.
* **Überschuss der Drittleistungen:** Übersteigt die Drittleistung den Schaden, sagt das Gesetz nicht, ob der Überschuss
  auszugleichen ist. Das Modell gibt dann `offen` aus und keine Null.
* **Richtlinien-Ausmaß (§ 5 Abs 2 Z 5):** Die Obergrenze der Richtlinien ist nicht modelliert; `hoechstens` ist deshalb eine
  Höchstgrenze vor dem Richtlinien-Ausmaß.

## Geltungsbeginn

Das Gesetz gilt nach § 18 seit 1. Jänner 2019. Die Übergangsbestimmungen des § 19 (Bestellung des Kuratoriums, Richtlinien innerhalb
von drei Monaten, erster Voranschlag) sind erledigt und ohne Wirkung auf heutige Schäden. Die Fassung von § 1 und § 4 seit 18. März 2025
gilt für Schäden ab diesem Tag (`fassungStichtag`). Für einen früheren Schaden ist das Ergebnis `offen`; die frühere Fassung ist nicht gelesen.

Frühjahr 2020: Die Antragsfrist (§ 4 Abs 2 Z 2) ist eine Eingabe nach den Richtlinien, keine gesetzliche Frist. Die Hemmung nach dem
COVID-19-Gesetz für Fristen vor Behörden (2020-03-22 bis 2020-04-30) ist nicht eingebaut; für Schäden aus dieser Zeit liefert `unterstuetzung`
ohnehin `offen` (vor dem Stichtag 2025).

## Rechtsprechung

Keine Entscheidung zu diesem Gesetz im Rechtsinformationssystem gefunden (Suche nach dem Titel in Vwgh, Lvwg, Vfgh und Justiz; ohne Treffer).

## Spannungen

Keine.

## Befunde

* Die Richtlinien (§ 5) binden den Fonds und haben „keine Außenwirkung“ (§ 5 Abs 1). Eine Antragsfrist der Richtlinien ist deshalb
  kein Recht, das der Geschädigte allein aus dem Gesetz herleitet; das Modell nimmt sie als Eingabe (`fristgerecht`).
* Die Unterstützung ist kein Anspruch (§ 4 Abs 4). Das Modell kennt deshalb kein Ergebnis „Anspruch“, nur `hoechstens` als
  Höchstgrenze einer Leistung, die der Fonds erbringen darf.
* Ein Ausschluss, der aus den Tatsachen feststeht (Ursache außerhalb des § 1, Vorsatz oder grobe Fahrlässigkeit, nicht gestellter
  Antrag), geht vor einer offenen Wertung (`unterstuetzung`, Reihenfolge).

## Nicht modelliert

* § 1 und § 4 Abs 1: Die Schadensberechnung nach § 75 Abs 1 bis 4 K-JG (Verweis, nicht gelesen).
* § 4 Abs 3: Unterstützung für andere geschonte Wildarten nur bei Richtlinien; das Modell gibt dafür `offen`.
* § 4 Abs 5 (Rückerstattung bei unvollständigen Angaben) und § 5 Abs 2 Z 6 (Zustimmung zu Maßnahmen): nicht als Rechenregel.
* § 5 (Richtlinien), § 7 (Zusammensetzung des Kuratoriums, Ersatzmitglieder, Funktionsperiode), § 9, § 10, § 11, § 12 (Mittel),
  § 13 Abs 1 bis 3 und 6 (Gebarung und Berichte), § 14, § 15 (Aufsicht) und § 16 (Mitteilungspflichten): Organisation ohne eigene
  Rechtsfolge für den Geschädigten.
* § 13 Abs 4 (Voranschlag bis 30. Juni, Rechnungsabschluss bis 15. März): Fristen des Fonds gegenüber dem Land. Das Gesetz sagt nicht,
  ob sie an einem Samstag, Sonntag oder Feiertag enden.
* § 17 (entfallen), § 18 und § 19 (Übergangsbestimmungen 2019): erledigt, ohne Wirkung auf heutige Schäden.
-/

namespace AustrianLawLean.KrntWSFG

open AustrianLawLean.Grundlagen

/-- Ursache des Schadens. `wildartNachParagraf1`: Bär, Luchs, Wolf, Biber oder Fischotter (§ 1). `andereGeschonteArt`: eine
    andere ganzjährig geschonte Art, nur wenn die Richtlinien es vorsehen (§ 4 Abs 3). `sonstige`: alle übrigen Ursachen. -/
inductive Ursache where
  | wildartNachParagraf1
  | andereGeschonteArt
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis der Unterstützung nach diesem Gesetz. -/
inductive Ergebnis where
  /-- Ein Ausschlussgrund steht fest: keine Ursache nach § 1, Antrag nicht schriftlich oder nicht fristgerecht, Vorsatz oder grobe
      Fahrlässigkeit, Kriterien der Richtlinien nicht erfüllt oder Finanzierung nicht gesichert. -/
  | keineUnterstuetzung
  /-- Nicht entschieden: eine Wertung ist offen, die Richtlinien fehlen oder die Fassung ist nicht geprüft. -/
  | offen
  /-- Höchstens dieser Betrag in Cent: Schaden minus Drittleistungen. Das Richtlinien-Ausmaß ist nicht berücksichtigt. -/
  | hoechstens (cent : Nat)
  deriving DecidableEq, Repr

/-- Eingaben eines Schadensfalles. Tatsachen sind Pflichtfelder; Wertungen haben keine Voreinstellung. -/
structure Fall where
  /-- Ursache des Schadens (Tatsache). -/
  ursache : Ursache
  /-- Tag der Schadensfeststellung (Tatsache). Maßgeblich für die Fassung seit 18. März 2025. -/
  schadensTag : Datum
  /-- Der Antrag ist schriftlich eingebracht (§ 4 Abs 2 Z 1). -/
  schriftlich : Wertung.Wertung
  /-- Der Antrag ist innerhalb der Frist der Richtlinien gestellt (§ 4 Abs 2 Z 2, siehe `fristgerecht`). -/
  fristgerecht : Wertung.Wertung
  /-- `ja`: der Geschädigte hat den Schaden vorsätzlich oder grob fahrlässig herbeigeführt (§ 4 Abs 2 Z 5, schließt aus). -/
  vorsatzOderGrobFahrlaessig : Wertung.Wertung
  /-- Die Kriterien der Richtlinien sind erfüllt (§ 4 Abs 2 Einleitung, § 5). -/
  richtlinienKriterien : Wertung.Wertung
  /-- Die Finanzierung ist aus den Fondsmitteln gesichert (§ 4 Abs 2 Z 4). -/
  finanzierungGesichert : Wertung.Wertung
  /-- Ermittelter Schadensbetrag in Cent (Eingabe; die Berechnung nach K-JG § 75 ist nicht modelliert). -/
  schadenCent : Nat
  /-- Drittleistungen in Cent, die vom Schaden abzuziehen sind (§ 4 Abs 2 Z 6). -/
  drittleistungCent : Nat

/-- Tag, ab dem die Fassung von § 1 und § 4 gilt, die hier gelesen ist (`LKT40020223`, `LKT40020225`). -/
def fassungStichtag : Datum := ⟨2025, 3, 18⟩

/-- Antragsfrist nach § 4 Abs 2 Z 2. Die Frist steht in den Richtlinien; `none`: nicht bekannt, also `offen`.
    Lesart: der Tag der Kenntnis zählt nicht mit, das Fristende ist der Tag `n` nach der Kenntnis. -/
def fristgerecht (kenntnis eingang : Datum) (richtlinienTage : Option Nat) : Wertung.Wertung :=
  match richtlinienTage with
  | none => .offen
  | some n => if Datum.le eingang (kenntnis.plusTage n) then .ja else .nein

/-- Unterstützung nach § 1, § 4 Abs 1 bis 4. Reihenfolge: zuerst der Stichtag der Fassung, dann die Ausschlüsse, die aus den
    Tatsachen feststehen (`nein`), dann die offenen Wertungen, zuletzt der Betrag. Schaden und Drittleistung: Drittleistung über dem
    Schaden ist `offen`, weil das Gesetz dazu nichts sagt. -/
def unterstuetzung (f : Fall) : Ergebnis :=
  if Datum.lt f.schadensTag fassungStichtag then .offen
  else if f.ursache = .sonstige then .keineUnterstuetzung
  else if f.schriftlich = .nein ∨ f.fristgerecht = .nein ∨ f.vorsatzOderGrobFahrlaessig = .ja
      ∨ f.richtlinienKriterien = .nein ∨ f.finanzierungGesichert = .nein then .keineUnterstuetzung
  else if f.ursache = .andereGeschonteArt ∨ f.schriftlich = .offen ∨ f.fristgerecht = .offen
      ∨ f.vorsatzOderGrobFahrlaessig = .offen ∨ f.richtlinienKriterien = .offen
      ∨ f.finanzierungGesichert = .offen then .offen
  else if f.drittleistungCent ≤ f.schadenCent then .hoechstens (f.schadenCent - f.drittleistungCent)
  else .offen

/-- Ausgewiesen (Ausschluss durch die Ursache): eine Ursache außerhalb des § 1 führt in der Fassung seit 2025 nie zu einer Leistung. -/
theorem wsfg_sonstige_keine (f : Fall) (h : Datum.lt f.schadensTag fassungStichtag = false) (hu : f.ursache = .sonstige) :
    unterstuetzung f = .keineUnterstuetzung := by
  simp [unterstuetzung, h, hu]

/-- Vorsatz oder grobe Fahrlässigkeit des Geschädigten schließt jede Unterstützung aus, sofern die Fassung gilt. Der Grund steht
    fest, deshalb gilt das auch dann, wenn alle anderen Wertungen offen sind. -/
theorem wsfg_vorsatz_schliesst_aus (f : Fall) (h : Datum.lt f.schadensTag fassungStichtag = false)
    (hv : f.vorsatzOderGrobFahrlaessig = .ja) : unterstuetzung f = .keineUnterstuetzung := by
  unfold unterstuetzung
  simp [h, hv]

/-- Ein Antrag, der nicht schriftlich gestellt ist, führt zu keiner Leistung (feststehend schlägt offen). -/
theorem wsfg_nicht_schriftlich_keine (f : Fall) (h : Datum.lt f.schadensTag fassungStichtag = false)
    (hs : f.ursache ≠ .sonstige) (hn : f.schriftlich = .nein) : unterstuetzung f = .keineUnterstuetzung := by
  unfold unterstuetzung
  simp [h, hs, hn]

/-- Beispielfall: ein Wolf hat Schafe gerissen (Schaden 1 000 Euro, Drittleistung 200 Euro), alle Wertungen sind erfüllt. -/
def beispielFall : Fall :=
  ⟨.wildartNachParagraf1, ⟨2026, 6, 1⟩, .ja, .ja, .nein, .ja, .ja, 100000, 20000⟩

example : unterstuetzung beispielFall = .hoechstens 80000 := by decide +kernel
example : unterstuetzung { beispielFall with richtlinienKriterien := .offen } = .offen := by decide +kernel
example : unterstuetzung { beispielFall with ursache := .sonstige } = .keineUnterstuetzung := by decide +kernel
example : unterstuetzung { beispielFall with vorsatzOderGrobFahrlaessig := .ja } = .keineUnterstuetzung := by decide +kernel
example : unterstuetzung { beispielFall with schadensTag := ⟨2025, 3, 17⟩ } = .offen := by decide +kernel
example : unterstuetzung { beispielFall with schadensTag := ⟨2025, 3, 18⟩ } = .hoechstens 80000 := by decide +kernel
example : unterstuetzung { beispielFall with drittleistungCent := 200000 } = .offen := by decide +kernel
example : unterstuetzung { beispielFall with drittleistungCent := 100000 } = .hoechstens 0 := by decide +kernel

example : fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ (some 7) = .ja := by decide +kernel
example : fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ (some 7) = .nein := by decide +kernel
example : fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ none = .offen := by decide +kernel

/-- Sitzung des Kuratoriums auf Verlangen: längstens drei Wochen (21 Tage) nach dem Einlangen des Verlangens (§ 8 Abs 1). -/
def sitzungSpaetestens (einlangen : Datum) : Datum := einlangen.plusTage 21

example : sitzungSpaetestens ⟨2026, 2, 10⟩ = ⟨2026, 3, 3⟩ := by decide +kernel

/-- Ergebnis eines Beschlusses des Kuratoriums (§ 8 Abs 5). -/
inductive Beschluss where
  | nichtBeschlussfaehig
  | ja
  | nein
  deriving DecidableEq, Repr

/-- § 8 Abs 5: beschlussfähig, wenn der Vorsitz oder sein Stellvertreter und mindestens zwei weitere stimmberechtigte Mitglieder
    anwesend sind. Mehrheit der abgegebenen Stimmen; die Enthaltung ist in `nein` enthalten (als Ablehnung). Bei Gleichheit
    entscheidet die Stimme des Vorsitzenden (`vorsitzJa`). -/
def beschluss (vorsitzAnwesend : Bool) (weitereAnwesend : Nat) (ja nein : Nat) (vorsitzJa : Bool) : Beschluss :=
  if vorsitzAnwesend && 2 ≤ weitereAnwesend then
    if nein < ja then .ja
    else if ja < nein then .nein
    else if vorsitzJa then .ja else .nein
  else .nichtBeschlussfaehig

/-- Ohne den Vorsitz oder seinen Stellvertreter gibt es keinen Beschluss, wie viele Mitglieder auch stimmen. -/
theorem wsfg_beschluss_ohne_vorsitz (w j n : Nat) (v : Bool) : beschluss false w j n v = .nichtBeschlussfaehig := by
  simp [beschluss]

example : beschluss true 2 3 2 true = .ja := by decide +kernel
example : beschluss true 2 2 2 true = .ja := by decide +kernel
example : beschluss true 2 2 2 false = .nein := by decide +kernel
example : beschluss true 1 5 0 true = .nichtBeschlussfaehig := by decide +kernel

end AustrianLawLean.KrntWSFG
