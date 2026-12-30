import AustrianLawLean.Grundlagen.Wertung

/-!
# Verkehrsopfer-Entschädigung: Entschädigungsfälle, Mitfahrer und Meldepflicht (§ 4 Abs 1, 3, 4, 5, § 10 VOEG)

Fassung: RIS, Fassung vom 20. Dezember 2026, CC BY 4.0. Verkehrsopfer-Entschädigungsgesetz (VOEG), Gesetzesnummer `20005369`:
§ 10 (`NOR40088436`), § 4 (`NOR40256436`, in der Fassung des Kraftfahr-Versicherungsrechts-Änderungsgesetzes 2023, BGBl. I Nr. 129/2023, seit 23. 12. 2023;
§ 19 Abs 6 regelt die Anwendung auf ältere Anträge).
Für §§ 6, 8 Abs 3 und 4 und 9 (Abfrage vom 30. Dezember 2026): § 6 (`NOR40256438`), § 8 (`NOR40190522`), § 9 (`NOR40088434`). Zitate:

* **§ 4 Abs 1:** „Der Fachverband hat Entschädigung für Personen- und Sachschäden zu leisten, die im Inland durch ein nach den
  kraftfahrrechtlichen Bestimmungen versicherungspflichtiges Fahrzeug verursacht wurden, wenn 1. trotz bestehender Versicherungspflicht
  kein Versicherungsvertrag bestand, 2. eine zivilrechtlich haftpflichtige Person nicht ermittelt werden konnte, 3. das Fahrzeug ohne Willen
  des Halters benützt wurde und dieser nach § 6 EKHG von der Haftung befreit ist, 4. der Haftpflichtversicherer nicht zur Deckung verpflichtet
  ist, weil der Schädiger den Eintritt der Tatsache, für die er schadenersatzpflichtig ist, vorsätzlich und rechtswidrig herbeiführte, oder
  5. der Versicherungsvertrag aufgrund einer Hinterlegung des Zulassungsscheines und der Kennzeichentafeln gemäß § 52 des
  Kraftfahrgesetzes 1967 (KFG 1967), BGBl. Nr. 267/1967, ruhend gestellt wurde.“
* **§ 10 Abs 2:** „Verletzt der Geschädigte die ihm nach Abs. 1 auferlegten Pflichten vorsätzlich, so verliert er den Anspruch auf
  Entschädigung. Bei grob fahrlässiger Verletzung bleibt der Anspruch nur insoweit bestehen, als der Umfang des Schadens auch bei gehöriger
  Erfüllung dieser Pflichten nicht geringer gewesen wäre.“ Abs 1 Z 1: Personenschäden ohne unnötigen Aufschub der nächsten Polizeidienststelle zu melden.
* **§ 4 Abs 3:** „Der Fachverband hat im Fall des Abs. 1 Z 1 auch dann Entschädigung zu leisten, wenn mit einem Fahrzeug Schäden nicht im
  Inland verursacht wurden, das Risiko aber als im Inland belegen gilt (§ 5 Z 20 lit. a sublit. bb des Versicherungsaufsichtsgesetzes 2016,
  BGBl. I Nr. 34/2015).“
* **§ 4 Abs 4:** „Der Fachverband hat im Fall des Abs. 1 Z 2 auch dann Entschädigung zu leisten, wenn nicht ermittelt werden kann, ob das
  Fahrzeug, das den Schaden verursachte, nach den kraftfahrrechtlichen Bestimmungen versicherungspflichtig war.“
* **§ 4 Abs 5:** „Personen, die im Zeitpunkt des Schadensereignisses mit ihrem Willen in einem Fahrzeug befördert wurden, sind nicht zu
  entschädigen, wenn sie wussten, dass auf das Fahrzeug die Voraussetzungen des Abs. 1 Z 1 oder 3 zutrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
* **Tatsachen und Wertungen sind Eingaben ohne Voreinstellung,** je Merkmal eine. Wertungen sind die Haftungsbefreiung nach § 6
  EKHG (Z 3), ‚vorsätzlich‘ und ‚rechtswidrig‘ (Z 4) und das Wissen (Abs 5). Die Versicherungspflicht ist `ja`, `nein` oder
  `unbekannt` (Abs 4).
* **Strittige Deckung bei Vorsatz (§ 4 Abs 2 Satz 2, 2 Ob 185/12p):** Lehnt der Haftpflichtversicherer die Deckung mit der
  Begründung ab, der Eintritt sei vorsätzlich herbeigeführt (`deckungBestritten`), so trifft Z 4 im Modell zu, auch wenn er in
  Wahrheit zur Deckung verpflichtet ist. Die Wertungen ‚vorsätzlich‘ und ‚rechtswidrig‘ werden auf diesem Weg nicht geprüft. Für die
  Deckungsablehnung mit anderer Begründung siehe `deckungStrittig`.
