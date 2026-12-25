import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Zustimmung
import AustrianLawLean.Flurverfassung.Fassung

/-!
# Oö. Flurverfassungs-Landesgesetz 1979: Beschlussfähigkeit des Ausschusses, Stimmenmehrheit, Zustimmung zur vorläufigen Übernahme

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Flurverfassungs-Landesgesetz 1979 (Gesetzesnummer 10000163), Gesamtfassung abgerufen am 24. Dezember 2026,
Stammfassung LGBl. Nr. 73/1979. Dokumentnummern: § 9 `LOO12001976`, § 22 `LOO40014277`; § 82 (Satzungen) `LOO12002050`.

Wortlaut (Auszug):

* § 9 Abs 3 Satz 1: „Der Ausschuß ist beschlußfähig, wenn sämtliche Mitglieder nachweisbar eingeladen wurden und der Obmann
  (Obmann-Stellvertreter) sowie mehr als die Hälfte der Mitglieder (Ersatzmitglieder) anwesend sind.“
* § 9 Abs 5 Satz 1 und 2: „Die Beschlußfassung im Ausschuß erfolgt mit einfacher Stimmenmehrheit. Bei Stimmengleichheit
  entscheidet die Stimme des Obmannes.“
* § 22 Abs 1 Z 6: „mindestens zwei Drittel der Parteien, die Grundabfindungen übernehmen sollen, der vorläufigen Übernahme
  zugestimmt haben; wer keine Erklärung abgibt, gilt als zustimmend.“

Modelliert werden drei Stellen: die Beschlussfähigkeit des Ausschusses der Zusammenlegungsgemeinschaft (§ 9 Abs 3; für eine
Agrargemeinschaft zählt ihre Satzung, § 82 Abs 3 lit e), die Mehrheit im Ausschuss mit der
Stichstimme (§ 9 Abs 5) und das Zustimmungsquorum zur vorläufigen Übernahme (§ 22 Abs 1 Z 6; Rechnung im gemeinsamen Baustein). Die Umlage nach dem Wert der
Grundabfindungen (§ 16 Abs 2) steht im gemeinsamen Baustein `AustrianLawLean/Flurverfassung/Umlage.lean`.

## Geltungsbeginn

Nach RIS „ab“: § 9 seit der Stammfassung vom 13. September 1979; § 22 seit 1. Jänner 2014 (Anmerkung LGBl. Nr. 3/1995 und
90/2013 an Z 6). Die Zustimmungsfunktion `zustimmungAm` ist für Stichtage vor 2014 `offen`. Gelesen: § 107 (Inkrafttreten
mit Ablauf des Tages der Kundmachung). Nach § 107 Abs 3 und 4 gelten für 1979 anhängige Zusammenlegungsverfahren mit bereits
angeordneter vorläufiger Übernahme und für damalige Berufungsverfahren die früheren Vorschriften weiter; solche Altfälle sind nicht modelliert. Zu § 9
zeigt das RIS keine frühere Fassung. Die bis 31. Dezember 2013 geltende Fassung des § 22 enthält Abs 1 Z 6 im
selben Wortlaut (mit der Anmerkung LGBl. Nr. 3/1995); die Funktion gibt vor 2014 dennoch `offen`, weil nicht geprüft ist, seit
wann er so lautete.

## Lesarten

* **Ersatzmitglieder zählen (Lesart):** „mehr als die Hälfte der Mitglieder (Ersatzmitglieder)“ wird so gelesen, dass
  anwesende Ersatzmitglieder als Mitglieder zählen. Die Zahl `mitglieder` ist die Zahl der Ausschussmitglieder.
* **Stichstimme (Lesart):** Wie in Kärnten (§ 11 Abs 4): die Stimme des Obmannes, die schon in `ja` oder `nein` zählt,
  gibt bei Gleichstand den Ausschlag. Der Wortlaut sagt nicht ausdrücklich, ob sie doppelt zählt.
