import AustrianLawLean.EMRK.Eingriff

/-!
# Folterverbot als unabwägbares Recht: Art 3 EMRK; Grenze des Notstands: Art 15 Abs 2 EMRK

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. EMRK (BGBl. Nr. 210/1958, Gesetzesnummer 10000308): Art 3 (`NOR12016934`), Art 15 (`NOR12016946`), § 0 (`NOR40233921`). Keine kundgemachte künftige Fassung. **Rang:** Die EMRK ist nach ihrem § 0 „gemäß BVG BGBl. Nr. 59/1964 mit Verfassungsrang ausgestattet“.

Zitate:
* **Art 3 EMRK (ganzer Artikel):** „Niemand darf der Folter oder unmenschlicher oder erniedrigender Strafe oder Behandlung unterworfen werden.“ Der Artikel hat **nur diesen einen Satz**: keinen Abs 2, keinen Gesetzesvorbehalt, kein Rechtfertigungsziel (geprüft am RIS-Text des ganzen Artikels).
* **Art 15 Abs 2 EMRK:** „Die vorstehende Bestimmung gestattet kein Außerkraftsetzen des Artikels 2 außer bei Todesfällen, die auf rechtmäßige Kriegshandlungen zurückzuführen sind, oder der Artikel 3, 4, Abs. 1, und 7.“ Die Vorschrift hat daneben einen Abs 1 (Abweichen im Notstand); dessen Voraussetzungen sind nicht modelliert (unten).

## Rechtsprechung

* **VfGH U2131/2012** (6. 3. 2014, ECLI:AT:VFGH:2014:U2131.2012, VfSlg 19856, RIS-Rechtssatz `JFR_20140306_12U02131_01`): „Eine dem Staat zuzurechnende Behandlung ist als eine Verletzung der durch Art3 EMRK verfassungsgesetzlich gewährleisteten Rechte zu werten, wenn ihr eine die Menschenwürde beeinträchtigende gröbliche Missachtung des Betroffenen als Person innewohnt.“ Das Modell: Voraussetzungen sind die Zurechenbarkeit zum Staat und die Mindestschwere (`Behandlung`).
* **VfGH B711/94** (14. 12. 1994, ECLI:AT:VFGH:1994:B711.1994, VfSlg 13981) stellt das Recht nach Art 3 EMRK in eine Reihe mit dem Recht, nicht zur Todesstrafe verurteilt oder hingerichtet zu werden: „Gleich dem gemäß Art3 EMRK verfassungsgesetzlich gewährleisteten Recht, nicht der Folter oder unmenschlicher oder erniedrigender Strafe oder Behandlung unterworfen zu werden, wird demnach das gemäß Art1 des 6. ZP EMRK iVm Art85 B-VG verfassungsgesetzlich gewährleistete Recht, nicht zur Todesstrafe verurteilt oder hingerichtet zu werden, [...] verletzt“ (zur Abschiebung siehe `EMRK.Ausweisung`).
* Die Rechtsprechung des EGMR zu Art 3 (Schwelle der Mindestschwere im Einzelnen, Beweislast) ist hier **nicht geprüft**. Eine Entscheidung des VfGH mit dem Wort „absolut“ zu Art 3 gibt es im RIS-Suchbestand nicht (Abfrage `ris.py judikatur "EMRK Art3" --gericht Vfgh --suchworte absolut`: kein Treffer); „unabwägbar“ ist hier ein Befund aus dem Wortlaut (kein Abs 2) und aus Art 15 Abs 2, keine Aussage des VfGH.

## Modell

