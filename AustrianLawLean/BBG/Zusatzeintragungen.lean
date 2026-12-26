import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Zusatzeintragungen im Behindertenpass und Parkausweis (Verordnung BGBl. II Nr. 495/2013, §§ 43 Abs 1a, 48 BBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Verordnung über die Ausstellung von Behindertenpässen und von
Parkausweisen, BGBl. II Nr. 495/2013, Gesetzesnummer 20008748: § 1 (`NOR40186879`, seit 22. 9. 2016), § 3 (`NOR40160413`, seit
1. 1. 2014). Bundesbehindertengesetz (BBG), Gesetzesnummer 10008713: § 42 (`NOR40263948`, seit 19. 7. 2024), § 43 (`NOR40263949`,
seit 19. 7. 2024), § 48 (`NOR12108190`, seit 1. 1. 1994).

Zitate (§ 1 Abs 4 der Verordnung, „Auf Antrag des Menschen mit Behinderung ist jedenfalls einzutragen:“):
* **Z 1 lit c:** „gehörlos oder schwer hörbehindert ist; die Eintragung gehörlos ist bei einem Grad der Behinderung von 80%
  entsprechend der Positionsnummer 12.02.01 der Anlage zur Einschätzungsverordnung, BGBl. II Nr. 261/2010, bzw. einem Grad der
  Behinderung von 70% aufgrund der Position 643 nach der Richtsatzverordnung BGBl. Nr. 150/1965, vorzunehmen. Die Eintragung
  schwer hörbehindert ist ab einem Grad der Behinderung von 50% auf der Grundlage der Positionsnummer 12.02.01 der Anlage zur
  Einschätzungsverordnung, bzw. der Position 643 nach der Richtsatzverordnung, vorzunehmen. Bei Kindern und Jugendlichen bis zum
  vollendeten 10. Lebensjahr muss ein Grad der Behinderung von 90%, vom 11. Lebensjahr bis zum vollendeten 14. Lebensjahr ein
  Grad der Behinderung von 80% entsprechend der Positionsnummer 12.02.01 der Anlage zur Einschätzungsverordnung vorliegen.“
* **Z 1 lit g:** „[…] diese Eintragung ist vorzunehmen, wenn Tuberkulose, Zuckerkrankheit, Zöliakie oder Aids entsprechend einem
  festgestellten Grad der Behinderung von mindestens 20% vorliegt. Der Zöliakie sind die Phenylketonurie (PKU) und ähnliche
  schwere Stoffwechselerkrankungen im Sinne des Abschnittes 09.03. der Anlage zur Einschätzungsverordnung gleichzuhalten.“
* **Z 1 lit h:** „[…] diese Eintragung ist bei Vorliegen einer Gallen-, Leber- oder Nierenerkrankung mit einem festgestellten Grad
  der Behinderung von mindestens 20% vorzunehmen.“
* **Z 1 lit i:** „[…] diese Eintragung ist bei Funktionsbeeinträchtigungen im Sinne der Abschnitte 07 und 09 der Anlage zur
  Einschätzungsverordnung sowie bei Malignomen des Verdauungstraktes im Sinne des Abschnittes 13 der Anlage zur
  Einschätzungsverordnung entsprechend einem festgestellten Grad der Behinderung von mindestens 20% vorzunehmen.“
* **Z 2 lit a:** „einer Begleitperson bedarf; diese Eintragung ist vorzunehmen bei – Passinhabern/Passinhaberinnen, die über eine
  Eintragung nach Abs. 4 Z.1 lit. a verfügen; – Passinhabern/Passinhaberinnen, die über eine Eintragung nach Abs. 4 Z 1 lit. b
  oder d verfügen; – bewegungseingeschränkten Menschen ab dem vollendeten 6. Lebensjahr, die zur Fortbewegung im öffentlichen Raum
  ständig der Hilfe einer zweiten Person bedürfen; – Kindern ab dem vollendeten 6. Lebensjahr und Jugendlichen mit deutlicher
  Entwicklungsverzögerung und/oder ausgeprägten Verhaltensveränderungen; – Menschen ab dem vollendeten 6. Lebensjahr mit
  kognitiven Einschränkungen, die im öffentlichen Raum zur Orientierung und Vermeidung von Eigengefährdung ständiger Hilfe einer
  zweiten Person bedürfen, und – schwerst behinderten Kindern ab Geburt bis zum vollendeten 6. Lebensjahr, die dauernd überwacht
  werden müssen (z. B. Aspirationsgefahr).“
* **Z 2 lit b:** „die Fahrpreisermäßigung nach dem Bundesbehindertengesetz in Anspruch nehmen kann; diese Eintragung ist bei
  Menschen mit Behinderung, die dem Personenkreis des § 48 des Bundesbehindertengesetzes angehören, bei Vorliegen eines
  festgestellten Grades der Behinderung/einer festgestellten Minderung der Erwerbsfähigkeit von mindestens 70% bzw. bei Bezug von
  Pflegegeld oder anderen vergleichbaren Leistungen nach bundes- oder landesgesetzlichen Vorschriften vorzunehmen.“
* **Z 3:** „die Feststellung, dass dem Inhaber/der Inhaberin des Passes die Benützung öffentlicher Verkehrsmittel wegen
  dauerhafter Mobilitätseinschränkung aufgrund einer Behinderung nicht zumutbar ist; die Benützung öffentlicher Verkehrsmittel ist
  insbesondere dann nicht zumutbar, wenn das 36. Lebensmonat vollendet ist und – erhebliche Einschränkungen der Funktionen der
  unteren Extremitäten oder – erhebliche Einschränkungen der körperlichen Belastbarkeit oder – erhebliche Einschränkungen
  psychischer, neurologischer oder intellektueller Fähigkeiten, Funktionen oder – eine schwere anhaltende Erkrankung des
  Immunsystems oder – eine hochgradige Sehbehinderung, Blindheit oder Taubblindheit nach Abs. 4 Z 1 lit. b oder d vorliegen.“
* **§ 3 Abs 1 der Verordnung:** „Zum Nachweis, dass der Behindertenpassinhaber/die Behindertenpassinhaberin, der/die über die
  Eintragung „Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel wegen dauerhafter Mobilitätseinschränkung aufgrund einer
  Behinderung“ verfügt, die im § 29b Abs. 2 bis 4 der Straßenverkehrsordnung 1960, BGBl. 159 (StVO), genannten Berechtigungen in
  Anspruch nehmen kann, ist ihm/ihr ein Parkausweis auszustellen. Die in einem gültigen Behindertenpass enthaltene Eintragung
  „Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel wegen dauernder Gesundheitsschädigung oder Blindheit“ ist der
  Eintragung „Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel wegen dauerhafter Mobilitätseinschränkung aufgrund einer
  Behinderung“ gleichzuhalten.“
* **§ 42 Abs 1 Satz 2 BBG:** „Zusätzliche Eintragungen, die dem Nachweis von Rechten und Vergünstigungen dienen, sind auf Antrag des
  Menschen mit Behinderungen zulässig.“
* **§ 43 Abs 1a BBG:** „Liegt die Zusatzeintragung „Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel wegen dauerhafter
  Mobilitätseinschränkung aufgrund einer Behinderung“ oder ein gültiger Behindertenpass nicht mehr vor, hat der Inhaber oder die
  Inhaberin den gemäß § 29b Abs. 1 […] StVO 1960 […] ausgestellten Ausweis (Parkausweis für Menschen mit Behinderungen) dem
  Bundesamt für Soziales und Behindertenwesen unverzüglich abzuliefern; […]“
* **§ 48 BBG:** „Für folgende Gruppen behinderter Menschen kann im Rahmen der jeweils im Bundesfinanzgesetz für diesen Zweck
  verfügbaren Mittel mit Verkehrsunternehmen des öffentlichen Verkehrs eine Fahrpreisermäßigung vereinbart werden: 1. Personen,
  für die erhöhte Familienbeihilfe bezogen wird oder die selbst erhöhte Familienbeihilfe beziehen, sofern bei ihnen ein Grad der
  Behinderung von mindestens 70% oder die voraussichtlich dauernde Selbsterhaltungsunfähigkeit festgestellt wurde; 2. Bezieher von
  Pflegegeld sowie von anderen vergleichbaren Leistungen auf Grund bundes- oder landesgesetzlicher Vorschriften; 3. Bezieher von
  Versehrtenrenten nach einer Minderung der Erwerbsfähigkeit von mindestens 70%; 4. Bezieher wiederkehrender Geldleistungen nach
  dem Kriegsopferversorgungsgesetz, […] dem Opferfürsorgegesetz, […] dem Heeresversorgungsgesetz, […] dem Impfschadengesetz, […]
  und dem Verbrechensopfergesetz, […] sowie Personen, denen solche Geldleistungen umgewandelt wurden, jeweils ab einer Minderung
  der Erwerbsfähigkeit von 70%; 5. begünstigte Behinderte im Sinne des Behinderteneinstellungsgesetzes, BGBl. Nr. 22/1970, ab
  einem Grad der Behinderung von 70%.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur "Behindertenpässe Ausstellung 2014 §1" --gericht Vwgh` (8 Treffer, alle gelesen).
Die älteren Entscheidungen nennen die Unzumutbarkeit unter „§ 1 Abs. 2 Z 3“ und die ganzheitliche Beurteilung unter „§ 1 Abs. 3“
der Verordnung; das ist die Gliederung vor der Novelle BGBl. II Nr. 263/2016, heute § 1 Abs 4 Z 3 und Abs 5.
* **VwGH Ra 2016/11/0018, 21. 4. 2016 (`ECLI:AT:VWGH:2016:RA2016110018.L02`)**, wiederholt in Ra 2016/11/0137: Zur Inkontinenz bedürfe es eines Gutachtens, »sofern nicht die Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel auf Grund der Art und der Schwere der Gesundheitsschädigung auf der Hand liegt«; dem stehe die Verordnung »und die dort - demonstrative („insbesondere“) - Aufzählung solcher Fälle, in denen die Feststellung der genannten Unzumutbarkeit gerechtfertigt erscheint, nicht entgegen«. Das bestätigt das Wort „insbesondere“ im Wortlaut (`aufzaehlung_demonstrativ`, ausgewiesen: folgt aus der Definition `unzumutbarW`): Wer keinen der aufgezählten Fälle erfüllt, ist nicht schon deshalb „zumutbar“; das Ergebnis hängt dann an der Wertung `andererGrund`. Über den Wortlaut hinaus geht der Gutachtenbedarf (»sofern nicht […] auf der Hand liegt«), den das Modell
  nicht abbildet.
* **VwGH Ra 2016/11/0018, 21. 4. 2016 (`ECLI:AT:VWGH:2016:RA2016110018.L03`):** Bei einer Durchfallerkrankung »mit häufigem und imperativem Stuhlgang« sei es »geradezu offenkundig und bedarf keiner weiteren Erörterung, dass die Benützung öffentlicher
  Verkehrsmittel bei diesem Krankheitsbild unzumutbar ist«. Der Rechtssatz ist zur Fassung vor der Novelle BGBl. II Nr. 263/2016 ergangen (alter § 1 Abs 2 Z 3 der
  Verordnung); `inkontinenz_ausserhalb_der_liste` ist deshalb eine **Anwendung**. Ob die Behörde einen solchen Fall der Aufzählung
  (etwa den erheblichen Einschränkungen der körperlichen Belastbarkeit) oder einem anderen Grund zuordnet, ist Eingabe des Aufrufers.
* **VwGH Ra 2017/11/0008, 17. 2. 2017 (`ECLI:AT:VWGH:2017:RA2017110008.L01`):** Aus Rollator und hinkendem Gangbild kurz nach einer Operation sei »nicht zwingend abzuleiten«, dass der Zusatzvermerk zu erteilen gewesen wäre, »weil es, wie sich schon aus der
  Bezeichnung ergibt, auf die Dauerhaftigkeit der Mobilitätseinschränkung ankommt«. Das bestätigt den
  Wortlaut („dauerhafter Mobilitätseinschränkung“): `nicht_dauerhaft_nie` (ausgewiesen: folgt aus der Definition `unzumutbarW`, in
  der die Wertung `dauerhaft` Glied der Konjunktion ist) sagt, dass die Eintragung ausgeschlossen ist, wenn feststeht, dass die
  Einschränkung nicht dauerhaft ist; dass das auch gilt, wenn ein Fall der Aufzählung vorliegt, folgt aus dem Aufbau von Z 3, nicht aus dem
  Rechtssatz.
* **VwGH Ra 2016/11/0158, 30. 11. 2016 (`ECLI:AT:VWGH:2016:RA2016110158.L01`):** Bei der Beurteilung sei »von üblicherweise und
  typischerweise zu erwartenden Beeinträchtigungen aufgrund des Gesundheitszustands des Betreffenden auszugehen«. Im Modell Teil
  der Wertungen.
* Zu § 48 BBG und zu § 1 Abs 4 Z 1 lit c und Z 2 lit a und b der Verordnung wurde in diesen Treffern keine Entscheidung gefunden.

## Befunde

* **Mindestliste:** § 1 Abs 4 der Verordnung beginnt „Auf Antrag des Menschen mit Behinderung ist jedenfalls einzutragen:“;
  die aufgezählten Fälle sind eine Mindestliste, und § 42 Abs 1 Satz 2 BBG lässt „Zusätzliche Eintragungen, die dem Nachweis von
  Rechten und Vergünstigungen dienen“ auf Antrag zu. Die Ausgänge `Hoereintragung.keine`, `none` (`diaet`), `.nein`
  (`begleitperson`) und `false` (`fahrpreisEintragung`) bedeuten daher ‚kein Anspruch auf diese Eintragung nach § 1 Abs 4 der
  Verordnung‘, nicht ‚wird nicht eingetragen‘; ob eine zusätzliche Eintragung nach § 42 Abs 1 Satz 2 BBG möglich ist, ist nicht
  modelliert.
* **Die Kinderregel für Hörbehinderte sagt nicht, für welche Eintragung sie gilt (`kinderregel_drei_lesarten`):** Für ein
  achtjähriges Kind mit 80 vH nach Position 12.02.01 ergeben die drei möglichen Lesarten drei verschiedene Ergebnisse:
  „gehörlos“ (Kinderregel nur für „schwer hörbehindert“), „schwer hörbehindert“ (nur für „gehörlos“) und keinen Anspruch nach
  § 1 Abs 4 (für beide). Ab dem vollendeten 14. Lebensjahr gehen alle Lesarten gleich aus (`ab_vierzehn_gleich`). **Grenzen
  beidseitig, nur für die Lesart `.beide`** (`hoeren_altersgrenzen`, `kinderschwelle_grenzen`): 9 und 10 Jahre, 13 und 14 Jahre;
  89 und 90 vH, 79 und 80 vH; für Erwachsene und nach der Richtsatzverordnung gelten die Zahlen unabhängig von der Lesart.
* **Jede der drei Lesarten hat eine auffällige Folge (Issue #868):** Gilt der Kindersatz für „schwer hörbehindert“ (allein oder
  für beide), hat nach Position 12.02.01 kein Kind unter 14 Jahren bei irgendeinem Grad Anspruch auf „schwer hörbehindert“
  (`schwer_unter_vierzehn_unerreichbar`; im Modell geht „gehörlos“ vor, Lesart). Gilt er nur für „gehörlos“, ändert er von 10 bis
  13 Jahren nichts (`nurGehoerlos_ab_zehn_wie_erwachsene`). Ab 10 Jahren gehen „nur schwer hörbehindert“ und „beide“ gleich aus
  (`beide_wie_nurSchwer_ab_zehn`). Wo die Lesarten sonst auseinandergehen, sagen `beide_nurSchwer_unter_zehn_gdw` und
  `abweichung_von_nurGehoerlos_gdw` genau. Alles betrifft nur den Anspruch nach der Mindestliste; welche Lesart gilt, bleibt
  offen.
* **Die Verordnung deckt § 48 BBG bis auf eine Gruppe (`fahrpreis_luecke_genau`, `fahrpreis_luecke_umkehr`):** Wer zum Kreis des
  § 48 gehört, hat Anspruch auf die Eintragung „Fahrpreisermäßigung“ nach § 1 Abs 4 Z 2 lit b der Verordnung, außer genau dann,
  wenn er erhöhte Familienbeihilfe wegen voraussichtlich dauernder Selbsterhaltungsunfähigkeit bezieht, unter 70 vH liegt und kein
  Pflegegeld bezieht: § 48 Z 1 nennt die Selbsterhaltungsunfähigkeit, die Verordnung nur 70 vH oder Pflegegeld (Befund nach dem
  Wortlaut; die Pflichteintragung fehlt für diese Gruppe, ob die Vereinbarungen mit den Verkehrsunternehmen das ausgleichen und
  ob eine zusätzliche Eintragung nach § 42 Abs 1 Satz 2 BBG möglich ist, ist nicht modelliert).
* **Unzumutbarkeit: Aufzählung genügt, ist aber nicht abschließend (`liste_genuegt`, `liste_genuegt_sehen`,
  `aufzaehlung_demonstrativ`):** Ein aufgezählter Fall mit dauerhafter Einschränkung ab 36 Lebensmonaten ergibt „unzumutbar“
  (ausgewiesen: folgt aus der Definition `unzumutbarW`, die Z 3 umsetzt); außerhalb der Aufzählung ist offen, nicht „zumutbar“
  (Wortlaut „insbesondere“, bestätigt durch VwGH Ra 2016/11/0018). Unter 36 Monaten greift die Aufzählung nicht, ein Kleinkind
  ist aber nicht ausgeschlossen (`kleinkind_nicht_ausgeschlossen`). **Grenze beidseitig** (`blind_36_monate`): Ein blindes Kind
  mit 35 Monaten fällt nicht unter die Aufzählung (offen), mit 36 Monaten schon (unzumutbar). Die Wertung ist monoton und exakt
  (`unzumutbar_monoton_exakt`).
* **Parkausweis und Ablieferung schließen aneinander an (`parkausweis_oder_abliefern`, ausgewiesen):** § 3 Abs 1 der Verordnung
  ordnet den Parkausweis beim gültigen Pass mit der Eintragung an („ist ihm/ihr ein Parkausweis auszustellen“). Dass es ohne
  gültigen Pass und Eintragung keinen gibt, ist eine **Lesart**, die sich auf § 43 Abs 1a BBG stützt (Ablieferung, wenn die
  Eintragung oder ein gültiger Pass nicht mehr vorliegt); § 29b StVO steht in `StVO.Behindertenausweis`. `eintragungZ3` ist die Tatsache, dass
  der Pass die Eintragung trägt (die Behörde hat die Wertung `unzumutbar` zuvor entschieden), nicht die Wertung selbst.
* **Begleitperson: die Altersgruppen schließen ohne Lücke an (`begleitperson_altersgrenze`):** Bis zum vollendeten 6. Lebensjahr
  zählt nur die dauernde Überwachung schwerst behinderter Kinder, ab dann nur die ständige Hilfe einer zweiten Person. Zwei
  **Lesarten**: Die Aufzählung in Z 2 lit a ist abschließend (sie hat kein „insbesondere“), und für den Tag, an dem das
  6. Lebensjahr vollendet wird, treffen „bis zum vollendeten 6. Lebensjahr“ und „ab dem vollendeten 6. Lebensjahr“ zusammen; das
  Modell rechnet `alterJahre < 6` zur Überwachung und ab 6 vollendeten Jahren zur ständigen Hilfe.

## Nicht modelliert

* Z 1 lit a (Rollstuhl, Voraussetzungen des § 4a BPGG), b und d (blind, taubblind) als eigene Prüfung: Sie sind Eingaben.
  Z 1 lit e, f, j bis l und Z 2 lit c (Cochlea-Implantat, Epilepsie, Osteosynthese, Orthese, Prothese, Assistenzhund).
* Die Anlage der Einschätzungsverordnung: welche Erkrankung zu Abschnitt 07, 09 oder 13 gehört, gibt der Aufrufer an. Die Werte
  sind die festgestellten Grade der jeweiligen Position, nicht der Gesamtgrad.
* Mehrfache Eintragungen nach lit g bis i: Eine Erkrankung kann unter mehrere Buchstaben fallen (etwa eine Stoffwechselerkrankung
  im Sinne des Abschnittes 09.03, die nach lit g Satz 2 der Zöliakie gleichgehalten ist und zugleich unter die Abschnitte 07 und 09
  der lit i fällt). `diaet` liefert eine Eintragung je Erkrankungsgruppe, nicht mehrere.
* Zusätzliche Eintragungen nach § 42 Abs 1 Satz 2 BBG außerhalb der Mindestliste des § 1 Abs 4 der Verordnung.
* § 1 Abs 5 (Gutachten), Abs 6 (Piktogramme); § 29b StVO selbst (Berechtigungen des Parkausweises), Form des Parkausweises
  (§ 3 Abs 2 und 3), Einziehung nach § 29b Abs 1a StVO; der Inhalt der Vereinbarungen nach § 48 BBG und das Bundesfinanzgesetz.
* In § 48 Z 3 und 4 die Minderung der Erwerbsfähigkeit nach den jeweiligen Gesetzen: Das Modell führt nur einen Prozentsatz
  (`Fahrpreislage.grad`) für Grad der Behinderung und Minderung der Erwerbsfähigkeit.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 4, § 3 Verordnung BGBl. II Nr. 495/2013, §§ 43 Abs 1a, 48 BBG, VwGH Ra 2016/11/0018, Ra 2017/11/0008 | `kinderregel_drei_lesarten`, `fahrpreis_luecke_genau`, `fahrpreis_luecke_umkehr`, `aufzaehlung_demonstrativ`, `parkausweis_oder_abliefern`

namespace AustrianLawLean.BBG.Zusatzeintragungen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Hörbehinderung (§ 1 Abs 4 Z 1 lit c) -/

/-- Grundlage der Einschätzung des Hörvermögens. -/
inductive Hoergrundlage where
  /-- Positionsnummer 12.02.01 der Anlage zur Einschätzungsverordnung. -/
  | einschaetzungsverordnung
  /-- Position 643 der Richtsatzverordnung BGBl. Nr. 150/1965 (ältere Einschätzungen). -/
  | richtsatzverordnung
  deriving DecidableEq, Repr

/-- Die Eintragung nach lit c. -/
inductive Hoereintragung where
  | gehoerlos
  | schwerHoerbehindert
  /-- Kein Anspruch auf eine dieser beiden Eintragungen nach § 1 Abs 4 Z 1 lit c der Verordnung (Mindestliste, „jedenfalls“); keine
      Aussage, dass nicht eingetragen wird. -/
  | keine
  deriving DecidableEq, Repr

/-- Für welche Eintragung der letzte Satz von lit c (Kinder und Jugendliche) gilt. Der Wortlaut sagt es nicht; jede Wahl ist eine
    **Lesart**. -/
inductive KinderLesart where
  /-- Nur für „gehörlos“ (der Satz folgt auf beide Sätze, ändert aber nur den ersten). -/
  | nurGehoerlos
  /-- Nur für „schwer hörbehindert“ (der Satz folgt unmittelbar auf den Satz über „schwer hörbehindert“). -/
  | nurSchwerHoerbehindert
  /-- Für beide Eintragungen. -/
  | beide
  deriving DecidableEq, Repr

/-- Letzter Satz von lit c: Mindestgrad für Kinder und Jugendliche nach dem Alter in vollendeten Lebensjahren. **Lesart:** „bis zum
    vollendeten 10. Lebensjahr“ heißt weniger als 10 vollendete Jahre, „vom 11. Lebensjahr bis zum vollendeten 14. Lebensjahr“ heißt
    10 bis 13 vollendete Jahre (das 11. Lebensjahr beginnt mit der Vollendung des 10.). `none`: der Satz greift nicht. -/
def kinderschwelle (alterJahre : Nat) : Option Nat :=
  if alterJahre < 10 then some 90 else if alterJahre < 14 then some 80 else none

/-- Mindestgrad für „gehörlos“: 80 vH nach der Einschätzungsverordnung (Lesart: „von 80%“ heißt mindestens 80 vH), 70 vH nach der
    Richtsatzverordnung; für Kinder nach der Einschätzungsverordnung die Kinderschwelle, wenn die Lesart sie auf „gehörlos“
    bezieht. -/
def schwelleGehoerlos (l : KinderLesart) (g : Hoergrundlage) (alterJahre : Nat) : Nat :=
  match g with
  | .richtsatzverordnung => 70
  | .einschaetzungsverordnung =>
    match l, kinderschwelle alterJahre with
    | .nurGehoerlos, some k => k
    | .beide, some k => k
    | _, _ => 80

/-- Mindestgrad für „schwer hörbehindert“: ab 50 vH nach beiden Verordnungen; für Kinder nach der Einschätzungsverordnung die
    Kinderschwelle, wenn die Lesart sie auf „schwer hörbehindert“ bezieht. -/
def schwelleSchwer (l : KinderLesart) (g : Hoergrundlage) (alterJahre : Nat) : Nat :=
  match g with
  | .richtsatzverordnung => 50
  | .einschaetzungsverordnung =>
    match l, kinderschwelle alterJahre with
    | .nurSchwerHoerbehindert, some k => k
    | .beide, some k => k
    | _, _ => 50

/-- lit c: die Eintragung, auf die nach § 1 Abs 4 der Verordnung (Mindestliste) Anspruch besteht, nach dem Grad `grad` (in vH) der Position für das Hörvermögen. „gehörlos“ geht vor (**Lesart**: ein Grad über beiden Schwellen
    ergibt nur „gehörlos“; die Gegenlesart, beide Eintragungen nebeneinander, bildet der Ergebnistyp nicht ab, siehe
    `gehoerlos_vorrang_beispiel`). -/
def hoereintragung (l : KinderLesart) (g : Hoergrundlage) (alterJahre grad : Nat) : Hoereintragung :=
  if schwelleGehoerlos l g alterJahre ≤ grad then .gehoerlos
  else if schwelleSchwer l g alterJahre ≤ grad then .schwerHoerbehindert
  else .keine

/-- Ausgewiesen (folgt aus den Schwellen), zur Lesart „gehörlos geht vor“: Ein Kind mit 9 Jahren und 90 vH liegt in der Lesart
    `.beide` über beiden Schwellen; die Gegenlesart gäbe auch „schwer hörbehindert“, das Modell nur „gehörlos“. -/
theorem gehoerlos_vorrang_beispiel :
    schwelleGehoerlos .beide .einschaetzungsverordnung 9 ≤ 90 ∧ schwelleSchwer .beide .einschaetzungsverordnung 9 ≤ 90 ∧
    hoereintragung .beide .einschaetzungsverordnung 9 90 = .gehoerlos := by decide

/-- **Befund (drei Lesarten, drei Ergebnisse):** Ein achtjähriges Kind mit 80 vH nach Position 12.02.01 ist „gehörlos“, wenn die
    Kinderregel nur „schwer hörbehindert“ betrifft, „schwer hörbehindert“, wenn sie nur „gehörlos“ betrifft, und hat keinen
    Anspruch auf eine der beiden Eintragungen nach § 1 Abs 4, wenn sie beide betrifft. -/
theorem kinderregel_drei_lesarten :
    hoereintragung .nurSchwerHoerbehindert .einschaetzungsverordnung 8 80 = .gehoerlos ∧
    hoereintragung .nurGehoerlos .einschaetzungsverordnung 8 80 = .schwerHoerbehindert ∧
    hoereintragung .beide .einschaetzungsverordnung 8 80 = .keine := by
  decide

/-- **Satz:** Ab dem vollendeten 14. Lebensjahr und für Einschätzungen nach der Richtsatzverordnung gehen alle Lesarten gleich aus. -/
theorem ab_vierzehn_gleich (l l' : KinderLesart) (g : Hoergrundlage) (alterJahre grad : Nat)
    (h : 14 ≤ alterJahre ∨ g = .richtsatzverordnung) :
    hoereintragung l g alterJahre grad = hoereintragung l' g alterJahre grad := by
  have hg : schwelleGehoerlos l g alterJahre = schwelleGehoerlos l' g alterJahre ∧
      schwelleSchwer l g alterJahre = schwelleSchwer l' g alterJahre := by
    rcases h with h | h
    · have hn : kinderschwelle alterJahre = none := by
        have h1 : ¬ alterJahre < 10 := by omega
        have h2 : ¬ alterJahre < 14 := by omega
        simp [kinderschwelle, h1, h2]
      cases g <;> cases l <;> cases l' <;> simp [schwelleGehoerlos, schwelleSchwer, hn]
    · subst h
      exact ⟨rfl, rfl⟩
  simp only [hoereintragung, hg.1, hg.2]

/-- **Grenzen beidseitig (Lesart „beide“):** Mit 85 vH ist ein Kind mit 9 Jahren noch unter der Schwelle (90), mit 10 Jahren
    „gehörlos“ (80); mit 60 vH hat ein Jugendlicher mit 13 Jahren keinen Anspruch auf eine Eintragung (80), mit 14 Jahren „schwer hörbehindert“ (50).
    Für Erwachsene: 79 vH „schwer hörbehindert“, 80 vH „gehörlos“; 49 vH keine, 50 vH „schwer hörbehindert“; nach der
    Richtsatzverordnung 69 und 70 vH. -/
theorem hoeren_altersgrenzen :
    hoereintragung .beide .einschaetzungsverordnung 9 85 = .keine ∧
    hoereintragung .beide .einschaetzungsverordnung 10 85 = .gehoerlos ∧
    hoereintragung .beide .einschaetzungsverordnung 13 60 = .keine ∧
    hoereintragung .beide .einschaetzungsverordnung 14 60 = .schwerHoerbehindert ∧
    hoereintragung .beide .einschaetzungsverordnung 30 79 = .schwerHoerbehindert ∧
    hoereintragung .beide .einschaetzungsverordnung 30 80 = .gehoerlos ∧
    hoereintragung .beide .einschaetzungsverordnung 30 49 = .keine ∧
    hoereintragung .beide .einschaetzungsverordnung 30 50 = .schwerHoerbehindert ∧
    hoereintragung .beide .richtsatzverordnung 30 69 = .schwerHoerbehindert ∧
    hoereintragung .beide .richtsatzverordnung 30 70 = .gehoerlos := by
  decide

/-- **Grenze beidseitig (Richtsatzverordnung, „schwer hörbehindert“):** Nach der Position 643 der Richtsatzverordnung gibt 49 vH keinen
    Anspruch auf eine der beiden Eintragungen, 50 vH „schwer hörbehindert“; für ein Kind gilt dasselbe wie für Erwachsene, weil die
    Kinderregel nur die Position 12.02.01 der Einschätzungsverordnung betrifft. -/
theorem hoeren_richtsatz_schwer :
    hoereintragung .beide .richtsatzverordnung 30 49 = .keine ∧
    hoereintragung .beide .richtsatzverordnung 30 50 = .schwerHoerbehindert ∧
    hoereintragung .beide .richtsatzverordnung 8 49 = .keine ∧
    hoereintragung .beide .richtsatzverordnung 8 50 = .schwerHoerbehindert := by
  decide

/-- **Grenzen beidseitig (Kinderschwellen, Lesart „beide“):** Mit 9 Jahren geben 89 vH keinen Anspruch auf eine Eintragung,
    90 vH „gehörlos“; mit 13 Jahren 79 vH keinen Anspruch, 80 vH „gehörlos“. -/
theorem kinderschwelle_grenzen :
    hoereintragung .beide .einschaetzungsverordnung 9 89 = .keine ∧
    hoereintragung .beide .einschaetzungsverordnung 9 90 = .gehoerlos ∧
    hoereintragung .beide .einschaetzungsverordnung 13 79 = .keine ∧
    hoereintragung .beide .einschaetzungsverordnung 13 80 = .gehoerlos := by
  decide

/-! ### Folgen der drei Lesarten für alle Alter und Grade (Issue #868)

Alle Sätze sprechen über den Anspruch nach der Mindestliste (§ 1 Abs 4 Z 1 lit c): „keine“ und „unerreichbar“ heißen nicht, dass
nicht eingetragen wird. Keine Lesart wird gewählt. -/

/-- **Satz:** Gilt der Kindersatz für „schwer hörbehindert“ (Lesart `.nurSchwerHoerbehindert` oder `.beide`), so hat nach der
    Position 12.02.01 kein Kind unter 14 Jahren bei irgendeinem Grad Anspruch auf „schwer hörbehindert“: Die Kinderschwelle (90
    bzw. 80 vH) liegt nie unter der Schwelle für „gehörlos“, und „gehörlos“ geht im Modell vor (Lesart, `hoereintragung`). -/
theorem schwer_unter_vierzehn_unerreichbar (l : KinderLesart) (hl : l ≠ .nurGehoerlos) (alterJahre grad : Nat)
    (h : alterJahre < 14) : hoereintragung l .einschaetzungsverordnung alterJahre grad ≠ .schwerHoerbehindert := by
  cases l
  · exact absurd rfl hl
  all_goals
    by_cases h10 : alterJahre < 10 <;>
      simp only [hoereintragung, schwelleGehoerlos, schwelleSchwer, kinderschwelle, h10, h, ite_true, ite_false] <;>
      (repeat' split) <;> first | omega | simp

/-- Anwendung: ein neunjähriges Kind mit 85 vH, Lesart „nur schwer hörbehindert“. -/
example : hoereintragung .nurSchwerHoerbehindert .einschaetzungsverordnung 9 85 ≠ .schwerHoerbehindert :=
  schwer_unter_vierzehn_unerreichbar _ (by decide) 9 85 (by decide)

/-- **Satz (Gegenstück):** Gilt der Kindersatz nur für „gehörlos“, hat ein Kind unter 14 Jahren nach der Position 12.02.01 genau dann
    Anspruch auf „schwer hörbehindert“, wenn der Grad mindestens 50 vH und kleiner als die Kinderschwelle ist (unter 10 Jahren 90 vH, von 10 bis 13
    Jahren 80 vH). -/
theorem nurGehoerlos_schwer_gdw (alterJahre grad : Nat) (h : alterJahre < 14) :
    hoereintragung .nurGehoerlos .einschaetzungsverordnung alterJahre grad = .schwerHoerbehindert ↔
      50 ≤ grad ∧ grad < (if alterJahre < 10 then 90 else 80) := by
  by_cases h10 : alterJahre < 10 <;> by_cases h90 : 90 ≤ grad <;> by_cases h80 : 80 ≤ grad <;> by_cases h50 : 50 ≤ grad <;>
    simp [hoereintragung, schwelleGehoerlos, schwelleSchwer, kinderschwelle, h10, h, h90, h80, h50] <;> omega

/-- Beide Grenzen bei neun Jahren: 89 vH noch „schwer hörbehindert“, 90 vH nicht mehr. -/
example : hoereintragung .nurGehoerlos .einschaetzungsverordnung 9 89 = .schwerHoerbehindert ∧
    hoereintragung .nurGehoerlos .einschaetzungsverordnung 9 90 ≠ .schwerHoerbehindert :=
  ⟨(nurGehoerlos_schwer_gdw 9 89 (by decide)).2 (by decide),
   fun h => absurd ((nurGehoerlos_schwer_gdw 9 90 (by decide)).1 h) (by decide)⟩

/-- **Satz:** In der Lesart „nur gehörlos“ ändert der Kindersatz von 10 bis 13 Jahren nichts: Die Kinderschwelle 80 vH ist die
    Schwelle der Erwachsenen (hier am Alter 14). Der zweite Halbsatz („vom 11. … bis zum vollendeten 14. Lebensjahr“) hat in dieser
    Lesart keine Wirkung. -/
theorem nurGehoerlos_ab_zehn_wie_erwachsene (g : Hoergrundlage) (alterJahre grad : Nat) (h : 10 ≤ alterJahre) :
    hoereintragung .nurGehoerlos g alterJahre grad = hoereintragung .nurGehoerlos g 14 grad := by
  have h10 : ¬ alterJahre < 10 := by omega
  cases g <;> by_cases h14 : alterJahre < 14 <;>
    simp [hoereintragung, schwelleGehoerlos, schwelleSchwer, kinderschwelle, h10, h14] <;> rfl

/-- Gegenseite unter 10 Jahren: Mit 9 Jahren und 85 vH geht es anders aus als beim Erwachsenen. -/
example : hoereintragung .nurGehoerlos .einschaetzungsverordnung 9 85 ≠
    hoereintragung .nurGehoerlos .einschaetzungsverordnung 14 85 := by decide

/-- Anwendung: zwölf Jahre und 60 vH wie ein Erwachsener. -/
example : hoereintragung .nurGehoerlos .einschaetzungsverordnung 12 60 =
    hoereintragung .nurGehoerlos .einschaetzungsverordnung 14 60 :=
  nurGehoerlos_ab_zehn_wie_erwachsene _ 12 60 (by decide)

/-- **Satz:** Ab 10 Jahren führen „nur schwer hörbehindert“ und „beide“ bei jedem Grad zum selben Ergebnis; zwischen diesen
    beiden Lesarten ist die Wahl nur für Kinder unter 10 Jahren erheblich. -/
theorem beide_wie_nurSchwer_ab_zehn (g : Hoergrundlage) (alterJahre grad : Nat) (h : 10 ≤ alterJahre) :
    hoereintragung .beide g alterJahre grad = hoereintragung .nurSchwerHoerbehindert g alterJahre grad := by
  have h10 : ¬ alterJahre < 10 := by omega
  cases g <;> by_cases h14 : alterJahre < 14 <;>
    simp [hoereintragung, schwelleGehoerlos, schwelleSchwer, kinderschwelle, h10, h14] <;> rfl

/-- Anwendung: zehn Jahre und 80 vH. -/
example : hoereintragung .beide .einschaetzungsverordnung 10 80 =
    hoereintragung .nurSchwerHoerbehindert .einschaetzungsverordnung 10 80 :=
  beide_wie_nurSchwer_ab_zehn _ 10 80 (by decide)

/-- **Satz:** Nach der Position 12.02.01 weichen unter 10 Jahren „nur schwer hörbehindert“ und „beide“ genau von 80 bis unter 90 vH voneinander ab
    („gehörlos“ gegen keinen Anspruch nach der Mindestliste). -/
theorem beide_nurSchwer_unter_zehn_gdw (alterJahre grad : Nat) (h : alterJahre < 10) :
    hoereintragung .beide .einschaetzungsverordnung alterJahre grad ≠
        hoereintragung .nurSchwerHoerbehindert .einschaetzungsverordnung alterJahre grad ↔
      80 ≤ grad ∧ grad < 90 := by
  by_cases h90 : 90 ≤ grad <;> by_cases h80 : 80 ≤ grad <;> by_cases h50 : 50 ≤ grad <;>
    simp [hoereintragung, schwelleGehoerlos, schwelleSchwer, kinderschwelle, h, h90, h80] <;> omega

/-- Beide Grenzen bei neun Jahren: bei 80 vH verschieden, bei 90 vH gleich. -/
example : hoereintragung .beide .einschaetzungsverordnung 9 80 ≠
      hoereintragung .nurSchwerHoerbehindert .einschaetzungsverordnung 9 80 ∧
    ¬ hoereintragung .beide .einschaetzungsverordnung 9 90 ≠
      hoereintragung .nurSchwerHoerbehindert .einschaetzungsverordnung 9 90 :=
  ⟨(beide_nurSchwer_unter_zehn_gdw 9 80 (by decide)).2 (by decide),
   fun h => absurd ((beide_nurSchwer_unter_zehn_gdw 9 90 (by decide)).1 h) (by decide)⟩

/-- **Satz:** Nach der Position 12.02.01 weicht unter 14 Jahren jede der beiden anderen Lesarten von „nur gehörlos“ genau von 50 vH bis unter die
    Kinderschwelle ab (unter 10 Jahren 90 vH, sonst 80 vH). Außerhalb dieses Bereichs ist die Lesartfrage für den Vergleich mit
    „nur gehörlos“ ohne Folge. -/
theorem abweichung_von_nurGehoerlos_gdw (l : KinderLesart) (hl : l ≠ .nurGehoerlos) (alterJahre grad : Nat)
    (h : alterJahre < 14) :
    hoereintragung l .einschaetzungsverordnung alterJahre grad ≠
        hoereintragung .nurGehoerlos .einschaetzungsverordnung alterJahre grad ↔
      50 ≤ grad ∧ grad < (if alterJahre < 10 then 90 else 80) := by
  cases l
  · exact absurd rfl hl
  all_goals
    by_cases h10 : alterJahre < 10 <;> by_cases h90 : 90 ≤ grad <;> by_cases h80 : 80 ≤ grad <;> by_cases h50 : 50 ≤ grad <;>
      simp [hoereintragung, schwelleGehoerlos, schwelleSchwer, kinderschwelle, h10, h, h90, h80, h50] <;> omega

/-- Beide Grenzen bei dreizehn Jahren: 50 vH und 79 vH verschieden, 80 vH gleich. -/
example : hoereintragung .beide .einschaetzungsverordnung 13 50 ≠
      hoereintragung .nurGehoerlos .einschaetzungsverordnung 13 50 ∧
    hoereintragung .beide .einschaetzungsverordnung 13 79 ≠
      hoereintragung .nurGehoerlos .einschaetzungsverordnung 13 79 ∧
    ¬ hoereintragung .beide .einschaetzungsverordnung 13 80 ≠
      hoereintragung .nurGehoerlos .einschaetzungsverordnung 13 80 :=
  ⟨(abweichung_von_nurGehoerlos_gdw .beide (by decide) 13 50 (by decide)).2 (by decide),
   (abweichung_von_nurGehoerlos_gdw .beide (by decide) 13 79 (by decide)).2 (by decide),
   fun h => absurd ((abweichung_von_nurGehoerlos_gdw .beide (by decide) 13 80 (by decide)).1 h) (by decide)⟩

/-! ## Diät (§ 1 Abs 4 Z 1 lit g bis i) -/

/-- Die Erkrankung, für die ein Grad festgestellt ist. -/
inductive Diaeterkrankung where
  /-- lit g: Tuberkulose, Zuckerkrankheit, Zöliakie oder Aids. -/
  | tbcZuckerZoeliakieAids
  /-- lit g Satz 2: Phenylketonurie und ähnliche schwere Stoffwechselerkrankungen (Abschnitt 09.03), der Zöliakie gleichgehalten. -/
  | stoffwechselGleichgehalten
  /-- lit h: Gallen-, Leber- oder Nierenerkrankung. -/
  | galleLeberNiere
  /-- lit i: Funktionsbeeinträchtigung nach Abschnitt 07 oder 09, Malignom des Verdauungstraktes nach Abschnitt 13. -/
  | abschnitt07_09_13
  /-- Eine andere Erkrankung: kein Anspruch auf eine der drei Eintragungen nach der Mindestliste. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Eintragung nach lit g, h oder i. -/
inductive Diaeteintragung where
  | litG
  | litH
  | litI
  deriving DecidableEq, Repr

/-- lit g bis i: Eintragung, auf die nach der Mindestliste des § 1 Abs 4 der Verordnung ab einem für diese Erkrankung
    festgestellten Grad von mindestens 20 vH Anspruch besteht. `none` heißt: kein Anspruch auf eine dieser drei Eintragungen nach
    der Verordnung (nicht: ‚wird nicht eingetragen‘). Die Zuordnung zu `abschnitt07_09_13` ist eine Eingabe. **Nicht modelliert:**
    Eine Erkrankung kann unter mehrere Buchstaben fallen (etwa Abschnitt 09.03: nach lit g Satz 2 der Zöliakie gleichgehalten und
    zugleich unter Abschnitt 09 der lit i); das Modell liefert eine Eintragung je Gruppe, nicht mehrere. -/
def diaet (e : Diaeterkrankung) (grad : Nat) : Option Diaeteintragung :=
  if grad < 20 then none
  else match e with
    | .tbcZuckerZoeliakieAids | .stoffwechselGleichgehalten => some .litG
    | .galleLeberNiere => some .litH
    | .abschnitt07_09_13 => some .litI
    | .andere => none

/-- **Grenze beidseitig:** Zuckerkrankheit mit 19 vH kein Anspruch auf die Eintragung, mit 20 vH lit g; Phenylketonurie wie Zöliakie
    (19 vH nein, 20 vH ja); Leber mit 19 vH nein, mit 20 vH lit h; Malignom des Verdauungstraktes mit 19 vH nein, mit 20 vH lit i. -/
theorem diaet_grenze :
    diaet .tbcZuckerZoeliakieAids 19 = none ∧ diaet .tbcZuckerZoeliakieAids 20 = some .litG ∧
    diaet .stoffwechselGleichgehalten 20 = some .litG ∧ diaet .galleLeberNiere 20 = some .litH ∧
    diaet .abschnitt07_09_13 20 = some .litI ∧ diaet .andere 100 = none ∧
    diaet .stoffwechselGleichgehalten 19 = none ∧ diaet .galleLeberNiere 19 = none ∧ diaet .abschnitt07_09_13 19 = none := by
  decide

/-- **Satz:** Ausgewiesen (folgt aus der Definition `diaet`). Jede der drei Eintragungen setzt mindestens 20 vH voraus. -/
theorem diaet_ab_zwanzig (e : Diaeterkrankung) (grad : Nat) (d : Diaeteintragung) (h : diaet e grad = some d) : 20 ≤ grad := by
  unfold diaet at h
  by_cases hg : grad < 20
  · simp [hg] at h
  · omega

/-! ## Begleitperson (§ 1 Abs 4 Z 2 lit a) -/

/-- Die Lage für die Eintragung „Begleitperson“. -/
structure Begleitlage where
  /-- Vollendete Lebensjahre. -/
  alterJahre : Nat
  /-- Erster Spiegelstrich: Eintragung nach Z 1 lit a (Rollstuhl). -/
  eintragungRollstuhl : Bool
  /-- Zweiter Spiegelstrich: Eintragung nach Z 1 lit b oder d (blind, hochgradig sehbehindert, taubblind). -/
  eintragungSehenTaubblind : Bool
  /-- Dritter bis fünfter Spiegelstrich (ab dem vollendeten 6. Lebensjahr, Lesart der Altersgrenze siehe `begleitperson`): ständige Hilfe einer zweiten Person zur Fortbewegung,
      deutliche Entwicklungsverzögerung oder ausgeprägte Verhaltensveränderungen, kognitive Einschränkungen mit ständigem
      Hilfebedarf (Wertung). -/
  staendigeHilfe : Wertung
  /-- Sechster Spiegelstrich (bis zum vollendeten 6. Lebensjahr, Lesart der Altersgrenze siehe `begleitperson`): schwerst behindert, muss dauernd überwacht werden (Wertung). -/
  dauerndUeberwacht : Wertung
  deriving DecidableEq, Repr

/-- Z 2 lit a. Die ersten beiden Spiegelstriche sind Tatsachen und gehen vor. Sonst zählt nach dem Alter genau eine der beiden
    Wertungen. **Lesart:** Die Aufzählung ist abschließend (anders als Z 3 hat sie kein „insbesondere“). **Lesart (Altersgrenze):**
    „bis zum vollendeten 6. Lebensjahr“ (dauernde Überwachung) und „ab dem vollendeten 6. Lebensjahr“ (ständige Hilfe) treffen am Tag
    zusammen, an dem das 6. Lebensjahr vollendet wird; das Modell rechnet `alterJahre < 6` zur Überwachung und `6 ≤ alterJahre` zur
    ständigen Hilfe. Das Ergebnis `.nein` heißt: kein Anspruch auf die Eintragung nach § 1 Abs 4 Z 2 lit a der Verordnung
    (Mindestliste), nicht ‚wird nicht eingetragen‘. -/
def begleitperson (l : Begleitlage) : Wertung :=
  if l.eintragungRollstuhl || l.eintragungSehenTaubblind then .ja
  else if 6 ≤ l.alterJahre then l.staendigeHilfe
  else l.dauerndUeberwacht

/-- **Grenze beidseitig:** Ein Kind, das ständig Hilfe braucht, aber nicht dauernd überwacht werden muss, hat Anspruch auf die Eintragung
    mit 5 Jahren nicht und mit 6 Jahren schon; umgekehrt ein dauernd zu überwachendes Kind ohne Hilfebedarf mit 5 Jahren schon und
    mit 6 nicht (Lesart der Grenze, siehe `begleitperson`). Mit einer Eintragung nach Z 1 lit b kommt es auf das Alter nicht an. -/
theorem begleitperson_altersgrenze :
    begleitperson { alterJahre := 5, eintragungRollstuhl := false, eintragungSehenTaubblind := false,
                    staendigeHilfe := .ja, dauerndUeberwacht := .nein } = .nein ∧
    begleitperson { alterJahre := 6, eintragungRollstuhl := false, eintragungSehenTaubblind := false,
                    staendigeHilfe := .ja, dauerndUeberwacht := .nein } = .ja ∧
    begleitperson { alterJahre := 5, eintragungRollstuhl := false, eintragungSehenTaubblind := false,
                    staendigeHilfe := .nein, dauerndUeberwacht := .ja } = .ja ∧
    begleitperson { alterJahre := 6, eintragungRollstuhl := false, eintragungSehenTaubblind := false,
                    staendigeHilfe := .nein, dauerndUeberwacht := .ja } = .nein ∧
    begleitperson { alterJahre := 3, eintragungRollstuhl := false, eintragungSehenTaubblind := true,
                    staendigeHilfe := .offen, dauerndUeberwacht := .offen } = .ja := by
  decide

/-- **Beispiele (offen und Rollstuhl):** Ein Siebenjähriger ohne Eintragung nach Z 1 lit a, b oder d, bei dem nicht entschieden ist,
    ob er ständige Hilfe braucht, hat offen die Eintragung (nicht „nein“); ein Fünfjähriger, bei dem offen ist, ob er dauernd
    überwacht werden muss, ebenso. Mit einer Eintragung nach Z 1 lit a (Rollstuhl) steht die Eintragung bei jedem Alter und jeder
    Wertung fest. -/
theorem begleitperson_offen_rollstuhl :
    begleitperson { alterJahre := 7, eintragungRollstuhl := false, eintragungSehenTaubblind := false,
                    staendigeHilfe := .offen, dauerndUeberwacht := .nein } = .offen ∧
    begleitperson { alterJahre := 5, eintragungRollstuhl := false, eintragungSehenTaubblind := false,
                    staendigeHilfe := .nein, dauerndUeberwacht := .offen } = .offen ∧
    begleitperson { alterJahre := 10, eintragungRollstuhl := true, eintragungSehenTaubblind := false,
                    staendigeHilfe := .nein, dauerndUeberwacht := .nein } = .ja ∧
    begleitperson { alterJahre := 2, eintragungRollstuhl := true, eintragungSehenTaubblind := false,
                    staendigeHilfe := .offen, dauerndUeberwacht := .offen } = .ja := by
  decide

/-- **Satz (Schnittstelle, `begleitperson`):** Bei festem Alter und fester Eintragung nach Z 1 lit a, b oder d ist das Ergebnis
    monoton im Paar der Wertungen (ständige Hilfe, dauernde Überwachung). Ausgewiesen (folgt aus der Definition). Einen
    Exaktheitssatz gibt es nicht. -/
theorem begleitperson_monoton (alter : Nat) (r s : Bool) :
    Monoton (fun p : Wertung × Wertung =>
      begleitperson { alterJahre := alter, eintragungRollstuhl := r, eintragungSehenTaubblind := s,
                      staendigeHilfe := p.1, dauerndUeberwacht := p.2 }) := by
  rintro ⟨a, b⟩ ⟨a', b'⟩ ⟨ha, hb⟩
  show Wertung.Verfeinert _ _
  unfold begleitperson
  by_cases h1 : (r || s) = true
  · simp only [h1, ite_true]; exact Wertung.verfeinert_refl _
  · by_cases h2 : 6 ≤ alter
    · simp only [h1, h2, ite_true]; exact ha
    · simp only [h1, h2, ite_false]; exact hb

/-! ## Fahrpreisermäßigung (§ 1 Abs 4 Z 2 lit b, § 48 BBG) -/

/-- Die Lage für die Fahrpreisermäßigung. Alle Felder sind Tatsachen (Pflichtfelder). -/
structure Fahrpreislage where
  /-- Festgestellter Grad der Behinderung oder Minderung der Erwerbsfähigkeit in vH. -/
  grad : Nat
  /-- § 48 Z 1: erhöhte Familienbeihilfe (für die Person oder von ihr selbst bezogen). -/
  erhoehteFamilienbeihilfe : Bool
  /-- § 48 Z 1: voraussichtlich dauernde Selbsterhaltungsunfähigkeit festgestellt. -/
  selbsterhaltungsunfaehig : Bool
  /-- § 48 Z 2: Pflegegeld oder vergleichbare Leistung nach Bundes- oder Landesrecht. -/
  pflegegeld : Bool
  /-- § 48 Z 3: Versehrtenrente. -/
  versehrtenrente : Bool
  /-- § 48 Z 4: wiederkehrende Geldleistung nach KOVG, OFG, HVG, Impfschadengesetz oder VOG (oder umgewandelt). -/
  versorgungsleistung : Bool
  /-- § 48 Z 5: begünstigter Behinderter nach dem BEinstG. -/
  beguenstigt : Bool
  deriving DecidableEq, Repr

/-- § 48 BBG: Personenkreis, für den eine Fahrpreisermäßigung vereinbart werden kann. -/
def kreis48 (l : Fahrpreislage) : Bool :=
  (l.erhoehteFamilienbeihilfe && (decide (70 ≤ l.grad) || l.selbsterhaltungsunfaehig)) || l.pflegegeld ||
    (l.versehrtenrente && decide (70 ≤ l.grad)) || (l.versorgungsleistung && decide (70 ≤ l.grad)) ||
    (l.beguenstigt && decide (70 ≤ l.grad))

/-- § 1 Abs 4 Z 2 lit b der Verordnung: Personenkreis des § 48 und mindestens 70 vH oder Pflegegeld bzw. vergleichbare Leistung.
    `true` heißt Anspruch auf die Eintragung nach der Mindestliste, `false` kein Anspruch nach § 1 Abs 4 (nicht: ‚wird nicht
    eingetragen‘; zusätzliche Eintragungen nach § 42 Abs 1 Satz 2 BBG sind nicht modelliert). -/
def fahrpreisEintragung (l : Fahrpreislage) : Bool :=
  kreis48 l && (decide (70 ≤ l.grad) || l.pflegegeld)

/-- **Satz (die Lücke, genau):** Ausgewiesen (folgt aus den Definitionen). Wer zum Kreis des § 48 gehört und keinen Anspruch auf die
    Eintragung nach § 1 Abs 4 der Verordnung hat, bezieht erhöhte Familienbeihilfe
    mit festgestellter Selbsterhaltungsunfähigkeit, liegt unter 70 vH und bezieht kein Pflegegeld. -/
theorem fahrpreis_luecke_genau (l : Fahrpreislage) (hk : kreis48 l = true) (he : fahrpreisEintragung l = false) :
    l.erhoehteFamilienbeihilfe = true ∧ l.selbsterhaltungsunfaehig = true ∧ l.grad < 70 ∧ l.pflegegeld = false := by
  obtain ⟨g, fb, se, pg, vr, vl, bg⟩ := l
  simp only [fahrpreisEintragung, kreis48] at hk he ⊢
  by_cases h70 : 70 ≤ g
  · simp [h70] at hk he
    cases pg <;> simp_all
  · cases fb <;> cases se <;> cases pg <;> cases vr <;> cases vl <;> cases bg <;> simp_all <;> omega

/-- **Satz (die Lücke, Umkehrung):** Ausgewiesen (folgt aus den Definitionen). Wer erhöhte Familienbeihilfe mit festgestellter
    Selbsterhaltungsunfähigkeit bezieht, unter 70 vH liegt und kein Pflegegeld bezieht, gehört zum Kreis des § 48 und hat keinen
    Anspruch auf die Eintragung nach § 1 Abs 4 der Verordnung (die Pflichteintragung fehlt; das heißt nicht, dass nicht eingetragen
    wird). Mit `fahrpreis_luecke_genau` zusammen: Die Lücke ist genau diese Gruppe. -/
theorem fahrpreis_luecke_umkehr (l : Fahrpreislage) (h1 : l.erhoehteFamilienbeihilfe = true)
    (h2 : l.selbsterhaltungsunfaehig = true) (h3 : l.grad < 70) (h4 : l.pflegegeld = false) :
    kreis48 l = true ∧ fahrpreisEintragung l = false := by
  have : ¬ 70 ≤ l.grad := by omega
  simp [kreis48, fahrpreisEintragung, h1, h2, h4, this]

/-- Die Lage der Lücke: erhöhte Familienbeihilfe wegen Selbsterhaltungsunfähigkeit, 50 vH, sonst nichts. -/
def lueckenlage : Fahrpreislage :=
  { grad := 50, erhoehteFamilienbeihilfe := true, selbsterhaltungsunfaehig := true, pflegegeld := false,
    versehrtenrente := false, versorgungsleistung := false, beguenstigt := false }

/-- Beispiel zu `fahrpreis_luecke_genau` (die Lücke ist nicht leer): erhöhte Familienbeihilfe wegen Selbsterhaltungsunfähigkeit,
    50 vH, kein Pflegegeld: im Kreis des § 48, aber kein Anspruch auf die Eintragung nach § 1 Abs 4; mit 70 vH oder mit Pflegegeld schon. Ein begünstigter
    Behinderter mit 60 vH gehört nicht zum Kreis. -/
theorem fahrpreis_beispiele :
    let l := lueckenlage
    kreis48 l = true ∧ fahrpreisEintragung l = false ∧
    fahrpreisEintragung { l with grad := 70 } = true ∧ fahrpreisEintragung { l with pflegegeld := true } = true ∧
    kreis48 { l with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 60 } = false ∧
    kreis48 { l with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 70 } = true := by
  decide

/-- **Grenze beidseitig (70 vH):** Ein begünstigter Behinderter mit 69 vH gehört nicht zum Kreis des § 48, mit 70 vH hat er Anspruch auf die
    Eintragung; in der Lage der Lücke geben 69 vH keinen Anspruch auf die Eintragung, 70 vH schon. -/
theorem fahrpreis_grenze_siebzig :
    kreis48 { lueckenlage with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 69 } = false ∧
    fahrpreisEintragung { lueckenlage with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 70 } = true ∧
    fahrpreisEintragung { lueckenlage with grad := 69 } = false ∧ fahrpreisEintragung { lueckenlage with grad := 70 } = true := by
  decide

/-- **Grenzen beidseitig (Kreis des § 48, 70 vH und Pflegegeld):** Ohne erhöhte Familienbeihilfe und ohne Selbsterhaltungsunfähigkeit:
    Versehrtenrente (Z 3) und wiederkehrende Geldleistung (Z 4) gehören mit 69 vH nicht zum Kreis, mit 70 vH schon; erhöhte
    Familienbeihilfe (Z 1) ohne Selbsterhaltungsunfähigkeit mit 69 vH nicht, mit 70 vH schon; Pflegegeld (Z 2) hat keinen
    Prozentsatz: mit 69 vH und sogar mit 0 vH im Kreis und mit Anspruch auf die Eintragung. -/
theorem kreis48_grenzen :
    kreis48 { lueckenlage with erhoehteFamilienbeihilfe := false, versehrtenrente := true, grad := 69 } = false ∧
    kreis48 { lueckenlage with erhoehteFamilienbeihilfe := false, versehrtenrente := true, grad := 70 } = true ∧
    kreis48 { lueckenlage with erhoehteFamilienbeihilfe := false, versorgungsleistung := true, grad := 69 } = false ∧
    kreis48 { lueckenlage with erhoehteFamilienbeihilfe := false, versorgungsleistung := true, grad := 70 } = true ∧
    kreis48 { lueckenlage with selbsterhaltungsunfaehig := false, grad := 69 } = false ∧
    kreis48 { lueckenlage with selbsterhaltungsunfaehig := false, grad := 70 } = true ∧
    kreis48 { lueckenlage with erhoehteFamilienbeihilfe := false, pflegegeld := true, grad := 69 } = true ∧
    fahrpreisEintragung { lueckenlage with erhoehteFamilienbeihilfe := false, pflegegeld := true, grad := 69 } = true ∧
    fahrpreisEintragung { lueckenlage with erhoehteFamilienbeihilfe := false, pflegegeld := true, grad := 0 } = true := by
  decide

/-- **Satz:** Ausgewiesen (folgt aus der Definition `fahrpreisEintragung`). Der Anspruch auf die Eintragung setzt den Kreis des § 48
    voraus; er geht nie darüber hinaus. -/
theorem fahrpreis_nur_im_kreis (l : Fahrpreislage) (h : fahrpreisEintragung l = true) : kreis48 l = true := by
  simp only [fahrpreisEintragung, Bool.and_eq_true] at h
  exact h.1

/-! ## Unzumutbarkeit öffentlicher Verkehrsmittel (§ 1 Abs 4 Z 3) -/

/-- Die Lage für die Eintragung nach Z 3. -/
structure Mobilitaet where
  /-- Vollendete Lebensmonate. -/
  alterMonate : Nat
  /-- Die Mobilitätseinschränkung ist dauerhaft (Wertung; VwGH Ra 2017/11/0008). -/
  dauerhaft : Wertung
  /-- Fünfter Spiegelstrich: Eine hochgradige Sehbehinderung, Blindheit oder Taubblindheit nach Abs 4 Z 1 lit b oder d liegt vor
      (Tatsache: die Voraussetzungen jener Eintragungen sind erfüllt). **Lesart:** Anders als Z 2 lit a („über eine Eintragung […]
      verfügen“) sagt Z 3 „vorliegen“ und verlangt deshalb nicht, dass die Eintragung schon besteht. -/
  sehenTaubblind : Bool
  /-- Erster bis vierter Spiegelstrich: erhebliche Einschränkungen der unteren Extremitäten, der körperlichen Belastbarkeit, psychischer,
      neurologischer oder intellektueller Fähigkeiten, oder schwere anhaltende Erkrankung des Immunsystems (Wertung). -/
  erheblicheEinschraenkung : Wertung
  /-- Ein anderer Grund außerhalb der Aufzählung („insbesondere“), etwa eine schwere Inkontinenz (Wertung; VwGH Ra 2016/11/0018). -/
  andererGrund : Wertung
  deriving DecidableEq, Repr

/-- Die Wertungen von Z 3 bei festen Tatsachen (`ab36`: 36. Lebensmonat vollendet, `sehen`: Sehbehinderung, Blindheit
    oder Taubblindheit nach lit b oder d liegt vor), als
    Funktion des Tripels (dauerhaft, erhebliche Einschränkung, anderer Grund). -/
def unzumutbarW (ab36 sehen : Bool) (p : Wertung × (Wertung × Wertung)) : Wertung :=
  Wertung.und p.1 (Wertung.oder (Wertung.und (Wertung.ofBool ab36) (Wertung.oder (Wertung.ofBool sehen) p.2.1)) p.2.2)

/-- Z 3: Die Benützung ist unzumutbar, wenn die Einschränkung dauerhaft ist und entweder ein Fall der Aufzählung (ab dem
    vollendeten 36. Lebensmonat: hochgradige Sehbehinderung, Blindheit oder Taubblindheit nach lit b oder d, oder eine erhebliche
    Einschränkung) oder ein anderer
    Grund vorliegt. -/
def unzumutbar (m : Mobilitaet) : Wertung :=
  unzumutbarW (decide (36 ≤ m.alterMonate)) m.sehenTaubblind (m.dauerhaft, m.erheblicheEinschraenkung, m.andererGrund)

/-- **Satz (Aufzählung genügt):** Ausgewiesen (folgt aus der Definition `unzumutbarW`). Ab dem vollendeten 36. Lebensmonat ergibt eine
    dauerhafte, erhebliche Einschränkung „unzumutbar“, gleich wie der andere Grund beurteilt ist. -/
theorem liste_genuegt (m : Mobilitaet) (ha : 36 ≤ m.alterMonate) (hd : m.dauerhaft = .ja)
    (he : m.erheblicheEinschraenkung = .ja) : unzumutbar m = .ja := by
  have : decide (36 ≤ m.alterMonate) = true := by simpa using ha
  simp only [unzumutbar, unzumutbarW, this, hd, he]
  cases m.sehenTaubblind <;> cases m.andererGrund <;> rfl

/-- **Satz (Dauerhaftigkeit):** Ausgewiesen (folgt aus der Definition `unzumutbarW`, die den Wortlaut „dauerhafter
    Mobilitätseinschränkung“ umsetzt; VwGH Ra 2017/11/0008 bestätigt ihn mit „nicht zwingend abzuleiten“, kein Rechtsprechungssatz).
    Steht fest, dass die Einschränkung nicht dauerhaft ist, ist die Eintragung ausgeschlossen, auch bei einem Fall der Aufzählung
    (das folgt aus dem Aufbau von Z 3). -/
theorem nicht_dauerhaft_nie (m : Mobilitaet) (h : m.dauerhaft = .nein) : unzumutbar m = .nein := by
  simp [unzumutbar, unzumutbarW, h, Wertung.und]

/-- **Satz (Aufzählung demonstrativ):** Ausgewiesen (folgt aus der Definition `unzumutbarW`, die das Wort „insbesondere“ umsetzt;
    VwGH Ra 2016/11/0018 bestätigt es, kein Rechtsprechungssatz). Liegt kein Fall der Aufzählung vor, ist die Benützung
    nicht schon deshalb zumutbar: Bei dauerhafter Einschränkung entscheidet der andere Grund, und ohne Entscheidung ist das
    Ergebnis offen. -/
theorem aufzaehlung_demonstrativ (m : Mobilitaet) (hd : m.dauerhaft = .ja) (hs : m.sehenTaubblind = false)
    (he : m.erheblicheEinschraenkung = .nein) : unzumutbar m = m.andererGrund := by
  simp only [unzumutbar, unzumutbarW, hd, hs, he]
  cases decide (36 ≤ m.alterMonate) <;> cases m.andererGrund <;> rfl

/-- **Beispiel (Anwendung von VwGH Ra 2016/11/0018 L03, Rechtssatz zur Fassung vor BGBl. II Nr. 263/2016):** Eine dauerhafte schwere
    Durchfallerkrankung: Die Zuordnung zu `erheblicheEinschraenkung` oder zu `andererGrund` trifft der Aufrufer (hier: keine
    erhebliche Einschränkung der Aufzählung, anderer Grund `.ja` bzw. `.offen`). Der Rechtssatz entscheidet nur, dass die Unzumutbarkeit
    bei diesem Krankheitsbild „geradezu offenkundig“ ist. -/
theorem inkontinenz_ausserhalb_der_liste :
    unzumutbar { alterMonate := 600, dauerhaft := .ja, sehenTaubblind := false,
                 erheblicheEinschraenkung := .nein, andererGrund := .ja } = .ja ∧
    unzumutbar { alterMonate := 600, dauerhaft := .ja, sehenTaubblind := false,
                 erheblicheEinschraenkung := .nein, andererGrund := .offen } = .offen := by
  decide

/-- **Satz (Kleinkinder nicht ausgeschlossen):** Ausgewiesen (folgt aus der Definition `unzumutbarW`). Unter 36 Lebensmonaten greift die Aufzählung nicht; das Ergebnis hängt dann am
    anderen Grund und ist ohne Entscheidung offen, nie von vornherein „zumutbar“. -/
theorem kleinkind_nicht_ausgeschlossen (m : Mobilitaet) (ha : m.alterMonate < 36) (hd : m.dauerhaft = .ja) :
    unzumutbar m = m.andererGrund := by
  have : decide (36 ≤ m.alterMonate) = false := by simp; omega
  simp only [unzumutbar, unzumutbarW, this, hd]
  cases m.sehenTaubblind <;> cases m.erheblicheEinschraenkung <;> cases m.andererGrund <;> rfl

/-- **Satz (Aufzählung genügt, Sehbehinderung):** Ausgewiesen (folgt aus der Definition `unzumutbarW`). Ab dem vollendeten 36. Lebensmonat
    ergibt eine dauerhafte Einschränkung mit hochgradiger Sehbehinderung, Blindheit oder Taubblindheit nach lit b oder d
    „unzumutbar“, gleich wie die übrigen Wertungen beurteilt sind. -/
theorem liste_genuegt_sehen (m : Mobilitaet) (ha : 36 ≤ m.alterMonate) (hd : m.dauerhaft = .ja)
    (hs : m.sehenTaubblind = true) : unzumutbar m = .ja := by
  have : decide (36 ≤ m.alterMonate) = true := by simpa using ha
  simp only [unzumutbar, unzumutbarW, this, hd, hs]
  cases m.erheblicheEinschraenkung <;> cases m.andererGrund <;> rfl

/-- Beispiel zu `liste_genuegt_sehen`: Ein Blinder mit 600 Lebensmonaten und dauerhafter Einschränkung, bei dem die übrigen Wertungen
    gegen die Unzumutbarkeit ausfallen (keine erhebliche Einschränkung, kein anderer Grund), erhält trotzdem „unzumutbar“. -/
example : unzumutbar { alterMonate := 600, dauerhaft := .ja, sehenTaubblind := true,
                       erheblicheEinschraenkung := .nein, andererGrund := .nein } = .ja := by decide

/-- **Grenze beidseitig:** Ein blindes Kind mit dauerhafter Einschränkung: mit 35 Lebensmonaten offen (Aufzählung greift nicht,
    anderer Grund nicht entschieden), mit 36 Lebensmonaten unzumutbar. -/
theorem blind_36_monate :
    unzumutbar { alterMonate := 35, dauerhaft := .ja, sehenTaubblind := true,
                 erheblicheEinschraenkung := .offen, andererGrund := .offen } = .offen ∧
    unzumutbar { alterMonate := 36, dauerhaft := .ja, sehenTaubblind := true,
                 erheblicheEinschraenkung := .offen, andererGrund := .offen } = .ja := by
  decide

/-- **Satz (Schnittstelle, `unzumutbar`):** Bei festen Tatsachen (Alter, Eintragung nach lit b oder d) ist die Wertung monoton und
    exakt im Tripel der Wertungen (dauerhaft, erhebliche Einschränkung, anderer Grund); jede Wertung kommt einmal vor. -/
theorem unzumutbar_monoton_exakt (ab36 sehen : Bool) :
    Monoton (unzumutbarW ab36 sehen) ∧ Exakt (unzumutbarW ab36 sehen) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨d, e, a⟩ ⟨d', e', a'⟩ ⟨hd, he, ha⟩
    exact Wertung.und_mono hd (Wertung.oder_mono (Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.oder_mono (Wertung.verfeinert_refl _) he)) ha)
  · have hW : ∀ w : Wertung, Verfeinerbar.Verfeinert w w := Wertung.verfeinert_refl
    have hP : ∀ q : Wertung × Wertung, Verfeinerbar.Verfeinert q q := fun q => ⟨hW q.1, hW q.2⟩
    have hF : Exakt (fun w : Wertung => Wertung.und (Wertung.ofBool ab36) (Wertung.oder (Wertung.ofBool sehen) w)) :=
      Exakt.ofBool_und ab36 (Exakt.ofBool_oder sehen exakt_wertung)
    have hG : Exakt (fun q : Wertung × Wertung =>
        Wertung.oder (Wertung.und (Wertung.ofBool ab36) (Wertung.oder (Wertung.ofBool sehen) q.1)) q.2) :=
      Exakt.prod_oder (f := fun w : Wertung => Wertung.und (Wertung.ofBool ab36) (Wertung.oder (Wertung.ofBool sehen) w))
        (g := fun w : Wertung => w) hW hW hF exakt_wertung
    exact Exakt.prod_und (f := fun w : Wertung => w) (g := fun q : Wertung × Wertung =>
        Wertung.oder (Wertung.und (Wertung.ofBool ab36) (Wertung.oder (Wertung.ofBool sehen) q.1)) q.2) hW hP exakt_wertung hG

/-! ## Parkausweis (§ 3 der Verordnung, § 43 Abs 1a BBG) -/

/-- § 3 Abs 1 der Verordnung: Der Parkausweis ist bei gültigem Pass mit der Eintragung nach Z 3 auszustellen („ist ihm/ihr ein
    Parkausweis auszustellen“); `true` heißt: Ausstellung angeordnet. `eintragungZ3` ist die Tatsache, dass der Pass die Eintragung
    trägt (die Behörde hat die Wertung `unzumutbar` zuvor entschieden; sie ist nicht die Wertung selbst und wird hier nicht aus
    `unzumutbar` abgeleitet); die ältere Eintragung „wegen dauernder Gesundheitsschädigung oder Blindheit“ ist ihr nach § 3 Abs 1
    Satz 2 gleichgehalten (Eingabe). `false` heißt nicht, dass es keinen Parkausweis gibt: Dass ohne Pass und Eintragung keiner
    besteht, ist eine Lesart, die auf § 43 Abs 1a BBG beruht; § 29b StVO steht in `StVO.Behindertenausweis`. -/
def parkausweis (passGueltig eintragungZ3 : Bool) : Bool := passGueltig && eintragungZ3

/-- § 43 Abs 1a BBG: Der Inhaber eines Parkausweises hat ihn abzuliefern, wenn die Eintragung oder ein gültiger Pass nicht mehr vorliegt.
    `eintragungZ3` ist wie bei `parkausweis` die Tatsache, dass der Pass die Eintragung trägt. **Lesart:**
    Die gleichgehaltene ältere Eintragung zählt auch hier. -/
def abzuliefern (passGueltig eintragungZ3 : Bool) : Bool := !passGueltig || !eintragungZ3

/-- Ausgewiesen (folgt aus den Definitionen): Für den Inhaber eines Parkausweises gilt in jeder Lage genau eines: Der Ausweis
    steht ihm nach § 3 Abs 1 der Verordnung zu, oder er ist nach § 43 Abs 1a BBG abzuliefern. Die Pflicht zur Ablieferung trifft
    nur den Inhaber; wer keinen Parkausweis hat, hat nichts abzuliefern (das Modell prüft das nicht). -/
theorem parkausweis_oder_abliefern (p e : Bool) : abzuliefern p e = !parkausweis p e := by
  cases p <;> cases e <;> rfl

/-- Beispiele: gültiger Pass mit Eintragung: Parkausweis; Pass abgelaufen oder Eintragung weggefallen: abliefern. -/
example : parkausweis true true = true ∧ abzuliefern true true = false ∧ abzuliefern false true = true ∧
    abzuliefern true false = true := by decide

end AustrianLawLean.BBG.Zusatzeintragungen
