import AustrianLawLean.Grundlagen.Wertung
/-!
# Forstgesetz 1975: Wiederbewaldung, Waldverwüstung und Großkahlhieb (§§ 13, 16, 82)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975: § 13 (`NOR40029310`), § 16 (`NOR40172729`), § 82 (`NOR12132213`), § 85 Abs 1 lit a (`NOR40029341`). Die Liste der Bestimmungen des Gesetzes in der
Fassung vom 1. Jänner 2030 (`--datum 2030-01-01`) trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht.

**Geltungsbeginn:** § 82 gilt seit 1. Jänner 1976 (§ 179 Abs 1; die Funktionen zum Kahlhieb haben keinen Stichtag).

Zitate:
* **§ 13 Abs 1 und 2 ForstG:** „Der Waldeigentümer hat Kahlflächen und Räumden, im Schutzwald nach Maßgabe des § 22 Abs. 3, mit standortstauglichem Vermehrungsgut forstlicher Holzgewächse rechtzeitig wiederzubewalden.“
  „Die Wiederbewaldung gilt als rechtzeitig, wenn die hiezu erforderlichen Maßnahmen (Saat oder Pflanzung) bis längstens Ende des fünften, dem Entstehen der Kahlfläche oder Räumde nachfolgenden Kalenderjahres ordnungsgemäß
  durchgeführt wurden.“
* **§ 13 Abs 5 Satz 1 ForstG:** „Die Behörde hat die gemäß den Abs. 2 und 3 vorgeschriebenen Wiederbewaldungsfristen um höchstens zwei Jahre zu verlängern, wenn erwiesen ist, daß der Waldeigentümer durch Krankheit oder eine
  Katastrophensituation in seinem land- und forstwirtschaftlichen Betrieb (wie Brand oder Viehseuche) vorübergehend in eine Notlage geraten ist.“
* **§ 13 Abs 6 ForstG (Sätze 1 bis 3):** „Ist eine großflächige Schadenssituation, wie durch flächenhaften Windwurf, eingetreten, so beginnt für die davon betroffene Fläche die Wiederbewaldungsfrist (Abs. 2) mit Beendigung der
  Schadholzaufarbeitung. Diese Frist darf von der Behörde um höchstens fünf Jahre verlängert werden. Die Fristverlängerung ist zu bewilligen, wenn der Waldeigentümer innerhalb des ersten Jahres der Wiederbewaldungsfrist einen
  Wiederbewaldungsplan vorgelegt hat, der die Wiederbewaldung in der kürzestmöglichen Zeit, längstens jedoch innerhalb der verlängerten Frist, vorsieht.“
* **§ 13 Abs 8 ForstG:** „Eine Verjüngung gilt als gesichert, wenn sie durch mindestens drei Wachstumsperioden angewachsen ist, eine nach forstwirtschaftlichen Erfordernissen ausreichende Pflanzenzahl aufweist und keine erkennbare
  Gefährdung der weiteren Entwicklung vorliegt.“
* **§ 16 Abs 1 und 2 ForstG:** „Jede Waldverwüstung ist verboten. Dieses Verbot richtet sich gegen jedermann.“ „Eine Waldverwüstung liegt vor, wenn durch Handlungen oder Unterlassungen a) die Produktionskraft des Waldbodens
  wesentlich geschwächt oder gänzlich vernichtet, b) der Waldboden einer offenbaren Rutsch- oder Abtragungsgefahr ausgesetzt, c) die rechtzeitige Wiederbewaldung unmöglich gemacht oder d) der Bewuchs offenbar einer flächenhaften
  Gefährdung, insbesondere durch Wind, Schnee, wildlebende Tiere mit Ausnahme der jagdbaren, unsachgemäße Düngung, Immissionen aller Art, ausgenommen solche gemäß § 47, ausgesetzt wird oder Abfall (wie Müll, Gerümpel, Klärschlamm) abgelagert wird.“
