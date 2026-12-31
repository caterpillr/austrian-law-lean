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
(3) Die Frist ist eine Frist für die Behörde, nach der sie nicht mehr untersagen kann (`untersagungNoch`). Dass sie danach die
    Errichtung oder den Betrieb ausdrücklich erlaubt, sagt der Text nicht; das Modell gibt dafür `offen` aus, nie `ja`.
(4) Eine Erklärung nach Satz 2 ist die einzige Form, in der der Beginn vor Fristablauf erlaubt ist. Ohne sie und vor Ablauf
    gibt `baubeginn` `nein`, weil der Text den vorzeitigen Beginn nur mit der Erklärung erlaubt (notwendige Bedingung).
(5) Eine Untersagung, die vor dem Prüftag ergangen ist, ist eine Tatsache (`untersagt : Bool`, Pflichtangabe, keine Voreinstellung; eine Untersagung nach Fristablauf ist nicht vorgesehen und wird als `nein` gelesen, Annahme 3).
    Ob eine Erklärung und eine Untersagung zusammen wirken, sagt der Text nicht; dann ist das Ergebnis `offen`.
(6) `wesentlich` in § 16 Abs 4 (Änderung der Betriebsrichtlinien) ist eine Wertung, Voreinstellung nur `offen`.

## Geltungsbeginn

COVID-19: Eine Frist, die zwischen dem 22. März und dem 30. April 2020 läuft, kann nach den COVID-19-Vorschriften gehemmt oder verlängert sein. Das Modul rechnet die Hemmung nicht; die Funktionen gelten für Anzeigen nach 2020 und sagen für frühere Zeiten nichts (offen).

Die Funktionen sind für Anzeigen nach dem 1. Jänner 2018 (Fassung LGBl. Nr. 78/2017 in Kraft ab 1. Jänner 2018, § 20 Abs 1).
Für Anzeigen vor dem 1. Jänner 2018 ist der Text der Vorfassungen nicht gelesen; die Funktionen rechnen dort nach der heutigen Fassung und ihre Ergebnisse gelten für jene Fälle nicht. Die Übergangsbestimmung des § 19 Abs 2
ist mit der Frist seit dem Inkrafttreten des Gesetzes gerechnet; das Inkrafttreten (§ 21 nicht im RIS-Text) ist als Eingabe
übernommen (`uebergangsfristEnde`).

## Rechtsprechung

Rechtsprechung zu § 15, § 16 und § 19 Vlbg. PHG nicht abgefragt.

## Befunde

* **Die Untersagung ist nur innerhalb der zwei Monate möglich (Lesart, Annahme 3).** `untersagungNoch` gibt `ja` bis zum Ende der
  Frist (`untersagung_innerhalb_ja`), danach `nein` (`untersagung_nach_ablauf_nein`); die Befristung der Untersagung ist eine
  Lesart des Wortlauts.
* **Vor Fristablauf ist der Beginn ohne Erklärung nicht erlaubt (`baubeginn_vor_ablauf_nein`), mit Erklärung ab ihrem Tag erlaubt
  (`baubeginn_erklaerung_ab_tag`).**
* **Nach Ablauf ohne Untersagung ist der Beginn `offen` (`baubeginn_nach_ablauf_offen`)**, nicht `ja`: der Text erlaubt ihn danach
  nicht ausdrücklich (Annahme 3).
* **Verpachtung löst nur die Anzeige nach § 16 aus, nicht nach § 15 (`verpachtung_nur_betrieb`).** § 15 Abs 4 nennt Zu- und Umbauten,
  § 16 Abs 4 zusätzlich Verpachtung und Übertragung; ein Verpachten ist keine Errichtung.
* **Zu- und Umbauten lösen beide Anzeigen aus, aber nur, wenn sie nicht bloß geringfügig sind (`zubau_geringfuegig`).** Das ist
  eine Tatfrage; `nichtGeringfuegig` ist eine Pflichteingabe (kein unbestimmter Rechtsbegriff im Modell; die Auslegung von „bloß geringfügig“ ist offen).
* **Die Änderung der Betriebsrichtlinien ist bei einem bestehenden Heim nur anzeigepflichtig, wenn sie wesentlich ist
  (`richtlinien_wesentlich_offen`).** Solange die Wesentlichkeit offen ist, ist die Pflicht offen.
* **Die Frist des § 19 Abs 2 (sechs Monate ab Inkrafttreten) rechnet das Modell ab dem frühesten RIS-Datum (17. April 2002, Ende 17. Oktober 2002)
  (`uebergang_2002`); die Kundmachung ist nicht gelesen, das Inkrafttreten bleibt Eingabe.**
  § 19 Abs 3 (Weiterbetrieb im Umfang, der nach Abs 2 nachgewiesen wurde) hängt an dieser Nachweispflicht und ist nicht modelliert.

