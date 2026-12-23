import AustrianLawLean.ABGB.Auslegung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Eindeutiger Wortlaut: OGH-Rechtssätze neben dem Satz des VwGH (§§ 6, 7 ABGB, Issue #399)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Dokumentnummern: § 6 ABGB `NOR12017696`, § 7 ABGB `NOR12017697`.
Die Rechtssätze sind am 23. Dezember 2026 auf der RIS-Website gelesen. Volltextsuche Justiz mit Norm ‚ABGB §6‘ und den Worten
‚eindeutiger Wortlaut‘ bzw. ‚klarer Wortlaut‘: je 0 Treffer (die Kombination trägt die Website offenbar nicht; von der Liste
der Worte ohne Norm ist nur die erste Seite gesichtet). Es ist also **nicht** festgestellt, dass es zur Frage keine weiteren
Rechtssätze gibt.

`ABGB.Auslegung.zulaessige` blendet bei eindeutigem Wortlaut in **jedem** Bereich alle Argumente außerhalb von Wortsinn und
Zusammenhang aus; das ist dort als Modellentscheidung ausgewiesen und stützt sich auf zwei Rechtssätze des VwGH zu
Verwaltungsgesetzen. Dieses Modul stellt daneben Rechtssätze des OGH, die **in beide Richtungen** zeigen. Es ändert `zulaessige` nicht.
Gesichtet sind dazu auch die Texte der ersten 100 von 202 Treffern zur Norm ‚ABGB §6‘ ohne Suchworte.

## Geltungsbeginn

§§ 6 und 7 ABGB gehören zur Stammfassung des ABGB (JGS Nr. 946/1811). Das Modell bildet keine Fassung des Gesetzes für einen
Stichtag ab, sondern Rechtssätze im Stand der RIS-Abfrage vom 23. Dezember 2026; es hat deshalb keine Zeiteingabe. Ab wann ein
Rechtssatz oder Beisatz gilt (etwa T2 aus der Entscheidung vom 13. 7. 2007), wird nicht modelliert. Für Entscheidungen vor
diesem Stand sagt das Modell nichts. Übergangsbestimmungen wurden nicht gelesen.

## Rechtsprechung

* **OGH RS0008765** (13 Entscheidungen, Stammentscheidung 10 ObS 126/88): »Daß selbst der eindeutige Gesetzeswortlaut keine unübersteigbare Grenze juristischer Argumentation darstellt, beweist die in § 7 ABGB ausdrücklich angeordnete Analogie, die den Wortlaut des Gesetzes stets hinter sich läßt.«
* **OGH RS0008765, Beisatz T2** (5 Ob 118/07z, 13. 7. 2007; ebenso 9 ObA 27/24x, vergleichsweise 5 Ob 6/11k): »Das gilt dann nicht, wenn die unzweifelhafte ‚Ausdrucksweise‘ des Gesetzes in seinem wörtlichen (nächstliegenden) Verständnis keine offenbaren Wertungswidersprüche in der Rechtsordnung provoziert, mit bestehendem Wertungskonsens innerhalb der Rechtsgemeinschaft nicht unvereinbar ist und auch der ‚Natur der Sache‘ nicht zuwiderläuft.«
  Spätere Entscheidungen führen den Satz zur Analogie an, ohne dass das RIS dabei T2 nennt (10 ObS 82/23s, 10 ObS 81/25x, 10 ObS 120/25g, 10 ObS 56/26x).
* **OGH RS0008768** (6 Entscheidungen, Stammentscheidung 4 Ob 156/80): »Stimmt bei einem relativ "jungen" Gesetz der klare, jeden Zweifel ausschließende Wortlaut einer Bestimmung mit der sich aus den Materialien ergebenden historisch-subjektiven Zweckdeklaration vollkommen überein, dann ist für eine diesen Gesetzeswortlaut "korrigierende", objektiv-teleologische Auslegung kein Raum.«
  Der Beisatz T4 (7 Ob 204/24m, 29. 1. 2025) schließt für § 27 KHVG auch eine Analogie aus; das ist hier nicht modelliert.
* **VwGH** ECLI:AT:VWGH:2025:RA2024010068.L01 (mindestens 2 Entscheidungen): »äußerste Zurückhaltung gegenüber der Anwendung sogenannter "korrigierender Auslegungsmethoden"«; lässt der eindeutige und klare Wortlaut keine Zweifel aufkommen, ist die Untersuchung anderer Methoden »nicht möglich«.
* **OGH RS0010053** (17 Entscheidungen): »Bei der wörtlichen Auslegung darf nicht stehengeblieben werden, wenn sich dadurch für einzelne Bestimmungen kein Anwendungsgebiet ergibt, sie also sinnlos blieben (so schon SZ 44/25).«
* **OGH RS0008788** (21 Entscheidungen): »erst der äußerste mögliche Wortsinn steckt die Grenze jeglicher Auslegung ab, die auch mit den sonstigen Interpretationsmethoden nicht überschritten werden darf.«
* **OGH auf der Seite des VwGH:** RS0031382: »Eine Gesetzesbestimmung erfordert ihre Auslegung nur dann, wenn sie mehrdeutig, mißverständlich oder unvollständig ist. Dabei begründet der äußerste mögliche Wortsinn die Grenze jeglicher Auslegung.«
  (Nur in der Trefferliste gelesen, Entscheidungszahl nicht erhoben.) Ähnlich RS0008800 zu den Materialien (`ABGB.Auslegung.rs0008800`).
* **VwGH** ECLI:AT:VWGH:2022:RO2018080001.J03: bei klarem und eindeutigem Ergebnis des Wortlauts »besteht für eine weitergehende Interpretation nach anderen Methoden grundsätzlich kein Raum mehr«.
* **OGH** ECLI:AT:OGH0002:2026:0040OB00072.26F.0915.000 (4 Ob 72/26f, Rz 22): Die Entscheidung nennt den Wortlaut des § 236 Abs 1
  ZPO eindeutig und verneint eine teleologische Reduktion dann aus sachlichen Gründen: »Aber auch für eine teleologische Reduktion des § 236 Abs 1 ZPO besteht kein Raum«.

## Was modelliert ist

* `keineGrenze`: ob bei einem eindeutigen Wortlaut der Satz aus RS0008765 gilt, dass er keine unübersteigbare Grenze ist. Nach
  dem Beisatz T2 gilt er nicht, wenn alle drei dort genannten Umstände fehlen. **Lesart:** ‚gilt nicht‘ wird nur als `.nein` für
  den Satz wiedergegeben, nicht als Verbot der Analogie.
* `korrekturAusgeschlossen`: ob eine ‚korrigierende‘, objektiv-teleologische Auslegung ausgeschlossen ist. `.ja` nur unter den
  drei Voraussetzungen von RS0008768 und ohne den Fall von RS0010053, `.nein` nur im Fall von RS0010053 ohne die Voraussetzungen
  von RS0008768; sonst `.offen`. Treffen beide Rechtssätze zu, bleibt es `.offen`.
* `vwghKeinRaum`: der Satz des VwGH (‚grundsätzlich kein Raum‘). Ohne eindeutigen Wortlaut sagt er nichts (`.offen`).

## Befunde

* **RS0008768 schließt die korrigierende Auslegung aus, wenn drei Voraussetzungen zusammentreffen** (`korrektur_ja_gdw`,
  `wortlaut_allein_nie_ja`): klarer Wortlaut, relativ junges Gesetz und volle Übereinstimmung mit den Materialien. Dass sie **nur** dann
  ausgeschlossen ist, sagt der Rechtssatz nicht; nur das Modell antwortet sonst nie `.ja`. Allgemeinere
  Sätze (RS0031382, VwGH) bildet `korrekturAusgeschlossen` nicht ab; dort bleibt es beim klaren Wortlaut allein `.offen`.
* **Ob der Satz aus RS0008765 (keine unübersteigbare Grenze) gilt, hängt nach T2 an drei Umständen** (`keineGrenze_ja_gdw`,
  `keineGrenze_nein_gdw`).
* **Die Rechtssätze sind nicht einheitlich** (`ogh_und_vwgh_in_spannung`): Bei klarem Wortlaut, nicht übereinstimmenden
  Materialien und einer Bestimmung, die wörtlich ohne Anwendungsgebiet bliebe, lässt RS0010053 das Stehenbleiben nicht zu,
  während der Satz des VwGH grundsätzlich keinen Raum für andere Methoden gibt. Die Anwendung von RS0010053 auf einen klaren
  Wortlaut ist eine Lesart.

## Spannungen

### Eindeutiger Wortlaut: ob nach anderen Methoden weitergefragt wird, beantworten die Rechtssätze verschieden
**Art:** Gerichte

**Wortlaut:** § 6 ABGB „Einem Gesetze darf in der Anwendung kein anderer Verstand beygelegt werden, als welcher aus der eigenthümlichen Bedeutung der Worte in ihrem Zusammenhange und aus der klaren Absicht des Gesetzgebers hervorleuchtet.“ (NOR12017696)

**Rechtsprechung:** VwGH ECLI:AT:VWGH:2022:RO2018080001.J03, 20. 12. 2022: »besteht für eine weitergehende Interpretation nach anderen Methoden grundsätzlich kein Raum mehr«.

OGH RS0031382: »Eine Gesetzesbestimmung erfordert ihre Auslegung nur dann, wenn sie mehrdeutig, mißverständlich oder unvollständig ist. Dabei begründet der äußerste mögliche Wortsinn die Grenze jeglicher Auslegung.«

OGH RS0008788 (10 ObS 313/91, 12. 11. 1991): »Die Gesetzesauslegung darf nicht bei der Wortinterpretation stehen bleiben.«

OGH RS0008765 (10 ObS 126/88, 6. 9. 1988): »Daß selbst der eindeutige Gesetzeswortlaut keine unübersteigbare Grenze juristischer Argumentation darstellt, beweist die in § 7 ABGB ausdrücklich angeordnete Analogie«.

Der VwGH-Satz erging zum ASVG und sagt ‚grundsätzlich‘. Beim OGH steht RS0031382 ihm nahe (sein zweiter Satz zum äußersten möglichen Wortsinn deckt sich mit RS0008788), RS0008788 und RS0008765 stehen zu ihm in Spannung; RS0008765 betrifft die Analogie, und sein Beisatz T2 schränkt ihn ein.

**Modell:** `vwghKeinRaum` und `korrekturAusgeschlossen` nebeneinander; `ogh_und_vwgh_in_spannung` zeigt einen Fall, in dem sie verschieden ausgehen. `ABGB.Auslegung.zulaessige` bleibt die VwGH-Lesart für alle Bereiche (Modellentscheidung).

## Nicht modelliert

* Ob ein Wortlaut eindeutig ist, ob ein Gesetz ‚relativ jung‘ ist und ob die Materialien ‚vollkommen‘ übereinstimmen: Wertungen
  als Eingabe.
* Die Analogie beim eindeutigen Wortlaut (nur der Satz, ob er eine Grenze ist); RS0008768 T4; die teleologische Reduktion
  (`ABGB.Auslegung.Reduktion`).
* Wie der OGH die Rechtssätze untereinander gewichtet (RS0008877: keine erschöpfende Rangordnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7 ABGB: eindeutiger Wortlaut bei OGH und VwGH (Issue #399) | `wortlaut_allein_nie_ja`, `korrektur_monoton`

namespace AustrianLawLean.ABGB.AuslegungWortlaut

open AustrianLawLean.Grundlagen.Rechtssatz (Gericht Rechtssatz)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder und_mono oder_mono Verfeinert)

/-! ## Rechtssätze -/

/-- OGH RS0008768, 6 Entscheidungen: junges Gesetz, klarer Wortlaut, übereinstimmende Materialien. -/
def rs0008768 : Rechtssatz :=
  { nummer := "RS0008768", gericht := .ogh, normen := ["ABGB §6", "ABGB §7"], entscheidungen := 6,
    leitsatz := "Stimmt bei einem relativ \"jungen\" Gesetz der klare, jeden Zweifel ausschließende Wortlaut einer Bestimmung mit der sich aus den Materialien ergebenden historisch-subjektiven Zweckdeklaration vollkommen überein, dann ist für eine diesen Gesetzeswortlaut \"korrigierende\", objektiv-teleologische Auslegung kein Raum." }

/-- OGH RS0008788, 21 Entscheidungen: Grenze jeglicher Auslegung ist der äußerste mögliche Wortsinn. -/
def rs0008788 : Rechtssatz :=
  { nummer := "RS0008788", gericht := .ogh, normen := ["ABGB §6", "ABGB Art. 4 § 6"], entscheidungen := 21,
    leitsatz := "Der übliche formale Wortsinn ist nur ein Hinweis für die Auslegung der Norm, nicht mehr; erst der äußerste mögliche Wortsinn steckt die Grenze jeglicher Auslegung ab, die auch mit den sonstigen Interpretationsmethoden nicht überschritten werden darf." }

/-! ## OGH: ist der eindeutige Wortlaut eine Grenze? (RS0008765 mit Beisatz T2) -/

/-- Die drei Umstände des Beisatzes T2 zu RS0008765 bei einem eindeutigen Wortlaut in seinem nächstliegenden Verständnis. -/
structure Verstaendnis where
  /-- Es provoziert offenbare Wertungswidersprüche in der Rechtsordnung. -/
  wertungswiderspruch : Wertung
  /-- Es ist mit dem Wertungskonsens der Rechtsgemeinschaft unvereinbar. -/
  konsensUnvereinbar : Wertung
  /-- Es läuft der ‚Natur der Sache‘ zuwider. -/
  naturWidrig : Wertung

/-- Gilt für diesen eindeutigen Wortlaut der Satz, er sei ‚keine unübersteigbare Grenze juristischer Argumentation‘ (RS0008765)?
    Nach T2 nicht, wenn alle drei Umstände fehlen. `.ja` sagt nicht, dass eine Analogie zulässig ist (dazu braucht es die planwidrige
    Lücke, `ABGB.Auslegung.Lage`). -/
def keineGrenze (v : Verstaendnis) : Wertung :=
  oder v.wertungswiderspruch (oder v.konsensUnvereinbar v.naturWidrig)

/-- **Satz (der Grundsatz gilt):** genau dann, wenn einer der drei Umstände vorliegt. Ausgewiesen: folgt aus `keineGrenze`. -/
theorem keineGrenze_ja_gdw (v : Verstaendnis) :
    keineGrenze v = .ja ↔ v.wertungswiderspruch = .ja ∨ v.konsensUnvereinbar = .ja ∨ v.naturWidrig = .ja := by
  obtain ⟨a, b, c⟩ := v
  cases a <;> cases b <;> cases c <;> decide

/-- **Satz (T2 nimmt den Grundsatz zurück):** genau dann, wenn alle drei Umstände fehlen. Ausgewiesen: folgt aus `keineGrenze`. -/
theorem keineGrenze_nein_gdw (v : Verstaendnis) :
    keineGrenze v = .nein ↔ v.wertungswiderspruch = .nein ∧ v.konsensUnvereinbar = .nein ∧ v.naturWidrig = .nein := by
  obtain ⟨a, b, c⟩ := v
  cases a <;> cases b <;> cases c <;> decide

/-- **Satz (monoton):** Wird eine offene Wertung entschieden, bleibt eine schon feststehende Antwort. -/
theorem keineGrenze_monoton (v w : Verstaendnis) (h1 : Verfeinert v.wertungswiderspruch w.wertungswiderspruch)
    (h2 : Verfeinert v.konsensUnvereinbar w.konsensUnvereinbar) (h3 : Verfeinert v.naturWidrig w.naturWidrig) :
    Verfeinert (keineGrenze v) (keineGrenze w) :=
  oder_mono h1 (oder_mono h2 h3)

/-- Jeder Ausgang kommt vor: ein Wertungswiderspruch genügt, drei Verneinungen ergeben `.nein`, sonst offen. -/
example : keineGrenze ⟨.ja, .offen, .offen⟩ = .ja ∧ keineGrenze ⟨.nein, .nein, .nein⟩ = .nein ∧
    keineGrenze ⟨.nein, .offen, .nein⟩ = .offen := by decide

/-- Beispiel zu `keineGrenze_monoton`: Das bejahte erste Merkmal bleibt, wenn die offenen entschieden werden. -/
example : Verfeinert (keineGrenze ⟨.ja, .offen, .offen⟩) (keineGrenze ⟨.ja, .nein, .nein⟩) :=
  keineGrenze_monoton _ _ (by decide) (by decide) (by decide)

/-! ## OGH: korrigierende, objektiv-teleologische Auslegung (RS0008768, RS0010053) -/

/-- Die Umstände aus RS0008768 und RS0010053. -/
structure Lage where
  /-- Das Gesetz ist ‚relativ jung‘ (RS0008768). -/
  relativJung : Wertung
  /-- Der Wortlaut ist klar und schließt jeden Zweifel aus (RS0008768). -/
  klarerWortlaut : Wertung
  /-- Er stimmt mit der Zweckangabe der Materialien vollkommen überein (RS0008768). -/
  materialienStimmen : Wertung
  /-- Die wörtliche Auslegung ließe einzelne Bestimmungen ohne Anwendungsgebiet (RS0010053). -/
  ohneAnwendungsgebiet : Wertung

/-- Fügt die Antwort zu den Voraussetzungen von RS0008768 (`r`) mit dem Fall von RS0010053 (`s`) zusammen: ausgeschlossen nur, wenn
    die Voraussetzungen vorliegen und der Fall nicht; nicht ausgeschlossen nur umgekehrt; sonst offen. -/
def zusammen : Wertung → Wertung → Wertung
  | .ja, .nein => .ja
  | .nein, .ja => .nein
  | _, _ => .offen

/-- Ist eine ‚korrigierende‘, objektiv-teleologische Auslegung ausgeschlossen? Abgebildet sind nur RS0008768 und RS0010053, nicht
    RS0031382. **Lesart:** RS0010053 spricht nicht von einem klaren Wortlaut und nicht von objektiv-teleologischer Korrektur; das
    Modell liest ‚nicht stehenbleiben‘ als ‚Korrektur nicht ausgeschlossen‘. -/
def korrekturAusgeschlossen (l : Lage) : Wertung :=
  zusammen (und l.relativJung (und l.klarerWortlaut l.materialienStimmen)) l.ohneAnwendungsgebiet

/-- **Satz (Ausschluss nach RS0008768 im Modell):** `.ja` genau dann, wenn das Gesetz relativ jung, der Wortlaut klar und die Materialien
    übereinstimmend sind und keine Bestimmung ohne Anwendungsgebiet bliebe. Ausgewiesen: folgt aus `korrekturAusgeschlossen`. -/
theorem korrektur_ja_gdw (l : Lage) :
    korrekturAusgeschlossen l = .ja ↔
      l.relativJung = .ja ∧ l.klarerWortlaut = .ja ∧ l.materialienStimmen = .ja ∧ l.ohneAnwendungsgebiet = .nein := by
  obtain ⟨a, b, c, d⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- **Satz (der Wortlaut allein ergibt im Modell keinen Ausschluss):** Steht nicht fest, dass das Gesetz relativ jung ist und die Materialien übereinstimmen,
    ist die Korrektur nie `.ja`, wie klar der Wortlaut auch ist. -/
theorem wortlaut_allein_nie_ja (l : Lage) (h : l.relativJung ≠ .ja ∨ l.materialienStimmen ≠ .ja) :
    korrekturAusgeschlossen l ≠ .ja := fun hj => by
  have h' := (korrektur_ja_gdw l).1 hj
  rcases h with h | h
  · exact h h'.1
  · exact h h'.2.2.1

/-- Beispiel zu `wortlaut_allein_nie_ja`: klarer Wortlaut, junges Gesetz, Materialien nicht gelesen. -/
example : korrekturAusgeschlossen ⟨.ja, .ja, .offen, .nein⟩ ≠ .ja :=
  wortlaut_allein_nie_ja _ (Or.inr (by decide))

/-- Jeder Ausgang kommt vor; treffen beide Rechtssätze zu, bleibt es offen. -/
example : korrekturAusgeschlossen ⟨.ja, .ja, .ja, .nein⟩ = .ja ∧ korrekturAusgeschlossen ⟨.ja, .ja, .nein, .ja⟩ = .nein ∧
    korrekturAusgeschlossen ⟨.ja, .ja, .ja, .ja⟩ = .offen ∧ korrekturAusgeschlossen ⟨.ja, .ja, .nein, .nein⟩ = .offen := by decide

/-- **Satz (monoton):** Wird eine offene Wertung entschieden, bleibt eine schon feststehende Antwort. -/
theorem korrektur_monoton (l m : Lage) (h1 : Verfeinert l.relativJung m.relativJung)
    (h2 : Verfeinert l.klarerWortlaut m.klarerWortlaut) (h3 : Verfeinert l.materialienStimmen m.materialienStimmen)
    (h4 : Verfeinert l.ohneAnwendungsgebiet m.ohneAnwendungsgebiet) :
    Verfeinert (korrekturAusgeschlossen l) (korrekturAusgeschlossen m) := by
  have zusammen_mono : ∀ r r' s s' : Wertung, Verfeinert r r' → Verfeinert s s' → Verfeinert (zusammen r s) (zusammen r' s') := by
    intro r r' s s'
    cases r <;> cases r' <;> cases s <;> cases s' <;> decide
  exact zusammen_mono _ _ _ _ (und_mono h1 (und_mono h2 h3)) h4

/-- Beispiel zu `korrektur_monoton`: Mit verneinten Materialien und dem Fall von RS0010053 steht `.nein` schon bei offenem Alter des
    Gesetzes fest. -/
example : Verfeinert (korrekturAusgeschlossen ⟨.offen, .ja, .nein, .ja⟩) (korrekturAusgeschlossen ⟨.ja, .ja, .nein, .ja⟩) :=
  korrektur_monoton _ _ (by decide) (by decide) (by decide) (by decide)

/-! ## VwGH und der Vergleich -/

/-- VwGH ECLI:AT:VWGH:2022:RO2018080001.J03: Bei klarem und eindeutigem Ergebnis des Wortlauts besteht für andere Methoden
    ‚grundsätzlich kein Raum‘ (`.ja`). Ohne eindeutigen Wortlaut sagt der Satz nichts (`.offen`, nicht `.nein`). Die Funktion gibt nur den Satz wieder (ausgewiesen). -/
def vwghKeinRaum : Wertung → Wertung
  | .ja => .ja
  | _ => .offen

/-- **Satz (Spannung):** Bei klarem Wortlaut, nicht übereinstimmenden Materialien und einer sonst sinnlosen Bestimmung sagt der Satz
    des VwGH ‚kein Raum‘, während die Lesart von RS0010053 die Korrektur nicht ausschließt. Ausgewiesen: folgt aus den beiden Definitionen; dass die
    Rechtssätze uneinheitlich sind, zeigen ihre Wortlaute. -/
theorem ogh_und_vwgh_in_spannung (l : Lage) (hk : l.klarerWortlaut = .ja) (hm : l.materialienStimmen = .nein)
    (hs : l.ohneAnwendungsgebiet = .ja) :
    vwghKeinRaum l.klarerWortlaut = .ja ∧ korrekturAusgeschlossen l = .nein := by
  obtain ⟨a, b, c, d⟩ := l
  subst hk hm hs
  cases a <;> decide

/-- Beispiel zu `ogh_und_vwgh_in_spannung`. -/
example : korrekturAusgeschlossen ⟨.ja, .ja, .nein, .ja⟩ = .nein :=
  (ogh_und_vwgh_in_spannung ⟨.ja, .ja, .nein, .ja⟩ rfl rfl rfl).2

/-- Der Satz des VwGH sagt ohne eindeutigen Wortlaut nichts. -/
example : vwghKeinRaum .ja = .ja ∧ vwghKeinRaum .nein = .offen ∧ vwghKeinRaum .offen = .offen := by decide

end AustrianLawLean.ABGB.AuslegungWortlaut
