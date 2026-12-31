import AustrianLawLean.ForstG.Wiederbewaldung
import AustrianLawLean.Grundlagen.Datum

/-!
# Forstgesetz 1975: Waldbegriff und Neubewaldung (§§ 1a, 4)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975: § 1a (`NOR40256546`), § 4 (`NOR40054054`). **Geltungsbeginn:** § 1a seit 1. Juni 2002 (§ 179 Abs 5a, BGBl. I Nr. 59/2002); § 4 (Aufforstung nach zehn Jahren, Ersatz- und geförderte Aufforstung) seit 1. Jänner 1976, die Naturverjüngung mit der Höhe von 3 m seit 1. Juni 2002. Für frühere Stichtage gibt `neubewaldungUnterliegt` `none`. Die Liste der Bestimmungen des Gesetzes in der Fassung vom
1. Jänner 2030 (`--datum 2030-01-01`) trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 1a Abs 1 ForstG:** „Wald im Sinne dieses Bundesgesetzes sind mit Holzgewächsen der im Anhang oder in der Verordnung gemäß Abs. 1a angeführten Arten (forstlicher Bewuchs) bestockte Grundflächen, soweit die Bestockung
  mindestens eine Fläche von 1 000 m 2 und eine durchschnittliche Breite von 10 m erreicht.“
* **§ 1a Abs 4 lit a ForstG:** „Nicht als Wald im Sinne des Abs. 1 gelten a) unbeschadet anderer Bestimmungen dieses Bundesgesetzes Grundflächen, die anders als forstlich genutzt werden und deren Bewuchs mit einem Alter von
  wenigstens 60 Jahren eine Überschirmung von drei Zehntel nicht erreicht hat, […]“
* **§ 1a Abs 5 Satz 1 ForstG:** „Nicht als Wald im Sinne des Abs. 1 gelten auch Flächen, die im Kurzumtrieb mit einer Umtriebszeit bis zu 30 Jahren genutzt werden, sowie Forstgärten, Forstsamenplantagen, Christbaumkulturen und
  Agroforstflächen wie Mehrnutzenhecken oder Plantagen von Holzgewächsen zum Zwecke der Gewinnung von Früchten wie Walnuß oder Edelkastanie, soweit sie nicht auf Waldboden angelegt wurden und ihre Inhaber die beabsichtigte
  Betriebsform der Behörde binnen 10 Jahren nach Durchführung der Aufforstung oder Errichtung dieser Anlagen gemeldet haben. Erfolgt eine solche Meldung nicht, findet § 4 Anwendung.“
* **§ 1a Abs 7 ForstG:** „Wald, dessen Bewuchs eine Überschirmung von weniger als drei Zehnteln aufweist, wird als Räumde, Waldboden ohne jeglichen Bewuchs als Kahlfläche bezeichnet.“
* **§ 4 Abs 1 ForstG:** „Grundflächen, die bisher nicht Wald waren, unterliegen den Bestimmungen dieses Bundesgesetzes im Fall 1. der Aufforstung (Saat oder Pflanzung) nach Ablauf von zehn Jahren ab der Durchführung, 2. der
  Naturverjüngung nach Erreichen einer Überschirmung von fünf Zehnteln ihrer Fläche mit einem Bewuchs von wenigstens 3 m Höhe. Die Bestimmungen des IV. Abschnittes sind jedoch bereits ab dem Vorhandensein des Bewuchses anzuwenden.“
* **§ 4 Abs 2 und 3 ForstG:** „Grundflächen, auf denen eine Ersatzaufforstung (§ 18 Abs. 2) durchgeführt wurde, gelten ab Sicherung der Kultur im Sinne des § 13 Abs. 8 als Wald.“ „Grundflächen, zu deren Aufforstung Förderungsmittel
  gemäß den Bestimmungen des X. Abschnittes gewährt wurden, gelten mit dem Zeitpunkt der Auszahlung der Förderungsmittel als Waldboden; im Falle von Aufforstungen in Hochlagen, das ist die Zone innerhalb von 500 Höhenmetern unterhalb der
  natürlichen Baumgrenze, gilt dies jedoch erst ab Sicherung der Kultur im Sinne des § 13 Abs. 8.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ForstG 1975 §1a" --gericht Vwgh --text` (60 Treffer, die ersten zehn gelesen).
