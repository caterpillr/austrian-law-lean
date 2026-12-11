import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Zusatzeintragungen im Behindertenpass und Parkausweis (Verordnung BGBl. II Nr. 495/2013, §§ 43 Abs 1a, 48 BBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Verordnung über die Ausstellung von Behindertenpässen und von
Parkausweisen, BGBl. II Nr. 495/2013, Gesetzesnummer 20008748: § 1 (`NOR40186879`, seit 22. 9. 2016), § 3 (`NOR40160413`, seit
1. 1. 2014). Bundesbehindertengesetz (BBG), Gesetzesnummer 10008713: § 43 (`NOR40263949`, seit 19. 7. 2024), § 48
(`NOR12108190`, seit 1. 1. 1994).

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
* **VwGH Ra 2016/11/0018, 21. 4. 2016 (`ECLI:AT:VWGH:2016:RA2016110018.L02`)**, wiederholt in Ra 2016/11/0137: Zur Inkontinenz
  bedürfe es eines Gutachtens, „sofern nicht die Unzumutbarkeit der Benützung öffentlicher Verkehrsmittel auf Grund der Art und der
  Schwere der Gesundheitsschädigung auf der Hand liegt“; dem stehe die Verordnung „und die dort - demonstrative („insbesondere“) -
  Aufzählung solcher Fälle, in denen die Feststellung der genannten Unzumutbarkeit gerechtfertigt erscheint, nicht entgegen“.
  **Rechtsprechungssatz** `aufzaehlung_demonstrativ`: Wer keinen der aufgezählten Fälle erfüllt, ist nicht schon deshalb
  „zumutbar“; das Ergebnis hängt dann an der Wertung `andererGrund`.
* **VwGH Ra 2016/11/0018, 21. 4. 2016 (`ECLI:AT:VWGH:2016:RA2016110018.L03`):** Bei einer Durchfallerkrankung „mit häufigem und
  imperativem Stuhlgang“ sei es „geradezu offenkundig und bedarf keiner weiteren Erörterung, dass die Benützung öffentlicher
  Verkehrsmittel bei diesem Krankheitsbild unzumutbar ist“. Anwendung in `inkontinenz_ausserhalb_der_liste`.
* **VwGH Ra 2017/11/0008, 17. 2. 2017 (`ECLI:AT:VWGH:2017:RA2017110008.L01`):** Aus Rollator und hinkendem Gangbild kurz nach einer
  Operation sei „nicht zwingend abzuleiten“, dass der Zusatzvermerk zu erteilen gewesen wäre, „weil es, wie sich schon aus der
  Bezeichnung ergibt, auf die Dauerhaftigkeit der Mobilitätseinschränkung ankommt“. **Rechtsprechungssatz**
  `nicht_dauerhaft_nie`: Steht fest, dass die Einschränkung nicht dauerhaft ist, ist die Eintragung ausgeschlossen, auch wenn ein
  Fall der Aufzählung vorliegt.
* **VwGH Ra 2016/11/0158, 30. 11. 2016 (`ECLI:AT:VWGH:2016:RA2016110158.L01`):** Bei der Beurteilung sei „von üblicherweise und
  typischerweise zu erwartenden Beeinträchtigungen aufgrund des Gesundheitszustands des Betreffenden auszugehen“. Im Modell Teil
  der Wertungen.
* Zu § 48 BBG und zu § 1 Abs 4 Z 1 lit c und Z 2 lit a und b der Verordnung wurde in diesen Treffern keine Entscheidung gefunden.

## Befunde

* **Die Kinderregel für Hörbehinderte sagt nicht, für welche Eintragung sie gilt (`kinderregel_drei_lesarten`):** Für ein
  achtjähriges Kind mit 80 vH nach Position 12.02.01 ergeben die drei möglichen Lesarten drei verschiedene Eintragungen:
  „gehörlos“ (Kinderregel nur für „schwer hörbehindert“), „schwer hörbehindert“ (nur für „gehörlos“) und keine (für beide). Ab dem
  vollendeten 14. Lebensjahr gehen alle Lesarten gleich aus (`ab_vierzehn_gleich`). **Grenzen beidseitig**
  (`hoeren_altersgrenzen`, `kinderschwelle_grenzen`): 9 und 10 Jahre, 13 und 14 Jahre; 89 und 90 vH, 79 und 80 vH.
* **Die Verordnung deckt § 48 BBG bis auf eine Gruppe (`fahrpreis_luecke_genau`, `fahrpreis_luecke_umkehr`):** Wer zum Kreis des § 48 gehört, bekommt die
  Eintragung „Fahrpreisermäßigung“, außer genau dann, wenn er erhöhte Familienbeihilfe wegen voraussichtlich dauernder
  Selbsterhaltungsunfähigkeit bezieht, unter 70 vH liegt und kein Pflegegeld bezieht: § 48 Z 1 nennt die
  Selbsterhaltungsunfähigkeit, die Verordnung nur 70 vH oder Pflegegeld (Befund nach dem Wortlaut; ob die Vereinbarungen mit den
  Verkehrsunternehmen das ausgleichen, ist nicht modelliert).
* **Unzumutbarkeit: Aufzählung genügt, ist aber nicht abschließend (`liste_genuegt`, `aufzaehlung_demonstrativ`):** Ein
  aufgezählter Fall mit dauerhafter Einschränkung ab 36 Lebensmonaten ergibt „unzumutbar“; außerhalb der Aufzählung ist offen,
  nicht „zumutbar“. Unter 36 Monaten greift die Aufzählung nicht, ein Kleinkind ist aber nicht ausgeschlossen
  (`kleinkind_nicht_ausgeschlossen`). **Grenze beidseitig** (`blind_36_monate`): Ein blindes Kind mit 35 Monaten fällt nicht unter
  die Aufzählung (offen), mit 36 Monaten schon (unzumutbar). Die Wertung ist monoton und exakt (`unzumutbar_monoton_exakt`).
* **Parkausweis und Ablieferung schließen aneinander an (`parkausweis_oder_abliefern`, ausgewiesen):** Ein Parkausweis steht nach § 3 Abs 1
  der Verordnung genau dann zu, wenn ein gültiger Pass mit der Eintragung nach Z 3 vorliegt; fehlt eines davon, ist er nach § 43
  Abs 1a BBG abzuliefern (für den Inhaber eines Parkausweises).
* **Begleitperson: die Altersgruppen schließen ohne Lücke an (`begleitperson_altersgrenze`):** Bis zum vollendeten 6. Lebensjahr
  zählt nur die dauernde Überwachung schwerst behinderter Kinder, ab dann nur die ständige Hilfe einer zweiten Person (Lesart:
  Die Aufzählung in Z 2 lit a ist abschließend, sie hat kein „insbesondere“).

## Nicht modelliert

* Z 1 lit a (Rollstuhl, Voraussetzungen des § 4a BPGG), b und d (blind, taubblind) als eigene Prüfung: Sie sind Eingaben.
  Z 1 lit e, f, j bis l und Z 2 lit c (Cochlea-Implantat, Epilepsie, Osteosynthese, Orthese, Prothese, Assistenzhund).
* Die Anlage der Einschätzungsverordnung: welche Erkrankung zu Abschnitt 07, 09 oder 13 gehört, gibt der Aufrufer an. Die Werte
  sind die festgestellten Grade der jeweiligen Position, nicht der Gesamtgrad.
* § 1 Abs 5 (Gutachten), Abs 6 (Piktogramme); § 29b StVO selbst (Berechtigungen des Parkausweises), Form des Parkausweises
  (§ 3 Abs 2 und 3), Einziehung nach § 29b Abs 1a StVO; der Inhalt der Vereinbarungen nach § 48 BBG und das Bundesfinanzgesetz.
* In § 48 Z 3 und 4 die Minderung der Erwerbsfähigkeit nach den jeweiligen Gesetzen: Das Modell führt nur einen Prozentsatz
  (`Fahrpreislage.grad`) für Grad der Behinderung und Minderung der Erwerbsfähigkeit.

Keine Rechtsauskunft. Siehe README.
-/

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

/-- lit c: die Eintragung nach dem Grad `grad` (in vH) der Position für das Hörvermögen. „gehörlos“ geht vor. -/
def hoereintragung (l : KinderLesart) (g : Hoergrundlage) (alterJahre grad : Nat) : Hoereintragung :=
  if schwelleGehoerlos l g alterJahre ≤ grad then .gehoerlos
  else if schwelleSchwer l g alterJahre ≤ grad then .schwerHoerbehindert
  else .keine

/-- **Befund (drei Lesarten, drei Ergebnisse):** Ein achtjähriges Kind mit 80 vH nach Position 12.02.01 ist „gehörlos“, wenn die
    Kinderregel nur „schwer hörbehindert“ betrifft, „schwer hörbehindert“, wenn sie nur „gehörlos“ betrifft, und bekommt keine
    Eintragung, wenn sie beide betrifft. -/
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
    „gehörlos“ (80); mit 60 vH ist ein Jugendlicher mit 13 Jahren ohne Eintragung (80), mit 14 Jahren „schwer hörbehindert“ (50).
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

/-- **Grenzen beidseitig (Kinderschwellen, Lesart „beide“):** Mit 9 Jahren sind 89 vH keine Eintragung, 90 vH „gehörlos“; mit
    13 Jahren 79 vH keine Eintragung, 80 vH „gehörlos“. -/
theorem kinderschwelle_grenzen :
    hoereintragung .beide .einschaetzungsverordnung 9 89 = .keine ∧
    hoereintragung .beide .einschaetzungsverordnung 9 90 = .gehoerlos ∧
    hoereintragung .beide .einschaetzungsverordnung 13 79 = .keine ∧
    hoereintragung .beide .einschaetzungsverordnung 13 80 = .gehoerlos := by
  decide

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
  /-- Eine andere Erkrankung: keine der drei Eintragungen. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Eintragung nach lit g, h oder i. -/
inductive Diaeteintragung where
  | litG
  | litH
  | litI
  deriving DecidableEq, Repr

/-- lit g bis i: Eintragung ab einem für diese Erkrankung festgestellten Grad von mindestens 20 vH. Eine andere Erkrankung ergibt
    keine dieser drei Eintragungen (`none`). Die Zuordnung zu `abschnitt07_09_13` ist eine Eingabe. -/
def diaet (e : Diaeterkrankung) (grad : Nat) : Option Diaeteintragung :=
  if grad < 20 then none
  else match e with
    | .tbcZuckerZoeliakieAids | .stoffwechselGleichgehalten => some .litG
    | .galleLeberNiere => some .litH
    | .abschnitt07_09_13 => some .litI
    | .andere => none

/-- **Grenze beidseitig:** Zuckerkrankheit mit 19 vH keine Eintragung, mit 20 vH lit g; Phenylketonurie wie Zöliakie; Leber mit
    20 vH lit h; Malignom des Verdauungstraktes mit 20 vH lit i. -/
theorem diaet_grenze :
    diaet .tbcZuckerZoeliakieAids 19 = none ∧ diaet .tbcZuckerZoeliakieAids 20 = some .litG ∧
    diaet .stoffwechselGleichgehalten 20 = some .litG ∧ diaet .galleLeberNiere 20 = some .litH ∧
    diaet .abschnitt07_09_13 20 = some .litI ∧ diaet .andere 100 = none := by
  decide

/-- **Satz:** Jede der drei Eintragungen setzt mindestens 20 vH voraus. -/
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
  /-- Dritter bis fünfter Spiegelstrich (ab dem vollendeten 6. Lebensjahr): ständige Hilfe einer zweiten Person zur Fortbewegung,
      deutliche Entwicklungsverzögerung oder ausgeprägte Verhaltensveränderungen, kognitive Einschränkungen mit ständigem
      Hilfebedarf (Wertung). -/
  staendigeHilfe : Wertung
  /-- Sechster Spiegelstrich (bis zum vollendeten 6. Lebensjahr): schwerst behindert, muss dauernd überwacht werden (Wertung). -/
  dauerndUeberwacht : Wertung
  deriving DecidableEq, Repr

/-- Z 2 lit a. Die ersten beiden Spiegelstriche sind Tatsachen und gehen vor. Sonst zählt nach dem Alter genau eine der beiden
    Wertungen. **Lesart:** Die Aufzählung ist abschließend (anders als Z 3 hat sie kein „insbesondere“). -/
def begleitperson (l : Begleitlage) : Wertung :=
  if l.eintragungRollstuhl || l.eintragungSehenTaubblind then .ja
  else if 6 ≤ l.alterJahre then l.staendigeHilfe
  else l.dauerndUeberwacht

/-- **Grenze beidseitig:** Ein Kind, das ständig Hilfe braucht, aber nicht dauernd überwacht werden muss, bekommt die Eintragung
    mit 5 Jahren nicht und mit 6 Jahren schon; umgekehrt ein dauernd zu überwachendes Kind ohne Hilfebedarf mit 5 Jahren schon und
    mit 6 nicht. Mit einer Eintragung nach Z 1 lit b kommt es auf das Alter nicht an. -/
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

/-- § 1 Abs 4 Z 2 lit b der Verordnung: Personenkreis des § 48 und mindestens 70 vH oder Pflegegeld bzw. vergleichbare Leistung. -/
def fahrpreisEintragung (l : Fahrpreislage) : Bool :=
  kreis48 l && (decide (70 ≤ l.grad) || l.pflegegeld)

/-- **Satz (die Lücke, genau):** Wer zum Kreis des § 48 gehört und die Eintragung nicht bekommt, bezieht erhöhte Familienbeihilfe
    mit festgestellter Selbsterhaltungsunfähigkeit, liegt unter 70 vH und bezieht kein Pflegegeld. -/
theorem fahrpreis_luecke_genau (l : Fahrpreislage) (hk : kreis48 l = true) (he : fahrpreisEintragung l = false) :
    l.erhoehteFamilienbeihilfe = true ∧ l.selbsterhaltungsunfaehig = true ∧ l.grad < 70 ∧ l.pflegegeld = false := by
  obtain ⟨g, fb, se, pg, vr, vl, bg⟩ := l
  simp only [fahrpreisEintragung, kreis48] at hk he ⊢
  by_cases h70 : 70 ≤ g
  · simp [h70] at hk he
    cases pg <;> simp_all
  · cases fb <;> cases se <;> cases pg <;> cases vr <;> cases vl <;> cases bg <;> simp_all <;> omega

/-- **Satz (die Lücke, Umkehrung):** Wer erhöhte Familienbeihilfe mit festgestellter Selbsterhaltungsunfähigkeit bezieht, unter
    70 vH liegt und kein Pflegegeld bezieht, gehört zum Kreis des § 48 und bekommt die Eintragung nicht. Mit
    `fahrpreis_luecke_genau` zusammen: Die Lücke ist genau diese Gruppe. -/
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
    50 vH, kein Pflegegeld: im Kreis des § 48, aber keine Eintragung; mit 70 vH oder mit Pflegegeld schon. Ein begünstigter
    Behinderter mit 60 vH gehört nicht zum Kreis. -/
theorem fahrpreis_beispiele :
    let l := lueckenlage
    kreis48 l = true ∧ fahrpreisEintragung l = false ∧
    fahrpreisEintragung { l with grad := 70 } = true ∧ fahrpreisEintragung { l with pflegegeld := true } = true ∧
    kreis48 { l with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 60 } = false ∧
    kreis48 { l with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 70 } = true := by
  decide

/-- **Grenze beidseitig (70 vH):** Ein begünstigter Behinderter mit 69 vH gehört nicht zum Kreis des § 48, mit 70 vH bekommt er die
    Eintragung; in der Lage der Lücke ergeben 69 vH keine Eintragung, 70 vH schon. -/
theorem fahrpreis_grenze_siebzig :
    kreis48 { lueckenlage with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 69 } = false ∧
    fahrpreisEintragung { lueckenlage with erhoehteFamilienbeihilfe := false, beguenstigt := true, grad := 70 } = true ∧
    fahrpreisEintragung { lueckenlage with grad := 69 } = false ∧ fahrpreisEintragung { lueckenlage with grad := 70 } = true := by
  decide

/-- **Satz:** Die Eintragung setzt den Kreis des § 48 voraus; sie geht nie darüber hinaus. -/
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
      (Tatsache: die Voraussetzungen jener Eintragungen sind erfüllt; anders als in Z 2 lit a verlangt Z 3 nicht, dass die
      Eintragung schon besteht). -/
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

/-- **Satz (Aufzählung genügt):** Ab dem vollendeten 36. Lebensmonat ergibt eine dauerhafte, erhebliche Einschränkung „unzumutbar“,
    gleich wie der andere Grund beurteilt ist. -/
theorem liste_genuegt (m : Mobilitaet) (ha : 36 ≤ m.alterMonate) (hd : m.dauerhaft = .ja)
    (he : m.erheblicheEinschraenkung = .ja) : unzumutbar m = .ja := by
  have : decide (36 ≤ m.alterMonate) = true := by simpa using ha
  simp only [unzumutbar, unzumutbarW, this, hd, he]
  cases m.sehenTaubblind <;> cases m.andererGrund <;> rfl

/-- **Rechtsprechungssatz (VwGH Ra 2017/11/0008):** Steht fest, dass die Einschränkung nicht dauerhaft ist, ist die Eintragung
    ausgeschlossen, auch bei einem Fall der Aufzählung. -/
theorem nicht_dauerhaft_nie (m : Mobilitaet) (h : m.dauerhaft = .nein) : unzumutbar m = .nein := by
  simp [unzumutbar, unzumutbarW, h, Wertung.und]

/-- **Rechtsprechungssatz (VwGH Ra 2016/11/0018, Aufzählung demonstrativ):** Liegt kein Fall der Aufzählung vor, ist die Benützung
    nicht schon deshalb zumutbar: Bei dauerhafter Einschränkung entscheidet der andere Grund, und ohne Entscheidung ist das
    Ergebnis offen. -/
theorem aufzaehlung_demonstrativ (m : Mobilitaet) (hd : m.dauerhaft = .ja) (hs : m.sehenTaubblind = false)
    (he : m.erheblicheEinschraenkung = .nein) : unzumutbar m = m.andererGrund := by
  simp only [unzumutbar, unzumutbarW, hd, hs, he]
  cases decide (36 ≤ m.alterMonate) <;> cases m.andererGrund <;> rfl

/-- **Beispiel (Anwendung von VwGH Ra 2016/11/0018 L03):** Eine dauerhafte schwere Durchfallerkrankung fällt unter keinen
    Spiegelstrich; wertet die Behörde sie als anderen Grund, ist die Benützung unzumutbar. -/
theorem inkontinenz_ausserhalb_der_liste :
    unzumutbar { alterMonate := 600, dauerhaft := .ja, sehenTaubblind := false,
                 erheblicheEinschraenkung := .nein, andererGrund := .ja } = .ja ∧
    unzumutbar { alterMonate := 600, dauerhaft := .ja, sehenTaubblind := false,
                 erheblicheEinschraenkung := .nein, andererGrund := .offen } = .offen := by
  decide

/-- **Satz (Kleinkinder nicht ausgeschlossen):** Unter 36 Lebensmonaten greift die Aufzählung nicht; das Ergebnis hängt dann am
    anderen Grund und ist ohne Entscheidung offen, nie von vornherein „zumutbar“. -/
theorem kleinkind_nicht_ausgeschlossen (m : Mobilitaet) (ha : m.alterMonate < 36) (hd : m.dauerhaft = .ja) :
    unzumutbar m = m.andererGrund := by
  have : decide (36 ≤ m.alterMonate) = false := by simp; omega
  simp only [unzumutbar, unzumutbarW, this, hd]
  cases m.sehenTaubblind <;> cases m.erheblicheEinschraenkung <;> cases m.andererGrund <;> rfl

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

/-- § 3 Abs 1 der Verordnung: Parkausweis bei gültigem Pass mit der Eintragung nach Z 3 (`eintragungZ3`; die ältere Eintragung
    „wegen dauernder Gesundheitsschädigung oder Blindheit“ ist ihr nach § 3 Abs 1 Satz 2 gleichgehalten, Eingabe). -/
def parkausweis (passGueltig eintragungZ3 : Bool) : Bool := passGueltig && eintragungZ3

/-- § 43 Abs 1a BBG: Der Inhaber eines Parkausweises hat ihn abzuliefern, wenn die Eintragung oder ein gültiger Pass nicht mehr vorliegt. **Lesart:**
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
