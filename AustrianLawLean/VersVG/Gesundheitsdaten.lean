import AustrianLawLean.VersVG.Form

/-!
# Was der Versicherer über die Gesundheit wissen darf (§§ 11a bis 11d VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), geltende Fassung am 26. Dezember 2026, CC BY 4.0. § 11a (`NOR40200785`), § 11b (`NOR40200786`), § 11c (`NOR40200787`), § 11d (`NOR40168843`).

Der Versicherer darf Gesundheitsdaten nur verwenden, wenn es für den Vertrag oder einen Schaden unbedingt nötig ist.

* **Er fragt zuerst die Person selbst** oder sieht Unterlagen ein, die sie ihm gibt.
* **Beim Arzt oder Spital darf er nur mit ausdrücklicher Zustimmung nachfragen.** Eine allgemeine Zustimmung reicht nur bei einem konkreten Schaden und nur für Diagnose, Art und Dauer der Behandlung; er muss jede Abfrage ankündigen und 14 Tage warten, ob man widerspricht.
* **Gentests sind tabu.**
* **Wer sich für ein Gutachten untersuchen ließ,** darf es sehen. Eine Kopie gibt es gegen Ersatz der Kosten.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 11a bis 11d (Justiz, VwGH, VfGH), dazu Suche in den Entscheidungstexten. Zu §§ 11b und 11d nichts gefunden.

* **OGH 7 Ob 156/20x** (`ECLI:AT:OGH0002:2022:E130298`): Eine Klausel in den Bedingungen, nach der alle Ärzte zur Auskunft »gemäß § 11a VersVG« zu ermächtigen sind, ist unklar und unzulässig; der abgedruckte Gesetzestext im Anhang ändert daran nichts.
* **OGH RS0134054** (`ECLI:AT:OGH0002:2022:RS0134054`): Einsicht gibt es »ausschließlich« in Gutachten, »die aufgrund einer ärztlichen Untersuchung erstattet wurden«. In 7 Ob 72/22x (`ECLI:AT:OGH0002:2022:0070OB00072.22X.0629.000`) ging es um ein kriminaltechnisches Gutachten.
* **OGH RS0132188** (`ECLI:AT:OGH0002:2018:RS0132188`): Auch Urkunden, die andere veranlasst haben und die der Versicherer verwendet hat, muss er offenlegen.
* **OGH RS0115276** (`ECLI:AT:OGH0002:2001:RS0115276`): Er muss auch Kopien schicken; die Kosten trägt der Versicherte.

**Materialien:** 1553 BlgNR XVIII. GP zu § 11a: Das Recht auf Einsicht wurde geschaffen, weil der OGH es vorher abgelehnt hatte (7 Ob 7/92, **OGH RS0035011** (`ECLI:AT:OGH0002:1992:RS0035011`)).

## Befunde

* **Einmal zustimmen heißt nicht, für alles zustimmen** (`versvg_arztauskunft`): Trotz Zustimmung muss der Versicherer jede Abfrage ankündigen.
* **Schweigen gilt nach 14 Tagen als Einverständnis** (`versvg_arztauskunft`), aber nur, wenn die Zustimmung vorher in Ordnung war.
* **Bei der direkten Abrechnung der Krankenversicherung mit dem Spital** braucht es keine eigene Zustimmung für jede Angabe, sondern einen Auftrag (`versvg_direktverrechnung`). Man kann die Weitergabe jederzeit stoppen, muss dann aber vielleicht selbst zahlen.
* **Der Arbeitgeber bekommt nie etwas** ohne Zustimmung im Einzelfall (`versvg_weitergabe`).

## Auslegung

* **§ 11a Abs 1:** „unerläßlich“ ist mehr als nützlich; ob es zutrifft, ist Eingabe.
* **§ 11a Abs 2 Z 4:** Die 14 Tage beginnen mit der Verständigung. Entscheidend ist, wann der Widerspruch beim Versicherer einlangt. Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag (§ 903 ABGB). Ein späterer Widerspruch, der bis zum Tag der Abfrage einlangt, kann ein Widerruf der Zustimmung sein: `offen`. Kommt er erst nach der Abfrage, macht er sie nicht rückwirkend unerlaubt.
* **§ 11a Abs 2 Z 5:** Daten, die der Versicherer auf erlaubtem Weg erfahren hat, muss er mitteilen. Unterlässt er das, nennt das Gesetz keine Folge: `offen`. Nach einem Widerspruch (Art 21 DSGVO) kommt es auf eine Abwägung an: `offen`.
* **§ 11c Abs 1** nennt die Empfänger abschließend („nur an folgende Empfänger“). § 11d schließt andere private Gründe ausdrücklich aus.

