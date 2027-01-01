import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Pflegeheimgesetz (Vlbg. PHG): Anzeige der Errichtung und der Betriebsaufnahme, Untersagungsfrist, Übergang (§§ 15, 16, 19)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Gesamte Rechtsvorschrift für Pflegeheimgesetz, Gesetzesnummer `20000409`, Fassung ab
1. Jänner 2027 (Abruf 31. Dezember 2026). Dokumentnummern dieser Fassung: § 15 `LVB40033035` (seit 1. Jänner 2018),
§ 16 `LVB40033036` (seit 1. Jänner 2018), § 19 `LVB40043840` (seit 17. Jänner 2024). Die Fassung der §§ 15 und 16 seit dem
1. Jänner 2018 (LGBl. Nr. 78/2017) ist gelesen; Fassungen vor dem 1. Jänner 2018 sind nicht gelesen.

Zitate (wörtlich nach dem RIS-Text):
* **§ 15 Abs 3 Satz 1:** „… binnen zwei Monaten nach Vorlage der vollständigen Anzeige zu untersagen, wenn das Finanzierungskonzept
  und die Betriebsrichtlinien keine Gewähr bieten, dass das Pflegeheim errichtet und längerfristig gesetzmäßig betrieben werden kann.“
* **§ 15 Abs 3 Satz 2:** „Die Errichtung darf bereits vor Ablauf dieser Frist begonnen werden, wenn die Behörde gegenüber dem Träger
  des Pflegeheimes schriftlich erklärt, dass keine Untersagungsgründe bestehen.“
* **§ 15 Abs 4:** „Die Abs. 1 bis 3 gelten sinngemäß auch bei Zu- und Umbauten eines bestehenden Pflegeheimes, sofern diese nicht
  bloß geringfügig sind.“
* **§ 16 Abs 3 Satz 1 und 2:** „… binnen zwei Monaten nach dem Vorliegen der vollständigen Anzeige zu untersagen, wenn die Unterlagen
  nach Abs. 2 lit. a bis d nicht Gewähr bieten, dass das Pflegeheim längerfristig gesetzmäßig betrieben werden kann.“ und „Der Betrieb
  darf bereits vor Ablauf dieser Frist aufgenommen werden, wenn die Behörde gegenüber dem Träger des Pflegeheimes schriftlich erklärt,
  dass keine Untersagungsgründe bestehen.“
* **§ 16 Abs 4:** „Die Abs. 1 bis 3 gelten sinngemäß auch bei Zu- und Umbauten, sofern diese nicht bloß geringfügig sind, bei
  Verpachtung oder sonstiger Übertragung an einen anderen Rechtsträger sowie bei wesentlichen Änderungen der Betriebsrichtlinien
  bestehender Pflegeheime.“
* **§ 19 Abs 2 (Ausschnitt):** „… hat der Bezirkshauptmannschaft innerhalb von sechs Monaten eine verbindliche Auflistung der
  Betriebsrichtlinien gemäß § 15 Abs. 2 lit. c zur Kenntnis zu bringen …“

Annahmen (Lesarten):
(1) Die Frist von zwei Monaten beginnt mit dem Tag der vollständigen Anzeige (§ 15 Abs 3) bzw. des Vorliegens der vollständigen
    Anzeige (§ 16 Abs 3); das Modell nimmt beides als den einen Tag `vollstaendig`. Die Monatsrechnung ist `Datum.plusMonate`
    (Klemmregel: Monatsende).
(2) Der Rahmen einer Verschiebung des Fristendes auf einen freien Tag ist im Text nicht geregelt. Das Modell rechnet ohne Verschiebung
    (`Regel.keine`) und nach § 33 Abs 2 AVG (`Regel.avg33`); wo beide auseinandergehen, ist das Ende `offen`
    (`untersagungsEndeOffen`). Die Fristenlehre ist Lesart, nicht Gesetz.
(3) Die Frist wird als Grenze der Untersagungsbefugnis gelesen: Nach Ablauf kann die Behörde nicht mehr untersagen
    (`untersagungNoch`). Dafür spricht Satz 2: „bereits vor Ablauf dieser Frist“ setzt voraus, dass nach Ablauf ohne Untersagung
    begonnen werden darf. Angeordnet ist weder das eine noch das andere. Die Gegenlesart (Ordnungsfrist, spätere Untersagung
    möglich) gibt nach Ablauf `offen` (`untersagungNochGegenlesart`, `untersagung_lesarten_verschieden`). Für den Beginn gibt
    das Modell nach Ablauf trotzdem `offen`, nie `ja`, weil der Text ihn nicht ausdrücklich erlaubt.
