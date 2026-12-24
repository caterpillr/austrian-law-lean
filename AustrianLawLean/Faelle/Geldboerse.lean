import AustrianLawLean.ABGB.Fund
import AustrianLawLean.ABGB.Verjaehrung

/-!
# Fall 4.13: Die Geldbörse in der Straßenbahn und die alte Rechnung

## Sachverhalt

Nora fährt am Montag, 5. Oktober 2026, mit der Straßenbahn durch Wien. Beim Aussteigen findet sie auf
einem Sitz eine Geldbörse mit 300 Euro Bargeld und ein paar Karten; dass die Wiedererlangung für den
Besitzer von besonderer Bedeutung wäre, ist nicht erkennbar. Sie gibt die Börse noch am selben Tag im
Fundservice ab. Die Eigentümerin Eva holt sie am 12. Oktober dort ab.

Variante A: Die Börse enthält 3 000 Euro. Variante B: Nora hat sie nicht in der Straßenbahn, sondern auf
dem Gehsteig gefunden. Variante C: Nora behält die 300 Euro enthaltende Börse und zeigt nichts an; Eva
verlangt sie zurück. Variante D: Niemand meldet sich; die Börse enthält nur 80 Euro (Anzeige am
1. März 2026). Variante E: Nora findet einen Fünf-Euro-Schein.

Nora hat selbst eine offene Rechnung. Der Installateur Ingo hat ihre Therme repariert; das Werk war am
20. November 2023 vollendet, die Rechnung über 1 800 Euro hat Nora nie bezahlt. Ingo klagt am
5. Dezember 2026 (ein Samstag; im Modell zählt dieser Tag), und Nora wendet Verjährung ein.

Variante F: Nora hat am 15. September 2026 eine Rate von 300 Euro überwiesen („Rate auf Ihre
Rechnung“). Variante G: Ingo hat schon am 10. November 2026 geklagt und das Verfahren gehörig
fortgesetzt. Variante H: Ingo hat zwar am 10. November 2026 geklagt, lässt das Verfahren dann aber
so lange liegen, dass die Klage nicht als gehörig fortgesetzt gilt (im Modell das Wertungsfeld
`klageGehoerigFortgesetzt`, hier ausdrücklich auf `.nein` gesetzt). Variante I: Nora wendet die Verjährung nicht ein. Variante J: Nora schreibt am
1. Dezember 2026 („ich zahle, sobald ich kann“), nach dem Fristende, und wendet danach Verjährung ein.
Variante K: Im Vertrag stand, die Ansprüche verjährten erst in zehn Jahren.

Wie viel Finderlohn bekommt Nora, wem gehört die Börse, wenn sich keiner meldet, und kann Ingo seine
Rechnung noch durchsetzen?

## Was der Fall zeigt

* **Vergessen oder verloren (§ 388):** Die Börse in der Straßenbahn ist vergessen (fremder, unter der
  Aufsicht des Verkehrsunternehmens stehender Ort, Abs 2); auf dem Gehsteig wäre sie verloren
  (`einordnung_boerse`; Anwendung des OGH RS0012100 auf die Straßenbahn).
* **Finderlohn (§ 393):** Für die vergessene Börse 5 vH von 300 Euro, also 15 Euro; wäre sie verloren
  gewesen (Variante B), 10 vH, also 30 Euro. Bei 3 000 Euro (Variante A) die Hälfte der Hundertersätze für
  das Übermaß: vergessen 125 Euro, verloren 250 Euro (`finderlohn_boerse`; Annahme: kein Ausschlussgrund nach § 394 Z 2 und
  Z 3, beides Wertungen, ausdrücklich `nein`).
* **Nur mit Anzeige (§§ 390, 394 Z 2):** Wer die Börse behält und nichts anzeigt (Variante C), hat bei
  300 Euro (über 10 Euro) die Anzeigepflicht verletzt und keinen Finderlohn
  (`ohne_anzeige_kein_lohn`); weil die Frist des § 395 erst mit der Anzeige beginnt, erwirbt er auch kein
  Eigentum (`ohne_anzeige_kein_eigentum` in `ABGB.Fund`). Der Fünf-Euro-Schein (Variante E) muss nicht
  angezeigt werden (§ 391 Z 2).
