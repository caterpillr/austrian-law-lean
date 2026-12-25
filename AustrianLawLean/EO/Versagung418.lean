import AustrianLawLean.EO.Einstellung39
import AustrianLawLean.EO.Exekutionstitel1
import AustrianLawLean.EO.Vollstreckbarerklaerung403
import AustrianLawLean.ZPO.VersaeumungWiedereinsetzung
import AustrianLawLean.ZPO.Revisionsrekurs526
import AustrianLawLean.ZPO.Bevollmaechtigte34
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.AHG.Haftung

/-!
# Versagung der Vollstreckung ohne Vollstreckbarerklärung (§ 418 EO)

Ist für einen ausländischen Titel keine Vollstreckbarerklärung nötig, kann die verpflichtete Partei Versagungsgründe mit Einstellungsantrag geltend machen. Das Modul rechnet den Anwendungsbereich, die achtwöchige Frist mit ihren beiden Fällen eines späteren Beginns, die Angaben im Antrag, die Kosten und den weiteren Rekurs.

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 418 (`NOR40187936`).

Zitierte Normen außerhalb der Fassung: EO § 2 (`NOR40233489`, über `bedarf403`), § 39 Abs 5 (`NOR40237069`, über `kosten39`), § 58 (`NOR40237077`), § 78 (ZPO im Exekutionsverfahren), §§ 403 und 417 (`NOR40187933`, `NOR40233930`, über `Vollstreckbarerklaerung403.bedarf403`); ZPO (Gesetzesnummer `10001699`) § 125 (`NOR12020258`), § 126 Abs 2 (`NOR40138482`, über `tagesfristEnde`), § 146 (`NOR12020279`, Verschuldensgrade über `ZPO.VersaeumungWiedereinsetzung.Verschulden`), § 528 Abs 2 Z 2 (`NOR40273753`, über `revisionsrekursZ2_528`).

Zitate:
* **§ 418 EO:**
  * § 418 Abs 1: „Setzt die Bewilligung der Exekution aufgrund von ausländischen Exekutionstiteln nicht eine Vollstreckbarerklärung voraus, so kann die verpflichtete Partei Gründe, die der Vollstreckung im Inland entgegenstehen (Versagungsgründe), mit Einstellungsantrag geltend machen.“
  * § 418 Abs 2: „Die Einstellung nach Abs. 1 kann nur innerhalb von acht Wochen nach Zustellung der Exekutionsbewilligung beantragt werden.“
  * § 418 Abs 3 Satz 1: „Sofern Versagungsgründe auf Tatsachen beruhen, die erst nach Zustellung der Exekutionsbewilligung entstanden sind oder von denen die verpflichtete Partei durch ein unvorhergesehenes oder unabwendbares Ereignis ohne ihr Verschulden oder auf Grund eines minderen Grades des Versehens keine Kenntnis erlangt hat, beginnt die Frist mit dem Tag zu laufen, an dem die verpflichtete Partei von diesen Tatsachen Kenntnis erlangen konnte.“
  * § 418 Abs 3 Satz 2: „Die verpflichtete Partei hat diese Umstände in ihrem Einstellungsantrag anzuführen und die Mittel zu ihrer Glaubhaftmachung anzugeben.“
  * § 418 Abs 4: „Ein weiterer Rekurs gegen die Entscheidung, mit der über einen Rekurs gegen die Entscheidung über die Versagung der Vollstreckung oder Abweisung eines solchen Antrags entschieden wird, ist nicht deshalb unzulässig, weil das Gericht zweiter Instanz die angefochtene Entscheidung zur Gänze bestätigt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text: § 418 (1 Treffer, gelesen). Nicht abgefragt: VwGH und VfGH.