* **Parteien der vorläufigen Übernahme (Lesart):** Die Zahl `n` der Parteien, die Grundabfindungen übernehmen sollen, ist
  die Summe aus Zustimmenden, Ablehnenden und Schweigenden. Schweigen ist nach dem Wortlaut Zustimmung.
* **Enthaltungen (Lesart):** Einfache Stimmenmehrheit heißt mehr Ja als Nein; Enthaltungen bleiben außer Betracht. Zählt man sie
  als Ablehnung (so ausdrücklich nur Bgld. FLG § 9 Abs 5), kann das Ergebnis anders sein (`enthaltung_unterschied_ooe`).
* **Miteigentümer (Lesart):** Ob Miteigentümer als eine oder mehrere Parteien zählen, entscheidet der Aufrufer.

## Rechtsprechung

Keine Entscheidung zu § 9 Abs 3, § 9 Abs 5 oder § 22 Abs 1 Z 6 des Oö. FLG 1979 im Modell eingetragen. Am 24. Dezember 2026 auf der
RIS-Webseite gesucht: Die Norm-Suche beim Landesverwaltungsgericht (§§ 9, 22) ergab keinen Treffer; von den Wortsuchen wurden
nur die drei oberösterreichischen Treffer des Landesverwaltungsgerichts gelesen (zu §§ 15, 30, 102). Beim
Verwaltungsgerichtshof (Norm ‚FlVfLG OÖ 1979‘) gibt es zu § 9 zwei Rechtssätze aus 1994 zu den Aufgaben und der Stellung des
Ausschusses, nicht zu Abs 3 oder Abs 5, und zu § 22 dreizehn Rechtssätze aus 1982 bis 1999; davon sind die zehn neuesten
gelesen, keiner betrifft die Zustimmung nach Abs 1 Z 6, drei ältere (1982 und 1984) sind nicht gelesen. Die im Modell bekannten Rechtssätze
zum Oö. FLG (etwa § 102 Abs 2 zur Zuständigkeit der Agrarbehörde, RS0058985) betreffen andere Stellen. Das Modell folgt dem Wortlaut.

## Befunde

* **Mehr als die Hälfte (`ausschuss_haelfte_grenze_ooe`):** Bei zehn Mitgliedern genügen sechs Anwesende, fünf nicht; bei
  neun Mitgliedern genügen fünf, vier nicht. Die Kärntner Regel „mindestens die Hälfte“ (K-FLG § 11 Abs 4) verlangt bei zehn
  Mitgliedern dagegen fünf. Bei zehn unterscheiden sich die beiden Regeln;
  bei ungerader Zahl (neun) verlangen beide fünf.
* **Obmann oder Stellvertreter und Einladung zwingend (`ausschuss_obmann_pflicht`):** Fehlen Obmann und Stellvertreter oder
  die nachweisbare Einladung, ist der
  Ausschuss nicht beschlussfähig, zum Beispiel auch bei neun von zehn Anwesenden.
* **Schweigen zählt als Zustimmung (`zustimmung_schweigen_zaehlt_ooe`):** Bei drei Parteien genügen eine ausdrückliche Zustimmung
  und zwei Schweigende für die vorläufige Übernahme; eine ausdrückliche Zustimmung und zwei Ablehnungen genügen nicht.
* **Schweigen kippt nichts (`zustimmung_schweigen_monoton`):** Kommt eine schweigende Partei hinzu, kippt ein erfülltes
  Quorum nicht auf ‚nicht erfüllt‘.

## Nicht modelliert

* § 9 Abs 2 (Einberufung, Frist, Verständigung der Agrarbehörde) und § 9 Abs 3 Satz 2 und 3 (Ersatzmitglieder, Wahlgruppen):
  nicht modelliert; die Zahl `anwesend` nimmt die Ersatzmitglieder einfach auf.
* § 8 Abs 2 bis 6 (Wahl des Ausschusses, Stichwahl bei Stimmengleichheit, dann Los, Neuwahl): nicht modelliert; das gleiche
  Stufenverfahren wie in Kärnten (K-FLG § 11 Abs 2 lit d).