## Zeitlicher Bereich

Die Funktionen gelten ab dem 25. Mai 2018 (§ 191c Abs 20). Ähnliche Regeln gab es seit 1995 (`NOR12037663`, `NOR12041198`, `NOR40138453`); für diese Zeit gibt es kein Ergebnis. Das Recht auf Einsicht in Gutachten steht seit 1995 im Gesetz.

## Nicht modelliert

* @nicht-modelliert p11b/abs1/satz2: Arzt oder Spital müssen vor dem Auftrag erklären, welche Daten weitergegeben werden und was ein Nein bedeutet.
* @nicht-modelliert p11b/abs1/satz3: Sie müssen auch sagen, dass man die Weitergabe jederzeit stoppen kann und dann vielleicht selbst zahlt.
* @nicht-modelliert p11b/abs3: Auch der Versicherer muss schon beim Abschluss deutlich darauf hinweisen.
* @nicht-modelliert p11d/t1/satz2: Nicht mehr nötige Daten sind sofort zu löschen, vor allem wenn kein Vertrag zustande kam.
* Strafen und Beschwerden nach der Datenschutz-Grundverordnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11a bis 11d VersVG (Gesundheitsdaten: Zweck, Auskunft von Ärzten mit Widerspruch binnen 14 Tagen, Direktverrechnung, Weitergabe, Einsicht in Gutachten), OGH 7 Ob 156/20x, RS0134054 | `versvg_gesundheitsdaten_zweck`, `versvg_gesundheitsdaten_quelle`, `versvg_arztauskunft`, `versvg_direktverrechnung`, `versvg_weitergabe`, `versvg_gutachten`

namespace AustrianLawLean.VersVG.Gesundheitsdaten

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Form (Abgabe formErfuellt)

/-! ## Zweck und Herkunft (§ 11a) -/

/-- Wofür der Versicherer die Daten will. -/
inductive Zweck where
  /-- Z 1: Ob und wie er einen Vertrag schließt oder ändert. -/
  | abschluss
  /-- Z 2: Verwaltung eines Vertrags. -/
  | verwaltung
  /-- Z 3: Ein Schaden oder anderer Anspruch. -/
  | anspruch
  /-- Etwas anderes, etwa Werbung. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 11a Abs 1:** Darf er Gesundheitsdaten dafür verwenden? `gentest`: Daten aus einer genetischen Analyse. `unerlaesslich`: ohne sie geht es nicht. Vor dem 25. Mai 2018: kein Ergebnis.
    * @key p11a/abs1/satz1
    * @key p11a/abs1/z1
    * @key p11a/abs1/z2
    * @key p11a/abs1/z3
    * @key p11a/abs1/s1/satz1
    * @key p11a/abs1/s1/satz2 -/
def darfVerwenden (tag : Datum) (z : Zweck) (unerlaesslich : Wertung) (gentest : Bool) : Option Wertung :=
  if Datum.lt tag ⟨2018, 5, 25⟩ then none
  else some (if gentest || z = .anderer then .nein else unerlaesslich)

/-- Allgemeine Zustimmung zu Auskünften von Ärzten und Spitälern (§ 11a Abs 2 Z 4). -/
structure Zustimmung where
  /-- Ausdrücklich, in einer eigenen Erklärung. -/
  eigeneErklaerung : Bool
  /-- In welcher Form. -/
  form : Abgabe
  /-- Vorher belehrt: über die Zustimmung im Einzelfall, die Folgen und den Widerruf. -/
  belehrt : Bool
  /-- Inzwischen widerrufen. -/
  widerrufen : Bool
  deriving DecidableEq, Repr

/-- Die einzelne Abfrage beim Arzt. -/
structure Abfrage where
  /-- Für einen konkreten Versicherungsfall. -/
  konkreterFall : Bool
  /-- Gefragt wird nur nach Diagnose, Art und Dauer der Behandlung, nicht nach mehr. -/
  nurDiagnoseUndBehandlung : Bool
  /-- Tag, an dem der Betroffene verständigt wurde, mit Daten, Zweck und Belehrung über den Widerspruch. `none`: gar nicht oder unvollständig. -/
  verstaendigt : Option Datum
  /-- Tag, an dem sein Widerspruch beim Versicherer einlangte. -/
  widerspruch : Option Datum
  /-- Tag der Abfrage. -/
  tag : Datum
  deriving DecidableEq, Repr

