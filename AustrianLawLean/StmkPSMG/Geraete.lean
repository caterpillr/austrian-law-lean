import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Pflanzenschutzmittelgesetz 2012: Überprüfung der Pflanzenschutzgeräte (§ 5 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Pflanzenschutzmittelgesetz 2012 (Gesetzesnummer `20000061`), § 5 in der
Fassung `LST40018059` (LGBl. Nr. 154/2014, seit 31. Dezember 2014).

Zitate (wörtlich):
* **§ 5 Abs 1:** „Pflanzenschutzgeräte, die zum Zeitpunkt des Inkrafttretens dieses Gesetzes in Gebrauch stehen, sind bis zum
  26. November 2016 mindestens einmal von einer von der Landesregierung anerkannten Werkstätte zu überprüfen. Neue Geräte müssen
  innerhalb eines Zeitraums von fünf Jahren nach dem Kauf mindestens einmal überprüft werden. Der Abstand zwischen den Überprüfungen
  darf bis 2020 fünf Jahre und danach drei Jahre nicht überschreiten.“
* **§ 5 Abs 2 (letzter Satz):** „In dieser Verordnung ist auch festzulegen, welche Pflanzenschutzgeräte unter Beachtung von Artikel 8
  der Richtlinie 2009/128/EG von der Prüfverpflichtung oder den zeitlichen Abständen zwischen den Prüfungen gemäß Abs. 1
  ausgenommen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gerechnet wird für Tage ab dem 31. Dezember 2014 (Fassung LGBl. Nr. 154/2014). Davor `offen`.

## Rechtsprechung

Abgefragt im RIS (Titel „Steiermärkisches Pflanzenschutzmittelgesetz“ bei Vwgh, Lvwg und Vfgh, 29. 12. 2026): keine Entscheidung
mit diesem Gesetz als Fundstelle.

## Lesarten

* **„bis 2020 fünf Jahre und danach drei Jahre“:** Das Gesetz sagt nicht, ob der frühere oder der spätere Prüfzeitpunkt zählt. Endet
  auch der Fünfjahresabstand spätestens 2019, gelten fünf Jahre. Liegt die vorige Überprüfung ab 2021, gelten drei Jahre.
  Dazwischen ist das Ergebnis `offen`: Sicher in Ordnung ist das Gerät bis drei Jahre nach der Prüfung, mindestens aber bis Ende
  2019 innerhalb der fünf Jahre; sicher überfällig erst nach fünf Jahren.
* **Letzter Tag:** der Jahrestag. Fällt er auf einen freien Tag, ist der nächste Werktag `offen`.
* **Neue Geräte:** nach dem 11. September 2012 neu gekauft. Für gebraucht erworbene und sonstige Geräte, die am 11. September 2012
  nicht in Gebrauch standen, nennt das Gesetz keine erste Frist: ohne Überprüfung `offen`.
* **Überprüfung vor dem 11. September 2012:** ob sie zählt, sagt das Gesetz nicht: `offen`.

* **Frühjahr 2020:** Der Prüfabstand ist eine Pflicht des materiellen Rechts, keine Verfahrens-, Antrags- oder Verjährungsfrist. Die
  COVID-19-Gesetze über die Fristenunterbrechung sind deshalb nicht angewendet.

## Befunde

* **Alte Geräte mussten bis 26. November 2016 einmal überprüft werden (`altgeraet_ab_2016`):** Ein nie überprüftes Altgerät ist zum
  Beispiel am 29. November 2016 überfällig.
* **Ab 2021 sind es drei Jahre (`abstand_nach_2020`):** Liegt die letzte Überprüfung ab 1. Jänner 2021 (und endet der
  Fünfjahresabstand damit nach 2019), ist die nächste spätestens drei Jahre danach fällig.

## Nicht modelliert

* **§ 5 Abs 2:** Verordnung der Landesregierung (Anforderungen, anerkannte Werkstätten, Ausnahmen). Ob ein Gerät ausgenommen ist, ist
  eine Eingabe.
* **§ 3 Abs 13:** Beschaffenheit und Wartung.
-/

-- Modultabelle: § 5 Abs 1 Stmk. PflSchMG 2012 (Überprüfung der Pflanzenschutzgeräte, Fristen) | `altgeraet_ab_2016`, `abstand_nach_2020`

namespace AustrianLawLean.StmkPSMG.Geraete

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen (Datum)

/-- Beginn der geltenden Fassung des § 5. -/
def geltungsbeginn : Datum := ⟨2014, 12, 31⟩

/-- Tag des Inkrafttretens des Gesetzes (§ 23 Abs 1). -/
def inkrafttreten : Datum := ⟨2012, 9, 11⟩

/-- Der letzte Tag für die erste Überprüfung alter Geräte (§ 5 Abs 1 Satz 1). -/
def altgeraetFrist : Datum := ⟨2016, 11, 26⟩

/-- Wie das Gerät zum Verwender kam (§ 5 Abs 1 Satz 1 und 2). -/
inductive Erwerb where
  /-- Stand am 11. September 2012 in Gebrauch. -/
  | inGebrauch2012
  /-- Als neues Gerät gekauft. -/
  | neuGekauft (tag : Datum)
  /-- Anders erworben, etwa gebraucht nach dem 11. September 2012. -/
  | sonst

/-- Ein Pflanzenschutzgerät. -/
structure Geraet where
  /-- Tatsache: wie es erworben wurde. -/
  erwerb : Erwerb
  /-- Tatsache: Tag der letzten Überprüfung durch eine anerkannte Werkstätte, `none` ohne Überprüfung. -/
  letzteUeberpruefung : Option Datum
  /-- Wertung: Eine Verordnung nach Abs 2 nimmt das Gerät von der Prüfverpflichtung aus. -/
  ausgenommen : Wertung
  /-- Wertung: Eine Verordnung nach Abs 2 nimmt das Gerät von den Abständen des Abs 1 aus (andere Abstände). -/
  andererAbstand : Wertung

/-- Die Frist für die erste Überprüfung: 26. November 2016 bei Altgeräten, fünf Jahre nach dem Kauf bei neuen, sonst `none` (das
    Gesetz nennt keine). -/
def Geraet.ersteFrist (g : Geraet) : Option Datum :=
  match g.erwerb with
  | .inGebrauch2012 => some altgeraetFrist
  | .neuGekauft k => if Datum.lt inkrafttreten k then some (k.plusJahre 5) else none
  | .sonst => none

/-- Die Frist bis zur nächsten Überprüfung nach der letzten `u`: `frueh` und `spaet`. Beide Enden fallen zusammen, wenn das Gesetz
    den Abstand bestimmt.

@key p5@LST40018059/abs1/satz3 -/
def naechsteFrist (u : Datum) : Datum × Datum :=
  if Datum.le (u.plusJahre 5) ⟨2019, 12, 31⟩ then (u.plusJahre 5, u.plusJahre 5)
  else if Datum.le ⟨2021, 1, 1⟩ u then (u.plusJahre 3, u.plusJahre 3)
  else (if Datum.lt (u.plusJahre 3) ⟨2019, 12, 31⟩ then ⟨2019, 12, 31⟩ else u.plusJahre 3, u.plusJahre 5)

/-- Ist am Tag `t` die Frist mit den Enden `e` noch offen? `ja` bis zum frühen Ende, `nein` nach dem späten (mit Werktagslesart),
    sonst `offen`. -/
def innerhalbFrist (e : Datum × Datum) (t : Datum) : Wertung :=
  if Fristende.rechtzeitigMitOderOhneVerschiebung e.1 t = .ja then .ja
  else if Fristende.rechtzeitigMitOderOhneVerschiebung e.2 t = .nein then .nein
  else .offen

/-- Die Antwort nach den Fristen des Abs 1, ohne Verordnung. Eine Überprüfung vor dem Inkrafttreten oder nach dem Stichtag ergibt
    `offen`. -/
def Geraet.nachFristen (g : Geraet) (t : Datum) : Wertung :=
  match g.letzteUeberpruefung with
  | none =>
    match g.ersteFrist with
    | none => .offen
    | some f => innerhalbFrist (f, f) t
  | some u =>
    if Datum.lt u inkrafttreten then .offen
    else if Datum.lt t u then .offen
    else innerhalbFrist (naechsteFrist u) t

/-- **Ob die Prüfpflicht am Tag `t` erfüllt ist** (§ 5 Abs 1 und 2): Ohne Überprüfung zählt die erste Frist, danach der Abstand ab
    der letzten. `ja` heißt: keine Überprüfung überfällig. Vor dem 31. Dezember 2014 `offen`; ausgenommene Geräte brauchen keine;
    gelten für das Gerät andere Abstände (oder ist das offen), ist die Antwort `offen`.

@key p5@LST40018059/abs1/satz1
@key p5@LST40018059/abs1/satz2
@key p5@LST40018059/abs2 -/
def Geraet.ordnungsgemaess (g : Geraet) (t : Datum) : Wertung :=
  if Datum.lt t geltungsbeginn then .offen
  else
    oder g.ausgenommen (if g.andererAbstand = .nein then g.nachFristen t else .offen)

/-- Liegt die letzte Überprüfung ab 2021, ist der Abstand drei Jahre. -/
theorem abstand_nach_2020 (u : Datum) (h : Datum.le ⟨2021, 1, 1⟩ u = true)
    (h5 : Datum.le (u.plusJahre 5) ⟨2019, 12, 31⟩ = false) : naechsteFrist u = (u.plusJahre 3, u.plusJahre 3) := by
  unfold naechsteFrist
  rw [h5, h]
  rfl

/-- Ein Altgerät ohne jede Überprüfung und ohne Ausnahme ist nach dem 28. November 2016 überfällig (26. November 2016 war ein
    Samstag: bis zum Montag, dem 28. November, offen). -/
theorem altgeraet_ab_2016 :
    (⟨.inGebrauch2012, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2016, 11, 26⟩ = .ja ∧
    (⟨.inGebrauch2012, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2016, 11, 28⟩ = .offen ∧
    (⟨.inGebrauch2012, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2016, 11, 29⟩ = .nein := by
  decide +kernel

/-- Vor dem Geltungsbeginn gibt das Modell keine Antwort. -/
theorem geraet_vor_geltungsbeginn (g : Geraet) (t : Datum) (h : Datum.lt t geltungsbeginn = true) :
    g.ordnungsgemaess t = .offen := by
  unfold Geraet.ordnungsgemaess
  rw [ite_eq_left h]

/-- Ein ausgenommenes Gerät ist ab dem Geltungsbeginn immer in Ordnung. -/
theorem ausgenommen_ja (g : Geraet) (t : Datum) (h : g.ausgenommen = .ja) (hg : Datum.lt t geltungsbeginn = false) :
    g.ordnungsgemaess t = .ja := by
  unfold Geraet.ordnungsgemaess
  rw [hg, h]
  rfl

/-- Neues Gerät, gekauft am 1. März 2023: bis 1. März 2028 erstmals zu überprüfen (ein Mittwoch). -/
example : (⟨.neuGekauft ⟨2023, 3, 1⟩, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2028, 3, 1⟩ = .ja ∧
    (⟨.neuGekauft ⟨2023, 3, 1⟩, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2028, 3, 2⟩ = .nein := by decide +kernel

/-- Gebraucht erworben oder neu vor dem Inkrafttreten gekauft, nie geprüft: offen. -/
example : (⟨.sonst, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2026, 12, 30⟩ = .offen ∧
    (⟨.neuGekauft ⟨2010, 6, 1⟩, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2016, 6, 1⟩ = .offen := by decide +kernel

/-- Überprüft am 30. Dezember 2023: drei Jahre später noch in Ordnung, am 31. Dezember 2026 nicht mehr; mit anderen Abständen nach
    Verordnung offen. -/
example : (⟨.inGebrauch2012, some ⟨2023, 12, 30⟩, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2026, 12, 30⟩ = .ja ∧
    (⟨.inGebrauch2012, some ⟨2023, 12, 30⟩, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2026, 12, 31⟩ = .nein ∧
    (⟨.inGebrauch2012, some ⟨2023, 12, 30⟩, .nein, .offen⟩ : Geraet).ordnungsgemaess ⟨2026, 12, 31⟩ = .offen := by
  decide +kernel

/-- Überprüft am 1. Juli 2016: bis Ende 2019 in Ordnung, nach fünf Jahren nicht mehr, dazwischen offen. -/
example : (⟨.inGebrauch2012, some ⟨2016, 7, 1⟩, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2019, 12, 1⟩ = .ja ∧
    (⟨.inGebrauch2012, some ⟨2016, 7, 1⟩, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2020, 6, 1⟩ = .offen ∧
    (⟨.inGebrauch2012, some ⟨2016, 7, 1⟩, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2021, 7, 5⟩ = .nein := by decide +kernel

/-- Überprüft am 1. März 2014: Der Fünfjahresabstand endet 2019, er gilt. -/
example : naechsteFrist ⟨2014, 3, 1⟩ = (⟨2019, 3, 1⟩, ⟨2019, 3, 1⟩) ∧
    naechsteFrist ⟨2022, 5, 5⟩ = (⟨2025, 5, 5⟩, ⟨2025, 5, 5⟩) := by decide

/-- Die allgemeinen Sätze an Daten: Überprüfung am 5. 5. 2022, Stichtag vor dem Geltungsbeginn, ausgenommenes Gerät. -/
example : naechsteFrist ⟨2022, 5, 5⟩ = (⟨2025, 5, 5⟩, ⟨2025, 5, 5⟩) :=
  abstand_nach_2020 ⟨2022, 5, 5⟩ (by decide) (by decide)

example : (⟨.sonst, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2014, 6, 1⟩ = .offen :=
  geraet_vor_geltungsbeginn _ _ (by decide)

example : (⟨.sonst, none, .ja, .nein⟩ : Geraet).ordnungsgemaess ⟨2026, 12, 30⟩ = .ja :=
  ausgenommen_ja _ _ rfl (by decide)

example : (⟨.inGebrauch2012, none, .nein, .nein⟩ : Geraet).ordnungsgemaess ⟨2016, 11, 29⟩ = .nein := altgeraet_ab_2016.2.2

end AustrianLawLean.StmkPSMG.Geraete