* **Sonst strittige Deckung (`deckungStrittig`):** Ist aus anderem Grund strittig, ob ein Haftpflichtversicherer einzutreten hat
  (etwa ob zum Unfallszeitpunkt Deckung bestand), gibt das Modell `offen`, außer ein anderer Weg trifft zu. RS0122849 (zum VerkOG)
  sagt, dass dann zunächst der Fachverband zu leisten hat; unter welche Ziffer des Abs 1 das fällt, sagt weder der Text noch eine
  hier gelesene Entscheidung zum VOEG.
* **Nur § 4 Abs 1, 3 und 4.** `fallNachAbs1W` sagt nur, ob einer dieser Wege zutrifft. `nein` heißt nicht, dass es keine
  Entschädigung gibt: §§ 5, 6, 8, 8a und 9 regeln weitere Fälle, die hier nicht geprüft werden.
* **Der Eingangssatz des Abs 1 gilt für Z 1 bis 5 (Lesart), mit zwei Erweiterungen:** Z 1 mit Risiko-Inland (Abs 3) und Z 2 bei
  nicht ermittelbarer Versicherungspflicht (Abs 4). Die Ausnahmen aus Abs 3 und 4 sind nur für die genannten Ziffern gefasst.
* **Wissen und Mitfahrt** (Abs 5): Die Mitfahrt mit Willen ist eine Tatsache, das Wissen eine Wertung. Das Wissen um ‚die
  Voraussetzungen‘ ist als Wissen um Z 1 oder Z 3 gefasst, nicht als allgemeines Wissen über das Fahrzeug.

## Befunde

* **Der Inlandsbezug ist nicht die einzige Tür (`abs3_risiko_inland`, `abs4_unbekannt`):** Z 1 greift auch bei einem Schaden im Ausland,
  wenn das Risiko als im Inland belegen gilt; Z 2 greift auch, wenn die Versicherungspflicht nicht ermittelbar ist.
* **Bestrittene Deckung wegen Vorsatzes genügt für Z 4 (`bestritten_genuegt`):** Im Inland, mit versicherungspflichtigem Fahrzeug,
  ist der Fall gegeben, gleich ob der Versicherer in Wahrheit decken müsste.
* **Ohne eine der Ziffern kein Fall nach § 4 Abs 1, 3, 4 (`kein_fall_nach_abs1_ohne_ziffer`):** Über die übrigen Fallgruppen sagt
  das nichts.
* **Der Mitfahrer verliert den Anspruch nur bei Wissen über Z 1 oder Z 3 (`mitfahrer_nur_z1_z3`, ausgewiesen):** Die Ziffern 2, 4 und 5
  schließen den Mitfahrer nach § 4 Abs 5 nicht aus.
* **Feststehend schlägt offen beim Mitfahrer (`mitfahrer_wissen_fehlt`, ausgewiesen):** Steht fest, dass er nicht wusste (Wertung
  `nein`), ist der Ausschluss `nein`, auch wenn die Voraussetzungen zutreffen. Ohne Mitfahrt mit Willen gilt dasselbe bei
  offenem Wissen (`mitfahrer_ohne_willen`, ausgewiesen).

## Rechtsprechung

OGH-Rechtssätze zu § 4 VOEG, abgefragt am 22. 12. 2026 (RIS-Web, Justiz, ‚VOEG §4‘: sieben Rechtssätze). Gelesen ist der
Entscheidungstext 2 Ob 185/12p (21. 2. 2013); die übrigen Entscheidungstexte sind nicht gelesen. Alle sieben Rechtssätze sind vor
der geltenden Fassung des § 4 (seit 23. 12. 2023) ergangen, teils zum VerkOG.

* RS0128776 (ECLI:AT:OGH0002:2013:RS0128776), 2 Ob 185/12p: »Der Umstand, dass in § 4 Abs 1 Z 4 VOEG ‑ als Voraussetzung für die Entschädigungspflicht des Fachverbands der Versicherungsunternehmungen ‑ davon die Rede ist, dass der Haftpflichtversicherer nicht zur Deckung verpflichtet ist, ändert nichts am Einwendungsausschluss des § 4 Abs 2 letzter Satz VOEG.«
  Im Anlassfall hatte ein mitversicherter Lenker einen Fußgänger angefahren, die Versicherung lehnte wegen Vorsatzes ab, das
  Erstgericht wies gegen den Fachverband ab, weil sie dem Geschädigten haften müsse; Berufungsgericht und OGH bejahten die Haftung
  des Fachverbands dem Grunde nach.