* § 418, OGH **RS0132903** (`ECLI:AT:OGH0002:2019:RS0132903`, 3Ob174/19p; 3Ob41/20f (3Ob42/20b); 3Ob65/20k; 3Ob137/20y; 3Ob169/20d; 3Ob120/25f; 3Ob100/25i; 3Ob126/25p; 3Ob11/26b; 3Ob17/26k; 3Ob101/26p (3Ob102/26k); 3Ob46/26z (3Ob47/26x); 3Ob167/26v; 2026-10-28): »Von § 528 Abs 2 Z 2 ZPO iVm § 78 EO macht die EO nur in den Fällen des § 402 Abs 1 letzter Satz (Entscheidung im Provisorialverfahren), § 411 Abs 4 EO (Erteilung oder Versagung der Vollstreckbarerklärung eines ausländischen Exekutionstitels) und § 418 Abs 4 EO (Entscheidungen über den Antrag auf Versagung der Vollstreckung) eine Ausnahme. Wegen des generellen Verweises in § 88 Abs 2 EO auf das GBG gilt das nach der Rechtsprechung auch für die zwangsweise Pfandrechtsbegründung (so schon 3 Ob 43/18x).« Einordnung: Bestätigt, dass Abs 4 die Ausnahme von § 528 Abs 2 Z 2 ZPO ist (`revisionsrekurs418`).

## Spannungen

Keine.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ein Akt einer dem Inland unterstellten Behörde im Ausland (§ 2 Abs 1) ist im Ausland errichtet, steht aber einem inländischen gleich: ob er ein ‚ausländischer Exekutionstitel‘ im Sinn des Abs 1 ist, sagt der Text nicht; `anwendbar418` gibt dort 'offen'.
* Entstehen die Tatsachen am Tag der Zustellung, bleibt offen, ob das ‚erst nach Zustellung‘ war: Das Modell rechnet in Tagen. `beginn418` gibt beide Beginne.
* Liegt der Tag, an dem die Partei die Tatsachen kennen konnte, vor der Zustellung der Exekutionsbewilligung, begönne die Frist nach Abs 3 früher als nach Abs 2; `beginn418` rechnet beide Beginne, das Ergebnis ist bei Abweichung 'offen'.
* Ob die Zurückweisung des Antrags aus formellen Gründen unter ‚Abweisung eines solchen Antrags‘ fällt, sagt Abs 4 nicht; der Rechtssatz spricht von Entscheidungen über den Antrag und entscheidet das nicht.
* § 39 Abs 1 EO nennt keinen Versagungsgrund: Der Einstellungsgrund steht in § 418 selbst.
* Abs 2 sagt, bis wann beantragt werden kann; einen Antrag vor der Zustellung nennt er nicht ('offen').

## Befunde

* **Befund:** Beim Einstellungsantrag ist für das Frühjahr 2020 nicht entschieden, ob die acht Wochen neu liefen oder nur pausierten; dazwischen heißt die Antwort `offen` (`rechtzeitig418_fruehjahr2020`).
* Der Anwendungsbereich des § 418 deckt sich mit den Akten, die nach §§ 403 und 417 keine Vollstreckbarerklärung brauchen: Für jeden Urheber und jeden Akt ist § 418 genau dann nicht ‚nicht geregelt‘, wenn `bedarf403` den Bedarf verneint (`anwendbar418_wie_403`).
* Auch ein unverschuldetes oder leicht verschuldetes Unwissen verschiebt den Beginn nur, wenn ein unvorhergesehenes oder unabwendbares Ereignis die Kenntnis verhindert hat; bei höherem Verschulden bleibt es bei der Zustellung (`beginn418_verschulden`).
* Endet die achtwöchige Frist am 25. Dezember, ist der Antrag bis 28. Dezember möglich (`rechtzeitig418_feiertag`).
* Gegen die vollständig bestätigende Rekursentscheidung über Versagung oder Abweisung ist der Revisionsrekurs nicht schon deshalb ausgeschlossen (`revisionsrekurs418_bestaetigt`).