* **Eigentum des Finders (§ 395):** Bei 80 Euro läuft nur ein halbes Jahr ab der Anzeige: ab dem
  2. September 2026 ist die Frist abgelaufen: Die Sache gehört Nora, wenn sie in ihrer Gewahrsame ist, und
  erst mit der Ausfolgung an sie, wenn sie bei der Behörde liegt; bei 300 Euro dauert die Frist ein Jahr. Eva hat sich bei der Börse aber rechtzeitig gemeldet (`eigentum_boerse`).
* **Dreijährige Frist (§ 1486 Z 1):** Ingos Forderung verjährt drei Jahre ab Vollendung des Werkes
  (RS0034206), also mit Ablauf des 20. November 2026; am 5. Dezember 2026 ist sie verjährt, wenn
  Nora es einwendet (`ingo_verjaehrt`). Die Frist rechnet nach § 902 Abs 2 mit demselben Tag des
  Monats.
* **Anerkenntnis (§ 1497; Varianten F und J):** Die Ratenzahlung vom 15. September 2026 ist als
  schlüssiges Anerkenntnis anzusehen (Anwendung von RS0034477, RS0034516); die Frist beginnt neu und
  endet am 15. September 2029, einem Samstag; letzter Tag ist der 17. (`variante_f`). Das Anerkenntnis nach Ablauf (Variante J) belebt nichts;
  nach RS0032401 verzichtet Nora aber mit der Zusage auf die Einrede, daher wird zugesprochen
  (`variante_j`; Zusage als Verzicht ist Anwendung des Rechtssatzes).
* **Klage (§ 1497; Varianten G und H):** Eine vor Fristende erhobene und gehörig fortgesetzte Klage
  unterbricht die Verjährung (G); liegt sie ungewöhnlich lange unbetrieben, ist sie nicht gehörig fortgesetzt
  (RS0034849), und die Verjährung ist eingetreten (H) (`variante_g_h`).
* **Nur auf Einwendung (§ 1501) und keine Verlängerung (§ 1502):** Wendet Nora nicht ein (Variante I),
  wird zugesprochen (`variante_i`); die Zehnjahresklausel (Variante K) ist unwirksam, die gesetzliche
  Frist bleibt drei Jahre (`variante_k`).
* **Anschluss an Vorhandenes:** Die Dreijahresfrist hat dieselbe Länge wie in § 1489 ABGB
  (`ABGB.VerjaehrungSchadenersatz`) und § 6 AHG (`AHG.Haftung`; `ABGB.Verjaehrung.ahg_ohne_hemmung_ist_1489`); die Frist ohne
  Kenntnis ist im AHG zehn, in § 1489 dreißig Jahre.

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: ABGB § 388
(`NOR40032794`), § 389 (`NOR40032795`), § 390 (`NOR40032796`), § 391 (`NOR40032797`), § 392
(`NOR40032798`), § 393 (`NOR40032799`), § 394 (`NOR40032800`), § 395 (`NOR40252007`), § 396
(`NOR40032802`), § 397 (`NOR40032803`), § 398 (`NOR12018126`), § 399 (`NOR40032804`), § 400
(`NOR12018128`); § 1451 (`NOR12019197`), § 1478 (`NOR12019224`), § 1479 (`NOR12019225`), § 1480
(`NOR12019226`), § 1486 (`NOR40108842`), § 1487 (`NOR40173066`), § 1489 (`NOR12019236`), § 1494
(`NOR40217803`), § 1497 (`NOR12019245`), § 1501 (`NOR12019253`), § 1502 (`NOR12019255`), § 902
(`NOR12018626`), § 903 (`NOR12018627`).

## Nicht modelliert

* Ob Nora „unverzüglich“ angezeigt hat, ob die Straßenbahn wirklich ein „unter der Aufsicht eines anderen
  stehender Ort“ ist (Annahme, gestützt nur auf RS0012100 für ein Kaufhaus), ob eine Ratenzahlung
  ein Anerkenntnis ist (Annahme; Sachverhaltsfrage), ob Eva Nora den Aufwand nach § 392 ersetzen muss,
  Fundservice und Fundbehörde (§ 14 Abs 5 SPG), Rundungen des Finderlohns (abgerundet).
* Ob Ingos Forderung unter § 1486 Z 1 fällt (Annahme: Reparatur im gewerblichen Betrieb), Zinsen, Beginn
  bei Teilleistungen, Verzug und Kosten, Zustellung und Einlangen der Klage, die Frage, ob die Klage am
  Samstag oder erst am Montag eingebracht ist (im Modell der 5. Dezember), Verjährung der Rate
  selbst.
