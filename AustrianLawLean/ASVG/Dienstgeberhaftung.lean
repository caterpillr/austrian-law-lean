import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Dienstgeberhaftungsprivileg (§ 333 ASVG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ASVG (Gesetzesnummer 10008147):
§ 333 (`NOR12093871`). Eine Abfrage mit `--datum 2027-07-01` liefert dieselbe Dokumentnummer; eine
künftige Fassung ist nicht bekannt.

Zitate:
* **§ 333 Abs 1 ASVG:** „Der Dienstgeber ist dem Versicherten zum Ersatz des Schadens, der diesem
  durch eine Verletzung am Körper infolge eines Arbeitsunfalles oder durch eine Berufskrankheit
  entstanden ist, nur verpflichtet, wenn er den Arbeitsunfall (die Berufskrankheit) vorsätzlich
  verursacht hat. Diese Einschränkung gilt auch gegenüber den Hinterbliebenen des Versicherten, wenn
  dessen Tod auf die körperliche Verletzung infolge des Arbeitsunfalles oder auf die Berufskrankheit
  zurückzuführen ist.“
* **§ 333 Abs 2 ASVG:** „Hat der Dienstgeber den Arbeitsunfall (die Berufskrankheit) vorsätzlich
  verursacht, so vermindert sich der Schadenersatzanspruch des Versicherten oder seiner
  Hinterbliebenen um die Leistungen aus der gesetzlichen Unfallversicherung.“
* **§ 333 Abs 3 ASVG:** „Die Bestimmungen der Abs. 1 und 2 sind, unbeschadet der Bestimmungen des
  § 477, nicht anzuwenden, wenn der Arbeitsunfall durch ein Verkehrsmittel eingetreten ist, für
  dessen Betrieb auf Grund gesetzlicher Vorschrift eine erhöhte Haftpflicht besteht. Der Dienstgeber
  haftet nur bis zur Höhe der aus einer bestehenden Haftpflichtversicherung zur Verfügung stehenden
  Versicherungssumme, es sei denn, daß der Versicherungsfall durch den Dienstgeber vorsätzlich
  verursacht worden ist.“
* **§ 333 Abs 4 ASVG:** „Die Bestimmungen des Abs. 1 und 2 gelten auch für Ersatzansprüche
  Versicherter und ihrer Hinterbliebenen gegen gesetzliche oder bevollmächtigte Vertreter des
  Unternehmers und gegen Aufseher im Betrieb.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ASVG §333" / "§333 Abs1" / "§333 Abs3" --gericht Justiz --text`.
* **RS0085236 (OGH):** »Durch § 333 Abs 1 ASVG werden alle sich aus einem Arbeitsunfall ergebenden
  Schadenersatzansprüche, soweit sie Personenschäden betreffen und sich gegen den Dienstgeber oder
  die ihm Gleichgestellten richten, abschließend geregelt und damit alle anderen Haftungsgründe,
  insbesondere auch die Bestimmungen des ABGB, des EKHG oder anderer Haftpflichtvorschriften,
  ausgeschlossen.« Auch die Haftung für Gehilfen (§§ 1313a, 1315 ABGB) und die Halterhaftung nach
  dem EKHG sind danach ausgeschlossen. Umgesetzt in `ergebnis` (Personenschaden: kein Ersatz ohne
  Vorsatz, unabhängig vom Haftungsgrund).
* **RS0031306 (OGH):** »Die Einschränkung der zivilrechtlichen Haftung nach § 333 ASVG bezieht sich
  auf alle Schadenersatzansprüche, auch auf Schmerzengeld.«
* **RS0122877 (OGH):** Dem nicht vorsätzlich schädigenden Dienstgeber kommt die Haftungsbefreiung
  auch bei Verletzung der Streupflicht und bei Wegehalterhaftung (§ 1319a ABGB) zugute.
* **RS0085140 (OGH):** »Die Ausnahmeregelung des § 333 Abs 3 ASVG setzt voraus, dass der zu ersetzende
  Schaden von einer Haftpflichtversicherung gedeckt ist.« Umgesetzt als Eingabe `versicherungssumme`
  für Abs 3; ein nicht gedeckter Schaden ist darin als Summe 0 abzubilden (Anwendung).
* **RS0017545 (OGH):** § 333 schließt Ersatzansprüche nach dem ABGB gegen einen Zweitschädiger nicht
  aus. Nicht modelliert; Anwendung: Das Privileg schützt nur den Dienstgeber und die Gleichgestellten
  des Abs 4.

## Befunde

* **Leicht und grob fahrlässig bleibt folgenlos (`personenschaden_nur_bei_vorsatz`):** Verursacht
  der Dienstgeber einen Arbeitsunfall mit Personenschaden leicht oder grob fahrlässig, haftet er nach
  § 333 Abs 1 nicht auf Schadenersatz (insbesondere nicht auf Schmerzengeld); nur bei Vorsatz.
  Voraussetzung im Modell: kein Verkehrsmittel mit erhöhter Haftpflicht.
* **Sachschäden bleiben (`sachschaden_bleibt`):** Das Privileg betrifft nur Verletzungen am Körper;
  für Sachschäden gelten die allgemeinen Regeln.
* **Bei Vorsatz Abzug (`vorsatz_abzug_nie_mehr`):** Hat der Dienstgeber vorsätzlich verursacht, mindert
  sich der Anspruch um die Leistungen der Unfallversicherung; er wird nie größer als der Schaden.
* **Verkehrsmittel (`verkehrsmittel_ohne_privileg`, `verkehrsmittel_begrenzt_ohne_vorsatz`):** Bei
  einem Verkehrsmittel mit erhöhter Haftpflicht gilt Abs 1 nicht; der Dienstgeber haftet bis zur
  Versicherungssumme, bei Vorsatz unbegrenzt. Satz 2 spricht nur vom Dienstgeber; für Vertreter und
  Aufseher gibt das Modell in diesem Fall keine Antwort (`verkehrsmittel_vertreter_nicht_geregelt`).
* **Kollegen nicht geregelt (`kollege_nicht_geregelt`):** § 333 Abs 4 nennt nur gesetzliche oder
  bevollmächtigte Vertreter und Aufseher; für andere Schädiger gibt das Modell keine Antwort.

**Annahmen:** (1) Ob Vorsatz vorliegt, ist Eingabe; das Modell setzt Vorsatz mit `Verschuldensgrad.
vorsatz` aus `ABGB/Schadenersatz.lean` gleich („böse Absicht“); die Vorsatzform (Absicht, Eventual-
vorsatz) und dass der Vorsatz auch die Verletzungsfolge umfassen muss, sind nicht modelliert. (2) Dass
ein Arbeitsunfall oder eine Berufskrankheit vorliegt, ist Eingabe (siehe `ASVG/Arbeitsunfall.lean`).

## Nicht modelliert

* § 477 ASVG (Vorbehalt in Abs 3), Rückgriff des Unfallversicherungsträgers (§§ 332, 334, 335, 337),
  Haftung anderer Schädiger (Arbeitskollegen, Zweitschädiger, Besteller und Werkunternehmer nach
  RS0021827, RS0085266), Eingliederung in den Betrieb (RS0084993, RS0085264).
* Ob ein Verkehrsmittel „erhöhte Haftpflicht“ hat (etwa Kraftfahrzeug nach EKHG, siehe
  `EKHG/Haftung.lean`) ist Eingabe; Mitverschulden und Höhe des Schadens im Einzelnen
  (`ABGB/Schadenersatz.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 333 ASVG, OGH RS0085236, RS0031306, RS0085140 | `personenschaden_nur_bei_vorsatz`, `sachschaden_bleibt`, `verkehrsmittel_begrenzt_ohne_vorsatz`

namespace AustrianLawLean.ASVG.Dienstgeberhaftung

open ABGB.Schadenersatz

/-- Art des Schadens: Verletzung am Körper (Personenschaden, auch Tod) oder Sachschaden. -/
inductive Schadensart where
  | koerper
  | sache
  deriving DecidableEq, Repr

/-- Wer den Unfall verursacht hat (§ 333 Abs 1 und 4). -/
inductive Schaediger where
  /-- Der Dienstgeber (Abs 1). -/
  | dienstgeber
  /-- Gesetzlicher oder bevollmächtigter Vertreter des Unternehmers oder Aufseher im Betrieb
      (Abs 4). -/
  | vertreterOderAufseher
  /-- Anderer Schädiger (etwa Arbeitskollege, Dritter): von § 333 nicht erfasst. -/
  | anderer
  deriving DecidableEq, Repr

/-- Wer Ersatz verlangt. -/
inductive Anspruchsteller where
  | versicherter
  /-- Hinterbliebene; `todInfolge`: Der Tod ist auf die körperliche Verletzung durch den Arbeitsunfall oder auf die Berufskrankheit
      zurückzuführen. -/
  | hinterbliebene (todInfolge : Bool)
  deriving DecidableEq, Repr

/-- Sachverhalt für § 333. -/
structure Fall where
  /-- Art des Schadens. -/
  schaden : Schadensart
  /-- Es liegt ein Arbeitsunfall oder eine Berufskrankheit vor (§ 333 Abs 1). -/
  arbeitsunfallOderBK : Bool
  /-- Wer verursacht hat. -/
  schaediger : Schaediger
  /-- Verschuldensgrad des Schädigers nach dem ABGB. -/
  verschulden : Verschuldensgrad
  /-- Der Unfall trat durch ein Verkehrsmittel ein, für dessen Betrieb kraft Gesetzes eine erhöhte
      Haftpflicht besteht (Abs 3 Satz 1). -/
  verkehrsmittelErhoehteHaftpflicht : Bool := false
  /-- Wer den Anspruch erhebt (Abs 1 Satz 2). -/
  anspruch : Anspruchsteller := .versicherter
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Haftungsprivilegs. -/
inductive Ergebnis where
  /-- § 333 Abs 1 und 4: Kein Schadenersatzanspruch, weil nicht vorsätzlich verursacht. -/
  | keinErsatz
  /-- Abs 1 letzter Halbsatz und Abs 2: Haftung bei Vorsatz; der Anspruch mindert sich um die
      Leistungen aus der Unfallversicherung (Betrag in Cent). -/
  | ersatzNachAbzugUV (betrag : Nat)
  /-- § 333 trifft nicht zu (Sachschaden, kein Arbeitsunfall) oder Abs 3 hebt Abs 1 und 2 auf: die
      allgemeinen Haftungsregeln gelten, bei Abs 3 ohne Vorsatz begrenzt auf die Versicherungssumme
      (`some summe`), sonst unbegrenzt (`none`). -/
  | allgemeineRegeln (grenze : Option Nat)
  /-- Das Modell enthält keine Regel: anderer Schädiger (Arbeitskollegen und andere) oder Hinterbliebene, deren Anspruch nicht an einen
      Tod infolge des Unfalls oder der Berufskrankheit anknüpft. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 333: Ergebnis für einen Schaden `schaden` Cent bei Leistungen `uvLeistung` Cent der
    Unfallversicherung und einer Versicherungssumme `versicherungssumme` Cent der Haftpflicht-
    versicherung (nur für Abs 3). Reihenfolge: (1) Sachschaden oder kein Arbeitsunfall: § 333 greift
    nicht. (2) Anderer Schädiger, oder Hinterbliebene ohne Tod infolge (Abs 1 Satz 2 sagt dazu nichts): nicht geregelt. (3) Verkehrsmittel mit erhöhter Haftpflicht:
    Abs 1 und 2 nicht anzuwenden, Haftung des Dienstgebers bis zur Versicherungssumme, bei Vorsatz
    unbegrenzt; für Vertreter und Aufseher keine Regel im Modell (Satz 2 nennt nur den Dienstgeber).
    (4) Sonst Abs 1 und 2: nur bei Vorsatz Ersatz, gemindert um die Leistungen der Unfallversicherung.
    @key 10008147/p333/abs1/satz1
    @key 10008147/p333/abs1/satz2
    @key 10008147/p333/abs2
    @key 10008147/p333/abs3/satz1
    @key 10008147/p333/abs3/satz2
    @key 10008147/p333/abs4 -/
def ergebnis (f : Fall) (schaden uvLeistung versicherungssumme : Nat) : Ergebnis :=
  if f.schaden = .sache || !f.arbeitsunfallOderBK then .allgemeineRegeln none
  else if f.schaediger = .anderer || f.anspruch = .hinterbliebene false then .nichtGeregelt
  else if f.verkehrsmittelErhoehteHaftpflicht then
    (if f.schaediger ≠ .dienstgeber then .nichtGeregelt
     else if f.verschulden = .vorsatz then .allgemeineRegeln none
     else .allgemeineRegeln (some versicherungssumme))
  else if f.verschulden = .vorsatz then .ersatzNachAbzugUV (schaden - uvLeistung)
  else .keinErsatz

/-- § 333 Abs 1 Satz 2: Stirbt der Versicherte infolge der Verletzung, gilt für die Hinterbliebenen dieselbe Einschränkung wie für ihn;
    ohne Tod infolge sagt der Satz nichts. -/
example :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber, verschulden := .grob,
               anspruch := .hinterbliebene true } 1000 0 0 = .keinErsatz ∧
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber, verschulden := .vorsatz,
               anspruch := .hinterbliebene true } 1000 400 0 = .ersatzNachAbzugUV 600 ∧
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber, verschulden := .grob,
               anspruch := .hinterbliebene false } 1000 0 0 = .nichtGeregelt ∧
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber, verschulden := .grob,
               anspruch := .versicherter } 1000 0 0 = .keinErsatz := by decide

/-! ## Sätze -/

/-- § 333 Abs 1: Dienstgeber, Arbeitsunfall, Personenschaden, kein Verkehrsmittel mit erhöhter
    Haftpflicht: Bei keinem Verschulden, leichter oder grober Fahrlässigkeit gibt es keinen Ersatz;
    bei Vorsatz gibt es Ersatz (nach Abzug), nie ein anderes Ergebnis. -/
theorem personenschaden_nur_bei_vorsatz (g : Verschuldensgrad) (s u v : Nat)
    (a : Schaediger) (h : a ≠ .anderer) :
    (g ≠ .vorsatz →
      ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := a, verschulden := g }
        s u v = .keinErsatz) ∧
    (g = .vorsatz →
      ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := a, verschulden := g }
        s u v = .ersatzNachAbzugUV (s - u)) := by
  cases a <;> cases g <;> simp [ergebnis] at h ⊢

/-- Insbesondere: Grobe Fahrlässigkeit des Dienstgebers genügt nicht (Schmerzengeld, RS0031306). -/
theorem grobe_fahrlaessigkeit_genuegt_nicht (s u v : Nat) :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .grob } s u v = .keinErsatz := by
  simp [ergebnis]

/-- Sachschäden bleiben bei jedem Verschulden bei den allgemeinen Regeln (§ 333 Abs 1 spricht nur von
    Verletzung am Körper). -/
theorem sachschaden_bleibt (f : Fall) (h : f.schaden = .sache) (s u v : Nat) :
    ergebnis f s u v = .allgemeineRegeln none := by
  simp [ergebnis, h]

/-- Ohne Arbeitsunfall gilt § 333 nicht. -/
theorem ohne_arbeitsunfall_kein_privileg (f : Fall) (h : f.arbeitsunfallOderBK = false)
    (s u v : Nat) : ergebnis f s u v = .allgemeineRegeln none := by
  simp [ergebnis, h]

/-- Bei Vorsatz mindert der Abzug den Anspruch nie über den Schaden hinaus. -/
theorem vorsatz_abzug_nie_mehr (f : Fall) (s u v b : Nat)
    (h : ergebnis f s u v = .ersatzNachAbzugUV b) : b ≤ s := by
  unfold ergebnis at h
  split at h
  · simp at h
  split at h
  · simp at h
  split at h
  · split at h
    · simp at h
    · split at h <;> simp at h
  split at h
  · simp at h
    omega
  · simp at h

/-- Verkehrsmittel mit erhöhter Haftpflicht: Das Privileg entfällt (nie `keinErsatz`). -/
theorem verkehrsmittel_ohne_privileg (f : Fall) (h : f.verkehrsmittelErhoehteHaftpflicht = true)
    (s u v : Nat) : ergebnis f s u v ≠ .keinErsatz := by
  intro hk
  unfold ergebnis at hk
  simp only [h] at hk
  repeat' split at hk
  all_goals simp_all

/-- Verkehrsmittel ohne Vorsatz: Haftung nur bis zur Versicherungssumme (Abs 3 Satz 2), bei
    Personenschaden aus Arbeitsunfall und Dienstgeber. -/
theorem verkehrsmittel_begrenzt_ohne_vorsatz (g : Verschuldensgrad) (hg : g ≠ .vorsatz)
    (s u v : Nat) :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := g, verkehrsmittelErhoehteHaftpflicht := true } s u v
      = .allgemeineRegeln (some v) := by
  cases g <;> simp [ergebnis] at hg ⊢

/-- Verkehrsmittel mit erhöhter Haftpflicht und Vertreter oder Aufseher als Schädiger: § 333 Abs 3
    Satz 2 begrenzt nur die Haftung des Dienstgebers; das Modell gibt keine Antwort. -/
theorem verkehrsmittel_vertreter_nicht_geregelt (g : Verschuldensgrad) (s u v : Nat) :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .vertreterOderAufseher,
               verschulden := g, verkehrsmittelErhoehteHaftpflicht := true } s u v
      = .nichtGeregelt := by
  simp [ergebnis]

/-- Kollegen und andere Schädiger: nicht geregelt (nur bei Personenschaden aus Arbeitsunfall). -/
theorem kollege_nicht_geregelt (g : Verschuldensgrad) (s u v : Nat) :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .anderer,
               verschulden := g } s u v = .nichtGeregelt := by
  simp [ergebnis]

/-! ## Beispiele (Nicht-Leerheit, alle Ausgänge) -/

/-- Beispiel: Dienstgeber leicht fahrlässig, Arbeitsunfall mit Verletzung: kein Ersatz; mit Vorsatz
    Ersatz von 100 000 Cent Schaden abzüglich 30 000 Cent Unfallversicherungsleistung; Sachschaden:
    allgemeine Regeln. -/
example :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .leicht } 100000 30000 0 = .keinErsatz ∧
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .vorsatz } 100000 30000 0 = .ersatzNachAbzugUV 70000 ∧
    ergebnis { schaden := .sache, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .leicht } 100000 30000 0 = .allgemeineRegeln none := by
  decide

/-- Beispiel Verkehrsmittel: Haftpflichtversicherung 50 000 000 Cent, ohne Vorsatz begrenzt, mit Vorsatz
    unbegrenzt; Kollege: nicht geregelt. -/
example :
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .grob, verkehrsmittelErhoehteHaftpflicht := true } 100000 0 50000000
      = .allgemeineRegeln (some 50000000) ∧
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber,
               verschulden := .vorsatz, verkehrsmittelErhoehteHaftpflicht := true } 100000 0 50000000
      = .allgemeineRegeln none ∧
    ergebnis { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .anderer,
               verschulden := .leicht } 100000 0 0 = .nichtGeregelt := by
  decide

end AustrianLawLean.ASVG.Dienstgeberhaftung