(4) Eine Erklärung nach Satz 2 ist die einzige Form, in der der Beginn vor Fristablauf erlaubt ist. Ohne sie und vor Ablauf
    gibt `baubeginn` `nein`, weil der Text den vorzeitigen Beginn nur mit der Erklärung erlaubt (notwendige Bedingung).
(5) Eine Untersagung ist eine Tatsache (`untersagt : Bool`, Pflichtangabe). Liegt sie vor, gibt `baubeginn` ohne Erklärung `nein`,
    gleich wann sie erging; ob eine nach Fristablauf ergangene Untersagung wirkt, prüft das Modell nicht. Ob eine Erklärung und
    eine Untersagung zusammen wirken, sagt der Text nicht; dann ist das Ergebnis `offen`.
(6) `wesentlich` (§ 16 Abs 4, Änderung der Betriebsrichtlinien) und `bloß geringfügig` (§ 15 Abs 4, § 16 Abs 4, Zu- und Umbauten)
    sind Wertungen.
(7) Vorausgesetzt ist ein Pflegeheim im Sinn des § 2 Abs 1 (entgeltlich geführte stationäre Einrichtung für pflegebedürftige ältere
    Menschen, auch Tages- oder Nachtbetreuung; nicht die stationären Hospize, die nach dem 7. Abschnitt des Spitalgesetzes in Form
    eines Pflegeheimes betrieben werden). Für andere Einrichtungen gelten die Funktionen nicht.

@nicht-modelliert 20000409/p15/abs2: Unterlagen der Anzeige; ob sie vorliegen und Gewähr bieten, steckt in der Eingabe untersagt und in der vollständigen Anzeige.
@nicht-modelliert 20000409/p15/abs4/satz2: Fundstelle der Novelle, kein Rechtssatz.
@nicht-modelliert 20000409/p16/abs2: Unterlagen der Anzeige, wie § 15 Abs 2.
@nicht-modelliert 20000409/p16/abs4/satz2: Fundstelle der Novelle, kein Rechtssatz.
@nicht-modelliert 20000409/p19/abs1: Außerkrafttreten alter spitalsrechtlicher Bewilligungen; Folge für Altbestände wird nicht gerechnet.
@nicht-modelliert 20000409/p19/abs3: Weiterbetrieb im nachgewiesenen Umfang; hängt am Nachweis nach Abs 2, dessen Umfang nicht modelliert ist.
@nicht-modelliert 20000409/p19/abs4: Anzeige einer erweiterten Nutzung mit eigener Untersagungsfrist (zwei Monate) bei der Bezirkshauptmannschaft; nur für Altbestände, nicht gerechnet.
@nicht-modelliert 20000409/p19/abs5: Übergang für die Pflegeleitung ohne Frist.
@nicht-modelliert 20000409/p19/abs6: § 14 gilt für Altbestände nicht; Fundstellen der Novellen.

## Geltungsbeginn

Die §§ 15 und 16 gelten in dieser Fassung seit dem 1. Jänner 2018 (LGBl. Nr. 78/2017, § 20 Abs 1); am 1. Jänner 2018 anhängige
Anzeigeverfahren führt die Bezirkshauptmannschaft zu Ende (§ 20 Abs 2). Die Funktionen rechnen für jedes Datum ab 2000 nach der
heutigen Fassung und sind nur für Anzeigen ab dem 1. Jänner 2018 gedacht. COVID-19: Für Fristen zwischen dem 22. März und dem
30. April 2020 sind die Fristenregeln des Jahres 2020 nicht berücksichtigt, ebenso wenig Sonderbestimmungen des Gesetzes zu
COVID-19 (nicht gelesen). Die Frist des § 19 Abs 2 läuft nach der Lesart ab dem Inkrafttreten des Gesetzes; das Datum ist eine
Eingabe (`uebergangsfristEnde`).

## Rechtsprechung

Die Suche nach „Pflegeheimgesetz“ beim LVwG, VwGH und VfGH (31. Dezember 2026) ergab keinen Treffer.

## Befunde

* **Die Untersagung ist nur innerhalb der zwei Monate möglich (Lesart, Annahme 3).** `untersagungNoch` gibt `ja` bis zum Ende der
  Frist (`untersagung_innerhalb_ja`), danach `nein` (`untersagung_nach_ablauf_nein`); liest man die Frist als Ordnungsfrist, ist es
  danach offen (`untersagung_lesarten_verschieden`).