## Nicht modelliert

* § 15 Abs 1 und 2 sowie § 16 Abs 1 und 2: die Unterlagen (Finanzierungskonzept, Lageplan, Betriebsrichtlinien, Leistungskatalog,
  ärztliche Beratung, Baubewilligung). Ob die Unterlagen Gewähr bieten (§ 15 Abs 3, § 16 Abs 3 Satz 1), ist eine Wertung und nicht
  modelliert: sie geht als Eingabe `untersagt` in die Funktionen ein.
* § 16 Abs 2 lit b und c (Verantwortung, ärztliche Beratung): Wertung ohne Rechtsfolge außerhalb der Untersagung.
* § 14 (bauliche Standards), § 17 (Aufsicht, Betriebsuntersagung nach Abs 4, Einstellungsanzeige nach Abs 5 mit drei Monaten),
  § 18 (Strafen, Geldstrafen bis 10 000 und 2 000 Euro): nicht Gegenstand dieses Moduls.
* § 19 Abs 1 (Außerkrafttreten spitalsrechtlicher Bewilligungen), Abs 3 (Weiterbetrieb im nachgewiesenen Umfang), Abs 4 (Anzeige der
  erweiterten Nutzung, sechs Monate ab der Novelle LGBl. Nr. 26/2012), Abs 5 (Pflegeleitung), Abs 6 (§ 14 nicht für Bestände):
  Abs 4 und 2 werden nicht gerechnet; nur die Frist des Abs 2 ist modelliert.
* Die Fristen nach § 20 und § 22 (Inkrafttretensbestimmungen zu den Novellen 2017 und 2020) und § 21 (im RIS nicht in Kraft).
* Rechtsprechung: nicht abgefragt.

-/

-- Modultabelle: § 15 Abs 3 und 4, § 16 Abs 3 und 4, § 19 Abs 2 Vlbg. PHG (Landesrecht Vorarlberg) | `untersagung_innerhalb_ja`, `baubeginn_vor_ablauf_nein`, `verpachtung_nur_betrieb`, `richtlinien_wesentlich_offen`, `uebergang_2002`

namespace AustrianLawLean.VbgPflegeheimG.Anzeige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-! ## Untersagungsfrist (§ 15 Abs 3 Satz 1, § 16 Abs 3 Satz 1) -/

/-- Das Ende der Zweimonatsfrist ab der vollständigen Anzeige (Annahme 1), mit der Regel `r` für freie Tage (Annahme 2). Für Daten ab 2000 (`toTag` zählt ab 2000). -/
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
    schließt den Beginn aus, außer eine Erklärung liegt vor; dann ist es `offen`. -/
def baubeginn (e : Ende) (erklaertAm : Option Nat) (untersagt : Bool) (tag : Nat) : Wertung :=
  let erklaert := erklaertAm.any (fun d => decide (d ≤ tag))
  if untersagt then (if erklaert then .offen else .nein)
  else if erklaert then .ja
  else if tag ≤ e.frueh then .nein
  else .offen

/-- **Erklärung ab ihrem Tag:** Die schriftliche Erklärung vom 20. März 2027 erlaubt den Beginn am 20. März, nicht am 19. März. -/
theorem baubeginn_erklaerung_ab_tag :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) (some (⟨2027, 3, 20⟩ : Datum).toTag) false (⟨2027, 3, 20⟩ : Datum).toTag = .ja ∧
      baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) (some (⟨2027, 3, 20⟩ : Datum).toTag) false (⟨2027, 3, 19⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Vor Ablauf ohne Erklärung:** Am 1. April 2027 darf ohne Erklärung nicht begonnen werden. -/
theorem baubeginn_vor_ablauf_nein :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none false (⟨2027, 4, 1⟩ : Datum).toTag = .nein := by
  decide +kernel

/-- **Nach Ablauf ohne Untersagung:** Am 1. Juni 2027 ist der Beginn offen (Annahme 3), nicht erlaubt. -/
theorem baubeginn_nach_ablauf_offen :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none false (⟨2027, 6, 1⟩ : Datum).toTag = .offen := by
  decide +kernel

/-- **Untersagung ohne Erklärung:** Ist die Anzeige untersagt, ist der Beginn am 1. April 2027 ausgeschlossen (`nein`); mit einer
    Erklärung zugleich ist es offen (Annahme 5). -/
theorem baubeginn_untersagt :
    baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) none true (⟨2027, 4, 1⟩ : Datum).toTag = .nein ∧
      baubeginn (untersagungsEndeOffen ⟨2027, 3, 31⟩) (some (⟨2027, 3, 20⟩ : Datum).toTag) true (⟨2027, 4, 1⟩ : Datum).toTag = .offen := by
  decide +kernel

