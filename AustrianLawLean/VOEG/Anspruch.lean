import AustrianLawLean.Grundlagen.Wertung

/-!
# Verkehrsopfer-Entschädigung: Entschädigungsfälle und Mitfahrer (§ 4 Abs 1, 3, 4, 5 VOEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Verkehrsopfer-Entschädigungsgesetz (VOEG), Gesetzesnummer 20005369:
§ 4 (`NOR40256436`, in der Fassung des Kraftfahr-Versicherungsrechts-Änderungsgesetzes 2023, BGBl. I Nr. 129/2023, seit 23. 12. 2023;
§ 19 Abs 6 regelt die Anwendung auf ältere Anträge). Zitate:

* **§ 4 Abs 1:** „Der Fachverband hat Entschädigung für Personen- und Sachschäden zu leisten, die im Inland durch ein nach den
  kraftfahrrechtlichen Bestimmungen versicherungspflichtiges Fahrzeug verursacht wurden, wenn 1. trotz bestehender Versicherungspflicht
  kein Versicherungsvertrag bestand, 2. eine zivilrechtlich haftpflichtige Person nicht ermittelt werden konnte, 3. das Fahrzeug ohne Willen
  des Halters benützt wurde und dieser nach § 6 EKHG von der Haftung befreit ist, 4. der Haftpflichtversicherer nicht zur Deckung verpflichtet
  ist, weil der Schädiger den Eintritt der Tatsache, für die er schadenersatzpflichtig ist, vorsätzlich und rechtswidrig herbeiführte, oder
  5. der Versicherungsvertrag aufgrund einer Hinterlegung des Zulassungsscheines und der Kennzeichentafeln gemäß § 52 des
  Kraftfahrgesetzes 1967 (KFG 1967), BGBl. Nr. 267/1967, ruhend gestellt wurde.“
* **§ 4 Abs 3:** „Der Fachverband hat im Fall des Abs. 1 Z 1 auch dann Entschädigung zu leisten, wenn mit einem Fahrzeug Schäden nicht im
  Inland verursacht wurden, das Risiko aber als im Inland belegen gilt (§ 5 Z 20 lit. a sublit. bb des Versicherungsaufsichtsgesetzes 2016,
  BGBl. I Nr. 34/2015).“
* **§ 4 Abs 4:** „Der Fachverband hat im Fall des Abs. 1 Z 2 auch dann Entschädigung zu leisten, wenn nicht ermittelt werden kann, ob das
  Fahrzeug, das den Schaden verursachte, nach den kraftfahrrechtlichen Bestimmungen versicherungspflichtig war.“
* **§ 4 Abs 5:** „Personen, die im Zeitpunkt des Schadensereignisses mit ihrem Willen in einem Fahrzeug befördert wurden, sind nicht zu
  entschädigen, wenn sie wussten, dass auf das Fahrzeug die Voraussetzungen des Abs. 1 Z 1 oder 3 zutrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Tatsachen sind Eingaben ohne Voreinstellung.** Inlandsbezug, Versicherungspflicht, Ziffern 1 bis 5 und das Risiko-Inland des
  Abs 3 sind Pflichtfelder.
* **Der Eingangssatz des Abs 1 gilt für Z 1 bis 5 (Lesart), mit zwei Erweiterungen:** Z 1 mit Risiko-Inland (Abs 3) und Z 2 bei
  nicht ermittelbarer Versicherungspflicht (Abs 4). Die Ausnahmen aus Abs 3 und 4 sind nur für die genannten Ziffern gefasst.
* **Wissen und Mitfahrt** (Abs 5) sind Tatsachen beziehungsweise Wertungen; das Wissen um „die Voraussetzungen“ ist als Wissen um
  Z 1 oder Z 3 gefasst, nicht als allgemeines Wissen über das Fahrzeug.

## Befunde

* **Der Inlandsbezug ist nicht die einzige Tür (`abs3_risiko_inland`, `abs4_unbekannt`):** Z 1 greift auch bei einem Schaden im Ausland,
  wenn das Risiko als im Inland belegen gilt; Z 2 greift auch, wenn die Versicherungspflicht nicht ermittelbar ist.
* **Ohne eine der Ziffern kein Fall (`fall_braucht_ziffer`):** Trifft keine Ziffer zu, ist der Fall nicht gegeben.
* **Der Mitfahrer verliert den Anspruch nur bei Wissen über Z 1 oder Z 3 (`mitfahrer_nur_z1_z3`, ausgewiesen):** Die Ziffern 2, 4 und 5
  schließen den Mitfahrer nach § 4 Abs 5 nicht aus.