* **Vor Fristablauf ist der Beginn ohne Erklärung nicht erlaubt (`baubeginn_vor_ablauf_nein`), mit Erklärung ab ihrem Tag erlaubt
  (`baubeginn_erklaerung_ab_tag`).**
* **Nach Ablauf ohne Untersagung ist der Beginn `offen` (`baubeginn_nach_ablauf_offen`)**, nicht `ja`: der Text erlaubt ihn danach
  nicht ausdrücklich (Annahme 3).
* **Verpachtung löst nur die Anzeige nach § 16 aus, nicht nach § 15** (ausgewiesen, `verpachtung_nur_betrieb`). § 16 Abs 4 nennt die
  Verpachtung, § 15 Abs 4 nur Zu- und Umbauten. Wer die Anzeige einbringt, sagt Abs 4 nicht; § 18 Abs 1 lit b bestraft, wer ohne das
  erforderliche Verfahren verpachtet oder überträgt.
* **Zu- und Umbauten lösen beide Anzeigen aus, außer sie sind bloß geringfügig** (ausgewiesen, `zubau_geringfuegig`). Ob sie es
  sind, ist eine Wertung; offen bleibt offen.
* **Die Änderung der Betriebsrichtlinien ist bei einem bestehenden Heim nur anzeigepflichtig, wenn sie wesentlich ist**
  (ausgewiesen, `richtlinien_wesentlich_offen`). Solange die Wesentlichkeit offen ist, ist die Pflicht offen.
* **Frist des § 19 Abs 2** (ausgewiesen, `uebergang_2002`): Nimmt man als Inkrafttreten den 17. April 2002 (Geltungsdatum des
  § 0 des Gesetzes im RIS; die Kundmachung ist nicht gelesen), endet die Rechnung am 17. Oktober 2002.
  § 19 Abs 3 (Weiterbetrieb im Umfang, der nach Abs 2 nachgewiesen wurde) hängt an dieser Nachweispflicht und ist nicht modelliert.

## Nicht modelliert

* § 15 Abs 2 und § 16 Abs 2: die Unterlagen (Finanzierungskonzept, Lageplan, Betriebsrichtlinien, Leistungskatalog,
  ärztliche Beratung, Baubewilligung). Ob die Unterlagen Gewähr bieten (§ 15 Abs 3, § 16 Abs 3 Satz 1), ist eine Wertung und nicht
  modelliert: sie geht als Eingabe `untersagt` in die Funktionen ein.
* § 16 Abs 2 lit b und c (Verantwortung, ärztliche Beratung): Wertung ohne Rechtsfolge außerhalb der Untersagung.
* § 14 (bauliche Standards), § 17 (Aufsicht, Betriebsuntersagung nach Abs 4, Einstellungsanzeige nach Abs 5 mit drei Monaten),
  § 18 (Strafen, Geldstrafen bis 10 000 und 2 000 Euro): nicht Gegenstand dieses Moduls.
* § 19 Abs 1 (Außerkrafttreten spitalsrechtlicher Bewilligungen), Abs 3 (Weiterbetrieb im nachgewiesenen Umfang), Abs 4 (Anzeige der
  erweiterten Nutzung, sechs Monate ab der Novelle LGBl. Nr. 26/2012), Abs 5 (Pflegeleitung), Abs 6 (§ 14 nicht für Bestände):
  Abs 4 wird nicht gerechnet; von Abs 2 ist nur die Frist modelliert.
* Die Fristen nach § 20 und § 22 (Inkrafttretensbestimmungen zu den Novellen 2017 und 2020) und § 21 (im RIS nicht in Kraft).
-/

-- Modultabelle: § 15 Abs 3 und 4, § 16 Abs 3 und 4, § 19 Abs 2 Vlbg. PHG (Landesrecht Vorarlberg) | `untersagung_wochenende_offen`, `baubeginn_erklaerung_ab_tag`, `baubeginn_vor_ablauf_nein`, `baubeginn_nach_ablauf_offen`

namespace AustrianLawLean.VbgPflegeheimG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-! ## Untersagungsfrist (§ 15 Abs 3 Satz 1, § 16 Abs 3 Satz 1) -/