**Annahmen:**
* **Übergangsrecht:** Die Gesamtreform 2021 hat diese Bestimmungen im Wortlaut nicht geändert, der Stichtag des § 502 Abs 1 EO (`Uebergang502`) ändert das Ergebnis also nicht. Angenommen ist, dass die Exekution nach dem 1. Jänner 2017 bewilligt wird (§ 498 Abs 3 EO).
* Die Frist läuft über § 125 Abs 1 und 2 ZPO (der Tag, mit dem sie beginnt, zählt nicht mit; acht Wochen sind 56 Tage) und ist eine Frist für eine Handlung im Verfahren: § 126 Abs 2 ZPO über § 78 EO verschiebt ihr Ende (`fristEnde418`). Die Fristen des Exekutionsverfahrens sind unerstreckbar, und eine Wiedereinsetzung findet nicht statt (`Saeumnis55a.wiedereinsetzung58`); Abs 3 ist der eigene Weg.
* Ob ein Titel eine Vollstreckbarerklärung voraussetzt, rechnet `Vollstreckbarerklaerung403.bedarf403` (§§ 2, 403 und 417 EO). Akte supranationaler Organisationen, denen Österreich angehört, zählen daher auch dann als ausländische, wenn sie im Inland errichtet sind.
* Ob ein Versagungsgrund vorliegt, ist Wertung; ein Ereignis des Abs 3 ebenso.
* Für das Frühjahr 2020 ist nicht entschieden, ob der Antrag eine unterbrochene Frist wahrt (§ 1 1. COVID-19-JuBG, als Antrag in einem laufenden Verfahren die nähere Lesart) oder nach § 2 (‚ein Antrag zu erheben‘) nur gehemmt war; `rechtzeitig418` sagt zwischen den beiden Enden `offen`.

## Mutationstest

Nachlauf 25. Dezember 2026 (Fristen im Frühjahr 2020, nur die geänderten Definitionen, `-j 1`): `fristEnde418Gehemmt`, `rechtzeitig418`: 19 Mutanten, 13 gültig, 12 getötet, 1 überlebt, 6 ungültig. Der Überlebende ändert den Karfreitag-Schalter, der bei `zpo126` keine Wirkung hat (gleichwertig).

Lauf am 22. Dezember 2026, nach dem Review (`-j 2`, Verzeichnis `~/scratch/mut/eo/Versagung418/`): 48 Mutanten, 34 gültig, 29 getötet, 5 überlebt, 14 ungültig (Fehler in einer Definition). Alle fünf Überlebenden sind gleichwertig: in `beginn418` vertauschte Glieder des Kleene-‚und‘ (kommutativ) und dreimal ‚≤‘ statt ‚<‘ zwischen Kenntnistag und Zustellung (bei Gleichheit sind beide Tage derselbe); in `fristEnde418` vertauschte Summanden von `ZPO.Bevollmaechtigte34.tagesfristEnde`. `revisionsrekurs418_bestaetigt` hat keinen Werkzeug-Mutanten (konstante Zweige); dafür zwei Handmutanten, beide getötet. Vier weitere zu `anwendbar418` und `beginn418`, darunter einer gegen `anwendbar418_wie_403`, sind ebenfalls getötet.

## Nicht modelliert