* § 9 Abs 5 Satz 4 bis 6 (Genehmigung durch die Agrarbehörde, die als erteilt gilt, wenn nicht binnen zwei Monaten nach
  Einlangen der Mitteilung versagt wird): nicht modelliert; der Monat ist kein Frist-Baustein im Modell, und zwei Monate
  sind hier nicht gerechnet. Der Unterschied zu Kärnten (ein Monat) ist im Wortlaut belegt.
* § 22 Abs 1 Z 1 bis 5 (Voraussetzungen der vorläufigen Übernahme, Schlichtungstermin) stehen in
  `AustrianLawLean/OoeFLG/Abfindung.lean`.
* § 16 Abs 2 Satz 2 (Befreiung von Parteien mit geringem Vorteil): Wertung, nicht modelliert.
* § 105 Abs 2 (Geldstrafe bis zu 1.000 Euro): nicht modelliert.
* Übergangsbestimmungen und die Anmerkungen zu den Änderungen (LGBl. Nr. 3/1995, 90/2013 und weitere): über das unter Geltungsbeginn Genannte
  hinaus nicht untersucht; das Modell gilt für die Fassung vom 24. Dezember 2026.
* Sinngemäße Anwendung an anderen Stellen (§ 16 Abs 7, § 29, § 47 Abs 6, § 62, § 71 Abs 2, § 81 Abs 2): nicht modelliert; im
  Flurbereinigungsverfahren entfällt bei weniger als zehn Parteien die Wahl des Ausschusses (§ 29 Z 4).
* § 17 Abs 1 (Kosten nach Wert und sonstigem Vorteil) und § 102a (UVP, gleiche Zahlenschwellen wie in Kärnten): nicht modelliert.
-/

-- Modultabelle: § 9 Abs 3 und Abs 5, § 22 Abs 1 Z 6 Oö. FLG 1979 (Beschlussfähigkeit, Stichstimme, Zustimmung zur vorläufigen Übernahme) | `ausschuss_haelfte_grenze_ooe`, `ausschuss_obmann_pflicht`, `zustimmung_schweigen_zaehlt_ooe`

namespace AustrianLawLean.OoeFLG.Verfahren

open AustrianLawLean.Flurverfassung.Zustimmung (zweiDrittelZustimmung)

/-- § 9 Abs 3 Satz 1 Oö. FLG 1979: Beschlussfähigkeit des Ausschusses der Zusammenlegungsgemeinschaft, wenn alle Mitglieder nachweisbar eingeladen sind,
der Obmann oder Obmann-Stellvertreter anwesend ist und mehr als die Hälfte der Mitglieder anwesend ist
(`2 · anwesend > mitglieder`). `eingeladen` und `obmannOderStellvertreterAnwesend` sind Tatsachen. -/
def ausschussBeschlussfaehig (eingeladen obmannOderStellvertreterAnwesend : Bool) (mitglieder anwesend : Nat) : Bool :=
  eingeladen && obmannOderStellvertreterAnwesend && decide (anwesend ≤ mitglieder ∧ mitglieder < 2 * anwesend)

/-- § 9 Abs 5 Satz 1 und 2 Oö. FLG 1979 (Lesart, siehe Dateikopf): einfache Stimmenmehrheit; bei Gleichstand entscheidet
die Stimme des Obmannes (`obmannJa`), die schon in `ja` oder `nein` zählt. `none`: Gleichstand
ohne bekannte Stimme des Obmannes oder ohne abgegebene Stimme (nur zur leeren Abstimmung schweigt der Text; sonst fehlt die Eingabe). -/
def ausschussBeschlossen (ja nein : Nat) (obmannJa : Option Bool) : Option Bool :=
  if nein < ja then some true else if ja < nein then some false else if ja = 0 then none else obmannJa

