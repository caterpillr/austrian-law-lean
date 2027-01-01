import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Online-Rücktritt bei Verbraucherverträgen

Fassung: RIS, Fern- und Auswärtsgeschäfte-Gesetz (FAGG), Gesetzesnummer 20008847,
Fassung vom 15. Dezember 2026.
Dokumentnummern: § 13a (`NOR40279256`) und § 20 (`NOR40279262`), BGBl. I Nr. 59/2026.

Zitate (wörtlich aus dem RIS, CC BY 4.0):

* § 13a Abs. 1 (`NOR40279256`): „Bei Fernabsatzverträgen, die über eine
  Online-Benutzeroberfläche geschlossen werden, hat der Unternehmer sicherzustellen,
  dass dem Verbraucher für den Rücktritt vom Vertrag auch eine Rücktrittsfunktion
  zur Verfügung steht, die den in Abs. 2 bis 4 festgelegten Anforderungen entspricht.“
* § 13a Abs. 4 (`NOR40279256`): „Sobald der Verbraucher die Online-Rücktrittserklärung
  gemäß Abs. 3 ausgefüllt hat, muss er die Möglichkeit haben, dem Unternehmer diese
  Erklärung mittels einer Bestätigungsfunktion zu übermitteln, wobei diese
  Bestätigungsfunktion gut lesbar und ausschließlich mit den Worten
  […] oder einer entsprechenden eindeutigen Formulierung gekennzeichnet sein muss.“
  Die ausdrücklich genannte Beschriftung lautet „Widerruf bestätigen“.
* § 13a Abs. 5 (`NOR40279256`): „Sobald der Verbraucher die Bestätigungsfunktion aktiviert
  hat, hat der Unternehmer dem Verbraucher auf einem dauerhaften Datenträger
  unverzüglich eine Eingangsbestätigung zu übermitteln, die unter anderem den Inhalt
  der Rücktrittserklärung sowie das Datum und die Uhrzeit ihres Eingangs enthält.“
* § 13a Abs. 6 (`NOR40279256`): „Das Rücktrittsrecht des Verbrauchers gilt als innerhalb
  der Rücktrittsfrist ausgeübt, wenn der Verbraucher die Online-Rücktrittserklärung
  vor Ablauf dieser Frist abgegeben hat.“
* § 20 Abs. 5 (`NOR40279262`): „§ 1, § 1a samt Überschrift, § 3 Z 3a, § 4 Abs. 1 Z 8, § 13a samt
  Überschrift, die Abschnittsbezeichnung nach § 18 samt Überschrift, die §§ 18a bis 18d jeweils samt
  Überschrift, § 19 Abs. 1 Z 6a und Z 8 bis 10, § 22 sowie der Anhang I in der Fassung des
  Verbraucherrechts-Änderungsgesetzes 2026, BGBl. I Nr. 59/2026, treten mit 1. Oktober 2026 in Kraft
  und sind in dieser Fassung auf Verträge anzuwenden, die nach dem 30. September 2026 geschlossen
  werden.“

## Rechtsprechung

Nicht abgefragt; das Teilmodell bildet hier nur den Gesetzeswortlaut ab.

## Befunde

Die Abschlussart und der Vertragsstichtag bestimmen den modellierten Anwendungsbereich
(`funktionGeschuldet`). Im Gesamtfall (`rechtzeitigImFall`) ist eine Online-Erklärung nur dann
rechtzeitig, wenn der Fall unter § 13a fällt **und** die Erklärung vor Fristende abgegeben wurde:
Ein Vertrag vor dem 1. Oktober 2026 ist nie rechtzeitig im Sinn von Abs. 6 (`vor_stichtag_nie_rechtzeitig`),
eine Abgabe nicht vor dem Fristende ebenso nie (`nicht_vor_fristende_nie_rechtzeitig`). Die
Rechtzeitigkeit hängt für alle Eingangsbestätigungen nicht von der Bestätigung des Unternehmers
ab (`bestaetigung_aendert_rechtzeitigkeit_nicht`, `rechtzeitig_trotz_bestaetigungsmaengel`).