* RS0122848 (ECLI:AT:OGH0002:2007:RS0122848, zum VerkOG ergangen, in 2 Ob 185/12p auf das VOEG fortgeschrieben): »Für die Passivlegitimation des beklagten Fachverbandes reicht es hin, wenn der Haftpflichtversicherer die Versicherungsdeckung mit der Begründung abgelehnt hat, dass gemäß § 152 VersVG kein Versicherungsschutz besteht, weil ein Unfall vorsätzlich, zB in selbstmörderischer Absicht herbeigeführt worden sei.«
* RS0122849 (ECLI:AT:OGH0002:2007:RS0122849, zum VerkOG, ebenso fortgeschrieben): »Die Befriedigung des Geschädigten darf nicht dadurch verzögert werden, dass strittig ist, ob ein Haftpflichtversicherer für den Schaden einzutreten hat (etwa weil unklar ist, ob zum Unfallszeitpunkt Versicherungsdeckung bestand).«
* RS0080553 (ECLI:AT:OGH0002:1983:RS0080553, zu § 152 VersVG): Der Ausschluss wegen vorsätzlicher Herbeiführung durch den
  mitversicherten Lenker erstreckt sich nicht auf den Halter. Der Versicherer kann also decken müssen und trotzdem ablehnen; darum
  sind `keineDeckungspflicht` und `deckungBestritten` getrennte Eingaben.
* RS0128775 (ECLI:AT:OGH0002:2013:RS0128775): Die §§ 4 und 5 VOEG umschreiben die früheren Entschädigungstatbestände des § 2 VerkOG;
  der Fachverband hat nach Verkehrsunfällen im Inland in den aufgezählten Fällen, darunter vorsätzliche Schädigung, Personen- und Sachschäden zu ersetzen.
* RS0126190 (ECLI:AT:OGH0002:2010:RS0126190): »Es besteht kein Zweifel daran, dass der Fachverband nicht nur für Ansprüche aus einem vom Gegner verschuldeten Unfall, sondern auch für auf das EKHG gestützte Schadenersatzforderungen einzustehen hat.« Der Rechtssatz ist zu § 4 Abs 1 Z 2 eingeordnet; bei Z 2 verlangt das Modell kein Verschulden.
* RS0126188 (ECLI:AT:OGH0002:2010:RS0126188): Auch für die Haftung nach § 4 Abs 1 Z 2 müssen adäquat verursachte Schäden vorliegen.
  Die Verursachung ist im Modell die Eingabe `durchFahrzeug`.

## Nicht modelliert

* §§ 1 bis 3 (Zweck, Fachverband als Verpflichteter, Anspruchsberechtigte: nur wer in einem Entschädigungsfall einen Personen-
  oder Sachschaden erlitten hat); dass ein solcher Schaden vorliegt, ist vorausgesetzt. §§ 11 bis 18 (Pflichten des
  Fachverbands, Hinweispflichten, Forderungsübergang, Finanzierung und Erstattung, Schlussbestimmungen).
* § 4 Abs 2 Satz 1 (Leistungen so zu erbringen, als ob ein Anspruch und eine Versicherung bestünden): Regel für die Zahlung. Satz 2
  wirkt auf die Fallauswahl und ist nur für die bestrittene und die strittige Deckung gerechnet, nicht für den Einwand, ein
  Haftpflichtiger habe zu leisten. Dass der Schadenersatzanspruch des Verkehrsopfers berechtigt ist, ist vorausgesetzt.
* § 5 und § 8a (Insolvenz des Versicherers, Entschädigungsstellen anderer EWR-Staaten), § 6 (nicht versicherungspflichtige Fahrzeuge),
  § 8 Abs 1 (Umfang der Entschädigungsstelle), Abs 2 im Einzelnen und Abs 5 (gerichtliche Geltendmachung), § 8a: hier nicht.
* Die Frist von drei Monaten nach § 5 Abs 6 und das Verfahren nach § 5 Abs 6 bis 9.
* § 4 Abs 6 (Sachschäden) und § 7 (Gurten- und Helmpflicht): siehe `Sachschaden`.
* Welche Handlung eine Pflicht nach § 10 Abs 1 verletzt (nur die Folge nach Abs 2 ist abgebildet).
* § 19 Abs 1 und 2: Das Gesetz gilt für Schadensfälle nach dem 30. 6. 2007; für ältere gilt das Bundesgesetz über den erweiterten
  Schutz der Verkehrsopfer, BGBl. Nr. 322/1977, weiter. Das Modell fragt nicht nach dem Unfalltag.
* Die Anwendung der Ziffer 5 und der Fassung 2023 auf ältere Anträge (§ 19 Abs 6): Das Modell rechnet mit der geltenden Fassung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 Abs 1 bis 5, 6 Abs 2, 8 Abs 3 und 4, 9, 10 VOEG | `bestritten_genuegt`, `abs3_risiko_inland`, `abs4_unbekannt`, `kein_fall_nach_abs1_ohne_ziffer`, `vorsatz_verliert`