/-- Zustimmungsquorum nach § 22 Abs 1 Z 6 für einen Stichtag: die Fassung gilt ab dem 1. Jänner 2014 (RIS „ab“); davor `offen`. -/
def zustimmungAm (stichtag ja nein schweigend : Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung 20140101 stichtag
    (AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (zweiDrittelZustimmung ja nein schweigend))

/-- Vor dem 1. Jänner 2014 ist das Quorum offen, auch wenn es erfüllt wäre. -/
theorem zustimmung_oe_vor_2014 : zustimmungAm 20131231 1 0 2 = .offen :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung_vor _

/-- Am 1. Jänner 2014 gilt das Quorum: eine Zustimmung und zwei Schweigende genügen. -/
theorem zustimmung_ooe_ab_2014 : zustimmungAm 20140101 1 0 2 = .ja := by
  decide

/-- Grenze bei mehr als der Hälfte (§ 9 Abs 3): bei zehn Mitgliedern fünf anwesend nein, sechs ja; bei neun Mitgliedern
vier nein, fünf ja (Obmann und Einladung vorhanden). -/
theorem ausschuss_haelfte_grenze_ooe :
    ausschussBeschlussfaehig true true 10 5 = false ∧ ausschussBeschlussfaehig true true 10 6 = true ∧
    ausschussBeschlussfaehig true true 9 4 = false ∧ ausschussBeschlussfaehig true true 9 5 = true := by
  decide

/-- Obmann oder Stellvertreter und Einladung sind zwingend (§ 9 Abs 3): auch mit genügend Anwesenden nicht beschlussfähig, wenn
beide fehlen oder die nachweisbare Einladung fehlt. -/
theorem ausschuss_obmann_pflicht :
    ausschussBeschlussfaehig true false 10 9 = false ∧ ausschussBeschlussfaehig false true 10 9 = false ∧
    ausschussBeschlussfaehig true true 10 9 = true := by
  decide

/-- Stichstimme (§ 9 Abs 5, Lesart): bei drei zu drei entscheidet allein die Stimme des Obmannes. -/
theorem ausschuss_gleichstand :
    ausschussBeschlossen 3 3 (some true) = some true ∧ ausschussBeschlossen 3 3 (some false) = some false := by
  decide

/-- Enthaltungen (§ 9 Abs 5 Satz 1, Lesart): drei Ja, zwei Nein und zwei Enthaltungen ergeben einen Beschluss, weil Enthaltungen
außer Betracht bleiben; zählte man sie als Nein (drei zu vier), käme keiner zustande. -/
theorem enthaltung_unterschied_ooe :
    ausschussBeschlossen 3 2 none = some true ∧ ausschussBeschlossen 3 (2 + 2) none = some false := by
  decide

/-- Zustimmung durch Schweigen (§ 22 Abs 1 Z 6): der Baustein `Flurverfassung.Zustimmung` ergibt für drei Parteien, eine
zustimmend und zwei schweigend: erfüllt; eine zustimmend und zwei ablehnend: nicht erfüllt. -/
theorem zustimmung_schweigen_zaehlt_ooe :
    zweiDrittelZustimmung 1 0 2 = true ∧ zweiDrittelZustimmung 1 2 0 = false := by
  decide

/-- Ränder: alle anwesend genügt; ohne Stimme keine Antwort, bei eins zu eins entscheidet der Obmann, bei unbekannter Stimme offen. -/
theorem ooe_ausschuss_raender :
    ausschussBeschlussfaehig true true 10 10 = true ∧
    ausschussBeschlossen 0 0 (some true) = none ∧
    ausschussBeschlossen 3 3 none = none ∧
    ausschussBeschlossen 1 1 (some true) = some true ∧
    ausschussBeschlossen 3 4 (some true) = some false := by
  decide

/-- Am Stichtag ab 2014 auch die Gegenfälle: drei Zustimmungen ja, eine gegen zwei Ablehnungen nein. -/
theorem ooe_zustimmung_stichtag_faelle :
    zustimmungAm 20140101 3 0 0 = .ja ∧
    zustimmungAm 20140101 1 2 0 = .nein := by
  decide

end AustrianLawLean.OoeFLG.Verfahren