/-- Das Ende der Zweimonatsfrist ab der vollständigen Anzeige (Annahme 1), mit der Regel `r` für freie Tage (Annahme 2). Für Daten ab 2000 (`toTag` zählt ab 2000).
@key 20000409/p15/abs3/satz1
@key 20000409/p16/abs3/satz1 -/
def untersagungsEnde (r : Regel) (vollstaendig : Datum) : Ende :=
  -- Daten ab 2000 (`toTag` zählt ab 2000)
  r.ende (argKalender .offen) (vollstaendig.plusMonate 2).toTag

/-- Ohne Verschiebung und nach § 33 Abs 2 AVG; wo beide auseinandergehen, ist das Ende offen (Annahme 2). -/
def untersagungsEndeOffen (vollstaendig : Datum) : Ende :=
  let a := untersagungsEnde .keine vollstaendig
  let b := untersagungsEnde .avg33 vollstaendig
  Ende.aus (min a.frueh b.frueh) (max a.spaet b.spaet)

/-- § 15 Abs 3 Satz 1 und § 16 Abs 3 Satz 1: Kann die Behörde am Tag `tag` noch untersagen? `ja`, wenn der Tag innerhalb der
    Frist liegt; `nein`, wenn die Frist sicher abgelaufen ist (Annahme 3); sonst `offen`. -/
def untersagungNoch (e : Ende) (tag : Nat) : Wertung :=
  if tag ≤ e.frueh then .ja else if e.spaet < tag then .nein else .offen

/-- Gegenlesart zu Annahme 3 (Ordnungsfrist): Nach Ablauf ist eine Untersagung nicht sicher ausgeschlossen (`offen`). -/
def untersagungNochGegenlesart (e : Ende) (tag : Nat) : Wertung :=
  if tag ≤ e.frueh then .ja else .offen

/-- **Die Lesarten unterscheiden sich nach Ablauf:** Frist ab 31. März 2027, geprüft am 1. Juni 2027. -/
theorem untersagung_lesarten_verschieden :
    untersagungNoch (untersagungsEndeOffen ⟨2027, 3, 31⟩) (⟨2027, 6, 1⟩ : Datum).toTag = .nein ∧
      untersagungNochGegenlesart (untersagungsEndeOffen ⟨2027, 3, 31⟩) (⟨2027, 6, 1⟩ : Datum).toTag = .offen := by
  decide +kernel

/-- **Innerhalb der Frist:** Bei vollständiger Anzeige am 31. März 2027 (Frist bis 31. Mai 2027) ist eine Untersagung am 1. Mai 2027
    und am 31. Mai 2027 noch möglich (ohne Verschiebung und nach § 33 Abs 2 AVG). -/
theorem untersagung_innerhalb_ja :
    untersagungNoch (untersagungsEndeOffen ⟨2027, 3, 31⟩) (⟨2027, 5, 31⟩ : Datum).toTag = .ja ∧
      untersagungNoch (untersagungsEndeOffen ⟨2027, 3, 31⟩) (⟨2027, 5, 1⟩ : Datum).toTag = .ja := by
  decide +kernel

/-- **Monatsende und Frist:** Vollständig am 31. März 2027 endet die Frist am 31. Mai 2027, einem Montag ohne Feiertag: beide Rechnungen
    stimmen überein, und am 1. Juni 2027 ist die Untersagung nicht mehr möglich (Lesart der Befristung, Annahme 3). -/