* **VwGH Ro 2014/10/0047 (21. 12. 2016), Rechtssatz J01 (Stammrechtssatz, GRS wie 2011/10/0088):** „Bei einer Feststellungsfläche, die im unmittelbaren räumlichen Zusammenhang mit Wald steht, der an die Feststellungsfläche angrenzt, kommt es
  gerade nicht darauf an, ob die Feststellungsfläche selbst das erforderliche Mindestmaß iSd § 1a ForstG 1975 aufweist oder nicht; vielmehr ist die unmittelbar räumlich zusammenhängende Bestockung auf angrenzenden Grundstücken in die
  Beurteilung mit einzubeziehen“. Im Modell: Die Fläche des Mindestmaßes ist die der unmittelbar zusammenhängenden Bestockung samt der angrenzenden Waldfläche (`mindestmassErreicht`, Eingabe `angrenzendeWaldflaecheM2`).
  Dieselbe Aussage in VwGH Ra 2021/10/0172 (24. 3. 2022), Rechtssatz L01 (Parteistellung des Eigentümers einer angrenzenden Waldfläche).

## Modellannahmen

* **Mindestmaß:** Fläche der Bestockung samt unmittelbar angrenzender Waldbestockung mindestens 1 000 m², durchschnittliche Breite mindestens 10 m; die Breite wird als Eingabe in Metern genommen (Zehntelmeter nicht), ein Wert von
  genau 10 m erfüllt das Mindestmaß („mindestens“). Die Breite der Gesamtbestockung ist Eingabe.
* **Ausnahmen (Abs 4 und 5):** Nur zwei Ausnahmen haben eine Rechenregel (Abs 4 lit a: Überschirmung unter 30 % bei Bewuchs von mindestens 60 Jahren und anderer als forstlicher Nutzung; Abs 5: Kurzumtrieb mit Umtriebszeit bis 30 Jahre, nicht auf Waldboden
  angelegt und fristgerecht gemeldet); die übrigen (parkmäßig, Strauchflächen, Baumreihen, Grenzflächen) sind Eingaben (`Ausnahme`). Die Klammer „unbeschadet anderer Bestimmungen dieses Bundesgesetzes“ in lit a ist nicht modelliert.
* **Aufforstung (§ 4 Abs 1 Z 1):** „nach Ablauf von zehn Jahren ab der Durchführung“: Der Tag der Durchführung plus zehn Jahre (Klemmregel) ist das Ende der Zehnjahresfrist, die Grundfläche unterliegt dem Gesetz vom Tag danach (`neubewaldungUnterliegt`); die
  Rechnung folgt § 902 Abs 2 ABGB, angewandt auf eine materiellrechtliche Frist (Analogie, VfGH A5/68 und VwGH 92/12/0190, siehe `Landesverfassung.Aufloesung`; keine Verschiebung nach § 33 Abs 2 AVG). Ob die Zehnjahresdauer
  als Dauerzustand schon am zehnten Jahrestag erfüllt wäre (VwGH 95/08/0240), ist offen; die Gegenlesart steht in `ForstG.Waldboden`.
* **Naturverjüngung (Z 2):** Überschirmung in Prozent (fünf Zehntel sind 50 %) und Höhe in Zentimetern (3 m sind 300 cm); die Höhe kann für bestimmte Baumarten durch Verordnung abweichend festgelegt werden (Abs 1a): Eingabe `mindesthoehe`.
* **Ab dem Vorhandensein des Bewuchses (Abs 1 Satz 2):** Die Bestimmungen des IV. Abschnitts (Waldschutz, §§ 43 bis 66, nicht modelliert) gelten schon vorher; hier nicht.

