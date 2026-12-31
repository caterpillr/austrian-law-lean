import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Kuendigungstermin

/-!
# Tiroler Landesverwaltungsgerichtsgesetz: Altersgrenze der Landesverwaltungsrichter (§ 31) und Ende des Amtes (§ 6 Abs 2 lit b)

Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

Fassung: RIS, Gesetzesnummer 20000531, geltende Fassung am 30. Dezember 2026. § 31 steht in LTI40049072, seit
25. März 2023. Die frühere Fassung (LTI40034525, 1. Jänner 2014 bis 24. März 2023) ließ die Richter erst mit dem
Ablauf des Jahres in den Ruhestand treten, in dem sie das 65. Lebensjahr vollendet hatten; wer im Jänner oder Februar 1958
geboren ist, war danach bis zur Änderung noch im Amt. Diese Fassung ist nicht modelliert: Das Modell gibt für alle
Monatsenden vor dem 25. März 2023 `none`. Welches Ende für diese schon verstrichenen Monate seit der Änderung gilt, sagt
die Novelle nicht.
§ 6 steht in LTI40043105, seit 1. Jänner 2020; die frühere
Fassung (für 2014 bis 2019) ist nicht gelesen. Der Ende-Tatbestand des § 6 Abs 2 lit b
ist nur im Wortlaut der heutigen Fassung gelesen.

## Quellen

Art 134 Abs 7 B-VG (Wortlaut nach VfGH G 396/2018, ECLI:AT:VFGH:2019:G396.2018, und G 29/2018 ua, ECLI:AT:VFGH:2018:G29.2018): »… dass die Altersgrenze, mit deren Erreichung die Mitglieder der Verwaltungsgerichte der Länder in den dauernden Ruhestand treten oder ihr Dienstverhältnis endet, durch Landesgesetz bestimmt wird.« Die Altersgrenze steht also im Landesgesetz; die Verfassung nennt sie nicht.

§ 31: „Landesverwaltungsrichter treten mit dem Ablauf des Monats, in dem sie ihr 65. Lebensjahr vollenden, in den Ruhestand.“
Art II Abs 2 LGBl. Nr. 22/2023 (Übergang, LGBLA_TI_20230324_22, Volltext gelesen am 30. Dezember 2026): ‚Landesverwaltungsrichter, denen vor dem Inkrafttreten dieses Gesetzes eine Altersteilzeit gewährt wurde, treten mit dem in der Erklärung nach § 3f Abs. 2 des Landesbeamtengesetzes 1998 genannten Zeitpunkt in den Ruhestand.‘
§ 6 Abs 2 lit b: „mit der Versetzung oder dem Übertritt in den Ruhestand,“
§ 32 Abs 1 (nur zur Kenntnis): Eine Versetzung wegen Dienstunfähigkeit ist nur nach der Enthebung nach § 6 Abs 3 lit d zulässig.

## Lesarten

* **Vollendung des 65. Lebensjahres (Lesart).** Die Regel knüpft an den Monat an, in dem das 65. Lebensjahr vollendet
  wird. Dafür gibt es zwei Lesarten (`Grundlagen/Vollendung`): am Geburtstag (VwGH 84/03/0354) oder mit Ablauf des Tages vor
  dem Geburtstag (VwGH 95/08/0240). Das Modell gibt nur dann ein Datum, wenn beide Lesarten denselben Monat nennen.
* **Ende am Monatsende.** Das Amt endet mit Ablauf des Monats, also mit dem letzten Tag dieses Monats (§ 6 Abs 2 lit b).

## Befunde

* **Geburt am 1. eines Monats.** Wer am 1. März 1958 geboren ist, vollendet das 65. Lebensjahr am 1. März 2023 (Lesart am
  Geburtstag: Ende 31. März 2023) oder am 28. Februar 2023 (Lesart Vortag: Monatsende vor der heutigen Fassung, dafür ist
  nichts geregelt). Das Modell gibt dafür kein Datum. Jede Geburt am Ersten eines Monats hat dieselben zwei Lesarten.

## Modell

`ruhestandMonatsende` gibt das Monatsende der Vollendung an (oder `none`, wenn die Lesarten nicht übereinstimmen);
`ruhestandTirol` wendet die Fassung ab 25. März 2023 und die Übergangsregel für die Altersteilzeit an. Beispiele und Sätze unten.

## Nicht modelliert