/-- **§ 11a Abs 2 Z 4:** Darf der Versicherer beim Arzt oder Spital nachfragen, ohne Zustimmung im Einzelfall?
    * @key p11a/abs2/z4 -/
def darfNachfragen (z : Zustimmung) (a : Abfrage) (k : Fristkalender) : Wertung :=
  if !a.konkreterFall || !a.nurDiagnoseUndBehandlung || !z.eigeneErklaerung || !z.belehrt || z.widerrufen then .nein
  else
    let frist : Wertung := match a.verstaendigt with
      | none => .nein
      | some v =>
        let ende := v.plusTage 14
        let ohneWiderspruch : Wertung := match a.widerspruch with
          | none => .ja
          | some w => if inFrist k ende w = .ja then .nein else if Datum.le w a.tag then .offen else .ja
        (inFrist k ende a.tag).nicht.und ohneWiderspruch
    (formErfuellt .geschrieben z.form).und frist

/-- Woher die Daten kommen. -/
inductive Quelle where
  /-- Z 1: Die Person selbst wurde gefragt, auch der Geschädigte. -/
  | befragung
  /-- Z 2: Unterlagen, die Kunde oder Geschädigter vorgelegt haben. -/
  | vorgelegt
  /-- Z 3: Auskunft eines Dritten. `einzelfall`: mit ausdrücklicher Einwilligung für diesen einen Fall. -/
  | dritte (einzelfall : Bool)
  /-- Z 4: Auskunft von Arzt oder Spital mit allgemeiner Zustimmung. -/
  | arzt (z : Zustimmung) (a : Abfrage)
  /-- Z 5: sonst bekannt geworden. `rechtmaessig`: auf erlaubte Weise. `mitgeteilt`: Der Betroffene wurde informiert. `widersprochen`: Er hat widersprochen. -/
  | bekannt (rechtmaessig mitgeteilt widersprochen : Bool)
  deriving DecidableEq, Repr

/-- **§ 11a Abs 2:** Ist das ein erlaubter Weg? Vor dem 25. Mai 2018: kein Ergebnis.
    * @key p11a/abs2 -/
def erlaubterWeg (tag : Datum) (q : Quelle) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt tag ⟨2018, 5, 25⟩ then none
  else some (match q with
    | .befragung | .vorgelegt => .ja
    | .dritte einzelfall => Wertung.ofBool einzelfall
    | .arzt z a => darfNachfragen z a k
    | .bekannt rechtmaessig mitgeteilt widersprochen => if !rechtmaessig then .nein else if !mitgeteilt || widersprochen then .offen else .ja)

/-! ## Direkte Abrechnung mit dem Spital (§ 11b) -/

/-- Was das Spital mitteilen könnte. -/
inductive Angabe where
  /-- Wer behandelt wird, sein Vertrag und warum er aufgenommen wurde. -/
  | aufnahme
  /-- Welche Behandlungen es gab, auch der Operationsbericht. -/
  | leistungen
  /-- Wie lange der Aufenthalt dauerte. -/
  | dauer
  /-- Entlassung oder Ende der Behandlung. -/
  | entlassung
  /-- Anderes, etwa frühere Krankheiten. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 11b Abs 1 Satz 1, Abs 2:** Darf der Versicherer diese Angabe beim Spital holen, ohne eigene Einwilligung? `krankheitskosten`: Es ist eine Krankheitskostenversicherung; nur für sie gilt § 11b. `auftrag`: Der Patient hat nach Belehrung die direkte Abrechnung beauftragt. `untersagt`: Er hat die Weitergabe inzwischen untersagt. `zurAbrechnung`: Es geht um die Abrechnung, sonst um die Zusage der Deckung.
    * @key p11b/abs1/satz1
    * @key p11b/abs2/satz1
    * @key p11b/abs2/z1
    * @key p11b/abs2/z2 -/
def direktHolen (krankheitskosten auftrag untersagt zurAbrechnung : Bool) (a : Angabe) : Bool :=
  krankheitskosten && auftrag && !untersagt && (match a with
    | .aufnahme => !zurAbrechnung
    | .leistungen | .dauer | .entlassung => zurAbrechnung
    | .anderes => false)

/-! ## Weitergabe und Einsicht (§§ 11c, 11d) -/

