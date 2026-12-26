import AustrianLawLean.UVG.Voraussetzungen
import AustrianLawLean.UVG.Hoehe
import AustrianLawLean.EO.Unterhaltsexekution

/-!
# Fall 1.8: Der Vater zahlt nicht, der Unterhaltsvorschuss springt ein

## Sachverhalt

Nora lebt in Linz mit ihrer Tochter Mia (geboren im August 2021, österreichische Staatsbürgerin, also im
Dezember 2026 fünf Jahre und vier Monate alt). Mias Vater Paul wurde im Mai 2025 vom Pflegschaftsgericht zu
400 Euro Unterhalt im Monat verpflichtet (vollstreckbarer Beschluss). Seit Oktober 2026 zahlt er nichts
mehr. Im Dezember 2026 beantragt Nora für Mia den Unterhaltsvorschuss und führt (nach § 294a EO) Exekution
auf Pauls Gehalt. Paul verdient 1 500 Euro netto im Monat (mit 13. und 14. Gehalt, gerechnet wie in
`Faelle/Lohnpfaendung`) und hat zwei Kinder, für die er Unterhalt schuldet: Mia und den kleinen Ben, der
bei Paul und seiner Partnerin lebt. Nora fragt auch: Was ist, wenn der Titel 900 Euro lautete? Was, wenn Paul für acht Monate ins Gefängnis muss?
Kann ihre Nachbarin Fatima, deren asylberechtigte Tochter Lena (7) auch keinen Unterhalt bekommt, den
Vorschuss beantragen, und was ist mit Ben?

## Was der Fall zeigt

* **Titelvorschuss (`mia_titelvorschuss`):** Mia ist minderjährig, lebt im Inland, ist österreichische
  Staatsbürgerin und lebt nicht mit Paul im Haushalt (§ 2 UVG). Der Titel besteht, Paul zahlt nicht zur
  Gänze, Nora hat einen Exekutionsantrag eingebracht (§ 3 UVG): Der Vorschuss beträgt 400 Euro, der Titel,
  weil er unter dem Höchstbetrag 2026 von 855,16 Euro liegt (§§ 5, 6 Abs 1 UVG).
* **Titel über dem Höchstbetrag (`titel_900`):** Bei 900 Euro Titel sind es nur 855,16 Euro; ist der Titel
  gesetzlich zu hoch (nur 300 Euro geschuldet), nur 300 Euro (§ 7 Abs 1 Z 1 UVG).
* **Exekution und Rückzahlung (`pauls_exekution`, `pauls_verteilung`):** Bei 1 500 Euro netto ist nach
  `EO.Unterhaltsexekution` für Mia ein Betrag von 375 Euro pfändbar, mehr als bei einem gewöhnlichen
  Gläubiger (null). Das Kind muss den Vorschuss nur zurückzahlen, soweit Paul zahlt (§ 26 Abs 1 UVG):
  Die 375 Euro gehen nach § 27 Abs 1 UVG an den Bund. Mia hat weiter ihre 400 Euro im Monat; ein späterer
  Mehrbetrag von 900 Euro geht zuerst mit 400 Euro an den Bund, dann an Rückstände.
* **Haft (`pauls_haft`):** Sitzt Paul acht Monate im Inland in Haft und kann deshalb nicht zahlen, kommt
  neben dem Titelvorschuss der Haftvorschuss nach § 4 Z 3 UVG in Betracht (Wahl des Kindes für die ersten
  sechs Monate nach der Rechtsprechung, RS0076036): mit fünf Jahren und vier Monaten 35 Prozent des
  Höchstbetrags, 300 Euro. Ab dem Monat der Vollendung des sechsten Lebensjahrs (August 2027) sind es
  428 Euro. Den Haftvorschuss muss Paul selbst an den Bund zurückzahlen, soweit die Billigkeit es gebietet
  (§ 29 UVG), den Titelvorschuss Mia nur, soweit er hereingebracht wird.
