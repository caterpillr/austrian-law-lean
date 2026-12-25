import AustrianLawLean.Grundlagen.Mindestabstand

/-!
# Burgenländisches Bienenzuchtgesetz (BgldBZG): Abstände der Hausbienenstände und Wanderbienenstände (§ 3, § 9, § 10, § 13)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 24. Dezember 2026, CC BY 4.0. Bienenzuchtgesetz (Gesetzesnummer
`10000056`, LGBl.Nr. 14/1965, Kundmachung vom 18. März 1965). Dokumentnummern der zitierten Bestimmungen (Fassung vom
24. Dezember 2026): § 3 `LBG12000894`, § 9 `LBG40009482`, § 10 `LBG12000901`, § 13 `LBG12000904`.

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 3 Abs 1:** „Bei der Neuaufstellung von Hausbienenständen, deren Flugöffnungen gegen ein fremdes Grundstück gerichtet sind, ist ein Mindestabstand von 10 m von der Grenze bis zum Hausbienenstand einzuhalten.“
* **§ 3 Abs 2:** „Ein geringerer Abstand als 10 m ist zulässig, wenn a) … oder b) die Flugöffnungen gegenüber unbebauten Flächen mindestens 3 m höher als diese liegen oder c) der Verfügungsberechtigte des Nachbargrundstückes mit einem geringeren Abstand einverstanden ist.“
* **§ 3 Abs 3:** „Sind die Flugöffnungen von den in Abs. 1 genannten Örtlichkeiten abgewendet, können Hausbienenstände auch in beliebig geringerer Entfernung und ohne eine Trennwand aufgestellt werden.“
* **§ 3 Abs 4:** „Die Flugfront der Hausbienenstände muß von öffentlichen Verkehrswegen mindestens 10 m und von Autobahnen mindestens 40 m entfernt sein.“
* **§ 9 Abs 3:** „Geringere Abstände können mit den benachbarten Ortsimkern vereinbart werden.“
* **§ 9 Abs 4:** „Der Bürgermeister kann im Einzelfall nach Anhörung der Ortsimker geringere Abstände zulassen, wenn mit Rücksicht auf die im Ortsbereich vorhandene Anzahl der Bienenvölker und die örtlichen Verhältnisse eine Schädigung der örtlichen Bienenzüchter nicht zu befürchten ist.“
* **§ 13 Abs 1 Satz 2:** „Geringere Entfernungen können im Einverständnis mit den unmittelbar benachbarten Wanderimkern vereinbart werden.“
* **§ 13 Abs 2:** „Die Flugfront der Wanderbienenstände muß von öffentlichen Verkehrswegen mindestens 10 m und von Autobahnen mindestens 40 m entfernt sein.“
* **§ 9 Abs 1 Satz 2:** „Wandervölker sind jedoch in einem genügend weiten Abstand von besiedelten Hausbienenständen aufzustellen.“
* **§ 9 Abs 2:** „Bei der Aufstellung von Wanderbienenständen ist ein Abstand von mindestens 600 m Luftlinie vom nächsten besiedelten Hausbienenstand einzuhalten.“
* **§ 10 Abs 2:** „Die Zustimmung der Verfügungsberechtigten über die Nachbargrundstücke ist dann erforderlich, wenn die Aufstellung in einer geringeren Entfernung der Flugfront des Bienenstandes als 15 m von der Grundgrenze erfolgen soll.“
* **§ 13 Abs 1:** „Die Aufstellung der Wandervölker hat ohne Rücksicht auf deren Zahl so zu erfolgen, daß sie wenigstens 300 m nach beiden Seitenrichtungen von anderen Wanderbienenständen und mindestens 500 m von der Flugfront bereits stehender Wanderbienenstände entfernt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS mit den Suchworten ‚Bienenzucht‘ und ‚Bienenstand‘ (Vwgh, Lvwg, Justiz, Vfgh): zu den §§ 3, 9 und 13 nichts gefunden. Mehrere VwGH-Rechtssätze zum Gesetz (2002/07/0109) betreffen die Belegstellen und nennen auch §§ 1, 2, 16 und 17. Das Modell stützt sich auf keine Entscheidung. Zum Abstand und § 364 ABGB siehe den gemeinsamen Hinweis in `Fragen/Bienen.lean`.

## Befunde