Alle Stellen des § 418 sind durch `@key` belegt. Welche Gründe der Vollstreckung im Inland entgegenstehen, sagt § 418 nicht (Unionsrecht und völkerrechtliche Vereinbarungen sind hier nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 418 EO, OGH RS0132903 | `anwendbar418_wie_403`, `beginn418_verschulden`, `revisionsrekurs418_bestaetigt`

namespace AustrianLawLean.EO.Versagung418

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Bevollmaechtigte34 (tagesfristEnde)
open AustrianLawLean.ZPO.VersaeumungWiedereinsetzung (Verschulden)
open AustrianLawLean.ZPO.Revisionsrekurs526 (lage528Muster revisionsrekursZ2_528)
open AustrianLawLean.EO.Exekutionstitel1 (Akt1)
open AustrianLawLean.EO.Vollstreckbarerklaerung403 (Urheber403 bedarf403)
open AustrianLawLean.EO.Einstellung39 (kosten39)
open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

/-! ## Anwendungsbereich (Abs 1) -/

/-- **§ 418 Abs 1 mit §§ 2, 403 und 417:** Ist der Titel ein ausländischer, dessen Vollstreckung keine Vollstreckbarerklärung voraussetzt? Verneint `bedarf403` den Bedarf, `besteht`, auch bei Akten supranationaler Organisationen, die § 417 gleichstellt. Akt einer dem Inland unterstellten Behörde im Ausland, den § 2 Abs 1 gleichstellt: offen (Wortlautfrage). Inländische Titel und solche, die eine Vollstreckbarerklärung brauchen: nicht geregelt (Abs 1 ist kein Ausschluss).
    * @key 10001700/p418/abs1 -/
def anwendbar418 (u : Urheber403) (a : Akt1) : Ausgang :=
  if bedarf403 u a = .ausgeschlossen then
    if u = .staatlich .auslandUnterInlaendischerBehoerde then .offen else .besteht
  else .nichtGeregelt

/-! ## Die Frist (Abs 2 und 3) -/

/-- Worauf die Versagungsgründe beruhen (§ 418 Abs 3 Satz 1). -/
inductive Tatsachen418 where
  /-- Auf Tatsachen, für die Abs 3 nicht angerufen wird. -/
  | schonBekannt
  /-- Auf Tatsachen, die an dem Tag `entstehung` entstanden sind; die Partei konnte sie am Tag `kenntnisMoeglich` kennen. -/
  | entstanden (entstehung kenntnisMoeglich : KalenderTag)
  /-- Auf Tatsachen, von denen die Partei keine Kenntnis erlangt hat, weil ein Ereignis (Wertung: unvorhergesehen oder unabwendbar) sie verhinderte, mit dem Grad ihres Verschuldens; sie konnte sie am Tag `kenntnisMoeglich` kennen. -/
  | unbekannt (ereignis : Wertung) (verschulden : Verschulden) (kenntnisMoeglich : KalenderTag)

/-- **§ 418 Abs 3 Satz 1:** Der Grad des Verschuldens, bei dem das Unwissen den Beginn verschiebt: ohne Verschulden und bei minderem Grad des Versehens.
    * @key 10001700/p418/abs3/satz1 -/
def verschuldenTraegt418 : Verschulden → Wertung
  | .keines => .ja
  | .mindererGradDesVersehens => .ja
  | .hoehererGrad => .nein

/-- **§ 418 Abs 2 und 3 Satz 1:** Die möglichen Fristbeginne (früherer, späterer Tag). Ohne Abs 3 beide die Zustellung. Bei später entstandenen Tatsachen der Tag, an dem die Partei sie kennen konnte; sind sie vor der Zustellung entstanden, die Zustellung; am Tag der Zustellung entstanden, beide Tage (die Reihenfolge am selben Tag ist offen). Beim unverschuldeten Unwissen ebenso; ist die Voraussetzung offen oder liegt der Tag vor der Zustellung, beide Tage. Kenntnis vor der Entstehung: `none`.
    * @key 10001700/p418/abs2
    * @key 10001700/p418/abs3/satz1 -/
def beginn418 (zustellung : KalenderTag) : Tatsachen418 → Option (KalenderTag × KalenderTag)
  | .schonBekannt => some (zustellung, zustellung)
  | .entstanden e k =>
    if k.val.toTag < e.val.toTag then none
    else if e.val.toTag < zustellung.val.toTag then some (zustellung, zustellung)
    else if e.val.toTag = zustellung.val.toTag then some (zustellung, k)
    else some (k, k)
  | .unbekannt ereignis v k =>
    match Wertung.und ereignis (verschuldenTraegt418 v) with
    | .nein => some (zustellung, zustellung)
    | w =>
      let fruehest := if k.val.toTag < zustellung.val.toTag then k else zustellung
      let spaetest := if k.val.toTag < zustellung.val.toTag then zustellung else k
      match w with
      | .ja => if k.val.toTag < zustellung.val.toTag then some (fruehest, spaetest) else some (k, k)
      | _ => some (fruehest, spaetest)

/-- **§ 418 Abs 2 mit § 126 Abs 2 ZPO:** Der letzte Tag der acht Wochen (56 Tage) ab dem Beginn.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert). Das ist das spätere der beiden möglichen Enden: Ob der Einstellungsantrag nach § 1 eine unterbrochene verfahrensrechtliche Frist wahrt oder nach § 2 (‚ein Antrag zu erheben‘) nur gehemmt war, ist nicht entschieden; das frühere gibt `fristEnde418Gehemmt`, das Urteil `rechtzeitig418`.
    * @key 10001700/p418/abs2
    * @key 20011087/p1/abs1 -/
def fristEnde418 (k : Fristkalender) (beginn : KalenderTag) : Tag :=
  letzterTag (fun a => tagesfristEnde k a 56) beginn.val.toTag

