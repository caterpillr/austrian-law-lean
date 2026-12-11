import AustrianLawLean.Grundlagen.Wertung

/-!
# Ehrenschutz im bürgerlichen Recht: Ehrenbeleidigung und Kreditschädigung (§ 1330 ABGB)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. ABGB (JGS Nr. 946/1811, Gesetzesnummer 10001622): § 1330 (`NOR12019074`). Keine kundgemachte künftige Fassung.

Zitate:
* **§ 1330 Abs 1:** „Wenn jemandem durch Ehrenbeleidigung ein wirklicher Schade oder Entgang des Gewinnes verursacht worden ist, so ist er berechtigt, den Ersatz zu fordern.“
* **§ 1330 Abs 2:** „Dies gilt auch, wenn jemand Tatsachen verbreitet, die den Kredit, den Erwerb oder das Fortkommen eines anderen gefährden und deren Unwahrheit er kannte oder kennen mußte. In diesem Falle kann auch der Widerruf und die Veröffentlichung desselben verlangt werden. Für eine nicht öffentlich vorgebrachte Mitteilung, deren Unwahrheit der Mitteilende nicht kennt, haftet er nicht, wenn er oder der Empfänger der Mitteilung an ihr ein berechtigtes Interesse hatte.“

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS (Rechtssätze; die Entscheidungen selbst nicht):

* **OGH RS0032212** (6 Ob 316/64 und weitere, zuletzt 1 Ob 67/24w, 19. 12. 2024): „"Tatsachen" sind hier Umstände, Ereignisse oder Eigenschaften mit einem greifbaren, für das Publikum erkennbaren und von ihm an Hand bestimmter oder doch zu ermittelnder Umstände auf seine Richtigkeit überprüfbaren Inhalt.“
* **OGH RS0031883:** „Bei der Beurteilung der Frage, ob "Tatsachen" verbreitet wurden, kommt es demnach immer auf den Gesamtzusammenhang und den dadurch vermittelten Gesamteindruck der beanstandeten Äußerungen an; das Verständnis des unbefangenen Durchschnittslesers oder Durchschnittshörers, nicht aber der subjektive Wille des Erklärenden ist maßgebend.“
* **OGH RS0115694:** „Unwahr ist eine Äußerung dann, wenn ihr sachlicher Kern im Zeitpunkt der Äußerung nicht mit der Wirklichkeit übereinstimmt (4 Ob 213/99y).“
* **OGH RS0079693:** „Der Wahrheitsbeweis ist schon dann als erbracht anzusehen, wenn er den Inhalt der Mitteilung im Wesentlichen bestätigt.“
* Rechtsprechung zur Meinungsfreiheit bei Äußerungen über andere (Art 10 EMRK) ist bei `StGB.Ehre` und `StGG.Schranken` gelesen; ihre Anwendung auf den Anspruch des § 1330 ist hier **nicht geprüft** (der Wortlaut des § 1330 kennt keine Rechtfertigung).

## Modell

`Abs1.beurteile` und `Abs2.beurteile` prüfen die Anspruchsvoraussetzungen mit Kleene-Verknüpfungen über `Wertung`. Abs 1 (Ehrenbeleidigung mit wirklichem Schaden oder Entgang des Gewinnes) gibt Ersatz; Abs 2 (Verbreitung kreditschädigender unwahrer Tatsachen) gibt Ersatz, Widerruf und Veröffentlichung des Widerrufs; Satz 3 nimmt eine nicht öffentliche Mitteilung bei fehlender Kenntnis und berechtigtem Interesse aus.
Der Anspruch ist `Folgen` (welche Rechtsfolgen zustehen), mit Offen-Ausgang.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Alle Wertungs-Felder haben die Voreinstellung `Wertung.offen`; keines entscheidet im Stillen. Ein offenes Merkmal ergibt `offen`, nie „kein Anspruch“; ein feststehendes `nein` schlägt jedes `offen` (`abs2_ohne_tatsache_kein_anspruch`).
* **Unwahrheit steht nicht im Modell fest:** Ob eine Tatsache unwahr ist und ob der Verbreiter es kannte oder kennen musste, ist Beweisfrage; das Modell nimmt beides als Wertung.