* **§ 16 Abs 4 ForstG (Sätze 1 bis 3):** „Wurde Abfall im Wald abgelagert (Abs. 2 lit. d) oder weggeworfen (§ 174 Abs. 3 lit. c), so hat die Behörde die Person, die die Ablagerung des Abfalls vorgenommen hat oder die hiefür verantwortlich ist,
  festzustellen und ihr die Entfernung des Abfalls aus dem Wald aufzutragen. Läßt sich eine solche Person nicht feststellen, so hat die Behörde der Gemeinde, in deren örtlichem Bereich die Ablagerung des Abfalls im Wald erfolgt ist, die
  Entfernung des Abfalls auf deren Kosten aufzutragen. Wird die Person nachträglich festgestellt, so hat ihr die Behörde den Ersatz dieser Kosten vorzuschreiben.“
* **§ 82 Abs 1 und 2 ForstG:** „Verboten sind a) Kahlhiebe, die 1. die Produktionskraft des Waldbodens dauernd vermindern, 2. den Wasserhaushalt des Waldbodens erheblich oder dauernd beeinträchtigen, 3. eine stärkere Abschwemmung oder
  Verwehung von Waldboden herbeiführen oder 4. die Wirkung von Schutz- oder Bannwäldern gefährden, b) Großkahlhiebe im Hochwald.“ „Ein Großkahlhieb gemäß Abs. 1 lit. b liegt vor, wenn die entstehende Kahlfläche a) bei einer Breite bis zu 50 Meter
  über eine Länge von 600 Metern hinausgeht oder b) bei einer Breite über 50 Meter ein Ausmaß von 2 ha überschreitet. Hiebei sind angrenzende Kahlflächen oder noch nicht gesicherte Verjüngungen ohne Rücksicht auf die Eigentumsgrenzen anzurechnen.“

* **§ 85 Abs 1 lit a ForstG:** „Kahlhiebe und diesen gleichzuhaltende Einzelstammentnahmen (Abs. 2) auf einer zusammenhängenden Fläche ab einer Größe von einem halben Hektar,“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ForstG 1975 §17" --gericht Vwgh --text` und `ris.py judikatur "ForstG 1975 §1a" --gericht Vwgh --text` (die jeweils ersten zehn Treffer gelesen). Zu § 13 und § 16 wurde nicht gesondert abgefragt, die Zahlen
stehen im Wortlaut; kein Rechtssatz der gelesenen Treffer betrifft die Fristrechnung des § 13 Abs 2.

Zu § 82: `ris.py judikatur "ForstG 1975 §82" --gericht Vwgh --text` (22. 12. 2026, drei Treffer, alle gelesen; im Review vom 23. 12. 2026 wurde der Volltext von 2003/10/0223 nachgelesen).
* **VwGH 2003/10/0223, 3. 10. 2008** (Rechtssatz, `ECLI:AT:VWGH:2008:2003100223.X01`): »Ein im Sinne des § 82 Abs. 1 lit. b ForstG vorhandener "Großkahlhieb im Hochwald" liegt gemäß § 82 Abs. 2 ForstG nur im Falle der Bildung vom Kahlflächen vor, die das nach § 174 Abs. 1 lit. a Z. 30 iVm mit § 85 Abs. 1 lit. a und b ForstG tatbildliche Flächenmaß (von einem halben Hektar) übersteigen.« Der Satz begründet dort, warum die Strafnorm § 174 Abs 1 lit a Z 29 die Z 30 verdrängt; die als Großkahlhieb beurteilten Flächen lagen weit über einem halben Hektar, ein schmaler Streifen war nicht zu beurteilen.

## Spannungen

### Großkahlhieb erst über einem halben Hektar
**Art:** Einschränkung

**Wortlaut:** § 82 Abs 2 ForstG (`NOR12132213`): „bei einer Breite bis zu 50 Meter über eine Länge von 600 Metern hinausgeht“; eine Mindestfläche nennt der Absatz für lit a nicht.

**Rechtsprechung:** VwGH 3. 10. 2008, 2003/10/0223 (`ECLI:AT:VWGH:2008:2003100223.X01`): »nur im Falle der Bildung vom Kahlflächen vor, die das nach § 174 Abs. 1 lit. a Z. 30 iVm mit § 85 Abs. 1 lit. a und b ForstG tatbildliche Flächenmaß (von einem halben Hektar) übersteigen«.

