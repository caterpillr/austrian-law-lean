import AustrianLawLean.ASVG.Krankengeld
import AustrianLawLean.ASVG.Kostenerstattung
import AustrianLawLean.ASVG.Rezeptgebuehr
import AustrianLawLean.EFZG.Krankenstand
import AustrianLawLean.AngG.Entgeltfortzahlung

/-!
# Fall 2.16: Krankengeld nach der Entgeltfortzahlung

## Sachverhalt

Bernd arbeitet seit 1. März 2020 als Tischler (Arbeiter) in einer Tischlerei, hat also sechs
vollendete Dienstjahre, ist durchgehend krankenversichert und verdient im Schnitt 80 Euro je
Kalendertag (Bemessungsgrundlage 8 000 Cent; 56 000 Cent je Woche). Am Montag, dem 2. November 2026,
reißt er sich beim Sport das Kreuzband (eine Krankheit, kein Arbeitsunfall; Selbstverschulden
nach § 2 Abs 1 EFZG liegt nicht vor). Seine Frau meldet die Arbeitsunfähigkeit noch am selben
Tag der Kasse. Der Krankenstand dauert 20 Wochen (140 Tage). Bernd geht dazu einmal privat zu einem
Wahlarzt, der 120 Euro verlangt, während der Kassentarif für dieselbe Leistung 60 Euro beträgt.

Wie viel Geld bekommt Bernd im Krankenstand vom Arbeitgeber und wie viel von der Kasse, und ab
wann? Wie viel bekommt er für die Wahlarztrechnung zurück? Und was wäre, wenn er erst fünf Monate
im Betrieb wäre und 30 Wochen krank bliebe?

## Was der Fall zeigt

Zwei Systeme laufen nacheinander: Der Arbeitgeber zahlt das Entgelt nach § 2 EFZG (bei Angestellten
nach § 8 AngG, gleich lang: `bernd_angleichung`), die Kasse das Krankengeld nach den §§ 138 bis 143
ASVG. Das Krankengeld gibt es seit dem vierten Tag, aber es ruht, solange mehr als die Hälfte des
Entgelts weitergezahlt wird.

* **Wochen 1 bis 8: Krankengeld ruht ganz (`bernd_tage`):** Der Arbeitgeber zahlt das volle Entgelt
  (acht Wochen bei sechs Dienstjahren). Die Tage 1 bis 3 sind Wartetage, ab dem vierten Tag ruht das
  Krankengeld wegen der Weiterleistung von mehr als 50 Prozent (§ 143 Abs 1 Z 3).
* **Wochen 9 bis 12: Krankengeld zur Hälfte (`bernd_tage`):** Der Arbeitgeber zahlt das halbe
  Entgelt, genau 50 Prozent: Das Krankengeld ruht zur Hälfte. Es beträgt wegen des 43. Tags schon 60
  Prozent der Bemessungsgrundlage (4 800 Cent), also zur Hälfte 2 400 Cent je Tag.
* **Ab Woche 13: Krankengeld voll (`bernd_tage`, `bernd_ab_woche_13`):** Die Fortzahlung ist
  zu Ende. Die Kasse zahlt 60 Prozent der Bemessungsgrundlage (4 800 Cent) je Kalendertag, bis zur
  Höchstdauer von 52 Wochen (364 Tage), weil Bernd in den letzten zwölf Monaten mindestens sechs
  Monate versichert war.
* **Summe (`bernd_summen`):** In den 140 Tagen zahlt der Arbeitgeber 560 000 Cent (8 Wochen voll und
  4 Wochen halb, je 56 000 Cent Wochenentgelt), die Kasse 336 000 Cent (28 Tage zu 2 400 und 56 Tage
  zu 4 800 Cent). Zusammen 896 000 Cent, also 80 Prozent des Entgelts von 1 120 000 Cent für 20
  Wochen (Ersatzrate ohne Beiträge und Steuern).
* **Kurze Betriebszugehörigkeit (`variante_neu_im_betrieb`):** Wer erst fünf Monate krankenversichert
  ist, hat nur 26 Wochen (182 Tage) Krankengeld; ab Tag 183 gebührt nichts mehr, auch wenn die
  Krankheit weitergeht (§ 139 Abs 1 Satz 1). Der Arbeitgeber zahlt dann nur sechs Wochen voll und
  vier halb.
* **Meldung (`bernd_meldung`):** Wäre die Arbeitsunfähigkeit erst am 20. Tag gemeldet worden (nicht
  innerhalb einer Woche), ruhte das Krankengeld bis dahin (§ 143 Abs 1 Z 1, Abs 2); ab dem Meldetag
  läuft es. Die rückwirkende Gewährung aus besonderen Gründen (Abs 2 Satz 2) ist nicht modelliert.