## Befunde

* **Der Widerruf gehört nur zu Abs 2 (`widerruf_nur_abs2`):** Abs 1 gibt Ersatz, aber nicht den Widerruf; Abs 2 gibt auch Widerruf und Veröffentlichung.
* **Der Schaden bei Abs 2 ist nicht geprüft:** Abs 2 beginnt mit „Dies gilt auch, wenn …“, knüpft also an die Rechtsfolge des Abs 1 (Ersatz des wirklichen Schadens oder des entgangenen Gewinnes) an. Das Modell gibt bei Abs 2 `ersatzUndWiderruf`, ohne einen Schaden zu prüfen: Der Ersatzanspruch besteht damit nur dem Grunde nach unter der Annahme, dass ein Schaden eintritt; der Widerruf setzt nach dem Wortlaut keinen Schaden voraus.
* **Abs 2 Satz 3 ist eine Haftungsausnahme (`privileg_satz3`):** Wer eine nicht öffentlich vorgebrachte Mitteilung macht, deren Unwahrheit er nicht kennt, haftet nicht, wenn er oder der Empfänger ein berechtigtes Interesse hatte. Der Wortlaut knüpft an „nicht kennt“ an, nicht an „kennen musste“: Das Privileg wirkt auch bei fahrlässiger Unkenntnis (Lesart des Wortlauts, Rechtsprechung dazu nicht gelesen).
* **Abs 1 nennt weder Wahrheit noch Rechtfertigung:** Der Wortlaut verlangt Ehrenbeleidigung, Kausalität und Schaden; ob Wahrheit oder Meinungsfreiheit den Anspruch ausschließt, ist im Modell keine Stufe (siehe Spannung unten und `StGG.Schranken`).

## Nicht modelliert

* Höhe des Ersatzes, Verschulden bei Abs 1, Verjährung, Unterlassungsanspruch (nicht im Wortlaut des § 1330 genannt) und der Anspruch nach § 16 ABGB oder § 6 MedienG (`MedienG.Entschaedigung`, Anschluss in `StGG.Schranken`).
* Beweislast und Beweiswürdigung im Einzelnen; die Abgrenzung von Werturteil und Tatsachenbehauptung im Einzelfall.

## Spannungen

### Meinungsfreiheit ohne Stufe im Wortlaut des § 1330
**Art:** Höchstgericht

**Wortlaut:** § 1330 Abs 1 ABGB „Wenn jemandem durch Ehrenbeleidigung ein wirklicher Schade oder Entgang des Gewinnes verursacht worden ist, so ist er berechtigt, den Ersatz zu fordern.“ (`NOR12019074`)

**Rechtsprechung:** Art 10 EMRK steht im Rang einer Verfassungsbestimmung (BVG BGBl. Nr. 59/1964, siehe `EMRK.Eingriff`); der Wortlaut des § 1330 enthält keine Abwägung mit der Meinungsfreiheit. Die Rechtssätze des OGH zu Art 10 (RS0075696, RS0075706) betreffen strafrechtliche Äußerungsdelikte, die Anwendung auf § 1330 ist nicht gelesen.

**Modell:** Das Modell folgt dem Wortlaut; die Eingriffsprüfung nach Art 10 EMRK steht neben dem Anspruch (`StGG.Schranken`), nicht in ihm.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.Ehre

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Rechtsfolgen, die dem Verletzten zustehen. -/
structure Folgen where
  /-- Ersatz des wirklichen Schadens oder des entgangenen Gewinnes. -/
  schadenersatz : Bool
  /-- Widerruf und Veröffentlichung des Widerrufs (nur Abs 2). -/
  widerrufUndVeroeffentlichung : Bool
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. -/
inductive Ergebnis where
  /-- Kein Anspruch (feststehend): ein Merkmal fehlt sicher oder die Haftung ist ausgeschlossen. -/
  | keinAnspruch
  /-- Der Anspruch besteht mit diesen Folgen. -/
  | anspruch (folgen : Folgen)
  /-- Nicht entschieden: mindestens eine Wertung ist offen. Weder „Anspruch“ noch „kein Anspruch“. -/
  | offen
  deriving DecidableEq, Repr