* **Die Zustimmung des Nachbarn hilft nicht gegenüber der Straße (`bgld_verkehrsweg_trotz_zustimmung`):** Trennwand, Höhe und Einverständnis heben die 10 m zur Grundgrenze auf, nicht aber die 10 m (Autobahn 40 m) der Flugfront zum Verkehrsweg. Die Wegeregel gilt ohne Rücksicht auf Neuaufstellung.
* **Ohne Blick zum fremden Grundstück nennt § 3 keine Zahl (`bgld_abgewendet`).**
* **Wanderstände: 600 m zum Hausbienenstand, außer bei Vereinbarung oder im Altplatzrecht; eine Zulassung des Bürgermeisters macht kleinere Abstände offen (`bgld_wander_600`).**
* **Untereinander 300 m seitlich, 500 m zur Flugfront, außer bei Einverständnis (`bgld_wander_wander`); für einen Stand dahinter nennt § 13 Abs 1 keine Zahl.**
* **600 m allein genügen nicht sicher (`bgld_wander_genuegend_weit`):** § 9 Abs 1 Satz 2 verlangt außerdem einen ‚genügend weiten‘ Abstand, eine offene Wertung.
* **Ohne Zustimmung der Nachbarn muss die Flugfront 15 m von der Grundgrenze bleiben (`bgld_wander_nachbar_15`).**

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) Trennwand, Höhe, Einverständnis, Vereinbarung und Bürgermeisterentscheidung sind festgestellte Tatsachen. (3) Ob das Recht des § 9 Abs 2 Satz 2, den Platz weitere 5 Jahre zu behalten, gerade besteht, stellt der Aufrufer fest. (4) Die Zulassung nach § 9 Abs 4 macht Abstände unter 600 m offen; welchen Abstand sie zulässt, steht in der Entscheidung des Bürgermeisters und wird nicht gerechnet. `vereinbart`, `einverstaendnis` und `zustimmung` meinen: für den geprüften Abstand (bei § 10 Abs 2 aller betroffenen Nachbarn). (5) § 9 Abs 1 Satz 2 gilt neben der Zahl des Abs 2, auch wenn geringere Abstände vereinbart sind (‚Geringere Abstände‘ schließt an die Zahl an); die Gegenlesart, dass die Vereinbarung auch Abs 1 erledigt, ist nicht ausgeschlossen. (6) § 10 Abs 2 sagt, wann die Zustimmung nötig ist; ab 15 m braucht es sie nicht.

## Geltungsbeginn

§ 3 (`LBG12000894`), § 10 (`LBG12000901`) und § 13 (`LBG12000904`) rechnen seit 18. März 1965, § 9 (`LBG40009482`) seit 31. Jänner 1970. Für frühere Tage ist das Ergebnis `nichtModelliert`; die Vorfassung von § 9 ist nicht gelesen.

## Nicht modelliert