## Befunde

* **Mindestmaß 1 000 m² und 10 m (`mindestmass_grenzen`):** 1 000 m² und 10 m genügen, 999 m² oder 9 m nicht. Mit angrenzendem Wald kann auch eine kleine Fläche Wald sein, die für sich zu klein wäre (`angrenzender_wald_hilft`, VwGH Ro 2014/10/0047).
* **Die Ausnahmen sind Gründe, nicht Wald (`waldeigenschaft` mit `Waldeigenschaft.keinWald`):** Ist eine Ausnahme des Abs 4 oder 5 gegeben, ist die Fläche kein Wald, auch wenn das Mindestmaß erreicht ist (`ausnahme_geht_vor`).
* **Eine Aufforstung unterliegt nach zehn Jahren dem Forstgesetz (`aufforstung_nach_zehn_jahren`):** Eine Aufforstung vom 15. April 2020 unterliegt dem Forstgesetz ab 16. April 2030, nicht am 15. April 2030 (die Bestimmungen des IV. Abschnitts gelten schon ab dem
  Vorhandensein des Bewuchses, § 4 Abs 1 Satz 2, nicht modelliert); ohne Meldung der Betriebsform (Kurzumtrieb, Christbäume) gilt § 4, mit Meldung ist die Fläche kein Wald (`kurzumtrieb_gemeldet`).

## Nicht modelliert

* Die Verordnung nach Abs 1a (zusätzliche Arten), die Arten im Anhang, die Kampfzone des Waldes und Windschutzanlagen (§ 2), vorübergehend verminderte Bestockung und dauernd unbestockte Nebenflächen (Abs 2 und 3, siehe `ForstG.Waldboden`), Forstgärten
  und Forstsamenplantagen, Christbaumkulturen und Agroforstflächen im Einzelnen (Abs 5), die Bestimmungen der §§ 43 bis 46 (Abs 4 Schlusssatz, Abs 6).