**Modell:** offen (`grosskahlhiebStand`): Der Satz begründet in der Entscheidung das Verhältnis zweier Strafnormen, ein Streifen unter einem halben Hektar war nicht zu beurteilen. Ein Streifen von 1 m mal 601 m ist nach dem Wortlaut (`istGrosskahlhieb`) ein Großkahlhieb, im Stand des Modells weder bejaht noch verneint (`untergrenze_offen`). Der Rechtssatz sagt »übersteigen«, § 85 Abs 1 lit a „ab“; auch genau 5 000 m² sind deshalb offen.

## Modellannahmen

* **Kalenderjahre (§ 13 Abs 2):** Die Frist wird in Kalenderjahren gezählt: Entsteht die Kahlfläche im Jahr Y, so enden die Maßnahmen mit Ablauf des Jahres Y + 5. Eine Maßnahme im Jahr Y + 5 (bis 31. Dezember) ist rechtzeitig, im Jahr Y + 6 nicht. Das ist die Lesart
  des Wortlauts „bis längstens Ende des fünften, dem Entstehen … nachfolgenden Kalenderjahres“; Rechtsprechung dazu wurde nicht gefunden.
* **Verlängerung:** Die Dauer der Verlängerung (`verlaengerungJahre`) ist eine Eingabe, ob sie zu bewilligen ist (Notlage erwiesen, Plan vorgelegt), ebenso. Das Modell prüft nur die Höchstgrenze (zwei oder fünf Jahre). Bei Abs 6 beginnt die Frist erst mit dem Ende der
  Schadholzaufarbeitung (`beginnJahr` ist dann das Jahr dieses Endes).
* **Räumde und Kahlfläche (§ 1a Abs 7):** Ob eine Fläche Räumde (Überschirmung unter drei Zehnteln) oder Kahlfläche ist, folgt aus der Überschirmung in Prozent; die Grenze ist `< 30`. Der Wortlaut ist in `ForstG.Wald` zitiert.
* **Abfall (§ 16 Abs 4):** Ob eine Person „festzustellen“ ist, ist eine Eingabe (`verursacherFeststellbar`).
* **Kahlhieb (§ 82 Abs 2):** Breite und Länge in Metern, Fläche in Quadratmetern (2 ha sind 20 000 m², ein halber Hektar 5 000 m²), einschließlich der angrenzenden Kahlflächen und nicht gesicherten Verjüngungen; die Ausnahmebewilligung nach Abs 3 ist eine Eingabe. Zur Untergrenze von mehr als
  einem halben Hektar aus dem Rechtssatz siehe Spannungen: Bis 5 000 m² ist das Ergebnis offen; bei lit b wirkt sie nicht, weil dort mehr als 2 ha verlangt sind.

## Befunde

* **Das fünfte Kalenderjahr (`wiederbewaldung_grenzen`):** Eine Kahlfläche, die im Mai 2026 entsteht, muss bis 31. Dezember 2031 wiederbewaldet sein; eine Pflanzung im Jänner 2032 ist zu spät. Die Verlängerung wegen Notlage ist auf zwei Jahre begrenzt
  (`notlage_hoechstens_zwei`), die wegen großflächigen Schadens auf fünf (`schaden_hoechstens_fuenf`).
* **Der Sprung bei 50 Metern (`sprung_bei_50_metern`):** Ein Kahlhieb mit 50 m Breite und 600 m Länge (3 ha) ist kein Großkahlhieb, einer mit 51 m Breite und nur 400 m Länge (20 400 m², etwas über 2 ha) schon. Die Grenze nach der Länge gilt nur bis 50 m Breite, die
  Grenze von 2 ha darüber; die Rechenregel `kahlhieb` zeigt diese Unstetigkeit.
* **Schmale Streifen bis zu einem halben Hektar sind offen (`untergrenze_offen`):** Nach dem Wortlaut ist auch ein Streifen von 601 m² ein Großkahlhieb, nach dem Satz des VwGH erst eine Fläche über einem halben Hektar.
* **Waldverwüstung braucht einen Grund aus lit a bis d (`verwuestung_nur_mit_grund`):** Ohne einen dieser Gründe liegt keine Waldverwüstung vor; Abfall im Wald ist einer davon. Wer den Abfall abgelagert hat, muss ihn entfernen; ist er nicht feststellbar, trifft es auf Kosten der Gemeinde
  die Gemeinde (`abfall_ohne_verursacher_gemeinde`).