* § 32 (Versetzung wegen Dienstunfähigkeit, Wiederaufnahme in den Dienststand nach § 18e Landesbeamtengesetz 1998): Verfahren.
* § 6 Abs 2 lit a und c, Abs 3 bis 6 (Auflösung des Dienstverhältnisses, Enthebung, Unvereinbarkeit): keine Altersregel.
* Das Besoldungsrecht (§ 27 Zulagen, § 28 Beförderung), auf das die Ruhestandsregel nicht wirkt.
* Die Fassung vor dem 25. März 2023 (Ruhestand mit Ablauf des Jahres).
* Art II Abs 2 Satz 2 LGBl. Nr. 22/2023 (dienstrechtliche Einordnung als Übertritt nach § 13 BDG 1979).

## Rechtsprechung

RIS-Suche am 30. Dezember 2026: Vfgh und Vwgh ohne Entscheidung zu dieser Regel (Treffer betreffen andere Gesetze, zum Beispiel Wien, G 29/2018); keine Entscheidung zur Altersgrenze gelesen.

## Stand der Suche

Keine Entscheidung zur Altersgrenze gelesen.

## Stellen

@key 20000531/p31/t1

-/
-- Modultabelle: § 31, § 6 Abs 2 lit b Tiroler LVwGG | `ruhestandTirol`, `tir_ende_monatsletzter`

namespace AustrianLawLean.TirLVwG.Ruhestand

open AustrianLawLean.Grundlagen

/-- Die Fassung, die das Modell kennt: ab 25. März 2023 (LTI40049072). -/
def fassungBeginn : Datum := ⟨2023, 3, 25⟩

/-- § 31: Ende des Monats, in dem das 65. Lebensjahr vollendet wird. Beide Lesarten (`Vollendung.Lesart`) müssen
denselben Monat ergeben, sonst `none`. -/
def ruhestandMonatsende (geb : Datum) : Option Datum :=
  Vollendung.eindeutig (fun l => Kuendigungstermin.monatsende (Vollendung.tag l geb 65))

/-- § 31 in der Fassung ab 25. März 2023 mit Art II Abs 2 LGBl. Nr. 22/2023. `altersteilzeit` ist der in der Erklärung
nach § 3f Abs 2 Landesbeamtengesetz 1998 genannte Zeitpunkt, wenn die Altersteilzeit vor dem 25. März 2023 gewährt wurde,
sonst `none`; er geht der Altersgrenze vor. Ein Monatsende vor dem 25. März 2023 gilt nach einer Fassung, die das Modell
nicht rechnet: `none`. -/
def ruhestandTirol (geb : Datum) (altersteilzeit : Option Datum) : Option Datum :=
  match altersteilzeit with
  | some t => some t
  | none =>
    match ruhestandMonatsende geb with
    | some e => if Datum.lt e fassungBeginn then none else some e
    | none => none

/-- Das Ende für einen Stichtag `stichtag`: vor dem Beginn der Fassung (25. März 2023) `none`, sonst `ruhestandTirol`. -/
def ruhestandTirolAm (stichtag geb : Datum) (altersteilzeit : Option Datum) : Option Datum :=
  if Datum.lt stichtag fassungBeginn then none else ruhestandTirol geb altersteilzeit

/-! ## Sätze -/

/-- Das Ende liegt immer am letzten Tag des Monats (wo das Modell ein Ende nennt). -/
theorem tir_ende_monatsletzter (geb e : Datum) (h : ruhestandMonatsende geb = some e) :
    e.tag = Datum.tageImMonat e.jahr e.monat := by
  unfold ruhestandMonatsende Vollendung.eindeutig at h
  split at h
  · rw [← Option.some.inj h]
    rfl
  · cases h

/-- Wer am 15. März 1958 geboren ist, geht mit Ablauf des 31. März 2023 in den Ruhestand. -/
example : ruhestandTirol ⟨1958, 3, 15⟩ none = some ⟨2023, 3, 31⟩ := by decide

/-- Wer am 1. März 1958 geboren ist, hat kein eindeutiges Ende: die Lesarten nennen den März und den Februar 2023. -/
example : ruhestandTirol ⟨1958, 3, 1⟩ none = none := by decide

/-- Wer am 15. Juni 1950 geboren ist, endet 2015, also vor der Fassung ab 25. März 2023: `none`. -/
example : ruhestandTirol ⟨1950, 6, 15⟩ none = none := by decide

/-- Art II Abs 2: bei Altersteilzeit aus der Zeit vor der Änderung zählt der erklärte Zeitpunkt, nicht das Monatsende. -/
theorem tir_altersteilzeit_geht_vor (geb t : Datum) : ruhestandTirol geb (some t) = some t := rfl

/-- Der Ende-Monat ist der Geburtsmonat; die Vollendung liegt 65 Jahre später im gleichen Monat. -/
example : ruhestandMonatsende ⟨1958, 11, 20⟩ = some ⟨2023, 11, 30⟩ := by decide

end AustrianLawLean.TirLVwG.Ruhestand