## Spannungen

Nicht untersucht. Aus der Pflicht, eine Rücktrittsfunktion bereitzustellen, wird
keine Verlängerung der Frist nach § 12 FAGG abgeleitet.

## Annahmen

* Verbrauchereigenschaft und Fernabsatz (§§ 1, 3 FAGG) werden außerhalb des Modells geprüft.
  Als Eingaben von `funktionGeschuldet` stehen das Abschlussdatum, der Abschluss über eine
  Online-Benutzeroberfläche und ein Rücktrittsrecht. `onlineRechtzeitig` allein setzt den
  Anwendungsbereich voraus; erst `rechtzeitigImFall` verknüpft beides.
* **Auslegung:** Das Merkmal `ruecktrittsrecht` steht nicht im Wortlaut von Abs. 1. Das Modell
  liest „für den Rücktritt vom Vertrag“ so, dass die Funktion nur bei einem bestehenden
  Rücktrittsrecht geschuldet ist (`some false` ergibt `.nein`, `none` bleibt offen). Ob das
  zutrifft, ist eine Rechtsfrage, die hier nicht geklärt ist.
* `fristende` ist der exklusive Ablaufzeitpunkt auf derselben Zeitachse wie die
  Abgabe. Gleichheit erfüllt die strikte Prüfung „vor Ablauf dieser Frist“ nicht.
* Die Prüfung des Mindestinhalts der Eingangsbestätigung (`abs5Erfuellt`) setzt die Aktivierung
  der Bestätigungsfunktion voraus. Unverzüglichkeit ist eine Eingabewertung und keine feste Zeitdauer.
  „unter anderem“ in Abs. 5 wird als Mindestinhalt gelesen: weitere Angaben sind nicht geprüft.

## Nicht modelliert

Keine Berechnung der Frist nach §§ 11–12 und keine anderen Rücktrittswege. Finanzdienstleistungen:
§ 13a gilt nach § 1a Abs. 1 FAGG auch für Fernabsatzverträge über
Finanzdienstleistungen (unter den dort genannten Bestimmungen steht § 13a; Wortlaut im RIS am 16. 12. 2026 gelesen,
nicht in `stand/` geführt und deshalb nicht wörtlich zitiert); dort bestimmt § 18b die
Rücktrittsfrist. Diese Frist und
ihre Ausnahmen (§ 18b Abs. 5 und 7) werden nicht berechnet, das Modell prüft für sie nur den
Anwendungsbereich nach Abschlussdatum, Online-Benutzeroberfläche und Rücktrittsrecht.
Ob eine Beschriftung ‚entsprechend eindeutig‘ ist, bleibt eine Eingabe.
§ 20 Abs. 5 wird nur für § 13a ausgewertet; die anderen dort genannten Bestimmungen
werden nicht modelliert.

@nicht-modelliert 20008847/p20/abs1: Betrifft die frühere Inkrafttretensregel zu § 8 Abs. 4.
@nicht-modelliert 20008847/p20/abs2: Allgemeine Inkrafttretensregel von 2014.
@nicht-modelliert 20008847/p20/abs3: Betrifft die Novelle 2017, nicht § 13a.
@nicht-modelliert 20008847/p20/abs4: Betrifft die Novelle 2022, nicht § 13a.
@nicht-modelliert 20008847/p20/abs6: Anderes Maßnahmenpaket der Novelle 2026.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13a Abs. 1, 4–6 und § 20 Abs. 5 FAGG | `vor_stichtag_nie_rechtzeitig`, `nicht_vor_fristende_nie_rechtzeitig`, `rechtzeitig_gdw_beides`, `bestaetigung_aendert_rechtzeitigkeit_nicht`, `rechtzeitig_trotz_bestaetigungsmaengel`, `fehlende_tatsachen_bleiben_offen`

