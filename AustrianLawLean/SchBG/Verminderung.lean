import AustrianLawLean.SchBG.Hoehe

/-!
# Schul- und Heimbeihilfe zugleich: wie oft wird vermindert? (§ 12 Abs 1 und 5 SchBG, Issue #785)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983
(Gesetzesnummer `10009531`), Art. II § 12 (`NOR40247497`).

Zitate:
* **§ 12 Abs 1 SchBG:** „Die Grundbeträge für die Schul- und Heimbeihilfe erhöhen oder vermindern sich nach
  Maßgabe der Abs. 2 bis 8; steht nur die Schulbeihilfe oder nur die Heimbeihilfe zu, erhöht bzw. vermindert sich
  der jeweilige Grundbetrag nur um die Hälfte der sich aus den Abs. 2 bis 8 ergebenden Beträge.“

`SchBG/Hoehe.lean` führt dazu zwei Lesarten (`Hoehe.LesartBeide`): Stehen beide Beihilfen zu, trifft die Verminderung
beide Grundbeträge zusammen einmal (`jeZurHaelfte`) oder jeden voll (`jeVoll`). Dieses Modul trägt nach, was die
Materialien dazu sagen.

## Materialien

ErläutRV 831 BlgNR XV. GP (Regierungsvorlage vom 6. Oktober 1981, Novelle zum Schülerbeihilfengesetz,
BGBl. Nr. 253/1971), am gescannten Original gelesen (parlament.gv.at, Dokument XV/I/831). Sie betreffen die
Vorläuferbestimmung: Z 10 der Vorlage fasst § 9 neu; dessen Abs 1 stimmt dem Sinn und bis auf Schreibweisen auch dem
Wortlaut nach mit dem heutigen § 12 Abs 1 überein, Abs 5 sagt wie heute ‚Die Grundbeträge für die Schul- und
Heimbeihilfe vermindern sich um‘. S. 12 der Vorlage rechnet zwei Beispiele, beide mit 130 000 S Einkommen der
Eltern, 40 000 S Absetzbeträgen und einer zumutbaren Unterhaltsleistung von 10 500 S:
* **Beispiel A** (‚Anspruch auf Schul- und Heimbeihilfe‘): ‚Gesamtgrundbetrag‘ 9 500 + 11 200 = 20 700 S, die
  10 500 S werden **einmal** abgezogen, ‚Schul- und Heimbeihilfe‘ 10 200 S.
* **Beispiel B** (‚Anspruch nur auf Schulbeihilfe‘): 9 500 S, abgezogen wird die Hälfte, 5 250 S; 4 250 S, nach der
  damaligen Rundung auf 100 S (bis einschließlich 50 S ab) 4 200 S.

Damit stützen die Materialien die **einmalige** Verminderung, wie sie `jeZurHaelfte` vor der Rundung rechnet
(`beispiel_a_materialien`, `beispiel_b_materialien`); nach `jeVoll` ergäbe Beispiel A 700 S statt 10 200 S. Die
Rundung je Hälfte, die `Hoehe` dabei anwendet, stützen sie nicht.

Außerdem soll das neue System Tabellen ermöglichen, ‚bei denen der Unterschied zwischen den Beihilfen (auch bei
gemeinsamem Bezug von Schul- und Heimbeihilfe) nur 100 S beträgt‘ (S. 8, ebenso S. 11: ‚selbst bei
gleichzeitigem Bezug‘). Mit halber Verminderung und Rundung jeder Beihilfe für sich auf 100 S sprängen beide
Beihilfen (Grundbeträge 9 500 und 11 200 S) beim selben Einkommen, die Summe also um 200 S (`rundung_je_haelfte_sprung`).
Für die heutige Rundung auf volle Euro wird daraus kein Schluss gezogen.

`SchBG/Hoehe.lean` (Annahme 1 im Kopf) verweist auf diesen Abschnitt. Materialien sind Auslegungsbehelf, keine Rechtsprechung.
Nicht gelesen: der Ausschussbericht und die Kundmachung; dass die Sätze Gesetz wurden, ist aus der Übereinstimmung
mit dem geltenden Wortlaut geschlossen. Die Suche nach Rechtsprechung steht in `SchBG/Hoehe.lean`, Annahme 1.

## Verwaltungspraxis