/-- **§ 418 Abs 2 mit § 2 1. COVID-19-JuBG:** Letzter Tag, wäre die Frist im Frühjahr 2020 nur gehemmt worden: Die Tage vom 22. März bis 30. April 2020, in die sie reicht, sind nicht eingerechnet (`AHG.Haftung.covidTage`); dann Verschiebung nach § 126 Abs 2 ZPO.
    * @key 10001700/p418/abs2
    * @key 20011087/p2 -/
def fristEnde418Gehemmt (k : Fristkalender) (beginn : KalenderTag) : Tag :=
  let a := beginn.val.toTag
  tagesfristEnde k a (56 + AHG.Haftung.covidTage .zpo126 k true false a (a + 56))

/-- **§ 418 Abs 2:** Ist die Einstellung wegen Verspätung ausgeschlossen (‚nur innerhalb‘)? Bis zum Ende bei bloßer Hemmung (`fristEnde418Gehemmt`) nicht geregelt, nach dem Ende nach § 1 (`fristEnde418`) `ausgeschlossen`, dazwischen `offen`; weichen die beiden möglichen Beginne ab, `offen`; vor der Zustellung `offen`. Unmögliche Kenntnis: `none`.
    * @key 10001700/p418/abs2
    * @key 10001700/p418/abs3/satz1 -/
def rechtzeitig418 (k : Fristkalender) (zustellung einbringung : KalenderTag) (t : Tatsachen418) : Option Ausgang :=
  (beginn418 zustellung t).map (fun (a, b) =>
    let x (beg : KalenderTag) : Ausgang :=
      if einbringung.val.toTag ≤ fristEnde418Gehemmt k beg then .nichtGeregelt
      else if einbringung.val.toTag ≤ fristEnde418 k beg then .offen
      else .ausgeschlossen
    if einbringung.val.toTag < zustellung.val.toTag then .offen
    else if x a = x b then x a else .offen)

/-- **§ 418 Abs 1 bis 3:** Steht der Partei der Einstellungsantrag mit dem Versagungsgrund zu? Nur im Anwendungsbereich des Abs 1 und mit einem Grund (Wertung `grund`); die Verspätung nach Abs 2 schließt aus. Ohne Anwendungsbereich oder Grund nicht geregelt. Ist der Anwendungsbereich offen, bleibt alles offen (die Frist gilt nur in ihm); ist nur der Grund offen, bleibt es offen, außer die Frist ist versäumt.
    * @key 10001700/p418/abs1
    * @key 10001700/p418/abs2 -/
def antrag418 (k : Fristkalender) (u : Urheber403) (a : Akt1) (grund : Wertung) (zustellung einbringung : KalenderTag)
    (t : Tatsachen418) : Option Ausgang :=
  (rechtzeitig418 k zustellung einbringung t).map (fun frist =>
    let bereich := anwendbar418 u a
    if bereich = .nichtGeregelt then .nichtGeregelt
    else match grund with
      | .nein => .nichtGeregelt
      | g =>
        if bereich = .offen then .offen
        else if frist = .ausgeschlossen then .ausgeschlossen
        else if frist = .offen ∨ g = .offen then .offen
        else .besteht)

/-- **§ 418 Abs 3 Satz 2:** Trifft die Partei die Pflicht, die Umstände des Abs 3 anzuführen und die Mittel der Glaubhaftmachung anzugeben? Wenn sie sich auf Abs 3 beruft. Eine Rechtsfolge des Unterlassens nennt der Text nicht.
    * @key 10001700/p418/abs3/satz2 -/
def angabenPflicht418 (beruftSichAufAbs3 : Bool) : Ausgang :=
  if beruftSichAufAbs3 then .besteht else .nichtGeregelt

/-! ## Kosten und weiterer Rekurs -/

/-- **§ 39 Abs 5 auf die Einstellung nach § 418:** Gebührt dem betreibenden Gläubiger für seine Äußerung zum Antrag Kostenersatz? Die Einstellung nach § 418 erfolgt auf Antrag des Verpflichteten; wird eingestellt, keiner (`kosten39`). Eine Folgerung: § 418 nennt die Kosten nicht.
    * Keine Stelle des § 418; Verbindung zu § 39 Abs 5. -/
def kosten418 (eingestellt : Bool) : Ausgang := kosten39 true eingestellt