§ 1, § 2 (Begriffe; die Ausnahme vom Begriff der Neuaufstellung in Abs 2 ist in die Eingabe `neuaufstellung` zu nehmen), § 4 bis § 7,
§ 16 Abs 1 bis 4 (Anerkennung), § 17a und § 20; die übrigen Vorschriften, etwa des Baurechts. Wanderung, Anmeldung,
Schutzgebiete und Strafen stehen in `BgldBZG.Wanderung`, `BgldBZG.Zucht` und `BgldBZG.Strafen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 3, 9, 10, 13 Bgld. Bienenzuchtgesetz | `bgld_verkehrsweg_trotz_zustimmung`

namespace AustrianLawLean.BgldBZG.Bienenstand

open AustrianLawLean.Grundlagen.Mindestabstand
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Hausbienenstand (§ 3) -/

/-- Festgestellte Tatsachen zu § 3 Abs 1 bis 3. `trennwand`: eine wenigstens 2 m hohe, zweckentsprechende Trennwand (Mauer,
Planke, dichte Pflanzung), mindestens 4 m vor den Flugöffnungen und beiderseits mindestens 2 m länger als die Flugseite (Abs 2
lit a); `hoeher`: die Flugöffnungen liegen gegenüber unbebauten Flächen mindestens 3 m höher (lit b); `zustimmung`: der
Verfügungsberechtigte des Nachbargrundstücks ist einverstanden (lit c). -/
structure Lage where
  neuaufstellung : Bool
  flugGegenFremd : Bool
  trennwand : Bool
  hoeher : Bool
  zustimmung : Bool

/-- § 3 Abs 1 bis 3: Abstand zur Grenze. -/
def heimRegel (l : Lage) : Abstandsregel :=
  if !l.neuaufstellung then .giltNicht
  else if !l.flugGegenFremd then .ohneMindestzahl
  else if l.trennwand || l.hoeher || l.zustimmung then .ohneMindestzahl
  else .mindestens 10

/-- § 3 Abs 4 und § 13 Abs 2: Abstand der Flugfront von öffentlichen Verkehrswegen, 40 m von Autobahnen. Keine Ausnahme. -/
def verkehrswegRegel (autobahn : Bool) : Abstandsregel :=
  .mindestens (if autobahn then 40 else 10)

/-- Musterfall: neuer Stand, Flugöffnungen zum Nachbarn, keine Ausnahme. -/
def musterLage : Lage := ⟨true, true, false, false, false⟩

/-- § 3 Abs 1: 9 m sind zu wenig, 10 m genügen. -/
theorem bgld_heim_zehn :
    genuegt (heimRegel musterLage) 9 = some false ∧ genuegt (heimRegel musterLage) 10 = some true := by
  decide

/-- § 3 Abs 2: Trennwand, Höhe und Einverständnis heben die Zahl jeweils allein auf. -/
theorem bgld_heim_ausnahmen :
    heimRegel { musterLage with trennwand := true } = .ohneMindestzahl ∧
    heimRegel { musterLage with hoeher := true } = .ohneMindestzahl ∧
    heimRegel { musterLage with zustimmung := true } = .ohneMindestzahl := by
  decide

/-- § 3 Abs 3: Abgewendete Flugöffnungen: keine Mindestzahl. -/
theorem bgld_abgewendet : heimRegel { musterLage with flugGegenFremd := false } = .ohneMindestzahl := by
  decide

/-- § 3 Abs 2 und 4: Auch mit Zustimmung des Nachbarn bleibt die Flugfront 10 m vom Verkehrsweg. -/
theorem bgld_verkehrsweg_trotz_zustimmung :
    genuegt (heimRegel { musterLage with zustimmung := true }) 5 = some true ∧
    genuegt (verkehrswegRegel false) 5 = some false ∧ genuegt (verkehrswegRegel false) 10 = some true ∧
    genuegt (verkehrswegRegel true) 39 = some false ∧ genuegt (verkehrswegRegel true) 40 = some true := by
  decide

/-- § 3 Abs 1 bis 3: Wenn die Vorschrift eine Zahl nennt, dann 10 m. -/
theorem bgld_heim_zahl (l : Lage) (m : Nat) (h : heimRegel l = .mindestens m) : m = 10 := by
  unfold heimRegel at h
  repeat' split at h
  all_goals first
    | (injection h with h; exact h.symm)
    | cases h

/-- Anwendung auf den Musterfall. -/
example : (10 : Nat) = 10 := bgld_heim_zahl musterLage 10 (by decide)

/-! ## Wanderbienenstände (§ 9 Abs 2 bis 4, § 13 Abs 1) -/

/-- Festgestellte Tatsachen zu § 9: `altplatzRecht`: Der Platz darf nach Abs 2 Satz 2 gerade weiter behalten werden;
`vereinbart`: Vereinbarung mit den benachbarten Ortsimkern (Abs 3); `zugelassen`: Zulassung durch den Bürgermeister (Abs 4). -/
structure Wanderlage where
  altplatzRecht : Bool
  vereinbart : Bool
  zugelassen : Bool

/-- § 9 Abs 2 bis 4: Abstand zum nächsten besiedelten Hausbienenstand (Luftlinie). -/
def wanderHausRegel (l : Wanderlage) : Abstandsregel :=
  if l.altplatzRecht then .giltNicht
  else if l.vereinbart then .ohneMindestzahl
  else if l.zugelassen then .offenZwischen 0 600
  else .mindestens 600

/-- § 13 Abs 1: Abstand zu anderen, bereits stehenden Wanderbienenständen nach der `Richtung`. -/
def wanderWanderRegel (richtung : Richtung) (einverstaendnis : Bool) : Abstandsregel :=
  if richtung = .dahinter then .giltNicht
  else if einverstaendnis then .ohneMindestzahl
  else .mindestens (if richtung = .vorne then 500 else 300)

/-- § 9 Abs 1 Satz 2 und Abs 2: Zahl und ‚genügend weiter Abstand‘. `genuegendWeit`: ob der Abstand genügend weit ist. `none` wie
bei `genuegt`. -/
def wanderHausZulaessig (l : Wanderlage) (abstand : Nat) (genuegendWeit : Wertung) : Option Wertung :=
  mitBeeintraechtigung (wanderHausRegel l) abstand genuegendWeit.nicht

/-- § 10 Abs 2: Abstand der Flugfront von der Grundgrenze, ohne oder mit Zustimmung der Nachbarn. -/
def wanderNachbarRegel (zustimmung : Bool) : Abstandsregel :=
  if zustimmung then .ohneMindestzahl else .mindestens 15

/-- § 9 Abs 2 bis 4: 599 m sind zu wenig; die Vereinbarung hebt die Zahl auf, bei einer Zulassung entscheidet deren Inhalt; im Altplatzrecht gilt die Regel nicht. -/
theorem bgld_wander_600 :
    genuegt (wanderHausRegel ⟨false, false, false⟩) 599 = some false ∧
    genuegt (wanderHausRegel ⟨false, false, false⟩) 600 = some true ∧
    wanderHausRegel ⟨false, true, false⟩ = .ohneMindestzahl ∧ wanderHausRegel ⟨false, false, true⟩ = .offenZwischen 0 600 ∧
    wanderHausRegel ⟨true, false, false⟩ = .giltNicht := by
  decide

/-- § 13 Abs 1: 300 m seitlich, 500 m zur Flugfront, weniger bei Einverständnis, dahinter keine Zahl. -/
theorem bgld_wander_wander :
    wanderWanderRegel .seitlich false = .mindestens 300 ∧ wanderWanderRegel .vorne false = .mindestens 500 ∧
    wanderWanderRegel .vorne true = .ohneMindestzahl ∧ wanderWanderRegel .dahinter false = .giltNicht ∧
    wanderWanderRegel .dahinter true = .giltNicht := by
  decide

/-- § 9 Abs 1 und 2: 599 m reichen nie; 600 m oder ein vereinbarter Abstand reichen nur, wenn der Abstand genügend weit ist. -/
theorem bgld_wander_genuegend_weit :
    wanderHausZulaessig ⟨false, false, false⟩ 599 .offen = some .nein ∧
    wanderHausZulaessig ⟨false, false, false⟩ 600 .offen = some .offen ∧
    wanderHausZulaessig ⟨false, false, false⟩ 600 .ja = some .ja ∧
    wanderHausZulaessig ⟨false, false, false⟩ 600 .nein = some .nein ∧
    wanderHausZulaessig ⟨false, true, false⟩ 550 .offen = some .offen ∧
    wanderHausZulaessig ⟨true, false, false⟩ 100 .ja = none := by
  decide

/-- § 10 Abs 2: Ohne Zustimmung reichen 14 m nicht, 15 m schon. -/
theorem bgld_wander_nachbar_15 :
    genuegt (wanderNachbarRegel false) 14 = some false ∧ genuegt (wanderNachbarRegel false) 15 = some true ∧
    genuegt (wanderNachbarRegel true) 0 = some true := by
  decide

/-! ## Stichtag -/

/-- Beginn der gelesenen Fassung von § 3, § 10 und § 13. -/
def fassungSection3 : Grundlagen.Datum := ⟨1965, 3, 18⟩

/-- Beginn der gelesenen Fassung von § 9. -/
def fassungSection9 : Grundlagen.Datum := ⟨1970, 1, 31⟩

/-- § 3 Abs 1 bis 3 am Stichtag. -/
def heimRegelAm (stichtag : Grundlagen.Datum) (l : Lage) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then .nichtModelliert else heimRegel l

/-- § 3 Abs 4 und § 13 Abs 2 am Stichtag. -/
def verkehrswegRegelAm (stichtag : Grundlagen.Datum) (autobahn : Bool) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then .nichtModelliert else verkehrswegRegel autobahn

/-- § 9 am Stichtag. -/
def wanderHausRegelAm (stichtag : Grundlagen.Datum) (l : Wanderlage) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection9 then .nichtModelliert else wanderHausRegel l

/-- § 13 Abs 1 am Stichtag. -/
def wanderWanderRegelAm (stichtag : Grundlagen.Datum) (richtung : Richtung) (einverstaendnis : Bool) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then .nichtModelliert else wanderWanderRegel richtung einverstaendnis

/-- § 10 Abs 2 am Stichtag. -/
def wanderNachbarRegelAm (stichtag : Grundlagen.Datum) (zustimmung : Bool) : Abstandsregel :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then .nichtModelliert else wanderNachbarRegel zustimmung

/-- Grenztage von § 3 und § 13. -/
theorem bgld_stichtag_section3 :
    heimRegelAm ⟨1965, 3, 17⟩ musterLage = .nichtModelliert ∧ heimRegelAm ⟨1965, 3, 18⟩ musterLage = .mindestens 10 ∧
    verkehrswegRegelAm ⟨1965, 3, 17⟩ true = .nichtModelliert ∧ verkehrswegRegelAm ⟨1965, 3, 18⟩ true = .mindestens 40 ∧
    wanderWanderRegelAm ⟨1965, 3, 17⟩ .vorne false = .nichtModelliert ∧
    wanderWanderRegelAm ⟨1965, 3, 18⟩ .vorne false = .mindestens 500 ∧
    wanderNachbarRegelAm ⟨1965, 3, 17⟩ false = .nichtModelliert ∧ wanderNachbarRegelAm ⟨1965, 3, 18⟩ false = .mindestens 15 := by
  decide

/-- Grenztage von § 9. -/
theorem bgld_stichtag_section9 :
    wanderHausRegelAm ⟨1970, 1, 30⟩ ⟨false, false, false⟩ = .nichtModelliert ∧
    wanderHausRegelAm ⟨1970, 1, 31⟩ ⟨false, false, false⟩ = .mindestens 600 := by
  decide

end AustrianLawLean.BgldBZG.Bienenstand