* Die Rechtsprechung zur Verjährung bei Vergleichsgesprächen (Ablaufhemmung, siehe `ABGB.VerjaehrungHemmung`) und
  zum Verbraucherschutz (KSchG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.13: §§ 388 bis 395 und §§ 1486, 1497, 1501, 1502 ABGB | `finderlohn_boerse`, `eigentum_boerse`, `ingo_verjaehrt`, `variante_f`, `variante_j`

namespace AustrianLawLean.Faelle.Geldboerse

open ABGB.Fund ABGB.Verjaehrung AVG.Fristen

/-- Lage der Börse in der Straßenbahn: beweglich, ohne Willen der Eigentümerin dort geblieben, an einem
    beaufsichtigten Ort. Auf dem Gehsteig: nicht beaufsichtigt. -/
def lageTram : Lage := ⟨true, true, true⟩

/-- Wie `lageTram`, aber auf dem Gehsteig (Variante B). -/
def lageGehsteig : Lage := ⟨true, true, false⟩

/-- Teil 1: Die Börse in der Straßenbahn ist vergessen (§ 388 Abs 2), auf dem Gehsteig verloren (§ 388
    Abs 1). -/
theorem einordnung_boerse :
    einordnung lageTram = .vergessen ∧ einordnung lageGehsteig = .verloren := by
  decide

/-- Teil 2: Finderlohn. 300 Euro: vergessen 15 Euro, verloren 30 Euro. 3 000 Euro (Variante A): vergessen
    125 Euro, verloren 250 Euro. Nora hat die Anzeigepflicht erfüllt; die Sache wird Eva ausgefolgt. **Annahme** (ausdrücklich
    gesetzt, `Fund.ohneAusschluss`): Nora hat die Anzeigepflichten nicht schuldhaft verletzt (§ 394 Z 2 ABGB), und die
    Börse wäre nicht auch sonst ohne Gefährdung wiedererlangt worden (Z 3); beides sind Wertungen, bei offener Frage wäre der
    Finderlohn `ausschlussOffen`. -/
theorem finderlohn_boerse :
    anzeigepflicht 30000 false false = true ∧
    finderlohn (Fund.ohneAusschluss (einordnung lageTram) 30000) = .betrag 1500 ∧
    finderlohn (Fund.ohneAusschluss (einordnung lageGehsteig) 30000) = .betrag 3000 ∧
    finderlohn (Fund.ohneAusschluss (einordnung lageTram) 300000) = .betrag 12500 ∧
    finderlohn (Fund.ohneAusschluss (einordnung lageGehsteig) 300000) = .betrag 25000 := by
  decide

/-- Variante C und E: Wer 300 Euro findet, muss anzeigen; zeigt er nicht an, verliert er den Finderlohn
    (§ 394 Z 2), auch wenn die Börse an Eva zurückgeht. Einen Fünf-Euro-Schein muss er nicht anzeigen
    (§ 391 Z 2). -/
theorem ohne_anzeige_kein_lohn :
    anzeigepflicht 30000 false false = true ∧
    finderlohn { Fund.ohneAusschluss (einordnung lageTram) 30000 with schuldhaftPflichtverletzung := .ja }
      = .keiner ∧
    anzeigepflicht 500 false false = false := by
  decide

/-- Variante D: Wert 80 Euro, Anzeige am 1. März 2026, niemand meldet sich. Mit Ablauf des 1. September 2026
    ist die Frist von sechs Monaten vorbei; die Sache liegt bei der Behörde, das Eigentum erwirbt Nora mit
    der Ausfolgung. Bei der 300-Euro-Börse (Anzeige 5. Oktober 2026) läuft ein Jahr; Eva hat sich am
    12. Oktober 2026 gemeldet, also kein Erwerb. -/
theorem eigentum_boerse :
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 2) true false = .eigentumErstMitAusfolgung ∧
    eigentum (some ⟨2026, 3, 1⟩) 8000 none (tagNr 2026 9 2) true true = .eigentumMitAusfolgung ∧
    eigentum (some ⟨2026, 10, 5⟩) 30000 (some (tagNr 2026 10 12)) (tagNr 2027 10 6) true false
      = .angesprochen ∧
    eigentum (some ⟨2026, 10, 5⟩) 30000 none (tagNr 2027 10 5) true false = .fristLaeuft ∧
    eigentum (some ⟨2026, 10, 5⟩) 30000 none (tagNr 2027 10 6) true false = .eigentumErstMitAusfolgung := by
  decide