* **Feststehend schlägt offen beim Mitfahrer (`mitfahrer_wissen_fehlt`):** Steht das Wissen nicht fest (Wertung nein), ist der Ausschluss
  nein, auch wenn die Voraussetzungen zutreffen.

## Nicht modelliert

* § 4 Abs 2 (Leistungen so zu erbringen, als ob ein Anspruch und eine Versicherung bestünden): Regel für die Zahlung, nicht für die Fallauswahl.
* § 5 und § 8a (Insolvenz des Versicherers, Entschädigungsstellen anderer EWR-Staaten), § 6 (nicht versicherungspflichtige Fahrzeuge),
  § 8 (Auslandsunfälle), § 9: eigene Fallgruppen, hier nicht.
* Die Fristen (drei Monate nach § 5 Abs 6, vier Wochen nach § 8 Abs 3) und das Verfahren nach § 5 Abs 6 bis 9.
* § 4 Abs 6 (Sachschäden) und § 7 (Gurten- und Helmpflicht): siehe `Sachschaden`.
* Die Pflichten des Geschädigten nach § 10 (Meldung, Mitwirkung, Schadenminderung).
* Die Anwendung der Ziffer 5 und der Fassung 2023 auf ältere Anträge (§ 19 Abs 6): Das Modell rechnet mit der geltenden Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 1, 3, 4 und 5 VOEG | `abs3_risiko_inland`, `abs4_unbekannt`, `fall_braucht_ziffer`, `mitfahrer_nur_z1_z3`, `mitfahrer_wissen_fehlt`

namespace AustrianLawLean.VOEG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Tatsachen des § 4 Abs 1, 3 und 4 VOEG. Alle Felder sind Pflichtangaben ohne Voreinstellung. -/
structure Unfall where
  /-- Schaden im Inland (Eingangssatz des Abs 1). -/
  imInland : Bool
  /-- Das Fahrzeug ist nach den kraftfahrrechtlichen Bestimmungen versicherungspflichtig (Eingangssatz des Abs 1). -/
  versicherungspflichtig : Bool
  /-- Abs 4: Es kann nicht ermittelt werden, ob das Fahrzeug versicherungspflichtig war. -/
  versicherungspflichtUnbekannt : Bool
  /-- Abs 3: Der Schaden ist nicht im Inland verursacht, das Risiko gilt aber als im Inland belegen. -/
  risikoImInland : Bool
  /-- § 4 Abs 1 Z 1: trotz bestehender Versicherungspflicht kein Versicherungsvertrag. -/
  keinVertrag : Bool
  /-- § 4 Abs 1 Z 2: eine zivilrechtlich haftpflichtige Person konnte nicht ermittelt werden. -/
  nichtErmittelt : Bool
  /-- § 4 Abs 1 Z 3: ohne Willen des Halters benützt, und der Halter ist nach § 6 EKHG befreit. -/
  ohneWillen : Bool
  /-- § 4 Abs 1 Z 4: der Haftpflichtversicherer ist nicht zur Deckung verpflichtet, weil der Schädiger vorsätzlich und rechtswidrig
  den Eintritt herbeiführte. -/
  vorsatz : Bool
  /-- § 4 Abs 1 Z 5: Versicherungsvertrag ruhend gestellt nach Hinterlegung nach § 52 KFG 1967. -/
  ruhend : Bool

/-- § 4 Abs 1, 3 und 4 VOEG: Liegt ein Entschädigungsfall vor? Die drei Wege: der Regelfall (Inland, Versicherungspflicht und eine
der Ziffern 1, 2 oder 3 bis 5), das Risiko-Inland für Z 1 (Abs 3) und die unbekannte Versicherungspflicht für Z 2 (Abs 4). -/
def entschaedigungsfall (u : Unfall) : Bool :=
  (u.imInland && u.versicherungspflichtig && (u.keinVertrag || u.ohneWillen || u.vorsatz || u.ruhend))
  || (u.imInland && u.nichtErmittelt && (u.versicherungspflichtig || u.versicherungspflichtUnbekannt))
  || (u.risikoImInland && u.keinVertrag)

/-- § 4 Abs 5 VOEG als Wertung: „ja“, wenn die Person mit Willen mitfuhr und wusste, dass Z 1 oder Z 3 zutrafen. `wusste` ist die
Wertung über das Wissen; Z 1 oder Z 3 kommen aus `u`. -/
def mitfahrerAusschlussW (u : Unfall) (mitWillen : Bool) (wusste : Wertung) : Wertung :=
  und (ofBool mitWillen) (und wusste (ofBool (u.keinVertrag || u.ohneWillen)))