/-! ## Anzeigepflicht nach Anlass (§ 15 Abs 1 und 4, § 16 Abs 1 und 4) -/

/-- Anlässe, bei denen eine Anzeige in Betracht kommt. -/
inductive Anlass where
  /-- Errichtung eines neuen Pflegeheimes (§ 15 Abs 1). -/
  | errichtung
  /-- Betriebsaufnahme durch den Träger (§ 16 Abs 1). -/
  | betriebsaufnahme
  /-- Zu- oder Umbau; `nichtGeringfuegig` ist eine Tatfrage (§ 15 Abs 4, § 16 Abs 4). -/
  | zuUmbau (nichtGeringfuegig : Bool)
  /-- Verpachtung oder sonstige Übertragung an einen anderen Rechtsträger (§ 16 Abs 4). -/
  | verpachtung
  /-- Änderung der Betriebsrichtlinien eines bestehenden Pflegeheimes; die Wesentlichkeit ist eine Wertung (§ 16 Abs 4). -/
  | richtlinien (wesentlich : Wertung)
  deriving Repr

/-- Anzeige nach § 15 (Errichtung): Abs 1 für die Errichtung und Abs 4 für nicht geringfügige Zu- und Umbauten. -/
def pflichtZu15 : Anlass → Wertung
  | .errichtung => .ja
  | .betriebsaufnahme => .nein
  | .zuUmbau b => if b then .ja else .nein
  | .verpachtung => .nein
  | .richtlinien _ => .nein

/-- Anzeige nach § 16 (Betriebsaufnahme): Abs 1 für den Betrieb und Abs 4 für Zu- und Umbauten, Verpachtung und wesentliche Änderungen
    der Betriebsrichtlinien. Die Errichtung allein löst sie nicht aus. -/
def pflichtZu16 : Anlass → Wertung
  | .errichtung => .nein
  | .betriebsaufnahme => .ja
  | .zuUmbau b => if b then .ja else .nein
  | .verpachtung => .ja
  | .richtlinien w => w

/-- **Verpachtung:** Ein Verpachten löst nur die Anzeige nach § 16 aus, nicht die nach § 15. -/
theorem verpachtung_nur_betrieb :
    pflichtZu15 .verpachtung = .nein ∧ pflichtZu16 .verpachtung = .ja := by
  decide

/-- **Zubau:** Ein geringfügiger Zubau ist nicht anzuzeigen, ein nicht geringfügiger nach § 15 und § 16 gleichermaßen. -/
theorem zubau_geringfuegig :
    pflichtZu15 (.zuUmbau false) = .nein ∧ pflichtZu15 (.zuUmbau true) = .ja ∧
      pflichtZu16 (.zuUmbau false) = .nein ∧ pflichtZu16 (.zuUmbau true) = .ja := by
  decide

/-- **Wesentlichkeit offen:** Ob eine Änderung der Betriebsrichtlinien wesentlich ist, sagt der Text nicht; das bleibt `offen`. -/
theorem richtlinien_wesentlich_offen :
    pflichtZu16 (.richtlinien .offen) = .offen ∧ pflichtZu16 (.richtlinien .ja) = .ja ∧ pflichtZu16 (.richtlinien .nein) = .nein := by
  decide

/-! ## Übergangsbestimmung (§ 19 Abs 2) -/

/-- § 19 Abs 2: sechs Monate ab dem Inkrafttreten des Gesetzes für die Auflistung der Betriebsrichtlinien (rechnerisch, ohne
    Verschiebung; Annahme 2 gilt hier nicht gesondert, weil die Frist nur als verstrichen oder nicht verstrichen gelesen wird). -/
def uebergangsfristEnde (inkraft : Datum) : Datum := inkraft.plusMonate 6

/-- **Übergang 2002 (Rechnung):** Liegt das Inkrafttreten am 17. April 2002 (frühestes RIS-Datum, Kundmachung nicht gelesen), endete die
    Frist am 17. Oktober 2002. Die Rechnung zeigt nur die Additionen; ob die Frist für einen Fall verstrichen ist, hängt am Inkrafttreten. -/
theorem uebergang_2002 :
    uebergangsfristEnde ⟨2002, 4, 17⟩ = ⟨2002, 10, 17⟩ ∧ uebergangsfristEnde ⟨2002, 8, 31⟩ = ⟨2003, 2, 28⟩ := by
  decide

end AustrianLawLean.VbgPflegeheimG.Anzeige