/-- Nur Ersatz (Abs 1). -/
def nurErsatz : Folgen := ⟨true, false⟩

/-- Ersatz, Widerruf und Veröffentlichung (Abs 2 Satz 1 und 2). -/
def ersatzUndWiderruf : Folgen := ⟨true, true⟩

/-- § 1330 Abs 1: Ehrenbeleidigung, durch die ein wirklicher Schaden oder Entgang des Gewinnes verursacht worden ist. -/
structure Abs1 where
  /-- Liegt eine Ehrenbeleidigung vor (Auslegung; Wertung)? -/
  ehrenbeleidigung : Wertung := .offen
  /-- Ist dadurch ein wirklicher Schaden oder Entgang des Gewinnes verursacht worden (Kausalität; Wertung)? -/
  schadenVerursacht : Wertung := .offen

/-- Abs 1: Anspruch auf Ersatz, wenn beide Voraussetzungen `ja` sind; `keinAnspruch` bei einem `nein`; sonst offen. -/
def Abs1.beurteile (s : Abs1) : Ergebnis :=
  match und s.ehrenbeleidigung s.schadenVerursacht with
  | .ja => .anspruch nurErsatz
  | .nein => .keinAnspruch
  | .offen => .offen

/-- § 1330 Abs 2: Verbreitung von Tatsachen, die den Kredit, den Erwerb oder das Fortkommen gefährden und deren Unwahrheit der Verbreiter kannte oder kennen musste. -/
structure Abs2 where
  /-- Sind die verbreiteten Äußerungen „Tatsachen“ (RS0032212, RS0031883: Gesamteindruck für den Durchschnittsleser)? -/
  tatsache : Wertung := .offen
  /-- Gefährden sie den Kredit, den Erwerb oder das Fortkommen eines anderen? -/
  gefaehrdet : Wertung := .offen
  /-- Sind sie unwahr (der sachliche Kern stimmt im Zeitpunkt der Äußerung nicht, RS0115694)? -/
  unwahr : Wertung := .offen
  /-- Kannte der Verbreiter die Unwahrheit? -/
  kenntnis : Wertung := .offen
  /-- Musste er die Unwahrheit kennen (Fahrlässigkeit)? -/
  kennenMuessen : Wertung := .offen
  /-- Wurde die Mitteilung öffentlich vorgebracht? -/
  oeffentlich : Wertung := .offen
  /-- Hatte der Mitteilende oder der Empfänger an der Mitteilung ein berechtigtes Interesse (Satz 3)? -/
  berechtigtesInteresse : Wertung := .offen

namespace Abs2

/-- Die Voraussetzungen der Sätze 1 und 2: Tatsache, Gefährdung, Unwahrheit und Kenntnis oder Kennenmüssen. -/
def voraussetzungen (s : Abs2) : Wertung :=
  und (und s.tatsache s.gefaehrdet) (und s.unwahr (oder s.kenntnis s.kennenMuessen))

/-- Das Privileg des Satzes 3: nicht öffentlich vorgebracht, Unwahrheit nicht gekannt, berechtigtes Interesse. -/
def privileg (s : Abs2) : Wertung :=
  und (und (nicht s.oeffentlich) (nicht s.kenntnis)) s.berechtigtesInteresse

/-- § 1330 Abs 2: Anspruch auf Ersatz, Widerruf und Veröffentlichung des Widerrufs, wenn die Voraussetzungen `ja` und das Privileg `nein` sind;
    kein Anspruch, wenn die Voraussetzungen `nein` sind oder das Privileg `ja`; sonst offen. -/