* **Wahlarzt (`bernd_wahlarzt`):** Die Kasse ersetzt 80 Prozent des Kassentarifs, also 4 800 Cent;
  die restlichen 7 200 Cent bleiben bei Bernd. Das Honorar ändert die Erstattung
  nicht, solange es nicht darunter liegt (das Mehr an Honorar trägt Bernd allein; die Satzungen deckeln die
  Erstattung mit dem tatsächlichen Honorar, hier 120 Euro). Die 80 Prozent gelten nach dem geltenden Wortlaut des § 131 Abs 1
  auch für ärztliche Hilfe (eine Neufassung mit Satzungshöhe ist nach § 718 Abs 4 aufgeschoben); die Satzung der Kasse von Bernd
  ist nicht geprüft.
* **Rezeptgebühr (`bernd_rezept`):** Für 2026 ist die Rezeptgebühr nach § 809 Abs 3 ASVG „nicht zu
  vervielfachen“ und bleibt bei 7,55 Euro (755 Cent; Betrag von 2025 nach BGBl. II Nr. 417/2024); eine neue
  Kundmachung gibt es für 2026 nicht. Mit besonderer sozialer Schutzbedürftigkeit wäre sie 0, ebenso bei
  einem Heilmittel, das die Kasse nicht auf ihre Rechnung übernimmt.