namespace AustrianLawLean.VOEG.Anspruch

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ob das Fahrzeug nach den kraftfahrrechtlichen Bestimmungen versicherungspflichtig ist; `unbekannt`: es kann nicht
ermittelt werden (§ 4 Abs 4). -/
inductive Pflicht where
  | ja
  | nein
  | unbekannt
  deriving DecidableEq, Repr

/-- Tatsachen und Wertungen des § 4 Abs 1, 3 und 4 VOEG. Alle Felder sind Pflichtangaben ohne Voreinstellung. -/
structure Unfall where
  /-- Schaden im Inland (Eingangssatz des Abs 1). -/
  imInland : Bool
  /-- Der Schaden wurde durch ein Fahrzeug verursacht (Eingangssatz des Abs 1). -/
  durchFahrzeug : Bool
  /-- Versicherungspflicht des Fahrzeugs (Eingangssatz des Abs 1, Abs 4). -/
  pflicht : Pflicht
  /-- Abs 3: Das Risiko gilt als im Inland belegen. -/
  risikoImInland : Bool
  /-- § 4 Abs 1 Z 1: trotz bestehender Versicherungspflicht kein Versicherungsvertrag. -/
  keinVertrag : Bool
  /-- § 4 Abs 1 Z 2: eine zivilrechtlich haftpflichtige Person konnte nicht ermittelt werden. -/
  nichtErmittelt : Bool
  /-- § 4 Abs 1 Z 3: ohne Willen des Halters benützt. -/
  ohneWillenBenuetzt : Bool
  /-- § 4 Abs 1 Z 3: Der Halter ist nach § 6 EKHG von der Haftung befreit (Wertung). -/
  halterBefreit : Wertung
  /-- § 4 Abs 1 Z 4: Der Haftpflichtversicherer ist aus diesem Grund nicht zur Deckung verpflichtet. -/
  keineDeckungspflicht : Bool
  /-- § 4 Abs 2 Satz 2, RS0122848: Der Haftpflichtversicherer lehnt die Deckung mit der Begründung ab, der Eintritt sei
  vorsätzlich herbeigeführt worden. -/
  deckungBestritten : Bool
  /-- § 4 Abs 2 Satz 2, RS0122849: Aus anderem Grund ist strittig, ob ein Haftpflichtversicherer einzutreten hat. -/
  deckungStrittig : Bool
  /-- § 4 Abs 1 Z 4: Der Eintritt wurde vorsätzlich herbeigeführt (Wertung). -/
  vorsaetzlich : Wertung
  /-- § 4 Abs 1 Z 4: Der Eintritt wurde rechtswidrig herbeigeführt (Wertung). -/
  rechtswidrig : Wertung
  /-- § 4 Abs 1 Z 5: Versicherungsvertrag ruhend gestellt nach Hinterlegung nach § 52 KFG 1967. -/
  ruhend : Bool

/-- ‚versicherungspflichtiges Fahrzeug‘ (Eingangssatz des Abs 1) als Wertung: Ist die Pflicht nicht ermittelbar, bleibt sie offen. -/
def pflichtW (u : Unfall) : Wertung :=
  match u.pflicht with
  | .ja => .ja
  | .nein => .nein
  | .unbekannt => .offen

/-- § 4 Abs 1 Z 1 als Wertung: ‚trotz bestehender Versicherungspflicht‘ kein Vertrag. Ist die Pflicht nicht ermittelbar, bleibt
die Ziffer offen; ohne Pflicht trifft sie nicht zu. -/
def z1W (u : Unfall) : Wertung :=
  und (ofBool u.keinVertrag) (pflichtW u)

/-- § 4 Abs 1 Z 3 als Wertung. -/
def z3W (u : Unfall) : Wertung :=
  und (ofBool u.ohneWillenBenuetzt) u.halterBefreit

/-- § 4 Abs 1 Z 4 mit Abs 2 Satz 2 als Wertung: Entweder besteht wegen vorsätzlicher und rechtswidriger Herbeiführung keine
Deckungspflicht, oder der Versicherer lehnt die Deckung mit dieser Begründung ab (2 Ob 185/12p). -/
def z4W (u : Unfall) : Wertung :=
  oder (ofBool u.deckungBestritten) (und (ofBool u.keineDeckungspflicht) (und u.vorsaetzlich u.rechtswidrig))

/-- Sonst strittige Deckung: `offen`, wenn strittig ist, ob ein Haftpflichtversicherer einzutreten hat (RS0122849). -/
def strittigW (u : Unfall) : Wertung :=
  und (ofBool u.deckungStrittig) offen