namespace AustrianLawLean.FAGG.OnlineRuecktritt

open Grundlagen.Wertung (Wertung)

/-- Tatsachen zum hier abgegrenzten Anwendungsbereich des § 13a Abs. 1 und § 20 Abs. 5 FAGG.
    Ein fehlendes oder ungültiges Kalenderdatum wird nicht als Ausschluss gewertet.
    Fehlende Fakten sind nicht dasselbe wie verneinte Fakten.
    **Auslegung, nicht Wortlaut:** `ruecktrittsrecht` steht nicht im Wortlaut von Abs. 1; das Modell
    liest „für den Rücktritt vom Vertrag“ so, dass die Funktion nur bei bestehendem
    Rücktrittsrecht geschuldet ist. -/
structure Vertrag where
  abschlussdatum : Option Grundlagen.Datum
  ueberOnlineOberflaecheGeschlossen : Option Bool
  ruecktrittsrecht : Option Bool
  deriving Repr

private def bekannteTatsache (a : Option Bool) : Wertung :=
  match a with
  | none => .offen
  | some b => Wertung.ofBool b

/-- § 13a Abs. 1 iVm § 20 Abs. 5 FAGG: Ist die Online-Rücktrittsfunktion im modellierten
    Fall bereitzustellen? Ein feststehender Ausschluss geht einem offenen Merkmal vor.
    @key 20008847/p13a/abs1
    @key 20008847/p20/abs5 -/
def funktionGeschuldet (v : Vertrag) : Wertung :=
  let abStichtag :=
    match v.abschlussdatum with
    | none => Wertung.offen
    | some d =>
      if d.gueltig then Wertung.ofBool (!d.lt ⟨2026, 10, 1⟩) else Wertung.offen
  abStichtag.und
    ((bekannteTatsache v.ueberOnlineOberflaecheGeschlossen).und
      (bekannteTatsache v.ruecktrittsrecht))

/-- § 13a Abs. 2 FAGG: Rücktrittsfunktion gut lesbar mit „Vertrag widerrufen“ oder entsprechend eindeutig beschriftet, während der ganzen Rücktrittsfrist verfügbar, hervorgehoben und leicht zugänglich.
    `beschriftungEindeutig` ist die Wertung zur Formulierung.
    @key 20008847/p13a/abs2 -/
def abs2Erfuellt (beschriftungEindeutig : Wertung) (gutLesbar waehrendGanzerFrist hervorgehoben leichtZugaenglich : Bool) : Wertung :=
  beschriftungEindeutig.und (Wertung.ofBool (gutLesbar && waehrendGanzerFrist && hervorgehoben && leichtZugaenglich))

/-- § 13a Abs. 3 FAGG: Die Erklärung muss sich übermitteln lassen, und Name, Angaben zum Vertrag und das Kommunikationsmittel für die Eingangsbestätigung lassen sich ohne Weiteres angeben oder bestätigen.
    @key 20008847/p13a/abs3 -/
def abs3Erfuellt (versendenMoeglich name vertragsangaben kommunikationsmittel : Bool) : Bool :=
  versendenMoeglich && name && vertragsangaben && kommunikationsmittel

/-- § 13a Abs. 4 FAGG: Bestätigungsfunktion nach dem Ausfüllen, gut lesbar und ausschließlich mit „Widerruf bestätigen“ oder entsprechend eindeutig beschriftet.
    @key 20008847/p13a/abs4 -/
def abs4Erfuellt (beschriftungEindeutig : Wertung) (gutLesbar nachAusfuellenVerfuegbar : Bool) : Wertung :=
  beschriftungEindeutig.und (Wertung.ofBool (gutLesbar && nachAusfuellenVerfuegbar))

