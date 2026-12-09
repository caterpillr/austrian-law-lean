/-!
# Forstgesetz 1975: Strafen (§ 174 Abs 1 und 3)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975: § 174 (`NOR40256566`). Eine kundgemachte Fassung ab 1. Jänner 2027 gibt es nicht.

Zitate (alle gekürzt):
* **§ 174 Abs 1 ForstG (Tatbestände lit a Z 1, 3, 6, 29, lit b Z 5):** „Wer a) 1. entgegen § 13 eine Wiederbewaldung oder die Nachbesserung einer Verjüngung nicht durchführt; […] 3. das Waldverwüstungsverbot des § 16 Abs. 1 nicht befolgt; […] 6. das Rodungsverbot
  des § 17 Abs. 1 nicht befolgt; […] 29. Kahlhiebe entgegen dem Verbot des § 82 Abs. 1 durchführt; […] b) […] 5. entgegen § 34 Abs. 2 bis 4 Sperren durchführt; […] begeht – sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist – eine Verwaltungsübertretung. Diese Übertretungen sind in den Fällen 1. der lit. a mit einer Geldstrafe bis zu 7 270 Euro oder mit Freiheitsstrafe bis zu vier Wochen,
  2. der lit. b mit einer Geldstrafe bis zu 3 630 Euro oder mit Freiheitsstrafe bis zu zwei Wochen, 3. der lit. c mit einer Geldstrafe bis zu 360 Euro oder mit Freiheitsstrafe bis zu einer Woche zu ahnden.“
* **§ 174 Abs 3 ForstG (lit a, lit b Z 1 bis 7, lit c, d, e gekürzt):** „Eine Verwaltungsübertretung begeht ferner, wer a) Wald zu Erholungszwecken entgegen dem Verbot des § 33 Abs. 2 oder ohne die gemäß Abs. 3 vorgesehene Zustimmung, entgegen deren Inhalt oder unter Außerachtlassung der nötigen
  Vorsicht benützt, gemäß § 34 Abs. 1 gesperrte Waldflächen oder gemäß Abs. 7 gesperrte Wege benützt […]; b) unbefugt im Walde 1. eine für das allgemeine Befahren erkennbar gesperrte Forststraße befährt, Fahrzeuge abstellt, […] 2. sich Früchte oder Samen der im Anhang und in der Verordnung gemäß
  § 1a Abs. 1a angeführten Holzgewächse zu Erwerbszwecken oder Pilze in einer Menge von mehr als zwei Kilogramm pro Tag aneignet, 3. Erde, Rasen oder sonstige Bodenbestandteile in mehr als geringem Ausmaß oder stehendes oder geerntetes Holz oder Harz sich aneignet, 4. stehende Bäume, deren
  Wurzeln oder Äste, liegende Stämme, junge Bäume oder Strauchpflanzen beschädigt […] 5. Kennzeichnungen von Schonungsflächen, […] entfernt, zerstört oder beschädigt, […] 6. Aufforstungs- oder sonstige Verjüngungsflächen beschädigt, 7. Wasserläufe ab- oder zuleitet oder Feuerstellen entgegen den
  Bestimmungen des § 40 errichtet oder unterhält; c) Abfall wegwirft; d) Pilz- und Beerensammelveranstaltungen durchführt oder daran teilnimmt; e) Wald entgegen dem Verbot des § 33 Abs. 3 im Bereich von Aufstiegshilfen außerhalb markierter Pisten oder Schirouten benützt. Diese Übertretungen sind in den Fällen
  1. der lit. a, der lit. b Z 2 und der lit. c mit einer Geldstrafe bis zu 150 Euro, 2. der lit. b Z 1, 3 und 4 und der lit. d und e mit einer Geldstrafe bis zu 730 Euro oder mit Freiheitsstrafe bis zu einer Woche, 3. der lit. b Z 5 bis 7 mit einer Geldstrafe bis zu 3 630 Euro oder mit Freiheitsstrafe bis zu zwei Wochen zu ahnden.“