* **Gesichert erst nach drei Wachstumsperioden (`gesichert_grenzen`):** Zwei Wachstumsperioden genügen nicht, drei mit ausreichender Pflanzenzahl und ohne erkennbare Gefährdung schon.

## Nicht modelliert

* Die Naturverjüngung (§ 13 Abs 3 und 4), die Ausnahme von Abs 5 für Wälder, auf die die §§ 21, 25 Abs 1 und 27 Abs 1 Anwendung finden (Abs 5 Satz 2; die Verlängerung wegen Notlage gilt dort nicht), die Nachbesserung (Abs 7), die Feststellung bei Waldweiderechten (Abs 9), Leitungstrassen (Abs 10), die Wiederbewaldung im Schutzwald nach § 22 Abs 3, behördliche Vorschreibungen bei Waldverwüstung (§ 16 Abs 3), wildbedingte
  Verwüstungen (Abs 5), der Bericht (Abs 6 und 7), die Ausnahmen vom Kahlhiebverbot im Einzelnen (§ 82 Abs 3), der Begriff des Hochwalds und der Kahlhiebe nach lit a Z 1 bis 4 (Wertungen).
* Strafen (siehe `ForstG.Strafen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 16, 82 ForstG (Wiederbewaldung, Waldverwüstung, Kahlhieb) | `wiederbewaldung_grenzen`, `verlaengerung_nie_frueher`, `notlage_hoechstens_zwei`, `schaden_hoechstens_fuenf`, `notlage_kuerzer`, `untergrenze_offen`

namespace AustrianLawLean.ForstG.Wiederbewaldung

open AustrianLawLean.Grundlagen.Wertung

/-- § 1a Abs 7 ForstG: Der Zustand einer Waldfläche nach der Überschirmung: bestockt, Räumde (Überschirmung unter drei Zehnteln) oder Kahlfläche (ohne jeglichen Bewuchs). -/
inductive Waldzustand where
  /-- Überschirmung von mindestens drei Zehnteln (30 %). -/
  | bestockt
  /-- Räumde: Überschirmung unter drei Zehnteln (§ 1a Abs 7). -/
  | raeumde
  /-- Kahlfläche: Waldboden ohne jeglichen Bewuchs (§ 1a Abs 7). -/
  | kahlflaeche
  deriving DecidableEq, Repr

/-- § 1a Abs 7 ForstG: Der Waldzustand: ohne jeglichen Bewuchs eine Kahlfläche, mit einer Überschirmung unter 30 % eine Räumde, sonst bestockt. -/
def waldzustand (ueberschirmungProzent : Nat) (jeglicherBewuchs : Bool) : Waldzustand :=
  if !jeglicherBewuchs then .kahlflaeche
  else if ueberschirmungProzent < 30 then .raeumde
  else .bestockt

/-- § 13 Abs 1 ForstG: Wiederzubewalden sind Kahlflächen und Räumden. -/
def wiederbewaldungspflichtig (z : Waldzustand) : Bool :=
  match z with
  | .kahlflaeche => true
  | .raeumde => true
  | .bestockt => false

/-- § 13 Abs 2 ForstG: Das Jahr, in dem die Wiederbewaldungsmaßnahmen (Saat oder Pflanzung) spätestens (bis zum Ende des Jahres) durchgeführt sein müssen: das fünfte dem Entstehen nachfolgende Kalenderjahr, verlängert
    um die bewilligte Verlängerung in Jahren. -/
def fristEndeJahr (beginnJahr verlaengerungJahre : Nat) : Nat := beginnJahr + 5 + verlaengerungJahre

/-- § 13 Abs 2 ForstG: Wurde die Wiederbewaldung rechtzeitig durchgeführt (Maßnahme bis zum Ende des Fristjahres)? -/
def rechtzeitig (beginnJahr verlaengerungJahre massnahmeJahr : Nat) : Bool :=
  decide (massnahmeJahr ≤ fristEndeJahr beginnJahr verlaengerungJahre)

/-- Die Gründe einer Verlängerung der Wiederbewaldungsfrist. -/
inductive Verlaengerung where
  /-- Notlage des Waldeigentümers durch Krankheit oder Katastrophensituation im Betrieb (§ 13 Abs 5): um höchstens zwei Jahre. -/
  | notlage
  /-- Großflächige Schadenssituation (§ 13 Abs 6): um höchstens fünf Jahre. -/
  | grossflaechigerSchaden
  deriving DecidableEq, Repr

/-- § 13 Abs 5 und 6 ForstG: Die Höchstdauer der Verlängerung in Jahren. -/
def hoechstverlaengerungJahre : Verlaengerung → Nat
  | .notlage => 2
  | .grossflaechigerSchaden => 5

/-- § 13 Abs 5 und 6 ForstG: Ist die Verlängerung um `jahre` Jahre zulässig („um höchstens“, also `≤`)? -/
def verlaengerungZulaessig (v : Verlaengerung) (jahre : Nat) : Bool := decide (jahre ≤ hoechstverlaengerungJahre v)

/-- § 13 Abs 8 ForstG: Eine Verjüngung ist gesichert, wenn sie durch mindestens drei Wachstumsperioden angewachsen ist, eine ausreichende Pflanzenzahl aufweist und keine erkennbare Gefährdung vorliegt. -/
def verjuengungGesichert (wachstumsperioden : Nat) (ausreichendePflanzenzahl keineErkennbareGefaehrdung : Bool) : Bool :=
  decide (3 ≤ wachstumsperioden) && ausreichendePflanzenzahl && keineErkennbareGefaehrdung

/-- Die Gründe einer Waldverwüstung nach § 16 Abs 2 ForstG. -/
inductive Verwuestungsgrund where
  /-- lit a: Die Produktionskraft des Waldbodens wird wesentlich geschwächt oder gänzlich vernichtet. -/
  | produktionskraft
  /-- lit b: Der Waldboden wird einer offenbaren Rutsch- oder Abtragungsgefahr ausgesetzt. -/
  | rutschgefahr
  /-- lit c: Die rechtzeitige Wiederbewaldung wird unmöglich gemacht. -/
  | wiederbewaldungUnmoeglich
  /-- lit d: Der Bewuchs wird offenbar einer flächenhaften Gefährdung ausgesetzt. -/
  | flaechenhafteGefaehrdung
  /-- lit d letzter Satzteil: Abfall (Müll, Gerümpel, Klärschlamm) wird abgelagert. -/
  | abfallAbgelagert
  deriving DecidableEq, Repr

/-- § 16 Abs 2 ForstG: Eine Waldverwüstung liegt vor, wenn mindestens einer der Gründe zutrifft. -/
def istWaldverwuestung (gruende : List Verwuestungsgrund) : Bool := !gruende.isEmpty

/-- Wer die Entfernung des Abfalls aus dem Wald nach § 16 Abs 4 zu besorgen hat. -/
inductive Verpflichteter where
  /-- Die Person, die den Abfall abgelagert hat oder dafür verantwortlich ist (Satz 1). -/
  | verursacher
  /-- Die Gemeinde, auf deren Kosten, wenn sich keine Person feststellen lässt (Satz 2); wird die Person nachträglich festgestellt, ist ihr der Kostenersatz vorzuschreiben (Satz 3). -/
  | gemeindeAufIhreKosten
  deriving DecidableEq, Repr

/-- § 16 Abs 4 ForstG: Wem die Behörde die Entfernung des Abfalls aufträgt. -/
def abfallEntfernung (verursacherFeststellbar : Bool) : Verpflichteter :=
  if verursacherFeststellbar then .verursacher else .gemeindeAufIhreKosten

/-- Der Ausgang der Prüfung auf einen Großkahlhieb nach § 82 Abs 1 lit b und Abs 2. -/
inductive Kahlhieb where
  /-- Kein Großkahlhieb im Sinn des Abs 2 (andere Kahlhiebe können nach Abs 1 lit a verboten sein). -/
  | keinGrosskahlhieb
  /-- Großkahlhieb im Hochwald: verboten (Abs 1 lit b). -/
  | verboten
  /-- Großkahlhieb im Hochwald, aber mit Ausnahmebewilligung nach Abs 3. -/
  | mitAusnahmebewilligung
  /-- Nach dem Wortlaut ein Großkahlhieb, die Fläche liegt aber nicht über einem halben Hektar (VwGH 2003/10/0223): nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 82 Abs 2 ForstG, Wortlaut: bei einer Breite bis 50 m eine Länge über 600 m, bei einer Breite über 50 m eine Fläche über 2 ha (20 000 m²). -/
def istGrosskahlhieb (breiteM laengeM flaecheM2 : Nat) : Bool :=
  if breiteM ≤ 50 then decide (600 < laengeM) else decide (20000 < flaecheM2)

/-- § 82 Abs 2 ForstG zusammen mit VwGH 2003/10/0223 (`ECLI:AT:VWGH:2008:2003100223.X01`): `nein`, wenn schon der Wortlaut nicht erfüllt ist; `ja`, wenn zusätzlich die Fläche über einem halben Hektar (5 000 m²) liegt; sonst `offen` (Wortlaut gegen Rechtssatz, siehe Spannungen). -/
def grosskahlhiebStand (breiteM laengeM flaecheM2 : Nat) : Wertung :=
  if istGrosskahlhieb breiteM laengeM flaecheM2 then (if 5000 < flaecheM2 then .ja else .offen) else .nein

/-- § 85 Abs 1 lit a ForstG, nur die Flächenschwelle: eine zusammenhängende Fläche ab einem halben Hektar (5 000 m²). Ausnahmen davon sind nicht modelliert: Fällungen infolge höherer Gewalt sind freie Fällungen (§ 86 Abs 1 lit b, mit Meldung nach Abs 2), und im Schutzwald ist die Schwelle 0,2 ha (§ 1 Abs 1 Schutzwaldverordnung, BGBl. Nr. 398/1977). -/
def erreichtSchwelleLitA (flaecheM2 : Nat) : Bool := decide (5000 ≤ flaecheM2)

/-- Wo der Stand einen Großkahlhieb bejaht, ist auch die Flächenschwelle des § 85 Abs 1 lit a erreicht (für alle Maße; folgt unmittelbar aus der Untergrenze, ausgewiesen). -/
theorem grosskahlhieb_erreicht_schwelle (b l f : Nat) (h : grosskahlhiebStand b l f = .ja) : erreichtSchwelleLitA f = true := by
  unfold grosskahlhiebStand at h
  unfold erreichtSchwelleLitA
  split at h
  · split at h
    · simp only [decide_eq_true_eq]; omega
    · cases h
  · cases h

/-- Beispiel zu `grosskahlhieb_erreicht_schwelle`: 10 m mal 601 m (6 010 m²). -/
example : erreichtSchwelleLitA 6010 = true := grosskahlhieb_erreicht_schwelle 10 601 6010 (by decide)

/-- Die Grenze zum offenen Bereich: Ein Streifen von 8 m mal 625 m (5 000 m²) und einer von 1 m mal 601 m sind nach dem Wortlaut Großkahlhiebe, im Stand offen; 8 m mal 626 m (5 008 m²) ist auch im Stand einer; 8 m mal 600 m ist keiner. -/
theorem untergrenze_offen :
    istGrosskahlhieb 8 625 5000 = true ∧ grosskahlhiebStand 8 625 5000 = .offen ∧ grosskahlhiebStand 1 601 601 = .offen ∧
    grosskahlhiebStand 8 626 5008 = .ja ∧ grosskahlhiebStand 8 600 4800 = .nein := by decide

/-- Die Flächenschwelle des § 85 Abs 1 lit a („ab einer Größe von einem halben Hektar“) beginnt bei genau 5 000 m²: 4 999 m² erreichen sie nicht. -/
theorem schwelle_litA_grenzen : erreichtSchwelleLitA 4999 = false ∧ erreichtSchwelleLitA 5000 = true := by decide

/-- Ein Quadratmeter über einem halben Hektar genügt: Bei 5 001 m² bejaht der Stand den Großkahlhieb. -/
example : grosskahlhiebStand 8 626 5001 = .ja := by decide

/-- Offen ist bei Rechtecken in ganzen Metern nur ein schmaler Streifen: höchstens 8 m breit und länger als 600 m (für alle Maße). -/
theorem offen_nur_schmale_streifen (b l : Nat) (h : grosskahlhiebStand b l (b * l) = .offen) : b ≤ 8 ∧ 600 < l := by
  unfold grosskahlhiebStand at h
  split at h
  · rename_i w
    split at h
    · cases h
    · rename_i hf
      unfold istGrosskahlhieb at w
      by_cases hb : b ≤ 50
      · simp [hb] at w
        refine ⟨?_, w⟩
        apply Nat.le_of_lt_succ
        apply Nat.lt_of_not_le
        intro h9
        have : 9 * 601 ≤ b * l := Nat.mul_le_mul h9 (by omega)
        omega
      · simp [hb] at w
        omega
  · cases h

/-- Beispiel zu `offen_nur_schmale_streifen`: 8 m mal 601 m (4 808 m²). -/
example : (8 : Nat) ≤ 8 ∧ 600 < 601 := offen_nur_schmale_streifen 8 601 (by decide)

/-- § 82 Abs 1 lit b und Abs 3 ForstG: Ist die Fläche im Hochwald verbotener Großkahlhieb? Ohne Hochwald oder mit Ausnahmebewilligung `nein`, sonst der Stand. -/
def verbotenLitB (imHochwald : Bool) (breiteM laengeM flaecheM2 : Nat) (ausnahmeBewilligt : Bool) : Wertung :=
  if imHochwald && !ausnahmeBewilligt then grosskahlhiebStand breiteM laengeM flaecheM2 else .nein

/-- § 82 Abs 1 lit b und Abs 3 ForstG: Großkahlhiebe im Hochwald sind verboten, es sei denn, die Behörde hat auf Antrag eine Ausnahme bewilligt. Im offenen Bereich bleibt der Grund offen (`offen`); die praktische Antwort gibt `verbotenLitB`. -/
def kahlhieb (imHochwald : Bool) (breiteM laengeM flaecheM2 : Nat) (ausnahmeBewilligt : Bool) : Kahlhieb :=
  if imHochwald then
    match grosskahlhiebStand breiteM laengeM flaecheM2 with
    | .ja => if ausnahmeBewilligt then .mitAusnahmebewilligung else .verboten
    | .offen => .offen
    | .nein => .keinGrosskahlhieb
  else .keinGrosskahlhieb

/-- Die Wiederbewaldung ist im Jahr des Entstehens und bis zum Ende des fünften Folgejahres rechtzeitig, im sechsten Folgejahr nicht (§ 13 Abs 2): Kahlfläche im Mai 2026, Frist bis 31. Dezember 2031. Mit zwei Jahren
    Verlängerung wegen Notlage bis 2033. Beide Ausgänge kommen vor. -/
theorem wiederbewaldung_grenzen :
    rechtzeitig 2026 0 2026 = true ∧ rechtzeitig 2026 0 2031 = true ∧ rechtzeitig 2026 0 2032 = false ∧
    rechtzeitig 2026 2 2033 = true ∧ rechtzeitig 2026 2 2034 = false := by decide

/-- Eine Verlängerung verschiebt das Fristende nie nach vorne: Wer ohne Verlängerung rechtzeitig war, ist es mit Verlängerung auch (§ 13 Abs 5 und 6). -/
theorem verlaengerung_nie_frueher (b v1 v2 m : Nat) (h : v1 ≤ v2) (e : rechtzeitig b v1 m = true) : rechtzeitig b v2 m = true := by
  unfold rechtzeitig fristEndeJahr at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Bei Notlage sind höchstens zwei, bei großflächigem Schaden höchstens fünf Jahre Verlängerung zulässig (§ 13 Abs 5 und 6: „um höchstens“). -/
theorem notlage_hoechstens_zwei : verlaengerungZulaessig .notlage 2 = true ∧ verlaengerungZulaessig .notlage 3 = false := by decide

/-- Bei großflächigem Schaden sind fünf Jahre noch zulässig, sechs nicht. -/
theorem schaden_hoechstens_fuenf : verlaengerungZulaessig .grossflaechigerSchaden 5 = true ∧ verlaengerungZulaessig .grossflaechigerSchaden 6 = false := by decide

/-- Die Höchstdauer der Verlängerung bei Notlage (zwei Jahre) ist kürzer als die bei großflächigem Schaden (fünf Jahre): Eine Verlängerung um drei Jahre ist nur bei großflächigem Schaden zulässig (Zahlenvergleich, ausgewiesen). -/
theorem notlage_kuerzer : hoechstverlaengerungJahre .notlage < hoechstverlaengerungJahre .grossflaechigerSchaden := by decide

/-- Der Waldzustand: ohne Bewuchs Kahlfläche, mit 29 % Überschirmung Räumde, mit 30 % bestockt (§ 1a Abs 7: „weniger als drei Zehnteln“). Nur Kahlflächen und Räumden sind wiederzubewalden (§ 13 Abs 1). Alle drei Zustände kommen vor. -/
theorem waldzustand_beispiele :
    waldzustand 0 false = .kahlflaeche ∧ waldzustand 29 true = .raeumde ∧ waldzustand 30 true = .bestockt ∧
    wiederbewaldungspflichtig .kahlflaeche = true ∧ wiederbewaldungspflichtig .raeumde = true ∧ wiederbewaldungspflichtig .bestockt = false := by decide

/-- Eine Verjüngung gilt als gesichert nach drei Wachstumsperioden mit ausreichender Pflanzenzahl und ohne erkennbare Gefährdung; zwei Perioden, zu wenige Pflanzen oder eine Gefährdung verhindern es (§ 13 Abs 8). Beide Ausgänge kommen vor. -/
theorem gesichert_grenzen :
    verjuengungGesichert 3 true true = true ∧ verjuengungGesichert 2 true true = false ∧
    verjuengungGesichert 3 false true = false ∧ verjuengungGesichert 3 true false = false := by decide

/-- Ohne Grund liegt keine Waldverwüstung vor; ein Grund genügt; der Abfall ist ein Grund (§ 16 Abs 2; Definitionssatz, ausgewiesen: entfaltet `istWaldverwuestung`). -/
theorem verwuestung_nur_mit_grund :
    istWaldverwuestung [] = false ∧ istWaldverwuestung [.abfallAbgelagert] = true ∧ istWaldverwuestung [.rutschgefahr, .produktionskraft] = true := by decide

/-- Aus der Waldverwüstung folgt, dass mindestens ein Grund vorliegt (Umkehrung; Definitionssatz, ausgewiesen: entfaltet `istWaldverwuestung`). -/
theorem verwuestung_hat_grund (gruende : List Verwuestungsgrund) (h : istWaldverwuestung gruende = true) : gruende ≠ [] := by
  intro e
  simp [istWaldverwuestung, e] at h

/-- Abfall im Wald (§ 16 Abs 4): Der festgestellte Verursacher entfernt ihn, sonst die Gemeinde auf ihre Kosten. Beide Ausgänge kommen vor. -/
theorem abfall_ohne_verursacher_gemeinde :
    abfallEntfernung true = .verursacher ∧ abfallEntfernung false = .gemeindeAufIhreKosten := by decide

/-- Der Sprung bei 50 m (§ 82 Abs 2): 50 m Breite und 600 m Länge (30 000 m²) sind kein Großkahlhieb, 50 m und 601 m schon, 51 m und 400 m (20 400 m²) ebenfalls, 51 m und 390 m (19 890 m²) nicht. Beide Ausgänge kommen vor. -/
theorem sprung_bei_50_metern :
    istGrosskahlhieb 50 600 30000 = false ∧ istGrosskahlhieb 50 601 30050 = true ∧
    istGrosskahlhieb 51 400 20400 = true ∧ istGrosskahlhieb 51 390 19890 = false := by decide

/-- Beispiele zum Kahlhiebverbot: Ein Großkahlhieb im Hochwald ist verboten, mit Ausnahmebewilligung zulässig, im Nicht-Hochwald von lit b nicht erfasst; ein kleiner Kahlhieb ist kein Großkahlhieb. Ein Streifen von 601 m² ist offen. Alle vier Ausgänge kommen vor. -/
theorem kahlhieb_beispiele :
    kahlhieb true 100 100 10000 false = .keinGrosskahlhieb ∧ kahlhieb true 51 400 20400 false = .verboten ∧
    kahlhieb true 51 400 20400 true = .mitAusnahmebewilligung ∧ kahlhieb false 51 400 20400 false = .keinGrosskahlhieb ∧
    kahlhieb true 1 601 601 false = .offen ∧ verbotenLitB true 1 601 601 false = .offen ∧ verbotenLitB true 1 601 601 true = .nein := by decide

end AustrianLawLean.ForstG.Wiederbewaldung