/-- An wen der Versicherer Daten weitergeben will. -/
inductive Empfaenger where
  /-- Z 1: Arzt, Spital. -/
  | gesundheitsdienst
  /-- Z 2: Sozialversicherung, Rückversicherer, Mitversicherer. -/
  | sozialOderRueckversicherer
  /-- Z 3: anderer Versicherer. `wirktMit`: Er ist an der Abwicklung dieses Falls beteiligt. -/
  | andererVersicherer (wirktMit : Bool)
  /-- Z 4: befugter Sachverständiger. -/
  | sachverstaendiger
  /-- Z 5: Vertreter des Betroffenen. -/
  | vertreter
  /-- Z 6: Gericht, Staatsanwaltschaft, Behörde, Schlichtungsstelle. -/
  | gerichtOderBehoerde
  /-- Jemand anderer, etwa der Arbeitgeber. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 11c Abs 1, § 11d Satz 1:** Darf der Versicherer Gesundheitsdaten an diesen Empfänger geben? `z`: Zweck nach § 11a Abs 1. `einzelfall`: Der Betroffene hat dieser einen Weitergabe ausdrücklich zugestimmt.
    * @key p11c/abs1
    * @key p11d/t1/satz1 -/
def darfWeitergeben (z : Zweck) (einzelfall : Bool) (e : Empfaenger) : Bool :=
  einzelfall || (z ≠ .anderer && (match e with
    | .andererVersicherer wirktMit => wirktMit
    | .sonstiger => false
    | _ => true))

/-- **§ 11c Abs 2 mit OGH RS0134054:** Muss der Versicherer Einsicht in ein Gutachten geben? `untersuchung`: Es beruht auf der ärztlichen Untersuchung eines Versicherten. `berechtigt`: Kunde oder Versicherter verlangt es. `einverstanden`: Die untersuchte Person ist einverstanden.
    * @key p11c/abs2/satz1 -/
def einsicht (untersuchung berechtigt einverstanden : Bool) : Bool := untersuchung && berechtigt && einverstanden

/-- **§ 11c Abs 2 Satz 2:** Muss er eine Kopie geben? Nur wer Einsicht verlangen kann und die Kosten ersetzt.
    * @key p11c/abs2/satz2 -/
def kopie (untersuchung berechtigt einverstanden kostenErsetzt : Bool) : Bool := einsicht untersuchung berechtigt einverstanden && kostenErsetzt

/-! ## Sätze -/

/-- **Nur was unbedingt nötig ist, nie für Werbung und nie ein Gentest.** -/
theorem versvg_gesundheitsdaten_zweck :
    let t : Datum := ⟨2026, 1, 1⟩
    darfVerwenden t .abschluss .ja false = some .ja ∧ darfVerwenden t .verwaltung .ja false = some .ja ∧
    darfVerwenden t .anspruch .nein false = some .nein ∧ darfVerwenden t .anspruch .offen false = some .offen ∧
    darfVerwenden t .anderer .ja false = some .nein ∧ darfVerwenden t .abschluss .ja true = some .nein ∧
    darfVerwenden ⟨2018, 5, 25⟩ .anspruch .ja false = some .ja ∧ darfVerwenden ⟨2018, 5, 24⟩ .anspruch .ja false = none := by
  decide

/-- **Fragen und Unterlagen sind immer erlaubt,** Auskünfte Dritter nur mit Einwilligung für den einen Fall. Was der Versicherer sonst auf erlaubte Weise erfährt, muss er mitteilen; was gilt, wenn er das versäumt, sagt das Gesetz nicht. -/
theorem versvg_gesundheitsdaten_quelle :
    let t : Datum := ⟨2026, 1, 1⟩
    erlaubterWeg t .befragung = some .ja ∧ erlaubterWeg t .vorgelegt = some .ja ∧
    erlaubterWeg t (.dritte true) = some .ja ∧ erlaubterWeg t (.dritte false) = some .nein ∧
    erlaubterWeg t (.bekannt true true false) = some .ja ∧ erlaubterWeg t (.bekannt true false false) = some .offen ∧
    erlaubterWeg t (.bekannt true true true) = some .offen ∧ erlaubterWeg t (.bekannt false true false) = some .nein ∧
    erlaubterWeg ⟨2018, 5, 25⟩ .befragung = some .ja ∧ erlaubterWeg ⟨2018, 5, 24⟩ .befragung = none := by
  decide