/-- § 4 Abs 1, 3 und 4 VOEG: Trifft einer dieser Wege zu? Der Regelfall (Inland, Fahrzeug, Versicherungspflicht und eine der
Z 1, 3, 4, 5, oder `offen` bei sonst strittiger Deckung), Z 2 (auch bei unbekannter Versicherungspflicht, Abs 4) und das Risiko-Inland für Z 1 im Ausland (Abs 3). -/
def fallNachAbs1W (u : Unfall) : Wertung :=
  oder (und (und (ofBool (u.imInland && u.durchFahrzeug)) (pflichtW u))
      (oder (ofBool (u.keinVertrag || u.ruhend)) (oder (z3W u) (oder (z4W u) (strittigW u)))))
    (oder (ofBool (u.imInland && u.durchFahrzeug && u.nichtErmittelt && (u.pflicht != .nein)))
      (und (ofBool (!u.imInland && u.durchFahrzeug && u.risikoImInland)) (z1W u)))

/-- § 4 Abs 5 VOEG als Wertung: `ja`, wenn die Person mit Willen mitfuhr und wusste, dass Z 1 oder Z 3 zutrafen. `wusste` ist die
Wertung über das Wissen. -/
def mitfahrerAusschlussW (u : Unfall) (mitWillen : Bool) (wusste : Wertung) : Wertung :=
  und (ofBool mitWillen) (und wusste (oder (z1W u) (z3W u)))

/-- **Satz (Abs 3, Risiko-Inland):** Z 1 mit Risiko-Inland trifft zu, auch wenn der Schaden im Ausland entstand. -/
theorem abs3_risiko_inland (u : Unfall) (h0 : u.imInland = false) (hf : u.durchFahrzeug = true)
    (h1 : u.risikoImInland = true) (h2 : u.keinVertrag = true) (hp : u.pflicht = .ja) : fallNachAbs1W u = ja := by
  unfold fallNachAbs1W z1W z3W z4W strittigW pflichtW
  rw [h0, hf, h1, h2, hp]
  cases u.deckungBestritten <;> cases u.deckungStrittig <;> cases u.ohneWillenBenuetzt <;> cases u.halterBefreit <;> cases u.keineDeckungspflicht <;> cases u.vorsaetzlich <;>
    cases u.rechtswidrig <;> cases u.ruhend <;> cases u.nichtErmittelt <;> rfl

/-- **Satz (Abs 4, unbekannte Versicherungspflicht):** Z 2 im Inland trifft zu, auch wenn nicht ermittelt werden kann, ob das
Fahrzeug versicherungspflichtig war. -/
theorem abs4_unbekannt (u : Unfall) (h1 : u.imInland = true) (hf : u.durchFahrzeug = true)
    (h2 : u.nichtErmittelt = true) (h3 : u.pflicht = .unbekannt) : fallNachAbs1W u = ja := by
  unfold fallNachAbs1W z1W z3W z4W strittigW pflichtW
  rw [h1, hf, h2, h3]
  cases u.deckungBestritten <;> cases u.deckungStrittig <;> cases u.keinVertrag <;> cases u.ruhend <;> cases u.ohneWillenBenuetzt <;> cases u.halterBefreit <;> cases u.keineDeckungspflicht <;> cases u.vorsaetzlich <;>
    cases u.rechtswidrig <;> rfl

/-- **Satz (ohne Ziffer kein Fall nach diesen Absätzen):** Trifft keine Ziffer zu, ist kein Weg des § 4 Abs 1, 3, 4 gegeben.
Über §§ 5, 6, 8, 8a und 9 sagt das nichts. -/
theorem kein_fall_nach_abs1_ohne_ziffer (u : Unfall) (h1 : u.keinVertrag = false) (h2 : u.nichtErmittelt = false)
    (h3 : u.ohneWillenBenuetzt = false) (h4 : u.keineDeckungspflicht = false) (h5 : u.ruhend = false)
    (h6 : u.deckungBestritten = false) (h7 : u.deckungStrittig = false) : fallNachAbs1W u = nein := by
  unfold fallNachAbs1W z1W z3W z4W strittigW pflichtW
  rw [h1, h2, h3, h4, h5, h6, h7]
  cases u.halterBefreit <;> cases u.vorsaetzlich <;> cases u.rechtswidrig <;> cases u.imInland <;>
    cases u.durchFahrzeug <;> cases u.risikoImInland <;> cases u.pflicht <;> rfl

/-- **Satz (bestrittene Deckung genügt für Z 4, § 4 Abs 2 Satz 2):** Im Inland mit versicherungspflichtigem Fahrzeug ist der Fall
gegeben, wenn der Versicherer mit der Begründung Vorsatz ablehnt, auch wenn er in Wahrheit decken müsste
(`keineDeckungspflicht = false`). -/
theorem bestritten_genuegt (u : Unfall) (h1 : u.imInland = true) (hf : u.durchFahrzeug = true) (hp : u.pflicht = .ja)
    (hb : u.deckungBestritten = true) : fallNachAbs1W u = ja := by
  unfold fallNachAbs1W z1W z3W z4W strittigW pflichtW
  rw [h1, hf, hp, hb]
  cases u.keinVertrag <;> cases u.ruhend <;> cases u.ohneWillenBenuetzt <;> cases u.halterBefreit <;> cases u.keineDeckungspflicht <;>
    cases u.vorsaetzlich <;> cases u.rechtswidrig <;> cases u.deckungStrittig <;> cases u.nichtErmittelt <;>
    cases u.risikoImInland <;> rfl