Durchführungsrichtlinien (2014) zum Verfahren nach dem Schülerbeihilfengesetz 1983 (Beilage zum Rundschreiben 26/2014,
rundschreiben.bmbwf.gv.at, abgerufen am 31. Dezember 2026), Pkt. 7.1 und 7.4.1, S. 22 und 24: Die zumutbare
Unterhaltsleistung wird bei beiden Beihilfen einmal abgezogen (die ‚zustehende Beihilfe‘ enthält Schul- und
Heimbeihilfe), bei nur einer Beihilfe halb. Das deckt sich mit `jeZurHaelfte`. Die Richtlinien sind keine Norm, beziehen
sich auf die Fassung BGBl. I Nr. 154/2013 mit damaligen Beträgen; ob die Verwaltung 2026/27 ebenso rechnet, ist nicht
geprüft. Ob die Rundung auf volle Euro je Beihilfe oder auf die Summe angewandt wird, sagen die Richtlinien nicht.

## Befunde

* **Die Materialien ziehen die Unterhaltsleistung nur einmal ab (`beispiel_a_materialien`):** Das Rechenbeispiel der
  Regierungsvorlage 1981 für beide Beihilfen zieht wie die Hauptlesart des Moduls `Hoehe` einmal ab, nicht wie
  `jeVoll`. Für die heutigen Beträge sagt `summe_beide_einmal` (Lesart `jeZurHaelfte`): Die beiden Beihilfen vor Rundung und Abschneiden bei 0
  ergeben zusammen die beiden Grundbeträge plus Erhöhungen minus **einmal** die Verminderungen.
* **Gerundet wird jede Beihilfe für sich, das Beispiel der Materialien passt dazu nicht (`gesamt_hoechstens_ein_euro`,
  `beide_richtungen_ein_euro`, `rundung_1981_beispiel_a`):** So der Wortlaut (§ 9 Abs 3, § 11 Abs 4: „jeweils“), so rechnet `Hoehe`. Zum
  Vergleich: Wird die Verminderung beiden zusammen nur einmal abgezogen (`jeZurHaelfte`) und ist keine der beiden
  rechnerisch negativ, weicht eine einmal gerundete Summe davon höchstens 1 Euro ab, in beide Richtungen. Beispiel A der Materialien nennt 10 200 S; die damalige
  Rundung je Beihilfe hätte 4 200 + 5 900 = 10 100 S ergeben. Das Beispiel wendet die Rundung also nicht je Hälfte an.
  Ist eine der beiden rechnerisch negativ, gehen die Summenrechnung der Vorlage und das Abschneiden je Beihilfe
  weiter auseinander (`gesamt_weicht_mehr_ab`, `SchBG/Hoehe.lean`, Annahme 1). Ob der negative Rest die andere
  Beihilfe mindert, bleibt offen; diesen Fall zeigen die Beispiele nicht.

## Geltungsbeginn

Die allgemeinen Sätze hängen an keinem Datum, sie gelten für die Rechnung in `SchBG/Hoehe.lean` mit jeder
Betragstabelle; die Zahlenbeispiele mit `betraege2026` gelten für das Schuljahr 2026/27; die Beispiele der Materialien rechnen mit den Beträgen der Vorlage, die nach ihrem Art. II am
1. September 1982 in Kraft treten sollte und nicht mehr anzuwenden ist.

## Nicht modelliert