* **Wer anspruchsberechtigt ist (`fatima_lena_und_ben`):** Lena ist asylberechtigt und deshalb den
  österreichischen Staatsbürgern gleichgestellt (RS0135356): Sie kann den Vorschuss bekommen. Ben lebt mit
  Paul im gemeinsamen Haushalt: kein Anspruch (§ 2 Abs 2 Z 1 UVG).
* **Dauer (`mias_dauer`):** Gewährt wird für längstens fünf Jahre (§ 8 UVG), danach auf Antrag
  Weitergewährung (§ 18 UVG), bis Mia volljährig wird.

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: UVG § 2
(`NOR40047133`), § 3 (`NOR40108897`), § 4 (`NOR40108912`), § 5 (`NOR40047135`), § 6 (`NOR40108913`), § 7
(`NOR40108914`), § 8 (`NOR40108915`), § 18 (`NOR40108921`), § 20 (`NOR40047142`), § 26 (`NOR40108926`),
§ 27 (`NOR40108927`), § 29 (`NOR40013434`); ASVG § 293 (`NOR40270820`); Pfändung wegen Unterhalts nach
`EO.Unterhaltsexekution` und `EO.Existenzminimum` (§§ 291a, 291b EO).

## Nicht modelliert

* Verfahren: Antrag beim Pflegschaftsgericht, Bewilligungsbeschluss, Auszahlung durch den Präsidenten des
  Oberlandesgerichts, Vertretung durch den Kinder- und Jugendhilfeträger (§§ 9 bis 17 UVG).
* Die Prüfung, ob Noras Exekutionsantrag „tauglich“ ist (RS0126246); angenommen: ja.
* Die Pauschalgebühr, die Paul nach § 24 UVG zahlen muss (400 Euro im Monat der Gewährung).
* Wie Pauls Gehalt tatsächlich abgerechnet wird (Sonderzahlungen, Abzüge): hier ein Nettobezug von 1 500
  Euro, wie in `EO.Existenzminimum` mit Sonderzahlungen gerechnet. Eigene Einkünfte der Kinder.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.8: UVG §§ 2 bis 8, 18, 26 bis 29, Pfändung wegen Unterhalts (EO § 291b) | `mia_titelvorschuss`, `pauls_verteilung`, `pauls_haft`

namespace AustrianLawLean.Faelle.Unterhaltsvorschuss

open UVG.Voraussetzungen UVG.Hoehe EO.Existenzminimum EO.Unterhaltsexekution

/-- Mia: minderjährig, Inland, österreichisch, nicht beim Vater. -/
def mia : Kind := { minderjaehrig := true, aufenthaltInland := true, staat := .oesterreichisch }

/-- Mias Alter im Dezember 2026 in Kalendermonaten seit dem Geburtsmonat August 2021: 64. -/
def miaMonate : Nat := 64

/-- Die Lage im Dezember 2026: Titel von Mai 2025 (19 Monate alt), Paul zahlt nicht, Exekutionsantrag
    eingebracht. -/
def lage : Lage := { titelAlterMonate := some 19, schuldnerZahltNichtGanz := true, exekutionBeantragt := true }

/-- Die Eingaben für die Höhe bei 400 Euro Titel (Höchstbetrag 2026). -/
def bem400 : Bemessung :=
  { hoechst := hoechstbetrag2026, alterMonate := miaMonate, beantragt := 40000, titelbetrag := 40000,
    gesetzlich := 40000, begehrt := none }

/-- Teil 1: Mia hat Anspruch, der Grund ist § 3, der Vorschuss beträgt 400 Euro. -/
theorem mia_titelvorschuss :
    anspruchsberechtigt mia = true ∧ pruefe mia lage = .gewaehrbar [.titel] ∧
    vorschuss .titel bem400 = some 40000 ∧ rueckzahler .titel = .kindSoweitHereingebracht := by
  decide

