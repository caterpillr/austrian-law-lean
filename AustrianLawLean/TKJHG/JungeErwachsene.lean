import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WKJHG.JungeErwachsene

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): junge Erwachsene (§ 2 Abs 2, § 5 Abs 3) und Kostenersatz (§ 15 Abs 2 und 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 24. Dezember 2026 (LGBl. Nr. 150/2013, zuletzt geändert durch LGBl. Nr. 61/2026).
Gesetzesnummer 20000550. Dokumentnummern: § 2 `LTI40045525` (ab 1. 2. 2021), § 5 `LTI40045528` (ab 1. 2. 2021),
§ 15 `LTI40053853` (ab 1. 1. 2026). Zur Zuständigkeit: § 4 `LTI40055373` (ab 8. 8. 2026). Kostenersatzverfahren:
§ 43 B-KJHG 2013 (`NOR40149678`, Gesetzesnummer 20008375). Quelle: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.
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

* **Einverständnis.** § 5 Abs 3 Satz 1 stellt „mit deren Einverständnis“ vor beide Verben („fortgesetzt oder … neu gewährt
  werden“). Das Modell verlangt es deshalb für beide Wege; ohne Einverständnis ist es ‚nein‘. Die Erläuternden Bemerkungen
  zum Entwurf der Stammfassung (LGBl. Nr. 150/2013) sagen zu den Erziehungshilfen für junge Erwachsene, sie sollten nur
  in Fortsetzung bestehender Hilfen ‚und wie bisher nur mit deren Zustimmung weiter gewährt werden‘; damals gab es den Weg
  der Neugewährung noch nicht (§ 5 Abs 2 aF: „auf Verlangen“). Materialien zur späteren Fassung wurden nicht gefunden.
* **‚wenn‘ bei der Notwendigkeit.** § 5 Abs 3 sagt „können … gewährt werden, wenn dies notwendig ist“, nicht ‚nur wenn‘. Fehlt
  die Notwendigkeit, hängt die Antwort an der Eingabe `nurWenn` (Voreinstellung `offen`, wie bei WKJHG 2013 § 33): Mit `ja`
  ist sie ‚nein‘, sonst ‚offen‘. „nur so lange … als“ (Satz 2) ist dagegen eine notwendige Bedingung und ergibt bei ‚nein‘ ein
  ‚nein‘. **Lesart.** Gegenlesart als **Analogie**: Zum § 31 StKJHG nennt der VwGH (Ra 2024/11/0149, 22. 10. 2025, Rz 24)
  beide Bedingungen als Voraussetzung; zu Tirol ist das nicht entschieden.
* **Wege des § 5 Abs 3.** „fortgesetzt“ oder „im unmittelbaren Anschluss … neu gewährt“. Fehlen beide, gibt der Absatz keine Grundlage:
  das ist ‚nein‘ (Tatsachen, keine Wertung). Der Weg ist eine Eingabe (`Weg`); beide zugleich gibt es nicht.
* **Kostenersatz: Großeltern und Härte.** § 15 Abs 3 nennt Großeltern als ausgenommen und die besondere Härte als Grenze. Beides
  steht im Wortlaut und ist deshalb keine Lesart.
* **Unterhaltspflicht.** Wer ‚nach dem bürgerlichen Recht unterhaltspflichtig‘ ist, ist eine Tatsache der Eingabe (`unterhaltspflichtig`);
  das Modell prüft sie nicht selbst.
* **Rückwirkung (§ 15 Abs 6).** „Die Geltendmachung des Kostenersatzes kann für drei Jahre rückwirkend erfolgen.“
  `kostenersatzTirolRueckwirkend` verbindet die Ersatzpflicht für die Kosten eines Leistungstages mit dem Zeitfenster
  `WKJHG.rueckwirkendMoeglich` (dort die drei Lesarten der Zählung; dass höchstens drei Jahre gemeint sind, ist eine
  **Lesart**). Die Fassung des § 15 wird nach dem Leistungstag gewählt (**Lesart**: vor dem 1. 1. 2026 `offen`, außer das
  Zeitfenster ist schon abgelaufen); vor dem 1. 1. 2026 geltend gemachte Forderungen sind `offen`.

## Geltungsbeginn

Modelliert ist § 5 Abs 3 in der Fassung ab 1. 2. 2021 (`LTI40045528`) und § 15 in der Fassung ab 1. 1. 2026 (`LTI40053853`).
Die Funktionen `leistungMoeglichAm` und `kostenersatzTirolAm` geben für einen Stichtag vor diesem Datum `offen` statt der heutigen
Regel. § 50 (Übergangsbestimmungen) betrifft Bewilligungen, Pflegeeltern und Personal und ändert an den modellierten Fragen nichts.

## Nicht modelliert

* § 2 Abs 3 und § 20 (soziale Dienste und deren Arten): nur der Begriff ‚sozialer Dienst‘ als Eingabe (`sozialerDienstOderUnterstuetzung`).
* § 5 Abs 4 (Beratungsleistungen „längstens bis zur Vollendung des 24. Lebensjahres“, wenn notwendig, um den Übergang aus
  der vollen Erziehung in die Selbständigkeit zu unterstützen): nicht modelliert.
* Zuständigkeit (§ 4 Abs 5: die Bezirksverwaltungsbehörden, soweit nicht die Landesregierung zuständig ist): nicht modelliert.
* Verfahren über den Kostenersatz: Kommt keine Vereinbarung zustande, entscheidet auf Antrag des Kinder- und
  Jugendhilfeträgers das Pflegschaftsgericht (§ 43 B-KJHG 2013; OGH 1 Ob 263/22s, 28. 2. 2023, Rz 13): nicht modelliert.
* Die Vereinbarung von Bund und Ländern nach Art 15a B-VG zur Kinder- und Jugendhilfe: nicht gelesen und nicht modelliert.
* § 5 Abs 1 (Hauptwohnsitz oder gewöhnlicher Aufenthalt in Tirol): Annahme, die Person ist in Tirol zuständig. Sie wird nicht geprüft.
* § 15 Abs 1 (das Land trägt die Kosten) sowie Abs 8 und 9 (Schulsozialarbeit, Vorschüsse der Gemeinden; ohne Wirkung auf die
  Ersatzpflicht der Unterhaltspflichtigen): nicht modelliert. § 15 Abs 4 und 5 (Forderungsübergang, Pflegegeld): nicht modelliert.
* Die Höhe des Kostenersatzes (§ 15 Abs 3 „nur soweit“): nicht modelliert; `ja` heißt Ersatzpflicht dem Grunde nach.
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
  /-- § 5 Abs 3 Satz 2: „so lange gewährt werden, als dies aufgrund der besonderen Lebenssituation im Einzelfall notwendig ist“ (Wertung). -/
  lebenssituation : Wertung.Wertung
  /-- Lesart zu § 5 Abs 3 Satz 1: Ist die Notwendigkeit eine notwendige Bedingung (‚nur wenn‘)? Voreinstellung `offen`. -/
  nurWenn : Wertung.Wertung := .offen

/-- Kleene-Verknüpfung: ein ‚nein‘ rechts entscheidet (Hilfssatz für die Sätze unten). -/
theorem und_nein (w : Wertung.Wertung) : Wertung.Wertung.und w .nein = .nein := by
  cases w <;> rfl

/-- Junger Erwachsener nach § 2 Abs 2 TKJHG: vollendetes 18. und noch nicht vollendetes 21. Lebensjahr. -/
def jungerErwachsener (alter : Nat) : Bool := 18 ≤ alter && alter < 21

/-- § 5 Abs 3 TKJHG: ob eine Leistung der Erziehungshilfe bei einem jungen Erwachsenen gewährt werden darf.
`none` heißt: die Vorschrift betrifft die Person nicht (Minderjährige unter 18 bekommen Erziehungshilfe nach anderen Vorschriften).
Feststehende Ausschlüsse (Alter ab 21, kein Weg des Abs 3, fehlendes Einverständnis) gehen vor den Wertungen. Die
Notwendigkeit ist erfüllt, wenn sie vorliegt; fehlt sie, ist es nur unter ‚nur wenn‘ (`nurWenn`) ein ‚nein‘, sonst ‚offen‘. -/
def leistungMoeglich (l : Lage) : Option Wertung.Wertung :=
  if l.alter < 18 then none
  else if !jungerErwachsener l.alter then some .nein
  else if l.weg = .keiner then some .nein
  else if !l.einverstaendnis then some .nein
  else some (Wertung.Wertung.und
    (Wertung.Wertung.oder l.notwendig (Wertung.Wertung.und .offen (Wertung.Wertung.nicht l.nurWenn))) l.lebenssituation)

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

/-- Stichtag-Fassung (Geltungsbeginn § 15: 1. 1. 2026, RIS `LTI40053853`). Vor diesem Tag gibt das Modell keine Aussage: `offen`. -/
def kostenersatzTirolAm (stichtag : Datum) (k : KostenLage) : Wertung.Wertung :=
  if Datum.lt stichtag { jahr := 2026, monat := 1, tag := 1 } then .offen else kostenersatzTirol k

/-- § 15 Abs 2, 3 und 6 TKJHG: Darf das Land die Kosten eines Leistungstages `leistung` am Tag `geltendmachung` noch
geltend machen? Ersatzpflicht dem Grunde nach (`kostenersatzTirolAm` zum Leistungstag) und Zeitfenster von drei Jahren
(`WKJHG.rueckwirkendMoeglich` mit Kalender `k` und Verschiebungsregel `r`), nach Kleene. Vor dem 1. 1. 2026 geltend gemacht:
`offen` (§ 15 in dieser Fassung gilt noch nicht). -/
def kostenersatzTirolRueckwirkend (kal : Fristende.Fristkalender) (r : Fristende.Regel) (leistung geltendmachung : Datum)
    (k : KostenLage) : Wertung.Wertung :=
  if Datum.lt geltendmachung { jahr := 2026, monat := 1, tag := 1 } then .offen
  else Wertung.Wertung.und (kostenersatzTirolAm leistung k)
    (AustrianLawLean.WKJHG.JungeErwachsene.rueckwirkendMoeglich kal r leistung geltendmachung)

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

/-- **Ausgewiesen (Einverständnis):** Ohne Einverständnis ist die Leistung auf beiden Wegen ausgeschlossen. -/
theorem tkjhg_ohne_einverstaendnis (l : Lage) (h : 18 ≤ l.alter) (hu : l.alter < 21)
    (he : l.einverstaendnis = false) : leistungMoeglich l = some .nein := by
  have h1 : ¬ l.alter < 18 := by omega
  have h2 : jungerErwachsener l.alter = true := by simp [jungerErwachsener]; omega
  unfold leistungMoeglich
  simp [h1, h2, he]

/-- **Satz („nur so lange … als“):** Ist die Lebenssituation feststehend nicht mehr notwendig (`nein`), ergibt sich ‚nein‘, wenn der
Weg eröffnet (Fortsetzung oder Anschluss) und das Einverständnis da ist. -/
theorem tkjhg_lebenssituation_nein (l : Lage) (h : 18 ≤ l.alter) (hu : l.alter < 21)
    (hf : l.weg ≠ .keiner) (he : l.einverstaendnis = true) (hl : l.lebenssituation = .nein) :
    leistungMoeglich l = some .nein := by
  have h1 : ¬ l.alter < 18 := by omega
  have h2 : jungerErwachsener l.alter = true := by simp [jungerErwachsener]; omega
  unfold leistungMoeglich
  simp [h1, h2, hf, he, hl, und_nein]

/-- **Beispiel (‚wenn‘ oder ‚nur wenn‘, Lesart):** Fehlt nur die Notwendigkeit (`nein`), ist es ‚offen‘, unter ‚nur wenn‘
‚nein‘, unter der Gegenlesart ebenfalls ‚offen‘. -/
example :
    leistungMoeglich { alter := 19, weg := .fortsetzung, einverstaendnis := true, notwendig := .nein, lebenssituation := .ja }
      = some .offen ∧
    leistungMoeglich { alter := 19, weg := .fortsetzung, einverstaendnis := true, notwendig := .nein, lebenssituation := .ja, nurWenn := .ja } = some .nein ∧
    leistungMoeglich { alter := 19, weg := .anschluss, einverstaendnis := true, notwendig := .nein, lebenssituation := .ja, nurWenn := .nein } = some .offen ∧
    leistungMoeglich { alter := 19, weg := .anschluss, einverstaendnis := true, notwendig := .offen, lebenssituation := .ja, nurWenn := .ja } = some .offen := by decide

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

/-- Beispiel: Auch die Neugewährung im unmittelbaren Anschluss braucht das Einverständnis. -/
example : leistungMoeglich { alter := 19, weg := .anschluss, einverstaendnis := false, notwendig := .ja, lebenssituation := .ja } = some .nein := by decide

/-- Stichtag-Fassung (Geltungsbeginn § 5 Abs 3: 1. 2. 2021, RIS `LTI40045528`). Vor diesem Tag gibt das Modell keine Aussage: `offen`. -/
def leistungMoeglichAm (stichtag : Datum) (l : Lage) : Option Wertung.Wertung :=
  if Datum.lt stichtag { jahr := 2021, monat := 2, tag := 1 } then some .offen else leistungMoeglich l

/-- Grenztag: am 31. 12. 2025 gilt die Vorschrift des § 15 noch nicht (`offen`). -/
example : kostenersatzTirolAm { jahr := 2025, monat := 12, tag := 31 }
    { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .offen := by decide

/-- Grenztag: am 1. 1. 2026 gilt die Fassung ab 1. 1. 2026 (`kostenersatzTirol`). -/
example : kostenersatzTirolAm { jahr := 2026, monat := 1, tag := 1 }
    { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .ja := by decide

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

/-- **Ausgewiesen (Rückwirkung, § 15 Abs 6):** Kosten vom 3. März 2026 sind am 3. März 2029 noch geltend zu machen, einen
Tag später nicht mehr; vor dem 1. Jänner 2026 geltend gemacht ist es offen, ebenso für Leistungen vor 2026 innerhalb der
drei Jahre, nach mehr als drei Jahren ‚nein‘. -/
theorem tirol_rueckwirkung_drei_jahre :
    let k : KostenLage := { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true }
    kostenersatzTirolRueckwirkend Fristende.argKalender .keine ⟨2026, 3, 3⟩ ⟨2029, 3, 3⟩ k = .ja ∧
    kostenersatzTirolRueckwirkend Fristende.argKalender .keine ⟨2026, 3, 3⟩ ⟨2029, 3, 4⟩ k = .nein ∧
    kostenersatzTirolRueckwirkend Fristende.argKalender .keine ⟨2025, 3, 3⟩ ⟨2025, 12, 31⟩ k = .offen ∧
    kostenersatzTirolRueckwirkend Fristende.argKalender .keine ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ k = .offen ∧
    kostenersatzTirolRueckwirkend Fristende.argKalender .keine ⟨2022, 3, 3⟩ ⟨2026, 3, 3⟩ k = .nein ∧
    kostenersatzTirolRueckwirkend Fristende.argKalender .keine ⟨2022, 3, 3⟩ ⟨2025, 12, 31⟩ k = .offen ∧
    kostenersatzTirolRueckwirkend Fristende.argKalender .keine ⟨2022, 3, 3⟩ ⟨2026, 1, 1⟩ k = .nein := by
  decide +kernel

end AustrianLawLean.TKJHG.JungeErwachsene
