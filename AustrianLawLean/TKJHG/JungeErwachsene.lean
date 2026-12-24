import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): junge Erwachsene (§ 2 Abs 2, § 5 Abs 3) und Kostenersatz (§ 15 Abs 2 und 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026 (LGBl. Nr. 150/2013, zuletzt geändert durch LGBl. Nr. 61/2026).
Gesetzesnummer 20000550. Dokumentnummern: § 2 `LTI40045525` (ab 1. 2. 2021), § 5 `LTI40045528` (ab 1. 2. 2021),
§ 15 `LTI40053853` (ab 1. 1. 2026). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
Modelliert ist die Fassung ab 1. 1. 2026; für frühere Zeiträume gibt es keine Aussage (`## Geltungsbeginn` unten).

## Wortlaut

§ 2 Abs 2: „Junge Erwachsene sind Personen, die das 18. Lebensjahr, aber noch nicht das 21. Lebensjahr vollendet haben.“

§ 5 Abs 3: „Leistungen der Erziehungshilfe können bei jungen Erwachsenen mit deren Einverständnis fortgesetzt oder im
unmittelbaren Anschluss an eine bereits erbrachte Leistung der Erziehungshilfe neu gewährt werden, wenn dies notwendig ist,
um bereits erreichte Entwicklungsschritte abzusichern und die im Hilfeplan (§ 38) definierten Ziele zu erreichen. Diese
Leistungen dürfen nur so lange gewährt werden, als dies aufgrund der besonderen Lebenssituation im Einzelfall notwendig ist;
sie enden jedoch spätestens mit der Vollendung des 21. Lebensjahres.“

§ 15 Abs 2 und 3 (Auszug): „Die für Minderjährige und junge Erwachsene nach dem bürgerlichen Recht Unterhaltspflichtigen
haben dem Land Tirol die Kosten der vollen Erziehung zu ersetzen, sofern die Betreuung nicht im Rahmen eines sozialen Dienstes
im Sinn des § 20 Abs. 3 oder im Rahmen der Unterstützung der Erziehung erfolgt. (3) Eine Verpflichtung zum Kostenersatz
besteht nur soweit, als Unterhaltspflichtige aufgrund ihrer Lebensverhältnisse dazu imstande sind und der Kostenersatz für sie
keine besondere Härte bedeutet. Großeltern sind von der Verpflichtung zum Kostenersatz ausgenommen.“

## Rechtsprechung

Abfragen im RIS (je Norm, ohne Treffer): `TKJHG §5` (Justiz; Lvwg; alle Gerichte), `TKJHG §15` (Justiz; Lvwg). Zu den
Lesarten unten gibt es also keine Entscheidung. Sie stützen sich auf den Wortlaut und sind als Lesarten markiert.

## Lesarten

* **Einverständnis bei der Neugewährung.** § 5 Abs 3 setzt „mit deren Einverständnis“ vor „fortgesetzt“. Der Satzbau sagt nicht
  eindeutig, ob es auch für die Neugewährung im unmittelbaren Anschluss gilt. Das Modell verlangt es bei der Fortsetzung (dort ‚nein‘
  ohne Einverständnis) und gibt bei der Neugewährung ohne Einverständnis ‚offen‘ (Beispiel `tkjhg_neugewaehrung_ohne_einverstaendnis`). **Lesart.**
* **‚wenn‘ bei der Notwendigkeit.** § 5 Abs 3 sagt „können … gewährt werden, wenn dies notwendig ist“, nicht ‚nur wenn‘. Fehlt die
  Notwendigkeit, folgt daraus allein kein ‚nein‘ (`wennOhneNein`); „nur so lange … als“ (Satz 2) ist dagegen eine notwendige
  Bedingung und ergibt bei ‚nein‘ ein ‚nein‘. **Lesart** (wie bei WKJHG 2013 § 33). Gegenlesart als Analogie: Zum anders
  gefassten § 31 StKJHG liest der VwGH (Ra 2024/11/0149, 22. 10. 2025) beide Bedingungen als notwendig; dann ‚nein‘.
* **Wege des § 5 Abs 3.** „fortgesetzt“ oder „im unmittelbaren Anschluss … neu gewährt“. Fehlen beide, gibt der Absatz keine Grundlage:
  das ist ‚nein‘ (Tatsachen, keine Wertung). Der Weg ist eine Eingabe (`Weg`); beide zugleich gibt es nicht.
* **Kostenersatz: Großeltern und Härte.** § 15 Abs 3 nennt Großeltern als ausgenommen und die besondere Härte als Grenze. Beides
  steht im Wortlaut und ist deshalb keine Lesart.
* **Unterhaltspflicht.** Wer ‚nach dem bürgerlichen Recht unterhaltspflichtig‘ ist, ist eine Tatsache der Eingabe (`unterhaltspflichtig`);
  das Modell prüft sie nicht selbst.
* **Rückwirkung (§ 15 Abs 6).** „Die Geltendmachung des Kostenersatzes kann für drei Jahre rückwirkend erfolgen.“ Wie die drei Jahre
  zu zählen sind und wann die Frist endet, ist hier **nicht modelliert** (Fristende nur über `Grundlagen.Fristende`, Vorhaben).

## Geltungsbeginn

Modelliert ist § 5 Abs 3 in der Fassung ab 1. 2. 2021 (`LTI40045528`) und § 15 in der Fassung ab 1. 1. 2026 (`LTI40053853`).
Die Funktionen `leistungMoeglichAm` und `kostenersatzTirolAm` geben für einen Stichtag vor diesem Datum `offen` statt der heutigen
Regel. § 50 (Übergangsbestimmungen) betrifft Bewilligungen, Pflegeeltern und Personal und ändert an den modellierten Fragen nichts.

## Nicht modelliert

* § 2 Abs 3 und § 20 (soziale Dienste und deren Arten): nur der Begriff ‚sozialer Dienst‘ als Eingabe (`sozialerDienstOderUnterstuetzung`).
* § 5 Abs 4 (Beratungsleistungen bis zum 24. Lebensjahr): nicht modelliert; das Modell sagt zu Abs 3 nichts über Beratung.
* § 5 Abs 1 (Hauptwohnsitz oder gewöhnlicher Aufenthalt in Tirol): Annahme, die Person ist in Tirol zuständig. Sie wird nicht geprüft.
* § 15 Abs 1 (das Land trägt die Kosten) sowie Abs 8 und 9 (Schulsozialarbeit, Vorschüsse der Gemeinden; ohne Wirkung auf die
  Ersatzpflicht der Unterhaltspflichtigen): nicht modelliert. § 15 Abs 4 und 5 (Forderungsübergang, Pflegegeld): nicht modelliert.
* Die Höhe des Kostenersatzes (§ 15 Abs 3 „nur soweit“): nicht modelliert; `ja` heißt Ersatzpflicht dem Grunde nach.
* § 15 Abs 6 (drei Jahre rückwirkend): nicht modelliert (siehe Lesarten).
* § 15 Abs 7 (Gemeindebeitrag): nicht modelliert.
* § 22 bis § 34 (sozialpädagogische Einrichtungen, Pflegeverhältnisse): nicht modelliert.
-/

-- Modultabelle: §§ 2 Abs 2, 5 Abs 3, 15 Abs 2 und 3 TKJHG | `tkjhg_lebenssituation_nein`, `tirol_haerte_nein`

namespace AustrianLawLean.TKJHG.JungeErwachsene

open AustrianLawLean.Grundlagen

/-- Die Wege des § 5 Abs 3: „fortgesetzt“, „im unmittelbaren Anschluss“ neu gewährt, oder keiner davon. -/
inductive Weg where
  | keiner
  | fortsetzung
  | anschluss
  deriving DecidableEq, Repr

/-- Tatsachen (Pflichtfelder, ohne Voreinstellung) für eine Leistung nach § 5 Abs 3 TKJHG. -/
structure Lage where
  /-- Vollendete Lebensjahre (ganze Jahre; die Grenzen 18 und 21 sind die Vollendungen des § 2 Abs 2 und des § 5 Abs 3). -/
  alter : Nat
  /-- § 5 Abs 3: welcher Weg vorliegt (Tatsache). -/
  weg : Weg
  /-- Einverständnis der jungen Erwachsenen (Tatsache, vgl. Lesart im Dateikopf). -/
  einverstaendnis : Bool
  /-- § 5 Abs 3: „notwendig ist, um bereits erreichte Entwicklungsschritte abzusichern und die im Hilfeplan (§ 38) definierten Ziele zu erreichen“ (Wertung). -/
  notwendig : Wertung.Wertung
  /-- § 5 Abs 3 Satz 2: „so lange … gewährt werden, als dies aufgrund der besonderen Lebenssituation im Einzelfall notwendig ist“ (Wertung). -/
  lebenssituation : Wertung.Wertung

/-- Kleene-Verknüpfung: ein ‚nein‘ rechts entscheidet (Hilfssatz für die Sätze unten). -/
theorem und_nein (w : Wertung.Wertung) : Wertung.Wertung.und w .nein = .nein := by
  cases w <;> rfl

/-- Junger Erwachsener nach § 2 Abs 2 TKJHG: vollendetes 18. und noch nicht vollendetes 21. Lebensjahr. -/
def jungerErwachsener (alter : Nat) : Bool := 18 ≤ alter && alter < 21

/-- ‚wenn‘ als bloße Bedingung (Lesart im Dateikopf): ein ‚nein‘ ist hier nicht mehr als ‚offen‘. -/
def wennOhneNein : Wertung.Wertung → Wertung.Wertung
  | .nein => .offen
  | w => w

/-- § 5 Abs 3 TKJHG: ob eine Leistung der Erziehungshilfe bei einem jungen Erwachsenen gewährt werden darf.
`none` heißt: die Vorschrift betrifft die Person nicht (Minderjährige unter 18 bekommen Erziehungshilfe nach anderen Vorschriften).
Feststehende Ausschlüsse (Alter ab 21, kein Weg des Abs 3, fehlendes Einverständnis bei Fortsetzung) gehen vor den Wertungen. -/
def leistungMoeglich (l : Lage) : Option Wertung.Wertung :=
  if l.alter < 18 then none
  else if !jungerErwachsener l.alter then some .nein
  else if l.weg = .keiner then some .nein
  else if l.weg = .fortsetzung && !l.einverstaendnis then some .nein
  else if !l.einverstaendnis then some (Wertung.Wertung.und .offen (Wertung.Wertung.und (wennOhneNein l.notwendig) l.lebenssituation))
  else some (Wertung.Wertung.und (wennOhneNein l.notwendig) l.lebenssituation)

/-- Tatsachen und Wertungen für den Kostenersatz nach § 15 Abs 2 und 3 TKJHG. -/
structure KostenLage where
  /-- Unterhaltspflicht nach dem bürgerlichen Recht (Tatsache). -/
  unterhaltspflichtig : Bool
  /-- Betreuung im Rahmen eines sozialen Dienstes (§ 20 Abs 3) oder der Unterstützung der Erziehung (Tatsache). -/
  sozialerDienstOderUnterstuetzung : Bool
  /-- Der Unterhaltspflichtige ist ein Großelternteil (Tatsache). -/
  grosseltern : Bool
  /-- § 15 Abs 3: „dazu imstande sind“ (Wertung). -/
  leistungsfaehig : Wertung.Wertung
  /-- § 15 Abs 3: „keine besondere Härte“; `ja` heißt: Härte liegt vor (Wertung). -/
  haerte : Wertung.Wertung
  /-- § 15 Abs 2 Satz 1: „die Kosten der vollen Erziehung“ (Tatsache; sonst etwa Beratung nach § 5 Abs 4). -/
  volleErziehung : Bool

/-- § 15 Abs 2 und 3 TKJHG (Fassung ab 1. 1. 2026): Kostenersatz durch Unterhaltspflichtige. `ja` heißt: Ersatzpflicht dem Grunde nach; die Höhe ist nicht modelliert.
Feststehende Ausschlüsse zuerst: keine Unterhaltspflicht, ein sozialer Dienst oder die Unterstützung der Erziehung, Großeltern: ‚nein‘.
Sonst gilt „nur soweit“ (Abs 3): Leistungsfähigkeit und keine Härte. -/
def kostenersatzTirol (k : KostenLage) : Wertung.Wertung :=
  if !k.unterhaltspflichtig || !k.volleErziehung || k.sozialerDienstOderUnterstuetzung || k.grosseltern then .nein
  else Wertung.Wertung.und k.leistungsfaehig (Wertung.Wertung.nicht k.haerte)

/-! ## Beispiele und Sätze -/

/-- Beispiel: eine 19-Jährige, Fortsetzung mit Einverständnis, notwendig und durch die Lebenssituation begründet: ‚ja‘. -/
example : leistungMoeglich { alter := 19, weg := .fortsetzung, einverstaendnis := true, notwendig := .ja, lebenssituation := .ja } = some .ja := by decide

/-- **Ausgewiesen (Grenze 21):** Ab Vollendung des 21. Lebensjahres endet die Leistung (§ 5 Abs 3 Satz 2), egal wie die Wertungen stehen. -/
theorem tkjhg_grenze_21 (l : Lage) (h : 21 ≤ l.alter) : leistungMoeglich l = some .nein := by
  unfold leistungMoeglich
  have h1 : ¬ l.alter < 18 := by omega
  have h2 : jungerErwachsener l.alter = false := by simp [jungerErwachsener]; omega
  simp [h1, h2]

/-- **Beispiel (Alter 20):** Mit 20 Jahren ist die Vorschrift noch anwendbar; mit allen ‚ja‘-Eingaben folgt ‚ja‘. -/
example : leistungMoeglich { alter := 20, weg := .fortsetzung, einverstaendnis := true, notwendig := .ja, lebenssituation := .ja } = some .ja := by decide

/-- **Ausgewiesen (unter 18):** Eine Person unter 18 fällt nicht unter § 5 Abs 3 (`none`, nicht ‚nein‘). -/
theorem tkjhg_unter_18 (l : Lage) (h : l.alter < 18) : leistungMoeglich l = none := by
  unfold leistungMoeglich
  simp [h]

/-- **Ausgewiesen (Einverständnis bei Fortsetzung):** Ohne Einverständnis ist die Fortsetzung feststehend ausgeschlossen. -/
theorem tkjhg_fortsetzung_ohne_einverstaendnis (l : Lage) (h : 18 ≤ l.alter) (hu : l.alter < 21)
    (hf : l.weg = .fortsetzung) (he : l.einverstaendnis = false) : leistungMoeglich l = some .nein := by
  unfold leistungMoeglich
  have h1 : ¬ l.alter < 18 := by omega
  have h2 : jungerErwachsener l.alter = true := by simp [jungerErwachsener]; omega
  simp [h1, h2, hf, he]

/-- **Satz („nur so lange … als“):** Ist die Lebenssituation feststehend nicht mehr notwendig (`nein`), ergibt sich ‚nein‘, wenn der
Weg eröffnet (Fortsetzung oder Anschluss) und das Einverständnis da ist. -/
theorem tkjhg_lebenssituation_nein (l : Lage) (h : 18 ≤ l.alter) (hu : l.alter < 21)
    (hf : l.weg ≠ .keiner) (he : l.einverstaendnis = true) (hl : l.lebenssituation = .nein) :
    leistungMoeglich l = some .nein := by
  have h1 : ¬ l.alter < 18 := by omega
  have h2 : jungerErwachsener l.alter = true := by simp [jungerErwachsener]; omega
  unfold leistungMoeglich
  simp [h1, h2, hf, he, hl, und_nein]

/-- **Beispiel (‚wenn‘ ist keine ‚nur wenn‘-Bedingung, Lesart):** Fehlt nur die Notwendigkeit (`nein`), wird daraus nicht ‚nein‘, sondern ‚offen‘. -/
example : leistungMoeglich { alter := 19, weg := .fortsetzung, einverstaendnis := true, notwendig := .nein, lebenssituation := .ja } = some .offen := by decide

/-- **Ausgewiesen (Kostenersatz, Großeltern):** Großeltern sind ausgenommen, egal wie leistungsfähig sie sind (§ 15 Abs 3 Satz 2). -/
theorem tirol_grosseltern_frei (k : KostenLage) (h : k.grosseltern = true) : kostenersatzTirol k = .nein := by
  unfold kostenersatzTirol
  simp [h]

/-- **Satz (Kostenersatz, Härte):** Liegt eine besondere Härte vor, besteht die Ersatzpflicht nicht (`nicht haerte` ist dann ‚nein‘). -/
theorem tirol_haerte_nein (k : KostenLage) (hu : k.unterhaltspflichtig = true) (hv : k.volleErziehung = true)
    (hs : k.sozialerDienstOderUnterstuetzung = false) (hg : k.grosseltern = false) (hh : k.haerte = .ja) :
    kostenersatzTirol k = .nein := by
  unfold kostenersatzTirol
  simp [hu, hv, hs, hg, hh, und_nein, Wertung.Wertung.nicht]

/-- Beispiel: Ein Großelternteil zahlt in Tirol nicht, auch wenn alles andere ‚ja‘ ist. -/
example : kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := true, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .nein := by decide

/-- Beispiel: Ohne Härte und mit Leistungsfähigkeit: ‚ja‘. Die Eingabe ‚offen‘ bei der Leistungsfähigkeit bleibt offen. -/
example : kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .ja := by decide

example : kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .offen, haerte := .nein, volleErziehung := true } = .offen := by decide