/-- Die Entscheidung erster Instanz über den Antrag (§ 418 Abs 4). -/
inductive Entscheidung418 where
  /-- Die Versagung der Vollstreckung. -/
  | versagung
  /-- Die Abweisung des Antrags. -/
  | abweisung
  /-- Die Zurückweisung aus formellen Gründen. -/
  | zurueckweisung
  /-- Eine andere Entscheidung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 418 Abs 4 mit § 528 Abs 2 Z 2 ZPO:** Ist der weitere Rekurs gegen die Rekursentscheidung wegen der vollständigen Bestätigung ausgeschlossen? Bei Versagung und Abweisung nicht deshalb (nicht geregelt: die übrigen Schranken gelten); sonst rechnet `revisionsrekursZ2_528`, bei der Zurückweisung mit offener Ausnahme.
    * @key 10001700/p418/abs4 -/
def revisionsrekurs418 (e : Entscheidung418) (zurGaenzeBestaetigt : Wertung) : Ausgang :=
  match e with
  | .versagung => .nichtGeregelt
  | .abweisung => .nichtGeregelt
  | .zurueckweisung =>
    revisionsrekursZ2_528 { lage528Muster with zurGaenzeBestaetigt := zurGaenzeBestaetigt, klageAusFormellenGruendenZurueckgewiesen := .offen }
  | .sonstige =>
    revisionsrekursZ2_528 { lage528Muster with zurGaenzeBestaetigt := zurGaenzeBestaetigt }

/-! ## Sätze -/

theorem anwendbar418_beispiele :
    anwendbar418 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) = .besteht ∧
    anwendbar418 (.staatlich .auslandUnterInlaendischerBehoerde) (.zahlungsbefehl .ja) = .offen ∧
    anwendbar418 (.staatlich .auslandUnterInlaendischerBehoerde) .bescheidDesVersicherungstraegers = .nichtGeregelt ∧
    anwendbar418 (.staatlich .inland) (.zahlungsbefehl .ja) = .nichtGeregelt ∧
    anwendbar418 (.staatlich .auslandSonst) (.zahlungsbefehl .ja) = .nichtGeregelt ∧
    anwendbar418 (.supranational true true true) (.zahlungsbefehl .ja) = .besteht ∧
    anwendbar418 (.supranational true true false) (.zahlungsbefehl .ja) = .nichtGeregelt ∧
    anwendbar418 (.supranational false true true) (.zahlungsbefehl .ja) = .nichtGeregelt ∧
    anwendbar418 (.supranational false false true) (.zahlungsbefehl .ja) = .besteht := by decide

/-- **§ 418 Abs 1 mit §§ 403 und 417:** § 418 greift (sicher oder offen) genau bei den Akten, die keine Vollstreckbarerklärung brauchen. -/
theorem anwendbar418_wie_403 (u : Urheber403) (a : Akt1) :
    anwendbar418 u a ≠ .nichtGeregelt ↔ bedarf403 u a = .ausgeschlossen := by
  unfold anwendbar418
  split
  · split <;> simp_all
  · simp_all

theorem verschuldenTraegt418_beispiele :
    verschuldenTraegt418 .keines = .ja ∧ verschuldenTraegt418 .mindererGradDesVersehens = .ja ∧
    verschuldenTraegt418 .hoehererGrad = .nein := by decide