theorem untersagung_nach_ablauf_nein :
    untersagungsEnde .keine ⟨2027, 3, 31⟩ = .am (⟨2027, 5, 31⟩ : Datum).toTag ∧
      untersagungsEnde .avg33 ⟨2027, 3, 31⟩ = .am (⟨2027, 5, 31⟩ : Datum).toTag ∧
      untersagungNoch (untersagungsEnde .keine ⟨2027, 3, 31⟩) (⟨2027, 6, 1⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Frist auf ein Wochenende:** Vollständig am 31. Dezember 2026 endet die Frist rechnerisch am Sonntag, 28. Februar 2027. Ohne
    Verschiebung bleibt es dabei; nach § 33 Abs 2 AVG am Montag, 1. März 2027. Ob die Untersagung am 1. März noch möglich ist, hängt
    an dieser Rechtsfrage: offen. -/
theorem untersagung_wochenende_offen :
    untersagungsEnde .keine ⟨2026, 12, 31⟩ = .am (⟨2027, 2, 28⟩ : Datum).toTag ∧
      untersagungsEnde .avg33 ⟨2026, 12, 31⟩ = .am (⟨2027, 3, 1⟩ : Datum).toTag ∧
      untersagungsEndeOffen ⟨2026, 12, 31⟩ = .offen (⟨2027, 2, 28⟩ : Datum).toTag (⟨2027, 3, 1⟩ : Datum).toTag ∧
      untersagungNoch (untersagungsEndeOffen ⟨2026, 12, 31⟩) (⟨2027, 3, 1⟩ : Datum).toTag = .offen := by
  decide +kernel

/-! ## Beginn vor Fristablauf (§ 15 Abs 3 Satz 2, § 16 Abs 3 Satz 2) -/

/-- Darf mit der Errichtung oder dem Betrieb begonnen werden, am Tag `tag`? Eine Erklärung nach Satz 2 (`erklaertAm`, ihr Tag) erlaubt
    den Beginn ab diesem Tag (`ja`). Ohne Erklärung und innerhalb der Frist ist der vorzeitige Beginn nicht erlaubt (`nein`, Annahme 4).
    Nach Ablauf ohne Untersagung sagt der Text nichts Ausdrückliches (`offen`, Annahme 3). Eine Untersagung (`untersagt`, Annahme 5)
    schließt den Beginn aus, außer eine Erklärung liegt vor; dann ist es `offen`.
@key 20000409/p15/abs3/satz2
@key 20000409/p16/abs3/satz2 -/
def baubeginn (e : Ende) (erklaertAm : Option Nat) (untersagt : Bool) (tag : Nat) : Wertung :=
  let erklaert := erklaertAm.any (fun d => decide (d ≤ tag))
  if untersagt then (if erklaert then .offen else .nein)
  else if erklaert then .ja
  else if tag ≤ e.frueh then .nein
  else .offen

/-- **Erklärung ab ihrem Tag:** Die schriftliche Erklärung vom 20. April 2027 (Anzeige am 31. März) erlaubt den Beginn am 20. April, nicht am 19. April. -/
theorem baubeginn_erklaerung_ab_tag :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) (some (⟨2027, 4, 20⟩ : Datum).toTag) false (⟨2027, 4, 20⟩ : Datum).toTag = .ja ∧
      baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) (some (⟨2027, 4, 20⟩ : Datum).toTag) false (⟨2027, 4, 19⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Vor Ablauf ohne Erklärung:** Am 1. April 2027 darf ohne Erklärung nicht begonnen werden. -/
theorem baubeginn_vor_ablauf_nein :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none false (⟨2027, 4, 1⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Nach Ablauf ohne Untersagung:** Am 31. Mai 2027, dem letzten Tag der Frist, ist der Beginn ohne Erklärung noch nicht erlaubt;
    am 1. Juni 2027 ist er offen (Annahme 3), nicht erlaubt. -/
theorem baubeginn_nach_ablauf_offen :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none false (⟨2027, 5, 31⟩ : Datum).toTag = .nein ∧
      baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none false (⟨2027, 6, 1⟩ : Datum).toTag = .offen := by
  decide +kernel

/-- **Untersagung ohne Erklärung:** Ist die Anzeige untersagt, ist der Beginn am 1. April 2027 ausgeschlossen (`nein`); mit einer
    Erklärung (20. April) zugleich ist es am 3. Mai 2027 offen (Annahme 5). -/
theorem baubeginn_untersagt :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none true (⟨2027, 4, 1⟩ : Datum).toTag = .nein ∧
      baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) (some (⟨2027, 4, 20⟩ : Datum).toTag) true (⟨2027, 5, 3⟩ : Datum).toTag = .offen := by
  decide +kernel

/-! ## Anzeigepflicht nach Anlass (§ 15 Abs 1 und 4, § 16 Abs 1 und 4) -/

/-- Anlässe, bei denen eine Anzeige in Betracht kommt. -/
inductive Anlass where
  /-- Errichtung eines neuen Pflegeheimes (§ 15 Abs 1). -/
  | errichtung
  /-- Betriebsaufnahme durch den Träger (§ 16 Abs 1). -/
  | betriebsaufnahme
  /-- Zu- oder Umbau; ob er „bloß geringfügig“ ist, ist eine Wertung (§ 15 Abs 4, § 16 Abs 4). -/
  | zuUmbau (geringfuegig : Wertung)
  /-- Verpachtung oder sonstige Übertragung an einen anderen Rechtsträger (§ 16 Abs 4). -/
  | verpachtung
  /-- Änderung der Betriebsrichtlinien eines bestehenden Pflegeheimes; die Wesentlichkeit ist eine Wertung (§ 16 Abs 4). -/
  | richtlinien (wesentlich : Wertung)
  deriving Repr

/-- Anzeige nach § 15 (Errichtung): Abs 1 für die Errichtung und Abs 4 für nicht geringfügige Zu- und Umbauten.
@key 20000409/p15/abs1
@key 20000409/p15/abs4/satz1 -/
def pflichtZu15 : Anlass → Wertung
  | .errichtung => .ja
  | .betriebsaufnahme => .nein
  | .zuUmbau .ja => .nein
  | .zuUmbau .nein => .ja
  | .zuUmbau .offen => .offen
  | .verpachtung => .nein
  | .richtlinien _ => .nein

/-- Anzeige nach § 16 (Betriebsaufnahme): Abs 1 für den Betrieb und Abs 4 für Zu- und Umbauten, Verpachtung und wesentliche Änderungen
    der Betriebsrichtlinien. Die Errichtung allein löst sie nicht aus. Wer die Anzeige einbringt, ist nicht Teil der Funktion
    (Abs 4 nennt nur den Anlass).
@key 20000409/p16/abs1
@key 20000409/p16/abs4/satz1 -/
def pflichtZu16 : Anlass → Wertung
  | .errichtung => .nein
  | .betriebsaufnahme => .ja
  | .zuUmbau .ja => .nein
  | .zuUmbau .nein => .ja
  | .zuUmbau .offen => .offen
  | .verpachtung => .ja
  | .richtlinien w => w

/-- **Verpachtung** (ausgewiesen, entfaltet die Definition): Ein Verpachten löst nur die Anzeige nach § 16 aus, nicht die nach § 15. -/
theorem verpachtung_nur_betrieb :
    pflichtZu15 .verpachtung = .nein ∧ pflichtZu16 .verpachtung = .ja := by
  decide

/-- **Zubau** (ausgewiesen, entfaltet die Definition): Ein geringfügiger Zubau ist nicht anzuzeigen, ein nicht geringfügiger nach
    § 15 und § 16 gleichermaßen; ist die Geringfügigkeit offen, ist die Pflicht offen. -/
theorem zubau_geringfuegig :
    pflichtZu15 (.zuUmbau .ja) = .nein ∧ pflichtZu15 (.zuUmbau .nein) = .ja ∧ pflichtZu15 (.zuUmbau .offen) = .offen ∧
      pflichtZu16 (.zuUmbau .ja) = .nein ∧ pflichtZu16 (.zuUmbau .nein) = .ja ∧ pflichtZu16 (.zuUmbau .offen) = .offen := by
  decide

/-- **Wesentlichkeit offen** (ausgewiesen, entfaltet die Definition): Ob eine Änderung der Betriebsrichtlinien wesentlich ist, sagt der Text nicht; das bleibt `offen`. -/
theorem richtlinien_wesentlich_offen :
    pflichtZu16 (.richtlinien .offen) = .offen ∧ pflichtZu16 (.richtlinien .ja) = .ja ∧ pflichtZu16 (.richtlinien .nein) = .nein := by
  decide

/-! ## Übergangsbestimmung (§ 19 Abs 2) -/

/-- § 19 Abs 2: sechs Monate für die Auflistung der Betriebsrichtlinien und den Nachweis der bisherigen Nutzung. Die Pflicht trifft
    nur den Träger eines beim Inkrafttreten bestehenden Heimes ohne spitalsrechtliche Bewilligung, gegenüber der
    Bezirkshauptmannschaft. Dass die Frist ab dem Inkrafttreten läuft, sagt Abs 2 nicht ausdrücklich (Lesart). Rechnerisches Ende;
    eine Verschiebung auf den nächsten Werktag ist nicht gerechnet.
@key 20000409/p19/abs2 -/
def uebergangsfristEnde (inkraft : Datum) : Datum := inkraft.plusMonate 6

/-- **Übergang 2002** (ausgewiesen, reine Rechnung): Nimmt man das Inkrafttreten am 17. April 2002 an (Geltungsdatum des § 0 im RIS;
    Kundmachung nicht gelesen), ist das rechnerische Ende der 17. Oktober 2002. Die Rechnung zeigt nur die Additionen; ob die Frist für einen Fall verstrichen ist, hängt am Inkrafttreten. -/
theorem uebergang_2002 :
    uebergangsfristEnde ⟨2002, 4, 17⟩ = ⟨2002, 10, 17⟩ ∧ uebergangsfristEnde ⟨2002, 8, 31⟩ = ⟨2003, 2, 28⟩ := by
  decide

end AustrianLawLean.VbgPflegeheimG.Anzeige