/-- Beispiel: Neugewährung im unmittelbaren Anschluss ohne Einverständnis ist „offen“ (Lesart im Dateikopf), nicht „nein“. -/
example : leistungMoeglich { alter := 19, weg := .anschluss, einverstaendnis := false, notwendig := .ja, lebenssituation := .ja } = some .offen := by decide

/-- Stichtag-Fassung (Geltungsbeginn § 5 Abs 3: 1. 2. 2021, RIS `LTI40045528`). Vor diesem Tag gibt das Modell keine Aussage: `offen`. -/
def leistungMoeglichAm (stichtag : Datum) (l : Lage) : Option Wertung.Wertung :=
  if Datum.lt stichtag { jahr := 2021, monat := 2, tag := 1 } then some .offen else leistungMoeglich l

/-- Stichtag-Fassung (Geltungsbeginn § 15: 1. 1. 2026, RIS `LTI40053853`). Vor diesem Tag gibt das Modell keine Aussage: `offen`. -/
def kostenersatzTirolAm (stichtag : Datum) (k : KostenLage) : Wertung.Wertung :=
  if Datum.lt stichtag { jahr := 2026, monat := 1, tag := 1 } then .offen else kostenersatzTirol k

/-- Grenztag: am 31. 12. 2025 gilt die Vorschrift des § 15 noch nicht (`offen`). -/
example : kostenersatzTirolAm { jahr := 2025, monat := 12, tag := 31 }
    { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false,
      leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .offen := by decide

/-- Grenztag: am 1. 1. 2026 gilt die Fassung ab 1. 1. 2026 (`kostenersatzTirol`). -/
example : kostenersatzTirolAm { jahr := 2026, monat := 1, tag := 1 }
    { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false,
      leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .ja := by decide

/-- Ohne einen der beiden Wege des § 5 Abs 3 ist es „nein“; mit 18 Jahren und Fortsetzung „ja“; die Stichtag-Grenze des § 5. -/
example :
    leistungMoeglich { alter := 19, weg := .keiner, einverstaendnis := true, notwendig := .ja, lebenssituation := .ja } = some .nein ∧
    leistungMoeglich { alter := 18, weg := .fortsetzung, einverstaendnis := true, notwendig := .ja, lebenssituation := .ja } = some .ja ∧
    leistungMoeglichAm { jahr := 2021, monat := 1, tag := 31 } { alter := 19, weg := .fortsetzung, einverstaendnis := true, notwendig := .ja, lebenssituation := .ja } = some .offen ∧
    leistungMoeglichAm { jahr := 2021, monat := 2, tag := 1 } { alter := 19, weg := .fortsetzung, einverstaendnis := true, notwendig := .ja, lebenssituation := .ja } = some .ja := by decide

/-- Die übrigen feststehenden Ausschlüsse des Kostenersatzes und eine offene Härte. -/
example :
    kostenersatzTirol { unterhaltspflichtig := false, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .nein ∧
    kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := true, grosseltern := false, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .nein ∧
    kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .ja, haerte := .nein, volleErziehung := false } = .nein ∧
    kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .ja, haerte := .offen, volleErziehung := true } = .offen := by decide

end AustrianLawLean.TKJHG.JungeErwachsene