/-- § 13a Abs. 2 bis 4: je Merkmal erfüllt, fehlend und offen. -/
theorem fagg_funktion_gestaltung :
    abs2Erfuellt .ja true true true true = .ja ∧ abs2Erfuellt .offen true true true true = .offen ∧ abs2Erfuellt .nein true true true true = .nein ∧
    abs2Erfuellt .ja false true true true = .nein ∧ abs2Erfuellt .ja true false true true = .nein ∧ abs2Erfuellt .ja true true false true = .nein ∧ abs2Erfuellt .ja true true true false = .nein ∧
    abs3Erfuellt true true true true = true ∧ abs3Erfuellt false true true true = false ∧ abs3Erfuellt true false true true = false ∧ abs3Erfuellt true true false true = false ∧ abs3Erfuellt true true true false = false ∧
    abs4Erfuellt .ja true true = .ja ∧ abs4Erfuellt .offen true true = .offen ∧ abs4Erfuellt .ja false true = .nein ∧ abs4Erfuellt .ja true false = .nein ∧ abs4Erfuellt .nein true true = .nein := by
  decide

/-- Die Übermittlung der Online-Rücktrittserklärung, § 13a Abs. 4 FAGG: Modelliert ist nur das
    Ereignis der Übermittlung (durch die Bestätigungsfunktion), nicht die Gestaltung der Funktion
    (Kennzeichnung und Lesbarkeit: siehe `@nicht-modelliert` im Kopf).
    Der Zeitpunkt von Abgabe und Fristgrenze muss auf derselben Zeitachse liegen. -/
inductive OnlineAbgabe where
  | unbekannt
  | nichtAbgegeben
  | abgegeben (zeitpunkt : Option Nat)
  deriving Repr

/-- § 13a Abs. 6 FAGG: War die Online-Erklärung vor dem separat ermittelten Fristende abgegeben?
    Diese Teilfrage setzt einen Fall voraus, auf den § 13a anwendbar ist; erst
    `rechtzeitigImFall` verknüpft sie mit dem Anwendungsbereich.
    Bloßes Öffnen oder Ausfüllen des Formulars ist keine Abgabe.
    @key 20008847/p13a/abs6 -/
def onlineRechtzeitig (abgabe : OnlineAbgabe) (fristende : Option Nat) : Wertung :=
  match abgabe, fristende with
  | .nichtAbgegeben, _ => .nein
  | .abgegeben (some zeitpunkt), some grenze => Wertung.ofBool (decide (zeitpunkt < grenze))
  | _, _ => .offen

/-- Gesamtfall: Gilt das Rücktrittsrecht als rechtzeitig online ausgeübt? Ja nur, wenn die
    Rücktrittsfunktion nach Abs. 1 iVm § 20 Abs. 5 im Fall geschuldet ist **und** die Erklärung vor
    Fristende abgegeben wurde (Abs. 6). Ein feststehendes „nein“ in einem der Teile entscheidet.
    Die Eingangsbestätigung (Abs. 5) geht nicht ein. -/
def rechtzeitigImFall (v : Vertrag) (abgabe : OnlineAbgabe) (fristende : Option Nat) : Wertung :=
  (funktionGeschuldet v).und (onlineRechtzeitig abgabe fristende)

/-- Eingangsbestätigung des Unternehmers, § 13a Abs. 5 FAGG.
    Unverzüglichkeit ist eine getrennte, ausdrücklich zu treffende Wertung. -/
structure Bestaetigung where
  dauerhafterDatentraeger : Option Bool
  inhaltDerErklaerung : Option Bool
  datumUndUhrzeitDesEingangs : Option Bool
  unverzueglich : Wertung
  deriving Repr