* Die Staffel der Vorlage über 105 000 S (35, 45, 55 %), ihre Absetzbeträge und die übrigen Änderungen.
* Die Mindestgrenze von 1 000 S (§§ 6 Abs 3 und 8 Abs 4 der Vorlage); unter ihr lägen auch die 700 S.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Abs 1 und 5 SchBG, ErläutRV 831 BlgNR XV. GP (Issue #785) | `summe_beide_einmal`, `beispiel_a_materialien`, `gesamt_hoechstens_ein_euro`

namespace AustrianLawLean.SchBG.Verminderung

open AustrianLawLean.SchBG.Hoehe

/-- Die Verminderungen nach § 12 Abs 5 zusammen (Eltern, eigene Einkünfte, Ehegatte), in Hundertstel-Cent. -/
def verminderungen (b : Betraege) (f : Fall) : Int :=
  (elternVerminderung b f : Int) + (eigeneVerminderung b f.eigeneBemessungsgrundlage : Int) +
    (ehegattenVerminderung b f.ehegattenBemessungsgrundlage : Int)

/-- Beide Grundbeträge plus die Erhöhungen „insgesamt“, in Hundertstel-Cent. -/
def gesamtgrundbetrag (b : Betraege) (f : Fall) : Int :=
  ((b.grundSchul : Int) + (b.grundHeim : Int) + (erhoehungEuro b f : Int)) * 10000

/-- Hilfssatz: Vor Rundung und Abschneiden ist die Summe beider Beihilfen (hier verdoppelt, wie in `Hoehe`) der
    Gesamtgrundbetrag minus `verminderungsFaktor` mal die Verminderungen. -/
theorem summe_beide (b : Betraege) (f : Fall) :
    verdoppelt b f .schul + verdoppelt b f .heim =
      2 * (gesamtgrundbetrag b f - verminderungsFaktor f.art * verminderungen b f) := by
  simp only [verdoppelt, gesamtgrundbetrag, verminderungen, grundEuro]
  omega

/-- **Satz (Lesart `jeZurHaelfte`, wie Beispiel A der Materialien):** Für jede Betragstabelle und jeden Fall mit
    beiden Beihilfen wird von beiden zusammen (vor Rundung und Abschneiden bei 0) die Verminderung genau einmal
    abgezogen. (ausgewiesen: folgt aus der Definition) -/
theorem summe_beide_einmal (b : Betraege) (f : Fall) (h : f.art = .beide .jeZurHaelfte) :
    verdoppelt b f .schul + verdoppelt b f .heim = 2 * (gesamtgrundbetrag b f - verminderungen b f) := by
  rw [summe_beide, h]; simp [verminderungsFaktor]

/-- **Satz (Lesart `jeVoll`):** Dort wird sie (vor Rundung und Abschneiden bei 0) genau zweimal abgezogen.
    (ausgewiesen: folgt aus der Definition) -/
theorem summe_beide_zweimal (b : Betraege) (f : Fall) (h : f.art = .beide .jeVoll) :
    verdoppelt b f .schul + verdoppelt b f .heim = 2 * (gesamtgrundbetrag b f - 2 * verminderungen b f) := by
  rw [summe_beide, h]; rfl

/-- Vergleichsrechnung: die Summe beider Beihilfen nur **einmal** auf volle Euro gerundet (ab 50 Cent auf). Nicht
    die Rechnung des Moduls `Hoehe`, das jede Beihilfe für sich rundet. -/
def gesamtEuro (b : Betraege) (f : Fall) : Nat :=
  ((gesamtgrundbetrag b f - verminderungen b f + 5000) / 10000).toNat

/-- **Satz (Rundung, Lesart `jeZurHaelfte`):** Ist keine der beiden Beihilfen rechnerisch negativ, weicht der Betrag
    bei getrennter Rundung von der einmal gerundeten Summe um höchstens 1 Euro ab. -/
theorem gesamt_hoechstens_ein_euro (b : Betraege) (f : Fall) (h : f.art = .beide .jeZurHaelfte)
    (hs : 0 ≤ verdoppelt b f .schul) (hh : 0 ≤ verdoppelt b f .heim) :
    betragEuro b f ≤ gesamtEuro b f + 1 ∧ gesamtEuro b f ≤ betragEuro b f + 1 := by
  have hsum := summe_beide_einmal b f h
  have hb : betragEuro b f = teilEuro b f .schul + teilEuro b f .heim := by simp only [betragEuro, h]
  rw [hb]
  unfold teilEuro gesamtEuro
  omega

/-- **Beide Grenzen werden erreicht (2026/27, nur Elterneinkommen):** Bei 10 514 Euro Bemessungsgrundlage gibt die
    getrennte Rundung 1 Euro mehr als die gerundete Summe, bei 10 520 Euro 1 Euro weniger. -/
theorem beide_richtungen_ein_euro :
    betragEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 1051400) =
      gesamtEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 1051400) + 1 ∧
    betragEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 1052000) + 1 =
      gesamtEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 1052000) := by
  decide +kernel

/-- **Ohne die Voraussetzung gilt die Schranke nicht (2026/27, nur Elterneinkommen):** Bei 30 000 Euro ist eine
    Beihilfe rechnerisch negativ; getrennt gerechnet sind es 246 Euro, als Summe gerundet 72 Euro. -/
theorem gesamt_weicht_mehr_ab :
    betragEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 3000000) = 246 ∧
    gesamtEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 3000000) = 72 := by
  decide +kernel

/-- Anwendung von `gesamt_hoechstens_ein_euro` auf 20 000 Euro Bemessungsgrundlage der Eltern (2026/27). -/
example :
    betragEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 2000000) ≤
      gesamtEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 2000000) + 1 ∧
    gesamtEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 2000000) ≤
      betragEuro betraege2026 (elternFall (.beide .jeZurHaelfte) 2000000) + 1 :=
  gesamt_hoechstens_ein_euro _ _ rfl (by decide +kernel) (by decide +kernel)

/-- Anwendung von `summe_beide_einmal` und `summe_beide_zweimal`: bei 20 000 Euro (2026/27). -/
example :
    verdoppelt betraege2026 (elternFall (.beide .jeZurHaelfte) 2000000) .schul +
        verdoppelt betraege2026 (elternFall (.beide .jeZurHaelfte) 2000000) .heim =
      2 * (gesamtgrundbetrag betraege2026 (elternFall (.beide .jeZurHaelfte) 2000000) -
        verminderungen betraege2026 (elternFall (.beide .jeZurHaelfte) 2000000)) ∧
    verdoppelt betraege2026 (elternFall (.beide .jeVoll) 2000000) .schul +
        verdoppelt betraege2026 (elternFall (.beide .jeVoll) 2000000) .heim =
      2 * (gesamtgrundbetrag betraege2026 (elternFall (.beide .jeVoll) 2000000) -
        2 * verminderungen betraege2026 (elternFall (.beide .jeVoll) 2000000)) :=
  ⟨summe_beide_einmal _ _ rfl, summe_beide_zweimal _ _ rfl⟩