/-- **Satz (Mitfahrer nur bei Z 1 oder Z 3, ausgewiesen):** Liegen weder Z 1 noch Z 3 vor, schließt Abs 5 nicht aus. -/
theorem mitfahrer_nur_z1_z3 (u : Unfall) (mitWillen : Bool) (w : Wertung)
    (h1 : u.keinVertrag = false) (h3 : u.ohneWillenBenuetzt = false) :
    mitfahrerAusschlussW u mitWillen w = nein := by
  cases mitWillen <;> cases w <;> simp [mitfahrerAusschlussW, z1W, z3W, und, oder, ofBool, h1, h3]

/-- **Satz (kein Wissen, ausgewiesen):** Steht fest, dass die Person nicht wusste, ist sie nach Abs 5 nicht ausgeschlossen. -/
theorem mitfahrer_wissen_fehlt (u : Unfall) (mitWillen : Bool) :
    mitfahrerAusschlussW u mitWillen nein = nein := by
  cases mitWillen <;> simp [mitfahrerAusschlussW, und, ofBool]

/-- **Satz (nicht mit Willen befördert, ausgewiesen):** Dann schließt Abs 5 nicht aus, auch bei offenem Wissen. -/
theorem mitfahrer_ohne_willen (u : Unfall) (w : Wertung) : mitfahrerAusschlussW u false w = nein := by
  simp [mitfahrerAusschlussW, und, ofBool]

/-- Beispiel: ein Unfall im Inland mit einem Fahrzeug ohne Versicherungsvertrag (Z 1). -/
def beispielOhneVertrag : Unfall :=
  { imInland := true, durchFahrzeug := true, pflicht := .ja, risikoImInland := false, keinVertrag := true,
    nichtErmittelt := false, ohneWillenBenuetzt := false, halterBefreit := nein, keineDeckungspflicht := false,
    deckungBestritten := false, deckungStrittig := false, vorsaetzlich := nein, rechtswidrig := nein, ruhend := false }

/-- **Beispiel (Fall):** Ein Unfall ohne Versicherungsvertrag im Inland. -/
example : fallNachAbs1W beispielOhneVertrag = ja := by
  decide

/-- **Beispiel (Ausland):** Ohne Risiko-Inland trifft § 4 Abs 1, 3, 4 nicht zu; § 8 (Auslandsunfälle) ist damit nicht geprüft. -/
example : fallNachAbs1W { beispielOhneVertrag with imInland := false } = nein := by
  decide

/-- **Beispiel (Abs 3, angewandt):** Im Ausland, das Risiko gilt als im Inland belegen. -/
example : fallNachAbs1W { beispielOhneVertrag with imInland := false, risikoImInland := true } = ja :=
  abs3_risiko_inland _ rfl rfl rfl rfl rfl

/-- **Beispiel (Abs 4, angewandt):** Haftpflichtiger nicht ermittelt, Versicherungspflicht unbekannt. -/
example : fallNachAbs1W { beispielOhneVertrag with keinVertrag := false, nichtErmittelt := true, pflicht := .unbekannt } = ja :=
  abs4_unbekannt _ rfl rfl rfl rfl

/-- **Beispiel (Z 3, Haftungsbefreiung offen):** Ohne Willen benützt, § 6 EKHG nicht geklärt. -/
example : fallNachAbs1W { beispielOhneVertrag with keinVertrag := false, ohneWillenBenuetzt := true, halterBefreit := offen } =
    offen := by
  decide

/-- **Beispiel (Z 4):** Vorsätzlich und rechtswidrig; fehlt die Rechtswidrigkeit, trifft Z 4 nicht zu. -/
example : fallNachAbs1W { beispielOhneVertrag with keinVertrag := false, keineDeckungspflicht := true, vorsaetzlich := ja, rechtswidrig := ja } = ja ∧
    fallNachAbs1W { beispielOhneVertrag with keinVertrag := false, keineDeckungspflicht := true, vorsaetzlich := ja, rechtswidrig := nein } = nein := by
  decide