Hinweis zu Fall 2.4: Dort stand früher, das Krankengeld gebe es erst ab der 13. Woche. Genauer: Der
Anspruch besteht ab dem vierten Tag und ruht während der Fortzahlung ganz oder zur Hälfte; voll wird
er erst ab der 13. Woche ausbezahlt. Fall 2.4 schließt jetzt an `ASVG/Krankengeld.lean` an
(`anna_krankengeld`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: ASVG § 138 (`NOR40276435`), § 139 (`NOR40276436`), § 141 (`NOR40188781`), § 143
(`NOR40206228`), § 131 (`NOR40211065`), § 136 (`NOR40269464`); EFZG § 2 (`NOR40198617`); AngG § 8
(`NOR40216910`).

## Nicht modelliert

* Die Berechnung der Bemessungsgrundlage (§§ 125, 126 ASVG; hier 80 Euro angenommen), das echte
  Wochenmitte-Modell der Fortzahlung, Sonderzahlungen.
* Verlängerung durch Satzung, Wiedereingliederungsgeld, Pension und Krankengeld, neuer Anspruch
  nach Ablauf der Höchstdauer (§ 139 Abs 2 bis 5).
* Steuern und Beiträge, Anrechnung von Entgelt auf das Krankengeld im Einzelnen, Kündigung im
  Krankenstand (siehe Fall 2.4).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 2.16: Krankengeld nach der Entgeltfortzahlung | `bernd_tage`, `bernd_summen`, `variante_neu_im_betrieb`

namespace AustrianLawLean.Faelle.Krankengeldbezug

open ASVG.Krankengeld

/-- Bernds Krankenstand: Krankheit, sechs vollendete Dienstjahre, nichts verbraucht. -/
def bernd : EFZG.Krankenstand.Krankenstand := { dienstjahre := 6 }

/-- Bernd als Versicherter: 80 Euro je Kalendertag, 12 Versicherungsmonate, rechtzeitig gemeldet. -/
def berndV : Versicherter := { bemessungsgrundlage := 8000 }

/-- Ergebnis am Tag `t` für Bernd. -/
def erg (t : Nat) : Ergebnis := tagesErgebnis berndV (fortzahlungProzentEfzg bernd t) t

/-- Die drei Phasen und die Wartetage: Wartetag (Tag 3), Ruhen ganz (Tag 4 bis 56), zur Hälfte (Tag
    57 bis 84), danach voll (ab Tag 85). -/
theorem bernd_tage :
    erg 1 = .wartetag ∧ erg 3 = .wartetag ∧ erg 4 = .ruhtGanz ∧ erg 56 = .ruhtGanz ∧
    erg 57 = .gebuehrtZurHaelfte 2400 ∧ erg 84 = .gebuehrtZurHaelfte 2400 ∧
    erg 85 = .gebuehrt 4800 ∧ erg 140 = .gebuehrt 4800 ∧ erg 364 = .gebuehrt 4800 ∧
    erg 365 = .hoechstdauerErreicht := by
  decide

/-- Ab dem 85. Tag (Woche 13) gebührt das Krankengeld voll: Anwendung des allgemeinen Satzes
    `krankengeld_nach_ende_der_fortzahlung` auf Bernd. -/
theorem bernd_ab_woche_13 (t : Nat) (h1 : 85 ≤ t) (h2 : t ≤ 364) :
    erg t = .gebuehrt (8000 * 60 / 100) := by
  have h : 7 * (EFZG.Krankenstand.volleWochenKrankheit bernd.dienstjahre + 4) < t := by
    have : EFZG.Krankenstand.volleWochenKrankheit bernd.dienstjahre = 8 := by decide
    omega
  exact krankengeld_nach_ende_der_fortzahlung berndV bernd t rfl rfl rfl h rfl rfl
    (by have : hoechstdauerWochen berndV.monateVersichert12 berndV.ausgenommenZ2Z3 = 52 := by decide
        omega) rfl

/-- Entgelt vom Arbeitgeber in Cent für die ersten `n` Wochen (Wochenentgelt 56 000 Cent). -/
def entgeltWochen (k : EFZG.Krankenstand.Krankenstand) (n : Nat) : Nat :=
  (List.range n).foldl
    (fun acc i => acc + EFZG.Krankenstand.entgeltFuerWoche (EFZG.Krankenstand.anspruchInWoche k (i + 1)) 56000) 0

set_option maxRecDepth 100000 in
/-- Summen für 20 Wochen: Arbeitgeber 560 000, Kasse 336 000, zusammen 896 000 Cent, das sind 80
    Prozent von 1 120 000 Cent. -/
theorem bernd_summen :
    entgeltWochen bernd 20 = 560000 ∧ summeEfzg berndV bernd 140 = 336000 ∧
    entgeltWochen bernd 20 + summeEfzg berndV bernd 140 = 896000 ∧
    896000 * 100 = 80 * (20 * 56000) := by
  decide

/-- Angestellte hätten dieselbe Fortzahlungsdauer (§ 8 Abs 1 AngG gegen § 2 Abs 1 EFZG). -/
theorem bernd_angleichung :
    AngG.Entgeltfortzahlung.volleWochenKrankheit 6 = EFZG.Krankenstand.volleWochenKrankheit 6 :=
  AngG.Entgeltfortzahlung.angleichung_krankheit 6

set_option maxRecDepth 100000 in
/-- Variante: erst fünf Monate im Betrieb und versichert (0 Dienstjahre, 5 Versicherungsmonate).
    Fortzahlung 6 Wochen voll, 4 halb; Krankengeld bis Tag 182. Summe für 200 Tage: 28 Tage zu
    2 400 plus 112 Tage zu 4 800 Cent, ab Tag 183 nichts mehr. -/
theorem variante_neu_im_betrieb :
    let k : EFZG.Krankenstand.Krankenstand := { dienstjahre := 0 }
    let v : Versicherter := { bemessungsgrundlage := 8000, monateVersichert12 := 5 }
    tagesErgebnis v (fortzahlungProzentEfzg k 182) 182 = .gebuehrt 4800 ∧
    tagesErgebnis v (fortzahlungProzentEfzg k 183) 183 = .hoechstdauerErreicht ∧
    summeEfzg v k 200 = 604800 := by
  decide

/-- Meldung erst am 20. Tag: Das Krankengeld ruht nach dem Ende der Fortzahlung nur, solange nicht
    gemeldet ist (Tag 19 ja, Tag 100 nicht mehr); auch bei der Meldung am 8. Tag ruht nichts. -/
theorem bernd_meldung :
    tagesErgebnis { berndV with meldetag := 20 } 0 19 = .ruhtWegenMeldung ∧
    tagesErgebnis { berndV with meldetag := 20 } (fortzahlungProzentEfzg bernd 100) 100
      = .gebuehrt 4800 ∧
    tagesErgebnis { berndV with meldetag := 8 } 0 4 = .gebuehrt 4000 := by
  decide

/-- Wahlarzt: Tarif 60 Euro, Honorar 120 Euro: 48 Euro Erstattung, 72 Euro bleiben bei Bernd. -/
theorem bernd_wahlarzt :
    ASVG.Kostenerstattung.erstattung .wahlarzt true false 80 6000 12000 = .erstattung 4800 ∧
    ASVG.Kostenerstattung.selbstbehalt 12000 4800 = 7200 := by
  decide

/-- Rezeptgebühr 2026: 755 Cent (§ 809 Abs 3 ASVG: nicht vervielfacht), 0 bei besonderer sozialer
    Schutzbedürftigkeit. -/
theorem bernd_rezept :
    ASVG.Rezeptgebuehr.einzuheben ASVG.Rezeptgebuehr.gebuehr2026 1500 true true {} = 755 ∧
    ASVG.Rezeptgebuehr.einzuheben ASVG.Rezeptgebuehr.gebuehr2026 1500 true true
      { schutzbeduerftig := true } = 0 := by
  decide

end AustrianLawLean.Faelle.Krankengeldbezug