/-! ## Die Rechenbeispiele der Regierungsvorlage 1981 -/

/-- Die Beträge der Beispiele (in Schilling statt Euro): Grundbeträge 9 500 und 11 200 S, Staffel der Vorlage bis
    105 000 S (0 % bis 40 000, 20 % bis 80 000, darüber 25 %; die 10- und 15-%-Stufen des heutigen Tarifs sind
    leer). Die übrigen Felder stehen auf den Werten des Gesetzestexts und wirken in den Beispielen nicht (kein
    eigenes Einkommen, kein Ehegatte, keine Erhöhung). -/
def beispielBetraege1981 : Betraege :=
  { betraegeGesetz with
    grundSchul := 9500, grundHeim := 11200, bis0 := 40000, bis10 := 40000, bis15 := 40000, bis20 := 80000 }

/-- Die Staffel trifft die 10 500 S der Beispiele (Bemessungsgrundlage 90 000 S, Ergebnis in Hundertstel-Groschen). -/
theorem beispiel_unterhaltsleistung_1981 :
    elternstaffel beispielBetraege1981 9000000 = 10500 * 10000 := by
  decide +kernel

/-- **Beispiel A der ErläutRV 831 BlgNR XV. GP:** Beide Beihilfen ergeben nach `jeZurHaelfte`, ohne die Rundung auf
    100 S (`betragEuro` rundet auf ganze Einheiten), 10 200 S wie in der Vorlage, nach `jeVoll` nur 700 S. -/
theorem beispiel_a_materialien :
    betragEuro beispielBetraege1981 (elternFall (.beide .jeZurHaelfte) 9000000) = 10200 ∧
    betragEuro beispielBetraege1981 (elternFall (.beide .jeVoll) 9000000) = 700 := by
  decide +kernel

/-- Rundung der Vorlage 1981 (§§ 6 Abs 3, 8 Abs 4): auf volle 100 S, Reste bis einschließlich 50 S ab. -/
def hundertSchilling (s : Nat) : Nat := (s + 49) / 100 * 100

/-- Die Grenze der Rundung von 1981 auf beiden Seiten. -/
example : hundertSchilling 4250 = 4200 ∧ hundertSchilling 4251 = 4300 := by decide

/-- **Beispiel B der Vorlage:** Nur Schulbeihilfe: die Hälfte der 10 500 S wird abgezogen, 4 250 S, gerundet
    4 200 S. -/
theorem beispiel_b_materialien :
    betragEuro beispielBetraege1981 (elternFall .schul 9000000) = 4250 ∧
    hundertSchilling (betragEuro beispielBetraege1981 (elternFall .schul 9000000)) = 4200 := by
  decide +kernel

/-- **Rundung in Beispiel A:** Rundet man die beiden Beträge des Modells (4 250 und 5 950 S) je für sich auf 100 S,
    sind es 10 100 S statt der 10 200 S, die die Vorlage nennt. -/
theorem rundung_1981_beispiel_a :
    hundertSchilling (teilEuro beispielBetraege1981 (elternFall (.beide .jeZurHaelfte) 9000000) .schul) +
      hundertSchilling (teilEuro beispielBetraege1981 (elternFall (.beide .jeZurHaelfte) 9000000) .heim) = 10100 ∧
    hundertSchilling (betragEuro beispielBetraege1981 (elternFall (.beide .jeZurHaelfte) 9000000)) = 10200 := by
  decide +kernel

/-- **Sprung von 200 S bei Rundung je Beihilfe (Beträge 1981):** Zwischen 89 992 und 90 000 S Bemessungsgrundlage
    fällt die Summe der je für sich auf 100 S gerundeten Beihilfen von 10 300 auf 10 100 S. Die Vorlage nennt
    Stufen von 100 S, auch bei gemeinsamem Bezug. -/
theorem rundung_je_haelfte_sprung :
    (let je := fun bg =>
      hundertSchilling (teilEuro beispielBetraege1981 (elternFall (.beide .jeZurHaelfte) bg) .schul) +
      hundertSchilling (teilEuro beispielBetraege1981 (elternFall (.beide .jeZurHaelfte) bg) .heim)
     je 8999200 = 10300 ∧ je 9000000 = 10100) := by
  decide +kernel

end AustrianLawLean.SchBG.Verminderung