/-- **Satz (Abs 3, Risiko-Inland):** Z 1 mit Risiko-Inland ist ein Fall, auch wenn der Schaden im Ausland entstand. -/
theorem abs3_risiko_inland (u : Unfall) (h1 : u.risikoImInland = true) (h2 : u.keinVertrag = true) :
    entschaedigungsfall u = true := by
  unfold entschaedigungsfall
  simp [h1, h2]

/-- **Satz (Abs 4, unbekannte Versicherungspflicht):** Z 2 im Inland ist ein Fall, auch wenn nicht feststeht, ob das Fahrzeug
versicherungspflichtig war. -/
theorem abs4_unbekannt (u : Unfall) (h1 : u.imInland = true) (h2 : u.nichtErmittelt = true)
    (h3 : u.versicherungspflichtUnbekannt = true) : entschaedigungsfall u = true := by
  unfold entschaedigungsfall
  simp [h1, h2, h3]

/-- **Satz (Ohne Ziffer kein Fall):** Trifft keine der Ziffern zu und gibt es kein Risiko-Inland, ist der Fall nicht gegeben. -/
theorem fall_braucht_ziffer (u : Unfall) (h1 : u.keinVertrag = false) (h2 : u.nichtErmittelt = false)
    (h3 : u.ohneWillen = false) (h4 : u.vorsatz = false) (h5 : u.ruhend = false) (h6 : u.risikoImInland = false) :
    entschaedigungsfall u = false := by
  unfold entschaedigungsfall
  simp [h1, h2, h3, h4, h5, h6]

/-- **Satz (Mitfahrer nur bei Z 1 oder Z 3, ausgewiesen):** Liegen weder Z 1 noch Z 3 vor, schließt Abs 5 den Mitfahrer nicht aus. -/
theorem mitfahrer_nur_z1_z3 (u : Unfall) (mitWillen : Bool) (w : Wertung)
    (h1 : u.keinVertrag = false) (h3 : u.ohneWillen = false) :
    mitfahrerAusschlussW u mitWillen w = nein := by
  cases mitWillen <;> cases w <;> simp [mitfahrerAusschlussW, und, ofBool, h1, h3]

/-- **Satz (Feststehend schlägt offen):** Steht das Wissen nicht fest („nein“), ist der Ausschluss nicht gegeben, auch wenn Z 1 zutrifft. -/
theorem mitfahrer_wissen_fehlt (u : Unfall) (mitWillen : Bool) :
    mitfahrerAusschlussW u mitWillen nein = nein := by
  cases mitWillen <;> simp [mitfahrerAusschlussW, und, ofBool]

/-- Beispiel: ein Unfall im Inland mit einem Fahrzeug ohne Versicherungsvertrag (Z 1). -/
def beispielOhneVertrag : Unfall :=
  { imInland := true, versicherungspflichtig := true, versicherungspflichtUnbekannt := false, risikoImInland := false,
    keinVertrag := true, nichtErmittelt := false, ohneWillen := false, vorsatz := false, ruhend := false }

/-- **Beispiel (Fall):** Ein Unfall ohne Versicherungsvertrag im Inland ist ein Entschädigungsfall. -/
example : entschaedigungsfall beispielOhneVertrag = true := by
  decide

/-- **Beispiel (kein Fall):** Derselbe Schaden im Ausland ohne Risiko-Inland ist kein Fall. -/
example : entschaedigungsfall { beispielOhneVertrag with imInland := false } = false := by
  decide

/-- **Beispiel (Abs 3):** Derselbe Schaden im Ausland, das Risiko gilt als im Inland belegen: ein Fall nach Z 1. -/
example : entschaedigungsfall { beispielOhneVertrag with imInland := false, risikoImInland := true } = true := by
  decide

/-- **Beispiel (Mitfahrer ausgeschlossen):** Mit Willen mitgefahren, Wissen steht fest, Z 1 zutreffend: ausgeschlossen (ja). -/
example : mitfahrerAusschlussW beispielOhneVertrag true ja = ja := by
  decide

/-- **Beispiel (Mitfahrer, Z 2 allein):** Fällt nur Z 2 zu, schließt das Wissen um Z 1 oder Z 3 den Mitfahrer nicht aus (nein). -/
example : mitfahrerAusschlussW { beispielOhneVertrag with keinVertrag := false, nichtErmittelt := true } true ja = nein := by
  decide

end AustrianLawLean.VOEG.Anspruch