/-- Zustellung 1. Oktober 2026, Kenntnis möglich 20. Oktober: Ohne Verschulden und bei minderem Versehen beginnt die Frist am 20. Oktober, bei höherem bei der Zustellung. Ist das Ereignis offen, beide. -/
theorem beginn418_verschulden :
    (beginn418 (kt 2026 10 1) (.unbekannt .ja .keines (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (20, 20) ∧
    (beginn418 (kt 2026 10 1) (.unbekannt .ja .mindererGradDesVersehens (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (20, 20) ∧
    (beginn418 (kt 2026 10 1) (.unbekannt .ja .hoehererGrad (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (1, 1) ∧
    (beginn418 (kt 2026 10 1) (.unbekannt .nein .keines (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (1, 1) ∧
    (beginn418 (kt 2026 10 1) (.unbekannt .offen .keines (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (1, 20) ∧
    (beginn418 (kt 2026 10 20) (.unbekannt .ja .keines (kt 2026 10 1))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (1, 20) := by decide

/-- Später entstandene Tatsachen: Beginn am Tag der möglichen Kenntnis, bei am Tag der Zustellung entstandenen beide Tage, bei früher entstandenen die Zustellung; Kenntnis vor der Entstehung ist unmöglich. -/
theorem beginn418_entstanden :
    (beginn418 (kt 2026 10 1) (.entstanden (kt 2026 10 2) (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (20, 20) ∧
    (beginn418 (kt 2026 10 1) (.entstanden (kt 2026 10 1) (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (1, 20) ∧
    (beginn418 (kt 2026 10 2) (.entstanden (kt 2026 10 1) (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (2, 2) ∧
    (beginn418 (kt 2026 10 1) (.entstanden (kt 2026 10 20) (kt 2026 10 20))).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (20, 20) ∧
    beginn418 (kt 2026 10 1) (.entstanden (kt 2026 10 20) (kt 2026 10 19)) = none ∧
    (beginn418 (kt 2026 10 1) .schonBekannt).map (fun p => (p.1.val.tag, p.2.val.tag)) = some (1, 1) := by decide

/-- Zustellung 30. Oktober 2026: Der 56. Tag ist der 25. Dezember; die Frist endet am 28. Dezember. -/
theorem rechtzeitig418_feiertag :
    rechtzeitig418 kalender2026 (kt 2026 10 30) (kt 2026 12 28) .schonBekannt = some .nichtGeregelt ∧
    rechtzeitig418 kalender2026 (kt 2026 10 30) (kt 2026 12 29) .schonBekannt = some .ausgeschlossen := by decide

/-- **§ 418 Abs 3 Satz 1 (am Tag der Zustellung entstanden):** Zustellung 1. Oktober 2026, Kenntnis möglich 20. Oktober. Bis 26. November ist der Antrag nach beiden Beginnen möglich, danach offen, ab 16. Dezember nach beiden verspätet. War die Tatsache schon am Vortag entstanden, ist er ab 27. November verspätet. -/
theorem rechtzeitig418_zustellungstag :
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 11 26) (.entstanden (kt 2026 10 1) (kt 2026 10 20)) = some .nichtGeregelt ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 11 27) (.entstanden (kt 2026 10 1) (kt 2026 10 20)) = some .offen ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 12 15) (.entstanden (kt 2026 10 1) (kt 2026 10 20)) = some .offen ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 12 16) (.entstanden (kt 2026 10 1) (kt 2026 10 20)) = some .ausgeschlossen ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 11 27) (.entstanden (kt 2026 9 30) (kt 2026 10 20)) = some .ausgeschlossen := by decide

/-- Zustellung 1. Oktober 2026: Der letzte Tag ist der 26. November; vor der Zustellung offen. -/
theorem rechtzeitig418_grenze :
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 11 26) .schonBekannt = some .nichtGeregelt ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 11 27) .schonBekannt = some .ausgeschlossen ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 10 1) .schonBekannt = some .nichtGeregelt ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 9 30) .schonBekannt = some .offen ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 11 27) (.entstanden (kt 2026 10 5) (kt 2026 10 5)) = some .nichtGeregelt ∧
    rechtzeitig418 kalender2026 (kt 2026 10 1) (kt 2026 12 1) (.unbekannt .offen .keines (kt 2026 10 20)) = some .offen := by decide

theorem antrag418_beispiele :
    antrag418 kalender2026 (.supranational true true true) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 11 26) .schonBekannt = some .besteht ∧
    antrag418 kalender2026 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 11 26) .schonBekannt = some .besteht ∧
    antrag418 kalender2026 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 11 27) .schonBekannt = some .ausgeschlossen ∧
    antrag418 kalender2026 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) .nein (kt 2026 10 1) (kt 2026 11 27) .schonBekannt = some .nichtGeregelt ∧
    antrag418 kalender2026 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) .offen (kt 2026 10 1) (kt 2026 11 26) .schonBekannt = some .offen ∧
    antrag418 kalender2026 (.staatlich .auslandUnterInlaendischerBehoerde) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 11 26) .schonBekannt = some .offen ∧
    antrag418 kalender2026 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 9 30) .schonBekannt = some .offen ∧
    antrag418 kalender2026 (.staatlich .auslandUnterInlaendischerBehoerde) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 11 27) .schonBekannt = some .offen ∧
    antrag418 kalender2026 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) .offen (kt 2026 10 1) (kt 2026 11 27) .schonBekannt = some .ausgeschlossen ∧
    antrag418 kalender2026 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 9 30) (.unbekannt .offen .keines (kt 2026 10 20)) = some .offen ∧
    antrag418 kalender2026 (.staatlich .inland) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 11 26) .schonBekannt = some .nichtGeregelt ∧
    antrag418 kalender2026 (.staatlich .auslandOhneVollstreckbarerklaerung) (.zahlungsbefehl .ja) .ja (kt 2026 10 1) (kt 2026 11 26) (.entstanden (kt 2026 10 20) (kt 2026 10 19)) = none := by decide

theorem angabenPflicht418_beispiele :
    angabenPflicht418 true = .besteht ∧ angabenPflicht418 false = .nichtGeregelt := by decide

theorem kosten418_beispiele : kosten418 true = .ausgeschlossen ∧ kosten418 false = .nichtGeregelt := by decide

/-- Versagung und Abweisung sind nie wegen der Bestätigung ausgeschlossen. -/
theorem revisionsrekurs418_bestaetigt (w : Wertung) :
    revisionsrekurs418 .versagung w = .nichtGeregelt ∧ revisionsrekurs418 .abweisung w = .nichtGeregelt := by
  cases w <;> exact ⟨rfl, rfl⟩

theorem revisionsrekurs418_uebrige :
    revisionsrekurs418 .sonstige .ja = .ausgeschlossen ∧ revisionsrekurs418 .sonstige .nein = .nichtGeregelt ∧
    revisionsrekurs418 .zurueckweisung .ja = .offen ∧ revisionsrekurs418 .zurueckweisung .nein = .nichtGeregelt := by decide

/-- **Frühjahr 2020, acht Wochen nach § 418 Abs 2:** Beginn 24. 1.: 20. 3. (abgelaufen); Beginn 27. 1. und 30. 4.: 26. 6. -/
theorem fristEnde418_fruehjahr2020 :
    fristEnde418 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 24) = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    fristEnde418 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 27) = (AustrianLawLean.AVG.Fristen.tagNr 2020 6 26) ∧
    fristEnde418 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 4 30) = (AustrianLawLean.AVG.Fristen.tagNr 2020 6 26) := by decide +kernel

/-- **Frühjahr 2020, § 418 Abs 2 bei beiden Einordnungen:** Beginn 27. 1.: bei Hemmung Ende 4. 5., nach § 1 bis 26. 6.; dazwischen offen. Beginn 10. 4.: 26. 6. in beiden. Beginn 24. 1.: am 20. 3. abgelaufen. -/
theorem rechtzeitig418_fruehjahr2020 :
    fristEnde418Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 27) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) ∧
    rechtzeitig418 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 27) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 5 4) .schonBekannt = some .nichtGeregelt ∧
    rechtzeitig418 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 27) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 5 5) .schonBekannt = some .offen ∧
    rechtzeitig418 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 27) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 6 26) .schonBekannt = some .offen ∧
    rechtzeitig418 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 27) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 6 27) .schonBekannt = some .ausgeschlossen ∧
    fristEnde418Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 4 10) = (AustrianLawLean.AVG.Fristen.tagNr 2020 6 25) ∧
    fristEnde418Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 24) = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 20) ∧
    rechtzeitig418 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 24) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 3 21) .schonBekannt = some .ausgeschlossen := by decide +kernel

/-- **§ 2 1. COVID-19-JuBG, Grenztage:** Acht Wochen ab 25. 1. enden rechnerisch am Samstag, 21. 3. (verschoben auf den 23. 3., nichts hinzugerechnet); ab 26. 1. rechnerisch am 22. 3.: 40 Tage dazu, letzter Tag 4. 5. -/
theorem fristEnde418Gehemmt_grenze :
    fristEnde418Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 25) = (AustrianLawLean.AVG.Fristen.tagNr 2020 3 23) ∧
    fristEnde418Gehemmt (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2020 1 26) = (AustrianLawLean.AVG.Fristen.tagNr 2020 5 4) := by decide +kernel

end AustrianLawLean.EO.Versagung418