/-- Mindestinhalt der Eingangsbestätigung nach § 13a Abs. 5 FAGG: versandt, auf dauerhaftem
    Datenträger, mit Inhalt der Erklärung sowie Datum und Uhrzeit des Eingangs, unverzüglich.
    „unter anderem“ im Wortlaut: weitere Angaben sind nicht geprüft.
    Gilt für einen Fall mit bestätigter Aktivierung der Bestätigungsfunktion. Keine Aussage über
    die Rechtzeitigkeit der Erklärung. Unbekannter Versand und feststehender Nichtversand
    bleiben getrennte Ergebnisse (`.offen` gegenüber `.nein`).
    @key 20008847/p13a/abs5 -/
def abs5Erfuellt (versandt : Option Bool) (b : Bestaetigung) : Wertung :=
  (bekannteTatsache versandt).und
    ((bekannteTatsache b.dauerhafterDatentraeger).und
      ((bekannteTatsache b.inhaltDerErklaerung).und
        ((bekannteTatsache b.datumUndUhrzeitDesEingangs).und b.unverzueglich)))

/-- Getrennte Ergebnisse der Absätze 6 und 5. -/
structure Ergebnis where
  /-- Abs. 6 im Gesamtfall (`rechtzeitigImFall`). -/
  rechtzeitig : Wertung
  /-- Abs. 5 (`abs5Erfuellt`), nur aussagekräftig bei feststehender Aktivierung. -/
  abs5 : Wertung
  deriving Repr, DecidableEq

/-- Beide Teilfragen zusammen, nach feststehender Aktivierung der Bestätigungsfunktion. -/
def pruefe (v : Vertrag) (abgabe : OnlineAbgabe) (fristende : Option Nat)
    (versandt : Option Bool) (b : Bestaetigung) : Ergebnis :=
  ⟨rechtzeitigImFall v abgabe fristende, abs5Erfuellt versandt b⟩

private theorem und_nein_rechts (a : Wertung) : a.und .nein = .nein := by cases a <;> rfl

/-- **Satz (Anwendungsbereich):** Ein gültig datierter Vertrag vor dem 1. Oktober 2026 ist nie
    rechtzeitig im Sinn von Abs. 6 – für jede Abgabe und jedes Fristende (§ 20 Abs. 5). -/
theorem vor_stichtag_nie_rechtzeitig (v : Vertrag) (d : Grundlagen.Datum)
    (abgabe : OnlineAbgabe) (fristende : Option Nat)
    (hd : v.abschlussdatum = some d) (hg : d.gueltig = true)
    (hv : d.lt ⟨2026, 10, 1⟩ = true) :
    rechtzeitigImFall v abgabe fristende = .nein := by
  unfold rechtzeitigImFall funktionGeschuldet
  simp [hd, hg, hv, Wertung.ofBool, Wertung.und]

/-- **Satz (Frist):** Nicht abgegeben oder nicht vor dem Fristende abgegeben (Gleichheit genügt
    nicht) ist nie rechtzeitig, für jeden Vertrag. -/
theorem nicht_vor_fristende_nie_rechtzeitig (v : Vertrag) (z g : Nat) (h : g ≤ z) :
    rechtzeitigImFall v (.abgegeben (some z)) (some g) = .nein ∧
    ∀ f, rechtzeitigImFall v .nichtAbgegeben f = .nein := by
  have hz : ¬ z < g := Nat.not_lt.mpr h
  refine ⟨?_, fun f => ?_⟩
  · unfold rechtzeitigImFall onlineRechtzeitig
    simp [hz, Wertung.ofBool]
    exact und_nein_rechts _
  · unfold rechtzeitigImFall onlineRechtzeitig
    exact und_nein_rechts _

/-- **Satz (Ja nur mit beidem):** Rechtzeitig ist der Gesamtfall genau dann, wenn die Funktion
    geschuldet und die Erklärung vor Fristende abgegeben ist. -/
theorem rechtzeitig_gdw_beides (v : Vertrag) (abgabe : OnlineAbgabe) (f : Option Nat) :
    rechtzeitigImFall v abgabe f = .ja ↔
      funktionGeschuldet v = .ja ∧ onlineRechtzeitig abgabe f = .ja := by
  unfold rechtzeitigImFall
  generalize funktionGeschuldet v = a
  generalize onlineRechtzeitig abgabe f = b
  cases a <;> cases b <;> simp [Wertung.und]