* Das Verfahren der Feststellung der Waldeigenschaft (§ 5, siehe `ForstG.Feststellung`), Rodung (siehe `ForstG.Rodung`), Wiederbewaldung (siehe `ForstG.Wiederbewaldung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1a, 4 ForstG (Waldbegriff, Mindestgröße, Neubewaldung), VwGH Ro 2014/10/0047, Ra 2021/10/0172 | `mindestmass_grenzen`, `angrenzender_wald_hilft`, `angrenzend_mono`, `ausnahme_geht_vor`, `waldeigenschaft_beispiele`

namespace AustrianLawLean.ForstG.Wald

open AustrianLawLean.Grundlagen

/-- Die Ausnahmen des § 1a Abs 4 und 5 ForstG (Auswahl), die Eingaben sind. -/
inductive Ausnahme where
  /-- Abs 4 lit a: anders als forstlich genutzt, Bewuchs von mindestens 60 Jahren erreicht die Überschirmung von drei Zehnteln nicht. -/
  | andersGenutztOhneDichtenBewuchs
  /-- Abs 4 lit b: parkmäßiger Aufbau, überwiegend anderen als Zwecken der Waldwirtschaft dienend. -/
  | parkmaessig
  /-- Abs 4 lit c: forstlich nicht genutzte Strauchflächen (mit den im Wortlaut genannten Gegenausnahmen). -/
  | strauchflaeche
  /-- Abs 4 lit d: Baumreihen, soweit es sich nicht um Windschutzanlagen handelt. -/
  | baumreihe
  /-- Abs 4 lit e: Grenzflächen im Sinn des Staatsgrenzgesetzes. -/
  | grenzflaeche
  /-- Abs 5: Kurzumtrieb, Forstgärten, Christbaumkulturen und Agroforstflächen, nicht auf Waldboden angelegt, Betriebsform fristgerecht gemeldet. -/
  | kurzumtriebOderAgroforstGemeldet
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung der Waldeigenschaft nach § 1a. -/
inductive Waldeigenschaft where
  /-- Wald im Sinn des § 1a Abs 1. -/
  | wald
  /-- Kein Wald, weil das Mindestmaß (Fläche, Breite) oder der forstliche Bewuchs fehlt. -/
  | keinWaldMindestmassOderBewuchs
  /-- Kein Wald wegen einer Ausnahme des Abs 4 oder 5. -/
  | keinWald (grund : Ausnahme)
  deriving DecidableEq, Repr

/-- § 1a Abs 1 ForstG: Das Mindestmaß der Bestockung: mindestens 1 000 m² (samt unmittelbar angrenzender Waldbestockung, VwGH Ro 2014/10/0047) und eine durchschnittliche Breite von mindestens 10 m. -/
def mindestmassErreicht (eigeneFlaecheM2 angrenzendeWaldflaecheM2 durchschnittlicheBreiteM : Nat) : Bool :=
  decide (1000 ≤ eigeneFlaecheM2 + angrenzendeWaldflaecheM2) && decide (10 ≤ durchschnittlicheBreiteM)

/-- § 1a Abs 4 lit a ForstG: Die Ausnahme für anders als forstlich genutzte Flächen, deren Bewuchs mit einem Alter von wenigstens 60 Jahren eine Überschirmung von drei Zehnteln (30 %) nicht erreicht hat. -/
def ausnahmeLitA (andersAlsForstlichGenutzt : Bool) (bewuchsAlterJahre ueberschirmungProzent : Nat) : Bool :=
  andersAlsForstlichGenutzt && decide (60 ≤ bewuchsAlterJahre) && decide (ueberschirmungProzent < 30)

/-- § 1a Abs 5 ForstG: Die Ausnahme für Kurzumtrieb mit einer Umtriebszeit bis zu 30 Jahren: nicht auf Waldboden angelegt und die Betriebsform binnen zehn Jahren der Behörde gemeldet. Ohne Meldung findet § 4 Anwendung. -/
def ausnahmeKurzumtrieb (umtriebszeitJahre : Nat) (nichtAufWaldboden gemeldet : Bool) : Bool :=
  decide (umtriebszeitJahre ≤ 30) && nichtAufWaldboden && gemeldet

/-- § 1a Abs 1, 4 und 5 ForstG: Die Waldeigenschaft. Eine zutreffende Ausnahme geht vor; sonst entscheidet das Mindestmaß bei vorhandenem forstlichem Bewuchs. -/
def waldeigenschaft (forstlicherBewuchs : Bool) (eigeneFlaecheM2 angrenzendeWaldflaecheM2 breiteM : Nat) (ausnahme : Option Ausnahme) : Waldeigenschaft :=
  match ausnahme with
  | some a => .keinWald a
  | none =>
      if forstlicherBewuchs && mindestmassErreicht eigeneFlaecheM2 angrenzendeWaldflaecheM2 breiteM then .wald
      else .keinWaldMindestmassOderBewuchs

/-- Die Entstehung von Wald auf einer Fläche, die bisher nicht Wald war (§ 4). -/
inductive Entstehung where
  /-- Aufforstung (Saat oder Pflanzung) am angegebenen Tag der Durchführung (Abs 1 Z 1). -/
  | aufforstung (durchfuehrung : Datum)
  /-- Naturverjüngung: Überschirmung in Prozent, Höhe des Bewuchses in Zentimetern (Abs 1 Z 2). -/
  | naturverjuengung (ueberschirmungProzent hoeheCm : Nat)
  /-- Ersatzaufforstung nach § 18 Abs 2; Wald ab Sicherung der Kultur (Abs 2). -/
  | ersatzaufforstung (wachstumsperioden : Nat) (ausreichendePflanzenzahl keineGefaehrdung : Bool)
  /-- Aufforstung mit Förderungsmitteln: Waldboden ab Auszahlung, in Hochlagen erst ab Sicherung der Kultur (Abs 3). -/
  | gefoerderteAufforstung (ausgezahlt hochlage : Bool) (wachstumsperioden : Nat) (ausreichendePflanzenzahl keineGefaehrdung : Bool)
  deriving DecidableEq, Repr

/-- § 4 ForstG: Unterliegt die Grundfläche am Tag `heute` den Bestimmungen des Gesetzes? `mindesthoehe` ist die Höhe für die Naturverjüngung in Zentimetern (300, oder die für die Baumart festgelegte, Abs 1a).
    `none`: vor dem Geltungsbeginn (1. Jänner 1976; für die Naturverjüngung mit der Höhe von 3 m 1. Juni 2002). -/
def neubewaldungUnterliegt (e : Entstehung) (mindesthoeheCm : Nat) (heute : Datum) : Option Bool :=
  if Datum.lt heute (match e with | .naturverjuengung _ _ => ⟨2002, 6, 1⟩ | _ => ⟨1976, 1, 1⟩) then none else some <| match e with
  | .aufforstung d => Datum.lt (Datum.plusJahre d 10) heute
  | .naturverjuengung u h => decide (50 ≤ u) && decide (mindesthoeheCm ≤ h)
  | .ersatzaufforstung w p g => Wiederbewaldung.verjuengungGesichert w p g
  | .gefoerderteAufforstung ausgezahlt hochlage w p g =>
      ausgezahlt && (if hochlage then Wiederbewaldung.verjuengungGesichert w p g else true)

/-- Das Mindestmaß: 1 000 m² und 10 m genügen, 999 m² oder 9 m nicht (§ 1a Abs 1: „mindestens“). Beide Ausgänge kommen vor. -/
theorem mindestmass_grenzen :
    mindestmassErreicht 1000 0 10 = true ∧ mindestmassErreicht 999 0 10 = false ∧ mindestmassErreicht 1000 0 9 = false := by decide

/-- Mit angrenzendem Wald kann eine Fläche, die für sich zu klein ist, Wald sein (VwGH Ro 2014/10/0047): 400 m² eigene Fläche sind zu wenig, mit 700 m² angrenzender Waldfläche genügt es. -/
theorem angrenzender_wald_hilft :
    mindestmassErreicht 400 0 12 = false ∧ mindestmassErreicht 400 700 12 = true := by decide

/-- Eine größere angrenzende Waldfläche macht das Mindestmaß nie schwerer erreichbar (Monotonie von `≤`). -/
theorem angrenzend_mono (e a1 a2 b : Nat) (h : a1 ≤ a2) (m : mindestmassErreicht e a1 b = true) : mindestmassErreicht e a2 b = true := by
  unfold mindestmassErreicht at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- Eine zutreffende Ausnahme geht vor: Auch wenn das Mindestmaß erreicht ist, ist die Fläche dann kein Wald (§ 1a Abs 4 und 5; Definitionssatz, ausgewiesen: entfaltet `waldeigenschaft`). -/
theorem ausnahme_geht_vor (b : Bool) (e a w : Nat) (x : Ausnahme) : waldeigenschaft b e a w (some x) = .keinWald x := rfl

/-- Beispiele zur Waldeigenschaft: Bewuchs mit Mindestmaß ohne Ausnahme: Wald; zu schmal: kein Wald wegen Mindestmaß; Baumreihe: kein Wald wegen der Ausnahme. Alle drei Ausgänge kommen vor. -/
theorem waldeigenschaft_beispiele :
    waldeigenschaft true 2000 0 20 none = .wald ∧ waldeigenschaft true 2000 0 8 none = .keinWaldMindestmassOderBewuchs ∧
    waldeigenschaft true 2000 0 20 (some .baumreihe) = .keinWald .baumreihe ∧ waldeigenschaft false 2000 0 20 none = .keinWaldMindestmassOderBewuchs := by decide

/-- Beispiele zu den Ausnahmen: Lit a trifft bei anderer Nutzung, 60 Jahren Alter und 29 % Überschirmung zu, bei 30 % nicht und bei 59 Jahren nicht; Kurzumtrieb mit 30 Jahren, gemeldet und nicht auf Waldboden: Ausnahme, mit 31 Jahren oder ohne Meldung nicht. -/
theorem ausnahmen_grenzen :
    ausnahmeLitA true 60 29 = true ∧ ausnahmeLitA true 60 30 = false ∧ ausnahmeLitA true 59 29 = false ∧ ausnahmeLitA false 60 29 = false ∧
    ausnahmeKurzumtrieb 30 true true = true ∧ ausnahmeKurzumtrieb 31 true true = false ∧ ausnahmeKurzumtrieb 30 true false = false ∧ ausnahmeKurzumtrieb 30 false true = false := by decide

/-- Die Aufforstung vom 15. April 2020 unterliegt dem Gesetz erst nach Ablauf der zehn Jahre, also nicht am 15. April 2030, aber am 16. April 2030 (§ 4 Abs 1 Z 1). Beide Ausgänge kommen vor. -/
theorem aufforstung_nach_zehn_jahren :
    neubewaldungUnterliegt (.aufforstung ⟨2020, 4, 15⟩) 300 ⟨2030, 4, 15⟩ = some false ∧
    neubewaldungUnterliegt (.aufforstung ⟨2020, 4, 15⟩) 300 ⟨2030, 4, 16⟩ = some true := by decide

/-- Die Naturverjüngung unterliegt dem Gesetz mit mindestens 50 % Überschirmung und 3 m Höhe (§ 4 Abs 1 Z 2): 50 % und 300 cm genügen, 49 % oder 299 cm nicht; mit einer festgelegten Höhe von 250 cm genügen auch 250 cm (Abs 1a). -/
theorem naturverjuengung_grenzen :
    neubewaldungUnterliegt (.naturverjuengung 50 300) 300 ⟨2026, 12, 9⟩ = some true ∧ neubewaldungUnterliegt (.naturverjuengung 49 300) 300 ⟨2026, 12, 9⟩ = some false ∧
    neubewaldungUnterliegt (.naturverjuengung 50 299) 300 ⟨2026, 12, 9⟩ = some false ∧ neubewaldungUnterliegt (.naturverjuengung 50 250) 250 ⟨2026, 12, 9⟩ = some true := by decide

/-- Ersatzaufforstung und geförderte Aufforstung (§ 4 Abs 2 und 3): Eine Ersatzaufforstung ist Wald erst nach Sicherung (drei Wachstumsperioden); eine geförderte Aufforstung mit Auszahlung sofort, in Hochlagen erst nach Sicherung. -/
theorem ersatz_und_foerderung :
    neubewaldungUnterliegt (.ersatzaufforstung 2 true true) 300 ⟨2026, 12, 9⟩ = some false ∧ neubewaldungUnterliegt (.ersatzaufforstung 3 true true) 300 ⟨2026, 12, 9⟩ = some true ∧
    neubewaldungUnterliegt (.gefoerderteAufforstung true false 0 false false) 300 ⟨2026, 12, 9⟩ = some true ∧
    neubewaldungUnterliegt (.gefoerderteAufforstung true true 1 true true) 300 ⟨2026, 12, 9⟩ = some false ∧
    neubewaldungUnterliegt (.gefoerderteAufforstung true true 3 true true) 300 ⟨2026, 12, 9⟩ = some true ∧
    neubewaldungUnterliegt (.gefoerderteAufforstung false false 5 true true) 300 ⟨2026, 12, 9⟩ = some false := by decide

/-- Ein gemeldeter Kurzumtrieb mit Umtriebszeit bis 30 Jahren ist kein Wald; ohne Meldung findet § 4 Anwendung (§ 1a Abs 5): Mit Meldung trifft die Ausnahme zu, ohne Meldung nicht. -/
theorem kurzumtrieb_gemeldet :
    ausnahmeKurzumtrieb 20 true true = true ∧ ausnahmeKurzumtrieb 20 true false = false := by decide

end AustrianLawLean.ForstG.Wald