def beurteile (s : Abs2) : Ergebnis :=
  if voraussetzungen s = .nein ∨ privileg s = .ja then .keinAnspruch
  else if voraussetzungen s = .ja ∧ privileg s = .nein then .anspruch ersatzUndWiderruf
  else .offen

/-- Beispiel: alle Voraussetzungen bejaht, Mitteilung öffentlich. -/
def vollstaendig : Abs2 :=
  { tatsache := .ja, gefaehrdet := .ja, unwahr := .ja, kenntnis := .nein, kennenMuessen := .ja, oeffentlich := .ja, berechtigtesInteresse := .nein }

/-- Alle Ausgänge am Beispiel. -/
example :
    beurteile vollstaendig = .anspruch ersatzUndWiderruf ∧
    beurteile { vollstaendig with tatsache := .nein } = .keinAnspruch ∧
    beurteile { vollstaendig with tatsache := .offen } = .offen ∧
    beurteile { vollstaendig with oeffentlich := .nein, berechtigtesInteresse := .ja } = .keinAnspruch ∧
    beurteile { vollstaendig with oeffentlich := .nein, berechtigtesInteresse := .offen } = .offen := by
  decide

/-- **Satz (ohne Tatsache kein Anspruch):** Ist die Äußerung feststehend keine Tatsache (Werturteil), besteht kein Anspruch nach Abs 2, auch wenn die übrigen Merkmale offen sind. -/
theorem abs2_ohne_tatsache_kein_anspruch (s : Abs2) (h : s.tatsache = .nein) : beurteile s = .keinAnspruch := by
  simp [beurteile, voraussetzungen, h, und]

/-- **Satz (Privileg des Satzes 3):** Eine nicht öffentliche Mitteilung, deren Unwahrheit der Mitteilende nicht kennt (`nein`), mit berechtigtem Interesse (`ja`), begründet keinen Anspruch,
    auch wenn der Mitteilende sie hätte kennen müssen. -/
theorem privileg_satz3 (s : Abs2) (h1 : s.oeffentlich = .nein) (h2 : s.kenntnis = .nein) (h3 : s.berechtigtesInteresse = .ja) :
    beurteile s = .keinAnspruch := by
  simp [beurteile, privileg, h1, h2, h3, nicht, und]

end Abs2

/-- Beispiel (Abs 1): Ehrenbeleidigung und Schaden bejaht. -/
example : (Abs1.beurteile { ehrenbeleidigung := .ja, schadenVerursacht := .ja }) = .anspruch nurErsatz ∧
    (Abs1.beurteile { ehrenbeleidigung := .ja, schadenVerursacht := .nein }) = .keinAnspruch ∧
    (Abs1.beurteile { ehrenbeleidigung := .ja, schadenVerursacht := .offen }) = .offen := by
  decide

/-- **Satz (Widerruf nur bei Abs 2):** Abs 1 gibt nie Widerruf und Veröffentlichung; Abs 2 gibt sie immer, wenn der Anspruch besteht. -/
theorem widerruf_nur_abs2 (s : Abs1) (f : Folgen) (h : s.beurteile = .anspruch f) : f.widerrufUndVeroeffentlichung = false := by
  unfold Abs1.beurteile at h
  split at h <;> first | (injection h with h'; subst h'; rfl) | (simp at h)

/-- Gegenstück zu `widerruf_nur_abs2`: Besteht der Anspruch nach Abs 2, sind Widerruf und Veröffentlichung dabei. -/
theorem abs2_gibt_widerruf (s : Abs2) (f : Folgen) (h : s.beurteile = .anspruch f) : f.widerrufUndVeroeffentlichung = true := by
  unfold Abs2.beurteile at h
  split at h <;> first | (injection h with h'; subst h'; rfl) | (simp at h) | (split at h <;> first | (injection h with h'; subst h'; rfl) | (simp at h))

end AustrianLawLean.ABGB.Ehre