/-- **Beispiel (Abs 3 ohne Versicherungspflicht):** Ohne Pflicht trifft Z 1 nicht zu, auch beim Mitfahrer; ist die Pflicht
unbekannt, bleibt es offen. -/
example : fallNachAbs1W { beispielOhneVertrag with imInland := false, risikoImInland := true, pflicht := .nein } = nein ∧
    mitfahrerAusschlussW { beispielOhneVertrag with pflicht := .nein } true ja = nein ∧
    mitfahrerAusschlussW { beispielOhneVertrag with pflicht := .unbekannt } true ja = offen := by
  decide

/-- **Beispiel (Versicherungspflicht unbekannt, Z 1 und Z 4 im Inland):** Ohne Feststellung der Pflicht ist der Regelfall offen,
nicht ausgeschlossen. -/
example : fallNachAbs1W { beispielOhneVertrag with pflicht := .unbekannt } = offen ∧
    fallNachAbs1W { beispielOhneVertrag with pflicht := .unbekannt, keinVertrag := false, keineDeckungspflicht := true, vorsaetzlich := ja, rechtswidrig := ja } = offen := by
  decide

/-- **Beispiel (keine Versicherungspflicht):** Dann gilt der Regelfall nicht. -/
example : fallNachAbs1W { beispielOhneVertrag with pflicht := .nein } = nein := by
  decide

/-- **Beispiel (nicht durch ein Fahrzeug):** Dann gilt keiner der Wege. -/
example : fallNachAbs1W { beispielOhneVertrag with durchFahrzeug := false } = nein := by
  decide

/-- **Beispiel (Mitfahrer ausgeschlossen):** Mit Willen mitgefahren, Wissen steht fest, Z 1 zutreffend. -/
example : mitfahrerAusschlussW beispielOhneVertrag true ja = ja := by
  decide

/-- **Beispiel (Mitfahrer, Z 2 allein):** Das Wissen um Z 2 schließt nicht aus. -/
example : mitfahrerAusschlussW { beispielOhneVertrag with keinVertrag := false, nichtErmittelt := true } true ja = nein := by
  decide

/-- **Fall (2 Ob 185/12p):** Ein mitversicherter Lenker fährt einen Fußgänger an, der Versicherer lehnt wegen Vorsatzes ab, muss
dem Geschädigten über den Halter aber decken (`keineDeckungspflicht = false`). Die Haftung des Fachverbands ist dennoch gegeben; das
Erstgericht hatte es anders gesehen. -/
example : fallNachAbs1W
    { beispielOhneVertrag with keinVertrag := false, deckungBestritten := true, vorsaetzlich := offen, rechtswidrig := offen } = ja :=
  bestritten_genuegt _ rfl rfl rfl rfl

/-- **Beispiel (sonst strittige Deckung):** Ob Deckung bestand, ist strittig: offen. Ohne Versicherungspflicht oder im Ausland nein. -/
example : fallNachAbs1W { beispielOhneVertrag with keinVertrag := false, deckungStrittig := true } = offen ∧
    fallNachAbs1W { beispielOhneVertrag with keinVertrag := false, deckungStrittig := true, pflicht := .nein } = nein ∧
    fallNachAbs1W { beispielOhneVertrag with keinVertrag := false, deckungStrittig := true, imInland := false } = nein := by
  decide

/-! ## Die allgemeinen Sätze an einem Unfall -/

example : fallNachAbs1W { beispielOhneVertrag with keinVertrag := false } = nein :=
  kein_fall_nach_abs1_ohne_ziffer _ rfl rfl rfl rfl rfl rfl rfl
example : mitfahrerAusschlussW { beispielOhneVertrag with keinVertrag := false } true offen = nein :=
  mitfahrer_nur_z1_z3 _ _ _ rfl rfl
example : mitfahrerAusschlussW beispielOhneVertrag true nein = nein := mitfahrer_wissen_fehlt _ _
example : mitfahrerAusschlussW beispielOhneVertrag false offen = nein := mitfahrer_ohne_willen _ _

/-! ## Pflichtverletzung (§ 10 Abs 2) -/

/-- § 10 Abs 2: Bleibt der Anspruch nach Verletzung einer Pflicht nach Abs 1? Vorsätzlich: nein. Grob fahrlässig: nur, soweit der Umfang des
    Schadens auch bei Erfüllung nicht geringer gewesen wäre (`schadenNichtGeringer`, Wertung). Sonst bleibt er. -/
def anspruchNachVerletzung (vorsaetzlich grobFahrlaessig : Bool) (schadenNichtGeringer : Wertung) : Wertung :=
  if vorsaetzlich then nein else if grobFahrlaessig then schadenNichtGeringer else ja

/-- **Satz:** Die vorsätzliche Verletzung verliert den Anspruch, gleich wie der Schaden ausgefallen wäre. -/
theorem vorsatz_verliert (g : Bool) (w : Wertung) : anspruchNachVerletzung true g w = nein := rfl

/-- Beispiel zu § 10 Abs 2. -/
example : anspruchNachVerletzung false false offen = ja ∧ anspruchNachVerletzung false true offen = offen ∧
    anspruchNachVerletzung true false ja = nein := by decide