/-- **Satz (Abs. 5 beeinflusst Abs. 6 nicht):** Für alle Verträge, Abgaben, Fristenden und für
    alle Eingangsbestätigungen (jeder Versandstand, jeder Inhalt) bleibt die Rechtzeitigkeit gleich. -/
theorem bestaetigung_aendert_rechtzeitigkeit_nicht (v : Vertrag) (a : OnlineAbgabe)
    (f : Option Nat) (v₁ v₂ : Option Bool) (b₁ b₂ : Bestaetigung) :
    (pruefe v a f v₁ b₁).rechtzeitig = (pruefe v a f v₂ b₂).rechtzeitig := rfl

/-- **Satz:** Ist die Funktion geschuldet und die Erklärung vor Fristende abgegeben, so ist der
    Gesamtfall rechtzeitig, auch wenn die Eingangsbestätigung feststehend mangelhaft ist
    (Abs. 5 `.nein`): die beiden Ergebnisse sind `(.ja, .nein)`. -/
theorem rechtzeitig_trotz_bestaetigungsmaengel (v : Vertrag) (a : OnlineAbgabe)
    (f : Option Nat) (versandt : Option Bool) (b : Bestaetigung)
    (hv : funktionGeschuldet v = .ja) (ha : onlineRechtzeitig a f = .ja)
    (hb : abs5Erfuellt versandt b = .nein) :
    pruefe v a f versandt b = ⟨.ja, .nein⟩ := by
  have h : rechtzeitigImFall v a f = .ja := (rechtzeitig_gdw_beides v a f).mpr ⟨hv, ha⟩
  simp [pruefe, h, hb]

/-- Ja: Ein Fall im Anwendungsbereich mit Abgabe vor Fristende ist rechtzeitig. -/
theorem rechtzeitig_beispiel :
    rechtzeitigImFall ⟨some ⟨2026, 10, 1⟩, some true, some true⟩ (.abgegeben (some 59)) (some 60)
      = .ja := by decide

/-- Nein: Bei Abgabe am exklusiven Fristende greift Abs. 6 nicht. -/
theorem abgabe_am_fristende_nicht_rechtzeitig :
    onlineRechtzeitig (.abgegeben (some 60)) (some 60) = .nein := by decide

/-- Nein: Ein Abschluss per gewöhnlicher E-Mail, hier als nicht über eine
    Online-Benutzeroberfläche geschlossen vorausgesetzt, löst die Funktionspflicht nicht aus. -/
theorem email_ohne_onlineoberflaeche :
    funktionGeschuldet ⟨some ⟨2026, 10, 1⟩, some false, some true⟩ = .nein := by decide

/-- Test je Merkmal von `funktionGeschuldet` (Basis: Abschluss am 1. 10. 2026, online, mit
    Rücktrittsrecht = `.ja`): Abschlussdatum (vor/ab Stichtag/fehlend/ungültig), Online-Oberfläche
    und Rücktrittsrecht je `some true`, `some false`, `none`. -/
theorem funktion_je_merkmal :
    funktionGeschuldet ⟨some ⟨2026, 10, 1⟩, some true, some true⟩ = .ja ∧
    funktionGeschuldet ⟨some ⟨2026, 9, 30⟩, some true, some true⟩ = .nein ∧
    funktionGeschuldet ⟨none, some true, some true⟩ = .offen ∧
    funktionGeschuldet ⟨some ⟨2026, 9, 31⟩, some true, some true⟩ = .offen ∧
    funktionGeschuldet ⟨some ⟨2026, 10, 1⟩, some false, some true⟩ = .nein ∧
    funktionGeschuldet ⟨some ⟨2026, 10, 1⟩, none, some true⟩ = .offen ∧
    funktionGeschuldet ⟨some ⟨2026, 10, 1⟩, some true, some false⟩ = .nein ∧
    funktionGeschuldet ⟨some ⟨2026, 10, 1⟩, some true, none⟩ = .offen := by decide