/-- Teil 2: Titel von 900 Euro: 855,16 Euro; ist der Titel zu hoch (300 Euro gesetzlich geschuldet),
    300 Euro. -/
theorem titel_900 :
    vorschuss .titel { bem400 with beantragt := 90000, titelbetrag := 90000, gesetzlich := 90000 } = some 85516 ∧
    vorschuss .titel { bem400 with gesetzlich := 30000 } = some 30000 := by
  decide

/-- Teil 3: Pauls Exekution (1 500 Euro netto, zwei Unterhaltsberechtigte, Mia führt Exekution): 375 Euro
    pfändbar für Mia, für einen gewöhnlichen Gläubiger nichts. Die 375 Euro gehen zuerst an den Bund
    (der laufende Unterhalt ohne Vorschuss ist null, die Vorschüsse 400 Euro). -/
theorem pauls_exekution :
    pfaendbar291b .monat richtsatz2026 true 2 1 150000 = 37500 ∧
    pfaendbar .monat richtsatz2026 true 2 150000 = 0 ∧
    pfaendbar291b .monat richtsatz2026 true 2 1 150000 < 40000 := by
  decide

/-- Teil 3b: Hereingebracht werden 375 Euro: alles an den Bund. Käme später ein Betrag von 900 Euro
    herein: 400 Euro an den Bund, 500 Euro an den Rückstand (zwei Monate vor dem Antrag, 800 Euro). -/
theorem pauls_verteilung :
    verteile27 37500 0 40000 80000 = { laufend := 0, bund := 37500, rueckstand := 0 } ∧
    verteile27 90000 0 40000 80000 = { laufend := 0, bund := 40000, rueckstand := 50000 } ∧
    kindZahltZurueck 37500 40000 = 37500 := by
  decide

/-- Teil 4: Paul in Haft (acht Monate, kann nicht zahlen): Titel- und Haftvorschuss kommen in Betracht.
    Haftvorschuss mit 5 Jahren 4 Monaten: 300 Euro; ab dem Monat 72 (August 2027): 428 Euro. Paul zahlt
    den Haftvorschuss nach Billigkeit selbst zurück. -/
theorem pauls_haft :
    pruefe mia { lage with haftMonate := 8, haftHindertZahlung := true } = .gewaehrbar [.titel, .haft] ∧
    vorschuss .haft bem400 = some 30000 ∧
    vorschuss .haft { bem400 with alterMonate := 72 } = some 42800 ∧
    rueckzahler .haft = .schuldnerNachBilligkeit := by
  decide

/-- Teil 5: Fatimas Tochter Lena (asylberechtigt) ist gleichgestellt; ohne den Status wäre sie es nicht.
    Ben lebt im gemeinsamen Haushalt mit Paul: kein Anspruch. -/
theorem fatima_lena_und_ben :
    pruefe { mia with staat := .sonstige, gleichgestellt := true } lage = .gewaehrbar [.titel] ∧
    pruefe { mia with staat := .sonstige } lage = .keinAnspruchNach2 ∧
    pruefe { mia with imHaushaltMitSchuldner := true } lage = .keinAnspruchNach2 := by
  decide

/-- Teil 6: Dauer und Weitergewährung: Gewährt werden höchstens 60 Monate (der Anspruch könnte bis zur
    Volljährigkeit noch 153 Monate dauern); Weitergewährung bei Antrag zwei Monate nach dem letzten
    Vorschuss, nicht nach vier. -/
theorem mias_dauer :
    gewaehrungsmonate miaMonate 200 = 60 ∧ 217 - miaMonate = 153 ∧
    weitergewaehrung ⟨2027, 4, 15⟩ ⟨2027, 6, 15⟩ false false = some true ∧ weitergewaehrung ⟨2027, 4, 15⟩ ⟨2027, 9, 1⟩ false false = some false := by
  decide

end AustrianLawLean.Faelle.Unterhaltsvorschuss