/-- Ingos Forderung: Reparatur im gewerblichen Betrieb (§ 1486 Z 1), Werk vollendet am 20. November
    2023 (Beginn nach RS0034206). -/
def ingo : Sachverhalt := { frist := .geschaeftlicheForderung, beginn := ⟨2023, 11, 20⟩, hindernis := .keines }

/-- Heute im Fall: der 5. Dezember 2026. -/
def heute : Tag := tagNr 2026 12 5

/-- Teil 3: Die Frist läuft mit Ablauf des 20. November 2026 ab; am 5. Dezember 2026 ist die Forderung
    verjährt. Wendet Nora es ein, wird die Klage abgewiesen. Am 20. November 2026 wäre sie noch
    rechtzeitig gewesen (§ 903 Satz 2). -/
theorem ingo_verjaehrt :
    ende ingo = tagNr 2026 11 20 ∧ stand ingo (tagNr 2026 11 20) = .laeuft ∧
    stand ingo heute = .verjaehrt ∧ ausgang ingo heute true false = .verjaehrtUndEingewendet := by
  decide

/-- Variante F: Die Rate am 15. September 2026 ist ein Anerkenntnis vor Fristende; die Frist läuft neu
    bis zum 15. September 2029 (einem Samstag; letzter Tag ist Montag, der 17.), die Forderung ist am 5. Dezember 2026 nicht verjährt. -/
theorem variante_f :
    let v := { ingo with anerkenntnisse := [⟨2026, 9, 15⟩] }
    ende v = tagNr 2029 9 15 ∧ letzterTag v = some (.am (tagNr 2029 9 17)) ∧ stand v heute = .laeuft ∧
    ausgang v heute true false = .nichtVerjaehrt := by
  decide

/-- Varianten G und H: Die Klage vom 10. November 2026, gehörig fortgesetzt (Annahme:
    `klageGehoerigFortgesetzt := .ja`), unterbricht die Verjährung; bleibt die gehörige Fortsetzung
    offen, meldet das Modell `klageFortsetzungOffen`; nicht gehörig fortgesetzt (`.nein`), unterbricht
    sie nicht; auch eine rechtskräftig für unstatthaft erklärte Klage nicht. -/
theorem variante_g_h :
    stand { ingo with klage := some (tagNr 2026 11 10), klageGehoerigFortgesetzt := .ja } heute
      = .durchKlageUnterbrochen ∧
    stand { ingo with klage := some (tagNr 2026 11 10) } heute = .klageFortsetzungOffen ∧
    stand { ingo with klage := some (tagNr 2026 11 10), klageGehoerigFortgesetzt := .nein } heute
      = .verjaehrt ∧
    stand { ingo with klage := some (tagNr 2026 11 10), klageUnstatthaft := true } heute
      = .verjaehrt := by
  decide

/-- Variante I: Ohne Einwendung wird trotz Verjährung zugesprochen (§ 1501). -/
theorem variante_i :
    ausgang ingo heute false false = .verjaehrtNichtEingewendet := by
  decide

/-- Variante J: Ein Anerkenntnis am 1. Dezember 2026 (nach dem Fristende) ändert das Ende nicht; die
    Zusage verzichtet aber auf die Einrede (RS0032401), die spätere Einwendung greift nicht. -/
theorem variante_j :
    let v := { ingo with anerkenntnisse := [⟨2026, 12, 1⟩] }
    ende v = tagNr 2026 11 20 ∧ stand v heute = .verjaehrt ∧
    ausgang v heute true true = .verjaehrtNichtEingewendet := by
  decide

/-- Variante K: Eine Vereinbarung von zehn Jahren statt drei ist nach § 1502 unwirksam; die Frist bleibt
    `ingo.frist.jahre`. Zwei Jahre wären vom Verbot nicht erfasst. -/
theorem variante_k :
    vereinbarung ingo.frist.jahre 10 false = .unwirksam ∧ ingo.frist.jahre = 3 ∧
    vereinbarung ingo.frist.jahre 2 false = .nichtErfasst := by
  decide

end AustrianLawLean.Faelle.Geldboerse