/-- Feststehend schlägt offen: Jeder feststehende Ausschluss ergibt `.nein`, auch wenn die
    übrigen Merkmale unbekannt (`none`) oder das Datum ungültig sind. -/
theorem funktion_ausschluss_schlaegt_offen :
    funktionGeschuldet ⟨none, some false, none⟩ = .nein ∧
    funktionGeschuldet ⟨none, none, some false⟩ = .nein ∧
    funktionGeschuldet ⟨some ⟨2026, 9, 30⟩, none, none⟩ = .nein ∧
    funktionGeschuldet ⟨some ⟨2026, 9, 31⟩, some false, none⟩ = .nein ∧
    funktionGeschuldet ⟨some ⟨2026, 9, 31⟩, none, some false⟩ = .nein := by decide

/-- `abs5Erfuellt` je Pflichtfeld: alles erfüllt ergibt `.ja`; ist genau ein Pflichtfeld
    (Versand, dauerhafter Datenträger, Inhalt, Datum und Uhrzeit, Unverzüglichkeit) feststehend
    nicht erfüllt, ergibt das `.nein`. -/
theorem abs5_je_pflichtfeld_ja_und_nein :
    abs5Erfuellt (some true) ⟨some true, some true, some true, .ja⟩ = .ja ∧
    abs5Erfuellt (some false) ⟨some true, some true, some true, .ja⟩ = .nein ∧
    abs5Erfuellt (some true) ⟨some false, some true, some true, .ja⟩ = .nein ∧
    abs5Erfuellt (some true) ⟨some true, some false, some true, .ja⟩ = .nein ∧
    abs5Erfuellt (some true) ⟨some true, some true, some false, .ja⟩ = .nein ∧
    abs5Erfuellt (some true) ⟨some true, some true, some true, .nein⟩ = .nein := by decide

/-- `abs5Erfuellt`: Ist genau ein Pflichtfeld unbekannt, bleibt das Ergebnis offen; ein anderes,
    feststehend verneintes Pflichtfeld schlägt das Offene. -/
theorem abs5_offen_und_nein_schlaegt_offen :
    abs5Erfuellt none ⟨some true, some true, some true, .ja⟩ = .offen ∧
    abs5Erfuellt (some true) ⟨none, some true, some true, .ja⟩ = .offen ∧
    abs5Erfuellt (some true) ⟨some true, none, some true, .ja⟩ = .offen ∧
    abs5Erfuellt (some true) ⟨some true, some true, none, .ja⟩ = .offen ∧
    abs5Erfuellt (some true) ⟨some true, some true, some true, .offen⟩ = .offen ∧
    abs5Erfuellt none ⟨some false, some true, some true, .ja⟩ = .nein ∧
    abs5Erfuellt (some true) ⟨none, some true, some true, .nein⟩ = .nein := by decide

/-- Offen: Unbekanntes Abschlussdatum, Abgabeereignis, Abgabezeit oder unverifizierte
    Bestätigung sind nicht automatisch ein negatives Ergebnis. -/
theorem fehlende_tatsachen_bleiben_offen :
    funktionGeschuldet ⟨none, some true, some true⟩ = .offen ∧
    funktionGeschuldet ⟨some ⟨2026, 9, 31⟩, some true, some true⟩ = .offen ∧
    onlineRechtzeitig .unbekannt (some 60) = .offen ∧
    onlineRechtzeitig (.abgegeben none) (some 60) = .offen ∧
    abs5Erfuellt none ⟨some true, some true, some true, .ja⟩ = .offen := by decide

end AustrianLawLean.FAGG.OnlineRuecktritt