* `Behandlung` hat genau zwei Wertungen (Zurechenbarkeit und Mindestschwere), **kein Feld für ein Ziel und keines für Verhältnismäßigkeit.** `pruefe` kann deshalb nie „erlaubt“ aus einer Abwägung liefern: Das Ergebnis ist `verboten`, `nichtBetroffen` oder `offen`. Zum Gegenstück siehe `EMRK.Eingriff.pruefe`: Dort kippt ein feststehendes Ziel samt Verhältnismäßigkeit den Eingriff in `gerechtfertigt` (`gegenstueck_eingriff_gerechtfertigt`).
* `Recht` und `durchAbs2Gesperrt` bilden Art 15 Abs 2 ab: Für Art 2 (außer bei Todesfällen aus rechtmäßigen Kriegshandlungen), Art 3, Art 4 Abs 1 und Art 7 gibt es kein Außerkraftsetzen.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **Die Voreinstellung jeder Wertung ist `offen`.** Ob eine Behandlung dem Staat zuzurechnen ist und ob sie die Mindestschwere erreicht („unmenschlich“, „erniedrigend“), entscheidet das Gericht im Einzelfall; das Modell legt keine Schwelle fest.
* **Kleene-„und“ der beiden Voraussetzungen** (`Grundlagen.Wertung.und`): `verboten` genau dann, wenn beide `ja` sind (`verboten_iff`); ein feststehendes `nein` bei einer von beiden ergibt `nichtBetroffen`, auch wenn die andere offen ist (`nein_schlaegt_offen`). **`nichtBetroffen` heißt nur: Art 3 ist in dieser Lage nicht berührt**, nicht, dass die Behandlung insgesamt rechtmäßig ist (andere Rechte, etwa Art 8 EMRK oder Art 1 GRC, bleiben unberührt).
* `offen` wirkt nie wie „zulässig“: Es ist weder `verboten` noch `nichtBetroffen` (`offen_nie_verboten`), und es gibt keinen Ausgang, der „erlaubt“ heißt.
* `durchAbs2Gesperrt` ist ein `Bool` über eine feststehende Tatsache (Art des Rechts, rechtmäßige Kriegshandlung); `false` heißt nur: Abs 2 sperrt das Außerkraftsetzen nicht, **nicht, dass es zulässig wäre** (Abs 1 mit seinen Voraussetzungen ist nicht modelliert).

## Befunde

* **Ohne Abs 2 und ohne Rechtfertigungsziel (`verboten_ohne_abwaegung`):** Für `Behandlung` gibt es kein Feld, mit dem ein Ziel oder eine Verhältnismäßigkeit das Ergebnis ändern könnte; wo beide Voraussetzungen `ja` sind, ist das Ergebnis `verboten`, auch wenn man sich ein gewichtiges Ziel dazudenkt.
* **Art 3, 4 Abs 1 und 7 sind nach Art 15 Abs 2 durch Notstand nicht außer Kraft zu setzen (`abs2_sperrt_art3_art4_art7`);** Art 2 nur bei Todesfällen aus rechtmäßigen Kriegshandlungen (`art2_nur_kriegshandlung`). Alle anderen Rechte der Konvention sperrt Abs 2 nicht (`art8_nicht_gesperrt`).
* **Das Verbot nach Art 3 ist enger als eine Verhältnismäßigkeitsprüfung, nicht weiter:** Es kommt auf Zurechenbarkeit und Mindestschwere an; Ziele des Staates sind keine Prüfungsstufe.

## Nicht modelliert

* Art 15 Abs 1 EMRK (Voraussetzungen des Abweichens im Notstand: Krieg oder anderer öffentlicher Notstand, Maß des unbedingt Erforderlichen, Mitteilungspflicht).
* Die Schwelle der „Mindestschwere“ (Dauer, Auswirkungen, Alter, Geschlecht, Gesundheit des Opfers nach der Rechtsprechung des EGMR) und die Abgrenzung der drei Stufen Folter, unmenschlich, erniedrigend.
* Positive Pflichten (Ermittlungspflicht, Schutzpflicht) und die Beweislast.
* Abschiebung bei drohender Verletzung: `EMRK.Ausweisung`.

## Spannungen

### Art 3 EMRK nennt weder Zurechnung noch Menschenwürde, der VfGH verlangt beides
**Art:** Ergänzung

**Wortlaut:** Art 3 EMRK: „Niemand darf der Folter oder unmenschlicher oder erniedrigender Strafe oder Behandlung unterworfen werden.“ (`NOR12016934`)