* **§ 174 Abs 4 ForstG:** „Bei Vorliegen besonders erschwerender Umstände können die in den Abs. 1 und 3 angeführten Strafen auch nebeneinander verhängt werden.“
* **§ 174 Abs 5 lit a ForstG:** „Unbefugt im Sinne des Abs. 3 lit. b handelt, wer a) weder Waldeigentümer, Fruchtnießer oder Nutzungsberechtigter ist und auch nicht in deren Auftrag oder mit deren Wissen handelt, […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: keine Abfrage zu § 174 (die Strafrahmen stehen im Wortlaut). Der Satz „unbefugt“ und die Einzelfälle sind nicht modelliert.

## Modellannahmen

* Die Rechenregel gibt den **Höchstbetrag** der Geldstrafe in Cent (Euro mal 100) und die Freiheitsstrafe in Wochen zurück, nicht die Strafe im Einzelfall. Die Zuordnung der Tatbestände zu den Stufen folgt den Ziffern des Wortlauts (Auswahl, nicht alle Ziffern).
* Abs 3 lit b („unbefugt“): nur die Aneignung von Pilzen (`aneignungPilzeStrafbar`) hat eine Rechenregel: Der Wortlaut nennt „mehr als zwei Kilogramm pro Tag“, das Modell rechnet in Gramm und prüft `2 000 < gramm`. Früchte und Samen sind nur „zu Erwerbszwecken“ erfasst (Eingabe).
  Die Bedingung „unbefugt“ nach Abs 5 ist Eingabe (`unbefugt`).
* „Oder“ in Abs 1: Geldstrafe oder Freiheitsstrafe; die Strafe im Einzelfall ist Ermessen; nach Abs 4 kann sie bei besonders erschwerenden Umständen auch nebeneinander verhängt werden (Eingabe).

## Befunde

* **Drei Stufen für Waldschäden (`abs1_stufen`):** Rodung ohne Bewilligung, Waldverwüstung, unterlassene Wiederbewaldung und verbotene Kahlhiebe kosten bis zu 7 270 Euro oder bis zu vier Wochen Freiheitsstrafe (lit a); verbotene Sperren bis zu 3 630 Euro oder zwei Wochen (lit b).
  Die Rodung ohne Bewilligung steht auf der obersten Stufe (`rodung_oberste_stufe`).
* **Pilze: 2 Kilogramm sind frei, 2 001 Gramm nicht (`pilze_grenzen`):** Wer als Unbefugter (kein Eigentümer, kein Nutzungsberechtigter) mehr als zwei Kilogramm Pilze pro Tag sammelt, riskiert bis zu 150 Euro; bis zu zwei Kilogramm sind nach dieser Bestimmung nicht strafbar.
  Zu den Erwerbszwecken bei Früchten gilt dieselbe Stufe.
* **Kein Abstufungsfehler (`abs3_hoechstens_stufe_b`):** Jede Übertretung nach Abs 3 ist mit höchstens 3 630 Euro strafbar, also nie höher als die lit b des Abs 1; die schwersten Waldfrevel des Abs 3 (Kennzeichnungen entfernen, Verjüngungen beschädigen, Feuerstellen) liegen auf der Höhe der Sperren-Übertretung.

## Nicht modelliert

* Abs 4 (Verhängung nebeneinander bei besonders erschwerenden Umständen): nur zitiert, keine Rechenregel.
* Alle anderen Tatbestände des § 174 (Abs 1 lit a Z 2, 4, 5, 7 bis 28, 30 bis 41, lit b Z 1 bis 4, 6 bis 35, lit c, Abs 3 lit a bis e im Einzelnen), Entscheidung über privatrechtliche Ansprüche (Abs 2), Organstrafverfügungen (Abs 6), Verfall (Abs 7 bis 9), den Fluss der Geldstrafen (Abs 11), die Versuchsstrafbarkeit (Abs 1 lit a Z 19b), die Verjährung
  (VStG, siehe `VStG.Verjaehrung`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ForstG.Strafen

/-- Ein Strafrahmen nach § 174 ForstG: der Höchstbetrag der Geldstrafe in Cent und die Freiheitsstrafe bis zu so vielen Wochen. -/
structure Strafrahmen where
  /-- Höchstbetrag der Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Freiheitsstrafe bis zu so vielen Wochen; `none`: im Absatz nicht genannt. -/
  freiheitWochen : Option Nat
  deriving DecidableEq, Repr

/-- § 174 Abs 1 lit a ForstG: Geldstrafe bis zu 7 270 Euro (727 000 Cent) oder Freiheitsstrafe bis zu vier Wochen. -/
def stufeA : Strafrahmen := ⟨727000, some 4⟩

/-- § 174 Abs 1 lit b ForstG: Geldstrafe bis zu 3 630 Euro (363 000 Cent) oder Freiheitsstrafe bis zu zwei Wochen. -/
def stufeB : Strafrahmen := ⟨363000, some 2⟩

/-- § 174 Abs 1 lit c ForstG: Geldstrafe bis zu 360 Euro (36 000 Cent) oder Freiheitsstrafe bis zu einer Woche. -/
def stufeC : Strafrahmen := ⟨36000, some 1⟩

/-- Die Tatbestände (Auswahl) des § 174 Abs 1 ForstG. -/
inductive Abs1Tatbestand where
  /-- lit a Z 1: Wiederbewaldung oder Nachbesserung entgegen § 13 nicht durchgeführt. -/
  | wiederbewaldungUnterlassen
  /-- lit a Z 3: Waldverwüstungsverbot des § 16 Abs 1 nicht befolgt. -/
  | waldverwuestung
  /-- lit a Z 6: Rodungsverbot des § 17 Abs 1 nicht befolgt. -/
  | rodungOhneBewilligung
  /-- lit a Z 29: Kahlhiebe entgegen dem Verbot des § 82 Abs 1. -/
  | verbotenerKahlhieb
  /-- lit b Z 5: Sperren entgegen § 34 Abs 2 bis 4. -/
  | sperreEntgegenParagraph34
  deriving DecidableEq, Repr

/-- § 174 Abs 1 ForstG: Der Strafrahmen des Tatbestands (lit a oder lit b). -/
def abs1Rahmen : Abs1Tatbestand → Strafrahmen
  | .wiederbewaldungUnterlassen => stufeA
  | .waldverwuestung => stufeA
  | .rodungOhneBewilligung => stufeA
  | .verbotenerKahlhieb => stufeA
  | .sperreEntgegenParagraph34 => stufeB

/-- Die Tatbestände (Auswahl) des § 174 Abs 3 ForstG. -/
inductive Abs3Tatbestand where
  /-- lit a: Wald entgegen § 33 Abs 2 oder ohne Zustimmung nach Abs 3 benützt, gesperrte Flächen benützt: bis 150 Euro. -/
  | verbotswidrigBenuetzt
  /-- lit b Z 2: Früchte oder Samen zu Erwerbszwecken oder Pilze über zwei Kilogramm pro Tag: bis 150 Euro. -/
  | fruechteOderPilzeAngeeignet
  /-- lit c: Abfall wegwerfen: bis 150 Euro. -/
  | abfallWegwerfen
  /-- lit b Z 1: gesperrte Forststraße befahren, Fahrzeuge abstellen, Tore offen lassen: bis 730 Euro. -/
  | forststrasseBefahren
  /-- lit b Z 3: Erde, Rasen, Holz oder Harz in mehr als geringem Ausmaß aneignen: bis 730 Euro. -/
  | erdeHolzAngeeignet
  /-- lit b Z 4: Bäume, Äste, Stämme oder junge Pflanzen beschädigen oder entfernen: bis 730 Euro. -/
  | baeumeBeschaedigt
  /-- lit d: Pilz- und Beerensammelveranstaltungen durchführen oder daran teilnehmen: bis 730 Euro. -/
  | sammelveranstaltung
  /-- lit e: Benützung entgegen § 33 Abs 3 im Bereich von Aufstiegshilfen außerhalb markierter Pisten: bis 730 Euro. -/
  | schiAbfahrtAusserhalbPiste
  /-- lit b Z 5: Kennzeichnungen, Forststraßen, Zäune oder Einrichtungen entfernen, zerstören oder beschädigen: bis 3 630 Euro. -/
  | kennzeichnungenZerstoert
  /-- lit b Z 6: Aufforstungs- oder Verjüngungsflächen beschädigen: bis 3 630 Euro. -/
  | verjuengungBeschaedigt
  /-- lit b Z 7: Wasserläufe ab- oder zuleiten oder Feuerstellen entgegen § 40: bis 3 630 Euro. -/
  | wasserlaufOderFeuerstelle
  deriving DecidableEq, Repr

/-- § 174 Abs 3 ForstG: Der Strafrahmen des Tatbestands: 150 Euro (ohne Freiheitsstrafe), 730 Euro mit einer Woche, 3 630 Euro mit zwei Wochen. -/
def abs3Rahmen : Abs3Tatbestand → Strafrahmen
  | .verbotswidrigBenuetzt => ⟨15000, none⟩
  | .fruechteOderPilzeAngeeignet => ⟨15000, none⟩
  | .abfallWegwerfen => ⟨15000, none⟩
  | .forststrasseBefahren => ⟨73000, some 1⟩
  | .erdeHolzAngeeignet => ⟨73000, some 1⟩
  | .baeumeBeschaedigt => ⟨73000, some 1⟩
  | .sammelveranstaltung => ⟨73000, some 1⟩
  | .schiAbfahrtAusserhalbPiste => ⟨73000, some 1⟩
  | .kennzeichnungenZerstoert => ⟨363000, some 2⟩
  | .verjuengungBeschaedigt => ⟨363000, some 2⟩
  | .wasserlaufOderFeuerstelle => ⟨363000, some 2⟩

/-- § 174 Abs 3 lit b Z 2 ForstG: Strafbar ist, wer unbefugt Pilze in einer Menge von mehr als zwei Kilogramm (2 000 Gramm) pro Tag aneignet oder Früchte oder Samen zu Erwerbszwecken; „unbefugt“ ist nach Abs 5 Eingabe (Waldeigentümer, Nutzungsberechtigte und in deren Auftrag Handelnde sind es nicht). -/
def aneignungPilzeStrafbar (unbefugt : Bool) (pilzeGrammProTag : Nat) (fruechteOderSamenZuErwerbszwecken : Bool) : Bool :=
  unbefugt && (decide (2000 < pilzeGrammProTag) || fruechteOderSamenZuErwerbszwecken)

/-- Die drei Stufen des Abs 1 sind der Höhe nach geordnet: lit a über lit b über lit c (Geldstrafe und Freiheitsstrafe; Zahlenvergleich, ausgewiesen). -/
theorem abs1_stufen :
    stufeA.geldCent = 7270 * 100 ∧ stufeB.geldCent = 3630 * 100 ∧ stufeC.geldCent = 360 * 100 ∧
    stufeC.geldCent < stufeB.geldCent ∧ stufeB.geldCent < stufeA.geldCent ∧
    stufeA.freiheitWochen = some 4 ∧ stufeB.freiheitWochen = some 2 ∧ stufeC.freiheitWochen = some 1 := by decide

/-- Die Rodung ohne Bewilligung steht auf der obersten Stufe, die verbotene Sperre auf der mittleren (§ 174 Abs 1 lit a Z 6, lit b Z 5). -/
theorem rodung_oberste_stufe : abs1Rahmen .rodungOhneBewilligung = stufeA ∧ abs1Rahmen .sperreEntgegenParagraph34 = stufeB := by decide

/-- Jede Übertretung nach Abs 3 ist mit höchstens 3 630 Euro strafbar (Stufe lit b des Abs 1), mit höchstens zwei Wochen Freiheitsstrafe, wenn eine genannt ist (Zahlenvergleich, ausgewiesen). -/
theorem abs3_hoechstens_stufe_b (t : Abs3Tatbestand) :
    (abs3Rahmen t).geldCent ≤ stufeB.geldCent ∧ ∀ w, (abs3Rahmen t).freiheitWochen = some w → w ≤ 2 := by
  cases t <;> simp [abs3Rahmen, stufeB]

/-- Alle drei Stufen des Abs 3 kommen vor: Abfall wegwerfen bis 150 Euro ohne Freiheitsstrafe, Bäume beschädigen bis 730 Euro oder eine Woche, Kennzeichnungen zerstören bis 3 630 Euro oder zwei Wochen. -/
theorem abs3_stufen :
    (abs3Rahmen .abfallWegwerfen).geldCent = 150 * 100 ∧ (abs3Rahmen .abfallWegwerfen).freiheitWochen = none ∧
    (abs3Rahmen .baeumeBeschaedigt).geldCent = 730 * 100 ∧ (abs3Rahmen .baeumeBeschaedigt).freiheitWochen = some 1 ∧
    (abs3Rahmen .kennzeichnungenZerstoert).geldCent = 3630 * 100 ∧ (abs3Rahmen .kennzeichnungenZerstoert).freiheitWochen = some 2 := by decide

/-- Pilze: Zwei Kilogramm (2 000 Gramm) pro Tag sind nach dieser Bestimmung nicht strafbar, 2 001 Gramm schon, ein Unbefugter vorausgesetzt; wer nicht unbefugt handelt, ist nach dieser Ziffer nicht strafbar; Früchte zu Erwerbszwecken sind es unabhängig von der Menge. Beide Ausgänge kommen vor. -/
theorem pilze_grenzen :
    aneignungPilzeStrafbar true 2000 false = false ∧ aneignungPilzeStrafbar true 2001 false = true ∧
    aneignungPilzeStrafbar false 5000 false = false ∧ aneignungPilzeStrafbar true 0 true = true := by decide

/-- Wer mehr Pilze sammelt, ist nie besser gestellt: Ist die Aneignung bei `m1` Gramm strafbar, so auch bei jeder größeren Menge (Schwelle `<`). -/
theorem pilze_mono (u : Bool) (m1 m2 : Nat) (f : Bool) (h : m1 ≤ m2) (e : aneignungPilzeStrafbar u m1 f = true) : aneignungPilzeStrafbar u m2 f = true := by
  unfold aneignungPilzeStrafbar at *
  cases u <;> cases f <;> simp only [Bool.false_and, Bool.true_and, Bool.or_false, Bool.or_true, decide_eq_true_eq, Bool.and_true] at * <;> omega

end AustrianLawLean.ForstG.Strafen