/-- **Verständigt am 2. November 2026: Der Versicherer darf den Arzt erst ab dem 17. November fragen,** und nur, wenn bis zum 16. kein Widerspruch da war. Ein Widerspruch am Tag nach der Abfrage ändert an ihr nichts mehr. Ohne eigene Zustimmung, ohne Ankündigung oder für mehr als Diagnose, Art und Dauer der Behandlung darf er es gar nicht. -/
theorem versvg_arztauskunft :
    let t : Datum := ⟨2026, 11, 17⟩; let z : Zustimmung := ⟨true, .text true, true, false⟩
    let a : Abfrage := ⟨true, true, some ⟨2026, 11, 2⟩, none, t⟩
    erlaubterWeg t (.arzt z a) = some .ja ∧
    erlaubterWeg t (.arzt z { a with nurDiagnoseUndBehandlung := false }) = some .nein ∧
    erlaubterWeg t (.arzt z { a with tag := ⟨2026, 11, 16⟩ }) = some .nein ∧
    erlaubterWeg t (.arzt z { a with verstaendigt := some ⟨2026, 11, 3⟩ }) = some .nein ∧
    erlaubterWeg t (.arzt z { a with verstaendigt := some ⟨2026, 11, 3⟩, tag := ⟨2026, 11, 18⟩ }) = some .ja ∧
    erlaubterWeg t (.arzt z { a with widerspruch := some ⟨2026, 11, 16⟩ }) = some .nein ∧
    erlaubterWeg t (.arzt z { a with widerspruch := some ⟨2026, 11, 17⟩ }) = some .offen ∧
    erlaubterWeg t (.arzt z { a with widerspruch := some ⟨2026, 11, 18⟩ }) = some .ja ∧
    erlaubterWeg t (.arzt z { a with verstaendigt := none }) = some .nein ∧
    erlaubterWeg t (.arzt z { a with konkreterFall := false }) = some .nein ∧
    erlaubterWeg t (.arzt { z with eigeneErklaerung := false } a) = some .nein ∧
    erlaubterWeg t (.arzt { z with belehrt := false } a) = some .nein ∧
    erlaubterWeg t (.arzt { z with widerrufen := true } a) = some .nein ∧
    erlaubterWeg t (.arzt { z with form := .muendlich } a) = some .nein := by
  decide +kernel

/-- **Für die Zusage nur der Grund der Aufnahme, für die Abrechnung nur die Behandlung.** Ohne Auftrag oder nach einem Nein gibt es nichts, und nie frühere Krankheiten. In der Unfall- oder Lebensversicherung gilt diese Regel nicht. -/
theorem versvg_direktverrechnung :
    direktHolen true true false false .aufnahme = true ∧ direktHolen true true false false .leistungen = false ∧
    direktHolen true true false true .leistungen = true ∧ direktHolen true true false true .dauer = true ∧
    direktHolen true true false true .entlassung = true ∧ direktHolen true true false true .aufnahme = false ∧
    direktHolen true true false true .anderes = false ∧ direktHolen true true false false .anderes = false ∧
    direktHolen true false false false .aufnahme = false ∧ direktHolen true true true false .aufnahme = false ∧
    direktHolen false true false false .aufnahme = false := by decide

/-- **An den Arbeitgeber geht nichts ohne Zustimmung,** an einen anderen Versicherer nur, wenn er am selben Fall mitwirkt. -/
theorem versvg_weitergabe :
    darfWeitergeben .anspruch false .sonstiger = false ∧ darfWeitergeben .anspruch true .sonstiger = true ∧
    darfWeitergeben .anspruch false (.andererVersicherer true) = true ∧ darfWeitergeben .anspruch false (.andererVersicherer false) = false ∧
    darfWeitergeben .anspruch false .gesundheitsdienst = true ∧ darfWeitergeben .anspruch false .sozialOderRueckversicherer = true ∧
    darfWeitergeben .anspruch false .sachverstaendiger = true ∧ darfWeitergeben .anspruch false .vertreter = true ∧
    darfWeitergeben .anspruch false .gerichtOderBehoerde = true ∧ darfWeitergeben .anderer false .sachverstaendiger = false := by decide

/-- **Einsicht in das ärztliche Gutachten,** wenn die untersuchte Person einverstanden ist; eine Kopie gegen Ersatz der Kosten. Ein Gutachten ohne Untersuchung, etwa über Brandspuren, muss der Versicherer nach § 11c nicht zeigen. -/
theorem versvg_gutachten :
    einsicht true true true = true ∧ einsicht false true true = false ∧ einsicht true true false = false ∧ einsicht true false true = false ∧
    kopie true true true true = true ∧ kopie true true true false = false ∧ kopie false true true true = false := by decide

end AustrianLawLean.VersVG.Gesundheitsdaten