**Rechtsprechung:** VfGH U2131/2012, 6. 3. 2014: „Eine dem Staat zuzurechnende Behandlung ist als eine Verletzung der durch Art3 EMRK verfassungsgesetzlich gewährleisteten Rechte zu werten, wenn ihr eine die Menschenwürde beeinträchtigende gröbliche Missachtung des Betroffenen als Person innewohnt.“

**Modell:** Das Modell folgt der Rechtsprechung: `Behandlung` hat die Felder `zurechenbar` und `mindestschwere`, beide mit Voreinstellung `offen` (`verboten_iff`). Der Wortlaut allein (jede „Behandlung“) ginge weiter, als die Rechtsprechung verlangt; ob eine Behandlung durch Private nach Art 3 erfasst ist, bleibt hier offen (Feld `zurechenbar`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Absolut

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Behandlung oder Strafe im Sinne des Art 3 EMRK, mit den zwei Voraussetzungen der Rechtsprechung. Es gibt **kein Feld für ein Ziel und keines für Verhältnismäßigkeit**. -/
structure Behandlung where
  /-- Die Behandlung ist dem Staat zuzurechnen (VfGH U2131/2012). -/
  zurechenbar : Wertung := .offen
  /-- Sie erreicht die Mindestschwere: Folter, unmenschliche oder erniedrigende Behandlung oder Strafe (die „gröbliche Missachtung“ der Menschenwürde nach VfGH U2131/2012). -/
  mindestschwere : Wertung := .offen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung von Art 3 EMRK. Es gibt keinen Ausgang „erlaubt“. -/
inductive Ergebnis where
  /-- Beide Voraussetzungen stehen fest: verboten. -/
  | verboten
  /-- Eine Voraussetzung fehlt feststehend: Art 3 ist nicht berührt (nicht: die Behandlung ist rechtmäßig). -/
  | nichtBetroffen
  /-- Nicht entschieden. Weder verboten noch nichtBetroffen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Prüfung: Kleene-„und“ der beiden Voraussetzungen, ohne Abwägung. -/
def pruefe (b : Behandlung) : Ergebnis :=
  match Wertung.und b.zurechenbar b.mindestschwere with
  | .ja => .verboten
  | .nein => .nichtBetroffen
  | .offen => .offen

/-- **Satz (verboten genau dann, wenn beide Voraussetzungen `ja` sind):** Ein `offen` genügt nie. -/
theorem verboten_iff (b : Behandlung) :
    pruefe b = .verboten ↔ b.zurechenbar = .ja ∧ b.mindestschwere = .ja := by
  unfold pruefe
  cases h1 : b.zurechenbar <;> cases h2 : b.mindestschwere <;> simp [Wertung.und]

/-- **Satz (ein feststehendes `nein` schlägt Offen):** Fehlt eine Voraussetzung feststehend, ist das Ergebnis `nichtBetroffen`, gleich wie die andere ausfällt. -/
theorem nein_schlaegt_offen (b : Behandlung) (h : b.zurechenbar = .nein ∨ b.mindestschwere = .nein) :
    pruefe b = .nichtBetroffen := by
  unfold pruefe
  cases h1 : b.zurechenbar <;> cases h2 : b.mindestschwere <;> simp_all [Wertung.und]

/-- **Satz (offen ist nie verboten):** Ist eine Voraussetzung offen, ist das Ergebnis nicht `verboten`. -/
theorem offen_nie_verboten (b : Behandlung) (h : b.zurechenbar = .offen ∨ b.mindestschwere = .offen) :
    pruefe b ≠ .verboten := by
  intro hv
  have := (verboten_iff b).1 hv
  rcases h with h | h <;> simp_all

/-- **Satz (die Voreinstellung ist offen):** Eine Behandlung, über die nichts bestimmt ist, ist `offen`: nicht verboten, nicht „nicht betroffen“. -/
theorem voreinstellung_offen : pruefe ({} : Behandlung) = .offen := by decide

/-- **Satz (ohne Abwägung, ausgewiesen):** Das Ergebnis hängt nur von den zwei Voraussetzungen ab: Zwei Behandlungen mit gleicher Zurechenbarkeit und Mindestschwere haben dasselbe Ergebnis. -/
theorem verboten_ohne_abwaegung (b c : Behandlung) (h1 : b.zurechenbar = c.zurechenbar)
    (h2 : b.mindestschwere = c.mindestschwere) : pruefe b = pruefe c := by
  unfold pruefe; rw [h1, h2]

/-- **Gegenstück (Beispiel):** Bei einem Eingriff nach der Schablone `EMRK.Eingriff` (hier Art 8 Abs 2) führt ein Ziel samt Verhältnismäßigkeit zu `gerechtfertigt`. -/
theorem gegenstueck_eingriff_gerechtfertigt :
    Eingriff.pruefe Eingriff.art8
      { schutzbereich := .ja, eingriff := true, gesetzlicheGrundlage := .ja, ziel := some .gesundheit,
        zielVerfolgt := .ja, verhaeltnismaessig := .ja } = Eingriff.Ergebnis.gerechtfertigt := by decide

/-- **Gegenstück (Beispiel):** Für `Behandlung` mit beiden Voraussetzungen `ja` ist das Ergebnis dagegen `verboten`; ein Ziel kann es nicht ändern (es gibt keines). -/
theorem gegenstueck_art3_verboten : pruefe { zurechenbar := .ja, mindestschwere := .ja } = .verboten := by decide

/-- Die Rechte, die Art 15 Abs 2 EMRK einzeln nennt, und zwei Beispiele für die übrigen. -/
inductive Recht where
  /-- Art 2: Recht auf Leben. -/
  | art2
  /-- Art 3: Folterverbot. -/
  | art3
  /-- Art 4 Abs 1: Verbot der Sklaverei und Leibeigenschaft. -/
  | art4Abs1
  /-- Art 4 Abs 2: Verbot der Zwangs- und Pflichtarbeit (in Abs 2 nicht genannt). -/
  | art4Abs2
  /-- Art 5: Freiheit und Sicherheit (in Abs 2 nicht genannt). -/
  | art5
  /-- Art 7: keine Strafe ohne Gesetz. -/
  | art7
  /-- Art 8: Privat- und Familienleben (in Abs 2 nicht genannt). -/
  | art8
  deriving DecidableEq, Repr

/-- Sperrt Art 15 Abs 2 EMRK das Außerkraftsetzen dieses Rechts im Notstand? `rechtmaessigeKriegshandlung`: Der Todesfall ist auf eine rechtmäßige Kriegshandlung zurückzuführen (nur für Art 2). `false` heißt nur: Abs 2 sperrt nicht, **nicht, dass das Abweichen zulässig wäre** (Abs 1 ist nicht modelliert). -/
def durchAbs2Gesperrt (r : Recht) (rechtmaessigeKriegshandlung : Bool) : Bool :=
  match r with
  | .art2 => !rechtmaessigeKriegshandlung
  | .art3 => true
  | .art4Abs1 => true
  | .art7 => true
  | .art4Abs2 => false
  | .art5 => false
  | .art8 => false

/-- **Satz (Art 3, 4 Abs 1 und 7 sind gesperrt):** gleich ob eine Kriegshandlung vorliegt. -/
theorem abs2_sperrt_art3_art4_art7 (k : Bool) :
    durchAbs2Gesperrt .art3 k = true ∧ durchAbs2Gesperrt .art4Abs1 k = true ∧ durchAbs2Gesperrt .art7 k = true := by
  simp [durchAbs2Gesperrt]

/-- **Satz (Art 2 nur bei Todesfällen aus rechtmäßigen Kriegshandlungen nicht gesperrt):** -/
theorem art2_nur_kriegshandlung (k : Bool) : durchAbs2Gesperrt .art2 k = !k := by
  simp [durchAbs2Gesperrt]

/-- **Satz (Art 8 ist von Abs 2 nicht gesperrt):** Ob das Abweichen zulässig wäre, sagt Abs 1. -/
theorem art8_nicht_gesperrt (k : Bool) : durchAbs2Gesperrt .art8 k = false := by
  simp [durchAbs2Gesperrt]

end AustrianLawLean.EMRK.Absolut