/-! ## Andere Fahrzeuge, Auslandsunfälle (§§ 6, 8, 9) -/

/-- § 6 Abs 2 VOEG: Fahrzeug im Sinn des § 6 (für Fahrzeuge, die nicht versicherungspflichtig sind). Ausschließlich
    maschinell an Land angetrieben, nicht auf Schienen, mehr als 25 km/h oder mehr als 25 kg und mehr als 14 km/h.
    Rollstühle für Menschen mit Behinderung zählen nicht; Fahrzeuge nach § 1 Abs 2a KFG (leichte E-Fahrräder) zählen.
    Anhänger sind nicht abgebildet.
    * @key p6/abs2/z1/satz1 -/
def fahrzeugNachParagraph6 (maschinellAnLand aufSchienen rollstuhl ebikeNachKfg : Bool) (hoechstKmh nettoKg : Nat) : Bool :=
  !rollstuhl && (ebikeNachKfg || (maschinellAnLand && !aufSchienen && (decide (25 < hoechstKmh) || (decide (25 < nettoKg) && decide (14 < hoechstKmh)))))

/-- § 8 Abs 2 Z 1 VOEG: Antwortfrist des Versicherers in Monaten; § 8 Abs 3: Wochen zur Geltendmachung beim Fachverband,
    beginnend mit dem Ablauf der Antwortfrist oder ab Kenntnis, dass kein Beauftragter bestellt ist.
    * @key p8/abs3 -/
def paragraph8AntwortMonate : Nat := 3

/-- § 8 Abs 3 VOEG: vier Wochen. -/
def paragraph8FristWochen : Nat := 4

/-- § 8 Abs 4 VOEG: Keine Entschädigung, wenn gerichtlich gegen Schädiger oder Versicherer vorgegangen wurde oder der
    Versicherer rechtzeitig antwortet.
    * @key p8/abs4/satz1
    * @key p8/abs4/satz2 -/
def paragraph8Ausgeschlossen (gerichtlicheSchritte versichererAntwortet : Bool) : Bool :=
  gerichtlicheSchritte || versichererAntwortet

/-- § 9 VOEG: Unfall in einem anderen EWR-Staat, Wohnsitz im Inland, Fall des § 4 Abs 1 Z 1 oder 2.
    * @key p9/t1 -/
def paragraph9 (wohnsitzInland unfallImEwrAusland : Bool) (keinVertrag nichtErmittelt : Wertung) : Wertung :=
  und (ofBool (wohnsitzInland && unfallImEwrAusland)) (oder keinVertrag nichtErmittelt)

/-- Beispiele zu §§ 6, 8 und 9: ein E-Scooter mit 25 km/h und 14 kg fällt nicht darunter, ein schwerer mit 26 kg und 25 km/h schon;
    ein Rollstuhl nie; ein leichtes E-Fahrrad immer; wer geklagt hat, bekommt nach § 8 nichts; § 9 nur mit Wohnsitz im Inland. -/
example :
    fahrzeugNachParagraph6 true false false false 25 14 = false ∧ fahrzeugNachParagraph6 true false false false 25 26 = true ∧
    fahrzeugNachParagraph6 true false false false 26 1 = true ∧ fahrzeugNachParagraph6 true false true false 30 40 = false ∧
    fahrzeugNachParagraph6 false false false true 25 20 = true ∧ paragraph8Ausgeschlossen true false = true ∧
    paragraph9 true true .ja .nein = .ja ∧ paragraph9 false true .ja .ja = .nein := by
  decide

/-- Die Grenzen des § 6 Abs 2: 25 km/h und 25 kg zählen noch nicht mit, 14 km/h auch nicht; Schienenfahrzeuge und nicht maschinell angetriebene Fahrzeuge scheiden aus. -/
example :
    fahrzeugNachParagraph6 true false false false 25 1 = false ∧ fahrzeugNachParagraph6 true false false false 15 26 = true ∧
    fahrzeugNachParagraph6 true false false false 14 26 = false ∧ fahrzeugNachParagraph6 true false false false 15 25 = false ∧
    fahrzeugNachParagraph6 true true false false 30 40 = false ∧ fahrzeugNachParagraph6 false false false false 30 40 = false := by
  decide

/-- § 8 Abs 3 und 4: drei Monate Antwortfrist, vier Wochen danach; ausgeschlossen ist, wer geklagt hat oder rechtzeitig eine Antwort bekam. -/
example :
    paragraph8AntwortMonate = 3 ∧ paragraph8FristWochen = 4 ∧ paragraph8Ausgeschlossen false false = false ∧
    paragraph8Ausgeschlossen false true = true := by
  decide

end AustrianLawLean.VOEG.Anspruch
